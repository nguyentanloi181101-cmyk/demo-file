

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local TWEEN_TYPE_LINEAR 	= 0
local TWEEN_TYPE_QUAD		= 1
local TWEEN_TYPE_CUBIC		= 2
local TWEEN_TYPE_QUART		= 3
local TWEEN_TYPE_QUINT		= 4
local TWEEN_TYPE_SINE		= 5
local TWEEN_TYPE_EXPO		= 6
local TWEEN_TYPE_CIRC		= 7
local TWEEN_TYPE_ELASTIC	= 8
local TWEEN_TYPE_BACK		= 9
local TWEEN_TYPE_BOUNCE		= 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

SHOP_TAB_ITEM = 1
SHOP_TAB_GIFT = 2

ITEM_MARK_TYPE_TE = 1
ITEM_MARK_TYPE_XIN = 2
ITEM_MARK_TYPE_XIAN = 3

EQUIP_BASE_URL = "png/item/equip/"
GEM_BASE_URL = "png/item/gem/"
POTION_BASE_URL = "png/item/potion/"
GIFT_BASE_URL = "png/item/gift/"
MATERIAL_BASE_URL = "png/item/material/"

EFFECT_TYPE_SELECTED = "UI-XZ"
EFFECT_TYPE_REFINING = "UI-lianhua01"
EFFECT_TYPE_BA_GUA = "UI-bagua5"
EFFECT_TYPE_LIAN_HUA = "UI-lianhuaxg"


ItemSelectView = nil
GiftSelectView = nil

ColorIconUrl = {}
ColorIconUrl[1] = "png/ui/frames/green_arrow.png"
ColorIconUrl[2] = "png/ui/frames/blue_arrow.png"
ColorIconUrl[3] = "png/ui/frames/purple_arrow.png"
ColorIconUrl[4] = "png/ui/frames/orange_arrow.png"
ColorIconUrl[5] = "png/ui/frames/yellow_arrow.png"

ShopItemMarkUrl = {}
ShopItemMarkUrl[1] = "png/ui/words/word_te.png"
ShopItemMarkUrl[2] = "png/ui/icons/red_new.png"
ShopItemMarkUrl[3] = "png/ui/words/word_xian.png"


SlideStripCX = nil
SlideStripCW = nil
SlideStripCH = nil

SlideStripMinX = nil
SlideStripMaxX = nil
SlideStripTotalLen = nil
SlideItemW = nil
SlideItemX = nil

CostNumX = nil

IconPlayFlag = nil
IconArr = nil

TargetItem = nil

NewItemsUI = nil
NewItems = {}
NewItemUIW = 392
NewItemUIH = 154

NewItemsGuanggao = {}
NewItemsGuanggao[1] = 4311
NewItemsGuanggao[2] = 4104




HeroXMLInfo = nil
TargetHeroId = nil
TargetPieceId = nil
TargetPieceCount = 0
TargetHeroData = nil
Containers = {}
Taozi = {3001, 3002, 3003, 3004, 3005}

ShopItemUi = {}
PieceShopData = nil
FirstAddItemFlag = false
CurCustomRewards = nil

AddHeroBtnPlayFlag = false

-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum						= 0
local TimerInterval					= {}
local TimeStamp						= {}
local TimerFunction					= {}
local TimerState					= {}
local TimerUserData					= {}

function TimerInitialization()
	TimerNum = 0
	--RegistRareItemRefreshTimer()
end

function RegistTimerEvent(Interval, EventFunction, UserData)
	TimerInterval[TimerNum] 	= Interval
	TimerFunction[TimerNum]		= EventFunction
	TimeStamp[TimerNum]			= 0
	TimerState[TimerNum]		= kOFF
	TimerUserData[TimerNum]		= UserData
	local oldTimerNum			= TimerNum
	TimerNum 					= TimerNum + 1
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
		TimerState[timer] 	= kOFF
		TimeStamp[timer]		= 0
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


IsRunTimer = false
function onShow()
    FBAdsOnShow()
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    InitRefreshPieceCount()
    InitRefreshPieceBtn()
    InitView()

    --宝物商店
    GetBaoWuShopData()
    RefreshBaoWuEssence()

    local tmpX = LeftPartView:getX()
    XCLOG("tmpX : " .. tostring(tmpX))
    if (tmpX < 0) then

        AnimateOnShowInitialization()
        AnimationOnShow()
    end
    IsRunTimer = true
end

function onHide()
    IsRunTimer = false
    HideRedPoint()
end

function onLoad()
	GeneralInitialization()
    ActionParserInitialization()
    FBAdsOnLoad()
end


function GeneralInitialization()
    thisGroup:addListener("Network")
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    RightPartView2 = MainWindow_RightPart2


    ItemListView = MainWindow_RightPart_ItemListView
    CurSoulNumLabel = MainWindow_RightPart_HeroSoulLabel
    CountDownTf = MainWindow_RightPart_CountDownTf
    RefreshPieceCost = MainWindow_RightPart_RefreshLabel
    YuanBaoIcon = MainWindow_RightPart_GoldIcon

    EffectView = MainWindow_EffectView

    EffectView:setHide(true)
    -- InitRefreshPieceBtn()
    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&pieceShopRefreshCd")
    PieceShopRefreshCd = json4lua_decode( jsonStr ).value

    local jsonStr2 = DataCenterGetUserArchiveObjectString("global_setting&&equip2ShopRefreshCd")
    PieceShopRefreshCd2 = json4lua_decode( jsonStr2 ).value

    AnimateOnShowInitialization()

    RoundManagerTimer = thisGroup:StoneTimerRegisterCallBack("UpdateRareItemRefreshStatus", 1, false)

    InitSaveData()
    InitData()

    InitXmlAllText()
    InitBaoWuShopXML()
    TimerInitialization()

    --宝物预览界面加载
    InitXMLView4PreViewBaoWu()
    GetPreShowData()
    InitBaoWuList()

    --宝物商店刷新
    InitBaoWuRefreshCount()
    RefreshBaoWuCost()
end

function InitXmlAllText(  )
   MainWindow_LeftPart_WuHunShop_itemLabel:setText(GetMultiLang("ml_SoulShopWindow&&heroSoulShop"))
   MainWindow_LeftPart_BaoWuShop_itemLabel:setText(GetMultiLang("ml_SoulShopWindow&&equip2Shop"))
   MainWindow_LeftPart_BaoWuLabel:setText(GetMultiLang("ml_SoulShopWindow&&equip2ShowAll"))
   MainWindow_baoWuPreview_Title:setText(GetMultiLang("ml_SoulShopWindow&&equip2ShowAll"))
end

--根据刷新次数确定刷新消耗的元宝
function InitRefreshPieceBtn()

    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&pieceShopRefreshCost")
    local pieceShopRefreshCost = json4lua_decode( jsonStr )

    local freeCount = GetGlobalSettingsValueByKey("SoulShopFreeCount")

    if freeCount > RefreshCount then
        CurRefreshPieceCost = 0
    else
        local addNum = math.floor((RefreshCount - freeCount) / 2)
        CurRefreshPieceCost = tonumber(pieceShopRefreshCost.value) * (math.pow(2, addNum))
    end

    
    local costMax = GetGlobalSettingsValueByKey( "RefreshSoulShopCostMax" )
    if costMax == nil then
        costMax = 0
    end
    
    if CurRefreshPieceCost >= costMax then
        CurRefreshPieceCost = costMax
    end
    local costStr = tostring( CurRefreshPieceCost )

    RefreshPieceCost:setText(costStr)
    XCLOG("costStr  : " .. costStr)

    local textW = RefreshPieceCost:checkLabelStrWidth(costStr)    --获取文本串宽度
    local labelW = RefreshPieceCost:getWidth()
    local iconX = RefreshPieceCost:getX() + labelW/2 + textW/2 + 5
    YuanBaoIcon:setX(iconX)

    RefreshPieceCost:setEnable(false)
    YuanBaoIcon:setEnable(false)

end


--武魂商店刷新次数
RefreshCount = 0
--今日刷新次数
function InitRefreshPieceCount()
    local daily_count = GetDataCenterInfoTool("UserArchive", "daily_count")
    if (daily_count.refreshPieceCount == nil) then
        daily_count.refreshPieceCount = 0
    end
    RefreshCount = daily_count.refreshPieceCount
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


LastWindowName = nil
IsBaoWuMsg  = 1
function onEvent(msgid, is)
    XCLOG("ok in soulshopwindow onEvent...");
    if msgid == EVENT_SEND_HEROID then
        TargetHeroId = is:readUTF8()

        TargetPieceId = nil
        TargetPieceCount = 0

    elseif msgid == EVENT_SEND_CARD_PIECE_ID then
        TargetPieceId = is:readUTF8()
        TargetPieceCount = is:readInt()

        TargetHeroId = nil

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
        if (LastWindowName == "HomeWindow") then
            TargetPieceId = nil
            TargetPieceCount = 0
            TargetHeroId = nil
        end
    elseif msgid == EVENT_INIT_SOUL_SHOP_POINT then
        XCLOG("EVENT_INIT_SOUL_SHOP_POINT")
        InitSaveData()
        InitData()
        StoneTimerEnableTimer(RoundManagerTimer)
        CheckRedPoint()
    elseif msgid == EVENT_GAME_LOG_OUT then
        StoneTimerDisableTimer(RoundManagerTimer)
    elseif msgid == EVENT_SHOW_WUHUN_SHOP then
        SelectWuHunShop()
    elseif msgid == EVENT_SHOW_BAOWU_SHOP then
        SelectBaoWuShop()
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in soulshopwindow onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in soulshopwindow onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)        
    end
end

function CheckTargetItem()
    if (TargetItem ~= nil)  then
        ShowFirstItem(TargetItem)
        TargetItem = nil
    end
end

--初始化数据
function InitData()
    InitPlayerData()
    InitPieceShopData()
    UpdateRareItemData()
end

--初始化 AllCardNum
function InitAllCardNum()
    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local tmpTable = json4lua_decode(json)
    AllCardNum = #tmpTable
    XCLOG("AllCardNum  : " .. AllCardNum)
end

--初始化 PieceShopData
function InitPieceShopData()
    XCLOG(" in   InitPieceShopData ")

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&piece_shop")
    PieceShopData = json4lua_decode(json)
    XCLOG(" InitPieceShopData  PieceShopData: " .. json)
    CurSoulNum = PlayerData.heroSoul
end


function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode( json )
end

function InitView()
    AddItemsToList()
    InitPlayerData()
    CurSoulNumLabel:setText(PlayerData.heroSoul)
    OnClosedPreView()
end

ItemWidth    = 268
ItemHeight   = 116
--添加数据到list
function AddItemsToList()

    GapX         = 10
    GapY         = 10

    NextItemX    = 0
    ListRowY     = 18
    Index        = 0
    ItemOffsetX  = 23
    ItemOffsetY  = 0

    ItemListView:deleteAllSubView()


    XCLOG(" in AddItemsToList ")
    -- local data = PieceShopData

    AllPieceData = {}
    local json = nil
    local itemBaseData = nil
    local tmpPieceData = nil
    XCLOG("PieceShopData : " .. json4lua_encode(PieceShopData))
    for i=1, 6 do
        XCLOG("i : " .. tostring(i))
        tmpPieceData = PieceShopData["item" .. i]
        XCLOG("tmpPieceData : " .. json4lua_encode(tmpPieceData))
        --武侠
        XCLOG("tmpPieceData.type : " .. tostring(tmpPieceData.type))
        if (tmpPieceData.type == 1) then
            json = DataCenterGetUserArchiveObjectString("card_base&&" .. tmpPieceData.id)
            if (json ~= nil) then
                itemBaseData = json4lua_decode( json )

                AllPieceData[i] = itemBaseData
                AllPieceData[i].count = tmpPieceData.count
                AllPieceData[i].buyed = tmpPieceData.buyed
            else

                AllPieceData[i] = {}
            end
        --物品
        else
            json = DataCenterGetUserArchiveObjectString("item_base&&" .. tmpPieceData.id)
            if (json ~= nil) then
                itemBaseData = json4lua_decode( json )

                AllPieceData[i] = itemBaseData
                AllPieceData[i].count = tmpPieceData.count
                AllPieceData[i].buyed = tmpPieceData.buyed
            else

                AllPieceData[i] = {}
            end
        end
    end

    local arr = AllPieceData
    local i = 1
    local j = 1
    local len = #arr
    for k=1, len do
        XCLOG("arr[" .. k .."] : " .. tostring(json4lua_encode(arr[k])))
        if (PieceShopData["item" .. k].type == 1) then
            XCLOG("type == 1 ....... ")
            AddOneHero(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, tostring( k ), i..j, arr[k])
        else
            XCLOG("type ~= 1 ....... ")
            AddOneItem(ListRowY, ItemOffsetX, ItemWidth, ItemHeight, tostring( k ),  i..j, arr[k])
        end
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX
        j = j + 1
        if (j > 2) then
            ItemOffsetX = 23
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end
    end
    ItemListView:setSize(ItemListView:getWidth(), ItemListView:getHeight())
end

--改为数组格式 并排序
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do
            arr[index] = value
            arr[index].sortId = GetItemBaseDataByKey(value.id).sortId

            index = index + 1
        end
        table.sort(arr, SortItemFunc)
    end
    return arr
end
function SortItemFunc(a, b)
    return a.sortId < b.sortId
end

--添加一条碎片到list
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data)
    XCLOG( "Enter AddOneItem")
    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local NameFontSize = 20
    local LevelCostFontSize = 20
    local CostFontSize = 20
    local LevelFontColor = "ffffffff"
    local goldGapX = 4

    local parentView = ItemListView
    local clickFunc = "OnItemClicked"

    local baseview2 = AddView( ItemListView, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight + GapY, false, false )
    local baseview = AddView( baseview2, "itembaseview",  0,  0,  ItemWidth,  ItemHeight + GapY, false, false )
    local bg = AddImageView(baseview, "bg", 0, 0,  ItemWidth,  ItemHeight, false, false, false, "png/ui/windows/PieceShopWindow/list_item_bg.png")
    if (data.id == nil) then
        return
    end

    AddImageView(baseview, "icon", 20, 20,  72,  72, false, false, false, GetItemImageByID(data.id))
    AddLabelView( baseview, "heroName", 125, 6 , 80, 47, AlignLeft, LevelFontType, NameFontSize, GerCardPieceColor(data.color), false, data.name)
    AddLabelView( baseview, "heroName", 5, 56 , 82, 47, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false,  "x" .. data.count)
    local buyBtn = AddButtonView( baseview, key, 115, 50, 136, 47, clickFunc , "", 10, "ffffffff", false, "", "png/ui/windows/PieceShopWindow/buy_btn.png", "png/ui/windows/PieceShopWindow/buy_btn_on.png", 0)
    local itemCount = data.count
    local price = GetDataCenterInfoTool("item_base", data.id .. "&&buySoulNum")
    local curTotalCost = tostring( price * itemCount)
    local itemCostLabel = AddLabelView( baseview2, "costLabel", 125, 52 , 80, 47, AlignCenter, LevelFontType, NameFontSize, LevelFontColor, false, curTotalCost)
    data.price = tonumber(curTotalCost)
    local goldIcon = AddImageView(baseview2, "bg", 180, 42,  47,  47, false, false, false, "png/item/resource/Wu_hun_01.png")
    local labelX = itemCostLabel:getX()
    local labelW = itemCostLabel:getWidth()
    local TextW = itemCostLabel:checkLabelStrWidth(curTotalCost)
    local iconTargetX = labelX + labelW/2 + TextW/2 + goldGapX
    goldIcon:setX(iconTargetX)
    itemCostLabel:setEnable(false)
    goldIcon:setEnable(false)
    -- AddButtonView(baseview, data.id, 15, 15, ItemWidth - 3, ItemHeight - 2, "OnShowCardPieceTip", "", 10, "ffffffff", false, "")
    AddButtonView(baseview, data.id, 10, 10,  77,  77, "OnShowCardPieceTip", "", 10, "ffffffff", false, "", nil, nil, 1)
    ShopItemUi[key] = baseview2
    if data.buyed ~= nil and data.buyed == 1 then
        baseview:enableBrightnessDecay(0.4)
        --AddLabelView( baseview, "buyEndTip", 0, 0, ItemWidth, ItemHeight, AlignCenter, LevelFontType, LevelCostFontSize, LevelFontColor, false, "已购买")
        itemCostLabel:setSize(115, 47)
        itemCostLabel:setText(GetMultiLang("ml_PieceShopWindow&&buyed"))
        itemCostLabel:setColor("FFAAAAAA")
        goldIcon:setHide(true)
        baseview2:setEnable(false)
    end
end

--显示tip
function OnShowCardPieceTip( btn )
    XCLOG( "Enter OnShowCardPieceTip")
    local itemId = btn:getTag()
    local itemData = GetDataCenterInfoTool("item_base", itemId)
    XCLOG("GetItemImageByID(itemId) : " .. tostring(GetItemImageByID(itemId)))
    XCLOG("itemData.name: " .. tostring(itemData.name))
    XCLOG("itemData.desc: " .. tostring(itemData.desc1))
    ShowToolTip(MainWindow, btn, GetItemImageByID(itemId), itemData.name, itemData.desc1,nil,nil,nil,itemId)
end

--获得碎片颜色
function GerCardPieceColor( color )
    color = tonumber(color)
    XCLOG("GerCardPieceColor   color : " .. tostring(color))
    local fontColor = FONT_COLOR_WHITE
    if color == 1 then
        fontColor = FONT_COLOR_GREEN
    elseif color == 2 then
        fontColor = FONT_COLOR_BLUE
    elseif color == 3 then
        fontColor = FONT_COLOR_PURPLE
    elseif color == 4 then
        fontColor = "FFFF9900"--FONT_COLOR_ORANGE
    end
    XCLOG("fontColor : " .. tostring(fontColor))
    return fontColor
end

--点击购买碎片
function OnItemClicked(btn)
    CurItemKey = btn:getTag()
    if (PlayerData.heroSoul < AllPieceData[tonumber(CurItemKey)].price) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&heroSoulNotEnough"), nil, nil, ShowPieceShopWindow, nil, true)
        return
    end
    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_PieceShopWindow&&IsDecidedBuyPiece"), nil, nil, IsDecidedBuyPiece, nil, true)
end

function IsDecidedBuyPiece()
    local DataTable = {}
    DataTable[1] = "Item.buyPiece"
    DataTable[2] = {CurItemKey}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBuyItemComplete", 1)
end

function ShowPieceShopWindow()
    ShowWindowByName("PieceShopWindow",true)
end

--购买碎片 回调
function OnBuyItemComplete( event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnBuyItemComplete  ec : " .. ec)
    XCLOG("OnBuyItemComplete  str : " .. str)
    if (ec == 0) then
        InitPlayerData()
        local data = json4lua_decode(str)
        PieceShopData = data.piece_shop
        XCLOG("PieceShopData : " .. tostring(json4lua_encode(PieceShopData)))
        DataCenterUpdateUserArchiveObject("UserArchive&&piece_shop", json4lua_encode(PieceShopData))
        AddItemsToList()
        CurSoulNumLabel:setText(PlayerData.heroSoul)
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buySuccess"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage( ec )
    end
end


--添加一个武侠到list
function AddOneHero( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data)
    XCLOG("Enter AddOneHero")
    local AlignCenter = 2
    local LevelFontType = "Default-22"
    local NameFontSize = 22
    local LevelCostFontSize = 22
    local CostFontSize = 22
    local LevelFontColor = "ffffffff"
    local goldGapX = 1
    local baseview2 = AddView( ItemListView, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight + GapY, false, false )
    local baseview = AddView( baseview2, "itembaseview",  0,  0,  ItemWidth,  ItemHeight + GapY, false, false )
    local bg = AddImageView(baseview, "bg", 0, 0,  ItemWidth,  ItemHeight, false, false, false, "png/ui/windows/PieceShopWindow/list_item_bg.png")
    if (data.id == nil) then
        return
    end
    ItemWidth = 85
    ItemHeight = 85
    local dataType = CARD_ELEMENT_DICT[data.elementAttr]
    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end
    XCLOG("AddOneHero  data : " .. tostring(json4lua_encode(data)))
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)
    local herobg = AddImageView(baseview, "bg", 18, 17, ItemWidth - 9, ItemHeight - 9, false, false, false, heroBgUrl)
    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 18, 17, ItemWidth - 9, ItemHeight -9, false, false, false, ImageUrl)
    end
    local heroframe = AddImageView(baseview, "frame", 15, 15,  ItemWidth - 3,  ItemHeight - 2, false, false, false, heroFrameUrl)
    local elementIcon = AddImageView(baseview, "icon",17, 16,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png")
    local herobottomview = AddView(baseview, "bottomview", 24, ItemHeight-2, 84, 19, false, false)
    local starLevel = data.starLevel
    local startX = 0
    for i=1, starLevel do
        bottomStone = AddImageView(herobottomview, "heroStone", startX+14, 0, 18, 19, false, false, false, "png/ui/icons/small_star_1.png")
        startX = startX + 18
    end
    local stoneWidth = startX
    herobottomview:setSize(stoneWidth, 19)
    herobottomview:setX( (ItemWidth - stoneWidth)/2)
    AddLabelView( baseview, "heroName", 125, 6 , 80, 47, AlignLeft, LevelFontType, NameFontSize, GetHeroColor(data.id), false, data.name)
    local buyBtn = AddButtonView( baseview, key, 115, 50, 136, 47, "OnBuyButtonPressed" , "", 10, "ffffffff", false, "", "png/ui/windows/PieceShopWindow/buy_btn.png", "png/ui/windows/PieceShopWindow/buy_btn_on.png", 0)
    local itemCount = data.count
    XCLOG("test ----  1")
    local price = GetDataCenterInfoTool("card_base", data.id .. "&&buySoulNum")
    XCLOG("test ----  2")
    local curTotalCost = tostring( price * itemCount) 
    local itemCostLabel = AddLabelView( baseview2, "costLabel", 125, 52 , 80, 47, AlignCenter, LevelFontType, NameFontSize, LevelFontColor, false, curTotalCost)
    XCLOG("test ----  3")
    XCLOG("RefreshCount ___ : " .. tostring(RefreshCount))
    XCLOG("price ___ : " .. tostring(price))
    XCLOG("itemCount ___ : " .. tostring(itemCount))
    XCLOG("curTotalCost ___ : " .. tostring(curTotalCost))
    data.price = tonumber(curTotalCost)
    XCLOG("test ----  4")
    local goldIcon = AddImageView(baseview2, "bg", 180, 42,  47,  47, false, false, false, "png/item/resource/Wu_hun_01.png")
    XCLOG("test ----  5")
    local labelX = itemCostLabel:getX()
    local labelW = itemCostLabel:getWidth()
    local TextW = itemCostLabel:checkLabelStrWidth(curTotalCost)
    XCLOG("test ----  6")
    local iconTargetX = labelX + labelW/2 + TextW/2 + goldGapX
    goldIcon:setX(iconTargetX)
    itemCostLabel:setEnable(false)
    goldIcon:setEnable(false)
    XCLOG("test ----  7")
    AddButtonView(baseview, data.id, 15, 15, ItemWidth - 3, ItemHeight - 2, "OnLookBtnClick", "", 10, "ffffffff", false, "")
    XCLOG("test ----  8")
    ShopItemUi[key] = baseview2
    if data.buyed ~= nil and data.buyed == 1 then
        XCLOG("test ----  9")
        baseview:enableBrightnessDecay(0.4)
        --AddLabelView( baseview, "buyEndTip", 0, 0, ItemWidth, ItemHeight, AlignCenter, LevelFontType, LevelCostFontSize, LevelFontColor, false, "已购买")
        itemCostLabel:setSize(115, 47)
        itemCostLabel:setText(GetMultiLang("ml_PieceShopWindow&&buyed"))
        itemCostLabel:setColor("FFAAAAAA")
        goldIcon:setHide(true)
        baseview2:setEnable(false)
    end
    XCLOG("test ----  10")
end

--获得武侠品质
function GetHeroColor(cardId)
    XCLOG( "Enter GetHeroColor")
    local talent = GetDataCenterInfoTool("card_base", cardId .. "&&talent")
    local fontColor = nil
    if talent <= 10 then
        fontColor = FONT_COLOR_GREEN
    elseif talent < 13 then
        fontColor = FONT_COLOR_BLUE
    elseif talent < 15 then
        fontColor = FONT_COLOR_PURPLE
    else
        fontColor = "FFFF9900"--FONT_COLOR_ORANGE
    end
    return fontColor
end

--获取item_base
function GetItemBaseDataByKey(key)
    XCLOG("key ~~~~ " .. key)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode( jsonStr )
end

RareItemRefreshTimer = nil
--计时相关
function UpdateRareItemRefreshStatus()
    local CurrentTime = DataCenterGetServerTime()
    if IsRunTimer == true then
        if (CurrentTime - LastRefreshTime) > PieceShopRefreshCd then
            RequestNewRareItem(0)
            --LastRefreshTime = CurrentTime
        end

        if (CurrentTime - BaoWuRefreshTime) > Equip2FlushCd then
            RefreshEquipment2Data( 0 )
            --BaoWuRefreshTime = CurrentTime
        end
    end
    local timer = PieceShopRefreshCd-(CurrentTime-LastRefreshTime)
    if timer < 0 then
        timer = 0
    end
    CountDownTf:setText( FormatDuration( timer ) )
    RefreshNextBaoWuTime()
end

--计时相关
function UpdateRareItemData()
    local jsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&piece_shop")
    local pieceShopData = nil
    if jsonStr~=nil then
        XCLOG( "Current Piece Shop String is " .. jsonStr )
        pieceShopData = json4lua_decode( jsonStr )
    else
        RequestNewRareItem(0)
        FirstAddItemFlag = true
        return
    end
    LastRefreshTime = pieceShopData.refreshTime
    CurSoulNumLabel:setText(PlayerData.heroSoul)
end


--判断小红点
IsHaveHero   = false
IsHaveEquip2 = false
function CheckRedPoint()
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        HideRedPoint()
        return
    end
    XCLOG(" CheckRedPoint ")
    InitSaveData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&piece_shop")
    local pieceShopData = nil
    if jsonStr~=nil then
        XCLOG( "Current Piece Shop String is " .. jsonStr )
        pieceShopData = json4lua_decode( jsonStr )
    else
        IsHaveHero  = true
        return
    end
    LastRefreshTime = pieceShopData.refreshTime
    RefreshGap = PieceShopRefreshCd;
    local CurrentTime = DataCenterGetServerTime()
    XCLOG( "CurrentTimeStamp is : " .. CurrentTime )
    XCLOG( "LastRefreshTimeStamp is : " .. LastRefreshTime )
    if (CurrentTime-LastRefreshTime)>RefreshGap then
        IsHaveHero  = true
    else
        if (IsLook() == false) then
            IsHaveHero  = true
        end
    end


    local jsonStr2 = DataCenterGetUserArchiveObjectString("UserArchive&&piece_shop")
    local pieceShopData2 = nil
    if jsonStr2~=nil then
        XCLOG( "Current Piece Shop String is " .. jsonStr2 )
        pieceShopData2 = json4lua_decode( jsonStr2 )
    else
        IsHaveEquip2  = true
        return
    end
    LastRefreshTime2 = pieceShopData2.refreshTime
    RefreshGap2 = PieceShopRefreshCd2;
 
    if (CurrentTime-LastRefreshTime2)>RefreshGap2 then
        IsHaveEquip2  = true
    else
        if (IsLook() == false) then
            IsHaveEquip2  = true
        end
    end

    if IsHaveEquip2 or IsHaveHero then
        ShowRedPoint()
    end
end


--显示小红点
function ShowRedPoint()
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        HideRedPoint()
        return
    end

    local i = 0
    if IsHaveEquip2 == true then
        i = 1 
    end

    if IsHaveHero == true then
        i = 2
    end

    if IsHaveEquip2 and IsHaveHero then
        i = 3
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(HOME_BUTTON_PIECE_SHOP)
    local count = 0
    if i == 3 then
        count = 2
    else
        count = i
    end
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )
    local bos = ByteArrayOutputStream()
    bos:writeInt( i )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SOUL_BUTTON_EFFECT, bis, "PieceShopWindow", true )
    SaveRedPoint( i )
end

--隐藏小红点
function HideRedPoint()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8(HOME_BUTTON_PIECE_SHOP)
    bos:writeInt( 0 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )
    local bos = ByteArrayOutputStream()
    bos:writeInt( 0 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SOUL_BUTTON_EFFECT, bis, "PieceShopWindow", true )
    SaveRedPoint(0)
end


function RequestNewRareItem(useCoin)
    XCLOG("useCoin:"..useCoin)
    -- if (useCoin == 1) then
    --    ShowMessage(MainWindow, "tip", useCoin, "是否花费" .. CurRefreshPieceCost .. "元宝，刷新武侠碎片？", "刷新", nil, RequestNewRareItem2, nil)
    -- else
        RequestNewRareItem2(useCoin)
    -- end

end

CurUseCoin = 0
--刷新
function RequestNewRareItem2(useCoin)

    XCLOG("useCoin:"..useCoin)
    MainWindow:setEnable(false)

    CurUseCoin = useCoin
    XCLOG("CurUseCoin:"..CurUseCoin)
    local DataTable = {}
    DataTable[1] = "Item.refreshPieceShop"
    DataTable[2] = {useCoin}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestRareItemComplete", 1)
end

--刷新武魂商店 回调
function OnRequestRareItemComplete( event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()

    XCLOG("OnRequestRareItemComplete  ec : " .. ec)
    XCLOG("OnRequestRareItemComplete  dataStr : " .. dataStr)

    if (ec == 0) then

        XCLOG("OnRequestRareItemComplete    dataStr : " .. dataStr)
        local pieceShopInfo = json4lua_decode( dataStr )
        PieceShopData = pieceShopInfo.piece_shop

        DataCenterUpdateUserArchiveObject( "UserArchive&&piece_shop", json4lua_encode(PieceShopData) )
        XCLOG( "New Rare Piece Info : " .. dataStr )


        if (CurUseCoin == 1) then

            RefreshCount = RefreshCount + 1
            local daily_count = GetDataCenterInfoTool("UserArchive", "daily_count")
            daily_count.refreshPieceCount = RefreshCount 
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count", json4lua_encode(daily_count) )

            InitRefreshPieceBtn()
        end
        UpdateRareItemData()
        AddItemsToList()
        LastRefreshTime = PieceShopData.refreshTime
        InitPlayerData()
        --UpdateRarePartView()
    else
        ShowErrorCodeMessage( ec )
    end
    MainWindow:setEnable(true)
end

--点击刷新按钮
function OnRefreshPieceBtnClick()
    XCLOG("_____1______")
    if PlayerData.coin < CurRefreshPieceCost then
        XCLOG("_____2______")
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, OnAddYuanbaoBtnClick, nil)
        return
    end
    RequestNewRareItem(1)
end


HasThisCardFlag = false
CanBreakPieceFlag = false
--店家购买
function OnBuyButtonPressed(btn)
    CurItemKey = btn:getTag()
    if (PlayerData.heroSoul < AllPieceData[tonumber(CurItemKey)].price) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&heroSoulNotEnough"), nil, nil, ShowPieceShopWindow, nil, true)
        return
    end
    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_PieceShopWindow&&IsDecidedBuyPiece"), nil, nil, IsDecidedBuyHero, nil, true)
end

function IsDecidedBuyHero()
    HasThisCardFlag = IsHasThisCard(AllPieceData[tonumber(CurItemKey)].id)
    CanBreakPieceFlag = CanBreakPiece(AllPieceData[tonumber(CurItemKey)].id)
    --已拥有该武侠，且能分解成碎片
    if (HasThisCardFlag == true and CanBreakPieceFlag == true) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&changePieceTip"), GetMultiLang("ml_PieceShopWindow&&buy"), nil, OnBuyHeroStart, nil)
        return
    end
    OnBuyHeroStart()
end

CardListHasKey = nil
--调用购买接口
function OnBuyHeroStart()
    MainWindow:setEnable(false)
    XCLOG("in OnBuyHeroStart")
    local cardId = AllPieceData[tonumber(CurItemKey)].id
    XCLOG("cardId : " .. tostring(cardId))
    local cid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")
    XCLOG("cid : " .. tostring(cid))
    CardListHasKey = GetDataCenterInfoTool("UserArchive&&card_list&&data&&card", cid)

    --碎片购买  ，传入位置
    local DataTable = {}
    DataTable[1] = "Item.buyPiece"
    DataTable[2] = {CurItemKey}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBuyButtonPressedComplete", 1)
end


--是否可以转换碎片
function CanBreakPiece(itemId)
    XCLOG("itemId : " .. itemId)
    local cardId = itemId --GetDataCenterInfoTool("card_piece", itemId .. "&&cardId")
    XCLOG("cardId : " .. cardId)
    local breakPieceCount = GetDataCenterInfoTool("card_base", cardId .. "&&breakPieceCount")
    XCLOG("breakPieceCount : " .. tostring(breakPieceCount))
    if (breakPieceCount > 0) then
        XCLOG("CanBreakPiece  return true ")
        return true
    end
    XCLOG("CanBreakPiece  return false ")
    return false
end

--购买 回调
function OnBuyButtonPressedComplete(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnBuyButtonPressedComplete  str : " .. str )
    XCLOG("ec : " .. ec)
    if (ec == 0) then
        InitPlayerData()
        local data = json4lua_decode(str)
        PieceShopData = data.piece_shop
        DataCenterUpdateUserArchiveObject("UserArchive&&piece_shop", json4lua_encode(PieceShopData))
        if (CardListHasKey ~= nil and CanBreakPieceFlag ~= true) then
            
            local dataCard = data.card
            local userCard = GetDataCenterInfoTool("UserArchive&&user_card")
            userCard[tostring(dataCard.id)] = dataCard
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(userCard))

            AddItemsToList()
            CurSoulNumLabel:setText(PlayerData.heroSoul)

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buySuccess"), nil, nil, nil, nil, false)
        else

            if (HasThisCardFlag == true and CanBreakPieceFlag == true) then

                local bos2 = ByteArrayOutputStream()
                bos2:writeUTF8( AllPieceData[tonumber(CurItemKey)].id )
                local bis2 = OutputStreamToInputStream( bos2 )
                sendEvent( EVENT_SEND_CARDID, bis2, "NewHeroIntroWindow")

            else

                local cardData = data.card
                local userCard = GetDataCenterInfoTool("UserArchive", "user_card")
                userCard[tostring(cardData.id)] = cardData
                DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(userCard))

                local bos2 = ByteArrayOutputStream()
                bos2:writeUTF8( tostring(cardData.id) )
                local bis2 = OutputStreamToInputStream( bos2 )
                sendEvent( EVENT_SEND_HEROID, bis2, "NewHeroIntroWindow")
            end


            local bos = ByteArrayOutputStream()
            bos:writeUTF8( "NewHeroIntroWindow" )
            bos:writeBool( true )
            bos:writeBool( true )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


--点击武侠 查看
function OnLookBtnClick(btn)
    local cardId = btn:getTag()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8(  cardId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroBookDetailInfoWindow")
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "HeroBookDetailInfoWindow" )
    bos2:writeBool( true )
    bos2:writeBool( true )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_OPEN_WINDOW, bis2, "UIMainView")
end

--是否有这张卡牌
function IsHasThisCard(cardId)

    XCLOG("cardId : " .. cardId)

    local cid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local allCardKey = json4lua_decode(json)
    XCLOG("allCardKey " .. json4lua_encode(allCardKey))

    local tmpCardId = nil
    local tmpCid = nil
    local len = #allCardKey
    for i=1, len do 
        tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", allCardKey[i] .. "&&cardId")
        tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
        if (tmpCid == cid) then
        XCLOG("IsHasThisCard   return true")
            return true
        end

    end

    XCLOG("cardId : " .. cardId)

    XCLOG("IsHasThisCard   return false")
    return false

end

function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
        RightPartPositionX2 = RightPartView2:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    --RightPartView:setX( RightPositionXOnHide )
    --RightPartView2:setX( RightPositionXOnHide2 )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView2:setPositionTrans(RightPartView2:getX(), RightPartView2:getY(), RightPartPositionX2, RightPartView2:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnShowEnd()

end


function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
    
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
    RightPartView2:setPositionTrans(RightPartView2:getX(), RightPartView2:getY(), sw, RightPartView2:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0.5)
   --OnHideTweenComplete()
end


function OnHideTweenComplete( ft, c, ud )


    thisGroup:ReleaseAllDynamicImage()

    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end

--初始化 本地存储数据
function InitSaveData()

    local fis = FileInputStream("../Documents/SaveData")
    OldSaveData = {}
    if fis:available() ~= 0 then
        local str = fis:readUTF8()
        OldSaveData = json4lua_decode(str)
        if getPlatformToStr() == "Windows Phone 8" then
            fis:delete()
        end
    end

end

--是否看过
function IsLook()

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    local soulShopData = OldSaveData.soulShopData

    if (soulShopData ~= nil and soulShopData[hashKey] == 0) then
        return true
    else
        return false
    end

end

--保存到本地数据
function SaveRedPoint(value)
    local soulShopData = OldSaveData.soulShopData
    if (soulShopData == nil) then
        soulShopData = {}
    end

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    soulShopData[hashKey] = value
    OldSaveData.soulShopData = soulShopData
    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end

end



--返回
function OnGoBackButtonPressed()

    TargetHeroId = nil
    TargetPieceId = nil
    TargetPieceCount = 0
    --sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

    AnimationOnHide()

end


-- *************************************************
-- onEvent Functions
-- *************************************************


-- *************************************************
-- 向导
-- *************************************************

LevelGuideData = nil
function GetLevelGuideData()

    LevelGuideData = {}
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.levelGuide then
        LevelGuideData = ClientEventData.levelGuide
    end

end


function StartLevelGuideMode()
    GetLevelGuideData()

    InLevelGuideMode()
end

function InLevelGuideMode()

    if (LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_PIECE_SHOP)

    end

end



function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 2 then
        ClearRookieGuideMask()
        ClientEventData.levelGuide = LevelGuideData
        local obj = {}
        obj.levelGuide = ClientEventData.levelGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, LevelGuideType .. LevelGuideData[LevelGuideType]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)

        UpdateDateCenterForClientEvent()
    end
end


function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end


-- ******************
-- 宝物商店
-- ******************
CostCountLabel = nil
BaoWuEssenceLabel = nil
RefreshTimeLabel = nil
BaoWuItemListView = nil
function InitBaoWuShopXML()
    CostCountLabel = MainWindow_RightPart2_RefreshLabel
    BaoWuEssenceLabel = MainWindow_RightPart2_BaoWuSoulLabel
    RefreshTimeLabel = MainWindow_RightPart2_CountDownTf
    BaoWuItemListView = MainWindow_RightPart2_ItemListView
end

BaoWuTableList = {}
BaoWuEssence = 0
BaoWuRefreshCount = 0
BaoWuRefreshCost = 0
BaoWuRefreshTime = 0
Equip2FreeCount = 0
function GetBaoWuShopData()
    RefreshEquipment2Data( 0 )
end

--刷新按钮
function RefreshEquipment2Data( isCost )
    local DataTable = {}
    DataTable[1] = "Item.refreshEquip2Shop"
    DataTable[2] = {isCost}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRefreshEquipment2Complete", 1)
end

function OnRefreshEquipment2Complete( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    XCLOG("OnRequestRareItemComplete  ec : " .. ec)
    XCLOG("OnRequestRareItemComplete  dataStr : " .. dataStr)
    local tab = json4lua_decode(dataStr)
    if (ec == 0) then
        BaoWuRefreshTime = tab.equip2_shop.refreshTime
        BaoWuTableList[1] = tab.equip2_shop.item1
        BaoWuTableList[2] = tab.equip2_shop.item2
        BaoWuTableList[3] = tab.equip2_shop.item3
        BaoWuTableList[4] = tab.equip2_shop.item4
        BaoWuTableList[5] = tab.equip2_shop.item5
        BaoWuTableList[6] = tab.equip2_shop.item6
        CreateBaoWuList()
    end
end

--
function OnRefreshBaoWuBtnClick( self )
    if PlayerData.coin < BaoWuRefreshCost then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, OnAddYuanbaoBtnClick, nil)
        return
    end
    RefreshEquipment2Data( 1 )
    BaoWuRefreshCount = BaoWuRefreshCount + 1
    local daily_count = GetDataCenterInfoTool("UserArchive", "daily_count")
    daily_count.refreshEquip2Count = BaoWuRefreshCount 
    DataCenterUpdateUserArchiveObject("UserArchive&&daily_count", json4lua_encode(daily_count) )
    RefreshBaoWuCost()
end

function OnAddYuanbaoBtnClick()
    LastWindowName = "RechargeWindow"

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--刷新宝物精华
function RefreshBaoWuEssence()
    local equip2Soul = GetDataFromDataCenterByKey("UserArchive&&player_info&&equip2Point")
    BaoWuEssenceLabel:setText(equip2Soul)
end

--刷新宝物商店花费
function RefreshBaoWuCost()
    GetRefreshBaoWuCost()
    CostCountLabel:setText(tostring(BaoWuRefreshCost))
end

function InitBaoWuRefreshCount()
   BaoWuRefreshCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshEquip2Count")
   if BaoWuRefreshCount == nil then
        BaoWuRefreshCount = 0
   end
   XCLOG("BaoWuRefreshCount:"..BaoWuRefreshCount)

   Equip2FreeCount = GetGlobalSettingsValueByKey("Equipment2ShopFreeCount")
   if Equip2FreeCount == nil then
        return
   end
   XCLOG("Equip2FreeCount:"..Equip2FreeCount)

   Equip2RefreshCost = GetGlobalSettingsValueByKey("equip2ShopRefreshCost")
   if Equip2RefreshCost == nil then
        return
   end
   XCLOG("Equip2RefreshCost:"..Equip2RefreshCost)

   Equip2CostMax = GetGlobalSettingsValueByKey("RefreshEquip2ShopCostMax")
   if Equip2CostMax == nil then
        return
   end
   XCLOG("Equip2CostMax:"..Equip2CostMax)

   Equip2FlushCd = GetGlobalSettingsValueByKey("equip2ShopRefreshCd")
   if Equip2FlushCd == nil then
        return
   end
end

function GetRefreshBaoWuCost()
    XCLOG("freeCount:"..tostring(Equip2FreeCount))
    XCLOG("BaoWuRefreshCount:"..tostring(BaoWuRefreshCount))
    
    if BaoWuRefreshCount >= Equip2FreeCount then
        local addNum = math.floor((BaoWuRefreshCount - Equip2FreeCount) / 2)
        BaoWuRefreshCost = tonumber(Equip2RefreshCost) * (math.pow(2, addNum))
    else
        BaoWuRefreshCost = 0
    end
    if BaoWuRefreshCost >= Equip2CostMax then
        BaoWuRefreshCost = Equip2CostMax
    end
end

--创建宝物列表
function CreateBaoWuList()
    XCLOG("CreateBaoWuList")
    BaoWuItemListView:deleteAllSubView()
    local posX = 22
    local posY = 16
    local lineCount = 1
    XCLOG("BaoWuTableList:"..json4lua_encode(BaoWuTableList))
    for k,v in pairs(BaoWuTableList) do
        if lineCount > 2 then
            posX = 22
            posY = posY + 125
            lineCount = 1
        end
        CreateBaoWuItem( posX , posY , v.id , k , v.buyed)
        lineCount = lineCount + 1
        posX = posX + 280
    end
end

--创建一件宝物
function CreateBaoWuItem( posX , posY , itemId , pos , buyed)
    XCLOG( "Enter CreateBaoWuItem " .. "item Id :" .. tostring(itemId))
    local baseview = AddView( BaoWuItemListView, pos , posX, posY, 268, 116, false, false )
    AddImageView(baseview, "bg", 0, 0, 268, 116, false, false, false, "png/ui/windows/PieceShopWindow/list_item_bg.png", true)
    local src = GetItemImageByID( itemId )
    XCLOG("src:"..src)
    AddImageView(baseview, "header", 20, 20, 72, 72, false, false, false, src, true)
    local btn = AddButtonView( baseview, itemId, 20, 20, 72, 72, "OnShowEquipment2Tip" , "", 10, "ffffffff", false, "", "", "", 1)
    btn:setDefaultClick(false)
    local name = GetDataCenterInfoTool("item_base&&"..itemId.."&&name")
    local colorLevel = GetDataCenterInfoTool("item_base&&"..itemId.."&&color")
    local color = nil
    if colorLevel == 3 then
        color = COLOR_INDEX_FONT_COLOR_PURPLE
    elseif colorLevel == 4 then
        color = COLOR_INDEX_FONT_COLOR_ORANGE
    end
    AddLabelView( baseview, "name", 125, 17 , 130, 25, AlignLeft, "Default-22", 22, COLORTABLE[color], false, name)
    AddButtonView( baseview, itemId, 115, 50, 136, 47, "OnBuyEquip2ButtonPressed" , "", 10, "ffffffff", false, "", "png/ui/windows/PieceShopWindow/buy_btn.png", "png/ui/windows/PieceShopWindow/buy_btn_on.png", 0)
    local cost = GetDataFromDataCenterByKey("equipment2_shop&&"..itemId.."&&sellPrice")
    XCLOG("gggggggggdgdggd...." .. tostring(cost))
    if cost == nil then
        XCLOG("ggggggggsdsd...")
        return
    end
    XCLOG("gggggggggaaddssssssssgd....")
    local costLabel = AddLabelView( baseview, "costLabel", 125, 52 , 80, 47, AlignCenter, "Default-22", 22, "ffffffff", false, cost)
    costLabel:setTouchEnable(0)
    local hun = AddImageView(baseview, "bg", 180, 42,  47,  47, false, false, false, "png/ui/windows/PieceShopWindow/equipment2Soul.png")
    hun:setTouchEnable(0)
    if buyed ~= nil then
        XCLOG("创建遮罩")
        AddGroupView(baseview, "Tag", 0, 0, 268, 116, "99000000", "99000000", false, false, false)
    end
end

SuperView = nil
pos       = 0
function OnBuyEquip2ButtonPressed( self )
    XCLOG("OnBuyEquip2ButtonPressed...")
    InitPlayerData()
    local itemId = tonumber(self:getTag())
    XCLOG("itemId****"..itemId)
    pos = self:getSuper():getTag()
    local price = GetDataFromDataCenterByKey("equipment2_shop&&"..itemId.."&&sellPrice")
    if price == nil then
        XCLOG("价格为空")
        return
    end
    if PlayerData.equip2Point < price then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_SoulShopWindow&&littleToBuy"), nil, nil, ShowPieceShopWindow, nil, true)
        return
    end
    if pos == nil then
        XCLOG("位置为空")
        return
    end
    SuperView = self:getSuper()
    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_PieceShopWindow&&IsDecidedBuyPiece"), nil, nil, IsDecidedBuyEquipment2, nil, true)

    
end

function IsDecidedBuyEquipment2()
    local DataTable = {}
    DataTable[1] = "Item.buyEquip2"
    DataTable[2] = {pos}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    AddGroupView(SuperView , "Tag", 0, 0, 268, 116, "99000000", "99000000", false, false, false)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "BuyEquip2CallBack", 1)
    XCLOG("BUY")
end

function BuyEquip2CallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str....."..str)
    if ec == 0 then
        local data = json4lua_decode(str)
        local equip2Data = data.equipment2
        local userEquip2 = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
        userEquip2[tostring(equip2Data.id)] = equip2Data
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2", json4lua_encode(userEquip2))
        local userEquip3 = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buySuccess"), nil, nil, nil, nil, false)
        RefreshBaoWuEssence()
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnShowEquipment2Tip( self )
    local itemId = self:getTag()
    XCLOG("itemId:"..itemId)
    local iconURL = GetItemImageByID(itemId)
    local name = GetDataCenterInfoTool("item_base&&"..itemId.."&&name")
    ShowToolTip( MainWindow, self, iconURL, name, nil, nil, nil, nil , itemId )
end

--刷新下次刷新时间
function RefreshNextBaoWuTime()
    local currentTime = DataCenterGetServerTime()
    local timer = Equip2FlushCd-(currentTime-BaoWuRefreshTime)
    if timer < 0 then
        timer = 0
    end
    RefreshTimeLabel:setText( FormatDuration( timer ) )
end

-- ******************
-- 宝物预览
-- ******************
BaoWuListView = nil
BaoWuListTitle = nil
function InitXMLView4PreViewBaoWu( ... )
    BaoWuListView = MainWindow_baoWuPreview_baoWuScoreViewContimer_ItemList
    BaoWuListTitle = MainWindow_baoWuPreview_Title
end

--显示宝物预览
function OnShowBaoWuButtonPressed( self )
    MainWindow_baoWuPreview:setHide(false)
end

--关闭宝物预览
function OnClosedPreView( self )
    MainWindow_baoWuPreview:setHide(true)
    HideToolTip()
end

BaoWuTable = {}
--取得预览宝物数据
function GetPreShowData( ... )
    local equipment2Data = GetDataFromDataCenterByKey("equipment2_shop")
    XCLOG("equipment2Data.."..json4lua_encode(equipment2Data))
    DataCenterSetCustomData("equipment2_shop",json4lua_encode(equipment2Data))
    
    if equipment2Data == nil then
        return
    end

    for k,v in pairs(equipment2Data) do
        local aBaoWu = {}
        aBaoWu.sortId = v.id
        aBaoWu.itemId = v.itemId
        aBaoWu.src = GetItemImageByID( v.itemId )
        thisGroup:RetainImage(aBaoWu.src)
        --aBaoWu.name = v.itemName
        table.insert(BaoWuTable,aBaoWu) 
    end
    XCLOG("BaoWuTable:"..json4lua_encode(BaoWuTable))
end

function sortFun( a , b )
    return a.sortId < b.sortId
end

CELLCOUNT_IN_LINE = 5
BAOWU_WIDTH       = 96
BAOWU_HEIGHT      = 96
FONT_TYPE         = "Default-20"
FONT_SIZE         = 20
--初始化宝物列表
function InitBaoWuList( ... )
    local posX = 0
    local posY = 0
    local curCellIndex = 1
    ChannelID = getChannel()
    for k,v in pairs(BaoWuTable) do
        if curCellIndex > CELLCOUNT_IN_LINE then
            posX = 0
            posY = posY + BAOWU_HEIGHT + 20
            curCellIndex = 1
        end
        AddOneBaoWuToList( posX , posY , v)
        posX = posX + BAOWU_WIDTH + 18
        curCellIndex = curCellIndex + 1
    end
    BaoWuListView:setSize(BaoWuListView:getWidth(),BaoWuListView:getHeight())
end

function RemoveAllBaoWu()
    BaoWuListView:deleteAllSubView()
    BaoWuTable = {}
end
--添加一件宝物
function AddOneBaoWuToList( x , y , v )
    local baseview = AddView( BaoWuListView, "baseview", x, y, BAOWU_WIDTH, BAOWU_HEIGHT, false, false )
    AddImageView(baseview, "icon", 0, 0, BAOWU_WIDTH, BAOWU_HEIGHT, false, false, false, v.src, true)
    local name = GetDataFromDataCenterByKey("item_base&&"..v.itemId .."&&name")
    if IsYNPlatformChannel() then
        AddLabelView( baseview, "name", 0, BAOWU_HEIGHT - 15, BAOWU_WIDTH, 10, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, name)
    end
    XCLOG("~~~~~~~~~~~~~~~~~~"..json4lua_encode(v))
    local btn = AddButtonView( baseview, json4lua_encode(v), 0, 0, BAOWU_WIDTH, BAOWU_HEIGHT, "OnBaoWuItemPressed", "", 10, "", false, "", "", "",1)
    btn:setDefaultClick(false)
end


--宝物点击事件，显示宝物Tip
function OnBaoWuItemPressed( self )
    XCLOG("self:getTag:"..self:getTag())
    local v = json4lua_decode(self:getTag())
    local name = GetDataFromDataCenterByKey("item_base&&"..v.itemId .."&&name")
    ShowToolTip( MainWindow, self, v.src, name, "nil", nil, nil, nil , v.itemId )
end


-- ******************
-- 武魂商店和宝物商店切换
-- ******************
function OnWuHunButtonPressed(self)
    SelectWuHunShop()
end
function OnBaoWuButtonPressed(self)
    SelectBaoWuShop()
end

function SelectWuHunShop()
    MainWindow_RightPart:setHide(false)
    MainWindow_RightPart2:setHide(true)
    MainWindow_LeftPart_WuHunShop_downBg:setHide(false)
    MainWindow_LeftPart_WuHunShop_upBg:setHide(true)
    MainWindow_LeftPart_BaoWuShop_downBg:setHide(true)
    MainWindow_LeftPart_BaoWuShop_upBg:setHide(false)
end

function SelectBaoWuShop()
    MainWindow_RightPart:setHide(true)
    MainWindow_RightPart2:setHide(false)
    MainWindow_LeftPart_WuHunShop_downBg:setHide(true)
    MainWindow_LeftPart_WuHunShop_upBg:setHide(false)
    MainWindow_LeftPart_BaoWuShop_downBg:setHide(false)
    MainWindow_LeftPart_BaoWuShop_upBg:setHide(true)
end







-- ************************************************************************************************************************************
-- FB Ads Service 
-- ************************************************************************************************************************************

function FBAdsCustomInit()
    -- FBADsServiceID_SoulShop
    FBAdsSetFBAdsServiceID(FBADsServiceID_SoulShop)
    FBAdsSetServiceEnable(FBADsServiceID_SoulShop, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_SoulShop, "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_btn_on.png", "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_disable.png")
    FBAdsSetAnimatingDriverControl(MainWindow)
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_SoulShop, 
        MainWindow_RightPart_CountDown, 
        MainWindow_RightPart_CountDown_H0, 
        MainWindow_RightPart_CountDown_H1, 
        MainWindow_RightPart_CountDown_M0, 
        MainWindow_RightPart_CountDown_M1, 
        MainWindow_RightPart_CountDown_S0, 
        MainWindow_RightPart_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_SoulShop, MainWindow_RightPart_4)
    FBAdsSetServiceCallingFunction(FBADsServiceID_SoulShop, FBAds_RequestNewRareItem2)

    if FBAdsIsEnabled(FBADsServiceID_SoulShop) then
        MainWindow_RightPart_RefreshWord:setPosition(MainWindow_RightPart_RefreshWord:getX() - 350, MainWindow_RightPart_RefreshWord:getY() + 18)
        MainWindow_RightPart_CountDownTf:setPosition(MainWindow_RightPart_CountDownTf:getX() - 350, MainWindow_RightPart_CountDownTf:getY() + 18)

        MainWindow_RightPart_HeroSoulBg:setY(MainWindow_RightPart_HeroSoulBg:getY() - 18)
        MainWindow_RightPart_HeroSoulLabel:setY(MainWindow_RightPart_HeroSoulLabel:getY() - 18)
        MainWindow_RightPart_HeroSoulIcon:setY(MainWindow_RightPart_HeroSoulIcon:getY() - 18)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_SoulShop, true)
    end

    -- FBADsServiceID_EssenceShop
    FBAdsSetFBAdsServiceID(FBADsServiceID_EssenceShop)
    FBAdsSetServiceEnable(FBADsServiceID_EssenceShop, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_EssenceShop, "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_btn_on.png", "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_disable.png")
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_EssenceShop, 
        MainWindow_RightPart2_CountDown, 
        MainWindow_RightPart2_CountDown_H0, 
        MainWindow_RightPart2_CountDown_H1, 
        MainWindow_RightPart2_CountDown_M0, 
        MainWindow_RightPart2_CountDown_M1, 
        MainWindow_RightPart2_CountDown_S0, 
        MainWindow_RightPart2_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_EssenceShop, MainWindow_RightPart2_5)
    FBAdsSetServiceCallingFunction(FBADsServiceID_EssenceShop, FBAds_RefreshEquipment2Data)

    if FBAdsIsEnabled(FBADsServiceID_EssenceShop) then
        MainWindow_RightPart2_RefreshWord:setPosition(MainWindow_RightPart2_RefreshWord:getX() - 350, MainWindow_RightPart2_RefreshWord:getY() + 18)
        MainWindow_RightPart2_CountDownTf:setPosition(MainWindow_RightPart2_CountDownTf:getX() - 350, MainWindow_RightPart2_CountDownTf:getY() + 18)

        MainWindow_RightPart2_HeroSoulBg:setY(MainWindow_RightPart2_HeroSoulBg:getY() - 18)
        MainWindow_RightPart2_BaoWuSoulLabel:setY(MainWindow_RightPart2_BaoWuSoulLabel:getY() - 18)
        MainWindow_RightPart2_HeroSoulIcon:setY(MainWindow_RightPart2_HeroSoulIcon:getY() - 18)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_EssenceShop, true)
    end
end

function FBAds_RequestNewRareItem2()
    local useCoin = 1
    XCLOG("ok in FBAds_RequestNewRareItem2 useCoin:"..useCoin)
    MainWindow:setEnable(false)

    CurUseCoin = useCoin
    XCLOG("ok in FBAds_RequestNewRareItem2 CurUseCoin:"..CurUseCoin)
    local DataTable = {}
    DataTable[1] = "Item.refreshPieceShop"
    DataTable[2] = {useCoin, 1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "FBAds_OnRequestRareItemComplete", 1)
end

--刷新武魂商店 回调
function FBAds_OnRequestRareItemComplete( event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()

    XCLOG("FBAds_OnRequestRareItemComplete OnRequestRareItemComplete  ec : " .. ec)
    XCLOG("FBAds_OnRequestRareItemComplete OnRequestRareItemComplete  dataStr : " .. dataStr)

    if (ec == 0) then

        XCLOG("FBAds_OnRequestRareItemComplete OnRequestRareItemComplete    dataStr : " .. dataStr)
        local pieceShopInfo = json4lua_decode( dataStr )
        PieceShopData = pieceShopInfo.piece_shop

        DataCenterUpdateUserArchiveObject( "UserArchive&&piece_shop", json4lua_encode(PieceShopData) )
        XCLOG( "FBAds_OnRequestRareItemComplete New Rare Piece Info : " .. dataStr )


        if (CurUseCoin == 1) then

            RefreshCount = RefreshCount + 1
            local daily_count = GetDataCenterInfoTool("UserArchive", "daily_count")
            daily_count.refreshPieceCount = RefreshCount 
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count", json4lua_encode(daily_count) )

            InitRefreshPieceBtn()
        end
        UpdateRareItemData()
        AddItemsToList()
        LastRefreshTime = PieceShopData.refreshTime
        InitPlayerData()

        FBAdsModifyStateData(FBADsServiceID_SoulShop)
        FBAdsEnableTimer()

    else
        ShowErrorCodeMessage( ec )
    end
    MainWindow:setEnable(true)
end

function FBAds_RefreshEquipment2Data()
    local isCost = 1
    local DataTable = {}
    DataTable[1] = "Item.refreshEquip2Shop"
    DataTable[2] = {isCost, 1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "ok in FBAds_RefreshEquipment2Data Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "FBAds_OnRefreshEquipment2Complete", 1)
end

function FBAds_OnRefreshEquipment2Complete( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    XCLOG("FBAds_OnRefreshEquipment2Complete OnRequestRareItemComplete  ec : " .. ec)
    XCLOG("FBAds_OnRefreshEquipment2Complete OnRequestRareItemComplete  dataStr : " .. dataStr)
    local tab = json4lua_decode(dataStr)
    if (ec == 0) then
        BaoWuRefreshTime = tab.equip2_shop.refreshTime
        BaoWuTableList[1] = tab.equip2_shop.item1
        BaoWuTableList[2] = tab.equip2_shop.item2
        BaoWuTableList[3] = tab.equip2_shop.item3
        BaoWuTableList[4] = tab.equip2_shop.item4
        BaoWuTableList[5] = tab.equip2_shop.item5
        BaoWuTableList[6] = tab.equip2_shop.item6
        CreateBaoWuList()

        FBAdsModifyStateData(FBADsServiceID_EssenceShop)
        FBAdsEnableTimer()
    end
end







