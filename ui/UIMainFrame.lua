-- UIMainFrame.xml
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
AllViews = {}
AllViews[1] = "UIMainView"
AllViews[2] = "BattleMainFrame"
AllViews[3] = "Arena"
Header = nil					-- 个人信息栏
Dock = nil

CurrentView = nil
ViewWaitingToShow = nil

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


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    GameInitialization()
    FlagInitialization()
end

function ReloadGame()
	XCLOG( "Enter ReloadGame")
	GeneralInitialization()
	HeaderInitialization()
	DockInitialization()
	HeaderMaskInitialization()
	MessageLayerInitialization()
	BlackScreenInitialization()
	CheckBattleExist()
--	CurrentView:setHide(false)
	
	sendEvent( EVENT_REFRESH_WINDOW, nil , "Header")
	sendEvent( EVENT_ENABLE_DOCK, nil , "Dock" )
end

function GameInitialization()
	LoadAllViews()
	local currentChannelID = getChannel()
	if currentChannelID ~= CHANNEL_IOS_EN_M50 and currentChannelID ~= CHANNEL_ANDROID_EN_M50 and currentChannelID ~= CHANNEL_IOS_CN_M50 and currentChannelID ~= CHANNEL_ANDROID_CN_M50 then
    	SetGameNotification()
    end
end

--初始化所有前台所需的标记位
function FlagInitialization()
	local jsonValue = json4lua_encode( false )
	XCLOG("CustomData&&Flag&&isInSaodangStatus is " .. jsonValue)
	DataCenterUpdateUserArchiveObject( "CustomData&&Flag&&isInSaodangStatus", jsonValue )		--是否处于扫荡状态
end

--检查之前是否有未完成的战斗，如果有则进入战斗
function CheckBattleExist()
	GetGuideStep()
	if GuideStep==0 or GuideStep==1 then
		return
	end
	XCLOG( 'CheckBattleExist')
	local userMissionInfo = {}
	local userMissionStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission" );
	if userMissionStr~=nil then
		userMissionInfo = json4lua_decode( userMissionStr );
	end
	
	local elementMissionJson = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&currMission" );
	local elementMissionInfo = nil
	if elementMissionJson~=nil then
		elementMissionInfo = json4lua_decode( elementMissionJson )
	end
    
    if userMissionInfo.currMission~=nil and userMissionInfo.currMission.missionId ~= nil and tonumber(userMissionInfo.currMission.missionId) > 0 then
    	HideHeader()
    	ContinueLastBattle( userMissionInfo.currMission )
    elseif elementMissionInfo~=nil and elementMissionInfo.missionId~=nil and tonumber(elementMissionInfo.missionId)>0 then
    	HideHeader()
    	ContinueLastElementBattle( elementMissionInfo )
    else
    	XCLOG( "Open Homd Window at begin")
    	local bos = ByteArrayOutputStream()
	    bos:writeUTF8( "HomeWindow" )
	    bos:writeBool( false )
        bos:writeBool( false )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" ,true)
		ShowViewWhileLoad = true
    	LoadViewByName( "UIMainView" )
--    	CurrentView:setHide(false)
    end
    thisGroup:setHide(false)
    hideAwaitingPrompt()
end

function ContinueLastElementBattle( missionInfo )
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , UIMainView )

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId" );
	local currTeamId = json4lua_decode ( json )
	local dataStr = json4lua_encode( missionInfo );
	LoadViewByName( "BattleMainFrame" )
	
	--判断是否打通过当前关卡
	local missionWinned = true
	
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( missionInfo.missionId )
    bos2:writeUTF8( 0 )
	bos2:writeUTF8( dataStr )
	bos2:writeBool( true )
	bos2:writeInt( currTeamId )
	bos2:writeBool( missionWinned )
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_ELEMENT_BATTLE_INFO, bis2, "BattleMainFrame")
end


function ContinueLastBattle( missionInfo )
    sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , UIMainView )

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId" );
	local currTeamId = json4lua_decode ( json )
	local dataStr = json4lua_encode( missionInfo.monsters );
	LoadViewByName( "BattleMainFrame" )
	
	--判断是否打通过当前关卡
	local missionWinned = false
	json = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. missionInfo.missionId .. "&&starLv" )
	if json~=nil then
		local starGot = json4lua_decode( json )
		if starGot>0 then
			missionWinned =	true
		end
	end
	
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( missionInfo.missionId )
    bos2:writeUTF8( missionInfo.fuid )
	bos2:writeUTF8( dataStr )
	bos2:writeBool( true )
	bos2:writeInt( currTeamId )
	bos2:writeBool( missionWinned )

    local typeJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionInfo.missionId .. "&&type" )
	local missionType = json4lua_decode( typeJson )
	XCLOG("missionInfo.missionId ..... :"..missionInfo.missionId )
	XCLOG("missionTypefhjksghkjfgh:"..missionType)
	if missionType == 4 then
		XCLOG("名将楼")
		bos2:writeUTF8( "0" )
	else
		XCLOG("missionInfo.fuidfhjksghkjfgh:"..missionInfo.fuid)
		if missionInfo.fuid == 0 then
			XCLOG("助阵关卡")
			local helperJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionInfo.missionId .. "&&HelperID" )
			local helperId = json4lua_decode(helperJson)
			bos2:writeUTF8( helperId )
			XCLOG("..helperId:"..helperId)
		else
			XCLOG("普通关卡")
			bos2:writeUTF8( "0" )
		end
	end
	
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
	--sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , UIMainView )
end


function OnRequestUserInfoCallback( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	XCLOG( "Error Code is : " .. errorCode )
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
   	if msgid == EVENT_HIDE_HEADER then
   		XCLOG( "Received event Hide_header")
   		HideHeader()
   		
    elseif msgid == EVENT_SHOW_HEADER then
    	XCLOG( "Received event Show_header 1")
   		ShowHeader()
   		XCLOG( "Received event Show_header 2")
    
    elseif msgid == EVENT_HIDE_DOCK then
    	XCLOG( "Received event Hide_dock")
   		HideDock()
        HideScrollingTip()
    
    elseif msgid == EVENT_SHOW_DOCK then
    	XCLOG( "Received event Show_dock")
   		ShowDock()
   		XCLOG( "EVENT_SHOW_DOCK -----1")
        ShowScrollingTip("",SCROLLING_TIP_WINDOW)
        XCLOG( "EVENT_SHOW_DOCK -----2")

    elseif msgid == EVENT_HIDE_CHATINGROOM then
    	XCLOG( "Received event Hide_ChatingRoom")
    	HideChatingRoom()
    	
    elseif msgid == EVENT_SHOW_CHATINGROOM then
    	XCLOG("Received event Show_ChatingRoom")
		ShowChatingRoom()
    
    elseif msgid == EVENT_OPEN_VIEW then
        HideScrollingTip()
    	local ViewName = is:readUTF8()
    	ShowViewWhileLoad = is:readBool()	--是否立即显示新加载的View，有些View需要在自己初始化数据完成后再自行显示，例如BattleMainFrame
    	local needBlackScreen = is:readBool()
        if needBlackScreen==true then
        	ViewWaitingToShow = ViewName
        	ShowBlacksScreen()
        else
        	LoadViewByName( ViewName )
        end
    
    elseif msgid == EVENT_OPEN_VIEW_WITH_WINDOW then
    	local ViewName = is:readUTF8()
    	ShowViewWhileLoad = is:readBool()
    	local needBlackScreen = is:readBool()
    	WindowWaitingToShow = is:readUTF8()
        if needBlackScreen==true then
        	ViewWaitingToShow = ViewName
        	ShowBlacksScreen()
        else
        	LoadViewByName( ViewName )
        end
    
    elseif msgid == EVENT_SHOW_BLACK_SCREEN_COMPLETE then
    	--local CallbackName = is:readUTF8()
    	--if CallbackName=="ShowBlackScreenCallback" then
    		ShowBlackScreenCallback()
    	--end
    
    elseif msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
    	XCLOG( "Get PlayerInfo Complete" )
    	GameInitialization()
    
    elseif msgid == EVENT_CHANGE_MUSIC then
    	XCLOG( "Enter Change Music")
    	local musicSrc = is:readUTF8()
    	local isRepeat = is:readBool()
--    	local forsePlay = is:readBool()		--强制从头播放
    	
    	if forsePlay==true then
    		StopBackgroundMusic()
    		PlayBackgroundMusic( musicSrc, isRepeat )
    		CurrentMusicSrc = musicSrc
    		return 
    	end
    	
    	if CurrentMusicSrc==nil then
			StopBackgroundMusic()
    		PlayBackgroundMusic( musicSrc, isRepeat )
    		XCLOG( "New Music is : ".. musicSrc )
    		CurrentMusicSrc = musicSrc  	
    	else
    		XCLOG( "Current Music played is : " .. CurrentMusicSrc )
    		XCLOG( "New Music is : " .. musicSrc )
    		if CurrentMusicSrc~=musicSrc then
    			StopBackgroundMusic()
	    		PlayBackgroundMusic( musicSrc, isRepeat )
	    		XCLOG( "Current Music played : ".. musicSrc )
	    		CurrentMusicSrc = musicSrc
--	    	elseif IsPlayingBackgroundMusic()==false then
--	    		PlayBackgroundMusic( musicSrc, isRepeat )
--	    		CurrentMusicSrc = musicSrc
    		end
    	end
    
    elseif msgid == EVENT_ALL_WINDOWS_LOADED then
    	HeaderInitialization()
    	ChatingRoomInitialization()
	    DockInitialization()
	    HeaderMaskInitialization()
	    MessageLayerInitialization()
	    BlackScreenInitialization()
	    CheckBattleExist()
    
    elseif msgid == EVENT_BACK_TO_LOGIN then
    	--通过游戏内建的 返回登录 注销游戏
    	HideCurrentView()
    	HideHeader()
    	HideDock()
    	thisGroup:setHide(true)
    	
    	sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView") --清除掉Window堆栈
    
    elseif msgid == EVENT_RELOAD_GAME then
    	XCLOG( "Enter ReloadGame")
    	thisGroup:setHide(false)
    	ReloadGame()
    elseif msgid == EVENT_GAME_LOG_OUT then
    	--通过91的sdk注销游戏
    	XCLOG("anysdk test gamelogout mainframe out 1")
    	local curChannel = getConfig("channel")
    	--*******************************************************
    	--此处对QuickSdk 安卓渠道特殊判断解决游戏登出崩溃问题(可能为线程问题)
    	--*******************************************************
    	if curChannel ~= CHANNEL_ANDROID_CN_JHQYZ and curChannel ~= CHANNEL_ANDROID_CN_JHQYZ_XQ and curChannel ~= CHANNEL_ANDROID_CN_BTJHQYZ and curChannel ~= CHANNEL_ANDROID_CN_QINIANBT then
    		StopBackgroundMusic()
    	end
    	XCLOG("anysdk test gamelogout mainframe out 2")
    	HideCurrentView()
    	XCLOG("anysdk test gamelogout mainframe out 5")
    	thisGroup:setHide(true)
    	XCLOG("anysdk test gamelogout mainframe out 6")
    	sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView") --清除掉Window堆栈
    	XCLOG("anysdk test gamelogout mainframe out 7")
    end
end

function HideCurrentView()
	-- CurrentView:setHide(true)
	-- sendEvent( EVENT_HIDE_CURRENT_WINDOW , nil, "UIMainView" )
	ShowWindowByName("LoginWindow", false)
end

function BlackScreenInitialization()
	local view = UI:FindGroup("BlackScreen")
	local path = "ui/BlackScreen.xml"
    if view==nil then
        view=UI:LoadFromXml(path)
    end
    if view~=nil then
		view:setZIndex(999)
		Background:sortByZIndex()
	end
end

function MessageLayerInitialization()
	local view = UI:FindGroup("MessageLayer")
	local path = "ui/MessageLayer.xml"
    if view==nil then
        view=UI:LoadFromXml(path)
    end
    if view~=nil then
		view:setZIndex(998)
		Background:sortByZIndex()
	end
end

HeaderPositionY = 0
function HeaderInitialization()
	if Header==nil then
		Header = UI:LoadFromXml("ui/Header.xml")
	end
end

DockPositionY = 0
function DockInitialization()
	if Dock==nil then
		Dock = UI:LoadFromXml("ui/Dock.xml")
	end
end

function ChatingRoomInitialization()
	if ChatingRoom == nil then
		ChatingRoom = UI:LoadFromXml("ui/ChatingRoomWindow.xml")
	end
end

--上方和下方的遮罩条
function HeaderMaskInitialization()

end

function LoadViewByName( name )
    path = "ui/" .. name .. ".xml"
    XCLOG( "Load View name is " .. name)
    local view=UI:FindGroup(name)
    if view==nil then
        view=UI:LoadFromXml(path)
    end
    if view~=nil then
		if CurrentView~=nil and CurrentView:isHide()==false then
			XCLOG( "Set Current view hide " .. CurrentView:getID() )
			XCLOG( "New View is " .. view:getID() )
			CurrentView:setHide(true)
		end
		if CurrentView~=nil and CurrentView:isHide()==true then
			XCLOG( "Current view is hide " .. CurrentView:getID() )
		end
		
		CurrentView = view
		
		if WindowWaitingToShow~=nil then
			XCLOG( "WindowWaitingToshow is " .. WindowWaitingToShow)
			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( WindowWaitingToShow )
		    bos:writeBool( false )
            bos:writeBool( false )
		    local bis = OutputStreamToInputStream( bos )
		    sendEvent( EVENT_OPEN_WINDOW, bis, name,true )
		    WindowWaitingToShow = nil
		else
			--如果没有Window要显示，则在这里隐藏幕布，否则在UIMainView中隐藏
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
		end
		
		if ShowViewWhileLoad==true then
			XCLOG( "Show New View " .. name)
			view:setHide(false)
		end
		
	end
end

function ShowBlacksScreen()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( thisGroup:getID() )
    bos:writeInt( EVENT_SHOW_BLACK_SCREEN_COMPLETE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BLACK_SCREEN, bis, "BlackScreen",true )
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function ShowHeader()
	XCLOG( "Received event Show_header 1.1")
	if( Header~=nil and Header:isHide()==true ) then
		XCLOG( "Received event Show_header 1.2")
		Header:setHide(false)
		XCLOG( "Received event Show_header 1.3")
	end
end

function HideHeader()
	XCLOG("anysdk test gamelogout HideHeader 1")
	if( Header~=nil and Header:isHide()==false ) then
		XCLOG("anysdk test gamelogout HideHeader 2")
		Header:setHide(true)
		XCLOG("anysdk test gamelogout HideHeader 3")
	end
end

function ShowDock()
	XCLOG( "Received event Show_dock 1")
    if Dock~=nil then
    	XCLOG( "Received event Show_dock 2")
        Dock:setHide(false)
        XCLOG( "Received event Show_dock 3")
	end
end

function HideDock()
	if( Dock~=nil and Dock:isHide()==false ) then
		Dock:setHide(true)
	end
end

function ShowChatingRoom()
	if ChatingRoom ~= nil then
		XCLOG("显示聊天")
		ChatingRoom:setHide(false)
	end
end

function HideChatingRoom()
	if ChatingRoom ~= nil then
		ChatingRoom:setHide(true)
	end
end

--function TweenHeaderIn()
--	Dock:setPositionTrans(Dock:getX(), Dock:getY(), Dock:getX(), DockPositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
--	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
--end
--
--function TweenHeaderOut()
--	Dock:setPositionTrans(Dock:getX(), Dock:getY(), Dock:getX(), DockPositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
--end
--
--function TweenDockIn()
--
--end
--
--function TweenDockOut()
--
--end

function ShowBlackScreenCallback()
	XCLOG("View waiting to load is " .. ViewWaitingToShow)
	if ViewWaitingToShow~=nil then
		LoadViewByName ( ViewWaitingToShow )
	end
end

--初始化时对所有view进行预加载
function LoadAllViews()
--	do return end
	XCLOG( "Load All Views")
	local allViewLength = #AllViews
	for i=1, allViewLength do
		path = "ui/" .. AllViews[i] .. ".xml"
    	local view=UI:FindGroup(AllViews[i])
    	if view==nil then
        	view=UI:LoadFromXml(path)
--        	view:setHide( false )
    	end
    
    	if view~=nil then
        	view:setHide(true)
    	end
	end
end

--获取当前向导步骤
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


--设置游戏推送
function SetGameNotification()
    cancelLocalNotification()
    local systemTime = getCurrTime()
    local severTime = DataCenterGetServerTime()
    local currentDayTime = getCurrentDayStartTimeStamp()

    --喝酒提醒
    local firstDrinkTime 	= 12
    local secondDrinkTime 	= 18
    local thirdDrinkTime 	= 21
    local firstTimeStap 	= currentDayTime + firstDrinkTime * 3600
    local secondTimeStap 	= currentDayTime + secondDrinkTime * 3600
    local thirdTimeStap 	= currentDayTime + thirdDrinkTime * 3600
    local firstNoticeTime 	= firstTimeStap - severTime
    local secondNoticeTime 	= secondTimeStap - severTime
    local thirdNoticeTime 	= 0

    local CurChannel = getConfig("channel")
    if CurChannel == CHANNEL_APP_TW or CurChannel == CHANNEL_ANDROID_TW or CurChannel == CHANNEL_WIN_PHONE_8_TW or CurChannel == CHANNEL_ANDROID_58PAY or CurChannel == CHANNEL_ANDROID_TWLZ or CurChannel == CHANNEL_ANDROID_IPART_TW or CurChannel == CHANNEL_ANDROID_COOINS_TW or CurChannel == CHANNEL_ANDROID_TWTY or CurChannel == CHANNEL_APP_TWTY then
    	thirdNoticeTime 	= thirdTimeStap - severTime
    end

    for i=1, 14 do
        if firstNoticeTime > 0 then
            setupLocalNotification(GetMultiLang("ml_GeneralLang&&notification_drink_1"), "", (systemTime + firstNoticeTime) * 1000)
        end
        if secondNoticeTime > 0 then
            setupLocalNotification(GetMultiLang("ml_GeneralLang&&notification_drink_2"), "", (systemTime + secondNoticeTime) * 1000)
        end
        firstNoticeTime = firstNoticeTime + 86400
        secondNoticeTime = secondNoticeTime + 86400
        if thirdNoticeTime > 0 then
            setupLocalNotification(GetMultiLang("ml_GeneralLang&&notification_drink_1"), "", (systemTime + thirdNoticeTime) * 1000)
            thirdNoticeTime = thirdNoticeTime + 86400
        end
    end
    
    --[[local test = 15
    for i=1, 14 do
        setupLocalNotification("又可以与拎壶大侠煮酒论英雄了, 免费体力不要浪费哦!" .. " : " .. i, "", (getCurrTime() + test) * 1000)
        test = test + 5
    end--]]
    
    --活动推送
    --title:时间戳  content:内容 类型：51
    local remindInfoJson = DataCenterGetUserArchiveObjectString( "UserArchive&&remind")
    local remindData = {}
    if remindInfoJson ~= nil then
        XCLOG("remindInfoJson: " .. remindInfoJson)
        remindData = json4lua_decode(remindInfoJson)
        local activityTime = nil
        local activityNoticeTime = nil
        for i,currentRemind in ipairs(remindData) do
            activityTime = tonumber(currentRemind.title)
            activityNoticeTime = activityTime - severTime
            if activityNoticeTime > 0 then
                setupLocalNotification(currentRemind.content, "", (systemTime + activityNoticeTime) * 1000)
            end
        end
    end
    
    --体力已满推送
    
end




