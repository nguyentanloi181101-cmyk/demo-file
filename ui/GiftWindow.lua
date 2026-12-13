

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


WantOpenWindowName = nil
CurTargetName = nil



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


--- 获取utf8编码字符串正确长度的方法
-- @param str
-- @return number
function utfstrlen(str)
    local len = #str;
    local left = len;
    local cnt = 0;
    local arr={0,0xc0,0xe0,0xf0,0xf8,0xfc};
    while left ~= 0 do
        local tmp=string.byte(str,-left);
        local i=#arr;
        while arr[i] do
            if tmp>=arr[i] then left=left-i;break;end
            i=i-1;
        end
        cnt=cnt+1;
    end
    return cnt;
end



-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()

    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()
    SearchListShowFlag = false
    DetailInfoFlag = nil
end

function onLoad()
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart

    InviteNameEditor = MainWindow_RightPart_InviteNameEditor

    MainWindow_RightPart_OkLabel:setEnable(false)

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_RightPart_SearchNameInfo:setText(GetMultiLang("ml_GiftWindow&&info1"))
    MainWindow_RightPart_OkLabel:setText(GetMultiLang("ml_BagWindow&&Ok"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_GiftWindow&&info2"))

end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)

    if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    end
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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end



function InitView()
    InviteNameEditor:setText("")
end

CDKMinCount = 5
CDKMaxCount = 13
--点击确定
function OnInviteClick()
    
    CurTargetName = InviteNameEditor:getText()
    local a, num = string.gsub(CurTargetName, "[0-9a-zA_Z]", ".")
    
    -- if (a == nil) then
    --     ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&formatError"), nil, nil, nil, nil, false)
    --     return
    -- elseif (num == nil) then
    --     ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&formatError"), nil, nil, nil, nil, false)
    --     return
    -- elseif (num > 0) then
    --     ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&formatError"), nil, nil, nil, nil, false)
    --     return
    -- end
    
    -- if (string.len(CurTargetName) ~= 13) then
    --     ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&formatError"), nil, nil, nil, nil, false)
    --     return
    -- end
    
    local CDKCount = string.len(CurTargetName)
    if CDKCount <  CDKMinCount or CDKCount >  CDKMaxCount or CDKCount ~= num then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&formatError"), nil, nil, nil, nil, false)
        return
    end


    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.inputCdkey"
    DataTable[2] = {CurTargetName}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnInviteClickEnd", 1)

end

--接口回调
function OnInviteClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnInviteClickEnd  str : " .. str )

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)

        if (tmpTable.flag == 0 and tmpTable.rewards ~= nil) then

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( GetRewardsString(tmpTable.rewards) )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

        elseif (tmpTable.flag == 1) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&unableCode1"), nil, nil, nil, nil, false)

        elseif (tmpTable.flag == 2) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&unableCode2"), nil, nil, nil, nil, false)

        elseif (tmpTable.flag == 3) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&unableCode3"), nil, nil, nil, nil, false)

        elseif (tmpTable.flag == 4) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GiftWindow&&regetTip"), nil, nil, nil, nil, false)

        end

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end

--转换奖品格式 用于显示
function GetRewardsString(tmpTable)

    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end

    return json4lua_encode(tmpData)
end



function OnGoBackButtonPressed()


    WantOpenWindowName = "SetupWindow"
    AnimationOnHide()

end

-- *************************************************
-- onEvent Functions
-- *************************************************































