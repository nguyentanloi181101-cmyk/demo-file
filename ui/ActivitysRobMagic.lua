-- *************************************************
-- 天天抢灵符
-- *************************************************

RobMagicBaseView    = nil
RobberView          = nil
RobberBg            = nil
RobberIcon          = nil
RobberRoadTable     = {}
RobberCurrentPos    = 1
StepCounter         = 0
DiceRandomaCount    = 0
DiceIcon            = nil
RobButton           = nil
RobMagicData        = nil
StartingReward      = nil
StartingRewardName  = nil
BuyDiceView         = nil
BuyDiceCount        = nil
BuyDiceMod1         = nil
BuyDiceMod2         = nil
BuyDiceMod3         = nil
DiceCost            = 0
HasRobRefreshed     = false
TripleReward        = false
RobActions          = 0
RobCountView        = nil
StartingPointReward = nil
StartingPointCount  = 0

REWARD_TYPE_DICE    = 2

function ShowRobMagicPage(currentPageView)
    if currentPageView ~= nil then
        RobMagicBaseView = currentPageView
    end
    GetRobMagicData()
    if HasPagesRendered == false then
        ConfigRobMagicSettings()
        ConfigRobMagicView()
        RefreshRobRewardsView()
    end
    ConfigRobberIcon()
    RefreshRobCountView()
    RefreshRobMagicActions()
end

function GetRobMagicData()
    RobMagicData        = ActivityData.data.treasure
end

function ConfigRobMagicSettings()
    local buyDiceCountJson = GetGlobalSettingsValueByKey("treasureActivityBuyNum")
    if buyDiceCountJson ~= nil then
        BuyDiceCount     = json4lua_decode(buyDiceCountJson)
    end

    local buyDiceMod1Json = GetGlobalSettingsValueByKey("treasureActivityBuyMod1")
    if buyDiceMod1Json ~= nil then
        BuyDiceMod1       = json4lua_decode(buyDiceMod1Json)
    end

    local buyDiceMod2Json = GetGlobalSettingsValueByKey("treasureActivityBuyMod2")
    if buyDiceMod2Json ~= nil then
        BuyDiceMod2       = json4lua_decode(buyDiceMod2Json)
    end

    local buyDiceMod3Json = GetGlobalSettingsValueByKey("treasureActivityBuyMod3")
    if buyDiceMod3Json ~= nil then
        BuyDiceMod3       = json4lua_decode(buyDiceMod3Json)
    end
end

function ConfigRobMagicView()
    AddImageView( RobMagicBaseView, "bg", 0, 0, 640, 701, false, false, false, "png/ui/windows/ActivitysWindow/RobMagic/robMagic_bg.png")
    RobButton           = AddButtonView( RobMagicBaseView, "robButton", 254, 251, 132, 139, "onRobMagicClicked", "", 10, nil, false, "", "png/ui/windows/ActivitysWindow/RobMagic/robButton.png", "png/ui/windows/ActivitysWindow/RobMagic/robButton.png" )
    RobButton:setDefaultClick(false)
    local ruleBtn       = AddButtonView( RobMagicBaseView, "robRuleBtn", 400, 170, 80, 70, "onCheckRobMagicRule", "", 10, nil, false, "", "png/ui/windows/EditTeamWindow/rule_btn.png", "png/ui/windows/EditTeamWindow/rule_btn.png" )
    ruleBtn:setDefaultClick(false)

    RobberRoadTable     = {}
    local posX          = 68
    local posY          = 33
    local viewWidth     = 80
    local viewHeight    = 80
    local gap           = 5
    for i=1, 22 do
        local baseView          = AddView( RobMagicBaseView, "baseView", posX, posY, viewWidth, viewHeight, false, false )
        local itemIcon          = AddImageView( baseView, "itemIcon", 4, 4, 72, 72, false, false, false, "")
        local countLabel        = AddLabelView( baseView, "count", 0, 55, 75, 20, AlignRight,"Default-20", 20, FONT_COLOR_WHITE, false, "" )
        local rewardTipButton   = AddButtonView( baseView, i, 0, 0, viewWidth, viewHeight, "onShowRobMagicTip", "", 10, nil, false, "", "", "", 1 )
        rewardTipButton:setDefaultClick(false)
        if i < 6 then
            posX        = posX + viewWidth + gap
        elseif i >= 6 and i < 12 then
            posY        = posY + viewHeight + gap
        elseif i >= 12 and i < 17 then
            posX        = posX - viewWidth - gap
        else
            posY        = posY - viewHeight - gap
        end
        local obj       = {}
        obj.baseView    = baseView
        obj.itemIcon    = itemIcon
        obj.countLabel  = countLabel
        table.insert(RobberRoadTable, obj)
    end
    RobberView          = AddView( RobMagicBaseView, "robberView", 0, 0, viewWidth, viewHeight, false, false )
    RobberBg            = AddImageView( RobberView, "bg", 2, 2, 75, 75, false, false, false, "")
    RobberIcon          = AddImageView( RobberView, "icon", 5, 5, 70, 70, false, false, false, "")
    RobberFrame         = AddImageView( RobberView, "bg", 0, 0, 80, 80, false, false, false, "")
    RobberView:setEnable(false)

    local ParticleView  = AddView( RobMagicBaseView, "ParticleView", 320, 310, 10, 10, false, false )
    ParticleView:setTouchEnable(0)
    ParticleDiceView    = ParticleView:addControl("ParticleView")
    ParticleDiceView:setSize(10, 10)
    ParticleDiceView:setHide(true)

    DiceIcon            = AddImageView( RobMagicBaseView, "dice", 213, 178, 220, 220, false, false, false, "")
    DiceIcon:setHide(true)

    RobCountView        = AddView( RobMagicBaseView, "RobCountView", 360, 332, 0, 0, false, false )
    RobCountView:setTouchEnable(0)

    BuyDiceView         = AddView( RobMagicBaseView, "robberView", 255, 380, 130, 40, false, false )
    AddImageView( BuyDiceView, "dice", 0, 2, 36, 36, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
    AddLabelView( BuyDiceView, "StartingRewardName", 0, 10, 130, 20, AlignRight,"Default-20", 20, FONT_COLOR_YELLOW, false, GetMultiLang("ml_ActivitysRobMagic&&buy_dice") )
    BuyDiceButton       = AddButtonView( BuyDiceView, "BuyDiceButton", 0, 0, 130, 40, "onBuyDiceClicked", "", 10, nil, false, "", "", "" )
    BuyDiceButton:setDefaultClick(false)

    RobMagicLabel       = AddRichTextView( RobMagicBaseView, "robmagicLink", 245, 490, 150, 30, true,"Default-24", 24, FONT_COLOR_YELLOW, false, "")
    RobMagicLabel:rtClear()
    RobMagicLabel:rtAppendText( GetMultiLang("ml_ActivitysRobMagic&&magic_preview"), "Default-24", 24, FONT_COLOR_YELLOW, "RobMagicLinkCallBack" )
    -- RobMagicLabel:rtSetCenter(true)

    StartingReward      = AddImageView( RobMagicBaseView, "StartingReward", 164, 170, 72, 72, false, false, false, "")
    StartingRewardName  = AddLabelView( RobMagicBaseView, "StartingRewardName", 245, 195, 150, 22, AlignLeft,"Default-22", 22, FONT_COLOR_WHITE, false, "" )

    RobberCurrentPos    = RobMagicData.currPos
    local currentView   = nil
    local obj           = RobberRoadTable[RobMagicData.currPos]
    if obj ~= nil then
        currentView     = RobberRoadTable[RobMagicData.currPos].baseView
        RobberView:setPosition(currentView:getX(), currentView:getY())
    end
end

function RefreshRobCountView()
    ChangeNumberToImage(RobCountView, RobMagicData.count)
end

function RefreshRobRewardsView()
    if RobMagicData.doubleBuff > 0 then
        TripleReward    = true
    else
        TripleReward    = false
    end
    local rewards       = RobMagicData.items
    local itemId        = nil
    local count         = 0
    local iconURL       = ""
    local itemIcon      = nil
    local countLabel    = nil
    local rewardTypeJson = nil
    local currentRobType = 1
    for i=1, 22 do
        if rewards[tostring(i)] ~= nil then
            itemId      = rewards[tostring(i)].itemId
            count       = rewards[tostring(i)].count
            iconURL     = GetItemImageByID(itemId)
            thisGroup:RetainImage(iconURL)
            if i == 1 then
                StartingReward:setImage(iconURL)
                StartingRewardName:setText( GetItemBaseInfoById(itemId, "name") .. " x " .. count )
            else
                itemIcon    = RobberRoadTable[i].itemIcon
                countLabel  = RobberRoadTable[i].countLabel
                if itemIcon ~= nil then
                    itemIcon:setImage(iconURL)
                    countLabel:setText(count)
                end
            end
        else
            rewardTypeJson  = DataCenterGetUserArchiveObjectString("activity_treasure&&" .. i .. "&&type")
            if rewardTypeJson ~= nil then
                currentRobType   = json4lua_decode(rewardTypeJson)
                itemIcon         = RobberRoadTable[i].itemIcon
                iconURL          = "png/ui/windows/ActivitysWindow/RobMagic/reward_type_" .. currentRobType .. ".png"
                thisGroup:RetainImage(iconURL)
                itemIcon:setImage(iconURL)
                if currentRobType == 2 then
                    itemIcon:setSize(71,70)
                    itemIcon:setPosition(9,6)
                elseif currentRobType == 3 then
                    itemIcon:setSize(88,88)
                    itemIcon:setPosition(-4,-4)
                end
            end
        end
    end
end

function onShowRobMagicTip( self )
    local tag       = self:getTag()
    local itemId    = nil
    local iconURL   = ""
    local name      = ""
    local desc      = ""
    if RobMagicData.items[tag] ~= nil then
        itemId      = RobMagicData.items[tag].itemId
        iconURL     = GetItemImageByID(itemId)
        name        = GetItemBaseInfoById(itemId, "name")
        desc        = GetItemBaseInfoById(itemId, "desc1")
    else
        local rewardTypeJson    = nil
        local currentRobType    = nil
        rewardTypeJson          = DataCenterGetUserArchiveObjectString("activity_treasure&&" .. tag .. "&&type")
        if rewardTypeJson ~= nil then
            currentRobType      = json4lua_decode(rewardTypeJson)
            iconURL             = "png/ui/windows/ActivitysWindow/RobMagic/reward_type_" .. currentRobType .. ".png"
            name                = ""
            desc                = GetMultiLang("ml_ActivitysRobMagic&&reward_desc_" .. currentRobType)
        end
    end
    ShowToolTip(MainWindow, self, iconURL, name, desc,nil,nil,nil,tag)
end

function ConfigRobberIcon()
    if HasRoleViewRendered == false then
        local talent            = GetCardBaseInfoById(RoleCardID, "talent")
        local bgUrl, frameUrl   = GetCardFrameByQuality(talent)
        thisGroup:RetainImage(bgUrl)
        thisGroup:RetainImage(frameUrl)
        RobberBg:setImage(bgUrl)
        RobberFrame:setImage(frameUrl)
        local cardIcon          = "png/role/" .. RoleResIDFilter(RoleResID) .. "/portrait/" .. "3.png"
        thisGroup:RetainImage(cardIcon)
        RobberIcon:setImage(cardIcon)
    end
end

function RobberStartRun()
    if StepCounter >= DiceRandomaCount then
        MainWindow:setEnable(true)
        DiceIcon:setHide(true)
        RobButton:setHide(false)
        BuyDiceView:setHide(false)
        RobCountView:setHide(false)

        if RobberCurrentPos == 1 and HasRobRefreshed == false then
            StartToRefreshRewards()
        elseif RobberCurrentPos ~= 1 then
            local tag                   = tostring(RobMagicData.currPos)
            local itemId                = nil
            local count                 = 0
            local messageInfo           = GetMultiLang("ml_GeneralLang&&got_rewards")
            if RobMagicData.items[tag] ~= nil then
                itemId                  = RobMagicData.items[tag].itemId
                count                   = RobMagicData.items[tag].count
                if TripleReward == true then
                    count               = count * 3
                    TripleReward        = false
                end
                messageInfo             = messageInfo .. GetItemBaseInfoById(itemId, "name") .. "　x　" .. count
            else
                local rewardTypeJson    = nil
                local currentRobType    = nil
                rewardTypeJson          = DataCenterGetUserArchiveObjectString("activity_treasure&&" .. tag .. "&&type")
                if rewardTypeJson ~= nil then
                    currentRobType      = json4lua_decode(rewardTypeJson)
                    messageInfo         = messageInfo .. GetMultiLang("ml_ActivitysRobMagic&&reward_desc_" .. currentRobType)
                    if tonumber(currentRobType) == tonumber(REWARD_TYPE_DICE) then
                        DockActions             = DockActions + 1
                        SendActionsEvent()
                    end
                end
            end

            ShowFloatMessage(messageInfo, 1)
        end
        return
    end
    if StepCounter > 0 and RobberCurrentPos == 1 and HasRobRefreshed == false then
        StartToRefreshRewards()
    else
        MoveRobberPos()
    end
end

function StartToRefreshRewards()
    HasRobRefreshed         = true
    local itemId            = StartingPointReward
    local itemCount         = StartingPointCount
    ShowFloatMessage( GetMultiLang2("ml_ActivitysRobMagic&&refresh_rewards", 2,  GetItemBaseInfoById(itemId, "name"), itemCount), 2 )
    for i, currentObj in ipairs(RobberRoadTable) do
        if RobMagicData.items[ tostring(i) ] ~= nil then
            local baseView  = currentObj.baseView
            baseView:setValueTrans(1, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.7, 0, "", "RobMagicHideTrans", "AfterRobMagicHideTrans", i)
        end
    end
end

function RobMagicHideTrans(ft, c, ud)
    local baseView = RobberRoadTable[ud].baseView
    baseView:setRenderScaleX(c)
end

function AfterRobMagicHideTrans(ft, c, ud)
    local baseView = RobberRoadTable[ud].baseView
    baseView:setValueTrans(0, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.7, 0, "", "RobMagicShowTrans", "AfterRobMagicShowTrans", ud)
    if ud == 1 then
        RefreshRobRewardsView()
    end
end

function RobMagicShowTrans(ft, c, ud)
    local baseView = RobberRoadTable[ud].baseView
    baseView:setRenderScaleX(c)
end

function AfterRobMagicShowTrans(ft, c, ud)
    if ud == 1 then
        RobberStartRun()
    end
end

function MoveRobberPos()
    StepCounter         = StepCounter + 1
    local nextPos       = RobberCurrentPos + 1
    if nextPos > 22 then
        nextPos         = 1
    end
    local currentView   = RobberRoadTable[RobberCurrentPos].baseView
    local nextView      = RobberRoadTable[nextPos].baseView
    local currentPosX   = currentView:getX()
    local currentPosY   = currentView:getY()
    local nextPosX      = nextView:getX()
    local nextPosY      = nextView:getY()
    RobberView:setValueTrans(currentPosX, nextPosX, TWEEN_TYPE_ELASTIC, TWEEN_TYPE_ELASTIC, 0.4, 0, "", "GoToRobberTransX", "", 0)
    RobberView:setValueTrans(currentPosY, nextPosY, TWEEN_TYPE_ELASTIC, TWEEN_TYPE_ELASTIC, 0.4, 0, "", "GoToRobberTransY", "AfterRobberTrans", 0)
    RobberView:setValueTrans(0.93, 1.0, TWEEN_TYPE_ELASTIC, TWEEN_TYPE_ELASTIC, 0.4, 0, "", "GoToRobberTransScale", "", 0)

    RobberCurrentPos    = nextPos
end

function GoToRobberTransX(ft, c, ud)
    RobberView:setX(c)
end

function GoToRobberTransY(ft, c, ud)
    RobberView:setY(c)
end

function GoToRobberTransScale(ft, c, ud)
    RobberView:setRenderScale(c)
end

function AfterRobberTrans(ft, c, ud)
    RobberStartRun()
end

function onRobMagicClicked( self )
    if RobMagicData.count > 0 then
        HasRobRefreshed     = false
        MainWindow:setEnable(false)
        StepCounter         = 0
        ParticleDiceView:setHide(false)
        RobButton:setHide(true)
        DiceIcon:setHide(true)
        BuyDiceView:setHide(true)
        RobCountView:setHide(true)
        ParticleDiceView:setParticleAciton("UI-zshaizi")
        ParticleDiceView:setParticleLoop(-1)

        local requestData           = {}
        requestData[1]              = "Activity.treasureDice"
        local requestDataJsonStr    = json4lua_encode( requestData )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "onRobMagicCallBack", 1)
    else
        --ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_ActivitysRobMagic&&dice_not_enough"), nil, nil, onBuyDiceClicked, nil )
        onBuyDiceClicked()
    end
end

function onRobMagicCallBack(event, is)
    local ec                = is:readInt()
    local ud                = is:readInt()
    if ec == 0 then
        local dataJson          = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData      = json4lua_decode(dataJson)
        StartingPointReward     = RobMagicData.items["1"].itemId
        StartingPointCount      = RobMagicData.items["1"].count
        DiceRandomaCount        = callBackData.point
        RobMagicData.count      = callBackData.treasure.count
        RobMagicData.items      = callBackData.treasure.items
        if callBackData.treasure.doubleBuff > 0 then
            TripleReward        = true
        end
        RobMagicData.currPos    = callBackData.treasure.currPos
        ParticleDiceView:setParticleLoop(1)
        ParticleDiceView:setParticleCallback("onDiceCallBack")
        RefreshRobCountView()
        RefreshRobMagicActions()

        DockActions             = DockActions - 1
        SendActionsEvent()
    else
        ParticleDiceView:setParticleLoop(1)
        MainWindow:setEnable(true)
        DiceIcon:setHide(true)
        RobButton:setHide(false)
        BuyDiceView:setHide(false)
        RobCountView:setHide(false)
        ShowErrorCodeMessage(ec)
    end
end

function onDiceCallBack()
    ParticleDiceView:setHide(true)
    local diceURL       = "png/ui/windows/ActivitysWindow/RobMagic/dice_" .. DiceRandomaCount .. ".png"
    thisGroup:RetainDynamicImage(diceURL)
    DiceIcon:setImage(diceURL)
    DiceIcon:setHide(false)
    RobberStartRun()
end

function onBuyDiceClicked( self )
    DiceCost = math.ceil( (math.pow(RobMagicData.buyCount, BuyDiceMod1) * BuyDiceMod2 + BuyDiceMod3) / 10 ) * 10
    ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_ActivitysRobMagic&&buy_dice_hint", 2, DiceCost, BuyDiceCount), nil, nil, onGotoBuyDice, nil )
end

function onGotoBuyDice()
    if PlayerInfo.coin < DiceCost then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
    else
        MainWindow:setEnable(false)
        local requestData           = {}
        requestData[1]              = "Activity.treasureBuy"
        local requestDataJsonStr    = json4lua_encode( requestData )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "onBuyDiceCallBack", 1)
    end
end

function onBuyDiceCallBack(event, is)
    local ec                = is:readInt()
    local ud                = is:readInt()
    if ec == 0 then
        local dataJson      = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData      = json4lua_decode(dataJson)
        RobMagicData.count      = callBackData.count
        RobMagicData.buyCount   = callBackData.buyCount
        ConfigPlayerInfo()
        RefreshRobCountView()
        RefreshRobMagicActions()
        DockActions             = DockActions + BuyDiceCount
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RobMagicLinkCallBack( self )
    XCLOG("RobMagicLinkCallBack lalala")
    sendEvent( EVENT_SHOW_MAGIC_TIP, nil, "BookWindow", true )
    ShowWindowByName("BookWindow", true)
end

function onCheckRobMagicRule( self )
    RuleTitle:setText( GetMultiLang("ml_ActivitysRobMagic&&robMagic_title") )
    RuleInfo:rtClear()
    RuleInfo:rtAppendText(GetMultiLang("ml_ActivitysRobMagic&&robMagic_rule"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
    RuleInfo:rtSetCenter(true)
    RuleInfoView:setHide(false)
end

function RefreshRobMagicActions()
    local ACTIVITYSIndeX= ACTIVITYS_ROB_MAGIC
    if HeroSendFunctionEnable() == false then
        ACTIVITYSIndeX = ACTIVITYSIndeX - 1
    end
    RobActions = RobMagicData.count
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYSIndeX] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], RobActions)
    end
end

--刷新dock提示
function RefreshDockRobMagicActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_ROB_MAGIC] then
        return
    end
    GetRobMagicData()
    DockActions = DockActions + RobMagicData.count
end






