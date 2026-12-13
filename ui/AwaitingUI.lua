-- BattleMainFrame.lua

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


EVENT_ID_SET_TEXT = 10001
EVENT_ID_SHOW_DEBUG_INFO = 10002

AwaitingText = "通信中"
AwaitingDotText = {}
AwaitingDotText[0] = " ..."
AwaitingDotText[1] = " "
AwaitingDotText[2] = " ."
AwaitingDotText[3] = " .."

RoleView = nil

MainTimer = nil
MainTimerCounter = 0

RoleBgRotateAngle = 0

RandomRoleNum = 4
RandomRoleTable = {}
RandomRoleTable[0] = "dongfangbubai5"
RandomRoleTable[1] = "yangguo4"
RandomRoleTable[2] = "xiaolongnv3"
RandomRoleTable[3] = "linghuchong3"


-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- Event CONSTANT DEFINE SEGMENT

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
end 

function onHide()
end

function onLoad()
	GeneralInitialization()
	MainInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function MainInitialization()
	RoleInit()
end



function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_ID_SET_TEXT then
   		if is:available() then
   			OnEventSetText(is)
        end	
    elseif msgid == EVENT_ID_SHOW_DEBUG_INFO then
   		if is:available() then
   			ShowDebugInfo(is)
        end	
    end
end  



-- *************************************************
-- onEvent Functions
-- *************************************************
function OnEventSetText(is)
	AwaitingText = is:readUTF8()
end


-- *************************************************
-- Main Functions
-- *************************************************



function RoleInit()
	MainTimer = RegistTimerEvent(0.05, MainTimerFunction, nil)
	EnableTimer(MainTimer)
	thisGroup:RetainImage("png/arena/RoleBgRed.png")
	RoleBgRotateAngle = randNum(360)
	MainFrame_Role_RoleBg:setAngle(RoleBgRotateAngle)
end



function MainTimerFunction()
	MainTimerCounter = MainTimerCounter + 1
	MainFrame_Desc:setText(AwaitingText .. AwaitingDotText[int(int(MainTimerCounter/4)%4)])
	MainFrame_Role_RoleBg:setAngle(RoleBgRotateAngle)
	RoleBgRotateAngle = RoleBgRotateAngle + 2
end


function CreateChallengeTargetView(ResID, Rank)
	
end

function ShowDebugInfo(is)
	local infoStr = is:readUTF8()
	MainFrame_Role:setHide(true)
    MainFrame_Desc:setHide(true)
    MainFrame_DebugInfo:setHide(false)
	MainFrame_DebugInfo:rtAppendText(infoStr, "AttrName-Bold", 20, "FFFFFFFF")
end




















