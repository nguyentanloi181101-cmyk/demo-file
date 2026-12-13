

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
    InitView()
    GetSocialFlowerRank()
    AnimateOnShowInitialization()
    AnimationOnShow()



end

function onHide()

end

function onLoad()
	InitRuleView()
    ConfigWindowText()
end

function InitXmlAllText(  )
    
end

function GetSocialFlowerRank()
    local requestData = {}
    requestData[1] = "Social.getFlowerRank"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetSocialFlowerRankCallBack", 1)
end


function onGetSocialFlowerRankCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec..."..ec)
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("onGetSocialFlowerRankCallBack...."..dataJson)
        CreatFlowerRankingList( dataJson )
    else
        ShowErrorCodeMessage(ec)
    end
end

RankCount = 1
function CreatFlowerRankingList( data )
    XCLOG("data.."..data)
    RankCount = 1
    local rankTable = json4lua_decode(data)
    MainWindow_RightPartWindow_selfInfoWindow_name:setText(GetDataFromDataCenterByKey("UserArchive&&player_info&&customName"))
    if rankTable.point == nil then
        rankTable.point = 0
    end
    MainWindow_RightPartWindow_selfInfoWindow_flowerCount:setText(" X  "..tostring(rankTable.point))
    if rankTable.egg == nil then
        rankTable.egg = 0
    end
    MainWindow_RightPartWindow_selfInfoWindow_eggCount:setText(" X  "..tostring(rankTable.egg))
    MainWindow_RightPartWindow_RightPartListView:deleteAllSubView()
    local rankListData = rankTable.rank
    if rankListData == nil then
        rankListData = {}
    end
    local posY = 0
    local cellCount = #rankListData
    if cellCount < 6 then
        cellCount = 6
    end
    for i=1,cellCount do
        AddOneFlowerRankingCell( posY , rankListData[i] )
        posY = posY + 80
    end
    MainWindow_RightPartWindow_RightPartListView:setSize(MainWindow_RightPartWindow_RightPartListView:getWidth(),MainWindow_RightPartWindow_RightPartListView:getHeight())
end

function AddOneFlowerRankingCell( posy , data )
    if data == nil or data == {} then
        data = {}
        data.name = GetMultiLang("ml_FriendManagerWindow&&noPlayerInRanding")
        data.flowerNum = 0
        data.eggNum = 0
    end
    local baseView = AddView(MainWindow_RightPartWindow_RightPartListView, "base", 17, posy, 606, 80, true, false)
    AddImageView(baseView, "bg", 0, 0 ,606, 80, false, false, false, "png/ui/windows/TaskWindow/bg_normal.png")
    AddLabelView(baseView, "rank", 40, 0, 160, 80, AlignLeft, "Default-24", 24, "ffffffff", false, GetMultiLang2("ml_HeroAltarWindow&&ranking_num",1,RankCount))
    AddLabelView(baseView, "name", 150, 0, 160, 80, AlignLeft, "Default-24", 24, "ffffffff", false, data.name)

    if data.flowerNum == nil then
        data.flowerNum = 0
    end
    AddImageView(baseView, "flower", 290, 0, 72, 72, false, false, false, "png/item/other/meigui_01.png")
    AddLabelView(baseView, "count", 370, 0, 160, 80, AlignLeft, "Default-24", 24, "ffffffff", false, "X  "..data.flowerNum)
    if data.eggNum == nil then
        data.eggNum = 0
    end
    AddImageView(baseView, "flower", 440, 0, 72, 72, false, false, false, "png/item/other/jidan_01.png")
    AddLabelView(baseView, "count", 520, 0, 160, 80, AlignLeft, "Default-24", 24, "ffffffff", false, "X  "..data.eggNum)
    RankCount = RankCount + 1
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    thisGroup:addListener("NetWork")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    TimerInitialization()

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
    if msgid == EVENT_GAME_LOG_OUT then

    end
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0 - 640
    local RightPositionXOnHide = 640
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
    MainWindow_LeftPartWindow_DescriptionInfo:setText(GetMultiLang("ml_FriendManagerWindow&&flowerList"))
    MainWindow_RightPartWindow_selfInfoWindow_title:setText(GetMultiLang("ml_FriendManagerWindow&&selfInfo"))
end


function InitView()
    LeftPartView = MainWindow_LeftPartWindow
    RightPartView = MainWindow_RightPartWindow
end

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

function OnGoBackButtonPressed( self )
    ShowWindowByName("FriendManagerWindow",true)
end


function OnGoRuleButtonPressed( self )
	MainWindow_RuleView:setHide(false)
end


function OnCloseRuleButtonPressed( self )
	MainWindow_RuleView:setHide(true)
end



function InitRuleView( )
    local str1 = GetMultiLang("ml_FriendManagerWindow&&flowerListRule1")
    local str2 = GetMultiLang("ml_FriendManagerWindow&&flowerListRule2")
    local str3 = GetMultiLang("ml_FriendManagerWindow&&flowerListRule3")
    local str4 = GetMultiLang("ml_FriendManagerWindow&&flowerListRule4")
    local str5 = GetMultiLang("ml_FriendManagerWindow&&flowerListRule5")

    local textHeight = 260

    local parentView = MainWindow_RuleView

    AddLabelView(parentView, "des", 0, textHeight, 640, 6, AlignCenter, "Default-30", 30, "FFFFF43C", false,GetMultiLang("ml_PVEBattleRankWindow&&rule_title"))

    textHeight = textHeight + 20

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "FF7E1C11", false, str1 )
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 10

    local tmpRt2 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str2 )
    tmpRt2:rtClear()
    tmpH = tmpRt2:rtAppendText(str2, "Default-22", 22, "ffffffff")
    tmpRt2:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 10

    local tmpRt3 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str3 )
    tmpRt3:rtClear()
    tmpH = tmpRt3:rtAppendText(str3, "Default-22", 22, "ffffffff")
    tmpRt3:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 10

    local tmpRt4 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str4 )
    tmpRt4:rtClear()
    tmpH = tmpRt4:rtAppendText(str4, "Default-22", 22, "ffffffff")
    tmpRt4:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 10

    local tmpRt5 = AddRichTextView( parentView, "des", 120, textHeight, 400, 0, true,"Default-22", 22, "ffffffff", false, str5 )
    tmpRt5:rtClear()
    tmpH = tmpRt5:rtAppendText(str5, "Default-22", 22, "ffffffff")
    tmpRt5:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 10
end














