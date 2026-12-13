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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
ActivityID = nil
ActivityConfigData = nil
PayData = nil
HighProResID = "xinyuebuqun4"
RenderScale_type2 = 0.54
IsFree = false
PriceHasRendered = false
SeniorCallCost = 0
StartCallTime = 8
CurChannel          = ""

FONT_TYPE = "Default-24"
FONT_SIZE = 24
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
    ConfigUserCardInfo()
    CoifigCardShopInfo()
    ConfigCallingPrice()
    ConfigActivityData()
    ConfigProfileImage()
    ConfigWindowStatus()
    GetActivityData()
end

function onHide()
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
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
    end
end

function InitViewTarget()
    LeftPartView        = MainWindow_LeftPart
	RightPartView       = MainWindow_RightPart
    ActiityDes          = MainWindow_RightPart_ActiityDes
    RuleInfo            = MainWindow_RightPart_RuleInfo
    PayHint             = MainWindow_RightPart_PayHint
    CallCountHint       = MainWindow_RightPart_CallCountHint
    CallCountLabel      = MainWindow_RightPart_CallCountLabel
    HighProfileView     = MainWindow_RightPart_HighCallView_ProfileView
    HighProfileIcon     = MainWindow_RightPart_HighCallView_ProfileView_HighProfileIcon
    CallButtonView      = MainWindow_RightPart_HighCallView_CallButtonView
    CallButton          = MainWindow_RightPart_HighCallView_CallButtonView_CallButton
    FreeTime            = MainWindow_RightPart_HighCallView_FreeTime
    PriceView           = MainWindow_RightPart_HighCallView_PriceView
    PrePrice            = MainWindow_RightPart_HighCallView_PriceView_PrePrice
    Price               = MainWindow_RightPart_HighCallView_PriceView_Price
    TimerLabel          = MainWindow_RightPart_TimerLabel
    PayValue            = MainWindow_RightPart_PayValue
    if IsYNPlatformChannel() then
        PayValue:setX(155)
    elseif CurChannel == CHANNEL_ANDROID_ENUS or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel ==  CHANNEL_WIN_PHONE_8_AU  then
        PayValue:setX(195)
    end
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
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

function ConfigCallingPrice()
    if PriceHasRendered == false then
        SeniorCallCost = GetGlobalSettingsValueByKey("seniorCallCost")
    end
    PrePrice:setText(SeniorCallCost)
    Price:setText(roundNumber(SeniorCallCost*0.1))
    PriceHasRendered = true
end

function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData = json4lua_decode(userCardJson)
end

function CoifigCardShopInfo()
    local cardShopJson = DataCenterGetUserArchiveObjectString("UserArchive&&card_shop")
    CardShopData = {}
    if cardShopJson ~= nil then
        CardShopData = json4lua_decode(cardShopJson)
    else
        CardShopData.seniorTime = 0
        CardShopData.juniorTime = 0
        CardShopData.count = 10
        CardShopData.sum = 0
    end
end

function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
    ActiityDes:rtClear()
    ActiityDes:rtAppendText( ActivityConfigData.content, "Default-24", 24, FONT_COLOR_WHITE )
    RuleInfo:rtClear()
    RuleInfo:rtAppendText( GetMultiLang2("ml_DiscountCallingWindow&&rule_info",3,ActivityConfigData.rewards[1].num,GetMultiLang("ml_GeneralLang&&money_unit"),ActivityConfigData.rewards[1].days), "Default-24", 24, FONT_COLOR_TOOTH_WHITE )
    CallCountHint:setText(GetMultiLang("ml_DiscountCallingWindow&&called_count"))
    CallButton:setText( GetMultiLang("ml_ShowActivityHeroWindow&&call_hero") )
    PayValue:setText(ActivityConfigData.rewards[1].num)
end

function ConfigProfileImage()
    local highImageSrc = "png/role/" .. RoleResIDFilter(HighProResID) .. "/portrait/" .. "1.png"
    thisGroup:RetainDynamicImage(highImageSrc)
    HighProfileIcon:setImage(highImageSrc)
    local highProfileData = {}
    local highProfileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HighProResID) )
    if highProfileJson ~= nil then
        highProfileData = json4lua_decode(highProfileJson)
        HighProfileIcon:setSize( highProfileData.width * RenderScale_type2,highProfileData.height * RenderScale_type2 )
        HighProfileIcon:setX( HighProfileView:getX() - math.abs(highProfileData.x_offset * RenderScale_type2) - 50 )
        HighProfileIcon:setY( -10 )
    end
end

function GetActivityData()
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "User.getPayActivityData"
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetPayActivityData", 1)
end

function OnGetPayActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            PayData = CallBackData.pay_activity[ActivityID]
            if PayData.num == nil then
                PayData.num = 0
            end
        else
            PayData = {}
            PayData.rewards = {}
            PayData.num = 0
        end
        RefreshActivityInfo()
        InitTimer()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function InitTimer()
    onCallingTimerCallBack()
    if CallingTimer == nil then
        CallingTimer = thisGroup:StoneTimerRegisterCallBack("onCallingTimerCallBack", 1, true)
        StoneTimerEnableTimer(CallingTimer)
    end
end

function onCallingTimerCallBack(ft)
    local severTime = DataCenterGetServerTime()
    local currentDayTimeStamp = getCustomizedDayStartTimeStampUTC8(severTime)
    local leftTime = currentDayTimeStamp + StartCallTime * 3600 - severTime
    if leftTime < 0 then
        TimerLabel:setHide(true)
        StoneTimerDisableTimer(CallingTimer)
        CallingTimer = nil
        RefreshActivityInfo()
        XCLOG("onCallingTimerCallBack")
    else
        TimerLabel:setHide(false)
        TimerLabel:setText(GetMultiLang2("ml_DiscountCallingWindow&&call_time_left", 1, FormatDuration(leftTime)))
        CallButtonView:enableBrightnessDecay(0.3)
        CallButtonView:setEnable(false)
    end
end

function RefreshActivityInfo()
    local severTime = DataCenterGetServerTime()
    local currentDayTimeStamp = getCustomizedDayStartTimeStampUTC8(severTime)

    if severTime < tonumber(ActivityConfigData.endTime) then
        local status = PayData.rewards[tostring(currentDayTimeStamp)]
        if status ~= nil then
            if status == 1 then
                PayHint:setText(GetMultiLang("ml_DiscountCallingWindow&&has_payed"))
                PayHint:setColor(FONT_COLOR_GREEN)
                CallButtonView:disableBrightnessDecay()
                CallButtonView:setEnable(true)
            elseif status == 2 then
                PayHint:setText(GetMultiLang("ml_DiscountCallingWindow&&has_called"))
                PayHint:setColor(FONT_COLOR_YELLOW)
                CallButtonView:enableBrightnessDecay(0.3)
                CallButtonView:setEnable(false)
            end
        else
            PayHint:setText(GetMultiLang("ml_DiscountCallingWindow&&no_pay"))
            PayHint:setColor(FONT_COLOR_YELLOW)
            CallButtonView:enableBrightnessDecay(0.3)
            CallButtonView:setEnable(false)
        end
        local callCount = 0
        for key in pairs(PayData.rewards) do
            if PayData.rewards[key] == 2 then
                callCount = callCount + 1
            end
        end
        CallCountLabel:setText(callCount)
        if callCount >= ActivityConfigData.rewards[1].days and ActivityConfigData.rewards[1].freeTimes > PayData.num then
            FreeTime:setHide(false)
            PriceView:setHide(true)
            CallButtonView:disableBrightnessDecay()
            CallButtonView:setEnable(true)
            IsFree = true
        else
            FreeTime:setHide(true)
            PriceView:setHide(false)
            IsFree = false
        end
        CallCountHint:setHide(false)
        CallCountLabel:setHide(false)
    else
        PayHint:setText(GetMultiLang("ml_ExchangeGoodsWindow&&out_date"))
        PayHint:setColor(FONT_COLOR_RED)
        CallCountHint:setHide(true)
        CallCountLabel:setHide(true)
        CallButtonView:enableBrightnessDecay(0.3)
        CallButtonView:setEnable(false)
    end
end

function onPayBtnClicked( self )
    showWindow("RechargeWindow",true,true)
end

function onHandleHigherCall( s )
    local CoinJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
    CoinValue = json4lua_decode(CoinJson)
    if roundNumber(SeniorCallCost*0.1) > CoinValue and IsFree == false then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        --英雄召唤
        local callingType = nil
        if IsFree then
            callingType = 1
        else
            callingType = 0
        end
        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Activity.paySeniorCall"
        DataTable[2] = {ActivityID,callingType}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestHeroCallingCallback", 1)
        SendCallingType( "higher" )
    end
end

function OnRequestHeroCallingCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateUserCardForDataCenter()
        
        local heroBos = ByteArrayOutputStream()
        if CalledHeroData["card"] ~= nil then
            heroBos:writeUTF8( tostring( CalledHeroData["card"].id ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_HEROID, heroBis, "HeroCallingWindow")
        else
            heroBos:writeUTF8( tostring( CalledHeroData["cardId"] ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_CARDID, heroBis, "HeroCallingWindow")
        end
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "NewHeroIntroWindow")
        end
        showWindow("HeroCallingWindow",true,true)
    else
        ShowErrorCodeMessage(ec)
    end
end

function UpdateUserCardForDataCenter()
    if CalledHeroData["card"] ~= nil then
        UserCardData[ tostring( CalledHeroData["card"].id ) ] = CalledHeroData["card"]
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    end
    if CalledHeroData.count ~= nil then
        CardShopData.count = CalledHeroData.count
    end

    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
end

function SendCallingType( type )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CALLING_HERO_TYPE, bis, "HeroCallingWindow")
end

function showWindow(windowName,showBlack,addToStack)
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGotoRecharge(self)
    showWindow("RechargeWindow",true,true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















