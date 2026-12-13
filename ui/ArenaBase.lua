-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

BanPickBattleKey = nil
function onShow()
	--XCLOG("show Arena")
	if QuitArenaWindow == true or IsDirectPVP == true then
		--XCLOG("QuitArenaWindow == true")
		ShowChallengeMainUI(false)
	elseif IsBanPickPVP == true then
		UIMainFrame_Challenge:setHide(true)
		UIMainFrame_TopPanel:setHide(true)
		StartBanPickBattleRequest()	
	else
		--XCLOG("QuitArenaWindow == false")
		ShowChallengeMainUI(true)
	end
	QuitArenaWindow = true
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true )
	BeginCloudMoving()

	if NeedToRestoreImgViewsFlag() == true then
		RestoreRegisteredImgViews()
	end
end 

function onHide()
	thisGroup:ReleaseAllDynamicImage()
	StopCloudMoving()
end

function onLoad()
	GeneralInitialization()
	MainInitialization()
end


function GeneralInitialization()
	thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(LOCAL_EVENT_TEAM_PAGE_CHANGED, LOCAL_EVENT_TEAM_PAGE_CHANGED)
    thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_ARENA_JUMP_INTO_EXCHANGE, EVENT_ARENA_JUMP_INTO_EXCHANGE)
    thisGroup:addListenerMsgRange(EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW, EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_SEND_HELP_MSG, EVENT_SEND_HELP_MSG)
    thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_CALLBACK, EVENT_UP_FIGHT_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_HIDE_ARENA_VIEW,EVENT_HIDE_ARENA_VIEW)
	thisGroup:addListenerMsgRange(EVENT_ARENA_START_DIRECT_PVP,EVENT_ARENA_START_DIRECT_PVP)
	thisGroup:addListenerMsgRange(EVENT_ARENA_START_FORTRESS_PVP,EVENT_ARENA_START_FORTRESS_PVP)
	thisGroup:addListenerMsgRange(EVENT_ARENA_START_FORTRESS_PVP_HISTORY,EVENT_ARENA_START_FORTRESS_PVP_HISTORY)
    thisGroup:addListenerMsgRange(EVENT_ARENA_START_LEITAI_PVP,EVENT_ARENA_START_LEITAI_PVP)

    thisGroup:addListenerMsgRange(EVENT_ARENA_START_WULINLUNJIAN_STAGE1_PVP,EVENT_ARENA_START_WULINLUNJIAN_STAGE1_PVP)
    thisGroup:addListenerMsgRange(EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP,EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP)
    thisGroup:addListenerMsgRange(EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP_REPLAY,EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP_REPLAY)

    thisGroup:addListenerMsgRange(EVENT_ARENA_START_CROSS_SERVER_PVP,EVENT_ARENA_START_CROSS_SERVER_PVP)
    thisGroup:addListenerMsgRange(EVENT_ARENA_BACK_START_CROSS_SERVER_PVP,EVENT_ARENA_BACK_START_CROSS_SERVER_PVP)
    thisGroup:addListenerMsgRange(EVENT_PAUSE_GAME_IN_BATTLE,EVENT_PAUSE_GAME_IN_BATTLE)
    thisGroup:addListenerMsgRange(EVENT_RESUME_GAME_IN_BATTLE,EVENT_RESUME_GAME_IN_BATTLE)
    thisGroup:addListenerMsgRange(EVENT_SEND_ARENA_BATTLE_INFO,EVENT_SEND_ARENA_BATTLE_INFO)
    thisGroup:addListenerMsgRange(EVENT_SEND_BAN_PICK_BATTLE_INTO, EVENT_SEND_BAN_PICK_BATTLE_INTO) -- banpick 战斗数据


    
    
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

BattleLoadFlag = false
function MainInitialization()
	MultiLangInit()
	InfoPanelInitialization()
	BattleFieldInitialization()
	ActionParserInitialization()
	ArenaConfirmUIInitialization()
	StageTitleInitialization()
	RoundInitialization()
	ChallengeInitialization()
	CountDownInitialization()
	InfoPanelBPFlashInitialization()
	ActionOrderArbitrationInitialization()
	DamageParticleFXInitialization()
	OurBurstAttackCutInInitialization()
	EnemyBurstAttackCutInInitialization()
	HPShowInitialization()
	SpecialAttackShowViewPoolInitialization()
	AttackDropInitialization()
	OurAttackDropInitialization()
	HPShowInitialization()
	BatterAttackInitialization()
	AbnormalStatusInit()
	BuffSystemInitialization()
	JointAttackInitialization()
	IntroInitialization()
	ResultPanelInitialization()
	PendingAttackTableInit()
	DailyRewardInitialization()
	HatredInitialization()
	MagicSuiteFXInit()
	ImgResourceInit()
	BattleStatsInit()
	RepuExchangeInit()
	ArenaRulesGuideInit()
	ArenaHistoryInit()
	MissEffectInit()
	CloudMovingInit()
	InfoPanelAtkIndicatingInit()
	PetStandInit()
	PetPassiveSkillManagerInit()
	RivalPetPassiveSkillManagerInit()
	CloudViewInitialition()
	
	RankListAccessRequiredLevel = GetDataFromDataCenterByKey("global_setting&&arenaRankListAccessRequiredLevel&&value")
	if RankListAccessRequiredLevel == nil then
		RankListAccessRequiredLevel = 0
	end
	PVPDmgCtrlFactor = GetDataFromDataCenterByKey("global_setting&&PVPDamageCtrlFactor&&value")
	if PVPDmgCtrlFactor == nil then
		PVPDmgCtrlFactor = 1.0
	end
	PVPHealCtrlFactor = GetDataFromDataCenterByKey("global_setting&&PVPHealCtrlFactor&&value")
	if PVPHealCtrlFactor == nil then
		PVPHealCtrlFactor = 1.0
	end
	InitMulitLang()
end

function ImgResourceInit()
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "0.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "1.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "2.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "3.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "4.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "5.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "6.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "7.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "8.png")
	thisGroup:RetainImage(RedNumberCharImgFilePath .. "9.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "9.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "8.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "7.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "6.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "5.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "4.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "3.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "2.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "1.png")
	thisGroup:RetainImage(NormalNumberCharImgFilePath .. "0.png")
	thisGroup:RetainImage("png/ui/frames/green_bg.png")
	thisGroup:RetainImage("png/ui/frames/blue_bg.png")
	thisGroup:RetainImage("png/ui/frames/purple_bg.png")
	thisGroup:RetainImage("png/ui/frames/green_frame.png")
	thisGroup:RetainImage("png/ui/frames/blue_frame.png")
	thisGroup:RetainImage("png/ui/frames/purple_frame.png")
	thisGroup:RetainImage("png/ui/frames/orange_bg.png")
	thisGroup:RetainImage("png/ui/frames/orange_frame.png")
	thisGroup:RetainImage("png/ui/frames/red_bg.png")
	thisGroup:RetainImage("png/ui/frames/red_frame.png")
	thisGroup:RetainImage(BattleElementImageFile[kElementFire])
	thisGroup:RetainImage(BattleElementImageFile[kElementWater])
	thisGroup:RetainImage(BattleElementImageFile[kElementThunder])
	thisGroup:RetainImage(BattleElementImageFile[kElementDark])
	thisGroup:RetainImage(BattleElementImageFile[kElementLight])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[1])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[2])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[3])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[4])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[5])
	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[6])
	thisGroup:RetainImage(ProfessionImageFile[1])
	thisGroup:RetainImage(ProfessionImageFile[2])
	thisGroup:RetainImage(ProfessionImageFile[3])
	thisGroup:RetainImage(ProfessionImageFile[4])
	thisGroup:RetainImage(ProfessionImageFile[5])
	thisGroup:RetainImage(CmdBtnStarFile[1])
	thisGroup:RetainImage(CmdBtnStarFile[2])
	thisGroup:RetainImage(CmdBtnStarFile[3])
	thisGroup:RetainImage(CmdBtnStarFile[4])
	thisGroup:RetainImage(CmdBtnStarFile[5])
	thisGroup:RetainImage(CmdBtnStarFile[6])
	thisGroup:RetainImage(CmdBtnStarFile[7])
	thisGroup:RetainImage(CmdBtnStarFile[8])
	thisGroup:RetainImage(CmdBtnStarFile[9])
	thisGroup:RetainImage(CmdBtnStarFile[10])
	thisGroup:RetainImage("png/battle/UI/headbg_green.png")
	thisGroup:RetainImage("png/battle/UI/headbg_blue.png")
    thisGroup:RetainImage("png/battle/UI/headbg_red.png")
	thisGroup:RetainImage("png/battle/UI/headbg_purple.png")
	thisGroup:RetainImage("png/battle/UI/headbg_orange.png")
	
	thisGroup:RetainImage("png/battle/UI/headframe_green.png")
	thisGroup:RetainImage("png/battle/UI/headframe_blue.png")
	thisGroup:RetainImage("png/battle/UI/headframe_purple.png")
	thisGroup:RetainImage("png/battle/UI/headframe_orange.png")
    thisGroup:RetainImage("png/battle/UI/headframe_red.png")

	thisGroup:RetainImage(PetSkillIndicatorImg[0])
	thisGroup:RetainImage(PetSkillIndicatorImg[1])
	thisGroup:RetainImage(PetSkillIndicatorImg[2])
	thisGroup:RetainImage(PetSkillIndicatorImg[3])
end

function InitMulitLang()
	UIMainFrame_RepuExchange_RepuTitle:setText(GetMultiLang("ml_Arena&&CurrentRepu"))
	UIMainFrame_Affirmance_EnemyTeam_BattlePointLabel:setText(GetMultiLang("ml_Arena&&FightingRating"))
	UIMainFrame_TopPanel_OfficialStage:setText(GetMultiLang("ml_Arena&&jiangli"))
	UIMainFrame_TopPanel_RankList:setText(GetMultiLang("ml_HeroAltarWindow&&rank_btn"))
	ArenaHistory_Nothing:setText(GetMultiLang("ml_Arena&&biwujilu"))
	MainFrame_VSResultFrame_BanPickResult_GradeAddLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeAdd"))
	MainFrame_VSResultFrame_BanPickResult_CurrentGradeLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeNum"))
	MainFrame_VSResultFrame_BanPickResult_GradeInfoLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeName"))
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function PauseBattleAndBgMusic()
	FreezeBattleField()
	MuteMusic(true)
	MuteSound(true)
end

function ResumeBattleAndBgMusic()
	UnfreezeBattleField()
	MuteMusic(false)
	MuteSound(false)
end

function onEvent(msgid, is)
   	--if msgid == LOCAL_EVENT_ATTACK_DAMAGE_HAPPENED then
--   		if is:available() then
--            OnEventDamageHappened(is)
--        end	
--    elseif msgid == LOCAL_EVENT_ATTACK_PLAY_PARTICLE_FX then
--    	if is:available() then
--            OnEventPlayDamageParticleFX(is)
--        end
--    elseif msgid == LOCAL_EVENT_ATTACK_BODY_SHAKE then
--        if is:available() then
--            OnEventBodyShake(is)
--        end
--    elseif msgid == LOCAL_EVENT_ATTACK_PLAY_SINGLE_PARTICLE_FX then
--        if is:available() then
--            OnEventPlaySingleDamageParticleFX(is)
--        end
--    elseif msgid == EVENT_SETUP_BATTLE_INFO then
--    	if is:available() then
--    		OnEventPreprocessBattleInfo(is)
--    	end 
    if msgid == LOCAL_EVENT_TEAM_PAGE_CHANGED then
    	--XCLOG("LOCAL_EVENT_TEAM_PAGE_CHANGED")
    	SetCurrentSelectedTeamPageID(is:readInt())
		UpdateLeaderSkillDesc()
	elseif msgid == EVENT_PAUSE_GAME_IN_BATTLE then
   		--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 1")
   		if (BattleIsON == false) then
   			--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
   			return
   		end 
   		PauseBattleAndBgMusic()
   		--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 2")
   	elseif msgid == EVENT_RESUME_GAME_IN_BATTLE then
   	    --XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 1")
   	    if (BattleIsON == false) then
   	    	--XCLOG("EVENT_RESUME_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
   	    	return
   	    end 
   	    ShowMessage(MainFrame, "hint", nil, GetMultiLang("ml_BattleMainFrame&&ResumeGame"), nil, nil, ResumeBattleAndBgMusic, nil, false)
   	    --XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 2")

	elseif msgid == EVENT_GAME_LOG_OUT then
		OnEventGameLogout()

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
		
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
        
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
    elseif msgid == EVENT_ARENA_JUMP_INTO_EXCHANGE then
    	--XCLOG("通知pvp显示声望兑换界面")
    	NeedToShowExchangeAfterOnShow = true
    	
    elseif msgid == EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW then
    	--XCLOG("EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW")
    	UIMainFrame:setHide(false)
    	
    elseif msgid == EVENT_SEND_HELP_MSG then
    	--XCLOG("战斗失败发送显示按钮")
		ShowUpFightMsg(is)

	elseif msgid == EVENT_UP_FIGHT_CALLBACK then
		--XCLOG("我要变强")
		UpFightBtnClick(is)

	elseif msgid == EVENT_HIDE_ARENA_VIEW then
		--XCLOG("返回！！！！！！")
		--从比武兑换界面连续返回两次，到HomeWindow
    	OnPressBackButton()
    	local window = UI:FindGroup("HomeWindow")
    	if window:isHide() == false then
    		window:setHide(true)
    	end
    	QuitArena()
    	OnPressBackButton()
    elseif msgid == EVENT_ARENA_START_DIRECT_PVP then
    	--XCLOG("IsDirectPVP == true")
    	IsDirectPVP = true
    	local uid = is:readUTF8()
    	GetDirectPVPRivalDetail(uid)
		GetDirectPVPBattle(uid)
	elseif msgid == EVENT_ARENA_START_FORTRESS_PVP then
		IsFortressPVP = true
    	--XCLOG("FORTRESS PVP...")
    	local info = is:readUTF8()
		GetFortressPVPBattle(info)
	elseif msgid == EVENT_ARENA_START_FORTRESS_PVP_HISTORY then
		IsFortressPVP = true
    	--XCLOG("REPLAY FORTRESS PVP HISTORY...")
    	local info = is:readUTF8()
		GetFortressPVPBattleHistory(info)				
    elseif msgid == EVENT_ARENA_START_LEITAI_PVP then
        --XCLOG("EVENT_ARENA_START_LEITAI_PVP")
    	local taskID = is:readUTF8()
    	local enemyUID = is:readUTF8()
    	GetLeiTaiPVPRivalDetail(taskID,enemyUID)

    elseif msgid == EVENT_ARENA_START_WULINLUNJIAN_STAGE1_PVP then
        --XCLOG("EVENT_ARENA_START_WULINLUNJIAN_STAGE1_PVP")
        local battleCountLeftBeforeCurrentBattle = is:readInt()
        local enemyUID = is:readUTF8()
        SendWulinlunjianERoundGetPVPRivalDetailRequest(battleCountLeftBeforeCurrentBattle, enemyUID)

    elseif msgid == EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP then
        --XCLOG("EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP")
        local battleCountLeftBeforeCurrentBattle = is:readInt()
        local rivalDetailInfoStr = is:readUTF8()
        local battleDataStr = is:readUTF8()
        StartWulinlunjianFRoundFighting(battleCountLeftBeforeCurrentBattle, rivalDetailInfoStr, battleDataStr)

    elseif msgid == EVENT_ARENA_START_CROSS_SERVER_PVP then
    	--XCLOG("EVENT_ARENA_START_CROSS_SERVER_PVP")
    	local enemyUID = is:readUTF8()
    	local enemyrank = is:readUTF8()
    	local enemyZone = is:readUTF8()
    	local enemydata = is:readUTF8()
    	GetCrossServerPVPRivalDetail(enemyUID,enemyrank,enemyZone,enemydata)
    elseif msgid == EVENT_ARENA_BACK_START_CROSS_SERVER_PVP then
    	--XCLOG("EVENT_ARENA_START_CROSS_SERVER_PVP")
    	local key = is:readUTF8()
    	local defense = is:readBool()
    	SendBackBeginCrossServerTask(key, defense)

    elseif msgid == EVENT_ARENA_START_WULINLUNJIAN_STAGE2_PVP_REPLAY then
        --XCLOG("EVENT_ARENA_START_CROSS_SERVER_PVP")
        local rivalUid = is:readInt()
        local battleReportKey = is:readUTF8()
        SendBeginWulinlunjianFRoundReplayTask(rivalUid, battleReportKey)

    elseif msgid == EVENT_SEND_ARENA_BATTLE_INFO then
    	local enemydata = is:readUTF8()
    	ArenaBattleEndDataJson = is:readUTF8()
    	StartAllianceCastleBattle(enemydata)
    elseif msgid == EVENT_SEND_BAN_PICK_BATTLE_INTO then
    	--XCLOG("EVENT_SEND_BAN_PICK_BATTLE_INTO ")
    	IsBattlePlayBack = is:readBool()
    	BanPickBattleKey = is:readUTF8()
    	IsBanPickPVP = true
    	-- local str = is:readUTF8()
    	-- local battleData = json4lua_decode(str)
    	-- StartBanPickBattle(battleData)
    	-- StartBanPickBattleRequest()
    end
end  

--在战斗中调接口
function StartBanPickBattleRequest()
	BanPickBattleMask:setHide(false)
	local dataTable = {}
	dataTable[1] = "Battle.banPickBattleReprot"
	dataTable[2] = { BanPickBattleKey }
	local dataTableJsonStr = json4lua_encode( dataTable )
	--XCLOG("GoBattleRequest: "..tostring(dataTableJsonStr))
	sendBackEndRequest(thisGroup, dataTableJsonStr, "StartBanPickBattleRequestCallback", 1)
end

function StartBanPickBattleRequestCallback(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then 
    	local data = json4lua_decode(str)
    	StartBanPickBattle(data)
    	BanPickBattleKey = nil
    else
    	ShowErrorCodeMessage(ec)
    end
end

--start banpick battle
function StartBanPickBattle(battleData)
	EndArenaBattleInfo  = battleData
	--XCLOG("StartBanPickBattle "..tostring(GetPlayerUID()))
	SelfHeroInfo      	= battleData.challenger
	RivalHeroInfo		= battleData.challenged
	-- --XCLOG("EndArenaBattleInfo.win: "..tostring(EndArenaBattleInfo.win))
	AreanBattleActions  = battleData.actions
	AreanBattleActors   = battleData.actors
	ShowWait(DoRealJobStartBanPickBattle, MainFrame)
end

-- ban pick
function DoRealJobStartBanPickBattle()
    sendEvent(EVENT_DATACENTER_PLAYER_INFO_CHANGE_ARENACOUNT, nil, "Header")
    ClearImgViewContainer()
    SetupSelfInfo()
    StopBackgroundMusic()
    OnPrepareBattle()
    OnStartBattle()
    HideArenaConfirmUI()
    BanPickBattleMask:setHide(true)
end

function ShowUIFrame()
	UIMainFrame:setHide(false)
end

function HideUIFrame()
	UIMainFrame:setHide(true)
end


function PlayUIBGMusic(MusicKey, isRepeat)
	local src = BGMusicSrcs[MusicKey]
	if src == nil then
		src = BGMusicSrcs["MainUIMusic"]
	end
	if isRepeat == nil then
		isRepeat = true
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(src)
    bos:writeBool(isRepeat)
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_CHANGE_MUSIC, bis, "UIMainFrame")
end

function CardTalentToItemBgFile2(t)
	if t <= 10 then
		return "png/ui/frames/green_bg.png"
	elseif t < 13 then
		return "png/ui/frames/blue_bg.png"
	elseif t < 15 then
		return "png/ui/frames/purple_bg.png"
    elseif t < 16 then
        return "png/ui/frames/orange_bg.png"
	else
		return "png/ui/frames/red_bg.png"
	end
end

function CardTalentToItemFrameFile2(t)
	if t <= 10 then
		return "png/ui/frames/green_frame.png"
	elseif t < 13 then
		return "png/ui/frames/blue_frame.png"
	elseif t < 15 then
		return "png/ui/frames/purple_frame.png"
    elseif t < 16 then
        return "png/ui/frames/orange_frame.png"
    else
        return "png/ui/frames/red_frame.png"
	end
end


-- *************************************************
-- Multi Language Management Functions
-- *************************************************
MultiLangTable = {}

function MultiLangInit()
	MultiLangTable["Speed"] = GetMultiLang("ml_HeroFullInfoWindow&&speed")
end

function GetMultiLangStr(key)
	local s = MultiLangTable[key]
	if s == nil then
		s = ""
	end
	return s
end










