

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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)


    AnimateOnShowInitialization()
    AnimationOnShow()
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )

    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end



function onHide()
    LastWindowName = nil
end


SoulStonrRule = {}
MingJiangRule = {}

function onLoad()
	GeneralInitialization()

    InitXmlAllText()

    MingJiangRule[1] = GetMultiLang("ml_PVEBattleRankWindow&&rule_1")
    MingJiangRule[2] = GetMultiLang("ml_PVEBattleRankWindow&&rule_2")
    MingJiangRule[3] = GetMultiLang("ml_PVEBattleRankWindow&&rule_3")

    SoulStonrRule[1] = GetMultiLang("ml_SoulStoneRuleWindow&&rule1")
    SoulStonrRule[2] = GetMultiLang("ml_SoulStoneRuleWindow&&rule2")
    SoulStonrRule[3] = GetMultiLang("ml_SoulStoneRuleWindow&&rule3")
    SoulStonrRule[4] = GetMultiLang("ml_SoulStoneRuleWindow&&rule4")

end

function InitXmlAllText(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_SoulStoneRuleWindow&&soulStoneRule"))
end


function ClearWindow()
    NoticeListView:deleteAllSubView()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    RightPartView = MainWindow_RightPart
    LeftPartView = MainWindow_LeftPart

    DescriptionInfo = MainWindow_LeftPart_DescriptionPart_DescriptionInfo
    ListView = MainWindow_RightPart_ListView


    TimerInitialization()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function CloseClickedFunction()
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( LastWindowName )
	bos:writeBool( true )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )

end



function AddRule()
    local arr = nil
    if (LastWindowName == "SoulStoneCreateWindow") then

        arr = SoulStonrRule
        DescriptionInfo:setText( GetMultiLang("ml_SoulStoneRuleWindow&&soulStoneRule"))
    else
        arr = MingJiangRule
        DescriptionInfo:setText(GetMultiLang("ml_SoulStoneRuleWindow&&mingJiangRule"))
    end

    ListView:deleteAllSubView()

    local height = 10

    for i=1, 5 do
        if (arr[i] ~= nil) then
            XCLOG("i :  >>> " .. i)
            height = AddOneRule(i, arr[i], height)

            height = height + 20

        end

    end


end


--添加一条规则
function AddOneRule(index, text, height)

    AddLabelView( ListView, "wayLabel", 60, height+2, 60, 20, AlignLeft,"Default-20", 20, FONT_COLOR_WHITE, false, tostring(index) .. "、")

    local tmpRt = AddRichTextView( ListView, "des", 90, height, 480, 0, true,"Default-20", 20, "ffffffff", false, text )
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( text, "Default-20", 20, "ffffffff" )
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    return height + textHeight
end



--返回
function OnGoBackButtonPressed()
	WaitingToGoBack = true
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()
        AddRule()
    end
end
































