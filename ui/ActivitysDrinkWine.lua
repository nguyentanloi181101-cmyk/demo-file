-- *************************************************
-- 喝酒功能
-- *************************************************

DrinkBaseView = nil
DrinkBgView = nil
NotDrinkBgView = nil
DrinkButtonView = nil
DrinkData = nil
ActivityDrink = nil
DrinkTimes = 0
NextDrinkTime = nil
NextDrinkTimeStap = nil
CurrentEndTimeStap = nil
HintLabel = nil
HintTimeLabel1 = nil
HintTimeLabel2 = nil
HintTimeLabel3 = nil
HasSetDelayEvent = false
DrinkTipInfo = nil
DrinkDelayID = nil
DrinkActions = nil
DrinkRefreshDockID = nil
DrinkOverRefreshDockID = nil
hasCheckedDrink = false

function ShowDrinkWinePage(currentPageView)
    XCLOG("ok in ShowDrinkWinePage 1")
    InitDrinkData()
    XCLOG("ok in ShowDrinkWinePage 2")
    if currentPageView ~= nil then
        XCLOG("ok in ShowDrinkWinePage 3")
        DrinkBaseView = currentPageView
    end
    XCLOG("ok in ShowDrinkWinePage 4")
    ConfigDrinkData()
    XCLOG("ok in ShowDrinkWinePage 5")
    if HasPagesRendered == false then
        XCLOG("ok in ShowDrinkWinePage 6")
        ConfigDrinkBg()
        XCLOG("ok in ShowDrinkWinePage 7")
        ConfigNotDrinkBg()
        XCLOG("ok in ShowDrinkWinePage 8")
        ConfigDrinkButton()
        XCLOG("ok in ShowDrinkWinePage 9")
    end
    XCLOG("ok in ShowDrinkWinePage 10")
    RefreshDrinkStatus()
    XCLOG("ok in ShowDrinkWinePage 11")
end

function InitDrinkData()
    DrinkTimes = 0
end

function ConfigDrinkData()
    DrinkData = ActivityData.data.drink
    ActivityDrinkJson = DataCenterGetUserArchiveObjectString("activity_drink")
    ActivityDrink = json4lua_decode(ActivityDrinkJson)
    XCLOG("ActivityDrinkJson: " .. ActivityDrinkJson)
end

function ConfigDrinkBg()
    local channelID = getChannel()
    AddImageView( DrinkBaseView, "tipBg", 80, 60, 372, 161, false, false, false, "png/ui/windows/ActivitysWindow/tip_bg_big.png")
    DrinkTipInfo = AddRichTextView( DrinkBaseView, "tipInfo", 100, 65, 330, 110, true,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    DrinkBgView = AddView( DrinkBaseView, "drinkBgView", 0, 0, 640, 648, false, false )
    AddImageView( DrinkBgView, "profileImage", 200, 200, 462, 359, false, false, false, "png/role/".. RoleResIDFilter("linghuchong4") .. "/portrait/1.png")
    AddImageView( DrinkBgView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    if channelID == CHANNEL_IOS_IDN or channelID == CHANNEL_ANDROID_IDN then
        AddImageView( DrinkBgView, "des", 504, 530, 120, 22, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/role_des_1.png")
    else
        AddImageView( DrinkBgView, "des", 504, 530, 93, 22, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/role_des_1.png")
    end
    AddImageView( DrinkBgView, "name", 469, 558, 130, 29, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/role_name_1.png")
    HintLabel = AddLabelView( DrinkBaseView, "count", 130, 520, 320, 40, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    HintTimeLabel1 = AddLabelView( DrinkBaseView, "count1", 130, 545, 320, 40, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    HintTimeLabel2 = AddLabelView( DrinkBaseView, "count2", 130, 570, 320, 40, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
    HintTimeLabel3 = AddLabelView( DrinkBaseView, "count3", 130, 595, 320, 40, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
end

function ConfigNotDrinkBg()
    NotDrinkBgView = AddView( DrinkBaseView, "notDrinkBgView", 0, 0, 640, 648, false, false )
    AddImageView( NotDrinkBgView, "profileImage", 365, 190, 293, 376, false, false, false, "png/role/" .. RoleResIDFilter("taoguliuxianye2") .. "/portrait/1.png")
    AddImageView( NotDrinkBgView, "nameBg", 355, 521, 284, 92, false, false, false, "png/ui/windows/ActivitysWindow/role_name_bg.png")
    AddImageView( NotDrinkBgView, "des", 504, 530, 93, 22, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/role_des_2.png")
    AddImageView( NotDrinkBgView, "name", 469, 558, 98, 28, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/role_name_2.png")
end

function ConfigDrinkButton()
    DrinkButtonView = AddView( DrinkBaseView, "buttonView", 125, 400, 191, 120, false, false )
    local DrinkButton = AddButtonView( DrinkButtonView, "drinkButton", 0, 0, 191, 120, "onDrinkedWine", "", 10, nil, false, "", "png/ui/generalButtons/window_common_btn.png", "png/ui/generalButtons/window_common_btn_on.png" )
    DrinkButton:setDefaultClick(false)
    local buttonView = AddView( DrinkButtonView, "buttonView", 0, 0, 191, 120, false, false )
    AddImageView( buttonView, "wineIcon", 10, 11, 101, 97, false, false, false, "png/ui/windows/ActivitysWindow/DrinkWine/wine_icon.png")
    AddLabelView( buttonView, "label", 108, 40, 80, 40, AlignLeft,"Default-30", 30, "ffffffff", false, GetMultiLang("ml_ActivitysDrinkWine&&drink_label") )
    buttonView:setEnable(false)
end

function onDrinkedWine(self)
	local maxEnergy	= GetGlobalSettingsValueByKey("maxEnergyNum")
	if PlayerInfo.energy >= maxEnergy then
		ShowFloatMessage(GetMultiLang("ml_GeneralLang&&enengy_reach_max"),2)
		return
	end
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drink"
    requestData[2] = {DrinkTimes}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onDrinkCallBack", 1)
end

function onDrinkCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        DrinkData[tostring(DrinkTimes)] = 1
        
        DockActions = DockActions - 1
        SendActionsEvent()
        RefreshDockDrinkActions()
        ShowFloatMessage(GetMultiLang( "ml_ActivitysDrinkWine&&drink_sucess_hint"),1.5)
    else
        ShowErrorCodeMessage(ec)
    end
    RefreshDrinkStatus()
    MainWindow:setEnable(true)
end

function RefreshDrinkStatus()
    local fontType = FONT_TYPE
    local fontSize = FONT_SIZE
    XCLOG("RefreshDrinkStatus")
    DrinkActions = 0
    DrinkTimes = 0
    NextDrinkTime = nil
    local timeAvaliable = nil
    for key in pairs(ActivityDrink) do
        timeAvaliable = CheckDrinkTimeAvaliable(ActivityDrink[key])
        if ( (DrinkData[ key ] == 0 or DrinkData[ key ] == nil) and timeAvaliable) then
            DrinkTimes = tonumber(key)
            break
        end
    end
    DrinkTipInfo:rtClear()

    local startTimes = {}
    local endTimes = {}
    for key in pairs(ActivityDrink) do
        local DrinkTimeData = ActivityDrink[key]
        startTimes[tonumber(key)] = DrinkTimeData.startTime
        endTimes[tonumber(key)] = DrinkTimeData.endTime
    end

    local HintLabelStr = ""
    local DrinkTipInfoStr = ""
    if ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        fontType = "Default-18"
        fontSize = 18
    end

    HintLabel:setText(GetMultiLang("ml_ActivitysDrinkWine&&wine_drink_time"))    
    HintTimeLabel1:setText(startTimes[1] .. " - " .. endTimes[1])
    HintTimeLabel2:setText(startTimes[2] .. " - " .. endTimes[2])
    HintTimeLabel3:setText(startTimes[3] .. " - " .. endTimes[3])
    if DrinkTimes == 0 then
        DrinkBgView:setHide(true)
        NotDrinkBgView:setHide(false)
        DrinkButtonView:setEnable(false)
        DrinkButtonView:enableBrightnessDecay(0.4)
        --DrinkTipInfo:rtAppendText(DrinkTipInfoStr, fontType, fontSize, "ffffffff", "")
        DrinkTipInfo:rtAppendText(GetMultiLang("ml_ActivitysDrinkWine&&wine_hint2"), fontType, fontSize, "ffffffff", "")
        if NextDrinkTime ~= nil then
            --HintLabel:setText(GetMultiLang2("ml_ActivitysDrinkWine&&next_drink_time" , 1 , NextDrinkTime))
            if HasSetDelayEvent == false then
                local delayTime = NextDrinkTimeStap - DataCenterGetServerTime()
                DrinkDelayID = MainWindow:setDelayEvent(delayTime, "RefreshDrinkStatus", 0)
                HasSetDelayEvent = true
            end
        end
    else
        DrinkBgView:setHide(false)
        NotDrinkBgView:setHide(true)
        DrinkButtonView:setEnable(true)
        DrinkButtonView:disableBrightnessDecay()
        DrinkTipInfo:rtAppendText(GetMultiLang("ml_ActivitysDrinkWine&&wine_hint2"), fontType, fontSize, "ffffffff", "")
        DrinkActions = 1
    end
    RefreshDrinkActions()
end

function CheckDrinkTimeAvaliable( currentDrinkData )
    local severTime         = DataCenterGetServerTime()
    local currentDayTime    = getCurrentDayStartTimeStamp()
    local startHour         = tonumber(string.sub(currentDrinkData.startTime, 1, 2))
    local startMin          = tonumber(string.sub(currentDrinkData.startTime, 4, 5))
    local startSec          = tonumber(string.sub(currentDrinkData.startTime, 7, 8))
    local endHour           = tonumber(string.sub(currentDrinkData.endTime, 1, 2))
    local endMin            = tonumber(string.sub(currentDrinkData.endTime, 4, 5))
    local endSec            = tonumber(string.sub(currentDrinkData.endTime, 7, 8))
    
    --local
    XCLOG("start : " .. startHour .. ":" .. startMin .. ":" .. startSec)
    XCLOG("end : " .. endHour .. ":" .. endMin .. ":" .. endSec)
    
    local startTimeStap     = currentDayTime + startHour * 3600 + startMin * 60 + startSec
    local endTimeStap       = currentDayTime + endHour * 3600 + endMin * 60 + endSec
    CurrentEndTimeStap      = endTimeStap
    if severTime <= startTimeStap then
        if NextDrinkTime == nil then
            NextDrinkTime   = currentDrinkData.startTime
            NextDrinkTimeStap = startTimeStap
        elseif startTimeStap <= NextDrinkTimeStap then
            NextDrinkTime       = currentDrinkData.startTime
            NextDrinkTimeStap   = startTimeStap
        end
    end
    if severTime >= startTimeStap and severTime < endTimeStap then
        return true
    end
    return false
end

function RefreshDrinkActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_DRINK_WINE] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_DRINK_WINE], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_DRINK_WINE], DrinkActions)
    end
end

--刷新dock提示
function RefreshDockDrinkActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_DRINK_WINE] then
        return
    end
    ConfigDrinkData()
    local times = 0
    local timeAvaliable = nil
    NextDrinkTime = nil
    for key in pairs(ActivityDrink) do
        timeAvaliable = CheckDrinkTimeAvaliable(ActivityDrink[key])
        if DrinkData[ key ] == 0 and timeAvaliable then
            times = tonumber(key)
            break
        end
    end
    if times ~= 0 then
        DockActions         = DockActions + 1
        hasCheckedDrink     = false
        local delayTime     = CurrentEndTimeStap - DataCenterGetServerTime()
        cancelViewAnimation(DrinkOverRefreshDockID)
        DrinkOverRefreshDockID = MainWindow:setDelayEvent(delayTime, "ReduceDrinkDockActions", 0)
    else
        if NextDrinkTime ~= nil then
            if hasCheckedDrink == false then
                cancelViewAnimation(DrinkRefreshDockID)
                local delayTime         = NextDrinkTimeStap - DataCenterGetServerTime()
                DrinkRefreshDockID      = MainWindow:setDelayEvent(delayTime, "RefreshDockActions", 0)
                hasCheckedDrink         = true
            end
        end
    end
end

function ReduceDrinkDockActions()
    DockActions = DockActions - 1
    SendActionsEvent()
    RefreshDockDrinkActions()
end
