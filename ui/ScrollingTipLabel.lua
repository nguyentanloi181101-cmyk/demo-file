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

LabelViewPositionX = nil
ShowingTipInfo = nil
ShowingTipType = nil
PosType = nil
PositionTransID = nil
DelayEventID = nil
ValueTransID = nil
XPosition = nil
YPositionUp = nil
YPositionDown = nil
UserNoticeData = nil
HasCalledUserNotice = false

FONT_TYPE = "Default-20"
FONT_SIZE = 20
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
    ClearTransID()
    ShowLabel()
end

function onHide()
    HasCalledUserNotice = false
    ClearTransID()
end

function ClearTransID()
    cancelViewAnimation(PositionTransID)
    PositionTransID = nil
    cancelViewAnimation(DelayEventID)
    DelayEventID = nil
    cancelViewAnimation(ValueTransID)
    ValueTransID = nil
    ShowingTipInfo = nil
end

function onLoad()
    thisGroup:addListener("NetWork")
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    UserNoticeData = {}
    XPosition = LabelView_TipLabel:getX()
    YPositionUp = LabelView:getY()
    YPositionDown = LabelView:getY() + 115
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_SCROLLING_TIP then
        WindowTipInfo = is:readUTF8()
        WindowTipType = tonumber(is:readUTF8())
        PosType = tonumber(is:readUTF8())
        thisGroup:setHide(false)
    elseif msgid == EVENT_HIDE_SCROLLING_TIP then
        thisGroup:setHide(true)
    elseif msgid == EVENT_GAME_LOG_OUT then
        HideScrollingTip()
    end
end  

function ConfigLabelInfo()
    LabelView_TipLabel:rtClear()
    local hasUserNotice         = false
    local itemColor             = 0

    if HasCalledUserNotice == false then
        local newUserNoticeData = {}
        HasCalledUserNotice     = true
        local userNoticeJson    = DataCenterGetUserArchiveObjectString("UserArchive&&user_notice")
        XCLOG("OK SHOW userNoticeJson " .. userNoticeJson)
        if userNoticeJson ~= nil then
            newUserNoticeData   = json4lua_decode(userNoticeJson)
        end
        for i,currentNewNotice in ipairs(newUserNoticeData) do
            table.insert(UserNoticeData, currentNewNotice)
        end
        newUserNoticeData       = nil
        newUserNoticeData       = {}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_notice", json4lua_encode({}))
    end
    XCLOG("OK SHOW UserNoticeData  ".. json4lua_encode(UserNoticeData))
    for i,currentNotice in ipairs(UserNoticeData) do
        hasUserNotice           = true
        ShowingTipType          = SCROLLING_TIP_SYSTEM
        if currentNotice.eventId == 1 then
            local cardName      = ""
            local cardNameJson  = DataCenterGetUserArchiveObjectString("card_base&&" .. currentNotice.params.cardId .. "&&name")
            if cardNameJson ~= nil then
                cardName        = json4lua_decode(cardNameJson)
                itemColor       = GetCardBaseInfoById(currentNotice.params.cardId, "talent")
                ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_calling_hero", 3, currentNotice.params.name, GetCardColorByTalent(itemColor), cardName )
                DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
            else
                ShowingTipInfo  = ""
            end
        elseif currentNotice.eventId == 2 then
            local itemName      = ""
            local boxName       = ""
            local itemNameJson = DataCenterGetUserArchiveObjectString("item_base&&" .. currentNotice.params.itemId .. "&&name")
            if itemNameJson ~= nil then
                itemName        = json4lua_decode(itemNameJson)
                itemColor       = GetItemBaseInfoById(currentNotice.params.itemId, "color")
            end
            
            local boxNameJson   = DataCenterGetUserArchiveObjectString("item_base&&" .. currentNotice.params.boxId .. "&&name")
            if boxNameJson ~= nil then
                boxName         = json4lua_decode(boxNameJson)
            end

            ShowingTipInfo      = GetMultiLang2("ml_ScrollingTipLabel&&tip_open_box", 4, currentNotice.params.name, boxName, GetFontColorByQuality(itemColor), itemName )
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        elseif currentNotice.eventId == 3 then
            local itemName      = ""
            local itemNameJson  = DataCenterGetUserArchiveObjectString("item_base&&" .. currentNotice.params.itemId .. "&&name")
            if itemNameJson ~= nil then
                itemName        = json4lua_decode(itemNameJson)
                itemColor       = GetItemBaseInfoById(currentNotice.params.itemId, "color")
            end

            ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_firstpay", 3, currentNotice.params.name, GetFontColorByQuality(itemColor), itemName )
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        elseif currentNotice.eventId == 4 then
            
            XCLOG("OK SHOW currentNotice.params.preCardId " .. currentNotice.params.cardId)
            local preCardName       = ""
            local preCardNameJson   = DataCenterGetUserArchiveObjectString("card_base&&" .. currentNotice.params.preCardId .. "&&name")
            local starLevel         = DataCenterGetUserArchiveObjectString("card_base&&" .. currentNotice.params.cardId .. "&&starLevel")
            if preCardNameJson ~= nil then
                preCardName         = json4lua_decode(preCardNameJson)
            end
            if tonumber(starLevel) < 6 then
                ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_upgrade_hero", 2, currentNotice.params.name, preCardName)
            else
                ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_upgrade_hero_feisheng", 3, currentNotice.params.name, preCardName, tonumber(starLevel))
            end
            
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        elseif currentNotice.eventId == 5 then
            local itemName      = ""
            local itemNameJson  = DataCenterGetUserArchiveObjectString("item_base&&" .. currentNotice.params.itemId .. "&&name")
            if itemNameJson ~= nil then
                itemName        = json4lua_decode(itemNameJson)
                itemColor       = GetItemBaseInfoById(currentNotice.params.itemId, "color")
            end

            ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_upgrade_equip", 3, currentNotice.params.name, GetFontColorByQuality(itemColor), itemName )
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        elseif currentNotice.eventId == 6 then
            local cardName      = ""
            local cardNameJson  = DataCenterGetUserArchiveObjectString("card_base&&" .. currentNotice.params.cardId .. "&&name")
            if cardNameJson ~= nil then
                cardName        = json4lua_decode(cardNameJson)
                itemColor       = GetCardBaseInfoById(currentNotice.params.cardId, "talent")
            end

            ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_upgrade_skill", 3, currentNotice.params.name, GetCardColorByTalent(itemColor), cardName )
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        elseif currentNotice.eventId == 7 then
            local battleName      = ""
            local battleNameJson  = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. currentNotice.params.missionId .. "&&name")
            if battleNameJson ~= nil then
                battleName        = json4lua_decode(battleNameJson)
            end

            ShowingTipInfo  = GetMultiLang2("ml_ScrollingTipLabel&&tip_alliance_battle", 2, currentNotice.params.allianceName, battleName )
            DynamicConfigRichTextColor( LabelView_TipLabel, ShowingTipInfo, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false)
        end
        table.remove(UserNoticeData,i)
        break
    end
    if hasUserNotice == false then
        ShowingTipInfo = WindowTipInfo
        ShowingTipType = SCROLLING_TIP_SYSTEM
        LabelView_TipLabel:rtAppendText( WindowTipInfo, FONT_TYPE, FONT_SIZE, "ffffffff", "" )
    end

    if ShowingTipInfo == nil or ShowingTipInfo == "" then
        return
    end
    --[[if ShowingTipType == SCROLLING_TIP_SYSTEM then
        LabelView_TipLabel:setColor("ffcc0000")
    elseif ShowingTipType == SCROLLING_TIP_FUNCTION then
        LabelView_TipLabel:setColor("FFDE6B26")
    elseif ShowingTipType == SCROLLING_TIP_WINDOW then
        LabelView_TipLabel:setColor("ffffffff")
    end--]]
end

function ShowLabel()
    ConfigLabelInfo()
    if ShowingTipInfo == nil or ShowingTipInfo == "" then
        HideGroup()
    else
        AnimateOnShowInitialization()
        AnimationOnShow()
    end
end

function AnimateOnShowInitialization()
	LabelViewPositionX = XPosition

	local RightPositionXOnHide = sw
	LabelView_TipLabel:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    local currentYPosition = YPositionUp
    if PosType == 2 then
        currentYPosition = YPositionDown
    end
    LabelView:setY(currentYPosition)
	PositionTransID = LabelView_TipLabel:setPositionTrans(LabelView_TipLabel:getX(), 0, LabelViewPositionX, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "onShowComplete", 0)
end

function onShowComplete()
    DelayEventID = LabelView:setDelayEvent(2.0, "StartTransLabel", 0)
end

function StartTransLabel()
    local textWidth = 0
    if ShowingTipInfo ~= nil then
        textWidth = LabelView_TipLabelWidth:checkLabelStrWidth(ShowingTipInfo)
    end
    ValueTransID = LabelView_TipLabel:setValueTrans(-textWidth, LabelViewPositionX, TWEEN_TYPE_LINEAR, TWEEN_TYPE_LINEAR, textWidth*0.8/40, 0, "", "GoToXPositionTrans", "AfterPositionTrans", 0)
end

function GoToXPositionTrans(ft, c, ud)
    LabelView_TipLabel:setX(c)
end

function AfterPositionTrans(ft, c, ud)
    ShowLabel()
end

-- *************************************************
-- onEvent Functions
-- *************************************************


































