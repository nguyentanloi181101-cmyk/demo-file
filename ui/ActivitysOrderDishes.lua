-- *************************************************
-- 点菜功能
-- *************************************************

HasRefreshed = false
DishesBaseView = nil
OrderDishesRewardsView = nil
DishesViewTable = nil
RewardViewTable = nil
RewardIds = nil
OrderedRewards = nil
OrderCount = 0
RefreshButton = nil
ActivityCardItem = nil
OrderPostion = nil
OrderRewardView = nil
DrawedRewardID = nil
NeedOrderCostValue = nil
OrderDishesTipInfo = nil
OrderDishesActions = nil
RefreshOrderDishesIcon = nil
RefreshDishesIconShowTransID = nil
RefreshDishesIconHideTransID = nil
OrderDishesTipBg = nil
rewardBg = "png/ui/windows/ActivitysWindow/OrderDishes/reward_bg.png"

DishesPositions = {}
DishesPositions[1] = {}
DishesPositions[1].x = 49
DishesPositions[1].y = 127

DishesPositions[2] = {}
DishesPositions[2].x = 194
DishesPositions[2].y = 157

DishesPositions[3] = {}
DishesPositions[3].x = 337
DishesPositions[3].y = 127

DishesPositions[4] = {}
DishesPositions[4].x = 49
DishesPositions[4].y = 287

DishesPositions[5] = {}
DishesPositions[5].x = 194
DishesPositions[5].y = 317

DishesPositions[6] = {}
DishesPositions[6].x = 337
DishesPositions[6].y = 287

DishesPositions[7] = {}
DishesPositions[7].x = 49
DishesPositions[7].y = 447

DishesPositions[8] = {}
DishesPositions[8].x = 194
DishesPositions[8].y = 477

DishesPositions[9] = {}
DishesPositions[9].x = 337
DishesPositions[9].y = 447

function ShowOrderDishesPage(currentPageView)
    InitOrderDishesData()
    ConfigRewardData()
    if currentPageView ~= nil then
        DishesBaseView = currentPageView
    end
    if HasPagesRendered == false then
        ConfigRewardJsonData()
        ConfigDishesBG()
    end
    ConfigDishesList()
    RefreshOrderDishesTipInfo()
    if OrderCount == 0 and HasRefreshed == false then
        DishesBaseView:deleteSubView("refreshOrderDishesIcon")
        DishesBaseView:deleteSubView("startRefresh")
        OrderDishesTipBg:setHide(true)
        OrderDishesTipInfo:setHide(true)
        RefreshOrderDishesIcon = AddImageView( DishesBaseView, "refreshOrderDishesIcon", 100, 330, 330, 48, false, false, false, "png/ui/windows/ActivitysWindow/OrderDishes/start_refresh_icon.png")
        RefreshDishesIconHideTrans()
        RefreshButton = AddButtonView( DishesBaseView, "startRefresh", 0, 0, 640, 648, "onStartOrderDishes", "", 10, "", false)
        RefreshButton:setDefaultClick(false)
    end
    RefreshOrderDishesActions()
end

function ConfigDishesBG()
    local pageBg = AddImageView( DishesBaseView, "pageBg", 18, 10, 447, 498, false, false, false, "png/ui/windows/ActivitysWindow/OrderDishes/order_dishes_bg.png")
    local profileImage = AddImageView( DishesBaseView, "profileImage", 320, 230, 403, 384, false, false, false, "png/role/" .. RoleResIDFilter("menggu2") .. "/portrait/1.png")
    AddImageView( DishesBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( DishesBaseView, "des", 504, 530, 119, 23, false, false, false, "png/ui/windows/ActivitysWindow/OrderDishes/role_des.png")
    AddImageView( DishesBaseView, "name", 469, 558, 98, 29, false, false, false, "png/ui/windows/ActivitysWindow/OrderDishes/role_name.png")
    OrderDishesRewardsView = AddView( DishesBaseView, "OrderDishesRewardsView", 0, 0, 640, 648, false, false )
    OrderDishesTipBg = AddImageView( DishesBaseView, "tipBg", 363, 81, 257, 161, false, false, false, "png/ui/windows/ActivitysWindow/tip_bg.png")
    OrderDishesTipInfo = AddRichTextView( DishesBaseView, "tipInfo", 380, 85, 230, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    OrderDishesTipBg:setEnable(false)
    OrderDishesTipInfo:setEnable(false)
end

function ConfigDishesList()
    for i=1, 9  do
        RenderDishes(i)
    end
    RefreshCostLabel()
end

function RefreshDishesIconHideTrans()
    RefreshDishesIconShowTransID = RefreshOrderDishesIcon:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 0.4, 0, "", "RefreshDishesIconGoToHideTrans", "RefreshDishesIconShowTrans", 0)
end
function RefreshDishesIconGoToHideTrans(ft, c, ud)
	RefreshOrderDishesIcon:setAlpha(c)
end
function RefreshDishesIconShowTrans()
	RefreshDishesIconHideTransID = RefreshOrderDishesIcon:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "RefreshDishesIconGoToShowTrans", "RefreshDishesIconHideTrans", 0)
end
function RefreshDishesIconGoToShowTrans(ft, c, ud)
	RefreshOrderDishesIcon:setAlpha(c)
end

function InitOrderDishesData()
    OrderDishesActions = 0
    OrderCount = 0
    DishesViewTable = {}
    RewardViewTable = {}
    MainWindow:setEnable(true)
end

function ConfigRewardData()
    RewardIds = ActivityData.data.drawcard.cards
    table.sort(RewardIds, SortDishesRewards)
    OrderedRewards = ActivityData.data.drawcard.viewed
    for key in pairs(OrderedRewards) do
        if OrderedRewards[key] ~= 0 then
            OrderCount = OrderCount + 1
        end
    end
end

function SortDishesRewards(a,b)
    local a1ID = tonumber(string.sub(a, 3, 3))
    local b1ID = tonumber(string.sub(b, 3, 3))
    local a2ID = tonumber(string.sub(a, 4, 4))
    local b2ID = tonumber(string.sub(b, 4, 4))
    return (a1ID + a2ID) > (b1ID + b2ID)
end

function ConfigRewardJsonData()
    local ActivityCardItemJson = DataCenterGetUserArchiveObjectString("activity_carditem")
    ActivityCardItem = json4lua_decode(ActivityCardItemJson)
end

function RenderDishes(index)
    local dishesImage = "png/ui/windows/ActivitysWindow/OrderDishes/dishes_" .. index .. ".png"
    local dishView = nil
    local rewardView = nil
    local rewardItemInfo = nil
    local itemInfo = nil
    local itemCount = 0
    local key = tostring(index)
    if OrderCount == 0 and HasRefreshed == false then
        dishView = AddView( OrderDishesRewardsView, "dishView", DishesPositions[5].x, DishesPositions[5].y, 129, 148, false, false )
        AddImageView( dishView, "dishes", 0, 0, 129, 148, false, false, false, dishesImage,true)
        table.insert(DishesViewTable, dishView)
        local orderDishesBtn1 = AddButtonView( dishView, key, 0, 0, 129, 148, "onOrderDishes", "", 10, "", false)
        orderDishesBtn1:setDefaultClick(false)
        OrderDishesActions = OrderDishesActions + 1

        rewardView = AddView( OrderDishesRewardsView, "rewardView", DishesPositions[index].x, DishesPositions[index].y, 129, 148, false, false )
        AddImageView( rewardView, "rewardBg", 0, 0, 129, 148, false, false, false, rewardBg,true)
        XCLOG("RenderDishes ActivityCardItem .... " .. json4lua_encode(ActivityCardItem))
        XCLOG("RenderDishes RewardIds .... " .. json4lua_encode(RewardIds))
        XCLOG("RenderDishes index .... " .. json4lua_encode(index))
        rewardItemInfo = ActivityCardItem[ tostring(RewardIds[index]) ]
        itemInfo = GetItemBaseById( tostring(rewardItemInfo.itemId) )
        AddImageView( rewardView, "itemIcon", 28, 18, 72, 72, false, false, false, GetItemImageUrl(itemInfo.type, itemInfo.icon),true)
        AddLabelView( rewardView, "count", 0, 17, 105, 22, 1,FONT_TYPE, FONT_SIZE, "ffffffff", false, "x" .. rewardItemInfo.count )
        AddLabelView( rewardView, "name", 0, 100, 129, 22, 2,FONT_TYPE, FONT_SIZE, GetItemColor(itemInfo.color), false, itemInfo.name )
        table.insert(RewardViewTable, rewardView)
        dishView:setRenderScaleX(0)
    else
        if OrderedRewards[key] ~= 0 then
            rewardView = AddView( OrderDishesRewardsView, "rewardView", DishesPositions[index].x, DishesPositions[index].y, 129, 148, false, false )
            AddImageView( rewardView, "rewardBg", 0, 0, 129, 148, false, false, false, rewardBg,true)
            rewardItemInfo = ActivityCardItem[ tostring( OrderedRewards[key] ) ]
            itemInfo = GetItemBaseById( tostring(rewardItemInfo.itemId) )
            AddImageView( rewardView, "itemIcon", 28, 18, 72, 72, false, false, false, GetItemImageUrl(itemInfo.type, itemInfo.icon),true)
            AddLabelView( rewardView, "count", 0, 17, 105, 22, 1,FONT_TYPE, FONT_SIZE, "ffffffff", false, "x" .. rewardItemInfo.count )
            AddLabelView( rewardView, "name", 0, 100, 129, 22, 2,FONT_TYPE, FONT_SIZE, GetItemColor(itemInfo.color), false, itemInfo.name )
            table.insert(RewardViewTable, rewardView)
        else
            dishView = AddView( OrderDishesRewardsView, "dishView", DishesPositions[index].x, DishesPositions[index].y, 129, 148, false, false )
            AddImageView( dishView, "dishes", 0, 0, 129, 148, false, false, false, dishesImage,true)
            local orderDishesBtn2 = AddButtonView( dishView, key, 0, 0, 129, 148, "onOrderDishes", "", 10, "", false)
            orderDishesBtn2:setDefaultClick(false)
            OrderDishesActions = OrderDishesActions + 1
        end
        if dishView ~= nil then
            table.insert(DishesViewTable, dishView)
        else
            table.insert(DishesViewTable, "")
        end
    end

end

function RefreshCostLabel()
    if ChannelID == CHANNEL_ANDROID_SF_185 or ChannelID == CHANNEL_IOS_SF_185 then
        NeedOrderCostValue = OrderCount * 20
    -- ChrisHoo for QINIANBT
    elseif ChannelID == CHANNEL_ANDROID_CN_BTJHQYZ or ChannelID == CHANNEL_APPSTORE_CN_QINIANBT or ChannelID == CHANNEL_ANDROID_CN_QINIANBT  then
    -- ChrisHoo for QINIANBT
        NeedOrderCostValue = OrderCount * 50
    else
        NeedOrderCostValue = OrderCount * 5
    end    
    for i, currentView in ipairs(DishesViewTable) do
        if currentView ~= "" then
            currentView:deleteSubView("costLabelView")
            local costLabelView = AddView( currentView, "costLabelView", 0, 118, 129, 30, false, false )
            AddLabelView( costLabelView, "label", 0, 10, 62, 22, 1,FONT_TYPE, FONT_SIZE, "ffffffff", false, NeedOrderCostValue )
            AddImageView( costLabelView, "yuanbaoIcon", 66, 3, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
            costLabelView:setEnable(false)
        end
    end
end

function RefreshOrderDishesTipInfo()
    OrderDishesTipInfo:rtClear()
    if OrderCount == 0 and HasRefreshed == false then
        OrderDishesTipInfo:rtAppendText(GetMultiLang("ml_ActivitysOrderDishes&&touchToOrder"), FONT_TYPE, FONT_SIZE, "ffffffff", "")
    elseif OrderCount == 0 and HasRefreshed == true then
        OrderDishesTipInfo:rtAppendText(GetMultiLang("ml_ActivitysOrderDishes&&first_order_hint"), FONT_TYPE, FONT_SIZE, "ffffffff", "")
    elseif OrderCount < 9 then
        OrderDishesTipInfo:rtAppendText(GetMultiLang("ml_ActivitysOrderDishes&&order_hint"), FONT_TYPE, FONT_SIZE, "ffffffff", "")
    else
        OrderDishesTipInfo:rtAppendText(GetMultiLang("ml_ActivitysOrderDishes&&order_over_hint"), FONT_TYPE, FONT_SIZE, "ffffffff", "")
    end
end

function onStartOrderDishes()
    cancelViewAnimation(RefreshDishesIconShowTransID)
    cancelViewAnimation(RefreshDishesIconHideTransID)
    RefreshOrderDishesIcon:setHide(true)
    HasRefreshed = true
    RefreshButton:setEnable(false)
    DishesBaseView:setEnable(false)
    for i=1, 9 do
        local currentRewrdView = RewardViewTable[i]
        currentRewrdView:setPositionTrans(currentRewrdView:getX(), currentRewrdView:getY(), DishesPositions[5].x, DishesPositions[5].y, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT,  1, 0, "", "", "AfterRefreshReward", i)
    end
    RefreshOrderDishesTipInfo()
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
end

function AfterRefreshReward(ft, c, ud)
    OrderDishesTipBg:setHide(false)
    OrderDishesTipInfo:setHide(false)
    local currentRewrdView = RewardViewTable[ud]
    currentRewrdView:setRenderScaleAnchor(ANCHOR_CENTER)
    currentRewrdView:setValueTrans(1, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "hideReward", "AfterHideReward",ud)
end

function hideReward(ft, c, ud)
    RewardViewTable[ud]:setRenderScaleX(c)
end

function AfterHideReward(ft, c, ud)
    RewardViewTable[ud]:setHide(true)
    local currentDishView = DishesViewTable[ud]
    currentDishView:setRenderScaleAnchor(ANCHOR_CENTER)
    currentDishView:setValueTrans(0, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "showDishes", "AfterShowDishes",ud)
end

function showDishes(ft, c, ud)
    DishesViewTable[ud]:setRenderScaleX(c)
end

function AfterShowDishes(ft, c, ud)
    local currentDishView = DishesViewTable[ud]
    currentDishView:setPositionTrans(currentDishView:getX(), currentDishView:getY(), DishesPositions[ud].x, DishesPositions[ud].y, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT,  1, 0, "", "", "AfterRefreshDish", ud)
end

function AfterRefreshDish(ft, c, ud)
    DishesBaseView:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
end

function onOrderDishes(self)
    if PlayerInfo.coin >= NeedOrderCostValue then
        OrderPostion = self:getTag()
        if OrderCount == 1 then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_GeneralLang&&cost_confirm",1,NeedOrderCostValue), nil, nil, RequestOrderAction, nil )
        else
            RequestOrderAction()
        end
    else
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
    end
end

function RequestOrderAction()
    MainWindow:setEnable(false)
    local drawCardData = {}
    drawCardData[1] = "Activity.drawCard"
    drawCardData[2] = {OrderCount + 1, OrderPostion}
    local drawCardJsonStr = json4lua_encode( drawCardData )
    XCLOG( "drawCardJsonStr For Send : " .. drawCardJsonStr )
    sendBackEndRequest(thisGroup, drawCardJsonStr, "onDrawCardCallBack", 1)
end

function onDrawCardCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        OrderDishesActions = OrderDishesActions - 1
        OrderCount = OrderCount + 1
        local dataJson = is:readUTF8()
        DrawedRewardID = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        OrderedRewards[OrderPostion] = DrawedRewardID.itemId
        HideOrderDishes()
        RefreshOrderDishesActions()
        ConfigPlayerInfo()
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function HideOrderDishes()
    OrderRewardView = AddView( OrderDishesRewardsView, "orderRewardView", DishesPositions[tonumber(OrderPostion)].x, DishesPositions[tonumber(OrderPostion)].y, 129, 148, false, false )
    AddImageView( OrderRewardView, "rewardBg", 0, 0, 129, 148, false, false, false, rewardBg)
    local rewardItemInfo = ActivityCardItem[ tostring(DrawedRewardID.itemId) ]
    local itemInfo = GetItemBaseById( tostring(rewardItemInfo.itemId) )
    AddImageView( OrderRewardView, "itemIcon", 28, 18, 72, 72, false, false, false, GetItemImageUrl(itemInfo.type, itemInfo.icon))
    AddLabelView( OrderRewardView, "count", 0, 17, 105, 22, 1,FONT_TYPE, FONT_SIZE, "ffffffff", false, "x" .. rewardItemInfo.count )
    AddLabelView( OrderRewardView, "name", 0, 100, 129, 22, 2,FONT_TYPE, FONT_SIZE, GetItemColor(itemInfo.color), false, itemInfo.name )
    OrderRewardView:setRenderScaleX(0)

    local currentDishView = DishesViewTable[tonumber(OrderPostion)]
    currentDishView:setRenderScaleAnchor(ANCHOR_CENTER)
    currentDishView:setValueTrans(1, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "hideOrderDishesTrans", "ShowDrawCardReward", 0)
end
function hideOrderDishesTrans(ft, c, ud)
    DishesViewTable[tonumber(OrderPostion)]:setRenderScaleX(c)
end

function ShowDrawCardReward()
    OrderRewardView:setRenderScaleAnchor(ANCHOR_CENTER)
    OrderRewardView:setValueTrans(0, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "showDrawCardRewardTrans", "AfterShowDrawCardReward", 0)
end
function showDrawCardRewardTrans(ft, c, ud)
    OrderRewardView:setRenderScaleX(c)
end
function AfterShowDrawCardReward(ft, c, ud)
    MainWindow:setEnable(true)
    RefreshCostLabel()
    RefreshOrderDishesTipInfo()
end

function RefreshOrderDishesActions()
    local ACTIVITYSIndeX= ACTIVITYS_ORDER_DISHES
    if HeroSendFunctionEnable() == false then
        ACTIVITYSIndeX = ACTIVITYSIndeX - 1
    end
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYSIndeX] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], OrderDishesActions)
    end
end