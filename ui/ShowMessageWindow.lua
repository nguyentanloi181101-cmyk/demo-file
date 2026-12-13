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



-- ************************************************************************************************************************************
-- CODE SEGMENT

MessageInfo 	= nil
FONT_TYPE 		= "Default-24"
FONT_SIZE 		= 24
MessageHeight	= 0
MinHeight		= 120
ButtonHeight	= 130
TitleInfo		= ""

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


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    ConfigMessage()
    ConfigButtons()
    ConfigViewScale()
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock" )
end

function onHide()
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end

function InitViewTarget()
    MessageInfo 		= MainWindow_BgView_MessageInfo
    BgView 				= MainWindow_BgView
    TopFrame			= MainWindow_BgView_TopFrame
    CenterFrame			= MainWindow_BgView_CenterFrame
    BottomFrame			= MainWindow_BgView_BottomFrame
    OKButton 			= MainWindow_BgView_OKButton
    CancleButton 		= MainWindow_BgView_CancleButton
    Title 				= MainWindow_BgView_Title
end

function ClearWindow()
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

function ConfigMessage()
    MessageInfo:rtClear()
    MessageHeight = MessageInfo:rtAppendText(ContentInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE)
    Title:setText(TitleInfo)
end

function ConfigButtons()
    OKButton:setText(OkLabel)
    CancleButton:setText(CancleLabel)
    if NeedCancleBtn == false then
        CancleButton:setHide(true)
        OKButton:setX(245)
    else
    	CancleButton:setHide(false)
        OKButton:setX(149)
    end
end

function ConfigViewScale()
	if MessageHeight >= MinHeight then
		MessageHeight 	= MessageHeight + 40
	else
		MessageHeight   = MinHeight
	end
	MessageInfo:setSize(440, MessageHeight)
	MessageInfo:rtClear()
	MessageInfo:rtAppendText(ContentInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE)
	CenterFrame:setSize(499, MessageHeight + ButtonHeight)
	BottomFrame:setY( CenterFrame:getY() + CenterFrame:getHeight() - 2 )
	BgView:setSize( 640, TopFrame:getHeight() + CenterFrame:getHeight() + BottomFrame:getHeight() )
	BgView:setY( (MainWindow:getHeight() - BgView:getHeight())/2 )

	OKButton:setY( BgView:getHeight() - 100 )
	CancleButton:setY( BgView:getHeight() - 100 )
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_MESSAGE_INFO then
        if is:available() then
            GetMessageInfo(is)
        end
    elseif msgid == EVENT_SHOW_MESSAGE_HIDE then
        thisGroup:setHide(true)
    end
end

function GetMessageInfo(is)
    ContentInfo 		= is:readUTF8()
    MessageGroupID 		= is:readUTF8()
    OkLabel 			= is:readUTF8()
    CancleLabel 		= is:readUTF8()
    NeedCancleBtn 		= is:readBool()
    TitleInfo			= is:readUTF8()
    thisGroup:setHide(false)
end






























