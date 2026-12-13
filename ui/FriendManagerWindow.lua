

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
MsgPointViewId = nil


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
    InitData()
    
    -- InitView()

    -- AnimateOnShowInitialization()
    -- AnimationOnShow()

end

function onHide()

end

function onLoad()
	GeneralInitialization()


    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    InitXmlAllText()

    ConfigWindowText()
end

function InitXmlAllText(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_FriendManagerWindow&&friendTitle"))
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    NewMsgIconView = MainWindow_RightPart_NewMsgIcon
    NewMsgIconView:setTouchEnable(0)
    --NewMsgNum = MainWindow_RightPart_NewMsgIcon_MsgNum

    MsgPointViewId = CreateRedPointView(NewMsgIconView, 0)

    --NewMsgIconView:setHide(true)

    thisGroup:addListener("NetWork")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_SHOW_FRIEND_MSG_COUNT, EVENT_SHOW_FRIEND_MSG_COUNT)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_MSGS, EVENT_BACKENDCOMM_GOT_NEW_MSGS)



    TimerInitialization()

    local channelId = getChannel()
    if IsShowFunctionThrowFlowerAndEgg(ChannelId) == false then
        MainWindow_RightPart_FlowerRankingButton:setHide(true)
    end
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

NewMsgCount = 0
function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_FRIEND_MSG_COUNT then
        XCLOG("EVENT_SHOW_FRIEND_MSG_COUNT ")

        local count = is:readInt()
        NewMsgCount = NewMsgCount + count
        RefreshMsgCount(NewMsgCount)

        SendMsgCount()

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG(" FriendManager  EVENT_GAME_LOG_OUT ")
        ChangeRedPointNumByViewId(MsgPointViewId, 0)
        NewMsgCount = 0
        SendMsgCount()

        --NewMsgIconView:setHide(true)
        --NewMsgCount = 0

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_MSGS then
        XCLOG("EVENT_BACKENDCOMM_GOT_NEW_MSGS")
        local len = is:readInt()
        local tmpType = nil
        local len2 = 0
        for i=1, len do
            tmpType = GetDataCenterInfoTool("UserArchive&&user_msg", is:readUTF8() .. "&&type")
            if (tmpType ~= nil and tmpType ~= 3) then
                len2 = len2 + 1
            end
        end


        NewMsgCount = NewMsgCount + len2
        RefreshMsgCount(NewMsgCount)

        SendMsgCount()

    end
end

function InitData()
    GetUpMegData()
    -- InitMessageData()
end
function GetUpMegData()
    local DataTable = {}
    DataTable[1] = "Msg.viewGeneralsDispatchMsgs"
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetUpMegDataCallBack", 1)
end
function GetUpMegDataCallBack(event , is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
        XCLOG("OK SHOW GetUpMegDataCallBack" .. str)
        local MesDtata = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", json4lua_encode(MesDtata.msg))
    else
        ShowErrorCodeMessage(ec)
    end
    -- InitMessageData()
    InitView()
    AnimateOnShowInitialization()
    AnimationOnShow()

    -- EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE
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
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    if WaitingToGoBack == true then
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
		WaitingToGoBack = false
	else
	    local bos = ByteArrayOutputStream()
	    bos:writeUTF8( WantOpenWindowName )
	    bos:writeBool( false )
	    bos:writeBool( true )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	end
end


function ConfigWindowText()
    MainWindow_RightPart_FriendListButton:setText(GetMultiLang("ml_FriendManagerWindow&&friendList"))
    MainWindow_RightPart_EnemyListButton:setText(GetMultiLang("ml_FriendManagerWindow&&enemyList"))
    MainWindow_RightPart_SearchFriendButton:setText(GetMultiLang("ml_FriendManagerWindow&&searchFriend"))
    MainWindow_RightPart_MessageButton:setText(GetMultiLang("ml_FriendManagerWindow&&friendMsg"))
    MainWindow_RightPart_FlowerRankingButton:setText(GetMultiLang("ml_FriendManagerWindow&&flowerList"))
end




function InitView()

end

--刷新 社交信息红点
function RefreshMsgCount(count)

    ChangeRedPointNumByViewId(MsgPointViewId, count)
end

WaitingToGoBack = false
function OnGoBackButtonPressed()
	WaitingToGoBack = true
    AnimationOnHide()

end

-- *************************************************
-- onEvent Functions
-- *************************************************


function OnButtonPressed(self)
    local buttonID = self:getTag()
    if buttonID == "FriendListButton" then
        WantOpenWindowName = "FriendListWindow"

    elseif buttonID == "EnemyListButton" then

        WantOpenWindowName = "EnemyListWindow"

    elseif buttonID == "SearchFriendButton" then
        WantOpenWindowName = "FriendSearchWindow"

    elseif buttonID == "MessageButton" then

        WantOpenWindowName = "FriendMessageWindow"
        ChangeRedPointNumByViewId(MsgPointViewId, 0)
        --NewMsgIconView:setHide(true)
        NewMsgCount = 0

        SendMsgCount()

    elseif buttonID ==  "FlowerRankingButton" then
        XCLOG("Show Flower RankingList")
        WantOpenWindowName = "FlowerRankingListView"
    end

    if WantOpenWindowName ~= nil then
        AnimationOnHide()
    end
end


function SendMsgCount()
    XCLOG("SendMsgCount    NewMsgCount : " .. NewMsgCount)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(HOME_BUTTON_FRIENDS)
    bos:writeInt( NewMsgCount )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BUTTON_TIP, bis, "HomeWindow" )

end




























