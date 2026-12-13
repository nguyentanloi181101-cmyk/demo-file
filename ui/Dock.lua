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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1




-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

NewFriendMsgCount = 0
FriendMsgInitEndFlag = false
IsRefreshed = false

CallActionsCount = 0
PieceActionsCount = 0
SoulStoneCount = 0
CallingRedPointID = nil
ActivityRedPointID = nil
ShopRedPointId = nil
HeroRedPointID = nil
AllianceRedPointID = nil
LockAlliance = false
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
    StartGuideMode()
    CheckHasName()
    StartNewGuideMode()
    StartLevelGuideMode()
    CheckBindingId()


    if IsRefreshed == false then
        RefreshDockActions(true)
    end
end

function RefreshDockActions( needRefresh)
    RefreshActivityActions()
    RefreshHerosActions()
    if needRefresh == true then
        InitFriendMsgCount()
    end
    InitPieceCompCount()
    InitEquipRedCount()
    InitSoulShopRedPoint()
    InitShopRedPoint()
    LoadRechargeGroup()
    IsRefreshed = true
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
    GuideFlag = false
end

function onLoad()
	GeneralInitialization()
    if GetIsForAppStoreReview()==true then
        FooterButtonBar_ActivitySelected:setHide(true)
        FooterButtonBar_ActivityUnselected:setHide(true)
        FooterButtonBar_Activity:setHide(true)
        FooterButtonBar_ActivityRedPointView:setHide(true)
    else
        FooterButtonBar_ConfigSelected:setHide(true)
        FooterButtonBar_ConfigUnselected:setHide(true)
        FooterButtonBar_Config:setHide(true)
    end
    ChannelID = getConfig("channel")
    RefreshAllianceTreasureBowlRedPoint()
end

function RefreshAllianceTreasureBowlRedPoint( ... )
    local allianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
    if allianceId == 0 or allianceId == nil then
        return
    end
    local DataTable = {}
    DataTable[1] = "Alliance.getAllianceInfo"
    DataTable[2] = {allianceId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "RefreshRedPointEnd", 1)
end

function RefreshRedPointEnd( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "RefreshRedPointEnd  str : " .. str )
    local treasurePersonalData = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure")
    TerasureBoxData = GetDataFromDataCenterByKey("alliance_treasure_reward")
    if treasurePersonalData == nil then
        treasurePersonalData = {}
    end
    local treasureData = json4lua_decode(str).treasure
    BoxCountGot = 0
    if (ec == 0) then
        --宝箱按钮
        for k = 1,4 do
            k = tostring(k)
            if treasureData.sum >= TerasureBoxData[k].requireSilver then
                if treasurePersonalData.rewards == nil or treasurePersonalData.rewards == {} then
                    BoxCountGot = BoxCountGot + 1
                else
                    BoxCountGot = BoxCountGot + 1
                    for key,value in pairs(treasurePersonalData.rewards) do
                        if value == k then
                            BoxCountGot = BoxCountGot - 1
                        end
                    end
                end
            end
        end

        if BoxCountGot > 0 then
            LockAlliance = true
        else
            LockAlliance = false
        end
        ChangeRedPointNumByViewId(AllianceRedPointID,BoxCountGot)
    end
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    NewFriendMsgIcon = FooterButtonBar_NewFriendMsgIcon
    NewMsgNum = FooterButtonBar_NewFriendMsgIcon_MsgNum
    MaskBlack = FooterButtonBar_MaskBlack

    NewFriendMsgIcon:setHide(true)
    
    ActivityRedPointID = CreateRedPointView(FooterButtonBar_ActivityRedPointView, 0, 65, 0)
    CallingRedPointID = CreateRedPointView(FooterButtonBar_CallHeroRedPointView, 0, 65, 0)
    ShopRedPointId = CreateRedPointView(FooterButtonBar_ShopRedPointView, 0, 65, 0)
    HeroRedPointID = CreateRedPointView(FooterButtonBar_HeroRedPointView, 0, 65, 0)
    AllianceRedPointID = CreateRedPointView(FooterButtonBar_AllianceRedPointView, 0, 65, 0) 
    thisGroup:addListener("NetWork")
    thisGroup:addListener("DataCenter")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_CALLBACK, EVENT_ROOKIEGUIDE_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_DISABLE_DOCK, EVENT_DISABLE_DOCK)
    thisGroup:addListenerMsgRange(EVENT_ENABLE_DOCK, EVENT_ENABLE_DOCK)
    thisGroup:addListenerMsgRange(EVENT_GUIDE_DOCK_HOMEBTN, EVENT_GUIDE_DOCK_HOMEBTN)
    thisGroup:addListenerMsgRange(EVENT_GUIDE_DOCK_HEROSBTN, EVENT_GUIDE_DOCK_HEROSBTN)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_DOCK_SELECTED_BUTTON, EVENT_CHANGE_DOCK_SELECTED_BUTTON)
    thisGroup:addListenerMsgRange(EVENT_DOCK_ACTIVITY_ACTIONS, EVENT_DOCK_ACTIVITY_ACTIONS)
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_FREE_CALLING_ACTIONS, EVENT_FREE_CALLING_ACTIONS)
    thisGroup:addListenerMsgRange(EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE, EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE)
    thisGroup:addListenerMsgRange(EVENT_FREE_SOUL_STONE, EVENT_FREE_SOUL_STONE)
    thisGroup:addListenerMsgRange(EVENT_REFRESH_SOUL_STONE_ACTIONS, EVENT_REFRESH_SOUL_STONE_ACTIONS)
    thisGroup:addListenerMsgRange(EVENT_GAME_ENTER_FOREGROUND, EVENT_GAME_ENTER_FOREGROUND)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_SHOW_SHOP_RED_POINT, EVENT_SHOW_SHOP_RED_POINT)
    thisGroup:addListenerMsgRange(EVENT_FREE_PIECE_ACTIONS, EVENT_FREE_PIECE_ACTIONS)
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM, EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM)   --资源包下载提示，点击确定后回调事件
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWNLOAD_FINISHED, EVENT_RESOURCE_DOWNLOAD_FINISHED)           --资源包下载完成事件
    thisGroup:addListenerMsgRange(EVENT_SHOW_DOCK_WEEK_GUIDE_CALLHERO, EVENT_SHOW_DOCK_WEEK_GUIDE_CALLHERO )           --资源包下载完成事件
    thisGroup:addListenerMsgRange(EVENT_DOCK_OPEN_ALLIANCE, EVENT_DOCK_OPEN_ALLIANCE )
    thisGroup:addListenerMsgRange( EVENT_SHOW_BLACK_DOCK, EVENT_SHOW_BLACK_DOCK )
    thisGroup:addListenerMsgRange( EVENT_HIDE_BLACK_DOCK, EVENT_HIDE_BLACK_DOCK )

    UnSelectedImages = nil
    UnSelectedImages = {}
    UnSelectedImages["Home"] = FooterButtonBar_HomeUnselected
    UnSelectedImages["Heros"] = FooterButtonBar_HerosUnselected
    UnSelectedImages["CallHero"] = FooterButtonBar_CallHeroUnSelected
--    UnSelectedImages["Village"] = FooterButtonBar_VillageUnselected
    UnSelectedImages["Activity"] = FooterButtonBar_ActivityUnselected
--    UnSelectedImages["Friends"] = FooterButtonBar_FriendsUnselected
    UnSelectedImages["Shop"] = FooterButtonBar_ShopUnselected
    UnSelectedImages["Alliance"] = FooterButtonBar_AllianceUnselected
	UnSelectedImages["Config"] = FooterButtonBar_ConfigUnselected

    LoadTrumpGroup()
    XCLOG("GeneralInitialization")
end

function LoadTrumpGroup()

    local group = UI:FindGroup("TrumpWindow")
    if group == nil then
        group = UI:LoadFromXml("ui/TrumpWindow.xml")
    end

end

function LoadRechargeGroup()
    local group = UI:FindGroup("RechargeWindow")
    if group == nil then
        group = UI:LoadFromXml("ui/RechargeWindow.xml")
    end
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_DOCK_OPEN_ALLIANCE then
        OnPressChangeSeneBtnByType( "Alliance" )
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_DISABLE_DOCK then
    	XCLOG( "EVENT_DISABLE_DOCK")
        FooterButtonBar:setEnable(false)
    elseif msgid == EVENT_ENABLE_DOCK then
    	XCLOG( "EVENT_ENABLE_DOCK")
        FooterButtonBar:setEnable(true)
    elseif msgid == EVENT_GUIDE_DOCK_HOMEBTN then
        local guideInfo = is:readUTF8()
        AddGuideMaskOnHomeBtn(guideInfo)
    elseif msgid == EVENT_GUIDE_DOCK_HEROSBTN then
        local guideInfo = is:readUTF8()
        AddGuideMaskOnHerosBtn(guideInfo)
    elseif msgid == EVENT_CHANGE_DOCK_SELECTED_BUTTON then
    	local buttonName = is:readUTF8()
    	XCLOG( "Current Selected Dock Button is " .. buttonName )
    	ChangeSelectedImage( buttonName )
    elseif msgid == EVENT_DOCK_ACTIVITY_ACTIONS then
        if is:available() then
            local actionsCount = is:readInt()
            ConfigActivityActions(actionsCount)
        end

    elseif msgid == EVENT_GAME_LOG_OUT then

        -- FriendMsgInitEndFlag = false
        DefaultHashKey = nil
        
    elseif msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        
        RefreshDockActions(true)

    elseif msgid == EVENT_FREE_CALLING_ACTIONS then
        if is:available() then
            CallActionsCount = is:readInt()
            ConfigCallHeroActions(CallActionsCount)
        end

    elseif msgid == EVENT_FREE_SOUL_STONE then
        XCLOG(" in  EVENT_FREE_SOUL_STONE ")
        --[[

            if is:available() then
                SoulStoneCount = is:readInt()
                ConfigHeroActions(SoulStoneCount)
            end
        ]]

    elseif msgid == EVENT_FREE_PIECE_ACTIONS then
        XCLOG(" in  EVENT_FREE_PIECE_ACTIONS ")

        if is:available() then
            PieceActionsCount = is:readInt()
            ConfigHeroActions(PieceActionsCount)
        end

    elseif msgid == EVENT_GAME_ENTER_FOREGROUND then
        local group = UI:FindGroup("BattleMainFrame")
        if group ~= nil then
            if group:isHide() == false then
                return
            end
        end
        RefreshDockActions(false)

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_SHOW_SHOP_RED_POINT then
        if is:available() then
            local actionsCount = is:readInt()
            ConfigShopActions(actionsCount)
        end

    elseif msgid == EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM then
        XCLOG( "Receive EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM")
        OnDownLoadResourceConfirmed()

    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
        XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED")
        OnDownLoadResourceComplete()
    elseif msgid == EVENT_SHOW_DOCK_WEEK_GUIDE_CALLHERO then
        --显示弱引导，点击召唤按钮
        ShowWeekGuideCallHero()
    elseif msgid == EVENT_SHOW_BLACK_DOCK then
        MaskBlack:setHide(false)
    elseif msgid == EVENT_HIDE_BLACK_DOCK then
        MaskBlack:setHide(true)
    end
end

function RefreshActivityActions()
    sendEvent(EVENT_REFRESH_ACTIVITY_ACTIONS, nil, "ActivitysWindow")
end

function RefreshHerosActions()
    sendEvent(EVENT_REFRESH_CALLING_ACTIONS, nil, "CallHeroWindow")
end

function RefreshSoulStone()
    sendEvent(EVENT_REFRESH_SOUL_STONE_ACTIONS, nil, "SoulStoneHeroWindow")
end

function InitFriendMsgCount()
    if (FriendMsgInitEndFlag) then
        -- return
    end

    NewFriendMsgCount = 0
    UserMsgData = {}

    FriendMsgInitEndFlag = true

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&viewMsgIndex")
    local viewMsgIndex = json4lua_decode(json)

    local json2 = DataCenterGetUserArchiveObjectString("UserArchive&&user_msg")

    if (json2 ~= nil) then
        UserMsgData = json4lua_decode( json2 )
    end
    if (UserMsgData == nil) then
        UserMsgData = {}
    end
    XCLOG("viewMsgIndex : " .. viewMsgIndex)
    viewMsgIndex = tonumber(viewMsgIndex)
    XCLOG("viewMsgIndex : " .. json4lua_encode(UserMsgData))
    for key, value in pairs(UserMsgData) do

        if ((value.type == 1) or (value.type == 2 and value.params and value.params.isWin == 1)) and (value.id > viewMsgIndex) then
            NewFriendMsgCount = NewFriendMsgCount + 1
        end
    end

    -- if (NewFriendMsgCount > 0)  then


        local bos = ByteArrayOutputStream()
        bos:writeInt( NewFriendMsgCount )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FRIEND_MSG_COUNT, bis, "FriendManagerWindow")
    -- end
end

function InitPieceCompCount()
    sendEvent( EVENT_INIT_COMP_PIECE_NEW_POINT, nil, "BagWindow")
end

function InitEquipRedCount()
    sendEvent( EVENT_INIT_EQUIP_RED_POINT, nil, "EquipmentWindow")
end

function InitSoulShopRedPoint()
    sendEvent( EVENT_INIT_SOUL_SHOP_POINT, nil, "SoulShopWindow")
end

function InitShopRedPoint()
    sendEvent( EVENT_INIT_SHOP_WINDOW, nil, "ShopWindow")
end



-- *************************************************
-- onEvent Functions
-- *************************************************

function OnPressChangeSeneBtn( self )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
	local level = json4lua_decode( json )
	local tmpInfo = nil
	local buttonClickedSuccess = true;
    ClearRookieGuideMask()
    local buttonID = self:getTag()
    
    local currentWindow = nil

    if buttonID == 'Heros' then
        currentWindow = UI:FindGroup("HeroManagerWindow")
        if currentWindow ~= nil and currentWindow:isHide() == false then
            return
        end
        showWindow("HeroManagerWindow",false)
        if GuideStep == GUIDE_UPGRADE_HERO then
            sendBuiltInStatEvent(20701)
        end
    elseif buttonID == 'Home' then
        currentWindow = UI:FindGroup("HomeWindow")
        if currentWindow ~= nil and currentWindow:isHide() == false then
            return
        end
        showWindow("HomeWindow",true)
        if GuideStep == GUIDE_BATTLE_SECOND then
            sendBuiltInStatEvent(20305)
        elseif GuideStep == GUIDE_BATTLE_THIRD then
            sendBuiltInStatEvent(20506)
        end
	elseif buttonID == 'CallHero' then
        if GuideStep == GUIDE_CALL_HERO then
            sendBuiltInStatEvent(20201)
        end
        showWindow( "CallHeroWindow" )
    elseif buttonID == 'Activity' then
    	json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity");
    	tmpInfo = json4lua_decode( json )
    	if level<tmpInfo.value then
    		ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_Dock&&activitysLevelLock",1,tmpInfo.value), 1 )
    		buttonClickedSuccess = false
		else
            currentWindow = UI:FindGroup("ActivitysWindow")
            if currentWindow ~= nil and currentWindow:isHide() == false then
                return
            end
            FooterButtonBar:setEnable(false)

            CheckNewGuideOnActivity()
        	showWindow("ActivitysWindow",true)
        end
	elseif buttonID == 'Shop' then
        showWindow("ShopWindow",false)
        XCLOG("sendBuiltInStatEvent(700)")
        sendBuiltInStatEvent(700)

    elseif buttonID == 'Alliance' then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAlliance");
        tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            --ShowFloatMessageOnHomeWindow("帮派功能 " ..  .. " 级开启" )
            ShowFloatMessageOnHomeWindow(GetMultiLang2("ml_Dock&&kaiqi",1,tmpInfo.value))
        else
            if ChannelID==CHANNEL_APP_STORE then
                --IOS版本不需要下载UI资源包
                sendEvent(EVENT_ENTER_FAIRY_LAND, nil, "FairyLand", true)
                showWindow("FairyLand",false)

                TreasureBowlRewards()
            else
                if StartResourceAddonCheck(kResourceAddonTypeUI)==true then
                    sendEvent(EVENT_ENTER_FAIRY_LAND, nil, "FairyLand", true)
                    showWindow("FairyLand",false)
                    TreasureBowlRewards()
                    if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
                        -- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
                        SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallbackNoCheck )
                    end
                else
                    --提示下载UI资源包
                    ShowDownLoadTip( kResourceAddonTypeUI )
                end
            end
            BoxCountGot = 0
            LockAlliance = false
            ChangeRedPointNumByViewId(AllianceRedPointID,BoxCountGot)
            -- 无论是否下载资源包，跳过向导
            if (LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] == 1) then
                LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] = 2
                RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_ALLIANCE)
            end
        end
	elseif buttonID=="Config" then
		showWindow("SetupWindow",false)
    end
    
    if buttonClickedSuccess==true then
		ChangeSelectedImage( buttonID )    
    end
    
    sendEvent( EVENT_CLICK_DOCK_TO_CHANGE_WINDOW, bis, "AllHerosWindow")
    XCLOG( "GuideStep : " .. GuideStep )
    XCLOG( "GUIDE_FINAL_STEP : " .. GUIDE_FINAL_STEP )
    if GuideStep < GUIDE_FINAL_STEP then
        XCLOG("--5--")
        sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    end
end

function OnPressChangeSeneBtnByType( type )
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    local tmpInfo = nil
    local buttonClickedSuccess = true;
    ClearRookieGuideMask()
    local buttonID = type
    
    local currentWindow = nil

    if buttonID == 'Heros' then
        currentWindow = UI:FindGroup("HeroManagerWindow")
        if currentWindow ~= nil and currentWindow:isHide() == false then
            return
        end
        showWindow("HeroManagerWindow",false)
        if GuideStep == GUIDE_UPGRADE_HERO then
            sendBuiltInStatEvent(20701)
        end
    elseif buttonID == 'Home' then
        currentWindow = UI:FindGroup("HomeWindow")
        if currentWindow ~= nil and currentWindow:isHide() == false then
            return
        end
        showWindow("HomeWindow",true)
        if GuideStep == GUIDE_BATTLE_SECOND then
            sendBuiltInStatEvent(20305)
        elseif GuideStep == GUIDE_BATTLE_THIRD then
            sendBuiltInStatEvent(20506)
        end
    elseif buttonID == 'CallHero' then
        if GuideStep == GUIDE_CALL_HERO then
            sendBuiltInStatEvent(20201)
        end
        showWindow( "CallHeroWindow" )
    elseif buttonID == 'Activity' then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity");
        tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_Dock&&activitysLevelLock",1,tmpInfo.value), 1 )
            buttonClickedSuccess = false
        else
            currentWindow = UI:FindGroup("ActivitysWindow")
            if currentWindow ~= nil and currentWindow:isHide() == false then
                return
            end
            FooterButtonBar:setEnable(false)

            CheckNewGuideOnActivity()
            showWindow("ActivitysWindow",true)
        end
    elseif buttonID == 'Shop' then
        showWindow("ShopWindow",false)
        XCLOG("sendBuiltInStatEvent(700)")
        sendBuiltInStatEvent(700)

    elseif buttonID == 'Alliance' then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAlliance");
        tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            --ShowFloatMessageOnHomeWindow("帮派功能 " ..  .. " 级开启" )
            ShowFloatMessageOnHomeWindow(GetMultiLang2("ml_Dock&&kaiqi",1,tmpInfo.value))
        else
            if ChannelID==CHANNEL_APP_STORE then
                --IOS版本不需要下载UI资源包
                sendEvent(EVENT_ENTER_FAIRY_LAND, nil, "FairyLand", true)
                showWindow("FairyLand",false)

                TreasureBowlRewards()
            else
                if StartResourceAddonCheck(kResourceAddonTypeUI)==true then
                    sendEvent(EVENT_ENTER_FAIRY_LAND, nil, "FairyLand", true)
                    showWindow("FairyLand",false)
                    TreasureBowlRewards()
                    if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
                        -- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
                        SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallbackNoCheck )
                    end
                else
                    --提示下载UI资源包
                    ShowDownLoadTip( kResourceAddonTypeUI )
                end
            end
            BoxCountGot = 0
            LockAlliance = false
            ChangeRedPointNumByViewId(AllianceRedPointID,BoxCountGot)
            -- 无论是否下载资源包，跳过向导
            if (LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] == 1) then
                LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] = 2
                RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_ALLIANCE)
            end
        end
    elseif buttonID=="Config" then
        showWindow("SetupWindow",false)
    end
    
    if buttonClickedSuccess==true then
        ChangeSelectedImage( buttonID )    
    end
    
    sendEvent( EVENT_CLICK_DOCK_TO_CHANGE_WINDOW, bis, "AllHerosWindow")
    XCLOG( "GuideStep : " .. GuideStep )
    XCLOG( "GUIDE_FINAL_STEP : " .. GUIDE_FINAL_STEP )
    if GuideStep < GUIDE_FINAL_STEP then
        XCLOG("--5--")
        sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    end
end

function TreasureBowlRewards( )
    if LockAlliance == true then
        XCLOG("AllianceShopWindow......z")
        sendEvent( EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL, nil, "AllianceShopWindow")
        showWindow( "AllianceShopWindow" , true )
        
    end
    return
end

function showWindow( windowName,showBlackScreen )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	
	sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView") --通过Dock切换面板需要清除掉Window堆栈，否则再进入其他面板后，返回时会出现问题
end

function ShowFloatMessageOnHomeWindow( contentInfo , duration )
	ShowFloatMessage( contentInfo, duration )
--	local bos = ByteArrayOutputStream()
--    bos:writeUTF8( contentInfo )
--    bos:writeInt( duration )
--    local bis = OutputStreamToInputStream( bos )
--    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
--sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "HomeWindow")
end

UnSelectedImages = nil
function ChangeSelectedImage( newButtonName )
--	SelectedImages[currButtonName]:setHide(true)
	if CurrentButtonName==nil then
		CurrentButtonName = "Home"
	end
	XCLOG( "New Selected Button Name is " .. newButtonName )
	XCLOG( "Current Selected Button Name is " .. CurrentButtonName )
    XCLOG("UnSelectedImages : " .. json4lua_encode(UnSelectedImages))
	UnSelectedImages[CurrentButtonName]:setHide(false)
	UnSelectedImages[newButtonName]:setHide(true)
	CurrentButtonName = newButtonName
end
-- *************************************************
-- 新手向导部分 start
-- *************************************************

GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"

function StartGuideMode()
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = nil
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end

function IntoGuideMode()
    GuideFlag = true

    if GuideStep == GUIDE_CALL_HERO then
        PlayVoicePrompt(3,1,FooterButtonBar) -- 江湖险恶，点击抽将
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        XCLOG("Dock IntoGuideMode 1")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_CallHero)
        XCLOG("Dock IntoGuideMode 2")
        RookieGuideRegisterGroup("Dock")
        XCLOG("Dock IntoGuideMode 3")
        RookieGuideShowMaskMode1(tx, ty, tw, th)
        XCLOG("Dock IntoGuideMode 4")
        RookieGuideShowFingerTip(tcx, ty)
        XCLOG("Dock IntoGuideMode 5")
        local guideMessage = GetMultiLang("ml_Guide&&5_HeroManagerWindow_CallButton")
        XCLOG("Dock IntoGuideMode 6")
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
        XCLOG("Dock IntoGuideMode 7")
    elseif GuideStep == GUIDE_SWALLOW_CARD_SECOND or GuideStep == GUIDE_UPGRADE_HERO then
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideSetMode4Target( FooterButtonBar_Heros, false )
        RookieGuideShowFingerTip(tcx, ty)
    else
        --sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    end
end

function AddGuideMaskOnHomeBtn( info )
    GetGuideStep()
    if GuideStep == GUIDE_BATTLE_SECOND then
        PlayVoicePrompt(3,9,FooterButtonBar) -- 少侠队伍实力变强了，快去战斗消灭敌人吧
    end
    if info == nil then
        info = ""
    end
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    RookieGuideRegisterGroup("Dock")
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Home)
    if GuideStep >= GUIDE_FINAL_STEP then
        RookieGuideShowMaskMode4(tx, ty, tw, th)
    else
        RookieGuideShowMaskMode1(tx, ty, tw, th)
    end
    RookieGuideShowFingerTip(tcx, ty)
    RookieGuideTopPanelAppendText(info, "Default-24", 24, "ffffffff")
    RookieGuideUpLoadTopPanelContent()
end

function AddGuideMaskOnHerosBtn( info )
    GetGuideStep()
    if info == nil then
        info = ""
    end
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    RookieGuideRegisterGroup("Dock")
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
    RookieGuideShowMaskMode1(tx, ty, tw, th)
    RookieGuideShowFingerTip(tcx, ty)
    RookieGuideTopPanelAppendText(info, "Default-24", 24, "ffffffff")
    RookieGuideUpLoadTopPanelContent()
end

function CheckHasName()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&customName")
	local playerName = ""
	if json~=nil then
		playerName = json4lua_decode( json )
	end

    if (playerName == "") then
        -- showWindow("ChangeNameWindow", false)
    end

    if GuideStep == GUIDE_CREATE_NAME and playerName == "" then
        showWindow("ChangeNameWindow", false)
    end
end





function StartNewGuideMode()
    GetNewGuideStep()
    XCLOG("NewGuideStep  ... >> " .. NewGuideStep)

    --StartNewGuideEquip()
    StartNewGuideUpSkill()
    StartNewGuideActivity()
    StartNewGuideSoulStone()

end


function StartNewGuideEquip()

    if NewGuideStep < NEW_GUIDE_EQUIP or NewGuideStep >= NEW_GUIDE_EQUIP_FINAL then
        return
    end
    IntoNewGuideMode()
end


function StartNewGuideUpSkill()

--[[
    if NewGuideStep ~= NEW_GUIDE_UP_SKILL then
        return
    end
    IntoNewGuideMode()
]]


end

function StartNewGuideActivity()

    if NewGuideStep ~= NEW_GUIDE_ACTIVITY then
        return
    end
    IntoNewGuideMode()
end

function StartNewGuideSoulStone()


    if NewGuideStep ~= NEW_GUIDE_SOUL_STONE then
        return
    end
    IntoNewGuideMode()
end


NewGuideStep = nil
function GetNewGuideStep()

    NewGuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.newGuide then
        NewGuideStep = ClientEventData.newGuide
    else
        ClientEventData.newGuide = 0
    end

end

function IntoNewGuideMode()

    GuideFlag = true

    if (NewGuideStep < NEW_GUIDE_EQUIP_FINAL) then
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Village)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

--[[
    elseif (NewGuideStep == NEW_GUIDE_UP_SKILL) then
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
]]

    elseif (NewGuideStep == NEW_GUIDE_ACTIVITY) then
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_ActivityUnselected)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    elseif (NewGuideStep == NEW_GUIDE_SOUL_STONE) then
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    end
end

function ConfigActivityActions( count )
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
	local level = json4lua_decode( json )
    if level >= 5 then
        ChangeRedPointNumByViewId(ActivityRedPointID, count)
    else
        ChangeRedPointNumByViewId(ActivityRedPointID, 0)
    end
end

function ConfigHeroActions( count )
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
	local level = json4lua_decode( json )
    if level >= 5 then
        ChangeRedPointNumByViewId(HeroRedPointID, count)
    else
        ChangeRedPointNumByViewId(HeroRedPointID, 0)
    end
end

function ConfigCallHeroActions( count )
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
	local level = json4lua_decode( json )
    if level >= 4 then
        ChangeRedPointNumByViewId(CallingRedPointID, count)
    else
        ChangeRedPointNumByViewId(CallingRedPointID, 0)
    end
end

function ConfigShopActions(count)
    ChangeRedPointNumByViewId(ShopRedPointId, count)
end

function CheckNewGuideOnActivity()

    if NewGuideStep == NEW_GUIDE_ACTIVITY then

        sendEvent(EVENT_ACTIVITY_FIRST_ENTER, nil, "ActivitysWindow", true)
        RequestBackEndToRecordNewGuideStep()
    end

end

function RequestBackEndToRecordNewGuideStep()
    if NewGuideStep == NEW_GUIDE_ACTIVITY then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end
-- *************************************************
-- 新手向导部分 end
-- *************************************************


-- *************************************************
-- 等级向导部分 start
-- *************************************************

function StartLevelGuideMode()
    GetLevelGuideData()

    InLevelGuideMode()

end


LevelGuideData = nil
function GetLevelGuideData()

    LevelGuideData = {}
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.levelGuide then
        LevelGuideData = ClientEventData.levelGuide
    end

end


function InLevelGuideMode()

    XCLOG("LEVEL_GUIDE_TYPE_HERO_TRAINING : " .. tostring(LEVEL_GUIDE_TYPE_HERO_TRAINING))
    XCLOG("LevelGuideData : " .. tostring(json4lua_encode(LevelGuideData)))

    if (LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] == 1) then

        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

        GuideFlag = true

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] == 1) then

        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

        GuideFlag = true

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == 1) then

        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_Heros)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

        GuideFlag = true

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] == 1) then

        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_AllianceUnselected)
        RookieGuideRegisterGroup("Dock")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

        GuideFlag = true

    end
end

function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 2 then
        ClearRookieGuideMask()
        ClientEventData.levelGuide = LevelGuideData
        local obj = {}
        obj.levelGuide = ClientEventData.levelGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, LevelGuideType .. LevelGuideData[LevelGuideType]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)

        UpdateDateCenterForClientEvent()
    end
end

-- *************************************************
-- 等级向导部分 end
-- *************************************************

DefaultHashKey = nil
GuideFlag = false
function CheckBindingId()
    if (ChannelID ~= CHANNEL_APP_STORE) then
        return
    end

    if (GuideFlag == true) then
        return
    end


    if DefaultHashKey == nil then
        InitSaveData()
    end

    local hashKey = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    if (GetIsForAppStoreReview()==false and hashKey == DefaultHashKey) then
        CheckBindingIdStart()
    end

end

function InitSaveData()

    local fis = FileInputStream("../Documents/SaveData")
    OldSaveData = {}
    if fis:available() ~= 0 then
        local str = fis:readUTF8()
        OldSaveData = json4lua_decode(str)
        if getPlatformToStr() == "Windows Phone 8" then
            fis:delete()
        end
    end

    GetDefaultHashKey()

end

function GetDefaultHashKey()

    local idData = OldSaveData.idData

    if (idData ~= nil) then
        for key, value in pairs(idData) do
            XCLOG("getDefaultHashKey  key ,,, " .. key)
            if (key == "-1") then
                DefaultHashKey = value.hashKey
                break
            end
        end
    end

    if (DefaultHashKey == nil) then
        DefaultHashKey = -1
    end

end

function CheckBindingIdStart()

    local level = GetDataCenterInfoTool("UserArchive&&player_info", "level")

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    local data = nil
    if (json ~= nil) then
        data = json4lua_decode(json)
    end
    if (data == nil) then
        data = {}
    end

    local coin = tonumber(data.coin)

    XCLOG("level ::::" .. tostring(level))
    if (level >= 14 or (coin ~= nil and coin > 0)) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_LoginWindow&&defaultAccountTip"), nil, nil, ChangeDefaultId, nil)
    end


end

function ChangeDefaultId()
    XCLOG("ChangeDefaultId .. ")
    sendEvent( EVENT_CHANGE_DEFAULT_ID, nil, "LoginWindow", true )

    GameLogout()

    local view = UI:FindGroup("LoginWindow")
    if view==nil then
        view=UI:LoadFromXml("ui/LoginWindow.xml")
    end
    if view~=nil then
        view:setHide(false)
        thisGroup:setHide(true)
    end
end


-- *************************************************
-- 资源包下载相关逻辑 start
-- *************************************************

-- 显示 是否下载资源的提示面板/资源下载失败后是否重新下载面板
function ShowDownLoadTip( tipType )
    --弹出提示资源下载的面板
    local bos = ByteArrayOutputStream()                         
    bos:writeUTF8( "Dock" )
    bos:writeInt( tipType )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_RESOURCE_DOWN_LOAD_TIP, bis, "MessageLayer" )
end

-- 确定开始资源下载
function OnDownLoadResourceConfirmed()
    XCLOG( "Enter OnDownLoadResourceConfirmed ")
    if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
        -- 校验之前是否点击过下载
        SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallback )
    else
        DownloadResourceAddon(false, false, true)
    end
end

-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallback" ) 
    if success==true then
        --成功，开始下载
        DownloadResourceAddon(false, false, true) 
    else
        --失败
        ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 3 )
    end
end

--资源下载完成
function OnDownLoadResourceComplete()
    XCLOG( "Enter OnDownLoadResourceComplete" )
    --进行资源校验
    if CheckResourceAddonFlagFromStorage(kResourceAddonTypeUI)==true then
        sendEvent(EVENT_ENTER_FAIRY_LAND, nil, "FairyLand", true)
        showWindow("FairyLand",false)
    else
        -- ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_download_pack_check_failed"),3 )
        ShowDownLoadTip( kResourceAddonTypeUIFailed )
    end
end

-- 空回调，当用小号玩游戏时请求后台后回调用
function OnSetupUserAddonPreferenceCallbackNoCheck( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallbackNoCheck")
end

-- *************************************************
-- 资源包下载相关逻辑 end
-- *************************************************

-- *************************************************
-- 弱引导相关逻辑 start
-- *************************************************

--显示弱引导：点击召唤
function ShowWeekGuideCallHero()
    XCLOG( "Enter ShowWeekGuideCallHero")
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(FooterButtonBar_CallHero)
    RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
end

-- *************************************************
-- 弱引导相关逻辑 end
-- *************************************************


