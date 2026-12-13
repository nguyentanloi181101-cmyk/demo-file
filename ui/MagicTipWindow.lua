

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

end

function onHide()
    StoneTimerDisableTimer(ActionMainTimer)
end

function onLoad()
	GeneralInitialization()
    ActionParserInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    MagicTipView = MainWindow_MagicTipView
    MagicTipInfoView = MainWindow_MagicTipView_MagicTipSmallView_InfoView
    MagicItemImg = MainWindow_MagicTipView_MagicTipSmallView_ItemImg
    MagicItemName = MainWindow_MagicTipView_MagicTipSmallView_ItemName
    MagicInfoTitle = MainWindow_MagicTipView_MagicTipSmallView_InfoTitle

    HeroStageView = MainWindow_MagicTipView_MagicTipSmallView_HeroStageView
    MagicEffectView = MainWindow_MagicTipView_MagicTipSmallView_MagicEffectView

    TipLineView = MainWindow_MagicTipView_MagicTipSmallView_TipLineView
    TipLineView:setAlpha(150)

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_MagicTipView_MagicTipSmallView_ItemName:setText(GetMultiLang("ml_MagicTipWindow&&name"))
    MainWindow_MagicTipView_MagicTipSmallView_InfoTitle:setText(GetMultiLang("ml_MagicTipWindow&&suitEffect"))
    MainWindow_MagicTipView_MagicTipSmallView_ShowTitle:setText(GetMultiLang("ml_MagicTipWindow&&suitShow"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_SHOW_MAGIC_TIP then
        XCLOG(" onEvent  EVENT_SHOW_MAGIC_TIP")
        ShowMagicTip(is)
    end
end



HeroData = nil
--显示灵符展示
function ShowMagicTip( is )
    thisGroup:setHide(false)
    MagicTipView:setHide(false)

    local key = is:readUTF8()
    magicData = GetDataCenterInfoTool("item_magic", key)

    --基本信息
    local imgUrl = GetItemImageByID(key)
    thisGroup:RetainImage(imgUrl)
    MagicItemImg:setImage(imgUrl)


    local baseName = GetDataCenterInfoTool("item_base", tostring(key) .. "&&name")
    MagicItemName:setText(baseName)
    MagicInfoTitle:setText(GetMultiLang2("ml_MagicTipWindow&&suitShowTitle", 1, magicData.magicName))

    --套装效果
    SetInfoView(magicData)

    --人物展示
    local currLeader = GetDataCenterInfoTool("UserArchive&&player_info", "currLeader")
    HeroData = GetDataCenterInfoTool("card_base", currLeader)
    SetRoleView()

end


--设置灵符信息
function SetInfoView( magicData )
    MagicTipInfoView:deleteAllSubView()

    local textHeight = 0

    for i=2, 5 do

        if (magicData["addition" .. i][1] ~= nil) then

            -- 添加套装属性
            local attribArr = magicData["addition" .. i]
            local len = #attribArr
            local str = ""
            XCLOG("attribArr : " .. json4lua_encode(attribArr))
            XCLOG("attribArr[1] : " .. json4lua_encode(attribArr[1]))

            for j=1, len do
                str = str .. GetAttribAllInfo(attribArr[j][1], attribArr[j][2])
                if (j ~= len) then
                    str = str .. " , "
                end
            end

            local fontColor = FONT_COLOR_WHITE
            AddLabelView(MagicTipInfoView, "des", 0, textHeight-6, 270, 36, AlignLeft, "Default-22", 22, fontColor, false, tostring(i) .. GetMultiLang("ml_MagicTipWindow&&jian"))

            local channelId = getChannel()
            local posX = 45
            if channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_ANDROID_EN_KH or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS then
                posX = 75
            end
            local tmpRt = AddRichTextView( MagicTipInfoView, "des", posX, textHeight, 210, 0, true,"Default-22", 22, "ffffffff", false, str )
            tmpRt:rtClear()
            local tmpH = tmpRt:rtAppendText(str, "Default-22", 22, fontColor)
            tmpRt:setSize(270, tmpH)
            textHeight = textHeight + tmpH + 10

        end

    end

    local effectType = magicData.fx[#magicData.fx]
    AddEffectView(MagicEffectView, effectType, "effect", -1, nil, nil, nil, nil, 0.6)
    -- AddEffectView(effectBaseView, effectName, tag, loop, callBack, saveFlag, offX, offY, scaleNum)
end


RoleView = nil
--设置动态角色
function SetRoleView( )
    if not (HeroData.resID2 == nil or HeroData.resID2 == "") then
        StoneTimerEnableTimer(ActionMainTimer)

        RoleView = CreateRoleView(HeroStageView, RoleResIDFilter(HeroData.resID2), "test", false)
        RoleView.MainView:setPosition(-RoleView.FootPosX, -RoleView.FootPosY)
        ShowRoleAction(RoleView, kActionIDStandBy)
        PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    end
end

--清空动态角色
function CleanRoleView(  )
    if not (HeroData.resID2 == nil or HeroData.resID2 == "") then
        DeleteRole(HeroStageView, RoleView)
    end
end

function MagicTipCloseClick(  )
    thisGroup:setHide(true)
    MagicTipView:setHide(true)

    CleanRoleView()
    StoneTimerDisableTimer(ActionMainTimer)
end


-- *************************************************
-- onEvent Functions
-- *************************************************

































