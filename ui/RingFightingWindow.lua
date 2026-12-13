-- RingFightingWindow.lua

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

InRingFightingInfo   = false
function HideGroup()
	thisGroup:setHide(true)
end


CurrentServerTime = 0
YingXiongTieItemImageSrc = nil
function onShow()
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	sendEvent( EVENT_ENABLE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_ENABLE_HEADER, nil, "UIMainFrame",true)

	if InRingFightingInfo  == true or IsComeFromBattle == true then
		MainView_RuleView:setHide(true)
		MainView_RingFightView:setHide(true)
		GetKeepRingData()
		AnimationOnShow( MainView_RingFightPlayerView, MainView_RingFightPlayerView_TopView, MainView_RingFightPlayerView_BottomView )
		InRingFightingInfo = false
		IsComeFromBattle = false
	else
		MainView_RuleView:setHide(true)
		MainView_RingFightPlayerView:setHide(true)
		AnimationOnShow( MainView_RingFightView, MainView_RingFightView_TopView, MainView_RingFightView_BottomView )
	end
	CurrentServerTime = DataCenterGetServerTime()
	CreatRingFightTimer()
end

function onHide()
	RemoveRingFightTimer()
end

function onLoad()
	GeneralInitialization()
	thisGroup:setHide(true)
	GetRingFightUserData()
	AddRingFightTask()
	InitRingFightingRuleInfo()
	InitXML()
end

function InitXML()
	MainView_RuleView_RuleTitleTf:setText(GetMultiLang("ml_FactionCopyWindow&&ruleTitle"))
	MainView_RingFightPlayerView_TopView_RewardTitleTf:setText(GetMultiLang("ml_RingFightingWindow&&rewardTitle"))
	MainView_RingFightPlayerView_BottomView_FlushTitleTf:setText(GetMultiLang("ml_RingFightingWindow&&flushEnemy"))
	MainView_RingFightPlayerView_TopView_PointRankingTf:setText(GetMultiLang("ml_RingFightingWindow&&jifenbang"))
	MainView_PointRankingView_BottomView_TitleTf:setText(GetMultiLang("ml_RingFightingWindow&&leiTaiPaiMing"))
	MainView_RingFightView_BottomView_TipView_titleTf:setText(GetMultiLang("ml_RingFightingWindow&&noBattleAvailableToday")) 
	MainView_PointRankingView_BottomView_DetailPromot:rtClear()
	local h = MainView_PointRankingView_BottomView_DetailPromot:rtAppendText(GetMultiLang("ml_RingFightingWindow&&rankingInfo"),"Default-22",22,"ffffffff")
	-- MainView_PointRankingView_BottomView_DetailPromot:setSize(MainView_PointRankingView_BottomView_DetailPromot:getWidth(),h)
end

function CreatRingFightTimer()
	TimeScrollingTimer = RegistTimerEvent(1.0 , TimeScrollingTimerFun , nil)
	EnableTimer(TimeScrollingTimer)
end

function RemoveRingFightTimer()
	DisableTimer(TimeScrollingTimer)
end

function TimeScrollingTimerFun()
	XCLOG("time go go go!!!!")
	CurrentServerTime = CurrentServerTime + 1
	XCLOG("TimeScorllingLabelTable...."..json4lua_encode(TimeScorllingLabelTable))
	for k,v in pairs(TimeScorllingLabelTable) do
		if CurrentServerTime < v.endTime then
			XCLOG("时间未到")
			XCLOG("v.endTime.."..v.endTime)
			XCLOG("CurrentServerTime.."..CurrentServerTime)
			XCLOG("time.."..tostring(FormatStandardDurationByLeiTai(v.endTime - CurrentServerTime)))
			if v.leaveTimeLabel ~= nil then
				v.leaveTimeLabel:setText(FormatStandardDurationByLeiTai(v.endTime - CurrentServerTime))
			end
			
			XCLOG("timeEnd..")
		else
			XCLOG("begin..")
			table.remove(TimeScorllingLabelTable , k)
			table.remove(RingFightingTable , v.index)
			AddRingFightTask()
		end
	end
	if CurrentSelectRingTask ~= 0 and CurrentSelectRingTask ~= nil  then
		XCLOG("RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime ... " .. tostring(RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime))
		if (CurrentServerTime - RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime) >= LeiTaiRefreshCD then
			MainView_RingFightPlayerView_BottomView_FlushTitleTf:setText(GetMultiLang("ml_RingFightingWindow&&flushEnemy"))
			MainView_RingFightPlayerView_BottomView_CoverFlushButtonImage:setHide(true)
			MainView_RingFightPlayerView_BottomView_FlushButton:setHide(false)
		else
			local time = LeiTaiRefreshCD - (CurrentServerTime - RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime)
			XCLOG("shua xin button time ..... " .. time)
			if time > LeiTaiRefreshCD then
				time = LeiTaiRefreshCD
			end
			MainView_RingFightPlayerView_BottomView_FlushTitleTf:setText(FormatStandardDurationByLeiTai2( time ))
			MainView_RingFightPlayerView_BottomView_CoverFlushButtonImage:setHide(false)
			MainView_RingFightPlayerView_BottomView_FlushButton:setHide(true)
		end
	end
end

RingFightingTable = {}
function GetRingFightUserData()
	local ringData = GetDataFromDataCenterByKey("UserArchive&&user_leitai")
	LeiTaiRefreshCD = GetGlobalSettingsValueByKey( "leitaiRefreshCD" )
	local currentTime = DataCenterGetServerTime()
	for k,v in pairs(ringData) do
		if currentTime > v.showTime then
			local leiTaiActivityName = GetMultiLang("ml_RingFightingWindow&&"..v.name)
			v.name = leiTaiActivityName
			XCLOG("leiTaiActivityName..."..leiTaiActivityName)
			table.insert(RingFightingTable,v)
		end
	end
	table.sort(RingFightingTable,sortFunByRankId)
end

function sortFunByRankId( a , b )
	return a.rankId > b.rankId
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_SEND_LEITAI_DATA_TOVIEW, EVENT_SEND_LEITAI_DATA_TOVIEW)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

IsComeFromBattle = false
function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then

   	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_SEND_LEITAI_DATA_TOVIEW then
    	IsComeFromBattle = true
    	local leiTaiJson = is:readUTF8()
    	XCLOG("leiTaiJson..."..leiTaiJson)
    	local leiTaiTab = json4lua_decode(leiTaiJson)
    	if leiTaiTab.currPoint ~= nil then
    		RingFightingTable[tonumber(CurrentSelectRingTask)].currPoint = leiTaiTab.currPoint
    	end
    	if leiTaiTab.winCount ~= nil then
			RingFightingTable[tonumber(CurrentSelectRingTask)].winCount  = leiTaiTab.winCount
    	end
    	if leiTaiTab.leitaiRefreshTime ~= nil then
    		RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime = leiTaiTab.leitaiRefreshTime
    	end
    end
end  


-- *************************************************
-- onEvent Functions
-- *************************************************

function AnimationOnShow( showView, showViewTopPart, showViewBottomPart, hideView )
	if hideView ~= nil then
		hideView:setHide(true)
	end

	showView:setHide(false)
	showViewTopPart:setX(showViewTopPart:getX()-sw)
	showViewBottomPart:setX(showViewBottomPart:getX()+sw)
	showViewTopPart:setPositionTrans(showViewTopPart:getX(), showViewTopPart:getY(),showViewTopPart:getX()+sw, showViewTopPart:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0.4, "", "", "", 1.0)
    showViewBottomPart:setPositionTrans(showViewBottomPart:getX(), showViewBottomPart:getY(), showViewBottomPart:getX()-sw, showViewBottomPart:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0.4, "", "", "OnHideTweenComplete", 1.0)
end

TimeScorllingLabelTable = {}
ShowLeiTaiTip = true
--创建擂台任务
function AddRingFightTask()
	TimeScorllingLabelTable = {}
	--取数据
	local parentView = MainView_RingFightView_BottomView_ItemList
	parentView:deleteAllSubView()
	parentView:scrollToTop()
	local posY = 0
	for k,v in pairs(RingFightingTable) do
		AddRingFightTaskCell( parentView,posY,k,v)
		posY = posY + 215
		ShowLeiTaiTip = false
	end
	if ShowLeiTaiTip == true then
		MainView_RingFightView_BottomView_TipView:setHide(false)
	else
		MainView_RingFightView_BottomView_TipView:setHide(true)
	end
	parentView:setSize(parentView:getWidth(),parentView:getHeight())
end


--擂台任务cell
function AddRingFightTaskCell( parentView, posY,index,ringData)
	XCLOG("ringData..."..json4lua_encode(ringData))
	local currentServerTime = DataCenterGetServerTime()
	XCLOG("CurrentServerTime..."..currentServerTime)
	local scorllingTab = {}
	scorllingTab.index = index
	scorllingTab.id = ringData.id
	if ringData.startTime <= currentServerTime then
		if currentServerTime <= ringData.endTime then
			scorllingTab.endTime = ringData.endTime
			local baseView = AddView(parentView, "baseView", 0, posY, 536, 225, true, false)
			AddImageView(baseView, "bg", 0, 0, 536, 225, false, false, false, "png/ui/windows/RingFightWindow/leiTaiTaskBg.png")
			AddLabelView(baseView, "taskName", 20, 15, 20, 15, AlignLeft, "Default-24", 24, FONT_COLOR_YELLOW, false, ringData.name)
			AddLabelView(baseView, "rewardTitle", 30, 60, 20, 15, AlignLeft, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&saijidajiang"))
			AddLabelView(baseView, "leaveTimeTitle", 370, 165, 20, 15, AlignRight, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&juLeiTaiJieSu"))
			scorllingTab.leaveTimeLabel = AddLabelView(baseView, "leaveTime", 397, 165, 20, 15, AlignLeft, "Default-22", 22, FONT_COLOR_YELLOW, false, "")
			AddImageView(baseView, "iconBg", 30, 110, 80, 80, false, false, false, "png/ui/frames/hero_frame_empty.png")
			local rewardsImageUrl = GetItemImageByID( ringData.mainRewardId )
			XCLOG("rewardsImageUrl .... " .. rewardsImageUrl)
			AddImageView(baseView, "icon", 34, 114, 72, 72, false, false, false, rewardsImageUrl)
			AddButtonView(baseView, ringData.mainRewardId , 34, 114, 80, 80, "OnShowMainRewardTipClick", "Default-24", 24, "ffffffff", false, "", "", "",1)
			local btn = AddButtonView(baseView, index , 370, 75, 110, 51, "OnJoinTaskFunctionClick", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&joinTask"), "png/ui/generalButtons/blue_type_1.png", "png/ui/generalButtons/blue_type_1_on.png")
			btn:setDefaultClick(false)
			XCLOG("正常开始。。"..json4lua_encode(scorllingTab))
			table.insert(TimeScorllingLabelTable,scorllingTab)
		else
			local baseView = AddView(parentView, "baseView", 0, posY, 536, 225, true, false)
			AddImageView(baseView, "bg", 0, 0, 536, 225, false, false, false, "png/ui/windows/RingFightWindow/leiTaiTaskBg.png")
			AddLabelView(baseView, "taskName", 20, 15, 20, 15, AlignLeft, "Default-24", 24, FONT_COLOR_YELLOW, false, ringData.name)
			AddLabelView(baseView, "rewardTitle", 30, 60, 20, 15, AlignLeft, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&saijidajiang"))
			AddLabelView(baseView, "leaveTimeTitle", 430, 165, 20, 15, AlignRight, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&yijieshu"))
			AddImageView(baseView, "iconBg", 30, 110, 80, 80, false, false, false, "png/ui/frames/hero_frame_empty.png")
			local rewardsImageUrl = GetItemImageByID( ringData.mainRewardId )

			XCLOG("rewardsImageUrl .... " .. rewardsImageUrl)

			AddImageView(baseView, "icon", 34, 114, 72, 72, false, false, false, rewardsImageUrl)
			AddButtonView(baseView, ringData.mainRewardId , 34, 114, 80, 80, "OnShowMainRewardTipClick", "Default-24", 24, "ffffffff", false, "", "", "",1)
			local btn = AddButtonView(baseView, ringData.id , 370, 75, 110, 51, "OnPointRankingButtonPressed", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&jifenbang"), "png/ui/generalButtons/blue_type_1.png", "png/ui/generalButtons/blue_type_1_on.png")
			btn:setDefaultClick(false)
		end
			
	else
		if ringData.showTime <= currentServerTime then
			scorllingTab.endTime = ringData.startTime
			local baseView = AddView(parentView, "baseView", 0, posY, 536, 219, true, false)
			AddImageView(baseView, "bg", 0, 0, 536, 197, false, false, false, "png/ui/windows/RingFightWindow/leiTaiTaskBg.png")
			AddLabelView(baseView, "taskName", 20, 10, 20, 15, AlignLeft, "Default-20", 20, FONT_COLOR_YELLOW, false, ringData.name)
			AddLabelView(baseView, "rewardTitle", 30, 60, 20, 15, AlignLeft, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&saijidajiang"))
			AddLabelView(baseView, "leaveTimeTitle", 380, 145, 20, 15, AlignRight, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&juLeiTaiKaiQi"))
			scorllingTab.leaveTimeLabel = AddLabelView(baseView, "leaveTime", 407, 145, 20, 15, AlignLeft, "Default-22", 22, FONT_COLOR_YELLOW, false, "")
			AddImageView(baseView, "iconBg", 30, 100, 80, 80, false, false, false, "png/ui/frames/hero_frame_empty.png")
			XCLOG("--------------07-----------------" .. tostring(ringData.mainRewardId))
			local rewardsImageUrl = GetItemImageByID( ringData.mainRewardId )
			XCLOG("rewardsImageUrl ... " .. rewardsImageUrl)
			AddImageView(baseView, "icon", 34, 104, 72, 72, false, false, false, rewardsImageUrl)
			AddButtonView(baseView, ringData.mainRewardId , 34, 84, 80, 80, "OnShowMainRewardTipClick", "Default-24", 24, "ffffffff", false, "", "", "",1)
			local btn = AddButtonView(baseView, index , 370, 60, 110, 51, "OnJoinTaskFunctionClick", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&joinTask"), "png/ui/generalButtons/blue_type_1_on.png", "png/ui/generalButtons/blue_type_1_on.png")
			btn:setTouchEnable(0)
			XCLOG("预览。。"..json4lua_encode(scorllingTab))
			table.insert(TimeScorllingLabelTable,scorllingTab)
		end
	end
end

function OnShowMainRewardTipClick( self )
	local itemId = self:getTag()
	local itemBaseJson      = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local currentItemInfo   = json4lua_decode(itemBaseJson)
    local iconURL           = GetItemImageByID( itemId )
	ShowToolTip( MainView, self, iconURL, currentItemInfo.name, currentItemInfo.desc1, nil, nil, nil , itemId )
end

function OnPointRankingButtonPressed( self )
	local index = self:getTag()
	XCLOG("OnPointRankingButtonPressed ...... " .. index)

	local DataTable = {}
	DataTable[1] = "Operate.getChallengeRank"
	DataTable[2] = {index}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetChallengeRankEnd", 1)

	MainView_PointRankingView:setHide(false)
end

function OnGetChallengeRankEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
    	XCLOG("OnGetChallengeRankEnd str" .. str)
    	local pointRankingListtTable = json4lua_decode(str)
    	local pointRankingListtArray = TableToArray(pointRankingListtTable.info)
    	table.sort( pointRankingListtArray , SortFunctionByRankId )
    	CreatePointRankingList( pointRankingListtArray )
	else
        ShowErrorCodeMessage(ec)
    end
end

function TableToArray( table )
	local array = {}
	if table ~= nil then
		XCLOG("TableToArray table " .. json4lua_encode(table))
		for k,v in pairs(table) do
			array[tonumber(k)] = v
		end
	end
	return array
end

function SortFunctionByRankId( a , b )
	return a.challengeRank < b.challengeRank
end

function CreatePointRankingList( pointRankingTable )
	local baseView = MainView_PointRankingView_BottomView_ItemList
	baseView:deleteAllSubView()
	local posX = 0
	local posY = 0
	for k,v in pairs( pointRankingTable ) do
		AddOnePointRankingCell( baseView ,  posX , posY , v)
		posY = posY + 100
	end
	baseView:setSize(baseView:getWidth(),baseView:getHeight())
end

--获得用户UID
function GetUserUID()
	local uidJson = DataCenterGetCustomData("user_num_uid")
	XCLOG("uidJson ... " .. uidJson)
	if uidJson ~= nil then
		UserUID = json4lua_decode(uidJson)
	end
	return UserUID
end

function AddOnePointRankingCell( baseview ,  X , Y , pointRankingTable)
	local baseview = AddView(baseview, "baseview", X, Y, 592, 98, false, false)
	local myUid = GetUserUID()
	local bgSrc = nil
	XCLOG("myUid ..... " .. myUid)
	XCLOG("pointRankingTable.uid ..... " .. pointRankingTable.uid)
	if tostring(myUid) == tostring(pointRankingTable.uid) then
		XCLOG("xiangdeng")
		bgSrc = "png/ui/windows/RingFightWindow/myRanking.png"
	else
		bgSrc = "png/ui/windows/RingFightWindow/ranking.png"
	end
	XCLOG("bgSrc .... " .. bgSrc)
	AddImageView(baseview, "bg", 0, 0, 592, 98, false, false, false, bgSrc)
	AddLabelView(baseview, "rank", 20, 15, 75, 30, AlignLeft, "Default-24", 24, "ffffffff", false, GetMultiLang2("ml_PVEBattleRankWindow&&rank_title",1,pointRankingTable.challengeRank))
	AddLabelView(baseview, "name", 118, 15, 75, 30, AlignLeft, "Default-24", 24, "ffffffff", false, pointRankingTable.customName)
	AddLabelView(baseview, "point", 20, 55, 75, 30, AlignLeft, "Default-24", 24, "ffffffff", false, GetMultiLang2("ml_RingFightingWindow&&jifenshi",1,pointRankingTable.currPoint))

	AddLabelView(baseview, "point", 282, 35, 75, 30, AlignRight, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_RingFightingWindow&&jiangli"))

	local rewardPosX = 500
	for k,v in pairs(pointRankingTable.rewards) do
		local iconImage = GetItemImageByID(k)
		AddImageView(baseview, "rewardbg", rewardPosX-2, 8, 84, 84, false, false, false, "png/ui/frames/blue_bg.png")
		AddImageView(baseview, "reward", rewardPosX, 10, 80, 80, false, false, false, iconImage)
		AddButtonView(baseview, k, rewardPosX, 10, 80, 80, "OnRewardTipClickFunction", nil, nil, nil, false, nil, nil, nil, 1)
		AddLabelView(baseview, "point", rewardPosX,10 , 80, 30, AlignRight, "Default-22", 22, "ffffffff", false, v)
		rewardPosX = rewardPosX - 78
	end
end

function OnRewardTipClickFunction( self )
	local itemId = self:getTag()
	local itemBaseJson      = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local currentItemInfo   = json4lua_decode(itemBaseJson)
    local iconURL           = GetItemImageByID(itemId)
    ShowToolTip(MainView, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,itemId)
end

function OnClosePointRankingButtonPressed( self )
	MainView_PointRankingView:setHide(true)
end

--创建守擂者List
function AddRingerToKeep(index, keepers)
	--取数据
	local currentKeepRingTab = RingFightingTable[tonumber(index)]
	MainView_RingFightPlayerView_TopView_ActivityTitleTf:setText(currentKeepRingTab.name)
	MainView_RingFightPlayerView_TopView_PointTitleTf:setText(GetMultiLang2("ml_WeichiGameWindow&&my_points",1,currentKeepRingTab.currPoint))
	MainView_RingFightPlayerView_TopView_RewardButton:setTag(index)
	MainView_RingFightPlayerView_BottomView_FlushButton:setTag(index)

	local keepersArray = objectToArray(keepers)
	table.sort( keepersArray, sortArrayByBattle ) 
	XCLOG("keepersArray.."..json4lua_encode(keepersArray))
	local winLeiTaiPoint = 0
	local parentView = MainView_RingFightPlayerView_BottomView_ItemList
	parentView:deleteAllSubView()
	parentView:scrollToTop()
	local posY = 0
	for k,v in pairs(keepersArray) do
		XCLOG("keeper str.."..json4lua_encode(v))
		AddRingerToKeepCell( parentView, posY, v)
		posY = posY + 155
		winLeiTaiPoint = winLeiTaiPoint + v.leitaiPoint
	end

	local k1 = GetGlobalSettingsValueByKey("leitaiPointModk3")
	parentView:setSize(parentView:getWidth(),parentView:getHeight())
	MainView_RingFightPlayerView_BottomView_WinTitleTf:setText(GetMultiLang2("ml_RingFightingWindow&&fightforpoint",1,math.floor(winLeiTaiPoint*k1)))

	local count = GetGlobalSettingsValueByKey("refreshYXTCount")
	MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtClear()
	MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendText(GetMultiLang("ml_RingFightingWindow&&fighttoexpend").." " , "Default-24" , 24 , "ffffffff", "")

	YingXiongTieItemImageSrc = GetItemImageByID(YingXiongTieItemID)
	thisGroup:RetainDynamicImage(YingXiongTieItemImageSrc)
	XCLOG("YingXiongTieItemImageSrc .... " .. YingXiongTieItemImageSrc)
	MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendImage(YingXiongTieItemImageSrc,50,50)
	local h = MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendText("*"..count, "Default-24" , 24 ,  "ffffffff", "")
	MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:setSize(MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:getWidth(),h)
	MainView_RingFightPlayerView_BottomView_YingXiongTieCountTf:setText("*"..GetYingXiongTieCount())
end

function OnAddYingXiongTieButtonPressed( self )
	ShowWindowByName("ShopWindow" , true)
end

function objectToArray( aObject )
	local array = {}
	for k,v in pairs(aObject) do
		table.insert(array,v)
	end
	XCLOG("array.."..json4lua_encode(array))
	return array
end

function sortArrayByBattle(a, b)
	if a.battlePoint == nil then
		a.battlePoint = 0
	end
	if b.battlePoint == nil then
		b.battlePoint = 0
	end
	return a.battlePoint > b.battlePoint
end

--守擂人cell
function AddRingerToKeepCell( parentView, posY, ringKeeper)
	local baseView = AddView(parentView, "baseView", 46, posY, 547, 142, true, false)

	local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

	local cellBg = ""
	if ringKeeper.clear == 0 then
		cellBg = "png/ui/windows/RingFightWindow/cellLightBg.png"
	else
		cellBg = "png/ui/windows/RingFightWindow/cellGrayBg.png"
	end
	--cellBg = "png/ui/windows/RingFightWindow/cellBg.png"
	AddImageView(baseView, "bg", 0, 0, 547, 142, false, false, false, cellBg)
	AddLabelView(baseView, "taskTitle", 12, 8, 20, 15, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang2("ml_MythicalAnimalsWindow&&level")..ringKeeper.level)

	if ringKeeper.alliance_icon ~= nil and ringKeeper.alliance_icon ~= "" then
		AddImageView(baseView, "arenaIcon", 345, 5,  28,  28, false, false, false, "png/ui/alliance/allianceIcon/icon_"..ringKeeper.alliance_icon..".png", true)
	end
	if ringKeeper.alliance_name == nil or ringKeeper.alliance_name == "" then
		AddLabelView(baseView, "titleLabel", 390, 5, 170, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_FriendListWindow&&NoneAlliance"))
	else
		AddLabelView(baseView, "titleLabel", 390, 5, 170, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, ringKeeper.alliance_name)
	end 
	
	local vipLevel = DataCenterVipExp2Level(ringKeeper.vipPoint)
 	AddImageView(baseView, "vipIcon", 105, 5,  35,  28, false, false, false, "png/arena/v"..vipLevel..".png", true)
 	AddLabelView(baseView, "nameLabel", 147, 5, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, ringKeeper.customName)

 	local talent = GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&talent")
 	local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(talent)

    local herobg = AddImageView(baseView, "bg", 1, 34, 100, 100, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    local iconW = 105
    local iconH = 105
    local resID = GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&resID2")
    if (resID ~= nil and esID ~= "") then
        if key == 111 then
            local resID = GetDataFromDataCenterByKey("pet_skin&&"..cardData.data.skinId.."&&resID2")
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        else
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        end
        local heroicon = AddImageView(baseView, "icon", 4, 36, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
    end


 	local heroframe = AddImageView(baseView, "frame", 0, 32, iconW, iconH, false, false, false, heroFrameUrl, true)

 	local elementId = GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&elementAttr")


    local elementIcon = AddImageView(baseView, "icon",3, 35,  19, 19, false, false, false, "png/ui/icons/element_"..CARD_ELEMENT_DICT[elementId]..".png", true)
	-- local kungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(baseView, "kungfu", 23, 34, 21, 21)
	-- SetHeroPracticeInternalBadgeImages(kungfuInteralIcon, 1)


    local herobottomview = AddView(baseView, "bottomview", 10, iconH+20, 84, 19, false, false)


 	local starCount = GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&starLevel")
 	local maxStarCount = GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&maxStarLevel")
 	local posX = 0
 	if starCount > 6 then
        if maxStarCount > 5 then
            maxStarCount = 5
        end
        for i=1, maxStarCount do
            if i <= starCount then
                starUrl         = "png/ui/icons/small_star_1.png"
            else
                starUrl         = "png/ui/icons/big_star_off.png"
            end
            AddImageView( HeroBottomView, i, posX, 0, 18, 19, false, false, false, starUrl,true)
            posX                = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                AddImageView(HeroBottomView, "herostar", posX, -4, 22, 26, false, false, false,"png/ui/icons/big_star_on.png" )
                posX = posX + 18
            else
                AddImageView(HeroBottomView, "herostar", posX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
                posX = posX + 18
            end
        end
    end
    if GetDataFromDataCenterByKey("card_base&&"..ringKeeper.currLeader.."&&starLevel") > 5 then
        posX = 18 * 5
    end
    XCLOG("posX.."..posX)
    herobottomview:setSize(posX,19)
    herobottomview:setX( (iconW - posX)/2 )

    AddLabelView(baseView, "pointLabel", 147, 50, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang2("ml_RingFightingWindow&&addPoint",1,ringKeeper.leitaiPoint))
	AddLabelView(baseView, "fightLabel", 147, 90, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_RingFightingWindow&&ZhanLi")..ringKeeper.battlePoint)



 	local detailBtn = AddButtonView( baseView, ringKeeper.uid, 0, 0, 547, 142, "OnDetailInfoClick")
    detailBtn:setDefaultClick(false)

    local fightBtn = AddButtonView(baseView, ringKeeper.uid, 370, 40, 94, 96, "OnFightingButtonClick", "Default-24", 24, "ffffffff", false, "", "png/ui/windows/RingFightWindow/btn_tiaozhan.png", "png/ui/windows/RingFightWindow/btn_tiaozhan.png")
	fightBtn:setDefaultClick(false)

	local taskId = RingFightingTable[tonumber(CurrentSelectRingTask)].id
	XCLOG("taskId ..... " .. taskId)
	local changeCount = GetDataFromDataCenterByKey("UserArchive&&user_challenge&&count&&"..tostring(taskId))
	-- local changeCount = RingFightingTable[tonumber(CurrentSelectRingTask)].winCount
	XCLOG("changeCount ..... " .. changeCount)
	if changeCount == nil then
		changeCount = 0
	end
	local yXTUseOneCount = GetGlobalSettingsValueByKey("leitaiCostIncrement")
	XCLOG("yXTUseOneCount ..... " .. yXTUseOneCount)
	local costBaseCount = GetGlobalSettingsValueByKey("refreshYXTCount")
	XCLOG("costBaseCount ..... " .. costBaseCount)
	local costCount = costBaseCount
	if changeCount < yXTUseOneCount then
		costCount = costBaseCount
	else
		costCount = costBaseCount + (changeCount - yXTUseOneCount) + 1
	end
	XCLOG("costCount ..... " .. costCount)
	local icon = AddImageView(baseView, "YXTicon", 465, 100, 32, 32, false, false, false, "png/item/material/yingxiongtie.png", true)
	local cost = AddLabelView(baseView, "costYXT", 505, 110, 40, 22, AlignLeft, "Default-24", 24, levelFontColor, false, "*" .. costCount)
	if ringKeeper.clear == 0 then
		detailBtn:setHide(false)
		fightBtn:setHide(false)
		icon:setHide(false)
		cost:setHide(false)
	else
		detailBtn:setHide(true)
		fightBtn:setHide(true)
		icon:setHide(true)
		cost:setHide(true)
	end
end

YingXiongTieItemID  = 2021
CurrentSelectEnemyUID = nil
function OnFightingButtonClick( self )
	local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
	CurrentSelectEnemyUID = self:getTag()

	if userItem == nil then
		userItem = {}
	end

	local count = 0
	for k,v in pairs(userItem) do
		if v.itemId == YingXiongTieItemID then
			count = count + v.count
		end
	end

	local taskId = RingFightingTable[tonumber(CurrentSelectRingTask)].id
	XCLOG("taskId ..... " .. taskId)
	local changeCount = GetDataFromDataCenterByKey("UserArchive&&user_challenge&&count&&"..tostring(taskId))
	-- local changeCount = RingFightingTable[tonumber(CurrentSelectRingTask)].winCount
	if changeCount == nil then
		changeCount = 0
	end
	local yXTUseOneCount = GetGlobalSettingsValueByKey("leitaiCostIncrement")
	local costBaseCount = GetGlobalSettingsValueByKey("refreshYXTCount")
	local costCount = costBaseCount
	if changeCount < yXTUseOneCount then
		costCount = costBaseCount
	else
		costCount = costBaseCount + (changeCount - yXTUseOneCount) + 1
	end

	if count < costCount then 
		ShowMessage(MainView, "ddd", nil, GetMultiLang2("ml_RingFightingWindow&&noYingXiongTie",2,costCount,count), "", "", nil, nil, false)
	else
		ShowMessage(MainView, "ddd", nil, GetMultiLang2("ml_RingFightingWindow&&costYingXiongTie",2,costCount,count), "", "", OnClickedFightFunction, nil, true)
	end
end

function GetYingXiongTieCount()
	local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
	local count = 0
	for k,v in pairs(userItem) do
		if v.itemId == YingXiongTieItemID then
			count = v.count + count
		end
	end
	return count
end

function OnClickedFightFunction( )
	XCLOG("开始战斗")
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( RingFightingTable[tonumber(CurrentSelectRingTask)].id )
    bos:writeUTF8( CurrentSelectEnemyUID )
    
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ARENA_START_LEITAI_PVP, bis, "Arena", true )
end

--添加奖励
function AddRewardsList( tag )
	local parentView = MainView_RewardView_BottomView_ItemList
	parentView:deleteAllSubView()
	parentView:scrollToTop()
	local currentKeepRingTab = RingFightingTable[tonumber(tag)]
	MainView_RewardView_BottomView_UserPointTf:setText(GetMultiLang2("ml_WeichiGameWindow&&my_points",1,currentKeepRingTab.currPoint))
	local posY = 0
	for k,v in pairs(currentKeepRingTab.rewards) do
		AddRewardCell( parentView, posY ,k ,v , currentKeepRingTab.currPoint)
		posY = posY + 125
	end
	parentView:setSize(parentView:getWidth(),parentView:getHeight())
end

function AddRewardCell( parentView, posY ,index ,rewardsData , myPoint)
	XCLOG("rewardsData.."..json4lua_encode(rewardsData))
	XCLOG("index.."..index)
	local baseView = AddView(parentView, "baseView", 0, posY, 536, 110, true, false)
	AddImageView(baseView, "iconBg", 40, 10, 80, 80, false, false, false, "png/ui/frames/hero_frame_empty.png")
	local rewardUrl = GetItemImageByID(rewardsData.itemId)
	AddImageView(baseView, "icon", 44, 14, 72, 72, false, false, false, rewardUrl)
	AddLabelView(baseView, "rewardCount", 90, 60, 20, 20, AlignCenter, "Default-20", 20, "ffffffff", false, rewardsData.count)

	AddButtonView(baseView,rewardsData.itemId , 40, 10, 80, 80, "OnShowMainRewardTipClick", "Default-24", 24, "ffffffff", false, "", "", "",1)
	AddLabelView(baseView, "needPointTf", 140, 20, 20, 15, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang2("ml_RingFightingWindow&&needPoint",1,rewardsData.requirePoint))

	local btn = AddButtonView(baseView, index-1, 380, 25, 110, 51, "OnGetRewardFunctionClick", "Default-24", 24, "ffffffff", false, "", "png/ui/generalButtons/blue_type_1.png", "png/ui/generalButtons/blue_type_1_on.png")
	btn:setDefaultClick(false)
	local coverImg = AddImageView(baseView, "btnCover", 380, 25, 110, 51, false, false, false, "png/ui/generalButtons/blue_type_1_on.png")
	local coverlab = AddLabelView(baseView, "btnTf", 380, 25, 110, 51, AlignCenter, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_DailyTaskWindow&&hasGes"))
	coverlab:setTouchEnable(0)
	if tonumber(rewardsData.requirePoint) > myPoint then
		coverImg:setHide(false)
		coverlab:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
		btn:setHide(true)
	else
		if rewardsData.drawed == 0 then
			coverImg:setHide(true)
			coverlab:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
			btn:setHide(false)
		else
			coverImg:setHide(false)
			coverlab:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))
			btn:setHide(true)
		end
	end
end

CurrentSelectRewardID = 0
function OnGetRewardFunctionClick( self )
	local rewardId = self:getTag()
	CurrentSelectRewardID = rewardId
	XCLOG("rewardId.."..rewardId)
	local DataTable = {}
	DataTable[1] = "Operate.drawLeitaiReward"
	DataTable[2] = {RingFightingTable[tonumber(CurrentSelectRingTask)].id,rewardId}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnDrawLeitaiRewardEnd", 1)
end

function OnDrawLeitaiRewardEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	XCLOG("RingFightingTable.."..json4lua_encode(RingFightingTable[tonumber(CurrentSelectRingTask)].rewards[tonumber(CurrentSelectRewardID)+1]))

    	RingFightingTable[tonumber(CurrentSelectRingTask)].rewards[tonumber(CurrentSelectRewardID)+1].drawed = 1
    	ShowMessage(MainView, "tip", nil, GetMultiLang("ml_GeneralLang&&get_reward_scuess"), nil, nil, nil, nil, false)
    	AddRewardsList( CurrentSelectRingTask )
	else
        ShowErrorCodeMessage(ec)
    end
end


function InitRingFightingRuleInfo()
	MainView_RuleView_RuleTitleTf:setText(GetMultiLang("ml_FactionCopyWindow&&ruleTitle"))
	local count = GetGlobalSettingsValueByKey("leitaiCostIncrement")
	local ruleInfo1 = GetMultiLang("ml_RingFightingWindow&&ruleNewInfo1")
	local ruleInfo2 = "\n\n"..GetMultiLang("ml_RingFightingWindow&&ruleNewInfo2").."\n"..GetMultiLang("ml_RingFightingWindow&&ruleNewInfo3").."\n"..
		GetMultiLang("ml_RingFightingWindow&&ruleNewInfo4").."\n"..GetMultiLang("ml_RingFightingWindow&&ruleNewInfo5").."\n"..GetMultiLang2("ml_RingFightingWindow&&ruleNewInfo6",1,count).."\n"

	local ruleRichText = MainView_RuleView_DetailPromot
	ruleRichText:rtClear()
	local rtHeight1 = ruleRichText:rtAppendText(ruleInfo1, "Default-22", 22, FONT_COLOR_YELLOW)
	local rtHeight2 = ruleRichText:rtAppendText(ruleInfo2, "Default-22", 22, "ffffffff")
	-- ruleRichText:setSize(ruleRichText:getWidth(),480)
end

CurrentSelectRingTask  = nil
function OnJoinTaskFunctionClick( self )
	local btnTag = self:getTag()
	XCLOG("OnJoinTaskFunctionClick.."..btnTag)
	CurrentSelectRingTask = btnTag
	GetKeepRingData()
	AnimationOnShow(MainView_RingFightPlayerView,MainView_RingFightPlayerView_TopView,MainView_RingFightPlayerView_BottomView,MainView_RingFightView)
	MainView_RingFightPlayerView_TopView_PointRankingButton:setTag(RingFightingTable[tonumber(CurrentSelectRingTask)].id)
end

function OnGoBackButtonPressed( self )
	XCLOG("OnGoBackButtonPressed")
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

TouchFlag = false
function OnDetailInfoClick( self )
	local uid = self:getTag()
	XCLOG("OnDetailInfoClick"..uid)
	if TouchFlag == true then
		return
	end
	TouchFlag = true
	local DataTable = {}
	DataTable[1] = "Operate.getTargetUserDetail2"
	DataTable[2] = {RingFightingTable[tonumber(CurrentSelectRingTask)].id,uid}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetDetailInfoEnd", 1)
end

SelectEnemyLeiTaiDetailStr = nil
function OnGetDetailInfoEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnGetDetailInfoEnd..."..str)

    if ec == 0 then
    	TouchFlag = false
    	SelectEnemyLeiTaiDetailStr = str
    	local bos = ByteArrayOutputStream()
    	bos:writeInt(RingFightingTable[tonumber(CurrentSelectRingTask)].winCount)
	    bos:writeUTF8( str )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_SEND_RING_KEEPER_MESSAGE, bis, "RingFightingInfoWindow")

    	ShowWindowByName("RingFightingInfoWindow",true)
		InRingFightingInfo = true
	else
        ShowErrorCodeMessage(ec)
    end
end

function OnGoRuleButtonPressed( self )
	XCLOG("OnGoRuleButtonPressed")
	MainView_RuleView:setHide(false)
end

function OnCloseRuleButtonPressed( self )
	MainView_RuleView:setHide(true)
end

function OnGoRingFightViewPressed()
	CurrentSelectRingTask = nil
	AnimationOnShow(MainView_RingFightView,MainView_RingFightView_TopView,MainView_RingFightView_BottomView,MainView_RingFightPlayerView)
end

function OnGoRewardButtonPressed(self)
	local tag = self:getTag()
	AddRewardsList( CurrentSelectRingTask )
	AnimationOnShow(MainView_RewardView,MainView_RewardView_TopView,MainView_RewardView_BottomView,MainView_RingFightPlayerView)
end

function OnRingFightPlayerViewPressed( self )
	AnimationOnShow(MainView_RingFightPlayerView,MainView_RingFightPlayerView_TopView,MainView_RingFightPlayerView_BottomView,MainView_RewardView)
end


GetKeepRingTable = {}
function GetKeepRingData()
	local DataTable = {}
	DataTable[1] = "Operate.getTargets2"
	DataTable[2] = {RingFightingTable[tonumber(CurrentSelectRingTask)].id,0}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetKeepRingDataEnd", 1)
end

function RefreshKeepRingData()
	local yingXiongTieCount = GetYingXiongTieCount()
	if yingXiongTieCount <= 0 then
		ShowMessage(MainView, "Tag", nil, GetMultiLang("ml_RingFightingWindow&&noYingXiongTieFlush"), nil, nil, nil, nil, false)
		return
	end

	RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime = RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime + 1
	MainView_RingFightPlayerView_BottomView_CoverFlushButtonImage:setHide(false)
	MainView_RingFightPlayerView_BottomView_FlushButton:setHide(true)
	
	local DataTable = {}
	DataTable[1] = "Operate.getTargets2"
	DataTable[2] = {RingFightingTable[tonumber(CurrentSelectRingTask)].id,1}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRefreshKeepRingDataEnd", 1)
end

function OnGetKeepRingDataEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    
    if ec == 0 then
    	local keepRingData = json4lua_decode(str)
    	AddRingerToKeep(CurrentSelectRingTask , keepRingData.targets)
	else
        ShowErrorCodeMessage(ec)
    end
end

function OnRefreshKeepRingDataEnd( event , is )
	MainView_RingFightPlayerView_BottomView_FlushButton:setTouchEnable(1)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    
    if ec == 0 then
    	local keepRingData = json4lua_decode(str)
    	RingFightingTable[tonumber(CurrentSelectRingTask)].leitaiRefreshTime = keepRingData.leitaiRefreshTime
    	AddRingerToKeep(CurrentSelectRingTask , keepRingData.targets)
	else
        ShowErrorCodeMessage(ec)
    end
end


function FormatStandardDurationByLeiTai( time )
    local singleTime        = nil
    local singleTimeText    = nil
    local timeText          = ""
    local cot               = nil
    local timeUnit          = ""
    local timeTable         = {}
    for i=1,4 do
        singleTime = math.floor(time / DutarionDayMode[i])
        timeTable[i] = singleTime
        time = time - (singleTime * DutarionDayMode[i])
    end
   
    -- XCLOG("timeTable.."..json4lua_encode(timeTable))

    if timeTable[4] > 0 then
    	timeText = timeTable[4] .. GetMultiLang("ml_GeneralLang&&sec_unit")
    end

    if timeTable[3] > 0 then
    	timeText = timeTable[3] .. GetMultiLang("ml_GeneralLang&&min_unit") .. timeTable[4] .. GetMultiLang("ml_GeneralLang&&sec_unit")
    end

    if timeTable[2] > 0 then
    	timeText = timeTable[2] .. GetMultiLang("ml_GeneralLang&&hour_unit") .. timeTable[3] .. GetMultiLang("ml_GeneralLang&&min_unit")
    end

    if timeTable[1] > 0 then
    	timeText = timeTable[1] .. GetMultiLang("ml_GeneralLang&&day_unit") .. timeTable[2] .. GetMultiLang("ml_GeneralLang&&hour_unit")
    end

    return timeText
end


function FormatStandardDurationByLeiTai2( time )
    local singleTime        = nil
    local singleTimeText    = nil
    local timeText          = ""
    local cot               = nil
    local timeUnit          = ""
    local timeTable         = {}
    for i=1,4 do
        singleTime = math.floor(time / DutarionDayMode[i])
        timeTable[i] = singleTime
        time = time - (singleTime * DutarionDayMode[i])
    end
   
    -- XCLOG("timeTable.."..json4lua_encode(timeTable))

    if timeTable[4] > 0 then
    	timeText = timeTable[4] 
    end

    if timeTable[3] > 0 then
    	timeText = timeTable[3] .. ":" .. timeTable[4]
    end

    if timeTable[2] > 0 then
    	timeText = timeTable[2] .. ":" .. timeTable[3]
    end

    if timeTable[1] > 0 then
    	timeText = timeTable[1] .. ":" .. timeTable[2]
    end

    return timeText
end




