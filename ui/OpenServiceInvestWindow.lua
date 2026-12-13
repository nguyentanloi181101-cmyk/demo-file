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
    ConfigActivityTime()
    RegisTimer()
end

function onHide()
    ClearWindow()
    DisaTimer()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    local growUpRewardJson = DataCenterGetUserArchiveObjectString("activity_growup")
    local growUpRewardBaseData = nil
    if growUpRewardJson ~= nil then
        growUpRewardBaseData = json4lua_decode(growUpRewardJson)
    end
    local sendCostCount = 0
    for k,v in pairs(growUpRewardBaseData) do
        sendCostCount = sendCostCount + v.coin
    end
    
    DynamicConfigRichTextColor(MainWindow_InvestInfo, GetMultiLang2( "ml_ActivitysWindow&&ActivityGrowupDesc2", 2, GetGlobalSettingsValueByKey("buyGrowUpCost"), sendCostCount),"Default-22", 22, FONT_COLOR_WHITE, false)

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
            if tag == OpenServiceActivity_INVEST then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end
    end
end

function InitViewTarget()
    TimeLabel   = MainWindow_TimeLabel
    LinkBtn     = MainWindow_LinkBtn
    LinkBtn:setText(GetMultiLang("ml_EndBattleWindow&&goto"))
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end
endTimeStamp = nil
function ConfigActivityTime()
    local currentDayTimeStamp   = GetActivityStartTimeById(OpenServiceActivity_INVEST)
    endTimeStamp = currentDayTimeStamp + ActivitysData[OpenServiceActivity_INVEST].duration
    local CurrTime = DataCenterGetServerTime()
    local SurplusTime = endTimeStamp - CurrTime
    -- local startYear,startMon,startDay,startHour = DataCenterGetBrokenDownCustomizedTime(currentDayTimeStamp)
    -- local endYear,endMon,endDay,endHour = DataCenterGetBrokenDownCustomizedTime(endTimeStamp)
    TimeLabel:rtClear()
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
    -- TimeLabel:rtAppendText( GetMultiLang2("ml_OpenServiceActivitysWindow&&activity_time_hint",6,startYear,startMon,startDay,endYear,endMon,endDay), "Default-20", 20, FONT_COLOR_WHITE, "" )
end

function OnGotoInvest(self)
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_WORKINGSHOP )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)
end
--倒计时
EnergyDataTimer = nil
CurrDataTime = nil
function RegisTimer()
    CurrDataTime = DataCenterGetServerTime()
    XCLOG("OK in RegisTimer")
    if EnergyDataTimer == nil then
        EnergyDataTimer = RegistTimerEvent(60, UpDataTime, nil)
        EnableTimer(EnergyDataTimer)
    else
    	EnableTimer(EnergyDataTimer)
    end
end
function DisaTimer()
    DisableTimer(EnergyDataTimer)
    EnergyDataTimer = nil
end
function UpDataTime()
    CurrDataTime = CurrDataTime + 60
    SurplusTime = endTimeStamp - CurrDataTime
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
end
















