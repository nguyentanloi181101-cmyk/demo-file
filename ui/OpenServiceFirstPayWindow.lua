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

HasRendered     = false
FirstPayData    = {}
ActionsCount    = 0

FONT_TYPE = "Default-20"
FONT_SIZE = 20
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
    ConfigRewardsView()
    RefreshButtonStatus()
end

function onHide()
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_SHOW_OPENSERVICE_ACTIVITY then
        if is:available() then
            local tag = is:readInt()
            if tag == OpenServiceActivity_FirstPay then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end
    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIONS then
        CalculateActionsCount()
    end
end

function InitViewTarget()
    RewardView = MainWindow_RewardView
    GetRewardBtn = MainWindow_GetRewardBtn
    PayBtn = MainWindow_PayBtn
    GetRewardBtn:setText(GetMultiLang("ml_GeneralLang&&get_reward"))
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end

function ConfigRewardsView()
    if HasRendered == true then
        return
    end
    HasRendered             = true

    local rewardsItemJson   = DataCenterGetUserArchiveObjectString("activity_packs&&1&&items")
    local rewardsItem       = {}
    local sortIndex         = 1
    local rewardsItemTable  = {}
    if rewardsItemJson ~= nil then
        rewardsItem = json4lua_decode(rewardsItemJson)
    end
    for key in pairs(rewardsItem) do
        local sortId = GetItemBaseInfoById(key,"sortId")
        table.insert(rewardsItemTable, rewardsItem[key])
        rewardsItemTable[sortIndex].sortId = sortId
        sortIndex = sortIndex + 1
    end
    table.sort(rewardsItemTable,SortRewardBySortId)
    
    ItemPosX = 8
    for i,currentFirstData in ipairs(rewardsItemTable) do
        RenderItems(currentFirstData)
        ItemPosX = ItemPosX + 90
    end
end

function SortRewardBySortId(a,b)
    return a.sortId < b.sortId
end

function RenderItems(currentFirstData)
    local baseView = AddView( RewardView, "baseView", ItemPosX,0, 83, 110, false, false )
    local actionView        = AddView( RewardView, "baseView1", ItemPosX,0, 83, 110, false, false )
    actionView:setTouchEnable(0)
    AddImageView( baseView, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
    AddImageView( baseView, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageByID(currentFirstData.id))
    AddButtonView( baseView, currentFirstData.id, 0, 0, 83, 110, "OnFirstPayItemClicked", "", 10, ffffff, false,nil,nil,nil,1)

    --宝物和装备添加特效
    local itemType = GetDataFromDataCenterByKey("item_base&&"..currentFirstData.id.."&&type")
    XCLOG("itemType.."..itemType)

    -- ChrisHoo for QINIANBT
    -- if (itemType == 1) or (itemType == 9) then
        local particleView = actionView:addControl( "ParticleView" )
        particleView:setTag("ParticleView")
        particleView:setSize(actionView:getWidth(),actionView:getHeight())
        particleView:setParticleAciton( "UI-fulingzi" )
        particleView:setParticleLoop(-1)
        particleView:setHide(false)
        actionView:setPosition(actionView:getX()+21,actionView:getY()+12)
        actionView:setRenderScale(0.5)
    -- end

    local countStr = ""
    if currentFirstData.id == 21 then
        countStr = GetMultiLang("ml_ActivitysFirstPay&&twice")
    else
        if currentFirstData.value > 0 then
            countStr = "x" .. currentFirstData.value
        end
    end
    AddLabelView( baseView, "name", 0, 85, 83, 20, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetItemBaseInfoById(currentFirstData.id,"name"))
    AddLabelView( baseView, "count", 0, 5, 83, 20, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, countStr )
end

function OnFirstPayItemClicked( self )
    local id = self:getTag()
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    local currentItemInfo = json4lua_decode(itemBaseJson)
    local iconURL = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function RefreshButtonStatus()
    local firstPayJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    if firstPayJson ~= nil then
        FirstPayData = json4lua_decode(firstPayJson)
    else
        FirstPayData = {}
        FirstPayData.coin = 0
        FirstPayData.drawed = 0
    end
    if FirstPayData.coin > 0 and FirstPayData.drawed > 0 then
        PayBtn:setHide(true)
        GetRewardBtn:setHide(true)
    elseif FirstPayData.coin > 0 and FirstPayData.drawed == 0 then
        PayBtn:setHide(true)
        GetRewardBtn:setHide(false)
    else
        PayBtn:setHide(false)
        GetRewardBtn:setHide(true)
    end
end

function OnGoToRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGetReward()
    MainWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawFirstPayPack"
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetFirstPayRewardsCallBack", 1)
end

function onGetFirstPayRewardsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local callBackData = json4lua_decode(dataJson)
        FirstPayData.drawed = 1
        DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&firstpay", json4lua_encode(FirstPayData))
        RefreshButtonStatus()
        
        local rewardJson = json4lua_encode(callBackData.items)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        
        ActionsCount = ActionsCount - 1
        SendActionsEvent(ActionsCount, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- *************************************************
-- 小红点
-- *************************************************

function CalculateActionsCount()
    local currentDayTimeStamp   = GetActivityStartTimeById(OpenServiceActivity_FirstPay)
    local endTimeStamp          = currentDayTimeStamp + ActivitysData[OpenServiceActivity_FirstPay].duration
    local severTime             = DataCenterGetServerTime()
    ActionsCount                = 0

    if severTime < endTimeStamp then
        local firstPayJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
        if firstPayJson ~= nil then
            FirstPayData = json4lua_decode(firstPayJson)
        else
            FirstPayData = {}
            FirstPayData.coin = 0
            FirstPayData.drawed = 0
        end
        if FirstPayData.coin > 0 and FirstPayData.drawed == 0 then
            ActionsCount = ActionsCount + 1
        end
    end
    SendActionsEvent(ActionsCount, true)
end

function SendActionsEvent(count, addAction)
    local bos = ByteArrayOutputStream()
    bos:writeBool( addAction )
    bos:writeInt( OpenServiceActivity_FirstPay )
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_REFRESH_OPENSERVICE_BUTTON_ACTIONS, bis, "OpenServiceActivitysWindow", true)
end

















