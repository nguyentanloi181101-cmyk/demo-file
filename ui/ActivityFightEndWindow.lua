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
local RANK_REWARD_MAX_COL_NUM = 4         	-- 排行奖励的最大列数
local RANK_REWARD_ROW_NUM     = 5         	-- 排行奖励的行数
local SHOW_RANK_MAX_NUM       = 20        	-- 排行榜显示的最大数量
local BUY_MULTI_NUM           = 10        	-- 购买十次
local REWARD_MAX_ITEM_COL_NUM = 4 			-- 宝箱奖励每行的数量         
local DAY_SECOND_COUNT        = 86400   	-- 一天的秒数
local RANK_TOP_FOUR           = 4           -- 排行榜前四名
local RANK_ELEVN              = 11          -- 排行榜的第十一名
local DATA_TYPE_RANK_REWARD   = 9999        -- 排行奖励
local DATA_TYPE_BOX_REWARD    = 9998  		-- 宝箱奖励
local DATA_TYPE_CARD     	  = 9996		-- 立绘信息
local DATA_TYPE_LIMIT     	  = 9995 		-- 活动的限定数据 购买价格 上榜vip 战力要求
local PROGRESS_WIDTH          = 580 		-- 进度条宽
local PROGRESS_HEIGHT 		  = 10 			-- 进度条高
local ProgressStartPosx    	  = 60 			-- 进度条起始位置
local BATTLE_POINT_FACTOR     = 10000  		-- 战力系数 显示为xxx万
local BUY_TYPE_ONCE           = 0  			-- 购买一次类型
local BUY_TYPE_MULTI          = 1 			-- 购买多次类型

IsFirstIn 				= true
ActivityID 				= 0
BoxTable				= {}       			-- 宝箱
RankViewTable			= {}	   			-- 排行榜
RankData 				= {}       			-- 排行数据
RankRewardData         	= {}       			-- 排行奖励
BoxRewardData  			= {}       			-- 宝箱奖励
BoxData 				= {}
BoxDataCount   			= 0
CardData 				= {}       			-- 立绘和物品
LimitData 				= {}       			-- 活动的限定条件
RankRewardLabel    		= {}       
BoxRewardItemsTable     = {}      			-- 获得的宝箱奖励
CardItemsTable          = {}                -- 立绘物品列表
SelectedBoxId           = 1        			-- 选中的宝箱id
IsShowRankView 			= true     			-- 是否展示排行榜
IsFreeBuy               = true     			-- 是否免费购买  
NextDay5AM              = 0                 -- 第二天凌晨
BoxProgressPosX 		= {}
FreeBuyCount 			= 0 
SpecialItemMoveTrans 	= nil
SpecialItemMoveY 		= 10
SpecialItemMoveOffY 	= 10
SpecialItemMoveTimeFactor = 10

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
	GetRankRewardLabel()
end

function onShow()
	if IsFirstIn then
		ConfigActivityData()
		IsFirstIn = false
		InitFightEndInfo()
		InitRankRewardView()
		ShowBoxView()
		ShowRightRewardItemView()
	end
	RegisterTimer()
	ShowHeroView()
	GetFightEndRankData()
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
	ItemStopMoving()
	RemoveFightEndTimer()
	if RoleActionView ~= nil then
		DeleteRoleStandByOnly(HeroView, RoleActionView)
		RoleActionView = nil
	end
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    ActionParserInitialization()
    TimerInitialization()

    FightEndActivityTime 	= MainWindow_FightEndView_FightEndActivityTime
    FightEndActivityInfo 	= MainWindow_FightEndView_FightEndActivityInfo
    RankBtnOn 				= MainWindow_FightEndView_RankBtnView_RankBtnOn
	RankBtnLabel 			= MainWindow_FightEndView_RankBtnView_RankBtnLabel
	RankRewardBtnOn 		= MainWindow_FightEndView_RankBtnView_RankRewardBtnOn
	RankRewardBtnLabel 		= MainWindow_FightEndView_RankBtnView_RankRewardBtnLabel
	RankView 				= MainWindow_FightEndView_FightEndLeftView_RankView
	RankLimitInfo 			= MainWindow_FightEndView_FightEndLeftView_RankView_RankLimitInfo
	RankList 				= MainWindow_FightEndView_FightEndLeftView_RankView_RankList
	RankRewardView 			= MainWindow_FightEndView_FightEndLeftView_RankRewardView
	RankRewardList 			= MainWindow_FightEndView_FightEndLeftView_RankRewardView_RankRewardList
	ActivityTimeCountDownLabel = MainWindow_FightEndView_FightEndLeftView_ActivityTimeCountDownLabel
	RankEmptyInfo 			= MainWindow_FightEndView_FightEndLeftView_RankView_RankEmptyInfo
	HeroView 				= MainWindow_FightEndView_FightEndRightView_HeroView
	SpecialItemView 		= MainWindow_FightEndView_FightEndRightView_SpecialItemView
	SpecialItem 			= MainWindow_FightEndView_FightEndRightView_SpecialItemView_SpecialItem
	RightRewardInfo 		= MainWindow_FightEndView_FightEndRightView_RightRewardItemView_RightRewardInfo
	RightRewardItemPanel	= MainWindow_FightEndView_FightEndRightView_RightRewardItemView_RightRewardItemPanel
	ChargeBuyButtonView 	= MainWindow_FightEndView_FightEndRightView_BuyButtonView_ChargeBuyButtonView
	FreeTimeCountDownInfo   = MainWindow_FightEndView_FightEndRightView_BuyButtonView_ChargeBuyButtonView_FreeTimeCountDownInfo
	BuyOncePrice   			= MainWindow_FightEndView_FightEndRightView_BuyButtonView_ChargeBuyButtonView_BuyOncePrice
	BuyOnceBtnLabel 		= MainWindow_FightEndView_FightEndRightView_BuyButtonView_ChargeBuyButtonView_BuyOnceBtnLabel
	FreeBuyButtonView 		= MainWindow_FightEndView_FightEndRightView_BuyButtonView_FreeBuyButtonView
	FreeBuyButton 			= MainWindow_FightEndView_FightEndRightView_BuyButtonView_FreeBuyButtonView_FreeBuyButton
	BuyMultiPrice 			= MainWindow_FightEndView_FightEndRightView_BuyButtonView_BuyMultiPrice
	BuyMultiBtnLabel 		= MainWindow_FightEndView_FightEndRightView_BuyButtonView_BuyMultiBtnLabel
	ActivityEndView 		= MainWindow_FightEndView_FightEndRightView_ActivityEndView
	ActivityEndLabel 		= MainWindow_FightEndView_FightEndRightView_ActivityEndView_ActivityEndLabel
	FightEndBoxView 		= MainWindow_FightEndView_FightEndBoxView
	UserRankInfo 			= MainWindow_FightEndView_FightEndBoxView_UserRankInfo
	Progress 				= MainWindow_FightEndView_FightEndBoxView_Progress
	BoxRewardView 			= MainWindow_BoxRewardView
	BoxRewardTitle 			= MainWindow_BoxRewardView_RewardView_BoxRewardTitle
	BoxRewardInfo 			= MainWindow_BoxRewardView_RewardView_BoxRewardInfo
	BoxItemList 			= MainWindow_BoxRewardView_RewardView_BoxItemList
	BoxRewardEnterBtn		= MainWindow_BoxRewardView_RewardView_BoxRewardEnterBtn
	RuleInfoView 			= MainWindow_RuleInfoView
	RuleInfo 				= MainWindow_RuleInfoView_RuleInfo

    thisGroup:addListenerMsgRange(EVENT_SET_PAYACTIVITY_TYPE, EVENT_SET_PAYACTIVITY_TYPE)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitXmlMultiLang()
	FightEndActivityInfo:setText(GetMultiLang("ml_ActivityFightEndWindow&&activityDesc"))
	RankBtnLabel:setText(GetMultiLang("ml_ActivityFightEndWindow&&rankTitle"))
	RankRewardBtnLabel:setText(GetMultiLang("ml_ActivityFightEndWindow&&rankRewardTitle"))
	RightRewardInfo:setText(GetMultiLang("ml_ActivityFightEndWindow&&canGet"))
	BuyOnceBtnLabel:setText(GetMultiLang("ml_ActivityFightEndWindow&&buyOnce"))
	BuyMultiBtnLabel:setText(GetMultiLang("ml_ActivityFightEndWindow&&buyMulti"))
	FreeBuyButton:setText(GetMultiLang("ml_ActivityFightEndWindow&&freeBuy"))
	ActivityEndLabel:setText(GetMultiLang("ml_ActivityFightEndWindow&&activityEnd"))
	BoxRewardTitle:setText(GetMultiLang("ml_ActivityFightEndWindow&&boxRewardTitle"))
	RankEmptyInfo:setText(GetMultiLang("ml_ActivityFightEndWindow&&rankEmpty"))
end

function onEvent(msgid, is)
	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
            XCLOG("ActivityID..."..tostring(ActivityID))
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData 		 = {}
    local activityData 		 = {}
    if activityConfigJson ~= nil then
        activityData 		 = json4lua_decode(activityConfigJson)
    end
    for i, currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
    XCLOG("ActivityConfigData: "..tostring(json4lua_encode(ActivityConfigData)))

    RankRewardData = {}
	BoxRewardData = {}
	CardData = {}
	LimitData = {}
	BoxData = {}
	if ActivityConfigData.rewards ~= nil and ActivityConfigData.rewards ~= "" then
		for i, v in ipairs(ActivityConfigData.rewards) do 
			if v.id == DATA_TYPE_RANK_REWARD then  --排行奖励
				if v.rank <= RANK_TOP_FOUR or v.rank == RANK_ELEVN then -- RANK_TOP_FOUR 前四名  RANK_ELEVN：十一名
					table.insert(RankRewardData, v)   
				end
			elseif v.id == DATA_TYPE_BOX_REWARD then   -- 宝箱奖励
				table.insert(BoxData, v)
			elseif v.id == DATA_TYPE_CARD then   -- 立绘
				table.insert(CardData, v)
			elseif v.id == DATA_TYPE_LIMIT then   -- 活动的限定数据 购买价格 上榜vip 战力要求
				table.insert(LimitData, v)
			end 
		end
	end 
	table.sort(BoxData, SortBoxData)
	BoxDataCount = #BoxData
	XCLOG("BoxData "..json4lua_encode(BoxData))
	local data = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&"..tostring(ActivityID))
	XCLOG("pay_activity data0.."..tostring(json4lua_encode(data)))
	if data ~= nil and data ~= "" then 
		BoxRewardData = data
	end 
	XCLOG("LimitData "..json4lua_encode(LimitData))
	FreeBuyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&drawPackCount")
end

function SortBoxData(a, b)
   return a.point < b.point
end

function SortRankRewardDataByRank(a, b)
	return a.rank < b.rank
end

--***********************************
function GetRankRewardLabel()
	RankRewardLabel     = {}
	RankRewardLabel[1]	= GetMultiLang("ml_ActivityFightEndWindow&&rankNumberOne")
	RankRewardLabel[2]	= GetMultiLang("ml_ActivityFightEndWindow&&rankNumberTwo")
	RankRewardLabel[3]	= GetMultiLang("ml_ActivityFightEndWindow&&rankNumberThree")
	RankRewardLabel[4]	= GetMultiLang("ml_ActivityFightEndWindow&&rankNumberFour")
	RankRewardLabel[5]	= GetMultiLang("ml_ActivityFightEndWindow&&rankNumberFive")
	XCLOG("RankRewardLabel"..tostring(json4lua_encode(RankRewardLabel)))
end

function InitFightEndInfo()
	FightEndActivityTime:setText(ActivityConfigData.content)
	XCLOG("LimitData.battlePoint: "..tostring(LimitData[1].vip).."  "..tostring(LimitData[1].battlePoint))
	local limitStr = GetMultiLang2("ml_ActivityFightEndWindow&&rankLimitInfo", 2, LimitData[1].vip, LimitData[1].battlePoint/BATTLE_POINT_FACTOR)
	DynamicConfigRichTextColor(RankLimitInfo, limitStr, "Default-20", 20, FONT_COLOR_WHITE, true, nil)
	BuyOncePrice:setText(LimitData[1].price)
	BuyMultiPrice:setText(BUY_MULTI_NUM*LimitData[1].price)
	RuleInfo:rtClear()
	local endYear, endMon, endDay,endHour = DataCenterGetBrokenDownCustomizedTime(tonumber(ActivityConfigData.endTime))
	local endTime = GetMultiLang2("ml_ActivityFightEndWindow&&endTime", 4, endYear, endMon, endDay, endHour)
	local ruleText = GetMultiLang2("ml_ActivityFightEndWindow&&ruleText", 2, LimitData[1].singlePoint, endTime)
	RuleInfo:rtAppendText(ruleText, "Default-20" , 20 , FONT_COLOR_WHITE, "")
end

--**********************************************************************
--排行榜按钮
function OnRankButtonPressed( btn )
	XCLOG("OnRankButtonPressed")
	RankBtnOn:setHide(false)
	RankRewardBtnOn:setHide(true)
	RankRewardView:setHide(true)
	RankView:setHide(false)
end

--排行奖励
function OnRankRewardButtonPressed( btn )
	XCLOG("OnRankRewardButtonPressed")
	RankBtnOn:setHide(true)
	RankRewardBtnOn:setHide(false)
	RankView:setHide(true)
	RankRewardView:setHide(false)
end

--排行榜
function GetFightEndRankData()
	MainWindow:setEnable(false)
	sendEvent( EVENT_DISABLE_DOCK, nil, "Dock", true )
	local DataTable = {}
	DataTable[1] = "Activity.getDrawPackNewRank"
	DataTable[2] = { ActivityID } 
	local dataTableJsonStr = json4lua_encode( DataTable )
	XCLOG("GetFightEndRankData : "..tostring(dataTableJsonStr))
	sendBackEndRequest(thisGroup, dataTableJsonStr, "GetFightEndRankDataCallBack", 1)	
end 

function GetFightEndRankDataCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("DuoBaoBuyButtonClickedCallBack ec..: ".. tostring(ec))
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("GetTaoFaRankDataCallBack" .. tostring(dataJson))
        if dataJson == nil or dataJson == "" then
        	FightEndRankData = {}
        else
        	local callBackData = DataCenterJsonDecode(dataJson)
        	FightEndRankData = callBackData
        end 
        if IsShowRankView then
        	ShowRankView()
        end 
    else
        ShowErrorCodeMessage(ec)
    end
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock", true )
    MainWindow:setEnable(true)
end 

function ShowRankView()
	local itemPosX   = 3
	local itemPosY   = 1
	local itemWidth  = 298
	local itemHeight = 34
	local itemGapY   = 3
	local len = #FightEndRankData.ranks
	if len == 0 then
		RankEmptyInfo:setHide(false)
	else
		RankEmptyInfo:setHide(true)
	end
	local userStr = GetMultiLang2("ml_ActivityFightEndWindow&&userInfo", 2, FightEndRankData.myRank.rank, FightEndRankData.myRank.point)
	DynamicConfigRichTextColor(UserRankInfo, userStr, "Default-20", 20, FONT_COLOR_WHITE, true)
	if len > SHOW_RANK_MAX_NUM then 
		len = SHOW_RANK_MAX_NUM
	end 
	for i=1, len do 
		if RankViewTable[i] == nil then
			RankViewTable[i] = CreateRankItem(i, itemPosX, itemPosY, itemWidth, itemHeight)
		else
			RankViewTable[i].baseView:setHide(false)
		end
		RefreshRankItem(i, itemPosX, itemPosY)
		itemPosY = itemPosY + itemHeight + itemGapY
	end 
	for i=len+1, #RankViewTable do 
		RankViewTable[i].baseView:setHide(true)
	end 
	RankList:setSize(RankList:getWidth(), RankList:getHeight())
end 

function RefreshRankItem(index, posx, posy)
	local rankData = FightEndRankData.ranks[index]
	XCLOG("RefreshRankItem"..tostring(json4lua_encode(rankData)))
	local cellBg = "png/ui/windows/ActivityFightEndWindow/rankCell_4.png"
	if index < RANK_TOP_FOUR then
		cellBg = "png/ui/windows/ActivityFightEndWindow/rankCell_"..index..".png"
	end
	RankViewTable[index].baseView:setY(posy)
	thisGroup:RetainImage(cellBg)
	RankViewTable[index].bg:setImage(cellBg)
	RankViewTable[index].rankNum:setText(rankData.rank)
	RankViewTable[index].rankName:setText(rankData.name)
	RankViewTable[index].rankScore:setText(rankData.point)
end

function CreateRankItem(index, posx, posy, width, height)
	local itemViewTable = {}
	local baseView = AddView(RankList, "baseView", posx, posy, width, height, true, false)
	itemViewTable.baseView = baseView
	local cellBg = "png/ui/windows/ActivityFightEndWindow/rankCell_4.png"
	if index < RANK_TOP_FOUR then
		cellBg = "png/ui/windows/ActivityFightEndWindow/rankCell_"..index..".png"
	end
	itemViewTable.bg 	   	= AddImageView(baseView, "bg", 0, 0, width, height, false, false, false, cellBg)
	itemViewTable.rankNum  	= AddLabelView(baseView, "rankNum", 13, 0, 30, 30, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, index)
	itemViewTable.rankName 	= AddLabelView(baseView, "rankName", 60, 7, 160, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	itemViewTable.rankScore = AddLabelView(baseView, "rankScore"..index, 205, 7, 98, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	return itemViewTable
end

--*****************************************************
--排行奖励
function InitRankRewardView()
	local itemPosx    = 5
	local itemPosy    = 4
	local itemWidth   = 296
	local itemHeight  = 92
	local itemGapY    = 5
	for i=1, RANK_REWARD_ROW_NUM do  -- RANK_REWARD_ROW_NUM 五个档位
		local itemTable = CreateRankRewardItem(i, itemPosx, itemPosy, itemWidth, itemHeight)
		RefreshRankRewardItem(itemTable, i)
		itemPosy = itemPosy + itemHeight + itemGapY
	end 
	RankRewardList:setSize(RankRewardList:getWidth(), RankRewardList:getHeight())
end 

function RefreshRankRewardItem(container, index)
	DynamicConfigRichTextColor(container.rankLabel, RankRewardLabel[index], "Default-18", 18, FONT_COLOR_WHITE)
	local rewardData = RankRewardData[index]
	XCLOG("RefreshRankRewardItem"..tostring(json4lua_encode(rewardData)))
	local itemPosx    = 7
	local itemPosy    = 25
	local itemWidth   = 60
	local itemHeight  = 60
	local itemGapX    = 14
	local rewardItemNum = #rewardData.items
	if rewardItemNum > RANK_REWARD_MAX_COL_NUM then  -- RANK_REWARD_MAX_COL_NUM 排行奖励每行最多四个
		rewardItemNum = RANK_REWARD_MAX_COL_NUM
	end 
	for i=1, rewardItemNum do 
		local itemId    = rewardData.items[i][1]  --[1] : id
		local itemCount = rewardData.items[i][2]  -- [2] : 数量
		local item 	    = CreateRewardItem(container.baseView, index, itemWidth, itemHeight, itemPosx, itemPosy, false)
		RefreshRewardItem(item, itemId, itemCount, itemPosx, itemPosy)
		itemPosx        = itemPosx + itemWidth + itemGapX
	end
end 

function CreateRankRewardItem(index, posx, posy, itemWidth, itemHeight)
	local itemTable = {}
	local baseView      = AddView(RankRewardList, "baseView", posx, posy, itemWidth, itemHeight, true, false)
	itemTable.baseView  = baseView
	AddImageView(baseView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/ActivityFightEndWindow/rewardCellBg.png")
	itemTable.rankLabel = AddRichTextView(baseView, "rankNum", 10, 0, itemWidth, 20, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "")
	return itemTable
end

--*****************************************************
--活动倒计时
function RegisterTimer()
	XCLOG("OK in RegisTimer")
	if FightEndTimer == nil then
		GetNextDay5AM()
		FightEndTimer = RegistTimerEvent(1, UpdateTimer, nil)
		EnableTimer(FightEndTimer)
	end
end

function RemoveFightEndTimer()
	XCLOG("RemoveFightEndTimer")
	DisableTimer(FightEndTimer)
	FightEndTimer = nil
end

function UpdateTimer()
	--更新活动倒计时
	local endTime = ActivityConfigData.endTime - DAY_SECOND_COUNT*LimitData[1].endDay
	local currentTime = DataCenterGetServerTime()
	if currentTime < endTime then
		local time = math.floor(endTime - currentTime)
		local timeStr = GetMultiLang2("ml_ActivityFightEndWindow&&activityTimeCountDown", 1, FormatStandardDuration( time ))
    	DynamicConfigRichTextColor(ActivityTimeCountDownLabel, timeStr, "Default-20", 20, FONT_COLOR_WHITE, false, nil)
		RefreshFreeBuyTime()
	else
		RemoveFightEndTimer()
		BuyButtonView:setHide(true)
		ActivityEndView:setHide(false)
	end
end

NextDay5AM = 0
function GetNextDay5AM()
	local currentTime = DataCenterGetServerTime()
	local time0am = getCustomizedDayStartTimeStampUTC8(currentTime)
    local time5am = time0am + 5 * 3600  -- 凌晨五点
	NextDay5AM = time5am + DAY_SECOND_COUNT
end

function RefreshFreeBuyTime()
	if FreeBuyCount == nil or FreeBuyCount == "" then
		FreeBuyCount = 0
	end
	if FreeBuyCount >= LimitData[1].freeTimes then
		local currentTime = DataCenterGetServerTime()
    	local time = NextDay5AM - currentTime
    	if time > 0 then
    		FreeBuyButtonView:setHide(true)
			ChargeBuyButtonView:setHide(false)
    		FreeTimeCountDownInfo:setHide(false)
    		local timeStr = GetMultiLang2("ml_ActivityFightEndWindow&&freeTimeCountDown", 1, FormatDuration( math.floor(time) ))
    		DynamicConfigRichTextColor(FreeTimeCountDownInfo, timeStr, "Default-20", 20, FONT_COLOR_WHITE, false, nil)
    	else
    		FreeBuyButtonView:setHide(false)
			ChargeBuyButtonView:setHide(true)
			FreeTimeCountDownInfo:setHide(true)
    	end
    else
    	FreeTimeCountDownInfo:setHide(true)
    	FreeBuyButtonView:setHide(false)
		ChargeBuyButtonView:setHide(true)
    end
end

--*****************************************************
--武侠立绘
function ShowHeroView()
	local itemData = GetItemBaseInfoById(CardData[1].card)
	if itemData.icon == nil then
		SpecialItemView:setHide(true)
		HeroView:setHide(false)
		if RoleActionView ~= nil then
			DeleteRoleStandByOnly(HeroView, RoleActionView)
			RoleActionView = nil
		end
		RoleActionView = CreateRoleViewStandByOnly(HeroView, RoleResIDFilter(CardData[1].card), "roleActionView", false)
	    if RoleActionView ~= nil then
	        RoleActionView.MainView:setRenderScale(1.3)
	        RoleActionView.MainView:setPosition(HeroView:getWidth()/2 - RoleActionView.FootPosX, HeroView:getHeight()/2 -RoleActionView.FootPosY-20)
	        ShowRoleAction(RoleActionView, kActionIDStandBy)
	        PlayRoleAction(RoleActionView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	    end
	else
		HeroView:setHide(true)
		SpecialItemView:setHide(false)
		local itemIcon = GetItemImageByID(CardData[1].card)
		thisGroup:RetainImage(itemIcon)
		SpecialItem:setImage(itemIcon)
		ItemSatrtMove1()
	end
end

function ItemSatrtMove1()
	local startMoveY = math.floor(SpecialItemView:getY()) 
	local endMoveY = SpecialItemMoveY + SpecialItemMoveOffY
	local moveOffY = 0
	if endMoveY > startMoveY then
		moveOffY = endMoveY - startMoveY
	else
		moveOffY = startMoveY - endMoveY
	end
	local moveTime = moveOffY / SpecialItemMoveTimeFactor
	SpecialItemMoveTrans = SpecialItemView:setPositionTrans(0, startMoveY, 0, endMoveY , 
 			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,  moveTime, 0, "", "", "ItemSatrtMove2", 0)
end

function ItemSatrtMove2()
	local startMoveY = math.floor(SpecialItemView:getY()) 
	local endMoveY = SpecialItemMoveY - SpecialItemMoveOffY
	local moveOffY = 0
	if endMoveY > startMoveY then
		moveOffY = endMoveY - startMoveY
	else
		moveOffY = startMoveY - endMoveY
	end
	local moveTime = moveOffY / SpecialItemMoveTimeFactor
	SpecialItemMoveTrans = SpecialItemView:setPositionTrans(0,  startMoveY, 0, endMoveY , 
 			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,  moveTime, 0, "", "", "ItemSatrtMove1", 0)
end

function ItemStopMoving()
	XCLOG("OK IN ItemStopMoving() ")
	cancelViewAnimation(SpecialItemMoveTrans)
end

function ShowRightRewardItemView()
	local itemPosx = 5
	local itemPosy = 3
	local itemWidth = 60
	local itemHeight = 60
	local itemGapX = 10
	local len = #CardData[1].items
	for i=1, len do
		if CardItemsTable[i] == nil then
			CardItemsTable[i] = CreateRewardItem(RightRewardItemPanel, i, itemWidth, itemHeight, itemPosx, itemPosy, false)
		end
		RefreshRewardItem(CardItemsTable[i], CardData[1].items[i], 0, itemPosx, itemPosy)
		itemPosx = itemPosx + itemWidth + itemGapX
	end
	for i=len+1, #CardItemsTable do
		CardItemsTable[i].baseview:setHide(true)
	end
end

--*****************************************************************
--够买按钮操作
function OnBuyOnceBtnPressed( btn )
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBuyMultiBtnPressed: "..tostring(playerCoin))
	if playerCoin < LimitData[1].price then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		IsFreeBuy = false
		OnSendBuyFightEndRequest(BUY_TYPE_ONCE)
	end
end

function OnFreeBuyBtnPressed( btn )
	IsFreeBuy = true
	OnSendBuyFightEndRequest(BUY_TYPE_ONCE)
end

function OnBuyMultiBtnPressed( btn )
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBuyMultiBtnPressed: "..tostring(playerCoin))
	if playerCoin < LimitData[1].price*BUY_MULTI_NUM then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		IsFreeBuy = false
		OnSendBuyFightEndRequest(BUY_TYPE_MULTI)
	end
end

--购买接口
function OnSendBuyFightEndRequest(buyType)
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.drawPackNewActivity"
    requestData[2] = { ActivityID, buyType }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("OnSendBuyFightEndRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendBuyFightEndRequestCallBack", 1)
end

function OnSendBuyFightEndRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
        local callBackData = DataCenterJsonDecode(dataJson)
        XCLOG("OnSendBuyFightEndRequestCallBack: "..tostring(dataJson))
    	DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(ActivityID), json4lua_encode(callBackData.activity_data))
    	BoxRewardData = callBackData.activity_data
    	FightEndRankData = callBackData.allRank
		if IsFreeBuy then
			FreeBuyCount = FreeBuyCount + 1
    		DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&drawPackCount", json4lua_encode(FreeBuyCount))
    	end
    	ShowRankView()
        SetBoxState()
    	SetBoxProgress()
    	--恭喜获得界面
    	-- ShowRewardWindow(callBackData.rewards)
    	local rewardsData = {}
    	local index = 0
    	for k, v in pairs(callBackData.rewards) do 
    		index = index + 1
    		rewardsData[index] = {}
    		rewardsData[index].id = tonumber(k)
    		rewardsData[index].value = v
    		rewardsData[index].sortId = GetItemBaseInfoById(k,"sortId")
    	end 
    	table.sort(rewardsData, SortItemBySortId)
    	XCLOG("rewardsData : "..tostring(json4lua_encode(rewardsData)))
    	local bos = ByteArrayOutputStream()
    	bos:writeUTF8( json4lua_encode(rewardsData) )
        local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")   	
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--**********************************************************
--宝箱
function ShowBoxView()
	BoxTable = {}
	BoxProgressPosX = {}
	local boxPosY    = 42
	local boxWidth   = 60
	local boxHeight  = 60
	local boxGapx    = (PROGRESS_WIDTH - (BoxDataCount)*boxWidth)/BoxDataCount
	local boxPosX    = ProgressStartPosx + boxGapx
	-- BoxProgressPosX[1] = stPosX
	for i=1, BoxDataCount do 
		BoxTable[i] = {}
		local baseView 		 = AddView( FightEndBoxView, "boxBaseView", boxPosX, boxPosY, boxWidth, boxHeight, false, false)
		BoxTable[i].baseView = baseView
		BoxTable[i].open  	 = AddImageView(baseView, "boxon"..i, 0, 0, boxWidth, boxHeight, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_empty.png")
		BoxTable[i].off 	 = AddImageView(baseView, "boxoff"..i, 0, 0, boxWidth, boxHeight, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_unavailable.png")
		BoxTable[i].label 	 = AddLabelView(baseView, "boxlabel"..i, 0, boxHeight+2, boxWidth, 25, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, BoxData[i].point)
		BoxTable[i].fx 		 = AddEffectView(baseView, "UI-baoxiang01", "box"..i, -1, "", true, 20, 30, 1)
    	BoxTable[i].fx:setTouchEnable(0)
    	BoxTable[i].fx:setHide(true)
    	BoxTable[i].button   = AddButtonView(baseView, i, 0, 0, boxWidth, boxHeight, "OnBoxButtonClicked", "", nil, "", false, "","", "", 0, false)
    	BoxTable[i].button:setDefaultClick(false)
    	BoxProgressPosX[i] = boxPosX + boxWidth/2 + 30
    	boxPosX = boxPosX + boxWidth + boxGapx
	end 
	XCLOG("BoxProgressPosX: "..tostring(json4lua_encode(BoxProgressPosX)))
    SetBoxState()
    SetBoxProgress()
end 

--设置宝箱状态
function SetBoxState()
	for i, boxData in ipairs(BoxData) do 
		XCLOG("boxdata point.."..tostring(boxData.point))
		local isfind = false
		if BoxRewardData.rewards ~= nil and BoxRewardData.rewards ~= "" then
			for k,v in ipairs(BoxRewardData.rewards) do 
				if boxData.point == v then
					isfind = true
					break
				end 
			end 
		end 
		if isfind then  --已开启的宝箱
			BoxTable[i].open:setHide(false)
			BoxTable[i].off:setHide(true)
			BoxTable[i].fx:setHide(true)
			BoxTable[i].label:setColor(FONT_COLOR_YELLOW)
		else
			if BoxRewardData.sum ~=nil and BoxRewardData.sum >= boxData.point then  --可开启未开启
				BoxTable[i].open:setHide(true)
				BoxTable[i].off:setHide(false)
				BoxTable[i].fx:setHide(false)
				BoxTable[i].label:setColor(FONT_COLOR_YELLOW)
			else
				BoxTable[i].open:setHide(true)  --未开启
				BoxTable[i].off:setHide(false)
				BoxTable[i].fx:setHide(true)
				BoxTable[i].label:setColor(FONT_COLOR_WHITE)
			end
		end 
	end
end 

--宝箱进度条
function SetBoxProgress()
	if BoxRewardData.sum == nil or BoxRewardData.sum == "" or BoxRewardData.sum == "0" then
		Progress:setSize(0, 0)
		return
	end 
	local currentPos = 0
	for i, v in ipairs(BoxData) do 
		if BoxRewardData.sum <= v.point then
			currentPos = i
			break
		end 
	end 
	local currentProgressWidth = 0
	if currentPos == 0 then
		currentProgressWidth = PROGRESS_WIDTH
	elseif currentPos == 1 then 
		currentProgressWidth = BoxRewardData.sum*(BoxProgressPosX[currentPos]-ProgressStartPosx)/BoxData[currentPos].point
	else
		currentProgressWidth = (BoxRewardData.sum-BoxData[currentPos-1].point)*(BoxProgressPosX[currentPos]-BoxProgressPosX[currentPos-1])/(BoxData[currentPos].point - BoxData[currentPos-1].point) + BoxProgressPosX[currentPos-1] - ProgressStartPosx
	end
	Progress:setSize(currentProgressWidth, PROGRESS_HEIGHT)
end

--点击宝箱
function OnBoxButtonClicked(btn)
	SelectedBoxId = tonumber(btn:getTag())
	local isfind = false
	local openBoxNeedPoint = tonumber(BoxData[SelectedBoxId].point)
	if BoxRewardData.rewards ~= nil and BoxRewardData.rewards ~= "" then
		for k,v in ipairs(BoxRewardData.rewards) do 
			if openBoxNeedPoint == tonumber(v) then
				isfind = true
				break
			end 
		end 
	end 
	if isfind then  --已开启的宝箱
		ShowBoxRewardView(true)
	else
		if BoxRewardData.sum ~= nil and tonumber(BoxRewardData.sum) >= openBoxNeedPoint then  --可开启未开启
			MainWindow:setEnable(false)
			local DataTable = {}
			DataTable[1] = "Activity.drawPackNewBoxesReward"
			DataTable[2] = { ActivityID, openBoxNeedPoint } 
			local dataTableJsonStr = json4lua_encode( DataTable )
			sendBackEndRequest(thisGroup, dataTableJsonStr, "OnBoxButtonClickedCallBack", 1)
		else
		 	--未开启
			ShowBoxRewardView(false)
		end
	end
end

--开启宝箱回调
function OnBoxButtonClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("DuoBaoBuyCallBack ec..: "..ec)
    if ec == 0 then
    	local dataJson = is:readUTF8()
        local callBackData = DataCenterJsonDecode(dataJson)
        XCLOG("OK SHOW OnBoxButtonClickedCallBack " .. tostring(dataJson))
        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(ActivityID), json4lua_encode(callBackData.activity_data))
        BoxRewardData = callBackData.activity_data

        SetBoxState()
    	SetBoxProgress()
    	--恭喜获得界面
    	local rewardsData = {}
    	for i, v in ipairs(BoxData[SelectedBoxId].items) do 
    		local data = {}
    		data.id = v[1]
    		data.value = v[2]
    		rewardsData[i] = data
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

--宝箱奖励view -- isOpenedBox  是否为已经开启的宝箱
function ShowBoxRewardView(isOpenedBox)
	BoxRewardView:setHide(false)
	ShowDockAndHeaderMask()
	if isOpenedBox then
		BoxRewardInfo:setText("")
	else
		BoxRewardInfo:setText(GetMultiLang2("ml_ActivityFightEndWindow&&reachScore", 1, BoxData[SelectedBoxId].point))
	end 
	ShowBoxItemList()	
end

--宝箱奖励list
function ShowBoxItemList()
	local itemWidth = 85
	local itemHeight = 85
	local itemGapX  = 30
	local itemGapY	= 35
	local itemPosX  = 35
	local itemPosY  = 5
	local itemCount = #BoxData[SelectedBoxId].items
	if itemCount <= REWARD_MAX_ITEM_COL_NUM then
		itemPosX = (BoxItemList:getWidth() - itemCount*itemWidth - (itemCount-1)*itemGapX)/2
	end 
	for i,v in ipairs(BoxData[SelectedBoxId].items) do 
		if BoxRewardItemsTable[i] == nil then
			BoxRewardItemsTable[i] = CreateRewardItem(BoxItemList, i, itemWidth, itemHeight, itemPosX, itemPosY, true)	
		end
		RefreshRewardItem(BoxRewardItemsTable[i], v[1], v[2], itemPosX, itemPosY)
		itemPosX = itemPosX + itemWidth + itemGapX	
		if i%REWARD_MAX_ITEM_COL_NUM == 0 then
			itemPosY = itemPosY + itemHeight + itemGapY
			itemPosX = 35
		end 
	end
	for i=itemCount+1, #BoxRewardItemsTable do 
		BoxRewardItemsTable[i].baseView:setHide(true)
	end 
	BoxItemList:setSize(BoxItemList:getWidth(), BoxItemList:getHeight())
end

--关闭宝箱奖励面板
function OnCloseBoxRewardBtnPressed(btn)
	BoxRewardView:setHide(true)
	HideDockAndHeaderMask()
end

--****************************************************************
--创建item
function CreateRewardItem(parentView, index, width, height, offsetX, offsetY, isShowName)
	local itemViewTable = {}
    local baseView 			= AddView(parentView, "baseView", offsetX, offsetY, width, height, false, true)
    baseView:setHide(true)
    itemViewTable.baseView 	= baseView
    AddImageView(baseView, "itembg", 0, 0, width, height, false, false, false, "png/ui/frames/item_bg.png") 
    itemViewTable.icon      = AddImageView(baseView, "icon", 3, 3, width-6, height-6, false, false, false, "")   
    if isShowName == true then 
    	itemViewTable.nameLabel = AddLabelView(baseView, "name", 0, height+5, width, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    end
    itemViewTable.numLabel 	= AddLabelView(baseView, "num", 0, height-20, width-3, 20, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    local button 			= AddButtonView(baseView, index, 0, 0, width, height, "OnItemClicked", "", nil, "", false, "", "", "", 1)
    button:setDefaultClick(false)
    itemViewTable.button 	= button
    return itemViewTable
end 

function RefreshRewardItem(itemViewTable, itemId, itemNum, itemPosX, itemPosY)
	XCLOG("RefreshRewardItem: "..tostring(itemNum))
	local itemData = GetItemBaseInfoById( itemId )
	local iconImage = GetItemImageByID( itemId )
    itemViewTable.baseView:setHide(false)
    itemViewTable.baseView:setX( itemPosX )
    itemViewTable.baseView:setY( itemPosY )
    thisGroup:RetainDynamicImage(iconImage)
    itemViewTable.icon:setImage(iconImage)
    if itemViewTable.nameLabel ~= nil then
    	itemViewTable.nameLabel:setText( itemData.name )
    end
    if itemNum ~= nil and tonumber(itemNum) > 0 then
    	itemViewTable.numLabel:setText( itemNum )  
    end
    itemViewTable.button:setTag(itemId)
end 

--显示物品详情tip
function OnItemClicked(btn)
    local id = btn:getTag()
    local currentItemInfo = GetItemBaseInfoById(id)
    local iconURL = GetItemImageByID( id )
    ShowToolTip(MainWindow, btn, iconURL, currentItemInfo.name, currentItemInfo.desc1, nil, nil, nil, id)
end

function OnGoBackBtnPressed( btn )
	ShowWindowByName("HomeWindow", true)
end

function OnRuleBtnPressed( btn )
	ShowDockAndHeaderMask()
	RuleInfoView:setHide(false)
end

function OnCloseRuleInfoBtnPressed(btn)
	HideDockAndHeaderMask()
	RuleInfoView:setHide(true)
end

function OnPayBtnClicked( btn )
	ShowWindowByName("RechargeWindow", true)
end

function ShowDockAndHeaderMask()
	sendEvent( EVENT_ENABLE_BLACK_HEADER, nil, "Header", true)
	sendEvent( EVENT_SHOW_BLACK_DOCK, nil, "Dock",true)
end

function HideDockAndHeaderMask()
	sendEvent( EVENT_DISABLE_BLACK_HEADER, nil, "Header", true)
	sendEvent( EVENT_HIDE_BLACK_DOCK, nil, "Dock",true)
end

function SortItemBySortId(a, b)
	return a.sortId < b.sortId
end





