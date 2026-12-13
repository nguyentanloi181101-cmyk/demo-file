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

SELECTFORITEM_1          = 1
SELECTFORITEM_2          = 2
SELECTFORITEM_3          = 3
SELECTFORITEM_4          = 4
SELECTFORITEM_5          = 5
SELECTFORITEM_6          = 6
SELECTFORITEM_7          = 7
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

SHOP_TAB_ITEM =         1
SHOP_TAB_GIFT =         2

ITEM_MARK_TYPE_TE =     1
ITEM_MARK_TYPE_XIN =    2
ITEM_MARK_TYPE_XIAN =   3
COLOR_PURPLE =          3


local channelId = ""
local subChannelID = ""

EQUIP_BASE_URL = "png/item/equip/"
GEM_BASE_URL = "png/item/gem/"
POTION_BASE_URL = "png/item/potion/"
GIFT_BASE_URL = "png/item/gift/"
MATERIAL_BASE_URL = "png/item/material/"

EFFECT_TYPE_SELECTED = "UI-XZ"
EFFECT_TYPE_REFINING = "UI-lianhua01"
EFFECT_TYPE_BA_GUA = "UI-bagua5"
EFFECT_TYPE_LIAN_HUA = "UI-lianhuaxg"
EFFECT_TYPE_LIAN_HUA_LU = "UI-lianhualu"
EFFECT_TYPE_LIAN_HUA_BTN = "UI-lianhualu1"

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


CurRefiningCard = {}
CurRefiningCardPiece = {}

CurRefiningData = {}

CurRenascenceData = {}
CurCustomRewards2 = {}
CurLingShouRewards= {}

RescenceCost = nil


starImageUrls = {}
starImageUrls[1] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[2] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[3] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[4] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[5] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"

starImageUrls[6] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[7] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[8] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[9] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[10] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"

starImageUrls[11] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[12] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[13] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[14] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[15] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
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
	-- RegistRareItemRefreshTimer()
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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    InitView()
    CheckShowLingShouBtn()
    StartLevelGuideMode()
    ShowScrollingTip(GetMultiLang("ml_ScrollingTipLabel&&piece_shop"),SCROLLING_TIP_WINDOW)
    if IsCleanEquip2 == true then
        CleanEquip2View()
    end
    IsCleanEquip2 = true
    --InitializationForAppStoreReview()

    -- Addeffect(EffectView, "baowuchongsheng", 1, "addHeroEffect", "AAAA", nil, 318, 400, 1)
    -- EffectView:setHide(false)
end

-- function AAAA()
--     EffectView:setHide(true)
--     MainWindow:setEnable(true)
-- end

function InitializationForAppStoreReview()
    if GetIsForAppStoreReview() == true then
        MainWindow_RightPart_SoulShopBtn:setHide(true)
        MainWindow_RightPart3_EssenceShopBtn:setHide(true)
    end
end

function onHide()
    if (SendBagPointFlag == true) then
        sendEvent(EVENT_INIT_COMP_PIECE_NEW_POINT, nil, "BagWindow", true)
    end
    MainWindow_ShadeView:setHide(true)
    SendBagPointFlag = false
    OnDeleteBtnClick2()
end

function onLoad()
    channelId = getChannel()
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	GeneralInitialization()
    ActionParserInitialization()
    InitRuleView()
    InitBVRebornRuleView()
    InitBVDecomposeRuleView()
    InitLingShouRuleView()
    SelectItemForTouch(SELECTFORITEM_1)
end

function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end

    local LeftPositionXOnHide = 0 - sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnShowEnd()

end


RewardViewOldY = 0
RewardBgOldH = 0
RewardBgOldW = 0
function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()


    thisGroup:RetainImage(starImageUrls[1])
    thisGroup:RetainImage(starImageUrls[6])
    thisGroup:RetainImage(starImageUrls[11])

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    EffectView = MainWindow_EffectView

    RewardView = MainWindow_RightPart_RewardView
    RewardView2 = MainWindow_RightPart2_RenasceneResultView
    RewardBg = MainWindow_RightPart_RewardView_RewardBg
    RewardListView = MainWindow_RightPart_RewardView_RewardListView
    RescenceView = MainWindow_RightPart2_RenasceneResultView_ExchangeResultView
    RewardView5   = MainWindow_RightPart5_RenasceneResultView
    RescenceView5 = MainWindow_RightPart5_RenasceneResultView_ExchangeResultView

    RescenceViewEquip2Reborn = MainWindow_RightPart6_RenasceneResultView_ExchangeResultView
    RewardViewEquip2Reborn = MainWindow_RightPart6_RenasceneResultView

    RescenceViewEquip2Decompose = MainWindow_RightPart7_RenasceneResultView_ExchangeResultView
    RewardViewEquip2Decompose = MainWindow_RightPart7_RenasceneResultView

    CurSoulNumLabel = MainWindow_RightPart_HeroSoulLabel
    SoulShopBtnEffectView = MainWindow_RightPart_SoulShopBtnEffectView
    SoulShopBtnEffectView2 = MainWindow_RightPart3_EssenceShopBtnEffectView
    SoulShopBtnEffectView3 = MainWindow_RightPart4_EssenceShopBtnEffectView

    RewardViewOldY = RewardView:getY()

    RewardBgOldH = RewardBg:getHeight()
    RewardBgOldW = RewardBg:getWidth()

    --武侠炼化
    RefiningContainers = {}
    RefiningContainers[1] = MainWindow_RightPart_ItemStageView1_Container
    RefiningContainers[2] = MainWindow_RightPart_ItemStageView2_Container
    RefiningContainers[3] = MainWindow_RightPart_ItemStageView3_Container
    RefiningContainers[4] = MainWindow_RightPart_ItemStageView4_Container
    RefiningContainers[5] = MainWindow_RightPart_ItemStageView5_Container
    RefiningContainers[6] = MainWindow_RightPart_ItemStageView6_Container

    CloseViews = {}
    CloseViews[1] = MainWindow_RightPart_CloseView1
    CloseViews[2] = MainWindow_RightPart_CloseView2
    CloseViews[3] = MainWindow_RightPart_CloseView3
    CloseViews[4] = MainWindow_RightPart_CloseView4
    CloseViews[5] = MainWindow_RightPart_CloseView5
    CloseViews[6] = MainWindow_RightPart_CloseView6

    --宝物炼化
    Equip2Containers = {}
    Equip2Containers[1] = MainWindow_RightPart3_ItemStageView1_Container
    Equip2Containers[2] = MainWindow_RightPart3_ItemStageView2_Container
    Equip2Containers[3] = MainWindow_RightPart3_ItemStageView3_Container
    Equip2Containers[4] = MainWindow_RightPart3_ItemStageView4_Container
    Equip2Containers[5] = MainWindow_RightPart3_ItemStageView5_Container
    Equip2Containers[6] = MainWindow_RightPart3_ItemStageView6_Container

    Equip2CloseViews = {}
    Equip2CloseViews[1] = MainWindow_RightPart3_CloseView1
    Equip2CloseViews[2] = MainWindow_RightPart3_CloseView2
    Equip2CloseViews[3] = MainWindow_RightPart3_CloseView3
    Equip2CloseViews[4] = MainWindow_RightPart3_CloseView4
    Equip2CloseViews[5] = MainWindow_RightPart3_CloseView5
    Equip2CloseViews[6] = MainWindow_RightPart3_CloseView6

    --灵兽炼化
    AnimalContainers = {}
    AnimalContainers[1] = MainWindow_RightPart4_ItemStageView1_Container
    AnimalContainers[2] = MainWindow_RightPart4_ItemStageView2_Container
    AnimalContainers[3] = MainWindow_RightPart4_ItemStageView3_Container
    AnimalContainers[4] = MainWindow_RightPart4_ItemStageView4_Container
    AnimalContainers[5] = MainWindow_RightPart4_ItemStageView5_Container
    AnimalContainers[6] = MainWindow_RightPart4_ItemStageView6_Container
    --灵兽重生
    AnimalContainers[7] = MainWindow_RightPart5_ItemStageView_Container

    AnimalCloseViews = {}
    AnimalCloseViews[1] = MainWindow_RightPart4_CloseView1
    AnimalCloseViews[2] = MainWindow_RightPart4_CloseView2
    AnimalCloseViews[3] = MainWindow_RightPart4_CloseView3
    AnimalCloseViews[4] = MainWindow_RightPart4_CloseView4
    AnimalCloseViews[5] = MainWindow_RightPart4_CloseView5
    AnimalCloseViews[6] = MainWindow_RightPart4_CloseView6

    AnimalCloseViews[7] = MainWindow_RightPart5_CloseView

    TopScrollUpBtnTable    = {}
    TopScrollUpBtnTable[1] = MainWindow_BtnView_UpButton1
    TopScrollUpBtnTable[2] = MainWindow_BtnView_UpButton2
    TopScrollUpBtnTable[3] = MainWindow_BtnView_UpButton3

    TopScrollDownBtnTable    = {}
    TopScrollDownBtnTable[1] = MainWindow_BtnView_DownButton1
    TopScrollDownBtnTable[2] = MainWindow_BtnView_DownButton2
    TopScrollDownBtnTable[3] = MainWindow_BtnView_DownButton3

    TopPartView = MainWindow_TopPart
    TopPartView:setSize(TopPartView:getWidth(), TopPartView:getHeight())

    Addeffect(SoulShopBtnEffectView, EFFECT_TYPE_LIAN_HUA_BTN, -1, "addHeroEffect", nil, nil, 2, 2, 1)
    Addeffect(SoulShopBtnEffectView2, EFFECT_TYPE_LIAN_HUA_BTN, -1, "addHeroEffect", nil, nil, 2, 2, 1)
    Addeffect(SoulShopBtnEffectView3, EFFECT_TYPE_LIAN_HUA_BTN, -1, "addHeroEffect", nil, nil, 2, 2, 1)
    EffectView:setHide(true)

    InitXmlAllText()
    TimerInitialization()
    InitBottomScrollButtonTimer()

    -- if subChannelID == SUBCHANNEL_APP_MKH1 or subChannelID == SUBCHANNEL_ANDROID_MKH1
	-- if channelId == CHANNEL_APP_YN3 or channelId == CHANNEL_ANDROID_YN3 or channelId == CHANNEL_GOOGLE_ANDROID_YN3 then
    --     MainWindow_TopPart_item6:setHide(true)
    --     MainWindow_TopPart_item7:setHide(true)
    -- else
        MainWindow_TopPart_item6:setHide(false)
        MainWindow_TopPart_item7:setHide(false)
	-- end

    
end

function InitXmlAllText(  )
    MainWindow_RightPart_RewardView_Title:setText(GetMultiLang("ml_PieceShopWindow&&refiningCanGet"))
    MainWindow_RightPart_RefiningBtnLabel:setText(GetMultiLang("ml_PieceShopWindow&&refining"))

    MainWindow_RightPart2_RenasceneResultView_Title:setText(GetMultiLang("ml_PieceShopWindow&&resetGot"))
    MainWindow_RightPart2_DescriptionInfo:setText(GetMultiLang("ml_PieceShopWindow&&reset2"))

    MainWindow_RightPart3_RefiningBtnLabel:setText(GetMultiLang("ml_PieceShopWindow&&refining"))
    MainWindow_RightPart4_RefiningBtnLabel:setText(GetMultiLang("ml_PieceShopWindow&&refining"))
    MainWindow_RightPart5_DescriptionInfo:setText(GetMultiLang("ml_PieceShopWindow&&reset2"))
    MainWindow_RightPart5_RenasceneResultView_Title:setText(GetMultiLang("ml_PieceShopWindow&&resetGot"))

    MainWindow_TopPart_item1_itemLabel:setText(GetMultiLang("ml_PieceShopWindow&&wuXiaLianHua"))
    MainWindow_TopPart_item2_itemLabel:setText(GetMultiLang("ml_PieceShopWindow&&wuXiaChongSheng"))
    MainWindow_TopPart_item3_itemLabel:setText(GetMultiLang("ml_PieceShopWindow&&baoWuLianHua"))
    MainWindow_TopPart_item4_itemLabel:setText(GetMultiLang("ml_LingShouWindow&&lingShouLianHua"))
    MainWindow_TopPart_item5_itemLabel:setText(GetMultiLang("ml_LingShouWindow&&lingShouChongSheng"))

    MainWindow_RightPart6_RenasceneResultView_Title:setText(GetMultiLang("ml_PieceShopWindow&&resetGot"))
    MainWindow_RightPart6_DescriptionInfo:setText("Trùng Sinh")

    MainWindow_RightPart7_RenasceneResultView_Title:setText("Phân giải nhận")
    MainWindow_RightPart7_DescriptionInfo:setText("Phân Giải")

    MainWindow_TopPart_item6_itemLabel:setText("Trùng Sinh BV")
    MainWindow_TopPart_item7_itemLabel:setText("Phân Giải BV")
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


LastWindowName = nil
function onEvent(msgid, is)
    if msgid == EVENT_SEND_HEROID then
        TargetHeroId = is:readUTF8()
        XCLOG("PIECE SHOP AAA TargetHeroId...:" .. TargetHeroId)
        UpdatePricesLabel(TargetHeroId)
        SetCardData(TargetHeroId)
        if LastSelectIndex == 7 then
            ShowRenasceneResultView()
            RefreshRenasceneResultView()
        else
            RefreshRewardView()
        end
    elseif msgid == EVENT_SEND_CARD_PIECE_ID then
        TargetPieceId = is:readUTF8()
        TargetPieceCount = is:readInt()
        SetCardPieceData(TargetPieceId, TargetPieceCount)
        RefreshRewardView()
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
    elseif msgid == EVENT_SHOW_SOUL_BUTTON_EFFECT then
        XCLOG("EVENT_SHOW_SOUL_BUTTON_EFFECT")
        --显示炉子特效
        local value = is:readInt()
        ShowSoulShopBtnEffectView(value)
    elseif msgid == EVENT_SEND_EQUIP2_PIECE_ID then
        local pieceId = is:readUTF8()
        local pieceCount = is:readInt()
        XCLOG("EVENT_SEND_EQUIP2_PIECE_ID LastSelectEquip2 .... " .. LastSelectEquip2)
        for k,v in pairs(CurAddedEquip2Table) do
            XCLOG("EVENT_SEND_EQUIP2_PIECE_ID K ....." .. k)
            if v.itemId == pieceId then
                v.count = v.count + pieceCount
                SetEquip2Data(k)
                GetEquip2Reward()
                do return end
            end
        end
        CurAddedEquip2Table[LastSelectEquip2] = {}
        CurAddedEquip2Table[LastSelectEquip2].dbId = nil
        CurAddedEquip2Table[LastSelectEquip2].itemId = pieceId
        CurAddedEquip2Table[LastSelectEquip2].count = pieceCount
        SetEquip2Data(LastSelectEquip2)
        GetEquip2Reward()
    elseif msgid == EVENT_SEND_EQUIP2_DBID then
        local dbid = is:readInt()
        XCLOG("dbId:"..dbid)
        local selectedEquip2 = GetDataFromDataCenterByKey("UserArchive&&user_equipment2&&"..dbid.."&&itemId")
        CurAddedEquip2Table[LastSelectEquip2] = {}
        CurAddedEquip2Table[LastSelectEquip2].dbId = dbid
        CurAddedEquip2Table[LastSelectEquip2].itemId = selectedEquip2
        CurAddedEquip2Table[LastSelectEquip2].count = 1
        XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
        SetEquip2Data(LastSelectEquip2)
        GetEquip2Reward()
    elseif msgid == EVENT_SEND_LINGSHOU_DBID then
        local showType = is:readInt()
        local dbid = is:readInt()
        XCLOG("dbId:"..dbid)
        local selectedLingShou = GetDataFromDataCenterByKey("UserArchive&&user_lingshou&&"..dbid.."&&itemId")
        if showType == TYPE_REFINE then 
            CurAddedLingShouTable[LastSelectLingShou] = {}
            CurAddedLingShouTable[LastSelectLingShou].dbId = dbid
            CurAddedLingShouTable[LastSelectLingShou].itemId = selectedLingShou
            CurAddedLingShouTable[LastSelectLingShou].count = 1    
            XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
            SetLingShouData(LastSelectLingShou)      
            GetLingShouReward()
        elseif showType == TYPE_RENASCENE then
            CurRenasceneTable.dbId = dbid
            CurRenasceneTable.itemId = selectedLingShou
            CurRenasceneTable.count = 1 
            SetLingShouData(LastSelectLingShou)  
            ShowLingShouRenasceneView()
            RefreshLingShouRenasceneView()
            UpdateLingShouPricesLabel()
        end
    elseif msgid == EVENT_SEND_LINGSHOU_PIECE_DBID then
        local dbid = is:readUTF8()
        local count = is:readInt()
        XCLOG("dbId...:"..dbid)
        XCLOG("count....:"..count)
        local selectedLingShou = GetDataFromDataCenterByKey("UserArchive&&user_gem&&"..dbid.."&&itemId")  
        for k,v in pairs(CurAddedLingShouTable) do
            XCLOG("EVENT_SEND_LINGSHOU_PIECE_DBID K ....." .. k)
            if v.itemId == selectedLingShou then
                v.count = v.count + count
                SetLingShouData(k)      
                GetLingShouReward()
                do return end
            end
        end             
        CurAddedLingShouTable[LastSelectLingShou] = {}
        CurAddedLingShouTable[LastSelectLingShou].dbId = nil
        CurAddedLingShouTable[LastSelectLingShou].itemId = selectedLingShou
        CurAddedLingShouTable[LastSelectLingShou].count = count    
        XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedLingShouTable))
        SetLingShouData(LastSelectLingShou)      
        GetLingShouReward()

    elseif msgid == EVENT_EQUIP2_DBID_IS_COMING then
        local equip2ArchiveId = is:readInt()
        XCLOG("PIECE SHOP AAA EVENT_EQUIP2_DBID_IS_COMING ...equip2ArchiveId:" .. tostring(equip2ArchiveId))
        if (MainWindow_RightPart6:isHide() == true and MainWindow_RightPart7:isHide() == false) then -- decompose
            UpdateEquip2DecomposeUI(equip2ArchiveId)
        elseif (MainWindow_RightPart6:isHide() == false and MainWindow_RightPart7:isHide() == true) then -- reborn
            UpdateEquip2RebornUI(equip2ArchiveId)
        end
    end
end


--放入武侠
function SetCardData(key)

    local data = {}
    data.type = REFINING_TYPE_CARD
    data.id = key

    if LastSelectIndex == 7 then
        XCLOG("进入重生模式。。。。。。")
        CurRenascenceData = data
        MainWindow_RightPart2_CloseView:setHide(false)
    else
        CurRefiningData[tostring(LastSelectIndex)] = data
        CloseViews[LastSelectIndex]:setHide(false)
    end 
    

    AddOneRefiningHero(key)

end

--将碎片数据插到CurRefiningData里
--关闭按钮打开
--显示碎片
function SetCardPieceData(key, count)
    local data = {}
    data.type = REFINING_TYPE_PIECE
    data.id = key
    data.count = count

    for k,v in pairs(CurRefiningData) do
        if v.id == key then
            v.count = v.count + count
            AddOneRefiningCardPiece(key, v.count, tonumber(k))
            do return end
        end
    end
    CurRefiningData[tostring(LastSelectIndex)] = data
    CloseViews[LastSelectIndex]:setHide(false)
    AddOneRefiningCardPiece(key, count, LastSelectIndex)
end

--刷新奖励 
function RefreshRewardView()

    RewardView:setHide(false)

    RewardListView:deleteAllSubView()

    local rewardListData = GetRewardListData()

    local len = #rewardListData

    if (len == 0) then
        RewardView:setHide(true)
        return
    end

    CurCustomRewards = {}

    for i=1, len do
        if (rewardListData[i].bg ~= nil) then
            AddImageView( RewardListView, "img", 45, (i-1)*50, 44, 44, false, false, false, "png/ui/frames/item_bg.png", true)
        end

        AddImageView( RewardListView, "img", 45, (i-1)*50, 44, 44, false, false, false, rewardListData[i].icon, true)
        AddLabelView( RewardListView, "numberLabel", 100, 15 + (i-1)*50, 40, 22, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, rewardListData[i].name .. " x " .. rewardListData[i].count)

        CurCustomRewards[i] = {}
        CurCustomRewards[i].icon = rewardListData[i].icon
        CurCustomRewards[i].count = rewardListData[i].count
        CurCustomRewards[i].name = rewardListData[i].name
        CurCustomRewards[i].desc = rewardListData[i].desc
    end



    local newH = (len - 1) * 50
    local newY = ((len-1) * 50 / 2)


    RewardBg:setSize(RewardBgOldW, RewardBgOldH + newH)
    RewardView:setY(RewardViewOldY - newY)

end

--获得炼化奖励
--遍历CurRefiningData，在表中查找到相应的应该兑换的武魂数，返回。
function GetRewardListData()

    local cardId = nil
    local cardPieceId = nil
    local tmpSoulNum = 0
    local soulNum = 0

    local tmpArchiveData = {}
    local skillLevel = 0
    local tmpBookNum = 0
    local bookNum = 0

    local tmpCardData = {}
    local xpNum = 0

    local trainExchange = 0
    local tmpTrainNum = 0
    local trainNum = 0

    local tmpBreakThroughNum = 0
    local breakThroughNum = 0

    local cardBreakDownXpMod = GetDataCenterInfoTool("global_setting", "cardBreakDownXpMod&&value")
    local trainItemBreakRate = GetDataCenterInfoTool("global_setting&&trainItemBreakRate", "value")

    for key, value in pairs(CurRefiningData) do

        if (value.type == REFINING_TYPE_CARD) then

            tmpArchiveData = GetDataCenterInfoTool("UserArchive&&user_card", value.id)
            tmpCardData = GetDataCenterInfoTool("card_base", tmpArchiveData.cardId)

            --武魂数
            cardId = tmpArchiveData.cardId
            tmpSoulNum = GetDataCenterInfoTool("card_base", cardId .. "&&soulNum")
            soulNum = soulNum + tmpSoulNum

        elseif (value.type == REFINING_TYPE_PIECE) then

            --武魂数
            cardPieceId = GetDataCenterInfoTool("UserArchive&&user_gem", value.id .. "&&itemId")
            tmpSoulNum = GetDataCenterInfoTool("card_piece", cardPieceId .. "&&changeSoulNum")
            soulNum = soulNum + tmpSoulNum * value.count

        end
    end

    local rewardData = {}

    --武魂奖励
    if (soulNum > 0) then
        local baseItemData = GetItemBaseDataByKey(61)

        local soulData = {}
        soulData.icon = GetItemImageByID(61)
        soulData.name = baseItemData.name
        soulData.count = soulNum
        soulData.desc = baseItemData.desc1

        table.insert(rewardData, soulData)
    end

    return rewardData
end



function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode( json )
    -- PlayerData.vipPoint = 10
end



--初始化view
function InitView()
    XCLOG("TargetHeroId : " .. tostring(TargetHeroId))
    XCLOG("TargetPieceId : " .. tostring(TargetPieceId))
    
    --判断是否由MessageLayer进入。如果不是就清空面板内容
    if (TargetHeroId == nil and TargetPieceId == nil) then
        CurRefiningData = {}
        CleanContainers()
        RewardView:setHide(true)
        --SelectItemForTouch( SELECTFORITEM_1 )
    end
    --刷新武魂值
    RefreshHeroSoulLabel()
    --刷新宝物精华
    RefreshEquip2SoulLabel()
    RefreshLingShouSoulLabel()
end



function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -480, 640, 960, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1.2)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 480 + offY)
    else
        TmpParticle:setPosition(320, 480)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end




function GetItemBaseDataByKey(key)
    XCLOG("key ~~~~ " .. key)

    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode( jsonStr )
end




--点击 炼化的武侠
function OnAddHeroBtnClick(btn)
    XCLOG("添加英雄炼化")
    LastSelectIndex = tonumber(btn:getTag())


    local bos3 = ByteArrayOutputStream()
    bos3:writeUTF8( json4lua_encode(CurRefiningData) )
    local bis3 = OutputStreamToInputStream( bos3 )
    sendEvent( EVENT_SEND_REFINING_DATA, bis3, "AllHerosWindow", true)

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "PieceShopWindow" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_SET_WINDOW_MODE, bis2, "AllHerosWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllHerosWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

--点击炼化
function OnRefiningBtnClick()
    RefiningStart()
end

--炼化特效播完
function RefiningEffectPlayEnd()

    XCLOG(" in RefiningEffectPlayEnd ")
    EffectView:setHide(true)

    CleanContainers()
    RewardView:setHide(true)

    TargetHeroId = nil
    TargetPieceId = nil
    TargetPieceCount = 0

    CurRefiningCardPiece = {}
    CurRefiningCard = {}
    CurRefiningData = {}

    XCLOG(" CurCustomRewards : " .. tostring(json4lua_encode(CurCustomRewards)))

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurCustomRewards) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")
    MainWindow:setEnable(true)

end


CanChangeSoulStoneHeroKey = nil
--开始炼化
function RefiningStart()

    local hasBigStone = false           -- 紫色魂石
    local hasPurpleColor = false        -- 紫色以上武侠或碎片

    BreakHeroArr = {}
    BreakPieceData = {}
    local tmpData = {}
    local tmpFlag = false
    for i=1, 6 do
        XCLOG("炼化奖励："..json4lua_encode(CurRefiningData))
        if (CurRefiningData[tostring(i)] ~= nil) then
            tmpData = CurRefiningData[tostring(i)]
            if (tmpData.type == REFINING_TYPE_CARD) then
                table.insert(BreakHeroArr, tmpData.id)
                tmpFlag = true

                if (GetGemChannels() ~= true and hasBigStone == false) then

                    hasBigStone = CheckHasBigStone(tmpData.id)
                    if (hasBigStone == true) then
                        CanChangeSoulStoneHeroKey = tmpData.id
                    end
                end

                if (hasPurpleColor == false) then
                    if (GetRefiningHeroTalent(tmpData) >= 13) then
                        hasPurpleColor = true
                    end
                end

            elseif (tmpData.type == REFINING_TYPE_PIECE) then

                if (hasPurpleColor == false) then
                    if (GetRefiningPieceColor(tmpData) >= 3) then
                        hasPurpleColor = true
                    end
                end

                if (BreakPieceData[tostring(tmpData.id)] == nil) then
                    BreakPieceData[tostring(tmpData.id)] = 0
                end
                BreakPieceData[tostring(tmpData.id)] = BreakPieceData[tostring(tmpData.id)] + tmpData.count
                tmpFlag = true

            end
        end
    end

    if (tmpFlag == false) then

        ShowFloatMessage(GetMultiLang("ml_PieceShopWindow&&nothingToRefining"), 1)
        return
    end

    if (hasPurpleColor == true) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&refiningTip1"), GetMultiLang("ml_GeneralLang&&refining"), nil, RefiningStart2, nil)
        return
    end

    if (hasBigStone == true) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&refiningTip2"), GetMultiLang("ml_PieceShopWindow&&change"), GetMultiLang("ml_PieceShopWindow&&continue"), ToChangeSoulStone, RefiningStart2)
    else
        RefiningStart2()
    end

end

function GetRefiningHeroTalent( data )
    XCLOG("GetRefiningHeroColor  data : " .. tostring(json4lua_encode(data)))
    local cardId = GetDataCenterInfoTool("UserArchive&&user_card", data.id .. "&&cardId")
    local talent = GetDataCenterInfoTool("card_base", cardId .. "&&talent")
    XCLOG("GetRefiningHeroColor  talent : " .. tostring(talent))
    return talent
end

function GetRefiningPieceColor( data )
    XCLOG("GetRefiningPieceColor  data : " .. tostring(json4lua_encode(data)))
    local itemId = GetDataCenterInfoTool("UserArchive&&user_gem", data.id .. "&&itemId")
    local color = GetDataCenterInfoTool("item_base", itemId .. "&&color")
    return color
end

function ToChangeSoulStone()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(CanChangeSoulStoneHeroKey) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_REFRESH_WINDOW, bis, "SoulStoneCreateWindow", true)
    sendEvent( EVENT_BACK_LAST_WINDOW, nil, "SoulStoneCreateWindow", true)


    ShowWindowByName("SoulStoneCreateWindow", true)

end

--调用炼化接口
function RefiningStart2()
    MainWindow:setEnable(false)
    SetTargetEquip2()
    local DataTable = {}
    DataTable[1] = "Item.breakDownCardAndPiece"
    DataTable[2] = {BreakHeroArr, BreakPieceData}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRefiningItemEnd", 1)
end



SendBagPointFlag = false
--炼化接口 回调
function OnRefiningItemEnd(ud, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()

    XCLOG("OnRefiningItemEnd  ec : " .. ec)
    XCLOG("OnRefiningItemEnd  dataStr : " .. dataStr)

    if (ec == 0) then

        InitPlayerData()

        local tmpTable = json4lua_decode(dataStr)
        AddPeach(tmpTable.peachs)
        AddEquip(tmpTable.equipments)
        AddEquip2(TargetEquip2)


        CurSoulNumLabel:setText(PlayerData.heroSoul)


        local user_card = GetDataCenterInfoTool("UserArchive&&user_card")
        XCLOG("user_card : " .. json4lua_encode(user_card))

        local len = #BreakHeroArr
        for i=1, len do
            user_card[tostring(BreakHeroArr[i])] = nil
        end

        XCLOG("user_card : " .. json4lua_encode(user_card))

        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(user_card))



        Addeffect(EffectView, EFFECT_TYPE_LIAN_HUA_LU, 1, "addHeroEffect", "RefiningEffectPlayEnd", nil, 318, 482, 1)
        EffectView:setHide(false)

        SendBagPointFlag = true

    else

        ShowErrorCodeMessage( ec )
        MainWindow:setEnable(true)
    end

end



--检测是否有紫色以上魂石
function CheckHasBigStone(key)

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_card", key)
    local sprit = archiveData.sprit
    local starLevel = GetDataCenterInfoTool("card_base", archiveData.cardId .. "&&starLevel")

    if (sprit ~= nil) then

        for key, value in pairs(sprit) do
            local color1 = GetStoneColor(starLevel, key, value[1].type, value[1].value)
            local color2 = GetStoneColor(starLevel, key, value[2].type, value[2].value)

            if (color1 >= 3 or color2 >= 3) then
                return true
            end
        end
    end

    return false
end

--获取魂石颜色
function GetStoneColor(heroStarLevel, containerIndex, type, value)
    local jsonStr = DataCenterGetUserArchiveObjectString("card_sprit&&" .. (heroStarLevel .. containerIndex))
    XCLOG("GetStoneColor >>>jsonStr>>  " .. jsonStr)
    local table = json4lua_decode( jsonStr )
    local randData = table["attr" .. type .. "Rand"]

    if (value <= randData[1][2]) then
        return 1
    elseif (value <= randData[2][2]) then
        return 2
    elseif (value <= randData[3][2]) then
        return 3
    else
        return 4
    end

end


--设置目标宝物
function SetTargetEquip2()

    TargetEquip2 = {}


    local tmpEquip2 = nil
    local len = #BreakHeroArr
    local len2 = 0
    for i=1, len do
        tmpEquip2 = GetDataCenterInfoTool("UserArchive&&user_card", BreakHeroArr[i] .. "&&equipment2")
        if (tmpEquip2 ~= nil) then

            len2 = #tmpEquip2
            for j=1, len2 do

                if (tmpEquip2[j] ~= 0) then
                    table.insert(TargetEquip2, tmpEquip2[j])
                end
            end

        end
	
    end

end


--添加经验卡
function AddPeach(peachs)
    if (peachs == nil) then
        peachs = {}
    end

    local saveFlag = false
    for key, value in pairs(peachs) do
        saveFlag = true
        break
    end

    if (saveFlag == true) then

        local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
        local user_card = json4lua_decode(json)

        for key, value in pairs(peachs) do
            user_card[tostring(value.id)] = value
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(user_card))
    end

end

--添加装备
function AddEquip(equipmentsData)
    if (equipmentsData == nil) then
        return
    end
    local len = #equipmentsData
    if len > 0 then
        local equipmentJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
        local equipmentData = json4lua_decode(equipmentJson)
        for i,equipMentId in ipairs(equipmentsData) do
            if equipmentData[tostring(equipMentId)] ~= nil then
                equipmentData[tostring(equipMentId)].ownerId = 0
            end
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment", json4lua_encode(equipmentData))
    end
end

--添加宝物
function AddEquip2(equip2)
    if (equip2 ~= nil) then
        XCLOG("AddEquip2  equip2 : " .. json4lua_encode(equip2))

        for key, value in pairs(equip2) do

            if (value ~= 0) then
                XCLOG("value : " .. value)
                DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. value .. "&&ownerId", 0)
            end
        end

    end

end

function OnHideTweenComplete()
    if (LastWindowName == nil) then
        thisGroup:ReleaseAllDynamicImage()
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    else
        ShowWindowByName(LastWindowName, true)
    end
end

--添加一个炼化的武侠
function AddOneRefiningHero(key)
    local iconW = 105
    local iconH = 105
    local baseview = nil
    if LastSelectIndex == 7 then
        baseview = MainWindow_RightPart2_ItemStageView_Container
    else
        baseview = RefiningContainers[LastSelectIndex]
    end

    baseview:deleteAllSubView()


    local cardData = GetDataCenterInfoTool("UserArchive&&user_card", key)
    if (cardData == nil or cardData.cardId == nil) then
        return
    end


    local data = GetDataCenterInfoTool("card_base", cardData.cardId)

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]
    --品质
    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then

        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 4, 4, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, iconW, iconH, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    local herobottomview = AddView(baseview, "bottomview", 10, iconH-15, 84, 19, false, false)


    local posX = 0
    local starUrl = ""
    local starView = nil
    local starCount = data.starLevel
    if starCount > 6 then
        if maxStarLevel > 5 then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starCount then
                starUrl         = "png/ui/icons/small_star_1.png"
            else
                starUrl         = "png/ui/icons/big_star_off.png"
            end
            AddImageView( HeroBottomView, i, posX, 0, 18, 19, false, false, false, starUrl,true)
            posX                = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                AddImageView(HeroBottomView, "herostar", posX, -4, 22, 26, false, false, false,"png/ui/icons/big_star_on.png" )
                posX = posX + 18
            else
                AddImageView(HeroBottomView, "herostar", posX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
                posX = posX + 18
            end
        end
    end
    if data.starLevel > 5 then
        posX = 18 * 5
    end
    herobottomview:setSize(posX,19)
    herobottomview:setX( (iconW - posX)/2 )


    TargetHeroId = key

end


--添加一个炼化的碎片
function AddOneRefiningCardPiece(key, count, index)
    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"
    local baseview = RefiningContainers[index]
    baseview:deleteAllSubView()
    local itemArchiveData = GetDataCenterInfoTool("UserArchive&&user_gem", key)
    local data = GetDataCenterInfoTool("item_base", itemArchiveData.itemId)

    local itemImg = AddImageView(baseview, "item", 15, 16,  74,  74, false, false, false, GetItemImageByID(data.id), true)

    if (count > 1) then
        local number = AddLabelView( baseview, "numberLabel", 49, 14, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..count)
    end


    TargetPieceId = key
    TargetPieceCount = count

end


--清空炼化container
function CleanContainers()
    local len = #RefiningContainers
    for i=1, len do
        RefiningContainers[i]:deleteAllSubView()
        CloseViews[i]:setHide(true)
    end
end

--放入武侠
function OnAddCardBtnPressed()
    MainWindow:setEnable(false)
    StartAddCards()
end


function StartAddCards()
    ShowWait(DoAddCardsRealJob, MainWindow)
end

--添加卡片
function DoAddCardsRealJob()


    local arr = GetAddCards()
    local index = 1

    XCLOG("DoAddCardsRealJob : " .. tostring(json4lua_encode(arr)))

    for i=1, 6 do
        --添加炼化的武侠，显示
        if (CurRefiningData[tostring(i)] == nil and arr[index] ~= nil) then
            --记录当前操作的是哪个炼化框
            LastSelectIndex = i
            SetCardData(arr[index].key)
            AddOneRefiningHero(arr[index].key)

            index = index + 1
        end
    end
    --刷新奖励
    RefreshRewardView()

    MainWindow:setEnable(true)


    local count = 0
    for key, value in pairs(CurRefiningData) do
        count = count + 1
    end

    if (count ~= 6 and index == 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&noneHeroToRefining"), nil, nil, nil, nil, false)
    end
end


--获取可以放入的武侠
function GetAddCards()
    --获取玩家卡片信息
    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local userCard = nil
    if (json ~= nil) then
        userCard = json4lua_decode(json)
    end
    if (userCard == nil) then
        userCard = {}
    end

    --上阵武侠不能炼化
    local curHeros = {}
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]
    for i=1, 5 do
        if (curTeam[i] ~= nil and curTeam[i] ~= 0) then

            curHeros[tostring(curTeam[i])] = true
        end
    end

    --助阵武侠不能被炼化
    local curTeam2 = userFormation.partner[userFormation.currId+1]
    for i=1, 6 do
        if (curTeam2[i] ~= nil and curTeam2[i] ~= 0) then

            curHeros[tostring(curTeam2[i])] = true
        end
    end

    --已经在炼化列表中的武侠不能被炼化
    for key, value in pairs(CurRefiningData) do
        if (value.type == REFINING_TYPE_CARD) then
            curHeros[tostring(value.id)] = true
        end
    end

    local addCardsData = {}
    local tmpTable = {}
    local sortId = nil
    local cardId = nil
    local soulNum = nil
    local archiveData = nil
    local len = #userCard
    local canAddFlag = true


    --满足条件的才能炼化
    --canAddFlag为TRUE可以被炼化
    for i=1, len do
        archiveData = GetDataCenterInfoTool("UserArchive&&user_card", userCard[i])
        canAddFlag = true
        if (archiveData ~= nil) then

            XCLOG("archiveData : " .. tostring(json4lua_encode(archiveData)))

            cardId = archiveData.cardId
            soulNum = GetDataCenterInfoTool("card_base", cardId .. "&&soulNum")

            if (soulNum == nil or soulNum == 0) then
                XCLOG("武魂")
                canAddFlag = false 
            end

            --不能被炼化的武侠
            if (curHeros[tostring(userCard[i])] ~= nil) then
                canAddFlag = false
            end

            --经验
            if archiveData.xp ~= 0 then
                canAddFlag = false
                XCLOG("经验")
            end
            --培养
            if archiveData.extraAttr ~= nil then
                for key , value in pairs(archiveData.extraAttr) do 
                    if value ~= 0 then 
                        canAddFlag = false
                        XCLOG("培养")
                    end
                end
            end    
            --突破
            if archiveData.advLevel ~= nil and archiveData.advLevel > 0 then
                canAddFlag = false
                XCLOG("突破")
            end

            --升级技能
            local skillLevel = GetDataCenterInfoTool("skill_base", archiveData.bigSkillId .. "&&level")
            XCLOG("...skillLevel:"..tostring(skillLevel))
            if skillLevel ~= 1 then
                canAddFlag = false
                XCLOG("技能升级")
            end
            
            --返回可添加炼化的武侠
            if canAddFlag == true then
                sortId = GetDataCenterInfoTool("card_base", cardId .. "&&sortId")
                tmpTable = {}
                tmpTable.sortId = sortId
                tmpTable.key = tostring(userCard[i])
                table.insert(addCardsData, tmpTable)
            end
        end

    end

    table.sort(addCardsData, SortOnAddCards)

    return addCardsData
end

function SortOnAddCards(a, b)

    return a.sortId > b.sortId
end


function OnAddCardPieceBtnPressed()

    MainWindow:setEnable(false)
    StartAddCardPieces()

end

function StartAddCardPieces()
    ShowWait(DoAddCardPiecesRealJob, MainWindow)
end

function DoAddCardPiecesRealJob()


    local arr = GetAddCardPieces()
    local index = 1

    XCLOG("DoAddCardPiecesRealJob : " .. tostring(json4lua_encode(arr)))

    --查找可以添加碎片的空位置
    --添加碎片的数据不为空
    --将添加的碎片数据加到CurRefiningData里
    for i=1, 6 do
        if (CurRefiningData[tostring(i)] == nil and arr[index] ~= nil) then
            LastSelectIndex = i
            SetCardPieceData(arr[index].key, arr[index].count)

            index = index + 1
        end
    end
    --奖励面板刷新
    RefreshRewardView()

    --不接受触摸事件
    MainWindow:setEnable(true)

    local count = 0
    for key, value in pairs(CurRefiningData) do
        count = count + 1
    end

    if (count ~= 6 and index == 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&nonePieceToRefining"), nil, nil, nil, nil, false)
    end
end

--获取可以炼化的武侠碎片的种类和数量
--显示可以添加的碎片数量，如果以前添加过，要减去
function GetAddCardPieces()
    --取到玩家碎片数据
    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_gem")
    local userGem = nil
    if (json ~= nil) then
        userGem = json4lua_decode(json)
    end
    if (userGem == nil) then
        userGem = {}
    end

    local curRefiningPiece = {}
    for key, value in pairs(CurRefiningData) do

        --REFINING_TYPE_PIECE 代表 武侠碎片类型
        --检查即将炼化的的武侠碎片，将碎片数量存在临时变量curRefiningPiece里（6个）
        if (value.type == REFINING_TYPE_PIECE) then
            if (curRefiningPiece[tostring(value.id)] == nil) then
                curRefiningPiece[tostring(value.id)] = 0
            end
            curRefiningPiece[tostring(value.id)] = curRefiningPiece[tostring(value.id)] + value. count
        end
    end

    XCLOG("curRefiningPiece : " .. tostring(json4lua_encode(curRefiningPiece)))

    local addCardPiecesData = {}
    local itemType = nil
    local tmpTable = {}
    local sortId = nil
    local itemId = nil
    local soulNum = nil
    local archiveData = nil
    local len = #userGem
    --遍历玩家碎片数据
    --如果该碎片是武侠碎片
    for i=1, len do
        archiveData = GetDataCenterInfoTool("UserArchive&&user_gem", userGem[i])
        if (archiveData ~= nil) then
            itemId = archiveData.itemId
            itemType = GetDataCenterInfoTool("item_base", itemId .. "&&type")
            --判断是否是武侠碎片
            if (itemType == kItemTypeCardPiece) then
                --取到碎片相对应的魂力值
                soulNum = GetDataCenterInfoTool("card_piece", itemId .. "&&changeSoulNum")
                if (soulNum ~= nil and soulNum ~= 0) then
                    sortId = GetDataCenterInfoTool("item_base", itemId .. "&&sortId")
                    tmpTable = {}
                    tmpTable.sortId = sortId
                    tmpTable.key = tostring(userGem[i])
                    tmpTable.count = archiveData.count
                    --如果待炼化里有现有的碎片，数量上要减去
                    if (curRefiningPiece[tmpTable.key] ~= nil) then
                        tmpTable.count = tmpTable.count - curRefiningPiece[tmpTable.key]
                    end
                    if (tmpTable.count > 0) then
                        table.insert(addCardPiecesData, tmpTable)
                    end
                end
            end
        end
    end
    table.sort(addCardPiecesData, SortOnAddCards)
    return addCardPiecesData
end

function OnDeleteBtnClick(btn)
    local tag = btn:getTag()
    CleanOneContainer(tonumber(tag))
    RefreshRewardView()
end

--清空一个container
function CleanOneContainer(index)
    CurRefiningData[tostring(index)] = nil
    RefiningContainers[index]:deleteAllSubView()
    CloseViews[index]:setHide(true)
end

--刷新武魂label
function RefreshHeroSoulLabel()
    local heroSoul = GetDataCenterInfoTool("UserArchive&&player_info", "heroSoul")
    CurSoulNumLabel:setText(heroSoul)
end

--进入soulshop
function OnSoulShopBtnPressed()
    TargetHeroId = nil
    TargetPieceId = nil
    TargetPieceCount = 0

    CurRefiningCardPiece = {}
    CurRefiningCard = {}
    CurRefiningData = {}
    sendEvent( EVENT_SHOW_WUHUN_SHOP, nil , "SoulShopWindow" )
    LastWindowName = "SoulShopWindow"
    OnHideTweenComplete()
end

--显示武魂商店特效
function ShowSoulShopBtnEffectView(value)
    XCLOG("ShowSoulShopBtnEffectView   value " .. tostring(value))
    if (value == 1) then
        SoulShopBtnEffectView2:setHide(false)
    elseif (value == 2) then
        SoulShopBtnEffectView:setHide(false)
    elseif (value == 3) then
        SoulShopBtnEffectView:setHide(false)
        SoulShopBtnEffectView2:setHide(false)
    else
        SoulShopBtnEffectView:setHide(true)
        SoulShopBtnEffectView2:setHide(true)
    end
end



function OnGoBackButtonPressed()
    TargetHeroId = nil
    TargetPieceId = nil
    TargetPieceCount = 0

    CurRefiningCardPiece = {}
    CurRefiningCard = {}
    CurRefiningData = {}

    LastWindowName = nil
    CleanOneContainer2()
    HideRenasceneResultView()
    MainWindow_RightPart2_CostCount:setText("0")
    RescenseFlag = false
    OnHideTweenComplete()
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

-- *****************************
-- 重生
-- *****************************

RescenseFlag = false
function OnAddHeroBtnClick2( self )
    XCLOG("添加英雄重生")
    LastSelectIndex = tonumber(self:getTag())

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "PieceShopWindow2" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_SET_WINDOW_MODE, bis2, "AllHerosWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllHerosWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    --ShowRenasceneResultView()
end


function OnDeleteBtnClick2( self )
    RescenseFlag = false
    --local tag = self:getTag()
    CleanOneContainer2()
    HideRenasceneResultView()
    MainWindow_RightPart2_CostCount:setText("0")
end

function ShowRenasceneResultView()
    RewardView2:setHide(false)
end

function HideRenasceneResultView()
    RewardView2:setHide(true)
end

function RefreshRenasceneResultView()
    PosX = 5
    PosY = 0
    index = 1
    RescenceView = MainWindow_RightPart2_RenasceneResultView_ExchangeResultView
    RescenceView:deleteAllSubView()
    local rewardListData = GetRewardListData2()
    local len = #rewardListData
    if (len == 0) then
        RewardView2:setHide(true)
        return
    end
    CurCustomRewards2 = {}
    for i=1, len do 
        
        if index > 2 then
            PosX = 5
            PosY = PosY + 42
            index = 1
        end
        
        if (rewardListData[i].bg ~= nil) then
            AddImageView( RescenceView, "img", PosX, PosY, 40, 40, false, false, false, "png/ui/frames/item_bg.png", true)
        end 
        AddImageView( RescenceView, "img", PosX , PosY, 40, 40, false, false, false, rewardListData[i].icon, true)
        AddLabelView( RescenceView, "numberLabel", PosX + 45, 10 + PosY, 40, 22, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, rewardListData[i].name .. " x " .. rewardListData[i].count)
        index = index + 1
        PosX = PosX + 217 * (index - 1)
        

        CurCustomRewards2[i] = {}
        CurCustomRewards2[i].icon = rewardListData[i].icon
        CurCustomRewards2[i].count = rewardListData[i].count
        CurCustomRewards2[i].name = rewardListData[i].name
        CurCustomRewards2[i].desc = rewardListData[i].desc
    end
    XCLOG("CurCustomRewards2..."..json4lua_encode(CurCustomRewards2))
end


--获得重生奖励
function GetRewardListData2()

    local cardId = nil
    local cardPieceId = nil
    local starNum = 0
    local rewardCardId = 0

    local tmpArchiveData = {}
    local skillLevel = 0
    local tmpBookNum = 0
    local bookNum = 0

    local tmpCardData = {}
    local xpNum = 0

    local trainExchange = 0
    local tmpTrainNum = 0
    local trainNum = 0

    local tmpBreakThroughNum = 0
    local breakThroughNum = 0
    local rewardData = {}

    local cardBreakDownXpMod = GetDataCenterInfoTool("global_setting", "cardBreakDownXpMod&&value")
    local trainItemBreakRate = GetDataCenterInfoTool("global_setting&&trainItemBreakRate", "value")
    local resetCardRetrunSoulMod = GetDataCenterInfoTool("global_setting", "resetCardRetrunSoulMod&&value")
    local cardTalent

    -- 计算应返还的物品数量
    if (CurRenascenceData.type == REFINING_TYPE_CARD) then
        tmpArchiveData = GetDataCenterInfoTool("UserArchive&&user_card", CurRenascenceData.id)
        XCLOG("tmpArchiveData tmpArchiveData " .. json4lua_encode(tmpArchiveData))
        tmpCardData = GetDataCenterInfoTool("card_base", tmpArchiveData.cardId)
        cardId = tmpArchiveData.cardId
        --空白武侠
        starNum = GetDataCenterInfoTool("card_base", cardId .. "&&starLevel")
        local HeroCid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")
        local cards = GetDataCenterInfoTool("card_cid_2_id", HeroCid .. "&&cardId")
        cardTalent = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&talent")
        XCLOG(" cardTalent >>>>>> " .. cardTalent)
        XCLOG("OK SHOW CARDS " .. json4lua_encode(cards))
        rewardCardId = cards[1]
        --技能残页数
        skillLevel = GetDataCenterInfoTool("skill_base", tmpArchiveData.bigSkillId .. "&&level")
        XCLOG("技能等级："..skillLevel)
        tmpBookTab = GetDataCenterInfoTool("skill_upgrade", skillLevel .. "&&returnMaterial")
        XCLOG("技能等级："..json4lua_encode(tmpBookTab))
        if tmpBookTab ~= nil then

            for key,value in pairs(tmpBookTab) do
                local baseItemData = GetItemBaseDataByKey(value.id)
                local trainData = {}
                trainData.icon = GetItemImageByID(value.id)
                trainData.name = baseItemData.name
                trainData.count = value.value
                trainData.desc = baseItemData.desc1

                if tmpCardData.awake ~= nil and tmpCardData.awake.sub ~= nil and tmpCardData.awake.sub[tostring(value.id)] ~= nil then
                    trainData.count = trainData.count + tmpCardData.awake.sub[tostring(value.id)]
                    tmpCardData.awake.sub[tostring(value.id)] = nil
                else
                    XCLOG("OL FUCK .... " ..  tostring(value.id) .. json4lua_encode(tmpCardData))
                end
                table.insert(rewardData, trainData)
            end
        end

        --经验数
        if (tmpArchiveData.xp > 0) then
            xpNum = xpNum + 1
        end

        --培养丹数量
        if (tmpArchiveData.extraAttr ~= nil) then
            local extraAttr = tmpArchiveData.extraAttr
            if (extraAttr[1] ~= 0 or extraAttr[2] ~= 0 or extraAttr[3] ~= 0 or extraAttr[4] ~= 0) then
                local totalPoint = 0
                for i=1, 4 do
                    trainExchange = GetDataCenterInfoTool("global_setting&&trainExchange" .. i, "value")
                    totalPoint = totalPoint + extraAttr[i]/trainExchange
                end
                tmpTrainNum = math.floor(totalPoint * trainItemBreakRate)
                trainNum = trainNum + tmpTrainNum
                if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub["5003"] ~= nil then
                    trainNum = trainNum + tmpArchiveData.awake.sub["5003"]
                    tmpArchiveData.awake.sub["5003"] = nil
                else
                    XCLOG("OL FUCK .... " ..  tostring(5003) .. json4lua_encode(tmpArchiveData))
                end
            end
        end
        --突破丹数量
        if (tmpArchiveData.advLevel ~= nil and tmpArchiveData.advLevel > 0) then
            local advLevel = tmpArchiveData.advLevel
            tmpBreakThroughNum = GetDataCenterInfoTool("card_advance_level", tostring(advLevel) .. "&&returnNum")
            breakThroughNum = breakThroughNum + tmpBreakThroughNum
            if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub["5004"] ~= nil then
                breakThroughNum = breakThroughNum + tmpArchiveData.awake.sub["5004"]
                tmpArchiveData.awake.sub["5004"] = nil
            else
                XCLOG("OL FUCK .... " ..  tostring(5004) .. json4lua_encode(tmpArchiveData))
            end
        end
    end
    
    -- 返还包含的武侠以及武侠碎片
    local backData = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&RebornMaterial")
    if backData == nil or next(backData) == nil then
        XCLOG("aaaaa 0")
        --空白武侠
        local foodTab = nil
        local baseItemData = GetHeroInfoById(rewardCardId)
        local soulData = {}
        soulData.icon = "png/role/" .. RoleResIDFilter(baseItemData.resID2) .. "/portrait/" .. "3.png"
        soulData.name = baseItemData.name
        soulData.count = "1"
        soulData.desc = ""
        table.insert(rewardData, soulData)

        --星级奖励
        local returnMaterialKeys = nil
        if tonumber(cardTalent) == 13 then
            returnMaterialKeys = "talent_13_returnMaterial"
        elseif tonumber(cardTalent)  == 14 then
            returnMaterialKeys = "talent_14_returnMaterial"
        elseif tonumber(cardTalent)  == 15 then
            returnMaterialKeys = "talent_15_returnMaterial"
        elseif tonumber(cardTalent)  == 16 then
            returnMaterialKeys = "talent_16_returnMaterial"
        else
            returnMaterialKeys = "returnMaterial"
        end
        
        local starTab = GetDataCenterInfoTool("card_star_level&&"..starNum , returnMaterialKeys)
        XCLOG("starTab...:"..tostring(json4lua_encode(starTab)))
        if starTab == nil then
            starTab = GetDataCenterInfoTool("card_star_level&&"..starNum ,"returnMaterial")
            if starTab == nil then
                starTab = {}
            end
        end
        for key,value in pairs(starTab) do
            if value.id == -1 then
                value.id = tmpCardData.breakPieceId
            end
            local baseItemData = GetItemBaseDataByKey(value.id)
            local trainData = {}
            trainData.icon = GetItemImageByID(value.id)
            trainData.name = baseItemData.name
            trainData.count = value.value
            trainData.desc = baseItemData.desc1
            if value.id == 11 then
                foodTab = trainData
            end
            if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub[tostring(value.id)] ~= nil then
                trainData.count = trainData.count + tmpArchiveData.awake.sub[tostring(value.id)]
                tmpArchiveData.awake.sub[tostring(value.id)] = nil
            else
                XCLOG("OL FUCK .... " ..  tostring(value.id) .. json4lua_encode(tmpArchiveData))
            end

            table.insert(rewardData, trainData)
        end
    else
        XCLOG("aaaaa 1")
        for k,v in pairs(backData) do
            if v.id == -1 then
                -- 空包武侠
                local baseItemData = GetHeroInfoById(rewardCardId)
                local soulData = {}
                soulData.icon = "png/role/" .. RoleResIDFilter(baseItemData.resID2) .. "/portrait/" .. "3.png"
                soulData.name = baseItemData.name
                soulData.count = "1"
                soulData.desc = ""
                if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub[tostring(baseItemData.id)] ~= nil then
                    trainData.count = 1 + tmpArchiveData.awake.sub[tostring(baseItemData.id)]
                    tmpArchiveData.awake.sub[tostring(baseItemData.id)] = nil
                end
                table.insert(rewardData, soulData)
            else
                local baseItemData = GetItemBaseDataByKey(v.id)
                local trainData = {}
                trainData.icon = GetItemImageByID(v.id)
                trainData.name = baseItemData.name
                trainData.count = v.value
                trainData.desc = baseItemData.desc1
                if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub[tostring(v.id)] ~= nil then
                    trainData.count = trainData.count + tmpArchiveData.awake.sub[tostring(v.id)]
                    tmpArchiveData.awake.sub[tostring(v.id)] = nil
                else
                    XCLOG("OL FUCK .... " ..  tostring(v.id) .. json4lua_encode(tmpArchiveData))
                end
                table.insert(rewardData, trainData)
            end
        end
    end

    

    --培养丹数量
    if (trainNum > 0) then
        baseItemData = GetItemBaseDataByKey(5003)
        local trainData = {}
        trainData.icon = GetItemImageByID(5003)
        trainData.name = baseItemData.name
        trainData.count = trainNum
        trainData.desc = baseItemData.desc1
        table.insert(rewardData, trainData)
    end
    --突破丹数量
    if (breakThroughNum > 0) then
        baseItemData = GetItemBaseDataByKey(5004)
        local breakThroughData = {}
        breakThroughData.icon = GetItemImageByID(5004)
        breakThroughData.name = baseItemData.name
        breakThroughData.count = breakThroughNum
        breakThroughData.desc = baseItemData.desc1
        table.insert(rewardData, breakThroughData)
    end
    --经验数
    if (xpNum > 0) then
        local cardBaseData = GetDataCenterInfoTool("card_base", 3001)
        if (cardBaseData.resID ~= nil and cardBaseData.resID ~= "") then
            local xpData = {}
            xpData.icon = "png/role/" .. RoleResIDFilter(cardBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
            xpData.name = GetMultiLang("ml_PieceShopWindow&&expCard")
            xpData.count = xpNum
            xpData.bg = true
            xpData.desc = GetMultiLang("ml_PieceShopWindow&&expCardInfo")
            table.insert(rewardData, xpData)
        end
    end

    

    --粮食
    local foodData = {}
    baseItemData = GetItemBaseDataByKey(11)
    foodData.icon = GetItemImageByID(11)
    foodData.name = baseItemData.name
    foodData.count = 0
    foodData.desc = baseItemData.desc1
    if (IsYNPlatformChannel() == false) then
        for i=1, starNum - 1 do
            foodData.count = foodData.count + GetDataCenterInfoTool("card_star_level&&"..i.."&&advSoul")
        end
    end
    if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil and tmpArchiveData.awake.sub["11"] ~= nil then
        foodData.count = foodData.count + tmpArchiveData.awake.sub["11"]
        tmpArchiveData.awake.sub["11"] = nil
    else
        XCLOG("OL FUCK .... " ..  tostring(11) .. json4lua_encode(tmpArchiveData))
    end
    
    if (xpNum > 0) then
        foodData.count = foodData.count + resetCardRetrunSoulMod * tmpArchiveData.xp
    end
    
    if tmpArchiveData.awake ~= nil and tmpArchiveData.awake.sub ~= nil then
        for k,v in pairs(tmpArchiveData.awake.sub) do
            baseItemData = GetItemBaseDataByKey(k)
            local trainData = {}
            trainData.icon = GetItemImageByID(k)
            trainData.name = baseItemData.name
            trainData.count = v
            trainData.desc = baseItemData.desc1
            table.insert(rewardData, trainData)
        end
    end
    

    if foodData.count > 0 then
        table.insert(rewardData, foodData)  
    end
    
    XCLOG("....重生数据:"..json4lua_encode(rewardData))
    RescenseFlag = true
    return rewardData
end

function GetUserHeroAwakeMaterial(awakeData,itemId)
    if awakeData ~= nil and awakeData.sub ~= nil then
    end
end

function GetHeroInfoById( cardId )
    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    return json4lua_decode( jsonStr )
end

function CleanOneContainer2()
    CurRenascenceData = {}
    RescenceView:deleteAllSubView()
    MainWindow_RightPart2_ItemStageView_Container:deleteAllSubView()
    MainWindow_RightPart2_CloseView:setHide(true)
end

--重生
function OnRenasceneRewardGotPress( self )
    if RescenseFlag == false then
        ShowFloatMessage(GetMultiLang("ml_PieceShopWindow&&noneResetHero"),1.0)
        return
    end

    local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    XCLOG("RescenceCost .... " .. RescenceCost)
    XCLOG("playerCoin .... " .. playerCoin)
    if RescenceCost > playerCoin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
        return
    end
    ShowMessage(MainWindow, "tip", nil,GetMultiLang("ml_PieceShopWindow&&resetMessageTip"), GetMultiLang("ml_PieceShopWindow&&reset1"), nil, SureToRescence, nil)
    return
end

--更新Label
function UpdatePricesLabel(cardId)
    local cardData = GetDataCenterInfoTool("UserArchive&&user_card", cardId)
    XCLOG("cardData----1:"..json4lua_encode(cardData))
    local breakLevel = cardData.advLevel
    XCLOG("breakLevel:"..tostring(breakLevel))
    if breakLevel == nil then
        breakLevel = 0
    end
    local starLevel = GetDataFromDataCenterByKey("card_base&&"..cardData.cardId.."&&starLevel")
    XCLOG("starLevel:"..tostring(starLevel))
    if starLevel == nil then
        return
    end
    local starCost = GetDataFromDataCenterByKey("card_star_level&&"..starLevel.."&&renascenceCost")
    XCLOG("starCost:"..tostring(starCost))
    if starCost == nil then
        return
    end
    local cardId = cardData.cardId
    local talent = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&talent")
    local quality = 0
    if talent > 14 then
        quality = GetGlobalSettingsValueByKey("orangeHeroRestarCost")
    elseif talent >12 and talent <= 14 then
        quality = GetGlobalSettingsValueByKey("purpleHeroRestarCost")
    elseif talent <= 12 then
        quality = GetGlobalSettingsValueByKey("blueHeroRestarCost")
    end


    
    XCLOG("quality:"..tostring(quality))
    local breakThrough = GetGlobalSettingsValueByKey("breakHeroCost")
    XCLOG("breakThrough:"..tostring(breakThrough))
    RescenceCost = starCost * quality + breakThrough * breakLevel
    MainWindow_RightPart2_CostCount:setText(RescenceCost)  
end

function SureToRescence()
    --接口调用
    local DataTable = {}
    DataTable[1] = "Card.resetCard"
    DataTable[2] = {TargetHeroId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "HeroRescenceCallBack", 1)
end

function onPayBtnClicked( self )
    showWindow("RechargeWindow",true,true)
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

function HeroRescenceCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    if ec == 0 then
        local tmpTable = json4lua_decode(dataStr)
        local targetCard = GetDataCenterInfoTool("UserArchive&&user_card", TargetHeroId)
        XCLOG("targetCard : _ " .. tostring(json4lua_encode(targetCard)))
        targetCard.xp = 0
        targetCard.sprit = nil
        targetCard.advLevel = 0
        targetCard.extraAttr = nil
        targetCard.data = nil
        local cardId = targetCard.cardId
        local cid = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&cid")
        local idTab = GetDataFromDataCenterByKey("card_cid_2_id&&"..cid.."&&cardId")
        local skillId = GetDataFromDataCenterByKey("card_base&&"..idTab[1].."&&bigSkillId")
        targetCard.bigSkillId = skillId
        targetCard.cardId = idTab[1]

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( targetCard.id )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID, bis, "AllHerosWindow" )

        AddPeach2(tmpTable.peach)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..TargetHeroId, json4lua_encode(targetCard))
        Addeffect(EffectView, EFFECT_TYPE_LIAN_HUA_LU, 1, "addHeroEffect", "RefiningEffectPlayEnd2", nil, 318, 482, 1)
        EffectView:setHide(false)
    end
    --播放特效
end

function RefiningEffectPlayEnd2( )
    XCLOG(" in RefiningEffectPlayEnd2 ")
    EffectView:setHide(true)

    CleanOneContainer2()
    RewardView2:setHide(true)

    TargetHeroId = nil
  
    XCLOG(" CurCustomRewards : " .. tostring(json4lua_encode(CurCustomRewards)))
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurCustomRewards2) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")

    MainWindow:setEnable(true)
end


function AddPeach2(peachs)
    if (peachs == nil) then
        peachs = {}
        return
    end

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local user_card = json4lua_decode(json)
    user_card[tostring(peachs.id)] = peachs
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(user_card))
end  

function OnRuleButtonPressed( self )
    MainWindow_ShadeView:setHide(false)
end

function OnCloseBtnPressed( self )
    MainWindow_ShadeView:setHide(true)
end

function InitRuleView()
    local str1 = GetMultiLang("ml_PieceShopWindow&&rule1")
    local str2 = GetMultiLang("ml_PieceShopWindow&&rule2")
    local str3 = GetMultiLang("ml_PieceShopWindow&&rule3")
    
    local str4 = GetMultiLang("ml_PieceShopWindow&&rule2_sf")
    local textHeight = 260

    local parentView = MainWindow_ShadeView

    AddLabelView(parentView, "des", 0, textHeight, 640, 36, AlignCenter, "Default-30", 30, "FFFFFFFF", false,GetMultiLang("ml_PieceShopWindow&&resetRules"))

    textHeight = textHeight + 50

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "ffffffff", false, str1 )
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20
    
    if channelId == CHANNEL_ANDROID_SF or channelId == CHANNEL_ANDROID_SF2 or channelId == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        local tmpRt4 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str4 )
        tmpRt4:rtClear()
        tmpH = tmpRt4:rtAppendText(str4, "Default-22", 22, "ffffffff")
        tmpRt4:setSize(400, tmpH)
        textHeight = textHeight + tmpH + 20
    else
        local tmpRt2 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str2 )
        tmpRt2:rtClear()
        tmpH = tmpRt2:rtAppendText(str2, "Default-22", 22, "ffffffff")
        tmpRt2:setSize(400, tmpH)
        textHeight = textHeight + tmpH + 20
    end
    

    local tmpRt3 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str3 )
    tmpRt3:rtClear()
    tmpH = tmpRt3:rtAppendText(str3, "Default-22", 22, "ffffffff")
    tmpRt3:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20

end

function InitBVRebornRuleView()
    local str1 = GetMultiLang("ml_PieceShopWindow&&BVRebornRule")

    local textHeight = 260

    local parentView = MainWindow_BVRebornView

    AddLabelView(parentView, "des", 0, textHeight, 640, 36, AlignCenter, "Default-30", 30, "FFFFFFFF", false, "")

    textHeight = textHeight + 50

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "ffffffff", false, str1)
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20
end

function InitBVDecomposeRuleView()
    local str1 = GetMultiLang("ml_PieceShopWindow&&BVDecomposeRule")

    local textHeight = 260

    local parentView = MainWindow_BVDecomposeView

    AddLabelView(parentView, "des", 0, textHeight, 640, 36, AlignCenter, "Default-30", 30, "FFFFFFFF", false, "")

    textHeight = textHeight + 50

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "ffffffff", false, str1 )
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20
end


function OnBVRebornRuleButtonPressed( self )
    MainWindow_BVRebornView:setHide(false)
end

function OnBVRebornCloseBtnPressed( self )
    MainWindow_BVRebornView:setHide(true)
end

function OnBVDecomposeRuleButtonPressed( self )
    MainWindow_BVDecomposeView:setHide(false)
end

function OnBVDecomposeCloseBtnPressed( self )
    MainWindow_BVDecomposeView:setHide(true)
end


-- ***********************
-- 宝物炼化
-- ***********************
CurSelectEquip2   = nil          --当前选中的格子
CurCloseEquip2    = nil          --当前的关闭格子

CurSelectEquip2   = {}           --当前选中要炼化的物品
        
function RefreshEquip2SoulLabel()
    local equip2Soul = GetDataFromDataCenterByKey("UserArchive&&player_info&&equip2Point")
    MainWindow_RightPart3_Equip2SoulLabel:setText(equip2Soul)
end

--宝物添加关闭按钮
function OnAddBaoWuBtnCloseClick( self )
    local tag = tonumber(self:getTag())
    Equip2Containers[tag]:deleteAllSubView()
    Equip2CloseViews[tag]:setHide(true)
    CurAddedEquip2Table[tostring(tag)] = nil
    GetEquip2Reward()
    XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table)) 
end

--添加宝物
LastSelectEquip2 = 1
CurAddedEquip2Table = {}
IsCleanEquip2  = true
function OnAddBaoWuBtnClick( self )
    XCLOG("添加宝物")
    IsCleanEquip2 = false
    local index = self:getTag()
    LastSelectEquip2 = index
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurAddedEquip2Table) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "AllEquipment2Window")

    ShowWindowByName("AllEquipment2Window")
end

--去的所有可以一键添加的宝物
Equip2Table = {}
function GetAllEquip2()
    Equip2Table = {}
    local equip2Table = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
    if equip2Table == nil then
        equip2Table = {}
    end

    local isAddToList = true
    for k,v in pairs(equip2Table) do
        --XCLOG("......"..json4lua_encode(v))
        isAddToList = true

        --没有佩戴过
        if v.ownerId ~= 0 then
            isAddToList = false
        end

        --没有宝物精华的宝物不能炼化
        --local price = GetDataFromDataCenterByKey("equipment2_shop")
        XCLOG("itemId.."..v.itemId)
        local price = GetDataFromDataCenterByKey("item_equipment2&&"..v.itemId.."&&changePointNum")
        XCLOG("price:"..tostring(price))
        if (price == nil) or (tonumber(price) <= 0) then
            isAddToList = false
        end

        --已经在炼化表里
        XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
        for addIndex,equip2Tab in pairs(CurAddedEquip2Table) do
            if v.id == equip2Tab.dbId then
                isAddToList = false
            end
        end

        --添加到表
        if isAddToList == true then
            table.insert(Equip2Table,v)
        end
    end
    XCLOG("Equip2Table:"..json4lua_encode(Equip2Table))
end

--取得所有可以一键添加的宝物碎片
UserGemData = nil
Equip2PieceData = nil
Equip2PieceTable = {}
function GetAllEquip2Piece()
    UserGemData = nil
    Equip2PieceData = {}
    Equip2PieceDatas = {}
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")               --玩家碎片数据
    XCLOG("json.."..json)
    if (json ~= nil) then
        UserGemData = json4lua_decode(json)
    end
    if (UserGemData == nil) then
        UserGemData = {}
    end

    -- Equip2PieceTable = {}
    -- for k,v in pairs(CurAddedEquip2Table) do
    --     if v.dbId == nil then
    --         local aTab = {}
    --         aTab.id = v.itemId
    --         aTab.count = v.count
    --         Equip2PieceTable[aTab.id] = aTab
    --     end
    -- end

    local tempBaseItem = nil
    for key, value in pairs(UserGemData) do
        tempBaseItem = GetDataCenterInfoTool("item_base", tostring(value.itemId))
        if (tempBaseItem.type == kItemTypeEquip2Piece) then

            XCLOG("value.id.."..value.itemId)
            local itemId = tostring(value.itemId)
            local pieceToJinghuaCount = GetDataFromDataCenterByKey("equipment2_piece&&"..itemId.."&&changePointNum")
            if pieceToJinghuaCount ~= 0 then
                local count = 0
                for k,v in pairs(CurAddedEquip2Table) do
                    count = count + 1
                end
                if count == 0 then
                    XCLOG("空")
                    Equip2PieceDatas[key] = value
                else
                    for k,v in pairs(CurAddedEquip2Table) do
                        XCLOG("value......."..json4lua_encode(value))
                        XCLOG("V......."..json4lua_encode(v))
                        if tonumber(v.itemId) == value.itemId then
                            value.count = value.count - v.count
                            XCLOG("含有此种碎片"..value.count)
                            if value.count > 0 then
                                XCLOG("碎片有剩余")
                                Equip2PieceDatas[key] = value
                            end
                        else
                            XCLOG("还未添加此碎片")
                            Equip2PieceDatas[key] = value
                        end
                    end
                end
            end
        end
        -- tempBaseItem = GetDataCenterInfoTool("item_base", tostring(value.itemId))
        -- XCLOG("InitGemData   tempBaseItem  json : " .. json4lua_encode(tempBaseItem))
        -- if (tempBaseItem.type == kItemTypeEquip2Piece) then
        --     local itemId = tostring(value.itemId)
        --     local price = GetDataFromDataCenterByKey("equipment2_piece&&"..value.itemId.."&&changePointNum")
        --     if price > 0 then
        --         if (Equip2PieceTable[itemId] == nil) or (Equip2PieceTable[itemId] == {}) then
        --             XCLOG("还未添加此碎片")
        --             Equip2PieceDatas[key] = value
        --         else
        --             XCLOG("含有此碎片")
        --             value.count = value.count - Equip2PieceTable[itemId].count
        --             XCLOG("value.count:::"..value.count)
        --             if value.count > 0 then
        --                 XCLOG("碎片有剩余")
        --                 Equip2PieceDatas[key] = value
        --             else
        --                 XCLOG("删除碎片")
        --             end
        --         end
        --     end
        -- end
    end
    for k,v in pairs(Equip2PieceDatas) do
        XCLOG("V......."..json4lua_encode(v))
        if v.count > 0 then
            table.insert(Equip2PieceData,v)
        end
    end
    XCLOG("Equip2PieceData:"..json4lua_encode(Equip2PieceData))
end


--一键添加宝物
function OnAddBaoWuBtnPressed( self )
    GetAllEquip2()
    if Equip2Table[1] == nil or Equip2Table[1] == {} then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&nothing"), nil, nil, nil, nil , false)
        return
    end

    local i = 1
    if (CurAddedEquip2Table["1"] == nil) or (CurAddedEquip2Table["1"] == {}) then
        local isAdd1 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd1 = false
        end
        if (isAdd1 == true) then
            CurAddedEquip2Table[tostring(1)] = {}
            CurAddedEquip2Table[tostring(1)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(1)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(1)].count = 1
            XCLOG("CurAddedEquip2Table[1]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "1" )
            GetEquip2Reward()
        i = i + 1
        end
    end

    if (CurAddedEquip2Table["2"] == nil) or (CurAddedEquip2Table["2"] == {}) then
        local isAdd2 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd2 = false
        end 
        if isAdd2 == true then
            CurAddedEquip2Table[tostring(2)] = {}
            CurAddedEquip2Table[tostring(2)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(2)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(2)].count = 1
            XCLOG("CurAddedEquip2Table[2]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "2" )
            GetEquip2Reward()
            i = i + 1
        end
        
    end

    if (CurAddedEquip2Table["3"] == nil) or (CurAddedEquip2Table["3"] == {}) then
        local isAdd3 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd3 = false
        end 
        if isAdd3 == true then
            CurAddedEquip2Table[tostring(3)] = {}
            CurAddedEquip2Table[tostring(3)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(3)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(3)].count = 1
            XCLOG("CurAddedEquip2Table[3]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "3" )
            GetEquip2Reward()
            i = i + 1
        end
        
    end

    if (CurAddedEquip2Table["4"] == nil) or (CurAddedEquip2Table["4"] == {}) then
        local isAdd4 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd4 = false
        end 
        if isAdd4 == true then
            CurAddedEquip2Table[tostring(4)] = {}
            CurAddedEquip2Table[tostring(4)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(4)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(4)].count = 1
            XCLOG("CurAddedEquip2Table[4]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "4" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["5"] == nil) or (CurAddedEquip2Table["5"] == {}) then
        local isAdd5 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd5 = false
        end 
        if isAdd5 == true then
            CurAddedEquip2Table[tostring(5)] = {}
            CurAddedEquip2Table[tostring(5)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(5)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(5)].count = 1
            XCLOG("CurAddedEquip2Table[5]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "5" )
            GetEquip2Reward()
            i = i + 1  
        end
    end

    if (CurAddedEquip2Table["6"] == nil) or (CurAddedEquip2Table["6"] == {}) then
        local isAdd6 = true
        if (Equip2Table[i] == nil) or (Equip2Table[i] == {}) then
            isAdd6 = false
        end 
        if isAdd6 == true then
            CurAddedEquip2Table[tostring(6)] = {}
            CurAddedEquip2Table[tostring(6)].dbId = Equip2Table[i].id
            CurAddedEquip2Table[tostring(6)].itemId = Equip2Table[i].itemId
            CurAddedEquip2Table[tostring(6)].count = 1
            XCLOG("CurAddedEquip2Table[6]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "6" )
            GetEquip2Reward()
            i = i + 1
        end
    end
end

--一键添加宝物碎片
function OnAddBaoWuPieceBtnPressed( self )
    GetAllEquip2Piece()
    local i = 1
    XCLOG("CurAddedEquip2Table:"..json4lua_encode(CurAddedEquip2Table))
    XCLOG("Equip2PieceData:"..json4lua_encode(Equip2PieceData))
    local j = 1
    local equip2PieceData = {}
    for k,v in pairs(Equip2PieceData) do
        equip2PieceData[j] = v
        j = j + 1
    end
    XCLOG("equip2PieceData:"..json4lua_encode(equip2PieceData))

    if equip2PieceData[1] == nil or Equip2Table[1] == {} then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&nothing"), nil, nil, nil, nil , false)
        return
    end

    if (CurAddedEquip2Table["1"] == nil) or (CurAddedEquip2Table["1"] == {}) then
        XCLOG("equip2PieceData[i]:"..json4lua_encode(equip2PieceData[i]))

        local isAdd1 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd1 = false
        end
        if (isAdd1 == true) then
            CurAddedEquip2Table[tostring(1)] = {}
            CurAddedEquip2Table[tostring(1)].dbId = nil
            CurAddedEquip2Table[tostring(1)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(1)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[1]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "1" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["2"] == nil) or (CurAddedEquip2Table["2"] == {}) then
        local isAdd2 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd2 = false
        end
        if (isAdd2 == true) then
            CurAddedEquip2Table[tostring(2)] = {}
            CurAddedEquip2Table[tostring(2)].dbId = nil
            CurAddedEquip2Table[tostring(2)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(2)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[2]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "2" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["3"] == nil) or (CurAddedEquip2Table["3"] == {}) then
        local isAdd3 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd3 = false
        end
        if (isAdd3 == true) then
            CurAddedEquip2Table[tostring(3)] = {}
            CurAddedEquip2Table[tostring(3)].dbId = nil
            CurAddedEquip2Table[tostring(3)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(3)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[3]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "3" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["4"] == nil) or (CurAddedEquip2Table["4"] == {}) then
        local isAdd4 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd4 = false
        end
        if (isAdd4 == true) then
            CurAddedEquip2Table[tostring(4)] = {}
            CurAddedEquip2Table[tostring(4)].dbId = nil
            CurAddedEquip2Table[tostring(4)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(4)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[4]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "4" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["5"] == nil) or (CurAddedEquip2Table["5"] == {}) then
        local isAdd5 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd5 = false
        end
        if (isAdd5 == true) then
            CurAddedEquip2Table[tostring(5)] = {}
            CurAddedEquip2Table[tostring(5)].dbId = nil
            CurAddedEquip2Table[tostring(5)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(5)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[5]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "5" )
            GetEquip2Reward()
            i = i + 1
        end
    end

    if (CurAddedEquip2Table["6"] == nil) or (CurAddedEquip2Table["6"] == {}) then
        local isAdd6 = true
        if (equip2PieceData[i] == nil) or (equip2PieceData[i] == {}) then
            isAdd6 = false
        end
        if (isAdd6 == true) then
            CurAddedEquip2Table[tostring(6)] = {}
            CurAddedEquip2Table[tostring(6)].dbId = nil
            CurAddedEquip2Table[tostring(6)].itemId = equip2PieceData[i].itemId
            CurAddedEquip2Table[tostring(6)].count = equip2PieceData[i].count
            XCLOG("CurAddedEquip2Table[6]:"..json4lua_encode(CurAddedEquip2Table[tostring(i)]))
            SetEquip2Data( "6" )
            GetEquip2Reward()
            i = i + 1
        end
    end
end

--宝物炼化按钮
function OnBaoWuRefiningBtnClick( self )
    XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
    for k,v in pairs(CurAddedEquip2Table) do
        XCLOG("v.dbId"..tostring(v.dbId))
        XCLOG("v.itemId"..tostring(v.itemId))
        local color = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&color")
        if color >= COLOR_PURPLE then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&refiningTip3"), nil, nil, OkInRefiningEquipment2, nil, true)
            return
        end
    end
    OkInRefiningEquipment2()
end

function OkInRefiningEquipment2()
    XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
    local breakEquip2Arr = {}
    local breakPieceData = {}
    for k,v in pairs(CurAddedEquip2Table) do
        XCLOG("v.dbId"..tostring(v.dbId))
        XCLOG("v.itemId"..tostring(v.itemId))
        if v.dbId == nil then
            breakPieceData[tostring(v.itemId)] = v.count
            XCLOG("aTable:"..json4lua_encode(breakPieceData[v.itemId]))
        else
            table.insert(breakEquip2Arr , v.dbId)
        end
    end

    local equip2Num = 0
    for k,v in pairs(CurAddedEquip2Table) do
        equip2Num = equip2Num + 1
    end
    if equip2Num == 0 then
        ShowFloatMessage(GetMultiLang("ml_PieceShopWindow&&nothingToRefining"),1.5)
        return
    end
    local DataTable = {}
    DataTable[1] = "Item.breakDownEquipment2"
    DataTable[2] = {breakEquip2Arr, breakPieceData}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRefiningEquip2End", 1)
end

function OnRefiningEquip2End( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()

    if ec == 0 then
        local newEquip2 = json4lua_decode(dataStr)
        local equip2Table = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
        for k,v in pairs(newEquip2.books) do
            equip2Table[k] = v
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2" , json4lua_encode(equip2Table))
        GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
        RefreshEquip2SoulLabel()
        Addeffect(EffectView, EFFECT_TYPE_LIAN_HUA_LU, 1, "addHeroEffect", "Equip2RefiningEffectPlayEnd", nil, 318, 482, 1)
        EffectView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end

end

function Equip2RefiningEffectPlayEnd()
    --更新宝物包
    local equip2Data = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
    XCLOG("equip2Data*前"..json4lua_encode(equip2Data))
    local newEquip2Data= {}

    local isAdded = true
    for k1,v1 in pairs(equip2Data) do
        isAdded = true
        for k2,v2 in pairs(CurAddedEquip2Table) do
            if v1.id == v2.dbId then
                XCLOG("该宝物已被炼化")
                isAdded = false
            end
        end
        if isAdded == true then
            newEquip2Data[k1] = v1
        end
    end

    -- for k,v in pairs(CurAddedEquip2Table) do
    --     if v.dbId ~= nil then
    --         for key,value in pairs(equip2Data) do
    --             if 
    --         end
    --     end
    -- end

    XCLOG("equip2Data*后"..json4lua_encode(newEquip2Data))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2" , json4lua_encode(newEquip2Data))

    --处理
    GetEquip2Reward()
    XCLOG("CurEquip2Rewards,,,,:"..tostring(json4lua_encode(CurEquip2Rewards)))
    --奖励
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurEquip2Rewards) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")

    CleanEquip2View()
    EffectView:setHide(true)
end


--刷新宝物炼化奖励
CurEquip2Rewards = {}
function GetEquip2Reward()
    local rewardCount = 0
    CurEquip2Rewards = {}
    local isHaveJingYan = false

    for k,v in pairs(CurAddedEquip2Table) do
        --宝物精华数量
        if v.itemId ~= nil then
            if v.dbId == nil then
                rewardCount = rewardCount + tonumber(GetDataFromDataCenterByKey("equipment2_piece&&"..v.itemId.."&&changePointNum")) * v.count
            else
                rewardCount = rewardCount + tonumber(GetDataFromDataCenterByKey("item_equipment2&&"..v.itemId.."&&changePointNum")) * v.count
            end
        end

        --宝物经验判断
        local aXp = 0
        if v.dbId ~= nil then
            aXp = GetDataFromDataCenterByKey("UserArchive&&user_equipment2&&"..v.dbId.."&&xp")
        end
        if aXp == nil then
            aXp = 0
        end
        
        local bXp = 0
        if v.dbId ~= nil then
            bXp = GetDataFromDataCenterByKey("item_equipment2&&"..v.itemId.."&&swallowExp")
        end
        if bXp == nil then
            bXp = 0
        end

        if aXp > 0 or bXp > 0 then
            isHaveJingYan = true
        end
    end
    XCLOG("rewardCount.."..rewardCount)

    CurEquip2Rewards[1] = {}
    CurEquip2Rewards[1].icon = "png/ui/windows/PieceShopWindow/equipment2Soul.png"
    CurEquip2Rewards[1].count = rewardCount
    CurEquip2Rewards[1].name = GetMultiLang("ml_PieceShopWindow&&baoWuJingHua")
    CurEquip2Rewards[1].desc = ""

    if isHaveJingYan == true then
        CurEquip2Rewards[2] = {}
        CurEquip2Rewards[2].icon = GetItemImageByID(9004)
        CurEquip2Rewards[2].count = 1
        CurEquip2Rewards[2].name = GetMultiLang("ml_PieceShopWindow&&jingYanBaoWu")
        CurEquip2Rewards[2].desc = ""
    end
    
    MainWindow_RightPart3_RewardView_Title:setText(GetMultiLang("ml_PieceShopWindow&&refiningCanGet"))
    MainWindow_RightPart3_RewardView:setHide(false)
    MainWindow_RightPart3_RewardView_RewardListView:deleteAllSubView()
    local i = 1
    for k,v in pairs(CurEquip2Rewards) do
        AddImageView( MainWindow_RightPart3_RewardView_RewardListView, "img", 45, (i-1)*50, 44, 44, false, false, false, v.icon, true)
        AddLabelView( MainWindow_RightPart3_RewardView_RewardListView, "numberLabel", 100, 15 + (i-1)*50, 40, 22, AlignLeft, 
            "Default-22", 22, FONT_COLOR_WHITE, false, v.name .. " x " .. v.count)
        i = i + 1
    end

    
    if rewardCount == 0 then
        MainWindow_RightPart3_RewardView:setHide(true)
        MainWindow_RightPart3_RewardView_RewardListView:deleteAllSubView()
    end
end

--进入宝物商店
function OnBaoWuShopBtnPressed()
    LastWindowName = "SoulShopWindow"
    sendEvent( EVENT_SHOW_BAOWU_SHOP, nil , "SoulShopWindow" )
    OnHideTweenComplete()
end

--放入宝物
function SetEquip2Data( selectindex )
    Equip2Containers[tonumber(selectindex)]:deleteAllSubView()
    local src = GetItemImageByID(CurAddedEquip2Table[selectindex].itemId)
    XCLOG("src....."..src)
    AddImageView(Equip2Containers[tonumber(selectindex)], "bg", 2, 2, 100, 100, false, false, false, src , false)
    XCLOG("label.."..tostring(CurAddedEquip2Table[selectindex].count)) 
    AddLabelView(Equip2Containers[tonumber(selectindex)], "count", 85, 80,  10, 5, AlignRight, "Default-22", "22", "FFFFFFFF", false, CurAddedEquip2Table[selectindex].count)
    Equip2CloseViews[tonumber(selectindex)]:setHide(false)
end

function CleanEquip2View()
    for k,v in pairs(Equip2Containers) do
        v:deleteAllSubView()
        --v:setHide(true)
    end
    for k,v in pairs(Equip2CloseViews) do
        v:setHide(true)
    end
    MainWindow_RightPart3_RewardView:setHide(true)
    CurAddedEquip2Table = {}
    CurEquip2Rewards = {}
end


-- ***********************
-- 灵兽
-- ***********************
TYPE_REFINE     = 1
TYPE_RENASCENE  = 2
-- ***********************
-- 灵兽炼化
-- ***********************
CurSelectLingShou   = nil          --当前选中的格子
CurCloseLingShou    = nil          --当前的关闭格子

CurSelectLingShou   = {}           --当前选中要炼化的物品
        
function RefreshLingShouSoulLabel()
    local lingSSoul = GetDataFromDataCenterByKey("UserArchive&&player_info&&lingshouPoint")
    if lingSSoul ~= nil then
        MainWindow_RightPart4_Equip2SoulLabel:setText(lingSSoul)
    end
end

--灵兽添加关闭按钮
function OnAddLingShouCloseClick( self )
    local tag = tonumber(self:getTag())
    AnimalContainers[tag]:deleteAllSubView()
    AnimalCloseViews[tag]:setHide(true)
    CurAddedLingShouTable[tostring(tag)] = nil
    GetLingShouReward()
    XCLOG("CurAddedLingShouTable.."..json4lua_encode(CurAddedLingShouTable)) 
end

--添加灵兽
LastSelectLingShou = 1
CurAddedLingShouTable = {}
IsCleanLingShou  = true
function OnAddLingShouBtnClick( self )
    XCLOG("添加灵兽")
    IsCleanLingShou = false
    local index = self:getTag()
    LastSelectLingShou = index
    local bos = ByteArrayOutputStream()
    bos:writeInt(TYPE_REFINE)
    bos:writeUTF8( json4lua_encode(CurAddedLingShouTable) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "AllCleverAnimalWindow")

    ShowWindowByName("AllCleverAnimalWindow")
end

--去的所有可以一键添加的灵兽
LingShouTable = {}
function GetAllLingShou()
    LingShouTable = {}
    local lingShouTable = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
    if lingShouTable == nil then
        lingShouTable = {}
    end

    local isAddToList = true
    for k,v in pairs(lingShouTable) do
        --XCLOG("......"..json4lua_encode(v))
        isAddToList = true

        --没有佩戴过
        if v.ownerId ~= 0 then
            isAddToList = false
        end

        --没有灵兽精华的灵兽不能炼化
        --local price = GetDataFromDataCenterByKey("equipment2_shop")
        XCLOG("itemId.."..v.itemId)
        local price = GetDataFromDataCenterByKey("item_lingshou&&"..v.itemId.."&&changePointNum")
        XCLOG("price:"..tostring(price))
        if (price == nil) or (tonumber(price) <= 0) then
            isAddToList = false
        end

        --已经在炼化表里
        XCLOG("CurAddedLingShouTable.."..json4lua_encode(CurAddedLingShouTable))
        for addIndex,lingShouTab in pairs(CurAddedLingShouTable) do
            if v.id == lingShouTab.dbId then
                isAddToList = false
            end
        end

        if v.xp > 0 then
            isAddToList = false
        end
        --添加到表
        if isAddToList == true then
            table.insert(LingShouTable,v)
        end
    end
    XCLOG("LingShouTable:"..json4lua_encode(LingShouTable))
end

--取得所有可以一键添加的灵兽碎片
UserGemData = nil
LingShouPieceData = nil
LingShouPieceTable = {}
function GetAllLingShouPiece()
    UserGemData = nil
    LingShouPieceData = {}
    LingShouPieceDatas = {}
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")               --玩家碎片数据
    XCLOG("json.."..json)
    if (json ~= nil) then
        UserGemData = json4lua_decode(json)
    end
    if (UserGemData == nil) then
        UserGemData = {}
    end

    local tempBaseItem = nil
    for key, value in pairs(UserGemData) do
        tempBaseItem = GetDataCenterInfoTool("item_base", tostring(value.itemId))
        if (tempBaseItem.type == kItemTypeLingshouPiece) then

            XCLOG("value.id.."..value.itemId)
            local itemId = tostring(value.itemId)
            local pieceToJinghuaCount = GetDataFromDataCenterByKey("lingshou_piece&&"..itemId.."&&changePointNum")
            if pieceToJinghuaCount ~= 0 then
                local count = 0
                for k,v in pairs(CurAddedLingShouTable) do
                    count = count + 1
                end
                if count == 0 then
                    XCLOG("空")
                    LingShouPieceDatas[key] = value
                else
                    for k,v in pairs(CurAddedLingShouTable) do
                        XCLOG("value......."..json4lua_encode(value))
                        XCLOG("V......."..json4lua_encode(v))
                        if tonumber(v.itemId) == value.itemId then
                            value.count = value.count - v.count
                            XCLOG("含有此种碎片"..value.count)
                            if value.count > 0 then
                                XCLOG("碎片有剩余")
                                LingShouPieceDatas[key] = value
                            end
                        else
                            XCLOG("还未添加此碎片")
                            LingShouPieceDatas[key] = value
                        end
                    end
                end
            end
        end
    end
    for k,v in pairs(LingShouPieceDatas) do
        XCLOG("V......."..json4lua_encode(v))
        if v.count > 0 then
            table.insert(LingShouPieceData,v)
        end
    end
    XCLOG("LingShouPieceData:"..json4lua_encode(LingShouPieceData))
end

--一键添加灵兽
function OnAddLingShouBtnPressed( self )
    GetAllLingShou()
    if LingShouTable[1] == nil or LingShouTable[1] == {} then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&nothing"), nil, nil, nil, nil , false)
        return
    end

    local i = 1
    if (CurAddedLingShouTable["1"] == nil) or (CurAddedLingShouTable["1"] == {}) then
        local isAdd1 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd1 = false
        end
        if (isAdd1 == true) then
            CurAddedLingShouTable[tostring(1)] = {}
            CurAddedLingShouTable[tostring(1)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(1)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(1)].count = 1
            XCLOG("CurAddedLingShouTable[1]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "1" )
            GetLingShouReward()
        i = i + 1
        end
    end

    if (CurAddedLingShouTable["2"] == nil) or (CurAddedLingShouTable["2"] == {}) then
        local isAdd2 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd2 = false
        end 
        if isAdd2 == true then
            CurAddedLingShouTable[tostring(2)] = {}
            CurAddedLingShouTable[tostring(2)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(2)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(2)].count = 1
            XCLOG("CurAddedLingShouTable[2]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "2" )
            GetLingShouReward()
            i = i + 1
        end
        
    end

    if (CurAddedLingShouTable["3"] == nil) or (CurAddedLingShouTable["3"] == {}) then
        local isAdd3 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd3 = false
        end 
        if isAdd3 == true then
            CurAddedLingShouTable[tostring(3)] = {}
            CurAddedLingShouTable[tostring(3)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(3)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(3)].count = 1
            XCLOG("CurAddedLingShouTable[3]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "3" )
            GetLingShouReward()
            i = i + 1
        end
        
    end

    if (CurAddedLingShouTable["4"] == nil) or (CurAddedLingShouTable["4"] == {}) then
        local isAdd4 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd4 = false
        end 
        if isAdd4 == true then
            CurAddedLingShouTable[tostring(4)] = {}
            CurAddedLingShouTable[tostring(4)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(4)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(4)].count = 1
            XCLOG("CurAddedLingShouTable[4]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "4" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["5"] == nil) or (CurAddedLingShouTable["5"] == {}) then
        local isAdd5 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd5 = false
        end 
        if isAdd5 == true then
            CurAddedLingShouTable[tostring(5)] = {}
            CurAddedLingShouTable[tostring(5)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(5)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(5)].count = 1
            XCLOG("CurAddedLingShouTable[5]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "5" )
            GetLingShouReward()
            i = i + 1  
        end
    end

    if (CurAddedLingShouTable["6"] == nil) or (CurAddedLingShouTable["6"] == {}) then
        local isAdd6 = true
        if (LingShouTable[i] == nil) or (LingShouTable[i] == {}) then
            isAdd6 = false
        end 
        if isAdd6 == true then
            CurAddedLingShouTable[tostring(6)] = {}
            CurAddedLingShouTable[tostring(6)].dbId = LingShouTable[i].id
            CurAddedLingShouTable[tostring(6)].itemId = LingShouTable[i].itemId
            CurAddedLingShouTable[tostring(6)].count = 1
            XCLOG("CurAddedLingShouTable[6]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "6" )
            GetLingShouReward()
            i = i + 1
        end
    end
end

--一键添加灵兽碎片
function OnAddLingShouPieceBtnPressed( self )
    GetAllLingShouPiece()
    local i = 1
    XCLOG("CurAddedEquip2Table:"..json4lua_encode(CurAddedLingShouTable))
    XCLOG("Equip2PieceData:"..json4lua_encode(LingShouPieceData))
    local j = 1
    local lingShouPieceData = {}
    for k,v in pairs(LingShouPieceData) do
        lingShouPieceData[j] = v
        j = j + 1
    end
    XCLOG("lingShouPieceData:"..json4lua_encode(lingShouPieceData))

    if lingShouPieceData[1] == nil or LingShouTable[1] == {} then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_PieceShopWindow&&nothing"), nil, nil, nil, nil , false)
        return
    end

    if (CurAddedLingShouTable["1"] == nil) or (CurAddedLingShouTable["1"] == {}) then
        XCLOG("lingShouPieceData[i]:"..json4lua_encode(lingShouPieceData[i]))

        local isAdd1 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd1 = false
        end
        if (isAdd1 == true) then
            CurAddedLingShouTable[tostring(1)] = {}
            CurAddedLingShouTable[tostring(1)].dbId = nil
            CurAddedLingShouTable[tostring(1)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(1)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[1]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "1" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["2"] == nil) or (CurAddedLingShouTable["2"] == {}) then
        local isAdd2 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd2 = false
        end
        if (isAdd2 == true) then
            CurAddedLingShouTable[tostring(2)] = {}
            CurAddedLingShouTable[tostring(2)].dbId = nil
            CurAddedLingShouTable[tostring(2)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(2)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[2]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "2" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["3"] == nil) or (CurAddedLingShouTable["3"] == {}) then
        local isAdd3 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd3 = false
        end
        if (isAdd3 == true) then
            CurAddedLingShouTable[tostring(3)] = {}
            CurAddedLingShouTable[tostring(3)].dbId = nil
            CurAddedLingShouTable[tostring(3)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(3)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[3]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "3" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["4"] == nil) or (CurAddedLingShouTable["4"] == {}) then
        local isAdd4 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd4 = false
        end
        if (isAdd4 == true) then
            CurAddedLingShouTable[tostring(4)] = {}
            CurAddedLingShouTable[tostring(4)].dbId = nil
            CurAddedLingShouTable[tostring(4)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(4)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[4]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "4" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["5"] == nil) or (CurAddedLingShouTable["5"] == {}) then
        local isAdd5 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd5 = false
        end
        if (isAdd5 == true) then
            CurAddedLingShouTable[tostring(5)] = {}
            CurAddedLingShouTable[tostring(5)].dbId = nil
            CurAddedLingShouTable[tostring(5)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(5)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[5]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "5" )
            GetLingShouReward()
            i = i + 1
        end
    end

    if (CurAddedLingShouTable["6"] == nil) or (CurAddedLingShouTable["6"] == {}) then
        local isAdd6 = true
        if (lingShouPieceData[i] == nil) or (lingShouPieceData[i] == {}) then
            isAdd6 = false
        end
        if (isAdd6 == true) then
            CurAddedLingShouTable[tostring(6)] = {}
            CurAddedLingShouTable[tostring(6)].dbId = nil
            CurAddedLingShouTable[tostring(6)].itemId = lingShouPieceData[i].itemId
            CurAddedLingShouTable[tostring(6)].count = lingShouPieceData[i].count
            XCLOG("CurAddedLingShouTable[6]:"..json4lua_encode(CurAddedLingShouTable[tostring(i)]))
            SetLingShouData( "6" )
            GetLingShouReward()
            i = i + 1
        end
    end
end

--灵兽炼化按钮
function OnLingShouRefiningBtnClick( self )
    XCLOG("CurAddedLingShouTable.."..json4lua_encode(CurAddedLingShouTable))
    for k,v in pairs(CurAddedLingShouTable) do
        XCLOG("v.dbId"..tostring(v.dbId))
        XCLOG("v.itemId"..tostring(v.itemId))
        local color = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&color")
        if color >= COLOR_PURPLE then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LingShouWindow&&refiningTip"), nil, nil, OkInRefiningLingShou, nil, true)
            return
        end
    end
    OkInRefiningLingShou()
end

function OkInRefiningLingShou()
    XCLOG("CurAddedLingShouTable.."..json4lua_encode(CurAddedLingShouTable))
    local breakEquip2Arr = {}
    local breakPieceData = {}
    for k,v in pairs(CurAddedLingShouTable) do
        XCLOG("v.dbId"..tostring(v.dbId))
        XCLOG("v.itemId"..tostring(v.itemId))
        if v.dbId == nil then
            breakPieceData[tostring(v.itemId)] = v.count
            XCLOG("aTable:"..json4lua_encode(breakPieceData[v.itemId]))
        else
            table.insert(breakEquip2Arr , v.dbId)
        end
    end

    local lingShouNum = 0
    for k,v in pairs(CurAddedLingShouTable) do
        lingShouNum = lingShouNum + 1
    end
    if lingShouNum == 0 then
        ShowFloatMessage(GetMultiLang("ml_LingShouWindow&&nothingToRefining"),1.5)
        return
    end
    local DataTable = {}
    DataTable[1] = "Item.breakDownCommon"
    DataTable[2] = {breakEquip2Arr, breakPieceData, 1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRefiningLingShouEnd", 1)
end

function OnRefiningLingShouEnd( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    XCLOG("dataStr........" .. dataStr)
    if ec == 0 then
        local newLingShou = json4lua_decode(dataStr)
        --local lingShouTable = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
        -- for k,v in pairs(newLingShou.delete) do
        --     lingShouTable[k] = v
        -- end
        -- DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou" , json4lua_encode(lingShouTable))
        --GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
        RefreshLingShouSoulLabel()
        Addeffect(EffectView, EFFECT_TYPE_LIAN_HUA_LU, 1, "addHeroEffect", "LingShouRefiningEffectPlayEnd", nil, 318, 482, 1)
        EffectView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end

end

function LingShouRefiningEffectPlayEnd()
    --更新灵兽包
    local lingShouData = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
    XCLOG("lingShouData*前"..json4lua_encode(lingShouData))
    local newLingShouData= {}

    local isAdded = true
    for k1,v1 in pairs(lingShouData) do
        isAdded = true
        for k2,v2 in pairs(CurAddedLingShouTable) do
            if v1.id == v2.dbId then
                XCLOG("该灵兽已被炼化")
                isAdded = false
            end
        end
        if isAdded == true then
            newLingShouData[k1] = v1
        end
    end

    XCLOG("lingShouData*后"..json4lua_encode(newLingShouData))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou" , json4lua_encode(newLingShouData))

    --处理
    GetLingShouReward()
    XCLOG("CurLingShouRewards,,,,:"..tostring(json4lua_encode(CurLingShouRewards)))
    --奖励
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurLingShouRewards) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")

    CleanLingShouView()
    EffectView:setHide(true)
end


--刷新灵兽炼化奖励
CurLingShouRewards = {}
function GetLingShouReward()
    local rewardCount = 0
    CurLingShouRewards = {}
    local isHaveJingYan = false

    for k,v in pairs(CurAddedLingShouTable) do
        --灵兽精华数量
        if v.itemId ~= nil then
            if v.dbId == nil then
                rewardCount = rewardCount + tonumber(GetDataFromDataCenterByKey("lingshou_piece&&"..v.itemId.."&&changePointNum")) * v.count
            else
                rewardCount = rewardCount + tonumber(GetDataFromDataCenterByKey("item_lingshou&&"..v.itemId.."&&changePointNum")) * v.count
            end
        end

        --灵兽经验判断
        local aXp = 0
        if v.dbId ~= nil then
            aXp = GetDataFromDataCenterByKey("UserArchive&&user_lingshou&&"..v.dbId.."&&xp")
        end
        if aXp == nil then
            aXp = 0
        end
        
        local bXp = 0
        if v.dbId ~= nil then
            bXp = GetDataFromDataCenterByKey("item_lingshou&&"..v.itemId.."&&swallowExp")
        end
        if bXp == nil then
            bXp = 0
        end

        if aXp > 0 or bXp > 0 then
            isHaveJingYan = true
        end
    end
    XCLOG("rewardCount.."..rewardCount)

    CurLingShouRewards[1] = {}
    CurLingShouRewards[1].icon = "png/ui/windows/PieceShopWindow/lingShouSoul.png"
    CurLingShouRewards[1].count = rewardCount
    CurLingShouRewards[1].name = GetMultiLang("ml_LingShouWindow&&lingShouJingHua")
    CurLingShouRewards[1].desc = ""

    -- if isHaveJingYan == true then
    --     CurLingShouRewards[2] = {}
    --     CurLingShouRewards[2].icon = GetItemImageByID(69005)
    --     CurLingShouRewards[2].count = 1
    --     CurLingShouRewards[2].name = GetItemBaseInfoById(69005, "name")
    --     CurLingShouRewards[2].desc = ""
    -- end
    
    MainWindow_RightPart4_RewardView_Title:setText(GetMultiLang("ml_PieceShopWindow&&refiningCanGet"))
    MainWindow_RightPart4_RewardView:setHide(false)
    MainWindow_RightPart4_RewardView_RewardListView:deleteAllSubView()
    local i = 1
    for k,v in pairs(CurLingShouRewards) do
        AddImageView( MainWindow_RightPart4_RewardView_RewardListView, "img", 45, (i-1)*50, 44, 44, false, false, false, v.icon, true)
        AddLabelView( MainWindow_RightPart4_RewardView_RewardListView, "numberLabel", 100, 15 + (i-1)*50, 40, 22, AlignLeft, 
            "Default-22", 22, FONT_COLOR_WHITE, false, v.name .. " x " .. v.count)
        i = i + 1
    end

    if rewardCount == 0 then
        MainWindow_RightPart4_RewardView:setHide(true)
        MainWindow_RightPart4_RewardView_RewardListView:deleteAllSubView()
    end
end

--进入灵兽商店
function OnLingShouShopBtnPressed()
    LastWindowName = "CleverAnimalShopWindow"
    ShowWindowByName("CleverAnimalShopWindow")
    OnHideTweenComplete()
end

--放入灵兽
function SetLingShouData( selectindex )
    local src = nil
    AnimalContainers[tonumber(selectindex)]:deleteAllSubView()   
    if selectindex == 7 then
        src = GetItemImageByID(CurRenasceneTable.itemId)
        XCLOG("src....."..src)
        XCLOG("label.."..tostring(CurRenasceneTable.count)) 
        AddImageView(AnimalContainers[tonumber(selectindex)], "bg", 7, 7, 90, 90, false, false, false, src , false)
        AddLabelView(AnimalContainers[tonumber(selectindex)], "count", 80, 80,  10, 5, AlignRight, "Default-22", "22", "FFFFFFFF", false, "X" .. CurRenasceneTable.count)
    else
        src = GetItemImageByID(CurAddedLingShouTable[selectindex].itemId)
        XCLOG("src....."..src)
        XCLOG("label.."..tostring(CurAddedLingShouTable[selectindex].count)) 
        AddImageView(AnimalContainers[tonumber(selectindex)], "bg", 7, 7, 90, 90, false, false, false, src , false)
        AddLabelView(AnimalContainers[tonumber(selectindex)], "count", 80, 80,  10, 5, AlignRight, "Default-22", "22", "FFFFFFFF", false, "X" .. CurAddedLingShouTable[selectindex].count)    
    end       
    AnimalCloseViews[tonumber(selectindex)]:setHide(false)
end

function CleanLingShouView()
    for k,v in pairs(AnimalContainers) do
        v:deleteAllSubView()
        --v:setHide(true)
    end
    for k,v in pairs(AnimalCloseViews) do
        v:setHide(true)
    end
    MainWindow_RightPart4_RewardView:setHide(true)
    CurAddedLingShouTable = {}
    CurLingShouRewards = {}
end

-- ***********************
-- 灵兽重生
-- ***********************
MaterialKey = {}
MaterialKey[1] = "materials1"
MaterialKey[2] = "materials2"
MaterialKey[3] = "materials3"
MaterialKey[4] = "materials4"
MaterialKey[5] = "materials5"

RescenseFlag2 = false
CurRenasceneTable = {}
function OnAddLingShouBtnClick2( self )
    XCLOG("添加英雄重生")
    LastSelectLingShou = tonumber(self:getTag())

    local bos = ByteArrayOutputStream()
    bos:writeInt(TYPE_RENASCENE)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "AllCleverAnimalWindow")

    ShowWindowByName("AllCleverAnimalWindow")
end


function OnDeleteLingShouBtnClick2( self )
    RescenseFlag2 = false
    --local tag = self:getTag()
    CleanOneContainer3()
    HideLingShouRenasceneView()
    MainWindow_RightPart5_CostCount:setText("0")
end

function ShowLingShouRenasceneView()
    RewardView5:setHide(false)
end

function HideLingShouRenasceneView()
    RewardView5:setHide(true)
end

function RefreshLingShouRenasceneView()
    PosX = 5
    PosY = 0
    index = 1
    RescenceView5:deleteAllSubView()
    local rewardListData = GetLingShouRewardListData()
    local len = #rewardListData
    if (len == 0) then
        RewardView5:setHide(true)
        return
    end
    CurLingShouRewards = {}
    for i=1, len do 
        
        if index > 2 then
            PosX = 5
            PosY = PosY + 42
            index = 1
        end
        
        if (rewardListData[i].bg ~= nil) then
            AddImageView( RescenceView5, "img", PosX, PosY, 40, 40, false, false, false, "png/ui/frames/item_bg.png", true)
        end 
        AddImageView( RescenceView5, "img", PosX , PosY, 40, 40, false, false, false, rewardListData[i].icon, true)
        AddLabelView( RescenceView5, "numberLabel", PosX + 45, 10 + PosY, 40, 22, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, rewardListData[i].name .. " x " .. rewardListData[i].count)
        index = index + 1
        PosX = PosX + 217 * (index - 1)
        

        CurLingShouRewards[i] = {}
        CurLingShouRewards[i].icon = rewardListData[i].icon
        CurLingShouRewards[i].count = rewardListData[i].count
        CurLingShouRewards[i].name = rewardListData[i].name
        CurLingShouRewards[i].desc = rewardListData[i].desc
    end
    XCLOG("CurLingShouRewards..."..json4lua_encode(CurLingShouRewards))
end


--获得重生奖励
function GetLingShouRewardListData()
    local tmpArchiveData    = {}
    local tmpCardData       = {}
    local xpNum             = 0
    local rewardData        = {}
    local targetBaseData    = nil
    local breakLevel        = 0
    local materialData      = nil
    local lingShouNum       = 1
    local itemId            = nil

    tmpArchiveData  = GetDataCenterInfoTool("UserArchive&&user_lingshou", CurRenasceneTable.dbId)
    tmpCardData     = GetDataCenterInfoTool("item_lingshou", tmpArchiveData.itemId)
    targetBaseData  = GetDataCenterInfoTool("item_base", tmpArchiveData.itemId)

    --local ItemBreakRate = GetDataCenterInfoTool("global_setting&&lingshouResetUpgradeMod", "value")

    breakLevel      = tmpArchiveData.upgrade
    XCLOG("breakLevel....." .. breakLevel)
    local color     = targetBaseData.color
    local ItemData  = {}
    local index     = 0
    local flag = false
    if breakLevel > 1 then
        --ItemData[index] = {}
        for i=1, breakLevel-1 do
            materialData = GetDataCenterInfoTool("lingshou_upgrade", (breakLevel-1) .. "&&" .. MaterialKey[color])
            itemId = materialData[1][1]
            XCLOG("itemId...." .. tostring(itemId))
            flag = false
            for i=1, #ItemData do
                if tonumber(itemId) == ItemData[i][1] then
                    flag = true
                end
            end            
            if flag == true then
                ItemData[index][2] = ItemData[index][2] + materialData[1][2]
                lingShouNum = lingShouNum + materialData[2][2]
            else
                index = index + 1
                ItemData[index] = {}
                ItemData[index][1] = itemId
                ItemData[index][2] = materialData[1][2]
                lingShouNum = lingShouNum + materialData[2][2]
            end
        end
    end

    --空白灵兽
    local rewardLingShou = {}
    local lingShouIcon = ITEM_TYPE_TO_RES_PATH[targetBaseData.type] .. targetBaseData.icon
    thisGroup:RetainDynamicImage(lingShouIcon)
    rewardLingShou.icon = lingShouIcon
    rewardLingShou.name = targetBaseData.name
    rewardLingShou.count = lingShouNum
    rewardLingShou.desc = targetBaseData.desc1
    table.insert(rewardData, rewardLingShou)

    --重生返回物品
    local rewardItem = {}
    local baseItemData = nil
    XCLOG("ItemData..v...." .. json4lua_encode(ItemData))
    for i=1, #ItemData do
        rewardItem = {}
        baseItemData = GetItemBaseDataByKey(ItemData[i][1])
        rewardItem.icon = GetItemImageByID(ItemData[i][1])
        rewardItem.name = baseItemData.name
        rewardItem.count = ItemData[i][2]
        rewardItem.desc = baseItemData.desc1
        table.insert(rewardData, rewardItem)
    end

    --经验数
    if (tmpArchiveData.xp > 0) then
        xpNum = xpNum + 1
    end
    --经验卡
    -- if (xpNum > 0) then
    --     local cardBaseData = GetDataCenterInfoTool("card_base", 69005)
    --     if (cardBaseData.resID ~= nil and cardBaseData.resID ~= "") then
    --         local xpData = {}
    --         xpData.icon = "png/role/" .. RoleResIDFilter(cardBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
    --         xpData.name = GetMultiLang("ml_PieceShopWindow&&expCard")
    --         xpData.count = xpNum
    --         xpData.bg = true
    --         xpData.desc = GetMultiLang("ml_PieceShopWindow&&expCardInfo")
    --         table.insert(rewardData, xpData)
    --     end
    -- end
    --经验卡
    if (xpNum > 0) then
        local xpData = {}
        xpData.icon = GetItemImageByID(69005)
        xpData.name = GetItemBaseInfoById(69005, "name")
        xpData.count = xpNum
        xpData.bg = true
        xpData.desc = GetMultiLang("ml_PieceShopWindow&&expCardInfo")
        table.insert(rewardData, xpData)
    end
    

    XCLOG("....重生数据:"..json4lua_encode(rewardData))
    RescenseFlag2 = true
    return rewardData
end

function CleanOneContainer3()
    CurRenascenceData = {}
    RescenceView5:deleteAllSubView()
    MainWindow_RightPart5_ItemStageView_Container:deleteAllSubView()
    MainWindow_RightPart5_CloseView:setHide(true)
end

--重生
function OnLingShouRenascenePress( self )
    if RescenseFlag2 == false then
        ShowFloatMessage(GetMultiLang("ml_LingShouWindow&&noneResetHero"),1.0)
        return
    end

    local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    local rescenceCost = GetGlobalSettingsValueByKey("lingshouResetCost")
    if rescenceCost == nil then
        rescenceCost = 10
    end
    XCLOG("RescenceCost .... " .. rescenceCost)
    XCLOG("playerCoin .... " .. playerCoin)

    if rescenceCost > playerCoin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
        return
    end
    ShowMessage(MainWindow, "tip", nil,GetMultiLang("ml_LingShouWindow&&resetMessageTip"), GetMultiLang("ml_PieceShopWindow&&reset1"), nil, SureToRescenceLingShou, nil)
    return
end

function UpdateLingShouPricesLabel()
    local rescenceCost = GetGlobalSettingsValueByKey("lingshouResetCost")
    if rescenceCost == nil then
        rescenceCost = 10
    end
    MainWindow_RightPart5_CostCount:setText(rescenceCost)  
end

function SureToRescenceLingShou()
    --接口调用
    local DataTable = {}
    DataTable[1] = "Item.resetLingshou"
    DataTable[2] = {CurRenasceneTable.dbId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "LingShouRescenceCallBack", 1)
end

function LingShouRescenceCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local dataStr = is:readUTF8()
    XCLOG("dataStr.........." .. dataStr)
    if ec == 0 then
        local tmpTable = json4lua_decode(dataStr)
        local targetCard = GetDataCenterInfoTool("UserArchive&&user_lingshou", CurRenasceneTable.dbId)
        XCLOG("targetCard : _ " .. tostring(json4lua_encode(targetCard)))
        targetCard.xp = 0
        targetCard.upgrade = 0
        targetCard.data = nil
        -- local lingShouId = targetCard.itemId
        -- local cid = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&cid")
        -- local idTab = GetDataFromDataCenterByKey("card_cid_2_id&&"..cid.."&&cardId")
        -- local skillId = GetDataFromDataCenterByKey("card_base&&"..idTab[1].."&&bigSkillId")
        -- targetCard.bigSkillId = skillId
        -- targetCard.cardId = idTab[1]

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( targetCard.id )
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID, bis, "AllHerosWindow" )

        AddLingShou(tmpTable.lingshou)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou&&"..CurRenasceneTable.dbId, json4lua_encode(targetCard))
        Addeffect(EffectView, EFFECT_TYPE_LIAN_HUA_LU, 1, "addHeroEffect", "RefiningEffectPlayEnd3", nil, 318, 482, 1)
        EffectView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end
    --播放特效
end

function RefiningEffectPlayEnd3( )
    XCLOG(" in RefiningEffectPlayEnd3 ")
    EffectView:setHide(true)

    CleanOneContainer3()
    RewardView5:setHide(true)

    CurRenasceneTable.dbId = nil
    XCLOG(" CurLingShouRewards : " .. tostring(json4lua_encode(CurLingShouRewards)))
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurLingShouRewards) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")

    MainWindow:setEnable(true)
end


function AddLingShou(peachs)
    if (peachs == nil) then
        peachs = {}
        return
    end

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
    local user_lingshou = json4lua_decode(json)
    user_lingshou[tostring(peachs.id)] = peachs
    DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou", json4lua_encode(user_lingshou))
end  

function CheckShowLingShouBtn()
    local channelId = getChannel()
    XCLOG("CheckShowLingShouBtn IsHideLingShou .... " .. tostring(IsHideLingShou()))
    if (IsHideLingShou() == false) then
        MainWindow_TopPart_item4:setHide(true)
        MainWindow_TopPart_item5:setHide(true)
        MainWindow_BtnView:setHide(true)
    else
        local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&lingshouRequireLevel");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            MainWindow_TopPart_item4:setHide(true)
            MainWindow_TopPart_item5:setHide(true)
            MainWindow_BtnView:setHide(true)
        end
    end

end

function OnLingShouRuleButtonPressed( self )
    MainWindow_LingShouShadeView:setHide(false)
end

function OnLingShouCloseBtnPressed( self )
    MainWindow_LingShouShadeView:setHide(true)
end

function InitLingShouRuleView( )
    local str1 = GetMultiLang("ml_LingShouWindow&&rule1")
    local str2 = GetMultiLang("ml_LingShouWindow&&rule2")
    local str3 = GetMultiLang("ml_LingShouWindow&&rule3")
    local str4 = GetMultiLang("ml_PieceShopWindow&&rule2_sf")
    local textHeight = 260

    local parentView = MainWindow_LingShouShadeView

    AddLabelView(parentView, "des", 0, textHeight, 640, 36, AlignCenter, "Default-30", 30, "FFFFFFFF", false,GetMultiLang("ml_PieceShopWindow&&resetRules"))

    textHeight = textHeight + 50

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "ffffffff", false, str1 )
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20
    local channelId = getChannel()
    if channelId == CHANNEL_ANDROID_SF or channelId == CHANNEL_ANDROID_SF2 or channelId == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        local tmpRt4 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str4 )
        tmpRt4:rtClear()
        tmpH = tmpRt4:rtAppendText(str4, "Default-22", 22, "ffffffff")
        tmpRt4:setSize(400, tmpH)
        textHeight = textHeight + tmpH + 20
    else
        local tmpRt2 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str2 )
        tmpRt2:rtClear()
        tmpH = tmpRt2:rtAppendText(str2, "Default-22", 22, "ffffffff")
        tmpRt2:setSize(400, tmpH)
        textHeight = textHeight + tmpH + 20
    end
    

    local tmpRt3 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str3 )
    tmpRt3:rtClear()
    tmpH = tmpRt3:rtAppendText(str3, "Default-22", 22, "ffffffff")
    tmpRt3:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20


end

function InitBottomScrollButtonTimer()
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
            TopScrollUpBtnTable[i]:setHide(false)
            TopScrollDownBtnTable[i]:setHide(false)
        else
            TopScrollUpBtnTable[i]:setHide(true)
            TopScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

-- ********************** 
-- 顶部标签 Touch Event
-- **********************
CurrentSelectedItem = 0

function OnItemButtonPress( self )
    local index = tonumber(self:getTag())
    SelectItemForTouch( index )
end

function SelectItemForTouch( index )
    if index == SELECTFORITEM_1 and index ~= CurrentSelectedItem then
        SelectItem_1()
        UnSelectItem_2()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        UnSelectItem_6()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_2 and index ~= CurrentSelectedItem then
        SelectItem_2()
        UnSelectItem_1()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        UnSelectItem_6()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_3 and index ~= CurrentSelectedItem then
        SelectItem_3()
        UnSelectItem_2()
        UnSelectItem_1()
        UnSelectItem_4()
        UnSelectItem_5()
        UnSelectItem_6()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_4 and index ~= CurrentSelectedItem then
        SelectItem_4()
        UnSelectItem_1()
        UnSelectItem_2()
        UnSelectItem_3()
        UnSelectItem_5()
        UnSelectItem_6()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_5 and index ~= CurrentSelectedItem then
        SelectItem_5()
        UnSelectItem_2()
        UnSelectItem_1()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_6()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_6 and index ~= CurrentSelectedItem then
        SelectItem_6()
        UnSelectItem_1()
        UnSelectItem_2()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        UnSelectItem_7()
    elseif index == SELECTFORITEM_7 and index ~= CurrentSelectedItem then
        SelectItem_7()
        UnSelectItem_1()
        UnSelectItem_2()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        UnSelectItem_6()
    else
        return
    end
end

function SelectItem_1()
    MainWindow_TopPart_item1_downBg:setHide(false)
    MainWindow_TopPart_item1_upBg:setHide(true)
    MainWindow_TopPart_item1_1:setTouchEnable(0)
    MainWindow_RightPart:setHide(false)
end
function UnSelectItem_1()
    MainWindow_TopPart_item1_downBg:setHide(true)
    MainWindow_TopPart_item1_upBg:setHide(false)
    MainWindow_TopPart_item1_1:setTouchEnable(1)
    MainWindow_RightPart:setHide(true)
end


function SelectItem_2()
    MainWindow_TopPart_item2_downBg:setHide(false)
    MainWindow_TopPart_item2_upBg:setHide(true)
    MainWindow_TopPart_item2_2:setTouchEnable(0)
    MainWindow_RightPart2:setHide(false)
end
function UnSelectItem_2()
    MainWindow_TopPart_item2_downBg:setHide(true)
    MainWindow_TopPart_item2_upBg:setHide(false)
    MainWindow_TopPart_item2_2:setTouchEnable(1)
    MainWindow_RightPart2:setHide(true)
end

function SelectItem_3()
    MainWindow_TopPart_item3_downBg:setHide(false)
    MainWindow_TopPart_item3_upBg:setHide(true)
    MainWindow_TopPart_item3_3:setTouchEnable(0)
    MainWindow_RightPart3:setHide(false)
end
function UnSelectItem_3()
    MainWindow_TopPart_item3_downBg:setHide(true)
    MainWindow_TopPart_item3_upBg:setHide(false)
    MainWindow_TopPart_item3_3:setTouchEnable(1)
    MainWindow_RightPart3:setHide(true)
end

function SelectItem_4()
    MainWindow_TopPart_item4_downBg:setHide(false)
    MainWindow_TopPart_item4_upBg:setHide(true)
    MainWindow_TopPart_item4_4:setTouchEnable(0)
    MainWindow_RightPart4:setHide(false)
end
function UnSelectItem_4()
    MainWindow_TopPart_item4_downBg:setHide(true)
    MainWindow_TopPart_item4_upBg:setHide(false)
    MainWindow_TopPart_item4_4:setTouchEnable(1)
    MainWindow_RightPart4:setHide(true)
end

function SelectItem_5()
    MainWindow_TopPart_item5_downBg:setHide(false)
    MainWindow_TopPart_item5_upBg:setHide(true)
    MainWindow_TopPart_item5_5:setTouchEnable(0)
    MainWindow_RightPart5:setHide(false)
end
function UnSelectItem_5()
    MainWindow_TopPart_item5_downBg:setHide(true)
    MainWindow_TopPart_item5_upBg:setHide(false)
    MainWindow_TopPart_item5_5:setTouchEnable(1)
    MainWindow_RightPart5:setHide(true)
end

function SelectItem_6()
    MainWindow_TopPart_item6_downBg:setHide(false)
    MainWindow_TopPart_item6_upBg:setHide(true)
    MainWindow_TopPart_item6_6:setTouchEnable(0)
    MainWindow_RightPart6:setHide(false)
end
function UnSelectItem_6()
    MainWindow_TopPart_item6_downBg:setHide(true)
    MainWindow_TopPart_item6_upBg:setHide(false)
    MainWindow_TopPart_item6_6:setTouchEnable(1)
    MainWindow_RightPart6:setHide(true)
end
function SelectItem_7()
    MainWindow_TopPart_item7_downBg:setHide(false)
    MainWindow_TopPart_item7_upBg:setHide(true)
    MainWindow_TopPart_item7_7:setTouchEnable(0)
    MainWindow_RightPart7:setHide(false)
end
function UnSelectItem_7()
    MainWindow_TopPart_item7_downBg:setHide(true)
    MainWindow_TopPart_item7_upBg:setHide(false)
    MainWindow_TopPart_item7_7:setTouchEnable(1)
    MainWindow_RightPart7:setHide(true)
end



-- Added by Chris
-- 宝物重生
currentSelectEquip2ArchiveDataForReborn = nil
function OnAddBaoWuBtnPressedForReborn()
    XCLOG("添加已经升星的宝物用来重生")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("null")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_ALLEQUIP2WINDOW_LIST_FILTER_UPSTAR, bis, "AllEquipment2Window")
    ShowWindowByName("AllEquipment2Window")
end

function UpdateEquip2RebornUI(archiveId)
    local archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment2", tostring(archiveId))
    currentSelectEquip2ArchiveDataForReborn = archiveData
    local starLv = archiveData.starLevel
    if (starLv == nil or starLv == 0) then
        return
    end

    -- UpdatePricesLabel(TargetHeroId)
    local UpStarConfig = GetDataCenterInfoTool("equipment2_star", starLv)
    MainWindow_RightPart6_CostCount:setText(tostring(UpStarConfig.rebornPrice))

    -- SetCardData(TargetHeroId)
    MainWindow_RightPart6_CloseView:setHide(false)
    AddEquip2ForReborn(archiveData)

    --     ShowRenasceneResultView()
    RewardViewEquip2Reborn:setHide(false)
    --     RefreshRenasceneResultView()
    RefreshRebornAndDecomposeRewardView(RescenceViewEquip2Reborn, GetEquip2RebornRewardListData())
end

Equipment2PieceConfig = nil
function FindTrumpPieceIdByTrumpId(trumpId)
    if Equipment2PieceConfig == nil then
       Equipment2PieceConfig = GetDataCenterInfoTool("equipment2_piece")
    end
    for key, value in pairs(Equipment2PieceConfig) do
        if (value.equipment2Id == trumpId) then
            return key
        end
    end
end

function FindTrumpPieceRequireNumByTrumpId(trumpId)
    if Equipment2PieceConfig == nil then
       Equipment2PieceConfig = GetDataCenterInfoTool("equipment2_piece")
    end
    for key, value in pairs(Equipment2PieceConfig) do
        if (value.equipment2Id == trumpId) then
            return value.requireNum
        end
    end
end



--宝物重生奖励
function GetEquip2RebornRewardListData()
    local rewardData = {}

    local rebornPieceReturnRate = GetGlobalSettingsValueByKey("RebornEquipment2ReturePieceRate")
    local rebornMaterialReturnRate = GetGlobalSettingsValueByKey("RebornEquipment2RetureMaterialRate")

    local starLv = currentSelectEquip2ArchiveDataForReborn.starLevel
    local Equipment2StarConfig = GetDataCenterInfoTool("equipment2_star")

    local esseSum = 0
    local silverSum = 0
    local xpSum = currentSelectEquip2ArchiveDataForReborn.xp

    local trumpPieceId = FindTrumpPieceIdByTrumpId(currentSelectEquip2ArchiveDataForReborn.itemId)
    local trumpPieceSum = 0
    local ItemTable = {}

    local configItem = nil
    for i = 1, starLv do
        configItem = Equipment2StarConfig[tostring(i)]
        esseSum = esseSum + configItem.point
        silverSum = silverSum + configItem.silver
        for k, v in pairs(configItem.materials) do
            local materialId = tonumber(k)
            if (materialId < 0) then
                trumpPieceSum = trumpPieceSum + v.value
            else
                local acc = ItemTable[k]
                if (acc == nil) then
                    acc = 0
                end
                acc = acc + v.value
                ItemTable[k] = acc
            end
        end
    end
  
    local esseItemBaseData = GetItemBaseDataByKey(81)
    local esseData = {}
    esseData.icon = ITEM_TYPE_TO_RES_PATH[esseItemBaseData.type] .. esseItemBaseData.icon
    esseData.name = esseItemBaseData.name
    esseData.count = math.floor(esseSum * rebornMaterialReturnRate)
    esseData.desc = esseItemBaseData.desc1
    local silverItemBaseData = GetItemBaseDataByKey(1)
    local silverData = {}
    silverData.icon = ITEM_TYPE_TO_RES_PATH[silverItemBaseData.type] .. silverItemBaseData.icon
    silverData.name = silverItemBaseData.name
    silverData.count = math.floor(silverSum * rebornMaterialReturnRate)
    silverData.desc = silverItemBaseData.desc1
    local xpItemBaseData = GetItemBaseDataByKey(31)
    local xpData = {}
    xpData.icon = ITEM_TYPE_TO_RES_PATH[xpItemBaseData.type] .. xpItemBaseData.icon
    xpData.name = xpItemBaseData.name
    xpData.count = math.floor(xpSum * rebornMaterialReturnRate)
    xpData.desc = xpItemBaseData.desc1
    local pieceItemBaseData = GetItemBaseDataByKey(trumpPieceId)
    local pieceData = {}
    pieceData.icon = ITEM_TYPE_TO_RES_PATH[pieceItemBaseData.type] .. pieceItemBaseData.icon
    pieceData.name = pieceItemBaseData.name
    pieceData.count = math.floor(trumpPieceSum * rebornPieceReturnRate)
    pieceData.desc = pieceItemBaseData.desc1

    table.insert(rewardData, esseData)
    table.insert(rewardData, silverData)
    table.insert(rewardData, xpData)
    table.insert(rewardData, pieceData)
    

    for itemId, sum in pairs(ItemTable) do
        local itemBaseData = GetItemBaseDataByKey(itemId)
        local matData = {}
        matData.icon = ITEM_TYPE_TO_RES_PATH[itemBaseData.type] .. itemBaseData.icon
        matData.name = itemBaseData.name
        matData.count = math.floor(sum * rebornMaterialReturnRate)
        matData.desc = itemBaseData.desc1
        table.insert(rewardData, matData)
    end
        
    XCLOG("....XXX 宝物重生数据:"..json4lua_encode(rewardData))
    return rewardData
end

function RefreshRebornAndDecomposeRewardView(bv, rewardData)
    PosX = 5
    PosY = 0
    index = 1
    -- RescenceView = MainWindow_RightPart2_RenasceneResultView_ExchangeResultView
    RescenceView = bv
    RescenceView:deleteAllSubView()
    local rewardListData = rewardData
    local len = #rewardListData
    if (len == 0) then
        RewardView2:setHide(true)
        return
    end
    CurCustomRewards2 = {}
    for i=1, len do 
        
        if index > 2 then
            PosX = 5
            PosY = PosY + 42
            index = 1
        end
        
        if (rewardListData[i].bg ~= nil) then
            AddImageView( RescenceView, "img", PosX, PosY, 40, 40, false, false, false, "png/ui/frames/item_bg.png", true)
        end 
        AddImageView( RescenceView, "img", PosX , PosY, 40, 40, false, false, false, rewardListData[i].icon, true)
        AddLabelView( RescenceView, "numberLabel", PosX + 45, 10 + PosY, 40, 22, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, rewardListData[i].name .. " x " .. rewardListData[i].count)
        index = index + 1
        PosX = PosX + 217 * (index - 1)
        

        CurCustomRewards2[i] = {}
        CurCustomRewards2[i].icon = rewardListData[i].icon
        CurCustomRewards2[i].count = rewardListData[i].count
        CurCustomRewards2[i].name = rewardListData[i].name
        CurCustomRewards2[i].desc = rewardListData[i].desc
    end
    XCLOG("CurCustomRewards2..."..json4lua_encode(CurCustomRewards2))
end

function AddEquip2ForReborn(archiveData)
    local iconW = 105
    local iconH = 105
    local baseview = nil

    baseview = MainWindow_RightPart6_ItemStageView_Container
    baseview:deleteAllSubView()

    local itemBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local bgUrl = ITEM_TYPE_TO_RES_PATH[itemBaseData.type] .. itemBaseData.icon
    XCLOG("ok in AddEquip2ForReborn ... bgUrl:" .. tostring(bgUrl))
    thisGroup:RetainImage(bgUrl)
    AddImageView(baseview, "icon", 0, 0, iconW, iconH, false, false, false, bgUrl, true)

    local starLv = archiveData.starLevel
    local yStep = 2
    local imgSize = 18
    local imgView = nil
    for i = 0, 4 do
        local imgIndex = starLv - i
        if (imgIndex > 0) then
            imgView = AddImageView(baseview, "starImg", 5, 2 + yStep + imgSize * i, imgSize, imgSize, false, false, false, starImageUrls[imgIndex], true)
        end
    end
end

function OnDeleteBtnForEquip2RebornClick(self)
    -- CleanOneContainer2()
    RescenceViewEquip2Reborn:deleteAllSubView()
    MainWindow_RightPart6_ItemStageView_Container:deleteAllSubView()
    MainWindow_RightPart6_CloseView:setHide(true)

    -- HideRenasceneResultView()
    RewardViewEquip2Reborn:setHide(true)
    MainWindow_RightPart6_CostCount:setText("0")
    currentSelectEquip2ArchiveDataForReborn = nil
end

function OnEquip2RebornBtnPressed(btn)
    if currentSelectEquip2ArchiveDataForReborn == nil then
        return
    end
    local PlayerInfoData = GetDataFromDataCenterByKey("UserArchive&&player_info")
    local UpStarConfig = GetDataCenterInfoTool("equipment2_star", currentSelectEquip2ArchiveDataForReborn.starLevel)
    local yuanbaoIsEnough = PlayerInfoData.coin >= UpStarConfig.rebornPrice
    if (yuanbaoIsEnough == false) then
        ShowFloatMessage(GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), 1)                
        return
    end
   
    local requestData = {}
	requestData[1] = "Item.rebornEquipment2"
	requestData[2] = {}
	requestData[2][1] = currentSelectEquip2ArchiveDataForReborn.id
    
	local requestDataJsonStr = json4lua_encode( requestData )
	XCLOG("ok in OnEquip2RebornBtnPressed .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnEquip2RebornBtnPressedCallBack", 1)
end

function OnEquip2RebornBtnPressedCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnEquip2RebornBtnPressedCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
        -- data:{"equip2":{"chanceAddon":0,"id":2130,"itemId":8302,"ownerId":0,"pos":0,"randomAttr":[],"starLevel":0,"xp":0}}

        currentSelectEquip2ArchiveDataForReborn.chanceAddon = data.equip2.chanceAddon
        currentSelectEquip2ArchiveDataForReborn.ownerId = data.equip2.ownerId
        currentSelectEquip2ArchiveDataForReborn.pos = data.equip2.pos
        currentSelectEquip2ArchiveDataForReborn.randomAttr = data.equip2.randomAttr
        currentSelectEquip2ArchiveDataForReborn.starLevel = data.equip2.starLevel
        currentSelectEquip2ArchiveDataForReborn.xp = data.equip2.xp
        currentSelectEquip2ArchiveDataForReborn.level = 0     
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. tostring(currentSelectEquip2ArchiveDataForReborn.id), json4lua_encode(currentSelectEquip2ArchiveDataForReborn))
        
        Addeffect(EffectView, "baowuchongsheng", 0, "addHeroEffect", "OnEquip2RebornEffectPlayEnd", nil, 318, 400, 1)
        EffectView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function OnEquip2RebornEffectPlayEnd()
    XCLOG("ok in OnEquip2RebornEffectPlayEnd... ")
    OnDeleteBtnForEquip2RebornClick()
    -- ShowFloatMessage("重生完成！", 1)
    ShowFloatMessage(GetMultiLang("ml_PieceShopWindow&&Equip2RebornFinished"), 1)     
    EffectView:setHide(true)
    MainWindow:setEnable(true)
end


-- ------------------
-- 宝物分解
-- ------------------
currentSelectEquip2ArchiveDataForDecompose = nil
function OnAddBaoWuBtnPressedForDecompose()
    XCLOG("添加已经升星的宝物用来分解")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("null")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_ALLEQUIP2WINDOW_LIST_FILTER_NOTUPSTAR, bis, "AllEquipment2Window")
    ShowWindowByName("AllEquipment2Window")
end

function UpdateEquip2DecomposeUI(archiveId)
    local archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment2", tostring(archiveId))
    currentSelectEquip2ArchiveDataForDecompose = archiveData

    -- UpdatePricesLabel(TargetHeroId)
    MainWindow_RightPart7_CostCount:setText(tostring(500))

    -- SetCardData(TargetHeroId)
    MainWindow_RightPart7_CloseView:setHide(false)
    AddEquip2ForDecompose(archiveData)

    --     ShowRenasceneResultView()
    RewardViewEquip2Decompose:setHide(false)
    --     RefreshRenasceneResultView()
    RefreshRebornAndDecomposeRewardView(RescenceViewEquip2Decompose, GetEquip2DecomposeRewardListData())
end

--宝物分解奖励
function GetEquip2DecomposeRewardListData()
    local rewardData = {}

    local decomposeXPReturnRate = GetGlobalSettingsValueByKey("DecomposeEquipment2ReturnExpRate")

    local xpSum = currentSelectEquip2ArchiveDataForDecompose.xp * 0.8
    local xpItemBaseData = GetItemBaseDataByKey(31)
    local xpData = {}
    xpData.icon = ITEM_TYPE_TO_RES_PATH[xpItemBaseData.type] .. xpItemBaseData.icon
    xpData.name = xpItemBaseData.name
    xpData.count = math.floor(xpSum * decomposeXPReturnRate)
    xpData.desc = xpItemBaseData.desc1
    table.insert(rewardData, xpData)

    local trumpPieceId = FindTrumpPieceIdByTrumpId(currentSelectEquip2ArchiveDataForDecompose.itemId)
    local pieceRequireNum = FindTrumpPieceRequireNumByTrumpId(currentSelectEquip2ArchiveDataForDecompose.itemId)
    local pieceItemBaseData = GetItemBaseDataByKey(trumpPieceId)
    local pieceData = {}
    pieceData.icon = ITEM_TYPE_TO_RES_PATH[pieceItemBaseData.type] .. pieceItemBaseData.icon
    pieceData.name = pieceItemBaseData.name
    pieceData.count = pieceRequireNum
    pieceData.desc = pieceItemBaseData.desc1
    table.insert(rewardData, pieceData)
            
    XCLOG("....XXX 宝物分解数据:"..json4lua_encode(rewardData))
    return rewardData
end

function AddEquip2ForDecompose(archiveData)
    local iconW = 105
    local iconH = 105
    local baseview = nil

    baseview = MainWindow_RightPart7_ItemStageView_Container
    baseview:deleteAllSubView()

    local itemBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local bgUrl = ITEM_TYPE_TO_RES_PATH[itemBaseData.type] .. itemBaseData.icon
    XCLOG("ok in AddEquip2ForReborn ... bgUrl:" .. tostring(bgUrl))
    thisGroup:RetainImage(bgUrl)
    AddImageView(baseview, "icon", 0, 0, iconW, iconH, false, false, false, bgUrl, true)
end

function OnDeleteBtnForEquip2DecomposeClick(self)
    -- CleanOneContainer2()
    RescenceViewEquip2Decompose:deleteAllSubView()
    MainWindow_RightPart7_ItemStageView_Container:deleteAllSubView()
    MainWindow_RightPart7_CloseView:setHide(true)

    -- HideRenasceneResultView()
    RewardViewEquip2Decompose:setHide(true)
    MainWindow_RightPart7_CostCount:setText("0")
    currentSelectEquip2ArchiveDataForDecompose = nil
end

function OnEquip2DecomposeBtnPressed(btn)
    if currentSelectEquip2ArchiveDataForDecompose == nil then
        return
    end
    local PlayerInfoData = GetDataFromDataCenterByKey("UserArchive&&player_info")
    local yuanbaoIsEnough = PlayerInfoData.coin >= 500
    if (yuanbaoIsEnough == false) then
        -- ShowFloatMessage("元宝不足", 1)
        ShowFloatMessage(GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), 1)     
        return
    end
   
    local requestData = {}
	requestData[1] = "Item.decomposeEquipment2"
	requestData[2] = {}
	requestData[2][1] = currentSelectEquip2ArchiveDataForDecompose.id
    
	local requestDataJsonStr = json4lua_encode( requestData )
	XCLOG("ok in OnEquip2DecomposeBtnPressed .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnEquip2DecomposeBtnPressedCallBack", 1)
end

function OnEquip2DecomposeBtnPressedCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnEquip2DecomposeBtnPressedCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
       
        local allEquip2DataString = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
        XCLOG("ok in OnEquip2DecomposeBtnPressedCallBack BEFORE  .." .. allEquip2DataString)
        local allEquip2Data = json4lua_decode( allEquip2DataString )
        allEquip2Data[tostring(currentSelectEquip2ArchiveDataForDecompose.id)] = nil
        -- table.remove(allEquip2Data , tostring(currentSelectEquip2ArchiveDataForDecompose.id))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2", json4lua_encode(allEquip2Data))
        XCLOG("ok in OnEquip2DecomposeBtnPressedCallBack AFTER  .." .. json4lua_encode(allEquip2Data))
                
        Addeffect(EffectView, "baowufenjie", 0, "addHeroEffect", "OnEquip2DecomposeEffectPlayEnd", nil, 318, 400, 1)
        EffectView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function OnEquip2DecomposeEffectPlayEnd()
    XCLOG("ok in OnEquip2DecomposeEffectPlayEnd... ")
    OnDeleteBtnForEquip2DecomposeClick()
    -- ShowFloatMessage("分解完成！", 1)
    ShowFloatMessage(GetMultiLang("ml_PieceShopWindow&&Equip2DecomposeFinished"), 1) 
    EffectView:setHide(true)
    MainWindow:setEnable(true)
end


-- [
--     {"desc":"Dùng để thăng cấp kỹ năng","count":10,"name":"Yếu Quyết","icon":"png/item/material/Mijiduanzhang_01.png"},
--     {"desc":"Dùng thăng cấp kỹ năng","count":5,"name":"Bí Tịch","icon":"png/item/material/Mijicanye_01.png"},
--     {"desc":"Vật liệu tăng sao Võ Hiệp","count":368,"name":"Huyền Ngọc","icon":"png/item/material/Shengxing_05.png"},
--     {"desc":"Dùng tăng sao, ghép thành võ hiệp Đoàn Dự","count":48,"name":"Mảnh Đoàn Dự","icon":"png/item/card_piece/Duyu_01.png"},
--     {"desc":"Dùng để đột phá Võ Hiệp","count":42,"name":"Thần Đan","icon":"png/item/other/Tupodan_01.png"},
--     {"name":"Thẻ EXP","desc":"Tăng EXP cho Võ Hiệp","bg":true,"count":1,"icon":"png/role/exp1/portrait/3.png"},
--     {"desc":"Dùng để thăng cấp và tăng sao Võ Hiệp","count":3088640,"name":"Gạo","icon":"png/item/resource/Liang_shi_01.png"}
-- ]