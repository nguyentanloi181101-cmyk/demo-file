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
LeftPartView 				= nil
RightPartView 				= nil
LeftPartPositionX 			= nil
RightPartPositionX 			= nil
FirstPayData 				= nil
RewardTable					= {}
HasRendered					= false

PayRewardsPosition 			= {}
PayRewardsPosition[1] 		= {}
PayRewardsPosition[1].x 	= 206
PayRewardsPosition[1].y 	= 227

PayRewardsPosition[2] 		= {}
PayRewardsPosition[2].x 	= 350
PayRewardsPosition[2].y 	= 227

PayRewardsPosition[3] 		= {}
PayRewardsPosition[3].x 	= 145
PayRewardsPosition[3].y 	= 351

PayRewardsPosition[4] 		= {}
PayRewardsPosition[4].x 	= 278
PayRewardsPosition[4].y 	= 351

PayRewardsPosition[5] 		= {}
PayRewardsPosition[5].x 	= 410
PayRewardsPosition[5].y 	= 351

FONT_TYPE 					= "Default-20"
FONT_SIZE 					= 20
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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigFirstPayData()
    if HasRendered == false then
	    ConfigWindowStatus()
	    ConfigRewardsData()
	    ConfigRewardsView()
	end
	HasRendered	= true
	RefreshButtonsStatus()
end

function onHide()
    ClearWindow()
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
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
   	if msgid == EVENT_CHANNEL_PAYMENT_SUCCESS then
   		UpdataFirstPayDataCenter()
    end
end

function UpdataFirstPayDataCenter()
	ConfigFirstPayData()
    FirstPayData.coin = 1
    DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&firstpay", json4lua_encode(FirstPayData))
    sendEvent(EVENT_NOTICE_TO_REFRESH_ACTIVITY,nil,"RechargeWindow")
    if FirstPayData.drawed == 0 then
        sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
    end
end

function InitViewTarget()
    LeftPartView 		= MainWindow_LeftPart
	RightPartView 		= MainWindow_RightPart
	RewardView 			= MainWindow_RightPart_RewardView
	FirstPayButton		= MainWindow_RightPart_FirstPayButton
	FirstPayGetButton	= MainWindow_RightPart_FirstPayGetButton
	Title				= MainWindow_RightPart_Title
	PayDes				= MainWindow_RightPart_PayDes
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end

function AnimateOnShowInitialization()
	LeftPartPositionX 			= LeftPartView:getX()
	RightPartPositionX 			= RightPartView:getX()
	
	local LeftPositionXOnHide 	= 0 - sw
	local RightPositionXOnHide 	= sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()

end

function ConfigFirstPayData()
	local firstPayJson 		= DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    if firstPayJson ~= nil then
    	FirstPayData 		= json4lua_decode(firstPayJson)
    end
end

function ConfigRewardsData()
	RewardTable				= {}
	local sortRule 			= {}
    local rewardsJson 		= {}
    local sortIndex 		= 1
    rewardsJson 			= DataCenterGetUserArchiveObjectString("activity_packs&&1&&items")
    local rewardsData 		= json4lua_decode(rewardsJson)
    for key in pairs(rewardsData) do
        local sortId = GetItemBaseInfoById(key,"sortId")
        table.insert(RewardTable, rewardsData[key])
        RewardTable[sortIndex].sortId = sortId
        sortIndex = sortIndex + 1
    end
    table.sort(RewardTable,SortRewardBySortId)
end

function SortRewardBySortId(a,b)
    return a.sortId < b.sortId
end

function ConfigRewardsView()
	RewardView:deleteAllSubView()
    local index 			= 1
    for i,currentFirstData in ipairs(RewardTable) do
    	local actionView 		= AddView( RewardView, "baseView", PayRewardsPosition[index].x, PayRewardsPosition[index].y, 89, 110, false, false )
        actionView:setTouchEnable(0)
        local baseView 		= AddView( RewardView, "baseView", PayRewardsPosition[index].x, PayRewardsPosition[index].y, 89, 110, false, false )
        local itemImage 	= AddImageView( baseView, "itemImage", 9, 0, 72, 72, false, false, false, GetItemImageByID(currentFirstData.id))

        --宝物和装备添加特效
        local itemType = GetDataFromDataCenterByKey("item_base&&"..currentFirstData.id.."&&type")
        XCLOG("itemType.."..itemType)

        -- ChrisHoo for QINIANBT
        -- if (itemType == 1) or (itemType == 9) then
        	local particleView = actionView:addControl( "ParticleView" )
            particleView:setTag("ParticleView" .. i)
            particleView:setSize(actionView:getWidth(),actionView:getHeight())
            particleView:setParticleAciton( "UI-fulingzi" )
            particleView:setParticleLoop(-1)
            particleView:setHide(false)
            actionView:setPosition(actionView:getX()+21,actionView:getY()+12)
            actionView:setRenderScale(0.5)
        -- end
        AddButtonView( baseView, currentFirstData.id, 9, 0, 72, 72, "OnFirstPayItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        local countStr 		= ""
        if currentFirstData.id == 21 then
            countStr 		= GetMultiLang("ml_ActivitysFirstPay&&twice")
        else
            if currentFirstData.value > 0 then
                countStr 	= "x" .. currentFirstData.value
            end
        end
        local nameLabel 	= AddLabelView( baseView, "name", 0, 80, 89, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetItemBaseInfoById(currentFirstData.id, "name") .. countStr )
        index 				= index + 1
    end
end

function OnFirstPayItemClicked( self )
    local id 				= self:getTag()
    local itemName 			= GetItemBaseInfoById(id, "name")
    local itemDes			= GetItemBaseInfoById(id, "desc1")
    local iconURL 			= GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, itemName, itemDes , nil , nil , nil , id)
end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigWindowStatus()
	FirstPayGetButton:setText(GetMultiLang("ml_GeneralLang&&get_reward"))
	Title:setText(GetMultiLang("ml_ActivitysFirstPay&&firstPay_title"))
	PayDes:setText(GetMultiLang("ml_ActivitysFirstPay&&firstPay_des"))
end

function RefreshButtonsStatus()
	FirstPayButton:setHide(true)
	FirstPayGetButton:setHide(true)
	if FirstPayData.coin == 0 and FirstPayData.drawed == 0 then
		FirstPayButton:setHide(false)
		FirstPayGetButton:setHide(true)
	elseif FirstPayData.coin > 0 and FirstPayData.drawed == 0 then
		FirstPayButton:setHide(true)
		FirstPayGetButton:setHide(false)
	else
		FirstPayButton:setHide(false)
		FirstPayGetButton:setHide(true)
	end
end

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function OnFirstPayGetRewardClicked( self )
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
        RefreshButtonsStatus()
        
        local rewardJson = json4lua_encode(callBackData.items)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

















