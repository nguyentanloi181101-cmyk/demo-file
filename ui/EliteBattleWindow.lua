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
    end
end  

EliteChapterInfos = {}
ActivityTaskChapterInfos = {}
function UpdatteTaskData()
--	tmpInfo = {}
--tmpInfo.desc = "章节描述"
--tmpInfo.type = 1			--章节类型，1为精英，2为活动
--tmpInfo.levelLock = 1		--等级限制
--tmpInfo.timeStart = 1		--【活动关卡】开始时间
--tmpInfo.timeEnd = 1			--【活动关卡】结束时间
--
-----当前可打的关卡是正常，下一阶段蒙灰
----越高等级的越靠上 
    EliteChapterInfos = nil
--    ActivityTaskChapterInfos = nil
	EliteChapterInfos = {}
--	ActivityTaskChapterInfos = {}
	local json = DataCenterGetUserArchiveObjectMemberKeys( "map_huimu" );
	local keys = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level" );
	local currLevel = json4lua_decode( json )
	
	local keyLength = #keys
	local huimuId = nil
	local guanqiaIds = nil
	local tmpTaskData = {}
	local lockedChapterInserted = false		--未解锁关卡只插进去一个
	for i=1, keyLength do
		huimuId = tonumber(keys[i])
--		if huimuId>2000 then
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
			tmpTaskData.levelLock = tmpInfo.requireLevel
			tmpTaskData.timeStart = tmpInfo.startTime
			tmpTaskData.timeEnd = tmpInfo.endTime
			if tmpTaskData.type==3 then
--				if lockedChapterInserted==false then
--					if tmpTaskData.levelLock<=currLevel then
--						tmpTaskData.isLocked = false
--						table.insert( EliteChapterInfos, tmpTaskData )
--					else
--						tmpTaskData.isLocked = true
--						table.insert( EliteChapterInfos, tmpTaskData )
--						lockedChapterInserted = true
--					end
--				end
				if tmpTaskData.levelLock<=currLevel then
					tmpTaskData.isLocked = false
					table.insert( EliteChapterInfos, tmpTaskData )
				else
					if lockedChapterInserted==false then
						tmpTaskData.isLocked = true
						table.insert( EliteChapterInfos, tmpTaskData )
						lockedChapterInserted = true
					end
				end
			end
--			if tmpTaskData.type==4 then
--				if CanShowThisActivity( tmpTaskData.timeStart, tmpTaskData.timeEnd ) then
--					table.insert( ActivityTaskChapterInfos, tmpTaskData )				
--				end
--			end
--		end
	end
	
	--对精英关卡进行排序，按照解锁等级排序，解锁等级越高越靠前
	local compareFunc = function( a,b ) return a.levelLock>b.levelLock end
	table.sort( EliteChapterInfos, compareFunc )
end

function RemoveAllTaskItems()
	TaskList:deleteAllSubView()
end

function UpdateTaskList()
	OffsetX = 0
	OffsetY = 0
	GapY = 15
	EliteItemWidth = 577
	EliteItemHeight = 156
	ActivityItemWidth = 585
	ActivityItemHeight = 184
	--添加活动回目
--	local tableLength = #ActivityTaskChapterInfos
--	for i=1, tableLength do
--		AddTaskToList( TaskList, i, OffsetX, OffsetY, ActivityTaskChapterInfos[i].type )
--		OffsetY = OffsetY + ActivityItemHeight + GapY
--	end
	--添加精英回目
	tableLength = #EliteChapterInfos
	OffsetX = OffsetX + 4
	for i=1, tableLength do
		AddTaskToList( TaskList, i, OffsetX, OffsetY, EliteChapterInfos[i].type )
		OffsetY = OffsetY + EliteItemHeight + GapY
	end
	TaskList:setSize( TaskList:getWidth(), TaskList:getHeight() )
end

function AddTaskToList( container, index, offsetX, offsetY, type )
	local itemInfo = nil
	local bgImageSrc = nil
	local maskImageSrc = nil
	local baseView = nil
	local currItemWidth = nil
	local currItemHeight = nil
	if type==3 then
		itemInfo = EliteChapterInfos[index]
--		bgImageSrc = EliteChapterBGSrcs[1]
		currItemWidth = EliteItemWidth
		currItemHeight = EliteItemHeight
		maskImageSrc = "png/ui/windows/EliteBattleWindow/elite_chapter_mask.png"
--	elseif type==4 then
--		itemInfo = ActivityTaskChapterInfos[index]
--		currItemWidth = ActivityItemWidth
--		currItemHeight = ActivityItemHeight
--		maskImageSrc = "png/ui/windows/EliteBattleWindow/activity_chapter_mask.png"
	end
	bgImageSrc = "png/ui/windows/EliteBattleWindow/" .. itemInfo.bgImgSrc
	
--	json = json4lua_encode( itemInfo )
--	XCLOG( "Current Task Info is " .. json)

	local baseView = AddView( container, index, offsetX, offsetY, currItemWidth, currItemHeight, false, false )
	local background = AddImageView( baseView, "bg", 0, 0, currItemWidth, currItemHeight, false, false, false, bgImageSrc)
	local mask = AddImageView( baseView, "bg", 0, 0, currItemWidth, currItemHeight, false, false, false, maskImageSrc)
	local tmpButtonView = nil
	if type==3 then
		if itemInfo.isLocked==true then
			XCLOG( "Current Huimu ItemInfo is " .. json4lua_encode(itemInfo))
			local levelLock = itemInfo.levelLock
			XCLOG( "Current Huimu ItemInfo Level Lock is " .. levelLock )
			local contentInfo = GetMultiLang2( "ml_GeneralLang&&level_lock_text_elite_huimu", 1,itemInfo.levelLock )
--			XCLOG( "Task Locked ")
--			local contentInfo = GetMultiLang( "ml_GeneralLang&&level_lock_text_elite_huimu" )
			local titleTf = AddLabelView( baseView, "title", 15, 120, 360, 30, 0, "Default-20", 20, ffffffff, false, contentInfo)
			tmpButtonView = AddButtonView( baseView, "button", 0, 0, currItemWidth, currItemHeight, "OnLevelLockMessage", "", 1, fffffff, false )
			tmpButtonView:setDefaultClick(false)
			baseView:enableBrightnessDecay(0.4)
		else
			baseView:enableBrightnessDecay(1)
			tmpButtonView = AddButtonView( baseView, "button", 0, 0, currItemWidth, currItemHeight, "OnEliteTaskPressed", "", 1, fffffff, false )
			tmpButtonView:setDefaultClick(false)
		end
	elseif type==4 then
		tmpButtonView = AddButtonView( baseView, "button", 0, 0, currItemWidth, currItemHeight, "OnActivityTaskPressed", "", 1, fffffff, false )
		tmpButtonView:setDefaultClick(false)
	end
	
	
--	titleTf:setTouchEnable(0)
end

-- *************************************************
-- 处理按钮点击事件的方法
-- *************************************************
function OnEliteTaskPressed( self )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local chapterId = EliteChapterInfos[index].id
	
	XCLOG( "Clicked Chapter Id is " .. chapterId )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(chapterId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    
    OpenWindow( "SelectBattleWindow", true )
    
--    local bos2 = ByteArrayOutputStream()
--    bos2:writeUTF8( "png/ui/background/elite_battle_background.png" )
--    local bis2 = OutputStreamToInputStream( bos2 )
--    XCLOG( "EVENT_CHANGE_VIEW_BACKGROUND  Enter BattleMainWindow OnChapterPressed")
--	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND, bis2, "UIMainView")
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "png/ui/generalBackground/game_notice_bg.png" )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    
	ChangeBackgroundType( BGTypePVEBattle )
end

function OnActivityTaskPressed( self )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local chapterId = ActivityTaskChapterInfos[index].id
	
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

function OnLevelLockMessage( self )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local levelLock = EliteChapterInfos[index].levelLock
	local contentInfo = GetMultiLang2( "ml_GeneralLang&&level_lock", 1,tostring(levelLock) )
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( 1 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
--	XCLOG( "Clicked Chapter Id is " .. chapterId )
--	local bos = ByteArrayOutputStream()
--    bos:writeUTF8( tostring(chapterId) )
--    local bis = OutputStreamToInputStream( bos )
--    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
--    
--    OpenWindow( "SelectBattleWindow", true )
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
	sendBuiltInStatEvent( 50307 )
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
-- *************************************************
-- onEvent Functions
-- *************************************************


































