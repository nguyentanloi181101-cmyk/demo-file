-- UIGroupTemplate.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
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
local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

DEFAULTFONTTYPE18           = "Default-18"
DEFAULTFINTSIZE18           = 18

DEFAULTFONTTYPE30           = "Default-30"
DEFAULTFINTSIZE30           = 30

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

ColorMap = {}
ColorMap["red"] = FONT_COLOR_RED			--红色
ColorMap["yellow"] = FONT_COLOR_YELLOW		--红色
ColorMap["green"] = FONT_COLOR_GREEN		--绿色
ColorMap["orange"] = FONT_COLOR_ORANGE		--橙色
ColorMap["pink"] = FONT_COLOR_PINK			--粉色
ColorMap["purple"] = FONT_COLOR_PURPLE		--紫色
ColorMap["blue"] = FONT_COLOR_BLUE			--蓝色
ColorMap["cyan"] = FONT_COLOR_CYAN			--青色
ColorMap["white"] = FONT_COLOR_WHITE		--白色

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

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
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	GetRechargePerCount()
	InitActivityText()
	GetPayActivityData()
end

function onHide()

end

function onLoad()
	thisGroup:addListener("NetWork")
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

ActivityID  = nil
function onEvent(msgid, is)
	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
            XCLOG("ActivityID..."..ActivityID)
        end
    end
end


function onGoBackBtnPress( self )
	ShowWindowByName("HomeWindow",true)
end

function onRechargeBtnPress( self )
	ShowWindowByName("RechargeWindow",true)
end


ActivityRewards = {}
function InitActivityText()
	local activityTable = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
	XCLOG("activityTable.."..json4lua_encode(activityTable))
	local titleText = ""
	local activityText = ""
	for k,v in pairs(activityTable) do
		XCLOG("v.id.."..v.id)
		XCLOG("ActivityID.."..ActivityID)
		if v.id == ActivityID then
			titleText = v.title
			activityText = v.content
			ActivityRewards = v.rewards
			XCLOG("titleText.."..titleText)
			XCLOG("activityText.."..activityText)
		end
	end
	MainView_RightPart_RightPart1_RechargeBtnLabel:setText(titleText)
	MainView_RightPart_RightPart1_ActivityInfo:rtClear()
	MainView_RightPart_RightPart1_ActivityInfo:rtAppendText( activityText, DEFAULTFONTTYPE18 , DEFAULTFINTSIZE18 , "ffffffff", "")
end


RechargeCount = 0
function GetRechargePerCount()
	local requestData = {}
    requestData[1] = "Activity.getPayGlobalCount"
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onRechargeCallBack", 1)
end

function onRechargeCallBack( evnet , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str.."..str)
    if ec == 0 then
    	local tab = json4lua_decode(str)
    	XCLOG("count.."..tab.count)
    	RechargeCount = tab.count
    end
end
RewardCellTable = {}
function CreateListView()
	local posX = 0
	local posY = 0
	RewardCellTable = {}
	MainView_RightPart_RightPart2_ItemList:deleteAllSubView()
	UserRank = 0
	for k,v in pairs(ActivityRewards) do
		local count = 0
		if RechargeCount > v.count then
			count = v.count
			RechargeCount = RechargeCount - v.count
		else
			count = RechargeCount
			RechargeCount = 0
		end
		XCLOG("count:..."..count)
		local tab = CreateListViewCell( posX , posY , k , count , v )
		RewardCellTable[tostring(v.count)] = tab
		posY = posY + 135
	end
end

UserRank = 0
function CreateListViewCell( posX , posY , index , finishCount , v )
	local tab = {}
	local parentView = MainView_RightPart_RightPart2_ItemList
	local baseView = AddView(parentView,"cell",posX,posY, 532, 130, true, false)
	AddImageView(baseView, "line", 0, 126, 532, 4, false, false, false, "png/ui/windows/ActivityPayEarly/line3.png")

	local rate = v.rate * 100
	UserRank = UserRank + 1
	local str = GetMultiLang2("ml_ActivityPayEarly&&title",4,index,UserRank,v.count,rate)
	AddLabelView(baseView, "lab", 10, 0, 532, 20, AlignLeft, "Default-22", 22, "FFFFF43C", false, str)
	AddImageView(baseView, "info", 10, 30, 300, 79, false, false, false, "png/ui/windows/ActivityPayEarly/Line_bg.png")

	XCLOG("ProgressData.."..json4lua_encode(ProgressData))
	XCLOG("v.count"..v.count)
	XCLOG("ProgressData.rewards.."..json4lua_encode(ProgressData.rewards))
	UserRank = v.count
	local rewardCount = 0
	local rewardTab = ProgressData.rewards

	local rewardTmp = rewardTab[tostring(v.count)]
	if rewardTmp == nil then
		rewardTmp = {}
	end
	local rewardGold = 0
	local count = #rewardTmp

	if rewardTmp == nil or count == 0 then
		rewardCount = 0
		rewardGold = 0
	else
		rewardCount = count
		for k,v in pairs(rewardTmp) do
			rewardGold = rewardGold + v
		end
	end

	XCLOG("rewardCount..."..rewardCount)

	local str1 = GetMultiLang2("ml_ActivityPayEarly&&finish",2,finishCount,v.count)
	local str2 = GetMultiLang2("ml_ActivityPayEarly&&rewardTimes",2,rewardCount,rewardGold)

	XCLOG("str1.."..str1)
	XCLOG("str2.."..str2)
	AddLabelView(baseView, "lab1", 15, 40, 150, 20, AlignLeft, "Default-20", 20, "ffffffff", false, str1)
	tab.getRewardLabel = AddLabelView(baseView, "lab2", 15, 70, 150, 20, AlignLeft, "Default-20", 20, "ffffffff", false, str2)
                           
	tab.btnImgOn = AddImageView(baseView, "info", 340, 30, 170, 69, false, false, false, "png/ui/generalButtons/green_empty_btn_on.png")
	tab.btnImg = AddImageView(baseView, "info", 340, 30, 170, 69, false, false, false, "png/ui/generalButtons/green_empty_btn.png")
	tab.rewardBtn = AddButtonView(baseView, v.count , 340, 30, 170, 69, "onGetRewardButtonPressed", "Default-24", 24, nil, false)
	local btnLabel = AddLabelView(baseView, "lab2", 340, 30, 170, 69, AlignCenter, "Default-30", 30, "ffffffff", false, GetMultiLang("ml_ActivityPayEarly&&got"))
	btnLabel:setTouchEnable(0)
	
	if rewardCount <= 0 then
		tab.btnImg:setHide(true)
		tab.rewardBtn:setTouchEnable(0)
	end
	return tab
end

ProgressData = nil
function GetPayActivityData()
    local DataTable = {}
    DataTable[1] = "User.getPayActivityData"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG("Json For Send "..paraTableJsonStr)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetPayActivityData", 1)
end

function OnGetPayActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec.."..ec)
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
            ProgressData.sum = 0
        end
    else
        ShowErrorCodeMessage(ec)
    end
    CreateListView()
end

ButtonTag = ""
function onGetRewardButtonPressed( self )
	local requestData = {}
    requestData[1] = "Activity.drawPayGlobalCountReward"
    requestData[2] = { ActivityID , self:getTag() }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("requestDataJsonStr.."..requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "ondrawPayGlobalCountRewardCallBack", 1)
    ButtonTag = self:getTag()
end

function ondrawPayGlobalCountRewardCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()

    if ec == 0 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_ActivityPayEarly&&getRewardSuccess"), nil, nil, nil, nil,false )

    	RewardCellTable[ButtonTag].btnImg:setHide(true)
		RewardCellTable[ButtonTag].rewardBtn:setTouchEnable(0)
    	RewardCellTable[ButtonTag].getRewardLabel:setText(GetMultiLang2("ml_ActivityPayEarly&&rewardTimes",2,0,0))
    else
    	ShowErrorCodeMessage(ec)
    end
end











