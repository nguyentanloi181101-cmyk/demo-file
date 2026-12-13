-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local TWEEN_TYPE_LINEAR 	= 0
local TWEEN_TYPE_QUAD		= 1
local TWEEN_TYPE_CUBIC		= 2
local TWEEN_TYPE_QUART		= 3
local TWEEN_TYPE_QUINT		= 4
local TWEEN_TYPE_SINE		= 5
local TWEEN_TYPE_EXPO		= 6
local TWEEN_TYPE_CIRC		= 7
local TWEEN_TYPE_ELASTIC	= 8
local TWEEN_TYPE_BACK		= 9
local TWEEN_TYPE_BOUNCE		= 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1




-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LeftPartView                = nil
RightPartView               = nil
LeftPartPositionX           = nil
RightPartPositionX          = nil
TeamInfo					= nil
TeamViewTable				= nil
PlayerLevel					= 0
TransViewTable				= nil
TransIDs					= nil
ChoosedPosition				= nil
ChoosedHeroID				= nil
MemberChanged				= false
CurrentTeamID				= 1
CheckAttriMode				= false
CheckFateMode				= false
SetLeaderMode				= false
HasConfigFateInfo			= false
TeamCids					= {}
FateDesTable				= {}
EquipFateTable				= {}
LeaderTransView				= nil
LeaderTransIDs				= nil
NewLeaderPos				= 1
HasRendered					= false
HasPartnerRendered			= false
PartnerViewTable			= nil
PartnerPosData				= nil
VIPLevel					= nil
ChangeTeamMemberMode		= false
PartnerAttribute			= nil
ExtandPos					= nil
ClientEventData             = nil
HasCalculate                = false
HasConfigWindow             = false
WeakGuideFlag               = 0
StrFlag1                    = ""
StrFlag2                    = ""
CurChannel                  = nil

FONT_TYPE                   = "Default-20"
FONT_SIZE                   = 20
-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum						= 0
local TimerInterval					= {}
local TimeStamp						= {}
local TimerFunction					= {}
local TimerState					= {}
local TimerUserData					= {}

function TimerInitialization()
	TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
	TimerInterval[TimerNum] 	= Interval
	TimerFunction[TimerNum]		= EventFunction
	TimeStamp[TimerNum]			= 0
	TimerState[TimerNum]		= kOFF
	TimerUserData[TimerNum]		= UserData
	local oldTimerNum			= TimerNum
	TimerNum 					= TimerNum + 1
	return oldTimerNum
end

function EnableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] = kON
	end
end

function SetTimerInterval(timer, newinterval)
    if timer >= 0 and timer < TimerNum then
		TimerInterval[timer] = newinterval
	end
end

function DisableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] 	= kOFF
		TimeStamp[timer]		= 0
	end
end

function TimerUpdate(self, ft)
	for i = 0, TimerNum - 1 do
		if TimerState[i] == kON then
			TimeStamp[i] = TimeStamp[i] + ft
			if TimeStamp[i] >= TimerInterval[i] then
				TimeStamp[i] = 0
				if TimerUserData[i] == nil then
					TimerFunction[i]()
				elseif TimerUserData[i] == "FT" then
					TimerFunction[i](ft)
				else
					TimerFunction[i](TimerUserData[i])
				end
			end	
		end
	end
end


-- *************************************************
-- General Utilities Functions
-- *************************************************

function RectIncludePoint(rectX, rectY, rectW, rectH, pX, pY)
	return (pX >= rectX) and (pX <= rectX + rectW) and (pY >= rectY) and (pY <= rectY + rectH)
end

function RectIntersect(rectAx, rectAy, rectAw, rectAh, rectBx, rectBy, rectBw, rectBh)
    local minx = math.max(rectAx, rectBx)
	local miny = math.max(rectAy, rectBy)
	local maxx = math.min(rectAx+rectAw, rectBx+rectBw)
	local maxy = math.min(rectAy+rectAh, rectBy+rectBh)
	
	if (minx > maxx) or (miny > maxy) then
		return false
	else
		return true
	end
end

function RoundBack(CurrentValue, Increament, MinValue, MaxValue)
	local tmpValue = CurrentValue + Increament
	if tmpValue > MaxValue then
		tmpValue = MinValue
	end
	return tmpValue
end

function lua_string_split(str, split_char)
    local sub_str_tab = {};
    while (true) do
        local pos = string.find(str, split_char);
        if (not pos) then
            sub_str_tab[#sub_str_tab + 1] = str;
            break;
        end
        local sub_str = string.sub(str, 1, pos - 1);
        sub_str_tab[#sub_str_tab + 1] = sub_str;
        str = string.sub(str, pos + 1, #str);
    end
    return sub_str_tab;
end

function int(x)
	return x>=0 and math.floor(x) or math.ceil(x)
end

function Normalize2Digit(source)
	if source > 99 or source < 0 then
		return 00
	else
		if source < 10 then
			return "0"..source
		else
			return source
		end
	end
end


-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(false)
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	GetGuideStep()
    AnimationOnShow()
    ConfigWindowStatus()
    ConfigPlayerLevel()
    ConfigTeamData()
    ConfigPartnerPosData()
    ConfigPartnerAttribute()
    ConfigTeamView()
    RefreshTeamView()
    ConfigPartnerView()
    RefreshPartnerInfo()

    --ShowFateInfoView()
    --AnimationOnShowFateInfoView()
    IsShowFateInfoView()
end

function onHide()
    ClearWindow()
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
    if IsYNPlatformChannel() then
        StrFlag1        = ""
        StrFlag2        = ""
        FONT_TYPE       = "Default-18"
        FONT_SIZE       = 18
    else
        StrFlag1        = "【"
        StrFlag2        = "】"
    end
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
	if msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        if is:available() then
            RookieGuideEventDealer(is)
        end
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        if is:available() then
            RookieGuideOnTargetTouched(is)
        end
   	elseif msgid == EVENT_SEND_HEROID then
        if is:available() then
            ChoosedHeroID = tonumber(is:readUTF8())
            ChangeTeamMember()
        end
    elseif msgid == EVENT_CLICK_DOCK_TO_CHANGE_WINDOW then
    	TeamInfo 		= nil
    	MemberChanged 	= false
    elseif msgid == EVENT_GAME_LOG_OUT then
    	TeamInfo 		= nil
    	CheckAttriMode	= false
		CheckFateMode	= false
		SetLeaderMode	= false
		GuideEditEnding = false
        HasCalculate    = false
        PartnerPosData  = nil
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_CALCULATE_PARTNER_ATTR then
        HasCalculate    = false
    elseif msgid == EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM then
        XCLOG( "Receive EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM " )  
        OnDownLoadResourceConfirmed()
    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
        XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED " )
        OnDownLoadResourceComplete()
    end
end

function InitViewTarget()
    LeftPartView     = MainWindow_LeftPart
	RightPartView    = MainWindow_RightPart
    TeamView         = MainWindow_RightPart_TeamView
    SkillQuality     = MainWindow_RightPart_SkillQuality
    LeaderSkillInfo  = MainWindow_RightPart_LeaderSkillInfo
    FateDesView		 = MainWindow_FateDesView
    FateDesInfoView	 = MainWindow_FateDesView_FateDesInfoView
    SetLeaderView	 = MainWindow_RightPart_SetLeaderView
    SetLeaderBtn	 = MainWindow_RightPart_SetLeaderBtn
    PetButton        = MainWindow_RightPart_PetButton
    LeaderTitle		 = MainWindow_RightPart_SetLeaderView_LeaderTitle
    LeaderFlag		 = MainWindow_RightPart_LeaderFlag
    PartnerView		 = MainWindow_RightPart_PartnerViewBgView_PartnerView
    HpTitle			 = MainWindow_RightPart_PartnerInfo_HpTitle
    HpValue			 = MainWindow_RightPart_PartnerInfo_HpValue
    AttackTitle		 = MainWindow_RightPart_PartnerInfo_AttackTitle
    AttackValue		 = MainWindow_RightPart_PartnerInfo_AttackValue
    DefTitle		 = MainWindow_RightPart_PartnerInfo_DefTitle
    DefValue		 = MainWindow_RightPart_PartnerInfo_DefValue
    RecTitle		 = MainWindow_RightPart_PartnerInfo_RecTitle
    RecValue		 = MainWindow_RightPart_PartnerInfo_RecValue
    PartnerEffectDes = MainWindow_RightPart_PartnerViewBgView_PartnerEffectDes
    FateButton       = MainWindow_RightPart_FateButtonView_FateButton
    FateButtonOn	 = MainWindow_RightPart_FateButtonView_FateButtonOn
    FateButtonFree	 = MainWindow_RightPart_FateButtonView_FateButtonFree
    RuleInfoView	 = MainWindow_RuleInfoView
    RuleInfo 		 = MainWindow_RuleInfoView_RuleInfo
    AttributeButton  = MainWindow_RightPart_PartnerInfoView_AttributeButton
    DescriptionInfo  = MainWindow_LeftPart_DescriptionInfo
    AttributeButtonOn 	= MainWindow_RightPart_PartnerInfoView_AttributeButtonOn
    AttributeButtonFree = MainWindow_RightPart_PartnerInfoView_AttributeButtonFree

    InfoView = MainWindow_RightPart_PartnerInfo
    PartnerViewBg = MainWindow_RightPart_PartnerViewBgView
    FateButtonView = MainWindow_RightPart_FateButtonView
    AttributeButtonView = MainWindow_RightPart_PartnerInfoView
end

function ClearWindow()
	InitDataStatus()
    thisGroup:ReleaseAllDynamicImage()
    SetWeakGuideFlag(false)
end

function InitDataStatus( )
	CheckFateMode 	  = false
	SetLeaderMode 	  = false
	HasConfigFateInfo = false
	ClearTransIDs()
end

function AnimateOnShowInitialization()
	LeftPartPositionX 			= LeftPartView:getX()
	RightPartPositionX 			= RightPartView:getX()
	local LeftPositionXOnHide 	= 0 - sw
	local RightPositionXOnHide 	= sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "StartGuideMode", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()

end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigWindowStatus()
	FateDesView:setHide(true)
	RuleInfoView:setHide(true)
	SetLeaderView:setHide(true)
	SetLeaderBtn:setHide(false)
    if IsHidePetFunction() == true or GetIsForAppStoreReview() == true then
        PetButton:setHide(true)
    else
        PetButton:setHide(false)
    end
    FateButtonOn:setHide(true)
    FateButtonFree:setHide(false)
    if HasConfigWindow == false then
        HasConfigWindow = true
        LeaderTitle:setText(GetMultiLang("ml_EditTeamWindow&&set_leader"))
        PartnerEffectDes:setText(GetMultiLang("ml_EditTeamWindow&&partner_effect"))
        HpTitle:setText(GetMultiLang("ml_HeroFullInfoWindow&&hp"))
        AttackTitle:setText(GetMultiLang("ml_HeroFullInfoWindow&&attack"))
        DefTitle:setText(GetMultiLang("ml_HeroFullInfoWindow&&defense"))
        RecTitle:setText(GetMultiLang("ml_HeroFullInfoWindow&&recovery"))
        FateButton:setText(GetMultiLang("ml_HeroFullInfoWindow&&yuan_fen"))
        AttributeButton:setText(GetMultiLang("ml_EquipmentWindow&&attrib"))
        DescriptionInfo:setText(GetMultiLang("ml_HeroManagerWindow&&editTeamBtn"))
        PetButton:setText(GetMultiLang("ml_EditTeamWindow&&pet"))
        RuleInfo:rtClear()
        RuleInfo:rtAppendText(GetMultiLang("ml_EditTeamWindow&&ruleInfo"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
        local CurOpenStarLevel = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
        if CurOpenStarLevel == nil then
            CurOpenStarLevel = 5
        else
            CurOpenStarLevel = CurOpenStarLevel.value
        end
        for i=1,CurOpenStarLevel do
            RuleInfo:rtAppendText("\t"..GetMultiLang("ml_EditTeamWindow&&ruleInfo_add_"..i).."\n", "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
        end
        RuleInfo:rtAppendText(GetMultiLang2("ml_EditTeamWindow&&ruleInfo_Split",1,CurOpenStarLevel * 10), "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
        RuleInfo:rtSetCenter(true)
    end
end

function ConfigPlayerLevel()
	local playerInfoLevelJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	if playerInfoLevelJson ~= nil then
   		PlayerLevel 		  = json4lua_decode(playerInfoLevelJson)
   	end
   	
   	local vipPoint			  = nil
   	local vipPointJson		  = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
   	if vipPointJson	~= nil then
   		vipPoint			  = json4lua_decode(vipPointJson)
   		VIPLevel			  = DataCenterVipExp2Level(vipPoint)
   	end
    LimitLevel = GetGlobalSettingsValueByKey( "requireLevelAlliance" )
end

function ConfigTeamData()
	if TeamInfo == nil then
		TeamInfo			  = {}
	    local teamStr 		  = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	    if teamStr ~= nil then
	    	TeamInfo 		  = json4lua_decode(teamStr)
	    	CurrentTeamID 	  = tonumber(TeamInfo["currId"]) + 1
	    end
	end
    NewLeaderPos = tonumber(TeamInfo["leaderPos"])
end

function ConfigTeamView()
    if HasRendered == true then
        return
    end
    HasRendered		 = true
    ItemWidth  		 = 130
    ItemHeight 		 = 273
    ItemPosX   		 = 0
    GapX       		 = -2.5
    TeamViewTable	 = {}
    for i=1, 5 do
        RenderHeroInfoView(i)
        ItemPosX = ItemPosX + ItemWidth + GapX
    end
end

function RenderHeroInfoView( index )
    local baseView      = AddView( TeamView, "baseView" .. index, ItemPosX, 0, ItemWidth, ItemHeight, false, false )
    local bottom        = AddImageView( baseView, "bottom", 0, 0, ItemWidth, ItemHeight, false, false, false, "png/ui/windows/HomeWindow/character_frame_background_orange.png",true)
    local heroIcon      = AddImageView( baseView, "heroIcon", 6, 6, 118, 260, false, false, false, "")
    local hintView      = AddView( baseView, "hintView", 5, 4, 120, 265, false, true )
    AddImageView( hintView, "unLock_frame", 1, 0, 120, 265, false, false, false, "png/ui/windows/HomeWindow/unlock_frame.png")

    local width = nil
    local height = nil
    if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
        width = 120
        height = 120
    else
        width = 52
        height = 168
    end
    AddImageView( hintView, "unLock_word", (ItemWidth-width)/2 - 3, (ItemHeight-height)/2, width, height, false, false, false, "png/ui/windows/HomeWindow/tip_click_to_add.png")
    local top           = AddImageView( baseView, "top", 4, 4, 122, 265, false, false, false, "png/ui/windows/HomeWindow/character_frame_mask_orange.png")
    local levelLockIcon = nil
    if index == 4 then	
        if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
            width = 96
            height = 120
        else
            width = 41
            height = 154
        end
    	levelLockIcon   = AddImageView( baseView, "level_lock_7", (ItemWidth-width)/2, (ItemHeight-height)/2, width, height, false, false, false, "png/ui/windows/HomeWindow/lock_tip_level_4.png")
    elseif index == 5 then
        if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
            width = 96
            height = 120
        else
            width = 45
            height = 155
        end
    	levelLockIcon   = AddImageView( baseView, "level_lock_14", (ItemWidth-width)/2, (ItemHeight-height)/2, width, height, false, false, false, "png/ui/windows/HomeWindow/lock_tip_level_14.png")
    end
    
    local elementIcon   = AddImageView( baseView, "elementIcon", ItemWidth - 40, 10, 30, 30, false, false, false, "png/ui/icons/element_fire.png")
	local kungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(baseView, "kungfu", ItemWidth - 40 - 32, 10, 30, 30)
    local profileName   = AddImageView( baseView, "profileName", ItemWidth - 37, 50, 30, 30, false, false, false, "")
    local level         = AddLabelView( baseView, "level", 5, ItemHeight - 28, 40, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, "" )
    local star1         = AddImageView( baseView, "star1", 76, ItemHeight - 28, 18, 19, true, false, false, "png/ui/icons/small_star_1.png")
    local star2         = AddImageView( baseView, "star2", 68, ItemHeight - 28, 34, 19, true, false, false, "png/ui/icons/small_star_2.png")
    local star3         = AddImageView( baseView, "star3", 60, ItemHeight - 28, 51, 19, true, false, false, "png/ui/icons/small_star_3.png")
    local star4         = AddImageView( baseView, "star4", 51, ItemHeight - 28, 68, 19, true, false, false, "png/ui/icons/small_star_4.png")
    local star5         = AddImageView( baseView, "star5", 45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_5.png")
    local star6         = AddImageView( baseView, "star6", 45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_6.png")
    local star7         = AddImageView( baseView, "star7", 45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_7.png")
    local star8         = AddImageView( baseView, "star8", 45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_8.png")
    local star9         = AddImageView( baseView, "star9", 45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_9.png")
    local star10        = AddImageView( baseView, "star10",45, ItemHeight - 28, 80, 19, false, false, false, "png/ui/icons/small_star_10.png")

    local attributeInfo = AddRichTextView( baseView, "attributeInfo", 10, 15, ItemWidth - 20, ItemHeight - 50, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false,"")
    local fateInfoView  = AddView( baseView, "fateInfoView", 10, 15, ItemWidth - 20, ItemHeight - 50, false, false )
    local leaderFrameView = AddView( baseView, "leaderFrame", 0, 0, 130, 273, false, true )
    AddImageView( leaderFrameView, "leader1Frame", 0, 0, 130, 273, false, false, false, "png/ui/windows/EditTeamWindow/leader_frame.png")
    AddImageView( leaderFrameView, "leader2Frame", 0, 0, 130, 273, false, false, false, "png/ui/windows/EditTeamWindow/leader_frame.png")
    
    local clickBtn      = AddButtonView( baseView, index, 0, 0, ItemWidth, ItemHeight, "OnButtonClicked", "", 10, "", false, "", "", "", 1)
    
    local obj 			= {}
    obj.baseView		= baseView
    obj.bottom 			= bottom
    obj.heroIcon    	= heroIcon
    obj.hintView 		= hintView
    obj.heroIcon		= heroIcon
    obj.top				= top
    obj.elementIcon		= elementIcon
	obj.kungfuInteralIcon = kungfuInteralIcon
    obj.profileName		= profileName
    obj.attributeInfo	= attributeInfo
    obj.fateInfoView    = fateInfoView
    obj.leaderFrame     = leaderFrameView
    obj.level 			= level
    obj.star1 			= star1
    obj.star2 			= star2
    obj.star3 			= star3
    obj.star4 			= star4
    obj.star5 			= star5
    obj.star6           = star6
    obj.star7           = star7
    obj.star8           = star8
    obj.star9           = star9
    obj.star10          = star10
    obj.clickBtn        = clickBtn
    obj.levelLockIcon   = levelLockIcon
    table.insert(TeamViewTable, obj)
end

function RefreshTeamView()
	local baseView		= nil
	local hintView		= nil
	local bottom		= nil
	local top			= nil
	local heroIcon		= nil
	local level7Hint	= nil
	local level14Hint	= nil
	local level			= nil
	local star1			= nil
	local star2			= nil
	local star3			= nil
	local star4			= nil
	local star5			= nil
    local star6         = nil
    local star7         = nil
    local star8         = nil
    local star9         = nil
    local star10        = nil
	local elementIcon	= nil
	local kungfuInteralIcon = nil
	local profileName 	= nil
	local heroId		= nil
	local heroData 		= nil
	local heroDataJson  = nil
	local heroResId	    = nil
	local heroCid		= nil
	local InitHatred	= nil
	local heroTalent    = nil
	local heroElement   = nil
	local heroStarLevel = nil
	local bottomURL		= nil
	local topURL		= nil
	local heroURL		= nil
	local elementURL	= nil
	local clickBtn		= nil
	local starTable		= nil
	local attributeInfo = nil
	local fateInfoView	= nil
	local leaderFrame	= nil
	local profileJson	= nil
	local ProfileData	= nil
	local battleInfo	= {}
	local battleInfoJson = nil
	TransViewTable		= {}
	TransIDs			= {}
	TeamCids			= {}
    InitAllianceSkillData()
    SetLeaderFlagPosition(TeamInfo["leaderPos"])
	for i=1, 5 do
        local viewObj   = TeamViewTable[i]
		baseView		= viewObj.baseView
		hintView		= viewObj.hintView
		bottom			= viewObj.bottom
		top				= viewObj.top
		heroIcon		= viewObj.heroIcon
		elementIcon		= viewObj.elementIcon
		kungfuInteralIcon = viewObj.kungfuInteralIcon
		profileName		= viewObj.profileName
		clickBtn		= viewObj.clickBtn
		attributeInfo   = viewObj.attributeInfo
		fateInfoView	= viewObj.fateInfoView
		leaderFrame		= viewObj.leaderFrame
		level			= viewObj.level
		star1			= viewObj.star1
		star2			= viewObj.star2
		star3			= viewObj.star3
		star4			= viewObj.star4
		star5			= viewObj.star5
        star6           = viewObj.star6
        star7           = viewObj.star7
        star8           = viewObj.star8
        star9           = viewObj.star9
        star10          = viewObj.star10
		starTable		= {}
		table.insert(starTable, star1)
		table.insert(starTable, star2)
		table.insert(starTable, star3)
		table.insert(starTable, star4)
		table.insert(starTable, star5)
        table.insert(starTable, star6)
        table.insert(starTable, star7)
        table.insert(starTable, star8)
        table.insert(starTable, star9)
        table.insert(starTable, star10)
		for j=1, 10 do
			starTable[j]:setHide(true)
		end
		baseView:disableBrightnessDecay()
		leaderFrame:setHide(true)
		attributeInfo:setHide(true)
		fateInfoView:setHide(true)
        profileName:setHide(true)
		fateInfoView:deleteAllSubView()
		heroId			= TeamInfo.data[CurrentTeamID][i]
		if heroId ~= 0 and heroId ~= nil then
			if i == 4 then
				level7Hint		= viewObj.levelLockIcon
				level7Hint:setHide(true)
			elseif i == 5 then
				level14Hint		= viewObj.levelLockIcon
				level14Hint:setHide(true)
			end
			hintView:setHide(true)
			top:setHide(false)
			level:setHide(false)
			elementIcon:setHide(false)
			heroIcon:setHide(false)
			clickBtn:setHide(false)
			
			heroData	= {}
			heroDataJson = DataCenterGetCardUIAttrib(heroId)
			local heroData2    = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&".. heroId)
			local heroKungfuAwake = 1
			if heroData2 ~= nil then
				heroData2 = json4lua_decode(heroData2)
				if heroData2.kungfu ~= nil then
					heroKungfuAwake = heroData2.kungfu.awake
				end
			end
			if heroDataJson ~= nil then
                -- if i == 1 then
                --     ConfigLeaderSkill(1, heroData.BASE_ID)
                -- end
            	heroData 		= json4lua_decode(heroDataJson)
            	heroResId 		= GetCardBaseInfoById(heroData.BASE_ID, "resID")
            	heroCid  		= GetCardBaseInfoById(heroData.BASE_ID, "cid")
            	table.insert(TeamCids ,heroCid)
            	heroTalent		= GetCardBaseInfoById(heroData.BASE_ID, "talent")
            	heroElement		= GetCardBaseInfoById(heroData.BASE_ID, "elementAttr")
            	heroStarLevel	= GetCardBaseInfoById(heroData.BASE_ID, "starLevel")
            	InitHatred		= GetCardBaseInfoById(heroData.BASE_ID, "InitHatred")
            	local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(heroTalent)
            	heroURL			= "png/role/" .. RoleResIDFilter(heroResId) .. "/portrait/4.png"
            	bottomURL		= "png/ui/windows/HomeWindow/character_frame_background_" .. qualityType .. ".png"
                XCLOG("OK SHOW WINDOW KING" .. bottomURL .. "   " ..heroStarLevel)
                if heroStarLevel > 5 then
                    topURL       = "png/ui/windows/HomeWindow/character_frame_mask_" .. qualityType .. "_king.png"
                else
                    topURL       = "png/ui/windows/HomeWindow/character_frame_mask_" .. qualityType .. ".png"
                end
            	-- topURL			= "png/ui/windows/HomeWindow/character_frame_mask_" .. qualityType .. ".png"
            	elementURL      = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[heroElement] .. ".png"
            	thisGroup:RetainDynamicImage(heroURL)
            	thisGroup:RetainDynamicImage(bottomURL)
            	thisGroup:RetainDynamicImage(topURL)
            	thisGroup:RetainDynamicImage(elementURL)
            	bottom:setImage(bottomURL)
            	heroIcon:setImage(heroURL)
            	top:setImage(topURL)
            	elementIcon:setImage(elementURL)	
				XCLOG("ssssyyyyy heroKungfuAwake:" .. tostring(heroKungfuAwake))			
				SetHeroPracticeInternalBadgeImages(kungfuInteralIcon, heroKungfuAwake)
            	level:setText(heroData.LEVEL)
            	starTable[heroStarLevel]:setHide(false)

            	--人名
            	profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(heroResId) )
            	if profileJson ~= nil then
            		ProfileData = json4lua_decode(profileJson)
            		local nameIconUrl = "png/ui/roleInfo/" .. ProfileData.charNameFile
            		thisGroup:RetainDynamicImage(nameIconUrl)
                    profileName:setHide(false)
            		profileName:setImage(nameIconUrl)
        		    profileName:setSize(ProfileData.charNameWidth * 0.5, ProfileData.charNameHeight * 0.5)
                    if IsYNPlatformChannel() then
                        profileName:setX(ItemWidth - profileName:getWidth() - 7)
                    end
            	end
            	
            	--武侠属性
                local skillExtraInfo = GetExtraAllianceSkillAttrib( heroId, heroData )
            	attributeInfo:rtClear()
            	attributeInfo:rtSetCenter(true)
            	attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&hp"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            	attributeInfo:rtAppendText( " " .. roundNumber(heroData.HEALTH_POINT + PartnerAttribute.HealthPoint + skillExtraInfo.HEALTH_POINT) .. "\n", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( " ".. "\n", "", 10, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&attack"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            	attributeInfo:rtAppendText( " " .. roundNumber(heroData.ATK_POINT + PartnerAttribute.AtkPoint + skillExtraInfo.ATK_POINT) .. "\n", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( " ".. "\n", "", 10, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&defense"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            	attributeInfo:rtAppendText( " " .. roundNumber(heroData.DEF_POINT + PartnerAttribute.DefPoint + skillExtraInfo.DEF_POINT) .. "\n", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( " ".. "\n", "", 10, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&recovery"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            	attributeInfo:rtAppendText( " " .. roundNumber(heroData.RECU_POINT + PartnerAttribute.RecuPoint + skillExtraInfo.RECU_POINT) .. "\n", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( " ".. "\n", "", 10, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&speed"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            	attributeInfo:rtAppendText( " " .. roundNumber(heroData.SPEED) .. "\n", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            	attributeInfo:rtAppendText( " ".. "\n", "", 10, FONT_COLOR_WHITE, "" )

            	battleInfoJson = DataCenterGetCardBattleAttrib( heroId )
				if battleInfoJson ~= nil then
					battleInfo = json4lua_decode( battleInfoJson )
					attributeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&hate"), FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, "" )
            		attributeInfo:rtAppendText( " " .. roundNumber(battleInfo.HATRED_POINT - 10000 + InitHatred), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
				end
            	if CheckAttriMode == true then
            		baseView:enableBrightnessDecay(0.3)
            		attributeInfo:setHide(false)
            	end
            end
        else
			top:setHide(true)
			level:setHide(true)
			elementIcon:setHide(true)
			heroIcon:setHide(true)
			
        	local canEdit		= true
        	local requireLevel  = 0
        	if i == 4 then
        		requireLevel	= GetGlobalSettingsValueByKey("battleFormPostion4Level")
				level7Hint		= viewObj.levelLockIcon
				if PlayerLevel < requireLevel then
					canEdit		= false
					level7Hint:setHide(false)
					local hintUrl = "png/ui/windows/HomeWindow/lock_tip_level_" .. requireLevel .. ".png"
					thisGroup:RetainDynamicImage(hintUrl)
					level7Hint:setImage(hintUrl)
				else
					level7Hint:setHide(true)
				end
			elseif i == 5 then
				requireLevel	= GetGlobalSettingsValueByKey("battleFormPostion5Level")
				level14Hint		= viewObj.levelLockIcon
				if PlayerLevel < requireLevel then
					canEdit		= false
					level14Hint:setHide(false)
					local hintUrl = "png/ui/windows/HomeWindow/lock_tip_level_" .. requireLevel .. ".png"
					thisGroup:RetainDynamicImage(hintUrl)
					level14Hint:setImage(hintUrl)
				else
					level14Hint:setHide(true)
				end
			end
			
			if canEdit == true then
				clickBtn:setHide(false)
				hintView:setHide(false)
				bottomURL = "png/ui/windows/HomeWindow/character_frame_unlocked.png"
				table.insert(TransViewTable, hintView)
				HintViewHideTrans(nil,nil,#TransViewTable)
			else
				clickBtn:setHide(true)
				hintView:setHide(true)
				bottomURL = "png/ui/windows/HomeWindow/character_frame_locked.png"
			end
			thisGroup:RetainDynamicImage(bottomURL)
			bottom:setImage(bottomURL)
		end
	end
end

function HintViewHideTrans( ft, c, ud )
    local transView = TransViewTable[ud]
    if transView ~= nil then
        local transID = transView:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "HintViewGoToHideTrans", "HintViewShowTrans",ud)
        TransIDs[ud]  = transID
    end
end

function HintViewGoToHideTrans(ft, c, ud)
	TransViewTable[ud]:setAlpha(c)
end
function HintViewShowTrans(ft, c, ud)
    local transView = TransViewTable[ud]
    if transView ~= nil then
        TransIDs[ud] = transView:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "HintViewGoToShowTrans", "HintViewHideTrans",ud)
    end
end
function HintViewGoToShowTrans(ft, c, ud)
	TransViewTable[ud]:setAlpha(c)
end

function ClearTransIDs()
    if TransIDs ~= nil then
        for i, currentTransID in ipairs(TransIDs) do
            cancelViewAnimation(currentTransID)
        end
    end
    TransIDs = {}
    TransViewTable = {}
end

function OnButtonClicked(self)
	local tag 		= tonumber(self:getTag())
	local heroId 	= nil
	heroId 			= TeamInfo.data[CurrentTeamID][tag]
	if SetLeaderMode == true then
		if heroId ~= 0 and heroId ~= nil then
			SetLeaderFlagPosition( tag)
			NewLeaderPos = tag
			-- ConfigLeaderSkill(tag, nil)
		end
	elseif CheckFateMode == true then
		if heroId ~= 0 and heroId ~= nil then
			-- FateDesView:setHide(false)
			ConfigFateDesInfo(tag, heroId)
		end
	else
        SetWeakGuideFlag(true)
		ChangeTeamMemberMode	= true
		ChoosedPosition			= tag
	    SetShouldHideHeros()
	    SetAllHerosWindowMode("EditTeamWindow")
	    if ChoosedPosition == NewLeaderPos then
	    	sendEvent( EVENT_EDIT_TEAMLEADER, nil, "AllHerosWindow", true)
        elseif heroId == 0 then
            sendEvent( EVENT_NO_NEED_UNLOAD, nil, "AllHerosWindow", true)
	    end
        MainWindow:setEnable(false)
	    ShowWindowByName("AllHerosWindow", true)
	    
	    if GuideStep == GUIDE_EDIT_TEAM then
	        GuideEditEnding = true
	        sendBuiltInStatEvent(20302)
	    end
	end
end

function SetShouldHideHeros()
	local hideIDs		= {}
	local teamIDs 		= TeamInfo.data[CurrentTeamID]
	local partnerIDs	= TeamInfo.partner[CurrentTeamID]
	for i, currentID in ipairs(partnerIDs) do
		if currentID ~= 0 then
			table.insert(hideIDs, currentID)
		end
	end
	for i, currentID in ipairs(teamIDs) do
		if currentID ~= 0 then
			table.insert(hideIDs, currentID)
		end
	end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(hideIDs) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CURRENT_TEAM_MEMBER, bis, "AllHerosWindow", true)
end

function SetAllHerosWindowMode( mode )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( mode )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow", true)
end

function ChangeTeamMember()
	MemberChanged = true
	if ChangeTeamMemberMode == true then
		TeamInfo.data[CurrentTeamID][ChoosedPosition] 	 = ChoosedHeroID
	else
		TeamInfo.partner[CurrentTeamID][ChoosedPosition] = ChoosedHeroID
	end
end

function OnGoBackButtonPressed( self )
	if SetLeaderMode == true then
		OnSetLeader()
	else
		if GuideStep == GUIDE_EDIT_TEAM then
            sendBuiltInStatEvent(20304)
        end
		SaveBackEndData()
	    AnimationOnHide()
	end
end

function SaveBackEndData()
    if MemberChanged == true then
        local DataTable = {}
        DataTable[1] = "Battle.setForm"
        DataTable[2] = {TeamInfo}
        RequestBackEndToRecordGuideStep(DataTable)
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG("json for send: " .. paraTableJsonStr)
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onSetFormCallBack", 1)
        sendEvent(EVENT_CHANGE_TEAM, nil, "ActivitysWindow",true)
        MemberChanged = false

        local updateTeam = json4lua_encode(TeamInfo)
        XCLOG("OK SHOW updateTeam" .. updateTeam)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_formation", updateTeam)
        -- DataCenterUpdateUserArchiveObject("UserArchive&&user_attr",json4lua_encode({}))
        -- local cardPropertyInfo = GetDataFromDataCenterByKey("UserArchive&&user_attr&&"..id)
        RefreshAllHeroEquipData()
        RefreshAllHeroTrumpData()
        RefreshAllHeroAnimalData()
        return
    end
    if LastWindowName == "SelectPartnerWindow" then
        sendEvent( EVENT_REFRESH_TEAM, nil, "SelectPartnerWindow")
    end
end

function onSetFormCallBack(event, is)
    local ec = is:readInt()
    if ec == 0 then
        -- local updateTeam = json4lua_encode(TeamInfo)
        -- DataCenterUpdateUserArchiveObject("UserArchive&&user_formation", updateTeam)
    else
        ShowErrorCodeMessage(ec)
    end
    --更新战力
    sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    sendEvent( EVENT_REFRESH_TEAM, nil, "EquipmentWindow")
    if LastWindowName == "SelectPartnerWindow" then
        sendEvent( EVENT_REFRESH_TEAM, nil, "SelectPartnerWindow")
    end
end

function ConfigLeaderSkill( index, leaderID )
	if index == nil then
		index = 1
	end
	LeaderSkillInfo:rtClear()
    local cardID             = nil
    local leaderSkillInfo 	 = {}
    local memberCondition 	 = {}
    local memberLength 		 = 0
    if leaderID == nil then
        local learderHeroID	 = TeamInfo.data[CurrentTeamID][index]
        heroDataJson         = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. learderHeroID .. "&&cardId")
    	if heroDataJson ~= nil then
        	cardID 		     = json4lua_decode(heroDataJson)
        end
    else
        cardID               = leaderID
    end
    local learderSkillID     = GetCardBaseInfoById(cardID, "leaderSkillId")
    local leaderSkillInfoStr = DataCenterGetUserArchiveObjectString( "skill_leader&&" .. learderSkillID)
    if leaderSkillInfoStr ~= nil then
        leaderSkillInfo 	 = json4lua_decode( leaderSkillInfoStr )
        memberCondition 	 = leaderSkillInfo.condition[2]
        memberLength		 = #memberCondition
        if memberCondition[1] == 0 then
            --LeaderSkillInfo:rtAppendText( GetMultiLang2("ml_ShowActivityHeroWindow&&leaderSkill_hint_1",1,memberLength) .. ",", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            LeaderSkillInfo:rtAppendText( leaderSkillInfo.desc, "Default-24", 24, FONT_COLOR_WHITE, "" )
        else
            local typeUrl = ""
            for i=1, memberLength do
                typeUrl = CardElementTypeWordSrcs[memberCondition[i]]
                thisGroup:RetainDynamicImage(typeUrl)
                LeaderSkillInfo:rtAppendImage(typeUrl, 23,26)
            end
            --LeaderSkillInfo:rtAppendText( GetMultiLang("ml_ShowActivityHeroWindow&&in_team") .. " ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            LeaderSkillInfo:rtAppendText( leaderSkillInfo.desc, "Default-24", 24, FONT_COLOR_WHITE, "" )	
        end
        local qualityUrl = Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality]
        thisGroup:RetainDynamicImage(qualityUrl)
        SkillQuality:setImage(qualityUrl)
    else
        LeaderSkillInfo:rtAppendText( GetMultiLang("ml_GeneralLang&&none_hint"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    end
end

function OnFateButtonClicked(self)
	if CheckAttriMode == true then
		OnAttriButtonClicked()
	end
	local baseView		= nil
	local fateInfoView	= nil
	local hintView		= nil
	local requireLevel	= 0
	if CheckFateMode == false then
		FateButtonOn:setHide(false)
		FateButtonFree:setHide(true)
		ConfigFateInfo()
		CheckFateMode		= true
		local heroId		= 0
		for i=1, 5 do
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			baseView:enableBrightnessDecay(0.3)
			hintView		= TeamViewTable[i].hintView
			hintView:setHide(true)
			if heroId ~= 0 and heroId ~= nil then
				fateInfoView = TeamViewTable[i].fateInfoView
				fateInfoView:setHide(false)
			end
		end
	else
		FateButtonOn:setHide(true)
		FateButtonFree:setHide(false)
		CheckFateMode		= false
		for i=1, 5 do
			requireLevel	= 0
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			baseView:disableBrightnessDecay()
			fateInfoView 	= TeamViewTable[i].fateInfoView
			fateInfoView:setHide(true)
			if heroId == 0 or heroId == nil then
				if i == 4 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion4Level")
				elseif i == 5 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion5Level")
				end
				if PlayerLevel >= requireLevel then
					hintView	 = TeamViewTable[i].hintView
					hintView:setHide(false)
				end
			end
		end
	end
end

function OnAttriButtonClicked(self)
	if CheckFateMode == true then
		OnFateButtonClicked()
	end
	local baseView		= nil
	local attributeInfo	= nil
	local hintView		= nil
	local requireLevel	= 0
	if CheckAttriMode == false then
		AttributeButtonOn:setHide(false)
		AttributeButtonFree:setHide(true)
		CheckAttriMode		= true
		local heroId		= 0
		for i=1, 5 do
			requireLevel	= 0
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			if heroId ~= 0 and heroId ~= nil then
				baseView:enableBrightnessDecay(0.3)
				attributeInfo = TeamViewTable[i].attributeInfo
				attributeInfo:setHide(false)
			else
				if i == 4 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion4Level")
				elseif i == 5 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion5Level")
				end
				if PlayerLevel >= requireLevel then
					hintView	 = TeamViewTable[i].hintView
					hintView:setHide(false)
				end
			end
		end
	else
		AttributeButtonOn:setHide(true)
		AttributeButtonFree:setHide(false)
		CheckAttriMode		= false
		for i=1, 5 do
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			baseView:disableBrightnessDecay()
			attributeInfo 	= TeamViewTable[i].attributeInfo
			attributeInfo:setHide(true)
		end
	end
end
-- *************************************************
-- 配缘
-- *************************************************
PEIYUAN_FONT_SIZE  = 20
PEIYUAN_FONT_TYPE  = "Default-20"
function ConfigFateInfo()
    --如果英文版将配原文字缩小
    --CurChannel = CHANNEL_ANDROID_USA       --测试用
    if CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS then
        PEIYUAN_FONT_SIZE  = 16
        PEIYUAN_FONT_TYPE  = "Default-16"
    end
	--武侠配缘
	if HasConfigFateInfo == true then
		return
	end
	HasConfigFateInfo		 = true
	FateDesTable			 = {}
	EquipFateTable			 = {}
	local baseView			 = nil
	local fateInfoView	 	 = nil
	local relationIndexJson	 = nil
	local relationIndexData	 = {}
	local relationJson	  	 = nil
	local relationData	  	 = {}
	local heroId			 = 0
	local heroCid			 = ""
	local heroName			 = ""
	local cardID			 = nil
	local heroDataJson		 = nil
	local specialEquip		 = nil
	local heroEquip2IDs		 = {}
	for i=1, 5 do
		local relationTable	 = {}
		local equipTable	 = {}
		baseView			 = TeamViewTable[i].baseView
		fateInfoView		 = TeamViewTable[i].fateInfoView
		fateInfoView:deleteAllSubView()
		heroId				 = TeamInfo.data[CurrentTeamID][i]
		if heroId ~= 0 and heroId ~= nil then
			heroDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroId .. "&&cardId")
			if heroDataJson ~= nil then
				cardID		    = json4lua_decode(heroDataJson)
				heroCid			= GetCardBaseInfoById(cardID, "cid")
				heroName		= GetCardBaseInfoById(cardID, "name")
				specialEquip	= GetCardBaseInfoById(cardID, "specialEquip")
				local labelPosY = 5
				local GapY		= 38
				
				--人物配缘
				relationIndexJson = DataCenterGetUserArchiveObjectString("card_relationship_index&&" .. heroCid .. "&&indexID")
			    if relationIndexJson ~= nil then
			    	XCLOG("relationIndexJson: " .. relationIndexJson)
			        relationIndexData = json4lua_decode(relationIndexJson)
			        local labelColor		 = ""
			        for j, currentIndex in ipairs(relationIndexData) do
			        	local obj			 = {}
			        	XCLOG("relationName currentIndex: " .. currentIndex)
			        	relationJson = DataCenterGetUserArchiveObjectString("card_relationship&&" .. currentIndex)
			        	if relationJson ~= nil then
			        		relationData 	 = json4lua_decode(relationJson)
			        		obj.name		 = heroName
			        		obj.relation	 = relationData
			        		XCLOG("relationName: " .. relationData.teamName)
			        		if IsFateAvaliable(relationData.co_cid) == true then
			        			labelColor	  = FONT_COLOR_GREEN
			        			obj.avaliable = true
			        		else
			        			labelColor	  = FONT_COLOR_TOOTH_WHITE
			        			obj.avaliable = false
			        		end
			        		table.insert(relationTable,obj)
			        		AddLabelView( fateInfoView, "fate", 0, labelPosY, fateInfoView:getWidth(), 20, AlignCenter,PEIYUAN_FONT_TYPE, PEIYUAN_FONT_SIZE, labelColor, false, StrFlag1 .. relationData.teamName .. StrFlag2 )
			        		labelPosY		 = labelPosY + GapY
			        	end
			        end
			    end
			    
			    --装备配缘
			    heroEquip2IDs 		= GetHeroEquipment2Data(heroId)
			    for j, currentEquip in ipairs(specialEquip) do
			    	if currentEquip[1] ~= 0 and currentEquip[1] ~= nil then
				    	local labelColor = ""
				    	local obj		= {}
				    	local equipName	= GetItemBaseInfoById(currentEquip[1], "name")
				    	obj.name		= equipName
				    	obj.relation	= currentEquip
				    	if IsEquipFateAvaliable(currentEquip[1], heroEquip2IDs) == true then
				    		labelColor	    = FONT_COLOR_GREEN
				    		obj.avaliable 	= true
				    	else
				    		labelColor		= FONT_COLOR_TOOTH_WHITE
				    		obj.avaliable 	= false
				    	end
				    	table.insert(equipTable, obj)
				    	XCLOG("currentEquip[1] : " .. currentEquip[1])
				    	AddLabelView( fateInfoView, "fate", 0, labelPosY, fateInfoView:getWidth(), 20, AlignCenter,PEIYUAN_FONT_TYPE, PEIYUAN_FONT_SIZE, labelColor, false, StrFlag1 .. equipName .. StrFlag2 )
		        		labelPosY		= labelPosY + GapY
		        	end
			    end
			end
		end
		table.insert(FateDesTable, relationTable)
		table.insert(EquipFateTable, equipTable)
	end
end

function IsFateAvaliable( condition )
	local heroData		 = nil
	local heroDataJson	 = nil
	local heroCid		 = ""
	local index			 = 0
	local conLen 		 = #condition
	for j, currentCid in ipairs(condition) do
		for i, cid in ipairs(TeamCids) do
			if cid == currentCid then
				index = index + 1
				break
			end
		end
	end
	if index == conLen then
		return true
	end
	return false
end

function GetHeroEquipment2Data(heroId)
	local equipMent2ItemIDs		= {}
	local userEquip2Json		= nil
	local equip2ID				= nil
	local equipment2Data		= {}
	local equipment2json 		= DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroId .. "&&equipment2") 
	if equipment2json ~= nil then
		equipment2Data			= json4lua_decode(equipment2json)
		for i, currentId in ipairs(equipment2Data) do
			userEquip2Json 		= DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2&&" .. currentId .. "&&itemId")
			if userEquip2Json ~= nil then
				equip2ID		= json4lua_decode(userEquip2Json)
				table.insert(equipMent2ItemIDs, equip2ID)
			end
		end
	end
	return equipMent2ItemIDs
end

function IsEquipFateAvaliable( itemId, equipIDs )
	for i, currentID in ipairs(equipIDs) do
		if itemId == currentID then
			return true
		end
	end
	return false
end

function OnClosedFatDesView( self )
	FateDesView:setHide(true)
end

function ConfigFateDesInfo( index, heroId )
    local relationData          = FateDesTable[index]
    local equipFateData         = EquipFateTable[index]
    local bos                   = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(heroId) )
    bos:writeUTF8( json4lua_encode(relationData) )
    bos:writeUTF8( json4lua_encode(equipFateData) )
    bos:writeUTF8( json4lua_encode(TeamCids) )
    local bis                   = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FATE_INFO, bis, "FateInfoWindow")

    if true then
        return
    end
	FateDesInfoView:deleteAllSubView()
	
	local posY			= 0
	local labelPosX		= 0
	local richtextPosX	= 160
	local GapY			= 85
	local fontColor		= ""
	local cidJson		= nil
	local heroName		= ""
	local effectDes		= ""
	for i, currentrelation in ipairs(relationData) do
		if currentrelation.relation == nil then
			break
		end
		if currentrelation.avaliable then
			fontColor = FONT_COLOR_GREEN
		else
			fontColor = FONT_COLOR_TOOTH_WHITE
		end
		AddLabelView( FateDesInfoView, "fateName", labelPosX, posY,135, 22, AlignCenter,"Default-22", 22, fontColor, false, StrFlag1 .. currentrelation.relation.teamName .. StrFlag2 )
		local str	  = GetMultiLang("ml_EditTeamWindow&&and")
		local fateDes = AddRichTextView( FateDesInfoView, "fateDes", richtextPosX, posY - 2, 380, 85, false,"Default-22", 22, fontColor, false,"")
		fateDes:rtClear()
		local cidLen  = #currentrelation.relation.co_cid
		for j, currentCid in ipairs(currentrelation.relation.co_cid) do
			cidJson   = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. currentCid .. "&&cardName")
			if cidJson ~= nil then
				heroName = json4lua_decode(cidJson)
				str		 = str .. heroName
				if j < cidLen then
					str	 = str .. "、"
				end
			end
		end
		effectDes = ""
		for j, currentEffect in ipairs(currentrelation.relation.effectAttr) do
			effectDes = effectDes .. "，" .. GetAttribAllInfo(currentEffect[1],currentEffect[2])
		end
		fateDes:rtAppendText( str .. " " .. GetMultiLang("ml_EditTeamWindow&&in_same_team") .. effectDes, "Default-22", 22, fontColor, "" )
		
		posY = posY + GapY
	end
	
	for i, currentEquip in ipairs(equipFateData) do
		if currentEquip.relation == nil then
			break
		end
		if currentEquip.avaliable then
			fontColor = FONT_COLOR_GREEN
		else
			fontColor = FONT_COLOR_TOOTH_WHITE
		end
		AddLabelView( FateDesInfoView, "fateName", labelPosX, posY,135, 22, AlignCenter,"Default-22", 22, fontColor, false, StrFlag1 .. currentEquip.name .. StrFlag2 )
		local str	  = ""
		local fateDes = AddRichTextView( FateDesInfoView, "fateDes", richtextPosX, posY - 2, 380, 60, false,"Default-22", 22, fontColor, false,"")
		fateDes:rtClear()
		str			  = GetMultiLang("ml_EditTeamWindow&&equipment") .. " " .. currentEquip.name .. "，"
		effectDes	  = GetAttribAllInfo(currentEquip.relation[2],currentEquip.relation[3])
		fateDes:rtAppendText( str ..  effectDes, "Default-22", 22, fontColor, "" )
		
		posY 		  = posY + GapY - 10
	end
end

-- *************************************************
-- 设置队长
-- *************************************************
function OnSetLeader( self )
	local baseView		= nil
	local hintView		= nil
	local leaderFrame	= nil
	local heroId		= nil
	local requireLevel	= 0
	if SetLeaderMode == false then
		LeaderTransView	= {}
		LeaderTransIDs	= {}
		SetLeaderMode = true
		SetLeaderView:setHide(false)
		SetLeaderBtn:setHide(true)
        PetButton:setHide(true)
		if CheckAttriMode == true then
			OnAttriButtonClicked()
		end
		if CheckFateMode == true then
			OnFateButtonClicked()
		end
		
		for i=1, 5 do
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			hintView		= TeamViewTable[i].hintView
			hintView:setHide(true)
			if heroId ~= 0 and heroId ~= nil then
				leaderFrame = TeamViewTable[i].leaderFrame
				leaderFrame:setHide(false)
				table.insert(LeaderTransView, leaderFrame)
			end
		end
		table.insert(LeaderTransView, LeaderTitle)
		for i,transView in ipairs(LeaderTransView) do
			LeaderViewHideTrans(nil,nil,i)
		end
	else
		ClearLeaderTransIDs()
		SetLeaderMode = false
		SetLeaderView:setHide(true)
		SetLeaderBtn:setHide(false)
        
        if IsHidePetFunction() == true then
            PetButton:setHide(true)
        else
            PetButton:setHide(false)
        end
		for i=1, 5 do
			requireLevel	= 0
			heroId			= TeamInfo.data[CurrentTeamID][i]
			baseView		= TeamViewTable[i].baseView
			leaderFrame		= TeamViewTable[i].leaderFrame
			leaderFrame:setHide(true)
			if heroId == 0 or heroId == nil then
				if i == 4 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion4Level")
				elseif i == 5 then
					requireLevel = GetGlobalSettingsValueByKey("battleFormPostion5Level")
				end
				if PlayerLevel >= requireLevel then
					hintView	 = TeamViewTable[i].hintView
					hintView:setHide(false)
				end
			end
		end
		if NewLeaderPos ~= TeamInfo["leaderPos"] then
			MemberChanged = true
			ChangeLeaderData()
		end
	end
end

function ChangeLeaderData()
	TeamInfo["leaderPos"] = NewLeaderPos
end

function LeaderViewHideTrans( ft, c, ud )
    local transView = LeaderTransView[ud]
    if transView ~= nil then
        local transID = transView:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "LeaderViewGoToHideTrans", "LeaderViewShowTrans",ud)
        LeaderTransIDs[ud]  = transID
    end
end

function LeaderViewGoToHideTrans(ft, c, ud)
	LeaderTransView[ud]:setAlpha(c)
end
function LeaderViewShowTrans(ft, c, ud)
    local transView = LeaderTransView[ud]
    if transView ~= nil then
        LeaderTransIDs[ud] = transView:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "LeaderViewGoToShowTrans", "LeaderViewHideTrans",ud)
    end
end
function LeaderViewGoToShowTrans(ft, c, ud)
	LeaderTransView[ud]:setAlpha(c)
end

function ClearLeaderTransIDs()
    if LeaderTransIDs ~= nil then
        for i, currentTransID in ipairs(LeaderTransIDs) do
            cancelViewAnimation(currentTransID)
        end
    end
    LeaderTransIDs	 = {}
    LeaderTransView  = {}
end

function SetLeaderFlagPosition( index )
	local baseView = TeamViewTable[index].baseView
	if baseView ~= nil then
		LeaderFlag:setPosition(TeamView:getX() + baseView:getX(), TeamView:getY() + baseView:getY() - 10)
	end
end

-- *************************************************
-- 助威
-- *************************************************
function ConfigPartnerPosData()
    if PartnerPosData == nil then
    	PartnerPosData			= {}
    	local partnerPosJson	= DataCenterGetUserArchiveObjectString("UserArchive&&user_preference&&partnerPos")
    	if partnerPosJson ~= nil then
    		PartnerPosData		= json4lua_decode(partnerPosJson)
    	end
    end
end

function ConfigPartnerView()
	if HasPartnerRendered == true then
		return
	end
	HasPartnerRendered 	= true
	PartnerViewTable  	= {}
	CardWidth			= 105
	CardHeight			= 105
	CardPosX			= 5
	for i=1, 6 do
		RenderPartnerItem(i)
		CardPosX		= CardPosX + CardWidth
	end
end

function RenderPartnerItem( index )
	local baseView = AddView( PartnerView, "baseView" .. index, CardPosX, 0, CardWidth, CardHeight + 10, false, false )
	local bottomFrame  = AddImageView( baseView, "bottomFrame", 2, 2, 100, 100, false, false, false, "",true)
	local heroImage    = AddImageView( baseView, "heroImage", 4, 4, 97, 97, false, false, false, "",true)
	local topFrame     = AddImageView( baseView, "topFrame", 0, 0, CardWidth, CardHeight, false, false, false, "",true)
    local unLockHint   = AddLabelView( baseView, "unLockHint", 0, CardHeight - 35, CardWidth, 20, AlignCenter,FONT_TYPE, FONT_SIZE, "FFCCCCCC", false, "" )
	local elementIcon  = AddImageView( baseView, "elementIcon", 2, 2, 22, 22, false, false, false, "",true)
    local star1        = AddImageView( baseView, "star1", 44, CardHeight - 15, 18, 19, false, false, false, "png/ui/icons/small_star_1.png")
    local star2        = AddImageView( baseView, "star2", 36, CardHeight - 15, 34, 19, true, false, false, "png/ui/icons/small_star_2.png")
    local star3        = AddImageView( baseView, "star3", 27, CardHeight - 15, 51, 19, true, false, false, "png/ui/icons/small_star_3.png")
    local star4        = AddImageView( baseView, "star4", 19, CardHeight - 15, 68, 19, true, false, false, "png/ui/icons/small_star_4.png")
    local star5        = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_5.png")
    local star6         = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_6.png")
    local star7         = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_7.png")
    local star8         = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_8.png")
    local star9         = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_9.png")
    local star10         = AddImageView( baseView, "star5", 13, CardHeight - 15, 80, 19, true, false, false, "png/ui/icons/small_star_10.png")
    local clickBtn     = AddButtonView( baseView, index, 0, 0, CardWidth, CardHeight + 10, "OnPartnerClicked", "", 10, "", false, "", "", "", 1)
    
    local obj       = {}
    obj.baseView    = baseView
    obj.bottomFrame = bottomFrame
    obj.heroImage   = heroImage
    obj.topFrame    = topFrame
    obj.unLockHint  = unLockHint
    obj.elementIcon = elementIcon
    obj.clickBtn    = clickBtn
    obj.star1       = star1
    obj.star2       = star2
    obj.star3       = star3
    obj.star4       = star4
    obj.star5       = star5
    obj.star6       = star6
    obj.star7       = star7
    obj.star8       = star8
    obj.star9       = star9
    obj.star10      = star10
    table.insert(PartnerViewTable, obj)
end

function RefreshPartnerInfo()
	local baseView		= nil
	local bottomFrame	= nil
	local heroImage		= nil
	local topFrame		= nil
    local unLockHint    = nil
	local elementIcon	= nil
	local star1			= nil
	local star2			= nil
	local star3			= nil
	local star4			= nil
	local star5			= nil
    local star6         = nil
    local star7         = nil
    local star8         = nil
    local star9         = nil
    local star10        = nil
	local clickBtn		= nil
	local partnerID		= nil
	local heroDataJson	= nil
	local cardID		= nil
	local heroResId		= nil
	local heroCid		= nil
	local heroElement	= nil
	local elementURL	= nil
	local heroStarLevel	= nil
	local heroTalent	= nil
	local starTable		= nil
	local HeroImageUrl	= nil
	local topFrameUrl	= nil
	local bottomFrameUrl	= nil
	local userPartnerJson	= nil
	local userPartnerData	= nil
	for i=1, 6 do
        local viewObj   = PartnerViewTable[i]
		partnerID		= TeamInfo.partner[CurrentTeamID][i]
		baseView		= viewObj.baseView
		bottomFrame		= viewObj.bottomFrame
		heroImage		= viewObj.heroImage
		topFrame		= viewObj.topFrame
        unLockHint      = viewObj.unLockHint
		elementIcon		= viewObj.elementIcon
		clickBtn		= viewObj.clickBtn
		star1			= viewObj.star1
		star2			= viewObj.star2
		star3			= viewObj.star3
		star4			= viewObj.star4
		star5			= viewObj.star5
        star6           = viewObj.star6
        star7           = viewObj.star7
        star8           = viewObj.star8
        star9           = viewObj.star9
        star10          = viewObj.star10
		starTable		= {}
		table.insert(starTable, star1)
		table.insert(starTable, star2)
		table.insert(starTable, star3)
		table.insert(starTable, star4)
		table.insert(starTable, star5)
        table.insert(starTable, star6)
        table.insert(starTable, star7)
        table.insert(starTable, star8)
        table.insert(starTable, star9)
        table.insert(starTable, star10)
        unLockHint:setHide(true)
		for j=1, 10 do
			starTable[j]:setHide(true)
		end
		if partnerID ~= 0 and partnerID ~= nil then
			bottomFrame:setHide(false)
			heroImage:setHide(false)
			elementIcon:setHide(false)
			heroDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. partnerID .. "&&cardId")
			if heroDataJson ~= nil then
            	cardID 		    = json4lua_decode(heroDataJson)
            	heroResId 		= GetCardBaseInfoById(cardID, "resID")
            	heroTalent		= GetCardBaseInfoById(cardID, "talent")
            	heroElement		= GetCardBaseInfoById(cardID, "elementAttr")
            	heroStarLevel	= GetCardBaseInfoById(cardID, "starLevel")
            	heroCid  		= GetCardBaseInfoById(cardID, "cid")
            	table.insert(TeamCids ,heroCid)
            	elementURL      = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[heroElement] .. ".png"
            	HeroImageUrl 	= "png/role/" .. RoleResIDFilter(heroResId) .. "/portrait/" .. "3.png"
            	bottomFrameUrl, topFrameUrl = GetCardFrameByQuality(heroTalent)
                -- heroStarLevel = heroStarLevel + 3
            	starTable[heroStarLevel]:setHide(false)
            	thisGroup:RetainDynamicImage(elementURL)
            	thisGroup:RetainDynamicImage(HeroImageUrl)
            	thisGroup:RetainDynamicImage(bottomFrameUrl)
            	thisGroup:RetainDynamicImage(topFrameUrl)
            	elementIcon:setImage(elementURL)
            	bottomFrame:setImage(bottomFrameUrl)
            	heroImage:setImage(HeroImageUrl)
            	topFrame:setImage(topFrameUrl)
            end
		else
			bottomFrame:setHide(true)
			heroImage:setHide(true)
			elementIcon:setHide(true)
			userPartnerJson		= DataCenterGetUserArchiveObjectString("user_partner&&" .. i)
			if userPartnerJson ~= nil then
				userPartnerData	= json4lua_decode(userPartnerJson)
				if PlayerLevel >= userPartnerData.requireLevel and VIPLevel >= userPartnerData.requireVipLevel then
					local hasPosOpened = false
					for j, currentPos in ipairs(PartnerPosData) do
						if currentPos == i then
							hasPosOpened = true
							break
						end
					end
					if hasPosOpened == true then
						topFrameUrl	= "png/ui/frames/hero_frame_empty.png"
					else
						topFrameUrl	= "png/ui/frames/unlock_frame.png"
					end
				else
					topFrameUrl		= "png/ui/frames/lock_frame.png"
                    unLockHint:setHide(false)
                    unLockHint:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, userPartnerData.requireLevel) )
				end
			end
			thisGroup:RetainDynamicImage(topFrameUrl)
			topFrame:setImage(topFrameUrl)
		end
	end
end

function OnPartnerClicked(self)
	local pos 				= tonumber(self:getTag())
	local userPartnerJson	= nil
	local userPartnerData	= nil
	userPartnerJson		= DataCenterGetUserArchiveObjectString("user_partner&&" .. pos)
	if userPartnerJson ~= nil then
		userPartnerData	= json4lua_decode(userPartnerJson)
		if PlayerLevel >= userPartnerData.requireLevel then
			if VIPLevel >= userPartnerData.requireVipLevel then
				local hasPosOpened = false
				for i, currentPos in ipairs(PartnerPosData) do
					if currentPos == pos then
						hasPosOpened = true
						break
					end
				end
				if hasPosOpened == true then
					ChangeTeamMemberMode	= false
					ChoosedPosition			= pos
					SetShouldHideHeros()
				    SetAllHerosWindowMode("EditTeamWindow")
				    local partnerId = TeamInfo.partner[CurrentTeamID][pos]
				    if partnerId == nil or partnerId == 0 then
				    	sendEvent( EVENT_NO_NEED_UNLOAD, nil, "AllHerosWindow", true)
				    end
                    MainWindow:setEnable(false)
				    ShowWindowByName("AllHerosWindow", true)
				else
					local costCount	= 0
					local costType	= ""
					local obj		= {}
					if userPartnerData.coin > 0 then
						obj.type	= "coin"
						costCount 	= userPartnerData.coin
						costType	= GetMultiLang("ml_GeneralLang&&yuanbao")
					elseif userPartnerData.soul > 0 then
						obj.type	= "soul"
						costCount 	= userPartnerData.soul
						costType	= GetMultiLang("ml_GeneralLang&&soul")
					end
					obj.count		= costCount
					obj.pos			= pos
					ShowMessage(MainWindow, "hint", obj, GetMultiLang2("ml_EditTeamWindow&&unlock_partner_pos",2,costCount, costType), nil, nil, ExtendPartnerPos,nil)
				end
			else
				ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_GeneralLang&&hint_to_up_viplevel",1,userPartnerData.requireVipLevel), nil, nil, OnGotoRecharge,nil)
			end
		else
			ShowFloatMessage( GetMultiLang2("ml_GeneralLang&&lock_by_user_level",1,userPartnerData.requireLevel), 1 )
		end
	end
end

function ConfigPartnerAttribute()
    -- if HasCalculate == false then
        HasCalculate = true
    	CalculateExtraTeamCheerUpAttrib(TeamInfo.partner[CurrentTeamID])
    	PartnerAttribute = ExtraTeamGetCheerUpAttrib()
    	HpValue:setText( roundNumber(PartnerAttribute.HealthPoint) )
    	AttackValue:setText( roundNumber(PartnerAttribute.AtkPoint) )
    	DefValue:setText( roundNumber(PartnerAttribute.DefPoint) )
    	RecValue:setText( roundNumber(PartnerAttribute.RecuPoint) )
    -- end
end

function ExtendPartnerPos(obj)
	ExtandPos = obj.pos
	if obj.type == "coin" then
		local playerCoin		= 0
		local playerCoinJson 	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
		if playerCoinJson ~= nil then
	   		playerCoin		 	= json4lua_decode(playerCoinJson)
	   	end
	   	if playerCoin < obj.count then
	   		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
	   	else
	   		OnExtendPos()
	   	end
	elseif obj.type == "soul" then
		local playerSoul		= 0
		local playerSoulJson 	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&soul")
		if playerSoulJson ~= nil then
	   		playerSoul		 	= json4lua_decode(playerSoulJson)
	   	end
	   	if playerSoul < obj.count then
	   		ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_GeneralLang&&not_enough_to_exchange", 1, GetMultiLang("ml_GeneralLang&&soul")), nil, nil, OnGotoExchange, nil )
	   	else
	   		OnExtendPos()
	   	end
	end
end

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow", true)
end

function OnGotoExchange()
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_EXCHANGE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)
end

function OnExtendPos()
	MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "User.unlockPartnerPos"
    requestData[2] = {ExtandPos}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onExtendPosCallBack", 1)
end

function onExtendPosCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        table.insert(PartnerPosData,ExtandPos)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&partnerPos", json4lua_encode(PartnerPosData))
        RefreshPartnerInfo()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- *************************************************
-- 向导部分
-- *************************************************

GuideStep 				= 0
ClientEventData 		= nil
GuideEditEnding 		= false
GuideSecondEditEnding 	= false

function StartGuideMode()
    if GuideStep >= GUIDE_FINAL_STEP then
        MainWindow:setEnable(true)
        StartWeakGuide()
        return
    end
    IntoGuideMode()
    sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
    MainWindow:setEnable(true)
end

function GetGuideStep()
    local clientEventJson 	= DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData 		= {}
    if clientEventJson ~= nil then
        ClientEventData 	= json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep 			= ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end

function IntoGuideMode()
    local guideMessage = ""
    if GuideStep == GUIDE_EDIT_TEAM then
        RookieGuideRegisterGroup("EditTeamWindow")
        if GuideEditEnding == false then
            PlayVoicePrompt(3,6,MainWindow) -- 点击队伍空位，选择新的武侠上阵
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(TeamViewTable[3].baseView)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx,  ty)
            guideMessage = GetMultiLang("ml_Guide&&2_EditTeamWindow_Stage")
        else
            PlayVoicePrompt(3,8,MainWindow) -- 少侠果然一点就通，点击返回保存队伍阵型吧
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_LeftPart_BackButton)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx,  tcy - 30)
            guideMessage = GetMultiLang("ml_Guide&&2_EditTeamWindow_BackButton")
        end
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    elseif GuideStep == GUIDE_EDIT_TEAM_SECOND then
        RookieGuideRegisterGroup("EditTeamWindow")
        if GuideSecondEditEnding == false then
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(TeamViewTable[3].baseView)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx,  ty)
            guideMessage = GetMultiLang("ml_Guide&&6_EditTeamWindow_Stage")
        else
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_LeftPart_BackButton)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx,  tcy - 30)
            guideMessage = GetMultiLang("ml_Guide&&2_EditTeamWindow_BackButton")
        end
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    end
end

function RequestBackEndToRecordGuideStep(DataTable)
    if GuideStep == GUIDE_EDIT_TEAM or GuideStep == GUIDE_EDIT_TEAM_SECOND then
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        DataTable[3] = {obj, GuideStepName[GuideStep]}
        UpdateDateCenterForClientEvent()
        
        if ClientEventData.guide == GUIDE_CREATE_NAME then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( "ChangeNameWindow" )
            bos:writeBool( false )
            bos:writeBool( true )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        end
    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end

function OnCheckRuleInfo( self )
	RuleInfoView:setHide(false)
end

function OnHideRuleInfo( self )
	RuleInfoView:setHide(true)
end

function AnimationOnShowFateInfoView( )
    PartnerViewBg:setPositionTrans(PartnerViewBg:getX(),PartnerViewBg:getY(),PartnerViewBg:getX(),PartnerViewBg:getY()-20,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 1, "", "", "", 0)
    FateButtonView:setPositionTrans(FateButtonView:getX(),FateButtonView:getY(),FateButtonView:getX(),FateButtonView:getY()+70,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 1, "", "", "", 0)
    AttributeButtonView:setPositionTrans(AttributeButtonView:getX(),AttributeButtonView:getY(),AttributeButtonView:getX(),AttributeButtonView:getY()+70,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 1, "", "", "ShowInfoView", 0)
    
end

function ShowInfoView()
    InfoView:setHide(false)
    InfoView:setX(InfoView:getX()+640)
    InfoView:setPositionTrans(InfoView:getX(),InfoView:getY(),InfoView:getX()-640,InfoView:getY(),TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3 , 0, "", "", "", 0)
end

function ShowFateInfoView()

    InfoView:setHide(false)
    PartnerViewBg:setY(360)

    FateButtonOn:setHide(true)
    FateButtonView:setY(740)
    AttributeButtonView:setY(742)
end

InCount = 0
function IsShowFateInfoView()
    local levelJson = DataCenterGetUserArchiveObjectString("global_setting&&ShowPartnerInfoLevel&&value")
    local level = 1
    if levelJson ~= nil then
        level = json4lua_decode(levelJson)
    end
    if PlayerLevel > level then
        local flagShowJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
        if flagShowJson ~= nil then
            ClientEventData = json4lua_decode(flagShowJson)
        end
        if ClientEventData.showFlag ~= nil then
            ShowFateInfoView()
        else
            if InCount == 0 then
                AnimationOnShowFateInfoView()
                local obj = {}
                obj.showFlag = 1
                local guideData = {}
                guideData[1] = "User.recordClientEvent"
                guideData[2] = {obj}
                guideDataJsonStr = json4lua_encode( guideData )
                sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)
                UpdateDateCenterForClientEvent()
                InCount = InCount + 1
            else
                ShowFateInfoView()
            end
        end
    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end

function OnPetBtnClicked( self )
    if PlayerLevel < LimitLevel then
        ShowMessage(MainView, "tip", nil, GetMultiLang("ml_EditTeamWindow&&shenshouweikaiqi"), nil, nil, nil, nil, false)
        return
    end

    if CurChannel~=CHANNEL_APP_STORE then    --IOS版本不需要下载UI资源包
        if StartResourceAddonCheck(kResourceAddonTypeUI)==false then
            --提示下载资源包
            ShowDownLoadTip( kResourceAddonTypeUI )
            return
        else
            if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
                -- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
                SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallbackNoCheck )
            end
        end
    end
    SaveBackEndData()
    ShowWindowByName("MythicalAnimalsWindow", true)
end


-- *************************************************
-- 资源包下载相关逻辑 start
-- *************************************************

-- 显示 是否下载资源的提示面板/资源下载失败后是否重新下载面板
function ShowDownLoadTip( tipType )
    --弹出提示资源下载的面板
    local bos = ByteArrayOutputStream()                         
    bos:writeUTF8( thisGroup:getID() )
    bos:writeInt( tipType )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_RESOURCE_DOWN_LOAD_TIP, bis, "MessageLayer" )
end

-- 确定开始资源下载
function OnDownLoadResourceConfirmed()
    XCLOG( "Enter OnDownLoadResourceConfirmed")
    if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
        -- 校验之前是否点击过下载
        SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallback )
    else
        DownloadResourceAddon(false, false, true)
    end
end

-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallback")
    if success==true then
        --成功，开始下载
        DownloadResourceAddon(false, false, true) 
    else
        --失败
        ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 1 )
    end
end

CurrentBattleType = ""
BATTLE_TYPE_ELEMENT_ACTIVITY = "element_activity"
BATTLE_TYPE_LUNJIAN_ACTIVITY = "lunjian_activity"
--资源下载完成
function OnDownLoadResourceComplete()
    XCLOG( "Enter OnDownLoadResourceComplete" )
    --进行资源校验
    if CheckResourceAddonFlagFromStorage(kResourceAddonTypeUI)==false then
        XCLOG( "OnDownLoadResourceComplete check failed")
        ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_download_pack_check_failed"),3 )
        return
    end

    if CurrentBattleType==BATTLE_TYPE_ELEMENT_ACTIVITY then
        OnLunJianActivityTaskPressed()  --校验成功直接进入论剑，校验失败重弹下载面板
    elseif CurrentBattleType==BATTLE_TYPE_LUNJIAN_ACTIVITY then
        OnElementActivityTaskPressed()  --校验成功直接进入元素神坛，校验失败重弹下载面板
    end
end


-- 空回调，当用小号玩游戏时请求后台后回调用
function OnSetupUserAddonPreferenceCallbackNoCheck( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallbackNoCheck")
end
-- *************************************************
-- 资源包下载相关逻辑 end
-- *************************************************

-- *************************************************
-- 弱引导部分
-- *************************************************

function StartWeakGuide()
    local flagJson = DataCenterGetCustomData("EditTeamWeakGuideFlag")
    if flagJson ~= nil then
        WeakGuideFlag = json4lua_decode(flagJson)
    end
    if WeakGuideFlag == 1 then
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(TeamViewTable[4].baseView)
        RookieGuideRegisterGroup("EditTeamWindow")
        RookieGuideShowMultiFingerTip2Sec(0,tcx,ty)
    end
end

function SetWeakGuideFlag(needSendEvent)
    if WeakGuideFlag == 1 then
        ClearRookieGuideMask()
        if needSendEvent == true then
            sendEvent(EVENT_EDIT_PURPLE_CARD, nil, "AllHerosWindow", true)
        end
    end
end









