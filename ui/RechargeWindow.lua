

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

local USE_WEBPAY = false

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1
ComeFromSpecialUIGroupName = ""
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
ListData = nil
PlayerInfoData = nil
VipStripOldW = 338
CurVipLevel = 0
RightPartOldY = 0
RightPartOldH = 0
RightPartOldW = 0
ListViewOldH = 0
ListViewOldW = 0
TopViewHeight = 0
TopViewOldY = 0
PlayerLevel = nil
PlayerName  = nil 
PlayerUID   = nil
CurChannel  = ""
ACCESS_TOKEN = ""
XMWUSER_ID   = ""
CreditCard_Mode = true
UID_58play   = ""
CurrentSelectPaymentMode = nil
ZYFPurchaseView = nil
CurrentListItem = nil

RD2CoinUpdateTimer = nil
RD2CoinUpdateTimeIntervil = 10

CloseRechargeWindow = {CHANNEL_IOS_91,CHANNEL_IOS_TB,CHANNEL_IOS_PP,CHANNEL_IOS_HM,CHANNEL_IOS_KY,CHANNEL_IOS_IT,CHANNEL_IOS_XY,CHANNEL_IOS_I4,CHANNEL_ANYSDK,CHANNEL_ANDROID_360,CHANNEL_ANDROID_DK,CHANNEL_ANDROID_WYX
,CHANNEL_ANDROID_WYX2,CHANNEL_ANDROID_YYH,CHANNEL_ANDROID_BAIDU,CHANNEL_ANDROID_PPS,CHANNEL_ANDROID_49YOU,CHANNEL_ANDROID_YOUKU,CHANNEL_ANDROID_UMIPAY,CHANNEL_ANDROID_SNAIL,CHANNEL_ANDROID_TENCENT,CHANNEL_ANDROID_SINA,CHANNEL_ANDROID_UC
,CHANNEL_ANDROID_JODO,CHANNEL_ANDROID_JODO_2,CHANNEL_ANDROID_YL,CHANNEL_ANDROID_TENCENT2,CHANNEL_ANDROID_TENCENT3,CHANNEL_ANDROID_TENCENTY,CHANNEL_ANDROID_TUI,CHANNEL_ANDROID_91,CHANNEL_ANDROID_MI,CHANNEL_ANDROID_OPPO
,CHANNEL_ANDROID_DANGLE,CHANNEL_ANDROID_HUAWEI,CHANNEL_ANDROID_ANZHI,CHANNEL_ANDROID_JINLI,CHANNEL_ANDROID_4399,CHANNEL_ANDROID_MZW,CHANNEL_ANDROID_VIVO,CHANNEL_ANDROID_PIPAW,CHANNEL_ANDROID_MEIZU,CHANNEL_ANDROID_COOLPAD,CHANNEL_ANDROID_LENOVO
,CHANNEL_ANDROID_XMW,CHANNEL_ANDROID_SOUGOU,CHANNEL_ANDROID_U9,CHANNEL_ANDROID_58PAY,CHANNEL_ANDROID_PYW,CHANNEL_IOS_SF_185,CHANNEL_ANDROID_SF_185,CHANNEL_IOS_CN_DTJH,CHANNEL_IOS_EN_M50,CHANNEL_ANDROID_EN_M50,CHANNEL_IOS_CN_M50,CHANNEL_ANDROID_CN_M50} -- 关闭充值功能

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
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end

    CreditCard_Mode = true
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    InitListData()
    AddItemToList()
    InitData()
    InitView()
    CheckShowGetRewardIcon()
    GetPurchaseExtraInfo()
    AnimateOnShowInitialization()
    AnimationOnShow()
    InitButtons()
    if CurChannel == CHANNEL_ANDROID_TW or CurChannel == CHANNEL_ANDROID_TWLZ or CurChannel == CHANNEL_ANDROID_IPART_TW or CurChannel == CHANNEL_ANDROID_EN_M50 or
        CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_IOS_CN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 then
        TWPayView:setHide(false)
        ListView:setHide(true)
        if IsAndroidTWTypeW() == true then
            TWPayInfoHint1:setHide(false)
            TWPayInfoHint2:setHide(false)
        end
    else
        TWPayView:setHide(true)
        ListView:setHide(false)
    end

    if USE_WEBPAY == true then
        if subChannelID == "mkh3apple" or subChannelID == "mkh3android" then 
            TWPayView:setHide(false)
            ListView:setHide(true)
        end
    end

    ConfigMutliTxt()
    for k,v in pairs(CloseRechargeWindow) do
        if v == CurChannel then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_RechargeWindow&&payClosed"), nil, nil, onCloseClicked, nil, false)
            return
        end
    end
    if CurChannel == CHANNEL_IOS_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_3 then
        RD2CoinUpdateTimer = RegistTimerEvent(1, UpdateCoinTimer, nil)
        EnableTimer(RD2CoinUpdateTimer)
    end
end

function onCloseClicked( self )
    OnGoBackButtonPressed()
end

function ToBack()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function onHide()
    GetRewardBtnHide(true)
    DestoryWeiXinMDS()
    WaitingToGoBack = false
    -- DisableTimer(RD2CoinUpdateTimer)
    -- RD2CoinUpdateTimer = nil
end

local timeRun = 0
function UpdateCoinTimer()
    timeRun = timeRun + 1
    if timeRun < RD2CoinUpdateTimeIntervil then
        return
    end
    timeRun = 0
    if CurChannel == CHANNEL_IOS_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_3 then
        local requestData = {}
        requestData[1] = "User.payHeartBeat"
        local requestDataJsonStr = json4lua_encode( requestData )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "payHeartBeatCallBack", listIndex)
    end 
end

function payHeartBeatCallBack(event, is)
    -- body
end

function onLoad()
	GeneralInitialization()
    InitXmlAllText()
    SetFirstPayReward()
    CreatRechargeModes()

    if getPlatformToStr() == "Windows Phone 8" then
        if GetIsForAppStoreReview() == true then
            ToggleWindowsPhoneStorePayment(true)
        else
            ToggleWindowsPhoneStorePayment(false)
        end       
    end
end

function CreatRechargeModes()
    if RechargeModeChannels[CurChannel] ~= nil then
        CreateRechargeModeButtons( RechargeModeChannels[CurChannel] )
    end
end

function DestoryWeiXinMDS()
    local channelId = getChannel()
    if channelId == CHANNEL_ANDROID_WEIXIN then
        PlatformDestoryWeiXinMDS()
    end
end

function InitXmlAllText(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_RechargeWindow&&recharge"))
end

function GeneralInitialization()
    XCLOG("RechangeWindow  GeneralInitialization ")

    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    ListView = MainWindow_RightPart_ListView
    TWPayView = MainWindow_RightPart_TWPayView
    PayButton = MainWindow_RightPart_TWPayView_PayButton
    PayInfoLabel = MainWindow_RightPart_TWPayView_PayInfoLabel

    VIPInfoBg = MainWindow_RightPart_InfoBg
    VipStrip = MainWindow_RightPart_VipStrip
    LeftVipIconView = MainWindow_RightPart_LeftVipView
    RightVipIconView = MainWindow_RightPart_RightVipView
    VipPointLabel = MainWindow_RightPart_VipPointLabel
    VipInfoLabel = MainWindow_RightPart_VipInfoLabel

    GetRewardBtn = MainWindow_TopView_GetRewardBtn
    TitleImgButton = MainWindow_TopView_TitleImgButton
    TopView = MainWindow_TopView
    TWPayInfoHint1 = MainWindow_RightPart_TWPayView_TWPayInfoHint1
    TWPayInfoHint2 = MainWindow_RightPart_TWPayView_TWPayInfoHint2

    SwitchPayTypeButton = MainWindow_LeftPart_SwitchPayTypeButton
    PayButton58Play = MainWindow_LeftPart_PayButton58Play
    RechargeButtonView = MainWindow_RechargeTipzPannel_RechargeButtonView

    RewardImgs = {}
    RewardImgs[1] = MainWindow_TopView_RewardImg1
    RewardImgs[2] = MainWindow_TopView_RewardImg2
    RewardImgs[3] = MainWindow_TopView_RewardImg3
    RewardImgs[4] = MainWindow_TopView_RewardImg4
    RewardImgs[5] = MainWindow_TopView_RewardImg5

    RewardAction = {}
    RewardAction[1] = MainWindow_TopView_RewardAction1
    RewardAction[2] = MainWindow_TopView_RewardAction2
    RewardAction[3] = MainWindow_TopView_RewardAction3
    RewardAction[4] = MainWindow_TopView_RewardAction4
    RewardAction[5] = MainWindow_TopView_RewardAction5

    RewardCount = {}
    RewardCount[1] = MainWindow_TopView_RewardLabel1
    RewardCount[2] = MainWindow_TopView_RewardLabel2
    RewardCount[3] = MainWindow_TopView_RewardLabel3
    RewardCount[4] = MainWindow_TopView_RewardLabel4
    RewardCount[5] = MainWindow_TopView_RewardLabel5

    RewardBtns = {}
    RewardBtns[1] = MainWindow_TopView_RewardBtn1
    RewardBtns[2] = MainWindow_TopView_RewardBtn2
    RewardBtns[3] = MainWindow_TopView_RewardBtn3
    RewardBtns[4] = MainWindow_TopView_RewardBtn4
    RewardBtns[5] = MainWindow_TopView_RewardBtn5

	thisGroup:addListener("NetWork")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN, EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN)
    thisGroup:addListenerMsgRange(EVENT_RELOAD_GAME, EVENT_RELOAD_GAME)
    thisGroup:addListenerMsgRange(EVENT_NOTICE_TO_REFRESH_ACTIVITY, EVENT_NOTICE_TO_REFRESH_ACTIVITY)
    thisGroup:addListenerMsgRange(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PAYMENT_SUCCESS, EVENT_CHANNEL_PAYMENT_SUCCESS)
    thisGroup:addListenerMsgRange(EVENT_XMWPAY_WINDOW, EVENT_XMWPAY_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_XMWUSERID_WINDOW, EVENT_XMWUSERID_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_58PLAY_GET_USERID, EVENT_58PLAY_GET_USERID)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT, EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO, EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO)
    VIPButtonView = MainWindow_LeftPart_VipButton
    RightPartOldY = RightPartView:getY()
    RightPartOldH = RightPartView:getHeight()
    RightPartOldW = RightPartView:getWidth()
    ListViewOldH = ListView:getHeight()
    ListViewOldW = ListView:getWidth()
    TopViewOldY = TopView:getY()
    TopViewHeight = TopView:getHeight()
    SetLastVipLevel()
    CurChannel = getConfig("channel")
    TimerInitialization()
    InitMaxVipLevel()
end

MaxVipLevel = 0
function InitMaxVipLevel()
    local VipTableStr = DataCenterGetUserArchiveObjectString("user_vip")
    XCLOG("ON SHOW VipTableStr " .. VipTableStr)
    local VipTable = json4lua_decode(VipTableStr)
    local VipCont = 0
    for k,v in pairs(VipTable) do
        if tonumber(k) > MaxVipLevel then
            VipCont = VipCont + 1
        end
    end
    MaxVipLevel = VipCont
    XCLOG("ON SHOW MaxVipLevel " .. MaxVipLevel)
end

function ConfigMutliTxt( )
    PayButton:setText( GetMultiLang("ml_RechargeWindow&&payBtn") )
    PayInfoLabel:setText( GetMultiLang("ml_RechargeWindow&&payDes") )
    if GetIsForAppStoreReview() == true and CurChannel == CHANNEL_APP_YN then
        PayInfoLabel:setHide(true)
    end
    if GetIsForAppStoreReview() == true and CurChannel == CHANNEL_APP_YN2 then
        PayInfoLabel:setHide(true)
    end
    if GetIsForAppStoreReview() == true and CurChannel == CHANNEL_APP_YN3 and CurChannel == CHANNEL_APP_MKH then
        PayInfoLabel:setHide(true)
    end
end

function InitButtons()
    if CurChannel == CHANNEL_ANDROID_THAI then
        SwitchPayTypeButton:setHide(true)
        if CreditCard_Mode == false then
            SwitchPayTypeButton:setText("Credit Card")
        else
            SwitchPayTypeButton:setText("EazyToPay")
        end
    elseif CurChannel == CHANNEL_ANDROID_58PAY then
        if PlayerInfoData.level >= 10 then
            PayButton58Play:setHide(false)
        end
    end
end

function SetLastVipLevel()
    XCLOG("SetLastVipLevel")
    LastVipLevel = GetVipLevel()
    XCLOG("LastVipLevel: " .. tostring(LastVipLevel))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_RECORD_LAST_WINDOW then
        local windowName = is:readUTF8()
        if(windowName == "VipWindow") then
            return
        end
        LastWindowName = windowName
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( LastWindowName )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_2, bis, "VipWindow")
    elseif msgid == EVENT_RECORD_LAST_WINDOW_2 then
        local windowName = is:readUTF8()
        LastWindowName = windowName
    elseif msgid == EVENT_XMWPAY_WINDOW then
        local str = is:readUTF8()
        if (str ~= nil) then
            ACCESS_TOKEN = str
        end 
    elseif msgid == EVENT_XMWUSERID_WINDOW then
        local str = is:readUTF8()
        if (str ~= nil) then
            XMWUSER_ID = str
        end
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN then

        UpdateVipInfo()

    elseif msgid == EVENT_NOTICE_TO_REFRESH_ACTIVITY then
        CheckShowGetRewardIcon()
    
    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
    	
    	ComeFromSpecialUIGroupName = is:readUTF8()

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG("RechargeWindow:：EVENT_GAME_LOG_OUT")
        ChangeListSizeFlag = false
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_CHANNEL_PAYMENT_SUCCESS then
        XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS ")
        ShowGetCoinMsg()
        UpdateMonthCardView()
        RechardeFirstSuccess()
        CheckShowGetRewardIcon()
    elseif msgid == EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT then
        XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT ")
        if is:available() then
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT 1")
            local paymentAmount = is:readFloat()
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT 2")
            PaymentAmountTracking(paymentAmount)
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_CURRENCY_AMOUNT 3")
        end

        ShowGetCoinMsg()
        UpdateMonthCardView()
        RechardeFirstSuccess()
        CheckShowGetRewardIcon()

    elseif msgid == EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO then
        XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO ")
        if is:available() then
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO 1")
            local priceAmount = is:readFloat()
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO 2")
            local orderID = is:readUTF8()
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO 3")
            local productID = is:readUTF8()
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO 4")
            PaymentResultTracking(priceAmount, productID, orderID)
            XCLOG("RechargeWindow  EVENT_CHANNEL_PAYMENT_SUCCESS_WITH_DETAILED_INFO 5")
        end
        ShowGetCoinMsg()
        UpdateMonthCardView()
        RechardeFirstSuccess()
        CheckShowGetRewardIcon()
    elseif msgid == EVENT_58PLAY_GET_USERID then
        XCLOG("58play test EVENT_58PLAY_GET_USERID 1")
        if is:available() then
            XCLOG("58play test EVENT_58PLAY_GET_USERID 2")
            UID_58play = is:readUTF8()
        end
    elseif msgid == EVENT_RELOAD_GAME then
        XCLOG("onEvent EVENT_RELOAD_GAME ...... ")
        local group = UI:FindGroup("UIMainFrame")
        if group == nil then
            group = UI:LoadFromXml("ui/UIMainFrame.xml")
        end
        sendEvent( EVENT_RELOAD_GAME, nil, "UIMainFrame")
    end
end

function RechardeFirstSuccess()
    if ListViewCellTable == nil then
        return 
    end
    if CurrentSelectPayType == 0 then
        return
    end
    if ListViewCellTable[CurrentSelectPayType] == nil then
        return
    end
    if ListData[CurrentSelectPayType] == nil then
        return
    end
    --更新数据中心
    XCLOG("OK in RechardeFirstSuccess ... ")
    XCLOG("CurrentPayId..."..CurrentPayId)
    if CurrentPayId == "" then

    else
        local firstPayStage = GetDataFromDataCenterByKey("UserArchive&&user_activity&&data&&firstpay_stage")
        table.insert(firstPayStage,CurrentPayId)
        XCLOG("firstPayStage:"..json4lua_encode(firstPayStage))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&firstpay_stage" , json4lua_encode(firstPayStage))
    end
    --设置显示
    XCLOG("CurrentSelectPayType : " .. CurrentSelectPayType )
    if ListViewCellTable[CurrentSelectPayType].doubleImage~=nil then
        ListViewCellTable[CurrentSelectPayType].doubleImage:setHide(true)
        ListViewCellTable[CurrentSelectPayType].detailInclude:setText(ListData[CurrentSelectPayType].desc)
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

WindowWaitingToShow = nil
WaitingToGoBack = false
function OnHideTweenComplete( ft, c, ud )
	if WaitingToGoBack==true then
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
		WaitingToGoBack = false
		return
	end
    if WindowWaitingToShow~=nil then
    	local bos = ByteArrayOutputStream()
	    bos:writeUTF8( WindowWaitingToShow )
	    bos:writeBool( false )
	    bos:writeBool( true )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	    WindowWaitingToShow = nil
    end
end

function InitData()
    InitPlayerData()
    ResetPaymentType()
end

function ResetPaymentType()
    CurrentSelectPaymentMode = RechargeDefaultModes[CurChannel]
end

function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode( json )
end

function InitView()
    MainWindow:setEnable(true)
    UpdateVipInfo()
    UpdateMonthCardView()
end

--初始化数据
function InitListData()
    local tmpData = nil
    local json = ""
    if CurChannel == CHANNEL_ANDROID_THAI and CreditCard_Mode == false then
        json = DataCenterGetUserArchiveObjectString("UserArchive&&pay_easy2pay")
    else
        json = DataCenterGetUserArchiveObjectString("UserArchive&&pay_config")
    end
    XCLOG("json...data.."..tostring(json))
    if (json ~= nil) then
        XCLOG("json >>>>>> " .. json)
        tmpData = json4lua_decode(json)
    end
    if (tmpData == nil) then
        tmpData = {}
    end
    ListData = GetListData(tmpData)
end

--转成数组
function GetListData(data)
    XCLOG("GetListData.."..json4lua_encode(data))
    local tmpArr = {}
    for key, value in pairs(data) do
        value.id = key

        table.insert(tmpArr, value)
    end
    table.sort(tmpArr, SortFunc)
    XCLOG("tmpArr:"..json4lua_encode(tmpArr))
    return tmpArr
end

function SortFunc(a, b)
    return a.sortID < b.sortID
end

--添加数据到list
function AddItemToList()
    local listBgWidth = 531
    local listBgHeight = 104
    local gapX = 20
    local gapY = 5

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 54
    local itemOffsetY  = 0
    local xNum = 1

    ListView:deleteAllSubView()
    local arr = ListData -- ChangeArrData(data)
    local i = 1
    local j = 1
    local len = #arr
    for k=1, len do
        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, ListData[k])
        -- AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX
        j = j + 1
        if (j > xNum) then
            itemOffsetX = 54
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
    end
    ListView:setSize(ListView:getWidth(), ListView:getHeight())
end

MonthCardView = nil
MonthCardKey = nil
LastRefreshTime = nil
ListViewCellTable = {}
--添加一条数据到list
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)
    local aCell = {}
    XCLOG("AddOneItemData:"..json4lua_encode(data))
    local fontType = "Default-20"
    local levelFontSize = 20
    local descFontType = "Default-18"
    local descFontSize = 18
    local levelFontColor = "ffffffff"
    local infoFontColor = FONT_COLOR_YELLOW
    local heroItemWidth = 105
    local heroItemHeight = 105
    local heroIconOffX = 7
    local heroIconOffY = 40
    local ItemWidth = 85
    local ItemHeight = 85
    local channelId = getChannel()

    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end

    --父View
    local baseview = nil
    if (targetView ~= nil) then
        baseview = targetView
    else
        baseview = AddView( ListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    end

    --背景
    AddImageView(baseview, "bg", 1, 2,  531,  104, false, false, false, "png/ui/windows/VipWindow/vip_item_bg.png")
    if (key == nil) then
        return
    end
    AddLabelView(baseview, "title", 100, 14, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, data.title)
    AddImageView(baseview, "bg", 10, 12,  ItemWidth - 3,  ItemHeight - 2, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    AddImageView(baseview, "bg", 15, 17,  71,  71, false, false, false, "png/ui/windows/VipWindow/" .. data.icon)

    local labelTitle = nil
    local label1 = nil
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_ANDROID_EN_M50 then
        labelTitle = AddLabelView(baseview, "info", 100, 44, 40, 22, AlignLeft, descFontType, descFontSize, infoFontColor, false, GetMultiLang("ml_RechargeWindow&&include"))
        label1 = AddLabelView(baseview, "info2", 100, 65, 40, 22, AlignLeft, descFontType, descFontSize, levelFontColor, false, data.desc)
        aCell.detailInclude = label1
    else
        labelTitle = AddLabelView(baseview, "info", 100, 59, 40, 22, AlignLeft, descFontType, descFontSize, infoFontColor, false, GetMultiLang("ml_RechargeWindow&&include"))
        label1 = AddLabelView(baseview, "info2", 145, 59, 40, 22, AlignLeft, descFontType, descFontSize, levelFontColor, false, data.desc)
        aCell.detailInclude = label1
        if channelId == CHANNEL_IOS_IDN or channelId == CHANNEL_ANDROID_IDN then
            labelTitle:setY(49)
            label1:setX(100)
            label1:setY(65)
        end
    end
    
    local enableDay = nil
    if (data.monthCard ~= nil and data.monthCard == 1) then
        local curServerTime = DataCenterGetServerTime()
        LastRefreshTime = GetDataCenterInfoTool("UserArchive&&player_info", "monthCardTime")
        if (LastRefreshTime == nil or (LastRefreshTime ~= nil and LastRefreshTime < curServerTime)) then
            XCLOG("XXXXXXX")

            -- ChrisHoo for QINIANBT
            local monthCardTipKey = "ml_RechargeWindow&&monthCardTip"
            if (channelId == CHANNEL_APPSTORE_CN_QINIANBT or channelId == CHANNEL_ANDROID_CN_QINIANBT) and subChannelID ~= CHANNEL_ANDROID_TW_JWDZS then
                monthCardTipKey = "ml_RechargeWindow&&monthCardTip5000"
            end
            local label2 = AddLabelView(baseview, "info2", 145, 69, 40, 22, AlignLeft, descFontType, descFontSize, levelFontColor, false, GetMultiLang(monthCardTipKey))
            -- ChrisHoo for QINIANBT
            labelTitle:setY(49)
            label1:setY(49)
            label1:setX(160)
            if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_ANDROID_EN_M50 then
                label2:setX(100)
                label1:setY(49)
                label1:setX(185)
            end
            if channelId == CHANNEL_IOS_IDN or channelId == CHANNEL_ANDROID_IDN then
                label2:setX(100)
            end
            if channelId == CHANNEL_ANDROID_SF or channelId == CHANNEL_ANDROID_SF2 or channelId == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() or channelId == CHANNEL_IOS_CN_DTJH or channelId == CHANNEL_ANDROID_CN_JIANWAN or channelId == CHANNEL_IOS_CN_JIANWAN or channelId == CHANNEL_ANDROID_CN_BTJHQYZ or channelId == CHANNEL_APPSTORE_CN_BTJHQYZ then
                label2:setText(data.desc2)
            end
        else
            enableDay = GetMonthCardEnableDay(curServerTime, LastRefreshTime)
            labelTitle:setHide(true)
            label1:setX(125)
            label1:setText(GetMultiLang2("ml_RechargeWindow&&monthCardActive", 1, enableDay))
        end
        MonthCardView = baseview
        MonthCardKey = key
    end

    --月卡到期前3天才可继续购买。微信英文版将这个限制屏蔽
    if (enableDay ~= nil and enableDay > 3 and channelId ~= CHANNEL_ANDROID_EN_M50 and channelId ~= CHANNEL_IOS_EN_M50 and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND) then
        AddImageView(baseview, key, 368, 20,  150,  69, false, false, false, "png/ui/generalButtons/vip_buy_btn_on.png")
        local info2Label = AddLabelView(baseview, "info2", 396, 31, 98, 22, AlignCenter, fontType, levelFontSize, "ffaaaaaa", false, data.buttonText)
        info2Label:setEnable(false)
    else
        local btn = AddButtonView( baseview, key, 368, 20,  150,  69, "OnBuyYuanBaoClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/vip_buy_btn.png", "png/ui/generalButtons/vip_buy_btn_on.png")
        btn:setDefaultClick(false)
        local img =  nil
        if channelId == CHANNEL_IOS_MYANMAR or channelId == CHANNEL_ANDROID_MYANMAR or data.firstPayCoin == 0 then
            img = AddImageView(baseview, key, 0, 0,  110,  80, false, false, false, "")
        else
            img = AddImageView(baseview, key, 0, 0,  110,  80, false, false, false, "png/ui/windows/VipWindow/doubleReward.png")
        end
        
        img:setTouchEnable(0)
        aCell.doubleImage = img
        local info2Label = AddLabelView(baseview, "info2", 396, 31, 98, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false, data.buttonText)
        info2Label:setEnable(false)
    end
    local firstPay = GetDataFromDataCenterByKey("UserArchive&&user_activity&&data&&firstpay_stage")
    --月卡
    if data.monthCard == 1 then
        if aCell.doubleImage ~= nil then
            aCell.doubleImage:setHide(true)
            aCell.detailInclude:setText(data.desc)
        end
    else
        --首次充值
        local isHave = false
        if firstPay ~= nil and firstPay ~= {} then 
            -- XCLOG("不为空")
            isHave = false
            for k,v in pairs(firstPay) do
                XCLOG("V......"..tostring(v))
                XCLOG("data.id......"..tostring(data.id))
                if tostring(v) == tostring(data.id) then
                    isHave = true             
                end
            end
            if isHave == true then
                -- XCLOG("已经充值")
                aCell.doubleImage:setHide(true)
                aCell.detailInclude:setText(data.desc)
            else
                -- XCLOG("未充值")
                aCell.doubleImage:setHide(false)
                aCell.detailInclude:setText(data.desc2)
            end
        else
            aCell.detailInclude:setText(data.desc2)
            aCell.doubleImage:setHide(false)
        end
    end
    ListViewCellTable[key] = aCell
end

--获取月卡剩余天数
function GetMonthCardEnableDay(curTime, endTime)
    XCLOG("curTime"..curTime)
    XCLOG("endTime"..endTime)
    local tmpTime = endTime - curTime
    XCLOG("tmpTime"..tmpTime)
    local tmpDay = tmpTime / 60/60/24
    tmpDay = math.ceil(tmpDay)
    XCLOG("tmpDay"..tmpDay)
    return tmpDay
end

--更新vip信息
function UpdateVipInfo()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    CurVipPoint = tonumber(json)
    CurVipLevel = DataCenterVipExp2Level(CurVipPoint)
    UpgradeNeedXp = DataCenterGetUserArchiveObjectString("user_vip&&" .. CurVipLevel+1 .. "&&xp")
    if (UpgradeNeedXp == nil) then
        UpgradeNeedXp = DataCenterGetUserArchiveObjectString("user_vip&&" .. CurVipLevel .. "&&xp")
    end
    if (UpgradeNeedXp ~= nil) then
        UpgradeNeedXp = json4lua_decode(UpgradeNeedXp)
    end

    local oldLevel = 0
    if (CurVipLevel > 1) then
        oldLevel = CurVipLevel - 1
    else
        oldLevel = 1
    end

    local oldXp = tostring( DataCenterGetUserArchiveObjectString("user_vip&&" .. oldLevel .. "&&xp") )
    VipStripCurW = (CurVipPoint - oldXp) / (UpgradeNeedXp - oldXp) * VipStripOldW
    if (VipStripCurW > VipStripOldW) then
        VipStripCurW = VipStripOldW
    end
    
    -- 更新 playerVipInfo 文本
    if (CurVipLevel >= MaxVipLevel) then
        if CurChannel == CHANNEL_ANDROID_SF_185 or CurChannel == CHANNEL_IOS_SF_185 or CurChannel == CHANNEL_ANDROID_PYW then
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax2"))
        elseif CurChannel == CHANNEL_ANDROID_CN_BTJHQYZ or CurChannel == CHANNEL_APPSTORE_CN_BTJHQYZ then
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&titleMaxVip", 1, MaxVipLevel))
        -- ChrisHoo for QINIANBT
        elseif CurChannel == CHANNEL_APPSTORE_CN_QINIANBT or CurChannel == CHANNEL_ANDROID_CN_QINIANBT then
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax18"))
        -- ChrisHoo for QINIANBT
        else
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax"))
        end        
    else
        local subChannelID = ""
        if GetSubChannelID ~= nil then
            subChannelID = GetSubChannelID()
        end
        local proportion = 10
        XCLOG("CurChannel .... " .. CurChannel)
        if CurChannel == CHANNEL_APP_TW or CurChannel == CHANNEL_ANDROID_TW or CurChannel == CHANNEL_ANDROID_JODO_TW or CurChannel == CHANNEL_ANDROID_58PAY or CurChannel == CHANNEL_ANDROID_TWLZ 
            or CurChannel == CHANNEL_ANDROID_IPART_TW or CurChannel == CHANNEL_ANDROID_COOINS_TW then
            proportion   = GetGlobalSettingsValueByKey("tw_Proportion")
        elseif CurChannel == CHANNEL_APP_THAI or CurChannel == CHANNEL_ANDROID_THAI then
            proportion   = GetGlobalSettingsValueByKey("thai_Proportion")
        elseif CurChannel == CHANNEL_APP_SGMY or CurChannel == CHANNEL_ANDROID_SGMY or CurChannel == CHANNEL_WIN_PHONE_8_TW  or CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN
            or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel == CHANNEL_WIN_PHONE_8_AU or 
            CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS then

            proportion   = GetGlobalSettingsValueByKey("us_Proportion")
        elseif IsYNPlatformChannel() or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then

            proportion   = 1
        elseif CurChannel == CHANNEL_ANDROID_NSTORE_KOREA or CurChannel == CHANNEL_ANDROID_GOOGLE_KOREA or CurChannel == CHANNEL_ANDROID_KOREA or CurChannel == CHANNEL_ANDROID_USA then
            proportion   = GetGlobalSettingsValueByKey("korea_Proportion")
        elseif CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
            proportion   = GetGlobalSettingsValueByKey("mm_Proportion")
        elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
            proportion   = 1
        else
            proportion   = GetGlobalSettingsValueByKey("rmb_Proportion")
        end

        XCLOG("proportion ........ " .. proportion)
        local moneyUnit  = ""
        if IsYNPlatformChannel() then
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&vip_hint", 3, CurVipLevel, (UpgradeNeedXp - CurVipPoint), CurVipLevel + 1))
        elseif CurChannel == CHANNEL_ANDROID_NSTORE_KOREA or CurChannel == CHANNEL_ANDROID_GOOGLE_KOREA or CurChannel == CHANNEL_ANDROID_KOREA or CurChannel == CHANNEL_IOS_KOREA then
            VipInfoLabel:setText("1원보=VIP경험치1 과 같습니다")
        else
            if CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 then
                moneyUnit    = "Gold"
            elseif CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
                moneyUnit    = "元宝"
            elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
                moneyUnit    = "元寶"
            else
                moneyUnit    = GetMultiLang("ml_GeneralLang&&money_unit")
            end
            -- XCLOG("moneyUnit ........ " .. moneyUnit)
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&title", 4, CurVipLevel, math.ceil( (UpgradeNeedXp - CurVipPoint)/proportion ), moneyUnit, CurVipLevel + 1))
        end
    end
    -- 更新vip经验条长度
    VipStrip:setSize(VipStripCurW, VipStrip:getHeight())
    -- 更新vip经验值
    VipPointLabel:setText(tostring(CurVipPoint) .. "/" .. tostring(UpgradeNeedXp))
    -- 更新vip等级图标、下一级图标
    LeftVipIconView:deleteAllSubView()
    AddImageView( LeftVipIconView, "icon", 0, 0, 75, 20, false, false, false, "png/ui/words/word_vip_" .. CurVipLevel .. ".png")

    RightVipIconView:deleteAllSubView()
    AddImageView( RightVipIconView, "icon", 0, 0, 75, 20, false, false, false, "png/ui/words/word_vip_" .. (CurVipLevel+1) .. ".png" )
end

local CurrentGeneratedOrderID = ""
local OldVipLevel = 0
local NewVipLevel = 0
--点击购买
CurrentSelectPayType = 0
function OnBuyYuanBaoClicked(btn)
    -- local subChannelID = ""
    -- if GetSubChannelID ~= nil then
    --     subChannelID = GetSubChannelID()
    -- end
    -- if (subChannelID == "androidjwdzs") then
    --     ShowFloatMessage( "暫不支持充值功能", 2)
    --     return
    -- end

    local tag = btn:getTag()
    local listIndex = tonumber(tag)
    CurrentSelectPayType = listIndex
    local user_level = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    XCLOG("OnBuyYuanBaoClicked OnBuyYuanBaoClicked .... " .. json4lua_encode(RechargeModeChannels))
    if (RechargeModeChannels[CurChannel] ~= nil) and (GetIsForAppStoreReview() == false) then
        XCLOG("OnBuyYuanBaoClicked listIndex 1 .... " .. listIndex)
        local typeCount = 0
        for k,v in pairs(RechargeModeChannels[CurChannel]) do
            if v.open == PAYMENT_STATE_OPEN then
                typeCount = typeCount + 1
                CurrentSelectPaymentMode = v.id
            end
        end
        if typeCount >= 2 then
            ResetPaymentType()
            RechargeTipzPannelShow()
        else
            OnBuyYuanBaoStart(listIndex)
        end
    else
        XCLOG("OnBuyYuanBaoClicked listIndex 2 .... " .. listIndex)
        OnBuyYuanBaoStart(listIndex)
    end
end

--购买元宝接口
CurrentPayId  = ""
function OnBuyYuanBaoStart(listIndex)
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end

    MainWindow:setEnable(false)
    CurrentGeneratedOrderID = ""
    local listItem = ListData[listIndex]
    CurrentGeneratedOrderID = GenerateOrderID()
    XCLOG("anysdk test orderID: " .. CurrentGeneratedOrderID)
    XCLOG("anysdk test CurrentSelectPaymentMode: " .. tostring(CurrentSelectPaymentMode))
    if (CurrentSelectPaymentMode ~= nil) and (CurrentSelectPaymentMode == PAYMENT_TYPE_CN_WECHAT) then
        local requestJsonStr =  "[\"User.wechatOrder\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDWechatCallback", listIndex)
    elseif (CurrentSelectPaymentMode ~= nil) and (CurrentSelectPaymentMode == PAYMENT_TYPE_CN_ALIPAY) then
        local requestJsonStr =  "[\"User.alipayOrder\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDAliPayCallback", listIndex)
    elseif CurChannel == CHANNEL_IOS_CN_DTJH and GetIsForAppStoreReview() == false then
        --爱贝支付
        XCLOG("OnAiBeiPaymentOrderRequest ..CurrentGeneratedOrderID "..tostring(CurrentGeneratedOrderID) .. " .."..tostring(listItem.id))
        local requestJsonStr = "[\"User.iappPayOrder\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        XCLOG("OnAiBeiPaymentOrderRequest requestJsonStr.."..tostring(requestJsonStr))
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDCallback", listIndex)
    
    -- webpay method for MKH
    -- elseif CurChannel == CHANNEL_ANDROID_YN3 or CurChannel == CHANNEL_ANDROID_MKH then
    --     MainWindow:setEnable(true)
    --     openUrl("http://napxu.mobi/")
    -- webpay method for MKH
    
    elseif USE_WEBPAY == true and (subChannelID == "mkh3apple" or subChannelID == "mkh3android") then -- webpay method for MKH3
        MainWindow:setEnable(true)
        openUrl("http://nap.mongdaihiep.mobi/")

    elseif CurChannel == CHANNEL_ANDROID_CN_JHQYZ_XQ or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ_XQ or CurChannel == CHANNEL_ANDROID_CN_QINIANBT or CurChannel == CHANNEL_APPSTORE_CN_QINIANBT then
        local requestJsonStr =  "[\"User.xiao7Order\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDCallback", listIndex)
    elseif CurChannel == CHANNEL_APPSTORE_CN_WXMZ or CurChannel == CHANNEL_IOS_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_3 then
        local requestJsonStr =  "[\"User.wechatH5Order\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDCallback", listIndex)
    else
        local requestJsonStr =  "[\"User.payOrder\",[\"" .. CurrentGeneratedOrderID .. "\",\"" .. listItem.id .. "\"]]"
        sendBackEndRequest(thisGroup, requestJsonStr, "OnSendPaymentOrderIDCallback", listIndex)
    end
    CurrentPayId = listItem.id
end

--接口回调
function OnSendPaymentOrderIDCallback(event, is)
    MainWindow:setEnable(true)
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
	end
    XCLOG("json str...."..tostring(str))
	if (ec == 0) then
        local listItem = ListData[ud]
        -- 根据渠道不同 会调用不同的充值函数
        if CurChannel == CHANNEL_ANDROID_THAI then
            MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, CreditCard_Mode)
        elseif CurChannel == CHANNEL_IOS_CN_SF_ZJW or CurChannel == CHANNEL_IOS_CN_SF_ZJW2 or CurChannel == CHANNEL_IOS_CN_SF_ZJW3 or CurChannel == CHANNEL_IOS_CN_SF_ZJW4 or CurChannel == CHANNEL_IOS_CN_SF_ZJW5 then
            -- 指尖玩 审核状态是苹果支付，过审后屏蔽苹果支付，开启第三方支付
            XCLOG("OnSendPaymentOrderIDCallback GetIsForAppStoreReview .... " .. tostring(GetIsForAppStoreReview()))
            if GetIsForAppStoreReview() == true then
                MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            else
                -- MakeZJWAPurchase(paymentType, CurrentGeneratedOrderID, "product_wxwx_mol_id_"..tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
                MakeZJWAPurchase(paymentType, CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            end
        elseif CHANNEL_WIN_PHONE_8_YN3 ~= nil and CurChannel == CHANNEL_WIN_PHONE_8_YN3 then
            SubmitGameRoleInfo()
            PlatformAPPYNLevelRecharge()
        elseif CurChannel == CHANNEL_IOS_CN_DTJH then
            --爱贝 审核状态是苹果支付，过审后屏蔽苹果支付，开启第三方支付
            XCLOG("CHANNEL_IOS_CN_DTJH GetIsForAppStoreReview .... " .. tostring(GetIsForAppStoreReview()))
            if GetIsForAppStoreReview() == true then 
                MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            else
                --爱贝支付 web
                local orderInfo = json4lua_decode(str) 
                XCLOG("OnAiBeiPaymentOrderRequest json .."..tostring(orderInfo.orderStr))
                OnAiBeiPaymentOrderRequest(orderInfo.orderStr)
            end
        elseif CurChannel == CHANNEL_ANDROID_CN_JHQYZ_XQ or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ_XQ then
            XCLOG("CHANNEL_ANDROID_CN_JHQYZ_XQ OnSendPaymentOrderIDCallback")
            local xqData = json4lua_decode(str)
            XCLOG("xqData.game_guid: "..tostring(xqData.game_guid))
            MakeXiaoQiPurchase(CurrentGeneratedOrderID, xqData.game_price, xqData.subject, xqData.game_role_id, xqData.game_role_name, xqData.game_sign, xqData.notify_id, xqData.game_area, xqData.game_guid, xqData.game_level, xqData.extends_info_data)
        elseif CurChannel == CHANNEL_APPSTORE_CN_JHQYZ2 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ5 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ6 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ9 or CurChannel == CHANNEL_APPSTORE_CN_JHQYZ10 then
            if GetIsForAppStoreReview() == true or IsOpenAppstorePay() == true then 
                MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            else
                CurrentListItem = listItem
                ShowZYFPurchaseView()
            end
        elseif CurChannel == CHANNEL_APPSTORE_CN_WXMZ  then
            if GetIsForAppStoreReview() == true then 
                MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            else
                --WX H5 pay
                local orderInfo = json4lua_decode(str) 
                XCLOG("CHANNEL_APPSTORE_CN_WXMZ url: " .. tostring(str))
                local url = "http://server4.veryeazy.com/wechat_web_pay/wechat_pay.php?"..orderInfo.wechatPay
                openUrl(url)
                XCLOG("url: "..tostring(url))
                StartCheckMoneyHeartBeat()
            end
        elseif CurChannel == CHANNEL_IOS_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_2 or CurChannel == CHANNEL_ANDROID_CN_RD_3 then
            local orderInfo = json4lua_decode(str) 
            XCLOG("CHANNEL_APPSTORE_CN_WXMZ url: " .. tostring(str))
            local url = "http://server4.veryeazy.com/wechat_web_pay/wechat_pay.php?"..orderInfo.wechatPay
            openUrl(url)
            
        elseif CurChannel == CHANNEL_APPSTORE_CN_MR1 or CurChannel == CHANNEL_APPSTORE_CN_MR2 then
            if GetIsForAppStoreReview() == true then 
                MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
            else
                MakeMRPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID))
            end
        else
            XCLOG("OnSendPaymentOrderIDCallback ...... "..tostring(listItem.id))
            if CurChannel == CHANNEL_ANDROID_CN_JHQYZ or CurChannel == CHANNEL_ANDROID_CN_BTJHQYZ or CurChannel == CHANNEL_ANDROID_CN_QINIANBT or CurChannel == CHANNEL_APPSTORE_CN_QINIANBT then
                SubmitGameRoleInfo()
            -- Android MKH1 aka MVH2019(the name of iOS version) and Android MKH2 are no longger using "PlatformMKHTrackingPayinfo" by chrishoo 20200307
            -- elseif CurChannel == CHANNEL_ANDROID_MKH or CurChannel == CHANNEL_APP_MKH or CurChannel == CHANNEL_GOOGLE_ANDROID_YN3 then                
                -- if PlatformMKHTrackingPayinfo ~= nil then
                --     PlatformMKHTrackingPayinfo(tostring(listItem.money), tostring(listItem.id), CurrentGeneratedOrderID)
                -- end
            end
            MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
        end

        -- 充值处理（面板之前的逻辑）
        -- UpdateTask(TASK_CHECK_TYPE_VIP_LEVEL_UP)
        -- local vipPoint = GetDataCenterInfoTool("UserArchive&&player_info&&vipPoint")
        -- NewVipLevel = DataCenterVipExp2Level(vipPoint)
        -- if GetIsForAppStoreReview()==false and (OldVipLevel ~= NewVipLevel) then
        --     ShowVipLevelUp(NewVipLevel)
        -- end
    elseif ec == -2 then
    	ShowMessage(MainWindow, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
	end
end

--爱贝订单支付
function OnAiBeiPaymentOrderRequest(str)
    XCLOG("OnAiBeiPaymentOrderRequest..")
    local url    = "https://web.iapppay.com/pay/gateway?"..str
    XCLOG("OnAiBeiPaymentOrderRequest test payurl: " .. url)
    openUrl(url)  
    StartCheckMoneyHeartBeat()
end 

function OnSendPaymentOrderIDWechatCallback(event, is)
    MainWindow:setEnable(true)
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
	end
    if (ec == 0) then
        local listItem = ListData[ud]
        XCLOG("OnSendPaymentOrderIDWechatCallback str ...... " .. tostring(str))
        local weChatData = json4lua_decode(str)
        MakeAWeChatPurchase(CurrentGeneratedOrderID, weChatData.appid, weChatData.noncestr, weChatData.package, weChatData.partnerid, weChatData.prepayid, weChatData.sign, tonumber(weChatData.timestamp))
    elseif ec == -2 then
    	ShowMessage(MainWindow, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
	end
end

function OnSendPaymentOrderIDAliPayCallback(event, is)
    MainWindow:setEnable(true)
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
	end
    if (ec == 0) then
        local listItem = ListData[ud]
        XCLOG("OnSendPaymentOrderIDAliPayCallback str ...... " .. tostring(str))
        local alipayData = json4lua_decode(str)
        MakeAlipayPurchase(CurrentGeneratedOrderID, alipayData.alipay_order_id)
    elseif ec == -2 then
    	ShowMessage(MainWindow, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
	end
end

function GetPurchaseExtraInfo()
    PlayerName              = ""
    PlayerLevel             = 1
    local playerLevelJson   = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
    if playerLevelJson ~= nil then
        PlayerLevel         = json4lua_decode(playerLevelJson)
    end
    local playerNameJson    = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
    if playerNameJson ~= nil then
        PlayerName          = json4lua_decode(playerNameJson)
    end
    PlayerUID               = GetPlayerUID()
end

--跳转vip特权
function OnVipInfoBtnClick()
    WindowWaitingToShow = "VipWindow"
    AnimationOnHide()
end

ChangeListSizeFlag = false
--判断是否可以显示 首冲领奖按钮
function CheckShowGetRewardIcon()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    local data = json4lua_decode(json)
    local coin = tonumber(data.coin)
    if (coin ~= nil and coin > 0 and data.drawed == 0) then
        TitleImgButton:setEnable(true)
        GetRewardBtnShow()
    else
        TitleImgButton:setEnable(false)
        GetRewardBtnHide()
    end
    if (data.drawed == 1) then
        TopView:setHide(true)
        RightPartView:setY(RightPartOldY - TopViewHeight)
        ListView:setSize(ListViewOldW, ListViewOldH + TopViewHeight)
    else
        TopView:setHide(false)
        RightPartView:setY(RightPartOldY)
        ListView:setSize(ListViewOldW, ListViewOldH)
    end
end

--显示首冲领奖按钮 
function GetRewardBtnShow()
    GetRewardBtn:setHide(false)
    if (GetRewardBtnPlayFlag == true) then
        return
    end
    GetRewardBtnPlayFlag = true
    GetRewardBtnPlayShow()
end

function GetRewardBtnHide(stopFlag)
    GetRewardBtn:setHide(true)
    if (stopFlag == true) then
        GetRewardBtnPlayFlag = false
    end
end

function GetRewardBtnPlayShow()
    if (GetRewardBtnPlayFlag == false) then return end
    GetRewardBtn:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.7, 0, "", "", "GetRewardBtnPlayHide", 0)
end

function GetRewardBtnPlayHide()
    if (GetRewardBtnPlayFlag == false) then return end
    GetRewardBtn:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.7, 0, "", "", "GetRewardBtnPlayShow", 0)
end

--点击首冲领奖按钮
function OnTitleBtnClick()
    WaitingToGoBack = true
    WindowWaitingToShow = "FirstPayWindow"
    AnimationOnHide()
end

FirstPayReward = {}
--设置首冲奖励显示
function SetFirstPayReward()
    local data = GetDataCenterInfoTool("activity_packs&&1&&items")
    FirstPayReward = {}
    local itemBaseData = {}
    for key, value in pairs(data) do
        itemBaseData = GetDataCenterInfoTool("item_base", key)
        itemBaseData.num = value.value
        itemBaseData.itemId = key
        table.insert( FirstPayReward, itemBaseData)
    end
    XCLOG("FirstPayReward : " .. json4lua_encode(FirstPayReward))
    XCLOG("#FirstPayReward : " .. (#FirstPayReward))
    table.sort(FirstPayReward, SortItemFunc)
    local arr = FirstPayReward
    local len = #arr
    for i=1, len do
        XCLOG("arr[".. i .."] : " .. json4lua_encode(arr[i]))
        XCLOG("arr[i].id : " .. arr[i].id )
        XCLOG("arr[i].type : " .. arr[i].type )
        local imgUrl = GetItemImageByID(arr[i].id)
        thisGroup:RetainImage(imgUrl)
        RewardImgs[i]:setImage(imgUrl)
        RewardCount[i]:setText(arr[i].num)

        --物品类型为1或9 即装备或宝物的显示粒子特效
        -- ChrisHoo for QINIANBT
        -- if (arr[i].type == 1) or (arr[i].type == 9) then
            local particleView = RewardAction[i]:addControl( "ParticleView" )
            particleView:setTag("ParticleView" .. i)
            particleView:setSize(RewardAction[i]:getWidth(),RewardAction[i]:getHeight())
            particleView:setParticleAciton( "UI-fulingzi" )
            particleView:setParticleLoop(-1)
            particleView:setHide(false)
            RewardAction[i]:setPosition(RewardAction[i]:getX()+20,RewardAction[i]:getY()+20)
            RewardAction[i]:setRenderScale(0.5)
        -- end
    end
end

--点击首冲奖品
function OnRewardClick(btn)
    local index = tonumber( btn:getTag() )
    local data = FirstPayReward[index]
    ShowToolTip(MainWindow, btn, GetItemImageByID(data.id), data.name, data.desc1, nil, nil, 50 , data.itemId)
end

function SortItemFunc(a, b)
    return a.sortId < b.sortId
end

ShowAwaitingFlag = false
--显示扣费成功
function ShowRechargeSuccessMsg()
    ShowAwaitingFlag = true
    XCLOG("anysdk test show recharge 1")
    ShowFloatMessage( GetMultiLang("ml_RechargeWindow&&pleaseWait"), 2)
    XCLOG("anysdk test show recharge 2")
    MainWindow:setDelayEvent(3, "CloseWaitingPrompt", 0)
    XCLOG("anysdk test show recharge 3")
    --ShowMessage(MainWindow, "tip", nil, "充值成功，元宝入账时间可能会有几分钟的延迟，请耐心等待。", nil, nil, nil, nil, false)
end

--关闭充值中
function CloseWaitingPrompt()
    if (ShowAwaitingFlag == true) then
        ShowAwaitingFlag = false
        hideAwaitingPrompt()
        ShowMessage(MainWindow, "tip", nil, "　　　" .. GetMultiLang("ml_RechargeWindow&&pleaseWaitTip1") .. "　　　　\n" .. GetMultiLang("ml_RechargeWindow&&pleaseWaitTip2"), nil, nil, nil, nil, false)
    end
end

--更新vip等级
function UpdateVIPLevel()
    local currVIPLevel = GetVipLevel()
    XCLOG("LastVipLevel : " .. tostring(LastVipLevel))
    XCLOG("currVIPLevel : " .. tostring(currVIPLevel))
    if GetIsForAppStoreReview()==false and (LastVipLevel ~= nil and currVIPLevel ~= LastVipLevel) then
        ShowVipLevelUp(currVIPLevel)
        LastVipLevel = currVIPLevel
    end
end

--获得VIP等级
function GetVipLevel()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    local vipPoint = 0
    if (json ~= nil) then
        vipPoint = json4lua_decode( json )
    end
    if (vipPoint == nil) then
        vipPoint = 0
    end
    XCLOG("GetVipLevel  json : " .. tostring(json))
    local currVIPLevel = DataCenterVipExp2Level(vipPoint)
    return currVIPLevel
end

--AppFlyer统计充值金额信息
function PaymentAmountTracking(amount)
    PlatformMKHTrackingPayment(amount * 0.03)
end

function PaymentResultTracking(price, productID, orderID)
    PlatformMKHTrackingPaymentDetail(tostring(price), productID, orderID)
end

--显示充值到账信息
function ShowGetCoinMsg()
    if (ShowAwaitingFlag == true) then
        ShowAwaitingFlag = false
        hideAwaitingPrompt()
    end
    if IsYNPlatformChannel() then
        UpdateVIPLevel()
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&paySuccess"), nil, nil, UpdateVIPLevel, nil, false)
    end
    --刷新新月卡功能
    RefreshNewMonthCard()
    --更新首充状态信息
    UpdateFirstPayFlag()
end

--更新月卡信息
function UpdateMonthCardView()
    if (MonthCardView ~= nil) then
        MonthCardView:deleteAllSubView()
        AddOneItem(nil, nil, nil, nil, MonthCardKey, ListData[MonthCardKey], MonthCardView)
    end
end

--更新首充状态信息 by ChrisHoo
function UpdateFirstPayFlag()
    local firstPayJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    local firstPayData = json4lua_decode(firstPayJson)
    if (firstPayData.coin == 0) then
        firstPayData.coin = 1
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&firstpay", json4lua_encode(firstPayData))
end

--返回
function OnGoBackButtonPressed()
	XCLOG("OK IN OnGoBackButtonPressed ...")
	if ComeFromSpecialUIGroupName ~= "" then
		XCLOG("OK IN OnGoBackButtonPressed ... NEW PATH...")
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( ComeFromSpecialUIGroupName )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
		thisGroup:setHide(true)
		ComeFromSpecialUIGroupName = ""
	else
    	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
end
-- *************************************************
-- onEvent Functions
-- *************************************************


function OnTWPayBtnClicked( self )
    OnBuyYuanBaoStart(1)
end

function OnSwitchPayClicked( self )
    if CreditCard_Mode == false then
        CreditCard_Mode = true
    else
        CreditCard_Mode = false
    end
    InitButtons()
    InitListData()
    AddItemToList()
end

function On58PlayClicked( self )
    local zoneId = tostring( GetZoneId() )
    local url    = "http://www.58play.com.tw/api/mobile_pay/?gamesn=81&serversn=" .. zoneId .. "&uid=" .. UID_58play
    XCLOG("58play test payurl: " .. url)
    openUrl(url)
end

function OnCloseButtonPressed( self )
    MainWindow_RechargeTipzPannel:setHide(true)
end

function RechargeTipzPannelShow( self )
    MainWindow_RechargeTipzPannel:setHide(false)
end

function CreateRechargeModeButtons( rechargeModes )
    function sortFunc( a , b )
        return a.sortId < b.sortId
    end
    local posY = 35
    local rechargeModeTable = {}
    for k,v in pairs(rechargeModes) do
        if v.open == PAYMENT_STATE_OPEN then
            table.insert(rechargeModeTable, v)
        end
    end
    XCLOG("CreateRechargeModeButtons rechargeModeTable .... " .. tostring(json4lua_encode(rechargeModeTable)))
    table.sort(rechargeModeTable, sortFunc)
    local viewWidth  = 295
    local nameLab = nil
    for k,v in pairs(rechargeModeTable) do
        AddButtonView(RechargeButtonView, v.id, 30, posY, viewWidth, 69, "OnRechargeModeButtonClick", nil, nil, nil, false, "", "png/ui/generalButtons/yellow_long_btn.png")
        nameLab = AddLabelView(RechargeButtonView, "title", 30, posY, viewWidth, 69, AlignCenter, "Default-28", 28, "ffffffff", false, v.lab)
        nameLab:setTouchEnable(0)
        posY = posY + 90
    end
    local viewHeight = posY + 20
    viewWidth = viewWidth + 60
    RechargeButtonView:setSize(viewWidth, viewHeight)
    MainWindow_RechargeTipzPannel_RechargeButtonView_btnBg:setSize(viewWidth , viewHeight)
    RechargeButtonView:setX(320 - viewWidth / 2)
end

function OnRechargeModeButtonClick( self )
    local btnTag = self:getTag()
    OnCloseButtonPressed()
    CurrentSelectPaymentMode = btnTag
    XCLOG("OnRechargeModeButtonClick btnTag ..... " .. tostring(CurrentSelectPaymentMode))
    XCLOG("OnRechargeModeButtonClick CurrentSelectPayType ..... " .. tostring(CurrentSelectPayType))
    OnSelectRechargePaymentType(CurrentSelectPayType)
end

function OnSelectRechargePaymentType(productIndex)
    local listItem = ListData[productIndex]
    if listItem == nil then
        return
    end
    OnBuyYuanBaoStart(productIndex)
end

function MakePurchaseForCustomizedPaymentType(paymentType, productIndex)
    XCLOG("MakePurchaseForCustomizedPaymentType paymentType .... " .. tostring(paymentType))
    XCLOG("MakePurchaseForCustomizedPaymentType productIndex .... " .. tostring(productIndex))
    local listItem = ListData[productIndex]
    if listItem == nil then
        return
    end
    XCLOG("MakePurchaseForCustomizedPaymentType .... ")
    if paymentType == PAYMENT_TYPE_WINDOWSMOBILE_STORE then
        MakeAPurchaseWithPaymentType(paymentType, CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    elseif paymentType == PAYMENT_TYPE_GFINDER_PAYPAL then
        MakeAPurchaseWithPaymentType(paymentType, CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    elseif paymentType == PAYMENT_TYPE_GFINDER_PAYMENT_WALL then
        MakeAPurchaseWithPaymentType(paymentType, CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    elseif paymentType == PAYMENT_TYPE_OPENXLIVE_PAYPAL then
        MakeAPurchase(CurrentGeneratedOrderID, tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    elseif paymentType == PAYMENT_TYPE_ZJW_APPSTORE then
        MakeAPurchase(paymentType, CurrentGeneratedOrderID,"dwxwy_yb_"..tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    elseif paymentType == PAYMENT_TYPE_ZJW_THIRD_PAY then
        MakeZJWAPurchase(paymentType, CurrentGeneratedOrderID,"product_wxwx_mol_id_"..tostring(listItem.id), listItem.title, tostring(listItem.coin), 1, listItem.money, tostring(PlayerUID), tostring(PlayerName), tostring(PlayerLevel))
    end
end

--刷新新月卡
function RefreshNewMonthCard()
    if IsShowNewMonthCard() == true then
        sendEvent( EVENT_REFRESH_NEW_MONTH_CARD, nil, "MonthCardWindow", true )
    end
end


--**************************************************************
--掌宜付第三方支付使用
function ShowZYFPurchaseView()
    if ZYFPurchaseView == nil then
        ZYFPurchaseView = AddView(MainWindow, "ZYFPurchaseView", 0, 0, 640, 960, false, false)
        AddGroupView(ZYFPurchaseView, "mask", 0, 0, 640, 960, "88000000", "88000000", false, false, false)
        AddButtonView(ZYFPurchaseView, "closeBtn", 0, 0, 640, 960, "CloseZYFPurchaseView", nil, nil, nil, false, "", nil, nil, 1)
        local btnView = AddView(ZYFPurchaseView, "btnView", 120, 450, 400, 240, false, false)
        AddGroupView(btnView, "btnMaskBg", 0, 0, 400, 240, "bb000000", "bb000000", false, false, false)
        AddButtonView(btnView, "1", 80, 40, 241, 69, "OnZYFPurchaseBtnClicked", "Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_RechargeWindow&&purchaseWx"), "png/ui/generalButtons/green_long_btn.png", "", 1)
        AddImageView(btnView, "image", 80, 130, 241, 69, false, false, false, "png/ui/generalButtons/yellow_mid_btn.png")
        AddButtonView(btnView, "2", 80, 130, 241, 69, "OnZYFPurchaseBtnClicked", "Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_RechargeWindow&&purchaseZfb"), "", "", 1)
    else
        ZYFPurchaseView:setHide(false)
    end
end

function OnZYFPurchaseBtnClicked(btn)
    XCLOG("OnZYFPurchaseBtnClicked")
    local purchaseType = btn:getTag()
    MakeZYFPurchase(CurrentGeneratedOrderID, tostring(CurrentListItem.id), CurrentListItem.title, tostring(CurrentListItem.coin), 1, CurrentListItem.money, purchaseType)
    CloseZYFPurchaseView()
end

function CloseZYFPurchaseView()
    ZYFPurchaseView:setHide(true)
    CurrentListItem = nil
end
--**************************************************************








