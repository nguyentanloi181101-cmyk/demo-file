-- UIGroupTemplate.lua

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
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	RemoveAllTaskItems()
	UpdatteTaskData()
	UpdateTaskList()

    StartLevelGuideMode()
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
--	thisGroup:setHide(false)
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    WindowInitialization()
    ChannelID = getConfig("channel")
end

function WindowInitialization()
	TaskList = MainWindow_TaskList
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
   	if msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()
   	elseif msgid == EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM then
   		XCLOG( "Receive EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM " )  
   		OnDownLoadResourceConfirmed()
   	elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
   		XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED " )
   		OnDownLoadResourceComplete()
    end
end  

AvailableActivityTaskChapterInfos = {}
UnavailableActivityTaskChapterInfos = {}
SpecialActivityTaskChapterInfos = {}
ElementActivityTaskChapterInfos = {}
LunJianActivityTaskChapterInfos = {}
RingFightingTaskChapterInfos    = {}
KylinActivityTaskChapterInfos	= {}
function UpdatteTaskData()
    AvailableActivityTaskChapterInfos = nil
    UnavailableActivityTaskChapterInfos = nil
    SpecialActivityTaskChapterInfos = nil
    ElementActivityTaskChapterInfos = nil
    LunJianActivityTaskChapterInfos = nil
    RingFightingTaskChapterInfos    = nil
    KylinActivityTaskChapterInfos 	= nil
	AvailableActivityTaskChapterInfos = {}
	UnavailableActivityTaskChapterInfos = {}
	SpecialActivityTaskChapterInfos = {}
	ElementActivityTaskChapterInfos = {}
	LunJianActivityTaskChapterInfos = {}
	RingFightingTaskChapterInfos    = {}
	KylinActivityTaskChapterInfos 	= {}
	local json = DataCenterGetUserArchiveObjectMemberKeys( "map_huimu" );
	local keys = json4lua_decode( json )
	
	local keyLength = #keys
	local huimuId = nil
	local guanqiaIds = nil
	local tmpTaskData = {}
	for i=1, keyLength do
		huimuId = tonumber(keys[i])
		tmpTaskData = {}
		json = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. huimuId )
		XCLOG( "Huimu Info is " ..  json )
		tmpInfo = json4lua_decode( json )
		tmpTaskData.id = huimuId
		tmpTaskData.desc = tmpInfo.name
		tmpTaskData.bgImgSrc = tmpInfo.bgImgSrc
			
		json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. tmpInfo.missions[1] )
		XCLOG( "Current Guanqia Info is " .. json )
		tmpInfo = json4lua_decode( json )
		tmpTaskData.type = tmpInfo.type
		tmpTaskData.weekDays = tmpInfo.weekDays
		if tmpTaskData.type==5 then
			local available = IsInWeeklyActivityTime( tmpInfo.id )
			if available==true then
				tmpTaskData.isAvailable = true
				table.insert( AvailableActivityTaskChapterInfos, tmpTaskData )	
			else
				tmpTaskData.isAvailable = false
				table.insert( UnavailableActivityTaskChapterInfos, tmpTaskData )	
			end
		elseif tmpTaskData.type==4 then
			tmpTaskData.isAvailable = true
			tmpTaskData.requireLevel = tmpInfo.requireLevel
			tmpTaskData.isLevelLocked = IsTaskLevelLocked( tmpTaskData.id )
			table.insert( SpecialActivityTaskChapterInfos, tmpTaskData )
		elseif tmpTaskData.type==6 then
			tmpTaskData.isAvailable = true
			tmpTaskData.requireLevel = tmpInfo.requireLevel
			tmpTaskData.isLevelLocked = IsTaskLevelLocked( tmpTaskData.id )
			table.insert( ElementActivityTaskChapterInfos, tmpTaskData )
		elseif tmpTaskData.type==7 then
			tmpTaskData.isAvailable = true
			tmpTaskData.requireLevel = tmpInfo.requireLevel
			tmpTaskData.isLevelLocked = IsTaskLevelLocked( tmpTaskData.id )
			table.insert( LunJianActivityTaskChapterInfos, tmpTaskData )
		elseif tmpTaskData.type==11 then
			--local available = IsInWeeklyActivityTime( tmpInfo.id )
			local available = true
			tmpTaskData.isAvailable = available
			tmpTaskData.requireLevel = tmpInfo.requireLevel
			tmpTaskData.isLevelLocked = IsTaskLevelLocked( tmpTaskData.id )
			table.insert( KylinActivityTaskChapterInfos, tmpTaskData )
		end
	end
end

--是否在活动时间内（每周固定时间的活动）
function IsInWeeklyActivityTime( missionId )
	XCLOG( "Weekly Activity missionId is " .. missionId )
	local  year,mon,day,hour,min,sec, weekday = DataCenterGetBrokenDownServerTime()
	XCLOG( "CurrentWeekDay is " .. weekday )
	XCLOG( "Current TimeStamp is " .. DataCenterGetServerTime() )
	local currWeekDay = weekday - 1
	
	if currWeekDay==0 then
		--返回的时间是每周的第几天，从周日算起，即周日时返回值是1，因此当减后的值是0的时候，把当前天数置为7
		currWeekDay = 7
	end
	
	--判断是否过了5点，如果没过则算作是前一天
	local currDayStartTs = getCurrentDayStartTimeStamp()
	local currTs = DataCenterGetServerTime()
	if currTs < (currDayStartTs+GAME_DATA_REFRESH_TIME*3600) then
		currWeekDay = currWeekDay - 1
		if currWeekDay==0 then
			currWeekDay = 7
		end
	end
	
	
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&weekDays" )
	local availibleWeekDays = json4lua_decode( json )
	local length = #availibleWeekDays
	for i=1, length do
		if currWeekDay == availibleWeekDays[i] then
			return true		
		end
	end
	return false
end

function RemoveAllTaskItems()
	TaskList:deleteAllSubView()
end

function UpdateTaskList()
	OffsetX = 0
	OffsetY = 0
	GapY = 7
	ActivityItemWidth = 576
	ActivityItemHeight = 156
	
	-- --添加擂台
	-- if RingFunctionEnable() == true then
	-- 	AddTaskToList( TaskList, i, OffsetX, OffsetY, "ring" )
	-- 	OffsetY = OffsetY + ActivityItemHeight + GapY
	-- end

	--添加元素神坛
	local tableLength = #ElementActivityTaskChapterInfos
	for i=1, tableLength do
		AddTaskToList( TaskList, i, OffsetX, OffsetY, "element" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end

	--添加华山论剑
	local tableLength = #LunJianActivityTaskChapterInfos
	for i=1, tableLength do
		LunJianActivityTaskButtonView = AddTaskToList( TaskList, i, OffsetX, OffsetY, "lunjian" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end
	
	--添加名将楼类型的回目
	local tableLength = #SpecialActivityTaskChapterInfos
	for i=1, tableLength do
		SpecialActivityTaskButtonView = AddTaskToList( TaskList, i, OffsetX, OffsetY, "special" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end
	
	--添加活动回目
	local tableLength = #AvailableActivityTaskChapterInfos
	for i=1, tableLength do
		AddTaskToList( TaskList, i, OffsetX, OffsetY, "available" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end
--	--添加精英回目
	tableLength = #UnavailableActivityTaskChapterInfos
	for i=1, tableLength do
		AddTaskToList( TaskList, i, OffsetX, OffsetY, "unavailable" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end

	tableLength = #KylinActivityTaskChapterInfos
	for i=1, tableLength do
		AddTaskToList( TaskList, i, OffsetX, OffsetY, "kylin" )
		OffsetY = OffsetY + ActivityItemHeight + GapY
	end

	TaskList:setSize( TaskList:getWidth(), TaskList:getHeight() )
end

function AddTaskToList( container, index, offsetX, offsetY, type )
	local itemInfo = nil
	local bgImageSrc = nil
	local maskImageSrc  = "png/ui/windows/EliteBattleWindow/activity_chapter_mask.png"
	local baseView = nil
	local currItemWidth = ActivityItemWidth
	local currItemHeight = ActivityItemHeight
	local clickFuncName = ""
	if type=="unavailable" then
		itemInfo = UnavailableActivityTaskChapterInfos[index]
	elseif type=="available" then
		itemInfo = AvailableActivityTaskChapterInfos[index]
		clickFuncName = "OnAvailableActivityTaskPressed"
	elseif type=="special" then
		itemInfo = SpecialActivityTaskChapterInfos[index]
		clickFuncName = "OnSpecialActivityTaskPressed"
	elseif type=="element" then
		itemInfo = ElementActivityTaskChapterInfos[index]
		clickFuncName = "OnElementActivityTaskPressed"
	elseif type=="lunjian" then
		itemInfo = LunJianActivityTaskChapterInfos[index]
		clickFuncName = "OnLunJianActivityTaskPressed"
	elseif type=="ring" then
		itemInfo = {}
		itemInfo.bgImgSrc = "activity_chapter_ring.png"
		itemInfo.weekDays = {}
		itemInfo.requireLevel = GetGlobalSettingsValueByKey( "RingTaskRequireLevel" )
		--itemInfo.requireLevel = 30
		itemInfo.isLevelLocked = UserLevelIsSuitable( itemInfo.requireLevel )
		itemInfo.isAvailable = true
		clickFuncName = "OnRingFightingTaskPressed"
	elseif type=="kylin" then
		itemInfo = KylinActivityTaskChapterInfos[index]
		clickFuncName = "OnKylinActivityTaskPressed"
	end
	bgImageSrc = "png/ui/windows/EliteBattleWindow/" .. itemInfo.bgImgSrc
	
	json = json4lua_encode( itemInfo )
	XCLOG( "Current Task Info is " .. json)

	local baseView = AddView( container, index, offsetX, offsetY, currItemWidth, currItemHeight, false, false )
	local background = AddImageView( baseView, "bg", 0, 0, currItemWidth, currItemHeight, false, false, false, bgImageSrc)
	-- local mask = AddImageView( baseView, "mask", 0, 0, currItemWidth, currItemHeight, false, false, false, maskImageSrc)
	local weekDays = itemInfo.weekDays
	local length = #weekDays
	local weekWordKeyPrefix = "week_day"
	local weekDayWordKey = nil
	local contentInfo = ""
	if length<7 then
		-- contentInfo = GetMultiLang( "ml_EliteBattleWindow&&week" )
		for i=1, length do
			weekDayWordKey = weekWordKeyPrefix .. weekDays[i]
			XCLOG( "weekDayWordKey : " .. tostring(weekDayWordKey) ) 
			contentInfo = contentInfo .. GetMultiLang( "ml_EliteBattleWindow&&" .. weekDayWordKey )
			-- contentInfo = contentInfo .. GetMultiLang( "ml_GeneralLang&&" .. weekDayWordKey )
			if i~=length then
				contentInfo = contentInfo .. ", "
			end
		end
		
		contentInfo = contentInfo .. " "

		contentInfo = GetMultiLang2( "ml_GeneralLang&&weekly_activity_open_tip", 1, contentInfo )
	end
	
	XCLOG( "ContentInfo is " .. contentInfo )
	
	if type=="special" or type=="element" or type=="lunjian" or type=="ring" then
		if itemInfo.isLevelLocked==false then
			contentInfo = ""
		else
			contentInfo = GetMultiLang2( "ml_GeneralLang&&level_lock_text_elite_huimu", 1,itemInfo.requireLevel )
		end
	end
	
	local tmpButtonView = nil 
	if itemInfo.isAvailable==true then
		if itemInfo.isLevelLocked==true then
			--等级不足
			local titleTf = AddLabelView( baseView, "title", 35, 15, 520, 30, AlignRight, "Default-20", 20, ffffffff, false, contentInfo)
			tmpButtonView = AddButtonView( baseView, tostring(itemInfo.requireLevel), 0, 0, currItemWidth, currItemHeight, "OnLevelLockMessage", "", 1, fffffff, false )
			tmpButtonView:setDefaultClick(false)
			baseView:enableBrightnessDecay(0.4)
		else
			--等级够，时间也对，可以打
			local titleTf = AddLabelView( baseView, "title", 35, 15, 520, 30, AlignRight, "Default-20", 20, fffffff, false, contentInfo)
			tmpButtonView = AddButtonView( baseView, "button", 0, 0, currItemWidth, currItemHeight, clickFuncName, "", 1, fffffff, false )
			tmpButtonView:setDefaultClick(false)
		end
	else
		--时间不对
		baseView:enableBrightnessDecay(0.4)
		local titleTf = AddLabelView( baseView, "title", 35, 15, 520, 30, AlignRight, "Default-20", 20, fffffff, false, contentInfo)
--		AddButtonView( baseView, "button", 0, 0, currItemWidth, currItemHeight, "OnUnAvailableActivityTaskPressed", "", 1, fffffff, false )
	end
	return tmpButtonView
end


function UserLevelIsSuitable( limitLevel )
	local userLevelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level" )
	local myLevel = json4lua_decode( userLevelJson )
	if myLevel >= limitLevel then
		return false
	else
		return true
	end
end

-- *************************************************
-- 处理按钮点击事件的方法
-- *************************************************

function OnAvailableActivityTaskPressed( self )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local chapterId = AvailableActivityTaskChapterInfos[index].id
	
	XCLOG( "Clicked Chapter Id is " .. chapterId )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(chapterId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    
    OpenWindow( "SelectBattleWindow", true )
    
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "png/ui/generalBackground/game_notice_bg.png" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    ChangeBackgroundType( BGTypePVEBattle )
end

function OnSpecialActivityTaskPressed( self )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local chapterId = SpecialActivityTaskChapterInfos[index].id
	
	XCLOG( "Clicked Chapter Id is " .. chapterId )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(chapterId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    
    OpenWindow( "SelectBattleWindow", true )
    
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "png/ui/generalBackground/game_notice_bg.png" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    ChangeBackgroundType( BGTypePVEBattle )

    if (LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_TRUMP)
    end
end

--点击擂台
function OnRingFightingTaskPressed( self )
	XCLOG("OnRingFightingTaskPressed")
	OpenWindow("RingFightingWindow",true)
end

-- 点击华山论剑
function OnLunJianActivityTaskPressed( self )
	XCLOG("Enter OnLunJianActivityTaskPressed")
	if ChannelID==CHANNEL_APP_STORE then
		--IOS版本不需要下载UI包
		OpenWindow( "HuaShanLunJianBattleWindow", true )
	else
		if StartResourceAddonCheck(kResourceAddonTypeUI)==true then
			--本地有资源，直接进入论剑
			OpenWindow( "HuaShanLunJianBattleWindow", true )
			if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
				-- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
				SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallbackNoCheck )
			end
		else
			CurrentBattleType = BATTLE_TYPE_LUNJIAN_ACTIVITY
			ShowDownLoadTip( kResourceAddonTypeUI )
		end
	end

	

    if (LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_LUN_JIAN)
    end
end

-- 点击元素神坛
function OnElementActivityTaskPressed( self )
--	local parent = self:getSuper()
--	local index = tonumber( parent:getTag() )
--	local chapterId = ElementActivityTaskChapterInfos[index].id
--	
--	XCLOG( "Clicked Chapter Id is " .. chapterId )
--	local bos = ByteArrayOutputStream()
--    bos:writeUTF8( tostring(chapterId) )
--    local bis = OutputStreamToInputStream( bos )
--    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    if ChannelID==CHANNEL_APP_STORE then
    	--IOS版本不需要下载UI包
    	OpenWindow( "ElementActivityWindow", true )
    else
    	if StartResourceAddonCheck(kResourceAddonTypeUI)==true then
			OpenWindow( "ElementActivityWindow", true )
			if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
				-- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
				SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallbackNoCheck )
			end
		else
			CurrentBattleType = BATTLE_TYPE_ELEMENT_ACTIVITY
			ShowDownLoadTip(kResourceAddonTypeUI)
			return
		end
    end
    
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "png/ui/generalBackground/game_notice_bg.png" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    ChangeBackgroundType( BGTypePVEBattle )
end

function OnKylinActivityTaskPressed(self)
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local chapterId = KylinActivityTaskChapterInfos[index].id
	
	XCLOG( "Clicked Chapter Id is " .. chapterId )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(chapterId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    
    OpenWindow( "SelectBattleWindow", true )
    
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "png/ui/generalBackground/game_notice_bg.png" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    ChangeBackgroundType( BGTypePVEBattle )
end


function OnGoBackButtonPressed( self )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
	if LastWindowName == nil then
		LastWindowName = "HomeWindow"
	end
	if LastWindowName ~= "BattleMainWindow" then
		LastWindowName = "HomeWindow"
	end
    XCLOG("########## LastWindowName: " .. LastWindowName)
    OpenWindow( LastWindowName, true )
end

function OnGoToMainBattlWindowPressed( self )
	OpenWindow( "BattleMainWindow", false )
	sendBuiltInStatEvent( 50308 )
end

function OnLevelLockMessage( self )
	local requireLevel = tonumber( self:getTag() )
	local contentInfo = GetMultiLang2( "ml_GeneralLang&&level_lock", 1,tostring(requireLevel) )
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( 1 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end
-- *************************************************
-- 工具类型的方法
-- *************************************************
function OpenWindow( windowName, showBlack )
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

--判断活动是否在期限中
function CanShowThisActivity( startDay, endDay )
	json = DataCenterGetCustomData("zone_open_time")
	XCLOG( "CanShowThisActivity zone_time is" .. json )
	ZoneOpenTs = json4lua_decode( json )
	XCLOG( "ZoneOpenTs is " .. ZoneOpenTs)
	local zoneStartDate = getCustomizedDayStartTimeStampUTC8( ZoneOpenTs)
	XCLOG( "zoneStartDate is " .. zoneStartDate)
	local currTs = DataCenterGetServerTime()
	local startTs = zoneStartDate + 86400 * ( startDay-1 )
	local endTs = zoneStartDate + 86400 * endDay
	if currTs>=startTs and currTs<=endTs then
		return true
	else
		return false
	end
end

function IsTaskLevelLocked( huimuId )
	tmpTaskData = {}
	local json = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. huimuId )
	XCLOG( "Huimu Info is " ..  json )
	tmpInfo = json4lua_decode( json )
			
	json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. tmpInfo.missions[1] .. "&&requireLevel")
	XCLOG( "Current Guanqia Info is " .. json )
	local levelRequired = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level" )
	local myLevel = json4lua_decode( json )
	
	if myLevel>=levelRequired then
		return false
	else
		return true
	end
end
-- *************************************************
-- onEvent Functions
-- *************************************************






-- *************************************************
-- 等级向导
-- *************************************************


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


function StartLevelGuideMode()
    GetLevelGuideData()

    InLevelGuideMode()
end

function InLevelGuideMode()

    if (LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_ACTIVITY_MISSION)

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == 1) then

        TaskList:scrollToTop()
        RookieGuideRegisterGroup("WeeklyActivityBattleButton")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(SpecialActivityTaskButtonView)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] == 1) then

        TaskList:scrollToTop()
        RookieGuideRegisterGroup("WeeklyActivityBattleButton")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(LunJianActivityTaskButtonView)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

    end

end



function RequestBackEndToRecordLevelGuide(LevelGuideType)
    XCLOG("LevelGuideType : " .. tostring(LevelGuideType))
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


function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end


-- *************************************************
-- 资源包下载相关逻辑 start
-- *************************************************

-- 显示 是否下载资源的提示面板/资源下载失败后是否重新下载面板
function ShowDownLoadTip( tipType )
    --弹出提示资源下载的面板
    local bos = ByteArrayOutputStream()                         
    bos:writeUTF8( thisGroup:getID() )
    bos:writeInt( tipType )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_RESOURCE_DOWN_LOAD_TIP, bis, "MessageLayer" )
end

-- 确定开始资源下载
function OnDownLoadResourceConfirmed()
	XCLOG( "Enter OnDownLoadResourceConfirmed")
	if CheckResourceAddonJobState(kResourceAddonTypeUI)==false then
		-- 校验之前是否点击过下载
		SetupUserAddonPreference(kResourceAddonTypeUI,OnSetupUserAddonPreferenceCallback )
	else
		DownloadResourceAddon(false, false, true)
	end
end

-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback(success)
	XCLOG( "Enter OnSetupUserAddonPreferenceCallback")
	if success==true then
		--成功，开始下载
		DownloadResourceAddon(false, false, true) 
	else
		--失败
		ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 1 )
	end
end

CurrentBattleType = ""
BATTLE_TYPE_ELEMENT_ACTIVITY = "element_activity"
BATTLE_TYPE_LUNJIAN_ACTIVITY = "lunjian_activity"
--资源下载完成
function OnDownLoadResourceComplete()
	XCLOG( "Enter OnDownLoadResourceComplete" )
	--进行资源校验
	if CheckResourceAddonFlagFromStorage(kResourceAddonTypeUI)==false then
		XCLOG( "OnDownLoadResourceComplete check failed")
		ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_download_pack_check_failed"),3 )
		return
	end

	if CurrentBattleType==BATTLE_TYPE_ELEMENT_ACTIVITY then
		OnLunJianActivityTaskPressed()	--校验成功直接进入论剑，校验失败重弹下载面板
	elseif CurrentBattleType==BATTLE_TYPE_LUNJIAN_ACTIVITY then
		OnElementActivityTaskPressed()	--校验成功直接进入元素神坛，校验失败重弹下载面板
	end
end


-- 空回调，当用小号玩游戏时请求后台后回调用
function OnSetupUserAddonPreferenceCallbackNoCheck( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallbackNoCheck")
end
-- *************************************************
-- 资源包下载相关逻辑 end
-- *************************************************


























