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

LeftPartView            = nil 
RightPartView           = nil
LeftPartPositionX       = nil
RightPartPositionX      = nil
ExpProgressBar          = nil
BlueProgressBar         = nil
HeroListView            = nil
HeroItemWidth           = 105
HeroItemHeight          = 105
ListHGap                = 10
ListVGap                = 10
HeroItemOffsetX         = nil
HeroListRowY            = nil
HighPriceView           = nil
HighSwallowButton       = nil
HighLabel               = nil
HighCoinIcon            = nil
ChoosedHeros            = {}
ChoosedHeroIDs          = {}
HighEXPAdded            = nil
HighLevelReached        = nil
SwallowHeroIcon         = nil
SwallowHero             = {}
SwallowHeroBase         = {}
HeroID                  = nil
AllHerosData            = {}
BaseXP                  = nil
TotalXP                 = nil
HighExp                 = nil
HighCost                = nil
PlayerInfo              = {}
OldSwallowHeroInfo      = nil

LevelTransValue         = 0
HpTransValue            = 0
AttackTransValue        = 0
DefenseTransValue       = 0
RecuteTransValue        = 0
ChoosedExpValue         = 0
CardLimitLevel          = 0
HeromaxLevel            = 0
UserLevelLimit          = false
MaxLevelLimit           = false
NoCards                 = false

RedPointViewTable       = {}
AllHerosViewTable       = {}
RecordAllHerosData      = {}
ProgressMaxWidth        = 230
HasStatusConfiged       = false


UpImageTab              = {}
DownImageTab            = {}
AllUpDateHeroTable      = {}
AHeroUpdateTable        = {}
ButtonScoreTimer        = nil
HeroIndex               = 1
CurChannel              = nil

YNLevelLimit            = 35
YNSoulMod               = 1.5

FONT_TYPE = "Default-20"
FONT_SIZE = 20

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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )
    InitImgResource()

    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
    MainWindow:setEnable(true)
    GetGuideStep()
    InitData()
    ConfigPlayerInfo()
    ConfigWindowStatus()
    ConfigCardLimitLevel()
    ConfigSwallowHeroInfo()
    ConfigAllHerosData()
    ConfigSwallowHeroView()
    AnimationOnShow()
    configHeroList()
    RefreshSwallowHeroInfo()
    ConfigValueTextPos()
    ConfigGrowValue()
    RefreshProgress()
    RefreshButtons()
    MainWindow_ResultView:setHide(true)
    CreateTimerEvent()
    SetUpdateHeroTable()
    GotHeroIndex(HeroID)
    DealButtonOnInit()
    --ShowScrollingTip(GetMultiLang("ml_ScrollingTipLabel&&swallow_hero"),SCROLLING_TIP_WINDOW)
end

function InitImgResource()
    thisGroup:RetainDynamicImage("png/ui/frames/green_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/green_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_frame.png")
    thisGroup:RetainDynamicImage("png/ui/icons/small_star_1.png")
    thisGroup:RetainDynamicImage("png/ui/icons/big_star_off.png")
    for i,currentType in ipairs(CARD_ELEMENT_DICT) do
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. currentType .. ".png")
    end
end

function ConfigCardLimitLevel()
    local cardLimitLevelJson = DataCenterGetUserArchiveObjectString("user_level&&" .. PlayerInfo.level .. "&&cardLevelLimit")
    if cardLimitLevelJson ~= nil then
        CardLimitLevel       = json4lua_decode(cardLimitLevelJson)
    else
        CardLimitLevel       = 80
    end
    
    local currentCardJson    = DataCenterGetCardUIAttrib(HeroID)
    local currentCard        = json4lua_decode(currentCardJson)
    local starLevel          = GetCardBaseInfoByCardId( tostring(currentCard.BASE_ID), "starLevel" )
    HeromaxLevel             = GetCardStarLevelBaseByLevel( tostring(starLevel) )
end

function onHide()
    --HeroListView:deleteAllSubView()
    LevelTransValue         = 0
    HpTransValue            = 0
    AttackTransValue        = 0
    DefenseTransValue       = 0
    RecuteTransValue        = 0
    cancelViewAnimation(LevelTransID)
    cancelViewAnimation(HpTransID)
    cancelViewAnimation(AttackTransID)
    cancelViewAnimation(DefenseTransID)
    cancelViewAnimation(RecuteTransID)
    thisGroup:ReleaseAllDynamicImage()
    OldSwallowHeroInfo = nil
    StopButtonTimer()
end

function onLoad()
    CurChannel = getConfig("channel")
    thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end

function InitViewTarget()
    LeftPartView 		= MainWindow_LeftPart
	RightPartView 		= MainWindow_RightPart
    ExpProgressBar 		= MainWindow_RightPart_ExpProgressBar
    BlueProgressBar		= MainWindow_RightPart_BlueProgressBar
    HeroListView 		= MainWindow_RightPart_HeroList
    HighPriceView 		= MainWindow_RightPart_HighPriceView
    HighSwallowButton 	= MainWindow_RightPart_HighSwallowButton
    HighLabel 			= MainWindow_RightPart_HighPriceView_PriceLabel
    HighCoinIcon 		= MainWindow_RightPart_HighPriceView_CoinIcon
    HighEXPAdded 		= MainWindow_RightPart_HighEXPAdded
    HighLevelReached 	= MainWindow_RightPart_HighLevelReached
    HighPriceView:setEnable(false)
    SwallowHeroIcon 	= MainWindow_RightPart_HeroIcon
    NoCardsView			= MainWindow_RightPart_NoCardsView
    UpImageTab = {}
    UpImageTab[1]       = MainWindow_RightPart_leftButtonView_UpButton2
    UpImageTab[2]       = MainWindow_RightPart_leftButtonView_UpButton3
    UpImageTab[3]       = MainWindow_RightPart_leftButtonView_UpButton1

    DownImageTab = {}
    DownImageTab[1]     = MainWindow_RightPart_rightButtonView_DownButton1
    DownImageTab[2]     = MainWindow_RightPart_rightButtonView_DownButton2
    DownImageTab[3]     = MainWindow_RightPart_rightButtonView_DownButton3
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function GetCardBaseInfoByCardId( cardId, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local currentCardBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId .. str)
    local cardBaseInfo = json4lua_decode(currentCardBaseJson)
    return cardBaseInfo
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function GetCardLevelBaseByLevel( level )
    local cardLevelJson = DataCenterGetUserArchiveObjectString("card_level&&" .. level)
    local cardLevelBase = json4lua_decode(cardLevelJson)
    return cardLevelBase
end

function GetCardStarLevelBaseByLevel( level )
    local cardStarLevelBaseJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. level .."&&maxLevel")
    local cardStarLevelBase = json4lua_decode(cardStarLevelBaseJson)
    return cardStarLevelBase
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function ConfigWindowStatus()
    if HasStatusConfiged == false then
        MainWindow_RightPart_SwallowBtnLabel:setEnable(false)
        MainWindow_RightPart_SwallowBtnLabel:setText(GetMultiLang("ml_GeneralLang&&swallow_hero"))

        MainWindow_LeftPart_DescriptionInfo:setText( GetMultiLang("ml_SwallowHeroWindow&&swallow_title") )
        MainWindow_RightPart_NoCardsView_NoCardsHint:setText( GetMultiLang("ml_SwallowHeroWindow&&no_cards_swallow") )

        MainWindow_RightPart_HPTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&hp") )
        MainWindow_RightPart_DefenseTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&defense") )
        MainWindow_RightPart_DamageTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&attack") )
        MainWindow_RightPart_RecoverTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&recovery") )
        
        MainWindow_ResultView_HPTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&hp") )
        MainWindow_ResultView_AttackTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&attack") )
        MainWindow_ResultView_DefTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&defense") )
        MainWindow_ResultView_RecoverTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&recovery") )
    end
    HasStatusConfiged = true
end

function ConfigSwallowHeroView()
    local elementType = "fire"
    if SwallowHeroBase ~= nil and SwallowHeroBase.resID ~= "" then
        elementType = CARD_ELEMENT_DICT[SwallowHeroBase.elementAttr]
        HeroImageUrl = "png/role/" .. RoleResIDFilter(SwallowHeroBase.resID) .. "/portrait/" .. "3.png"
    end
    if HeroImageUrl ~= nil then
        thisGroup:RetainDynamicImage(HeroImageUrl)
        SwallowHeroIcon:setImage(HeroImageUrl)
    end

    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(SwallowHeroBase.talent)
    HeroTypeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    MainWindow_RightPart_HeroIconBG:setImage(HeroBgUrl)
    MainWindow_RightPart_HeroFrameIcon:setImage(HeroFrameUrl)
    MainWindow_RightPart_HeroTypeIcon:setImage(HeroTypeUrl)
    
    MainWindow_RightPart_SelectPartyIcon:setHide(true)
    MainWindow_RightPart_NoneSelectPartyIcon:setHide(true)

    XCLOG("AllHerosData;;;;"..json4lua_encode(AllHerosData))
    XCLOG("HeroID:::::::"..HeroID)

    if AllHerosData[HeroID].teamID == 1 then
        MainWindow_RightPart_SelectPartyIcon:setHide(false)
    elseif AllHerosData[HeroID].teamID == 2 then
        MainWindow_RightPart_NoneSelectPartyIcon:setHide(false)
    end
    local startCount = SwallowHeroBase.starLevel
    MainWindow_RightPart_Star1:setHide(true)
    MainWindow_RightPart_Star2:setHide(true)
    MainWindow_RightPart_Star3:setHide(true)
    MainWindow_RightPart_Star4:setHide(true)
    MainWindow_RightPart_Star5:setHide(true)
    MainWindow_RightPart_Star6:setHide(true)
    MainWindow_RightPart_Star7:setHide(true)
    MainWindow_RightPart_Star8:setHide(true)
    MainWindow_RightPart_Star9:setHide(true)
    MainWindow_RightPart_Star10:setHide(true)
    if startCount == 1 then
        MainWindow_RightPart_Star1:setHide(false)
    elseif startCount == 2 then
        MainWindow_RightPart_Star2:setHide(false)
    elseif startCount == 3 then
        MainWindow_RightPart_Star3:setHide(false)
    elseif startCount == 4 then
        MainWindow_RightPart_Star4:setHide(false)
    elseif startCount == 5 then
        MainWindow_RightPart_Star5:setHide(false)
    elseif startCount == 6 then
        MainWindow_RightPart_Star6:setHide(false)
    elseif startCount == 7 then
        MainWindow_RightPart_Star7:setHide(false)
    elseif startCount == 8 then
        MainWindow_RightPart_Star8:setHide(false)
    elseif startCount == 9 then
        MainWindow_RightPart_Star9:setHide(false)
    elseif startCount == 10 then
        MainWindow_RightPart_Star10:setHide(false)
    end
end

function RefreshSwallowHeroInfo()
    --if LevelTransValue == 0 then
        LevelTransValue         = SwallowHero.LEVEL
        HpTransValue            = roundNumber(SwallowHero.HEALTH_POINT)
        AttackTransValue        = roundNumber(SwallowHero.ATK_POINT)
        DefenseTransValue       = roundNumber(SwallowHero.DEF_POINT)
        RecuteTransValue        = roundNumber(SwallowHero.RECU_POINT)
        MainWindow_RightPart_LevelValue:setText(LevelTransValue)
        MainWindow_RightPart_HPValue:setText(HpTransValue)
        MainWindow_RightPart_DamageValue:setText(AttackTransValue)
        MainWindow_RightPart_DefenseValue:setText(DefenseTransValue)
        MainWindow_RightPart_RecoverValue:setText(RecuteTransValue)
    --[[else
        LevelTransID = MainWindow_RightPart_LevelValue:setValueTrans(LevelTransValue, SwallowHero.LEVEL, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GoToLevelTrans", "", 0)

        HpTransID = MainWindow_RightPart_HPValue:setValueTrans(HpTransValue, roundNumber(SwallowHero.HEALTH_POINT), TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GoToHpTrans", "", 0)

        AttackTransID = MainWindow_RightPart_DamageValue:setValueTrans(AttackTransValue, roundNumber(SwallowHero.ATK_POINT), TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GoToAttackTrans", "", 0)
        
        DefenseTransID = MainWindow_RightPart_DefenseValue:setValueTrans(DefenseTransValue, roundNumber(SwallowHero.DEF_POINT), TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GoToDefenseTrans", "", 0)
        
        RecuteTransID = MainWindow_RightPart_RecoverValue:setValueTrans(RecuteTransValue, roundNumber(SwallowHero.RECU_POINT), TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GoToRecuteTrans", "", 0)
    end--]]
end

function GoToLevelTrans(ft, c, ud)
    local value = int(c)
    MainWindow_RightPart_LevelValue:setText(value)
end

function GoToHpTrans(ft, c, ud)
    local value = int(c)
    MainWindow_RightPart_HPValue:setText(value)
end

function GoToAttackTrans(ft, c, ud)
    local value = int(c)
    MainWindow_RightPart_DamageValue:setText(value)
end

function GoToDefenseTrans(ft, c, ud)
    local value = int(c)
    MainWindow_RightPart_DefenseValue:setText(value)
end

function GoToRecuteTrans(ft, c, ud)
    local value = int(c)
    MainWindow_RightPart_RecoverValue:setText(value)
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "StartGuideMode", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    if (LastWindowName == "HeroFullInfoWindow") then
        sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)
    end
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function showWindow(windowName,showBlack)
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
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
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_SEND_HEROID then
        HeroID = is:readUTF8()
    elseif msgid == EVENT_TRANS_HEROBAG_DATA then
        AllUpDateHeroTable = {}
        local heroJson = is:readUTF8()
        XCLOG("heroJson:"..heroJson)
        AllUpDateHeroTable = json4lua_decode(heroJson)
    elseif msgid == EVENT_GAME_LOG_OUT then
        HeroListView:deleteAllSubView()
        AllHerosViewTable       = nil
        RecordAllHerosData      = nil
        AllHerosViewTable       = {}
        RecordAllHerosData      = {}
        RedPointViewTable       = {}
        GuideDetailStep         = 1
        GuideSecondDetailStep   = 1
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
    end
end  

function InitData()
    ChoosedHeros = {}
    ChoosedHeroIDs = {}
    ChoosedExpValue = 0
end

function ConfigAllHerosData()
    local allHerosJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    AllHerosData = json4lua_decode(allHerosJson)
    AllHerosTable = {}
    local index = 1
    for key in pairs(AllHerosData) do
        AllHerosData[key].teamID = 3
        local sortId = GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId), "sortId" )
        local compseXp = GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId), "compseXp" )
        table.insert(AllHerosTable,AllHerosData[key])
        AllHerosTable[index].sortId = sortId
        AllHerosTable[index].compseXp = compseXp
        AllHerosTable[index].xp = AllHerosData[key].xp
        index = index + 1
    end
    ConfigPartyHero()
    table.sort(AllHerosTable,SortHerosByTeam)
end

function configHeroList()
    HeroItemOffsetX = 0
    HeroListRowY = 0
    
    local hasHeroCard = false
    for key in pairs(RecordAllHerosData) do
        hasHeroCard = false
        for i, currentData in ipairs(AllHerosTable) do
            if key == tostring(currentData.id) and currentData.teamID == 3 then
                hasHeroCard = true
                break
            end
        end
        if hasHeroCard == false then
            HeroListView:deleteSubView( key )
            AllHerosViewTable[ key ] = nil
        end
    end
    
    HeroListView:deleteSubView( tostring(HeroID) )
    AllHerosViewTable[ tostring(HeroID) ] = nil
    
    NoCards = true
    RecordAllHerosData = {}
    local index = 1
    local currentData = nil
    for i,currentData in pairs(AllHerosTable) do
        if currentData.teamID ~= 1 and currentData.teamID ~= 2 and currentData.id ~= tonumber(HeroID) and currentData.compseXp > 0 then
            NoCards = false
            RecordAllHerosData[ tostring(currentData.id) ] = currentData.id
            renderHero(currentData)
            if index%5 == 0 then
                index = 1
                HeroItemOffsetX = 0
                HeroListRowY = HeroListRowY + HeroItemHeight + ListVGap
            else
                index = index + 1
                HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + ListHGap
            end
        end
    end
    HeroListView:setSize(HeroListView:getWidth(), HeroListView:getHeight())
    HeroListView:scrollToTop()
    RefreshCardsStatus()
end

function RefreshCardsStatus()
    if NoCards == true then
        NoCardsView:setHide(false)
    else
        NoCardsView:setHide(true)
    end
end

function renderHero(renderHero)
    local recordBaseView = AllHerosViewTable[ tostring(renderHero.id) ]
    if recordBaseView ~= nil then
        local resID = GetCardBaseInfoByCardId( tostring(renderHero.cardId), "resID" )
        local renderImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
        thisGroup:RetainDynamicImage(renderImageUrl)

        recordBaseView:setPosition(HeroItemOffsetX, HeroListRowY)
        if RedPointViewTable[tostring(renderHero.id)] ~= nil then
            ChangeRedPointNumByViewId(RedPointViewTable[tostring(renderHero.id)], 0)
        end
        return
    end

    local currentCardBase = GetCardBaseInfoByCardId( tostring(renderHero.cardId) )
    
    local elementType = "fire"
    local imageUrl = nil

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        imageUrl = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
    end
    local baseview = AddView( HeroListView, renderHero.id, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight + 10, false, false )

    local maxLevel = currentCardBase.maxStarLevel
    local bgUrl, frameUrl = GetCardFrameByQuality(currentCardBase.talent)
    local heroBG = AddImageView( baseview, "bg", 3, 3, 100, 100, false, false, false, bgUrl,true)
    if imageUrl ~= nil then
        local heroImage = AddImageView( baseview, "image", 4, 4, 97, 97, false, false, false, imageUrl,true)
    end

    local heroFrame = AddImageView( baseview, "frame", 0, 0, 105, 105, false, false, false, frameUrl,true)

    local typeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    local typeIcon = AddImageView( baseview, "type", 2, 2, 22, 22, false, false, false, typeUrl,true)
    
    local ClickButton = AddButtonView( baseview, renderHero.id, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, "ffffffff", false)
    ClickButton:setDefaultClick(false)
    if GuideStep >= GUIDE_FINAL_STEP then
        ClickButton:setOnHoldScript("onHeroItemHold")
        ClickButton:setButtonOnHoldTime(BUTTON_HOLD_DURATION)
    end
    
    local HeroBottomView = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
    HeroBottomView:setEnable(false)
    
    local starUrl = ""
    local StarCount = currentCardBase.starLevel
    local StarStartX = 0
    XCLOG("StarCount: " .. StarCount)
    
    if StarCount < 6  then
        if maxLevel > 5 then
            maxLevel = 5
        end
        for i=1, maxLevel do
            if i <= StarCount then
                starUrl = "png/ui/icons/small_star_1.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( HeroBottomView, i, StarStartX, 0, 18, 19, false, false, false, starUrl,true)
            StarStartX = StarStartX + 18
        end
    else

        StarCount = StarCount - 5
        for i=1,5 do
            if i <= StarCount then
                AddImageView(HeroBottomView, "herostar", StarStartX, -7, 25, 26, false, false, false,"png/ui/icons/big_star_on.png" )
                StarStartX = StarStartX + 18
            else
                AddImageView(HeroBottomView, "herostar", StarStartX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
                StarStartX = StarStartX + 18
            end
        end
    end
    if currentCardBase.starLevel > 5 then
        StarStartX = 5 * 18
    end
   
    local starwidth = StarStartX
    HeroBottomView:setSize(starwidth,19)
    XCLOG("starwidth: " .. starwidth)
    HeroBottomView:setX( (HeroItemWidth - starwidth)/2 )

    --[[local AlignCenter = 2
    local LevelFontType = FONT_TYPE
    local LevelCostFontSize = FONT_SIZE
    local LevelFontColor = "ffffffff"
    local levelInfo = nil
    if currentCard.LEVEL >= maxLevel then
        --levelInfo = "Lv.MAX"
        levelInfo = "等级" .. maxLevel
    else
        levelInfo = "等级" .. currentCard.LEVEL
    end
    local herobottomlevel = AddLabelView( baseview, "herolevel", 0, HeroItemHeight-15, HeroItemWidth, 21, AlignCenter,
											 LevelFontType, LevelCostFontSize, LevelFontColor, false, levelInfo )--]]
    
    AllHerosViewTable[ tostring(renderHero.id) ] = baseview
end

function onHeroItemHold(self)
    local tag = self:getTag()
    local currentCardJson = nil
    local currentCard = nil
    currentCardJson = DataCenterGetCardUIAttrib(tag)
    currentCard = json4lua_decode(currentCardJson)
    local operationType = GetCardBaseInfoByCardId( tostring(currentCard.BASE_ID), "operationType" )
    local heroXP = 0
    if operationType == 1 then
        local heroXPJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tag .. "&&xp")
        if heroXPJson ~= nil then
            heroXP = json4lua_decode(heroXPJson)
            heroXP = roundNumber(heroXP * GetGlobalSettingsByKey("swallowXpMod").value)
        end
        ShowFloatMessage(GetMultiLang2("ml_AllHerosWindow&&exp_card_hint", 1, heroXP),2)
        return
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tag )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )
    showWindow("HeroFullInfoWindow",true)
end

function OnHeroItemClicked(self)
    local isRemoved = false
    local baseview = self:getSuper()
    local tag = baseview:getTag()

    for i,currentView in ipairs(ChoosedHeros) do
        if currentView:getTag() == tag then
            removeChoosedHeros(i)
            isRemoved = true
            break
        end
    end
    if not isRemoved then
        if MaxLevelLimit then
            ShowFloatMessage(GetMultiLang("ml_SwallowHeroWindow&&card_reach_maxLevel"),1)
            return
        elseif UserLevelLimit then
            ShowFloatMessage(GetMultiLang("ml_SwallowHeroWindow&&card_level_limit"),1)
            return
        end
        table.insert(ChoosedHeros,baseview)
        addChoosedHeros(baseview)
    end
    RefreshProgress(tag, isRemoved)
    RefreshButtons()
    if GuideStep == GUIDE_SWALLOW_CARD then
        if GuideDetailStep == 1 then
            sendBuiltInStatEvent(20503)
        elseif GuideDetailStep == 2 then
            sendBuiltInStatEvent(20504)
        end
        GuideDetailStep = GuideDetailStep + 1
        IntoGuideMode()
    end
end

function removeChoosedHeros(index)
    local numberView = nil
    for i,currentView in ipairs(ChoosedHeros) do
        local tag = currentView:getTag()
        if i == index then
            ChangeRedPointNumByViewId(RedPointViewTable[tag], 0)
        elseif i > index then
            ChangeRedPointNumByViewId(RedPointViewTable[tag], i-1)
        end
    end
    table.remove(ChoosedHeros,index)
end

function addChoosedHeros(currentView)
    local tag = currentView:getTag()
    if RedPointViewTable[tag] == nil then
        RedPointViewTable[tag] = CreateRedPointView(currentView, #ChoosedHeros)
    else
        ChangeRedPointNumByViewId(RedPointViewTable[tag], #ChoosedHeros)
    end
end

function RefreshProgress(id, isRemoved)
    local currentExp = AllHerosData[HeroID].xp - BaseXP
    local currentId = nil
    local currentElementRatio = nil
    HighExp = 0
    if id == nil then
        ChoosedExpValue = 0
        ChoosedHeroIDs = {}
    else
        currentId = id
        currentHeroBase = GetCardBaseInfoByCardId( tostring(AllHerosData[currentId].cardId) )
        currentElementRatio = 1
        if currentHeroBase.elementAttr == SwallowHeroBase.elementAttr then
            currentElementRatio = GetGlobalSettingsByKey("swallowSameAttrMod").value
        end
        if isRemoved then
            for i,currentValue in ipairs(ChoosedHeroIDs) do
                if currentValue == currentId then
                    table.remove(ChoosedHeroIDs,i)
                    break
                end
            end
            ChoosedExpValue = ChoosedExpValue - ( AllHerosData[currentId].xp + currentHeroBase.compseXp ) * currentElementRatio
        else
            table.insert(ChoosedHeroIDs,currentId)
            ChoosedExpValue = ChoosedExpValue + ( AllHerosData[currentId].xp + currentHeroBase.compseXp ) * currentElementRatio
        end
    end
    HighExp = roundNumber( ChoosedExpValue * GetGlobalSettingsByKey("advSwallowXpMod").value )
    local expWidth = currentExp/TotalXP * ProgressMaxWidth
    if expWidth > ProgressMaxWidth then
        expWidth = ProgressMaxWidth
    end
    ExpProgressBar:setSize(expWidth,18)

    local blueExpWidth = (currentExp + HighExp)/TotalXP * ProgressMaxWidth
    if blueExpWidth > ProgressMaxWidth then
        blueExpWidth = ProgressMaxWidth
    end
    BlueProgressBar:setSize(blueExpWidth,18)

    HighEXPAdded:setText("+" .. HighExp)
    if HighExp > 0 then
        HighEXPAdded:setHide(false)
    else
        HighEXPAdded:setHide(true)
    end
    local exp2 = AllHerosData[HeroID].xp + HighExp
    local highReachLevel = DataCenterCardExp2Level( exp2, SwallowHeroBase.starLevel )
    
    UserLevelLimit = false
    MaxLevelLimit = false
    if highReachLevel >= CardLimitLevel or highReachLevel >= HeromaxLevel then
        if highReachLevel >= CardLimitLevel then
            UserLevelLimit = true
        end
        if highReachLevel >= HeromaxLevel then
            MaxLevelLimit = true
        end
        if CardLimitLevel < HeromaxLevel then
            HighLevelReached:setColor(FONT_COLOR_RED)
            HighLevelReached:setText(CardLimitLevel)
        else
            HighLevelReached:setColor(FONT_COLOR_GREEN)
            HighLevelReached:setText(HeromaxLevel)
        end
    else
        HighLevelReached:setColor(FONT_COLOR_WHITE)
        HighLevelReached:setText(highReachLevel)
    end
end

function RefreshButtons()
    local soulMod = GetGlobalSettingsByKey("advSwallowSoulMod").value
    HighCost = roundNumber(HighExp * soulMod)
    if IsYNPlatformChannel() then
        if SwallowHero.LEVEL >= YNLevelLimit then
            HighCost = roundNumber(HighExp * soulMod * YNSoulMod)
        end
    end

    local gap = 5
    HighLabel:setText(HighCost)
    local highLabelWidth = HighLabel:checkLabelStrWidth(HighLabel:getText())
    HighCoinIcon:setX(highLabelWidth + gap)
    HighPriceView:setSize(highLabelWidth + gap + HighCoinIcon:getWidth(),HighPriceView:getHeight())
    HighPriceView:setX(HighSwallowButton:getX() + (HighSwallowButton:getWidth() - HighPriceView:getWidth())/2)
    
    if HighCost > PlayerInfo.soul then
        HighLabel:setColor("ffcc0000")
    else
        HighLabel:setColor("ffffffff")
    end
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function ReachMaxLevel()
    local currentCardJson = DataCenterGetCardUIAttrib(HeroID)
    local currentCard = json4lua_decode(currentCardJson)
    if currentCard.LEVEL >= HeromaxLevel then
        return true
    end
    return false
end

function ReachLimitLevel()
    local currentCardJson = DataCenterGetCardUIAttrib(HeroID)
    local currentCard = json4lua_decode(currentCardJson)
    if currentCard.LEVEL >= CardLimitLevel then
        return true
    end
    return false
end

function onHighSwallow( self )
    if #ChoosedHeroIDs <= 0 then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SwallowHeroWindow&&choose_swallow_card"),nil,nil,nil,nil,false )
    elseif ReachMaxLevel() then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SwallowHeroWindow&&card_reach_maxLevel"),nil,nil,nil,nil,false )
    elseif ReachLimitLevel() then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SwallowHeroWindow&&card_level_limit"),nil,nil,nil,nil,false )
    elseif HighCost > PlayerInfo.soul then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&food_not_enough"),nil,nil,nil,nil,false )
    else
        local hasHighStarHero = false
        for i,currentId in ipairs(ChoosedHeroIDs) do
            local currentHeroData = GetCardBaseInfoByCardId( tostring(AllHerosData[currentId].cardId) )
            if currentHeroData.starLevel >= 3 then
                hasHighStarHero = true
                break
            end
        end
        if hasHighStarHero and GuideStep >= GUIDE_FINAL_STEP then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SwallowHeroWindow&&swallow_hint_confirm") ,nil,nil,RequestHighSwallowHero,nil )
        else
            RequestHighSwallowHero()
        end
    end
end

function RequestHighSwallowHero()
    local DataTable = {}
    DataTable[1] = "Card.swallow"
    DataTable[2] = {HeroID,ChoosedHeroIDs,1}
    RequestBackEndToRecordGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSwallowCallback", 1)
    MainWindow:setEnable(false)
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    if GuideStep == GUIDE_SWALLOW_CARD then
        GuideDetailStep = GuideDetailStep + 1
        sendBuiltInStatEvent(20505)
    end
end

function OnSwallowCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        if GuideStep < GUIDE_FINAL_STEP then
            IntoGuideMode()
        end
        local dataJson = is:readUTF8()
        SwallowedData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        AllHerosData[HeroID].xp = AllHerosData[HeroID].xp + SwallowedData.xp
        for i,currentView in ipairs(ChoosedHeros) do
            currentId = currentView:getTag()
            AllHerosData[currentId] = nil
        end
        UpdateUserCardForDataCenter()
        
        ChoosedHeros = {}
        --HeroListView:deleteAllSubView()
        ConfigPlayerInfo()
        ConfigSwallowHeroInfo()
        ConfigAllHerosData()
        configHeroList()
        RefreshSwallowHeroInfo()
        ConfigGrowValue()
        RefreshProgress()
        RefreshButtons()
        ConfigResultView()

        --更新战力
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    else
        ShowErrorCodeMessage(ec)
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
    end
    MainWindow:setEnable(true)
end

function UpdateUserCardForDataCenter()
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(AllHerosData))
    
    --卸下装备
    local equipmentsLen = #SwallowedData.equipments
    if equipmentsLen > 0 then
        local equipmentJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
        local equipmentData = json4lua_decode(equipmentJson)
        for i,equipMentId in ipairs(SwallowedData.equipments) do
            if equipmentData[tostring(equipMentId)] ~= nil then
                equipmentData[tostring(equipMentId)].ownerId = 0
            end
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment", json4lua_encode(equipmentData))
    end
    
    --卸下宝物
    local equipments2Len = #SwallowedData.equipments2
    if equipments2Len > 0 then
        local equipment2Json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
        local equipment2Data = json4lua_decode(equipment2Json)
        for i,equipMentId in ipairs(SwallowedData.equipments2) do
            if equipment2Data[tostring(equipMentId)] ~= nil then
                equipment2Data[tostring(equipMentId)].ownerId = 0
            end
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2", json4lua_encode(equipment2Data))
    end
end

function ConfigResultView()
    MainWindow_ResultView:setHide(false)
    local expIconUrl = ""
    local expIconWidth = 0
    local expIconHeight = 0
    local titleWidth = 158
    local titleHeight = 82
    local swallowTypeIcon = "png/ui/windows/SwallowHeroWindow/success.png"
    if SwallowedData.successType == 1 then
        titleWidth = 158
        titleHeight = 82
        swallowTypeIcon = "png/ui/windows/SwallowHeroWindow/success.png"
    elseif SwallowedData.successType == 2 then
        titleWidth = 248
        titleHeight = 84
        expIconWidth = 134
        expIconHeight = 29
        swallowTypeIcon = "png/ui/windows/SwallowHeroWindow/big_success.png"
        expIconUrl = "png/ui/windows/SwallowHeroWindow/exp_big.png"
    elseif SwallowedData.successType == 3 then
        titleWidth = 250
        titleHeight = 82
        expIconWidth = 126
        expIconHeight = 33
        swallowTypeIcon = "png/ui/windows/SwallowHeroWindow/super_success.png"
        expIconUrl = "png/ui/windows/SwallowHeroWindow/exp_super.png"
    end
    MainWindow_ResultView_Title:setSize(titleWidth,titleHeight)
    thisGroup:RetainDynamicImage(swallowTypeIcon)
    MainWindow_ResultView_Title:setImage(swallowTypeIcon)
    MainWindow_ResultView_Title:setX( MainWindow_ResultView_BG:getX() + (MainWindow_ResultView_BG:getWidth() - titleWidth)/2 )
    
    if expIconUrl == "" then
        MainWindow_ResultView_ExpAddIcon:setHide(true)
    else
        thisGroup:RetainDynamicImage(expIconUrl)
        MainWindow_ResultView_ExpAddIcon:setImage(expIconUrl)
        MainWindow_ResultView_ExpAddIcon:setSize(expIconWidth,expIconHeight)
        MainWindow_ResultView_ExpAddIcon:setHide(false)
    end

    MainWindow_ResultView_HeroIconBG:setImage(HeroBgUrl)
    MainWindow_ResultView_HeroIcon:setImage(HeroImageUrl)
    MainWindow_ResultView_HeroFrameIcon:setImage(HeroFrameUrl)
    MainWindow_ResultView_HeroTypeIcon:setImage(HeroTypeUrl)
    local nameInfo = SwallowHeroBase.name
    if SwallowHero.ADV_LV > 0 then
        nameInfo = nameInfo .. " + " .. SwallowHero.ADV_LV
    end
    MainWindow_ResultView_NameLabel:setText(nameInfo)

    MainWindow_ResultView_LVLabel:setText("Lv" .. " " .. OldSwallowHeroInfo.LEVEL)
    MainWindow_ResultView_HPLabel:setText(roundNumber(OldSwallowHeroInfo.HEALTH_POINT))
    MainWindow_ResultView_AttackLabel:setText(roundNumber(OldSwallowHeroInfo.ATK_POINT))
    MainWindow_ResultView_DefLabel:setText(roundNumber(OldSwallowHeroInfo.DEF_POINT))
    MainWindow_ResultView_RecoverLabel:setText(roundNumber(OldSwallowHeroInfo.RECU_POINT))
    
    MainWindow_ResultView_NextLVLabel:setText("Lv" .. " " .. SwallowHero.LEVEL)
    MainWindow_ResultView_NextHPLabel:setText(roundNumber(SwallowHero.HEALTH_POINT))
    MainWindow_ResultView_NextAttackLabel:setText(roundNumber(SwallowHero.ATK_POINT))
    MainWindow_ResultView_NextDefLabel:setText(roundNumber(SwallowHero.DEF_POINT))
    MainWindow_ResultView_NextRecoverLabel:setText(roundNumber(SwallowHero.RECU_POINT))
    
    local hpGrowValue = roundNumber(SwallowHero.HEALTH_POINT) - roundNumber(OldSwallowHeroInfo.HEALTH_POINT)
    if hpGrowValue > 0 then
        local hpGrowX = MainWindow_ResultView_NextHPLabel:getX() + MainWindow_ResultView_NextHPLabel:checkLabelStrWidth( MainWindow_ResultView_NextHPLabel:getText() ) + 5
        MainWindow_ResultView_HPGrowLabel:setX(hpGrowX)
        MainWindow_ResultView_HPGrowLabel:setText("(+" .. hpGrowValue .. ")")
        MainWindow_ResultView_HPGrowLabel:setHide(false)
    else
        MainWindow_ResultView_HPGrowLabel:setHide(true)
    end
    
    local attackGrowValue = roundNumber(SwallowHero.ATK_POINT) - roundNumber(OldSwallowHeroInfo.ATK_POINT)
    if attackGrowValue > 0 then
        local attackGrowX = MainWindow_ResultView_NextAttackLabel:getX() + MainWindow_ResultView_NextAttackLabel:checkLabelStrWidth( MainWindow_ResultView_NextAttackLabel:getText() ) + 5
        MainWindow_ResultView_AttackGrowLabel:setX(attackGrowX)
        MainWindow_ResultView_AttackGrowLabel:setText("(+" .. attackGrowValue .. ")")
        MainWindow_ResultView_AttackGrowLabel:setHide(false)
    else
        MainWindow_ResultView_AttackGrowLabel:setHide(true)
    end
    
    local defGrowValue = roundNumber(SwallowHero.DEF_POINT) - roundNumber(OldSwallowHeroInfo.DEF_POINT)
    if defGrowValue > 0 then
        local defGrowX = MainWindow_ResultView_NextDefLabel:getX() + MainWindow_ResultView_NextDefLabel:checkLabelStrWidth( MainWindow_ResultView_NextDefLabel:getText() ) + 5
        MainWindow_ResultView_DefGrowLabel:setX(defGrowX)
        MainWindow_ResultView_DefGrowLabel:setText("(+" .. defGrowValue .. ")")
        MainWindow_ResultView_DefGrowLabel:setHide(false)
    else
        MainWindow_ResultView_DefGrowLabel:setHide(true)
    end
    
    local recGrowValue = roundNumber(SwallowHero.RECU_POINT) - roundNumber(OldSwallowHeroInfo.RECU_POINT)
    if recGrowValue > 0 then
        local recGrowX = MainWindow_ResultView_NextRecoverLabel:getX() + MainWindow_ResultView_NextRecoverLabel:checkLabelStrWidth( MainWindow_ResultView_NextRecoverLabel:getText() ) + 5
        MainWindow_ResultView_RecoverGrowLabel:setX(recGrowX)
        MainWindow_ResultView_RecoverGrowLabel:setText("(+" .. recGrowValue .. ")")
        MainWindow_ResultView_RecoverGrowLabel:setHide(false)
    else
        MainWindow_ResultView_RecoverGrowLabel:setHide(true)
    end
    
    MainWindow_ResultView_ResultLabel:setText(GetMultiLang("ml_HeroBreakthroughWindow&&training_value_up"))
    if OldSwallowHeroInfo.LEVEL == SwallowHero.LEVEL then
        MainWindow_ResultView_ResultLabel:setHide(true)
    else
        MainWindow_ResultView_ResultLabel:setHide(false)
    end
    
    OldSwallowHeroInfo = SwallowHero
end

function OnConfirmResult(self)
    GuideDetailStep = GuideDetailStep + 1
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
    MainWindow_ResultView:setHide(true)
    IntoGuideMode()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function ConfigSwallowHeroInfo()
    local SwallowHeroJson = DataCenterGetCardUIAttrib(HeroID)
    SwallowHero = json4lua_decode(SwallowHeroJson)

    SwallowHeroBase = GetCardBaseInfoByCardId( tostring(SwallowHero.BASE_ID) )

    BaseXP = GetCardLevelBaseByLevel( tostring(SwallowHero.LEVEL) ).xp
    local nextBasexp = 0
    if ReachMaxLevel() or ReachLimitLevel() then
        nextBasexp = GetCardLevelBaseByLevel( tostring(SwallowHero.LEVEL) ).xp
    else
        nextBasexp = GetCardLevelBaseByLevel( tostring(SwallowHero.LEVEL + 1) ).xp
    end
    TotalXP = nextBasexp - BaseXP
    if OldSwallowHeroInfo == nil then
        OldSwallowHeroInfo = SwallowHero
    end
end

function ConfigValueTextPos()
    local gap = 6
    local hpValueX = MainWindow_RightPart_HPTitle:getX() + MainWindow_RightPart_HPTitle:checkLabelStrWidth( MainWindow_RightPart_HPTitle:getText() )
    MainWindow_RightPart_HPValue:setX(hpValueX + gap)

    local defValueX = MainWindow_RightPart_DefenseTitle:getX() + MainWindow_RightPart_DefenseTitle:checkLabelStrWidth( MainWindow_RightPart_DefenseTitle:getText() )
    MainWindow_RightPart_DefenseValue:setX(defValueX + gap)

    local damageValueX = MainWindow_RightPart_DamageTitle:getX() + MainWindow_RightPart_DamageTitle:checkLabelStrWidth( MainWindow_RightPart_DamageTitle:getText() )
    MainWindow_RightPart_DamageValue:setX(damageValueX + gap)

    local recValueX = MainWindow_RightPart_RecoverTitle:getX() + MainWindow_RightPart_RecoverTitle:checkLabelStrWidth( MainWindow_RightPart_RecoverTitle:getText() )
    MainWindow_RightPart_RecoverValue:setX(recValueX + gap)
end

function ConfigGrowValue()
    MainWindow_RightPart_HPGrow:setText("(" ..GetMultiLang("ml_SwallowHeroWindow&&grow_hint") .. SwallowHeroBase.hpGrow .. ")")
    MainWindow_RightPart_DefenseGrow:setText("(" ..GetMultiLang("ml_SwallowHeroWindow&&grow_hint") .. SwallowHeroBase.defenseGrow .. ")")
    MainWindow_RightPart_DamageGrow:setText("(" ..GetMultiLang("ml_SwallowHeroWindow&&grow_hint") .. SwallowHeroBase.attackGrow .. ")")
    MainWindow_RightPart_RecoverGrow:setText("(" ..GetMultiLang("ml_SwallowHeroWindow&&grow_hint") .. SwallowHeroBase.resumeGrow .. ")")
    
    local hpGrowX = MainWindow_RightPart_HPValue:getX() + MainWindow_RightPart_HPValue:checkLabelStrWidth( MainWindow_RightPart_HPValue:getText() )
    MainWindow_RightPart_HPGrow:setX(hpGrowX)
    
    local defenseGrowX = MainWindow_RightPart_DefenseValue:getX() + MainWindow_RightPart_DefenseValue:checkLabelStrWidth( MainWindow_RightPart_DefenseValue:getText() )
    MainWindow_RightPart_DefenseGrow:setX(defenseGrowX)
    
    local damageGrowX = MainWindow_RightPart_DamageValue:getX() + MainWindow_RightPart_DamageValue:checkLabelStrWidth( MainWindow_RightPart_DamageValue:getText() )
    MainWindow_RightPart_DamageGrow:setX(damageGrowX)
    
    local recoverGrowX = MainWindow_RightPart_RecoverValue:getX() + MainWindow_RightPart_RecoverValue:checkLabelStrWidth( MainWindow_RightPart_RecoverValue:getText() )
    MainWindow_RightPart_RecoverGrow:setX(recoverGrowX)
end

function OnGoToBattle(self)
    showWindow("BattleMainWindow", true)
end

-- *************************************************
-- 标记阵型成员,并排序
-- *************************************************

function ConfigPartyHero()
    local teamJson 			= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    local teamData 			= json4lua_decode(teamJson)
    local currentHero		= nil
    local currId			= teamData["currId"] + 1
    local currentTeam		= teamData["data"][currId]
    local currentPartner	= teamData["partner"][currId]
    for i, heroId in ipairs(currentTeam) do
    	if heroId ~= 0 then
    		currentHero = AllHerosData[ tostring(heroId) ]
    		currentHero.teamID = 1
    	end
    end
    for i, heroId in ipairs(currentPartner) do
    	if heroId ~= 0 then
    		currentHero = AllHerosData[ tostring(heroId) ]
    		currentHero.teamID = 2
    	end
    end
end

function SortHerosByTeam(a,b)
    if a.sortId ~= b.sortId then
        return a.sortId > b.sortId
    else
        return a.xp < b.xp
    end
end


-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
GuideDetailStep = 1
GuideSecondDetailStep = 1
ClientEventData = nil

function StartGuideMode()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
    sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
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
    local guideMessage = ""
    if GuideStep == GUIDE_SWALLOW_CARD then
        RookieGuideRegisterGroup("SwallowHeroWindow")
        if GuideDetailStep ==1 then
            PlayVoicePrompt(7,5,MainWindow) -- 绿色武侠战斗力很弱可以当做升级经验哦
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroListView)
            RookieGuideShowMaskMode1(tx, ty, 105, 110)
            RookieGuideShowFingerTip(tx + 53, ty)
            guideMessage = GetMultiLang("ml_Guide&&3_SwallowHeroWindow_ChooseCard")
        elseif GuideDetailStep ==2 then
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroListView)
            local xOffset = tx + HeroItemWidth + ListHGap
            RookieGuideShowMaskMode1(xOffset, ty, 105, 110)
            RookieGuideShowFingerTip(xOffset + 53, ty)
            guideMessage = GetMultiLang("ml_Guide&&3_SwallowHeroWindow_ChooseCard")
        --[[elseif GuideDetailStep ==3 then
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroListView)
            local xOffset = tx + HeroItemWidth*2 + ListHGap*2
            RookieGuideShowMaskMode1(xOffset, ty, 105, 110)
            RookieGuideShowFingerTip(xOffset + 53, ty)
            guideMessage = GetMultiLang("ml_Guide&&3_SwallowHeroWindow_ChooseCard")--]]
        elseif GuideDetailStep ==3 then
            -- PlayVoicePrompt(7,4,MainWindow) -- 高级吞噬可以获得双倍升级经验  -- 由于目前没有高级吞噬了 所以该语音暂且屏蔽  -- 胡锦南 2014.6.13
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HighSwallowButton)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx, ty)
            guideMessage = GetMultiLang("ml_Guide&&3_SwallowHeroWindow_HighSwallowButton")
        elseif GuideDetailStep == 4 then
            PlayVoicePrompt(7,10,MainWindow) -- oyeah酷比了，武侠升级成功
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow)
            RookieGuideShowMaskMode1(tx, ty, tw, th)
            guideMessage = GetMultiLang("ml_Guide&&click_go_on")
        elseif GuideDetailStep == 5 then
            --PlayVoicePrompt(7,8,MainWindow) -- 现在队伍又变强了，快起教训敌人吧 -- 步骤调整，接着为升星进阶
            guideMessage = GetMultiLang("ml_Guide&&5_Dock_HerosButton")
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( guideMessage )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_GUIDE_DOCK_HEROSBTN, bis, "Dock")
        end
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    elseif GuideStep == GUIDE_SWALLOW_CARD_SECOND then
        RookieGuideRegisterGroup("SwallowHeroWindow")
        if GuideSecondDetailStep == 1 then
            local indeX = 0
            local indeY = 0
            for i,currentData in pairs(AllHerosTable) do
                if currentData.teamID ~= 1 and currentData.teamID ~= 2 and currentData.id ~= tonumber(HeroID) then
                    if indeX%5 == 0 then
                        indeX = 1
                        indeY = indeY + 1
                    else
                        indeX = indeX + 1
                    end
                    if int(currentData.cardId) == 1315 then
                        break
                    end
                end
            end
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroListView)
            local xOffset = tx + HeroItemWidth*(indeX - 1) + ListHGap*(indeX - 1)
            local yOffset = ty + HeroItemHeight*(indeY - 1) + ListVGap*(indeY - 1)
            RookieGuideShowMaskMode4(xOffset, yOffset, 105, 110)
            RookieGuideShowFingerTip(xOffset + 53, yOffset)
            guideMessage = GetMultiLang("ml_Guide&&9_SwallowHeroWindow_ChooseCard")
            RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
            RookieGuideUpLoadTopPanelContent()
        elseif GuideSecondDetailStep == 2 then
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(HighSwallowButton)
            RookieGuideShowMaskMode4(tx, ty, tw, th, false)
            RookieGuideShowFingerTip(tcx, ty)
        elseif GuideSecondDetailStep == 3 then
            guideMessage = GetMultiLang("ml_Guide&&9_Dock_HerosButton")
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( guideMessage )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_GUIDE_DOCK_HEROSBTN, bis, "Dock" )
        end
    end
end

function RequestBackEndToRecordGuideStep(DataTable)
    if GuideStep == GUIDE_SWALLOW_CARD or GuideStep == GUIDE_SWALLOW_CARD_SECOND then
        ClearRookieGuideMask()
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        DataTable[3] = {obj, GuideStepName[GuideStep]}
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end



--
--
--
function CreateTimerEvent()
    ButtonScoreTimer = RegistTimerEvent( 0.5, TimerFunctionCallBack , nil)
    EnableTimer(ButtonScoreTimer)
end

function StopButtonTimer()
    DisableTimer(ButtonScoreTimer)
end

local index = 1
function TimerFunctionCallBack( ft )
    for i=1,3 do
        UpImageTab[i]:setHide(true)
        DownImageTab[i]:setHide(true)
    end
    UpImageTab[index]:setHide(false)
    DownImageTab[index]:setHide(false)
    index = index + 1
    if index > 3 then
        index = 1
    end
end

function DealButtonOnInit()
    if HeroIndex <= 1 then
        MainWindow_RightPart_leftButtonView:setHide(true)
        MainWindow_RightPart_rightButtonView:setHide(false)
    end
    if HeroIndex >= #AHeroUpdateTable then
        MainWindow_RightPart_leftButtonView:setHide(false)
        MainWindow_RightPart_rightButtonView:setHide(true)
    end
end

function GotHeroIndex( heroId )
    XCLOG("HeroID:"..HeroID)
    for key,value in pairs(AHeroUpdateTable) do
        XCLOG("value-------1"..tostring(json4lua_encode(value)))
        if tostring(value.id) == HeroID then
            XCLOG("查找到HeroIndex")
            HeroIndex = key
            return
        else
            HeroIndex = key + 1
        end
    end
    XCLOG("HeroIndex:"..HeroIndex)
end

function RightMove( self )
    XCLOG("向右")
    HeroIndex = HeroIndex - 1
    if HeroIndex < 1 then
        HeroIndex = 1
    end
    HeroID = tostring(AHeroUpdateTable[HeroIndex].id)

    XCLOG("HeroID----1:"..HeroID)
    XCLOG("HeroIndex----1:"..HeroIndex)
    MainWindow_RightPart_leftButtonView:setHide(false)
    MainWindow_RightPart_rightButtonView:setHide(false)
    if HeroIndex == 1 then
        MainWindow_RightPart_leftButtonView:setHide(true)
        MainWindow_RightPart_rightButtonView:setHide(false)
    end
    FlushHeroData()
end

function LeftMove( self )
    XCLOG("向左")
    HeroIndex = HeroIndex + 1
    local len = #AHeroUpdateTable
    if HeroIndex > len then
        HeroIndex = len
    end
    HeroID = tostring(AHeroUpdateTable[HeroIndex].id)

    XCLOG("HeroID----2:"..HeroID)
    XCLOG("HeroIndex----2:"..HeroIndex)
    MainWindow_RightPart_leftButtonView:setHide(false)
    MainWindow_RightPart_rightButtonView:setHide(false)
    if HeroIndex >= len then
        MainWindow_RightPart_leftButtonView:setHide(false)
        MainWindow_RightPart_rightButtonView:setHide(true)
    end
    FlushHeroData()
end

function UpButtonPressed( self )
    RightMove()
end

function DownButtonPressed( self )
   LeftMove() 
end


function SetUpdateHeroTable()
    AHeroUpdateTable = {}
    for key,value in pairs(AllUpDateHeroTable) do
        XCLOG("value-------2:"..json4lua_encode(value))
        local json = DataCenterGetUserArchiveObjectString("card_base&&"..value.cardId.."&&compseXp")
        local xp = json4lua_decode(json)
        if value.teamID == 3 and xp ~= 0 then
            XCLOG("删除卡牌")
        else
            local aTab = {}
            aTab.id = value.id
            aTab.cardId = value.cardId
            table.insert(AHeroUpdateTable,aTab)
        end
    end
    XCLOG("AHeroUpdateTable:::"..json4lua_encode(AHeroUpdateTable))
end

function FlushHeroData()
    InitData()
    ConfigSwallowHeroInfo()
    ConfigAllHerosData()
    ConfigSwallowHeroView()
    configHeroList()
    RefreshSwallowHeroInfo()
    ConfigGrowValue()
    RefreshProgress()
    RefreshButtons()
    MainWindow_ResultView:setHide(true)

    --由于向前后滑动后，升级武侠发生变化，所以升级结果页的武侠数据也要设置成新的。
    OldSwallowHeroInfo = SwallowHero
end



