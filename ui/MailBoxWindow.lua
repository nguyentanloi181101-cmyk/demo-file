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

LeftPartView            = nil
RightPartView           = nil
LeftPartPositionX       = nil
RightPartPositionX      = nil
MailListView            = nil
MailData                = nil
MailDataTable           = nil
OpenedIDs               = {}
ViewFlags               = {}
HasMail                 = false
MailViewTable           = {}
HasRendered             = false
HasStatisConfiged       = false

FONT_TYPE               = "Default-24"
FONT_SIZE               = 24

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
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    ConfigWindowStatus()
    InitImgResource()
    InitMaildata()
    ConfigMailList()
    AnimationOnShow()
    MailListView:scrollToTop()
end

function onHide()
    ClearWindow()
end

function onLoad()
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function InitViewTarget()
    LeftPartView    = MainWindow_LeftPart
	RightPartView   = MainWindow_RightPart
    MailListView    = MainWindow_RightPart_MailList
    DetailView      = MainWindow_DetailView
    MailTitle       = MainWindow_DetailView_MailTitle
    MailDate        = MainWindow_DetailView_MailDate
    ConfirmButton   = MainWindow_DetailView_ConfirmButton
    MailInfoList    = MainWindow_DetailView_MailInfoList
    NoMailHint      = MainWindow_RightPart_NoMailView_NoMailHint
    DescriptionInfo = MainWindow_LeftPart_DescriptionInfo
end

function ClearWindow()
    OpenedIDs       = {}
    ViewFlags       = {}
    MailViewTable   = {}
    HasMail         = false
    HasRendered     = false
    thisGroup:ReleaseAllDynamicImage()
    MailListView:deleteAllSubView()
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_MAIL then
        if is:available() then
            RefreshMailStatus(is)
        end
    end
end  

function RefreshMailStatus( is )
    local count         = is:readInt()
    XCLOG("RefreshMailStatus: " .. count)
    sendEvent(EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_MAIL, nil, "HomeWindow", true)
end

function ConfigWindowStatus()
    DetailView:setHide(true)
    if HasStatisConfiged == false then
        NoMailHint:setText( GetMultiLang("ml_MailBoxWindow&&no_mails") )
        DescriptionInfo:setText( GetMultiLang("ml_MailBoxWindow&&mail_box") )
        HasStatisConfiged = true
    end
end

function InitImgResource()
    thisGroup:RetainDynamicImage("png/ui/windows/MailBoxWindow/new_mail_bg.png")
    thisGroup:RetainDynamicImage("png/ui/windows/MailBoxWindow/read_mail_bg.png")
    thisGroup:RetainDynamicImage("png/ui/windows/MailBoxWindow/im_mail_bg.png")
end

function InitMaildata()
    MailDataTable       = {}
    MailData            = {}
    local mailDataJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_mail")
    XCLOG("mailDataJson: " .. tostring(mailDataJson))
    if mailDataJson ~= nil then
        MailData        = json4lua_decode(mailDataJson)
    end
    SortMailDataTable()
end

function SortMailDataTable()
    local mailDiskData = ReadDataFromDisk(DISK_DATA_TYPE_MAIL)
    if MailData ~= nil then
        for key in pairs(MailData) do
            if MailData[key] ~= nil then
                    if mailDiskData[ DiskDataKey(key) ] == 1 then
                        MailData[key].status = 1
                    else
                        MailData[key].status = 0
                    end
                    table.insert(MailDataTable,MailData[key])
                end
            end
        table.sort(MailDataTable,SortMailsByID)
    end
end

function SortMailsByID(a,b)
    if a.status ~= b.status then
        return tonumber(a.status) < tonumber(b.status)
    else
        return tonumber(a.id) > tonumber(b.id)
    end
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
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
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)

	LeftPartView:setPosition(-sw, LeftPartView:getY())
	RightPartView:setPosition(sw, RightPartView:getY())
end
function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigMailList()
    MailItemOffsetX     = 0
    MailItemOffsetY     = 0
    MailItemWidth       = 592
    MailItemHeight      = 98
    ListGap             = 10
    HasMail             = false
    for i, key in ipairs(OpenedIDs) do
        MailListView:deleteSubView( tostring(key) )
        MailViewTable[tostring(key)] = nil
    end
    for i, currentData in ipairs(MailDataTable) do
        HasMail         = true
        onRenderMailList(currentData, i)
    end
    if HasMail == true then
        MainWindow_RightPart_NoMailView:setHide(true)
    else
        MainWindow_RightPart_NoMailView:setHide(false)
    end
    HasRendered         = true
    MailListView:setSize(MailListView:getWidth(), MailListView:getHeight())
end

function onRenderMailList( currentMaildata, index)
    local baseView      = nil
    baseView            = MailViewTable[ tostring(currentMaildata.id)]
    if baseView ~= nil then
        baseView:setPosition(MailItemOffsetX, MailItemOffsetY)
        MailItemOffsetY = MailItemOffsetY + MailItemHeight + ListGap
        return
    end
    if HasRendered == true then
        return
    end
    local bgUrl         = ""
    local itemIconUrl   = ""
    baseView            = AddView( MailListView, currentMaildata.id, MailItemOffsetX, MailItemOffsetY, MailItemWidth, MailItemHeight, false, false )
    if HasItems(currentMaildata.items) then
        local itemsTable = {}
        if currentMaildata.flag == 1 then
            bgUrl       = "png/ui/windows/MailBoxWindow/im_mail_bg.png"
        else
            bgUrl       = "png/ui/windows/MailBoxWindow/new_mail_bg.png"
        end
        for key in pairs(currentMaildata.items) do
            local obj   = {}
            obj.id      = key
            obj.count   = currentMaildata.items[key]
            obj.sortId  = GetItemBaseInfoById(key, "sortId")
            table.insert(itemsTable, obj)
        end
        XCLOG("OK SHOW itemsTable !@# " .. json4lua_encode(itemsTable))
        table.sort( itemsTable, SortInfoById )
        currentMaildata.itemsTable = itemsTable
        itemIconUrl     = GetItemImageByID( itemsTable[1].id )
    else
        local diskValue = ReadDataFromDisk(DISK_DATA_TYPE_MAIL, currentMaildata.id)
        if diskValue == 1 then
            bgUrl       = "png/ui/windows/MailBoxWindow/read_mail_bg.png"
        else
            if currentMaildata.flag == 1 then
                bgUrl   = "png/ui/windows/MailBoxWindow/im_mail_bg.png"
            else
                bgUrl   = "png/ui/windows/MailBoxWindow/new_mail_bg.png"
            end
        end
        itemIconUrl     = "png/ui/windows/MailBoxWindow/mail_icon.png"
    end
    local itemBg        = AddImageView( baseView, "itemBg", 0, 0, MailItemWidth, MailItemHeight, false, false, false, bgUrl, true)
    thisGroup:RetainDynamicImage(itemIconUrl)
    local itemIcon      = AddImageView( baseView, "itemIcon", 15, 17, 67, 61, false, false, false, itemIconUrl, true)
    local title         = AddLabelView( baseView, "title", 100, 18, 395, 27, AlignLeft,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, currentMaildata.title )
    local mailDateInfo  = FormatCustomizedTime(currentMaildata.createTime)
    local timeLabel     = AddLabelView( baseView, "time", 100, 54, 200, 27, AlignLeft,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, mailDateInfo )
    local checkIcon     = AddImageView( baseView, "checkIcon", 500, 37, 82, 54, false, false, false, "png/ui/windows/SystemNoticeWindow/check_btn.png")
    local ClickButton   = AddButtonView( baseView, index, 0, 0, MailItemWidth, MailItemHeight, "OnCheckMail", "", 10, "", false)
    ClickButton:setDefaultClick(false)
    MailItemOffsetY     = MailItemOffsetY + MailItemHeight + ListGap

    MailViewTable[ tostring(currentMaildata.id)] = baseView
end

function RefreshMailViewPos()
    MailItemOffsetX     = 0
    MailItemOffsetY     = 0
    local baseView      = nil
    for key in pairs(MailViewTable) do
        baseView        = MailViewTable[key]
        if baseView ~= nil then
            baseView:setPosition(MailItemOffsetX, MailItemOffsetY)
            MailItemOffsetY = MailItemOffsetY + MailItemHeight + ListGap
        end
    end
end

function OnCheckMail( self )
    local tag       = tonumber(self:getTag())
    ConfigMailDetail(tag)
end

function DealWiteSqlLang( lang )
    XCLOG("lang .... " .. lang)
    local cutStr = string.match(lang , "###".. ".+" .."###")
    if cutStr == nil then
        cutStr = ""
    end
    XCLOG("cutStr ... " .. tostring(cutStr))
    local langStr = string.gsub(cutStr , "###" , "")
    XCLOG("langStr ... " .. langStr)
    local targetLang = GetMultiLang("ml_SqlLang&&"..langStr)
    XCLOG("targetLang .... " .. targetLang)
    local returnStr = string.gsub(lang , cutStr , targetLang)
    XCLOG("returnStr .... " .. returnStr)
    return returnStr
end

function ConfigMailDetail( key )
    local listWidth             = 480
    local listPosY              = 0
    local listGap               = 30
    local rewardView            = nil
    local rewardGap             = 0
    local rewardViewHeight      = 90
    local posX                  = 0
    local posY                  = 0
    local index                 = 1

    local currentMaildata   = MailDataTable[key]
    MailTitle:setText(currentMaildata.title)
    local mailDateInfo      = FormatCustomizedTime(currentMaildata.createTime)
    MailDate:setText(mailDateInfo)
    MailInfoList:deleteAllSubView()
    MailInfoList:scrollToTop()
    local contentLabel      = AddRichTextView( MailInfoList, "info", 0, listPosY, listWidth, 0, false,"Default-22", 22, FONT_COLOR_WHITE, false,"")
    local mailDetailInfo = DealWiteSqlLang( currentMaildata.content )
    local contentInfo       = GetMultiLang("ml_MailBoxWindow&&mail_title") .. "\n\n" .. "       " .. mailDetailInfo
    local textHeight        = DynamicConfigRichTextColor(contentLabel, contentInfo, "", 22, FONT_COLOR_BROWN)
    contentLabel:setSize(listWidth, textHeight)
    listPosY                = listPosY + textHeight + listGap
    local signLabel         = AddLabelView( MailInfoList, "sign", 0, listPosY, listWidth - 20, 22, AlignRight,"", 22, FONT_COLOR_BROWN, false, GetMultiLang("ml_MailBoxWindow&&mail_sign") )
    listPosY                = listPosY + 22 + listGap
    

    if HasItems(currentMaildata.items) then
        ConfirmButton:setTag(currentMaildata.id)
        ConfirmButton:setText(GetMultiLang("ml_GeneralLang&&get_btn_label"))

        rewardView          = AddView( MailInfoList, "", 15, listPosY, 450, 90, false, false )
        for i, currentReward in pairs(currentMaildata.itemsTable) do
            local itemData      = GetItemBaseInfoById(currentReward.id)
            local itemBg        = AddImageView( rewardView, "itemBg", posX, posY, 82, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
            local itemImage     = AddImageView( rewardView, "itemImage", posX + 5, posY+5, 72, 72, false, false, false, GetItemImageByID(itemData.id) )
            local countLabel    = AddLabelView( rewardView, "count", posX, posY + 5, 80, 22, AlignRight,"Default-20", 20, FONT_COLOR_WHITE, false, currentReward.count )
            if index%5 == 0 then
                index           = 1
                posX            = 0
                posY            = posY + 95
                rewardGap       = 90
            else
                index           = index + 1
                posX            = posX + 90
                rewardViewHeight = rewardViewHeight + rewardGap
                rewardGap       = 0
            end
        end
        rewardView:setSize(450, rewardViewHeight)
        contentLabel:setEnable(false)
        rewardView:setEnable(false)
    else
        ConfirmButton:setTag(0)
        ConfirmButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
        local diskValue = ReadDataFromDisk(DISK_DATA_TYPE_MAIL, currentMaildata.id)
        XCLOG("diskValue: " .. tostring(diskValue))
        if diskValue ~= 1 then
            WriteDataToDisk(DISK_DATA_TYPE_MAIL, currentMaildata.id, 1)
            local baseView      = MailViewTable[tostring(currentMaildata.id)]
            local bgImage       = baseView:findView("itemBg")
            bgImage:setImage("png/ui/windows/MailBoxWindow/read_mail_bg.png")
        end
    end
    DetailView:setHide(false)
    MailInfoList:setSize(MailInfoList:getWidth(), MailInfoList:getHeight())
end

function FormatCustomizedTime( timeStamp )
    local startYear,startMon,startDay = DataCenterGetBrokenDownCustomizedTime(timeStamp)
    if string.len(startMon) < 2 then
        startMon    = "0" .. startMon
    end
    if string.len(startDay) < 2 then
        startDay    = "0" .. startDay
    end
    return startMon .. "-" .. startDay
end

function OnClosedDetailView( self )
    DetailView:setHide(true)
end

function SortInfoById(a,b)
    if a.sortId == nil then
        a.sortId = 0
    end
    if b.sortId == nil then
        b.sortId = 0
    end
    return a.sortId < b.sortId
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end

function OnMailItemClicked( self )
    ViewFlags = {}
    OpenedIDs = {}
    local tag = tonumber(self:getTag())
    if tag == 0 then
        DetailView:setHide(true)
        return
    else
        table.insert(OpenedIDs,tag)
        RequestOpenMail()
        for i, currentData in ipairs(MailDataTable) do
            if tonumber(currentData.id) == tag then
                table.insert(ViewFlags,i)
                break
            end
        end
    end
end

function OnGetAllRewards( self )
    ViewFlags = {}
    OpenedIDs = {}
    for i, currentData in ipairs(MailDataTable) do
        if currentData.itemId ~= 0 or HasItems(currentData.items) then
            table.insert(OpenedIDs,currentData.id)
            table.insert(ViewFlags,i)
        end
    end
    RequestOpenMail()
end

function RequestOpenMail()
    if #OpenedIDs < 1 then
        return
    end
    MainWindow:setEnable(false)
    local DataTable     = {}
    DataTable[1]        = "Mail.openMails"
    DataTable[2]        = {OpenedIDs}
    paraTableJsonStr    = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnOpenMailCallback", 1)
end

function OnOpenMailCallback(event, is)
    MainWindow:setEnable(true)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        UpdateMailForDataCenter()
        ConfigMailList()
    else
        ShowErrorCodeMessage(ec)
    end
    DetailView:setHide(true)
end

function UpdateMailForDataCenter()
    local len = #OpenedIDs
    local mailDataJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_mail")
    if mailDataJson ~= nil then
        MailData        = json4lua_decode(mailDataJson)
    end
    for i=1,len do
        local count = #MailData
        for k,v in pairs(MailData) do
            if v ~= nil and tonumber(v.id) == tonumber(OpenedIDs[i]) then
                XCLOG("OK SHOW "..tostring(type(k)))
                MailData[k] = nil
            end
        end
    end
    if len > 1 then
        MailListView:scrollToTop()
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_mail", json4lua_encode(MailData))
    for i, currentIndex in ipairs(ViewFlags) do
        MailDataTable[currentIndex].itemId = 0
        MailDataTable[currentIndex].items  = nil
    end
    local mailDataJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_mail")
end

function HasItems( items )
    if items == nil then
        return false
    end
    for key in pairs(items) do
        return true
    end
    return false
end
-- *************************************************
-- onEvent Functions
-- *************************************************


































