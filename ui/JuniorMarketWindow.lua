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

ITEM_MARK_TYPE_TE = 1
ITEM_MARK_TYPE_XIN = 2
ITEM_MARK_TYPE_XIAN = 3

BUY_TYPE_SILVER = 1
BUY_TYPE_LIANGSHI = 2
BUY_TYPE_COIN = 3

MessageboxEvent             = -1

LastWindowName          = nil

LeftPartView            = nil 
RightPartView           = nil 
BottomItemView			= nil
LeftPartPositionX       = 0
RightPartPositionX      = 0
BottomPartPositionY     = 0
BottomPartHideY         = 0

GroupInitialized = false

DataInitialized = false			--数据是否初始化完成

LastWindowName = nil
RareItems = {}
CurrentSelectedRareItemId = nil
NormalItems = {}
CurrentSelectedNormalItemIndex = nil
SelectedBgParticleView = nil	--被选中时的动画
ParticleViewOffsexX = 0
ParticleViewOffsetY = 0

LastRefreshTime = 0

ImagesNeedToRetain = {}
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
EFFECT_TYPE_SELECTED = "UI-XZ"

ColorIconUrl = {}
ColorIconUrl[1] = "png/ui/frames/green_arrow.png"
ColorIconUrl[2] = "png/ui/frames/blue_arrow.png"
ColorIconUrl[3] = "png/ui/frames/purple_arrow.png"
ColorIconUrl[4] = "png/ui/frames/orange_arrow.png"
ColorIconUrl[5] = "png/ui/frames/yellow_arrow.png"

CostIconImageUrl = {}
CostIconImageUrl[1] = "png/item/resource/Yin_bi_01_small.png"
CostIconImageUrl[2] = "png/item/resource/Liang_shi_01_small.png"
CostIconImageUrl[3] = "png/item/resource/Yuan_bao_01_small.png"

RareItemBaseViews = {}
RareItemImageViews = {}
RareItemNameViews = {}
RareItemCostViews = {}
RareItemCanBuyCountViews = {}

NormalItemBaseViews = {}
NormalItemImageViews = {}
NormalItemNameViews = {}
NormalItemCostViews = {}
NormalItemCostIconViews = {}
NormalItemCanBuyCountViews = {}
NormalItemSpecialViews = {}
NormalItemSoldOutTfs = {}
NormalItemRedLineImageViews = {}
NormalItemDiscountIconViews = {}
NormalItemDiscountItemCostView = {}

NormalItemSelectView = nil
RareItemSelectView = nil

RareItemOffsetY = 0
RareItemOffsetGapY = 160

CurChannel = ""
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
	RegistRareItemRefreshTimer()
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
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	RetainDynamicImagesNeed()
	if DataInitialized==false then
		NormalItemSelectView = AddView( NormalItemListContainer, "NormalItemSelectView", 42, 42, 82, 83, false, false )
		NormalItemSelectView:setHide( true )
		InitData()
		DataInitialized = true
		UpdateNormalPartView()
	end
	AnimationOnShow()
	EnableTimer( RareItemRefreshTimer )
	UpdateRefreshButtonLabel()
	if CurrentSelectedNormalItemIndex==nil then
		ChangeBottomItemPanel(NormalItemBaseData[1])
		CurrentSelectedNormalItemIndex = 1
	end
	OnNormalItemClicked()
	ClearRookieGuideMask()
	InitializationForAppStoreReview()
end

function InitializationForAppStoreReview()
	if IsForAppStoreReview == true then
		MainWindow_TopRightPanel_RefreshShopButtonBG:setHide(true)
		MainWindow_TopRightPanel_RefreshShopButton:setHide(true)
		MainWindow_TopRightPanel_RefreshShopButtonLabel:setHide(true)
		MainWindow_TopRightPanel_YuanBaoIcon:setHide(true)
	end
end

function RetainStaticImages()
	thisGroup:RetainImage( ColorIconUrl[1] )
	thisGroup:RetainImage( ColorIconUrl[2] )
	thisGroup:RetainImage( ColorIconUrl[3] )
	thisGroup:RetainImage( ColorIconUrl[4] )
	
	thisGroup:RetainImage( CostIconImageUrl[1] )
	thisGroup:RetainImage( CostIconImageUrl[2] )
	thisGroup:RetainImage( CostIconImageUrl[3] )
end

function RetainDynamicImagesNeed()
	if ImagesNeedToRetain~=nil then
		local length = #ImagesNeedToRetain
		for i=1,length do
			thisGroup:RetainDynamicImage( ImagesNeedToRetain[i] )
		end
	end
end

function onHide()
	DisableTimer( RareItemRefreshTimer )
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
	WindowInitialization()
	RetainStaticImages()
	thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    CurChannel = getConfig("channel")
    LeftPartView = MainWindow_TopLeftPanel 
    RightPartView = MainWindow_TopRightPanel 
    BottomItemView = MainWindow_BottomItemPanel
    AnimateOnShowInitialization() 
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&mysteryShopExistTime" )
    local info = json4lua_decode( json )
    RefreshGap = info.value
    TimerInitialization()
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)

end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideAnimationComplete", 0)
end

function OnHideAnimationComplete()
	if WaitingToGoBack == true then
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
		WaitingToGoBack = false
	else
		showWindow( WindowWatingToShow, false)
	end
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
   		XCLOG( "JuniorMarketWindow receive logout")		
		NormalItemBaseViews = nil
		NormalItemImageViews = nil
		NormalItemNameViews = nil
		NormalItemCostViews = nil
		NormalItemCostIconViews = nil
		NormalItemCanBuyCountViews = nil
		NormalItemSpecialViews = nil
		NormalItemSoldOutTfs = nil
		NormalItemRedLineImageViews = nil
		NormalItemDiscountIconViews = nil
		NormalItemDiscountItemCostView = nil
		
		NormalItemBaseViews = {}
		NormalItemImageViews = {}
		NormalItemNameViews = {}
		NormalItemCostViews = {}
		NormalItemCostIconViews = {}
		NormalItemCanBuyCountViews = {}
		NormalItemSpecialViews = {}
		NormalItemSoldOutTfs = {}
		NormalItemRedLineImageViews = {}
		NormalItemDiscountIconViews = {}
		NormalItemDiscountItemCostView = {}
		
		DataInitialized=false
		
		CurrentSelectedNormalItemIndex=nil 
		CurrentSelectedRareItemId=nil
		
		DeleteAllDynamicViews()
		
		ImagesNeedToRetain = nil
		ImagesNeedToRetain = {}
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end  

function WindowInitialization()
	InitViews()
end

function InitData()
	XCLOG( "Init Item Data Complete")
    InitItemBaseData()
    XCLOG( "Init Item Base Data Complete")
end

function InitViews()
--	RareItemContainer = MainWindow_TopRightPanel_RarePart

	NormalItemListContainer = MainWindow_TopRightPanel_NormalPart
	CountDownTf = MainWindow_TopRightPanel_CountDownView_CountDownTf
	BottomEquipView = MainWindow_BottomEquipPanel
    BottomItemView = MainWindow_BottomItemPanel
    EquipBtn = MainWindow_BottomEquipPanel_EquipBtn
    
    CheckBuyNumView = MainWindow_CheckBuyNumView

    ShopPagesView = MainWindow_CenterPart_ShopPagesView
    SlideItem = MainWindow_CheckBuyNumView_SlideItem
    SlideStripC = MainWindow_CheckBuyNumView_SlideStripC
    SlideStripL = MainWindow_CheckBuyNumView_SlideStripL
    SlideBgR = MainWindow_CheckBuyNumView_SlideBgR

    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    BuyNum = MainWindow_CheckBuyNumView_BuyNum
    CostNum = MainWindow_CheckBuyNumView_CostNum
    CostIcon = MainWindow_CheckBuyNumView_CostIcon

    OkLabel = MainWindow_CheckBuyNumView_OkLabel
    CancleLabel = MainWindow_CheckBuyNumView_CancleLabel

    OkLabel:setEnable(false)
    CancleLabel:setEnable(false)
    CostNumX = CostNum:getX()
    CheckBuyNumView:setHide(true)

    MainWindow_BottomEquipPanel_AvailableLevelTitle:setText( GetMultiLang("ml_JuniorMarketWindow&&available_level_title") )
    MainWindow_BottomEquipPanel_CountTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&type") )
    MainWindow_BottomEquipPanel_PriceTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&sell_title") )
    MainWindow_TopLeftPanel_Title:setText( GetMultiLang("ml_HeroFullInfoWindow&&window_title"))

    MainWindow_CheckBuyNumView_Info1:setText( GetMultiLang("ml_AllianceShopWindow&&info1") )
    MainWindow_CheckBuyNumView_BuyNumTitle:setText( GetMultiLang("ml_AllianceShopWindow&&buy_num_title") )
    MainWindow_CheckBuyNumView_CostNumTitle:setText( GetMultiLang("ml_AllianceShopWindow&&cost_num_title") )
    MainWindow_CheckBuyNumView_OkLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )
    MainWindow_CheckBuyNumView_CancleLabel:setText( GetMultiLang("ml_GeneralLang&&cancel") )
end

function InitItemBaseData()
    UpdateNormalItemData()
end

function UpdateNormalItemData()
	local jsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&item_shop")
	local itemShopData = nil
	if jsonStr~=nil then
		XCLOG( "Current Item Shop String is " .. jsonStr )
		itemShopData = json4lua_decode( jsonStr )
	else
		local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up")
		ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", OnCloseTipWindowConfireCallback, "", false)
		return
	end
	LastRefreshTime = itemShopData.refreshTime
	if itemShopData.item1==nil then
		XCLOG("UpdateNormalItemData .........")
		local contentInfo = GetMultiLang("ml_JuniorMarketWindow&&exist_time_end_up")
		ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", OnCloseTipWindowConfireCallback, "", false)
    	return
	end
	XCLOG("UpdateNormalItemData ......... 2")
    NormalItemBaseData = nil
    NormalItemBaseData = {}
    local tmpItemXMLInfo = nil
    local tmpShopItemXMLInfo = nil
    local tmpItemId = nil
	local keyPrefix = "item"
	local tmpKey = nil
    for i=1, 8 do
    	tmpKey = keyPrefix .. i
    	tmpItemId = tostring( itemShopData[tmpKey].itemId )
    	XCLOG( "tmpItemId : " .. tmpItemId )
    	jsonStr = DataCenterGetUserArchiveObjectString( "item_shop&&" .. tmpItemId )
    	XCLOG( "itemShop Json : " .. jsonStr )
    	tmpShopItemXMLInfo = json4lua_decode ( jsonStr )
    	jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. tmpItemId)
    	XCLOG( "itemBase Json : " .. jsonStr )
    	tmpItemXMLInfo = json4lua_decode( jsonStr )
    	NormalItemBaseData[i] = tmpItemXMLInfo;
    	NormalItemBaseData[i].sortId = tmpShopItemXMLInfo.sortId;
    	NormalItemBaseData[i].price = tmpShopItemXMLInfo.price;
    	NormalItemBaseData[i].requireLevel = tmpShopItemXMLInfo.requireLevel;
    	NormalItemBaseData[i].requireVipLevel = tmpShopItemXMLInfo.requireVipLevel;
    	NormalItemBaseData[i].buyLimit = tmpShopItemXMLInfo.buyLimit;
    	NormalItemBaseData[i].markType = tmpShopItemXMLInfo.markType;
    	NormalItemBaseData[i].buyTip = tmpShopItemXMLInfo.buyTip
    	NormalItemBaseData[i].buyType = tmpShopItemXMLInfo.buyType
    	NormalItemBaseData[i].count = tonumber(itemShopData[tmpKey].count)
    end
    XCLOG( "NormalItemBaseData length : " .. #NormalItemBaseData )
end

function UpdateSingleItemView( itemType, itemIndex )
	itemInfo = NormalItemBaseData[itemIndex]
	XCLOG( "Normal Item Info Waiting to update is " .. json4lua_encode( itemInfo ) )
	if itemInfo==nil then
		return
	end
	
	local itemImageSrc = ITEM_TYPE_TO_RES_PATH[itemInfo.type] .. itemInfo.icon
	thisGroup:RetainDynamicImage( itemImageSrc )
	table.insert( ImagesNeedToRetain, itemImageSrc )
	NormalItemImageViews[itemIndex]:setImage( itemImageSrc )
	if IsYNPlatformChannel() then
		NormalItemNameViews[itemIndex]:rtClear()
		NormalItemNameViews[itemIndex]:rtAppendText( itemInfo.name ,"Default-20",20,"FFFFFFFF" )
	else
		NormalItemNameViews[itemIndex]:setText(itemInfo.name )
	end
	NormalItemCostViews[itemIndex]:setText( itemInfo.price*itemInfo.count )
	NormalItemCostIconViews[itemIndex]:setImage( CostIconImageUrl[itemInfo.buyType] )
	XCLOG( "markType : " .. itemInfo.markType )
--	local buyedNum = GetBuyedNum(itemIndex)
	NormalItemCanBuyCountViews[itemIndex]:setText( "x".. (itemInfo.count) )
	if itemInfo.count<=0 then
		if NormalItemSoldOutTfs[itemIndex]==nil then
			NormalItemSoldOutTfs[itemIndex] = AddLabelView( NormalItemBaseViews[itemIndex], "soldOutTf", 0, 35, 86, 30, AlignCenter, "Default-24", 24, ffffffff, false, GetMultiLang( "ml_JuniorMarketWindow&&sold_out_tip") )
		end
		NormalItemSoldOutTfs[itemIndex]:setHide( false)
--		NormalItemBaseViews[itemIndex]:enableBrightnessDecay(0.4)
	else
		if NormalItemSoldOutTfs[itemIndex]~=nil then
			NormalItemSoldOutTfs[itemIndex]:setHide( true )
		end
--		NormalItemBaseViews[itemIndex]:enableBrightnessDecay( 1 )
	end
	
end

function UpdateNormalPartView()
	if NormalItemBaseData==nil then
		do return end
	end
--	NormalItems
	local gapW = 40
	local gapH = 21
	local itemWidth = 86
	local itemHeight = 141
	local startX = ( NormalItemListContainer:getWidth() - (itemWidth*4+gapW*3) )/2
	XCLOG( "startX : " .. startX )
	local startY = 2
	local itemAmount = #NormalItemBaseData
	local currentX = startX
	local currentY = startY
	local i = 1
    NormalItemViews = nil
	NormalItemViews = {}
	XCLOG( "Normal Item amount is ： " .. itemAmount )
	local NormalItemBaseViewsLength = #NormalItemBaseViews
	XCLOG( "NormalItemBaseView length is " .. NormalItemBaseViewsLength )
	while i<=itemAmount do
		XCLOG( "Now I is : " .. i)
		for m=1,4 do
--			NormalItemViews[i] = AddItem( NormalItemListContainer, i, currentX, currentY,"NormalItem" );
			if NormalItemBaseViews[i]==nil then
				AddItem( NormalItemListContainer, i, currentX, currentY,"NormalItem" );
			else
				UpdateSingleItemView( "NormalItem", i )
			end
			i = i + 1;
			currentX = currentX + itemWidth + gapW;
		end
		currentX = startX;
		currentY = currentY + itemHeight + gapH;
	end
end

function DeleteAllDynamicViews()
	--删除原有的动态添加的显示对象
--	RareItemContainer:deleteAllSubView()
	NormalItemListContainer:deleteAllSubView()
end

RareItemRefreshTimer = nil				
CurrentEnergy = 0
function RegistRareItemRefreshTimer()
	RareItemRefreshTimer = RegistTimerEvent( 1, UpdateItemRefreshStatus, nil )
end

function UpdateItemRefreshStatus()
	local CurrentTime = DataCenterGetServerTime()

	XCLOG("CurrentTime ..... " .. tostring(CurrentTime))
	XCLOG("LastRefreshTime ..... " .. tostring(LastRefreshTime))
	XCLOG("RefreshGap ..... " .. tostring(RefreshGap))

	if (CurrentTime-LastRefreshTime)>RefreshGap then
		local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up") 
		ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", OnCloseTipWindowConfireCallback, "", false)
	else
		CountDownTf:setText( FormatDuration( RefreshGap-(CurrentTime-LastRefreshTime)) )
	end
end

function OnCloseTipWindowConfireCallback()
	DataInitialized = false
	sendEvent( EVENT_HIDE_JUNIOR_MARKET_BUTTON, nil, "HomeWindow" )
	showWindow( "HomeWindow" , false,false)
end

function UpdateRefreshButtonLabel()
	local refreshCost = GetRefreshCost()
	MainWindow_TopRightPanel_RefreshShopButtonLabel:setText( GetMultiLang2( "ml_JuniorMarketWindow&&refresh_button",1, refreshCost ) )
end

function OnRefreshShopButtonPressed( self )
	--判断元宝是否足够
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&coin" )
	local currCoinAmount = json4lua_decode( json )
	local refreshCost = GetRefreshCost()
	if currCoinAmount<refreshCost then
		local content = GetMultiLang( "ml_GeneralLang&&coins_not_enough_go_to_recharge")
		ShowMessage(MainWindow, "tip", nil, content, nil, nil, OnCoinNotEnoughTipConfirm, nil, false)
	else
		sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil, "MessageLayer" )
		RequestNewItem()
	end
end

function RequestNewItem()
	local refreshCost = GetRefreshCost()
	local DataTable = {}
	DataTable[1] = "Item.refreshMysteryShop"
	DataTable[2] = {refreshCost}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestNewItemComplete", 1)
end

function GetRefreshCost()
	local refreshMysteryShopMod1 = GetGlobalSettingsValueByKey( "refreshMysteryShopMod1" )
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&item_shop&&refreshCount" )
	refreshCount = json4lua_decode( json )

	local freeCount = GetGlobalSettingsValueByKey("MysteryShopFreeCount")
	local cost = 0
	if refreshCount >= freeCount then
		local addNum = math.floor((refreshCount-freeCount) / 2)
    	cost = tonumber(refreshMysteryShopMod1) * (math.pow(2, addNum))
	else
		cost = 0
	end
	local costMax = GetGlobalSettingsValueByKey( "RefreshMysteryShopCostMax" )
	if cost >= costMax then
		cost = costMax
	end
	return cost
end

function OnRequestNewItemComplete( event, is)
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	if errorCode~=0 then
		sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil, "MessageLayer" )
		ShowErrorCodeMessage( errorCode )
		return
	end
	local itemShopInfo = json4lua_decode( dataStr )
	DataCenterUpdateUserArchiveObject( "UserArchive&&item_shop", json4lua_encode( itemShopInfo.item_shop) )
	XCLOG( "New Rare Item Info : " .. dataStr )
	
	UpdateNormalItemData()
	UpdateNormalPartView()
	UpdateRefreshButtonLabel()
	RefreshBottomPanel()
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil, "MessageLayer" )
end

function AddItem( container, itemIndex, offsetX, offsetY, itemType )
	itemInfo = NormalItemBaseData[itemIndex]
	clickFuncName = "OnNormalItemClicked"
	if itemInfo==nil then
		return
	end
	local fontType = "Default-20";
	local fontSize = 20;
	local costFontType = "Default-22";
	local costFontSize = 22;
	local baseView = AddView( container, itemType .. itemIndex, offsetX, offsetY, 86, 141, false, false)
	AddImageView( baseView, "bg", 1, 0, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
	local itemImageView = AddImageView( baseView, "itemImage", 5, 5, 72, 72, false, false, false, ITEM_TYPE_TO_RES_PATH[itemInfo.type] .. itemInfo.icon ,true)
	table.insert( ImagesNeedToRetain , ITEM_TYPE_TO_RES_PATH[itemInfo.type] .. itemInfo.icon )
	local itemNameView = nil
	if IsYNPlatformChannel() then
		itemNameView = AddRichTextView( baseView, "itemName", -20, 65, 120, 50, true, fontType, fontSize, "ffffffff", false, itemInfo.name )
	else
		itemNameView = AddLabelView( baseView, "itemName", -7, 91, 100, 20, AlignCenter, fontType, fontSize, ffffffff, false, itemInfo.name )	
	end
	
	XCLOG( "buyType : " .. itemInfo.buyType )
	XCLOG( "CostIconImageUrl : " .. CostIconImageUrl[ itemInfo.buyType ])
	local costIconView = AddImageView( baseView, "coinIcon", 60, 115, 23, 23, false, false, false, CostIconImageUrl[ itemInfo.buyType ] )
	
	local itemCostView = AddLabelView( baseView, "itemCost", 0, 118, 60, 20, AlignCenter, costFontType, costFontSize, ffffffff, false, itemInfo.price * itemInfo.count )
	local tmpButtonView = AddButtonView(baseView, itemIndex, 0, 0, 86, 141, clickFuncName, "", 20, ffffffff, false, "", "", "", 0)
	tmpButtonView:setDefaultClick(false)
	
	local soldOutTf = nil
	if itemInfo.count<=0 then
--		baseView:enableBrightnessDecay(0.4)
		soldOutTf = AddLabelView( baseView, "soldOutTf", 0, 35, 86, 30, AlignCenter, "Default-24", 24, ffffffff, false, GetMultiLang( "ml_JuniorMarketWindow&&sold_out_tip") )
	end
		
--	local specialIconView = nil
--	local canBuyCountView = nil
	XCLOG( "markType : " .. itemInfo.markType)
--	if itemInfo.markType==ITEM_MARK_TYPE_XIAN then
--		local buyedNum = GetBuyedNum( itemIndex, itemType )
--		specialIconView = AddImageView( baseView, "specialIcon", 0, 0, 30, 30, false, false, false, "png/ui/words/word_xian.png")
	local canBuyCountView = AddLabelView( baseView, "itemCanBuy", 40, 2, 40, 20, AlignRight, fontType, fontSize, ffffffff, false, "x".. (itemInfo.count))
--	end
		
	NormalItemBaseViews[itemIndex] = baseView
	NormalItemImageViews[itemIndex] = itemImageView
	NormalItemNameViews[itemIndex] = itemNameView
	NormalItemCostViews[itemIndex] = itemCostView
	NormalItemCostIconViews[itemIndex] = costIconView
	NormalItemSoldOutTfs[ itemIndex ] = soldOutTf 
--	if specialIconView~=nil then
--		NormalItemSpecialViews[itemIndex] = specialIconView
		NormalItemCanBuyCountViews[itemIndex] = canBuyCountView
--	end
	XCLOG( "itemInfo.id : " .. itemInfo.id )
end

function ChangeBottomEquipPanel(item)
	XCLOG( "Enter ChangeBottomEquipPanel")
	XCLOG( json4lua_encode(item) )
	BottomEquipView:setHide(false)
	
	ItemNameLabel = MainWindow_BottomEquipPanel_ItemName
	QiangHuaLevelLabel = MainWindow_BottomEquipPanel_QiangHuaLevel
	ItemImage = MainWindow_BottomEquipPanel_ItemImage
    QiangHuaLevel = MainWindow_BottomEquipPanel_QiangHuaLevel
    ColorArrowView = MainWindow_BottomEquipPanel_ColorArrowView
    ItemUsage = MainWindow_BottomEquipPanel_ItemUsage
    ItemInfoLabel = MainWindow_BottomEquipPanel_ItemInfo
    json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. item.id)
    local tempBattleEquipData = json4lua_decode( json )
    
    json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment" .. item.id)

	ItemNameLabel:setText(item.name)
	ItemUsage:setText( item.desc1)
	ItemImage:setImage( ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon)
	ItemInfoLabel:setText(item.desc2)
	
    ColorArrowView:deleteAllSubView()
    AddImageView( ColorArrowView, "icon", 0, 0, 132, 42, false, false, false, ColorIconUrl[item.color])

	BottomItemView:setHide(true)
end


function ChangeBottomItemPanel(item)
	XCLOG( "Enter ChangeBottomItemPanel")
	XCLOG( json4lua_encode(item) )
	
	BottomItemView:setHide(false)
		
	ItemNameLabel = MainWindow_BottomItemPanel_ItemName
	ItemImage = MainWindow_BottomItemPanel_ItemImage
    ItemUsage = MainWindow_BottomItemPanel_ItemUsage
    ItemInfoLabel = MainWindow_BottomItemPanel_ItemInfo
	
	ItemNameLabel:setText( item.name)
	ItemImage:setImage( ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon )
	ItemUsage:setText( item.buyTip)
	
	ItemInfoLabel:rtClear()
    ItemInfoLabel:rtAppendText(item.desc1, "Default-20", 20, "FFFFFFFF")

end 

-- *************************************************
-- onEvent Functions
-- *************************************************
WaitingToGoBack = false
function OnGoBackButtonPressed( self )
	if LastWindowName == nil then
		LastWindowName = "HomeWindow"
	end
	AnimationOnHide()
    WaitingToGoBack = true
    XCLOG("########## LastWindowName: " .. LastWindowName)
    thisGroup:ReleaseAllDynamicImage()
end

WindowWatingToShow = nil 
function  OnBackToHomeButtonPressed( self )
	AnimationOnHide()
	WindowWatingToShow = "HomeWindow"
end

function OnGoToBagButtonPressed( self )
	AnimationOnHide()
	WindowWatingToShow = "BagWindow"
end

function OnNormalItemClicked(s)
	-- local Index = tonumber(s:getTag())
	-- if Index ~= nil then
	-- 	ChangeBottomItemPanel(NormalItemBaseData[Index])
	-- end
	-- CurrentSelectedId = Index
	-- CurrentSelectedNormalItemIndex = Index
	-- CurrentSelectedRareItemId = nil

	-- --高亮显示
	-- local ItemWidth = 86
	-- local ItemHeight = 86
	-- local parentView = s:getSuper()
	-- if NormalItemSelectView:isHide()==true then
	-- 	NormalItemSelectView:setHide(false)
	-- 	Addeffect(NormalItemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2-2, ItemHeight/2, 1)
 --    end
 --    NormalItemSelectView:setPosition(parentView:getPosition())
 	local Index = nil
	local parentView = nil
	if (s~=nil) then
		Index = tonumber(s:getTag())
		parentView = s:getSuper()
	else
		Index = 1
		parentView = NormalItemBaseViews[Index]
	end

	if Index ~= nil then
		ChangeBottomItemPanel(NormalItemBaseData[Index])
	end
	CurrentSelectedId = Index
	CurrentSelectedNormalItemIndex = Index
	CurrentSelectedRareItemId = nil

	--高亮显示
	local ItemWidth = 86
	local ItemHeight = 86
	if NormalItemSelectView:isHide()==true then	
		NormalItemSelectView:setHide(false)
		Addeffect(NormalItemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2-2, ItemHeight/2, 1)
    end
    NormalItemSelectView:setPosition(parentView:getPosition())
end

function OnBuyButtonPressed( self )
	local tempItemBaseData = nil
	if CurrentSelectedNormalItemIndex~=nil then
		tempItemBaseData = NormalItemBaseData[CurrentSelectedNormalItemIndex]
	end
	
	if tempItemBaseData==nil then	
		return
	end
	CurBuyNum = 1
	if tempItemBaseData.count<=0 then
		local contentInfo = GetMultiLang("ml_JuniorMarketWindow&&overBuyLimit" )
		XCLOG( "contentInfo is " .. contentInfo)
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( contentInfo )
		bos:writeInt( 1 )
		local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
		return 
	end
	
--    if tempItemBaseData.stackLimit==1 or (buyLimit-buyedCount)==1 then
    	XCLOG( "Enter to confirm Buy")
		local langKey = "buyItemCostSilver"
    	if tempItemBaseData.buyType==BUY_TYPE_SILVER then
    		langKey = "buyItemCostSilver"
    	elseif tempItemBaseData.buyType==BUY_TYPE_LIANGSHI then
    		langKey = "buyItemCostLiangshi"
    	elseif tempItemBaseData.buyType==BUY_TYPE_COIN then
    		langKey = "buyItemCostCoin"
    	end
    	XCLOG( "OnBuyButtonPressed langKey : " .. langKey )
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_JuniorMarketWindow&&" .. langKey ,3, tempItemBaseData.price*tempItemBaseData.count, tempItemBaseData.count, tempItemBaseData.name ), 
        		GetMultiLang("ml_JuniorMarketWindow&&buttonConfirm" ), GetMultiLang("ml_JuniorMarketWindow&&buttonCanc" ), RequestBuyItem)
end

function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1.2)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

function ShowDock( ft, c, ud, fc )
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
end

function showWindow( windowName,showBlackScreen,addToStack )
	if addToStack~=true then
		addToStack = false
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( addToStack )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function BuyCancel()
    CheckBuyNumView:setHide(true)
end
-- *************************************************
-- Request Functions
-- *************************************************
function RequestBuyItem()
	XCLOG( "Enter RequestBuyItem 1")
	local tempItemBaseData = nil
	if CurrentSelectedRareItemId~=nil then
		tempItemBaseData = RareItemBaseData[CurrentSelectedRareItemId]
	end
	
	if CurrentSelectedNormalItemIndex~=nil then
		tempItemBaseData = NormalItemBaseData[CurrentSelectedNormalItemIndex]
	end
	
	if tempItemBaseData==nil then
		return
	end
	
	--判断钱是否足够
	XCLOG( "Enter RequestBuyItem 2")
	local json = nil
	XCLOG( "buyType : " .. tempItemBaseData.buyType )
	if tempItemBaseData.buyType==BUY_TYPE_SILVER then
		json =  DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&silver")
	elseif tempItemBaseData.buyType==BUY_TYPE_LIANGSHI then
		json =  DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&soul")
	elseif tempItemBaseData.buyType==BUY_TYPE_COIN then
		json =  DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
	end
	
	XCLOG( "Enter RequestBuyItem 3")
	local costAmount = json4lua_decode( json )
	XCLOG( "Enter RequestBuyItem 4")
	if (tempItemBaseData.price*tempItemBaseData.count)> costAmount then
		local langKey = "lack_of_silver"
		local confirmCallBackFuncName = "" 
		XCLOG( "Enter RequestBuyItem 5")
		if tempItemBaseData.buyType==BUY_TYPE_SILVER then
			langKey = "lack_of_silver"
		elseif tempItemBaseData.buyType==BUY_TYPE_LIANGSHI then
			langKey = "food_not_enough"
		elseif tempItemBaseData.buyType==BUY_TYPE_COIN then
			langKey = "coins_not_enough_go_to_recharge"
			confirmCallBackFuncName = "OnCoinNotEnoughTipConfirm"
		end
		XCLOG( " confirmCallBackFuncName : " .. confirmCallBackFuncName )
		local content = GetMultiLang( "ml_GeneralLang&&" .. langKey)
		if tempItemBaseData.buyType==BUY_TYPE_COIN then
			ShowMessage(MainWindow, "tip", nil, content, nil, nil, OnCoinNotEnoughTipConfirm, nil, true)
		else
			ShowMessage(MainWindow, "tip", nil, content, nil, nil, nil, nil, true)
		end
		
		return
	end
	
	--判断背包是否已满
    if (GetCanPushNum() <= 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_GeneralLang&&bag_full_hint"), nil, nil, OnBagFullTipConfirm, nil, false)
        return
    end


    local DataTable = {}
    DataTable[1] = "Item.buyItem"
    DataTable[2] = {tempItemBaseData.id, tempItemBaseData.count,0,CurrentSelectedNormalItemIndex}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBuyItemComplete", 1)
end

function OnCoinNotEnoughTipConfirm()
	showWindow( "RechargeWindow", false ,true )
end

--包裹已满提示面板，点击确定的回调函数
function OnBagFullTipConfirm()
	showWindow( "BagWindow" , true )
end

function OnRequestBuyItemComplete(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

	if ec~=0 then
		ShowErrorCodeMessage( ec )
		return
	end
    XCLOG( "str : " .. str )
    if (ec == 0) then
        if str~=nil then
        	local tmpInfo = json4lua_decode( str )
	        local itemShopInfo = tmpInfo.item_shop
	        local json = json4lua_encode( itemShopInfo )
	        DataCenterUpdateUserArchiveObject( "UserArchive&&item_shop", json )
        end
		if CurrentSelectedNormalItemIndex~=nil then
			UpdateNormalItemData()
			UpdateNormalPartView()
		end
		
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceShopWindow&&buy_success_tip"), nil, nil, nil, nil, false)
        XCLOG( "Buy End " )
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceShopWindow&&buy_failed_tip"), nil, nil, nil, nil, false)
    end

    CheckBuyNumView:setHide(true)
end

function RefreshBottomPanel()
    local tempItemBaseData = nil
	if CurrentSelectedRareItemId~=nil then
		tempItemBaseData = RareItemBaseData[CurrentSelectedRareItemId]
	end
	
	if CurrentSelectedNormalItemIndex~=nil then
		tempItemBaseData = NormalItemBaseData[CurrentSelectedNormalItemIndex]
	end 

    if (tempItemBaseData.type == 1) then
        ChangeBottomEquipPanel(tempItemBaseData)
    else
        ChangeBottomItemPanel(tempItemBaseData)
    end
end

--针对限购物品，获取已经购买的数量
function GetBuyedNum( itemIndex , itemType)
    local buyedCount = 0
	XCLOG( "Enter GetBuyedNum")
	if itemIndex==nil then
--		if CurrentSelectedRareItemId~=nil then
--			itemId = CurrentSelectedRareItemId
--			itemType = "RareItem"
--		else
			itemIndex = CurrentSelectedNormalItemIndex
--			itemType = "NormalItem"
--		end
	end
	XCLOG( "GetBuyedNum itemIndex : " .. itemIndex )
    local tmpItemData = NormalItemBaseData[itemIndex]
    local buyedCount = tmpItemData.buyedCount
    XCLOG( "buyed count : " .. buyedCount )
    return buyedCount
end

function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = nil
    if jsonStr~=nil then
    	bagItems = json4lua_decode( jsonStr )
    end
    if (bagItems == nil) then
        bagItems = {}
    end


    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    local bagEquipments = nil
    if jsonStr~=nil then
    	bagEquipments = json4lua_decode( jsonStr )
    end
    if (bagEquipments == nil) then
        bagEquipments = {}
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    local playerInfo = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
    local bagCapacity = json4lua_decode( jsonStr )
    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
    local bagAddNumPreLevel = json4lua_decode( jsonStr )

    local bagMaxNum = bagCapacity.value + bagAddNumPreLevel.value * playerInfo.bagLevel
    local bagCurNum = 0
    for key, value in pairs (bagItems) do
        bagCurNum = bagCurNum + 1
    end

    XCLOG("bagCurItemNum __" .. bagCurNum)

    for key, value in pairs (bagEquipments) do
XCLOG("value.ownerId ___ " .. value.ownerId)
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end


    XCLOG("bagCurTotalNum __" .. bagCurNum)
    XCLOG("bagMaxNum __" .. bagMaxNum)

    local canPushNum = bagMaxNum - bagCurNum

    return canPushNum
end
-- *************************************************
-- 控制购买数量的方法
-- *************************************************
function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)

    local curW = value - SlideStripCX
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    CostNum:setText(CurBuyNum * CurItemCost)

    local TextW = CostNum:checkLabelStrWidth(CurBuyNum * CurItemCost)
    local iconTargetX = CostNumX + TextW + 4
    CostIcon:setX(iconTargetX)

    SlideItemX = value
end

function OnSlideSpeedValueSlider(button, value, startX)
    XCLOG("value ... " .. value)
    XCLOG("startX ... " .. startX)

    if (startX <= SlideItemX-30 or startX >= (SlideItemX + SlideItemW) + 30) then
        return
    end

    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end


    if tmpValue2 < SlideStripMinX + 45 then
        tmpValue2 = SlideStripMinX + 45

    elseif tmpValue2 > SlideStripMaxX + 45 then
        tmpValue2 = SlideStripMaxX + 45
    end


    UpdateSpeedValue(tmpValue2 - 45)
end






















