-- *************************************************
-- 兑换功能
-- *************************************************

FirstPayBaseView = nil
FirstPayData = nil
FirstPayCoinLabel = nil
FirstPaySilverLabel = nil
FirstPaySoulLabel = nil
FirstPayButton = nil
FirstPayGetButton = nil
FirstPayInfo = nil
FirstPayActions = nil
FirstPayTitle = nil
FirstPayDes = nil
FirstPayRewardView = nil
FitstPayLabel = nil
HasRefreshedFirstPayData = false

PayRewardsPosition = {}
PayRewardsPosition[1] = {}
PayRewardsPosition[1].x = 206
PayRewardsPosition[1].y = 227

PayRewardsPosition[2] = {}
PayRewardsPosition[2].x = 353
PayRewardsPosition[2].y = 227

PayRewardsPosition[3] = {}
PayRewardsPosition[3].x = 147
PayRewardsPosition[3].y = 345

PayRewardsPosition[4] = {}
PayRewardsPosition[4].x = 278
PayRewardsPosition[4].y = 345

PayRewardsPosition[5] = {}
PayRewardsPosition[5].x = 410
PayRewardsPosition[5].y = 345

function ShowFirstPayPage(currentPageView)
    if currentPageView ~= nil then
        FirstPayBaseView = currentPageView
    end
    InitFirstPayData()
    if HasPagesRendered == false then
        ConfigFirstPayBg()
        ConfigFirstPayResourceInfo()
    end
    if HasRefreshedFirstPayData == false then
        ConfigFirstPayData()
        ConfigFirstPayRewards()
        HasRefreshedFirstPayData = true
    end
    RefreshFirstPayStatus()
end

function InitFirstPayData()
    FirstPayData = ActivityData.data.firstpay
end

function ConfigFirstPayData()
    FirstPayInfo = {}
    local sortRule = {}
    local firstPayJson = {}
    if FirstPayData.coin > 0 and FirstPayData.drawed > 0 then
        sortRule = {"1","11","21112","7006","21025"}
        firstPayJson = DataCenterGetUserArchiveObjectString("activity_packs&&7&&items")
    else
        sortRule = {"21","1020","8065","1","11"}
        firstPayJson = DataCenterGetUserArchiveObjectString("activity_packs&&1&&items")
    end
    local firstPayJsonData = json4lua_decode(firstPayJson)
    for i=1, 5 do
        for key in pairs(firstPayJsonData) do
            if sortRule[i] == key then
                table.insert(FirstPayInfo,firstPayJsonData[key])
                break
            end
        end
    end
end

function ConfigFirstPayBg()
    AddImageView( FirstPayBaseView, "bg", 0, 0, 640, 647, false, false, false, "png/ui/windows/ActivitysWindow/FirstPay/firstPay_bg.png")
    FirstPayTitle = AddLabelView( FirstPayBaseView, "title", 0, 105, 640, 30, AlignCenter,"Default-24", 24, "ffffffff", false, "" )
    FirstPayDes = AddLabelView( FirstPayBaseView, "des", 0, 155, 640, 30, AlignCenter,"Default-24", 24, "ffffffff", false, "" )
    AddImageView( FirstPayBaseView, "profileImage", 467, 260, 207, 345, false, false, false, "png/role/" .. RoleResIDFilter("gaibangdiziyi2") .. "/portrait/1.png")
    AddImageView( FirstPayBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( FirstPayBaseView, "name", 469, 548, 96, 30, false, false, false, "png/ui/windows/ActivitysWindow/FirstPay/role_name_1.png")
    
    AddImageView( FirstPayBaseView, "profileImage2", -40, 260, 207, 345, false, true, false, "png/role/" .. RoleResIDFilter("gaibangdiziyi2") .. "/portrait/1.png")
    AddImageView( FirstPayBaseView, "nameBg2", 0, 521, 284, 92, false, true, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( FirstPayBaseView, "name2", 83, 548, 98, 28, false, false, false, "png/ui/windows/ActivitysWindow/FirstPay/role_name_2.png")
    FirstPayRewardView = AddView( FirstPayBaseView, "firstPayRewardView", 0, 0, FirstPayBaseView:getWidth(), FirstPayBaseView:getHeight(), false, false )
    FirstPayButton = AddButtonView( FirstPayBaseView, "payButton", 239, 481, 172, 72, "onPayBtnClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/FirstPay/pay_btn.png", "png/ui/windows/ActivitysWindow/FirstPay/pay_btn_on.png" )
    FirstPayButton:setDefaultClick(false)
    FirstPayGetButton = AddButtonView( FirstPayBaseView, "getRewardButton", 249, 481, 151, 72, "onFirstPayGetRewardClicked", "Default-30", 30, "ffffffff", false, GetMultiLang("ml_GeneralLang&&get_reward"), "png/ui/generalButtons/green_empty_btn.png", "png/ui/generalButtons/green_empty_btn_on.png" )
    FirstPayGetButton:setDefaultClick(false)
    
    CheckVIPButton = AddButtonView( FirstPayBaseView, "checkVIPButton", 249, 481, 151, 72, "onCheckVIPClicked", "Default-30", 30, "ffffffff", false, GetMultiLang("ml_GeneralLang&&check_detail"), "png/ui/generalButtons/green_empty_btn.png", "png/ui/generalButtons/green_empty_btn_on.png" )
    CheckVIPButton:setDefaultClick(false)
end

function ConfigFirstPayRewards()
    local index = 1
    FirstPayRewardView:deleteAllSubView()
    for i,currentFirstData in ipairs(FirstPayInfo) do
        local baseView = AddView( FirstPayRewardView, "baseView", PayRewardsPosition[index].x, PayRewardsPosition[index].y, 89, 110, false, false )
        local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. currentFirstData.id)
        local itemBase = json4lua_decode(itemBaseJson)
        local itemImage = AddImageView( baseView, "itemImage", 9, 0, 72, 72, false, false, false, GetItemImageUrl(itemBase.type,itemBase.icon))
        AddButtonView( baseView, itemBase.id, 9, 0, 72, 72, "OnFirstPayItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        local countStr = ""
        if currentFirstData.id == 21 then
            countStr = "2倍"
        else
            if currentFirstData.value > 0 then
                countStr = "x" .. currentFirstData.value
            end
        end
        local nameLabel = AddLabelView( baseView, "name", 0, 80, 89, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, itemBase.name .. countStr )
        index = index + 1
    end
end

function OnFirstPayItemClicked( self )
    local id = self:getTag()
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    local currentItemInfo = json4lua_decode(itemBaseJson)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function ConfigFirstPayResourceInfo()
    if HasPagesRendered == false then
        AddImageView( FirstPayBaseView, "yuanbao", 117, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( FirstPayBaseView, "yuanbao", 95, 605, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
        FirstPayCoinLabel = AddLabelView( FirstPayBaseView, "count", 130, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.coin )
    
        AddImageView( FirstPayBaseView, "silver", 266, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( FirstPayBaseView, "silver", 242, 605, 36, 36, false, false, false, "png/item/resource/Yin_bi_01_small.png")
        FirstPaySilverLabel = AddLabelView( FirstPayBaseView, "count", 279, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.silver )
    
        AddImageView( FirstPayBaseView, "soul", 417, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( FirstPayBaseView, "soul", 393, 605, 36, 36, false, false, false, "png/item/resource/Liang_shi_01_small.png")
        FirstPaySoulLabel = AddLabelView( FirstPayBaseView, "count", 430, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.soul )
    else
        FirstPayCoinLabel:setText(PlayerInfo.coin)
        FirstPaySilverLabel:setText(PlayerInfo.silver)
        FirstPaySoulLabel:setText(PlayerInfo.soul)
    end
end

function RefreshFirstPayStatus()
    FirstPayTitle:setText(GetMultiLang("ml_ActivitysFirstPay&&firstPay_title"))
    FirstPayDes:setText(GetMultiLang("ml_ActivitysFirstPay&&firstPay_des"))
    FirstPayActions = 0
    FirstPayCoinLabel:setText(PlayerInfo.coin)
    FirstPaySilverLabel:setText(PlayerInfo.silver)
    FirstPaySoulLabel:setText(PlayerInfo.soul)
    CheckVIPButton:setHide(true)
    FitstPayLabel:setText("首充奖励")
    if FirstPayData.coin > 0 then
        FirstPayButton:setHide(true)
        if FirstPayData.drawed == 0 then
            FirstPayGetButton:setHide(false)
            FirstPayActions = 1
        else
            FirstPayGetButton:setHide(true)
            CheckVIPButton:setHide(false)
            FirstPayTitle:setText(GetMultiLang("ml_ActivitysFirstPay&&vip_title"))
            FirstPayDes:setText(GetMultiLang("ml_ActivitysFirstPay&&vip_des"))
            FitstPayLabel:setText("VIP大礼")
        end
    else
        FirstPayGetButton:setHide(true)
        FirstPayButton:setHide(false)
    end
    RefreshFirstPayActions()
end

function onFirstPayGetRewardClicked( self )
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawFirstPayPack"
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetFirstPayRewardsCallBack", 1)
end

function onCheckVIPClicked( self )
    sendBuiltInStatEvent(601)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "4311" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow")
    showWindow("ShopWindow",true)
end

function onGetFirstPayRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        FirstPayData.drawed = 1
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&firstpay", json4lua_encode(FirstPayData))
        ConfigPlayerInfo()
        ConfigFirstPayData()
        ConfigFirstPayRewards()
        RefreshFirstPayStatus()
        
        local rewardJson = json4lua_encode(callBackData.items)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshFirstPayActions()
    ChangeRedPointNumByViewId(ActionHintViewTable[4], FirstPayActions)
end