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
local DRAW_ITEM_DATA_ID     = 1000  -- 抽取的物品
local BOX_DATA_ID       	= 9999  -- 宝箱奖励
local BONUE_DATA_ID         = 9998  -- 额外奖励
local LUCK_DATA_ID   		= 9997  -- 幸运值
local BUY_ONCE_NUM 			= 1   -- 购买一次
local BUY_MULTI_NUM         = 5   -- 购买多次
local SPECIAL_TYPE          = 1  --稀有物品类型
local PROGRESS_WIDTH        = 580
local PROGRESS_HEIGHT 		= 10
local REWARD_MAX_ITEM_COL_NUM = 4
local ProgressStartPosx     = 60

ActivityID  				= nil
ActivityConfigData 			= {}
IsFirstIn 					= true
DrawItemData 		 		= {}
BoxData  					= {}
BonusData 					= {}
LuckData 					= {}
BoxRewardData 				= {}
BoxDataCount 				= 0
DuoBaoDrawItemTable         = {}
BuyNumLabelStrWidth 		= 0
SelectedBoxId 				= 0
BoxRewardItemsTable 		= {}
DrawRewardItemsTable        = {}
PlayCallCount 				= 0
DrawRewardCount 			= 0
IsReDrawView				= true
IsPlayingDrawEffect 		= true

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
end

function onShow()
	if IsFirstIn then
		ConfigActivityData()
		IsFirstIn = false
		InitDuoBaoInfoView()
		ShowDrawItemView()
		SetLuckInfo()
		ShowBoxView()
	end
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    DuoBaoActivityInfo 	= MainWindow_DuoBaoView_DuoBaoActivityInfo
    DuoBaoActivityTime 	= MainWindow_DuoBaoView_DuoBaoActivityTime
    DrawItemView       	= MainWindow_DuoBaoView_DrawItemView
    LuckInfoView 		= MainWindow_DuoBaoView_DrawItemView_LuckInfoView
    LuckEnergy      	= MainWindow_DuoBaoView_DrawItemView_LuckInfoView_LuckEnergy
    CurrentLuckNumLabel = MainWindow_DuoBaoView_DrawItemView_LuckInfoView_CurrentLuckNumLabel
    CurrentLuckNum      = MainWindow_DuoBaoView_DrawItemView_LuckInfoView_CurrentLuckNum
    LuckInfoDesc 		= MainWindow_DuoBaoView_DrawItemView_LuckInfoView_LuckInfoDesc
    BuyOncePrice 		= MainWindow_DuoBaoView_DrawItemView_LuckInfoView_BuyOncePrice
    BuyOnceBtnLabel     = MainWindow_DuoBaoView_DrawItemView_LuckInfoView_BuyOnceBtnLabel
    BuyMultiPrice 		= MainWindow_DuoBaoView_DrawItemView_LuckInfoView_BuyMultiPrice
    BuyMultiBtnLabel    = MainWindow_DuoBaoView_DrawItemView_LuckInfoView_BuyMultiBtnLabel
    BoxView 			= MainWindow_DuoBaoView_BoxView
    ActivityBuyNumLabel = MainWindow_DuoBaoView_BoxView_ActivityBuyNumLabel
    ActivityBuyNum 		= MainWindow_DuoBaoView_BoxView_ActivityBuyNum
    Progress 			= MainWindow_DuoBaoView_BoxView_Progress

    BoxRewardView 		= MainWindow_BoxRewardView
    BoxRewardTitle      = MainWindow_BoxRewardView_RewardView_BoxRewardTitle
    BoxRewardInfo1      = MainWindow_BoxRewardView_RewardView_BoxRewardInfo1
    BoxRewardInfo2      = MainWindow_BoxRewardView_RewardView_BoxRewardInfo2
    BoxItemList      	= MainWindow_BoxRewardView_RewardView_BoxItemList
    BoxBuyAgainPrice	= MainWindow_BoxRewardView_RewardView_BuyAgainPrice
    BoxBuyAgainBtnLabel	= MainWindow_BoxRewardView_RewardView_BuyAgainBtnLabel
    BoxGoCompleteBtn	= MainWindow_BoxRewardView_RewardView_BoxGoCompleteBtn

    DrawRewardView		= MainWindow_DrawRewardView
    DrawRewardsList		= MainWindow_DrawRewardView_RewardsView_DrawRewardsList
    DrawBuyAgainPrice	= MainWindow_DrawRewardView_RewardsView_DrawBuyAgainPrice
    DrawBuyAgainBtnLabel= MainWindow_DrawRewardView_RewardsView_DrawBuyAgainBtnLabel
    DrawRewardOkBtn		= MainWindow_DrawRewardView_RewardsView_RewardOkBtn

    thisGroup:addListenerMsgRange(EVENT_SET_PAYACTIVITY_TYPE, EVENT_SET_PAYACTIVITY_TYPE)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitXmlMultiLang()
	DuoBaoActivityInfo:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&activityDesc"))
	CurrentLuckNumLabel:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&luckLable"))
	LuckInfoDesc:rtAppendText(GetMultiLang("ml_ActivityDuoBaoWindow&&luckDesc"), "Default-20" , 20 , FONT_COLOR_WHITE, "")
	BuyOnceBtnLabel:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&duoBaoNumLabel", 1, BUY_ONCE_NUM))
	BuyMultiBtnLabel:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&duoBaoNumLabel", 1, BUY_MULTI_NUM))
	ActivityBuyNumLabel:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&buyNumInfo"))
	BuyNumLabelStrWidth = getStringWidth("Default-24", 24, GetMultiLang("ml_ActivityDuoBaoWindow&&buyNumInfo"))
	BoxRewardTitle:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&buyCountTitle"))
	BoxBuyAgainBtnLabel:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyAgainLabel", 1, BUY_MULTI_NUM))
	BoxGoCompleteBtn:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&goComplete"))
	DrawBuyAgainBtnLabel:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyAgainLabel", 1, BUY_MULTI_NUM))
	DrawRewardOkBtn:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&enterLabel"))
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
    DrawItemData = {}
	BoxData  = {}
	BonusData = {}
	LuckData = {}
	BoxRewardData = {}
    if ActivityConfigData.rewards ~= nil and ActivityConfigData.rewards ~= "" then
		for i, v in ipairs(ActivityConfigData.rewards) do 
			if tonumber(v.id) < DRAW_ITEM_DATA_ID then
				table.insert(DrawItemData, v)
			elseif tonumber(v.id) == BOX_DATA_ID then 
				table.insert(BoxData, v)
			-- elseif tonumber(v.id) == BONUE_DATA_ID then
				-- table.insert(BonusData, v)
			elseif tonumber(v.id) == LUCK_DATA_ID then
				table.insert(LuckData, v)
			end 
		end
	end 
	BoxDataCount = #BoxData
	XCLOG("BoxDataCount: "..tostring(BoxDataCount))
	local data = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&"..tostring(ActivityID))
	XCLOG("pay_activity data: "..tostring(json4lua_encode(data)))
	if data ~= nil and data ~= "" then 
		BoxRewardData = data
	end 
	XCLOG("OK IN pay_activitydata"..tostring(json4lua_encode(BoxRewardData)))
end

function InitDuoBaoInfoView()
	DuoBaoActivityTime:setText(ActivityConfigData.content)
	BuyOncePrice:setText(LuckData[1].price1)
	BuyMultiPrice:setText(LuckData[1].price2)
	BoxBuyAgainPrice:setText(LuckData[1].price2)
	DrawBuyAgainPrice:setText(LuckData[1].price2)
end

--抽奖物品
function ShowDrawItemView()
	local itemWidth   = 125
	local itemHeight  = 87
	local itemOffsetX = 8
	local itemOffsetY = 7
	local itemGapX    = 0
	local itemGapY    = 1	
	for i, v in ipairs(DrawItemData) do 
		DuoBaoDrawItemTable[i] = CreateDuoBaoItem(i, itemWidth, itemHeight, itemOffsetX, itemOffsetY)
		if i < 5 then   -- 5 8 12 分别为拐点
			itemOffsetX = itemOffsetX + itemWidth + itemGapX
		elseif i < 8 then 
			itemOffsetY = itemOffsetY + itemHeight + itemGapY
		elseif i < 12 then 
			itemOffsetX = itemOffsetX - itemWidth - itemGapX
		else
			itemOffsetY = itemOffsetY - itemHeight - itemGapY
		end 		
	end 
end 

function CreateDuoBaoItem(index, itemWidth, itemHeight, offsetX, offsetY)
	local itemId        = DrawItemData[index].items[1][1]
	local itemCount     = tonumber(DrawItemData[index].items[1][2])	
	local icon          = GetItemImageByID( itemId )
	thisGroup:RetainDynamicImage(icon)
	local itemContainer = {}
	local itemBaseView  = AddView( DrawItemView, "itemBaseView", offsetX, offsetY, itemWidth, itemHeight, true, false)
	itemContainer.itemBaseView = itemBaseView

	local itemView 		= AddView( itemBaseView, "itemView", (itemWidth-82)/2, (itemHeight-82)/2, 82, 82, true, false)
	AddImageView(itemView, "itemBg", 0, 0, 82, 82, false, false, false, "png/ui/frames/item_bg.png")
	AddImageView(itemView, "icon", 1, 1, 80, 80, false, false, false, icon) 
	AddLabelView(itemView, "num", 80, 60, 80, 20, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "x"..itemCount)
	if tonumber(DrawItemData[index].type) == SPECIAL_TYPE then
		AddImageView(itemBaseView, "specialImage", 3, 3, itemWidth/2, itemHeight/2, false, false, false, "png/ui/windows/ActivityDuoBaoWindow/specialFlag.png")
	end
	local button = AddButtonView(itemBaseView, itemId, 0, 0, itemWidth, itemHeight, "OnItemClicked", "", nil, "", false, "", "", "", 1)
    button:setDefaultClick(false)
	local selectedParticleView = AddEffectView(itemBaseView, "kuang_tingliu", "selected", -1, nil, true, itemWidth/2-5, itemHeight/2-13, 1.1) --选中之后停留
	selectedParticleView:setTouchEnable(0)
	selectedParticleView:setHide(true)
	itemContainer.selectedParticle = selectedParticleView

	local particleView, particle = AddEffectView(itemBaseView, "", "blank", 1, "callBack", true, itemWidth/2-5, itemHeight/2-13, 1)
	particleView:setTouchEnable(0)
	itemContainer.blankParticle = particle
	return itemContainer
end

--设置幸运值
function SetLuckInfo()
	local luckProgressStartPosY = 87  -- 幸运值为0 进度条位置posY 
	local luckProgressEndPosY = 0     -- 幸运值100% 进度条位置posY
	local luckNum = 0
	if BoxRewardData.luck ~= nil then
		luckNum = tonumber(BoxRewardData.luck)
	end
	local progressPosY = luckProgressStartPosY - luckNum/tonumber(LuckData[1].maxLucky)*(luckProgressStartPosY - luckProgressEndPosY)
	if progressPosY < luckProgressEndPosY then 
		progressPosY = luckProgressEndPosY 
	end
	LuckEnergy:setY(progressPosY)
	CurrentLuckNum:setText(luckNum)
	if IsReDrawView == false then
		local effect = AddEffectView(LuckInfoView, "duobao_xishouxiantiao", "xishou", 1, nil, true, 90, 44, 1)
		effect:setTouchEnable(0)
	end
end
 

--购买一次
function OnBuyOnceBtnPressed(btn)
	-- DrawRewardView:setHide(false)
	-- ShowDockAndHeaderMask()
	IsReDrawView = false
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBuyOnceBtnPressed: "..tostring(playerCoin))
	if playerCoin < LuckData[1].price1 then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		OnSendBuyDuoBaoRequest(0)
	end
end

--购买多次
function OnBuyMultiBtnPressed(btn)
	IsReDrawView = false
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBuyMultiBtnPressed: "..tostring(playerCoin))
	if playerCoin < LuckData[1].price2 then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		OnSendBuyDuoBaoRequest(1)
	end
end

--抽奖
function OnSendBuyDuoBaoRequest(buyType)
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.lotteryActivityCall"
    requestData[2] = { ActivityID, buyType }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("OnSendBuyDuoBaoRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendBuyDuoBaoRequestCallBack", 1)
end

function OnSendBuyDuoBaoRequestCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
        local callBackData = DataCenterJsonDecode(dataJson)
        XCLOG("OnSendBuyDuoBaoRequestCallBack: "..tostring(dataJson))
    	DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(ActivityID), json4lua_encode(callBackData))
    	BoxRewardData = callBackData.pay_activity
    	DuoBaoCallInfo = callBackData.calls
        DrawRewardCount = #DuoBaoCallInfo

        IsPlayingDrawEffect = true
        SetBoxState()
    	SetBoxProgress()
    	SetLuckInfo()

    	if IsReDrawView then
	    	ShowDrawRewardView()
    	else
    		--播放抽奖动画
    		ShowDrawItemEffect()
    	end
    	
    else
    	MainWindow:setEnable(true)
    	ShowErrorCodeMessage(ec)
    end
end

--抽奖奖励再次购买
function OnDrawBuyAgainBtnPressed(btn)
	IsReDrawView = true
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBuyMultiBtnPressed: "..tostring(playerCoin))
	if playerCoin < LuckData[1].price2 then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		OnSendBuyDuoBaoRequest(1)
	end
end

--关闭抽奖奖励面板
function OnDrawRewardOkBtnPressed(btn)
	DrawRewardView:setHide(true)
	HideDockAndHeaderMask()
end

--****************************************************************************************
--抽奖动画
function ShowDrawItemEffect()
	if PlayCallCount < DrawRewardCount then
		PlayCallCount = PlayCallCount + 1
		local startIndex = 1
		local isFirstLoop = true
		if PlayCallCount ~= 1 then 
			startIndex = tonumber(DuoBaoCallInfo[PlayCallCount-1])
			isFirstLoop = false
		end
		PlayDrawItemEffect(startIndex, DuoBaoCallInfo[PlayCallCount], isFirstLoop)
	else
		PlayCallCount = 0
		--抽奖获得界面
		HideDuoBaoSelectedParticle()
		ShowDrawRewardView()
	end 
end 

function PlayDrawItemEffect(_startIndex, _endIndex, isFirstLoop)
	local playItemEffectCD  = 0.05
	local itemCount 		= 0
	local index      		= 0
	local startIndex 		= 0
	local endIndex   		= 0
	local duoBaoItemTableCount = #DuoBaoDrawItemTable
	if isFirstLoop then 
		startIndex = 1
		endIndex = 2*duoBaoItemTableCount+_endIndex
	else
		if _startIndex <= _endIndex then
			startIndex = _startIndex
			endIndex = _endIndex
		else
			startIndex = _startIndex
			endIndex = _endIndex + duoBaoItemTableCount
		end 
	end 
	for i=startIndex, endIndex do 
		index = i
		if i > duoBaoItemTableCount*2 then 
			index = i - duoBaoItemTableCount*2
		elseif i > duoBaoItemTableCount then
			index = i - duoBaoItemTableCount
		end 
		itemCount = itemCount + 1
		MainWindow:setDelayEvent( playItemEffectCD*(itemCount-1), "PlayOnceDrawItemEffect", index)
	end 
	MainWindow:setDelayEvent( playItemEffectCD*itemCount, "PlayDrawItemEffectEnd", 1)
end 

function PlayOnceDrawItemEffect(ft, c, ud)
	DuoBaoDrawItemTable[ud].blankParticle:setParticleAciton("choujiang_shanshuokuang")
	DuoBaoDrawItemTable[ud].blankParticle:setParticleLoop(1)
end 

function PlayDrawItemEffectEnd()
	local index = tonumber(DuoBaoCallInfo[PlayCallCount])
	local item = DuoBaoDrawItemTable[index].itemBaseView
	local effect = AddEffectView(item, "xuanzhongxiaoguo", "xuanzhong", 1, "ShowDrawItemEffect", true, item:getWidth()/2-5, item:getHeight()/2-13, 1.1) --选中效果
	effect:setTouchEnable(0)
	DuoBaoDrawItemTable[index].selectedParticle:setHide(false)
end

function HideDuoBaoSelectedParticle()
	for i, v in ipairs(DuoBaoDrawItemTable) do
		v.selectedParticle:setHide(true)
	end 
end

--************************************
--抽奖获得物品view
function ShowDrawRewardView()
	DrawRewardView:setHide(false)
	ShowDockAndHeaderMask()
	ShowDrawRewardItemList()
	ShowRewardItemEffect()
end

--抽奖奖励list
function ShowDrawRewardItemList()
	local itemCount = 0
	local itemWidth = 85
	local itemHeight = 85
	local itemGapX  = 20
	local itemGapY	= 35
	local itemPosX  = 20
	local itemPosY  = 5
	MainWindow:setEnable(false)
	if DrawRewardCount <= REWARD_MAX_ITEM_COL_NUM then
		itemPosX = (DrawRewardsList:getWidth() - (DrawRewardCount)*itemWidth - (DrawRewardCount-1)*itemGapX)/2
	end 

	for i,v in ipairs(DuoBaoCallInfo) do 
		if DrawRewardItemsTable[i] == nil then
			DrawRewardItemsTable[i] = CreateOneDuoBaoRewardItem(DrawRewardsList, i, itemWidth, itemHeight, itemPosX, itemPosY)
		else
			DrawRewardItemsTable[i].baseView:setHide(true)
		end 
		local itemId = DrawItemData[tonumber(DuoBaoCallInfo[i])].items[1][1]
		local itemNum = DrawItemData[tonumber(DuoBaoCallInfo[i])].items[1][2]
		RefreshRewardItem(DrawRewardItemsTable[i], itemId, itemNum, itemPosX, itemPosY)
		itemPosX = itemPosX + itemWidth + itemGapX	
		if i%REWARD_MAX_ITEM_COL_NUM == 0 then
			itemPosY = itemPosY + itemHeight + itemGapY
			itemPosX = 20  --起始位置
		end 
	end

	for i,v in ipairs(DrawRewardItemsTable) do
		if i > DrawRewardCount then
			DrawRewardItemsTable[i].baseView:setHide(true)
		end  
	end 
	DrawRewardsList:setSize(DrawRewardsList:getWidth(), DrawRewardsList:getHeight())
end

--展示抽奖获得物品的动画
function ShowRewardItemEffect()
	local playItemEffectCD = 0.2
    for i,v in ipairs(DuoBaoCallInfo) do
        MainWindow:setDelayEvent(i*playItemEffectCD, "PlayOneRewardItemEffect", i)
    end
    MainWindow:setDelayEvent( playItemEffectCD*DrawRewardCount, "ShowRewardItemEffectEnd", 1)
end

function PlayOneRewardItemEffect(ft, c, ud)
    DrawRewardItemsTable[ud].baseView:setHide(false)
    DrawRewardItemsTable[ud].fxBaseView:setHide(false)
    DrawRewardItemsTable[ud].fxView:setParticleAciton("UI-shilian")
    DrawRewardItemsTable[ud].fxView:setParticleLoop(1)
end

function ShowRewardItemEffectEnd()
	MainWindow:setEnable(true)
	IsPlayingDrawEffect = false
end

--**********************************************************
--宝箱
function ShowBoxView()
	BoxTable = {}
	BoxProgressPosX = {}
	local boxPosY    = 47
	local boxWidth   = 60
	local boxHeight  = 60
	local boxGapx    = (PROGRESS_WIDTH - (BoxDataCount)*boxWidth)/BoxDataCount
	local boxPosX    = ProgressStartPosx + boxGapx
	-- BoxProgressPosX[1] = stPosX
	for i=1, BoxDataCount do 
		BoxTable[i] = {}
		local baseView 		 = AddView( BoxView, "boxBaseView", boxPosX, boxPosY, boxWidth, boxHeight, false, false)
		BoxTable[i].baseView = baseView
		BoxTable[i].open  	 = AddImageView(baseView, "boxon"..i, 0, 0, boxWidth, boxHeight, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_empty.png")
		BoxTable[i].off 	 = AddImageView(baseView, "boxoff"..i, 0, 0, boxWidth, boxHeight, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_unavailable.png")
		BoxTable[i].label 	 = AddLabelView(baseView, "boxlabel"..i, 0, boxHeight+2, boxWidth, 25, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_ActivityDuoBaoWindow&&buyNumLabel", 1, BoxData[i].count))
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
	if BoxRewardData.sum == nil then
		ActivityBuyNum:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyNumLabel", 1, 0))
	else
		ActivityBuyNum:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyNumLabel", 1, BoxRewardData.sum))
	end 	
	ActivityBuyNum:setX(BuyNumLabelStrWidth + ActivityBuyNumLabel:getX())

	for i, boxData in ipairs(BoxData) do 
		XCLOG("boxdata count.."..tostring(boxData.count))
		local isfind = false
		if BoxRewardData.rewards ~= nil and BoxRewardData.rewards ~= "" then
			for k,v in ipairs(BoxRewardData.rewards) do 
				if boxData.count == v then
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
			if BoxRewardData.sum ~=nil and BoxRewardData.sum >= boxData.count then  --可开启未开启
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
		if BoxRewardData.sum <= v.count then
			currentPos = i
			break
		end 
	end 
	local currentProgressWidth = 0
	if currentPos == 0 then
		currentProgressWidth = PROGRESS_WIDTH
	elseif currentPos == 1 then 
		currentProgressWidth = BoxRewardData.sum*(BoxProgressPosX[currentPos]-ProgressStartPosx)/BoxData[currentPos].count
	else
		currentProgressWidth = (BoxRewardData.sum-BoxData[currentPos-1].count)*(BoxProgressPosX[currentPos]-BoxProgressPosX[currentPos-1])/(BoxData[currentPos].count - BoxData[currentPos-1].count) + BoxProgressPosX[currentPos-1] - ProgressStartPosx
	end
	Progress:setSize(currentProgressWidth, PROGRESS_HEIGHT)
end

--点击宝箱
function OnBoxButtonClicked(btn)
	SelectedBoxId = tonumber(btn:getTag())
	local isfind = false
	local openBoxNeedCount = tonumber(BoxData[SelectedBoxId].count)
	if BoxRewardData.rewards ~= nil and BoxRewardData.rewards ~= "" then
		for k,v in ipairs(BoxRewardData.rewards) do 
			if openBoxNeedCount == tonumber(v) then
				isfind = true
				break
			end 
		end 
	end 
	if isfind then  --已开启的宝箱
		ShowBoxRewardView(true)
	else
		if BoxRewardData.sum ~= nil and tonumber(BoxRewardData.sum) >= openBoxNeedCount then  --可开启未开启
			MainWindow:setEnable(false)
			local DataTable = {}
			DataTable[1] = "Activity.lotteryActivityReward"
			DataTable[2] = { ActivityID, openBoxNeedCount } 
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
        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..tostring(ActivityID), json4lua_encode(callBackData))
        BoxRewardData = callBackData.pay_activity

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

	if BoxRewardData.sum == nil or BoxRewardData.sum == "" then
		BoxRewardInfo1:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyCountLabel", 1, 0))
	else
		BoxRewardInfo1:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyCountLabel", 1, BoxRewardData.sum))
	end
	if isOpenedBox then
		BoxRewardInfo2:setText("")
		BoxGoCompleteBtn:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&enterLabel"))
	else
		BoxGoCompleteBtn:setText(GetMultiLang("ml_ActivityDuoBaoWindow&&goComplete"))
		if BoxRewardData.sum == nil then
			BoxRewardInfo2:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyAgainRewardInfo", 1, BoxData[SelectedBoxId].count))
		else
			BoxRewardInfo2:setText(GetMultiLang2("ml_ActivityDuoBaoWindow&&buyAgainRewardInfo", 1, tonumber(BoxData[SelectedBoxId].count)-tonumber(BoxRewardData.sum)))		
		end
	end 
	BoxBuyAgainPrice:setText(LuckData[1].price2)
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
			BoxRewardItemsTable[i] = CreateOneDuoBaoRewardItem(BoxItemList, i, itemWidth, itemHeight, itemPosX, itemPosY)	
		end
		BoxRewardItemsTable[i].baseView:setHide(false)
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

--宝箱奖励再次购买
function OnBoxBuyAgainBtnPressed(btn)
	BoxRewardView:setHide(true)
	IsReDrawView = true
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	XCLOG("OnBoxBuyAgainBtnPressed: "..tostring(playerCoin))
	if playerCoin < LuckData[1].price2 then
  		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnPayBtnClicked, nil )
		return
	else
		OnSendBuyDuoBaoRequest(1)
	end
end

--关闭宝箱奖励面板
function OnCloseBoxRewardBtnPressed(btn)
	BoxRewardView:setHide(true)
	HideDockAndHeaderMask()
end


--****************************************************************
--创建item
function CreateOneDuoBaoRewardItem(parentView, index, width, height, offsetX, offsetY)
	local itemViewTable = {}
    local baseView 			= AddView(parentView, "baseView", offsetX, offsetY, width, height, false, true)
    baseView:setHide(true)
    itemViewTable.baseView 	= baseView
    AddImageView(baseView, "itembg", 0, 0, width, height, false, false, false, "png/ui/frames/item_bg.png") 
    itemViewTable.icon      = AddImageView(baseView, "icon", 3, 3, width-6, height-6, false, false, false, "")    
    itemViewTable.nameLabel = AddLabelView(baseView, "name", 0, height+5, width, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    itemViewTable.numLabel 	= AddLabelView(baseView, "num", 0, height-20, width-3, 20, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    local fxBaseView, fxView= AddEffectView(baseView, "", "fx", 1, nil, true, width/2+25, height/2+20, 0.65)
    fxBaseView:setHide(true)
    itemViewTable.fxView 	= fxView
    itemViewTable.fxBaseView= fxBaseView
    local button 			= AddButtonView(baseView, index, 0, 0, width, height, "OnItemClicked", "", nil, "", false, "", "", "", 1)
    button:setDefaultClick(false)
    itemViewTable.button 	= button
    return itemViewTable
end 

function RefreshRewardItem(itemViewTable, itemId, itemNum, itemPosX, itemPosY)
	XCLOG("RefreshRewardItem: "..tostring(itemNum))
	local itemData = GetItemBaseInfoById( itemId )
	local iconImage = GetItemImageByID( itemId )
    -- itemViewTable.baseView:setHide(false)
    itemViewTable.baseView:setX( itemPosX )
    itemViewTable.baseView:setY( itemPosY )
    itemViewTable.fxBaseView:setHide(true)
    thisGroup:RetainDynamicImage(iconImage)
    itemViewTable.icon:setImage(iconImage)
    itemViewTable.nameLabel:setText( itemData.name )
    itemViewTable.numLabel:setText( itemNum )  
    itemViewTable.button:setTag(itemId)
end 

function ShowDockAndHeaderMask()
	sendEvent( EVENT_ENABLE_BLACK_HEADER, nil, "Header", true)
	sendEvent( EVENT_SHOW_BLACK_DOCK, nil, "Dock",true)
end

function HideDockAndHeaderMask()
	sendEvent( EVENT_DISABLE_BLACK_HEADER, nil, "Header", true)
	sendEvent( EVENT_HIDE_BLACK_DOCK, nil, "Dock",true)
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

function OnPayBtnClicked( btn )
	ShowWindowByName("RechargeWindow", true)
end











