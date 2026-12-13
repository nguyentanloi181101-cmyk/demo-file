-- *************************************************
-- 作坊
-- *************************************************

WorkingShopBaseView = nil
WorkingShopTipInfo  = nil
GrowUpActions       = nil
GrowUpRewardsListView = nil
GrowUpData          = nil
GrowUpInvestButton  = nil
GrowUpRewardTable   = nil
GetGrowUpRewardID   = nil
DockGrowUpActions   = 0
GetIconViewTable    = nil
GetIconTransIDs     = nil
InvestTimeLabel     = nil
InvestServertime    = nil
InvestEndTime       = nil

function ShowWorkingShopPage(currentPageView)
    if currentPageView ~= nil then
        WorkingShopBaseView = currentPageView
    end
    ConfigGrowUpData()
    if HasPagesRendered == false then
        ConfigWorkingShopBg()
        ConfigGrowUpRewardsList()
    end
    RefreshGrowUpWindowStatus()
    InitInvestTimer()
end

function ConfigGrowUpData()
    GrowUpData = ActivityData.data.growup
    if VipLevel == nil then
        VipLevel = DataCenterVipExp2Level(PlayerInfo.vipPoint)
    end
end

function ConfigWorkingShopBg()
    XCLOG("RefreshGrowUpWindowStatus lalala 1")
    AddImageView( WorkingShopBaseView, "bg", 0, -20, 640, 669, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/workingShop_bg.png")
    AddImageView( WorkingShopBaseView, "title", 155, 5, 339, 124, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/workingShop_title.png")
    AddImageView( WorkingShopBaseView, "reward_bg", 15, 100, 618, 514, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/growUp_bg.png")
    
    InvestTimeLabel     = AddRichTextView( WorkingShopBaseView, "timeLabel", 110, 215, 450, 30, false,"AttrName-Bold", 28, FONT_COLOR_WHITE, false, "")
    local growUpRewardJson = DataCenterGetUserArchiveObjectString("activity_growup")
    local growUpRewardBaseData = nil
    if growUpRewardJson ~= nil then
        growUpRewardBaseData = json4lua_decode(growUpRewardJson)
    end
    local SendCostCount = 0
    for k,v in pairs(growUpRewardBaseData) do
        SendCostCount = SendCostCount + v.coin
    end
    InvestTimeLabel2     = AddRichTextView( WorkingShopBaseView, "timeLabel", 75, 155, 500, 50, false,"Default-22", 22, FONT_COLOR_WHITE, false, "")
    DynamicConfigRichTextColor(InvestTimeLabel2, GetMultiLang2( "ml_ActivitysWindow&&ActivityGrowupDesc", 3, GetGlobalSettingsValueByKey("requireVipBuyGrowUp"), GetGlobalSettingsValueByKey("buyGrowUpCost"), SendCostCount),"Default-22", 22, FONT_COLOR_WHITE, false)

    GrowUpInvestButton  = AddButtonView( WorkingShopBaseView, "investButton", 60, 247, 296, 69, "onInvestClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/WorkingShop/invest_btn.png", "png/ui/windows/ActivitysWindow/WorkingShop/invest_btn_on.png" )
    GrowUpInvestButton:setDefaultClick(false)

    CostLabel = AddLabelView(WorkingShopBaseView, "buyGrowUpCost", 60, 247, 250, 69, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetGlobalSettingsValueByKey("buyGrowUpCost"))
    CostLabel:setTouchEnable(0)
    local payButton     = AddButtonView( WorkingShopBaseView, "payButton", 377, 247, 172, 72, "onPayBtnClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/FirstPay/pay_btn.png", "png/ui/windows/ActivitysWindow/FirstPay/pay_btn_on.png" )
    payButton:setDefaultClick(false)


    GrowUpRewardsListView = AddView( WorkingShopBaseView, "rewardsView", 35, 322, 576, 380, true, false, false )
end

function onInvestClicked(self)
    local ChannelID = getConfig("channel")
    if ChannelID == CHANNEL_ANDROID_SF or ChannelID == CHANNEL_ANDROID_SF2 or ChannelID == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        if VipLevel < GetGlobalSettingsValueByKey("requireVipBuyGrowUp") then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_ActivitysWorkingShop&&vip_level_require",1,GetGlobalSettingsValueByKey("requireVipBuyGrowUp")), nil, nil, nil, nil, false )
        elseif PlayerInfo.coin < GetGlobalSettingsValueByKey("buyGrowUpCost") then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
        else
            ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_ActivitysWorkingShop&&confirm_invest",1,GetGlobalSettingsValueByKey("buyGrowUpCost")), nil, nil, onConfirmInvest )
        end
    else
        if VipLevel < GetGlobalSettingsValueByKey("requireVipBuyGrowUp") then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_ActivitysWorkingShop&&vip_level_require",1,GetGlobalSettingsValueByKey("requireVipBuyGrowUp")), nil, nil, nil, nil, false )
        elseif PlayerInfo.coin < GetGlobalSettingsValueByKey("buyGrowUpCost") then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
        else
            ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_ActivitysWorkingShop&&confirm_invest",1,GetGlobalSettingsValueByKey("buyGrowUpCost")), nil, nil, onConfirmInvest )
        end
    end

end

function onConfirmInvest( self )
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.buyGrowup"
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onInvestCallBack", 1)
end

function onInvestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        GrowUpData.buyed = 1
        ConfigPlayerInfo()
        RefreshGrowUpWindowStatus()
        
        RefreshGrowUpActions()
        RefreshDockGrowUpActions()
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function onPayBtnClicked( self )
    showWindow("RechargeWindow",true)
end

function ConfigGrowUpRewardsList()
    local isGettingData = true
    local XPosition = 0
    local YPosition = 0
    local index = 1
    GrowUpRewardTable = {}
    while isGettingData do
        local growUpRewardJson = DataCenterGetUserArchiveObjectString("activity_growup&&" .. tostring(index))
        local growUpRewardBaseData = nil
        if growUpRewardJson ~= nil then
            growUpRewardBaseData = json4lua_decode(growUpRewardJson)
        end
        if growUpRewardBaseData == nil then
            isGettingData = false
            break
        else
            local growUpRewardView = AddView( GrowUpRewardsListView, "growUpRewardView", XPosition, YPosition, 288, 91, false, false )
            local subView = AddView( growUpRewardView, "subView", 0, 0, 288, 91, false, false )
            AddImageView( subView, "rewardBg", 0, 0, 288, 91, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/rewards_bg.png")
            AddImageView( growUpRewardView, "getIcon", 65, 30, 137, 32, false, false, false, "png/ui/words/click_to_get.png")
            AddImageView( growUpRewardView, "hasGotIcon", 25, 25, 45, 41, false, false, false, "png/ui/icons/check_mark.png")
            AddLabelView( subView, "levelValue", 110, 18, 34, 27, AlignCenter,"Default-24", 24, "FFFFF43C", false, growUpRewardBaseData.level )
            --AddImageView( subView, "levelValue", 110, 18, 34, 27, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/level_" .. growUpRewardBaseData.level .. ".png")
            AddImageView( subView, "levelDes", 150, 15, 85, 31, false, false, false, "png/ui/windows/ActivitysWindow/WorkingShop/level_des.png")
            AddLabelView( subView, "coinValue", 130, 50, 45, 34, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, growUpRewardBaseData.coin )
            AddImageView( subView, "levelDes", 185, 45, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
            local getGrowUpBtn = AddButtonView( growUpRewardView, index, 0, 0, 288, 91, "onGetGrowUpReward", "", 10, "", false)
            getGrowUpBtn:setDefaultClick(false)
            
            table.insert(GrowUpRewardTable, growUpRewardView)
            index = index + 1
            if index%2 == 0 then
                XPosition = 288
            else
                XPosition = 0
                YPosition = YPosition + 91
            end
        end
    end
end

function onGetGrowUpReward( self )
    local tag = self:getTag()
    GetGrowUpRewardID = tonumber ( tag )

    local growUpRewardsJson = DataCenterGetUserArchiveObjectString("activity_growup&&" .. tag .. "&&level")
    local levelRequire = nil
    if growUpRewardsJson ~= nil then
        levelRequire = json4lua_decode(growUpRewardsJson)
    end
    if PlayerInfo.level < levelRequire then
        ShowFloatMessage(GetMultiLang2( "ml_GeneralLang&&level_lock", 1,tostring(levelRequire) ),2)
        return
    end
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawGrowupReward"
    requestData[2] = {GetGrowUpRewardID}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetGrowUpRewardsCallBack", 1)
end

function onGetGrowUpRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        table.insert(GrowUpData.rewards,GetGrowUpRewardID)
        ConfigPlayerInfo()
        RefreshGrowUpWindowStatus()
        DockActions = DockActions - DockGrowUpActions
        RefreshDockGrowUpActions()
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshGrowUpWindowStatus()
    XCLOG("RefreshGrowUpWindowStatus lalala 2")
    GrowUpActions = 0
    GetIconViewTable = {}
    ClearGrowUpTransIDs()
    local hasGotReardIDs = GrowUpData.rewards
    local hasGotReward = false
    if GrowUpData.buyed == 0 then
        XCLOG("RefreshGrowUpWindowStatus lalala 3")
        GrowUpInvestButton:setHide(false)
        CostLabel:setHide(false)
        XCLOG("RefreshGrowUpWindowStatus lalala 4")
    else
        GrowUpInvestButton:setHide(true)
        CostLabel:setHide(true)
    end

    for i, currentView in ipairs(GrowUpRewardTable) do
        hasGotReward = false
        local getIcon = currentView:findView("getIcon")
        local hasGotIcon = currentView:findView("hasGotIcon")
        local getRewardBtn = currentView:findView(tostring(i))
        local subView = currentView:findView("subView")
        if GrowUpData.buyed == 0 then
            getIcon:setHide(true)
            hasGotIcon:setHide(true)
            getRewardBtn:setHide(true)
            subView:disableBrightnessDecay()
        else
            for j, currentValue in ipairs(hasGotReardIDs) do
                if i == tonumber(currentValue) then
                    hasGotReward = true
                    break
                end
            end
            if hasGotReward then
                getIcon:setHide(true)
                hasGotIcon:setHide(false)
                getRewardBtn:setHide(true)
                subView:enableBrightnessDecay(0.3)
            else
                local growUpRewardsJson = DataCenterGetUserArchiveObjectString("activity_growup&&" .. tostring(i) .. "&&level")
                local levelRequire = nil
                if growUpRewardsJson ~= nil then
                    levelRequire = json4lua_decode(growUpRewardsJson)
                end
                if PlayerInfo.level >= levelRequire then
                    getIcon:setHide(false)
                    hasGotIcon:setHide(true)
                    subView:disableBrightnessDecay()
                    getRewardBtn:setHide(false)
                    GrowUpActions = GrowUpActions + 1
                    table.insert(GetIconViewTable, getIcon)
                    GrowUpGetIconHideTrans(nil,nil,#GetIconViewTable)
                else
                    getIcon:setHide(true)
                    hasGotIcon:setHide(true)
                    subView:disableBrightnessDecay()
                    getRewardBtn:setHide(false)
                end
            end
        end
    end
    RefreshGrowUpActions()
end

function GrowUpGetIconHideTrans( ft, c, ud )
    local transView = GetIconViewTable[ud]
    if transView ~= nil then
        local transID = transView:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 0.4, 0, "", "GrowUpGetIconGoToHideTrans", "GrowUpGetIconShowTrans",ud)
        table.insert(GetIconTransIDs,transID)
    end
end

function GrowUpGetIconGoToHideTrans(ft, c, ud)
	GetIconViewTable[ud]:setAlpha(c)
end
function GrowUpGetIconShowTrans(ft, c, ud)
    local transView = GetIconViewTable[ud]
    if transView ~= nil then
        GetIconTransIDs[ud] = transView:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "GrowUpGetIconGoToShowTrans", "GrowUpGetIconHideTrans",ud)
    end
end
function GrowUpGetIconGoToShowTrans(ft, c, ud)
	GetIconViewTable[ud]:setAlpha(c)
end

function ClearGrowUpTransIDs()
    if GetIconTransIDs ~= nil then
        for i, currentTransID in ipairs(GetIconTransIDs) do
            cancelViewAnimation(currentTransID)
        end
    end
    GetIconTransIDs = {}
end

function RefreshGrowUpActions()
    local ACTIVITYSIndeX= ACTIVITYS_WORKINGSHOP
    if HeroSendFunctionEnable() == false then
        ACTIVITYSIndeX = ACTIVITYSIndeX - 1
    end
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYSIndeX] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], GrowUpActions)
    end
end

function InitInvestTimer()
    RefreshInvestTimer()
    if InvestTimer == nil then
        InvestTimer = thisGroup:StoneTimerRegisterCallBack("RefreshInvestTimer", 1, true)
        StoneTimerEnableTimer(InvestTimer)
    end
end

function RefreshInvestTimer( )
    if GrowUpData.buyed == 1 then
        InvestTimeLabel:setHide(true)
    else
        InvestServertime     = DataCenterGetServerTime()
        local createTimeJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
        local createTime     = json4lua_decode(createTimeJson)
        InvestEndTime        = getCustomizedDayStartTimeStampUTC8(createTime) + 604800
        if InvestServertime > InvestEndTime then
            InvestTimeLabel:setHide(true)
            GrowUpInvestButton:setHide(true)
            CostLabel:setHide(true)
        else
            local timeInfo = GetMultiLang2("ml_ActivitysWorkingShop&&invest_time_hint", 1, FormatStandardDuration(InvestEndTime - InvestServertime))
            DynamicConfigRichTextColor(InvestTimeLabel, timeInfo,"Default-22", 22, FONT_COLOR_WHITE, true)
        end
    end
end

--刷新dock提示
function RefreshDockGrowUpActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_WORKINGSHOP] then
        return
    end
    ConfigGrowUpData()
    local hasGotReardIDs = GrowUpData.rewards
    local hasGotReward = false
    DockGrowUpActions = 0
    for i=1, 6 do
        hasGotReward = false
        if GrowUpData.buyed == 1 then
            for j, currentValue in ipairs(hasGotReardIDs) do
                if i == tonumber(currentValue) then
                    hasGotReward = true
                    break
                end
            end
            if hasGotReward == false then
                local growUpRewardsJson = DataCenterGetUserArchiveObjectString("activity_growup&&" .. tostring(i) .. "&&level")
                local levelRequire = nil
                if growUpRewardsJson ~= nil then
                    levelRequire = json4lua_decode(growUpRewardsJson)
                end
                if PlayerInfo.level >= levelRequire then
                    DockGrowUpActions = DockGrowUpActions + 1
                end
            end
        end
    end
    DockActions = DockActions + DockGrowUpActions
end
