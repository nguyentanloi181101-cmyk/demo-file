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
end

function onHide()
end

function onLoad()
	GeneralInitialization()
	thisGroup:setHide(true)
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_SHOW_BLACK_SCREEN, EVENT_SHOW_BLACK_SCREEN)
	thisGroup:addListenerMsgRange(EVENT_HIDE_BLACK_SCREEN, EVENT_HIDE_BLACK_SCREEN)
	thisGroup:addListenerMsgRange(EVENT_SHOW_BLACK_SCREEN_DURATION_CUSTOMIZED, EVENT_SHOW_BLACK_SCREEN_DURATION_CUSTOMIZED)
	thisGroup:addListenerMsgRange(EVENT_HIDE_BLACK_SCREEN_DURATION_CUSTOMIZED, EVENT_HIDE_BLACK_SCREEN_DURATION_CUSTOMIZED)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

CallerGroupName = nil
CallbackEventId = nil
--BlackScreenShowing = false
--AutomaticHide = false
function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_BLACK_SCREEN then
	    ShowBlackScreen( 0, SHOW_BLACK_SCREEN_DURATION )
	    CallerGroupName = is:readUTF8()
	    CallbackEventId = is:readInt()
	    	
    elseif msgid == EVENT_HIDE_BLACK_SCREEN then
    	if thisGroup:isHide()==false then
			XCLOG( "Hide Black Screen")
		    HideBlackScreen( HIDE_BLACK_SCREEN_DELAY, HIDE_BLACK_SCREEN_DURATION )
		end
		
	elseif msgid == EVENT_SHOW_BLACK_SCREEN_DURATION_CUSTOMIZED then
		
		local duration = is:readFloat()
		CallerGroupName = is:readUTF8()
		CallbackEventId = is:readInt()
		XCLOG("OK IN BLACK SCREEN ONEVENT   msgid == EVENT_SHOW_BLACK_SCREEN_DURATION_CUSTOMIZED ... duration:" .. duration)
		ShowBlackScreen( 0, duration )
	
	elseif msgid == EVENT_HIDE_BLACK_SCREEN_DURATION_CUSTOMIZED then
	    local duration = is:readFloat()
		CallerGroupName = is:readUTF8()
		CallbackEventId = is:readInt()
		XCLOG("OK IN BLACK SCREEN ONEVENT   msgid == EVENT_HIDE_BLACK_SCREEN_DURATION_CUSTOMIZED ... duration:" .. duration)
		HideBlackScreen( 0, duration )
	elseif msgid == EVENT_GAME_LOG_OUT then
		HideBlackScreen( HIDE_BLACK_SCREEN_DELAY, HIDE_BLACK_SCREEN_DURATION )
    end
end  

function ShowBlackScreen( delay, duration )
	XCLOG("On show black Screen")
	XCLOG( "duration :" .. duration)
    thisGroup:setHide(false)
    MainView_BG:setValueTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, duration, delay, "", "OnAlphaTween", "OnShowTweenComplete", 0)
end

function HideBlackScreen( delay ,duration )
	XCLOG("On hide black Screen")
    MainView_BG:setValueTrans(255, 0, TWEEN_TYPE_LINE , TWEEN_DIR_EASEOUT, duration, HIDE_BLACK_SCREEN_DELAY, "", "OnAlphaTween", "OnHideTweenComplete", 0)
end

function OnAlphaTween( ft, alpha )
--	XCLOG( "Current alpha is : " .. alpha)
    MainView_BG:setFillColorA( alpha )
end

function OnShowTweenComplete( ft, c, ud )
	XCLOG( "OnShowTweenComplete")
	if CallerGroupName~=nil and CallbackEventId~=nil and CallerGroupName~="" and CallbackEventId~="" then
		XCLOG( "CallerGroupName : " .. CallerGroupName)
		XCLOG( "CallbackEventId : " .. CallbackEventId)
		local bos = ByteArrayOutputStream()
    	bos:writeUTF8(thisGroup:getID())
    	local bis = OutputStreamToInputStream(bos)
    	sendEvent( CallbackEventId, bis, CallerGroupName )
    	CallerGroupName = nil
    	CallbackEventId = nil
	end
end

function OnHideTweenComplete( ft, c, ud )
	XCLOG( "Hide Complete")
    MainView_BG:setFillColorA( 255 )
    thisGroup:setHide(true)
    
    if CallerGroupName~=nil and CallbackEventId~=nil and CallerGroupName~="" and CallbackEventId~="" then
		local bos = ByteArrayOutputStream()
    	bos:writeUTF8(thisGroup:getID())
    	local bis = OutputStreamToInputStream(bos)
    	sendEvent( CallbackEventId, bis, CallerGroupName )
    	CallerGroupName = nil
    	CallbackEventId = nil
	end
end
-- *************************************************
-- onEvent Functions
-- *************************************************

































