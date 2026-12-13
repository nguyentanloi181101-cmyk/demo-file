-- *************************************************
-- 开宝箱功能
-- *************************************************

TreasureBoxBaseView     = nil
OpenBoxActions          = nil
GoldenKeysCountLabel    = nil
SilverKeysCountLabel    = nil
CopperKeysCountLabel    = nil
CanOpenCountTable       = nil
DockBoxActions          = 0
FreeBoxTimer            = nil
BoxViews                = {}
BoxIDs                  = {"4203", "4202", "4201"}
OpenFreeBoxTime         = 0
OpenFreeBoxCD           = 0
ServerTime              = 0
HasFreeBoxChance        = false
FreeBoxTimeHint         = nil

function ShowTreasureBoxPage(currentPageView)
    if currentPageView ~= nil then
        TreasureBoxBaseView = currentPageView
    end
    ConfigOpenFreeBoxData()
    if HasPagesRendered == false then
        ConfigTreasureBoxBg()
        ConfigFreeBoxCD()
    end
    InitFreeBoxTimer()
    RefreshTreasureBoxStatus()
end

function ConfigOpenFreeBoxData()
    local OpenFreeBoxTimeJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_preference&&openCopperBoxTime")
    if OpenFreeBoxTimeJson ~= nil then
        OpenFreeBoxTime = json4lua_decode(OpenFreeBoxTimeJson)
    end
end

function ConfigFreeBoxCD()
    OpenFreeBoxCD = GetGlobalSettingsValueByKey("openCopperBoxCd")
end

function ConfigTreasureBoxBg()
    BoxViews = {}
    AddImageView( TreasureBoxBaseView, "tipBg", 261, 30, 117, 35, false, false, false, "png/ui/windows/ActivitysWindow/TreasureBox/treasureBox_title.png")
    AddImageView( TreasureBoxBaseView, "keysBg", 47, 75, 546, 69, false, false, false, "png/ui/windows/ActivitysWindow/TreasureBox/keys_bg.png")
    AddLabelView( TreasureBoxBaseView, "keysHint", 60, 97, 100, 24, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, GetMultiLang("ml_ActivitysTreasureBox&&keys_hint") )
    GoldenKeysCountLabel = AddLabelView( TreasureBoxBaseView, "keysCount1", 215, 97, 65, 24, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, "" )
    SilverKeysCountLabel = AddLabelView( TreasureBoxBaseView, "keysCount2", 340, 97, 65, 24, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, "" )
    CopperKeysCountLabel = AddLabelView( TreasureBoxBaseView, "keysCount3", 460, 97, 65, 24, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, "" )
    local buyBoxButton = AddButtonView( TreasureBoxBaseView, "buyKeys", 510, 82, 58, 54, "onGotoBuyKeys", "", 20, nil, false, "", "png/ui/windows/ShopWindow/add_yuanbao_btn.png", "png/ui/windows/ShopWindow/add_yuanbao_btn_on.png" )
    buyBoxButton:setDefaultClick(false)
    
    local PositionY = 160
    local boxViewHeight = 150
    for i,key in pairs(BoxIDs) do
        local baseView = AddView( TreasureBoxBaseView, "baseview", 57, PositionY, 526, boxViewHeight, false, false )
        local centerFrame = AddImageView( baseView, "centerFrame", 3, 2, 519, boxViewHeight - 5, false, false, false, "png/ui/generalBackground/notice_frame_center.png")
        local topFrame = AddImageView( baseView, "topFrame", 0, 0, 526, 17, false, false, false, "png/ui/generalBackground/notice_frame_top.png")
        local line = AddImageView( baseView, "line", 3, 45, 520, 1, false, false, false, "png/ui/generalBackground/notice_frame_line.png")
        local sideFrame = AddImageView( baseView, "topFrame", 0, 17, 526, boxViewHeight - 30, false, false, false, "png/ui/generalBackground/notice_frame_side.png")
        local bottomFrame = AddImageView( baseView, "bottomFrame", 0, boxViewHeight - 15, 526, 15, false, false, false, "png/ui/generalBackground/notice_frame_bottom.png")
        local boxItem = GetItemBaseById(key)
        AddLabelView( baseView, "title", 100, 8, 100, 35, AlignRight,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, boxItem.name )
        local countLabel = AddRichTextView( baseView, "count", 220, 9, 200, 30, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, "" )
        AddImageView( baseView, "itemBg", 5, 55, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( baseView, "itemImage", 10, 60, 72, 72, false, false, false, GetItemImageUrl(boxItem.type,boxItem.icon))
        AddRichTextView( baseView, "des", 100, 55, 170, 83, true,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, boxItem.desc1 )
        if key == "4201" then
            FreeBoxTimeHint = AddLabelView( baseView, "timeHint", 320, 9, 200, 30, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, "" )
        end
        
        local openButtonView = AddView( baseView, "openButtonView", 270, 62, 93, 69, false, false )
        local openButton = AddButtonView( openButtonView, key, 0, 0, 93, 69, "onOneBoxOpened", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&open_box"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
        openButton:setDefaultClick(false)
        local batchButtonView = AddView( baseView, "batchButton", 365, 62, 151, 72, false, false )
        local batchButton = AddButtonView( batchButtonView, key, 0, 0, 151, 72, "onBatchBoxOpened", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&batch_open_box"), "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png" )
        batchButton:setDefaultClick(false)
        PositionY = PositionY + boxViewHeight + 10
        
        BoxViews[key] = {}
        BoxViews[key].countLabel = countLabel
        BoxViews[key].openButton = openButton
        BoxViews[key].batchButton = batchButton
        BoxViews[key].openButtonView = openButtonView
        BoxViews[key].batchButtonView = batchButtonView
    end
end

function onGotoBuyKeys( self )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "4213" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow")
    showWindow("ShopWindow",true)
end

function RefreshTreasureBoxStatus()
    CanOpenCountTable = {}
    ConfigUserGem()
    OpenBoxActions = 0
    local goldenKeysCount = GetGemCountByBaseID("4213")
    local silverKeysCount = GetGemCountByBaseID("4212")
    local copperKeysCount = GetGemCountByBaseID("4211")
    GoldenKeysCountLabel:setText(goldenKeysCount)
    SilverKeysCountLabel:setText(silverKeysCount)
    CopperKeysCountLabel:setText(copperKeysCount)
    for i,key in pairs(BoxIDs) do
        local canOpenCount = 0
        local countLabel = BoxViews[key].countLabel
        local openButton = BoxViews[key].openButton
        local batchButton = BoxViews[key].batchButton
        local openButtonView = BoxViews[key].openButtonView
        local batchButtonView = BoxViews[key].batchButtonView
        local boxCount = GetGemCountByBaseID(key)
        countLabel:rtClear()
        countLabel:rtAppendText( GetMultiLang("ml_ActivitysTreasureBox&&owns_hint"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
        countLabel:rtAppendText( "  " .. boxCount, "Default-24", 24, FONT_COLOR_GREEN, "" )
        if key == "4203" then
            canOpenCount = math.min(goldenKeysCount,boxCount)
        elseif key == "4202" then
            canOpenCount = math.min(silverKeysCount,boxCount)
        elseif key == "4201" then
            canOpenCount = math.min(copperKeysCount,boxCount)
        end
        CanOpenCountTable[key] = canOpenCount
        OpenBoxActions = OpenBoxActions + canOpenCount
        if canOpenCount <= 0 then
            openButtonView:enableBrightnessDecay(0.3)
            batchButtonView:enableBrightnessDecay(0.3)
            openButton:setEnable(false)
            batchButton:setEnable(false)
        else
            openButtonView:disableBrightnessDecay()
            batchButtonView:disableBrightnessDecay()
            openButton:setEnable(true)
            batchButton:setEnable(true)
        end
        openButton:setText(GetMultiLang("ml_GeneralLang&&open_box"))
        if key == "4201" and HasFreeBoxChance == true then
            openButtonView:disableBrightnessDecay()
            openButton:setEnable(true)
            openButton:setText(GetMultiLang("ml_GeneralLang&&free_hint"))
            batchButtonView:enableBrightnessDecay(0.3)
            batchButton:setEnable(false)
            OpenBoxActions = OpenBoxActions + 1
        end
    end
    RefreshBoxActions()
end

function onOneBoxOpened(self)
    if IsBagFull() then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&bag_full_hint"), nil, nil, onGotoBagWindow, nil )
    else
        local tag = self:getTag()
        MainWindow:setEnable(false)
        local DataTable = {}
        DataTable[1] = "Item.openBox1"
        if tag == "4201" and HasFreeBoxChance == true then
            DataTable[2] = {tag, 1, 1}
        else
            DataTable[2] = {tag}
        end
        local paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnOpenBoxCallback", 1)
    end
end

function onBatchBoxOpened(self)
    if IsBagFull() then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&bag_full_hint"), nil, nil, onGotoBagWindow, nil )
    else
        local tag = self:getTag()
        MainWindow:setEnable(false)
        local DataTable = {}
        DataTable[1] = "Item.openBox1"
        DataTable[2] = {tag,CanOpenCountTable[tag]}
        local paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnOpenBoxCallback", 1)
    end
end

function OnOpenBoxCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        local rewardTable = {}
        for key in pairs(CallBackData.items) do
            rewardTable[key] = {}
            rewardTable[key].id = key
            rewardTable[key].value = CallBackData.items[key]
        end
        local rewardJson = json4lua_encode(rewardTable)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        if CallBackData.openCopperBoxTime then
            OpenFreeBoxTime = CallBackData.openCopperBoxTime
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&openCopperBoxTime", OpenFreeBoxTime)
        end
        
        ConfigPlayerInfo()
        InitFreeBoxTimer()
        RefreshTreasureBoxStatus()
        
        DockActions = DockActions - DockBoxActions
        RefreshDockBoxActions()
        SendActionsEvent()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshBoxActions()
    local ACTIVITYSIndeX= ACTIVITYS_TREASURE_BOX
    if HeroSendFunctionEnable() == false then
        ACTIVITYSIndeX = ACTIVITYSIndeX - 1
    end

    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYSIndeX] then
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], 0)
    else
        ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYSIndeX], OpenBoxActions)
    end
end

function InitFreeBoxTimer()
    RefreshFreeBoxStatus()
    if FreeBoxTimer == nil then
        FreeBoxTimer = thisGroup:StoneTimerRegisterCallBack("RefreshFreeBoxStatus", 1, true)
        StoneTimerEnableTimer(FreeBoxTimer)
    end
end

function RefreshFreeBoxStatus()
    ServerTime              = DataCenterGetServerTime()
    if (OpenFreeBoxTime + OpenFreeBoxCD) >= ServerTime then
        HasFreeBoxChance    = false
        FreeBoxTimeHint:setHide(false)
        FreeBoxTimeHint:setText( GetMultiLang2("ml_CallHeroWindow&&free_hint",1,FormatDuration( (OpenFreeBoxTime + OpenFreeBoxCD)-ServerTime )) )
    else
        HasFreeBoxChance    = true
        FreeBoxTimeHint:setHide(true)
        if FreeBoxTimer ~= nil then
            StoneTimerDisableTimer(FreeBoxTimer)
            FreeBoxTimer    = nil
        end
        RefreshTreasureBoxStatus()
    end
end

--刷新dock提示
function RefreshDockBoxActions()
    if PlayerInfo.level < ActivitysLockLevel[ACTIVITYS_TREASURE_BOX] then
        return
    end
    DockBoxActions = 0
    ConfigUserGem()
    local goldenKeysCount = GetGemCountByBaseID("4213")
    local silverKeysCount = GetGemCountByBaseID("4212")
    local copperKeysCount = GetGemCountByBaseID("4211")
    for i,key in pairs(BoxIDs) do
        local canOpenCount = 0
        local boxCount = GetGemCountByBaseID(key)
        if key == "4203" then
            canOpenCount = math.min(goldenKeysCount,boxCount)
        elseif key == "4202" then
            canOpenCount = math.min(silverKeysCount,boxCount)
        elseif key == "4201" then
            canOpenCount = math.min(copperKeysCount,boxCount)
        end
        DockBoxActions = DockBoxActions + canOpenCount
    end
    ConfigOpenFreeBoxData()
    ConfigFreeBoxCD()
    ServerTime         = DataCenterGetServerTime()
    if (OpenFreeBoxTime + OpenFreeBoxCD) < ServerTime then
        DockBoxActions = DockBoxActions + 1
    end
    DockActions = DockActions + DockBoxActions
end