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
 WindowMode              = nil

STARSTYLE               = 0
LEVELSTYLE              = 1
TYPESTYLE               = 2
XINFASTYLE              = 3

LastWindowName          = nil


LeftPartView            = nil 
RightPartView           = nil 
BottomPartView          = nil
LeftPartPositionX       = 0
RightPartPositionX      = 0
BottomPartPositionY     = 0
BottomPartHideY         = 0

AllHerosData            = {}
ShouldHideHeros         = {}
ChoosedHeros            = {}

FONT_TYPE               = "Default-20"
FONT_SIZE               = 20

GroupInitialized        = false
RecordFlagName          = nil
NeedClearHeroIDs        = true
NeedShowExtend          = false

AllHerosViewTable       = {}
RecordAllHerosData      = {}
LastWindowNameFlag      = nil
CardLimitLevel          = nil
CheckStar               = true
CheckName               = true
SwallowXpMod            = nil
RewardFlag              = 0

TrumpId                 = nil
TrumpBaseId             = nil
CleverAnimalId          = nil
CleverAnimalBaseId      = nil
CurRefiningData         = nil
CurRefiningCard         = nil

RedPointViewTable       = {}
OpenSpecialWindow       = nil

SendBagRedPointFlag     = false 
EditTeamLeader          = false
NoNeedUnload            = false
HasConfiged             = false
CardImageTable          = {}
WeakGuideFlag           = 0
NeedWeakGuide           = false
CurChannel              = nil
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

local heroArray                     = {}

local fortressHeroBattleCount = {}
local fortressDailyHeroBattleCountLimit = 0
local fortressHeroesInPosition = {}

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
SendHeroTabel = {}
function onShow()
    MainWindow:setEnable(false)
    ConfigWindowStatus()
    InitData()
    InitImgResource()
    if WindowMode == "ActivitysWindow" then
        local infostr = DataCenterGetCustomData("Activity_Send_Heros")
        XCLOG("OK SHOW DataCenterGetCustomData(Activity_Send_Heros)" .. tostring(infostr))
        SendHeroTabel = json4lua_decode(infostr)
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    ConfigCardLimitLevel()
    GetGuideStep()
	InitWindowByMode()
    AddHeroToList()
    AnimationOnShow()
    
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function InitImgResource()
    thisGroup:RetainDynamicImage("png/ui/frames/green_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/red_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/green_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/red_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_frame.png")
    thisGroup:RetainDynamicImage("png/ui/icons/small_star_1.png")
    thisGroup:RetainDynamicImage("png/ui/icons/big_star_off.png")
    for i,currentType in ipairs(CARD_ELEMENT_DICT) do
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. currentType .. ".png")
    end
end

function ConfigWindowStatus()
    if HasConfiged == false then
        SmallSellButton:setText( GetMultiLang("ml_GeneralLang&&sell") )
        BigSellButton:setText( GetMultiLang("ml_GeneralLang&&sell") )
        PieceButton:setText( GetMultiLang("ml_GeneralLang&&hero_piece") )
        RefiningBtn:setText( GetMultiLang("ml_GeneralLang&&hero_piece") )
        HasConfiged = true
    end
end

function InitData()
    ChoosedHeros = {}
    ChoosedHeroIDs = {}
    local allHerosJson = ""
    XCLOG("InitData  1" )
    allHerosJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    if allHerosJson ~= nil then
        AllHerosData = json4lua_decode(allHerosJson)
    end
    XCLOG("InitData  2" )
    AllHerosTable = {}
    local index = 1
    XCLOG("InitData  3" )
    XCLOG("CurRefiningCard : " .. tostring(json4lua_encode(CurRefiningCard)))
    local canAddFlag = true
    if AllHerosData ~= nil then
        XCLOG("InitData  4" )
        for key in pairs(AllHerosData) do
            canAddFlag = true
            XCLOG("InitData  4.1  key: ".. tostring(key) )
            if (WindowMode == "PieceShopWindow") then
                if IsPieceShop2 == false then
                    XCLOG("InitData  4.2  data: " .. tostring(json4lua_encode(AllHerosData[key])))
                    local soulNum = GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId) , "soulNum" )
                    --武魂
                    if (soulNum == 0) then
                        canAddFlag = false
                        XCLOG("武魂")
                    end
                    --经验
                    if AllHerosData[key].xp ~= 0 then
                        canAddFlag = false
                        XCLOG("经验")
                    end
                    --培养
                    if AllHerosData[key].extraAttr ~= nil then
                        for key , value in pairs(AllHerosData[key].extraAttr) do 
                            if value ~= 0 then 
                                canAddFlag = false
                                XCLOG("培养")
                            end
                        end
                    end                
                    --突破
                    if AllHerosData[key].advLevel ~= nil then
                        if AllHerosData[key].advLevel > 0 then
                            canAddFlag = false
                            XCLOG("突破")
                        end
                    end
                    --升级技能
                    local skillLevel = GetDataCenterInfoTool("skill_base", AllHerosData[key].bigSkillId .. "&&level")
                    XCLOG("...skillLevel:"..tostring(skillLevel))
                    if skillLevel ~= 1 then
                        canAddFlag = false
                        XCLOG("技能升级")
                    end

                    if CurRefiningCard ~= nil and CurRefiningCard[tostring(key)] ~= nil then
                        canAddFlag = false
                    end
                    XCLOG("...AllHerosData[key] :::: " .. tostring(json4lua_encode(AllHerosData[key])))
                else
                    canAddFlag = false
                    XCLOG("InitData  4.2  data: " .. tostring(json4lua_encode(AllHerosData[key])))
                    local soulNum = GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId) , "soulNum" )
                    
                    --经验
                    if AllHerosData[key].xp ~= 0 then
                        canAddFlag = true
                        XCLOG("经验")
                    end
                    --培养
                    if AllHerosData[key].extraAttr ~= nil then
                        for key , value in pairs(AllHerosData[key].extraAttr) do 
                            if value ~= 0 then 
                                canAddFlag = true
                                XCLOG("培养")
                            end
                        end
                    end                
                    --突破
                    if AllHerosData[key].advLevel ~= nil then
                        if AllHerosData[key].advLevel > 0 then
                            canAddFlag = true
                            XCLOG("突破")
                        end
                    end
                    --升级技能
                    local skillLevel = GetDataCenterInfoTool("skill_base", AllHerosData[key].bigSkillId .. "&&level")
                    XCLOG("...skillLevel:"..tostring(skillLevel))
                    if skillLevel ~= 1 then
                        canAddFlag = true
                        XCLOG("技能升级")
                    end

                    if CurRefiningCard ~= nil and CurRefiningCard[tostring(key)] ~= nil then
                        canAddFlag = true
                    end
                    --武魂
                    if (soulNum == 0) then
                        canAddFlag = false
                        XCLOG("武魂")
                    end
                    XCLOG("...AllHerosData[key] :::: " .. tostring(json4lua_encode(AllHerosData[key])))

                end
            elseif (WindowMode == "TrumpWindow") then
                canAddFlag = CheckHasEquip2Hole(key)
            elseif (WindowMode == "CleverAnimalWindow") then
                canAddFlag = CheckHasCleverAnimalHole(key)
            elseif (WindowMode == "HeroAwakenWindow") then
                if GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId) , "starLevel") <= HeroAwakeStarLevel then
                    canAddFlag = false
                end
            elseif WindowMode == "HeroPracticeInternalWindow" then
                XCLOG("HeroPracticeInternalWindow WindowMode")
                -- PracticeInternalStarLevel = 1
                if GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId) , "starLevel") < PracticeInternalStarLevel then
                    canAddFlag = false
                end
            end
            if (canAddFlag) then
                XCLOG("InitData  4.3  data: " .. key )
                if key ~= "111" then
                    AllHerosData[key].teamID = 3
                    local sortId = GetCardBaseInfoByCardId( tostring(AllHerosData[key].cardId) , "sortId" )
                    table.insert(AllHerosTable,AllHerosData[key])
                    AllHerosTable[index].sortId = sortId
                    AllHerosTable[index].xp = AllHerosData[key].xp
                    index = index + 1
                end
            end
        end
    end
    XCLOG("InitData 4.5")
    ConfigPartyHero()
    XCLOG("InitData  5" )
    table.sort(AllHerosTable,SortHerosByTeam)
    
    SwallowXpMod = GetGlobalSettingsByKey("swallowXpMod").value
    XCLOG("InitData is complete")
end

function ConfigCardLimitLevel()
    local playerInfoJson     = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo               = json4lua_decode(playerInfoJson)
    
    local cardLimitLevelJson = DataCenterGetUserArchiveObjectString("user_level&&" .. PlayerInfo.level .. "&&cardLevelLimit")
    if cardLimitLevelJson ~= nil then
        CardLimitLevel       = json4lua_decode(cardLimitLevelJson)
    else
        CardLimitLevel       = 80
    end
end

function onHide()
    ClearRookieGuideMask()
    if NeedClearHeroIDs then
        ShouldHideHeros     = nil
        ShouldHideHeros     = {}
        RecordFlagName      = nil
    end
    ChoosedHeroIDs          = nil
    ChoosedHeroIDs          = {}
    NeedClearHeroIDs        = true
    NeedShowExtend          = false
    CheckStar               = true
    CheckName               = true
    OpenSpecialWindow       = nil
    EditTeamLeader          = false     
    NoNeedUnload            = false     
    NeedWeakGuide           = false
    NoRefiningView:setHide(true)
    thisGroup:ReleaseAllDynamicImage()
    if (SendBagRedPointFlag == true) then
        sendEvent(EVENT_INIT_COMP_PIECE_NEW_POINT, nil, "BagWindow", true)
        SendBagRedPointFlag = false
    end
end

function onLoad()
    thisGroup:addListener("NetWork")
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
   -- TimerInitialization()
    CurChannel      = getConfig("channel")
    LeftPartView    = MainWindow_TopLeftPanel
    RightPartView   = MainWindow_TopRightPanel
    BottomPartView  = MainWindow_BottomSellPanel
    NoRefiningView  = MainWindow_TopRightPanel_NoRefiningView
    PieceButton     = MainWindow_TopRightPanel_PieceButton
    NoRefiningHint  = MainWindow_TopRightPanel_NoRefiningView_NoRefiningHint
    BigSellButton   = MainWindow_BottomSellPanel_BigSellButton
    SmallSellButton = MainWindow_TopRightPanel_SmallSellButton
    PieceButton     = MainWindow_TopRightPanel_PieceButton
    RefiningBtn     = MainWindow_TopRightPanel_RefiningBtn
    CheckNameButton = MainWindow_TopRightPanel_CheckNameButton
    HeroAwakeStarLevel = GetGlobalSettingsValueByKey("CardAwakenRequireCardStarLevel")
    PracticeInternalStarLevel = GetGlobalSettingsValueByKey("cardKungfuRequireStarLevel")
    AnimateOnShowInitialization() 
    
    ParticleFXView  = MainWindow_TopLeftPanel_ParticleFX:addControl("ParticleView")
    ParticleFXView:setTag("pv")
    ParticleFXView:setPosition(0, 0)
    ParticleFXView:setHide(true)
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

function GetCardStarLevelBaseByLevel( level )
    local cardStarLevelBaseJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. level .. "&&maxLevel")
    local cardStarLevelBase = json4lua_decode(cardStarLevelBaseJson)
    return tonumber(cardStarLevelBase)
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function InitWindowByMode(  )
--根据传入的MODE不同，显示不同的页面样式，英雄ITEM下方的信息、面板Title信息、返回按钮都会根据Mode不同变化
    local playerInfoJson    = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo              = json4lua_decode(playerInfoJson)
    if WindowMode == nil then
        WindowMode          = "AllHerosWindow"
    end
	local TitleLabel        = MainWindow_TopLeftPanel_Title
	XCLOG("WINDOWMODE_222:   " .. WindowMode)
    local cardCount         = #AllHerosTable
	if WindowMode == "AllHerosWindow" then
        local catdCapacity  = GetCardCapacity()
		TitleLabel:setText( GetMultiLang("ml_HeroManagerWindow&&allHerosBtn") )
		LastWindowName      = "HeroManagerWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
		MainWindow_TopLeftPanel_HeroCount:setHide(false)
        MainWindow_TopRightPanel_SmallSellButton:setHide(false)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
		BottomPanelOnHide()
        MainWindow_TopLeftPanel_HeroCount:setText( cardCount .. "/" .. catdCapacity)

        if AllHerosTable[cardCount].id == "Extend" then
            table.remove(AllHerosTable,cardCount)
            cardCount = cardCount - 1
            MainWindow_TopLeftPanel_HeroCount:setText( cardCount .. "/" .. catdCapacity)
        end
        if PlayerInfo.cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel").value then
            local obj = {}
            obj.id = "Extend"
            table.insert(AllHerosTable, obj)
        else
            MainWindow_TopRightPanel_HeroList:deleteSubView( "Extend" )
            AllHerosViewTable[ "Extend" ] = nil
        end
        if cardCount >= catdCapacity then
            MainWindow_TopLeftPanel_HeroCount:setColor(FONT_COLOR_RED)
        else
            MainWindow_TopLeftPanel_HeroCount:setColor(FONT_COLOR_WHITE)
        end
    elseif WindowMode == "Fortress" then
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)

	elseif WindowMode == "SellMode" then
		TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&sell_hero") )
		LastWindowName = "AllHerosWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
		MainWindow_TopLeftPanel_HeroCount:setHide(true)		
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        if AllHerosTable[cardCount].id == "Extend" then
            table.remove(AllHerosTable,cardCount)
            MainWindow_TopRightPanel_HeroList:deleteSubView( "Extend" )
            AllHerosViewTable[ "Extend" ] = nil
        end
        MainWindow_BottomSellPanel_CoinNumber:setText(0)
        BottomPanelOnShow()
        RefreshSellInfo()
	elseif WindowMode == "SwallowHeroWindow" then
		TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_swallow_hero") )
		LastWindowName = "HeroManagerWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(false)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
		BottomPanelOnHide()
        RefreshCheckInfoButton()
    elseif (WindowMode == "HeroAwakenWindow") then
		TitleLabel:setText( GetMultiLang("ml_HeroAwakeWindow&&HeroAwake") )
        LastWindowName = "HeroAwakenWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(false)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()
        RefreshCheckInfoButton()
        NoRefiningHint:setText( GetMultiLang("ml_HeroAwakeWindow&&firstUpCardSatrLevel") )
	elseif WindowMode == "XinFaMode" then
		TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_hero") )
		LastWindowName = "HeroManagerWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
		BottomPanelOnHide()
		
	elseif WindowMode == "UpgradeHeroWindow" then
		TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_upgrade_hero") )
		LastWindowName = "HeroManagerWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
		BottomPanelOnHide()
        
    elseif WindowMode == "EditTeamWindow" then
		TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_hero") )
		LastWindowName = "EditTeamWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(false)
        PieceButton:setHide(true)
		BottomPanelOnHide()
        if NoNeedUnload == false then
            local obj = {}
            obj.id = "OffTeam"
            table.insert(AllHerosTable, 1, obj)
        end
        RefreshCheckNameButton()
    elseif WindowMode == "ChangeHeroTypeWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_reset_hero") )
		LastWindowName = "ChangeHeroTypeWindow"
		MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
		BottomPanelOnHide()

    elseif WindowMode == "PieceShopWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_hero") )
        LastWindowName = "PieceShopWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(false)
        if IsPieceShop2 == true then
            PieceButton:setHide(true)
        end
        BottomPanelOnHide()
        NoRefiningHint:setText( GetMultiLang("ml_AllHerosWindow&&card_piece_require") )

    elseif WindowMode == "HeroTrainingWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_training_hero"))
        LastWindowName = "HeroTrainingWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()

    elseif WindowMode == "HeroBreakthroughWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_breakthrough_hero"))
        LastWindowName = "HeroTrainingWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()

    elseif WindowMode == "TrumpWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_hero") )
        LastWindowName = "HeroFullInfoWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()
        XCLOG("NoNeedUnload 1______ : " .. tostring(NoNeedUnload))
        if NoNeedUnload == false then
            XCLOG("NoNeedUnload 2______ : " .. tostring(NoNeedUnload))
            local obj = {}
            obj.id = "Unload"
            table.insert(AllHerosTable, 1, obj)
        end
    elseif WindowMode == "CleverAnimalWindow" then
        TitleLabel:setText( GetMultiLang("ml_AllHerosWindow&&choose_hero") )
        LastWindowName = "HeroFullInfoWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()
        XCLOG("NoNeedUnload 1______ : " .. tostring(NoNeedUnload))
        if NoNeedUnload == false then
            XCLOG("NoNeedUnload 2______ : " .. tostring(NoNeedUnload))
            local obj = {}
            obj.id = "Unload2"
            table.insert(AllHerosTable, 1, obj)
        end
    elseif WindowMode == "ActivitysWindow" then
        TitleLabel:setText( GetMultiLang("ml_ActivitysWindow&&HeroSend"))
        LastWindowName = "ActivitysWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()
    elseif WindowMode == "HeroPracticeInternalWindow" then 
        --内功修炼
        TitleLabel:setText( GetMultiLang("ml_PracticeInternalWindow&&SelectHero") )
        LastWindowName = "HeroManagerWindow"
        MainWindow_TopRightPanel_RefiningBtn:setHide(true)
        MainWindow_TopLeftPanel_HeroCount:setHide(true)
        MainWindow_TopRightPanel_SmallSellButton:setHide(true)
        MainWindow_TopRightPanel_CheckButton:setHide(true)
        CheckNameButton:setHide(true)
        PieceButton:setHide(true)
        BottomPanelOnHide()
        NoRefiningHint:setText(GetMultiLang("ml_PracticeInternalWindow&&notHaveHero") )
	end
end

function GetCardCapacity()
    local capacityCount = GetGlobalSettingsByKey("cardBoxCapacity").value + PlayerInfo.cardBoxLevel * GetGlobalSettingsByKey("cardBoxAddNumPreLevel").value
    return capacityCount
end

function AddHeroToList()
	HeroItemWidth    = 105
	HeroItemHeight   = 105
	GapX             = 10
	GapY             = 10
	RowHeight        = 105
	RowWidth         = 565
	
	NextItemX        = 0	
	HeroListRowY     = 0
	HeroItemOffsetX  = 37.5
	HeroItemOffsetY  = 0

    if WindowMode == "EditTeamWindow" and (IsYNPlatformChannel() == true) then
        GapY         = 65
    end
    
    local hasHeroCard = false
    local hasAddHero = false
    for key in pairs(RecordAllHerosData) do
        hasHeroCard = false
        for i, currentData in ipairs(AllHerosTable) do
            if key == tostring(currentData.id) then
                hasHeroCard = true
                break
            end
        end
        if hasHeroCard == false then
            MainWindow_TopRightPanel_HeroList:deleteSubView( key )
            AllHerosViewTable[ key ] = nil
        end
    end
    RecordAllHerosData = {}
    local index = 1
    for i, currentData in ipairs(AllHerosTable) do
        local isParty = false
        for i, instanceID in ipairs(ShouldHideHeros) do
            if instanceID == tonumber(currentData.id) then
                isParty = true
                MainWindow_TopRightPanel_HeroList:deleteSubView( tostring(instanceID) )
                AllHerosViewTable[ tostring(instanceID) ] = nil
                break
            end
        end
        if WindowMode == "SellMode" or WindowMode == "PieceShopWindow" then
            if currentData.teamID == 1 or currentData.teamID == 2 then
                isParty = true
                MainWindow_TopRightPanel_HeroList:deleteSubView( tostring(currentData.id) )
                AllHerosViewTable[ tostring(currentData.id) ] = nil
            end
        end
        if WindowMode == "TrumpWindow" then
            if currentData.teamID ~= 1 and currentData.id ~= "Unload" then
                isParty = true
                MainWindow_TopRightPanel_HeroList:deleteSubView( tostring(currentData.id) )
                AllHerosViewTable[ tostring(currentData.id) ] = nil
            end
        end
        if WindowMode == "CleverAnimalWindow" then
            if currentData.teamID ~= 1 and currentData.id ~= "Unload2" then
                isParty = true
                MainWindow_TopRightPanel_HeroList:deleteSubView( tostring(currentData.id) )
                AllHerosViewTable[ tostring(currentData.id) ] = nil
            end
        end
        
        if WindowMode == "ActivitysWindow" then 
            if SendHeroTabel.my[tostring(currentData.id)] == nil then 
                isParty = true
                MainWindow_TopRightPanel_HeroList:deleteSubView( tostring(currentData.id) )
                AllHerosViewTable[ tostring(currentData.id) ] = nil
            end
        end

        if not isParty then
            RecordAllHerosData[ tostring(currentData.id) ] = currentData.id
            AddOneHero(currentData)
            hasAddHero = true
            if index%5 == 0 then
                index = 1
                HeroItemOffsetX = 37.5
                HeroListRowY = HeroListRowY + HeroItemHeight + GapY
            else
                index = index + 1
                HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
            end
        end
    end
    XCLOG("AddHeroToList IS COMPLETE")
    if LastWindowNameFlag ~= "HeroFullInfoWindow" then
        MainWindow_TopRightPanel_HeroList:scrollToTop()
    end

    if (WindowMode == "PieceShopWindow") then
        XCLOG("PieceShopWindow   index : " .. index)
        if (hasAddHero == true) then
            NoRefiningView:setHide(true)
        else
            NoRefiningView:setHide(false)
        end
    end
    if (WindowMode == "HeroAwakenWindow") then
        XCLOG("PieceShopWindow   index : " .. index)
        if (hasAddHero == true) then
            NoRefiningView:setHide(true)
        else
            NoRefiningView:setHide(false)
        end
    end
    if WindowMode == "SellMode" then
        MainWindow_TopRightPanel_HeroList:setSize(640,480)
    else
        MainWindow_TopRightPanel_HeroList:setSize(640,540)
    end

    if WindowMode == "HeroPracticeInternalWindow" then
        XCLOG("HeroPracticeInternalWindow: "..tostring(#AllHerosTable))
        if #AllHerosTable == 0 then
            NoRefiningView:setHide(false)
        else
            NoRefiningView:setHide(true)
        end 
    end
end


function AddOneHero(CardInfo)
    XCLOG("ok in AddOneHero ... CardInfo:" .. tostring(json4lua_encode(CardInfo)))
    local currentCardJson       = nil
    local currentCard           = nil
    local currentCardBase       = nil

    local recordBaseView        = AllHerosViewTable[ tostring(CardInfo.id) ]
    if recordBaseView ~= nil then
        local recordLevelDes    = recordBaseView:findView("levelDes")
        if recordLevelDes ~= nil then
            recordLevelDes:setHide(true)
        end
        local recordHeroLevel   = recordBaseView:findView("herolevel")
        if recordHeroLevel ~= nil then
            recordHeroLevel:setHide(true)
        end
        local recordHeroName    = recordBaseView:findView("heroName")
        if recordHeroName ~= nil then
            if WindowMode == "EditTeamWindow" then
                recordHeroName:setHide(false)
            else
                recordHeroName:setHide(true)
            end
        end
        local recordBottomView  = recordBaseView:findView("bottomview")
        if recordBottomView ~= nil then
            if WindowMode == "EditTeamWindow" then
                recordBottomView:setHide(true)
            else
                recordBottomView:setHide(false)
            end
        end
        recordBaseView:setPosition(HeroItemOffsetX, HeroListRowY)
        recordBaseView:disableBrightnessDecay()
        if CardInfo.id ~= "Extend" and CardInfo.id ~= "OffTeam" and CardInfo.id ~= "Unload" and CardInfo.id ~= "Unload2" then
            local HeroImageUrl  = "" 
            local resID         = ""
            HeroImageUrl        = CardImageTable[tostring(CardInfo.cardId)]
            if HeroImageUrl == "" or HeroImageUrl == nil then
                resID           = GetCardBaseInfoByCardId( tostring(CardInfo.cardId), "resID" )
                HeroImageUrl    = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
            end
            thisGroup:RetainDynamicImage(HeroImageUrl)

            local recordSelectPartyIcon     = recordBaseView:findView("selectPartyIcon")
            local recordNoneSelectPartyIcon = recordBaseView:findView("noneSelectIcon")
            if RedPointViewTable[tostring(CardInfo.id)] ~= nil then
                ChangeRedPointNumByViewId(RedPointViewTable[tostring(CardInfo.id)], 0)
            end
            recordSelectPartyIcon:setHide(true)
            recordNoneSelectPartyIcon:setHide(true)
            if CardInfo.teamID == 1 then
                recordSelectPartyIcon:setHide(false)
            elseif CardInfo.teamID == 2 then
                recordNoneSelectPartyIcon:setHide(false)
            end

            recordBaseView:setEnable(true)
            if WindowMode == "UpgradeHeroWindow" or WindowMode == "SwallowHeroWindow" then
                currentCardJson = DataCenterGetCardUIAttrib(CardInfo.id)
                currentCard = json4lua_decode(currentCardJson)
                local advId = GetCardBaseInfoByCardId( tostring(CardInfo.cardId), "advId" )
                local CurStarLevel = GetCardBaseInfoByCardId(tostring(currentCard.BASE_ID), "starLevel")
                local CurOpenStarLevel = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
                if CurOpenStarLevel == nil then
                    CurOpenStarLevel = 5
                else
                    CurOpenStarLevel = CurOpenStarLevel.value
                end
                XCLOG("OK SHOW currentStarlevel" ..advId .. "  " .. CurOpenStarLevel )
                if WindowMode == "UpgradeHeroWindow" and (tonumber(advId) <= 0 or CurStarLevel >= CurOpenStarLevel )then
                    recordBaseView:enableBrightnessDecay(0.3)
                elseif WindowMode == "SwallowHeroWindow" then
                    if currentCard.LEVEL >= CardLimitLevel then
                        recordLevelDes:setHide(false)
                        recordLevelDes:setText( GetMultiLang("ml_AllHerosWindow&&reach_max") )
                        recordLevelDes:setColor(FONT_COLOR_RED)
                        recordHeroLevel:setText( GetMultiLang("ml_GeneralLang&&level") .. currentCard.LEVEL)
                        recordHeroLevel:setColor(FONT_COLOR_RED)
                    else
                        recordHeroLevel:setText( GetMultiLang("ml_GeneralLang&&level") .. currentCard.LEVEL)
                        recordHeroLevel:setColor(FONT_COLOR_WHITE)
                    end
                end
            end
        end


        local heroBackground = recordBaseView:findView("bg")
        local heroIcon = recordBaseView:findView("image")
        local heroFrame = recordBaseView:findView("frame")
        local heroElement = recordBaseView:findView("icon")
        if heroBackground ~= nil then
            heroBackground:setGrey(false)
        end
        if heroIcon ~= nil then
            heroIcon:setGrey(false)
        end
        if heroFrame ~= nil then
            heroFrame:setGrey(false)
        end
        if heroElement ~= nil then
            heroElement:setGrey(false)
        end
        XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   1")
        if WindowMode == "Fortress" then
            XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   2")
            local cell = fortressHeroBattleCount[tostring(CardInfo.id)]
            if (cell ~= nil and cell[1] >= (fortressDailyHeroBattleCountLimit + cell[2])) or ItemInFortressHeroesInPositionArray((CardInfo.id)) then
                XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   3")
                if heroBackground ~= nil then
                    XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   4")
                    heroBackground:setGrey(true)
                end
                if heroIcon ~= nil then
                    XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   5")
                    heroIcon:setGrey(true)
                end
                if heroFrame ~= nil then
                    XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   6")
                    heroFrame:setGrey(true)
                end
                if heroElement ~= nil then
                    XCLOG("ok in AllHerosWindow AddOneHero... ABCDE   7")
                    heroElement:setGrey(true)
                end
            end		
        end
        return
    end

    XCLOG("CardInfo.id :  " .. tostring(CardInfo.id))

    --创建view
    local cardMaxLevel      = nil
    local baseview          = AddView( MainWindow_TopRightPanel_HeroList, CardInfo.id, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight+10, false, false )
    AllHerosViewTable[ tostring(CardInfo.id) ] = baseview
    if CardInfo.id == "Extend" then
        AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, "png/ui/frames/hero_frame_empty.png")
        local extendButton  = AddButtonView( baseview, "extendBtn", 0, 0, HeroItemWidth, HeroItemHeight, "OnExtendClicked", "", 10, ffffff, false)
        extendButton:setDefaultClick(false)
        return
    elseif CardInfo.id == "OffTeam" then
        AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, "png/ui/frames/off_team_frame.png")
        local offTeamButton = AddButtonView( baseview, "offTeamBtn", 0, 0, HeroItemWidth, HeroItemHeight, "OnOffTeamClicked", "", 10, ffffff, false)
        offTeamButton:setDefaultClick(false)
        return
    elseif CardInfo.id == "Unload" then
        XCLOG(" CardInfo.id == Unload ")
        AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, "png/ui/frames/unload_frame.png")
        local unloadButton  = AddButtonView( baseview, "unloadBtn", 0, 0, HeroItemWidth, HeroItemHeight, "OnUnloadTrump", "", 10, ffffff, false)
        unloadButton:setDefaultClick(false)
        return
    elseif CardInfo.id == "Unload2" then
        XCLOG(" CardInfo.id == Unload ")
        AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, "png/ui/frames/unload_frame.png")
        local unloadButton  = AddButtonView( baseview, "unloadBtn", 0, 0, HeroItemWidth, HeroItemHeight, "OnUnloadCleverAnimal", "", 10, ffffff, false)
        unloadButton:setDefaultClick(false)
        return
    end

    currentCardJson         = DataCenterGetCardUIAttrib(CardInfo.id)
    currentCard             = json4lua_decode(currentCardJson)
    currentCardBase         = GetCardBaseInfoByCardId( tostring(CardInfo.cardId) )
    cardMaxLevel            = GetCardStarLevelBaseByLevel( tostring(currentCardBase.starLevel))
    -- cardMaxLevel = 6
    local HeroImageUrl      = nil
    local ElementIconUrl    = nil
    local HeroBgUrl         = nil
    local HeroFrameUrl      = nil
    local StarCount         = 1
    local elementType       = "fire"

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType         = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        HeroImageUrl        = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
        StarCount           = currentCardBase.starLevel
        CardImageTable[tostring(CardInfo.cardId)] = HeroImageUrl
    end
    ElementIconUrl          = "png/ui/icons/element_" .. elementType .. ".png"
    local maxStarLevel      = currentCardBase.maxStarLevel
    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(currentCardBase.talent)
    XCLOG("AddOneHero HeroBgUrl ..... " .. HeroBgUrl)
    XCLOG("AddOneHero HeroFrameUrl ..... " .. HeroFrameUrl)
    local HeroBg            = AddImageView(baseview, "bg", 2, 2, 100, 100, false, false, false, HeroBgUrl,true)
    local HeroImage = nil
    if HeroImageUrl ~= nil then
        HeroImage     = AddImageView(baseview, "image", 4, 4, HeroItemWidth - 8, HeroItemHeight -8, false, false, false, HeroImageUrl,true)
    end
	local HeroFrame         = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, HeroFrameUrl,true)
	local HeroElementIcon   = AddImageView(baseview, "icon",2, 2,  22, 22, false, false, false, ElementIconUrl,true)
    local HeroKungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(baseview, "kungfu", 26, 1, 24, 24)
    local kungfuAwake = 1
    if CardInfo.kungfu ~= nil then
        kungfuAwake = CardInfo.kungfu.awake
    end
    SetHeroPracticeInternalBadgeImages(HeroKungfuInteralIcon, kungfuAwake)
	local HeroBottomView    = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
    local SelectPartyIcon   = AddImageView(baseview, "selectPartyIcon",58, 0,  41, 43, true, false, false, "png/ui/icons/team_flag.png")
    local NoneSelectPartyIcon = AddImageView(baseview, "noneSelectIcon",58, 0,  41, 43, true, false, false, "png/ui/icons/partner_flag.png")
    if CardInfo.teamID == 1 then
        SelectPartyIcon:setHide(false)
    elseif CardInfo.teamID == 2 then
        NoneSelectPartyIcon:setHide(false)
    end
    local levelDes          = AddLabelView( baseview, "levelDes", 0, 67, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, true, "" )
    local levelInfo         = nil
    local levelFontColor    = FONT_COLOR_WHITE
    XCLOG("WHAT FUCK 1")    

    if currentCard.LEVEL >= cardMaxLevel then
        levelInfo           = "Lv.MAX"
        levelFontColor      = FONT_COLOR_GREEN
        --levelInfo = "等级" .. cardMaxLevel
    else
        if currentCard.LEVEL >= CardLimitLevel then
            levelFontColor  = FONT_COLOR_RED
        end
        levelInfo           = GetMultiLang("ml_GeneralLang&&level") .. currentCard.LEVEL
    end
    local levelLabel        = AddLabelView( baseview, "herolevel", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, levelInfo )
    local nameLabel         = nil --AddLabelView( baseview, "heroName", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    if (IsYNPlatformChannel() == true) then
        nameLabel           = AddRichTextView( baseview, "heroName", 0, 100, HeroItemWidth - 10, 75, false,FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    else
        nameLabel           = AddLabelView( baseview, "heroName", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    end
    
	if WindowMode == "AllHerosWindow" or WindowMode == "ActivitysWindow" or  WindowMode == "UpgradeHeroWindow" or WindowMode == "EditTeamWindow" or WindowMode == "SellMode" or WindowMode == "SwallowHeroWindow" or WindowMode == "ChangeHeroTypeWindow" or WindowMode == "PieceShopWindow" or WindowMode == "TrumpWindow" or WindowMode == "HeroTrainingWindow" or WindowMode == "HeroBreakthroughWindow" or WindowMode == "CleverAnimalWindow" or WindowMode == "HeroAwakenWindow" or WindowMode == "HeroPracticeInternalWindow" then        
        local posX          = 0
        local starUrl       = ""
        local starView      = nil
        maxStarLevel = maxStarLevel
        StarCount = StarCount 
        if StarCount < 6 then
            if maxStarLevel > 5 then
                maxStarLevel = 5
            end
            for i=1, maxStarLevel do
                if i <= 5 then
                    if i <= StarCount then
                        starUrl     = "png/ui/icons/small_star_1.png"
                    else
                        starUrl     = "png/ui/icons/big_star_off.png"
                    end
                    AddImageView(HeroBottomView, i, posX, 0, 18, 18, false, false, false, starUrl, true)
                    posX            = posX + 18
                end
            end
        else
            StarCount = StarCount - 5
            for i=1,5 do
                if i <=  StarCount then
                    AddImageView(HeroBottomView, i, posX, -4, 22, 22, false, false, false,"png/ui/icons/big_star_on.png" )
                    posX = posX + 18
                else
                    AddImageView(HeroBottomView, "herostar", posX, 0, 18, 18, false, false, false,"png/ui/icons/small_star_1.png" )
                    posX = posX + 18
                end
            end
        end
        if currentCardBase.starLevel > 5 then
            posX = 18 * 5
        end
        HeroBottomView:setSize(posX,19)
        HeroBottomView:setX((HeroItemWidth - posX)/2)
    elseif WindowMode == "XinFaMode" then
        
    end

    if HeroBg ~= nil then
        HeroBg:setGrey(false)
    end
    if HeroImage ~= nil then
        HeroImage:setGrey(false)
    end
    if HeroFrame ~= nil then
        HeroFrame:setGrey(false)
    end
    if HeroElementIcon ~= nil then
        HeroElementIcon:setGrey(false)
    end
    XCLOG("ok in AllHerosWindow AddOneHero... ABCDE1")
    if WindowMode == "Fortress" then
        XCLOG("ok in AllHerosWindow AddOneHero... ABCDE2")
        local cell = fortressHeroBattleCount[tostring(CardInfo.id)]
        if (cell ~= nil and cell[1] >= (fortressDailyHeroBattleCountLimit + cell[2])) or ItemInFortressHeroesInPositionArray((CardInfo.id)) then
            XCLOG("ok in AllHerosWindow AddOneHero... ABCDE3")
            if HeroBg ~= nil then
                XCLOG("ok in AllHerosWindow AddOneHero... ABCDE4")
                HeroBg:setGrey(true)
            end
            if HeroImage ~= nil then
                XCLOG("ok in AllHerosWindow AddOneHero... ABCDE5")
                HeroImage:setGrey(true)
            end
            if HeroFrame ~= nil then
                XCLOG("ok in AllHerosWindow AddOneHero... ABCDE6")
                HeroFrame:setGrey(true)
            end
            if HeroElementIcon ~= nil then
                XCLOG("ok in AllHerosWindow AddOneHero... ABCDE7")
                HeroElementIcon:setGrey(true)
            end
        end		
    end

	local ClickButton      = AddButtonView( baseview, CardInfo.id, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    ClickButton:setOnHoldScript("onHeroItemHold")
    ClickButton:setButtonOnHoldTime(BUTTON_HOLD_DURATION)
    ClickButton:setDefaultClick(false)
    local CurOpenStarLevel = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
    if CurOpenStarLevel == nil then
        CurOpenStarLevel = 5
    else
        CurOpenStarLevel = CurOpenStarLevel.value
    end
    
    
    XCLOG("OK SHOW currentStarlevel" ..currentCardBase.advId .. "  " .. CurOpenStarLevel )
    if WindowMode == "EditTeamWindow" then
        HeroBottomView:setHide(true)
        nameLabel:setHide(false)
    elseif WindowMode == "UpgradeHeroWindow" and (currentCardBase.advId <= 0 or currentCardBase.starLevel >= CurOpenStarLevel)then
        baseview:enableBrightnessDecay(0.3)
    elseif WindowMode == "SwallowHeroWindow" then
        if currentCard.LEVEL >= CardLimitLevel then
            levelDes:setHide(false)
            levelDes:setText( GetMultiLang("ml_AllHerosWindow&&reach_max") )
            levelDes:setColor(FONT_COLOR_RED)
        end
    end		
end

function onHeroItemHold(self)
    if GuideStep < GUIDE_FINAL_STEP then
        return
    end
    local tag               = self:getTag()
    local currentCardJson   = nil
    local currentCard       = nil
    currentCardJson         = DataCenterGetCardUIAttrib(tag)
    currentCard             = json4lua_decode(currentCardJson)
    local operationType     = GetCardBaseInfoByCardId( tostring(currentCard.BASE_ID), "operationType" )
    local heroXP            = 0
    XCLOG("OK SHOW OnHeroItemClicked(self) " .. tostring(operationType))
    if operationType == 1 then
        local heroXPJson    = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tag .. "&&xp")
        if heroXPJson ~= nil then
            heroXP          = json4lua_decode(heroXPJson)
            heroXP          = roundNumber(heroXP * SwallowXpMod)
        end
        ShowFloatMessage(GetMultiLang2("ml_AllHerosWindow&&exp_card_hint", 1, heroXP),2)
        return
    end

    NeedClearHeroIDs        = false
    local bos               = ByteArrayOutputStream()
    bos:writeUTF8( tag )
    local bis               = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )

    local windowBos         = ByteArrayOutputStream()
	windowBos:writeUTF8( "HeroFullInfoWindow" )
	windowBos:writeBool( true )
    windowBos:writeBool( true )
	local windowBis         = OutputStreamToInputStream( windowBos )
	sendEvent( EVENT_OPEN_WINDOW, windowBis, "UIMainView" )
end

function OnGoBackButtonPressed(s)
    WindowMode              = "AllHerosWindow"
	WaitingGoBack           = true
    TrumpId                 = nil
    TrumpBaseId             = nil
    CleverAnimalId          = nil
    CleverAnimalBaseId      = nil
	AnimationOnHide()
end

function OnExtendClicked()
    NeedCostCount           = (PlayerInfo.cardBoxLevel + 1) * GetGlobalSettingsByKey("cardBoxExtendCost").value
    local textInfo          = GetMultiLang2("ml_AllHerosWindow&&extend_confirm_hint", 2, NeedCostCount, GetGlobalSettingsValueByKey("cardBoxAddNumPreLevel"))
    ShowMessage(MainWindow, "hint", nil, textInfo, nil, nil, onExtendCardBoxCapacity, onCancleExtend )
end

function onExtendCardBoxCapacity()
    if NeedCostCount > PlayerInfo.coin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        local DataTable     = {}
        DataTable[1]        = "Card.extendCardBox"
        DataTable[2]        = {PlayerInfo.cardBoxLevel + 1}
        paraTableJsonStr    = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestExtendCallback", 1)
        MainWindow:setEnable(false)
    end
end

function onCancleExtend()
    if NeedShowExtend then
    	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
    NeedShowExtend = false
end

function OnOffTeamClicked( self )
    if EditTeamLeader == true then
        ShowFloatMessage(GetMultiLang("ml_EditTeamWindow&&leader_can_not_unload"),1)
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( 0 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "EditTeamWindow" )
    ShowWindowByName("EditTeamWindow", false)
end

function OnUnloadTrump( self)
    RemoveEquip2()
end

RemoveEquip2HeroId = nil
function RemoveEquip2()

    -- **************************************************************************************************************
     local teamPosition = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&ownerId")
     RemoveEquip2HeroId = SelfTeamPositionToHeroID(teamPosition)
    -- **************************************************************************************************************

    --RemoveEquip2HeroId = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&ownerId")

    if (RemoveEquip2HeroId == nil or RemoveEquip2HeroId == 0) then
        return
    end

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.takeoffEquipment2"
    DataTable[2] = {SelfHeroIDToTeamPosition(RemoveEquip2HeroId), TrumpId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "RemoveEquip2End", 1)

    MainWindow:setEnable(true)
end

function RemoveEquip2End(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "RemoveEquip2End str : " .. str )
    if (ec == 0) then
        RemoveEquip2EndSuccess()

    else
        ShowErrorCodeMessage(ec)
    end

end

function RemoveEquip2EndSuccess()

    XCLOG("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId   : " .. 0)
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", 0)

    local heroInfo = GetDataCenterInfoTool("UserArchive&&user_card", RemoveEquip2HeroId)
    local cardEquipment2 = heroInfo.equipment2

    for i=1, 3 do
        if (cardEquipment2[i] == tonumber(TrumpId)) then
            cardEquipment2[i] = 0
            break
        end
    end

    XCLOG("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2", json4lua_encode(cardEquipment2))

    showWindow("TrumpWindow",false)
end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnRequestExtendCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    if ec == 0 then
        InitWindowByMode()
        ParticleFXView:setHide(false)
        ParticleFXView:setParticleAciton("jia5")
        ParticleFXView:setParticleLoop(1)
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnHeroItemClicked(self)
    local tag               = tonumber(self:getTag())
    local currentCardJson   = nil
    local currentCard       = nil
    currentCardJson         = DataCenterGetCardUIAttrib(tag)
    currentCard             = json4lua_decode(currentCardJson)
    local operationType     = GetCardBaseInfoByCardId( tostring(currentCard.BASE_ID), "operationType" )
    local heroXP            = 0
    XCLOG("OK SHOW OnHeroItemClicked(self) " .. tostring(operationType))
    if operationType == 1 and WindowMode ~= "EditTeamWindow" then
        local heroXPJson    = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tag .. "&&xp")
        local cardId = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tag .. "&&cardId")
        cardId = json4lua_decode(cardId)
        local cardXPJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId .. "&&compseXp")
        local cardXP = json4lua_decode(cardXPJson)
        if heroXPJson ~= nil then
            heroXP          = json4lua_decode(heroXPJson) + cardXP
            XCLOG("OK SHOW heroXPJson ww@@ww " .. json4lua_decode(heroXPJson)   .. "   " .. cardXP .. "   " ..tag )
            heroXP          = roundNumber(heroXP * SwallowXpMod)
        end
        ShowFloatMessage(GetMultiLang2("ml_AllHerosWindow&&exp_card_hint", 1, heroXP),2)
        return        
    end
    if WindowMode == "AllHerosWindow" then
        if operationType == 1 then
            ShowFloatMessage(GetMultiLang2("ml_AllHerosWindow&&exp_card_hint", 1, heroXP),2)
            return
        end
        sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( tag )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )
        showWindow("HeroFullInfoWindow",true)
        
        --[[local lastWindowBos = ByteArrayOutputStream()
        lastWindowBos:writeUTF8( "AllHerosWindow" )
        local lastWindowBis = OutputStreamToInputStream( lastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_FOR_NEWHEROINFO, lastWindowBis, "HeroFullInfoWindow" )

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( tag )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "NewHeroIntroWindow" )
        showWindow("NewHeroIntroWindow",true)--]]
    elseif WindowMode == "SellMode" then
        local isRemoved     = false
        local baseview      = self:getSuper()

        for i,currentView in ipairs(ChoosedHeros) do
            if tonumber(currentView:getTag()) == tag then
                removeChoosedHeros(i)
                isRemoved   = true
                break
            end
        end
        if not isRemoved then
            table.insert(ChoosedHeros,baseview)
            addChoosedHeros(baseview)
        end
        RefreshSellInfo()
    else
        SetWeakGuideFlag()
        if operationType == 1 then
            ShowFloatMessage(GetMultiLang2("ml_AllHerosWindow&&exp_card_hint", 1, heroXP),2)
            return
        end
        if WindowMode == "UpgradeHeroWindow" then
            local advID = GetCardBaseInfoByCardId( tostring(currentCard.BASE_ID), "advId")
            local CurStarLevel = GetCardBaseInfoByCardId(tostring(currentCard.BASE_ID), "starLevel")
            local CurOpenStarLevel = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
            if CurOpenStarLevel == nil then
                CurOpenStarLevel = 5
            else
                CurOpenStarLevel = CurOpenStarLevel.value
            end

            
            -- XCLOG("OK SHOW currentStarlevel" ..advId .. "  " .. CurOpenStarLevrl )
            if advID <= 0 or CurStarLevel >= CurOpenStarLevel then
                ShowFloatMessage(GetMultiLang("ml_AllHerosWindow&&card_can_not_upgrade"),1)
                return
            end
        elseif WindowMode == "ActivitysWindow" then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tag )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CARDID, bis, "ActivitysWindow",true )
        elseif WindowMode == "SwallowHeroWindow" then
            if currentCard.LEVEL >= CardLimitLevel then
                ShowFloatMessage(GetMultiLang("ml_SwallowHeroWindow&&card_level_limit"),1)
                return
            end

            XCLOG("AllHerosTable:::"..json4lua_encode(AllHerosTable))
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( json4lua_encode(AllHerosTable))
            local bis = OutputStreamToInputStream( bos )
            sendEvent(EVENT_TRANS_HEROBAG_DATA,bis,"SwallowHeroWindow")

        elseif WindowMode == "TrumpWindow" then

            XCLOG("TrumpId : " .. TrumpId)
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( TrumpId )
            bos:writeUTF8( tag )

            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_EQUIP2_ID, bis, "TrumpWindow",true )

            showWindow("TrumpWindow",false)
            return
        elseif WindowMode == "CleverAnimalWindow" then

            XCLOG("CleverAnimalId : " .. CleverAnimalId)
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( CleverAnimalId )
            bos:writeUTF8( tag )

            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CLEVER_ANIMAL_ID, bis, "CleverAnimalWindow",true )

            showWindow("CleverAnimalWindow",false)
            return
        elseif WindowMode == "HeroAwakenWindow" then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tag )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CARDID, bis, "HeroAwakenWindow",true )

        elseif WindowMode == "HeroPracticeInternalWindow" then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tag )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CARDID, bis, "HeroPracticeInternalWindow",true )

            showWindow("HeroPracticeInternalWindow",false)
            return
        end
        SendLastWindowNameEvent()
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( tag )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, WindowMode )
        if GuideStep == GUIDE_EDIT_TEAM then
            sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)  --盖在最上面的遮罩，防止误点
            sendBuiltInStatEvent(20303)
        elseif GuideStep == GUIDE_SWALLOW_CARD then
            sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)  --盖在最上面的遮罩，防止误点
            sendBuiltInStatEvent(20502)
        elseif GuideStep == GUIDE_UPGRADE_HERO then
            sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)  --盖在最上面的遮罩，防止误点
            sendBuiltInStatEvent(20703)
        end
        showWindow(WindowMode,false)
    end
end

function GotoUpgrade( param )
    XCLOG("param: " .. param)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( param )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "UpgradeHeroWindow" )
    
    local modeBos = ByteArrayOutputStream()
    modeBos:writeUTF8( "SwallowHeroWindow" )
    local modeBis = OutputStreamToInputStream( modeBos )
    sendEvent( EVENT_UPGRADEHEROWINDOW_RETURN_MODE, modeBis, "UpgradeHeroWindow" )

    showWindow("UpgradeHeroWindow",false)
end

function SendLastWindowNameEvent()
    XCLOG("SendLastWindowNameEvent: " .. WindowMode)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllHerosWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_RECORD_LAST_WINDOW, bis, WindowMode,true )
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

function RefreshSellInfo()
    local totalCost = 0
    ChoosedHeroIDs = {}
    for i,currentView in ipairs(ChoosedHeros) do
        currentId = currentView:getTag()
        table.insert(ChoosedHeroIDs,currentId)
        local sellPrice = GetCardBaseInfoByCardId( tostring(AllHerosData[currentId].cardId), "sellPrice" )
        totalCost = totalCost + sellPrice
    end
    MainWindow_BottomSellPanel_CoinNumber:setText(totalCost)
end

function showWindow(windowName,showBlack)
    XCLOG("WindowMode: 22 " .. WindowMode)
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGoYingXiongPuButtonPressed()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "HeroBookWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
--    showWindow("HeroBookWindow", false)
end

function OnGoRefiningBtnClick()
    sendEvent( EVENT_JUMP_TO_CARD_PIECE, nil, "BagWindow", true )
    ShowWindowByName("BagWindow", true)

    -- local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    -- local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop");
    -- local tmpInfo = json4lua_decode( json )
    -- if level<tmpInfo.value then
    --     ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&pieceShopLock", 1, tmpInfo.value), 2 )
    --     return
    -- end


    -- local bos = ByteArrayOutputStream()
    -- bos:writeUTF8( "PieceShopWindow" )
    -- bos:writeBool( false )
    -- bos:writeBool( true )
    -- local bis = OutputStreamToInputStream( bos )
    -- sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )

end


function OnSmallSellButtonPressed()
	WindowMode = "SellMode"
	InitWindowByMode()
    AddHeroToList()
	AnimationOnHide()
	AnimationOnShow()
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllHerosWindow" )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ADD_WINDOW_TO_STACK, bis, "UIMainView" )
    --MainWindow_TopRightPanel_HeroList:scrollToTop()
end

function OnBigSellButtonPressed()
    local hasHighStarHero = false
    for i,currentId in ipairs(ChoosedHeroIDs) do
        local starLevel = GetCardBaseInfoByCardId( tostring(AllHerosData[currentId].cardId) , "starLevel" )
        if starLevel >= 3 then
            hasHighStarHero = true
            break
        end
    end
	if #ChoosedHeroIDs <= 0 then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllHerosWindow&&choose_sell_card"), nil,nil,nil,nil,false )
    elseif hasHighStarHero then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllHerosWindow&&sell_card_confirm"),nil,nil,RequestSellCard,nil )
    else
        RequestSellCard()
    end
end

function RequestSellCard()
    local DataTable = {}
    DataTable[1] = "Card.sellCard"
    DataTable[2] = {ChoosedHeroIDs}
    paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSellCallback", 1)
end

function OnSellCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        SelledCardData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        for i,currentView in ipairs(ChoosedHeros) do
            currentId = currentView:getTag()
            AllHerosData[currentId] = nil
        end
        UpdateUserCardForDataCenter()

        ChoosedHeros = {}
        RefreshSellInfo()
        InitData()
        AddHeroToList()

        SendBagRedPointFlag = true
        --MainWindow_TopRightPanel_HeroList:scrollToTop()
    else
        ShowErrorCodeMessage(ec)
    end
end
function UpdateUserCardForDataCenter()
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(AllHerosData))
    
    -- 装备 宝物 灵兽 是绑定在上阵武将身上的，并且上阵武将不能出售
    -- --卸下装备
    -- local equipmentsLen = #SelledCardData.equipments
    -- if equipmentsLen > 0 then
    --     local equipmentJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    --     local equipmentData = json4lua_decode(equipmentJson)
    --     for i,equipMentId in ipairs(SelledCardData.equipments) do
    --         if equipmentData[tostring(equipMentId)] ~= nil then
    --             equipmentData[tostring(equipMentId)].ownerId = 0
    --         end
    --     end
    --     DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment", json4lua_encode(equipmentData))
    -- end
    
    -- --卸下宝物
    -- local equipments2Len = #SelledCardData.equipments2
    -- if equipments2Len > 0 then
    --     local equipment2Json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
    --     local equipment2Data = json4lua_decode(equipment2Json)
    --     for i,equipMentId in ipairs(SelledCardData.equipments2) do
    --         if equipment2Data[tostring(equipMentId)] ~= nil then
    --             equipment2Data[tostring(equipMentId)].ownerId = 0
    --         end
    --     end
    --     DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2", json4lua_encode(equipment2Data))
    -- end

    -- --卸下灵兽
    -- local cleverAnimalLen = #SelledCardData.lingshou
    -- if cleverAnimalLen > 0 then
    --     local cleverAnimalJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
    --     local cleverAnimalData = json4lua_decode(cleverAnimalJson)
    --     for i,equipMentId in ipairs(SelledCardData.lingshou) do
    --         if cleverAnimalData[tostring(equipMentId)] ~= nil then
    --             cleverAnimalData[tostring(equipMentId)].ownerId = 0
    --         end
    --     end
    --     DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou", json4lua_encode(cleverAnimalData))
    -- end
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	BottomPartPositionY = BottomPartView:getY()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
	BottomPartHideY = BottomPartPositionY + BottomPartView:getHeight()
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
	BottomPartView:setY( BottomPartHideY )
--	BottomPartView:setHide( true )
	

	
	
end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.15, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.15, HIDE_BLACK_SCREEN_DELAY, "", "", "StartGuideMode", 0)
end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

WaitingGoBack = false
function OnHideTweenComplete( ft, c, ud )

	if WaitingGoBack==true then

        if (OpenSpecialWindow ~= nil) then

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( OpenSpecialWindow )
            bos:writeBool(true)
            bos:writeBool(true)
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
                
            thisGroup:setHide(true)
        else
            sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
        end

    	WaitingGoBack = false
    else
    	if WindowMode ~= "SellMode" then
        	showWindow(LastWindowName,false)
    	end
    end
--        if( LastWindowName == nil ) then
--            LastWindowName = "HeroManagerWindow"
--        end
--        showWindow(LastWindowName,false)
end

function BottomPanelOnShow()
	
	local BottomPartViewHideX = BottomPartView:getX()
	local BottomPartViewHideY = BottomPartView:getY()
	
	BottomPartView:setPositionTrans(BottomPartViewHideX, BottomPartViewHideY, BottomPartViewHideX, BottomPartPositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
end


function BottomPanelOnHide()
	local BottomPartViewCurrentX = BottomPartView:getX()
	local BottomPartViewCurrentY = BottomPartView:getY()
	
	BottomPartView:setPositionTrans(BottomPartViewCurrentX, BottomPartViewCurrentY, BottomPartViewCurrentX, BottomPartHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
end

function OnCheckInfo( self )
    if CheckStar then
        CheckStar = false
    else
        CheckStar = true
    end
    RefreshCheckInfoButton()
    local recordBaseView = nil
    for key in pairs(AllHerosViewTable) do
        recordBaseView = AllHerosViewTable[key]
        if recordBaseView ~= nil then
            local recordHeroLevel = recordBaseView:findView("herolevel")
            if recordHeroLevel ~= nil then
                if CheckStar then
                    recordHeroLevel:setHide(true)
                else
                    recordHeroLevel:setHide(false)
                end
            end
            local recordBottomView = recordBaseView:findView("bottomview")
            if recordBottomView ~= nil then
                if CheckStar then
                    recordBottomView:setHide(false)
                else
                    recordBottomView:setHide(true)
                end
            end
        end
    end
end

function RefreshCheckInfoButton()
    if CheckStar then
        MainWindow_TopRightPanel_CheckButton:setText( GetMultiLang("ml_AllHerosWindow&&check_level") )
    else
        MainWindow_TopRightPanel_CheckButton:setText( GetMultiLang("ml_AllHerosWindow&&check_star") )
    end
end

function OnCheckNameInfo( self )
    if CheckName then
        CheckName = false
    else
        CheckName = true
    end
    RefreshCheckNameButton()
    local recordBaseView = nil
    for key in pairs(AllHerosViewTable) do
        recordBaseView = AllHerosViewTable[key]
        if recordBaseView ~= nil then
            local recordHeroName = recordBaseView:findView("heroName")
            if recordHeroName ~= nil then
                if CheckName then
                    recordHeroName:setHide(false)
                else
                    recordHeroName:setHide(true)
                end
            end
            local recordBottomView = recordBaseView:findView("bottomview")
            if recordBottomView ~= nil then
                if CheckName then
                    recordBottomView:setHide(true)
                else
                    recordBottomView:setHide(false)
                end
            end
        end
    end
end

function RefreshCheckNameButton()
    if CheckName then
        CheckNameButton:setText( GetMultiLang("ml_AllHerosWindow&&check_star") )
    else
        CheckNameButton:setText( GetMultiLang("ml_AllHerosWindow&&check_name") )
    end
end

--判断是否有可装宝物的位置
function CheckHasEquip2Hole(key)

    local heroData = AllHerosData[key]
    local starLevel = GetCardBaseInfoByCardId( tostring(heroData.cardId) , "starLevel" )


    XCLOG("CheckHasEquip2Hole  json : " .. json4lua_encode(heroData))

    if (heroData.equipment2 == nil) then
        heroData.equipment2 = {[1]=0, [2]=0, [3]=0}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. heroData.id, json4lua_encode(heroData))
    end

    local cardEquipment2 = heroData.equipment2

    local emptyHole = false
    local eqIdFlag = false
    local len = starLevel
    if (len > 3) then
        len = 3
    end
    for i=1, len do
        if(cardEquipment2[i] == nil or cardEquipment2[i] == 0) then
            emptyHole = true
        else
            local baseId = GetDataCenterInfoTool("UserArchive&&user_equipment2", cardEquipment2[i] .. "&&itemId")
            if (baseId == TrumpBaseId) then
                eqIdFlag = true
            end
        end
    end

    if (emptyHole == true and eqIdFlag == false) then
        return true
    else
        return false
    end
end

-----------------------------------------------------------------------
--判断是否有可装灵兽的位置
function CheckHasCleverAnimalHole(key)
    local heroData = AllHerosData[key]
    local starLevel = GetCardBaseInfoByCardId( tostring(heroData.cardId) , "starLevel" )
    XCLOG("CheckHasCleverAnimalHole  json : " .. json4lua_encode(heroData))

    if (heroData.lingshou == nil) then
        heroData.lingshou = {[1]=0}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. heroData.id, json4lua_encode(heroData))
    end

    local cardCleverAnimal = heroData.lingshou

    local emptyHole = false
    local eqIdFlag = false
    if cardCleverAnimal[1] == nil or cardCleverAnimal[1] == 0 then
        emptyHole = true
    else
        local baseId = GetDataCenterInfoTool("UserArchive&&user_lingshou", cardCleverAnimal[1] .. "&&itemId")
        if (baseId == CleverAnimalBaseId) then
            eqIdFlag = true
        end
    end

    if (emptyHole == true and eqIdFlag == false) then
        return true
    else
        return false
    end
end

function OnUnloadCleverAnimal( self)
    RemoveCleverAnimal()
end

RemoveAnimalHeroId = nil
function RemoveCleverAnimal()

    -- **************************************************************************************************************
     local teamPosition = GetDataCenterInfoTool("UserArchive&&user_lingshou", CleverAnimalId .. "&&ownerId")
     RemoveAnimalHeroId = SelfTeamPositionToHeroID(teamPosition)
    -- **************************************************************************************************************
    if (RemoveAnimalHeroId == nil or RemoveAnimalHeroId == 0) then
        return
    end

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.takeoffLingshou"
    DataTable[2] = {SelfHeroIDToTeamPosition(RemoveAnimalHeroId), CleverAnimalId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "RemoveAnimalEnd", 1)

    MainWindow:setEnable(true)
end

function RemoveAnimalEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "RemoveEquip2End str : " .. str )
    if (ec == 0) then
        RemoveAnimalEndSuccess()

    else
        ShowErrorCodeMessage(ec)
    end

end

function RemoveAnimalEndSuccess()

    XCLOG("UserArchive&&user_equipment2&&" .. CleverAnimalId .. "&&ownerId   : " .. 0)
    DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou&&" .. CleverAnimalId .. "&&ownerId", 0)

    local heroInfo = GetDataCenterInfoTool("UserArchive&&user_card", RemoveAnimalHeroId)
    local cardCleverAnimal = heroInfo.lingshou
    cardCleverAnimal[1] = 0

    XCLOG("UserArchive&&user_card&&" .. RemoveAnimalHeroId .. "&&lingshou :   " .. json4lua_encode(cardCleverAnimal))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. RemoveAnimalHeroId .. "&&lingshou", json4lua_encode(cardCleverAnimal))

    showWindow("CleverAnimalWindow",false)
end

--------------------------------------------------------------------------
function SetCurRefiningCard()

    CurRefiningCard = {}
    for key, value in pairs(CurRefiningData) do
        if (value.type == "card") then
            CurRefiningCard[tostring(value.id)] = {}
        end
    end
end



function OnCheckCardPieces(self)
    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( tostring(json4lua_encode(CurRefiningData)) )
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_SEND_REFINING_DATA, bis1, "PieceWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "PieceWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end


-- *************************************************
-- onEvent Functions
-- *************************************************

IsPieceShop2 = false
function onEvent(msgid, is)
    if msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_SET_FORTRESS_HERO_FILTER_DATA then
        local dataStr = is:readUTF8()
        local data = json4lua_decode(dataStr)
        fortressHeroBattleCount = data[1]
        fortressDailyHeroBattleCountLimit = data[2]
        fortressHeroesInPosition = data[3]
        if fortressHeroBattleCount == nil then
            fortressHeroBattleCount = {}
        end
        XCLOG("ok in EVENT_SET_FORTRESS_HERO_FILTER_DATA:   " .. dataStr)
    elseif msgid == EVENT_SET_WINDOW_MODE then
   		IsPieceShop2 = false
        WindowMode = is:readUTF8()
        if WindowMode == "PieceShopWindow2" then
            WindowMode = "PieceShopWindow"
            IsPieceShop2 = true
        end
        XCLOG("WINDOWMODE_111:   " .. WindowMode)
    elseif msgid == EVENT_CURRENT_TEAM_MEMBER then
        ShouldHideHeros = json4lua_decode(is:readUTF8())
    elseif msgid == EVENT_CLICK_DOCK_TO_CHANGE_WINDOW then
        if WindowMode == "EditTeamWindow" then
            sendEvent( EVENT_CLICK_DOCK_TO_CHANGE_WINDOW, nil, "EditTeamWindow")
        end
        WindowMode = "AllHerosWindow"
    elseif msgid == EVENT_RETURN_WINDOW_NAME then
        if is:available() then
            RecordFlagName = is:readUTF8()
        end
    elseif msgid == EVENT_SHOW_EXTEND_HERO_WINDOW then
        NeedShowExtend = true
    elseif msgid == EVENT_GAME_LOG_OUT then
        MainWindow_TopRightPanel_HeroList:deleteAllSubView()
        AllHerosViewTable   = nil
        RecordAllHerosData  = nil
        AllHerosViewTable   = {}
        RecordAllHerosData  = {}
        RedPointViewTable   = {}
        CardImageTable      = {}
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        if is:available() then
            LastWindowNameFlag = is:readUTF8()
        end
    elseif msgid == EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID then
        if is:available() then
            local clearID = is:readUTF8()
            if AllHerosViewTable[ clearID ] ~= nil then
                MainWindow_TopRightPanel_HeroList:deleteSubView(clearID)
                AllHerosViewTable[ clearID ] = nil
            end
        end

    elseif msgid == EVENT_SEND_EQUIP2_ID then
        if is:available() then
            TrumpId = is:readUTF8()
            TrumpBaseId = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&itemId")
        end
    elseif msgid == EVENT_SEND_CLEVER_ANIMAL_ID then
        if is:available() then
            CleverAnimalId = is:readUTF8()
            CleverAnimalBaseId = GetDataCenterInfoTool("UserArchive&&user_lingshou", CleverAnimalId .. "&&itemId")
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_SEND_REFINING_DATA then
        local str = is:readUTF8()
        CurRefiningData = json4lua_decode(str)
        SetCurRefiningCard()

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        OpenSpecialWindow = is:readUTF8()
    elseif msgid == EVENT_EDIT_TEAMLEADER then
        EditTeamLeader = true
    elseif msgid == EVENT_NO_NEED_UNLOAD then
        NoNeedUnload   = true
    elseif msgid == EVENT_EDIT_PURPLE_CARD then
        NeedWeakGuide = true
    end
end



-- *************************************************
-- 标记阵型成员,并排序
-- *************************************************

function ConfigPartyHero()
    local teamJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    local teamData = {}
    if teamJson ~= nil then
        teamData = json4lua_decode(teamJson)
    end
    local currentHero 		= nil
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
    if a.teamID == nil then
        a.teamID = 3
    end
    if b.teamID == nil then
        b.teamID = 3
    end
    if a.teamID ~= b.teamID then
        return a.teamID < b.teamID
    elseif a.sortId ~= b.sortId then
        return a.sortId < b.sortId
    else
        return a.xp > b.xp
    end

end


-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil

function StartGuideMode()
    if NeedShowExtend == true then
        OnExtendClicked()
    end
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
    if GuideStep == GUIDE_EDIT_TEAM or GuideStep == GUIDE_SWALLOW_CARD or GuideStep == GUIDE_EDIT_TEAM_SECOND then
        local index = 1
        if GuideStep == GUIDE_EDIT_TEAM then
            PlayVoicePrompt(3,7,MainWindow) -- 这里选择要上阵的武侠，选中他哦
        elseif GuideStep == GUIDE_SWALLOW_CARD then
            PlayVoicePrompt(7,9,MainWindow) -- 选择想要升级的武侠
            for i, currentData in ipairs(AllHerosTable) do
                if currentData.id == 101 then
                    index = i
                    break
                end
            end
        end
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopRightPanel_HeroList)
        local guideMessage = ""
        if GuideStep == GUIDE_EDIT_TEAM then
            guideMessage = GetMultiLang("ml_Guide&&2_AllHerosWindow_ChooseEditHero")
        elseif GuideStep == GUIDE_SWALLOW_CARD then
            guideMessage = GetMultiLang("ml_Guide&&3_AllHerosWindow_ChooseSwallowHero")
        elseif GuideStep == GUIDE_EDIT_TEAM_SECOND then
            guideMessage = GetMultiLang("ml_Guide&&6_AllHerosWindow_ChooseEditHero")
        end

        RookieGuideRegisterGroup("AllHerosWindow")
        RookieGuideShowMaskMode1(tx + 37.5 + HeroItemWidth*(index-1) + GapX*(index-1), ty, 105, 110)
        RookieGuideShowFingerTip(tx + 91 + HeroItemWidth*(index-1) + GapX*(index-1),  ty - 30)
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    elseif GuideStep == GUIDE_SWALLOW_CARD_SECOND or GuideStep == GUIDE_UPGRADE_HERO then
        if GuideStep == GUIDE_UPGRADE_HERO then
            PlayVoicePrompt(6,3,MainWindow) -- 选择想要升星的武侠
        end
        local index = 1
        for i, currentData in ipairs(AllHerosTable) do
            if currentData.id == 101 then
                index = i
                break
            end
        end
        RookieGuideRegisterGroup("AllHerosWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopRightPanel_HeroList)
        RookieGuideShowMaskMode4(tx + 37.5 + HeroItemWidth*(index-1) + GapX*(index-1), ty, 105, 110, false)
        RookieGuideShowFingerTip(tx + 91 + HeroItemWidth*(index-1) + GapX*(index-1),  ty - 30)
    elseif GuideStep == GUIDE_BATTLE_THIRD then
        PlayVoicePrompt(7,8,MainWindow) -- 现在队伍又变强了，快起教训敌人吧
        guideMessage = GetMultiLang("ml_Guide&&3_Dock_HomeButton")
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( guideMessage )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_GUIDE_DOCK_HOMEBTN, bis, "Dock")
    end
end


-- *************************************************
-- 弱引导部分
-- *************************************************

function StartWeakGuide()
    if NeedWeakGuide == false then
        return
    end
    local index = 0
    local flagJson = DataCenterGetCustomData("EditTeamWeakGuideFlag")
    if flagJson ~= nil then
        WeakGuideFlag = json4lua_decode(flagJson)
    end
    if WeakGuideFlag == 1 then
        for i, currentData in ipairs(AllHerosTable) do
            if currentData.cardId ~= nil then
                local talent = GetCardBaseInfoById(currentData.cardId, "talent")
                local color  = GetCardColorByTalent(talent)
                if color == FONT_COLOR_PURPLE then
                    index = index + 1
                    break
                end
            else
                index = index + 1
            end
        end
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopRightPanel_HeroList)
        RookieGuideRegisterGroup("EditTeamWindow")
        RookieGuideShowMultiFingerTip2Sec(0, tx + 91 + HeroItemWidth*(index-1) + GapX*(index-1),  ty - 30)
    end
end

function SetWeakGuideFlag()
    if WeakGuideFlag == 1 then
        DataCenterSetCustomData("EditTeamWeakGuideFlag", json4lua_encode(2))
        ClearRookieGuideMask()
    end
end


function ItemInFortressHeroesInPositionArray(item)
    XCLOG("ok in ItemInFortressHeroesInPositionArray ... item:" .. tostring(item))
    for i, v in ipairs(fortressHeroesInPosition) do
        if item == v then
            XCLOG("ok in ItemInFortressHeroesInPositionArray ... item:" .. tostring(item) .. "found")
            return true
        end
    end
    return false
end









