-- BattleMainFramePetActiveSkill.lua

-- ************************************************************************************************************************************
-- Active Skill Manager
-- ************************************************************************************************************************************
kPetActiveSkillCure			= 101
kPetActiveSkillRemedy		= 102
kPetActiveSkillRespawn		= 103
kPetActiveSkillRidicule		= 104
kPetActiveSkillMPMax		= 105
kPetActiveSkillAllCure  	= 106
kPetActiveSkillAllRemedy	= 107

ActiveSkillInfo = nil
PassiveSkillInfo = nil

ActiveSkillSelectBtn = {}

CurrentPetObj = nil
CurrentPetActiveSkillInfo = nil
CurrentSelectedActiveSkillTarget = -1

PetActiveSkillRespawnCount = 0


function PetActiveSkillManagerInit()
	ActiveSkillSelectBtn[0] = MainFrame_100
	ActiveSkillSelectBtn[1] = MainFrame_200
	ActiveSkillSelectBtn[2] = MainFrame_300
	ActiveSkillSelectBtn[3] = MainFrame_400
	ActiveSkillSelectBtn[4] = MainFrame_500
	ActiveSkillSelectBtn[5] = MainFrame_600
end

function PetActiveSkillManagerReset()
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("PetActiveSkillManagerReset ENTER")
	-- end
	for i = 0, 5 do
		ActiveSkillSelectBtn[i]:setHide(true)
	end
	if MainFrame_MainTouchMask ~= nil then
		MainFrame_MainTouchMask:setHide(true)
	end
	PetActiveSkillRespawnCount = 0
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("PetActiveSkillManagerReset EXIT")
	-- end
end

function SetupPetBigSkillAETBySkillId(Pos, ActiveSkillType)
	--XCLOG("ok in SetupPetBigSkillAETBySkillId .. Pos:" .. tostring(Pos) .. " ActiveSkillType:" .. tostring(ActiveSkillType))
	local skillCategory = ActiveSkillType 
	--XCLOG("ok in SetupPetBigSkillAETBySkillId .. skillCategory:" .. tostring(skillCategory))
	OurTeam[Pos].AET[kActionIDBurstAttack] = OurTeam[Pos].AlliancePetSkillAET[skillCategory]
end

function AddPetBP()
	local obj = OurTeam[5]
	if obj ~= nil and obj.IsBeast == true and PetActiveSkillRespawnCount < obj.MaxBurstAttackNum then
		local BP = obj.BP + obj.BPStep
		if BP > obj.MaxBP then
			BP = obj.MaxBP
		end
		if BP == obj.MaxBP then
			OurTeam[5].CurrentBurstAttackNum = obj.CurrentBurstAttackNum + 1
		end
		SetCmdBtnBP(PosToCmdIndex(5), BP, obj.MaxBP)
	end
end

function PerformPetNormalAttack()
	local EPos = CurrentTargetedEnemyPos
	if EPos < 0 then
		EPos = AutoDecideEnemyPos()
		if EPos == nil then
			DecreaseOurTeamAction()
			return
		end
	end
	StartOurAttack(kActionIDAttack, 5, EPos)
end

function PrepareToPerformPetActiveSkill(obj, IsAutoAttack)
	--XCLOG("ok in PrepareToPerformPetActiveSkill .. ")
	CurrentPetObj 						= obj
	CurrentPetActiveSkillInfo 			= obj.BigSkillInfo
	CurrentSelectedActiveSkillTarget 	= -1

	local Pos = obj.Pos
	local ActiveSkillType = CurrentPetActiveSkillInfo.effectType
	--XCLOG("ok in PrepareToPerformPetActiveSkill .. Pos:" .. tostring(Pos) .. " ActiveSkillType:" .. tostring(ActiveSkillType))

	if 	   ActiveSkillType == kPetActiveSkillCure then		-- need selection
		if IsAutoAttack == true then
			AutoSelectActiveSkillTarget(ActiveSkillType)
			if CurrentSelectedActiveSkillTarget < 0 then
				PerformPetNormalAttack()					-- target selection failed, regular attack action.
			else
				PerformPetActiveSkill()
			end
		else
			if FindHurtedTarget() < 0 then
				PerformPetNormalAttack()
			else
				ShowActiveSkillSelectBtn(ActiveSkillType)
			end
		end

	elseif ActiveSkillType == kPetActiveSkillRemedy then	-- need selection
		if IsAutoAttack == true then
			AutoSelectActiveSkillTarget(ActiveSkillType)
			if CurrentSelectedActiveSkillTarget < 0 then
				PerformPetNormalAttack()					-- target selection failed, regular attack action.
			else
				PerformPetActiveSkill()
			end
		else
			ShowActiveSkillSelectBtn(ActiveSkillType)
		end

	elseif ActiveSkillType == kPetActiveSkillRespawn then	-- need selection
		if PetActiveSkillRespawnCount >= obj.MaxBurstAttackNum then
			PerformPetNormalAttack()
		else
			if IsAutoAttack == true then
				AutoSelectActiveSkillTarget(ActiveSkillType)
				if CurrentSelectedActiveSkillTarget < 0 then
					PerformPetNormalAttack()					-- target selection failed, regular attack action.
				else
					PerformPetActiveSkill()
				end
			else
				if FindDeadTarget() < 0 then
					PerformPetActiveSkill()
				else
					ShowActiveSkillSelectBtn(ActiveSkillType)
				end
			end
		end

	elseif ActiveSkillType == kPetActiveSkillRidicule then
		if IsAutoAttack == true then
			if IsTotalHPLessThanHalf() == true then
				PerformPetActiveSkill()
			else
				PerformPetNormalAttack()
			end
		else
			PerformPetActiveSkill()
		end

	elseif ActiveSkillType == kPetActiveSkillMPMax then
		PerformPetActiveSkill()
	elseif  ActiveSkillType == kPetActiveSkillAllCure then
		PerformPetActiveSkill()
	elseif  ActiveSkillType == kPetActiveSkillAllRemedy then
		PerformPetActiveSkill()
	else
		PerformPetActiveSkill()
	end
end

function PerformPetActiveSkill()
	local Pos 					= CurrentPetObj.Pos
	local ActiveSkillType 		= CurrentPetActiveSkillInfo.effectType
	local ActiveSkillQuality 	= CurrentPetActiveSkillInfo.skill_quality
	--XCLOG("ok in PrepareToPerformPetActiveSkill .. Pos:" .. tostring(Pos) .. " ActiveSkillType:" .. tostring(ActiveSkillType))
	SetupPetBigSkillAETBySkillId(Pos, ActiveSkillQuality)
	StartOurAttack(kActionIDBurstAttack, Pos, Pos)
	StartPerformPetActiveSkillEffect()
end

function StartPerformPetActiveSkillEffect()
	MainFrame:setDelayEvent(0.5, "PerformPetActiveSkillEffect", 0, kBattleMainIUGroupID)
end

function PerformPetActiveSkillEffect()
	local ActiveSkillType = CurrentPetActiveSkillInfo.effectType
	if ActiveSkillType == kPetActiveSkillCure then
		PetActiveSkillCureFunc(CurrentSelectedActiveSkillTarget)

	elseif ActiveSkillType == kPetActiveSkillRemedy then
		PetActiveSkillRemedyFunc(CurrentSelectedActiveSkillTarget)

	elseif ActiveSkillType == kPetActiveSkillRespawn then
		PetActiveSkillRespawnFunc(CurrentSelectedActiveSkillTarget)

	elseif ActiveSkillType == kPetActiveSkillRidicule then
		PetActiveSkillRidiculeFunc()

	elseif ActiveSkillType == kPetActiveSkillMPMax then
		PetActiveSkillMPMaxFunc()
	
	elseif ActiveSkillType == kPetActiveSkillAllCure then
		PetActiveSkillCureAllCardFunc()
	
	elseif ActiveSkillType == kPetActiveSkillAllRemedy then
		PetActiveSkillRemedyAllCardFunc()
	end
end


-- ************************************************************************************************************************************
-- Beast Skill Effect
-- ************************************************************************************************************************************

function PetActiveSkillCureFunc(Pos)
	if OurTeam[Pos].HP > 0 then
		--XCLOG("ok in PetActiveSkillCureFunc .. Pos:" .. tostring(Pos))
		local obj 	= OurTeam[Pos]
		local ev 	= CurrentPetActiveSkillInfo.effectValue
		--XCLOG("ok in PetActiveSkillCureFunc .. ev:" .. tostring(ev))
		local a 	=  int(ev * CalculateRecuPoint(kSideOurSide, Pos))
		--XCLOG("ok in PetActiveSkillCureFunc .. Hp amount:" .. tostring(a))
		RestoreOurHP2(Pos, a)
	end
	
end

function PetActiveSkillRemedyFunc(Pos)
	--XCLOG("ok in PetActiveSkillRemedyFunc .. Pos:" .. tostring(Pos))
	RemoveAllAbnormalStatus(kSideOurSide, Pos)
	DeleteDeBuff(kSideOurSide, Pos)

	local obj = OurTeam[5]
	local bsi = obj.BigSkillInfo
	if bsi ~= nil then
		local bid = bsi.buffId
		RegisterNewBuff(kSideOurSide, Pos, bid, kSideOurSide, 5)
		local TmpBuffInfo = BuffID2BuffBaseTable(bid)
		if TmpBuffInfo ~= nil then
			local et = TmpBuffInfo.effectType
			if et == kBuffEffectTypeHatred then
				ExecuteHatredBuff(kSideOurSide, Pos)
			elseif et == kBuffEffectTypeHPPercentage then
				ExecuteHPPercentageBuff(kSideOurSide, Pos)
			elseif et == kBuffEffectTypeHP then
				ExecuteHealthPointBuff(kSideOurSide, Pos)
			end
		end
	end
end

function PetActiveSkillRespawnFunc(Pos)
	--XCLOG("ok in PetActiveSkillRespawnFunc .. Pos:" .. tostring(Pos))
	if Pos < 0 then
		return
	end
	local obj = OurTeam[Pos]
	if obj == nil then
		return
	end
	obj.BaseView:setHide(false)
	obj.BaseView:setAlpha(0)
	obj.BaseView:setAlphaTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	obj.MagicSuiteFXBaseView:setAlpha(255)
	obj.BeingShown = true
	cmdslotID = PosToCmdIndex(Pos)
	SetCmdBtnHP(cmdslotID, obj.MaxHP, obj.MaxHP)
	SetCmdBtnBP(cmdslotID, obj.MaxBP, obj.MaxBP)
	SetCmdBtnPressedState(cmdslotID)
	PetActiveSkillRespawnCount = PetActiveSkillRespawnCount + 1
end

function PetActiveSkillRidiculeFunc()
	--XCLOG("ok in PetActiveSkillRidiculeFunc ... ")
	RegisterNewBuff(kSideOurSide, 5, CurrentPetActiveSkillInfo.buffId, kSideOurSide, 5, false)
	ExecuteHatredBuff(kSideOurSide, 5)
end

function PetActiveSkillMPMaxFunc()
	--XCLOG("ok in PetActiveSkillMPMaxFunc ... ")
	local obj = nil
	local CmdSlotID = 0
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP > 0 and obj.BP < obj.MaxBP then
			CmdSlotID = PosToCmdIndex(i)
			SetCmdBtnBP(CmdSlotID, obj.MaxBP, obj.MaxBP)
			if CommandBtnState[CmdSlotID] == kCmdBtnStateEnabled then
				TryToggleOnBPBallBtn(CmdSlotID)
			end
		end
	end
end

function PetActiveSkillCureAllCardFunc()
	--XCLOG("OK IN PetActiveSkillCureAllCardFunc")
	local obj 	= nil
	local ev 	= nil
	local a 	= nil
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 then
			ev 	= CurrentPetActiveSkillInfo.effectValue
			--XCLOG("ok in PetActiveSkillCureFunc .. ev:" .. tostring(ev))
			a 	=  int(ev * CalculateRecuPoint(kSideOurSide, 5))
			--XCLOG("ok in PetActiveSkillCureFunc .. Hp amount:" .. tostring(a))
			RestoreOurHP2(i, a)
			--XCLOG("ok in PetActiveSkillCureFunc .. Hp amount:" .. tostring(a))
		end
	end
end

function PetActiveSkillRemedyAllCardFunc()
	--XCLOG("OK IN PetActiveSkillRemedyAllCardFunc")
	local obj = OurTeam[5]
	local bsi = obj.BigSkillInfo
	for i=0, 4 do
		if OurTeam[i] ~= nil then
			RemoveAllAbnormalStatus(kSideOurSide, i)
			DeleteDeBuff(kSideOurSide, i)	
			if bsi ~= nil then
				local bid = bsi.buffId
				RegisterNewBuff(kSideOurSide, i, bid, kSideOurSide, 5)
				local TmpBuffInfo = BuffID2BuffBaseTable(bid)
				if TmpBuffInfo ~= nil then
					local et = TmpBuffInfo.effectType
					if et == kBuffEffectTypeHatred then
						ExecuteHatredBuff(kSideOurSide, i)
					elseif et == kBuffEffectTypeHPPercentage then
						ExecuteHPPercentageBuff(kSideOurSide, i)
					elseif et == kBuffEffectTypeHP then
						ExecuteHealthPointBuff(kSideOurSide, i)
					end
				end
			end
		end
	end	
end
-- ************************************************************************************************************************************
-- Active Skill Target Selection
-- ************************************************************************************************************************************

function IsTotalHPLessThanHalf()
	local MaxHP = 0
	local HP = 0
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP > 0 then
			MaxHP = MaxHP + obj.MaxHP
			HP = HP + obj.HP
		end
	end
	return (HP / MaxHP) < 0.5
end


function AutoSelectActiveSkillTarget(ActiveSkillType)
	if 	   ActiveSkillType == kPetActiveSkillCure then
		CurrentSelectedActiveSkillTarget = FindLeastHPTarget()
	elseif ActiveSkillType == kPetActiveSkillRemedy then
		CurrentSelectedActiveSkillTarget = FindMostHPLimitWithDebuffTarget()
	elseif ActiveSkillType == kPetActiveSkillRespawn then
		CurrentSelectedActiveSkillTarget = FindMostHPLimitDeadTarget()
	end
end

function FindLeastHPTarget()
	local leastHP = 999999999
	local target = -1
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP > 0 and obj.HP < obj.MaxHP then
			if obj.HP < leastHP then
				leastHP = obj.HP
				target = i
			end
		end
	end
	return target
end

function FindMostHPLimitWithDebuffTarget()
	local HPLimit = 0
	local target = -1
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP > 0 and (HasAnyAbnormalStatus(kSideOurSide, i) == true or HasAnyDebuffStatus(kSideOurSide, i) == true) then
			if obj.MaxHP > HPLimit then
				HPLimit = obj.MaxHP
				target = i
			end
		end
	end
	return target
end

function FindMostHPLimitDeadTarget()
	local HPLimit = 0
	local target = -1
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == false and obj.HP <= 0 then
			if obj.MaxHP > HPLimit then
				HPLimit = obj.MaxHP
				target = i
			end
		end
	end
	return target
end

function FindDeadTarget()
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == false and obj.HP <= 0 then
			return i
		end
	end
	return -1
end

function FindHurtedTarget()
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP > 0 and obj.HP < obj.MaxHP then
			return i
		end
	end
	return -1
end

function ShowActiveSkillSelectBtn(ActiveSkillType)
	--XCLOG("ok in ShowActiveSkillSelectBtn ... ")
	CurrentSelectedActiveSkillTarget = -1
	local obj = nil
	local testFlag = false

	if 	   ActiveSkillType == kPetActiveSkillCure then
		--XCLOG("ok in ShowActiveSkillSelectBtn ... ActiveSkillType == kPetActiveSkillCure")
		for i = 0, 4 do
			obj = OurTeam[i]
			if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
				testFlag = true
				break
			end
		end
		if testFlag == true then
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		else
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil and obj.BeingShown == true then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		end

	elseif ActiveSkillType == kPetActiveSkillRemedy then
		--XCLOG("ok in ShowActiveSkillSelectBtn ... ActiveSkillType == kPetActiveSkillRemedy")
		local abnormalCache = {}
		local debuffCache 	= {}
		for i = 0, 4 do		-- 第一遍扫描是否都满足条件？
			obj = OurTeam[i]
			abnormalCache[i] 	= HasAnyAbnormalStatus(kSideOurSide, i)
			debuffCache[i] 		= HasAnyDebuffStatus(kSideOurSide, i)
			if obj ~= nil and obj.BeingShown == true and (abnormalCache[i] == true or debuffCache[i] == true) then
				testFlag = true
				break
			end
		end
		if testFlag == true then	-- 如果存在不满足的，那就只提示满足条件的
			--XCLOG("ok in ShowActiveSkillSelectBtn ... ActiveSkillType == kPetActiveSkillRemedy  testFlag == true")
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil and obj.BeingShown == true and (abnormalCache[i] == true or debuffCache[i] == true) then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		else 						-- 如果都不满足，那就都提示
			--XCLOG("ok in ShowActiveSkillSelectBtn ... ActiveSkillType == kPetActiveSkillRemedy  testFlag == false")
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil and obj.BeingShown == true then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		end

	elseif ActiveSkillType == kPetActiveSkillRespawn then
		--XCLOG("ok in ShowActiveSkillSelectBtn ... ActiveSkillType == kPetActiveSkillRespawn")
		for i = 0, 4 do
			obj = OurTeam[i]
			if obj ~= nil and obj.HP <= 0 and obj.BeingShown == false then
				testFlag = true
				break
			end
		end
		if testFlag == true then
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil and obj.BeingShown == false and obj.HP <= 0 then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		else
			for i = 0, 4 do
				obj = OurTeam[i]
				if obj ~= nil then
					ActiveSkillSelectBtn[i]:setHide(false)
					ShowNormalIndicator(i)
				end
			end
		end

	end

	for i = 0, 5 do
		BPballBtn[i]:setHide(true)
	end
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("ShowActiveSkillSelectBtn BEFORE_SHOW_MAIN_TOUCH_MASK")
	-- end
	MainFrame_MainTouchMask:setHide(false)
	MainFrame_AutoAttackSwitcher:setHide(true)
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("ShowActiveSkillSelectBtn AFTER_SHOW_MAIN_TOUCH_MASK")
	-- end
end

function HideActiveSkillSelectBtn()
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("HideActiveSkillSelectBtn ENTER")
	-- end
	for i = 0, 4 do
		ActiveSkillSelectBtn[i]:setHide(true)
		HideNormalIndicator(i)
	end
	for i = 0, 5 do
		BPballBtn[i]:setHide(false)
	end
	MainFrame_MainTouchMask:setHide(true)
	MainFrame_AutoAttackSwitcher:setHide(false)
	-- if TraceMaskState ~= nil then
	-- 	TraceMaskState("HideActiveSkillSelectBtn EXIT")
	-- end
end

function OnSelectActiveSkillTarget(self)
	local t = self:getTag()
	local i = int(tonumber(t) / 100) - 1
	CurrentSelectedActiveSkillTarget = CmdIndexToPos(i)
	HideActiveSkillSelectBtn()
	PerformPetActiveSkill()
end








