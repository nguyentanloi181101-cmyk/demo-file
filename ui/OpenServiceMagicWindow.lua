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
RewardsButtons      = {}
ProgressData        = {}
ProgressLabels      = {}
RewardData          = {}
ActionsCount        = 0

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
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    ConfigActivityTime()
    GetMagicData()
    ConfigRewardsView()
    RefreshProgressLabel()
    RefreshRewardButtons()
    InitImgResource()
    RegisTimer()
end

function onHide()
    ClearWindow()
    DisaTimer()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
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


function onEvent(msgid, is)
    if msgid == EVENT_SHOW_OPENSERVICE_ACTIVITY then
        if is:available() then
            local tag = is:readInt()
            if tag == OpenServiceActivity_Shenling then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end
    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIONS then
        CalculateActionsCount()
    end
end

function InitViewTarget()
    TimeLabel       = MainWindow_TimeLabel
    ListView        = MainWindow_ListView
    FulingBtn       = MainWindow_FulingBtn
    GetLingfuBtn    = MainWindow_GetLingfuBtn
    FulingBtn:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&go_to_magic"))
    GetLingfuBtn:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&get_magic"))
end

function InitImgResource()
    for i,currentUrl in ipairs(DynamicImages) do
        thisGroup:RetainDynamicImage(currentUrl)
    end
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end
endTimeStamp = nil
function ConfigActivityTime()
    local currentDayTimeStamp   = GetActivityStartTimeById(OpenServiceActivity_Shenling)
    endTimeStamp          = currentDayTimeStamp + ActivitysData[OpenServiceActivity_Shenling].duration
    local CurrTime = DataCenterGetServerTime()
    local SurplusTime = endTimeStamp - CurrTime
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&magic_activity_des"),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
    -- local startYear,startMon,startDay,startHour = DataCenterGetBrokenDownCustomizedTime(currentDayTimeStamp)
    -- local endYear,endMon,endDay,endHour = DataCenterGetBrokenDownCustomizedTime(endTimeStamp)
    -- TimeLabel:rtClear()
    -- TimeLabel:rtAppendText( GetMultiLang2("ml_OpenServiceActivitysWindow&&magic_activity_des",7,startYear,startMon,startDay,endYear,endMon,endDay,endHour), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
end

function GetMagicData()
    ProgressData["1"]           = {}
    ProgressData["1"].count     = 0
    ProgressData["2"]           = {}
    ProgressData["2"].count     = 0
    ProgressData["3"]           = {}
    ProgressData["3"].count     = 0

    local currentEquipment      = {}
    local magicData             = {}
    local userEquipMentData     = {}
    local hasMagicData          = false
    local userEquipMentJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if userEquipMentJson ~= nil then
        userEquipMentData = json4lua_decode(userEquipMentJson)
    end
    for key in pairs(userEquipMentData) do
        hasMagicData        = false
        currentEquipment    = userEquipMentData[key]
        if currentEquipment.ownerId ~= 0 and currentEquipment.magic ~= nil and currentEquipment.magic ~= 0 then
            local obj       = {}
            obj.ownerId     = currentEquipment.ownerId
            obj.magic       = currentEquipment.magic
            obj.count       = 1
            for i,currentData in ipairs(magicData) do
                if currentData.ownerId == obj.ownerId and currentData.magic == obj.magic then
                    currentData.count   = currentData.count + 1
                    hasMagicData        = true
                    break
                end
            end
            if hasMagicData == false then
                table.insert(magicData,obj)
            end
        end
    end
    XCLOG("magicData: " .. json4lua_encode(magicData))
    local colorType = nil
    for i,currentData in ipairs(magicData) do
        if currentData.count >= 5 then
            colorType = GetItemBaseInfoById(currentData.magic,"color")
            if colorType == 1 then
                ProgressData["1"].count = ProgressData["1"].count + 1
            elseif colorType == 2 then
                ProgressData["2"].count = ProgressData["2"].count + 1
            elseif colorType == 3 then
                ProgressData["3"].count = ProgressData["3"].count + 1
            end
        end
    end
    
    RewardData                  = {}
    local rewardJson            = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&kaifu_magic")
    if rewardJson ~= nil then
        RewardData              = json4lua_decode(rewardJson)
    else
        RewardData.rewards      = {}
    end
end

function ConfigRewardsView()
    if HasRendered == true then
        return
    end
    local rewardsDtataTable     = {}
    HasRendered                 = true
    DynamicImages               = {}
    RewardsButtons              = {}
    ProgressLabels              = {}
    ListPosY = 0
    local rewardsJson = DataCenterGetUserArchiveObjectString("activity_kaifu_magic")
    local rewardsData = {}
    if rewardsJson ~= nil then
        rewardsData = json4lua_decode(rewardsJson)
    end
    for key in pairs(rewardsData) do
        table.insert(rewardsDtataTable,rewardsData[key])
    end
    table.sort(rewardsDtataTable,sortItemsByID)
    for i,currentData in ipairs(rewardsDtataTable) do
        RenderItems(currentData)
    end
    ListView:setSize(ListView:getWidth(), ListView:getHeight())
end

function RenderItems(currentReward)
    local baseView = AddView( ListView, "", 0, ListPosY, 463, 131, false, false )
    AddImageView( baseView, "itemBg", 0, 0, 463, 131, false, false, false, "png/ui/windows/OpenServiceActivitysWindow/PayActivity/list_bg.png")

    local itemsArr = {}
    for key in pairs(currentReward.rewards) do
        table.insert(itemsArr,currentReward.rewards[key])
    end
    table.sort(itemsArr,sortItemsByID)
    
    local itemPositionX = 0
    local itemIconUrl = nil
    local itemsView = AddView( baseView, "itemsView", 12, 38, 345, 83, false, false )
    for i, currentItemObj in pairs(itemsArr) do
        itemIconUrl = GetItemImageByID(currentItemObj.id)
        AddImageView( itemsView, "exchangeItemBg", itemPositionX, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( itemsView, "exchangeItemIcon", itemPositionX+5, 5, 72, 72, false, false, false, itemIconUrl,true)
        table.insert(DynamicImages,itemIconUrl)

        local countLabel = AddLabelView( itemsView, "count", itemPositionX, 5, 80, 20, AlignRight,"Default-20", 20, "ffffffff", false, "x" .. currentItemObj.value )

        local tipButton = AddButtonView( itemsView, currentItemObj.id, itemPositionX, 0, 83, 83, "OnItemClicked", "", 10, nil, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        itemPositionX = itemPositionX + 85
    end
    
    local buttonView = AddView( baseView, "", 360, 44, 93, 69, false, false )
    local rewardButton = AddButtonView( buttonView, currentReward.id, 0, 0, 93, 69, "onGetRewardClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&get_btn_label"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    RewardsButtons[tostring(currentReward.id)] = buttonView
    
    local hintLabel = AddRichTextView( baseView, "progress", 15, 6, 200, 30, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    local magicColor    = ""
    local magicName     = ""
    if currentReward.id == 1 then
        magicColor = FONT_COLOR_GREEN
        magicName = GetMultiLang("ml_OpenServiceActivitysWindow&&green_magic")
    elseif currentReward.id == 2 then
        magicColor = FONT_COLOR_BLUE
        magicName = GetMultiLang("ml_OpenServiceActivitysWindow&&blue_magic")
    elseif currentReward.id == 3 then
        magicColor = FONT_COLOR_PURPLE
        magicName = GetMultiLang("ml_OpenServiceActivitysWindow&&purple_magic")
    end
    hintLabel:rtClear()
    hintLabel:rtAppendText(GetMultiLang("ml_OpenServiceActivitysWindow&&set_magic"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
    hintLabel:rtAppendText(magicName, FONT_TYPE, FONT_SIZE, magicColor, "")
    
    local progressLabel = AddRichTextView( baseView, "progress", 220, 6, 100, 30, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    ProgressLabels[tostring(currentReward.id)] = progressLabel
    
    ListPosY = ListPosY + 131
end

function sortItemsByID(a,b)
    return a.id < b.id
end

function OnItemClicked( self )
    local id = self:getTag()
    local iconURL = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, GetItemBaseInfoById(id,"name"),  GetItemBaseInfoById(id,"desc1"),nil,nil,nil,id)
end

function RefreshProgressLabel()
    local progressLabel = nil
    local requireCount = 1
    local ownCount = 0
    for key in pairs(ProgressLabels) do
        ownCount = ProgressData[key].count
        progressLabel = ProgressLabels[key]
        local progressLabelColor    = ""
        local totalLabelColor       = ""
        progressLabel:rtClear()
        if ownCount >= requireCount then
            progressLabelColor = FONT_COLOR_GREEN
            totalLabelColor = FONT_COLOR_GREEN
        else
            progressLabelColor = FONT_COLOR_RED
            totalLabelColor = FONT_COLOR_WHITE
        end
        progressLabel:rtAppendText(ownCount, FONT_TYPE, FONT_SIZE, progressLabelColor, "")
        progressLabel:rtAppendText(" / " .. requireCount, FONT_TYPE, FONT_SIZE, totalLabelColor, "")
    end
end

function RefreshRewardButtons()
    local buttonView = nil
    local requireCount = 1
    local ownCount = 0
    for key in pairs(RewardsButtons) do
        ownCount = ProgressData[key].count
        buttonView = RewardsButtons[key]
        local getRewardButton = buttonView:findView(key)
        getRewardButton:setText(GetMultiLang("ml_GeneralLang&&get_btn_label"))
        if ownCount >= requireCount then
            if HasGotReward(key) == true then
                buttonView:setEnable(false)
                buttonView:enableBrightnessDecay(0.3)
                getRewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
            else
                buttonView:setEnable(true)
                buttonView:disableBrightnessDecay()
            end
        else
            buttonView:setEnable(false)
            buttonView:enableBrightnessDecay(0.3)
        end
    end
end

function HasGotReward(id)
    for key in pairs(RewardData.rewards) do
        if id == key and RewardData.rewards[key] == 1 then
            return true
        end
    end
    return false
end

function onGetRewardClicked( self )
    local getRewardID = self:getTag()
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.drawKaifuMagicReward"
    DataTable[2] = { getRewardID }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end

function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        RewardData = CallBackData.kaifu_magic
        if CallBackData.kaifu_magic ~= nil then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_magic", json4lua_encode(CallBackData.kaifu_magic))
        end
        RefreshRewardButtons()
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
        ActionsCount = ActionsCount - 1
        SendActionsEvent(ActionsCount, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnGoToFuling(self)
    local playerLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local playerLevel = json4lua_decode( playerLeveljson )
    local requireLevel = GetGlobalSettingsValueByKey( "requireLevelMagic" )
    if playerLevel < requireLevel then
        ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&fuling_lock", 1, requireLevel), 2 )
    else
        sendEvent( EVENT_JUMP_TO_EQUIP_MAGIC, nil, "EquipmentWindow", true)
        ShowWindowByName("EquipmentWindow",true)
    end
end

function OnGetLingfu(self)
    local ACTIVITYS_ROB_MAGIC_Id  = ACTIVITYS_ROB_MAGIC
    if HeroSendFunctionEnable() == false then
        ACTIVITYS_ROB_MAGIC_Id = ACTIVITYS_ROB_MAGIC - 1
    end
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_ROB_MAGIC_Id )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)
end

-- *************************************************
-- 小红点
-- *************************************************

function CalculateActionsCount()
    local currentDayTimeStamp   = GetActivityStartTimeById(OpenServiceActivity_Shenling)
    local endTimeStamp          = currentDayTimeStamp + ActivitysData[OpenServiceActivity_Shenling].duration
    local severTime             = DataCenterGetServerTime()
    ActionsCount                = 0

    if severTime < endTimeStamp then
        GetMagicData()
        local requireCount = 1
        local rewardsJson = DataCenterGetUserArchiveObjectString("activity_kaifu_magic")
        local rewardsData = {}
        if rewardsJson ~= nil then
            rewardsData = json4lua_decode(rewardsJson)
        end
        for key in pairs(rewardsData) do
            ownCount = ProgressData[key].count
            if ownCount >= requireCount then
                if HasGotReward(key) == false then
                    ActionsCount = ActionsCount + 1
                end
            end
        end
    end
    SendActionsEvent(ActionsCount, true)
end

function SendActionsEvent(count, addAction)
    local bos = ByteArrayOutputStream()
    bos:writeBool( addAction )
    bos:writeInt( OpenServiceActivity_Shenling )
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_REFRESH_OPENSERVICE_BUTTON_ACTIONS, bis, "OpenServiceActivitysWindow", true)
end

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
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&magic_activity_des"),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
    -- XCLOG("OK IN UpDataTime() " .. tostring(CurrDataTime).. tostring(GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&call_activity_des")))
end











