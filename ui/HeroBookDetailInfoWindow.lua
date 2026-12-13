-- UIGroupTemplate.lua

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

WantOpenWindowName = nil
HeroXMLInfo = nil

CardElementTypeIconSrcs = {}
CardElementTypeIconSrcs[1] = "png/ui/icons/element_fire.png"
CardElementTypeIconSrcs[2] = "png/ui/icons/element_water.png"
CardElementTypeIconSrcs[3] = "png/ui/icons/element_thunder.png"
CardElementTypeIconSrcs[4] = "png/ui/icons/element_light.png"
CardElementTypeIconSrcs[5] = "png/ui/icons/element_dark.png"

StandingAniPlayCount = 0
AttackAniPlayCount = 0


CardElementTypeWordSrcs = {}
CardElementTypeWordSrcs[1] = "png/ui/words/word_huo.png"
CardElementTypeWordSrcs[2] = "png/ui/words/word_shui.png"
CardElementTypeWordSrcs[3] = "png/ui/words/word_lei.png"
CardElementTypeWordSrcs[4] = "png/ui/words/word_guang.png"
CardElementTypeWordSrcs[5] = "png/ui/words/word_an.png"

CardElementTypeWordWithCircleSrcs = {}
CardElementTypeWordWithCircleSrcs[1] = "png/ui/words/word_huo_with_circle.png"
CardElementTypeWordWithCircleSrcs[2] = "png/ui/words/word_shui_with_circle.png"
CardElementTypeWordWithCircleSrcs[3] = "png/ui/words/word_lei_with_circle.png"
CardElementTypeWordWithCircleSrcs[4] = "png/ui/words/word_guang_with_circle.png"
CardElementTypeWordWithCircleSrcs[5] = "png/ui/words/word_an_with_circle.png"

IsBanPick = false
BanPickHeroData = nil
BanPickTimeNum = 0
BanPickHeartTimeNum = 0
BanPickTimer = nil
BanPickHeartLimitTime = 10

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)


    StoneTimerEnableTimer(ActionMainTimer)

    ShowViewFlag = true
    XCLOG("HeroBookDetailInfoWindow onShow")
    ShowStart()

   -- AnimateOnShowInitialization()
   -- AnimationOnShow()

end

function ShowStart()
    if (ShowViewFlag and EventFlag) then

        InitData()
        initView()

        ShowViewFlag = nil
        EventFlag = nil
    end
end


function onHide()
    LastWindowName = nil
    ClearWindow()

    StoneTimerDisableTimer(ActionMainTimer)
    thisGroup:ReleaseAllDynamicImage()
end

function ClearWindow()
    -- local starLength =  #HeroStars
    -- local emptyStarLength = #HeroEmptyStars
    -- for i=1, starLength do
    --     HeroStars[i]:setHide(true)
    -- end
    -- for i=1, emptyStarLength do
    --     HeroEmptyStars[i]:setHide(true)
    -- end

    if (HeroXMLInfo ~= nil) then

        if (HeroXMLInfo.resID2 ~= nil and HeroXMLInfo.resID2 ~= "") then
            DeleteRole(HeroStageView, RoleView)
        end
    end
end



function onLoad()
    GeneralInitialization()
    ActionParserInitialization()

end


function GeneralInitialization()
    sw = MainWindow:getWidth()
    sh = MainWindow:getHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    HeroContainer = MainWindow_RightPart_HeroContainer
    LifeInfo = MainWindow_RightPart_LifeInfo
    HeroStageView = MainWindow_RightPart_HeroStageView
    TalentNum = MainWindow_RightPart_TalentNum

    LeaderSkillDesTf = MainWindow_BottomInfoBar_LeaderSkillDescription
    SkillNameTf  = MainWindow_BottomInfoBar_SkillNameTf
    SkillNameTf2  = MainWindow_BottomInfoBar_SkillNameTf2
    SkillLevelTf = MainWindow_BottomInfoBar_SkillLevel
    SkillDesTf = MainWindow_BottomInfoBar_SkillDescription

    BloodNum = MainWindow_RightPart_BloodNum
    AttackNum = MainWindow_RightPart_AttackNum
    DefenseNum = MainWindow_RightPart_DefenseNum
    ResumeNum = MainWindow_RightPart_ResumeNum
    SpeedNum = MainWindow_RightPart_SpeedNum
    CritNum = MainWindow_RightPart_CritNum
    Hatred = MainWindow_RightPart_Hatred

    BloodGrowth = MainWindow_RightPart_BloodGrowth
    AttackGrowth = MainWindow_RightPart_AttackGrowth
    DefenseGrowth = MainWindow_RightPart_DefenseGrowth
    ResumeGrowth = MainWindow_RightPart_ResumeGrowth
    SpeedGrowth = MainWindow_RightPart_SpeedGrowth
    CritGrowth = MainWindow_RightPart_CritGrowth

    HeroDesIcon =  MainWindow_RightPart_Bg2
    HeroNameIcon =  MainWindow_RightPart_Bg3
    HeroNameIcon:setHide(true)

    --天赋
    TalentImageBg     = MainWindow_RightPart_TalentImageBg
    TalentImageIcon   = MainWindow_RightPart_TalentImageIcon
    TalentImageWorld  = MainWindow_RightPart_TalentImageWorld

    --武侠技能
    HeroSkillIcon     = MainWindow_RightPart_NirvanaView_SkillIcon
    HeroSkillQualityIcon = MainWindow_RightPart_NirvanaView_SkillQualityIcon
    HeroSkillNameTf   = MainWindow_RightPart_NirvanaView_SkillNameTf
    HeroSkillNameTf2  = MainWindow_RightPart_NirvanaView_SkillNameTf2
    HeroSkillNameInfo = MainWindow_RightPart_NirvanaView_SkillNameInfo

    HeroNumTf = MainWindow_LeftPart_DescriptionPart_HeroNumLabel
    HeroNameTf = MainWindow_LeftPart_DescriptionPart_HeroNameLabel
    HeroElementTypeIcon = MainWindow_LeftPart_DescriptionPart_ElementTypeIcon
	HeroElementTypeWord = MainWindow_LeftPart_DescriptionPart_ElementTypeWord
    -- HeroStars = {}
    -- HeroStars[1] = MainWindow_LeftPart_DescriptionPart_HeroStar1
    -- HeroStars[2] = MainWindow_LeftPart_DescriptionPart_HeroStar2
    -- HeroStars[3] = MainWindow_LeftPart_DescriptionPart_HeroStar3
    -- HeroStars[4] = MainWindow_LeftPart_DescriptionPart_HeroStar4
    -- HeroStars[5] = MainWindow_LeftPart_DescriptionPart_HeroStar5
    -- HeroStars[6] = MainWindow_LeftPart_DescriptionPart_HeroStar1
    -- HeroStars[7] = MainWindow_LeftPart_DescriptionPart_HeroStar2
    -- HeroStars[8] = MainWindow_LeftPart_DescriptionPart_HeroStar3
    -- HeroStars[9] = MainWindow_LeftPart_DescriptionPart_HeroStar4
    -- HeroStars[10] = MainWindow_LeftPart_DescriptionPart_HeroStar5

    -- HeroEmptyStars = {}
    -- HeroEmptyStars[1] = MainWindow_LeftPart_DescriptionPart_HeroEmptyStar1
    -- HeroEmptyStars[2] = MainWindow_LeftPart_DescriptionPart_HeroEmptyStar2
    -- HeroEmptyStars[3] = MainWindow_LeftPart_DescriptionPart_HeroEmptyStar3
    -- HeroEmptyStars[4] = MainWindow_LeftPart_DescriptionPart_HeroEmptyStar4
    -- HeroEmptyStars[5] = MainWindow_LeftPart_DescriptionPart_HeroEmptyStar5
    
    SkillLeaderConditionElements = {}
    SkillLeaderConditionElements[1] = MainWindow_BottomInfoBar_Element1
    SkillLeaderConditionElements[2] = MainWindow_BottomInfoBar_Element2
    SkillLeaderConditionElements[3] = MainWindow_BottomInfoBar_Element3
    SkillLeaderConditionElements[4] = MainWindow_BottomInfoBar_Element4
    SkillLeaderConditionElements[5] = MainWindow_BottomInfoBar_Element5

    StarView = MainWindow_LeftPart_DescriptionPart_StarView

    FateInfoContainer = MainWindow_RightPart_FateInfoView


    ParticleSmoke = MainWindow_RightPart_UpgradeBgCloudView:addControl("ParticleView")
    ParticleSmoke:setTag("pv")
    ParticleSmoke:setPosition(320, 180)

    BanPickTimeView  = MainWindow_BanPickTimeView
    BanPickTimeLabel = MainWindow_BanPickTimeView_BanPickTimeLabel

    thisGroup:addListenerMsgRange(EVENT_BANPICK_SEND_HERO, EVENT_BANPICK_SEND_HERO)
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    InitXmlAllText()

    TimerInitialization()
    InitSkillQualityName()
    InitHeroTypeText()
end

function InitXmlAllText(  )
    MainWindow_RightPart_BaseTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&baseAttrib"))
    MainWindow_RightPart_BloodTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&hp"))
    MainWindow_RightPart_AttackTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&attack"))
    MainWindow_RightPart_DefenseTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&defence"))
    MainWindow_RightPart_ResumeTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&recuperate"))
    MainWindow_RightPart_SpeedTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&speed"))
    MainWindow_RightPart_CritTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&criticalRate"))
    MainWindow_RightPart_HatredTitle:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&hatred"))
    MainWindow_RightPart_GrowthTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&grow_rate"))
    MainWindow_BottomInfoBar_SkillLevelTitle:setText(GetMultiLang("ml_GeneralLang&&level"))
    MainWindow_RightPart_NoneFateInfoView_NoneFateLabel:setText(GetMultiLang("ml_HeroFullInfoWindow&&no_fate_for_this_hero"))
    MainWindow_RightPart_FXVIEWLEFT:setRenderScaleY(1.2)
    MainWindow_RightPart_FXVIEWLEFT:setRenderScaleX(1.2)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   if msgid == EVENT_SEND_HEROID then
        XCLOG( "in  EVENT_SEND_HEROID " )
        local cardId = is:readUTF8()
        XCLOG( "in  EVENT_SEND_HEROID  cardId : " .. cardId )
        UpdateHeroInfo(cardId)
        XCLOG( "in  EVENT_SEND_HEROID  to ShowStart ")
        EventFlag = true
        ShowStart()
        XCLOG( "To Show Hero Id is")

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()

    elseif msgid == EVENT_BANPICK_SEND_HERO then
        XCLOG("EVENT_BANPICK_SEND_HERO ")
        IsBanPick = true
        local cardId = is:readUTF8()
        local dataJson = is:readUTF8()
        BanPickHeroData = json4lua_decode(dataJson)
        BanPickTimeNum = is:readInt()
        BanPickHeartTimeNum = is:readInt()
        BanPickHeartLimitTime = is:readInt()
        XCLOG("EVENT_SEND_HERODATA dataJson: "..tostring(dataJson))
        ShowBanPickTimeView()
        UpdateHeroInfo(cardId)
        RefreshBanPickHeroAttr()
        EventFlag = true
        ShowStart()
    end

end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
            do return end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


function OnShowSmoke()
    -- InitTimer()
    ParticleSmoke:setParticleAciton("UI-smoke")
    ParticleSmoke:setParticleLoop(-1)
end


function InitData()
    XCLOG("RoleResIDFilter(HeroXMLInfo.resID): "..tostring(RoleResIDFilter(HeroXMLInfo.resID)))
    local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HeroXMLInfo.resID))
    if profileJson ~= nil then
        ProfileData = json4lua_decode(profileJson)
    end
end


function initView()
    XCLOG("initView 11111 ")
    XCLOG("ProfileData: "..tostring(json4lua_encode(ProfileData)))
    ConfigProfileDes()
    XCLOG("initView 22222 ")
    OnShowSmoke()
    XCLOG("initView 33333 ")
end


--更新武侠数据
function UpdateHeroInfo( cardId )

    HeroXMLInfo = {}
    local LeaderSkillXmlInfo = {}
    local SkillXmlInfo = {}

    HeroXMLInfo = GetHeroXMLInfoByCardId( cardId)
    XCLOG("HeroXMLInfo ： " .. tostring(json4lua_encode(HeroXMLInfo)))


    SetHeroImage( HeroXMLInfo.resID )

    --标题部分
    HeroNumTf:setText( HeroXMLInfo.cardNum )
    HeroNameTf:setText ( HeroXMLInfo.name )
    thisGroup:RetainDynamicImage( CardElementTypeIconSrcs[HeroXMLInfo.elementAttr] )
    thisGroup:RetainDynamicImage( CardElementTypeWordWithCircleSrcs[HeroXMLInfo.elementAttr] )
    HeroElementTypeIcon:setDynamicImage( CardElementTypeIconSrcs[HeroXMLInfo.elementAttr] )
	HeroElementTypeWord:setDynamicImage( CardElementTypeWordWithCircleSrcs[HeroXMLInfo.elementAttr] )
    -- for i=1,HeroXMLInfo.starLevel do
    --     HeroStars[i]:setHide(false)
    -- end
    -- for i=HeroXMLInfo.maxStarLevel, (HeroXMLInfo.starLevel+1),-1 do
    --     HeroEmptyStars[i]:setHide( false )
    -- end

    local posX = 0
    local posY = 0
    local maxStarLevel = HeroXMLInfo.maxStarLevel 
    local starLevel = HeroXMLInfo.starLevel  
    StarView:deleteAllSubView()
    XCLOG("OK SHOW maxStarLevel and starLevel" .. maxStarLevel .. "   " .. starLevel)
    if starLevel < 6 then
        MainWindow_RightPart_FXVIEWLEFT:setHide(true)
        if maxStarLevel > 5 then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starLevel then
                starUrl = "png/ui/icons/big_star_on.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( StarView, i, posX, posY, 32, 30, false, false, false, starUrl,true)
            posX = posX + 35
        end
    else
        MainWindow_RightPart_FXVIEWLEFT:setHide(false)
        starLevel = starLevel - 5
        local height = 30
        local width = 32
        for i=1,5 do
            if i <= starLevel then
                starUrl = "png/ui/icons/big_star_on.png"
                width = 42
                height = 40
                posY = 0
            else
                starUrl = "png/ui/icons/big_star_on.png"
                height = 30
                width = 32
                posY = 10
            end
            AddImageView( StarView, i, posX, posY, width, height, false, false, false, starUrl,true)
            posX = posX + 35
        end
    end

    -- 基础信息
    TalentNum:setText(HeroXMLInfo.talent)
    BloodNum:setText(HeroXMLInfo.hp)
    AttackNum:setText(HeroXMLInfo.attack)
    DefenseNum:setText(HeroXMLInfo.defense)
    ResumeNum:setText(HeroXMLInfo.resume)
    SpeedNum:setText(HeroXMLInfo.speed)
    CritNum:setText(HeroXMLInfo.critRate/10 .. "%")
    Hatred:setText(HeroXMLInfo.InitHatred)

    BloodGrowth:setText(HeroXMLInfo.hpGrow)
    AttackGrowth:setText(HeroXMLInfo.attackGrow)
    DefenseGrowth:setText(HeroXMLInfo.defenseGrow)
    ResumeGrowth:setText(HeroXMLInfo.resumeGrow)
    SpeedGrowth:setText(HeroXMLInfo.speedGrow)
   -- CritGrowth:setText(HeroXMLInfo.critGrow*100 .. "%")

    -- 生平描述
    -- LifeInfo:rtClear()
    -- LifeInfo:rtAppendText(HeroXMLInfo.lifeInfo, "Default-20", 20, "FFFFFFFF")

    --缘分
    -- AddFateView()
    UpdateFateView( cardId )


    -- 技能信息
    UpdateLeaderSkillInfo(HeroXMLInfo.leaderSkillId)
    UpdateSkillInfo(HeroXMLInfo.bigSkillId)

    MainWindow_RightPart:setSize(640,817)
    MainWindow_RightPart:scrollToTop()


    --天赋
    InitHeroTalent(cardId)

    initHero()
end


function InitHeroTalent( cardId )
    local typeJson = DataCenterGetUserArchiveObjectString("card_base&&"..cardId.."&&HeroType")
    if typeJson == nil then
        return
    end
    local typeNum = json4lua_decode(typeJson)
    if typeNum == 1 then
        --thisGroup:RetainDynamicImage("")
        TalentImageIcon:setImage("png/ui/windows/HeroFullInfoWindow/type_icon_roudun.png")
        TalentImageWorld:setImage("png/ui/windows/HeroFullInfoWindow/type_word_roudun.png")
    elseif typeNum == 2 then
        TalentImageIcon:setImage("png/ui/windows/HeroFullInfoWindow/type_icon_shanghai.png")
        TalentImageWorld:setImage("png/ui/windows/HeroFullInfoWindow/type_word_shanghai.png")
    elseif typeNum == 3 then
        TalentImageIcon:setImage("png/ui/windows/HeroFullInfoWindow/type_icon_buff.png")
        TalentImageWorld:setImage("png/ui/windows/HeroFullInfoWindow/type_word_buff.png")
    elseif typeNum == 4 then
        TalentImageIcon:setImage("png/ui/windows/HeroFullInfoWindow/type_icon_zhiliao.png")
        TalentImageWorld:setImage("png/ui/windows/HeroFullInfoWindow/type_word_zhiliao.png")
    elseif typeNum == 5 then
        TalentImageIcon:setImage("png/ui/windows/HeroFullInfoWindow/type_icon_bisha.png")
        TalentImageWorld:setImage("png/ui/windows/HeroFullInfoWindow/type_word_bisha.png")
    end

    local starLevelJson = DataCenterGetUserArchiveObjectString("card_base&&"..cardId.."&&talent")
    if starLevelJson == nil then
        return
    end
    local starlevelNum = json4lua_decode(starLevelJson)
    XCLOG("星等。。。。。:"..starlevelNum)
    if starlevelNum <= 10 then
        TalentImageBg:setImage("png/ui/windows/HeroFullInfoWindow/description_background_green_small.png")
        MainWindow_BigBg:setImage("png/ui/background/hero_full_info_background_green.png")
    elseif starlevelNum < 13 then
        TalentImageBg:setImage("png/ui/windows/HeroFullInfoWindow/description_background_blue_small.png")
        MainWindow_BigBg:setImage("png/ui/background/main_base.png")
    elseif starlevelNum < 15  then
        TalentImageBg:setImage("png/ui/windows/HeroFullInfoWindow/description_background_purple_small.png")
        MainWindow_BigBg:setImage("png/ui/background/hero_full_info_background_purple.png")
    elseif starlevelNum < 16  then
        TalentImageBg:setImage("png/ui/windows/HeroFullInfoWindow/description_background_orange_small.png")
        MainWindow_BigBg:setImage("png/ui/background/hero_full_info_background_orange.png")
    else
        TalentImageBg:setImage("png/ui/windows/HeroFullInfoWindow/description_background_red_small.png")
        MainWindow_BigBg:setImage("png/ui/background/hero_full_info_background_red.png")
    end
end


--初始化武侠动态小人
function initHero()
    XCLOG("HeroXMLInfo >>>> " .. json4lua_encode(HeroXMLInfo))

    if (HeroXMLInfo.resID2 == nil or HeroXMLInfo.resID2 == "") then return end

    HeroStageView:deleteAllSubView()

    RoleView = CreateRoleView(HeroStageView, RoleResIDFilter(HeroXMLInfo.resID2), "test", false)
    RoleView.MainView:setPosition(-RoleView.FootPosX, -RoleView.FootPosY)
    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end

--站两轮 攻一轮
function StandingEnd()
    StandingAniPlayCount = StandingAniPlayCount + 1
    if (StandingAniPlayCount >= 2) then

        ShowRoleAction(RoleView, kActionIDAttack)
        PlayRoleAction(RoleView, kActionIDAttack, kActionPlayModeOnce, -1, -1, nil, nil, AttackEnd)
    end
end

--站两轮 攻一轮
function AttackEnd()
    StandingAniPlayCount = 0

    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end


--获取武侠card_base数据
function GetHeroXMLInfoByCardId( cardId )
    local cardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardId);
    if cardXMLInfoStr==nil or cardXMLInfoStr=="" then
        return nil;
    end
    local cardXMLInfo = json4lua_decode( cardXMLInfoStr );

    local cardLevelInfoStr = DataCenterGetUserArchiveObjectString( "card_star_level&&" .. cardXMLInfo.starLevel);
    local cardLevelInfo = json4lua_decode( cardLevelInfoStr );
    cardXMLInfo.levelMax = cardLevelInfo.maxLevel

    local cardNum = cardXMLInfo.cardNum;
    if cardNum<10 then
        cardNum = "00" .. cardNum
    elseif cardNum<100 then
        cardNum = "0" .. cardNum
    end
    cardXMLInfo.cardNum = " " .. cardNum
    return cardXMLInfo;
end

--设置武侠大图
function SetHeroImage( HeroName )
    XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. tostring(kPortraitTypeRoleProfile) .. ".png"
    thisGroup:RetainDynamicImage(ImageSrc)
    local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        MainWindow_RightPart_MainPart_CharacterImg:setSize( ImageInfo.width, ImageInfo.height )
        MainWindow_RightPart_MainPart_CharacterImg:setPosition( ImageInfo.x_offset, ImageInfo.y_offset-140 )
        MainWindow_RightPart_MainPart_CharacterImg:setDynamicImage(ImageSrc)
    end
end

--更新技能
function UpdateSkillInfo ( skillId )
    local skillInfoStr = DataCenterGetUserArchiveObjectString( "skill_base&&" .. skillId);

    XCLOG("skillId _____ "  .. skillId)
    local channelId = getChannel()
    if skillInfoStr ~= nil then
        local skillInfo = json4lua_decode( skillInfoStr )
        SkillNameTf:setText( skillInfo.name )
        SkillLevelTf:setText( skillInfo.level )
        SkillDesTf:setText( skillInfo.desc )

        
         if IsYNPlatformChannel() then
            HeroSkillNameTf:setHide(true)
            HeroSkillNameTf2:setHide(false)
            HeroSkillNameTf2:rtClear()
            HeroSkillNameTf2:rtAppendText(skillInfo.name , "Default-18" , 18 , "ffffffff" , "")
        else
            HeroSkillNameTf2:setHide(true)
            HeroSkillNameTf:setHide(false)
            HeroSkillNameTf:setText(skillInfo.name)
        end


        HeroSkillNameInfo:setText(skillInfo.desc)

        HeroSkillNameInfo:rtClear()
        textHeight = HeroSkillNameInfo:rtAppendText( skillInfo.desc, "Default-18", 18, "ffffffff" )
        HeroSkillNameInfo:setSize(HeroSkillNameInfo:getWidth(), textHeight)
        local height = MainWindow_RightPart_NirvanaView:getHeight()
        HeroSkillNameInfo:setY(height/2 - textHeight/2)
        --MainWindow_RightPart_Bg:setSize(640 , textHeight)
        HeroSkillNameInfo:setText(skillInfo.desc)

        if skillInfo.skill_quality>0 then
            thisGroup:RetainDynamicImage(Skill_Quality_Icon_Srcs[skillInfo.skill_quality])
            MainWindow_BottomInfoBar_SkillQualityIcon:setHide( false )
            MainWindow_BottomInfoBar_SkillQualityIcon:setDynamicImage( Skill_Quality_Icon_Srcs[skillInfo.skill_quality] )

            --新添的
            HeroSkillQualityIcon:setHide( false )
            HeroSkillQualityIcon:setDynamicImage( Skill_Quality_Icon_Srcs[skillInfo.skill_quality] )
        else
            MainWindow_BottomInfoBar_SkillQualityIcon:setHide( true )

            --新添的
            HeroSkillQualityIcon:setHide( true )
        end
    else
        SkillNameTf:setText( GetMultiLang("ml_EndBattleWindow&&nothing") )
        SkillLevelTf:setText( "" )
        SkillDesTf:setText( GetMultiLang("ml_EndBattleWindow&&nothing") )

        MainWindow_BottomInfoBar_SkillQualityIcon:setHide( true )
    end
end

--更新领队技能
function UpdateLeaderSkillInfo ( leaderSkillId )
	--先将所有元素图片隐藏
	for i=1,5 do
		SkillLeaderConditionElements[i]:setHide( true )
	end
	
    XCLOG("UpdateLeaderSkillInfo  1")

    if leaderSkillId ~= nil then
        XCLOG("UpdateLeaderSkillInfo  2")
    	local leaderSkillInfoStr = DataCenterGetUserArchiveObjectString( "skill_leader&&" .. leaderSkillId);
    	if leaderSkillInfoStr~=nil then
    		XCLOG( "leaderSkillInfoStr is "  .. leaderSkillInfoStr)
	    	local leaderSkillInfo = json4lua_decode( leaderSkillInfoStr )
	        local condition = leaderSkillInfo.condition
	        local memberCondition = condition[2]
	        local memberLength = #memberCondition
	        
	        --更新领队技能品质icon
	        if leaderSkillInfo.skill_quality>0 then
	        	thisGroup:RetainDynamicImage(Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality])
		        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( false )
		        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setDynamicImage( Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality] )
	        else
	        	MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
	        end
	        
	        
	        local startX = 153
	        local startY = 24
	        local currX = startX
	        local gapX = 26
	        
	        if memberCondition[1]==0 then
	        --仅要求一定数量的武侠上阵
                XCLOG("UpdateLeaderSkillInfo  3")
	        	LeaderSkillDesTf:setPosition( startX, startY+2 )
                XCLOG("memberLength : " .. tostring(memberLength))
                XCLOG("leaderSkillInfo : " .. tostring(leaderSkillInfo))
	        	LeaderSkillDesTf:setText( GetMultiLang2("ml_HeroBookDetailInfoWindow&&leaderSkill", 2, memberLength, leaderSkillInfo.desc))
	        else
                XCLOG("UpdateLeaderSkillInfo  4")
	        --要求指定数量的指定属性的武侠上阵
	        	for i=1, memberLength do
		        	tmpMemberType = memberCondition[i]
		        	XCLOG( "tmpMemberType " .. tmpMemberType)
		        	SkillLeaderConditionElements[i]:setPosition( currX, startY )
                    thisGroup:RetainDynamicImage( CardElementTypeWordSrcs[ tmpMemberType ] )
		        	SkillLeaderConditionElements[i]:setImage( CardElementTypeWordSrcs[ tmpMemberType ])
		        	SkillLeaderConditionElements[i]:setHide( false )
		        	currX = currX + gapX
		        end
		        LeaderSkillDesTf:setPosition( startX+gapX*memberLength, startY+2 )
	        	LeaderSkillDesTf:setText( GetMultiLang("ml_HeroBookDetailInfoWindow&&onBattle") .. leaderSkillInfo.desc )
	        end
	    else
            XCLOG("UpdateLeaderSkillInfo  5")
	    	LeaderSkillDesTf:setText( GetMultiLang("ml_EndBattleWindow&&nothing") )
        	LeaderSkillDesTf:setPosition( 153 , 20)
        	MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
    	end
    else
        XCLOG("UpdateLeaderSkillInfo  6")
        LeaderSkillDesTf:setText( GetMultiLang("ml_EndBattleWindow&&nothing") )
        LeaderSkillDesTf:setPosition( 153 , 20)
        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
    end
    XCLOG("UpdateLeaderSkillInfo  7")
end

--人物描述
function ConfigProfileDes()
    if ProfileData ~= nil then
       -- local nameIconUrl = "png/ui/roleInfo/" .. ProfileData.charNameFile
        if ProfileData.charDescFile == nil or ProfileData.charDescFile == "" then
            if IsHideCardDesc() == true then
                HeroDesIcon:setHide(true)
                MainWindow_RightPart_Bg1:setHide(true)
            end
            return
        end
        local desIconUrl = "png/ui/roleInfo/" .. ProfileData.charDescFile

       -- thisGroup:RetainDynamicImage(nameIconUrl)
        thisGroup:RetainDynamicImage(desIconUrl)

       -- HeroNameIcon:setDynamicImage(nameIconUrl)
        HeroDesIcon:setDynamicImage(desIconUrl)

       -- HeroNameIcon:setSize(ProfileData.charNameWidth, ProfileData.charNameHeight)
        HeroDesIcon:setSize(ProfileData.charDescWidth, ProfileData.charDescHeight)
        HeroDesIcon:setX(620 - ProfileData.charDescWidth)
       -- HeroDesIcon:setY((sh-ProfileData.charDescHeight) / 2-100)

       local channelId = getChannel()
       local subChannelID = ""
        if GetSubChannelID ~= nil then
            subChannelID = GetSubChannelID()
        end
       if IsHideCardDesc() == true or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            HeroDesIcon:setHide(true)
            MainWindow_RightPart_Bg1:setHide(true)
       end
    end
end


function OnGoBackButtonPressed()
    if (LastWindowName ~= nil) then
        WantOpenWindowName = LastWindowName
    else
        WantOpenWindowName = "HeroBookWindow"
    end
    -- AnimationOnHide()

    --ban pick 使用
    if IsBanPick == true then
        -- local bos = ByteArrayOutputStream()
        -- bos:writeBool( true )
        -- bos:writeInt(BanPickTimeNum)
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_BACK_TO_BAN_PICK, bis, "BanPickWindow" )
        -- ShowWindowByName("BanPickWindow")
        HideBanPickTimeView()
    else
        OnHideTweenComplete()
    end
      
end


-- *************************************************
-- onEvent Functions
-- *************************************************




-- *************************************************
-- 配缘
-- *************************************************
FateItemHeight = 127
TopBGHeight = 10

--创建配缘View
function UpdateFateView( cardId )
    ReadFateInfo()
    if #RelationInfos==0 then
        FateInfoContainer:setHide( true )
        MainWindow_RightPart_NoneFateInfoView:setHide(false)
        -- NoneFateInfoView:setHide( false )
        return
    else
        FateInfoContainer:setHide( false )
        MainWindow_RightPart_NoneFateInfoView:setHide(true)
        -- NoneFateInfoView:setHide( true )
    end
    BuildEquipFateInfos( cardId )
    BuildLingShouFateInfos(cardId)
    SetFateBackground()
    AddAllFateView()
end

--读取配缘数据
function ReadFateInfo()
    RelationInfos = nil
    RelationInfos = {}
    local relationIndexJson = DataCenterGetUserArchiveObjectString("card_relationship_index&&" .. HeroXMLInfo.cid .. "&&indexID")
    if relationIndexJson ~= nil then
        XCLOG("relationIndexJson: " .. relationIndexJson)
        local relationIndexData = json4lua_decode(relationIndexJson)
        local relationJson = nil
        local tmpHeroInfo = nil
        local tmpRelationInfo = nil
        for key, value in pairs(relationIndexData) do
            XCLOG("relationName currentIndex: " .. value)
            relationJson = DataCenterGetUserArchiveObjectString("card_relationship&&" .. value)
            
            if relationJson~=nil then
                tmpRelationInfo = json4lua_decode( relationJson )
                table.insert(tmpRelationInfo.co_cid , 1 ,HeroXMLInfo.cid)
                XCLOG( "relationJson : " .. relationJson )
                table.insert( RelationInfos, tmpRelationInfo )
            end
        end

        sortFunc = function(a,b) return a.id<b.id end
        table.sort( RelationInfos, sortFunc )
    end
end

--创建装备配缘
function BuildEquipFateInfos( cardId )
    XCLOG( "Enter BuildEquipFateInfos")
    EquipRelationInfos = nil
    EquipRelationInfos = GetCardBaseInfoById( cardId , "specialEquip" )
    if EquipRelationInfos==nil then
        EquipRelationInfos = {}
    end
end

function BuildLingShouFateInfos(cardId)
    LingShouRelationInfos = nil
    local cid = GetCardBaseInfoById( cardId, "cid" )
    LingShouRelationInfos = GetDataCenterInfoTool("card_cid_2_id", cid .. "&&specialLingshou")
    if LingShouRelationInfos==nil then
        LingShouRelationInfos = {}
    end
end

--添加配缘背景
function SetFateBackground()
    XCLOG( "Enter SetFateBackground")
    FateInfoContainer:deleteAllSubView()
    local centerPartHeight = FateItemHeight * (#RelationInfos + #EquipRelationInfos + #LingShouRelationInfos)
    AddImageView( FateInfoContainer, "background_top", 0, 0, 640, TopBGHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/fate_info_background_top.png" )
    AddImageView( FateInfoContainer, "background_top", 0, TopBGHeight, 640, centerPartHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/fate_info_background_center.png" )
    AddImageView( FateInfoContainer, "background_top", 0, TopBGHeight+centerPartHeight, 640, TopBGHeight, false, false, true, "png/ui/windows/HeroFullInfoWindow/fate_info_background_top.png" )

    FateInfoContainer:setSize( 640, TopBGHeight*2+centerPartHeight )
end

--
function AddAllFateView()
    XCLOG( "Enter AddAllFateView")

    --添加英雄配缘
    local length = #RelationInfos
    local offsetY = TopBGHeight
    for i=1,length do
        AddOneFateView( offsetY, RelationInfos[i] )
        offsetY = offsetY + FateItemHeight
    end

    --添加宝物配缘
    length = #EquipRelationInfos
    XCLOG("拥有配缘宝物个数："..tostring(length))
    for i=1,length do
        AddOneEquipFateView( offsetY, EquipRelationInfos[i] )
        offsetY = offsetY + FateItemHeight
    end

    --添加灵兽配缘
    length = #LingShouRelationInfos
    for i=1,length do
        AddOneLingShouFateView( offsetY, LingShouRelationInfos[i] )
        offsetY = offsetY + FateItemHeight
    end
end

function AddOneFateView( offsetY, currFateInfo )
    XCLOG( "Enter AddOneFateView")
    XCLOG( "currFateInfo : " .. json4lua_encode(currFateInfo) )
    local currOffsetX = 25
    local gapX = 5
    local bandWidth = 634
    local bandHeight = 34
    local wordDachengWidth = 77
    local wordDachengHeight = 29
    local wordYuanWidth = 33
    local wordYuanHeight = 32
    local titleLabelWidth = 110
    local contentLabelWidth = 360
    local effectDes = GetMultiLang( "ml_HeroFullInfoWindow&&fate_effect_content_prefix" )
    for key, value in ipairs(currFateInfo.effectAttr) do
            effectDes = effectDes ..  " " .. GetAttribAllInfo(value[1],value[2])
        end

    local baseView = AddView( FateInfoContainer, tostring(currFateInfo.id), 0, offsetY, 640, FateItemHeight, true )

    AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
    AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
    AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, currFateInfo.teamName )
    AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
    
    --配缘英雄
    local length = #currFateInfo.co_cid
    for i=1,length do
        AddOneFateItem( baseView, currOffsetX, currFateInfo.co_cid[i] )
        currOffsetX = currOffsetX + gapX + 83
    end
end

function AddOneFateItem( container, offsetX, cid )
    XCLOG( "Enter AddOneFateItem cid : " .. cid )
    local offsetY = 38
    local itemWidth = 83
    local itemHeight = 83
    local headerWidth = 71
    local headerHeight = 71
    local labelHeight = 22
    local fontColor = FONT_COLOR_WHITE

    local heroId = GetMiddleHeroIdByCid( cid )
    if heroId==nil or heroId=="" then
        return
    end

    local heroTalent = GetCardBaseInfoById( heroId, "talent" )
    local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( heroTalent )

    local headerImageSrc = GetHeroHeaderSrcByHeroId( heroId )
    
    local heroName = GetHeroNameByHeroId( heroId )

    local baseView = AddView( container, tostring(cid), offsetX, offsetY, itemWidth, itemHeight, false )
    XCLOG( "Fate headerImageSrc : " .. headerImageSrc )
    AddImageView( baseView, "background", 1, 1, itemWidth-2, itemHeight-2, false, false, false, qualityTypeBGUrl )
    AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, headerImageSrc )
    AddImageView( baseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl )

    local btn = AddButtonView( baseView, heroId,0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed",nil,nil,nil,false,nil,nil,nil,1)
    btn:setDefaultClick(false)
end


--添加一整条装备配缘
function AddOneEquipFateView( offsetY, currFateInfo )
    XCLOG( "Enter AddOneEquipFateView")
    XCLOG( "currEquipFateInfo : " .. json4lua_encode(currFateInfo) )
    local currOffsetX = 25
    local gapX = 5
    local bandWidth = 634
    local bandHeight = 34
    local wordDachengWidth = 77
    local wordDachengHeight = 29
    local wordYuanWidth = 33
    local wordYuanHeight = 32
    local titleLabelWidth = 110
    local contentLabelWidth = 360
    local fateName = GetEquipName( currFateInfo[1] )
    local effectDes = GetMultiLang( "ml_HeroFullInfoWindow&&equip_fate_effect_content_prefix" ) .. GetAttribAllInfo(currFateInfo[2],currFateInfo[3])

    local baseView = AddView( FateInfoContainer, tostring(currFateInfo[1]), 0, offsetY, 640, FateItemHeight, true )
    AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
    AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
    AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, fateName )
    AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
    
    --添加装备配缘item
    
    AddOneFateItem( baseView, currOffsetX, HeroXMLInfo.cid)
    currOffsetX = currOffsetX + gapX + 83
    AddOneEquipFateItem( baseView, currOffsetX, currFateInfo )
end

--添加单个装备显示
function AddOneEquipFateItem( container, offsetX, currEquipInfo, isFateSuccess )
    XCLOG( "Enter AddOneEquipFateItem equipId : " .. currEquipInfo[1] )
    local offsetY = 38
    local itemWidth = 83
    local itemHeight = 83
    local headerWidth = 71
    local headerHeight = 71
    local labelHeight = 22
    local fontColor = FONT_COLOR_WHITE

    local equipName = GetEquipName( currEquipInfo[1] )
    local equipItemSrc = GetEquipIconSrc( currEquipInfo[1] )
    
    if isFateSuccess==true then
        fontColor = FONT_COLOR_GREEN
    end

    local baseView = AddView( container, tostring(currEquipInfo[1]), offsetX, offsetY, itemWidth, itemHeight, true )
    
    AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/header_background.png" )
    AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, equipItemSrc )

    local btn = AddButtonView( baseView, currEquipInfo[1],0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed2",nil,nil,nil,false,nil,nil,nil,1)
    btn:setDefaultClick(false)
end

--获取卡牌头像资源
function GetHeroHeaderSrcByHeroId( heroId )
    XCLOG( "Enter GetHeroHeaderSrcByHeroId")
    local headerSrc = ""
    local heroShowType = GetDataFromDataCenterByKey("card_base&&" .. heroId .. "&&HeroShowType")
    if heroShowType == 1 or heroShowType == nil then
        local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. heroId .. "&&resID" )
        if json~=nil then
            local resID = json4lua_decode( json )
            headerSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
        end
    elseif heroShowType == 2 then
        local cid = GetDataFromDataCenterByKey("card_base&&" .. heroId .. "&&cid")
        headerSrc = "png/item/hero_silhouette/" .. cid  .. ".png"
    else
        headerSrc = "png/item/hero_silhouette/normalHeroSilhouette.png"
    end
    return headerSrc
end

--获取卡牌名称
function GetHeroNameByHeroId( heroId )
    XCLOG( "Enter GetHeroNameByHeroId")
    local heroName = ""
    local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. heroId .. "&&name" )
    if json~=nil then
        heroName = json4lua_decode( json )
    end
    return heroName
end

--获取配缘装备图标资源
function GetEquipIconSrc( equipId )
    XCLOG( "Enter GetEquipIconSrc equipId : " .. equipId )
    local itemType = nil
    local icon = nil
    local itemIconSrc = ""

    local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&type")
    if json~=nil then
        itemType = json4lua_decode( json )
    end
    json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&icon" )
    if json~=nil then
        icon = json4lua_decode( json )
    end

    if itemType~=nil and icon~=nil then
        itemIconSrc = ITEM_TYPE_TO_RES_PATH[itemType] .. icon
    end

    return itemIconSrc
end

--获取配缘装备名称
function GetEquipName( equipId )
    XCLOG( "Enter GetEquipName equipId : " .. equipId )
    local itemName = ""

    local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&name")
    if json~=nil then
        itemName = json4lua_decode( json )
    end

    return itemName
end

--获取系列英雄最高等级卡牌的id
function GetHighestHeroIdByCid( cid )
    XCLOG( "Enter GetHighestHeroIdByCid cid : " .. cid )
    local heroId = ""
    local json = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. cid .. "&&cardId" )
    if json~=nil then
        XCLOG( "GetHighestHeroIdByCid json : " .. json )
        local info = json4lua_decode( json )
        local length = #info
        heroId = info[length]
        -- XCLOG( "GetHighestHeroIdByCid heroId : " .. heroId )
    end
    
    return heroId
end

--获取系列英雄最高等级卡牌的id
function GetMiddleHeroIdByCid( cid )
    XCLOG( "Enter GetMiddleHeroIdByCid cid : " .. cid )
    local heroId = ""
    local json = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. cid .. "&&cardId" )
    if json~=nil then
        XCLOG( "GetMiddleHeroIdByCid json : " .. json )
        local info = json4lua_decode( json )
        local length = #info
        if length>3 then
            length = 3
        end
        heroId = info[length]
        -- XCLOG( "GetMiddleHeroIdByCid heroId : " .. heroId )
    end
    
    return heroId
end

--跳转宝物列表
function OnEnterTrumpWindow(  )
    ShowWindowByName("TrumpWindow")
end

--跳转到装备列表
function OnEnterEquipmentWindow(  )
    ShowWindowByName("EquipmentWindow")
end


----------------------------------------
------灵兽配缘 start
----------------------------------------
--添加一整条灵兽配缘
function AddOneLingShouFateView( offsetY, currFateInfo )
    XCLOG( "Enter AddOneLingShouFateView")
    XCLOG( "currFateInfo : " .. json4lua_encode(currFateInfo) )
    local currOffsetX = 25
    local gapX = 5
    local bandWidth = 634
    local bandHeight = 34
    local wordDachengWidth = 77
    local wordDachengHeight = 29
    local wordYuanWidth = 33
    local wordYuanHeight = 32
    local titleLabelWidth = 110
    local contentLabelWidth = 360
    local fateName = GetLingShouName( currFateInfo[1] )
    local effectDes = GetMultiLang( "ml_LingShouWindow&&lingshou_fate_effect_content_prefix" ) .. GetAttribAllInfo(currFateInfo[2],currFateInfo[3])

    local baseView = AddView( FateInfoContainer, tostring(currFateInfo[1]), 0, offsetY, 640, FateItemHeight, true )
    local available
    if HeroIsInTeam == true then
        available = IsFateLingShouAvailable( currFateInfo[1] )
        XCLOG("available...." .. available)
    else
        available = false
    end
    if available==OnEquip then
        AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_green.png" )
        AddImageView( baseView, "word_yidacheng", (bandWidth-wordDachengWidth)-5, (bandHeight-wordDachengHeight)/2, wordDachengWidth, wordDachengHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yidacheng.png" )
    else
        AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
    end
    AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
    AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, fateName )
    AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
    
    --添加装备配缘item
    
    AddOneFateItem( baseView, currOffsetX, HeroXMLInfo.cid, true )
    currOffsetX = currOffsetX + gapX + 83
    AddOneLingShouFateItem( baseView, currOffsetX, currFateInfo, available  )
end

--添加单个灵兽的配缘显示
function AddOneLingShouFateItem( container, offsetX, currEquipInfo, isFateSuccess )
    XCLOG( "Enter AddOneLingShouFateItem equipId : " .. currEquipInfo[1] )
    local offsetY = 38
    local itemWidth = 83
    local itemHeight = 83
    local headerWidth = 71
    local headerHeight = 71
    local labelHeight = 22
    local fontColor = FONT_COLOR_WHITE

    local equipName = GetLingShouName( currEquipInfo[1] )
    local equipItemSrc = GetEquipIconSrc( currEquipInfo[1] )
    
    if isFateSuccess==true then
        fontColor = FONT_COLOR_GREEN
    end

    local baseView = AddView( container, tostring(currEquipInfo[1]), offsetX, offsetY, itemWidth, itemHeight, false )
    
    AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/header_background.png" )
    AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, equipItemSrc )
    if IsYNPlatformChannel() == false then
        AddLabelView( baseView, "heroName", 0, itemHeight-labelHeight-5, itemWidth, labelHeight, AlignCenter, "Default-18", 18, fontColor, false, equipName )
    end
    local btn = AddButtonView( baseView, currEquipInfo[1],0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed2",nil,nil,nil,false,nil,nil,nil,1)
    btn:setDefaultClick(false)
end

HaveLingShouTable = nil
function InitLingShouData()
    HaveLingShouTable = {}
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
    if json ~= nil then
        local lingShouInfos = json4lua_decode(json)
        XCLOG("OK SHOW lingShouInfos >>>>>>>" .. json4lua_encode(lingShouInfos))
        for k,v in pairs(lingShouInfos) do
            if HaveLingShouTable[""..v.itemId] == nil then
                HaveLingShouTable[""..v.itemId] = {}
                if v.ownerId ~= 0 then
                    local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
                    HaveLingShouTable[""..v.itemId][""..tmpHeroId] = v.ownerId
                end
            else
                if v.ownerId ~= 0 then
                    local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
                    HaveLingShouTable[""..v.itemId][""..tmpHeroId] = v.ownerId
                end
            end
        end
    end
    XCLOG("OK SHOW HaveLingShouTable >>>>>> " .. json4lua_encode(HaveLingShouTable))
end

function IsFateLingShouAvailable(lingshouId )
    if IsFriendHero == true then 
        return NotHave
    end
    local available = false
    --if HaveLingShouTable == nil then
        InitLingShouData()
    --end
    if HaveLingShouTable[""..lingshouId] == nil then
        return NotHave
    elseif HaveLingShouTable[""..lingshouId][""..HeroId] == nil then
        return NotEquip
    else
        return OnEquip
    end
end

function GetLingShouName( lingShouId )
    XCLOG( "Enter GetLingShouName equipId : " .. lingShouId )
    local itemName = ""

    local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. lingShouId .. "&&name")
    if json~=nil then
        itemName = json4lua_decode( json )
    end

    return itemName
end
----------------------------------------
------灵兽配缘 end
----------------------------------------


--  ***************************
--  tip按钮事件
--  ***************************
function OnShowMessageButtonPressed( self )
    local heroId = self:getTag()
    local src = GetHeroHeaderSrcByHeroId( heroId )
    local name = GetHeroNameByHeroId( heroId )
    local desc = GetHeroDescription( heroId )
    local talen = GetDataCenterInfoTool("card_base&&"..heroId,"talent")
    local color = GetCardColorByTalent( talen )
    ShowToolTip1(MainWindow,self,src,name,desc,self:getX(),self:getY()+self:getHeight()/4,color)
end

function OnShowMessageButtonPressed2( self )
--  QUALITY_COLORS = {}
--  QUALITY_COLORS[1] = FONT_COLOR_GREEN
--  QUALITY_COLORS[2] = FONT_COLOR_BLUE
--  QUALITY_COLORS[3] = FONT_COLOR_PURPLE
--  QUALITY_COLORS[4] = FONT_COLOR_ORANGE
    local heroId = self:getTag()
    XCLOG("物品Id:"..heroId)
    local src = GetItemImageByID( heroId )
    local name = GetDataCenterInfoTool("item_base&&"..heroId , "name")
    local desc = GetItemDescription(heroId)
    local talen = GetDataCenterInfoTool("item_base&&"..heroId,"color")
    local color = QUALITY_COLORS[talen] 
    ShowToolTip1(MainWindow,self,src,name,desc,self:getX(),self:getY()+self:getHeight()/4,color)
end



--  ***************************
--  tip显示
--  ***************************
TipView   = nil
TipIcon   = nil
TipTitle  = nil
TipDes    = nil
TipBg     = nil
--parrentView,约定为当前group的MainWindow
--targetView,点击的button对象
--iconURL，item资源地址
function ShowToolTip1(parrentView, targetView, iconURL, name, des, xOffset, yOffset , color)
    local textHeight = 0
    if xOffset == nil then
        xOffset = 0
    end
    if yOffset == nil then
        yOffset = 0
    end
    if TipView == nil then
        TipView = AddView(parrentView, "tipView", 0, 0, 264, 191, false, false)
        TipBg = AddImageView(TipView, "bg", 0, 0, 264, 191, false, false, false, "png/ui/windows/HeroFullInfoWindow/item_bg.png")
        AddImageView(TipView, "rewardBg", 20, 10, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
        TipIcon = AddImageView(TipView, "bg", 24, 14, 57, 57, false, false, false, iconURL)
        TipTitle = AddLabelView( TipView, "name", 95, 35, 100, 20, AlignLeft,"Default-20", 20, color, false, name )
        TipDes = AddRichTextView( TipView, "des", 20, 83, 230, 0, true,"Default-20", 20, "ffffffff", false, des )
        TipDes:rtClear()
        textHeight = TipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes:setSize(TipDes:getWidth(), textHeight)
    else
        TipView:setHide(false)
        thisGroup:RetainImage(iconURL)
        TipIcon:setImage(iconURL)
        TipTitle:setText(name)
        TipTitle:setColor(color)
        TipDes:setText(des)
        TipDes:rtClear()
        textHeight = TipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes:setSize(TipDes:getWidth(), textHeight)
    end
    TipDes:rtSetCenter(true)
    TipView:setSize(264, textHeight + 100)
    TipBg:setSize(264, textHeight + 100)
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(targetView)
    local tipx, tipy, tipw, tiph, tipcx, tipcy = GetTargetPos(parrentView)
    local tipPosX = tx + (tw - TipView:getWidth())/2 - tipx
    if tipPosX <= 0 then
        tipPosX = 10
    elseif tipPosX + TipView:getWidth() >= tipw then
        tipPosX = tipw - TipView:getWidth() - 5
    end
    TipView:setPosition(tipPosX + xOffset, ty - TipView:getHeight() - 15 - tipy + yOffset)
    
    targetView:setEndTouchScript("HideToolTip")
end

function HideToolTip()
    if TipView ~= nil then
        TipView:setHide(true)
    end
end


Skill_Quality_Name = {}
function InitSkillQualityName()
    Skill_Quality_Name[1] = "D" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[2] = "C" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[3] = "B" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[4] = "A" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[5] = "S" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[6] = "S+" .. GetMultiLang("ml_BookWindow&&level")
    Skill_Quality_Name[7] = "S++" .. GetMultiLang("ml_BookWindow&&level")
 end

 Hero_Type_Text = {}
function InitHeroTypeText( )
    Hero_Type_Text[1] = GetMultiLang("ml_BookWindow&&hero_type_1")
    Hero_Type_Text[2] = GetMultiLang("ml_BookWindow&&hero_type_2")
    Hero_Type_Text[3] = GetMultiLang("ml_BookWindow&&hero_type_3")
    Hero_Type_Text[4] = GetMultiLang("ml_BookWindow&&hero_type_4")
    Hero_Type_Text[5] = GetMultiLang("ml_BookWindow&&hero_type_5")
end


function GetHeroDescription( key )
    local data = GetDataCenterInfoTool("card_base", key)
    local desc = GetMultiLang2("ml_BookWindow&&heroInfo1",2, data.talent,Hero_Type_Text[data.HeroType])
    local skillBase = GetDataCenterInfoTool("skill_base", data.bigSkillId)
    XCLOG("leaderSkillBase :  " .. tostring(json4lua_encode(leaderSkillBase)))
    if (skillBase ~= nil) then
        desc = desc .. ", " .. GetMultiLang2("ml_BookWindow&&heroInfo2",2,Skill_Quality_Name[skillBase.skill_quality] , GetDataCenterInfoTool("card_cid_2_id", data.cid .. "&&getWay"))
    end
    return desc
end

function GetItemDescription( key )
   local desc1 = GetDataCenterInfoTool("item_base&&"..key , "desc1")
   local desc2 = GetDataCenterInfoTool("item_base&&"..key , "desc2")
   if desc1 == nil then
        return
   end
   if desc2 == nil then
        return
   end
   XCLOG("物品描述："..desc1.." ; "..desc2)
   return desc1.." ; "..desc2
end

--************************************************************
--ban pick 
function RefreshBanPickHeroAttr()
    if IsBanPick == true then
        BloodNum:setText(math.floor(BanPickHeroData.HEALTH_POINT))
        AttackNum:setText(math.floor(BanPickHeroData.ATK_POINT))
        DefenseNum:setText(math.floor(BanPickHeroData.DEF_POINT))
        ResumeNum:setText(math.floor(BanPickHeroData.RECU_POINT))
        SpeedNum:setText(math.floor(BanPickHeroData.SPEED))
        Hatred:setText(math.floor(BanPickHeroData.HATRED_POINT))
    end
end

function ShowBanPickTimeView()
    BanPickTimeView:setHide(false)
    BanPickTimeLabel:setText(GetMultiLang2("ml_BanPickWindow&&timeDownLable", 1, BanPickTimeNum)) 
    RegisterBanPickTimer()
end

function HideBanPickTimeView()
    RemoveBanPickTimer()
    BanPickTimeView:setHide(true)
    IsBanPick = false
    BanPickHeroData = nil
    
    local bos = ByteArrayOutputStream()
    bos:writeBool( true )
    bos:writeInt(BanPickHeartTimeNum)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_BACK_TO_BAN_PICK, bis, "BanPickWindow" )
    ShowWindowByName("BanPickWindow")
    BanPickTimeNum = 0
    BanPickHeartTimeNum = 0
end

function RegisterBanPickTimer()
    XCLOG("OK in RegisterSearchTimer")
    if BanPickTimer == nil then
        BanPickTimer = RegistTimerEvent(1, UpdateBanPickTimer, nil)
        EnableTimer(BanPickTimer)
    end
end

function RemoveBanPickTimer()
    XCLOG("RemoveBanPickTimer")
    DisableTimer(BanPickTimer)
    BanPickTimer = nil
end

function UpdateBanPickTimer(ft)
    XCLOG("UpdateBanPickTimer: "..tostring(BanPickTimeNum))
    BanPickTimeNum = BanPickTimeNum - 1
    BanPickHeartTimeNum = BanPickHeartTimeNum + 1
    if BanPickHeartTimeNum >= BanPickHeartLimitTime then
        sendEvent(EVENT_NEED_SEND_NETHEART_DATA, nil, "BanPickWindow")
        BanPickHeartTimeNum = 0
    end
    if BanPickTimeNum <= 0 then
        BanPickTimeNum = 0
        HideBanPickTimeView()
    else
        --刷新时间
        BanPickTimeLabel:setText(GetMultiLang2("ml_BanPickWindow&&timeDownLable", 1, BanPickTimeNum))
    end
end
--*******************************************************************
