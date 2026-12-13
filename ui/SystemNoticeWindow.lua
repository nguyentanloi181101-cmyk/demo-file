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

NoticeListView            = nil
ListVGap                  = 20
NoticeListRowY            = 0

FONT_TYPE = "Default-20"
FONT_SIZE = 20
IsShown = false

--type : 1公告，2更新，3维护
noticeTable         = {}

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    ConfigNoticeList()
    CheckBindingAccount()
    NoticeListView:setHide(false)
    DetailView:setHide(true)
    ShowSysytemNotiveTime()
end

function onHide()
    if IsBindingAccount == false then
        local bos = ByteArrayOutputStream()
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_CONTINIOUSLOGIN_WINDOW, bis ,"HomeWindow")    
    end
    
    thisGroup:ReleaseAllDynamicImage()
    HideSysytemNotiveTime()
end

function onLoad()
    thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitViewTarget()
end

function InitViewTarget()
    NoticeListView = MainWindow_NoticeList
    TopNotice      = MainWindow_TopNotice
    DetailView     = MainWindow_DetailView
    DetailInfoView = MainWindow_DetailView_DetailInfoView
    DetailTypeIcon = MainWindow_DetailView_DetailTypeIcon
    TitleInfo      = MainWindow_DetailView_TitleInfo
    MainWindow_TimeLabelTitle:setText(GetMultiLang("ml_GeneralLang&&currentServerTimeTitle")) 
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function CloseClickedFunction()
    if IsBindingAccount == false then
        sendEvent( EVENT_SYSTEM_NOTICE_IS_SHOWN, nil , "HomeWindow",true )
    end
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function onScrollUpClicked()
    NoticeListView:scrollToTop()
end

function ConfigNoticeList()
    local channel = getChannel()
    if IsShown == false then
        ItemWidth       = 593
        ItemHeight      = 154
        NoticeListRowY  = 0
        GapY            = 10
        local noticeLen = #noticeTable
        for i=1, noticeLen do
            if noticeTable[i].type ~= "5" then
                renderNoticeInfo(noticeTable[i],i)
                if tonumber(noticeTable[i].isTop) == 0 then
                    NoticeListRowY = NoticeListRowY + ItemHeight + GapY
                end
            end
        end
        IsShown         = true
    end
    NoticeListView:setSize(NoticeListView:getWidth(), NoticeListView:getHeight())
end

IsBindingAccount = false
function CheckBindingAccount()
    local channel = getChannel()
    local noticeLen = #noticeTable
    IsBindingAccount = false
    MainWindow_MessageWindow:setHide(true)
    for i=1, noticeLen do
        if (noticeTable[i].type == "5") and (IsTourialAccount == "-1") and (channel == CHANNEL_WIN_PHONE_8_BRAZIL) then
            ShowMessage( "title", " bind account" , "Dear player.Your account is Guest now,in order to your game role safety ,please bind your account and password." )
            IsBindingAccount =  true
        end
    end
end

function ShowMessage( title , buttonText ,info )
    MainWindow_MessageWindow:setHide(false)
    MainWindow_MessageWindow_BgView_Title:setText(title)
    MainWindow_MessageWindow_BgView_OKMessageButton:setText(buttonText)
    MainWindow_MessageWindow_BgView_MessageInfo:rtClear()
    local rtHeight = MainWindow_MessageWindow_BgView_MessageInfo:rtAppendText(info, "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
    MainWindow_MessageWindow_BgView_MessageInfo:setSize(MainWindow_MessageWindow_BgView_MessageInfo:getWidth(),rtHeight)

    MainWindow_MessageWindow_BgView_CenterFrame:setSize(499,rtHeight+180)
    MainWindow_MessageWindow_BgView_BottomFrame:setY(MainWindow_MessageWindow_BgView_CenterFrame:getY() + rtHeight + 180)
    MainWindow_MessageWindow_BgView_OKMessageButton:setY(MainWindow_MessageWindow_BgView_CenterFrame:getY() + rtHeight+100)

    local topLen = MainWindow_MessageWindow_BgView_TopFrame:getHeight()
    local centerLen = rtHeight+180
    local bottomLen = MainWindow_MessageWindow_BgView_BottomFrame:getHeight()
    local bgViewY = ( 960 - topLen - centerLen - bottomLen )/2
    MainWindow_MessageWindow_BgView:setY( bgViewY )
end

function OnOKMessageButtonClicked( self )
    XCLOG(" OnOKMessageButtonClicked ..... ")
    sendEvent( EVENT_SEND_BIND_ACCOUNT_MESSAGE, nil , "LoginWindow" , true)
    GameLogout()
    local view = UI:FindGroup("LoginWindow")
    if view==nil then
        view=UI:LoadFromXml("ui/LoginWindow.xml")
    end
    if view~=nil then
        view:setHide(false)
        thisGroup:setHide(true)
    end
end

function renderNoticeInfo( noticeInfo, index )
    if tonumber(noticeInfo.isTop) == 0 then
        local baseView      = AddView( NoticeListView, "baseView", 2, NoticeListRowY, ItemWidth, ItemHeight, false, false )
        local bg            = AddImageView( baseView, "bg", 0, 0, ItemWidth, ItemHeight, false, false, false, "png/ui/windows/SystemNoticeWindow/item_bg.png")
        local typeUrl       = "png/ui/windows/SystemNoticeWindow/type_" .. noticeInfo.type .. ".png"
        local typeIcon      = AddImageView( baseView, "typeIcon", 0, 8, 102, 39, false, false, false, typeUrl)
        local titleLabel    = AddRichTextView( baseView, index, 110, 10, 470, 40, false,"AttrName-Bold", 28, FONT_COLOR_WHITE, false, "")
        DynamicConfigRichTextColor(titleLabel, noticeInfo.title,"AttrName-Bold", 28, FONT_COLOR_WHITE, false, "LinkCallBack")
        if noticeInfo.pic ~= "" and noticeInfo.pic ~= nil then
            local picImage  = AddImageView( baseView, "pic", 1, 58, 590, 91, false, false, false, noticeInfo.pic)
        else
            local infoLabel = AddRichTextView( baseView, index, 10, 57, 570, 90, false,"AttrName-Bold", 22, FONT_COLOR_TOOTH_WHITE, false, "")
            DynamicConfigRichTextColor(infoLabel, noticeInfo.summary, "AttrName-Bold", 22, FONT_COLOR_TOOTH_WHITE, nil, "LinkCallBack")
        end
        if noticeInfo.content ~= "" and noticeInfo.content ~= nil then
            local typeIcon  = AddImageView( baseView, "checkIcon", 500, 3, 82, 54, false, false, false, "png/ui/windows/SystemNoticeWindow/check_btn.png")
            local clickBtn  = AddButtonView( baseView, index, 0, 0, ItemWidth, ItemHeight, "OnCheckDetail", "", 10, "", false)
            clickBtn:setDefaultClick(false)
        end
    elseif tonumber(noticeInfo.isTop) == 1 then
        local channel = getChannel()
        if NoticeSystemTimeShowChannels[channel] == true then
            XCLOG("NoticeSystemTimeShowChannels 。。。。。。 ")
        else
            TopNotice:setTag(index)
            DynamicConfigRichTextColor(TopNotice, noticeInfo.summary, "AttrName-Bold", 22, FONT_COLOR_TOOTH_WHITE, false, "LinkCallBack")
        end
    end
end

ServerTime = 0
function ShowSysytemNotiveTime()
    local channel = getChannel()
    if NoticeSystemTimeShowChannels[channel] == true then
        SystemTimeRun()
        MainWindow_TopNotice:setHide(true)
        MainWindow_TimeLabel:setHide(false)
        MainWindow_TimeLabelTitle:setHide(false)
        SysytemNotiveTimer = RegistTimerEvent(1.0 , SystemTimeRun , nil)
        EnableTimer(SysytemNotiveTimer)
    else
        MainWindow_TopNotice:setHide(false)
        MainWindow_TimeLabel:setHide(true)
        MainWindow_TimeLabelTitle:setHide(true)
    end
end

function HideSysytemNotiveTime()
    local channel = getChannel()
    if NoticeSystemTimeShowChannels[channel] == true then
        DisableTimer(SysytemNotiveTimer)
        SysytemNotiveTimer = nil
    end
    
end

function SystemTimeRun( ft )
    local Y , M , D , h , m , s , w= DataCenterGetBrokenDownServerTime()
    MainWindow_TimeLabel:setText(GetMultiLang2("ml_GeneralLang&&time",6, Y , M , D , h , m , s ))
end

function OnCheckDetail(self)
    local index = tonumber(self:getTag())
    NoticeListView:setHide(true)
    DetailView:setHide(false)
    ConfigDetailInfo(index)
end

function ConfigDetailInfo(index)
    local contentLabel  = nil
    local currentNotice = noticeTable[index]
    DetailInfoView:deleteAllSubView()
    local typeUrl       = "png/ui/windows/SystemNoticeWindow/type_" .. currentNotice.type .. ".png"
    thisGroup:RetainDynamicImage(typeUrl)
    DetailTypeIcon:setImage(typeUrl)
    DynamicConfigRichTextColor(TitleInfo, currentNotice.title,"AttrName-Bold", 28, FONT_COLOR_WHITE, false, "LinkCallBack")
    if currentNotice.pic ~= "" and currentNotice.pic ~= nil then
        local picImage  = AddImageView( DetailInfoView, "pic", 0, 0, 590, 91, false, false, false, currentNotice.pic)
        contentLabel    = AddRichTextView( DetailInfoView, index, 17, 115, 560, 420, false,"Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, "")
        DynamicConfigRichTextColor(contentLabel, currentNotice.content, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, "LinkCallBack")
    else
        contentLabel    = AddRichTextView( DetailInfoView, index, 17, 25, 560, 520, false,"Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, "")
        DynamicConfigRichTextColor(contentLabel, currentNotice.content, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, "LinkCallBack")
    end
end

function OnClosedDetailView(self)
    NoticeListView:setHide(false)
    DetailView:setHide(true)
end

function LinkCallBack( self )
    local index     = tonumber(self:getTag())
    local linkInfo  = noticeTable[index].link
    local linkTable = {}
    XCLOG("LinkCallBack index " .. index)
    XCLOG("LinkCallBack in " .. "[" .. linkInfo .. "]")
    if linkInfo ~= "" and linkInfo ~= nil then
        linkTable   = lua_string_split(linkInfo, ":")
        XCLOG("LinkCallBack 1" .. tostring(linkTable[1]))
        XCLOG("LinkCallBack 2" .. tostring(linkTable[2]))
        if tostring(linkTable[1]) == "id" then
            for i, currentNotice in ipairs(noticeTable) do
                if tonumber(currentNotice.id) == tonumber(linkTable[2]) then
                    NoticeListView:setHide(true)
                    DetailView:setHide(false)
                    ConfigDetailInfo(i)
                    break
                end
            end
        elseif tostring(linkTable[1]) == "window" then
            ShowWindowByName(tostring(linkTable[2]), true)
            XCLOG("LinkCallBack " .. tostring(linkTable[2]))
        end
    end
end
-- *************************************************
-- onEvent Functions
-- *************************************************
IsTourialAccount    = false
function onEvent(msgid, is)
   	if msgid == EVENT_SYSTEM_NOTICE_INFO then
        if is:available() then
            ConfigNoticeInfo( is )
        end
    elseif msgid == EVENT_SEND_TOURIAL_ACCOUNT_FLAG then
        if is:available() then
            IsTourialAccount = is:readUTF8()
            XCLOG("EVENT_SEND_TOURIAL_ACCOUNT_FLAG ... "..IsTourialAccount)
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        IsShown    = false
        NoticeListView:deleteAllSubView()
    end
end

function ConfigNoticeInfo( is )
    local json  = is:readUTF8()
    XCLOG("noticeTable: " .. json)
    noticeTable = json4lua_decode(json)
    table.sort(noticeTable,SortInfoByType)
end

function SortInfoByType(a,b)
    if a.sortId == nil then
        a.sortId = 0
    end
    if b.sortId == nil then
        b.sortId = 0
    end
    return a.sortId > b.sortId
end
