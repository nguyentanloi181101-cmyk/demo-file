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
LeftFreeCount = 0
TotalFreeCount = 0
HuntCost = 0
GiftsPool = nil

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
    MainWindow:setEnable(true)
    FBAdsOnShow()
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigSettingData()
    ConfigHuntData()
    ConfigTreasureData()
    ConfigWindowStatus()
    RefreshHuntStatus()
end

function onHide()
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
    FBAdsOnLoad()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    thisGroup:addListener("Network")
    thisGroup:addListenerMsgRange(EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED, EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED)
    thisGroup:addListenerMsgRange(EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED, EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED)    
    thisGroup:addListenerMsgRange(EVENT_SET_PAYACTIVITY_TYPE, EVENT_SET_PAYACTIVITY_TYPE)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    XCLOG("ok in treasurehuntwindow onEvent...");
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in treasurehuntwindow onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in treasurehuntwindow onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)        
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    FreeHint = MainWindow_RightPart_DigView_FreeHint
    OneDigCostView = MainWindow_RightPart_DigView_OneDigCostView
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

function ConfigSettingData()
    TotalFreeCount = GetGlobalSettingsByKey("lotteryFreeCount")
    HuntCost = GetGlobalSettingsByKey("lotteryCost")
end

function ConfigHuntData()
    local HuntCount = 0
    HuntCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&lotteryCount")
    if HuntCountJson ~= nil then
        HuntCount = json4lua_decode(HuntCountJson)
    end
    LeftFreeCount = TotalFreeCount - HuntCount
end

function ConfigTreasureData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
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
    if GiftsPool == nil then
        GiftsPool = {}
        for i,currentGift in ipairs(ActivityConfigData.rewards) do
            local obj = {}
            obj.id = currentGift.itemId
            obj.value = currentGift.count
            table.insert(GiftsPool,obj)
        end
    end
end

function ConfigWindowStatus()
    MainWindow_LeftPart_DescriptionInfo:setText(ActivityConfigData.title)
    MainWindow_RightPart_Des:rtClear()
    MainWindow_RightPart_Des:rtAppendText( ActivityConfigData.content, "Default-24", 24, FONT_COLOR_WHITE, "" )
    MainWindow_RightPart_DigView_OneDigCostView_Count:setText(HuntCost)
    MainWindow_RightPart_DigView_TenDigCostView_Count:setText(HuntCost * 10)
end

function RefreshHuntStatus()
    if LeftFreeCount > 0 then
        FreeHint:setHide(false)
        OneDigCostView:setHide(true)
    else
        FreeHint:setHide(true)
        OneDigCostView:setHide(false)
    end
    FreeHint:setText( GetMultiLang2("ml_GeneralLang&&free_times", 2, LeftFreeCount, TotalFreeCount) )
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function GetItemBaseById( id, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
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

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function OnHuntTreasure(self)
    local severTime = DataCenterGetServerTime()
    if severTime >= tonumber(ActivityConfigData.endTime) then
        ShowFloatMessage(GetMultiLang("ml_ExchangeGoodsWindow&&out_date"),1)
        return
    end
    local count = 1
    local tag = self:getTag()
    if tag == "OneDigButton" then
        count = 1
    else
        count = 10
    end
    local coinValue = 0
    local coinJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
    if coinJson ~= nil then
        coinValue = json4lua_decode(coinJson)
    end
    if count == 1 and LeftFreeCount > 0 then
        RequestTreasureHunt(count)
    elseif coinValue < count*HuntCost then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        RequestTreasureHunt(count)
    end
end

function OnGotoRecharge(self)
    showWindow("RechargeWindow",true,true)
end

function RequestTreasureHunt( type )
    local huntType = 1
    if type > 1 then
        huntType = 2
    end
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.lotteryActivity"
    DataTable[2] = { ActivityID,huntType }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end

function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        LeftFreeCount = TotalFreeCount - callBackData.lotteryCount
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&lotteryCount", json4lua_encode(callBackData.lotteryCount))
        RefreshHuntStatus()

        local rewardsTable = {}
        for i,currentObj in pairs(callBackData.rewards) do
            local obj = {}
            obj.id = currentObj.itemId
            obj.value = currentObj.count
            table.insert(rewardsTable,obj)
        end
        local rewardsTableJson = json4lua_encode(rewardsTable)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardsTableJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        
        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnPreviewAllItems(self)
    local rewardsTableJson = json4lua_encode(GiftsPool)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( GetMultiLang("ml_GeneralLang&&preview_gifts") )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_REWARDS_TITLE, bis, "ShowRewardsWindow")
    
    bos = ByteArrayOutputStream()
    bos:writeUTF8( rewardsTableJson )
    bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_TABLE_NO_SORT, nil, "ShowRewardsWindow")
    sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
end

-- *************************************************
-- onEvent Functions
-- *************************************************





-- ************************************************************************************************************************************
-- FB Ads Service 
-- ************************************************************************************************************************************

function FBAdsCustomInit()
    FBAdsSetFBAdsServiceID(FBADsServiceID_ActivityDig)
    FBAdsSetServiceEnable(FBADsServiceID_ActivityDig, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_ActivityDig, "png/ui/extras/facebookAdsButtons/Rut_thuong/hammer_ads.png", "png/ui/extras/facebookAdsButtons/Rut_thuong/hammer_ads_on.png")
    FBAdsSetAnimatingDriverControl(MainWindow)
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_ActivityDig, 
        MainWindow_RightPart_FBAdsDigView_CountDown, 
        MainWindow_RightPart_FBAdsDigView_CountDown_H0, 
        MainWindow_RightPart_FBAdsDigView_CountDown_H1, 
        MainWindow_RightPart_FBAdsDigView_CountDown_M0, 
        MainWindow_RightPart_FBAdsDigView_CountDown_M1, 
        MainWindow_RightPart_FBAdsDigView_CountDown_S0, 
        MainWindow_RightPart_FBAdsDigView_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_ActivityDig, MainWindow_RightPart_FBAdsDigView_2)
    FBAdsSetServiceCallingFunction(FBADsServiceID_ActivityDig, FBAds_RequestTreasureHunt)

    if FBAdsIsEnabled(FBADsServiceID_ActivityDig) then
        MainWindow_RightPart_DigView:setX(MainWindow_RightPart_DigView:getX() - 85)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_ActivityDig, true)
    end
end

function FBAds_RequestTreasureHunt()
    -- ten dig
    local huntType = 2
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.lotteryActivity"
    DataTable[2] = {ActivityID, huntType, 1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "FBAds_RequestTreasureHunt Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "FBAds_OnRequestCallback", 1)
end

function FBAds_OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        LeftFreeCount = TotalFreeCount - callBackData.lotteryCount
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&lotteryCount", json4lua_encode(callBackData.lotteryCount))
        RefreshHuntStatus()

        local rewardsTable = {}
        for i,currentObj in pairs(callBackData.rewards) do
            local obj = {}
            obj.id = currentObj.itemId
            obj.value = currentObj.count
            table.insert(rewardsTable,obj)
        end

        FBAdsModifyStateData(FBADsServiceID_ActivityDig)
        FBAdsEnableTimer()

        local rewardsTableJson = json4lua_encode(rewardsTable)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardsTableJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")        
        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end










