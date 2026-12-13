-- ActivityGambleWindow.lua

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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
local TEAM_ID_LEFT 			= "1"
local TEAM_ID_RIGHT    		= "2"
local TEAM_INFO_INDEX_ID 	= 1    
local TEAM_INFO_INDEX_NAME 	= 2
local TEAM_INFO_INDEX_BALL 	= 3
local TEAM_INFO_INDEX_PAY 	= 4    
local SLIDE_STRIP_WIDTH  	= 436  -- 选择数量滑条长度
local RANK_TYPE_THROW 		= 1    -- 投注排行类型
local RANK_TYPE_REWARD 		= 2    -- 奖励排行类型
local RANK_NUM_THREE 		= 3    -- 前三名
local IMAGE_PATH 		    = "png/ui/windows/ActivityGambleWindow/"

GambleThrowData 		= {}    -- 投注的比赛
HistoryGambleItemTable  = {}    -- 历史博彩itemTable
RankItemTable 			= {}    -- 排行item
GambleConfigData 		= {}    -- 博彩配置数据
ActivityType 			= "53" 	-- 世界杯活动类型
GambleAllRankData 		= nil   -- 排行榜数据
SelectedTeamId 			= nil   -- 选择的队伍id
SelectedActivityIndex 	= nil   -- 选择的活动index
SelectedCoinNum 		= 1
CurrentRankType 		= 1     -- 当前所选排行类型
IsNeedRefreshGambleView = false -- 是否需要刷新博彩
CurrentTime 			= 0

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

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
	InitXmlMultiLang()
	ConfigActivityData()	
end

function onShow()
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame", true)
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame", true)
    CurrentTime = DataCenterGetServerTime()
    if IsNeedRefreshGambleView == true then
    	ConfigActivityData()
		ShowCurrentGambleView()
		IsNeedRefreshGambleView = false
	else
		GetActivityConfigData()
	end
	OnCurrentGambleBtnPressed()
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    -- TimerInitialization()
  	GambleTitle 			= MainWindow_GambleView_GambleTitle
  	CurrentGambleBtnOn   	= MainWindow_GambleView_GambleBtnView_CurrentGambleBtnOn
  	CurrentGambleBtnLabel   = MainWindow_GambleView_GambleBtnView_CurrentGambleBtnLabel
  	HistoryGambleBtnOn   	= MainWindow_GambleView_GambleBtnView_HistoryGambleBtnOn
  	HistoryGambleBtnLabel   = MainWindow_GambleView_GambleBtnView_HistoryGambleBtnLabel
  	RankBtn 				= MainWindow_GambleView_RankBtn
  	RuleBtn 				= MainWindow_GambleView_RuleBtn
  	CurrentGambleView       = MainWindow_GambleView_CurrentGambleView
  	CurrentGambleList 	    = MainWindow_GambleView_CurrentGambleView_CurrentGambleList
  	NotHaveGambleInfo       = MainWindow_GambleView_CurrentGambleView_NotHaveGambleInfo
	HistoryGambleView       = MainWindow_GambleView_HistoryGambleView
	HistoryGambleList 	    = MainWindow_GambleView_HistoryGambleView_HistoryGambleList
	NotHaveHistoryGambleInfo = MainWindow_GambleView_HistoryGambleView_NotHaveHistoryGambleInfo
  	RankView  				= MainWindow_GambleView_RankView
  	ThrowRankBtnOn 			= MainWindow_GambleView_RankView_RankBtnView_ThrowRankBtnOn
  	ThrowRankBtnLabel 		= MainWindow_GambleView_RankView_RankBtnView_ThrowRankBtnLabel
  	RewardRankBtnOn 		= MainWindow_GambleView_RankView_RankBtnView_RewardRankBtnOn
  	RewardRankBtnLabel 		= MainWindow_GambleView_RankView_RankBtnView_RewardRankBtnLabel
  	LocalServerBtnOn        = MainWindow_GambleView_RankView_RankServerBtnView_LocalServerBtnOn
	LocalServerBtnLabel	    = MainWindow_GambleView_RankView_RankServerBtnView_LocalServerBtnLabel
	AcrossServerBtnOn       = MainWindow_GambleView_RankView_RankServerBtnView_AcrossServerBtnOn
	AcrossServerBtnLabel 	= MainWindow_GambleView_RankView_RankServerBtnView_AcrossServerBtnLabel
	RankLable               = MainWindow_GambleView_RankView_RankLable
	PlayerLabel 			= MainWindow_GambleView_RankView_PlayerLabel
	CoinLabel 				= MainWindow_GambleView_RankView_CoinLabel
	RankList 				= MainWindow_GambleView_RankView_RankList
	PlayerRank 				= MainWindow_GambleView_RankView_PlayerRankView_PlayerRank
	PlayerName 				= MainWindow_GambleView_RankView_PlayerRankView_PlayerName
	PlayerCoin 				= MainWindow_GambleView_RankView_PlayerRankView_PlayerCoin
	NotHaveRankLabel 		= MainWindow_GambleView_RankView_NotHaveRankLabel

	QuickSelectedView 		= MainWindow_QuickSelectedView
	SelectedTitle 			= MainWindow_QuickSelectedView_SelectedView_SelectedTitle
    SlideStripLeft			= MainWindow_QuickSelectedView_SelectedView_SlideStripLeft
    SlideStripCenter		= MainWindow_QuickSelectedView_SelectedView_SlideStripCenter
    SlideItem 				= MainWindow_QuickSelectedView_SelectedView_SlideItem
    SelectedNumTitle		= MainWindow_QuickSelectedView_SelectedView_SelectedNumTitle
    SelectedNumLabel 		= MainWindow_QuickSelectedView_SelectedView_SelectedNum
    YuanbaoIcon 			= MainWindow_QuickSelectedView_SelectedView_YuanbaoIcon
    SelectedOkBtnLabel		= MainWindow_QuickSelectedView_SelectedView_SelectedOkBtnLabel
	SelectedCancelBtnLabel	= MainWindow_QuickSelectedView_SelectedView_SelectedCancelBtnLabel
	MaxNumButtonLabel		= MainWindow_QuickSelectedView_SelectedView_MaxNumButtonLabel
	RuleView 				= MainWindow_RuleView	
	RuleTitle				= MainWindow_RuleView_RuleTitle
	RuleDetail 				= MainWindow_RuleView_RuleDetail
	thisGroup:addListenerMsgRange(EVENT_GAMBLE_DATA_CHANGE, EVENT_GAMBLE_DATA_CHANGE)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitXmlMultiLang()
	GambleTitle:setText(GetMultiLang("ml_ActivityGambleWindow&&gambleTitle"))
	CurrentGambleBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&currentGame"))
	HistoryGambleBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&historyGame"))
	RankBtn:setText(GetMultiLang("ml_ActivityGambleWindow&&rankTitle"))
	RuleBtn:setText(GetMultiLang("ml_ActivityGambleWindow&&ruleTitle"))
	ThrowRankBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&throwRankLabel"))
	RewardRankBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&rewardRankLabel"))
	LocalServerBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&localServerLabel"))
	AcrossServerBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&acrossServerLabel"))
	RankLable:setText(GetMultiLang("ml_ActivityGambleWindow&&rankLabel"))
	PlayerLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&playerLabel"))
	CoinLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&coinNum"))
	SelectedTitle:setText(GetMultiLang("ml_ActivityGambleWindow&&slideTitle"))
	SelectedNumTitle:setText(GetMultiLang("ml_ActivityGambleWindow&&slideNum"))
	SelectedOkBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&enterLabel"))
	SelectedCancelBtnLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&cancelLabel"))
	MaxNumButtonLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&slideMax"))
	NotHaveGambleInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&notHaveGamble"))
	NotHaveHistoryGambleInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&notHaveHistory"))
	NotHaveRankLabel:setText(GetMultiLang("ml_ActivityGambleWindow&&notHaveRank"))
	local userName = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
    PlayerName:setText(userName)
    RuleTitle:setText(GetMultiLang("ml_ActivityGambleWindow&&ruleTitle"))
	RuleDetail:rtAppendText(GetMultiLang("ml_ActivityGambleWindow&&ruleText"), "Default-20", 20, FONT_COLOR_WHITE)
end

function onEvent(msgid, is)
	if msgid == EVENT_GAMBLE_DATA_CHANGE then
		XCLOG("ActivityGambleWindow EVENT_GAMBLE_DATA_CHANGE")
		IsNeedRefreshGambleView = true
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

--获取配置信息
function GetActivityConfigData()
	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Activity.getWorldCupConfig"
	local dataTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnGetActivityConfigDataCallBack", 1)
end

function OnGetActivityConfigDataCallBack( event, is )
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetActivityConfigDataCallBack" .. tostring(dataJson))
        local callBackData = json4lua_decode(dataJson)
        if callBackData ~= nil and #callBackData ~= 0 then
        	local configDataJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
            local configData = json4lua_decode(configDataJson)
	        local data = {}
	        for k, v in pairs(configData) do
	            if v.type == ActivityType then
	                data = v.list
	                break
	            end
	        end
	        for i, v in ipairs(callBackData.pay_activity_config[1].list) do -- 1 数组下表
	            for key, value in ipairs(data) do
	                if v.id == value.id then
	                    data[key] = v
	                end
	            end
	        end
	        for k, v in pairs(configData) do
	            if v.type == ActivityType then
	                v.list = data
	                break
	            end
	        end
	        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity_config", json4lua_encode(configData))
	     	ConfigActivityData()
        end  
        ShowCurrentGambleView()      
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData 		 = {}
    local activityData 		 = {}
    if activityConfigJson ~= nil then
        activityData 		 = json4lua_decode(activityConfigJson)
    end
    for i, currentActivity in ipairs(activityData) do
        if currentActivity.type == ActivityType then
            ActivityConfigData = currentActivity
            break
        end
    end
    CurrentGambleData = {}
    HistoryGambleData = {}
    XCLOG("ActivityConfigData: "..tostring(json4lua_encode(ActivityConfigData)))
    for i, v in ipairs(ActivityConfigData.list) do 
    	if v.result == nil or v.result[TEAM_ID_LEFT] == nil then
    		table.insert(CurrentGambleData, v)
    	else
    		table.insert(HistoryGambleData, v)
    	end
    end
	XCLOG("OK IN CurrentGambleData "..tostring(json4lua_encode(CurrentGambleData)))
	XCLOG("OK IN HistoryGambleData "..tostring(json4lua_encode(HistoryGambleData)))
	local data = GetDataFromDataCenterByKey("UserArchive&&worldcup_activity")
	XCLOG("worldcup_activity aa: "..tostring(json4lua_encode(data)))
	if data ~= nil and data ~= "" then
		GambleThrowData = data
	end
end

--*****************************************************
--当前比赛
function OnCurrentGambleBtnPressed(btn)
	CurrentGambleBtnOn:setHide(false)
	HistoryGambleBtnOn:setHide(true)
	CurrentGambleView:setHide(false)
	HistoryGambleView:setHide(true)
end

--历史比赛
function OnHistoryGambleBtnPressed(btn)
	CurrentGambleBtnOn:setHide(true)
	HistoryGambleBtnOn:setHide(false)
	CurrentGambleView:setHide(true)
	HistoryGambleView:setHide(false)
	ShowHistoryGambleView()
end

--当前比赛
CurrentGambleItemTable = {}
function ShowCurrentGambleView()
	local dataCount = #CurrentGambleData
	if dataCount == 0 then
		NotHaveGambleInfo:setHide(false)
	else
		NotHaveGambleInfo:setHide(true)
	end
	local itemWidth  = 550
	local itemHeight = 336
	local itemPosX   = 5
	local itemPosY   = 3
	local itemGapY   = 5
	for i, v in ipairs(CurrentGambleData) do
		if CurrentGambleItemTable[i] == nil then
			CurrentGambleItemTable[i] = CreateOneGambleItem(CurrentGambleList, i, itemWidth, itemHeight, itemPosX, itemPosY, false)
		end
		RefreshGambleItem(CurrentGambleItemTable[i], i, itemPosX, itemPosY, false)
		itemPosY = itemPosY + itemHeight + itemGapY
	end
	for i = dataCount + 1, #CurrentGambleItemTable do
		CurrentGambleItemTable[i]:setHide(true)
	end
	CurrentGambleList:setSize(CurrentGambleList:getWidth(), CurrentGambleList:getHeight())
end

--历史比赛
function ShowHistoryGambleView()
	local dataCount = #HistoryGambleData
	if dataCount == 0 then
		NotHaveHistoryGambleInfo:setHide(false)
		return
	end
	NotHaveHistoryGambleInfo:setHide(true)
	local itemWidth  = 550
	local itemHeight = 336
	local itemPosX   = 5
	local itemPosY   = 3
	local itemGapY   = 5
	for i, v in ipairs(HistoryGambleData) do
		if HistoryGambleItemTable[i] == nil then
			HistoryGambleItemTable[i] = CreateOneGambleItem(HistoryGambleList, i, itemWidth, itemHeight, itemPosX, itemPosY, true)
		end
		RefreshGambleItem(HistoryGambleItemTable[i], i, itemPosX, itemPosY, true)
		itemPosY = itemPosY + itemHeight + itemGapY
	end
	for i = dataCount + 1, #HistoryGambleItemTable do
		HistoryGambleItemTable[i]:setHide(true)
	end
	HistoryGambleList:setSize(HistoryGambleList:getWidth(), HistoryGambleList:getHeight())
end

function RefreshGambleItem(itemViewTable, index, offsetX, offsetY, isHistory)
	itemViewTable.baseView:setHide(false)
	if offsetY ~= nil then
		itemViewTable.baseView:setY(offsetY)
	end
	local data = nil
	local timeLableStr = ""
	local timeStr = ""
	if isHistory == false then  --当前比赛
		data = CurrentGambleData[index]
		timeLableStr = GetMultiLang("ml_ActivityGambleWindow&&activityTimeLabel")
		timeStr = DealActivityTime(data.startTime, data.endTime)
		itemViewTable.activityDesc:setText(data.desc)
		itemViewTable.throwLeftBtn:setTag(index)
		itemViewTable.throwRightBtn:setTag(index)
		itemViewTable.throwLeftCoinLabel:setHide(true)
		itemViewTable.throwLeftCoinNum:setHide(true)
		itemViewTable.throwRightCoinLabel:setHide(true)
		itemViewTable.throwRightCoinNum:setHide(true)
		local throwTeamId, cost = GetThrowTeamById(data.id)
		if throwTeamId == nil then
			if CurrentTime < data.startTime then
				thisGroup:RetainDynamicImage(IMAGE_PATH.."select_btn.png")
				itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."select_btn.png")
				itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."select_btn.png")
			else
				thisGroup:RetainDynamicImage(IMAGE_PATH.."select_on.png")
				itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."select_on.png")
				itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."select_on.png")
			end
		else
			thisGroup:RetainDynamicImage(IMAGE_PATH.."select_btn.png")
			thisGroup:RetainDynamicImage(IMAGE_PATH.."selected_btn_on.png")
			if throwTeamId == TEAM_ID_LEFT then
				itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."select_btn.png")
				if cost >= tonumber(data.upperLimit) then
					itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."select_btn.png")
				else
					itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."selected_btn_on.png")
				end
				itemViewTable.throwLeftCoinLabel:setHide(false)
				itemViewTable.throwLeftCoinNum:setHide(false)
				itemViewTable.throwLeftCoinNum:setText(cost)
			else
				itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."select_btn.png")
				if cost >= tonumber(data.upperLimit) then
					itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."select_btn.png")
				else
					itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."selected_btn_on.png")
				end
				itemViewTable.throwRightCoinLabel:setHide(false)
				itemViewTable.throwRightCoinNum:setHide(false)
				itemViewTable.throwRightCoinNum:setText(cost)
			end
		end
		if CurrentTime > data.endTime then
			itemViewTable.activityEnd:setHide(false)
			itemViewTable.activityDesc:setHide(true)
			itemViewTable.timeLabel:setHide(true)
			itemViewTable.timeInfo:setHide(true)
			thisGroup:RetainDynamicImage(IMAGE_PATH.."selected_btn.png")
			if throwTeamId == TEAM_ID_LEFT then
				itemViewTable.throwLeftBtnImage:setImage(IMAGE_PATH.."selected_btn.png")
			else
				itemViewTable.throwRightBtnImage:setImage(IMAGE_PATH.."selected_btn.png")
			end
		else
			itemViewTable.activityEnd:setHide(true)
			itemViewTable.activityDesc:setHide(false)
			itemViewTable.timeLabel:setHide(false)
			itemViewTable.timeInfo:setHide(false)
		end
	else  --历史比赛
		data = HistoryGambleData[index]
		timeLableStr = GetMultiLang("ml_ActivityGambleWindow&&rewardTime")
		timeStr = DealActivityTime(data.rewardStart, data.rewardEnd)
		itemViewTable.getRewardBtn:setHide(true)
		itemViewTable.throwCoinNum:setHide(true)
		itemViewTable.throwCoinLabel:setHide(true)
		itemViewTable.resultInfo:setHide(false)
		itemViewTable.getRewardBtn:setTag(index)

		local winTeamId = nil
		itemViewTable.scoreLeft:setText(GetMultiLang2("ml_ActivityGambleWindow&&scoreLable", 1, data.result[TEAM_ID_LEFT][2]))  -- 2 分数的下标
		itemViewTable.scoreRight:setText(GetMultiLang2("ml_ActivityGambleWindow&&scoreLable", 1, data.result[TEAM_ID_RIGHT][2]))
		if data.reward[TEAM_ID_LEFT][5] > data.reward[TEAM_ID_RIGHT][5] then  -- 5 比赛结果下标
			winTeamId = TEAM_ID_LEFT
		elseif data.reward[TEAM_ID_LEFT][5] < data.reward[TEAM_ID_RIGHT][5] then  -- 5 比赛结果下标
			winTeamId = TEAM_ID_RIGHT
		else
			winTeamId = 0 -- 0 表示平手
		end
		local flagImage = nil
		local vsBg = IMAGE_PATH.."vs.png"
		local resultData = GambleThrowData[data.id]
		if resultData == nil or resultData.team == nil then  --未投注  失效
			itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&outTimeLabel"))
			flagImage = IMAGE_PATH.."outTime_icon.png"
		else
			if winTeamId == resultData.team then  --胜利
				flagImage = IMAGE_PATH.."success_icon.png"
				vsBg = IMAGE_PATH.."vs_on.png"
				if tonumber(resultData.reward) > 0 then --已领
					flagImage = IMAGE_PATH.."get_end_icon.png"
					itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&successLabel"))
				elseif CurrentTime > data.rewardEnd then  --超过领取时间
					flagImage = IMAGE_PATH.."outTime_icon.png"
					vsBg = IMAGE_PATH.."vs.png"
					itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&successLabel"))
				else
					itemViewTable.resultInfo:setHide(true)
					itemViewTable.getRewardBtn:setHide(false)
					itemViewTable.throwCoinNum:setHide(false)
					itemViewTable.throwCoinLabel:setHide(false)
					itemViewTable.throwCoinNum:setText(resultData.cost)
				end
			elseif winTeamId == 0 then  -- 0平手 返还本金
				flagImage = IMAGE_PATH.."same_icon.png"
				vsBg = IMAGE_PATH.."vs_on.png"
				if tonumber(resultData.reward) > 0  then
					flagImage = IMAGE_PATH.."get_end_icon.png"
					itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&sameLabel"))
				elseif CurrentTime > data.rewardEnd then
					itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&sameLabel"))
				else
					itemViewTable.resultInfo:setHide(true)
					itemViewTable.getRewardBtn:setHide(false)
					itemViewTable.throwCoinNum:setHide(false)
					itemViewTable.throwCoinLabel:setHide(false)
					itemViewTable.throwCoinNum:setText(resultData.cost)
				end
			else -- 失败
				itemViewTable.resultInfo:setText(GetMultiLang("ml_ActivityGambleWindow&&failLabel"))
				flagImage = IMAGE_PATH.."fail_icon.png"
			end
		end
		thisGroup:RetainDynamicImage(flagImage)
		thisGroup:RetainDynamicImage(vsBg)
		itemViewTable.vsBg:setImage(vsBg)
		itemViewTable.flagImage:setImage(flagImage)
	end
	
	local timeLabelStrWidth = getStringWidth("Default-20", 20, timeLableStr)
	local timeInfoStrWidth = getStringWidth("Default-20", 20, timeStr)
	local timePosx = (itemViewTable.baseView:getWidth() - timeLabelStrWidth - timeInfoStrWidth)/2
	if timePosx < 0 then
		timePosx = 0
	end
	itemViewTable.timeLabel:setText(timeLableStr)
	itemViewTable.timeLabel:setX(timePosx)
	timePosx = timePosx + timeLabelStrWidth
	itemViewTable.timeInfo:setText(timeStr)
	itemViewTable.timeInfo:setX(timePosx)
	itemViewTable.nameLeft:setText(data.reward[TEAM_ID_LEFT][TEAM_INFO_INDEX_NAME])
	itemViewTable.ballNumLeft:setText(GetMultiLang2("ml_ActivityGambleWindow&&ballNum", 1, data.reward[TEAM_ID_LEFT][TEAM_INFO_INDEX_BALL]))
	itemViewTable.payNumLeft:setText(GetMultiLang2("ml_ActivityGambleWindow&&payNum", 1, (tonumber(data.reward[TEAM_ID_LEFT][TEAM_INFO_INDEX_PAY]))*100).."%")  --100 小数转换为百分数
	itemViewTable.nameRight:setText( data.reward[TEAM_ID_RIGHT][TEAM_INFO_INDEX_NAME])
	itemViewTable.ballNumRight:setText(GetMultiLang2("ml_ActivityGambleWindow&&ballNum", 1, data.reward[TEAM_ID_RIGHT][TEAM_INFO_INDEX_BALL]))
	itemViewTable.payNumRight:setText(GetMultiLang2("ml_ActivityGambleWindow&&payNum", 1, (tonumber(data.reward[TEAM_ID_RIGHT][TEAM_INFO_INDEX_PAY])*100).."%"))  --100 小数转换为百分数
end

--****************************************************************
--创建博彩item
function CreateOneGambleItem(parentView, index, width, height, offsetX, offsetY, isHistory)
	local itemViewTable = {}
    local baseView 			   = AddView(parentView, "baseView", offsetX, offsetY, width, height, false, true)
    itemViewTable.baseView 	   = baseView
    AddImageView(baseView, "itembg", 0, 0, width, height, false, false, false, IMAGE_PATH.."match_cell_bg.png") 
    itemViewTable.timeLabel    = AddLabelView(baseView, "timeLabel", 0, 10, width, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    itemViewTable.timeInfo     = AddLabelView(baseView, "timeInfo", 0, 10, width, 20, AlignLeft, "Default-20", 20, FONT_COLOR_YELLOW, false, "") 
    local vsView               = AddView(baseView, "vsView", 10, 70, 529, 184, false, false)
    itemViewTable.vsBg         = AddImageView(vsView, "vsBg", 0, 0, 529, 184, false, false, false, IMAGE_PATH.."vs_on.png")

    itemViewTable.nameLeft     = AddLabelView(vsView, "nameLeft", 30, 30, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    itemViewTable.ballNumLeft  = AddLabelView(vsView, "ballNumLeft", 20, 77, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    itemViewTable.payNumLeft   = AddLabelView(vsView, "payNumLeft", 20, 115, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")

    itemViewTable.nameRight    = AddLabelView(vsView, "nameRight", 340, 30, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    itemViewTable.ballNumRight = AddLabelView(vsView, "ballNumRight", 340, 77, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    itemViewTable.payNumRight  = AddLabelView(vsView, "payNumRight", 340, 115, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    local throwLableStr = GetMultiLang("ml_ActivityGambleWindow&&throwLable")
    if isHistory == false then
    	itemViewTable.activityDesc        = AddLabelView(baseView, "activityDesc", 0, 40, width, 20, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
    	itemViewTable.activityEnd         = AddLabelView(baseView, "activityEnd", 0, 20, width, 20, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivityGambleWindow&&startReward"))

	    itemViewTable.throwLeftBtn        = AddButtonView(baseView, index, 60, 245, 133, 52, "OnThrowLeftBtnClicked", "", nil, "", false, "", "", "", 1)
	    itemViewTable.throwLeftBtn:setDefaultClick(false)
	    itemViewTable.throwLeftBtnImage   = AddImageView(baseView, "throwLeftBtnImage", 60, 245, 133, 52, false, false, false, IMAGE_PATH.."select_on.png")
	    itemViewTable.throwLeftCoinLabel  = AddLabelView(baseView, "throwLeftCoinLabel", 70, 300, 76, 25, AlignRight, "Default-20", 20, FONT_COLOR_WHITE, false, throwLableStr)
	    itemViewTable.throwLeftCoinNum    = AddLabelView(baseView, "throwLeftCoin", 147, 300, 76, 25, AlignLeft, "Default-20", 20, FONT_COLOR_YELLOW, false, "")

	    itemViewTable.throwRightBtn	      = AddButtonView(baseView, index, 350, 245, 133, 52, "OnThrowRightBtnClicked", "", nil, "", false, "", "", "", 1)
	    itemViewTable.throwRightBtn:setDefaultClick(false)
	    itemViewTable.throwRightBtnImage  = AddImageView(baseView, "throwRightBtnImage", 350, 245, 133, 52, false, false, false, IMAGE_PATH.."select_on.png")
	    itemViewTable.throwRightCoinLabel = AddLabelView(baseView, "throwRightCoinLabel", 340, 300, 100, 25, AlignRight, "Default-20", 20, FONT_COLOR_WHITE, false, throwLableStr)
	    itemViewTable.throwRightCoinNum   = AddLabelView(baseView, "throwRightCoinNum", 440, 300, 100, 25, AlignLeft, "Default-20", 20, FONT_COLOR_YELLOW, false, "")
	else  --历史比赛
		itemViewTable.timeLabel:setY(25) --25 设置时间展示Y坐标下移
		itemViewTable.timeInfo:setY(25)
		vsView:setY(60)
		--得分
		itemViewTable.scoreLeft      = AddLabelView(vsView, "scoreLeft", 20, 160, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
		itemViewTable.scoreRight     = AddLabelView(vsView, "scoreRight", 340, 160, 170, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
		--领奖
		itemViewTable.getRewardBtn	 = AddButtonView(baseView, index, 215, 240, 133, 52, "OnGetRewardBtnClicked", "Default-22", 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivityGambleWindow&&getReward"), "png/ui/generalButtons/yellow_small_btn.png", "", 1)
	    itemViewTable.getRewardBtn:setDefaultClick(false)
	    itemViewTable.throwCoinLabel = AddLabelView(baseView, "throwCoinLabel", 210, 300, 100, 25, AlignRight, "Default-20", 20, FONT_COLOR_WHITE, false, throwLableStr)
	    itemViewTable.throwCoinNum   = AddLabelView(baseView, "throwCoinNum", 310, 300, 100, 25, AlignLeft, "Default-20", 20, FONT_COLOR_YELLOW, false, "")
	    --失败信息
	    itemViewTable.resultInfo     = AddLabelView(baseView, "failInfo", 200, 270, 160, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	    --成功或失败标记
	    itemViewTable.flagImage      = AddImageView(vsView, "flagImage", 188, 15, 153, 153, false, false, false, IMAGE_PATH.."success_icon.png")
	end
    return itemViewTable
end 

--点击投注按钮
function OnThrowLeftBtnClicked(btn)
	SelectedActivityIndex = tonumber(btn:getTag())
	local teamId, cost = GetThrowTeamById(CurrentGambleData[SelectedActivityIndex].id)
	if teamId == nil or teamId == TEAM_ID_LEFT then --可投注
		if CurrentTime < CurrentGambleData[SelectedActivityIndex].startTime then
			ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&gambleNotStart"), 2)
		elseif CurrentTime > CurrentGambleData[SelectedActivityIndex].endTime then
			ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&matchEnd"), 2)
		else
			local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
			if playerCoin == 0 then --元宝不足
				ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
				return
			end
			if cost ~= nil and cost >= tonumber(CurrentGambleData[SelectedActivityIndex].upperLimit) then
				ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&throwLimitLabel"), 2)
				return
			end
			SelectedTeamId = TEAM_ID_LEFT
			ShowQuickSelectedView()
		end
	else --不可投注
		ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&throwOneTeam"), 2)
	end
end

function OnThrowRightBtnClicked(btn)
	SelectedActivityIndex = tonumber(btn:getTag())
	local teamId, cost = GetThrowTeamById(CurrentGambleData[SelectedActivityIndex].id)
	if teamId == nil or teamId == TEAM_ID_RIGHT then --可投注
		if CurrentTime < CurrentGambleData[SelectedActivityIndex].startTime then
			ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&gambleNotStart"), 2)
		elseif CurrentTime > CurrentGambleData[SelectedActivityIndex].endTime then
			ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&matchEnd"), 2)
		else
			local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
			if playerCoin == 0 then --元宝不足
				ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
				return
			end
			if cost ~= nil and cost >= tonumber(CurrentGambleData[SelectedActivityIndex].upperLimit) then
				ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&throwLimitLabel"), 2)
				return
			end
			SelectedTeamId = TEAM_ID_RIGHT
			ShowQuickSelectedView()
		end
	else --不可投注
		ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&throwOneTeam"), 2)
	end
end

--领奖
function OnGetRewardBtnClicked(btn)
	SelectedActivityIndex = tonumber(btn:getTag()) 
	if CurrentTime < HistoryGambleData[SelectedActivityIndex].rewardStart then
		ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&rewardNotStart"), 2)
		return
	elseif CurrentTime > HistoryGambleData[SelectedActivityIndex].rewardEnd then
		ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&rewardEnd"), 2)
		return
	end
	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Activity.drawWorldCupReward"
	DataTable[2] = {HistoryGambleData[SelectedActivityIndex].id}
	local dataTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnGetRewardBtnClickedCallBack", 1)
end

function OnGetRewardBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetRewardBtnClickedCallBack: " .. tostring(dataJson))
    	local callBackData = DataCenterJsonDecode(dataJson)
    	--刷新数据
    	for i, v in pairs(GambleThrowData) do
    		if v.id == callBackData.myInfo.id then
    			v.reward = callBackData.myInfo.reward
    			break
    		end
    	end
    	XCLOG("OnGetRewardBtnClickedCallBack GambleThrowData "..tostring(json4lua_encode(GambleThrowData)))
    	DataCenterUpdateUserArchiveObject("UserArchive&&worldcup_activity", json4lua_encode(GambleThrowData))
    	--刷新面板 单个刷新
    	RefreshGambleItem(HistoryGambleItemTable[SelectedActivityIndex], SelectedActivityIndex, nil, nil, true)

        --恭喜获得界面
    	local rewardsData = {}
    	local index = 1
    	for k, v in pairs(callBackData.items) do 
    		local data = {}
    		data.id = k
    		data.value = v
    		rewardsData[index] = data
    		index = index + 1
    	end 
    	local bos = ByteArrayOutputStream()
    	bos:writeUTF8( json4lua_encode(rewardsData) )
        local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--通过活动id 获取投注数量和队伍
function GetThrowTeamById(activityId)
	for i, v in pairs(GambleThrowData) do
		if v.id == activityId then
			return v.team, tonumber(v.cost)
		end
	end
	return nil
end

function DealActivityTime(startTime, endTime)
	local startYear, startMon, startDay, startHour, startMin = DataCenterGetBrokenDownCustomizedTime(tonumber(startTime))
	local endYear, endMon, endDay, endHour, endMin = DataCenterGetBrokenDownCustomizedTime(tonumber(endTime))
	if string.len(startMon) < 2 then  -- 2 如果为一位数需要补零
		startMon = "0"..startMon
	end
	if string.len(startDay) < 2 then
		startDay = "0"..startDay
	end
	if string.len(startHour) < 2 then
		startHour = "0"..startHour
	end
	if string.len(startMin) < 2 then
		startMin = "0"..startMin
	end
	if string.len(endMon) < 2 then
		endMon = "0"..endMon
	end
	if string.len(endDay) < 2 then
		endDay = "0"..endDay
	end
	if string.len(endHour) < 2 then
		endHour = "0"..endHour
	end
	if string.len(endMin) < 2 then
		endMin = "0"..endMin
	end
	local str1 = GetMultiLang2("ml_ActivityGambleWindow&&timeInfo", 4, startHour, startMin, startMon, startDay)
	local str2 = GetMultiLang2("ml_ActivityGambleWindow&&timeInfo", 4, endHour, endMin, endMon, endDay)
	return str1.." ~ "..str2
end

--*****************************************************
function ShowQuickSelectedView()
	QuickSelectedView:setHide(false)
	SlideStripCenter:setSize(0, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX()-SlideItem:getWidth()/2)
	SelectedNumLabel:setText(1) --默认为1
	local strWidth = getStringWidth("Default-24", 24, 1)
	YuanbaoIcon:setX(SelectedNumLabel:getX() + strWidth + 15) -- 15 x 位移
end

--滑块选择投注数量
function OnSlideValueChanged(btn, value, offX)
	SlideStripCenter:setSize(offX, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX() + offX - SlideItem:getWidth()/2)
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	--判断是否达到投注上限
	local maxThrowNum = tonumber(CurrentGambleData[SelectedActivityIndex].upperLimit)
	local team, currentThrowNum = GetThrowTeamById(CurrentGambleData[SelectedActivityIndex].id)
	if currentThrowNum == nil then
		currentThrowNum = 0
	end
	local canMaxThrowNum = maxThrowNum - currentThrowNum
	if playerCoin < canMaxThrowNum then
		canMaxThrowNum = playerCoin
	end
	SelectedCoinNum = math.floor(offX * canMaxThrowNum / SLIDE_STRIP_WIDTH)
	if SelectedCoinNum == 0 then
		SelectedCoinNum = 1
	end
	SelectedNumLabel:setText(SelectedCoinNum)
	local strWidth = getStringWidth("Default-24", 24, SelectedCoinNum)
	YuanbaoIcon:setX(SelectedNumLabel:getX() + strWidth + 15) --15 x 位移
end

--确认选择
function OnSelectedOkBtnPressed(btn)
	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Activity.addWorldCupCost"
	DataTable[2] = {CurrentGambleData[SelectedActivityIndex].id, SelectedCoinNum, SelectedTeamId}
	local dataTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnThrowCoinCallBack", 1)
end

function OnThrowCoinCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnThrowCoinCallBack" .. tostring(dataJson))
    	local callBackData = DataCenterJsonDecode(dataJson)
    	--刷新数据
    	if #GambleThrowData == 0 then
    		GambleThrowData[CurrentGambleData[SelectedActivityIndex].id] = callBackData.myInfo
    	else
	    	for i, v in pairs(GambleThrowData) do
	    		if v.id == callBackData.myInfo.id then
	    			v.cost = callBackData.myInfo.cost
	    			break
	    		end
	    	end
	    end
    	XCLOG("OnThrowCoinCallBack GambleThrowData "..tostring(json4lua_encode(GambleThrowData)))
    	DataCenterUpdateUserArchiveObject("UserArchive&&worldcup_activity", json4lua_encode(GambleThrowData))
    	--刷新面板 单个刷新
    	RefreshGambleItem(CurrentGambleItemTable[SelectedActivityIndex], SelectedActivityIndex, nil, nil, false)
        OnSelectedCancleBtnPressed()
        ShowFloatMessage(GetMultiLang("ml_ActivityGambleWindow&&throwSuccess"), 2)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--取消选择
function OnSelectedCancleBtnPressed(btn)
	QuickSelectedView:setHide(true)
	SlideStripCenter:setSize(0, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX()-SlideItem:getWidth()/2)
	SelectedCoinNum = 1  --默认值为 1
end

--最大数量
function OnMaxNumButtonClicked(btn)
	SlideStripCenter:setSize(SLIDE_STRIP_WIDTH, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX() + SLIDE_STRIP_WIDTH - SlideItem:getWidth()/2)
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	--判断是否达到投注上限
	local maxThrowNum = tonumber(CurrentGambleData[SelectedActivityIndex].upperLimit)
	local team, currentThrowNum = GetThrowTeamById(CurrentGambleData[SelectedActivityIndex].id)
	if currentThrowNum == nil then
		currentThrowNum = 0
	end
	local canMaxThrowNum = maxThrowNum - currentThrowNum
	if playerCoin < canMaxThrowNum then
		canMaxThrowNum = playerCoin
	end
	SelectedCoinNum = canMaxThrowNum
	SelectedNumLabel:setText(SelectedCoinNum)
	local strWidth = getStringWidth("Default-24", 24, SelectedCoinNum)
	YuanbaoIcon:setX(SelectedNumLabel:getX() + strWidth + 15) --15 x 位移
end

--*****************************************************
--排行
--获取排行榜数据
function GetAllRankData()
	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Activity.getWorldCupRank"
	local dataTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnGetAllRankDataCallBack", 1)
end

function OnGetAllRankDataCallBack( event, is )
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetAllRankDataCallBack" .. tostring(dataJson))
        GambleAllRankData = DataCenterJsonDecode(dataJson)  
        RankView:setHide(false)
        local rankData = GambleAllRankData.localCost
		ShowRankView(rankData)
		RefreshPlayerRank(rankData)    
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnRankBtnPressed(btn)
	GetAllRankData()
end

--排行返回
function OnRankBackBtnPressed(btn)
	RankView:setHide(true)
end

--投注排行
function OnThrowRankBtnPressed(btn)
	ThrowRankBtnOn:setHide(false)
	RewardRankBtnOn:setHide(true)
	LocalServerBtnOn:setHide(false)
	AcrossServerBtnOn:setHide(true)
	CurrentRankType = RANK_TYPE_THROW
	local rankData = GambleAllRankData.localCost
	ShowRankView(rankData)
	RefreshPlayerRank(rankData)
end

--奖励排行
function OnRewardRankBtnPressed(btn)
	ThrowRankBtnOn:setHide(true)
	RewardRankBtnOn:setHide(false)
	LocalServerBtnOn:setHide(false)
	AcrossServerBtnOn:setHide(true)
	CurrentRankType = RANK_TYPE_REWARD
	local rankData = GambleAllRankData.localReward
	ShowRankView(rankData)
	RefreshPlayerRank(rankData)
end

--本服排行
function OnLocalServerBtnPressed(btn)
	LocalServerBtnOn:setHide(false)
	AcrossServerBtnOn:setHide(true)
	local rankData = GambleAllRankData.localReward
	if CurrentRankType == RANK_TYPE_THROW then
		rankData = GambleAllRankData.localCost
	end
	ShowRankView(rankData)
	RefreshPlayerRank(rankData)
end

--跨服排行
function OnAcrossServerBtnPressed(btn)
	LocalServerBtnOn:setHide(true)
	AcrossServerBtnOn:setHide(false)
	local rankData = GambleAllRankData.allReward
	if CurrentRankType == RANK_TYPE_THROW then
		rankData = GambleAllRankData.allCost
	end
	ShowRankView(rankData)
	RefreshPlayerRank(rankData)
end

function ShowRankView(rankData)
	XCLOG("ShowRankView: "..tostring(json4lua_encode(rankData)))
	local dataCount = #rankData
	if rankData == nil or dataCount == 0 then
		NotHaveRankLabel:setHide(false)
	else
		NotHaveRankLabel:setHide(true)
	end
	local itemWidth  = 543
	local itemHeight = 81
	local itemPosX   = 8
	local itemPosY   = 3
	local itemGapY   = 8
	for i, v in ipairs(rankData) do
		if RankItemTable[i] == nil then
			RankItemTable[i] = CreateRankItem(RankList, itemWidth, itemHeight, itemPosX, itemPosY)
		end
		RefreshRankItem(RankItemTable[i], v, itemPosY)
		itemPosY = itemPosY + itemHeight + itemGapY
	end
	for i = dataCount + 1, #RankItemTable do 
		RankItemTable[i].baseView:setHide(true)
	end
	RankList:setSize(RankList:getWidth(), RankList:getHeight())
end

function RefreshRankItem(itemViewTable, data, posY)
	itemViewTable.baseView:setHide(false)
	itemViewTable.baseView:setY(posY)
	local itemBg = IMAGE_PATH.."rank_bg_4.png"
	local numIcon = IMAGE_PATH.."num_icon_4.png"
	if data.rank <= RANK_NUM_THREE then
		itemBg = IMAGE_PATH.."rank_bg_"..data.rank..".png"
		numIcon = IMAGE_PATH.."num_icon_"..data.rank..".png"
	end
	thisGroup:RetainDynamicImage(itemBg)
	thisGroup:RetainDynamicImage(numIcon)
	itemViewTable.itemBg:setImage(itemBg)
	itemViewTable.numIcon:setImage(numIcon)
	itemViewTable.numLabel:setText(data.rank)
	itemViewTable.nameLabel:setText(data.name)
	if CurrentRankType == RANK_TYPE_THROW then
		itemViewTable.coinLabel:setText(data.cost)
	else
		itemViewTable.coinLabel:setText(data.reward)
	end
end

function CreateRankItem(parentView, width, height, posX, posY)
	local itemViewTable = {}
	local baseView 			= AddView(parentView, "baseView", posX, posY, width, height, false, true)
    itemViewTable.baseView 	= baseView
    itemViewTable.itemBg 	= AddImageView(baseView, "itembg", 0, 0, width, height, false, false, false, "") 
    itemViewTable.numIcon 	= AddImageView(baseView, "numIcon", 35, 19, 44, 44, false, false, false, "")
    itemViewTable.numLabel 	= AddLabelView(baseView, "numLabel", 35, 31, 44, 20, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "1")
    itemViewTable.nameLabel = AddLabelView(baseView, "nameLabel", 200, 28, 207, 24, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, "aaa")
    itemViewTable.coinLabel = AddLabelView(baseView, "coinLabel", 430, 28, 120, 24, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, "0000")
	return itemViewTable
end

function RefreshPlayerRank(rankData)
	local rank = GetPlayerRankByData(rankData)
	if rank == nil then
		PlayerRank:setText(GetMultiLang("ml_ActivityGambleWindow&&noRank"))
	else
		PlayerRank:setText(rank)
	end
	local coinNum = 0
	if CurrentRankType == RANK_TYPE_THROW then
		coinNum = GambleAllRankData.myInfo.cost
	else
		coinNum = GambleAllRankData.myInfo.reward
	end
	if coinNum == nil then
		coinNum = 0
	end
	PlayerCoin:setText(coinNum)
end

function GetPlayerRankByData(rankData)
	for i, v in ipairs(rankData) do
		if v.uid == GambleAllRankData.myInfo.uid then
			return v.rank
		end
	end
	return nil
end

--规则
function OnRuleBtnPressed(btn)
	RuleView:setHide(false)
end

--关闭规则
function OnRuleCloseButtonPressed(btn)
	RuleView:setHide(true)
end

--返回
function OnGoBackBtnPressed(btn)
	ShowWindowByName("HomeWindow", true)
end

function OnPayBtnClicked(btn)
	ShowWindowByName("RechargeWindow", true)
end



