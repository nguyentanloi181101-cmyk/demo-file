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
  	-- InitActivityView()
    GetPayActivityData()
    GeneralInitialization()
end

function onHide()
    
end

function onLoad()
	
end


function GeneralInitialization()
    RewardListView = MainWindow_RightPart_RewardListView
    MainWindow_RightPart_Des:rtClear()
    MainWindow_RightPart_Des:rtAppendText("连续充值", "Default-24", 24, FONT_COLOR_CYAN, "" )
    MainWindow_RightPart_Des:rtSetCenter(true)
    MainWindow_RightPart_RuleInfo:rtClear()
    DutarionDayMode = {86400,3600,60,1}
    -- local startime = ActivityConfigData.startTime

end

--根据时间戳获得格式化日期
function GetTimerString( timer )
    local year, month, day, hour, min = DataCenterGetBrokenDownCustomizedTime(timer)
    return month.."月"..day.."日"
end
function onMessageBox(buttonID)
    
end

function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    end
end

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

	for i, currentItems in ipairs(ActivityConfigData.rewards) do
        RenderRewardItems(currentItems)
    end

    RewardListView:setSize(RewardListView:getWidth(), RewardListView:getHeight())

    MainWindow_RightPart_Des:rtClear()
    MainWindow_RightPart_Des:rtAppendText( ActivityConfigData.title, "Default-24", 24, FONT_COLOR_CYAN, "" )
    MainWindow_RightPart_Des:rtSetCenter(true)
    MainWindow_RightPart_RuleInfo:rtClear()
    MainWindow_RightPart_RuleInfo:rtAppendText( ActivityConfigData.content, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    MainWindow_RightPart_RuleInfo:rtSetCenter(true)
    MainWindow_RightPart_Title:setText(GetMultiLang("ml_VipWeeklyGifts&&ContinuousPay"))
end
ActivityType = nil
function RenderRewardItems(currentItems)
    XCLOG("OK SHOW currentItems" .. json4lua_encode(currentItems))
    local baseView = AddView( RewardListView, "", 44, ListPositionY, 552, 122, false, false )
    AddImageView( baseView, "itemBg", 0, 0, 552, 122, false, false, false, "png/ui/windows/PayActivityWindow/pay_item_bg.png")
    local progressLabel = AddRichTextView( baseView, "progress", 15, 6, 500, 30, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    local progressInfo = ""
    local activityUnit  = ""
    local progressLabelColor = ""
    local totalLabelColor = ""
    local progressValue = ProgressData.day
    local CurrentValue  = currentItems.day
    local CurrentPay = currentItems.pay
    XCLOG("OK SHOW RenderRewardItems 1" .. json4lua_encode(ProgressData) .."   " ..json4lua_encode(currentItems))
    progressLabel:rtClear()
    progressLabel:rtAppendText(GetMultiLang("ml_VipWeeklyGifts&&ContinuousPay"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
    progressLabel:rtAppendText(progressInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
    progressLabel:rtAppendText(CurrentPay..GetMultiLang("ml_GeneralLang&&money_unit") , FONT_TYPE, FONT_SIZE, FONT_COLOR_CYAN, "")
   
    progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&get_btn_label") .. " : ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")

    XCLOG("OK SHOW RenderRewardItems 2")
    if progressValue >= CurrentValue then
        progressLabelColor = FONT_COLOR_GREEN
        totalLabelColor = FONT_COLOR_GREEN
        progressLabel:rtAppendText(CurrentValue, FONT_TYPE, FONT_SIZE, progressLabelColor, "")
    else
        progressLabelColor = FONT_COLOR_RED
        totalLabelColor = FONT_COLOR_WHITE
        progressLabel:rtAppendText(progressValue, FONT_TYPE, FONT_SIZE, progressLabelColor, "")
    end
    progressLabel:rtAppendText(" / " .. CurrentValue, FONT_TYPE, FONT_SIZE, totalLabelColor, "")
    progressLabel:rtAppendText(GetMultiLang("ml_GeneralLang&&day_unit") , FONT_TYPE, FONT_SIZE, totalLabelColor, "")
    local buttonView = AddView( baseView, "", 440, 35, 93, 69, false, false )
    local rewardButton = AddButtonView( buttonView, currentItems.day, 0, 0, 93, 69, "onGetRewardClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&get_btn_label"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    RewardsButtons[tostring(currentItems.day)] = buttonView

    XCLOG("OK SHOW RenderRewardItems 3" .. progressValue .. "  " .. currentItems.day)
    if progressValue < CurrentValue then
        buttonView:setEnable(false)
        buttonView:enableBrightnessDecay(0.3)
    elseif HasGotReward( tostring(currentItems.day)) then
    -- else
        buttonView:setEnable(false)
        buttonView:enableBrightnessDecay(0.3)
        rewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
    end
    XCLOG("OK SHOW RenderRewardItems 4")
    ListPositionY = ListPositionY + 125
    local itemPositionX = 10
    local itemPositionY = 32
    local temsArr = {}
    for key in pairs(currentItems.items) do
        local itemObj = {}
        itemObj.id = tonumber(key)
        itemObj.value = currentItems.items[key]
        table.insert(temsArr,itemObj)
    end
    XCLOG("OK SHOW RenderRewardItems 5")
    table.sort(temsArr,sortItemsByID)
    for i, currentItemObj in pairs(temsArr) do
        XCLOG("OK SHOW WHY "..i .."    ".. json4lua_encode(currentItemObj))
        local itemType = GetItemBaseById(currentItemObj.id,"type")
        local itemIcon = GetItemBaseById(currentItemObj.id,"icon")
        AddImageView( baseView, "itemBg", itemPositionX, itemPositionY, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( baseView, "itemImage", itemPositionX+5, itemPositionY+5, 72, 72, false, false, false, GetItemImageUrl(itemType,itemIcon))
        local countInfo = "x" .. currentItemObj.value
        AddLabelView( baseView, "count", itemPositionX, itemPositionY+2, 80, 22, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
        local tipButton = AddButtonView( baseView, currentItemObj.id, itemPositionX, itemPositionY, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        itemPositionX = itemPositionX + 85
    end
    XCLOG("OK SHOW RenderRewardItems 6")
   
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
function sortItemsByID(a,b)
    return a.id < b.id
end
function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end
--返回上一个
function OnGoBackButtonPressed(self)
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end

function onGetRewardClicked( self )
    GetRewardID = self:getTag()
    -- MainWindow:setEnable(false)
    XCLOG("OK SHOW GetRewardID" .. GetRewardID)
    local DataTable = {}

    DataTable[1] = "Activity.drawContinuouPayReward"
    DataTable[2] = {ActivityID,8,GetRewardID}
  
    paraTableJsonStr = json4lua_encode(DataTable)
    XCLOG( "Json For Send : " .. paraTableJsonStr)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end

function OnRequestCallback(event , is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        local getRewardView = RewardsButtons[GetRewardID]
        getRewardView:setEnable(false)
        getRewardView:enableBrightnessDecay(0.3)
        local getRewardButton = getRewardView:findView(GetRewardID)
        getRewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnItemClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function HasGotReward(rewardID)
    if ActivityType == ACTIVITY_TYPE_MORE then
        local zoneTime = getCustomizedDayStartTimeStampUTC8(DataCenterGetServerTime())
        local rewardTable = ProgressData.rewards
        XCLOG("rewardTable.."..json4lua_encode(rewardTable))
        XCLOG("rewardID.."..json4lua_encode(rewardID))
        if rewardTable == nil or #rewardTable == 0 then
            return false
        else
            XCLOG("不为空")
            for k,v in pairs(rewardTable) do
                XCLOG("v.."..v)
                if v == tonumber(rewardID) then
                    XCLOG("隐藏")
                    return true
                else
                    --return false
                end
            end
            return false
        end
    else
        for key in pairs(ProgressData.rewards) do
            if rewardID == key then
                return true
            end
        end
        return false
    end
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
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
            ProgressData.day = 0
        end
        XCLOG("ProgressData.."..json4lua_encode(ProgressData))

        InitActivityView()
    else
        ShowErrorCodeMessage(ec)
    end
end
function SHowRule()
    ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_PayActivityWindow&&ContinuousPayDes1").."\n"..GetMultiLang("ml_PayActivityWindow&&ContinuousPayDes2"), nil, nil, nil, nil, false)
end











