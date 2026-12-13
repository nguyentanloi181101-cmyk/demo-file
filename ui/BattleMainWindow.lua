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

AlignLeft = 0
AlignRight = 1
AlignCenter = 2

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
ChapterItemWidth = 172
ChapterItemHeight = 78

CurrentMapId = nil			--当前正在显示的地图在XML中的id
AllMapXMLInfo = nil			--所有地图的配置信息
UserMissionInfo = nil
WaitingToShowNewHuimuEffect = false

PlayerLevel     = nil

MapPageView = nil
ParticleContainer = nil
PageIds = nil

LOCAL_EVENT_TEAM_PAGE_CHANGED = 1

WeekGuideShown = false
NewChapterId = nil

WeeklyBattleTimesLeftTipId = nil		--活动按钮小红点id
EliteBattleTimesLeftTipId = nil		--精英按钮小红点id

IsGetOrClose = true
IsRewardCom = true
IsRewardAll = true
IsGetNetMsg = false

RewardButtonViews = {}
ChapterAchieve = {}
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
	GetUserLevel()
	ShowWait( DoRealJobShowMap, MainWindow )
end

function DoRealJobShowMap()
	GetGuideStep()
	MapPageView:deleteAllPages();
	RewardButtonViews = nil
	RewardButtonViews = {}
	UpdateMapInfo()
	PlayBGMusic()
	StartGuideMode()
	CheckWeeklyBattleTimeLeft()
	ShowFingerOnNewestChapter()
end

function onHide()
--	if GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD then
--        RookieGuideHideFingerTip()
--    end
	if WeekGuideShown==true then
--		RookieGuideHideFingerTipSolo()
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
    thisGroup:ReleaseAllDynamicImage()
    CloseRewardPanel()
    ParticleContainer:setHide(true)		-- 新回目效果
end


function onLoad()
	thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(LOCAL_EVENT_TEAM_PAGE_CHANGED, LOCAL_EVENT_TEAM_PAGE_CHANGED)
	thisGroup:addListenerMsgRange(EVENT_SHOW_NEW_HUIMU_EFFECT, EVENT_SHOW_NEW_HUIMU_EFFECT)
	thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_CALLBACK, EVENT_ROOKIEGUIDE_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM, EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM)
	thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWNLOAD_FINISHED, EVENT_RESOURCE_DOWNLOAD_FINISHED)
	
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    SetupUserChapterAchieve(ChapterAchieve)
    WindowInitialization()
    ChannelID = getConfig("channel")
end

function GetUserLevel()
	local levelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
	PlayerLevel = json4lua_decode( levelJson )
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == LOCAL_EVENT_TEAM_PAGE_CHANGED then
    	local currentPageId = is:readInt()
    	XCLOG( "CurrentPageId is " .. currentPageId )
    	XCLOG( "PageIds is " .. json4lua_encode( PageIds ) )
    	local pageLength = #PageIds
		for i=1, pageLength do
			if PageIds[i]==currentPageId then
				CurrentPageIndex = i
				LastPageIndex = CurrentPageIndex
				XCLOG( "LastPageIndex after swap is " .. LastPageIndex )
				break
			end
		end

		
		if ChannelID~=CHANNEL_APP_STORE and CurrentPageIndex==2 then 						--IOS版本不需要加载章节包

			if StartResourceAddonCheck(kResourceAddonTypeChapter)==false then
				XCLOG( "Jump Back TO Page 1")
				--如果要跳转到第二页，并且没有下载地图资源包
				MapPageView:setCurrentPage( PageIds[1] )									--跳转回第一页
				CurrentPageIndex = 1
				ShowDownLoadTip(kResourceAddonTypeChapter)									--显示资源下载提示
			else
				if CheckResourceAddonJobState(kResourceAddonTypeChapter)==false then
					XCLOG( "kResourceAddonTypeChapter false")
                    -- 校验之前是否点击过下载，如果本地已经下载过，但是后台数据未加上，则加上奖励（小号情况）
                    SetupUserAddonPreference(kResourceAddonTypeChapter,OnSetupUserAddonPreferenceCallbackNoCheck )
                end
			end
		end
		CheckScrollButtonVisible()
    elseif msgid == EVENT_SHOW_NEW_HUIMU_EFFECT then
    	WaitingToShowNewHuimuEffect = true
    	
    elseif msgid==EVENT_GAME_LOG_OUT then
    	CloseRewardPanel()
    	
    elseif msgid == EVENT_ROOKIEGUIDE_CALLBACK then
    	XCLOG( "Receive EVENT_ROOKIEGUIDE_CALLBACK")
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
    	XCLOG( "Receive EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK")
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM then
    	XCLOG( "Receive EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM" )
    	-- 确认下载地图资源包 
   		OnDownLoadResourceConfirmed()
   	elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
   		XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED" )
   		-- 地图资源包下载完成
   		OnDownLoadResourceComplete()
    end
end

function WindowInitialization()
	MapPageView = AddPagesView( MainWindow_MapViewContainer, "MapPageView", 0, 0, 640, 960, true, false, kPagesViewLayoutFlat)
	--Team上的左右换页按钮
	ScrollUpButton = MainWindow_ScrollUpButton
    ScrollDownButton = MainWindow_ScrollDownButton
    ScrollUpBtnTable = {MainWindow_ScrollUpButton_UpButton1, MainWindow_ScrollUpButton_UpButton2, MainWindow_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {MainWindow_ScrollDownButton_DownButton1,MainWindow_ScrollDownButton_DownButton2,MainWindow_ScrollDownButton_DownButton3}
    AddButtonView( ScrollUpButton, "scrollUp", 0, 0, 46, 45, "OnScrollUpClicked", "", 10, "", false)
    AddButtonView( ScrollDownButton, "scrollDown", 0, 0, 46, 45, "OnScrollDownClicked", "", 10, "", false)
    
	MapPageView:setPageSwipeMode( true )
	MapPageView:setPageFlipEventID( LOCAL_EVENT_TEAM_PAGE_CHANGED )
	ParticleContainer = MainWindow_ParticleContainer
	
	InitChapterRewardPanel()
	InitButtonTimer()
end

function InitChapterRewardPanel()
	ChapterPanelBase = MainWindow_ChapterCompleteReward
	ChapterNameTf = MainWindow_ChapterCompleteReward_ChapterName
	
	CompleteRewardsContainer = MainWindow_ChapterCompleteReward_CompleteRewardsContainer
	GetCompleteRewardButtonContainer = MainWindow_ChapterCompleteReward_GetCompleteRewardButtonContainer
	GetCompleteRewardButton = MainWindow_ChapterCompleteReward_GetCompleteRewardButtonContainer_GetCompleteRewardButton
	GetCompleteRewardButtonDes = MainWindow_ChapterCompleteReward_GetCompleteRewardButtonContainer_GetCompleteRewardButtonDes
	
	AllStarRewardsContainer = MainWindow_ChapterCompleteReward_AllStarRewardsContainer
	GetAllStarRewardButtonContainer = MainWindow_ChapterCompleteReward_GetAllStarRewardButtonContainer
	GetAllStarRewardButton = MainWindow_ChapterCompleteReward_GetAllStarRewardButtonContainer_GetAllStarRewardButton
	GetAllStarRewardButtonDes =MainWindow_ChapterCompleteReward_GetAllStarRewardButtonContainer_GetAllStarRewardButtonDes

	GetAllRewardText = MainWindow_ChapterCompleteReward_GetAllRewardText
	RewardAchieve1 = MainWindow_ChapterCompleteReward_Achieve1
 	RewardAchieve2 = MainWindow_ChapterCompleteReward_Achieve2
	
	MainWindow_ChapterCompleteReward_CompleteRewardTitle:rtClear(  )
	MainWindow_ChapterCompleteReward_CompleteRewardTitle:rtAppendText( GetMultiLang( "ml_BattleMainWindow&&complete_reward_title"),"Default-20", "20","FFFFFFFF","" )

	MainWindow_ChapterCompleteReward_AllStarRewardTitle:rtClear()
	MainWindow_ChapterCompleteReward_AllStarRewardTitle:rtAppendText( GetMultiLang( "ml_BattleMainWindow&&all_star_reward_title") ,"Default-20", "20","FFFFFFFF","" )
	
	--MainWindow_ChapterCompleteReward_CompleteRewardRules:rtClear()
	--MainWindow_ChapterCompleteReward_CompleteRewardRules:rtAppendText( GetMultiLang( "ml_BattleMainWindow&&all_star_rule"), "Default-18", "18", "FFFFFFFF","" )
	--MainWindow_ChapterCompleteReward_CompleteRewardRules:setText( GetMultiLang( "ml_BattleMainWindow&&all_star_rule") )
end

LastPageIndex = -1
function UpdateMapInfo()
	PageIds = nil
	PageIds = {}
	ChapterViews = nil
	ChapterViews = {}
	CurrentPageIndex = 1
--	NewChapterIndex = 1
	local userMissionInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data")
	if userMissionInfoStr~=nil then
		UserMissionInfo = json4lua_decode( userMissionInfoStr )
		XCLOG( "Mission Info Data : " .. userMissionInfoStr )
	end
	local mapInfoStr = DataCenterGetUserArchiveObjectString( "map_zhangjie");
	AllMapXMLInfo = json4lua_decode( mapInfoStr )
	local keyTable = {}
	for key, value in pairs(AllMapXMLInfo) do
		table.insert( keyTable, key );
	end
	table.sort( keyTable )
	
	local tableLength = #keyTable;
	local tmpPageInfo = nil
	local mapComplete = true;
	for i=1, tableLength do
		tmpPageInfo = AllMapXMLInfo[keyTable[i]];
		mapComplete = AddOneMapPage( tmpPageInfo ,i)
		--显示在最新的地图上
		CurrentPageIndex = i
		XCLOG("iiiiisssiiii........." .. i)
		--当前地图未通关，不能显示下一张地图
		if mapComplete==false then
			break
		end
	end
	XCLOG("iiiiisssiiii....#PageIds....." .. #PageIds)
	ReachTargetUserChapter(ChapterAchieve, #PageIds)
	XCLOG( "LastPageIndex is " .. LastPageIndex)
	XCLOG( "CurrentPageIndex is " .. CurrentPageIndex)
	if ChannelID~=CHANNEL_APP_STORE and CurrentPageIndex>1 and StartResourceAddonCheck(kResourceAddonTypeChapter)==false then
		--最新的地图是第二页并且没有下载地图资源包
		CurrentPageIndex = 1
		MapPageView:setCurrentPage( PageIds[1] )	--显示在第一章地图上

	else
		--地图资源包下载完成，按照正常流程开始地图  或 属于IOS渠道，无需下载地图包
		if WaitingToShowNewHuimuEffect == true then
			MapPageView:setCurrentPage( PageIds[CurrentPageIndex] )
			ShowNewHuimuEffect()
		elseif LastPageIndex~=-1 and CurrentPageIndex>=LastPageIndex then
			CurrentPageIndex = LastPageIndex
		end
		MapPageView:setCurrentPage( PageIds[CurrentPageIndex] )
	end

	CheckScrollButtonVisible()
end

function CheckScrollButtonVisible()
	local pageLength = #PageIds
	XCLOG( "CheckScrollButtonVisible pageLength: " .. pageLength )
	XCLOG( "CheckScrollButtonVisible CurrentPageIndex: " .. CurrentPageIndex )
	if CurrentPageIndex>1 then
		MainWindow_ScrollUpButton:setHide( false )
	else
		MainWindow_ScrollUpButton:setHide( true )
	end
	
	if CurrentPageIndex<pageLength then
		MainWindow_ScrollDownButton:setHide( false )
	else
		MainWindow_ScrollDownButton:setHide( true )
	end
--	if CurrentPageIndex==1 then
--		MainWindow_ScrollUpButton:setHide(true)
--		MainWindow_ScrollDownButton:setHide( false )
--	elseif CurrentPageIndex==pageLength then
--		MainWindow_ScrollDownButton:setHide( true )
--		MainWindow_ScrollUpButton:setHide( false )
--	else
--		MainWindow_ScrollUpButton:setHide( false )
--		MainWindow_ScrollDownButton:setHide( false )
--	end
end

function AddOneMapPage( pageInfo ,index)
	local currentMapComplete = true;
	local tmpPageId = MapPageView:addPage( pageInfo.id, 640, 960)
	local tmpPageView = MapPageView:getPageView( tmpPageId )
	thisGroup:ReleaseImage( "png/ui/background/" .. pageInfo.bgUrl )
	if index<=1 or ChannelID==CHANNEL_APP_STORE or StartResourceAddonCheck(kResourceAddonTypeChapter)==true then
		AddImageView(tmpPageView, "bg", 0, 0, 640, 960, false, false, false, "png/ui/background/" .. pageInfo.bgUrl )
	end
	AddImageView(tmpPageView, "mapNameBg", 0, 903, 640, 41, false, false, false, "png/ui/generalBackground/label_base_full_width.png")
	AddLabelView(tmpPageView, "mapName", 0, 903, 640, 41, AlignCenter, "Default-30", 30, ffffffff, false, pageInfo.name)
	PageIds[index] = tmpPageId
	
	local chapterIds = pageInfo.part
	local chapterPosInfo = pageInfo.pos;
	local chapterLength = #chapterIds
	local chapterInfo = {};
	local tmpChapterView = nil
	for i=1,chapterLength do
		--取到回目信息
		chapterInfo = GetChapterInfoById( chapterIds[i] )
		AddSingleChapterInfoView(tmpPageView,chapterInfo,chapterPosInfo[i][1],chapterPosInfo[i][2])
		XCLOG( "Current Chapter Index is " .. i)
		--当前回目如果未通关，不能显示下一个回目
		if chapterInfo.allMissionComplete==false then
--			XCLOG( "Current Chapter is not complete " .. i)
			AddImageView(BaseView, "icon_new", 156, 36, 16, 42, false, false, false, "png/ui/generalBackground/status_frame_42_r.png")
			currentMapComplete = false;
			NewChapterIndex = i
			NewChapterId = chapterIds[i]
			break;
		end
	end
	return currentMapComplete;
end

CanGetRewardIconViews = {}
ChapterViewOffsetY = 30 		--章节里面的内容距离章节本身父View的Y偏移量
ChapterViewOffsetX = 50 		--章节里面的内容距离章节本身父View的X偏移量
function AddSingleChapterInfoView( container, info, offsetX, offsetY )
	local viewOffsetY = ChapterViewOffsetY 		--相对于BaseView的Y偏移量
	local viewOffsetX = ChapterViewOffsetX 		--相对于BaseView的Y偏移量
	local BaseView = AddView( container, info.id, offsetX-viewOffsetX, offsetY-viewOffsetY, 250+viewOffsetX, 78+viewOffsetY, false, false)
	local tmpButtonView = nil
	local starStatusTf = nil
	if PlayerLevel < info.level then
		AddImageView(BaseView, "background", 0+viewOffsetX, 0+viewOffsetY, 226, 63, false, false, false, "png/ui/windows/BattleMainWindow/chapter_view_background_1.png")
		starStatusTf = AddLabelView(BaseView, "starStatusLabel", 76+viewOffsetX, 32+viewOffsetY, 0, 25, AlignLeft, "Default-20", 20, "ff61b3d5", false,info.level..GetMultiLang("ml_BattleMainWindow&&UnLocking"))
		tmpButtonView = AddButtonView(BaseView, info.id, 70+viewOffsetX, 0+viewOffsetY, 180, 78, "OnUnableChapterPressed", "", 10, "ffffffff", false, "", "", "")
	else
		AddImageView(BaseView, "background", 0+viewOffsetX, 0+viewOffsetY, 226, 63, false, false, false, "png/ui/windows/BattleMainWindow/chapter_view_background.png")
		starStatusTf = AddLabelView(BaseView, "starStatusLabel", 116+viewOffsetX, 32+viewOffsetY, 70, 25, AlignLeft, "Default-20", 20, "ffffffff", false, info.currStarSum .. "/" .. info.maxStarCount )
		tmpButtonView = AddButtonView(BaseView, info.id, 70+viewOffsetX, 0+viewOffsetY, 180, 78, "OnChapterPressed", "", 10, "ffffffff", false, "", "", "")
	end
	local chapterNameTf = AddLabelView(BaseView, "chapterName", 71+viewOffsetX, 6+viewOffsetY, 100, 22, AlignCenter, "Default-20", 20, "ffffffff", false, info.name )
	XCLOG( "GuideStep : " .. GuideStep)
	if GuideStep>GUIDE_UPGRADE_HERO then
		AddSingleRewardBox( BaseView, info )
	end	
	
	chapterNameTf:setTouchEnable(0)
	starStatusTf:setTouchEnable(0)
	tmpButtonView:setDefaultClick(false)
	ChapterViews[tostring(info.id)] = BaseView
	return BaseView
end

function AddSingleRewardBox( container, info )
	----添加领奖图标
	local BaseView = AddView( container, "rewardBoxView", 0, 0, 73+ChapterViewOffsetX, 78+ChapterViewOffsetY, false, false)
	if info.allMissionComplete==true then
		if info.rewardGotFlag==5 then
			--奖励都已经领完
			AddImageView(BaseView, "rewardIcon", 5+ChapterViewOffsetX, 5+ChapterViewOffsetY, 60, 60, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_empty.png")
		else
			AddImageView(BaseView, "rewardIcon", 10+ChapterViewOffsetX, 0+ChapterViewOffsetY, 60, 60, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_available.png")
			XCLOG( "rewardGotFlag : " .. info.rewardGotFlag)
			if info.rewardGotFlag~=2 or (info.currStarSum==info.maxStarCount and info.rewardGotFlag~=3) then
				--可以领取通关奖励或满星奖励
				XCLOG( "Show Reward Particle")
				local particleBaseView = AddView( BaseView, "particle", 0+ChapterViewOffsetX, 0+ChapterViewOffsetY, 70, 78, false, false)
				particleBaseView:setRenderScale(1.5)
				particleBaseView:setRenderScaleAnchor(ANCHOR_CENTER)
				particleBaseView:setTouchEnable(0)
				local tmpParticle = particleBaseView:addControl( "ParticleView" );
				tmpParticle:setTag("character_bg")
			    tmpParticle:setSize(particleBaseView:getWidth(),particleBaseView:getHeight())
			    tmpParticle:setPosition( particleBaseView:getWidth()/2, particleBaseView:getHeight()/2 )
			    tmpParticle:setParticleAciton( "UI-baoxiang01" )
			    tmpParticle:setParticleLoop(-1)
			    tmpParticle:setHide(false)
			    tmpParticle:setTouchEnable(0)
			end
		end
	else
		AddImageView(BaseView, "rewardIcon", 10+ChapterViewOffsetX, 0+ChapterViewOffsetY, 60, 60, false, false, false, "png/ui/windows/BattleMainWindow/chapter_reward_icon_unavailable.png")
	end
	local getRewardButton = AddButtonView(BaseView, info.id, 0, 0, 73+ChapterViewOffsetX, 78+ChapterViewOffsetY, "OnChapterRewardButtonPressed", "", 10, ffffffff, false, "", "", "")
	getRewardButton:setDefaultClick(false)
	RewardButtonViews[ tostring(info.id) ] = getRewardButton
end

function UpdateRewardBox( chapterId )
	if ChapterViews~=nil and ChapterViews[chapterId]~=nil then
		ChapterViews[chapterId]:deleteSubView( "rewardBoxView" )
		local chapterInfo = GetChapterInfoById( chapterId )
		AddSingleRewardBox( ChapterViews[chapterId], chapterInfo )
	end 
end

function OnChapterRewardButtonPressed( self )
--	local superView = self:getSuper()
	if GuideStep<GUIDE_FINAL_STEP then
		return
	end
	local selectedChapterId = self:getTag()
	CurrentSelectedChapterId = selectedChapterId
	ShowChapterRewardPanel()
	if WeekGuideShown==true then
--		RookieGuideHideFingerTipSolo()
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
end

function ShowChapterRewardPanel()
	XCLOG( "Enter ShowChapterRewardPanel 1")
	ClearChapterRewardPanel()
--	MainWindow:setDelayEvent( 0, "ClearChapterRewardPanel", 0 )
	XCLOG( "Enter ShowChapterRewardPanel 2")
	UpdateChapterRewardPanelView()
	XCLOG( "Enter ShowChapterRewardPanel 3")
	ChapterPanelBase:setHide( false )
	XCLOG( "Enter ShowChapterRewardPanel 4")
end

function UpdateChapterRewardPanelView()
	local chapterInfo = GetChapterInfoById( CurrentSelectedChapterId )
	ChapterNameTf:setText( chapterInfo.name )
	XCLOG( "chapterInfo : " .. json4lua_encode( chapterInfo ))
	
	---添加奖励物品---
	local itemWidth = 83
	local gapX = 5
	
    local completeRewardItemOffsetX = 60
    local completeRewardsInfos = chapterInfo.completeRewards
    if completeRewardsInfos~=nil then
--    	local length = #completeRewardsInfos
    	for key,value in pairs(completeRewardsInfos) do
    		XCLOG( "completeRewardsInfos key : " .. key )
    		XCLOG( "completeRewardItemOffsetX : " .. completeRewardItemOffsetX)
    		AddSigleChapterRewardIcon( CompleteRewardsContainer, value.id, value.value, completeRewardItemOffsetX - 60, 0, itemWidth,itemWidth )
--    		AddImageView( CompleteRewardsContainer, "ddd", 0, 0, itemWidth, itemWidth, false, false, false, "png/ui/frames/item_bg.png")
    		completeRewardItemOffsetX = completeRewardItemOffsetX + itemWidth + gapX
    	end
    end
    
    local allStarRewardItemOffsetX = 60
    local allStarRewardsInfos = chapterInfo.allStarRewards
    if allStarRewardsInfos~=nil then
    	for key,value in pairs(allStarRewardsInfos) do
    		XCLOG( "allStarRewardsInfos key : " .. key )
    		AddSigleChapterRewardIcon( AllStarRewardsContainer, value.id, value.value, allStarRewardItemOffsetX - 60, 0 ,itemWidth , itemWidth )
    		allStarRewardItemOffsetX = allStarRewardItemOffsetX + itemWidth + gapX
    	end
    end
	
	---确定奖励是否可领取---
	XCLOG( "rewardGotFlag : " .. chapterInfo.rewardGotFlag)
	if chapterInfo.allMissionComplete==true then
		if chapterInfo.rewardGotFlag==5 then
			--奖励都已经领完
			XCLOG("奖励都已经领完")
			GetAllRewardText:setText( GetMultiLang("ml_BattleMainWindow&&Sure"))
			RewardAchieve1:setHide(false)
 			RewardAchieve2:setHide(false)
 			RewardAchieve1:setSize(108 , 84)
 			RewardAchieve2:setSize(108 , 84)
 			RewardAchieve1:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieved.png")
 			RewardAchieve2:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieved.png")
 			IsGetOrClose = true
 			IsRewardCom = false
			IsRewardAll = false
		else
			if chapterInfo.rewardGotFlag==2 then
				--已领取通关奖励
				XCLOG("已领取通关奖励")
				RewardAchieve1:setHide(false)
				RewardAchieve1:setSize(108,84)
				RewardAchieve1:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieved.png")
 				IsGetOrClose = true
 				IsRewardCom = false
			else
				--可领取通关奖励
				XCLOG("可领取通关奖励")
				RewardAchieve1:setHide(false)
				RewardAchieve1:setSize(89,84)
				RewardAchieve1:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieve.png")
				IsGetOrClose = false
				IsRewardCom = true
			end
			XCLOG( "currStarSum : " .. chapterInfo.currStarSum )
			XCLOG( "maxStarCount : " .. chapterInfo.maxStarCount )
			if chapterInfo.rewardGotFlag==3 then
				--已领取满星奖励
				XCLOG("已领取满星奖励")
				RewardAchieve2:setHide(false)
				RewardAchieve2:setSize(108,84)
				RewardAchieve2:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieved.png")
				IsRewardAll = false
				if IsGetOrClose then
					GetAllRewardText:setText( GetMultiLang("ml_BattleMainWindow&&Sure"))
					IsGetOrClose = true
				else
					GetAllRewardText:setText(GetMultiLang("ml_BattleMainWindow&&GetAward"))
					IsGetOrClose = false
				end
			elseif (chapterInfo.currStarSum==chapterInfo.maxStarCount) then
				--可领取满星奖励
				XCLOG("可领取满星奖励")
				RewardAchieve2:setHide(false)
				RewardAchieve2:setSize(89,84)
				RewardAchieve2:setImage("png/ui/windows/BattleMainWindow/chapter_complete_reward_achieve.png")
				IsGetOrClose = false
				IsRewardAll = true
				GetAllRewardText:setText(GetMultiLang("ml_BattleMainWindow&&GetAward"))
			else
				--未达到领取满星奖励的条件
				XCLOG("未达到领取满星奖励的条件")
				RewardAchieve2:setHide(true)
				IsRewardAll = false
				if IsGetOrClose then
					GetAllRewardText:setText(GetMultiLang("ml_BattleMainWindow&&Sure"))
					IsGetOrClose = true
				else
					GetAllRewardText:setText(GetMultiLang("ml_BattleMainWindow&&GetAward"))
					IsGetOrClose = false
				end
			end
		end
	else
		--所有奖励不可领取
		XCLOG("所有奖励不可领取")
		GetAllRewardText:setText(GetMultiLang("ml_BattleMainWindow&&Sure"))
		RewardAchieve1:setHide(true)
 		RewardAchieve2:setHide(true)
 		IsGetOrClose = true
	end
end

function ClearChapterRewardPanel()
	CompleteRewardsContainer:deleteAllSubView()
	AllStarRewardsContainer:deleteAllSubView()
end

function AddSigleChapterRewardIcon( container, itemId, count, offsetX, offsetY, itemWidth, itemHeight )
	local baseView = AddView( container, tostring(itemId), offsetX, offsetY, itemWidth, itemHeight, false, false)
    local ItemImageWidth = 72
    local ItemImageHeight = 72
    
    local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon");
    local itemIconSrc = json4lua_decode( json )
    
   	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type");
   	local itemType = json4lua_decode( json )
   	local itemIconSrcPrefix = ITEM_TYPE_TO_RES_PATH[itemType]
   	
   	XCLOG( "IconSrc : " .. itemIconSrcPrefix .. itemIconSrc )
	AddImageView( baseView, "itemBase", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/item_bg.png")
	AddImageView( baseView, "itemIcon", 5, 5, ItemImageWidth, ItemImageHeight, false, false, false, itemIconSrcPrefix .. itemIconSrc,true )
	AddLabelView( baseView, "count", 40, 60, 40, 20, AlignRight, "Default-20", 20, ffffffff, false,tostring(count) )
	AddButtonView( baseView, itemId, 0, 0, itemWidth, itemHeight, "OnChapterRewardItemPressed", "", 10, ffffffff, false, "", "", "", 1 )
end

function OnChapterRewardItemPressed( self )
	local itemId = self:getTag()
	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon");
    local itemIconSrc = json4lua_decode( json )
    
   	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type");
   	local itemType = json4lua_decode( json )
   	local itemIconSrcPrefix = ITEM_TYPE_TO_RES_PATH[itemType]
   	
   	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name");
   	local itemName = json4lua_decode( json )
   	
   	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1");
   	local desc = json4lua_decode( json )
	
	ShowToolTip(MainWindow, self, itemIconSrcPrefix .. itemIconSrc, itemName, desc ,nil,nil,nil, itemId)
end

function OnGetCompleteRewardButtonPressed( self )
	XCLOG( "Enter OnGetCompleteRewardButtonPressed")
	CurrentRequestAmount = 1
	local DataTable = {}
	DataTable[1] = "User.drawClearanceReward"
	DataTable[2] = {CurrentSelectedChapterId}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCompleteRewardComplete", 1)
end

function OnGetAllStarRewardButtonPressed( self )
	XCLOG( "Enter OnGetAllStarRewardButtonPressed")
	CurrentRequestAmount = 1
	local DataTable = {}
	DataTable[1] = "User.drawAllStarReward"
	DataTable[2] = {CurrentSelectedChapterId}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestAllStarRewardComplete", 1)
end

function OnGetRewardAllButtonPressed( self )
	XCLOG( "Enter OnGetRewardAllButtonPressed")
	CurrentRequestAmount = 2


	local DataTable1 = {}
	DataTable1[1] = "User.drawAllStarReward"
	DataTable1[2] = {CurrentSelectedChapterId}
	paraTableJsonStr = json4lua_encode( DataTable1 )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestAllStarRewardComplete", 1)

	local DataTable2 = {}
	DataTable2[1] = "User.drawClearanceReward"
	DataTable2[2] = {CurrentSelectedChapterId}
	paraTableJsonStr = json4lua_encode( DataTable2 )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCompleteRewardComplete", 1)
end

function OnGetRewardOrCloseButtonPressed( self )
	XCLOG( "Enter OnGetRewardOrCloseButtonPressed")
	if IsGetOrClose then
		ChapterPanelBase:setHide( true )
	else
		if IsRewardCom and IsRewardAll then
			XCLOG("领取两个")
			OnGetRewardAllButtonPressed(self)
		else
			if IsRewardCom then
				OnGetCompleteRewardButtonPressed( self )
			end
			if IsRewardAll then
				OnGetAllStarRewardButtonPressed( self )
			end
		end
		ChapterPanelBase:setHide( true )
	end
end

CurrentRequestAmount = 1				--此次同时请求的关卡次数是几个
AllRewardRequestCompleteCount = 0 		--同时请求满星奖励和通关奖励时计数，看当前已经返回了几次
function OnRequestCompleteRewardComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	XCLOG( "OnRequestCompleteRewardComplete dataStr : " .. dataStr )
	
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	AllRewardRequestCompleteCount = AllRewardRequestCompleteCount + 1
	XCLOG( "AllRewardRequestCompleteCount : " .. AllRewardRequestCompleteCount )
	XCLOG( "CurrentRequestAmount : " .. CurrentRequestAmount )
	if CurrentRequestAmount==2 then
		if AllRewardRequestCompleteCount==CurrentRequestAmount then
			--两个接口都已经返回，可以显示领取到的奖励了
			ShowAllRewards()
			AllRewardRequestCompleteCount = 0
		end
	else
		--只单独请求了这一个接口
		ShowCompleteRewards()
	end
	
	
	--改变数据里的领奖信息
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&rewards");
	local rewardInfo = nil
	if json~=nil then
		rewardInfo = json4lua_decode( json )
		if rewardInfo[tostring(CurrentSelectedChapterId)]==nil or rewardInfo[tostring(CurrentSelectedChapterId)]==1 then
			rewardInfo[tostring(CurrentSelectedChapterId)] = 0
		end
		rewardInfo[tostring(CurrentSelectedChapterId)] = rewardInfo[tostring(CurrentSelectedChapterId)] + 2
		json = json4lua_encode( rewardInfo )
		DataCenterUpdateUserArchiveObject( "UserArchive&&user_mission&&rewards",json )
	end
	UpdateChapterRewardPanelView()
	UpdateRewardBox( CurrentSelectedChapterId )
end

function OnRequestAllStarRewardComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	AllRewardRequestCompleteCount = AllRewardRequestCompleteCount + 1
	if CurrentRequestAmount==2 then
		if AllRewardRequestCompleteCount==2 then
			--两个接口都已经返回，可以显示领取到的奖励了
			ShowAllRewards()
			AllRewardRequestCompleteCount = 0
		end
	else
		--只单独请求了这一个接口
		ShowStarRewards()
	end
	
	--改变数据里的领奖信息
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&rewards");
	local rewardInfo = nil
	if json~=nil then
		rewardInfo = json4lua_decode( json )
		if rewardInfo[tostring(CurrentSelectedChapterId)]==nil or rewardInfo[tostring(CurrentSelectedChapterId)]==1 then
			rewardInfo[tostring(CurrentSelectedChapterId)] = 0
		end
		rewardInfo[tostring(CurrentSelectedChapterId)] = rewardInfo[tostring(CurrentSelectedChapterId)] + 3
		json = json4lua_encode( rewardInfo )
		DataCenterUpdateUserArchiveObject( "UserArchive&&user_mission&&rewards",json )
	end
	UpdateChapterRewardPanelView()
	UpdateRewardBox( CurrentSelectedChapterId )
end

--同时显示满星奖励和通关奖励
function ShowAllRewards( ... )
	--显示得到的奖励
	local starReward = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentSelectedChapterId .. "&&starReward" )
	local completeReward = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentSelectedChapterId .. "&&completeReward" )

	local jsonData1 = json4lua_decode(starReward)
	local jsonData2 = json4lua_decode(completeReward)

	
	for key,value in pairs(jsonData2) do
		table.insert(jsonData1,value)
	end
	XCLOG(jsonData1)
	local objData = json4lua_encode(jsonData1)

	XCLOG( "StarReward info is " .. starReward)
	if objData~=nil and objData~="" then
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( objData )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow", true )	
	end
end

--显示满星奖励
function ShowStarRewards( ... )
	--显示得到的奖励
	local starReward = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentSelectedChapterId .. "&&starReward" )

	XCLOG( "StarReward info is " .. starReward)
	if starReward~=nil and starReward~="" then
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( starReward )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow", true )	
	end
end

--显示通关奖励
function ShowCompleteRewards( ... )
	--显示得到的奖励
	local completeReward = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. CurrentSelectedChapterId .. "&&completeReward" )

	XCLOG( "StarReward info is " .. completeReward)
	if completeReward~=nil and completeReward~="" then
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( completeReward )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow", true )	
	end
end
function CloseRewardPanel()
	XCLOG( "CloseReward Panel")
	ChapterPanelBase:setHide( true )
end

function GetChapterInfoById( chapterId )
	local chapterInfo = {};
	local tmpChapterXMLInfoStr = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. chapterId);
	local tmpChapterXMLInfo = json4lua_decode( tmpChapterXMLInfoStr );
	local tmpChapterXMLInfoLength = #tmpChapterXMLInfo.missions;

	local tollGateId = tmpChapterXMLInfo.missions[1]
	local levelJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. tollGateId .. "&&requireLevel")

	local levelData = json4lua_decode(levelJson)
	XCLOG("关卡限制等级："..levelData)


	local tmpMissionId = nil;
	local tmpMissionInfo = nil;
	local allMissionComplete = true;
	local currentMissionStarSum = 0;
	if UserMissionInfo==nil then
		UserMissionInfo={}
	end
	for i=1,tmpChapterXMLInfoLength do
		tmpMissionId = tmpChapterXMLInfo.missions[i];
		
		tmpMissionInfo = UserMissionInfo[tostring(tmpMissionId)];
		XCLOG( "GetChapterInfoById tmpMissionId : " .. tostring(tmpMissionId) )
		XCLOG( "GetChapterInfoById tmpMissionInfo : " .. tostring( json4lua_encode(tmpMissionInfo) ) )
		if tmpMissionInfo==nil or tmpMissionInfo.starLv==nil or tmpMissionInfo.starLv<=0 then
			allMissionComplete = false;
		else
			currentMissionStarSum = currentMissionStarSum + tmpMissionInfo.starLv;
		end
	end
	chapterInfo.name = tmpChapterXMLInfo.name;
	chapterInfo.id = tmpChapterXMLInfo.id;
	chapterInfo.level = levelData
	chapterInfo.maxStarCount = tmpChapterXMLInfoLength * 3;
	chapterInfo.allMissionComplete = allMissionComplete;
	chapterInfo.currStarSum = currentMissionStarSum;
	chapterInfo.allStarRewards = tmpChapterXMLInfo.starReward
	chapterInfo.completeRewards = tmpChapterXMLInfo.completeReward
	
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&rewards&&" .. chapterId);
	if json~=nil then
		XCLOG( "rewards json is " .. json )
		chapterInfo.rewardGotFlag = json4lua_decode( json )
		if chapterInfo.rewardGotFlag==1 then
			--老用户如果领过的话是1，当成0，让他们可以再领一次
			chapterInfo.rewardGotFlag = 0
		end
	else
		chapterInfo.rewardGotFlag = 0
	end
	return chapterInfo;
end

function OnChapterPressed( self )
	local selectedChapterId = self:getTag()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( selectedChapterId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow",true)
    
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SelectBattleWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    
    --更改战斗背景图片
    local imgSrc = "png/ui/background/" .. AllMapXMLInfo[tostring(CurrentPageIndex)].bgUrl
    XCLOG( "CurrentBackground src is " .. imgSrc)
    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( imgSrc )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)
    
    ChangeBackgroundType( BGTypePVEBattle )
    --切换当前背景类型：主界面、选关、PVP
--    local bos2 = ByteArrayOutputStream()
--    bos2:writeInt( "png/ui/background/chapter1.png" )
--    local bis2 = OutputStreamToInputStream( bos2 )
--    XCLOG( "EVENT_CHANGE_VIEW_BACKGROUND  Enter BattleMainWindow OnChapterPressed")
--	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND, bis2, "UIMainView")
	
	if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20402 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20602 )
	end
end

function OnUnableChapterPressed( self )
	ShowFloatMessageGroup( GetMultiLang( "ml_BattleMainWindow&&IncongruentLevel"), 1.0 )
end

function OnGoBackButtonPressed( self )
    --local bos = ByteArrayOutputStream()
    --bos:writeUTF8( "HomeWindow" )
    --bos:writeBool( true )
    --bos:writeBool( false )
    --local bis = OutputStreamToInputStream( bos )
    --sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    ChangeBackgroundType( BGTypeMain )
--    local bos2 = ByteArrayOutputStream()
--    bos2:writeUTF8( "png/ui/background/main_base.png" )
--    local bis2 = OutputStreamToInputStream( bos2 )
--    XCLOG( "EVENT_CHANGE_VIEW_BACKGROUND  Enter BattleMainWindow OnChapterPressed")
--	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND, bis2, "UIMainView")
--    MainWindow:setDelayEvent( SHOW_BLACK_SCREEN_DURATION, "ShowHeaderAndDock", 0)
end

function OnGoToEliteBattlWindowPressed( self )
--	local bos = ByteArrayOutputStream()
--    bos:writeUTF8( "EliteBattleWindow" )
--    bos:writeBool( true )
--    bos:writeBool( true )
--    local bis = OutputStreamToInputStream( bos )
--    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        local bos = ByteArrayOutputStream()
        local contentInfo = GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value )
        bos:writeUTF8( contentInfo )
        bos:writeInt( 1 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")

    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "EliteBattleWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        
        sendBuiltInStatEvent( 50305 )
    end
end

function OnGoToWeeklyActivityBattlWindowPressed( self )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        local bos = ByteArrayOutputStream()
        local contentInfo = GetMultiLang2( "ml_HomeWindow&&weeklyActivityLevelLockTip", 1, tmpInfo.value )
        bos:writeUTF8( contentInfo )
        bos:writeInt( 1 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "WeeklyActivityBattleWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        
        sendBuiltInStatEvent( 50306 )
    end
end

function OnSelectBattleType ( self )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SelectBattleWindow" )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    MainWindow:setDelayEvent( SHOW_BLACK_SCREEN_DURATION, "ShowHeader", 0)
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

function PlayBGMusic()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(BGMusicSrcs["SelectBattle"] )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
end

function ShowNewHuimuEffect()
	--获取最新回目的信息
	XCLOG( "AllMapXMLInfo is " .. json4lua_encode(AllMapXMLInfo) )
	XCLOG( "CurrentPage Num is " .. CurrentPageIndex)
	XCLOG( "NewChapterIndex is " .. NewChapterIndex)
	local tmpMapPosInfo = AllMapXMLInfo[ tostring(CurrentPageIndex) ].pos
	local currPosInfo = tmpMapPosInfo[NewChapterIndex]
	XCLOG( "Current Pos info is " .. json4lua_encode(currPosInfo ))
	
	ParticleContainer:deleteAllSubView()
    local SubContainer = AddView(ParticleContainer, tag, -320, -320, 640, 640, true, false)
--    if (TmpScale ~= nil) then
--        SubContainer:setRenderScale(TmpScale)
--    else
        SubContainer:setRenderScale(1)
--    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView")
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
--    if (offX ~= nil) then
--        TmpParticle:setPosition(320 + offX, 320 + offY)
--    else
        TmpParticle:setPosition(320, 320)
--    end
    TmpParticle:setParticleAciton( "UI-xintukaiqi" )
    TmpParticle:setParticleLoop(1)
    TmpParticle:setHide(false)
    TmpParticle:setParticleCallbackWithUserData( "OnEffectPlayedComplete", 0)

	ParticleContainer:setPosition( currPosInfo[1]+ChapterItemWidth/2, currPosInfo[2]+ChapterItemHeight/2 )
    ParticleContainer:setHide(false)
    
    WaitingToShowNewHuimuEffect = false
end

function OnEffectPlayedComplete()
	XCLOG("Enter OnEffectPlayedComplete")
	ParticleContainer:setHide(true)
end

--闪动的左右箭头
function InitButtonTimer()
    ButtonTimerFlag = 1
    FriendListTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            ScrollUpBtnTable[i]:setHide(false)
            ScrollDownBtnTable[i]:setHide(false)
        else
            ScrollUpBtnTable[i]:setHide(true)
            ScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

function OnScrollUpClicked( self )
	MapPageView:gotoPrevPage()
end

function OnScrollDownClicked( self )
	if StartResourceAddonCheck(kResourceAddonTypeChapter)==false then
		--弹出提示下载地图资源包的面板
		ShowDownLoadTip( kResourceAddonTypeChapter )
		return
	end
	MapPageView:gotoNextPage()
end

--更改背景类型
function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function CheckWeeklyBattleTimeLeft()
	local activeMissionIds = {}
	local json = DataCenterGetUserArchiveObjectMemberKeys( "map_huimu" );
	local keys = json4lua_decode( json )
	
	local keyLength = #keys
	local huimuId = nil
	local tmpMissions = nil
	local tmpMissionType = nil
	for i=1, keyLength do
		huimuId = tonumber(keys[i])
		json = DataCenterGetUserArchiveObjectString( "map_huimu&&" .. huimuId .. "&&missions")
		XCLOG( "Huimu Info is " ..  json )
		tmpMissions = json4lua_decode( json )
		
		json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. tmpMissions[1] .. "&&type" )
		XCLOG( "Current Guanqia Info is " .. json )
		tmpMissionType = json4lua_decode( json )
		if tmpMissionType==5 then
			local tmpLength = #tmpMissions
			for n=1, tmpLength do
				if IsMissionAvailable( tmpMissions[n] ) then
					table.insert( activeMissionIds, tmpMissions[n] )
				end
			end
		end
	end
	
	local TimesLeft = 0
	local tmpAllBattleTimes = 0
	local tmpBattleAttackedTimes = 0
	local tmpBattleBuyedTimes = 0
	local tmpAttackTimesLeft = 0
	local activeIdLength = #activeMissionIds
	for i=1, activeIdLength do
		tmpAllBattleTimes = AllBattleTimes( activeMissionIds[i] )
		tmpBattleBuyedTimes = MissionBuyedTimes( activeMissionIds[i] )
		tmpBattleAttackedTimes = BattleAttackedTimes( activeMissionIds[i] )
		tmpAttackTimesLeft = tmpAllBattleTimes + tmpBattleBuyedTimes - tmpBattleAttackedTimes
		TimesLeft = TimesLeft+tmpAttackTimesLeft
	end
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level" )
	local currLevel = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
	local tmpInfo = json4lua_decode( json )
	XCLOG( "TimesLeft is " .. TimesLeft)
	if WeeklyBattleTimesLeftTipId==nil then
		WeeklyBattleTimesLeftTipId = CreateRedPointView( MainWindow_WeeklyTaskAttackCountLeftBG, TimesLeft )
	else
		ChangeRedPointNumByViewId( WeeklyBattleTimesLeftTipId, TimesLeft)  
	end
--	if TimesLeft>0 and currLevel>=tmpInfo.value then
--		MainWindow_WeeklyTaskAttackCountLeftBG:setHide( false )
--		MainWindow_WeeklyTaskAttackCountLeftTf:setHide( false )
--		MainWindow_WeeklyTaskAttackCountLeftTf:setText( TimesLeft )
--	else
--		MainWindow_WeeklyTaskAttackCountLeftBG:setHide( true )
--		MainWindow_WeeklyTaskAttackCountLeftTf:setHide( true )
--	end
end

---关卡是否可打
function IsMissionAvailable( missionId )
	local isAvailable = true
	
	---等级限制
	local levelRequiredJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&requireLevel");
	if levelRequiredJson~=nil then
		local levelRequired = json4lua_decode( levelRequiredJson )
		local currLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level" )
		local currLevel = json4lua_decode( currLeveljson )
		if currLevel<levelRequired then
			isAvailable = false
			return isAvailable
		end
	end
	
	---前置关卡
	local preMissionJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&preMission");
	if preMissionJson~=nil then
		XCLOG( "mission id : " .. missionId .. " pre Mission : " .. preMissionJson)
		local preMissionId = json4lua_decode( preMissionJson )
		if preMissionId>0 then
			--有前置任务
			local preMissionStarLvJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. preMissionId .. "&&starLv" );
			if preMissionStarLvJson~=nil and preMissionStarLvJson~="" then
				XCLOG( "preMissionStarLv .. " .. preMissionStarLvJson)
				local preMissionStarLv = json4lua_decode( preMissionStarLvJson )
				if preMissionStarLv<=0 then
					isAvailable = false
					return isAvailable
				end
			else
				isAvailable = false
				return isAvailable
			end
		end
	end
	
	---开启时间
	local missionTypeJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&type");
	local missionType = json4lua_decode( missionTypeJson )
	if missionType==5 then
		if IsInWeeklyActivityTime(missionId)==false then
			isAvailable = false
			return isAvailable
		end
	end
	
	if isAvailable==true then
		XCLOG( "Mission Available")
	else
		XCLOG( "Mission Unavailable")
	end
	return isAvailable
end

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

--指定关卡可以攻击的总次数
function AllBattleTimes( missionId )
	local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
	local missionInfo = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&vipPoint" )
	local vipPoint = json4lua_decode( json )
	local vipLevel = DataCenterVipExp2Level( vipPoint )
	local allTimes = 0
	local vipAddOnCount = 0
--	if missionInfo.type==3 then
--		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&eliteMissionCount" )
--		vipAddOnCount = json4lua_decode( json )
--	elseif missionInfo.type==4 then
--		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityMissionCount" )
--		vipAddOnCount = json4lua_decode( json )
--	elseif missionInfo.type==5 then
--		json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. vipLevel .. "&&activityWeeklyMissionCount" )
--		vipAddOnCount = json4lua_decode( json )
--	end
	allTimes = missionInfo.attackLimit + vipAddOnCount
	return allTimes
end

function MissionBuyedTimes( missionId )
	local buyedTimes = 0
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. missionId .. "&&buyCount" )
--	XCLOG( "Mission dataStr is " .. DataCenterGetUserArchiveObjectString( "user_mission&&data&&" .. missionId ) )
	if json~=nil then
		XCLOG( "Mission dataStr is " .. json  )
		buyedTimes =json4lua_decode( json )
	end
	return buyedTimes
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

-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
GuideEditEnding = false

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
	XCLOG( "Enter IntoGuideMode GuideStep : " .. GuideStep )
    if GuideStep == GUIDE_BATTLE_SECOND or GuideStep ==GUIDE_BATTLE_THIRD then
    	XCLOG( "Enter IntoGuideMode 1" )
		if ChapterViews["1001"]~=nil then
			XCLOG( "Enter IntoGuideMode 2" )
			local tx, ty, tw, th, tcx, tcy = GetTargetPos( ChapterViews["1001"])
	        RookieGuideRegisterGroup("BattleMainWindow")
	        
	        RookieGuideSetMode4Target( ChapterViews["1001"], false )
	        RookieGuideShowMaskMode4(tx, ty, tw, th,false)
	        -- RookieGuideSetupDescMark(0,tcx, ty,"请点击","Default-24",24,"ffffffff")
	    	RookieGuideShowFingerTip(tcx, ty)
	        MapPageView:disableFlipPages()
	        
--	        RookieGuideRegisterGroup("HomeWindow")
--        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainBattleButton)
--        RookieGuideShowMaskMode4( tx, ty, tw, th,false )
--        RookieGuideSetMode4Target( MainBattleButton, false )
----        RookieGuideSetupDescMark( 0,tcx, ty,"请点击","Default-24",24,"ffffffff" )
--		RookieGuideShowFingerTip(tcx, ty)
--        BattleButtonBarPageView:disableFlipPages()
		end
    end
end

function ShowFingerOnNewestChapter()
	if GuideStep<GUIDE_FINAL_STEP then
		return
	end
	--弱引导
	if WeekGuideShown==false then
		XCLOG( "Show Finger")
		--还没有领取过第一章的通关奖励，弱引导指向第一章的箱子
		if CurrentPageIndex==1 then
			local chapterInfo = GetChapterInfoById( "1001" )
			if chapterInfo~=nil and chapterInfo.allMissionComplete==true then
				if chapterInfo.rewardGotFlag~=5 then
					--奖励没领完
					if RewardButtonViews[ tostring(chapterInfo.id) ]~=nil then
						local tx, ty, tw, th, tcx, tcy = GetTargetPos( RewardButtonViews[ tostring(chapterInfo.id) ] )
						RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
						WeekGuideShown = true
						return
					end
				end
			end
		end

		--指向最新章节 
		local levelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local userLevel = json4lua_decode( levelJson )
		if userLevel<WeekGuideMaxLevel and GuideStep>GUIDE_UPGRADE_HERO then
			local tx, ty, tw, th, tcx, tcy = GetTargetPos( ChapterViews[tostring(NewChapterId)] )
			RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
--			RookieGuideShowFingerTipSolo( tcx, ty )
			WeekGuideShown = true
		end

	end 
end


-- *************************************************
-- 资源包下载相关逻辑 start
-- *************************************************

-- 显示 是否下载资源的提示面板/资源下载失败后是否重新下载面板
function ShowDownLoadTip( tipType )
	--弹出提示资源下载的面板
	local bos = ByteArrayOutputStream()							
	bos:writeUTF8( "BattleMainWindow" )
	bos:writeInt( tipType )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SHOW_RESOURCE_DOWN_LOAD_TIP, bis, "MessageLayer" )
end

-- 确定开始资源下载
function OnDownLoadResourceConfirmed()
	XCLOG( "Enter OnDownLoadResourceConfirmed" )
	if CheckResourceAddonJobState(kResourceAddonTypeChapter)==false then
		-- 校验之前是否点击过下载
		SetupUserAddonPreference(kResourceAddonTypeChapter,OnSetupUserAddonPreferenceCallback )
	else
		DownloadResourceAddon(false, true, false)
	end
end

-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback( success )
	XCLOG( "Enter OnSetupUserAddonPreferenceCallback ")
	if success==true then
		--成功，开始下载
		DownloadResourceAddon(false, true, false) 
	else
		--失败
		ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 1 )
	end
end

--资源下载完成
function OnDownLoadResourceComplete()
	XCLOG( "Enter OnDownLoadResourceComplete" )
	--进行资源校验
	if CheckResourceAddonFlagFromStorage(kResourceAddonTypeChapter)==false then
		--校验失败，提示玩家重新下载
		ShowDownLoadTip( kResourceAddonTypeChapterFailed )
		-- ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_download_pack_check_failed") )
		return
	end

	--重刷地图
	MapPageView:deleteAllPages();
	UpdateMapInfo()
	-- MapPageView:gotoNextPage()
end

-- 空回调，当用小号玩游戏时请求后台后回调用
function OnSetupUserAddonPreferenceCallbackNoCheck( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallbackNoCheck")
end
-- *************************************************
-- 资源包下载相关逻辑 end
-- *************************************************
























