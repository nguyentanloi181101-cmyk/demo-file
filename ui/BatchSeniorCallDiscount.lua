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
ProgressData = {} -- 已经充值的数据


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    sendEvent(EVENT_SHOW_DOCK, nil, "UIMainFrame", true)
    sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame" , true)
    ConfigUserCardInfo()
    CoifigCardShopInfo()
    GetPayActivityData()
    ConfigPlayerInfo()

  	-- InitActivityView()
    
    -- GeneralInitialization()
end

function onHide()
    
end

function onLoad()
	TenProfileIcon      = MainWindow_TenCallView_ProfileView_TenProfileIcon
    TenProfileView      = MainWindow_TenCallView_ProfileView
    TenPrice            = MainWindow_TenCallView_Price
    TenPriceIcon        = MainWindow_TenCallView_PriceIcon
    TenBtnLabel         = MainWindow_TenCallView_BtnLabel
    TenTipView          = MainWindow_TenCallView_TipView
    TenPieceView        = MainWindow_TenCallView_TipView_PieceView
    TenTipTime          = MainWindow_TenCallView_TipView_TipTime
    ReceiveCard         = MainWindow_ReceiveCard
    TenBtnLabel:setText(GetMultiLang("ml_CallHeroWindow&&ten_calls"))
    ReceiveCard:setText(GetMultiLang("ml_VipWeeklyGifts&&ReceiveCard"))
    TenProResID             = "xinyuebuqun4"
    RenderScale_type3       = 0.54
    local newResId = RoleResIDFilter(TenProResID)
    local tenImageSrc = "png/role/" .. newResId .. "/portrait/" .. "1.png"
    local Xoffset = 0
    if newResId == TenProResID then
        Xoffset = 50
    else
        Xoffset = 25
    end
    thisGroup:RetainDynamicImage(tenImageSrc)
    TenProfileIcon:setImage(tenImageSrc)
    local tenProfileData = {}
    local tenProfileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. newResId )
    if tenProfileJson ~= nil then
        tenProfileData = json4lua_decode(tenProfileJson)
        TenProfileIcon:setSize( tenProfileData.width * RenderScale_type3,tenProfileData.height * RenderScale_type3 )
        TenProfileIcon:setX( TenProfileView:getX() - math.abs(tenProfileData.x_offset * RenderScale_type3) - Xoffset )
        TenProfileIcon:setY( -45 )
    end
    
end

function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    end
end
CurrDay = 0
TenCallPiece = 0
function InitActivityView()
	XCLOG("OK SHOW InitActivityView ContinuousLoginActivityWindow.lua")
	RewardsButtons = {}
    ListPositionY = 0

    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    XCLOG("OK SHOW activityConfigJson" .. activityConfigJson)
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        XCLOG("ActivityID: " .. ActivityID)
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end

    XCLOG("OK SHOW ActivityConfigData" .. json4lua_encode(ActivityConfigData))
    TenCallPiece = GetGlobalSettingsValueByKey("seniorCallCost") * 10
    local Price = TenCallPiece * tonumber(ActivityConfigData.rewards[1]) 
    TenPrice:setText(""..Price)
    local currTime = DataCenterGetServerTime()/1
    local currDay0Time = tostring(getCustomizedDayStartTimeStampUTC8(currTime))
    local CurrDayCallNum
    XCLOG("Curr" .. currTime)
    XCLOG("ProgressData.sums " .. currDay0Time .. "  " .. json4lua_encode(ProgressData))
    if ProgressData.sums == nil or ProgressData.sums[""..currDay0Time] == nil then
        CurrDayCallNum = 0
    else
        CurrDayCallNum = ProgressData.sums[""..currDay0Time]
    end

    MainWindow_RightPart_Title:setText(ActivityConfigData.title)
    MainWindow_RightPart_RuleInfo:rtClear()
    MainWindow_RightPart_RuleInfo:rtAppendText( ActivityConfigData.content.."\n  ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    MainWindow_RightPart_RuleInfo:rtSetCenter(true)
    MainWindow_RightPart_DiscountInfo:rtClear()
    local Discount = 100 * tonumber(ActivityConfigData.rewards[1])
    MainWindow_RightPart_AllCallLabelView_AllCallLabel:setText(GetMultiLang("ml_VipWeeklyGifts&&AllCall"))
    MainWindow_RightPart_AllCallLabelView_AllCallLabel:setColor("FF00A4FF")
    local ImageStr = "png/ui/windows/VipWeeklyGifts/"..Discount..".png"
    thisGroup:RetainDynamicImage(ImageStr)
    MainWindow_RightPart_DiscountLabelView_Discountimage:setImage(ImageStr)
    MainWindow_RightPart_CurrTadayTenCallNum:setText(GetMultiLang2("ml_VipWeeklyGifts&&TodayTenCallCardNum",1,CurrDayCallNum))
    MainWindow_RightPart_ActivityInfo:setText(GetMultiLang("ml_VipWeeklyGifts&&CallCardActivityInfo"))
    MainWindow_RightPart_ActivityInfo:setColor("FF00A4FF")
    MainWindow_RightPart_DiscountInfo:rtAppendText(GetMultiLang2("ml_VipWeeklyGifts&&DiscountInfo",2,TenCallPiece,Price), "Default-24", 24, FONT_COLOR_WHITE, "" )
end

--返回上一个Window
function OnGoBackButtonPressed(self)
	local bos = ByteArrayOutputStream()
    bos:writeUTF8("HomeWindow")
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnShowAllVipGifts()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    XCLOG("OK SHOW activityConfigJson" .. activityConfigJson)
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    local SendCardData = 1
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.type == "33" then
            SendCardData = currentActivity
            break
        end
    end

    local groupName = "BatchSeniorCallSendCard"
    local group = UI:FindGroup(groupName)
    if group == nil then
        group = UI:LoadFromXml("ui/" .. groupName .. ".xml")
    end

    local idBos = ByteArrayOutputStream()
    idBos:writeUTF8( SendCardData.id )
    local idBis = OutputStreamToInputStream( idBos )
    sendEvent( EVENT_SET_PAYACTIVITY_TYPE, idBis, groupName)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( groupName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    
    
end

--获取充值数据
function GetPayActivityData()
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
        XCLOG("OnGetPayActivityData dataJson: " .. dataJson.."   " .. ActivityID)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
            ProgressData.sums = {}
        end
        InitActivityView()
    else
        ShowErrorCodeMessage(ec)
    end
end

-- function OnTenCallsButtonClicked()
--     local bos = ByteArrayOutputStream()
--     bos:writeUTF8("CallHeroWindow")
--     bos:writeBool( false )
--     bos:writeBool( true )
--     local bis = OutputStreamToInputStream( bos )
--     sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
-- end

function OnTenCallsButtonClicked( s )
    local Price = TenCallPiece * tonumber(ActivityConfigData.rewards[1])
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif Price > PlayerInfo.coin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        SendCallingType( "tenCalls" )

        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.batchSeniorCall"
        DataTable[2] = {1}
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnTenCallsCallback", 1)
    end
   --  local group = UI:FindGroup("CallHeroWindow")
   --  if group == nil then
   --      group = UI:LoadFromXml("ui/CallHeroWindow.xml")
   --  end
   -- local bos = ByteArrayOutputStream()
   --  local bis = OutputStreamToInputStream(bos)
   --  sendEvent(EVENT_TEN_CALLS_HERO, bis, "CallHeroWindow", true)
end

function OnTenCallsCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateTenCallsForDataCenter()
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "ShowNewHerosWindow")
        end
        
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroCallingWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        ShowErrorCodeMessage(ec)
    end
end
function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData = json4lua_decode(userCardJson)
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end
end

function UpdateTenCallsForDataCenter()
    local cardData      = CalledHeroData.cards
    local purpleCount   = 0
    local orangeCount   = 0
    for key in pairs(cardData) do
        UserCardData[ key ] = cardData[key]
        local quality = GetCardBaseInfoById(cardData[key]["cardId"],"talent")
        local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(quality)
        if qualityType == CARD_QUALITY_TYPE_PURPLE then
            purpleCount = purpleCount + 1
        elseif qualityType == CARD_QUALITY_TYPE_ORANGE then
            orangeCount = orangeCount + 1
        end
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    
    if purpleCount > 0 or orangeCount > 0 then
        UpdateOpenServiceCalling(purpleCount,orangeCount)
    end
    
    CardShopData.count = CalledHeroData.count
    CardShopData.sum = CardShopData.sum + 11
    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
    
    local tenCallsJson = json4lua_encode(CalledHeroData.cardIds)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tenCallsJson )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_TEN_CALLS_HERO_ID, bis, "ShowNewHerosWindow")
end

function GetCardCapacity()
    local capacityCount = GetGlobalSettingsByKey("cardBoxCapacity").value + PlayerInfo.cardBoxLevel * GetGlobalSettingsByKey("cardBoxAddNumPreLevel").value
    return capacityCount
end
function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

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
function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end
function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function SendCallingType( type )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CALLING_HERO_TYPE, bis, "HeroCallingWindow")
end

function UpdateUserCardForDataCenter()
    if CalledHeroData["card"] ~= nil then
        UserCardData[ tostring( CalledHeroData["card"].id ) ] = CalledHeroData["card"]
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    end
    
    if CalledHeroData.seniorTime ~= nil then
        CardShopData.seniorTime = CalledHeroData.seniorTime
        CardShopData.sum = CardShopData.sum + 1
        SetWeakGuideFlag()
    end
    if CalledHeroData.juniorTime ~= nil then
        CardShopData.juniorTime = CalledHeroData.juniorTime
    end
    if CalledHeroData.count ~= nil then
        CardShopData.count = CalledHeroData.count
    end

    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
end

function UpdateOpenServiceCalling(purpleCount, OrangeCount)
    ProgressData                = {}
    local progressJson          = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&kaifu_card")
    if progressJson ~= nil then
        ProgressData            = json4lua_decode(progressJson)
    else
        ProgressData.rewards    = {}
        ProgressData.count      = {}
        ProgressData.count["1"] = 0
        ProgressData.count["2"] = 0
    end
    ProgressData.count["1"]     = ProgressData.count["1"] + purpleCount
    ProgressData.count["2"]     = ProgressData.count["2"] + OrangeCount
    DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_card", json4lua_encode(ProgressData))
    sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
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
    -- CountHint:setText( GetMultiLang2("ml_CallHeroWindow&&count_hint", 1, CardShopData.count) )
end
function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end
function crackCard()
    ShowWindow("PieceShopWindow")
end
function onAddCardBoxCapacity()
    ShowWindow("AllHerosWindow")
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end


function ShowWindow( windowName )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end









