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

HasRendered         = false
DynamicImages       = {}

FONT_TYPE = "Default-22"
FONT_SIZE = 22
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
-- UI Group General Data
-- *************************************************
AwardItemImage                   = {}
AwardItemButton                  = {}
AwardItemBg                      = {}
AwardCount                       = {}
CurrentLevelLabel                = nil
ActivityTimeLabel                = nil
TargetLevelLabel                 = nil
IsGetAward                       = false

--当前等级
PlayerCurrentLevel               = nil
OpenServiceActivityDataString    = ""
TargetLevel                      = nil
AwardTable                       = nil             
-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    GetCurrentLevel()
	SetCurrentLevelLabel()
	local day = ReturnTheDayOfOpenServices()
	XCLOG("开服天数："..day)
	GetTargetLevel( day )
	SetTargetLevelLab()
	InitLevelAwardTable(day)
	IsAwardGot()
	RegisTimer()
end

function onHide()
   DisaTimer()
end

function onLoad()
	GeneralInitialization()
	GetActivityTime()
	SetGetActivityTime()
	local day = ReturnTheDayOfOpenServices()
	GetUserLoadUser( day )
end

function GeneralInitialization()
	AwardItemImage                   = {}
	AwardItemImage[1]                = MainWindow_AwardView_AwardItem1
	AwardItemImage[2]                = MainWindow_AwardView_AwardItem2
	AwardItemImage[3]                = MainWindow_AwardView_AwardItem3
	AwardItemImage[4]                = MainWindow_AwardView_AwardItem4
	AwardItemImage[5]                = MainWindow_AwardView_AwardItem5

	AwardItemButton                  = {}
	AwardItemButton[1]                = MainWindow_AwardView_MessageTipButton1
	AwardItemButton[2]                = MainWindow_AwardView_MessageTipButton2
	AwardItemButton[3]                = MainWindow_AwardView_MessageTipButton3
	AwardItemButton[4]                = MainWindow_AwardView_MessageTipButton4
	AwardItemButton[5]                = MainWindow_AwardView_MessageTipButton5

	AwardItemBg                       = {}
	AwardItemBg[1]                = MainWindow_AwardView_AwardBg1
	AwardItemBg[2]                = MainWindow_AwardView_AwardBg2
	AwardItemBg[3]                = MainWindow_AwardView_AwardBg3
	AwardItemBg[4]                = MainWindow_AwardView_AwardBg4
	AwardItemBg[5]                = MainWindow_AwardView_AwardBg5

	AwardCount                        = {}
	AwardCount[1]                      = MainWindow_AwardView_count1
	AwardCount[2]                      = MainWindow_AwardView_count2
	AwardCount[3]                      = MainWindow_AwardView_count3
	AwardCount[4]                      = MainWindow_AwardView_count4
	AwardCount[5]                      = MainWindow_AwardView_count5

	CurrentLevelLabel                = MainWindow_LevelLabel
	ActivityTimeLabel                = MainWindow_AvtivityTimeLabel
	TargetLevelLabel                 = MainWindow_TargetLabel
	MainWindow_ButtonLabel:setText(GetMultiLang("ml_ActivitysLevelRewards&&gotLabel"))
end

function GetCurrentLevel()
	PlayerCurrentLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
end
function SetCurrentLevelLabel()
	--当前等级：XX级
	local str = GetMultiLang2("ml_ActivitysLevelRewards&&currentLevel",1,PlayerCurrentLevel)
	CurrentLevelLabel:setText(str)
end
endTimeStamp = nil
function GetActivityTime()
    local currentDayTimeStamp = GetActivityStartTimeById( OpenServiceActivity_LV_Award )
    endTimeStamp = currentDayTimeStamp + ActivitysData[OpenServiceActivity_LV_Award].duration
    local CurrTime = DataCenterGetServerTime()
    local SurplusTime = endTimeStamp - CurrTime

    -- local startYear,startMon,startDay,startHour = DataCenterGetBrokenDownCustomizedTime(currentDayTimeStamp)
    -- local endYear,endMon,endDay,endHour = DataCenterGetBrokenDownCustomizedTime(endTimeStamp)
    --local str1 = startYear.."年"..startMon.."月"..startDay.."日"
    -- local str1 = GetMultiLang2("ml_OpenServiceActivitysWindow&&time1",3,startYear,startMon,startDay)
    --local str2 =  endMon.."月"..endDay.."日"
    -- local str2 =  GetMultiLang2("ml_OpenServiceActivitysWindow&&time2",2,endMon,endDay)

    -- XCLOG("----str1:"..tostring(str1))
    -- XCLOG("----str2:"..tostring(str2))
    OpenServiceActivityDataString = GetSurplusTimeStr(SurplusTime)
    XCLOG("----str2:"..tostring(OpenServiceActivityDataString))

end
function SetGetActivityTime()
	DynamicConfigRichTextColor(ActivityTimeLabel,OpenServiceActivityDataString,FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
	-- ActivityTimeLabel:setText(OpenServiceActivityDataString)
end

function ReturnTheDayOfOpenServices( )
    local currentDayTimeStamp = GetActivityStartTimeById( OpenServiceActivity_LV_Award )
    XCLOG("开服时间："..currentDayTimeStamp)
    local currentTime = DataCenterGetServerTime()
    XCLOG("当前时间："..currentTime)
    local detlaTime = currentTime - currentDayTimeStamp
    return math.ceil(detlaTime/86400) 
end

function GetTargetLevel( day )
	TargetLevel = GetDataFromDataCenterByKey("activity_kaifu_level_reward&&"..day.."&&tagLevel")
	if TargetLevel == nil then
		TargetLevel = 0
	end
	XCLOG(json4lua_encode(TargetLevel))
end
function SetTargetLevelLab( )
	TargetLevelLabel:setText(TargetLevel)
	local channelId = getChannel()
	if channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_EN_M50  or channelId == CHANNEL_WIN_PHONE_8_BRAZIL or channelId == CHANNEL_WIN_PHONE_8_US or channelId == CHANNEL_WIN_PHONE_8_EU or channelId == CHANNEL_WIN_PHONE_8_AU or channelId == CHANNEL_ANDROID_EN_KH or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS then
		TargetLevelLabel:setX(315)
	elseif channelId == CHANNEL_IOS_KOREA or channelId == CHANNEL_ANDROID_KOREA or channelId == CHANNEL_ANDROID_NSTORE_KOREA or channelId == CHANNEL_ANDROID_GOOGLE_KOREA then
		TargetLevelLabel:setX(175)
	end
end

function InitLevelAwardTable( day )
	local awardTab = GetDataFromDataCenterByKey("activity_kaifu_level_reward&&"..day.."&&rewards")
	XCLOG("奖励物品数据："..json4lua_encode(awardTab))
	local len = 0
	for k,v in pairs(awardTab) do
		len = len + 1
	end
	--local len = #awardTab
	XCLOG("len:"..len)
	if len == 3 then
		local tab1 = {}
		local tab2 = {}
		local tab3 = {}
		AwardItemImage[1]:setHide(false)
		AwardItemButton[1]:setHide(false)
		AwardItemButton[1]:setDefaultClick(false)
		AwardCount[1]:setHide(false)
		AwardItemBg[1]:setHide(false)

		AwardItemBg[1]:setX(80)
		AwardItemImage[1]:setX(84)
		AwardItemButton[1]:setX(80)
		AwardCount[1]:setX(100)

		table.insert(tab1,AwardItemButton[1])
		table.insert(tab2,AwardItemImage[1])
		table.insert(tab3,AwardCount[1])

		AwardItemImage[2]:setHide(true)
		AwardItemButton[2]:setHide(true)
		AwardCount[2]:setHide(true)
		AwardItemButton[2]:setDefaultClick(false)
		AwardItemBg[2]:setHide(true)

		AwardItemImage[3]:setHide(false)
		AwardItemButton[3]:setHide(false)
		AwardCount[3]:setHide(false)
		AwardItemButton[3]:setDefaultClick(false)
		AwardItemBg[3]:setHide(false)
		table.insert(tab1,AwardItemButton[3])
		table.insert(tab2,AwardItemImage[3])
		table.insert(tab3,AwardCount[3])

		AwardItemImage[4]:setHide(true)
		AwardItemButton[4]:setHide(true)
		AwardCount[4]:setHide(true)
		AwardItemButton[4]:setDefaultClick(false)
		AwardItemBg[4]:setHide(true)

		AwardItemImage[5]:setHide(false)
		AwardItemButton[5]:setHide(false)
		AwardCount[5]:setHide(false)
		AwardItemButton[5]:setDefaultClick(false)
		AwardItemBg[5]:setHide(false)
		
		AwardItemBg[5]:setX(305)
		AwardItemImage[5]:setX(309)
		AwardItemButton[5]:setX(305)
		AwardCount[5]:setX(325)

		table.insert(tab1,AwardItemButton[5])
		table.insert(tab2,AwardItemImage[5])
		table.insert(tab3,AwardCount[5])

		local i = 1
		for k,v in pairs(awardTab) do
			tab1[i]:setTag(v.id)
			local src = GetItemImageByID( v.id )
			thisGroup:RetainImage(src)
			tab2[i]:setImage(src)
			tab3[i]:setText("X"..v.value)
			i = i + 1
		end

	elseif len == 4 then
		local tab1 = {}
		local tab2 = {}
		local tab3 = {}
		AwardItemImage[1]:setHide(false)
		AwardItemButton[1]:setHide(false)
		AwardCount[1]:setHide(false)
		AwardItemButton[1]:setDefaultClick(false)
		AwardItemBg[1]:setHide(false)
		AwardItemBg[1]:setX(30)
		table.insert(tab1,AwardItemButton[1])
		table.insert(tab2,AwardItemImage[1])
		table.insert(tab3,AwardCount[1])

		AwardItemBg[1]:setX(30)
		AwardItemImage[1]:setX(34)
		AwardItemButton[1]:setX(30)
		AwardCount[1]:setX(50)


		AwardItemImage[2]:setHide(false)
		AwardItemButton[2]:setHide(false)
		AwardCount[2]:setHide(false)
		AwardItemButton[2]:setDefaultClick(false)
		AwardItemBg[2]:setHide(false)
		table.insert(tab1,AwardItemButton[2])
		table.insert(tab2,AwardItemImage[2])
		table.insert(tab3,AwardCount[2])

		AwardItemImage[3]:setHide(true)
		AwardItemButton[3]:setHide(true)
		AwardCount[3]:setHide(true)
		AwardItemButton[3]:setDefaultClick(false)
		AwardItemBg[3]:setHide(true)

		AwardItemImage[4]:setHide(false)
		AwardItemButton[4]:setHide(false)
		AwardCount[4]:setHide(false)
		AwardItemButton[4]:setDefaultClick(false)
		AwardItemBg[4]:setHide(false)
		table.insert(tab1,AwardItemButton[4])
		table.insert(tab2,AwardItemImage[4])
		table.insert(tab3,AwardCount[4])

		AwardItemImage[5]:setHide(false)
		AwardItemButton[5]:setHide(false)
		AwardCount[5]:setHide(false)
		AwardItemButton[5]:setDefaultClick(false)
		AwardItemBg[5]:setHide(false)
		AwardItemBg[5]:setX(-30)
		table.insert(tab1,AwardItemButton[5])
		table.insert(tab2,AwardItemImage[5])
		table.insert(tab3,AwardCount[5])

		AwardItemBg[5]:setX(355)
		AwardItemImage[5]:setX(359)
		AwardItemButton[5]:setX(355)
		AwardCount[5]:setX(375)

		local i = 1
		for k,v in pairs(awardTab) do
			XCLOG("v.id:"..v.id)
			tab1[i]:setTag(v.id)
			local src = GetItemImageByID( v.id )
			thisGroup:RetainImage(src)
			tab2[i]:setImage(src)
			tab3[i]:setText("X"..v.value)
			i = i + 1
		end
	end
end

function IsAwardGot()
	if PlayerCurrentLevel < TargetLevel then
		XCLOG("隐藏--1")
		MainWindow_imag1:setHide(true)
		MainWindow_imag2:setHide(false)
		MainWindow_Button:setTouchEnable(0)
		MainWindow_ButtonLabel:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
		return
	else
		if IsGetAward then
			XCLOG("隐藏--2")
			MainWindow_imag1:setHide(true)
			MainWindow_imag2:setHide(false)
			MainWindow_Button:setTouchEnable(0)
			MainWindow_ButtonLabel:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))
		else
			MainWindow_imag1:setHide(false)
			MainWindow_imag2:setHide(true)
			MainWindow_Button:setTouchEnable(1)
			MainWindow_ButtonLabel:setText(GetMultiLang("ml_DailyTaskWindow&&canGet"))
		end
	end
end

function GetUserLoadUser( day )
	local xTab = GetDataFromDataCenterByKey("UserArchive&&user_activity&&data&&kaifu_level&&rewards")
	XCLOG("xTab:"..json4lua_encode(xTab))
	if xTab == {} then
		IsGetAward = false
	else
		for k,v in pairs(xTab) do
			if v == day then
				IsGetAward = true
				return
			end
		end
	end
end

function onEvent(msgid, is)
    if msgid == EVENT_SHOW_OPENSERVICE_ACTIVITY then
        if is:available() then
            local tag = is:readInt()
            XCLOG("tag:::"..tag)
            if tag == OpenServiceActivity_LV_Award then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end

    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIONS then
    	XCLOG("EVENT_REFRESH_OPENSERVICE_ACTIONS--1")
    	CalculateActionsCount()
    elseif msgid == EVENT_LOG_OUT then
    	thisGroup:setHide(true)
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function OnGetAwardMessageButtonPressed( self )
	local id = self:getTag()
    local iconURL = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, GetItemBaseInfoById(id,"name"),  GetItemBaseInfoById(id,"desc1"),nil,nil,nil,id)
end

function OnGetAwardButtonPressed( self )
	
	local requestData = {}
    requestData[1] = "Activity.drawKaifuLevelReward"
    local day = ReturnTheDayOfOpenServices()
    requestData[2] = {day}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetAwardCallBack", 1)

end

function GetAwardCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        if CallBackData.kaifu_card ~= nil then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_level", json4lua_encode(CallBackData.kaifu_level))
        end
		ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
    	IsGetAward = true
    	SendActionsEvent(0, addAction)
    	if IsGetAward == true then
    		MainWindow_imag1:setHide(true)
			MainWindow_imag2:setHide(false)
			MainWindow_Button:setTouchEnable(0)
			MainWindow_ButtonLabel:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))
    	end
    end
end

--
--小红点
--
function CalculateActionsCount()
    local currentLevel          = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    local day = ReturnTheDayOfOpenServices()
	local targetLevel = GetDataFromDataCenterByKey("activity_kaifu_level_reward&&"..day.."&&tagLevel")
    GetUserLoadUser( day )
    ActionsCount                = 0

    --如果活动过期，直接返回
    if targetLevel == nil then
    	return
    end

    if targetLevel <= currentLevel then
    	if IsGetAward == false then
    		XCLOG("ActionsCount..1")
    		ActionsCount = 1
    	else
    		XCLOG("ActionsCount..0")
    		ActionsCount = 0
    	end
    end
    SendActionsEvent(ActionsCount,true)
end

function SendActionsEvent(count, addAction)
    local bos = ByteArrayOutputStream()
    bos:writeBool( addAction )
    bos:writeInt( OpenServiceActivity_LV_Award )
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_REFRESH_OPENSERVICE_BUTTON_ACTIONS, bis, "OpenServiceActivitysWindow", true)
end
--倒计时
EnergyDataTimer = nil
CurrDataTime = nil
function RegisTimer()
    CurrDataTime = DataCenterGetServerTime()
    XCLOG("OK in RegisTimer")
    if EnergyDataTimer == nil then
        EnergyDataTimer = RegistTimerEvent(60, UpDataTime, nil)
        EnableTimer(EnergyDataTimer)
    else
    	EnableTimer(EnergyDataTimer)
    end
end
function DisaTimer()
    DisableTimer(EnergyDataTimer)
    EnergyDataTimer = nil
end
function UpDataTime()
    CurrDataTime = CurrDataTime + 60
    local SurplusTime = endTimeStamp - CurrDataTime
    DynamicConfigRichTextColor(ActivityTimeLabel,OpenServiceActivityDataString,FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
end


