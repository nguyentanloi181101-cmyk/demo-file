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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
local PROGRESS_WIDTH = 380
local ONE_DAY_SECOND = 86400   	-- 一天的秒数

MonthCardData      	 = {}
MonthCardDataCount 	 = 0
MonthCardItemTable 	 = {}
SelectedId        	 = nil
MonthCardRewardData  = {}
IsRefreshMonthCardView = false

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
	InitMonthCardData()
	InitMonthCardDescription()
	if IsRefreshMonthCardView == false then
		ShowMonthCardItemView()
		SetPayProgress()
	end
end

function onShow()
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	XCLOG("IsRefreshMonthCardView: "..tostring(IsRefreshMonthCardView))
	if IsRefreshMonthCardView == true then
		GetMonthCardData()
		IsRefreshMonthCardView = false
	end
end

function onHide()
	
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    MonthCardView = MainWindow_MonthCardView
    Progress 	  = MainWindow_MonthCardView_Progress
    PayNum 	      = MainWindow_MonthCardView_PayNum
    MonthCardList = MainWindow_MonthCardView_MonthCardList

    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_REFRESH_NEW_MONTH_CARD, EVENT_REFRESH_NEW_MONTH_CARD)
end

function onEvent(msgid, is)
	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_REFRESH_NEW_MONTH_CARD then
    	IsRefreshMonthCardView = true
    end
end

function InitMonthCardData()
	local data = GetDataFromDataCenterByKey("activity_month_card")
	MonthCardData = {}
	MonthCardDataCount = 0
	for k, v in pairs(data) do
		MonthCardDataCount = MonthCardDataCount + 1
		MonthCardData[MonthCardDataCount] = {}
		MonthCardData[MonthCardDataCount].id 	 = v.id
		MonthCardData[MonthCardDataCount].name 	 = v.name
		MonthCardData[MonthCardDataCount].pay 	 = v.pay
		MonthCardData[MonthCardDataCount].cost 	 = v.cost
		MonthCardData[MonthCardDataCount].days 	 = v.days
		MonthCardData[MonthCardDataCount].rewards = v.rewards
	end
	table.sort(MonthCardData, SortDataByPayNum)
	--后台数据
	MonthCardRewardData = GetDataFromDataCenterByKey("UserArchive&&user_activity&&data&&month_card")
	XCLOG("MonthCardRewardData: "..tostring(json4lua_encode(MonthCardRewardData)))
end

function SortDataByPayNum(a, b)
	return a.pay < b.pay
end

--获取月卡信息
function GetMonthCardData()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.getMonthCard"
    requestData[2] = { SelectedId }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("GetMonthCardData.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetMonthCardDataRequestCallBack", 1)
end

function OnGetMonthCardDataRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
    	XCLOG("OnGetMonthCardDataRequestCallBack: "..tostring(dataJson))
        local callBackData = DataCenterJsonDecode(dataJson)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&month_card", dataJson)
        MonthCardRewardData = callBackData
        RefreshMonthCardView()
        SetPayProgress()
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--月卡描述
function InitMonthCardDescription()
	local richTextOffX = 80
	local richTextOffY = 100
	local hight 	   = 0
	local richText     = nil
	for i, v in ipairs(MonthCardData) do
		richText = AddRichTextView(MonthCardView, "desc1", richTextOffX, richTextOffY, 480, 80, false, "Default-20", 20, FONT_COLOR_WHITE, false, "", nil)
        hight = DynamicConfigRichTextColor(richText, GetMultiLang2("ml_MonthCardWindow&&monthCardDesc1", 4, i, v.pay, v.cost, v.name), "Default-20", 20, FONT_COLOR_WHITE, false, "", true) -- rewards[2][2] -- 获取元宝数量
        richTextOffY = richTextOffY + hight
    end
    AddRichTextView(MonthCardView, "desc2", richTextOffX, richTextOffY, 480, 80, false, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_MonthCardWindow&&monthCardDesc2", 1, MonthCardDataCount+1).."\n", nil)
end

function SetPayProgress()
	local payCoin = 0
	if MonthCardRewardData ~= nil then
		payCoin = MonthCardRewardData.coin
	end
	if payCoin > MonthCardData[MonthCardDataCount].pay then
		payCoin = MonthCardData[MonthCardDataCount].pay
	end
	local progressWidth = payCoin * PROGRESS_WIDTH / MonthCardData[MonthCardDataCount].pay
	Progress:setSize(progressWidth, Progress:getHeight())
	PayNum:setText(payCoin.."/"..MonthCardData[MonthCardDataCount].pay)
end

function ShowMonthCardItemView()
	local itemWidth   = 539
	local itemHeight  = 153
	local itemOffsetX = 3
	local itemOffsetY = 1
	local itemGapY    = 4	
	for i, v in ipairs(MonthCardData) do 
		MonthCardItemTable[i] = CreateMonthCardItem(i, itemWidth, itemHeight, itemOffsetX, itemOffsetY)
		itemOffsetY = itemOffsetY + itemHeight + itemGapY
		RefreshMonthCardItem(i)
	end 
	MonthCardList:setSize(MonthCardList:getWidth(), MonthCardList:getHeight())
end 

function CreateMonthCardItem(index, itemWidth, itemHeight, offsetX, offsetY)
	local itemData = MonthCardData[index]
	local itemContainer      = {}
	local itemBaseView       = AddView(MonthCardList, "itemBaseView", offsetX, offsetY, itemWidth, itemHeight, true, false)
	AddImageView(itemBaseView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/MonthCardWindow/cellBg.png")
	AddLabelView(itemBaseView, "title", 5, 8, 110, 30, AlignCenter, "Default-24", 24, FONT_COLOR_YELLOW, false, itemData.name)
	local buyDesc    = AddRichTextView(itemBaseView, "buyDesc", 130, 30, 380, 40, false, "Default-20", 20, FONT_COLOR_WHITE, false, "", nil)

	DynamicConfigRichTextColor(buyDesc, GetMultiLang2("ml_MonthCardWindow&&buyDesc", 1, itemData.pay), "Default-18", 18, FONT_COLOR_WHITE, false, "", true)
	local rewardView = AddView( itemBaseView, "rewardView", 24, 58, 334, 80, true, false)

	local rewardItemWidth   = 66
	local rewardItemHeight  = 66
	local rewardItemOffsetX = 14
	local rewardItemOffsetY = 9
	local rewardItemGapX    = 14
	for i, v in ipairs(itemData.rewards) do
		CreateRewardItem(rewardView, v[1], v[2], rewardItemWidth, rewardItemHeight, rewardItemOffsetX, rewardItemOffsetY)  -- v[1]: itemId  v[2]:itemCount
		rewardItemOffsetX = rewardItemOffsetX + rewardItemWidth + rewardItemGapX
	end	
	itemContainer.recharageImage = AddImageView(itemBaseView, "recharageImage", 395, 80, 110, 50, true, false, false, "png/ui/generalButtons/yellow_small_btn.png")
	itemContainer.recharageBtn  = AddButtonView(itemBaseView, index, 395, 80, 110, 50, "OnRecharageBtnClicked", "Default-20", 20, FONT_COLOR_WHITE, true, GetMultiLang("ml_MonthCardWindow&&recharage"), "", "", 1)
    itemContainer.recharageBtn:setDefaultClick(false)
	itemContainer.buyBtn 		= AddButtonView(itemBaseView, index, 395, 80, 110, 50, "OnBuyBtnClicked", "Default-20", 20, FONT_COLOR_WHITE, true, GetMultiLang("ml_MonthCardWindow&&buyLabel"), "", "", 1)
    itemContainer.buyBtn:setDefaultClick(false)
    itemContainer.costLabel     =  AddLabelView(itemBaseView, "cost", 395, 50, 110, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "30元宝")
    itemContainer.getRewardImage = AddImageView(itemBaseView, "getRewardImage", 395, 80, 110, 50, true, false, false, "png/ui/generalButtons/green_empty_btn.png")
	itemContainer.getRewardBtn  = AddButtonView(itemBaseView, index, 395, 80, 110, 50, "OnGetRewardBtnClicked", "Default-20", 20, FONT_COLOR_WHITE, true, GetMultiLang("ml_MonthCardWindow&&getLabel"), "", "", 1)
    itemContainer.getRewardBtn:setDefaultClick(false)
	itemContainer.getEndImage   = AddImageView(itemBaseView, "getEndImage", 396, 60, 108, 84, false, false, false, "png/ui/windows/MonthCardWindow/getEnd.png")
	itemContainer.daysLabel     =  AddLabelView(itemBaseView, "day", 395, 50, 110, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "剩余:30天")
	return itemContainer
end

function CreateRewardItem(baseView, itemId, itemCount, itemWidth, itemHeight, offsetX, offsetY)
	local iconImage = GetItemImageByID( itemId )
	AddImageView(baseView, "bg", offsetX, offsetY, itemWidth, itemHeight, false, false, false, "png/ui/frames/thunder_bg.png")
	AddImageView(baseView, "bg", offsetX, offsetY, itemWidth, itemHeight, false, false, false, iconImage)
	AddLabelView(baseView, "num", offsetX-3, 9, itemWidth, 18, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, itemCount)
	local button = AddButtonView(baseView, itemId, offsetX, offsetY, itemWidth, itemHeight, "OnItemClicked", "", nil, "", false, "", "", "", 1)
    button:setDefaultClick(false)
end

--显示物品详情tip
function OnItemClicked(btn)
    local id = btn:getTag()
    XCLOG("OnItemClicked: "..tostring(id))
    local currentItemInfo = GetItemBaseInfoById(id)
    local iconURL = GetItemImageByID( id )
    ShowToolTip(MainWindow, btn, iconURL, currentItemInfo.name, currentItemInfo.desc1, nil, nil, nil, id)
end

function RefreshMonthCardItem(index)
	local itemTable = MonthCardItemTable[index]
	itemTable.recharageImage:setHide(true)
	itemTable.recharageBtn:setHide(true)
	itemTable.buyBtn:setHide(true)
	itemTable.costLabel:setHide(true)
	itemTable.getRewardImage:setHide(true)
	itemTable.getRewardBtn:setHide(true)
	itemTable.getEndImage:setHide(true)
	itemTable.daysLabel:setHide(true)

	local currentTime = DataCenterGetServerTime()
	XCLOG("currentTime: "..tostring(currentTime))
	local monthCardId = tostring(index)
	if MonthCardRewardData == nil or MonthCardRewardData.days[monthCardId] == nil or MonthCardRewardData.days[monthCardId] <= currentTime then --无月卡
		itemTable.recharageImage:setHide(false)
		if MonthCardRewardData == nil or MonthCardRewardData.coin <  MonthCardData[index].pay then
			itemTable.recharageBtn:setHide(false)
		else
			itemTable.buyBtn:setHide(false)
			itemTable.costLabel:setHide(false)
			itemTable.costLabel:setText(GetMultiLang2("ml_MonthCardWindow&&costLabel", 1, MonthCardData[index].cost))
		end
	else  --有月卡
		local dayCount = 0
		if IsGetMonthCardReward(index) == true then  --已领取
			itemTable.getEndImage:setHide(false)
			dayCount = math.floor((MonthCardRewardData.days[monthCardId] - currentTime)/ONE_DAY_SECOND)
		else
			itemTable.getRewardImage:setHide(false)
			itemTable.getRewardBtn:setHide(false)
			dayCount = math.floor((MonthCardRewardData.days[monthCardId] - currentTime)/ONE_DAY_SECOND) + 1
		end
		itemTable.daysLabel:setHide(false)
		XCLOG("dayCount: "..tostring(dayCount))
		itemTable.daysLabel:setText(GetMultiLang2("ml_MonthCardWindow&&days", 1, dayCount))
	end 
end

function IsGetMonthCardReward(monthCardId)
	for i, v in ipairs(MonthCardRewardData.rewards) do
		if v == monthCardId then
			return true
		end
	end
	return false
end

function RefreshMonthCardView()
	for i=1, MonthCardDataCount do
		RefreshMonthCardItem(i)
	end
end

--充值
function OnRecharageBtnClicked(btn)
	ShowWindowByName("RechargeWindow", true)
end

--购买月卡
function OnBuyBtnClicked(btn)
	XCLOG("购买月卡")
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	SelectedId = tonumber(btn:getTag())
	if playerCoin < MonthCardData[SelectedId].cost then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnRecharageBtnClicked, nil )
		return
	end
	MainWindow:setEnable(false) 
	local requestData = {}
    requestData[1] = "Activity.buyMonthCard"
    requestData[2] = { SelectedId }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("OnSendBuyDuoBaoRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnBuyBtnClickedRequestCallBack", 1)
end

function OnBuyBtnClickedRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
    	XCLOG("OnBuyBtnClickedRequestCallBack: "..tostring(dataJson))
        local callBackData = DataCenterJsonDecode(dataJson)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&month_card&&days", json4lua_encode(callBackData.days))
        MonthCardRewardData.days = callBackData.days
        RefreshMonthCardItem(SelectedId)
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--领取奖励
function OnGetRewardBtnClicked(btn)
	MainWindow:setEnable(false)
	SelectedId = tonumber(btn:getTag()) 
	local requestData = {}
    requestData[1] = "Activity.drawMonthCard"
    requestData[2] = { SelectedId }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("OnSendBuyDuoBaoRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetRewardBtnClickedRequestCallBack", 1)
end

function OnGetRewardBtnClickedRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
    	XCLOG("OnGetRewardBtnClickedRequestCallBack: "..tostring(dataJson))
        local callBackData = DataCenterJsonDecode(dataJson)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&month_card&&rewards", json4lua_encode(callBackData.rewards))
        MonthCardRewardData.rewards = callBackData.rewards
        RefreshMonthCardItem(SelectedId)
        XCLOG("OnGetRewardBtnClickedRequestCallBack 1")
        --奖励界面
        local rewardsData = {}
    	for i, v in ipairs(callBackData.items) do 
    		rewardsData[i] = {}
    		rewardsData[i].id = tonumber(v[1])  -- v[1] id
    		rewardsData[i].value = tonumber(v[2])  -- v[2] count
    		rewardsData[i].sortId = GetItemBaseInfoById(rewardsData[i].id, "sortId")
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

function OnGoBackBtnPressed( btn )
	ShowWindowByName("HomeWindow", true)
end

function SortItemBySortId(a, b)
	return a.sortId < b.sortId
end
 






