-- BattleMainFrameAllianceBoss.lua

-- ************************************************************************************************************************************
-- Alliance Battle Boss Skill Manager
-- ************************************************************************************************************************************
AllianceBattleBossTriggerNum = 6

AllianceBattleBossTriggerKeyTable = {}

kAllianceBattleBossTriggerLevel1 = 1
kAllianceBattleBossTriggerLevel2 = 2
kAllianceBattleBossTriggerLevel3 = 3
kAllianceBattleBossTriggerLevel4 = 4
kAllianceBattleBossTriggerLevel5 = 5
kAllianceBattleBossTriggerLevel6 = 6
kAllianceBattleBossTriggerLevel7 = 7

AllianceBattleBossHPTriggerLastLevel 	= kAllianceBattleBossTriggerLevel1
AllianceBattleBossMPTriggerLastLevel 	= kAllianceBattleBossTriggerLevel1
AllianceBattleBossHPTriggerCurrentLevel = kAllianceBattleBossTriggerLevel1
AllianceBattleBossMPTriggerCurrentLevel = kAllianceBattleBossTriggerLevel1

AllianceBattleBossMoveTable = nil
AllianceBattleBossTriggerData = nil
AllianceBattleBossPos = 0
AllianceBattleBossMaxBP = 0
AllianceBossSkillToEARTableKey = {}
AllianceBossSkillActionCount = 0

kAllianceBossTriggerTypeNone 		= 0
kAllianceBossTriggerTypeSkill 		= 1
kAllianceBossTriggerTypeRestoreBP 	= 2

IsInAllianceBattleFlag = false

AllianceBossBattleResultPromptBaseView = nil
AllianceBossBattleResultPromptImgView = nil

AllianceBossBattleResultPromptOriginalX = 0
AllianceBossBattleResultPromptOriginalY = 0

AutoQuitTimer = nil
AutoQuitTimerCount = 0

function AllianceBattleBossSkillInit()
	AutoQuitTimer = RegistTimerEvent(1.0, AllianceBattleAutoQuitTimerFunction, nil)
	for i = 1, AllianceBattleBossTriggerNum do
		AllianceBattleBossTriggerKeyTable[i] = {}
		AllianceBattleBossTriggerKeyTable[i].lackeysHP 	= "smallmonsterhp" .. tostring(i)
		AllianceBattleBossTriggerKeyTable[i].HP 		= "hptrigger" .. tostring(i)
		AllianceBattleBossTriggerKeyTable[i].MP 		= "mptrigger" .. tostring(i)
		AllianceBattleBossTriggerKeyTable[i].Round 		= "roundnumber" .. tostring(i)
	end

	AllianceBossSkillToEARTableKey["feiyunchedian1"] = {}
	AllianceBossSkillToEARTableKey["chijingzhinu1"] = {}
	AllianceBossSkillToEARTableKey["lvyexianzong1"] = {}
	AllianceBossSkillToEARTableKey["tunafengyun1"] = {}
	AllianceBossSkillToEARTableKey["xuebao1"] = {}
	AllianceBossSkillToEARTableKey["xuebaos1"] = {}
	AllianceBossSkillToEARTableKey["linshi1"] = {}
	AllianceBossSkillToEARTableKey["heiniao1"] = {}
	AllianceBossSkillToEARTableKey["kuangniu1"] = {}
	AllianceBossSkillToEARTableKey["kuangnius1"] = {}
	AllianceBossSkillToEARTableKey["bailongs1"] = {}
	AllianceBossSkillToEARTableKey["chijings1"] = {}
	AllianceBossSkillToEARTableKey["longguis1"] = {}
	AllianceBossSkillToEARTableKey["xianlus1"] = {}
	AllianceBossSkillToEARTableKey["heiniaos1"] = {}

	AllianceBossSkillToEARTableKey["jinshizi1"] = {}
	AllianceBossSkillToEARTableKey["sanyuanshen1"] = {}

	AllianceBossSkillToEARTableKey["jiachen1"] = {}
	AllianceBossSkillToEARTableKey["jiuweihu1"] = {}

	for i = 1, 10 do
		AllianceBossSkillToEARTableKey["feiyunchedian1"][i] = "feiyunchedian1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["chijingzhinu1"][i] 	= "chijingzhinu1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["lvyexianzong1"][i] 	= "lvyexianzong1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["tunafengyun1"][i] 	= "tunafengyun1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["xuebao1"][i] 		= "xuebao1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["xuebaos1"][i] 		= "xuebaos1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["linshi1"][i] 		= "linshi1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["heiniao1"][i] 		= "heiniao1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["heiniaos1"][i] 		= "heiniaos1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["kuangniu1"][i] 		= "kuangniu1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["kuangnius1"][i]		= "kuangnius1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["bailongs1"][i] 		= "bailongs1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["chijings1"][i] 		= "chijings1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["longguis1"][i] 		= "longguis1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["xianlus1"][i]		= "xianlus1_boss" .. tostring(i)

		AllianceBossSkillToEARTableKey["jinshizi1"][i] 		= "jinshizi1_pet" .. tostring(i)
		AllianceBossSkillToEARTableKey["sanyuanshen1"][i]	= "sanyuanshen1_pet" .. tostring(i)

		AllianceBossSkillToEARTableKey["jiachen1"][i] 		= "jiachen1_boss" .. tostring(i)
		AllianceBossSkillToEARTableKey["jiuweihu1"][i]		= "jiuweihu1_boss" .. tostring(i)
	end

	AllianceBossBattleResultPromptBaseView 	= BattleMenuFrame_AllianceBattleResultPrompt
	AllianceBossBattleResultPromptImgView 	= BattleMenuFrame_AllianceBattleResultPrompt_img

	AllianceBossBattleResultPromptOriginalX = AllianceBossBattleResultPromptBaseView:getX()
	AllianceBossBattleResultPromptOriginalY = AllianceBossBattleResultPromptBaseView:getY()
end


function SetInAllianceBattle(sw)
	IsInAllianceBattleFlag = sw
	MainFrame_BattleFieldFrame_EnemyHPPanel_AllianceBattleTimeCounter_Text:setText("-- : --")
	AllianceBattleBossSkillInitReset()
end


function IsInAllianceBattle()
	return IsInAllianceBattleFlag
end

function GetEARTableKeyBySkillCategory(ResID, SkillCategory)
	--XCLOG("SkillCategory..w..." .. SkillCategory)
	--XCLOG("ResID..w..." .. ResID)
	return AllianceBossSkillToEARTableKey[ResID][SkillCategory]
end


function AllianceBattleBossSkillInitReset()
	AllianceBattleBossMoveTable = nil
	AllianceBattleBossHPTriggerLastLevel 	= kAllianceBattleBossTriggerLevel1
	AllianceBattleBossMPTriggerLastLevel 	= kAllianceBattleBossTriggerLevel1
	AllianceBattleBossHPTriggerCurrentLevel = kAllianceBattleBossTriggerLevel1
	AllianceBattleBossMPTriggerCurrentLevel = kAllianceBattleBossTriggerLevel1
end

function SetupAllianceBossTriggerStatus(BossPos, HP, MaxHP, MP, BossTriggerRawData)
	AllianceBattleBossPos 			= BossPos
	AllianceBattleBossMaxBP 		= BossTriggerRawData.maxmp
	AllianceBossSkillActionCount 	= 0
	AllianceBattleBossTriggerData 	= nil
	AllianceBattleBossTriggerData 	= {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].lackeysHP 	= BossTriggerRawData.smallmonsterhp1
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].HP 			= BossTriggerRawData.hptrigger1 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].MP 			= BossTriggerRawData.mptrigger1 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].Round 		= BossTriggerRawData.roundnumber1
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].TriggerType = BossTriggerRawData.triggertype1
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].TriggerID	= BossTriggerRawData.triggerid1
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].TriggerNum	= BossTriggerRawData.triggernumerical1
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel1].TriggerName	= BossTriggerRawData.triggername1

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].lackeysHP 	= BossTriggerRawData.smallmonsterhp2
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].HP 			= BossTriggerRawData.hptrigger2 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].MP 			= BossTriggerRawData.mptrigger2 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].Round 		= BossTriggerRawData.roundnumber2
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].TriggerType = BossTriggerRawData.triggertype2
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].TriggerID	= BossTriggerRawData.triggerid2
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].TriggerNum	= BossTriggerRawData.triggernumerical2
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel2].TriggerName	= BossTriggerRawData.triggername2

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].lackeysHP 	= BossTriggerRawData.smallmonsterhp3
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].HP 			= BossTriggerRawData.hptrigger3 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].MP 			= BossTriggerRawData.mptrigger3 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].Round 		= BossTriggerRawData.roundnumber3
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].TriggerType = BossTriggerRawData.triggertype3
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].TriggerID	= BossTriggerRawData.triggerid3
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].TriggerNum	= BossTriggerRawData.triggernumerical3
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel3].TriggerName	= BossTriggerRawData.triggername3

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].lackeysHP 	= BossTriggerRawData.smallmonsterhp4
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].HP 			= BossTriggerRawData.hptrigger4 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].MP 			= BossTriggerRawData.mptrigger4 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].Round 		= BossTriggerRawData.roundnumber4
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].TriggerType = BossTriggerRawData.triggertype4
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].TriggerID	= BossTriggerRawData.triggerid4
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].TriggerNum	= BossTriggerRawData.triggernumerical4
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel4].TriggerName	= BossTriggerRawData.triggername4

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].lackeysHP 	= BossTriggerRawData.smallmonsterhp5
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].HP 			= BossTriggerRawData.hptrigger5 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].MP 			= BossTriggerRawData.mptrigger5 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].Round 		= BossTriggerRawData.roundnumber5
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].TriggerType = BossTriggerRawData.triggertype5
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].TriggerID	= BossTriggerRawData.triggerid5
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].TriggerNum	= BossTriggerRawData.triggernumerical5
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel5].TriggerName	= BossTriggerRawData.triggername5

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].lackeysHP 	= BossTriggerRawData.smallmonsterhp6
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].HP 			= BossTriggerRawData.hptrigger6 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].MP 			= BossTriggerRawData.mptrigger6 / 100
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].Round 		= BossTriggerRawData.roundnumber6
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].TriggerType = BossTriggerRawData.triggertype6
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].TriggerID	= BossTriggerRawData.triggerid6
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].TriggerNum	= BossTriggerRawData.triggernumerical6
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel6].TriggerName	= BossTriggerRawData.triggername6

	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7] = {}
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].lackeysHP 	= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].HP 			= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].MP 			= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].Round 		= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].TriggerType = 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].TriggerID	= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].TriggerNum	= 0
	AllianceBattleBossTriggerData[kAllianceBattleBossTriggerLevel7].TriggerName	= 0

	local hpratio = HP / MaxHP
	local tempData = 0
	for i = kAllianceBattleBossTriggerLevel1, kAllianceBattleBossTriggerLevel6 do
		tempData = AllianceBattleBossTriggerData[i].HP
		if tempData ~= nil and tempData > 0 and hpratio > tempData then
			AllianceBattleBossHPTriggerLastLevel = i
			AllianceBattleBossHPTriggerCurrentLevel = i
			break
		end
	end

	local mpratio = MP / AllianceBattleBossMaxBP
	for i = kAllianceBattleBossTriggerLevel1, kAllianceBattleBossTriggerLevel6 do
		tempData = AllianceBattleBossTriggerData[i].MP
		if tempData ~= nil and tempData > 0 and mpratio < tempData then
			AllianceBattleBossMPTriggerLastLevel = i
			AllianceBattleBossMPTriggerCurrentLevel = i
			break
		end
	end

end

function SetAllianceBossSkillActionCount(n)
	AllianceBossSkillActionCount = n
end

function GetAllianceBossSkillActionCount()
	return AllianceBossSkillActionCount
end

function DecreaseAllianceBossSkillActionCount()
	AllianceBossSkillActionCount = AllianceBossSkillActionCount - 1
	if AllianceBossSkillActionCount < 0 then
		AllianceBossSkillActionCount = 0
	end
end

function StartBossMoveAllianceBattle()
	--XCLOG("ok in StartBossMoveAllianceBattle .. ")
	SetAllianceBossSkillActionCount(0)
	AllianceBattleBossMoveTable = nil
	AllianceBattleBossMoveTable = {}
	local roundResult = ResolveBossTriggerByRoundCount(GetCurrentRoundCount())
	local roundResultNum = #(roundResult)
	--XCLOG("ok in StartBossMoveAllianceBattle .. roundResultNum:" .. roundResultNum)
	local tempMoveItem = nil
	for i = 1, roundResultNum do
		tempMoveItem = nil
		tempMoveItem = {}
		tempMoveItem.TriggerType 	= AllianceBattleBossTriggerData[roundResult[i]].TriggerType
		tempMoveItem.TriggerID 		= AllianceBattleBossTriggerData[roundResult[i]].TriggerID
		tempMoveItem.TriggerNum 	= AllianceBattleBossTriggerData[roundResult[i]].TriggerNum
		tempMoveItem.TriggerName 	= AllianceBattleBossTriggerData[roundResult[i]].TriggerName
		table.insert(AllianceBattleBossMoveTable, tempMoveItem)
	end

	if AllianceBattleBossHPTriggerLastLevel ~= AllianceBattleBossHPTriggerCurrentLevel then
		tempMoveItem = nil
		tempMoveItem = {}
		tempMoveItem.TriggerType 	= AllianceBattleBossTriggerData[AllianceBattleBossHPTriggerLastLevel].TriggerType
		tempMoveItem.TriggerID 		= AllianceBattleBossTriggerData[AllianceBattleBossHPTriggerLastLevel].TriggerID
		tempMoveItem.TriggerNum 	= AllianceBattleBossTriggerData[AllianceBattleBossHPTriggerLastLevel].TriggerNum
		tempMoveItem.TriggerName 	= AllianceBattleBossTriggerData[AllianceBattleBossHPTriggerLastLevel].TriggerName
		table.insert(AllianceBattleBossMoveTable, tempMoveItem)
		AllianceBattleBossHPTriggerLastLevel = AllianceBattleBossHPTriggerCurrentLevel
	end

	if AllianceBattleBossMPTriggerLastLevel ~= AllianceBattleBossMPTriggerCurrentLevel then
		tempMoveItem = nil
		tempMoveItem = {}
		tempMoveItem.TriggerType 	= AllianceBattleBossTriggerData[AllianceBattleBossMPTriggerLastLevel].TriggerType
		tempMoveItem.TriggerID 		= AllianceBattleBossTriggerData[AllianceBattleBossMPTriggerLastLevel].TriggerID
		tempMoveItem.TriggerNum 	= AllianceBattleBossTriggerData[AllianceBattleBossMPTriggerLastLevel].TriggerNum
		tempMoveItem.TriggerName 	= AllianceBattleBossTriggerData[AllianceBattleBossMPTriggerLastLevel].TriggerName
		table.insert(AllianceBattleBossMoveTable, tempMoveItem)
		if BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP >= AllianceBattleBossMaxBP then
			BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP = 0
			AllianceBattleBossMPTriggerLastLevel 	= kAllianceBattleBossTriggerLevel1
			AllianceBattleBossMPTriggerCurrentLevel = kAllianceBattleBossTriggerLevel1
		end
		AllianceBattleBossMPTriggerLastLevel = AllianceBattleBossMPTriggerCurrentLevel
	end

	local MoveTableLen = #(AllianceBattleBossMoveTable)
	--XCLOG("ok in StartBossMoveAllianceBattle .. MoveTableLen:" .. MoveTableLen)
	if MoveTableLen == 0 then
		--XCLOG("ok in StartBossMoveAllianceBattle .. performing regular attack ...")
		local tn = BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].SkillInfo.targetNum
        BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].CurrentTargetNum = tn
		TriggerOneEnemyAttack(kActionIDAttack, AllianceBattleBossPos, AutoDecideOurTeamPosByHatred())
	else
		--XCLOG("ok in StartBossMoveAllianceBattle .. performing skill attack ...")
		AllianceBossAddBossSkillActionCount(MoveTableLen)
		AllianceBossPerformASkill(true)
	end 
end

function AllianceBossPerformASkill(IsFirstPerform)
	--XCLOG("ok in AllianceBossPerformASkill .. ")
	local mc = #AllianceBattleBossMoveTable
	local c = GetAllianceBossSkillActionCount()
	if c <= 0 or mc <= 0 then
		AllianceBattleBossMoveTable = nil
		AllianceBattleBossMoveTable = {}
		return
	end
	if IsFirstPerform == false then
		table.remove(AllianceBattleBossMoveTable, 1)
	end
	DecreaseAllianceBossSkillActionCount()
	local MoveItem = AllianceBattleBossMoveTable[1]
	if MoveItem.TriggerType == kAllianceBossTriggerTypeSkill then
		local sid = MoveItem.TriggerID
		--XCLOG("ok in AllianceBossPerformASkill .. sid:" .. tostring(sid))
		local sc  = GetDataFromDataCenterByKey("skill_base&&" .. tostring(sid) .. "&&skill_quality")
		--XCLOG("ok in AllianceBossPerformASkill .. skillCategory:" .. tostring(sc))
		AllianceBossSetupBurstAETBySkillCategory(sc)
		AllianceBossSetupBigSkillInfoAndBatterNumBySkillId(sid)
		PlayBossBurstAttackParticleFX(AllianceBattleBossPos, 0.8)

	elseif MoveItem.TriggerType == kAllianceBossTriggerTypeRestoreBP then
		AllianceBossAddSelfBP(MoveItem.TriggerNum)
	end
end

function AllianceBossAddSelfBP(bp)
	GPPlayParticleFX(kSideEnemySide, AllianceBattleBossPos, 2.2, "SS-dantijialan-2", "mx72_cf_star", nil, nil)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos]
	--XCLOG("ok in AllianceBossAddSelfBP .. bp:" .. bp)
	--XCLOG("ok in AllianceBossAddSelfBP .. before:" .. obj.BP)
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP = obj.BP + bp
	if obj.BP > AllianceBattleBossMaxBP then
		BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP = AllianceBattleBossMaxBP
	end
	ResolveBossTriggerByMP(obj.BP, AllianceBattleBossMaxBP)
	--XCLOG("ok in AllianceBossAddSelfBP .. after:" .. obj.BP)
end

function AllianceBossSetupBurstAETBySkillCategory(skillCategory)
	--XCLOG("ok in AllianceBossSetupBurstAETBySkillCategory .. skillCategory:" .. skillCategory)
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].AET[kActionIDBurstAttack] = BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].AllianceBossSkillAET[skillCategory]
end

function AllianceBossSetupBigSkillInfoAndBatterNumBySkillId(skillId)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos]
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BigSkillInfo 	= obj.AllBigSkillInfo[skillId]
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BigBatterNum	= #(obj.BigSkillInfo.batterWeight)
end

function AllianceBossLoadBigSkillInfo()
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].AllBigSkillInfo = {}
	local sid = 0
	for i = kAllianceBattleBossTriggerLevel1, kAllianceBattleBossTriggerLevel6 do
		sid = AllianceBattleBossTriggerData[i].TriggerID
		if AllianceBattleBossTriggerData[i].TriggerType == kAllianceBossTriggerTypeSkill and sid > 0 then
			BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].AllBigSkillInfo[sid] = SkillID2SkillInfo(sid)
		end
	end
end

function AllianceBossAddBossSkillActionCount(n)
	SetAllianceBossSkillActionCount(n)
end

function ResolveBossTriggerByRoundCount(CurrentRound)
	--XCLOG("ok in ResolveBossTriggerByRoundCount .. CurrentRound:" .. tostring(CurrentRound))
	local result = {}
	local tempData = 0
	for i = kAllianceBattleBossTriggerLevel1, kAllianceBattleBossTriggerLevel6 do
		tempData = AllianceBattleBossTriggerData[i].Round
		--XCLOG("ok in ResolveBossTriggerByRoundCount .. tempData:" .. tostring(tempData))
		if tempData > 0 and int(CurrentRound % tempData) == 0 then
			--XCLOG("ok in ResolveBossTriggerByRoundCount .. got result:" .. i)
			table.insert(result, i)
		end
	end
	return result
end

function ResolveBossTriggerByHP(HP, MaxHP)
	if AllianceBattleBossHPTriggerCurrentLevel > AllianceBattleBossHPTriggerLastLevel then
		return
	end
	local levelCursor = AllianceBattleBossHPTriggerCurrentLevel
	while (AllianceBattleBossTriggerData[levelCursor].HP == nil or AllianceBattleBossTriggerData[levelCursor].HP <= 0) do
		levelCursor = levelCursor + 1
		if levelCursor > AllianceBattleBossTriggerNum then
			AllianceBattleBossHPTriggerLastLevel 	= AllianceBattleBossTriggerNum + 1
			AllianceBattleBossHPTriggerCurrentLevel = AllianceBattleBossTriggerNum + 1
			return
		end
	end
	AllianceBattleBossHPTriggerLastLevel	= levelCursor
	AllianceBattleBossHPTriggerCurrentLevel = levelCursor

	local cr = AllianceBattleBossTriggerData[levelCursor].HP
	local r = HP / MaxHP
	if cr >= r then
		AllianceBattleBossHPTriggerCurrentLevel = levelCursor + 1
	end
end

function ResolveBossTriggerByMP(MP, MaxMP)
	--XCLOG("ok in ResolveBossTriggerByMP   AllianceBattleBossMPTriggerCurrentLevel:" .. AllianceBattleBossMPTriggerCurrentLevel .. " AllianceBattleBossMPTriggerLastLevel:" .. AllianceBattleBossMPTriggerLastLevel)
	if AllianceBattleBossMPTriggerCurrentLevel > AllianceBattleBossMPTriggerLastLevel then
		return
	end
	local levelCursor = AllianceBattleBossMPTriggerCurrentLevel
	while (AllianceBattleBossTriggerData[levelCursor].MP == nil or AllianceBattleBossTriggerData[levelCursor].MP <= 0) do
		levelCursor = levelCursor + 1
		if levelCursor > AllianceBattleBossTriggerNum then
			--XCLOG("ok in ResolveBossTriggerByMP  ... Resolve return")
			AllianceBattleBossMPTriggerLastLevel 	= AllianceBattleBossTriggerNum + 1
			AllianceBattleBossMPTriggerCurrentLevel = AllianceBattleBossTriggerNum + 1
			return
		end
	end
	AllianceBattleBossMPTriggerLastLevel	= levelCursor
	AllianceBattleBossMPTriggerCurrentLevel = levelCursor
	
	local cr = AllianceBattleBossTriggerData[levelCursor].MP
	local r = MP / MaxMP
	--XCLOG("ok in ResolveBossTriggerByMP  ... cr:" .. cr .. " r:" .. r)
	if cr <= r then
		--XCLOG("ok in ResolveBossTriggerByMP  ... Resolve OK!")
		AllianceBattleBossMPTriggerCurrentLevel = levelCursor + 1
	end
end

function ResolveBossTriggerBylackeysHP()
	return 0
end

function RestoreAllianceBossBP(value)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos]
	BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP = obj.BP + value
	if obj.BP > AllianceBattleBossMaxBP then
		BattleInfo[BattleCurrentIndex].EnemyInfo[AllianceBattleBossPos].BP = AllianceBattleBossMaxBP
	end
	ResolveBossTriggerByMP(obj.BP, AllianceBattleBossMaxBP)
end





-- ************************************************************************************************************************************
-- Alliance Battle Boss Setup
-- ************************************************************************************************************************************

AllianceBattleBossCurrentHurt = 0

function SetAllianceBattleBossCurrentHurt(v)
	AllianceBattleBossCurrentHurt = v
end

function GetAllianceBattleBossCurrentHurt()
	return AllianceBattleBossCurrentHurt
end



-- ************************************************************************************************************************************
-- Alliance Battle Time Control
-- ************************************************************************************************************************************

AllianceBattleTimeControlTimer = nil
AllianceBattleTimeControlCounter = 0
AllianceBattleTimeControlTimeIsUpFlag = false


function AllianceBattleTimeControlInit()
	AllianceBattleTimeControlTimer = RegistTimerEvent(1, AllianceBattleTimeControlTimerFunc, nil)
end

function AllianceBattleTimeControlReset()
	AllianceBattleTimeControlStop()
	AllianceBattleTimeControlCounter = 0
	llianceBattleTimeControlCounterLimit = 0
end

function AllianceBattleTimeControlTimerFunc(ft)
	AllianceBattleTimeControlCounter = AllianceBattleTimeControlCounter - 1
	if AllianceBattleTimeControlCounter <= 0 then
		AllianceBattleTimeControlStop()
		AllianceBattleTimeControlCounter = 0
		AllianceBattleTimeControlDisplay()
		AllianceBattleTimeControlOnTimeUp()
		return
	end
	AllianceBattleTimeControlDisplay()
end

function AllianceBattleTimeControlDisplay()
	local min = int(AllianceBattleTimeControlCounter / 60)
	local sec = int(AllianceBattleTimeControlCounter % 60)
	local min_str = ""
	local sec_str = ""
	if min >= 0 and min <= 9 then
		min_str = "0" .. tostring(min)
	else
		min_str = tostring(min)
	end
	if sec >= 0 and sec <= 9 then
		sec_str = "0" .. tostring(sec)
	else
		sec_str = tostring(sec)
	end
	local text = min_str .. " : " .. sec_str
	MainFrame_BattleFieldFrame_EnemyHPPanel_AllianceBattleTimeCounter_Text:setText(text)
end

function SetAllianceBattleTimeControlCounter()
	local TotalSeconds = GetDataFromDataCenterByKey("global_setting&&petMissionTimeLimit&&value")
	if TotalSeconds == nil then
		TotalSeconds = 300
	end
	AllianceBattleTimeControlCounter = TotalSeconds - 120 -- 给出1分钟时间的buffer
	AllianceBattleTimeControlTimeIsUpFlag = false
end

function AllianceBattleTimeControlStart()
	EnableTimer(AllianceBattleTimeControlTimer)
end

function AllianceBattleTimeControlStop()
	DisableTimer(AllianceBattleTimeControlTimer)
end

function AllianceBattleTimeControlOnTimeUp()
	AllianceBattleTimeControlTimeIsUpFlag = true
	ForceLose(true)
end

function AllianceBattleTimeControlTimeIsUp()
	return AllianceBattleTimeControlTimeIsUpFlag
end


-- ************************************************************************************************************************************
-- Alliance Battle Statistcs Manager
-- ************************************************************************************************************************************
AllianceBattleBossDamageSum = 0

function ResetAllianceBattleBossDamage()
	AllianceBattleBossDamageSum = 0
end

function AddAllianceBattleBossDamage(v)
	--XCLOG("ok in AddAllianceBattleBossDamage ... v:" .. tostring(v))
	AllianceBattleBossDamageSum = AllianceBattleBossDamageSum + v
end

function GetAllianceBattleBossDamage()
	return AllianceBattleBossDamageSum
end


-- ************************************************************************************************************************************
-- Alliance Battle Quit 
-- ************************************************************************************************************************************


AllianceBattleBossIsDead = false

function ShowBattleMenuInAllianceBattle(BossIsDead)
	--XCLOG("ok in ShowBattleMenuInAllianceBattle .. ")
	AllianceBattleBossIsDead = BossIsDead
	if AutomaticControlIsEnabled == true then
		OnPressAutoAttackSwitch()
	end
	PrepareBattleMenuInAllianceBattle()
	BattleMenuFrame:setHide(false)
	ToggleDynamicCmdBtnIndicatorOFF()
end

function PrepareBattleMenuInAllianceBattle()
	--XCLOG("ok in PrepareBattleMenuInAllianceBattle .. ")
	
	BattleMenuBackButton:setHide(true)
	if GetResurrectionCount() < 1 and AllianceBattleBossIsDead == false and AllianceBattleTimeControlTimeIsUp() == false then
		local goldenCoin = GetDataFromDataCenterByKey("global_setting&&petMissionReviveCost&&value")
		if goldenCoin == nil then
			goldenCoin = 30
		end
		BattleMenuFrame_ResurrectionButton_Price:setText(tostring(goldenCoin))
		BattleMenuResurrectionButton:setHide(false)
		BattleMenuQuitButton:setPosition(BattleMenuQuitButtonOriginalPosX, BattleMenuQuitButtonOriginalPosY)

	else
		BattleMenuResurrectionButton:setHide(true)
		BattleMenuQuitButton:setPosition(BattleMenuQuitButtonSpecialPosX, BattleMenuQuitButtonOriginalPosY)

	end

	BattleMenuFrame_battleFailed1:setHide(true)
	BattleMenuFrame_battleFailed2:setHide(true)
	BattleMenuFrame_battleFailed3:setHide(true)

	BattleMenuFrame_DmgLabel:setHide(false)
	BattleMenuFrame_DmgLabel:setText(tostring(GetMultiLang("ml_BattleMainFrame&&DamageCount")))
    BattleMenuFrame_DmgAmount:setHide(false)
    BattleMenuFrame_DmgAmount:setText(tostring(GetAllianceBattleBossDamage()))

    BattleMenuFrame_TotalDmgLabel:setHide(true)
    BattleMenuFrame_TotalDmgAmount:setHide(true)    

	BattleMenuFrame_SilverImage:setHide(false)
	BattleMenuFrame_SilverLabel:setHide(false)
	BattleMenuFrame_SilverLabel:setText(tostring(GetMultiLang("ml_BattleMainFrame&&CoinGot")))
	BattleMenuFrame_SilverAmount:setHide(false)
	BattleMenuFrame_FoodImage:setHide(false)
	BattleMenuFrame_FoodLabel:setHide(false)
	BattleMenuFrame_FoodLabel:setText(tostring(GetMultiLang("ml_BattleMainFrame&&FoodGot")))
	BattleMenuFrame_FoodAmount:setHide(false)
	
	BattleMenuHuimuNameContainer:setText(BattleLevelName2)
	BattleMenuBattleNameContainer:setText(BattleLevelName)
	-- BattleMenuBattleProgressContainer:setText("战斗进程 " .. tostring(BattleCurrentIndex+1) .. "/" .. tostring(BattleTotalNum))
	BattleMenuBattleProgressContainer:setText(GetMultiLang("ml_BattleMainFrame&&BattleProgress") .. tostring(BattleCurrentIndex+1) .. "/" .. tostring(BattleTotalNum))
	BattleMenuGetSilverCoinAmountContainer:setText(tostring(BattleResourceTable.Coin))
	BattleMenuGetFoodAmountContainer:setText(tostring(BattleResourceTable.Food))

	HideAllianceBossBattleResultPrompt()
	if AllianceBattleBossIsDead == true then
		ShowAllianceBossBattleResultWin()
	else
		if AllianceBattleTimeControlTimeIsUp() == true then
			ShowAllianceBossBattleResultTimeUP()
		end
	end

	StartAutoQuit()
end

function StartAutoQuit()
	AutoQuitTimerCount = 10
	EnableTimer(AutoQuitTimer)
	BattleMenuFrame_AutoQuitPrompt:setHide(false)
end

function AbortAutoQuit()
	AutoQuitTimerCount = 0
	DisableTimer(AutoQuitTimer)
	BattleMenuFrame_AutoQuitPrompt:setHide(true)
end

function AllianceBattleAutoQuitTimerFunction()
	AutoQuitTimerCount = AutoQuitTimerCount - 1
	if AutoQuitTimerCount < 1 then
		AutoQuitTimerCount = 0
		DisableTimer(AutoQuitTimer)
		BattleMenuFrame_AutoQuitPrompt:setHide(true)
		AllianceBattleOnPressBattleMenuQuitButtonHandler()
	end
	local msg = GetMultiLang2("ml_BattleMainFrame&&AutoQuitPrompt", 1, AutoQuitTimerCount)
	if msg == nil or msg == "" then
		msg = tostring(AutoQuitTimerCount) .. "秒以后自动退出战斗并结算成绩"
	end
	BattleMenuFrame_AutoQuitPrompt:setText(msg)
end


function AllianceBattleOnPressBattleMenuQuitButtonHandler()
	--XCLOG("OK IN AllianceBattleOnPressBattleMenuQuitButtonHandler ...")
	ForceLose(false)
	StopRoundCircle()
	AllianceBattleTimeControlStop()
	SendQuitAllianceBattleRequest()
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setHide(false)
	MainFrame_BattleFieldFrame_EnemyHPPanel_AllianceBattleTimeCounter_Text:setHide(true)
	HideAllianceBossBattleResultPrompt()
	HideActiveSkillSelectBtn()
end

function SendQuitAllianceBattleRequest()
	--XCLOG("OK IN SendQuitAllianceBattleRequest ...")
	if LogoutFlag == true then
		local bos = ByteArrayOutputStream()
		bos:writeInt(0)
		bos:writeInt(0)
		bos:writeUTF8("gamelogout")
		local bis = OutputStreamToInputStream(bos)
		OnQuitBattleRequestCallback(0, bis)
	else
		local backEndCmd = "Alliance.endPetMission"

		local resurTimes = GetResurrectionCount()
		local battleWon = 0
		if AllianceBattleBossIsDead == true then
			battleWon = 1
		end
		local GotResource = "{\"1\":" .. tostring(BattleResourceTable.Coin) .. ",\"11\":" .. tostring(BattleResourceTable.Food) .. "}"
		local requestJsonStr =  "[\"" .. backEndCmd .. "\",[" .. BattleID .. "," .. tostring(GetAllianceBattleBossDamage() + 100) .. "," .. tostring(resurTimes) .. "," .. tostring(battleWon) .. "," .. GotResource .. "]]"
		--XCLOG("ok in SendQuitAllianceBattleRequest .. requestJsonStr:" .. requestJsonStr)
		sendBackEndRequest(thisGroup, requestJsonStr, "OnSendQuitAllianceBattleRequestCallBack", 0, true, false)
	end
end

function HandOverToFactionCopyWindow()
	ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
	local bos = ByteArrayOutputStream()
	bos:writeUTF8("UIMainView")
	bos:writeBool(false)
	bos:writeBool(true)
	bos:writeUTF8("FactionCopyWindow")
	local bis = OutputStreamToInputStream(bos)
	sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
	thisGroup:setHide(true)
	HideBattleMenu()
	ShowPlatformToolsBar()
	PlayUIBGMusic("MainUIMusic")
end

function OnSendQuitAllianceBattleRequestCallBack(event, is)
	--XCLOG("OK IN OnSendQuitAllianceBattleRequestCallBack")
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnSendQuitAllianceBattleRequestCallBack ... UD:" .. ud .. " STR:" .. str .. " ec:" .. ec)
	end
	
	if (ec == 0) then
		--XCLOG("OK IN OnSendQuitAllianceBattleRequestCallBack")
		if str == "gamelogout" then
			ShowWait(DoRealJobDeleteBFActionLayerAllContentAndBroadCastLogoutEvent, MainFrame)
		else
			BattleIsON = false
			local data = nil
			if str ~= nil then
				data = json4lua_decode(str)
			end
			if data ~= nil and data.flag == 1 then
				local msg = GetMultiLang("ml_BattleMainFrame&&AllianceBattleTimeoutPrompt")
				if msg == nil or msg == "" then
					msg = "少侠，您的战斗已经超时，本次战斗对于BOSS的伤害将不会生效哦。"
				end
				ShowMessage(BattleMenuFrame, "mb", nil, msg, nil, nil, HandOverToFactionCopyWindow, nil, false)
			else
				HandOverToFactionCopyWindow()
			end
		end
    elseif ec == -2 then
    	-- ShowMessage(BattleMenuFrame, "mb", nil,  "网络连接超时，请检查网络连接后重试。", nil, nil, SendQuitBattleRequest, nil, false)
    	ShowMessage(BattleMenuFrame, "mb", nil,  GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, SendQuitBattleRequest, nil, false)
    else
		-- ShowMessage(BattleMenuFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendQuitBattleRequest, nil, false)
		ShowMessage(BattleMenuFrame, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkConnectionErrorPrompt"), nil, nil, SendQuitBattleRequest, nil, false)
	end
end

function OnAllianceBattleWin()
	--XCLOG("ok in OnAllianceBattleWin ...")
	ShowBattleMenuInAllianceBattle(true)
end


-- *************************************************************************************************************
-- General Purpose Single Position Play Particle FX Functions ---
-- *************************************************************************************************************

GPPlayParticleFXOnPlayEndCallBackFunction = nil
GPPlayParticleFXOnPlayEndCallBackFunctionUserData = nil

function GPPlayParticleFX(Side, Pos, DuringTime, ParticleFX, SoundFX, CallBackFunc, Userdata)
	--XCLOG("ok in  GPPlayParticleFX ...")
	IncInProgressActionCount()
	if SoundFX ~= nil then
		local s = SoundEffectIDTable[SoundFX]
		if s ~= nil then
			PlaySoundEffect(s, false)
		end
	end
	
	MainFrame_BattleFieldFrame_Field_BL:enableBrightnessDecay(0.25)
	
	local bv = DPFXTable[Side][Pos].BaseView[0]
	local fx = DPFXTable[Side][Pos].FXView[0]
	if bv == nil or fx == nil or ParticleFX == nil then
		--XCLOG("OK IN GPPlayParticleFX RETURN ")
		return
	end
	if CallBackFunc ~= nil then
		GPPlayParticleFXOnPlayEndCallBackFunction = CallBackFunc
	end
	if Userdata ~= nil then
		GPPlayParticleFXOnPlayEndCallBackFunctionUserData = Userdata
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(ParticleFX)
    fx:setParticleLoop(1)
	bv:setDelayEvent(DuringTime, "OnGPParticleFXPlayEnd", (Side * 10) + Pos, kBattleMainIUGroupID)
end

function OnGPParticleFXPlayEnd(ft, c, ud)
	--XCLOG("ok in  OnGPParticleFXPlayEnd ...")
	DecInProgressActionCount()
	MainFrame_BattleFieldFrame_Field_BL:disableBrightnessDecay()
	local side 	= int(ud / 10)
	local pos 	= int(ud % 10)
	DPFXTable[side][pos].BaseView[0]:setHide(true)
	DPFXTable[side][pos].FXView[0]:setHide(true)
	if GPPlayParticleFXOnPlayEndCallBackFunction ~= nil then
		if GPPlayParticleFXOnPlayEndCallBackFunctionUserData ~= nil then
			GPPlayParticleFXOnPlayEndCallBackFunction(GPPlayParticleFXOnPlayEndCallBackFunctionUserData)
		else
			GPPlayParticleFXOnPlayEndCallBackFunction()
		end
	end
	GPPlayParticleFXOnPlayEndCallBackFunction = nil
	GPPlayParticleFXOnPlayEndCallBackFunctionUserData = nil
end


GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC = nil
GPPlayParticleFXOnPlayEndCallBackFunctionUserDataNOIPAC = nil

function GPPlayParticleFXNOIPAC(Side, Pos, DuringTime, ParticleFX, SoundFX, CallBackFunc, Userdata)
	--XCLOG("ok in  GPPlayParticleFXNOIPAC ...")
	if SoundFX ~= nil then
		local s = SoundEffectIDTable[SoundFX]
		if s ~= nil then
			PlaySoundEffect(s, false)
		end
	end
	
	MainFrame_BattleFieldFrame_Field_BL:enableBrightnessDecay(0.25)
	
	local bv = DPFXTable[Side][Pos].BaseView[0]
	local fx = DPFXTable[Side][Pos].FXView[0]
	if bv == nil or fx == nil or ParticleFX == nil then
		--XCLOG("OK IN GPPlayParticleFXNOIPAC RETURN ")
		return
	end
	if CallBackFunc ~= nil then
		GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC = CallBackFunc
	end
	if Userdata ~= nil then
		GPPlayParticleFXOnPlayEndCallBackFunctionUserDataNOIPAC = Userdata
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(ParticleFX)
    fx:setParticleLoop(1)
	bv:setDelayEvent(DuringTime, "OnGPParticleFXPlayEndNOIPAC", (Side * 10) + Pos, kBattleMainIUGroupID)
end

function OnGPParticleFXPlayEndNOIPAC(ft, c, ud)
	--XCLOG("ok in  OnGPParticleFXPlayEndNOIPAC ...")
	MainFrame_BattleFieldFrame_Field_BL:disableBrightnessDecay()
	local side 	= int(ud / 10)
	local pos 	= int(ud % 10)
	DPFXTable[side][pos].BaseView[0]:setHide(true)
	DPFXTable[side][pos].FXView[0]:setHide(true)
	if GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC ~= nil then
		if GPPlayParticleFXOnPlayEndCallBackFunctionUserDataNOIPAC ~= nil then
			GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC(GPPlayParticleFXOnPlayEndCallBackFunctionUserDataNOIPAC)
		else
			GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC()
		end
	end
	GPPlayParticleFXOnPlayEndCallBackFunctionNOIPAC = nil
	GPPlayParticleFXOnPlayEndCallBackFunctionUserDataNOIPAC = nil
end



-- *************************************************************************************************************
-- Alliance Boss Battle Result Prompt
-- *************************************************************************************************************


function ShowAllianceBossBattleResultWin()
	AllianceBossBattleResultPromptImgView:setImage("png/arena/win.png")
	ShowAllianceBossBattleResultPrompt()
end

function ShowAllianceBossBattleResultLose()
	AllianceBossBattleResultPromptImgView:setImage("png/arena/lose.png")
	ShowAllianceBossBattleResultPrompt()
end

function ShowAllianceBossBattleResultTimeUP()
	AllianceBossBattleResultPromptImgView:setImage("png/arena/timeup.png")
	ShowAllianceBossBattleResultPrompt()
end

function ShowAllianceBossBattleResultPrompt()
	AllianceBossBattleResultPromptBaseView:setHide(false)
	-- AllianceBossBattleResultPromptBaseView:setX(1000)
	-- local x1 = AllianceBossBattleResultPromptBaseView:getX()
	-- local y1 = AllianceBossBattleResultPromptOriginalY
	-- local x2 = AllianceBossBattleResultPromptOriginalX
	-- local y2 = AllianceBossBattleResultPromptOriginalY
	-- --XCLOG("ok in ShowAllianceBossBattleResultPrompt .. x1:" .. tostring(x1) .. " y1:" .. tostring(y1) .. " x2:" .. tostring(x2) .. " y2:" .. tostring(y2))
	-- AllianceBossBattleResultPromptBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.3, "", "", "", 0)
end

function HideAllianceBossBattleResultPrompt()
	AllianceBossBattleResultPromptBaseView:setHide(true)
end



































