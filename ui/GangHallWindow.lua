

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

BTN_TYPE_COPY = "copy"
BTN_TYPE_LINK = "link"

LastWindowName            = nil

OfficialData = {}

OfficialData[1] = {}
OfficialData[1].label1 = "您的UID："
OfficialData[1].label2 = "xxxxxxx"
OfficialData[1].btnType = BTN_TYPE_COPY

OfficialData[2] = {}
OfficialData[2].label1 = "官方客服QQ: "
OfficialData[2].label2 = "800059067"
OfficialData[2].btnType = BTN_TYPE_COPY

OfficialData[3] = {}
OfficialData[3].label1 = "官方QQ群: "
OfficialData[3].label2 = "113766241"
OfficialData[3].btnType = BTN_TYPE_COPY

OfficialData[4] = {}
OfficialData[4].label1 = "官方微信号: "
OfficialData[4].label2 = "ttmengxia"
OfficialData[4].btnType = BTN_TYPE_COPY

OfficialData[5] = {}
OfficialData[5].label1 = "客服电话: "
OfficialData[5].label2 = "010-59718430"
OfficialData[5].btnType = BTN_TYPE_COPY

OfficialData[6] = {}
OfficialData[6].label1 = "客服邮箱: "
OfficialData[6].label2 = "ttmx@weiyouxi.com"
OfficialData[6].btnType = BTN_TYPE_COPY

OfficialData[7] = {}
OfficialData[7].label1 = "官方微博: "
OfficialData[7].label2 = "http://weibo.com/u/3979714112"
OfficialData[7].btnType = BTN_TYPE_LINK

OfficialData[8] = {}
OfficialData[8].label1 = "官方论坛: "
OfficialData[8].label2 = "http://bbs.18183.com/forum-tiantianmengxia-1.html"
OfficialData[8].btnType = BTN_TYPE_LINK


TopBtnOnImgs = {}
GangHallAllViews = {}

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
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)

    InitView()
    InitBg()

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
	    WantOpenWindowName = nil
	end
end



function onHide()


    local channelID = getConfig("channel")
    if (channelID == CHANNEL_APP_STORE) then
        HideiAdBanner()
    end

end

function onLoad()
	GeneralInitialization()

end


function ClearWindow()
    NoticeListView:deleteAllSubView()
end




function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    RightPartView = MainWindow_RightPart
    LeftPartView = MainWindow_LeftPart



    TopBtnOnImgs = {}
    TopBtnOnImgs[1] = MainWindow_RightPart_TopBtnOnImg1 
    TopBtnOnImgs[2] = MainWindow_RightPart_TopBtnOnImg2
    TopBtnOnImgs[3] = MainWindow_RightPart_TopBtnOnImg3 

    GangHallAllViews = {}
    GangHallAllViews[1] = MainWindow_RightPart_JoinGangView
    GangHallAllViews[2] = MainWindow_RightPart_SearchGangView
    GangHallAllViews[3] = MainWindow_RightPart_CreateGangView



    MainWindow_RightPart_CreateGangView_ChangeIconBtnLabel:setEnable(false)
    MainWindow_RightPart_CreateGangView_ChangeConditionBtnLabel:setEnable(false)
    MainWindow_RightPart_CreateGangView_CreateGangLabel:setEnable(false)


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


function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypePVPFairyland )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

end

function InitView()




end

function AddItemToList()

    local listBgWidth = 571
    local listBgHeight = 124
    local gapX = 20
    local gapY = 20

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 1



    local arr = OfficialData

    local len = 2

    local i = 1
    local j = 1

    for k=1, len do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

end


function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)

    XCLOG("AddOneItem >>>>  " .. key)

    --  local AlignCenter = 2
    local fontType = "Default-30"
    local fontSize = 30
    local fontColor = "ffffffff"

    local fontType2 = "Default-24"
    local fontSize2 = 24

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


    local baseview = AddView( RightPartView, "itembaseview" .. key,  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    AddImageView(baseview, "bg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/official_list_bg.png")

    local btnLabel = nil
    if (data.btnType == BTN_TYPE_COPY) then
        btnLabel = "复制"
    elseif (data.btnType == BTN_TYPE_LINK) then
        btnLabel = "访问"
    end

    local btn = AddButtonView( baseview, key, 395, 28,  151,  72, "onListBtnClick", fontType, fontSize, fontColor, false, btnLabel, "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png")
    btn:setDefaultClick(false)

    data.richText = AddRichTextView( baseview, "tipInfo", 15, 5, 370, 110, true,fontType2, fontSize2, fontColor, false, data.label1 .. data.label2 )

end

function onListBtnClick(btn)

    local index = tonumber(btn:getTag())
    local data = OfficialData[index]

    if (data.btnType == BTN_TYPE_COPY) then
        CopyText(data.label2)

    elseif (data.btnType == BTN_TYPE_LINK) then
        openUrl( data.label2 )
    end

end

function CopyText(text)

    copyToSystemPasteBoard(text)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "复制成功" )
    bos:writeInt( 1 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")

end

function OnTopBtnClick( btn )
    local tag = btn:getTag()
    local index = tonumber(tag)

    local len = #TopBtnOnImgs
    for i=1, len do 
        if (i == index) then
            HideSubViewByIndex(i, false)
        else
            HideSubViewByIndex(i, true)
        end
    end

end

function HideSubViewByIndex( index, flag )

    if (index == 1) then
        HideJoinGangView(flag)
    elseif (index == 2) then
        HideSearchGangView(flag)
    elseif (index == 3) then
        HideCreateGangView(flag)
    end
end

function HideJoinGangView( flag )
    TopBtnOnImgs[1]:setHide(flag)
    GangHallAllViews[1]:setHide(flag)
end

function HideSearchGangView( flag )
    TopBtnOnImgs[2]:setHide(flag)
    GangHallAllViews[2]:setHide(flag)
end

function HideCreateGangView( flag )
    TopBtnOnImgs[3]:setHide(flag)
    GangHallAllViews[3]:setHide(flag)
end

function ShowTopBtnOn( index )
    for i=1, 3 do
        if (i == index) then
            TopBtnOnImgs[i]:setHide(false)
        else
            TopBtnOnImgs[i]:setHide(true)
        end
    end
end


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
    end
end
































