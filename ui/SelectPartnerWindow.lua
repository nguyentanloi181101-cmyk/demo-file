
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

AlignLeft = 0
AlignRight = 1
AlignCenter = 2
-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

CardBackgroundImageUrls = {}
CardBackgroundImageUrls[ELEMENT_FIRE] = "png/ui/frames/fire_bg.png"
CardBackgroundImageUrls[ELEMENT_WATER] = "png/ui/frames/water_bg.png"
CardBackgroundImageUrls[ELEMENT_THUNDER] = "png/ui/frames/thunder_bg.png"
CardBackgroundImageUrls[ELEMENT_LIGHT] = "png/ui/frames/bright_bg.png"
CardBackgroundImageUrls[ELEMENT_DARK] = "png/ui/frames/shadow_bg.png"

CardFrameImageUrls = {}
CardFrameImageUrls[ELEMENT_FIRE] = "png/ui/frames/fire_frame.png"
CardFrameImageUrls[ELEMENT_WATER] = "png/ui/frames/water_frame.png"
CardFrameImageUrls[ELEMENT_THUNDER] = "png/ui/frames/thunder_frame.png"
CardFrameImageUrls[ELEMENT_LIGHT] = "png/ui/frames/bright_frame.png"
CardFrameImageUrls[ELEMENT_DARK] = "png/ui/frames/shadow_frame.png"

CardElementImageUrls = {}
CardElementImageUrls[ELEMENT_FIRE] = "png/ui/icons/element_fire.png"
CardElementImageUrls[ELEMENT_WATER] = "png/ui/icons/element_water.png"
CardElementImageUrls[ELEMENT_THUNDER] = "png/ui/icons/element_thunder.png"
CardElementImageUrls[ELEMENT_LIGHT] = "png/ui/icons/element_bright.png"
CardElementImageUrls[ELEMENT_DARK] = "png/ui/icons/element_shadow.png"

WordZhuImageUrl = "png/ui/words/word_zhu.png"
CardFrameEmeptyUrl = "png/ui/frames/frame_empty.png"

FightingNumImageFileNames = {}
FightingNumImageFileNames[0] = "png/ui/numbers/fightingNum/0.png"
FightingNumImageFileNames[1] = "png/ui/numbers/fightingNum/1.png"
FightingNumImageFileNames[2] = "png/ui/numbers/fightingNum/2.png"
FightingNumImageFileNames[3] = "png/ui/numbers/fightingNum/3.png"
FightingNumImageFileNames[4] = "png/ui/numbers/fightingNum/4.png"
FightingNumImageFileNames[5] = "png/ui/numbers/fightingNum/5.png"
FightingNumImageFileNames[6] = "png/ui/numbers/fightingNum/6.png"
FightingNumImageFileNames[7] = "png/ui/numbers/fightingNum/7.png"
FightingNumImageFileNames[8] = "png/ui/numbers/fightingNum/8.png"
FightingNumImageFileNames[9] = "png/ui/numbers/fightingNum/9.png"

CardElementTypeIconSrcs = {}
CardElementTypeIconSrcs[1] = "png/ui/icons/element_fire.png"
CardElementTypeIconSrcs[2] = "png/ui/icons/element_water.png"
CardElementTypeIconSrcs[3] = "png/ui/icons/element_thunder.png"
CardElementTypeIconSrcs[4] = "png/ui/icons/element_light.png"
CardElementTypeIconSrcs[5] = "png/ui/icons/element_dark.png"

CardElementTypeWordSrcs = {}
CardElementTypeWordSrcs[1] = "png/ui/words/word_huo.png"
CardElementTypeWordSrcs[2] = "png/ui/words/word_shui.png"
CardElementTypeWordSrcs[3] = "png/ui/words/word_lei.png"
CardElementTypeWordSrcs[4] = "png/ui/words/word_guang.png"
CardElementTypeWordSrcs[5] = "png/ui/words/word_an.png"

CARD_QUALITY_TYPE_GREEN = "green"
CARD_QUALITY_TYPE_BLUE = "blue"
CARD_QUALITY_TYPE_PURPLE = "purple"
CARD_QUALITY_TYPE_ORANGE = "orange"
WeekGuideShown = false

NeedRefreshWindow = true
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
PartnerView = "parter_view"		--当前处于选择好友页面
PotionView = "potion_view"		--当前处于选择药水页面
CurrentView =  "parter_view"

LOCAL_EVENT_FRIEND_PAGE_CHANGED = 1
LOCAL_EVENT_TEAM_PAGE_CHANGED = 2

SelectedFriendInfo = nil		--所选中的好友信息
CurrentChapterId = nil			--当前关卡所在章节id
CurrentTaskId = nil				--当前所选关卡id
CurrentFriendPageNum = 1		--当前好友Page号
CurrentTeamPageNum = 1			--当前队伍Page号
ButtonTimerFlag = 1

BottomPartViewHideY = 960
BottomPartViewCurrentX = 0
BottomPartViewCurrentY = 0
MainInfoXOnPartner = 0
MainInfoXOnPoiton = -640
MainInfoY = 420

TaskInfoContainer = nil
FriendListContainer = nil
FriendPageView = nil
PlayerInfo = nil
UserCardTable = {}

UseFriendPartner = true 		--是否选择使用助阵好友（false时说明选择了神兽）
	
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
	XCLOG( "Enter SelectPartnerWindow onShow")
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
--	RetainDynamicImagesNeed()
	if CurrentView==PartnerView then
		SelectFriendTitle:setHide( false )
		PlayVoicePrompt(7, 1, MainWindow)							--请选择一名好友助阵
	end
	ShowWait( DoRealJobRefreshFriendInfo, MainWindow )
	-- ConfigPlayerInfo()
	-- ConfigUserCardInfo()
	-- StartGuideMode()
	-- ShowFingerOnNewestChapter()
 --    ShowScrollingTip("",SCROLLING_TIP_WINDOW,2)
    
 --    ChangeBackgroundType( BGTypePVEBattle )
    
 --    sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer" )
end

function RetainDynamicImagesNeed()
	local length = 1
	if PotionImagesNeedToRetain~=nil then
		XCLOG( "PotionImagesNeedToRetain is not nil")
		length = #PotionImagesNeedToRetain
		XCLOG( "length : " .. length )
		if length>0 then
			for i=1, length do
				thisGroup:RetainDynamicImage( PotionImagesNeedToRetain[i] )
			end
		end
	end
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local UserCardData = nil
    if userCardJson~=nil then
    	UserCardData = json4lua_decode(userCardJson)
    end
     
    UserCardTable = nil
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end
end

function GetCardCapacity()
	local json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxCapacity")
	XCLOG( "cardBoxCapacity is " .. json )
	local capacityCount = 0
	if json~=nil then
		local cardBoxCapacity = json4lua_decode( json )
		json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxAddNumPreLevel")
		XCLOG( "cardBoxAddNumPreLevel is " .. json )
		if json~=nil then
			local cardBoxAddNumPreLevel = json4lua_decode( json )
		    capacityCount = cardBoxCapacity.value + PlayerInfo.cardBoxLevel * cardBoxAddNumPreLevel.value
		end
	end
	XCLOG( "cardBoxCapacity is " .. capacityCount )
	return capacityCount
end

function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = {}
    if jsonStr~=nil then
    	XCLOG( "bagItems json is " .. jsonStr )
    	bagItems = json4lua_decode( jsonStr )
	    if (bagItems == nil) then
	        bagItems = {}
	    end
    else
    	bagItems = {}
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if jsonStr~=nil then
    	bagEquipments = json4lua_decode( jsonStr )
	    if (bagEquipments == nil) then
	        bagEquipments = {}
	    end
	else
		bagEquipments = {}
    end
	
	local json = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
	local bagCapacity = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
	local bagAddNumPreLevel = json4lua_decode( json )
	
    local bagMaxNum = bagCapacity.value + bagAddNumPreLevel.value * PlayerInfo.bagLevel

    local bagCurNum = 0
    for key, value in pairs (bagItems) do
        bagCurNum = bagCurNum + 1
    end


    for key, value in pairs (bagEquipments) do
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end

    local canPushNum = bagMaxNum - bagCurNum
    return canPushNum
end


TransIds = {}
function onHide()
	StopTimerAndTrans()
	if GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD then
        RookieGuideHideFingerTip()
    end
    
    if WeekGuideShown==true then
--		RookieGuideHideFingerTipSolo()
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
    --隐藏遮罩
	MainWindow_Mask:setHide(true)
	thisGroup:ReleaseAllDynamicImage()
end

--停止面板中的计时器和缓动，这里主要是指药品上“缺”字的闪动
function StopTimerAndTrans()
	local transIdLength = #TransIds
	for key, value in pairs(TransIds) do
		cancelViewAnimation(value) 
	end
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    WindowInitialization()
    
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function DoRealJobRefreshFriendInfo()
	XCLOG( "Enter DorealJob")

	if IsPlayerHavePet()==false then
		PetInfoView:setHide(true)
		TaskInfoContainer:setHide(false)
		UpdateTaskInfo( CurrentMissionInfo )
		SelectFriendTitle:setPosition( 85, 380 )
	else
		PetInfoView:setHide(false)
		TaskInfoContainer:setHide(true)
		UpdatePetView()
		SelectFriendTitle:setPosition( 85, 233 )
	end
	
   	--更新好友列表
   	if NeedRefreshWindow==true then
   		XCLOG( "Refresh FriendInfo")
   		UpdateHelperInfo()
   	end
   	UpdateFriendList()
	
   	CurrentView=PartnerView	
   	ConfigPlayerInfo()
	ConfigUserCardInfo()
	StartGuideMode()
	ShowFingerOnNewestChapter()
    ShowScrollingTip("",SCROLLING_TIP_WINDOW,2)
    
    ChangeBackgroundType( BGTypePVEBattle )
    
    sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer" )
end

function onEvent(msgid, is)
   	if msgid == EVENT_REFRESH_FRIEND then
   		CurrentChapterId = is:readUTF8();
	   	local missionInfoJson = is:readUTF8();
	   	XCLOG( "missionInfoJson1 : " .. missionInfoJson )
	   	CurrentMissionInfo = json4lua_decode( missionInfoJson )
	   	
	   	sortFunc = function(a,b) return b.id<a.id end
	   	local normalRewards = CurrentMissionInfo.rewardItems.normalRewards
	   	local rareRewards = CurrentMissionInfo.rewardItems.rareRewards
		table.sort( normalRewards, sortFunc )
		table.sort( rareRewards, sortFunc )
		CurrentMissionInfo.rewardItems.normalRewards = normalRewards
		CurrentMissionInfo.rewardItems.rareRewards = rareRewards
		
	   	CurrentTaskId = CurrentMissionInfo.id
	   	
	   	TaskInfoContainer:deleteAllSubView()
	   	MainInfoContainer:setPosition( MainInfoXOnPartner, MainInfoY)
	   	--更新标题信息
	   	local json = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentChapterId .. "&&name");
	   	local chapterName = json4lua_decode( json )
	   	MainWindow_TopLeftPanel_Title:setText( chapterName )
	   	--更新关卡信息
		if CurrentMissionInfo.type==2 then
			CurrentMissionInfo.isBoss = true
			else
			CurrentMissionInfo.isBoss = false
		end
		-- ShowWait( DoRealJobRefreshFriendInfo, MainWindow )
   	
    elseif msgid == LOCAL_EVENT_FRIEND_PAGE_CHANGED then
    	CurrentFriendPageNum = is:readInt()
    elseif msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    
	elseif msgid == EVENT_GAME_LOG_OUT then
		ClearOnLogOut()
		NeedRefreshWindow = true
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
    elseif msgid == EVENT_REFRESH_HELPER_INFO then
    	XCLOG( "Receive EVENT_REFRESH_HELPER_INFO")
    	NeedRefreshWindow = true
    	
    end
end

--初始化所有元件
function WindowInitialization()
	SelectFriendTitle = MainWindow_SelectFriendTitle
	MainInfoContainer = MainWindow_MainInfo
	TaskInfoContainer = MainWindow_TaskInfo
	FriendListContainer = MainWindow_MainInfo_FriendList
	TeamListContainer = MainWindow_MainInfo_BattleConfirm_TeamPart
	FriendPageView = AddPagesView(FriendListContainer, "friendPageView", 0, 0, 608, 455, false, false, kPagesViewLayoutFlat)
	FriendPageView:setPageFlipEventID( LOCAL_EVENT_FRIEND_PAGE_CHANGED )
	FriendPageView:setPageSwipeMode(true)
	FriendPageView:setPageIndicatorImg("png/ui/icons/page_view_mark_light.png", "png/ui/icons/page_view_mark_dark.png") 
	FriendPageView:setPageIndicatorPosition( 0 , 5, 5)
	FriendPageView:setForceClipPages( true )
	
    --FriendList的左右换页按钮
    FriendListScrollUpButton = MainWindow_MainInfo_FriendList_FriendListScrollUpButton
    FriendListScrollDownButton = MainWindow_MainInfo_FriendList_FriendListScrollDownButton
    FriendListScrollUpBtnTable = {MainWindow_MainInfo_FriendList_FriendListScrollUpButton_UpButton1, MainWindow_MainInfo_FriendList_FriendListScrollUpButton_UpButton2, MainWindow_MainInfo_FriendList_FriendListScrollUpButton_UpButton3}
    FriendListScrollDownBtnTable = {MainWindow_MainInfo_FriendList_FriendListScrollDownButton_DownButton1,MainWindow_MainInfo_FriendList_FriendListScrollDownButton_DownButton2,MainWindow_MainInfo_FriendList_FriendListScrollDownButton_DownButton3}
--    ChangePositionButton = MainWindow_MainInfo_BattleConfirm_ChangePositionButton
    AddButtonView( FriendListScrollUpButton, "friendListScrollUp", 0, 0, 46, 45, "OnFriendListScrollUpClicked", "", 10, "", false)
    AddButtonView( FriendListScrollDownButton, "friendListScrollDown", 0, 0, 46, 45, "OnFriendListScrollDownClicked", "", 10, "", false)

    SelectFriendTitle:setText( GetMultiLang("ml_SelectPartnerWindow&&select_friend_title") )
    
    InitButtonTimer()
    InitPetView()
end

function ClearOnLogOut()
	GuideStep = 0
	ClientEventData = nil
	GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
	GuideSelectFriendEnded = false
	TransIds = {}
	
	WeekGuideShown = false

	CurrentView =  "parter_view"
	
	SelectedFriendInfo = nil		--所选中的好友信息
	CurrentChapterId = nil			--当前关卡所在章节id
	CurrentTaskId = nil				--当前所选关卡id
	CurrentFriendPageNum = 1		--当前好友Page号
	CurrentTeamPageNum = 1			--当前队伍Page号
	ButtonTimerFlag = 1
	
--	TaskInfoContainer:deleteAllSubView()
	FriendPageView:deleteAllPages()
	FriendPageView:setHide( true )
	
	FriendPageIds = nil
	FriendItemBaseViews = nil
	FriendItemHeaderImageViews = nil
	FriendItemHeaderBaseImageViews = nil
	FriendItemHeaderMaskImageViews = nil
	FriendItemBaseMaskImageViews = nil
	FriendItemElementImageViews = nil
	FriendItemKungfuImageViews = nil
	-- FriendItemFriendlyValueTfs = nil
	FriendItemUserLevelTfs = nil
	FriendItemUserNameTfs = nil
	FriendItemFightingNumContainers = nil
	FriendItemBottomViews = nil
	FriendItemButtonViews = nil
	XCLOG( "Clear FriendItemButtonViews")
	
	FriendPageIds = {}
	FriendItemBaseViews = {}
	FriendItemHeaderImageViews = {}
	FriendItemHeaderBaseImageViews = {}
	FriendItemHeaderMaskImageViews = {}
	FriendItemBaseMaskImageViews = {}
	FriendItemElementImageViews = {}
	FriendItemKungfuImageViews = {}
	-- FriendItemFriendlyValueTfs = {}
	FriendItemUserLevelTfs = {}
	FriendItemUserNameTfs = {}
	FriendItemFightingNumContainers = {}
	FriendItemBottomViews = {}
	FriendItemButtonViews = {}
end

function UpdateTaskInfo( taskInfo )
	XCLOG( "Enter UpdateTaskInfo")
	Id = taskInfo.id
	Name = taskInfo.name
	Description = taskInfo.desc
	EnergyCost = taskInfo.energy
	BattleRounds = #taskInfo.subMissions
	isBoss = taskInfo.isBoss
	requiredLevel = taskInfo.requireLevel
	local rewardItems = taskInfo.rewardItems
	
	local AlignLeft = 0
	local AlignRight = 1
	local AlignCenter = 2
	
	local ListItemOffsetX = 0
	local ListItemOffsetY = 0
	local listItemWidth = 606
	local listItemHeight = 160
	local TitleLabelFontType = "Default-24"
	local TitleLabelFontSize = 24
	local DesLabelFontType = "Default-20"
	local DesLabelFontSize = 20
	
--	local EnergyCostTfOffsetX = 501
	local EnergyCostTfOffsetX = 426
--	local EnergyCostTfOffsetY = 61
	local EnergyCostTfOffsetY = 90
	local EnergyCostTfWidth = 80
	local EnergyCostTfHeight = 20
	local EnergyCostFontType = "Default-24"
	local EnergyCostFontSize = 24
	local EnergyCostFontColor = "FFDE6B26"
--	local BattleRoundTfOffsetY = 92
	local levelRequiredTfOffsetY = 60
	local BattleRoundTfOffsetY = 120
--	local NumTfOffsetX = 456
	local NumTfOffsetX = 501
	local NumTfWidth = 40
	local NumTfHeight = EnergyCostTfHeight
	local EnemyTypeContentOffsetX = 425
	local EnemyTypeContentWidth = 70
	
	local DropableItemInfos = rewardItems.normalRewards
	local DropableRareItemInfos = rewardItems.rareRewards
	local StarGot = 0
	
	if taskInfo.type==kGuanqiaTypeActivities then
		listItemWidth = 591
	else
		listItemWidth = 610
	end
	
	local baseview = AddView( TaskInfoContainer, Id, 0, 0, listItemWidth, listItemHeight, false, false )
	AddTaskBackground( baseview, taskInfo , listItemWidth, listItemHeight )
	AddTaskTitle( baseview, taskInfo )
	AddTaskHeader( baseview, taskInfo )
	AddTaskEnergyCost( baseview, taskInfo )
	AddTaskStars( baseview, taskInfo )
	AddTaskDropItems( baseview, taskInfo )
--	local background = AddImageView( baseview, "bg", 0, 0, ListItemWidth, ListItemHeight, false, false, false, "png/ui/windows/SelectBattleWindow/task_item_background.png")
--	if isBoss==true then
--		AddImageView( baseview, "titleBg", 6, 10, 594, 39, false, false, false, "png/ui/windows/SelectBattleWindow/task_boss_title_background.png")
--	else 
--		AddImageView( baseview, "titleBg", 16, 11, 553, 39, false, false, false, "png/ui/windows/SelectBattleWindow/task_item_header_background.png")
--	end
--	XCLOG( "Enter UpdateTaskInfo Step 1")
--	local titleTf = AddLabelView( baseview, "title", 102, 13, 360, 30, 0, TitleLabelFontType, TitleLabelFontSize, ffffffff, false, Name)
--	local levelRequiredTf = AddLabelView( baseview, "levelRequired", EnergyCostTfOffsetX, levelRequiredTfOffsetY, EnergyCostTfWidth, EnergyCostTfHeight, AlignLeft,
--											 EnergyCostFontType, EnergyCostFontSize, EnergyCostFontColor, false, "开启等级")
--	XCLOG( "Enter UpdateTaskInfo Step 2")
--	local energyCostTf = AddLabelView( baseview, "energyCost", EnergyCostTfOffsetX, EnergyCostTfOffsetY, EnergyCostTfWidth, EnergyCostTfHeight, AlignLeft,
--											 EnergyCostFontType, EnergyCostFontSize, EnergyCostFontColor, false, "体      力")
--	XCLOG( "Enter UpdateTaskInfo Step 3")
--	local battlRoundsTf = AddLabelView( baseview, "battleRounds", EnergyCostTfOffsetX, BattleRoundTfOffsetY, EnergyCostTfWidth, EnergyCostTfHeight, AlignLeft,
--											EnergyCostFontType, EnergyCostFontSize, EnergyCostFontColor, false, "回      合")
--	XCLOG( "Enter UpdateTaskInfo Step 4")
--	local levelRequiredNumTf = AddLabelView( baseview, "levelRequiredNum", NumTfOffsetX, levelRequiredTfOffsetY, NumTfWidth, NumTfHeight, AlignRight,
--											 EnergyCostFontType, EnergyCostFontSize, ffffffff, false, requiredLevel )
--	local energyCostNumTf = AddLabelView( baseview, "energyCostNum", NumTfOffsetX, EnergyCostTfOffsetY, NumTfWidth, NumTfHeight, AlignRight,
--											 EnergyCostFontType, EnergyCostFontSize, ffffffff, false, EnergyCost )
--	XCLOG( "Enter UpdateTaskInfo Step 5")
--	local battleRoundsNumTf = AddLabelView( baseview, "battleRoundsNum", NumTfOffsetX, BattleRoundTfOffsetY, NumTfWidth, NumTfHeight, AlignRight,
--											 EnergyCostFontType, EnergyCostFontSize, ffffffff, false, BattleRounds )
--	XCLOG( "Enter UpdateTaskInfo Step 6")
--	local descriptionTf = AddLabelView( baseview, "description", 35, 59, 360, 20, AlignLeft, EnergyCostFontType, EnergyCostFontSize, ffffffff, false, Description )
--	XCLOG( "Enter UpdateTaskInfo Step 7")
--	
--	--取消所有Label的点击事件--
--	titleTf:setTouchEnable(0)
--	energyCostTf:setTouchEnable(0)
--	battlRoundsTf:setTouchEnable(0)
----	enemyTypeTf:setTouchEnable(0)
--	energyCostNumTf:setTouchEnable(0)
--	battleRoundsNumTf:setTouchEnable(0)
----	enemyTypeContentTf:setTouchEnable(0)
--	descriptionTf:setTouchEnable(0)
--	
--	--可掉落物品
--	dropableItemTf = baseview:addControl("richtext")
--    dropableItemTf:setTag("dropableItemTf")
--    dropableItemTf:setSize(60, 60)
--    dropableItemTf:setPosition(30,82)
--    dropableItemTf:rtAppendText("掉落物品", EnergyCostFontType, EnergyCostFontSize, FONT_COLOR_ORANGE )
--    dropableItemTf:rtSetCenter(false)
--    dropableItemTf:setNeedClip(false)
--    dropableItemTf:setTouchEnable(0)
--    
--	--可掉落物品的图标
--    local DropableItemOffsetX = 85
--    local DropableItemOffsetY = 60
--    local DropableItemWidth = 83
--    local ItemImageWidth = 72
--    local ItemImageHeight = 72
--    if DropableItemInfos~=nil then
--	    local DropableItemIconSrc = nil
--	    local DropableItemBase = nil
--	    for key, value in pairs(DropableItemInfos) do
--	    	DropableItemIconSrc = value.icon
--	    	DropableItemBase = AddImageView( baseview, "itemBase" .. key, DropableItemOffsetX, DropableItemOffsetY, DropableItemWidth, DropableItemWidth, false, false, false, "png/ui/frames/item_bg.png")
--	    	AddImageView( baseview, "itemIcon" .. key, DropableItemOffsetX+5, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc)
--	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
--	    end
--    end
--    
--    if DropableRareItemInfos~=nil then
--	    for key, value in pairs(DropableRareItemInfos) do
--	    	DropableItemIconSrc = value.icon
--	    	DropableItemBase = AddImageView( baseview, "rareItemBase" .. key, DropableItemOffsetX, DropableItemOffsetY, DropableItemWidth, DropableItemWidth, false, false, false, "png/ui/frames/item_bg.png")
--	    	AddImageView( baseview, "rareItemIcon" .. key, DropableItemOffsetX + 5, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc)
--	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
--	    end    
--    end
--    
--	local json = nil
--    --当前关卡已经获得的星星等级
--    if taskInfo.type==1 or taskInfo.type==2 or tonumber(CurrentChapterId)==4003 then
--	    json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. Id .. "&&starLv" );
--	    if json~=nil and json~="" then
--			StarGot = json4lua_decode( json )    
--	    end
--	    local StarOffsetX = 449
--	    local StarOffsetY = 5
--	    local StarWidth = 44
--	    XCLOG( "Current Task Star is " .. StarGot)
--	    for i=1,StarGot do
--	    	AddImageView( baseview, "star" .. i, StarOffsetX, StarOffsetY, StarWidth, StarWidth, false, false, false, "png/ui/icons/battle_level_star.png")
--	    	StarOffsetX = StarOffsetX + StarWidth
--	    end
--    else
--    	local allBattleTimes = AllBattleTimes( Id )
--		local battleAttackedTimes = BattleAttackedTimes( Id )
--		local buyedTimes = MissionBuyedTimes( Id )
--		local vipPlusTimes = VipPlusTimes( Id )
--		local attackTimesLeft = allBattleTimes + buyedTimes - battleAttackedTimes
--		local buyedTimesLeft = vipPlusTimes - buyedTimes
--		local contentInfo = GetMultiLang2( "ml_SelectBattleWindow&&attack_times_left_tip" , 2, attackTimesLeft, buyedTimesLeft ) 
--		local timesLeftDesTfOffsetX = 250
--		local timesLeftDesTfOffsetY = 15
--		AddLabelView( baseview, "description1", timesLeftDesTfOffsetX, timesLeftDesTfOffsetY, 340, 24, AlignRight, "Default-24", 24, EnergyCostFontColor, false, contentInfo )
--    end
--    
--    if tonumber(CurrentChapterId)==4003 then
--		battlRoundsTf:setText( "剩余次数")
--		local allBattleTimes = AllBattleTimes( Id )
--		local battleAttackedTimes = BattleAttackedTimes( Id )
--		local buyedTimes = MissionBuyedTimes( Id )
--		battleRoundsNumTf:setText( allBattleTimes+buyedTimes-battleAttackedTimes )
--	end
end

MissionBackgroundImageSrcs = {}
MissionBackgroundImageSrcs[kGuanqiaTypeNormal] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeBoss] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeElite] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeActivities] = "png/ui/windows/SelectBattleWindow/task_item_background_normal_activity.png"
MissionBackgroundImageSrcs[kGuanqiaTypeHeros] = "png/ui/windows/SelectBattleWindow/task_item_background_heros.png"
MissionBackgroundImageSrcs[kGuanqiaTypeKylin] = "png/ui/windows/SelectBattleWindow/task_item_background_heros.png"
--添加关卡背景
function AddTaskBackground( baseview, missionInfo, listItemWidth, listItemHeight )
	XCLOG( "Enter AddTaskBackground")
	local imageWidth = 551
	local imageHeight = 159
	local offsetX = 0
	local missionType = missionInfo.type
	if missionType==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		imageWidth = 591
	end
	AddImageView( baseview, "bg", listItemWidth-imageWidth, 0, imageWidth, imageHeight, false, false, false, MissionBackgroundImageSrcs[missionType])
	XCLOG( "Background Image : " .. MissionBackgroundImageSrcs[missionType] )
end

--添加关卡标题
function AddTaskTitle( baseview, missionInfo )
	XCLOG( "Enter AddTaskTitle")
	local labelOffsetX = 133
	local labelOffsetY = 12
	local labelWidth = 140
	local labelHeight = 25
	local fontType = "Default-24"
	local fontSize = 24
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	AddLabelView( baseview, "battleRoundsNum", labelOffsetX-offsetXGap, labelOffsetY, labelWidth, labelHeight, AlignLeft,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, missionInfo.name )
end

TaskHeaderMaskImages = {}
TaskHeaderMaskImages[1] = "png/ui/windows/SelectBattleWindow/task_header_mask_gold.png"
TaskHeaderMaskImages[2] = "png/ui/windows/SelectBattleWindow/task_header_mask_silver.png"
TaskHeaderMaskImages[3] = "png/ui/windows/SelectBattleWindow/task_header_mask_normal.png"

HeadersNeedToRetain = {}

--添加关卡头像
function AddTaskHeader( baseview, missionInfo )
	XCLOG( "Enter AddTaskHeader")
	if missionType==kGuanqiaTypeActivities then
		return
	end
	local maskType = missionInfo.headerMaskType
	local backgroundWidth = 119
	local backgroundHeight = 119
	local maskWidth = 125
	local maskHeight = 150
	local headerImageWidth = 110
	local headerImageHeight = 110
	
	local headerHeroId = missionInfo.bossId
	if headerHeroId==nil or headerHeroId=="" then
		return
	end
	local key = "card_base&&" .. headerHeroId .. "&&resID"
	XCLOG( "AddTaskHeader key : " .. key )
	local json = DataCenterGetUserArchiveObjectString( key );
	XCLOG( "AddTaskHeader " .. headerHeroId .. " json : " .. json )
	local resID = nil
	if json~=nil  and json~="" then
		resID = json4lua_decode( json )
	end
	local backgroundImageSrc = "png/ui/windows/SelectBattleWindow/task_header_background.png"
	local heroImageSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "5.png"
	local backgroundX = (maskWidth-backgroundWidth)/2+3
	local backgroundY = (maskHeight-backgroundHeight)-9
	AddImageView( baseview, "headerBackground", backgroundX, backgroundY, backgroundWidth, backgroundHeight, false, false, false, backgroundImageSrc )
	AddImageView( baseview, "headerImage", backgroundX + (backgroundWidth-headerImageWidth)/2 , backgroundY + (backgroundWidth-headerImageWidth)/2, headerImageWidth, headerImageHeight, false, false, false, heroImageSrc )
	AddImageView( baseview, "headerMask", 0, 0, maskWidth, maskHeight, false, false, false, TaskHeaderMaskImages[maskType] )
	XCLOG( "Exit AddTaskHeader")
end

--添加关卡所需体力
function AddTaskEnergyCost( baseview, missionInfo )
	XCLOG( "Enter AddTaskEnergyCost")
	local labelOffsetX = 130
	local labelOffsetY = 65
	local labelWidth = 105
	local labelHeight = 25
	local offsetXGap = 0
	local fontType = "Default-24"
	local fontSize = 24
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	local content = GetMultiLang2( "ml_SelectBattleWindow&&energy_cost", 1, missionInfo.energy )
	AddLabelView( baseview, "energyCost", labelOffsetX-offsetXGap, labelOffsetY, labelWidth, labelHeight, AlignLeft,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, content )
end

--添加关卡当前星级
function AddTaskStars( baseview, missionInfo )
	XCLOG( "Enter AddTaskStars")
	local type = missionInfo.type
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionInfo.id .. "&&starLv" );
	
	local starGot = 0
	if json~=nil and json~="" then
		XCLOG( "starLv is " .. json)
		starGot = json4lua_decode( json )
	end
	if starGot<1 then
		starGot = 0
		NewestTaskId = Id
--		return
	end
	
	local starOffsetX = 130
	local starOffsetY = 100
	local gapX = 2
	local starWidth = 36
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	for i=1,starGot do
		AddImageView( baseview, "star" .. i, starOffsetX-offsetXGap, starOffsetY, starWidth, starWidth, false, false, false, "png/ui/icons/battle_level_star.png")
		starOffsetX = starOffsetX + starWidth + gapX
	end
	for i=starGot+1,3 do
		AddImageView( baseview, "star" .. i, starOffsetX-offsetXGap, starOffsetY, starWidth, starWidth, false, false, false, "png/ui/windows/SelectBattleWindow/task_star_dark.png")
		starOffsetX = starOffsetX + starWidth + gapX
	end
end

ImagesNeedToRetain = {}
--添加关卡掉落物品
function AddTaskDropItems( baseview, missionInfo )
	XCLOG( "Enter AddTaskDropItems")
	local DropableItemInfos = missionInfo.rewardItems.normalRewards
	local DropableRareItemInfos = missionInfo.rewardItems.rareRewards
	--可掉落物品的图标
    local DropableItemOffsetX = 260
    local DropableItemOffsetY = 70
    local DropableItemWidth = 83
    local ItemImageWidth = 72
    local ItemImageHeight = 72
    local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
    if DropableItemInfos~=nil then
	    local DropableItemIconSrc = nil
	    local DropableItemBase = nil
	    for key, value in pairs(DropableItemInfos) do
	    	DropableItemIconSrc = value.icon
--	    	DropableItemBase = AddImageView( baseview, "itemBase" .. key, DropableItemOffsetX-offsetXGap, DropableItemOffsetY, DropableItemWidth, DropableItemWidth, false, false, false, "png/ui/frames/item_bg.png")
--	    	XCLOG( "DropableNormalItemIconSrc : " .. DropableItemIconSrc )
	    	AddImageView( baseview, "itemIcon" .. key, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc, true )
	    	table.insert( ImagesNeedToRetain, DropableItemIconSrc )
	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
	    end
    end
    
    if DropableRareItemInfos~=nil then
	    for key, value in pairs(DropableRareItemInfos) do
	    	DropableItemIconSrc = value.icon
--	    	DropableItemBase = AddImageView( baseview, "rareItemBase" .. key, DropableItemOffsetX, DropableItemOffsetY, DropableItemWidth, DropableItemWidth, false, false, false, "png/ui/frames/item_bg.png")
	    	AddImageView( baseview, "rareItemIcon" .. key, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc,true)
	    	table.insert( ImagesNeedToRetain, DropableItemIconSrc )
	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
	    end    
    end
end

--指定关卡可以攻击的总次数
function AllBattleTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	return missionInfo.attackLimit
end

function MissionBuyedTimes( missionId )
	local buyedTimes = 0
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&buyCount" )
--	XCLOG( "Mission dataStr is " .. DataCenterGetUserArchiveObjectString( "user_mission&&data&&" .. missionId ) )
	if json~=nil then
		XCLOG( "Mission dataStr is " .. json  )
		buyedTimes =json4lua_decode( json )
	end
	return buyedTimes
end

--VIP允许进行攻击的次数
function VipPlusTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&vipPoint" )
	local vipPoint = json4lua_decode( json )
	local vipLevel = DataCenterVipExp2Level( vipPoint )
	local vipPlusTimeSum = 0
	if missionInfo.type==3 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&eliteMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	elseif missionInfo.type==4 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	elseif missionInfo.type==5 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityWeeklyMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	end
	XCLOG( "vipPlusTimeSum is " .. vipPlusTimeSum)
	return vipPlusTimeSum	
end

--指定关卡已经攻击过的次数
function BattleAttackedTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&count")
	local attackedCount = 0
	if json~=nil and json~="" then
		attackedCount = json4lua_decode( json )
	end
	return attackedCount
end

function AnimateToView( viewName )
	if CurrentView~=viewName then
		if viewName==PartnerView then
			MainInfoContainer:setPositionTrans(MainInfoXOnPoiton, MainInfoY, MainInfoXOnPartner, MainInfoY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
		else
			MainInfoContainer:setPositionTrans(MainInfoXOnPartner, MainInfoY, MainInfoXOnPoiton, MainInfoY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
		end
	end
end

function OnGoBackButtonPressed( self )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

-- *************************************************
-- 好友列表
-- *************************************************

function UpdateFriendList()
	local FriendLength = #FriendInfos
	local index = 1
	local FriendListOffsetX = 0
	local FriendListOffsetY = 0
	local FriendListGapX = 1
	local FriendListGapY = 0
	local FriendItemWidth = 303
	local FriendItemHeight = 153
	local PageItemCount = 6
	local PageNum = 1
	local TempPageView = nil
--    FriendPageIds = nil
--	FriendPageIds = {}
	local n = 1
	XCLOG( "Friend List Count is :" .. FriendLength )
	XCLOG( "FriendItemBaseViews length is " .. #FriendItemBaseViews )
	while FriendLength~=0 do
		FriendListOffsetX = 0
		FriendListOffsetY = 0
		if FriendPageIds[PageNum]==nil then
			XCLOG( "Add Page To FriendPageView")
			FriendPageIds[PageNum] = FriendPageView:addPage( PageNum, 608, 455 )
		end
		TempPageView = FriendPageView:getPageView( FriendPageIds[PageNum] )
		n = 1
		XCLOG( "Current index is :" .. index )
		while n<PageItemCount do
			FriendListOffsetX = 0
			for i=0,1 do
				XCLOG( "Current FriendIndex Num is : " .. PageNum )
				if FriendItemBaseViews[index]~=nil then
					if FriendItemBaseViews[index]:isHide()==true then
						FriendItemBaseViews[index]:setHide( false )					
					end
					UpdateSingleFriendListItem( index )
				else
					AddItemToFriendList( TempPageView, index, FriendListOffsetX, FriendListOffsetY, FriendItemWidth, FriendItemHeight )
				end
				
				FriendListOffsetX = FriendListOffsetX + FriendItemWidth + FriendListGapX
				index = index + 1
				n = n + 1
				if index>FriendLength then
					local FriendItemViewLength = #FriendItemBaseViews
--					XCLOG( "Friend List Count is :" .. FriendLength )
--						XCLOG( "FriendItemBaseViews length is " .. #FriendItemBaseViews )
					if FriendLength<FriendItemViewLength then
						XCLOG( "Friend List Count is :" .. FriendLength )
						XCLOG( "FriendItemBaseViews length is " .. #FriendItemBaseViews )

						for i_f=FriendItemViewLength, FriendLength+1, -1 do
							XCLOG( "SetHideBaseView " .. i_f  )
							RemoveSingleFriendListItem( i_f )
--							FriendItemBaseViews[i]:setHide( true )
						end

-- 						for i_f=FriendLength+1, FriendItemViewLength do
-- 							XCLOG( "SetHideBaseView " .. i_f  )
-- 							RemoveSingleFriendListItem( i_f )
-- --							FriendItemBaseViews[i]:setHide( true )
-- 						end
					end
					
					local pageLength = #FriendPageIds
					XCLOG( "PageIds BeforeChange" .. json4lua_encode( FriendPageIds ) )
					if PageNum<pageLength then
						for i_p=pageLength,PageNum+1,-1 do
							XCLOG( "Current I_P" .. i_p)
							FriendPageView:deletePage( FriendPageIds[i_p] )
							table.remove( FriendPageIds, i_p )
							XCLOG( "Current PageIds " .. json4lua_encode( FriendPageIds ) )
						end

						-- for i_p=PageNum+1,pageLength do
						-- 	XCLOG( "Current I_P" .. i_p)
						-- 	FriendPageView:deletePage( FriendPageIds[i_p] )
						-- 	table.remove( FriendPageIds, i_p )
						-- 	XCLOG( "Current PageIds " .. json4lua_encode( FriendPageIds ) )
						-- end
					end
					FriendPageView:setCurrentPage( FriendPageIds[1] )
					FriendPageView:setHide( false )
					return
				end
			end
			FriendListOffsetY = FriendListOffsetY + FriendItemHeight
			XCLOG( "n :" ..n )
		end
		PageNum = PageNum +1 
	end
	FriendPageView:setCurrentPage( FriendPageIds[1] )
end

FriendPageIds = {}
FriendItemBaseViews = {}
FriendItemBgImageViews = {}
FriendItemHeaderBaseImageViews = {}
FriendItemHeaderImageViews = {}
FriendItemHeaderMaskImageViews = {}
FriendItemBaseMaskImageViews = {}
FriendItemElementImageViews = {}
FriendItemKungfuImageViews = {}
-- FriendItemFriendlyValueTfs = {}
FriendItemUserLevelTfs = {}
FriendItemUserNameTfs = {}
FriendItemFightingNumContainers = {}
FriendHeaderImageSrcs = {}
FriendItemBottomViews = {}
FriendItemButtonViews = {}

function RemoveSingleFriendListItem( itemIndex )
	XCLOG( "Enter RemoveSingleFriendListItem itemIndex : " .. itemIndex )
	local parentView = FriendItemBaseViews[itemIndex]:getSuper()
	FriendItemBaseViews[itemIndex]:deleteAllSubView()
	parentView:deleteSubView( FriendItemBaseViews[itemIndex]:getTag() )
	
	FriendItemBaseViews[itemIndex] = nil
	FriendItemHeaderImageViews[itemIndex] = nil
	FriendItemHeaderBaseImageViews[itemIndex] = nil
	FriendItemHeaderMaskImageViews[itemIndex] = nil
	FriendItemBaseMaskImageViews[itemIndex] = nil
	FriendItemElementImageViews[itemIndex] = nil
	FriendItemKungfuImageViews[itemIndex] = nil
	-- FriendItemFriendlyValueTfs[itemIndex] = nil
	FriendItemUserLevelTfs[itemIndex] = nil
	FriendItemUserNameTfs[itemIndex] = nil
	FriendItemFightingNumContainers[itemIndex] = nil
	FriendItemBottomViews[itemIndex] = nil
	FriendItemButtonViews[itemIndex] = nil
	
	table.remove( FriendItemBaseViews, itemIndex )
	table.remove( FriendItemHeaderBaseImageViews, itemIndex )
	table.remove( FriendItemHeaderImageViews, itemIndex )
	table.remove( FriendItemHeaderMaskImageViews, itemIndex )
	table.remove( FriendItemBaseMaskImageViews, itemIndex )
	table.remove( FriendItemElementImageViews, itemIndex )
	table.remove( FriendItemKungfuImageViews, itemIndex )
	-- table.remove( FriendItemFriendlyValueTfs, itemIndex )
	table.remove( FriendItemUserLevelTfs, itemIndex )
	table.remove( FriendItemUserNameTfs, itemIndex )
	table.remove( FriendItemFightingNumContainers, itemIndex )
	table.remove( FriendItemBottomViews, itemIndex )
	table.remove( FriendItemButtonViews, itemIndex )
end

function UpdateSingleFriendListItem( itemIndex )
	XCLOG( "UpdateSingleFriendListItem " .. itemIndex )
	local ItemInfo = FriendInfos[itemIndex]
	local HeroImage = "png/role/" .. RoleResIDFilter(ItemInfo.resID) .. "/portrait/" .. "3.png"
	XCLOG( "HeroImage is " .. HeroImage)
	local MaskImageUrlStartPart = "png/ui/frames/"
	local MaskImageUrlEndPart = "_frame.png"
	if ItemInfo==nil then
		XCLOG( "ItemInfo is nil")
		return
	end
	XCLOG( "UpdateSingleFriendListItem  ItemInfo:" .. json4lua_encode(ItemInfo) )
	local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( ItemInfo.talent )
	if ItemInfo.isFriend==true then
		thisGroup:RetainImage("png/ui/generalBackground/friend_leader_base.png")
		thisGroup:RetainImage("png/ui/generalBackground/friend_leader_base_mask.png")
		FriendItemBgImageViews[itemIndex]:setImage( "png/ui/generalBackground/friend_leader_base.png" )
		if HeroImage~=nil then
--			if FriendHeaderImageSrcs[HeroImage]==nil then
				thisGroup:RetainDynamicImage(HeroImage)
--				FriendHeaderImageSrcs[HeroImage] = 1
--			end
			FriendItemHeaderBaseImageViews[itemIndex]:setImage( qualityTypeBGUrl )
			FriendItemHeaderImageViews[itemIndex]:setImage( HeroImage )
			FriendItemHeaderMaskImageViews[itemIndex]:setImage( qualityTypeFrameUrl )
		end
		FriendItemBaseMaskImageViews[itemIndex]:setImage( "png/ui/generalBackground/friend_leader_base_mask.png" )
	else
		thisGroup:RetainImage("png/ui/generalBackground/stranger_leader_base.png")
		FriendItemBgImageViews[itemIndex]:setImage( "png/ui/generalBackground/stranger_leader_base.png" )
		if HeroImage~=nil then
--			if FriendHeaderImageSrcs[HeroImage]==nil then
				thisGroup:RetainDynamicImage(HeroImage)
				FriendHeaderImageSrcs[HeroImage] = 1
--			end
			FriendItemHeaderBaseImageViews[itemIndex]:setImage( qualityTypeBGUrl )
			FriendItemHeaderImageViews[itemIndex]:setImage( HeroImage )
			FriendItemHeaderMaskImageViews[itemIndex]:setImage( qualityTypeFrameUrl )
		end
		FriendItemBaseMaskImageViews[itemIndex]:setImage( "png/ui/generalBackground/stranger_leader_base_mask.png" )
	end
	FriendItemElementImageViews[itemIndex]:setImage( "png/ui/icons/element_" .. CARD_ELEMENT_DICT[ItemInfo.elementAttr] .. ".png" )
	SetHeroPracticeInternalBadgeImages(FriendItemKungfuImageViews[itemIndex], 1)

	XCLOG( "ItemInfo.player_info.level : " .. ItemInfo.player_info.level)
	FriendItemUserLevelTfs[itemIndex]:setText( GetMultiLang2( "ml_SelectPartnerWindow&&level" , 1,  tostring(ItemInfo.player_info.level) )  )

	FriendItemUserNameTfs[itemIndex]:setText( ItemInfo.player_info.customName )
	UpdateFightingNum( FriendItemFightingNumContainers[itemIndex], ItemInfo.player_info.battlePoint)
	
	--更新武侠当前星级
	FriendItemBottomViews[itemIndex]:deleteAllSubView()
	AddHeroStarsToContainer( FriendItemBottomViews[itemIndex],ItemInfo )
end

function AddHeroStarsToContainer( containerView, itemInfo )
	XCLOG( "Enter AddHeroStarsToContainer")
	containerView:deleteAllSubView()
	local containerWidth = containerView:getWidth()
	local containerHeight = containerView:getHeight()
	
	local currStarLevel = itemInfo.starLevel
	local maxStarLevel = itemInfo.maxStarLevel
	
	
	local startImageWidth = 18
	local starImagesWidth
	if maxStarLevel > 5 then
		starImagesWidth = startImageWidth * 5
	else
		starImagesWidth = maxStarLevel * startImageWidth
	end
	local currStarX =  int( ( containerWidth - starImagesWidth ) / 2 )
	currStarLevel = currStarLevel 
	maxStarLevel = maxStarLevel
	if currStarLevel < 6 then
		if maxStarLevel > 5 then
			maxStarLevel = 5
		end
		for i=1, currStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
			currStarX = currStarX + 18
		end
		for i=currStarLevel+1, maxStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/big_star_off.png" )
			currStarX = currStarX + 18
		end
	else
		currStarLevel = currStarLevel - 5 
		for i=1,5 do
			if i <= currStarLevel then
				AddImageView(containerView, "herostar", currStarX, -7, 25, 26, false, false, false,"png/ui/icons/big_star_on.png" )
				currStarX = currStarX + 18
			else
				AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
				currStarX = currStarX + 18
			end
		end
	end
end

function AddItemToFriendList( container, itemIndex,listOffsetX, listOffsetY, itemWidth, itemHeight )
	XCLOG( "Enter AddItemToFriendList FriendInfos:" .. tostring(json4lua_encode(FriendInfos)))
	local ItemInfo = FriendInfos[itemIndex]
	BaseView = AddView( container, itemIndex, listOffsetX, listOffsetY, itemWidth, itemHeight, true, false )
	FriendItemBaseViews[itemIndex] = BaseView
	local UserLevelText = "等级 "
	local HeroImage = "png/role/" .. RoleResIDFilter(ItemInfo.resID) .. "/portrait/" .. "3.png"
	local MaskImageUrlStartPart = "png/ui/frames/"
	local MaskImageUrlEndPart = "_frame.png"
	if ItemInfo==nil then
		XCLOG( "ItemInfo is nil")
	end
	local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( ItemInfo.talent )
	XCLOG( "ItemInfo.talent : " .. ItemInfo.talent)
	if ItemInfo.isFriend==true then
		FriendItemBgImageViews[itemIndex] = AddImageView(BaseView, "base", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/generalBackground/friend_leader_base.png")
		if HeroImage~=nil then
			FriendItemHeaderBaseImageViews[itemIndex] = AddImageView(BaseView, "headerBase", 10, 43, 100, 100, false, false, false, qualityTypeBGUrl )
			FriendItemHeaderImageViews[itemIndex] = AddImageView(BaseView, "headerImage", 12, 45, 97, 97, false, false, false,HeroImage  )
			
			FriendItemHeaderMaskImageViews[itemIndex] = AddImageView(BaseView, "headerMask", 8, 41, 105, 105, false, false, false, qualityTypeFrameUrl )
		end
		FriendItemBaseMaskImageViews[itemIndex] = AddImageView(BaseView, "baseMask", 3, 3, 297, 147, false, false, false, "png/ui/generalBackground/friend_leader_base_mask.png")
	else
		FriendItemBgImageViews[itemIndex] = AddImageView(BaseView, "base", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/generalBackground/stranger_leader_base.png")
		if HeroImage~=nil then
			FriendItemHeaderBaseImageViews[itemIndex] = AddImageView(BaseView, "headerBase", 10, 43, 100, 100, false, false, false, qualityTypeBGUrl )
			FriendItemHeaderImageViews[itemIndex] = AddImageView(BaseView, "headerImage", 12, 45, 97, 97, false, false, false,HeroImage  )
			FriendItemHeaderMaskImageViews[itemIndex] = AddImageView(BaseView, "headerMask", 8, 41, 105, 105, false, false, false, qualityTypeFrameUrl )
		end
		FriendItemBaseMaskImageViews[itemIndex] = AddImageView(BaseView, "baseMask", 3, 3, 297, 147, false, false, false, "png/ui/generalBackground/stranger_leader_base_mask.png")
		-- FriendItemFriendlyValueTfs[itemIndex] = AddLabelView(BaseView, "friendlyValue", 156, 112, 110, 27, AlignLeft, "Default-20", 20, "ffffffff", true, "")
	end
	FriendItemElementImageViews[itemIndex] = AddImageView(BaseView, "elementType", 12, 45, 17, 17, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[ItemInfo.elementAttr] .. ".png")

	-- XCLOG( "sssyyy ItemInfo: " .. json4lua_encode(ItemInfo))
	leaderCardIDForKungfu = 0
	for k, v in pairs(ItemInfo.user_card) do
		leaderCardIDForKungfu = k		
	end
	FriendItemKungfuImageViews[itemIndex] = CreateHeroPracticeInternalBadgeImages(BaseView, "kungfu", 30, 44, 19, 19)
	local kungfuAwake = 1
	if ItemInfo.user_card[leaderCardIDForKungfu].kungfu ~= nil then
		kungfuAwake = ItemInfo.user_card[leaderCardIDForKungfu].kungfu.awake
	end
	SetHeroPracticeInternalBadgeImages(FriendItemKungfuImageViews[itemIndex], kungfuAwake)


	XCLOG( " ItemInfo.player_info.level : " .. ItemInfo.player_info.level )
	FriendItemUserLevelTfs[itemIndex] = AddLabelView(BaseView, "userLevel", 19, 11, 83, 27, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang2( "ml_SelectPartnerWindow&&level" ,1,  ItemInfo.player_info.level ) )
	FriendItemUserNameTfs[itemIndex] = AddLabelView(BaseView, "userName", 130, 11, 150, 27, AlignRight, "Default-20", 20, "ffffffff", false, ItemInfo.player_info.customName)
	XCLOG( "ItemInfo.player_info.customName : " .. ItemInfo.player_info.customName)
	FriendItemFightingNumContainers[itemIndex] = AddView(BaseView, "fightingNUm", 171, 57, 120, 40, false, false)
	XCLOG("OK ShOW fightingNUm @@@@@@@" .. tostring(ItemInfo.fightingNum))
	UpdateFightingNum( FriendItemFightingNumContainers[itemIndex], ItemInfo.player_info.battlePoint )
	-- FriendItemFightingNumContainers[itemIndex]:setHide(true)
	FriendItemBottomViews[itemIndex] = AddView( BaseView, "bottomView", 8, 130, 105, 19, true, false )
	AddHeroStarsToContainer( FriendItemBottomViews[itemIndex], ItemInfo  )
	
	local tmpButtonView = AddButtonView(BaseView, "button", 0, 0, itemWidth, itemHeight, "OnSelectFriend", "", 0, 0, false, "", "", "")
	XCLOG( "Add FriendItemButtonViews itemIndex : " .. itemIndex )
	if tmpButtonView~=nil then
		XCLOG( "tmpButtonView != nil ")
	end

	FriendItemButtonViews[itemIndex] = tmpButtonView
	tmpButtonView:setDefaultClick(false)
	return BaseView
end

--更新战斗力数值--
function UpdateFightingNum( baseView, value )
	if value>999999 then
		value=999999
	end
	baseView:deleteAllSubView()
	local FightingNumView = nil
	local NumWidth = 31
	local NumHeight = 40
	local NumGap = -14
	local Nums = {}
	
	local PowValue = 0
	
	--创建有效数字数组--
	while value>0 do
		PowValue = value % 10
		value = int(value / 10)
		table.insert( Nums,PowValue )
	end
	--为数字赋值--
	local NumLength = #Nums
	local OffsetX = 0
	for i=1,NumLength do
		AddImageView( baseView, i, OffsetX, 0, NumWidth, NumHeight, false, false, false, FightingNumImageFileNames[ table.remove( Nums ) ] )
		OffsetX = OffsetX + NumWidth + NumGap
	end
end

function OnSelectFriend( self )
	local ParentView = self:getSuper()
	local SelectedFriendIndex = ParentView:getTag()
	local num = tonumber(SelectedFriendIndex)
	if num~=nil then
		XCLOG( "SelectedFriend index is " .. num )
		SelectedFriendInfo = FriendInfos[num]
	end
--	sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)
	SelectFriendTitle:setHide( true )
	UseFriendPartner = true
	OnStartBattleBtnPressed()
	do return end



	AnimateToView( ParterView )
	CurrentView = PotionView
	MainWindow:setDelayEvent( 0.05, "PotionWindowInitialization", 0 )
	MainWindow:setDelayEvent( 0.05, "BottomPanelOnShow", 0 )
	if WeekGuideShown==true then
--		RookieGuideHideFingerTipSolo()
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
--	PotionWindowInitialization()
	
	BottomPartView:setHide(false)
--	BottomPanelOnShow()
	GuideSelectFriendEnded = true
	
	if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20404 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20604 )
	end
end

function UpdateHelperInfo()
	FriendInfos = nil
	FriendInfos = {}

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&help_friends");
	XCLOG( "HelpFriends JsonStr is : " .. json )
	local helperInfo = json4lua_decode( json );
	
	local friendHelperInfo = helperInfo.friends;
	XCLOG( "EnterUpdateHelperInfo getfriendInfo")
	local strangerHelperInfo = helperInfo.random;
	XCLOG( "EnterUpdateHelperInfo strangerHelperInfo")
	local friendHelperLength = #friendHelperInfo;
	XCLOG( "EnterUpdateHelperInfo friendHelperLength is : " .. friendHelperLength )
	local strangerHelperInfoLength = #strangerHelperInfo;
	XCLOG( "EnterUpdateHelperInfo strangerHelperInfoLength is : " .. strangerHelperInfoLength)
	
	local fightingNum = 0
	local tmpInfo = nil
	for i=1, friendHelperLength do
		json = DataCenterGetFriendAttribString( friendHelperInfo[i].uid )
		XCLOG( "DataCenterGetFriendAttribString : " .. json )
		tmpInfo = json4lua_decode( json )
		local leaderPos = friendHelperInfo[i].user_formation.leaderPos

		XCLOG("leaderPos....."..leaderPos)

		local heroFightNum =  0
		if friendHelperInfo[i].player_info.heroPoints == nil then
			heroFightNum = 0
		else
			heroFightNum = friendHelperInfo[i].player_info.heroPoints[leaderPos]
			if heroFightNum == nil then
				heroFightNum = 0
			end
			XCLOG("heroFightNum...."..heroFightNum)
		end
		friendHelperInfo[i].fightingNum = heroFightNum
		friendHelperInfo[i].isFriend = true;
		friendHelperInfo[i] = RebuildHelperInfo( friendHelperInfo[i] )
		if friendHelperInfo[i].helped==0 then
			table.insert( FriendInfos, friendHelperInfo[i] );		
		end
	end
	
	--对好友排序
	local sortFunc = function(a,b) return a.fightingNum>b.fightingNum end
	if #FriendInfos>0 then
		table.sort( FriendInfos, sortFunc )
	end
	
	for i=1, strangerHelperInfoLength do
		json = DataCenterGetFriendAttribString( strangerHelperInfo[i].uid )
		tmpInfo = json4lua_decode( json )
		strangerHelperInfo[i].fightingNum = tmpInfo.BATTLE_RATING;
		strangerHelperInfo[i].isFriend = false;
		strangerHelperInfo[i] = RebuildHelperInfo( strangerHelperInfo[i] )
		
	end
	
	--对陌生人排序
	table.sort( strangerHelperInfo, sortFunc )
	
	local strangerLength = #strangerHelperInfo
	for i=1, strangerLength do
		if strangerHelperInfo[i].helped==0 then
			table.insert( FriendInfos, strangerHelperInfo[i] );		
		end
	end
	
	NeedRefreshWindow=false
end


function RebuildHelperInfo( info )
	local cardId = nil
	for key,value in pairs(info.user_card) do
		cardId = value.cardId;
		if cardId~=nil then
			break
		end
	end
	local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardId )
	local cardInfo = json4lua_decode( json )
	info.elementAttr = cardInfo.elementAttr
	info.resID = cardInfo.resID
	info.starLevel = cardInfo.starLevel
	info.maxStarLevel = cardInfo.maxStarLevel
	info.talent = cardInfo.talent
	return info
end

function InitButtonTimer()
    ButtonTimerFlag = 1
    FriendListTimerFlag = 1
    onFriendListButtonTimerCallBack()
    
    if FriendListButtonTimer == nil then
    	FriendListButtonTimer = thisGroup:StoneTimerRegisterCallBack("onFriendListButtonTimerCallBack", 0.5, true)
		StoneTimerEnableTimer(FriendListButtonTimer)
    end
end

function onFriendListButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == FriendListTimerFlag then
            FriendListScrollUpBtnTable[i]:setHide(false)
            FriendListScrollDownBtnTable[i]:setHide(false)
        else
            FriendListScrollUpBtnTable[i]:setHide(true)
            FriendListScrollDownBtnTable[i]:setHide(true)
        end
    end
    if FriendListTimerFlag >= 3 then
        FriendListTimerFlag = 0
    end
    FriendListTimerFlag = FriendListTimerFlag + 1
end 

function OnScrollUpClicked( self )
	TeamPageView:gotoPrevPage()
end

function OnScrollDownClicked( self )
	TeamPageView:gotoNextPage()
end

function OnFriendListScrollUpClicked( self )
	FriendPageView:gotoPrevPage()
end

function OnFriendListScrollDownClicked( self )
	FriendPageView:gotoNextPage()
end

function OnStartBattleBtnPressed( self )
	XCLOG( "Enter OnStartBattleBtnPressed")
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif GetCanPushNum() <= 0 then
        ShowMessage(MainWindow, "hint", nil, "背包空间不足,无法开战,请出售材料或扩充背包空间",nil,nil, GoToBagWindow,nil,false )
    else
		sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)	--盖在最上面的遮罩，防止误点

		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( thisGroup:getID() )
	    bos:writeInt(EVENT_SHOW_BLACK_SCREEN_COMPLETE)
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SHOW_BLACK_SCREEN, bis ,"BlackScreen", true)

		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
		local currTeamId = json4lua_decode( json )

		local selecteFriendUid = 0
		if UseFriendPartner==true then
			selecteFriendUid = SelectedFriendInfo.uid
		end

        local DataTable = {}
        DataTable[1] = "Battle.startMissionBattle"
        DataTable[2] = {CurrentChapterId,CurrentTaskId,selecteFriendUid,currTeamId}
--        DataTable[2] = {CurrentChapterId,CurrentTaskId,SelectedFriendInfo.uid,currTeamId-1}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBattleInfoComplete", 1)
    end
    
    if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20405 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20605 )
	end
end

function GoToBagWindow()
	OpenWindow( "BagWindow", false )
end

function HintForOverCard()
    local params = {}
    local index = 1
    --local btnCount = 2

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard

    if PlayerInfo.level >= GetGlobalSettingsByKey("requireLevelPieceShop").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end

    if PlayerInfo.cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end
    	
    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params)
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function onAddCardBoxCapacity()
    OpenWindow("AllHerosWindow", true)
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    OpenWindow("AllHerosWindow",true)
end

function crackCard()
    OpenWindow("PieceShopWindow")
end

function OnRequestBattleInfoComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	if errorCode~=0 then
		sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true )
		sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
		if errorCode==-3 then
   			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( "正在刷新游戏数据，请稍后再试。" )
		    bos:writeInt( 2.5 )
		    local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer" )
		elseif errorCode==43 then
			NeedRefreshWindow = true
			ShowWait( DoRealJobRefreshFriendInfo, MainWindow )
			local contentInfo = ""
		    contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
			ShowMessage( MainWindow, "requestTimeOutWindow", nil, contentInfo, nil, nil , nil,"",false )
		elseif errorCode==-2 then
			local contentInfo = ""
		    contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
			ShowMessage( MainWindow, "requestTimeOutWindow", nil, contentInfo, nil, nil , OnStartBattleBtnPressed,"",false )
		end
        return
	end
	GuideSelectFriendEnded = false	--标记向导处于选好友状态
	if UseFriendPartner==true then
		--修改当前选中好友的数据
		local json = nil
		if SelectedFriendInfo.isFriend==true then
			XCLOG( "Selected Friend is Friend")
			json = DataCenterGetUserArchiveObjectString("UserArchive&&help_friends&&friends")
		else
			XCLOG( "Selected Friend is Stranger")
			json = DataCenterGetUserArchiveObjectString("UserArchive&&help_friends&&random")
		end
		
		if json~=nil then
			local tmpInfo = json4lua_decode( json )
			local infoLength = #tmpInfo
			for i=1, infoLength do
				if tmpInfo[i].uid==SelectedFriendInfo.uid then
					tmpInfo[i].helped = 1
					break
				end
			end
			if tmpInfo~=nil then
				json = json4lua_encode( tmpInfo )
				if SelectedFriendInfo.isFriend==true then
					DataCenterUpdateUserArchiveObject( "UserArchive&&help_friends&&friends", json )
				else
					DataCenterUpdateUserArchiveObject( "UserArchive&&help_friends&&random", json )
				end
			end
		end
		--重新构建好友列表的数据
		RebuildHelpedStatus( SelectedFriendInfo.uid )
	end
	
	--修改当前选中的队伍id
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )

	--打开战斗界面
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame",true)
	
	--判断是否打通过当前关卡
	local missionWinned = false
	json = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. CurrentTaskId .. "&&starLv" )
	if json~=nil then
		local starGot = json4lua_decode( json )
		if starGot>0 then
			missionWinned =	true
		end
	end
	
	--将数据传给战斗模块
	local selectedFriendId = "0"
	if UseFriendPartner==true then
		selectedFriendId = SelectedFriendInfo.uid
	end
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( CurrentTaskId )
    bos2:writeUTF8( selectedFriendId )
	bos2:writeUTF8( dataStr )
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )
	bos2:writeBool( missionWinned )
	bos2:writeUTF8( "0" )
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
	
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
	CurrentView=PartnerView
end


function RebuildHelpedStatus( helpedId )
	local newHelperInfos = {}
	local length = #FriendInfos
	for i=1, length do
		if FriendInfos[i].uid ~= helpedId then
			table.insert( newHelperInfos, FriendInfos[i] )
		end
	end
	FriendInfos = nil
	FriendInfos = newHelperInfos
end

function OnBackToHomeButtonPressed( selft )
	MainWindow:setDelayEvent( SHOW_BLACK_SCREEN_DURATION, "ShowDock", 0)
	
	OpenWindow( "HomeWindow", true )
    sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView") --清除掉Window堆栈
	ChangeBackgroundType( BGTypeMain )
	
	CurrentView=PartnerView
end

function ShowDock( ft, c, ud, fc )
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
end

function OpenWindow( windowName, showBlack, addToStack )
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

-- *************************************************
-- 工具方法
-- *************************************************
function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function PlayerVIPLevel()
	--判断VIP等级是否足够开启扫荡
	json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
	local vipPoint = json4lua_decode( json )
	local currVIPLevel = DataCenterVipExp2Level(vipPoint)
	return currVIPLevel
end

--VIP等级不足提示后点击确定的处理方法
function VIPLockMessageConfirmCallback()
	XCLOG( "Enter VIPLockMessageConfirmCallback")
	--跳转到充值面板
	local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function GoToUseEnergyPotion()
	ShowMessage(MainWindow, "useEnergy", nil, GetMultiLang( "ml_SelectBattleWindow&&go_to_use_energy_potion_content"), GetMultiLang( "ml_GeneralLang&&ok"),GetMultiLang( "ml_GeneralLang&&cancle"), GoToUserEnergyPotionWindowCallback )
end

function GoToUserEnergyPotionWindowCallback()
	--跳转到体力丹
	local potionIds = {}
	potionIds[1] = 2015
	potionIds[2] = 2016
	potionIds[3] = 2017
	local potionJson = json4lua_encode( potionIds )
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( potionJson )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_JUMP_TO_TARGET_ITEMS, bis, "BagWindow" , true )
	
	OpenWindow( "BagWindow")
end

function HasEnergyPotion()
	local flag = false 
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_item" );
	if json~=nil then
		local allItemInfo = json4lua_decode( json );
		for key, value in pairs(allItemInfo) do
			XCLOG( "itemId : " .. value.itemId )
			if tostring(value.itemId)=="2015" or tostring(value.itemId)=="2016" or tostring(value.itemId)=="2017" then
				flag =  true
			end
		end	
	end
	return flag 
end

--玩家是否有神兽
function IsPlayerHavePet()
	local havePet = true
	local petID 		= "111"
	local petInfo 		= GetDataFromDataCenterByKey( "UserArchive&&user_card&&".. petID )
	XCLOG( "petInfo " .. json4lua_encode(petInfo) )
	if petInfo==nil then
		havePet = false
	end

	return havePet
end
--初始化神兽界面
function InitPetView()
	PetInfoView 	= MainWindow_PetInfoView
	PetHeaderImage 	= MainWindow_PetInfoView_HeaderImage
	PetLevelTf		= MainWindow_PetInfoView_LevelTf
	PetNameTf		= MainWindow_PetInfoView_NameTf
end
--刷新神兽显示
function UpdatePetView()
	XCLOG( "Enter UpdatePetView" )
	local petID 		= "111"
	local petInfo 		= GetDataFromDataCenterByKey( "UserArchive&&user_card&&".. petID )
	local resId 		= GetDataFromDataCenterByKey("pet_skin&&"..petInfo.data.skinId.."&&resID2")
	-- local petLevel 		= petInfo.data.xp
	local petName 		= petInfo.data.customName
    local imageSrc 		= "png/role/" .. RoleResIDFilter(resId) .. "/portrait/" .. "3.png"

    XCLOG( "UpdatePetView resId : " .. resId )
    XCLOG( "UpdatePetView imageSrc : " .. imageSrc )


    -- PetLevelTf:setText( GetMultiLang2( "ml_SelectPartnerWindow&&level" , " " .. tostring(petLevel) )  )
    PetNameTf:setText( tostring(petName) )

    thisGroup:RetainImage( imageSrc )
    PetHeaderImage:setImage( imageSrc )
end

--点击选择神兽
function OnPetButtonPressed()
	UseFriendPartner = false
	OnStartBattleBtnPressed()
end

-- *************************************************
-- 向导部分
-- *************************************************
GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
GuideSelectFriendEnded = false

function StartGuideMode()
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = nil
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end

function IntoGuideMode()
    if GuideStep == GUIDE_BATTLE_SECOND or GuideStep==GUIDE_BATTLE_THIRD then
        RookieGuideRegisterGroup("SelectPartnerWindow")
        if GuideSelectFriendEnded == false then
        	XCLOG( "Enter IntoGuideMode GuideSelectFriendEnded false")
        	if FriendItemButtonViews[1]~=nil then
	        	local tx, ty, tw, th, tcx, tcy = GetTargetPos( FriendItemButtonViews[1] )
	        	XCLOG( "tx : " .. tx )
	        	XCLOG( "ty : " .. ty )
	        	XCLOG( "tw : " .. tw )
	        	XCLOG( "th : " .. th )
	        	XCLOG( "tcx : " .. tcx )
	        	XCLOG( "tcy : " .. tcy )
	        	RookieGuideSetMode4Target( FriendItemButtonViews[1], false )
	            RookieGuideShowMaskMode4(tx, ty, tw, th,false)
				RookieGuideShowFingerTip(tcx, ty)
        	end
        else
        	XCLOG( "Enter IntoGuideMode GuideSelectFriendEnded true")
--        	local tx, ty, tw, th, tcx, tcy = GetTargetPos( StartBattleBtn )
--            RookieGuideShowMaskMode4(tx, ty, tw, th,false)
--            RookieGuideSetMode4Target( StartBattleBtn, false )
--            RookieGuideSetupDescMark(0,tcx, ty-125,"请点击","Default-24",24,"ffffffff")
--			RookieGuideShowFingerTip(tcx, ty)
            GuideSelectFriendEnded = true
        end
    end
end

function ShowFingerOnNewestChapter()
	XCLOG( "Enter ShowFingerOnNewestChapter")
	--弱引导
	if WeekGuideShown==false then
		XCLOG( "Show Finger")
		local levelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local userLevel = json4lua_decode( levelJson )
		if userLevel<WeekGuideMaxLevel and GuideStep>GUIDE_BATTLE_THIRD and FriendItemButtonViews[1]~=nil then
			local tx, ty, tw, th, tcx, tcy = GetTargetPos( FriendItemButtonViews[1] )
--			RookieGuideShowFingerTipSolo( tcx, ty )
			RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
			WeekGuideShown = true
		end		
	end 
end

