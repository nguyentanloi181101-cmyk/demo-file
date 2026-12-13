-- *************************************************
-- Confirm Panel Functions
-- *************************************************
local ConfirmPanelRivalIndex = -1
CurrentSelectedTeamPageID = -1

EnemyTeamInfo 	= nil
OurTeamInfo 	= nil

EnemyTeamFrame 	= nil
OurTeamFrame 	= nil
OurTeamFramePagesViewContainer 	= nil
OurTeamLeaderSkillDescView 		= nil
OurTeamSelectLeftIndicator 		= {}
OurTeamSelectRightIndicator 	= {}

OurTeamInfoViews = {}

OurTeamSelectPagesView 		= nil
OurTeamSelectPageID 		= {}
OurTeamSelectPagesNum 		= 5

OurTeamSelectPagesViewWidth 	= 640
OurTeamSelectPagesViewHeight 	= 150

OurTeamSelectPagesViewFlipBtnTimer = nil

EnemyTeamInfoViews = {}

EnemyTeamFrameOriginalY = 0


VIPLevelSmallIconFile = {}
VIPLevelSmallIconFile[1] = "png/arena/v1.png"
VIPLevelSmallIconFile[2] = "png/arena/v2.png"
VIPLevelSmallIconFile[3] = "png/arena/v3.png"
VIPLevelSmallIconFile[4] = "png/arena/v4.png"
VIPLevelSmallIconFile[5] = "png/arena/v5.png"
VIPLevelSmallIconFile[6] = "png/arena/v6.png"
VIPLevelSmallIconFile[7] = "png/arena/v7.png"
VIPLevelSmallIconFile[8] = "png/arena/v8.png"
VIPLevelSmallIconFile[9] = "png/arena/v9.png"
VIPLevelSmallIconFile[10] = "png/arena/v10.png"
VIPLevelSmallIconFile[11] = "png/arena/v11.png"
VIPLevelSmallIconFile[12] = "png/arena/v12.png"

BgImageUrlStartPart		= "png/ui/frames/"
BgImageUrlEndPart 		= "_bg.png"
MaskImageUrlStartPart 	= "png/ui/frames/"
MaskImageUrlEndPart		= "_frame.png"

function ArenaConfirmUIInitialization()
	EnemyTeamFrame					= UIMainFrame_Affirmance_EnemyTeam
	OurTeamFrame 					= UIMainFrame_Affirmance_OurTeam
	OurTeamFramePagesViewContainer 	= UIMainFrame_Affirmance_OurTeam_OurTeamPages
	OurTeamLeaderSkillDescView 		= UIMainFrame_Affirmance_OurTeam_LeaderSkillDesc
	OurTeamSelectLeftIndicator[0] 	= UIMainFrame_Affirmance_OurTeam_ScrollLeftIndicator_1
    OurTeamSelectLeftIndicator[1]	= UIMainFrame_Affirmance_OurTeam_ScrollLeftIndicator_2
    OurTeamSelectLeftIndicator[2] 	= UIMainFrame_Affirmance_OurTeam_ScrollLeftIndicator_3
    OurTeamSelectRightIndicator[0] 	= UIMainFrame_Affirmance_OurTeam_ScrollRightIndicator_1
    OurTeamSelectRightIndicator[1] 	= UIMainFrame_Affirmance_OurTeam_ScrollRightIndicator_2
    OurTeamSelectRightIndicator[2] 	= UIMainFrame_Affirmance_OurTeam_ScrollRightIndicator_3
        
    EnemyTeamInfoViews[0] = {}
    EnemyTeamInfoViews[1] = {}
    EnemyTeamInfoViews[2] = {}
    EnemyTeamInfoViews[3] = {}
    EnemyTeamInfoViews[4] = {}
    EnemyTeamInfoViews[5] = {}
    
    EnemyTeamInfoViews[0].BaseView  = UIMainFrame_Affirmance_EnemyTeam_1
	EnemyTeamInfoViews[0].Bg 		= UIMainFrame_Affirmance_EnemyTeam_1_Bg
	EnemyTeamInfoViews[0].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_1_Bg1
	EnemyTeamInfoViews[0].Card 		= UIMainFrame_Affirmance_EnemyTeam_1_Card
	EnemyTeamInfoViews[0].Frame 	= UIMainFrame_Affirmance_EnemyTeam_1_Frame
	EnemyTeamInfoViews[0].Element 	= UIMainFrame_Affirmance_EnemyTeam_1_Element
	EnemyTeamInfoViews[0].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_1_KungFu
	EnemyTeamInfoViews[0].Level 	= UIMainFrame_Affirmance_EnemyTeam_1_Level
	EnemyTeamInfoViews[0].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_1_LeaderMark
	EnemyTeamInfoViews[0].Btn		= UIMainFrame_Affirmance_EnemyTeam_1_1
	EnemyTeamInfoViews[0].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_1, 0, 5, 105, 105, 2)
	
	EnemyTeamInfoViews[1].BaseView  = UIMainFrame_Affirmance_EnemyTeam_2
	EnemyTeamInfoViews[1].Bg 		= UIMainFrame_Affirmance_EnemyTeam_2_Bg
	EnemyTeamInfoViews[1].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_2_Bg1
	EnemyTeamInfoViews[1].Card 		= UIMainFrame_Affirmance_EnemyTeam_2_Card
	EnemyTeamInfoViews[1].Frame 	= UIMainFrame_Affirmance_EnemyTeam_2_Frame
	EnemyTeamInfoViews[1].Element 	= UIMainFrame_Affirmance_EnemyTeam_2_Element
	EnemyTeamInfoViews[1].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_2_KungFu
	EnemyTeamInfoViews[1].Level 	= UIMainFrame_Affirmance_EnemyTeam_2_Level
	EnemyTeamInfoViews[1].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_2_LeaderMark
	EnemyTeamInfoViews[1].Btn		= UIMainFrame_Affirmance_EnemyTeam_2_2
	EnemyTeamInfoViews[1].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_2, 0, 5, 105, 105, 2)
	
	EnemyTeamInfoViews[2].BaseView  = UIMainFrame_Affirmance_EnemyTeam_3
	EnemyTeamInfoViews[2].Bg 		= UIMainFrame_Affirmance_EnemyTeam_3_Bg
	EnemyTeamInfoViews[2].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_3_Bg1
	EnemyTeamInfoViews[2].Card 		= UIMainFrame_Affirmance_EnemyTeam_3_Card
	EnemyTeamInfoViews[2].Frame 	= UIMainFrame_Affirmance_EnemyTeam_3_Frame
	EnemyTeamInfoViews[2].Element 	= UIMainFrame_Affirmance_EnemyTeam_3_Element
	EnemyTeamInfoViews[2].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_3_KungFu
	EnemyTeamInfoViews[2].Level 	= UIMainFrame_Affirmance_EnemyTeam_3_Level
	EnemyTeamInfoViews[2].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_3_LeaderMark
	EnemyTeamInfoViews[2].Btn		= UIMainFrame_Affirmance_EnemyTeam_3_3
	EnemyTeamInfoViews[2].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_3, 0, 5, 105, 105, 2)
	
	EnemyTeamInfoViews[3].BaseView  = UIMainFrame_Affirmance_EnemyTeam_4
	EnemyTeamInfoViews[3].Bg 		= UIMainFrame_Affirmance_EnemyTeam_4_Bg
	EnemyTeamInfoViews[3].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_4_Bg1
	EnemyTeamInfoViews[3].Card 		= UIMainFrame_Affirmance_EnemyTeam_4_Card
	EnemyTeamInfoViews[3].Frame 	= UIMainFrame_Affirmance_EnemyTeam_4_Frame
	EnemyTeamInfoViews[3].Element 	= UIMainFrame_Affirmance_EnemyTeam_4_Element
	EnemyTeamInfoViews[3].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_4_KungFu
	EnemyTeamInfoViews[3].Level 	= UIMainFrame_Affirmance_EnemyTeam_4_Level
	EnemyTeamInfoViews[3].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_4_LeaderMark
	EnemyTeamInfoViews[3].Btn		= UIMainFrame_Affirmance_EnemyTeam_4_4
	EnemyTeamInfoViews[3].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_4, 0, 5, 105, 105, 2)
	
	EnemyTeamInfoViews[4].BaseView  = UIMainFrame_Affirmance_EnemyTeam_5
	EnemyTeamInfoViews[4].Bg 		= UIMainFrame_Affirmance_EnemyTeam_5_Bg
	EnemyTeamInfoViews[4].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_5_Bg1
	EnemyTeamInfoViews[4].Card 		= UIMainFrame_Affirmance_EnemyTeam_5_Card
	EnemyTeamInfoViews[4].Frame 	= UIMainFrame_Affirmance_EnemyTeam_5_Frame
	EnemyTeamInfoViews[4].Element 	= UIMainFrame_Affirmance_EnemyTeam_5_Element
	EnemyTeamInfoViews[4].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_5_KungFu
	EnemyTeamInfoViews[4].Level 	= UIMainFrame_Affirmance_EnemyTeam_5_Level
	EnemyTeamInfoViews[4].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_5_LeaderMark
	EnemyTeamInfoViews[4].Btn		= UIMainFrame_Affirmance_EnemyTeam_5_5
	EnemyTeamInfoViews[4].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_5, 0, 5, 105, 105, 2)

	EnemyTeamInfoViews[5].BaseView  = UIMainFrame_Affirmance_EnemyTeam_6
	EnemyTeamInfoViews[5].Bg 		= UIMainFrame_Affirmance_EnemyTeam_6_Bg
	EnemyTeamInfoViews[5].Bg1 		= UIMainFrame_Affirmance_EnemyTeam_6_Bg1
	EnemyTeamInfoViews[5].Card 		= UIMainFrame_Affirmance_EnemyTeam_6_Card
	EnemyTeamInfoViews[5].Frame 	= UIMainFrame_Affirmance_EnemyTeam_6_Frame
	EnemyTeamInfoViews[5].Element 	= UIMainFrame_Affirmance_EnemyTeam_6_Element
	EnemyTeamInfoViews[5].KungFu 	= UIMainFrame_Affirmance_EnemyTeam_6_KungFu
	EnemyTeamInfoViews[5].Level 	= UIMainFrame_Affirmance_EnemyTeam_6_Level
	EnemyTeamInfoViews[5].LeaderMark= UIMainFrame_Affirmance_EnemyTeam_6_LeaderMark
	EnemyTeamInfoViews[5].Btn		= UIMainFrame_Affirmance_EnemyTeam_6_6
	EnemyTeamInfoViews[5].Stars		= AddStarIndicator(UIMainFrame_Affirmance_EnemyTeam_6, 0, 5, 105, 105, 2)
	
	UpdateOurTeamInfo(false)
	InitOurTeamSelectPages()
	
	OurTeamSelectPagesViewFlipBtnTimer = thisGroup:StoneTimerRegisterCallBack("OurTeamSelectPagesViewFlipBtnTimerFunction", 0.5, true)
    StoneTimerDisableTimer(OurTeamSelectPagesViewFlipBtnTimer)
    
    EnemyTeamFrameOriginalY = EnemyTeamFrame:getY()
end

OurTeamSelectPagesViewFlipBtnTimerFunctionCounter = 0
function OurTeamSelectPagesViewFlipBtnTimerFunction(ft)
	OurTeamSelectPagesViewFlipBtnTimerFunctionCounter = (OurTeamSelectPagesViewFlipBtnTimerFunctionCounter + 1) % 3
	for i = 0, 2 do
		if OurTeamSelectPagesViewFlipBtnTimerFunctionCounter == i then
			OurTeamSelectLeftIndicator[i]:setHide(false)
			OurTeamSelectRightIndicator[i]:setHide(false)
		else
			OurTeamSelectLeftIndicator[i]:setHide(true)
			OurTeamSelectRightIndicator[i]:setHide(true)
		end
	end
end


function InitOurTeamSelectPages()
	OurTeamSelectPagesView = AddPagesView(OurTeamFramePagesViewContainer, "TS", 0, 0, OurTeamSelectPagesViewWidth, OurTeamSelectPagesViewHeight, false, false, kPagesViewLayoutFlat)
	OurTeamSelectPagesView:setPageFlipEventID(LOCAL_EVENT_TEAM_PAGE_CHANGED)
	OurTeamSelectPagesView:setPageSwipeMode(true)
	OurTeamSelectPagesView:setPageIndicatorImg("png/ui/icons/page_view_mark_light.png", "png/ui/icons/page_view_mark_dark.png") 
	OurTeamSelectPagesView:setPageIndicatorPosition(10000, -45, 5) 
	OurTeamSelectPagesView:disableFlipPages()
	OurTeamSelectPagesView:toggleSwipeAction(false)
	
	local TmpPageView 			= nil
	local TeamItemSideLength 	= 105
	local TeamItemStartX 		= 0
	local TeamItemStartY 		= 0
	local TeamItemGapX 			= 0
	local TeamItemOffsetX		= TeamItemStartX
	
	for i = 0, OurTeamSelectPagesNum - 1 do
		OurTeamSelectPageID[i]	= OurTeamSelectPagesView:addPage(i, OurTeamSelectPagesViewWidth, OurTeamSelectPagesViewHeight)
		TmpPageView				= OurTeamSelectPagesView:getPageView(OurTeamSelectPageID[i])
		OurTeamInfoViews[i]  	= {}
		for j = 0, 5 do
			OurTeamInfoViews[i][j]  	= {}
			AddItemViewToTeamList(TmpPageView, j, TeamItemOffsetX, TeamItemStartY, TeamItemSideLength, TeamItemSideLength, i, j)
			TeamItemOffsetX = TeamItemOffsetX + TeamItemSideLength + TeamItemGapX
		end
		TeamItemOffsetX		= TeamItemStartX
	end
end

function AddItemViewToTeamList(container, itemIndex, listOffsetX, listOffsetY, itemWidth, itemHeight, viewsHolderI, viewsHolderJ)
	--XCLOG( "ok in AddItemToTeamList")
	local X = viewsHolderI
	local Y = viewsHolderJ
	local BaseView = AddView(container, itemIndex, listOffsetX, listOffsetY, itemWidth, itemHeight, false, false)
	OurTeamInfoViews[X][Y].BaseView 	= BaseView
	OurTeamInfoViews[X][Y].Bg 			= AddImageView(BaseView, "bg", 2, 2, 100, 100, false, false, false, nil)
	OurTeamInfoViews[X][Y].Bg1 			= AddImageView(BaseView, "bg1", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/hero_frame_empty.png")
	OurTeamInfoViews[X][Y].HeadPortrait = AddImageView(BaseView, "headerImage", 4, 4, 97, 97, false, false, false, nil)
	OurTeamInfoViews[X][Y].Mask 		= AddImageView(BaseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, nil)
	OurTeamInfoViews[X][Y].Element 		= AddImageView(BaseView, "element", 3, 3, 22, 22, false, false, false, nil)
	OurTeamInfoViews[X][Y].KungFu 		= AddImageView(BaseView, "KungFu", 26, 2, 24, 24, false, false, false, nil)
	OurTeamInfoViews[X][Y].Stars		= AddStarIndicator(BaseView, 0, 5, itemWidth, itemHeight, 2)
	OurTeamInfoViews[X][Y].IsLeader     = AddImageView(BaseView, "leader", 50, -4, 59, 51, true, false, false, "png/ui/windows/EditTeamWindow/leader_flag.png" )	
	OurTeamInfoViews[X][Y].TipButton    = AddButtonView(BaseView, itemIndex, 0, 0, itemWidth, itemHeight, "OnPetButtonPressed", nil, nil, nil, true)
end

function OnPetButtonPressed( self )
	local tag = self:getTag()
	if tag == tostring(5) then
		if IsHidePetFunction() == false and GetIsForAppStoreReview() == false then
			ShowMessage(UIMainFrame, "tip", nil, GetMultiLang("ml_Arena&&weifuhua"), nil, nil, nil, nil, false)
		else
			ShowMessage(UIMainFrame, "tip", nil, GetMultiLang("ml_Arena&&weikaifang"), nil, nil, nil, nil, false)
		end
		
	end
end

function UpdateTeamListItemView(itemInfo, itemIndex, viewsHolderI, viewsHolderJ)
	--XCLOG( "ok in UpdateTeamListItemView itemInfo:" .. tostring(json4lua_encode(itemInfo)))
	local X = viewsHolderI
	local Y = viewsHolderJ

	if itemInfo ~= nil then
		local color	 = CardTalentToColorStr(itemInfo.talent)
		local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
		OurTeamInfoViews[X][Y].Bg:setImage(bgfile)
		OurTeamInfoViews[X][Y].Bg:setHide(false)
		OurTeamInfoViews[X][Y].Bg1:setHide(true)
		
		local HeroImageSrc = "png/role/" .. RoleResIDFilter(itemInfo.heroName) .. "/portrait/" .. "3.png"
		thisGroup:RetainDynamicImage(HeroImageSrc)
		OurTeamInfoViews[X][Y].HeadPortrait:setDynamicImage(HeroImageSrc)
		OurTeamInfoViews[X][Y].HeadPortrait:setHide(false)
		RegisterImgViewToRestore(OurTeamInfoViews[X][Y].HeadPortrait, HeroImageSrc)
		
		local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
		OurTeamInfoViews[X][Y].Mask:setImage(maskfile)
		OurTeamInfoViews[X][Y].Mask:setHide(false)
				
		local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[itemInfo.elementAttr] .. ".png"
		OurTeamInfoViews[X][Y].Element:setImage(elementfile)
		OurTeamInfoViews[X][Y].Element:setHide(false)
		RearrangeStarIndicator(OurTeamInfoViews[X][Y].Stars, itemInfo.sl, itemInfo.msl, 105, 105, 2)

		if itemInfo.isLeader == false then
			OurTeamInfoViews[X][Y].IsLeader:setHide(true)
		else
			OurTeamInfoViews[X][Y].IsLeader:setHide(false)
		end
		OurTeamInfoViews[X][Y].TipButton:setHide(true)
		
		--XCLOG( "ok in UpdateTeamListItemView sssyyyitemInfo:" .. tostring(json4lua_encode(itemInfo)))
		local kungfuAwake = itemInfo.kungfuAwake
		if (kungfuAwake == nil) then
			kungfuAwake = 1
		end
		SetHeroPracticeInternalBadgeImages(OurTeamInfoViews[X][Y].KungFu, kungfuAwake)
	else
		OurTeamInfoViews[X][Y].Bg:setHide(true)
		OurTeamInfoViews[X][Y].Bg1:setHide(false)		
		OurTeamInfoViews[X][Y].HeadPortrait:setHide(true)
		OurTeamInfoViews[X][Y].Mask:setHide(true)
		OurTeamInfoViews[X][Y].Element:setHide(true)
		OurTeamInfoViews[X][Y].KungFu:setHide(true)
		OurTeamInfoViews[X][Y].IsLeader:setHide(true)
		RearrangeStarIndicator(OurTeamInfoViews[X][Y].Stars, 0, 0, 105, 105, 2)
		OurTeamInfoViews[X][Y].TipButton:setHide(false)
	end
end

function PrepareRivalInfoPanel()
	--XCLOG("ArenaRivalInfo...:"..json4lua_encode(ArenaRivalInfo))
	if ArenaRivalInfo.IsBot == true then
		local TmpInfoStr 	= DataCenterGetUserArchiveObjectString("arena_bot&&" .. ArenaRivalInfo.uid)
		local botInfo 		= json4lua_decode(TmpInfoStr)
	
		-- UIMainFrame_Affirmance_EnemyTeam_Level:setText(GetMultiLang("ml_EndBattleWindow&&levelTitle") .. tostring(botInfo.userLevel))
		UIMainFrame_Affirmance_EnemyTeam_Level:setText(GetMultiLang("ml_Arena&&Level") .. " " .. tostring(botInfo.userLevel))
		local ChannelID = getChannel()
		local botName = nil
		if IsYNPlatformChannel() then
			botName = "name_vn"
		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
			botName = "name_thai"
		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			botName = "name_korea"
		elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH
             or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			botName = "name_en"
		else
			botName = "name"
		end

		UIMainFrame_Affirmance_EnemyTeam_Name:setText(botInfo[botName])
	    
		local vipicon 	= VIPLevelSmallIconFile[botInfo.vipLevel]
		if vipicon ~= nil then
			thisGroup:RetainDynamicImage(vipicon)
			UIMainFrame_Affirmance_EnemyTeam_VipLevel:setDynamicImage(vipicon)
			RivalVipIcon = vipicon
		end
		
		local ArenaTitle = botInfo.title
		if ArenaTitle <= 0 then
			ArenaTitle = 1
		end
		local TmpJsonStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(ArenaTitle) .. "&&name")
		local OfficialStageName = json4lua_decode(TmpJsonStr)
		if OfficialStageName == nil then
			OfficialStageName = "--"
		end
		--帮派名
		UIMainFrame_Affirmance_EnemyTeam_OfficialStageName:setText(GetMultiLang("ml_FriendListWindow&&NoneAlliance"))
	
		TmpJsonStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(ArenaTitle) .. "&&resIcon")
		local OfficialStageTokenFilename = json4lua_decode(TmpJsonStr)
		if OfficialStageTokenFilename ~= nil then
			local OfficialStageTokenFile = "png/item/arena_token_small/" .. OfficialStageTokenFilename
			thisGroup:RetainDynamicImage(OfficialStageTokenFile)
			UIMainFrame_Affirmance_EnemyTeam_OfficialStageToken:setDynamicImage("")
		end
	
		UIMainFrame_Affirmance_EnemyTeam_BattlePoint:setText(tostring(int(botInfo.battlePoint)))
		RivalFightingNum = int(botInfo.battlePoint)
		SetupBotEnemyTeamInfo(botInfo)
	else
        printf("IsDirectPVP?<%s> IsLeiTaiPVP?<%s> IsCrossServerPKPVP?<%s> IsAlliacneCrossServerCastlePK?<%s> IsWulinlunjianERoundPVP?<%s> IsWulinlunjianFRoundPVP?<%s>", tostring(IsDirectPVP), tostring(IsLeiTaiPVP), tostring(IsCrossServerPKPVP), tostring(IsAlliacneCrossServerCastlePK), tostring(IsWulinlunjianERoundPVP), tostring(IsWulinlunjianFRoundPVP))
		if IsDirectPVP == false and IsLeiTaiPVP == false and IsWulinlunjianERoundPVP == false and IsWulinlunjianFRoundPVP == false and IsCrossServerPKPVP  == false and IsAlliacneCrossServerCastlePK == false and IsBanPickPVP == false and IsFortressPVP == false then
			-- UIMainFrame_Affirmance_EnemyTeam_Level:setText("等级 " .. tostring(ArenaRivalInfo.user.player_info.level))
			UIMainFrame_Affirmance_EnemyTeam_Level:setText(GetMultiLang("ml_Arena&&Level") .. " " .. tostring(ArenaRivalInfo.user.player_info.level))
			--XCLOG("~~~~~~~~~~~~~~~~~"..json4lua_encode(ArenaRivalInfo.user.player_info))
			UIMainFrame_Affirmance_EnemyTeam_Name:setText(ArenaRivalInfo.user.player_info.customName)

			local viplevel 	= DataCenterVipExp2Level(ArenaRivalInfo.user.player_info.vipPoint)
			local vipicon 	= VIPLevelSmallIconFile[viplevel]
			--XCLOG("OK SHOW vipicon vipicon " .. tostring(viplevel))
			if vipicon ~= nil then
				thisGroup:RetainImage(vipicon)
				UIMainFrame_Affirmance_EnemyTeam_VipLevel:setDynamicImage(vipicon)
				RivalVipIcon = vipicon
			end
			
			local ArenaTitle = ArenaRivalInfo.user.player_info.title
			if ArenaTitle <= 0 then
				ArenaTitle = 1
			end
			local TmpJsonStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(ArenaTitle) .. "&&name")
			local OfficialStageName = json4lua_decode(TmpJsonStr)
			if OfficialStageName == nil then
				OfficialStageName = "--"
			end

			UIMainFrame_Affirmance_EnemyTeam_OfficialStageName:setText(ArenaRivalInfo.allianceName)
		
			TmpJsonStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(ArenaTitle) .. "&&resIcon")
			local OfficialStageTokenFilename = json4lua_decode(TmpJsonStr)
			if OfficialStageTokenFilename ~= nil then
				--local OfficialStageTokenFile = "png/item/arena_token_small/" .. OfficialStageTokenFilename
				thisGroup:RetainImage(ArenaRivalInfo.allianceIcon)
				--帮派图标
				UIMainFrame_Affirmance_EnemyTeam_OfficialStageToken:setDynamicImage(ArenaRivalInfo.allianceIcon)
			end
		else
			local viplevel 	= DataCenterVipExp2Level(ArenaRivalInfo.user.player_info.vipPoint)
			local vipicon 	= VIPLevelSmallIconFile[viplevel]
			--XCLOG("OK SHOW vipicon vipicon " .. tostring(viplevel))
			if vipicon ~= nil then
				thisGroup:RetainImage(vipicon)
				UIMainFrame_Affirmance_EnemyTeam_VipLevel:setDynamicImage(vipicon)
				RivalVipIcon = vipicon
			end
		end
		SetupHumanEnemyTeamInfo()
	end
end

PetDBID = "111"
function SetupHumanEnemyTeamInfo()
	local tmpString = json4lua_encode(ArenaRivalInfo.user)
	--XCLOG("OK SHOW SetupHumanEnemyTeamInfo() " .. tostring(tmpString))
	DataCenterSetupTmpDataBase(tmpString)
	local CheerUpAdditionalBattleRating = ( RivalExtraTeamCheerUpAttribs.HealthPoint * 0.2 + RivalExtraTeamCheerUpAttribs.AtkPoint * 1 + RivalExtraTeamCheerUpAttribs.DefPoint * 1 + RivalExtraTeamCheerUpAttribs.RecuPoint * 0.2 )
	--XCLOG("ok in SetupHumanEnemyTeamInfo ... CheerUpAdditionalBattleRating:" .. tostring(CheerUpAdditionalBattleRating))
	local CurrentEnemyTeamInfoTable = nil
	if IsFortressPVP == true then
		CurrentEnemyTeamInfoTable = ArenaRivalInfo.user.formation
	else
		CurrentEnemyTeamInfoTable = ArenaRivalInfo.user.user_formation.data[ArenaRivalInfo.user.user_formation.currId + 1]
	end
	local enemyID
	local enemylevel
	local InstanceInfo
	local Attrib
	local BaseInfo
	local TotalBattleRatingPoint = ArenaRivalInfo.user.player_info.battlePoint
	if TotalBattleRatingPoint == nil then
		TotalBattleRatingPoint = 0
	end
	local enemyBaseID = {}
	for i = 0, 4 do
		enemyID 	= CurrentEnemyTeamInfoTable[i+1]
		
		if enemyID ~= nil and enemyID > 0 then
			InstanceInfo 	= EnemyCardInstanceID2DynamicInfo(enemyID)
			--XCLOG("InstanceInfo:::"..json4lua_encode(InstanceInfo))
			Attrib			= EnemyCardInstanceID2AttribInfo(enemyID)
			enemyBaseID[i]	= InstanceInfo.cardId
			BaseInfo		= CardBaseID2StaticInfo(InstanceInfo.cardId)
			local color	 	= CardTalentToColorStr(BaseInfo.talent)
			local enemyLeaderPosJson = DataCenterGetObjectStringFromTmpDataBase("user_formation&&leaderPos")
			--XCLOG("enemyLeaderPosJson"..tostring(enemyLeaderPosJson))
			local enemyLeaderPos = 1
			if IsFortressPVP == false and enemyLeaderPosJson ~= nil then
				enemyLeaderPos = json4lua_decode(enemyLeaderPosJson)
			end
			if i == enemyLeaderPos-1 then
				EnemyTeamInfoViews[i].LeaderMark:setHide(false)
			else
				EnemyTeamInfoViews[i].LeaderMark:setHide(true)
			end
			local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
			EnemyTeamInfoViews[i].Bg:setImage(bgfile)
			EnemyTeamInfoViews[i].Bg:setHide(false)
			EnemyTeamInfoViews[i].Bg1:setHide(true)
			
			local HeroImageSrc = "png/role/" .. RoleResIDFilter(BaseInfo.resID) .. "/portrait/" .. "3.png"
			thisGroup:RetainDynamicImage(HeroImageSrc)
			EnemyTeamInfoViews[i].Card:setDynamicImage(HeroImageSrc)
			EnemyTeamInfoViews[i].Card:setHide(false)
			RegisterImgViewToRestore(EnemyTeamInfoViews[i].Card, HeroImageSrc)
		
			local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
			EnemyTeamInfoViews[i].Frame:setImage(maskfile)
			EnemyTeamInfoViews[i].Frame:setHide(false)
				
			local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[BaseInfo.elementAttr] .. ".png"
			EnemyTeamInfoViews[i].Element:setImage(elementfile)
			EnemyTeamInfoViews[i].Element:setHide(false)
			RearrangeStarIndicator(EnemyTeamInfoViews[i].Stars, BaseInfo.starLevel, BaseInfo.maxStarLevel, 105, 105, 2)
			
			EnemyTeamInfoViews[i].Btn:setHide(false)

			local kungfuAwake = 1
			if InstanceInfo.kungfu ~= nil then
				kungfuAwake = InstanceInfo.kungfu.awake
			end
		    SetHeroPracticeInternalBadgeImages(EnemyTeamInfoViews[i].KungFu, kungfuAwake)
		else
			enemyBaseID[i]	= 0
			EnemyTeamInfoViews[i].Bg:setHide(true)
			EnemyTeamInfoViews[i].Bg1:setHide(false)
			EnemyTeamInfoViews[i].Card:setHide(true)
			EnemyTeamInfoViews[i].Frame:setHide(true)
			EnemyTeamInfoViews[i].Element:setHide(true)
			EnemyTeamInfoViews[i].KungFu:setHide(true)
			EnemyTeamInfoViews[i].Btn:setHide(true)
			EnemyTeamInfoViews[i].LeaderMark:setHide(true)
			RearrangeStarIndicator(EnemyTeamInfoViews[i].Stars, 0, 0, 105, 105, 2)
		end
		EnemyTeamInfoViews[i].Level:setHide(true)
	end

	local petData = ArenaRivalInfo.user.user_card[PetDBID]
	--XCLOG("petData....:"..json4lua_encode(petData))
	if petData ~= nil then
		EnemyTeamInfoViews[0].BaseView:setX(10)
		EnemyTeamInfoViews[1].BaseView:setX(115)
		EnemyTeamInfoViews[2].BaseView:setX(220)
		EnemyTeamInfoViews[3].BaseView:setX(325)
		EnemyTeamInfoViews[4].BaseView:setX(430)
		EnemyTeamInfoViews[5].BaseView:setX(535)
		EnemyTeamInfoViews[5].BaseView:setHide(false)

		--头像
		local petSkinId = petData.data.skinId
		local resID = GetDataFromDataCenterByKey("pet_skin&&"..petSkinId.."&&resID2")
		local imgSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
		thisGroup:RetainDynamicImage(imgSrc)
		EnemyTeamInfoViews[5].Card:setDynamicImage(imgSrc)
		RegisterImgViewToRestore(EnemyTeamInfoViews[5].Card, imgSrc)

		--星星
		local petInfo = GetDataFromDataCenterByKey("card_base&&"..petData.cardId)
		RearrangeStarIndicator(EnemyTeamInfoViews[5].Stars, petInfo.starLevel, petInfo.maxStarLevel, 105, 105, 2)

		--元素属性
		local elementAttr = GetDataFromDataCenterByKey("card_base&&"..petData.cardId.."&&elementAttr")
		local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[elementAttr] .. ".png"
		EnemyTeamInfoViews[5].Element:setImage(elementfile)
		EnemyTeamInfoViews[5].Element:setHide(false)

		EnemyTeamInfoViews[5].Btn:setHide(false)

		SetHeroPracticeInternalBadgeImages(EnemyTeamInfoViews[5].KungFu, 1)
	else
		EnemyTeamInfoViews[0].BaseView:setX(60)
		EnemyTeamInfoViews[1].BaseView:setX(165)
		EnemyTeamInfoViews[2].BaseView:setX(270)
		EnemyTeamInfoViews[3].BaseView:setX(375)
		EnemyTeamInfoViews[4].BaseView:setX(480)
		EnemyTeamInfoViews[5].BaseView:setHide(true)
	end

	UIMainFrame_Affirmance_EnemyTeam_BattlePoint:setText(tostring(int(TotalBattleRatingPoint)))
	RivalFightingNum = int(TotalBattleRatingPoint)
end

function OnPressCardDetailButton(self)
	local s = self:getTag()
	local i = tonumber(s)
	--XCLOG("OK IN OnPressCardDetailButton .. I:" .. tostring(i))
	SetupNeedToRestoreImgViewsFlag()
	if i ~= nil and i > 0 and i < 6 then
		local CurrentEnemyTeamInfoTable = ArenaRivalInfo.user.user_formation.data[ArenaRivalInfo.user.user_formation.currId + 1]
		local enemyID = CurrentEnemyTeamInfoTable[i]
		if enemyID ~= nil and enemyID > 0 then
			--XCLOG("OK IN OnPressCardDetailButton .. enemyID:" .. tostring(enemyID))		
	  --   	UIMainFrame:setHide(true)
			-- local bos0 = ByteArrayOutputStream()
			-- bos0:writeUTF8(thisGroup:getID())
			-- bos0:writeInt(EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW)
			-- local bin0 = OutputStreamToInputStream(bos0)	
			-- sendEvent(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, bin0, "HeroFullInfoWindow", true)
			
			local bos = ByteArrayOutputStream()
			bos:writeUTF8(tostring(enemyID))
			local bis = OutputStreamToInputStream(bos)
			sendEvent(EVENT_SET_FRIEND_HERO_INFO_ID, bis, "HeroFullInfoWindow")

			local bos2 = ByteArrayOutputStream()
			bos2:writeUTF8("HeroFullInfoWindow")
			bos2:writeBool(true)
			bos2:writeBool(true)
			local bis2 = OutputStreamToInputStream(bos2)
			sendEvent(EVENT_OPEN_WINDOW, bis2, "UIMainView")
		end
	end

	if i == 6 then
		local currentEnemyPetData = ArenaRivalInfo.user.user_card[PetDBID]

		--UIMainFrame:setHide(true)
		local bos0 = ByteArrayOutputStream()
		bos0:writeUTF8(json4lua_encode(currentEnemyPetData))
		local petFightNum = 0
		if ArenaRivalInfo.user.player_info.heroPoints == nil then
			petFightNum = 0
		else
			petFightNum = ArenaRivalInfo.user.player_info.heroPoints[6]
		end
		--XCLOG("lalala...... " .. petFightNum)
		bos0:writeInt(json4lua_encode( tonumber(petFightNum) ))
		local bin0 = OutputStreamToInputStream(bos0)
		sendEvent(EVENT_SEND_PET_DATA_TO_PETINFOVIEW, bin0, "PetInfoWindow", true)

		-- local bos1 = ByteArrayOutputStream()
		-- bos1:writeUTF8(thisGroup:getID())
		-- bos1:writeInt(EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW)
		-- local bin1 = OutputStreamToInputStream(bos1)	
		-- sendEvent(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, bin1, "PetInfoWindow", true)

		local bos2 = ByteArrayOutputStream()
		bos2:writeUTF8("PetInfoWindow")
		bos2:writeBool(true)
		bos2:writeBool(true)
		local bis2 = OutputStreamToInputStream(bos2)
		sendEvent(EVENT_OPEN_WINDOW, bis2, "UIMainView")
	end
end

function SetupBotEnemyTeamInfo(BotInfo)
	--XCLOG("BotInfo__________:"..json4lua_encode(BotInfo))
	local enemyID
	local enemylevel
	local BaseInfo
	local enemyBaseID = {}
	for i = 0, 4 do
		enemyID 	= BotInfo.formation[i+1]
		enemylevel 	= BotInfo.levels[i+1]
		--XCLOG("OK IN SetupBotEnemyTeamInfo .. i:" .. tostring(i) .. " enemyID:"  .. tostring(enemyID))
		if enemyID ~= nil and enemyID > 0 then	
			BaseInfo	= CardBaseID2StaticInfo(enemyID)
			enemyBaseID[i]	= enemyID
			local color	 	= CardTalentToColorStr(BaseInfo.talent)

			local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
			EnemyTeamInfoViews[i].Bg:setImage(bgfile)
			EnemyTeamInfoViews[i].Bg:setHide(false)
			EnemyTeamInfoViews[i].Bg1:setHide(true)
			
			local HeroImageSrc = "png/role/" .. RoleResIDFilter(BaseInfo.resID) .. "/portrait/" .. "3.png"
			thisGroup:RetainDynamicImage(HeroImageSrc)
			EnemyTeamInfoViews[i].Card:setDynamicImage(HeroImageSrc)
			EnemyTeamInfoViews[i].Card:setHide(false)
		
			local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
			EnemyTeamInfoViews[i].Frame:setImage(maskfile)
			EnemyTeamInfoViews[i].Frame:setHide(false)
				
			local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[BaseInfo.elementAttr] .. ".png"
			EnemyTeamInfoViews[i].Element:setImage(elementfile)
			EnemyTeamInfoViews[i].Element:setHide(false)
			RearrangeStarIndicator(EnemyTeamInfoViews[i].Stars, BaseInfo.starLevel, BaseInfo.maxStarLevel, 105, 105, 2)
			
			EnemyTeamInfoViews[i].Btn:setHide(true)
			SetHeroPracticeInternalBadgeImages(EnemyTeamInfoViews[i].KungFu, 1)

			if i == 0 then
				EnemyTeamInfoViews[i].LeaderMark:setHide(false)
			else
				EnemyTeamInfoViews[i].LeaderMark:setHide(true)
			end 
		else
			enemyBaseID[i]	= 0
			EnemyTeamInfoViews[i].Bg:setHide(true)
			EnemyTeamInfoViews[i].Bg1:setHide(false)
			EnemyTeamInfoViews[i].Card:setHide(true)
			EnemyTeamInfoViews[i].Frame:setHide(true)
			EnemyTeamInfoViews[i].Element:setHide(true)
			EnemyTeamInfoViews[i].KungFu:setHide(true)
			EnemyTeamInfoViews[i].Btn:setHide(true)
			EnemyTeamInfoViews[i].LeaderMark:setHide(true)
			RearrangeStarIndicator(EnemyTeamInfoViews[i].Stars, 0, 0, 105, 105, 2)
		end
		EnemyTeamInfoViews[0].BaseView:setX(60)
		EnemyTeamInfoViews[1].BaseView:setX(165)
		EnemyTeamInfoViews[2].BaseView:setX(270)
		EnemyTeamInfoViews[3].BaseView:setX(375)
		EnemyTeamInfoViews[4].BaseView:setX(480)
		EnemyTeamInfoViews[5].BaseView:setHide(true)
		EnemyTeamInfoViews[i].Level:setHide(true)
	end
end

function PrepareSelfInfoPanel()
	UpdateOurTeamInfo(true)
	for i = 0, 4 do
		for j = 0, 5 do
			UpdateTeamListItemView(OurTeamInfo[i+1][j+1], j, i, j)
		end
	end
	local teamInfoStr 	= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation&&currId");
	local currId 		= json4lua_decode(teamInfoStr)
	OurTeamSelectPagesView:setCurrentPage(OurTeamSelectPageID[currId])
	SetCurrentSelectedTeamPageID(OurTeamSelectPageID[currId])
	
	local oldRank 			= ArenaInfo.myArena.rank
	local oldRepu 			= ArenaRankToRepuPoint(oldRank)
	local targetRank 		= ArenaRivalInfo.rank
	local targetRepu 		= ArenaRankToRepuPoint(targetRank)
	UIMainFrame_Affirmance_OurTeamInfoDesc:rtClear()

	UIMainFrame_Affirmance_OurTeamInfoDesc:rtAppendText(GetMultiLang2("ml_Arena&&ArenaConfirmDesc1", 4, tostring(oldRank), tostring(targetRank), tostring(targetRepu*6), tostring(oldRepu*6)), "Default-20", 20, FONT_COLOR_WHITE, "")
	UIMainFrame_Affirmance_OurTeamInfoDesc:rtSetCenter(true)
end

function ShowArenaConfirmUI(RivalIndex, NeedSelfInfo)
	StoneTimerEnableTimer(OurTeamSelectPagesViewFlipBtnTimer)
	ConfirmPanelRivalIndex = RivalIndex
	ClearImgViewContainer()
	PrepareRivalInfoPanel()
	if NeedSelfInfo == true then
		PrepareSelfInfoPanel()
		UIMainFrame_Affirmance_OurTeam:setHide(false)
   	 	UIMainFrame_Affirmance_OurTeamInfoBg:setHide(false)
    	UIMainFrame_Affirmance_OurTeamInfoDesc:setHide(false)
    	UIMainFrame_Affirmance_Fight:setHide(false)
    	EnemyTeamFrame:setY(EnemyTeamFrameOriginalY)
	else
		UIMainFrame_Affirmance_OurTeam:setHide(true)
   	 	UIMainFrame_Affirmance_OurTeamInfoBg:setHide(true)
    	UIMainFrame_Affirmance_OurTeamInfoDesc:setHide(true)
    	UIMainFrame_Affirmance_Fight:setHide(true)
    	EnemyTeamFrame:setY(EnemyTeamFrameOriginalY + 100)
	end
	UIMainFrame_Affirmance:setHide(false)
	DealWithTopPanel()
end

function HideArenaConfirmUI()
	UIMainFrame_Affirmance:setHide(true)
	StoneTimerDisableTimer(OurTeamSelectPagesViewFlipBtnTimer)
end

function OnPressFightButton(self)
	SendStartArenaBattleRequest()
end

function SendStartArenaBattleRequest(IsExtraChallenge)
    DeleteRoles()
	local extraStr = ",0"
	if IsExtraChallenge == true then
		extraStr = ",1"
	end
	IsBattlePlayBack = false
	--XCLOG("OK IN SendStartArenaBattleRequest ConfirmPanelRivalIndex:" .. tostring(ConfirmPanelRivalIndex))
	local requestJsonStr = "[\"Battle.getArenaBattleReport\",[" .. ArenaInfo.users[ConfirmPanelRivalIndex].uid .. "," .. GetTeamIdByPageID(CurrentSelectedTeamPageID) - 1 .. extraStr .. "]]"
	sendBackEndRequest(thisGroup, requestJsonStr, "OnStartArenaBattleCallBack", 0)
end

function OnStartArenaBattleCallBack(event, is)
	--XCLOG("OK IN OnStartArenaBattleCallBack")
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnStartArenaBattleCallBack ... UD:" .. ud .. " STR:" .. str)
	end
	if (ec == 0) then
		local result = json4lua_decode(str)
		--XCLOG("OK IN OnStartArenaBattleCallBack ... ec == 1: result.flag:" .. tostring(result.flag))
		if result.flag == 0 or result.flag == nil then
			--XCLOG("OK IN OnStartArenaBattleCallBack ... ec == 2:")
			if result.buyArenaCount ~= nil then
				--XCLOG("OK IN OnStartArenaBattleCallBack ... result.buyArenaCount:")
				--XCLOG("OK IN OnStartArenaBattleCallBack ... result.buyArenaCount:" .. tostring(result.buyArenaCount))
				local str = json4lua_encode(result.buyArenaCount)
				--XCLOG("OK IN OnStartArenaBattleCallBack ... str:" .. str)
    			DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&buyArenaCount", str)
			end

			if IsFortressPVP == true then
				if SelfInfo == nil then
					SetupSelfInfo()
				end
			end

			EndArenaBattleInfo  = result
			SelfHeroInfo      	= result.challenger
			RivalHeroInfo		= result.challenged
			AreanBattleActions  = result.actions
			AreanBattleActors   = result.actors
			ShowWait(DoRealJobStartArenaBattle, MainFrame)

			return
			
		elseif result.flag == 1 then
			-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "当前排名发生变化，需要重新刷新排名。", nil, nil, ReturnToArenaChallengePanel, nil, false)
			ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&RankChangedPrompt"), nil, nil, ReturnToArenaChallengePanel, nil, false)
			return
			
		elseif result.flag == 2 then
		 	-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "敌我双方正处于战斗中, 请稍后再试.", nil, nil, ReturnToArenaChallengePanel, nil, false)
		 	ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&BattleInProgressPrompt"), nil, nil, ReturnToArenaChallengePanel, nil, false)
			return
			
		else
			-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "网络接口异常, 请稍后重试.", nil, nil, ReturnToArenaChallengePanel, nil, false)
			ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, ReturnToArenaChallengePanel, nil, false)
			return
		end
				
	elseif ec == 43 then
		DealWithArenaCountIsOut()
    elseif ec == -2 then
    	-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    elseif ec == -3 then
    	-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, nil, nil, false)
    else
		-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
	end	
end

function DealWithArenaCountIsOut()
	local currentDailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&buyArenaCount")
	if currentDailyCount == nil or currentDailyCount < 0 then
		currentDailyCount = 0
	end
	local vipLevel = DataCenterVipExp2Level(SelfInfo.PlayerInfo.vipPoint)
	local currentDailyCountMax = GetDataFromDataCenterByKey("user_vip&&" .. tostring(vipLevel) .. "&&buyArenaCount")
	local yuanbao = GetDataFromDataCenterByKey("global_setting&&buyArenaCountCost&&value")	
	if currentDailyCount < currentDailyCountMax then
		if SelfInfo.PlayerInfo.coin >= yuanbao then
			-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "今日的挑战次数已经用完! 是否花费" .. tostring(yuanbao) .. "元宝购买一次挑战次数?(购买后直接开战)", "购买", "再想想", ConfirmBuyExtraChallenge, nil, true)
			ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang2("ml_Arena&&ChallengeTicketsRunOutPrompt2", 1, tostring(yuanbao)), GetMultiLang("ml_Arena&&Buy"), GetMultiLang("ml_Arena&&NotNow"), ConfirmBuyExtraChallenge, nil, true)
		else
			-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "今日的挑战次数已经用完，且元宝不足以购买额外比武次数。是否去充值?", "去充值", "再想想", ConfirmGoToRechargeWindow, nil, true)
			ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&ChallengeTicketsRunOutPrompt3"), GetMultiLang("ml_Arena&&GotoRecharge"), GetMultiLang("ml_Arena&&NotNow"), ConfirmGoToRechargeWindow, nil, true)
		end
	else
		-- ShowMessage(UIMainFrame_Affirmance, "mb", nil, "今日的挑战次数已经用完! 是否去充值提升VIP等级增加挑战次数?", "去充值", "再想想", ConfirmGoToRechargeWindow, nil, true)
		ShowMessage(UIMainFrame_Affirmance, "mb", nil, GetMultiLang("ml_Arena&&ChallengeTicketsRunOutPrompt3"), GetMultiLang("ml_Arena&&GotoRecharge"), GetMultiLang("ml_Arena&&NotNow"), ConfirmGoToRechargeWindow, nil, true)
	end
end

function ConfirmBuyExtraChallenge()
	SendStartArenaBattleRequest(true)
end

function ConfirmGoToRechargeWindow()
	OpenWindow("RechargeWindow", true, true)
	-- UIMainFrame_Affirmance:setHide(true)
	-- thisGroup:setHide(true)	
	-- local bos = ByteArrayOutputStream()
	-- bos:writeUTF8(thisGroup:getID())
	-- local bin = OutputStreamToInputStream(bos)	
	-- sendEvent(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, bin, "RechargeWindow")
end

function OpenWindow(windowName, showBlack, addToStack)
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


function DoRealJobStartArenaBattle()
	-- local currTeamIdJson = json4lua_encode(GetTeamIdByPageID(CurrentSelectedTeamPageID) - 1)
	-- DataCenterUpdateUserArchiveObject("UserArchive&&user_formation&&currId", currTeamIdJson)
	--XCLOG("ArenaConfirm DoRealJobStartArenaBattle")
	sendEvent(EVENT_DATACENTER_PLAYER_INFO_CHANGE_ARENACOUNT, nil, "Header")
	StopBackgroundMusic()
	OnPrepareBattle()
	OnStartBattle()
	HideArenaConfirmUI()
end

function ReturnToArenaChallengePanel()
	--XCLOG("ShowChallengeMainUI  1......")
	HideArenaConfirmUI()
	if IsDirectPVP == true then
        ShowChallengeMainUI(false)
    else
        ShowChallengeMainUI(true)
    end
	--ShowChallengeMainUI(true)
end

function QuitArena()
	--XCLOG("ok in QuitArena ...")
	HideArenaConfirmUI()
	HideChallengeMainUI()
	HideArenaField()
	ClearImgViewContainer()
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil, "UIMainView" )
--     if (LastWindowName == nil) then
--         LastWindowName = "HomeWindow"
--     end
-- --XCLOG( "QuitArena : LastWindowName : " .. tostring(LastWindowName))
	-- local bos = ByteArrayOutputStream()
	-- bos:writeUTF8("UIMainView")
	-- bos:writeBool(false)
	-- bos:writeBool(true)
	-- bos:writeUTF8(LastWindowName)
	-- local bis = OutputStreamToInputStream(bos)
	-- sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
	-- ShowWindowByName(LastWindowName,true)

    -- LastWindowName = nil
	
	--local bos = ByteArrayOutputStream()
--	bos:writeUTF8("UIMainView")
--    bos:writeBool(true)
--    bos:writeBool(true)
--	local bis = OutputStreamToInputStream(bos)
--	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
end

function DealWithTopPanel()
	if UIMainFrame_Affirmance:isHide() == false then
		if UIMainFrame_Affirmance_OurTeam:isHide() == false then
			-- UIMainFrame_TopPanel_Title:setText("确认战斗信息")
			UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&BattleConfirm"))
		else
			-- UIMainFrame_TopPanel_Title:setText("英雄榜玩家详情")
			UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&RankListHeroInfo"))
		end
		UIMainFrame_TopPanel_RankList:setHide(true)
		UIMainFrame_TopPanel_OfficialStage:setHide(true)
	elseif UIMainFrame_Challenge:isHide() == false then
		if ArenaChallengerPanelMode == kArenaChallengerPanelModeRankList then
			-- UIMainFrame_TopPanel_Title:setText("英雄榜")
			UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&HeroRankList"))
			UIMainFrame_TopPanel_RankList:setHide(true)
			UIMainFrame_TopPanel_OfficialStage:setHide(true)
		else
			-- UIMainFrame_TopPanel_Title:setText("选择挑战对手")
			UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&ChooseARival"))
			UIMainFrame_TopPanel_RankList:setHide(false)
			UIMainFrame_TopPanel_OfficialStage:setHide(false)
		end
	end
end


function OnPressBackButton(self)
	if UIMainFrame_RepuExchange:isHide() == false then
		--XCLOG("----------***1")
		HideRepuExchangeList()
		ShowCurrentRepuPanel()
		ShowArenaHistoryEntry()
		DealWithTopPanel()
	else
		--XCLOG("----------***2")
		if UIMainFrame_Affirmance:isHide() == false then
			--XCLOG("----------***3")
			if UIMainFrame_Affirmance_OurTeam:isHide() == false then
				--XCLOG("----------***4")
				DeleteRoles()
				ReturnToArenaChallengePanel()
			else
				--XCLOG("----------***5")
				CloseRankingList()
				HideArenaConfirmUI()
				ShowChallengeMainUI(false)
				CloudsBeginMoving()
				UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&HeroRankList"))
				SendGetArenaRankListRequest()
				-- OpenRankingList()
			end
		elseif UIMainFrame_Challenge:isHide() == false then
			--XCLOG("----------***6")
			if ArenaChallengerPanelMode == kArenaChallengerPanelModeRankList then
				--XCLOG("----------****7")
				CloseRankingList()
				ReturnToArenaChallengePanel()
				ShowArenaChallengeView()
			else
				--XCLOG("----------***8")
				DeleteRoles()
				QuitArena()
				QuitArenaWindow = false
			end
		end
	end
end

function UpdateOurTeamInfo(sw)
	if sw ~= true then
		OurTeamInfo = nil
		OurTeamInfo = {}
		for i = 1, 5 do
			OurTeamInfo[i] 	= {}
			for j = 1, 6 do
				OurTeamInfo[i][j] = {}
				OurTeamInfo[i][j].id	 = 0
				OurTeamInfo[i][j].heroId = 0
				OurTeamInfo[i][j].heroName = ""
				OurTeamInfo[i][j].elementAttr = 0
				OurTeamInfo[i][j].leaderSkillDesc = ""
				OurTeamInfo[i][j].isLeader = false
			end
		end
		return
	end

	local teamInfoStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation&&data");
	if teamInfoStr == nil or teamInfoStr == "" then
		return
	end
	local RawInfo = json4lua_decode(teamInfoStr);
	local teamNum = #RawInfo

	OurTeamInfo = nil
	OurTeamInfo = {}
	local tmpTeamInfo 		= nil
	local tmpCardXMLInfoStr = nil
	local tmpCardXMLInfo 	= nil
	local tmpCardId 		= nil
	local teamMemberNum		= nil
	local json 				= nil
	local tmpInfo			= nil

	local leaderPos = GetDataFromDataCenterByKey("UserArchive&&user_formation&&leaderPos")
	--XCLOG("leaderPos;;;;;"..leaderPos)
	for i = 1, teamNum do
		OurTeamInfo[i] 	= {}
		tmpTeamInfo 	= RawInfo[i];
		teamMemberNum 	= #tmpTeamInfo;
		for j = 1, teamMemberNum do
			if tmpTeamInfo[j] ~= 0 then
				local tmpCardData = json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tmpTeamInfo[j]))

				-- tmpCardId 			= json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. tmpTeamInfo[j] .. "&&cardId"));
				tmpCardId 			= tmpCardData.cardId
				tmpCardXMLInfoStr 	= DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
				tmpCardXMLInfo 		= json4lua_decode(tmpCardXMLInfoStr)
				OurTeamInfo[i][j] 				= {}
				OurTeamInfo[i][j].id			= tmpTeamInfo[i]
				OurTeamInfo[i][j].heroId		= tostring(tmpCardId);
				OurTeamInfo[i][j].heroName 		= tmpCardXMLInfo.resID;
				OurTeamInfo[i][j].elementAttr 	= tmpCardXMLInfo.elementAttr
				OurTeamInfo[i][j].talent	 	= tmpCardXMLInfo.talent
				OurTeamInfo[i][j].sl	 		= tmpCardXMLInfo.starLevel
				OurTeamInfo[i][j].msl	 		= tmpCardXMLInfo.maxStarLevel
				local kungfuAwake = 1
				if tmpCardData.kungfu ~= nil then
					kungfuAwake = tmpCardData.kungfu.awake
				end
				OurTeamInfo[i][j].kungfuAwake  	= kungfuAwake
				if tmpCardXMLInfo.leaderSkillId > 0 then
					json 		= DataCenterGetUserArchiveObjectString("skill_leader&&" .. tmpCardXMLInfo.leaderSkillId);
					OurTeamInfo[i][j].leaderSkillDesc = nil
					if json ~= nil and json ~= "" then
						tmpInfo = json4lua_decode(json)
						OurTeamInfo[i][j].leaderSkillDesc = tmpInfo.desc
						OurTeamInfo[i][j].leaderSkillQuality = tmpInfo.skill_quality
					end
				end
				
				if j==leaderPos then
					--XCLOG( "Leader id is " ..OurTeamInfo[i][j].id )
					OurTeamInfo[i][j].isLeader = true
				else
					OurTeamInfo[i][j].isLeader = false
				end
			end
		end

		local petData = GetDataFromDataCenterByKey("UserArchive&&user_card&&111")
		if petData == nil then
			OurTeamInfo[i][6] 				= nil
		else
			tmpCardId 			= json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. PetDBID .. "&&cardId"));
			tmpCardXMLInfoStr 	= DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
			tmpCardXMLInfo 		= json4lua_decode(tmpCardXMLInfoStr)
			local skinId        = json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. PetDBID .. "&&data&&skinId"));
			OurTeamInfo[i][6] 				= {}
			OurTeamInfo[i][6].id			= PetDBID
			OurTeamInfo[i][6].heroId		= tostring(tmpCardId);
			OurTeamInfo[i][6].heroName 		= GetDataFromDataCenterByKey("pet_skin&&"..skinId.."&&resID2") 
			OurTeamInfo[i][6].elementAttr 	= tmpCardXMLInfo.elementAttr
			OurTeamInfo[i][6].talent	 	= tmpCardXMLInfo.talent
			OurTeamInfo[i][6].sl	 		= tmpCardXMLInfo.starLevel
			OurTeamInfo[i][6].msl	 		= tmpCardXMLInfo.maxStarLevel
			OurTeamInfo[i][6].isLeader      = false
		end
	end
end

function SetCurrentSelectedTeamPageID(pageID)
	CurrentSelectedTeamPageID = pageID
end

function GetTeamIdByPageID(pageID)
	for i = 0, OurTeamSelectPagesNum - 1 do
		if OurTeamSelectPageID[i] == pageID then
			return i + 1
		end
	end
end

function ShowPrevTeamPage(self)
	OurTeamSelectPagesView:gotoPrevPage()
end

function ShowNextTeamPage(self)
	OurTeamSelectPagesView:gotoNextPage()
end



-- *********************************************************************
-- 查看对手或排行榜玩家的卡片详情后 返回到PVP界面时，重新加载其头像图片
-- *********************************************************************
ImgViewToRestoreContainer = nil
ImgViewToRestoreContainerSize = 0

NeedToRestoreImgViews = false

function ClearImgViewContainer()
	--XCLOG("ok in ClearImgViewContainer ... ")
	ImgViewToRestoreContainer = nil
	ImgViewToRestoreContainer = {}
	ImgViewToRestoreContainerSize = 0
end

function RegisterImgViewToRestore(ImgView, ImgFile)
	--XCLOG("ok in RegisterImgViewToRestore ... ImgFile:" .. ImgFile)
	if ImgViewToRestoreContainer == nil then
		ClearImgViewContainer()
	end
	SetupNeedToRestoreImgViewsFlag()
	ImgViewToRestoreContainerSize = ImgViewToRestoreContainerSize + 1
	ImgViewToRestoreContainer[ImgViewToRestoreContainerSize] = {}
	ImgViewToRestoreContainer[ImgViewToRestoreContainerSize].ImgFile = ImgFile
	ImgViewToRestoreContainer[ImgViewToRestoreContainerSize].ImgView = ImgView
end

function RestoreRegisteredImgViews()
	--XCLOG("ok in RestoreRegisteredImgViews ... ImgViewToRestoreContainerSize:" .. ImgViewToRestoreContainerSize)
	local item = nil
	for i = 1, ImgViewToRestoreContainerSize do
		item = ImgViewToRestoreContainer[i]
		if item ~= nil then
			thisGroup:RetainDynamicImage(item.ImgFile)
			item.ImgView:setDynamicImage(item.ImgFile)
		end
	end
end

function NeedToRestoreImgViewsFlag()
	return NeedToRestoreImgViews
end

function SetupNeedToRestoreImgViewsFlag()
	--XCLOG("ok in SetupNeedToRestoreImgViewsFlag ... ")
	NeedToRestoreImgViews = true
end

function ClearNeedToRestoreImgViewsFlag()
	--XCLOG("ok in ClearNeedToRestoreImgViewsFlag ... ")
	NeedToRestoreImgViews = false
end



























