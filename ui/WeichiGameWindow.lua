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
LeftPartView 		= nil
RightPartView 		= nil
LeftPartPositionX 	= nil
RightPartPositionX 	= nil
ActivityID 			= nil
ActivityConfigData 	= nil
HasRendered			= false
GamePoint			= 0
FreeCount			= 0
TotalCount			= 5
LeftCount 			= 0
PlayCost 			= 0
PlayerCoin			= 0
VipLevel 			= 1
HasExchangeRendered = false
ExchangeMode		= false
RewardViewTable  	= {}
StartPos 			= 0
EndPos				= nil
EffectFlag			= 0
EndPlaying			= false
GotExtraPoints		= 0
PlayType			= 1
HasRenderedPieces   = false
WhitePiecesTable	= {}
TransIds			= {}
PosList 			= {}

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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigGameInfo()
    ConfigPlayerInfo()
    ConfigActivityData()
    ConfigWindowStatus()
    RefreshWindowStatus()
    ConfigRewardList()
    ConfigWhitePieceView()
end

function onHide()
    ClearWindow()
end

function onLoad()
	thisGroup:addListener("NetWork")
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
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_GAME_LOG_OUT then
        HasRendered    		= false
        HasExchangeRendered = false
        ExchangeList:deleteAllSubView()
    end
end

function InitViewTarget()
    LeftPartView 	= MainWindow_LeftPart
	RightPartView 	= MainWindow_RightPart
	RewardView		= MainWindow_RightPart_RewardView
	TimeHint		= MainWindow_RightPart_TimeHint
	FreePlayButton	= MainWindow_RightPart_FreePlayButton
	GameInfoLabel	= MainWindow_RightPart_GameInfoLabel
	CostButtonView	= MainWindow_RightPart_CostButtonView
	CostPrice		= MainWindow_RightPart_CostButtonView_CostPrice
	CostHint		= MainWindow_RightPart_CostButtonView_CostHint
	TenCostPrice	= MainWindow_RightPart_TenCostButtonView_CostPrice
	TenCostHint		= MainWindow_RightPart_TenCostButtonView_CostHint
	ExchangeButton	= MainWindow_RightPart_ExchangeButton
	RuleButton		= MainWindow_RightPart_RuleButton
	ExchangeView	= MainWindow_ExchangeView
	ExchangeList	= MainWindow_ExchangeView_ExchangeList
	PointsInfo		= MainWindow_ExchangeView_PointsInfo
	DescriptionInfo	= MainWindow_LeftPart_DescriptionInfo
	WhitePiece		= MainWindow_WhitePiece
	RuleInfoView	= MainWindow_RuleInfoView
	RuleInfo 		= MainWindow_RuleInfoView_RuleInfo
	WhitePieceView	= MainWindow_WhitePieceView
end

function ClearWindow()
	EndPos			= nil
	EffectFlag		= 0
	EndPlaying		= false
    thisGroup:ReleaseAllDynamicImage()
    ClearValueTrans()
    InitPieceStatus()
    StartPos		= 0
end

function AnimateOnShowInitialization()
	LeftPartPositionX 	= LeftPartView:getX()
	RightPartPositionX 	= RightPartView:getX()
	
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

function ConfigGameInfo()
	if HasRendered == false then
		local totalCountJson = GetGlobalSettingsValueByKey("addonLotteryFreeCount")
		if totalCountJson ~= nil then
			TotalCount 		 = json4lua_decode(totalCountJson)
		end
		local playCostJson 	 = GetGlobalSettingsValueByKey("addonLotteryCost")
		if playCostJson ~= nil then
			PlayCost 		 = json4lua_decode(playCostJson)
		end
	end

	local gameCountJson 	 = DataCenterGetUserArchiveObjectString( "UserArchive&&user_preference&&lotteryPoint")
	if gameCountJson ~= nil then
		GamePoint 			 = json4lua_decode(gameCountJson)
	end

	local freeCountJson 	 = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&addonLotteryCount")
	if freeCountJson ~= nil then
		FreeCount 			 = json4lua_decode(freeCountJson)
	end

    local vipPoints			 = 0
    local playerVIPJson 	 = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
	if playerVIPJson ~= nil then
    	vipPoints 			 = json4lua_decode(playerVIPJson)
    	VipLevel 			 = DataCenterVipExp2Level(vipPoints)
    end
end

function ConfigPlayerInfo()
	local playerCoinJson 	 = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
	if playerCoinJson ~= nil then
    	PlayerCoin 			 = json4lua_decode(playerCoinJson)
    end
end

function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData 		 = {}
    local activityData 		 = {}
    if activityConfigJson ~= nil then
        activityData 		 = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
	if HasRendered == false then
		FreePlayButton:setText(GetMultiLang("ml_WeichiGameWindow&&break_game"))
		TimeHint:setText(ActivityConfigData.content)
		CostPrice:setText(PlayCost)
		CostHint:setText(GetMultiLang("ml_WeichiGameWindow&&break_game"))
		TenCostPrice:setText(PlayCost * 10)
		TenCostHint:setText(GetMultiLang("ml_WeichiGameWindow&&break_ten_times"))
		CostPrice:setEnable(false)
		TenCostPrice:setEnable(false)
		CostHint:setEnable(false)
		TenCostHint:setEnable(false)
		DescriptionInfo:setText(GetMultiLang("ml_WeichiGameWindow&&points_exchange"))
		RuleInfo:rtClear()
        RuleInfo:rtAppendText(GetMultiLang("ml_WeichiGameWindow&&ruleInfo"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
	end
	ExchangeView:setHide(true)
	ExchangeButton:setHide(false)
	RuleButton:setHide(false)
	DescriptionInfo:setHide(true)
	WhitePiece:setHide(true)
	RuleInfoView:setHide(true)
	WhitePieceView:setHide(true)
	ExchangeMode = false
end

function RefreshWindowStatus()
	local pointInfo			= GetMultiLang2("ml_WeichiGameWindow&&my_points",1,GamePoint)
	local freeCountInfo		= ""
	LeftCount 		 		= TotalCount - FreeCount
	if LeftCount > 0 then
		freeCountInfo		= GetMultiLang2("ml_GeneralLang&&free_times",2,LeftCount,TotalCount)
		FreePlayButton:setHide(false)
		CostButtonView:setHide(true)
	else
		FreePlayButton:setHide(true)
		CostButtonView:setHide(false)
	end
	GameInfoLabel:setText(pointInfo .. "      " .. freeCountInfo)
end

function OnGoBackButtonPressed( self )
	if ExchangeMode == false then
    	AnimationOnHide()
    else
    	ExchangeMode = false
    	ExchangeView:setHide(true)
    	DescriptionInfo:setHide(true)
		ExchangeButton:setHide(false)
		RuleButton:setHide(false)
    end
end

function ConfigRewardList()
	if HasRendered == true then
        return
    end
    local index = 1
    ItemWidth   = 104
    ItemHeight  = 104
    ItemPosX    = 0
    ItemPosY    = 0
    GapX        = 16
    GapY        = 10
    HasRendered = true
    RewardViewTable = {}
    local rewardItems = ActivityConfigData.rewards.items
    for i, currentReward in ipairs(rewardItems) do
    	RenderRewardView(currentReward)
        if index%4 == 0 then
            index 		= 1
            ItemPosX 	= 0
            ItemPosY 	= ItemPosY + ItemHeight + GapY
        else
            index 		= index + 1
            ItemPosX 	= ItemPosX + ItemWidth + GapX
        end
    end
end

function RenderRewardView( rewardData )
	local baseView = AddView( RewardView, rewardData.pos, ItemPosX, ItemPosY, ItemWidth, ItemHeight, false, false )
    AddImageView( baseView, "bg", 0, 0, ItemWidth, ItemHeight, false, false, false, "png/ui/windows/WeichiGameWindow/black_piece.png")
    AddImageView( baseView, "itemIcon", 18, 19, 64, 64, false, false, false, GetItemImageByID(rewardData.itemId))
    AddLabelView( baseView, "count", 33, 22, 50, 20, AlignRight, "Default-20", 20, FONT_COLOR_WHITE, false, rewardData.count)
    table.insert(RewardViewTable, baseView)
end

function OnPlayGameClicked( self )
	PlayType = 1
	if LeftCount > 0 then
		StartPlayChess()
	else
		if PlayCost > PlayerCoin then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
		else
			StartPlayChess()
		end
	end
end

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function StartPlayEffect()
	InitPieceStatus()
	MainWindow:setEnable(false)
	EndPos				= nil
	EffectFlag			= 0
	EndPlaying			= false
	if StartPos == 0 then
		StartPos 		= math.random(1,12)
	end
	local currentView 	= RewardViewTable[StartPos]
	local targetPosX	= RightPartView:getX() + RewardView:getX() + currentView:getX()
	local targetPosY	= RightPartView:getY() + RewardView:getY() + currentView:getY()
	WhitePiece:setPosition(targetPosX, targetPosY - 60)
	WhitePiece:setRenderScale(0.6)
	WhitePiece:setHide(false)
	ClearValueTrans()
	ValueTransID1 		= WhitePiece:setValueTrans(targetPosY - 60, targetPosY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToFlyDownTrans2", "AfterGoToFlyDown", 0)
end

function InitPieceStatus()
	for i, currentPos in ipairs(PosList) do
		local currentView 	= RewardViewTable[currentPos]
		if currentView ~= nil then
			local bgView	= currentView:findView("bg")
			bgView:setImage("png/ui/windows/WeichiGameWindow/black_piece.png")
		end
	end
end

function GoToFlyDownTrans1(ft, c, ud)
	WhitePiece:setRenderScale(c)
end

function GoToFlyDownTrans2(ft, c, ud)
	WhitePiece:setY(c)
end

function AfterGoToFlyDown( ft, c, ud )
	if EndPos ~= nil then
		EffectFlag		= EffectFlag + 1
	end
	local newPos 		= math.random(1,12)
	if EffectFlag < 4 or EndPos == nil then
		if newPos == StartPos then
			AfterGoToFlyDown()
		else
			StartPos    = newPos
		end
	else
		StartPos 		= EndPos
		EndPlaying		= true
	end
	local currentView 	= RewardViewTable[StartPos]
	local targetPosX	= RightPartView:getX() + RewardView:getX() + currentView:getX()
	local targetPosY	= RightPartView:getY() + RewardView:getY() + currentView:getY()
	ValueTransID2 		= WhitePiece:setValueTrans(WhitePiece:getX(), targetPosX, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToFlyUpTrans1", "", 0)
	ValueTransID3 		= WhitePiece:setValueTrans(WhitePiece:getY(), targetPosY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToFlyUpTrans2", "AfterGoToFlyUp", 0)
	if EndPlaying == true then
		ValueTransID4	= WhitePiece:setValueTrans(0.6, 1.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToFlyUpTrans3", "AfterScaleTrans", 0)
	end
end

function GoToFlyUpTrans1(ft, c, ud)
	WhitePiece:setX(c)
end

function GoToFlyUpTrans2(ft, c, ud)
	WhitePiece:setY(c)
end

function GoToFlyUpTrans3(ft, c, ud)
	WhitePiece:setRenderScale(c)
end

function AfterGoToFlyUp(ft, c, ud)
	if EndPlaying == false then
		AfterGoToFlyDown()
	end
end

function AfterScaleTrans( ft, c, ud )
	WhitePiece:setHide(true)
	WhitePieceView:setHide(true)
	local rewardsTable 		= {}
	for i, currentPos in ipairs(PosList) do
		local currentView 	= RewardViewTable[currentPos]
		local bgView		= currentView:findView("bg")
		bgView:setImage("png/ui/windows/WeichiGameWindow/white_piece.png")

		local rewardItem 	= ActivityConfigData.rewards.items[currentPos]
	    local obj 			= {}
	    obj.id 				= rewardItem.itemId
	    obj.value 			= rewardItem.count
	    table.insert(rewardsTable,obj)
	end

    local bos 			= ByteArrayOutputStream()
    bos:writeUTF8( GetMultiLang2("ml_WeichiGameWindow&&cong_get_points", 1, GotExtraPoints) )
    local bis 			= OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_REWARDS_TITLE, bis, "ShowRewardsWindow")

    local rewardsTableJson = json4lua_encode(rewardsTable)
    bos 				   = ByteArrayOutputStream()
    bos:writeUTF8( rewardsTableJson )
    bis 			 	   = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

	EndPos				= nil
	EffectFlag			= 0
	EndPlaying			= false
	MainWindow:setEnable(true)
end

function ClearValueTrans()
	cancelViewAnimation(ValueTransID1)
    cancelViewAnimation(ValueTransID2)
    cancelViewAnimation(ValueTransID3)
    cancelViewAnimation(ValueTransID4)
    for i, currentTrans in ipairs(TransIds) do
    	cancelViewAnimation(currentTrans)
    end
    TransIds = nil
    TransIds = {}
    InitPieceStatus()
    InitWhitePiecesStatus()
end

function StartPlayChess()
	if PlayType	== 1 then
		StartPlayEffect()
	end
    local DataTable 		= {}
    DataTable[1] 			= "Activity.addonLotteryActivity"
    DataTable[2]			= {ActivityID, PlayType}
    local paraTableJsonStr  = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGotResult", 1)
end

function OnGotResult(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData 	= json4lua_decode(dataJson)
        GotExtraPoints		= CallBackData.lotteryPoint - GamePoint
        FreeCount 			= CallBackData.addonLotteryCount
        GamePoint 			= CallBackData.lotteryPoint
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&addonLotteryCount", json4lua_encode(FreeCount))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&lotteryPoint", json4lua_encode(GamePoint))
        if PlayType	== 2 then
			StartPlayTenEffect()
		else
			for i, currentPos in ipairs(CallBackData.pos_list) do
	        	EndPos		= tonumber(currentPos)
	        end
	        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
		end
		PosList 			= CallBackData.pos_list
        RefreshWindowStatus()
        ConfigPlayerInfo()
    else
        ShowErrorCodeMessage(ec)
    end
end

function ConfigWhitePieceView()
	if HasRenderedPieces == true then
		return
	end
	local posX 			= 0
	local posY 			= 72
	for i=1, 10 do
		local baseView 	= AddView( WhitePieceView, i, posX, posY, 104, 104, false, false )
    	AddImageView( baseView, "piece", 0, 0, 104, 104, false, false, false, "png/ui/windows/WeichiGameWindow/white_piece.png")
    	if i%5 == 0 then
    		posX 		= 0
    		posY 		= 0
    	else
    		posX 		= posX + 82
    	end
    	baseView:setRenderScale(0.6)
    	table.insert(WhitePiecesTable, baseView)
	end
	HasRenderedPieces	= true
end

function OnPlayTenGameClicked( self )
	if PlayCost * 10 > PlayerCoin then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
	else
		PlayType = 2
		StartPlayChess()
	end
end

function StartPlayTenEffect()
	MainWindow:setEnable(false)
	ClearValueTrans()
	ValueTransID1	= WhitePieceView:setValueTrans(WhitePieceView:getY(), WhitePieceView:getY() + 40, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToTenEffectTrans1", "", 0)
	ValueTransID2	= WhitePieceView:setValueTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToTenEffectTrans2", "AfterTenEffectTrans1", 0)
end

function InitWhitePiecesStatus()
	WhitePieceView:setAlpha(0)
	WhitePieceView:setHide(false)
	WhitePieceView:setY(130)
	local posX 		= 0
	local posY 		= 72
	for i, currentView in ipairs(WhitePiecesTable) do
		currentView:setRenderScale(0.6)
		currentView:setPosition(posX, posY)
		if i%5 == 0 then
			posX 	= 0
			posY 	= 0
		else
			posX 	= posX + 82
		end
	end
end

function GoToTenEffectTrans1( ft, c, ud )
	WhitePieceView:setY(c)
end

function GoToTenEffectTrans2( ft, c, ud )
	WhitePieceView:setAlpha(c)
end

function AfterTenEffectTrans1( ft, c, ud )
	local targetPosX	= 0
	local targetPosY	= 0
	local targetView	= nil
	local delayTime		= 0
	for i, currentView in ipairs(WhitePiecesTable) do
		delayTime		= i * 0.1
		local delayId	= MainWindow:setDelayEvent(delayTime, "DelayStartTenEffect", i)
		table.insert(TransIds, delayId)
	end
end

function DelayStartTenEffect( ft, c, ud )
	local currentView 	= WhitePiecesTable[ud]
	local TransIds1		= nil
	local TransIds2		= nil
	targetView 			= RewardViewTable[PosList[ud]]
	if targetView ~= nil then
		targetPosX		= RightPartView:getX() + RewardView:getX() + targetView:getX()
		targetPosY		= RightPartView:getY() + RewardView:getY() + targetView:getY()
		TransIds1		= WhitePieceView:setValueTrans(currentView:getX(), targetPosX - WhitePieceView:getX(), TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "GoToTenEffectTrans3", "", ud)
		TransIds2		= WhitePieceView:setValueTrans(currentView:getY(), targetPosY - WhitePieceView:getY(), TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "GoToTenEffectTrans4", "AfterTenEffectTrans2", ud)
		table.insert(TransIds, TransIds1)
		table.insert(TransIds, TransIds2)
	end
end

function GoToTenEffectTrans3( ft, c, ud )
	WhitePiecesTable[ud]:setX(c)
end

function GoToTenEffectTrans4( ft, c, ud )
	WhitePiecesTable[ud]:setY(c)
end

function AfterTenEffectTrans2( ft, c, ud )
	--WhitePiecesTable[ud]:setY(c)
	if ud == 10 then
		AfterScaleTrans()
	end
end

function OnGotoExchange( self )
	ExchangeMode = true
	ExchangeView:setHide(false)
	DescriptionInfo:setHide(false)
	ExchangeButton:setHide(true)
	RuleButton:setHide(true)
	PointsInfo:setText(GetMultiLang2("ml_WeichiGameWindow&&my_points",1,GamePoint))
	ConfigExchangeList()
end

function ConfigExchangeList()
	if HasExchangeRendered == true then
		return
	end
    ExchangeItemWidth  	 	= 571
    ExchangeItemHeight 	 	= 144
    ExchangeItemPosY    	= 0
    ExchangeGapY        	= 5
    HasExchangeRendered 	= true
    local exchangeItems 	= ActivityConfigData.rewards.exchange
    for i, currentItem in ipairs(exchangeItems) do
    	RenderExchangeItemView(currentItem, i)
        ExchangeItemPosY 	= ExchangeItemPosY + ExchangeItemHeight + ExchangeGapY
    end
    ExchangeList:setSize(ExchangeList:getWidth(), ExchangeList:getHeight())
end

function RenderExchangeItemView( exchangeItem, index )
	local itemId 		= exchangeItem[1]
	local itemCout		= exchangeItem[2]
	local costPoints	= exchangeItem[3]
	local needVipLevel	= exchangeItem[4]
	local baseView 		= AddView( ExchangeList, index, 0, ExchangeItemPosY, ExchangeItemWidth, ExchangeItemHeight, false, false )
    AddImageView( baseView, "bg", 0, 0, ExchangeItemWidth, ExchangeItemHeight, false, false, false, "png/arena/repu_excg_block.png")
    AddImageView( baseView, "itemBg", 20, 30, 83, 83, false, false, false, "png/ui/frames/item_bg.png")
    AddImageView( baseView, "itemIcon", 25, 35, 72, 72, false, false, false, GetItemImageByID(itemId))
    AddLabelView( baseView, "name", 135, 20, 80, 20, AlignLeft, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, GetItemBaseInfoById(itemId,"name") .. " x " .. itemCout)
    AddLabelView( baseView, "needPoints", 135, 60, 100, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_WeichiGameWindow&&need_points",1,costPoints))
    local vipInfo 		= AddRichTextView( baseView, "needVIP", 135, 90, 100, 26, false, "Default-20", 20, FONT_COLOR_WHITE, false,"")
    vipInfo:rtClear()
    vipInfo:rtAppendText( GetMultiLang("ml_SelectBattleWindow&&need"), "Default-20", 20, FONT_COLOR_WHITE )
    vipInfo:rtAppendText( " VIP" .. needVipLevel, "Default-20", 20, FONT_COLOR_YELLOW )

    local exchangeTipButton = AddButtonView( baseView, itemId, 20, 30, 83, 83, "OnExchangedTipClicked", "", 10, ffffff, false,nil,nil,nil,1)
    exchangeTipButton:setDefaultClick(false)

    local exchangeButton = AddButtonView( baseView, index, 460, 55, 93, 69, "OnExchangeClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&exchange_btn"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    exchangeButton:setDefaultClick(false)
end

function OnExchangedTipClicked( self )
    local id 		= self:getTag()
    local itemName 	= GetItemBaseInfoById(id, "name")
    local itemDesc	= GetItemBaseInfoById(id, "desc1")
    local iconURL 	= GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, itemName, itemDesc,nil,nil,nil,id)
end

function OnExchangeClicked( self )
	local index 		= tonumber(self:getTag())
	local exchangeItem  = ActivityConfigData.rewards.exchange[index]
	local itemId 		= exchangeItem[1]
	local itemCout		= tonumber(exchangeItem[2])
	local costPoints	= tonumber(exchangeItem[3])
	local needVipLevel	= tonumber(exchangeItem[4])
	if costPoints > GamePoint then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_WeichiGameWindow&&points_not_enough"), nil, nil, OnGoBackButtonPressed,nil)
	elseif needVipLevel > VipLevel then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_GeneralLang&&hint_to_up_viplevel", 1, needVipLevel), nil, nil, OnGotoRecharge,nil)
	else
		MainWindow:setEnable(false)
		local DataTable 		= {}
	    DataTable[1] 			= "Activity.exchangeLotteryPoint"
	    DataTable[2]			= {ActivityID, itemId, itemCout}
	    local paraTableJsonStr  = json4lua_encode( DataTable )
	    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGotExchanged", 1)
	end
end

function OnGotExchanged( event, is )
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData 	= json4lua_decode(dataJson)
        GamePoint 			= CallBackData.point
        PointsInfo:setText(GetMultiLang2("ml_WeichiGameWindow&&my_points",1,GamePoint))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&lotteryPoint", json4lua_encode(GamePoint))
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&exchange_success"),1)
        RefreshWindowStatus()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnCheckRuleInfo( self )
	RuleInfoView:setHide(false)
end

function OnHideRuleInfo( self )
	RuleInfoView:setHide(true)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

















