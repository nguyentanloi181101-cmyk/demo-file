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
PayData             = {}
RewardsButtons		= {}
HasRendered         = false
GetRewardID			= nil

FONT_TYPE           = "Default-20"
FONT_SIZE           = 20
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
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigActivityData()
    ConfigWindowStatus()
    ConfigRewardItems()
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
            local newID = is:readUTF8()
            if ActivityID ~= newID then
                HasRendered = false
                RewardView:deleteAllSubView()
            end
            ActivityID = newID
        end
    end
end

function InitViewTarget()
    LeftPartView    = MainWindow_LeftPart
	RightPartView   = MainWindow_RightPart
    RewardView      = MainWindow_RightPart_RewardView
    WindowBg        = MainWindow_RightPart_Bg
    TimerLabel      = MainWindow_RightPart_TimerLabel
    DesInfo         = MainWindow_RightPart_DesInfo
    PayBtn          = MainWindow_RightPart_PayBtn
    PayHint			= MainWindow_RightPart_PayHint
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
    if ActivityConfigData ~= nil then
        TimerLabel:setText(ActivityConfigData.content)
        local info = GetMultiLang2("ml_PayActivityWindow&&daily_pay_des", 4, ActivityConfigData.rewards[1].num, GetMultiLang("ml_GeneralLang&&money_unit"), ActivityConfigData.rewards[2].num, GetMultiLang("ml_GeneralLang&&money_unit"))
        DynamicConfigRichTextColor(DesInfo, info,"Default-24", 24, FONT_COLOR_WHITE)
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
            if PayData.sums == nil then
                PayData.sums = {}
            end
        else
            PayData         = {}
            PayData.rewards = {}
            PayData.sums	= {}
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    RefreshButtonStatus()
end

function ConfigRewardItems()
	if HasRendered == true then
        return
    end
    HasRendered         = true
    RewardsButtons		= {}
    RewardWidth			= 539
    RewardHeight		= 156
    ListPosY			= 0
    for i, currentReward in ipairs(ActivityConfigData.rewards) do
    	RenderRewardItem(currentReward)
    	ListPosY		= ListPosY + RewardHeight + 2
    end
end

function RenderRewardItem(currentReward)
    local itemPositionX = 25
    local gap           = 10
    local itemsArr      = {}
    local currentItems  = currentReward.items
    for key in pairs(currentItems) do
        local itemObj   = {}
        itemObj.id      = tonumber(key)
        itemObj.value   = currentItems[key]
        table.insert(itemsArr,itemObj)
    end
    table.sort(itemsArr,sortItemsByID)
    local baseView  = AddView( RewardView, "", 0, ListPosY, RewardWidth, RewardHeight, false, false )
    AddImageView( baseView, "bg", 0, 26, 539, 130, false, false, false, "png/ui/windows/DailyPayActivityWindow/reward_bg.png")
    AddImageView( baseView, "numBg", 0, 0, 203, 52, false, false, false, "png/ui/windows/ExchangeGoodsWindow/name_bg.png")
    local numDes	= AddRichTextView( baseView, "numDes", 15, 13, 395, 25, false,FONT_TYPE, FONT_SIZE, "", false,"")
    DynamicConfigRichTextColor(numDes, GetMultiLang2("ml_PayActivityWindow&&reward_package", 2, currentReward.num, GetMultiLang("ml_GeneralLang&&money_unit")),FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    for i, currentItemObj in pairs(itemsArr) do
        local itemView  = AddView( baseView, "", itemPositionX, 58, 83, 110, false, false )
        AddImageView( itemView, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( itemView, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageByID(currentItemObj.id))
        local countInfo = "x" .. currentItemObj.value
        AddLabelView( itemView, "count", 0, 2, 83, 20, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
        --AddLabelView( itemView, "name", 0, 83, 83, 20, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetItemBaseInfoById(currentItemObj.id,"name") )
        local tipButton = AddButtonView( itemView, currentItemObj.id, 0, 0, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        itemPositionX   = itemPositionX + 83 + gap
    end
    local buttonView = AddView( baseView, "", 430, 55, 93, 69, false, false )
    local rewardButton = AddButtonView( buttonView, currentReward.num, 0, 0, 93, 69, "onGetRewardClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&get_btn_label"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    RewardsButtons[tostring(currentReward.num)] = buttonView
end

function OnItemClicked( self )
    local id = self:getTag()
    local itemName          = GetItemBaseInfoById(id, "name")
    local desc              = GetItemBaseInfoById(id, "desc1")
    local iconURL           = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, itemName, desc,nil,nil,nil,id)
end

function sortItemsByID(a,b)
    return a.id < b.id
end

function RefreshButtonStatus()
    local severTime 			= DataCenterGetServerTime()
    local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(severTime)
    local paySum				= PayData.sums[tostring(currentDayTimeStamp)]
    if paySum == nil then
    	paySum = 0
    end
    PayHint:setText(GetMultiLang2("ml_PayActivityWindow&&daily_pay_count",2,paySum,GetMultiLang("ml_GeneralLang&&money_unit")))
    for key in pairs (RewardsButtons) do
    	local getRewardView = RewardsButtons[key]
		getRewardView:setEnable(true)
		getRewardView:disableBrightnessDecay()
		local getRewardButton = getRewardView:findView(key)
		getRewardButton:setText(GetMultiLang("ml_GeneralLang&&get_btn_label"))
	    if severTime < tonumber(ActivityConfigData.endTime) then
	    	if tonumber(paySum) >= tonumber(key) then
	    		local hasGot = false
	    		local rewards = PayData.rewards[tostring(currentDayTimeStamp)]
	    		if rewards	== nil then
	    			rewards = {}
	    		end
	    		for i,currentNum in ipairs(rewards) do
	    			if tonumber(currentNum) == tonumber(key) then
	    				hasGot = true
	    				break
	    			end
	    		end
	    		if hasGot == true then
	    			getRewardView:setEnable(false)
       				getRewardView:enableBrightnessDecay(0.3)
        			getRewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
	    		end
	    	else
	    		getRewardView:setEnable(false)
	    		getRewardView:enableBrightnessDecay(0.3)
	    	end
	    else
	        getRewardView:setHide(true)
	    end
	end
end

function onGetRewardClicked( self )
	GetRewardID = self:getTag()
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawDailyPayReward"
    requestData[2] = {ActivityID, GetRewardID}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetPayRewardsCallBack", 1)
end

function onGetPayRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local getRewardView = RewardsButtons[GetRewardID]
        getRewardView:setEnable(false)
        getRewardView:enableBrightnessDecay(0.3)
        local getRewardButton = getRewardView:findView(GetRewardID)
        getRewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnGoToRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end
-- *************************************************
-- onEvent Functions
-- *************************************************

















