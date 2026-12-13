-- BattleMainFramePetPassiveSkill.lua

-- ************************************************************************************************************************************
-- Passive Skill Manager
-- ************************************************************************************************************************************
kPetPassiveSkillMainTypeHalo 		= 1
kPetPassiveSkillMainTypeExtraShield = 2
kPetPassiveSkillMainTypeFirstRound 	= 3
kPetPassiveSkillMainTypeEscort 		= 4
kPetPassiveSkillMainTypeDmgReduce 	= 5

CurrentPetPassiveSkillInfo = nil

PetPassiveSkillIndicatorContainer = nil
PetPassiveSkillIndicator = {}
PetPassiveSkillIndicatorNum = 0

AfterPerformPetPassiveSkillShowCallBack = nil
-- PetPassiveSkillMaxNum = 10

local PET_PASSIVE_SKILL_COUNT = 10 --被动技能的格子总数

function PetPassiveSkillManagerInit()
	-- local skillMaxNum = GetGlobalSettingsValueByKey( "PetPassiveSkillMaxNum" )
	-- if skillMaxNum ~= nil and skillMaxNum ~= 0 then
	-- 	PetPassiveSkillMaxNum = skillMaxNum
	-- end
	for i = 1, PET_PASSIVE_SKILL_COUNT do
		PetPassiveSkillIndicator[i] = {}
	end
	PetPassiveSkillIndicator[1].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill1
	PetPassiveSkillIndicator[2].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill2
	PetPassiveSkillIndicator[3].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill3
	PetPassiveSkillIndicator[4].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill4
	PetPassiveSkillIndicator[5].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill5
	PetPassiveSkillIndicator[6].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill6
	PetPassiveSkillIndicator[7].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill7
	PetPassiveSkillIndicator[8].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill8
	PetPassiveSkillIndicator[9].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill9
	PetPassiveSkillIndicator[10].bv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill10
		
    PetPassiveSkillIndicator[1].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill1_img
    PetPassiveSkillIndicator[2].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill2_img
    PetPassiveSkillIndicator[3].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill3_img
    PetPassiveSkillIndicator[4].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill4_img
    PetPassiveSkillIndicator[5].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill5_img
    PetPassiveSkillIndicator[6].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill6_img
    PetPassiveSkillIndicator[7].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill7_img
    PetPassiveSkillIndicator[8].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill8_img
    PetPassiveSkillIndicator[9].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill9_img
    PetPassiveSkillIndicator[10].iv = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator_PetPassiveSkill10_img

    PetPassiveSkillIndicatorContainer = MainFrame_BattleFieldFrame_EnemyHPPanel_PetPassiveSkillIndicator
end

function ResetPassiveSkillIndicator()
	CurrentPetPassiveSkillInfo = nil
	PetPassiveSkillIndicatorNum = 0
	PetPassiveSkillIndicatorContainer:setHide(true)
end

function PetPassiveSkillID2SkillInfo(SkillID)
	--XCLOG("OK IN PetPassiveSkillID2SkillInfo .. SkillID:" .. tostring(SkillID))
	if SkillID <= 0 then
		--XCLOG("OK IN PetPassiveSkillID2SkillInfo .. ERROR SkillID:" .. SkillID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("skill_pet_passive&&" .. SkillID)
	--XCLOG("OK IN PetPassiveSkillID2SkillInfo .. str:" .. tostring(str))
	local tbl = json4lua_decode(str)
	return tbl
end

function SetupPassiveSkillInfo()
	--XCLOG("ok in BattleMainFramePetPassiveSkill ...")
	local PetInstanceID = 111
	-- local petInstanceInfo = CardInstanceID2DynamicInfo(PetInstanceID)
	local petInstanceInfo = GetCardInstanceID2PetAttriInfo( PetInstanceID )
	if petInstanceInfo == nil then
		return
	end
	CurrentPetPassiveSkillInfo = {}
	CurrentPetPassiveSkillInfo.SkillID = {}
	CurrentPetPassiveSkillInfo.SkillInfo = {}
	PetPassiveSkillIndicatorNum = 0
	--XCLOG("BattleMainFramePetPassiveSkill oo: "..tostring(json4lua_encode(petInstanceInfo)))
	------------------------
	--新修改
	for index=1, PET_PASSIVE_SKILL_COUNT do
		local skillStr = "skill"..index
		local sid = petInstanceInfo.PASSIVE_SKILL[skillStr]
		--XCLOG("ok in BattleMainFramePetPassiveSkill ...00: " .. tostring(sid).." index "..tostring(index))
		PetPassiveSkillIndicator[index].bv:setHide(true)
		if sid ~= nil then
			--XCLOG("ok in BattleMainFramePetPassiveSkill ...1:" .. tostring(sid))
			table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
			local info = PetPassiveSkillID2SkillInfo(sid)
			--XCLOG("ok in BattleMainFramePetPassiveSkill PetPassiveSkillID2SkillInfo :" .. tostring(json4lua_encode(info)))
			table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
			if info ~= nil then
				--XCLOG("ok in BattleMainFramePetPassiveSkill ...2:" .. tostring(info.icon))
				PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
				local icon = "png/item/petSkill/" .. info.icon
				thisGroup:RetainDynamicImage(icon)
				PetPassiveSkillIndicator[index].bv:setHide(false)
				PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
			end
		end 
	end
	------------------
	--[[ --旧代码
	local sid = petInstanceInfo.data.passiveSkills.skill1
	local icon = ""
	if sid ~= nil then
		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
		table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(info.icon))
			PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.data.passiveSkills.skill2
	if sid ~= nil then
		--XCLOG("ok in SetupPassiveSkillInfo ...2:" .. tostring(sid))
		table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			--XCLOG("ok in SetupPassiveSkillInfo ...2:" .. tostring(info.icon))
			PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.data.passiveSkills.skill3
	if sid ~= nil then
		--XCLOG("ok in SetupPassiveSkillInfo ...3:" .. tostring(sid))
		table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			--XCLOG("ok in SetupPassiveSkillInfo ...3:" .. tostring(info.icon))
			PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.data.passiveSkills.skill4
	if sid ~= nil then
		--XCLOG("ok in SetupPassiveSkillInfo ...4:" .. tostring(sid))
		table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			--XCLOG("ok in SetupPassiveSkillInfo ...4:" .. tostring(info.icon))
			PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	sid = petInstanceInfo.data.passiveSkills.skill5
	if sid ~= nil then
		--XCLOG("ok in SetupPassiveSkillInfo ...5:" .. tostring(sid))	
		table.insert(CurrentPetPassiveSkillInfo.SkillID, sid)
		local info = PetPassiveSkillID2SkillInfo(sid)
		table.insert(CurrentPetPassiveSkillInfo.SkillInfo, info)
		if info ~= nil then
			--XCLOG("ok in SetupPassiveSkillInfo ...5:" .. tostring(info.icon))
			PetPassiveSkillIndicatorNum = PetPassiveSkillIndicatorNum + 1
			icon = "png/item/petSkill/" .. tostring(info.icon)
			thisGroup:RetainDynamicImage(icon)
			PetPassiveSkillIndicator[PetPassiveSkillIndicatorNum].iv:setImage(icon)
		end
	end
	--]]
end

function AddPetPassiveSkillBuff(Side, Pos, BuffID, ASide, APos, Invisible, SkinExtraValue)
	--XCLOG("ok in AddPetPassiveSkillBuff ...Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " BuffID:" .. tostring(BuffID) .. " ASide:" .. tostring(ASide) .. " APos:" .. tostring(APos) .. " SkinExtraValue:" .. tostring(SkinExtraValue))
	local oldBuffObj 	= BuffID2BuffBaseTable(BuffID)
	local newBuffID 	= GenerateUniqTempBuffID()
	local newBuffObj 	= BuffObjectModifier(oldBuffObj, SkinExtraValue, newBuffID)
	PushNewTempBuffObject(newBuffObj)

	RegisterNewBuffByBuffObj(Side, Pos, newBuffObj, ASide, APos, Invisible)
	local et = newBuffObj.effectType
	if     et == kBuffEffectTypeHatred then
		ExecuteHatredBuff(kSideOurSide, Pos)
	elseif et == kBuffEffectTypeHPPercentage then
		ExecuteHPPercentageBuff(kSideOurSide, Pos)
	elseif et == kBuffEffectTypeHP then
		ExecuteHealthPointBuff(kSideOurSide, Pos)
	end
end

function PetSkillBuffDispatcher(SkillInfo, SkinExtraValue)
	local targetType 	= SkillInfo.effectTarget
	local BuffID 		= SkillInfo.buffId
	--XCLOG("ok in PetSkillBuffDispatcher ...targetType:" .. tostring(targetType) .. " BuffID:" .. tostring(BuffID))
	local obj 			= nil
	if targetType == 1 then
		--XCLOG("ok in PetSkillBuffDispatcher 1111...obj pos:" .. 5)
		AddPetPassiveSkillBuff(kSideOurSide, 5, BuffID, kSideOurSide, 5, true, SkinExtraValue)
	elseif targetType == 6 then
		for pos = 0, 4 do
			obj = OurTeam[pos]
			if obj ~= nil then
				--XCLOG("ok in PetSkillBuffDispatcher 2222...obj pos:" .. pos)
				AddPetPassiveSkillBuff(kSideOurSide, pos, BuffID, kSideOurSide, 5, true, SkinExtraValue)
			end
		end
	else
		targetType = targetType - 10
		for pos = 0, 4 do
			obj = OurTeam[pos]
			if obj ~= nil and targetType == obj.Profession then
				--XCLOG("ok in PetSkillBuffDispatcher 3333...targetType:" .. tostring(targetType) .. " obj.Profession:" .. tostring(obj.Profession))
				AddPetPassiveSkillBuff(kSideOurSide, pos, BuffID, kSideOurSide, 5, true, SkinExtraValue)
			end
		end
	end
end

function ResolveSkinExtraEffectValue(MainType, SubType)
	local skininfo = OurTeam[5].SkinInfo
	if 	   MainType == skininfo.maintype1 and SubType == skininfo.subtype1 then
		--XCLOG("ResolveSkinExtraEffectValue..1")
		return skininfo.buff1

	elseif MainType == skininfo.maintype2 and SubType == skininfo.subtype2 then
		--XCLOG("ResolveSkinExtraEffectValue..2")
		return skininfo.buff2

	elseif MainType == skininfo.maintype3 and SubType == skininfo.subtype3 then
		--XCLOG("ResolveSkinExtraEffectValue..3")
		return skininfo.buff3

	elseif MainType == skininfo.maintype4 and SubType == skininfo.subtype4 then
		--XCLOG("ResolveSkinExtraEffectValue..4")
		return skininfo.buff4

	end
	return 0
end

function PerformPetPassiveSkillHalo()
	--XCLOG("ok in PerformPetPassiveSkillHalo ...")
	if CurrentPetPassiveSkillInfo == nil then
		return
	end
	local skillNum = #(CurrentPetPassiveSkillInfo.SkillInfo)
	--XCLOG("ok in PerformPetPassiveSkillHalo ...skillNum:" .. tostring(skillNum))	
	local info = nil
	local obj = nil
	local targetType = 0

	for i = 1, skillNum do
		--XCLOG("ok in PerformPetPassiveSkillHalo ...i:" .. tostring(i))	
		info = CurrentPetPassiveSkillInfo.SkillInfo[i]
		if info ~= nil and info.type == kPetPassiveSkillMainTypeHalo then
			--XCLOG("ok in info.type == kPetPassiveSkillMainTypeHalo")	
			local extraValue = ResolveSkinExtraEffectValue(info.type, info.subtype)
			--XCLOG("extraValue.extraValue.." .. extraValue)
			PetSkillBuffDispatcher(info, extraValue)
		end
	end
end

function PerformPetPassiveSkillFirstRound()
	--XCLOG("ok in PerformPetPassiveSkillFirstRound ...")
	if CurrentPetPassiveSkillInfo == nil then
		return
	end
	local skillNum = #(CurrentPetPassiveSkillInfo.SkillInfo)
	--XCLOG("ok in PerformPetPassiveSkillFirstRound ...skillNum:" .. tostring(skillNum))	
	local info = nil
	local obj = nil
	local targetType = 0

	for i = 1, skillNum do
		--XCLOG("ok in PerformPetPassiveSkillFirstRound ...i:" .. tostring(i))	
		info = CurrentPetPassiveSkillInfo.SkillInfo[i]
		if info ~= nil and info.type == kPetPassiveSkillMainTypeFirstRound then
			local extraValue = ResolveSkinExtraEffectValue(info.type, info.subtype)
			PetSkillBuffDispatcher(info, extraValue)
		end
	end
end

function PerformPetPassiveSkillShow(callback)
	--XCLOG("ok in PerformPetPassiveSkillShow.... PetPassiveSkillIndicatorNum:" .. tostring(PetPassiveSkillIndicatorNum))
	if callback == nil then
		--XCLOG("ok in PerformPetPassiveSkillShow.... callback is nil!!!! do nothing and return")
		return
	end
	AfterPerformPetPassiveSkillShowCallBack = callback

	if CurrentPetPassiveSkillInfo == nil then
		OnPerformPetPassiveSkillIndicatorPlayEnd()
		return
	end
	for i = 1, PetPassiveSkillIndicatorNum do
		PetPassiveSkillIndicator[i].bv:setHide(true)
	end
	PetPassiveSkillIndicatorContainer:setHide(false)
	MainFrame:setDelayEvent(0.6, "PerformPetPassiveSkillShow1", 0)
	MainFrame:setDelayEvent(1.8, "OnPerformPetPassiveSkillIndicatorPlayEnd", 0)
	local DelayTime = 1.2
	for i = 1, PetPassiveSkillIndicatorNum do
		MainFrame:setDelayEvent(DelayTime, "PerformPetPassiveSkillShowAnimation", i)
		DelayTime = DelayTime + 0.5
	end
end

function PerformPetPassiveSkillShowAnimation(ft, c, ud)
	--XCLOG("ok in PerformPetPassiveSkillShowAnimation... ud:" .. ud)
	local v = PetPassiveSkillIndicator[ud].bv
	v:setHide(false)
	v:setAlpha(0)
	v:setAlphaTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	v:setScaleTrans(1.0, 1.5, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.2, 0.0, "", "", "PerformPetPassiveSkillShowAnimation2", ud)
end

function PerformPetPassiveSkillShowAnimation2(ft, c, ud)
	--XCLOG("ok in PerformPetPassiveSkillShowAnimation2... ud:" .. ud)
	local v = PetPassiveSkillIndicator[ud].bv
	v:setScaleTrans(1.5, 1.0, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", ud)
end

function OnPerformPetPassiveSkillIndicatorPlayEnd(ft, c, ud)
	AfterPerformPetPassiveSkillShowCallBack()
end

function PerformPetPassiveSkillShow1(ft, c, ud)
	GPPlayParticleFXNOIPAC(kSideOurSide, 4, 2.5, "SS-shenshou-1", "mx72_cf_star", nil, nil)
end








-- ************************************************************************************************************************************
-- Aux Codes, temp buff System 
-- ************************************************************************************************************************************





TempBuffDataBase = nil
TempBuffDataBaseCount = 0
function TempBuffDataBaseInit()
	TempBuffDataBaseReset()
end

function TempBuffDataBaseReset()
	TempBuffDataBaseCount = 0
	TempBuffDataBase = nil
	TempBuffDataBase = {}
end

function GenerateUniqTempBuffID()
	TempBuffDataBaseCount = 9000000 + TempBuffDataBaseCount + 1
	return TempBuffDataBaseCount
end

function PushNewTempBuffObject(obj)
	if obj == nil then
		return
	end
	local bid = obj.id - 9000000
	TempBuffDataBase[bid] = obj
end

function BuffObjectModifier(oldObj, buffValue, newBuffID)
	if oldObj == nil then
		return nil
	end
	local newObj = {}
	newObj.id 			= newBuffID
	newObj.icon			= oldObj.icon
	newObj.buffType 	= oldObj.buffType
	newObj.effectType 	= oldObj.effectType
	newObj.effectValue 	= oldObj.effectValue + buffValue
	newObj.rounds 		= oldObj.rounds
	return newObj
end

function QueryTmpBuffObjInTempBuffDataBase(BuffID)

	return TempBuffDataBase[BuffID - 9000000]
end









-- function CalculatePassiveSkillBattleRating()
-- 	--XCLOG("ok in CalculatePassiveSkillBattleRating ...")
-- 	local PetInstanceID = 111
-- 	local petInstanceInfo = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. PetInstanceID)
-- 	if petInstanceInfo == nil then
-- 		return 0
-- 	end
	
-- 	local TotalPoint = 0
-- 	local sid = petInstanceInfo.data.passiveSkills.skill1
-- 	if sid ~= nil then
-- 		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
-- 		local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
-- 		if info ~= nil then
-- 			TotalPoint = TotalPoint + info.color
-- 		end
-- 	end

-- 	sid = petInstanceInfo.data.passiveSkills.skill2
-- 	if sid ~= nil then
-- 		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
-- 		local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
-- 		if info ~= nil then
-- 			TotalPoint = TotalPoint + info.color
-- 		end
-- 	end

-- 	sid = petInstanceInfo.data.passiveSkills.skill3
-- 	if sid ~= nil then
-- 		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
-- 		local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
-- 		if info ~= nil then
-- 			TotalPoint = TotalPoint + info.color
-- 		end
-- 	end

-- 	sid = petInstanceInfo.data.passiveSkills.skill4
-- 	if sid ~= nil then
-- 		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
-- 		local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
-- 		if info ~= nil then
-- 			TotalPoint = TotalPoint + info.color
-- 		end
-- 	end

-- 	sid = petInstanceInfo.data.passiveSkills.skill5
-- 	if sid ~= nil then
-- 		--XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
-- 		local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
-- 		if info ~= nil then
-- 			TotalPoint = TotalPoint + info.color
-- 		end
-- 	end
-- 	return TotalPoint * 500
-- end























