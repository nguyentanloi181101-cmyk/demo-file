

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
OPEN_WINDOW_CROSSSERVERQUIZ = 23
OPEN_WINDOW_CROSSSERVERBATTLE = 24
OPEN_WINDOW_ALLIANCEBATTLE = 25


LastWindowName            = nil



TaskBaseData = nil

TaskConditionData1 = nil
TaskConditionData2 = nil
TaskConditionData3 = nil

TASK_TYPE_NORMAL = 1
TASK_TYPE_DAILY = 2


ServeData = {}

UIItemList = {}
CurClickKey = nil

CHANGE_VALUE_TO_BATTLE_NAME = 1
CHANGE_VALUE_TO_HERO_NAME = 2
CHANGE_VALUE_TO_ITEM_NAME = 3
CHANGE_VALUE_TO_SKILL_LEVEL = 4
CHANGE_VALUE_TO_EQUIP_COLOR = 5
CHANGE_VALUE_TO_PVP_RANK = 6
CHANGE_VALUE_TO_CALL_HERO_LEVEL = 7
CHANGE_VALUE_TO_TRAINING_LEVEL = 8



NeedSendCompTask = {}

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

    XCLOG(" TaskWindow  onshow  ")

    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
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
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end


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
    thisGroup:ReleaseAllDynamicImage()
    --SendMsgCount()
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

    DescriptionInfo2 = MainWindow_LeftPart_DescriptionPart_DescriptionInfo2


    thisGroup:RetainDynamicImage("png/ui/windows/TaskWindow/bg_complete.png")
    thisGroup:RetainDynamicImage("png/ui/windows/TaskWindow/bg_get_reward.png")
    thisGroup:RetainDynamicImage("png/ui/windows/TaskWindow/bg_normal.png")


    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_UPDATE_TASK, EVENT_UPDATE_TASK)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_TASK, EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_TASK)
    thisGroup:addListenerMsgRange(EVENT_SHOW_ARCHIVEMENT_MSG_COUNT, EVENT_SHOW_ARCHIVEMENT_MSG_COUNT)


    --InitData()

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


function InitData()


    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_task&&achievement")
    ServeData = nil
    if (jsonStr ~= nil) then
        XCLOG(" userTask json : " .. jsonStr)
        ServeData = json4lua_decode(jsonStr)
    end
    if (ServeData == nil) then
        ServeData = {}
    end



   -- local json = DataCenterGetUserArchiveObjectString("task_base")
   -- TaskBaseData = json4lua_decode(json)
    TaskConditionData1 = {}
    TaskConditionData2 = {}
    TaskConditionData3 = {}

    XCLOG(" ServeData >> " .. json4lua_encode(ServeData))
    local count = 0
    local tempData = {}
    local json = nil
    local value = nil
    local conditionData = nil
    for key, value2 in pairs(ServeData) do
        json = DataCenterGetUserArchiveObjectString("task_base&&" .. key)
        if (json ~= nil) then
            value = json4lua_decode(json)
        end

        if (value ~= nil) then

            if (value.type == TASK_TYPE_NORMAL and value2.complete ~= 1) then

                json = DataCenterGetUserArchiveObjectString("task_condition&&" .. value.conditionType)
                conditionData = json4lua_decode(json)

                if (conditionData.type == 1) then
                    TaskConditionData1[key] = conditionData

                elseif (conditionData.type == 2) then
                    TaskConditionData2[key] = conditionData

                elseif (conditionData.type == 3) then
                    TaskConditionData3[key] = conditionData
                    TaskConditionData3[key]["baseData"] = value

                end

                tempData[key] = value
                count = count + 1

            end
        else
            ServeData[key] = nil

        end

        value = nil

    end

    TaskBaseData = tempData


    XCLOG(" count >>> " .. count)

    XCLOG("TaskBaseData  : " .. json4lua_encode(TaskBaseData))


    XCLOG("TaskConditionData1  : " .. json4lua_encode(TaskConditionData1))
    XCLOG("TaskConditionData2  : " .. json4lua_encode(TaskConditionData2))
    XCLOG("TaskConditionData3  : " .. json4lua_encode(TaskConditionData3))

end


function InitView()

    NeedSendCompTask = nil
    NeedSendCompTask = {}

    CheckFightPoint()
    CheckVipLevel()

    CheckCanGetReward()



    UpdateArchivementCompNum()

    AddItemToList()
end

function AddItemToList()

    local listBgWidth = 571
    local listBgHeight = 109
    local gapX = 20
    local gapY = 10

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 1

    UIItemList = nil
    UIItemList = {}

    RightPartView:deleteAllSubView()


    local arr = ChangeArrData(TaskBaseData)

    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    RightPartView:setSize(RightPartView:getWidth(), RightPartView:getHeight())

end



function SetDataProgressId(data)

    local archiveData = ServeData[data.archiveId]

    if (archiveData.complete == 0) then

        if (archiveData.progress >= data.conditionValue) then
            data.progressId = 1
        else
            data.progressId = 2
        end

    else

        data.progressId = 3
    end

end




function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key
            SetDataProgressId(arr[index])

            index = index + 1
        end

        table.sort(arr, SortItemFunc)
    end

    return arr
end


function SortItemFunc(a, b)
    if (a.progressId ~= b.progressId) then
        return a.progressId < b.progressId
    end

    return a.sortId < b.sortId
end



function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)

    XCLOG("AddOneItem >>>>  " .. key)

    --  local AlignCenter = 2
    local fontType = "Default-30"
    local fontSize = 30
    local fontColor = "ffffffff"

    local fontType2 = "Default-24"
    local fontSize2 = 24

    local fontType18 = "Default-18"
    local fontSize18 = 18


    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40

    local ItemWidth    = 85
    local ItemHeight   = 85




    local curTimes = 0
    local archiveData = ServeData[tostring(data.id)]
    if (archiveData ~= nil) then

        if (archiveData.complete == 1) then

            curTimes = data.conditionValue

        else

            curTimes = archiveData.progress

        end

    end


    XCLOG("data : " .. json4lua_encode(data))
    XCLOG("archiveData : " .. json4lua_encode(archiveData))


    if (curTimes > data.conditionValue) then
        curTimes = data.conditionValue
    end


    local baseview = AddView( RightPartView, "itembaseview" .. key,  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgImg = nil
    if (archiveData.complete == 1) then
        bgImg = AddImageView(baseview, "bgImg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/TaskWindow/bg_complete.png", true)
    elseif (archiveData.complete == 0 and curTimes == data.conditionValue) then
        bgImg = AddImageView(baseview, "bgImg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/TaskWindow/bg_get_reward.png", true)
    else
        bgImg = AddImageView(baseview, "bgImg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/TaskWindow/bg_normal.png", true)
    end



    local json = DataCenterGetUserArchiveObjectString("task_condition&&" .. data.conditionType)
    local taskCondition = json4lua_decode(json)


    local descLabel = nil
    if (data.conditionParam ~= 0) then

        descLabel = AddLabelView(baseview, "titleLabel", 30, 20, 460, 22, AlignLeft, fontType2, fontSize2, fontColor, false, GetTaskConditionDesc2(data.conditionParam, data.conditionValue, taskCondition.desc2, taskCondition.changeValueType))
    else
        XCLOG("data.conditionParam == " .. data.conditionParam)
        descLabel = AddLabelView(baseview, "titleLabel", 30, 20, 460, 22, AlignLeft, fontType2, fontSize2, fontColor, false, GetTaskConditionDesc(data.conditionValue,taskCondition.desc,taskCondition.changeValueType))
    end



    if (taskCondition.type == 1) then
        AddLabelView(baseview, "numLabel", 30, 65, 500, 22, AlignLeft, fontType2, fontSize2, fontColor, false, tostring(curTimes) .. "/" .. data.conditionValue .. "次")
    else
        descLabel:setY(descLabel:getY() + 25)
       -- AddLabelView(baseview, "numLabel", 30, 65, 500, 22, AlignLeft, fontType2, fontSize2, fontColor, false, "达到" .. tostring(curTimes) .. "/" .. data.conditionValue)
    end


    local clickFuncName = "JumpWindowClick"

    if (archiveData.complete == 1) then



    elseif (archiveData.complete == 0 and curTimes == data.conditionValue) then


        clickFuncName = "GetRewardClick"

    end

    local btn = nil
    if (archiveData.complete ~= 1) then
        btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, clickFuncName)
        btn:setDefaultClick(false)
    end




    local json = nil
    local tempItemBaseData = nil
    local itemUrl = nil
    local rewards = ChangeArrDataByRewards(data.rewards)
    for i=1, 2 do
        if (rewards[i] ~= nil) then
            local bg = AddImageView(baseview, "bg", 475 + (i-1) * (-ItemWidth - 5), 13,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)

            json = DataCenterGetUserArchiveObjectString("item_base&&" .. rewards[i].id)
            tempItemBaseData = json4lua_decode(json)
            itemUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
            AddImageView(baseview, "item", 480 + (i-1) * (-ItemWidth - 5), 18,  ItemWidth-10,  ItemHeight-10, false, false, false, itemUrl, true)
            AddLabelView(baseview, "numLabel", 478 + (i-1) * (-ItemWidth - 5), 70, ItemWidth-10, 30, AlignRight, fontType18, fontSize18, fontColor, false, "x" .. rewards[i].value)

            local tipBtn = AddButtonView( baseview, rewards[i].id, 475 + (i-1) * (-ItemWidth - 5), 13, ItemWidth, ItemHeight, "RewardTipClick",nil ,nil, nil, nil, nil, nil, nil, 1)
            tipBtn:setDefaultClick(false)
        end
    end







    UIItemList[key] = {}
    UIItemList[key]["bgImg"] = bgImg

    UIItemList[key]["btn"] = btn



end


function RewardTipClick(btn)

    local itemId = btn:getTag()

    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local itemBase = nil
    if (json ~= nil) then
        itemBase = json4lua_decode( json )
    end
    if (itemBase == nil) then
        return
    end

    
    XCLOG("ITEM_TYPE_TO_RES_PATH[itemBase.type] .. itemBase.icon : " .. ITEM_TYPE_TO_RES_PATH[itemBase.type] .. itemBase.icon)
    XCLOG("itemBase.name : " .. itemBase.name)
    XCLOG("itemBase.desc  : " .. itemBase.desc1)

    ShowToolTip(MainWindow, btn, ITEM_TYPE_TO_RES_PATH[itemBase.type] .. itemBase.icon, itemBase.name, itemBase.desc1)


end




function JumpWindowClick(btn)

    local key = btn:getTag()
    XCLOG("JumpWindowClick   key : " .. key )


    local data = TaskBaseData[key]
    local json = DataCenterGetUserArchiveObjectString("task_condition&&" .. data.conditionType)
    local taskCondition = json4lua_decode(json)
    local openWindowType = taskCondition.openWindow


    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )


    local openWindowName = ""
    --升星进阶
    if (openWindowType == OPEN_WINDOW_UPGRADE_HERO) then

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

            ShowFloatMessage( "装备功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
            return
        end

        openWindowName = "EquipmentWindow"


    --宝石
    elseif (openWindowType == OPEN_WINDOW_EQUIPMENT_GEM) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAddGem");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( "宝石镶嵌功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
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

            -- local bos = ByteArrayOutputStream()
            -- bos:writeUTF8( "Arena" )
            -- bos:writeBool(true)
            -- bos:writeBool(true)
            -- local bis = OutputStreamToInputStream( bos )
            -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

            -- local bos = ByteArrayOutputStream()
            -- bos:writeUTF8( "TaskWindow" )
            -- local bis = OutputStreamToInputStream( bos )
            -- sendEvent( EVENT_RECORD_LAST_WINDOW, bis, "Arena")
            -- return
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

    --召唤武侠
    elseif (openWindowType == OPEN_WINDOW_CALL_HERO) then

        openWindowName = "CallHeroWindow"


    --商城
    elseif (openWindowType == OPEN_WINDOW_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( "商城功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
            return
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

    --炼化神殿
    elseif (openWindowType == OPEN_WINDOW_PIECE_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage( "炼化神殿功能" .. tonumber(tmpInfo.value) .. "级开启", 1 )
            return
        end

        openWindowName = "PieceShopWindow"

    --编辑队伍
    elseif (openWindowType == OPEN_WINDOW_EDIT_TEAM) then
        openWindowName = "EditTeamWindow"

    --重置类型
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
    elseif (openWindowType == OPEN_WINDOW_ALLIANCEBATTLE) then

        openWindowName = "FairyLand"
    elseif (openWindowType == OPEN_WINDOW_CROSSSERVERBATTLE) then

        openWindowName = "SelectArenaBattleWindow"
    elseif (openWindowType == OPEN_WINDOW_CROSSSERVERQUIZ) then

        openWindowName = "SelectArenaBattleWindow"
    end


    if (openWindowName ~= "") then

        OpenWindow(openWindowName)
    end


end

function GetTaskConditionDesc(value, desc, changeValueType)

    XCLOG("value : " .. value)
    XCLOG("desc : " .. desc)

    if (changeValueType ~= "0") then

        local valueType = string.sub(changeValueType, 3)
        XCLOG("valueType : " .. tostring(valueType))

        local changeValueFlag = string.sub(changeValueType, 1, 1)
        XCLOG("changeValueFlag : " .. tostring(changeValueFlag))

        if (changeValueFlag == "2") then
            value = GetNewValueByType(value, tonumber(valueType))
        end

        XCLOG("changeValueType : " .. changeValueType)
        XCLOG("changeValue  : " .. value)

    end




    local desc2 = string.gsub(desc, "%$%$%$2", value)

    XCLOG("--- desc : " .. desc2)
    return desc2

end

function GetTaskConditionDesc2(param, value, desc, changeValueType)

    if (changeValueType ~= "0") then

        local changeValueFlag = string.sub(changeValueType, 1, 1)
        local valueType = string.sub(changeValueType, 3)

        XCLOG(" value >>>>>    " ..  value)
        XCLOG(" param >>>>>    " ..  param)

        XCLOG("changeValueFlag : " .. tostring(changeValueFlag))
        XCLOG("valueType : " .. tostring(valueType))

        if (changeValueFlag == "1") then
            param = GetNewValueByType(param, tonumber(valueType))
        elseif (changeValueFlag == "2") then
            value = GetNewValueByType(value, tonumber(valueType))
        end


    end

    XCLOG("desc : " .. desc)
    local desc2 = string.gsub(desc, "%$%$%$1", param)
    XCLOG("desc2 : " .. desc2)
    desc2 = string.gsub(desc2, "%$%$%$2", value)

    XCLOG("--- desc2 : " .. desc2)
    return desc2

end



function GetRewardClick(btn)
    local key = btn:getTag()
    XCLOG("GetRewardClick   key : " .. key )


    MainWindow:setEnable(false)

    CurClickKey = key

    local DataTable = {}
    DataTable[1] = "User.drawAchievementReward"
    DataTable[2] = {key}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetRewardEnd", 1)

end

function GetRewardEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then

--[[

        UIItemList[CurClickKey]["bgImg"]:setImage("png/ui/windows/TaskWindow/bg_complete.png")
        UIItemList[CurClickKey]["btn"]:setEnable(false)
]]

        DataCenterUpdateUserArchiveObject("UserArchive&&user_task&&achievement&&" .. CurClickKey .. "&&complete", "1")

        ServeData[CurClickKey].complete = 1

        UpdateArchivementCompNum()



        local bos = ByteArrayOutputStream()
        bos:writeUTF8( json4lua_encode(TaskBaseData[CurClickKey].rewards) )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

        TaskBaseData[CurClickKey] = nil
        AddItemToList()


    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end



function CheckCanGetReward()

    XCLOG(" in  CheckCanGetReward")
    XCLOG(" NeedSendCompTask :  " .. json4lua_encode(NeedSendCompTask))

    local len = #NeedSendCompTask
    if (len > 0) then
        SendCanGetReward()
    end

end


function SendCanGetReward()


    MainWindow:setEnable(false)


    local DataTable = {}
    DataTable[1] = "User.noticeProgress"
    DataTable[2] = {NeedSendCompTask}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendCanGetRewardEnd", 1)

end

function SendCanGetRewardEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "SendCanGetRewardEnd  str : " .. str )

    if (ec == 0) then



    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end




function ChangeArrDataByRewards(data)

    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key

            index = index + 1
        end

        table.sort(arr, SortItemById)
    end

    return arr

end

function SortItemById(a, b)

    return tonumber(a.id) < tonumber(b.id)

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


function UpdateTask(taskType)
    XCLOG(" in  UpdateTask ")

    if (taskType == TASK_CHECK_TYPE_FIGHT_POINT_UP) then
        CheckFightPoint()

    elseif (taskType == TASK_CONDITION_TYPE_VIP_LEVEL_UP) then
        CheckVipLevel()


    end

end



function CheckFightPoint()

    local fightNum = GetCurrentTeamFightingNum()
    XCLOG("fightNum : " .. fightNum)
    XCLOG("TaskConditionData3 : " .. json4lua_encode(TaskConditionData3))
    XCLOG("ServeData : " .. json4lua_encode(ServeData))


    for key, value in pairs(TaskConditionData3) do
        XCLOG("value.id : " .. value.id)
        if (value.id == TASK_CONDITION_TYPE_FIGHT_POINT_UP) then

    XCLOG("value.baseData.conditionValue : " .. value.baseData.conditionValue)
    XCLOG("value.baseData : " .. json4lua_encode(value.baseData))

            if (ServeData[tostring(value.baseData.id)] ~= nil) then
                ServeData[tostring(value.baseData.id)]["progress"] = fightNum
            end

            if (fightNum >= value.baseData.conditionValue) then
                local tmpData = {["id"]=value.baseData.id, ["progress"]=fightNum}
                table.insert(NeedSendCompTask, tmpData)
            end

            --if (fightNum >= value.baseData.conditionValue and ServeData[tostring(value.baseData.id)] ~= nil) then
            --    ServeData[tostring(value.baseData.id)]["complete"] = true
            --end
        end

    end

end


function CheckVipLevel()

    XCLOG( " in  CheckVipLevel ")

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    local curVipPoint = tonumber(json)

    local curVipLevel = DataCenterVipExp2Level(curVipPoint)


    for key, value in pairs(TaskConditionData3) do
        XCLOG("value.id : " .. value.id)
        if (value.id == TASK_CONDITION_TYPE_VIP_LEVEL_UP) then

            XCLOG("value.baseData.conditionValue : " .. value.baseData.conditionValue)
            XCLOG("value.baseData : " .. json4lua_encode(value.baseData))

            if (ServeData[tostring(value.baseData.id)] ~= nil) then
                ServeData[tostring(value.baseData.id)]["progress"] = curVipLevel
            end


            if (curVipLevel >= value.baseData.conditionValue) then
                local tmpData = {["id"]=value.baseData.id, ["progress"]=curVipLevel}
                table.insert(NeedSendCompTask, tmpData)
            end

        end

    end

end



function GetCurrentTeamFightingNum()
    local fightingNum = 0
    local teamInfo = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") );
    XCLOG( "CurrentTeamString is : " .. DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") )
    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                json = DataCenterGetCardUIAttrib( tmpHeroId )
                tmpAttrInfo = json4lua_decode( json )
                fightingNum = fightingNum + tmpAttrInfo.BATTLE_RATING
            end
        end
    end
    XCLOG( "Current Team FightingNum is" .. fightingNum)
    CurrentTeamFightingNum = int(fightingNum)
    return int(fightingNum)
end



function GetNewValueByType(value, type)
    XCLOG(" in  GetNewValueByType")

    if (type == CHANGE_VALUE_TO_BATTLE_NAME) then
        return ChangeToBattleName(value)

    elseif (type == CHANGE_VALUE_TO_HERO_NAME) then
        return ChangeToHeroName(value)

    elseif (type == CHANGE_VALUE_TO_ITEM_NAME) then
        return ChangeToItemName(value)

    elseif (type == CHANGE_VALUE_TO_SKILL_LEVEL) then
        return ChangeToSkillLevel(value)

    elseif (type == CHANGE_VALUE_TO_EQUIP_COLOR) then
        return ChangeToEquipColor(value)

    elseif (type == CHANGE_VALUE_TO_PVP_RANK) then
        return ChangeToPvpRank(value)

    elseif (type == CHANGE_VALUE_TO_CALL_HERO_LEVEL) then
        return ChangeToCallHeroLevel(value)

    elseif (type == CHANGE_VALUE_TO_TRAINING_LEVEL) then
        return ChangeToTrainingLevel(value)

    end

end

function ChangeToBattleName(battleId)

    XCLOG(" in  ChangeToBattleName")
    XCLOG( " battleId : " .. battleId)
    local jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. battleId)
    local guanqiaData = json4lua_decode(jsonStr)

    return guanqiaData.name

end

function ChangeToHeroName(cardId)

    XCLOG(" in  ChangeToHeroName")
    XCLOG(" cardId : " .. cardId)

    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local cardBase = nil
    if (json ~= nil) then
        cardBase = json4lua_decode( json )
    end
    if (cardBase == nil) then
        return cardId
    end

    return cardBase.name

end

function ChangeToItemName(itemId)

    XCLOG(" in  ChangeToItemName")

    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local itemBase = nil
    if (json ~= nil) then
        itemBase = json4lua_decode( json )
    end

    return itemBase.name

end


LeaderSkillDesc = {}
LeaderSkillDesc[1] = "D"
LeaderSkillDesc[2] = "C"
LeaderSkillDesc[3] = "B"
LeaderSkillDesc[4] = "A"
LeaderSkillDesc[5] = "S"

function ChangeToSkillLevel(skillLevel)
    XCLOG(" in  ChangeToSkillLevel")

    return LeaderSkillDesc[skillLevel]

end


EquipQualityDesc = {}
EquipQualityDesc[1] = "绿"
EquipQualityDesc[2] = "蓝"
EquipQualityDesc[3] = "紫"
EquipQualityDesc[4] = "橙"

function ChangeToEquipColor(equipQualityLevel)

    XCLOG(" in  ChangeToEquipColor")

    return EquipQualityDesc[equipQualityLevel]

end



function ChangeToPvpRank(value)
    XCLOG(" in  ChangeToPvpRank")

    return (1000000-value)

end

CallHeroLevelDesc = {}
CallHeroLevelDesc[1] = "初级召唤"
CallHeroLevelDesc[2] = "高级召唤"

function ChangeToCallHeroLevel(value)

    return CallHeroLevelDesc[value]
end


TrainigLevelDesc = {}
TrainigLevelDesc[1] = "普通培养"
TrainigLevelDesc[2] = "高级培养"

function ChangeToTrainingLevel(value)

    return TrainigLevelDesc[value]
end



function UpdateArchivementCompNum()

    local compNum = 0
    local totalNum = 0

    for key, value in pairs(ServeData) do

        XCLOG(" value >>:  " .. json4lua_encode(value))

        if (value.complete == 1) then

            compNum = compNum + 1
        end

        totalNum = totalNum + 1
    end


    DescriptionInfo2:setText(tostring(compNum) .. "/" .. tostring(totalNum))

end


NeedSendMsgCount = 0
function CheckNeedSendMsgCount()
    NeedSendMsgCount = 0
    local tmpBaseData = nil
    for key, value in pairs(ServeData) do

        if (value.complete == 0) then
            tmpBaseData = TaskBaseData[key]

            if (value.progress >= tmpBaseData.conditionValue) then
                NeedSendMsgCount = NeedSendMsgCount + 1
            end

        end

    end

end


function SendMsgCount()

    CheckNeedSendMsgCount()


    local bos = ByteArrayOutputStream()
    bos:writeInt( NeedSendMsgCount )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_TASK_COUNT, bis, "DailyTaskWindow" )

end


function OpenWindow(windowName)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool(true)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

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


--[[

    elseif msgid == EVENT_UPDATE_TASK then

        XCLOG(" in taskWindow  EVENT_UPDATE_TASK ")

        if is:available() then

            local taskType = is:readInt()



            NeedSendCompTask = nil
            NeedSendCompTask = {}

            UpdateTask(taskType)

            CheckCanGetReward()

            SendMsgCount()
        end

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_TASK then

        XCLOG(" in taskWindow  EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_TASK ")

        if is:available() then

            if(thisGroup:isHide() == false) then

                MainWindow:setEnable(false)
                InitData()
                InitView()
                MainWindow:setEnable(true)
                return

            end

            local len = is:readInt()
            for i=1, len do
                XCLOG("is:readUTF8() :  " .. is:readUTF8())
            end

            InitData()
            SendMsgCount()

        end

    elseif msgid == EVENT_SHOW_ARCHIVEMENT_MSG_COUNT then

        XCLOG(" in taskWindow  EVENT_SHOW_ARCHIVEMENT_MSG_COUNT ")

        SendMsgCount()
    end

]]

end
































