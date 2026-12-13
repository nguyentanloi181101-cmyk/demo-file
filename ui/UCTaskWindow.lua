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

UCVIPTAG                     = 1
INNOTUCVIP                  = 0
Flag                        = 0

ITEM_EQUIPMENT              = 1
ITEM_EQUIPMENT2             = 9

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

CurrentSelectItem = "1"
IsRefreshed = false
function onShow()
    if IsRefreshed == false then
        GetUCVipAndLevel()
        IsRefreshed = true
    end
    SelectTitle( CurrentSelectItem )
    ComputingRedRound()
end

function onHide()
    
end

function onLoad()
    thisGroup:addListener("NetWork")
	InitXMLUI()
    InitUCVipData()
    InitTitleList()
end


function InitXMLUI()
    TitleList = MainWindow_LeftView_TitleList
    RuleInfo = MainWindow_RightView_RuleInfo
    UCVipButton = MainWindow_RightView_UCVipButton
    RewardsList = MainWindow_RightView_RewardsView_RewardsList
    ReceiveRewardsBtn = MainWindow_RightView_ReceiveRewardsBtn
    RewardsLabel = MainWindow_RightView_rewardsLabel
end

UserLevel = 0
IsUCVip   = nil
function InitUCVipData()
    local aUCVipData = GetDataFromDataCenterByKey("activity_uc_vip")
    if aUCVipData == nil then
        aUCVipData = {}
    end
    UCVipData = {}
    for k,v in pairs(aUCVipData) do
        table.insert(UCVipData , v)
    end
    table.sort(UCVipData,sortFun)
end

function GetUCVipAndLevel()
    UserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    IsUCVip   = GetDataFromDataCenterByKey("UserArchive&&uc_vip")
    Flag = IsUCVip
    if IsUCVip == nil then
        IsUCVip = 0
        Flag = 0
    end
end

function sortFun( a , b )
    return a.sortId < b.sortId
end

function InitTitleList()
    local posY = 0
    local posX = 0
    TitleViewList = {}
    for k,v in pairs(UCVipData) do
        TitleViewList[k] = {}
        TitleViewList[k].baseView = AddView(TitleList, "base", posX, posY, 144, 82, true, false)
        TitleViewList[k].on = AddImageView(TitleViewList[k].baseView, v.id, 0, 0, 133, 81, false, false, false, "png/ui/windows/UCTaskWindow/taskButton_on.png")
        TitleViewList[k].up = AddImageView(TitleViewList[k].baseView, v.id, 0, 0, 144, 82, false, false, false, "png/ui/windows/UCTaskWindow/taskButton.png")
        TitleViewList[k].ViewId = CreateRedPointView(TitleViewList[k].baseView, 1, 100, 0)
        TitleViewList[k].button = AddButtonView(TitleViewList[k].baseView, k, 0, 0, 133, 81, "OnTitleButtonClick", nil, nil, nil, false)
        TitleViewList[k].button:setDefaultClick(false)
        local lab = AddLabelView(TitleViewList[k].baseView, "Tag", 0, 0, 133, 81, AlignCenter, "Default-24", 24, "ffffffff", false, v.statName)
        lab:setTouchEnable(0)
        posY = posY + 81
    end
    TitleList:setSize(TitleList:getWidth(),TitleList:getHeight())
end

function setUCVipTaskMessage( tag )
    RuleInfo:rtClear()
    local rtHeight = RuleInfo:rtAppendText( UCVipData[tonumber(tag)].info, "Default-22" , 22 , "ffffffff", "")
    RuleInfo:setSize(RuleInfo:getWidth(),rtHeight)
    ShowUCVipItems( UCVipData[tonumber(tag)].items )
    ShowUCVipButton(tag)
end

function ShowUCVipItems( items )
    itemsData = nil
    itemsData = {}
    for k,v in pairs(items) do
        local item = nil
        item = {}
        item.id = v.id
        item.count = v.value

        item.name = GetItemBaseInfoById(v.id, "name")
        XCLOG("ucvip test ShowUCVipItems id 1111 name: " .. tostring(item.name))
        item.sortId = GetItemBaseInfoById(v.id, "sortId")
        XCLOG("ucvip test ShowUCVipItems id 1111 sortId: " .. tostring(item.sortId))
        table.insert(itemsData , item)
    end
    table.sort( itemsData, sortFun )

    local posX = 0
    local posY = 0
    local index = 1
    RewardsList:deleteAllSubView()
    RewardsList:scrollToTop()
    for k,v in pairs(itemsData) do
        local src = GetItemImageByID( v.id )
        local baseView = AddView(RewardsList, "base", posX, posY, 81, 105, true, false)
        AddImageView(baseView, v.id, 0, 0, 81, 82, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView(baseView, v.id, 4, 5, 72, 72, false, false, false, src)
        AddLabelView(baseView, "Tag1", 0, 3, 81, 15, AlignRight, "Default-22", 22, "ffffffff", false, v.count)
        AddLabelView(baseView, "Tag2", 0, 82, 81, 15, AlignCenter, "Default-18", 18, "ffffffff", false, tostring(v.name))
        local btn = AddButtonView(baseView, v.id, 0, 0, 81, 82, "OnItemTipClick", nil, nil, nil, false , nil, "", "", 1 )
        btn:setDefaultClick(false)
        posX = posX + 105
        index = index + 1

        if index > 4 then
            posY = posY + 105
            posX = 0
            index = 1
        end
    end
    RewardsList:setSize(RewardsList:getWidth(),RewardsList:getHeight())
end

CurrentSelectTaskId = nil
function ShowUCVipButton( tag )
    --是否是VIP
    CurrentSelectTaskId = nil
    if tonumber(IsUCVip) == UCVIPTAG then
        ReceiveRewardsBtn:setHide(false)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
        MainWindow_RightView_UCVipButtonLabel:setText(GetMultiLang("ml_ActivitysWindow&&xufeihuiyuan"))
    else
        ReceiveRewardsBtn:setHide(true)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
        MainWindow_RightView_UCVipButtonLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentOpen"))
        return
    end

    local taskId = UCVipData[tonumber(tag)].id
    local limitLevel = GetDataFromDataCenterByKey("activity_uc_vip&&"..taskId.."&&condition")
    if UserLevel >= limitLevel then
        ReceiveRewardsBtn:setHide(false)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
    else
        ReceiveRewardsBtn:setHide(true)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
        return
    end 

    ReceiveRewardsBtn:setTag(taskId)
    local isGot = nil
    if taskId == "uc_fristlogin" then
        isGot = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristlogin")
        if isGot == nil then
            isGot = 0
        end
    elseif taskId == "uc_dailylogin" then
        isGot = GetDataFromDataCenterByKey("UserArchive&&daily_count&&uc_dailylogin")
        if isGot == nil then
            local dailyTab = GetDataFromDataCenterByKey("UserArchive&&daily_count")
            dailyTab["uc_dailylogin"] = 0
            local jsonstr = json4lua_encode(dailyTab)
            XCLOG("dailyTab..."..jsonstr)
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count", jsonstr)
            GetDataFromDataCenterByKey("UserArchive&&daily_count")
            isGot = 0
        end
    elseif taskId == "uc_fristpay" then
        isGot = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristpay")
        if isGot == nil then
            isGot = 0
        end
        local payNum = tonumber(DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay&&coin"))
        if (payNum > 0) and (isGot == 0) then
            isGot = 0
        else
            if isGot == 1 then
                isGot = 1
            else
                isGot = 2
            end
        end
    elseif taskId == "uc_level" then
        isGot = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_level")
        if isGot == nil then
            isGot = 0
        end
        local limitLevel = GetDataFromDataCenterByKey("activity_uc_vip&&uc_level&&condition")
        if (UserLevel >= limitLevel) and (isGot == 0) then
            isGot = 0
        else
            if isGot == 1 then
                isGot = 1
            else
                isGot = 2
            end
        end
    end

    CurrentSelectTaskId = taskId
    if isGot == 0 then
        ReceiveRewardsBtn:setHide(false)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
        ChangeRedPointNumByViewId(viewId, 1)
    elseif isGot == 2 then
        ReceiveRewardsBtn:setHide(true)
        RewardsLabel:setText(GetMultiLang("ml_ActivitysWindow&&currentGet"))
        ChangeRedPointNumByViewId(viewId, 0)
    else
        ReceiveRewardsBtn:setHide(true)
        RewardsLabel:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))
        ChangeRedPointNumByViewId(viewId, 0)
    end
end

function OnItemTipClick( self )
    local itemId = self:getTag()
    local iconURL = GetItemImageByID(itemId)
    local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
    local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
    ShowToolTip( MainWindow, self, iconURL, name, des, nil, nil, nil , itemId )
end

function SelectTitle( tag )
    XCLOG("tag...."..tag)
    for k,v in pairs(TitleViewList) do
        v.on:setHide(false)
        v.up:setHide(true)
        v.button:setHide(false)
    end
    XCLOG("tag...."..tag)
    TitleViewList[tonumber(tag)].up:setHide(false)
    TitleViewList[tonumber(tag)].button:setHide(true)
    setUCVipTaskMessage(tag)
end


function OnTitleButtonClick( self )
    local tag = self:getTag()
    CurrentSelectItem = tag
    SelectTitle(tag)
end


function OnPressReceiveRewardsBtn( self )
    MainWindow_RightView:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.drawUcVipPack"
    requestData[2] = {self:getTag()}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("requestDataJsonStr..."..requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "ondrawUcVipPackCallBack", 1)
end

function ondrawUcVipPackCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        ReceiveRewardsBtn:setHide(true)
        RewardsLabel:setText(GetMultiLang("ml_DailyTaskWindow&&hasGes"))
        local v = 1
        local jsonstr = json4lua_encode(v)
        XCLOG("CurrentSelectTaskId..."..CurrentSelectTaskId)
        if CurrentSelectTaskId == "uc_fristlogin" then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&uc_fristlogin", jsonstr)
        elseif CurrentSelectTaskId == "uc_dailylogin" then
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&uc_dailylogin", jsonstr)
        elseif CurrentSelectTaskId == "uc_fristpay" then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&uc_fristpay", jsonstr)
        elseif CurrentSelectTaskId == "uc_level" then
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&uc_level", jsonstr)
        end
        ComputingRedRound()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow_RightView:setEnable(true)
end

function OnPressUCVipButton( self )
    -- local bos = ByteArrayOutputStream()
    -- bos:writeInt( 1 )
    -- local bis = OutputStreamToInputStream( bos )
    -- sendEvent( EVENT_CHANNEL_PLATFORM_ADUCVIP_LOGIN, bis, "UCTaskWindow")
    -- sendEvent( EVENT_CHANNEL_PLATFORM_ADUCVIP_LOGIN, bis, "HomeWindow")
    -- XCLOG("消息发送了。。。")

    PlatformANUCEnterVIPUI()
end

function ComputingRedRound()
    local isGot1 = nil
    local isGot2 = nil
    local isGot3 = nil
    local isGot4 = nil
    local limitLevel1 = 0
    local limitLevel2 = 0
    local limitLevel3 = 0
    local limitLevel4 = 0
    if IsUCVip == UCVIPTAG then

        limitLevel1 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_fristlogin&&condition")
        if limitLevel1 > UserLevel then
            isGot1 = 1
        else
            isGot1 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristlogin")
            XCLOG("isGot1..."..isGot1)
            if isGot1 == nil then
                isGot1 = 0
            end
        end
        

        limitLevel2 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_dailylogin&&condition")
        if limitLevel2 > UserLevel then
            isGot2 = 1
        else
            isGot2 = GetDataFromDataCenterByKey("UserArchive&&daily_count&&uc_dailylogin")
            if isGot2 == nil then
                isGot2 = 0
            end
        end
        

        
        limitLevel3 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_fristpay&&condition")
        if limitLevel3 > UserLevel then
            isGot3 = 1
        else
            isGot3 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristpay")
            if isGot3 == nil then
                isGot3 = 0
            end
            local payNum = tonumber(DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay&&coin"))
            if payNum > 0 and isGot3 == 0 then
                isGot3 = 0
            else
                isGot3 = 1
            end
        end
        

        
        limitLevel4 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_level&&condition")
        if limitLevel4 > UserLevel then
            isGot4 = 1
        else
            isGot4 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_level")
            if isGot4 == nil then
                isGot4 = 0
            end
        end
    else
        ChangeRedPointNumByViewId(TitleViewList[1].ViewId, 0)
        ChangeRedPointNumByViewId(TitleViewList[2].ViewId, 0)
        ChangeRedPointNumByViewId(TitleViewList[3].ViewId, 0)
        ChangeRedPointNumByViewId(TitleViewList[4].ViewId, 0)
        return
    end

    if isGot1 == 0 then
        ChangeRedPointNumByViewId(TitleViewList[1].ViewId, 1)
    else
        ChangeRedPointNumByViewId(TitleViewList[1].ViewId, 0)
    end

    if isGot2 == 0 then
        ChangeRedPointNumByViewId(TitleViewList[2].ViewId, 1)
    else
        ChangeRedPointNumByViewId(TitleViewList[2].ViewId, 0)
    end

    if isGot3 == 0 then
        ChangeRedPointNumByViewId(TitleViewList[3].ViewId, 1)
    else
        ChangeRedPointNumByViewId(TitleViewList[3].ViewId, 0)
    end

    if isGot4 == 0 then
        ChangeRedPointNumByViewId(TitleViewList[4].ViewId, 1)
    else
        ChangeRedPointNumByViewId(TitleViewList[4].ViewId, 0)
    end
end

function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then
        OnLogOut()
    end
end

function OnLogOut()
    IsRefreshed = false
end




