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


local colorNumbers = {}
colorNumbers[0] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/0.png"
colorNumbers[1] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/1.png"
colorNumbers[2] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/2.png"
colorNumbers[3] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/3.png"
colorNumbers[4] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/4.png"
colorNumbers[5] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/5.png"
colorNumbers[6] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/6.png"
colorNumbers[7] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/7.png"
colorNumbers[8] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/8.png"
colorNumbers[9] = "png/ui/windows/ActivityRewardedVideoAds/colorNumbers/9.png"

local whiteNumbers = {}
whiteNumbers[0] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/0.png"
whiteNumbers[1] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/1.png"
whiteNumbers[2] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/2.png"
whiteNumbers[3] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/3.png"
whiteNumbers[4] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/4.png"
whiteNumbers[5] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/5.png"
whiteNumbers[6] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/6.png"
whiteNumbers[7] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/7.png"
whiteNumbers[8] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/8.png"
whiteNumbers[9] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/9.png"

local payButtonImage = {}
payButtonImage[0] = "png/ui/windows/ActivityRewardedVideoAds/btn-pay-off.png"
payButtonImage[1] = "png/ui/windows/ActivityRewardedVideoAds/btn-pay.png"

local freeButtonImage = {}
freeButtonImage[0] = "png/ui/windows/ActivityRewardedVideoAds/btn-free-off.png"
freeButtonImage[1] = "png/ui/windows/ActivityRewardedVideoAds/btn-free.png"

local AdsProviderID_FacebookAudienceNetwork = 1
local AdsProviderID_GoogleAdMob = 2
local AdsProviderID_Max = 2

local AdsProviderAvailable = {}
local CurrentInProgressAdsProviderID = 0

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

function mod(a, b)
    return a - (math.floor(a/b)*b)
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local testCount = 0
local testLastRewardTime = 0
local inLoadAdsCDTime = false
local FBAdsIsPlaying = false

-- *************************************************
-- UI Group General Functions
-- *************************************************
local UpdateTimer = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    RefreshWindow()
end

function onHide()
    ClearWindow()
end

function onLoad()    
    thisGroup:addListener("Network")    
    thisGroup:addListenerMsgRange(EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED, EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED)    
    thisGroup:addListenerMsgRange(EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED, EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED)
	GeneralInitialization()
    InitView()
    ImgResourceInit()
    AnimateOnShowInitialization()
    UpdateTimer = RegistTimerEvent(1, UpdateTimerFunction, nil)
    EnableTimer(UpdateTimer)
    -- UpdateTimer = thisGroup:StoneTimerRegisterCallBack("UpdateTimerFunction", 1.0, false)
    -- StoneTimerEnableTimer(UpdateTimer)
end

function UpdateTimerFunction()    
    CountDownOnce()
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
    XCLOG("ok in acitvityrewardedvideoads onEvent...");
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            local r = is:readUTF8()
            ActivityID = r
            XCLOG("ok in msgid == EVENT_SET_PAYACTIVITY_TYPE r:" .. tostring(r))
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        HasRendered = false
        HasGotData  = false
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in acitvityrewardedvideoads onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        if is:available() then
            local adID = is:readInt()
            if adID == FBADsServiceID_ActivityRewardedVideoAds then
                OnRewardedVideoCompletedWrapper()
            end
        end
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in acitvityrewardedvideoads onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
        if is:available() then
            local adID = is:readInt()
            if adID == FBADsServiceID_ActivityRewardedVideoAds then
                OnRewardedVideoCompletedWrapper()
            end
        end
    end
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

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function OnRewardedVideoCompletedWrapper()
    MainWindow:setDelayEvent(0.1, "OnRewardedVideoCompleted", 0, 0)
end

function OnRewardedVideoCompleted()
    if FBAdsIsPlaying == true then
        FBAdsIsPlaying = false
        XCLOG("ok in ActivityRewardedVideoAds OnRewardedVideoCompleted...")
        MainWindow:setDelayEvent(1, "ResumeBackgroundMusicWrapper", 0, 0)
        SendGetRewardFreeRequest()
    end
end

function ResumeBackgroundMusicWrapper()
    ResumeBackgroundMusic()
end

function DelayedLoadAd()
    if inLoadAdsCDTime == true then
        return
    end
    inLoadAdsCDTime = true;
    MainWindow:setDelayEvent(15, "LoadAdWrapper", 0, 0)
end

function LoadAdWrapper()
    inLoadAdsCDTime = false;
    LoadAdsServices()
end


function RefreshWindow()
    GetActivityConfigData()
    RefreshPanel()
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local activityID = 0
local maxRewardCount = 0
local rewardCount = 0
local lastRewardTime = 0



local configData = {}
local stateData = {}
local countDownData = nil

function GetActivityConfigData()
    local serverTime = DataCenterGetServerTime()
    local activityConfigJson    = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")
    -- XCLOG("GetActivityConfigData .... 1" .. activityConfigJson)
    local AllActivityConfigData = json4lua_decode(activityConfigJson)
    for i, currentData in ipairs(AllActivityConfigData) do        
        if currentData.type == "55" then
            configData = currentData
            XCLOG("GetActivityConfigData .... type == 55:" .. json4lua_encode(configData))
            break
        end
    end
    activityID = tonumber(configData.id)
    maxRewardCount = configData.rewards[1].MaxRewardCount
    XCLOG("OK in GetActivityConfigData activityID: " .. tostring(activityID))
    stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))
	XCLOG("stateData: "..tostring(json4lua_encode(stateData)))
	if stateData ~= nil and stateData ~= "" then 
        rewardCount = stateData.rewardCount
        lastRewardTime = stateData.lastRewardTime
    end

    local currentDayStartTimeStamp = getCurrentDayStartTimeStamp()
    XCLOG("lastRewardTime: "..tostring(lastRewardTime) .. " currentDayStartTimeStamp:" .. tostring(currentDayStartTimeStamp))
    XCLOG("serverTime: "..tostring(serverTime))
    if lastRewardTime < currentDayStartTimeStamp then
        XCLOG("set rewardCount = 0, keep lastRewardTime unchanged.");
        rewardCount = 0    
    end

    if countDownData == nil then
        countDownData = {}
    end
    local timeCDActual = math.max(0, serverTime - lastRewardTime)
    for i = 1, maxRewardCount do
        local timeCDNeeded = configData.rewards[1].RewardCds[i]
        if i > rewardCount then
            countDownData[i] = math.max(0, math.ceil(timeCDNeeded - timeCDActual))
        else
            countDownData[i] = 0
        end
    end    
    XCLOG("countDownData after copied: "..tostring(json4lua_encode(countDownData)))
end

function CountDownOnce()
    if rewardCount < maxRewardCount then    
        if countDownData ~= nil and countDownData[rewardCount+1] ~= nil then
            countDownData[rewardCount+1] = math.max(0, (countDownData[rewardCount+1] - 1))
            RefreshCountDown()
        end
    end
end

function SendGetRewardFreeRequest()
    MainWindow:setEnable(false)
    DelayedLoadAd()
	local requestData = {}
    requestData[1] = "Activity.drawFacebookAdvertiseReward"
    requestData[2] = {}
    requestData[2][1] = activityID
    requestData[2][2] = 0    
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("SendGetRewardFreeRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendGetRewardRequestCallBack", 1)
end

function SendGetRewardPayRequest()
    MainWindow:setEnable(false)
    -- DelayedLoadAd()
	local requestData = {}
    requestData[1] = "Activity.drawFacebookAdvertiseReward"
    requestData[2] = {}
    requestData[2][1] = activityID
    requestData[2][2] = 1
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("SendGetRewardPayRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendGetRewardRequestCallBack", 1)
end

function OnSendGetRewardRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendGetRewardRequestCallBack data:" .. tostring(dataJson))     
        XCLOG("OK in OnSendGetRewardRequestCallBack activityID:" .. tostring(activityID))     
        local callBackData = DataCenterJsonDecode(dataJson)  
        
        if GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID)) == nil then
            XCLOG("OK in OnSendGetRewardRequestCallBack ... UserArchive&&pay_activity&&" .. tostring(activityID) .. " is nil!!!")
            local allPayActivityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            XCLOG("OK in OnSendGetRewardRequestCallBack ... Before UPDATE All pay_activity json:" .. tostring(json4lua_encode(allPayActivityData)))
            
            allPayActivityData[tostring(activityID)] = callBackData.pay_activity            
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(allPayActivityData))
            GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            
            XCLOG("OK in OnSendGetRewardRequestCallBack ... After UPDATE All pay_activity json:" .. tostring(json4lua_encode(GetDataFromDataCenterByKey("UserArchive&&pay_activity"))))
        else
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(activityID), json4lua_encode(callBackData.pay_activity))
        end
        
        EnableTimer(UpdateTimer)
        RefreshWindow()

        local rewardsData = {}
    	local index = 0
    	for k, v in pairs(callBackData.items) do 
    		index = index + 1
    		rewardsData[index] = {}
    		rewardsData[index].id = tonumber(k)
    		rewardsData[index].value = v    		
    	end 
    	XCLOG("rewardsData : "..tostring(json4lua_encode(rewardsData)))
    	local bos = ByteArrayOutputStream()
    	bos:writeUTF8( json4lua_encode(rewardsData) )
        local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")   	
	        	
    else        
    	MainWindow:setEnable(true)
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local RewardTimeLeft = nil
local GetRewardPayButton = nil
local GetRewardFreeButton = nil
local GetRewardPayButtonSkipCoin = nil
local CountDownDesc = nil
local CountDownDigits = nil
function InitView()
    LeftPartView    = MainWindow_LeftPart
    RightPartView   = MainWindow_RightPart       
    RewardTimeLeft  = MainWindow_RightPart_Title1Number
    GetRewardPayButton = MainWindow_RightPart_GetRewardPayButton
    GetRewardFreeButton = MainWindow_RightPart_GetRewardFreeButton
    CountDownDesc = MainWindow_RightPart_CountDownDesc
    CountDownDigits = MainWindow_RightPart_CountDown
    GetRewardPayButtonSkipCoin = MainWindow_RightPart_GetRewardPayButtonSkipCoin

    InitItemGrid()
    CountDownDesc:setHide(true)
    CountDownDigits:setHide(true)
    GetRewardPayButton:setEnable(false)
    GetRewardFreeButton:setEnable(false)
    GetRewardPayButtonSkipCoin:setTouchEnable(0)
end

function ImgResourceInit()
    for i = 0, 9 do
        thisGroup:RetainImage(colorNumbers[i])
        thisGroup:RetainImage(whiteNumbers[i])
    end
    thisGroup:RetainImage(payButtonImage[0])
    thisGroup:RetainImage(payButtonImage[1])
    thisGroup:RetainImage(freeButtonImage[0])
    thisGroup:RetainImage(freeButtonImage[1])
end

function RefreshPanel()
    XCLOG("RefreshPanel...")
    local i = maxRewardCount - rewardCount
    if i > 9 then
        i = 9
    elseif i < 0 then
        i = 0
    end
    XCLOG("RefreshPanel...maxRewardCount:" .. tostring(maxRewardCount) .. " rewardCount:" .. tostring(rewardCount))
    XCLOG("RefreshPanel...i:" .. i)
    RewardTimeLeft:setImage(colorNumbers[i])

    local itemCount = #(configData.rewards[2])
    for i = 1, itemCount do
        local num = configData.rewards[2][i][2]
        local itemID = configData.rewards[2][i][1]        
        XCLOG("RefreshPanel... i:" .. tostring(i))
        XCLOG("RefreshPanel... i:" .. tostring(i) .. " itemID:" .. tostring(itemID) .. " num:" .. tostring(num))
        EnableGridItem(i, itemID, num)
    end
    GetRewardPayButtonSkipCoin:setText("x" .. tostring(configData.rewards[1].SkipPrice))

    RefreshCountDown()
end

function RefreshCountDown()
    if rewardCount >= maxRewardCount then
        -- run out of times
        CountDownDesc:setHide(true)
        CountDownDigits:setHide(true)
        GetRewardPayButton:setTextStateImage(0, payButtonImage[0])
        GetRewardPayButton:setTextStateImage(1, payButtonImage[0])
        GetRewardPayButton:setEnable(false)
        GetRewardFreeButton:setTextStateImage(0, freeButtonImage[0])
        GetRewardFreeButton:setTextStateImage(1, freeButtonImage[0])
        GetRewardFreeButton:setEnable(false)
    else            
        if countDownData[rewardCount+1] <= 0 then
            -- Count Down finished
            CountDownDesc:setHide(true)
            CountDownDigits:setHide(true)
            GetRewardPayButton:setTextStateImage(0, payButtonImage[1])
            GetRewardPayButton:setTextStateImage(1, payButtonImage[1])
            GetRewardPayButton:setEnable(true)
            if CheckAdsServiceAvailability() > 0 then
                -- Ads loaded successfully
                GetRewardFreeButton:setTextStateImage(0, freeButtonImage[1])
                GetRewardFreeButton:setTextStateImage(1, freeButtonImage[1])
                GetRewardFreeButton:setEnable(true)                
            else
                -- Ads not loaded, try reload
                XCLOG("ok in RefreshCountDown Try Reload Ad..........................................")
                DelayedLoadAd()
            end
        else
            -- Count down in progress
            CountDownDesc:setHide(false)
            CountDownDigits:setHide(false)
            GetRewardPayButton:setTextStateImage(0, payButtonImage[0])
            GetRewardPayButton:setTextStateImage(1, payButtonImage[0])
            GetRewardPayButton:setEnable(false)
            GetRewardFreeButton:setTextStateImage(0, freeButtonImage[0])
            GetRewardFreeButton:setTextStateImage(1, freeButtonImage[0])
            GetRewardFreeButton:setEnable(false)
            SetCountDownDigits(countDownData[rewardCount+1])            
        end
    end
end

function SetCountDownDigits(inputSec)
    -- XCLOG("ok in SetCountDownDigits .. inputSec:" .. tostring(inputSec))
    local hours = math.floor(inputSec / 3600)
    local minutes = math.floor((inputSec % 3600) / 60)
    local seconds = math.floor(inputSec  % 60)
    -- XCLOG("ok in SetCountDownDigits ..hours:" .. tostring(hours))
    -- XCLOG("ok in SetCountDownDigits ..minutes:" .. tostring(minutes))
    -- XCLOG("ok in SetCountDownDigits ..seconds:" .. tostring(seconds))

    local hour0 = whiteNumbers[math.floor(hours / 10)]    
    local hour1 = whiteNumbers[math.floor(hours % 10)]    
    local min0 = whiteNumbers[math.floor(minutes / 10)]    
    local min1 = whiteNumbers[math.floor(minutes % 10)]    
    local sec0 = whiteNumbers[math.floor(seconds / 10)]        
    local sec1 = whiteNumbers[math.floor(seconds % 10)]
    
    MainWindow_RightPart_CountDown_H0:setImage(hour0)
    MainWindow_RightPart_CountDown_H1:setImage(hour1)
    MainWindow_RightPart_CountDown_M0:setImage(min0)
    MainWindow_RightPart_CountDown_M1:setImage(min1)
    MainWindow_RightPart_CountDown_S0:setImage(sec0)
    MainWindow_RightPart_CountDown_S1:setImage(sec1)    
end

function OnClickGetRewardFreeButton(self)
    GetRewardPayButton:setTextStateImage(0, payButtonImage[0])
    GetRewardPayButton:setTextStateImage(1, payButtonImage[0])
    GetRewardPayButton:setEnable(false)
    GetRewardFreeButton:setTextStateImage(0, freeButtonImage[0])
    GetRewardFreeButton:setTextStateImage(1, freeButtonImage[0])
    GetRewardFreeButton:setEnable(false)
    PauseBackgroundMusic()
    FBAdsIsPlaying = true
    SelectAdsServiceAndShowAd()   
    DisableTimer(UpdateTimer) 
    -- OnRewardedVideoCompletedWrapper()
end

function OnClickGetRewardPayButton(self)
    GetRewardPayButton:setTextStateImage(0, payButtonImage[0])
    GetRewardPayButton:setTextStateImage(1, payButtonImage[0])
    GetRewardPayButton:setEnable(false)
    GetRewardFreeButton:setTextStateImage(0, freeButtonImage[0])
    GetRewardFreeButton:setTextStateImage(1, freeButtonImage[0])
    GetRewardFreeButton:setEnable(false)
    SendGetRewardPayRequest()
    DisableTimer(UpdateTimer)
end

-- *************************************************
-- Item Management Functions
-- *************************************************

local itemPixelSize = 85
local itemGridGap = 40
local itemNumberInRow = 4
local itemNumberInCol = 2
local itemGridWidth = itemPixelSize * itemNumberInRow + itemGridGap * (itemNumberInRow - 1)
local itemGridHeight = itemPixelSize * itemNumberInCol + itemGridGap * (itemNumberInCol - 1)
local ItemGrid = nil
local RewardGrid = {}

function InitItemGrid()
    ItemGrid = MainWindow_RightPart_ItemGrid
    for i = 1, 8 do
        RewardGrid[i] = {}
        
        local row = math.floor((i - 1) / itemNumberInRow)
        local col = mod((i - 1), itemNumberInRow)

        local pX = 0 + col * (itemPixelSize + itemGridGap)
        local pY = 0 + row * (itemPixelSize + itemGridGap)

        local baseview = AddView( ItemGrid, "itembaseview",  pX,  pY,  85,  85, false, false )
        RewardGrid[i].bv = baseview
        local bg = AddImageView(baseview, "bg", 1, 2,  85,  85, false, false, false, "png/ui/frames/item_bg.png")
        RewardGrid[i].bg = bg        
        local itemImg = AddImageView(baseview, "item", 6, 7,  74,  74, false, false, false, "", true)
        RewardGrid[i].item = itemImg
        local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "x0")
        RewardGrid[i].num = number
        baseview:setHide(true)
    end
    ItemGrid:setHide(false)
end

function EnableGridItem(index, itemID, itemNum)        
    local itemUrl = GetItemImageByID(itemID)    
    XCLOG("EnableGridItem... itemUrl:" .. tostring(itemUrl))
    thisGroup:RetainImage(itemUrl)
    RewardGrid[index].item:setImage(itemUrl)
    RewardGrid[index].num:setText("x".. tostring(itemNum))
    RewardGrid[index].bv:setHide(false)
end

function DisableGridItem(index, itemID, itemNum)        
    RewardGrid[index].bv:setHide(true)
end



-- ------------------------------------------------------------------------------------------------------------------------
-- ------------------------------------------------- Native Functions Wrappers    -----------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function SelectAdsServiceAndShowAd()
    CheckAdsServiceAvailability()
    if IsGoogleAdMobAdLoaded() == true then
        ShowGoogleAdMob()
    else
        ShowFacebookAN()
    end
end

function ShowFacebookAN()
    CurrentInProgressAdsProviderID = AdsProviderID_FacebookAudienceNetwork
    FBAudienceNetworkShowAd(FBADsServiceID_ActivityRewardedVideoAds)
end

function ShowGoogleAdMob()
    CurrentInProgressAdsProviderID = AdsProviderID_GoogleAdMob
    GoogleAdMobShowAd(FBADsServiceID_ActivityRewardedVideoAds)
end
    
function CheckAdsServiceAvailability()
    local AdsProviderAvailableIndex = 0
    AdsProviderAvailable = {}

    if IsFBAudienceNetworkAdLoaded() == true then 
        AdsProviderAvailableIndex = AdsProviderAvailableIndex + 1
        AdsProviderAvailable[AdsProviderAvailableIndex] = AdsProviderID_FacebookAudienceNetwork
    end

    if IsGoogleAdMobAdLoaded() == true then 
        AdsProviderAvailableIndex = AdsProviderAvailableIndex + 1
        AdsProviderAvailable[AdsProviderAvailableIndex] = AdsProviderID_GoogleAdMob
    end

    return AdsProviderAvailableIndex
end

function LoadAdsServices()
    if IsFBAudienceNetworkAdLoaded() == false then
        FBAudienceNetworkLoadAd()
    end

    if IsGoogleAdMobAdLoaded() == false then
        GoogleAdMobLoadAd()
    end
end







-- {
--     "title":"广告活动",
--     "id":"22",
--     "content":"广告活动",
--     "startTime":"1577840400",
--     "type":"55",
--     "rewards":
--     [
--         {
--             "MaxRewardCount":"10",
--             "ShowLevel":"5",
--             "RewardCds":["60","120","180","240","300","360","420","480","540","600"],
--             "OpenLevel":"10",
--             "SkipPrice":500
--         },
--         [
--             ["21","100","100"],
--             ["5004","100","100"],
--             ["21","200","100"],
--             ["21","300","100"],
--             ["21","400","100"],
--             ["21","500","100"],
--             ["21","600","100"],
--             ["21","700","100"]
--         ]
--     ],
--     "endTime":"2524611600",
--     "endZone":"0",
--     "startZone":"0"
-- }

