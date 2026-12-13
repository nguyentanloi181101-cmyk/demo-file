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
QuestionEditor = nil
InfoView = nil
InfoViewPosX = 0
InfoViewPosY = 0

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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigWindowStatus()
end

function onHide()
    ClearWindow()
end

function onLoad()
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
    if msgid == EVENT_SEND_HEROID then
        if is:available() then
            HeroID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    InfoView = MainWindow_RightPart_InfoView
    QuestionEditor = MainWindow_RightPart_InfoView_QuestionEditor
    QuestionHint = MainWindow_RightPart_InfoView_QuestionHint
    ClickHint = MainWindow_RightPart_InfoView_ClickHint
    InfoViewPosX = InfoView:getX()
    InfoViewPosY = InfoView:getY()
end

function ClearWindow()
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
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

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function ConfigWindowStatus()
    MainWindow_RightPart_InfoView_SendButton:setText(GetMultiLang("ml_GeneralLang&&send"))
    MainWindow_LeftPart_DescriptionInfo:setText(GetMultiLang("ml_SetupWindow&&customer_service"))
    QuestionHint:setText(GetMultiLang("ml_GeneralLang&&question_hint"))
    ClickHint:setText(GetMultiLang("ml_GeneralLang&&click_to_write"))
    QuestionEditor:setText("")
    ClickHint:setHide(false)
    ClickHint:setEnable(false)
end

function OnQuestionKeyboardShow()
    ClickHint:setHide(true)
    XCLOG("ok in OnQuestionKeyboardShow： " .. QuestionEditor:getText())
    InfoView:setPositionTrans(InfoViewPosX, InfoViewPosY, InfoViewPosX, InfoViewPosY-80, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
end

function OnQuestionKeyboardHide()
    InfoView:setPositionTrans(InfoViewPosX, InfoViewPosY-80, InfoViewPosX, InfoViewPosY, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
end

function OnSendQuestion(self)
    local questionInfo = QuestionEditor:getText()
    if questionInfo == "" or questionInfo == nil then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&hint_to_write_question") ,nil,nil,nil,nil,false )
        return
    end
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Mail.feedback"
    DataTable[2] = { QuestionEditor:getText() }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "HandleJson For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSentCallback", 1)
end

function OnSentCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        QuestionEditor:setText("")
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&send_question_success") ,nil,nil,nil,nil,false )
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















