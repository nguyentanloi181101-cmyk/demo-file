
-- *************************************************
-- Tutorial Functions
-- *************************************************


TutorialFlag = false
TutorialStepCounter = 0

GuideStep = 0
ClientEventData = nil
TopPanelMySelfPortraitImgKey = 0

TutorialStepFunc = {}

--向导步骤id
--GUIDE_BATTLE_FIRST      = 1              --第一次战斗
--GUIDE_EDIT_TEAM         = 2              --编辑队伍
--GUIDE_SWALLOW_CARD      = 3              --吞噬卡片
--GUIDE_BATTLE_SECOND     = 4              --第二次战斗
--GUIDE_CALL_HERO         = 5              --英雄召唤
--GUIDE_EDIT_TEAM_SECOND  = 6              --第二次编辑队伍
--GUIDE_CREATE_NAME       = 7              --取名
--GUIDE_BATTLE_THIRD		= 8				 --第三次战斗
--GUIDE_SWALLOW_CARD_SECOND     = 9        --第二次吞噬卡片
--GUIDE_UPGRADE_HERO      = 10             --升星进阶
--GUIDE_FINAL_STEP = GUIDE_UPGRADE_HERO     --向导最后一步


kBattleTutorialStep_PrevTalk1 = 1

kBattleTutorialStep_Battle1_1 = 2
kBattleTutorialStep_Battle1_3 = 3
kBattleTutorialStep_Battle1_4 = 4
--kBattleTutorialStep_Battle1_6 = 5
--kBattleTutorialStep_Battle1_7 = 6
kBattleTutorialStep_Battle1_8 = 5
kBattleTutorialStep_Battle1_9 = 6

kBattleTutorialStep_Battle2_1 = 7
--kBattleTutorialStep_Battle2_2 = 10

TutorialStepEventBaseID = 20100

function IsInTutorial()
	return TutorialFlag
end

function GetTutorialEventCounter()
	return TutorialStepCounter
end

function ResetTutorial()
	TutorialFlag = false
end

function StartGuideMode()
    GetGuideStep()
    --XCLOG("OK IN BattleMainFrame StartGuideMode ... GuideStep:" .. GuideStep)
    if GuideStep == GUIDE_BATTLE_FIRST or GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD then
    	TutorialFlag = true
    	InitTutorialSteps()
		MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(true)
    	return
    end
    TutorialFlag = false
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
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

function RequestBackEndToRecordGuideStep()
    if GuideStep == GUIDE_BATTLE_FIRST or GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD then
        ClearRookieGuideMask()
        if GuideStep == GUIDE_BATTLE_THIRD then
        	ClientEventData.guide = GUIDE_FINAL_STEP
	        sendEvent(EVENT_GUIDE_FINAL_STEP_NOTICE, nil, "SelectBattleWindow")
	        if PlatformM50TutorialEnd ~= nil then
        		PlatformM50TutorialEnd()
        	end
        	if PlatformMyanmarTutorialEnd ~= nil then
        		PlatformMyanmarTutorialEnd()
        	end
        	if PlatfromMKHtrackingTouturialEnd ~= nil then
        		PlatfromMKHtrackingTouturialEnd()
        	end
        else
        	ClientEventData.guide = GuideStep + 1
        end
        local obj = {}
        obj.guide = ClientEventData.guide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, GuideStepName[GuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        --XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
	local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end

function InitTutorialSteps()
	RookieGuideRegisterGroup("BattleMainFrame")
	
	if OurTeam[0].RoleName == "xiaobao2" then
		TopPanelMySelfPortraitImgKey = kRookieGuideTopPortraitXiaobao
	elseif OurTeam[0].RoleName == "guoxiang2" then
		TopPanelMySelfPortraitImgKey = kRookieGuideTopPortraitGuoxiang
	else
		TopPanelMySelfPortraitImgKey = kRookieGuideTopPortraitYuanchengzhi
	end
	
	TutorialStepFunc[kBattleTutorialStep_PrevTalk1] = TutorialStepFunc1
	
	TutorialStepFunc[kBattleTutorialStep_Battle1_1] = TutorialStepFunc9
	
	TutorialStepFunc[kBattleTutorialStep_Battle1_3] = TutorialStepFunc11
	TutorialStepFunc[kBattleTutorialStep_Battle1_4] = TutorialStepFunc12
	
--	TutorialStepFunc[kBattleTutorialStep_Battle1_6] = TutorialStepFunc14
--	TutorialStepFunc[kBattleTutorialStep_Battle1_7] = TutorialStepFunc15

	TutorialStepFunc[kBattleTutorialStep_Battle1_8] = TutorialStepFunc16
	TutorialStepFunc[kBattleTutorialStep_Battle1_9] = TutorialStepFunc17
	
	TutorialStepFunc[kBattleTutorialStep_Battle2_1] = TutorialStepFunc18
--	TutorialStepFunc[kBattleTutorialStep_Battle2_2] = TutorialStepFunc19
	
	if GuideStep == GUIDE_BATTLE_FIRST then
		TutorialStepCounter = kBattleTutorialStep_PrevTalk1
	elseif GuideStep == GUIDE_BATTLE_SECOND then
		TutorialStepCounter = kBattleTutorialStep_Battle2_1
	end
end

function ShowTutorialStep(funcIndex)
	local index = funcIndex
	if index == nil then
		index = TutorialStepCounter
	end
	(TutorialStepFunc[index])()
	if index > 1 then
		sendBuiltInStatEvent(TutorialStepEventBaseID + (index - 1))
	end
	TutorialStepCounter = TutorialStepCounter + 1
end

--1
function TutorialStepFunc1()
	--XCLOG("OK IN TutorialStepFunc1 ..")
	-- RookieGuideTopPanelAppendText("小师妹：“少侠,我们先拿几个小喽啰来练手.”", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText1"), "Default-24", 24, "ffffffff")

	RookieGuideUpLoadTopPanelContent()
	RookieGuideSetupTopPortrait(kRookieGuideTopPortraitGuide)
	RookieGuideSetMode2CallBack(TutorialStepFunc1Aux)	
	RookieGuideShowMaskMode2(true)
	PlayVoicePrompt(2, 1, MainFrame, 1.0)		--01练手小罗罗
end
function TutorialStepFunc1Aux()
	--XCLOG("OK IN TutorialStepFunc1Aux ... ")
	ClearRookieGuideMask()
	StartTrans(0)
end

--9
function TutorialStepFunc9()
	--XCLOG("OK IN TutorialStepFunc9 ..") -- 0
	MTGestureRestrictTAP(1)
	MTGestureRestrictTAP(2)
	PlayVoicePrompt(2, 2, MainFrame)			--02点击控制人物战斗
	ShowNormalIndicator(0)
	ShowNormalIndicator(1)
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainFrame_ControlPanelFrame)
	RookieGuideShowMaskMode1(tx, ty, tw * 0.5, th, true)
	-- RookieGuideTopPanelAppendText("        点击操作框控制角色战斗", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText2"), "Default-24", 24, "ffffffff")
	RookieGuideUpLoadTopPanelContent()
end

--11
function TutorialStepFunc11()
	--XCLOG("OK IN TutorialStepFunc11 ..")		-- 1
	local target = TargetSelectBtn[0]
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
	RookieGuideSetMode4Target(target, false, false)
	RookieGuideShowMaskMode4(tx, ty, tw, th, true)
	RookieGuideShowFingerTip(tcx, tcy - 30)
	-- RookieGuideTopPanelAppendText("点击怪物锁定目标，如不手动锁定，系统也会帮您自动锁定目标.", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText3"), "Default-24", 24, "ffffffff")
	RookieGuideUpLoadTopPanelContent()
end        
  
--12  	
function TutorialStepFunc12()
	--XCLOG("OK IN TutorialStepFunc12 ..")		-- 2
	ClearRookieGuideMask()
	-- RookieGuideTopPanelAppendText("尝试一下从左向右滑动操作框吧，会发动全体出击哦！", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText4"), "Default-24", 24, "ffffffff")
	RookieGuideUpLoadTopPanelContent()
	ShowSlideIndicator()
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainFrame_ControlPanelFrame)
	RookieGuideShowMaskMode4(tx, ty, tw, th, true)
	MTGestureRestrictSWIPERIGHT(1)
	MTGestureRestrictSWIPERIGHT(2)
end        

--16
function TutorialStepFunc16()
	--XCLOG("OK IN TutorialStepFunc16 ..")		-- 5
	StopRoundCircle()
	PlayVoicePrompt(2, 7, MainFrame)  	--08攻击敌人可以获得能量   	
	local target = AttackDropList[kAttackDropTypeBP][0].BaseView
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
	-- RookieGuideSetupDescMark(0, tcx, tcy - 10, "释放必杀技能的魂气", "Default-24", 24,"ffffffff")
	RookieGuideSetupDescMark(0, tcx, tcy - 10, GetMultiLang("ml_BattleMainFrame&&TutorialText5"), "Default-24", 24,"ffffffff")
	-- RookieGuideTopPanelAppendText("攻击敌人可以得到能量，能量槽满即可释放必杀技。", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText6"), "Default-24", 24, "ffffffff")
	RookieGuideUpLoadTopPanelContent()
	
	RookieGuideSetMode3CallBack(TutorialStepFunc16Aux)	
	RookieGuideShowMaskMode3(true)	
end       
function TutorialStepFunc16Aux()
	--XCLOG("OK IN TutorialStepFunc16Aux ... ")
	ClearRookieGuideMask()
	MainFrame:setDelayEvent(0.3, "TutorialStepFunc16AuxDelayEvent", 0)
end
function TutorialStepFunc16AuxDelayEvent()
	RoundState = kRoundStateOurTurn
	ResumeRoundCircle()
end
  
--17
function TutorialStepFunc17()
	--XCLOG("OK IN TutorialStepFunc17 ..")		-- 8
	local target = BPballBtn[0]
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
	RookieGuideSetMode4Target(target, false, true)	
	--MTGestureRestrictSWIPEUP(1)
	--PlayVoicePrompt(2, 8, MainFrame) 	--09必杀技的能量收集满了，按照提示向上滑动
	ShowBPballIndicatorPosX(0)
	RookieGuideShowMaskMode4(tx, ty, tw, th, true)
	-- RookieGuideTopPanelAppendText("点击能量珠, 释放必杀技。", "Default-24", 24, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText7"), "Default-24", 24, "ffffffff")
	--RookieGuideShowBurstAttackTip(tcx, tcy + 15)
	RookieGuideUpLoadTopPanelContent()
end    	
  	
  	
--18
function TutorialStepFunc18()
	--XCLOG("OK IN TutorialStepFunc18 ..")
	StopRoundCircle()  
	--PlayVoicePrompt(4, 1, MainFrame) 		--22每次攻击还能掉落银币和粮食，攻击越多掉落越多，尽情战斗吧
	-- RookieGuideTopPanelAppendText("每次攻击都有机会掉落红心，红心可回复武侠血量，回复值越高，回复的血量越多", "Default-20", 20, "ffffffff")
	RookieGuideTopPanelAppendText(GetMultiLang("ml_BattleMainFrame&&TutorialText8"), "Default-20", 20, "ffffffff")
	RookieGuideUpLoadTopPanelContent()
	RookieGuideSetupTopPortrait(kRookieGuideTopPortraitGuide)
	RookieGuideSetMode2CallBack(TutorialStepFunc18Aux)	
	RookieGuideShowMaskMode2(true)	
end
function TutorialStepFunc18Aux()
	--XCLOG("OK IN TutorialStepFunc18Aux ... ")
	ClearRookieGuideMask()
	RoundState = kRoundStateOurTurn
	ResumeRoundCircle()
	sendBuiltInStatEvent(TutorialStepEventBaseID + kBattleTutorialStep_Battle2_1)
end




-- ************************************************************************************************************************************
-- Command Button Indicator SEGMENT 
-- ************************************************************************************************************************************
kCmdBtnIndicatorTypeNone	= 0
kCmdBtnIndicatorTypeNormal 	= 1
kCmdBtnIndicatorTypeBurst	= 2

CommandBtnIndicatorStatus = {}

function CommandBtnIndicatorInit()
	ResetCommandBtnIndicator()
end

function ResetCommandBtnIndicator()
	CommandBtnIndicatorStatus[0] = kCmdBtnIndicatorTypeNone
	CommandBtnIndicatorStatus[1] = kCmdBtnIndicatorTypeNone
	CommandBtnIndicatorStatus[2] = kCmdBtnIndicatorTypeNone
	CommandBtnIndicatorStatus[3] = kCmdBtnIndicatorTypeNone
	CommandBtnIndicatorStatus[4] = kCmdBtnIndicatorTypeNone
	CommandBtnIndicatorStatus[5] = kCmdBtnIndicatorTypeNone
end

function ShowNormalIndicator(CmdIndex)
	--XCLOG("OK IN ShowNormalIndicator .. CmdIndex:" .. CmdIndex)
	if CommandBtnIndicatorStatus[CmdIndex] ~= kCmdBtnIndicatorTypeBurst then
		local target = CommandBtn[CmdIndex]
		local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
		RookieGuideShowMultiFingerTip(CmdIndex, tcx, tcy - 30)
		CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeNormal
	end
end

function HideNormalIndicator(CmdIndex)
	--XCLOG("OK IN HideNormalIndicator .. CmdIndex:" .. CmdIndex)
	if CommandBtnIndicatorStatus[CmdIndex] ~= kCmdBtnIndicatorTypeBurst then
		RookieGuideHideMultiFingerTip(CmdIndex)
		CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeNone
	end
end

function ShowNormalIndicator2Sec(CmdIndex)
	--XCLOG("OK IN ShowNormalIndicator2Sec .. CmdIndex:" .. CmdIndex)
	if CommandBtnIndicatorStatus[CmdIndex] ~= kCmdBtnIndicatorTypeBurst then
		local target = CommandBtn[CmdIndex]
		local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
		RookieGuideShowMultiFingerTip2Sec(CmdIndex, tcx, tcy - 30)
		CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeNormal
	end
end

function ShowBurstIndicator(CmdIndex)
	--XCLOG("OK IN ShowBurstIndicator .. CmdIndex:" .. CmdIndex)
	if CommandBtnIndicatorStatus[CmdIndex] == kCmdBtnIndicatorTypeNormal then
		HideNormalIndicator(CmdIndex)
	end
	local target = CommandBtn[CmdIndex]
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
	RookieGuideShowBurstAttackTipSolo(tcx, tcy + 15)
	CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeBurst
end

function ShowBurstIndicator2Sec(CmdIndex)
	do return end
	--XCLOG("OK IN ShowBurstIndicator2Sec .. CmdIndex:" .. CmdIndex)
	if CommandBtnIndicatorStatus[CmdIndex] == kCmdBtnIndicatorTypeNormal then
		HideNormalIndicator(CmdIndex)
	end
	local target = CommandBtn[CmdIndex]
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(target)
	RookieGuideShowBurstAttackTipSolo2Sec(tcx, tcy + 15)
	CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeBurst
end

function HideBurstIndicator(CmdIndex)
	--XCLOG("OK IN HideBurstIndicator .. CmdIndex:" .. CmdIndex)
	RookieGuideHideBurstAttackTipSolo()
	CommandBtnIndicatorStatus[CmdIndex] = kCmdBtnIndicatorTypeNone
end 

function ShowSlideIndicator()
	--XCLOG("OK IN ShowSlideIndicator ")
	MainFrame_ControlPanelFrame_CommandFrame_TutorialSlideFX:setHide(false)
end

function HideSlideIndicator()
	--XCLOG("OK IN HideSlideIndicator")
	MainFrame_ControlPanelFrame_CommandFrame_TutorialSlideFX:setHide(true)
end


IsSlidedInCurrentRound = false
function SetSlideIndicatorRoundFlag(sw)
	IsSlidedInCurrentRound = sw
end

function HasSlidedInCurrentRound()
	return IsSlidedInCurrentRound
end








