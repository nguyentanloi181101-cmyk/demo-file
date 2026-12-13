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


OPEN_WINDOW_UPGRADE_HERO = 1
OPEN_WINDOW_UPGRADE_SKILL = 2
OPEN_WINDOW_SOUL_STONE = 3
OPEN_WINDOW_EQUIPMENT = 4
OPEN_WINDOW_EQUIPMENT_GEM = 5
OPEN_WINDOW_PVP = 6
OPEN_WINDOW_ACTIVITY = 7
OPEN_WINDOW_PU_TONG_GUAN_QIA = 8
OPEN_WINDOW_JING_DIAN_GUAN_QIA = 9
OPEN_WINDOW_HUO_DONG_GUAN_QIA = 10
OPEN_WINDOW_MEI_ZHOU_GUAN_QIA = 11
OPEN_WINDOW_SWALLOW_HERO = 12
OPEN_WINDOW_CALL_HERO = 13
OPEN_WINDOW_SHOP = 14
OPEN_WINDOW_JUNIOR_MARKET = 15
OPEN_WINDOW_PIECE_SHOP = 16
OPEN_WINDOW_EDIT_TEAM = 17
OPEN_WINDOW_CHANGE_HERO_TYPE = 18
OPEN_WINDOW_RECHARGE = 19
OPEN_WINDOW_TRAINING = 20
OPEN_WINDOW_BREAKTHROUGH = 21
OPEN_WINDOW_ALLIANCEBATTLE = 25
OPEN_WINDOW_CROSSSERVERBATTLE = 24
OPEN_WINDOW_CROSSSERVERQUIZ = 23

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
RewardList = nil
ActivityID = nil
ActivityConfigData = nil
ActivityConfigUserData = nil
RewardListView = nil
ListPositionY = 0
RewardsButtons = {}
GetRewardID = nil
CurChannel = nil

ACTIVITY_TYPE_PAY = "2"
ACTIVITY_TYPE_COST = "11"
ACTIVITY_TYPE_LOAD = "21"
ACTIVITY_TYPE_MORE = "5"

FONT_TYPE = "Default-20"
FONT_SIZE = 20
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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()


    GetUserTaskData()
    ConfigTaskData()
    ConfigWindowStatus()
end

function onHide()
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
            XCLOG("ActivityID .... " .. ActivityID)
        end
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    RewardListView = MainWindow_RightPart_RewardListView
end

function ClearWindow()
    RewardListView:deleteAllSubView()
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
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()

end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigTaskData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        XCLOG("ActivityID: " .. ActivityID)
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
    XCLOG("ActivityConfigData ..... " .. json4lua_encode(ActivityConfigData))
end

function ConfigWindowStatus()
    MainWindow_RightPart_Title:setText(GetMultiLang("ml_PayActivityWindow&&activity_task_award"))
    MainWindow_RightPart_Des:rtClear()
    MainWindow_RightPart_Des:rtAppendText( ActivityConfigData.title, "Default-24", 24, FONT_COLOR_CYAN, "" )
    MainWindow_RightPart_Des:rtSetCenter(true)
    MainWindow_RightPart_RuleInfo:rtClear()
    MainWindow_RightPart_RuleInfo:rtAppendText( ActivityConfigData.content, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    MainWindow_RightPart_RuleInfo:rtSetCenter(true)
end

function ConfigTaskView()
    RewardsButtons = {}
    ListPositionY = 0
    RewardListView:deleteAllSubView()
    for i, currentItems in ipairs(ActivityConfigData.rewards) do
        RenderRewardItems(currentItems)
    end
    RewardListView:setSize(RewardListView:getWidth(), RewardListView:getHeight())
end

ActivityType = nil
function RenderRewardItems(currentItems)
    XCLOG("OK SHOW RenderRewardItems" .. json4lua_encode(currentItems))
    local baseView = AddView( RewardListView, "", 44, ListPositionY, 552, 122, false, false )
    AddImageView( baseView, "itemBg", 0, 0, 552, 122, false, false, false, "png/ui/windows/PayActivityWindow/pay_item_bg.png")
    local progressLabel = AddRichTextView( baseView, "progress", 15, 6, 500, 30, false,FONT_TYPE, FONT_SIZE, FONT_COLOR_GREEN, false, "" )
    local progressValue = 0
    if ActivityConfigUserData.task == nil or  ActivityConfigUserData.task[tostring(currentItems.taskId)] == nil then
        progressValue = 0
    else
        progressValue = ActivityConfigUserData.task[tostring(currentItems.taskId)]
    end
    local progressInfo = ""
    local activityUnit  = ""
    local progressLabelColor = ""
    local totalLabelColor = ""
    local CurrentValue  = currentItems.condition

    local taskData = GetDataFromDataCenterByKey("task_condition&&"..currentItems.taskId)
    if taskData == nil then
        return
    end

    local taskString = GetTaskInfoString( taskData.desc , CurrentValue ) 
    progressLabel:rtClear()
    progressLabel:rtAppendText(taskString.."   ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "")
    

    if progressValue >= CurrentValue then
        progressLabelColor = FONT_COLOR_GREEN
        totalLabelColor = FONT_COLOR_GREEN
        progressValue = CurrentValue
    else
        progressLabelColor = FONT_COLOR_RED
        totalLabelColor = FONT_COLOR_WHITE
    end
    progressLabel:rtAppendText(progressValue, FONT_TYPE, FONT_SIZE, progressLabelColor, "")
    progressLabel:rtAppendText(" / " .. CurrentValue, FONT_TYPE, FONT_SIZE, totalLabelColor, "")
    local buttonView = AddView( baseView, "", 440, 35, 93, 69, false, false )
    local rewardButton = AddButtonView( buttonView, currentItems.taskId, 0, 0, 93, 69, "onGetRewardClicked", "Default-24", 24, nil, false, GetMultiLang("ml_GeneralLang&&get_btn_label"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png" )
    local goTaskButton = AddButtonView( buttonView, taskData.openWindow, 0, 0, 93, 69, "onGoTaskButtonClicked", "Default-24", 24, nil, false, GetMultiLang("ml_EquipmentWindow&&goTo"), "png/ui/generalButtons/blue_small_btn.png", "png/ui/generalButtons/blue_small_btn_on.png" )
    
    RewardsButtons[tostring(currentItems.taskId)] = buttonView
    if progressValue < CurrentValue then
        rewardButton:setHide(true)
        goTaskButton:setHide(false)
    else
        goTaskButton:setHide(true)
        rewardButton:setHide(false)

        if ActivityConfigUserData.rewards == nil then
            ActivityConfigUserData.rewards = {}
        end

        for k,v in pairs(ActivityConfigUserData.rewards) do
            if v == currentItems.taskId then
                buttonView:setEnable(false)
                buttonView:enableBrightnessDecay(0.3)
                rewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
            end
        end
    end

    ListPositionY = ListPositionY + 125
    local itemPositionX = 10
    local itemPositionY = 32
    local temsArr = {}
    for key in pairs(currentItems.items) do
        local itemObj = {}
        itemObj.id = tonumber(key)
        itemObj.value = currentItems.items[key]
        table.insert(temsArr,itemObj)
    end
    table.sort(temsArr,sortItemsByID)
    for i, currentItemObj in pairs(temsArr) do
        local itemType = GetItemBaseById(currentItemObj.id,"type")
        local itemIcon = GetItemBaseById(currentItemObj.id,"icon")
        AddImageView( baseView, "itemBg", itemPositionX, itemPositionY, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( baseView, "itemImage", itemPositionX+5, itemPositionY+5, 72, 72, false, false, false, GetItemImageUrl(itemType,itemIcon))
        local countInfo = "x" .. currentItemObj.value
        AddLabelView( baseView, "count", itemPositionX, itemPositionY+2, 80, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
        local tipButton = AddButtonView( baseView, currentItemObj.id, itemPositionX, itemPositionY, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        itemPositionX = itemPositionX + 85
    end
end

function GetTaskInfoString( targetString , targetNum )
    XCLOG("targetString .... " .. targetString)
    XCLOG("targetNum .... " .. targetNum)
    return string.gsub(targetString , "$$$2" , tostring(targetNum))
end

function GetUserTaskData()
    local DataTable = {}
    DataTable[1] = "User.getPayActivityData"
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetUserTaskDataCallback", 1)
end

function OnGetUserTaskDataCallback( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        if dataJson ~= nil then
            if json4lua_decode(dataJson).pay_activity[ActivityID] ~= nil then
                ActivityConfigUserData = json4lua_decode(dataJson).pay_activity[ActivityID]
            else
                ActivityConfigUserData = {}
            end
        else
            ActivityConfigUserData = {}
        end
        XCLOG("ActivityConfigUserData .... " ..  json4lua_encode(ActivityConfigUserData))
        ConfigTaskView()
    end
end

function onGetRewardClicked( self )
    GetRewardID = self:getTag()
    XCLOG("GetRewardID .... " .. GetRewardID)
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.drawTaskCompleteRewards"
    DataTable[2] = { ActivityID , 52 , GetRewardID }
   
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end

function OnRequestCallback(event , is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        local getRewardView = RewardsButtons[GetRewardID]
        getRewardView:setEnable(false)
        getRewardView:enableBrightnessDecay(0.3)
        local getRewardButton = getRewardView:findView(GetRewardID)
        getRewardButton:setText(GetMultiLang("ml_GeneralLang&&has_got_reward"))
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


--跳转相应面板
function onGoTaskButtonClicked(btn)
    local openWindowType = tonumber(btn:getTag()) 
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    local openWindowName = ""
    XCLOG("openWindowType ... " .. openWindowType)
    --升星进阶
    if (openWindowType == OPEN_WINDOW_UPGRADE_HERO) then
        XCLOG("OPEN_WINDOW_UPGRADE_HERO ...  ")
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "UpgradeHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
        openWindowName = "AllHerosWindow"
    --升级技能
    elseif (openWindowType == OPEN_WINDOW_UPGRADE_SKILL) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&upgradeSkillLock", 1, tmpInfo.value), 2 )
            return
        end
        openWindowName = "SkillUpgradeWindow"
    --魂石修炼
    elseif (openWindowType == OPEN_WINDOW_SOUL_STONE) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBuySprit");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&soulStoneLock", 1, tmpInfo.value), 2 )
            return
        end
        openWindowName = "SoulStoneHeroWindow"

    --装备
    elseif (openWindowType == OPEN_WINDOW_EQUIPMENT) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_BagWindow&&equipLimitTip", 1, tmpInfo.value), 1 )
            return
        end
        openWindowName = "EquipmentWindow"
    --宝石
    elseif (openWindowType == OPEN_WINDOW_EQUIPMENT_GEM) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_BagWindow&&inlayGemLimitTip", 1, tmpInfo.value), 1 )
            return
        end
        sendEvent( EVENT_JUMP_TO_EQUIP_GEM, nil, "EquipmentWindow")
        openWindowName = "EquipmentWindow"
    --比武大会
    elseif (openWindowType == OPEN_WINDOW_PVP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, tmpInfo.value ), 2)
            return
        end
        openWindowName = "Arena"
    --奇遇
    elseif (openWindowType == OPEN_WINDOW_ACTIVITY) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_Dock&&activitysLevelLock", 1, tmpInfo.value ), 1)
            return
        end
        openWindowName = "ActivitysWindow"
    --普通关卡
    elseif (openWindowType == OPEN_WINDOW_PU_TONG_GUAN_QIA) then
        openWindowName = "BattleMainWindow"
    --经典战役
    elseif (openWindowType == OPEN_WINDOW_JING_DIAN_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end
        openWindowName = "WeeklyActivityBattleWindow"
    --活动关卡
    elseif (openWindowType == OPEN_WINDOW_HUO_DONG_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end
        openWindowName = "EliteBattleWindow"
    --每周活动关卡
    elseif (openWindowType == OPEN_WINDOW_MEI_ZHOU_GUAN_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&weeklyActivityLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end
        openWindowName = "WeeklyActivityBattleWindow"

    --吞噬
    elseif (openWindowType == OPEN_WINDOW_SWALLOW_HERO) then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "SwallowHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
        openWindowName = "AllHerosWindow"

    --召唤
    elseif (openWindowType == OPEN_WINDOW_CALL_HERO) then
        openWindowName = "CallHeroWindow"
    --商店
    elseif (openWindowType == OPEN_WINDOW_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            -- ShowFloatMessage( "商城功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
            -- return
        end
        openWindowName = "ShopWindow"

    --神秘商店
    elseif (openWindowType == OPEN_WINDOW_JUNIOR_MARKET) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_BagWindow&&shop2LimitTip", 1, tmpInfo.value), 1 )
            return
        end

        local CurrentTime = DataCenterGetServerTime()
        local jsonStr   = DataCenterGetUserArchiveObjectString("UserArchive&&item_shop")

        local itemShopData = nil
        if jsonStr~=nil then
            itemShopData = json4lua_decode( jsonStr )
        else
            local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up")
            ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", nil, "", false)
            return
        end
        LastRefreshTime = itemShopData.refreshTime
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&mysteryShopExistTime" )
        local info = json4lua_decode( json )
        RefreshGap = info.value
        
        XCLOG("CurrentTime ..... " .. tostring(CurrentTime))
        XCLOG("LastRefreshTime ..... " .. tostring(LastRefreshTime))
        XCLOG("RefreshGap ..... " .. tostring(RefreshGap))

        if (CurrentTime-LastRefreshTime)>RefreshGap then
            local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up") 
            ShowMessage( MainWindow, "closeTipWindow", nil, contentInfo, "", "", nil, "", false)
            return
        end
        openWindowName = "JuniorMarketWindow"

    --武魂商店
    elseif (openWindowType == OPEN_WINDOW_PIECE_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2( "ml_BagWindow&&pieceShopTip", 1, tmpInfo.value), 1 )
            return
        end
        openWindowName = "PieceShopWindow"

    --编辑队伍
    elseif (openWindowType == OPEN_WINDOW_EDIT_TEAM) then
        openWindowName = "EditTeamWindow"

    --类型转换
    elseif (openWindowType == OPEN_WINDOW_CHANGE_HERO_TYPE) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelResetProfession");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_HeroManagerWindow&&changeTypeLock", 1, tmpInfo.value), 2 )
            return
        end
        openWindowName = "ChangeHeroTypeWindow"

    --充值
    elseif (openWindowType == OPEN_WINDOW_RECHARGE) then
        openWindowName = "RechargeWindow"
    --武侠培养
    elseif (openWindowType == OPEN_WINDOW_TRAINING) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTraining");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( GetMultiLang2("ml_HeroManagerWindow&&trainingLock", 1, tmpInfo.value), 2 )
            return
        end
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroTrainingWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
        openWindowName = "AllHerosWindow"

    --武侠突破
    elseif (openWindowType == OPEN_WINDOW_BREAKTHROUGH) then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroBreakthroughWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
        openWindowName = "AllHerosWindow"

    --武侠突破
    elseif (openWindowType == OPEN_WINDOW_BREAKTHROUGH) then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroBreakthroughWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
        openWindowName = "AllHerosWindow"
    elseif (openWindowType == OPEN_WINDOW_ALLIANCEBATTLE) then

        openWindowName = ""
        sendEvent(EVENT_DOCK_OPEN_ALLIANCE , nil , "Dock")
    elseif (openWindowType == OPEN_WINDOW_CROSSSERVERBATTLE) then

        openWindowName = "SelectArenaBattleWindow"
    elseif (openWindowType == OPEN_WINDOW_CROSSSERVERQUIZ) then

        openWindowName = "SelectArenaBattleWindow"
    end

    XCLOG("openWindowName .... " .. openWindowName)
    if (openWindowName ~= "") then
        ShowWindowByName(openWindowName,true)
    end
end



function sortItemsByID(a,b)
    return a.id < b.id
end

function OnItemClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function GetItemBaseById( id, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end


function showWindow(windowName,showBlack,addToStack)
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end



















