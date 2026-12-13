-- UIGroupTemplate.lua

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
 
SKILL_DESC_FONT_COLOR = "FFF7EBD8"

FONT_TYPE = "Default-18"
FONT_SIZE = 18

Initialized = false


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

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
--thisGroup:ReleaseDynamicImage()
--thisGroup:RetainDynamicImage()
--RetainDynamicTable 存放加载图片的容器
RetainDynamicTable={}
IsAllianceBattleTime = true
IsWeekend = false
function HideGroup()
    if (ThisGroupCanHideFlag == false) then
        return
    end
	thisGroup:setHide(true)
end

IsShowAllianceNoneGift = true
IsInAllianceGift       = false
function onShow()
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame" )
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame" )
	OnGetAlliBattle()
	OnGetAlliBattleTable()
end 


function UpdatePlayerInfo()
	
end

function onHide()
	ReleaseImage()
	HideSignInfo()
end

function onLoad()
	UpdateAllianceLevel()
	GeneralInitialization()
	InitSkillItemsData()
	InitShopItemListView()
end

function GeneralInitialization()
	PreciousItemContainer=MainWindow_RightPart_AlliancePrecious_PreciousItemContainer
	LeftAllianceLable=MainWindow_RightPart_PeachInfo_LeftAllianceLable
	LeftLevelIcon=MainWindow_RightPart_PeachInfo_LeftLevelIcon
	RightAllianceLable=MainWindow_RightPart_PeachInfo_RightAllianceLable
	RightLevelIcon=MainWindow_RightPart_PeachInfo_RightLevelIcon
	ScoreLable=MainWindow_RightPart_AlliancePrecious_ContributionView_DetailTf
	MainWindow_RightPart_PeachInfo_TodayReport:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleIsYesBattleTitle"))
	MainWindow_RightPart_PeachInfo_BattleDetailsLabel:setText(GetMultiLang("ml_AllianceBattle&&LockAgainstList"))
	MainWindow_RightPart_PeachInfo_SingnOnAllianceLabel:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleSingnOn"))
	MainWindow_RightPart_BottomInfo_GobattlefieldLabel:setText(GetMultiLang("ml_AllianceBattle&&GoAllianceBattlefoeld"))
	MainWindow_RightPart_TagContainer_AlliancegBattle_TagLabelBattle:setText(GetMultiLang("ml_AllianceBattle&&AllianceName"))
	MainWindow_RightPart_TagContainer_AllianceShop_TagLabelShop:setText(GetMultiLang("ml_AllianceBattle&&AllianceShop"))
	MainWindow_SignInfoPanelView_Title:setText(GetMultiLang("ml_AllianceBattle&&signInList"))
	MainWindow_SignInfoPanelView_BlankText:setText(GetMultiLang("ml_AllianceBattle&&signInBlank"))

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
    CostNum = MainWindow_CheckBuyNumView_CostNum
    CostIcon = MainWindow_CheckBuyNumView_CostIcon
    CostNumX = CostNum:getX()

    MainWindow_CheckBuyNumView_Info1:setText(GetMultiLang("ml_AllianceShopWindow&&info1"))
    MainWindow_CheckBuyNumView_BuyNumTitle:setText(GetMultiLang("ml_AllianceShopWindow&&buy_num_title"))
    MainWindow_CheckBuyNumView_CostNumTitle:setText(GetMultiLang("ml_AllianceShopWindow&&cost_num_title"))
    MainWindow_CheckBuyNumView_OkLabel:setText(GetMultiLang("ml_JuniorMarketWindow&&buttonConfirm"))
    MainWindow_CheckBuyNumView_CancleLabel:setText(GetMultiLang("ml_JuniorMarketWindow&&buttonCancel"))
    MainWindow_Rule:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleRule"))
    MainWindow_CheckBuyNumView_MaxButtonLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&max"))
    MainWindow_RulePanelView_Title:setText(GetMultiLang("ml_AllianceBattle&&AllianceName"))
    MainWindow_SignInListBtn:setText(GetMultiLang("ml_AllianceBattle&&List"))
    RulePanelInfo()
end
--**************************************************
--调用接口获取信息
--**************************************************
--获取帮战信息
function OnGetAlliBattle( self )
	
    local requestData = {}
    requestData[1] = "AlliBattle.getMyBattle"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAlliBattleCallBack", 1)
end

function OnGetAlliBattleCallBack( event,is )
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetAlliBattleCallBack dataJson: " .. dataJson)
        local info=json4lua_decode(dataJson)
        UpdataAllianceInfo(info)
    else
    	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
        ShowErrorCodeMessage(ec)
    end
end
--报名
function OnUpSignOn(self)
	local requestData = {}
    requestData[1] = "AlliBattle.checkIn"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSingnOnCallBack", 1)
end
function OnSingnOnCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
    if ec == 0 then
    	local callBackData = json4lua_decode(str)
    	if callBackData.flag == 1 then
    		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleSingInfo"), nil, nil, nil)
    		MainWindow_RightPart_PeachInfo_SingnOnAllianceBattle:setHide(true)
    		MainWindow_RightPart_PeachInfo_SingnOnAllianceLabel:setHide(true)
    	elseif callBackData.flag == 0 then
    		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&IntoTimeNoSatisfy"), nil, nil, nil, nil, false)
    	end
    else
        ShowErrorCodeMessage(ec)
    end
end

--先判断当前时间是否有效
function OnGetAlliBattlefield(self)
	local year, mon, day, hour, min, sec = DataCenterGetBrokenDownServerTime()
	XCLOG("ok Curr Time is 0 "..year.."  "..mon)
	XCLOG("ok Curr Time is "..day.."  "..hour.." : "..min)
	local startHour = 20
	local startMin = 0
	local endHour = 20
	local endMin = 30
	local startValueJson = DataCenterGetUserArchiveObjectString("global_setting&&alliBattleStartTime&&value")
	local endValueJson = DataCenterGetUserArchiveObjectString("global_setting&&alliBattleEndTime&&value")
    if startValueJson ~= nil then
        local startvalue = json4lua_decode(startValueJson)
        startHour = math.floor(startvalue/60)  -- 60 一小时为60分钟 value 单位为分钟
        startMin = startvalue%60
    end
    if endValueJson ~= nil then
        local endValue = json4lua_decode(endValueJson)
        endHour = math.floor(endValue/60)  -- 60 一小时为60分钟 value 单位为分钟
        endMin = endValue%60
    end
	
	if IsAllianceBattleTime == false or IsWeekend == true then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&IsAllianceBattleTime"), nil, nil, nil, nil, false)
		return
	end
	XCLOG("OnGetAlliBattlefield ----- 1")
	if isNoBattle==true then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleIsNoBattle"), nil, nil, nil, nil, false)
		return
	end
	XCLOG("OnGetAlliBattlefield ----- 2")
	if hour > endHour or (hour == endHour and min >= endMin) then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeEnd"), nil, nil, nil, nil, false)
		return
	end
	XCLOG("OnGetAlliBattlefield ----- 3")
	if hour < startHour or (hour == startHour and min < startMin) then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeBefore"), nil, nil, nil, nil, false)
		return
	end
	
	-- if hour >= 20 and min >= 29 then
	-- 	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeEnd"), nil, nil, nil, nil, false)
	-- 	return
	-- end
	-- XCLOG("OnGetAlliBattlefield ----- 3")
	-- if hour >=21 then
	-- 	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeEnd"), nil, nil, nil, nil, false)
	-- 	return
	-- end
	-- XCLOG("OnGetAlliBattlefield ----- 4")
	-- if hour < 20 then
	-- 	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeBefore"), nil, nil, nil, nil, false)
	-- 	return
	-- end
	XCLOG("OnGetAlliBattlefield ----- 5")
    local requestData = {}
    requestData[1] = "AlliBattle.getBattleDetail"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAlliBattlefieldCallBack", 1)
end
function OnGetAlliBattlefieldCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetAlliBattlefieldCallBack dataJson Battle: " .. dataJson)
        local DefendDataTable=json4lua_decode(dataJson)
        if DefendDataTable.target.currDefenderNum >0 and DefendDataTable.mine.currDefenderNum >0  then
        	GoAllianceBattle()
        else
        	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleEnd"), nil, nil, nil, nil, false)
        end
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleEnd"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
-- *************************************************
--  更新数据
-- *************************************************
MineAllianceName=nil
MineAllianceIcon=nil
TargetAllianceName=nil
TargetAllianceIcon=nil
isNoBattle=false
function UpdataAllianceInfo(info)
	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info")
	json = json4lua_decode(json)
	XCLOG("UserArchive&&user_alliance is "..json4lua_encode(json))
	XCLOG("UserArchive&&user_alliance is "..json4lua_encode(json.name))
	XCLOG("OK SHOW WEEK DAY ".. weekday)
	if info.my_info.abpoint==nil then
		abpoint=0
	else
		abpoint=info.my_info.abpoint
	end
	ScoreLable:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleScore", 1, abpoint))
	if info.mine.allianceId == nil then
		if tonumber(info.weekday)  > 5 then
			IsWeekend = true
		else
			IsWeekend = false
		end
		LeftAllianceLable:setText(json.name)
		MainWindow_TitleView_AllianceNameTf:setText(json.name)
		local str = "png/ui/alliance/allianceIcon/icon_" ..json.icon ..".png"
		thisGroup:RetainDynamicImage(str)
		LeftLevelIcon:setImage(str)
		MainWindow_RightPart_PeachInfo_SingnOnAllianceBattle:setHide(true)
		MainWindow_RightPart_PeachInfo_SingnOnAllianceLabel:setHide(true)
		isNoBattle = true
		RightAllianceLable:setText("")
		RightLevelIcon:setImage("")
		MainWindow_RightPart_PeachInfo_TodayReport:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleIsNoBattleTitle"))
		local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&allianceBattleRequireLevel")
    	local RequireLevel = json4lua_decode(jsonStr)
		if AllianceLevel < tonumber(RequireLevel.value) then
			MainWindow_RightPart_PeachInfo_AllianceLevelLack:setHide(false)
		 	MainWindow_RightPart_PeachInfo_AllianceLevelLack:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleLevelLack"))
		else
			XCLOG("帮派等级"..AllianceLevel)
		end
		return
	else
		
		MineAllianceName = info.mine.alliance_name
		LeftAllianceLable:setText(info.mine.alliance_name)
		MainWindow_TitleView_AllianceNameTf:setText(info.mine.alliance_name)
		if info.mine.alliance_icon == nil then
			info.mine.alliance_icon = 1
		end
		local str = "png/ui/alliance/allianceIcon/icon_" .. info.mine.alliance_icon..".png"
		thisGroup:RetainDynamicImage(str)
		LeftLevelIcon:setImage(str)
		MineAllianceIcon = info.mine.alliance_icon
	end
	if info.target.allianceId ~= "0" then
		RightAllianceLable:setText(info.target.alliance_name)
		TargetAllianceName = info.target.alliance_name
		str="png/ui/alliance/allianceIcon/icon_" .. info.target.alliance_icon..".png"
		thisGroup:RetainDynamicImage(str)
		RightLevelIcon:setImage(str)
		TargetAllianceIcon = info.target.alliance_icon
	else
		RightAllianceLable:setText(GetMultiLang("ml_AllianceBattle&&WulinMenPai"..info.target.id))
		TargetAllianceName = (GetMultiLang("ml_AllianceBattle&&WulinMenPai"..info.target.id))
		thisGroup:RetainDynamicImage("png/ui/alliance/allianceIcon/icon_3.png")
		TargetAllianceIcon = "png/ui/alliance/allianceIcon/icon_3.png"
		RightLevelIcon:setImage("png/ui/alliance/allianceIcon/icon_3.png")
	end

	local day = 32
	for i = 1, info.weekday  do
		day = day / 2
	end
	if day > 1  then
		IsWeekend = false
		MainWindow_RightPart_PeachInfo_BattleInfo:setText(GetMultiLang2("ml_AllianceBattle&&BattleInfo", 1, day))
	elseif day == 1 then
		IsWeekend = false
		MainWindow_RightPart_PeachInfo_BattleInfo:setText(GetMultiLang("ml_AllianceBattle&&Champion"))
	else
		IsWeekend = true
		MainWindow_RightPart_PeachInfo_BattleInfo:setHide(true)
		MainWindow_RightPart_PeachInfo_BattleTime:setHide(true)
	end
	local checkHour = 19
	local checkMin  = 0
	local checkTimeJson = DataCenterGetUserArchiveObjectString("global_setting&&alliBattleEndCheckIn&&value")
	if checkTimeJson ~= nil then
		local checkValue = json4lua_decode(checkTimeJson)
        checkHour = math.floor(checkValue/60)  -- 60 一小时为60分钟 value 单位为分钟 
        checkMin = checkValue%60
    end
	local year, mon, day, hour, min, sec = DataCenterGetBrokenDownServerTime()
	if info.my_info.checkIn	== 1 or hour > checkHour or (hour == checkHour and min > checkMin) then
		MainWindow_RightPart_PeachInfo_SingnOnAllianceBattle:setHide(true)
		MainWindow_RightPart_PeachInfo_SingnOnAllianceLabel:setHide(true)
	end
	
	local timedata = "20:00"
	local startValueJson = DataCenterGetUserArchiveObjectString("global_setting&&alliBattleStartTime&&value")
	if startValueJson ~= nil then
		local startvalue = json4lua_decode(startValueJson)
        local startHour = math.floor(startvalue/60)  -- 60 一小时为60分钟 value 单位为分钟 
        local startMin = startvalue%60
        if startMin < 10 then -- 只有一位数的情况
        	timedata = startHour..":0"..startMin
        else
        	timedata = startHour..":"..startMin
        end
	end
	MainWindow_RightPart_PeachInfo_BattleTime:setText(GetMultiLang2("ml_AllianceBattle&&BattleTime", 1, timedata))
	DataCenterSetCustomData("alliance_battle_my_info", json4lua_encode(info.my_info))
	XCLOG("alliance_battle_my_info set "..json4lua_encode(info.my_info))
end
-- *************************************************
--  创建、刷新兑换物品item，描述
-- *************************************************
--初始化技能列表
ShopItemInfos = nil
ShopItemIndexTable = nil
AllianceLevel = 0
SkillMaxLevel = 0
--初始化技能item列表的XML数据，进行排序
function InitSkillItemsData()
	XCLOG("Enter InitSkillItemsData")
	--创建Skill的静态数据
	ShopItemInfos = nil 
	ShopItemInfos = {}
	ShopItemIndexTable = nil
	ShopItemIndexTable = {}

	-- UpdateAllianceLevel()
	local info = GetDataFromDataCenterByKey("alliance_battle_shop")
	XCLOG("alliance_shop : " .. json4lua_encode(info))
	for key, value in pairs(info) do
		table.insert(ShopItemInfos, value)
	end

	--对技能数据进行排序
	local sortFunc = function(a, b) return a.sortId<b.sortId end
	table.sort(ShopItemInfos, sortFunc)

	--更新item的动态数据
	local length = #ShopItemInfos
	local tmpJson = nil
	local tmpItemId = nil
	local tmpIcon = nil
	for i=1, length do
		tmpItemId = ShopItemInfos[i].itemId
		XCLOG("tmpItemId "..tmpItemId)
		ShopItemIndexTable[tmpItemId] = i		--建立item索引列表
		CombineItemBase(tmpItemId)
		UpdateSingleShopItemData(tmpItemId)
	end
end

--从item_base里取一些需要的属性出来
function CombineItemBase( itemId )
	local itemIndex = ShopItemIndexTable[itemId]
	local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
	local info = json4lua_decode(json)
	ShopItemInfos[itemIndex].name = info.name
	ShopItemInfos[itemIndex].type = info.type
	ShopItemInfos[itemIndex].icon = info.icon
	ShopItemInfos[itemIndex].color = info.color
end

--更新item的动态数据
function UpdateSingleShopItemData(itemId)
	XCLOG("Enter UpdateSingleShopItemData")
	local itemIndex = ShopItemIndexTable[itemId]
	ShopItemInfos[itemIndex].buyedTimesLeft = GetItemBuyTimesLeft(itemIndex)
end

CurrentSelectedItemIndex = nil
CurrentSelectedItemIndex=1
TimesLeftTfViews = nil
ShopItemContentContainers = {}
ShopItemBackgroundImageViews = {}
--初始化技能列表
function InitShopItemListView()
	XCLOG( "Enter InitShopItemListView")
	TimesLeftTfViews = nil
	TimesLeftTfViews = {}
	ShopItemContentContainers = nil
	ShopItemContentContainers = {}
	ShopItemBackgroundImageViews = nil
	ShopItemBackgroundImageViews = {}

	local countPerRow = 2

	local startOffsetX = 0
	local currOffsetX = startOffsetX
	local currOffsetY = 0
	local itemWidth = 269
	local itemHeight = 116
	local gapX = 5
	local gapY = 8

	local length = #ShopItemInfos
	XCLOG("ShopItemInfos length : " .. length)
	local rowCount = math.ceil(length/countPerRow)
	XCLOG("rowCount : " .. rowCount)
	local i = 1
	for m = 1, rowCount do
		for n = 1,countPerRow do
			AddShopItemToList(i, currOffsetX, currOffsetY, itemWidth, itemHeight)
			currOffsetX = currOffsetX + itemWidth + gapX
			XCLOG("n : " .. n)
			XCLOG("i : " .. i)
			XCLOG("currOffsetX : " .. currOffsetX)
			XCLOG("currOffsetY : " .. currOffsetY)
			i = i + 1
			if i>length then
				PreciousItemContainer:setSize(PreciousItemContainer:getWidth(), PreciousItemContainer:getHeight())
				return
			end
		end
		XCLOG( "m : " .. m )
		currOffsetX = startOffsetX
		currOffsetY = currOffsetY + itemHeight + gapY
	end
end

--添加单个技能item
function AddShopItemToList(index, offsetX, offsetY, itemWidth, itemHeight)
	XCLOG( "Enter AddShopItemToList index : " .. index)
	local itemImageWidth = 72
	local itemImageHeight = 72
	local shopItemInfo = ShopItemInfos[index]

	local nameFontColor = GetFontColorByQuality(shopItemInfo.color)
	local backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_unlock.png"
	local baseView = AddView( PreciousItemContainer, tostring(index), offsetX, offsetY, itemWidth, itemHeight, false, false)
	local BGImageView = AddImageView(baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, backgroundImageSrc)
	local itemImage = AddImageView(baseView, "itemImage", 20, 20, itemImageWidth, itemImageHeight, false, false, false,  ITEM_TYPE_TO_RES_PATH[shopItemInfo.type] .. shopItemInfo.icon)
	local itemNameTf = AddLabelView(baseView, "itemName", 115, 20, 120, 25, AlignLeft, "Default-22", 22, nameFontColor, false, shopItemInfo.name)
	local timesLeftTf = AddLabelView(baseView, "timesLeft", 22, 22, 75, 25, AlignRight, "Default-22", 22, FONT_COLOR_WHITE, false, shopItemInfo.buyedTimesLeft)
	--创建按钮显示部分
	local contentContainer = AddView(baseView, "contentContainer", 115, 52, 136, 48, false, false)
	
	
	XCLOG("Enter AddShopItemToList "..index)
	local button = AddButtonView(baseView, "button", 0, 0, itemWidth, itemHeight, "OnItemSelectedButtonPressed", "", 10, ffffffff, false)
	button:setDefaultClick(false)

	TimesLeftTfViews[index] = timesLeftTf
	ShopItemContentContainers[index] = contentContainer
	ShopItemBackgroundImageViews[index] = BGImageView

	UpdateShopItemTimesLeft(index)
	UpdateShopItemContentView(index, false)
end

--刷新单个物品的显示
function UpdateSingleShopItemView(index)
	local shopItemInfo = ShopItemInfos[index]
	UpdateShopItemTimesLeft(index)
	UpdateShopItemContentView( index, true )
end

function UpdateShopItemTimesLeft(index)
	local shopItemInfo = ShopItemInfos[index]
	local timesLeftTf = TimesLeftTfViews[index]
	if shopItemInfo.buyedTimesLeft<=0 then
		timesLeftTf:setHide(true)
	else
		timesLeftTf:setHide(false)
		-- XCLO
		timesLeftTf:setText(shopItemInfo.buyedTimesLeft)
	end
end

--刷新购买按钮位置的显示信息
function UpdateShopItemContentView( index, deleteAll )
	XCLOG("Enter UpdateShopItemContentView")
	local shopItemInfo = ShopItemInfos[index]
	local container = ShopItemContentContainers[index]
	if deleteAll==true then
		container:deleteAllSubView()
	end
	local content = shopItemInfo.point
	local contentTfColor = FONT_COLOR_TOOTH_WHITE
	local contentFontType = "Default-24"
	local contentBackground = nil
	local contriIcon = nil
	local contentTf = nil
	jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    playerInfo = json4lua_decode(jsonStr)
	XCLOG("requireLevel : " .. shopItemInfo.requireLevel)
	XCLOG("player level : " .. playerInfo.level)
	if shopItemInfo.unlockLevel>AllianceLevel then
		XCLOG("alliance_level_not_enough")
		--帮派等级不够
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_lock.png"
		content = GetMultiLang2("ml_AllianceShopWindow&&alliance_level_not_enough", 1, shopItemInfo.unlockLevel)
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_24"
		
		AddLabelView(container, "content", 5, 11, 120, 25, AlignRight, contentFontType, 24, contentTfColor, false, content)

	elseif tonumber(shopItemInfo.requireLevel)>tonumber(playerInfo.level) then
		--用户等级不足
		XCLOG("player_level_not_enough")
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_lock.png"
		content = GetMultiLang2("ml_AllianceShopWindow&&player_level_not_enough", 1, shopItemInfo.requireLevel)
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_24"
		
		AddLabelView(container, "content", 5, 11, 120, 25, AlignRight, contentFontType, 24, contentTfColor, false, content)

	elseif shopItemInfo.buyedTimesLeft==0 then
		XCLOG("buy times left is 0")
		--达到购买上限
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_sold_out.png"
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_22"
		if shopItemInfo.countCap>0 then
			--达到总购买上限
			content = GetMultiLang("ml_AllianceShopWindow&&sold_out")	
		elseif shopItemInfo.dailyCountCap>0 then
			--达到今天购买上限
			content = GetMultiLang("ml_AllianceShopWindow&&sold_out_today")
		end
		contentBackground = AddImageView(container, "contentBackground", 0, 0, 136, 48, false, false, false,  "png/ui/generalButtons/gang_small_btn.png")
		AddLabelView(container, "content", 0, 11, 136, 25, AlignCenter, contentFontType, 22, contentTfColor, false, content)
	else
		XCLOG( "available to buy ")
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_unlock.png"
		contentBackground = AddImageView(container, "contentBackground", 0, 0, 136, 48, false, false, false,  "png/ui/generalButtons/gang_small_btn.png")
		contriIcon = AddImageView(container, "contentBackground", 10, 1, 41, 47, false, false, false,  "png/ui/windows/AllianceBattle/AllianceBattleScore.png")
		AddLabelView(container, "content", 68, 11, 60, 25, AlignLeft, contentFontType, 24, contentTfColor, false, content)
	end
	thisGroup:RetainImage(backgroundImageSrc)
	ShopItemBackgroundImageViews[index]:setImage(backgroundImageSrc)
end
--获取物品可以购买的数量
function GetItemBuyTimesLeft(itemIndex)
	XCLOG("Enter GetItemBuyTimesLeft")
	local itemInfo = ShopItemInfos[itemIndex]
	local timesLeft = -1 	--代表没有限制
	local json = nil
	XCLOG("GetItemBuyTimesLeft itemId : " .. itemInfo.itemId)
	local buyedCount = 0
	if itemInfo.dailyCountCap > 0 then
		local key = "UserArchive&&daily_count&&buyedABItems&&" .. itemInfo.itemId
		json = DataCenterGetUserArchiveObjectString(key)
		-- XCLOG( "dailyCap buyedTimes : " .. json )
		if json~=nil then
			buyedCount = json4lua_decode(json)
		end
		timesLeft = itemInfo.dailyCountCap - buyedCount
	elseif itemInfo.countCap>0 then
		json = DataCenterGetUserArchiveObjectString("UserArchive&&item_shop&&buyedABItems&&" .. itemInfo.itemId)
		-- XCLOG( "countCap buyedTimes : " .. json )
		if json~=nil then
			buyedCount = json4lua_decode(json)
		end
		timesLeft = itemInfo.countCap - buyedCount
	end
	XCLOG("times left : " .. timesLeft)
	return	timesLeft
end
function ChangeUIMainViewBG(type)
	local bos = ByteArrayOutputStream()
    bos:writeInt(type)
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

--刷新帮派等级
function UpdateAllianceLevel()
	XCLOG( "Enter UpdateAllianceLevel")
	local  json = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&xp")
	local xp  = 0
	if json~=nil then
		xp = json4lua_decode(json)
	end
	AllianceLevel = GetAllianceLevelCapacityByXp(xp)
	MainWindow_TitleView_LevelTf:setText(AllianceLevel)
end

--********************************************
--标签的点击事件
--********************************************
TAG_Battle="AlliancegBattle"
TAG_SHOP="AllianceShop"
function OnTagSelectedButtonPressed(self)
	local parent = self:getSuper()
	local tagName = parent:getTag()
	if tagName==TAG_Battle then
		XCLOG("this is TAG_Battle")
		MainWindow_RightPart_PeachInfo:setHide(false)
		MainWindow_RightPart_TagContainer_AlliancegBattle_Selected:setHide(false)
		MainWindow_RightPart_TagContainer_AlliancegBattle_UnSelected:setHide(true)
		MainWindow_RightPart_BottomInfo:setHide(false)

		MainWindow_RightPart_TagContainer_AllianceShop_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceShop_UnSelected:setHide(false)
		MainWindow_RightPart_AlliancePrecious:setHide(true)

		

	elseif tagName==TAG_SHOP then
		MainWindow_RightPart_PeachInfo:setHide(true)
		MainWindow_RightPart_TagContainer_AlliancegBattle_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AlliancegBattle_UnSelected:setHide(false)
		MainWindow_RightPart_BottomInfo:setHide(true)

		MainWindow_RightPart_TagContainer_AllianceShop_Selected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceShop_UnSelected:setHide(true)
		MainWindow_RightPart_AlliancePrecious:setHide(false)
		PreciousItemContainer:setHide(false)

		-- MainWindow_RightPart_TagContainer_AllianceOther_Selected:setHide(true)
		-- MainWindow_RightPart_TagContainer_AllianceOther_UnSelected:setHide(false)
		
	end
end

--返回上一个
function OnGoBackButtonPressed(self)
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end
--查看对战列表
function OnTagBattleDetails(self)
	if IsAllianceBattleTime == false then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&IsAllianceBattleTime"), nil, nil, nil, nil, false)
		return
	end
	
	XCLOG("on BattleDetails")

	local bos = ByteArrayOutputStream()
		
    bos:writeUTF8("AgainstList")
    bos:writeBool(true)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_OPEN_WINDOW, bis, "UIMainView")
end
--进入战场
function GoAllianceBattle(self)

	
	XCLOG("进入战场，开始战斗")
	AllianceDetailData={}
	AllianceDetailData.MineAllianceName=MineAllianceName
	AllianceDetailData.MineAllianceIcon=MineAllianceIcon
	AllianceDetailData.TargetAllianceName=TargetAllianceName
	AllianceDetailData.TargetAllianceIcon=TargetAllianceIcon
	DataCenterSetCustomData("alliance_battle_data", json4lua_encode(AllianceDetailData))
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllianceBattlefield")
    bos:writeBool(true)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream(bos)
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
--兑换物品的点击
function OnItemSelectedButtonPressed(self)
	XCLOG("Enter OnItemSelectedButtonPressed")
	XCLOG("CurrentSelectedItemIndex : " .. CurrentSelectedItemIndex)
	local parent = self:getSuper()
	CurrentSelectedItemIndex = tonumber(parent:getTag())
	XCLOG("CurrentSelectedItemIndex AFTER : " .. CurrentSelectedItemIndex)
	ShowBuyItemPanel()
end
function ShowBuyItemPanel()

    local shopItem = ShopItemInfos[CurrentSelectedItemIndex]
    XCLOG("CurrentSelectedItemIndex : " .. CurrentSelectedItemIndex)
    XCLOG("buyedTimesLeft : " .. shopItem.buyedTimesLeft)

    if AllianceLevel<shopItem.unlockLevel then
    	--帮派等级不足
    	ShowFloatMessage(GetMultiLang2("ml_AllianceShopWindow&&alliance_level_not_enough", 1, tostring(shopItem.unlockLevel)))
    	return
    elseif shopItem.requireLevel>playerInfo.level then
    	--个人等级不足
    	ShowFloatMessage(GetMultiLang2("ml_AllianceShopWindow&&player_level_not_enough_tip", 1, tostring(shopItem.requireLevel)))
    	return
    elseif shopItem.buyedTimesLeft==0 then
    	--购买次数不足
    	if shopItem.countCap>0 then
    		--总购买次数不足
    		ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&sold_out"))
    		do return end
    	elseif shopItem.dailyCountCap>0 then
    		--每日购买次数不足
    		ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&sold_out_today"))
    		do return end
    	end
    end

	CurItemCost = shopItem.point
	
    XCLOG("OnBuyBtnClick  1")

    if shopItem.buyedTimesLeft==-1 then
    	CurItemMaxNum = 10
	else
		CurItemMaxNum = shopItem.buyedTimesLeft
    end
    
    XCLOG("CurItemMaxNum : " .. CurItemMaxNum)

	MainWindow_CheckBuyNumView:setHide(false)
	UpdateSpeedValue(SlideStripMinX)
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

function BuyCancel()
	CheckBuyNumView:setHide(true)
end
function BuyStart()
	local shopItemInfo = ShopItemInfos[CurrentSelectedItemIndex]

    XCLOG("BuyStart CurItemCost : " .. CurItemCost)
    XCLOG("BuyStart CurBuyNum : " .. CurBuyNum)
    XCLOG("BuyStart CurItemId" ..shopItemInfo.itemId)
    if (abpoint < CurItemCost*CurBuyNum) then
    	--积分不足
        ShowMessage(MainWindow, "contri_not_enough", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleLockScore"), 
							nil, nil, nil, nil, false)
        return
    end

    if (GetCanPushNum() <= 0) then
    	--背包已满
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&bagFull"),nil, nil, nil, nil, false)
        return
    end
    local requestData = {}
    requestData[1] = "AlliBattle.buyItem"
    requestData[2] = {shopItemInfo.itemId,CurBuyNum}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "BuyStartCallBack", 1)
end
function BuyStartCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local dataStr = is:readUTF8()
    if ec == 0 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&buy_success_tip"), nil, nil, nil, nil, false)
    	OnGetAlliBattle()
    	BuyCancel()
    else
        ShowErrorCodeMessage(ec)
       	return
    end
    local dataInfo = json4lua_decode(dataStr)
	local shopItemInfo = ShopItemInfos[CurrentSelectedItemIndex]
	local contriCost = CurItemCost * CurBuyNum
	--设置新的数据
	DataCenterUpdateUserArchiveObject("UserArchive&&item_shop", json4lua_encode(dataInfo.item_shop))
	DataCenterUpdateUserArchiveObject("UserArchive&&daily_count", json4lua_encode(dataInfo.daily_count))
	--刷新显示
	UpdateSingleShopItemData(shopItemInfo.itemId)
	UpdateSingleShopItemView(CurrentSelectedItemIndex)
end
function UpdateSpeedValue(value)
    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)
    local curW = value - SlideStripCX
    XCLOG("curW : " .. curW .. "  SlideStripTotalLen : " ..SlideStripTotalLen.. "CurItemMaxNum : " .. CurItemMaxNum)
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    CostNum:setText(CurBuyNum * CurItemCost)
    local TextW = CostNum:checkLabelStrWidth(CurBuyNum * CurItemCost)
    local iconTargetX = CostNumX + TextW + 4
    CostIcon:setX(iconTargetX)
    SlideItemX = value
end
function GoToMaxNum()
	UpdateSpeedValue(SlideStripMaxX)
end
--****************************************
--工具方法
--****************************************
--获取可用背包
--****************************************
--获取背包的可用空间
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

    XCLOG("bagCurItemNum __" .. bagCurNum)

    for key, value in pairs (bagEquipments) do
		XCLOG("value.ownerId ___ " .. value.ownerId)
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end


    XCLOG("bagCurTotalNum __" .. bagCurNum)
    XCLOG("bagMaxNum __" .. bagMaxNum)

    local canPushNum = bagMaxNum - bagCurNum
    XCLOG("canPushNum __ " .. canPushNum)
    return canPushNum
end 
--隐藏界面，释放图片缓存
--****************************************
function ReleaseImage()
	thisGroup:ReleaseAllDynamicImage()
end
--显示规则
function OnRule()
	XCLOG("规则")
	MainWindow_RulePanelView:setHide(false)
end
--隐藏规则面板
function OnClostRulePanelButtonPressed()
	MainWindow_RulePanelView:setHide(true)
end
--获取当前是否已经开启帮派战
--**************************************
--获取信息
--**************************************
function OnGetAlliBattleTable(self)

    local requestData = {}
    requestData[1] = "AlliBattle.getAgainstTable"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAlliBattleTableCallBack", 1)
end
function OnGetAlliBattleTableCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local info=json4lua_decode(dataJson)
        XCLOG("OnGetAlliBattleCallBack dataJson: " ..dataJson )
        if info.table["1"] == nil then
        	IsAllianceBattleTime = false
        else
        	IsAllianceBattleTime = true
        end
    else
        ShowErrorCodeMessage(ec)
    end
end

function GetSignInfo(  )
	local Idjson = DataCenterGetUserArchiveObjectString("UserArchive&&user_alliance&&allianceId")

	local allianceId = 1
	if Idjson ~= nil then
		allianceId = json4lua_decode(Idjson)
	end
	local requestData = {}
    requestData[1] = "AlliBattle.checkInList"
    requestData[2] = {allianceId}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetSignInfoCallBack", 1)
end
function GetSignInfoCallBack( event, is )
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
    	XCLOG("OnGetAlliBattleCallBack dataJson: " ..dataJson )
    	local SignInName = json4lua_decode(dataJson)
    	MainWindow_SignInfoPanelView_SignInfoRichText:rtClear()
    	local count = 1
    	for i,v in ipairs(SignInName.activeUser) do
    		MainWindow_SignInfoPanelView_SignInfoRichText:rtAppendText(GetMultiLang2("ml_AllianceBattle&&signInName",1,v.customName) .. "\n", "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
    		count = count + 1
    	end
    	if count == 1 then
    		MainWindow_SignInfoPanelView_BlankBg:setHide(false)
    		MainWindow_SignInfoPanelView_BlankText:setHide(false)
    	else
    		MainWindow_SignInfoPanelView_BlankBg:setHide(true)
    		MainWindow_SignInfoPanelView_BlankText:setHide(true)
    	end
    	
        MainWindow_SignInfoPanelView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end
end
function HideSignInfo(  )
	MainWindow_SignInfoPanelView:setHide(true)
end
--规则面板
RuleContentKeys = {}
RuleContentKeys[1] = "rule_1"
RuleContentKeys[2] = "rule_2"
RuleContentKeys[3] = "rule_3"
RuleContentKeys[4] = "rule_4"
RuleContentKeys[5] = "rule_5"
RuleContentKeys[6] = "rule_6"
RuleContentKeys[7] = "rule_7"
RuleContentKeys[8] = "rule_8"
RuleContentKeys[9] = "rule_9"

RuleContentColors = {}
RuleContentColors[1] = "fff4bf03"
RuleContentColors[2] = "fff4bf03"
RuleContentColors[3] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[4] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[5] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[6] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[7] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[8] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[9] = FONT_COLOR_TOOTH_WHITE

function RulePanelInfo()
	local tmpKey = nil
	local tmpColor = nil
	local tmpContent = nil
	local length = #RuleContentKeys
	for i=1, length do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang( "ml_AllianceBattle&&" .. tmpKey )
		MainWindow_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)
		
	end
end