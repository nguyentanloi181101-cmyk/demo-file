-- BattleMainFramePetPassiveSkill.lua

-- ************************************************************************************************************************************
-- Passive Skill Manager
-- ************************************************************************************************************************************
kPetPassiveSkillMainTypeHalo 		= 1
kPetPassiveSkillMainTypeExtraShield = 2
kPetPassiveSkillMainTypeFirstRound 	= 3
kPetPassiveSkillMainTypeEscort 		= 4
kPetPassiveSkillMainTypeDmgReduce 	= 5

CurrentRivalPetPassiveSkillInfo = nil

RivalPetPassiveSkillIndicatorContainer = nil
RivalPetPassiveSkillIndicator = {}
RivalPetPassiveSkillIndicatorNum = 0

AfterPerformRivalPetPassiveSkillShowCallBack = nil
-- PetPassiveSkillMaxNum = 10   --被动技能最大数量

local RIVAL_PET_SKILL_COUNT = 10 --被动技能的格子总数

-- MainFrame_OurPetPassiveSkillIndicator
--     MainFrame_RivalPetPassiveSkillIndicator

function RivalPetPassiveSkillManagerInit()
	-- local skillMaxNum = GetGlobalSettingsValueByKey( "PetPassiveSkillMaxNum" )
	-- if skillMaxNum ~= nil and skillMaxNum ~= 0 then
	-- 	PetPassiveSkillMaxNum = skillMaxNum
	-- end
	for i = 1, RIVAL_PET_SKILL_COUNT do
		RivalPetPassiveSkillIndicator[i] = {}
	end
	RivalPetPassiveSkillIndicator[1].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill1
	RivalPetPassiveSkillIndicator[2].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill2
	RivalPetPassiveSkillIndicator[3].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill3
	RivalPetPassiveSkillIndicator[4].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill4
	RivalPetPassiveSkillIndicator[5].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill5
	RivalPetPassiveSkillIndicator[6].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill6
	RivalPetPassiveSkillIndicator[7].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill7
	RivalPetPassiveSkillIndicator[8].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill8
	RivalPetPassiveSkillIndicator[9].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill9
	RivalPetPassiveSkillIndicator[10].bv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill10

    RivalPetPassiveSkillIndicator[1].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill1_img
    RivalPetPassiveSkillIndicator[2].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill2_img
    RivalPetPassiveSkillIndicator[3].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill3_img
    RivalPetPassiveSkillIndicator[4].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill4_img
    RivalPetPassiveSkillIndicator[5].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill5_img
    RivalPetPassiveSkillIndicator[6].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill6_img
    RivalPetPassiveSkillIndicator[7].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill7_img
    RivalPetPassiveSkillIndicator[8].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill8_img
    RivalPetPassiveSkillIndicator[9].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill9_img
    RivalPetPassiveSkillIndicator[10].iv = MainFrame_RivalPetPassiveSkillIndicator_PetPassiveSkill10_img

    RivalPetPassiveSkillIndicatorContainer = MainFrame_RivalPetPassiveSkillIndicator
end

function ResetRivalPassiveSkillIndicator()
	CurrentRivalPetPassiveSkillInfo = nil
	RivalPetPassiveSkillIndicatorNum = 0
	RivalPetPassiveSkillIndicatorContainer:setHide(true)
end

function RivalHasPet()
	return CurrentRivalPetPassiveSkillInfo ~= nil
end

function SetupRivalPassiveSkillInfo()
	XCLOG("ok in SetupRivalPassiveSkillInfo ...")
	-- local petInstanceInfo = ArenaRivalPetInstanceInfo
	-- if petInstanceInfo == nil then
	-- 	XCLOG("ok in SetupRivalPassiveSkillInfo ...petInstanceInfo == nil")
	-- 	return
	-- end
	local petInstanceInfo = ArenaRivalPetInstanceInfo
	if petInstanceInfo == nil then
		return
	end
	ArenaRivalPetSkinInfo = PetSkinID2SkinInfo(petInstanceInfo.skinId)
	if ArenaRivalPetSkinInfo ~= nil then
		ShowRivalPetModel(ArenaRivalPetSkinInfo.resID2)
	end

	CurrentRivalPetPassiveSkillInfo = {}
	CurrentRivalPetPassiveSkillInfo.SkillID = {}
	CurrentRivalPetPassiveSkillInfo.SkillInfo = {}
	RivalPetPassiveSkillIndicatorNum = 0
	for index=1, RIVAL_PET_SKILL_COUNT do 
		local skillStr = "skill"..index
		local sid = petInstanceInfo.passiveSkill[skillStr]
		RivalPetPassiveSkillIndicator[index].bv:setHide(true)
		if sid ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...1:" .. tostring(sid))
			table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
			local info = PetPassiveSkillID2SkillInfo(sid)
			table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
			if info ~= nil then
				XCLOG("ok in SetupRivalPassiveSkillInfo ...1:" .. tostring(info.icon))
				RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
				local icon = "png/item/petSkill/" .. info.icon
				RivalPetPassiveSkillIndicator[index].bv:setHide(false)
				thisGroup:RetainDynamicImage(icon)
				RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
			end
		end
	end 
	--[[
	local sid = petInstanceInfo.passiveSkill.skill1
	local icon = ""
	if sid ~= nil then
		XCLOG("ok in SetupRivalPassiveSkillInfo ...1:" .. tostring(sid))
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...1:" .. tostring(info.icon))
			RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.passiveSkill.skill2
	if sid ~= nil then
		XCLOG("ok in SetupRivalPassiveSkillInfo ...2:" .. tostring(sid))
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...2:" .. tostring(info.icon))
			RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.passiveSkill.skill3
	if sid ~= nil then
		XCLOG("ok in SetupRivalPassiveSkillInfo ...3:" .. tostring(sid))
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...3:" .. tostring(info.icon))
			RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.passiveSkill.skill4
	if sid ~= nil then
		XCLOG("ok in SetupRivalPassiveSkillInfo ...4:" .. tostring(sid))
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...4:" .. tostring(info.icon))
			RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.passiveSkill.skill5
	if sid ~= nil then
		XCLOG("ok in SetupRivalPassiveSkillInfo ...5:" .. tostring(sid))	
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentRivalPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			XCLOG("ok in SetupRivalPassiveSkillInfo ...5:" .. tostring(info.icon))
			RivalPetPassiveSkillIndicatorNum = RivalPetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			RivalPetPassiveSkillIndicator[RivalPetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	--]]
end

function AddRivalPetPassiveSkillBuff(Side, Pos, BuffID, ASide, APos, Invisible, SkinExtraValue, HP, MHP, S, Ha)
	XCLOG("ok in AddRivalPetPassiveSkillBuff ...Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " BuffID:" .. tostring(BuffID) .. " ASide:" .. tostring(ASide) .. " APos:" .. tostring(APos) .. " SkinExtraValue:" .. tostring(SkinExtraValue))
	local oldBuffObj 	= BuffID2BuffBaseTable(BuffID)
	local newBuffID 	= GenerateUniqTempBuffID()
	local newBuffObj 	= BuffObjectModifier(oldBuffObj, SkinExtraValue, newBuffID)
	PushNewTempBuffObject(newBuffObj)

	RegisterNewBuffByBuffObj(Side, Pos, newBuffObj, ASide, APos, Invisible)
	local et = newBuffObj.effectType
	if     et == kBuffEffectTypeHatred then
		ExecuteHatredBuff(kSideEnemySide, Pos, Ha)
	elseif et == kBuffEffectTypeHPPercentage then
		ExecuteHPPercentageBuff(kSideEnemySide, Pos, HP, MHP)
	elseif et == kBuffEffectTypeHP then
		ExecuteHealthPointBuff(kSideEnemySide, Pos, HP, MHP)
	elseif et == kBuffEffectTypeSpeedPercentage then
		ExecuteSpeedPercentageBuff(kSideEnemySide, Pos, S)
	end
end

function RivalPetSkillBuffDispatcher(SkillInfo, SkinExtraValue)
	local targetType 	= SkillInfo.effectTarget
	local BuffID 		= SkillInfo.buffId
	XCLOG("ok in RivalPetSkillBuffDispatcher ...targetType:" .. tostring(targetType) .. " BuffID:" .. tostring(BuffID))
	local obj 			= nil
	if targetType == 1 then
		XCLOG("ok in RivalPetSkillBuffDispatcher 1111...obj pos:" .. 5)
	elseif targetType == 6 then
		for pos = 0, 4 do
			obj = BattleInfo[0].EnemyInfo[pos]
			if obj ~= nil then
				XCLOG("ok in RivalPetSkillBuffDispatcher 2222...obj pos:" .. pos)
				AddRivalPetPassiveSkillBuff(kSideEnemySide, pos, BuffID, kSideOurSide, 5, true, SkinExtraValue)
			end
		end
	else
		targetType = targetType - 10
		for pos = 0, 4 do
			obj = BattleInfo[0].EnemyInfo[pos]
			if obj ~= nil and targetType == obj.Profession then
				XCLOG("ok in PetSkillBuffDispatcher 3333...targetType:" .. tostring(targetType) .. " obj.Profession:" .. tostring(obj.Profession))
				AddRivalPetPassiveSkillBuff(kSideEnemySide, pos, BuffID, kSideOurSide, 5, true, SkinExtraValue)
			end
		end
	end
end

function ResolveRivalSkinExtraEffectValue(MainType, SubType)
	local skininfo = ArenaRivalPetSkinInfo
	if 	   MainType == skininfo.maintype1 and SubType == skininfo.subtype1 then
		return skininfo.buff1

	elseif MainType == skininfo.maintype2 and SubType == skininfo.subtype2 then
		return skininfo.buff2

	elseif MainType == skininfo.maintype3 and SubType == skininfo.subtype3 then
		return skininfo.buff3

	elseif MainType == skininfo.maintype4 and SubType == skininfo.subtype4 then
		return skininfo.buff4

	end
	return 0
end

function PerformRivalPetPassiveSkillHalo()
	XCLOG("ok in PerformRivalPetPassiveSkillHalo ...")
	local HeroAttackTab = AreanBattleActions[tostring(-3)]
	if HeroAttackTab == nil then
		return
	end
	for i=1, #HeroAttackTab do
		local HeroAttackInfo = HeroAttackTab[i]
		XCLOG("ok in PerformPetPassiveSkillHalo ..HeroAttackInfo.val.id" .. tostring(HeroAttackInfo.val.id))
		local pos = HeroAttackInfo.am - OurTeamNumber
		local BuffID = HeroAttackInfo.val.id
		local SkinExtraValue = HeroAttackInfo.val.add
		local HP = HeroAttackInfo.val.HP
		local MHP = HeroAttackInfo.val.MHP
		local S = HeroAttackInfo.val.S
		local Ha = HeroAttackInfo.val.hatred
		if SkinExtraValue == nil then
			SkinExtraValue = 0
		end
		AddRivalPetPassiveSkillBuff(kSideEnemySide, pos, BuffID, kSideOurSide, 5, true, SkinExtraValue, HP, MHP, S, Ha)
	end
	-- if CurrentRivalPetPassiveSkillInfo == nil then
	-- 	return
	-- end
	-- local skillNum = #(CurrentRivalPetPassiveSkillInfo.SkillInfo)
	-- XCLOG("ok in PerformRivalPetPassiveSkillHalo ...skillNum:" .. tostring(skillNum))	
	-- local info = nil
	-- local obj = nil
	-- local targetType = 0

	-- for i = 1, skillNum do
	-- 	XCLOG("ok in PerformRivalPetPassiveSkillHalo ...i:" .. tostring(i))	
	-- 	info = CurrentRivalPetPassiveSkillInfo.SkillInfo[i]
	-- 	if info ~= nil and info.type == kPetPassiveSkillMainTypeHalo then
	-- 		local extraValue = ResolveRivalSkinExtraEffectValue(info.type, info.subtype)
	-- 		RivalPetSkillBuffDispatcher(info, extraValue)
	-- 	end
	-- end
end

function PerformRivalPetPassiveSkillFirstRound()
	XCLOG("ok in PerformRivalPetPassiveSkillFirstRound ...")
	-- if CurrentRivalPetPassiveSkillInfo == nil then
	-- 	return
	-- end
	-- local skillNum = #(CurrentRivalPetPassiveSkillInfo.SkillInfo)
	-- XCLOG("ok in PerformRivalPetPassiveSkillFirstRound ...skillNum:" .. tostring(skillNum))	
	-- local info = nil
	-- local obj = nil
	-- local targetType = 0

	-- for i = 1, skillNum do
	-- 	XCLOG("ok in PerformRivalPetPassiveSkillFirstRound ...i:" .. tostring(i))	
	-- 	info = CurrentRivalPetPassiveSkillInfo.SkillInfo[i]
	-- 	if info ~= nil and info.type == kPetPassiveSkillMainTypeFirstRound then
	-- 		local extraValue = ResolveRivalSkinExtraEffectValue(info.type, info.subtype)
	-- 		RivalPetSkillBuffDispatcher(info, extraValue)
	-- 	end
	-- end
end

function PerformRivalPetPassiveSkillShow(callback)
	XCLOG("ok in PerformRivalPetPassiveSkillShow.... RivalPetPassiveSkillIndicatorNum:" .. tostring(PetPassiveSkillIndicatorNum))
	AfterPerformRivalPetPassiveSkillShowCallBack = callback

	if CurrentRivalPetPassiveSkillInfo == nil then
		OnPerformRivalPetPassiveSkillIndicatorPlayEnd()
		return
	end
	for i = 1, RivalPetPassiveSkillIndicatorNum do
		RivalPetPassiveSkillIndicator[i].bv:setHide(true)
	end
	RivalPetPassiveSkillIndicatorContainer:setHide(false)
	MainFrame:setDelayEvent(1.0, "PerformRivalPetPassiveSkillShow1", 0)
	MainFrame:setDelayEvent(1.8, "OnPerformRivalPetPassiveSkillIndicatorPlayEnd", 0)
	local DelayTime = 1.2
	for i = 1, RivalPetPassiveSkillIndicatorNum do
		MainFrame:setDelayEvent(DelayTime, "PerformRivalPetPassiveSkillShowAnimation", i)
		DelayTime = DelayTime + 0.5
	end
end

function PerformRivalPetPassiveSkillShowAnimation(ft, c, ud)
	XCLOG("ok in PerformRivalPetPassiveSkillShowAnimation... ud:" .. ud)
	local v = RivalPetPassiveSkillIndicator[ud].bv
	v:setHide(false)
	v:setAlpha(0)
	v:setAlphaTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	v:setScaleTrans(1.0, 1.5, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.2, 0.0, "", "", "PerformRivalPetPassiveSkillShowAnimation2", ud)
end

function PerformRivalPetPassiveSkillShowAnimation2(ft, c, ud)
	XCLOG("ok in PerformRivalPetPassiveSkillShowAnimation2... ud:" .. ud)
	local v = RivalPetPassiveSkillIndicator[ud].bv
	v:setScaleTrans(1.5, 1.0, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", ud)
end

function OnPerformRivalPetPassiveSkillIndicatorPlayEnd(ft, c, ud)
	if AfterPerformRivalPetPassiveSkillShowCallBack ~= nil then
		AfterPerformRivalPetPassiveSkillShowCallBack()
	end
end

function PerformRivalPetPassiveSkillShow1(ft, c, ud)
	GPPlayParticleFX2(MainFrame_VSFieldFrame_PetStand_RivalFX, MainFrame_VSFieldFrame_PetStand_RivalFX_FX, 2.5, "SS-shenshou-1", "mx72_cf_star", nil, 2)
end


































