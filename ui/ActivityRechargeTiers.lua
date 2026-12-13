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



local tierButtonImage = {}
tierButtonImage[0] = "png/ui/windows/ActivityRechargeTiers/target-off.png"
tierButtonImage[1] = "png/ui/windows/ActivityRechargeTiers/target.png"

local getRewardButtonImage = {}
getRewardButtonImage[0] = "png/ui/windows/ActivityRechargeTiers/get-off.png"
getRewardButtonImage[1] = "png/ui/windows/ActivityRechargeTiers/get.png"

local rewardItemBgFile = "png/ui/windows/ActivityRechargeTiers/rewardItemBg.png"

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
    GetActivityConfigData()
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
local payKeys = {}
local stateData = nil

function GetActivityConfigData()
    local serverTime = DataCenterGetServerTime()
    local activityConfigJson    = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")
    XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... 1" .. activityConfigJson)
    local AllActivityConfigData = json4lua_decode(activityConfigJson)
    for i, currentData in ipairs(AllActivityConfigData) do        
        if currentData.type == "8" then
            configData = currentData
            break
        end
	end	
	XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... configData:" .. json4lua_encode(configData))
	activityID = tonumber(configData.id)
    rewardConfigData = MarshalRewardConfigData(configData.rewards)
    
    SendGetCurrentActivityDataRequest()
	-- stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))
	-- XCLOG("OK in ActivityRechargeTiers GetActivityConfigData .... stateData: "..tostring(json4lua_encode(stateData)))	
end

function MarshalRewardConfigData(before)
    local after = {}    
    local payKeyIndices = 1
    for i, currentData in ipairs(before) do        
        local pp = tostring(currentData.pay)
        if after[pp] == nil then
            after[pp] = {}
            payKeys[payKeyIndices] = pp
            payKeyIndices = payKeyIndices + 1
        end
        after[pp][tonumber(currentData.day)] = currentData        
    end

    -- for i, pay in ipairs(payKeys) do
    --     XCLOG("OK in ActivityRechargeTiers MarshalRewardConfigData pay:" .. tostring(pay))
    -- end
    XCLOG("ok in MarshalRewardConfigData after : " .. tostring(json4lua_encode(after)))
	return after 
end

function SortItemByPay(a, b)
	return a.pay < b.pay
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local rewardContent = nil

function InitView()
    LeftPartView    = MainWindow_LeftPart
    RightPartView   = MainWindow_RightPart       

    rewardContent = {}
    rewardContent[1] = {}
    rewardContent[2] = {}
    rewardContent[3] = {}
    rewardContent[4] = {}

    rewardContent[1].tagButton = MainWindow_RightPart_Content_TierButtons_1
    rewardContent[2].tagButton = MainWindow_RightPart_Content_TierButtons_2
    rewardContent[3].tagButton = MainWindow_RightPart_Content_TierButtons_3
    rewardContent[4].tagButton = MainWindow_RightPart_Content_TierButtons_4

    rewardContent[1].tagButtonLabel = MainWindow_RightPart_Content_TierButtons_tierLabel1
    rewardContent[2].tagButtonLabel = MainWindow_RightPart_Content_TierButtons_tierLabel2
    rewardContent[3].tagButtonLabel = MainWindow_RightPart_Content_TierButtons_tierLabel3
    rewardContent[4].tagButtonLabel = MainWindow_RightPart_Content_TierButtons_tierLabel4

    rewardContent[1].rewardScrollView = MainWindow_RightPart_Content_Rewards_1
    rewardContent[2].rewardScrollView = MainWindow_RightPart_Content_Rewards_2
    rewardContent[3].rewardScrollView = MainWindow_RightPart_Content_Rewards_3
    rewardContent[4].rewardScrollView = MainWindow_RightPart_Content_Rewards_4

    rewardContent[1].rewardList = {}
    rewardContent[2].rewardList = {}
    rewardContent[3].rewardList = {}
    rewardContent[4].rewardList = {}

    InitRewardItemList()
end

function ImgResourceInit()    
    thisGroup:RetainImage(tierButtonImage[0])
    thisGroup:RetainImage(tierButtonImage[1])

    thisGroup:RetainImage(getRewardButtonImage[0])
    thisGroup:RetainImage(getRewardButtonImage[1])
    
    thisGroup:RetainImage(rewardItemBgFile)    
end

function RefreshPanel()
    XCLOG("RefreshPanel...")
    MainWindow_RightPart_Content_ActivityDesc:setText(configData.content)
    FillRewardItems()
    if firstLoaded == true then
        firstLoaded = false
        OnTierButtonPressed(rewardContent[1].tagButton)
    end
end

function OnTierButtonPressed(btn)
    local btnIndex = tonumber(btn:getTag())
    local button = nil
    for i = 1, 4 do
        button = rewardContent[i].tagButton
        if i == btnIndex then
            button:setTextStateImage(0, tierButtonImage[1])
            button:setTextStateImage(0, tierButtonImage[1])
            rewardContent[i].rewardScrollView:setHide(false)
            rewardContent[i].tagButtonLabel:setColor("ffeeeeee")
        else
            button:setTextStateImage(0, tierButtonImage[0])
            button:setTextStateImage(0, tierButtonImage[0])
            rewardContent[i].rewardScrollView:setHide(true)
            rewardContent[i].tagButtonLabel:setColor("ffeeeeee")
        end
    end
end

function OnGetRewardBtnClicked(btn)
    local dataJson = btn:getTag()
    XCLOG("ok in OnGetRewardBtnClicked... dataJson:" .. tostring(dataJson))
    local tagData = json4lua_decode(dataJson)
    SendGetRewardRequest(tagData.day, tagData.pay)
end


-- Activity.drawPayStageTotalDayReward
-- 参数1： 活动id
-- 参数2： 活动类型
-- 参数3： 天数
-- 参数4： 档位
function SendGetRewardRequest(day, pay)
    MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.drawPayStageTotalDayReward"
    requestData[2] = {}
    requestData[2][1] = activityID
    requestData[2][2] = 8
    requestData[2][3] = day
    requestData[2][4] = pay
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


-- *************************************************
-- Item Management Functions
-- *************************************************
local itemGap = 1

function InitRewardItemList()
    for i = 1, 4 do
        local scroll = rewardContent[i].rewardScrollView
    end    
end

FONT_TYPE = "Default-16"
FONT_SIZE = 16

function FillRewardItems()
    for i = 1, 4 do
        rewardContent[i].tagButtonLabel:setText(tostring(payKeys[i]))
        local scroll = rewardContent[i].rewardScrollView
        local itemNum = #(rewardConfigData[tostring(payKeys[i])])
        XCLOG("ok in FillRewardItems... i:" .. tostring(i) .. " itemNum:" .. tostring(itemNum))

        local tierData = nil
        if stateData ~= nil and stateData["rewards"] ~= nil and stateData["rewards"][tostring(payKeys[i])] ~= nil then
            tierData = stateData["rewards"][tostring(payKeys[i])]
        end    
        
        XCLOG("ok in FillRewardItems... tierData:" .. tostring(json4lua_encode(tierData)))

        local availableItemIndicesArray = {}
        local availableItemIndicesArrayIndex = 1
        local unavailableItemIndicesArray = {}
        local unavailableItemIndicesArrayIndex = 1

        for j = 1, itemNum do
            if tierData == nil then
                availableItemIndicesArray[availableItemIndicesArrayIndex] = j
                availableItemIndicesArrayIndex = availableItemIndicesArrayIndex + 1
            else
                if ArrayContains(tierData.rewards, j) then
                    unavailableItemIndicesArray[unavailableItemIndicesArrayIndex] = j
                    unavailableItemIndicesArrayIndex = unavailableItemIndicesArrayIndex + 1
                else                    
                    availableItemIndicesArray[availableItemIndicesArrayIndex] = j
                    availableItemIndicesArrayIndex = availableItemIndicesArrayIndex + 1                
                end                
            end
        end

        XCLOG("ok in FillRewardItems... availableItemIndicesArray:" .. tostring(json4lua_encode(availableItemIndicesArray)))
        XCLOG("ok in FillRewardItems... unavailableItemIndicesArray:" .. tostring(json4lua_encode(unavailableItemIndicesArray)))
        -- for j = 1, itemNum do     
        local itemSlotIndex = 1
        for indexJ, j in ipairs(availableItemIndicesArray) do 
            local currentRewardConfigData = rewardConfigData[tostring(payKeys[i])][j]
            if rewardContent[i].rewardList[itemSlotIndex] == nil then                
                rewardContent[i].rewardList[itemSlotIndex] = CreateOneRewardItem(scroll, tostring(j), tostring(j), (itemSlotIndex - 1)*(133 + itemGap))
            end
            XCLOG("ok in FillRewardItems... currentRewardConfigData:" .. tostring(json4lua_encode(currentRewardConfigData)))

            local tagData = {}
            tagData.day = currentRewardConfigData.day
            tagData.pay = currentRewardConfigData.pay
            local tagDataJson = json4lua_encode(tagData)
            XCLOG("ok in FillRewardItems... tagDataJson:" .. tostring(tagDataJson))
            rewardContent[i].rewardList[itemSlotIndex].btn:setTag(tagDataJson)

            
            local d = 0
            if tierData ~= nil and tierData.day ~= nil then
                d = tierData.day
            end
            XCLOG("ok in FillRewardItems... j:" .. tostring(j) .. " d:" .. tostring(d))

            if j <= d then
                XCLOG("ok in FillRewardItems EnableButton...");
                rewardContent[i].rewardList[itemSlotIndex].btn:setStateImage(0, getRewardButtonImage[1])
                rewardContent[i].rewardList[itemSlotIndex].btn:setStateImage(1, getRewardButtonImage[1])
                rewardContent[i].rewardList[itemSlotIndex].btn:setEnable(true)
            else
                XCLOG("ok in FillRewardItems DisableButton...");
                rewardContent[i].rewardList[itemSlotIndex].btn:setStateImage(0, getRewardButtonImage[0])
                rewardContent[i].rewardList[itemSlotIndex].btn:setStateImage(1, getRewardButtonImage[0])
                rewardContent[i].rewardList[itemSlotIndex].btn:setEnable(false)
            end
            rewardContent[i].rewardList[itemSlotIndex].btn:setHide(false)   

            -- {"day":1,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
            local itemIndex = 1            
            for k, v in pairs(currentRewardConfigData.items) do
                local itemUrl = GetItemImageByID(k)    
                XCLOG("ok in FillRewardItems... i:" .. tostring(i) .. " j:" .. tostring(j) .." k:" .. tostring(k) .. " v:" .. tostring(v) .. " itemUrl:" .. tostring(itemUrl))
                thisGroup:RetainImage(itemUrl)
                rewardContent[i].rewardList[itemSlotIndex].ri[itemIndex].item:setImage(itemUrl)
                rewardContent[i].rewardList[itemSlotIndex].ri[itemIndex].num:setText("x".. tostring(v))                
                itemIndex = itemIndex + 1
            end

            local progressLabel = rewardContent[i].rewardList[itemSlotIndex].nm
            progressLabel:rtClear()
            progressLabel:rtAppendText(GetMultiLang("ml_VipWeeklyGifts&&ContinuousPay"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")            
            progressLabel:rtAppendText(tostring(payKeys[i]) ..GetMultiLang("ml_GeneralLang&&money_unit") , FONT_TYPE, FONT_SIZE, FONT_COLOR_CYAN, "")
        
            progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&get_btn_label") .. " : ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
                        
            local progressLabelColor = FONT_COLOR_GREEN
            local totalLabelColor = FONT_COLOR_GREEN
            if j <= d then
                progressLabelColor = FONT_COLOR_GREEN
                totalLabelColor = FONT_COLOR_GREEN                
            else
                progressLabelColor = FONT_COLOR_RED
                totalLabelColor = FONT_COLOR_WHITE                
            end
            progressLabel:rtAppendText(d, FONT_TYPE, FONT_SIZE, progressLabelColor, "")            
            progressLabel:rtAppendText(" / " .. tostring(j), FONT_TYPE, FONT_SIZE, totalLabelColor, "")
            progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&day_unit") , FONT_TYPE, FONT_SIZE, totalLabelColor, "")
            itemSlotIndex = itemSlotIndex + 1
        end

        for indexJ, j in ipairs(unavailableItemIndicesArray) do 
            local currentRewardConfigData = rewardConfigData[tostring(payKeys[i])][j]
            if rewardContent[i].rewardList[itemSlotIndex] == nil then                
                rewardContent[i].rewardList[itemSlotIndex] = CreateOneRewardItem(scroll, tostring(j), tostring(j), (itemSlotIndex - 1)*(133 + itemGap))
            end
            XCLOG("ok in FillRewardItems... currentRewardConfigData:" .. tostring(json4lua_encode(currentRewardConfigData)))

            local tagData = {}
            tagData.day = currentRewardConfigData.day
            tagData.pay = currentRewardConfigData.pay
            local tagDataJson = json4lua_encode(tagData)
            XCLOG("ok in FillRewardItems... tagDataJson:" .. tostring(tagDataJson))
            rewardContent[i].rewardList[itemSlotIndex].btn:setTag(tagDataJson)

            rewardContent[i].rewardList[itemSlotIndex].btn:setHide(true)                        
            -- {"day":1,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
            local itemIndex = 1            
            for k, v in pairs(currentRewardConfigData.items) do
                local itemUrl = GetItemImageByID(k)    
                XCLOG("ok in FillRewardItems... i:" .. tostring(i) .. " j:" .. tostring(j) .." k:" .. tostring(k) .. " v:" .. tostring(v) .. " itemUrl:" .. tostring(itemUrl))
                thisGroup:RetainImage(itemUrl)
                rewardContent[i].rewardList[itemSlotIndex].ri[itemIndex].item:setImage(itemUrl)
                rewardContent[i].rewardList[itemSlotIndex].ri[itemIndex].num:setText("x".. tostring(v))                
                itemIndex = itemIndex + 1
            end
            itemSlotIndex = itemSlotIndex + 1
        end
        scroll:setSize(scroll:getWidth(),scroll:getHeight())
        scroll:scrollToTop()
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
    XCLOG("ok in CreateOneRewardItem... tag:" .. tostring(tag) .. " y:" .. tostring(y))
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 605, 133, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 605, 133, false, false, false, rewardItemBgFile, false)
    -- obj.nm = AddLabelView(obj.bv, tag, 30, 5, 200, 20, 0, "Default-16", 16, FONT_COLOR_WHITE, false, "reward name : " .. tag)
    obj.nm = AddRichTextView(obj.bv, tag, 30, 5, 500, 20, false, FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    obj.ri = CreateFiveRewardObjects(obj.bv)
    obj.btn = AddButtonView(obj.bv, btnTag, 480, 50, 96, 44, "OnGetRewardBtnClicked", "Default-16", 16, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivityGambleWindow&&getReward"), "", "", 1)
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

        RefreshPanel()
    else        
    	MainWindow:setEnable(true)
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


-- {
--     "sum":0,
--     "rewards":
--     {
--         "2500":
--         {
--             "day":1,
--             "rewards":[],
--             "payTime":0
--         },
--         "1500":
--         {
--             "day":1,
--             "rewards":[],
--             "payTime":0
--         },
--         "4500":
--         {
--             "day":1,
--             "rewards":[],
--             "payTime":0
--         },
--         "3500":
--         {
--             "day":1,
--             "rewards":[],
--             "payTime":0
--         }
--     }
-- }


-- function DisableGridItem(index, itemID, itemNum)        
--     RewardGrid[index].bv:setHide(true)
-- end




-- {
--     "title":"充值天数活动",
--     "id":"23",
--     "type":"8",
--     "endZone":"0",
--     "startZone":"0",
--     "startTime":"1598922000",
--     "content":"充值天数活动",
--     "endTime":"1601514000",
--     "rewards":
    -- [
    --     {"day":1,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":2,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":3,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":4,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":5,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":6,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":7,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},

    --     {"day":1,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":2,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":3,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":4,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":5,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":6,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":7,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
        
    --     {"day":1,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":2,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":3,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":4,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":5,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":6,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":7,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
        
    --     {"day":1,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":2,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":3,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":4,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":5,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
    --     {"day":6,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
    --     {"day":7,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}}
    -- ]
-- }

-- [1500, 2500, 3500, 4500]

-- {
--     "1500":
--     [
--         {"day":1,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":2,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":3,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":4,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":5,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":6,"pay":1500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":7,"pay":1500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--     ],
--     "2500":
--     [
--         {"day":1,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":2,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":3,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":4,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":5,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":6,"pay":2500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":7,"pay":2500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--     ],
--     "3500":
--     [
--         {"day":1,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":2,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":3,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":4,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":5,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":6,"pay":3500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":7,"pay":3500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--     ],
--     "4500":
--     [
--         {"day":1,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":2,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":3,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":4,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":5,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}},
--         {"day":6,"pay":4500,"items":{"2021":5,"69009":5,"50029":2,"21":1200,"5003":300}},
--         {"day":7,"pay":4500,"items":{"2021":5,"69009":5,"5004":10,"50029":2,"21":1200}}
--     ]
-- }



