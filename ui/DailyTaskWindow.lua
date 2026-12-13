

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


CHANGE_VALUE_TO_BATTLE_NAME = 1
CHANGE_VALUE_TO_HERO_NAME = 2
CHANGE_VALUE_TO_ITEM_NAME = 3
CHANGE_VALUE_TO_SKILL_LEVEL = 4
CHANGE_VALUE_TO_EQUIP_COLOR = 5
CHANGE_VALUE_TO_PVP_RANK = 6
CHANGE_VALUE_TO_CALL_HERO_LEVEL = 7
CHANGE_VALUE_TO_TRAINING_LEVEL = 8


BTN_TYPE_COPY = "copy"
BTN_TYPE_LINK = "link"

EFFECT_TYPE_BAO_XIANG = "UI-baoxiang01"

LastWindowName            = nil



UserTask = nil
TaskBaseData = nil

TaskConditionData1 = nil
TaskConditionData2 = nil
TaskConditionData3 = nil

TASK_TYPE_NORMAL = 1
TASK_TYPE_DAILY = 2


ServeData = {}
ServeData[1001] = {["value"]=1, ["complete"]=false}
ServeData[1002] = {["value"]=1, ["complete"]=true}
ServeData[1013] = {["value"]=1, ["complete"]=false}

ProgressTotalLen = 0
TotalActivePoint = 50
ProgressH = 0
ActiveReward = nil
CurClickKey = nil

TaskCount = 0
DailyTaskCount = 0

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
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    InitView()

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

    thisGroup:ReleaseAllDynamicImage()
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

    RightPartListView = MainWindow_RightPart_RightPartListView
    ProgressStrip = MainWindow_RightPart_progress
    ProgressView = MainWindow_RightPart_progressView



    NewPointView = MainWindow_RightPart_NewPointView
    NewPointNum = MainWindow_RightPart_NewPointView_NewPointNum


    MainWindow_RightPart_TaskBtnLabel:setEnable(false)


    ProgressTotalLen = ProgressStrip:getWidth()
    XCLOG("ProgressTotalLen : " .. ProgressTotalLen)
    ProgressH = ProgressStrip:getHeight()


    thisGroup:RetainDynamicImage("png/ui/windows/TaskWindow/bg_complete.png")
    thisGroup:RetainDynamicImage("png/ui/windows/TaskWindow/bg_normal.png")



    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_UPDATE_TASK, EVENT_UPDATE_TASK)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_DAILY_TASK, EVENT_BACKENDCOMM_GOT_NEW_DAILY_TASK)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_ACTIVE_POINT, EVENT_BACKENDCOMM_GOT_NEW_ACTIVE_POINT)
    thisGroup:addListenerMsgRange(EVENT_SEND_TASK_COUNT, EVENT_SEND_TASK_COUNT)
    thisGroup:addListenerMsgRange(EVENT_GET_DAILY_TASK_REWARDS, EVENT_GET_DAILY_TASK_REWARDS)



    local json = DataCenterGetUserArchiveObjectString("global_setting&&maxActivePoint")
    TotalActivePoint = tonumber( json4lua_decode(json).value )

    InitXmlAllText()
    InitData()
    CreateTopView()

    TimerInitialization()
end

function InitXmlAllText(  )
    
end

function initxm(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_DailyTaskWindow&&activityTitle"))

end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

--生成 顶部活跃度部分
function CreateTopView()

    UpdateProgressWidth(UserTask.activePoint)
    CreateRewardView()
end

--刷新活跃度进度
function UpdateProgressWidth(curArchivePoint)

    local w =(curArchivePoint / TotalActivePoint) * ProgressTotalLen
    if (w > ProgressTotalLen) then
        w = ProgressTotalLen
    end

    ProgressStrip:setSize(w, ProgressH)

end

--生成奖励宝箱
function CreateRewardView()

    ProgressView:deleteAllSubView()


    ActiveReward = GetActiveReward()
    local arr = ChangeRewardToArr(ActiveReward)

    XCLOG("ActiveReward  json : "  .. tostring( json4lua_encode(ActiveReward) ))


    local len = #arr
    local singleLen = 0
    for i=1, len do
        singleLen = arr[i].requirePoint / TotalActivePoint * ProgressTotalLen
        AddOneRewardView(singleLen, arr[i].archiveId, arr[i])
    end

    XCLOG("len   : "  .. len)

end

--转换未数组格式 并 排序
function ChangeRewardToArr(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key

            index = index + 1
        end

        table.sort(arr, SortRewardFunc)
    end

    return arr
end

--排序
function SortRewardFunc(a, b)
    return a.requirePoint < b.requirePoint
end



--添加一个奖励宝箱
function AddOneRewardView(pX, key, data )
    XCLOG(" AddOneRewardView  ")
    XCLOG(" pX : " .. pX)
    XCLOG(" key :  " .. key)
    XCLOG(" data:   " .. json4lua_encode(data))
    XCLOG(" UserTask.activePoint : " .. UserTask.activePoint)

    local pY = 10

    local fontType = "Default-18"
    local fontSize = 18


    local bgImgUrl = ""
    local addeffectFlag = false
    if (UserTask.activePoint >= data.requirePoint) then
        bgImgUrl = "png/ui/windows/BattleMainWindow/chapter_reward_icon_available.png"
        addeffectFlag = true
    else
        bgImgUrl = "png/ui/windows/BattleMainWindow/chapter_reward_icon_unavailable.png"
    end


    local len = #UserTask.activeRewards
    for i=1, len do
        if (UserTask.activeRewards[i] == tonumber(data.archiveId)) then
            bgImgUrl = "png/ui/windows/BattleMainWindow/chapter_reward_icon_empty.png"
            addeffectFlag = false
        end

    end

    AddImageView(ProgressView, "bg", pX-72/2, pY-27,  72,  72, false, false, false, bgImgUrl, true)
    AddLabelView(ProgressView, "activeLabel", pX-72/2, pY+72/2, 72, 22, AlignCenter, fontType, fontSize, FONT_COLOR_WHITE, false, data.requirePoint .. GetMultiLang("ml_DailyTaskWindow&&targetPointCanGet"))


    if (addeffectFlag) then
        local effectview = AddView( ProgressView, "effectview",  pX-72/2,  pY-27,  2,  2, false, false )
        Addeffect(effectview, EFFECT_TYPE_BAO_XIANG, -1, "clickMark", nil, nil, 72/2-10, 72/2, 1)
    end

    local getRewardButton = AddButtonView( ProgressView, key, pX-72/2, pY-10, 72, 72, "OnActiveRewardClicked", "", 10, ffffff, false, nil, nil, nil, 1)
    getRewardButton:setDefaultClick(false)
end


--点击宝箱
function OnActiveRewardClicked(self)


    local key = self:getTag()
    CurClickKey = key

    XCLOG("ActiveReward[key]  json : " .. json4lua_encode(ActiveReward[key]))


    local tmpData = {}
    local data = ActiveReward[CurClickKey]
    local requirePoint = data.requirePoint

    local getFlag = false
    local len = #UserTask.activeRewards
    for i=1, len do

        --活跃奖励已领取
        if (UserTask.activeRewards[i] == tonumber(CurClickKey)) then

            getFlag = true
            break
        end
    end

    local rewardsFlag = 0
    if (getFlag == false) then
        if (UserTask.activePoint >= requirePoint) then

            rewardsFlag = 1
        else

            rewardsFlag = 2
        end
    end


    -- 显示奖励窗口
    tmpData.getRewardsFlag = getFlag
    tmpData.rewardsFlag = rewardsFlag


    local rewards = ChangeArrDataByRewards(data.rewards)
    local rewardJson = json4lua_encode(rewards)
    XCLOG("rewardJson  : " .. tostring(rewardJson))

    tmpData.rewards = rewards
    local tmpDataStr = json4lua_encode(tmpData)
    XCLOG("tmpDataStr : " .. tostring(tmpDataStr))

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tmpDataStr )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_DAILY_TASK_REWARD, bis, "DailyTaskTipWindow", true)



end



--点击领取奖励按钮
function GetDailyRewards()

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.drawActiveReward"
    DataTable[2] = {CurClickKey}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetDailyRewardsEnd", 1)
end


--调用接口 回调
function GetDailyRewardsEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then

        if (UserTask.activeRewards == nil) then
            UserTask.activeRewards = {}
        end

        table.insert(UserTask.activeRewards, tonumber(CurClickKey))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_task&&activeRewards", json4lua_encode(UserTask.activeRewards))


        XCLOG("UserTask.activeRewards : " .. json4lua_encode(UserTask.activeRewards))
        XCLOG("CurClickKey :  " .. CurClickKey)

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( json4lua_encode(ActiveReward[CurClickKey].rewards) )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

        CreateRewardView()
        CheckDailyRewardCount()
    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end


--初始化数据
function InitData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_task")
    ServeData = nil
    if (jsonStr ~= nil) then
        XCLOG(" userTask json : " .. jsonStr)
        UserTask = json4lua_decode(jsonStr)
        ServeData = UserTask.daily
    end
    if (UserTask == nil) then
        UserTask = {}
        ServeData = {}
    end

    if (UserTask.activePoint == nil) then
        UserTask.activePoint = 0
    end



    TaskConditionData1 = {}
    TaskConditionData2 = {}
    TaskConditionData3 = {}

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

            if (value.type == TASK_TYPE_DAILY) then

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

            end

        end



    end

    TaskBaseData = tempData




    XCLOG("TaskBaseData  : " .. json4lua_encode(TaskBaseData))

    XCLOG("TaskConditionData1  : " .. json4lua_encode(TaskConditionData1))
    XCLOG("TaskConditionData2  : " .. json4lua_encode(TaskConditionData2))
    XCLOG("TaskConditionData3  : " .. json4lua_encode(TaskConditionData3))

end

--初始化
function InitView()

    CreateRewardView()

    AddItemToList()
    UpdateProgressWidth(UserTask.activePoint)
end

--添加任务 到 list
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

    RightPartListView:deleteAllSubView()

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
    RightPartListView:setSize(RightPartListView:getWidth(), RightPartListView:getHeight())

end

--转换成数组格式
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

function SetDataProgressId(data)

    local archiveData = ServeData[data.archiveId]

    if (archiveData.complete == 0) then

        data.progressId = 1

    else

        data.progressId = 2
    end

end




function SortItemFunc(a, b)
    if (a.progressId ~= b.progressId) then
        return a.progressId < b.progressId
    end

    return a.sortId < b.sortId
end


--添加一个任务条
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

    XCLOG("ServeData : " .. json4lua_encode(ServeData))
    XCLOG("data : " .. json4lua_encode(data))
    XCLOG("archiveData : " .. json4lua_encode(archiveData))


    if (curTimes > data.conditionValue) then
        curTimes = data.conditionValue
    end


    local baseview = AddView( RightPartListView, "itembaseview" .. key,  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgImg = nil
    if (archiveData.complete == 1) then
        bgImg = AddImageView(baseview, "bgImg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/TaskWindow/bg_complete.png", true)
        bgImg = AddImageView(baseview, "bgImg", 400, 15,  122,  80, false, false, false, "png/ui/windows/TaskWindow/active_complete_icon.png", true)

    else
        bgImg = AddImageView(baseview, "bgImg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/TaskWindow/bg_normal.png", true)
        bgImg = AddImageView(baseview, "bgImg", 400, 15,  122,  80, false, false, false, "png/ui/windows/TaskWindow/active_normal_icon.png", true)
    end



    local json = DataCenterGetUserArchiveObjectString("task_condition&&" .. data.conditionType)
    local taskCondition = json4lua_decode(json)
    local descLabel = nil
    if (data.conditionParam ~= 0) then

        descLabel = AddLabelView(baseview, "titleLabel", 30, 20, 460, 22, AlignLeft, fontType2, fontSize2, fontColor, false, GetTaskConditionDesc2(data.conditionParam, data.conditionValue, taskCondition.desc2, taskCondition.changeValueType))
    else
        descLabel = AddLabelView(baseview, "titleLabel", 30, 20, 460, 22, AlignLeft, fontType2, fontSize2, fontColor, false, GetTaskConditionDesc(data.conditionValue,taskCondition.desc, taskCondition.changeValueType))
    end


    if (taskCondition.type == 1) then
        AddLabelView(baseview, "numLabel", 30, 65, 500, 22, AlignLeft, fontType2, fontSize2, fontColor, false, tostring(curTimes) .. "/" .. data.conditionValue .. GetMultiLang("ml_DailyTaskWindow&&times"))
    else
        descLabel:setY(descLabel:getY() + 25)
        -- AddLabelView(baseview, "numLabel", 30, 65, 500, 22, AlignLeft, fontType2, fontSize2, fontColor, false, "达到" .. tostring(curTimes) .. "/" .. data.conditionValue)
    end


    AddLabelView(baseview, "activeNumLabel", 45, 37, 500, 22, AlignRight, fontType, fontSize, fontColor, false, "+" .. data.activePoint)


    if (archiveData.complete ~= 1) then
        --未完成
        btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "JumpWindowClick")
        btn:setDefaultClick(false)
    end


end


--跳转相应面板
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

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( "Arena" )
        -- bos:writeBool(true)
        -- bos:writeBool(true)
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( "DailyTaskWindow" )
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

    end


    if (openWindowName ~= "") then

        OpenWindow(openWindowName)
    end


end





--获得任务描述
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


--获得任务描述 小工具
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


--转换成数组格式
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







--更新任务
function UpdateTask(taskType, dataStr)
    XCLOG(" in  UpdateTask ")

    if (taskType == TASK_CHECK_TYPE_FIGHT_POINT_UP) then
        CheckFightPoint()

    end

end




--检测战斗力
function CheckFightPoint()

    local fightNum = GetCurrentTeamFightingNum()
    XCLOG("fightNum : " .. fightNum)
    XCLOG("TaskConditionData3 : " .. json4lua_encode(TaskConditionData3))


    for key, value in pairs(TaskConditionData3) do
        XCLOG("value.id : " .. value.id)
        if (value.id == TASK_CONDITION_TYPE_FIGHT_POINT_UP) then

            XCLOG("value.baseData.conditionValue : " .. value.baseData.conditionValue)

            if (fightNum >= value.baseData.conditionValue and ServeData[value.baseData.id] ~= nil) then
                XCLOG("complete = true")
                ServeData[value.baseData.id]["complete"] = true

            else
                ServeData[value.baseData.id]["progress"] = fightNum
            end
        end

    end

end

--获得当前队伍战斗力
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



--通过类型 把value 转换成相应文字 如关卡名 物品名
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

--转换成关卡名
function ChangeToBattleName(battleId)

    XCLOG(" in  ChangeToBattleName")
    XCLOG( " battleId : " .. battleId)
    local jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. battleId)
    local guanqiaData = json4lua_decode(jsonStr)

    return guanqiaData.name

end

--转换成武侠名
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

--转换成物品名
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
--转换成技能名
function ChangeToSkillLevel(skillLevel)
    XCLOG(" in  ChangeToSkillLevel")

    return LeaderSkillDesc[skillLevel]

end


EquipQualityDesc = nil
--转换成装备颜色
function ChangeToEquipColor(equipQualityLevel)

    XCLOG(" in  ChangeToEquipColor")
    if (EquipQualityDesc == nil) then
        InitEquipQualityDesc()
    end

    return EquipQualityDesc[equipQualityLevel]

end

--转换成装备品质
function InitEquipQualityDesc(  )
    EquipQualityDesc = {}
    EquipQualityDesc[1] = GetMultiLang("ml_DailyTaskWindow&&white")
    EquipQualityDesc[2] = GetMultiLang("ml_DailyTaskWindow&&green")
    EquipQualityDesc[3] = GetMultiLang("ml_DailyTaskWindow&&blue")
    EquipQualityDesc[4] = GetMultiLang("ml_DailyTaskWindow&&orange")
end


--转换成比武排名
function ChangeToPvpRank(value)
    XCLOG(" in  ChangeToPvpRank")

    return (1000000-value)

end



CallHeroLevelDesc = nil
--转换成召唤级别
function ChangeToCallHeroLevel(value)
    if (CallHeroLevelDesc == nil) then
        InitCallHeroLevelDesc()
    end

    return CallHeroLevelDesc[value]
end

--初始化 CallHeroLevelDesc 文字描述
function InitCallHeroLevelDesc(  )
    CallHeroLevelDesc = {}
    CallHeroLevelDesc[1] = GetMultiLang("ml_DailyTaskWindow&&lowCall")
    CallHeroLevelDesc[2] = GetMultiLang("ml_DailyTaskWindow&&highCall")
end


TrainigLevelDesc = nil
--转传成突破等级
function ChangeToTrainingLevel(value)
    if (TrainigLevelDesc == nil) then
        InitTrainigLevelDesc()
    end

    return TrainigLevelDesc[value]
end

--初始化 TrainigLevelDesc 文字描述
function InitTrainigLevelDesc(  )
    TrainigLevelDesc = {}
    TrainigLevelDesc[1] = GetMultiLang("ml_DailyTaskWindow&&normalTrain")
    TrainigLevelDesc[2] = GetMultiLang("ml_DailyTaskWindow&&highTrain")
end

--添加特效
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end



--获得奖励
function OnGetAllStarRewardButtonPressed()

    XCLOG(" in OnGetAllStarRewardButtonPressed ")
    GetDailyRewards()
end


--检测红点
function CheckDailyRewardCount()

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_task&&activeRewards")
    local activeRewards = {}
    if (jsonStr ~= nil) then
        activeRewards = json4lua_decode(jsonStr)
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_task&&activePoint")
    local activePoint = 0
    if (jsonStr ~= nil) then
        activePoint = json4lua_decode(jsonStr)
    end

    XCLOG("CheckDailyRewardCount  activePoint : " .. activePoint)


    ActiveReward = GetActiveReward()

    local len = #activeRewards
    local getRewardEndFlag = false
    local msgCount = 0
    for key, value in pairs(ActiveReward) do

        getRewardEndFlag = false

        for i=1, len do

            if (activeRewards[i] == tonumber(key)) then

                getRewardEndFlag = true
                break
            end
        end

        if (getRewardEndFlag == false) then
            if (activePoint >= value.requirePoint) then
                msgCount = msgCount + 1
            end

        end

    end

    DailyTaskCount = msgCount

    SendPointCount()

end

--去任务面板
function GoTaskWindow()

    OpenWindow("TaskWindow")

end

--更新任务红点
function UpdateTaskPointView()
    if (TaskCount <= 0) then
        NewPointView:setHide(true)
    else
        NewPointNum:setText(TaskCount)
        NewPointView:setHide(false)
    end

    SendPointCount()
end





function OpenWindow(windowName)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool(true)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

--发送红点
function SendPointCount()

    XCLOG(" in SendPointCount    DailyTaskCount + TaskCount : " .. (DailyTaskCount + TaskCount))
    local bos = ByteArrayOutputStream()
    bos:writeInt( DailyTaskCount + TaskCount )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_DAILY_TASK_MSG_COUNT, bis, "HomeWindow" )

end

-- 获得活动奖励 
function GetActiveReward()

    local data = nil
    local json = DataCenterGetUserArchiveObjectString("active_reward")
    local activeReward = json4lua_decode(json)

    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&activeExtraRewardMod");
    local tmpInfo = json4lua_decode( json )
    local silver = level * tmpInfo.value

    local rewards = nil
    for key, value in pairs(activeReward) do

        rewards = value.rewards
        XCLOG("GetActiveReward   rewards : " .. tostring(json4lua_encode(rewards)))
        local len = #rewards

        for key2, value2 in pairs(rewards) do
            --加成银币
            if (key2 == "1") then

                value2.value = value2.value + silver
            end
        end

    end

    return activeReward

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

    elseif msgid == EVENT_UPDATE_TASK then
        XCLOG(" in  daily EVENT_UPDATE_TASK ")
        --更新任务数据
        if is:available() then

            local taskType = is:readInt()
            local dataStr = is:readUTF8()

            UpdateTask(taskType, dataStr)
        end

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_DAILY_TASK then
        XCLOG(" in  daily  EVENT_BACKENDCOMM_GOT_NEW_DAILY_TASK ")
        --任务有变化
        if is:available() then

            local len = is:readInt()
            for i=1, len do
                XCLOG("is:readUTF8() :  " .. is:readUTF8())
            end

        end

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_ACTIVE_POINT then
        XCLOG(" in  daily  EVENT_BACKENDCOMM_GOT_NEW_ACTIVE_POINT ")
        --活跃度有变化
        CheckDailyRewardCount()

        if (is ~= nil) then
            XCLOG("is ~= nil")
            if is:available() then
            XCLOG("is:available()")

                local len = is:readInt()
                    XCLOG("len : " .. len)


            end

        end

    elseif msgid == EVENT_SEND_TASK_COUNT then
        XCLOG(" in EVENT_SEND_TASK_COUNT")

        if is:available() then

            TaskCount = is:readInt()
            XCLOG(" TaskCount : " .. TaskCount)
            UpdateTaskPointView()

        end

    elseif msgid == EVENT_GET_DAILY_TASK_REWARDS then
        OnGetAllStarRewardButtonPressed()

    end
end
































