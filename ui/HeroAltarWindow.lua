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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
ActivityID = nil
ActivityConfigData = nil
TotalFreeCount = 0
AltarCost = 0
AltarTransValue = 0
LeftFreeCount = 0
AllActivityData = nil
HasGotSettings = false
RankData = nil
MyRank = 0
EndingStatus = false
RewardStatus = false
HasConfigedRewards = false
RewardsData = {}
CommonRewardsData = {}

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
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    if HasGotSettings == false then
        ConfigSettingData()
        HasGotSettings = true
    end
    GetRankData()
    ConfigAltarData()
    ConfigWindowStatus()
    ConfigCurrentAltarValue()
    if HasConfigedRewards == false then
        ConfigRewardsData()
        HasConfigedRewards = true
        ConfigRuleInfo()
    end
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
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    AuraValue = MainWindow_RightPart_AuraValue
    RankValue = MainWindow_RightPart_RankValue
    FreeHint = MainWindow_RightPart_FreeHint
    RankButton = MainWindow_RightPart_RankButton
    UpgradeButton = MainWindow_RightPart_UpgradeButton
    RuleInfo = MainWindow_RuleInfo
    CommonButtonView = MainWindow_RightPart_CommonButtonView
    TenButtonView = MainWindow_RightPart_TenButtonView
    TenBtnName = MainWindow_RightPart_TenButtonView_BtnName
    TenCostCount = MainWindow_RightPart_TenButtonView_Count
    TenCostIcon = MainWindow_RightPart_TenButtonView_Yuanbao
    CommonBtnName = MainWindow_RightPart_CommonButtonView_BtnName
    CommonCostCount = MainWindow_RightPart_CommonButtonView_Count
    CommonCostIcon = MainWindow_RightPart_CommonButtonView_Yuanbao
    RewardsTitle = MainWindow_RightPart_RewardsView_RewardsTitle
    RewardsView = MainWindow_RightPart_RewardsView
    
    ParticleFXView = MainWindow_ParticleFX:addControl("ParticleView")
    ParticleFXView:setHide(true)
end

function ClearWindow()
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

function GetRankData()
    RankData = {}
    MyRank = 0
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.getDrawPackRank"
    DataTable[2] = {ActivityID}
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetRankData", 1)
end

function OnGetRankData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("RankDataJson: " .. dataJson)
        RankData = json4lua_decode(dataJson)
        GetMyRankInfo()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function GetMyRankInfo()
    local uid = GetPlayerUID()
    for i,currentData in ipairs(RankData) do
        if currentData.uid == uid then
            MyRank = currentData.rank
            break
        end
    end
    if MyRank > 0 then
        DynamicConfigRichTextColor(RankValue, GetMultiLang2("ml_HeroAltarWindow&&rank_hint",1, MyRank), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    else
        DynamicConfigRichTextColor(RankValue, GetMultiLang2("ml_HeroAltarWindow&&rank_hint",1, GetMultiLang("ml_HeroAltarWindow&&no_ranking")), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    end
    RefreshButtonStatus()
end

function ConfigSettingData()
    TotalFreeCount = GetGlobalSettingsValueByKey("drawPackActivityDailyFreeCount")
    AltarCost = GetGlobalSettingsValueByKey("drawPackActivityPerCost")
    AltarTransValue = GetGlobalSettingsValueByKey("drawPackActivityPerPoint")
end

function ConfigAltarData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
    MainWindow_LeftPart_DescriptionInfo:setText(ActivityConfigData.content)
    RankButton:setText(GetMultiLang("ml_HeroAltarWindow&&rank_btn"))
    UpgradeButton:setHide(true)
    CommonButtonView:setHide(true)
    TenButtonView:setHide(true)
    TenBtnName:setText(GetMultiLang("ml_HeroAltarWindow&&altar_ten_btn"))
    TenCostCount:setText(AltarCost * 10)
    CommonBtnName:setText(GetMultiLang("ml_HeroAltarWindow&&altar_btn"))
    CommonCostCount:setText(AltarCost)
    RewardsTitle:setText(GetMultiLang("ml_HeroAltarWindow&&reward_title"))
end

function ConfigCurrentAltarValue()
    local altarDataJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity")
    ActivityAltarData = {}
    ActivityAltarData.sum = 0
    ActivityAltarData.reward = 0
    ActivityAltarData.rewards = {}
    AllActivityData = {}
    if altarDataJson ~= nil then
        local hasData = false
        AllActivityData = json4lua_decode(altarDataJson)
        for key in pairs(AllActivityData) do
            if key == tostring(ActivityID) then
                hasData = true
                ActivityAltarData = AllActivityData[key]
                break
            end
        end
        if hasData == false then
            AllActivityData[tostring(ActivityID)] = ActivityAltarData
        end
    end
    DynamicConfigRichTextColor(AuraValue, GetMultiLang2("ml_HeroAltarWindow&&aura_hint",1, ActivityAltarData.sum), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    
    CurrentAltarCount = 0
    altarCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&drawPackCount")
    if altarCountJson ~= nil then
        CurrentAltarCount = json4lua_decode(altarCountJson)
    end
    LeftFreeCount = TotalFreeCount - CurrentAltarCount
    FreeHint:setText(GetMultiLang2("ml_GeneralLang&&free_times", 2, LeftFreeCount, TotalFreeCount))
    
    if LeftFreeCount > 0 then
        CommonCostIcon:setHide(true)
        CommonCostCount:setText(GetMultiLang("ml_GeneralLang&&free_hint") .. " " .. LeftFreeCount .. "/" .. TotalFreeCount)
        CommonCostCount:setColor(FONT_COLOR_GREEN)
        FreeHint:setHide(false)
    else
        CommonCostIcon:setHide(false)
        CommonCostCount:setText(AltarCost)
        CommonCostCount:setColor(FONT_COLOR_YELLOW)
        FreeHint:setHide(true)
    end
end

function RefreshButtonStatus()
    local severTime = DataCenterGetServerTime()
    EndingStatus = false
    RewardStatus = false
    if severTime > tonumber(ActivityConfigData.endTime) then
        FreeHint:setHide(true)

        local hasGot = false
        if MyRank > 0 then
            if ActivityAltarData.reward == 1 then
                hasGot = true
            end
            if hasGot == true then
                EndingStatus = true
            else
                RewardStatus = true
            end
        else
            EndingStatus = true
        end
    end
    
    if EndingStatus == true then
        UpgradeButton:setHide(false)
        UpgradeButton:setText(GetMultiLang("ml_GeneralLang&&activity_ending"))
    elseif RewardStatus == true then
        UpgradeButton:setHide(false)
        UpgradeButton:setText(GetMultiLang("ml_GeneralLang&&get_reward"))
    else
        CommonButtonView:setHide(false)
        TenButtonView:setHide(false)
    end
end

function OnUpgradeButtonPressed(self)
    if RewardStatus == true then
        GetRankingRewardRequest()
        return
    elseif EndingStatus == true then
        return
    end
end

function OnCommonBtnClick( self )
    if LeftFreeCount > 0 then
        StartUpgrade(0)
    else
        local coinValue = 0
        local coinJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
        if coinJson ~= nil then
            coinValue = json4lua_decode(coinJson)
        end
        if coinValue < AltarCost then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
        else
            StartUpgrade(0)
        end
    end
end

function OnTenBtnClick( self )
    local coinValue = 0
    local coinJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
    if coinJson ~= nil then
        coinValue = json4lua_decode(coinJson)
    end
    if coinValue < AltarCost*10 then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        StartUpgrade(1)
    end
end

function GetRankingRewardRequest()
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.drawPackRankReward"
    DataTable[2] = { ActivityID }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGotRewardCallback", 1)
end

function OnGotRewardCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local rewardCallBackData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)

        ActivityAltarData.reward = 1
        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity", json4lua_encode(AllActivityData))
        RefreshButtonStatus()
        
        local rewardsTable = {}
        for key in pairs(rewardCallBackData.rewards) do
            local obj = {}
            obj.id = key
            obj.value = rewardCallBackData.rewards[key]
            table.insert(rewardsTable,obj)
        end
        local rewardsTableJson = json4lua_encode(rewardsTable)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardsTableJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function StartUpgrade(altaType)
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.drawPackActivity"
    DataTable[2] = { ActivityID, altaType }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
end

function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        CallBackData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&drawPackCount", json4lua_encode(CurrentAltarCount+1))

        ActivityAltarData.sum = CallBackData.sum
        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity", json4lua_encode(AllActivityData))
        
        sendEvent( EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow")
        
        ParticleFXView:setHide(false)
        ParticleFXView:setParticleAciton("UI-lingqizhi")
        ParticleFXView:setParticleLoop(1)
        ParticleFXView:setParticleCallback("onParticl1CallBack")
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function onParticl1CallBack()
    MainWindow:setEnable(true)
    ParticleFXView:setHide(true)
    ConfigCurrentAltarValue()

    local rewardsTable = {}
    for key in pairs(CallBackData.items) do
        local obj = {}
        obj.id = key
        obj.value = CallBackData.items[key]
        table.insert(rewardsTable,obj)
    end
    if #rewardsTable > 1 then
        local rewardsTableJson = json4lua_encode(rewardsTable)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( rewardsTableJson )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
    else
        local info = GetItemBaseInfoById(rewardsTable[1].id, "name") .. " x " .. rewardsTable[1].value
        ShowFloatMessage(GetMultiLang("ml_GeneralLang&&got_rewards") .. info, 1)
    end

    if CallBackData.rank > 0 then
        DynamicConfigRichTextColor(RankValue, GetMultiLang2("ml_HeroAltarWindow&&rank_hint",1, CallBackData.rank), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    else
        DynamicConfigRichTextColor(RankValue, GetMultiLang2("ml_HeroAltarWindow&&rank_hint",1, GetMultiLang("ml_HeroAltarWindow&&no_ranking")), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE)
    end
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

function OnGotoRecharge(self)
    showWindow("RechargeWindow",true,true)
end

function OnGotoRanking(self)
    local idBos = ByteArrayOutputStream()
    idBos:writeUTF8( ActivityID )
    local idBis = OutputStreamToInputStream( idBos )
    sendEvent( EVENT_SET_PAYACTIVITY_TYPE, idBis, "HeroAltarRankingWindow")
    showWindow("HeroAltarRankingWindow",true,true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************


function ConfigRewardsData( )
    RewardsData = {}
    CommonRewardsData = {}
    for i, currentReward in ipairs(ActivityConfigData["rewards"]) do
        if tonumber(currentReward.num) == 99998 then
            RewardsData = currentReward.items
        elseif tonumber(currentReward.num) == 99997 then
            CommonRewardsData = currentReward.items
        end
    end
    ConfigRewardsView()
end

function ConfigRewardsView( )
    local posX = 0
    local posY = 40
    for i, key in ipairs(RewardsData) do
        local baseView      = AddView( RewardsView, "baseView", posX, posY, 83, 110, false, false )
        XCLOG("lalallalaal key: " .. key)
        AddImageView( baseView, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        local itemImage     = AddImageView( baseView, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageByID(key))
        AddButtonView( baseView, key, 0, 0, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        local nameLabel     = AddLabelView( baseView, "name", 0, 83, 83, 18, AlignCenter,"Default-18", 18, "ffffffff", false, GetItemBaseInfoById(key, "name") )
        posX                = posX + 95
    end
end

function OnItemClicked( self )
    local id                = self:getTag()
    local itemName          = GetItemBaseInfoById(id, "name")
    local itemDes           = GetItemBaseInfoById(id, "desc1")
    local iconURL           = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, itemName, itemDes , nil , nil , nil , id)
end

function ConfigRuleInfo()
    local name = ""
    local commonRewardsStr = " "
    local superRewardsStr = " "
    local len1 = #RewardsData
    local len2 = #CommonRewardsData
    for i, key in ipairs(RewardsData) do
        name = GetItemBaseInfoById(key, "name")
        superRewardsStr = superRewardsStr .. name
        if i < len1 then
            superRewardsStr = superRewardsStr .. ", "
        end
    end
    for i, key in ipairs(CommonRewardsData) do
        name = GetItemBaseInfoById(key, "name")
        commonRewardsStr = commonRewardsStr .. name
        if i < len2 then
            commonRewardsStr = commonRewardsStr .. ", "
        end
    end
    DynamicConfigRichTextColor(RuleInfo, GetMultiLang2("ml_HeroAltarWindow&&rule_info", 3, TotalFreeCount, commonRewardsStr, superRewardsStr), "Default-20", 20, FONT_COLOR_WHITE)
end












