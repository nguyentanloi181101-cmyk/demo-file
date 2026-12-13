

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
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
LastWindowName              = nil
GroupInitialized            = false

LeftPartView            = nil 
RightPartView           = nil 
BottomEquipView			= nil
BottomItemView          = nil
LeftPartPositionX       = 0
RightPartPositionX      = 0
Count                   = 0

ItemNameLabel               = nil
QiangHuaLevelLabel          = nil
ItemImage                   = nil
AvailableLevelLabel         = nil
CountLabel                  = nil
PriceLabel                  = nil
ItemInfoLabel               = nil


SelectedItem                = nil
SelectedItemIndex           = nil
LastSelectedItem            = nil
LastSelectedItemIndex       = nil
SelectedItemNum             = nil

REFRESH_TYPE_UPDATE         = 1
REFRESH_TYPE_ADD            = 2
REFRESH_TYPE_REMOVE         = 3

ITEM_TYPE_EQUIPMENT = "equipment"
ITEM_TYPE_GEM = "gem"
ITEM_TYPE_ITEM = "item"
ITEM_TYPE_PIECE = "cardPiece"
ITEM_TYPE_EQUIP2_PIECE = "equip2Piece"
ITEM_TYPE_LINGSHOU_PIECE = "lingshoupiece"

EFFECT_TYPE_SELECTED = "UI-XZ"
EFFECT_TYPE_ADD_BAG = "jia5"

EFFECT_TYPE_MAGICS = {}
EFFECT_TYPE_MAGICS[1] = "UI-fulinglv"
EFFECT_TYPE_MAGICS[2] = "UI-fulinglan"
EFFECT_TYPE_MAGICS[3] = "UI-fulingzi"
EFFECT_TYPE_MAGICS[4] = "UI-fulingcheng"
EFFECT_TYPE_MAGICS[5] = "UI_lingfu"

ColorIconUrl = {}
ColorIconUrl[1] = "png/ui/frames/green_arrow.png"
ColorIconUrl[2] = "png/ui/frames/blue_arrow.png"
ColorIconUrl[3] = "png/ui/frames/purple_arrow.png"
ColorIconUrl[4] = "png/ui/frames/orange_arrow.png"
ColorIconUrl[5] = "png/ui/frames/yellow_arrow.png"
ColorIconUrl[5] = "png/ui/frames/red_arrow.png"

GemBaseData = {}

EQUIP_BASE_URL = "png/item/equip/"
GEM_BASE_URL = "png/item/gem/"
POTION_BASE_URL = "png/item/potion/"
MATERIAL_BASE_URL = "png/item/material/"
GIFT_BASE_URL = "png/item/gift/"

CurItemMaxNum = 99
CurUseNum = 1
AllCardNum = 0

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

NewItemsArr = {}
MaxBagNum = 0
NewGemsPiecesArr = {}
BagItemUI = {}

JumpFlag = false

GemBagFlag = false
PieceBagFlag = false
AnimalPieceBagFlag = false

TargetItems = nil

PieceNewPointViewId = nil

ScrollImageTable = {}
ButtonTimerFlag = nil
ButtonTimer = nil

CurSelectGemNum = 1 --当前选择的宝石数量
CanComposeGemMaxNum = 0  --可以合成的宝石最大数量
IsShowGemPanel = false --是否展示GemPanel

OpenTrumpWindowFlag = false -- 宝物升星专用的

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

function onShow()

    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	
    --控件赋值
	ItemNameLabel = MainWindow_BottomEquipPanel_ItemName
	QiangHuaLevelLabel = MainWindow_BottomEquipPanel_QiangHuaLevel
	ItemImage = MainWindow_BottomEquipPanel_ItemImage
	AvailableLevelLabel = MainWindow_BottomEquipPanel_AvailableLevel
	CountLabel = MainWindow_BottomEquipPanel_Count
	PriceLabel = MainWindow_BottomEquipPanel_Price

    LeftBtnBg2:setHide(true)

    --初始化需要的数据
	InitData()
    --判断打开背包的类型
    InitMode()
    --初始化view
	InitWindow()

    AnimateOnShowInitialization()
	AnimationOnShow()
	

    --初始化背景
	local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

    InitGemData()
    RefreshPieceBtnNewPoint()
end

function InitializationForAppStoreReview()
    if GetIsForAppStoreReview() == true then
        MainWindow_TopLeftPanel_PieceBagBtn:setHide(true)
    end
end

function onHide()
    GemBagFlag = false
    -- PieceBagFlag = false
    if (GetGemChannels() ~= true) then
        GemBagBtn:setHide(false)
    end
    PieceBagBtn:setHide(false)
    SyntheticBtnHide(true)
    EquipBtnHide(true)
    UseItemBtnHide(true)
    BackWindowName = nil
    LastWindowName = nil
    ScrollPosition = nil
    TargetItems = nil

    thisGroup:ReleaseAllDynamicImage()

    --初始化数据
    InitData()
    NewItemsArr = nil
    NewItemsArr = {}
    NewGemsPiecesArr = nil
    NewGemsPiecesArr = {}
    SendBagNewPoint()

    if (SellItemFlag == true) then
        sendEvent( EVENT_INIT_EQUIP_RED_POINT, nil, "EquipmentWindow")
        SellItemFlag = false
    end
end

function onLoad()
	GeneralInitialization()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    
    LeftPartView = MainWindow_TopLeftPanel 
    RightPartView = MainWindow_TopRightPanel 
    BottomEquipView = MainWindow_BottomEquipPanel
    BottomItemView = MainWindow_BottomItemPanel
    BagItemCount = MainWindow_TopLeftPanel_BagItemCount
    RedBagItemCount = MainWindow_TopLeftPanel_RedBagItemCount
    BagItemCountTitle = MainWindow_TopLeftPanel_BagItemCountTitle
    BagList = MainWindow_TopRightPanel_BagList

    SetGemButton = MainWindow_BottomItemPanel_SetGemButton
    MaskBg = MainWindow_MaskBg
    GemUsage = MainWindow_BottomEquipPanel_GemUsage
    SyntheticBtn =  MainWindow_BottomItemPanel_SyntheticBtn
    EquipBtn = MainWindow_BottomEquipPanel_EquipBtn
    GemBagBtn =  MainWindow_TopLeftPanel_GemBagBtn
    PieceBagBtn =  MainWindow_TopLeftPanel_PieceBagBtn
    LookBtn = MainWindow_BottomItemPanel_LookBtn
    UseItemBtn = MainWindow_BottomItemPanel_UseItemBtn


    ItemNameLabel = MainWindow_BottomEquipPanel_ItemName
    QiangHuaLevelLabel = MainWindow_BottomEquipPanel_QiangHuaLevel
    ItemImage = MainWindow_BottomEquipPanel_ItemImage
    AvailableLevelLabel = MainWindow_BottomEquipPanel_AvailableLevel
    CountLabel = MainWindow_BottomEquipPanel_Count
    PriceLabel = MainWindow_BottomEquipPanel_Price
    QiangHuaLevel = MainWindow_BottomEquipPanel_QiangHuaLevel
    ColorArrowView = MainWindow_BottomEquipPanel_ColorArrowView
    ItemUsage = MainWindow_BottomEquipPanel_ItemUsage
    ItemInfoLabel = MainWindow_BottomEquipPanel_ItemInfo
    MagicAttrib = MainWindow_BottomEquipPanel_MagicAttrib

    ItemSmallSellButton = MainWindow_BottomItemPanel_SmallSellButton
    EquipSmallSellButton = MainWindow_BottomEquipPanel_SmallSellButton
    LeftBtnBg2 = MainWindow_BottomItemPanel_LeftBtnBg2

    UseNum = MainWindow_CheckUseNumView_UseNum
    CheckUseNumView = MainWindow_CheckUseNumView
    SlideItem = MainWindow_CheckUseNumView_SlideItem
    SlideStripC = MainWindow_CheckUseNumView_SlideStripC
    SlideStripL = MainWindow_CheckUseNumView_SlideStripL
    SlideBgR = MainWindow_CheckUseNumView_SlideBgR

    --创建开宝箱按钮上的小园点
    PieceNewPointView = MainWindow_TopLeftPanel_PieceBagBtn_PieceNewPointView
    PieceNewPointView:setTouchEnable(0)
    PieceNewPointViewId = CreateRedPointView(PieceNewPointView)

    MainWindow_TopLeftPanel_PieceBagBtn_Label:setEnable(false)
    MainWindow_TopLeftPanel_GemBagBtn_Label:setEnable(false)

    NoItemsView = MainWindow_TopRightPanel_NoItemsView


    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()


    OkLabel = MainWindow_CheckUseNumView_OkLabel
    CancleLabel = MainWindow_CheckUseNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckUseNumView_MaxButtonLabel

    OkLabel:setEnable(false)
    CancleLabel:setEnable(false)
    MaxButtonLabel:setEnable(false)

    SetGemButton:setHide(true)
    LookBtn:setHide(true)
    CheckUseNumView:setHide(true)

    OldItemUsageX = ItemUsage:getX()


    --初始化宝石合成界面UseGemNumView 
    GereralInitGemCompose()


    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("item_box")
    AllItemBoxKeys = json4lua_decode(jsonStr)

    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_CHANGE_POTION, EVENT_CHANGE_POTION)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_ITEMS, EVENT_BACKENDCOMM_GOT_NEW_ITEMS)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_EQUIP, EVENT_BACKENDCOMM_GOT_NEW_EQUIP)
    thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_GEMS_PIECIES, EVENT_BACKENDCOMM_GOT_NEW_GEMS_PIECIES)
    thisGroup:addListenerMsgRange(EVENT_INIT_COMP_PIECE_NEW_POINT, EVENT_INIT_COMP_PIECE_NEW_POINT)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_OPEN_TRUMP_PIECE_WINDOW, EVENT_OPEN_TRUMP_PIECE_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_OPEN_TRUMP_WINDOW, EVENT_OPEN_TRUMP_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_USE_TRUMP_TIP, EVENT_SHOW_USE_TRUMP_TIP)
    thisGroup:addListenerMsgRange(EVENT_JUMP_TO_TARGET_ITEMS, EVENT_JUMP_TO_TARGET_ITEMS)
    thisGroup:addListenerMsgRange(EVENT_JUMP_TO_CARD_PIECE, EVENT_JUMP_TO_CARD_PIECE)
    thisGroup:addListenerMsgRange(EVENT_OPEN_ANIMAL_PIECE_WINDOW,EVENT_OPEN_ANIMAL_PIECE_WINDOW)

    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_DELETE_ITEMS, EVENT_BACKENDCOMM_DELETE_ITEMS)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_DELETE_EQUIP, EVENT_BACKENDCOMM_DELETE_EQUIP)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES, EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES)

    CheckVersion()

    InitXmlAllText()

    MaskBg:setEnable(true)
    OldBottomItemInfoX = GemUsage:getX()

    --初始化数据
    InitData()
    
    TimerInitialization()
end

--************* GemCompose 新增***************--
--可合成宝物数量大于1小于2个直接合成 否则 展示选择合成面
function GereralInitGemCompose()
    UseGemNumView = MainWindow_UseGemNumView
    UseGemViewTitle = MainWindow_UseGemNumView_UseGemViewTitle

    ScrollImageTable = {MainWindow_UseGemNumView_ScrollImage_Image1, MainWindow_UseGemNumView_ScrollImage_Image2,MainWindow_UseGemNumView_ScrollImage_Image3}
    
    GemIconCur = MainWindow_UseGemNumView_GemIconCur
    GemIconNext = MainWindow_UseGemNumView_GemIconNext
    GemNameCur = MainWindow_UseGemNumView_GemNameCur
    GemNameNext = MainWindow_UseGemNumView_GemNameNext

    GemSliderBg = MainWindow_UseGemNumView_SliderBg
    GemSliderTitle = MainWindow_UseGemNumView_GemSliderTitle
    GemSlideItem = MainWindow_UseGemNumView_SlideItem
    GemSlideStripC = MainWindow_UseGemNumView_SlideStripC
    GemSlideStripL = MainWindow_UseGemNumView_SlideStripL
    GemSlideBgR = MainWindow_UseGemNumView_SlideBgR
    GemUseNum = MainWindow_UseGemNumView_UseNum
    GemUseNumTitle = MainWindow_UseGemNumView_UseNumTitle

    GemOkLabel = MainWindow_UseGemNumView_OkLabel
    GemCancleLabel = MainWindow_UseGemNumView_CancleLabel
    GemMaxButtonLabel = MainWindow_UseGemNumView_MaxButtonLabel

    GemSlideStripMinX = GemSlideStripL:getX() + GemSlideStripL:getWidth()
    GemSlideStripMaxX = GemSlideBgR:getX() + GemSlideBgR:getWidth() - GemSlideItem:getWidth()
    GemSlideStripTotalLen = GemSlideStripMaxX - GemSlideStripMinX

    GemSlideStripCX = GemSlideStripC:getX()
    GemSlideStripCW = GemSlideStripC:getWidth()
    GemSlideStripCH = GemSlideStripC:getHeight()
    GemSlideItemW = GemSlideItem:getWidth()
    GemSlideItemX = GemSlideItem:getX()

    GemOkLabel:setEnable(false)
    GemCancleLabel:setEnable(false)
    GemMaxButtonLabel:setEnable(false)

    UseGemNumView:setHide(true)
    InitButtonTimer()
end 

function InitButtonTimer()
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            ScrollImageTable[i]:setHide(false)
        else
            
            ScrollImageTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

------------------ end --------------

function CheckVersion(  )
    if (GetGemChannels() == true) then
        PieceBagBtn:setX(GemBagBtn:getX())

        --xxoo
        GemBagBtn:setHide(true)
    end
end


function InitXmlAllText(  )
    MainWindow_BottomEquipPanel_AvailableLevelTitle:setText(GetMultiLang("ml_BagWindow&&useLevel"))
    MainWindow_BottomEquipPanel_CountTitle:setText(GetMultiLang("ml_BagWindow&&type"))
    MainWindow_BottomEquipPanel_PriceTitle:setText(GetMultiLang("ml_BagWindow&&sellPrice"))
    MainWindow_BottomItemPanel_AvailableLevelTitle:setText(GetMultiLang("ml_BagWindow&&useLevel"))
    MainWindow_BottomItemPanel_CountTitle:setText(GetMultiLang("ml_BagWindow&&holdNum"))
    MainWindow_BottomItemPanel_PriceTitle:setText(GetMultiLang("ml_BagWindow&&sellPrice"))
    MainWindow_TopLeftPanel_BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&bagCapacity") .. "  ")
    MainWindow_TopLeftPanel_GemBagBtn_Label:setText(GetMultiLang("ml_BagWindow&&gemBag"))
    MainWindow_TopLeftPanel_PieceBagBtn_Label:setText(GetMultiLang("ml_EquipmentWindow&&openBox"))
    MainWindow_CheckUseNumView_Info1:setText(GetMultiLang("ml_BagWindow&&checkUseTip"))
    MainWindow_CheckUseNumView_UseNumTitle:setText(GetMultiLang("ml_BagWindow&&useNum"))
    MainWindow_CheckUseNumView_OkLabel:setText(GetMultiLang("ml_BagWindow&&Ok"))
    MainWindow_CheckUseNumView_CancleLabel:setText(GetMultiLang("ml_BagWindow&&cancle"))
    MainWindow_CheckUseNumView_MaxButtonLabel:setText(GetMultiLang("ml_BagWindow&&max"))
    MainWindow_TopRightPanel_NoItemsView_noticeLabel:setText(GetMultiLang("ml_BagWindow&&noThisTypeItem"))

    MainWindow_UseGemNumView_UseGemViewTitle:setText(GetMultiLang("ml_BagWindow&&quickCompose"))
    MainWindow_UseGemNumView_GemSlideTitle:setText(GetMultiLang("ml_BagWindow&&sliderNum"))
    MainWindow_UseGemNumView_UseNumTitle:setText(GetMultiLang("ml_BagWindow&&composeNum"))
    MainWindow_UseGemNumView_MaxButtonLabel:setText(GetMultiLang("ml_BagWindow&&max"))
    MainWindow_UseGemNumView_OkLabel:setText(GetMultiLang("ml_BagWindow&&Ok"))
    MainWindow_UseGemNumView_CancleLabel:setText(GetMultiLang("ml_BagWindow&&cancle"))
end




function InitMode()

    --宝物碎片模式
    if (OpenTrumpPieceWindowFlag or OpenTrumpWindowFlag) then

        GemBagFlag = false
        --xxoo
        GemBagBtn:setHide(true)
        PieceBagBtn:setHide(true)
        LeftBtnBg2:setHide(false)

        --初始化user_gem数据
        InitGemData()

    end
end

--初始化window firskKey若有值 为默认选中物品
function InitWindow(firstKey)
    FirstBagKey = nil
    if (firstKey ~= nil) then
        FirstBagKey = firstKey
    end
    --往背包中添加物品
	AddItemsToList()
    --初始化选中特效框
    InitSelectView() 
    --点击默认选中物品 （firstKey为空 则默认第一个）
    OnItemClicked()

    CheckUseNumView:setHide(true)
    CheckTopBtnHide()
    InitializationForAppStoreReview()
end

function CheckTopBtnHide()

    if (OpenTrumpPieceWindowFlag or OpenTrumpWindowFlag or PieceBagFlag or AnimalPieceBagFlag) then
        --xxoo
        GemBagBtn:setHide(true)
        PieceBagBtn:setHide(true)
        LeftBtnBg2:setHide(false)
    end
end


--初始化数据
function InitData()
    --初始化palyer数据
    InitPlayerData()
    --初始化user_item 等 数据
    InitItemData()
    --初始化user_gem数据
    InitGemData()
    --初始化user_card数据
    InitAllCardNum()

end


function InitItemBaseData()
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base")
    ItemBaseData = json4lua_decode( jsonStr )
end


--初始化 PlayerInfoData
function InitPlayerData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode( jsonStr )
    if (PlayerInfoData == nil) then
        PlayerInfoData = {}
    end

    if (PlayerInfoData.bagLevel == nil) then
        PlayerInfoData.bagLevel = 0
    end
end


function InitGlobalSetting()
    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting")
    GloBalSettingData = json4lua_decode( jsonStr )
end

--初始化UserItemData AllItemsIdData  
function InitItemData()

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if (jsonStr ~= nil) then
        UserItemData = json4lua_decode( jsonStr )
    end
    if (UserItemData == nil) then
        UserItemData = {}
    end
    XCLOG("OK SHOW UserItemData " .. json4lua_encode(UserItemData))

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if (jsonStr ~= nil) then
        UserEquipmentData = json4lua_decode( jsonStr )
    end
    if (UserEquipmentData == nil) then
        UserEquipmentData = {}
    end
    XCLOG("UserItemData : " .. tostring(json4lua_encode(UserItemData)))


    AllPotionsIdData = {}
    AllItemsIdData = {}
    local tempBaseItem = nil

    for key, value in pairs(UserItemData) do
        tempBaseItem = GetItemBaseById(tostring(value.itemId))
        AllItemsIdData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_ITEM, ["sortId"] = tempBaseItem.sortId}

        if (tempBaseItem.type == 2) then
            AllPotionsIdData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_ITEM, ["sortId"] = tempBaseItem.sortId, ["itemId"] = tempBaseItem.id}
        end
    end

    for key, value in pairs(UserEquipmentData) do
        if (value.ownerId == 0) then
            tempBaseItem = GetItemBaseById(tostring(value.itemId))
            AllItemsIdData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_EQUIPMENT, ["sortId"] = tempBaseItem.sortId}
        end
    end
end


--初始化UserGemData  AllPieceIdData  AllTrumpPieceData（宝物 武侠碎片 宝物碎片）
function InitGemData()
    AllGemsIdData = {}
    AllPieceIdData = {}
    AllTrumpPieceData = {}
    AllAnimalPieceData = {}
    --宝箱钥匙
    OpenBoxCount = 0
    local box1 = 0
    local box2 = 0
    local box3 = 0
    local key1 = 0
    local key2 = 0
    local key3 = 0

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if (jsonStr ~= nil) then
        UserGemData = json4lua_decode( jsonStr )
    end
    if (UserGemData == nil) then
        UserGemData = {}
    end


    local tempBaseItem = nil
    for key, value in pairs(UserGemData) do
        tempBaseItem = GetItemBaseById(tostring(value.itemId))
        XCLOG("InitGemData   tempBaseItem  json : " .. json4lua_encode(tempBaseItem))

        if (tempBaseItem.type == kItemTypeGem) then
            AllGemsIdData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_GEM, ["sortId"] = tempBaseItem.sortId}

        elseif (tempBaseItem.type == kItemTypeCardPiece) then
            AllPieceIdData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_PIECE, ["sortId"] = tempBaseItem.sortId}

        elseif (tempBaseItem.type == kItemTypeEquip2Piece) then
            AllTrumpPieceData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_EQUIP2_PIECE, ["sortId"] = tempBaseItem.sortId}
        
        elseif tempBaseItem.type == kItemTypeBox then
            if tempBaseItem.id == 4201 then
                box1 = value.count
            elseif tempBaseItem.id == 4202 then
                box2 = value.count
            elseif tempBaseItem.id == 4203 then
                box3 = value.count
            end
        elseif tempBaseItem.type == kItemTypeKey then
            if tempBaseItem.id == 4211 then
                key1 = value.count
            elseif tempBaseItem.id == 4212 then
                key2 = value.count
            elseif tempBaseItem.id == 4213 then
                key3 = value.count
            end
        elseif tempBaseItem.type == kItemTypeLingshouPiece then
            AllAnimalPieceData[key] = {["archiveId"] = key, ["itemType"] = ITEM_TYPE_LINGSHOU_PIECE, ["sortId"] = tempBaseItem.sortId}
        end
    end
    OpenBoxCount = math.min(box1,key1) + math.min(box2,key2) + math.min(box3,key3)
    XCLOG("OpenBoxCount:"..OpenBoxCount)
end

--初始化 AllCardNum 所有卡片数量
function InitAllCardNum()

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local tmpTable = json4lua_decode(json)
    AllCardNum = #tmpTable
    XCLOG("AllCardNum  : " .. AllCardNum)

end

function InitSelectView()
    ItemWidth    = 85
    ItemHeight   = 85

    ItemSelectView = AddView( BagList, "ItemSelectView",  68,  10,  ItemWidth,  ItemHeight, false, false )
    Addeffect(ItemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2+1, ItemHeight/2+2, 1)
end

function SetListViewTitlePanel()
    --判断背包容量相关
    local baseBagNum = GetGlobalSettingByKey("bagCapacity").value
    local addNum = GetGlobalSettingByKey("bagAddNumPreLevel").value
    XCLOG("PlayerInfoData.bagLevel ___ " .. PlayerInfoData.bagLevel)
    MaxBagNum = baseBagNum + PlayerInfoData.bagLevel * addNum

    BagItemCount:setHide(true)
    RedBagItemCount:setHide(true)
    --宝石模式时 显示的标题
    if (GemBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&gemBag"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    --武侠碎片模式时 显示的标题
    elseif (PieceBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&cardPiece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    --宝物碎片模式时 显示的标题
    elseif (OpenTrumpPieceWindowFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&equip2Piece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    elseif (AnimalPieceBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_LingShouWindow&&lingShouPiece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    else
        --正常显示背包容量
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&bagCapacity"))

        if (count >= MaxBagNum) then
            RedBagItemCount:setHide(false)
            RedBagItemCount:setText(tostring(count) .. "/" .. MaxBagNum)
        else
            BagItemCount:setHide(false)
            BagItemCount:setText(tostring(count) .. "/" .. MaxBagNum)
        end
    end
end 

CurListDataArr = {}
ScrollPosition = nil
HasCids = {}
function AddItemsToList()
	ItemWidth    = 85
	ItemHeight   = 85
	GapX         = 20
	GapY         = 20
	
	NextItemX    = 0	
	ListRowY     = 10
	Index        = 0	
	ItemOffsetX  = 68
	ItemOffsetY  = 0

	BagList:deleteAllSubView()
    BagItemUI = {}

    local data = nil
    if (GemBagFlag) then
        data = AllGemsIdData
    elseif (PieceBagFlag) then
        data = AllPieceIdData
        HasCids = GetHasCidsData()
    elseif (OpenTrumpPieceWindowFlag) then
        data = AllTrumpPieceData
    elseif (OpenTrumpWindowFlag) then
        data = AllGemsIdData
    elseif (AnimalPieceBagFlag) then
        data = AllAnimalPieceData
    else
        data = AllItemsIdData
    end

    local arr = ChangeArrData(data)
    XCLOG("AddItemsToList   arr : " .. tostring(json4lua_encode(arr)))

    CurListDataArr = nil
    CurListDataArr = arr

    local count = 0
    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].archiveId, i..j, arr[k], k)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
        ItemOffsetX = 68
        ListRowY = ListRowY + ItemHeight + GapY

        j = 1
        i = i + 1
        end

        count = count + 1

    end

    --判断是否显示  无物品提示
    if (len > 0) then
        NoItemsView:setHide(true)
    else
        NoItemsView:setHide(false)
    end


    if (FirstBagIndexSendFlag ~= true) then
        BagList:scrollToTop()
    end
    FirstBagIndexSendFlag = false
    FirstBagIndex = nil
    XCLOG("FirstBagKey.."..tostring(FirstBagKey))

    --判断背包容量相关
    local baseBagNum = GetGlobalSettingByKey("bagCapacity").value
    local addNum = GetGlobalSettingByKey("bagAddNumPreLevel").value
    XCLOG("PlayerInfoData.bagLevel ___ " .. PlayerInfoData.bagLevel)
    MaxBagNum = baseBagNum + PlayerInfoData.bagLevel * addNum

    BagItemCount:setHide(true)
    RedBagItemCount:setHide(true)


    --宝石模式时 显示的标题
    if (GemBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&gemBag"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    --武侠碎片模式时 显示的标题
    elseif (PieceBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&cardPiece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    --宝物碎片模式时 显示的标题
    elseif (OpenTrumpPieceWindowFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&equip2Piece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    elseif (AnimalPieceBagFlag) then
        BagItemCountTitle:setText(GetMultiLang("ml_LingShouWindow&&lingShouPiece"))
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        return
    else
        --正常显示背包容量
        BagItemCountTitle:setText(GetMultiLang("ml_BagWindow&&bagCapacity"))

        if (count >= MaxBagNum) then
            RedBagItemCount:setHide(false)
            RedBagItemCount:setText(tostring(count) .. "/" .. MaxBagNum)
        else
            BagItemCount:setHide(false)
            BagItemCount:setText(tostring(count) .. "/" .. MaxBagNum)
        end
    end

    local maxBagLevel = GetGlobalSettingByKey("bagMaxExtendLevel").value
    if (PlayerInfoData.bagLevel < maxBagLevel) then
        --可以继续扩充背包  添加扩充背包按钮
        AddBagAddBtn(ListRowY,ItemOffsetX,ItemWidth,ItemHeight)
    end
    BagList:setSize(BagList:getWidth(), BagList:getHeight())
    if (ScrollPosition ~= nil) then
        XCLOG("scrollToPosition __ " .. ScrollPosition)
        BagList:setSize(BagList:getWidth(), BagList:getHeight())
        BagList:scrollToPosition(ScrollPosition)
        ScrollPosition = nil
    end
    
end

--转换成arr并排序
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            index = index + 1
        end

        table.sort(arr, SortItemFunc)
    end

    return arr
end

-- 排序
function SortItemFunc(a, b)

    return a.sortId < b.sortId
end

--添加扩充背包按钮
function AddBagAddBtn( ListRowY, ItemOffsetX, ItemWidth, ItemHeight)
    local baseview = AddView( BagList, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/generalBackground/bag_add_bg.png", true)
    AddButtonView( baseview, "AddButtonView", 1, 2, ItemWidth, ItemHeight, "OnAddButtonClick", "", 10, "ffffffff", false, "", nil, nil, 0)

end

--点击扩充背包按钮
function OnAddButtonClick()

    local cost = GetGlobalSettingByKey("bagExtendCost").value
    local addNum = GetGlobalSettingByKey("bagAddNumPreLevel").value
    local totalCost = cost * (PlayerInfoData.bagLevel+1)

    CurCost = totalCost
    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_BagWindow&&expandBagTip", 2, totalCost, addNum), GetMultiLang("ml_BagWindow&&expandBag"), GetMultiLang("ml_BagWindow&&cancle"), AddBagStart)

end

--开始扩充背包
function AddBagStart(totalCost)

    if (PlayerInfoData.coin < CurCost) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, GotoRechargeWindow, nil)
        do return end
    end

    local curLv = PlayerInfoData.bagLevel


    local DataTable = {}
    DataTable[1] = "Item.extendBag"
    DataTable[2] = {curLv+1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddBagEnd", 1)
end

--去商店充值
function GotoRechargeWindow()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "RechargeWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--扩充背包 接口回调
function AddBagEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then
        Addeffect(MainWindow_AddBagEffectView, EFFECT_TYPE_ADD_BAG, 1, "addBag")

        PlayerInfoData.bagLevel = PlayerInfoData.bagLevel + 1

        local writeJson = json4lua_encode( PlayerInfoData.bagLevel )
        DataCenterUpdateUserArchiveObject("UserArchive&&player_info&&bagLevel", writeJson)

        InitPlayerData()
        InitWindow()

    else

        ShowErrorCodeMessage(ec)
    end

end



FirstBagIndexSendFlag = false
--向背包list添加一个物品
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, index)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"



    local baseview = AddView( BagList, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )

    if (PieceBagFlag ~= true and OpenTrumpPieceWindowFlag ~= true and AnimalPieceBagFlag ~= true ) then
        --添加物品背景框
        local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)
    end

    if (key == nil) then
        return
    end


    local itemType = data.itemType
    local itemArchiveData = nil
    local itemCount = nil
    local itemUrl = "png/item/gem/Fangyushi_03.png"

    --根据物品类型不同  取得不同的数据
    if (itemType == ITEM_TYPE_ITEM) then
        itemArchiveData = UserItemData[key]
        itemCount = itemArchiveData.count

    elseif (itemType == ITEM_TYPE_GEM or itemType == ITEM_TYPE_PIECE or itemType == ITEM_TYPE_EQUIP2_PIECE or itemType == ITEM_TYPE_LINGSHOU_PIECE) then
        itemArchiveData = UserGemData[key]
        itemCount = itemArchiveData.count

    elseif (itemType == ITEM_TYPE_EQUIPMENT) then
        itemArchiveData = UserEquipmentData[key]
        itemCount = 1
    end


    XCLOG("key : " .. key)
    XCLOG("itemType : " .. tostring(itemType))
    local tempItemBaseData = GetItemBaseById(tostring(itemArchiveData.itemId))
    XCLOG("tempItemBaseData..[" .. tostring(tempItemBaseData) .. "]")
    local itemName = tempItemBaseData.name
    itemUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
    --添加物品图片
    local item = nil
    if (PieceBagFlag ~= true and OpenTrumpPieceWindowFlag ~= true and AnimalPieceBagFlag ~= true) then
        item = AddImageView(baseview, "item", 6, 7,  74,  74, false, false, false, itemUrl, true)
    else
        item = AddImageView(baseview, "item", 0, 0,  ItemWidth, ItemHeight, false, false, false, itemUrl, true)
    end

    --堆叠上限大于1的话 显示持有数量
    if (tempItemBaseData.stackLimit > 1) then
        --如果是武侠碎片 或 宝物碎片 类型的 
        if (itemType == ITEM_TYPE_PIECE or itemType == ITEM_TYPE_EQUIP2_PIECE or itemType == ITEM_TYPE_LINGSHOU_PIECE ) then

            local itemPieceBaseData = nil
            XCLOG("tempItemBaseData.id .."..tostring(tempItemBaseData.id))
            --如果是武侠碎片 类型 
            if (itemType == ITEM_TYPE_PIECE) then
                itemPieceBaseData = GetDataCenterInfoTool("card_piece", tempItemBaseData.id)
                XCLOG("itemPieceBaseData.."..json4lua_encode(itemPieceBaseData))
                XCLOG("itemCount.."..tostring(itemCount))
            elseif (itemType == ITEM_TYPE_EQUIP2_PIECE) then
                -- 宝物碎片 类型 
                itemPieceBaseData = GetDataCenterInfoTool("equipment2_piece", tempItemBaseData.id)
                XCLOG("equipment2_piece   itemPieceBaseData:  " .. tostring(json4lua_encode(itemPieceBaseData)))
            else
                itemPieceBaseData = GetDataCenterInfoTool("lingshou_piece", tempItemBaseData.id)
                XCLOG("lingshou_piece   itemPieceBaseData:  " .. tostring(json4lua_encode(itemPieceBaseData)))
            end

            --数量不足以合成
            if (itemCount < tonumber(itemPieceBaseData.requireNum)) then
                local needNumLabel = nil
                if itemPieceBaseData.requireNum == 999999999 then
                    needNumLabel = AddLabelView( baseview, "needNumLabel", 45, ItemHeight-22, 40, 22, AlignRight, fontType18, fontSize18, LevelFontColor, false, "/".."∞")
                else
                    needNumLabel = AddLabelView( baseview, "needNumLabel", 45, ItemHeight-22, 40, 22, AlignRight, fontType18, fontSize18, LevelFontColor, false, "/"..itemPieceBaseData.requireNum)
                end
                local curNumLabel = AddLabelView( baseview, "curNumLabel", 45, ItemHeight-22, 40, 22, AlignRight, fontType18, fontSize18, FONT_COLOR_RED, false, itemCount)


                local labelX = needNumLabel:getX()
                local labelW = needNumLabel:getWidth()
                local TextW = 0
                if itemPieceBaseData.requireNum == 999999999 then
                    TextW = needNumLabel:checkLabelStrWidth("/".."∞")
                else
                    TextW = needNumLabel:checkLabelStrWidth("/"..itemPieceBaseData.requireNum)
                end

                local targetX = labelX - TextW - 2
                curNumLabel:setX(targetX)

            else
                --数量足以合成
                AddLabelView( baseview, "numberLabel", 45, ItemHeight-22, 40, 22, AlignRight, fontType18, fontSize18, LevelFontColor, false, itemCount.."/"..itemPieceBaseData.requireNum)

                --如果是卡片类型
                if (tempItemBaseData.type == kItemTypeCardPiece) then
                    local cid = GetCidByCardPieceId(tempItemBaseData.id)
                    if not(CanBreakPiece(key) == true and HasCids[cid] ~= nil) then
                        -- 可合成  加个小红点
                        AddImageView(baseview, "redPoint",ItemWidth-24, -1, 26, 28, false, false, false, "png/ui/icons/red_point.png", true)
                    end
                end
            end

        else
            --显示持有数量
            if itemCount == 999999999 then
                local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x".."∞")
            else
                local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..itemCount)
            end
        end
    end



    if (tempItemBaseData.type == kItemTypeGem or tempItemBaseData.type == kItemTypeCardPiece or tempItemBaseData.type == kItemTypeLingshouPiece ) then

        --给user_gem下的新物品 加 ‘新’
        local len = #NewGemsPiecesArr
        for i=1, len do
            XCLOG("tempItemBaseData.type >> " .. tempItemBaseData.type)
            XCLOG("itemArchiveData  json >> " .. json4lua_encode(itemArchiveData))

            XCLOG("NewGemsPiecesArr[i] _____  " .. NewGemsPiecesArr[i])
            if(NewGemsPiecesArr[i] == tostring(key)) then
                --加 ‘新’ 图标
                AddImageView(baseview, "icon", 2, 2,  30,  30, false, false, false, "png/ui/icons/red_new.png", true)
                break
            end
        end

    else
        --给user_item 和 user_equipment下的新物品 加 ‘新’
        local len = #NewItemsArr
        for i=1, len do
            XCLOG("itemArchiveData  json >> " .. json4lua_encode(itemArchiveData))
            XCLOG("itemArchiveData.id _____  " .. itemArchiveData.id)
            XCLOG("NewItemsArr[i] _____  " .. NewItemsArr[i])
            if(NewItemsArr[i] == tostring(itemArchiveData.id)) then
                --加 ‘新’ 图标
                AddImageView(baseview, "icon", 2, 2,  30,  30, false, false, false, "png/ui/icons/red_new.png", true)
                break
            end
        end

    end

    --跳转目标物品
    if (TargetItems ~= nil) then
        local len = #TargetItems
        if (TargetItems[tostring(tempItemBaseData.id)] ~= nil) then
            FirstBagKey = key
        end

        ScrollPosition = ListRowY - 1
    end

    --使用或者卖出后  选择框需停留在原位置相关代码
    if (FirstBagIndex ~= nil and FirstBagIndex-1 == index) then
        FirstBagKey = key
        FirstBagIndexSendFlag = true
    end

    if (FirstBagIndex == index) then
        FirstBagKey = key
        FirstBagIndexSendFlag = true
    end

    if (FirstBagKey == nil) then
        FirstBagKey = key
    end

    BagItemUI[key] = baseview
    XCLOG("FirstBagKey..00 "..tostring(FirstBagKey))


    --判断装备是否有附灵  有则加特效
    if (itemType == ITEM_TYPE_EQUIPMENT) then

        if (itemArchiveData.magic ~= nil and itemArchiveData.magic ~= 0) then
            local magicBaseData = GetItemBaseById(itemArchiveData.magic)
            XCLOG("magicBaseData.color : " .. tostring(magicBaseData.color))
            Addeffect(baseview, EFFECT_TYPE_MAGICS[tonumber(magicBaseData.color)], -1, "effect", "", true, 78, 81, 0.55)
        end
    end

    --物品点击事件
    local ClickButton = AddButtonView( baseview, key, 0, 0,  ItemWidth,  ItemHeight, "OnItemClicked", "", 10, ffffff, false)
    ClickButton:setDefaultClick(false)
end

--刷新list
function RefreshList(freshType, itemId, index)
    if freshType == REFRESH_TYPE_UPDATE  then 
        -- RefreshItem( container, offsetX, offsetY, data)
    elseif freshType == REFRESH_TYPE_ADD then 
        -- 刷新数据 添加
    elseif freshType == REFRESH_TYPE_REMOVE then
        --hide 添加隐藏列表 设置位置 
    end 
end

--点击返回按钮
function OnGoBackButtonPressed(s)
    --如果是宝物碎片模式
    if (OpenTrumpPieceWindowFlag == true) then
        OpenTrumpPieceWindowFlag = false
        PieceBagFlag = false

    --如果是跳转到碎片包模式
    elseif (JumpPieceBagFlag) then
        JumpPieceBagFlag = false
        PieceBagFlag = false
    elseif (AnimalPieceBagFlag) then
        AnimalPieceBagFlag = false
    --如果是宝石模式 或 碎片模式
    elseif (GemBagFlag == true or PieceBagFlag == true) then
        GemBagFlag = false
        PieceBagFlag = false
        if (GetGemChannels() ~= true) then
            GemBagBtn:setHide(false)
            PieceBagBtn:setHide(false)
        else
            PieceBagBtn:setHide(false)
        end

        LeftBtnBg2:setHide(true)

        InitItemData()
        InitWindow()
        return
    end

	if( LastWindowName == nil ) then
		LastWindowName = "HomeWindow"
	end

    if (LastWindowName == "SelectPartnerWindow") then
        sendEvent( EVENT_REFRESH_POTION, nil, "SelectPartnerWindow")
    end

    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    JumpFlag = false
end


--点击出售按钮
function OnSmallSellEquipButton(s)

    XCLOG(" in OnSmallSellEquipButton ")

    local tempUserItem = UserEquipmentData[tostring(SelectedItemIndex)]
    local baseItem = GetItemBaseById(tostring(tempUserItem.itemId))

    XCLOG(" in OnSmallSellEquipButton   1 ")
    XCLOG(" baseItem.name : " .. tostring(baseItem.name))
    XCLOG("baseItem.sellPrice : " .. tostring(baseItem.sellPrice))

    local sellPrice = GetEquipmentSellPrice(tostring(SelectedItemIndex))

    --二级确认面板
    ShowMessage(MainWindow, "check", nil, GetMultiLang2("ml_BagWindow&&sellTip", 2, baseItem.name, sellPrice), GetMultiLang("ml_BagWindow&&sell"), nil, SellStar)
    XCLOG(" in OnSmallSellEquipButton   2 ")
end

--开始出售
function SellStar(itemFlag)

    MainWindow:setEnable(false)

    local interfaceName = nil
    if (itemFlag == true) then
        interfaceName = "Item.sellItem"
    else
        interfaceName = "Item.sellEquipment"
    end

    local DataTable = {}
    DataTable[1] = interfaceName
    DataTable[2] = {SelectedItem.archiveId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSmallSellEquipButtonEnd", 1)
end


SellItemFlag = false
--出售回调
function OnSmallSellEquipButtonEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then

        for key, value in pairs(AllItemsIdData) do
            XCLOG("key ,,,,  ___ " .. key)
            XCLOG("type key ,,,,  ___ " .. type(key))
        end

        XCLOG("SelectedItem.archiveId ,,,,  ___ " .. SelectedItem.archiveId)
        XCLOG("type SelectedItem.archiveId ,,,,  ___ " .. type(SelectedItem.archiveId))


        AllItemsIdData[SelectedItem.archiveId] = nil

        userEquipment = GetDataCenterInfoTool("UserArchive&&user_equipment" )
        if (user_equipment ~= nil) then
            userEquipment[SelectedItem.archiveId] = nil
            DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment", json4lua_encode(userEquipment))
        end


        RefreshWindowByItem(SelectedItem)


        SellItemFlag = true
    else

        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end


--点击出售物品按钮
function OnSmallSellItemButton()

    local tempUserItem = UserItemData[tostring(SelectedItemIndex)]
    local baseItem = GetItemBaseById(tostring(tempUserItem.itemId))

    local sellPrice = baseItem.sellPrice*tempUserItem.count
    --出售物品 二级确认面板
    ShowMessage(MainWindow, "check", true, GetMultiLang2("ml_BagWindow&&sellTip", 2, baseItem.name, sellPrice), GetMultiLang("ml_BagWindow&&sell"), nil, SellStar)

end


--点击物品
function OnItemClicked(btn)
    XCLOG(" in OnItemClicked")
    XCLOG(" in OnItemClicked.."..tostring(FirstBagKey))
    -- XCLOG("BagItemUI"..tostring(json4lua_encode(BagItemUI)))
    local index = nil
    local parentView = nil
    if (btn == nil) then
        index = FirstBagKey
        parentView = BagItemUI[index]
    else
        index = tonumber(btn:getTag())
        parentView = btn:getSuper()
    end
    XCLOG(" in OnItemClicked 1")

    --选中框位置 相关刷新
    if (parentView == nil) then
        ItemSelectView:setHide(true)
        MaskBgShow()
        XCLOG(" in OnItemClicked 2")
        return
    end

    XCLOG(" in OnItemClicked 3")
    ItemSelectView:setHide(false)
    MaskBgHide()

    ItemSelectView:setX(parentView:getX())
    ItemSelectView:setY(parentView:getY())

    XCLOG(" in OnItemClicked 4")
    SelectedItemIndex = index

    --根据类型 取得不同数据
    local data = nil
    if (GemBagFlag) then
        data = AllGemsIdData
    elseif (PieceBagFlag) then
        data = AllPieceIdData
    elseif (OpenTrumpPieceWindowFlag) then
        data = AllTrumpPieceData
    elseif (AnimalPieceBagFlag) then
         data = AllAnimalPieceData
    else
        data = AllItemsIdData
    end

    --刷新底部tip
    RefreshBottomPanle(data[tostring(index)])
    XCLOG(" in OnItemClicked 5")
end


--刷新底部面板
function RefreshBottomPanle(idData)
    if (idData == nil) then

        MaskBgShow()
        return
    end
    MaskBgHide()

    local archiveId = idData.archiveId
    local itemType = idData.itemType

    SelectedItem = idData

    XCLOG("RefreshBottomPanle  archiveId  " .. archiveId)
    XCLOG("RefreshBottomPanle  itemType   " .. itemType)
    --隐藏相关按钮
    SyntheticBtnHide()
    EquipBtnHide()
    UseItemBtnHide()

    if (itemType == ITEM_TYPE_EQUIPMENT) then
        -- 改变底部装备tip
        ChangeBottomEquipPanel(archiveId)

    elseif (itemType == ITEM_TYPE_GEM) then
        -- 改变底部物品tip
        ChangeBottomItemPanel(archiveId, ITEM_TYPE_GEM)

    elseif (itemType == ITEM_TYPE_PIECE) then
        -- 改变底部物品tip
        ChangeBottomItemPanel(archiveId, ITEM_TYPE_PIECE)

    elseif (itemType == ITEM_TYPE_EQUIP2_PIECE) then
        -- 改变底部物品tip
        ChangeBottomItemPanel(archiveId, ITEM_TYPE_EQUIP2_PIECE)
    elseif (itemType == ITEM_TYPE_LINGSHOU_PIECE) then
        ChangeBottomItemPanel(archiveId, ITEM_TYPE_LINGSHOU_PIECE)
    else
        -- 改变底部物品tip
        ChangeBottomItemPanel(archiveId)
    end
end

--无物品  底部框 清空数据
function MaskBgShow()
    MaskBg:setHide(false)

    ItemNameLabel:setText("")
    AvailableLevelLabel:setText("")
    CountLabel:setText("")
    PriceLabel:setText("")
    ItemImage:setImage("")
    ItemInfoLabel:rtClear()
    QiangHuaLevel:setText("")
    ItemUsage:setText("")
    GemUsage:setText("")
    EquipBtnHide()
    SyntheticBtnHide()
end

--隐藏底部黑遮罩
function MaskBgHide()
    MaskBg:setHide(true)
end


--改变底部装备tip
function ChangeBottomEquipPanel(archiveId)

	BottomEquipView:setHide(false)
	
	ItemNameLabel = MainWindow_BottomEquipPanel_ItemName
	QiangHuaLevelLabel = MainWindow_BottomEquipPanel_QiangHuaLevel
	ItemImage = MainWindow_BottomEquipPanel_ItemImage
	AvailableLevelLabel = MainWindow_BottomEquipPanel_AvailableLevel
	CountLabel = MainWindow_BottomEquipPanel_Count
	PriceLabel = MainWindow_BottomEquipPanel_Price
    QiangHuaLevel = MainWindow_BottomEquipPanel_QiangHuaLevel
    ColorArrowView = MainWindow_BottomEquipPanel_ColorArrowView
    ItemUsage = MainWindow_BottomEquipPanel_ItemUsage
    ItemInfoLabel = MainWindow_BottomEquipPanel_ItemInfo


    local tempArchiveEquipData = UserEquipmentData[archiveId]

    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. tempArchiveEquipData.itemId)
    local item = json4lua_decode( json )

    json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. tempArchiveEquipData.itemId)
    local tempBattleEquipData = json4lua_decode( json )


    local sellPrice = GetEquipmentSellPrice(archiveId)

	ItemNameLabel:setText(GetSoulEquipName(item.name, nil, archiveId))
	AvailableLevelLabel:setText(tempBattleEquipData.requireLevel)
	CountLabel:setText(GetEquipPartName(tempBattleEquipData.part))
	PriceLabel:setText(sellPrice)
	ItemImage:setImage(ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon)
    ItemInfoLabel:rtClear()
	ItemInfoLabel:rtAppendText(item.desc2, "Default-20", 20, "FFFFFFFF")
    QiangHuaLevel:setText(GetMultiLang("ml_EquipmentWindow&&strengthenFirstWord") .. tempArchiveEquipData.level)


    ColorArrowView:deleteAllSubView()
    AddImageView( ColorArrowView, "icon", 0, 0, 132, 42, false, false, false, ColorIconUrl[item.color], true)


    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        EquipBtnHide()
        EquipSmallSellButton:setHide(true)
    else
        EquipBtnShow()
        EquipSmallSellButton:setHide(false)
    end


    local effectValue = tempBattleEquipData.effectValue + tempArchiveEquipData.level * tempBattleEquipData.strengthValue
    local tempText = SetEquipValue(nil, tempBattleEquipData.effectType, effectValue, true)

    ItemUsage:setText(tempText)

    local magicAttribText = ""
    if (tempArchiveEquipData.magic ~= nil and tempArchiveEquipData.magic ~= 0) then
        XCLOG("data.magic : " .. tostring(tempArchiveEquipData.magic))
        local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. tempArchiveEquipData.magic)
        local magicData = json4lua_decode(json)

        local curPartSoulEffect = magicData["magicEffect"..tempBattleEquipData.part]
        curPartSoulEffect = curPartSoulEffect[1]
        XCLOG("curPartEffect : " .. json4lua_encode(curPartEffect))

        magicAttribText = " (+" .. GetAttribPercentValue(curPartSoulEffect[1], curPartSoulEffect[2]) .. ")"

        MagicAttrib:setText(magicAttribText)
        local textW = ItemUsage:checkLabelStrWidth(tempText)
        MagicAttrib:setX(OldItemUsageX + textW)

        MagicAttrib:setHide(false)
    else
        MagicAttrib:setHide(true)
    end

    local TextW = ItemUsage:checkLabelStrWidth(tempText .. magicAttribText)
    AddGemUsageText(TextW, tempArchiveEquipData.gems)


	BottomItemView:setHide(true)
end


--改变物品底部tip
function ChangeBottomItemPanel(archiveId, type)
    XCLOG(" in  ChangeBottomItemPanel ,,")

	BottomItemView:setHide(false)
		
	ItemNameLabel = MainWindow_BottomItemPanel_ItemName
	ItemImage = MainWindow_BottomItemPanel_ItemImage
	AvailableLevelLabel = MainWindow_BottomItemPanel_AvailableLevel
	CountLabel = MainWindow_BottomItemPanel_Count
	PriceLabel = MainWindow_BottomItemPanel_Price
    ItemUsage = MainWindow_BottomItemPanel_ItemUsage
    ItemInfoLabel = MainWindow_BottomItemPanel_ItemInfo

    local json = nil
    local item = nil
    local archiveData = nil
    local itemUrl = "png/item/gem/Fangyushi_03.png"
    SyntheticBtnHide()

    local availableLevel = 1

    if (type ~= nil and type == ITEM_TYPE_GEM) then
        archiveData = UserGemData[archiveId]

        local json = DataCenterGetUserArchiveObjectString("item_base&&" .. archiveData.itemId)
        item = json4lua_decode( json )

        json = DataCenterGetUserArchiveObjectString("item_gem&&" .. archiveData.itemId)
        local tempBattleGemData = json4lua_decode( json )

        SetEquipValue(ItemUsage, tempBattleGemData.effectType, tempBattleGemData.effectValue)

        SetGemButton:setHide(false)
        itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon

        if (CheckCanSynthetic(archiveId) == true) then
            SyntheticBtnShow()
        end

    elseif (type ~= nil and type == ITEM_TYPE_PIECE) then
        XCLOG("<>1<>")
        archiveData = UserGemData[archiveId]
        XCLOG("<>2<>")
        local json = DataCenterGetUserArchiveObjectString("item_base&&" .. archiveData.itemId)
        XCLOG("<>3<>")
        item = json4lua_decode( json )
        XCLOG("<>4<>")


        ItemUsage:setText(item.desc1)

        json = DataCenterGetUserArchiveObjectString("card_piece&&" .. item.id)
        local itemPieceBaseData = json4lua_decode(json)


        if (archiveData.count >= itemPieceBaseData.requireNum)  then
            SyntheticBtnShow()
        end

        LookBtn:setHide(false)

        itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon

    elseif (type ~= nil and type == ITEM_TYPE_EQUIP2_PIECE) then
        archiveData = UserGemData[archiveId]
        item = GetDataCenterInfoTool("item_base", archiveData.itemId)

        ItemUsage:setText(item.desc1)

        XCLOG("item.id : " .. item.id)

        local itemPieceBaseData = GetDataCenterInfoTool("equipment2_piece", item.id)
        XCLOG("itemPieceBaseData : " .. tostring(json4lua_encode(itemPieceBaseData)))


        XCLOG("archiveData.count : " .. tostring(archiveData.count))
        if (archiveData.count >= itemPieceBaseData.requireNum)  then
            SyntheticBtnShow()
        end


        itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon
        LookBtn:setHide(true)
    elseif (type ~= nil and type == ITEM_TYPE_LINGSHOU_PIECE) then
        archiveData = UserGemData[archiveId]
        item = GetDataCenterInfoTool("item_base", archiveData.itemId)

        ItemUsage:setText(item.desc1)

        XCLOG("item.id : " .. item.id)

        local itemPieceBaseData = GetDataCenterInfoTool("lingshou_piece", item.id)
        XCLOG("itemPieceBaseData : " .. tostring(json4lua_encode(itemPieceBaseData)))


        XCLOG("archiveData.count : " .. tostring(archiveData.count))
        if (archiveData.count >= itemPieceBaseData.requireNum)  then
            SyntheticBtnShow()
        end

        itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon
        LookBtn:setHide(true)

    else

        archiveData = UserItemData[archiveId]

        json = DataCenterGetUserArchiveObjectString("item_base&&" .. archiveData.itemId)
        item = json4lua_decode( json )
        ItemUsage:setText(item.desc1)

        SetGemButton:setHide(true)
        LookBtn:setHide(true)

        itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon


        -- 礼包 显示 ‘使用’
        if (item.type == 4) then
            UseItemBtnShow()
            availableLevel = GetGiftRequireLevel(item.id)
        elseif (item.type == 7) then
            local needBoxId = GetNeedBox(item.id)
            if (item.openUI == -1 and needBoxId == nil) then
                UseItemBtnHide()
            else
                UseItemBtnShow()
            end
        else
            UseItemBtnHide()
        end

        if (tonumber(archiveData.itemId) == 3101) then

            local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill")
            local tmpInfo = json4lua_decode( json )
            if (PlayerInfoData.level < tmpInfo.value) then
                item.sellPrice = 0
            end
        end
        
    end

    if (item.type == kItemTypeMagic) then
        UseItemBtnShow()
    end

    if (item.openUI ~= nil and item.openUI ~= -1) then
        UseItemBtnShow()
    end


    if (item.sellPrice == 0) then
        ItemSmallSellButton:setHide(true)
    else
        ItemSmallSellButton:setHide(false)
    end


    XCLOG("item:  " .. tostring(json4lua_encode(item)))
    XCLOG("archiveId : " .. tostring(archiveId))
    XCLOG("type : " .. tostring(type))
    XCLOG("availableLevel : " .. tostring(availableLevel))
    XCLOG("archiveData.count : " .. tostring(archiveData.count))
    XCLOG("item.stackLimit : " .. tostring(item.stackLimit))
	ItemNameLabel:setText( item.name)
	AvailableLevelLabel:setText(availableLevel)
	CountLabel:setText(archiveData.count .. "/" .. item.stackLimit)
	PriceLabel:setText(item.sellPrice)
	ItemImage:setImage( itemUrl )

    ItemInfoLabel:rtClear()
	ItemInfoLabel:rtAppendText(item.desc2, "Default-20", 20, "FFFFFFFF")


	BottomEquipView:setHide(true)
end



function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw

	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )

end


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

local time                  = 0.15

function AnimationOnShow()
	XCLOG("OK IN BAGWINDOW AnimationOnShow")
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	

	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, time, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, time, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)

	
end

function AnimationOnHide()
    XCLOG("OK IN BAGWINDOW AnimationOnHide")
	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_EXPO, TWEEN_DIR_EASEOUT, TWEEN_TYPE_EXPO, TWEEN_DIR_EASEOUT, time, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_EXPO, TWEEN_DIR_EASEOUT, TWEEN_TYPE_EXPO, TWEEN_DIR_EASEOUT, time, 0, "", "", "", 0)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


--添加特效
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
    return TmpParticle
end



--添加宝石加成属性
function AddGemUsageText(TextW, gems)
    GemUsage:setText("")

    GemUsage:setHide(false)

    local text = nil
    local curText = nil
    local lastText = ""

    local firstFlag = true
    local gemKey = nil
    for i=1, 3 do

        gemKey = gems[tostring(i)]
        if (gemKey ~= nil and gemKey ~= 0) then

            local tempGemArchiveData = UserGemData[tostring(gemKey)]
            local tempGemBaseData = GetGemBaseData(tonumber(gemKey))
            text = SetEquipValue(GemUsage, tempGemBaseData.effectType, tempGemBaseData.effectValue, true)

            if (firstFlag == true) then
                curText = text
                firstFlag = false
            else
                curText = lastText .. " " .. text
            end

            GemUsage:setText(curText)

            lastText = curText
        end
    end

    if (TextW ~= nil) then
        GemUsage:setX(OldBottomItemInfoX + TextW + 10)
    end

end

--设置装备基础属性
function SetEquipValue(label, type, value, returnFlag)
    local text = GetAttribAllInfo(type, value)

    if (returnFlag == true or label == nil) then
        return text
    else
        label:setText(text)
    end
end

--显示合成按钮
function SyntheticBtnShow()
    SyntheticBtn:setHide(false)
end

--隐藏合成按钮
function SyntheticBtnHide(stopFlag)
    SyntheticBtn:setHide(true)
end


--检测是否可以合成宝石
function CheckCanSynthetic(gemArchiveId)
    local tempGemArchiveData = UserGemData[gemArchiveId]
    if (tempGemArchiveData.count >= 3) then

        local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. tempGemArchiveData.itemId)
        local gem = json4lua_decode( json )
        if(gem.nextLevelId ~= -1) then
            return true
        end
    end

    return false

end

--显示装备按钮
function EquipBtnShow()
    EquipBtn:setHide(false)
end

--隐藏装备按钮
function EquipBtnHide(stopFlag)
    EquipBtn:setHide(true)
end


--显示使用物品按钮
function UseItemBtnShow()
     UseItemBtn:setHide(false)
end

--隐藏使用物品按钮
function UseItemBtnHide(stopFlag)
    UseItemBtn:setHide(true)
end



function GetGemBaseData(id)

    if (GemBaseData[tonumber(id)] == nil) then
        local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. id)
        local gem = json4lua_decode( json )
        gem.archiveId = tostring(id)
        GemBaseData[tonumber(id)] = gem

    end

    return GemBaseData[tonumber(id)]
end


function onSyntheticClick(btn)

    local archiveId = tostring(SelectedItemIndex)
    local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
    local itemType = GetDataCenterInfoTool("item_base", itemId .. "&&type")

    --已有武侠
    if (itemType == kItemTypeCardPiece) then

        if (CanCompPiece(archiveId) == false) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&canNotSynTip"), nil, nil, nil, nil, false)
            return
        end
    end

    onSyntheticStar()

end


CanChooseMore = 0
LastCardPieceId = nil
LastCardPieceArchiveId = nil
--点击合成
function onSyntheticStar()

    MainWindow:setEnable(false)

    local archiveId = tostring(SelectedItemIndex)

    XCLOG("GemBagFlag : " .. tostring(GemBagFlag))
    XCLOG("PieceBagFlag : " .. tostring(PieceBagFlag))
    XCLOG("OpenTrumpPieceWindowFlag : " .. tostring(OpenTrumpPieceWindowFlag))

    if (GemBagFlag) then

        CanComposeGemMaxNum = GetComposeGemMaxNum()
        XCLOG("CanComposeGemMaxNum  : "..CanComposeGemMaxNum)

        if CanComposeGemMaxNum < 2 then 
            IsShowGemPanel = false            
            CurSelectGemNum = 1
            --直接使用
            ComposeGem()
        else
            --界面显示
            IsShowGemPanel = true
            ShowComposeGemPanel()         
        end 
        
    elseif (PieceBagFlag) then

        local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
        local itemType = GetDataCenterInfoTool("item_base", itemId .. "&&type")

        --武侠碎片
        if (itemType == kItemTypeCardPiece) then


            if (AllCardNum >= GetCardCapacity()) then
                MainWindow:setEnable(true)
                HintForOverCard()
                return
            end

            CanChooseMore = GetDataCenterInfoTool("card_piece", itemId .. "&&canChooseMore")
            XCLOG("111  itemId : " .. tostring(itemId))
            XCLOG("111  CanChooseMore : " .. tostring(CanChooseMore))
            LastCardPieceId = itemId
            if (CanChooseMore == 1) then

                MainWindow:setEnable(true)
                local count = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&count")
                CurItemMaxNum = count

                LastCardPieceArchiveId = archiveId

                if (CurItemMaxNum > 99) then
                    CurItemMaxNum = 99
                end
                CheckUseNumView:setHide(false)
                UpdateSpeedValue(SlideStripMaxX)
            else

                local DataTable = {}
                DataTable[1] = "Card.composePiece"
                DataTable[2] = {archiveId}
                paraTableJsonStr = json4lua_encode( DataTable )
                XCLOG( "Json For Send : " .. paraTableJsonStr )
                sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticHeroEnd", 1)

            end
        end
    elseif (AnimalPieceBagFlag) then
        local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
        local animalId = GetDataCenterInfoTool("lingshou_piece", itemId .. "&&lingshouId")
        CurAnimalName = GetDataCenterInfoTool("item_base", animalId .. "&&name")

        local DataTable = {}
        DataTable[1] = "Item.composePieceLingshou"
        DataTable[2] = {archiveId}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticAnimalEnd", 1)
    else

        --宝物碎片

        local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
        local equipment2Id = GetDataCenterInfoTool("equipment2_piece", itemId .. "&&equipment2Id")
        CurEquipment2Name = GetDataCenterInfoTool("item_base", equipment2Id .. "&&name")

        local DataTable = {}
        DataTable[1] = "Item.composePiece"
        DataTable[2] = {archiveId}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticEquip2End", 1)

    end

end


--合成宝物碎片
function onSyntheticEquip2End(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "onSyntheticEquip2End  str : " .. str )
    if (ec == 0) then


        ShowFloatMessage(GetMultiLang("ml_BagWindow&&synSuccess") .. CurEquipment2Name .. "!", 2)
        --初始化user_gem数据
        InitGemData()
        RefreshWindowByItem(SelectedItem)

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end

--合成灵兽碎片
function onSyntheticAnimalEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "onSyntheticAnimalEnd  str : " .. str )
    if (ec == 0) then


        ShowFloatMessage(GetMultiLang("ml_BagWindow&&synSuccess") .. CurAnimalName .. "!", 2)
        --初始化user_gem数据
        InitGemData()
        RefreshWindowByItem(SelectedItem)

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end

--展示合成宝石界面
function ShowComposeGemPanel()
    MainWindow:setEnable(true)
    UseGemNumView:setHide(false)
    sendEvent( EVENT_ENABLE_BLACK_HEADER, nil, "Header", true)

    local gemCurData = GetGemDataById( tostring(SelectedItemIndex) )
    -- local gemNextLevelData = GetGemDataById( gemCurData.nextLevelId )
    local currentGemData = GetItemBaseById(tostring(SelectedItemIndex))
    local itemUrl = ITEM_TYPE_TO_RES_PATH[currentGemData.type] .. currentGemData.icon
    thisGroup:RetainDynamicImage( itemUrl )
    GemNameCur:setText( currentGemData.name )
    GemIconCur:setImage( itemUrl )

    XCLOG("ShowComposeGemPanel : "..tostring(SelectedItemIndex).."  "..tostring(gemCurData.nextLevelId))
    local nextGemData = GetItemBaseById(tostring(gemCurData.nextLevelId))
    local nextItemUrl = ITEM_TYPE_TO_RES_PATH[nextGemData.type] .. nextGemData.icon
    GemNameNext:setText( nextGemData.name ) 
    thisGroup:RetainDynamicImage( nextItemUrl )      
    GemIconNext:setImage( nextItemUrl )
        
    UpdateUseGemValue( GemSlideStripMinX )
end

--获取宝石数据
function GetGemDataById(gemId)
    local gemData = {}
    local gemBaseData = GetDataFromDataCenterByKey("item_gem&&" .. gemId)
    if gemBaseData ~= nil then
        gemData.statName = gemBaseData.statName
        gemData.nextLevelId = gemBaseData.nextLevelId
        gemData.iconPath = GetItemImageByID( gemId )
    end 
    return gemData
end 

--获得可合成宝石的最大数量
function GetComposeGemMaxNum()   
    local gemUseMaxNum = GetGlobalSettingsValueByKey( "GemComposeMaxNum" )
    local gemEachUseNeedNum = GetGlobalSettingsValueByKey( "GemEachComposeNeed" )
    XCLOG( " gemEachUseNeedNum : " .. gemEachUseNeedNum )
    XCLOG( " gemUseMaxNum : " .. gemUseMaxNum )
    XCLOG( " SelectedItemIndex : " .. SelectedItemIndex )

    local gemData = UserGemData[tostring( SelectedItemIndex )]
    local canUseNum = math.floor( gemData.count/gemEachUseNeedNum )
    if canUseNum < gemUseMaxNum then 
        return canUseNum
    else
        return gemUseMaxNum
    end 
end 

--确认合成宝石
function ComposeGem()
    local DataTable = {}
    DataTable[1] = "Item.upgradeGem"
    DataTable[2] = {SelectedItemIndex, CurSelectGemNum}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticClickEnd", 1)
end 

--取消合成宝石
function ComposeGemCancel()
    UseGemNumView:setHide(true)
    sendEvent( EVENT_DISABLE_BLACK_HEADER, nil, "Header", true )
    XCLOG(" CurSelectGemNum Cancel " .. tostring(CurSelectGemNum))
end

--划块移动
function OnSlideItem(button, value, startX)
    XCLOG("gemvalue ... " .. tostring(value))
    XCLOG("gem startX ... " .. tostring(startX))
    startX = startX - 22

    if (startX <= GemSlideItemX-640 or startX >= (GemSlideItemX + GemSlideItemW) + 640) then
        return
    end

    local tmpValue = GemSlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end

    if tmpValue2 < GemSlideStripMinX + 45 then
        tmpValue2 = GemSlideStripMinX + 45

    elseif tmpValue2 > GemSlideStripMaxX + 45 then
        tmpValue2 = GemSlideStripMaxX + 45
    end

    UpdateUseGemValue(tmpValue2 - 45)
end

--刷新使用的宝石数量
function UpdateUseGemValue(value)
    GemSlideItem:setX(value)
    GemSlideStripC:setSize(value - GemSlideStripCX, GemSlideStripCH)

    local curW = value - GemSlideStripCX
    CurSelectGemNum = math.floor(curW / GemSlideStripTotalLen * (CanComposeGemMaxNum-1))+1
    GemUseNum:setText(CurSelectGemNum)
    XCLOG(" CanComposeGemMaxNum : "..CanComposeGemMaxNum)
    XCLOG(" CurSelectGemNum : "..CurSelectGemNum)

    GemSlideItemX = value
end

function GoToMaxGemNum()
    UpdateUseGemValue(GemSlideStripMaxX)
end
 

--获得武侠容量
function GetCardCapacity()
    local json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxCapacity")
    XCLOG( "cardBoxCapacity is " .. json )
    local capacityCount = 0
    if json~=nil then
        local cardBoxCapacity = json4lua_decode( json )
        json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxAddNumPreLevel")
        XCLOG( "cardBoxAddNumPreLevel is " .. json )
        if json~=nil then
            local cardBoxAddNumPreLevel = json4lua_decode( json )
            capacityCount = cardBoxCapacity.value + PlayerInfoData.cardBoxLevel * cardBoxAddNumPreLevel.value
        end
    end
    XCLOG( "cardBoxCapacity is " .. capacityCount )
    return capacityCount
end

--弹出提示 卡包已满
function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard


    if PlayerInfoData.level >= (GetGlobalSettingByKey("requireLevelPieceShop").value) then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end

    if PlayerInfoData.cardBoxLevel < GetGlobalSettingByKey("cardBoxMaxExtendLevel").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end

    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params, nil, true)
end


--去扩充卡包
function onAddCardBoxCapacity()
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
    OpenWindow("AllHerosWindow", true)
end

--去吞噬卡牌
function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    OpenWindow("AllHerosWindow",true)
end

--去出售卡牌
function onSellCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SellMode" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    OpenWindow("AllHerosWindow",true)
end

--炼化卡片
function crackCard()
    OpenWindow("PieceShopWindow")
end


--合成接口 回调
function onSyntheticClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    XCLOG("ec :"..ec)
    XCLOG("回调"..CurSelectGemNum)
    if (ec == 0) then
        --初始化user_gem数据
        InitGemData()
        RefreshWindowByItem(SelectedItem)
    else
        ShowErrorCodeMessage(ec)
    end

    if IsShowGemPanel == true then
        ComposeGemCancel()
    else
        MainWindow:setEnable(true)
    end 
       
end



CurCustomRewards = {}
-- 合成武侠 接口回调
function onSyntheticHeroEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "onSyntheticHeroEnd str : " .. str )


    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        local newCards = tmpTable.cards

        local userCard = nil
        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
        if jsonStr ~= nil then
            userCard = json4lua_decode( jsonStr )
            XCLOG("jsonStr : " .. jsonStr)
        end
        if userCard==nil then
            userCard = {}
        end

        local cardNum = 0
        for key, value in pairs(newCards) do

            userCard[tostring(key)] = value
            cardNum = cardNum + 1
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(userCard))

        XCLOG("userCard : " .. tostring( json4lua_encode(userCard) ))


        local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem&&" .. SelectedItemIndex)

        CompPieceObj[tostring(SelectedItemIndex)] = nil
        local len2 = #CompPieceArr
        XCLOG("len2 :  " .. len2)
        for j=1, len2 do
            if (CompPieceArr[j] == tostring(SelectedItemIndex)) then
                table.remove(CompPieceArr, j)
                break
            end
        end

        if (json ~= nil) then

            local tmpTable = {}
            table.insert(tmpTable, tostring(SelectedItemIndex))
            CheckCanSyntheticPieceNum(tmpTable)

        end

        RefreshPieceBtnNewPoint()


        local heroId = nil
        for key, value in pairs(newCards) do
            heroId = key
            break
        end

        XCLOG("heroid.."..heroId)

        if (CanChooseMore == 1 and heroId ~= nil) then

            local cardId = GetDataCenterInfoTool("UserArchive&&user_card", heroId .. "&&cardId")
            local cardData = GetDataCenterInfoTool("card_base", cardId)



            local heroUrl = "png/role/" .. RoleResIDFilter(cardData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"

            CurCustomRewards[1] = {}
            CurCustomRewards[1].icon = heroUrl
            CurCustomRewards[1].count = cardNum
            CurCustomRewards[1].name = cardData.name
            CurCustomRewards[1].desc = ""

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( json4lua_encode(CurCustomRewards) )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")

            --初始化user_gem数据
            InitGemData()
            InitAllCardNum()
            XCLOG("SelectedItem.."..tostring(json4lua_encode(SelectedItem)))
            RefreshWindowByItem(SelectedItem)

        else


            XCLOG("json newCards : " .. json4lua_encode(newCards))
            XCLOG("heroId : " .. tostring(heroId))

            if (heroId == nil) then
                return
            end

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tostring(heroId) )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "NewHeroIntroWindow")

            OpenWindow("NewHeroIntroWindow")


        end

    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


--点击宝石
function OnGemBagClick(btn)

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    local gems = nil
    if (json == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&notHaveGemTip"), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop)
        return
    else
        gems = json4lua_decode( json )
        if (gems == nil) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&notHaveGemTip"), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop)
            return
        end

        local AllPieceFlag = true
        local tmpItem = nil
        for key, value in pairs(gems) do
            tmpItem = GetItemBaseById(value.itemId)
            if (tmpItem.type == kItemTypeGem) then
                AllPieceFlag = false
                break
            end
            XCLOG("gems  value : " .. json4lua_encode(value))
        end

        if (AllPieceFlag) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&notHaveGemTip"), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop)
            return
        end
    end



    GemBagFlag = true
    PieceBagFlag = false
    --xxoo
    GemBagBtn:setHide(true)
    PieceBagBtn:setHide(true)
    LeftBtnBg2:setHide(false)

    --初始化user_gem数据
    InitGemData()
    InitWindow()
end

--点击碎片按钮
--点击开宝箱按钮
OpenGiftBox = 5
function OnPieceBagClick(btn)
    local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    if userLevel < OpenGiftBox then
        ShowFloatMessage(GetMultiLang("ml_BagWindow&&lowLevelToOpenBox",1.5))
        return
    end

    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_TREASURE_BOX )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    
    ShowWindowByName("ActivitysWindow")

do return end

    PieceBagFlag = true
    GemBagFlag = false
    --xxoo
    GemBagBtn:setHide(true)
    PieceBagBtn:setHide(true)
    LeftBtnBg2:setHide(false)

    --初始化user_gem数据
    InitGemData()
    InitWindow()
end


--点击镶嵌宝石按钮
function OnSetGemButtonPressed(btn)

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessageOnHomeWindow(GetMultiLang2("ml_BagWindow&&inlayGemLimitTip", 1, tmpInfo.value), 1 )
        return
    end


    sendEvent( EVENT_JUMP_TO_EQUIP_GEM, nil, "EquipmentWindow")

    OpenWindow("EquipmentWindow", true)

    JumpFlag = true

end

--点击装备按钮
function onEquipClick(btn)

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessageOnHomeWindow(GetMultiLang2("ml_BagWindow&&equipLimitTip", 1, tmpInfo.value), 1 )
        return
    end

    OpenWindow("EquipmentWindow", true)

    JumpFlag = true

end


TiLiDanIds = {}
TiLiDanIds["2015"] = 1
TiLiDanIds["2016"] = 1
TiLiDanIds["2017"] = 1
--点击使用按钮
function onUseItemClick(btn)
    MainWindow:setEnable(false)

    local idData = SelectedItem
    local baseItemId = UserItemData[idData.archiveId].itemId
    local baseItem = GetItemBaseById(baseItemId)

    XCLOG("baseItemId >>1>> " .. baseItemId)

    local requireLevel = 0
    local needBoxId = nil
    local openBoxArchiveId = nil
    
    local maxCount = 0

    XCLOG("onUseItemClick  UserItemData[idData.archiveId]  json : " .. json4lua_encode(UserItemData[idData.archiveId]))

    -- 该物品为礼包
    if (baseItem.type == 4) then
        requireLevel = GetGiftRequireLevel(baseItemId)

    -- 该物品为钥匙 杂物
    elseif (baseItem.type == 7) then

        --使用后需跳转
        if (baseItem.openUI ~= -1) then
            JumpWindow(baseItem.openUI)
            JumpFlag = true
            MainWindow:setEnable(true)
            return
        end

        needBoxId = GetNeedBox(baseItem.id)
        requireLevel = GetGiftRequireLevel(needBoxId)

    end

    if (baseItem.id == 2021) then
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&RingTaskRequireLevel")
        local tmpInfo = json4lua_decode( json )
        XCLOG("RingTaskRequireLevel..." .. tmpInfo.value)
        requireLevel = tmpInfo.value
    end

    -- 判断使用等级
    if (PlayerInfoData.level < requireLevel) then
        XCLOG("PlayerInfoData.level < requireLevel")
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&useLimitTip"), nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
        return
    end

    if (baseItem.openUI ~= -1) then
        JumpWindow(baseItem.openUI)
        JumpFlag = true
        MainWindow:setEnable(true)
        return
    end


    --灵符
    if (baseItem.type == kItemTypeMagic) then
        local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage(GetMultiLang2("ml_BagWindow&&magicLimitTip", 1, tmpInfo.value), 1 )
        else
            sendEvent(EVENT_JUMP_TO_EQUIP_MAGIC, nil, "EquipmentWindow", true)
            OpenWindow("EquipmentWindow")
        end

        MainWindow:setEnable(true)
        return
    end

    XCLOG("ssdsdasdfasdfasd...." .. PlayerInfoData.level)
    

    XCLOG("baseItemId >>2>> " .. baseItemId)
    -- 该物品为礼包
    if (baseItem.type == 4) then
        openBoxArchiveId = idData.archiveId

        -- 判断 是否需要钥匙
        XCLOG("baseItemId >>2>> " .. baseItemId)
        local needKeyId = GetNeedKey(baseItemId)

        if (needKeyId ~= nil and needKeyId ~= 0) then

            -- 包裹内是否有钥匙
            XCLOG("1>>>>>>>>> .. " .. needKeyId)
            if (GetBagArchiveId(needKeyId) == nil) then
                XCLOG("2>>>>>>>> .. " .. needKeyId)
                local keyItem = GetItemBaseById(needKeyId)
                XCLOG("3>>>>>>>>> .. " .. needKeyId)
                local shopItem = GetItemShopById(needKeyId)
                XCLOG("4>>>>>>>>>")
                if (shopItem ~= nil) then

                    GoShopItemId = keyItem.id
                    ShowMessage(MainWindow, "tip", shopItem.buyType, GetMultiLang2("ml_BagWindow&&notHaveItemTip", 1, keyItem.name), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop, nil)
                    MainWindow:setEnable(true)
                    return
                else

                    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&notHaveInBag") .. keyItem.name, nil, nil, nil, nil, false)
                    MainWindow:setEnable(true)
                    return
                end
                
            else
            
        		local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. openBoxArchiveId)
				local boxCount = json4lua_decode(jsonStr).count
				maxCount = boxCount
				
				jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. GetBagArchiveId(needKeyId))
				local keyCount = json4lua_decode(jsonStr).count
				if (keyCount < maxCount) then
				
					maxCount = keyCount
				end
    						
            end
        end

    -- 该物品为钥匙
    elseif (baseItem.type == 7) then
        -- local needBoxId = GetNeedBox(baseItem.id)
        XCLOG("5>>>>>>>>>")
        local archiveId = GetBagArchiveId(needBoxId)
        XCLOG("6>>>>>>>>>")
        openBoxArchiveId = archiveId

        if (archiveId == nil) then
        
        
        
        	local boxItem = GetItemBaseById(needBoxId)
            local shopItem = GetItemShopById(needBoxId)

                if (shopItem ~= nil) then
                    GoShopItemId = boxItem.id
                    ShowMessage(MainWindow, "tip", shopItem.buyType, GetMultiLang2("ml_BagWindow&&notHaveItemTip", 1, keyItem.name), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop, nil)
                    MainWindow:setEnable(true)
                    return
                else
        
        
                    XCLOG("7>>>>>>>>>")
                    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&notHaveInBag") .. boxItem.name, nil, nil, nil, nil, false)
                    MainWindow:setEnable(true)
                    return
                end
            
        else
        
			local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. openBoxArchiveId)
			local boxCount = json4lua_decode(jsonStr).count
			maxCount = boxCount
					
			jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. idData.archiveId)
			local keyCount = json4lua_decode(jsonStr).count
			if (keyCount < maxCount) then
					
				maxCount = keyCount
			end

        end
    end


    --体力丹上线
    if (TiLiDanIds[tostring(baseItemId)] ~= nil) then

        local maxEnergy = GetGlobalSettingByKey("maxEnergyNum").value
        XCLOG("maxEnergy : " .. tostring(json4lua_encode(maxEnergy)))
        local playerEnergy = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy"))
        if (playerEnergy >= maxEnergy) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_BagWindow&&energyMaxTip"), nil, nil, nil, nil, false)
            MainWindow:setEnable(true)
            return
        end
    end



    -- 判断包中数量
    XCLOG("9>>>>>>>>>")
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. openBoxArchiveId)
    XCLOG("10>>>>>>>>>")
    local data = json4lua_decode(json)
    if (data.count > 1) then
        TargetKey = idData.archiveId
    end


    local itemBoxBaseData = GetItemBoxById(data.itemId)

    CurSendBoxBaseId = data.itemId
    CurSendBoxArchiveId = openBoxArchiveId

    if (itemBoxBaseData.openMore == 1 and UserItemData[idData.archiveId].count > 1) then
        MainWindow:setEnable(true)
        CurItemMaxNum = UserItemData[idData.archiveId].count
        if (maxCount ~= 0) then
        		CurItemMaxNum = maxCount
        end
        if (CurItemMaxNum > 99) then
            CurItemMaxNum = 99
        end
        CheckUseNumView:setHide(false)
        UpdateSpeedValue(SlideStripMinX)
    else

        local DataTable = {}
        DataTable[1] = "Item.openBox"
        DataTable[2] = {CurSendBoxArchiveId}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onUseItemClickEnd", 1)

    end

end

TargetKey = nil
--点击使用 接口回调
function onUseItemClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "onUseItemClickEnd str : " .. str )


    if (ec == 0) then

        local json = DataCenterGetUserArchiveObjectString("item_box&&" .. CurSendBoxBaseId)
        local data = json4lua_decode(json)
        if (data.popupFlag == 1) then

            local rewardsStr = GetRewardsString(str)
            CheckShowTrumpTip(rewardsStr)

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( rewardsStr )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        else

            local tmpTable = json4lua_decode(str).items
            local tmpData = {}
            local tmpKey
            for key, value in pairs(tmpTable) do
                tmpKey = key
                break
            end

            local json = DataCenterGetUserArchiveObjectString("item_base&&" .. tmpKey)
            local data = json4lua_decode(json)

            ShowColorFloatMsg( GetMultiLang("ml_BagWindow&&get") .. data.name, 1)

        end

        --初始化数据
        InitData()
        RefreshWindowByItem(SelectedItem)
        TargetKey = nil
    else
        ShowErrorCodeMessage(ec)
    end

    CheckUseNumView:setHide(true)

    MainWindow:setEnable(true)
end

--转化奖励数据格式
function GetRewardsString(str)
    local tmpTable = json4lua_decode(str).items
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end

    return json4lua_encode(tmpData)
end

function onEvent(msgid, is)
    if msgid == EVENT_BACKENDCOMM_GOT_NEW_ITEMS then
        -- user_item有数量变化（增加了或减少了）
        XCLOG("ok in EVENT_BACKENDCOMM_GOT_NEW_ITEMS")
        local needSendFlag = false
        local tmpFlag = false
        local len = is:readInt()
        local itemId = nil
        local skillItemArr = {}
        local materialArr = {}
        local magicArr = {}
        local itemBaseType = nil
        local callHeroItemFlag = false
        XCLOG("*******========.."..len)
        for i=1, len do
            local newId = is:readUTF8()
            XCLOG("newId.."..newId)
            itemId = GetDataCenterInfoTool("UserArchive&&user_item", newId .. "&&itemId")
            itemBaseType = GetDataCenterInfoTool("item_base", itemId .. "&&type")
            if (itemBaseType == kItemTypeGift) then
                tmpFlag = InsertNewArr(NewItemsArr, newId, UserItemData)
                if (tmpFlag and needSendFlag == false) then
                    needSendFlag = true
                end
            elseif (itemId == 3101) then
                table.insert(skillItemArr, newId)
            elseif (itemBaseType == kItemTypeMaterial) then
                table.insert(materialArr, newId)
            elseif (itemBaseType == kItemTypeMagic) then
                table.insert(magicArr, newId)
            end

            --招募令
            XCLOG("itemId : ___ " .. tostring(itemId))
            if (tonumber(itemId) == 2019 or tonumber(itemId) == 2020) then
                callHeroItemFlag = true
            end
        end
        XCLOG("NewItemsArr :  " .. json4lua_encode(NewItemsArr))

        if (needSendFlag) then
            SendBagNewPoint()
        end

        if (#skillItemArr > 0) then
            SendSkillItemArr(skillItemArr)
        end
        if (#materialArr > 0) then
            SendMaterialArr(materialArr)
        end
        if (#magicArr > 0) then
            SendMagicArr(magicArr)
        end

        if (callHeroItemFlag == true) then
            sendEvent(EVENT_REFRESH_CALLING_ACTIONS, nil, "CallHeroWindow", true)
            sendEvent(EVENT_GAMEFUNCIONT_CALL_HERO, nil, "GameFunctionRemind", true)
        end
    
    -- elseif msgid == EVENT_BACKENDCOMM_DELETE_ITEMS then
    --     --通知删除items
    --     local len = is:readInt()
    --     XCLOG("通知删除items.."..tostring(len))        
    --     for i=1, len do 
    --         local newId = is:readUTF8()
    --         XCLOG("EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES.."..newId)
    --     end

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_EQUIP then
        XCLOG("ok in EVENT_BACKENDCOMM_GOT_NEW_EQUIP")
        -- user_equipment有数量变化（增加了或减少了）
        local needSendFlag = false
        local tmpFlag = false
        local len = is:readInt()
        local keyArr = {}
        local itemId = nil
        local itemBaseType = nil

        for i=1, len do
            local key = is:readUTF8()
            table.insert(keyArr, key)
        end

        if (needSendFlag) then
            SendBagNewPoint()
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8(json4lua_encode(keyArr))
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_REFRESH_EQUIP_RED_POINT, bis, "EquipmentWindow" )
    
    -- elseif msgid == EVENT_BACKENDCOMM_DELETE_EQUIP then
    --     --删除装备
    --     local len = is:readInt()
    --     XCLOG("删除装备.."..tostring(len))        
    --     for i=1, len do 
    --         local newId = is:readUTF8()
    --         XCLOG("EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES.."..newId)
    --     end

    elseif msgid == EVENT_RECORD_LAST_WINDOW then

        if (JumpFlag ~= true) then
            LastWindowName = is:readUTF8()
        end

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_GEMS_PIECIES then
        XCLOG("ok in EVENT_BACKENDCOMM_GOT_NEW_GEMS_PIECIES")

        -- user_gem有数量变化（增加了或减少了）

        local gemArr = {}
        local cardPieceArr = {}
        local itemId = nil
        local itemBaseType = nil

        local len = is:readInt()
        XCLOG("GEMS_PIECES.."..len)
        for i=1, len do

            local newId = is:readUTF8()
            XCLOG("GEMS_PIECES.newId."..newId)
            itemId = GetDataCenterInfoTool("UserArchive&&user_gem", newId .. "&&itemId")
            itemBaseType = GetDataCenterInfoTool("item_base", itemId .. "&&type")

            if (itemBaseType == kItemTypeGem) then
                table.insert(gemArr, newId)

            elseif (itemBaseType == kItemTypeCardPiece) then
                table.insert(cardPieceArr, newId)
            end

            tmpFlag = InsertNewArr(NewGemsPiecesArr, newId, UserGemData)
        end

        CheckCanSyntheticPieceNum(NewGemsPiecesArr)
        SendBagNewPoint()
        RefreshPieceBtnNewPoint()

        if (#gemArr > 0 and GetGemChannels() == true) then
            SendGemArr(gemArr)
        end


        if (#cardPieceArr > 0) then
            SendCardPieceArr(cardPieceArr)
        end

    -- elseif msgid == EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES then 
    --     --删除gem 
    --     local len = is:readInt()
    --     XCLOG("删除gem.."..tostring(len))        
    --     for i=1, len do 
    --         local newId = is:readUTF8()
    --         XCLOG("EVENT_BACKENDCOMM_DELETE_GEMS_PIECIES.."..newId)
    --     end 

        --删除之后 删除本地数据 刷新界面
        

    elseif msgid == EVENT_INIT_COMP_PIECE_NEW_POINT then
        --初始化碎片红点

        InitData()
        InitCompPieceArr()
        SendBagNewPoint()
        RefreshPieceBtnNewPoint()

    elseif msgid == EVENT_OPEN_TRUMP_PIECE_WINDOW then
        XCLOG("EVENT_OPEN_TRUMP_PIECE_WINDOW ")
        --跳转宝物碎片
        OpenTrumpPieceWindowFlag = true

    elseif msgid == EVENT_OPEN_TRUMP_WINDOW then
        XCLOG("EVENT_OPEN_TRUMP_WINDOW ")
        --跳转宝物
        OpenTrumpWindowFlag = true
        -- OnGemBagClick(nil)
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_SHOW_USE_TRUMP_TIP then
        ShowUseTrumpTip()

    elseif msgid == EVENT_JUMP_TO_TARGET_ITEMS then
        XCLOG("EVENT_JUMP_TO_TARGET_ITEMS")
        --跳到指定物品
        SetTargetItems(is)

    elseif msgid == EVENT_JUMP_TO_CARD_PIECE then
        XCLOG("EVENT_JUMP_TO_CARD_PIECE")
        --跳转到武侠碎片
        JumpPieceBagFlag = true
        PieceBagFlag = true
    elseif msgid == EVENT_OPEN_ANIMAL_PIECE_WINDOW then
        AnimalPieceBagFlag = true
    elseif msgid == EVENT_GAME_LOG_OUT then
        StoneTimerDisableTimer(ButtonTimer)
    end

end

--设置目标物品
function SetTargetItems(is)
    local str = is:readUTF8()
    XCLOG("SetTargetItems str : " .. tostring(str))
    local arr = json4lua_decode(str)

    TargetItems = {}
    local len = #arr
    for i=1, len do

        TargetItems[tostring(arr[i])] = i
    end
end


--放入新获得物品 到 新数组
function InsertNewArr(newArr, newId, data)

    local len = #newArr
    for i=1, len do

        if (newArr[i] == newId) then
            return false
        end
    end

    if (data[tostring(newId)] == nil) then

        table.insert(newArr, newId)

        return true
    end

    return false

end


CompPieceArr = {}
CompPieceObj = {}
AllGemKeys = {}
--初始化可合成碎片
function InitCompPieceArr()
    XCLOG(" in InitCompPieceArr")
    CompPieceArr = nil
    CompPieceObj = nil
    CompPieceArr = {}
    CompPieceObj = {}

    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_gem")
    if (jsonStr ~= nil) then
        AllGemKeys = json4lua_decode(jsonStr)
    end
    if (AllGemKeys == nil) then
        AllGemKeys = {}
    end


    CheckCanSyntheticPieceNum(AllGemKeys, true)

end



--检测能够合成碎片数量
function CheckCanSyntheticPieceNum(idArr, initFlag)
    XCLOG("in  CheckCanSyntheticPieceNum")
    XCLOG("len : " .. tostring(#idArr))

    local insertFlag = false
    local archiveData = nil
    local itemCount = nil
    local itemType = nil
    local requireNum = 0
    local len = #idArr
    for i=1, len do

        archiveData = GetDataCenterMember("UserArchive&&user_gem", idArr[i])
        if (archiveData ~= nil) then

            itemId = archiveData.itemId
            itemCount = archiveData.count
            XCLOG("itemId : " .. itemId)
            XCLOG("itemCount : " .. itemCount)
            itemType = GetDataCenterMember("item_base", itemId, "type")
            
            XCLOG("____00000000000000")
            XCLOG("itemType : " .. tostring(itemType))
            if (itemType == kItemTypeCardPiece) then
                XCLOG("_____22222222222222")

                requireNum = GetDataCenterMember("card_piece", itemId, "requireNum")
                XCLOG("requireNum : " .. requireNum)
                if (itemCount >= requireNum) then
                    XCLOG("itemCount >= requireNum ")

                    if (CompPieceObj[tostring(idArr[i])] == nil and CanCompPiece(idArr[i]) == true) then
                        CompPieceObj[tostring(idArr[i])] = 1
                        table.insert(CompPieceArr, tostring(idArr[i]))

                        insertFlag = true
                    end

                end


            --有碎片消耗
            elseif (initFlag ~= true and CompPieceObj[tostring(idArr[i])] ~= nil) then
                XCLOG("_____111111111111111")

                CompPieceObj[tostring(idArr[i])] = nil
                local len2 = #CompPieceArr
                XCLOG("len2 :  " .. len2)
                for j=1, len2 do
                    if (CompPieceArr[j] == tostring(idArr[i])) then
                        table.remove(CompPieceArr, j)
                        break
                    end
                end

            end
            XCLOG("______3333333333333333")

        end

        XCLOG("=============== ")

    end

    return insertFlag
end


--获取item_base中的数据
function GetItemBaseById(id)
    XCLOG("GetItemBaseById  id : " .. id)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    XCLOG("GetItemBaseById  jsonStr:[" .. tostring(jsonStr) .. "]")
    return json4lua_decode( jsonStr )
end

--获取 datacenter中的数据
function GetDataCenterMember(url, id, member)
    if (member ~= nil) then
        member = "&&" .. member
    else
        member = ""
    end

    XCLOG("ObjectString :  " .. (url .. "&&" .. id .. member))

    local jsonStr = DataCenterGetUserArchiveObjectString(url .. "&&" .. id .. member)
    XCLOG("GetItemBaseById   jsonStr : " .. tostring(jsonStr))
    if (jsonStr == nil) then
        return nil
    end

    return json4lua_decode( jsonStr )
end

--获取item_shop中的数据
function GetItemShopById(id)
    local data = nil
    local jsonStr = DataCenterGetUserArchiveObjectString("item_shop&&" .. id)
    if (jsonStr ~= nil) then
        data = json4lua_decode( jsonStr )
    end
    return data
end

--获得礼包开启等级
function GetGiftRequireLevel(id)
    XCLOG("GetGiftRequireLevel id >>>>>  " .. id)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_box&&" .. id)

    return json4lua_decode( jsonStr ).requireLevel
end

--获得 item_box 中的数据
function GetItemBoxById(id)
    XCLOG("GetItemBoxById id >>>>>  " .. id)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_box&&" .. id)

    return json4lua_decode( jsonStr )
end

--获取 GlobalSetting 的工具
function GetGlobalSettingByKey(key)
    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    return json4lua_decode( jsonStr )
end

--去商城
function GotoShop(param)

    local windowName = "ShopWindow"

    if (param == 1) then

        windowName = "JuniorMarketWindow"

    else
        if (GoShopItemId ~= nil) then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( GoShopItemId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow")

            GoShopItemId = nil
        end
    end


    OpenWindow(windowName, true)

    JumpFlag = true
end


--获取包 可放容量
function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = nil
    if (jsonStr == nil) then
        bagItems = {}
    else
        bagItems = json4lua_decode( jsonStr )
        if (bagItems == nil) then
            bagItems = {}
        end
    end



    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")

    local bagEquipments = nil
    if (jsonStr == nil) then
        bagEquipments = {}
    else
        bagEquipments = json4lua_decode( jsonStr )
        if (bagEquipments == nil) then
            bagEquipments = {}
        end
    end


    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    local playerInfo = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
    local bagCapacity = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
    local bagAddNumPreLevel = json4lua_decode( jsonStr )

    local bagMaxNum = bagCapacity.value + bagAddNumPreLevel.value * playerInfo.bagLevel
    local bagCurNum = 0
    for key, value in pairs (bagItems) do
        bagCurNum = bagCurNum + 1
    end

    for key, value in pairs (bagEquipments) do

  
        if (value.ownerId == 0) then

            bagCurNum = bagCurNum + 1
        end
    end

    local canPushNum = bagMaxNum - bagCurNum
    return canPushNum
end

--获取需求的钥匙 (宝箱找钥匙)
function GetNeedKey(itemId)
    XCLOG("GetNeedKey  itemId >>> " .. itemId)

    local json = DataCenterGetUserArchiveObjectString("item_box&&" .. itemId)
    local box = json4lua_decode(json)
    XCLOG("GetNeedKey box json >>>> " .. json)
    return box.requireKey
end


--通过itemId 找 数据库id
function GetBagArchiveId(keyId)

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local userItem = nil
    if (json == nil) then
        userItem = {}
    else
        userItem = json4lua_decode(json)
        for key, value in pairs(userItem) do
            if (value.itemId == keyId) then
                return key
            end
        end
    end


    return nil
end

--获得可开启的宝箱id （钥匙找宝箱）
function GetNeedBox(keyId)
    local len = #AllItemBoxKeys
    local jsonStr = nil
    local tempBox = nil
    for i=1, len do
        jsonStr = DataCenterGetUserArchiveObjectString("item_box&&" .. AllItemBoxKeys[i])
        tempBox = json4lua_decode(jsonStr)
        if (tempBox.requireKey ~= nil and tempBox.requireKey == tonumber(keyId)) then

            return tempBox.id
        end
    end

    return nil
end

--同 showFlotMessage
function ShowFloatMessageOnHomeWindow( contentInfo , duration )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end

--颜色飘字 
function ShowColorFloatMsg(contentInfo , duration)
    XCLOG(" in  ShowColorFloatMsg")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_COLOR_FLOAT_MESSAGE, bis, "MessageLayer")
end


--批量使用  划块移动
function OnSlideSpeedValueSlider(button, value, startX)
    XCLOG("value ... " .. value)
    XCLOG("startX ... " .. startX)
    startX = startX - 22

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

--刷新批量使用
function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)

    local curW = value - SlideStripCX
    CurUseNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    UseNum:setText(CurUseNum)


    SlideItemX = value
end

--点击使用按钮
function UseStart()
    MainWindow:setEnable(true)

    if (PieceBagFlag == true) then

        local DataTable = {}
        DataTable[1] = "Card.composePiece"
        DataTable[2] = {LastCardPieceArchiveId, CurUseNum}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticHeroEnd", 1)

    else

        local DataTable = {}
        DataTable[1] = "Item.openBox"
        DataTable[2] = {CurSendBoxArchiveId, CurUseNum}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onUseItemClickEnd", 1)

    end

end

--取消使用
function UseCancel()
    CheckUseNumView:setHide(true)
end

--点击查看按钮
function OnLookBtnClick()

    local archiveData = UserGemData[SelectedItem.archiveId]

    local json = DataCenterGetUserArchiveObjectString("card_piece&&" .. archiveData.itemId)
    local itemPieceBaseData = json4lua_decode(json)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(  itemPieceBaseData.cardId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroBookDetailInfoWindow")

    OpenWindow("HeroBookDetailInfoWindow")

end


--批量使用  到最大数量
function GoToMaxNum()

    UpdateSpeedValue(SlideStripMaxX)
end


--发送背包红点
function SendBagNewPoint()
    if (thisGroup:isHide() == false) then
        return
    end

    local count = 0

    count = count + #NewItemsArr
    XCLOG("SendBagNewPoint  count1: " .. tostring(count))

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(HOME_BUTTON_BAG)
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )

end

--刷新碎片按钮红点
function RefreshPieceBtnNewPoint()

    local pointNum = #CompPieceArr
    ChangeRedPointNumByViewId(PieceNewPointViewId, OpenBoxCount)


    local bos = ByteArrayOutputStream()
    bos:writeInt( pointNum )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_FREE_PIECE_ACTIONS, bis, "Dock", true)
  
    local bos2 = ByteArrayOutputStream()
    bos2:writeInt( pointNum )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_FREE_PIECE_ACTIONS, bis2, "HeroManagerWindow", true)
    
end


--  判断是否可以合成武侠
function CanCompPiece(archiveId)

    if (CanBreakPiece(archiveId) == true and IsHasThisCard(archiveId) == true) then
        XCLOG( "CanCompPiece  false")
        return false
    end

    XCLOG( "CanCompPiece  true")
    return true
end

--判断是否可以炼化
function CanBreakPiece(archiveId)
    XCLOG(" in CanBreakPiece")
    local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
    XCLOG("itemId : " .. itemId)

    local cardId = GetDataCenterInfoTool("card_piece", itemId .. "&&cardId")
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


--判断是否有此武侠
function IsHasThisCard(archiveId)
    XCLOG(" in IsHasThisCard")
    local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
    XCLOG("itemId : " .. itemId)
    local cardId = GetDataCenterInfoTool("card_piece", itemId .. "&&cardId")
    local canChooseMore = GetDataFromDataCenterByKey("card_piece&&" .. itemId .. "&&canChooseMore")
    XCLOG("cardId : " .. cardId)
    local cid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")
    if tonumber(canChooseMore) == 1 then
        return false
    end
    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local allCardKey = json4lua_decode(json)
    XCLOG("allCardKey " .. json4lua_encode(allCardKey))
    local tmpCardId = nil
    local tmpCid = nil
    local len = #allCardKey
    for i=1, len do
        tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", allCardKey[i] .. "&&cardId")
        if (tmpCardId ~= nil) then
            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
            if (tmpCid == cid) then
                XCLOG("IsHasThisCard   return true")
                return true
            end
        end
    end
    XCLOG("cardId : " .. cardId)
    XCLOG("IsHasThisCard   return false")
    return false
end

--获取碎片的cid
function GetCidByCardPieceId(archiveId)

    local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId .. "&&itemId")
    XCLOG("itemId : " .. itemId)

    local cardId = GetDataCenterInfoTool("card_piece", itemId .. "&&cardId")
    XCLOG("cardId : " .. cardId)

    local cid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")

    return cid
end


FirstBagIndex = nil
--刷新window （一般使用 或 出售时调用）
function RefreshWindowByItem(item)

    XCLOG("CurListDataArr :  " .. tostring(json4lua_encode(CurListDataArr)))

    local len = #CurListDataArr
    for i=1, len do

        if json4lua_encode(CurListDataArr[i]) == json4lua_encode(item) then

            FirstBagIndex = i
            break
        end
    end

    XCLOG("RefreshWindowByItem  FirstBagIndex : " .. tostring(FirstBagIndex))

    FirstBagKey = nil

    AddItemsToList()
    InitSelectView()
    OnItemClicked()

    CheckUseNumView:setHide(true)

end


--发送 技能残页数量变化了 给 升级技能面板
function SendSkillItemArr(arr)

    local bos = ByteArrayOutputStream()

    local len = #arr
    bos:writeInt(len)
    for i=1, len do

        bos:writeUTF8( arr[i] )
    end

    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_SKILL_ITEM, bis, "SkillUpgradeWindow", true)

end

--发送 材料数量变化了 给 装备界面
function SendMaterialArr(arr)

    local bos = ByteArrayOutputStream()

    local len = #arr
    bos:writeInt(len)
    for i=1, len do

        bos:writeUTF8( arr[i] )
    end

    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_MATERIAL_ITEM, bis, "EquipmentWindow", true)

end

--发送 附灵数量变化了 给 装备界面
function SendMagicArr(arr)

    local bos = ByteArrayOutputStream()

    local len = #arr
    bos:writeInt(len)
    for i=1, len do

        bos:writeUTF8( arr[i] )
    end

    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_MAGIC_ITEM, bis, "EquipmentWindow", true)

end

--发送 宝石数量变化了 给 装备界面
function SendGemArr(arr)

    local bos = ByteArrayOutputStream()

    local len = #arr
    bos:writeInt(len)
    for i=1, len do

        bos:writeUTF8( arr[i] )
    end

    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_GEM_ITEM, bis, "EquipmentWindow", true)


end

--发送 武侠碎片变化了 给 GameFunctionRemind
function SendCardPieceArr(arr)

    local dataStr = tostring(json4lua_encode(arr))
    XCLOG("SendCardPieceArr   dataStr : " .. dataStr)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(arr) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CARD_PIECE_ITEM, bis, "GameFunctionRemind", true)

end


--显示宝物tip
function CheckShowTrumpTip(rewardsStr)
    local level = PlayerInfoData.level
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump");
    local tmpInfo = json4lua_decode( json )
    if level >= tmpInfo.value then
        return
    end
    local tmpFlag = false
    local tmpType = nil
    local rewardsData = json4lua_decode(rewardsStr)
    for key, value in pairs(rewardsData) do
        tmpType = GetDataCenterInfoTool("item_base", key .. "&&type")
        if (tmpType == kItemTypeEquip2) then
            tmpFlag = true
            break
        end
    end
    if (tmpFlag == false) then
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BagWindow" )
    bos:writeInt( EVENT_SHOW_USE_TRUMP_TIP )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOWREWARDS_CALLBACK_GROUP, bis, "ShowRewardsWindow" , true)
end


--显示 使用宝物tip
function ShowUseTrumpTip()

    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump");
    local tmpInfo = json4lua_decode( json )
    local needLevel = tmpInfo.value

    ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_BagWindow&&getEquip2Tip", 1, needLevel), nil, nil, nil, nil, false)

end


--获取已有的cid
function GetHasCidsData()

    local data = {}
    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local allCardKey = json4lua_decode(json)


    local tmpCardId = nil
    local tmpCid = nil
    local len = #allCardKey
    for i=1, len do
        tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", allCardKey[i] .. "&&cardId")
        if (tmpCardId ~= nil) then
            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
            data[tmpCid] =1
        end

    end

    return data
end



OPEN_WINDOW_UPGRADE_HERO = 1
OPEN_WINDOW_UPGRADE_SKILL = 2
OPEN_WINDOW_SOUL_STONE = 3
OPEN_WINDOW_EQUIPMENT = 4
OPEN_WINDOW_EQUIPMENT_GEM = 5
OPEN_WINDOW_PVP = 6
OPEN_WINDOW_ACTIVITY = 7
OPEN_WINDOW_PU_TONG_GUAN_QIA = 8
OPEN_WINDOW_JING_DIAN_GUAN_QIA = 9
OPEN_WINDOW_HUO_DONG_GUAN_QIA = 10
OPEN_WINDOW_MEI_ZHOU_GUAN_QIA = 11
OPEN_WINDOW_SWALLOW_HERO = 12
OPEN_WINDOW_CALL_HERO = 13
OPEN_WINDOW_SHOP = 14
OPEN_WINDOW_JUNIOR_MARKET = 15
OPEN_WINDOW_PIECE_SHOP = 16
OPEN_WINDOW_EDIT_TEAM = 17
OPEN_WINDOW_CHANGE_HERO_TYPE = 18
OPEN_WINDOW_RECHARGE = 19
OPEN_WINDOW_TRAINING = 20
OPEN_WINDOW_BREAKTHROUGH = 21
OPEN_WINDOW_CHANGE_NAME = 22
OPEN_WINDOW_LEITAI = 23
--跳转window
function JumpWindow(openWindowType)


    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )


    local openWindowName = ""
    --升星进阶
    if (openWindowType == OPEN_WINDOW_UPGRADE_HERO) then

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "UpgradeHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        openWindowName = "AllHerosWindow"


    --升级技能
    elseif (openWindowType == OPEN_WINDOW_UPGRADE_SKILL) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&upgradeSkillLock", 1, tmpInfo.value), 2 )
            return
        end

        openWindowName = "SkillUpgradeWindow"


    --魂石修炼
    elseif (openWindowType == OPEN_WINDOW_SOUL_STONE) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBuySprit");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&soulStoneLock", 1, tmpInfo.value), 2 )
            return
        end

        openWindowName = "SoulStoneHeroWindow"


    --装备
    elseif (openWindowType == OPEN_WINDOW_EQUIPMENT) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_BagWindow&&equipLimitTip", 1, tonumber(tmpInfo.value)), 1 )
            return
        end

        openWindowName = "EquipmentWindow"


    --宝石
    elseif (openWindowType == OPEN_WINDOW_EQUIPMENT_GEM) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_BagWindow&&inlayGemLimitTip", 1, tonumber(tmpInfo.value)), 1 )
            return
        end

        sendEvent( EVENT_JUMP_TO_EQUIP_GEM, nil, "EquipmentWindow")
        openWindowName = "EquipmentWindow"


    --比武大会
    elseif (openWindowType == OPEN_WINDOW_PVP) then

        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, tmpInfo.value ), 2)
            return
        end

            -- local bos = ByteArrayOutputStream()
            -- bos:writeUTF8( "Arena" )
            -- bos:writeBool(true)
            -- bos:writeBool(true)
            -- local bis = OutputStreamToInputStream( bos )
            -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

            -- local bos = ByteArrayOutputStream()
            -- bos:writeUTF8( "TaskWindow" )
            -- local bis = OutputStreamToInputStream( bos )
            -- sendEvent( EVENT_RECORD_LAST_WINDOW, bis, "Arena")
            -- return

            openWindowName = "Arena"

    --奇遇
    elseif (openWindowType == OPEN_WINDOW_ACTIVITY) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_Dock&&activitysLevelLock", 1, tmpInfo.value ), 1)
            return
        end

        openWindowName = "ActivitysWindow"


    --普通关卡
    elseif (openWindowType == OPEN_WINDOW_PU_TONG_GUAN_QIA) then

        openWindowName = "BattleMainWindow"


    --经典战役
    elseif (openWindowType == OPEN_WINDOW_JING_DIAN_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end

        openWindowName = "WeeklyActivityBattleWindow"


    --活动关卡
    elseif (openWindowType == OPEN_WINDOW_HUO_DONG_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end

        openWindowName = "EliteBattleWindow"


    --每周活动关卡
    elseif (openWindowType == OPEN_WINDOW_MEI_ZHOU_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&weeklyActivityLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end


        openWindowName = "WeeklyActivityBattleWindow"


    --吞噬
    elseif (openWindowType == OPEN_WINDOW_SWALLOW_HERO) then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "SwallowHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        openWindowName = "AllHerosWindow"

    --召唤武侠
    elseif (openWindowType == OPEN_WINDOW_CALL_HERO) then

        openWindowName = "CallHeroWindow"


    --商城
    elseif (openWindowType == OPEN_WINDOW_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if false and level<tmpInfo.value then

            --ShowFloatMessage( "商城功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
            --return
        end

        openWindowName = "ShopWindow"

    --神秘商店
    elseif (openWindowType == OPEN_WINDOW_JUNIOR_MARKET) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_BagWindow&&shop2LimitTip", 1, tmpInfo.value), 1 )
            return
        end

        local CurrentTime = DataCenterGetServerTime()
        local jsonStr   = DataCenterGetUserArchiveObjectString("UserArchive&&item_shop")

        local itemShopData = nil
        if jsonStr~=nil then
            itemShopData = json4lua_decode( jsonStr )
        else
            local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up")
            ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", nil, "", false)
            return
        end
        LastRefreshTime = itemShopData.refreshTime
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&mysteryShopExistTime" )
        local info = json4lua_decode( json )
        RefreshGap = info.value

        XCLOG("CurrentTime ..... " .. tostring(CurrentTime))
        XCLOG("LastRefreshTime ..... " .. tostring(LastRefreshTime))
        XCLOG("RefreshGap ..... " .. tostring(RefreshGap))

        if (CurrentTime-LastRefreshTime)>RefreshGap then
            local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up")
            ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", nil, "", false)
            return
        end
        openWindowName = "JuniorMarketWindow"

    --炼化神殿
    elseif (openWindowType == OPEN_WINDOW_PIECE_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_BagWindow&&pieceShopTip", 1, tonumber(tmpInfo.value)), 1 )
            return
        end

        openWindowName = "PieceShopWindow"

    --编辑队伍
    elseif (openWindowType == OPEN_WINDOW_EDIT_TEAM) then
        openWindowName = "EditTeamWindow"

    --重置类型
    elseif (openWindowType == OPEN_WINDOW_CHANGE_HERO_TYPE) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelResetProfession");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_HeroManagerWindow&&changeTypeLock", 1, tmpInfo.value), 2 )
            return
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "ChangeHeroTypeWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        openWindowName = "AllHerosWindow"

    --充值
    elseif (openWindowType == OPEN_WINDOW_RECHARGE) then
        openWindowName = "RechargeWindow"

    --武侠培养
    elseif (openWindowType == OPEN_WINDOW_TRAINING) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTraining");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_HeroManagerWindow&&trainingLock", 1, tmpInfo.value), 2 )
            return
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroTrainingWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        openWindowName = "AllHerosWindow"

    --武侠突破
    elseif (openWindowType == OPEN_WINDOW_BREAKTHROUGH) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBreakthrough");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_HeroManagerWindow&&breakThroughLock", 1, tmpInfo.value), 2 )
            return
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroBreakthroughWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        openWindowName = "AllHerosWindow"

    --改名面板
    elseif (openWindowType == OPEN_WINDOW_CHANGE_NAME) then

        openWindowName = "ChangeNameWindow"

    elseif (openWindowType == OPEN_WINDOW_LEITAI) then
        openWindowName = "RingFightingWindow"
    end


    if (openWindowName ~= "") then

        OpenWindow(openWindowName)
    end


end



function OpenWindow(windowName, blackFlag)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(  windowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end


-- *************************************************
-- onEvent Functions
-- *************************************************


































