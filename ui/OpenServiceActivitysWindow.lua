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
HasRendered         = false
ButtonsViewTable    = {}
ButtonsImgTable     = {}
ButtonFlag          = nil
ActivityWindows     = {}
RedPointViewTable   = nil
TotalActionsCount   = 0
ActiveIds           = {}
ActivityWindows[1]  = "OpenServiceContiniousLoginWindow"
ActivityWindows[2]  = "OpenServiceFirstPayWindow"
ActivityWindows[3]  = "OpenServiceInvestWindow"
ActivityWindows[4]  = "OpenServicePayActivityWindow"
ActivityWindows[5]  = "OpenServiceLvAwardWindow"
ActivityWindows[6]  = "OpenServiceCallingWindow"
ActivityWindows[7]  = "OpenServiceMagicWindow"
ActivityWindows[8]  = "OpenServiceLvRankingWindow"
ActivityWindows[9]  = "OpenServicePKRankingWindow"
FONT_TYPE = "Default-24"
FONT_SIZE = 24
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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    ConfigWindowStatus()
    ConfigActivityIds()
    ConfigButtons()
    RefreshButtonsStatus()
    RefreshBtnImgs(ButtonFlag)
    GetActivityData()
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
    if msgid == EVENT_SET_OPENSERVICE_FLAG then
        if is:available() then
            ButtonFlag = is:readInt()
        end
    elseif msgid == EVENT_REFRESH_OPENSERVICE_BUTTON_ACTIONS then
        RefreshRedPointView( is )
    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS then
        StartCalculateActions()
    end
end

function InitViewTarget()
    ButtonsView = MainWindow_ButtonsView
end

function ClearWindow()
    local bos = ByteArrayOutputStream()
    bos:writeInt( 999 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_OPENSERVICE_ACTIVITY, bis, ActivityWindows[ButtonFlag])
    ButtonFlag = nil
    thisGroup:ReleaseAllDynamicImage()
end

function ConfigWindowStatus()
end

function ConfigActivityIds()
    ActiveIds             = {}
    local ActiveIdsJson   = DataCenterGetCustomData("zone_activityids")
    XCLOG("ConfigActivityIds: " .. tostring(ActiveIdsJson))
    if ActiveIdsJson ~= nil then
        activeIdsTab         = json4lua_decode(ActiveIdsJson)
        for k,v in pairs(activeIdsTab) do
            table.insert(ActiveIds,tonumber(k))
        end
    end
end

function ConfigButtons()
    RenderButtonWidth       = 145
    RenderButtonHeight      = 82
    if HasRendered == false then
        ButtonsViewTable    = {}
        RedPointViewTable   = {}
        HasRendered         = true
        for i, currentActivity in ipairs(ActivitysData) do
            XCLOG(i.."-----"..i)
            if HasCurrentActivity(currentActivity.id) then
                RenderButton(currentActivity)
            end
        end
    end
end

function RenderButton(currentActivity)
    local baseView = AddView( ButtonsView, currentActivity.id, 0, 0, RenderButtonWidth, RenderButtonHeight, false, false )
    local selectBtn = AddImageView( baseView, "Selected", -2, 0, RenderButtonWidth, RenderButtonHeight, false, false, false, currentActivity.select)
    local unSelectBtn = AddImageView( baseView, "UnSelected", 0, 1, 132, 79, false, false, false, currentActivity.unSelect)
    AddButtonView( baseView, currentActivity.id, 0, 0, RenderButtonWidth, RenderButtonHeight, "OnButtonClicked", "", 10, ffffff, false,nil,nil,nil)
    ButtonsImgTable[tostring(currentActivity.id)] = {}
    ButtonsImgTable[tostring(currentActivity.id)].select = selectBtn
    ButtonsImgTable[tostring(currentActivity.id)].unSelect = unSelectBtn
    
    table.insert(ButtonsViewTable, baseView)
    local redViewId = CreateRedPointView(baseView, 0, 2, 2)
    RedPointViewTable[currentActivity.id] = redViewId
end

function RefreshButtonsStatus()
    BtnPosY                     = 0
    Gap                         = 0
    local severTime             = DataCenterGetServerTime()
    local startTimeStap         = 0
    local currentDayTimeStamp   = 0
    local id                    = nil
    local currentActivity       = nil
    local hideDailyLoad         = false
    for i,currentView in ipairs(ButtonsViewTable) do
        currentView:setY(BtnPosY)
        id                      = tonumber(currentView:getTag())
        currentActivity         = ActivitysData[id]
        if id == OpenServiceActivity_LV_Ranking then
            XCLOG("OK SHOW ActivitysData[OpenServiceActivity_LV_Ranking].duration " .. tostring(ActivitysData[OpenServiceActivity_LV_Ranking].duration))
        end
        if id == OpenServiceActivity_DailyLoad then
            local overDailyLoad, dailyLoadEndTime = CheckContinious7Avilable()
            if severTime >= dailyLoadEndTime then
                hideDailyLoad = true
            end
            if hideDailyLoad == false then
                currentView:setHide(false)
                BtnPosY = BtnPosY + RenderButtonHeight + Gap
                if ButtonFlag == nil then
                    ButtonFlag = id
                end
            else
                currentView:setHide(true)
            end
        else
            startTimeStap           = GetActivityStartTimeById(id)
            currentDayTimeStamp     = getCustomizedDayStartTimeStampUTC8(startTimeStap)
            if severTime < currentDayTimeStamp + currentActivity.showDuration then
                currentView:setHide(false)
                BtnPosY = BtnPosY + RenderButtonHeight + Gap
                if ButtonFlag == nil then
                    ButtonFlag = id
                end
            else
                currentView:setHide(true)
            end
        end 
    end
end

function OnButtonClicked(self)
    local btnObj = nil
    local tag = tonumber(self:getTag())
    XCLOG("tag---**"..tag)
    if ButtonFlag == tag then
        return
    else
        ButtonFlag = tag
    end
    RefreshBtnImgs(tag)

    local bos = ByteArrayOutputStream()
    bos:writeInt( tag )
    local bis = OutputStreamToInputStream( bos )
    for i,key in ipairs(ActivityWindows) do
        sendEvent( EVENT_SHOW_OPENSERVICE_ACTIVITY, bis, key)
    end
end

function RefreshBtnImgs(index)
    local tag = tostring(index)
    for key in pairs(ButtonsImgTable) do
        btnObj = ButtonsImgTable[key]
        if key == tag then
            btnObj.select:setHide(false)
            btnObj.unSelect:setHide(true)
        else
            btnObj.select:setHide(true)
            btnObj.unSelect:setHide(false)
        end
    end
end

function GetActivityData()
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.getUserActivity"
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetActivityData", 1)
end

function OnGetActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        
        if CallBackData.data.kaifu_card ~= nil then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_card", json4lua_encode(CallBackData.data.kaifu_card))
        end
        if CallBackData.data.kaifu_magic ~= nil then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_magic", json4lua_encode(CallBackData.data.kaifu_magic))
        end
        if CallBackData.data.kaifu_pay ~= nil then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_pay", json4lua_encode(CallBackData.data.kaifu_pay))
        end
        
        StartCalculateActions()
        InitActivityWindow()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function InitActivityWindow()
    if ButtonFlag == nil then
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeInt( ButtonFlag )
    local bis = OutputStreamToInputStream( bos )
    for i,key in ipairs(ActivityWindows) do
        sendEvent( EVENT_SHOW_OPENSERVICE_ACTIVITY, bis, key)
    end
end

function CheckContinious7Avilable()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	XCLOG( "Newer json is " .. json )
	local newerInfo = json4lua_decode( json )

	if newerInfo["7"] ==1 then
		return false, 0
	else
        local endTime               = 0
		local createTimeJson        = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
        local createTime            = json4lua_decode(createTimeJson)
        local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(createTime)
        local fiveClock             = currentDayTimeStamp + 5 * 3600
        if createTime < fiveClock then
            endTime                 = fiveClock + 6 * 24 * 3600
        else
            endTime                 = fiveClock + 7 * 24 * 3600
        end
        return true, endTime
	end
	
end

function HasCurrentActivity( id )
    for i,currentId in ipairs(ActiveIds) do
        if tonumber(currentId) == tonumber(id) then
            return true
        end
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function StartCalculateActions()
    TotalActionsCount = 0
    ConfigActivityIds()
    for i,key in ipairs(ActivityWindows) do
        if HasCurrentActivity(i) == true then
            sendEvent( EVENT_REFRESH_OPENSERVICE_ACTIONS, nil, key, true)
        end
    end
end

function RefreshRedPointView(is)
    local isAdd = is:readBool()
    local id    = is:readInt()
    local count = is:readInt()
    if RedPointViewTable ~= nil then
        ChangeRedPointNumByViewId(RedPointViewTable[id], count)
    end
    if isAdd == true then
        TotalActionsCount = TotalActionsCount + count
    else
        TotalActionsCount = TotalActionsCount - 1
    end
    TotalActionsCount = math.max(0, TotalActionsCount)
    local bos = ByteArrayOutputStream()
    bos:writeInt( TotalActionsCount )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, bis, "HomeWindow", true)
end















