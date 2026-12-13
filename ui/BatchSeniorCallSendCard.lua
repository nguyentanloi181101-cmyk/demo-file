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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
ActivityID = nil
ActivityConfigData = nil
PayData = nil
HighProResID = "xinyuebuqun4"
RenderScale_type2 = 0.54
IsFree = false
PriceHasRendered = false
SeniorCallCost = 0
StartCallTime = 8
CurChannel          = ""

FONT_TYPE = "Default-22"
FONT_SIZE = 22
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
ProgressData = {} -- 已经充值的数据


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    sendEvent(EVENT_SHOW_DOCK, nil, "UIMainFrame", true)
    sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame" , true)
    ConfigUserCardInfo()
    GetPayActivityData()
  	InitHeroTable()
    ConfigPlayerInfo()
    
    -- GeneralInitialization()
end

function onHide()
    
end

function onLoad()
	
end

function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    end
end
CurrDay = 0
rewardsData = {}
CurrDayCallNum = 0
function InitActivityView()
	XCLOG("OK SHOW InitActivityView ContinuousLoginActivityWindow.lua")
	RewardsButtons = {}
    ListPositionY = 0

    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    XCLOG("OK SHOW activityConfigJson" .. activityConfigJson)
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        XCLOG("ActivityID: " .. ActivityID)
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
    XCLOG("OK SHOW ActivityConfigData" .. json4lua_encode(ActivityConfigData))
    local currTime = DataCenterGetServerTime()/1
    local currDay0Time = tostring(getCustomizedDayStartTimeStampUTC8(currTime))
    local Activity0startTime =  getCustomizedDayStartTimeStampUTC8(ActivityConfigData.startTime)
    CurrDay =math.floor((currDay0Time - Activity0startTime) / 24/3600) + 1
    if CurrDay == 0 then
        CurrDay = 1
    end
    local XXXXX = "OK SHOW THIS IS DAYS " ..currDay0Time - Activity0startTime .. "  " .. CurrDay .. "  " .. currDay0Time .. "  " .. Activity0startTime 
    XCLOG("OK SHOW THIS IS DAYS " ..currDay0Time - Activity0startTime .. "  " .. CurrDay .. "  " .. currDay0Time .. "  " .. Activity0startTime )
	for i, currentItems in ipairs(ActivityConfigData.rewards) do
        if currentItems.day == CurrDay then
        	rewardsData = currentItems
            break
        end
    end

    GeneralInitialization(rewardsData)
    
    XCLOG("ProgressData.sums " .. currDay0Time .. "  " .. json4lua_encode(ProgressData))
    if ProgressData.sums[""..currDay0Time] == nil then
        CurrDayCallNum = 0 
    else
        CurrDayCallNum = ProgressData.sums[""..currDay0Time]
    end
    MainWindow_RightPart_Title:setText(ActivityConfigData.title)
    MainWindow_RightPart_CallHeroInfo:setText(GetMultiLang2("ml_VipWeeklyGifts&&TodayTenCallCardNum", 1, CurrDayCallNum))
    MainWindow_RightPart_RuleInfo:rtClear()
    -- local year, mon, day, hour, min, sec = DataCenterGetBrokenDownServerTime()
    -- XCLOG("ok Curr Time is "..day.."  "..hour.." : "..min)
    MainWindow_RightPart_RuleInfo:rtAppendText( ActivityConfigData.content, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
    MainWindow_RightPart_ActivityInfo:rtClear()
    if rewardsData.num == nil then
        rewardsData.num = 0
    end
    MainWindow_RightPart_ActivityInfo:rtAppendText("\t\t"..GetMultiLang2("ml_VipWeeklyGifts&&CallNumSendCard" , 1, rewardsData.num), FONT_TYPE, FONT_SIZE, "FF00A4FF", "")
    -- MainWindow_RightPart_ActivityInfo:setText("活动期间，每日进行3次十连抽即可获得下方指定武侠中的一位")
    MainWindow_RightPart_RuleInfo:rtSetCenter(true)
    MainWindow_BackButton:setText(GetMultiLang2("ml_VipWeeklyGifts&&TenCallHero"))
end
HeroItemView = nil
function GeneralInitialization(data)
    RewardListView = MainWindow_RightPart_RewardListView
    Title = MainWindow_RightPart_Title
    RewardListView:deleteAllSubView()
	RewardTable = {}
	RewardTable.id = 4501
	RewardTable.value = 20
	RewardTable.OldPrice = 20
	RewardTable.NewPrice = 20
	local Off1 = 200
	local OffX = 120
	local OffY = 0
    HeroItemView = {}
    if data == nil or data.items == nil then
        return
    end
    for i,v in ipairs(data.items) do
        HeroItemView[i] = AddOneRewardItem(OffX,0,v)
        OffX = OffX + 150
    end
	
end

--返回上一个Window
function OnGoBackButtonPressed(self)
	-- XCLOG( "Enter OnGoBackButtonPressed")
	-- sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("HomeWindow")
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
-- CanReceive  = 1
-- AgainReceive = 2
-- NotReceive = 3
function AddOneRewardItem(x,y,data)
	local itemWidth = 105
	local itemHeight = 105
    local ItemViewHeight = 400
    local HeroInfo = GetDataCenterInfoTool("card_base&&"..data)
	local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality(HeroInfo.talent)
	local baseView = AddView(RewardListView, "Reward", x, y, itemWidth, ItemViewHeight, false, false)
	AddImageView(baseView, "itemBg", 3, 3, 100, 100, false, false, false, qualityTypeBGUrl)
    AddImageView(baseView, "itemImage", 4, 4, 97, 97, false, false, false, "png/role/" .. HeroInfo.resID .. "/portrait/" .. "3.png")
    AddImageView(baseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl)
    AddImageView(baseView, "elementType", 4, 4, 17, 17, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tonumber( HeroInfo.elementAttr)] .. ".png")
    -- local bottomView = AddView(baseView, "bottomView", 0, 88, 105, 18, true, false)
    currStarX = 10
    local CurrStarLevel = HeroInfo.starLevel
    local CurrMaxStarLevel = HeroInfo.maxStarLevel
    if CurrStarLevel < 6 then
        if CurrMaxStarLevel > 5 then
        CurrMaxStarLevel  = 5
        end
        for i=1,CurrMaxStarLevel do
            if i <= HeroInfo.starLevel then
                AddImageView(baseView, "herostar", currStarX, 85, 18, 18, false, false, false,"png/ui/icons/small_star_1.png")
            else
                AddImageView(baseView, "herostar", currStarX, 85, 18, 18, false, false, false,"png/ui/icons/big_star_off.png")
            end
            currStarX = currStarX + 18
        end
    else
        CurrStarLevel = CurrStarLevel - 5
        for i=1,5 do
            if i <= CurrStarLevel then
                AddImageView(baseView, "herostar", currStarX, 79, 22, 22, false, false, false,"png/ui/icons/small_star_1.png")
            else
                AddImageView(baseView, "herostar", currStarX, 85, 18, 18, false, false, false,"png/ui/icons/small_star_1.png")
            end
            currStarX = currStarX + 18
        end
    end
	AddButtonView(baseView, ""..data,0, 0, itemWidth, itemHeight, "OnshowHeroInfo", "", 10, ffffff, false,nil,nil,nil,1):setDefaultClick(false)

	local buttonView = AddView( baseView, "", 14, 120, 118, 48, false, false )
	AddImageView( buttonView, "buttonBg", 0, 0, 80, 40, false, false, false, "png/ui/generalButtons/button_green.png")
    local ReceiveButton = AddButtonView( buttonView, data, 0, 2, 80, 40, "OnBuyGifts", "Default-18", 18, "ffffffff", false, GetMultiLang("ml_VipWeeklyGifts&&Receive"), "", "")
    local rewardInfo = GetCurrReardReceiveInfo(data)
    if rewardInfo == CanReceive then
        ReceiveButton:setText(GetMultiLang("ml_VipWeeklyGifts&&Receive"))
        -- v.view:setEnable(false)
        -- v.view:enableBrightnessDecay(0.3)
    elseif rewardInfo == NotReceive then
        buttonView:setEnable(false)
        buttonView:enableBrightnessDecay(0.3)
        ReceiveButton:setText(GetMultiLang("ml_VipWeeklyGifts&&Receive"))
    elseif rewardInfo == AgainReceive then
        buttonView:setEnable(false)
        buttonView:enableBrightnessDecay(0.3)
        ReceiveButton:setText(GetMultiLang("ml_VipWeeklyGifts&&ReceiveEnd"))
    end
    local buttonTable = {}
    buttonTable.view = buttonView
    buttonTable.button = ReceiveButton
    return buttonTable
end

function GetItemBaseById(id, property)
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function GetItemShopById(id, property)
    XCLOG("OK SHOW id" .. id .. " " .. property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemShopJson = DataCenterGetUserArchiveObjectString("item_shop&&" .. id .. str)
    XCLOG("OK SHOW id" .. id .. " " .. property .. "  " .. "item_shop&&" .. id .. str)
    local itemShopData = json4lua_decode(itemShopJson)
    return itemShopData
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end

--显示物品详情tip
function OnItemClicked(self)
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function OnshowVipView()
	-- MainWindow_VipBoxInfoView:setHide(false)
end

function onGetRewardClicked(self)
	local id = self:getTag()
    XCLOG("OK SHOW id" .. id)
end
CurrBuyCardId = nil
function OnBuyGifts(self)
    local id = self:getTag()
    XCLOG("OK SHOW id" .. id)
    CurrBuyCardId = id
    
    if rewardsData.num > CurrDayCallNum then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_VipWeeklyGifts&&LackTenCallHeroCount",1,rewardsData.num), nil, nil, nil, nil)
        return
    elseif #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
        return
    end

    local DataTable = {}
    DataTable[1] = "Activity.drawCallSendCard"
    DataTable[2] = {tonumber(ActivityID) ,33,tonumber(CurrDay),tonumber(id)}
    paraTableJsonStr = json4lua_encode(DataTable)
    XCLOG( "Json For Send : " .. paraTableJsonStr)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBuyGiftsCallback", 1)
end

function OnBuyGiftsCallback(event , is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnBuyGiftsCallback dataJson: " .. dataJson)
        local BuyHeroData = json4lua_decode(dataJson)
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
        for i,v in ipairs(HeroItemView) do
            v.view:setEnable(false)
            v.view:enableBrightnessDecay(0.3)
            v.button:enableBrightnessDecay(0.3)
        end
        local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
        UserCardData = json4lua_decode(userCardJson)

        XCLOG("ok Show GetCardIsHaveByCardId >> 1")
        LastWindowName = "NewHeroIntroWindow"

        
        local LastWindowBos = ByteArrayOutputStream()
        LastWindowBos:writeUTF8("BatchSeniorCallSendCard")
        local LastWindowBis = OutputStreamToInputStream( LastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW, LastWindowBis, LastWindowName) 

        local ShowCard = GetHeroIsHave(CurrBuyCardId)
        if ShowCard == false and BuyHeroData.id ~= nil then
            -- UserCardData
            UserCardData[tostring(BuyHeroData.id)] = BuyHeroData.card
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
            local heroBos = ByteArrayOutputStream()
            heroBos:writeUTF8(BuyHeroData["id"])
            local heroBis = OutputStreamToInputStream(heroBos)
            sendEvent( EVENT_SEND_HEROID, heroBis, LastWindowName)

        else
            local heroBos = ByteArrayOutputStream()
            heroBos:writeUTF8(CurrBuyCardId)
            local heroBis = OutputStreamToInputStream(heroBos)
            sendEvent( EVENT_SEND_CARDID, heroBis, LastWindowName)
        end

        

        local bos = ByteArrayOutputStream()
        bos:writeUTF8(LastWindowName)
        bos:writeBool(false)
        bos:writeBool(false)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    else
        ShowErrorCodeMessage(ec)
    end
end
CardTable = {}
function InitHeroTable()
    CardTable = {}
    local cardInfoStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local UsetCardTable = {}
    if cardInfoStr ~= nil then
        UsetCardTable = json4lua_decode(cardInfoStr)
    end
    for k,v in pairs(UsetCardTable) do
        CardTable[tostring(v.cardId)] = v.cardId
    end
    XCLOG("OK SHOW CardTable" .. json4lua_encode(CardTable))
end
function GetHeroIsHave(cardid)
    local CurrCid = GetDataCenterInfoTool("card_base", cardid .. "&&cid")
    local CardIdJson = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. CurrCid .. "&&cardId")
    local cardTableForHero = {}
    if CardIdJson ~= nil then
        cardTableForHero = json4lua_decode(CardIdJson)
        XCLOG("OK SHOW HAVE CARD ID " .. json4lua_encode(cardTableForHero))
        for i,v in ipairs(cardTableForHero) do
            if CardTable[tostring(v)] ~= nil then
                 XCLOG("OK SHOW HAVE CARD ID true" )
                return true
            end
        end
    end
    XCLOG("OK SHOW HAVE CARD ID false" )
    return false
end
function GetHeroId()
    local cardInfoStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local UsetCardTable = {}
    if cardInfoStr ~= nil then
        UsetCardTable = json4lua_decode(cardInfoStr)
    end
    for k,v in pairs(UsetCardTable) do
        CardTable[tostring(v.cardId)] = v.cardId
    end
end
function OnShowAllVipGifts()
    local CallCardActivityId = 0
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    XCLOG("OK SHOW activityConfigJson" .. activityConfigJson)
    local activityConfig = {}
    if activityConfigJson ~= nil then
        activityConfig = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityConfig) do
        XCLOG("ActivityID: " .. ActivityID)
        if currentActivity.type == "34" then
            CallCardActivityId = currentActivity.id
            break
        end
    end
    
    local idBos = ByteArrayOutputStream()
    idBos:writeUTF8( CallCardActivityId )
    local idBis = OutputStreamToInputStream( idBos )
    sendEvent( EVENT_SET_PAYACTIVITY_TYPE, idBis, "BatchSeniorCallDiscount")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8("BatchSeniorCallDiscount")
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    
    -- MainWindow_VipBoxInfoView:setHide(false)
end

function OnHideAllVipGifts()
    -- MainWindow_VipBoxInfoView:setHide(true)
end

function InitAllVipGifts(data)
    XCLOG("OK SHOW data" .. json4lua_encode(data))
    local VipGiftsArr = {}
    for i,v in ipairs(data) do
        VipGiftsArr[tonumber(v.VipLevel)] = {}
        VipGiftsArr[tonumber(v.VipLevel)] = v
    end
    local offY = 0
    XCLOG("OK SHOW VipGiftsArr LEN " .. #VipGiftsArr )
    for i=1,#VipGiftsArr do
        XCLOG("OK SHOW DATA ".. json4lua_encode(VipGiftsArr[i]))
        local currentItemInfo = GetItemBaseById(VipGiftsArr[i].items[1][1])
        AddLabelView(InfoList, "Vip", 10, offY, 60, 30, AlignLeft, FONT_TYPE, FONT_SIZE, "ffffffff", false, "V"..VipGiftsArr[i].VipLevel)
        AddLabelView(InfoList, "Vip", 70, offY, 150, 30, AlignLeft, FONT_TYPE, FONT_SIZE, "ffffffff", false,currentItemInfo.desc1)
        AddLabelView(InfoList, "Vip", 350, offY, 70, 30, AlignLeft, FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang("ml_VipWindow&&price"))
        AddLabelView(InfoList, "Vip", 420, offY, 70, 30, AlignLeft, FONT_TYPE, FONT_SIZE, "ffffffff", false, ""..VipGiftsArr[i].items[1][3])
        offY = offY + 30
    end
end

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
        XCLOG("OnGetPayActivityData dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
            ProgressData.sums = {}
        end
        InitActivityView()
    else
        ShowErrorCodeMessage(ec)
    end
end
CanReceive  = 1
AgainReceive = 2
NotReceive = 3
function GetCurrReardReceiveInfo(cardId)
    local currTime = DataCenterGetServerTime()
    local currDay0Time = tostring(getCustomizedDayStartTimeStampUTC8(currTime))
    XCLOG("OK SHOW ProgressData.rewards" .. json4lua_encode(ProgressData.rewards[""..currDay0Time]).."   " ..cardId )
    if ProgressData.rewards[""..currDay0Time] == nil then
        return CanReceive
    elseif tonumber(ProgressData.rewards[""..currDay0Time]) == tonumber(cardId) then
        return AgainReceive
    end
    return NotReceive
end

function OnshowHeroInfo(btn)
    local tag = btn:getTag()
    XCLOG("tag ___ " .. tag)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tag )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroBookDetailInfoWindow" )

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "HeroBookDetailInfoWindow" )
    bos2:writeBool( true )
    bos2:writeBool( true )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_OPEN_WINDOW, bis2, "UIMainView" )
end

function GetCardIsHaveByCardId(cardId)
    local CurrCid = GetDataCenterInfoTool("card_base", cardId .. "&&cid")
    local userCardIDJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    XCLOG("OK userCardIDJson" .. userCardIDJson)
    
    local userCardID = json4lua_decode(userCardIDJson)
    for k,v in pairs(userCardID) do
        XCLOG("OK HERO ID IS " .. k .."  cardId " .. json4lua_encode(v))
        local cid = GetDataCenterInfoTool("card_base", v.cardId .. "&&cid")
        if tostring(cid) == tostring(CurrCid) then
            return true
        end
    end
    return false
end

function GetCardCapacity()
    local capacityCount = GetGlobalSettingsByKey("cardBoxCapacity").value + PlayerInfo.cardBoxLevel * GetGlobalSettingsByKey("cardBoxAddNumPreLevel").value
    return capacityCount
end
function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData = json4lua_decode(userCardJson)
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end
end

function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard

    if PlayerInfo.level >= GetGlobalSettingsByKey("requireLevelPieceShop").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end
        
    if PlayerInfo.cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end
    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params)
end
function crackCard()
    ShowWindow("PieceShopWindow")
end
function onAddCardBoxCapacity()
    ShowWindow("AllHerosWindow")
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end
function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end
function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end
function ShowWindow( windowName )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end





