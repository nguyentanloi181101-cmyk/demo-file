-- *************************************************
-- 浇花功能
-- *************************************************

FlowersBaseView         = nil
FlowerHintInfo          = nil
FlowerDay30Data         = nil
FlowerActions           = nil
FlowerRewardTable       = nil
FlowerRewardViewTable   = nil
FlowerRewardsListView   = nil
FlowerCheckButton       = nil
HasWatered              = false

Flowers7Info = {}
Flowers7Info[1] = {}
Flowers7Info[1].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_1.png"
Flowers7Info[1].width = 87
Flowers7Info[1].height = 116
Flowers7Info[1].xOffset = 5

Flowers7Info[2] = {}
Flowers7Info[2].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_2.png"
Flowers7Info[2].width = 87
Flowers7Info[2].height = 116
Flowers7Info[2].xOffset = 5

Flowers7Info[3] = {}
Flowers7Info[3].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_3.png"
Flowers7Info[3].width = 101
Flowers7Info[3].height = 129
Flowers7Info[3].xOffset = 11

Flowers7Info[4] = {}
Flowers7Info[4].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_4.png"
Flowers7Info[4].width = 117
Flowers7Info[4].height = 137
Flowers7Info[4].xOffset = 15

Flowers7Info[5] = {}
Flowers7Info[5].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_5.png"
Flowers7Info[5].width = 135
Flowers7Info[5].height = 125
Flowers7Info[5].xOffset = 0

Flowers7Info[6] = {}
Flowers7Info[6].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_6.png"
Flowers7Info[6].width = 208
Flowers7Info[6].height = 137
Flowers7Info[6].xOffset = -12

Flowers7Info[7] = {}
Flowers7Info[7].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_7.png"
Flowers7Info[7].width = 227
Flowers7Info[7].height = 144
Flowers7Info[7].xOffset = 0

Flowers7Info[8] = {}
Flowers7Info[8].url = "png/ui/windows/ActivitysWindow/Flowers/flower_7_8.png"
Flowers7Info[8].width = 199
Flowers7Info[8].height = 155
Flowers7Info[8].xOffset = 5

Flowers30Info = {}
Flowers30Info[1] = {}
Flowers30Info[1].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_1.png"
Flowers30Info[1].width = 169
Flowers30Info[1].height = 82
Flowers30Info[1].xOffset = 0

Flowers30Info[2] = {}
Flowers30Info[2].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_2.png"
Flowers30Info[2].width = 176
Flowers30Info[2].height = 91
Flowers30Info[2].xOffset = 7

Flowers30Info[3] = {}
Flowers30Info[3].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_3.png"
Flowers30Info[3].width = 174
Flowers30Info[3].height = 99
Flowers30Info[3].xOffset = 8

Flowers30Info[4] = {}
Flowers30Info[4].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_4.png"
Flowers30Info[4].width = 166
Flowers30Info[4].height = 98
Flowers30Info[4].xOffset = 3

Flowers30Info[5] = {}
Flowers30Info[5].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_5.png"
Flowers30Info[5].width = 167
Flowers30Info[5].height = 104
Flowers30Info[5].xOffset = 0

Flowers30Info[6] = {}
Flowers30Info[6].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_6.png"
Flowers30Info[6].width = 172
Flowers30Info[6].height = 109
Flowers30Info[6].xOffset = 5

Flowers30Info[7] = {}
Flowers30Info[7].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_7.png"
Flowers30Info[7].width = 180
Flowers30Info[7].height = 141
Flowers30Info[7].xOffset = -3

Flowers30Info[8] = {}
Flowers30Info[8].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_8.png"
Flowers30Info[8].width = 176
Flowers30Info[8].height = 167
Flowers30Info[8].xOffset = -2

Flowers30Info[9] = {}
Flowers30Info[9].url = "png/ui/windows/ActivitysWindow/Flowers/flower_30_9.png"
Flowers30Info[9].width = 192
Flowers30Info[9].height = 172
Flowers30Info[9].xOffset = 4

DynamicFlowerRewardId   = nil
HasFlowerRendered       = false
FlowerStartTime         = 1415548800

function ShowFlowersPage(currentPageView)
    FlowerActions = 0
    if currentPageView ~= nil then
        FlowersBaseView = currentPageView
    end
    ConfigFlowersData()
    ConfigWateredStatus()
    if HasPagesRendered == false then
        ConfigFlowersBg()
    end
    if HasFlowerRendered == false then
        ConfigFlowerRewardsList()
        HasFlowerRendered = true
    end
    RefreshFlowersStatus()
    RefreshFlowerActions()
    RefreshResetFlowersButton()
    XCLOG("FlowerStartTime: " .. FlowerStartTime)
end

function ConfigFlowersData()
    if IsPlatFormAndroid() == true then
        FlowerStartTime = 1415548800
    elseif ChannelID == CHANNEL_WIN_PHONE_8 then
        FlowerStartTime = 1418832000
    end
    FlowerDay30Data                 = ActivityData.data.flower_day30
    if FlowerDay30Data.count > 15 then
        FlowerDay30Data.count       = 15
    end
    if FlowerDay30Data.currTurn == nil then
        local currentTime           = DataCenterGetServerTime()
        local cycleTime             = 86400 * 15
        local latestcurrTurn        = math.ceil( (currentTime - FlowerStartTime) / cycleTime )
        FlowerDay30Data.currTurn    = latestcurrTurn
    end
end

function ConfigWateredStatus()
    local serverTime        = DataCenterGetServerTime()
    local currentDayTime    = getCurrentDayStartTimeStamp() + GAME_DATA_REFRESH_TIME * 3600
    HasWatered              = false
    if serverTime <= currentDayTime then
        if FlowerDay30Data.waterTime >= currentDayTime - 86400 and FlowerDay30Data.waterTime < currentDayTime then
            HasWatered      = true
        end
    else
        if FlowerDay30Data.waterTime >= currentDayTime then
            HasWatered      = true
        end
    end
    if FlowerDay30Data.count >= 15 and HasWatered == false then
        FlowerDay30Data.currTurn = FlowerDay30Data.currTurn + 1
    end
    local dynamicFlowerRewardIdJson = DataCenterGetUserArchiveObjectString("flower_day30_reward&&" .. FlowerDay30Data.currTurn .. "&&itemId")
    if dynamicFlowerRewardIdJson ~= nil then
        DynamicFlowerRewardId       = json4lua_decode(dynamicFlowerRewardIdJson)
    end
end

function ConfigFlowersBg()
    AddImageView( FlowersBaseView, "bg", 0, 390, 640, 358, false, false, false, "png/ui/windows/ActivitysWindow/Flowers/flowersBg.png")
    AddImageView( FlowersBaseView, "profileImage", 400, 340, 282, 414, false, false, false, "png/role/" .. RoleResIDFilter("wangyuyan3") .. "/portrait/1.png")
    AddImageView( FlowersBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( FlowersBaseView, "des", 504, 530, 95, 22, false, false, false, "png/ui/windows/ActivitysWindow/Flowers/role_des.png")
    AddImageView( FlowersBaseView, "name", 469, 558, 66, 26, false, false, false, "png/ui/windows/ActivitysWindow/Flowers/role_name.png")
    AddImageView( FlowersBaseView, "checkDes", 172, 30, 285, 41, false, false, false, "png/ui/windows/ActivitysWindow/Flowers/check_flower_des.png")

    Flowers7View            = AddView( FlowersBaseView, "flowers7View", 50, 445, 185, 125, false, false )
    Flowers30View           = AddView( FlowersBaseView, "flowers30View", 248, 445, 185, 125, false, false )

    Flower7Image            = AddImageView( Flowers7View, "flower7", 0, 0, 0, 0, false, false, false, "")
    Flower30Image           = AddImageView( Flowers30View, "flower30", 0, 0, 0, 0, false, false, false, "")
    
    FlowerRewardsListView   = AddView( FlowersBaseView, "flowerRewardsView", 84, 77, 465, 265, false, false )
    
    FlowersButtonView       = AddView( FlowersBaseView, "flowersButtonView", 164, 350, 295, 69, false, false )
    FlowerCheckButton       = AddButtonView( FlowersButtonView, "checkButton", 0, 0, 295, 69, "onFlower30Clicked", "", 10, nil, false, "", "png/ui/generalButtons/get_reward_btn.png", "png/ui/generalButtons/get_reward_btn_on.png" )
    FlowerCheckButton:setDefaultClick(false)
    FlowerCheckImage        = AddImageView( FlowersButtonView, "check", 79, 18, 137, 34, false, false, false, "png/ui/windows/ActivitysWindow/Flowers/check_icon.png")
    AddLabelView( FlowersBaseView, "gameHint", 0, 425, 620, 24, AlignCenter,"Default-24", 24, FONT_COLOR_GREEN, false, GetMultiLang("ml_GeneralLang&&game_refresh_hint") )

    ResetFlowerRewardView   = AddView( FlowersBaseView, "ResetFlowerRewardView", 60, 350, 95, 96, false, false )
    local resetBtn          = AddButtonView( ResetFlowerRewardView, "resetBtn", 0, 0, 95, 96, "onResetFlowerRewards", "", 10, nil, false, "", "png/ui/windows/HitPotWindow/refresh_btn.png", "png/ui/windows/HitPotWindow/refresh_btn.png" )
    resetBtn:setDefaultClick(false)
end

function ConfigFlowerRewardsList()
    local isGettingData     = true
    local XPosition         = 0
    local YPosition         = 0
    local GapX              = 12
    local GapY              = 8
    local RewardItemWidth   = 83
    local RewardItemHeight  = 83
    local index             = 1
    local rewardID          = nil
    local rewardCount       = nil
    FlowerRewardTable       = {}
    FlowerRewardViewTable   = {}
    FlowerRewardsListView:deleteAllSubView()
    for i=1, 15 do
        local flowerRewardJson      = DataCenterGetUserArchiveObjectString("activity_flower_day30&&" .. i .. "&&rewards")
        local flowerRewardBaseData  = nil
        if flowerRewardJson ~= nil then
            flowerRewardBaseData    = json4lua_decode(flowerRewardJson)
            XCLOG("flowerRewardJson: " .. flowerRewardJson)
        end
        if flowerRewardBaseData ~= nil then
            for rewardKey in pairs(flowerRewardBaseData) do
                if tonumber(rewardKey) == -1 then
                    rewardID        = DynamicFlowerRewardId
                else
                    rewardID        = rewardKey
                end
                rewardCount         = flowerRewardBaseData[rewardKey].value
                break
            end

            local baseview          = AddView( FlowerRewardsListView, "", XPosition, YPosition, RewardItemWidth, RewardItemHeight, false, false )
            local subBaseview       = AddView( baseview, "", 0, 0, RewardItemWidth, RewardItemHeight, false, false )
            local itemBaseJson      = DataCenterGetUserArchiveObjectString("item_base&&" .. rewardID)
            local itemBase          = json4lua_decode(itemBaseJson)
            local itemBg            = AddImageView( subBaseview, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
            local itemImage         = AddImageView( subBaseview, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageUrl(itemBase.type,itemBase.icon))
            local countInfo         = "x" .. rewardCount
            local countLabel        = AddLabelView( subBaseview, "count", 0, 8, 80, 22, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
            local tipButton         = AddButtonView( subBaseview, rewardID, 0, 0, 83, 100, "OnFlowerItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
            tipButton:setDefaultClick(false)
            local flagImage         = AddImageView( baseview, "flagImage", 38, 42, 45, 41, false, false, false, "png/ui/icons/check_mark.png")
            
            table.insert(FlowerRewardViewTable, subBaseview)
            table.insert(FlowerRewardTable, flagImage)
            if index%5 == 0 then
                index               = 1
                XPosition           = 0
                YPosition           = YPosition + RewardItemHeight + GapY
            else
                index               = index + 1
                XPosition           = XPosition + RewardItemWidth + GapX
            end
        end
    end
end

function OnFlowerItemClicked( self )
    local id                    = self:getTag()
    local itemBaseJson          = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    local currentItemInfo       = json4lua_decode(itemBaseJson)
    local iconURL               = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function RefreshFlowersStatus()
    local flower7Index          = nil
    local flower30Index         = nil
    if FlowerDay30Data.count <= 7 then
        flower7Index            = FlowerDay30Data.count + 1
        flower30Index           = 1
    else
        flower7Index            = 8
        flower30Index           = FlowerDay30Data.count - 7 + 1
    end
    thisGroup:RetainDynamicImage(Flowers7Info[flower7Index].url)
    local xPosition = (Flowers7View:getWidth() - Flowers7Info[flower7Index].width)/2 + Flowers7Info[flower7Index].xOffset
    local yPosition = (Flowers7View:getHeight() - Flowers7Info[flower7Index].height)/2
    Flower7Image:setImage(Flowers7Info[flower7Index].url)
    Flower7Image:setPosition(xPosition,yPosition)
    Flower7Image:setSize(Flowers7Info[flower7Index].width, Flowers7Info[flower7Index].height)
    
    thisGroup:RetainDynamicImage(Flowers30Info[flower30Index].url)
    local xPosition = (Flowers30View:getWidth() - Flowers30Info[flower30Index].width)/2 + Flowers30Info[flower30Index].xOffset
    local yPosition = (Flowers30View:getHeight() - Flowers30Info[flower30Index].height)/2
    Flower30Image:setImage(Flowers30Info[flower30Index].url)
    Flower30Image:setPosition(xPosition,yPosition)
    Flower30Image:setSize(Flowers30Info[flower30Index].width, Flowers30Info[flower30Index].height)
    
    if FlowerDay30Data.count >= 15 and HasWatered == false then
        FlowerDay30Data.count = 0
    end
    if HasWatered == true then
        FlowersButtonView:setEnable(false)
        FlowersButtonView:enableBrightnessDecay(0.3)
    else
        FlowerActions = FlowerActions + 1
        FlowersButtonView:setEnable(true)
        FlowersButtonView:disableBrightnessDecay()
    end
    for i=1, 15 do
        if i <= FlowerDay30Data.count then
            FlowerRewardTable[i]:setHide(false)
            FlowerRewardViewTable[i]:enableBrightnessDecay(0.3)
        else
            FlowerRewardTable[i]:setHide(true)
            FlowerRewardViewTable[i]:disableBrightnessDecay()
        end
    end
end

function onFlower30Clicked( self )
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.waterDay30"
    requestData[2] = {FlowerDay30Data.count+1}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onWater30FlowerCallBack", 1)
end

function onWater30FlowerCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        FlowerActions = FlowerActions - 1
        RefreshFlowerActions()
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        FlowerDay30Data.count = callBackData.flower_day30.count
        FlowerDay30Data.waterTime = callBackData.flower_day30.waterTime
        ConfigPlayerInfo()
        ConfigWateredStatus()
        RefreshFlowersStatus()
        DockActions = DockActions - 1
        SendActionsEvent()
        
        local rewardID = nil
        local rewardCount = nil
        local flowerRewardJson = DataCenterGetUserArchiveObjectString("activity_flower_day30&&" .. FlowerDay30Data.count .. "&&rewards")
        local flowerRewardBaseData = nil
        if flowerRewardJson ~= nil then
            flowerRewardBaseData = json4lua_decode(flowerRewardJson)
            XCLOG("flowerRewardJson: " .. flowerRewardJson)
        end
        if flowerRewardBaseData ~= nil then
            for rewardKey in pairs(flowerRewardBaseData) do
                if tonumber(rewardKey) == -1 then
                    rewardID        = DynamicFlowerRewardId
                else
                    rewardID        = rewardKey
                end
                rewardCount = flowerRewardBaseData[rewardKey].value
                break
            end
            local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. rewardID .. "&&name")
            local itemName = json4lua_decode(itemBaseJson)
            ShowFloatMessage(GetMultiLang("ml_GeneralLang&&got_rewards") .. itemName .. "x" .. rewardCount,2)
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshFlowerActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_FLOWERS] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_FLOWERS], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_FLOWERS], FlowerActions)
    end
end

function onFlower7TipClicked( self )
    if Flower7RewardBase ~= nil then
        local iconURL = GetItemImageUrl(Flower7RewardBase.type,Flower7RewardBase.icon)
        ShowToolTip(MainWindow, self, iconURL, Flower7RewardBase.name, Flower7RewardBase.desc1)
    end
end

function onFlower30TipClicked( self )
    if Flower7RewardBase ~= nil then
        local iconURL = GetItemImageUrl(Flower30RewardBase.type,Flower30RewardBase.icon)
        ShowToolTip(MainWindow, self, iconURL, Flower30RewardBase.name, Flower30RewardBase.desc1)
    end
end

function RefreshResetFlowersButton( )
    local currentTime       = DataCenterGetServerTime()
    local cycleTime         = 86400 * 15
    local latestcurrTurn    = math.ceil( (currentTime - FlowerStartTime) / cycleTime )
    XCLOG("latestcurrTurn: " .. latestcurrTurn)
    if FlowerDay30Data.currTurn < latestcurrTurn then
        ResetFlowerRewardView:setHide(false)
    else
        ResetFlowerRewardView:setHide(true)
    end
end

function onResetFlowerRewards( self )
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.resetDay30Reward"
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onResetFlowerRewardCallBack", 1)
end

function onResetFlowerRewardCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson      = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData  = json4lua_decode(dataJson)
        ActivityData.data.flower_day30  = callBackData.flower_day30
        ConfigFlowersData()
        ConfigWateredStatus()
        ConfigFlowerRewardsList()
        RefreshFlowersStatus()
        RefreshResetFlowersButton( )
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--刷新dock提示
function RefreshDockFlowerActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_FLOWERS] then
        return
    end
    ConfigFlowersData()
    local serverTime = DataCenterGetServerTime()
    local currentDayTime = getCurrentDayStartTimeStamp() + GAME_DATA_REFRESH_TIME * 3600
    local has30GotRewards = false
    if serverTime <= currentDayTime then
        if FlowerDay30Data.waterTime >= currentDayTime - 86400 and FlowerDay30Data.waterTime < currentDayTime then
            has30GotRewards = true
        end
    else
        if FlowerDay30Data.waterTime >= currentDayTime then
            has30GotRewards = true
        end
    end

    if has30GotRewards == false then
        DockActions = DockActions + 1
    end
end