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
LeftPartView        = nil
RightPartView       = nil
LeftPartPositionX   = nil
RightPartPositionX  = nil
ActivityID          = nil
ActivityConfigData  = nil
HasRendered         = false
ParticleFXView      = nil
PotViewTable        = {}
DelayId             = nil
HammerCount         = 0
BuyHammerCount      = 0
PlayerCoin          = 0
ChoosePos           = 0
BreakPos            = {}
HasGotData          = false
Mod1                = 0
Mod2                = 0
BuyCount            = 0
GotId               = nil
GotCount            = 0

FONT_TYPE = "Default-22"
FONT_SIZE = 22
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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigGameInfo()
    ConfigPlayerInfo()
    ConfigActivityData()
    ConfigWindowStatus()
    ConfigPotView()
    GetPayActivityData()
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
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        HasRendered = false
        HasGotData  = false
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function InitViewTarget()
    LeftPartView    = MainWindow_LeftPart
	RightPartView   = MainWindow_RightPart
    PotView         = MainWindow_RightPart_PotView
    ParticleFX      = MainWindow_RightPart_ParticleFX
    Timelabel       = MainWindow_RightPart_Timelabel
    StoryInfo       = MainWindow_RightPart_StoryInfo
    Countlabel      = MainWindow_RightPart_BuyHammerView_Countlabel
    HammerHintlabel = MainWindow_RightPart_BuyHammerView_hintlabel
    RuleInfoView    = MainWindow_RuleInfoView
    RuleTitle       = MainWindow_RuleInfoView_RuleTitle
    RuleInfo        = MainWindow_RuleInfoView_RuleInfo

    ParticleFXView  = MainWindow_RightPart_ParticleFX:addControl("ParticleView")
    ParticleFXView:setTag("pot")
    ParticleFXView:setPosition(62, 47)
    ParticleFXView:setHide(true)
    MainWindow_RightPart_ParticleFX:setRenderScale(0.655)
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
    cancelViewAnimation(DelayId)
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
    RuleInfoView:setHide(true)
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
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

function ConfigGameInfo()
    if HasRendered == false then
        local mod1Json       = GetGlobalSettingsValueByKey("buyHammerPriceMod1")
        if mod1Json ~= nil then
            Mod1             = json4lua_decode(mod1Json)
        end
        local mod2Json       = GetGlobalSettingsValueByKey("buyHammerPriceMod2")
        if mod2Json ~= nil then
            Mod2             = json4lua_decode(mod2Json)
        end
        local buyCountJson   = GetGlobalSettingsValueByKey("buyHammerCount")
        if buyCountJson ~= nil then
            BuyCount         = json4lua_decode(buyCountJson)
        end

        RuleTitle:setText(GetMultiLang("ml_HitPotWindow&&game_title"))
        RuleInfo:rtClear()
        RuleInfo:rtAppendText(GetMultiLang("ml_HitPotWindow&&game_rule"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
    end

    local hammerCountJson    = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&hammerCount")
    if hammerCountJson ~= nil then
        HammerCount          = json4lua_decode(hammerCountJson)
    end

    local buyHammerCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&buyHammerCount")
    if buyHammerCountJson ~= nil then
        BuyHammerCount       = json4lua_decode(buyHammerCountJson)
    end
end

function ConfigPlayerInfo()
    local playerCoinJson     = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
    if playerCoinJson ~= nil then
        PlayerCoin           = json4lua_decode(playerCoinJson)
    end
end

function ConfigActivityData()
    local activityConfigJson    = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData          = {}
    local activityData          = {}
    if activityConfigJson ~= nil then
        activityData            = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData  = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
    if HasRendered == false then
        Timelabel:setText(ActivityConfigData.title)
        DynamicConfigRichTextColor(StoryInfo, ActivityConfigData.content, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
        StoryInfo:rtAppendText( "\n" .. GetMultiLang("ml_HitPotWindow&&target"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
        local itemName  = GetItemBaseInfoById(ActivityConfigData.specialItem, "name")
        local itemColor = GetItemBaseInfoById(ActivityConfigData.specialItem, "color")
        StoryInfo:rtAppendText( itemName, FONT_TYPE, FONT_SIZE, GetFontColorByQuality(itemColor), "" )
        HammerHintlabel:setText(GetMultiLang("ml_HitPotWindow&&own_hammer_count"))
    end
    Countlabel:setText(HammerCount)
end

function ConfigPotView()
    if HasRendered == true then
        return
    end
    PotView:deleteAllSubView()
    local index  = 1
    ItemWidth    = 98
    ItemHeight   = 100
    ItemPosX     = 0
    ItemPosY     = 0
    GapX         = 20
    GapY         = 10
    HasRendered  = true
    PotViewTable = {}
    for i=1, 12 do
        RenderPotItem(i)
        if index%4 == 0 then
            index = 1
            ItemPosX = 0
            ItemPosY = ItemPosY + ItemHeight + GapY
        else
            index = index + 1
            ItemPosX = ItemPosX + ItemWidth + GapX
        end
    end
end

function RenderPotItem(index)
    local baseView  = AddView( PotView, "baseView", ItemPosX, ItemPosY, ItemWidth, ItemHeight, false, false )
    AddImageView( baseView, "bottom", 0, ItemHeight - 34, ItemWidth, 34, false, false, false, "png/ui/windows/HitPotWindow/pot_base.png")
    local itemIcon  = AddImageView( baseView, "pot", 13, 6, 72, 72, false, false, false, "")
    local pot       = AddImageView( baseView, "pot", 5, 0, 88, 84, false, false, false, "png/ui/windows/HitPotWindow/pot.png")
    local potButton = AddButtonView( baseView, index, 0, 0, ItemWidth, ItemHeight, "OnPotClicked", "", 10, ffffff, false,nil,nil,nil,1)

    local obj       = {}
    obj.baseView    = baseView
    obj.itemIcon    = itemIcon
    obj.pot         = pot
    obj.potButton   = potButton
    table.insert(PotViewTable, obj)
end

function GetPayActivityData()
    if HasGotData == false then
        MainWindow:setEnable(false)
        HasGotData              = true
        local DataTable         = {}
        DataTable[1]            = "User.getPayActivityData"
        local paraTableJsonStr  = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetPayActivityData", 1)
    else
        RefreshPotStatus()
    end
end

function OnGetPayActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData      = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            if CallBackData.pay_activity[ActivityID].breakPos == nil then
                BreakPos            = {}
                BreakPos            = {0,0,0,0,0,0,0,0,0,0,0,0}
            else
                BreakPos            = CallBackData.pay_activity[ActivityID].breakPos
            end
        else
            BreakPos            = {}
            BreakPos            = {0,0,0,0,0,0,0,0,0,0,0,0}
        end
        RefreshPotStatus()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshPotStatus()
    local potViewObj    = nil
    local itemIcon      = nil
    local potView       = nil
    local potButton     = nil
    local iconURL       = nil
    for i, currentId in ipairs(BreakPos) do
        potViewObj      = PotViewTable[i]
        itemIcon        = potViewObj.itemIcon
        potView         = potViewObj.pot
        potButton       = potViewObj.potButton
        if tonumber(currentId) == 0 then
            potView:setHide(false)
            potButton:setHide(false)
            itemIcon:setHide(true)
        elseif tonumber(currentId) == -1 then
            potView:setHide(true)
            potButton:setHide(true)
            itemIcon:setHide(true)
        else
            potView:setHide(true)
            potButton:setHide(true)
            itemIcon:setHide(false)
            iconURL      = GetItemImageByID(currentId)
            thisGroup:RetainDynamicImage(iconURL)
            itemIcon:setImage(iconURL)
        end
    end
end

function OnPotClicked(self)
    ChoosePos                   = tonumber(self:getTag())
    if HammerCount > 0 then
        MainWindow:setEnable(false)
        local DataTable         = {}
        DataTable[1]            = "Activity.breakBottle"    
        DataTable[2]            = {ActivityID, ChoosePos}
        local paraTableJsonStr  = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnHitCallBack", 1)
    else
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HitPotWindow&&hammer_not_enough"), nil, nil, OnBuyHammer, nil )
    end
end

function OnHitCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson      = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData  = json4lua_decode(dataJson)
        GotId               = CallBackData.itemId
        GotCount            = CallBackData.count
        HammerCount         = HammerCount - 1
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&hammerCount", json4lua_encode(HammerCount))
        BreakPos[ChoosePos] = GotId
        ConfigWindowStatus()
        PlayerHitMovie()
        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
    else
        ShowErrorCodeMessage(ec)
    end
end

function PlayerHitMovie()
    local baseView  = PotViewTable[ChoosePos].baseView
    local potButton = PotViewTable[ChoosePos].potButton
    local targetX   = PotView:getX() + baseView:getX()
    local targetY   = PotView:getY() + baseView:getY()
    
    potButton:setHide(true)
    ParticleFX:setPosition(targetX, targetY)
    ParticleFXView:setHide(false)
    ParticleFXView:setParticleAciton("UI-zajiu")
    ParticleFXView:setParticleLoop(1)
    ParticleFXView:setParticleCallback("onPotParticlCallBack")

    cancelViewAnimation(DelayId)
    DelayId         = MainWindow:setDelayEvent(0.2, "GotoHidePotView", ChoosePos)
end

function GotoHidePotView( ft, c, ud )
    local potView   = PotViewTable[ud].pot
    potView:setHide(true)
end

function onPotParticlCallBack()
    MainWindow:setEnable(true)
    ParticleFXView:setHide(true)
    local index         = 1
    local messageKey    = ""
    local messageInfo   = ""
    local itemName      = ""
    local isTarget      = false
    if tonumber(GotId) ~= -1 then
        local itemIcon  = PotViewTable[ChoosePos].itemIcon
        local itemUrl   = GetItemImageByID(GotId)
        thisGroup:RetainDynamicImage(itemUrl)
        itemIcon:setImage(itemUrl)
        itemIcon:setHide(false)
        itemName        = GetItemBaseInfoById(GotId, "name")
        if tonumber(GotId) == tonumber(ActivityConfigData.specialItem) then
            index       = math.random(1, 2)
            messageKey  = "find_target_" .. index
            isTarget    = true
        else
            index       = math.random(1, 3)
            messageKey  = "other_reward_" .. index
        end
        messageInfo     = GetMultiLang2("ml_HitPotWindow&&" .. messageKey, 2, itemName, GotCount)
    else
        index           = math.random(1, 3)
        messageKey      = "nothing_in_pot_" .. index
        messageInfo     = GetMultiLang("ml_HitPotWindow&&" .. messageKey)
    end
    if isTarget == true then
        ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, nil, nil, false )
    else
        ShowFloatMessage(messageInfo, 1.5)
    end
end

function OnResetPot( self )
    MainWindow:setEnable(false)
    local DataTable         = {}
    DataTable[1]            = "Activity.restBottle"
    DataTable[2]            = {ActivityID}
    local paraTableJsonStr  = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnResetCallBack", 1)
end

function OnResetCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        BreakPos            = {0,0,0,0,0,0,0,0,0,0,0,0}
        RefreshPotStatus()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnBuyHammer( self )
    local needCoin          = Mod1 * BuyHammerCount + Mod2
    if needCoin > PlayerCoin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_HitPotWindow&&buy_hammer_hint", 2, needCoin, BuyCount), nil, nil, ConfirmBuyHammer, nil )
    end 
end

function ConfirmBuyHammer()
    MainWindow:setEnable(false)
    local DataTable         = {}
    DataTable[1]            = "Activity.buyHammer"
    DataTable[2]            = {ActivityID}
    local paraTableJsonStr  = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBuyHammerCallBack", 1)
end

function OnBuyHammerCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson      = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        BuyHammerCount      = BuyHammerCount + 1
        HammerCount         = HammerCount + BuyCount
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&hammerCount", json4lua_encode(HammerCount))
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&buyHammerCount", json4lua_encode(BuyHammerCount))
        ConfigWindowStatus()
        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
        ConfigPlayerInfo()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end
-- *************************************************
-- onEvent Functions
-- *************************************************

function OnCheckRuleInfo( self )
    RuleInfoView:setHide(false)
end

function OnHideRuleInfo( self )
    RuleInfoView:setHide(true)
end















