

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0

ItemWidth    = 85
ItemHeight   = 85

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

EFFECT_TYPE_SELECTED = "UI-XZ"
EFFECT_TYPE_QIANGHUA = "UI-qianghuadengji"
EFFECT_TYPE_UPGRADE = "UI-shengjiechenggongxg"
EFFECT_TYPE_UPGRADE_ICON = "UI-tubiaochengong"


EFFECT_TYPE_MAGICS = {}
EFFECT_TYPE_MAGICS[1] = "UI-fulinglv"
EFFECT_TYPE_MAGICS[2] = "UI-fulinglan"
EFFECT_TYPE_MAGICS[3] = "UI-fulingzi"
EFFECT_TYPE_MAGICS[4] = "UI-fulingcheng"
EFFECT_TYPE_MAGICS[5] = "UI_lingfu"
EFFECT_TYPE_ADD_MAGIC = "UI-fulingchenggong"
EFFECT_TYPE_AUTO_STRENGTHEN = "UI-qianghchenggong"


--EQUIP_BTN_TYPE_HAT = "EquipmentHat"
--EQUIP_BTN_TYPE_WEAPEN = "EquipmentWeapen"
--EQUIP_BTN_TYPE_ARMOR = "EquipmentArmor"
--EQUIP_BTN_TYPE_BELT = "EquipmentBelt"
--EQUIP_BTN_TYPE_MAGIC_WEAPEN = "EquipmentMagicWeapen"

EQUIP_BTN_TYPE_HAT = 1
EQUIP_BTN_TYPE_WEAPEN = 2
EQUIP_BTN_TYPE_ARMOR = 3
EQUIP_BTN_TYPE_BELT = 4
EQUIP_BTN_TYPE_MAGIC_WEAPEN = 5

EQUIP_STRING_TO_INT = {}
EQUIP_STRING_TO_INT["EquipmentHat"] = 1
EQUIP_STRING_TO_INT["EquipmentWeapen"] = 2
EQUIP_STRING_TO_INT["EquipmentArmor"] = 3
EQUIP_STRING_TO_INT["EquipmentBelt"] = 4
EQUIP_STRING_TO_INT["EquipmentMagicWeapen"] = 5

CurEquipType = nil
HeroPlayArrows = {}
EquipPlayArrows = {}
GemPlayArrows = {}

EquipArrowUd = {
    [EQUIP_BTN_TYPE_HAT] = 1,
    [EQUIP_BTN_TYPE_WEAPEN] = 2,
    [EQUIP_BTN_TYPE_ARMOR] = 3,
    [EQUIP_BTN_TYPE_BELT] = 4,
    [EQUIP_BTN_TYPE_MAGIC_WEAPEN] = 5
}

ColorArrowUrl = {}
ColorArrowUrl[1] = "png/ui/frames/green_arrow.png"
ColorArrowUrl[2] = "png/ui/frames/blue_arrow.png"
ColorArrowUrl[3] = "png/ui/frames/purple_arrow.png"
ColorArrowUrl[4] = "png/ui/frames/orange_arrow.png"
ColorArrowUrl[5] = "png/ui/frames/yellow_arrow.png"

QUICK_BUY_EQUIP_ID = {}
QUICK_BUY_EQUIP_ID[1] = "1001"
QUICK_BUY_EQUIP_ID[2] = "1011"
QUICK_BUY_EQUIP_ID[3] = "1021"
QUICK_BUY_EQUIP_ID[4] = "1031"
QUICK_BUY_EQUIP_ID[5] = "1017"
QUICK_BUY_EQUIP_ID[6] = "1021"

GEM_BASE_URL = "png/item/gem/"
EQUIP_BASE_URL = "png/item/equip/"
MATERiAL_BASE_URL = "png/item/material/"

LastWindowName = nil
TargetData = nil
TargetHeroId = nil
TargetEquipPart = nil
TargetTag = nil
TargetLastWindowBack = nil
EquipGemFlag = nil
EquipMagicFlag = false
HasEquipHeroKey = nil
EmptyEquipHeroKey = nil
ScrollPosition = nil
TargetChangedFlag = false
ShowVipUpFlag = false

NewGuideBuy1Step = 0
NewGuideStrengthenStep = 0

AddEmptyEquipFlag = false
ShowUpgradeEquipFlag = false

UnloclIconOldX = 0
UnloclIconOldY = 0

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

    HeroContainer:scrollToTop()
    XCLOG("~1")
    InitView()
    XCLOG("~2")
    AnimationOnShow()
    XCLOG("~3")
    InitBg()

    XCLOG("~4")



    --非向导进入  踢出去
    GetNewGuideStep()
    if (NewGuideStep == 0) then

        local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
        local tmpInfo = json4lua_decode( json )

        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_EquipmentWindow&&checkNoGuideIn", 1, tmpInfo.value), nil, nil, OnGoBackButtonPressed, nil, false)
    end



end

function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

end

function onHide()
    XCLOG("Equipment OnHide!")

    SyntheticBtnHide(true)
    ArrowPlayFlag = false
    HeroPlayArrows = {}
    EquipPlayArrows = {}
    GemPlayArrows = {}
    HeroData = nil
    LastHeroIconKey = nil
    FirstHeroKey = nil

    if (TargetChangedFlag == true) then

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( TargetHeroId )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )
    end


    TargetEquipPart = nil
    TargetTag = nil
    TargetHeroId = nil
    TargetLastWindowBack = nil
    EquipGemFlag = false
    EquipMagicFlag = false
    HasEquipHeroKey = nil
    EmptyEquipHeroKey = nil
    NewGuideStep = nil
    OldEffectValue = nil
    TargetChangedFlag = false

    if (NewGuideStrengthenStep > 0) then
        ClearRookieGuideMask()
        NewGuideStrengthenStep = 0
    end

    NewGuideBuy1Step = 0
    NewGuideStrengthenStep = 0

    thisGroup:ReleaseAllDynamicImage()
    CurSoulData = nil


    NeedMaterialData = nil
    LastMaterialData = {}

    NeedGemsCount = -1
    LastGemData = {}

    XCLOG( "Onhide CheckCanAddEquipTimes")
    CheckCanAddEquipTimes = 0
    LastMagicData = nil
    AddEmptyEquipFlag = false
    CurEmptyEquipData = {}
    ShowUpgradeEquipFlag = false

    OpenSpecialWindow = nil

    RefreshEquipNewPoint()
    MainWindow:setEnable(true)

end

function onLoad()
	GeneralInitialization()
    InitButtonTimer()
    -- InitHoldButtonTimer()
end

ChannelId = nil
function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    ChannelId = getChannel()
    LeftPartView = MainWindow_TopLeftPanel
    RightPartView = MainWindow_TopRightPanel

    HeroContainer = MainWindow_TopRightPanel_HeroContainer
    EquipSelectedIcon = MainWindow_TopRightPanel_MainPanel_EquipSelectedIcon
    BuyEquipView = MainWindow_TopRightPanel_MainPanel_BuyEquipView
    EmptyEquipView = MainWindow_TopRightPanel_MainPanel_EmptyEquipView
    QuickBuyContainer = MainWindow_TopRightPanel_MainPanel_BuyEquipView_QuickBuyContainer
    ChangeEquipView = MainWindow_TopRightPanel_MainPanel_ChangeEquipView
    ChangeViewBagList = MainWindow_TopRightPanel_MainPanel_ChangeEquipView_BagList
    StrengthenView = MainWindow_TopRightPanel_MainPanel_StrengthenView
    StrengthenPagesView = MainWindow_TopRightPanel_MainPanel_StrengthenView_StrengthenPagesView
    GemList = MainWindow_TopRightPanel_MainPanel_StrengthenView_GemList
    QuickBuySelectView = MainWindow_TopRightPanel_MainPanel_BuyEquipView_QuickBuySelectView
    EquipSelectView = MainWindow_TopRightPanel_MainPanel_EquipSelectView
    BuyNowBtn = MainWindow_TopRightPanel_MainPanel_BuyEquipView_BuyNowBtn
    EquipNowBtn = MainWindow_TopRightPanel_MainPanel_ChangeEquipView_EquipNowBtn



    ColorArrowView = MainWindow_BottomItemPanel_ColorArrowView
    BottomIconView = MainWindow_BottomItemPanel_BottomIconView
    StrengthenArrow = MainWindow_BottomItemPanel_StrengthenArrow
    StrengthenIconInfo = MainWindow_BottomItemPanel_StrengthenIconInfo
    BottomItemName = MainWindow_BottomItemPanel_ItemName
    BottomItemUsage = MainWindow_BottomItemPanel_ItemUsage
    BottomMagicAttrib = MainWindow_BottomItemPanel_MagicAttrib
    BottomGemUsage = MainWindow_BottomItemPanel_GemUsage
    AvailableLevelTitle = MainWindow_BottomItemPanel_AvailableLevelTitle
    AvailableLevel = MainWindow_BottomItemPanel_AvailableLevel
    BottomCountTitle = MainWindow_BottomItemPanel_CountTitle
    BottomCount = MainWindow_BottomItemPanel_Count
    GetItemBtn = MainWindow_BottomItemPanel_GetItemBtn
    RemoveGemBtn = MainWindow_BottomItemPanel_RemoveGemBtn
    RemoveEquipBtn = MainWindow_BottomItemPanel_RemoveEquipBtn
    SyntheticBtn = MainWindow_BottomItemPanel_SyntheticBtn
    StrengthenIconInfo = MainWindow_BottomItemPanel_StrengthenIconInfo
    BottomBlackMask = MainWindow_BottomItemPanel_BottomBlackMask
    BottomItemInfo = MainWindow_BottomItemPanel_ItemInfo
    BottomPrice = MainWindow_BottomItemPanel_Price

    BigEffectView = MainWindow_BigEffectView
    QuickBuyCostNum = MainWindow_TopRightPanel_MainPanel_BuyEquipView_CostNum
    QuickBuyCoinIcon = MainWindow_TopRightPanel_MainPanel_BuyEquipView_CoinIcon
    QuickBuyEquipInfo = MainWindow_TopRightPanel_MainPanel_BuyEquipView_EquipInfo

    GoPvpView = MainWindow_TopRightPanel_MainPanel_GoPvpView
    BackButton = MainWindow_TopLeftPanel_BackButton
    LeftBtnBg2 = MainWindow_BottomItemPanel_LeftBtnBg2

    PanelTopView = MainWindow_TopRightPanel_PanelTopView
    TopSoulBtnOn = MainWindow_TopRightPanel_PanelTopView_TopSoulBtnOn
    TopGemBtnOn = MainWindow_TopRightPanel_PanelTopView_TopGemBtnOn
    TopStrengthenBtnOn = MainWindow_TopRightPanel_PanelTopView_TopStrengthenBtnOn
    UnloclIcon = MainWindow_TopRightPanel_PanelTopView_UnlockIcon

    LeftBtnBg2:setHide(true)



    EquipBtns = {
        [EQUIP_BTN_TYPE_HAT] = MainWindow_TopRightPanel_MainPanel_EquipmentHat,
        [EQUIP_BTN_TYPE_WEAPEN] = MainWindow_TopRightPanel_MainPanel_EquipmentWeapen,
        [EQUIP_BTN_TYPE_ARMOR] = MainWindow_TopRightPanel_MainPanel_EquipmentArmor,
        [EQUIP_BTN_TYPE_BELT] = MainWindow_TopRightPanel_MainPanel_EquipmentBelt,
        [EQUIP_BTN_TYPE_MAGIC_WEAPEN] = MainWindow_TopRightPanel_MainPanel_EquipmentMagicWeapen
    }


    EquipContainer = {
        [EQUIP_BTN_TYPE_HAT] = MainWindow_TopRightPanel_MainPanel_HatContainer,
        [EQUIP_BTN_TYPE_WEAPEN] = MainWindow_TopRightPanel_MainPanel_WeapenContainer,
        [EQUIP_BTN_TYPE_ARMOR] = MainWindow_TopRightPanel_MainPanel_ArmorContainer,
        [EQUIP_BTN_TYPE_BELT] = MainWindow_TopRightPanel_MainPanel_BeltContainer,
        [EQUIP_BTN_TYPE_MAGIC_WEAPEN] = MainWindow_TopRightPanel_MainPanel_MagicWeapenContainer
    }


    EquipRedPointImgs = {
        [1] = MainWindow_TopRightPanel_MainPanel_EquipRedPoint1,
        [2] = MainWindow_TopRightPanel_MainPanel_EquipRedPoint2,
        [3] = MainWindow_TopRightPanel_MainPanel_EquipRedPoint3,
        [4] = MainWindow_TopRightPanel_MainPanel_EquipRedPoint4,
        [5] = MainWindow_TopRightPanel_MainPanel_EquipRedPoint5
    }

    ScrollUpBtnTable = {
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollUpButton_UpButton1,
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollUpButton_UpButton2,
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollUpButton_UpButton3
    }

    ScrollDownBtnTable = {
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollDownButton_DownButton1,
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollDownButton_DownButton2,
        MainWindow_TopRightPanel_MainPanel_StrengthenView_ScrollDownButton_DownButton3
    }


    UnloclIcon:setTouchEnable(0)
    UnloclIcon:setHide(true)
    UnloclIconOldX = UnloclIcon:getX()
    UnloclIconOldY = UnloclIcon:getY()

    BuyEquipView:setHide(true)



    BaseBtnX = EquipSelectedIcon:getX()
    BaseBtnY = EquipSelectedIcon:getY()

    OldBottomItemUsageX = BottomItemUsage:getX()

    OldBottomItemInfoX = BottomItemUsage:getX()

    Addeffect(QuickBuySelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2, ItemHeight/2, 1)


    PagesView = AddPagesView(StrengthenPagesView, "pagesView", 0, 0, 375, 817, false, false, kPagesViewLayoutFlat)
    CreateStrengthenView()
    PagesView:setPageSwipeMode(true)
    PagesView:setPageFlipEventID(EVENT_PAGE_FLIP)

    PagesView:toggleSwipeAction(false)


    InitXmlAllText()
    CheckVersion()
    AnimateOnShowInitialization()

    TimerInitialization()

    FontText = {}
    FontText[1] = GetMultiLang("ml_EquipmentWindow&&blue")
    FontText[2] = GetMultiLang("ml_EquipmentWindow&&purse")
    FontText[3] = GetMultiLang("ml_EquipmentWindow&&orange")
    FontText[4] = GetMultiLang("ml_EquipmentWindow&&red")
    FontText[5] = GetMultiLang("ml_EquipmentWindow&&red")
    FontText[6] = GetMultiLang("ml_EquipmentWindow&&red")
end


--新版本 去掉上方宝石按钮
function CheckVersion(  )
    if (GetGemChannels() == true) then
        MainWindow_TopRightPanel_PanelTopView_TopGemBtnOn:setHide(true)
        MainWindow_TopRightPanel_PanelTopView_GemBtn:setHide(true)

        local gapX = 20
        MainWindow_TopRightPanel_PanelTopView_SoulBtn:setX(MainWindow_TopRightPanel_PanelTopView_SoulBtn:getX() + gapX)
        MainWindow_TopRightPanel_PanelTopView_StrengthenBtn:setX(MainWindow_TopRightPanel_PanelTopView_StrengthenBtn:getX() + gapX)

        MainWindow_TopRightPanel_PanelTopView_TopSoulBtnOn:setX(MainWindow_TopRightPanel_PanelTopView_TopSoulBtnOn:getX() + gapX)
        MainWindow_TopRightPanel_PanelTopView_TopStrengthenBtnOn:setX(MainWindow_TopRightPanel_PanelTopView_TopStrengthenBtnOn:getX() + gapX)
    end
end

function InitXmlAllText(  )
    MainWindow_TopRightPanel_MainPanel_EmptyEquipView_BuyInfo:setText(GetMultiLang("ml_EquipmentWindow&&noEquipTip1"))
    MainWindow_TopRightPanel_MainPanel_EmptyEquipView_Info1:setText(GetMultiLang("ml_EquipmentWindow&&noEquipTip2"))
    MainWindow_TopRightPanel_MainPanel_GoPvpView_BuyInfo:setText(GetMultiLang("ml_EquipmentWindow&&noEquipTip1"))
    MainWindow_TopRightPanel_MainPanel_GoPvpView_Info1:setText(GetMultiLang("ml_EquipmentWindow&&noEquipTip3"))
    MainWindow_TopRightPanel_MainPanel_GoPvpView_Info2:setText(GetMultiLang("ml_EquipmentWindow&&noEquipTip4"))
    MainWindow_TopRightPanel_MainPanel_ChangeEquipView_CanChangeInfo:setText(GetMultiLang("ml_EquipmentWindow&&canEquipInBag"))
    MainWindow_BottomItemPanel_AvailableLevelTitle:setText(GetMultiLang("ml_EquipmentWindow&&useLevel"))
    MainWindow_BottomItemPanel_CountTitle:setText(GetMultiLang("ml_BagWindow&&type"))
    MainWindow_BottomItemPanel_PriceTitle:setText(GetMultiLang("ml_BagWindow&&sellPrice"))
    MainWindow_BottomItemPanel_BottomBlackMask_AddGemInfo:setText(GetMultiLang("ml_EquipmentWindow&&inlayTip"))
    MainWindow_TopLeftPanel_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_EndBattleWindow&&equipOpen"))
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

LoseBattleWindowName = nil
OpenSpecialWindow = nil
function onEvent(msgid, is)

    if msgid == EVENT_JUMP_TO_EQUIP_WINDOW then
        --跳转到指定装备，onshow之前发
        local jsonData = is:readUTF8()
        setTargetData(jsonData)

    elseif msgid == EVENT_JUMP_TO_EQUIP_GEM then
        --跳转到宝石，onshow之前发
        if (GetGemChannels() ~= true) then
            EquipGemFlag = true
        end

    elseif msgid == EVENT_JUMP_TO_EQUIP_MAGIC then
        --跳转到附灵，onshow之前发
        XCLOG(" in EVENT_JUMP_TO_EQUIP_MAGIC")
        EquipMagicFlag = true

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        if (JumpFlag ~= true) then
            local windowName = is:readUTF8()
            if (windowName ~= "EndBattleWindow") then
                LastWindowName = windowName
            end
        end

    elseif msgid == EVENT_PAGE_FLIP then
        --上方标签自动适应页面，暂时不用
        RefreshJumpBtn()

    elseif msgid == EVENT_SEND_SMALL_BAG_SELECT_ID then
        --选择灵符后的回调，告知本页面选择列哪个灵符
        local id = is:readUTF8()
        SmallBagCallBack(id)

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_INIT_EQUIP_RED_POINT then
        --初始化HomeWindow的小红点
        RefreshEquipNewPoint()

    elseif msgid == EVENT_REFRESH_TEAM then
        --队伍变更  刷新HomeWindow红点
        RefreshEquipNewPoint()
        NeedMaterialData = nil
        LastMaterialData = {}
        -- CheckCanAddEquipTimes = -1

    elseif msgid == EVENT_REFRESH_EQUIP_RED_POINT then
        --获得某个装备后，刷新HomeWindow红点，单刷
        local keyArrStr = is:readUTF8()
        local keyArr = json4lua_decode(keyArrStr)
        XCLOG("keyArrStr : " .. keyArrStr)
        FillOneEmptyEquip(keyArr)

    elseif msgid == EVENT_SET_EQUIPMENT_WINDOW_TAG then
        --设置标签页，在onshow之前发
        TargetTag = is:readInt()

    elseif msgid == EVENT_SEND_MATERIAL_ITEM then
        --获得新材料后，判断当前是否有装备可以进阶，返回true或false（显示底部提示条用）
        XCLOG("ok in  EVENT_SEND_MATERIAL_ITEM")
        if (GetGemChannels() == true) then
            return
        end
        local len = is:readInt()
        local tmpTable = {}
        for i=1, len do
            table.insert(tmpTable, is:readUTF8())
        end

        CheckShowUpEquipTip(tmpTable)

    elseif msgid == EVENT_SEND_MAGIC_ITEM then
        XCLOG("ok in  EVENT_SEND_MAGIC_ITEM")
        --获得新灵符后，判断当前是否可以附灵，返回true或false（显示底部提示条用）
        local len = is:readInt()
        local tmpTable = {}
        for i=1, len do
            table.insert(tmpTable, is:readUTF8())
        end

        CheckShowCanAddMagicTip(tmpTable)

    elseif msgid == EVENT_SEND_GEM_ITEM then
        XCLOG("ok in  EVENT_SEND_GEM_ITEM")
        --获得新宝石，判断当前是否可以镶嵌，返回true或false（显示底部提示条用）
        --宝石功能本身暂时停用
        local len = is:readInt()
        local tmpTable = {}
        for i=1, len do
            table.insert(tmpTable, is:readUTF8())
        end

        CheckShowCanAddGemTip(tmpTable)

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG(" EVENT_GAME_LOG_OUT  ")
        NeedMaterialData = nil
        LastMaterialData = {}
        LastMagicData = nil
        -- CheckCanAddEquipTimes = -1
        CurEmptyEquipData = {}


    elseif msgid == EVENT_ADD_EMPTY_EQUIP then
        XCLOG("EVENT_ADD_EMPTY_EQUIP")
        --穿戴装备模式 （默认选中可以穿装备的武侠 和 位置），在onshow之前发
        AddEmptyEquipFlag = true

    elseif msgid == EVENT_SHOW_UPGRADE_EQUIP then
        XCLOG("EVENT_SHOW_UPGRADE_EQUIP")
        --升装备模式 （默认选中可升装备的武侠 和 位置），在onshow之前发
        ShowUpgradeEquipFlag = true

    elseif msgid == EVENT_UP_FIGHT_ON_LOSE_BATTLE then
        XCLOG("in EVENT_UP_FIGHT_ON_LOSE_BATTLE ")
        --根据战斗失败底部条传来的类型 检测提升战力的方式，把结果发给底部条
        local tmpType = is:readInt()
        LoseBattleWindowName = is:readUTF8()
        CheckUpFightOnLoseBattle(tmpType)

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        --如果设置了这个参数，点击返回按钮会返回这个面板
        OpenSpecialWindow = is:readUTF8()

    end
end


function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()

	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw

	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )

end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "CheckNewGuide", 0)

end


--检测新手向导
function CheckNewGuide()

    StartNewGuideMode()

    XCLOG (">>>>> 1")
    if (NewGuideStep == 1) then
    XCLOG (">>>>> 2")
        local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
        local user_equipment = nil
        if (json ~= nil) then
            user_equipment = json4lua_decode(json)
        end

        if (user_equipment ~= nil) then
            for key, value in pairs(user_equipment) do
                if (value.itemId == 1011) then
                    return
                end
            end
        end
        XCLOG (">>>>> 3")
        NewGuideStep = NEW_GUIDE_EQUIP_STRENGTHEN2

        RequestBackEndToRecordNewGuideStep()
        NewGuideStep = NEW_GUIDE_EQUIP_FINAL

        XCLOG (">>>>> 4")
        -- 直接可以进入技能引导

    end

    StartLevelGuideMode()
end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()

	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end


--退出
function OnHideTweenComplete( ft, c, ud )
    if (OpenSpecialWindow ~= nil) then

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( OpenSpecialWindow )
        -- bos:writeBool(true)
        -- bos:writeBool(true)
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
        
        -- thisGroup:setHide(true)

        ShowWindowByName( "Arena", true )

    else
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
    AnimateOnShowInitialization()

end


--初始化view
function InitView()

    MainWindow:setEnable(true)

    --各种数据
    InitData()
    XCLOG("InitView 1")
    --添加武侠到list
	AddHeroToList()
    XCLOG("InitView 2")
    --添加选中效果 调用点击武侠选中默认武侠
    OnHeroItemClicked()
    XCLOG("InitView 3")


    if (EquipGemFlag) then
        TargetTag = 3
    end

    if (EquipMagicFlag) then
        TargetTag = 2
    end

    --转换页签
    ChangePageTag()

end

--转换页签
function ChangePageTag()
    if (TargetTag == nil) then
        TargetTag = 1
    end

    if (TargetTag == 1) then
        PagesView:setCurrentPage(SPageId)
    elseif (TargetTag == 2) then
        PagesView:setCurrentPage(MPageId)
    elseif (GetGemChannels() ~= true) then
        PagesView:setCurrentPage(GPageId)
    end
    RefreshJumpBtn()

end


function InitData()
	XCLOG( "Enter InitData1")
    InitHeroData()
    XCLOG( "Enter InitData2")
    InitEquipData()
    XCLOG( "Enter InitData3")
    InitPlayerData()
    XCLOG( "Enter InitData4")
    InitUserLevelData()
    XCLOG( "Enter InitData5")
    InitGemData()
    XCLOG( "Enter InitData6")
    RefreshCurEmptyEquipData()
end


CurEmptyEquipData = {}
--获取当前空的装备数据  用于小红点
function RefreshCurEmptyEquipData()

    CurEmptyEquipData = {}

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment")
    local userEquipKey = nil
    if (json ~= nil) then
        userEquipKey = json4lua_decode(json)
        XCLOG("RefreshCurEmptyEquipData json : " .. json)
    end
    if (userEquipKey == nil) then
        userEquipKey = {}
    end

    local itemId = nil
    local part = nil
    local ownerId = 0
    local archiveData = nil
    local len = #userEquipKey
    for i=1, len do

        archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment", userEquipKey[i])
        if (archiveData ~= nil) then
            ownerId = archiveData.ownerId

            if (ownerId == 0) then
                itemId = archiveData.itemId
                XCLOG("itemId : " .. itemId)
                part = GetDataCenterInfoTool("item_equipment", itemId .. "&&part")
                CurEmptyEquipData[tostring(part)] = true
            end
        end
    end

    XCLOG("CurEmptyEquipData : " .. tostring(json4lua_encode(CurEmptyEquipData)))

end


--初始化 武侠数据
function InitHeroData()


    Heros = {}
    HerosArr = {}
    ArchiveHeroData = {}

    local userFormation = {}
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    if jsonStr~=nil then
        userFormation = json4lua_decode( jsonStr )
    end

    local heroJson = nil
    local heroData = nil
    local index = 1
    local curTeamId = userFormation.currId + 1
    local curTeam = userFormation.data[curTeamId]
    local len = #curTeam
    for i=1, len do

        if (curTeam[i] ~= 0) then

            local value = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i])
            local key = tostring(value.id)
            ArchiveHeroData[key] = value

            heroJson = DataCenterGetUserArchiveObjectString("card_base&&" .. value.cardId)
            heroData = json4lua_decode( heroJson )

            if (heroData.operationType ~= 1) then

                Heros[key] = heroData
                Heros[key].archiveId = key

                HerosArr[index] = heroData
                HerosArr[index].teamId = 1
                HerosArr[index].xp = value.xp 

                index = index + 1

            end

        end
    end
end


function SortHeroFunc(a, b)

    if a.teamId ~= b.teamId then
        return a.teamId < b.teamId
    elseif a.sortId ~= b.sortId then
        return a.sortId < b.sortId
    else
        return a.xp > b.xp
    end
end


function SetTeamId(userFormation)


    local curTeamId = userFormation.currId + 1
    local curTeam = userFormation.data[curTeamId]
    local len = #curTeam
    for i=1, len do
        heroData = ArchiveHeroData[tostring(curTeam[i])]
        if (heroData ~= nil and heroData.teamId ~= 1) then

            heroData.teamId = 1
        end
    end

    local curTeam2 = userFormation.partner[curTeamId]
    local len2 = #curTeam2
    for i=1, len2 do
        heroData = ArchiveHeroData[tostring(curTeam2[i])]
        if (heroData ~= nil and heroData.teamId ~= 2) then

            heroData.teamId = 2
        end
    end

end



function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode( json )
end

function InitUserLevelData()

    local json = DataCenterGetUserArchiveObjectString("user_level&&" .. PlayerInfoData.level)
    UserLevelData = json4lua_decode( json )
end


--添加武侠到list
function AddHeroToList()
    HeroItemWidth    = 105
    HeroItemHeight   = 105
    GapX             = 10
    GapY             = 10
    RowHeight        = 105
    RowWidth         = 565

    NextItemX        = 0
    HeroListRowY     = 0
    HeroIndex        = 0
    HeroItemOffsetX  = 0
    HeroItemOffsetY  = 0

--    HeroData = {}
    HeroIconView = {}
    HeroArrowView = {}

    local i = 1
    local j = 1

    HeroItemOffsetX = 26
    HeroContainer:deleteAllSubView()
    local len = #HerosArr

    for k=1, len do

        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, HerosArr[k].archiveId, i .. j, HerosArr[k])
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX

        j = j + 1

        if (j > 1) then
        HeroItemOffsetX = 26
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY

        j = 1
        i = i + 1
        end

    end

    HeroContainer:setSize(HeroContainer:getWidth(), HeroContainer:getHeight())


end


--添加一个武侠
function AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight,HeroKey,ButtonID, data)

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]

    local baseview = AddView( HeroContainer, "itembaseview", HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight, false, false )

    local qualityType = ""

    if data.talent <= 10 then
        qualityType = CARD_QUALITY_TYPE_GREEN
    elseif data.talent < 13 then
        qualityType = CARD_QUALITY_TYPE_BLUE
    elseif data.talent < 15 then
        qualityType = CARD_QUALITY_TYPE_PURPLE
    else
        qualityType = CARD_QUALITY_TYPE_ORANGE
    end

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then

        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png

        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl, true)

    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)


    local redPoint = nil
    if (data.teamId == 1) then
        local SelectPartyIcon = AddImageView(baseview, "partyIcon",58, 0,  41, 43, false, false, false, "png/ui/icons/team_flag.png", true)
        redPoint = AddImageView(baseview, "redPoint",3, 3, 20, 20, false, false, false, "png/ui/icons/topleft_red.png", true)
        redPoint:setHide(true)
    elseif (data.teamId == 2) then
        local NoneSelectPartyIcon = AddImageView(baseview, "partyIcon2",58, 0,  41, 43, false, false, false, "png/ui/icons/partner_flag.png", true)
    end


    local herobottomview = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)



    local starLevel = data.starLevel
    local startX = 0
    if starLevel < 6 then
        for i=1, starLevel do

            bottomStone = AddImageView(herobottomview, "heroStone", startX, 0, 18, 19, false, false, false, "png/ui/icons/small_star_1.png", true )

            startX = startX + 18
        end
    else
        starLevel = starLevel -5 
        for i=1,5 do
            if i <= starLevel then
                bottomStone = AddImageView(herobottomview, "heroStone", startX, -2, 22, 19, false, false, false, "png/ui/icons/small_star_1.png", true )
                startX = startX + 18
            else
                bottomStone = AddImageView(herobottomview, "heroStone", startX, 0, 18, 19, false, false, false, "png/ui/icons/small_star_1.png", true )
                startX = startX + 18
            end
        end
    end
    

    local stoneWidth = startX
    herobottomview:setSize(stoneWidth, 19)

    herobottomview:setX( (HeroItemWidth - stoneWidth)/2)


    local iconView = AddImageView(baseview, "icon2", 102, 42, 15, 20, false, false, false, "png/ui/frames/" .. qualityType .. "_frame_arrow.png", true)
    iconView:setHide(true)

    local arrowView = AddView( baseview, "arrowView", 73, 70, 37, 50, false, false )
    HeroArrowView[HeroKey] = arrowView

    local ClickButton = AddButtonView( baseview, HeroKey, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    ClickButton:setDefaultClick(false)
    ClickButton:setOnHoldScript("OnHeroItemHold")
    ClickButton:setButtonOnHoldTime(BUTTON_HOLD_DURATION)

    baseview:enableBrightnessDecay(0.4)

    HeroIconView[HeroKey] = {}
    HeroIconView[HeroKey].icon = iconView
    HeroIconView[HeroKey].data = data
    HeroIconView[HeroKey].view = baseview
    HeroIconView[HeroKey].redPoint = redPoint

    if (FirstHeroKey == nil) then

        FirstHeroKey = HeroKey
    end


    if (AddEmptyEquipFlag == true and EmptyEquipHeroKey == nil) then

        local tmpEmptyData = HeroEmptyEquipData[HeroKey]

        if (tmpEmptyData ~= nil) then

            local tmpFlag = false
            for key, value in pairs(tmpEmptyData) do
                if (CurEmptyEquipData[tostring(key)] ~= nil) then
                    if (TargetEquipPart == nil or TargetEquipPart > tonumber(key)) then
                        TargetEquipPart = tonumber(key)
                    end
                    tmpFlag = true
                end
            end

            if (tmpFlag == true) then

                XCLOG("HeroEmptyEquipData[HeroKey] ~= nil")
                XCLOG("data.name :" .. tostring(data.name) )

                EmptyEquipHeroKey = HeroKey
                TargetHeroId = HeroKey
                FirstHeroKey = HeroKey

            end
        end

    end

    if (ShowUpgradeEquipFlag == true) then

        if (tostring(CanUpgradeEquipHero) == tostring(HeroKey)) then
            TargetHeroId = CanUpgradeEquipHero
            if (CanUpgradeEquipPart ~= nil) then
                TargetEquipPart = CanUpgradeEquipPart
            end
        end
    end

    XCLOG("EquipMagicFlag : " .. tostring(EquipMagicFlag))
    XCLOG("HasEquipHeroKey : " .. tostring(HasEquipHeroKey))
    if ((EquipGemFlag or EquipMagicFlag) and HasEquipHeroKey == nil) then
        XCLOG(" (EquipGemFlag or EquipMagicFlag) and HasEquipHeroKey == nil ")
        local equips = ArchiveHeroData[HeroKey].equipment
        XCLOG(" equips :  " .. tostring(json4lua_encode(equips)))
        if (equips ~= nil) then
            if (#equips > 0) then
                HasEquipHeroKey = HeroKey
                FirstHeroKey = HeroKey
                TargetHeroId = HeroKey
                SetTargetEquipPart(equips)
            end
        end
    end

    if (TargetHeroId ~= nil and TargetHeroId == HeroKey) then
        ScrollPosition = HeroListRowY - 10
        XCLOG("ScrollPosition __ " .. ScrollPosition)
    end

end


--设置目标装备部位
function SetTargetEquipPart(equips)
    local part = 20
    local len = #equips
    for i=1, len do

        local itemId = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment&&" .. equips[i] .. "&&itemId")
        itemId = json4lua_decode(itemId)

        XCLOG(DataCenterGetUserArchiveObjectString("item_equipment&&" .. itemId))
        local tempPart = DataCenterGetUserArchiveObjectString("item_equipment&&" .. itemId .. "&&part")
        tempPart = json4lua_decode(tempPart)
        XCLOG("tempPart ___ " .. tempPart)
        if (tempPart < part) then
            TargetEquipPart = tempPart
            part = tempPart
        end
    end

    XCLOG("SetTargetEquipPart : " .. tostring(TargetEquipPart))

end



--点击武侠
function OnHeroItemClicked(btn)
    XCLOG("OnHeroItemClicked")

    local key = nil
    if (btn == nil) then
        key = FirstHeroKey

    else
        key = btn:getTag()
    end


    if (HeroData == HeroIconView[key].data) then
        return
    end


    HeroIconView[key].icon:setHide(false)
    HeroIconView[key].view:enableBrightnessDecay(1)
    HeroData = HeroIconView[key].data

    InitHeroEquip()

    local part
    if (TargetEquipPart ~= nil) then
        part = TargetEquipPart
        TargetEquipPart = nil

    else
        part = EQUIP_BTN_TYPE_HAT

    end


    CurPartType = part
    OnEquipmentButtonClicked()



    if (LastHeroIconKey ~= nil) then

        HeroIconView[LastHeroIconKey].icon:setHide(true)
        HeroIconView[LastHeroIconKey].view:enableBrightnessDecay(0.4)
    end

    LastHeroIconKey = key

end


--初始化当前选中的武侠的装备
function InitHeroEquip()
    local archiveData = ArchiveHeroData[HeroData.archiveId]
    local heroEquip = archiveData.equipment
	
	if EquipContainer==nil then
		EquipContainer={}
	end
    for key, value in pairs(EquipContainer) do
    	EquipContainer[key]:deleteAllSubView()
    end

    if (heroEquip == nil or #heroEquip == 0) then

        for i=1, 5 do
            if (CurEmptyEquipData[tostring(i)] ~= nil) then
                EquipRedPointImgs[i]:setHide(false)
            else
                EquipRedPointImgs[i]:setHide(true)
            end
        end
        return
    end

    XCLOG("heroEquip  json >> :  " .. json4lua_encode(heroEquip))

    local tmpTable = {}

    local tempEquip = nil
    for i=1, #heroEquip do
        XCLOG("key ~_=-=-= " .. i)
        XCLOG("value ~_=-=-= " .. heroEquip[i])
        tempEquip = AllEquipData[heroEquip[i]]
        CurEquipType = tempEquip.part
        AddEquip(tempEquip)
        tmpTable[tostring(tempEquip.part)] = true
    end


    XCLOG("EquipRedPointImgs : " .. tostring(json4lua_encode(EquipRedPointImgs)))


    for i=1, 5 do

        if (tmpTable[tostring(i)] == nil) then
            if (CurEmptyEquipData[tostring(i)] ~= nil) then
                EquipRedPointImgs[i]:setHide(false)
            else
                EquipRedPointImgs[i]:setHide(true)
            end
        else
            EquipRedPointImgs[i]:setHide(true)
        end
    end

    XCLOG("CurEmptyEquipData : " .. tostring(json4lua_encode(CurEmptyEquipData)))

end



--添加 装备到小背包中
function AddItemsToList(equipFlag, toPosition)

    GapX         = 20
    GapY         = 35

    NextItemX    = 0
    ListRowY     = 10
    index        = 0
    ItemOffsetX  = 0
    ItemOffsetY  = 0

    local data = nil
    local list = nil
    if (equipFlag == true) then
        data = EquipData
        ChangeViewBagList:deleteAllSubView()
        ChangeViewBagList:scrollToTop()
        list = ChangeViewBagList
    else

        data = GemData
        GemList:deleteAllSubView()
        if (toPosition ~= true) then
            GemList:scrollToTop()
        end
        list = GemList
    end



--    local itemNum = #data
    local i = 1
    local j = 1


    ItemData = {}
    ItemOffsetX = 18

    AllBagGem = nil
    AllBagGem ={}

    if (data ~= nil) then
        local arr = ChangeArr(data, equipFlag)
        local len = #arr

        for k=1, len do

            ItemData[i..j] = {}

            AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight,tonumber(arr[k].archiveId), i..j, arr[k], equipFlag)
            ItemOffsetX = ItemOffsetX + ItemWidth + GapX

            j = j + 1

            if (j > 3) then
            ItemOffsetX = 18
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
            end

        end


    end

    list:setSize(list:getWidth(), list:getHeight())



    if (equipFlag == true) then

        ItemSelectView = AddView( ChangeViewBagList, "ItemSelectView",  19,  16,  ItemWidth,  ItemHeight, false, false )
        Addeffect(ItemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2, ItemHeight/2, 1)
    end

end


--转换数据成数组格式
function ChangeArr(data, equipFlag)

    local itemIdName = nil
    if (equipFlag) then
        itemIdName = "id"
    else
        itemIdName = "itemId"
    end

    local arr = {}
    local index = 1
    for key, value in pairs(data) do

        arr[index] = value
        arr[index].sortId = GetItemDataByItemId(value[itemIdName]).sortId

        if (arr[index].archiveId == nil) then
            arr[index].archiveId = key
        end

        index = index + 1
    end

    table.sort(arr, SortItemsFunc)
    return arr
end

function SortItemsFunc(a, b)

    return a.sortId < b.sortId
end


--添加一个物品装备
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, index, tag, data, equipFlag)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"

    if data == nil then
        return
    end


    local parentView = nil
    local clickFuncName = nil
    local ItemUrl = nil
    local itemData = nil

    if (equipFlag ==  true) then
        parentView = ChangeViewBagList
        clickFuncName = "OnItemClicked"
        local itemData = GetItemDataByItemId(data.id)
        ItemUrl = EQUIP_BASE_URL .. itemData.icon
    else
        parentView = GemList

        clickFuncName = "OnBagGemClick"

        itemData = GetItemDataByItemId(data.itemId)
        XCLOG("itemData.icon  ,,, " .. itemData.icon)
        ItemUrl = GEM_BASE_URL .. itemData.icon

    end


    local baseview = AddView( parentView, "itembaseview"..index,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)
 --   local selectedbg = AddImageView(baseview, "selectedbg"..index, -3, -2,  92,  92, false, false, false, "png/ui/frames/bag_item_selected.png", true)
    local item = AddImageView(baseview, "item", 7, 7,  72,  72, false, false, false, ItemUrl, true)

    if (data.count ~= nil and data.count > 1) then
        AddLabelView(baseview, "countLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x" .. tostring(data.count))
    end
    XCLOG(".. index~ " .. index)



    if (equipFlag ~= true) then
        AddLabelView(baseview, "gemName", 0, ItemHeight, ItemWidth, 22, AlignCenter, "Default-18", 18, LevelFontColor, false, itemData.name)

        AllBagGem[tostring(index)] = {}
        AllBagGem[tostring(index)].data = data
        AllBagGem[tostring(index)].view = baseview

    else
        local archiveEquipData = AllEquipArchiveData[tostring(index)]
        XCLOG("archiveEquipData |||  : " .. json4lua_encode(archiveEquipData))
        if (archiveEquipData.magic ~= nil and archiveEquipData.magic ~= 0) then
            local magicBaseData = GetItemDataByItemId(archiveEquipData.magic)
            Addeffect(baseview, EFFECT_TYPE_MAGICS[tonumber(magicBaseData.color)], -1, "effect", "", true, 78, 81, 0.55)
        end

        --装备等级
        if (archiveEquipData.level ~= nil and archiveEquipData.level > 0) then
            AddLabelView(baseview, "level", 9, 3, 60, 33, AlignLeft, "Default-18", 18, FONT_COLOR_GREEN, false, "+" .. archiveEquipData.level)
        end
    end

   local ClickButton = AddButtonView( baseview, index, 0, 0,  ItemWidth,  ItemHeight, clickFuncName, "", 10, ffffff, false)
    ClickButton:setDefaultClick(false)

    if (FirstEquipKey == nil) then
        FirstEquipKey = index
    end


end


--点击物品装备
function OnItemClicked(btn)
    local index = nil
    if (ItemClickIndex ~= nil) then
        index = ItemClickIndex
        ItemClickIndex = nil

    else
        index = tonumber(btn:getTag())
        local parentView = btn:getSuper()

        ItemSelectView:setX(parentView:getX() + 1)
        ItemSelectView:setY(parentView:getY() + 2)
    end

    SelectedItemIndex = index
    SelectedItem =  EquipData[index]



    XCLOG("index --,-,-,-,-" .. index)
    XCLOG("type(index) --,-,-,-,-" .. type(index))


    if (selectedbg ~= nil) then
--        selectedbg:setHide(false)
    end



    LastSelectedItem = SelectedItem
    LastSelectedItemIndex = index

    local tempEquipArchiveData = AllEquipArchiveData[SelectedItem.archiveId]
    InitChangeGems(tempEquipArchiveData.gems)
    RefreshBottomPanel(SelectedItem, true, nil, nil, SelectedItem.archiveId)


end


--点击背包宝石
function OnBagGemClick(btn)
     XCLOG("---------------------------------------------------------------")
    if (CurGemContainer == nil) then
        local tempIndex = CheckCanAddPlace()
        XCLOG("****************************************************" .. tempIndex)
        if (tempIndex == -1) then
            -- 提示 不够
                ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&noInlayHole"), nil, nil, nil, nil, false)
            return
        else
            GemClickIndex = tempIndex
            OnGemClick()
        end
    end
    XCLOG("CurGemContainerIndex~~" .. CurGemContainerIndex)

    
    local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]
    local gemId = tempEquipArchiveData.gems[tostring(CurGemContainerIndex)]

    if (gemId ~= nil and gemId ~= 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&hasInlayGem"), nil, nil, nil, nil, false)
        return
    end

    local currentBagGem = nil
    local index = nil
    if (gem == nil) then

        index = tonumber(btn:getTag())


        XCLOG("1<><><>  ")
        -- 卸下
        if (ChangeGems ~= nil and ChangeGems[CurGemContainerIndex] ~= nil and ChangeGems[CurGemContainerIndex] ~= 0) then
            XCLOG("2<><><>  ")
            AddGemOnBag(ChangeGems[CurGemContainerIndex])
        end
        XCLOG("3<><><>  ")

        SelectedGemIndex = index
        XCLOG("4<><><>  ")
        currentBagGem = GemData[tostring(index)]
        XCLOG("5<><><>  ")

        RemoveGemOnBag(currentBagGem, index)
        XCLOG("6<><><>  ")
        -- AddItemsToList(false, true)
        XCLOG("7<><><>  ")
    else
        XCLOG("8<><><>  ")
        currentBagGem = gem
    end

    XCLOG("9<><><>  ")
    local tempGemBaseData = GetGemBaseData(index)
    XCLOG("10<><><>  ")

    AddGem(tempGemBaseData)
    XCLOG("11<><><>  ")
    InlayBtn:setHide(false)
    XCLOG("12<><><>  ")
    BottomBlackMask:setHide(false)
    XCLOG("13<><><>  ")
    CurGemContainer:setAlpha(80)
    XCLOG("14<><><>  ")
    GemTip:setHide(true)


    local equip = AllEquipData[CurEquipKey]
    XCLOG("15<><><>  ")
    RefreshBottomPanel(equip, true)
    XCLOG("16<><><>  ")

    GemChangedFlag = true


    UpdataGemEnable()
    XCLOG("17<><><>  ")

end

--添加一个宝石到背包
function AddGemOnBag(dataId)
    XCLOG("type(dataId)  . , . ,. " .. type(dataId))
    if (GemData == nil) then
        GemData = {}
    end
    XCLOG("AddGemOnBag  1 . , . ,. ")

    for key, value in pairs(GemData) do
        if (key == tostring(dataId)) then
            XCLOG("AddGemOnBag  0 . , . ,. ")

            value.count = value.count + 1
            return
        end
    end
    XCLOG("AddGemOnBag  2 . , . ,. ")

    GemData[tostring(dataId)] = {}
    GemData[tostring(dataId)]["itemId"] = tonumber(dataId)
    GemData[tostring(dataId)]["count"] = 1
    XCLOG("AddGemOnBag  3 . , . ,. ")

    local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. dataId)
    local gem = json4lua_decode( json )
    XCLOG("AddGemOnBag  4 . , . ,. ")
    gem.archiveId = tostring(dataId)
    GemBaseData[tonumber(dataId)] = gem
    XCLOG("AddGemOnBag  5 . , . ,. ")
end

--移除一个宝石从背包
function RemoveGemOnBag(data, index)
    if(data.count > 1) then
        data.count = data.count - 1
    else
        GemData[tostring(index)] = nil
    end
end


--点击宝石
function OnGemClick(btn)

    
   XCLOG("$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$")
    local index = nil
    if (GemClickIndex ~= nil) then
        index = GemClickIndex     --可以添加的位置
        GemClickIndex = nil
    else
        index = tonumber(btn:getTag())
    end
    local equip = AllEquipData[CurEquipKey]
    local canAddNum = GetGemCanAddNum(CurEquipKey)


    if (index <= canAddNum) then
     XCLOG("$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$111111111")
        local targetView = GemBgContainers[index]
        MaterialSelectView:setHide(true)
        --EquipSelectView:setHide(true)
        GemSelectView:setHide(false)
        GemSelectView:setPosition(targetView:getX(), targetView:getY())

        CurGemContainer = GemContainers[index]
        CurGemContainerIndex = index
        XCLOG("AllEquipArchiveData[equip.archiveId] "..tostring(json4lua_encode(AllEquipArchiveData[equip.archiveId])))
        local tempEquipArchiveData = AllEquipArchiveData[equip.archiveId]
        local curGemId = tempEquipArchiveData.gems[tostring(index)]
        XCLOG("curGemId "..tostring(curGemId))
        if (curGemId ~= nil and curGemId ~= 0) then
            BottomBlackMask:setHide(true)
            local curGemData = GetItemDataByItemId(curGemId)
            RefreshBottomPanel(curGemData, false, true)

        else
            -- BottomBlackMask:setHide(false)
            RefreshBottomPanel(equip, true)
            UpdataGemEnable()
        end

    end


end


--点击装备
function OnEquipmentButtonClicked(btn)

    FirstEquipKey = nil
    LastSelectedItem = nil
    LastSelectedItemIndex = nil
    SelectedItem = nil
    SelectedItemIndex = nil
    GemChangedFlag = nil
    OldEffectValue = nil
    CurGemContainerIndex = -1

    if (CurPartType ~= nil) then

        CurEquipType = CurPartType
        CurPartType = nil

    else

        local newType = btn:getTag()

        if (CurEquipType ~= nil and CurEquipType == newType) then
            return
        end
        CurEquipType = EQUIP_STRING_TO_INT[newType]
    end

    -- 更新选中位置
    local btnNewX = nil
    local btnNewY = nil
    local offsetX = -13
    local offsetY = -13

    local oldY = EquipSelectedIcon:getY()


    local targetBtn = EquipBtns[CurEquipType]

    btnNewX = targetBtn:getX() + offsetX
    btnNewY = targetBtn:getY() + offsetY
    EquipSelectedIcon:setPositionTrans(BaseBtnX, oldY, BaseBtnX, btnNewY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)



    --新手
    if (NewGuideStep ~= nil) then

        XCLOG("NewGuideStep ,, " .. NewGuideStep)

        if NewGuideStep >= NEW_GUIDE_EQUIP_BUY1 and NewGuideStep < NEW_GUIDE_EQUIP_FINAL then

            if (NewGuideStep == NEW_GUIDE_EQUIP_BUY1) then
                NewGuideBuy1Step = NewGuideBuy1Step + 1
                IntoNewGuideMode()

            elseif (NewGuideStep <= NEW_GUIDE_EQUIP_STRENGTHEN2) then
                NewGuideStrengthenStep = NewGuideStrengthenStep + 1
                IntoNewGuideMode()

            end
        end

    end

    PanelTopView:setHide(true)
    CurSoulData = nil

    local equipKey = GetHeroEquipByType(CurEquipType)

    if (equipKey ~= nil) then
        XCLOG("e 1 >>>>>")
        CurEquipKey = equipKey

        SetStrengthenInfo(AllEquipData[equipKey])
        XCLOG("e 2>>>>>")
        StrengthenView:setHide(false)
        --BuyEquipView:setHide(true)
        EmptyEquipView:setHide(true)
        GoPvpView:setHide(true)
        ChangeEquipView:setHide(true)

        --EquipSelectView:setHide(false)
        EquipSelectView:setPosition(targetBtn:getX(), targetBtn:getY())

        InitStrengthenView()
        XCLOG("e 3 >>>>>")
        local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]
        InitChangeGems(tempEquipArchiveData.gems)
        XCLOG("e 4 >>>>>")


        local equip = AllEquipArchiveData[ tostring(CurEquipKey) ]
        if (equip.magic ~= nil and equip.magic ~= 0) then
            local jsonStr = DataCenterGetUserArchiveObjectString("item_magic&&" .. equip.magic)
            if (jsonStr ~= nil) then
                CurEquipSoulData = json4lua_decode( jsonStr )
            else
                CurEquipSoulData = nil
            end

        else
            CurEquipSoulData = nil
        end
        RefreshSoulView()
        XCLOG("e 4.1 >>>>>")
        RefreshBottomPanel(AllEquipData[CurEquipKey], true, true)
        XCLOG("tempEquipArchiveData.gems  : " .. json4lua_encode(tempEquipArchiveData.gems))
        UpdataGemEnable()
        XCLOG("e 5 >>>>>")

        PanelTopView:setHide(false)
        RefreshJumpBtn()
        XCLOG("e 6 >>>>>")
        return
    end


    local hasEquip = nil
    EquipData, hasEquip = GetBagEquipByType(CurEquipType)
    --EquipSelectView:setHide(true)


    if (hasEquip ~= true) then

        --BuyEquipView:setHide(false)
        EmptyEquipView:setHide(false)
        ChangeEquipView:setHide(true)
        StrengthenView:setHide(true)
        SetBuyEquipView(CurEquipType)
        CleanBottomPanel()
    else

        --BuyEquipView:setHide(true)
        EmptyEquipView:setHide(true)
        GoPvpView:setHide(true)
        ChangeEquipView:setHide(false)
        StrengthenView:setHide(true)

        AddItemsToList(true)
        ItemClickIndex = FirstEquipKey
        OnItemClicked()

    end

    BottomBlackMask:setHide(true)

end


--获得武侠装备
function GetHeroEquipByType(_type)

    local archiveData = ArchiveHeroData[HeroData.archiveId]
    local equip = nil
    local heroEquip = archiveData.equipment
    if (heroEquip) then
        for i=1, #heroEquip do
            equip = AllEquipData[heroEquip[i]]
            if (equip.part == _type) then

                return heroEquip[i]
            end
        end
    end

    return nil
end


--有变动的宝石 用于镶嵌预览时使用
function InitChangeGems(gems)
    if (gems == nil) then
        ChangeGems = nil
        return
    end

    ChangeGems = {}

    local b = false
    for key,value in pairs(gems) do
        if (value ~= 0) then
            b = true
            ChangeGems[tonumber(key)] = value
        end

    end

    if (b ~= true) then
        ChangeGems = nil
    end
    XCLOG("InitChangeGems: "..tostring(json4lua_encode(gems).." :"..tostring(json4lua_encode(ChangeGems))))
end


--初始化强化页
function InitStrengthenView()
    -- 初始化 page页
    local GemW = 97
    local GemH = 98
    GemSelectView:deleteAllSubView()
    GemSelectedEffect = Addeffect(GemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, GemW/2, GemH/2, 1)
    GemSelectView:setHide(true)


    MaterialSelectView:deleteAllSubView()
    MaterialSelectEffect = Addeffect(MaterialSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2, ItemHeight/2, 1)
    MaterialSelectView:setHide(true)


    local targetView = EquipBtns[CurEquipType]
    EquipSelectView:setPosition(targetView:getX(), targetView:getY())


    --初始化 宝石界面

    InitGems()
end


--设置快速购买页
function SetBuyEquipView(type)
     if (type == 5) then
        BuyEquipView:setHide(true)
        EmptyEquipView:setHide(true)
        GoPvpView:setHide(false)
    else
        EmptyEquipView:setHide(false)
        GoPvpView:setHide(true)
     end

    CurQuickBuyItem = GetQuickEquipByType(type)
    QuickBuyBtnData = {}
    QuickBuyBtnData["QuickBuyIconBtn1"] = CurQuickBuyItem

    local data = CurQuickBuyItem

    local tempText = GetAttribAllInfo(data.effectType, data.effectValue)


    QuickBuyEquipInfo:setText(tempText)


    local json = DataCenterGetUserArchiveObjectString("item_shop&&" .. data.id)
    if (json == nil) then
        XCLOG(" data.id    ..,,,," ..  data.id)
        XCLOG("json == nil  ..,,,,")
        return
    end


    local shopItem = json4lua_decode( json )

    tempText = shopItem.price
    QuickBuyCostNum:setText(tempText)
    CurQuickCost = tonumber(shopItem.price)

    local TextW = QuickBuyCostNum:checkLabelStrWidth(tempText)
    local iconX = QuickBuyCostNum:getX() + TextW + 5
    QuickBuyCoinIcon:setX(iconX)

    local baseItem = GetItemDataByItemId(CurQuickBuyItem.id)

    QuickBuyContainer:deleteAllSubView()
    AddImageView(QuickBuyContainer, "item", 5, 5, 72, 72, false, false, false, EQUIP_BASE_URL .. baseItem.icon, true)

    InitChangeGems()
    RefreshBottomPanel(CurQuickBuyItem, true)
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
         SubContainer:setRenderScale(1.2)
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
    XCLOG("OK IN Addeffect " ..effectType )
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end


--点击装备按钮 （穿戴）
function OnEquipClick(s)
    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.wearEquipment"
    DataTable[2] = {SelfHeroIDToTeamPosition(HeroData.archiveId), SelectedItem.archiveId}
    RequestBackEndToRecordNewGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnEquipClickEnd", 1)
end


--接口 回调
function OnEquipClickEnd(msgid, is)
    local ec = nil
    if (QuickBuyFlag ~= true) then
        ec = is:readInt()
        local ud = is:readInt()
        local str = is:readUTF8()
        XCLOG("str   --0-0-0---0-0-0- " .. str)
        XCLOG("ec ... " .. ec)
        XCLOG("type(ec)  .... " .. type(ec))
    end




    if ((QuickBuyFlag == true) or (ec == 0)) then




        if NewGuideStep >= NEW_GUIDE_EQUIP and NewGuideStep < NEW_GUIDE_EQUIP_FINAL then

            if (NewGuideStep == NEW_GUIDE_EQUIP) then
                --RequestBackEndToRecordNewGuideStep()
                -- NewGuideStep = NewGuideStep + 1
                -- IntoNewGuideMode()

            elseif (NewGuideStep == NEW_GUIDE_EQUIP_BUY1) then
                --RequestBackEndToRecordNewGuideStep()
                -- NewGuideStep = NewGuideStep + 1
                -- IntoNewGuideMode()

            end
        end


        if (QuickBuyFlag == true) then
            SelectedItem = CurQuickBuyItem
            QuickBuyFlag= false
        end

        if SelectedItem ~= nil then

            AddEquip(SelectedItem)

            if (SelectedItemIndex ~= nil) then
                table.remove(EquipData,SelectedItemIndex)
            end
            CurEquipKey = tonumber(SelectedItem.archiveId)

            local archiveData = ArchiveHeroData[HeroData.archiveId]
            if (archiveData.equipment == nil) then
                archiveData.equipment = {}
            end
            archiveData.equipment[(#archiveData.equipment) +1] = tonumber(SelectedItem.archiveId)

            archiveData.teamId = nil
            local writeJson = json4lua_encode( archiveData )
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroData.archiveId, writeJson)

            XCLOG("SelectedItem.archiveId ___ " .. SelectedItem.archiveId)
            local tempEquipArchiveData = AllEquipArchiveData[SelectedItem.archiveId]

            --  **************************************************************************************************************
             tempEquipArchiveData.ownerId = SelfHeroIDToTeamPosition(HeroData.archiveId)
            --  **************************************************************************************************************

            -- tempEquipArchiveData.ownerId = tonumber(HeroData.archiveId)


            writeJson = json4lua_encode( tempEquipArchiveData )
            DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. tempEquipArchiveData.id, writeJson)


            CurPartType = CurEquipType
            EquipRedPointImgs[CurEquipType]:setHide(true)
            OnEquipmentButtonClicked()
            CheckSendUpdateHeroFullInfo()

            if (HeroData.teamId == 1) then
                sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
            end

        end


        if NewGuideStep >= NEW_GUIDE_EQUIP and NewGuideStep < NEW_GUIDE_EQUIP_FINAL then

            if (NewGuideStep == NEW_GUIDE_EQUIP) then
                -- RequestBackEndToRecordNewGuideStep()
                NewGuideStep = NewGuideStep + 1
                IntoNewGuideMode()

            elseif (NewGuideStep == NEW_GUIDE_EQUIP_BUY1) then
                -- RequestBackEndToRecordNewGuideStep()
                NewGuideStep = NewGuideStep + 1
                IntoNewGuideMode()

            end
        end

        RefreshCurEmptyEquipData()

    else

        ShowErrorCodeMessage(ec)

    end

    MainWindow:setEnable(true)
end


--添加装备
function AddEquip(data)
--    HeroData.equipment[data.archiveId] = data

    local equipWidth = ItemWidth - 12
    local equipHeight = ItemHeight - 12
    EquipContainer[CurEquipType]:deleteAllSubView()

    local itemBase = GetItemDataByItemId(data.id)
    XCLOG("EQUIP_BASE_URL .. itemBase.icon  >>>>  " .. EQUIP_BASE_URL .. itemBase.icon)
    AddImageView(EquipContainer[CurEquipType], "icon", -equipWidth/2, -equipHeight/2, equipWidth, equipHeight, false, false, false, EQUIP_BASE_URL .. itemBase.icon, true)

    -- 强化等级
    local archiveData = AllEquipArchiveData[data.archiveId]
    if (archiveData.level > 0) then
        AddLabelView(EquipContainer[CurEquipType], "level", -equipWidth/2 + 2, -equipHeight/2 - 4, 60, 33, AlignLeft, "Default-18", 18, FONT_COLOR_GREEN, false, "+" .. archiveData.level)
    end
    XCLOG("AddEquip data json <><> " .. json4lua_encode(data))
    XCLOG("AddEquip archiveData json <><> " .. json4lua_encode(archiveData))


    --附灵
    if (archiveData.magic ~= nil and archiveData.magic ~= 0) then
        XCLOG("archiveData.magic : " .. tostring(archiveData.magic))
        local baseItem = GetItemDataByItemId(archiveData.magic)
        Addeffect(EquipContainer[CurEquipType], EFFECT_TYPE_MAGICS[tonumber(baseItem.color)], -1, "effect", "EquipUpEffectEnd", true, 0, 0, 0.55)
    end

    -- 装备名称
    AddLabelView(EquipContainer[CurEquipType], "level", -equipWidth/2, equipWidth/2-10, equipWidth, 22, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, GetSoulEquipName(itemBase.name, archiveData.magic))

end


--添加宝石
function AddGem(data, index)
    local gemWidth = 97 - 20
    local gemHeight = 98 - 20
    local container = nil

    if (index == nil) then
        index = CurGemContainerIndex
        container = CurGemContainer
    else
        container = GemContainers[index]
    end

    container:deleteAllSubView()

    local itemData = GetItemDataByItemId(data.id)
    AddImageView(container, "gem", 10, 10, gemWidth, gemHeight, false, false, false, GEM_BASE_URL .. itemData.icon, true)

    if (ChangeGems == nil) then
        ChangeGems = {}
    end
    ChangeGems[index] = data.archiveId
    RefreshGemInfo(data, index)
end


--刷新宝石信息
function RefreshGemInfo(data, index)
    local text = GetAttribAllInfo(data.effectType, data.effectValue)


    GemInfos[index]:setText(text)
    GemInfos[index]:setHide(false)
end


--设置强化的信息
function SetStrengthenInfo(data)
    CurStrengthenItem = data

    SetStrengthenBg(data)
    XCLOG("SetStrengthenInfo 1 ")
    SetStrengthenItem(data)
    XCLOG("SetStrengthenInfo 2  ")

    CheckNeedLvForUpgradeEquip()

end

--根据品质 强化背景不同
function SetStrengthenBg(data)
    local bgW = 167
    local bgH = 480

    local itemData = GetItemDataByItemId(data.id)
    local quality = itemData.color
    local curBg = nil
    local nextBg = nil

    UpgradeEquipBtnB:setHide(true)

    local upgradeData = GetEquipUpgradeData(data.id)
    XCLOG("SetStrengthenBg data.id : "..tostring(data.id))
    XCLOG("SetStrengthenBg upgradeData : "..tostring(json4lua_encode(upgradeData)))
    if (upgradeData ~= nil) then
        local nextItemData = GetItemDataByItemId(upgradeData.upgradeId)
        XCLOG("SetStrengthenBg nextItemData : "..tostring(json4lua_encode(nextItemData)))
        local nextQuality = nextItemData.color

        if (nextQuality == 1) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_g.png"
        elseif (nextQuality == 2) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_b.png"
        elseif (nextQuality == 3) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_p.png"
        elseif (nextQuality == 4) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_o.png"
        elseif (nextQuality == 5) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_r.png"
        elseif (nextQuality == 6) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_s.png"
        elseif (nextQuality == 7) then
            nextBg = "png/ui/windows/EquipmentWindow/strengthen_bg_y.png"
        end

        UpgradeEquipBtnB:setHide(false)
        XCLOG("nextQuality  >>> : " .. nextQuality)
    end


    if (quality == 1) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_g.png"

    elseif (quality == 2) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_b.png"

    elseif (quality == 3) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_p.png"

    elseif (quality == 4) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_o.png"

    elseif (quality == 5) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_r.png"

    elseif (quality == 6) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_s.png"

    elseif (quality == 7) then
        curBg = "png/ui/windows/EquipmentWindow/strengthen_bg_y.png"

    end

    XCLOG("quality  >>> : " .. quality)


    QualityContainer:deleteAllSubView()

    AddImageView(QualityContainer, "bg", 3, 2, bgW, bgH, false, false, false, curBg, true)
    if (nextBg ~= nil) then
        AddImageView(QualityContainer, "bg", bgW + 8, 2, bgW, bgH, false, false, false, nextBg, true)
    end
end


--设置强化的装备
function SetStrengthenItem(data, playNumShow)
    local equipWidth = ItemWidth - 10
    local equipHeight = ItemHeight - 10

    StrengthenCurItemC:deleteAllSubView()
    StrengthenNextItemC:deleteAllSubView()

    local archiveData = AllEquipArchiveData[data.archiveId]
    local url = "png/item/gem/Fangyushi_03.png"


    local itemBase = GetItemDataByItemId(data.id)
    AddImageView(StrengthenCurItemC, "icon", 3, 4, equipWidth, equipHeight, false, false, false, EQUIP_BASE_URL .. itemBase.icon, true)

    local itemData = GetItemDataByItemId(data.id)
    local upgradeData = GetEquipUpgradeData(data.id)


    if (upgradeData ~= nil) then


        local materialData = GetMaterialById(itemData.id)

        CurMaterialData = materialData


        local material1 = GetItemDataByItemId(materialData[1].id)
        local material2 = GetItemDataByItemId(materialData[2].id)

        MaterialContainer1:deleteAllSubView()
        MaterialContainer2:deleteAllSubView()


        AddImageView(MaterialContainer1, "icon", 5, 5, equipWidth, equipHeight, false, false, false, MATERiAL_BASE_URL .. material1.icon, true)
        AddImageView(MaterialContainer2, "icon", 5, 5, equipWidth, equipHeight, false, false, false, MATERiAL_BASE_URL .. material2.icon, true)
        StrengthenNextPart:setHide(false)

        

        local json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. upgradeData.upgradeId)

        local newEquipData = json4lua_decode( json )
        newEquipData.oldId = data.archiveId

        XCLOG("newEquipData __- " .. json4lua_encode(newEquipData))

        MaterialBtnData = {}
        MaterialBtnData["StrengthenSubBtn1"] = newEquipData
        MaterialBtnData["StrengthenSubBtn2"] = material1
        MaterialBtnData["StrengthenSubBtn3"] = material2

        local nextItemBase = GetItemDataByItemId(upgradeData.upgradeId)
        AddImageView(StrengthenNextItemC, "icon", 3, 4, equipWidth, equipHeight, false, false, false, EQUIP_BASE_URL .. nextItemBase.icon, true)

        local needNum1 = materialData[1].value
        local needNum2 = materialData[2].value

        local bagItem1 = GetBagItemById(materialData[1].id)
        local bagItem2 = GetBagItemById(materialData[2].id)

        local CurMaterialNum1 = 0
        local CurMaterialNum2 = 0
        if (bagItem1 ~= nil) then
            CurMaterialNum1 = bagItem1
        end
        if (bagItem2 ~= nil) then
            CurMaterialNum2 = bagItem2
        end


        --MaterialNum1:setText(CurMaterialNum1 .. "/" .. needNum1 )
        --MaterialNum2:setText(CurMaterialNum2 .. "/" .. needNum2 )


        MaterialNum1:setText("/" .. needNum1)
        local labelX = MaterialNum1:getX()
        local textW = MaterialNum1:checkLabelStrWidth("/" .. needNum1)

        if (CurMaterialNum1 >= needNum1) then
            MaterialCurNum1:setHide(false)
            MaterialRedNum1:setHide(true)

            MaterialCurNum1:setX(labelX - textW)
            MaterialCurNum1:setText(tostring(CurMaterialNum1))
        else
            MaterialCurNum1:setHide(true)
            MaterialRedNum1:setHide(false)

            MaterialRedNum1:setX(labelX - textW)
            MaterialRedNum1:setText(tostring(CurMaterialNum1))
        end



        MaterialNum2:setText("/" .. needNum2)
        labelX = MaterialNum2:getX()
        textW = MaterialNum2:checkLabelStrWidth("/" .. needNum2)

        if (CurMaterialNum2 >= needNum2) then
            MaterialCurNum2:setHide(false)
            MaterialRedNum2:setHide(true)

            MaterialCurNum2:setX(labelX - textW)
            MaterialCurNum2:setText(tostring(CurMaterialNum2))
        else
            MaterialCurNum2:setHide(true)
            MaterialRedNum2:setHide(false)

            MaterialRedNum2:setX(labelX - textW)
            MaterialRedNum2:setText(tostring(CurMaterialNum2))
        end


        local newEffectValue = newEquipData.effectValue + math.ceil(archiveData.level * newEquipData.strengthValue)

        XCLOG("setS 1 >>>>")
        SetEquipValue(NextAddedInfo2, newEquipData.effectType, newEffectValue)
        XCLOG("setS 2 >>>>")
    else
        StrengthenNextPart:setHide(true)
    end

    CurLevelInfo:setText(GetMultiLang("ml_EquipmentWindow&&strengthenLevel") .. " " .. archiveData.level)
    -- NextLevelInfo2:setText("升阶后属性")

    local effectValue = data.effectValue + math.ceil(archiveData.level * data.strengthValue)
    -- SetEquipValue(CurAddedInfo, data.effectType, effectValue)
    XCLOG("setS 3 >>>>")
    if (OldEffectValue ~= nil and playNumShow == true) then
        PlayNum(CurAddedInfo, data.effectType, effectValue, OldEffectValue)
    else
        SetEquipValue(CurAddedInfo, data.effectType, effectValue)
    end
    XCLOG("setS 4 >>>>")
    OldEffectValue = effectValue

    effectValue = data.effectValue + math.ceil((archiveData.level+1) * data.strengthValue)
    SetEquipValue(NextAddedInfo, data.effectType, effectValue)
    XCLOG("setS 5 >>>>")

    RefreshStrengthenCost(data)
    XCLOG("setS 6 >>>>")

end


--设置装备属性
function SetEquipValue(label, type, value, returnFlag)

    local text = GetAttribAllInfo(type, value)


    if (returnFlag == true) then
        return text
    else
        label:setText(text)
    end
end


PlayNumData = {}
--播放升级数字
function PlayNum(label, type, value, baseValue)

    local playData = {}
    playData.label = label

    playData.baseText = GetInfoType(type)
    playData.type = type
    table.insert(PlayNumData, playData)

    if (type == 7) then
        value = value / 10
    end

    label:setValueTrans(baseValue, value, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "UpdateNum", "PlayNumEnd", #PlayNumData)
end

function UpdateNum(t, num, ud)
    local playData = PlayNumData[ud]
    if (playData == nil) then
        return
    end
    local tempText = ""
    if(playData.type == 7) then
        tempText = " +" .. num .. "%"
    else
        tempText = " +" .. roundNumber(num)
    end
    playData.label:setText(playData.baseText .. tempText)
end

function PlayNumEnd(t, num, ud)

    table.remove(PlayNumData, ud)
    XCLOG("PlayNumEnd    MainWindow:setEnable(true)  ")
    MainWindow:setEnable(true)

end

function GoToDailyTaskTipWindow()
    XCLOG("DailyTaskTipWindow")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("DailyTaskWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

--点击升级装备
function OnUpgradeEquip(btn)
    MainWindow:setEnable(false)

    if (CurStrengthenItem == nil) then
        MainWindow:setEnable(true)
        return
    end

    local materialData = GetMaterialById(CurStrengthenItem.id)
    XCLOG("materialData.."..json4lua_encode(materialData))
    local needNum1 = materialData[1].value
    local meterialId = materialData[1].id

    local needNum2 = materialData[2].value

    local bagItem1 = GetBagItemById(materialData[1].id)
    local bagItem2 = GetBagItemById(materialData[2].id)

    local CurMaterialNum1 = 0
    local CurMaterialNum2 = 0
    if (bagItem1 ~= nil) then
        CurMaterialNum1 = bagItem1
    end
    if (bagItem2 ~= nil) then
        CurMaterialNum2 = bagItem2
    end


    XCLOG(" CurStrengthenItem >>>>>  :  " .. json4lua_encode(CurStrengthenItem))

    if (CurMaterialNum1 < needNum1) then
        if meterialId == 3005 then
            XCLOG("meterialId == 3005")
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&goToHuoYue"), GetMultiLang("ml_EquipmentWindow&&goTo"), nil, GoToDailyTaskTipWindow, nil)
        else
            if (CurStrengthenItem.part ~= 5) then
                ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&materialNotEnoughTip1"), GetMultiLang("ml_EquipmentWindow&&pve"), nil, GoBattleMainWindow, nil)
            else
                ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&materialNotEnoughTip2"), GetMultiLang("ml_EquipmentWindow&&pvp"), nil, GotoPvP, nil)
            end
            
        end
        MainWindow:setEnable(true)
        return
        
    end

    if (CurMaterialNum2 < needNum2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&materialNotEnoughTip1"), GetMultiLang("ml_EquipmentWindow&&pve"), nil, GoBattleMainWindow, nil)
        MainWindow:setEnable(true)
        return
    end


    local archiveData = AllEquipArchiveData[CurStrengthenItem.archiveId]
    XCLOG("archiveData json : " .. json4lua_encode(archiveData))

    local upgradeData = GetEquipUpgradeData(CurStrengthenItem.id)
    XCLOG("CurStrengthenItem json : " .. json4lua_encode(CurStrengthenItem))

    if (archiveData.level < upgradeData.requireLevel) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_EquipmentWindow&&needStrengthenLevel", 1, upgradeData.requireLevel), nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
        return
    end

    local DataTable = {}
    DataTable[1] = "Item.upgradeEquipment"
    DataTable[2] = {CurStrengthenItem.archiveId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnUpgradeEquipEnd", 1)
end


--点击升级装备  接口回调
function OnUpgradeEquipEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then

        local itemData = GetItemDataByItemId(CurStrengthenItem.id)


        local upgradeData = GetEquipUpgradeData(CurStrengthenItem.id)

        local json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. upgradeData.upgradeId)
        local newEquip = json4lua_decode( json )
        newEquip.archiveId = CurStrengthenItem.archiveId
        AllEquipData[tonumber(newEquip.archiveId)] = newEquip
        CurStrengthenItem = newEquip

        local tempEquipArchiveData = AllEquipArchiveData[CurStrengthenItem.archiveId]
        tempEquipArchiveData.itemId = CurStrengthenItem.id
        local writeJson = json4lua_encode( tempEquipArchiveData )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" ..CurStrengthenItem.archiveId, writeJson)


        InitGemContainer()
  --      GemBgContainers[unlockIndex]:deleteAllSubView()
  --      AddImageView(GemBgContainers[unlockIndex], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container_empty.png")

        MaterialSelectView:setHide(true)
        GemSelectView:setHide(true)
        --EquipSelectView:setHide(false)


        ShowEquipIconEffect()

        CheckNeedLvForUpgradeEquip()
        CheckSendUpdateHeroFullInfo()

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

    else

        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end


FONT_TYPE = "Default-20"
FONT_TYPE_18 = "Default-18"
FONT_TYPE_22 = "Default-22"
FONT_TYPE_24 = "Default-24"
FONT_TYPE_30 = "Default-30"
--生成强化页 pageview
function CreateStrengthenView()

    FONT_COLOR = "ffffffff"
    FONT_COLOR_RED = "ffff0000"

    local tag = "strengthenView"
    SPageId = PagesView:addPage(tag, 375, 817)
    local baseview = PagesView:getPageView(SPageId)


    AddImageView( baseview, "TitleIcon", 113, 20, 136, 40, false, false, false, "png/ui/windows/EquipmentWindow/strengthen_title.png")
    AddImageView( baseview, "BaseBg", 9, 60, 347, 486, false, false, false, "png/ui/windows/EquipmentWindow/strengthen_bg.png")
    AddImageView( baseview, "MaxTipBg", 194, 280, 149, 44, false, false, false, "png/ui/windows/EquipmentWindow/max_stage_tip.png")

    QualityContainer = AddView( baseview, "QualityContainer", 9, 60, 347, 466, false, false )
    AddImageView( baseview, "CurLevelIcon", 12, 221, 132, 33, false, false, false, "png/ui/frames/qianghua_arrow.png")
    AddImageView( baseview, "NextLevelIcon", 12, 310, 97, 33, false, false, false, "png/ui/frames/qianghua2_arrow.png")
    AddImageView( baseview, "BaseBgMask", 9, 60, 347, 486, false, false, false, "png/ui/windows/EquipmentWindow/strengthen_bg_mask.png")

    AddImageView( baseview, "CurStageTitle", 53, 82, 87, 20, false, false, false, "png/ui/windows/EquipmentWindow/cur_stage_title.png")
    AddImageView( baseview, "ItemBg1", 54, 115, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    StrengthenCurItemC = AddView( baseview, "CurItemContainer", 54, 115, 1, 1, false, false )

    local fontType1 = FONT_TYPE_18
    local fontSize1 = 18
    local posX1 = 25
    if ChannelId == CHANNEL_ANDROID_USA or ChannelId == CHANNEL_APPSTORE_EN or ChannelId == CHANNEL_ANDROID_EN_M50 or ChannelId == CHANNEL_IOS_EN_M50 or ChannelId == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelId == CHANNEL_WIN_PHONE_8_US or ChannelId == CHANNEL_WIN_PHONE_8_EU or ChannelId == CHANNEL_WIN_PHONE_8_AU or ChannelId == CHANNEL_ANDROID_EN_KH or ChannelId == CHANNEL_IOS_ENUS or ChannelId == CHANNEL_ANDROID_ENUS then
        fontType1 = "Default-16"
        fontSize1 = 16
        posX1 = 15
    end

    CurLevelInfo = AddLabelView(baseview, "CurLevelInfo", posX1, 222, 160, 33, AlignLeft, fontType1, fontSize1, FONT_COLOR, false, "")
    CurAddedInfo = AddLabelView(baseview, "CurAddedInfo", 45, 258, 160, 40, AlignLeft, FONT_TYPE, 20, FONT_COLOR, false, "")
    AddLabelView(baseview, "NextLevelInfo", posX1, 311, 160, 33, AlignLeft, fontType1, fontSize1, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&strengthenEnd"))
    NextAddedInfo = AddLabelView(baseview, "NextAddedInfo", 45, 348, 160, 40, AlignLeft, FONT_TYPE, 20, FONT_COLOR, false, "")
    NextAddedTipInfo = AddLabelView(baseview, "NextAddedInfo", 16, 348, 160, 40, AlignCenter, FONT_TYPE, 20, FONT_COLOR_RED, false, "")

    StrengthenBtnView = AddView( baseview, "QualityContainer", 20, 397, 151, 72, false, false )
    StrengthenBtn = AddButtonView( StrengthenBtnView, "StrengthenBtn", 0, 0,  151, 72, "OnStrengthenBtnClick", "", 10, "ffffffff", false, "", "png/ui/generalButtons/strengthen_btn.png", "png/ui/generalButtons/strengthen_btn_on.png", 0)
    GoldNum = AddLabelView(StrengthenBtnView, "StrengthenCost", -16, 3, 160, 40, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "15000")
    GoldIcon = AddImageView( StrengthenBtnView, "GoldIcon", 106, 11, 23, 23, false, false, false, "png/item/resource/Yin_bi_01_small.png")
    GoldIcon:setEnable(false)
    GoldNum:setEnable(false)
    GoldIconParentW = baseview:getWidth()

    StrengthenBtnView2 = AddView( baseview, "QualityContainer", 20, 470, 151, 72, false, false )
    StrengthenBtn2 = AddButtonView( StrengthenBtnView2, "StrengthenBtn", 0, 0,  150, 69, "OnStrengthenBtn2Click", "", 10, "ffffffff", false, "", "png/ui/generalButtons/blue_empty_btn.png", "png/ui/generalButtons/blue_empty_btn_on.png", 0)
    
    local fontType2 = FONT_TYPE_24
    local fontSize2 = 24
    XCLOG("ChannelId...."..ChannelId)
    if ChannelId == CHANNEL_ANDROID_USA or ChannelId == CHANNEL_APPSTORE_EN or ChannelId == CHANNEL_ANDROID_EN_M50 or ChannelId == CHANNEL_IOS_EN_M50 or ChannelId == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelId == CHANNEL_WIN_PHONE_8_US or ChannelId == CHANNEL_WIN_PHONE_8_EU or ChannelId == CHANNEL_WIN_PHONE_8_AU or ChannelId == CHANNEL_ANDROID_EN_KH or ChannelId == CHANNEL_IOS_ENUS or ChannelId == CHANNEL_ANDROID_ENUS then
        XCLOG("..//////..")
        fontType2 = FONT_TYPE_18
        fontSize2 = 18
    end

    local tmpLabel = AddLabelView(StrengthenBtnView2, "StrengthenCost", 0, 0, 150, 69, AlignCenter, fontType2, fontSize2, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&autoStrengthen"))
    tmpLabel:setEnable(false)



    StrengthenNextPart = AddView( baseview, "StrengthenNextPart", 185, 60, 168, 460, false, false )


    AddImageView( StrengthenNextPart, "NextStageTitle", 26, 22, 117, 20, false, false, false, "png/ui/windows/EquipmentWindow/next_stage_title.png")
    AddImageView( StrengthenNextPart, "ItemBg2", 42, 55, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    StrengthenNextItemC = AddView( StrengthenNextPart, "NextItemContainer", 42, 55, 1, 1, false, false )
    AddButtonView( StrengthenNextPart, "StrengthenSubBtn1", 42, 55, 82, 83, "OnStrengthenItemClick", "", 10, "ffffffff", false, "", nil, nil, 0)

    NeedItemTitleImg = AddImageView( StrengthenNextPart, "NeedItemTitle", 36, 256, 96, 21, false, false, false, "png/ui/windows/EquipmentWindow/need_item_title.png")
    NeedLevelTipLable = AddLabelView(StrengthenNextPart, "NeedLevelTipLable", 36, 256, 96, 21, AlignCenter, FONT_TYPE_18, 18, FONT_COLOR_RED, false, GetMultiLang("ml_EquipmentWindow&&needLevelNotEnough"))
    AddImageView( StrengthenNextPart, "CurLevelIcon", 0, 161, 132, 33, false, false, false, "png/ui/frames/qianghua_arrow.png")
    NextLevelInfo2 = AddLabelView(StrengthenNextPart, "CurLevelInfo", 13, 162, 160, 33, AlignLeft, fontType1, fontSize1, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&upgradeEndAttrib"))
    NextAddedInfo2 = AddLabelView(StrengthenNextPart, "CurAddedInfo", 33, 198, 160, 40, AlignLeft, FONT_TYPE, 20, FONT_COLOR, false, "")

    AddImageView( StrengthenNextPart, "MaterialBg1", 2, 280, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    MaterialContainer1 = AddView( StrengthenNextPart, "MaterialContainer1", 2, 280, 1, 1, false, false )

    MaterialRedNum1 = AddLabelView(StrengthenNextPart, "MaterialRedNum1", 29, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR_RED, false, "5/10")
    MaterialCurNum1 = AddLabelView(StrengthenNextPart, "MaterialCurNum1", 29, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR, false, "5/10")
    MaterialNum1 = AddLabelView(StrengthenNextPart, "NeedMaterial1", 29, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR, false, "5/10")
    AddButtonView( StrengthenNextPart, "StrengthenSubBtn2", 2, 280, 82, 83, "OnStrengthenItemClick", "", 10, "ffffffff", false, "", nil, nil, 0)

    AddImageView( StrengthenNextPart, "MaterialBg2", 83, 280, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    MaterialContainer2 = AddView( StrengthenNextPart, "MaterialContainer2", 83, 280, 1, 1, false, false )

    MaterialRedNum2 = AddLabelView(StrengthenNextPart, "MaterialRedNum2", 110, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR_RED, false, "5/5")
    MaterialCurNum2 = AddLabelView(StrengthenNextPart, "MaterialCurNum2", 110, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR, false, "5/5")
    MaterialNum2 = AddLabelView(StrengthenNextPart, "NeedMaterial2", 110, 335, 50, 33, AlignRight, FONT_TYPE, 20, FONT_COLOR, false, "5/5")
    AddButtonView( StrengthenNextPart, "StrengthenSubBtn3", 83, 280, 82, 83, "OnStrengthenItemClick", "", 10, "ffffffff", false, "", nil, nil, 0)

    MaterialSelectView = AddView( StrengthenNextPart, "MaterialSelectView", 42, 55, 82, 83, false, false )

    UpgradeEquipBtnView = AddView( StrengthenNextPart, "UpgradeBtnView", 8, 373, 151, 72, false, false )
    UpgradeEquipBtnB = AddButtonView( UpgradeEquipBtnView, "UpgradeBtnB", 0, 0,  151, 72, "OnUpgradeEquip", "", 10, "ffffffff", false, "", "png/ui/generalButtons/upgrade_b_btn.png", "png/ui/generalButtons/upgrade_b_btn_on.png", 0)


    CreateSoulView()

end


--生成宝石页 pageview
function CreateGemView()
    local tag = "strengthenView"
    GPageId = PagesView:addPage(tag, 375, 817)
    local baseview = PagesView:getPageView(GPageId)


    AddImageView( baseview, "TitleIcon", 113, 20, 136, 40, false, false, false, "png/ui/windows/EquipmentWindow/equip_gem_title.png")
    AddImageView( baseview, "ViewBg", 8, 62, 345, 246, false, false, false, "png/ui/windows/EquipmentWindow/change_equip_view_bg.png")
    AddImageView( baseview, "ViewBgMask", 8, 62, 343, 242, false, false, false, "png/ui/windows/EquipmentWindow/bag_bg_mask.png")

    GemList = baseview:addControl("scrollview")
    GemList:setTag("GemList")
    GemList:setSize(335, 236)
    GemList:setPosition(13, 66)
    GemList:scrollToTop()
    -- PagesView:setPageDeadZone(GPageId, 8, 62, 345, 246)

    GemSubShopView = AddView( baseview, "GemSubShopView", 13, 66, 335, 236, false, false )
    AddLabelView(GemSubShopView, "GemEmptyInfo1", 95, 40, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&noGemSubTip1"))
    AddLabelView(GemSubShopView, "GemEmptyInfo2", 95, 70, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&noGemSubTip2"))
    AddImageView( GemSubShopView, "SubShopBg", 126, 120, 82, 83, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    QuickBuyGemContainer = AddView( GemSubShopView, "QuickBuyGemContainer", 126, 120, 82, 83, false, false )
    AddLabelView(GemSubShopView, "GemEmptyInfo3", 88, 145, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, GetMultiLang("ml_BagWindow&&goShop"))
    AddButtonView( GemSubShopView, "QuickBuyIconBtn1", 126, 120,  82, 83, "OnQuickGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    GemSubShopView:setHide(true)


    GemBgContainers = {}
    GemBgContainers[1] = AddView( baseview, "GemBgContainer1", 21, 317, 97, 98, false, false )
    GemBgContainers[2] = AddView( baseview, "GemBgContainer2", 131, 317, 97, 98, false, false )
    GemBgContainers[3] = AddView( baseview, "GemBgContainer3", 241, 317, 97, 98, false, false )
    GemBgContainers[4] = AddView( baseview, "GemBgContainer4", 21, 450, 97, 98, false, false )
    GemBgContainers[5] = AddView( baseview, "GemBgContainer5", 131, 450, 97, 98, false, false )
    GemBgContainers[6] = AddView( baseview, "GemBgContainer6", 241, 450, 97, 98, false, false )

    GemContainers = {}
    GemContainers[1] = AddView( baseview, "GemContainer1", 21, 317, 97, 98, false, false )
    GemContainers[2] = AddView( baseview, "GemContainer2", 131, 317, 97, 98, false, false )
    GemContainers[3] = AddView( baseview, "GemContainer3", 241, 317, 97, 98, false, false )
    GemContainers[4] = AddView( baseview, "GemContainer4", 21, 450, 97, 98, false, false )
    GemContainers[5] = AddView( baseview, "GemContainer5", 131, 450, 97, 98, false, false )
    GemContainers[6] = AddView( baseview, "GemContainer6", 241, 450, 97, 98, false, false )

    GemArrowView = {}
    GemArrowView[1] = AddView( baseview, "arrow1", 79, 370, 97, 98, false, false )
    GemArrowView[2] = AddView( baseview, "arrow2", 199, 370, 97, 98, false, false )
    GemArrowView[3] = AddView( baseview, "arrow3", 309, 370, 97, 98, false, false )
    GemArrowView[4] = AddView( baseview, "arrow4", 79, 507, 97, 98, false, false )
    GemArrowView[5] = AddView( baseview, "arrow5", 199, 507, 97, 98, false, false )
    GemArrowView[6] = AddView( baseview, "arrow6", 309, 507, 97, 98, false, false )

    GemSelectView = AddView( baseview, "GemSelectView", 21, 317, 97, 98, false, false )

    AddButtonView( baseview, "1", 21, 317,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    AddButtonView( baseview, "2", 131, 317,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    AddButtonView( baseview, "3", 241, 317,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    AddButtonView( baseview, "4", 21, 450,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    AddButtonView( baseview, "5", 131, 450,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)
    AddButtonView( baseview, "6", 241, 450,  97, 98, "OnGemClick", "", 10, "ffffffff", false, "", nil, nil, 0)

    GemInfos = {}
    GemInfos[1] = AddLabelView(baseview, "GemInfo1", -10, 410, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")
    GemInfos[2] = AddLabelView(baseview, "GemInfo2", 100, 410, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")
    GemInfos[3] = AddLabelView(baseview, "GemInfo3", 210, 410, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")
    GemInfos[4] = AddLabelView(baseview, "GemInfo4", -10, 543, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")
    GemInfos[5] = AddLabelView(baseview, "GemInfo5", 100, 543, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")
    GemInfos[6] = AddLabelView(baseview, "GemInfo6", 210, 543, 160, 33, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, "")

    InlayBtn = AddButtonView( BottomBlackMask, "InlayBtn", 245, 20,  151, 72, "OnInlayBtnClick", "", 10, "ffffffff", false, "", "png/ui/generalButtons/inlay_btn.png", "png/ui/generalButtons/inlay_btn_on.png", 1)
    GemTip = AddView( baseview, "GemTip", 103, 462, 160, 40, false, false )
    -- AddLabelView(GemTip, "GemTip1", 0, 0, 160, 40, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&inlayGemTip1"))
    -- AddLabelView(GemTip, "GemTip2", 0, 0, 160, 100, AlignCenter, FONT_TYPE, 20, FONT_COLOR, false, GetMultiLang("ml_EquipmentWindow&&inlayGemTip2"))



end



SoulViewEquipName = nil
SoulViewItemName = nil
SoulEquipImg = nil
SoulItemBg = nil
SoulItemImg = nil
SoulDefaultAttribLable = nil
SoulAttribTitle = nil
SoulAttribValue = nil
SoulItemNeedNumLabel = nil
SoulitemCurNumLabel = nil
SoulCostLable = nil
SoulInfoListView = nil
SoulInfoDefaultView = nil
SoulEffectView = nil
SoulCostBg0 = nil
SoulDarkRightArrow = nil
SelectSoulBtn = nil
--生成灵魂页 pageview
function CreateSoulView()

    local tag = "strengthenView"
    MPageId = PagesView:addPage(tag, 375, 817)
    local baseview = PagesView:getPageView(MPageId)

    local equipWidth = ItemWidth - 12
    local equipHeight = ItemHeight - 12


    AddImageView( baseview, "soulContainer1", 46, 67, 91, 91, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png")
    AddImageView( baseview, "soulContainer2", 230, 67, 91, 91, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png")
    AddImageView( baseview, "soulContainer3", 233, 70, 84, 84, false, false, false, "png/ui/windows/HeroFullInfoWindow/equipment_armor.png")

    AddButtonView( baseview, "selectSoulBtn", 49, 70, 85, 85, "OnSelectSoulClicked", "", 10, "ffffffff", false, "", nil, nil, 1)
    SoulItemBg = AddImageView( baseview, "soulContainer4", 49, 70, 85,  85, false, false, false, "png/ui/frames/item_bg.png")

    SoulEquipImg = AddImageView(baseview, "curEquipIcon", 239, 76, equipWidth, equipHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/equipment_armor.png", true)
    SoulItemImg = AddImageView(baseview, "soulItem", 52, 74,  equipWidth,  equipHeight, false, false, false, "", true)

    AddImageView( baseview, "rightArrow", 152, 91, 70, 52, false, false, false, "png/ui/windows/EquipmentWindow/green_right_arrow.png")
    SoulDarkRightArrow = AddImageView( baseview, "rightArrow", 152, 91, 70, 52, false, false, false, "png/ui/windows/EquipmentWindow/dark_right_arrow.png")
    SoulDarkRightArrow:setHide(true)


    SelectSoulBtn = AddButtonView( baseview, "selectSoulBtn", 35, 170, 111, 47, "OnSelectSoulClicked", "", 10, "ffffffff", false, "", "png/ui/windows/EquipmentWindow/select_soul_btn.png", "png/ui/windows/EquipmentWindow/select_soul_btn_on.png", 0)

    AddImageView( baseview, "infoBg", 16, 233, 335, 245, false, false, false, "png/ui/windows/EquipmentWindow/info_bg.png")


    AddButtonView( baseview, "attachSoulBtn", 198, 493, 127, 69, "OnAttachSoulClicked", "", 10, "ffffffff", false, "", "png/ui/generalButtons/attach_soul_btn.png", "png/ui/generalButtons/attach_soul_btn_on.png", 0)

    AddImageView( baseview, "soulBg", 48, 509, 133, 37, false, false, false, "png/ui/windows/EquipmentWindow/soul_cost_bg.png")
    SoulCostBg0 = AddImageView( baseview, "soulBg", 48, 509, 133, 37, false, false, false, "png/ui/windows/EquipmentWindow/soul_cost_0_bg.png")

    AddImageView( baseview, "silverIcon", 36, 509, 36, 36, false, false, false, "png/item/resource/Yin_bi_01_small.png")

    SoulViewEquipName = AddLabelView(baseview, "equipName", 195, 32, 160, 36, AlignCenter, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&equipName"))
    SoulViewItemName = AddLabelView(baseview, "soulName", 11, 32, 160, 36, AlignCenter, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&magicName"))

    AddLabelView(baseview, "soulEffectTitle", 194, 159, 160, 36, AlignCenter, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&curMagicEffect"))
    SoulDefaultAttribLable = AddLabelView(baseview, "soulEffectLabel", 194, 185, 160, 36, AlignCenter, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_EndBattleWindow&&nothing"))

    SoulAttribTitle = AddLabelView(baseview, "SoulAttribTitle", 220, 185, 160, 36, AlignLeft, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&attrib"))
    SoulAttribValue = AddLabelView(baseview, "SoulAttribValue", 275, 185, 160, 36, AlignLeft, FONT_TYPE_22, 22, FONT_COLOR_WHITE, false, "+0")

    SoulItemNeedNumLabel = AddLabelView(baseview, "SoulItemNeedNumLabel", 37, 126, 91, 30, AlignRight, FONT_TYPE, 20, FONT_COLOR_WHITE, false, "/0")
    SoulitemCurNumLabel = AddLabelView(baseview, "SoulitemCurNumLabel", 37, 126, 91, 30, AlignRight, FONT_TYPE, 20, FONT_COLOR_WHITE, false, "0")

    SoulCostLable = AddLabelView(baseview, "SoulitemCurNumLabel", 36, 514, 133, 30, AlignRight, FONT_TYPE, 20, FONT_COLOR_WHITE, false, "0")

    SoulEffectView = AddView(baseview, "SoulEffectView", 275, 112, 2, 2, false, false)


    -- 灵符信息

    SoulInfoDefaultView = AddView(baseview, "SoulInfoDefaultView", 16, 233, 335, 245, false, false)
    AddLabelView(SoulInfoDefaultView, "InfoDefault1", 37, 82, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&magicTip1"))
    AddLabelView(SoulInfoDefaultView, "InfoDefault1", 37, 122, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&magicTip2"))


    SoulInfoListView = baseview:addControl("scrollview")
    SoulInfoListView:setTag("SoulInfoListView")
    SoulInfoListView:setSize(325, 235)
    SoulInfoListView:setPosition(21, 238)
    SoulInfoListView:scrollToTop()



    CreateGemView()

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
            ScrollUpBtnTable[i]:setHide(false)
            ScrollDownBtnTable[i]:setHide(false)
        else
            ScrollUpBtnTable[i]:setHide(true)
            ScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end


function InitHoldButtonTimer()
    HoldButtonTimerFlag = 0

    if HoldButtonTimer == nil then
        HoldButtonTimer = thisGroup:StoneTimerRegisterCallBack("onHoldButtonTimerCallBack", 1, true)
    end
end

function onHoldButtonTimerCallBack(ft)

    HoldButtonTimerFlag = HoldButtonTimerFlag + 1
    if HoldButtonTimerFlag >= 2 then
        StoneTimerDisableTimer(HoldButtonTimer)
        ShowHeroDetailInfo()
    end

end


function OnScrollUpClicked()
    PagesView:gotoPrevPage()
end

function OnScrollDownClicked()
    PagesView:gotoNextPage()
end



FontColor = {}
FontColor[1] = FONT_COLOR_BLUE
FontColor[2] = FONT_COLOR_PURPLE
FontColor[3] = FONT_COLOR_ORANGE
FontColor[4] = FONT_COLOR_RED
FontColor[5] = FONT_COLOR_RED
FontColor[6] = FONT_COLOR_RED
function InitGemContainer()-------------------------------------------------------------------------------------------

    CurGemContainer = nil

    local equip = AllEquipData[CurEquipKey]
    local canAddNum = GetGemCanAddNum(CurEquipKey)
    local gems = nil
    local gemIndex = nil
    XCLOG("InitGemContainer :"..tostring(canAddNum))

    for i=1, 6 do

        GemBgContainers[i]:deleteAllSubView()
        GemContainers[i]:deleteAllSubView()
        GemContainers[i]:setAlpha(255)
        GemInfos[i]:setHide(true)

       
       gems = AllEquipArchiveData[equip.archiveId].gems


        if (i > canAddNum) then
      
            AddImageView(  GemBgContainers[i], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png", true)
            --AddImageView(  GemBgContainers[i], "gemTip", 19, 13, 59, 69, false, false, false, "png/ui/windows/EquipmentWindow/lock_tip_".. i ..".png", true)
            AddLabelView(GemBgContainers[i], "1", 0, 7, 97, 32, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, GetMultiLang("ml_EquipmentWindow&&openLock"))
            AddLabelView(GemBgContainers[i], "2", 0, 32, 97, 32, AlignCenter, "Default-22", 22, FontColor[i], false, FontText[i])
            AddLabelView(GemBgContainers[i], "3", 0, 58, 97, 32, AlignCenter, "Default-22", 22, FontColor[i], false, GetMultiLang("ml_EquipmentWindow&&magic"))
              if gems~= nil then
            -- --     XCLOG("________________________________________________________________++++++++++++++++++++++")
                  gemIndex = gems[tostring(i)]
                  if (gemIndex ~= nil and gemIndex ~= 0) then
                    GemInfos[i]:setHide(false)
                   local tempGemBaseData = GetGemBaseData(gemIndex)
                    AddGem(tempGemBaseData, i)
                  AddImageView(  GemBgContainers[i], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container.png", true)
                 end
             end
        else
                   
        XCLOG("type gems  == " .. type(gems))

           if gems~= nil then
                gemIndex = gems[tostring(i)]
                if (gemIndex ~= nil and gemIndex ~= 0) then

                    GemInfos[i]:setHide(false)
            
                    XCLOG("gemIndex  == " .. gemIndex)
                    XCLOG("type gemIndex  == " .. type(gemIndex))

                    local tempGemBaseData = GetGemBaseData(gemIndex)
                    AddGem(tempGemBaseData, i)
                    AddImageView(  GemBgContainers[i], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container.png", true)
                 else
                    AddImageView(  GemBgContainers[i], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container_empty.png", true)
                 end
            else
               AddImageView(  GemBgContainers[i], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container_empty.png", true)
           end

        end

    end

end



--初始化宝石
function InitGems()

    InitGemData()

    CheckBagGemEmpty()

    InlayBtn:setHide(true)
    BottomBlackMask:setHide(true)
    GemTip:setHide(false)

    --初始化 宝石
 	InitGemContainer()
    AddItemsToList(false)
end


function GetGemCanAddNum(equipKey)---------------------------------------------------------------------------

   local  CurEquipSoulData = nil
   local holeNum = 0
   local t = true

    local equip = AllEquipArchiveData[ tostring(equipKey)]
     if (equip.magic ~= nil and equip.magic ~= 0) then
        XCLOG("GetGemCanAddNum : "..tostring(equip.magic))
         local jsonStr = DataCenterGetUserArchiveObjectString("item_magic&&" .. equip.magic)
         XCLOG("GetGemCanAddNum : "..tostring(jsonStr))
         if (jsonStr ~= nil) then
            CurEquipSoulData = json4lua_decode( jsonStr )
            holeNum = tonumber(CurEquipSoulData.holeNum)
            XCLOG("________________________________________________________________+++" .. holeNum)
        else
            XCLOG("**************++++++++++++++++++++++++++$$$$$$$$$$$$$$$$$$$$$$")
            CurEquipSoulData = nil
        end
    end
    XCLOG("GetGemCanAddNum(equipKey) :"..tostring(holeNum))
    return holeNum


 -- local gems = AllEquipArchiveData[tostring(equipKey)].gems

 --    local count = 0
 --    if (gems == nil) then
 --        return 0
 --    end

 --    for key, value in pairs(gems) do
        
 --        count = count + 1
 --    end
 --     XCLOG("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++$$$$ " .. count)
 --    return count
   
end

--快速购买
function OnQuickBuyBtnClick()
    if (PlayerInfoData.silver < CurQuickCost) then
        ShowMessage(MainWindow, "tip", nil, "银币不足", nil, nil, nil, nil, false)
        return
    end


    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.buyItem"
    DataTable[2] = {CurQuickBuyItem.id, 1, HeroData.archiveId}
    RequestBackEndToRecordNewGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnQuickBuyBtnClickEnd", 1)

end

QuickBuyFlag = false
function OnQuickBuyBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then

        InitEquipData()

        SelectedItem = CurQuickBuyItem

        local table = json4lua_decode( str )

        local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
        AllEquipArchiveData = json4lua_decode( json )
        XCLOG("AllEquipArchiveData  json : " .. json)


        AllEquipData[tonumber(table.equipmentId)] = CurQuickBuyItem
        SelectedItem.archiveId = tostring(table.equipmentId)

        QuickBuyFlag = true
        OnEquipClickEnd()


        InitPlayerData()


    else
        MainWindow:setEnable(true)
        ShowErrorCodeMessage(ec)
    end
end


--刷新底部信息
function RefreshBottomPanel(data, equipFlag, wearingFlag, materialFlag, key)
    CurBottomShowData = data


    LeftBtnBg2:setHide(true)
    GetItemBtn:setHide(true)
    RemoveGemBtn:setHide(true)
    RemoveEquipBtn:setHide(true)
    BottomMagicAttrib:setHide(true)
    SyntheticBtnHide()

    local url = "png/item/gem/Fangyushi_03.png"

    ColorArrowView:deleteAllSubView()
    BottomIconView:deleteAllSubView()


    if (equipFlag == true) then

        local itemData = GetItemDataByItemId(data.id)

        local imgUrl = ColorArrowUrl[itemData.color]
        url = EQUIP_BASE_URL .. itemData.icon

        AddImageView( ColorArrowView, "arrow", 0, 0, 132, 42, false, false, false, imgUrl, true)

        BottomItemName:setText(GetSoulEquipName(itemData.name, nil, data.archiveId))
        BottomItemUsage:setX( OldBottomItemInfoX )

        AvailableLevelTitle:setText(GetMultiLang("ml_BagWindow&&useLevel"))
        AvailableLevel:setText(data.requireLevel)
        BottomCountTitle:setText(GetMultiLang("ml_BagWindow&&type"))

        StrengthenArrow:setHide(false)
        StrengthenIconInfo:setHide(false)

        if (materialFlag == true) then
 --           GetItemBtn:setHide(false)
        elseif (wearingFlag == true) then
            RemoveEquipBtn:setHide(false)
        end

        local archiveData = nil
        if (key ~= nil) then
            archiveData = AllEquipArchiveData[key]
        else
            archiveData = AllEquipArchiveData[data.archiveId]
        end

        local strengthenLevel = 0
        local effectValue = data.effectValue
        if (archiveData ~= nil) then
            strengthenLevel = archiveData.level
            effectValue = data.effectValue + math.ceil(strengthenLevel * data.strengthValue)
        end
        StrengthenIconInfo:setText(GetMultiLang("ml_EquipmentWindow&&strengthenFirstWord") .. " " .. strengthenLevel)


        local tempText = GetAttribAllInfo(data.effectType, effectValue)

        local magicAttribText = ""
        if (archiveData.magic ~= nil and archiveData.magic ~= 0) then
            XCLOG("archiveData.magic : " .. tostring(archiveData.magic))
            local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. archiveData.magic)
            local magicData = json4lua_decode(json)

            local curPartSoulEffect = magicData["magicEffect"..CurEquipType]
            curPartSoulEffect = curPartSoulEffect[1]
            XCLOG("curPartEffect : " .. json4lua_encode(curPartEffect))

            magicAttribText = " (+" .. GetAttribPercentValue(curPartSoulEffect[1], curPartSoulEffect[2]) .. ")"

            BottomMagicAttrib:setText(magicAttribText)
            local textW = BottomItemUsage:checkLabelStrWidth(tempText)
            BottomMagicAttrib:setX(OldBottomItemUsageX + textW)

            BottomMagicAttrib:setHide(false)
        end


        BottomItemUsage:setText(tempText)

        local TextW = BottomItemUsage:checkLabelStrWidth(tempText .. magicAttribText)
        AddGemUsageText(TextW, data)

        local sellPrice = GetEquipmentSellPrice(archiveData.id)


        BottomCount:setText(GetEquipPartName(CurEquipType))
        BottomItemInfo:rtClear()
        BottomItemInfo:rtAppendText(itemData.desc2, "Default-20", 20, "FFFFFFFF")
        BottomPrice:setText(sellPrice)

    else
        AddImageView( ColorArrowView, "arrow", 0, 0, 132, 42, false, false, false, "png/ui/frames/item_arrow.png", true)

        BottomItemUsage:setX( OldBottomItemInfoX - 70 )
        BottomGemUsage:setHide(true)

        BottomCountTitle:setText(GetMultiLang("ml_BagWindow&&holdNum"))

        StrengthenArrow:setHide(true)
        StrengthenIconInfo:setHide(true)

        local itemData = GetItemDataByItemId(data.id)
        BottomItemName:setText(itemData.name)

        local CurNum = nil
        if (materialFlag == true) then

            AvailableLevelTitle:setText(GetMultiLang("ml_EquipmentWindow&&useLevel"))

            -- GetItemBtn:setHide(false)
            BottomItemUsage:setText(itemData.desc1)


            CurNum = 0
            local bagItem = GetBagItemById(data.id)

            if (bagItem ~= nil) then
                CurNum = bagItem
            end

            url = MATERiAL_BASE_URL .. itemData.icon

        else
            if (wearingFlag == true) then
                AvailableLevelTitle:setText(GetMultiLang("ml_EquipmentWindow&&gemLevel"))

                RemoveGemBtn:setHide(false)
                if (GemChangedFlag ~= true) then

                    if (CheckCanSynthetic(GemData, data) == true) then

                        SyntheticBtnShow()
                    end
                end


                for key, value in pairs(data) do
                    XCLOG("key ... " .. key)
                end

                local tempGemBaseData = GetGemBaseData(tonumber(data.id))

                local tempText = GetAttribAllInfo(tempGemBaseData.effectType, tempGemBaseData.effectValue)


                BottomItemUsage:setText(tempText)

            end

            url = GEM_BASE_URL .. itemData.icon

            CurNum = 1
            if (GemData ~= nil) then
                local bagItem = GemData[tostring(data.id)]

                if (bagItem ~= nil) then
                    CurNum = bagItem.count + 1
                end
            end


            LeftBtnBg2:setHide(false)
        end

        BottomCount:setText(CurNum)
        BottomItemInfo:rtClear()
        BottomItemInfo:rtAppendText(itemData.desc2, "Default-20", 20, "FFFFFFFF")
        BottomPrice:setText(itemData.sellPrice)
    end

    AddImageView( BottomIconView, "icon", 0, 0, 72, 72, false, false, false, url, true)
end


--清空底部
function CleanBottomPanel()

    LeftBtnBg2:setHide(true)
    GetItemBtn:setHide(true)
    RemoveGemBtn:setHide(true)
    RemoveEquipBtn:setHide(true)
    SyntheticBtnHide()


    ColorArrowView:deleteAllSubView()
    BottomIconView:deleteAllSubView()


    BottomItemUsage:setX( OldBottomItemInfoX - 103 )
    BottomGemUsage:setHide(true)

    BottomCountTitle:setText(GetMultiLang("ml_BagWindow&&type"))


    StrengthenArrow:setHide(true)
    StrengthenIconInfo:setHide(true)

    BottomItemName:setText("")
    BottomItemUsage:setText("")
    BottomMagicAttrib:setText("")
    AvailableLevel:setText("")
    BottomCount:setText("")
    BottomItemInfo:rtClear()
    BottomPrice:setText("")

end



function CheckCanSynthetic(data, subData)
    if (GemData == nil) then
        return
    end

    for key, value in pairs(data) do


        if (value.itemId == subData.id) then

            local tempGemBaseData = GetGemBaseData(tonumber(value.itemId))
            if (value.count >= 2 and tempGemBaseData.nextLevelId ~= -1) then

                return true
            else
                return false
            end
        end
    end
end


--添加宝石属性
function AddGemUsageText(TextW, data)
    BottomGemUsage:setText("")

    if (ChangeGems == nil) then
        BottomGemUsage:setHide(true)
        return
    end

    BottomGemUsage:setHide(false)

    -- local gemsNum = #ChangeGems
    local text = nil
    local curText = nil
    local lastText = ""

    local firstFlag = true
    for i=1, 6 do
        if (ChangeGems[i] ~= nil) then
            XCLOG("type(ChangeGems[i])  ``  " .. type(ChangeGems[i]))


            local tempGemBaseData = GetGemBaseData(tonumber(ChangeGems[i]))
            text = SetEquipValue(BottomGemUsage, tempGemBaseData.effectType, tempGemBaseData.effectValue, true)

            if (firstFlag == true) then
                curText = text
                firstFlag = false
            else
                curText = lastText .. " " .. text
            end

            BottomGemUsage:setText(curText)

            lastText = curText
        end
    end

    if (TextW ~= nil) then
        BottomGemUsage:setX(OldBottomItemInfoX + TextW + 10)
    end


end



--获得强化的新物品
function GetStrengthenNewItem(data, lvlUp, curLevel)


    CurStrengthenLv = lvlUp
 --   data.effectValue = data.effectValue + addedNum

    local tempEquipArchiveData = AllEquipArchiveData[data.archiveId]
    tempEquipArchiveData.level = curLevel

    local writeJson = json4lua_encode( tempEquipArchiveData )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. data.archiveId, writeJson)
end


--移除装备
function RemoveEquip(data)
    local tempEquipArchiveData = AllEquipArchiveData[data.archiveId]
    tempEquipArchiveData.ownerId = 0

    local writeJson = json4lua_encode( tempEquipArchiveData )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" ..data.archiveId, writeJson)

    local tempHeroArchiveData = ArchiveHeroData[HeroData.archiveId]
    local equipment = tempHeroArchiveData.equipment
    RemoveChildOnArr(equipment, tonumber(data.archiveId))

    tempHeroArchiveData.teamId = nil
    writeJson = json4lua_encode( tempHeroArchiveData )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroData.archiveId, writeJson)

    EquipContainer[CurEquipType]:deleteAllSubView()

end

--移除数组小工具
function RemoveChildOnArr(arr, child)

    for i=1, #arr do
        if(arr[i] == child) then

            table.remove(arr, i)

            return
        end
    end
end


-- 卸下按钮
function OnEquipDownBtnClick(btn)

    if (GetCanPushNum() <= 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&bagFull"), nil, nil, nil, nil, false)
        return
    end

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.takeoffEquipment"
    DataTable[2] = {SelfHeroIDToTeamPosition(HeroData.archiveId), CurBottomShowData.archiveId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnEquipDownBtnClickEnd", 1)
end


--卸下回调
function OnEquipDownBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    if (ec == 0) then

        RemoveEquip(CurBottomShowData)

        CurPartType = CurEquipType
        EquipRedPointImgs[CurEquipType]:setHide(false)
        OnEquipmentButtonClicked()

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end


        CheckSendUpdateHeroFullInfo()

        RefreshCurEmptyEquipData()

    else

        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end


--宝石卸下
function OnGemDownBtnClick(btn)

    --MainWindow:setEnable(false)

    local equip = AllEquipData[CurEquipKey]

    local DataTable = {}
    DataTable[1] = "Item.unloadGem"
    DataTable[2] = {equip.archiveId, tostring(CurGemContainerIndex)}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGemDownBtnClickEnd", 1)

end


--宝石卸下回调
function OnGemDownBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then

        RemoveGem(CurBottomShowData)
        AddItemsToList(false)
        RemoveGemBtn:setHide(true)

        local equip = AllEquipData[CurEquipKey]
        RefreshBottomPanel(equip, true)

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

        UpdataGemEnable()
        CheckBagGemEmpty()
        CheckSendUpdateHeroFullInfo()
    else

        ShowErrorCodeMessage(ec)
    end

end


--移除宝石
function RemoveGem(data)
    local gemWidth = 97 - 20
    local gemHeight = 98 - 20


    AddGemOnBag(ChangeGems[CurGemContainerIndex])
  --  AddGemOnBag(data)


    local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]
    tempEquipArchiveData.gems[tostring(CurGemContainerIndex)] = 0


    writeJson = json4lua_encode( tempEquipArchiveData )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. CurEquipKey, writeJson)

    CurGemContainer:deleteAllSubView()
    GemInfos[CurGemContainerIndex]:setHide(true)
    ChangeGems[CurGemContainerIndex] = nil

    GemBgContainers[CurGemContainerIndex]:deleteAllSubView()
    AddImageView(  GemBgContainers[CurGemContainerIndex], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container_empty.png", true)

end

--镶嵌宝石
function OnInlayBtnClick(btn)

    MainWindow:setEnable(false)

    local equip = AllEquipData[CurEquipKey]
    local arr = GetChangedGemContainerData()

    local DataTable = {}
    DataTable[1] = "Item.embedGem"
    DataTable[2] = {equip.archiveId, arr}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnInlayBtnClickEnd", 1)
end



--镶嵌宝石回调
function OnInlayBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then

       local arr = GetChangedGemContainerData()
       InitGemData()
       
       
        for index, data in pairs(ChangeGems) do
            GemBgContainers[index]:deleteAllSubView()
            AddImageView( GemBgContainers[index], "gemBg", 0, 0, 97, 98, false, false, false, "png/ui/windows/EquipmentWindow/gem_container.png", true )
        end

        InlayBtn:setHide(true)
        BottomBlackMask:setHide(true)
        GemContainers[1]:setAlpha(255)
        GemContainers[2]:setAlpha(255)
        GemContainers[3]:setAlpha(255)
        GemContainers[4]:setAlpha(255)
        GemContainers[5]:setAlpha(255)
        GemContainers[6]:setAlpha(255)

        GemTip:setHide(false)

        GemChangedFlag = nil


        local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]
        for i=1, #arr do
            tempEquipArchiveData.gems[arr[i].pos] = arr[i].itemId
        end


        writeJson = json4lua_encode( tempEquipArchiveData )

        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. CurEquipKey, writeJson)


        if (ChangeGems[CurGemContainerIndex] ~= nil and ChangeGems[CurGemContainerIndex] ~= 0) then

            local table = json4lua_decode (str)

            local gemId = table.gems[tostring(CurGemContainerIndex)]
            local curGemData = GetItemDataByItemId(gemId)
            RefreshBottomPanel(curGemData, false, true)

        else

            local equip = AllEquipData[CurEquipKey]
            RefreshBottomPanel(equip, true)
        end

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

        CheckBagGemEmpty()
        AddItemsToList(false, true)
        InitChangeGems(tempEquipArchiveData.gems)
        -- CurGemContainerIndex = -1
        UpdataGemEnable()
        CheckSendUpdateHeroFullInfo()
    else
        -- InlayBtn:setHide(true)
        -- BottomBlackMask:setHide(true)
        
        ShowErrorCodeMessage(ec)

    end

    MainWindow:setEnable(true)

end

--合成宝石
function onSyntheticClick(btn)
    MainWindow:setEnable(false)
    local equip = AllEquipData[CurEquipKey]

    local DataTable = {}
    DataTable[1] = "Item.ugradeGemInEquipment"
    DataTable[2] = {equip.archiveId, tostring(CurGemContainerIndex)}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "onSyntheticClickEnd", 1)
end

--合成宝石回调
function onSyntheticClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then

        ShowGemIconEffect("SyntheticEnd")
        CheckSendUpdateHeroFullInfo()
    else
        --ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--获得可合成的宝石
function GetSyntheticGem(id)
  --  local loopNum = #GemData
    local tempData = nil

    for key, value in pairs(GemData) do
        if (value.itemId == id) then
            if (value.count >= 2) then
                SyntheticGemStart(value, key)
            else
                -- 提示不足
            end

            return
        end
    end


end


--旧的宝石移除 新的宝石添加
function SyntheticGemStart(bagGem, index)
    local newGemBaseData = GetSyntheticNewGem(bagGem)
    if (newGemBaseData == nil) then
        XCLOG("  newGemBaseData == nil ")
        return
    end
    XCLOG("  ,,, ` 1 ")
    bagGem.count = bagGem.count - 2
    if (bagGem.count == 0) then
        GemData[tostring(index)] = nil
    end

    local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]
    tempEquipArchiveData.gems[tostring(CurGemContainerIndex)] = newGemBaseData.id

    writeJson = json4lua_encode( tempEquipArchiveData )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. CurEquipKey, writeJson)


--    HeroData.equip[CurEquipType]["gems"][CurGemContainerIndex] = newGemBaseData
    AddGem(newGemBaseData)

    AddItemsToList(false)
    RefreshBottomPanel(newGemBaseData, false, true)

    if (HeroData.teamId == 1) then
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    end

end


--获得宝石base数据
function GetSyntheticNewGem(data)

    local tempGemBaseData = GetGemBaseData(tonumber(data.itemId))

    local newGemItemId = tempGemBaseData.nextLevelId
    local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. newGemItemId)
    local gem = json4lua_decode( json )
    gem.archiveId = tostring(newGemItemId)
    GemBaseData[tonumber(newGemItemId)] = gem

    return GemBaseData[tonumber(newGemItemId)]

end


--点击强化的物品 显示tip
function OnStrengthenItemClick(btn)
    local tag = btn:getTag()
    local data = MaterialBtnData[tag]
    local targetX = btn:getX()
    local targetY = btn:getY()



    if (tag == "StrengthenSubBtn1") then

        --EquipSelectView:setHide(true)
        GemSelectView:setHide(true)
        MaterialSelectView:setHide(false)
        MaterialSelectView:setPosition(targetX, targetY)

        RefreshBottomPanel(data, true, true, true, data.oldId)
    else


        ShowToolTipCenter(ITEM_TYPE_TO_RES_PATH[data.type] .. data.icon, data.name, data.desc1, data.id, "EquipmentWindow")

        -- RefreshBottomPanel(data, false, true, true)
    end

end


function OnQuickBuyIconClick(btn)
    QuickBuySelectView:setX(btn:getX())
    QuickBuySelectView:setY(btn:getY())
end


--点击强化按钮
function OnStrengthenBtnClick(btn)

    local cost = GetStrengthenCostNum()
    if (PlayerInfoData.silver < cost) then

        ShowMessage(MainWindow, "tip", ACTIVITYS_EXCHANGE, GetMultiLang("ml_EquipmentWindow&&silverNotEnoughTip"), GetMultiLang("ml_EquipmentWindow&&toExchange"), nil, ToActivityWindow, nil)
        return
    end

    MainWindow:setEnable(false)


    local DataTable = {}
    DataTable[1] = "Item.strengthEquipment"
    DataTable[2] = {CurEquipKey, 0}
    RequestBackEndToRecordNewGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnStrengthenBtnClickEnd", 1)

end


--点击自动强化
function OnStrengthenBtn2Click()

    local cost = GetStrengthenCostNum()
    if (PlayerInfoData.silver < cost) then

        ShowMessage(MainWindow, "tip", ACTIVITYS_EXCHANGE, GetMultiLang("ml_EquipmentWindow&&silverNotEnoughTip"), GetMultiLang("ml_EquipmentWindow&&toExchange"), nil, ToActivityWindow, nil)
        return
    end


    MainWindow:setEnable(false)


    local DataTable = {}
    DataTable[1] = "Item.strengthEquipment"
    DataTable[2] = {CurEquipKey, 1}
    RequestBackEndToRecordNewGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnStrengthenBtn2ClickEnd", 1)

end


--自动强化回调
function OnStrengthenBtn2ClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnStrengthenBtn2ClickEnd   str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then

        local table = json4lua_decode(str)

        local data = AllEquipData[CurEquipKey]


        GetStrengthenNewItem(data, table.lvlUp, table.level)

        CurStrengthenItem = data
        SetStrengthenItem(data, true)
        CheckNeedLvForUpgradeEquip()

        RefreshBottomPanel(data, true, true)
        RefreshStrengthenCost(data)


        MaterialSelectView:setHide(true)
        GemSelectView:setHide(true)


        InitPlayerData()

        AddEquip(AllEquipData[CurEquipKey])
        CheckSendUpdateHeroFullInfo()

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

        Addeffect(BigEffectView, EFFECT_TYPE_AUTO_STRENGTHEN, 1, "effect", "AutoStrengthenEffectEnd", nil, 0, 0, 1)


    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end


end

--特效播放完毕
function AutoStrengthenEffectEnd()

    MainWindow:setEnable(true)
end


--去奇遇
function ToActivityWindow(index)

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessage(GetMultiLang2("ml_Dock&&activitysLevelLock", 1, tmpInfo.value), 1 )
        return
    end

    local bos = ByteArrayOutputStream()
    bos:writeInt( index )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")


    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ActivitysWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end


--获得强化所花费
function GetStrengthenCostNum()
    local data = AllEquipData[CurEquipKey]

    local archiveData = AllEquipArchiveData[data.archiveId]



    local json = DataCenterGetUserArchiveObjectString("global_setting&&strengthTypeMod" .. data.effectType)

    local globalSettingData = json4lua_decode( json )
    local value1 = globalSettingData.value



    local tmpEquipLevel = archiveData.level
    if (tmpEquipLevel == nil) then
        tmpEquipLevel = 0
    end
    local targetEquipLevel = tmpEquipLevel + 1

    local cost = GetDataCenterInfoTool("equipment_level", targetEquipLevel .. "&&silver")

    if (cost == nil) then
        cost = 0
    end
    cost = roundNumber(cost * value1)

    return cost

end


--强化按钮 回调
function OnStrengthenBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then
        local table = json4lua_decode(str)

        local data = AllEquipData[CurEquipKey]


        GetStrengthenNewItem(data, table.lvlUp, table.level)
--        AllEquipData[CurEquipKey] = data

        CurStrengthenItem = data
        SetStrengthenItem(data, true)
        CheckNeedLvForUpgradeEquip()

        RefreshBottomPanel(data, true, true)
        RefreshStrengthenCost(data)

        --EquipSelectView:setHide(false)
        MaterialSelectView:setHide(true)
        GemSelectView:setHide(true)

        ShowStrengthenEffect(CurStrengthenLv)
        InitPlayerData()

        AddEquip(AllEquipData[CurEquipKey])
        CheckSendUpdateHeroFullInfo()

        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

        --新手
        if (NewGuideStep > NEW_GUIDE_EQUIP_BUY1 and NewGuideStep <= NEW_GUIDE_EQUIP_STRENGTHEN2) then
            -- RequestBackEndToRecordNewGuideStep()
            NewGuideStep = NewGuideStep + 1
            NewGuideStrengthenStep = NewGuideStrengthenStep + 1
            IntoNewGuideMode()
        end
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end

end


--刷新强化 花费
function RefreshStrengthenCost(data)
    local goldGapX = 2

    local cost = GetStrengthenCostNum()


    local curStrengthenCost = tostring(cost)
    GoldNum:setText(cost)

    local labelX = GoldNum:getX()
    local labelW = GoldNum:getWidth()
    local TextW = GoldNum:checkLabelStrWidth(curStrengthenCost)

    local iconTargetX = labelX + labelW/2 + TextW/2 + goldGapX
    GoldIcon:setX(iconTargetX)
    XCLOG(" RefreshStrengthenCost  2 >> ")
    CheckCanStrengthen(data)
    XCLOG(" RefreshStrengthenCost  3 >> ")
end

function CheckCanStrengthen(data)
    local tempEquipArchiveData = AllEquipArchiveData[data.archiveId]

    XCLOG("UserLevelData.strengthLimit  ~" .. UserLevelData.strengthLimit)
    XCLOG("tempEquipArchiveData.level  ~" .. tempEquipArchiveData.level)
    XCLOG("type(UserLevelData.strengthLimit)  ~" .. type(UserLevelData.strengthLimit))
    XCLOG("type(tempEquipArchiveData.level)  ~" .. type(tempEquipArchiveData.level))

    XCLOG("CurEquipType  : " .. CurEquipType )
    if (CurEquipType == 5) then

        NextAddedTipInfo:setText(GetMultiLang("ml_EquipmentWindow&&shoeUnableStrengthen"))
        NextAddedTipInfo:setHide(false)
        NextAddedInfo:setHide(true)
--[[

        StrengthenBtnView:setHide(true)
        StrengthenBtnView2:setHide(true)
]]


        StrengthenBtn:setEnable(false)
        StrengthenBtnView:enableBrightnessDecay(0.4)

        StrengthenBtnView2:enableBrightnessDecay(0.4)
        StrengthenBtnView2:setEnable(false)


    elseif (UserLevelData.strengthLimit > tempEquipArchiveData.level) then
        NextAddedTipInfo:setHide(true)
        NextAddedInfo:setHide(false)
        StrengthenBtn:setEnable(true)
        StrengthenBtnView:enableBrightnessDecay(1)

        StrengthenBtnView2:enableBrightnessDecay(1)
        StrengthenBtnView2:setEnable(true)

        StrengthenBtnView:setHide(false)
        StrengthenBtnView2:setHide(false)

    else
        NextAddedTipInfo:setText(GetMultiLang2("ml_EquipmentWindow&&needPlayerLevel", 1, (PlayerInfoData.level+1)))
        NextAddedTipInfo:setHide(false)
        NextAddedInfo:setHide(true)
        StrengthenBtn:setEnable(false)
        StrengthenBtnView:enableBrightnessDecay(0.4)

        StrengthenBtnView2:enableBrightnessDecay(0.4)
        StrengthenBtnView2:setEnable(false)

        StrengthenBtnView:setHide(false)
        StrengthenBtnView2:setHide(false)
    end

end


--检测可以添加的位置
function CheckCanAddPlace()---------------------------------------------------------------------------------

    local equip = AllEquipData[CurEquipKey]
    local canAddNum = GetGemCanAddNum(CurEquipKey)
    for i=1, canAddNum do
        if (equip.gems == nil) then
            return 1
        else
            if (equip.gems[i] == nil) then
                return i
            end
        end
    end

    return -1
end

function SyntheticBtnShow()
    SyntheticBtn:setHide(false)
end

function SyntheticBtnHide(stopFlag)
    SyntheticBtn:setHide(true)

end


--检测背包中是否有宝石
function CheckBagGemEmpty()
    if (GemData == nil) then
XCLOG("GemData == nil ~ " )
        GemSubShopView:setHide(false)
    else
        local tmpFlag = false
        for key, value in pairs(GemData) do
            tmpFlag = true
            XCLOG( " tmpFlag = true " )
        end

        if (tmpFlag) then
            GemSubShopView:setHide(true)
        else
            GemSubShopView:setHide(false)
        end

    end
end

--去商店
function OnQuickGemClick(btn)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ShopWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    JumpFlag = true

end


--检测是否可以升级装备
function CheckCanUpEquip(equip)

    if (CurMaterialData == nil ) then

        CurMaterialData = getMaterialData(1)
    end
    local materialData = CurMaterialData -- getMaterialData(1)
    local needNum1 = 4
    local needNum2 = 8
    local curNum1 = materialData[1].count
    local curNum2 = materialData[2].count

    if (curNum1 < needNum1 or curNum2 < needNum2) then

        return -1
    else
        return 1
    end

    return -1
end




--显示强化特效
function ShowStrengthenEffect(lv)
    XCLOG(" ShowStrengthenEffect  ....., ")
    local effectName = EFFECT_TYPE_QIANGHUA .. lv .. "xg"
    MainWindow:setEnable(false)
    Addeffect(BigEffectView, effectName, 1, "effect", "StrengthenEffectEnd", nil, 120, 20, 1)
end

function StrengthenEffectEnd()
    MainWindow:setEnable(true)
end

--显示装备升级特效
function ShowEquipUpEffect()

    Addeffect(BigEffectView, EFFECT_TYPE_UPGRADE, 1, "effect", "EquipUpEffectEnd", nil, 0, 20, 1)

end

function EquipUpEffectEnd()
    MainWindow:setEnable(true)
end

--装备升级 装备部位特效
function ShowEquipIconEffect()
    Addeffect(EquipSelectView, EFFECT_TYPE_UPGRADE_ICON, 1, "effect", nil, true, ItemWidth/2, ItemHeight/2, 1)
    RightPartView:setDelayEvent(0.6, "ChangeStrengthenEquip", 0)
    RightPartView:setDelayEvent(0.9, "ShowEquipUpEffect", 0)
end

function ChangeStrengthenEquip()
    AddEquip(CurStrengthenItem)
    SetStrengthenInfo(CurStrengthenItem)
    RefreshBottomPanel(CurStrengthenItem, true, true)
end

--显示宝石升级特效
function ShowGemIconEffect(effectEndFunc)
    local GemW = 97
    local GemH = 98
    Addeffect(GemSelectView, EFFECT_TYPE_UPGRADE_ICON, 1, "effect", "EquipUpEffectEnd", true, GemW/2, GemH/2, 1)
    if (effectEndFunc ~= nil) then
        RightPartView:setDelayEvent(0.5, effectEndFunc, 0)
    end

end


function SyntheticEnd()
    GetSyntheticGem(CurBottomShowData.id)
end


--初始化装备的数据
function InitEquipData()
    AllEquipData = {}
    local equip = nil
    local item = nil

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if (json ~= nil ) then

        AllEquipArchiveData = json4lua_decode( json )

        if (AllEquipArchiveData == nil) then
            AllEquipArchiveData = {}
        end

        for key, value in pairs(AllEquipArchiveData) do

            json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. value.itemId)
            equip = json4lua_decode( json )


            AllEquipData[tonumber(key)] = equip
            AllEquipData[tonumber(key)].archiveId = key


        end

    end
end

function GetItemDataByItemId(id)
    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    local item = json4lua_decode( json )
    return item
end


--获得背包装备数据 根据部位
function GetBagEquipByType(type)
    local equips = {}
    local b = false
    local equipData = nil
	
	if AllEquipArchiveData==nil then
		AllEquipArchiveData = {}
	end
	
    for key, value in pairs(AllEquipArchiveData) do
        equipData = AllEquipData[tonumber(key)]

        if (equipData ~= nil and equipData.part == type and value.ownerId == 0) then

            equips[tonumber(key)] = equipData
            equips[tonumber(key)].archiveId = key
            b = true
        end
    end

    return equips, b
end


--获取快速购买的装备 通过部位
function GetQuickEquipByType(type)
    local equip = nil
    local id = QUICK_BUY_EQUIP_ID[type]
    json = DataCenterGetUserArchiveObjectString("item_equipment&&" .. id)
    equip = json4lua_decode( json )

    return equip
end


--获取升级装备需要的材料
function GetMaterialById(id)

    local upgradeData = GetEquipUpgradeData(id)
    local i = 1
    local materials = {}
    for key, value in pairs(upgradeData.materials) do
        materials[i] = value

        i = i + 1
    end

    table.sort(materials, MaterialSortFunc)

    return materials
end

function MaterialSortFunc(a, b)
    return a.id < b.id
end


--获得 equipment_upgrade 通过id
function GetEquipUpgradeData(id)
    local upgradeData = nil

    XCLOG("GetEquipUpgradeData  id  : " .. id)

    local json = DataCenterGetUserArchiveObjectString("equipment_upgrade&&" .. id)
    if (json ~= nil) then
        upgradeData = json4lua_decode( json )
    end
    return upgradeData
end


--获取背包中指定物品的数量
function GetBagItemById(bagItemId)
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local item = nil
    if (json ~= nil) then
        item = json4lua_decode( json )
        XCLOG("GetBagItemById  json : " .. json)
    end

    local count = 0

    if (item ~= nil) then
        for key, value in pairs(item) do
            if (value.itemId == bagItemId) then
                count = count + value.count
            end
        end
    end


    if (count == 0) then
        return nil
    else
        return count
    end

end


--获取 GemData 所有宝石的数据
function InitGemData()
    XCLOG("InitGemData  1")
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    XCLOG("InitGemData  2")
    if json~=nil then
        XCLOG("InitGemData  3 json : " .. json)
		GemData = json4lua_decode( json )
	    if (GemData ~= nil) then
    		XCLOG("InitGemData 4")
	
	        GemBaseData = {}
	        local gem = nil

            for key, value in pairs(GemData) do
                local item = GetItemDataByItemId(value.itemId)
                if (item.type ~= 5) then
                    GemData[key] = nil
                end
            end
	
	        for key, value in pairs(GemData) do
    			XCLOG("InitGemData  5" .. value.itemId)
	            json = DataCenterGetUserArchiveObjectString("item_gem&&" .. value.itemId)
    			XCLOG("InitGemData  6 json : " .. json)
	            gem = json4lua_decode( json )
	            gem.archiveId = key
	            GemBaseData[tonumber(key)] = gem
	        end
            XCLOG("InitGemData  7")
	    else

	        GemData = nil
	        GemBaseData = nil
	    end
        XCLOG("InitGemData  8")
    end
end


--获取当前镶嵌的宝石的数据
function GetChangedGemContainerData()
    local arr = {}
    local obj = nil

    local tempEquipArchiveData = AllEquipArchiveData[tostring(CurEquipKey)]

    local gems = tempEquipArchiveData.gems

    for key, value in pairs(ChangeGems) do
        if (gems[tostring(key)] == nil or gems[tostring(key)] == 0) then
            obj = {}
            obj.pos = tostring(key)
            obj.itemId = tonumber(value)
            table.insert(arr, obj)
        end
    end
    return arr
end


--获取item_gem数据
function GetGemBaseData(id)
    if (GemBaseData == nil) then
        GemBaseData = {}
    end

    if (GemBaseData[tonumber(id)] == nil) then
        local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. id)
        local gem = json4lua_decode( json )
        gem.archiveId = tostring(id)
        GemBaseData[tonumber(id)] = gem

    end

    return GemBaseData[tonumber(id)]
end


--获取背包可放入物品数量
function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = nil
    if (jsonStr ~= nil) then
        bagItems = json4lua_decode( jsonStr )
    end

    if (bagItems == nil) then
        bagItems = {}
    end


    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    local bagEquipments = nil
    if (jsonStr ~= nil) then
        bagEquipments = json4lua_decode( jsonStr )
    end

    if (bagEquipments == nil) then
        bagEquipments = {}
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

    XCLOG("bagCurItemNum __" .. bagCurNum)

    for key, value in pairs (bagEquipments) do
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end


    XCLOG("bagCurTotalNum __" .. bagCurNum)
    XCLOG("bagMaxNum __" .. bagMaxNum)

    local canPushNum = bagMaxNum - bagCurNum

    return canPushNum
end

--设置目标数据
function setTargetData(json)
    XCLOG( "setTargetData json : " .. json )
    TargetData = json4lua_decode(json)
    TargetHeroId = tostring(TargetData.targetHeroId)
    FirstHeroKey = TargetHeroId
    TargetEquipPart = TargetData.targetEquipPart
    TargetTag = TargetData.targetTag
end

--长按展示武侠详情
function OnHeroItemHold(btn)
    XCLOG("ok in OnHeroItemHold")

    local tag = btn:getTag()

    CurHoldHeroId = tag
    ShowHeroDetailInfo()

end

function OnHeroItemRelease()
    StoneTimerDisableTimer(HoldButtonTimer)
end

--展示武侠详情
function ShowHeroDetailInfo()

    XCLOG(" ok in ShowHeroDetailInfo")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( CurHoldHeroId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )

    local bos3 = ByteArrayOutputStream()
    bos3:writeUTF8( "HeroFullInfoWindow" )
    bos3:writeBool( true )
    bos3:writeBool( true )
    local bis3 = OutputStreamToInputStream( bos3 )
    sendEvent( EVENT_OPEN_WINDOW, bis3, "UIMainView")

    JumpFlag = true
end


--去比武大会
function GotoPvP ( self )
    XCLOG("ok in  GotoPvp ")
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        XCLOG(" level<tmpInfo.value __ ")
        local bos = ByteArrayOutputStream()
        local contentInfo = GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, tmpInfo.value )
        bos:writeUTF8( contentInfo )
        bos:writeInt( 2 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
        --		ShowFloatMessage( HomeWindow, "arenaLevelTip", GetMultiLang( "ml_HomeWindow&&arenaLevelLockTip"), 2 )
    else
        XCLOG(" not  level<tmpInfo.value __ ")

        sendEvent( EVENT_ARENA_JUMP_INTO_EXCHANGE, nil, "Arena")

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( "Arena" )
        -- bos:writeBool(true)
        -- bos:writeBool(true)
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( "EquipmentWindow" )
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_RECORD_LAST_WINDOW, bis, "Arena")
        ShowWindowByName( "Arena" , true )
    end
end

-- 去 BattleMainWindow
function GoBattleMainWindow()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

-- 去 EliteBattleWindow
function GoEliteBattleWindow()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "EliteBattleWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end


--判断背包各宝石可否选中
function UpdataGemEnable()

    if (ChangeGems ~= nil) then
        XCLOG("ChangeGems  json : " .. json4lua_encode(ChangeGems))


        XCLOG("ChangeGems ~= nil")
        XCLOG("GemData___ " .. json4lua_encode(GemData))

        local darkGemType = {}
        local tmpGem = nil
        local len = 6
        for i=1, len do
            if (ChangeGems[i] ~= nil and i ~= CurGemContainerIndex) then

                tmpGem = GetGemBaseData(ChangeGems[i])
                table.insert(darkGemType, tmpGem.effectType)
                XCLOG("ChangeGems[i] __ " .. ChangeGems[i])
                XCLOG("tmpGem ___ " .. json4lua_encode( tmpGem) )

            end
        end

        if (AllBagGem ~= nil) then

            len = #darkGemType
            local baseview = nil
            for key, value in pairs(AllBagGem) do

                XCLOG("AllBagGem value >> " .. json4lua_encode(value))

                tmpGem = GetGemBaseData(value.data.itemId)
                value.view:enableBrightnessDecay(1)
                value.view:setEnable(true)

                for j=1, len do
                    if (tmpGem.effectType == darkGemType[j]) then

                        value.view:enableBrightnessDecay(0.4)
                        value.view:setEnable(false)
                        break
                    end
                end
            end
        end

    end


end


--刷新顶部按钮
function RefreshJumpBtn()

    local curPageID = PagesView:getCurrentPageID()
    XCLOG("curPageID : " .. tostring(curPageID))

    TopSoulBtnOn:setHide(true)
    SetTopGemBtnHide(true)
    TopStrengthenBtnOn:setHide(true)

    if (curPageID == SPageId) then
        TopStrengthenBtnOn:setHide(false)

    elseif (curPageID == GPageId) then
        SetTopGemBtnHide(false)

    else
        TopSoulBtnOn:setHide(false)
    end

end


--点击箭头上一页
function GoStrengthenPage()

    PagesView:gotoPrevPage()
end

--点击箭头 下一页
function GoGemPage()

    PagesView:gotoNextPage()
end

--同志heroFullInfoWindow 此武侠有数据变化
function CheckSendUpdateHeroFullInfo()

    XCLOG("in  CheckSendUpdateHeroFullInfo ")
    XCLOG("EquipGemFlag:  " .. tostring(EquipGemFlag))
    XCLOG("TargetHeroId:  " .. tostring(TargetHeroId))
    if (EquipGemFlag ~= true and TargetHeroId ~= nil) then

        XCLOG("HeroData.archiveId:  " .. HeroData.archiveId)
        XCLOG("TargetHeroId:  " .. TargetHeroId)
        if (HeroData.archiveId == TargetHeroId) then
            TargetChangedFlag = true
        end

    end

end


--显示升级装备 需求等级
function CheckNeedLvForUpgradeEquip()
    XCLOG(" in  CheckNeedLvForUpgradeEquip   " )

    XCLOG("CurStrengthenItem : " .. json4lua_encode(CurStrengthenItem))

    local archiveData = AllEquipArchiveData[CurStrengthenItem.archiveId]

    local upgradeData = GetEquipUpgradeData(CurStrengthenItem.id)
    XCLOG("CurStrengthenItem json : " .. json4lua_encode(CurStrengthenItem))

    if (upgradeData ~= nil and archiveData.level < upgradeData.requireLevel) then

        NeedLevelTipLable:setText(GetMultiLang2("ml_EquipmentWindow&&needStrengthenLevel2", 1, upgradeData.requireLevel))
        NeedLevelTipLable:setHide(false)
        NeedItemTitleImg:setHide(true)

        UpgradeEquipBtnB:setEnable(false)
        UpgradeEquipBtnView:enableBrightnessDecay(0.4)
    else
        NeedLevelTipLable:setHide(true)
        NeedItemTitleImg:setHide(false)

        UpgradeEquipBtnB:setEnable(true)
        UpgradeEquipBtnView:enableBrightnessDecay(1)
    end

end


--刷新附灵页面
function RefreshSoulView()

    XCLOG("IN  RefreshSoulView")

    XCLOG("CurEquipKey : " .. CurEquipKey)
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment&&" .. CurEquipKey)
    XCLOG("json1 : " .. tostring( json ))
    local equipArchiveData = json4lua_decode(json)

    local itemId = equipArchiveData.itemId
    local equipItem = GetItemDataByItemId(itemId)


    if (CurSoulData ~= nil) then
        XCLOG("CurSoulData : " .. json4lua_encode(CurSoulData))
        local soulBaseItem = GetItemDataByItemId(CurSoulData.itemId)
        local soulColor = GetFontColorByQuality(soulBaseItem.color)

        local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. CurSoulData.itemId)
        XCLOG("json2 : " .. tostring(json))
        local magicData = json4lua_decode(json)

        local equipData = AllEquipData[tonumber(CurEquipKey)]

        local curPartSoulEffect = magicData["magicEffect"..equipData.part]
        curPartSoulEffect = curPartSoulEffect[1]
        XCLOG("curPartEffect : " .. json4lua_encode(curPartEffect))


        local imageSrc = ITEM_TYPE_TO_RES_PATH[soulBaseItem.type] .. soulBaseItem.icon

        --灵符名称
        SoulViewItemName:setText(soulBaseItem.name)
        SoulViewItemName:setColor(soulColor)

        --灵符图标
        thisGroup:RetainDynamicImage(imageSrc)
        SoulItemImg:setDynamicImage(imageSrc)


        --装备名
        local soulEquipName = GetSoulEquipName(equipItem.name, CurSoulData.itemId)
        SoulViewEquipName:setText(soulEquipName)
        SoulViewEquipName:setColor(soulColor)

        --装备图标
        SoulEquipImg:setImage(ITEM_TYPE_TO_RES_PATH[equipItem.type] .. equipItem.icon)


        --附灵属性
        SoulAttribTitle:setText(AllAttribType[curPartSoulEffect[1]])

        local attribValue = "+" .. GetAttribPercentValue(curPartSoulEffect[1], curPartSoulEffect[2])
        SoulAttribValue:setText(attribValue)
        SoulAttribValue:setColor(soulColor)


        --附灵需求数量
        local needNum = "/" .. magicData.needCount
        SoulItemNeedNumLabel:setText(needNum)

        SoulitemCurNumLabel:setText(CurSoulData.count)

        local labelX = SoulItemNeedNumLabel:getX()
        --local labelW = SoulItemNeedNumLabel:getWidth()
        local textW = SoulItemNeedNumLabel:checkLabelStrWidth(needNum)

        XCLOG("labelX : " .. labelX)
        XCLOG("textW : " .. textW)

        SoulitemCurNumLabel:setX(labelX - textW)

        if (CurSoulData.count >= magicData.needCount) then
            SoulitemCurNumLabel:setColor(FONT_COLOR_WHITE)
        else
            SoulitemCurNumLabel:setColor(FONT_COLOR_RED)
        end


        --附灵花费银币
        local curSilver = GetDataCenterInfoTool("UserArchive&&player_info", "silver")
        SoulCostLable:setText(magicData.silver)
        if (curSilver < magicData.silver) then
            SoulCostLable:setColor(FONT_COLOR_RED)
        else
            SoulCostLable:setColor(FONT_COLOR_WHITE)
        end


        --灵符详细信息
        SoulInfoListView:deleteAllSubView()
        SoulInfoListView:setSize(325, 235)
        SoulInfoListView:scrollToTop()
        AddSoulItemDetailInfo(soulBaseItem, magicData)
        if (CurEquipSoulData ~= nil) then
            local equipMagicData = CurEquipSoulData
            AddSoulItemDetailInfo(GetItemDataByItemId(CurEquipSoulData.id), equipMagicData, true, true)
        end
        XCLOG("OK SHOW IN >>>>>>>>>>>>>  " ..soulBaseItem.color)
        Addeffect(SoulEffectView, EFFECT_TYPE_MAGICS[soulBaseItem.color], -1, "effect", "", nil, 0, 0, 0.55)


        SoulAttribTitle:setHide(false)
        SoulAttribValue:setHide(false)
        SoulItemImg:setHide(false)
        SoulItemBg:setHide(false)
        SoulViewItemName:setHide(false)
        SoulitemCurNumLabel:setHide(false)
        SoulItemNeedNumLabel:setHide(false)
        SoulCostLable:setHide(false)
        SoulInfoListView:setHide(false)

        SoulDefaultAttribLable:setHide(true)
        SoulInfoDefaultView:setHide(true)
        SoulCostBg0:setHide(true)
        SoulDarkRightArrow:setHide(true)

    elseif (CurEquipSoulData ~= nil) then

        XCLOG("CurEquipSoulData ~= nil")

        local soulBaseItem = GetItemDataByItemId(CurEquipSoulData.id)
        local soulColor = GetFontColorByQuality(soulBaseItem.color)
        local magicData = CurEquipSoulData

        local equipData = AllEquipData[tonumber(CurEquipKey)]

        local curPartSoulEffect = magicData["magicEffect"..equipData.part]
        curPartSoulEffect = curPartSoulEffect[1]
        XCLOG("curPartEffect : " .. json4lua_encode(curPartEffect))

        --装备名
        local soulEquipName = GetSoulEquipName(equipItem.name, CurEquipSoulData.id)
        SoulViewEquipName:setText(soulEquipName)
        SoulViewEquipName:setColor(soulColor)

        --装备图标
        SoulEquipImg:setImage(ITEM_TYPE_TO_RES_PATH[equipItem.type] .. equipItem.icon)


        --附灵属性
        SoulAttribTitle:setText(AllAttribType[curPartSoulEffect[1]])

        local attribValue = "+" .. GetAttribPercentValue(curPartSoulEffect[1], curPartSoulEffect[2])
        SoulAttribValue:setText(attribValue)
        SoulAttribValue:setColor(soulColor)

        --灵符详细信息
        SoulInfoListView:deleteAllSubView()
        SoulInfoListView:setSize(325, 235)
        SoulInfoListView:scrollToTop()
        AddSoulItemDetailInfo(soulBaseItem, magicData, false, true)


        Addeffect(SoulEffectView, EFFECT_TYPE_MAGICS[soulBaseItem.color], -1, "effect", "", nil, 0, 0, 0.55)



        SoulAttribTitle:setHide(false)
        SoulAttribValue:setHide(false)

        SoulInfoListView:setHide(false)
        SoulCostBg0:setHide(false)
        SoulDarkRightArrow:setHide(false)

        SoulDefaultAttribLable:setHide(true)
        SoulInfoDefaultView:setHide(true)
        SoulItemImg:setHide(true)
        SoulItemBg:setHide(true)
        SoulViewItemName:setHide(true)
        SoulitemCurNumLabel:setHide(true)
        SoulItemNeedNumLabel:setHide(true)
        SoulCostLable:setHide(true)

    else

        --装备名
        SoulViewEquipName:setText(equipItem.name)
        SoulViewEquipName:setColor(FONT_COLOR_WHITE)

        --装备图标
        SoulEquipImg:setImage(ITEM_TYPE_TO_RES_PATH[equipItem.type] .. equipItem.icon)


        SoulEffectView:deleteAllSubView()

        SoulDefaultAttribLable:setHide(false)
        SoulInfoDefaultView:setHide(false)
        SoulCostBg0:setHide(false)
        SoulDarkRightArrow:setHide(false)

        SoulAttribTitle:setHide(true)
        SoulAttribValue:setHide(true)
        SoulItemImg:setHide(true)
        SoulItemBg:setHide(true)
        SoulViewItemName:setHide(true)
        SoulitemCurNumLabel:setHide(true)
        SoulItemNeedNumLabel:setHide(true)
        SoulCostLable:setHide(true)
        SoulInfoListView:setHide(true)
    end

end

LastSoulTextHeight = 0
--刷新附灵详情信息
function AddSoulItemDetailInfo(itemData, magicData, twiceFlag, curEquipFlag)

    local textHeight = 0

    local baseview = SoulInfoListView
    local soulColor = GetFontColorByQuality(itemData.color)
    local soulEqNum = GetCurSoulEqNum(magicData.id)


    if (twiceFlag == true) then
        textHeight = LastSoulTextHeight
        AddLabelView(baseview, "line", 15, textHeight - 15, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, "-------------------------------------")

    end


    if (curEquipFlag == true) then

        local tmpMagicInfo1=CombinationStrByBracket( magicData.magicName )
        local tmpMagicInfo2=tostring(soulEqNum) .. "/5"
        AddLabelView(baseview, "soulInfo3", 15, textHeight + 7, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_EquipmentWindow&&magicInfo1", 2, tmpMagicInfo1, tmpMagicInfo2))


        textHeight = textHeight + 45
    else

        AddLabelView(baseview, "soulInfo1", 15, textHeight + 7, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_EndBattleWindow&&magicOpen"))

        local channelId = getChannel()
        local posX = 51
        --channelId = CHANNEL_ANDROID_USA
        if channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_ANDROID_EN_KH or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS then
            posX = 136
        end
        AddLabelView(baseview, "soulInfo2", posX, textHeight + 7, 270, 36, AlignLeft, FONT_TYPE, 20, soulColor, false, CombinationStrByBracket( itemData.name ))

        local tmpMagicInfo1=CombinationStrByBracket( magicData.magicName )
        local tmpMagicInfo2=tostring(soulEqNum) .. "/5"
        AddLabelView(baseview, "soulInfo3", 15, textHeight + 37, 270, 36, AlignLeft, FONT_TYPE, 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_EquipmentWindow&&magicInfo2", 2, tmpMagicInfo1, tmpMagicInfo2))
        if (soulEqNum == 0) then
            -- tmpLable:setColor(FONT_COLOR_WHITE)
        end

        textHeight = textHeight + 75
    end




    for i=2, 5 do

        if (magicData["addition" .. i][1] ~= nil) then

            -- 添加套装属性
            local attribArr = magicData["addition" .. i]
            local len = #attribArr
            local str = ""
            XCLOG("attribArr : " .. json4lua_encode(attribArr))
            XCLOG("attribArr[1] : " .. json4lua_encode(attribArr[1]))

            for j=1, len do
                str = str .. GetAttribAllInfo(attribArr[j][1], attribArr[j][2])
                if (j ~= len) then
                    str = str .. " , "
                end
            end

            local fontColor = FONT_COLOR_WHITE
            if (soulEqNum >= i) then
                fontColor = soulColor
            end
            AddLabelView(baseview, "des", 18, textHeight-6, 270, 36, AlignLeft, FONT_TYPE, 20, fontColor, false, tostring(i) .. GetMultiLang("ml_MagicTipWindow&&jian"))

            local tmpRt = AddRichTextView( baseview, "des", 83, textHeight, 249, 0, true,"Default-20", 20, "ffffffff", false, str )
            tmpRt:rtClear()
            local tmpH = tmpRt:rtAppendText(str, "Default-20", 20, fontColor)
            tmpRt:setSize(270, tmpH)
            textHeight = textHeight + tmpH + 5

        end

    end

    LastSoulTextHeight = textHeight

end

--获取当前指定相同的附灵装备数量
function GetCurSoulEqNum(magicId)


    local archiveData = ArchiveHeroData[HeroData.archiveId]
    local heroEquip = archiveData.equipment

    local eqNum = 0
    for key, value in pairs(heroEquip) do

        if (AllEquipArchiveData[tostring(value)].magic == magicId) then
            eqNum = eqNum + 1
        end
    end

    return eqNum
end



--点击选择附灵按钮
function OnSelectSoulClicked()
    XCLOG(" in OnSelectSoulClicked ")

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local userItem = nil
    if (json ~= nil ) then
        userItem = json4lua_decode(json)
        XCLOG("userItem json : " .. json)
    end
    if (userItem == nil) then
        userItem = {}
    end

    local magicData = {}
    local type = nil
    for key, value in pairs(userItem) do
        type = GetItemDataByItemId(value.itemId).type
        if (type == kItemTypeMagic) then
            magicData[key] = value
        end
    end

    local listArr = ChangeArr(magicData)


    local data = {}
    data.name = GetMultiLang("ml_EquipmentWindow&&magicItem")
    data.listData = listArr
    data.windowName = "EquipmentWindow"
    data.getWay = GetMultiLang("ml_EquipmentWindow&&openBox")
    data.bottomInfo = GetMultiLang("ml_EquipmentWindow&&magicTip3")
    
    XCLOG("listArr :  " .. json4lua_encode(listArr))
    XCLOG("magicData :  " .. json4lua_encode(magicData))


    if (LevelGuideData ~= nil and LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == 2) then
        InLevelGuideMode()
    end

    ShowSmallBagView(data)
end

--选择好灵符好的回调
function SmallBagCallBack(archiveId)
    XCLOG(" in SmallBagCallBack ")
    XCLOG("SmallBagCallBack  id : " .. archiveId)

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. archiveId)
    CurSoulData = json4lua_decode( jsonStr )

    local tempItemBaseData = GetItemDataByItemId(CurSoulData.itemId)

    RefreshSoulView()


end


--点击附灵按钮
function OnAttachSoulClicked()

    XCLOG(" in OnAttachSoulClicked ")

    if (CurSoulData == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&selectMagic"), nil, nil, nil, nil, false)
        return
    end
    local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. CurSoulData.itemId)
    XCLOG("json, : " .. tostring(json))
    local magicData = json4lua_decode(json)
    if (CurSoulData.count < magicData.needCount) then
        ShowMessage(MainWindow, "tip", ACTIVITYS_ROB_MAGIC, GetMultiLang("ml_EquipmentWindow&&magicNotEnough"), GetMultiLang("ml_EquipmentWindow&&getMagic"), nil, ToActivityWindow, nil)
        return
    end

    if (PlayerInfoData.silver < magicData.silver) then
        ShowMessage(MainWindow, "tip", ACTIVITYS_EXCHANGE, GetMultiLang("ml_EquipmentWindow&&silverNotEnoughTip"), GetMultiLang("ml_EquipmentWindow&&toExchange"), nil, ToActivityWindow, nil)
        return
    end


    if (AllEquipArchiveData[ tostring(CurEquipKey) ].magic ~= nil and AllEquipArchiveData[ tostring(CurEquipKey) ].magic ~= 0) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&addMagicTip"), GetMultiLang("ml_EquipmentWindow&&magic"), nil, AttachSoulStart, nil)
    else
        AttachSoulStart()
    end
end



--调用附灵接口
function AttachSoulStart()

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.AttachMagic"
    DataTable[2] = {CurEquipKey, CurSoulData.itemId}

    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnAttachSoulClickEnd", 1)

end


--附灵接口 回调
function OnAttachSoulClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( " OnAttachSoulClickEnd  str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str).equipment

        local writeJson = json4lua_encode( tmpTable )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. CurEquipKey, writeJson)

        CurSoulData = nil

        InitEquipData()
        InitPlayerData()

        local equip = AllEquipArchiveData[ tostring(CurEquipKey) ]
        if (equip.magic ~= nil and equip.magic ~= 0) then
            local jsonStr = DataCenterGetUserArchiveObjectString("item_magic&&" .. equip.magic)
            if (jsonStr ~= nil) then
                CurEquipSoulData = json4lua_decode( jsonStr )
            else
                CurEquipSoulData = nil
            end

        else
            CurEquipSoulData = nil
        end

        RefreshSoulView()

        AddEquip(AllEquipData[CurEquipKey])

        local magicData = GetItemDataByItemId(equip.magic)
        XCLOG("magicData : " .. tostring(magicData))
        XCLOG("magicData : " .. json4lua_encode(magicData))

        Addeffect(BigEffectView, EFFECT_TYPE_ADD_MAGIC, 1, "effect", "AddSoulEffectEnd", nil, 0, 0, 1)
        RefreshBottomPanel(AllEquipData[CurEquipKey], true, true)


        if (HeroData.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end

        InitGemContainer()
        CheckSendUpdateHeroFullInfo()

        UnlockIconPlay()
        sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")

    else

        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end

end


--“已解锁 飘字”
function UnlockIconPlay()
    if (GetGemChannels() == true) then
        return
    end

    UnloclIcon:setHide(false)

    UnloclIcon:setPositionTrans(UnloclIconOldX, UnloclIconOldY, UnloclIconOldX, UnloclIconOldY-50, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.8, 1.7, "", "", "UnlockIconPlayEnd", 0)

end

function UnlockIconPlayEnd()

    UnloclIcon:setHide(true)
    UnloclIcon:setY(UnloclIconOldY)

end


function AddSoulEffectEnd()

    MainWindow:setEnable(true)
end


--点击附灵按钮
function OnTopSoulBtnClick()
    BottomBlackMask:setHide(true)
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessage(GetMultiLang2("ml_BagWindow&&magicLimitTip", 1, tmpInfo.value), 1 )
        return
    end


    XCLOG("OnTopSoulBtnClick")
    PagesView:setCurrentPage(MPageId)
    RefreshJumpBtn()
end


--点击宝石按钮
function OnTopGemBtnClick()
    BottomBlackMask:setHide(true)
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessage(GetMultiLang2("ml_BagWindow&&inlayGemLimitTip", 1, tmpInfo.value), 1 )
        return
    end
    InitGems()
    XCLOG("OnTopGemBtnClick")
    PagesView:setCurrentPage(GPageId)
    RefreshJumpBtn()
end


--点击强化按钮
function OnTopStrengthenBtnClick()
    XCLOG("OnTopStrengthenBtnClick")
    BottomBlackMask:setHide(true)
    PagesView:setCurrentPage(SPageId)
    RefreshJumpBtn()
end


HeroEmptyEquipData = {}
--刷新装备红点
function RefreshEquipNewPoint()

    HeroEmptyEquipData = {}

    XCLOG("in  RefreshEquipNewPoint  ")
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId + 1]
    XCLOG("curTeam : " .. tostring(json4lua_encode(curTeam)))

    local hasEmptyEquipFlag = false
    local len = 0
    local tmpEmptyData = nil
    local tmpEquip = nil
    local tmpPart = nil
    local itemId = nil
    local heroEquipment = nil
    for i=1, 5 do
        if (curTeam[i] ~= 0) then

            heroEquipment = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&equipment")
            if (heroEquipment == nil) then
                heroEquipment = {}
            end

            XCLOG("heroEquipment : " .. tostring(json4lua_encode(heroEquipment)))

            tmpEmptyData = {}
            tmpEmptyData["1"] = 0
            tmpEmptyData["2"] = 0
            tmpEmptyData["3"] = 0
            tmpEmptyData["4"] = 0
            tmpEmptyData["5"] = 0

            len = #heroEquipment
            for j=1, len do
                itemId = GetDataCenterInfoTool("UserArchive&&user_equipment", heroEquipment[j] .. "&&itemId")
                tmpPart = GetDataCenterInfoTool("item_equipment", itemId .. "&&part")
                XCLOG("tmpPart : " .. tostring(tmpPart))
                if (tmpEmptyData[tostring(tmpPart)] ~= nil) then
                    tmpEmptyData[tostring(tmpPart)] = nil
                end
            end

            if (len ~= 5) then
                hasEmptyEquipFlag = true
            end

            HeroEmptyEquipData[tostring(curTeam[i])] = tmpEmptyData

        end
    end

    XCLOG("HeroEmptyEquipData : " .. tostring(json4lua_encode(HeroEmptyEquipData)))

    XCLOG("hasEmptyEquipFlag : " .. tostring(hasEmptyEquipFlag))
    if (hasEmptyEquipFlag == true) then
        FillEmptyEquip()
    else
        EquipRedPoint = 0
        SendEquipPoint()
    end

end


FilledEquipData = nil
EquipRedPoint = 0
--填充空装备
function FillEmptyEquip()

    FilledEquipData = {}


    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment")
    local userEquipmentKey = nil
    if (json ~= nil) then
        userEquipmentKey = json4lua_decode(json)
    end

    if (userEquipmentKey == nil) then
        userEquipmentKey = {}
    end

    EquipRedPoint = 0
    local tmpPart = nil
    local tmpEquipmentData = nil
    local len = #userEquipmentKey
    local ownerId = nil
    local itemId = nil
    for i=1, len do

        tmpEquipmentData = GetDataCenterInfoTool("UserArchive&&user_equipment", userEquipmentKey[i])
        if (tmpEquipmentData ~= nil) then

            XCLOG("tmpEquipmentData : ____ " .. tostring(json4lua_encode(tmpEquipmentData)))

            --  **************************************************************************************************************
             -- ownerId = SelfTeamPositionToHeroID(tmpEquipmentData.ownerId)
            --  **************************************************************************************************************

            ownerId = tmpEquipmentData.ownerId

            XCLOG("ownerId : " .. tostring(ownerId))
            if (ownerId == 0 and FilledEquipData[tostring(userEquipmentKey[i])] == nil) then

                itemId = tmpEquipmentData.itemId
                XCLOG("itemId : " .. tostring(itemId))
                tmpPart = GetDataCenterInfoTool("item_equipment", itemId .. "&&part")
                XCLOG("tmpPart : " .. tostring(tmpPart))

                for key2, value2 in pairs(HeroEmptyEquipData) do
                    XCLOG("value2 : " .. json4lua_encode(value2))

                    if (value2[tostring(tmpPart)] == 0) then
                        value2[tostring(tmpPart)] = tostring(userEquipmentKey[i])
                        FilledEquipData[tostring(userEquipmentKey[i])] = key2
                        EquipRedPoint = EquipRedPoint + 1
                        break
                    end
                end

            end

        end

    end

    XCLOG(" SendEquipPoint ... EquipRedPoint :  " .. tostring(EquipRedPoint))
    SendEquipPoint()
end

--发送装备红点
function SendEquipPoint()


    local level = GetDataCenterInfoTool("UserArchive&&player_info&&level")
    if (level < 3) then
        EquipRedPoint = 0
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(HOME_BUTTON_EQUIPMENT)
    bos:writeInt( EquipRedPoint )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )

end


CanAddEquipHero = nil
CheckCanAddEquipTimes = 0
--填充一个装备
function FillOneEmptyEquip(keyArr)

    if (FilledEquipData == nil) then
        FilledEquipData = {}
    end

    local sendFlag = false
    local tmpEquipmentData = nil
    local len = #keyArr
    for i=1, len do

        if (FilledEquipData[keyArr[i]] ~= nil) then
            return
        end

        tmpEquipmentData = GetDataCenterInfoTool("UserArchive&&user_equipment", keyArr[i])
        if (tmpEquipmentData ~= nil) then

            local itemId = tmpEquipmentData.itemId
            if (itemId ~= nil) then

                local tmpPart = GetDataCenterInfoTool("item_equipment", itemId .. "&&part")

                for key2, value2 in pairs(HeroEmptyEquipData) do
                    XCLOG("value2 : " .. json4lua_encode(value2))
                    XCLOG("tmpPart:  " .. tmpPart)

                    if (value2[tostring(tmpPart)] == 0) then
                        XCLOG("value2[tostring(tmpPart)] == 0")
                        value2[tostring(tmpPart)] = tostring(keyArr[i])
                        FilledEquipData[tostring(keyArr[i])] = key2
                        EquipRedPoint = EquipRedPoint + 1
                        sendFlag = true
                        break
                    end
                end
            end

        end
    end

    if (sendFlag == true) then
        XCLOG("sendFlag == true")

        local level = GetDataCenterInfoTool("UserArchive&&player_info&&level")
        if (level < 3) then
            EquipRedPoint = 0
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8(HOME_BUTTON_EQUIPMENT)
        bos:writeInt( EquipRedPoint )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )
    end

    if (EquipRedPoint > 1) then
        XCLOG( "CheckCanAddEquipTimes : " .. CheckCanAddEquipTimes)
        -- if (CheckCanAddEquipTimes == -1) then
        --     CheckCanAddEquipTimes = 0
        --     CheckShowImproveFightView(IMPROVE_FIGHT_TIP_ADD_EQUIPMENT)

        -- else

            CheckCanAddEquipTimes = CheckCanAddEquipTimes + 1

            if (CheckCanAddEquipTimes >= 3) then
                XCLOG( "CheckCanAddEquipTimes :: " .. CheckCanAddEquipTimes)
                CheckCanAddEquipTimes = 0
                CheckShowImproveFightView(IMPROVE_FIGHT_TIP_ADD_EQUIPMENT)
            end

        -- end

    end


end

NeedMaterialData = nil
LastMaterialData = {}
CanUpgradeEquipHero = nil
CanUpgradeEquipPart = nil
--检测红点
function CheckShowUpEquipTip(tmpTable)

    local tmpNewData = {}

    if (NeedMaterialData == nil) then
        NeedMaterialData, tmpNewData = GetNeedMaterialData()

    else


        local len = #tmpTable
        local itemId = nil
        local itemCount = 0
        local archiveId = nil
        local archiveData = nil

        for i=1, len do

            archiveId = tmpTable[i]
            archiveData = GetDataCenterInfoTool("UserArchive&&user_item", archiveId)

            if (archiveData ~= nil) then
                itemId = tostring(archiveData.itemId)
                itemCount = archiveData.count

                if (tmpNewData[itemId] == nil) then
                    tmpNewData[itemId] = 0
                end

                tmpNewData[itemId] = tmpNewData[itemId] + itemCount

            end

        end
    end


    local tmpCount = 0
    local tmpNewData2 = {}
    local refreshLastMaterialFlag = false
    local tmpUserItems = {}
    for key, value in pairs(tmpNewData) do


        if (LastMaterialData[key] ~= nil) then
            tmpCount = tmpNewData[key] - LastMaterialData[key]
            if (tmpCount < 0) then
                refreshLastMaterialFlag = true
            end

            tmpNewData2[key] = tmpCount
        else
            tmpNewData2[key] = value
        end

    end

    XCLOG("LastMaterialData : " .. tostring(json4lua_encode(LastMaterialData)))
    XCLOG("tmpNewData : " .. tostring(json4lua_encode(tmpNewData)))
    XCLOG("tmpNewData2 : " .. tostring(json4lua_encode(tmpNewData2)))

    local tmpUserItems = {}
    local len = #NeedMaterialData
    local tmpNeedData = nil
    local compFlag = true
    local tmpHeroId = nil
    local tmpHeroEquip = nil
    local sendTipFlag = false
    for i=1, len do

        compFlag = true

        tmpHeroId = NeedMaterialData[i].heroId
        tmpHeroEquipId = NeedMaterialData[i].equipId
        tmpNeedData = NeedMaterialData[i].data
        XCLOG("tmpNeedData : " .. tostring(json4lua_encode(tmpNeedData)))

        for key, value in pairs(tmpNeedData) do


            if (tmpNewData2[key] == nil) then
                if (tmpUserItems[key] == nil) then
                    tmpUserItems[key] = GetUserItemByItemId(key)
                end

                tmpNewData[key] = tmpUserItems[key]

                local tmpCount = tmpNewData[key]
                if (LastMaterialData[key] ~= nil) then
                    tmpCount = tmpCount - LastMaterialData[key]
                    if (tmpCount < 0) then
                        refreshLastMaterialFlag = true
                    end
                end
                tmpNewData2[key] = tmpCount
            end


            XCLOG("tmpNewData2[key] : " .. tostring(tmpNewData2[key]))
            XCLOG("value : " .. value)

             if (tmpNewData2[key] ~= nil) then
                if (tonumber(tmpNewData2[key]) <  tonumber(value)) then
                    XCLOG("key : " .. tostring(key))
                    compFlag = false
                    break
                end
            end
        end

        if (compFlag == true) then
            CanUpgradeEquipHero = tmpHeroId
            CanUpgradeEquipPart = GetDataCenterInfoTool("item_equipment", tmpHeroEquipId .. "&&part")
            sendTipFlag = true
            break
        end
    end


    if (sendTipFlag == true) then
        for key, value in pairs(tmpNewData) do
            LastMaterialData[key] = value
        end

        CheckShowImproveFightView(IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT)

    end

    if (refreshLastMaterialFlag == true) then
        for key, value in pairs(tmpNewData) do
            LastMaterialData[key] = value
        end
    end


end

--获取user_item
function GetUserItemByItemId(itemId)

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_item")
    if (json == nil) then
        return 0
    end

    local userItemKeys = json4lua_decode(json)
    if (userItemKeys == nil) then
        return 0
    end

    XCLOG("userItemKeys : " .. tostring(json4lua_encode(userItemKeys)))
    local tmpItemId = nil
    local tmpItemCount = 0
    local tmpItemData = nil
    local len = #userItemKeys
    local count = 0
    for i=1, len do

        tmpItemData = GetDataCenterInfoTool("UserArchive&&user_item", userItemKeys[i])
        if (tmpItemData ~= nil) then

            tmpItemId =  tmpItemData.itemId
            tmpItemCount = tmpItemData.count

            if (itemId == tostring(tmpItemId) and tmpItemCount ~= nil) then
                count = count + tmpItemCount
            end

        end
    end

    return count

end


--获取需求的材料
function GetNeedMaterialData()
    local needData = {}
    local tmpNewData = {}

    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]

    local tmpEquipment = nil
    local equipItemId = nil
    local tmpTable = nil
    local len2 = 0
    local equipLevel = 0
    local upgradeData = nil
    local materialsData = nil

    local len = #curTeam
    local tmpArr = {}
    local tmpData = nil
    local cardId = nil
    for i=1, len do
        if (curTeam[i] ~= 0) then
            cardId = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&cardId")
            XCLOG("cardId :  " .. tostring(cardId))
            tmpData = GetDataCenterInfoTool("card_base", cardId)
            tmpData.archiveId = curTeam[i]
            XCLOG("---tmpData : " .. tostring(json4lua_encode(tmpData)))
            table.insert(tmpArr, tmpData)
        end
    end
    table.sort(tmpArr, SortBySortId)

    len = #tmpArr

    for i=1, len do

        if (tmpArr[i] ~= nil) then

            tmpEquipment = GetDataCenterInfoTool("UserArchive&&user_card", tmpArr[i].archiveId .. "&&equipment")
            if (tmpEquipment ~= nil) then

                len2 = #tmpEquipment
                for j=1, len2 do

                    equipLevel = GetDataCenterInfoTool("UserArchive&&user_equipment", tmpEquipment[j] .. "&&level")
                    if (equipLevel == nil) then
                        equipLevel = 0
                    end

                    equipItemId = GetDataCenterInfoTool("UserArchive&&user_equipment", tmpEquipment[j] .. "&&itemId")
                    upgradeData = GetEquipUpgradeData(equipItemId)
                    --强化等级达到可升阶等级
                    if (upgradeData ~= nil and upgradeData.requireLevel <= equipLevel) then

                        --材料放到需求数组中
                        materialsData = GetDataCenterInfoTool("equipment_upgrade", equipItemId .. "&&materials")

                        tmpTable = {}
                        for key, value in pairs(materialsData) do
                            tmpTable[key] = value.value
                            tmpNewData[key] = GetUserItemByItemId(key)
                        end

                        local tmpTable2 = {}
                        tmpTable2.data = tmpTable
                        tmpTable2.heroId = tostring(tmpArr[i].archiveId)
                        tmpTable2.equipId = equipItemId

                        table.insert(needData, tmpTable2)

                    end
                end
            end

        end

    end


    return needData, tmpNewData

end

function SortBySortId(a, b)

    return a.sortId < b.sortId

end



LastMagicData = nil
--检测可以展示的灵符
function CheckShowCanAddMagicTip(tmpTable)

    local tmpNewData = {}
    if (LastMagicData == nil) then
        LastMagicData = {}
        tmpNewData = GetCanAddMagicData()

    else

        local len = #tmpTable
        local itemId = nil
        local itemCount = 0
        local archiveId = nil
        local archiveData = nil

        for i=1, len do

            archiveId = tmpTable[i]
            archiveData = GetDataCenterInfoTool("UserArchive&&user_item", archiveId)

            if (archiveData ~= nil) then
                itemId = tostring(archiveData.itemId)
                itemCount = archiveData.count

                if (tmpNewData[itemId] == nil) then
                    tmpNewData[itemId] = 0
                end

                tmpNewData[itemId] = tmpNewData[itemId] + itemCount

            end

        end

    end


    XCLOG(" tmpNewData : " .. tostring(json4lua_encode(tmpNewData)))
    XCLOG(" tmpNewData2 : " .. tostring(json4lua_encode(tmpNewData2)))
    XCLOG(" LastMagicData : " .. tostring(json4lua_encode(LastMagicData)))

    local tmpCount = 0
    local tmpNewData2 = {}
    local refreshLastMagicFlag = false
    local tmpUserItems = {}
    for key, value in pairs(tmpNewData) do

        if (LastMagicData[key] ~= nil) then
            tmpCount = tmpNewData[key] - LastMagicData[key]
            if (tmpCount < 0) then
                refreshLastMagicFlag = true
            end

            tmpNewData2[key] = tmpCount
        else
            tmpNewData2[key] = value
        end

    end


    local needCount = 0
    local sendTipFlag = false
    for key, value in pairs(tmpNewData2) do

        needCount = GetDataCenterInfoTool("item_magic", key .. "&&needCount")
        if (needCount <= value) then

            sendTipFlag = true
            break
        end
    end


    if (sendTipFlag == true) then
        for key, value in pairs(tmpNewData) do
            LastMagicData[key] = value
        end
        CheckShowImproveFightView(IMPROVE_FIGHT_TIP_ADD_MAGIC)
    end

    if (refreshLastMagicFlag == true) then
        for key, value in pairs(tmpNewData) do
            LastMagicData[key] = value
        end
    end


end

--获取可以添加副灵符数
function GetCanAddMagicData()
    XCLOG( "Enter GetCanAddMagicData")
    local tmpTable = {}

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_item")
    if json~=nil then
        XCLOG( "UserArchive&&user_item : " .. json )
        local userItem = json4lua_decode(json)

        local itemId = nil
        local itemCount = nil
        local itemData = nil
        local itemType = nil
        local len = #userItem
        for i=1, len do

            itemData = GetDataCenterInfoTool("UserArchive&&user_item", userItem[i])
            if (itemData ~= nil) then
                itemType = GetDataCenterInfoTool("item_base", itemData.itemId .. "&&type")

                if (itemType == kItemTypeMagic) then
                    tmpTable[tostring(itemData.itemId)] = itemData.count
                end
            end
        end
    end

    return tmpTable

end



NeedGemsCount = -1
LastGemData = {}
--检测是否有可以添加的宝石
function CheckShowCanAddGemTip(tmpTable)


    if (NeedGemsCount == -1) then
        NeedGemsCount = GetNeedGemsCount()
    end



    local len = #tmpTable
    local itemId = nil
    local itemCount = 0
    local archiveId = nil
    local archiveData = nil
    local tmpNewData = {}
    for i=1, len do

        archiveId = tmpTable[i]
        archiveData = GetDataCenterInfoTool("UserArchive&&user_gem", archiveId)

        if (archiveData ~= nil) then
            itemId = tostring(archiveData.itemId)
            itemCount = archiveData.count

            if (tmpNewData[itemId] == nil) then
                tmpNewData[itemId] = 0
            end

            tmpNewData[itemId] = tmpNewData[itemId] + itemCount

        end

    end


    local tmpCount = 0
    local tmpNewData2 = {}
    local refreshLastGemFlag = false
    local tmpUserItems = {}
    for key, value in pairs(tmpNewData) do

        if (LastGemData[key] ~= nil) then
            tmpCount = tmpNewData[key] - LastGemData[key]
            if (tmpCount < 0) then
                refreshLastGemFlag = true
            end

            tmpNewData2[key] = tmpCount
        else
            tmpNewData2[key] = value
        end

    end


    if (refreshLastGemFlag == true) then
        LastGemData = tmpNewData

    elseif (NeedGemsCount > 0) then

        LastGemData = tmpNewData
        CheckShowImproveFightView(IMPROVE_FIGHT_TIP_ADD_GEM)

    end


end

--获取可镶嵌的宝石的数量
function GetNeedGemsCount()


    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]


    local tmpEquipment = nil
    local equipItemId = nil
    local len2 = 0
    local equipGems = nil

    local needCount = 0
    local len = #curTeam
    for i=1, len do

        if (curTeam[i] ~= 0) then

            tmpEquipment = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&equipment")
            if (tmpEquipment ~= nil) then

                len2 = #tmpEquipment
                for j=1, len2 do
                   
                    equipGems = GetDataCenterInfoTool("UserArchive&&user_equipment", tmpEquipment[j] .. "&&gems")
                   

                    if (equipGems == nil) then
                        equipGems = {}
                    end

                    for key, value in pairs(equipGems) do
                        if (value == 0) then
                            needCount = needCount + 1
                        end
                    end

                end

            end

        end

    end

    return needCount

end


--刷新红点
function RefreshPoint()

    RefreshCanAddEquipPoint()
    --RefreshCanAddMagicPoint()
    --RefreshCanAddGemPoint()
    --RefreshCanUpEquipPoint()

end


CanAddEquipData = {}
--刷新可以添加装备的红点
function RefreshCanAddEquipPoint()

    CanAddEquipData = {}
    local canAddEquipTypes = GetCanAddEquipTypes()

    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]

    local curHeroEquips = nil
    local tmpCardId = nil
    local curEquipParts = nil
    local len = #curTeam
    for i=1, len do

        if (curTeam[i] ~= 0) then

            curHeroEquips = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&equipment")
            if (curHeroEquips == nil) then
                curHeroEquips = {}
            end

            curEquipParts = {}
            local tmpPart = nil
            local tmpItemId = nil
            for key, value in pairs(curHeroEquips) do

                tmpItemId = GetDataCenterInfoTool("UserArchive&&user_equipment", value .. "&&itemId")
                tmpPart = GetDataCenterInfoTool("item_equipment", tmpItemId .. "&&part")
                curEquipParts[tostring(tmpPart)] = true
            end


            XCLOG("curEquipParts :  " .. tostring(json4lua_encode(curEquipParts)))
            XCLOG("canAddEquipTypes :  " .. tostring(json4lua_encode(canAddEquipTypes)))

            for j=1, 5 do

                if (curEquipParts[tostring(j)] == nil) then

                    if (canAddEquipTypes[tostring(j)] ~= nil) then

                        if (CanAddEquipData[tostring(curTeam[i])] == nil) then
                            CanAddEquipData[tostring(curTeam[i])] = {}
                        end

                        CanAddEquipData[tostring(curTeam[i])][tostring(j)] = true

                    end
                end
            end


            if (CanAddEquipData[tostring(curTeam[i])] ~= nil) then
                HeroIconView[tostring(curTeam[i])].redPoint:setHide(false)
            else
                HeroIconView[tostring(curTeam[i])].redPoint:setHide(true)
            end


        end

    end

    XCLOG("CanAddEquipData :  " .. tostring(json4lua_encode(CanAddEquipData)))

end

--获得可以添加的装备部位
function GetCanAddEquipTypes()
    local canAddTypes = {}

    local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment")
    local userEquipmentKeys = nil
    if (json ~= nil) then
        userEquipmentKeys = json4lua_decode(json)
    end
    if (userEquipmentKeys == nil) then
        userEquipmentKeys = {}
    end

    local itemId = nil
    local part = nil
    local equipPart = nil
    local tmpEquipmentData = nil
    local len = #userEquipmentKeys
    for i=1, len do

        tmpEquipmentData = GetDataCenterInfoTool("UserArchive&&user_equipment", userEquipmentKeys[i])
        if (tmpEquipmentData ~= nil) then
            itemId = tmpEquipmentData.itemId
            part = GetDataCenterInfoTool("item_equipment", itemId .. "&&part")
            canAddTypes[tostring(part)] = true
        end
    end

    return canAddTypes
end

--检测装备红点
function CheckEquipRedPoint()

    HideAllEquipNewPoint()

    if (CanAddEquipData[tostring(HeroData.id)] ~= nil) then

        local data = CanAddEquipData[tostring(HeroData.id)]
        for key, value in pairs(data) do
            EquipRedPointImgs[tonumber(key)]:setHide(false)
        end
    end

end

--隐藏所有部位红点
function HideAllEquipNewPoint()

    for key, value in pairs(EquipRedPointImgs) do

        EquipRedPointImgs[key]:setHide(true)
    end
end


--检测是否可以显示 提升战力tip
function CheckShowImproveFightView(ImproveFightType, data)


    if (thisGroup:isHide()) then
        ShowImproveFightView(ImproveFightType, data)
    end

end


--根据类型 检测
function CheckUpFightOnLoseBattle(upFightType)
    XCLOG("CheckUpFightOnLoseBattle-----------1")
    if (upFightType == UP_FIGHT_ADD_EQUIP) then
        XCLOG("CheckUpFightOnLoseBattle-----------2-1")
        CheckUpFightOnAddEquip()
        XCLOG("CheckUpFightOnLoseBattle-----------2")
    elseif (upFightType == UP_FIGHT_UPGRADE_EQUIP) then
        XCLOG("CheckUpFightOnLoseBattle-----------3-1")
        CheckUpFightOnUpgradeEquip()
        XCLOG("CheckUpFightOnLoseBattle-----------3")
    elseif (upFightType == UP_FIGHT_ADD_MAGIC) then
        XCLOG("CheckUpFightOnLoseBattle-----------4-1")
        CheckUpFightOnAddMagic()
        XCLOG("CheckUpFightOnLoseBattle-----------4")
    elseif (upFightType == UP_FIGHT_ADD_GEM) then
        XCLOG("CheckUpFightOnLoseBattle-----------5-1")
        CheckUpFightOnAddGem()
        XCLOG("CheckUpFightOnLoseBattle-----------5")
    end
end

--检测是否有可穿戴装备
function CheckUpFightOnAddEquip()

    local tmpFlag = false

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )

    if level >= tmpInfo.value then
        if (EquipRedPoint ~= nil and EquipRedPoint > 0) then
            tmpFlag = true
        end
    end


    local bos = ByteArrayOutputStream()
    bos:writeBool( tmpFlag )
    bos:writeInt(UP_FIGHT_ADD_EQUIP)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)

end

--检测是否有可升级装备
function CheckUpFightOnUpgradeEquip()

    local sendFlag = false

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )

    if level >= tmpInfo.value then


        local needMaterialData, tmpNewData = GetNeedMaterialData()

        local len = #needMaterialData
        local tmpNeedData = nil
        local compFlag = true
        local tmpHeroId = nil
        local tmpHeroEquip = nil
        local sendTipFlag = false
        for i=1, len do

            compFlag = true

            tmpHeroId = needMaterialData[i].heroId
            tmpHeroEquipId = needMaterialData[i].equipId
            tmpNeedData = needMaterialData[i].data
            XCLOG("tmpNeedData : " .. tostring(json4lua_encode(tmpNeedData)))

            for key, value in pairs(tmpNeedData) do


                if (tmpNewData[key] == nil) then
                    compFlag = false
                    break
                else
                    if (tonumber(tmpNewData[key]) <  tonumber(value)) then
                        XCLOG("key : " .. tostring(key))
                        compFlag = false
                        break
                    end
                end
            end

            if (compFlag == true) then
                CanUpgradeEquipHero = tmpHeroId
                CanUpgradeEquipPart = GetDataCenterInfoTool("item_equipment", tmpHeroEquipId .. "&&part")
                sendFlag = true
                break
            end
        end

    end


    local bos = ByteArrayOutputStream()
    bos:writeBool( sendFlag )
    bos:writeInt(UP_FIGHT_UPGRADE_EQUIP)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)

end


--检测是否有可以添加附灵的装备
function CheckUpFightOnAddMagic()
    XCLOG( "Enter CheckUpFightOnAddMagic 1")
    local sendFlag = false
    XCLOG( "Enter CheckUpFightOnAddMagic 2")
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    XCLOG( "Enter CheckUpFightOnAddMagic 3")
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
    XCLOG( "Enter CheckUpFightOnAddMagic 4")
    local tmpInfo = json4lua_decode( json )
    XCLOG( "Enter CheckUpFightOnAddMagic 5")

    if level >= tmpInfo.value then

        local data = GetCanAddMagicData()
        local needCount = 0

        for key, value in pairs(data) do

            needCount = GetDataCenterInfoTool("item_magic", key .. "&&needCount")
            if (needCount <= value) then

                sendFlag = true
                break
            end
        end
    end

    local bos = ByteArrayOutputStream()
    bos:writeBool( sendFlag )
    bos:writeInt(UP_FIGHT_ADD_MAGIC)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)

end


--检测是否有可以添加宝石的tip
function CheckUpFightOnAddGem()
    XCLOG("+++1")
    local sendFlag = false

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    XCLOG("level:"..level)
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem")
    XCLOG("JSON:"..tostring(json4lua_encode(json)))
    local tmpInfo = json4lua_decode( json )
    if level >= tmpInfo.value then
        local gemCount = GetNeedGemsCount()
        if (gemCount > 0) then
            local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_gem")
            local userGem = nil
            if (json ~= nil) then
                userGem = json4lua_decode(json)
            end
            if (userGem == nil) then
                userGem = {}
            end
            for key, value in pairs(userGem) do
                sendFlag = true
                break
            end
        end
    end


    local bos = ByteArrayOutputStream()
    bos:writeBool( sendFlag )
    bos:writeInt(UP_FIGHT_ADD_GEM)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)
end


function OnGoBackButtonPressed()
   -- AnimationOnHide()
    if (LastWindowName == nil) then
        LastWindowName = "FairyLand"
    end

    OnHideTweenComplete()

    JumpFlag = false
end

-- *************************************************
-- onEvent Functions
-- *************************************************










-- *************************************************
-- 向导部分
-- *************************************************


NewGuideStep = nil

function StartNewGuideMode()

    GetNewGuideStep()
    XCLOG("NewGuideStep __ " .. NewGuideStep)
    if NewGuideStep < NEW_GUIDE_EQUIP or NewGuideStep >= NEW_GUIDE_EQUIP_FINAL then
        return
    end
    IntoNewGuideMode()
end

function GetNewGuideStep()

    NewGuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.newGuide then
        NewGuideStep = ClientEventData.newGuide
    else
        ClientEventData.newGuide = 0
    end

end

function IntoNewGuideMode()
    local guideMessage = ""

    XCLOG("NewGuideStep ____ " .. NewGuideStep)

    if (NewGuideStep == NEW_GUIDE_EQUIP) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(EquipNowBtn)
        RookieGuideRegisterGroup("EquipmentWindow")
        RookieGuideShowMaskMode4(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        guideMessage = GetMultiLang("ml_EquipmentWindow&&guideTip1")

        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()


    elseif (NewGuideStep == NEW_GUIDE_EQUIP_BUY1) then

        if (NewGuideBuy1Step == 0) then

            local tx, ty, tw, th, tcx, tcy = GetTargetPos(EquipBtns[2])
            RookieGuideRegisterGroup("EquipmentWindow")
            RookieGuideShowMaskMode4(tx, ty, tw, th, false)
            RookieGuideShowFingerTip(tcx, ty)

        elseif (NewGuideBuy1Step == 1) then

            local tx, ty, tw, th, tcx, tcy = GetTargetPos(EquipNowBtn)
            RookieGuideRegisterGroup("EquipmentWindow")
            RookieGuideShowMaskMode4(tx, ty, tw, th, false)
            RookieGuideShowFingerTip(tcx, ty)

        end



    elseif (NewGuideStep <= NEW_GUIDE_EQUIP_STRENGTHEN2) then

        if (NewGuideStrengthenStep == 0) then

            local tx, ty, tw, th, tcx, tcy = GetTargetPos(EquipBtns[1])
            RookieGuideRegisterGroup("EquipmentWindow")
            RookieGuideShowMaskMode4(tx, ty, tw, th, false)
            RookieGuideShowFingerTip(tcx, ty)
            guideMessage = GetMultiLang("ml_EquipmentWindow&&guideTip2")

            RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
            RookieGuideUpLoadTopPanelContent()

        elseif (NewGuideStrengthenStep > 0) then

            local tx, ty, tw, th, tcx, tcy = GetTargetPos(StrengthenBtn)
            RookieGuideRegisterGroup("EquipmentWindow")
            RookieGuideShowMaskMode4(tx, ty, tw, th)
            RookieGuideShowFingerTip(tcx, ty)
            guideMessage = GetMultiLang("ml_EquipmentWindow&&guideTip3")

            RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
            RookieGuideUpLoadTopPanelContent()

        end

--     elseif (NewGuideStep == NEW_GUIDE_EQUIP_FINAL) then


-- --[[

--         -- 直接可以进入技能引导
--         local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill")
--         local tmpInfo = json4lua_decode( json )
--         if (PlayerInfoData.level >= tmpInfo.value) then
--             RequestBackEndToRecordNewGuideStep2()
--         else
--             ShowVipUpFlag = true
--         end
-- ]]

--         ShowVipUpFlag = true
--         local tx, ty, tw, th, tcx, tcy = GetTargetPos(BackButton)
--         RookieGuideRegisterGroup("EquipmentWindow")
--         RookieGuideShowMaskMode4(tx, ty, tw, th, false)
--         RookieGuideShowFingerTip(tcx, ty)

    end
end




function RequestBackEndToRecordNewGuideStep(dataTable)
    if NewGuideStep >= NEW_GUIDE_EQUIP and NewGuideStep < NEW_GUIDE_EQUIP_FINAL then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        if (dataTable ~= nil) then
            dataTable[3] = {obj, NewGuideStepName[NewGuideStep]}
        else

            local guideData = {}
            guideData[1] = "User.recordClientEvent"
            guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
            guideDataJsonStr = json4lua_encode( guideData )
            XCLOG( "guideData For Send : " .. guideDataJsonStr )
            sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        end

        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end



function RequestBackEndToRecordNewGuideStep2()
    if NewGuideStep == NEW_GUIDE_EQUIP_FINAL then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)
        UpdateDateCenterForClientEvent()
    end
end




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

    if (LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_MAGIC)

        local equipKey = GetHeroEquipByType(CurEquipType)

        if (equipKey ~= nil) then
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(SelectSoulBtn)
            RookieGuideRegisterGroup("EquipmentWindow")
            RookieGuideShowMaskMode4(tx, ty, tw, th, false)
            RookieGuideShowFingerTip(tcx, ty-10)
        end

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == 2) then
        ClearRookieGuideMask()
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


function SetTopGemBtnHide( hideFlag )
    if (GetGemChannels() == true) then
        return
    end
    TopGemBtnOn:setHide(hideFlag)
end













