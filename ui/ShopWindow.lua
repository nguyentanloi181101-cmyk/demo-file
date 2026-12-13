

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
CurChannel = ""

SHOP_TAB_ITEM = 1
SHOP_TAB_GIFT = 2
SHOP_TAB_DAILY_BUY = 3
SHOP_TAB_GROUP_BUY = 4


ITEM_MARK_TYPE_TE = 1
ITEM_MARK_TYPE_XIN = 2
ITEM_MARK_TYPE_XIAN = 3

EQUIP_BASE_URL = "png/item/equip/"
GEM_BASE_URL = "png/item/gem/"
POTION_BASE_URL = "png/item/potion/"
GIFT_BASE_URL = "png/item/gift/"
MATERIAL_BASE_URL = "png/item/material/"

EFFECT_TYPE_SELECTED = "UI-XZ"

LastSelectView = nil
ItemSelectView = nil
GiftSelectView = nil
DailyBuySelectView = nil
GroupBuySelectView = nil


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
NewItemsGuanggao[2] = 4203
NewItemsGuanggao[3] = 21310

LimitLabels = {}
LimitViews = {}
GroupBuyLimitLabels = {}
GroupBuyLimitViews = {}
BottomBoxRewardsViewOldX = 0

GroupBuyFlag = false
ITEM_TYPE_GROUP_BUY = 100
GroupBuyLockView = {}
AllGroupBuyData= {}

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)


    if (NeedRefreshFlag == true) then

        --需刷新商品
        CleanWindow()
        InitShopWindow()
        NeedRefreshFlag = false

    else

        --不需刷新物品
        InitPlayerData()
        InitItemData()
        RefreshVip()
        RefreshGold()
        RefreshCurGroupBuyRoleNum()
        CheckBuyNumView:setHide(true)

    end
    CheckTargetItem()

    InitButtonTimer()
    InitBg()
end


function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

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


function onHide()
    ItemIconHide(true)

    CurItemKey = nil

    if (LastSelectView ~= nil) then
        LastSelectView:deleteSubView("clickMark")
        LastSelectView:setHide(true)
        LastSelectView = nil
    end

    HideRedPoint()

end

function CleanWindow(  )
    ItemIconHide(true)
    CurItemKey = nil

    if (LastSelectView ~= nil) then
        LastSelectView:deleteSubView("clickMark")
        LastSelectView:setHide(true)
        LastSelectView = nil
    end
end

function onLoad()
	GeneralInitialization()

end

function GeneralInitialization()
    CurChannel = getConfig("channel")
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    CheckBuyNumView = MainWindow_CheckBuyNumView

    ShopPagesView = MainWindow_CenterPart_ShopPagesView
    GoldNum = MainWindow_CenterPart_GoldNum
    VipIcon = MainWindow_CenterPart_VipIcon
    VipWordView = MainWindow_CenterPart_VipWordView
    SlideItem = MainWindow_CheckBuyNumView_SlideItem
    SlideStripC = MainWindow_CheckBuyNumView_SlideStripC
    SlideStripL = MainWindow_CheckBuyNumView_SlideStripL
    SlideBgR = MainWindow_CheckBuyNumView_SlideBgR
    BuyBtnView = MainWindow_CenterPart_BuyBtnView

    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    BuyNum = MainWindow_CheckBuyNumView_BuyNum
    CostNum = MainWindow_CheckBuyNumView_CostNum
    CostIcon = MainWindow_CheckBuyNumView_CostIcon

    OkLabel = MainWindow_CheckBuyNumView_OkLabel
    CancleLabel = MainWindow_CheckBuyNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckBuyNumView_MaxButtonLabel

    OkLabel:setEnable(false)
    CancleLabel:setEnable(false)
    MaxButtonLabel:setEnable(false)
    CostNumX = CostNum:getX()
    CheckBuyNumView:setHide(true)

    BottomItemPanel = MainWindow_BottomItemPanel
    BottomItemName = MainWindow_BottomItemPanel_ItemName
    BottomItemUsage = MainWindow_BottomItemPanel_ItemUsage
    BottomItemImg = MainWindow_BottomItemPanel_ItemImage

    BottomItemInfo = MainWindow_BottomItemPanel_ItemInfo
    BottomBoxRewardsView = MainWindow_BottomItemPanel_BoxRewardsView
    BottomBoxRewardsContainer = MainWindow_BottomItemPanel_BoxRewardsView_Container


    BottomEquipPanel = MainWindow_BottomEquipPanel
    BottomEquipName = MainWindow_BottomEquipPanel_ItemName
    BottomEquipUsage = MainWindow_BottomEquipPanel_ItemUsage
    BottomEquipImg = MainWindow_BottomEquipPanel_ItemImage

    BottomEquipInfo = MainWindow_BottomEquipPanel_ItemInfo
    QiangHuaLevel = MainWindow_BottomEquipPanel_QiangHuaLevel
    ColorArrowView = MainWindow_BottomEquipPanel_ColorArrowView


    ScrollUpButton = MainWindow_CenterPart_ScrollUpButton
    ScrollDownButton = MainWindow_CenterPart_ScrollDownButton
    ScrollUpBtnTable = {MainWindow_CenterPart_ScrollUpButton_UpButton1,MainWindow_CenterPart_ScrollUpButton_UpButton2,MainWindow_CenterPart_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {MainWindow_CenterPart_ScrollDownButton_DownButton1,MainWindow_CenterPart_ScrollDownButton_DownButton2,MainWindow_CenterPart_ScrollDownButton_DownButton3}


    thisGroup:addListener("NetWork")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_SET_SHOP_TARGET_ID, EVENT_SET_SHOP_TARGET_ID)
    thisGroup:addListenerMsgRange(EVENT_PAGE_FLIP, EVENT_PAGE_FLIP)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_INIT_SHOP_WINDOW, EVENT_INIT_SHOP_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_VIP_LEVEL_UP, EVENT_SHOW_VIP_LEVEL_UP)

    BottomBoxRewardsViewOldX = BottomBoxRewardsView:getX()

    RoundManagerTimer = thisGroup:StoneTimerRegisterCallBack("UpdateRareItemRefreshStatus", 1, false)

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_BottomItemPanel_BoxRewardsView_Info1:setText(GetMultiLang("ml_RechargeWindow&&include"))
    MainWindow_BottomItemPanel_BoxRewardsView_Info2:setText(GetMultiLang("ml_Arena&&Rewards") .. ":")
    MainWindow_CheckBuyNumView_Info1:setText(GetMultiLang("ml_ShopWindow&&checkBuyNumTip"))
    MainWindow_CheckBuyNumView_BuyNumTitle:setText(GetMultiLang("ml_ShopWindow&&buyCount"))
    MainWindow_CheckBuyNumView_CostNumTitle:setText(GetMultiLang("ml_ShopWindow&&cost"))
    MainWindow_CheckBuyNumView_OkLabel:setText(GetMultiLang("ml_BagWindow&&Ok"))
    MainWindow_CheckBuyNumView_CancleLabel:setText(GetMultiLang("ml_BagWindow&&cancle"))
    MainWindow_CheckBuyNumView_MaxButtonLabel:setText(GetMultiLang("ml_ShopWindow&&max"))
end


function CreatePagesView()
    
    ShopPagesView:deleteAllSubView()
    PagesView = AddPagesView(ShopPagesView, "pagesView", 0, 0, 640, 588, false, false, kPagesViewLayoutFlat)  --创建PagesView
    CreateAllPagesView()                                                                                      --创建3个子View
    PagesView:setPageSwipeMode(true)
    PagesView:setPageFlipEventID(EVENT_PAGE_FLIP)                                                              --滑动事件ID
    
end



RareItemRefreshTimer = nil
function RegistRareItemRefreshTimer()
    XCLOG("  in  RegistRareItemRefreshTimer")
    RareItemRefreshTimer = RegistTimerEvent( 1, UpdateRareItemRefreshStatus, nil )
end


AllNeedRefreshTime = {}
--刷新时间
function UpdateRareItemRefreshStatus()

    local curServerTime = DataCenterGetServerTime()

    if (GroupBuyData ~= nil) then
        --团购
        if (GroupBuyFlag == true) then
            --团够时间到 刷新
            if (GroupBuyData.endTime ~= nil and tonumber(GroupBuyData.endTime) <= curServerTime) then
                XCLOG("GroupBuyData.endTime ~= nil and tonumber(GroupBuyData.endTime) <= curServerTime")
                if (thisGroup:isHide() == false) then
                    ShowWait(DoRealJobInitShopWindow, MainWindow, nil, GetMultiLang("ml_ShopWindow&&refreshNow"))
                else
                    CleanWindow()
                    InitShopWindow()
                end
                NeedRefreshFlag = false
                return
            end

        else

            --判断团购时间
            if (GroupBuyData.startTime ~= nil and tonumber(GroupBuyData.startTime) <= curServerTime) then
                if (GroupBuyData.endTime ~= nil and tonumber(GroupBuyData.endTime) > curServerTime) then
                    if (thisGroup:isHide() == false) then
                        ShowWait(DoRealJobInitShopWindow, MainWindow, nil, GetMultiLang("ml_ShopWindow&&refreshNow"))
                    else
                        CleanWindow()
                        InitShopWindow()
                    end
                    NeedRefreshFlag = false
                    return
                end
            end
        end

    end

    local len = #AllNeedRefreshTime
    for i=1, len do
        if (curServerTime >= AllNeedRefreshTime[i]) then
            --右商品到了该刷新的时间  如定时上下架物品
            RefreshShop()
            break
        end
    end


    local targetTime = 0
    for key, value in pairs(RefreshTimeObj) do

        targetTime = tonumber(key)
        if (curServerTime >= targetTime) then
            InitItemShopData()
            RefreshShop()
            break
        end
    end

end


function DoRealJobInitShopWindow()
    StoneTimerDisableTimer(RoundManagerTimer)
    CleanWindow()
    InitShopWindow()
    StoneTimerEnableTimer(RoundManagerTimer)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

NeedRefreshFlag = false
function onEvent(msgid, is)

    if msgid == EVENT_RECORD_LAST_WINDOW then
        if(JumpEquipFlag == true) then
            return
        end
        LastWindowName = is:readUTF8()

    elseif msgid == EVENT_SET_SHOP_TARGET_ID then
        TargetItem = is:readUTF8()
        XCLOG("onEvent EVENT_SET_SHOP_TARGET_ID TargetItem ... " .. tostring(TargetItem))
    elseif msgid == EVENT_PAGE_FLIP then

        SendStatEvent()

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG(" ShopWindow EVENT_GAME_LOG_OUT  ")
        -- NeedRefreshFlag = true
        StoneTimerDisableTimer(RoundManagerTimer)

    elseif msgid == EVENT_INIT_SHOP_WINDOW then
        NeedRefreshFlag = true
        CheckSendGroupBuyRedPointOnInit()

        StoneTimerEnableTimer(RoundManagerTimer)

    elseif msgid == EVENT_SHOW_VIP_LEVEL_UP then
        NeedRefreshFlag = true
    end
end


function CheckTargetItem()
    if (TargetItem ~= nil)  then
        ShowFirstItem(TargetItem)
        TargetItem = nil
    end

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

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "HeroManagerWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


--清空所有页
function CreateAllPagesView()
    GroupBuyFlag = GetCanGroupBuy()
    SelectNormalFlag = true

    if (GroupBuyFlag == true) then
        CreateGroupBuyView()
        CheckSendGroupBuyRedPoint()
        SelectNormalFlag = false
    end
    CreateDailyBuyView()    --每日限购
    CreateItemView()        --道具
    CreateGiftView()        --礼包
end

--判断是否可以团购
function GetCanGroupBuy()
    local tmpFlag = false
    local curServerTime = DataCenterGetServerTime()
    XCLOG("in  GetCanGroupBuy")


    if (GroupBuyData ~= nil) then
        XCLOG("GroupBuyData ~= nil")

        if (GroupBuyData.startTime ~= nil and tonumber(GroupBuyData.startTime) <= curServerTime) then
            XCLOG("GroupBuyData.startTime ~= nil and tonumber(GroupBuyData.startTime) <= curServerTime")

            if (GroupBuyData.endTime ~= nil and tonumber(GroupBuyData.endTime) > curServerTime) then
                XCLOG("GroupBuyData.endTime ~= nil and tonumber(GroupBuyData.endTime) > curServerTime")

                tmpFlag = true
            end
        end
    end

    return tmpFlag
 end


--发送团购红点
function CheckSendGroupBuyRedPoint(  )
    
    InitSaveData()
    InitSavedUnlockNum()

    local redPointNum = 0
    if (IsLook(GroupBuyData.startTime) == false) then
        redPointNum = 1
    end

    local newUnlockNum = GetNewUnlockNum()
    redPointNum = redPointNum + newUnlockNum

    if (redPointNum > 0) then
        ShowRedPoint(redPointNum)
    end
end

--发送团购红点第一次进游戏时
function CheckSendGroupBuyRedPointOnInit(  )
    InitGroupBuyData()
    GroupBuyFlag = GetCanGroupBuy()
    if (GroupBuyFlag ~= true) then
        return
    end

    InitSaveData()
    InitSavedUnlockNum()
    ShopGroupBuy = GetShopGroupBuyData()

    if (GroupBuyData.buyNum == nil) then
        GroupBuyData.buyNum = 0
    end
    CurGroupBuyRoleNum = GroupBuyData.buyNum


    local redPointNum = 0
    if (IsLook(GroupBuyData.startTime) == false) then
        redPointNum = 1
    end

    local newUnlockNum = GetNewUnlockNum()
    redPointNum = redPointNum + newUnlockNum

    if (redPointNum > 0) then
        ShowRedPoint(redPointNum)
    end

end

CurGroupBuyRoleLabel = nil
--生成团购page页
function CreateGroupBuyView()
    local tag = "groupBuyView"
    GroupBuyPageId = PagesView:addPage(tag, 525, 588)
    local baseview = PagesView:getPageView(GroupBuyPageId)

    if (GroupBuyData.buyNum == nil) then
        GroupBuyData.buyNum = 0
    end

    local titleWidth = 118
    local titleHeight = 27
    if IsYNPlatformChannel() then
        titleWidth = 184
        titleHeight = 29
    end

    CurGroupBuyRoleNum = GroupBuyData.buyNum

    AddImageView( baseview, "bg", 30, 0, 465, 588, false, false, false, "png/ui/windows/ShopWindow/group_buy_bg.png")
    AddImageView( baseview, "title", 30 + (465-titleWidth)/2 , 19, titleWidth, titleHeight, false, false, false, "png/ui/windows/ShopWindow/group_buy_title.png")
    AddImageView( baseview, "bg2", 62, 57, 400, 152, false, false, false, "png/ui/windows/ShopWindow/title_bg.png")

    AddRichTextView(baseview, "titleRichTextView", 100, 80, 330, 100, true, "Default-20", 20, FONT_COLOR_WHITE, false, GroupBuyData.content)

    AddLabelView( baseview, "numberLabel", 100, 203, 40, 22, AlignLeft, "Default-20", 20, FONT_COLOR_GREEN, false,GetMultiLang("ml_ShopWindow&&groupBuyTimes"))
    CurGroupBuyRoleLabel = AddLabelView( baseview, "CurGroupBuyRoleLabel", 280, 203, 40, 22, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, tostring(CurGroupBuyRoleNum))

    GroupBuyList = baseview:addControl("scrollview")
    GroupBuyList:setTag("GroupBuyList")
    GroupBuyList:setSize(430, 327)
    GroupBuyList:setPosition(32, 226)
    GroupBuyList:scrollToTop()
    XCLOG(" in CreateGroupBuyView ")

end

--生成广告页
function CreateNewItemView()

    local tag = "newItemView"
    NewItemPageId = PagesView:addPage(tag, 525, 588)
    local baseview = PagesView:getPageView(NewItemPageId)

    AddImageView( baseview, "bg", 30, 0, 465, 588, false, false, false, "png/ui/windows/ShopWindow/page_bg.png")
    AddImageView( baseview, "title", 203, 19, 119, 27, false, false, false, "png/ui/windows/ShopWindow/new_item_title.png")

    NewItemsUI = {}
    NewItemsUI[1] = {}
    NewItemsUI[2] = {}
    NewItemsUI[3] = {}

    AddImageView( baseview, "container1", 68, 65, NewItemUIW, NewItemUIH, false, false, false, "png/ui/windows/ShopWindow/new_item_container.png")
    NewItemsUI[1]["view"] = AddView( baseview, "view1", 68, 65, NewItemUIW, NewItemUIH, false, false )
    local btn = AddButtonView( baseview, 1, 68, 65,  NewItemUIW, NewItemUIH, "OnNewItemClick", "", 10, "ffffffff", false, "")
    btn:setDefaultClick(false)
    NewItemsUI[1]["btn"] = btn

    AddImageView( baseview, "container2", 68, 230, NewItemUIW, 154, false, false, false, "png/ui/windows/ShopWindow/new_item_container.png")
    NewItemsUI[2]["view"] = AddView( baseview, "view2", 68, 230, NewItemUIW, NewItemUIH, false, false )
    local btn2 = AddButtonView( baseview, 2, 68, 230,  NewItemUIW, NewItemUIH, "OnNewItemClick", "", 10, "ffffffff", false, "")
    btn2:setDefaultClick(false)
    NewItemsUI[2]["btn"] = btn2

    AddImageView( baseview, "container3", 68, 395, NewItemUIW, NewItemUIH, false, false, false, "png/ui/windows/ShopWindow/new_item_container.png")
    NewItemsUI[3]["view"] = AddView( baseview, "view3", 68, 395, NewItemUIW, NewItemUIH, false, false )
    local btn3 = AddButtonView( baseview, 3, 68, 395,  NewItemUIW, NewItemUIH, "OnNewItemClick", "", 10, "ffffffff", false, "")
    btn3:setDefaultClick(false)
    NewItemsUI[3]["btn"] = btn3

end


--生成道具页
function CreateItemView()

    local tag = "itemView"
    ItemPageId = PagesView:addPage(tag, 525, 588)
    local baseview = PagesView:getPageView(ItemPageId)
    local titleWidth = 69
    local titleHeight = 27
    if IsYNPlatformChannel() then
        titleWidth = 115
        titleHeight = 30
    end

    AddImageView( baseview, "bg", 30, 0, 465, 588, false, false, false, "png/ui/windows/ShopWindow/page_bg.png")
    AddImageView( baseview, "title", 30+ (465-titleWidth)/2, 19, titleWidth, titleHeight, false, false, false, "png/ui/windows/ShopWindow/item_title.png")

    ItemList = baseview:addControl("scrollview")
    ItemList:setTag("ItemList")
    ItemList:setSize(430, 497)
    ItemList:setPosition(32, 56)
    ItemList:scrollToTop()

end

--生成礼包页
function CreateGiftView()

    local tag = "giftView"
    GiftPageId = PagesView:addPage(tag, 525, 588)
    local baseview = PagesView:getPageView(GiftPageId)

    local titleWidth = 69
    local titleHeight = 27
    if IsYNPlatformChannel() then
        titleWidth = 88
        titleHeight = 26
    end

    AddImageView( baseview, "bg", 30, 0, 465, 588, false, false, false, "png/ui/windows/ShopWindow/page_bg.png")
    AddImageView( baseview, "title", 30+(465-titleWidth)/2, 19, titleWidth, titleHeight, false, false, false, "png/ui/windows/ShopWindow/gift_title.png")

    GiftList = baseview:addControl("scrollview")
    GiftList:setTag("GiftList")
    GiftList:setSize(430, 497)
    GiftList:setPosition(32, 56)
    GiftList:scrollToTop()

end

--生成每日限购页
function CreateDailyBuyView()

    local tag = "dailyBuyView"
    DailyBuyPageId = PagesView:addPage(tag, 525, 588)
    local baseview = PagesView:getPageView(DailyBuyPageId)

    local titleWidth = 119
    local titleHeight = 27
    if IsYNPlatformChannel() then
        titleWidth = 142
        titleHeight = 32
    end

    AddImageView( baseview, "bg", 30, 0, 465, 588, false, false, false, "png/ui/windows/ShopWindow/page_bg.png")

    AddImageView( baseview, "title", 30+(465-titleWidth)/2, 19, titleWidth, titleHeight, false, false, false, "png/ui/windows/ShopWindow/daily_buy_limit_title.png")

    DailyBuyList = baseview:addControl("scrollview")
    DailyBuyList:setTag("DailyBuyList")
    DailyBuyList:setSize(430, 497)
    DailyBuyList:setPosition(32, 56)
    DailyBuyList:scrollToTop()

end


--初始化商店
function InitShopWindow()

    --初始化团购数据
    InitGroupBuyData() 
    --初始化商店数据
    InitData()

    --生成各page页
    CreatePagesView()     --页面创建
    --添加数据到各page页中
    InitView()            

end

GroupBuyData = nil
function InitGroupBuyData()
    local payActivity = GetDataCenterInfoTool("UserArchive&&pay_activity_config")
    for key, value in pairs(payActivity) do

        if (value.type == "29") then
            GroupBuyData = value
            XCLOG("InitGroupBuyData  json : " .. tostring(json4lua_encode(GroupBuyData)))
            break
        end
    end

    if (GroupBuyData == nil) then
        GroupBuyData = {}

    -- else

    --     if (firstFlag ~= true) then
    --         GroupBuyData.startTime = DataCenterGetServerTime()+10
    --         GroupBuyData.endTime = DataCenterGetServerTime()+20
    --         firstFlag = true
    --         secondFlag = false
    --     elseif (secondFlag ~= true) then
    --         GroupBuyData.endTime = DataCenterGetServerTime()+20
    --         secondFlag = true
    --         firstFlag = false
    --     end
    end

end



function InitData()
    IconArr = {}
    NewItems = {}

   -- InitItemBaseData()
    InitItemShopData()
    InitPlayerData()
    InitEquipData()
    InitItemData()

end


RefreshTimeObj = {}
function InitItemShopData()
    RefreshTimeObj = {}
    AllShopItemData = GetDataFromDataCenterByKey("item_shop") 
    if AllShopItemData == nil then
        AllShopItemData = {}
    end

    itemShopTab = GetDataFromDataCenterByKey("UserArchive&&item_shop2")
    for k,v in pairs(itemShopTab) do
        if v.promotionPrice == 0 then
            v.promotionPrice = -1
        end
        AllShopItemData[tostring(k)] = v
    end

    ShopItemUi = {}
    GroupBuyItemUi = {}
    AllShopData = {}
    AllGroupBuyData = {}

    local tabId = nil
    local itemShopData = nil
    local canShowFlag = false

    local curServerTime = DataCenterGetServerTime()
    XCLOG("chris debug curServerTime:" .. tostring(curServerTime))
    ShopItems = {}
    ShopGifts = {}
    ShopDailyBuy = {}
    ShopGroupBuy = {}
    for key, value in pairs(AllShopItemData) do
        XCLOG("chris debug id:" .. tostring(value.id))
        tabId = value.tabId
        local itemKey = key
        canShowFlag = false
        itemShopData = value
        
        XCLOG("chris debug startTime .. " .. tostring(itemShopData.startTime))
        XCLOG("chris debug endTime .. " .. tostring(itemShopData.endTime))
        XCLOG("chris debug endTime ..itemShopData.endTime > curServerTime ? " .. tostring(itemShopData.endTime > curServerTime))
        if (itemShopData.startTime == nil or itemShopData.startTime == 0) then

            if (itemShopData.endTime == nil or itemShopData.endTime == 0 or itemShopData.endTime > curServerTime) then

                canShowFlag = true
                XCLOG("chris debug canshow1")
                if (itemShopData.endTime ~= nil and itemShopData.endTime ~= 0) then
                    RefreshTimeObj[tostring(itemShopData.endTime)] = 1
                end
            end

        elseif (itemShopData.startTime < curServerTime) then
            XCLOG("chris debug test2 1")
            if (itemShopData.endTime == nil or itemShopData.endTime == 0 or itemShopData.endTime > curServerTime) then

                canShowFlag = true
                XCLOG("chris debug canshow2")
                if (itemShopData.endTime ~= nil and itemShopData.endTime ~= 0) then
                    RefreshTimeObj[tostring(itemShopData.endTime)] = 1
                end
            end

        elseif (itemShopData.startTime >= curServerTime) then
            RefreshTimeObj[tostring(itemShopData.startTime)] = 1

        end


        InitPlayerData()
        local vipLevel =  DataCenterVipExp2Level(PlayerData.vipPoint)
        if  vipLevel < itemShopData.VipLevel then
            canShowFlag = false
        end

        XCLOG("canShowFlag.."..tostring(canShowFlag))
        if (canShowFlag == true) then

            if (tabId == SHOP_TAB_ITEM) then

                AllShopData[itemKey] = itemShopData

                ShopItems[itemKey] = itemShopData
                ShopItems[itemKey].archiveId = itemKey

            elseif (tabId == SHOP_TAB_GIFT) then

                AllShopData[itemKey] = itemShopData

                ShopGifts[itemKey] = itemShopData
                ShopGifts[itemKey].archiveId = itemKey

            elseif (tabId == SHOP_TAB_DAILY_BUY) then

                AllShopData[itemKey] = itemShopData

                ShopDailyBuy[itemKey] = itemShopData
                ShopDailyBuy[itemKey].archiveId = itemKey

            end
            -- if (value.markType == ITEM_MARK_TYPE_XIN) then
            --     itemShopData = GetDataCenterInfoTool("item_shop", value)
            --     table.insert(NewItems, itemShopData)
            -- end
        end
    end
    XCLOG("ShopItems..."..json4lua_encode(ShopItems))
    XCLOG("ShopGifts..."..json4lua_encode(ShopGifts))
    XCLOG("ShopDailyBuy..."..json4lua_encode(ShopDailyBuy))



    ShopGroupBuy = GetShopGroupBuyData()

    XCLOG("RefreshTimeObj : " .. tostring(json4lua_encode(RefreshTimeObj)))

    XCLOG( "_____ " .. DataCenterGetUserArchiveObjectString("UserArchive&&item_shop") )
    -- 限购数据
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&item_shop")
    local table = nil
    if (json == nil) then
        table = {}
    else
        table = json4lua_decode(json)
    end

    if (table.buyedItems ~= nil) then
        BuyedItemsData = table.buyedItems
    end

    if (BuyedItemsData == nil) then
        BuyedItemsData = {}
    end


    -- 每日限购数据
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&daily_count")
    local table = nil
    if (json == nil) then
        table = {}
    else
        XCLOG(" DailyBuyedItemsData  json : " .. json)
        table = json4lua_decode(json)
    end

    if (table.buyedItems ~= nil) then
        DailyBuyedItemsData = table.buyedItems
    end
    if (DailyBuyedItemsData == nil) then
        DailyBuyedItemsData = {}
    end

    --团购
    if (table.buyActivityItems ~= nil) then
        GroupBuyedItemsData = table.buyActivityItems
    end
    if (GroupBuyedItemsData == nil) then
        GroupBuyedItemsData = {}
    end
end

function GetShopGroupBuyData()
    local data = nil

    if (GroupBuyData ~= nil and GroupBuyData.rewards ~= nil) then
        XCLOG("GroupBuyData   : " .. tostring(json4lua_encode(GroupBuyData)))

        data = {}
        local rewardItems = GroupBuyData.rewards[1].items 
        if (rewardItems ~= nil) then
            local len = #rewardItems
            local len2 = 0
            local archiveData = nil
            local itemData = nil
            local tmpData = nil
            for i=1, len do 

                archiveData = rewardItems[i]
                itemData = GetDataCenterInfoTool("item_base", archiveData[1])

                tmpData = {}
                tmpData.id = archiveData[1]
                tmpData.archiveId = archiveData[1]
                tmpData.price = tonumber(archiveData[4])
                tmpData.requireLevel = 1
                tmpData.requireVipLevel = tonumber(archiveData[5])
                tmpData.buyLimit = tonumber(archiveData[2])
                tmpData.sortId = itemData.sortId
                tmpData.tabId = SHOP_TAB_GROUP_BUY
                tmpData.markType = ITEM_MARK_TYPE_XIAN
                tmpData.buyTip = GetMultiLang("ml_ShopWindow&&buyTip")
                tmpData.singleBuyLimit = tonumber(archiveData[2])
                tmpData.itemType = ITEM_TYPE_GROUP_BUY
                tmpData.promotionPrice = tonumber(archiveData[3])
                tmpData.unlockNum = tonumber(archiveData[6])

                if (archiveData[3] == 0) then
                    --设置促销结束时间戳为1  表示显示原价
                    tmpData.promotionEndTime = 1
                end

                data[archiveData[1]] = tmpData
                AllGroupBuyData[archiveData[1]] = tmpData

                XCLOG("GetShopGroupBuyData  data : " .. tostring(json4lua_encode(data)))

                -- \u56e2\u8d2d\u6d3b\u52a8","rewards":[{"num":1,"items":[["4207","5","100","120","1","0"],["4114","5","50","80","1","0"],["4203","10","10","100","1","300"]]}]}]

            end
        end
    end


    return data
end


function InitPlayerData()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode( json )
    -- PlayerData.vipPoint = 10
end

function InitItemBaseData()



end

function InitEquipData()
    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if (jsonStr == nil) then
        UserEquipmentData = {}
    else
        UserEquipmentData = json4lua_decode( jsonStr )

        if (UserEquipmentData == nil) then
            UserEquipmentData = {}
        end
    end

end

function InitItemData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")


    if (jsonStr == nil) then
        UserItemData = {}
    else
        UserItemData = json4lua_decode( jsonStr )
        if (UserItemData == nil) then
            UserItemData = {}
        end
    end




    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if (jsonStr == nil) then
        UserGemData = {}
    else
        UserGemData = json4lua_decode( jsonStr )

        if (UserGemData == nil) then
            UserGemData = {}
        end
    end

end


--各page页中添加道具
function InitView()


    AllNeedRefreshTime = {}
    PromotionItems = nil
    PromotionItems = {}

    --添加数据到团购页
    AddItemsToList(SHOP_TAB_GROUP_BUY)
    --添加数据到每日限购
    AddItemsToList(SHOP_TAB_DAILY_BUY)
    --添加数据到道具页
    AddItemsToList(SHOP_TAB_ITEM)
    --添加数据到礼包页
    AddItemsToList(SHOP_TAB_GIFT)


    if (AllShopData[tostring(NewItemsGuanggao[1])] ~= nil) then
        --FirstKey = NewItemsGuanggao[1]
    end

    if (SelectNormalFlag == true) then

        OnItemClicked() 
    else

        OnGroupBuyClicked()
    end

    RefreshVip()

    RefreshGold()

    CheckBuyNumView:setHide(true)

end

function InitNewItemView()
    for i=1, 3 do
        if (NewItemsGuanggao[i] ~= nil) then

            local json = DataCenterGetUserArchiveObjectString("item_shop&&" .. NewItemsGuanggao[i])
            local tmpTable = json4lua_decode( json )

            NewItemsUI[i]["data"] = tmpTable
            NewItemsUI[i]["data"].archiveId = tostring(tmpTable.id)

            NewItemsUI[i]["btn"]:setEnable(true)
            NewItemsUI[i]["btn"]:setDefaultClick(false)
        else
            NewItemsUI[i]["btn"]:setEnable(false)
        end

        NewItemsUI[i].view:deleteAllSubView()
        AddImageView( NewItemsUI[i].view, "img", 2, 2, 387, 141, false, false, false, "png/ui/windows/ShopWindow/new_item_img" .. i .. ".png")
        AddImageView( NewItemsUI[i].view, "img", -3, -6, 396, 160, false, false, false, "png/ui/windows/ShopWindow/new_item_container.png")
    end
end

function AddItemsToList(tabId)
    ItemWidth    = 85
    ItemHeight   = 85
    GapX         = 30
    GapY         = 75

    NextItemX    = 0
    ListRowY     = 23
    Index        = 0
    ItemOffsetX  = 72
    ItemOffsetY  = 0


    local data = nil
    local changeArrFlag = true
    local list = nil
    if (tabId == SHOP_TAB_ITEM) then
        data = ShopItems
        ItemList:deleteAllSubView()
        list = ItemList

    elseif (tabId == SHOP_TAB_GIFT) then
        data = ShopGifts
        GiftList:deleteAllSubView()
        list = GiftList

    elseif (tabId == SHOP_TAB_DAILY_BUY) then
        data = ShopDailyBuy
        DailyBuyList:deleteAllSubView()
        list = DailyBuyList

    elseif (tabId == SHOP_TAB_GROUP_BUY) then
        if (GroupBuyFlag == false or ShopGroupBuy == nil) then
            return
        end
        data = ShopGroupBuy
        GroupBuyList:deleteAllSubView()
        GroupBuyLockView = {}
        changeArrFlag = false
        list = GroupBuyList
    end

    local arr = nil
    if (changeArrFlag == true) then
        arr = ChangeArrShopData(data)
    else
        arr = ChangeArrBaseData(data)
    end

    XCLOG("sxxxxxx:"..json4lua_encode(arr))
    XCLOG("local vipLevel = DataCenterVipExp2Level(PlayerData.vipPoint)")

    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do
    --    AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, nil, i..j, nil, tabId)
        AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].archiveId, i..j, arr[k], tabId)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 3) then
            ItemOffsetX = 72
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end

    end

    list:setSize(list:getWidth(), list:getHeight())


    if (tabId == SHOP_TAB_ITEM) then
        ItemSelectView = AddView( ItemList, "ItemSelectView", 42, 42, 82, 83, false, false )
        ItemSelectView:setHide(true)

    elseif (tabId == SHOP_TAB_GIFT) then
        GiftSelectView = AddView( GiftList, "GiftSelectView", 42, 42, 82, 83, false, false )
        GiftSelectView:setHide(true)

    elseif (tabId == SHOP_TAB_DAILY_BUY ) then
        DailyBuySelectView = AddView( DailyBuyList, "DailyBuySelectView", 42, 42, 82, 83, false, false )
        DailyBuySelectView:setHide(true)

    elseif (tabId == SHOP_TAB_GROUP_BUY ) then
        GroupBuySelectView = AddView( GroupBuyList, "GroupBuyList", 42, 42, 82, 83, false, false )
        GroupBuySelectView:setHide(true)

    end

    XCLOG("AddItemsToList  end ")
end


function ChangeArrShopData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].sortId = GetItemShopDataByKey(value.id).sortId

            index = index + 1
        end

        table.sort(arr, SortItemFunc)
    end

    return arr
end

function ChangeArrBaseData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].sortId = GetItemBaseDataByKey(value.id).sortId

            index = index + 1
        end

        table.sort(arr, SortFuncByUnlockNum)
    end

    XCLOG("ChangeArrBaseData  data : " .. tostring(json4lua_encode(data)))

    return arr
end

function SortItemFunc(a, b)

    return a.sortId < b.sortId
end

function SortFuncByUnlockNum( a, b )
    if (a.unlockNum ~= b.unlockNum) then
        return a.unlockNum < b.unlockNum
    end

    return a.sortId < b.sortId
end



function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, tabId, targetBaseView)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local NameFontSize = 20
    local LevelCostFontSize = 20
    local CostFontSize = 20
    local LevelFontColor = "ffffffff"
    local goldGapX = 4

    local parentView = nil
    local clickFunc = "OnItemClicked"
    if (tabId == SHOP_TAB_ITEM) then
        parentView = ItemList

    elseif (tabId == SHOP_TAB_GIFT) then
        parentView = GiftList

    elseif (tabId == SHOP_TAB_DAILY_BUY) then
        parentView = DailyBuyList

    elseif (tabId == SHOP_TAB_GROUP_BUY) then
        parentView = GroupBuyList   

    end

    local baseview = nil
    if (targetBaseView ~= nil) then
        baseview = targetBaseView
    else
        baseview = AddView( parentView, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight + GapY, false, false )
    end

    local baseview2 = AddView( baseview, "itembaseview",  0,  0,  ItemWidth,  ItemHeight + GapY, false, false )
    local bg = AddImageView(baseview2, "bg", 1, 2,  ItemWidth - 3,  ItemHeight - 2, false, false, false, "png/ui/generalBackground/equip_item_bg.png")


    if (key == nil) then
        return
    end

    XCLOG(" enter  AddOneItem   ")
    local tempItemBaseData = GetItemBaseDataByKey(data.id)
    local itemName = tempItemBaseData.name
    local itemUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
    local item = AddImageView(baseview2, "item", 6, 7,  74,  74, false, false, false, itemUrl)
    XCLOG("tempItemBaseData.name  >>  " .. tempItemBaseData.name)
    XCLOG("tempItemBaseData : " .. json4lua_encode(tempItemBaseData))
    XCLOG("data >>>> " .. json4lua_encode(data))
    XCLOG("data.markType  >>  " .. data.markType)

    if (data.markType ~= 0) then
        local icon = AddImageView(baseview2, "markType", 1, 2,  30,  30, false, false, false, ShopItemMarkUrl[data.markType])

        table.insert(IconArr, icon)

    end

    XCLOG("test .. 1")
    local itemCount = 0
    if (data.buyLimit ~= nil and data.buyLimit > 0) then
        local numberLabel = nil
        
        if (data.itemType == 2) then

            itemCount = GetDailyCanBuyNum(data)
            numberLabel = AddLabelView( baseview2, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..itemCount)

            LimitViews[data.id] = baseview2
            LimitLabels[data.id] = numberLabel

        elseif (data.itemType == 1) then

            itemCount = GetCanBuyNum(data)
            numberLabel = AddLabelView( baseview2, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..itemCount)

            LimitViews[data.id] = baseview2
            LimitLabels[data.id] = numberLabel
        elseif (data.itemType == ITEM_TYPE_GROUP_BUY) then

            itemCount = GetGroupCanBuyNum(data)
            numberLabel = AddLabelView( baseview2, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..itemCount)

            GroupBuyLimitViews[data.id] = baseview2
            GroupBuyLimitLabels[data.id] = numberLabel
        end

        if (itemCount < 1) then
            numberLabel:setText("")
            baseview2:enableBrightnessDecay(0.4)
            XCLOG("ItemWidth ::: " .. tostring(ItemWidth))
            XCLOG("ItemHeight ::: " .. tostring(ItemHeight))
            AddLabelView( baseview2, "numberLabel2", 0, 0, ItemWidth, ItemHeight, AlignCenter, LevelFontType, LevelCostFontSize, LevelFontColor, false, GetMultiLang("ml_ShopWindow&&sellEnd"))
        end


    end


    XCLOG("1<><>><")

    local itemNameLabel = AddLabelView( baseview, "nameLabel", 1, ItemHeight-15, ItemWidth, 22, AlignCenter, "Default-18", 18, LevelFontColor, false, tempItemBaseData.name)


    -- 需团购人数 解锁
    local groupBuyLockFlag = false
    if (data.itemType == ITEM_TYPE_GROUP_BUY) then
        groupBuyLockFlag = CheckGroupBuyLockItem(data)

    end

    if (groupBuyLockFlag == true) then

        AddImageView(baseview, "bg", ItemWidth-33-6, 8,  33,  43, false, false, false, "png/ui/windows/ShopWindow/lock.png")
        GroupBuyLimitLabels[data.id]:setHide(true)
        baseview2:enableBrightnessDecay(0.4)

        AddLabelView( baseview, "nameLabel", 1, ItemHeight+13, ItemWidth, 22, AlignCenter, LevelFontType, NameFontSize, LevelFontColor, false, GetMultiLang("ml_ShopWindow&&joinGroupBuyTimes"))
        local subLabel1 = AddLabelView( baseview, "nameLabel", 1, ItemHeight+35, ItemWidth, 22, AlignLeft, LevelFontType, NameFontSize, FONT_COLOR_ORANGE, false, data.unlockNum)
        local subLabel2 = AddLabelView( baseview, "nameLabel", 1, ItemHeight+35, ItemWidth, 22, AlignLeft, LevelFontType, NameFontSize, LevelFontColor, false, GetMultiLang("ml_ShopWindow&&targetTimesToOpen"))

        local tmpGapX = 3
        local label1W = subLabel1:checkLabelStrWidth(tostring(data.unlockNum))
        local label2W = subLabel2:checkLabelStrWidth(GetMultiLang("ml_ShopWindow&&targetTimesToOpen"))

        local label1X = ( ItemWidth - (label1W + label2W + tmpGapX) )/2
        subLabel1:setX( label1X )
        subLabel2:setX( label1X + label1W + tmpGapX)

        GroupBuyLockView[tostring(data.id)] = {}
        GroupBuyLockView[tostring(data.id)].data = data
        GroupBuyLockView[tostring(data.id)].baseview = baseview
    else

        local curStrengthenCost = data.price
        if (data.itemType == ITEM_TYPE_GROUP_BUY) then
            curStrengthenCost = tonumber(curStrengthenCost) * data.buyLimit
        end

        local itemCostLabel = AddLabelView( baseview, "costLabel", -10, ItemHeight + 11, ItemWidth, 22, AlignCenter, LevelFontType, NameFontSize, LevelFontColor, false, curStrengthenCost)

        local goldIcon = AddImageView(baseview, "bg", 2, ItemHeight + 12,  23,  23, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
        local labelX = itemCostLabel:getX()
        local labelW = itemCostLabel:getWidth()
        local TextW = itemCostLabel:checkLabelStrWidth(curStrengthenCost)

        local iconTargetX = labelX + labelW/2 + TextW/2 + goldGapX
        goldIcon:setX(iconTargetX)

        XCLOG("2<><>><")

        if (data.promotionPrice ~= nil and data.promotionPrice ~= -1 or data.itemType == ITEM_TYPE_GROUP_BUY) then

            local promotionFlag = false
            local curServerTime = DataCenterGetServerTime()

            --无起始时间 直接判断结束时间
            if (data.promotionStartTime == nil or data.promotionStartTime == 0) then
                --无结束时间 或 当前时间小于结束时间
                if (data.promotionEndTime == nil or data.promotionEndTime == 0 or curServerTime < data.promotionEndTime) then
                    promotionFlag = true
                end


            --有起始时间 判断当前时间大于起始时间
            elseif (curServerTime > data.promotionStartTime) then
                --无结束时间 或 当前时间小于结束时间
                if (data.promotionEndTime == nil or data.promotionEndTime == 0 or curServerTime < data.promotionEndTime) then
                    promotionFlag = true
                end

            end

            XCLOG("3<><>><")
            if (promotionFlag == true) then

                XCLOG("data  : " .. json4lua_encode(data))

                AddImageView(baseview, "redLine", labelX + (labelW-TextW)/2 - 10, ItemHeight + 20, TextW+20,  4, false, false, false, "png/ui/windows/ShopWindow/red_line.png")

                local curStrengthenCost = data.promotionPrice
                if (data.itemType == ITEM_TYPE_GROUP_BUY) then
                    curStrengthenCost = tonumber(curStrengthenCost) * data.buyLimit
                end
                local itemCostLabel = AddLabelView( baseview, "costLabel", -10, ItemHeight + 31, ItemWidth, 22, AlignCenter, LevelFontType, NameFontSize, LevelFontColor, false, curStrengthenCost)


                local goldIcon = AddImageView(baseview, "bg", 2, ItemHeight + 32,  23,  23, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
                local labelX = itemCostLabel:getX()
                local labelW = itemCostLabel:getWidth()
                local TextW = itemCostLabel:checkLabelStrWidth(curStrengthenCost)

                local iconTargetX = labelX + labelW/2 + TextW/2 + goldGapX
                goldIcon:setX(iconTargetX)

                if (data.promotionEndTime ~= nil and data.promotionEndTime ~= 0) then
                    table.insert(AllNeedRefreshTime, data.promotionEndTime)
                end

                if (PromotionItems[tostring(data.itemType)] == nil) then
                    PromotionItems[tostring(data.itemType)] = {}
                end
                PromotionItems[tostring(data.itemType)][tostring(data.id)] = data.promotionPrice

                if (tostring(data.id) == "4200") then
                    XCLOG("~~~~~~~~~~~~~!!!!!!!")
                end
            end
            XCLOG("4<><>><")

        end


    end

    XCLOG("5<><>><")

    if (FirstKey == nil) then
        FirstKey = key
    end



    if (data.itemType == ITEM_TYPE_GROUP_BUY) then
        clickFunc = "OnGroupBuyClicked"
        GroupBuyItemUi[key] = baseview
    else
        ShopItemUi[key] = baseview
    end

    if (groupBuyLockFlag ~= true) then
        local ClickButton = AddButtonView( baseview, key, 0, 0,  ItemWidth,  ItemHeight, clickFunc, "", 10, ffffff, false)
        ClickButton:setDefaultClick(false)
    end

end

SelectNormalFlag = true
function OnItemClicked(btn)
    local index = nil
    local parentView = nil
    if (btn == nil) then
        index = tonumber(FirstKey)
        XCLOG("FirstKey  >>>  " .. tostring(FirstKey))
    else
        index = tonumber(btn:getTag())
    end
    XCLOG("index  >>>  " .. tostring(index))
    parentView = ShopItemUi[tostring(index)]

    CurItemKey = tostring(index)

    local targetView = nil
    XCLOG("AllShopData : " .. tostring(json4lua_encode(AllShopData)))
    local shopItem = AllShopData[CurItemKey]

    if (shopItem == nil) then
        XCLOG("shopItem == nil")
        return
    end

    SelectNormalFlag = true

    if (shopItem.tabId == SHOP_TAB_ITEM) then
        targetView = ItemSelectView

    elseif (shopItem.tabId == SHOP_TAB_GIFT) then
        targetView = GiftSelectView

    elseif (shopItem.tabId == SHOP_TAB_DAILY_BUY) then
        targetView = DailyBuySelectView

    elseif (shopItem.tabId == SHOP_TAB_GROUP_BUY) then
        targetView = GroupBuySelectView

    end

    XCLOG("ccc >>> ")
    if (targetView:isHide()) then
        XCLOG("ddd >>> ")
        targetView:setHide(false)
        XCLOG("eee >>> ")
        Addeffect(targetView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2+1, ItemHeight/2+2, 1)

        if (LastSelectView ~= nil) then
            XCLOG("ffff >>> ")
            LastSelectView:setHide(true)
            XCLOG("jjjjjj >>> ")
            LastSelectView:deleteAllSubView()
        end

    end

    targetView:setPosition(parentView:getPosition())
    XCLOG("kkkk >>> ")
    RefreshBottomPanel(CurItemKey)
    XCLOG("lllll >>> ")

    BuyBtnView:setEnable(true)
    BuyBtnView:enableBrightnessDecay(1)

    LastSelectView = targetView

end


function OnGroupBuyClicked(btn)
    local index = nil
    local parentView = nil
    if (btn == nil) then
        index = tonumber(FirstKey)

    else
        index = tonumber(btn:getTag())

    end
    XCLOG("OnGroupBuyClicked index  >>>  " .. index)
    parentView = GroupBuyItemUi[tostring(index)]

    CurItemKey = tostring(index)

    local targetView = nil
    XCLOG("AllGroupBuyData : " .. tostring(json4lua_encode(AllGroupBuyData)))
    local shopItem = AllGroupBuyData[CurItemKey]

    if (shopItem == nil) then
        XCLOG("shopItem == nil")
        return
    end

    SelectNormalFlag = false

    if (shopItem.tabId == SHOP_TAB_ITEM) then
        targetView = ItemSelectView

    elseif (shopItem.tabId == SHOP_TAB_GIFT) then
        targetView = GiftSelectView

    elseif (shopItem.tabId == SHOP_TAB_DAILY_BUY) then
        targetView = DailyBuySelectView

    elseif (shopItem.tabId == SHOP_TAB_GROUP_BUY) then
        targetView = GroupBuySelectView

    end

    XCLOG("ccc >>> ")
    if (targetView:isHide()) then
        XCLOG("ddd >>> ")
        targetView:setHide(false)
        XCLOG("eee >>> ")
        Addeffect(targetView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2+1, ItemHeight/2+2, 1)

        if (LastSelectView ~= nil) then
            XCLOG("ffff >>> ")
            LastSelectView:setHide(true)
            XCLOG("jjjjjj >>> ")
            LastSelectView:deleteAllSubView()
        end

    end

    targetView:setPosition(parentView:getPosition())
    XCLOG("kkkk >>> ")
    RefreshBottomPanel(CurItemKey, shopItem)
    XCLOG("lllll >>> ")

    BuyBtnView:setEnable(true)
    BuyBtnView:enableBrightnessDecay(1)


    LastSelectView = targetView

end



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
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

function RefreshBottomPanel(shopKey, targetItem)
    local shopItem = GetCurSelectShopItem(shopKey) --AllShopData[shopKey]
    if (targetItem ~= nil) then
        shopItem = targetItem
    end
    local tempItemBaseData = GetItemBaseDataByKey(shopItem.id)

    if (tempItemBaseData.type == 1) then
        ChangeBottomItemPanel(shopItem)
    else
        ChangeBottomItemPanel(shopItem)
    end
end



function ChangeBottomEquipPanel(shopItem)

    BottomEquipPanel:setHide(false)

    local item = GetItemBaseDataByKey(shopItem.id)
    XCLOG("item...."..json4lua_encode(item))
    local tempBattleEquipData = GetItemEquipmentDataByKey(shopItem.id)


    BottomEquipName:setText(item.name)
    -- BottomEquipLevel:setText(tempBattleEquipData.requireLevel)
    -- BottomEquipType:setText(GetEquipPartName(tempBattleEquipData.part))
    -- BottomEquipPrice:setText(item.sellPrice)
    local itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon
    thisGroup:RetainImage(itemUrl)

    BottomEquipInfo:rtClear()
    BottomEquipInfo:rtAppendText(item.desc1, "Default-20", 20, "FFFFFFFF")
    QiangHuaLevel:setText(GetMultiLang("ml_BagWindow&&strengthenLevel") .. " " .. 0)

    ColorArrowView:deleteAllSubView()
    AddImageView( ColorArrowView, "icon", 0, 0, 132, 42, false, false, false, ColorIconUrl[item.color], true)



    local tempText = SetEquipValue(nil, tempBattleEquipData.effectType, tempBattleEquipData.effectValue, true)

    BottomEquipUsage:setText(tempText)


    BottomItemPanel:setHide(true)
end




function ChangeBottomItemPanel(shopItem)

    BottomItemPanel:setHide(false)


    local item = GetItemBaseDataByKey(shopItem.id)
    XCLOG("item....."..json4lua_encode(item))
    XCLOG("shopItem....."..json4lua_encode(shopItem))
    local itemUrl = ITEM_TYPE_TO_RES_PATH[item.type] .. item.icon
    thisGroup:RetainImage(itemUrl)

    local count = 0
    if (item.type == 5) then
        local json = DataCenterGetUserArchiveObjectString("item_gem&&" .. item.id)
        local tempBattleGemData = json4lua_decode( json )

        SetEquipValue(BottomItemUsage, tempBattleGemData.effectType, tempBattleGemData.effectValue)
        count = CheckHasItem(UserGemData, item)

    else

        BottomItemUsage:setText(shopItem.buyTip)
        count = CheckHasItem(UserItemData, item)
    end



    XCLOG("item.type ___ " .. item.type)
    XCLOG("item.name...."..item.name)
    BottomItemName:setText(item.name)

    -- BottomItemLevel:setText("1")
    -- BottomItemCount:setText(count)
    -- BottomItemPrice:setText(item.sellPrice)
    BottomItemImg:setImage( itemUrl )

    BottomBoxRewardsContainer:deleteAllSubView()

    BottomItemInfo:rtClear()
    if (shopItem.iconTipFlag == 1) then
        local len = AddRewardsTip(item.id)
        BottomBoxRewardsView:setHide(false)

        BottomBoxRewardsView:setX(BottomBoxRewardsViewOldX - len * 40)
    else
        BottomItemInfo:rtAppendText(item.desc1, "Default-20", 20, "FFFFFFFF")
        BottomBoxRewardsView:setHide(true)
    end


    BottomEquipPanel:setHide(true)
end


function AddRewardsTip(id)
    local ItemWidth    = 70
    local ItemHeight   = 70
    local GapX         = 5
    local GapY         = 0

    local NextItemX    = 0
    local ListRowY     = 0
    local Index        = 0
    local ItemOffsetX  = 0
    local ItemOffsetY  = 0


    TipRewardsData = {}
    local data = {}
    local itemsData = GetDataCenterInfoTool("item_box", id .. "&&items")
    for key, value in pairs(itemsData) do

        data[key] = GetDataCenterInfoTool("item_base", key)
        data[key].count = value.value
    end



    local arr = ChangeArrBoxData(data)

    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddRewardsOneTip(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].archiveId, arr[k])
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1
--[[

        if (j > 3) then
            ItemOffsetX = 0
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end
]]

    end

    return len


end

function ChangeArrBoxData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].sortId = value.sortId

            index = index + 1
        end

        table.sort(arr, SortItemFunc)
    end

    return arr
end

function SortItemFunc(a, b)

    return a.sortId < b.sortId
end




function AddRewardsOneTip(ListRowY, ItemOffsetX, ItemWidth,  ItemHeight, key, data)

    local baseview = AddView( BottomBoxRewardsContainer, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)


    local itemName = data.name
    local itemUrl = GetItemImageByID(data.id)

    local item = AddImageView(baseview, "item", 6, 7,  ItemWidth-10,  ItemHeight-10, false, false, false, itemUrl, true)
    local number = AddLabelView( baseview, "numberLabel", 33, 5, 35, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "x"..data.count)

    local tipBtn = AddButtonView( baseview, data.id, 1, 2, ItemWidth, ItemHeight, "OnRewardClick",nil ,nil, nil, nil, nil, nil, nil, 1)
    tipBtn:setDefaultClick(false)

end

function OnRewardClick(btn)
    XCLOG(" in  OnRewardClick ")

    local key = tostring( btn:getTag() )
    local data = GetDataCenterInfoTool("item_base", key)


    ShowToolTip(MainWindow, btn, GetItemImageByID(data.id), data.name, data.desc1,nil,nil,nil,key)

end


function CheckHasItem(data, item)
    local count = 0
    for key, value in pairs(data) do

        if (value.itemId == item.id) then
            count = count + value.count
        end
    end

    return count
end


function OnBuyBtnClick()
    if (CurItemKey == nil) then
        return
    end


    local shopItem = GetCurSelectShopItem()

    local realPrice = GetItemRealPrice(shopItem)
    XCLOG("OnBuyBtnClick  1")

    if (PlayerData.coin < realPrice) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, OnAddYuanbaoBtnClick, nil)
        return
    end
    XCLOG("OnBuyBtnClick  2")

    local tempItemBaseData = GetItemBaseDataByKey(shopItem.id)

    local vipLevel = DataCenterVipExp2Level(PlayerData.vipPoint)

    XCLOG("OnBuyBtnClick  3")

    if (vipLevel < shopItem.requireVipLevel) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_ShopWindow&&vipLimit", 1, shopItem.requireVipLevel), nil, nil, nil, nil, false)
        return
    end
    XCLOG("OnBuyBtnClick  4")

    if (PlayerData.level < shopItem.requireLevel) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_ShopWindow&&levelLimit", 1, shopItem.requireLevel), nil, nil, nil, nil, false)
        return
    end

    XCLOG("OnBuyBtnClick  5")
    if (tempItemBaseData.stackLimit == 1 or shopItem.singleBuyLimit == 1) then
        CurBuyNum = 1
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_ShopWindow&&costTip", 1, realPrice), GetMultiLang("ml_PieceShopWindow&&buy"), GetMultiLang("ml_BagWindow&&cancle"), BuyStart)
        return
    end
    XCLOG("OnBuyBtnClick  6")

    if (shopItem.itemType == ITEM_TYPE_GROUP_BUY) then
        CurBuyNum = shopItem.buyLimit
        ShowMessage(MainWindow, "tip", nil, "确认购买？", nil, nil, BuyStart)
        --GetMultiLang("ml_BagWindow&&cancle")
        --GetMultiLang("ml_PieceShopWindow&&buy")
        --GetMultiLang2("ml_BagWindow&&costTip2", 2, CurBuyNum*realPrice, CurBuyNum)
        XCLOG("OnBuyBtnClick  ------6")
        return
    end
    XCLOG("OnBuyBtnClick  ------7")
    CurItemCost = realPrice
    XCLOG("shopItemData : " .. tostring(json4lua_encode(shopItem)))
    XCLOG("CurItemCost : " .. tostring(CurItemCost))
    CurItemMaxNum = shopItem.singleBuyLimit
    if (CurItemMaxNum > 99) then
        CurItemMaxNum = 99
    end
    CheckBuyNumView:setHide(false)
    XCLOG("OnBuyBtnClick  7")
    UpdateSpeedValue(SlideStripMinX)
    XCLOG("OnBuyBtnClick  8")
end

function BuyStart()
    local shopItem = GetCurSelectShopItem() --AllShopData[CurItemKey]
    local realPrice = GetItemRealPrice(shopItem)
    if (PlayerData.coin < realPrice*CurBuyNum) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, OnAddYuanbaoBtnClick, nil)
        return
    end

    if (shopItem.itemType == 1) then
        local canBuyNum = GetCanBuyNum(shopItem)
        if (CurBuyNum > canBuyNum) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buyMax"), nil, nil, nil, nil, false)
            return
        end
    elseif (shopItem.itemType == 2) then
        local canBuyNum = GetDailyCanBuyNum(shopItem)
        if (CurBuyNum > canBuyNum) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&dailyBuyMax"), nil, nil, nil, nil, false)
            return
        end
    elseif (shopItem.itemType == ITEM_TYPE_GROUP_BUY) then
        local canBuyNum = GetGroupCanBuyNum(shopItem)
        if (CurBuyNum > canBuyNum) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buyMax"), nil, nil, nil, nil, false)
            return
        end
    end

    local itemType = GetDataFromDataCenterByKey("item_base&&"..shopItem.id.."&&type")
    if (GetCanPushNum() <= 0) and (itemType ~= kItemTypeKey) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&bagFull"), nil, nil, gotoBag, nil, false)
        return
    end

    if (SelectNormalFlag == true) then
        local DataTable = {}
        DataTable[1] = "Item.buyItem"
        DataTable[2] = {shopItem.id, CurBuyNum}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "BuyEnd", 1)
    else

        local DataTable = {}
        DataTable[1] = "Activity.buyAcitivyItem"
        DataTable[2] = {GroupBuyData.id, shopItem.id, CurBuyNum}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "BuyAcitivyItemEnd", 1)
    end


end

function BuyEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then
        -- 判断 是否限购商品
        local shopItem = GetCurSelectShopItem() --AllShopData[CurItemKey]
        if (shopItem.itemType ~= 0) then
            if (shopItem.itemType == 1) then
                if (BuyedItemsData[tostring(shopItem.id)] == nil) then
                    BuyedItemsData[tostring(shopItem.id)] = 0
                end
                BuyedItemsData[tostring(shopItem.id)] = BuyedItemsData[tostring(shopItem.id)] + CurBuyNum
                local writeJson = json4lua_encode(BuyedItemsData)
                DataCenterUpdateUserArchiveObject("UserArchive&&item_shop&&buyedItems",  writeJson)
            elseif (shopItem.itemType == 2) then
                if (DailyBuyedItemsData[tostring(shopItem.id)] == nil) then
                    DailyBuyedItemsData[tostring(shopItem.id)] = 0
                end
                DailyBuyedItemsData[tostring(shopItem.id)] = DailyBuyedItemsData[tostring(shopItem.id)] + CurBuyNum
                local writeJson = json4lua_encode(DailyBuyedItemsData)
                DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&buyedItems",  writeJson)
            end
        end

        InitEquipData()
        InitItemData()
        RefreshBottomPanel(CurItemKey)
        InitPlayerData()
        RefreshGold()
        XCLOG( "Buy End " )
        if (shopItem.buyLimit ~= nil and shopItem.buyLimit > 0) then
            local itemCount = 0
            if (shopItem.itemType == 2) then
                itemCount = GetDailyCanBuyNum(shopItem)
            else
                itemCount = GetCanBuyNum(shopItem)
            end
            if (itemCount < 1) then
                LimitLabels[shopItem.id]:setText("")
                LimitViews[shopItem.id]:enableBrightnessDecay(0.4)
                AddLabelView( LimitViews[shopItem.id], "numberLabel2", 0, 0, 85, 85, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_ShopWindow&&sellEnd"))
            else
                LimitLabels[shopItem.id]:setText("x"..itemCount)
            end
        end
        ShowMessage(MainWindow, "tip", shopItem, GetMultiLang("ml_ShopWindow&&buySuccess"), nil, nil, OpenBoxImmediately, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end

    CheckBuyNumView:setHide(true)
end

function OpenBoxImmediately( shopItem )
    --判断是否是自动打开
    XCLOG("OpenImmediately:"..shopItem.openNow)
    if shopItem.openNow == 1 then
        local dbid = GetItemDbid(shopItem.id)
        if dbid == 0 then
            return
        end
        local DataTable = {}
        DataTable[1] = "Item.openBox"
        DataTable[2] = {dbid}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "onUseItemClickEnd", 1)
    end
end

function onUseItemClickEnd( msgid, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("onUseItemClickEnd:"..ec.."str"..str)
    if (ec == 0) then
        local rewardsStr = GetRewardsString(str)
        CheckShowTrumpTip(rewardsStr)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardsStr )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
    else
        ShowErrorCodeMessage(ec)
    end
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

--显示宝物tip
function CheckShowTrumpTip(rewardsStr)
    XCLOG("rewardsStr:"..rewardsStr)
    PlayerInfoData = GetDataFromDataCenterByKey("UserArchive&&player_info")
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

function GetItemDbid( itemId )
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    XCLOG("user_item:"..json)
    local data = json4lua_decode(json)
    for k,v in pairs(data) do
        if itemId == v.itemId then
            return v.id
        end
    end
    return 0
end

function BuyAcitivyItemEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "BuyAcitivyItemEnd str : " .. str )
    if (ec == 0) then

        -- 判断 是否限购商品
        local shopItem = GetCurSelectShopItem() --AllShopData[CurItemKey]
        if (shopItem.itemType ~= 0) then
            if (GroupBuyedItemsData[tostring(shopItem.id)] == nil) then
                GroupBuyedItemsData[tostring(shopItem.id)] = 0
            end
            GroupBuyedItemsData[tostring(shopItem.id)] = GroupBuyedItemsData[tostring(shopItem.id)] + CurBuyNum
            local writeJson = json4lua_encode(GroupBuyedItemsData)
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&buyActivityItems",  writeJson)
        end

        InitEquipData()
        InitItemData()
        RefreshBottomPanel(CurItemKey)
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ShopWindow&&buySuccess"), nil, nil, nil, nil, false)
        InitPlayerData()
        RefreshGold()

        local tmpTable = json4lua_decode(str)
        if (tmpTable.buyNum == nil) then
            tmpTable.buyNum = 0
        end
        SetCurGroupBuyRoleNum(tonumber(tmpTable.buyNum))
        XCLOG( "Buy End " )

        if (shopItem.buyLimit ~= nil and shopItem.buyLimit > 0) then
            local itemCount = 0
            itemCount = GetGroupCanBuyNum(shopItem)
            if (itemCount < 1) then
                GroupBuyLimitLabels[shopItem.id]:setText("")
                GroupBuyLimitViews[shopItem.id]:enableBrightnessDecay(0.4)
                AddLabelView( GroupBuyLimitViews[shopItem.id], "numberLabel2", 0, 0, 85, 85, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_ShopWindow&&sellEnd"))
            else
                GroupBuyLimitLabels[shopItem.id]:setText("x"..itemCount)
            end
        end
    else
        ShowErrorCodeMessage(ec)
    end

    CheckBuyNumView:setHide(true)
end


function RefreshVip()
    VipWordView:deleteAllSubView()

    local tempW = 80
    local tempX = 0
    local vipLevel = DataCenterVipExp2Level(PlayerData.vipPoint)
    if (vipLevel >= 10) then
        tempX = -3
        tempW = 80 + 6
    end
    AddImageView( VipWordView, "word", tempX, 0, tempW, 21, false, false, false, "png/ui/words/word_vip_" .. vipLevel .. ".png", true)

end


function RefreshGold()
    GoldNum:setText(PlayerData.coin)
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

function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)

    local curW = value - SlideStripCX
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    CostNum:setText(CurBuyNum * CurItemCost)

    local TextW = CostNum:checkLabelStrWidth(CurBuyNum * CurItemCost)
    local iconTargetX = CostNumX + TextW + 4
    CostIcon:setX(iconTargetX)

    SlideItemX = value
end

function OnSlideDown(btn, value)

end

function BuyCancel()
    CheckBuyNumView:setHide(true)
end


function OnNewItemClick(btn)
    local index = tonumber(btn:getTag())

    local shopItem = NewItemsUI[index].data

    XCLOG("OnNewItemClick  index : " .. index)
    if (index == 1) then
        XCLOG("sendBuiltInStatEvent(701) ")
        sendBuiltInStatEvent(701)
    elseif (index == 2) then
        XCLOG("sendBuiltInStatEvent(702) ")
        sendBuiltInStatEvent(702)
    elseif (index == 3) then
        XCLOG("sendBuiltInStatEvent(703) ")
        sendBuiltInStatEvent(703)
    end

    if (shopItem.tabId == SHOP_TAB_ITEM) then
        PagesView:jumpToPage(ItemPageId)
        FirstKey = shopItem.archiveId

    elseif (shopItem.tabId == SHOP_TAB_GIFT) then
        FirstKey = shopItem.archiveId
        PagesView:jumpToPage(GiftPageId)

    elseif (shopItem.tabId == SHOP_TAB_DAILY_BUY) then
        FirstKey = shopItem.archiveId
        PagesView:jumpToPage(DailyBuyPageId)

    end

    OnItemClicked()

end


function ShowFirstItem(id)
    local json = DataCenterGetUserArchiveObjectString("item_shop&&" .. id)
    if (json == nil) then
        return
    end
    local shopItem = json4lua_decode( json )

    if (shopItem.tabId == SHOP_TAB_ITEM) then
        PagesView:setCurrentPage(ItemPageId)

    elseif (shopItem.tabId == SHOP_TAB_GIFT) then
        PagesView:setCurrentPage(GiftPageId)

    elseif (shopItem.tabId == SHOP_TAB_DAILY_BUY) then
        PagesView:setCurrentPage(DailyBuyPageId)

    end

    FirstKey = shopItem.id
    OnItemClicked()
end



function GetDailyCanBuyNum(shopItem)
    local buyedCount = 0
    if (DailyBuyedItemsData[tostring(shopItem.id)] ~= nil) then
        buyedCount = DailyBuyedItemsData[tostring(shopItem.id)]
    end

    local itemCount = shopItem.buyLimit - buyedCount

    return itemCount
end



function GetCanBuyNum(shopItem)
    local buyedCount = 0
    if (BuyedItemsData[tostring(shopItem.id)] ~= nil) then
        buyedCount = BuyedItemsData[tostring(shopItem.id)]
    end

    local itemCount = shopItem.buyLimit - buyedCount

    return itemCount
end

function GetGroupCanBuyNum( shopItem )
    local buyedCount = 0
    if (GroupBuyedItemsData[tostring(shopItem.id)] ~= nil) then
        buyedCount = GroupBuyedItemsData[tostring(shopItem.id)]
    end

    local itemCount = shopItem.buyLimit - buyedCount

    return itemCount
end


function ItemIconShow()
  --  EquipBtn:setHide(false)

    if (IconPlayFlag == true) then
        return
    end

    if (#IconArr < 1) then return end

    IconPlayFlag = true

    for i=1, #IconArr do
        ItemIconPlayShow(nil, nil, i)
    end

end


function ItemIconHide(stopFlag)
  --  EquipBtn:setHide(true)
    if (stopFlag == true) then
        IconPlayFlag = false
    end

end

function ItemIconPlayShow(a1, a2, ud)


    if (IconPlayFlag == false) then return end

    IconArr[ud]:setAlphaTrans(255, 30, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEIN, 1, 0, "", "", "ItemIconPlayHide", ud)
end

function ItemIconPlayHide(a1, a2, ud)
    if (IconPlayFlag == false) then return end

    IconArr[ud]:setAlphaTrans(30, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "", "ItemIconPlayShow", ud)
end





function SetEquipValue(label, type, value, returnFlag)
    local text = GetAttribAllInfo(type, value)

--[[

    local text = nil
    if(type == TypeCritDamage) then
        text = GetInfoType(type) .. " +" .. value .. "%"
    else
        text = GetInfoType(type) .. " +" .. value
    end
]]


    if (returnFlag == true or label == nil) then
        return text
    else
        label:setText(text)
    end
end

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
        bagEquipments ={}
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

function CleanBottom()

    BottomItemName:setText("")
    -- BottomItemLevel:setText("")
    -- BottomItemCount:setText("")
    -- BottomItemPrice:setText("")
    BottomItemImg:setImage( "")
    BottomItemInfo:rtClear()
    BottomItemUsage:setText("")
    BottomBoxRewardsContainer:deleteAllSubView()


    BottomItemPanel:setHide(false)
    BottomEquipPanel:setHide(true)

    ItemSelectView:setHide(true)
    GiftSelectView:setHide(true)
    BuyBtnView:setEnable(false)
    BuyBtnView:enableBrightnessDecay(0.4)
end

function gotoBag()
    CheckBuyNumView:setHide(true)

    LastWindowName = "BagWindow"
    OnGoBackButtonPressed()
end

function GetItemBaseDataByKey(key)
    XCLOG("GetItemBaseDataByKey  key ~~~~ " .. key)

    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode( jsonStr )
end

function GetItemShopDataByKey(key)
    XCLOG(" GetItemShopDataByKey key ~~~~ " .. key)

    local itemData = GetDataFromDataCenterByKey("item_shop&&" .. key)
    if itemData == nil then
        itemData = GetDataFromDataCenterByKey("UserArchive&&item_shop2&&" .. key)
    end
    return itemData
end


function GetItemEquipmentDataByKey(key)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_equipment&&" .. key)
    return json4lua_decode( jsonStr )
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


function OnGoToBagButtonPressed()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BagWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function GoToMaxNum()

    UpdateSpeedValue(SlideStripMaxX)
end


function RefreshShop()

    MainWindow:setEnable(false)

    CheckBuyNumView:setHide(true)

    LastSelectView = nil

    AllNeedRefreshTime = nil
    AllNeedRefreshTime = {}
    PromotionItems = nil
    PromotionItems = {}


    AddItemsToList(SHOP_TAB_GROUP_BUY)

    AddItemsToList(SHOP_TAB_DAILY_BUY)

    AddItemsToList(SHOP_TAB_ITEM)

    AddItemsToList(SHOP_TAB_GIFT)

    FirstKey = CurItemKey
    if (SelectNormalFlag == true) then
        --没有团购时
        OnItemClicked() 
    else
        --有团购时
        OnGroupBuyClicked()
    end

    MainWindow:setEnable(true)

end


PromotionItems = {}
--获得世纪价格
function GetItemRealPrice(shopItem)

    local tmpData = PromotionItems[tostring(shopItem.itemType)]
    if (tmpData ~= nil and tmpData[tostring(shopItem.id)] ~= nil) then
        return tmpData[tostring(shopItem.id)]
    end

    return shopItem.price
end

--统计用
function SendStatEvent()

    local curPageID = PagesView:getCurrentPageID()
    XCLOG("curPageID : " .. tostring(curPageID))

    if (curPageID == 1) then
        XCLOG("sendBuiltInStatEvent(704)")
        sendBuiltInStatEvent(704)

    elseif (curPageID == 2) then
        XCLOG("sendBuiltInStatEvent(705)")
        sendBuiltInStatEvent(705)

    elseif (curPageID == 3) then
        XCLOG("sendBuiltInStatEvent(706)")
        sendBuiltInStatEvent(706)
    end

end


--初始化本地数据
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

--存储到本地数据
function InitSavedUnlockNum(  )

    local groupBuyData = OldSaveData.groupBuyData
    if (groupBuyData == nil) then
        groupBuyData = {}
    end

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    if (groupBuyData[hashKey] == nil) then
        groupBuyData[hashKey] = {}
    end

    if (groupBuyData[hashKey].startTime ~= tonumber(GroupBuyData.startTime)) then
        groupBuyData[hashKey].unlockNum = 0
    end

    OldSaveData.groupBuyData = groupBuyData

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end

--是否看过
function IsLook(startTime)
    
    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    local groupBuyData = OldSaveData.groupBuyData

    if (groupBuyData ~= nil and groupBuyData[hashKey] ~= nil) then

        local tmpData = groupBuyData[hashKey]
        if (tmpData.startTime == tonumber(startTime)) then
            return true
        end
    end

    return false
end

--显示红点
function ShowRedPoint(num)
    if (num == nil) then
        num = 1
    end

    local bos = ByteArrayOutputStream()
    bos:writeInt( num )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SHOP_RED_POINT, bis, "Dock", true )
end

--隐藏红点
function HideRedPoint(  )
    local bos = ByteArrayOutputStream()
    bos:writeInt( 0 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SHOP_RED_POINT, bis, "Dock", true )

    if (GroupBuyFlag == true) then

        SaveRedPointByStartTime(GroupBuyData.startTime)
    end
end

--保存红点时间到本地数据中
function SaveRedPointByStartTime(value)

    local groupBuyData = OldSaveData.groupBuyData
    if (groupBuyData == nil) then
        groupBuyData = {}
    end

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    if (groupBuyData[hashKey] == nil) then
        groupBuyData[hashKey] = {}
    end

    groupBuyData[hashKey].startTime = tonumber(value)
    groupBuyData[hashKey].unlockNum = GetCurUnlockNum()

    OldSaveData.groupBuyData = groupBuyData

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()

end

--判断是否为团购解锁物品
function CheckGroupBuyLockItem( data )
    local lockFlag = false
    local hasUnlockNum = 0
    local curUnlockNum = data.unlockNum - CurGroupBuyRoleNum
    if (curUnlockNum > 0) then
        lockFlag = true
    end

    return lockFlag
end


--获得新物品 需要解锁人数
function GetNewUnlockNum(  )

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    local groupBuyData = OldSaveData.groupBuyData

    local savedUnlockNum = 0
    if (groupBuyData ~= nil and groupBuyData[hashKey] ~= nil) then

        local tmpData = groupBuyData[hashKey]
        savedUnlockNum = tmpData.unlockNum
    end

    local newUnlockNum = GetCurUnlockNum() - savedUnlockNum

    return newUnlockNum
end

--获得当前物品  需要解锁人数
function GetCurUnlockNum(  )
    local curUnlockNum = 0

    XCLOG("GetCurUnlockNum   ShopGroupBuy  : " .. tostring(json4lua_encode(ShopGroupBuy)))
    for key, value in pairs(ShopGroupBuy) do

        if (value.unlockNum ~= 0 and value.unlockNum < CurGroupBuyRoleNum) then
            curUnlockNum = curUnlockNum + 1
        end
    end

    return curUnlockNum

end

--获得shop_item
function GetCurSelectShopItem( shopKey )
    local key = CurItemKey
    if (shopKey ~= nil) then
        key = shopKey
    end

    local shopItem = nil
    if (SelectNormalFlag == true) then
        shopItem = AllShopData[key]
    else
        shopItem = AllGroupBuyData[key]
    end

    return shopItem
end


--刷新当前团购各商品人数
function RefreshCurGroupBuyRoleNum( )
    if (GroupBuyFlag ~= true) then
        return
    end


    local DataTable = {}
    DataTable[1] = "Activity.getBuyAcitivyPoint"
    DataTable[2] = {GroupBuyData.id}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetBuyAcitivyPointEnd", 1)

end


--刷新当前团购各商品人数 接口回调
function GetBuyAcitivyPointEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetBuyAcitivyPointEnd  str : " .. str )
    if (ec == 0) then

        local tmpTable = json4lua_decode(str)

        SetCurGroupBuyRoleNum(tonumber(tmpTable.buyNum))

    end

end

--设置各团购人数
function SetCurGroupBuyRoleNum( buyNum )

    CurGroupBuyRoleNum = buyNum
    GroupBuyData.buyNum = buyNum
    CurGroupBuyRoleLabel:setText(CurGroupBuyRoleNum)

    RefreshGroupBuyLockItem()

end

--刷新锁定的团购商品
function RefreshGroupBuyLockItem(  )

    tmpTable = {}
    for key, value in pairs(GroupBuyLockView) do
        if (value.data.unlockNum ~= nil and value.data.unlockNum <= CurGroupBuyRoleNum) then

            local baseview = value.baseview
            local data = value.data

            baseview:deleteAllSubView()
            AddOneItem(0,0,ItemWidth,ItemHeight, tostring(data.archiveId), 0, data, SHOP_TAB_GROUP_BUY, baseview)

            tmpTable[key] = 1
        end
    end

    for key, value in pairs(tmpTable) do

        GroupBuyData[key] = nil
    end

end

--上一页
function OnLeftBtnClicked()
   PagesView:gotoPrevPage()
end

--下一页
function OnRightBtnClicked()
    PagesView:gotoNextPage()
end


--返回
function OnGoBackButtonPressed()
    --  if( LastWindowName == nil ) then
        LastWindowName = "FairyLand"
    --  end
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


-- *************************************************
-- onEvent Functions
-- *************************************************































