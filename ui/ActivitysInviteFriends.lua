-- *************************************************
-- 邀请好友功能
-- *************************************************

InviteFriendsBaseView = nil
InviteFriendsTipInfo = nil
InviteData = nil
InviteRewardsView = nil
GetInviteRewardId = nil
InviteActions = nil

function ShowInviteFriendsPage(currentPageView)
    if currentPageView ~= nil then
        InviteFriendsBaseView = currentPageView
    end
    ConfigInviteData()
    if HasPagesRendered == false then
        ConfigInviteFriendsBg()
    end
    ConfigInviteRewards()
end

function ConfigInviteData()
    local inviteDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&invite_data")
    if inviteDataJson ~= nil then
        InviteData = json4lua_decode(inviteDataJson)
    else
        InviteData = {}
        InviteData.inviteNum = 0
        InviteData.inviteReward = {}
    end
end

function ConfigInviteFriendsBg()
    AddImageView( InviteFriendsBaseView, "bg", 27, 101, 491, 481, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_bg.png")
    AddImageView( InviteFriendsBaseView, "rope1", 56, 0, 31, 142, false, true, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_rope.png")
    AddImageView( InviteFriendsBaseView, "rope2", 456, 0, 31, 142, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_rope.png")
    
    AddImageView( InviteFriendsBaseView, "profileImage", 443, 269, 243, 280, false, false, false, "png/role/" .. RoleResIDFilter("taoguliuxianhua2") .. "/portrait/1.png")
    AddImageView( InviteFriendsBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( InviteFriendsBaseView, "des", 504, 530, 93, 22, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/role_des.png")
    AddImageView( InviteFriendsBaseView, "name", 469, 558, 98, 29, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/role_name.png")
    
    AddImageView( InviteFriendsBaseView, "tipBg", 171, 38, 372, 161, false, false, false, "png/ui/windows/ActivitysWindow/tip_bg_big.png")
    InviteFriendsTipInfo = AddRichTextView( InviteFriendsBaseView, "tipInfo", 191, 43, 330, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    InviteFriendsTipInfo:rtClear()
    InviteFriendsTipInfo:rtAppendText("少侠，都说出外靠朋友，行走江湖若是没有三五好友相伴是多么孤独啊。若是你能邀请一些小伙伴来，那在下...嘻嘻~~", FONT_TYPE, FONT_SIZE, "ffffffff", "")
    
    AddImageView( InviteFriendsBaseView, "inviteDes", 54, 173, 430, 50, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_des.png")
    AddImageView( InviteFriendsBaseView, "numberBg", 45, 233, 456, 71, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_number_bg.png")
    AddImageView( InviteFriendsBaseView, "hint", 60, 256, 70, 25, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_hint.png")
    AddLabelView( InviteFriendsBaseView, "inviteNumber", 126, 246, 236, 40, AlignCenter,"Default-30", 30, "ffffffff", false, PlayerInfo.hashKey )
    local copyButton = AddButtonView( InviteFriendsBaseView, "copyButton", 366, 253, 121, 30, "onCopyClicked", FONT_TYPE, FONT_SIZE, "ffffffff", false, "", "png/ui/windows/ActivitysWindow/InviteFriends/copy_btn.png", "png/ui/windows/ActivitysWindow/InviteFriends/copy_btn_on.png" )
    copyButton:setDefaultClick(false)
    AddImageView( InviteFriendsBaseView, "inviteTitle", 171, 337, 190, 31, false, false, false, "png/ui/windows/ActivitysWindow/InviteFriends/invite_title.png")
    AddLabelView( InviteFriendsBaseView, "name", 50, 508, 423, 40, AlignCenter,"Default-30", 30, "ffffffff", false, "您已邀请"  .. InviteData.inviteNum .. "人，继续加油呦！" )
    
    InviteRewardsView = AddView( InviteFriendsBaseView, "baseView", 61, 376, 400, 83, false, false )
end

function onCopyClicked( self )
    copyToSystemPasteBoard(PlayerInfo.hashKey)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "复制成功" )
    bos:writeInt( 1 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end

function ConfigInviteRewards()
    InviteActions = 0
    InviteRewardsView:deleteAllSubView()
    InviteRewardXposition = 0
    InviteRewardYposition = 0
    InviteRewardGap = 25
    for i=3, 6 do
        local inviteBaseJson = DataCenterGetUserArchiveObjectString("activity_packs&&" .. i)
        local inviteBaseInfo = json4lua_decode(inviteBaseJson)
        RenderInviteRewards(inviteBaseInfo)
    end
end

function RenderInviteRewards( currentInviteInfo )
    local baseView = AddView( InviteRewardsView, "baseView", InviteRewardXposition, InviteRewardYposition, 83, 83, false, false )
    local subView = AddView( baseView, "subView", 0, 0, 83, 83, false, false )
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. tostring(currentInviteInfo.giftId))
    local itemBase = json4lua_decode(itemBaseJson)
    local itemBg = AddImageView( subView, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
    local itemImage = AddImageView( subView, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageUrl(itemBase.type,itemBase.icon))
    --local nameLabel = AddLabelView( subView, "name", 0, 2, 82, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, itemBase.name )
    AddLabelView( subView, "name", 0, 85, 85, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "邀请"  .. currentInviteInfo.inviteNum .. "人" )
    
    local gotRewardFlag = AddImageView( baseView, "gotRewardFlag", 20, 20, 45, 41, false, false, false, "png/ui/icons/check_mark.png")
    local rewardFlag = AddImageView( subView, "rewardFlag", -8, 10, 101, 55, false, false, false, "png/ui/windows/ActivitysWindow/LevelRewards/reach_icon.png")
    AddButtonView( baseView, currentInviteInfo.giftId, 0, 0, 83, 83, "onInviteGiftTipClicked", "", 10, "", false, "", "", "",1)
    if InviteData.inviteNum >= currentInviteInfo.inviteNum then
        local hasGotReward = false
        for i, currentValue in ipairs(InviteData.inviteReward) do
            if tonumber(currentInviteInfo.id) == tonumber(currentValue) then
                hasGotReward = true
                break
            end
        end
        if hasGotReward == true then
            gotRewardFlag:setHide(false)
            rewardFlag:setHide(true)
            subView:enableBrightnessDecay(0.3)
        else
            gotRewardFlag:setHide(true)
            subView:disableBrightnessDecay()
            rewardFlag:setHide(false)
            local getRewardButton = AddButtonView( baseView, currentInviteInfo.id, 0, 0, 83, 83, "onGetRewardClicked", "", 10, "", false)
            getRewardButton:setDefaultClick(false)
            InviteActions = InviteActions + 1
        end
    else
        gotRewardFlag:setHide(true)
        rewardFlag:setHide(true)
        subView:disableBrightnessDecay()
    end
    
    InviteRewardXposition = InviteRewardXposition + 83 + InviteRewardGap
    RefreshInviteActions()
end

function onInviteGiftTipClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function onGetRewardClicked( self )
    GetInviteRewardId = self:getTag()
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawInvitePack"
    requestData[2] = {tonumber(GetInviteRewardId)}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetInviteRewardsCallBack", 1)
end

function onGetInviteRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        table.insert(InviteData.inviteReward, tonumber(GetInviteRewardId))
        ConfigPlayerInfo()
        ConfigInviteRewards()
        ShowInviteRewards()
        UpdateDateCenterForInviteData()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ShowInviteRewards()
    local levelRewardsJson = DataCenterGetUserArchiveObjectString("activity_packs&&" .. GetInviteRewardId .. "&&items")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( levelRewardsJson )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
end

function UpdateDateCenterForInviteData()
    DataCenterUpdateUserArchiveObject("UserArchive&&invite_data", json4lua_encode(InviteData))
end

function RefreshInviteActions()
    ChangeRedPointNumByViewId(ActionHintViewTable[10], InviteActions)
end