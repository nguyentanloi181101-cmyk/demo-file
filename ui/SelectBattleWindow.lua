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
GroupInitialized 			= false
CurrentChapterId 			= nil
InEliteBattleMode 			= false
TaskScrollContainer 		= nil

ChapterStarStatus 			= nil
ChapterStarStatusBg 		= nil
ChapterStarRewardTf 		= nil
ChapterRewardIcon 			= nil
ChapterGetRewardBtn 		= nil
ChapterStarStatusBgSrc		= "png/ui/windows/SelectBattleWindow/chapter_star_status_background.png"
ChapterStarStatusBgDarkSrc 	= "png/ui/windows/SelectBattleWindow/chapter_star_status_background_dark.png"
AllTaskCompleted 			= true
AllStarEarned 				= true
ChapterRewardGot 			= false
CurrentChapterInfo 			= {}

ScrollHeightNormal 			= 670
ScrollHeightSmall 			= 591
ScrollOffsetYNormal			= 110
ScrollOffsetYSmall 			= 190

LeftPartPositionX 			= 0
RightPartPositionX 			= 0
TaskScrollListY 			= 0

NewestTaskId 				= nil
WeekGuideShown 				= false
ImagesNeedToRetain 			= {}
PlayerInfo 					= nil

IsDeleteCheer         		= false

BuyTimesVIPLevelRequired 	= 2		--精英、活动关卡购买额外次数所需要的VIP等级

CurChannel 					= ""

ShowFirstWin 				= false

SaoDangMaxFloor             = 0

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
	
	ShowFirstWin = CanShowFirstWinRewards()

	--XCLOG("CanShowFirstWinRewards..." .. tostring(ShowFirstWin))
	RetainImagesNeed()
--	TaskScrollContainer:deleteAllSubView()
--	MainWindow_LeftPart_DescriptionPart_HeroNameLabel:setText( CurrentChapterXMLInfo.name )
--	UpdateCurrentChapterInfo()
	DoRealJobLoadTaskList()				--更新面板中的列表信息
--	StartGuideMode()
	AnimationOnShow()
    ShowScrollingTip("",SCROLLING_TIP_WINDOW,2)
    
    ChangeBackgroundType( BGTypePVEBattle )
    RetainImagesNeed()
    PlayVoicePrompt(7, 2, MainWindow)						--选择进入新副本
    
	CheckHeroSaodangButtonVisible()
end

function CheckBackgroundMaskVisible()
	local missionType = nil
	for key, value in pairs(MissionXMLInfos) do
		missionType = value.type
	end
	
	if missionType==kGuanqiaTypeHeros or missionType==kGuanqiaTypeActivities then
		HideBackgroundMask()
	else
		ShowBackgroundMask()
	end
end

function ShowBackgroundMask()
	MainWindow_BgMask:setHide( false )
end

function HideBackgroundMask()
	MainWindow_BgMask:setHide( true )
end

function UpdatePlayerInfo()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info" );
	PlayerInfo = json4lua_decode( json )
end

--把上次释放的
function RetainImagesNeed()
	if ImagesNeedToRetain~=nil then
		local length = #ImagesNeedToRetain
		for i=1, length do
			thisGroup:RetainDynamicImage( ImagesNeedToRetain[i] )
		end
	end
end

function onHide()
	if GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD then
        RookieGuideHideFingerTip()
    end
    StopTimerAndTrans()
    OnTrans = false
    if WeekGuideShown==true then
--		RookieGuideHideFingerTipSolo()
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
    thisGroup:ReleaseAllDynamicImage()
    CloseSaodangPanel()
    CloseHeroSaodangPanel()
end

function onLoad()
	GeneralInitialization()
	SaodangInitialization()
	HeroSaodangInitialization()
	BuyTimesInitialization()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    CurChannel = getConfig("channel")
    
    SaodangLevelRequired = GetGlobalSettingsValueByKey( "batchMissionRequiredLevel" )	--扫荡按钮出现等级

    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
	
	AnimateOnShowInitialization()
    TimerInitialization()
    
    TaskScrollContainer = MainWindow_RightPart_TaskList
    ChapterStarStatus = MainWindow_RightPart_ChapterStarStatus
    ChapterStarStatusBg = MainWindow_RightPart_ChapterStarStatus_Bg
	ChapterStarRewardTf = MainWindow_RightPart_ChapterStarStatus_StarStatus
	ChapterRewardIcon = MainWindow_RightPart_ChapterStarStatus_RewardIcon
	ChapterGetRewardBtn = MainWindow_RightPart_ChapterStarStatus_GetReward
	
	thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_CALLBACK, EVENT_ROOKIEGUIDE_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_SHOW_SET_CHAPTER_ID, EVENT_SHOW_SET_CHAPTER_ID)
	thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
	thisGroup:addListenerMsgRange(EVENT_JUMP_TO_SELECTED_TASK, EVENT_JUMP_TO_SELECTED_TASK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(LOCAL_EVENT_HERO_SAODANG_PAGE_CHANGED, LOCAL_EVENT_HERO_SAODANG_PAGE_CHANGED)
    thisGroup:addListenerMsgRange(EVENT_GUIDE_FINAL_STEP_NOTICE, EVENT_GUIDE_FINAL_STEP_NOTICE)
    
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN, EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY, EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT, EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP, EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP)
	thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED , EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED)

	MainWindow_RightPart_GoToPVEBattleRankButtonView_GoToPVEBattleRankButtonText:setText( GetMultiLang("ml_HeroAltarWindow&&rank_btn") )
    
end

function RetainAllStaticImage()
	
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

IsInCheer = false
function onEvent(msgid, is)
    if msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_SHOW_SET_CHAPTER_ID then
    	--XCLOG( "receive EVENT_SHOW_SET_CHAPTER_ID")
    	UpdatePlayerInfo()
   		CurrentChapterId = is:readUTF8()
   		UpdateCurrentChapterInfo()
		TaskScrollContainer:deleteAllSubView()
		MainWindow_LeftPart_DescriptionPart_HeroNameLabel:setText( CurrentChapterXMLInfo.name )
		ShowWait( DoRealJobLoadTaskList, MainWindow )				--更新面板中的列表信息
		CheckBattleRankButtonVisible()
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()
   		if LastWindowName=="EliteBattleWindow" then
   			InEliteBattleMode = true	--如果上一个面板是精英地图，则在返回时返回到精英地图
--   		else
--   			InEliteBattleMode = false
		elseif	LastWindowName=="BattleMainWindow" then
			InEliteBattleMode = false
   		end
   	elseif msgid == EVENT_JUMP_TO_SELECTED_TASK then
   		--XCLOG( "Enter EVENT_JUMP_TO_SELECTED_TASK")
   		TaskIdJumpingTo = is:readUTF8()
   	elseif msgid == EVENT_GAME_LOG_OUT then
   		ImagesNeedToRetain = nil
   		ImagesNeedToRetain = {}
   		IsDeleteCheer = false
   		MainWindow_RightPart_DeleteCheerImage:setHide(true)
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == LOCAL_EVENT_HERO_SAODANG_PAGE_CHANGED then
    	CurrengHeroSaodangPageId = is:readInt()
    	UpdateHeroSaodangTitle( CurrengHeroSaodangPageId )
    	UpdateHeroSaodangDescription()
    	CheckHeroSaodangScrollButtonVisible()
    elseif msgid==EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN or msgid==EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY or msgid==EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT or msgid==EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP then
    	 UpdatePlayerInfo()
   	elseif msgid == EVENT_GUIDE_FINAL_STEP_NOTICE then
        NeedDockGuide = true
    elseif msgid == EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED then 
    	--XCLOG("结束。。。。")	
		if is:available() then
			IsInCheer = false
            OnEventDealWithStoryLineDidFinished(is)
        end
    end
end

function JumpToSelectedTask( taskId )
	--XCLOG( "Enter JumpToSelectedTask")
	local selectedTaskView = TaskItemViews[ tostring(taskId) ]
	if selectedTaskView==nil then
		return
	end
	
	--滚动ScrollView到所在位置
	local offsetY = selectedTaskView:getY()
	--XCLOG( "selectedTaskView offsetY : " .. offsetY )
	TaskScrollContainer:scrollToPosition( offsetY )
	
	--取得关卡相对于屏幕的当前位置
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(selectedTaskView)
	--XCLOG( " tcx : " .. tcx )
	--XCLOG( " ty : " .. ty )
	RookieGuideShowMultiFingerTip2Sec( 0, tcx, ty )
	
	MainWindow:setDelayEvent( 2, "ClearFinger", 0)
end

function ClearFinger()
	--XCLOG( "Enter ClearFinger")
	RookieGuideHideMultiFingerTip(0)
end

function UpdateCurrentChapterInfo()
	local currentChapterXMlInfoStr = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentChapterId );
	--XCLOG( "Current ChapterXMLInfo is " ..currentChapterXMlInfoStr )
	CurrentChapterXMLInfo = json4lua_decode( currentChapterXMlInfoStr );
	local userMissionInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data");
	local userMissionInfo = {}
	if userMissionInfoStr~=nil then
		userMissionInfo = json4lua_decode( userMissionInfoStr );
		--XCLOG( "UserMissionInfo is " .. userMissionInfoStr)
	end
	
    CurrentChapterInfo.missionInfos = nil
	CurrentChapterInfo.missionInfos = {}
	CurrentChapterInfo.starGot = 0
	CurrentChapterInfo.allStarEarned = true
	CurrentChapterInfo.allMissionCompleted  = true
	local missionIds = CurrentChapterXMLInfo.missions;
	local missionCount = #missionIds;
	CurrentChapterInfo.allStartNum = missionCount * 3
	local tmpMissionInfo = nil
	local tmpMissionId = nil
	for i=1,missionCount do
		tmpMissionId = tostring(missionIds[i])
		--XCLOG( "Current Mission Id is " ..  tmpMissionId )
		tmpMissionInfo = userMissionInfo[tmpMissionId]
--		--XCLOG( "Current Mission Info is " .. json4lua_encode(tmpMissionInfo))
		if tmpMissionInfo~=nil and tmpMissionInfo.starLv~=nil and tmpMissionInfo.starLv>0 then
			CurrentChapterInfo.starGot = CurrentChapterInfo.starGot + tmpMissionInfo.starLv
			if tmpMissionInfo.starLv~=3 then
				CurrentChapterInfo.allStarEarned = false;
			end
		else
			CurrentChapterInfo.allMissionCompleted = false;
		end
	end

	--判断是否领过奖励
	--XCLOG( "Enter step 1")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&rewards&&" .. CurrentChapterXMLInfo.id);
	--XCLOG( "Enter step 2")
	if json~=nil then
		--XCLOG( "rewards json is " .. json )
		local rewardGot = json4lua_decode( json )
		if rewardGot==1 then
			CurrentChapterInfo.rewardGot = true
		else
			CurrentChapterInfo.rewardGot = false
		end
	else
		CurrentChapterInfo.rewardGot = false
	end
	--XCLOG( "Enter step 3")
	--取得章节奖励图标
	local chapterReward = CurrentChapterXMLInfo.starReward
	--XCLOG( "Enter step 4")
	local chapterRewardId = nil
	local chapterRewardCount = nil
	--XCLOG( "Enter step 5")
--	--XCLOG( "Current ChapterReward is " .. json4lua_encode(chapterReward) )
	
	--XCLOG( "Enter step 6")
	if chapterReward~=nil then
		--XCLOG( "Current ChapterReward length is " .. #chapterReward )
		for key,value in pairs( chapterReward ) do
			chapterRewardId = value.id
			chapterRewardCount = value.value
			break
		end
		if chapterRewardId~=nil then
			json = DataCenterGetUserArchiveObjectString( "item_base&&" .. chapterRewardId .. "&&type");
			local chapterRewardIconType = json4lua_decode( json )
			json = DataCenterGetUserArchiveObjectString( "item_base&&" .. chapterRewardId .. "&&icon");
			local chapterRewardIconName = json4lua_decode( json )
			CurrentChapterInfo.rewardIconSrc = ITEM_TYPE_TO_RES_PATH[chapterRewardIconType] .. chapterRewardIconName
			--XCLOG( "CurrentChapterInfo.rewardIconSrc is " .. CurrentChapterInfo.rewardIconSrc)
			CurrentChapterInfo.rewardCount = chapterRewardCount
		end
	end
end

function DoRealJobLoadTaskList()
	--XCLOG( "Enter DoRealJobLoadTaskList" )
	
	UpdateTaskData()
	UpdateTaskListView()
	CheckBackgroundMaskVisible()
end

function UpdateTaskData()
	CheckAvailableChapterIds()
	UpdateTaskInfos()
	
end

function CheckAvailableChapterIds()
	--构建当前可显示章节的列表
	AvailableMissionIds = nil
	AvailableMissionIds = {}
	local allChapterMissionIds = CurrentChapterXMLInfo.missions;
	local allChapterMisisonLength = #allChapterMissionIds
	local json = nil;
	local tmpInfo = nil;
	local tmpMissionXMLInfo = nil;
	local tmpMissionRewards = nil;
	local tmpRewardItemStr = nil
	local tmpRewardItemInfo = nil;
	local index = 1
	--重新构建一个当前章节的列表，如果有前置关卡,只有前一关卡完成后，才能被显示出来
	local chapterMissionIds = {}
	local showNextMission = true;
	local preMissionJson = nil
	local preMissionId = nil
	local preMissionStarLvJson = nil
	local preMissionStarLv = nil
	for i=1, allChapterMisisonLength do
		preMissionJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. allChapterMissionIds[i] .. "&&preMission");
		if preMissionJson~=nil then
			preMissionId = json4lua_decode( preMissionJson )
			if preMissionId>0 then
				--有前置任务
				preMissionStarLvJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. preMissionId .. "&&starLv" );
				if preMissionStarLvJson~=nil and preMissionStarLvJson~="" then
					preMissionStarLv = json4lua_decode( preMissionStarLvJson )
					if preMissionStarLv>0 then
						AvailableMissionIds[index] = allChapterMissionIds[i]
						index = index + 1
					end
				end
			else
				--没有前置任务
				AvailableMissionIds[index] = allChapterMissionIds[i]
				index = index + 1
			end
		end
	end
end

function UpdateTaskInfos()
	local chapterMisisonLength = #AvailableMissionIds
--	local isBoss = false;
	local missionRewardItems = nil
	local tmpMissionXMLInfo = nil 
	MissionXMLInfos = nil
	MissionXMLInfos = {}
	for i=chapterMisisonLength,1,-1 do
		--XCLOG( "UpdateTaskInfos Mission Id : " .. AvailableMissionIds[i] )
		json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. AvailableMissionIds[i]);
		tmpMissionXMLInfo = json4lua_decode( json );
		tmpMissionXMLInfo.rewardItems = GetMissionRewardInfo( tmpMissionXMLInfo )
		--XCLOG( "CurrentMission View Id is " .. tostring(tmpMissionXMLInfo.id) )
		MissionXMLInfos[ tostring(tmpMissionXMLInfo.id) ] = tmpMissionXMLInfo
	end
end

function UpdateTaskListView()
	TaskItemViews = nil
	TaskItemViews = {}
	TaskScrollListY = 0;
	ImagesNeedToRetain = nil
	ImagesNeedToRetain = {}
	NewestTaskId = nil
	
	--XCLOG( "Enter DoRealJobLoadTaskList1" )
	--显示可以显示的关卡
	local chapterMisisonLength = #AvailableMissionIds
	local isBoss = false;
	local missionRewardItems = nil
	local tmpMissionId = nil
	for i=chapterMisisonLength,1,-1 do
		tmpMissionId = AvailableMissionIds[i]
		local tmpMissionXMLInfo = MissionXMLInfos[ tostring(tmpMissionId) ]
		TaskItemViews[ tostring(tmpMissionXMLInfo.id) ] = AddItemToTaskList( tmpMissionId )
		if i < chapterMisisonLength and tmpMissionXMLInfo.type == kGuanqiaTypeHeros and ShowFirstWin == true then
			TaskFirstWinContainers[ tostring(tmpMissionXMLInfo.id) ]:setHide(true)
		end

		local json1 = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. tmpMissionId)
		if json1 ~= nil and tmpMissionXMLInfo.type == kGuanqiaTypeHeros and ShowFirstWin == true then
			local jsonStr1 = json4lua_decode(json1)
			--XCLOG("ds....s..." .. json1)
 			if jsonStr1.starLv ~= nil and jsonStr1.starLv > 0 then
 				TaskFirstWinContainers[ tostring(tmpMissionXMLInfo.id) ]:setHide(true)
 			end
 		end
		--XCLOG( "CurrentMission View Id is " .. tostring(tmpMissionXMLInfo.id) )
	end
	TaskScrollContainer:setSize( TaskScrollContainer:getWidth(), TaskScrollContainer:getHeight() )
	--XCLOG( "Exit DoRealJobLoadTaskList" )
end

function GetMissionRewardInfo( missionXMLInfo )
	local rewardItems = {}
	local normalRewardItems = {}
	local rareRewardItems = {}
	local tmpRewardInfo = nil
	local json = nil
	
	--XCLOG( "MissionId Waiting To Get RewardInfo : " .. missionXMLInfo.id )
	local totalCount = 5	--显示出来的奖励总数
	local currRewardCount = 1
	--关卡完成奖励
	local normalRewards = missionXMLInfo.rewards
	--XCLOG( "NormalRewards is " .. json4lua_encode( normalRewards ) )
--	local length = #normalRewards
	local tmpRewardInfo = nil
	for key,value in pairs(normalRewards) do
		if value.id>=100 and tonumber(value.id)~=3001 then	--id小于100的是银币等物品，不显示在掉落列表里；3001是装备升阶石，不显示在掉落列表
			tmpRewardInfo = nil
			tmpRewardInfo = {}
			tmpRewardInfo.id = value.id
			tmpRewardInfo.icon = GetIconSrcByItemId( value.id )
			tmpRewardInfo.count = value.value
			tmpRewardInfo.type = 1
			if normalRewardItems[ tostring(tmpRewardInfo.id) ] == nil then
				if currRewardCount>totalCount then
					break;
				else
					normalRewardItems[ tostring(tmpRewardInfo.id) ] = tmpRewardInfo
					currRewardCount = currRewardCount+1
				end
			end
		end
--		normalRewardItems[i] = tmpRewardInfo
	end
	
	--怪物掉落奖励
	local subMissionIds = missionXMLInfo.subMissions
	local tmpSubMissionInfo = nil
	local tmpMonsterIds = nil
	local tmpId = nil
	local rareDropIds = nil
	local monsterIdLength = nil
	local rareDropItemLength = nil
	local length = #subMissionIds
	for i=1, length do
		tmpSubMissionInfo = nil
		--XCLOG( "SubMission Id is " .. subMissionIds[i] )
		json = DataCenterGetUserArchiveObjectString( "map_ziguanqia&&" ..subMissionIds[i] );
		--XCLOG( "Ziguanqia info " .. json )
		tmpSubMissionInfo = json4lua_decode( json )
		
		--关卡必出怪物掉落奖励
		tmpMonsterIds = tmpSubMissionInfo.monsters
		if tmpMonsterIds~=nil then
			monsterIdLength = #tmpMonsterIds
			for m=1,monsterIdLength do
				tmpId = tmpMonsterIds[m]
				json = DataCenterGetUserArchiveObjectString( "map_guaiwu&&" ..tmpId .. "&&rareDropItem" );
				--XCLOG( "Monster Id is " .. tmpId )
--				local tmpJson = DataCenterGetUserArchiveObjectString( "map_guaiwu&&" ..tmpId  );
--				--XCLOG( "Monster Info is " .. tmpJson )
				if json~=nil then
					--XCLOG( "Monster dropIds : " .. json )
					rareDropIds = json4lua_decode( json )
					rareDropItemLength = #rareDropIds
					--XCLOG( "Monster dropIds : 22")
					for n=1, rareDropItemLength do
--						if rareDropIds[n]>=100 then	--id小于100的是银币等物品，不显示在掉落列表里
						--XCLOG( "Monster dropIds : 33")
							tmpRewardInfo = nil
							tmpRewardInfo = {}
							tmpRewardInfo.id = rareDropIds[n]
							--XCLOG( "Monster dropIds : 44" .. tostring(rareDropIds[n]))
							tmpRewardInfo.icon = GetIconSrcByItemId( rareDropIds[n] )
							--XCLOG( "Monster dropIds : 55")
							tmpRewardInfo.count = 1
							tmpRewardInfo.type = 2
							if rareRewardItems[ tostring(tmpRewardInfo.id) ]==nil then
								if currRewardCount>totalCount then
									break;
								else
									rareRewardItems[ tostring(tmpRewardInfo.id) ] = tmpRewardInfo
									currRewardCount = currRewardCount + 1	
								end
								
							end
							--XCLOG( "Monster dropIds : 66")
--						end
					end
					--XCLOG( "Monster dropIds : 77")
				end
			end
		end
		
		--随机怪物掉落奖励
		tmpMonsterIds = tmpSubMissionInfo.randomMonster
		if tmpMonsterIds~=nil then
--			monsterIdLength = #tmpMonsterIds
			for key,value in pairs(tmpMonsterIds) do
				tmpId = key
				--XCLOG( "Current Tmp Monster Id is " .. tmpId)
				json = DataCenterGetUserArchiveObjectString( "map_guaiwu&&" .. tmpId .. "&&rareDropItem" );
				if json~=nil then
					rareDropIds = json4lua_decode( json )
--					local tmpJson = DataCenterGetUserArchiveObjectString( "map_guaiwu&&" ..tmpId  );
					--XCLOG( "Monster Info is " .. json )
					rareDropItemLength = #rareDropIds
					for n=1, rareDropItemLength do
--						if rareDropIds[n]>=100 then	--id小于100的是银币等物品，不显示在掉落列表里
							tmpRewardInfo = nil
							tmpRewardInfo = {}
							tmpRewardInfo.id = rareDropIds[n]
							tmpRewardInfo.icon = GetIconSrcByItemId( rareDropIds[n] )
							tmpRewardInfo.count = 1
							tmpRewardInfo.type = 2
							if rareRewardItems[ tostring(tmpRewardInfo.id) ]==nil then
								if currRewardCount>totalCount then
									break
								else
									rareRewardItems[ tostring(tmpRewardInfo.id) ] = tmpRewardInfo
									currRewardCount = currRewardCount + 1
								end
								
							end
--						end
					end
				end
			end
		end
	end
	
	sortFunc = function(a,b) return b.id<a.id end
	table.sort( normalRewardItems, sortFunc )
	table.sort( rareRewardItems, sortFunc )
	rewardItems.normalRewards = normalRewardItems
	rewardItems.rareRewards = rareRewardItems
	
	--XCLOG( "Rewards Info is " .. json4lua_encode( rewardItems ))
	return rewardItems
end

function GetIconSrcByItemId( itemId )
	--XCLOG("OK SHOW GetIconSrcByItemId " .. tostring(itemId))
	local json = DataCenterGetUserArchiveObjectString( "item_base&&" ..itemId .. "&&type" );
	local type = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" ..itemId .. "&&iconForAttackDrop" );
	local icon = json4lua_decode( json )
	--XCLOG("OK SHOW type " .. tostring(type) .. "   " .. type .. "   " ..icon )
	return ITEM_TYPE_TO_RES_PATH[type] .. icon
end

function GetSubMissionRewards( subMissionId )
	local json = DataCenterGetUserArchiveObjectString( "map_ziguanqia&&" ..subMissionIds[i] );
	local tmpInfo = json4lua_decode( json )
--	if tmpInfo.monsters
end

function AddItemToTaskList( missionId )
	--XCLOG( "Enter AddItemToTaskList . Task Id is " .. missionId )
	local AlignLeft = 0
	local AlignRight = 1
	local AlignCenter = 2
	
	local listItemOffsetX = 20
	local listItemOffsetY = 0
	local listItemWidth = 591
	local listItemHeight = 159
	local GapY			= 5
	local TitleLabelFontType = "Default-24"
	local TitleLabelFontSize = 24
	local DesLabelFontType = "Default-20"
	local DesLabelFontSize = 20
	
	local EnergyCostTfOffsetX = 426
	local EnergyCostTfOffsetY = 90
	local EnergyCostTfWidth = 80
	local EnergyCostTfHeight = 20
	local EnergyCostFontType = "Default-24"
	local EnergyCostFontSize = 24
	local EnergyCostFontColor = "FFDE6B26"
	local levelRequiredTfOffsetY = 60
	local BattleRoundTfOffsetY = 120
	local NumTfOffsetX = 511
	local NumTfWidth = 40
	local NumTfHeight = EnergyCostTfHeight
	local EnemyTypeContentOffsetX = 425
	local EnemyTypeContentWidth = 70

	local StarGot = 0

	local missionInfo = MissionXMLInfos[ tostring(missionId) ]
	if missionInfo.type==kGuanqiaTypeActivities then
		listItemWidth = 591
		listItemOffsetX = 15
	else
		listItemWidth = 610
		listItemOffsetX = 0
	end
	local baseview = AddView( TaskScrollContainer, missionId, listItemOffsetX, TaskScrollListY, listItemWidth, listItemHeight, false, false )
	AddTaskBackground( baseview, missionInfo , listItemWidth, listItemHeight )
	AddTaskTitle( baseview, missionInfo )
	AddTaskHeader( baseview, missionInfo )
	AddTaskTimesLeft( baseview, missionInfo )
	AddTaskEnergyCost( baseview, missionInfo )
	AddTaskStars( baseview, missionInfo )
	AddTaskButtons( baseview, missionInfo, listItemOffsetY, listItemWidth, listItemHeight )
	--XCLOG("ShowFirstWin..." .. tostring(ShowFirstWin))
	if missionInfo.type == kGuanqiaTypeHeros and ShowFirstWin == true then
		--XCLOG("ShowFirstWinmmmmmmmm")
		AddTaskFirstWin( baseview, missionInfo)
	end
	AddTaskDropItems( baseview, missionInfo )
	TaskScrollContainer:setSize(TaskScrollContainer:getWidth(), TaskScrollContainer:getHeight())
	TaskScrollListY = TaskScrollListY + listItemHeight + GapY
	--XCLOG( "Exit AddItemToTaskList . Task Id is " .. missionId )
	return baseview
end

MissionBackgroundImageSrcs = {}
MissionBackgroundImageSrcs[kGuanqiaTypeNormal] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeBoss] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeElite] = "png/ui/windows/SelectBattleWindow/task_item_background_normal.png"
MissionBackgroundImageSrcs[kGuanqiaTypeActivities] = "png/ui/windows/SelectBattleWindow/task_item_background_normal_activity.png"
MissionBackgroundImageSrcs[kGuanqiaTypeHeros] = "png/ui/windows/SelectBattleWindow/task_item_background_heros.png"
MissionBackgroundImageSrcs[kGuanqiaTypeKylin] = "png/ui/windows/SelectBattleWindow/task_item_background_heros.png"

--添加关卡背景
function AddTaskBackground( baseview, missionInfo, listItemWidth, listItemHeight )
	--XCLOG( "Enter AddTaskBackground")
	local imageWidth = 551
	local imageHeight = 159
	local offsetX = 0
	local missionType = missionInfo.type
	--XCLOG( "Enter AddTaskBackground missionType : " .. missionType )
	if missionType==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		imageWidth = 591
	end
	if MissionBackgroundImageSrcs[missionType]~=nil then
		AddImageView( baseview, "bg", listItemWidth-imageWidth, 0, imageWidth, imageHeight, false, false, false, MissionBackgroundImageSrcs[missionType])
		--XCLOG( "Background Image : " .. MissionBackgroundImageSrcs[missionType] )
	end
end

--添加关卡标题
function AddTaskTitle( baseview, missionInfo )
	--XCLOG( "Enter AddTaskTitle")
	local labelOffsetX = 133
	local labelOffsetY = 12
	local labelWidth = 140
	local labelHeight = 25
	local fontType = "Default-24"
	local fontSize = 24
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	AddLabelView( baseview, "battleRoundsNum", labelOffsetX-offsetXGap, labelOffsetY, labelWidth, labelHeight, AlignLeft,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, missionInfo.name )
end

TaskHeaderMaskImages = {}
TaskHeaderMaskImages[1] = "png/ui/windows/SelectBattleWindow/task_header_mask_gold.png"
TaskHeaderMaskImages[2] = "png/ui/windows/SelectBattleWindow/task_header_mask_silver.png"
TaskHeaderMaskImages[3] = "png/ui/windows/SelectBattleWindow/task_header_mask_normal.png"

HeadersNeedToRetain = {}

--添加关卡头像
function AddTaskHeader( baseview, missionInfo )
	--XCLOG( "Enter AddTaskHeader")
	if missionType==kGuanqiaTypeActivities then
		return
	end
	local maskType = missionInfo.headerMaskType
	local backgroundWidth = 119
	local backgroundHeight = 119
	local maskWidth = 125
	local maskHeight = 150
	local headerImageWidth = 110
	local headerImageHeight = 110
	
	local headerHeroId = missionInfo.bossId
	if headerHeroId==nil or headerHeroId=="" then
		return
	end
	local key = "card_base&&" .. headerHeroId .. "&&resID"
	--XCLOG( "AddTaskHeader key : " .. key )
	local json = DataCenterGetUserArchiveObjectString( key );
	
	local resID = nil
	if json~=nil  and json~="" then
		resID = json4lua_decode( json )
	end
	--XCLOG( "AddTaskHeader " .. headerHeroId .. " json : " .. tostring(json) )

	local backgroundImageSrc = "png/ui/windows/SelectBattleWindow/task_header_background.png"
	local heroImageSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "5.png"
	local backgroundX = (maskWidth-backgroundWidth)/2+3
	local backgroundY = (maskHeight-backgroundHeight)-9
	AddImageView( baseview, "headerBackground", backgroundX, backgroundY, backgroundWidth, backgroundHeight, false, false, false, backgroundImageSrc )
	AddImageView( baseview, "headerImage", backgroundX + (backgroundWidth-headerImageWidth)/2 , backgroundY + (backgroundWidth-headerImageWidth)/2, headerImageWidth, headerImageHeight, false, false, false, heroImageSrc )
	AddImageView( baseview, "headerMask", 0, 0, maskWidth, maskHeight, false, false, false, TaskHeaderMaskImages[maskType] )
	--XCLOG( "Exit AddTaskHeader")
end

TaskAttackTimesLeftLabelViewsLeftPart = {}
TaskAttackTimesLeftLabelViewsCenterPart = {}
TaskAttackTimesLeftLabelViewsRightPart = {}
--添加剩余次数Label，仅添加不赋值
function AddTaskTimesLeft( baseview, missionInfo )
	--XCLOG( "Enter AddTaskTimesLeft")
	local offsetY = 12
	local height = 30
	local offsetXGap = 3
	local leftPartOffsetX = 325
	local leftPartWidth =  175
	local centerPartOffsetX = leftPartOffsetX + leftPartWidth + offsetXGap
	local centerPartWidth = 50
	local rightPartOffsetX = centerPartOffsetX + centerPartWidth + offsetXGap
	local rightPartWidth = 20
	local labelWidth = 140
	local labelHeight = 25
	local fontType = "Default-24"
	local fontSize = 24
	local centerPartFontType = "Default-30"
	local centerPartFontSize = 30
	local missionType = missionInfo.type
	if missionType==kGuanqiaTypeNormal or missionType==kGuanqiaTypeBoss or missionType==kGuanqiaTypeHeros then
		return 
	end
	
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡的偏移量，更靠左
		offsetXGap = 20
	end
	
	TaskAttackTimesLeftLabelViewsLeftPart[missionInfo.id] = AddLabelView( baseview, "timesLeftLabelLeftPart", leftPartOffsetX-offsetXGap, offsetY, leftPartWidth, height, AlignRight,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, "" )
	TaskAttackTimesLeftLabelViewsCenterPart[missionInfo.id] = AddLabelView( baseview, "timesLeftLabelCenterPart", centerPartOffsetX-offsetXGap, offsetY-3, centerPartWidth, height, AlignCenter,centerPartFontType, centerPartFontSize, FONT_COLOR_RED, false, "" )
	TaskAttackTimesLeftLabelViewsRightPart[missionInfo.id] = AddLabelView( baseview, "timesLeftLabelRightPart", rightPartOffsetX-offsetXGap, offsetY, rightPartWidth, height, AlignLeft,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, "" )
	
	UpdateTimesLeftLabel( missionInfo )
end

--设置解锁等级、剩余次数、颜色等信息
function UpdateTimesLeftLabel( missionInfo )
	--XCLOG( "Enter UpdateTimesLeftLabel")
	--计算关卡解锁等级
	local requiredLevel = missionInfo.requireLevel
	local missionId = missionInfo.id
	if requiredLevel>PlayerInfo.level then
		TaskAttackTimesLeftLabelViewsLeftPart[missionId]:setText( GetMultiLang("ml_SelectBattleWindow&&need") )
		TaskAttackTimesLeftLabelViewsCenterPart[missionId]:setText( tostring(requiredLevel) )
		TaskAttackTimesLeftLabelViewsRightPart[missionId]:setText( GetMultiLang("ml_SelectBattleWindow&&level") )
		
		TaskAttackTimesLeftLabelViewsCenterPart[missionId]:setColor( FONT_COLOR_RED )
		return
	end
	
	--计算关卡剩余次数
	local allBattleTimes = AllBattleTimes( missionInfo.id )
	local battleAttackedTimes = BattleAttackedTimes( missionInfo.id )
	local buyedTimes = MissionBuyedTimes( missionInfo.id )
	local attackTimesLeft = allBattleTimes + buyedTimes - battleAttackedTimes
	attackTimesLeft = math.max( attackTimesLeft, 0 )
	
	TaskAttackTimesLeftLabelViewsLeftPart[missionId]:setText( GetMultiLang("ml_SelectBattleWindow&&today_times_left") )
	TaskAttackTimesLeftLabelViewsCenterPart[missionId]:setText( tostring(attackTimesLeft) )
	TaskAttackTimesLeftLabelViewsRightPart[missionId]:setText( GetMultiLang("ml_SelectBattleWindow&&times") )
		
	TaskAttackTimesLeftLabelViewsCenterPart[missionId]:setColor( FONT_COLOR_WHITE )
end

--添加关卡所需体力
function AddTaskEnergyCost( baseview, missionInfo )
	--XCLOG( "Enter AddTaskEnergyCost")
	local labelOffsetX = 131
	local labelOffsetY = 65
	local labelWidth = 105
	local labelHeight = 25
	local offsetXGap = 0
	local fontType = "Default-24"
	local fontSize = 24
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	-- --XCLOG( "energy_cost : " .. GetMultiLang( "ml_SelectBattleWindow&&energy_cost" ) )
	local content = GetMultiLang2( "ml_SelectBattleWindow&&energy_cost", 1, missionInfo.energy )
	-- --XCLOG( "missionInfo.energy : " .. tostring(missionInfo.energy) )
	-- --XCLOG( "content : " .. content )
	AddLabelView( baseview, "energyCost", labelOffsetX-offsetXGap, labelOffsetY, labelWidth, labelHeight, AlignLeft,fontType, fontSize, FONT_COLOR_TOOTH_WHITE, false, content )
end

--添加关卡当前星级
function AddTaskStars( baseview, missionInfo )
	--XCLOG( "Enter AddTaskStars")
	local type = missionInfo.type
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionInfo.id .. "&&starLv" );
	
	local starGot = 0
	if json~=nil and json~="" then
		--XCLOG( "starLv is " .. json)
		starGot = json4lua_decode( json )
	end
	if starGot<1 then
		starGot = 0
		NewestTaskId = missionInfo.id
--		--XCLOG( "NewestTaskId : " .. )
--		return
	end
	
	local starOffsetX = 130
	local starOffsetY = 100
	local gapX = 2
	local starWidth = 36
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	for i=1,starGot do
		AddImageView( baseview, "star" .. i, starOffsetX-offsetXGap, starOffsetY, starWidth, starWidth, false, false, false, "png/ui/icons/battle_level_star.png")
		starOffsetX = starOffsetX + starWidth + gapX
	end
	for i=starGot+1,3 do
		AddImageView( baseview, "star" .. i, starOffsetX-offsetXGap, starOffsetY, starWidth, starWidth, false, false, false, "png/ui/windows/SelectBattleWindow/task_star_dark.png")
		starOffsetX = starOffsetX + starWidth + gapX
	end
end

--添加关卡掉落物品
function AddTaskDropItems( baseview, missionInfo )
	--XCLOG( "Enter AddTaskDropItems")
	local DropableItemInfos = missionInfo.rewardItems.normalRewards
	local DropableRareItemInfos = missionInfo.rewardItems.rareRewards
	--可掉落物品的图标
    local DropableItemOffsetX = 260
    local DropableItemOffsetY = 70
    local DropableItemWidth = 83
    local ItemImageWidth = 72
    local ItemImageHeight = 72
    local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		--XCLOG( " AddTaskDropItems offsetXGap : " .. offsetXGap )
		offsetXGap = 56
	end
    if DropableItemInfos~=nil then
	    local DropableItemIconSrc = nil
	    local DropableItemBase = nil
	    for key, value in pairs(DropableItemInfos) do
	    	DropableItemIconSrc = value.icon
	    	AddImageView( baseview, "itemIcon" .. key, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc, true )
	    	local button = AddButtonView( baseview, value.id, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, "OnDropableItemPressed", "", 10, ffffffff, false, "", "", "", 1)
	    	button:setDefaultClick(false)
	    	table.insert( ImagesNeedToRetain, DropableItemIconSrc )
	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
	    end
    end
    
    if DropableRareItemInfos~=nil then
	    for key, value in pairs(DropableRareItemInfos) do
	    	DropableItemIconSrc = value.icon
	    	AddImageView( baseview, "rareItemIcon" .. key, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, false, false, false, DropableItemIconSrc,true)
	    	local button = AddButtonView( baseview, value.id, DropableItemOffsetX-offsetXGap, DropableItemOffsetY+5, ItemImageWidth, ItemImageHeight, "OnDropableItemPressed", "", 10, ffffffff, false, "", "", "", 1)
	    	button:setDefaultClick(false)
	    	table.insert( ImagesNeedToRetain, DropableItemIconSrc )
	    	DropableItemOffsetX = DropableItemOffsetX + DropableItemWidth
	    end    
    end
end

TaskRightButtonContainers = {}
--添加关卡点击按钮和右侧按钮
function AddTaskButtons( baseview, missionInfo , listItemOffsetY, listItemWidth, listItemHeight )
	--XCLOG( "Enter AddTaskButtons")
	--添加背板按钮
	local cellButton = AddButtonView( baseview, "button", 0, listItemOffsetY, listItemWidth, listItemHeight, "OnTaskItemPressed", "", 1, fffffff, false )
	cellButton:setDefaultClick(false)
	
	--添加按钮Container
	local width = 94
	local height = 96
	local offsetX = 475
	local offsetY = 55
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	TaskRightButtonContainers[ missionInfo.id ] = AddView(baseview, "buttonContainer", offsetX-offsetXGap, offsetY, width, height, false, false)
	UpdateTaskButtonStatus( missionInfo )
end


TaskFirstWinContainers = {}
--添加关卡首胜图片
function AddTaskFirstWin( baseview, missionInfo)
	--XCLOG( "Enter AddTaskFirstWin")
	local width = 70
	local height = 70
	local textWidth = 45
	local textHeight = 23
	local offsetX = 350
	local offsetY = 60
	local TextOffX = 13
	local TextOffY = 24
	local offsetXGap = 0
	if missionInfo.type==kGuanqiaTypeActivities then
		--普通活动关卡没有头像，背景图本身比较宽
		offsetXGap = 56
	end
	local ItemId 
	local Count 
	--XCLOG("OK SHOW >>>>>>>>"..json4lua_encode(missionInfo.firstRewards))
	for k,v in pairs(missionInfo.firstRewards) do
		ItemId = k
		Count = v.value
	end
	if ChallengedViewTable[tostring(missionInfo.id)] ~= nil then
		return
	end
	local itemType = GetItemBaseById(ItemId,"type")
    local itemIcon = GetItemBaseById(ItemId,"icon")
    local ItemImage = GetItemImageUrl(itemType,itemIcon)
	thisGroup:RetainDynamicImage(ItemImage)
	local FirstWinView = AddView(baseview, "FirstWinView", offsetX-offsetXGap, offsetY, width, height, false, false)
	local Firstreward = AddImageView(FirstWinView, "FirstWinImg", 0, 0, width, height, false, false, false, ItemImage, false)
	local FirstWinImg = AddImageView(FirstWinView, "FirstWinImg", TextOffX,  TextOffY, textWidth, textHeight, false, false, false, "png/ui/windows/SelectBattleWindow/firstwin.png", false)
	local CountLabel = AddLabelView(FirstWinView, "CountLabel", width, height-30, 20, 30, AlignRight, "Default-22", 22, FONT_COLOR_WHITE, false, "X"..Count)
	local FirstButton = AddButtonView(FirstWinView, ItemId, 0, 0, width, height, "OnDropableItemPressed",  "", 10, ffffffff, false, "", "", "", 1)
	TaskFirstWinContainers[tostring(missionInfo.id)] = FirstWinView

end
ChallengedViewTable = {}
--更新右侧按钮的状态，是扫荡
function UpdateTaskButtonStatus(  missionInfo )
	--XCLOG( "Enter UpdateTaskButtonStatus")
	TaskRightButtonContainers[ missionInfo.id ]:deleteAllSubView()
	local type = missionInfo.type
	local width = TaskRightButtonContainers[ missionInfo.id ]:getWidth()
	local height = TaskRightButtonContainers[ missionInfo.id ]:getHeight()
	local baseView = TaskRightButtonContainers[ missionInfo.id ]
	
	baseView:setTouchEnable(0)
	
	--新关卡显示进攻特效
	if NewestTaskId~=nil and tostring(missionInfo.id)==tostring(NewestTaskId) then
		SubContainer = AddView( baseView, "view", 0, 0, width, height, false, false)
		SubContainer:setRenderScale(0.8)
		SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
		TmpParticle = SubContainer:addControl( "ParticleView" );
		TmpParticle:setTag("character_bg")
		TmpParticle:setSize(width,height)
		TmpParticle:setPosition(width/2, height/2-10)
		TmpParticle:setParticleAciton( "UI-zhandoudaojian" )
		TmpParticle:setParticleLoop(-1)
		TmpParticle:setHide(false)
		return
	end
	--XCLOG( "Enter UpdateTaskButtonStatus 1")
	local allBattleTimes = AllBattleTimes( missionInfo.id )
	--XCLOG( "Enter UpdateTaskButtonStatus 2")
	local battleAttackedTimes = BattleAttackedTimes( missionInfo.id )
	--XCLOG( "Enter UpdateTaskButtonStatus 3")
	local buyedTimes = MissionBuyedTimes( missionInfo.id )
	--XCLOG( "Enter UpdateTaskButtonStatus 4")
	local vipPlusTimes = VipPlusTimes( missionInfo.id )
	--XCLOG( "Enter UpdateTaskButtonStatus 5")
	local attackTimesLeft = allBattleTimes + buyedTimes - battleAttackedTimes
	--XCLOG( "Enter UpdateTaskButtonStatus 6")
	--判断是否该显示购买次数按钮，精英、活动关卡可购买
	if type==kGuanqiaTypeElite or type==kGuanqiaTypeActivities or type==kGuanqiaTypeKylin then
		
		if attackTimesLeft<=0  then
			--可以进行购买
			if vipPlusTimes>buyedTimes then
				local buttonImage = "png/ui/windows/SelectBattleWindow/btn_buy_times.png"
				local buttonImageOn = "png/ui/windows/SelectBattleWindow/btn_buy_times_on.png"
				AddButtonView( baseView , "buyTimesButton", 0, 0, width, height, "OnBuyTaskTimesButtonPressed", "", 1, ffffffff, false, "",buttonImage , buttonImageOn )
				baseView:setTouchEnable(1)
			end
			return
		end
	end
	
	--判断是否该显示扫荡按钮，精英、普通关卡可扫荡，扫荡按钮5级以后才显示
	if PlayerInfo.level>=SaodangLevelRequired and (type==kGuanqiaTypeNormal or type==kGuanqiaTypeBoss or type==kGuanqiaTypeElite) then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionInfo.id .. "&&starLv" );
		if json~=nil and json~="" then
			--XCLOG( "UpdateTaskButtonStatus starLv : " .. json )
			local starGot = json4lua_decode( json )
			if starGot==3 then 			--满星才能扫荡
				--满足VIP2才能进行普通扫荡
				local currVipLevel = PlayerVIPLevel()
				local json = DataCenterGetUserArchiveObjectString("global_setting&&requireVipBatchMission")
				local tmpInfo = json4lua_decode( json )
				local vipLevelRequired = tmpInfo.value
				--XCLOG("OK SHOW PlayerInfo.level" .. PlayerInfo.level)
				if currVipLevel>=vipLevelRequired then
					local buttonImage = "png/ui/windows/SelectBattleWindow/btn_saodang.png"
					local buttonImageOn = "png/ui/windows/SelectBattleWindow/btn_saodang_on.png"
					AddButtonView( baseView , "saodangButton", 0, 0, width, height, "OnSaodangButtonPressed", "", 1, ffffffff, false, "",buttonImage , buttonImageOn )
					baseView:setTouchEnable(1)
				else
					local buttonImage = "png/ui/windows/SelectBattleWindow/btn_saodng_disable.png"
					local buttonImageOn = "png/ui/windows/SelectBattleWindow/btn_saodng_disable.png"
					AddButtonView( baseView , "saodangButton", 0, 0, width, height, "OnSaodangButtonPressed", "", 1, ffffffff, false, "",buttonImage , buttonImageOn )
					baseView:setTouchEnable(1)
				end
			end
		end
	end
	
	--判断名将楼是否显示 今日已挑战
	if type==kGuanqiaTypeHeros then
		if attackTimesLeft<=0 then
			local imageWidth = 111
			local imageHeight = 102
			AddImageView( baseView, "timesUsedOut", (width-imageWidth)/2 , (height-imageHeight)/2 , imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/word_jinriyisaodang_big.png", false)
		end
	end
	
end

--当VIP等级不足时，点击发生的事件
function OnBuyTimesVipLockPressed()
	--普通扫荡需要VIP2
	local contentInfo = GetMultiLang2( "ml_GeneralLang&&vip_lack_of_buy_times", 1, BuyTimesVIPLevelRequired )
	ShowMessage( MainWindow, "vipLock", nil, contentInfo, nil, nil, VIPLockMessageConfirmCallback, nil, true)
end

function OnDropableItemPressed( self )
	local itemId = self:getTag()
	
	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	
	ShowToolTip(MainWindow, self, itemIconSrc, itemName, desc,nil,nil,nil,itemId)
end

NewChapterIconViews = {}
--"点击上阵" 标识的呼吸效果
TransIds = {}
function ClickAddImagePlayShow( ft, c, ud )
--	--XCLOG( "Enter ClickAddImagePlayShow")
	if NewChapterIconViews~=nil and NewChapterIconViews[ud]~=nil and OnTrans==true then
		local transId = NewChapterIconViews[ud]:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", "ClickAddImagePlayHide", ud)
		TransIds[tostring(ud)] = transId
--		--XCLOG( "Start Show Image " .. transId )
	end
end

function ClickAddImagePlayHide( ft, c, ud )
	if NewChapterIconViews~=nil and NewChapterIconViews[ud]~=nil and OnTrans==true then
	    local transId = NewChapterIconViews[ud]:setAlphaTrans(0, 255, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", "ClickAddImagePlayShow", ud)
	    TransIds[tostring(ud)] = transId
--	    --XCLOG( "Start Hide Image " .. transId )
	end
end

--停止面板中的计时器和缓动，这里主要是指药品上“缺”字的闪动
OnTrans = false
function StopTimerAndTrans()
	for key, value in pairs(TransIds) do
		--XCLOG( "Cancel Trans Image " .. value )
		cancelViewAnimation(value)
	end
end

function OnTaskItemPressed( self )
	local parent = self:getSuper()
	local missionId = parent:getTag()
	CurrentTaskId = missionId
	local contentInfo = ""
	
	--判断等级是否足够
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&requireLevel" )
	if json~=nil then
		local requireLevel = json4lua_decode( json )
		local currPlayerLevelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local currPlayerLevel = json4lua_decode( currPlayerLevelJson ) 
		if currPlayerLevel<requireLevel then
			contentInfo =  GetMultiLang( "ml_SelectBattleWindow&&level_is_not_high_enough")
			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( contentInfo )
		    bos:writeInt( 1 )
		    local bis = OutputStreamToInputStream( bos )
		    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
			return 
		end
	end
	
	--针对精英、活动关卡进行额外判断
	json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&type" )
	local missionType = json4lua_decode( json )
	if missionType==3 or missionType==4 or missionType==5 or missionType==11 then
		--对于活动任务，是否超出活动时间
		if ( missionType==4 and IsInActivityTime( missionId )==false ) or (missionType==5 and IsInWeeklyActivityTime( missionId )==false) then
			contentInfo =  GetMultiLang( "ml_SelectBattleWindow&&out_of_activity_time")
			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( contentInfo )
		    bos:writeInt( 1 )
		    local bis = OutputStreamToInputStream( bos )
		    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
		    return 
		end
		
		--是否超出今天可攻击次数
		local battleAttackedTimes = BattleAttackedTimes( missionId )
		--XCLOG( "BattleAttacedTimes is " .. battleAttackedTimes )
		local allBattleTimes = AllBattleTimes( missionId )
		--XCLOG( "allBattleTimes is " .. allBattleTimes )
		local buyedTimes = MissionBuyedTimes( missionId )
		if battleAttackedTimes>=(allBattleTimes+buyedTimes) then
			local vipPlusTimeSum = VipPlusTimes( missionId )
			local vipTimeLeft = vipPlusTimeSum - buyedTimes
			if vipTimeLeft>0 then
				--提示玩家是否花钱购买次数
--				GetMultiLang2( "ml_SelectBattleWindow&&goToBuyEnergyContent",2,coinCost.value ,energyCount.value)
				local costJson = nil
				if missionType==3 then
					costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyEliteMissionCost" )
				elseif missionType==4 then
					costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyActivityMissionCost" )
				elseif missionType==5 then
					costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyActivityWeeklyMissionCost" )
				elseif missionType==11 then
					costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyKyLinCountCost" )
				end
				local costInfo = json4lua_decode( costJson )
				
				local callbackInfo = {}
				callbackInfo.missionId = missionId
				callbackInfo.cost = costInfo.value
				
				contentInfo = GetMultiLang2( "ml_SelectBattleWindow&&buy_plus_time_tip", 2, costInfo.value, vipTimeLeft )
				ShowMessage( MainWindow, "tip", callbackInfo, contentInfo, nil, nil, OnBuyPlusTimeConfirmed, nil, true)
			elseif tonumber(CurrentChapterId)~=4003 then
				--提示玩家去充值购买vip
--				if PlayerVIPLevel()<BuyTimesVIPLevelRequired then
--					--VIP等级不足，还没有购买资格
--					OnBuyTimesVipLockPressed()
--				else
					contentInfo = GetMultiLang( "ml_SelectBattleWindow&&all_battle_count_used")
					ShowMessage( MainWindow, "tip", nil, contentInfo, nil, nil, GoToRecharge, nil, true)
--				end
			else
				--名将楼，不能购买
				contentInfo = GetMultiLang( "ml_SelectBattleWindow&&all_battle_count_used_cannot_buy")
				ShowFloatMessage( contentInfo, 1 )
--				ShowMessage( MainWindow, "tip", nil, contentInfo, nil, nil, nil, nil, true)
			end
			return
		end
		
	end

	

	if CanSelectThisMission(missionId)==true then
		--XCLOG("CanSelectThisMission(missionId) ... " .. missionId)
		local json1 = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. missionId)	
		if json1 == nil and ShowFirstWin == true then
			--XCLOG("json1 == nil")
			local firstWin = true
	        local bos = ByteArrayOutputStream()
	    	bos:writeBool(firstWin)
	    	local bis = OutputStreamToInputStream( bos )
	    	sendEvent( EVENT_SHOW_FIRST_WIN, bis, "EndBattleWindow",true)
	    end
    	if json1 ~= nil and ShowFirstWin == true then
    		--XCLOG("user_mission&&data&&...." .. json1)
	        local jsonStr1 = json4lua_decode(json1)
	        if jsonStr1.starLv == nil or jsonStr1.starLv == 0 then
	        	--XCLOG("hhhhshshhsoaosoodhfasdfhksd")
	        	local firstWin = true
	            local bos = ByteArrayOutputStream()
	    		bos:writeBool(firstWin)
	    		local bis = OutputStreamToInputStream( bos )
	    		sendEvent( EVENT_SHOW_FIRST_WIN, bis, "EndBattleWindow",true)
	        end
    	end
		if missionType==4 then
			--XCLOG("进入名将楼")
			StartBattleImediately()
		else
			--背包
			ConfigUserCardInfo()
			if #UserCardTable >= GetCardCapacity() then
        		HintForOverCard()
        		return
    		elseif GetCanPushNum() <= 0 then
        		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&bag_full_tip"),nil,nil, GoToBagWindow,nil,false )
        		return
    		end

    		local isHaveHelper = false
    		local isPassTollGate = false

    		--助阵
    		local conversationJson = DataCenterGetUserArchiveObjectString("map_guanqia&&"..missionId.."&&Conversation")
    		local conversationData = nil
    		if conversationJson ~= nil then
    			conversationData = json4lua_decode(conversationJson)
    			--XCLOG("conversationData:"..tostring(conversationData))
    			if tonumber(conversationData) ~= -1 then
					isHaveHelper = true
				else
 					isHaveHelper = false
				end
			else
				return
			end

			--过关
			local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&starLv" )
			--XCLOG("starLvJson:"..tostring(json))
			if json ~= nil then
				local starLv = json4lua_decode(json)
				if starLv > 0 then
					isPassTollGate = true
				else
					isPassTollGate = false
				end
			else
				isPassTollGate = false
			end


			if isHaveHelper == true and isPassTollGate == false then
				local startId = tonumber(conversationData)
				--XCLOG("助阵:"..startId)
				SendMessageToCon(startId)
			else
				--XCLOG("正常关卡")
				if IsDeleteCheer == true then
					--sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer" )
					IsInCheer = true
					OnEventDealWithStoryLineDidFinished()
				else
					sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer",true )
					local currMissionXMLInfo = MissionXMLInfos[ tostring(missionId) ]
					local missionInfoJson = json4lua_encode( currMissionXMLInfo )
					--XCLOG( "SelectBattleWindow missionInfoJson : " .. missionInfoJson )
					local bos = ByteArrayOutputStream()
					bos:writeUTF8( CurrentChapterId )
			    	bos:writeUTF8( missionInfoJson )
			    	local bis = OutputStreamToInputStream( bos )
					sendEvent( EVENT_REFRESH_FRIEND, bis, "SelectPartnerWindow",true)
					showWindow( "SelectPartnerWindow", true )
				end

				
			end		
		end
	else
		if HasEnergyPotion()==true then
			GoToUseEnergyPotion()
		else
			if IsYNPlatformChannel() or CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
				ShowFloatMessage( GetMultiLang("ml_SelectBattleWindow&&not_enough_energy" ), 1 )
			else
				GoToBuyEnergy()
			end
		end
	end
	
	if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20403 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20603 )
	end
end

function SendMessageToCon(startId)
	local group = UI:FindGroup("StoryManager")
	if group == nil then
		group = UI:LoadFromXml("ui/StoryManager.xml")
		group:setHide(true)
	end
	group = UI:FindGroup("Conversation")
	if group == nil then
		group = UI:LoadFromXml("ui/Conversation.xml")
		group:setHide(true)
	end

	local bos2 = ByteArrayOutputStream()
	bos2:writeInt(startId)
	bos2:writeInt(0)
	bos2:writeUTF8(thisGroup:getID())
    local bis2 = OutputStreamToInputStream( bos2 )
    --XCLOG("bis2xxxxxxxx:"..startId)
	sendEvent( EVENT_STORY_MANAGER_START_STORY_LINE, bis2, "StoryManager")
	thisGroup:setHide(true)
end

function OnEventDealWithStoryLineDidFinished( is )
	--XCLOG("我要开始战斗了")
	sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)	--盖在最上面的遮罩，防止误点
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( thisGroup:getID() )
	bos:writeInt(EVENT_SHOW_BLACK_SCREEN_COMPLETE)
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SHOW_BLACK_SCREEN, bis ,"BlackScreen", true)
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
    local DataTable = {}
    DataTable[1] = "Battle.startMissionBattle"
    DataTable[2] = {CurrentChapterId,CurrentTaskId,0,currTeamId}
	paraTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBattleInfoComplete2", 1)
end

--是否有体力丹
function HasEnergyPotion()
	local flag = false 
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_item" );
	if json~=nil then
		local allItemInfo = json4lua_decode( json );
		for key, value in pairs(allItemInfo) do
			--XCLOG( "itemId : " .. value.itemId )
			if tostring(value.itemId)=="2015" or tostring(value.itemId)=="2016" or tostring(value.itemId)=="2017" then
				flag =  true
			end
		end	
	end
	--XCLOG( "Exit HasEnergyPotion")
	return flag 
end

function OpenWindow( windowName,showBlack, addToStack  )
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function GoToUseEnergyPotion()
	ShowMessage(MainWindow, "useEnergy", nil, GetMultiLang( "ml_SelectBattleWindow&&go_to_use_energy_potion_content"), GetMultiLang( "ml_GeneralLang&&ok"),GetMultiLang( "ml_GeneralLang&&cancle"), GoToUserEnergyPotionWindowCallback )
end

function GoToUserEnergyPotionWindowCallback()
	--XCLOG( "Enter GoToUserEnergyPotionWindowCallback")
	--跳转到体力丹
	local potionIds = {}
	potionIds[1] = 2015
	potionIds[2] = 2016
	potionIds[3] = 2017
	local potionJson = json4lua_encode( potionIds )
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( potionJson )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_JUMP_TO_TARGET_ITEMS, bis, "BagWindow" , true )
	
	OpenWindow( "BagWindow")
end

--指定关卡可以攻击的总次数
function AllBattleTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	return missionInfo.attackLimit
end

function MissionBuyedTimes( missionId )
	local buyedTimes = 0
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&buyCount" )
--	--XCLOG( "Mission dataStr is " .. DataCenterGetUserArchiveObjectString( "user_mission&&data&&" .. missionId ) )
	if json~=nil then
		--XCLOG( "Mission dataStr is " .. json  )
		buyedTimes =json4lua_decode( json )
	end
	return buyedTimes
end

--VIP允许进行攻击的次数
function VipPlusTimes( missionId )
	--XCLOG("OK IN VipPlusTimes " .. tostring(missionId))
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	--XCLOG("OK IN VipPlusTimes " .. tostring(json))
	local vipLevel = PlayerVIPLevel()
	local vipPlusTimeSum = 0
	if missionInfo.type==3 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&eliteMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	elseif missionInfo.type==4 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	elseif missionInfo.type==5 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityWeeklyMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	elseif missionInfo.type==11 then
		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&kylinMissionCount" )
		vipPlusTimeSum = json4lua_decode( json )
	end
	--XCLOG( "vipPlusTimeSum is " .. vipPlusTimeSum)
	return vipPlusTimeSum	
end

--指定关卡已经攻击过的次数
function BattleAttackedTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&count")
	local attackedCount = 0
	if json~=nil and json~="" then
		attackedCount = json4lua_decode( json )
	end
	return attackedCount
end

--是否在活动时间内
function IsInActivityTime( missionId )
	--XCLOG( "Activity missionId is " .. missionId )
	local json = DataCenterGetCustomData("zone_open_time")
	local zoneOpenTs = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	local startDay = missionInfo.startTime
	local endDay = missionInfo.endTime
	if startDay<0 or endDay<0 then
		return
	end
	
	local currTs = DataCenterGetServerTime()
	local zoneStartDate = getCustomizedDayStartTimeStampUTC8( zoneOpenTs)
	local startTs = zoneStartDate + 86400 * ( startDay-1 )
	local endTs = zoneStartDate + 86400 * endDay
	--XCLOG( "Current Ts is " .. currTs )
	--XCLOG( "startTs Ts is " .. startTs )
	--XCLOG( "endTs Ts is " .. endTs )
	if currTs>=startTs and currTs<=endTs then
		return true
	else
		return false
	end
end

--是否在活动时间内（每周固定时间的活动）
function IsInWeeklyActivityTime( missionId )
	--XCLOG( "Weekly Activity missionId is " .. missionId )
	local  year,mon,day,hour,min,sec, weekday = DataCenterGetBrokenDownServerTime()
	--XCLOG( "CurrentWeekDay is " .. weekday )
	--XCLOG( "Current TimeStamp is " .. DataCenterGetServerTime() )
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

function showWindow( windowName,showBlackScreen )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
function OnGoBackButtonPressed( self )
	--XCLOG( "Enter OnGoBackButtonPressed")
	AnimationOnHide()
	MainWindow:setDelayEvent( TWEEN_SEPERATE_PART_DURATION, "OnHideAnimationComplete", 0)
	
end

function  OnBackToHomeButtonPressed( self )
	--XCLOG( "Enter OnBackToHomeButtonPressed")
	AnimationOnHide()
    sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView") --清除掉Window堆栈
	showWindow( "HomeWindow", true )
	MainWindow:setDelayEvent( SHOW_BLACK_SCREEN_DURATION, "ShowDock", 0)
	
	ChangeBackgroundType( BGTypeMain )
end


ClientEventData = nil
InCount = 0
function OnDeleteCheerButtonPressed( self )
	--XCLOG("好友助阵")
	if IsDeleteCheer == false then
		local flagShowJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
	    if flagShowJson ~= nil then
	        ClientEventData = json4lua_decode(flagShowJson)
	    end
	    if ClientEventData.friendCheer ~= nil then
	        onCloseFriendCheerPressed()
	    else
	        if InCount == 0 then
	            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&FightAlone"), nil, nil, onCloseFriendCheerPressed, nil )
	            local obj = {}
	            obj.friendCheer = 1
	            local guideData = {}
	            guideData[1] = "User.recordClientEvent"
	            guideData[2] = {obj}
	            guideDataJsonStr = json4lua_encode( guideData )
	            sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)
	            UpdateDateCenterForClientEvent()
	            InCount = InCount + 1
	        else
	            onCloseFriendCheerPressed()
	        end
	    end
	else
		IsDeleteCheer = false
		MainWindow_RightPart_DeleteCheerImage:setHide(true)
	end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end


function onCloseFriendCheerPressed( self )
	IsDeleteCheer = true
	MainWindow_RightPart_DeleteCheerImage:setHide(false)
end

function OnGetChapterRewardButtonPressed( self )
	--XCLOG("Enter OnGetChapterRewardButtonPressed")
--	User.drawAllStarReward
	local DataTable = {}
    DataTable[1] = "User.drawAllStarReward"
    DataTable[2] = {CurrentChapterId}
    paraTableJsonStr = json4lua_encode( DataTable )
    --XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestAllStarRewardComplete", 1)
end

function OnRequestAllStarRewardComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	
	--显示得到的奖励
	local starReward = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentChapterId .. "&&starReward" )
	--XCLOG( "StarReward info is " .. starReward)
	if starReward~=nil and starReward~="" then
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( starReward )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow" )	
	end
	
	--改变数据里的领奖信息
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&rewards");
	local rewardInfo = nil
	if json~=nil then
		rewardInfo = json4lua_decode( json )
		rewardInfo[tostring(CurrentChapterId)] = 1
		json = json4lua_encode( rewardInfo )
		DataCenterUpdateUserArchiveObject( "UserArchive&&user_mission&&rewards",json )
	end
	UpdateCurrentChapterInfo()
end
function ShowHeaderAndDock( ft, c, ud, fc )
	ShowHeader()
	ShowDock()
end

function ShowHeader( ft, c, ud, fc )
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
end

function ShowDock( ft, c, ud, fc )
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowAnimationComplete", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
end

function OnShowAnimationComplete( ft, c, ud, fc )
	StartGuideMode()
	ShowFingerOnNewestChapter()
	if TaskIdJumpingTo~=nil then
		JumpToSelectedTask(TaskIdJumpingTo)
		TaskIdJumpingTo = nil
	else
		--XCLOG( "TaskScrollContainer scrollToTop")
		TaskScrollContainer:scrollToTop()
	end
end

function OnHideAnimationComplete( ft, c, ud, fc )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
	if LastWindowName == nil then
		LastWindowName = "HomeWindow"
	end
	if LastWindowName ~= "EliteBattleWindow" then
		if InEliteBattleMode==true then
			LastWindowName = "EliteBattleWindow"
			InEliteBattleMode = false
		else
			LastWindowName = "BattleMainWindow"			
		end
	end
    --XCLOG("########## LastWindowName: " .. LastWindowName)
	showWindow( LastWindowName, true)
end

function CanSelectThisMission( missionId )
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId)
	local tmpMissionInfo = json4lua_decode( json );
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy")
	local currEnergyStr = json4lua_decode( json );
	local currEnergy = tonumber( currEnergyStr )
	if currEnergy<tmpMissionInfo.energy then
		return false
	end
	return true
end

function GoToBuyEnergy()
	--XCLOG( "Enter GoToBuyEnergy")
	local coinCost = GetEnergyCost()
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyNum" )
	local energyCount = json4lua_decode( json )
	
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( GetMultiLang2( "ml_SelectBattleWindow&&goToBuyEnergyContent",2,coinCost ,energyCount.value))
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_BUY_ENERGY, bis , "MessageLayer" ) 
end

function GetEnergyCost()
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyMod1" )
	local info = json4lua_decode( json )
	local buyEnergyMod1 = info.value
	
	json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyMod2" )
	info = json4lua_decode( json )
	local buyEnergyMod2 = info.value
	
	local buyedTimes = 0
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&buyEnergy" )
	if json~=nil then
		buyedTimes = json4lua_decode( json )
	end
	buyedTimes = buyedTimes + 1
	
	return ( buyedTimes*buyEnergyMod1 + buyEnergyMod2 )
end

function GoToRecharge()
	showWindow( "RechargeWindow", true )
end

function CurrentChapterType()
	local missionIds = CurrentChapterXMLInfo.missions;
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionIds[1]);
	local missionInfo = json4lua_decode( json )
	return missionInfo.type
end

function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end
-- *************************************************
-- 名将楼排行榜相关逻辑
-- *************************************************
function CheckBattleRankButtonVisible()
	--XCLOG( "CheckBattleRankButtonVisible CurrentChapterId : " .. CurrentChapterId )
	if tonumber(CurrentChapterId)==4003 then
		MainWindow_RightPart_GoToPVEBattleRankButtonView:setHide( false )
		MainWindow_RightPart_BackToHomeButton:setHide( true )
		MainWindow_RightPart_DeleteCheerButton:setHide(true)
		MainWindow_RightPart_DeleteCheerImage:setHide(true)
	else
		MainWindow_RightPart_GoToPVEBattleRankButtonView:setHide( true )
		MainWindow_RightPart_BackToHomeButton:setHide( false )
		local level = GetDataFromDataCenterByKey("global_setting&&RemoveCheer&&value")
		if PlayerInfo.level >= level then
			MainWindow_RightPart_DeleteCheerButton:setHide(false)
		else
			MainWindow_RightPart_DeleteCheerButton:setHide(true)
			MainWindow_RightPart_DeleteCheerImage:setHide(true)
		end
	end
end

function OnGoToPVEBattleRankButtonPressed( self )
	OpenWindow( "PVEBattleRankWindow", false, true  )
end

--名将楼立即开战相关逻辑
UserCardTable = {}
function StartBattleImediately()
	--XCLOG( "Enter OnStartBattleBtnPressed")
	ConfigUserCardInfo()
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif GetCanPushNum() <= 0 then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&bag_full_tip"),nil,nil, GoToBagWindow,nil,false )
    elseif GetCanPushEquipment2Num() <= 0 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&equipment2_bag_full_tip"),nil,nil, GoToPieceShopWindow,nil,false )
    else
		sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)	--盖在最上面的遮罩，防止误点
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( thisGroup:getID() )
	    bos:writeInt(EVENT_SHOW_BLACK_SCREEN_COMPLETE)
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SHOW_BLACK_SCREEN, bis ,"BlackScreen", true)
--    	local currTeamId = GetTeamIdByPageTag( CurrentTeamPageNum )
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
		local currTeamId = json4lua_decode( json )
        local DataTable = {}
        DataTable[1] = "Battle.startMissionBattle"
        DataTable[2] = {CurrentChapterId,CurrentTaskId,0,currTeamId}
--        DataTable[2] = {CurrentChapterId,CurrentTaskId,SelectedFriendInfo.uid,currTeamId-1}
        paraTableJsonStr = json4lua_encode( DataTable )
        --XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBattleInfoComplete", 1)
    end
    
    if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20405 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20605 )
	end
end

function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local UserCardData = nil
    if userCardJson~=nil then
    	UserCardData = json4lua_decode(userCardJson)
    end
     
    UserCardTable = nil
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end
end

function OnRequestBattleInfoComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	--XCLOG("名将楼Stept----1")
	if errorCode~=0 then
		if errorCode==-3 then
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true )
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
   			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( "正在刷新游戏数据，请稍后再试。" )
		    bos:writeInt( 2.5 )
		    local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer" )
		else
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true)
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer")
			local contentInfo = ""
		    contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
			ShowMessage( MainWindow, "requestTimeOutWindow", nil, contentInfo, nil, nil , StartBattleImediately,"",false )
		end
        return
	end
	--XCLOG("名将楼Stept----2")
	--当前选中的队伍id
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
	--XCLOG("名将楼Stept----3")
	--打开战斗界面
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame",true)
	--XCLOG("名将楼Stept----4")
	--判断是否打通过当前关卡
	local missionWinned = false
	json = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. CurrentTaskId .. "&&starLv" )
	if json~=nil then
		local starGot = json4lua_decode( json )
		if starGot>0 then
			missionWinned =	true
		end
	end
	--XCLOG("名将楼Stept----5")
	--将数据传给战斗模块
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( CurrentTaskId )
    bos2:writeUTF8( "0" )
	bos2:writeUTF8( dataStr )        --怪物及掉落数据
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )      
	bos2:writeBool( missionWinned )
	bos2:writeUTF8( "0" )
	--XCLOG("名将楼Stept----6")

    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
	--XCLOG("名将楼Stept----7")
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
	CurrentView=PartnerView
end


function OnRequestBattleInfoComplete2( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	--XCLOG("Stept----1")
	if errorCode~=0 then
		if errorCode==-3 then
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true )
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
   			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( "正在刷新游戏数据，请稍后再试。" )
		    bos:writeInt( 2.5 )
		    local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer" )
		else
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true)
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer")
			local contentInfo = ""
		    contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
			ShowMessage( MainWindow, "requestTimeOutWindow", nil, contentInfo, nil, nil , StartBattleImediately,"",false )
		end
        return
	end
	
	--XCLOG("Stept----2")
	--当前选中的队伍id
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
	
	--打开战斗界面
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame",true)
	
	--XCLOG("Stept----3")
	--判断是否打通过当前关卡
	local missionWinned = false
	json = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. CurrentTaskId .. "&&starLv" )
	if json~=nil then
		local starGot = json4lua_decode( json )
		if starGot>0 then
			missionWinned =	true
		end
	end
	
	--XCLOG("Stept----4")
	local helpJson = DataCenterGetUserArchiveObjectString("map_guanqia&&"..CurrentTaskId.."&&HelperID")
	local helpID = nil 
	if helpJson == nil then
	  return
	end
	
	--XCLOG("Stept----5")
	helpID = json4lua_decode(helpJson)
	--XCLOG("CurrentTaskId:"..CurrentTaskId)
	--XCLOG("helpID:"..helpID)
	--将数据传给战斗模块
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( CurrentTaskId )
    bos2:writeUTF8( 0 )
	bos2:writeUTF8( dataStr )        --怪物及掉落数据
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )      
	bos2:writeBool( missionWinned )
	if IsInCheer then
		bos2:writeUTF8("0")
	else
		bos2:writeUTF8(helpID)
	end
	
	--XCLOG("Stept----6")

    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
	
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
	CurrentView=PartnerView
	--XCLOG("Stept----7")
end

function GetCardCapacity()
	local json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxCapacity")
	--XCLOG( "cardBoxCapacity is " .. json )
	local capacityCount = 0
	if json~=nil then
		local cardBoxCapacity = json4lua_decode( json )
		json = DataCenterGetUserArchiveObjectString("global_setting&&cardBoxAddNumPreLevel")
		--XCLOG( "cardBoxAddNumPreLevel is " .. json )
		local cardBoxLevelJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&cardBoxLevel")
    	local cardBoxLevel = json4lua_decode( cardBoxLevelJson )
		if json~=nil then
			local cardBoxAddNumPreLevel = json4lua_decode( json )
		    capacityCount = cardBoxCapacity.value + cardBoxLevel * cardBoxAddNumPreLevel.value
		end
	end
	--XCLOG( "cardBoxCapacity is " .. capacityCount )
	return capacityCount
end

function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard

    local playerLevelJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
    local playerLevel = json4lua_decode( playerLevelJson )

    if playerLevel >= GetGlobalSettingsByKey("requireLevelPieceShop").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end
    
    local cardBoxLevelJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&cardBoxLevel")
    local cardBoxLevel = json4lua_decode( cardBoxLevelJson )
    
    if cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end
    
    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    OpenWindow("AllHerosWindow",true)
end

function crackCard()
    OpenWindow("PieceShopWindow")
end

function onAddCardBoxCapacity()
    OpenWindow("AllHerosWindow", true)
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = {}
    if jsonStr~=nil then
    	--XCLOG( "bagItems json is " .. jsonStr )
    	bagItems = json4lua_decode( jsonStr )
	    if (bagItems == nil) then
	        bagItems = {}
	    end
    else
    	bagItems = {}
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    if jsonStr~=nil then
    	bagEquipments = json4lua_decode( jsonStr )
	    if (bagEquipments == nil) then
	        bagEquipments = {}
	    end
	else
		bagEquipments = {}
    end
	
	local json = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
	local bagCapacity = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
	local bagAddNumPreLevel = json4lua_decode( json )
	
	local bagLevelJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&bagLevel")
    local bagLevel = json4lua_decode( bagLevelJson )
    
    local bagMaxNum = bagCapacity.value + bagAddNumPreLevel.value * bagLevel

    local bagCurNum = 0
    for key, value in pairs (bagItems) do
        bagCurNum = bagCurNum + 1
    end


    for key, value in pairs (bagEquipments) do
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end

    local canPushNum = bagMaxNum - bagCurNum
    return canPushNum
end

function GetCanPushEquipment2Num()
	local Equipment2 = GetDataCenterInfoTool("UserArchive&&user_equipment2")
	if Equipment2 == nil then
		Equipment2 = {}
	end
	local Equipment2Count = 0
	for k,v in pairs(Equipment2) do
		Equipment2Count = Equipment2Count + 1
	end
	local equipment2BagMaxCount = GetGlobalSettingsValueByKey("equipment2BagMaxCount")
	return equipment2BagMaxCount - Equipment2Count
end

function GoToBagWindow()
	OpenWindow( "BagWindow", false )
end

function GoToPieceShopWindow()
	OpenWindow( "PieceShopWindow", false )
end

-- *************************************************
-- 普通扫荡功能
-- *************************************************
function SaodangInitialization()
	
	CheckBuyNumView = MainWindow_SaodangPart_CheckBuyNumView
    SlideItem = MainWindow_SaodangPart_CheckBuyNumView_SlideItem
    SlideStripC = MainWindow_SaodangPart_CheckBuyNumView_SlideStripC
--    SlideStripL = MainWindow_SaodangPart_CheckBuyNumView_SlideStripL
--    SlideBgR = MainWindow_SaodangPart_CheckBuyNumView_SlideBgR
	SlideItemW = 60
    SlideItemX = SlideItem:getX()
    
	SlideStripMinX = SlideStripC:getX()
	--XCLOG( "SlideStripMinX : " .. SlideStripMinX)
	SlideStripMaxX = SlideStripC:getX() + SlideStripC:getWidth() - SlideItemW
	--XCLOG( "SlideStripMaxX : " .. SlideStripMaxX )
--    SlideStripMinX = SlideStripC:getX()
--    SlideStripMinX = SlideStripC:getX() + SlideStripC:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
--    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    BuyNum = MainWindow_SaodangPart_CheckBuyNumView_BuyNum
    CostNum = MainWindow_SaodangPart_CheckBuyNumView_CostNum

    CostNumX = CostNum:getX()
    
    local json = DataCenterGetUserArchiveObjectString("global_setting&&batchMissionCost")
	local tmpInfo = json4lua_decode( json )
	SaodangPerCost = tmpInfo.value

	--初始化面板上的固定文字
	MainWindow_SaodangPart_CheckBuyNumView_BuyNumTitle:setText( GetMultiLang("ml_SelectBattleWindow&&saodang_title") )
	MainWindow_SaodangPart_CheckBuyNumView_BuyNumTitleRight:setText( GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_3") )
	MainWindow_SaodangPart_CheckBuyNumView_CostNumTitle:setText( GetMultiLang("ml_SelectBattleWindow&&energy_cost_long"))

	MainWindow_BuyTimesPanel_BuyNumTitle:setText( GetMultiLang("ml_SelectBattleWindow&&buy_times_title"))
	MainWindow_BuyTimesPanel_BuyNumTitleRight:setText( GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_3") )
	
end

function OnSaodangButtonPressed( self )
	--XCLOG( "Enter OnSaodangButtonPressed")
	--获取要扫荡的关卡id
	local parent = self:getSuper()
	--XCLOG( "parent tag : " .. parent:getTag() )
	local grandParent = parent:getSuper()
	--XCLOG( "grandParent tag : " .. grandParent:getTag() )
	local missionId = grandParent:getTag()
	--XCLOG( "OnSaodangButtonPressed missionId : " .. missionId )
	CurrentTaskId = missionId
	
	--判断是否有可以打的关卡
	local timesLeft = TaskAttackTimesLeft( missionId )
	if timesLeft<=0 then
		local contentInfo = GetMultiLang( "ml_SelectBattleWindow&&no_saodang_guanqia_available" )
		ShowMessage( MainWindow, "tip", nil, contentInfo, nil, nil, nil, nil, false)
		return
	end
	
	--普通扫荡需要VIP2
	local currVIPLevel = PlayerVIPLevel()

	local json = DataCenterGetUserArchiveObjectString("global_setting&&requireVipBatchMission")
	local tmpInfo = json4lua_decode( json )
	local vipLevelRequired = tmpInfo.value
	
	if currVIPLevel<vipLevelRequired then
		local contentInfo = GetMultiLang2( "ml_GeneralLang&&vip_lack_of_buy_times", 1, vipLevelRequired )
		ShowMessage( MainWindow, "vipLock", nil, contentInfo, nil, nil, VIPLockMessageConfirmCallback, nil, needCancleBtn)
		return
	end
	
	ShowSaodangPanel( missionId, timesLeft )
end

--显示普通扫荡面板
function ShowSaodangPanel( missionId, timesLeft )
	--XCLOG( "Enter EnterSaodangMode")
	CurItemMaxNum = 10
	MainWindow_SaodangPart:setHide( false )
	--设置标题文字
	MainWindow_SaodangPart_CheckBuyNumView_TaskName:setText( MissionXMLInfos[missionId].name )
	
	local freeTimes = TotalSaodangFreeTimes() - SaodangUsedTimes()

	--XCLOG( "Enter EnterSaodangMode 1")
	--判断该显示免费按钮还是付费按钮
	if freeTimes>0 then
		MainWindow_SaodangPart_CheckBuyNumView_ConfirmButtonFree:setHide( false )
		MainWindow_SaodangPart_CheckBuyNumView_ConfirmButtonPayView:setHide( true )
	else
		MainWindow_SaodangPart_CheckBuyNumView_ConfirmButtonFree:setHide( true )
		MainWindow_SaodangPart_CheckBuyNumView_ConfirmButtonPayView:setHide( false )
	end
	--设置当前免费次数
	local content = GetMultiLang2( "ml_SelectBattleWindow&&free_times_left" , 1, freeTimes )
	MainWindow_SaodangPart_CheckBuyNumView_FreeTimesLeft:setText( content )
	--XCLOG( "Enter EnterSaodangMode 2")
	SaodangFreeTimesLeft = freeTimes
	EnergyCost = MissionXMLInfos[missionId].energy
	if freeTimes>0 and CurItemMaxNum>freeTimes then
		CurItemMaxNum = freeTimes
	end
	if CurItemMaxNum>timesLeft then
		CurItemMaxNum = timesLeft
	end
	UpdateSpeedValue( SlideStripMaxX )
	ShowMask()
end

function CloseSaodangPanel()
	MainWindow_SaodangPart:setHide( true )
	HideMask()
end

--VIP等级不足提示后点击确定的处理方法
function VIPLockMessageConfirmCallback()
	--XCLOG( "Enter VIPLockMessageConfirmCallback")
	--跳转到充值面板
	local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnSlideSpeedValueSlider(button, value, startX)
    --XCLOG("value ... " .. value)
    --XCLOG("startX ... " .. startX)
    if (startX <= SlideItemX-640 or startX >= (SlideItemX + SlideItemW) + 640) then
        return
    end

    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
--    if (startX ~= nil) then
--        tmpValue2 = startX
--    else
        tmpValue2 = tmpValue - value
--    end

	--XCLOG( "tmpValue2 before: " .. tmpValue2 )
	--XCLOG( "OnSlideSpeedValueSlider SlideStripMinX : " .. SlideStripMinX)
    if tmpValue2 < SlideStripMinX  then
        tmpValue2 = SlideStripMinX 

    elseif tmpValue2 > SlideStripMaxX  then
        tmpValue2 = SlideStripMaxX 
    end
	--XCLOG( "tmpValue2 after: " .. tmpValue2 )
    UpdateSpeedValue(tmpValue2 )
end

function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value , SlideStripCH)

    local curW = value
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    CostSum = CurBuyNum * EnergyCost
    CostNum:setText( CostSum )
    if SaodangFreeTimesLeft<=0 then
    	MainWindow_SaodangPart_CheckBuyNumView_ConfirmButtonPayView_YuanbaoCount:setText( CurBuyNum * SaodangPerCost )
    end
    
    if CostSum>PlayerInfo.energy then
    	CostNum:setColor( FONT_COLOR_RED )
    else
    	CostNum:setColor( FONT_COLOR_WHITE )
    end
    
    local TextW = CostNum:checkLabelStrWidth(CurBuyNum * EnergyCost)
    local iconTargetX = CostNumX + TextW + 4

    SlideItemX = value
end

function OnConfirmSaodangButtonPressed( self )
	--XCLOG( "Enter OnConfirmSaodangButtonPressed")
	--XCLOG( "Enter OnConfirmSaodangButtonPressed - GetCanPushNum:" .. tostring(GetCanPushNum()))
	--XCLOG( "Enter OnConfirmSaodangButtonPressed - #UserCardTable:" .. tostring(#UserCardTable) .. " GetCardCapacity:" .. tostring(GetCardCapacity()))

	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy" );
	local currEnergyAmount = json4lua_decode( json )
	ConfigUserCardInfo()
	SaodangCoinCost = CurBuyNum * SaodangPerCost
    if SaodangFreeTimesLeft>0 then
    	SaodangCoinCost = 0
    end
	if SaodangCoinCost>PlayerInfo.coin then
		--元宝不足
		--XCLOG( "Enter OnConfirmSaodangButtonPressed not enough playerinfo.coin")
		local contentInfo = GetMultiLang( "ml_GeneralLang&&coins_not_enough_go_to_recharge" )
		ShowMessage(MainWindow, "hint", nil, contentInfo,nil,nil, OnCoinLackMessageConfirmCallback,nil,false )
	elseif CostSum>currEnergyAmount then
		--体力不足
		--XCLOG( "Enter OnConfirmSaodangButtonPressed not enough energy")
		if HasEnergyPotion()==true then
			GoToUseEnergyPotion()
		else
			if IsYNPlatformChannel() or CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
				ShowFloatMessage( GetMultiLang("ml_SelectBattleWindow&&not_enough_energy" ), 1 )
			else
				GoToBuyEnergy()
			end
			-- GoToBuyEnergy()
		end
	elseif #UserCardTable >= GetCardCapacity() then
		--卡片超上限
		--XCLOG( "Enter OnConfirmSaodangButtonPressed not enough CardCapacity - #UserCardTable:" .. tostring(#UserCardTable) .. " GetCardCapacity:" .. tostring(GetCardCapacity()))
        HintForOverCard()
    elseif GetCanPushNum() <= 0 then
    	--物品背包超上限
		--XCLOG( "Enter OnConfirmSaodangButtonPressed bag full GetCanPushNum:" .. tostring(GetCanPushNum()))
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&bag_full_tip"),nil,nil, GoToBagWindow,nil,false )
	else
		--XCLOG("RequestSaodang...")
		RequestSaodang()
	end
end

function OnCoinLackMessageConfirmCallback()
	--XCLOG( "Enter OnCoinLackMessageConfirmCallback")
	local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
    
end

function RequestSaodang()
	--XCLOG( "Enter RequestSaodang")
    sendEvent(EVENT_GET_CARD_LIST_NOW, nil, "EndBattleWindow")
    sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer", true )
    SaodangCoinCost = CurBuyNum * SaodangPerCost
    if SaodangFreeTimesLeft>0 then
    	SaodangCoinCost = 0
    end
    
    sendEvent(EVENT_GET_CARD_LIST_NOW, nil, "EndBattleWindow")

	local DataTable = {}
    DataTable[1] = "Battle.batchMissionBattle"
    DataTable[2] = {CurrentTaskId,CurBuyNum,SaodangCoinCost}
    paraTableJsonStr = json4lua_encode( DataTable )
    --XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestSaodangComplete", 1)
end

function OnRequestSaodangComplete( event, is )	
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	--XCLOG( "Saodang Callback Info is " .. dataStr )
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	
	--打开战斗结算面板
	
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( CurrentTaskId )
    bos:writeUTF8( dataStr )
    bos:writeInt( CurBuyNum )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ON_SAODANG_COMPLETE, bis, "EndBattleWindow", true)
	
	OpenWindow( "EndBattleWindow", true, false )
	
	--减去免费次数
	if SaodangFreeTimesLeft>0 then
		local newBatchTimes = SaodangUsedTimes( ) + CurBuyNum
		DataCenterUpdateUserArchiveObject( "UserArchive&&daily_count&&batchBattleCount", json4lua_encode( newBatchTimes ) )
	end
	
end

function TotalSaodangFreeTimes()
	local totalTimes = 0
	local currVIPLevel = PlayerVIPLevel()
	if currVIPLevel>0 then
		local json = DataCenterGetUserArchiveObjectString("user_vip&&" .. currVIPLevel .. "&&saodangFreeTimes")
		if json~=nil then
			totalTimes = json4lua_decode( json )
		end
	end
	return tonumber(totalTimes)
end

function SaodangUsedTimes( )
	local usedTimes = 0
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&daily_count&&batchBattleCount")
	if json~=nil then
		usedTimes = json4lua_decode( json )
	end
	return usedTimes
end

function PlayerVIPLevel()
	--计算当前的VIP等级
	json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
	local vipPoint = json4lua_decode( json )
	local currVIPLevel = DataCenterVipExp2Level(vipPoint)
	return currVIPLevel
end

-- *************************************************
-- 名将楼的一键扫荡功能 HeroSaodang
-- *************************************************
LOCAL_EVENT_HERO_SAODANG_PAGE_CHANGED = 1
function CheckHeroSaodangButtonVisible()
	--判断是不是名将楼
	if tonumber(CurrentChapterId)~=4003 then
		HeroSaodangView:setHide( true )
		return
	end
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	level = json4lua_decode(json)
	--是否有打过的关卡
	local taskCount = 0
	for key,value in pairs(MissionXMLInfos) do
		taskCount = taskCount + 1
		if taskCount>1 then
			HeroSaodangView:setHide( false )
			--判断VIP等级是否足够
			local currVIPLevel = PlayerVIPLevel()
			--XCLOG( "CheckHeroSaodangButtonVisible currVIPLevel : " .. currVIPLevel)
			local json = DataCenterGetUserArchiveObjectString("global_setting&&requireVipBatchActivityMission")
			local tmpInfo = json4lua_decode( json )
			local vipLevelRequired = tmpInfo.value
			--XCLOG( "CheckHeroSaodangButtonVisible vipLevelRequired : " .. vipLevelRequired )
			local FameCommandSaoDangLevel = GetDataFromDataCenterByKey("global_setting&&PVEBattleSaodangRequiredLevel")
			-- --XCLOG("OK SHOW requireLevelBatchActivityMission " .. json4lua_encode(FameCommandSaoDangLevel))
			if FameCommandSaoDangLevel == nil then
				FameCommandSaoDangLevel = 999
			else
				FameCommandSaoDangLevel = FameCommandSaoDangLevel.value
			end
			
			
			if currVIPLevel>=vipLevelRequired or level >= FameCommandSaoDangLevel then
				HeroSaodangButton:setHide(false)
				MainWindow_RightPart_SaodangView:enableBrightnessDecay(1)
				HeroSaodangVIPLockButton:setHide(true)
			else
				HeroSaodangButton:setHide(false)
				MainWindow_RightPart_SaodangView:enableBrightnessDecay(0.4)
				-- HeroSaodangVIPLockButton:setHide(false)
				HeroSaodangVIPLockButton:setHide(true)
			end
			return
		end
	end
	
	HeroSaodangView:setHide( true )
end

function HeroSaodangInitialization()
	HeroSaodangView = MainWindow_RightPart_SaodangView
	HeroSaodangButton = MainWindow_RightPart_SaodangView_SaodangButton
	HeroSaodangVIPLockButton = MainWindow_RightPart_SaodangView_SaodangVIPLockButton
	HeroSaodangPanel = MainWindow_HeroSaodangPanel
	HeroSaodangTitle = MainWindow_HeroSaodangPanel_Title
	HeroSaodangDescription = MainWindow_HeroSaodangPanel_Description
	HeroSaodangConfirmButtonContaiener = MainWindow_HeroSaodangPanel_ConfirmButtonContainer
	HeroSaodangConfirmButton = MainWindow_HeroSaodangPanel_ConfirmButtonContainer_ConfirmButton
	HeroSaodangPageContainer = MainWindow_HeroSaodangPanel_PageViewContainer
	
	HeroSaodangPageView = AddPagesView( HeroSaodangPageContainer, "HeroSaodangPageView", 0, 0, 528, 321, false, false, kPagesViewLayoutFlat)
	HeroSaodangPageView:setPageFlipEventID( LOCAL_EVENT_HERO_SAODANG_PAGE_CHANGED )
	HeroSaodangPageView:setPageIndicatorImg("png/ui/icons/page_view_mark_light.png", "png/ui/icons/page_view_mark_dark.png") 
	HeroSaodangPageView:setPageIndicatorPosition( 0 , 5, 5)
	
	--初始化左右滑动按钮
	SaodangScrollUpButton = MainWindow_HeroSaodangPanel_SaodangScrollUpButton
    SaodangScrollDownButton = MainWindow_HeroSaodangPanel_SaodangScrollDownButton
    SaodangScrollUpBtnTable = {MainWindow_HeroSaodangPanel_SaodangScrollUpButton_UpButton1, MainWindow_HeroSaodangPanel_SaodangScrollUpButton_UpButton2, MainWindow_HeroSaodangPanel_SaodangScrollUpButton_UpButton3}
    SaodangScrollDownBtnTable = {MainWindow_HeroSaodangPanel_SaodangScrollDownButton_DownButton1,MainWindow_HeroSaodangPanel_SaodangScrollDownButton_DownButton2,MainWindow_HeroSaodangPanel_SaodangScrollDownButton_DownButton3}
    
    AddButtonView( SaodangScrollUpButton, "SaodangScrollUp", 0, 0, 46, 45, "OnSaodangScrollUpClicked", "", 10, "", false)
    AddButtonView( SaodangScrollDownButton, "SaodangScrollDown", 0, 0, 46, 45, "OnSaodangScrollDownClicked", "", 10, "", false)
    InitSaodangScrollButtonTimer()
end

--左右滑动和左右箭头相关逻辑
function InitSaodangScrollButtonTimer()
    ButtonTimerFlag = 1
    SaodangTimerFlag = 1
    onSaodangButtonTimerCallBack()
    
    if SaodangButtonTimer == nil then
    	SaodangButtonTimer = thisGroup:StoneTimerRegisterCallBack("onSaodangButtonTimerCallBack", 0.5, true)
		StoneTimerEnableTimer(SaodangButtonTimer)
    end
end

function onSaodangButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == SaodangTimerFlag then
            SaodangScrollUpBtnTable[i]:setHide(false)
            SaodangScrollDownBtnTable[i]:setHide(false)
        else
            SaodangScrollUpBtnTable[i]:setHide(true)
            SaodangScrollDownBtnTable[i]:setHide(true)
        end
    end
    if SaodangTimerFlag >= 3 then
        SaodangTimerFlag = 0
    end
    SaodangTimerFlag = SaodangTimerFlag + 1
end 

function OnSaodangScrollUpClicked( self )
	HeroSaodangPageView:gotoPrevPage()
end

function OnSaodangScrollDownClicked( self )
	HeroSaodangPageView:gotoNextPage()
end

function OnHeroSaodangButtonPressed( self )
	--XCLOG("Enter OnHeroSaodangButtonPressed")
	--判断是否是VIP4
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	level = json4lua_decode(json)

	local currVIPLevel = PlayerVIPLevel()

	local json = DataCenterGetUserArchiveObjectString("global_setting&&requireVipBatchActivityMission")
	local tmpInfo = json4lua_decode( json )
	local vipLevelRequired = tmpInfo.value
	local FameCommandSaoDangLevel = GetDataFromDataCenterByKey("global_setting&&PVEBattleSaodangRequiredLevel")
	if FameCommandSaoDangLevel == nil then
		FameCommandSaoDangLevel = 999
	else
		FameCommandSaoDangLevel = FameCommandSaoDangLevel.value
	end
	
	-- FameCommandSaoDangLevel = 55
	if currVIPLevel >= vipLevelRequired or level >= FameCommandSaoDangLevel then
		ShowHeroSaodangPanel()
	else
		if FameCommandSaoDangLevel == 999 then
			local contentInfo = GetMultiLang2("ml_GeneralLang&&vip4_lack_of_saodang_go_to_buy", 1, vipLevelRequired)
			ShowMessage( MainWindow, "vipLock", nil, contentInfo, nil, nil, VIPLockMessageConfirmCallback, nil, needCancleBtn)
		else
			local contentInfo = GetMultiLang2( "ml_GeneralLang&&vip_lack_of_saodang_go_to_buy", 2, vipLevelRequired, FameCommandSaoDangLevel )
			ShowMessage( MainWindow, "vipLock", nil, contentInfo, nil, nil, VIPLockMessageConfirmCallback, nil, needCancleBtn)
		end
		
	end
end

function ShowHeroSaodangPanel()
	--XCLOG("Enter ShowHeroSaodangPanel")
	HeroSaodangPanel:setHide( false )
	BuildHeroSaodangData()
	AddHeroSaodangPages()
	InitHeroSaodangStutases()
	
	local ids = CanHeroSaodangTaskIds()
	local totalStr = nil
	if #ids<=0 then
		--今天所有关卡已经扫荡完
		local totalStr = GetMultiLang("ml_SelectBattleWindow&&all_hero_taks_saodang_times_used" )
		HeroSaodangDescription:rtClear()
		HeroSaodangDescription:rtAppendText( totalStr, "Default-20", 20, FONT_COLOR_TOOTH_WHITE)
		local totalTextLength = getStringWidth("Default-20", 20, totalStr)
		local containerWidth = HeroSaodangPanel:getWidth()
		--XCLOG( "ShowHeroSaodangPanel totalTextLength : " .. totalTextLength )
		--XCLOG( "ShowHeroSaodangPanel containerWidth : " .. containerWidth )
		HeroSaodangDescription:setX( (containerWidth-totalTextLength)/2 )
		
		HeroSaodangConfirmButtonContaiener:enableBrightnessDecay(0.4)
		HeroSaodangConfirmButtonContaiener:setTouchEnable(0)
	else
		HeroSaodangConfirmButtonContaiener:enableBrightnessDecay(1)
		HeroSaodangConfirmButtonContaiener:setTouchEnable(1)
	end
	ShowMask()
	CheckHeroSaodangScrollButtonVisible()
	
end

SelectedHeroSaodangMissionIndexs = {}
function InitHeroSaodangStutases()
	SelectedHeroSaodangMissionIndexs = nil
	SelectedHeroSaodangMissionIndexs = {}
	SelectedHeroSaodangMissionAmount = 0
	local tmpMissionInfo = nil
	local length = #HeroSaodangTaskInfos
	for i=1, length do
		tmpMissionInfo = HeroSaodangTaskInfos[i]
		--XCLOG("InitHeroSaodangStutases :"..tostring(tmpMissionInfo.timesLeft))
		if tmpMissionInfo.timesLeft>0 then
			--此处加判断是否可以选择
			if i <= SaoDangMaxFloor then
				UpdateHeroSaodangItemStatus( i, true )
			else
				UpdateHeroSaodangItemStatus( i, true, false)
			end
		else
			UpdateHeroSaodangItemStatus( i )
		end
	end
	if HeroSaodangTaskInfos[length].starGot<=0 then
		--XCLOG("最后一个")
		UpdateHeroSaodangItemStatus( length )		--刷新最后一个
	end
	
	UpdateHeroSaodangDescription()
end

function CloseHeroSaodangPanel()
	--XCLOG("Enter CloseHeroSaodangPanel")
	HeroSaodangPanel:setHide( true )
	HeroSaodangPageView:deleteAllPages()
	HideMask()
end

--**************************
--新增 判断当前已攻打过的层是否可以扫荡
function GetSaodangMaxFloor(currentFloor)
	--XCLOG("GetSaodangMaxFloor")
	local diff = nil
	if IsYN3PlatformChannel() == true then
		diff = GetDataFromDataCenterByKey("mission_activity_batch&&".. currentFloor .."&&diff")
	end
	if diff == nil then
		SaoDangMaxFloor =  currentFloor
	else
		if currentFloor <= diff then
			SaoDangMaxFloor = currentFloor
		else
			SaoDangMaxFloor = currentFloor - diff
		end
	end 
end 
--**************************

HeroSaodangTaskInfos = {}
function BuildHeroSaodangData()
	--XCLOG( "Enter BuildHeroSaodangData" )
	HeroSaodangTaskInfos = nil
	HeroSaodangTaskInfos = {}
	SelectedHeroSaodangMissionIds = nil
	SelectedHeroSaodangMissionIds = {}
	--XCLOG("BuildHeroSaodangData :"..tostring(json4lua_encode(MissionXMLInfos)))
	local tmpInfo = nil
	local canSaoDangCount = 0
	for key, value in pairs(MissionXMLInfos) do
		tmpAttackTimesLeft = TaskAttackTimesLeft( value.id )
		--XCLOG( "mission id : " .. value.id )
		--XCLOG( "tmpAttackTimesLeft : " .. tmpAttackTimesLeft )
		tmpStarGotJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. value.id .. "&&starLv" )
		--XCLOG("tmpStarGotJson :"..tostring(tmpStarGotJson))
		tmpStarGot = 0
		if tmpStarGotJson~=nil then
			--XCLOG( "tmpStarGotJson : " .. tmpStarGotJson)
			tmpStarGot = json4lua_decode( tmpStarGotJson )
			tmpStarGot = tonumber(tmpStarGot)
			--XCLOG( "tmpStarGot : " .. tmpStarGot)
		end
		
		tmpInfo = {}
		tmpInfo = value
		tmpInfo.id = value.id
		tmpInfo.timesLeft = tmpAttackTimesLeft
		tmpInfo.starGot = tmpStarGot
		if tmpStarGot > 0 then
		    canSaoDangCount = canSaoDangCount + 1
		end
		table.insert( HeroSaodangTaskInfos, tmpInfo )
	end
	local length = #HeroSaodangTaskInfos
	if length == canSaoDangCount then
		GetSaodangMaxFloor(length)
	else
		GetSaodangMaxFloor(length-1)
	end
	--XCLOG("HeroSaodangTaskInfos :"..tostring(json4lua_encode(HeroSaodangTaskInfos)))
	local sortFunc = function(a,b) return tonumber(a.id)<tonumber(b.id) end
	table.sort( HeroSaodangTaskInfos, sortFunc )
end


HeroSaodangPageIndexs = {}
MaxHeroSaodangPageIndex = 1
function AddHeroSaodangPages()
	--XCLOG( "Enter AddHeroSaodangPages " )
	HeroSaodangPageIndexs = nil
	HeroSaodangPageIndexs = {}
	HeroSaodangStatusContainers = nil
	HeroSaodangStatusContainers = {}
	
	local countPerPage = 10
	local totalItemCount = #HeroSaodangTaskInfos
	local pageCount = 1
	if totalItemCount%countPerPage~=0 then
		pageCount = int(totalItemCount/10) + 1
	else
		pageCount = int(totalItemCount/10)
	end
	local tmpPageId = nil
	local tmpPageView = nil
	for i=1, pageCount do
		tmpPageId = HeroSaodangPageView:addPage( i, 528, 321 )
		tmpPageView = HeroSaodangPageView:getPageView( tmpPageId )
		-- tmpPageView:setNeedClip(true)
		AddOneHeroSaodangPage( tmpPageView, i )
		HeroSaodangPageIndexs[tmpPageId] = i
		if i==1 then
			UpdateHeroSaodangTitle( tmpPageId )
			CurrengHeroSaodangPageId = tmpPageId
		end
	end
	MaxHeroSaodangPageIndex = pageCount
end

function AddOneHeroSaodangPage( pageView, pageIndex )
	--XCLOG( "Enter AddOneHeroSaodangPage " )
	--添加背景
	AddImageView(pageView , "background", 0, 0, 528, 321, false, false, false, "png/ui/windows/SelectBattleWindow/hero_saodang_page_background.png", false)
	local countPerLine = 5
	local countPerPage = 10
	
	local startX = 0
	local offsetX = startX
	local offsetY = 0
	local gapX = 0
	local gapY = 21
	local itemWidth = 105
	local itemHeight = 145
	local itemIndex = 1
	local lineCount = countPerPage/countPerLine

	for i=1, lineCount do
		for m=1, countPerLine do
			itemIndex = ( pageIndex-1 )*countPerPage + countPerLine*(i-1) + m
			AddItemToHeroSaodangPage( pageView , itemIndex , offsetX, offsetY,itemWidth, itemHeight )
			offsetX = offsetX + itemWidth + gapX
		end
		offsetX = startX
		offsetY = offsetY + itemHeight + gapY
	end
end

HeroSaodangItemBaseViews = {}
function AddItemToHeroSaodangPage( containter, itemIndex , offsetX, offsetY,itemWidth, itemHeight )
	--XCLOG( "Enter AddItemToHeroSaodangPage itemIndex : " .. itemIndex )
	local missionInfo = HeroSaodangTaskInfos[itemIndex]
	local baseView = AddView( containter, tostring(itemIndex) , offsetX, offsetY, itemWidth, itemHeight, false, false )
	if missionInfo~=nil then
		AddHeaderToHeroSaodangItem( baseView, itemIndex )
		AddTaskTitleToHeroSaodangItem( baseView, itemIndex )
		AddStarsToHeroSaodangItem( baseView, itemIndex )
		AddStatusContainerToHeroSaodangItem( baseView, itemIndex )
	else
		AddEmptyItemToHeroSaodangPage( baseView, itemIndex )
	end
	
	local tmpButton = AddButtonView( baseView, "button", 0, 0, itemWidth, itemHeight, "OnHeroSaodangItemPressed" )
	tmpButton:setDefaultClick(false)
	HeroSaodangItemBaseViews[itemIndex] = baseView
end

--添加空的一键扫荡 item
function AddEmptyItemToHeroSaodangPage( container, itemIndex )
	--XCLOG( "Enter AddEmptyItemToHeroSaodangPage itemIndex : " .. itemIndex )
	local offsetX = 35
	local offsetY = 20
	local imageWidth = 38
	local imageHeight = 55
	AddImageView( container , "header", offsetX, offsetY, imageWidth, imageHeight, false, false, false, "png/ui/icons/icon_question_mark.png")
	imageWidth = 65
	imageHeight = 65
	offsetX = ( 105 - imageWidth) / 2
	offsetY = 85
	AddImageView( container, "statusImage" , offsetX, offsetY, imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/icon_saodang_disable.png")
end

--刷新一键扫荡 item 
function UpdateHeroSaodangItem( itemIndex )
	--XCLOG( "Enter UpdateHeroSaodangItem itemIndex : " .. itemIndex )
	local baseView = HeroSaodangItemBaseViews[itemIndex] 
	if baseView~=nil then
		local missionInfo = HeroSaodangTaskInfos[itemIndex]
		baseView:deleteAllSubView()
		if missionInfo~=nil then
			AddHeaderToHeroSaodangItem( baseView, itemIndex )
			AddTaskTitleToHeroSaodangItem( baseView, itemIndex )
			AddStarsToHeroSaodangItem( baseView, itemIndex )
			AddStatusContainerToHeroSaodangItem( baseView, itemIndex )
		else
			AddEmptyItemToHeroSaodangPage( baseView, itemIndex )
		end
	end
end

--添加一键扫荡 item 头像
function AddHeaderToHeroSaodangItem( containter, itemIndex )
	--XCLOG( "Enter AddHeaderToHeroSaodangItem itemIndex : " .. itemIndex )
	local offsetX = 22
	local offsetY = 18
	local imageWidth = 63
	local imageHeight = 63
	
	--获取头像地址
	local missionInfo = HeroSaodangTaskInfos[itemIndex]
	local headerHeroId = missionInfo.bossId
	--XCLOG("AddTaskHeader headerHeroId : " .. headerHeroId)
	if headerHeroId=="" then
		return
	end
	local key = "card_base&&" .. headerHeroId .. "&&resID"
	--XCLOG( "AddTaskHeader key : " .. key )
	local json = DataCenterGetUserArchiveObjectString( key );
	--XCLOG( "AddTaskHeader " .. headerHeroId .. " json : " .. json )
	local resID = nil
	if json~=nil  and json~="" then
		resID = json4lua_decode( json )
	end
	local heroImageSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "5.png"
	
	AddImageView( containter , "header", offsetX, offsetY, imageWidth, imageHeight, false, false, false, heroImageSrc)
end

--添加一键扫荡 item 标题
function AddTaskTitleToHeroSaodangItem( containter, itemIndex )
	--XCLOG( "Enter AddTaskTitleToHeroSaodangItem itemIndex : " .. itemIndex )
	local offsetX = 5
	local offsetY = 6
	local labelWidth = 40
	local labelHeight = 20
	AddLabelView( containter, "title", offsetX, offsetY, labelWidth, labelHeight, AlignLeft, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, tostring(itemIndex) )
end

--添加一键扫荡 item 星级
function AddStarsToHeroSaodangItem( containter, itemIndex )
	--XCLOG( "Enter AddStarsToHeroSaodangItem itemIndex : " .. itemIndex )
	local starOffsetX = 85
	local starOffsetY = 8
	local gapY = 1
	local starWidth = 19
	local starHeight = 22
	local missionInfo = HeroSaodangTaskInfos[itemIndex]
	local starGot = missionInfo.starGot
	for i=1, starGot do
		--XCLOG( "starOffsetX : " .. starOffsetX)
		AddImageView(containter, "star" .. i, starOffsetX, starOffsetY, starWidth, starHeight, false, false, false, "png/ui/windows/SelectBattleWindow/task_star_small_light.png")
		starOffsetY = starOffsetY + starHeight + gapY
	end
	
	for i=starGot+1, 3 do
		AddImageView( containter, "star" .. i, starOffsetX, starOffsetY, starWidth, starHeight, false, false, false, "png/ui/windows/SelectBattleWindow/task_star_small_dark.png")
		starOffsetY = starOffsetY + starHeight + gapY
	end

end	

HeroSaodangStatusContainers = {}
--添加一键扫荡item状态的containter
function AddStatusContainerToHeroSaodangItem( containter, itemIndex )
	--XCLOG( "Enter AddStatusContainerToHeroSaodangItem itemIndex : " .. itemIndex )
	local offsetX = 0
	local offsetY = 75
	local width = 105
	local height = 70
	local statusContainer = AddView( containter, "statusContainer" .. itemIndex , offsetX, offsetY, width, height, false, false )
	HeroSaodangStatusContainers[itemIndex] = statusContainer
end

--刷新一键扫荡item状态
SelectedHeroSaodangMissionAmount = 0
function UpdateHeroSaodangItemStatus( itemIndex, setToSelected, isCanSaodang )
	--XCLOG( "Enter UpdateHeroSaodangItemStatus itemIndex : " .. itemIndex )
	HeroSaodangStatusContainers[itemIndex]:deleteAllSubView()
	local missionInfo = HeroSaodangTaskInfos[itemIndex]
	local container = HeroSaodangStatusContainers[itemIndex]
	local containerWidth = container:getWidth()
	local containerHeight = container:getHeight()
	local imageWidth = 0
	local imageHeight = 0
	local offsetX = 0
	local offsetY = 0
	local imageSrc = nil
	
	--XCLOG( "UpdateHeroSaodangItemStatus starGot : " .. missionInfo.starGot)
	if missionInfo.starGot<=0 or isCanSaodang == false then
		imageWidth = 65
		imageHeight = 65
		offsetX = ( containerWidth - imageWidth) / 2
		offsetY = ( containerHeight - imageHeight ) / 2
		AddImageView( container, "statusImage" , offsetX+5, offsetY+10, imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/icon_saodang_disable.png")
	elseif missionInfo.timesLeft<=0 then
		--XCLOG( "task Attacked : " .. missionInfo.id )
		--今天已经打过
		imageWidth = 80
		imageHeight = 73
		offsetX = ( containerWidth - imageWidth) / 2
		offsetY = ( containerHeight - imageHeight ) / 2
		AddImageView( container, "statusImage" , offsetX+5, offsetY+12, imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/word_jinriyisaodang_small.png")
	elseif setToSelected==true then
		--设置为选中状态
--		if SelectedHeroSaodangMissionAmount>=10 then
--			ShowFloatMessage( "每次最多扫荡10关", 1 )
--			return
--		end
		imageWidth = 69
		imageHeight = 69
		offsetX = ( containerWidth - imageWidth) / 2
		offsetY = ( containerHeight - imageHeight ) / 2
		AddImageView( container, "statusImage" , offsetX+2, offsetY+10, imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/saodang_slide_item.png")
		SelectedHeroSaodangMissionIndexs[itemIndex] = 1
--		SelectedHeroSaodangMissionAmount = SelectedHeroSaodangMissionAmount + 1
	elseif setToSelected~=nil then
		--XCLOG( "setToSelected false")
		SelectedHeroSaodangMissionIndexs[itemIndex] = nil
		imageWidth = 55
		imageHeight = 55
		offsetX = ( containerWidth - imageWidth) / 2
		offsetY = ( containerHeight - imageHeight ) / 2
		AddImageView( container, "statusImage" , offsetX+2, offsetY+10, imageWidth, imageHeight, false, false, false, "png/ui/windows/SelectBattleWindow/icon_saodang_disable.png")
--		SelectedHeroSaodangMissionAmount = SelectedHeroSaodangMissionAmount -1 
	end
end

--点击一键扫荡 item 时的事件处理
function OnHeroSaodangItemPressed( self )
	--XCLOG( "Enter OnHeroSaodangItemPressed" )
	local parent = self:getSuper()
	local index = tonumber( parent:getTag() )
	local missionInfo = HeroSaodangTaskInfos[index]
	
	if missionInfo==nil or missionInfo.starGot<=0 then
		ShowFloatMessage( GetMultiLang( "ml_SelectBattleWindow&&cannot_saodang_by_mission_not_complete"), 1 )
		return
	end
	
	if missionInfo.timesLeft<=0 then
		ShowFloatMessage( GetMultiLang( "ml_SelectBattleWindow&&cannot_saodang_by_times_used"), 1 )
		return
	end

	if index > SaoDangMaxFloor then
		ShowFloatMessage( GetMultiLang( "ml_SelectBattleWindow&&manual_saodang_message"), 1 )
		return
	end 
	
	if SelectedHeroSaodangMissionIndexs[index]==nil then
		UpdateHeroSaodangItemStatus( index, true )
	else
		UpdateHeroSaodangItemStatus( index, false )
	end
	UpdateHeroSaodangDescription()
end

function UpdateHeroSaodangTitle( pageId )
	local pageIndex = HeroSaodangPageIndexs[pageId]
	local itemIndexStart = 10 * (pageIndex-1) + 1
	local itemIndexEnd = 10 * (pageIndex-1) + 10
	HeroSaodangTitle:setText( GetMultiLang2("ml_SelectBattleWindow&&hero_saodang_title", 1, itemIndexStart .. "-" .. itemIndexEnd ) )
--	for i=1, pageLength do
--		if tostring(HeroSaodangPageIndexs[i])==tostring(pageId) then
--			local itemIndexStart = 10 * (i-1) + 1
--			local itemIndexEnd = 10 * (i-1) + 10
--			HeroSaodangTitle:setText( GetMultiLang2("ml_SelectBattleWindow&&hero_saodang_title", 1, itemIndexStart .. "-" .. itemIndexEnd ) )
--		end
--	end
end

function UpdateHeroSaodangDescription()
	--XCLOG( "Enter UpdateHeroSaodangDescription" )
	local length = #HeroSaodangTaskInfos
	local selectedMissionLength = 0
	local currPageSelectedIds = GetCurrentPageSelectedIds()
	
	local selectedIdsLength = #currPageSelectedIds
	local totalEnergy = HeroSaodangTaskInfos[1].energy*selectedIdsLength
--	HeroSaodangDescription:setText( GetMultiLang2("ml_SelectBattleWindow&&energy_cost_long" , 1, HeroSaodangTaskInfos[1].energy*selectedIdsLength) )
	
	local totalStr1 = GetMultiLang("ml_SelectBattleWindow&&energy_cost_long" )
	local totalStr2 = tostring(totalEnergy)
	HeroSaodangDescription:rtClear()
	HeroSaodangDescription:rtAppendText( totalStr1, "Default-20", 20, FONT_COLOR_TOOTH_WHITE)
	HeroSaodangDescription:rtAppendText( totalStr2, "Default-30", 30, FONT_COLOR_WHITE)
	local totalTextLength = getStringWidth("Default-20", 20, totalStr1) + getStringWidth("Default-30", 30, totalStr2)
	local containerWidth = HeroSaodangPanel:getWidth()
	HeroSaodangDescription:setX( (containerWidth-totalTextLength)/2 )
end

function GetCurrentPageSelectedIds( pageId )
	if pageId==nil then
		pageId = CurrengHeroSaodangPageId
	end 
	local pageIndex = HeroSaodangPageIndexs[pageId]
	local itemIndexStart = 10 * (pageIndex-1) + 1
	local itemIndexEnd = 10 * (pageIndex-1) + 10
	
	local selectedIds = {}
	for i=itemIndexStart, itemIndexEnd do
		if SelectedHeroSaodangMissionIndexs[i]~=nil then
			table.insert( selectedIds, HeroSaodangTaskInfos[i].id )
		end
	end
	
	return selectedIds
end

function OnConfirmHeroSaodangButton( self )
	local currPageSelectedIds = GetCurrentPageSelectedIds()
	local selectedIdsLength = #currPageSelectedIds
	if selectedIdsLength<=0 then
		ShowFloatMessage( GetMultiLang("ml_SelectBattleWindow&&no_task_selected"), 1 )
		return
	end
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy" );
	local currEnergyAmount = json4lua_decode( json )
	
	local energyCostSum = selectedIdsLength * HeroSaodangTaskInfos[1].energy
	ConfigUserCardInfo()
	if energyCostSum>currEnergyAmount then
		--体力不足
		if HasEnergyPotion()==true then
			GoToUseEnergyPotion()
		else
			if IsYNPlatformChannel() or CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR then
				ShowFloatMessage( GetMultiLang("ml_SelectBattleWindow&&not_enough_energy" ), 1 )
			else
				GoToBuyEnergy()
			end
		end
	elseif #UserCardTable >= GetCardCapacity() then
		--卡片超上限
        HintForOverCard()
    elseif GetCanPushNum() <= 0 then
    	--物品背包超上限
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SelectBattleWindow&&bag_full_tip"),nil,nil, GoToBagWindow,nil,false )
	else
		RequestHeroSaodang()
	end
end

function RequestHeroSaodang()
    sendEvent(EVENT_GET_CARD_LIST_NOW, nil, "EndBattleWindow")
    sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer", true )
    RequestSaodangIds = GetCurrentPageSelectedIds()
    
	local DataTable = {}
    DataTable[1] = "Battle.batchActivityMisstionBattle"
    DataTable[2] = {RequestSaodangIds}
    paraTableJsonStr = json4lua_encode( DataTable )
    --XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestHeroSaodangComplete", 1)
end

function OnRequestHeroSaodangComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	
	--打开战斗结算面板
	--XCLOG( "Saodang Callback Info is " .. dataStr )
	local json = json4lua_encode( RequestSaodangIds )
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( json )
    bos:writeUTF8( dataStr )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ON_MINGJIANG_SAODANG_COMPLETE, bis, "EndBattleWindow", true)
	
	OpenWindow( "EndBattleWindow", true, false )
	
	--关闭一键扫荡面板
	CloseHeroSaodangPanel()
end

--检查一键扫荡左右滑动按钮是否该显示出来
function CheckHeroSaodangScrollButtonVisible()
	local currPageIndex = HeroSaodangPageIndexs[CurrengHeroSaodangPageId]
	if currPageIndex>1 and currPageIndex<MaxHeroSaodangPageIndex then
		SaodangScrollUpButton:setHide( false )
		SaodangScrollDownButton:setHide( false )
	elseif currPageIndex<=1 then
		SaodangScrollUpButton:setHide( true )
		SaodangScrollDownButton:setHide( false )
	elseif currPageIndex>=MaxHeroSaodangPageIndex then
		SaodangScrollUpButton:setHide( false )
		SaodangScrollDownButton:setHide( true )
	end
end

--更新获得的星级
function UpdateHeroSaodangItemStars( itemIndex )

end

--建立能够一键扫荡的关卡:去掉已经打过的，去掉还未打过的
function CanHeroSaodangTaskIds()
	--XCLOG( "Enter CanHeroSaodangTaskIds")
	local canSaodangMissionIds = nil
	canSaodangMissionIds = {}
	
	local tmpAttackTimesLeft = nil
	local tmpStarGot = nil
	local tmpStarGotJson = nil
	for key, value in pairs(MissionXMLInfos) do
		tmpAttackTimesLeft = TaskAttackTimesLeft( value.id )
		tmpStarGotJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&data&&" .. value.id .. "&&starLv" )
		tmpStarGot = 0
		if tmpStarGotJson~=nil then
			--XCLOG( "tmpStarGotJson : " .. tmpStarGotJson)
			tmpStarGot = json4lua_decode( tmpStarGotJson )
			tmpStarGot = tonumber(tmpStarGot)
			--XCLOG( "tmpStarGot : " .. tmpStarGot)
		end
		
		if tmpAttackTimesLeft>0 and tmpStarGot>0 then
			table.insert( canSaodangMissionIds, value.id )
		end
	end
	local sortFunc = function(a,b) return a<b end
	table.sort( canSaodangMissionIds, sortFunc )
	
	return canSaodangMissionIds
end

function TaskAttackTimesLeft( taskId )
	--XCLOG( "Enter IsTaskAttackedToday")
	--XCLOG( "taskId : " .. taskId )
	local allBattleTimes = AllBattleTimes( taskId )
	local battleAttackedTimes = BattleAttackedTimes( taskId )
	local buyedTimes = MissionBuyedTimes( taskId )
	--XCLOG( "allBattleTimes : " .. allBattleTimes )
	--XCLOG( "battleAttackedTimes : " .. battleAttackedTimes )
	--XCLOG( "buyedTimes : " .. buyedTimes )
	return ( allBattleTimes+buyedTimes-battleAttackedTimes )
end



function GoToUseEnergyPotion()
	ShowMessage(MainWindow, "useEnergy", nil, GetMultiLang( "ml_SelectBattleWindow&&go_to_use_energy_potion_content"), GetMultiLang( "ml_GeneralLang&&ok"),GetMultiLang( "ml_GeneralLang&&cancle"), GoToUserEnergyPotionWindowCallback )
end


-- *************************************************
-- 购买关卡次数
-- *************************************************
function BuyTimesInitialization()
	BuyTimesPanel = MainWindow_BuyTimesPanel
	SaodangButton = MainWindow_BuyTimesPanel_SaodangButton
    BuyTimesSlideItem = MainWindow_BuyTimesPanel_SlideItem
    BuyTimesSlideStripC = MainWindow_BuyTimesPanel_SlideStripC
	BuyTimesSlideItemW = 60
    BuyTimesSlideItemX = SlideItem:getX()
    
	BuyTimesSlideStripMinX = BuyTimesSlideStripC:getX()
	--XCLOG( "SlideStripMinXBuyTimes : " .. BuyTimesSlideStripMinX)
	BuyTimesSlideStripMaxX = BuyTimesSlideStripC:getX() + BuyTimesSlideStripC:getWidth() - BuyTimesSlideItemW
	--XCLOG( "SlideStripMaxXBuyTimes : " .. BuyTimesSlideStripMaxX )
    BuyTimesSlideStripTotalLen = BuyTimesSlideStripMaxX - BuyTimesSlideStripMinX

    BuyTimesSlideStripCX = BuyTimesSlideStripC:getX()
    SlideStripCWBuyTimes= BuyTimesSlideStripC:getWidth()
    BuyTimesSlideStripCH = BuyTimesSlideStripC:getHeight()
    BuyTimesSlideItemX = BuyTimesSlideItem:getX()

    BuyTimesBuyNum = MainWindow_BuyTimesPanel_BuyNum
    BuyTimesYuanbaoCount = MainWindow_BuyTimesPanel_ConfirmButtonPayView_YuanbaoCount

end

function OnBuyTaskTimesButtonPressed( self )
	--XCLOG( "Enter OnBuyTaskTimesButtonPressed")
	--获取要扫荡的关卡id
	local parent = self:getSuper()
	--XCLOG( "OnBuyTimesButtonPressed parent tag : " .. parent:getTag() )
	local grandParent = parent:getSuper()
	--XCLOG( "OnBuyTimesButtonPressed grandParent tag : " .. grandParent:getTag() )
	local missionId = grandParent:getTag()
	--XCLOG( "OnBuyTimesButtonPressed missionId : " .. missionId )
	CurrentTaskId = missionId
	
	local buyedTimes = MissionBuyedTimes( missionId )
	local vipPlusTimes = VipPlusTimes( missionId )
	local timesLeft = vipPlusTimes - buyedTimes
	--XCLOG( "OnBuyTaskTimesButtonPressed timesLeft : " .. timesLeft )
	ShowBuyTimesPanel( missionId, vipPlusTimes - buyedTimes )
end


function ShowBuyTimesPanel( missionId, timesLeft )
	--XCLOG( "Enter EnterSaodangMode ... timesLeft:" .. tostring(timesLeft))
	BuyTimesCurItemMaxNum = timesLeft
	MainWindow_BuyTimesPanel:setHide( false )
	--设置标题文字
	MainWindow_BuyTimesPanel_TaskName:setText( MissionXMLInfos[missionId].name )
	
	--设置描述文字
	SetBuyTimesDescriptionText( timesLeft )
	
	--每关花费
	local missionType = MissionXMLInfos[missionId].type
	if missionType==3 then
		costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyEliteMissionCost" )
	elseif missionType==4 then
		costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyActivityMissionCost" )
	elseif missionType==5 then
		costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyActivityWeeklyMissionCost" )
	elseif missionType==11 then
		costJson = DataCenterGetUserArchiveObjectString( "global_setting&&buyKyLinCountCost" )
	end
	-- --XCLOG( "costJson : " .. costJson )
	local cost = {["value"]=0}
	if costJson ~= nil then
		cost = json4lua_decode( costJson )
	end
	
	BuyTimesCost = cost.value
	
	UpdateSpeedValueBuyTimesPanel( BuyTimesSlideStripMaxX )
	ShowMask()
end

--设置今天可购买次数
function SetBuyTimesDescriptionText( timesLeft )
	local vipLevel = PlayerVIPLevel()
	local desc1 = GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_1")
	local vipLevelStr = "VIP" .. tostring(vipLevel)
	local desc2 = GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_2")
	local timesLeft = tostring(timesLeft)
	local desc3 = GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_3")
	local totalStr = desc1 .. vipLevelStr .. desc2 .. timesLeft .. desc3
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtClear()
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtAppendText( GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_1"), "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtAppendText( "VIP" .. tostring(vipLevel), "Default-24", 24, FONT_COLOR_YELLOW)
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtAppendText( GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_2"), "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtAppendText( tostring(timesLeft), "Default-24", 24, FONT_COLOR_WHITE)
	MainWindow_BuyTimesPanel_BuyTimesLeft:rtAppendText( GetMultiLang("ml_SelectBattleWindow&&buy_times_desc_3"), "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
	local totalTextLength = getStringWidth("Default-24", 24, totalStr)
	
	local containerWidth = MainWindow_BuyTimesPanel:getWidth()
	MainWindow_BuyTimesPanel_BuyTimesLeft:setX( (containerWidth-totalTextLength)/2 )
end

function CloseBuyTimesPanel()
	MainWindow_BuyTimesPanel:setHide( true )
	HideMask()
end

--VIP等级不足提示后点击确定的处理方法
function VIPLockMessageConfirmCallback()
	--XCLOG( "Enter VIPLockMessageConfirmCallback")
	--跳转到充值面板
	local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnSlideSpeedValueSliderBuyTimes(button, value, startX)
    --XCLOG("value ... " .. value)
    --XCLOG("startX ... " .. startX)
    if (startX <= BuyTimesSlideItemX-640 or startX >= (BuyTimesSlideItemX + BuyTimesSlideItemW) + 640) then
        return
    end

    local tmpValue = BuyTimesSlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
--    if (startX ~= nil) then
--        tmpValue2 = startX
--    else
        tmpValue2 = tmpValue - value
--    end

	--XCLOG( "tmpValue2 before: " .. tmpValue2 )
	--XCLOG( "OnSlideSpeedValueSlider SlideStripMinX : " .. BuyTimesSlideStripMinX)
    if tmpValue2 < BuyTimesSlideStripMinX  then
        tmpValue2 = BuyTimesSlideStripMinX 

    elseif tmpValue2 > BuyTimesSlideStripMaxX  then
        tmpValue2 = BuyTimesSlideStripMaxX 
    end
	--XCLOG( "tmpValue2 after: " .. tmpValue2 )
    UpdateSpeedValueBuyTimesPanel(tmpValue2 )
end

function UpdateSpeedValueBuyTimesPanel(value)
	--XCLOG( "ok in UpdateSpeedValueBuyTimesPanel value: " .. tostring(value) )
    BuyTimesSlideItem:setX(value)
    BuyTimesSlideStripC:setSize(value , BuyTimesSlideStripCH)

    local curW = value
	-- BuyTimesCurBuyNum = math.floor(curW / BuyTimesSlideStripTotalLen * (BuyTimesCurItemMaxNum-1))+1
	-- preventing larger than BuyTimesCurItemMaxNum
	BuyTimesCurBuyNum = math.min(math.floor(curW / BuyTimesSlideStripTotalLen * (BuyTimesCurItemMaxNum-1))+1, BuyTimesCurItemMaxNum) 

    BuyTimesBuyNum:setText(BuyTimesCurBuyNum)
    BuyTimesYuanbaoCount:setText( BuyTimesCost * BuyTimesCurBuyNum )
    BuyTimesSlideItemX = value
end

function OnBuyPlusTimeConfirmed( self )
	--XCLOG( "Enter OnConfirmSaodangButtonPressed")
	
	local cost = BuyTimesCost * BuyTimesCurBuyNum
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&coin" )
	--XCLOG( "json : " .. json )
	local myCoin = json4lua_decode( json )
	if myCoin>=cost then
		RequestBuyPlusAttackTime()
	else
		local content = GetMultiLang( "ml_GeneralLang&&coins_not_enough_go_to_recharge" )
		ShowMessage( MainWindow, "tip", nil, content, nil, nil, GoToRecharge, nil, true)
	end
end

CurrentSelectedMissionId = nil
--购买额外的次数
function RequestBuyPlusAttackTime( )
	CurrentSelectedMissionId = CurrentTaskId
	--XCLOG( "MissionId is " .. CurrentTaskId)
	local DataTable = {}
    DataTable[1] = "Battle.buyMissionCount"
    DataTable[2] = {CurrentTaskId,BuyTimesCurBuyNum}
    paraTableJsonStr = json4lua_encode( DataTable )
    --XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBuyPlusAttackTimeComplete", 1)
end

--购买额外次数的回调函数
function OnRequestBuyPlusAttackTimeComplete( event , is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	
	--XCLOG( "dataStr is " .. dataStr )
	--更新userMission的数据
	local missionInfo = json4lua_decode( dataStr )
	local newInfoJson = json4lua_encode( missionInfo.mission )
	--XCLOG( "newInfoJson is " .. newInfoJson )
	DataCenterUpdateUserArchiveObject("UserArchive&&user_mission&&data&&" .. CurrentSelectedMissionId , newInfoJson )
	
	UpdateTaskButtonStatus(  MissionXMLInfos[CurrentSelectedMissionId] )
	UpdateTimesLeftLabel( MissionXMLInfos[CurrentSelectedMissionId] )
	CloseBuyTimesPanel()
end

function ShowMask()
	MainWindow_MaskView:setHide( false )
end

function HideMask()
	MainWindow_MaskView:setHide( true )
end
-- *************************************************
-- 向导部分
-- *************************************************
GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
GuideEditEnding = false
NeedDockGuide = false

function StartGuideMode()
    GetGuideStep()
    if NeedDockGuide == true then
        NeedDockGuide = false
        
        local guideMessage = ""
        local reardFlagJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_preference&&guideReward")
        if reardFlagJson ~= nil then
            --XCLOG("reardFlagJson: " .. reardFlagJson)
            RewardFlag = json4lua_decode(reardFlagJson)
        end
        if RewardFlag ==1 then
            local rewardCount = GetGlobalSettingsByKey("guideReward").value
            guideMessage = GetMultiLang2("ml_Guide&&10_Dock_HomeButton", 1, rewardCount)
        else
            guideMessage = GetMultiLang("ml_Guide&&10_Dock_HomeButton_no_reward")
        end

        ShowMessage(MainWindow, "", nil, guideMessage,GetMultiLang("ml_Guide&&Guide_over_button"),nil, onSaveWorld, nil,false )
        sendBuiltInStatEvent(20705)
        PlayVoicePrompt(6,6,MainWindow) --训练完成，少侠果然天资聪慧，现在江湖告急，少侠该快去拯救苍生吧
    end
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
    if GuideStep == GUIDE_BATTLE_SECOND or GuideStep ==GUIDE_BATTLE_THIRD then
    	local tmpView = nil
    	if GuideStep == GUIDE_BATTLE_SECOND then
    		tmpView = TaskItemViews["1001"]
    	elseif GuideStep ==GUIDE_BATTLE_THIRD then
    		tmpView = TaskItemViews["1002"]
    	end
    	
    	for key, value in pairs(TaskItemViews) do
    		--XCLOG( "View key is " .. key )
    	end
    	
    	if tmpView~=nil then
			local tx, ty, tw, th, tcx, tcy = GetTargetPos(tmpView)
			--XCLOG( "tx is" .. tx)
			--XCLOG( "ty is" .. ty)
			--XCLOG( "tw is" .. tw)
			--XCLOG( "th is" .. th)
			--XCLOG( "tcx is" .. tcx)
			--XCLOG( "tcy is" .. tcy)
			
			if tx>sw then
				tx = tx - sw
				tcx = tcx - sw
			end
--			tx = tx - sw
--			tcx = tcx - sw
	        RookieGuideRegisterGroup("SelectBattleWindow")
	        RookieGuideShowMaskMode4(tx, ty, tw, th,false)
	        RookieGuideSetMode4Target( tmpView, false )
--	        RookieGuideSetupDescMark(0,tcx, ty,"请点击","Default-24",24,"ffffffff")
			RookieGuideShowFingerTip(tcx, ty)
    	end
    end
end

function ShowFingerOnNewestChapter()
	--弱引导
	if WeekGuideShown==false then
		--XCLOG( "Show Finger")
		local levelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local userLevel = json4lua_decode( levelJson )
		if userLevel<WeekGuideMaxLevel and GuideStep>GUIDE_BATTLE_THIRD then
			if NewestTaskId~=nil and TaskItemViews[tostring(NewestTaskId)]~=nil then
				--XCLOG( "NewestTaskId : " .. NewestTaskId )
				local tx, ty, tw, th, tcx, tcy = GetTargetPos( TaskItemViews[ tostring(NewestTaskId) ] )
--				RookieGuideShowFingerTipSolo( tcx, ty )
				RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
				WeekGuideShown = true
			end
		end		
	end 
end

function onSaveWorld(self)
    if RewardFlag == 1 then
        local DataTable = {}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&guideReward", json4lua_encode(0))
        DataTable[1] = "Activity.drawGuideReward"
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetGuideRewardCallback", 1)
        sendEvent( EVENT_SYSTEM_NOTICE_IS_SHOWN, nil , "HomeWindow",true )
    end
end

function OnGetGuideRewardCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    else
        ShowErrorCodeMessage(ec)
    end
end

function GetItemBaseById(id, property)
    --XCLOG("OK SHOW id" .. id )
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



























