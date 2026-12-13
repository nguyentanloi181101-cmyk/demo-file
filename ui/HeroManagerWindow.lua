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
local gameBuildTemporalIdentifier = 0



-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
WantOpenWindowName = nil
IsNeedChangePracticePos = true

FONT_TYPE = "Default-20"
FONT_SIZE = 20

local channelId = ""
local subChannelID = ""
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

local verticalScrollViewIndicatorUP = nil
local verticalScrollViewIndicatorDOWN = nil
local verticalScrollViewIndicatorMinimumOffsetY = 0
local VerticalScrollViewIndicatorUpdateCount = 0
local buttonScrollView = nil
local JiangHuJiButtonBView = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(false)
    ResetGameBg()
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    RefreshButtonStatus()
    UpdateAwakeView()
    UpdatePracticeInternalView()
end

function ResetGameBg()
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )
end

function onHide()

end

function onLoad()
    if GetGameBuildTemporalIdentifier ~= nil then
        gameBuildTemporalIdentifier = GetGameBuildTemporalIdentifier()
    end
    
    channelId = getChannel()
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	GeneralInitialization()
    LeftPartView                = MainWindow_LeftPart
	RightPartView               = MainWindow_RightPart
    buttonScrollView = MainWindow_RightPart_List

    WatchButton                 = MainWindow_RightPart_List_WatchButtonView_WatchButton
    UpgradeHeroButton           = MainWindow_RightPart_List_UpgradeHeroButtonView_UpgradeHeroButton
    EditTeamButton              = MainWindow_RightPart_List_EditTeamButtonView_EditTeamButton
    UpgradeSkillButton          = MainWindow_RightPart_List_UpgradeSkillButtonView_UpgradeSkillButton
    ChangeTypeButton            = MainWindow_RightPart_List_ChangeTypeButtonView_ChangeTypeButton
    TrainXinfaButton            = MainWindow_RightPart_List_TrainXinfaButtonView_TrainXinfaButton
    HeroTrainingButton          = MainWindow_RightPart_List_HeroTrainingButtonView_HeroTrainingButton
    HeroBreakThroughButton      = MainWindow_RightPart_List_HeroBreakThroughButtonView_HeroBreakThroughButton
    PracticeInternalButton      = MainWindow_RightPart_List_PracticeInternalButtonView_PracticeInternalButton

    DescriptionInfo             = MainWindow_LeftPart_DescriptionInfo
    
    UpgradeSkillButtonView      = MainWindow_RightPart_List_UpgradeSkillButtonView
    UpgradeSkillLabel           = MainWindow_RightPart_List_UpgradeSkillButtonView_UpgradeSkillLabel
    HeroAwakenButtonView        = MainWindow_RightPart_List_HeroAwakenButtonView
    HeroAwakenLabel             = MainWindow_RightPart_List_HeroAwakenButtonView_HeroAwakenLabel
    HeroTrainingButtonView      = MainWindow_RightPart_List_HeroTrainingButtonView
    HeroTrainingLabel           = MainWindow_RightPart_List_HeroTrainingButtonView_HeroTrainingLabel
    HeroBreakThroughButtonView  = MainWindow_RightPart_List_HeroBreakThroughButtonView
    HeroBreakThroughLabel       = MainWindow_RightPart_List_HeroBreakThroughButtonView_HeroBreakThroughLabel
    TrainXinfaButtonView        = MainWindow_RightPart_List_TrainXinfaButtonView
    TrainXinfaLabel             = MainWindow_RightPart_List_TrainXinfaButtonView_TrainXinfaLabel
    ChangeTypeButtonView        = MainWindow_RightPart_List_ChangeTypeButtonView
    ChangeTypeLabel             = MainWindow_RightPart_List_ChangeTypeButtonView_ChangeTypeLabel
    PracticeInternalButtonView  = MainWindow_RightPart_List_PracticeInternalButtonView
    PracticeInternalLabel       = MainWindow_RightPart_List_PracticeInternalButtonView_PracticeInternalLabel
    JiangHuJiButtonBView        = MainWindow_RightPart_List_JiangHuJiButtonView

    HeroRedPointView            = MainWindow_RightPart_List_HeroRedPointView
    HeroRedPointID              = CreateRedPointView(HeroRedPointView)

    CardKungfuRequireShowLevel  =  GetGlobalSettingsValueByKey("cardKungfuRequireShowLevel")
    

    local verticalScrollViewIndicatorUPX = (640 - 45) / 2
    local verticalScrollViewIndicatorUPY = buttonScrollView:getY() - 15
    local verticalScrollViewIndicatorDOWNX = verticalScrollViewIndicatorUPX
    local verticalScrollViewIndicatorDOWNY = buttonScrollView:getY() + buttonScrollView:getHeight() - 16
    verticalScrollViewIndicatorUP = VerticalScrollViewIndicator_CreateUP(MainWindow_RightPart, "UP", verticalScrollViewIndicatorUPX, verticalScrollViewIndicatorUPY, 45, 46)
    verticalScrollViewIndicatorDOWN = VerticalScrollViewIndicator_CreateDOWN(MainWindow_RightPart, "DOWN", verticalScrollViewIndicatorDOWNX, verticalScrollViewIndicatorDOWNY, 45, 46)
    local enterAccountTimer = RegistTimerEvent(0.2, EnterAccountTimerFunction, nil)
    EnableTimer(enterAccountTimer)
    verticalScrollViewIndicatorUP.bv:setAlpha(0)
    verticalScrollViewIndicatorDOWN.bv:setAlpha(0)

    AnimateOnShowInitialization()
    ConfigWindowText()    
end

function EnterAccountTimerFunction(ft)
    VerticalScrollViewIndicator_ToggleNextFrame(verticalScrollViewIndicatorUP)
    VerticalScrollViewIndicator_ToggleNextFrame(verticalScrollViewIndicatorDOWN)

    VerticalScrollViewIndicatorUpdateCount = (VerticalScrollViewIndicatorUpdateCount + 1) % 4
    if VerticalScrollViewIndicatorUpdateCount == 0 and gameBuildTemporalIdentifier >= 20210301 then
        if buttonScrollView:scrollViewGetOffsetY() >= 0 then
            VerticalScrollViewIndicator_FadeOut(verticalScrollViewIndicatorUP.bv)
        else
            VerticalScrollViewIndicator_FadeIn(verticalScrollViewIndicatorUP.bv)
        end

        if buttonScrollView:scrollViewGetOffsetY() <= verticalScrollViewIndicatorMinimumOffsetY then
            VerticalScrollViewIndicator_FadeOut(verticalScrollViewIndicatorDOWN.bv)
        else
            VerticalScrollViewIndicator_FadeIn(verticalScrollViewIndicatorDOWN.bv)
        end
    end
end

function UpdateAwakeView()
    local json          = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level         = json4lua_decode(json)
    XCLOG("OK SHOW UpdateAwakeView() " .. tostring(GetGlobalSettingsValueByKey("CardAwakenShowLevel")))
    if CardAwakeEnable() == true and level >= GetGlobalSettingsValueByKey("CardAwakenShowLevel") then
        IsNeedChangePracticePos = false
        HeroAwakenButtonView:setHide(false)
    end
end

function UpdatePracticeInternalView()
    local json    = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
    local level   = json4lua_decode(json)
    if IsOpenPracticeInternalFunction() == true and level >= CardKungfuRequireShowLevel then
        -- if IsNeedChangePracticePos == true then
            PracticeInternalButtonView:setX(43)
        -- else
        --     PracticeInternalButtonView:setX(340)
        -- end
    end
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function ConfigWindowText()
    DescriptionInfo:setText(GetMultiLang("ml_HeroManagerWindow&&windowTitle"))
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
    elseif msgid == EVENT_FREE_SOUL_STONE then
        --[[

            if is:available() then
                local actionsCount = is:readInt()
                ConfigSoulStoneActions(actionsCount)
            end
        ]]

    elseif msgid == EVENT_FREE_PIECE_ACTIONS then
        XCLOG(" in EVENT_FREE_PIECE_ACTIONS ")
        if is:available() then
            XCLOG(" in EVENT_FREE_PIECE_ACTIONS 2 !")
            local actionsCount = is:readInt()
            ChangeRedPointNumByViewId(HeroRedPointID, actionsCount)
        end

    end
end

WaitingToGoBack = false
function OnGoBackButtonPressed( self )
	WaitingToGoBack = true
--    WantOpenWindowName = "HomeWindow"
    AnimationOnHide()
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    XCLOG("ok in AnimationOnShow")
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0)
end

function AnimationOnHide()
    ClearRookieGuideMask()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)

	LeftPartView:setPosition(-sw, LeftPartView:getY())
	RightPartView:setPosition(sw, RightPartView:getY())
	
	if WantOpenWindowName == nil then
		return
	end
end
function OnHideTweenComplete( ft, c, ud )
	if WaitingToGoBack == true then
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
		WaitingToGoBack = false
	else
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( WantOpenWindowName )
	    bos:writeBool( false )
	    bos:writeBool( true )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	    WantOpenWindowName = nil
	end
end

function OnButtonPressed(self)
    local json          = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level         = json4lua_decode( json )
    local requireLevel  = 0

    local buttonID = self:getTag()
    if buttonID == "EditTeamButton" then
        WantOpenWindowName = "EditTeamWindow"
    elseif buttonID == "WatchButton" then
        WantOpenWindowName = "AllHerosWindow"
        SetAllHerosWindowMode("AllHerosWindow")
    elseif buttonID == "CardPiecesButton" then
        sendEvent( EVENT_JUMP_TO_CARD_PIECE, nil, "BagWindow", true )
        WantOpenWindowName = "BagWindow"
    elseif buttonID == "UpgradeHeroButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelUpgradeStar")
        if level < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&upgradeHeroLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("UpgradeHeroWindow")
            if GuideStep == GUIDE_UPGRADE_HERO then
                sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)  --盖在最上面的遮罩，防止误点
                sendBuiltInStatEvent(20702)
            end
        end
    elseif buttonID == "UpgradeSkillButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelUpgradeSkill")
        if level < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&upgradeSkillLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "SkillUpgradeWindow"
        end
        if (LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == 1) then
            LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] = 2
            RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_SKILL)
        end
    elseif buttonID == "ChangeTypeButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelResetProfession")
        if level < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&changeTypeLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("ChangeHeroTypeWindow")
        end
    elseif buttonID == "TrainXinfaButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelBuySprit")
        if level < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&soulStoneLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "SoulStoneHeroWindow"
        end
        if NewGuideStep == NEW_GUIDE_SOUL_STONE then
            RequestBackEndToRecordNewGuideStep()
        end
    elseif buttonID == "PieceShopButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelPieceShop")
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&pieceShopLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "PieceShopWindow"
        end
    elseif buttonID == "HeroTrainingButton" then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelTraining")
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&trainingLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("HeroTrainingWindow")
        end

        if (LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] == 1) then
            LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] = 2
            RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_HERO_TRAINING)
        end
    elseif buttonID == "HeroBreakThroughButton"then
        requireLevel = GetGlobalSettingsValueByKey("requireLevelBreakthrough")
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&breakThroughLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("HeroBreakthroughWindow")
        end

        if (LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] == 1) then
            LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] = 2
            RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_BREAK_THROGH)
        end
    elseif buttonID == "HeroAwakenButton" then
        requireLevel = GetGlobalSettingsValueByKey("CardAwakenRequireLevel")
        XCLOG("OK SHOW requireLevelAwaken() " .. tostring(GetGlobalSettingsValueByKey("CardAwakenRequireLevel")))
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&breakThroughLock", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("HeroAwakenWindow")
        end
    elseif buttonID == "PracticeInternalButton" then
        --内功修炼
        XCLOG("PracticeInternalButton clicked")
        requireLevel = GetGlobalSettingsValueByKey("cardKungfuRequireLevel")
        XCLOG("OK SHOW requireLevelAwaken() " .. tostring(requireLevel))
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&OpenPracticeInternalInfo", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "AllHerosWindow"
            SetAllHerosWindowMode("HeroPracticeInternalWindow")
        end

    elseif buttonID == "JiangHuJiButton" then
        --内功修炼
        XCLOG("JiangHuJiButton clicked")
        requireLevel = GetGlobalSettingsValueByKey("UserNovelUnlockLevel")
        XCLOG("OK SHOW JiangHuJiButton() " .. tostring(requireLevel))
        if level < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&OpenHeronovelInfo", 1, requireLevel), 2 )
        else
            WantOpenWindowName = "JiangHuJi"
        end
    end
    if WantOpenWindowName ~= nil then
        AnimationOnHide()
    end
end

function SetAllHerosWindowMode( mode )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( mode )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
end

function ShowFloatMessageOnHomeWindow( contentInfo , duration )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end

function ConfigSoulStoneActions( count )
    if count > 0 then
        MainWindow_RightPart_List_SoulStoneActionsView:setHide(false)
    else
        MainWindow_RightPart_List_SoulStoneActionsView:setHide(true)
    end
    MainWindow_RightPart_List_SoulStoneActionsView_SoulStoneActionsLabel:setText(count)
end

function RefreshButtonStatus()
    local json                  = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local playerLevel           = json4lua_decode( json )
    local upgradeSkillLevel     = GetGlobalSettingsValueByKey("requireLevelUpgradeSkill")
    local trainingLevel         = GetGlobalSettingsValueByKey("requireLevelTraining")
    local breakThroughLevel     = GetGlobalSettingsValueByKey("requireLevelBreakthrough")
    local xinfaLevel            = GetGlobalSettingsValueByKey("requireLevelBuySprit")
    local changeTypeLevel       = GetGlobalSettingsValueByKey("requireLevelResetProfession")
    local heroAwaken            = GetGlobalSettingsValueByKey("CardAwakenRequireLevel")
    local practiceInternalOpenLevel = GetGlobalSettingsValueByKey("cardKungfuRequireLevel")

    local JiangHuJiShowLevel = GetGlobalSettingsValueByKey("UserNovelShowLevel")

    if playerLevel < upgradeSkillLevel then
        UpgradeSkillButtonView:enableBrightnessDecay(0.4)
        UpgradeSkillButtonView:setEnable(false)
        UpgradeSkillLabel:setHide(false)
        UpgradeSkillLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,upgradeSkillLevel) )
    else
        UpgradeSkillButtonView:disableBrightnessDecay()
        UpgradeSkillButtonView:setEnable(true)
        UpgradeSkillLabel:setHide(true)
    end

    if playerLevel < heroAwaken then
        HeroAwakenButtonView:enableBrightnessDecay(0.4)
        -- HeroAwakenButtonView:setEnable(false)
        HeroAwakenLabel:setHide(false)
        HeroAwakenLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,heroAwaken) )
    else
        HeroAwakenButtonView:disableBrightnessDecay()
        -- HeroAwakenButtonView:setEnable(true)
        HeroAwakenLabel:setHide(true)
    end

    if playerLevel < trainingLevel then
        HeroTrainingButtonView:enableBrightnessDecay(0.4)
        HeroTrainingButtonView:setEnable(false)
        HeroTrainingLabel:setHide(false)
        HeroTrainingLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,trainingLevel) )
    else
        HeroTrainingButtonView:disableBrightnessDecay()
        HeroTrainingButtonView:setEnable(true)
        HeroTrainingLabel:setHide(true)
    end
    
    if playerLevel < breakThroughLevel then
        HeroBreakThroughButtonView:enableBrightnessDecay(0.4)
        HeroBreakThroughButtonView:setEnable(false)
        HeroBreakThroughLabel:setHide(false)
        HeroBreakThroughLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,breakThroughLevel) )
    else
        HeroBreakThroughButtonView:disableBrightnessDecay()
        HeroBreakThroughButtonView:setEnable(true)
        HeroBreakThroughLabel:setHide(true)
    end
    
    if playerLevel < xinfaLevel then
        TrainXinfaButtonView:enableBrightnessDecay(0.4)
        TrainXinfaButtonView:setEnable(false)
        TrainXinfaLabel:setHide(false)
        TrainXinfaLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,xinfaLevel) )
    else
        TrainXinfaButtonView:disableBrightnessDecay()
        TrainXinfaButtonView:setEnable(true)
        TrainXinfaLabel:setHide(true)
    end
    
    if playerLevel < changeTypeLevel then
        ChangeTypeButtonView:enableBrightnessDecay(0.4)
        ChangeTypeButtonView:setEnable(false)
        ChangeTypeLabel:setHide(false)
        ChangeTypeLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,changeTypeLevel) )
    else
        ChangeTypeButtonView:disableBrightnessDecay()
        ChangeTypeButtonView:setEnable(true)
        ChangeTypeLabel:setHide(true)
    end

    if IsOpenPracticeInternalFunction() == false then
        PracticeInternalButtonView:setHide(true)
    else
        if playerLevel < CardKungfuRequireShowLevel then
            PracticeInternalButtonView:setHide(true)
        else
            PracticeInternalButtonView:setHide(false)
            if playerLevel < practiceInternalOpenLevel then
                PracticeInternalButtonView:enableBrightnessDecay(0.4)
                PracticeInternalButtonView:setEnable(false)
                PracticeInternalLabel:setHide(false)
                PracticeInternalLabel:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, practiceInternalOpenLevel))
            else
                PracticeInternalButtonView:disableBrightnessDecay()
                PracticeInternalButtonView:setEnable(true)
                PracticeInternalLabel:setHide(true)
            end
        end
    end

    if subChannelID == SUBCHANNEL_APP_MKH3 or subChannelID == SUBCHANNEL_ANDROID_MKH3 
    or subChannelID == SUBCHANNEL_APP_MKH1 or subChannelID == SUBCHANNEL_ANDROID_MKH1 
    or channelId == CHANNEL_APP_YN3 or channelId == CHANNEL_ANDROID_YN3 or channelId == CHANNEL_GOOGLE_ANDROID_YN3 then
        if playerLevel < JiangHuJiShowLevel then
            JiangHuJiButtonBView:setHide(true)
        else
            JiangHuJiButtonBView:setHide(false)
        end
    else
        JiangHuJiButtonBView:setHide(true)
    end

    buttonScrollView:setSize(buttonScrollView:getWidth(), buttonScrollView:getHeight())
    if gameBuildTemporalIdentifier >= 20210301 then
        verticalScrollViewIndicatorMinimumOffsetY = buttonScrollView:getHeight() - buttonScrollView:scrollViewGetBottomY()
    end
end

-- *************************************************
-- 向导部分
-- *************************************************

function AnimationOnShowEnd()
    StartGuideMode()
    StartNewGuideUpSkill()
    StartNewGuideSoulStone()

    StartLevelGuideMode()
end

GuideStep = 0
ClientEventData = nil

function StartGuideMode()
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        MainWindow:setEnable(true)
        return
    end
    IntoGuideMode()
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
    local guideMessage = ""
    local target = nil
    RookieGuideRegisterGroup("HeroManagerWindow")
    if GuideStep == GUIDE_EDIT_TEAM then
        PlayVoicePrompt(3,5,MainWindow) -- 点击编辑队伍，可以将新武侠布置上阵参与战斗
        --编辑队伍向导相关
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(EditTeamButton)
        RookieGuideShowMaskMode1(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        guideMessage = GetMultiLang("ml_Guide&&2_HeroManagerWindow_EditTeamButton")
    elseif GuideStep == GUIDE_BATTLE_SECOND then
        local guideMessage = ""
        guideMessage = GetMultiLang("ml_Guide&&guide_goto_battle")
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( guideMessage )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_GUIDE_DOCK_HOMEBTN, bis, "Dock")
    elseif GuideStep == GUIDE_UPGRADE_HERO then
        --升星进阶相关
        XCLOG("PlayVoicePrompt 6 2:")
        PlayVoicePrompt(6,2,MainWindow) -- 萌主，武侠升星进阶才是王道哦
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(UpgradeHeroButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideSetMode4Target( UpgradeHeroButton, false )
        RookieGuideShowFingerTip(tcx, ty)
    end
    RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
    RookieGuideUpLoadTopPanelContent()
end




function StartNewGuideUpSkill()
--[[
    GetNewGuideStep()
    if NewGuideStep ~= NEW_GUIDE_UP_SKILL and NewGuideStep ~= NEW_GUIDE_SOUL_STONE then
        return
    end
    IntoNewGuideMode()
]]
end

function StartNewGuideSoulStone()
    GetNewGuideStep()
    XCLOG("NEW_GUIDE_SOUL_STONE  : " .. tostring(NEW_GUIDE_SOUL_STONE))
    XCLOG("NewGuideStep  : " .. tostring(NewGuideStep))

    if NewGuideStep ~= NEW_GUIDE_SOUL_STONE then
        return
    end
    IntoNewGuideMode()

end



NewGuideStep = nil
function GetNewGuideStep()

    NewGuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.newGuide then
        NewGuideStep = ClientEventData.newGuide
    else
        ClientEventData.newGuide = 0
    end

    XCLOG("clientEventJson : " .. tostring(clientEventJson))

end

function IntoNewGuideMode()

    RookieGuideRegisterGroup("HeroManagerWindow")

--[[
    if (NewGuideStep == NEW_GUIDE_UP_SKILL) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(UpgradeSkillButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    else
]]
    

    XCLOG("IntoNewGuideMode  NEW_GUIDE_SOUL_STONE : " .. tostring(NEW_GUIDE_SOUL_STONE))
    if NewGuideStep == NEW_GUIDE_SOUL_STONE then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(TrainXinfaButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    end
end

function RequestBackEndToRecordNewGuideStep()
    if NewGuideStep == NEW_GUIDE_SOUL_STONE then

        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end




function StartLevelGuideMode()
    GetLevelGuideData()

    InLevelGuideMode()

end


LevelGuideData = nil
function GetLevelGuideData()

    LevelGuideData = {}
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.levelGuide then
        LevelGuideData = ClientEventData.levelGuide
    end

end


function InLevelGuideMode()

    XCLOG("LEVEL_GUIDE_TYPE_HERO_TRAINING : " .. tostring(LEVEL_GUIDE_TYPE_HERO_TRAINING))
    XCLOG("LevelGuideData : " .. tostring(json4lua_encode(LevelGuideData)))

    if (LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] == 1) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroTrainingButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] == 1) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(HeroBreakThroughButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
        
    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == 1) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(UpgradeSkillButtonView)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    end

end




function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 2 then
        ClearRookieGuideMask()
        ClientEventData.levelGuide = LevelGuideData
        local obj = {}
        obj.levelGuide = ClientEventData.levelGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, LevelGuideType .. LevelGuideData[LevelGuideType]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)

        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end




