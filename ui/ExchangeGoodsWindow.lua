-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON     = 0
kOFF    = 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP            = 0
local ANCHOR_BOTTOM         = 1 
local ANCHOR_LEFT           = 2 
local ANCHOR_RIGHT          = 3
local ANCHOR_CENTER         = 4 
local ANCHOR_TOPLEFT        = 5
local ANCHOR_TOPRIGHT       = 6
local ANCHOR_BOTTOMLEFT     = 7 
local ANCHOR_BOTTOMRIGHT    = 8

local TWEEN_DIR_EASEIN      = 0
local TWEEN_DIR_EASEOUT     = 1
local TWEEN_DIR_EASEINOUT   = 2

local TWEEN_TYPE_LINEAR     = 0
local TWEEN_TYPE_QUAD       = 1
local TWEEN_TYPE_CUBIC      = 2
local TWEEN_TYPE_QUART      = 3
local TWEEN_TYPE_QUINT      = 4
local TWEEN_TYPE_SINE       = 5
local TWEEN_TYPE_EXPO       = 6
local TWEEN_TYPE_CIRC       = 7
local TWEEN_TYPE_ELASTIC    = 8
local TWEEN_TYPE_BACK       = 9
local TWEEN_TYPE_BOUNCE     = 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1




-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
RewardList = nil
ActivityID = nil
ActivityConfigData = nil
RewardListView = nil
ListPositionY = 0
UserItem = {}
UserGem  = {}
PlayerInfo = {}
HasRendered = false
RewardItemsTable = {}
DynamicImages = {}

ACTIVITY_TYPE_PAY = "2"
ACTIVITY_TYPE_COST = "11"
ACTIVITY_TYPE_LOAD = "21"

FONT_TYPE = "Default-20"
FONT_SIZE = 20
-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum                      = 0
local TimerInterval                 = {}
local TimeStamp                     = {}
local TimerFunction                 = {}
local TimerState                    = {}
local TimerUserData                 = {}

function TimerInitialization()
    TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
    TimerInterval[TimerNum]     = Interval
    TimerFunction[TimerNum]     = EventFunction
    TimeStamp[TimerNum]         = 0
    TimerState[TimerNum]        = kOFF
    TimerUserData[TimerNum]     = UserData
    local oldTimerNum           = TimerNum
    TimerNum                    = TimerNum + 1
    return oldTimerNum
end

function EnableTimer(timer)
    if timer == nil then
        return
    end
    if timer >= 0 and timer < TimerNum then
        TimerState[timer] = kON
    end
end

function SetTimerInterval(timer, newinterval)
    if timer >= 0 and timer < TimerNum then
        TimerInterval[timer] = newinterval
    end
end

function DisableTimer(timer)
    if timer == nil then
        return
    end
    if timer >= 0 and timer < TimerNum then
        TimerState[timer]   = kOFF
        TimeStamp[timer]        = 0
    end
end

function TimerUpdate(self, ft)
    for i = 0, TimerNum - 1 do
        if TimerState[i] == kON then
            TimeStamp[i] = TimeStamp[i] + ft
            if TimeStamp[i] >= TimerInterval[i] then
                TimeStamp[i] = 0
                if TimerUserData[i] == nil then
                    TimerFunction[i]()
                elseif TimerUserData[i] == "FT" then
                    TimerFunction[i](ft)
                else
                    TimerFunction[i](TimerUserData[i])
                end
            end 
        end
    end
end


-- *************************************************
-- General Utilities Functions
-- *************************************************

function RectIncludePoint(rectX, rectY, rectW, rectH, pX, pY)
    return (pX >= rectX) and (pX <= rectX + rectW) and (pY >= rectY) and (pY <= rectY + rectH)
end

function RectIntersect(rectAx, rectAy, rectAw, rectAh, rectBx, rectBy, rectBw, rectBh)
    local minx = math.max(rectAx, rectBx)
    local miny = math.max(rectAy, rectBy)
    local maxx = math.min(rectAx+rectAw, rectBx+rectBw)
    local maxy = math.min(rectAy+rectAh, rectBy+rectBh)
    
    if (minx > maxx) or (miny > maxy) then
        return false
    else
        return true
    end
end

function RoundBack(CurrentValue, Increament, MinValue, MaxValue)
    local tmpValue = CurrentValue + Increament
    if tmpValue > MaxValue then
        tmpValue = MinValue
    end
    return tmpValue
end

function lua_string_split(str, split_char)
    local sub_str_tab = {};
    while (true) do
        local pos = string.find(str, split_char);
        if (not pos) then
            sub_str_tab[#sub_str_tab + 1] = str;
            break;
        end
        local sub_str = string.sub(str, 1, pos - 1);
        sub_str_tab[#sub_str_tab + 1] = sub_str;
        str = string.sub(str, pos + 1, #str);
    end
    return sub_str_tab;
end

function int(x)
    return x>=0 and math.floor(x) or math.ceil(x)
end

function Normalize2Digit(source)
    if source > 99 or source < 0 then
        return 00
    else
        if source < 10 then
            return "0"..source
        else
            return source
        end
    end
end


-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
    thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    GetPayActivityData()
    AnimationOnShow()
    ConfigRewardData()
    ConfigWindowStatus()
    ConfigUserItem()
    ConfigUserGem()
    
    -- RefreshItemStatus()
    InitImgResource()
end

function onHide()
    ClearWindow()
end

function onLoad()
    thisGroup:addListener("NetWork")
    GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        HasRendered = false
    end
end

function InitImgResource()
    for i,currentUrl in ipairs(DynamicImages) do
        thisGroup:RetainDynamicImage(currentUrl)
    end
end
CurVipLevel = 1
function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    RewardListView = MainWindow_RightPart_RewardListView

     --初始化购买面板
    CheckBuyNumView = MainWindow_CheckBuyNumView
    SlideItem = MainWindow_CheckBuyNumView_SlideItem
    SlideStripC = MainWindow_CheckBuyNumView_SlideStripC
    SlideStripL = MainWindow_CheckBuyNumView_SlideStripL
    SlideBgR = MainWindow_CheckBuyNumView_SlideBgR

    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    BuyNum = MainWindow_CheckBuyNumView_BuyNum
    -- CostNum = MainWindow_CheckBuyNumView_CostNum
    -- CostIcon = MainWindow_CheckBuyNumView_CostIcon
    -- CostNumX = CostNum:getX()
    -- RemainingNumber = MainWindow_CheckBuyNumView_RemainingNumber
    MainWindow_CheckBuyNumView_Info1:setText(GetMultiLang("ml_VipWeeklyGifts&&SlideSelectCount"))
    MainWindow_CheckBuyNumView_BuyNumTitle:setText(GetMultiLang("ml_VipWeeklyGifts&&RedemptionCount"))
    -- MainWindow_CheckBuyNumView_CostNumTitle:setText( GetMultiLang("ml_AllianceShopWindow&&cost_num_title"))
    -- MainWindow_RightPart_TagContainer_TagShop:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_shop"))
    -- MainWindow_RightPart_TagContainer_AllianceGiftView:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_gift"))
    -- MainWindow_RightPart_TagContainer_AllianceGit:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_house"))
    CurItemMaxNum = 10

    OkLabel = MainWindow_CheckBuyNumView_OkLabel
    CancleLabel = MainWindow_CheckBuyNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckBuyNumView_MaxButtonLabel

    OkLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )
    CancleLabel:setText( GetMultiLang("ml_GeneralLang&&cancle") )
    MaxButtonLabel:setText( GetMultiLang("ml_GeneralLang&&max") )
    SlideItem:setX(62)
    SlideStripC:setSize(62 - SlideStripCX, SlideStripCH)
    CurBuyNum = 1

    
    
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end

function AnimateOnShowInitialization()
    LeftPartPositionX = LeftPartView:getX()
    RightPartPositionX = RightPartView:getX()
    
    local LeftPositionXOnHide = 0 - sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()

end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigRewardData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        XCLOG("ActivityID: " .. ActivityID)
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            XCLOG("OK SHOW DATA >>>>>>>> " .. json4lua_encode(ActivityConfigData))
            break
        end
    end
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    local CurVipPoint = tonumber(json)
    CurVipLevel = DataCenterVipExp2Level(CurVipPoint)
    XCLOG("OK SHOW CurVipLevel" .. CurVipLevel)
end

function ConfigWindowStatus()
    MainWindow_LeftPart_DescriptionInfo:setText(ActivityConfigData.title)
    MainWindow_RightPart_Des:rtClear()
    MainWindow_RightPart_Des:rtAppendText( ActivityConfigData.content, "Default-24", 24, FONT_COLOR_CYAN, "" )
end

function ConfigUserItem()
    UserItem = nil
    UserItem = {}
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
    
    PlayerInfo = nil
    PlayerInfo = {}
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    if playerInfoJson ~= nil then
        PlayerInfo = json4lua_decode(playerInfoJson)
    end
end

function ConfigUserGem()
    UserGem = {}
    local UserGemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if UserGemJson ~= nil then
        UserGem = json4lua_decode(UserGemJson)
    end
end
currDay0Time = 0
function ConfigRewardView()
    if HasRendered == true then
        return
    end
    local currTime = DataCenterGetServerTime()
    currDay0Time = tostring(getCustomizedDayStartTimeStampUTC8(currTime))
    DynamicImages = nil
    DynamicImages = {}
    RewardItemsTable = nil
    RewardItemsTable = {}
    ListPositionY = 0
    RewardListView:deleteAllSubView()
    for i, currentItems in ipairs(ActivityConfigData.rewards) do
        RenderRewardItems(currentItems, i)
    end
    HasRendered = true
    RewardListView:setSize(RewardListView:getWidth(), RewardListView:getHeight())
end

function RenderRewardItems(currentItems, index)
    local baseView = AddView( RewardListView, "", 34, ListPositionY, 571, 109, false, false )
    local itemBg = AddImageView( baseView, "itemBg", 0, 0, 571, 109, false, false, false, "png/ui/windows/TaskWindow/bg_normal.png")
    local exchangeBg = AddImageView( baseView, "rewardBg", 0, 0, 571, 109, false, false, false, "png/ui/windows/TaskWindow/bg_get_reward.png")
    
    local itemPositionX = 15
    local itemPositionY = 13
    local itemsArr = {}
    for key in pairs(currentItems.item) do
        local itemObj = {}
        itemObj.id = tonumber(key)
        itemObj.value = currentItems.item[key]
        table.insert(itemsArr,itemObj)
    end
    table.sort(itemsArr,sortItemsByID)
    local countLabelTable = {}
    local itemLength = #itemsArr
    for i, currentItemObj in pairs(itemsArr) do
        local itemType = GetItemBaseById(currentItemObj.id,"type")
        local itemIcon = GetItemBaseById(currentItemObj.id,"icon")
        local itemIconUrl = GetItemImageUrl(itemType,itemIcon)
        AddImageView( baseView, "itemBg", itemPositionX, itemPositionY, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( baseView, "itemIcon", itemPositionX+5, itemPositionY+5, 72, 72, false, false, false, itemIconUrl,true)
        table.insert(DynamicImages,itemIconUrl)
        local countLabel = AddLabelView( baseView, "count", itemPositionX, itemPositionY+55, 80, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "" )
        local countLabelObj = {}
        countLabelObj.id = currentItemObj.id
        countLabelObj.value = currentItemObj.value
        countLabelObj.view = countLabel
        countLabelTable[tostring(currentItemObj.id)] = countLabelObj
        -- table.insert(countLabelTable,countLabelObj)
        local tipButton = AddButtonView( baseView, currentItemObj.id, itemPositionX, itemPositionY, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        local operationLabel = AddLabelView( baseView, "operation", itemPositionX + 85, 40, 25, 30, AlignCenter,"Default-30", 30, "ffffffff", false, "" )
        itemPositionX = itemPositionX + 90
    end
    local exchangedPosX = 473
    for key,value in pairs(currentItems.exchange) do
        local exchangeItemType = GetItemBaseById(key,"type")
        local exchangeItemIcon = GetItemBaseById(key,"icon")
        local exchangeIconUrl = GetItemImageUrl(exchangeItemType,exchangeItemIcon)
        AddImageView( baseView, "exchangeItemBg", exchangedPosX, itemPositionY, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( baseView, "exchangeItemIcon", exchangedPosX+5, itemPositionY+5, 72, 72, false, false, false, exchangeIconUrl,true)
        table.insert(DynamicImages,exchangeIconUrl)
        local exchangeCountLabel = AddLabelView( baseView, "count", exchangedPosX, itemPositionY+55, 80, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, "x" .. value )
        local exchangeTipButton = AddButtonView( baseView, key, exchangedPosX, itemPositionY, 83, 83, "OnExchangedItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        exchangeTipButton:setDefaultClick(false)
        exchangedPosX = exchangedPosX - 90  
    end
    local buttonView = AddView( baseView, "", exchangedPosX - 10, 20, 93, 69, false, false )
    local exchangeButton = AddButtonView( buttonView, index, 0, 0, 93, 69, "onExhangeClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&exchange_btn"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    ListPositionY = ListPositionY + 115
    
    local obj = {}
    obj.itemBg = itemBg
    obj.exchangeBg = exchangeBg
    obj.buttonView = buttonView
    obj.countLabelTable = countLabelTable
    table.insert(RewardItemsTable,obj)
end

function RefreshItemStatus()
    -- table.sort(RewardItemsTable,sortItemsByID)
    for i, currentItemView in ipairs(RewardItemsTable) do
        local CurrBuyCount = 1
        local countLabelTable = RewardItemsTable[i].countLabelTable
        local ItemId = tonumber(i)
        local BuyItemCountTable ={}
        local index = 1
        for k,v in pairs(ActivityConfigData.rewards[ItemId].item) do
            local HaveCount = GetItemCountByBaseID(k)
            local MaxPayCount = math.floor(HaveCount / v)
            table.insert(BuyItemCountTable, MaxPayCount)
            if MaxPayCount > 0 then
                currentItemView.countLabelTable[k].view:setText("x"..v)
                currentItemView.countLabelTable[k].view:setColor(FONT_COLOR_WHITE)
            else
                currentItemView.countLabelTable[k].view:setText(HaveCount.."/"..v)
                currentItemView.countLabelTable[k].view:setColor(FONT_COLOR_RED)
            end
        end
        if CurrChangeItem[tostring(ItemId)] == nil then
            CurrChangeItem[tostring(ItemId)] = 0
        end
        local Currtotal = ActivityConfigData.rewards[ItemId].total- CurrChangeItem[tostring(ItemId)]
        if ProgressData.rewards[""..currDay0Time] == nil then
            ProgressData.rewards[""..currDay0Time] = {}
        end
        if ProgressData.rewards[""..currDay0Time][tostring(ItemId)] == nil then
            ProgressData.rewards[""..currDay0Time][tostring(ItemId)] = 0
        end
    end
end

function sortItemsByID(a,b)
    return a.id < b.id
end

function GetItemBaseById( id, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end

function GetItemCountByBaseID( baseId, itemtype )
    XCLOG("OK SH OW   " ..baseId)
    itemtype = GetItemBaseById( baseId, "type")
    local count = 0
    if baseId == "1" then
        count = PlayerInfo.silver
    elseif baseId == "11" then
        count = PlayerInfo.soul
    elseif baseId == "21" then
        count = PlayerInfo.coin
    elseif baseId == "61" then
        count = PlayerInfo.heroSoul
    elseif baseId == "81" then
        count = PlayerInfo.equip2Point
    elseif itemtype ~= nil and  (tonumber(itemtype) == kItemTypeCardPiece) or (tonumber(itemtype) == kItemTypeKey) or (tonumber(itemtype) == kItemTypeBox) then
        for key in pairs(UserGem) do
            if tonumber(UserGem[key].itemId) == tonumber(baseId) then
                count = count + UserGem[key].count
            end
        end
    else
        for key in pairs(UserItem) do
            XCLOG("key: " .. key)
            XCLOG("baseId: " .. baseId)
            if tonumber(UserItem[key].itemId) == tonumber(baseId) then
                count = count + UserItem[key].count
            end
        end
    end
    return count
end

function OnItemClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc2,nil,nil,nil,id)
end

function OnExchangedItemClicked(self)
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function showWindow(windowName,showBlack,addToStack)
    if addToStack==nil then
        addToStack = true
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlack )
    bos:writeBool( addToStack )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end
BuyItemId = 0
currDay0Time = 0
function onExhangeClicked(self)
    local tag = self:getTag()
    BuyItemId = tag
    XCLOG("onExhangeClicked " .. BuyItemId)
    BuyItemId = tonumber(BuyItemId)
    
    local stageId = ActivityConfigData.rewards[BuyItemId].stageId
    local BuyItemCountTable ={}
    for k,v in pairs(ActivityConfigData.rewards[BuyItemId].item) do
        table.insert(BuyItemCountTable, math.floor(GetItemCountByBaseID(k) / v))
    end
    if CurrChangeItem[tostring(stageId)] == nil then
        CurrChangeItem[tostring(stageId)] = 0
    end

    local Currtotal = ActivityConfigData.rewards[BuyItemId].total- CurrChangeItem[tostring(stageId)]
    local CurrdailyCount = ActivityConfigData.rewards[BuyItemId].dailyCount  - ProgressData.rewards[""..currDay0Time][tostring(stageId)]
    if ActivityConfigData.rewards[BuyItemId].dailyCount == 999 then
        CurrdailyCount = 100
    end
    XCLOG("OK SHOW CurVipLevelCurVipLevel " .. CurVipLevel .. "  " .. ActivityConfigData.rewards[BuyItemId].VipLevel .. "   " .. CurrdailyCount .."  " ..ActivityConfigData.rewards[BuyItemId].VipLevelCount)
    if CurVipLevel >= ActivityConfigData.rewards[BuyItemId].VipLevel then
        CurrdailyCount = CurrdailyCount + ActivityConfigData.rewards[BuyItemId].VipLevelCount * (CurVipLevel - ActivityConfigData.rewards[BuyItemId].VipLevel  + 1 )
    end
    if ActivityConfigData.rewards[BuyItemId].total == 999 then
        Currtotal = 100
    end
    table.insert(BuyItemCountTable, Currtotal)
    table.insert(BuyItemCountTable, CurrdailyCount)
    table.sort(BuyItemCountTable)
    XCLOG("OKSHOW SORT END TABLE  == " .. json4lua_encode(BuyItemCountTable))

    CurItemMaxNum = math.min(BuyItemCountTable[1])
    
    if CurItemMaxNum > 0 then
        MainWindow_CheckBuyNumView:setHide(false)
    elseif Currtotal == 0 then
        ShowFloatMessage(GetMultiLang("ml_VipWeeklyGifts&&MaxTotalLimit"),1)
    elseif CurrdailyCount == 0 then
        ShowFloatMessage(GetMultiLang("ml_VipWeeklyGifts&&MaxDailyLimit"),1)
    else
        ShowFloatMessage(GetMultiLang("ml_VipWeeklyGifts&&LackItem"),1)
    end
    UpdateSpeedValue(62)
end
function BuyCancel()
    MainWindow_CheckBuyNumView:setHide(true)
end
function ExchangeItems()
    local stageId = ActivityConfigData.rewards[BuyItemId].stageId
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.exchangeItemActivity4"
    DataTable[2] = { ActivityID, 26, stageId, CurBuyNum }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "ExchangeItems Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end
function UpdateSpeedValue(value)
    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)
    XCLOG("OK SHOW X >>>>>>>> " .. value)
    local curW = value - SlideStripCX
    XCLOG( "curW : " .. curW )
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    SlideItemX = value
end
function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local stageId = ActivityConfigData.rewards[BuyItemId].stageId
        XCLOG("OK SHOW OnRequestCallback")
        ConfigUserItem()
        ConfigUserGem()
        -- RefreshItemStatus()
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&exchange_success"),1)
        if CurrChangeItem[tostring(stageId)] == nil then
            CurrChangeItem[tostring(stageId)] =  CurBuyNum
        else
            CurrChangeItem[tostring(stageId)] = CurrChangeItem[tostring(stageId)] + CurBuyNum
        end
        local currTime = DataCenterGetServerTime()
        local currDay0Time = tostring(getCustomizedDayStartTimeStampUTC8(currTime))
        if ProgressData.rewards[""..currDay0Time] == nil then
            ProgressData.rewards[""..currDay0Time] = {}
        end
        if ProgressData.rewards[""..currDay0Time][tostring(stageId)] == nil then
            ProgressData.rewards[""..currDay0Time][tostring(stageId)] = 0
        end
        ProgressData.rewards[""..currDay0Time][tostring(stageId)] = ProgressData.rewards[""..currDay0Time][tostring(stageId)] + CurBuyNum
        RefreshItemStatus()
        BuyCancel()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
function GoToMaxNum()
    UpdateSpeedValue(SlideStripMaxX)
end
function OnSlideSpeedValueSlider(button, value, startX)
    XCLOG("value ... " .. value)
    XCLOG("startX ... " .. startX)

    if (startX <= SlideItemX-640 or startX >= (SlideItemX + SlideItemW) + 640) then
        return
    end

    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end

    if tmpValue2 < SlideStripMinX + 45 then
        tmpValue2 = SlideStripMinX + 45

    elseif tmpValue2 > SlideStripMaxX + 45 then
        tmpValue2 = SlideStripMaxX + 45
    end


    UpdateSpeedValue(tmpValue2 - 45)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

CurrChangeItem = {}
--获取充值数据
function GetPayActivityData()
    local DataTable = {}
    DataTable[1] = "User.getPayActivityData"
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetPayActivityData", 1)
end

function OnGetPayActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetPayActivityData dataJson:  >>>>>>> " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
        end
         XCLOG("OnGetPayActivityData dataJson:  >>>>>>> " .. json4lua_encode(ProgressData))

        for key,DayRewards in pairs(ProgressData.rewards) do
            for RewardsId,Count in pairs(DayRewards) do
                if CurrChangeItem[""..RewardsId] == nil then
                    CurrChangeItem[""..RewardsId] = Count
                else
                    CurrChangeItem[""..RewardsId] = CurrChangeItem[""..RewardsId] + Count
                end
            end
        end
        XCLOG("OK SHOW CurrChangeItem " .. json4lua_encode(CurrChangeItem))
        ConfigRewardView()
        RefreshItemStatus()

    else
        ShowErrorCodeMessage(ec)
    end
end














