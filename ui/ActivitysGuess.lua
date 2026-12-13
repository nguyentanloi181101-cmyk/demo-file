-- *************************************************
-- 猜大小功能
-- *************************************************

GuessBaseView = nil
ShaiziView = nil
GuessReadyIcon = nil
GuessSwordWin = nil
GuessKnifeWin = nil
BigChoosed = nil
SmallChoosed = nil
GuessTipInfo = nil
GuessData = nil
ActivityGuess = nil
GuessCount = 0
BigButton = nil
SmallButton = nil
GuessTimer = nil
GuessHintLabel = nil
GuessRewardView = nil
GuessRewardLabel = nil
GuessRewardCount = nil
GuessActions = nil
GuessedID = nil
GuessParticleFXView = nil
GuessCallBackData = nil
TotalGuessCount = 3

function ShowGuessPage(currentPageView)
    if currentPageView ~= nil then
        GuessBaseView = currentPageView
    end
    ConfigGuessData()
    if HasPagesRendered == false then
        ConfigGuessBg()
    end
    RefreshGuessHideStatus()
    RefreshGuessStatus()
end

function ConfigGuessData()
    GuessData = ActivityData.data.guess
end

function ConfigGuessBg()
    AddImageView( GuessBaseView, "profileImage", 400, 200, 304, 350, false, false, false, "png/role/" .. RoleResIDFilter("tianboguang2") .. "/portrait/1.png")
    AddImageView( GuessBaseView, "bg", 60, 164, 356, 435, false, false, false, "png/ui/windows/ActivitysWindow/Guess/guess_bg.png")
    AddImageView( GuessBaseView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( GuessBaseView, "des", 504, 530, 97, 24, false, false, false, "png/ui/windows/ActivitysWindow/Guess/role_des.png")
    AddImageView( GuessBaseView, "name", 469, 558, 95, 29, false, false, false, "png/ui/windows/ActivitysWindow/Guess/role_name.png")
    AddImageView( GuessBaseView, "big", 115, 452, 79, 71, false, false, false, "png/ui/windows/ActivitysWindow/Guess/big_point.png")
    BigChoosed = AddImageView( GuessBaseView, "big", 145, 490, 84, 74, true, false, false, "png/ui/windows/ActivitysWindow/Guess/choosed_icon.png")
    AddImageView( GuessBaseView, "small", 292, 452, 78, 74, false, false, false, "png/ui/windows/ActivitysWindow/Guess/small_point.png")
    SmallChoosed = AddImageView( GuessBaseView, "big", 322, 490, 84, 74, true, false, false, "png/ui/windows/ActivitysWindow/Guess/choosed_icon.png")

    ShaiziView = AddView( GuessBaseView, "shaiziView", 160, 245, 176, 130, false, false )
    GuessReadyIcon = AddImageView( ShaiziView, "point", 0, 0, 176, 130, false, false, false, "png/ui/windows/ActivitysWindow/Guess/sword_knife.png")
    GuessSwordWin = AddImageView( ShaiziView, "swordWin", 0, 0, 176, 130, false, false, false, "png/ui/windows/ActivitysWindow/Guess/big_win.png")
    GuessKnifeWin = AddImageView( ShaiziView, "knifeWin", 0, 0, 176, 130, false, false, false, "png/ui/windows/ActivitysWindow/Guess/small_win.png")
    GuessParticleFXView = ShaiziView:addControl("ParticleView")
    GuessParticleFXView:setTag("pv")
    GuessParticleFXView:setSize(10, 10)
    GuessParticleFXView:setPosition(70, 90)
    GuessParticleFXView:setHide(true)

    GuessHintLabel = AddLabelView( GuessBaseView, "hint", 60, 380, 356, 40, AlignCenter,FONT_TYPE, FONT_SIZE, "ffea5628", false, "" )
    AddImageView( GuessBaseView, "tipBg", 147, 40, 372, 161, false, false, false, "png/ui/windows/ActivitysWindow/tip_bg_big.png")
    GuessTipInfo = AddRichTextView( GuessBaseView, "tipInfo", 167, 45, 330, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    
    GuessRewardView = AddView( GuessBaseView, "guessRewardView", 60, 269, 356, 100, false, true )
    GuessRewardLabel = AddLabelView( GuessRewardView, "hint", 0, 10, 356, 40, AlignCenter,FONT_TYPE, FONT_SIZE, "fff5ee22", false, "" )
    AddImageView( GuessRewardView, "point", 80, 55, 240, 34, false, false, false, "png/ui/windows/ActivitysWindow/title_bg.png")
    GuessRewardCount = AddLabelView( GuessRewardView, "hint", 80, 53, 210, 40, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    
    BigButton = AddButtonView( GuessBaseView, "bigBtn", 79, 414, 145, 145, "OnGuessClicked", "", 10, "", false)
    SmallButton = AddButtonView( GuessBaseView, "smallBtn", 254, 414, 145, 145, "OnGuessClicked", "", 10, "", false)
    BigButton:setDefaultClick(false)
    SmallButton:setDefaultClick(false)
end

function RefreshGuessHideStatus()
    GuessParticleFXView:setHide(true)
    SmallChoosed:setHide(true)
    BigChoosed:setHide(true)
    GuessRewardView:setHide(true)
    GuessHintLabel:setHide(false)
    GuessReadyIcon:setHide(false)
    GuessSwordWin:setHide(true)
    GuessKnifeWin:setHide(true)
end

function RefreshGuessStatus()
    GuessActions = 0
    GuessCount = tonumber(GuessData.count)
    GuessTipInfo:rtClear()
    local fontType = FONT_TYPE
    local fontSize = FONT_SIZE
    if ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        fontType = "Default-18"
        fontSize = 18
    end
    if GuessCount >= TotalGuessCount then
        GuessTipInfo:rtAppendText(GetMultiLang("ml_ActivitysGuess&&guess_over_count"), fontSize, fontSize, "ffffffff", "")
        GuessHintLabel:setText(GetMultiLang("ml_ActivitysGuess&&guess_over_hint"))
        GuessHintLabel:setColor("ffea5628")
    else
        local activityGuessJson = DataCenterGetUserArchiveObjectString("activity_guess&&" .. tostring(GuessCount+1))
        ActivityGuess = json4lua_decode(activityGuessJson)
        local severTime = DataCenterGetServerTime()
        local passTime = severTime - GuessData.updateTime
        local leftTime = ActivityGuess.cdTime - passTime
        if leftTime > 0 then
            if GuessTimer == nil then
                onGuessTimerCallBack()
                GuessTimer = thisGroup:StoneTimerRegisterCallBack("onGuessTimerCallBack", 1, true)
                StoneTimerEnableTimer(GuessTimer)
            end
            GuessTipInfo:rtAppendText(GetMultiLang("ml_ActivitysGuess&&guess_waiting"), fontType, fontSize, "ffffffff", "")
        else
            GuessActions = 1
            GuessHintLabel:setText(GetMultiLang("ml_ActivitysGuess&&free_to_guess"))
            GuessHintLabel:setColor("ff60e627")
            GuessTipInfo:rtAppendText(GetMultiLang("ml_ActivitysGuess&&can_guess_hint"), fontType, fontSize, "ffffffff", "")
        end
    end
    RefreshGuessActions()
end

function onGuessTimerCallBack( ft )
    local severTime = DataCenterGetServerTime()
    local passTime = severTime - GuessData.updateTime
    local leftTime = ActivityGuess.cdTime - passTime
    GuessHintLabel:setText(GetMultiLang("ml_ActivitysGuess&&left_time_to_next") .. FormatDuration(leftTime))
    GuessHintLabel:setColor("ffea5628")
    if leftTime <= 0 then
        StoneTimerDisableTimer(GuessTimer)
        GuessTimer = nil
        GuessRewardView:setHide(true)
        RefreshGuessStatus()
        RefreshGuessHideStatus()
    end
end

function OnGuessClicked( self )
    if GuessCount >= TotalGuessCount then
        ShowFloatMessage(GetMultiLang("ml_ActivitysGuess&&guess_over_hint"),2)
        return
    elseif GuessActions == 0 then
        ShowFloatMessage(GetMultiLang("ml_ActivitysGuess&&guess_waiting_tip"),1.5)
        return
    end
    MainWindow:setEnable(false)
    local tag = self:getTag()
    if tag == "bigBtn" then
        BigChoosed:setHide(false)
        GuessedID = 1
    elseif tag == "smallBtn" then
        SmallChoosed:setHide(false)
        GuessedID = 2
    end
    
    GuessParticleFXView:setHide(false)
    GuessParticleFXView:setParticleAciton("UI-jianying")
    GuessParticleFXView:setParticleLoop(-1)
    
    GuessHintLabel:setHide(true)
    GuessReadyIcon:setHide(true)

    local requestData = {}
    requestData[1] = "Activity.guess"
    requestData[2] = {GuessCount+1}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGuessCallBack", 1)
end
function onGuessCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        GuessCallBackData = json4lua_decode(dataJson)
        GuessData.count = GuessCount+1
        GuessData.updateTime = DataCenterGetServerTime()
        ConfigPlayerInfo()
        RefreshGuessStatus()
        GuessParticleFXView:setHide(false)
        GuessParticleFXView:setParticleLoop(1)
        GuessParticleFXView:setParticleCallback("onGuessParticlCallBack")
        
        DockActions = DockActions - 1
        RefreshDockGuessActions()
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
        RefreshGuessStatus()
        RefreshGuessHideStatus()
        GuessRewardView:setHide(true)
        GuessReadyIcon:setHide(false)
        GuessSwordWin:setHide(true)
        GuessKnifeWin:setHide(true)
        GuessParticleFXView:setParticleLoop(1)
    end
    MainWindow:setEnable(true)
end

function onGuessParticlCallBack()
    ShowGuessReward(GuessCallBackData.isWin)
end

function ShowGuessReward( flag)
    local rewardId = nil
    local rewardCount = nil
    local obj = nil
    local activityGuessJson = nil
    
    RefreshGuessHideStatus()
    GuessRewardView:setHide(false)
    GuessReadyIcon:setHide(true)
    GuessSwordWin:setHide(true)
    GuessKnifeWin:setHide(true)

    if flag == 0 then
        activityGuessJson = DataCenterGetUserArchiveObjectString("activity_guess&&" .. tostring(GuessCount) .. "&&loseReward")
        obj = json4lua_decode(activityGuessJson)
        for key in pairs(obj) do
            rewardId = obj[key].id
            rewardCount = obj[key].value
            break
        end
        GuessRewardLabel:setText(GetMultiLang("ml_ActivitysGuess&&guess_lose_hint"))
        if GuessedID == 1 then
            GuessSwordWin:setHide(true)
            GuessKnifeWin:setHide(false)
        elseif GuessedID == 2 then
            GuessSwordWin:setHide(false)
            GuessKnifeWin:setHide(true)
        end
    elseif flag == 1 then
        activityGuessJson = DataCenterGetUserArchiveObjectString("activity_guess&&" .. tostring(GuessCount) .. "&&winReward")
        obj = json4lua_decode(activityGuessJson)
        for key in pairs(obj) do
            rewardId = obj[key].id
            rewardCount = obj[key].value
            break
        end
        GuessRewardLabel:setText(GetMultiLang("ml_ActivitysGuess&&guess_win_hint"))
        if GuessedID == 1 then
            GuessSwordWin:setHide(false)
            GuessKnifeWin:setHide(true)
        elseif GuessedID == 2 then
            GuessSwordWin:setHide(true)
            GuessKnifeWin:setHide(false)
        end
    end

    local itemInfoName = GetItemBaseById( tostring(rewardId), "name" )
    GuessRewardCount:setText(itemInfoName .. " + " .. rewardCount)
end

function RefreshGuessActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_GUESS] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_GUESS], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_GUESS], GuessActions)
    end
end

--刷新dock提示
function RefreshDockGuessActions()
    XCLOG("Enter RefreshDockGuessActions")
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_GUESS] then
        return
    end
    ConfigGuessData()
    GuessCount = tonumber(GuessData.count)
    if GuessCount < TotalGuessCount then
        local activityGuessJson = DataCenterGetUserArchiveObjectString("activity_guess&&" .. tostring(GuessCount+1))
        ActivityGuess = json4lua_decode(activityGuessJson)
        local severTime = DataCenterGetServerTime()
        local passTime = severTime - GuessData.updateTime
        local leftTime = ActivityGuess.cdTime - passTime
        if leftTime > 0 then
            MainWindow:setDelayEvent(leftTime, "RefreshDockActions", 0)
        else
            DockActions = DockActions + 1
        end
    end
end
