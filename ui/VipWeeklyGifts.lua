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
EFFECT_TYPE_SELECTED = "UI-XZ"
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
    GetPayActivityData()
    ConfigPlayerInfo()
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	InfoTitle = MainWindow_VipBoxInfoView_InfoView_Title
    InfoList = MainWindow_VipBoxInfoView_InfoView_Info
    InfoIKnow = MainWindow_VipBoxInfoView_InfoView_IKnow
    RewardListView = MainWindow_RightPart_RewardView_RewardListView
    RewardView = MainWindow_RightPart_RewardView
    InfoIKnow:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerIKnow"))
    MainWindow_BackButton:setText(GetMultiLang("ml_VipWeeklyGifts&&ViewAllGifts"))
end

function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end
CurVipLevel = 1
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
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    local CurVipPoint = tonumber(json)
    CurVipLevel = DataCenterVipExp2Level(CurVipPoint)
    XCLOG("OK SHOW CurVipLevel" .. CurVipLevel)

    InitAllVipGifts(ActivityConfigData.rewards)
    local rewardsData 
	for i, currentItems in ipairs(ActivityConfigData.rewards) do
        if currentItems.VipLevel == CurVipLevel then
        	rewardsData = currentItems
        end
    end
    if rewardsData == nil then
    	for i, currentItems in ipairs(ActivityConfigData.rewards) do
        	if currentItems.VipLevel == 1 then
        		rewardsData = currentItems
        	end
    	end
    end
    XCLOG("OK SHOW rewardsData " .. json4lua_encode(rewardsData))
    GeneralInitialization(rewardsData.items)
    InitSelectView()
    
    MainWindow_RightPart_Title:setText(ActivityConfigData.title)
    MainWindow_RightPart_RuleInfo:rtClear()
    MainWindow_RightPart_RuleInfo:rtAppendText( ActivityConfigData.content, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    MainWindow_RightPart_RuleInfo:rtSetCenter(true)
end
RewardTable = {}
ShowItemViewTable = {}
CurrWeekNum = 0
CurrRewardListViewX = 170
function GeneralInitialization(data)
    
    Title = MainWindow_RightPart_Title

    RewardListView:deleteAllSubView()
	local Off1 = 200
	local OffX = 10
	local OffY = 25
    local Week = DataCenterGetUserArchiveObjectString("UserArchive&&week")
    XCLOG("OK SHOW WEEK " .. Week)
    CurrWeekNum = json4lua_decode(Week)
    XCLOG("OK SHOW GeneralInitialization data" .. json4lua_encode(data))
    local index = 1
    for key,value in pairs(data) do
        value.gifts = key
        RewardTable[index] = value
        ShowItemViewTable[index] = AddOneRewardItem(OffX,OffY,value,CurrWeekNum,index)
        OffX = OffX + 110
        index = index + 1
    end
	local offX = 170
    offX = offX - (index -2) * 53
    CurrRewardListViewX = offX
    RewardListView:setX(offX)
end

--返回上一个Window
function OnGoBackButtonPressed(self)
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end

function AddOneRewardItem(x,y,data,week,index)
	local itemWidth = 69
	local itemHeight = 150
	local itemType = GetItemBaseById(data.gifts,"type")
    local itemIcon = GetItemBaseById(data.gifts,"icon")
    local ItemName = GetItemBaseById(data.gifts,"name")

	local baseView = AddView(RewardListView, "Reward", x, y, itemHeight, itemHeight, false, false)
    local ItemView = AddView(baseView, "Item", 0, -20, 100, 100, false, false)
	AddImageView(ItemView, "itemBg", 0, 0, 100, 100, false, false, false, "png/ui/generalBackground/reward_item_background.png")
    AddImageView(ItemView, "itemImage", 5, 5, 90, 90, false, false, false, GetItemImageUrl(itemType,itemIcon))
    -- AddLabelView(ItemView, "name", 0, 80, 100, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, ItemName )
	AddButtonView(ItemView, ""..index, 0, 0, 100, 100, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1):setDefaultClick(false)
	
    local oldPriceView = AddLabelView(baseView, "oldPriceView", 5, 83, 50, 22, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, data.originalPrice)
    local width = oldPriceView:checkLabelStrWidth(oldPriceView:getText()) 
    AddImageView(baseView, "yuanbao", 60, 83, 24, 24, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
    AddImageView(baseView, "redLine", 20, 93, 70, 2, false, false, false, "png/ui/windows/ShopWindow/red_line.png")
    local CurrPriceView = AddLabelView(baseView, "CurrPrice", 5, 110, 50, 22, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, data.currentPrice)
    width = CurrPriceView:checkLabelStrWidth(CurrPriceView:getText())
    AddImageView(baseView, "yuanbao", 60, 110, 24, 24, false, false, false, "png/item/resource/Yuan_bao_01_small.png")
	return ItemView
end

function GetGivereward(week,ItemId)

    if ProgressData.rewards == nil then
        return false
    end
    if ProgressData.rewards[""..week] == nil or ProgressData.rewards[""..week][""..CurVipLevel] == nil then
        return false
    end
    if ProgressData.rewards[""..week] ~= nil and ProgressData.rewards[""..week][""..CurVipLevel] ~= nil  then
        for i,v in ipairs(ProgressData.rewards[""..week][""..CurVipLevel]) do
            if tonumber(v) == tonumber(ItemId) then
                return true
            end
        end
    end
    -- for i,v in pairs(ProgressData.rewards) do
    --     XCLOG("OK SHOW v " .. tonumber(week) .. "  " ..tonumber(v))
    --     if tonumber(week) == tonumber(v) then
    --         if  then
    --             --todo
    --         end
    --         return true
    --     end
    -- end
    XCLOG("OK SHOW FALSE")
    return false
end
function GetItemBaseById(id, property)
    XCLOG("OK SHOW id" .. id )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function GetItemShopById(id, property)
    XCLOG("OK SHOW id" .. id )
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
ItemIndex = 1
--显示物品详情tip
function OnItemClicked(self)
    ItemIndex= tonumber(self:getTag()) 
    XCLOG("OK SHOW INDEX >>>>>" .. ItemIndex)

    local id = RewardTable[ItemIndex].gifts
    local IsPayEnd = GetGivereward(CurrWeekNum,id)
    XCLOG("OK SHOW Price" .. json4lua_encode(RewardTable[ItemIndex]))
    if IsPayEnd == true then
        MainWindow_RightPart_RewardView_BuyView:setEnable(false)
        MainWindow_RightPart_RewardView_BuyView:enableBrightnessDecay(0.3)
    else
        MainWindow_RightPart_RewardView_BuyView:setEnable(true)
        MainWindow_RightPart_RewardView_BuyView:enableBrightnessDecay(1)
    end
    local offX = 10+(ItemIndex-1) * 110 + CurrRewardListViewX
    ItemSelectView:setX(offX)
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end
function OnItemClicked2(self)
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end
function OnshowVipView()
	MainWindow_VipBoxInfoView:setHide(false)
end
CurrBuyItemId = 0
function OnBuyGifts()
    local ItemId = RewardTable[ItemIndex].gifts
    CurrBuyItemId = tonumber(ItemId)
    XCLOG("OK SHOW BY ID == ItemId" .. ItemId)
     local Price = RewardTable[ItemIndex].currentPrice
    if tonumber(Price) > PlayerInfo.coin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil ) 
        return
    end
    local DataTable = {}
    DataTable[1] = "Activity.drawVipWeeklyGifts"
    DataTable[2] = {tonumber(ActivityID),35,tonumber(ItemId)}
    paraTableJsonStr = json4lua_encode(DataTable)
    XCLOG( "Json For Send : " .. paraTableJsonStr)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBuyGiftsCallback", 1)
end

function OnBuyGiftsCallback(event , is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local ProgressDataTable = json4lua_decode(dataJson)

        local Itemtype = GetItemBaseById(CurrBuyItemId, "type")
        XCLOG("OK SHOW ProgressDataTable.pay_activity >>>>> " ..json4lua_encode(ProgressDataTable.pay_activity))
        if Itemtype == 4 then
            local rewardsStr = GetRewardsString(json4lua_encode(ProgressDataTable.rewards))
            CheckShowTrumpTip(rewardsStr)
            local bos = ByteArrayOutputStream()
            bos:writeUTF8(rewardsStr)
            local bis = OutputStreamToInputStream(bos)
            sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        else
            ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&buy_success_tip"),1)
        end
        
        ProgressData = ProgressDataTable.pay_activity
        MainWindow_RightPart_RewardView_BuyView:setEnable(false)
        MainWindow_RightPart_RewardView_BuyView:enableBrightnessDecay(0.3)
        
        
    else
        ShowErrorCodeMessage(ec)
    end
end

function onOpenItemboxCallback(event , is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then

    else
        ShowErrorCodeMessage(ec)
    end
end
function OnShowAllVipGifts()
    MainWindow_VipBoxInfoView:setHide(false)
end

function OnHideAllVipGifts()
    MainWindow_VipBoxInfoView:setHide(true)
end

function InitAllVipGifts(data)
    XCLOG("OK SHOW data" .. json4lua_encode(data))
    local VipGiftsArr = {}
    for i,v in ipairs(data) do
        VipGiftsArr[tonumber(v.VipLevel)] = {}
        VipGiftsArr[tonumber(v.VipLevel)] = v
    end
    local offY = 0
    local OffX = 30
    XCLOG("OK SHOW VipGiftsArr LEN " .. #VipGiftsArr .. json4lua_encode(VipGiftsArr))
    local index = 1
    local AllRewardTabel = {}
    local AllRewardArr = {}
    for i,v in ipairs(VipGiftsArr) do
        XCLOG("OK NEED SHORT TABLE " .. json4lua_encode(v))
        for key,value in pairs(v.items) do
            if AllRewardTabel[key] == nil then
                AllRewardTabel[key] = value
                table.insert(AllRewardArr, GetItemBaseById(key))
            end
            
        end
    end
    local sortFunc = function(a, b) return a.sortId < b.sortId end
    table.sort(AllRewardArr, sortFunc)
    XCLOG("OK SHOW AllRewardArr sortFunc end" .. json4lua_encode(AllRewardArr))
    for key,value in ipairs(AllRewardArr) do
        local currentItemInfo = value
        local itemWidth = 105
        local itemHeight = 105
        local baseView = AddView(InfoList, "Reward", OffX, offY, itemWidth, itemHeight, false, false)
        AddImageView(baseView, "itemBg", 0, 0, 100, 100, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView(baseView, "itemImage", 5, 5, 95, 95, false, false, false, GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon))
        AddLabelView(baseView, "count", 0, 80, 100, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, currentItemInfo.name)
        AddButtonView(baseView, ""..value.id, 0, 0, 100, 100, "OnItemClicked2", "", 10, ffffff, false,nil,nil,nil,1):setDefaultClick(false)
        OffX = OffX + 150
        if index%3 == 0 then
            offY = offY + 150
            OffX = 30
        end
        index = index + 1
    end
    InfoList:setSize(InfoList:getWidth(), InfoList:getHeight())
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
        XCLOG("OnGetPayActivityData dataJson:  >>>>>>> " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.pay_activity[ActivityID] ~= nil then
            ProgressData = CallBackData.pay_activity[ActivityID]
        else
            ProgressData = {}
            ProgressData.rewards = {}
        end
        InitActivityView()
    else
        ShowErrorCodeMessage(ec)
    end
end
ItemSelectView = nil --选中特效
--物品被选中效果
function InitSelectView()
    ItemWidth    = 100
    ItemHeight   = 100
    if ItemSelectView == nil then
        ItemSelectView = AddView( RewardView, "ItemSelectView",  CurrRewardListViewX + 10,  40,  ItemWidth,  ItemHeight, false, false )
        Addeffect(ItemSelectView, EFFECT_TYPE_SELECTED, -1, "clickMark", nil, nil, ItemWidth/2+1, ItemHeight/2+2, 1)
        ItemSelectView:setRenderScaleY(1.2)
        ItemSelectView:setRenderScaleX(1.2)
        local id = RewardTable[ItemIndex].gifts
        local IsPayEnd = GetGivereward(CurrWeekNum,id)
        if IsPayEnd == true then
            MainWindow_RightPart_RewardView_BuyView:setEnable(false)
            MainWindow_RightPart_RewardView_BuyView:enableBrightnessDecay(0.3)
        else
            MainWindow_RightPart_RewardView_BuyView:setEnable(true)
            MainWindow_RightPart_RewardView_BuyView:enableBrightnessDecay(1)
        end
    end
end

--添加特效
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    local SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl("ParticleView")
    TmpParticle:setTag("ParticleView"..tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton(effectType)
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end
--转化奖励数据格式
function GetRewardsString(str)
    XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end
--显示宝物tip
function CheckShowTrumpTip(rewardsStr)
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode(jsonStr)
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




