-- *************************************************
-- 兑换功能
-- *************************************************

ExchangeBaseView        = nil
ExchangeTipInfo         = nil
SilverExchangePrice     = nil
SilverExchangeCount     = nil
SoulExchangePrice       = nil
SoulExchangeCount       = nil
ExchangeData            = nil
ExchangeBaseInfo        = nil
VipLevel                = nil
TotalExchangeCount      = nil
ExchangeCoinLabel       = nil
ExchangeSilverLabel     = nil
ExchangeSoulLabel       = nil
SilverPrice             = nil
SoulPrice               = nil
SilverExchangeHint      = nil
SoulExchangeHint        = nil
ExchangeActions         = nil
ExchangeRewardView      = nil
ExchangeProgressBar     = nil
ExchangeProgressBarBg   = nil
MaxExchangeRewardCount  = 0
currentExchangeCount    = 0
BoxParticleViewTable    = nil
ExchangeRewards         = nil
GetExchangeRewardId     = nil

function ShowExchangePage(currentPageView)
    if currentPageView ~= nil then
        ExchangeBaseView = currentPageView
    end
    InitExchangeData()
    if HasPagesRendered == false then
        ConfigExchangeRewardBg()
        ConfigExchangeBg()
        ConfigExchangeResourceInfo()
    end
    RefreshExchangeProgress()
    RefreshExchangeStatus()
end

function InitExchangeData()
    ExchangeActions         = 0
    ExchangeData            = ActivityData.data.exchange
    ExchangeRewards         = {}
    if ExchangeData.rewards ~= nil then
        ExchangeRewards     = ExchangeData.rewards
    end
    VipLevel = DataCenterVipExp2Level(PlayerInfo.vipPoint)
    TotalExchangeCount      = tonumber( DataCenterGetUserArchiveObjectString("user_vip&&" .. tostring(VipLevel) .. "&&exchangeCount") )
    local exchangeJson      = DataCenterGetUserArchiveObjectString("activity_exchange")
    ExchangeBaseInfo        = json4lua_decode(exchangeJson)
end

function ConfigExchangeRewardBg()
    BoxParticleViewTable    = {}
    local positionX         = 48
    ExchangeRewardView      = AddView( ExchangeBaseView, "exchangeRewardView", 215, 180, 400, 120, false, false )
    AddLabelView( ExchangeRewardView, "title", 0, 5, 350, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivitysExchange&&exchange_count_reward") )
    ExchangeProgressBarBg   = AddImageView( ExchangeRewardView, "barBg", 0, 50, 350, 44, false, false, false, "png/ui/checkUpdate/progressbg.png")
    ExchangeProgressBar     = AddImageView( ExchangeRewardView, "bar", 7, 60, 334, 25, false, false, false, "png/ui/checkUpdate/progress.png")
    for i=8, 10 do
        local gap = 120
        if i == 9 then
            gap = 150
        end
        local rewardBaseJson    = DataCenterGetUserArchiveObjectString("activity_packs&&" .. i)
        local rewardBaseInfo    = json4lua_decode(rewardBaseJson)
        local itemIcon          = GetItemBaseById(rewardBaseInfo.giftId,"icon")
        local itemIconUrl       = "png/item/treasureBox/" .. itemIcon
        AddImageView( ExchangeRewardView, "itemImage", positionX, 30, 72, 72, false, false, false, itemIconUrl)
        AddLabelView( ExchangeRewardView, "count", positionX-5, 100, 82, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, GetMultiLang2("ml_ActivitysExchange&&exchange_count", 1, rewardBaseInfo.inviteNum) )
        MaxExchangeRewardCount  = math.max(MaxExchangeRewardCount,rewardBaseInfo.inviteNum)

        local boxParticleView   = ExchangeRewardView:addControl("ParticleView")
        boxParticleView:setTag("pv")
        boxParticleView:setPosition(positionX + 30, 60)
        boxParticleView:setHide(true)
        
        local exchangeRewardButton = AddButtonView( ExchangeRewardView, rewardBaseInfo.id, positionX-5, 30, 82, 82, "onExchangeRewardClicked", "", 10, nil, false,nil,nil,nil,1)
        exchangeRewardButton:setDefaultClick(false)
        
        local obj           = {}
        obj.particleView    = boxParticleView
        obj.id              = rewardBaseInfo.id
        obj.count           = rewardBaseInfo.inviteNum
        table.insert(BoxParticleViewTable,obj)
        positionX           = positionX + gap
    end
end

function HasGotExchangeReward( id )
    for i,currentId in ipairs(ExchangeRewards) do
        if tonumber(currentId) == tonumber(id) then
            return true
        end
    end
    return false
end

function RefreshExchangeProgress()
    for i, currentObj in ipairs(BoxParticleViewTable) do
        currentObj.particleView:setHide(true)
        currentObj.particleView:setParticleAciton("UI-baoxiang01")
        currentObj.particleView:setParticleLoop(1)
    end

    currentExchangeCount        = ExchangeData["1"] + ExchangeData["2"]
    currentExchangeCount        = math.min(currentExchangeCount,MaxExchangeRewardCount)
    local progressWidth         = currentExchangeCount / MaxExchangeRewardCount * 334
    ExchangeProgressBar:setSize(progressWidth, 25)
    for i, currentObj in ipairs(BoxParticleViewTable) do
        if currentExchangeCount >= currentObj.count and HasGotExchangeReward(currentObj.id) == false then
            currentObj.particleView:setHide(false)
            currentObj.particleView:setParticleAciton("UI-baoxiang01")
            currentObj.particleView:setParticleLoop(-1)
        end
    end
end

function ConfigExchangeBg()
    AddImageView( ExchangeBaseView, "tipBg", 146, 50, 372, 161, false, true, false, "png/ui/windows/ActivitysWindow/tip_bg_big.png")
    ExchangeTipInfo         = AddRichTextView( ExchangeBaseView, "tipInfo", 166, 55, 330, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    
    AddImageView( ExchangeBaseView, "profileImage", 45, 175, 220, 357, false, true, false, "png/role/" .. RoleResIDFilter("taoguliuxianshi2") .. "/portrait/1.png")
    AddImageView( ExchangeBaseView, "nameBg", 0, 521, 284, 92, false, true, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( ExchangeBaseView, "des", 38, 530, 94, 22, false, false, false, "png/ui/windows/ActivitysWindow/Exchange/role_des.png")
    AddImageView( ExchangeBaseView, "name", 73, 558, 98, 29, false, false, false, "png/ui/windows/ActivitysWindow/Exchange/role_name.png")

    local silverButton      = AddButtonView( ExchangeBaseView, "silverBtn", 275, 344, 297, 72, "OnExchangeClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png" )
    silverButton:setDefaultClick(false)
    AddImageView( ExchangeBaseView, "yuanbao", 292, 363, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
    SilverExchangePrice     = AddLabelView( ExchangeBaseView, "price", 330, 360, 50, 40, AlignCenter,"Default-30", 30, "ffffffff", false, "10" )
    SilverExchangePrice:setEnable(false)
    AddImageView( ExchangeBaseView, "arrow", 380, 365, 36, 30, false, false, false, "png/ui/windows/ActivitysWindow/Exchange/arrow.png")
    AddImageView( ExchangeBaseView, "silver", 417, 360, 36, 36, false, false, false, "png/item/resource/Yin_bi_01_small.png")
    SilverExchangeCount     = AddLabelView( ExchangeBaseView, "count", 460, 360, 100, 40, AlignLeft,"Default-30", "30", "ffffffff", false, "1000" )
    SilverExchangeCount:setEnable(false)
    SilverExchangeHint      = AddLabelView( ExchangeBaseView, "silverHint", 275, 420, 297, 32, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )

    local soulButton        = AddButtonView( ExchangeBaseView, "soulBtn", 275, 466, 297, 72, "OnExchangeClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png" )
    soulButton:setDefaultClick(false)
    AddImageView( ExchangeBaseView, "yuanbao", 292, 487, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
    SoulExchangePrice       = AddLabelView( ExchangeBaseView, "price", 330, 484, 50, 40, AlignCenter,"Default-30", 30, "ffffffff", false, "10" )
    SoulExchangePrice:setEnable(false)
    AddImageView( ExchangeBaseView, "arrow", 380, 489, 36, 30, false, false, false, "png/ui/windows/ActivitysWindow/Exchange/arrow.png")
    AddImageView( ExchangeBaseView, "soul", 417, 484, 36, 36, false, false, false, "png/item/resource/Liang_shi_01_small.png")
    SoulExchangeCount       = AddLabelView( ExchangeBaseView, "count", 460, 484, 100, 40, AlignLeft,"Default-30", 30, "ffffffff", false, "1000" )
    SoulExchangeCount:setEnable(false)
    SoulExchangeHint        = AddLabelView( ExchangeBaseView, "soulHint", 275, 540, 297, 32, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    
    --AddButtonView( ExchangeBaseView, "silverBtn", 275, 244, 297, 72, "OnExchangeClicked", "", 10, "", false)
    --AddButtonView( ExchangeBaseView, "soulBtn", 275, 366, 297, 72, "OnExchangeClicked", "", 10, "", false)
end


function ConfigExchangeResourceInfo()
    if HasPagesRendered == false then
        AddImageView( ExchangeBaseView, "yuanbao", 117, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( ExchangeBaseView, "yuanbao", 93, 607, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
        ExchangeCoinLabel   = AddLabelView( ExchangeBaseView, "count", 130, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.coin )
    
        AddImageView( ExchangeBaseView, "silver", 266, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( ExchangeBaseView, "silver", 242, 605, 36, 36, false, false, false, "png/item/resource/Yin_bi_01_small.png")
        ExchangeSilverLabel = AddLabelView( ExchangeBaseView, "count", 279, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.silver )
    
        AddImageView( ExchangeBaseView, "soul", 417, 611, 123, 32, false, false, false, "png/ui/windows/ActivitysWindow/resource_bg.png")
        AddImageView( ExchangeBaseView, "soul", 393, 605, 36, 36, false, false, false, "png/item/resource/Liang_shi_01_small.png")
        ExchangeSoulLabel   = AddLabelView( ExchangeBaseView, "count", 430, 611, 105, 30, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, PlayerInfo.soul )
    else
        ExchangeCoinLabel:setText(PlayerInfo.coin)
        ExchangeSilverLabel:setText(PlayerInfo.silver)
        ExchangeSoulLabel:setText(PlayerInfo.soul)
    end
end

function RefreshExchangeStatus()
    ExchangeCoinLabel:setText(PlayerInfo.coin)
    ExchangeSilverLabel:setText(PlayerInfo.silver)
    ExchangeSoulLabel:setText(PlayerInfo.soul)
    local exchangeSilverCount   = ExchangeData["1"]
    local exchangeSoulCount     = ExchangeData["2"]
    SilverPrice                 = (exchangeSilverCount + 1) * ExchangeBaseInfo["1"].mod4 + ExchangeBaseInfo["1"].mod5
    local silverCount           = math.pow(PlayerInfo.level ,ExchangeBaseInfo["1"].mod1) * ExchangeBaseInfo["1"].mod2 + ExchangeBaseInfo["1"].mod3
    SilverExchangePrice:setText(SilverPrice)
    SilverExchangeCount:setText(silverCount)
    
    SoulPrice                   = (exchangeSoulCount + 1) * ExchangeBaseInfo["2"].mod4 + ExchangeBaseInfo["2"].mod5
    local soulCount             = math.pow(PlayerInfo.level ,ExchangeBaseInfo["2"].mod1) * ExchangeBaseInfo["2"].mod2 + ExchangeBaseInfo["2"].mod3
    SoulExchangePrice:setText(SoulPrice)
    SoulExchangeCount:setText(soulCount)
    ExchangeTipInfo:rtClear()
    ExchangeTipInfo:rtAppendText( GetMultiLang2("ml_ActivitysExchange&&exchange_tip",3,VipLevel,TotalExchangeCount,TotalExchangeCount), FONT_TYPE, FONT_SIZE, "ffffffff", "")
    SilverExchangeHint:setText(GetMultiLang2("ml_ActivitysExchange&&exchange_silver_hint", 1, exchangeSilverCount .. "/" .. TotalExchangeCount))
    SoulExchangeHint:setText(GetMultiLang2("ml_ActivitysExchange&&exchange_food_hint", 1, exchangeSoulCount .. "/" .. TotalExchangeCount))

    ExchangeActions             = (TotalExchangeCount - exchangeSilverCount) + (TotalExchangeCount - exchangeSoulCount)
    RefreshExchangeActions()
end

function OnExchangeClicked( self )
    local tag                   = self:getTag()
    local type                  = nil
    if tag == "silverBtn" then
        if ExchangeData["1"] >= TotalExchangeCount then
            if VipLevel >= 12 then
                local bos       = ByteArrayOutputStream()
                bos:writeUTF8( GetMultiLang("ml_ActivitysExchange&&silver_exchange_over") )
                bos:writeInt( 2 )
                local bis       = OutputStreamToInputStream( bos )
                sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
            else
                ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_ActivitysExchange&&silver_exchange_over_vip"), nil, nil, onPayBtnClicked, nil )
            end
            return
        elseif PlayerInfo.coin < SilverPrice then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
            return
        end
        type = 1
    elseif tag == "soulBtn" then
        if ExchangeData["2"] >= TotalExchangeCount then
            if VipLevel >= 12 then
                local bos       = ByteArrayOutputStream()
                bos:writeUTF8( GetMultiLang("ml_ActivitysExchange&&food_exchange_over") )
                bos:writeInt( 2 )
                local bis       = OutputStreamToInputStream( bos )
                sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
            else
                ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_ActivitysExchange&&food_exchange_over_vip"), nil, nil, onPayBtnClicked, nil )
            end
            return
        elseif PlayerInfo.coin < SoulPrice then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
            return
        end
        type = 2
    end
    MainWindow:setEnable(false)
    local requestData           = {}
    requestData[1]              = "Activity.exchangeResource"
    requestData[2]              = {type}
    local requestDataJsonStr    = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onExchangeCallBack", 1)
end
function onExchangeCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        ExchangeData["1"]  = callBackData.exchange["1"]
        ExchangeData["2"]  = callBackData.exchange["2"]
        ConfigPlayerInfo()
        RefreshExchangeStatus()
        RefreshExchangeProgress()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function onExchangeRewardClicked( self )
    local id                    = self:getTag()
    GetExchangeRewardId         = id
    local rewardBaseJson        = DataCenterGetUserArchiveObjectString("activity_packs&&" .. id)
    local rewardBaseInfo        = json4lua_decode(rewardBaseJson)
    if currentExchangeCount >= rewardBaseInfo.inviteNum and HasGotExchangeReward(id) == false then
        MainWindow:setEnable(false)
        local requestData       = {}
        requestData[1]          = "Activity.drawExchangeReward"
        requestData[2]          = {id}
        local requestDataJsonStr = json4lua_encode( requestData )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetExchangeReward", 1)
    else
        local itemBaseJson      = DataCenterGetUserArchiveObjectString("item_base&&" .. rewardBaseInfo.giftId)
        local currentItemInfo   = json4lua_decode(itemBaseJson)
        local iconURL           = "png/item/treasureBox/" .. currentItemInfo.icon
        ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
    end
end

function onGetExchangeReward(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson      = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData  = json4lua_decode(dataJson)
        table.insert(ExchangeRewards,GetExchangeRewardId)
        ConfigPlayerInfo()
        RefreshExchangeProgress()
        ShowExchangeRewards()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ShowExchangeRewards()
    local levelRewardsJson  = DataCenterGetUserArchiveObjectString("activity_packs&&" .. GetExchangeRewardId .. "&&items")
    local bos               = ByteArrayOutputStream()
    bos:writeUTF8( levelRewardsJson )
    local bis               = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
end

function RefreshExchangeActions()
    local ACTIVITYSIndeX= ACTIVITYS_EXCHANGE
    if HeroSendFunctionEnable() == false then
        ACTIVITYSIndeX = ACTIVITYSIndeX - 1
    end
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYSIndeX] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], ExchangeActions)
    end
end