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

RewardsListView           = nil
ListVGap                  = 20
RewardsTable              = nil
CallBackGroup             = nil
CallBackEvent             = nil
TitleDes                  = nil

MaxHeight                 = 500

FONT_TYPE = "Default-20"
FONT_SIZE = 20
CustomRewardFlag = false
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

end



function ClearWindow()
    CallBackGroup = nil
    RewardsListView:deleteAllSubView()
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

VipBgView = nil
VipSmallBgView = nil
VipTipCloseBtn = nil
--显示vip升级tip
function ShowVipLevelUp(vipLevel)

    thisGroup:setHide(false)

    local width = 485
    local height = 273

    if VipBgView == nil then

        --vip背景 图片 等
        VipBgView = AddView(MainWindow, "VipBgView", 0, 0, 640, 960, false, false)
        AddImageView(VipBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        VipSmallBgView = AddView(VipBgView, "VipSmallBgView", 0, 0, width, height, false, false)
        AddImageView(VipSmallBgView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/VipWindow/vip_tip_bg.png")
        AddImageView(VipSmallBgView, "TipTitleImg", -22, -60, 530, 144, false, false, false, "png/ui/windows/VipWindow/vip_tip_title.png")
        AddImageView(VipSmallBgView, "TipInfoImg", 66, 113, 353, 35, false, false, false, "png/ui/windows/VipWindow/vip_tip_info.png")

        VipLevelImg = AddImageView(VipSmallBgView, "VipLevelImg", 315, -1, 221, 101, false, false, false, "png/ui/windows/VipWindow/vip_tip_level_" .. vipLevel .. ".png")

        AddButtonView( VipSmallBgView, "btn", 94, 185,  297, 72, "GoVipWindow", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_ShowVipTipWindow&&toLook"), "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png", 0)

        VipTipCloseBtn = AddButtonView( VipBgView, "btn", 500, 270,  90, 90, "VipTipCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        VipBgView:setHide(false)

        local vipLevelUrl = "png/ui/windows/VipWindow/vip_tip_level_" .. vipLevel .. ".png"
        thisGroup:RetainImage(vipLevelUrl)
        VipLevelImg:setImage(vipLevelUrl)
    end

    if (vipLevel > 1) then
        VipTipCloseBtn:setHide(false)
    else
        VipTipCloseBtn:setHide(true)
    end


    local tipPosX = MainWindow:getWidth()/2 - VipSmallBgView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - VipSmallBgView:getHeight()/2

    VipSmallBgView:setPosition(tipPosX, tipPosY)

end

--去vip特权
function GoVipWindow()

    if (VipBgView ~= nil) then
        VipBgView:setHide(true)
    end

    thisGroup:setHide(true)

    ShowWindowByName("VipWindow", true)

end

--关闭按钮
function VipTipCloseClick()

    if (VipBgView ~= nil) then
        VipBgView:setHide(true)
    end

    thisGroup:setHide(true)

end
-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_VIP_LEVEL_UP then
        XCLOG("in EVENT_SHOW_VIP_TIP")
        if is:available() then
            local vipLevel = is:readInt()
            ShowVipLevelUp(vipLevel)
        end
        sendEvent( EVENT_SHOW_VIP_LEVEL_UP, nil, "ShopWindow",true )

    end
end
































