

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

ElementTaskBGSrcs = {}
ElementTaskBGSrcs[1] = "png/ui/windows/ElementActivityWindow/element_background_fire.png"
ElementTaskBGSrcs[2] = "png/ui/windows/ElementActivityWindow/element_background_water.png"
ElementTaskBGSrcs[3] = "png/ui/windows/ElementActivityWindow/element_background_thunder.png"
ElementTaskBGSrcs[4] = "png/ui/windows/ElementActivityWindow/element_background_light.png"
ElementTaskBGSrcs[5] = "png/ui/windows/ElementActivityWindow/element_background_dark.png"

ElementTypeSmallIconSrcs = {}
ElementTypeSmallIconSrcs[1] = "png/ui/icons/element_fire.png"
ElementTypeSmallIconSrcs[2] = "png/ui/icons/element_water.png"
ElementTypeSmallIconSrcs[3] = "png/ui/icons/element_thunder.png"
ElementTypeSmallIconSrcs[4] = "png/ui/icons/element_light.png"
ElementTypeSmallIconSrcs[5] = "png/ui/icons/element_dark.png"

ElementTypeBigIconSrcs = {}
ElementTypeBigIconSrcs[1] = "png/ui/windows/ElementActivityWindow/element_icon_fire.png"
ElementTypeBigIconSrcs[2] = "png/ui/windows/ElementActivityWindow/element_icon_water.png"
ElementTypeBigIconSrcs[3] = "png/ui/windows/ElementActivityWindow/element_icon_thunder.png"
ElementTypeBigIconSrcs[4] = "png/ui/windows/ElementActivityWindow/element_icon_light.png"
ElementTypeBigIconSrcs[5] = "png/ui/windows/ElementActivityWindow/element_icon_dark.png"

BattleDescriptionKeys = {}
BattleDescriptionKeys[1] = "ml_ElementActivityWindow&&battle_description_1"
BattleDescriptionKeys[2] = "ml_ElementActivityWindow&&battle_description_2"
BattleDescriptionKeys[3] = "ml_ElementActivityWindow&&battle_description_3"
BattleDescriptionKeys[4] = "ml_ElementActivityWindow&&battle_description_4"
BattleDescriptionKeys[5] = "ml_ElementActivityWindow&&battle_description_5"

RecommandTipRightPartKeys = {}
RecommandTipRightPartKeys[1] = "ml_ElementActivityWindow&&recommand_tip_right_part_1"
RecommandTipRightPartKeys[2] = "ml_ElementActivityWindow&&recommand_tip_right_part_2"
RecommandTipRightPartKeys[3] = "ml_ElementActivityWindow&&recommand_tip_right_part_3"
RecommandTipRightPartKeys[4] = "ml_ElementActivityWindow&&recommand_tip_right_part_4"
RecommandTipRightPartKeys[5] = "ml_ElementActivityWindow&&recommand_tip_right_part_5"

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
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	
	AnimationOnShow()
	UpdateBattleInfo()
	UpdateRankInfo()
	UpdateMyRewardInfo()
	UpdateRankRewardView()
	UpdateTeamInfo()
	
	RequestMyRankData()
	UpdateStartBattleButtonLabel()
	ChangeBackgroundType( BGTypePVEBattle )
	ShowClickToEditLabelAnimation()
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
	RulePanelView:setHide( true )
	StopClickToEditLabelAnimation()
end

function onLoad()
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    WindowInitialization()
    
    thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function WindowInitialization()
	LeftPartView = MainWindow_TopLeftPanel
	RightPartView = MainWindow_TopRightPanel
	TaskInfoContainer = MainWindow_TopRightPanel_TaskInfoContainer
	
	CurrentElementTaskBG = MainWindow_TopRightPanel_TaskInfoContainer_CurrentElementTaskBG
	CurrentELementType = MainWindow_TopRightPanel_TaskInfoContainer_CurrentELementType
	BattleDescriptionTf = MainWindow_TopRightPanel_TaskInfoContainer_BattleDescriptionTf
	RecommandRichText = MainWindow_TopRightPanel_TaskInfoContainer_RecommandRichText
	CurrentTeamView = MainWindow_TopRightPanel_TaskInfoContainer_CurrentTeamView
	
	TodayTaskWinnedTf = MainWindow_TopRightPanel_TaskInfoContainer_TodayTaskWinnedTfCenterPart
	TodayStarWinnedTf = MainWindow_TopRightPanel_TaskInfoContainer_TodayStarWinnedTfCenterPart
	TodayRankTf = MainWindow_TopRightPanel_TaskInfoContainer_TodayRankTfCenterPart
	BestTaskWinnedTf = MainWindow_TopRightPanel_TaskInfoContainer_BestTaskWinnedTfCenterPart
	BestStarWinnedTf = MainWindow_TopRightPanel_TaskInfoContainer_BestStarWinnedTfCenterPart
	BestRankTf = MainWindow_TopRightPanel_TaskInfoContainer_BestRankTfCenterPart
	
	
	CurrentTaskWinnedRewardContent = MainWindow_TopRightPanel_TaskInfoContainer_CurrentTaskWinnedRewardContent
	CurrentRankRewardContent = MainWindow_TopRightPanel_TaskInfoContainer_CurrentRankRewardContent
	
--	TodayChallengeTimesContentTf = MainWindow_TopRightPanel_TaskInfoContainer_TodayChallengeTimesContentTf
	
	BestRecordTf = MainWindow_TopRightPanel_TaskInfoContainer_BestRecordTf
	ChallengeStartTaskTf = MainWindow_TopRightPanel_TaskInfoContainer_ChallengeStartTaskTf
	StartBattleButtonTf = MainWindow_TopRightPanel_TaskInfoContainer_StartBattleBtnContent
	
	RulePanelView = MainWindow_RulePanelView
	RuleContainer = MainWindow_RulePanelView_RuleContainer
	BuildRulePanelView()
	
	MainWindow_TopRightPanel_TaskInfoContainer_ClickToEditTeamTf:setText( GetMultiLang( "ml_ElementActivityWindow&&click_to_eidt_team") )
	MainWindow_TopRightPanel_TaskInfoContainer_TodayTaskWinnedTfLeftPart:setText( GetMultiLang( "ml_ElementActivityWindow&&challenge_succeed") )
	MainWindow_TopRightPanel_TaskInfoContainer_TodayTaskWinnedTfRightPart:setText( GetMultiLang("ml_ElementActivityWindow&&task") )
	MainWindow_TopRightPanel_TaskInfoContainer_TodayStarWinnedTfLeftPart:setText( GetMultiLang("ml_ElementActivityWindow&&star_earned") )
	MainWindow_TopRightPanel_TaskInfoContainer_TodayRankTfLeftPart:setText( GetMultiLang("ml_ElementActivityWindow&&current_rank") )
	MainWindow_TopRightPanel_TaskInfoContainer_TodayRankTfRightPart:setText( GetMultiLang("ml_ElementActivityWindow&&position") )

	MainWindow_TopRightPanel_TaskInfoContainer_BestTaskWinnedTfLeftPart:setText( GetMultiLang( "ml_ElementActivityWindow&&challenge_succeed") )
	MainWindow_TopRightPanel_TaskInfoContainer_BestTaskWinnedTfRightPart:setText( GetMultiLang("ml_ElementActivityWindow&&task") )
	MainWindow_TopRightPanel_TaskInfoContainer_BestStarWinnedTfLeftPart:setText( GetMultiLang("ml_ElementActivityWindow&&star_earned") )
	MainWindow_TopRightPanel_TaskInfoContainer_BestRankTfLeftPart:setText( GetMultiLang("ml_ElementActivityWindow&&current_rank") )
	MainWindow_TopRightPanel_TaskInfoContainer_BestsRankTfRightPart:setText( GetMultiLang("ml_ElementActivityWindow&&position") )

	MainWindow_TopRightPanel_TaskInfoContainer_CurrentTaskWinnedRewardTitle:setText( GetMultiLang("ml_ElementActivityWindow&&challenge_reward") )
	MainWindow_TopRightPanel_TaskInfoContainer_CurrentRankRewardTitle:setText( GetMultiLang("ml_ElementActivityWindow&&rank_reward") )

	MainWindow_TopRightPanel_GoToRankButtonView_GoToRankButtonText:setText( GetMultiLang("ml_HeroAltarWindow&&rank_btn") )

	MainWindow_TopLeftPanel_Title:setText( GetMultiLang("ml_ElementActivityWindow&&element_activity_window_title") )
	AnimateOnShowInitialization()
	
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
   		ClearAll()
   		
   	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function ClearAll()

end

-- *************************************************
-- 更新显示信息
-- *************************************************
function UpdateBattleInfo()
	local currTypeIndex = GetCurrentDayBattleElementByServerTime()
	XCLOG( "currTypeIndex : " .. currTypeIndex )
	thisGroup:RetainImage( ElementTaskBGSrcs[currTypeIndex] )
	thisGroup:RetainImage( ElementTypeSmallIconSrcs[currTypeIndex] )
	thisGroup:RetainImage( ElementTypeBigIconSrcs[currTypeIndex] )
	
	CurrentElementTaskBG:setImage( ElementTaskBGSrcs[currTypeIndex] )
	XCLOG( "ElementTaskBGSrcs : " .. ElementTaskBGSrcs[currTypeIndex] )
	CurrentELementType:setImage( ElementTypeBigIconSrcs[currTypeIndex] )
	XCLOG( "ElementTypeBigIconSrcs : " .. ElementTypeBigIconSrcs[currTypeIndex] )
	local descriptionKey = BattleDescriptionKeys[currTypeIndex]
	XCLOG( "descriptionKey : " .. descriptionKey )
	BattleDescriptionTf:setText( GetMultiLang(descriptionKey) )
	RecommandRichText:rtClear()
	RecommandRichText:rtAppendText( GetMultiLang("ml_ElementActivityWindow&&recommand_tip_left_part") , "Default-20", 20, "ffffffff", "" )
	RecommandRichText:rtAppendImage( ElementTypeSmallIconSrcs[currTypeIndex],35,35 )
	local recommandTipRightPartKey = RecommandTipRightPartKeys[currTypeIndex]
	XCLOG( "recommandTipRightPartKey : " .. recommandTipRightPartKey )
	RecommandRichText:rtAppendText( GetMultiLang( recommandTipRightPartKey ) , "Default-20", 20, "ffffffff", "" )
end

function UpdateTeamInfo()
	UpdateTeamData()
	
	CurrentTeamView:deleteAllSubView()
	local TeamListOffsetX = 3
	local TeamListOffsetY = 0
	local TeamListGapX = 1
	local TeamListGapY = 0
	local TeamItemWidth = 105
	local TeamItemHeight = 105
	local currTeamLength = 5
	
	for i=1,currTeamLength do
		AddItemToTeamList( CurrentTeamView, TeamInfos[i], i, TeamListOffsetX, TeamListOffsetY, TeamItemWidth, TeamItemHeight,false )
		TeamListOffsetX = TeamListOffsetX + TeamItemWidth + TeamListGapX
	end
	
end

function UpdateTeamData()
	TeamInfos = nil
	TeamInfos = {};
	local json = nil
	local tmpInfo = nil
	
	local teamInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&data");
	XCLOG( "teamInfoStr : " .. teamInfoStr)
	if teamInfoStr==nil or teamInfoStr=="" then
		return
	end
	local teamInfo = json4lua_decode( teamInfoStr );
	
	local currTeamIdJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	XCLOG( "currTeamIdJson : " .. currTeamIdJson )
	local currTeamId = json4lua_decode( currTeamIdJson )
	local currTeamId = tonumber( currTeamId )
	local teamIndex = currTeamId+1
	XCLOG( "teamIndex : " .. teamIndex )
	
	local currTeamInfo = teamInfo[ teamIndex ]
	XCLOG( "currTeamInfo : " .. json4lua_encode(currTeamInfo) )
	local teamAmount = #teamInfo;
	
	local tmpTeamInfo = nil
	local tmpCardXMLInfoStr = nil
	local tmpCardXMLInfo = nil
	local tmpCardId = nil
	local cardAmount = #currTeamInfo
	for n=1,cardAmount do
		if currTeamInfo[n]~=0 then
			local tmpCardData = json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. currTeamInfo[n]))
			tmpCardId = tmpCardData.cardId
			tmpCardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. tmpCardId );
			tmpCardXMLInfo = json4lua_decode( tmpCardXMLInfoStr )
			TeamInfos[n] = {}
			TeamInfos[n].id = currTeamInfo[n]
			TeamInfos[n].heroId = tostring( tmpCardId );
			TeamInfos[n].heroName = tmpCardXMLInfo.resID;
			TeamInfos[n].elementAttr = tmpCardXMLInfo.elementAttr
			TeamInfos[n].starLevel = tmpCardXMLInfo.starLevel
			TeamInfos[n].maxStarLevel = tmpCardXMLInfo.maxStarLevel
			TeamInfos[n].talent = tmpCardXMLInfo.talent
			local kungfuAwake = 1
			if tmpCardData.kungfu ~= nil then
				kungfuAwake = tmpCardData.kungfu.awake
			end
			TeamInfos[n].kungfuAwake = kungfuAwake
			if tmpCardXMLInfo.leaderSkillId>0 then
				json = DataCenterGetUserArchiveObjectString( "skill_leader&&" .. tmpCardXMLInfo.leaderSkillId );
				TeamInfos[n].leaderSkillId = tmpCardXMLInfo.leaderSkillId
			end
			
			if n==1 then
				XCLOG( "Leader id is " ..TeamInfos[n].id )
				TeamInfos[n].isLeader = true
			else
				TeamInfos[n].isLeader = false
			end
		end
	end
end

function AddItemToTeamList( container, itemInfo,itemIndex,listOffsetX, listOffsetY, itemWidth, itemHeight, isFriend )
	local BaseView = AddView( container, itemIndex, listOffsetX, listOffsetY, itemWidth, itemHeight, true, false )
	local BgImageUrlStartPart = "png/ui/frames/"
	local BgImageUrlEndPart = "_bg.png"
	local MaskImageUrlStartPart = "png/ui/frames/"
	local MaskImageUrlEndPart = "_frame.png"
	local ButtonView = nil
	if itemInfo~=nil then
		XCLOG("sssyyy itemInfo:" .. tostring(json4lua_encode(itemInfo)))
		local HeroImageSrc = "png/role/" .. RoleResIDFilter(itemInfo.heroName) .. "/portrait/" .. "3.png"
		local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( itemInfo.talent )
		AddImageView(BaseView, "bg", 3, 3, 100, 100, false, false, false, qualityTypeBGUrl )
		AddImageView(BaseView, "headerImage", 4, 4, 97, 97, false, false, false,HeroImageSrc  )
		AddImageView(BaseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl )
--		local tmpButtonView = AddButtonView(BaseView, "button", 0, 0, itemWidth, itemHeight, "OnGoBackButtonPressed", "", 0, 0, false, "", "", "")
--		tmpButtonView:setDefaultClick(false)
		AddImageView(BaseView, "elementType", 4, 4, 17, 17, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[itemInfo.elementAttr] .. ".png")

		local HeroKungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(BaseView, "kungfu", 22, 3, 19, 19)
	    SetHeroPracticeInternalBadgeImages(HeroKungfuInteralIcon, itemInfo.kungfuAwake)

		local bottomView = AddView( BaseView, "bottomView", 0, 88, 105, 19, true, false )
		AddHeroStarsToContainer( bottomView, itemInfo  )
	else
		AddImageView(BaseView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/hero_frame_empty.png")
		local tmpButtonView = AddButtonView(BaseView, "button", 0, 0, itemWidth, itemHeight, "OnTeamCellPressed", "", 0, 0, false, "", "", "")
		tmpButtonView:setDefaultClick(false)
	end
end

function AddHeroStarsToContainer( containerView, itemInfo )
	XCLOG( "Enter AddHeroStarsToContainer")
	containerView:deleteAllSubView()
	local containerWidth = containerView:getWidth()
	local containerHeight = containerView:getHeight()
	
	local currStarLevel = itemInfo.starLevel
	local maxStarLevel = itemInfo.maxStarLevel
	
	
	local startImageWidth = 18
	local starImagesWidth 
	if maxStarLevel > 5 then
		starImagesWidth = 5 * startImageWidth
	else
		starImagesWidth = maxStarLevel * startImageWidth
	end
	local currStarX =  int( ( containerWidth - starImagesWidth ) / 2 )
	if currStarLevel < 6 then
		if maxStarLevel > 5 then
			maxStarLevel = 5
		end
		for i=1, currStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
			currStarX = currStarX + 18
		end
	
		for i=currStarLevel+1, maxStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/big_star_off.png" )
			currStarX = currStarX + 18
		end
	else
		currStarLevel = currStarLevel - 5 
		for i=1,5 do
			if i <= currStarLevel then
				AddImageView(containerView, "herostar", currStarX, -7, 25, 26, false, false, false,"png/ui/icons/big_star_on.png" )
				currStarX = currStarX + 18
			else
				AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
				currStarX = currStarX + 18
			end
		end
	end
end

function UpdateRankInfo()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission");
	XCLOG( "element_mission : " .. json )
	local currTypeIndex = GetCurrentDayBattleElementByServerTime()
	
	local bestMissionNum = GetBestMissionNum( currTypeIndex )
	local bestStarNum = GetBestStarNum( currTypeIndex )
	local bestRank = GetBestRank( currTypeIndex )
	
	BestTaskWinnedTf:setText( bestMissionNum )
	BestStarWinnedTf:setText( bestStarNum )
	BestRankTf:setText( bestRank )
	
	--当前最好通关战绩、今天跳过战绩
	if bestMissionNum<=1 then
		ChallengeStartTaskTf:setHide( true )
		BestRecordTf:setHide( true )
	else
		ChallengeStartTaskTf:setHide( false )
		BestRecordTf:setHide( false )
		json = DataCenterGetUserArchiveObjectString( "global_setting&&elementMissionSkipMission" )
		local info = json4lua_decode( json )
		local todayChallengeStartMission = bestMissionNum-info.value
		if todayChallengeStartMission<1 then
			todayChallengeStartMission = 1
		end	
		ChallengeStartTaskTf:setText( GetMultiLang2( "ml_ElementActivityWindow&&current_challenge_start", 1,todayChallengeStartMission ) )
		BestRecordTf:setText( GetMultiLang2( "ml_ElementActivityWindow&&best_record_bottom", 1, bestMissionNum ) )
	end
	
	
	
	local maxMission = GetCurrentMissionNum()
	local maxStarNum = GetCurrentStarNum()
	local rank = GetCurrentRank()
	
	TodayRankTf:setText( rank )
	TodayTaskWinnedTf:setText( maxMission )
	TodayStarWinnedTf:setText( maxStarNum )
	XCLOG( "Exit UpdateRankInfo ")
end

function UpdateMyRewardInfo()
	--显示排名奖励
	local rank = GetCurrentRank()
	local json = DataCenterGetUserArchiveObjectString( "element_rank&&" .. rank );
	if json~=nil then
		local rankRewardInfo = json4lua_decode( json )
		XCLOG( "rankRewardInfo json " .. json )
		local rankRewardContent = ""
		local tmpItemId = nil
		local tmpItemName = nil
		for key, value in pairs(rankRewardInfo.rewards) do
			tmpItemId = value.id
			json = DataCenterGetUserArchiveObjectString( "item_base&&" .. tmpItemId .. "&&name");
			tmpItemName = json4lua_decode( json )
			rankRewardContent = rankRewardContent .. tmpItemName .. "x" .. value.value .. " "
		end
		if rankRewardContent=="" then
			rankRewardContent = GetMultiLang( "ml_ElementActivityWindow&&rank_reward_default_content")
		end
		CurrentRankRewardContent:setText( rankRewardContent )
	else
		CurrentRankRewardContent:setText( GetMultiLang( "ml_ElementActivityWindow&&rank_reward_default_content") )
	end
	
	--显示通关奖励
	local currMissioNum = GetCurrentMissionNum()
	local json = DataCenterGetUserArchiveObjectString( "map_huimu&&5001&&missions");
	local allMissionIds = json4lua_decode( json )
	local length = #allMissionIds
	local currRewardInfo = {}
	
	local tmpTaskRewardJson = nil
	local tmpTaskRewardInfo = nil
	for i=1, currMissioNum do
		tmpTaskRewardJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. allMissionIds[i] .. "&&rewards" );
		if tmpTaskRewardJson~=nil then
			tmpTaskRewardInfo = json4lua_decode( tmpTaskRewardJson )
			for key , value in pairs(tmpTaskRewardInfo) do
				if currRewardInfo[value.id]==nil then
					currRewardInfo[value.id] = value.value
				else
					currRewardInfo[value.id] = currRewardInfo[value.id] + value.value
				end
			end
		end
	end
	
	local missionRewardContent = ""
	local tmpItemName = nil
	for key, value in pairs(currRewardInfo) do
		json = DataCenterGetUserArchiveObjectString( "item_base&&" .. key .. "&&name");
		tmpItemName = json4lua_decode( json )
		missionRewardContent = missionRewardContent .. tmpItemName .. "x" .. value .. " "
	end
	if missionRewardContent=="" then
		missionRewardContent = GetMultiLang( "ml_ElementActivityWindow&&mission_reward_default_content")
	end
	CurrentTaskWinnedRewardContent:setText( missionRewardContent)
end

function UpdateStartBattleButtonLabel()
	local challengeTimesLeft = ChallengeTimesLeft()
	if challengeTimesLeft>0 then
		StartBattleButtonTf:setText( GetMultiLang2("ml_ElementActivityWindow&&battle_times_left_title",1, challengeTimesLeft ) )
	else
		StartBattleButtonTf:setText( GetMultiLang("ml_ElementActivityWindow&&has_challenged_today") )
	end
--	local currTypeIndex = GetCurrentDayBattleElementByServerTime()
--	local skipNum = GetBattleSkipNum( currTypeIndex )
--	if skipNum>0 then
--		StartBattleButtonTf:setText( GetMultiLang2("ml_ElementActivityWindow&&battle_times_left_title"),1, skipNum )
--	else
--		StartBattleButtonTf:setText( GetMultiLang("ml_ElementActivityWindow&&start_battle_button_default") )
--	end
end

function UpdateRankRewardView()
	
end


function BuildRulePanelView()
	local panelWidth = RuleContainer:getWidth()
	local panelHeight = RuleContainer:getHeight()
	local lineWidth = 394
	local labelWidth = 470
	local currOffsetY = 10
	--创建规则
	AddImageView( RuleContainer, "ruleTitleBG", (panelWidth-lineWidth)/2, currOffsetY, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png" )
	AddLabelView( RuleContainer, "ruleTitle", 0, currOffsetY, panelWidth, 35, AlignCenter, "Default-24", 24, ffffffff, false, GetMultiLang("ml_ElementActivityWindow&&rule_title") )
	currOffsetY = currOffsetY + 40
	
	local richText = AddRichTextView( RuleContainer, "ruleContent", (panelWidth-labelWidth)/2 , currOffsetY, labelWidth, 350, false, "Default-20", 20, "ffffffff", false," " )
	richText:rtClear()
	local content = GetMultiLang("ml_ElementActivityWindow&&rule_1")
	XCLOG( "rule_1 : " .. content)
	richText:rtAppendText( content, "Default-20", 20, "ffffffff"  )
	XCLOG( "richText 1")
	richText:rtAppendText( GetMultiLang("ml_ElementActivityWindow&&rule_2"), "Default-20", 20 , "ffffffff")
	XCLOG( "richText 2")
	richText:rtAppendText( GetMultiLang("ml_ElementActivityWindow&&rule_3"), "Default-20", 20 , "ffffffff")
	XCLOG( "richText 3")
	richText:rtAppendText( GetMultiLang("ml_ElementActivityWindow&&rule_4"), "Default-20", 20 , "ffffffff")
	XCLOG( "richText 4")
--	richText:rtAppendText( GetMultiLang("ml_ElementActivityWindow&&rule_5"), "Default-20", 20 , "ffffffff")
	XCLOG( "richText 5")
	currOffsetY = currOffsetY + 370
	
	--创建奖励
	AddImageView( RuleContainer, "rewardTitleBG", (panelWidth-lineWidth)/2, currOffsetY, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png" )
	AddLabelView( RuleContainer, "rewardTitle", 0, currOffsetY, panelWidth, 35, AlignCenter, "Default-24", 24, ffffffff, false, GetMultiLang("ml_ElementActivityWindow&&all_rank_reward_title") )
	currOffsetY = currOffsetY + 40
	
	local json = DataCenterGetUserArchiveObjectString( "element_rank" );
	XCLOG( "element_rank : " .. json )
	local allRewardInfo = json4lua_decode( json )
	local allRewardInfoArray = {}
	for key, value in pairs(allRewardInfo) do
		table.insert( allRewardInfoArray, value )
	end
	local sortFunc = function(a,b) return a.rank<b.rank end 
	table.sort( allRewardInfoArray, sortFunc )
	local tmpRankInfo = nil
	local length = #allRewardInfoArray
	local itemWidth = 83
	local itemHeight = 83
	local rewardGapX = 5
	local rewardGapY = 10
	local currOffsetX = 128
	local tmpItemInfo = nil
	local tmpItemType = nil
	local tmpItemIcon = nil
	local tmpRewardInfo = nil
	for i=1, length do
		tmpRewardInfo = allRewardInfoArray[i]
		AddLabelView( RuleContainer, "rewardTitle" .. i  , 37, currOffsetY, 80, 25, AlignLeft, "Default-20", 20, ffffffff, false, GetMultiLang2("ml_ElementActivityWindow&&rank_reward_title",1,tmpRewardInfo.rank) )
		currOffsetX = 128
		for subKey, subValue in pairs(tmpRewardInfo.rewards) do
			json = DataCenterGetUserArchiveObjectString( "item_base&&" .. subValue.id .. "&&type" );
			tmpItemType = json4lua_decode( json )
			json = DataCenterGetUserArchiveObjectString( "item_base&&" .. subValue.id .. "&&icon" );
			tmpItemIcon = json4lua_decode( json )
			AddImageView( RuleContainer, "rewardIconBg" .. i .. subKey , currOffsetX, currOffsetY, itemWidth, itemHeight, false, false, false, "png/ui/generalBackground/reward_item_background.png" )
			AddImageView( RuleContainer, "rewardItemImage" .. i.. subKey , currOffsetX+5, currOffsetY+5, 72, 72, false, false, false, ITEM_TYPE_TO_RES_PATH[tmpItemType] .. tmpItemIcon )
			AddLabelView( RuleContainer, "rewardCount" .. i .. subKey  , currOffsetX, currOffsetY, 80, 25, AlignRight, "Default-20", 20, ffffffff, false, "x" .. subValue.value )
			AddLabelView( RuleContainer, "rewardCount" .. i .. subKey  , currOffsetX, currOffsetY, 80, 25, AlignRight, "Default-20", 20, ffffffff, false, "x" .. subValue.value )
			AddButtonView( RuleContainer,subValue.id , currOffsetX, currOffsetY, itemWidth, itemHeight, "OnRewardItemPressed" , "", 10, ffffffff, false, "", "", "", 1)
			currOffsetX = currOffsetX + itemWidth + rewardGapX
		end
		currOffsetY = currOffsetY + itemHeight + rewardGapY
	end
	RuleContainer:setSize( RuleContainer:getWidth(), RuleContainer:getHeight() )
end

-- *************************************************
-- 缓动处理
-- *************************************************

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)

end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideAnimationComplete", 0)
end

function OnHideAnimationComplete()
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
	WaitingToGoBack = false
end

-- *************************************************
-- 跟后台的数据交互
-- *************************************************

function RequestMyRankData()
	local DataTable = {}
    DataTable[1] = "Battle.getElementMissionCurrRank"
    DataTable[2] = {}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestRankDataComplete", 1)
end

function OnRequestMyRankDataComplete( msgid, is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

	if ec~=0 then
		ShowErrorCodeMessage( ec )
		return
	end
	
	if str~=nil then
		XCLOG( "str : " .. str )
		local info = json4lua_decode( str )
		DataCenterUpdateUserArchiveObject( "UserArchive&&element_mission&&rank", json4lua_encode( info.rank) ) 
		TodayRankTf:setText( tostring(info.rank) )
	end
end

function RequestBattleData()
	local currTypeIndex = GetCurrentDayBattleElementByServerTime()
	local bestMissionNum = GetBestMissionNum( currTypeIndex )
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&elementMissionSkipMission" )
	local skipInfo = json4lua_decode( json )
	local skipNum = bestMissionNum - skipInfo.value
	if skipNum<0 then
		skipNum = 0
	end
	
	local DataTable = {}
    DataTable[1] = "Battle.startElementMission"
    DataTable[2] = {skipNum}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBattleDataComplete", 1)
end
function OnRequestBattleDataComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	XCLOG( "OnRequestBattleDataComplete dataStr : " .. dataStr )
	if errorCode~=0 then
		if errorCode==-3 then
			XCLOG( "OnRequestBattleDataComplete 2")
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true )
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
   			local bos = ByteArrayOutputStream()
		    bos:writeUTF8( "正在刷新游戏数据，请稍后再试。" )
		    bos:writeInt( 2.5 )
		    local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer" )
		else
			XCLOG( "OnRequestBattleDataComplete 3")
			sendEvent( EVENT_HIDE_BLACK_SCREEN, nil ,"BlackScreen", true)
			sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer")
			local contentInfo = ""
		    contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
			ShowMessage( MainWindow, "requestTimeOutWindow", nil, contentInfo, nil, nil , RequestBattleData,"",false )
		end
        return
	end
	
	XCLOG( "OnRequestBattleDataComplete 4")
	--修改当前选中的队伍id
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
	
	XCLOG( "OnRequestBattleDataComplete 5")
	--打开战斗界面
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame",true)
	
	--判断是否打通过当前关卡
	local missionWinned = false
	
	XCLOG( "OnRequestBattleDataComplete 6")
	--获取当前关卡id
	json  = DataCenterGetUserArchiveObjectString( "map_huimu&&5001&&missions");
	local missionIds = json4lua_decode( json )
	local currTypeIndex = GetCurrentDayBattleElementByServerTime()
	local skipNum = GetBattleSkipNum( currTypeIndex )
	local currMissionId  = missionIds[skipNum+1]
	XCLOG( "currMissionId : " .. currMissionId)
	
	--将数据传给战斗模块
	XCLOG( "currMissionId : " .. currMissionId)
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( currMissionId )
    bos2:writeUTF8( 0 )
	bos2:writeUTF8( dataStr )
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )
	bos2:writeBool( missionWinned )
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_ELEMENT_BATTLE_INFO, bis2, "BattleMainFrame")
	
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
	
	--将战斗次数加1
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&count");
	local currCount = json4lua_decode( json )
	currCount = currCount +1
	DataCenterUpdateUserArchiveObject( "UserArchive&&element_mission&&count", json4lua_encode( currCount) )
end

-- *************************************************
-- 点击事件处理
-- *************************************************

function OnGoBackButtonPressed( self )
	AnimationOnHide()
end

function OnEditTeamButtonPressed( self )
	OpenWindow( "EditTeamWindow")
    ChangeBackgroundType( BGTypeMain )
end

function OnRewrdItemPressed( self )
	local itemId = self:getTag()
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	XCLOG( "desc is " .. desc)
	
	ShowToolTip( MainWindow, self, itemIconSrc, itemName, desc)
end

function OnGoToRuleWindowButtonPressed( self )
	XCLOG( "Enter OnGoToRuleWindowButtonPressed")
	
end

function OnStartBattleBtnPressed( self )
	if ChallengeTimesLeft()>0 then
		RequestBattleData()
	else
		ShowFloatMessage( GetMultiLang( "ml_SelectBattleWindow&&all_battle_count_used_cannot_buy"), 1 )
	end
end

function OnGoToRankButtonPressed( self )
--	OpenWindow( "PVEBattleRankWindow" )
	OpenWindow( "ElementBattleRankWindow" )
end

function OnRuleButtonPressed(self)
	RulePanelView:setHide( false )
	MainWindow_BG:setHide( false )
end

function OnClostRulePanelButtonPressed( self )
	RulePanelView:setHide( true )
	MainWindow_BG:setHide( true )
end

function OnRewardItemPressed( self )
	local itemId = self:getTag()
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	XCLOG( "desc is " .. desc)
	
--	MainView_ContiniouseLoginView_Detail_ItemImage:setImage( itemIconSrc )
--	MainView_ContiniouseLoginView_Detail_ItemInfoTitle:setText( itemName )
--	MainView_ContiniouseLoginView_Detail_ItemInfoDes:rtClear()
--    MainView_ContiniouseLoginView_Detail_ItemInfoDes:rtAppendText(desc, "Default-20", 20, "FFFFFFFF")
--	XCLOG( "Click " .. parentView:getTag())
	
	ShowToolTip(MainWindow, self, itemIconSrc, itemName, desc,nil,nil,nil,itemId)
end

--"点击可编辑队伍" 标识的呼吸效果
EditLabelCurrentAlpha = 255
EditLabelCompleteAlpha = 0
function OnClickToEditLabelAnimationComplete( ft,c,ud )
	--将开始和结束的alpha对调
	local tmpAlpha = EditLabelCurrentAlpha
	EditLabelCurrentAlpha = EditLabelCompleteAlpha
	EditLabelCompleteAlpha = tmpAlpha
	if StopAnimation==false then
		MainWindow_TopRightPanel_TaskInfoContainer_ClickToEditTeamTf:setAlphaTrans( EditLabelCurrentAlpha, EditLabelCompleteAlpha, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", "OnClickToEditLabelAnimationComplete", ud)
	end
end

function StopClickToEditLabelAnimation()
	StopAnimation = true
end

function ShowClickToEditLabelAnimation()
	StopAnimation = false
	OnClickToEditLabelAnimationComplete()
end
-- *************************************************
-- 工具方法
-- *************************************************

function OpenWindow( windowName, showBlackScreen, addtoStack )
	if addtoStack==nil then
		addtoStack = true 
	end
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( addtoStack )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function GetCurrentMissionNum()
	local maxMission = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&maxMission");
	if json~=nil then
		maxMission = json4lua_decode( json )
	end
	return maxMission
end

function GetCurrentStarNum()
	local maxStarNum = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&maxStarNum");
	if json~=nil then
		maxStarNum = json4lua_decode( json )
	end
	return maxStarNum
end

function GetCurrentRank()
	local rank = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&rank");
	if json~=nil then
		rank = json4lua_decode( json )
	end
	return rank
end

function GetBestMissionNum( elementType )
	local bestMissionNum = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&data&&" .. elementType .. "&&missionNum" );
	if json~=nil then
		bestMissionNum = json4lua_decode( json )
	end
	return bestMissionNum
end

function GetBestStarNum( elementType )
	local bestStarNum = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&data&&" .. elementType .. "&&starNum" );
	if json~=nil then
		bestStarNum = json4lua_decode( json )
	end
	return bestStarNum
end

function GetBestRank( elementType )
	local bestRank = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&data&&" .. elementType .. "&&rank" );
	if json~=nil then
		bestRank = json4lua_decode(json)
	end
	return bestRank
end

function ChallengeTimesLeft()
	local count = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&count");
	if json~=nil then
		count = json4lua_decode( json )
	end
	
	local maxCount = MaxChallengeTimes()
	return (maxCount-count)
end

function MaxChallengeTimes()
	local maxCount = 1
	json = DataCenterGetUserArchiveObjectString( "global_setting&&elementMissionBattleCount");
	if json~=nil then
		maxCountInfo = json4lua_decode( json )
		maxCount = maxCountInfo.value
	end
	return maxCount
end

function GetBattleSkipNum( elementType )
	local skipNum = 0
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&element_mission&&data&&" .. elementType .. "&&missionNum" )
	local NumJson = DataCenterGetUserArchiveObjectString( "global_setting&&elementMissionSkipMission")
	local NumInfo
	local elementMissionSkipMission
	if NumJson ~= nil then
		NumInfo = json4lua_decode( NumJson )
		elementMissionSkipMission = NumInfo.value
	else
		elementMissionSkipMission = 0
	end
	
	if json~=nil then
		skipNum = json4lua_decode( json )
	end
	if skipNum > elementMissionSkipMission then
		skipNum = skipNum - elementMissionSkipMission
	end
	XCLOG("OK SHOW $$$$####" ..skipNum  .. "  " .. elementMissionSkipMission)
	return skipNum
end

function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

















