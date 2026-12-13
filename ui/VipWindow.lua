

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

WantOpenWindowName = nil
ListData = nil
VipStripOldW = 338
VipStripCurW = 0

CurVipLevel = 0
CurVipPoint = 0
UpgradeNeedXp = 0
CurChannel = ""


--变绿的描述
ColorFontArr = {}
ColorFontArr["1-2"] = FONT_COLOR_GREEN
ColorFontArr["4-2"] = FONT_COLOR_GREEN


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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

    -- StoneTimerEnableTimer(ActionMainTimer)
    InitButtonTimer()

end

function onHide()
    -- StoneTimerDisableTimer(ActionMainTimer)
end

function onLoad()
	GeneralInitialization()
    -- ActionParserInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    VipPagesView = MainWindow_RightPart_VipPagesView

    VipStrip = MainWindow_RightPart_VipStrip
    LeftVipIconView = MainWindow_RightPart_LeftVipView
    RightVipIconView = MainWindow_RightPart_RightVipView
    VipPointLabel = MainWindow_RightPart_VipPointLabel
    VipInfoLabel = MainWindow_RightPart_VipInfoLabel

    ScrollUpButton = MainWindow_RightPart_ScrollUpButton
    ScrollDownButton = MainWindow_RightPart_ScrollDownButton
    ScrollUpBtnTable = {MainWindow_RightPart_ScrollUpButton_UpButton1,MainWindow_RightPart_ScrollUpButton_UpButton2,MainWindow_RightPart_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {MainWindow_RightPart_ScrollDownButton_DownButton1,MainWindow_RightPart_ScrollDownButton_DownButton2,MainWindow_RightPart_ScrollDownButton_DownButton3}



    CurChannel = getConfig("channel")
    PagesView = AddPagesView(VipPagesView, "pagesView", 0, 0, 640, 534, false, false, kPagesViewLayoutFlat)
    InitMaxVipLevel()
    CreateVipView()

    InitXmlAllText()
    TimerInitialization()

end
MaxVipLevel = 0
function InitMaxVipLevel()
    local VipTableStr = DataCenterGetUserArchiveObjectString("user_vip")
    XCLOG("ON SHOW VipTableStr " .. VipTableStr)
    local VipTable = json4lua_decode(VipTableStr)
    local VipCont = 0
    for k,v in pairs(VipTable) do
        if tonumber(k) > MaxVipLevel then
            VipCont = VipCont + 1
        end
    end
    MaxVipLevel = VipCont
    XCLOG("ON SHOW MaxVipLevel " .. MaxVipLevel)
end
function InitXmlAllText(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_VipWindow&&title"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_RECORD_LAST_WINDOW then
        local windowName = is:readUTF8()
        if(windowName == "RechargeWindow") then
            return
        end
        LastWindowName = windowName

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( LastWindowName )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_2, bis, "RechargeWindow")

    elseif msgid == EVENT_RECORD_LAST_WINDOW_2 then
        local windowName = is:readUTF8()
        LastWindowName = windowName
    end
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
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )

    if (WantOpenWindowName == nil) then
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
        return
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


function InitData()
    InitBuyedItemsData()
end


--初始化 买了的vip礼包
function InitBuyedItemsData()

    local userItemShop = GetDataCenterInfoTool("UserArchive&&item_shop")
    if (userItemShop ~= nil and userItemShop.buyedItems ~= nil) then
        BuyedItemsData = userItemShop.buyedItems
    end

    if (BuyedItemsData == nil) then
        BuyedItemsData = {}
    end

end


--初始化view
function InitView()
    UpdateVipInfo()
    UpdateVipBoxInfo()
end


function CreateVipView()

    PagesID = {}
    VipInfoArr = {}
    VipStripArr = {}
    VipPointArr = {}
    VipLeftIconArr = {}
    VipRightIconArr = {}
    PromotionPriceViewArr = {}
    NormalPriceViewArr = {}
    BoxIds = {}
    BuyBoxBtns = {}

    
    if CurChannel == CHANNEL_ANDROID_SF or CurChannel == CHANNEL_ANDROID_SF2 or CurChannel == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        if CurChannel == CHANNEL_ANDROID_SF_185 or CurChannel == CHANNEL_IOS_SF_185 or CurChannel == CHANNEL_ANDROID_PYW then
            for i=7, MaxVipLevel do
                CreateOnePageView(i)
            end
        else
            for i=4, MaxVipLevel do
                CreateOnePageView(i)
            end
        end
    else
        for i=1, MaxVipLevel do
            CreateOnePageView(i)
        end
    end

end




AllPagesID = {}
--添加一个page
function CreateOnePageView(page)

    local tag = "vipView" .. page
    local pageId = PagesView:addPage(tag, 640, 534)
    AllPagesID[page] = pageId

    local baseview = PagesView:getPageView(pageId)

    local infoFontColor = "fffffb26"
    local FONT_TYPE = "Default-20"
    local FONT_COLOR = "ffffffff"

    local TITLE_FONT_TYPE = "Default-30"


    table.insert(PagesID, pageId)


    AddLabelView(baseview, "VIPLevelInfo", 154, 17, 160, 33, AlignLeft, TITLE_FONT_TYPE, 30, FONT_COLOR_YELLOW, false, GetMultiLang2("ml_VipWindow&&vipTitleInfo", 1, page))

    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    XCLOG("=======================")
    local color = FONT_COLOR_WHITE
    local len = 10 

    local tmpVipDesc = nil
    local vipXP      = 0
    local moneyUnit  = ""
    local proportion = 10
    if CurChannel == CHANNEL_APP_TW or CurChannel == CHANNEL_ANDROID_TW or CurChannel == CHANNEL_ANDROID_JODO_TW or CurChannel == CHANNEL_ANDROID_58PAY or CurChannel == CHANNEL_ANDROID_TWLZ or CurChannel == CHANNEL_ANDROID_IPART_TW or CurChannel == CHANNEL_ANDROID_COOINS_TW then
        proportion   = GetGlobalSettingsValueByKey("tw_Proportion")
    elseif CurChannel == CHANNEL_APP_THAI or CurChannel == CHANNEL_ANDROID_THAI then
        proportion   = GetGlobalSettingsValueByKey("thai_Proportion") 
    elseif CurChannel == CHANNEL_APP_SGMY or CurChannel == CHANNEL_ANDROID_SGMY or CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN 
        or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_WIN_PHONE_8_TW or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel == CHANNEL_WIN_PHONE_8_AU or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS then
        proportion   = GetGlobalSettingsValueByKey("us_Proportion")
    elseif IsYNPlatformChannel() or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
        -- proportion   = GetGlobalSettingsValueByKey("yn_Proportion1")
        proportion   = 1
    elseif CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
        proportion   = GetGlobalSettingsValueByKey("mm_Proportion")
    elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
        proportion   = 1
    else
        proportion   = GetGlobalSettingsValueByKey("rmb_Proportion")
    end

    if IsYNPlatformChannel() then
        -- moneyUnit    = GetMultiLang("ml_GeneralLang&&yuanbao")
        moneyUnit    = ""
    elseif CurChannel == CHANNEL_WIN_PHONE_8_YN2 or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
        moneyUnit    = GetMultiLang("ml_GeneralLang&&yuanbao")
    elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
        moneyUnit    = "元寶"
    else
        moneyUnit    = GetMultiLang("ml_GeneralLang&&money_unit")
    end
    
    local vipDesc = nil
    if IsYNPlatformChannel() or
        CurChannel == CHANNEL_WIN_PHONE_8_YN2 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_CN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 then
        vipDesc = "vipDesc_yn"
    elseif CurChannel == CHANNEL_ANDROID_SF or CurChannel == CHANNEL_ANDROID_SF2 or CurChannel == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        if CurChannel == CHANNEL_ANDROID_SF_185 or CurChannel == CHANNEL_IOS_SF_185 or CurChannel == CHANNEL_ANDROID_PYW then 
            vipDesc = "vipDesc_185sf"
        else
            vipDesc = "vipDesc_sf"
        end
    else
        vipDesc = "vipDesc"
    end

    for i=1, len do
        if page > 1 and i == 1 then
            if CurChannel == CHANNEL_IOS_KOREA or CurChannel == CHANNEL_ANDROID_KOREA or CurChannel == CHANNEL_ANDROID_NSTORE_KOREA or CurChannel == CHANNEL_ANDROID_GOOGLE_KOREA then
                vipXP      = DataCenterGetUserArchiveObjectString("user_vip&&" .. page .. "&&xp")
                tmpVipDesc = GetMultiLang("ml_VipDesc&&" .. "vipDescWeiXin" .. page .. "-" .. i)
                XCLOG("tmpVipDesc .. " .. tmpVipDesc)
            else
                vipXP      = DataCenterGetUserArchiveObjectString("user_vip&&" .. page .. "&&xp")
                tmpVipDesc = GetMultiLang2("ml_VipDesc&&" .. vipDesc .. page .. "-" .. i, 2, math.ceil( vipXP/proportion ), moneyUnit)
                XCLOG(" tmpVipDesc >>>>A  key is[" .. "ml_VipDesc&&" .. vipDesc .. page .. "-" .. i .. "] value is [".. tostring(tmpVipDesc) .. "]")
            end
        else
            tmpVipDesc = GetMultiLang("ml_VipDesc&&" .. vipDesc .. page .. "-" .. i)
            XCLOG(" tmpVipDesc >>>>B  key is [" .. "ml_VipDesc&&" .. vipDesc .. page .. "-" .. i .. "] value is [" .. tostring(tmpVipDesc) .. "]")
        end
        
        if (tmpVipDesc ~= nil) then

            if (ColorFontArr[tostring(page) .. "-" .. i] ~= nil) then
                color = ColorFontArr[tostring(page) .. "-" .. i]
            else
                color = FONT_COLOR_WHITE
            end
            XCLOG(" i >>>>  " .. i)
            AddLabelView(baseview, "VIPInfo1", 40, 25 + i*30, 390, 33, AlignLeft, FONT_TYPE, 20, color, false, tmpVipDesc)
            XCLOG(" i  end >>>>  " .. i .. tmpVipDesc)

        end
    end

    AddLabelView(baseview, "VIPLevelInfo", 180, 365, 160, 33, AlignLeft, TITLE_FONT_TYPE, 30, FONT_COLOR_YELLOW, false, GetMultiLang2("ml_VipWindow&&vipBox", 1, page))

    BoxIds[page] = GetDataCenterInfoTool("user_vip", page .. "&&vipBoxId")
    local boxItems = GetDataCenterInfoTool("item_box", BoxIds[page] .. "&&items")

    local arr = ChangeArrData(boxItems)
    XCLOG("baseview:getWidth()" .. baseview:getWidth())
    local totalW = 512
    local len = #arr
    local offX = (totalW - (len+1)*90) / 2

    offX = offX - 20

    for i=1, len do

        AddOneBoxItem(offX + (i-1)*90, 400, baseview, arr[i])
        local tipBtn = AddButtonView( baseview, arr[i].id, offX + (i-1)*90, 400, 85, 85, "OnRewardClick",nil ,nil, nil, nil, nil, nil, nil, 1)
        tipBtn:setDefaultClick(false)
    end


    AddImageView(baseview, "yuanbao", offX + (len+1)*90 + 21, 415,  22,  22, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
    AddImageView(baseview, "yuanbao", offX + (len+1)*90 + 10, 450,  22,  22, false, false, false, "png/item/resource/Yuan_bao_01_small.png")

    PromotionPriceViewArr[page] = AddPromotionPrice(offX + len*90, 400, baseview)
    NormalPriceViewArr[page] = AddNormalPrice(offX + len*90, 400, baseview)



    BuyBoxBtns[page] = AddView( baseview, "itembaseview",  107,  490,  297,  72, false, false )
    AddButtonView( BuyBoxBtns[page], page, 0, 0,  297, 72, "BuyVioBox", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_VipWindow&&toBuy"), "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png", 0)

end

--添加一个礼包物品
function AddOneBoxItem(itemX, itemY, parentView, itemData)

    local baseview = AddView( parentView, "itembaseview",  itemX,  itemY,  85,  85, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  85,  85, false, false, false, "png/ui/frames/item_bg.png")

    local itemUrl = GetItemImageByID(itemData.id)
    local itemImg = AddImageView(baseview, "item", 6, 7,  74,  74, false, false, false, itemUrl, true)

    local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "x"..itemData.value)

end

--设定促销价
function AddPromotionPrice(itemX, itemY, parentView)
    local baseview = AddView( parentView, "itembaseview",  itemX,  itemY,  85,  85, false, false )
    local oldPriceLabel = AddLabelView( baseview, "numberLabel1", 0, 15, 85, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_VipWindow&&oldPrice"))
    local newPriceLabel = AddLabelView( baseview, "numberLabel2", 0, 50, 85, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_VipWindow&&curPirce"))

    AddImageView(baseview, "redLine", 0, 25, 135, 4, false, false, false, "png/ui/windows/ShopWindow/red_line.png")

    local data = {}
    data.baseview = baseview
    data.oldPriceLabel = oldPriceLabel
    data.newPriceLabel = newPriceLabel

    return data

end


--设定原价
function AddNormalPrice(itemX, itemY, parentView)

    local baseview = AddView( parentView, "itembaseview",  itemX,  itemY,  85,  85, false, false )
    local oldPriceLabel = AddLabelView( baseview, "numberLabel1", 0, 0, 85, 85, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_VipWindow&&oldPrice"))

    local data = {}
    data.baseview = baseview
    data.oldPriceLabel = oldPriceLabel

    return data
end


--点击购买 前往商城
function BuyVioBox(btn)

    local tag = btn:getTag()
    local boxId = BoxIds[tonumber(tag)]


    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(boxId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow", true)

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "ShopWindow" )
    bos1:writeBool( true )
    bos1:writeBool( true )
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end


--改称数组格式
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

function SortItemFunc(a, b)
    return a.id < b.id
end


--更新vip信息
function UpdateVipInfo()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    CurVipPoint = tonumber(json)
    CurVipLevel = DataCenterVipExp2Level(CurVipPoint)
    UpgradeNeedXp = DataCenterGetUserArchiveObjectString("user_vip&&" .. CurVipLevel+1 .. "&&xp")
    if (UpgradeNeedXp == nil) then
        UpgradeNeedXp = DataCenterGetUserArchiveObjectString("user_vip&&" .. CurVipLevel .. "&&xp")
    end
    if (UpgradeNeedXp ~= nil) then
        UpgradeNeedXp = json4lua_decode(UpgradeNeedXp)
    end

    local oldLevel = 0
    if (CurVipLevel > 1) then
        oldLevel = CurVipLevel - 1
    else
        oldLevel = 1
    end

    local oldXp = tostring( DataCenterGetUserArchiveObjectString("user_vip&&" .. oldLevel .. "&&xp") )
    VipStripCurW = (CurVipPoint - oldXp) / (UpgradeNeedXp - oldXp) * VipStripOldW
    if (VipStripCurW > VipStripOldW) then
        VipStripCurW = VipStripOldW
    end

    -- 更新 playerVipInfo 文本
    if (CurVipLevel >= MaxVipLevel) then
        if CurChannel == CHANNEL_ANDROID_SF_185 or CurChannel == CHANNEL_IOS_SF_185 or CurChannel == CHANNEL_ANDROID_PYW then
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax2"))
        elseif CurChannel == CHANNEL_ANDROID_CN_BTJHQYZ or CurChannel == CHANNEL_APPSTORE_CN_BTJHQYZ then
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&titleMaxVip", 1, MaxVipLevel))
        -- ChrisHoo for QINIANBT
        elseif CurChannel == CHANNEL_APPSTORE_CN_QINIANBT or CurChannel == CHANNEL_ANDROID_CN_QINIANBT then
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax18"))
        -- ChrisHoo for QINIANBT
        else
            VipInfoLabel:setText(GetMultiLang("ml_RechargeWindow&&titleMax"))
        end
    else
        local subChannelID = ""
        if GetSubChannelID ~= nil then
            subChannelID = GetSubChannelID()
        end
        local proportion = 10
        XCLOG("CurChannel .... " .. CurChannel)
        if CurChannel == CHANNEL_APP_TW or CurChannel == CHANNEL_ANDROID_TW or CurChannel == CHANNEL_ANDROID_JODO_TW or CurChannel == CHANNEL_ANDROID_58PAY or CurChannel == CHANNEL_ANDROID_TWLZ or CurChannel == CHANNEL_ANDROID_IPART_TW or CurChannel == CHANNEL_ANDROID_COOINS_TW then
            proportion   = GetGlobalSettingsValueByKey("tw_Proportion")
        elseif CurChannel == CHANNEL_APP_THAI or CurChannel == CHANNEL_ANDROID_THAI then
            proportion   = GetGlobalSettingsValueByKey("thai_Proportion")
        elseif CurChannel == CHANNEL_APP_SGMY or CurChannel == CHANNEL_ANDROID_SGMY or CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_APPSTORE_EN 
            or CurChannel == CHANNEL_WIN_PHONE_8_TW or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel == CHANNEL_WIN_PHONE_8_AU or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS then
            proportion   = GetGlobalSettingsValueByKey("us_Proportion")
        elseif IsYNPlatformChannel() or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
            -- proportion   = GetGlobalSettingsValueByKey("yn_Proportion1")
            proportion   = 1
        elseif CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
            proportion   = GetGlobalSettingsValueByKey("mm_Proportion")
        elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
            proportion   = 1
        else
            proportion   = GetGlobalSettingsValueByKey("rmb_Proportion")
        end

        XCLOG("proportion ........ " .. proportion)
        local moneyUnit  = ""
        if IsYNPlatformChannel() then
            -- moneyUnit    = GetMultiLang("ml_GeneralLang&&yuanbao")
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&vip_hint", 3, CurVipLevel, (UpgradeNeedXp - CurVipPoint), CurVipLevel + 1))
        elseif CurChannel == CHANNEL_ANDROID_NSTORE_KOREA or CurChannel == CHANNEL_ANDROID_GOOGLE_KOREA or CurChannel == CHANNEL_ANDROID_KOREA or CurChannel == CHANNEL_IOS_KOREA  then
            VipInfoLabel:setText("1원보=VIP경험치1 과 같습니다")
        -- elseif CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 then
        --     moneyUnit    = "Gold"
        --     VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&title", 4, CurVipLevel, math.ceil( (UpgradeNeedXp - CurVipPoint)/proportion ), moneyUnit, CurVipLevel + 1))
        else
            if CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 then
                moneyUnit    = "Gold"
            elseif CurChannel == CHANNEL_ANDROID_CN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
                moneyUnit    = "元宝"
            elseif CurChannel == CHANNEL_ANDROID_TW_JWDZS or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
                moneyUnit    = "元寶"
            else
                moneyUnit    = GetMultiLang("ml_GeneralLang&&money_unit")
            end
            VipInfoLabel:setText(GetMultiLang2("ml_RechargeWindow&&title", 4, CurVipLevel, math.ceil( (UpgradeNeedXp - CurVipPoint)/proportion ), moneyUnit, CurVipLevel + 1))
        end

    end

    -- 更新vip经验条长度
    VipStrip:setSize(VipStripCurW, VipStrip:getHeight())


    -- 更新vip经验值
    VipPointLabel:setText(tostring(CurVipPoint) .. "/" .. tostring(UpgradeNeedXp))


    -- 更新vip等级图标、下一级图标
    LeftVipIconView:deleteAllSubView()
    AddImageView( LeftVipIconView, "icon", 0, 0, 75, 20, false, false, false, "png/ui/words/word_vip_" .. CurVipLevel .. ".png")

    RightVipIconView:deleteAllSubView()
    AddImageView( RightVipIconView, "icon", 0, 0, 75, 20, false, false, false, "png/ui/words/word_vip_" .. (CurVipLevel+1) .. ".png" )


    PagesView:setCurrentPage(AllPagesID[CurVipLevel])

end


--更新礼包信息
function UpdateVipBoxInfo()

    local curServerTime = DataCenterGetServerTime()

    local boxId = nil
    local data = nil
    local num = 1
    if CurChannel == CHANNEL_ANDROID_SF or CurChannel == CHANNEL_ANDROID_SF2 or CurChannel == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() then
        if CurChannel == CHANNEL_ANDROID_SF_185 or CurChannel == CHANNEL_IOS_SF_185 or CurChannel == CHANNEL_ANDROID_PYW then
            num = 7
        else
            num = 4
        end
    end
    for i=num, MaxVipLevel do
        XCLOG("dddddddddddd" .. i)
        boxId = BoxIds[i]
        XCLOG("dddddddddddd boxId:" .. boxId)
        data = GetDataCenterInfoTool("item_shop", boxId)
        XCLOG("dddddddddddsssssddddd" .. i)
        if (i > CurVipLevel) then

            BuyBoxBtns[i]:enableBrightnessDecay(0.4)
            BuyBoxBtns[i]:setEnable(false)
        else

            BuyBoxBtns[i]:enableBrightnessDecay(1)
            BuyBoxBtns[i]:setEnable(true)
        end

        if (GetCanBuyNum(data) > 0) then
            BuyBoxBtns[i]:setHide(false)
        else
            BuyBoxBtns[i]:setHide(true)
        end


        if (data.promotionPrice ~= nil and data.promotionPrice ~= -1) then

            local promotionFlag = false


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


            if (promotionFlag == true) then


                PromotionPriceViewArr[i].baseview:setHide(false)
                PromotionPriceViewArr[i].oldPriceLabel:setText(GetMultiLang("ml_VipWindow&&oldPrice") .. data.price)
                PromotionPriceViewArr[i].newPriceLabel:setText(GetMultiLang("ml_VipWindow&&curPirce") .. data.promotionPrice)

                NormalPriceViewArr[i].baseview:setHide(true)

            else

                PromotionPriceViewArr[i].baseview:setHide(true)

                NormalPriceViewArr[i].baseview:setHide(false)
                NormalPriceViewArr[i].oldPriceLabel:setText(GetMultiLang("ml_VipWindow&&price") .. data.price)

            end

        end

    end

end


--获取可购买数量
function GetCanBuyNum(shopItem)
    local buyedCount = 0
    if (BuyedItemsData[tostring(shopItem.id)] ~= nil) then
        buyedCount = BuyedItemsData[tostring(shopItem.id)]
    end

    local itemCount = shopItem.buyLimit - buyedCount

    return itemCount
end


--去充值
function OnTopUpBtnClicked()

    WantOpenWindowName = "RechargeWindow"
    AnimationOnHide()
end

--上一页
function OnLeftBtnClicked()
   PagesView:gotoPrevPage()
end

--下一页
function OnRightBtnClicked()
    PagesView:gotoNextPage()
end


--点击礼包奖品图标 显示tip
function OnRewardClick(btn)
    XCLOG(" in  OnRewardClick ")

    local key = tostring( btn:getTag() )
    local data = GetDataCenterInfoTool("item_base", key)
    XCLOG("data:"..json4lua_encode(data))

    ShowToolTip(MainWindow, btn, GetItemImageByID(data.id), data.name, data.desc1,nil,nil,nil,key)

end




--返回
function OnGoBackButtonPressed()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end

-- *************************************************
-- onEvent Functions
-- *************************************************

































