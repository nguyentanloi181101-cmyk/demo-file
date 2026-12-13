-- UIGroupTemplate.lua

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

RewardsListView           = nil
ListVGap                  = 20
RewardsTable              = nil
CallBackGroup             = nil
CallBackEvent             = nil
TitleDes                  = nil

MaxHeight                 = 500

FONT_TYPE = "Default-20"
FONT_SIZE = 20
CustomRewardFlag = false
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

--- 获取utf8编码字符串正确长度的方法
-- @param str
-- @return number
function utfstrlen(str)
    local len = #str;
    local left = len;
    local cnt = 0;
    local arr={0,0xc0,0xe0,0xf0,0xf8,0xfc};
    while left ~= 0 do
        local tmp=string.byte(str,-left);
        local i=#arr;
        while arr[i] do
            if tmp>=arr[i] then left=left-i;break;end
            i=i-1;
        end
        cnt=cnt+1;
    end
    return cnt;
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

end

function onHide()

end

function onLoad()
	GeneralInitialization()

end



function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()


    RewardTipBgView = MainWindow_RewardTipBg
    RewardContainer = MainWindow_RewardTipBg_RewardTipSmallView_RewardContainer
    GetAllRewardButtonContainer = MainWindow_RewardTipBg_RewardTipSmallView_GetAllRewardButtonContainer
    GetAllStarRewardButtonDes = MainWindow_RewardTipBg_RewardTipSmallView_GetAllRewardButtonContainer_BtnLabel


    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_SHOW_DAILY_TASK_REWARD, EVENT_SHOW_DAILY_TASK_REWARD)
    thisGroup:addListenerMsgRange(EVENT_SHOW_TREASURE_BOWL_REWARD, EVENT_SHOW_TREASURE_BOWL_REWARD)

    GetAllStarRewardButtonDes:setEnable(false)

    TimerInitialization()
end

function InitXmlAllText1()
    MainWindow_RewardTipBg_RewardTipSmallView_TipLabel:setText(GetMultiLang("ml_DailyTaskWindow&&activityReward"))
end

function InitXmlAllText2()
    MainWindow_RewardTipBg_RewardTipSmallView_TipLabel:setText(GetMultiLang("ml_DailyTaskWindow&&treasureBowl"))
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


--显示奖励窗口
function ShowRewardTipWindow1( is )
    
    thisGroup:setHide(false)
    RewardTipBgView:setHide(false)

    local rewardStr = is:readUTF8()
    local rewardsData = json4lua_decode(rewardStr)
    local rewardsArr = rewardsData.rewards 

    RewardContainer:deleteAllSubView()

    XCLOG("ShowRewardTipWindow   rewardStr : " .. tostring(rewardStr))

    local iconW = 85
    local gapX = 20
    local totalW = 479
    --添加奖励
    local len = #rewardsArr
    local startX = (totalW - (len * (gapX + iconW))) / 2
    for i=1, len do
        AddOneRewards(rewardsArr[i], startX + (i-1) * (gapX+iconW), iconW)
    end
    local rewardsFlag = rewardsData.rewardsFlag
    if (rewardsData.getRewardsFlag == true) then
        --已经领取奖励
        GetAllRewardButtonContainer:setEnable(false)
        GetAllRewardButtonContainer:enableBrightnessDecay(0.4)
        GetAllStarRewardButtonDes:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))

    else
        --可领取
        if (rewardsFlag == 1) then
            GetAllRewardButtonContainer:setEnable(true)
            GetAllRewardButtonContainer:enableBrightnessDecay(1)
        elseif (rewardsFlag == 2) then
            --未够活跃度
            GetAllRewardButtonContainer:setEnable(false)
            GetAllRewardButtonContainer:enableBrightnessDecay(0.4)
        end

        GetAllStarRewardButtonDes:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
    end
end

--显示奖励窗口
function ShowRewardTipWindow2( tag )
    
    thisGroup:setHide(false)
    RewardTipBgView:setHide(false)

    local rewardsArr = GetDataFromDataCenterByKey("alliance_treasure_reward&&"..tag.."&&rewards")
    if rewardsArr == nil then
        rewardsArr = {}
    end
    RewardContainer:deleteAllSubView()

    local iconW = 85
    local gapX = 20
    local totalW = 479
    --添加奖励
    local i = 1
    local len = 0
    for k,v in pairs(rewardsArr) do
        len = len + 1
    end
    local startX = (totalW - (len * (gapX + iconW))) / 2
    for k,v in pairs(rewardsArr) do
        AddOneRewards(v, startX + (i-1) * (gapX+iconW), iconW)
        i = i+1
    end
    FlushBowlButtonStates( tag )
end

CurrentSelectBoxId = "1"
function FlushBowlButtonStates(tag)
    local allianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
    local DataTable = {}
    DataTable[1] = "Alliance.getAllianceInfo"
    DataTable[2] = {allianceId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    CurrentSelectBoxId = tag
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceDetailDataEnd", 1)
end

function GetAllianceDetailDataEnd( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "GetAllianceDetailDataEnd  str : " .. str )
    if (ec == 0) then
        local rewardsFlag = 0
        local curDonate = json4lua_decode(str).treasure.sum
        local donateLimit = GetDataFromDataCenterByKey("alliance_treasure_reward&&"..CurrentSelectBoxId.."&&requireSilver")
        local rewards = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure&&rewards")
        if curDonate < donateLimit then
            rewardsFlag = 2
        else
            if (rewards == nil) or (rewards == {}) then
                rewardsFlag = 1
            else
                rewardsFlag = 1
                for k,v in pairs(rewards) do
                    if (v == CurrentSelectBoxId) then
                        rewardsFlag = 0
                    end
                end
            end
        end
        

        if (rewardsFlag == 0) then
            --已经领取奖励
            GetAllRewardButtonContainer:setEnable(false)
            GetAllRewardButtonContainer:enableBrightnessDecay(0.4)
            GetAllStarRewardButtonDes:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))

        else
            --可领取
            if (rewardsFlag == 1) then
                GetAllRewardButtonContainer:setEnable(true)
                GetAllRewardButtonContainer:enableBrightnessDecay(1)
            elseif (rewardsFlag == 2) then
                --未够活跃度
                GetAllRewardButtonContainer:setEnable(false)
                GetAllRewardButtonContainer:enableBrightnessDecay(0.4)
            end

            GetAllStarRewardButtonDes:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
        end
    end
end


--添加一个奖励
function AddOneRewards ( data, pX, iconW )

    local baseview = AddView( RewardContainer, "itembaseview",  pX,  0,  iconW,  iconW, false, false )
    local bgUrl = "png/ui/frames/item_bg.png"
    local bg = AddImageView(baseview, "bg", 0, 0,  iconW,  iconW, false, false, false, bgUrl, true)
    
    local iconUrl = GetItemImageByID(data.id)
    AddImageView(baseview, key, 6, 7,  72,  72, false, false, false, iconUrl, true)

    AddLabelView( baseview, "numberLabel", 43, iconW-22, 40, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, data.value)

    local ClickButton = AddButtonView( baseview, data.id, 0, 0,  iconW,  iconW, "OnRewardItemClicked", "", 10, ffffff, false, nil, nil, nil, 1)
end

--点击奖励物品  显示tip
function OnRewardItemClicked( btn )
    XCLOG("OnRewardItemClicked")
    local key = tostring(btn:getTag())
    local data = GetDataCenterInfoTool("item_base", key)
    ShowToolTip(MainWindow, btn, GetItemImageByID(data.id), data.name, data.desc1, nil, nil, nil , key)
end

--点击领奖按钮
function GetRewardsClick( self )
    local tag = self:getTag()
    if tag == "dailyTask" then
        sendEvent(EVENT_GET_DAILY_TASK_REWARDS, nil, "DailyTaskWindow", true)
    elseif tag == "treasureBowl" then
        sendEvent(EVENT_GET_TREASURE_BOEW_REWARDS, nil, "AllianceShopWindow", true)
    end
    RewardTipCloseClick()
end

--点击关闭按钮
function RewardTipCloseClick(  )
    if (RewardTipBgView ~= nil) then
        RewardTipBgView:setHide(true)
    end

    thisGroup:setHide(true)
end



-- *************************************************
-- onEvent Functions
-- *************************************************
TreasureBowlSelectId = nil
function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then
        thisGroup:setHide(true)
        RewardTipBgView:setHide(true)
   	elseif msgid == EVENT_SHOW_DAILY_TASK_REWARD then
        XCLOG("in EVENT_SHOW_DAILY_Task_Reward")
        InitXmlAllText1()
        MainWindow_RewardTipBg_RewardTipSmallView_GetAllRewardButtonContainer_Btn:setTag("dailyTask")
        ShowRewardTipWindow1(is)
    elseif msgid == EVENT_SHOW_TREASURE_BOWL_REWARD then
        XCLOG("in EVENT_SHOW_TREASURE_BOWL_REWARD")
        TreasureBowlSelectId = is:readUTF8()
        XCLOG("TreasureBowlSelectId.."..TreasureBowlSelectId)
        InitXmlAllText2()
        MainWindow_RewardTipBg_RewardTipSmallView_GetAllRewardButtonContainer_Btn:setTag("treasureBowl")
        ShowRewardTipWindow2(TreasureBowlSelectId)  
    end
end
































