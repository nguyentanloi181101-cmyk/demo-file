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

local dayNumberImage = {}
dayNumberImage[0] = "png/ui/windows/Activity7days/0.png"
dayNumberImage[1] = "png/ui/windows/Activity7days/1.png"
dayNumberImage[2] = "png/ui/windows/Activity7days/2.png"
dayNumberImage[3] = "png/ui/windows/Activity7days/3.png"
dayNumberImage[4] = "png/ui/windows/Activity7days/4.png"
dayNumberImage[5] = "png/ui/windows/Activity7days/5.png"
dayNumberImage[6] = "png/ui/windows/Activity7days/6.png"
dayNumberImage[7] = "png/ui/windows/Activity7days/7.png"
dayNumberImage[8] = "png/ui/windows/Activity7days/8.png"
dayNumberImage[9] = "png/ui/windows/Activity7days/9.png"

local boxImage = {}
boxImage[0] = "png/ui/windows/Activity7days/box.png"
boxImage[1] = "png/ui/windows/Activity7days/boxOpened.png"

local eventButtonImage = {}
eventButtonImage[0] = "png/ui/windows/Activity7days/eventButton.png"
eventButtonImage[1] = "png/ui/windows/Activity7days/eventButton-off.png"

local getRewardButtonImage = {}
getRewardButtonImage[0] = "png/ui/windows/Activity7days/get-off.png"
getRewardButtonImage[1] = "png/ui/windows/Activity7days/get.png"

local eventImage = {}
eventImage[1] = "png/ui/windows/Activity7days/Event1.png"
eventImage[2] = "png/ui/windows/Activity7days/Event2.png"
eventImage[3] = "png/ui/windows/Activity7days/Event3.png"
eventImage[4] = "png/ui/windows/Activity7days/Event4.png"

local dayImage = "png/ui/windows/Activity7days/day.png"
local dayBgImage = "png/ui/windows/Activity7days/dayBg.png"
local daysBgImage = "png/ui/windows/Activity7days/daysBg.png"

local rewardItemBgFile = "png/ui/windows/Activity7days/itemBg.png"

local progress = "png/ui/windows/Activity7days/progress.png"
local progressBg = "png/ui/windows/Activity7days/progressBg.png"

local checkMark = "png/ui/icons/check_mark.png"

local ActivityDays = 7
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
local firstLoaded = true

-- *************************************************
-- UI Group General Functions
-- *************************************************
local UpdateTimer = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    -- sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	-- sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    RefreshWindow()    
end

function onHide()
    ClearWindow()
end

function onLoad()    
    thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitView()
    ImgResourceInit()
    AnimateOnShowInitialization()
    -- UpdateTimer = RegistTimerEvent(1, UpdateTimerFunction, nil)
    -- EnableTimer(UpdateTimer)
    -- UpdateTimer = thisGroup:StoneTimerRegisterCallBack("UpdateTimerFunction", 1.0, false)
    -- StoneTimerEnableTimer(UpdateTimer)
end

function UpdateTimerFunction()    
    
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


function RefreshWindow()
    GetActivityConfigDataAndRefreshPanel()
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local activityID = 0
local maxRewardCount = 0
local rewardCount = 0
local lastRewardTime = 0



local configData = nil
local rewardConfigData = nil
local progressConfigData = nil
local payKeys = {}
local stateData = nil

function GetActivityConfigDataAndRefreshPanel()
    local serverTime = DataCenterGetServerTime()
    if rewardConfigData == nil and progressConfigData == nil then
        local activityConfigJson    = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")
        XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... 1" .. activityConfigJson)
        local AllActivityConfigData = json4lua_decode(activityConfigJson)
        for i, currentData in ipairs(AllActivityConfigData) do        
            if currentData.type == "56" then
                configData = currentData
                break
            end
        end	
        -- XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... configData:" .. json4lua_encode(configData))
        activityID = tonumber(configData.id)
        rewardConfigData, progressConfigData = MarshalRewardConfigData(configData.rewards)
        XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... rewardConfigData:" .. json4lua_encode(rewardConfigData))
        XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... progressConfigData:" .. json4lua_encode(progressConfigData))
        FillProgressBarAndBoxes()
    end
	
    -- stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))    
    -- if stateData == nil then
        SendGetCurrentActivityDataRequest()
    -- else
    --     XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... stateData: "..tostring(json4lua_encode(stateData)))
    --     RefreshPanel()
    -- end
end

function MarshalRewardConfigData(before)
    local rewardAfter = {}
    local progressAfter = {}
    local progressAfterIndex = 1
    local dayCursor = 1
    local perDayRewardItemIndices = {}
    for i = 1, 7 do
        perDayRewardItemIndices[i] = 1
        rewardAfter[i] = {}
    end

    for i, currentData in ipairs(before) do
        local rewardId = currentData.id
        if rewardId ~= nil then
            -- reward items
            dayCursor = currentData.day
            -- XCLOG("ok in MarshalRewardConfigData i:" .. i .. " rewardId:" .. tostring(rewardId) .. " dayCursor:" .. tostring(dayCursor))            
            -- XCLOG("ok in MarshalRewardConfigData perDayRewardItemIndices[dayCursor]:" .. tostring(perDayRewardItemIndices[dayCursor]))     
            rewardAfter[dayCursor][perDayRewardItemIndices[dayCursor]] = currentData
            perDayRewardItemIndices[dayCursor] = perDayRewardItemIndices[dayCursor] + 1
        else
            progressAfter[progressAfterIndex] = currentData
            progressAfterIndex = progressAfterIndex + 1
        end        
    end
    
    -- XCLOG("ok in MarshalRewardConfigData rewardAfter : " .. tostring(json4lua_encode(rewardAfter)))
    -- XCLOG("ok in MarshalRewardConfigData progressAfter : " .. tostring(json4lua_encode(progressAfter)))
	return rewardAfter, progressAfter
end

function SortItemByPay(a, b)
	return a.pay < b.pay
end

function CheckAvailableReward(day)    
    XCLOG("ok in CheckAvailableReward... day:" .. tostring(day) .. "=====================")
    local result = 0            
    for index, rewardItemConfigData in ipairs(rewardConfigData[day]) do 
        -- XCLOG("ok in CheckAvailableReward... rewardItemConfigData:" .. json4lua_encode(rewardItemConfigData))        
        local rewardId = tostring(rewardItemConfigData.id)
        local conditionId = tostring(rewardItemConfigData.condition)
        local progressNeeded = rewardItemConfigData.count
                                
        if stateData ~= nil
            and stateData["tasks"] ~= nil 
            and stateData["tasks"][conditionId] ~= nil 
            and stateData["tasks"][conditionId][rewardId] ~= nil then
            local rewardStateData = stateData["tasks"][conditionId][rewardId]
            if (rewardStateData.progress >= rewardItemConfigData.count) and (rewardStateData.reward == 0) then                
                result = result + 1       
                -- XCLOG("ok in CheckAvailableReward... result + 1 : " .. tostring(result))
            end            
        end        
    end
    return result
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local boxProgressBar = nil
local progressBarMaxWidth = 0
local progressBarMaxHeight = 0
local configDataMaxPoint = 0
local boxesCount = 0
local boxesRoot = nil
local boxes = {}
local dayFlags = {}
local eventsButtons = {}
local rewardScrollView = {}
local rewardLists = {}
local currentSelectedDay = 1
local currentSelectedEvent = 1

function InitView()
    LeftPartView    = MainWindow_LeftPart
    RightPartView   = MainWindow_RightPart
    boxProgressBar = MainWindow_RightPart_Content_ProgressBar
    --boxProgressBar:getWidth()
    progressBarMaxWidth = 472 
    progressBarMaxHeight = boxProgressBar:getHeight()
    boxesRoot = MainWindow_RightPart_Content_Boxes    

    local i = 1
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_1
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_1
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_1
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_1
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r1
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt1
    i = 2
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_2
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_2
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_2
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_2
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r2
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt2
    i = 3
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_3
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_3
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_3
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_3
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r3
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt3
    i = 4
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_4
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_4
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_4
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_4
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r4
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt4
    i = 5
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_5
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_5
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_5
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_5
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r5
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt5
    i = 6
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_6
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_6
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_6
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_6
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r6
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt6
    i = 7
    dayFlags[i] = {}
    dayFlags[i].bg = MainWindow_RightPart_Content_Days_DayBg_7
    dayFlags[i].word = MainWindow_RightPart_Content_Days_DayWord_7
    dayFlags[i].number = MainWindow_RightPart_Content_Days_DayNumber_7
    dayFlags[i].button = MainWindow_RightPart_Content_Days_DayButton_7
    dayFlags[i].redPointBg = MainWindow_RightPart_Content_Days_DayButton_r7
    dayFlags[i].redPointText = MainWindow_RightPart_Content_Days_DayButton_rt7

    eventsButtons[1] = MainWindow_RightPart_Content_Events_1
    eventsButtons[2] = MainWindow_RightPart_Content_Events_2
    eventsButtons[3] = MainWindow_RightPart_Content_Events_3
    eventsButtons[4] = MainWindow_RightPart_Content_Events_4

    rewardScrollView[1] = MainWindow_RightPart_Content_Rewards_1
    rewardScrollView[2] = MainWindow_RightPart_Content_Rewards_2
    rewardScrollView[3] = MainWindow_RightPart_Content_Rewards_3
    rewardScrollView[4] = MainWindow_RightPart_Content_Rewards_4

    rewardLists[1] = {}
    rewardLists[2] = {}
    rewardLists[3] = {}
    rewardLists[4] = {}        
end

function ImgResourceInit()            
    for i = 0, 9 do
        thisGroup:RetainImage(dayNumberImage[i])
    end
    for i = 0, 1 do
        XCLOG("ok in ImgResourceInit ...i:" .. tostring(i))
        thisGroup:RetainImage(boxImage[i])
        thisGroup:RetainImage(eventButtonImage[i])
        thisGroup:RetainImage(getRewardButtonImage[i])
    end
    for i = 1, 4 do
        thisGroup:RetainImage(eventImage[i])
    end
    
    thisGroup:RetainImage(dayImage)   
    thisGroup:RetainImage(dayBgImage)
    thisGroup:RetainImage(daysBgImage)
    thisGroup:RetainImage(rewardItemBgFile)
    thisGroup:RetainImage(progress) 
    thisGroup:RetainImage(progressBg)    
    thisGroup:RetainImage(checkMark)
end

function RefreshPanel()
    XCLOG("RefreshPanel...")
    if firstLoaded == true then
        firstLoaded = false
        OnDayButtonPressed(dayFlags[1].button)
        OnEventButtonPressed(eventsButtons[1])
    else
        FillRewardItems(currentSelectedDay, false)
    end
    RefreshRedPoints()
end

function RefreshRedPoints()
    for i = 1, 7 do
        local res = CheckAvailableReward(i)
        if res <= 0 then
            dayFlags[i].redPointBg:setHide(true)
            dayFlags[i].redPointText:setHide(true)
        else
            if res > 99 then
                dayFlags[i].redPointText:setText("...")
            else
                dayFlags[i].redPointText:setText(tostring(res))
            end
            dayFlags[i].redPointBg:setHide(false)
            dayFlags[i].redPointText:setHide(false)
        end
    end
end

function OnDayButtonPressed(btn)
    local btnIndex = tonumber(btn:getTag())
    XCLOG("ok in OnDayButtonPressed... btnIndex:" .. tostring(btnIndex))
    for i = 1, 7 do        
        if i == btnIndex then            
            dayFlags[i].bg:setGrey(false)
            dayFlags[i].word:setGrey(false)
            dayFlags[i].number:setGrey(false)  
            currentSelectedDay = i                     
        else
            dayFlags[i].bg:setGrey(true)
            dayFlags[i].word:setGrey(true)
            dayFlags[i].number:setGrey(true) 
        end
    end
    FillRewardItems(currentSelectedDay, true)
end

function OnEventButtonPressed(btn)
    local btnIndex = tonumber(btn:getTag())
    local button = nil
    for i = 1, 4 do
        button = eventsButtons[i]
        if i == btnIndex then
            button:setTextStateImage(0, eventButtonImage[0])
            button:setTextStateImage(1, eventButtonImage[0])
            rewardScrollView[i]:setHide(false)            
            currentSelectedEvent = i
        else
            button:setTextStateImage(0, eventButtonImage[1])
            button:setTextStateImage(1, eventButtonImage[1])
            rewardScrollView[i]:setHide(true)            
        end
    end
end

function OnGetRewardBtnClicked(btn)
    local dataJson = btn:getTag()
    XCLOG("ok in OnGetRewardBtnClicked... dataJson:" .. tostring(dataJson))
    local tagData = json4lua_decode(dataJson)
    SendGetRewardRequest(tagData.condition, tagData.id)
end


-- 7日限时任务活动
-- 领取任务奖励接口
-- Activity.drawLimited7dayTaskReward
-- 参数1 活动id
-- 参数2 任务条件id
-- 参数3 任务id
function SendGetRewardRequest(conditionId, rewardId)
    MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.drawLimited7dayTaskReward"
    requestData[2] = {}
    requestData[2][1] = activityID
    requestData[2][2] = conditionId
    requestData[2][3] = rewardId    
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("SendGetRewardRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendGetRewardRequestCallback", 1)    
end

function OnSendGetRewardRequestCallback(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendGetRewardRequestCallback data:" .. tostring(dataJson))     
        XCLOG("OK in OnSendGetRewardRequestCallback activityID:" .. tostring(activityID))     
        local callBackData = DataCenterJsonDecode(dataJson)  
        
        if GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID)) == nil then
            XCLOG("OK in OnSendGetRewardRequestCallback ... UserArchive&&pay_activity&&" .. tostring(activityID) .. " is nil!!!")
            local allPayActivityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            XCLOG("OK in OnSendGetRewardRequestCallBack ... Before UPDATE All pay_activity json:" .. tostring(json4lua_encode(allPayActivityData)))
            
            allPayActivityData[tostring(activityID)] = callBackData.pay_activity            
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(allPayActivityData))
            GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            
            XCLOG("OK in OnSendGetRewardRequestCallBack ... After UPDATE All pay_activity json:" .. tostring(json4lua_encode(GetDataFromDataCenterByKey("UserArchive&&pay_activity"))))
        else
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(activityID), json4lua_encode(callBackData.pay_activity))
        end
                
        RefreshWindow()

        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
	        	
    else        
    	MainWindow:setEnable(true)
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- 获取指定id的活动数据
-- User.getPayActivityDataById
-- 参数1  活动id
function SendGetCurrentActivityDataRequest()
    MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "User.getPayActivityDataById"
    requestData[2] = {}
    requestData[2][1] = activityID        
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("SendGetCurrentActivityDataRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendGetCurrentActivityDataRequestCallback", 1)    
end

function OnSendGetCurrentActivityDataRequestCallback(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        -- XCLOG("OK in OnSendGetCurrentActivityDataRequestCallback data:" .. tostring(dataJson))     
        -- XCLOG("OK in OnSendGetCurrentActivityDataRequestCallback activityID:" .. tostring(activityID))     
        local callBackData = DataCenterJsonDecode(dataJson)  
        
        if GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID)) == nil then
            -- XCLOG("OK in OnSendGetRewardRequestCallback ... UserArchive&&pay_activity&&" .. tostring(activityID) .. " is nil!!!")
            local allPayActivityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            -- XCLOG("OK in OnSendGetRewardRequestCallBack ... Before UPDATE All pay_activity json:" .. tostring(json4lua_encode(allPayActivityData)))
            
            allPayActivityData[tostring(activityID)] = callBackData            
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(allPayActivityData))
            GetDataFromDataCenterByKey("UserArchive&&pay_activity")            
            -- XCLOG("OK in OnSendGetRewardRequestCallBack ... After UPDATE All pay_activity json:" .. tostring(json4lua_encode(GetDataFromDataCenterByKey("UserArchive&&pay_activity"))))
        else
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(activityID), json4lua_encode(callBackData))
        end

        stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID)) 
        XCLOG("OK in OnSendGetCurrentActivityDataRequestCallback .. stateData: "..tostring(json4lua_encode(stateData)))

        RefreshBoxesAndProgressPar()
        RefreshPanel()
    else        
    	MainWindow:setEnable(true)
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end



-- *************************************************
-- Item Management Functions
-- *************************************************
local itemGap = 1

function InitRewardItemList()        
end

FONT_TYPE = "Default-16"
FONT_SIZE = 16

function FillRewardItems(day, ScrollOnTop)
    -- rewardConfigData[day]
    XCLOG("ok in FillRewardItems... day:" .. tostring(day) .. "=====================")
    local itemSlotIndex = {}
    itemSlotIndex[1] = 1
    itemSlotIndex[2] = 1
    itemSlotIndex[3] = 1
    itemSlotIndex[4] = 1
    for index, rewardItemConfigData in ipairs(rewardConfigData[day]) do 
        -- {"items":{"21":100,"11":100,"5004":10,"5003":10},"type":1,"condition":106,"day":1,"count":1,"tab":1,"id":1001,"point":5}
        XCLOG("ok in FillRewardItems... rewardItemConfigData:" .. json4lua_encode(rewardItemConfigData))
        local tab = rewardItemConfigData.tab
        local slotIndex = itemSlotIndex[tab]
        local rewardId = tostring(rewardItemConfigData.id)
        local conditionId = tostring(rewardItemConfigData.condition)
        local progressNeeded = rewardItemConfigData.count
        if rewardLists[tab][slotIndex] == nil then               
            rewardLists[tab][slotIndex] = CreateOneRewardItem(rewardScrollView[tab], tostring(rewardId), tostring(rewardId), (slotIndex - 1)*(133 + itemGap))
        end

        local currentButton = rewardLists[tab][slotIndex].btn
        local currentButtonText = rewardLists[tab][slotIndex].btnText
        local currentCheckMark = rewardLists[tab][slotIndex].checked
        local currentRI = rewardLists[tab][slotIndex].ri
        local currentNM = rewardLists[tab][slotIndex].nm
        
        local tagData = {}
        tagData.condition = conditionId
        tagData.id = rewardId
        local tagDataJson = json4lua_encode(tagData)
        XCLOG("ok in FillRewardItems... tagDataJson:" .. tostring(tagDataJson))
        currentButton:setTag(tagDataJson)

        local gotReward = false
        local rewardAvailable = false       
        local currentProgress = 0                 
        if stateData ~= nil
            and stateData["tasks"] ~= nil 
            and stateData["tasks"][conditionId] ~= nil 
            and stateData["tasks"][conditionId][rewardId] ~= nil then
            local rewardStateData = stateData["tasks"][conditionId][rewardId]            
            gotReward = (rewardStateData.reward == 1)
            currentProgress = rewardStateData.progress
            rewardAvailable = (currentProgress >= progressNeeded)
            XCLOG("ok in FillRewardItems... setting reward state. gotReward:" .. tostring(gotReward) .. " currentProgress:" .. tostring(currentProgress) .. " progressNeeded:" .. tostring(progressNeeded))
        end

        if gotReward == true then
            XCLOG("ok in FillRewardItems setting button A")
            currentButton:setStateImage(0, getRewardButtonImage[1])
            currentButton:setStateImage(1, getRewardButtonImage[1])            
            currentButton:setEnable(false)
            currentButtonText:setHide(true)
            currentCheckMark:setHide(false)
        else
            if rewardAvailable == true then
                XCLOG("ok in FillRewardItems setting button B")
                currentButton:setStateImage(0, getRewardButtonImage[1])
                currentButton:setStateImage(1, getRewardButtonImage[1])            
                currentButton:setEnable(true)                
            else
                XCLOG("ok in FillRewardItems setting button C")
                currentButton:setStateImage(0, getRewardButtonImage[0])
                currentButton:setStateImage(1, getRewardButtonImage[0])            
                currentButton:setEnable(false)
            end
            currentButtonText:setHide(false)
            currentCheckMark:setHide(true)
        end
        
        local itemIndex = 1            
        for k, v in pairs(rewardItemConfigData.items) do
            local itemUrl = GetItemImageByID(k)    
            XCLOG("ok in FillRewardItems... i:" .. tostring(i) .. " j:" .. tostring(j) .." k:" .. tostring(k) .. " v:" .. tostring(v) .. " itemUrl:" .. tostring(itemUrl))
            thisGroup:RetainImage(itemUrl)
            currentRI[itemIndex].item:setImage(itemUrl)
            currentRI[itemIndex].num:setText("x".. tostring(v))   
            currentRI[itemIndex].bv:setHide(false)
            itemIndex = itemIndex + 1
        end
        for i = itemIndex, 5 do
            currentRI[i].bv:setHide(true)
        end        

        local progressLabel = currentNM
        if gotReward == false then            
            progressLabel:rtClear()
            -- progressLabel:rtAppendText(GetMultiLang("ml_VipWeeklyGifts&&ContinuousPay"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")            
            -- progressLabel:rtAppendText(tostring(payKeys[i]) ..GetMultiLang("ml_GeneralLang&&money_unit") , FONT_TYPE, FONT_SIZE, FONT_COLOR_CYAN, "")    
            -- progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&get_btn_label") .. " : ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")                    
            local progressLabelColor = FONT_COLOR_GREEN
            local totalLabelColor = FONT_COLOR_GREEN
            if rewardAvailable then
                progressLabelColor = FONT_COLOR_GREEN
                totalLabelColor = FONT_COLOR_GREEN                
            else
                progressLabelColor = FONT_COLOR_RED
                totalLabelColor = FONT_COLOR_WHITE                
            end
            progressLabel:rtAppendText(currentProgress, FONT_TYPE, FONT_SIZE, progressLabelColor, "")            
            progressLabel:rtAppendText(" / " .. tostring(progressNeeded), FONT_TYPE, FONT_SIZE, totalLabelColor, "")
            -- progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&day_unit") , FONT_TYPE, FONT_SIZE, totalLabelColor, "")
            progressLabel:setHide(false)
        else
            progressLabel:setHide(true)
        end

        itemSlotIndex[tab] = itemSlotIndex[tab] + 1
    end

    for i = 1, 4 do    
        rewardScrollView[i]:setSize(rewardScrollView[i]:getWidth(),rewardScrollView[i]:getHeight())
        if ScrollOnTop then
            rewardScrollView[i]:scrollToTop()    
        end
    end
end

function ArrayContains(array, value)    
    for i, v in ipairs(array) do
        if v == value then
            return true
        end
    end
    return false
end

function CreateOneRewardItem(parentView, tag, btnTag, y)
    -- XCLOG("ok in CreateOneRewardItem... tag:" .. tostring(tag) .. " y:" .. tostring(y))
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 605, 133, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 605, 133, false, false, false, rewardItemBgFile, false)    
    obj.nm = AddRichTextView(obj.bv, tag, 30, 5, 500, 20, false, FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    obj.ri = CreateFiveRewardObjects(obj.bv)    
    obj.btn = AddButtonView(obj.bv, btnTag, 480, 50, 96, 44, "OnGetRewardBtnClicked", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
    obj.btnText = AddLabelView(obj.bv, btnTag, 480, 50, 96, 44, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivityGambleWindow&&getReward"))
    obj.btnText:setTouchEnable(0)
    obj.checked = AddImageView(obj.bv, tag, 480+25, 50, 45, 41, false, false, false, checkMark, false)
    return obj
end

function CreateFiveRewardObjects(parentView)
    local objList = {}
    local pX = 15
    for i = 1, 5 do       
        objList[i] = {} 
        local baseview = AddView( parentView, "itembaseview",  pX,  28,  85,  85, false, false )
        objList[i].bv = baseview
        local bg = AddImageView(baseview, "bg", 1, 2,  85,  85, false, false, false, "png/ui/frames/item_bg.png")
        objList[i].bg = bg        
        local itemImg = AddImageView(baseview, "item", 6, 7,  74,  74, false, false, false, "", true)
        objList[i].item = itemImg
        local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "x0")
        objList[i].num = number
        pX = pX + (85 + 5)
        baseview:setHide(false)
    end
    return objList
end

-- [{"items":[],"point":10,"type":2},{"items":[],"point":25,"type":2},{"items":[],"point":50,"type":2},{"items":[],"point":100,"type":2}]
function FillProgressBarAndBoxes()    
    boxesCount = #(progressConfigData)
    XCLOG("OK in FillProgressBarAndBoxes...boxesCount:" .. tostring(boxesCount))
    configDataMaxPoint = progressConfigData[boxesCount].point
    local maxClosedBoxPositionX = MainWindow_RightPart_Content_Boxes_lastClose:getX()
    local maxClosedBoxPositionY = MainWindow_RightPart_Content_Boxes_lastClose:getY()
    local maxOpenedBoxPositionX = MainWindow_RightPart_Content_Boxes_lastOpen:getX()
    local maxOpenedBoxPositionY = MainWindow_RightPart_Content_Boxes_lastOpen:getY()
    local maxBoxButtonPositionX = MainWindow_RightPart_Content_Boxes_lastButton:getX()
    local maxBoxButtonPositionY = MainWindow_RightPart_Content_Boxes_lastButton:getY()
    local maxBoxPointPositionX = MainWindow_RightPart_Content_Boxes_lastPoint:getX()
    local maxBoxPointPositionY = MainWindow_RightPart_Content_Boxes_lastPoint:getY()
    local ButtonXDiff = maxClosedBoxPositionX - maxBoxButtonPositionX
    local PointXDiff = maxClosedBoxPositionX - maxBoxPointPositionX
    
    local boxesSlotIndex = 1
    for i = 1, boxesCount - 1 do
        local point = progressConfigData[i].point
        local progressRatio = point / configDataMaxPoint
        if boxes[boxesSlotIndex] == nil then
            XCLOG("OK in FillProgressBarAndBoxes...boxesCount:" .. tostring(boxesCount))            
            local pX = progressRatio * maxClosedBoxPositionX
            boxes[boxesSlotIndex] = {}
            boxes[boxesSlotIndex].closed = AddImageView(boxesRoot, tostring(i), pX, maxClosedBoxPositionY, 51, 45, false, false, false, "png/ui/windows/Activity7days/box.png", false)
            boxes[boxesSlotIndex].opened = AddImageView(boxesRoot, tostring(i), pX - 5, maxOpenedBoxPositionY, 61, 48, true, false, false, "png/ui/windows/Activity7days/boxOpened.png", false)
            boxes[boxesSlotIndex].button = AddButtonView(boxesRoot, tostring(point), pX - ButtonXDiff, maxBoxButtonPositionY, 70, 70, "OnBoxBtnClicked", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
            boxes[boxesSlotIndex].point = AddLabelView(boxesRoot, tostring(i), pX - PointXDiff, maxBoxPointPositionY, 70, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, tostring(point))            
            boxes[boxesSlotIndex].point:setTouchEnable(0)
        end
        boxesSlotIndex = boxesSlotIndex + 1
    end
    boxes[boxesSlotIndex] = {}
    boxes[boxesSlotIndex].closed = MainWindow_RightPart_Content_Boxes_lastClose
    boxes[boxesSlotIndex].opened = MainWindow_RightPart_Content_Boxes_lastOpen
    boxes[boxesSlotIndex].button = MainWindow_RightPart_Content_Boxes_lastButton
    boxes[boxesSlotIndex].point = MainWindow_RightPart_Content_Boxes_lastPoint    
    boxes[boxesSlotIndex].button:setTouchEnable(0)
    boxes[boxesSlotIndex].point:setTouchEnable(0)
    boxes[boxesSlotIndex].point:setText(tostring(configDataMaxPoint))
end



function RefreshBoxesAndProgressPar()
    local currentPoint = 0
    if stateData ~= nil and stateData["point"] ~= nil then
        currentPoint = stateData["point"]
    end
    -- boxProgressBar:setSize((currentPoint/configDataMaxPoint) * progressBarMaxWidth, progressBarMaxHeight)
    local currentWidth = boxProgressBar:getWidth()
    boxProgressBar:setValueTrans(currentWidth, (currentPoint/configDataMaxPoint) * progressBarMaxWidth, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 2.0, 0, "", "OnBoxProgressBarTrans", "", 0)

    for i = 1, boxesCount do
        local availability = false        
        local gotRewarded = false         
        local configPoint = progressConfigData[i].point
        if stateData ~= nil and stateData["pointRewards"] ~= nil then
            availability = currentPoint >= configPoint
            gotRewarded = ArrayContains(stateData["pointRewards"], configPoint)
        end
        if gotRewarded == true then
            boxes[i].closed:setHide(true)
            boxes[i].opened:setHide(false)
            boxes[i].button:setHide(true)
        else
            boxes[i].closed:setHide(false)
            boxes[i].opened:setHide(true)
            if availability == true then                                
                boxes[i].button:setHide(false)
                boxes[i].closed:setGrey(false)
            else                
                boxes[i].button:setHide(true)
                boxes[i].closed:setGrey(true)
            end
        end
    end     
end

function OnBoxProgressBarTrans(ft, c, ud)    
    boxProgressBar:setSize(c, progressBarMaxHeight)
end

function OnBoxBtnClicked(btn)
    local point = tonumber(btn:getTag())
    if point ~= nil then
        MainWindow:setEnable(false)
        local requestData = {}
        requestData[1] = "Activity.drawLimited7dayPointReward"
        requestData[2] = {}
        requestData[2][1] = activityID   
        requestData[2][2] = point      
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG("OnBoxBtnClicked.."..tostring(requestDataJsonStr))
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnBoxBtnClickedCallback", 1) 
    end
end

function OnBoxBtnClickedCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnBoxBtnClickedCallback data:" .. tostring(dataJson))     
        XCLOG("OK in OnBoxBtnClickedCallback activityID:" .. tostring(activityID))     
        local callBackData = DataCenterJsonDecode(dataJson)  
        
        -- if GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID)) == nil then
        --     XCLOG("OK in OnSendGetRewardRequestCallback ... UserArchive&&pay_activity&&" .. tostring(activityID) .. " is nil!!!")
        --     local allPayActivityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity")
        --     XCLOG("OK in OnSendGetRewardRequestCallBack ... Before UPDATE All pay_activity json:" .. tostring(json4lua_encode(allPayActivityData)))
            
        --     allPayActivityData[tostring(activityID)] = callBackData.pay_activity            
        --     DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(allPayActivityData))
        --     GetDataFromDataCenterByKey("UserArchive&&pay_activity")
            
        --     XCLOG("OK in OnSendGetRewardRequestCallBack ... After UPDATE All pay_activity json:" .. tostring(json4lua_encode(GetDataFromDataCenterByKey("UserArchive&&pay_activity"))))
        -- else
        --     DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(activityID), json4lua_encode(callBackData.pay_activity))
        -- end
                
        -- RefreshBoxesAndProgressPar()

        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)                
    else        
        MainWindow:setEnable(true)
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end



-- 7日限时任务活动
-- 领取任务奖励接口
-- Activity.drawLimited7dayTaskReward
-- 参数1  活动id
-- 参数2 任务条件id
-- 参数3 任务id

-- 领取积分奖励接口
-- Activity.drawLimited7dayPointReward
-- 参数1  活动id
-- 参数2 积分值

-- 获取指定id的活动数据
-- User.getPayActivityDataById
-- 参数1  活动id




















