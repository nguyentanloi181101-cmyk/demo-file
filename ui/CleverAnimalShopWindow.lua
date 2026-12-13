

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
    RightPartView2 = MainWindow_RightPart2

    EffectView = MainWindow_EffectView

    EffectView:setHide(true)
    -- InitRefreshPieceBtn()
    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&pieceShopRefreshCd")
    PieceShopRefreshCd = json4lua_decode( jsonStr ).value

    local jsonStr2 = DataCenterGetUserArchiveObjectString("global_setting&&equip2ShopRefreshCd")
    PieceShopRefreshCd2 = json4lua_decode( jsonStr2 ).value

    AnimateOnShowInitialization()

    RoundManagerTimer = thisGroup:StoneTimerRegisterCallBack("UpdateRareItemRefreshStatus", 1, false)
    StoneTimerEnableTimer(RoundManagerTimer)

    InitSaveData()
    InitData()

    InitXmlAllText()
    InitBaoWuShopXML()
    TimerInitialization()

    --宝物预览界面加载
    --InitXMLView4PreViewBaoWu()
    --GetPreShowData()
    --InitBaoWuList()

    --宝物商店刷新
    InitBaoWuRefreshCount()
    RefreshBaoWuCost()
end

function InitXmlAllText(  )
   -- MainWindow_LeftPart_WuHunShop_itemLabel:setText(GetMultiLang("ml_SoulShopWindow&&heroSoulShop"))
   MainWindow_LeftPart_LingShouShop_itemLabel:setText(GetMultiLang("ml_LingShouWindow&&lingShouShop"))
   -- MainWindow_LeftPart_BaoWuLabel:setText(GetMultiLang("ml_SoulShopWindow&&equip2ShowAll"))
   -- MainWindow_baoWuPreview_Title:setText(GetMultiLang("ml_SoulShopWindow&&equip2ShowAll"))
end

--武魂商店刷新次数
RefreshCount = 0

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
    XCLOG("ok in cleveranimalshopwindow onEvent...");
    if msgid == EVENT_MESSAGE_OK_CALLBACK then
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
        XCLOG("EVENT_INIT_SOUL_SHOP_POINT.....")
        InitSaveData()
        InitData()
        StoneTimerEnableTimer(RoundManagerTimer)
    elseif msgid == EVENT_GAME_LOG_OUT then
        StoneTimerDisableTimer(RoundManagerTimer)
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in cleveranimalshopwindow onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in cleveranimalshopwindow onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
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
end


function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode( json )
end

function InitView()
    InitPlayerData()
    OnClosedPreView()
end

--获取item_base
function GetItemBaseDataByKey(key)
    XCLOG("key ~~~~ " .. key)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode( jsonStr )
end

function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX2 = RightPartView2:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView2:setPositionTrans(RightPartView2:getX(), RightPartView2:getY(), RightPartPositionX2, RightPartView2:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnShowEnd()

end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
    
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

RareItemRefreshTimer = nil
--计时相关
function UpdateRareItemRefreshStatus()
    -- XCLOG("UpdateRareItemRefreshStatus")
    local CurrentTime = DataCenterGetServerTime()
    if IsRunTimer == true then
        if (CurrentTime - BaoWuRefreshTime) > Equip2FlushCd then
            RefreshEquipment2Data( 0 )
            --BaoWuRefreshTime = CurrentTime
        end
    end
    RefreshNextBaoWuTime()
end


--返回
function OnGoBackButtonPressed()

    AnimationOnHide()

end


-- *************************************************
-- onEvent Functions
-- *************************************************


-- ******************
-- 灵兽商店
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
    DataTable[1] = "Item.refreshLingshouShop"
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
        BaoWuRefreshTime = tab.lingshou_shop.refreshTime
        BaoWuTableList[1] = tab.lingshou_shop.item1
        BaoWuTableList[2] = tab.lingshou_shop.item2
        BaoWuTableList[3] = tab.lingshou_shop.item3
        BaoWuTableList[4] = tab.lingshou_shop.item4
        BaoWuTableList[5] = tab.lingshou_shop.item5
        BaoWuTableList[6] = tab.lingshou_shop.item6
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
    daily_count.refreshLingshouCount = BaoWuRefreshCount 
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
    local equip2Soul = GetDataFromDataCenterByKey("UserArchive&&player_info&&lingshouPoint")
    BaoWuEssenceLabel:setText(equip2Soul)
end

--刷新宝物商店花费
function RefreshBaoWuCost()
    GetRefreshBaoWuCost()
    CostCountLabel:setText(tostring(BaoWuRefreshCost))
end

function InitBaoWuRefreshCount()
   BaoWuRefreshCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshLingshouCount")
   if BaoWuRefreshCount == nil then
        BaoWuRefreshCount = 0
   end
   XCLOG("BaoWuRefreshCount:"..BaoWuRefreshCount)

   Equip2FreeCount = GetGlobalSettingsValueByKey("linghsouShopFreeCount")
   if Equip2FreeCount == nil then
        return
   end
   XCLOG("Equip2FreeCount:"..Equip2FreeCount)

   Equip2RefreshCost = GetGlobalSettingsValueByKey("linghsouShopRefreshCost")
   if Equip2RefreshCost == nil then
        return
   end
   XCLOG("Equip2RefreshCost:"..Equip2RefreshCost)

   Equip2CostMax = GetGlobalSettingsValueByKey("RefreshlingshouShopCostMax")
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
    local cost = GetDataFromDataCenterByKey("lingshou_shop&&"..itemId.."&&sellPrice")
    XCLOG("gggggggggdgdggd...." .. tostring(cost))
    if cost == nil then
        XCLOG("ggggggggsdsd...")
        return
    end
    XCLOG("gggggggggaaddssssssssgd....")
    local costLabel = AddLabelView( baseview, "costLabel", 125, 52 , 80, 47, AlignCenter, "Default-22", 22, "ffffffff", false, cost)
    costLabel:setTouchEnable(0)
    local hun = AddImageView(baseview, "bg", 195, 42,  47,  47, false, false, false, "png/ui/windows/PieceShopWindow/lingShouSoul.png")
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
    local price = GetDataFromDataCenterByKey("lingshou_shop&&"..itemId.."&&sellPrice")
    if price == nil then
        XCLOG("价格为空")
        return
    end
    if PlayerData.lingshouPoint < price then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LingShouWindow&&littleToBuy"), nil, nil, ShowPieceShopWindow, nil, true)
        return
    end
    if pos == nil then
        XCLOG("位置为空")
        return
    end
    SuperView = self:getSuper()
    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_PieceShopWindow&&IsDecidedBuyPiece"), nil, nil, IsDecidedBuyEquipment2, nil, true)

    
end

function ShowPieceShopWindow()
    ShowWindowByName("PieceShopWindow",true)
end

function IsDecidedBuyEquipment2()
    local DataTable = {}
    DataTable[1] = "Item.buyLingshou"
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
        local lingShouData = data.lingshou
        local userEquip2 = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
        for i,v in pairs(lingShouData) do
            userEquip2[tostring(v.id)] = v
        end     
        DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou", json4lua_encode(userEquip2))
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
    if (IsYNPlatformChannel() == false) then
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



-- ************************************************************************************************************************************
-- FB Ads Service 
-- ************************************************************************************************************************************

function FBAdsCustomInit()
    -- FBADsServiceID_LingShouShop
    FBAdsSetFBAdsServiceID(FBADsServiceID_LingShouShop)
    FBAdsSetServiceEnable(FBADsServiceID_LingShouShop, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_LingShouShop, "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_btn_on.png", "png/ui/extras/facebookAdsButtons/Quay_lo/refresh_ads_disable.png")
    FBAdsSetAnimatingDriverControl(MainWindow)
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_LingShouShop, 
        MainWindow_RightPart2_CountDown, 
        MainWindow_RightPart2_CountDown_H0, 
        MainWindow_RightPart2_CountDown_H1, 
        MainWindow_RightPart2_CountDown_M0, 
        MainWindow_RightPart2_CountDown_M1, 
        MainWindow_RightPart2_CountDown_S0, 
        MainWindow_RightPart2_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_LingShouShop, MainWindow_RightPart2_6)
    FBAdsSetServiceCallingFunction(FBADsServiceID_LingShouShop, FBAds_RefreshEquipment2Data)

    if FBAdsIsEnabled(FBADsServiceID_LingShouShop) then
        MainWindow_RightPart2_RefreshWord:setPosition(MainWindow_RightPart2_RefreshWord:getX() - 350, MainWindow_RightPart2_RefreshWord:getY() + 18)
        MainWindow_RightPart2_CountDownTf:setPosition(MainWindow_RightPart2_CountDownTf:getX() - 350, MainWindow_RightPart2_CountDownTf:getY() + 18)

        MainWindow_RightPart2_HeroSoulBg:setY(MainWindow_RightPart2_HeroSoulBg:getY() - 18)
        MainWindow_RightPart2_BaoWuSoulLabel:setY(MainWindow_RightPart2_BaoWuSoulLabel:getY() - 18)
        MainWindow_RightPart2_HeroSoulIcon:setY(MainWindow_RightPart2_HeroSoulIcon:getY() - 18)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_LingShouShop, true)
    end
end

function FBAds_RefreshEquipment2Data()
    local isCost = 1
    local DataTable = {}
    DataTable[1] = "Item.refreshLingshouShop"
    DataTable[2] = {isCost, 1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "ok in FBAds_RefreshEquipment2Data Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "FBAds_OnRefreshEquipment2Complete", 1)
end

function FBAds_OnRefreshEquipment2Complete( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    XCLOG("FBAds_OnRefreshEquipment2Complete  ec : " .. ec)
    XCLOG("FBAds_OnRefreshEquipment2Complete  dataStr : " .. dataStr)
    local tab = json4lua_decode(dataStr)
    if (ec == 0) then
        BaoWuRefreshTime = tab.lingshou_shop.refreshTime
        BaoWuTableList[1] = tab.lingshou_shop.item1
        BaoWuTableList[2] = tab.lingshou_shop.item2
        BaoWuTableList[3] = tab.lingshou_shop.item3
        BaoWuTableList[4] = tab.lingshou_shop.item4
        BaoWuTableList[5] = tab.lingshou_shop.item5
        BaoWuTableList[6] = tab.lingshou_shop.item6
        CreateBaoWuList()

        FBAdsModifyStateData(FBADsServiceID_LingShouShop)
        FBAdsEnableTimer()
    end
end













