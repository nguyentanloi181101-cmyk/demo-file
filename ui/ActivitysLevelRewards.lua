-- *************************************************
-- 等级奖励功能
-- *************************************************

LevelRewardsBaseView = nil
LevelRewardsData = nil
LevelRewardsListView = nil
RewardClearHint = nil
LevelRewardTipInfo = nil
LevelIndex = nil
LevelRewardsActions = nil
DockLevelActions = 0
LevelGetIconViewTable = nil
LevelGetIconTransIDs = nil

function ShowLevelRewardsPage(currentPageView)
    if currentPageView ~= nil then
        LevelRewardsBaseView = currentPageView
    end
    ConfigLevelRewardsData()
    if HasPagesRendered == false then
        ConfigLevelRewardsBg()
    end
    ConfigRewardsList()
    RefreshLevelRewardsActions()
end

function ConfigLevelRewardsData()
    LevelRewardsData = ActivityData.data.rewards
end

function ConfigLevelRewardsBg()
    AddImageView( LevelRewardsBaseView, "rewardsBg", 36, 60, 554, 518, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/level_rewards_bg.png")
    AddImageView( LevelRewardsBaseView, "ropeRight", 510, -50, 121, 166, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/rope.png")
    AddImageView( LevelRewardsBaseView, "ropeLeft", 0, -50, 121, 166, false, true, false, "png/ui/windows/ActivitysWindow/LevelRewards/rope.png")
    AddImageView( LevelRewardsBaseView, "rewardsBg", 92, 78, 453, 125, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/level_rewards_des.png")
    
    AddImageView( LevelRewardsBaseView, "profileImage", 417, 317, 211, 220, false, false, false, "png/role/" .. RoleResIDFilter("xiaoyezhu3") .. "/portrait/1.png")
    AddImageView( LevelRewardsBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( LevelRewardsBaseView, "des", 504, 530, 94, 22, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/role_des.png")
    AddImageView( LevelRewardsBaseView, "name", 469, 558, 98, 28, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/role_name.png")

    RewardClearHint = AddLabelView( LevelRewardsBaseView, "hint", 50, 364, 438, 35, AlignCenter,"Default-24", 24, FONT_COLOR_RED, true, GetMultiLang("ml_ActivitysLevelRewards&&got_all_rewards") )
    
    AddImageView( LevelRewardsBaseView, "tipBg", 370, 174, 222, 161, false, false, false, "png/ui/windows/ActivitysWindow/tip_bg_small.png")
    LevelRewardTipInfo = AddRichTextView( LevelRewardsBaseView, "tipInfo", 387, 179, 195, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )

    LevelRewardsListView = AddView( LevelRewardsBaseView, "rewardsView", 60, 221, 510, 314, false, false )
end

function ConfigRewardsList()
    LevelGetIconViewTable = {}
    ClearLevelRewardsTransIDs()
    LevelRewardsActions = 0
    LevelRewardsListView:deleteAllSubView()
    local isGettingData = true
    local hasNoReward = true
    local index = 1
    local flag = 0
    local YPosition = 0
    while isGettingData do
        local hasGotReward = false
        for i, currentValue in ipairs(LevelRewardsData) do
            if index == tonumber(currentValue) then
                hasGotReward = true
            end
        end
        if hasGotReward == false then
            local levelRewardsJson = DataCenterGetUserArchiveObjectString("activity_rewards&&" .. tostring(index))
            local levelRewardsBaseData = nil
            if levelRewardsJson ~= nil then
                levelRewardsBaseData = json4lua_decode(levelRewardsJson)
            end
            if levelRewardsBaseData == nil then
                isGettingData = false
                break
            else
                hasNoReward = false
                local rewardItemView = AddView( LevelRewardsListView, "rewardItemView", 0, YPosition, 510, 100, false, false )
                local xPosition = 30
                local sortIndex = 1
                local levelRewardsTable = {}
                for key in pairs(levelRewardsBaseData.items) do
                    local sortId = GetItemBaseById(key,"sortId")
                    table.insert(levelRewardsTable,levelRewardsBaseData.items[key])
                    levelRewardsTable[sortIndex].sortId = sortId
                    sortIndex = sortIndex + 1
                end
                table.sort(levelRewardsTable,SortRewardBySortId)
                for i,currentRewardItem in pairs(levelRewardsTable) do
                    local itemType = GetItemBaseById(currentRewardItem.id,"type")
                    local itemIcon = GetItemBaseById(currentRewardItem.id,"icon")
                    AddImageView( rewardItemView, "itemBg", xPosition, 10, 83, 83, false, false, false, "png/ui/frames/item_bg.png",true)
                    AddImageView( rewardItemView, "itemImage", xPosition+5, 15, 72, 72, false, false, false, GetItemImageUrl(itemType,itemIcon),true)
                    AddLabelView( rewardItemView, "count", xPosition, 68, 83, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, "x" ..  currentRewardItem.value)
                    local tipButton = AddButtonView( rewardItemView, currentRewardItem.id, xPosition, 10, 83, 83, "OnFlowerItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
                    tipButton:setDefaultClick(false)
                    xPosition = xPosition + 100
                end
                local levelHintLabel = AddLabelView( rewardItemView, "giftName", 100, 7, 126, 35, AlignLeft,"Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang2("ml_ActivitysLevelRewards&&levelGet",1,levelRewardsBaseData.requireLevel))
                levelHintLabel:setEnable(false)
                local reachIcon = AddImageView( rewardItemView, "reachIcon", 105, 30, 137, 32, false, false, false, "png/ui/words/click_to_get.png",true)
                if PlayerInfo.level >= levelRewardsBaseData.requireLevel then
                    reachIcon:setHide(false)
                    levelHintLabel:setHide(true)
                    local getLevelRewardButton = AddButtonView( rewardItemView, tostring(index), 0, 0, 510, 100, "OnGetLevelRewards", "", 10, "", false)
                    getLevelRewardButton:setDefaultClick(false)
                    LevelRewardsActions = LevelRewardsActions + 1
                    table.insert(LevelGetIconViewTable, reachIcon)
                    LevelGetIconHideTrans(nil,nil,#LevelGetIconViewTable)
                else
                    reachIcon:setHide(true)
                    levelHintLabel:setHide(false)
                end

                YPosition = YPosition + 107
                flag = flag + 1
                if flag >= 3 then
                    isGettingData = false
                    break
                end
            end
        end
        index = index + 1
    end
    local fontType = FONT_TYPE
    local fontSize = FONT_SIZE
    if ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        fontType = "Default-18"
        fontSize = 18
    end
    LevelRewardTipInfo:rtClear()
    if hasNoReward then
        RewardClearHint:setHide(false)
        LevelRewardTipInfo:rtAppendText(GetMultiLang("ml_ActivitysLevelRewards&&rewards_tip_over"), fontType, fontSize, "ffffffff", "")
    else
        RewardClearHint:setHide(true)
        LevelRewardTipInfo:rtAppendText(GetMultiLang("ml_ActivitysLevelRewards&&rewards_tip"), fontType, fontSize, "ffffffff", "")
    end
end

function SortRewardBySortId(a,b)
    return a.sortId < b.sortId
end

function LevelGetIconHideTrans( ft, c, ud )
    local transView = LevelGetIconViewTable[ud]
    if transView ~= nil then
        local transID = transView:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 0.4, 0, "", "LevelGetIconGoToHideTrans", "LevelGetIconShowTrans",ud)
        table.insert(LevelGetIconTransIDs,transID)
    end
end

function LevelGetIconGoToHideTrans(ft, c, ud)
	LevelGetIconViewTable[ud]:setAlpha(c)
end
function LevelGetIconShowTrans(ft, c, ud)
    local transView = LevelGetIconViewTable[ud]
    if transView ~= nil then
        LevelGetIconTransIDs[ud] = transView:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 1, 0, "", "LevelGetIconGoToShowTrans", "LevelGetIconHideTrans",ud)
    end
end
function LevelGetIconGoToShowTrans(ft, c, ud)
	LevelGetIconViewTable[ud]:setAlpha(c)
end

function ClearLevelRewardsTransIDs()
    if LevelGetIconTransIDs ~= nil then
        for i, currentTransID in ipairs(LevelGetIconTransIDs) do
            cancelViewAnimation(currentTransID)
        end
    end
    LevelGetIconTransIDs = {}
end

function OnGetLevelRewards( self )
    LevelIndex = self:getTag()
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawRewards"
    requestData[2] = {tonumber(LevelIndex)}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetLevelRewardsCallBack", 1)
end

function onGetLevelRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        LevelRewardsActions = LevelRewardsActions - 1
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        ActivityData.data.rewards = callBackData.rewards
        LevelRewardsData = ActivityData.data.rewards
        ConfigPlayerInfo()
        ConfigRewardsList()
        ShowLevelRewards()
        RefreshLevelRewardsActions()
        RefreshTreasureBoxStatus()
        
        DockActions = DockActions - DockLevelActions
        RefreshDockLevelRewardsActions()
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ShowLevelRewards()
    local levelRewardsJson = DataCenterGetUserArchiveObjectString("activity_rewards&&" .. LevelIndex .. "&&items")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( levelRewardsJson )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
end

function RefreshLevelRewardsActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_LEVEL_REWARDS] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_LEVEL_REWARDS], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_LEVEL_REWARDS], LevelRewardsActions)
    end
end

--刷新dock提示
function RefreshDockLevelRewardsActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_LEVEL_REWARDS] then
        return
    end
    ConfigLevelRewardsData()
    local isGettingData = true
    local flag = 0
    local index = 1
    DockLevelActions = 0
    while isGettingData do
        local hasGotReward = false
        for i, currentValue in ipairs(LevelRewardsData) do
            if index == tonumber(currentValue) then
                hasGotReward = true
            end
        end
        if hasGotReward == false then
            local levelRewardsJson = DataCenterGetUserArchiveObjectString("activity_rewards&&" .. tostring(index))
            local levelRewardsBaseData = nil
            if levelRewardsJson ~= nil then
                levelRewardsBaseData = json4lua_decode(levelRewardsJson)
            end
            if levelRewardsBaseData == nil then
                isGettingData = false
                break
            else
                XCLOG("levelRewardsBaseData.requireLevel: " .. levelRewardsBaseData.requireLevel)
                if PlayerInfo.level >= levelRewardsBaseData.requireLevel then
                    DockLevelActions = DockLevelActions + 1
                end
                flag = flag + 1
                if flag >= 3 then
                    isGettingData = false
                    break
                end
            end
        end
        index = index + 1
    end
    DockActions = DockActions + DockLevelActions
end
