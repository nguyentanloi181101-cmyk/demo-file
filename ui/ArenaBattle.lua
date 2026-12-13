-- *************************************************
-- Battle Data
-- *************************************************

-- *************************************************
-- OnEvent Dealing Functions
-- *************************************************

function OnEventGameLogout()
	thisGroup:setHide(true)
	StopRoundCircle()
	if BattleIsON == true then
		DeleteBFActionLayerAllContent()
	end
	for i = 0, 4 do
		CloseCommandSlot(kSideOurSide, i)
		CloseCommandSlot(kSideEnemySide, i)
	end
	VSResultMainFrame:setHide(true)
	MainFrame_ResultContinue:setHide(true)
    MainFrame:setHide(true)
	ShowUIFrame()
	HideArenaConfirmUI()
	ShowChallengeMainUI(false)
	ToggleActionMainTimerSortZIndex(false)
	BattleIsON = false
end

function OnEventAddBuff(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local bPos  = is:readByte()
	--XCLOG("OK IN OnEventAddBuff .. side:" .. side .. " aPos:" .. aPos .. " bPos:" .. bPos)
	local aObj  = nil
	if side == kSideOurSide then
		aObj = OurTeam[aPos]
	else
		aObj = BattleInfo[0].EnemyInfo[aPos]
	end
	
	if aObj == nil or aObj.BigSkillInfo == nil then
		return
	end
	
	local tn 	= aObj.BigSkillInfo.buffTarget
	local bid 	= aObj.BigSkillInfo.buffId
	-- 9999 是预定义的dummy buff 不产生任何实际效果
	if bid == 9999 then 
		return
	end
	--XCLOG("OK IN OnEventAddBuff .. tn:" .. tn .. " bid:" .. bid)
	if bid ~= nil and bid ~= 0 then 
		AddBuff(side, aPos, bPos, tn, bid)
	end
	if aObj.BigSkillInfo.buff2Target ~= nil and aObj.BigSkillInfo.buff2Target ~= 0 and aObj.BigSkillInfo.buff2Id ~= nil and aObj.BigSkillInfo.buff2Id ~= 0 then
        tn 	= aObj.BigSkillInfo.buff2Target
        bid = aObj.BigSkillInfo.buff2Id
        AddBuff(side, aPos, bPos, tn, bid)
	end
end


function AddBuff(side, aPos, bPos, tn, bid)
	--XCLOG("OK IN AddBuff .. tn:" .. tn .. " bid:" .. bid)
	local TmpBuffInfo = BuffID2BuffBaseTable(bid)
	if TmpBuffInfo == nil then
		return
	end

	local buffType = TmpBuffInfo.buffType
	
	if buffType == 1 then	-- buff or debuff
		local et = TmpBuffInfo.effectType
		if tn == 1 then --1.施法单位
			RegisterNewBuff(side, aPos, bid, side, aPos)
			if et == kBuffEffectTypeHatred then
				ExecuteHatredBuff(side, aPos)
			elseif et == kBuffEffectTypeHPPercentage then
				ExecuteHPPercentageBuff(side, aPos)
			elseif et == kBuffEffectTypeHP then
				ExecuteHealthPointBuff(side, aPos)
			elseif et == kBuffEffectTypeSpeedPercentage then
 				ExecuteSpeedPercentageBuff(side, aPos)
			end
	
		elseif tn == 2 then	--2.己方全体
			for i = 0, 4 do
				RegisterNewBuff(side, i, bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, i)
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, i)
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, i)
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, i)
				end
			end
		
		elseif tn == 3 then	--3.效果目标
			local eSide = OppositeSide(side)
			RegisterNewBuff(eSide, bPos, bid, side, aPos)
			if et == kBuffEffectTypeHatred then
				ExecuteHatredBuff(eSide, bPos)
			elseif et == kBuffEffectTypeHPPercentage then
				ExecuteHPPercentageBuff(eSide, bPos)
			elseif et == kBuffEffectTypeHP then
				ExecuteHealthPointBuff(eSide, bPos)
			elseif et == kBuffEffectTypeSpeedPercentage then
 				ExecuteSpeedPercentageBuff(eSide, bPos)
			end
		
		elseif tn == 4 then --4.敌方全体
			local eSide = OppositeSide(side)
			for i = 0, 4 do	
				RegisterNewBuff(eSide, i, bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, i)
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, i)
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, i)
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, i)
				end
			end
		elseif tn == 41 then --41.敌方随机一名
            local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 1)
			for i = 1, #(t) do	
				RegisterNewBuff(eSide, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, t[i])
				end
			end
		elseif tn == 42 then --42.敌方随机两名
            local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 2)
			for i = 1, #(t) do	
				RegisterNewBuff(eSide, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, t[i])
				end
			end
		elseif tn == 43 then --43.敌方随机三名
            local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 3)
			for i = 1, #(t) do	
				RegisterNewBuff(eSide, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, t[i])
				end
			end
		elseif tn == 44 then --44.敌方随机四名
            local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 4)
			for i = 1, #(t) do	
				RegisterNewBuff(eSide, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, t[i])
				end
			end
		elseif tn == 45 then --45.敌方随机五名
            local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 5)
			for i = 1, #(t) do	
				RegisterNewBuff(eSide, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(eSide, t[i])
				end
			end
		elseif tn == 51 then --51.我方随机一名
			--XCLOG("OK IN AddBuff .. one .. ourTeam")
			local t = AutoSelectPos(side, 1)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		elseif tn == 52 then --52.我方随机两名
			--XCLOG("OK IN AddBuff .. two .. ourTeam")
            local t = AutoSelectPos(side, 2)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		elseif tn == 53 then --53.我方随机三名
			--XCLOG("OK IN AddBuff .. three .. ourTeam")
            local t = AutoSelectPos(side, 3)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		elseif tn == 54 then --54.我方随机四名
			--XCLOG("OK IN AddBuff .. four .. ourTeam")
            local t = AutoSelectPos(side, 4)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		elseif tn == 55 then --55.我方随机五名
			--XCLOG("OK IN AddBuff .. five .. ourTeam")
            local t = AutoSelectPos(side, 5)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		elseif tn == 56 then --56.我方随机六名
			--XCLOG("OK IN AddBuff .. six .. ourTeam")
            local t = AutoSelectPos(side, 6)
			for i = 1, #(t) do	
				RegisterNewBuff(side, t[i], bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, t[i])
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, t[i])
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, t[i])
				elseif et == kBuffEffectTypeSpeedPercentage then
 					ExecuteSpeedPercentageBuff(side, t[i])
				end
			end
		end	
		--if et == kBuffEffectTypeRestoreHP then
--			ExecuteRestoreHPBuff()
--		end
	elseif buffType == 3 then -- abnormal status
		local et 	= TmpBuffInfo.effectType
		local r 	= TmpBuffInfo.rounds
		local icon	= TmpBuffInfo.icon
		if tn == 1 then --1.施法单位			
			AddAbnormalStatus(side, aPos, et, r, icon)
		
		elseif tn == 2 then	--2.己方全体
			for i = 0, 4 do
				AddAbnormalStatus(side, i, et, r, icon)
			end
		
		elseif tn == 3 then	--3.效果目标
			local eSide = OppositeSide(side)
			AddAbnormalStatus(eSide, bPos, et, r, icon)
		
		elseif tn == 4 then --4.敌方全体
			local eSide = OppositeSide(side)
			for i = 0, 4 do	
				AddAbnormalStatus(eSide, i, et, r, icon)
			end
		elseif tn == 41 then -- 敌方随机1名
			local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 1)
			for i = 1, #(t) do	
				AddAbnormalStatus(eSide, t[i], et, r, icon)
			end
		elseif tn == 42 then -- 敌方随机2名
			local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 2)
			for i = 1, #(t) do	
				AddAbnormalStatus(eSide, t[i], et, r, icon)
			end
		elseif tn == 43 then -- 敌方随机3名
			local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 3)
			for i = 1, #(t) do	
				AddAbnormalStatus(eSide, t[i], et, r, icon)
			end
		elseif tn == 44 then -- 敌方随机4名
			local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 4)
			for i = 1, #(t) do	
				AddAbnormalStatus(eSide, t[i], et, r, icon)
			end
		elseif tn == 45 then -- 敌方随机5名
			local eSide = OppositeSide(side)
			local t = AutoSelectPos(eSide, 5)
			for i = 1, #(t) do	
				AddAbnormalStatus(eSide, t[i], et, r, icon)
			end
		end	
	end
end


function OppositeSide(Side)
	if Side == kSideOurSide then
		return kSideEnemySide
	end
	return kSideOurSide
end

function OnEventPlayOurSingleParticleFX(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local bPos 	= is:readByte()
	local FXID  = is:readUTF8()
	
	if aPos == 5 or bPos == 5 then
		return
	end
	
	if side == kSideOurSide then
		local t = OurTeam[aPos].RoleView.RandomTargets
		if t ~= nil and #t > 0 and OurTeam[aPos].isBurstAttack == true then
			for i=1, #t do
				----XCLOG("OnEventPlayOurSingleParticleFX..ourside.." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
				PlayOurDamageParticleFX(aPos, t[i], FXID)	
			end
		else
			PlayOurDamageParticleFX(aPos, bPos, FXID)	
		end
	else
		----XCLOG("OnEventPlayOurSingleParticleFX..enemyside......1" .. aPos .. "..bPos.." .. bPos ..  "...FXID...." .. FXID)
		local t = BattleInfo[0].EnemyInfo[aPos].RoleView.RandomTargets
		----XCLOG("OnEventPlaySingleDamageParticleFX....2")
		if t ~= nil and #t > 0 and BattleInfo[0].EnemyInfo[aPos].isBurstAttack == true then
			for i=1, #t do
				----XCLOG("OnEventPlaySingleDamageParticleFX3...." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
				PlayEnemyDamageParticleFX(aPos, t[i], FXID)	
			end
		else
			PlayEnemyDamageParticleFX(aPos, bPos, FXID)
		end
	end
end

function OnEventPlayOurParticleFX(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local FXID  = is:readUTF8()
	
	if aPos == 5 then
		return
	end
	
	if side == kSideOurSide then
		PlayTatalOurDamageParticleFX(aPos, FXID)
	else
		PlayTatalEnemyDamageParticleFX(aPos, FXID)
	end
end

function OnEventDamageHappened(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local bPos 	= is:readByte()
--	--XCLOG("OK IN OnEventDamageHappened .. side:" .. side .. " aPos:" .. aPos .. " bPos:" .. bPos)
	if aPos == 5 or bPos == 5 then
		return
	end

	local aObj  = nil
	if side == kSideOurSide then
		aObj = OurTeam[aPos]
    else
    	aObj = BattleInfo[0].EnemyInfo[aPos]
    end
    if aObj.CurrentTargetNum == 6 then
    	for i = 0, 4 do
			TriggerDamage(side, aPos, i)
		end
	elseif aObj.CurrentTargetNum == 1 then
		TriggerDamage(side, aPos, bPos)
	else
		if side == kSideOurSide then
			local t = OurTeam[aPos].RoleView.RandomTargets
			for i = 1, #(t) do
		 		TriggerDamage(side, aPos, t[i])
			end		
		else
			local t = BattleInfo[0].EnemyInfo[aPos].RoleView.RandomTargets
			for i = 1, #(t) do	
		 		TriggerDamage(side, aPos, t[i])
			end		
		end
	end
	-- if bPos == 6 then
	-- 	for i = 0, 4 do
	-- 		TriggerDamage(side, aPos, i)
	-- 	end
	-- else	
	-- 	TriggerDamage(side, aPos, bPos)
	-- end
end

function TriggerDamage(side, aPos, bPos)
	local AdditionalFactor = 1.0
	local isSpark 		= false
	local isCritical 	= false
	
	--XCLOG("OK IN TriggerDamage side:" .. side .. " aPos:" .. aPos .. " bPos:" .. bPos)
	if side == kSideOurSide then
		local aObj = OurTeam[aPos]
		local bObj = BattleInfo[0].EnemyInfo[bPos]
		if aObj == nil or bObj == nil or bObj.BeingShown == false then
			return
		end
	
	
		local hit = aObj.HitRate + (GetBuffInfo(kBuffEffectTypeHit, kSideOurSide, aPos) / 1000)
		local miss = bObj.SideStepRate + (GetBuffInfo(kBuffEffectTypeMiss, kSideEnemySide, bPos) / 1000)
		--XCLOG("OK IN TriggerDamage  hit:" .. hit .. " miss:" .. miss)
		local hr = hit - miss	
		local dice = randNum(100)
		if dice >= hr * 100 then
			ShowMiss(kSideEnemySide, bPos)
			return
		end
	
		RegisterAttack(kSideEnemySide, aPos, bPos)
		if CheckJointAttack(kSideEnemySide, aPos, bPos) == true then
			AdditionalFactor = AdditionalFactor * 1.5
			ShowSpark(kSideEnemySide, bPos)
			--XCLOG("OK IN TriggerDamage +++++++++++  我们合力一击！！！！" .. AdditionalFactor)
			isSpark = true
		end


		local CriticalRate = OurTeam[aPos].CriticalRate
		local ac = BattleInfo[0].EnemyInfo[bPos].AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, kSideEnemySide, bPos) / 1000)
		CriticalRate = CriticalRate - ac
		
		local CriticalRateBuff = GetBuffInfo(kBuffEffectTypeCritRate, side, aPos)
		if CriticalRateBuff ~= nil then
			CriticalRate = CriticalRate + CriticalRateBuff * 10
		end
		local critical_rand = randNum(10000)
		if critical_rand < CriticalRate then
			--XCLOG("OK IN TriggerDamage +++++++++++  我们暴击！！！！")
			  --XCLOG("OK IN OnEventDamageHappened +++++++++++  我们暴击  TEST critical_rand:" .. critical_rand .. " CriticalRate:" .. OurTeam[aPos].CriticalRate)
			ShowCritical(kSideEnemySide, bPos)
			isCritical 	= true
		end

		if HasAbnormalStatus(kSideEnemySide, bPos, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(kSideEnemySide, bPos, kAbnormalStatusTypeSLEEP) > 0 then
			RemoveAbnormalStatusByType(kSideEnemySide, bPos, kAbnormalStatusTypeSLEEP)
		end

		ShowEnemyDamage(aPos, bPos, isCritical, isSpark)
	else
		local aObj = BattleInfo[0].EnemyInfo[aPos]
		local bObj = OurTeam[bPos]
		if aObj == nil or bObj == nil or bObj.BeingShown == false then
			return
		end
	
		local hit = aObj.HitRate + (GetBuffInfo(kBuffEffectTypeHit, kSideEnemySide, aPos) / 1000)
		local miss = bObj.SideStepRate + (GetBuffInfo(kBuffEffectTypeMiss, kSideOurSide, bPos) / 1000)
		--XCLOG("OK IN TriggerDamage  hit:" .. hit .. " miss:" .. miss)
		local hr = hit - miss
		local dice = randNum(100)
		if dice >= hr * 100 then
			ShowMiss(kSideOurSide, bPos)
			return
		end
	
		RegisterAttack(kSideOurSide, aPos, bPos)
		if CheckJointAttack(kSideOurSide, aPos, bPos) == true then
			AdditionalFactor = AdditionalFactor * 1.5
			ShowSpark(kSideOurSide, bPos)
			--XCLOG("OK IN TriggerDamage +++++++++++  敌人合力一击！！！！" .. AdditionalFactor)
			isSpark = true
		end
		
		local CriticalRate = BattleInfo[0].EnemyInfo[aPos].CriticalRate
		local ac = OurTeam[bPos].AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, kSideOurSide, bPos) / 1000)
		CriticalRate = CriticalRate - ac
		
		local CriticalRateBuff = GetBuffInfo(kBuffEffectTypeCritRate, side, aPos)
		if CriticalRateBuff ~= nil then
			CriticalRate = CriticalRate + CriticalRateBuff * 10
		end
		local critical_rand = randNum(10000)
		if critical_rand < CriticalRate then
			--XCLOG("OK IN TriggerDamage +++++++++++  敌人暴击！！！！")
				--XCLOG("OK IN OnEventDamageHappened +++++++++++  敌人暴击  TEST critical_rand:" .. critical_rand .. " CriticalRate:" .. BattleInfo[0].EnemyInfo[aPos].CriticalRate)
			ShowCritical(kSideOurSide, bPos)
			isCritical 	= true
		end
		
		if HasAbnormalStatus(kSideOurSide, bPos, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(kSideOurSide, bPos, kAbnormalStatusTypeSLEEP) > 0 then
			RemoveAbnormalStatusByType(kSideOurSide, bPos, kAbnormalStatusTypeSLEEP)
		end
		ShowOurDamage(aPos, bPos, isCritical, isSpark)
	end
end

function ShowCritical(side, pos)
	--XCLOG("OK IN ShowCritical .. SIDE:" .. side .. " pos:" .. pos)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	if obj == nil or obj.BeingShown == false then
		return
	end
	local X, Y 		= StandPointToXY(side, pos)
    X				= X + randNum(30) -  15
    Y				= Y - obj.RoleView.FootPosY + randNum(30)
    
    GetASpecialAttackShowViewAndPlay("Z-baoji", X, Y)
end

function ShowSpark(side, pos)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	if obj == nil or obj.BeingShown == false then
		return
	end
	local X, Y 		= StandPointToXY(side, pos)
    X				= X + randNum(30) -  15
    Y				= Y - obj.RoleView.FootPosY + randNum(30) - 25
    
    GetASpecialAttackShowViewAndPlay("Z-heliyiji", X, Y)
end

function OnEventPlayDamageParticleFX(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local FXID  = is:readUTF8()
	if side == kSideOurSide then
		PlayTatalEnemyDamageParticleFX(aPos, FXID)
	else
		PlayTatalOurDamageParticleFX(aPos, FXID)
	end
end

function OnEventPlaySingleDamageParticleFX(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local bPos 	= is:readByte()
	local FXID  = is:readUTF8()
	if side == kSideOurSide then
		local t = OurTeam[aPos].RoleView.RandomTargets
		if t ~= nil and #t > 0 and OurTeam[aPos].isBurstAttack == true then
			for i=1, #t do
				----XCLOG("OnEventPlaySingleDamageParticleFX..ourside.." .. aPos .. "..bPos.." .. bPos .. "...FXID...." .. FXID)
				PlayEnemyDamageParticleFX(aPos, t[i], FXID)	
			end
		else
			PlayEnemyDamageParticleFX(aPos, bPos, FXID)	
		end
	else
		----XCLOG("OnEventPlaySingleDamageParticleFX..enemyside......1" .. aPos .. "..bPos.." .. bPos ..  "...FXID...." .. FXID)
		local t = BattleInfo[0].EnemyInfo[aPos].RoleView.RandomTargets
		----XCLOG("OnEventPlaySingleDamageParticleFX....2")
		if t ~= nil and #t > 0 and BattleInfo[0].EnemyInfo[aPos].isBurstAttack == true then
			for i=1, #t do
				----XCLOG("wpomdfseshosdufasidf...." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
				PlayOurDamageParticleFX(aPos, t[i], FXID)	
			end
		else
			PlayOurDamageParticleFX(aPos, bPos, FXID)
		end
	end
end

function OnEventBodyShake(is)
	local side	= is:readByte()
	local aPos 	= is:readByte()
	local bPos 	= is:readByte()
	if side == kSideOurSide then
		PlayEnemyBodyShake(aPos, bPos)
	else
		PlayOurBodyShake(aPos, bPos)
	end
end



-- *************************************************
-- Count Down System Functions
-- *************************************************
CountDownCounter 	= 200
CountDownTimer 		= nil
CountDownFinishedFlag = false
CountDownSpeedUpFlag = false
CountDownTimerCross = nil
function CountDownInitialization()
	CountDownTimerCross = RegistTimerEvent(0.1, CountDownTimerFunctionOfCross, nil)
	CountDownTimer = RegistTimerEvent(2, CountDownTimerFunction, nil)
end

function CountDownReset()
	local str = NormalNumberCharImgFilePath .. "9.png"
	MainFrame_VSFieldFrame_CountDown_1:setImage(str)
	MainFrame_VSFieldFrame_CountDown_2:setImage(str)
	MainFrame_VSFieldFrame_CountDown_3:setImage(str)
	ResetSpeedUpBtn()
	CountDownSpeedUpFlag = false
end
currTime = nil
function CountDownTimerFunctionOfCross()
	if currTime == nil then
		currTime = DataCenterGetServerTime()
	else
		local NewTime = DataCenterGetServerTime()
		if NewTime -  currTime >= 1 then
			currTime = NewTime
		else
			return
		end
	end
	--XCLOG("OK IN CountDownTimerFunction... CountDownCounter："..CountDownCounter)
	CountDownCounter = CountDownCounter - 1
	
	if CountDownSpeedUpFlag == false and CountDownCounter < 199 then
		CountDownSpeedUpFlag = true
		ShowSpeedUpBtn()
	end
	if CountDownCounter > 99 then
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/100) .. ".png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/10%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = NormalNumberCharImgFilePath .. int(CountDownCounter%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
	
	elseif CountDownCounter > 9 then
		local str = NormalNumberCharImgFilePath .. "0.png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = NormalNumberCharImgFilePath .. int(CountDownCounter%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
		
	elseif CountDownCounter > 0 then
		local str = RedNumberCharImgFilePath .. "0.png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = RedNumberCharImgFilePath .. tostring(CountDownCounter) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
		PlayCountDownAlert()
	else
		DisableTimer(CountDownTimer)
		MainFrame_VSFieldFrame_CountDown_1:setImage(NormalNumberCharImgFilePath .. "0.png")
		MainFrame_VSFieldFrame_CountDown_2:setImage(NormalNumberCharImgFilePath .. "0.png")
		MainFrame_VSFieldFrame_CountDown_3:setImage(NormalNumberCharImgFilePath .. "0.png")
		CountDownFinished()
	end
end
function CountDownTimerFunction()
	--XCLOG("OK IN CountDownTimerFunction... CountDownCounter："..CountDownCounter)
	CountDownCounter = CountDownCounter - 1
	
	if CountDownSpeedUpFlag == false and CountDownCounter < 199 then
		CountDownSpeedUpFlag = true
		ShowSpeedUpBtn()
	end
	if CountDownCounter > 99 then
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/100) .. ".png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/10%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = NormalNumberCharImgFilePath .. int(CountDownCounter%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
	
	elseif CountDownCounter > 9 then
		local str = NormalNumberCharImgFilePath .. "0.png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		local str = NormalNumberCharImgFilePath .. int(CountDownCounter/10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = NormalNumberCharImgFilePath .. int(CountDownCounter%10) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
		
	elseif CountDownCounter > 0 then
		local str = RedNumberCharImgFilePath .. "0.png"
		MainFrame_VSFieldFrame_CountDown_1:setImage(str)
		MainFrame_VSFieldFrame_CountDown_2:setImage(str)
		str = RedNumberCharImgFilePath .. tostring(CountDownCounter) .. ".png"
		MainFrame_VSFieldFrame_CountDown_3:setImage(str)
		PlayCountDownAlert()
	else
		DisableTimer(CountDownTimer)
		MainFrame_VSFieldFrame_CountDown_1:setImage(NormalNumberCharImgFilePath .. "0.png")
		MainFrame_VSFieldFrame_CountDown_2:setImage(NormalNumberCharImgFilePath .. "0.png")
		MainFrame_VSFieldFrame_CountDown_3:setImage(NormalNumberCharImgFilePath .. "0.png")
		CountDownFinished()
	end
end

function StartCountDown()
	CountDownFinishedFlag = false
	MainFrame_VSFieldFrame_CountDown_1:setImage(NormalNumberCharImgFilePath .. "9.png")
	MainFrame_VSFieldFrame_CountDown_2:setImage(NormalNumberCharImgFilePath .. "9.png")
	MainFrame_VSFieldFrame_CountDown_3:setImage(NormalNumberCharImgFilePath .. "9.png")
	if IsCrossServerPKPVP == true then
		CountDownCounter = 200
		EnableTimer(CountDownTimerCross)
	else
		CountDownCounter = 99
		EnableTimer(CountDownTimer)
	end
	
end

function StopCountDown()
	SetBattleSpeed1X()
	DisableTimer(CountDownTimer)
	DisableTimer(CountDownTimerCross)
	
end

function PlayCountDownAlert()

end

function CountDownFinished()
	CountDownFinishedFlag = true
end

function IsCountDownFinished()
	return CountDownFinishedFlag
end

-- *************************************************
-- Action Order Functions
-- *************************************************
local AOASlot = nil
local AOASlotCapacity = 10
local AOASlotSize = 0
local AOANextSlotPointer = 1


function ActionOrderArbitrationInitialization()
	AOASlot = {}
end

function AOARegisterAction(side, position)
	AOASlotSize = AOASlotSize + 1
	AOASlot[AOASlotSize] = {}
	AOASlot[AOASlotSize].Speed 	= 0
	AOASlot[AOASlotSize].Side	= side
	AOASlot[AOASlotSize].Pos	= position
end

function AOAClearSlot()
	AOASlot = nil
	AOASlot = {}
	AOASlotSize = 0
end

function AOASlotCompareGreaterThan(a, b)
	if a.Speed > b.Speed then
		return true
	else
		return false
	end
end

function AOASlotSortBySpeed()
	--XCLOG("OK IN AOASlotSortBySpeed ...")
	local side
	local pos
	local obj
	for i = 1, AOASlotSize do
		side 	= AOASlot[i].Side
		pos		= AOASlot[i].Pos
		if side == kSideOurSide then
			AOASlot[i].Speed = OurTeam[pos].Speed
		else
			AOASlot[i].Speed = BattleInfo[0].EnemyInfo[pos].Speed
		end
	end
	table.sort(AOASlot, AOASlotCompareGreaterThan)
	if GetAOASlotByBattlePoint() == true then
		AOASlotMakeBattlePointSidePrior()
	else
		AOASlotMakeOurSidePrior()
	end
	for i = 1, AOASlotSize do
		--XCLOG("OK IN AOASlotSortBySpeed  SORTED I:" .. i .. " side:" .. AOASlot[i].Side .. " pos:" .. AOASlot[i].Pos)
	end
	
	AOANextSlotPointer = 1
end

function AOASlotSortBySpeedForTheLeft()
	--XCLOG("OK IN AOASlotSortBySpeedForTheLeft ...")
	local NewTable2 = {}
	local s, p
	for i = 1, AOANextSlotPointer - 1 do
		s = AOASlot[i].Side
		p = AOASlot[i].Pos
		if s == kSideOurSide then
			AOASlot[i].Speed = OurTeam[p].Speed
		else
			AOASlot[i].Speed = BattleInfo[0].EnemyInfo[p].Speed
		end
	end
	
	local c = 1
	for i = AOANextSlotPointer, AOASlotSize do
		NewTable2[c] = AOASlot[i]
		s = NewTable2[c].Side
		p = NewTable2[c].Pos
		if s == kSideOurSide then
			NewTable2[c].Speed = OurTeam[p].Speed
		else
			NewTable2[c].Speed = BattleInfo[0].EnemyInfo[p].Speed
		end
		c = c + 1
	end
	table.sort(NewTable2, AOASlotCompareGreaterThan)
	if GetAOASlotByBattlePoint() == true then
		AOASlotMakeBattlePointSidePrior2(NewTable2)
	end
	local c1 = AOANextSlotPointer
	for i = 1, c - 1 do
		AOASlot[c1] = NewTable2[i]
		c1 = c1 + 1
	end 
	for i = 1, AOASlotSize do
		--XCLOG("OK IN AOASlotSortBySpeedForTheLeft  SORTED I:" .. i .. " side:" .. AOASlot[i].Side .. " pos:" .. AOASlot[i].Pos)
	end
	
end
function AOASlotMakeOurSidePrior()
	local s = #(AOASlot) - 1 
	local m = s
	local a = nil
	local b = nil
	local t = nil
	for i=1,m do
		a = AOASlot[i]
		b = AOASlot[i + 1]
		if a.Speed == b.Speed then
			if b.Side == kSideOurSide and a.Side == kSideEnemySide then
				t 				= a
				AOASlot[i] 		= b
				AOASlot[i + 1] 	= t
			end
		end
	end
end
function AOASlotMakeBattlePointSidePrior()
	local s = #(AOASlot)
	local m = s
	local a = nil
	local b = nil
	local t = nil

	local selfFightingNum = 0
	local selfFightingNumStr = GetUserFightingNum()
	if selfFightingNumStr ~= nil then
		selfFightingNum = json4lua_decode(selfFightingNumStr)
	end
	if RivalFightingNum == nil then
		RivalFightingNum = 0
	end
	--XCLOG("OK SHOW TABLE AOASLOT Start >>>> ".. json4lua_encode(AOASlot))
	for j = 1, m do
		local sortend = true
		for i=1,m-j do
			a = AOASlot[i]
			b = AOASlot[i + 1]
			if math.floor(a.Speed) < math.floor(b.Speed) then
				t 				= a
				AOASlot[i] 		= b
				AOASlot[i + 1] 	= t
			elseif math.floor(a.Speed) == math.floor(b.Speed) then
				if a.Side ~= b.Side then
					if a.Side == kSideOurSide then
						if RivalFightingNum >= selfFightingNum then
							t 				= a
							AOASlot[i] 		= b
							AOASlot[i + 1] 	= t
							sortend = false
						end
					else
						if RivalFightingNum < selfFightingNum then
							t 				= a
							AOASlot[i] 		= b
							AOASlot[i + 1] 	= t
							sortend = false
						end
					end
				else
					if b.Pos < a.Pos then
						t 				= a
						AOASlot[i] 		= b
						AOASlot[i + 1] 	= t
						sortend = false
					end
				end
			end
		end
	end
		
	--XCLOG("OK SHOW TABLE AOASLOT End >>>> ".. json4lua_encode(AOASlot))
end

function AOASlotMakeBattlePointSidePrior2(sortTabel)
	local s = #(sortTabel)
	local m = s
	local a = nil
	local b = nil
	local t = nil

	local selfFightingNum = 0
	local selfFightingNumStr = GetUserFightingNum()
	if selfFightingNumStr ~= nil then
		selfFightingNum = json4lua_decode(selfFightingNumStr)
	end
	if RivalFightingNum == nil then
		RivalFightingNum = 0
	end
	--XCLOG("OK SHOW TABLE sortTabel Start >>>> ".. json4lua_encode(sortTabel))
	for j = 1, m do
		local sortend = true
		for i=1,m-j do
			a = sortTabel[i]
			b = sortTabel[i + 1]
			if math.floor(a.Speed) < math.floor(b.Speed) then
				t 				= a
				sortTabel[i] 		= b
				sortTabel[i + 1] 	= t
			elseif math.floor(a.Speed) == math.floor(b.Speed) then
				if a.Side ~= b.Side then
					if a.Side == kSideOurSide then
						if RivalFightingNum >= selfFightingNum then
							t 				= a
							sortTabel[i] 		= b
							sortTabel[i + 1] 	= t
							sortend = false
						end
					else
						if RivalFightingNum < selfFightingNum then
							t 				= a
							sortTabel[i] 		= b
							sortTabel[i + 1] 	= t
							sortend = false
						end
					end
				else
					if b.Pos < a.Pos then
						t 				= a
						sortTabel[i] 		= b
						sortTabel[i + 1] 	= t
						sortend = false
					end
				end
			end
		end
	end
		
	--XCLOG("OK SHOW TABLE sortTabel End >>>> ".. json4lua_encode(sortTabel))
end

function AOAGetNextSlot()
	if AOASlot[AOANextSlotPointer] ~= nil then
		local side 	= AOASlot[AOANextSlotPointer].Side
		local pos 	= AOASlot[AOANextSlotPointer].Pos
		AOANextSlotPointer = AOANextSlotPointer + 1
		return side, pos
	else
		return nil, nil
	end
end

function AOAPeepNextSlot()
	if AOASlot[AOANextSlotPointer] ~= nil then
		local side 	= AOASlot[AOANextSlotPointer].Side
		local pos 	= AOASlot[AOANextSlotPointer].Pos
		return side, pos
	else
		return nil, nil
	end
end


-- *************************************************
-- Round Manager Functions
-- *************************************************
kRoundStateNone 			= 0
kRoundStateOurTurn 			= 1
kRoundStateEnemyTurn 		= 2
kRoundStateCollectDropItem1	= 3
kRoundStateCollectDropItem2	= 4

kRoundStateWin			= 3
kRoundStateLose			= 4

RoundCounter = 0
OurTeamActionCount 		= 0
EnemyTeamActionCount 	= 0
InProgressActionCount 	= 0
RoundState				= kRoundStateNone

RoundManagerTimer 		= nil

BattleTransitionIsFinished = true

function RoundInitialization()
	RoundManagerTimer = thisGroup:StoneTimerRegisterCallBack("RoundManagerTimerFunction", 0, true)
	RoundReset()
end

function RoundReset()
	RoundCounter 			= 0
	OurTeamActionCount 		= 0
	EnemyTeamActionCount 	= 0
	InProgressActionCount 	= 0
	AOAClearSlot()
	ResetPendingAttackTable()
	CountDownReset()
end

function StartRoundCircle()
	--XCLOG("OK IN StartRoundCircle ... ")
	UpdateBuffSystem()
	AOASlotSortBySpeed()
	UpdateAbnormalStatusSystem()
	StartCountDown()
	RoundState = kRoundStateNone
	StoneTimerEnableTimer(RoundManagerTimer)
end

function StopRoundCircle()
	StoneTimerDisableTimer(RoundManagerTimer)
end

function WinOrLose()
	if IsCountDownFinished() == false then
		--XCLOG("OK IN WinOrLose normal")
		local Num = CheckLivingEnemyNum()
		--XCLOG("OK IN WinOrLose normal  CheckLivingEnemyNum:" .. Num)
		if Num <= 0 then
			return kRoundStateWin
		else
			Num = CheckLivingOurTeamNum()
			--XCLOG("OK IN WinOrLose normal  CheckLivingOurTeamNum:" .. Num)
			if Num <= 0 then
				return kRoundStateLose
			end
		end
		return kRoundStateNone
	else
		--XCLOG("OK IN WinOrLose countdown finished")
		local EnemyTotalHP = 0
		local OurTotalHP = 0
		for Pos = 0, 4 do
			if OurTeam[Pos] ~= nil then
				OurTotalHP = OurTotalHP + OurTeam[Pos].HP
			end
			if BattleInfo[0].EnemyInfo[Pos] ~= nil then
				EnemyTotalHP = EnemyTotalHP + BattleInfo[0].EnemyInfo[Pos].HP
			end
		end	
		--XCLOG("OK IN WinOrLose countdown EnemyTotalHP:" .. EnemyTotalHP .. " OurTotalHP:" .. OurTotalHP)
		if OurTotalHP > EnemyTotalHP then
			return kRoundStateWin
		else
			return kRoundStateLose
		end
	end
end

-- *************************************************
-- Pending Attack Dealer Functions
-- *************************************************

PendingAttackTable = nil
PendingAttackTableLength 	= 0
PendingAttackTableSize 	= 0

function PendingAttackTableInit()
	PendingAttackTable = {}
	PendingAttackTableLength 	= 0
	PendingAttackTableSize 	= 0
end

function ResetPendingAttackTable()
	PendingAttackTable = nil
	PendingAttackTable = {}
	PendingAttackTableLength 	= 0
	PendingAttackTableSize 	= 0
end

function AddPendingAttack(Side, Pos, AttackType)
	PendingAttackTable[PendingAttackTableSize] = {}
	PendingAttackTable[PendingAttackTableSize].Side			= Side
	PendingAttackTable[PendingAttackTableSize].Pos 			= Pos
	PendingAttackTable[PendingAttackTableSize].AT			= AttackType
	PendingAttackTableSize 		= PendingAttackTableSize + 1
	PendingAttackTableLength 	= PendingAttackTableLength + 1
end

function GetPendingAttackTableSize()
	return PendingAttackTableSize
end

function PeepNextPendingAttack()
	local item = nil
	local obj = nil
	local Pos = 0
	for i = 0, PendingAttackTableLength - 1 do
		item = PendingAttackTable[i]
		if item ~= nil then
			Pos = item.Pos
			if item.Side == kSideOurSide then
				obj = OurTeam[Pos]
				if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
					return PendingAttackTable[i]
				else
					PendingAttackTable[i] = nil
					PendingAttackTableSize = PendingAttackTableSize - 1
				end
			elseif item.Side == kSideEnemySide then
				obj = BattleInfo[0].EnemyInfo[Pos]
				if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
					return PendingAttackTable[i]
				else
					PendingAttackTable[i] = nil
					PendingAttackTableSize = PendingAttackTableSize - 1
				end
			end
		end
	end
	return nil
end

function TriggerPendingAttack()
	for i = 0, PendingAttackTableLength - 1 do
		if PendingAttackTable[i] ~= nil then
			local obj = PendingAttackTable[i]
			if obj.Side == kSideOurSide then
				OurTeamStartAttack(obj.Pos, obj.AT)
			elseif obj.Side == kSideEnemySide then
				EnemyStartAttack(obj.Pos, obj.AT)
			end
			PendingAttackTable[i] = nil
			PendingAttackTableSize = PendingAttackTableSize - 1
			return
		end
	end
end

function EnemyStartAttack(pos, AttackType)
	--XCLOG("OK IN EnemyStartAttack pos : " .. pos .. " AT : " .. AttackType)
	local obj = BattleInfo[0].EnemyInfo[pos]
	obj.RoleView.RandomTargets = nil
	obj.RoleView.RandomTargets = {}
	local ev = nil
	if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSILENT) > 0 then			-- 沉默全部转换成普攻
		--XCLOG("OK IN EnemyStartAttack ... ALL ACTION TRANS TO NORMAL ATK COZ SILENT")
		AttackType = kActionIDAttack
	end
	if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
		local tn = nil
		if AttackType == kActionIDAttack then
			tn = obj.SkillInfo.targetNum
			--local ev = obj.SkillInfo.effectType
		elseif AttackType == kActionIDBurstAttack then
 			tn = obj.BigSkillInfo.targetNum
 			ev = obj.BigSkillInfo.effectType
 		end
		obj.CurrentTargetNum = tn
		local TargetPos = nil
		if tn ~= nil and tn > 10 and tn < 50 then
    		if tn == 41 then	
	 			--XCLOG("OK IN EnemyStartAttack .. one ..:")
				BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 1)	
			elseif tn == 42 then
				--XCLOG("OK IN EnemyStartAttack .. two ..:")
				BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 2)
			elseif tn == 43 then
				--XCLOG("OK IN EnemyStartAttack .. three ..:")
				BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 3)	
			elseif tn == 44 then
				--XCLOG("OK IN EnemyStartAttack .. four ..:")
				BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 4)
			elseif tn == 45 then
				--XCLOG("OK IN EnemyStartAttack .. five ..:")
				BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 5)
			end	
			TargetPos = AutoDecideOurTeamPos2(BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets)
			if TargetPos == nil then
	 			return
			end
		else
			if tn == 1 and ev == 3 then
				----XCLOG("EnemyStartAttack .. tn == 1")
				TargetPos = pos
			elseif tn == 1 and ev == 2 then
				TargetPos = pos
			else
				TargetPos = AutoDecideOurTeamPosByHatred()
				table.insert(BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets, TargetPos)
			end
			if TargetPos == nil then
	 			return
			end
		end

		if tn ~= nil and tn > 50 then
	    	BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = nil 
	    	BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = {}
	    	if tn == 51 then	
		 		----XCLOG("OK IN EnemyStartAttack .5. one ..:")
		 		if ev == 2 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 1)
				elseif ev == 5 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideEnemySide, 1)
				end
			elseif tn == 52 then
				----XCLOG("OK IN EnemyStartAttack .5. two ..:")
				if ev == 2 then
					----XCLOG("hhshddsdsfjd.ev == 2")
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 2)
				elseif ev == 5 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideEnemySide, 2)
				end	
				for i,v in pairs(BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets) do
					----XCLOG("OK IN EnemyStartAttack .5. ... ..:" .. v)
				end
			elseif tn == 53 then
				----XCLOG("OK IN EnemyStartAttack .5. three ..:")
				if ev == 2 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 3)
				elseif ev == 5 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideEnemySide, 3)
				end
			elseif tn == 54 then
				----XCLOG("OK IN EnemyStartAttack .5. four ..:")
				if ev == 2 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 4)
				elseif ev == 5 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideEnemySide, 4)
				end
			elseif tn == 55 then
				----XCLOG("OK IN EnemyStartAttack .5. five ..:")
				if ev == 2 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 5)
				elseif ev == 5 then
					BattleInfo[0].EnemyInfo[pos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideEnemySide, 5)
				end
			end	
		end
		-- local TargetPos = AutoDecideOurTeamPosByHatred()
		-- if TargetPos == nil then
		-- 	return
		-- end
		SetCmdBtnPressedState(kSideEnemySide, PosToCmdIndex(pos))
		InfoPanelShowAttacker(kSideEnemySide, pos)
		
		if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeDIZZY) > 0 then			-- 眩晕不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ DIZZY")
			return
		end
		if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeINVISIBLE) > 0 then		-- 隐身也不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ INVISIBLE")
			return
		end

		if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSLEEP) > 0 then		-- 睡眠也不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ INVISIBLE")
			return
		end
		-- if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSILENT) > 0 then			-- 沉默全部转换成普攻
		-- 	--XCLOG("OK IN EnemyStartAttack ... ALL ACTION TRANS TO NORMAL ATK COZ SILENT")
		-- 	AttackType = kActionIDAttack
		-- end
		if AttackType == kActionIDBurstAttack then
			if BattleSpeed == kBattleSpeed1X then
				ShowEnemyBurstAttackCutIn(obj.RoleView, TriggerOneEnemyAttack, pos, TargetPos)
			else
				TriggerOneEnemyAttack(kActionIDBurstAttack, pos, TargetPos)
			end
		elseif AttackType == kActionIDAttack then
			TriggerOneEnemyAttack(kActionIDAttack, pos, TargetPos)
		end
	end
end

function OurTeamStartAttack(pos, AttackType)
	--XCLOG("OK IN OurTeamStartAttack pos : " .. pos .. " AT : " .. AttackType)
	local obj = OurTeam[pos]
	obj.RoleView.RandomTargets = nil
	obj.RoleView.RandomTargets = {}
	local ev = nil
	if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSILENT) > 0 then			-- 沉默全部转换成普攻
		--XCLOG("OK IN EnemyStartAttack ... ALL ACTION TRANS TO NORMAL ATK COZ SILENT")
		AttackType = kActionIDAttack
	end
	if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
		local tn = nil	
		if AttackType == kActionIDAttack then
			tn = obj.SkillInfo.targetNum
		elseif AttackType == kActionIDBurstAttack then
 			tn = obj.BigSkillInfo.targetNum
 			ev = obj.BigSkillInfo.effectType
 		end	
		obj.CurrentTargetNum = tn
		local EPos = nil
		local BPos = pos
		if tn ~= nil and tn > 10 and tn < 50 then
    		if tn == 41 then
	 			--XCLOG("OK IN OurTeamStartAttack .. one ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 1)	
			elseif tn == 42 then
				--XCLOG("OK IN OurTeamStartAttack .. two ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 2)
			elseif tn == 43 then
				--XCLOG("OK IN OurTeamStartAttack .. three ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 3)	
			elseif tn == 44 then
				--XCLOG("OK IN OurTeamStartAttack .. four ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 4)
			elseif tn == 45 then
				--XCLOG("OK IN OurTeamStartAttack .. five ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 5)
			end	
			EPos = AutoDecideEnemyPos2(OurTeam[BPos].RoleView.RandomTargets)
			if EPos == nil then
	 			return
			end
		else
			if tn == 1 and ev == 3 then
				--table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
				EPos = BPos
			elseif tn == 1 and ev == 2 then
				--table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
				EPos = BPos
			else
				EPos = AutoDecideEnemyPosByHatred()
				table.insert(OurTeam[BPos].RoleView.RandomTargets, EPos)
			end
			if EPos == nil then
	 			return
			end
		end
		-- local EPos = AutoDecideEnemyPosByHatred()
		-- if EPos == nil then
		-- 	return
		-- end
		if tn ~= nil and tn > 50 then
	    	OurTeam[BPos].RoleView.RandomTargets = nil 
	    	OurTeam[BPos].RoleView.RandomTargets = {}
	    	if tn == 51 then	
		 		----XCLOG("OK IN OurTeamStartAttack .5. one ..:")
		 		if ev == 2 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideOurSide, 1)
				elseif ev == 5 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideOurSide, 1)
				end
			elseif tn == 52 then
				----XCLOG("OK IN OurTeamStartAttack .5. two ..:")
				if ev == 2 then
					----XCLOG("hhshdfjd.ev == 2")
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideOurSide, 2)
				elseif ev == 5 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideOurSide, 2)
				end	
				for i,v in pairs(OurTeam[BPos].RoleView.RandomTargets) do
					----XCLOG("OK IN OurTeamStartAttack .5. ... ..:" .. v)
				end
			elseif tn == 53 then
				----XCLOG("OK IN OurTeamStartAttack .5. three ..:")
				if ev == 2 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideOurSide, 3)
				elseif ev == 5 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideOurSide, 3)
				end
			elseif tn == 54 then
				----XCLOG("OK IN OurTeamStartAttack .5. four ..:")
				if ev == 2 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideOurSide, 4)
				elseif ev == 5 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideOurSide, 4)
				end
			elseif tn == 55 then
				----XCLOG("OK IN OurTeamStartAttack .5. five ..:")
				if ev == 2 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideOurSide, 5)
				elseif ev == 5 then
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullBPPos(kSideOurSide, 5)
				end
			end	
		end
		SetCmdBtnPressedState(kSideOurSide, PosToCmdIndex(pos))
		InfoPanelShowAttacker(kSideOurSide, pos)

		if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeDIZZY) > 0 then			-- 眩晕不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ DIZZY")
			return
		end
		if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeINVISIBLE) > 0 then		-- 隐身也不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ INVISIBLE")
			return
		end

		if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSLEEP) > 0 then		-- 睡眠也不再有动作
			--XCLOG("OK IN EnemyStartAttack ... ACTION FORBIDDEN COZ INVISIBLE")
			return
		end
		-- if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSILENT) > 0 then			-- 沉默全部转换成普攻
		-- 	--XCLOG("OK IN EnemyStartAttack ... ALL ACTION TRANS TO NORMAL ATK COZ SILENT")
		-- 	AttackType = kActionIDAttack
		-- end
		if AttackType == kActionIDBurstAttack then
			if BattleSpeed == kBattleSpeed1X then
				ShowOurBurstAttackCutIn(OurTeam[BPos].RoleView, StartOurAttack, BPos, EPos)
			else
				StartOurAttack(kActionIDBurstAttack, BPos, EPos)
			end
		elseif AttackType == kActionIDAttack then
			StartOurAttack(kActionIDAttack, BPos, EPos)
		end
	end
end


RoundManagerTimerFunctionCollectDropsFlag = false
function RoundManagerTimerFunction(ft)
	--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. ")
	if RoundManagerTimerFunctionCollectDropsFlag == true then 
		--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. RoundManagerTimerFunctionCollectDropsFlag == true ")
		if IsAttackDropAllCollect() == true and IsOurAttackDropAllCollect() == true then 
			--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. All Collected. ")
			ClearDropList()
			ClearOurDropList()
			UpdateBuffSystem()
			UpdateAbnormalStatusSystem()
			AOASlotSortBySpeed()
			ResetPendingAttackTable()
			ReEnableCommandButton()
		end
	else
		--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. RoundManagerTimerFunctionCollectDropsFlag == false InProgressActionCount:" .. InProgressActionCount)
		if GetPendingAttackTableSize() > 0 then
			--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. GetPendingAttackTableSize() :" .. GetPendingAttackTableSize())
			local obj = PeepNextPendingAttack()
			if obj ~= nil then			
				if obj.AT == kActionIDAttack then
					--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. Trigger kActionIDAttack obj.Side:" .. obj.Side .. " pos:" .. obj.Pos)
					TriggerPendingAttack()
				elseif obj.AT == kActionIDBurstAttack then			
					if OurBurstAttackCanBeTriggered() and EnemyBurstAttackCanBeTriggered() then
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. Trigger kActionIDBurstAttack obj.Side:" .. obj.Side .. " pos:" .. obj.Pos)
						TriggerPendingAttack()
					end 
				end
			end
		elseif InProgressActionCount <= 0 then
			--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. InProgressActionCount <= 0 ")
			if IsCountDownFinished() == false then
				local side, pos = AOAGetNextSlot()
				if side ~= nil then
					--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. side : " .. side .. " pos : " .. pos)
					if side == kSideOurSide then
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction OurTeam Attack pos:" .. pos)
						local obj = OurTeam[pos]
						local AttackType = kActionIDAttack
						if obj.BP == obj.MaxBP and obj.MaxBP > 0 then  -- 只要BP槽满 就发动必杀
							AttackType = kActionIDBurstAttack
						end
						AddPendingAttack(kSideOurSide, pos, AttackType)
						TriggerPendingAttack()
						--local side1, pos1 = AOAPeepNextSlot()
--						while side1 == side do
--							side1, pos1 = AOAGetNextSlot()
----							--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction SAME SIDE!!! side1:" .. side1 .. " pos1:" .. pos1)
--							obj = OurTeam[pos1]
--							AttackType = kActionIDAttack
--							if obj.BP == obj.MaxBP and obj.MaxBP > 0 then  -- 只要BP槽满 就发动必杀
--								AttackType = kActionIDBurstAttack
--							end
--							AddPendingAttack(kSideOurSide, pos1, AttackType)														
--							side1, pos1 = AOAPeepNextSlot()
--						end
					else
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction Enemy Attack pos:" .. pos)						
						local obj = BattleInfo[0].EnemyInfo[pos]
						local AttackType = kActionIDAttack
						if obj.BP == obj.MaxBP and obj.MaxBP > 0 then  -- 只要BP槽满 就发动必杀
							AttackType = kActionIDBurstAttack
						end
						AddPendingAttack(kSideEnemySide, pos, AttackType)
						TriggerPendingAttack()
						--local side1, pos1 = AOAPeepNextSlot()
--						while side1 == side do
--							side1, pos1 = AOAGetNextSlot()
----							--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction SAME SIDE!!! side1:" .. side1 .. " pos1:" .. pos1)
--							obj = BattleInfo[0].EnemyInfo[pos1]
--							AttackType = kActionIDAttack
--							if obj.BP == obj.MaxBP and obj.MaxBP > 0 then  -- 只要BP槽满 就发动必杀
--								AttackType = kActionIDBurstAttack
--							end
--							AddPendingAttack(kSideEnemySide, pos1, AttackType)							
--							side1, pos1 = AOAPeepNextSlot()
--						end
					end
				else
					--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. side == nil")
					if IsAttackDropAllCollect() == false or IsOurAttackDropAllCollect() == false then
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. CollectDrops 1")
						CollectDrops()
						CollectOurDrops()
						RoundManagerTimerFunctionCollectDropsFlag = true
					else
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. TEST FLAG 1 ...")
						if HasAnyAttackDrops() == false and HasAnyOurAttackDrops() == false then
							--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. TEST FLAG 1 ...  IT WORKS")
							RoundManagerTimerFunctionCollectDropsFlag = true
						end
					end
				end
			else
				if IsAttackDropAllCollect() == false or IsOurAttackDropAllCollect() == false then 
					--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. CollectDrops 2")
					CollectDrops()
					CollectOurDrops()
					RoundManagerTimerFunctionCollectDropsFlag = true
				else
					--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. TEST FLAG 2 ...")
					if HasAnyAttackDrops() == false and HasAnyOurAttackDrops() == false then
						--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. TEST FLAG 2 ...  IT WORKS")
						RoundManagerTimerFunctionCollectDropsFlag = true
					end
				end
			end
			local RoundRes = WinOrLose()
			if RoundRes == kRoundStateWin then
				--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. RoundRes == kRoundStateWin ")
				BattleWin()
			elseif RoundRes == kRoundStateLose then
				--XCLOG("OK IN ARENABATTLE RoundManagerTimerFunction .. RoundRes == kRoundStateLose ")
				BattleLose()
			end
		end
	end
end

function ReEnableCommandButton()
	for i = 0, 4 do
		local obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 then
			SetCmdBtnEnabledState(kSideOurSide, PosToCmdIndex(i))
		end
	end
	for i = 0, 4 do
		local obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.HP > 0 then
			SetCmdBtnEnabledState(kSideEnemySide, PosToCmdIndex(i))
		end
	end
end


function DecreaseOurTeamAction()
	OurTeamActionCount = OurTeamActionCount - 1
--	--XCLOG("OK IN DecreaseOurTeamAction ... OurTeamActionCount:" .. OurTeamActionCount)
end

function DecreaseEnemyTeamAction()
	EnemyTeamActionCount = EnemyTeamActionCount - 1
--	--XCLOG("OK IN DecreaseEnemyTeamAction ... EnemyTeamActionCount:" .. EnemyTeamActionCount)
end

function IncInProgressActionCount()
	InProgressActionCount = InProgressActionCount + 1
--	--XCLOG("OK IN IncInProgressActionCount ... InProgressActionCount:" .. InProgressActionCount)
end

function DecInProgressActionCount()
	InProgressActionCount = InProgressActionCount - 1
	--XCLOG("OK IN DecInProgressActionCount ... InProgressActionCount:" .. InProgressActionCount)
end

function CheckLivingOurTeamNum()
	local obj = nil
	local count = 0
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 then
			count = count + 1
		end
	end
	return count
end

function CheckLivingEnemyNum()
	local obj = nil
	local count = 0
	if BattleInfo[0] ~= nil then
		for i = 0, 4 do
			obj = BattleInfo[0].EnemyInfo[i]
			if obj ~= nil and obj.HP > 0 then
				count = count + 1
			end
		end
	end
	return count
end


-- *************************************************
-- Challenge Result Panel Functions
-- *************************************************

VSResultCurrentRank 	= 0
VSResultRepu			= 0
VSResultRepuNext		= 0
VSResultChallengeLeft 	= 0
VSResultRepuPlus		= 0

VSResultLeiTaiPointAdd  = 0
VSResultLeiTaiAchieve   = 0
VSResultLeiTaiExtrlPoint = 0
VSResultLeiTaiPoint     = 0
VSResultLeiTaiLeaveYXT  = 0
VSResultLeiTaiPointWinAdd = 0

VSResultMainFrame			= nil
VSResultBg1View 			= nil
VSResultWinView 			= nil
VSResultLoseView 			= nil
VSResultReputationDescFrame = nil
VSResultReputation1 		= nil
VSResultReputation2 		= nil
VSResultSummaryFrame 		= nil
VSResultSummaryRank 		= nil
VSResultSummaryRepu 		= nil
VSResultSummaryRepu2 		= nil
VSResultSummaryCountLeft 	= nil

VSResultBg1ViewOriginalX = 0
VSResultBg1ViewOriginalY = 0

VSResultWinViewOriginalX = 0
VSResultWinViewOriginalY = 0

VSResultLoseViewOriginalX = 0
VSResultLoseViewOriginalY = 0

VSResultReputationDescFrameOriginalX = 0
VSResultReputationDescFrameOriginalY = 0

VSResultReputation1OriginalX = 0

VSResultReputation2OriginalX = 0

kVSResultWin 	= 1
kVSResultLose 	= 0

VSResultWinOrLose = kVSResultLose

function ResultPanelInitialization()
	VSResultMainFrame			= MainFrame_VSResultFrame
    VSResultBg1View 			= MainFrame_VSResultFrame_Bg1
	VSResultWinView 			= MainFrame_VSResultFrame_Win
	VSResultLoseView 			= MainFrame_VSResultFrame_Lose
	VSResultReputationDescFrame = MainFrame_VSResultFrame_Reputation
	VSResultReputation1 		= MainFrame_VSResultFrame_Reputation_2
	VSResultReputation2 		= MainFrame_VSResultFrame_Reputation_2b_3
	VSResultSummaryFrame 		= MainFrame_VSResultFrame_Desc
    VSResultSummaryBg           = MainFrame_VSResultFrame_Desc_bg
	VSResultSummaryRank 		= MainFrame_VSResultFrame_Desc_rank
	VSResultSummaryRepu 		= MainFrame_VSResultFrame_Desc_repu
	VSResultSummaryRepu2 		= MainFrame_VSResultFrame_Desc_repu2
	VSResultSummaryCountLeft 	= MainFrame_VSResultFrame_Desc_countleft
	
	VSResultBg1ViewOriginalX 				= VSResultBg1View:getX()
	VSResultBg1ViewOriginalY 				= VSResultBg1View:getY()
	VSResultWinViewOriginalX 				= VSResultWinView:getX()
	VSResultWinViewOriginalY 				= VSResultWinView:getY()
	VSResultLoseViewOriginalX 				= VSResultLoseView:getX()
	VSResultLoseViewOriginalY 				= VSResultLoseView:getY()
	VSResultReputationDescFrameOriginalX 	= VSResultReputationDescFrame:getX()
	VSResultReputationDescFrameOriginalY 	= VSResultReputationDescFrame:getY()
	VSResultReputation1OriginalX 			= VSResultReputation1:getX()
	VSResultReputation2OriginalX 			= VSResultReputation2:getX()
	VSResultWinOrLose 						= kVSResultLose
end

function PrepareVSResultInfo(result)
	VSResultWinOrLose = result
	if IsDirectPVP == true  then
		ShowVSResultPanel()
	elseif IsLeiTaiPVP == true then
		SendLeiTaiResultInfo()
	elseif IsCrossServerPKPVP == true then
		SendCrossServerResultInfo()
	else
		SendVSResultInfo()
	end
end

function SendCrossServerResultInfo()
	--XCLOG("OK IN SendVSResultInfo .. VSResultWinOrLose:" .. VSResultWinOrLose)
	local requestJsonStr = "[\"Battle.endCrossArenaBattle\",[" .. ArenaRivalInfo.uid .. "," .. VSResultWinOrLose .. "]]"
	sendBackEndRequest(thisGroup, requestJsonStr, "SendCrossServerResultInfoCallBack", 0, true, false)
end

function SendVSResultInfo()
	--XCLOG("OK IN SendVSResultInfo .. VSResultWinOrLose:" .. VSResultWinOrLose)
	local requestJsonStr = "[\"Battle.endArenaBattle\",[" .. ArenaRivalInfo.uid .. "," .. VSResultWinOrLose .. "]]"
	sendBackEndRequest(thisGroup, requestJsonStr, "OnSendVSResultInfoCallBack", 0, true, false)
end

function SendLeiTaiResultInfo()
	--XCLOG("OK IN SendVSResultInfo .. VSResultWinOrLose:" .. VSResultWinOrLose)
	--XCLOG("OK IN SendVSResultInfo .. VSResultWinOrLose:" .. ArenaRivalInfo.taskID)
	--XCLOG("OK IN SendVSResultInfo .. VSResultWinOrLose:" .. ArenaRivalInfo.uid)
	local requestJsonStr = "[\"Operate.endLeitaiBattle2\",[".. ArenaRivalInfo.taskID .."," .. ArenaRivalInfo.uid .. "," .. VSResultWinOrLose .. "]]"
	sendBackEndRequest(thisGroup, requestJsonStr, "OnSendLeiTaiResultInfoCallBack", 0, true, false)
end

function SendCrossServerResultInfoCallBack(event, is)
	--XCLOG("OK IN OnSendVSResultInfoCallBack")
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt() 
		str = is:readUTF8()
		--XCLOG("OK IN SendCrossServerResultInfoCallBack ... UD:" .. ud .. " STR:" .. str)
	end
	--XCLOG("OK IN SendCrossServerResultInfoCallBack  ec:" .. ec)
	if (ec == 0) then
		local tmpTable = json4lua_decode(str)
		if tmpTable.flag ~= nil and tonumber(tmpTable.flag) == 1 then
			ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_CrossServerPKWindow&&NetworkError")..".", nil, nil, OnPressResultContinueBtn, nil, false)
		elseif tmpTable.flag ~= nil and tonumber(tmpTable.flag) == 2 then
			ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_CrossServerPKWindow&&NetworkError").."..", nil, nil, OnPressResultContinueBtn, nil, false)
		elseif tmpTable.flag ~= nil and tonumber(tmpTable.flag) == 3 then
			ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_CrossServerPKWindow&&CrossServerBattleTimeOut").."...", nil, nil, OnPressResultContinueBtn, nil, false)
		elseif tmpTable.flag ~= nil and tonumber(tmpTable.flag) == 4 then
			ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_CrossServerPKWindow&&NetworkError").."....", nil, nil, OnPressResultContinueBtn, nil, false)
		else
			VSResultCurrentRank 	= tmpTable.rank
        	ShowVSResultPanel()
		end
    elseif ec == -2 then
    	-- ShowMessage(MainFrame, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, SendVSResultInfo, nil, false)
	elseif ec == -3 then
    	-- ShowMessage(MainFrame, "mb", nil, "后台数据已经刷新。点按确定继续...", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendVSResultInfo, nil, false)
    else
		-- ShowMessage(MainFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
		ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, SendVSResultInfo, nil, false)
	end	
end

function DataCenterArenaReputation2LevelTmp(repu)
	--XCLOG("OK IN DataCenterArenaReputation2LevelTmp ... repu:" .. repu)
	local arenaTitleTableStr = DataCenterGetUserArchiveObjectString("arena_title")
	local arenaTitleTable = json4lua_decode(arenaTitleTableStr)
	for i = 1, 34 do
		if repu < arenaTitleTable[tostring(i)].requirePoint then
			return i - 1
		end
	end
	return 34
end

function OnSendVSResultInfoCallBack(event, is)
	--XCLOG("OK IN OnSendVSResultInfoCallBack")
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnSendVSResultInfoCallBack ... UD:" .. ud .. " STR:" .. str)
	end
	--XCLOG("OK IN OnSendVSResultInfoCallBack  ec:" .. ec)
	if (ec == 0) then

		local tmpTable = json4lua_decode(str)
        VSResultCurrentRank 	= tmpTable.rank
		VSResultRepu			= tmpTable.arenaPoint
		--XCLOG("OK IN OnSendVSResultInfoCallBack ... VSResultCurrentRank:" .. VSResultCurrentRank .. " VSResultRepu:" .. VSResultRepu)
		
		local currentArenaLevel = DataCenterArenaReputation2LevelTmp(VSResultRepu)
		local nextArenaLevel = currentArenaLevel + 1
		if nextArenaLevel > 34 then
			nextArenaLevel = 34
		end
		local NextTitleRepuStr 	= DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(nextArenaLevel) .. "&&requirePoint")
		--XCLOG("OK IN OnSendVSResultInfoCallBack  NextTitleRepuStr:" .. NextTitleRepuStr)
		local tmpValue = json4lua_decode(NextTitleRepuStr)
		VSResultRepuNext = int(tonumber(tmpValue) - VSResultRepu)
		if VSResultRepuNext < 0 then
			VSResultRepuNext = 0
		end
		--XCLOG("OK IN OnSendVSResultInfoCallBack ... VSResultRepuNext:" .. VSResultRepuNext)
		
		local vipLevel = DataCenterVipExp2Level(SelfInfo.PlayerInfo.vipPoint)
		--XCLOG("OK IN OnSendVSResultInfoCallBack ... vipLevel:" .. vipLevel)
		local ChallengeLeftStr = DataCenterGetUserArchiveObjectString("user_vip&&" .. tostring(vipLevel) .. "&&arenaCount")
		tmpValue = json4lua_decode(ChallengeLeftStr)
		VSResultChallengeLeft = int(tonumber(tmpValue) - tmpTable.arenaCount)
		if VSResultChallengeLeft < 0 then
			VSResultChallengeLeft = 0
		end
		--XCLOG("OK IN OnSendVSResultInfoCallBack ... ChallengeLeftStr:" .. tmpValue .. " arenaCount:" .. tmpTable.arenaCount)

        ShowVSResultPanel()
    elseif ec == -2 then
    	-- ShowMessage(MainFrame, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, SendVSResultInfo, nil, false)
	elseif ec == -3 then
    	-- ShowMessage(MainFrame, "mb", nil, "后台数据已经刷新。点按确定继续...", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendVSResultInfo, nil, false)
    else
		-- ShowMessage(MainFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
		ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, SendVSResultInfo, nil, false)
	end	
end

YingXiongTieItemID = 2021
function OnSendLeiTaiResultInfoCallBack( event , is )
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnSendLeiTaiResultInfoCallBack ... UD:" .. ud .. " STR:" .. str)
	end
	--XCLOG("OK IN OnSendLeiTaiResultInfoCallBack  ec:" .. ec)
	if (ec == 0) then
		
		--将返回信息传回擂台面板
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( str )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_SEND_LEITAI_DATA_TOVIEW, bis, "RingFightingWindow")

	    --擂台结算数据
	    local leiTaiTable = json4lua_decode(str)
	    VSResultLeiTaiPointAdd  = leiTaiTable.point
		VSResultLeiTaiAchieve   = leiTaiTable.winCount
		if leiTaiTable.extraPoint == nil then
			leiTaiTable.extraPoint = 0
		end
		VSResultLeiTaiExtraPoint = leiTaiTable.extraPoint
		VSResultLeiTaiPoint     = leiTaiTable.currPoint
		VSResultLeiTaiPointWinAdd = leiTaiTable.extraPoint2

		if VSResultLeiTaiExtraPoint == nil then
			VSResultLeiTaiExtraPoint = 0
		end

		if VSResultLeiTaiPoint == nil then
			VSResultLeiTaiPoint = 0
		end

		if VSResultLeiTaiPointWinAdd == nil then
			VSResultLeiTaiPointWinAdd = 0
		end

		--XCLOG("VSResultLeiTaiPointWinAdd ..... " .. tostring(VSResultLeiTaiPointWinAdd))

		local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
		local count = 0
		for k,v in pairs(userItem) do
			if v.itemId == YingXiongTieItemID then
				count = v.count
			end
		end
		VSResultLeiTaiLeaveYXT  = count

	    ShowVSResultPanel()

	elseif ec == -2 then
    	-- ShowMessage(MainFrame, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, SendVSResultInfo, nil, false)
	elseif ec == -3 then
    	-- ShowMessage(MainFrame, "mb", nil, "后台数据已经刷新。点按确定继续...", nil, nil, SendVSResultInfo, nil, false)
    	ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendVSResultInfo, nil, false)
    else
		-- ShowMessage(MainFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendVSResultInfo, nil, false)
		ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, SendVSResultInfo, nil, false)
	end	
end

function ShowVSResultPanel()
	--XCLOG("ShowVSResultPanel--------1")
	if VSResultWinOrLose == kVSResultWin then
		VSResultWinView:setHide(false)
		VSResultLoseView:setHide(true)
		VSResultWinView:setPosition(VSResultWinViewOriginalX, -VSResultWinView:getHeight())
		VSResultWinView:setPositionTrans(VSResultWinViewOriginalX, VSResultWinView:getY(), VSResultWinViewOriginalX, VSResultWinViewOriginalY,
		TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEOUT, 1.0, 0.3, "", "", "", 0)
		local str = DataCenterGetUserArchiveObjectString("global_setting&&arenaAttackWinPoint&&value")
		VSResultRepuPlus = json4lua_decode(str)		
	else
		--XCLOG("ShowVSResultPanel--------1")
		VSResultLoseView:setHide(false)
		VSResultWinView:setHide(true)
		VSResultLoseView:setPosition(VSResultLoseViewOriginalX, -VSResultLoseView:getHeight())
		VSResultLoseView:setPositionTrans(VSResultLoseViewOriginalX, VSResultLoseView:getY(), VSResultLoseViewOriginalX, VSResultLoseViewOriginalY,
		TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEOUT, 1.0, 0.3, "", "", "", 0)
		local str = DataCenterGetUserArchiveObjectString("global_setting&&arenaAttackLosePoint&&value")
		VSResultRepuPlus = json4lua_decode(str)
	end
	
	VSResultBg1View:setPosition(sw + 50, VSResultBg1ViewOriginalY)
	VSResultBg1View:setPositionTrans(VSResultBg1View:getX(), VSResultBg1ViewOriginalY, VSResultBg1ViewOriginalX, VSResultBg1ViewOriginalY, 
		TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)

	if IsDirectPVP == true then
		VSResultReputationDescFrame:setHide(true)
		VSResultSummaryFrame:setHide(true)
	elseif IsLeiTaiPVP == true then
		VSResultReputationDescFrame:setHide(true)
		VSResultSummaryFrame:setHide(false)
		VSResultSummaryBg:setImage("png/arena/BattleEndText4.png")

		endBattleInfo1 = VSResultLeiTaiPointAdd
		if VSResultLeiTaiExtraPoint > 0 then
			endBattleInfo1 = endBattleInfo1.. "  " ..GetMultiLang2("ml_RingFightingWindow&&shengLiEWaiJia",2,VSResultLeiTaiAchieve,VSResultLeiTaiExtraPoint)
		end

		if VSResultLeiTaiPointWinAdd > 0 then
			endBattleInfo1 = endBattleInfo1.. "  " ..GetMultiLang2("ml_RingFightingWindow&&shengLiEWaiJia2",1,VSResultLeiTaiPointWinAdd)
		end
		--XCLOG("endBattleInfo1 .... " .. endBattleInfo1)
		endBattleInfo2 = VSResultLeiTaiPoint
		local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
		local count = 0
		for k,v in pairs(userItem) do
			if v.itemId == 2021 then
				count = v.count
			end
		end
		endBattleInfo3 = count
	elseif IsCrossServerPKPVP == true then
		VSResultReputationDescFrame:setHide(true)
		VSResultSummaryFrame:setHide(false)
		VSResultSummaryBg:setImage("png/arena/BattleEndText5.png")

		endBattleInfo1 = tostring(VSResultCurrentRank)		
		
		endBattleInfo2 = 0

		endBattleInfo3 = 0
	else
		VSResultReputationDescFrame:setHide(false)
		VSResultSummaryFrame:setHide(false)
		VSResultSummaryBg:setImage("png/arena/BattleEndText1.png")

		endBattleInfo1 = tostring(VSResultCurrentRank)		
		local currentRepuPer10Min = ArenaRankToRepuPoint(tonumber(VSResultCurrentRank))
		endBattleInfo2 = tostring(currentRepuPer10Min * 6)

		endBattleInfo3 = tostring(VSResultChallengeLeft)
	end

	VSResultReputationDescFrame:setPosition(sw + 50, VSResultReputationDescFrameOriginalY)
	VSResultReputationDescFrame:setPositionTrans(VSResultReputationDescFrame:getX(), VSResultReputationDescFrameOriginalY, VSResultReputationDescFrameOriginalX, VSResultReputationDescFrameOriginalY, 
		TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.6, "", "", "VSResultWhenRepuFrameMoveDone", 0)
	VSResultReputation2:setText("0")
	if VSResultRepuPlus < 10 then
		VSResultReputation1:setX(VSResultReputation1OriginalX)
		VSResultReputation2:setX(VSResultReputation2OriginalX)
	else
		VSResultReputation1:setX(VSResultReputation1OriginalX - 15)
		VSResultReputation2:setX(VSResultReputation2OriginalX - 18)
	end
	

	VSResultSummaryFrame:setAlpha(0)
	VSResultSummaryRank:setAlpha(0)
	VSResultSummaryRepu:setAlpha(0)
	VSResultSummaryRepu2:setAlpha(0)
	VSResultSummaryCountLeft:setAlpha(0)
	if IsCrossServerPKPVP == true then
		VSResultSummaryRepu:setHide(true)
		VSResultSummaryRepu2:setHide(true)
		VSResultSummaryRank:setX(140)
		VSResultSummaryRank:setY(60)
		
	else
		VSResultSummaryRepu:setHide(false)
		VSResultSummaryRepu2:setHide(false)
		VSResultSummaryRank:setX(140)
		VSResultSummaryRank:setY(0)
	end
	VSResultSummaryFrame:setValueTrans(0, 255, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.6, 0.8, "", "VSResultWhileSummaryFrameAlphaChanging", "VSResultWhenSummaryFrameAlphaChangingDone", 0)
	--XCLOG("OK SHOW POINT "..VSResultSummaryRank:getX() .. "ok Y  "..VSResultSummaryRank:getY() .." 2 x "..VSResultSummaryRepu2:getX() .. " 2 Y " ..VSResultSummaryRepu2:getY() )
	VSResultSummaryRank:setText(tostring(endBattleInfo1))
	VSResultSummaryRepu:setText(tostring(endBattleInfo2))
	VSResultSummaryRepu2:setText(tostring(endBattleInfo3))
	VSResultSummaryCountLeft:setHide(true)
	
	-- --XCLOG("OK IN ShowVSResultPanel  VSResultCurrentRank:" .. tostring(VSResultCurrentRank))
	-- --XCLOG("OK IN ShowVSResultPanel  currentRepu:" .. tostring(currentRepuPer10Min * 6))
	-- --XCLOG("OK IN ShowVSResultPanel  VSResultRepuNext:" .. tostring(VSResultRepuNext))
	-- --XCLOG("OK IN ShowVSResultPanel  VSResultChallengeLeft:" .. tostring(VSResultChallengeLeft))
	
	VSResultMainFrame:setHide(false)
	MainFrame_VSFieldFrame:enableBrightnessDecay(0.12)
end

function VSResultWhileSummaryFrameAlphaChanging(ft, c, ud)
	VSResultSummaryFrame:setAlpha(c)
	VSResultSummaryRank:setAlpha(c)
	VSResultSummaryRepu:setAlpha(c)
	VSResultSummaryRepu2:setAlpha(c)
	VSResultSummaryCountLeft:setAlpha(c)
end

function VSResultWhenSummaryFrameAlphaChangingDone(ft, c, ud)
	
end

function VSResultWhenRepuFrameMoveDone(ft, c, ud)
	VSResultReputationDescFrame:setValueTrans(0, VSResultRepuPlus, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "VSResultWhileRepuPlusIncreasing", "", 0)
	ShowBattleStats()
end

function VSResultWhileRepuPlusIncreasing(ft, c, ud)
	VSResultReputation2:setText(tostring(int(c)))
end


function BattleWin()
	HideSpeedUpBtn()
	StopRoundCircle()
	StopCountDown()
	PrepareVSResultInfo(kVSResultWin)
end

function BattleLose()
	HideSpeedUpBtn()
	StopRoundCircle()
	StopCountDown()
	PrepareVSResultInfo(kVSResultLose)
end

function OnPressResultContinueBtn(self)
	MainFrame_VSFieldFrame:disableBrightnessDecay()
	PlayUIBGMusic("MainUIMusic")
	VSResultMainFrame:setHide(true)
	MainFrame_ResultContinue:setHide(true)
	HideArenaField()
	ShowUIFrame()
	ReturnToArenaChallengePanel()
	ToggleActionMainTimerSortZIndex(false)
	DeleteBFActionLayerAllContent()
	BattleIsON = false
	if IsDirectPVP == true or IsLeiTaiPVP == true or IsCrossServerPKPVP == true then
		IsDirectPVP = false
		IsLeiTaiPVP = false
		IsCrossServerPKPVP = false
		CloseRankingList()
		DeleteRoles()
		--QuitArena()
		sendEvent(EVENT_SHOW_LAST_WINDOW, nil, "UIMainView")
	end
end

-- *************************************************
-- Intro Functions
-- *************************************************

IntroEnemyNamePosX 		= 0
IntroEnemyNamePosY 		= 0
IntroMyNamePosX 	= 0
IntroMyNamePosY 	= 0




function IntroInitialization()
	IntroEnemyNamePosX	= MainFrame_VSIntro_EnemyName:getX()
	IntroEnemyNamePosY	= MainFrame_VSIntro_EnemyName:getY()
	IntroMyNamePosX 	= MainFrame_VSIntro_MyName:getX()
	IntroMyNamePosY 	= MainFrame_VSIntro_MyName:getY()
end

function PlayIntro(EName, EVipIcon, EFightingNum, MName, MVipIcon, MFightingNum)
	--XCLOG("OK IN PlayIntro EFightingNum:" .. tostring(EFightingNum) .. " MFightingNum:" .. tostring(MFightingNum) .. " EVipIcon " .. tostring(EVipIcon))
	thisGroup:RetainDynamicImage(EVipIcon)
	MainFrame_VSPanelFrame_EnemyInfo_vip:setImage(EVipIcon)
	MainFrame_VSPanelFrame_EnemyInfo_playerName:setText(EName)	
	thisGroup:RetainDynamicImage(MVipIcon)
	MainFrame_VSPanelFrame_SelfInfo_vip:setImage(MVipIcon)
	MainFrame_VSPanelFrame_SelfInfo_playerName:setText(MName)
	
	MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:setText("0")
	MainFrame_VSPanelFrame_SelfInfo_BattleRatingNumFrame_Num:setText("0")
	
	-- local Offx = ( 232 - MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:checkLabelStrWidth(EFightingNum) * 1.5 ) / 2 - 10
	-- MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame:setX(Offx)
	-- Offx = ( 232 - MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:checkLabelStrWidth(MFightingNum) * 1.5 ) / 2 - 10
	-- MainFrame_VSPanelFrame_SelfInfo_BattleRatingNumFrame:setX(Offx)
	local channelID = getChannel()
	if channelID == CHANNEL_APP_THAI or channelID == CHANNEL_ANDROID_THAI then
		local Offx = MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:checkLabelStrWidth(EFightingNum) * 1.5  / 2 + 10
		MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame:setX(16 - Offx)
		Offx = MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:checkLabelStrWidth(MFightingNum) * 1.5  / 2 + 10
		MainFrame_VSPanelFrame_SelfInfo_BattleRatingNumFrame:setX(16 - Offx)
	end
	MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:setValueTrans(0, EFightingNum, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "OnIntroEnemyFNAni", "", 0)
	MainFrame_VSPanelFrame_SelfInfo_BattleRatingNumFrame_Num:setValueTrans(0, MFightingNum, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "OnIntroSelfFNAni", "", 0)

	MainFrame_VSIntro_EnemyName:setText(EName)
	MainFrame_VSIntro_MyName:setText(MName)
	MainFrame_VSIntro_EnemyName:setAlpha(255)
	MainFrame_VSIntro_MyName:setAlpha(255)
	
	MainFrame_VSIntro_EnemyName:setPositionTrans(-200, IntroEnemyNamePosY, IntroEnemyNamePosX, IntroEnemyNamePosY, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.5, 0.0, "", "", "OnIntroParticleFXPlayEnd", 0)
	MainFrame_VSIntro_MyName:setPositionTrans(sw + 200, IntroMyNamePosY, IntroMyNamePosX, IntroMyNamePosY, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.5, 0.0, "", "", "", 0)
	
	MainFrame_VSIntro:setHide(false)
	MainFrame_VSIntro_ParticleBg_FX:setParticleAciton("kaizhan")
    MainFrame_VSIntro_ParticleBg_FX:setParticleLoop(1)
end

function OnIntroEnemyFNAni(ft, c, ud)
	MainFrame_VSPanelFrame_EnemyInfo_BattleRatingNumFrame_Num:setText(tostring(int(c)))
end

function OnIntroSelfFNAni(ft, c, ud)
	MainFrame_VSPanelFrame_SelfInfo_BattleRatingNumFrame_Num:setText(tostring(int(c)))
end


function OnIntroParticleFXPlayEnd()
	MainFrame_VSIntro_EnemyName:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 1.5, "ShowPetPassiveSkillShowAndStartRoundCircle", "", "AfterPlayBattleVSInfo", 0)
	MainFrame_VSIntro_MyName:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 1.5, "", "", "", 0)
end

function AfterPlayBattleVSInfo()
	MainFrame_VSIntro:setHide(true)
	MainFrame_ResultContinue:setHide(true)
end

function ShowPetPassiveSkillShowAndStartRoundCircle(ft, c, ud)
	if IHavePet() == true then
		if RivalHasPet() == true then
			PerformRivalPetPassiveSkillHalo()
			PerformRivalPetPassiveSkillFirstRound()
			PerformRivalPetPassiveSkillShow()

			PerformPetPassiveSkillHalo()
			PerformPetPassiveSkillFirstRound()

			CheckPetSkillBuffStatus()
			PerformPetPassiveSkillShow(StartRoundCircle)
		else
			PerformPetPassiveSkillHalo()
			PerformPetPassiveSkillFirstRound()

			CheckPetSkillBuffStatus()
			PerformPetPassiveSkillShow(StartRoundCircle)
		end
	else
		if RivalHasPet() == true then
			PerformRivalPetPassiveSkillHalo()
			PerformRivalPetPassiveSkillFirstRound()

			CheckPetSkillBuffStatus()
			PerformRivalPetPassiveSkillShow(StartRoundCircle)
		else
			CheckPetSkillBuffStatus()
			StartRoundCircle()
		end
	end
end



-- *************************************************
-- Battle Field Functions
-- *************************************************

function AddPositionMark()
	for i = 0, 4 do
		AddGroupView(BFFgLayer, "our:"..i, BattleFieldOurPosition[i].x - 2, BattleFieldOurPosition[i].y - 2, 4, 4, "FFFF0000", "00000000", false, false, false)
		AddLabelView(BFFgLayer, "our:"..i, BattleFieldOurPosition[i].x + 2, BattleFieldOurPosition[i].y + 2, 4, 4, 0, "AttrName-Bold", 14, "FFFFFFFF", false, tostring(i))
		AddGroupView(BFFgLayer, "enemy:"..i, BattleFieldEnemyPosition[i].x - 2, BattleFieldEnemyPosition[i].y - 2, 4, 4, "FF0000FF", "00000000", false, false, false)
		AddLabelView(BFFgLayer, "our:"..i, BattleFieldEnemyPosition[i].x + 2, BattleFieldEnemyPosition[i].y + 2, 4, 4, 0, "AttrName-Bold", 14, "FFFFFFFF", false, tostring(i))
	end
end

function BattleFieldInitialization()
	BFBgLayer 		= MainFrame_VSFieldFrame_BL
	BFActionLayer 	= MainFrame_VSFieldFrame_ML
	BFFgLayer 		= MainFrame_VSFieldFrame_FL
	SetActionParentView(BFActionLayer)
	BattleFieldReset()
end

function BattleFieldReset()
end

function LoadFXDataFromInputFile()
	local max_i = SoundEffectFileTableNum - 1
	local item = ""
	for i = 0, max_i do
		item = SoundEffectFileTable[i]
		--XCLOG( "OK IN  LoadFXDataFromInputFile  load sound:" .. item )
		SoundEffectIDTable[item] = LoadSoundEffect("audio/SoundEffect/" .. item .. ".mp3")
		RoleActionEventSoundTable[RoleActionEventSoundTableNum] = item
		RoleActionEventSoundTableNum = RoleActionEventSoundTableNum + 1
	end
	
	max_i = ParticlesFXTableNum - 1
	item = ""
	for i = 0, max_i do
		item = ParticlesFXNameTable[i]
		--XCLOG( "OK IN  LoadFXDataFromInputFile load particle event:" .. item )
		RoleActionEventParticleFXTable[RoleActionEventParticleFXTableNum] = item
		RoleActionEventParticleFXTableNum = RoleActionEventParticleFXTableNum + 1
	end
end

function ShowArenaField()
	MainFrame:setHide(false)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
end

function HideArenaField()
	MainFrame:setHide(true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
end


function OnPrepareBattle()
	SetBattleSpeed1X()
	ToggleActionMainTimerSortZIndex(true)
	if BattleLoadFlag == false then
		LoadFXDataFromInputFile()
		BattleLoadFlag = true
	end
	BattleIsON = true
	ToggleAttackDropItemAnimation(kON)
	
	ResetInfoPanelAtkIndicating()
	HideBattleStats()
	BattleStatsReset()
	ClearHatredTable()
	ResetHatredFXViewTable()
	
	SetupArenaBattleInfo()
	SetupOurTeam()
	SetupEnemyTeam()
	
	UpdateHatredTable(kSideOurSide)
	UpdateHatredTable(kSideEnemySide)
	
	UpdateHatredParticleFX(kSideOurSide)
	UpdateHatredParticleFX(kSideEnemySide)
	
	ResetBuffSystem()
	SetupCommandButton()
end

function OnStartBattle()
	--XCLOG("OK IN OnStartBattle")
	VSResultMainFrame:setHide(true)
	ShowArenaField()
	HideUIFrame()
	if SelfInfo.PlayerInfo.level <= 13 then
		MainFrame_VSPanelFrame_AutoAtkPrompt:setHide(false)
		SetArenaRulesGuideAfterShownAction(StartArena)
		ShowArenaRulesGuide()
	else
		MainFrame_VSPanelFrame_AutoAtkPrompt:setHide(true)
		StartArena()
	end
end


function StartArena()
	local vipLevel = DataCenterVipExp2Level(SelfInfo.PlayerInfo.vipPoint)
	local SelfVipIcon = VIPLevelSmallIconFile[1]
	if vipLevel ~= nil and VIPLevelSmallIconFile[vipLevel] ~= nil then
		SelfVipIcon = VIPLevelSmallIconFile[vipLevel]
	end
	
	local selfFightingNum = 0
	local selfFightingNumStr = GetUserFightingNum()
	if selfFightingNumStr ~= nil then
		selfFightingNum = json4lua_decode(selfFightingNumStr)
	end
	PlayIntro(ArenaRivalInfo.UserName, RivalVipIcon, RivalFightingNum, SelfInfo.PlayerInfo.customName, SelfVipIcon, selfFightingNum)
	PlayUIBGMusic("ArenaStart", false)
	MainFrame:setDelayEvent(4.5, "DelayedPlayArenaBattleMusic", 0)
end

function DelayedPlayArenaBattleMusic()
	PlayUIBGMusic("ArenaBattle")
end		

function SetupOurTeam()
	for i = 0, 4 do
		local pos = i
		local obj = OurTeam[pos]
		if obj ~= nil then
			obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
			obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, false)
			obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
			obj.RoleView.Pos 	= pos
			obj.BeingShown		= true
			obj.BuffIconView		= CreateOnRoleBuffImageView(obj.RoleView, kSideOurSide)
			obj.AbnormalIconView 	= CreateOnRoleAbnormalIconView(obj.RoleView, kSideOurSide)
			obj.BaseView:setNeedUpdateZbyUserData(true)
			obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
			RoleStandOnPoint(obj, kSideOurSide, pos)
			ShowRoleAction(obj.RoleView, kActionIDStandBy)
			PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
			AddDamageParticleFXView(kSideOurSide, pos, 0, obj.RoleView.FootPosY / 2)
			AddTotalDamageParticleFXView(kSideOurSide, pos)
			AOARegisterAction(kSideOurSide, pos)
			obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideOurSide, pos, 0, 0)
			if obj.MagicSuiteFX ~= nil then
				TurnOnMagicSuiteParticleFX(kSideOurSide, pos, obj.MagicSuiteFX)
			end
			if obj.starLevel ~= nil and obj.starLevel > 5 then
				obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView = AddFeiShengSuiteParticleFX(kSideOurSide, pos, 0, 0)
				TurnOnFeiShengSuiteParticleFX(kSideOurSide, pos, "qipaoYX")
			end
			obj.HatredFXView = AddHatredParticleFXView(kSideOurSide, pos, 0, 0)
		end
	end
	
end

function SetupEnemyTeam()
	if BattleInfo[0] ~= nil then
		for i = 0, 4 do
			local pos = i
			local obj = BattleInfo[0].EnemyInfo[pos]
			if obj ~= nil then
				obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
				obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, true)
				obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
				obj.RoleView.Pos 	= pos
				obj.BeingShown		= true
				obj.BuffIconView		= CreateOnRoleBuffImageView(obj.RoleView, kSideEnemySide)
				obj.AbnormalIconView 	= CreateOnRoleAbnormalIconView(obj.RoleView, kSideEnemySide)
				obj.BaseView:setNeedUpdateZbyUserData(true)
				obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
				RoleStandOnPoint(obj, kSideEnemySide, pos)
				ShowRoleAction(obj.RoleView, kActionIDStandBy)
				PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
				AddDamageParticleFXView(kSideEnemySide, pos, 0, obj.RoleView.FootPosY / 2)
				AddTotalDamageParticleFXView(kSideEnemySide, pos)
				AOARegisterAction(kSideEnemySide, pos)
				obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideEnemySide, pos, 0, 0)
				if obj.MagicSuiteFX ~= nil then
					TurnOnMagicSuiteParticleFX(kSideEnemySide, pos, obj.MagicSuiteFX)
				end
				if obj.BaseInfo.starLevel ~= nil and obj.BaseInfo.starLevel > 5 then
					obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView = AddFeiShengSuiteParticleFX(kSideEnemySide, pos, 0, 0)
					TurnOnFeiShengSuiteParticleFX(kSideEnemySide, pos, "qipaoZX")
				end
				obj.HatredFXView = AddHatredParticleFXView(kSideEnemySide, pos, 0, 0)
			end
		end
	end
end


function EnemyID2StaticInfo(eid)
	--XCLOG("OK IN EnemyID2StaticInfo .. eid:" .. eid)
	local str = DataCenterGetUserArchiveObjectString("map_guaiwu&&" .. eid)
	--XCLOG("OK IN EnemyID2StaticInfo .. str:" .. str)
	local tbl = json4lua_decode(str)
	return tbl
end

function CardBaseID2StaticInfo(bid)
	--XCLOG("OK IN CardBaseID2StaticInfo .. bid:" .. bid)
	local str = DataCenterGetUserArchiveObjectString("card_base&&" .. bid)
	local tbl = json4lua_decode(str)
	return tbl
end

function CardInstanceID2DynamicInfo(insID)
	--XCLOG("OK IN CardInstanceID2DynamicInfo .. insID:" .. insID)
	local str = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. insID)
	local tbl = json4lua_decode(str)
	return tbl
end

-- function CardInstanceID2AttribInfo(insID, friendUID)
-- 	local str = DataCenterGetCardBattleAttrib(insID, friendUID)
-- 	local tbl = json4lua_decode(str)
-- 	return tbl
-- end

function CardInstanceID2AttribInfo(insID, friendUID)
	--XCLOG("OK IN CardInstanceID2AttribInfo .. insID:" .. tostring(insID) .. " friendUID:" .. tostring(friendUID))
	local str = DataCenterGetCardBattleAttrib(insID, friendUID)
	local tbl = json4lua_decode(str)
    --XCLOG("OK IN CardInstanceID2AttribInfo .. str:" .. tostring(str))

    --XCLOG("OK IN CardInstanceID2AttribInfo .. heroinfo:" .. tostring(DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&herosInfo&&" .. tostring(insID))))
    local tbl2 = GetDataFromDataCenterByKey("UserArchive&&player_info&&herosInfo&&" .. tostring(insID))
    if tbl2 ~= nil then
        ExtraTeamCheerUpAttribs.AtkPoint = 0
        ExtraTeamCheerUpAttribs.DefPoint = 0
        ExtraTeamCheerUpAttribs.HealthPoint = 0
        ExtraTeamCheerUpAttribs.RecuPoint = 0
    
        local v = 0
        v = tonumber(tbl2.LEVEL);               if v ~= nil then tbl.LEVEL = v end

        v = tonumber(tbl2.ATK_POINT);           if v ~= nil then tbl.ATK_POINT = v end
        v = tonumber(tbl2.ATK_ADD);             if v ~= nil then tbl.ATK_ADD = v end
        
        v = tonumber(tbl2.DEF_POINT);           if v ~= nil then tbl.DEF_POINT = v end
        v = tonumber(tbl2.DEF_ADD);             if v ~= nil then tbl.DEF_ADD = v end

        v = tonumber(tbl2.HEALTH_POINT);        if v ~= nil then tbl.HEALTH_POINT = v end
        v = tonumber(tbl2.HP_ADD);              if v ~= nil then tbl.HP_ADD = v end

        v = tonumber(tbl2.RECU_POINT);          if v ~= nil then tbl.RECU_POINT = v end
        v = tonumber(tbl2.RECU_ADD);            if v ~= nil then tbl.RECU_ADD = v end
        
        v = int(tbl2.SPEED);              		if v ~= nil then tbl.SPEED = v end
        v = tonumber(tbl2.SPEED_ADD);           if v ~= nil then tbl.SPEED_ADD = v end     
        
        v = tonumber(tbl2.CRITICAL_DMG_ADD);    if v ~= nil then tbl.CRITICAL_DMG_ADD = v end
        v = tonumber(tbl2.CRITICAL_RATE);       if v ~= nil then tbl.CRITICAL_RATE = v end
        
        v = tonumber(tbl2.ABS_DMG);             if v ~= nil then tbl.ABS_DMG = v end
        v = tonumber(tbl2.DMG_REDUCE);          if v ~= nil then tbl.DMG_REDUCE = v end
       
        v = tonumber(tbl2.HIT_POINT);           if v ~= nil then tbl.HIT_POINT = v end
        v = tonumber(tbl2.SIDESTEP);            if v ~= nil then tbl.SIDESTEP = v end

        v = tonumber(tbl2.AG_CRITICAL);         if v ~= nil then tbl.AG_CRITICAL = v end
        --XCLOG("OK IN CardInstanceID2AttribInfo .. after override str:" .. json4lua_encode(tbl))
    end
	return tbl
end





function EnemyCardInstanceID2DynamicInfo(insID)
	local str = DataCenterGetObjectStringFromTmpDataBase("user_card&&" .. insID)
	--XCLOG("OK IN EnemyCardInstanceID2DynamicInfo .. ID:" .. insID .. " STR:" .. tostring(str))
	local tbl = nil
	if str ~= nil then
		tbl = json4lua_decode(str)
	else
		--XCLOG("OK IN EnemyCardInstanceID2DynamicInfo .. ID:" .. insID .. " STR:nil")
	end
	return tbl
end

function EnemyCardInstanceID2AttribInfo(insID)
	local str = DataCenterGetBattleAttribFromTmpDataBase(insID)
	--XCLOG("OK IN EnemyCardInstanceID2AttribInfo .. ID:" .. insID .. " STR:" .. str)
	local tbl = json4lua_decode(str)
	return tbl
end

function BotCardBaseID2AttribInfo(baseID, lv, modifier)
	local str = DataCenterGetBotAttribString(baseID, lv, modifier)
	--XCLOG("OK IN BotCardBaseID2AttribInfo .. bot cardbaseID:" .. baseID .. " STR:" .. str)
	local tbl = json4lua_decode(str)
	return tbl
end

function SkillID2SkillInfo(SkillID)
	if SkillID <= 0 then
		--XCLOG("OK IN SkillID2SkillInfo .. ERROR SkillID:" .. SkillID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("skill_base&&" .. SkillID)
	local tbl = json4lua_decode(str)

	LoadSkillVoiceEffect(tbl)
	return tbl
end

function EnemyTeamMemberNum(t)
	local count = 0
	for i = 1, 5 do
		if t[i] ~= nil and t[i] > 0 then
			count = count + 1
		end
	end
	return count
end


function MagicSuiteInfo2FX(info)
	local infoitem = info[1]	
	if infoitem ~= nil then
		local id	= infoitem[1]
		local st 	= infoitem[2]
		local fx = GetDataFromDataCenterByKey("item_magic&&" .. tostring(id) .. "&&fx&&" .. tostring(st - 2))
		--XCLOG("OK IN MagicSuiteInfo2FX .. ID:" .. tostring(id) .. " suitetype:" .. tostring(st) .. " fx:" .. tostring(fx) )
		return tostring(fx)
	else
		return nil
	end
end

function DecideHatredPoint(RoleObj)
	local a = RoleObj.Attrib.HATRED_POINT - 10000
	local b = RoleObj.BaseInfo.InitHatred
	if b ~= nil then
		a = a + b
	end
	return a
end

function DecideBotHatredPoint(RoleObj)
	local a = 0
	local b = RoleObj.BaseInfo.InitHatred
	if b ~= nil then
		a = a + b
	end
	return a
end

function MergeBattleAttrib(dst, allianceAtrib)
	dst.HEALTH_POINT 	= dst.HEALTH_POINT 	+ allianceAtrib.HEALTH_POINT
	dst.ATK_POINT 		= dst.ATK_POINT 	+ allianceAtrib.ATK_POINT
	dst.DEF_POINT 		= dst.DEF_POINT		+ allianceAtrib.DEF_POINT
	dst.RECU_POINT 		= dst.RECU_POINT	+ allianceAtrib.RECU_POINT
	dst.SPEED 			= dst.SPEED			+ allianceAtrib.SPEED
	
	dst.CRITICAL_RATE 		= dst.CRITICAL_RATE 	+ allianceAtrib.CRITICAL_RATE
	dst.CRITICAL_DMG_ADD 	= dst.CRITICAL_DMG_ADD 	+ allianceAtrib.CRITICAL_DMG_ADD
	dst.HIT_POINT 			= dst.HIT_POINT 		+ allianceAtrib.HIT_POINT
	dst.SIDESTEP 			= dst.SIDESTEP 			+ allianceAtrib.SIDESTEP
	dst.AG_CRITICAL 		= dst.AG_CRITICAL 		+ allianceAtrib.AG_CRITICAL
	
	dst.ABS_DMG 	= dst.ABS_DMG 		+ allianceAtrib.ABS_DMG
	dst.DMG_REDUCE 	= dst.DMG_REDUCE 	+ allianceAtrib.DMG_REDUCE
	--XCLOG("POK SHOW dst.SPEEDdst.SPEEDdst.SPEED " ..dst.SPEED ..   "    ".. tostring(allianceAtrib.SPEED))
end

function SetupArenaBattleInfo()
	--XCLOG("OK IN SetupArenaBattleInfo ... ")
	BattleWinEventSendFlag = false
	RoundReset()
	ResetPassiveSkillIndicator()
	ResetRivalPassiveSkillIndicator()
	PetStandReset()

	if ArenaRivalInfo == nil then
		--XCLOG("OK IN ArenaRivalInfo == nil  fuck! ... ")
		return
	end
		
	if ArenaRivalInfo.IsBot == true then		-- IS BOT !!
		local TmpInfoStr 	= DataCenterGetUserArchiveObjectString("arena_bot&&" .. ArenaRivalInfo.uid)
		local TmpInfo 		= json4lua_decode(TmpInfoStr)

		local ChannelID = getChannel()
		if IsYNPlatformChannel() then
			ArenaRivalInfo.UserName = tostring(TmpInfo.name_vn)
		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
			ArenaRivalInfo.UserName = tostring(TmpInfo.name_thai)
		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			ArenaRivalInfo.UserName = tostring(TmpInfo.name_korea)
		elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
                ArenaRivalInfo.UserName = tostring(TmpInfo.name_en)
		else
			ArenaRivalInfo.UserName = TmpInfo.name
		end
		BattleInfo[0]				= {}
		BattleInfo[0].Index 		= 0
		BattleInfo[0].EnemyNum		= 5
		BattleInfo[0].EnemyInfo		= {}
	
		local EnemyCardBaseID
		local modifier = TmpInfo.mod
		for j = 0, 4 do
			local enemyID = TmpInfo.formation[j+1]
			local enemylevel = TmpInfo.levels[j+1]
			if enemyID ~= nil and enemyID > 0 then	
				--XCLOG("OK IN SetupArenaBattleInfo .. ADD BOT .. enemyID:" .. enemyID)
				BattleInfo[0].EnemyInfo[j] = {}
				BattleInfo[0].EnemyInfo[j].IsBot 		= true
				BattleInfo[0].EnemyInfo[j].RoleView		= nil
				BattleInfo[0].EnemyInfo[j].InstanceInfo = nil
				BattleInfo[0].EnemyInfo[j].Attrib		= BotCardBaseID2AttribInfo(enemyID, enemylevel, modifier)
				BattleInfo[0].EnemyInfo[j].BaseInfo		= CardBaseID2StaticInfo(enemyID)
				BattleInfo[0].EnemyInfo[j].PortraitRoleName = BattleInfo[0].EnemyInfo[j].BaseInfo.resID
				BattleInfo[0].EnemyInfo[j].RoleName		= BattleInfo[0].EnemyInfo[j].BaseInfo.resID2
				BattleInfo[0].EnemyInfo[j].RoleName		= BattleInfo[0].EnemyInfo[j].BaseInfo.resID2
				BattleInfo[0].EnemyInfo[j].RoleAET		= BattleInfo[0].EnemyInfo[j].BaseInfo.aetId

				BattleInfo[0].EnemyInfo[j].AET			= {}
				if BattleInfo[0].EnemyInfo[j].RoleAET ~= nil then
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&burstattack")
				else
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&burstattack")
				end
				BattleInfo[0].EnemyInfo[j].Name			= BattleInfo[0].EnemyInfo[j].BaseInfo.name .. "e" .. tostring(j)
				BattleInfo[0].EnemyInfo[j].DisplayName	= BattleInfo[0].EnemyInfo[j].BaseInfo.name
				BattleInfo[0].EnemyInfo[j].Pos			= j
				BattleInfo[0].EnemyInfo[j].RecuPoint	= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT
				BattleInfo[0].EnemyInfo[j].RecuPointAdd = BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD
				BattleInfo[0].EnemyInfo[j].RecuPointExtra = 0				
				BattleInfo[0].EnemyInfo[j].MaxHP		= math.ceil(BattleInfo[0].EnemyInfo[j].Attrib.HEALTH_POINT * BattleInfo[0].EnemyInfo[j].Attrib.HP_ADD)
				BattleInfo[0].EnemyInfo[j].Speed		= BattleInfo[0].EnemyInfo[j].Attrib.SPEED * BattleInfo[0].EnemyInfo[j].Attrib.SPEED_ADD
				BattleInfo[0].EnemyInfo[j].Hatred		= DecideBotHatredPoint(BattleInfo[0].EnemyInfo[j])
				local tPro = tonumber(BattleInfo[0].EnemyInfo[j].BaseInfo.HeroType) -- 机器人直接从CardBase里读取职业
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				BattleInfo[0].EnemyInfo[j].Profession	= tPro
				
				BattleInfo[0].EnemyInfo[j].MagicSuite	= BattleInfo[0].EnemyInfo[j].Attrib.MAGIC_SUITE
				BattleInfo[0].EnemyInfo[j].MagicSuiteFX = MagicSuiteInfo2FX(BattleInfo[0].EnemyInfo[j].MagicSuite)
				BattleInfo[0].EnemyInfo[j].HP			= BattleInfo[0].EnemyInfo[j].MaxHP
				BattleInfo[0].EnemyInfo[j].MaxBP		= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleMax
				if BattleInfo[0].EnemyInfo[j].MaxBP == 999 then
					BattleInfo[0].EnemyInfo[j].BP		= 999
				else
					BattleInfo[0].EnemyInfo[j].BP		= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleInit
				end				
				BattleInfo[0].EnemyInfo[j].Element		= BattleInfo[0].EnemyInfo[j].BaseInfo.elementAttr
				BattleInfo[0].EnemyInfo[j].CriticalRate 		= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_RATE * 10000
				BattleInfo[0].EnemyInfo[j].CriticalDmg			= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_DMG_ADD
				
				BattleInfo[0].EnemyInfo[j].HitRate		= 1
				BattleInfo[0].EnemyInfo[j].SideStepRate	= 0
				BattleInfo[0].EnemyInfo[j].AntiCritical	= 0
				BattleInfo[0].EnemyInfo[j].AbsDamage	= 0
				BattleInfo[0].EnemyInfo[j].DmgReduce	= 0
				
				--XCLOG("OK IN SetupArenaBattleInfo .. fuck2")
				BattleInfo[0].EnemyInfo[j].SkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].BaseInfo.skillId)
				BattleInfo[0].EnemyInfo[j].BatterNum			= #(BattleInfo[0].EnemyInfo[j].SkillInfo.batterWeight)
				--XCLOG("OK IN SetupArenaBattleInfo .. fuck3")
				BattleInfo[0].EnemyInfo[j].BigSkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].BaseInfo.bigSkillId)
				BattleInfo[0].EnemyInfo[j].BigBatterNum			= 0
				BattleInfo[0].EnemyInfo[j].BigSkillTargetNum	= 1
				if BattleInfo[0].EnemyInfo[j].BigSkillInfo ~= nil then
					BattleInfo[0].EnemyInfo[j].BigBatterNum			= #(BattleInfo[0].EnemyInfo[j].BigSkillInfo.batterWeight)
					BattleInfo[0].EnemyInfo[j].BigSkillTargetNum 	= BattleInfo[0].EnemyInfo[j].BigSkillInfo.targetNum
				end
				--XCLOG("OK IN SetupArenaBattleInfo .. BattleInfo[0].EnemyInfo[j].BatterNum:" .. BattleInfo[0].EnemyInfo[j].BatterNum)
				--XCLOG("OK IN SetupArenaBattleInfo .. BattleInfo[0].EnemyInfo[j].BigBatterNum:" .. BattleInfo[0].EnemyInfo[j].BigBatterNum)
				
				SetHatredTable(kSideEnemySide, j, BattleInfo[0].EnemyInfo[j].Hatred)
			else
				--XCLOG("OK IN SetupArenaBattleInfo .. ADD BOT !!NIL!! ")
				BattleInfo[0].EnemyInfo[j]		= nil
			end
		end
	else		-- IS OTHER PLAYER
		local tmpString = json4lua_encode(ArenaRivalInfo.user)
		DataCenterSetupTmpDataBase(tmpString)
		
		ArenaRivalInfo.UserName = ArenaRivalInfo.user.player_info.customName
			
		local CurrentEnemyTeamInfoTable 	= ArenaRivalInfo.user.user_formation.data[ArenaRivalInfo.user.user_formation.currId + 1]
		BattleInfo[0]				= {}
		BattleInfo[0].Index 		= 0
		BattleInfo[0].EnemyNum		= EnemyTeamMemberNum(CurrentEnemyTeamInfoTable)
		BattleInfo[0].EnemyInfo		= {}
	
		CalculateExtraTeamCheerUpAttribFromTmpDB()		
		RivalExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttribFromTmpDB()
		-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
		--XCLOG("OK IN SetupArenaBattleInfo ... RivalExtraTeamCheerUpAttribs: AtkPoint:" .. RivalExtraTeamCheerUpAttribs.AtkPoint .. " DefPoint:" .. RivalExtraTeamCheerUpAttribs.DefPoint .. " HealthPoint:" .. RivalExtraTeamCheerUpAttribs.HealthPoint .. " RecuPoint:" .. RivalExtraTeamCheerUpAttribs.RecuPoint)
	
		local RivalAllianceExtraAttrib = nil
		InitFriendAllianceSkillData()
		local EnemyCardBaseID
		for j = 0, 4 do
			local enemyID = CurrentEnemyTeamInfoTable[j+1]
			if enemyID ~= nil and enemyID > 0 then	
			
				BattleInfo[0].EnemyInfo[j] = {}
				BattleInfo[0].EnemyInfo[j].IsBot 		= false
				BattleInfo[0].EnemyInfo[j].RoleView		= nil
				BattleInfo[0].EnemyInfo[j].InstanceInfo = EnemyCardInstanceID2DynamicInfo(enemyID)
				BattleInfo[0].EnemyInfo[j].Attrib		= EnemyCardInstanceID2AttribInfo(enemyID)
				
				RivalAllianceExtraAttrib 	= GetFriendExtraAllianceSkillAttrib(enemyID, BattleInfo[0].EnemyInfo[j].Attrib)
				MergeBattleAttrib(BattleInfo[0].EnemyInfo[j].Attrib, RivalAllianceExtraAttrib)
				
				EnemyCardBaseID							= BattleInfo[0].EnemyInfo[j].InstanceInfo.cardId
				BattleInfo[0].EnemyInfo[j].BaseInfo		= CardBaseID2StaticInfo(EnemyCardBaseID)
				BattleInfo[0].EnemyInfo[j].PortraitRoleName = BattleInfo[0].EnemyInfo[j].BaseInfo.resID
				BattleInfo[0].EnemyInfo[j].RoleName		= BattleInfo[0].EnemyInfo[j].BaseInfo.resID2
				BattleInfo[0].EnemyInfo[j].RoleAET		= BattleInfo[0].EnemyInfo[j].BaseInfo.aetId

				BattleInfo[0].EnemyInfo[j].AET			= {}
				if BattleInfo[0].EnemyInfo[j].RoleAET ~= nil then
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&burstattack")
				else
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&burstattack")
				end
				BattleInfo[0].EnemyInfo[j].Name			= BattleInfo[0].EnemyInfo[j].BaseInfo.name .. "e" .. tostring(j)
				BattleInfo[0].EnemyInfo[j].DisplayName	= BattleInfo[0].EnemyInfo[j].BaseInfo.name
				BattleInfo[0].EnemyInfo[j].Pos			= j
				BattleInfo[0].EnemyInfo[j].RecuPoint	= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT
				BattleInfo[0].EnemyInfo[j].RecuPointAdd = BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD
				BattleInfo[0].EnemyInfo[j].RecuPointExtra = RivalExtraTeamCheerUpAttribs.RecuPoint					
				BattleInfo[0].EnemyInfo[j].Speed		= BattleInfo[0].EnemyInfo[j].Attrib.SPEED * BattleInfo[0].EnemyInfo[j].Attrib.SPEED_ADD
				BattleInfo[0].EnemyInfo[j].Hatred		= DecideHatredPoint(BattleInfo[0].EnemyInfo[j])
				
				local tPro = tonumber(BattleInfo[0].EnemyInfo[j].BaseInfo.HeroType) 
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				BattleInfo[0].EnemyInfo[j].Profession	= tPro
				
				BattleInfo[0].EnemyInfo[j].MagicSuite	= BattleInfo[0].EnemyInfo[j].Attrib.MAGIC_SUITE
				BattleInfo[0].EnemyInfo[j].MagicSuiteFX = MagicSuiteInfo2FX(BattleInfo[0].EnemyInfo[j].MagicSuite)
				BattleInfo[0].EnemyInfo[j].MaxHP		= math.ceil(BattleInfo[0].EnemyInfo[j].Attrib.HEALTH_POINT * BattleInfo[0].EnemyInfo[j].Attrib.HP_ADD + RivalExtraTeamCheerUpAttribs.HealthPoint)
				BattleInfo[0].EnemyInfo[j].HP			= BattleInfo[0].EnemyInfo[j].MaxHP
				BattleInfo[0].EnemyInfo[j].MaxBP		= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleMax
				if BattleInfo[0].EnemyInfo[j].MaxBP == 999 then
					BattleInfo[0].EnemyInfo[j].BP		= 999
				else
					BattleInfo[0].EnemyInfo[j].BP		= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleInit
				end
				--XCLOG("OK IN SetupArenaBattleInfo .. [" .. tostring(BattleInfo[0].EnemyInfo[j].DisplayName) .. "]   BattleInfo[0].EnemyInfo[j].MaxBP:" .. tostring(BattleInfo[0].EnemyInfo[j].MaxBP) .. " BP:" .. tostring(BattleInfo[0].EnemyInfo[j].BP))
				BattleInfo[0].EnemyInfo[j].Element		= BattleInfo[0].EnemyInfo[j].BaseInfo.elementAttr
				BattleInfo[0].EnemyInfo[j].CriticalRate 		= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_RATE * 10000
				BattleInfo[0].EnemyInfo[j].CriticalDmg			= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_DMG_ADD
				
				BattleInfo[0].EnemyInfo[j].HitRate			= BattleInfo[0].EnemyInfo[j].Attrib.HIT_POINT
				BattleInfo[0].EnemyInfo[j].SideStepRate		= BattleInfo[0].EnemyInfo[j].Attrib.SIDESTEP
				BattleInfo[0].EnemyInfo[j].AntiCritical		= BattleInfo[0].EnemyInfo[j].Attrib.AG_CRITICAL * 10000
				BattleInfo[0].EnemyInfo[j].AbsDamage		= BattleInfo[0].EnemyInfo[j].Attrib.ABS_DMG
				BattleInfo[0].EnemyInfo[j].DmgReduce		= BattleInfo[0].EnemyInfo[j].Attrib.DMG_REDUCE
				
				--XCLOG("OK IN SetupArenaBattleInfo .. fuck2")
				BattleInfo[0].EnemyInfo[j].SkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].BaseInfo.skillId)
				BattleInfo[0].EnemyInfo[j].BatterNum			= #(BattleInfo[0].EnemyInfo[j].SkillInfo.batterWeight)
				--XCLOG("OK IN SetupArenaBattleInfo .. fuck3")
				BattleInfo[0].EnemyInfo[j].BigSkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].InstanceInfo.bigSkillId)
				BattleInfo[0].EnemyInfo[j].BigBatterNum			= 0
				BattleInfo[0].EnemyInfo[j].BigSkillTargetNum	= 1
				if BattleInfo[0].EnemyInfo[j].BigSkillInfo ~= nil then
					BattleInfo[0].EnemyInfo[j].BigBatterNum			= #(BattleInfo[0].EnemyInfo[j].BigSkillInfo.batterWeight)
					BattleInfo[0].EnemyInfo[j].BigSkillTargetNum 	= BattleInfo[0].EnemyInfo[j].BigSkillInfo.targetNum
				end
				--XCLOG("OK IN SetupArenaBattleInfo .. BattleInfo[0].EnemyInfo[j].BatterNum:" .. BattleInfo[0].EnemyInfo[j].BatterNum)
				--XCLOG("OK IN SetupArenaBattleInfo .. BattleInfo[0].EnemyInfo[j].BigBatterNum:" .. BattleInfo[0].EnemyInfo[j].BigBatterNum)
				
				SetHatredTable(kSideEnemySide, j, BattleInfo[0].EnemyInfo[j].Hatred)
			else
				BattleInfo[0].EnemyInfo[j]		= nil
			end
		end

		local CardInstanceID		= 111
		ArenaRivalPetInstanceInfo = EnemyCardInstanceID2DynamicInfo(CardInstanceID)
		if ArenaRivalPetInstanceInfo ~= nil then
			SetupRivalPassiveSkillInfo()
		end
	end
	
	local currentTeamRawJsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	local WholeTable			= json4lua_decode(currentTeamRawJsonStr)
	local CurrentTeamInfoTable 	= WholeTable.data[WholeTable.currId + 1]
	OurTeamMemberNum = #(CurrentTeamInfoTable)
	
	CalculateExtraTeamCheerUpAttrib()
	ExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttrib()
	-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
	
	
	local AllianceExtraAttrib = nil
	InitAllianceSkillData()
	local CardBaseID
	for i = 0, 4 do
		local CardInstanceID		= CurrentTeamInfoTable[i+1]
		if CardInstanceID > 0 then
			OurTeam[i] = {}
			OurTeam[i].RoleView		= nil
			OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
			OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID)
			
			AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
			MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
			
			CardBaseID 				= OurTeam[i].InstanceInfo.cardId
			OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
			OurTeam[i].PortraitRoleName = OurTeam[i].BaseInfo.resID
			OurTeam[i].RoleName		= OurTeam[i].BaseInfo.resID2
			OurTeam[i].RoleAET		= OurTeam[i].BaseInfo.aetId
			OurTeam[i].starLevel 	= OurTeam[i].BaseInfo.starLevel
			OurTeam[i].AET			= {}
			if OurTeam[i].RoleAET ~= nil  then
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&burstattack")	
			else
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
			end
			OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
			OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
			OurTeam[i].Pos			= i			
			OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
			OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
			OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
			
			OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
			--XCLOG("OK SHOW CURR SPEED " .. tostring(i).."   speed" .. tostring(OurTeam[i].Speed))
			OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
			
			local tPro = tonumber(OurTeam[i].BaseInfo.HeroType) 
			if tPro == nil or tPro < 1 or tPro > 5 then
				tPro = 1
			end
			OurTeam[i].Profession	= tPro
			--XCLOG("OK IN SetupArenaBattleInfo .. OurTeam tPro : " .. tPro)
			
			OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
			OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
			OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
			OurTeam[i].HP			= OurTeam[i].MaxHP
			OurTeam[i].MaxBP		= OurTeam[i].BaseInfo.moraleMax
			if OurTeam[i].MaxBP == 999 then
				OurTeam[i].BP		= 999
			else
				OurTeam[i].BP		= OurTeam[i].BaseInfo.moraleInit
			end
			
			OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
			OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
			OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
			
			OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
			OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
			OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
			OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
			OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
				
			
			--XCLOG("OK IN SetupArenaBattleInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
			OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
			OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)
			OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].InstanceInfo.bigSkillId)
			OurTeam[i].BigBatterNum	= 0
			OurTeam[i].BigSkillTargetNum = 1
			if OurTeam[i].BigSkillInfo ~= nil then
				OurTeam[i].BigBatterNum = #(OurTeam[i].BigSkillInfo.batterWeight)
				OurTeam[i].BigSkillTargetNum = OurTeam[i].BigSkillInfo.targetNum
			end
			--XCLOG("OK IN SetupArenaBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BatterNum:" .. OurTeam[i].BatterNum)
			--XCLOG("OK IN SetupArenaBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BigBatterNum:" .. OurTeam[i].BigBatterNum)
			SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
		else
			OurTeam[i] = nil
		end
	end

	--XCLOG("ok in SetupBattleInfo  setup beast attrib info ...")
	
	local CardInstanceID		= 111
	local tstr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. CardInstanceID)
	if tstr ~= nil then
		SetupPassiveSkillInfo()
	end
	DataCenterClearTmpDataBase()
end


-- *************************************************
-- Info Panel Functions
-- *************************************************

OurSideRoleInfoPanelHPBPInitialPosX = 0
InfoPanelCtrl = {}
InfoPanelCtrlFramePos = {}

CommandBtnState = nil


function SetupCommandButton()
	for i = 0, 4 do
		local obj = OurTeam[i]
		CloseCommandSlot(kSideOurSide, PosToCmdIndex(i))
		if obj ~= nil then
			SetupCommandState(kSideOurSide, PosToCmdIndex(i), obj)
		end
	end
	for i = 0, 4 do
		local obj = BattleInfo[0].EnemyInfo[i]
		CloseCommandSlot(kSideEnemySide, PosToCmdIndex(i))
		if obj ~= nil then
			SetupCommandState(kSideEnemySide, PosToCmdIndex(i), obj)
		end
	end
end

function CloseCommandSlot(Side, CmdSlotID)
	InfoPanelCtrl[Side][CmdSlotID].Frame:setHide(true)
	InfoPanelCtrl[Side][CmdSlotID].SpeedFrame:setHide(true)
	InfoPanelCtrl[Side][CmdSlotID].SpeedValue:setHide(true)
	InfoPanelCtrl[Side][CmdSlotID].CloseFrame:setHide(false)
end

function SetupCommandState(Side, CmdSlotID, RoleObj)
	InfoPanelCtrl[Side][CmdSlotID].CloseFrame:setHide(true)
	InfoPanelCtrl[Side][CmdSlotID].Frame:setHide(false)
	InfoPanelCtrl[Side][CmdSlotID].AbnormalDead:setHide(true)

	InfoPanelCtrl[Side][CmdSlotID].SpeedFrame:setHide(false)
	InfoPanelCtrl[Side][CmdSlotID].SpeedValue:setHide(false)
	--XCLOG("OK SHOW SetupCommandState RoleObj.Speed " .. RoleObj.Speed)
	local speed = tostring(math.floor(RoleObj.Speed))
	InfoPanelCtrl[Side][CmdSlotID].SpeedValue:setText(speed)
	local channelID = getChannel()
	if channelID == CHANNEL_APP_THAI or channelID == CHANNEL_ANDROID_THAI then
		--XCLOG("OK SHOW XXXXXXX 111111"..InfoPanelCtrl[Side][CmdSlotID].SpeedValue:getX() .. " " ..Side.." " .. CmdSlotID )
		local Offx = InfoPanelCtrl[Side][CmdSlotID].SpeedValue:checkLabelStrWidth(tostring(speed))  / 2
		InfoPanelCtrl[Side][CmdSlotID].SpeedValue:setX(SpeedOffX[Side][CmdSlotID] - Offx + 2)
	end

	BattleStatsCtrlTable[Side][CmdSlotID+1].Speed:setText(GetMultiLangStr("Speed") .. ":" .. speed)
	
	local talent = RoleObj.BaseInfo.talent
	SetCmdBtnHeadFrame(Side, CmdSlotID, CardTalentToHeadFrameFile(talent), CardTalentToItemFrameFile2(talent))
	SetCmdBtnHeadIcon(Side, CmdSlotID, "png/role/" .. RoleResIDFilter(RoleObj.PortraitRoleName) .. "/portrait/3.png")
	SetCmdBtnHeadIconBg(Side, CmdSlotID, CardTalentToItemBgFile(talent), CardTalentToItemBgFile2(talent))
	
	SetCmdBtnProfession(Side, CmdSlotID, RoleObj.Profession)
	
	SetCmdBtnHP(Side, CmdSlotID, RoleObj.HP, RoleObj.MaxHP)
	--XCLOG("OK IN SetupCommandState ... Side:" .. tostring(Side) .. " Pos:" .. tostring(RoleObj.Pos) .. " BP:" .. tostring(RoleObj.BP) .. " MAXBP:" .. tostring(RoleObj.MaxBP))
	SetCmdBtnBP(Side, CmdSlotID, RoleObj.BP, RoleObj.MaxBP)
	
	SetCmdBtnStarLevel(Side, CmdSlotID, RoleObj.BaseInfo.starLevel)
	
	SetCmdBtnEnabledState(Side, CmdSlotID)
end

function SetCmdBtnStarLevel(Side, CmdSlotID, Star)
	local src = CmdBtnStarFile[Star]
	if src ~= nil then
		InfoPanelCtrl[Side][CmdSlotID].StarLevel:setImage(src)
	end
end

function SetCmdBtnHeadFrame(Side, CmdSlotID, Src, Src2)
	InfoPanelCtrl[Side][CmdSlotID].HeadFrame:setImage(Src)
	BattleStatsCtrlTable[Side][CmdSlotID+1].HeadFrame:setImage(Src2)
end

function SetCmdBtnHeadIcon(Side, CmdSlotID, Src)
	thisGroup:RetainDynamicImage(Src)
	InfoPanelCtrl[Side][CmdSlotID].HeadIcon:setImage(Src)
	BattleStatsCtrlTable[Side][CmdSlotID+1].HeadIcon:setImage(Src)
end

function SetCmdBtnHeadIconBg(Side, CmdSlotID, Src, Src2)
	InfoPanelCtrl[Side][CmdSlotID].HeadBg:setImage(Src)
	BattleStatsCtrlTable[Side][CmdSlotID+1].HeadBg:setImage(Src2)
end

function SetCmdBtnProfession(Side, CmdSlotID, Pro)
	local Src = ProfessionImageFile[Pro] 
	InfoPanelCtrl[Side][CmdSlotID].Element:setImage(Src)
	BattleStatsCtrlTable[Side][CmdSlotID+1].Pro:setImage(Src)
end

function IsDanger(side, pos)
	local obj
	if side == kSideOurSide then
		obj = OurTeam[pos]
		if obj == nil then
			return
		end
	else
		obj = BattleInfo[0].EnemyInfo[pos]  
		if obj == nil then
			return
		end
	end 	
	local hpSize = 164 * obj.HP / obj.MaxHP
	return (hpSize <= 40 and hpSize > 0)
end

function IsDead(side, pos)
	local obj
	if side == kSideOurSide then
		obj = OurTeam[pos]
		if obj == nil then
			return
		end
	else
		obj = BattleInfo[0].EnemyInfo[pos]  
		if obj == nil then
			return
		end
	end 	
	return obj.HP <= 0
end

function HPRatioToHexColorStr(Ratio)
	local t = int(Ratio * 511)
	local redComponent 		= 0
	local greenComponent 	= 0
	if t >= 384 then  							-- from 512 to 384    Green to Yellow
		redComponent = 255 - 255 * ((t - 384) / 127)
		greenComponent = 255
	elseif t < 384 and t >= 150 then			-- from 384 to 150	  Yellow to Red redComponent = 0 && greenComponent < 255
		redComponent 	= 255
		greenComponent 	= 255 * ((t - 150) / 234)
	else										-- from 150 to 0	Red
		redComponent 	= 255
		greenComponent 	= 0
	end
	local s = "FF" .. DecToHexStr(int(redComponent)) .. DecToHexStr(int(greenComponent)) .. "00"
	return s
end

function SetCmdBtnHP(Side, CmdSlotID, Value, MaxValue)
	--XCLOG("OK IN SetCmdBtnHP .. Value:" .. Value .. " MaxValue:" .. MaxValue .. " Side:" .. Side)
	local obj = nil
	local Pos = CmdIndexToPos(CmdSlotID)
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end 	
	if obj == nil then
		--XCLOG("OK IN SetCmdBtnHP RETURN .. Pos:".. Pos)
		return
	end
	Value = int(Value)
	if Value > MaxValue then
		Value = MaxValue
	end
	obj.HP = Value
	
	if Side == kSideOurSide then
		OurTeam[Pos].HP = Value
	else
		BattleInfo[0].EnemyInfo[Pos].HP = Value
	end 

	local Ratio = Value / MaxValue
	local hpLen = int(CommandBtnHPWidth * Ratio)
	InfoPanelCtrl[Side][CmdSlotID].HP:setSize(hpLen, CommandBtnHPHeight)
	InfoPanelCtrl[Side][CmdSlotID].HP:setFillColor(HPRatioToHexColorStr(Ratio))
end

function SetCmdBtnBP(Side, CmdSlotID, Value, MaxValue)
	--XCLOG("OK IN SetCmdBtnBP .. Value:" .. tostring(Value) .. " MaxValue:" .. tostring(MaxValue) .. " Side:" .. Side  .. " CmdSlotID:" .. CmdSlotID)
	local obj = nil
	local Pos = CmdIndexToPos(CmdSlotID)
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end 	
	if obj == nil then
		--XCLOG("OK IN SetCmdBtnBP return .. Pos:" .. Pos)
		return
	end
	
	Value = int(Value)
	if Value > MaxValue or MaxValue == 999 then
		Value = MaxValue
	end

	if Side == kSideOurSide then
		OurTeam[Pos].BP = Value
	else
		BattleInfo[0].EnemyInfo[Pos].BP = Value
	end
	
	local bpSize = CommandBtnHPWidth * Value / MaxValue
	if bpSize == 0 then
		bpSize = 2
	end
	InfoPanelCtrl[Side][CmdSlotID].BP:setSize(bpSize, CommandBtnHPHeight)
end

function SetCmdBtnDeadState(Side, CmdSlotID)
	--XCLOG("OK IN SetCmdBtnDeadState ... Side:" .. " CmdSlotID:" .. CmdSlotID)
	InfoPanelCtrl[Side][CmdSlotID].AbnormalDead:setHide(false) 
	SetCmdBtnBP(Side, CmdSlotID, 0, 1)
	InfoPanelCtrl[Side][CmdSlotID].Frame:enableBrightnessDecay(0.45)
end

function SetCmdBtnPressedState(Side, CmdSlotID)
	InfoPanelCtrl[Side][CmdSlotID].AbnormalDead:setHide(true) 
	CommandBtnState[Side][CmdSlotID] = kCmdSlotStatePressed
end

function SetCmdBtnEnabledState(Side, CmdSlotID)
	InfoPanelCtrl[Side][CmdSlotID].AbnormalDead:setHide(true) 
	CommandBtnState[Side][CmdSlotID] = kCmdSlotStateEnabled
	InfoPanelCtrl[Side][CmdSlotID].Frame:disableBrightnessDecay()
end

function InfoPanelInitialization()
	InfoPanelCtrl[kSideOurSide] 	= {}
	InfoPanelCtrl[kSideOurSide][kPosition0] = {}
	InfoPanelCtrl[kSideOurSide][kPosition1] = {}
	InfoPanelCtrl[kSideOurSide][kPosition2] = {}
	InfoPanelCtrl[kSideOurSide][kPosition3] = {}
	InfoPanelCtrl[kSideOurSide][kPosition4] = {}
	
	InfoPanelCtrl[kSideOurSide][kPosition0].CloseFrame = MainFrame_VSPanelFrame_O_c1
	InfoPanelCtrl[kSideOurSide][kPosition1].CloseFrame = MainFrame_VSPanelFrame_O_c2
	InfoPanelCtrl[kSideOurSide][kPosition2].CloseFrame = MainFrame_VSPanelFrame_O_c3
	InfoPanelCtrl[kSideOurSide][kPosition3].CloseFrame = MainFrame_VSPanelFrame_O_c4
	InfoPanelCtrl[kSideOurSide][kPosition4].CloseFrame = MainFrame_VSPanelFrame_O_c5
	
	InfoPanelCtrl[kSideOurSide][kPosition0].HeadBg = MainFrame_VSPanelFrame_O_1_HeadBg
	InfoPanelCtrl[kSideOurSide][kPosition1].HeadBg = MainFrame_VSPanelFrame_O_2_HeadBg
	InfoPanelCtrl[kSideOurSide][kPosition2].HeadBg = MainFrame_VSPanelFrame_O_3_HeadBg
	InfoPanelCtrl[kSideOurSide][kPosition3].HeadBg = MainFrame_VSPanelFrame_O_4_HeadBg
	InfoPanelCtrl[kSideOurSide][kPosition4].HeadBg = MainFrame_VSPanelFrame_O_5_HeadBg
	
	InfoPanelCtrl[kSideOurSide][kPosition0].HeadIcon = MainFrame_VSPanelFrame_O_1_HeadIcon
	InfoPanelCtrl[kSideOurSide][kPosition1].HeadIcon = MainFrame_VSPanelFrame_O_2_HeadIcon
	InfoPanelCtrl[kSideOurSide][kPosition2].HeadIcon = MainFrame_VSPanelFrame_O_3_HeadIcon
	InfoPanelCtrl[kSideOurSide][kPosition3].HeadIcon = MainFrame_VSPanelFrame_O_4_HeadIcon
	InfoPanelCtrl[kSideOurSide][kPosition4].HeadIcon = MainFrame_VSPanelFrame_O_5_HeadIcon
	
	InfoPanelCtrl[kSideOurSide][kPosition0].StarLevel = MainFrame_VSPanelFrame_O_1_StarLevel
	InfoPanelCtrl[kSideOurSide][kPosition1].StarLevel = MainFrame_VSPanelFrame_O_2_StarLevel
	InfoPanelCtrl[kSideOurSide][kPosition2].StarLevel = MainFrame_VSPanelFrame_O_3_StarLevel
	InfoPanelCtrl[kSideOurSide][kPosition3].StarLevel = MainFrame_VSPanelFrame_O_4_StarLevel
	InfoPanelCtrl[kSideOurSide][kPosition4].StarLevel = MainFrame_VSPanelFrame_O_5_StarLevel
	
	InfoPanelCtrl[kSideOurSide][kPosition0].HeadFrame = MainFrame_VSPanelFrame_O_1_HeadFrame
	InfoPanelCtrl[kSideOurSide][kPosition1].HeadFrame = MainFrame_VSPanelFrame_O_2_HeadFrame
	InfoPanelCtrl[kSideOurSide][kPosition2].HeadFrame = MainFrame_VSPanelFrame_O_3_HeadFrame
	InfoPanelCtrl[kSideOurSide][kPosition3].HeadFrame = MainFrame_VSPanelFrame_O_4_HeadFrame
	InfoPanelCtrl[kSideOurSide][kPosition4].HeadFrame = MainFrame_VSPanelFrame_O_5_HeadFrame
	
	InfoPanelCtrl[kSideOurSide][kPosition0].Frame = MainFrame_VSPanelFrame_O_1
	InfoPanelCtrl[kSideOurSide][kPosition1].Frame = MainFrame_VSPanelFrame_O_2
	InfoPanelCtrl[kSideOurSide][kPosition2].Frame = MainFrame_VSPanelFrame_O_3
	InfoPanelCtrl[kSideOurSide][kPosition3].Frame = MainFrame_VSPanelFrame_O_4
	InfoPanelCtrl[kSideOurSide][kPosition4].Frame = MainFrame_VSPanelFrame_O_5
			
	InfoPanelCtrl[kSideOurSide][kPosition0].AbnormalDead = MainFrame_VSPanelFrame_O_1_Dead
	InfoPanelCtrl[kSideOurSide][kPosition1].AbnormalDead = MainFrame_VSPanelFrame_O_2_Dead
	InfoPanelCtrl[kSideOurSide][kPosition2].AbnormalDead = MainFrame_VSPanelFrame_O_3_Dead
	InfoPanelCtrl[kSideOurSide][kPosition3].AbnormalDead = MainFrame_VSPanelFrame_O_4_Dead
	InfoPanelCtrl[kSideOurSide][kPosition4].AbnormalDead = MainFrame_VSPanelFrame_O_5_Dead
	
	InfoPanelCtrl[kSideOurSide][kPosition0].Element = MainFrame_VSPanelFrame_O_1_Pro
	InfoPanelCtrl[kSideOurSide][kPosition1].Element = MainFrame_VSPanelFrame_O_2_Pro
	InfoPanelCtrl[kSideOurSide][kPosition2].Element = MainFrame_VSPanelFrame_O_3_Pro
	InfoPanelCtrl[kSideOurSide][kPosition3].Element = MainFrame_VSPanelFrame_O_4_Pro
	InfoPanelCtrl[kSideOurSide][kPosition4].Element = MainFrame_VSPanelFrame_O_5_Pro
	
	InfoPanelCtrl[kSideOurSide][kPosition0].HP = MainFrame_VSPanelFrame_O_1_HP
	InfoPanelCtrl[kSideOurSide][kPosition1].HP = MainFrame_VSPanelFrame_O_2_HP
	InfoPanelCtrl[kSideOurSide][kPosition2].HP = MainFrame_VSPanelFrame_O_3_HP
	InfoPanelCtrl[kSideOurSide][kPosition3].HP = MainFrame_VSPanelFrame_O_4_HP
	InfoPanelCtrl[kSideOurSide][kPosition4].HP = MainFrame_VSPanelFrame_O_5_HP
		
	InfoPanelCtrl[kSideOurSide][kPosition0].BP = MainFrame_VSPanelFrame_O_1_BP
	InfoPanelCtrl[kSideOurSide][kPosition2].BP = MainFrame_VSPanelFrame_O_3_BP
	InfoPanelCtrl[kSideOurSide][kPosition1].BP = MainFrame_VSPanelFrame_O_2_BP
	InfoPanelCtrl[kSideOurSide][kPosition3].BP = MainFrame_VSPanelFrame_O_4_BP
	InfoPanelCtrl[kSideOurSide][kPosition4].BP = MainFrame_VSPanelFrame_O_5_BP
	
	InfoPanelCtrl[kSideOurSide][kPosition0].BPFlash1 = MainFrame_VSPanelFrame_O_1_BPFlash1
	InfoPanelCtrl[kSideOurSide][kPosition1].BPFlash1 = MainFrame_VSPanelFrame_O_2_BPFlash1
	InfoPanelCtrl[kSideOurSide][kPosition2].BPFlash1 = MainFrame_VSPanelFrame_O_3_BPFlash1
	InfoPanelCtrl[kSideOurSide][kPosition3].BPFlash1 = MainFrame_VSPanelFrame_O_4_BPFlash1
	InfoPanelCtrl[kSideOurSide][kPosition4].BPFlash1 = MainFrame_VSPanelFrame_O_5_BPFlash1
	
	InfoPanelCtrl[kSideOurSide][kPosition0].BPFlash2 = MainFrame_VSPanelFrame_O_1_BPFlash2
	InfoPanelCtrl[kSideOurSide][kPosition1].BPFlash2 = MainFrame_VSPanelFrame_O_2_BPFlash2
	InfoPanelCtrl[kSideOurSide][kPosition2].BPFlash2 = MainFrame_VSPanelFrame_O_3_BPFlash2
	InfoPanelCtrl[kSideOurSide][kPosition3].BPFlash2 = MainFrame_VSPanelFrame_O_4_BPFlash2
	InfoPanelCtrl[kSideOurSide][kPosition4].BPFlash2 = MainFrame_VSPanelFrame_O_5_BPFlash2
	
	InfoPanelCtrl[kSideOurSide][kPosition0].SpeedFrame = MainFrame_VSPanelFrame_O_SpeedFrame1
	InfoPanelCtrl[kSideOurSide][kPosition1].SpeedFrame = MainFrame_VSPanelFrame_O_SpeedFrame2
	InfoPanelCtrl[kSideOurSide][kPosition2].SpeedFrame = MainFrame_VSPanelFrame_O_SpeedFrame3
	InfoPanelCtrl[kSideOurSide][kPosition3].SpeedFrame = MainFrame_VSPanelFrame_O_SpeedFrame4
	InfoPanelCtrl[kSideOurSide][kPosition4].SpeedFrame = MainFrame_VSPanelFrame_O_SpeedFrame5
	
	InfoPanelCtrl[kSideOurSide][kPosition0].SpeedValue = MainFrame_VSPanelFrame_O_SpeedValue1
	InfoPanelCtrl[kSideOurSide][kPosition1].SpeedValue = MainFrame_VSPanelFrame_O_SpeedValue2
	InfoPanelCtrl[kSideOurSide][kPosition2].SpeedValue = MainFrame_VSPanelFrame_O_SpeedValue3
	InfoPanelCtrl[kSideOurSide][kPosition3].SpeedValue = MainFrame_VSPanelFrame_O_SpeedValue4
	InfoPanelCtrl[kSideOurSide][kPosition4].SpeedValue = MainFrame_VSPanelFrame_O_SpeedValue5

	InfoPanelCtrl[kSideOurSide][kPosition0].PetSkillIndicator = MainFrame_VSPanelFrame_O_1_PetSkillBuff
	InfoPanelCtrl[kSideOurSide][kPosition1].PetSkillIndicator = MainFrame_VSPanelFrame_O_2_PetSkillBuff
	InfoPanelCtrl[kSideOurSide][kPosition2].PetSkillIndicator = MainFrame_VSPanelFrame_O_3_PetSkillBuff
	InfoPanelCtrl[kSideOurSide][kPosition3].PetSkillIndicator = MainFrame_VSPanelFrame_O_4_PetSkillBuff
	InfoPanelCtrl[kSideOurSide][kPosition4].PetSkillIndicator = MainFrame_VSPanelFrame_O_5_PetSkillBuff

	
	InfoPanelCtrl[kSideEnemySide] 	= {}
	InfoPanelCtrl[kSideEnemySide][kPosition0] = {}
	InfoPanelCtrl[kSideEnemySide][kPosition1] = {}
	InfoPanelCtrl[kSideEnemySide][kPosition2] = {}
	InfoPanelCtrl[kSideEnemySide][kPosition3] = {}
	InfoPanelCtrl[kSideEnemySide][kPosition4] = {}
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].CloseFrame = MainFrame_VSPanelFrame_E_c1
	InfoPanelCtrl[kSideEnemySide][kPosition1].CloseFrame = MainFrame_VSPanelFrame_E_c2
	InfoPanelCtrl[kSideEnemySide][kPosition2].CloseFrame = MainFrame_VSPanelFrame_E_c3
	InfoPanelCtrl[kSideEnemySide][kPosition3].CloseFrame = MainFrame_VSPanelFrame_E_c4
	InfoPanelCtrl[kSideEnemySide][kPosition4].CloseFrame = MainFrame_VSPanelFrame_E_c5
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].HeadBg = MainFrame_VSPanelFrame_E_1_HeadBg
	InfoPanelCtrl[kSideEnemySide][kPosition1].HeadBg = MainFrame_VSPanelFrame_E_2_HeadBg
	InfoPanelCtrl[kSideEnemySide][kPosition2].HeadBg = MainFrame_VSPanelFrame_E_3_HeadBg
	InfoPanelCtrl[kSideEnemySide][kPosition3].HeadBg = MainFrame_VSPanelFrame_E_4_HeadBg
	InfoPanelCtrl[kSideEnemySide][kPosition4].HeadBg = MainFrame_VSPanelFrame_E_5_HeadBg
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].HeadIcon = MainFrame_VSPanelFrame_E_1_HeadIcon
	InfoPanelCtrl[kSideEnemySide][kPosition1].HeadIcon = MainFrame_VSPanelFrame_E_2_HeadIcon
	InfoPanelCtrl[kSideEnemySide][kPosition2].HeadIcon = MainFrame_VSPanelFrame_E_3_HeadIcon
	InfoPanelCtrl[kSideEnemySide][kPosition3].HeadIcon = MainFrame_VSPanelFrame_E_4_HeadIcon
	InfoPanelCtrl[kSideEnemySide][kPosition4].HeadIcon = MainFrame_VSPanelFrame_E_5_HeadIcon
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].StarLevel = MainFrame_VSPanelFrame_E_1_StarLevel
	InfoPanelCtrl[kSideEnemySide][kPosition1].StarLevel = MainFrame_VSPanelFrame_E_2_StarLevel
	InfoPanelCtrl[kSideEnemySide][kPosition2].StarLevel = MainFrame_VSPanelFrame_E_3_StarLevel
	InfoPanelCtrl[kSideEnemySide][kPosition3].StarLevel = MainFrame_VSPanelFrame_E_4_StarLevel
	InfoPanelCtrl[kSideEnemySide][kPosition4].StarLevel = MainFrame_VSPanelFrame_E_5_StarLevel
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].HeadFrame = MainFrame_VSPanelFrame_E_1_HeadFrame
	InfoPanelCtrl[kSideEnemySide][kPosition1].HeadFrame = MainFrame_VSPanelFrame_E_2_HeadFrame
	InfoPanelCtrl[kSideEnemySide][kPosition2].HeadFrame = MainFrame_VSPanelFrame_E_3_HeadFrame
	InfoPanelCtrl[kSideEnemySide][kPosition3].HeadFrame = MainFrame_VSPanelFrame_E_4_HeadFrame
	InfoPanelCtrl[kSideEnemySide][kPosition4].HeadFrame = MainFrame_VSPanelFrame_E_5_HeadFrame
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].Frame = MainFrame_VSPanelFrame_E_1
	InfoPanelCtrl[kSideEnemySide][kPosition1].Frame = MainFrame_VSPanelFrame_E_2
	InfoPanelCtrl[kSideEnemySide][kPosition2].Frame = MainFrame_VSPanelFrame_E_3
	InfoPanelCtrl[kSideEnemySide][kPosition3].Frame = MainFrame_VSPanelFrame_E_4
	InfoPanelCtrl[kSideEnemySide][kPosition4].Frame = MainFrame_VSPanelFrame_E_5		
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].AbnormalDead = MainFrame_VSPanelFrame_E_1_Dead
	InfoPanelCtrl[kSideEnemySide][kPosition1].AbnormalDead = MainFrame_VSPanelFrame_E_2_Dead
	InfoPanelCtrl[kSideEnemySide][kPosition2].AbnormalDead = MainFrame_VSPanelFrame_E_3_Dead
	InfoPanelCtrl[kSideEnemySide][kPosition3].AbnormalDead = MainFrame_VSPanelFrame_E_4_Dead
	InfoPanelCtrl[kSideEnemySide][kPosition4].AbnormalDead = MainFrame_VSPanelFrame_E_5_Dead
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].Element = MainFrame_VSPanelFrame_E_1_Pro
	InfoPanelCtrl[kSideEnemySide][kPosition1].Element = MainFrame_VSPanelFrame_E_2_Pro
	InfoPanelCtrl[kSideEnemySide][kPosition2].Element = MainFrame_VSPanelFrame_E_3_Pro
	InfoPanelCtrl[kSideEnemySide][kPosition3].Element = MainFrame_VSPanelFrame_E_4_Pro
	InfoPanelCtrl[kSideEnemySide][kPosition4].Element = MainFrame_VSPanelFrame_E_5_Pro
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].HP = MainFrame_VSPanelFrame_E_1_HP
	InfoPanelCtrl[kSideEnemySide][kPosition1].HP = MainFrame_VSPanelFrame_E_2_HP
	InfoPanelCtrl[kSideEnemySide][kPosition2].HP = MainFrame_VSPanelFrame_E_3_HP
	InfoPanelCtrl[kSideEnemySide][kPosition3].HP = MainFrame_VSPanelFrame_E_4_HP
	InfoPanelCtrl[kSideEnemySide][kPosition4].HP = MainFrame_VSPanelFrame_E_5_HP
			
	InfoPanelCtrl[kSideEnemySide][kPosition0].BP = MainFrame_VSPanelFrame_E_1_BP
	InfoPanelCtrl[kSideEnemySide][kPosition1].BP = MainFrame_VSPanelFrame_E_2_BP
	InfoPanelCtrl[kSideEnemySide][kPosition2].BP = MainFrame_VSPanelFrame_E_3_BP
	InfoPanelCtrl[kSideEnemySide][kPosition3].BP = MainFrame_VSPanelFrame_E_4_BP
	InfoPanelCtrl[kSideEnemySide][kPosition4].BP = MainFrame_VSPanelFrame_E_5_BP
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].BPFlash1 = MainFrame_VSPanelFrame_E_1_BPFlash1
	InfoPanelCtrl[kSideEnemySide][kPosition1].BPFlash1 = MainFrame_VSPanelFrame_E_2_BPFlash1
	InfoPanelCtrl[kSideEnemySide][kPosition2].BPFlash1 = MainFrame_VSPanelFrame_E_3_BPFlash1
	InfoPanelCtrl[kSideEnemySide][kPosition3].BPFlash1 = MainFrame_VSPanelFrame_E_4_BPFlash1
	InfoPanelCtrl[kSideEnemySide][kPosition4].BPFlash1 = MainFrame_VSPanelFrame_E_5_BPFlash1
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].BPFlash2 = MainFrame_VSPanelFrame_E_1_BPFlash2
	InfoPanelCtrl[kSideEnemySide][kPosition1].BPFlash2 = MainFrame_VSPanelFrame_E_2_BPFlash2
	InfoPanelCtrl[kSideEnemySide][kPosition2].BPFlash2 = MainFrame_VSPanelFrame_E_3_BPFlash2
	InfoPanelCtrl[kSideEnemySide][kPosition3].BPFlash2 = MainFrame_VSPanelFrame_E_4_BPFlash2
	InfoPanelCtrl[kSideEnemySide][kPosition4].BPFlash2 = MainFrame_VSPanelFrame_E_5_BPFlash2
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].SpeedFrame = MainFrame_VSPanelFrame_E_SpeedFrame1
	InfoPanelCtrl[kSideEnemySide][kPosition1].SpeedFrame = MainFrame_VSPanelFrame_E_SpeedFrame2
	InfoPanelCtrl[kSideEnemySide][kPosition2].SpeedFrame = MainFrame_VSPanelFrame_E_SpeedFrame3
	InfoPanelCtrl[kSideEnemySide][kPosition3].SpeedFrame = MainFrame_VSPanelFrame_E_SpeedFrame4
	InfoPanelCtrl[kSideEnemySide][kPosition4].SpeedFrame = MainFrame_VSPanelFrame_E_SpeedFrame5
	
	InfoPanelCtrl[kSideEnemySide][kPosition0].SpeedValue = MainFrame_VSPanelFrame_E_SpeedValue1
	InfoPanelCtrl[kSideEnemySide][kPosition1].SpeedValue = MainFrame_VSPanelFrame_E_SpeedValue2
	InfoPanelCtrl[kSideEnemySide][kPosition2].SpeedValue = MainFrame_VSPanelFrame_E_SpeedValue3
	InfoPanelCtrl[kSideEnemySide][kPosition3].SpeedValue = MainFrame_VSPanelFrame_E_SpeedValue4
	InfoPanelCtrl[kSideEnemySide][kPosition4].SpeedValue = MainFrame_VSPanelFrame_E_SpeedValue5

	InfoPanelCtrl[kSideEnemySide][kPosition0].PetSkillIndicator = MainFrame_VSPanelFrame_E_1_PetSkillBuff
	InfoPanelCtrl[kSideEnemySide][kPosition1].PetSkillIndicator = MainFrame_VSPanelFrame_E_2_PetSkillBuff
	InfoPanelCtrl[kSideEnemySide][kPosition2].PetSkillIndicator = MainFrame_VSPanelFrame_E_3_PetSkillBuff
	InfoPanelCtrl[kSideEnemySide][kPosition3].PetSkillIndicator = MainFrame_VSPanelFrame_E_4_PetSkillBuff
	InfoPanelCtrl[kSideEnemySide][kPosition4].PetSkillIndicator = MainFrame_VSPanelFrame_E_5_PetSkillBuff

	
	CommandBtnState					= {}
	CommandBtnState[kSideOurSide] 	= {}
	CommandBtnState[kSideEnemySide] = {}
	
	CommandBtnState[kSideOurSide][0] = kCmdBtnStateDisabled
	CommandBtnState[kSideOurSide][1] = kCmdBtnStateDisabled
	CommandBtnState[kSideOurSide][2] = kCmdBtnStateDisabled
	CommandBtnState[kSideOurSide][3] = kCmdBtnStateDisabled
	CommandBtnState[kSideOurSide][4] = kCmdBtnStateDisabled
	
	CommandBtnState[kSideEnemySide][0] = kCmdBtnStateDisabled
	CommandBtnState[kSideEnemySide][1] = kCmdBtnStateDisabled
	CommandBtnState[kSideEnemySide][2] = kCmdBtnStateDisabled
	CommandBtnState[kSideEnemySide][3] = kCmdBtnStateDisabled
	CommandBtnState[kSideEnemySide][4] = kCmdBtnStateDisabled

	InfoPanelCtrlFramePos[kSideOurSide] = {}
	InfoPanelCtrlFramePos[kSideOurSide][kPosition0] = {};InfoPanelCtrlFramePos[kSideOurSide][kPosition0].x = MainFrame_VSPanelFrame_O_1:getX();InfoPanelCtrlFramePos[kSideOurSide][kPosition0].y = MainFrame_VSPanelFrame_O_1:getY();
	InfoPanelCtrlFramePos[kSideOurSide][kPosition1] = {};InfoPanelCtrlFramePos[kSideOurSide][kPosition1].x = MainFrame_VSPanelFrame_O_2:getX();InfoPanelCtrlFramePos[kSideOurSide][kPosition1].y = MainFrame_VSPanelFrame_O_2:getY();
	InfoPanelCtrlFramePos[kSideOurSide][kPosition2] = {};InfoPanelCtrlFramePos[kSideOurSide][kPosition2].x = MainFrame_VSPanelFrame_O_3:getX();InfoPanelCtrlFramePos[kSideOurSide][kPosition2].y = MainFrame_VSPanelFrame_O_3:getY();
	InfoPanelCtrlFramePos[kSideOurSide][kPosition3] = {};InfoPanelCtrlFramePos[kSideOurSide][kPosition3].x = MainFrame_VSPanelFrame_O_4:getX();InfoPanelCtrlFramePos[kSideOurSide][kPosition3].y = MainFrame_VSPanelFrame_O_4:getY();
	InfoPanelCtrlFramePos[kSideOurSide][kPosition4] = {};InfoPanelCtrlFramePos[kSideOurSide][kPosition4].x = MainFrame_VSPanelFrame_O_5:getX();InfoPanelCtrlFramePos[kSideOurSide][kPosition4].y = MainFrame_VSPanelFrame_O_5:getY();

	InfoPanelCtrlFramePos[kSideEnemySide] = {}
	InfoPanelCtrlFramePos[kSideEnemySide][kPosition0] = {};InfoPanelCtrlFramePos[kSideEnemySide][kPosition0].x = MainFrame_VSPanelFrame_E_1:getX();InfoPanelCtrlFramePos[kSideEnemySide][kPosition0].y = MainFrame_VSPanelFrame_E_1:getY();
	InfoPanelCtrlFramePos[kSideEnemySide][kPosition1] = {};InfoPanelCtrlFramePos[kSideEnemySide][kPosition1].x = MainFrame_VSPanelFrame_E_2:getX();InfoPanelCtrlFramePos[kSideEnemySide][kPosition1].y = MainFrame_VSPanelFrame_E_2:getY();
	InfoPanelCtrlFramePos[kSideEnemySide][kPosition2] = {};InfoPanelCtrlFramePos[kSideEnemySide][kPosition2].x = MainFrame_VSPanelFrame_E_3:getX();InfoPanelCtrlFramePos[kSideEnemySide][kPosition2].y = MainFrame_VSPanelFrame_E_3:getY();
	InfoPanelCtrlFramePos[kSideEnemySide][kPosition3] = {};InfoPanelCtrlFramePos[kSideEnemySide][kPosition3].x = MainFrame_VSPanelFrame_E_4:getX();InfoPanelCtrlFramePos[kSideEnemySide][kPosition3].y = MainFrame_VSPanelFrame_E_4:getY();
	InfoPanelCtrlFramePos[kSideEnemySide][kPosition4] = {};InfoPanelCtrlFramePos[kSideEnemySide][kPosition4].x = MainFrame_VSPanelFrame_E_5:getX();InfoPanelCtrlFramePos[kSideEnemySide][kPosition4].y = MainFrame_VSPanelFrame_E_5:getY();

	SpeedOffX = {}
	SpeedOffX[0] = {}
	SpeedOffX[0][0] = 34.5
	SpeedOffX[0][1] = 115.5
	SpeedOffX[0][2] = 196.5
	SpeedOffX[0][3] = 277.5
	SpeedOffX[0][4] = 358.5
	SpeedOffX[1] = {}
	SpeedOffX[1][0] = 34.5
	SpeedOffX[1][1] = 115.5
	SpeedOffX[1][2] = 196.5
	SpeedOffX[1][3] = 277.5
	SpeedOffX[1][4] = 358.5
end

-- *************************************************
-- CommandBtnBPFlash Functions
-- *************************************************

InfoPanelBPFlashTimer = nil
InfoPanelBPFlashTimerCount = 0

function InfoPanelBPFlashInitialization()
	InfoPanelBPFlashTimer = thisGroup:StoneTimerRegisterCallBack("InfoPanelBPFlashTimerFunction", 0.1, true)
	StoneTimerEnableTimer(InfoPanelBPFlashTimer)
end

function InfoPanelBPFlashTimerFunction(ft)
	InfoPanelBPFlashTimerCount = InfoPanelBPFlashTimerCount + 1
	for i = 0, 4 do
		local obj = OurTeam[i]
		local cmdindex = PosToCmdIndex(i)
		if obj ~= nil and obj.BP == obj.MaxBP and obj.MaxBP > 0 then
			InfoPanelCtrl[kSideOurSide][i].BP:setHide(true)
			if InfoPanelCtrl[kSideOurSide][i].BPFlash1:isHide() == false then
				InfoPanelCtrl[kSideOurSide][i].BPFlash1:setHide(true)
				InfoPanelCtrl[kSideOurSide][i].BPFlash2:setHide(false)
			else
				InfoPanelCtrl[kSideOurSide][i].BPFlash1:setHide(false)
				InfoPanelCtrl[kSideOurSide][i].BPFlash2:setHide(true)
			end
		else
			InfoPanelCtrl[kSideOurSide][i].BP:setHide(false)
			InfoPanelCtrl[kSideOurSide][i].BPFlash1:setHide(true)
			InfoPanelCtrl[kSideOurSide][i].BPFlash2:setHide(true)
		end
		InfoPanelCtrl[kSideOurSide][i].PetSkillIndicator:setImage(PetSkillIndicatorImg[int(InfoPanelBPFlashTimerCount % 4)])
	end

	if BattleInfo[0] ~= nil then
		for i = 0, 4 do
			local obj = BattleInfo[0].EnemyInfo[i]
			local cmdindex = PosToCmdIndex(i)
			if obj ~= nil and obj.BP == obj.MaxBP and obj.MaxBP > 0 then
				InfoPanelCtrl[kSideEnemySide][i].BP:setHide(true)
				if InfoPanelCtrl[kSideEnemySide][i].BPFlash1:isHide() == false then
					InfoPanelCtrl[kSideEnemySide][i].BPFlash1:setHide(true)
					InfoPanelCtrl[kSideEnemySide][i].BPFlash2:setHide(false)
				else
					InfoPanelCtrl[kSideEnemySide][i].BPFlash1:setHide(false)
					InfoPanelCtrl[kSideEnemySide][i].BPFlash2:setHide(true)
				end
			else
				InfoPanelCtrl[kSideEnemySide][i].BP:setHide(false)
				InfoPanelCtrl[kSideEnemySide][i].BPFlash1:setHide(true)
				InfoPanelCtrl[kSideEnemySide][i].BPFlash2:setHide(true)
			end
			InfoPanelCtrl[kSideEnemySide][i].PetSkillIndicator:setImage(PetSkillIndicatorImg[int(InfoPanelBPFlashTimerCount % 4)])
		end
	end
end


function PosToEnemyObj(Pos)
	local obj = nil
	for i = 0, 4 do
		obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.Pos == Pos then
			return obj
		end
	end
	return nil
end

function PosToOurTeamObj(Pos)
	local obj = nil
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.Pos == Pos then
			return obj
		end
	end
	return nil
end




-- *************************************************
-- Battle Functions
-- *************************************************


function BattleFunctionInitialization()
	BattleFunctionReset()
end

function BattleFunctionReset()

end

function RoleStandOnPoint(RoleObj, Side, PointNum)
	local x, y = StandPointToXY(Side, PointNum)
    RoleObj.BaseView:setPosition(x - RoleObj.RoleView.FootPosX, y - RoleObj.RoleView.FootPosY)
end

function RoleStandOnXY(RoleInstance, X, Y)
	local standY = Y - RoleInstance.FootPosY
	RoleInstance.BaseView:setPosition(X - RoleInstance.FootPosX, standY)
end


function StandPointToXY(Side, PointNum)
	local x = 0
	local y = 0
	if Side == kSideOurSide then
		x = BattleFieldOurPosition[PointNum].x
		y = BattleFieldOurPosition[PointNum].y
	else
		x = BattleFieldEnemyPosition[PointNum].x
		y = BattleFieldEnemyPosition[PointNum].y
	end
	return x, y
end

function AutoDecideEnemyPosByHatred()
	local et 	= BattleInfo[0].EnemyInfo
	local obj 	= nil
	local ht 	= HatredTable[kSideEnemySide]
	local pt 	= nil
	local pl 	= 0
	local p 	= -1
	for i = 1, 5 do
		pt = ht[i].Pos
		pl = #pt
		if pl > 0 then
			if pl == 1 then
				p = pt[1]
				obj = et[p]
				if obj ~= nil and obj.BeingShown == true then
					--XCLOG("OK IN AutoDecideEnemyPosByHatred 1 RESULT:" .. p)
					return p
				end
			else
				local t = {}
				for k = 1, pl do
					p = pt[k]
					obj = et[p]
					if obj ~= nil and obj.BeingShown == true then
						table.insert(t, p)
					end
				end
				local tpl = #t
				if tpl > 0 then
					local r = randNum(tpl)
					--XCLOG("OK IN AutoDecideEnemyPosByHatred N RESULT:" .. t[r+1] .. " total:" .. pl)
					return t[r+1] 
				end
			end
		end
	end
	--XCLOG("OK IN AutoDecideEnemyPosByHatred  RESULT:nil")
	return nil
end

function AutoDecideOurTeamPosByHatred()
	local obj 	= nil
	local ht 	= HatredTable[kSideOurSide]
	local pt 	= nil
	local pl 	= 0
	local p 	= -1
	for i = 1, 5 do
		pt = ht[i].Pos
		pl = #pt
		if pl > 0 then
			if pl == 1 then
				p = pt[1]
				obj = OurTeam[p]
				if obj ~= nil and obj.BeingShown == true then
					--XCLOG("OK IN AutoDecideOurTeamPosByHatred  RESULT:" .. p)
					return p
				end
			else
				local t = {}
				for k = 1, pl do
					p = pt[k]
					obj = OurTeam[p]
					if obj ~= nil and obj.BeingShown == true then
						table.insert(t, p)
					end
				end
				local tpl = #t
				if tpl > 0 then
					local r = randNum(tpl)
					--XCLOG("OK IN AutoDecideOurTeamPosByHatred  RESULT:" .. t[r+1])
					return t[r+1] 
				end
			end
		end
	end
	--XCLOG("OK IN AutoDecideOurTeamPosByHatred  RESULT:nil")
	return nil
end

function AutoDecideEnemyPos()
	local t 	= {}
	local c 	= 0
	local et 	= BattleInfo[0].EnemyInfo
	local obj 	= nil
	for i = 0, 4 do
		obj = et[i]
		if obj ~= nil and obj.BeingShown == true then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		return t[randNum(c)]
	else
		return nil
	end
end

function AutoDecideEnemyPos2(candidateList)
	local t 	= {}
	local c 	= 0
	local et 	= candidateList
	local obj 	= nil
	if et == nil then
		return
	end
	for i = 0, 4 do
		if et[i] ~= nil then
			obj = BattleInfo[0].EnemyInfo[et[i]]
			if obj ~= nil and obj.BeingShown == true then
				t[c] = et[i]
				c = c + 1
			end
		end
	end
	if c > 0 then
		return t[randNum(c)]
	else
		return nil
	end
end

function AutoDecideOurTeamPos()
	local t 	= {}
	local c 	= 0
	local obj 	= nil
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		return t[randNum(c)]
	else
		return nil
	end
end

function AutoDecideOurTeamPos2(candidateList)
	local t 	= {}
	local c 	= 0
	local obj 	= nil
	local et 	= candidateList
	if et == nil then
		return
	end
	for i = 0, 4 do
		if et[i] ~= nil then
			obj = OurTeam[et[i]]
			if obj ~= nil and obj.BeingShown == true then
				t[c] = et[i]
				c = c + 1
			end
		end
	end
	if c > 0 then
		return t[randNum(c)]
	else
		return nil
	end
end

function AutoSelectPos(Side, Num)
	local t 	= {}
	local c 	= 1
	local et 	= nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[0].EnemyInfo
	end
	local obj	= nil
	for i = 0, 5 do
		obj = et[i]
		if obj ~= nil and obj.BeingShown == true then
			t[c] = i
			c = c + 1
		end
	end
	local tl = c - 1
	if Num > tl then
		Num = tl
	end
	local t1 = {}
	local p = 0
	for i = 1, Num do
		p = randNum(tl) + 1
		while t[p] < 0 do
			p = randNum(tl) + 1
		end
		table.insert(t1, t[p])
		t[p] = -1
	end
	return t1
end

function AutoSelectNotFullHPPos(Side, Num)--随机选择未满血的武侠
	local t 	= {}
	local c 	= 1
	local et 	= nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[0].EnemyInfo
	end
	local obj	= nil
	for i = 0, 5 do
		obj = et[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
			----XCLOG("i..." .. i .. "...obj.HP.." .. obj.HP.. "...obj.MaxHP..." .. obj.MaxHP)
			t[c] = i
			c = c + 1
		end
	end
	if c == 1 then
		for i = 0, 5 do
			obj = et[i]
			if obj ~= nil and obj.BeingShown == true then
				t[c] = i
				c = c + 1
			end
		end
	end
	
	local tl = c - 1
	if Num > tl then
		Num = tl
	end
	local t1 = {}
	local p = 0
	for i = 1, Num do
		p = randNum(tl) + 1
		while t[p] < 0 do
			p = randNum(tl) + 1
		end
		table.insert(t1, t[p])
		t[p] = -1
	end
	return t1
end
-- *************************************************
-- Attack Damage Particles FX  Functions
-- *************************************************
function PlayEnemyDamageParticleFX(aPos, bPos, FXID)
	local aObj = OurTeam[aPos]
	PlayDamageParticleFX(kSideEnemySide, bPos, FXID)
end

function PlayOurDamageParticleFX(aPos, bPos, FXID)
	local aObj = BattleInfo[0].EnemyInfo[aPos]
	PlayDamageParticleFX(kSideOurSide, bPos, FXID)
end

function PlayTatalEnemyDamageParticleFX(Pos, FXID)
	PlayTotalDamageParticleFX(kSideEnemySide, 0, FXID)
end

function PlayTatalOurDamageParticleFX(Pos, FXID)
	PlayTotalDamageParticleFX(kSideOurSide, 0, FXID)
end





-- *************************************************
-- Attack Damage Functions
-- *************************************************


ElementVSTable 					= {}
ElementVSTable[kElementFire] 	= {}
ElementVSTable[kElementWater] 	= {}
ElementVSTable[kElementThunder] = {}
ElementVSTable[kElementLight] 	= {}
ElementVSTable[kElementDark] 	= {}

ElementVSTable[kElementFire][kElementFire] 		= 0
ElementVSTable[kElementFire][kElementWater] 	= -1
ElementVSTable[kElementFire][kElementThunder] 	= 1
ElementVSTable[kElementFire][kElementLight] 	= 0
ElementVSTable[kElementFire][kElementDark] 		= 0

ElementVSTable[kElementWater][kElementFire] 	= 1
ElementVSTable[kElementWater][kElementWater] 	= 0
ElementVSTable[kElementWater][kElementThunder] 	= -1
ElementVSTable[kElementWater][kElementLight] 	= 0
ElementVSTable[kElementWater][kElementDark] 	= 0

ElementVSTable[kElementThunder][kElementFire] 		= -1
ElementVSTable[kElementThunder][kElementWater] 		= 1
ElementVSTable[kElementThunder][kElementThunder] 	= 0
ElementVSTable[kElementThunder][kElementLight] 		= 0
ElementVSTable[kElementThunder][kElementDark] 		= 0

ElementVSTable[kElementLight][kElementFire] 	= 0
ElementVSTable[kElementLight][kElementWater] 	= 0
ElementVSTable[kElementLight][kElementThunder] 	= 0
ElementVSTable[kElementLight][kElementLight] 	= 0
ElementVSTable[kElementLight][kElementDark] 	= 1

ElementVSTable[kElementDark][kElementFire] 		= 0
ElementVSTable[kElementDark][kElementWater] 	= 0
ElementVSTable[kElementDark][kElementThunder] 	= 0
ElementVSTable[kElementDark][kElementLight] 	= 1
ElementVSTable[kElementDark][kElementDark] 		= 0

ElementVSFactorTable = {}
--ElementVSFactorTable[0] = 0.5
--ElementVSFactorTable[1] = 1.0
--ElementVSFactorTable[2] = 1.5
ElementVSFactorTable[0] = 1.0
ElementVSFactorTable[1] = 1.0
ElementVSFactorTable[2] = 1.0

--单次伤害=1*MAX（（攻击*技能系数-防御），0.05*攻击*技能系数）*IF（暴击，（1.5+暴击伤害加成），1）*合击伤害加成系数*元素属性相克系数*连击中占权重；注：普通攻击技能系数为1
function CalculateB2EActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor)
	--XCLOG("OK IN CalculateB2EActualDamagePoint CriticalFactor:" .. CriticalFactor .. " SparkFactor:" .. SparkFactor .. " ElementVSFactor:" .. ElementVSFactor .. " BatterFactor:" .. BatterFactor )
	local aPos = aObj.Pos
	--XCLOG("OK IN CalculateB2EActualDamagePoint aPos:" .. aPos)
	local SkillFactor = 1.0
	local BaseFactor = 1.0 
	
	local AtkBase = aObj.Attrib.ATK_POINT
	local AtkExt  = aObj.Attrib.ATK_ADD
	--XCLOG("OK IN CalculateB2EActualDamagePoint AtkBase:" .. AtkBase .. " AtkExt:" .. AtkExt)
	AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, kSideOurSide, aPos)
	local AtkExtRateBuff = GetBuffInfo(kBuffEffectTypeAtkPercentage, kSideOurSide, aPos)
	if AtkExtRateBuff ~= nil then
		AtkExt = AtkExt + AtkExtRateBuff
	end
	local Atk 		= AtkBase * AtkExt + ExtraTeamCheerUpAttribs.AtkPoint
	--XCLOG("OK IN CalculateB2EActualDamagePoint Atk:" .. Atk)
	local AttackTypeIndex = CurrentOurAttackType[aPos]
	--XCLOG("OK IN CalculateB2EActualDamagePoint AttackTypeIndex:" .. AttackTypeIndex)
	if AttackTypeIndex == kActionIDAttack then
		Atk = Atk * aObj.SkillInfo.effectValue
		--XCLOG("OK IN CalculateB2EActualDamagePoint kActionIDAttack aObj.SkillInfo.effectValue:" .. aObj.SkillInfo.effectValue .. " Atk:" .. Atk)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		Atk = Atk * aObj.BigSkillInfo.effectValue
		--XCLOG("OK IN CalculateB2EActualDamagePoint kActionIDBurstAttack aObj.BigSkillInfo.effectValue:" .. aObj.BigSkillInfo.effectValue .. " Atk:" .. Atk)
	end
	
	local DefBase = bObj.Attrib.DEF_POINT
	local DefExt  = bObj.Attrib.DEF_ADD
	DefBase = DefBase + GetBuffInfo(kBuffEffectTypeDef, kSideEnemySide, bObj.Pos)
	local DefExtRateBuff = GetBuffInfo(kBuffEffectTypeDefPercentage, kSideEnemySide, bObj.Pos)
	if DefExtRateBuff ~= nil then
		DefExt = DefExt + DefExtRateBuff
	end
	local Def		= DefBase * DefExt + RivalExtraTeamCheerUpAttribs.DefPoint
	
	local part11 	= (Atk * SkillFactor - Def)
	local part12 	= 0.05 * Atk * SkillFactor
	local part1 	= math.max(part11, part12)
	
	local dmgReduce = bObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideEnemySide, bObj.Pos) / 100)
	local absDamage = aObj.AbsDamage + GetBuffInfo(kBuffEffectTypeAbsDmg, kSideOurSide, aPos)
	--XCLOG("OK IN CalculateB2EActualDamagePoint   dmgReduce:" .. tostring(dmgReduce) .. " absDamage:" .. tostring(absDamage))
	if dmgReduce == nil then
		dmgReduce = 0
	end
	if absDamage == nil then
		absDamage = 0
	end
	if dmgReduce > 1 then
		dmgReduce = 1
	end
	return (BaseFactor * part1 * CriticalFactor * SparkFactor * ElementVSFactorTable[ElementVSFactor] * BatterFactor * (1.0 - dmgReduce) + absDamage) * PVPDmgCtrlFactor
end

function CalculateE2BActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor)
	--XCLOG("OK IN CalculateE2BActualDamagePoint CriticalFactor:" .. CriticalFactor .. " SparkFactor:" .. SparkFactor .. " ElementVSFactor:" .. ElementVSFactor .. " BatterFactor:" .. BatterFactor )
	local aPos = aObj.Pos
	local SkillFactor = 1.0
	local BaseFactor = 1.0 
	
	local AtkBase = aObj.Attrib.ATK_POINT
	local AtkExt  = aObj.Attrib.ATK_ADD
	AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, kSideEnemySide, aPos)
	local AtkExtRateBuff = GetBuffInfo(kBuffEffectTypeAtkPercentage, kSideEnemySide, aPos)
	if AtkExtRateBuff ~= nil then
		AtkExt = AtkExt + AtkExtRateBuff
	end
	local Atk		= AtkBase * AtkExt + RivalExtraTeamCheerUpAttribs.AtkPoint
	local AttackTypeIndex = CurrentEnemyAttackType[aPos]
	if AttackTypeIndex == kActionIDAttack then
		Atk = Atk * aObj.SkillInfo.effectValue
	elseif AttackTypeIndex == kActionIDBurstAttack then
		Atk = Atk * aObj.BigSkillInfo.effectValue
	end
	
	local DefBase = bObj.Attrib.DEF_POINT
	local DefExt  = bObj.Attrib.DEF_ADD
	DefBase = DefBase + GetBuffInfo(kBuffEffectTypeDef, kSideOurSide, bObj.Pos)
	local DefExtRateBuff = GetBuffInfo(kBuffEffectTypeDefPercentage, kSideOurSide, bObj.Pos)
	if DefExtRateBuff ~= nil then
		DefExt = DefExt + DefExtRateBuff
	end
	local Def 		= DefBase * DefExt + ExtraTeamCheerUpAttribs.DefPoint
	
	local part11 	= (Atk * SkillFactor - Def)
	local part12 	= 0.05 * Atk * SkillFactor
	local part1 	= math.max(part11, part12)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part11 " .. part11)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part12 " .. part12)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part1 " .. part1)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " ElementVSFactor " .. ElementVSFactor)
	
	local dmgReduce = bObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideOurSide, bObj.Pos) / 100)
	local absDamage = aObj.AbsDamage + GetBuffInfo(kBuffEffectTypeAbsDmg, kSideEnemySide, aPos)
	--XCLOG("OK IN CalculateE2BActualDamagePoint   dmgReduce:" .. tostring(dmgReduce) .. " absDamage:" .. tostring(absDamage))
	if dmgReduce == nil then
		dmgReduce = 0
	end
	if absDamage == nil then
		absDamage = 0
	end
	if dmgReduce > 1 then
		dmgReduce = 1
	end
	return (BaseFactor * part1 * CriticalFactor * SparkFactor * ElementVSFactorTable[ElementVSFactor] * BatterFactor * (1.0 - dmgReduce) + absDamage) * PVPDmgCtrlFactor
end

function ShowEnemyDamage(aPos, bPos, isCritical, isSpark)
	local aObj = OurTeam[aPos]
	local bObj = BattleInfo[0].EnemyInfo[bPos]
	if aObj == nil or bObj == nil or bObj.BeingShown == false then
		return
	end
	local ElementVSFactor = ElementVSTable[aObj.Element][bObj.Element] + 1
	local CriticalFactor 	= 1.0
	if isCritical == true then
		CriticalFactor = aObj.CriticalDmg
		local CriticalDmgBuff = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, kSideOurSide, aPos) / 100
		CriticalFactor = CriticalFactor + CriticalDmgBuff
	end
	local SparkFactor	= 1.0
	if isSpark == true then
		SparkFactor = 1.5
	end
	
	local BatterIndex, BatterFirstIndex = BatterAttackGetAttackNum(kSideOurSide, aPos, bPos)
	local BatterFactor = 0
	if BatterIndex > 0 then
		local AttackTypeIndex = CurrentOurAttackType[aPos]
		if AttackTypeIndex == kActionIDAttack then
			BatterFactor = aObj.SkillInfo.batterWeight[BatterIndex] / 100
		elseif AttackTypeIndex == kActionIDBurstAttack then
			BatterFactor = aObj.BigSkillInfo.batterWeight[BatterIndex] / 100
		end
	else
		--XCLOG("OK IN ShowEnemyDamage  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. BatterIndex)
	end
	
	local DamageHP = math.ceil(CalculateB2EActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor))
	--XCLOG("OK IN fuck ShowEnemyDamage " .. aObj.DisplayName .. " 打 " .. bObj.DisplayName .. " 连击:" .. BatterIndex .. " DamageHP " .. DamageHP)
	BattleStatsRecordNewAttack(kSideOurSide, aPos, DamageHP)
	if DamageHP <= 0 then
		DamageHP = 0
	end
	
	local X, Y = HPShowGetLastPos(kSideEnemySide, bPos)
	if BatterFirstIndex == BatterIndex then
		X, Y = StandPointToXY(kSideEnemySide, bPos)
		Y = Y - bObj.RoleView.FootPosY / 2
		X = X - 15
	end
	
	local angle = randNum(60) + 60
	if randNum(100) < 35 then
		angle = randNum(240) + 60
	end
	local dis	= randNum(18) + 12
	local rad	= math.rad(angle)
	
	X = X + int(math.cos(rad) * dis)
	Y = Y - int(math.sin(rad) * dis)
		
    local Size = kHPShowDamageSizeM
    if isCritical then
    	Size = kHPShowDamageSizeL
    end
    HPShowSetLastPos(kSideEnemySide, bPos, X, Y)
	ShowHP(DamageHP, X, Y, Size, true)
	ShowInfoPanelAtkDmgIndicator(kSideEnemySide, bPos, DamageHP)
	EnemyTeamDropHP(bPos, DamageHP)

	EnemyRandomAttackDrop(bObj, X, Y, aObj)
end

function EnemyRandomAttackDrop(EnemyObj, X, Y, aObj)
	--XCLOG("OK IN EnemyRandomAttackDrop ...")
	local RandomNum = 0
	local ItemStr = ""
	local ItemID = 0
	local ItemInfoTable = nil
	local ItemImgFilePath = ""
	local ItemType = 0
	local DropSlot = nil
	local dcMax = 0
	local Amount = 0
	local DropPosibilityDecay = 1.0
	if CurrentOurAttackType[aObj.Pos] == kActionIDBurstAttack and aObj.BigSkillTargetNum > 1 then
		DropPosibilityDecay = 0.2		-- 群攻时掉落几率降为原先1/5
	end

--  随机掉落心
	RandomNum = randNum(1000)
	if RandomNum <= 400 * DropPosibilityDecay then
		EnemyNewAttackDrop(kAttackDropTypeHeart, EnemyObj.Pos, X, Y, 1)
	end
	
--  随机掉落BP
--	RandomNum = randNum(1000)
--	if RandomNum <= 200 * DropPosibilityDecay then
--		EnemyNewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
--		EnemyNewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
--	elseif RandomNum <= 800 * DropPosibilityDecay then
--		EnemyNewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
--	end
end

function OurRandomAttackDrop(Obj, X, Y, aObj)
	--XCLOG("OK IN OurRandomAttackDrop ... ")
	local RandomNum = 0
	local ItemStr = ""
	local ItemID = 0
	local ItemInfoTable = nil
	local ItemImgFilePath = ""
	local ItemType = 0
	local DropSlot = nil
	local dcMax = 0
	local Amount = 0
	local DropPosibilityDecay = 1.0
	if CurrentEnemyAttackType[aObj.Pos] == kActionIDBurstAttack and aObj.BigSkillTargetNum > 1 then
		DropPosibilityDecay = 0.2		-- 群攻时掉落几率降为原先1/5
	end

--  随机掉落心
	RandomNum = randNum(1000)
	if RandomNum <= 400 * DropPosibilityDecay then
		OurNewAttackDrop(kAttackDropTypeHeart, Obj.Pos, X, Y, 1)
	end
	
--  随机掉落BP
--	RandomNum = randNum(1000)
--	if RandomNum <= 200 * DropPosibilityDecay then
--		OurNewAttackDrop(kAttackDropTypeBP, Obj.Pos, X, Y, 1)
--		OurNewAttackDrop(kAttackDropTypeBP, Obj.Pos, X, Y, 1)
--	elseif RandomNum <= 800 * DropPosibilityDecay then
--		OurNewAttackDrop(kAttackDropTypeBP, Obj.Pos, X, Y, 1)
--	end
end

function ShowOurDamage(aPos, bPos, isCritical, isSpark)
	--XCLOG("OK IN ShowOurDamage " )
	local aObj = BattleInfo[0].EnemyInfo[aPos]
	local bObj = OurTeam[bPos]
	if aObj == nil or bObj == nil or bObj.BeingShown == false then
		return
	end
	local ElementVSFactor = ElementVSTable[aObj.Element][bObj.Element] + 1
	local CriticalFactor 	= 1.0
	if isCritical == true then
		CriticalFactor = aObj.CriticalDmg
		local CriticalDmgBuff = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, kSideEnemySide, aPos) / 100
		CriticalFactor = CriticalFactor + CriticalDmgBuff
	end
	
	local SparkFactor	= 1.0
	if isSpark == true then
		SparkFactor = 1.5
	end
	
	local BatterIndex, BatterFirstIndex = BatterAttackGetAttackNum(kSideEnemySide, aPos, bPos)	
	local BatterFactor = 0
	if BatterIndex > 0 then
		--XCLOG("OK IN ShowOurDamage  BatterIndex:" .. BatterIndex)
		local AttackTypeIndex = CurrentEnemyAttackType[aPos]
		if AttackTypeIndex == kActionIDAttack then
			BatterFactor = aObj.SkillInfo.batterWeight[BatterIndex] / 100
		elseif AttackTypeIndex == kActionIDBurstAttack then
			BatterFactor = aObj.BigSkillInfo.batterWeight[BatterIndex] / 100
		end
	else
		--XCLOG("OK IN ShowOurDamage  BatterIndex Error!!!" .. " BatterIndex:" .. BatterIndex)
	end
	local DamageHP 	= math.ceil(CalculateE2BActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor))
	--XCLOG("OK IN fuck ShowOurDamage " .. aObj.DisplayName .. " 打 " .. bObj.DisplayName .. " 连击:" .. BatterIndex .. " BatterFactor:" .. BatterFactor .. " DamageHP " .. DamageHP)
	BattleStatsRecordNewAttack(kSideEnemySide, aPos, DamageHP)
	if DamageHP <= 0 then
		DamageHP = 0
	end
	local X, Y = HPShowGetLastPos(kSideOurSide, bPos)
	if BatterFirstIndex == BatterIndex then
		X, Y = StandPointToXY(kSideOurSide, bPos)
		Y = Y - bObj.RoleView.FootPosY / 2
		X = X - 15
	end	
	
	local angle = randNum(60) + 60
	if randNum(100) < 35 then
		angle = randNum(240) + 60
	end
	local dis	= randNum(18) + 12
	local rad	= math.rad(angle)
	
	X = X + int(math.cos(rad) * dis)
	Y = Y - int(math.sin(rad) * dis)
		
    local Size = kHPShowDamageSizeM
    if isCritical then
    	Size = kHPShowDamageSizeL
    end
    HPShowSetLastPos(kSideOurSide, bPos, X, Y)
	ShowHP(DamageHP, X, Y, Size, true)
	ShowInfoPanelAtkDmgIndicator(kSideOurSide, bPos, DamageHP)
	OurTeamDropHP(bPos, DamageHP)
	
	OurRandomAttackDrop(bObj, X, Y, aObj)
end

function PlayEnemyBodyShake(aPos, bPos)
--	--XCLOG("OK IN PlayEnemyBodyShake")
	local Obj = BattleInfo[0].EnemyInfo[bPos]
	if Obj ~= nil and Obj.HP > 0 then
		RoleShakeByDamage(Obj.RoleView)
	end
end

function PlayOurBodyShake(aPos, bPos)
--	--XCLOG("OK IN PlayEnemyBodyShake")
	local Obj = OurTeam[bPos]
	if Obj ~= nil and Obj.HP > 0 then
		RoleShakeByDamage(Obj.RoleView)
	end
end

function RoleShakeByDamage(RoleInstance)
	local v 	= RoleInstance.MainView
	v:setPositionTrans(5, 20, 0, 0, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function OurTeamDropHP(Pos, Value)
	local bObj = OurTeam[Pos]
	if bObj.HP <= 0 then
		bObj.HP = 0
		return
	end
	local r = bObj.RoleView
	RoleShakeByDamage(r)
	bObj.HP = bObj.HP - Value
	local CmdSlotID = PosToCmdIndex(Pos)
	if bObj.HP <= 0 then
		bObj.HP = 0
		GoToHeaven(r)
		SetCmdBtnDeadState(kSideOurSide, CmdSlotID)
	end
	SetCmdBtnHP(kSideOurSide, CmdSlotID, bObj.HP, bObj.MaxHP)
end

function EnemyTeamDropHP(Pos, Value)
	local eObj = BattleInfo[0].EnemyInfo[Pos]
	if eObj.HP <= 0 then
		eObj.HP = 0
		return
	end
	local r = eObj.RoleView
	RoleShakeByDamage(r)
	eObj.HP = eObj.HP - Value
	local CmdSlotID = PosToCmdIndex(Pos)
	if eObj.HP <= 0 then
		eObj.HP = 0
		GoToHell(r)
		SetCmdBtnDeadState(kSideEnemySide, CmdSlotID)
	end
	SetCmdBtnHP(kSideEnemySide, CmdSlotID, eObj.HP, eObj.MaxHP)
end

function GoToHeavenAndGoToHell()
	local obj = nil
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP <= 0 and obj.BeingShown == true then
			GoToHeaven(obj.RoleView)
		end
	end
	for i = 0, 4 do
		obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.HP <= 0 and obj.BeingShown == true then
			GoToHell(obj.RoleView)
		end
	end
end

function GoToHeaven(RoleInstance)
	local v = RoleInstance.MainView
	if v:isHide() == true then
		return
	end
	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	OurTeam[Pos].BeingShown = false
	SmartHideBuffIcon(kSideOurSide, Pos)
	HideAbnormalStatusIndicator(kSideOurSide, Pos)
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans1", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 2.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans2", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans3", "AfterGoToHeaven", Pos, kBattleMainIUGroupID)
	OurTeam[Pos].MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	DeleteBuffByPos(kSideOurSide, Pos)
end

function GoToHeavenTrans1(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setRenderScaleX(c)
end

function GoToHeavenTrans2(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setRenderScaleY(c)
end

function GoToHeavenTrans3(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setAlpha(c)
end

function AfterGoToHeaven(ft, c, ud)
	--XCLOG("OK IN AfterGoToHeaven .. POS:" .. ud)
	DecInProgressActionCount()
	local v = OurTeam[ud].BaseView
	v:setHide(true)
end

function GoToHell(RoleInstance)
	local v = RoleInstance.MainView
	if v:isHide() == true then
		return
	end
	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	BattleInfo[0].EnemyInfo[Pos].BeingShown = false
	SmartHideBuffIcon(kSideEnemySide, Pos)
	HideAbnormalStatusIndicator(kSideEnemySide, Pos)
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans1", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 2.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans2", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans3", "AfterGoToHell", Pos, kBattleMainIUGroupID)
	BattleInfo[0].EnemyInfo[Pos].MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function GoToHellTrans1(ft, c, ud)
	local v = BattleInfo[0].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleX(c)
end

function GoToHellTrans2(ft, c, ud)
	local v = BattleInfo[0].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleY(c)
end

function GoToHellTrans3(ft, c, ud)
	local v = BattleInfo[0].EnemyInfo[ud].RoleView.MainView
	v:setAlpha(c)
end

function AfterGoToHell(ft, c, ud)
	--XCLOG("OK IN AfterGoToHell .. POS:" .. ud)
	DecInProgressActionCount()
	local v = BattleInfo[0].EnemyInfo[ud].BaseView
	v:setHide(true)
end




-- *************************************************
-- HP Show Functions
-- *************************************************

HPShowDamageSizeScaleTable 	= {[0]=0.25, 0.45, 0.65, 0.75}
HPShowCureSizeScaleTable 	= {[0]=0.25, 0.45, 0.65, 0.75}

HPShowLastPosTable = {}

function HPShowInitialization()
	HPShowGCTimer = thisGroup:StoneTimerRegisterCallBack("HPShowGCTimerFunction", 2.0, true)
	HPShowContainer = MainFrame_VSFieldFrame_FL_HPLayer
	HPShowReset()
	StoneTimerEnableTimer(HPShowGCTimer)
	
	HPShowLastPosTable[kSideOurSide] = {}
	HPShowLastPosTable[kSideEnemySide] = {}
	
	for i = 0, 4 do
		HPShowLastPosTable[kSideOurSide][i] = {}
		HPShowLastPosTable[kSideOurSide][i].x = 0
		HPShowLastPosTable[kSideOurSide][i].y = 0
		
		HPShowLastPosTable[kSideEnemySide][i] = {}
		HPShowLastPosTable[kSideEnemySide][i].x = 0
		HPShowLastPosTable[kSideEnemySide][i].y = 0
	end
end

function HPShowReset()

end

function HPShowSetLastPos(Side, Pos, X , Y)
	HPShowLastPosTable[Side][Pos].x = X;
	HPShowLastPosTable[Side][Pos].y = Y;
end

function HPShowGetLastPos(Side, Pos)
	local t = HPShowLastPosTable[Side][Pos]
	return t.x, t.y
end

function HPShowGCTimerFunction()
	for i = 0, HPShowNum - 1 do
		local item = HPShowTable[i]
		if item ~= nil then
			if item.IsValid == false then
				HPShowContainer:deleteSubView(item.View:getTag())
				item.View = nil
				HPShowTable[i] = nil
			end
		end
	end
end

function ShowHP(value, X, Y, size, isDamage)
	--XCLOG("ok in ShowHP ... value:" .. tostring(value) .. " X:" .. tostring(X) .. " Y:" .. tostring(Y) .. " size:" .. tostring(size) .. " isDamage:" .. tostring(isDamage))
	if size > kHPShowDamageSizeL then
		--XCLOG("ShowHP ... RETURN")
		return
	end
	local FontType = "Battle-Damage64"
	if isDamage == false then
		--XCLOG("ShowHP ... isDamage == false")
		FontType = "Battle-Cure"
	end
	local index = FindABlankHPShowTableSlot()
	local baseview = AddView(HPShowContainer, index, X, Y, 120, 60, false, false)
	local subview = AddLabelView(baseview, "0", 0, 0, 120, 60, 0, FontType, 64, nil, false, value)
	
	HPShowTable[index] = {}
	HPShowTable[index].View = baseview
	HPShowTable[index].IsValid 		= true
	HPShowTable[index].ScaleDone 	= false
	HPShowTable[index].ShakeDone 	= false
	HPShowTable[index].FadeDone 	= false
	local ss = HPShowDamageSizeScaleTable[size - 1]
	local es = HPShowDamageSizeScaleTable[size]
	local st 		= {[0]=-1, 1}
	local offsetX 	= (randNum(30) + 40) * st[randNum(2)] * (size + 1)
	local offsetY 	= (randNum(15) + 20) * st[randNum(2)] * (size + 1)
	local sx 		= X + offsetX
	local sy 		= Y + offsetY
	baseview:setScaleTrans(ss, es, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, ANCHOR_CENTER, 0.2, 0.0, "", "", "OnHPShowScaleDone", index)
	baseview:setPositionTrans(sx, sy, X - 60 * es, Y - 30 * es, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "OnHPShowShakeDone", index, kBattleMainIUGroupID)	
end

function OnHPShowScaleDone(ft, count, ud)
	local item = HPShowTable[ud]
	if item ~= nil then
		item.ScaleDone = true
	end
end

function OnHPShowShakeDone(ft, count, ud)
	local item = HPShowTable[ud]
	if item ~= nil then
		item.ShakeDone = true
		item.View:setAlphaTrans(255, 0, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.5, 0.5, "", "", "OnHPShowFadeDone", ud, kBattleMainIUGroupID)
	end
end

function OnHPShowFadeDone(ft, count, ud)
	local item = HPShowTable[ud]
	if item ~= nil then
		item.FadeDone = true
		item.IsValid  = false
		item.View:setHide(true)
	end
end

function FindABlankHPShowTableSlot()
	for i = 0, HPShowNum - 1 do
		local item = HPShowTable[i]
		if item == nil then
			return i
		end
	end
	HPShowNum = HPShowNum + 1
	return HPShowNum - 1
end




-- *************************************************
-- DamageParticleFX Functions
-- *************************************************
kDamageParticleFXGeneralScale = 1.0
DPFXTable = {}
DPFXTable[kSideOurSide] = {}
DPFXTable[kSideEnemySide] = {}

function DamageParticleFXInitialization()
	for i = 0, 4 do
		DPFXTable[kSideOurSide][i] = {} 
		DPFXTable[kSideOurSide][i].BaseView 		= nil
		DPFXTable[kSideOurSide][i].FXView 			= nil
		DPFXTable[kSideOurSide][i].TotalBaseView 	= nil
		DPFXTable[kSideOurSide][i].TotalFXView 		= nil
		
		DPFXTable[kSideEnemySide][i] = {} 
		DPFXTable[kSideEnemySide][i].BaseView 		= nil
		DPFXTable[kSideEnemySide][i].FXView 		= nil
		DPFXTable[kSideEnemySide][i].TotalBaseView 	= nil
		DPFXTable[kSideEnemySide][i].TotalFXView 	= nil
	end
	DamageParticleFXReset()
end

function DamageParticleFXReset()
	
end


function AddDamageParticleFXView(side, pos, OffsetX, OffsetY)
	if DPFXTable[side][pos].BaseView ~= nil and DPFXTable[side][pos].FXView ~= nil then
		return
	end

	local X, Y = StandPointToXY(side, pos)
	local Y = Y - OffsetY + 5
	local bv = AddView(BFActionLayer, tostring(side)..tostring(pos), X, Y, 10, OffsetY, false, true)
	local fx = bv:addControl("ParticleView");
    fx:setTag("0")
    fx:setParticleViewUIGroup()
    fx:setSize(10,OffsetY)
    fx:setPosition(0, 0)
    fx:setHide(true)
    bv:setRenderScaleAnchor(ANCHOR_CENTER)
    if side == kSideOurSide then
    	bv:setRenderScaleX(-kDamageParticleFXGeneralScale)
    else
    	bv:setRenderScaleX(kDamageParticleFXGeneralScale)
    end
    bv:setNeedUpdateZbyUserData(true)
    bv:setUserDataForUpdateZ(OffsetY)
    bv:setPosition(X, Y)
    
    DPFXTable[side][pos].BaseView 	= bv
    DPFXTable[side][pos].FXView 	= fx
end

function AddTotalDamageParticleFXView(side, pos)
	--XCLOG("OK IN AddTotalDamageParticleFXView")
	if DPFXTable[side][pos].TotalBaseView ~= nil and DPFXTable[side][pos].TotalFXView ~= nil then
		--XCLOG("OK IN RETURN")
		return
	end
	local X, Y = StandPointToXY(side, 0)
	Y = Y + 5
	local bv = AddView(BFActionLayer, tostring(side)..tostring(pos), X, Y, 10, 10, false, true)
	local fx = bv:addControl("ParticleView");
    fx:setTag("0")
    fx:setParticleViewUIGroup()
    fx:setSize(10,10)
    fx:setPosition(0, 0)
    fx:setHide(true)
    bv:setRenderScaleAnchor(ANCHOR_CENTER)
    if side == kSideOurSide then
    	bv:setRenderScaleX(-kDamageParticleFXGeneralScale)
    else
    	bv:setRenderScaleX(kDamageParticleFXGeneralScale)
    end
    bv:setNeedUpdateZbyUserData(true)
    bv:setUserDataForUpdateZ(99999 + pos)
    bv:setPosition(X, Y)
    
    DPFXTable[side][pos].TotalBaseView 	= bv
    DPFXTable[side][pos].TotalFXView 	= fx
end


function PlayDamageParticleFX(side, pos, FXID)
	--XCLOG("OK IN PlayDamageParticleFX  SIDE:" .. side .. " pos:" .. pos)
	local bv = DPFXTable[side][pos].BaseView
	local fx = DPFXTable[side][pos].FXView
	if bv == nil or fx == nil then
		return
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(FXID)
    fx:setParticleLoop(1)
    if side == kSideOurSide then
		fx:setParticleCallbackWithUserData("OnOurDamageParticleFXPlayEnd", pos)
	else
		fx:setParticleCallbackWithUserData("OnEnemyDamageParticleFXPlayEnd", pos)
	end
end

function PlayTotalDamageParticleFX(side, pos, FXID)
	--XCLOG("OK IN PlayTotalDamageParticleFX pos:" .. pos .. " FXID:" .. FXID)
	local bv = DPFXTable[side][pos].TotalBaseView
	local fx = DPFXTable[side][pos].TotalFXView
	if bv == nil or fx == nil then
		return
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(FXID)
    fx:setParticleLoop(1)
    if side == kSideOurSide then
		fx:setParticleCallbackWithUserData("OnOurTotalDamageParticleFXPlayEnd", pos)
	else
		fx:setParticleCallbackWithUserData("OnEnemyTotalDamageParticleFXPlayEnd", pos)
	end
end

function OnEnemyTotalDamageParticleFXPlayEnd(view, pos)
	--XCLOG("OK IN OnEnemyTotalDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideEnemySide][pos].TotalBaseView
	local fx = DPFXTable[kSideEnemySide][pos].TotalFXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end

function OnOurTotalDamageParticleFXPlayEnd(view, pos)
	--XCLOG("OK IN OnOurTotalDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideOurSide][pos].TotalBaseView
	local fx = DPFXTable[kSideOurSide][pos].TotalFXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end



function OnEnemyDamageParticleFXPlayEnd(view, pos)
	--XCLOG("OK IN OnEnemyDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideEnemySide][pos].BaseView
	local fx = DPFXTable[kSideEnemySide][pos].FXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end

function OnOurDamageParticleFXPlayEnd(view, pos)
	--XCLOG("OK IN OnEnemyDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideOurSide][pos].BaseView
	local fx = DPFXTable[kSideOurSide][pos].FXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end

function SendRoleActionEventMessage(Role, EventStr)
--	--XCLOG("OK IN SendRoleActionEventMessage .. EventStr:" .. EventStr)
--  Duplication filter , not used
--  local wetTable = Split(EventStr,";")
--	local wetTableCount = #wetTable
--	local dryTable = {}
--	local dryTableNum = 0
--
--	local testflag = false
--	local tmpStr1 = ""
--	for i = 1, wetTableCount do
--		tmpStr1 = wetTable[i]
--		if tmpStr1 ~= "" then
--			testflag = false
--			for j = 1, dryTableNum do
--				if dryTable[j] == tmpStr1 then
--					testflag = true
--				end
--			end
--			if testflag == false then
--				dryTable[dryTableNum + 1] = tmpStr1
--				dryTableNum = dryTableNum + 1
--			end
--		end
--	end
--	local kvs = dryTable
--	local kvCount = dryTableNum

	local kvs = Split(EventStr,";")
	local kvCount = #kvs
	local kv
	for i = 1, kvCount do
		if kvs[i] ~= "" then
--			--XCLOG("OK IN kvs[i]:"..kvs[i])
			kv = Split(kvs[i], ":")
			local EventIDStr 	= kv[1]
			local ResIndexStr 	= kv[2]
--			--XCLOG("OK IN EventIDStr : " .. EventIDStr .. " ResIndexStr : " .. ResIndexStr)
			if EventIDStr ~= nil and ResIndexStr ~= nil then
				local EventID 	= tonumber(EventIDStr)
				local ResIndex 	= tonumber(ResIndexStr)		
				if EventID == kActionEventSingleDamage then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					if ResIndex < 0 then
						bos:writeByte(Role.TargetPos)
					else
						bos:writeByte(ResIndex)
					end
					local bin = OutputStreamToInputStream(bos)
					OnEventDamageHappened(bin)
					
				elseif EventID == kActionEventTotalDamage then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					local st = Split(ResIndexStr, ",")
					if st[1] ~= nil and st[2] ~= nil then
						local index 	= tonumber(st[1])
						local fxindex 	= tonumber(st[2])
--						--XCLOG("OK IN EventID == kActionEventTotalDamage index:" .. index .. " fxindex:" .. fxindex)
						if index < 0 then
							bos:writeByte(Role.TargetPos)
						else
							bos:writeByte(index)
						end
--						--XCLOG("OK IN RoleActionEventParticleFXTable[fxindex]：" .. RoleActionEventParticleFXTable[fxindex])
						bos:writeUTF8(RoleActionEventParticleFXTable[fxindex])
						local bin = OutputStreamToInputStream(bos)
						sendEvent(LOCAL_EVENT_ATTACK_PLAY_SINGLE_PARTICLE_FX, bin, "BattleMainFrame")
						OnEventPlaySingleDamageParticleFX(bin)
					end
					
				elseif EventID == kActionEventPlayParticleFX then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
--					--XCLOG("OK IN RoleActionEventParticleFXTable[fxindex]：" .. RoleActionEventParticleFXTable[fxindex])
					bos:writeUTF8(RoleActionEventParticleFXTable[ResIndex])
					local bin = OutputStreamToInputStream(bos)
					OnEventPlayDamageParticleFX(bin)
					
				elseif EventID == kActionEventPlaySound then
					PlaySoundEffect(SoundEffectIDTable[RoleActionEventSoundTable[ResIndex]], false)
					
				elseif EventID == kActionEventBodyShake then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					if ResIndex < 0 then
						bos:writeByte(Role.TargetPos)
					else
						bos:writeByte(ResIndex)
					end
					local bin = OutputStreamToInputStream(bos)
					OnEventBodyShake(bin)
					
				elseif EventID == kActionEventSingleBuf then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					bos:writeByte(Role.TargetPos)
					local bin = OutputStreamToInputStream(bos)
					OnEventAddBuff(bin)
					
				elseif EventID == kActionEventTotalBuf then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					local st = Split(ResIndexStr, ",")
					if st[1] ~= nil and st[2] ~= nil then
						local index 	= tonumber(st[1])
						local fxindex 	= tonumber(st[2])
						if index < 0 then
							bos:writeByte(Role.TargetPos)
						else
							bos:writeByte(index)
						end
						bos:writeUTF8(RoleActionEventParticleFXTable[fxindex])
						local bin = OutputStreamToInputStream(bos)
						OnEventPlayOurSingleParticleFX(bin)
					end
					
				elseif EventID == kActionEventPlayParticleFX2 then
					local bos = ByteArrayOutputStream()
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					bos:writeUTF8(RoleActionEventParticleFXTable[ResIndex])
					local bin = OutputStreamToInputStream(bos)
					OnEventPlayOurParticleFX(bin)
					
				end
			end
		end
	end
end

function StartOurAttack(AttackType, aPos, bPos)
	--XCLOG("OK IN StartOurAttack ... AttackType:" .. AttackType .. " aPos:" .. aPos)
	CurrentOurAttackType[aPos] = AttackType
	local RoleInstance 		= OurTeam[aPos].RoleView
	local ActionInstance
	if AttackType == kActionIDAttack then
		ActionInstance = RoleInstance.Actions[kActionIDAttack]
	else
		ActionInstance = RoleInstance.Actions[kActionIDBurstAttack]
	end	
	if AttackType == kActionIDBurstAttack then
		SetCmdBtnBP(kSideOurSide, PosToCmdIndex(aPos), 0, OurTeam[aPos].MaxBP)
	end
	if ActionInstance.AttackType == kAttackShowTypeMA then
		OurAttack(aPos, bPos)
	elseif ActionInstance.AttackType == kAttackShowTypeSA then
		OurAttackSA(aPos, bPos)
	elseif ActionInstance.AttackType == kAttackShowTypeDSA then
		OurAttackDSA(aPos, bPos)
	end
end

function TriggerOneEnemyAttack(AttackType, aPos, bPos)
	--XCLOG("OK IN TriggerOneEnemyAttack ... AttackType:" .. AttackType .. " aPos:" .. aPos)
	CurrentEnemyAttackType[aPos] = AttackType
	local RoleInstance 		= BattleInfo[0].EnemyInfo[aPos].RoleView	
	local ActionInstance
	if AttackType == kActionIDAttack then
		ActionInstance = RoleInstance.Actions[kActionIDAttack]
	else
		ActionInstance = RoleInstance.Actions[kActionIDBurstAttack]
	end	
	if AttackType == kActionIDBurstAttack then
		SetCmdBtnBP(kSideEnemySide, PosToCmdIndex(aPos), 0, BattleInfo[0].EnemyInfo[aPos].MaxBP)
	end
	if ActionInstance.AttackType == kAttackShowTypeMA then
		EnemyAttack(aPos, bPos)
	elseif ActionInstance.AttackType == kAttackShowTypeSA then
		EnemyAttackSA(aPos, bPos)
	elseif ActionInstance.AttackType == kAttackShowTypeDSA then
		EnemyAttackDSA(aPos, bPos)
	end
end

-- *************************************************************************************************************
-- Our Attack Functions --- DSA 
-- *************************************************************************************************************

function OurAttackDSA(OurPos, TargetPos)
--	--XCLOG("OK IN OurAttackDSA .. OurPos:" .. OurPos .. " TargetPos:" .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	
	local obj 	= OurTeam[OurPos]
	local role = obj.RoleView
	OurTeam[OurPos].RoleView.TargetPos = TargetPos
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentOurAttackType[OurPos]
	 
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BigBatterNum)
	end
	
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleAction(role, AttackTypeIndex)
	local endFrameNum = role.Actions[AttackTypeIndex].DF
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, 1, endFrameNum, nil, AttackActionEventDealer1DSA, AfterDisappear)
	obj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function AttackActionEventDealer1DSA(curFrame, fc, Role)
--	--XCLOG("OK IN AttackActionEventDealer1DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]	
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AfterDisappear(Role)
	local Pos = Role.Pos
	local obj = OurTeam[Pos]
	local rv = obj.BaseView
	local x2, y2 = StandPointToXY(kSideEnemySide, Role.TargetPos)
	x2 = x2 - Role.FootPosX + BattleInfo[0].EnemyInfo[Role.TargetPos].RoleView.CloseDistance
	y2 = y2 - Role.FootPosY + 5
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local Time = obj.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	rv:setPosition(x2, y2)
	local slot = Role.Actions[AttackTypeIndex]
	local beginFrameNum	= slot.DF + 1
	local endFrameNum	= slot.DF + slot.SF
	PlayRoleAction(Role, AttackTypeIndex, kActionPlayModeOnce, beginFrameNum, endFrameNum, nil, AttackActionEventDealer2DSA, AfterShow)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	CheckBurstAttackRestoreHP(kSideOurSide, Pos)
end

function AttackActionEventDealer2DSA(curFrame, fc, Role)
--	--XCLOG("OK IN AttackActionEventDealer2DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]	
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AfterShow(Role)
	local Pos 	= Role.Pos
	local obj 	= OurTeam[Pos]
	local rv 	= obj.BaseView	
	local x2, y2 = StandPointToXY(kSideOurSide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local Time = OurTeam[Pos].AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	rv:setPosition(x2, y2)	
	local slot = Role.Actions[AttackTypeIndex]
	local beginFrameNum	= slot.DF + slot.SF + 1
	local endFrameNum	= slot.WetFrameNum
	PlayRoleAction(Role, AttackTypeIndex, kActionPlayModeOnce, beginFrameNum, endFrameNum, nil, AttackActionEventDealer3DSA, AfterBackToPositionShow)
	obj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.1, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function AttackActionEventDealer3DSA(curFrame, fc, Role)
--	--XCLOG("OK IN AttackActionEventDealer3DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AfterBackToPositionShow(Role)
	local Pos 	= Role.Pos
	local obj 	= OurTeam[Pos]
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	--XCLOG("OK IN AfterBackToPositionShow .. POS:" .. Pos)
	DecInProgressActionCount()
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, Pos)
	-- InfoPanelHideAttacker(kSideOurSide, Pos)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	if CurrentOurAttackType[Pos] ~= kActionIDBurstAttack then
		RestoreOurBP(Pos, 5)
	end
end

-- *************************************************************************************************************
-- Our Attack Functions --- MA 
-- *************************************************************************************************************

function OurAttack(OurPos, TargetPos)
--	--XCLOG("OK IN OurAttack OurPos : " .. OurPos .. " TargetPos : " .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	local obj 	= OurTeam[OurPos]
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentOurAttackType[OurPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BigBatterNum)
	end
	
	local obj = OurTeam[OurPos]
	local role = obj.RoleView
	OurTeam[OurPos].RoleView.TargetPos = TargetPos
	local rv = obj.BaseView
	local x1, y1 = rv:getPosition()
	local x2, y2 = StandPointToXY(kSideEnemySide, TargetPos)
	x2 = x2 - role.FootPosX + BattleInfo[0].EnemyInfo[TargetPos].RoleView.CloseDistance + role.Actions[AttackTypeIndex].ExtraDistance
	y2 = y2 - role.FootPosY + 5
	local Time = OurTeam[OurPos].AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleMovingForward(role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, Time, 0.0, "", "AttackActionEventDealer1", "ShowAttackAction", OurPos, kBattleMainIUGroupID)	
end

function ShowAttackAction(ft, c, ud)
	local role = OurTeam[ud].RoleView
	HideRoleMovingForward(role)
	local AttackTypeIndex = CurrentOurAttackType[ud]
	ShowRoleAction(role, AttackTypeIndex)
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, -1, -1, nil, AttackActionEventDealer2, AfterAttack)
end

function AfterAttack(Role)
	local Pos = Role.Pos
	local obj = OurTeam[Pos]
	local rv = obj.BaseView
	local x1, y1 = rv:getPosition()
	local x2, y2 = StandPointToXY(kSideOurSide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local Time = obj.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleMovingBackward(Role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, Time * 0.7, 0.0, "", "AttackActionEventDealer3", "AfterInPosition", Pos, kBattleMainIUGroupID)
	CheckBurstAttackRestoreHP(kSideOurSide, Pos)
end

function AfterInPosition(ft, c, ud)
	--XCLOG("OK IN AfterInPosition .. POS:" .. ud)
	DecInProgressActionCount()
	local role = OurTeam[ud].RoleView
	HideRoleMovingBackward(role)
	ShowRoleAction(role, kActionIDStandBy)
	PlayRoleAction(role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, ud)
	-- InfoPanelHideAttacker(kSideOurSide, ud)
	if CurrentOurAttackType[ud] ~= kActionIDBurstAttack then
		RestoreOurBP(ud, 5)
	end
end

function AttackActionEventDealer1(ft, c, ud, fc)
	local fi		 	= fc + 1
	local RoleInsance	= OurTeam[ud].RoleView
	local RoleName 		= RoleInsance.RoleName
	local AttackTypeIndex = CurrentOurAttackType[ud]
	local t				= OurTeam[ud].AET[AttackTypeIndex]
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(RoleInsance, e)
	end
end

function AttackActionEventDealer2(curFrame, fc, Role)
	local Pos			= Role.Pos
	local RoleName 		= Role.RoleName
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local t				= OurTeam[Pos].AET[AttackTypeIndex]
	local fi		 	= fc + t.Sec1FrameNum + 1
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AttackActionEventDealer3(ft, c, ud)
end

-- *************************************************************************************************************
-- Our Attack Functions --- SA 
-- *************************************************************************************************************

function OurAttackSA(OurPos, TargetPos)
--	--XCLOG("OK IN OurAttackSA OurPos : " .. OurPos .. " TargetPos : " .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	local obj 	= OurTeam[OurPos]
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentOurAttackType[OurPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BigBatterNum)
	end
	
	local role = OurTeam[OurPos].RoleView
	OurTeam[OurPos].RoleView.TargetPos = TargetPos
	ShowRoleAction(role, AttackTypeIndex)
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, -1, -1, nil, AttackActionEventDealerSA1, AfterAttackSA)
	role.MainView:setDelayEvent(0.5, "OurAttackSADelayedRestoreHP", OurPos, kBattleMainIUGroupID)
end

function OurAttackSADelayedRestoreHP(ft, c, ud)
	CheckBurstAttackRestoreHP(kSideOurSide, ud)
end

function AttackActionEventDealerSA1(curFrame, fc, Role)
	local Pos			= Role.Pos
	local RoleName 		= Role.RoleName
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local t				= OurTeam[Pos].AET[AttackTypeIndex]
	local fi		 	= fc + t.Sec1FrameNum + 1
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AfterAttackSA(Role)
	--XCLOG("OK IN AfterInPosition .. POS:" .. Role.Pos)
	DecInProgressActionCount()
	local Pos = Role.Pos
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, Pos)
	-- InfoPanelHideAttacker(kSideOurSide, Pos)
	if CurrentOurAttackType[Pos] ~= kActionIDBurstAttack then
		RestoreOurBP(Pos, 5)
	end
end

function AttackActionEventDealerSA2(ft, c, ud)
end

-- *************************************************************************************************************
-- Enemy Attack Functions --- DSA 
-- *************************************************************************************************************

function EnemyAttackDSA(EnemyPos, TargetPos)
	DecreaseEnemyTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	local obj 	= BattleInfo[0].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BigBatterNum)
	end
	local ro	= BattleInfo[0].EnemyInfo[EnemyPos]
	local role 	= ro.RoleView
	BattleInfo[0].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleAction(role, AttackTypeIndex)
	local endFrameNum = role.Actions[AttackTypeIndex].DF
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, 1, endFrameNum, nil, EnemyAttackActionEventDealer1DSA, EnemyAfterDisappear)
	ro.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function EnemyAttackActionEventDealer1DSA(curFrame, fc, Role)
--	--XCLOG("OK IN EnemyAttackActionEventDealer1DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentEnemyAttackType[Pos]
	local t					= BattleInfo[0].EnemyInfo[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function EnemyAfterDisappear(Role)
--	--XCLOG("OK IN EnemyAfterDisappear .. 1")
	local Pos = Role.Pos
	local obj = BattleInfo[0].EnemyInfo[Pos]
	local rv = obj.BaseView
	local x2, y2 = StandPointToXY(kSideOurSide, Role.TargetPos)
	x2 = x2 - Role.FootPosX - OurTeam[Role.TargetPos].RoleView.CloseDistance
	y2 = y2 - Role.FootPosY + 5
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local Time = obj.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	rv:setPosition(x2, y2)
	local slot = Role.Actions[AttackTypeIndex]
	local beginFrameNum	= slot.DF + 1
	local endFrameNum	= slot.DF + slot.SF
	PlayRoleAction(Role, AttackTypeIndex, kActionPlayModeOnce, beginFrameNum, endFrameNum, nil, EnemyAttackActionEventDealer2DSA, EnemyAfterShow)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	CheckBurstAttackRestoreHP(kSideEnemySide, Pos)
end

function EnemyAttackActionEventDealer2DSA(curFrame, fc, Role)
--	--XCLOG("OK IN EnemyAttackActionEventDealer2DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentEnemyAttackType[Pos]
	local t					= BattleInfo[0].EnemyInfo[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function EnemyAfterShow(Role)
	local Pos 	= Role.Pos
	local obj 	= BattleInfo[0].EnemyInfo[Pos]
	local rv 	= obj.BaseView	
	local x2, y2 = StandPointToXY(kSideEnemySide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local Time = obj.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	rv:setPosition(x2, y2)	
	local slot = Role.Actions[AttackTypeIndex]
	local beginFrameNum	= slot.DF + slot.SF + 1
	local endFrameNum	= slot.WetFrameNum
	PlayRoleAction(Role, AttackTypeIndex, kActionPlayModeOnce, beginFrameNum, endFrameNum, nil, EnemyAttackActionEventDealer3DSA, EnemyAfterBackToPositionShow)
	obj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.1, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function EnemyAttackActionEventDealer3DSA(curFrame, fc, Role)
--	--XCLOG("OK IN EnemyAttackActionEventDealer3DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentEnemyAttackType[Pos]
	local t					= BattleInfo[0].EnemyInfo[Pos].AET[AttackTypeIndex]
	local fi		 		= curFrame
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function EnemyAfterBackToPositionShow(Role)
	local Pos 	= Role.Pos
	local obj 	= BattleInfo[0].EnemyInfo[Pos]
	--XCLOG("OK IN EnemyAfterBackToPositionShow .. POS:" .. Pos)
	DecInProgressActionCount()
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, Pos)
	-- InfoPanelHideAttacker(kSideEnemySide, Pos)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	if CurrentEnemyAttackType[Pos] ~= kActionIDBurstAttack then
		RestoreEnemyBP(Pos, 5)
	end
end

-- *************************************************************************************************************
-- Enemy Attack Functions --- MA 
-- *************************************************************************************************************
function EnemyAttack(EnemyPos, TargetPos)
--	--XCLOG("OK IN EnemyAttack EnemyPos : " .. EnemyPos .. " TargetPos : " .. TargetPos)
	DecreaseEnemyTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	local obj 	= BattleInfo[0].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false

	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BigBatterNum)
	end
	
	local ro	= BattleInfo[0].EnemyInfo[EnemyPos]
	local role 	= ro.RoleView
	BattleInfo[0].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
	local rv = ro.BaseView
	local x1, y1 = rv:getPosition()
	local x2, y2 = StandPointToXY(kSideOurSide, TargetPos)
	x2 = x2 - role.FootPosX - OurTeam[TargetPos].RoleView.CloseDistance - role.Actions[AttackTypeIndex].ExtraDistance
	y2 = y2 - role.FootPosY + 5
	local Time = ro.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleMovingForward(role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, Time, 0.0, "", "EnemyAttackActionEventDealer1", "ShowEnemyAttackAction", EnemyPos, kBattleMainIUGroupID)
end

function ShowEnemyAttackAction(ft, c, ud)
	local role = BattleInfo[0].EnemyInfo[ud].RoleView
	HideRoleMovingForward(role)
	local AttackTypeIndex = CurrentEnemyAttackType[ud]
	ShowRoleAction(role, AttackTypeIndex)
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, -1, -1, nil, EnemyAttackActionEventDealer2, AfterEnemyAttack)
end

function AfterEnemyAttack(Role)
	local Pos = Role.Pos
	local obj = BattleInfo[0].EnemyInfo[Pos]
	local rv = obj.BaseView
	local x1, y1 = rv:getPosition()
	local x2, y2 = StandPointToXY(kSideEnemySide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local Time = obj.AET[AttackTypeIndex].ActionSpeed
	if Time == nil or Time == 0 then
		Time = 0.2
	end
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleMovingBackward(Role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, Time * 0.7, 0.0, "", "EnemyAttackActionEventDealer3", "AfterEnemyInPosition", Pos, kBattleMainIUGroupID)
	CheckBurstAttackRestoreHP(kSideEnemySide, Pos)
end

function AfterEnemyInPosition(ft, c, ud)
	--XCLOG("OK IN AfterEnemyInPosition .. POS:" .. ud)
	DecInProgressActionCount()
	local role = BattleInfo[0].EnemyInfo[ud].RoleView
	HideRoleMovingBackward(role)
	ShowRoleAction(role, kActionIDStandBy)
	PlayRoleAction(role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, ud)
	-- InfoPanelHideAttacker(kSideEnemySide, ud)
	if CurrentEnemyAttackType[ud] ~= kActionIDBurstAttack then
		RestoreEnemyBP(ud, 5)
	end
end

function EnemyAttackActionEventDealer1(ft, c, ud, fc)
	local fi 			= fc + 1
	local ro 			= BattleInfo[0].EnemyInfo[ud]
	local RoleInsance	= ro.RoleView
	local RoleName 		= RoleInsance.RoleName
	local AttackTypeIndex = CurrentEnemyAttackType[ud]
	local t				= ro.AET[AttackTypeIndex]
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(RoleInsance, e)
	end
end

function EnemyAttackActionEventDealer2(curFrame, fc, Role)	
--	--XCLOG("OK IN EnemyAttackActionEventDealer2 ...")
	local Pos			= Role.Pos
	local RoleName 		= Role.RoleName
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local t				= BattleInfo[0].EnemyInfo[Pos].AET[AttackTypeIndex]
	local fi 			= fc + t.Sec1FrameNum + 1
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function EnemyAttackActionEventDealer3(ft, c, ud)
end

-- *************************************************************************************************************
-- Enemy Attack Functions --- SA 
-- *************************************************************************************************************

function EnemyAttackSA(EnemyPos, TargetPos)
--	--XCLOG("OK IN EnemyAttackSA EnemyPos : " .. EnemyPos .. " TargetPos : " .. TargetPos)
	DecreaseEnemyTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	local obj 	= BattleInfo[0].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false

	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[0].EnemyInfo[EnemyPos].BigBatterNum)
	end
	
	local role = BattleInfo[0].EnemyInfo[EnemyPos].RoleView
	BattleInfo[0].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
	ShowRoleAction(role, AttackTypeIndex)
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, -1, -1, nil, EnemyAttackActionEventDealerSA1, EnemyAfterAttackSA)
	role.MainView:setDelayEvent(0.5, "EnemyAttackSADelayedRestoreHP", EnemyPos, kBattleMainIUGroupID)
end

function EnemyAttackSADelayedRestoreHP(ft, c, ud)
	CheckBurstAttackRestoreHP(kSideEnemySide, ud)
end

function EnemyAttackActionEventDealerSA1(curFrame, fc, Role)
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentEnemyAttackType[Pos]
	local t					= BattleInfo[0].EnemyInfo[Pos].AET[AttackTypeIndex]
	local fi		 		= fc + t.Sec1FrameNum + 1
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function EnemyAfterAttackSA(Role)
	--XCLOG("OK IN EnemyAfterAttackSA .. POS:" .. Role.Pos)
	DecInProgressActionCount()
	local Pos = Role.Pos
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, Pos)
	-- InfoPanelHideAttacker(kSideEnemySide, Pos)
	if CurrentEnemyAttackType[Pos] ~= kActionIDBurstAttack then
		RestoreEnemyBP(Pos, 5)
	end
end

function EnemyAttackActionEventDealerSA2(ft, c, ud)
end



-- *************************************************************************************************************
-- Burst Attack Effect Functions ---
-- *************************************************************************************************************

function CheckBurstAttackRestoreHP(Side, Pos)
	----XCLOG("OK IN CheckBurstAttackRestoreHP .. Side:" .. Side .. " Pos:" .. Pos)
	if Side == kSideOurSide then		
		if CurrentOurAttackType[Pos] == kActionIDBurstAttack then
			local aObj = OurTeam[Pos]
			local bsi = aObj.BigSkillInfo
			if bsi ~= nil and bsi.effectType == 2 then
				local tn = bsi.targetNum
				local ev = bsi.effectValue
				if tn == 1 then
					RestoreOurHP2(Pos, int(ev * CalculateRecuPoint(Side, Pos)))
				elseif tn == 51 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..51  Side:" .. Side .. " t[i]" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 52 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..52 Side:" .. Side .. " t[i]" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 53 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..53  Side:" .. Side .. " t[i]:" .. t[i])
						RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 54 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..54  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 55 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..55 Side:" .. Side .. " t[i]:" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end				
				else
					for i = 0, 4 do
						aObj = OurTeam[i]
						if aObj ~= nil and aObj.BeingShown == true then
							RestoreOurHP2(i, int(ev * CalculateRecuPoint(Side, Pos))) -- 这里不能是i  ，因为技能回血要以放技能的角色的回复值来计算
						end
					end
				end
			end
		end	
	elseif Side == kSideEnemySide then
		if CurrentEnemyAttackType[Pos] == kActionIDBurstAttack then
			local aObj = BattleInfo[0].EnemyInfo[Pos]
			local bsi = aObj.BigSkillInfo
			if bsi ~= nil and bsi.effectType == 2 then
				local tn = bsi.targetNum
				local ev = bsi.effectValue
				if tn == 1 then
					RestoreEnemyHP2(Pos, int(ev * CalculateRecuPoint(Side, Pos)))
				elseif tn == 51 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[0].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..51  Side:" .. Side .. " t[i]" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 52 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[0].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..52 Side:" .. Side .. " t[i]" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 53 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[0].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..53  Side:" .. Side .. " t[i]:" .. t[i])
						RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 54 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[0].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..54  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end
				elseif tn == 55 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[0].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							----XCLOG("OK IN CheckBurstAttackRestoreHP ..55 Side:" .. Side .. " t[i]:" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(Side, Pos)))
						end
					end				
				elseif tn == 6 then
					for i = 0, 4 do
						aObj = BattleInfo[0].EnemyInfo[i]
						if aObj ~= nil and aObj.BeingShown == true then
							RestoreEnemyHP2(i, int(ev * CalculateRecuPoint(Side, Pos))) -- 这里不能是i  ，因为技能回血要以放技能的角色的回复值来计算
						end
					end
				end
			end
		end	
	end
end

function CalculateRecuPoint(Side, Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	elseif Side == kSideEnemySide then
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	if obj == nil then
		--XCLOG("OK IN CalculateRecuPoint obj = nil  return")
		return
	end
	local b1 = GetBuffInfo(kBuffEffectTypeRes, Side, Pos)
	local b2 = GetBuffInfo(kBuffEffectTypeResPercentage, Side, Pos)
	--XCLOG("OK IN CalculateRecuPoint Side:" .. Side .. " Pos:" .. Pos .. " buff1:" .. b1 .. " buff2:" .. b2)
	return (obj.RecuPoint + b1) * (obj.RecuPointAdd + b2) + obj.RecuPointExtra
end


-- *************************************************************************************************************
-- Our Burst Attack Cut In Functions 
-- *************************************************************************************************************
OurBurstAttackCutInMainView 			= nil
OurBurstAttackCutInParticleBgBaseView 	= nil
OurBurstAttackCutInParticleBgFXView		= nil
OurBurstAttackCutInPortraitBaseView 	= nil
OurBurstAttackCutInPortraitImgView		= nil
OurBurstAttackCutInView 				= nil
OurBurstAttackCutInNameBaseView			= nil
OurBurstAttackCutInNameImgView 			= nil

OurBurstAttackCutInPortraitBaseViewStandardPosX = 0
OurBurstAttackCutInPortraitBaseViewStandardPosY = 0
OurBurstAttackCutInViewStandardPosX = 0
OurBurstAttackCutInViewStandardPosY = 0
OurBurstAttackCutInNameBaseViewStandardPosX = 0
OurBurstAttackCutInNameBaseViewStandardPosY = 0

OurBurstAttackFinishedCallBackFunction = nil
OurBurstAttackFinishedCallBackFunctionParaA = 0
OurBurstAttackFinishedCallBackFunctionParaB = 0

OurPendingBurstAttackCutInListNum = 5
OurPendingBurstAttackCutInList = {}
OurPendingBurstAttackCutInListNextSlot = 0
OurCurrentPlayingBurstAttackCutInIndex = -1

OurBurstAttackCutInPlayFlowControl = false

OurBurstAttackCutInCurrentPortrait = ""
OurBurstAttackCutInCurrentSkillName = ""

BurstAttackCutInCurrentName = nil 

function OurBurstAttackCutInInitialization()
	OurBurstAttackCutInMainView 			= MainFrame_BurstAttackCutInB2E
	OurBurstAttackCutInParticleBgBaseView 	= MainFrame_BurstAttackCutInB2E_ParticleBg
	OurBurstAttackCutInParticleBgFXView		= MainFrame_BurstAttackCutInB2E_ParticleBg_FX
	OurBurstAttackCutInPortraitBaseView 	= MainFrame_BurstAttackCutInB2E_Portrait
	OurBurstAttackCutInPortraitImgView		= MainFrame_BurstAttackCutInB2E_Portrait_Img
	OurBurstAttackCutInView 				= MainFrame_BurstAttackCutInB2E_CutIn
	OurBurstAttackCutInNameBaseView			= MainFrame_BurstAttackCutInB2E_BurstAttackName
	OurBurstAttackCutInNameImgView 			= MainFrame_BurstAttackCutInB2E_BurstAttackName_Img
	
	OurBurstAttackCutInPortraitBaseViewStandardPosX 	= OurBurstAttackCutInPortraitBaseView:getX()
	OurBurstAttackCutInPortraitBaseViewStandardPosY 	= OurBurstAttackCutInPortraitBaseView:getY()
	OurBurstAttackCutInViewStandardPosX 				= OurBurstAttackCutInView:getX()
	OurBurstAttackCutInViewStandardPosY 				= OurBurstAttackCutInView:getY()
	OurBurstAttackCutInNameBaseViewStandardPosX			= OurBurstAttackCutInNameBaseView:getX()
	OurBurstAttackCutInNameBaseViewStandardPosY			= OurBurstAttackCutInNameBaseView:getY()
	
	OurPendingBurstAttackCutInListNum = 5
	OurPendingBurstAttackCutInList[0] = {}
	OurPendingBurstAttackCutInList[0].CallBackFunction = nil
	OurPendingBurstAttackCutInList[0].aPos		= 0
	OurPendingBurstAttackCutInList[0].bPos		= 0
	OurPendingBurstAttackCutInList[0].RoleInstance = nil
	OurPendingBurstAttackCutInList[1] = {}
	OurPendingBurstAttackCutInList[1].CallBackFunction = nil
	OurPendingBurstAttackCutInList[1].aPos		= 0
	OurPendingBurstAttackCutInList[1].bPos		= 0
	OurPendingBurstAttackCutInList[1].RoleInstance = nil
	OurPendingBurstAttackCutInList[2] = {}
	OurPendingBurstAttackCutInList[2].CallBackFunction = nil
	OurPendingBurstAttackCutInList[2].aPos		= 0
	OurPendingBurstAttackCutInList[2].bPos		= 0
	OurPendingBurstAttackCutInList[2].RoleInstance = nil
	OurPendingBurstAttackCutInList[3] = {}
	OurPendingBurstAttackCutInList[3].CallBackFunction = nil
	OurPendingBurstAttackCutInList[3].aPos		= 0
	OurPendingBurstAttackCutInList[3].bPos		= 0
	OurPendingBurstAttackCutInList[3].RoleInstance = nil
	OurPendingBurstAttackCutInList[4] = {}
	OurPendingBurstAttackCutInList[4].CallBackFunction = nil
	OurPendingBurstAttackCutInList[4].aPos		= 0
	OurPendingBurstAttackCutInList[4].bPos		= 0
	OurPendingBurstAttackCutInList[4].RoleInstance = nil
	
	OurPendingBurstAttackCutInListNextSlot = 0
	OurCurrentPlayingBurstAttackCutInIndex = -1
		
	OurBurstAttackCutInReset()
end

function OurBurstAttackCutInReset()
	OurBurstAttackCutInMainView:setHide(true)
end

function OurBurstAttackCanBeTriggered()
	if OurCurrentPlayingBurstAttackCutInIndex >= 0 then
		return false
	else
		return true
	end
end

function ShowOurBurstAttackCutIn(RoleInstance, CallBackFunctionWhenDone, aPos, bPos)
	--XCLOG("OK IN ShowOurBurstAttackCutIn")
	if OurCurrentPlayingBurstAttackCutInIndex >= 0 then
		--XCLOG("OK IN ShowOurBurstAttackCutIn ******************************************************  return")
		return
	end
	IncInProgressActionCount()
	PlaySoundEffect(SoundEffectIDTable["bf300_se_action"], false)
	SetCmdBtnPressedState(kSideOurSide, PosToCmdIndex(aPos))
	OurPendingBurstAttackCutInList[0].aPos 				= aPos
	OurPendingBurstAttackCutInList[0].bPos 				= bPos
	OurPendingBurstAttackCutInList[0].CallBackFunction 	= CallBackFunctionWhenDone
	OurPendingBurstAttackCutInList[0].RoleInstance 		= RoleInstance
	OurPendingBurstAttackCutInListNextSlot = 1
	TriggerOurBurstAttackCutIn(0)
end

function OurBurstAttackCutInAbort()
	OurBurstAttackCutInDone()
	OurBurstAttackCutInPlayFlowControl = false
end

function TriggerOurBurstAttackCutIn(Index)
	OurCurrentPlayingBurstAttackCutInIndex = Index
	SetupOurCutInViews(OurPendingBurstAttackCutInList[Index].RoleInstance)
	StartOurBurstAttackCutIn()
end

function SetupOurCutInViews(RoleInstance)
	local resID = OurTeam[RoleInstance.Pos].PortraitRoleName
	OurBurstAttackCutInCurrentPortrait = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/1.png" 
	thisGroup:RetainDynamicImage(OurBurstAttackCutInCurrentPortrait)
	
	local profileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(resID))
	local profileInfo = json4lua_decode(profileInfoStr)	
	OurBurstAttackCutInPortraitImgView:setSize(profileInfo.width, profileInfo.height)
	OurBurstAttackCutInPortraitImgView:setDynamicImage(OurBurstAttackCutInCurrentPortrait)
	OurBurstAttackCutInPortraitImgView:setPosition(profileInfo.x_offset + 60, profileInfo.y_offset)
	
	local ski = OurTeam[RoleInstance.Pos].BigSkillInfo
	if ski == nil then
		OurBurstAttackCutInAbort()
		return
	end

    if ski.skill_voice ~= nil then  --技能音效
    BurstAttackCutInCurrentName = ski.skill_voice
    end

	OurBurstAttackCutInCurrentSkillName = "png/battle/BigSkillName/" .. ski.namePic
	thisGroup:RetainDynamicImage(OurBurstAttackCutInCurrentSkillName)
	OurBurstAttackCutInNameImgView:setDynamicImage(OurBurstAttackCutInCurrentSkillName)
	
	OurBurstAttackCutInPortraitBaseView:setX(sw + 180)
	OurBurstAttackCutInView:setX(sw + 50)
	OurBurstAttackCutInNameBaseView:setX(sw)
end

function StartOurBurstAttackCutIn()
	--XCLOG("OK IN StartOurBurstAttackCutIn")
    OurBurstAttackCutInParticleBgFXView:setHide(false)
	OurBurstAttackCutInMainView:setHide(false)
	OurBurstAttackCutInPortraitBaseView:setHide(false)
	OurBurstAttackCutInView:setHide(false)
	OurBurstAttackCutInNameBaseView:setHide(false)
	
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	OurBurstAttackCutInMainView:setAlpha(0)
	OurBurstAttackCutInMainView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)

	local x1 = OurBurstAttackCutInPortraitBaseView:getX()
	local y1 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = OurBurstAttackCutInPortraitBaseViewStandardPosX
	local y2 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_QUART, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "AfterOurBurstAttackPortraitShown1", 0, kBattleMainIUGroupID)
	
	x1 = OurBurstAttackCutInView:getX()
	y1 = OurBurstAttackCutInViewStandardPosY
	x2 = OurBurstAttackCutInViewStandardPosX
	y2 = OurBurstAttackCutInViewStandardPosY
	OurBurstAttackCutInView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)	
	
	x1 = OurBurstAttackCutInNameBaseView:getX()
	y1 = OurBurstAttackCutInNameBaseViewStandardPosY
	x2 = OurBurstAttackCutInNameBaseViewStandardPosX
	y2 = OurBurstAttackCutInNameBaseViewStandardPosY
	OurBurstAttackCutInNameBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.3, "", "", "", 0, kBattleMainIUGroupID)
	
	PlaySoundEffect(SoundEffectIDTable["mx25_buff"], false)

	if BurstAttackCutInCurrentName~= nil then
	PlaySoundEffect(SkillVoiceTable[BurstAttackCutInCurrentName], false)	
	BurstAttackCutInCurrentName = nil
    end
end

function AfterOurBurstAttackPortraitShown1(ft, c, ud, fc)
	--XCLOG("OK IN AfterOurBurstAttackPortraitShown1")
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	local x1 = OurBurstAttackCutInPortraitBaseView:getX()
	local y1 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = x1 - 80
	local y2 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "AfterOurBurstAttackPortraitShown2", 0, kBattleMainIUGroupID)
end

function AfterOurBurstAttackPortraitShown2(ft, c, ud, fc)
	--XCLOG("OK IN AfterOurBurstAttackPortraitShown2")
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	local a1 = 255
	local a2 = 0
	local x1 = OurBurstAttackCutInPortraitBaseView:getX()
	local y1 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = x1 - 500
	local y2 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	OurBurstAttackCutInPortraitBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	OurBurstAttackCutInView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	OurBurstAttackCutInNameBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	OurBurstAttackCutInMainView:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "OurBurstAttackCutInDone", 0, kBattleMainIUGroupID)
end

function OurBurstAttackCutInDone()
	--XCLOG("OK IN OurBurstAttackCutInDone OurCurrentPlayingBurstAttackCutInIndex:" .. OurCurrentPlayingBurstAttackCutInIndex)
	DecInProgressActionCount()
	OurBurstAttackCutInPortraitBaseView:setHide(true)
	OurBurstAttackCutInPortraitBaseView:setAlpha(255)
	OurBurstAttackCutInView:setHide(true)
	OurBurstAttackCutInView:setAlpha(255)
	OurBurstAttackCutInNameBaseView:setHide(true)
	OurBurstAttackCutInNameBaseView:setAlpha(255)
	OurBurstAttackCutInMainView:setHide(true)
	OurBurstAttackCutInParticleBgFXView:setHide(true)
	OurBurstAttackCutInMainView:setHide(true)
	OurBurstAttackCutInMainView:setAlpha(255)
	
	local aPos = OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].aPos
	local bPos = OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].bPos
	OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].CallBackFunction(kActionIDBurstAttack, aPos, bPos)
	OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].CallBackFunction = nil
	OurCurrentPlayingBurstAttackCutInIndex = -1

	thisGroup:ReleaseDynamicImage(OurBurstAttackCutInCurrentPortrait)
	thisGroup:ReleaseDynamicImage(OurBurstAttackCutInCurrentSkillName)
end



-- *************************************************************************************************************
-- Enemy Burst Attack Cut In Functions 
-- *************************************************************************************************************
EnemyBurstAttackCutInMainView 			= nil
EnemyBurstAttackCutInParticleBgBaseView	= nil
EnemyBurstAttackCutInParticleBgFXView	= nil
EnemyBurstAttackCutInPortraitBaseView 	= nil
EnemyBurstAttackCutInPortraitImgView	= nil
EnemyBurstAttackCutInView 				= nil
EnemyBurstAttackCutInNameBaseView		= nil
EnemyBurstAttackCutInNameImgView 		= nil

EnemyBurstAttackCutInPortraitBaseViewStandardPosX = 0
EnemyBurstAttackCutInPortraitBaseViewStandardPosY = 0
EnemyBurstAttackCutInViewStandardPosX = 0
EnemyBurstAttackCutInViewStandardPosY = 0
EnemyBurstAttackCutInNameBaseViewStandardPosX = 0
EnemyBurstAttackCutInNameBaseViewStandardPosY = 0

EnemyBurstAttackFinishedCallBackFunction = nil
EnemyBurstAttackFinishedCallBackFunctionParaA = 0
EnemyBurstAttackFinishedCallBackFunctionParaB = 0

EnemyPendingBurstAttackCutInListNum = 5
EnemyPendingBurstAttackCutInList = {}
EnemyPendingBurstAttackCutInListNextSlot = 0
EnemyCurrentPlayingBurstAttackCutInIndex = -1

EnemyBurstAttackCutInPlayFlowControl = false

EnemyBurstAttackCutInCurrentPortrait = ""
EnemyBurstAttackCutInCurrentSkillName = ""




function EnemyBurstAttackCutInInitialization()
	EnemyBurstAttackCutInMainView 			= MainFrame_BurstAttackCutInE2B
	EnemyBurstAttackCutInParticleBgBaseView	= MainFrame_BurstAttackCutInE2B_ParticleBg
	EnemyBurstAttackCutInParticleBgFXView	= MainFrame_BurstAttackCutInE2B_ParticleBg_FX
	EnemyBurstAttackCutInPortraitBaseView 	= MainFrame_BurstAttackCutInE2B_Portrait
	EnemyBurstAttackCutInPortraitImgView	= MainFrame_BurstAttackCutInE2B_Portrait_Img
	EnemyBurstAttackCutInView 				= MainFrame_BurstAttackCutInE2B_CutIn
	EnemyBurstAttackCutInNameBaseView		= MainFrame_BurstAttackCutInE2B_BurstAttackName
	EnemyBurstAttackCutInNameImgView 		= MainFrame_BurstAttackCutInE2B_BurstAttackName_Img
	
	EnemyBurstAttackCutInParticleBgBaseView:setRenderScaleAnchor(ANCHOR_CENTER)
	EnemyBurstAttackCutInParticleBgBaseView:setRenderScaleX(-1)
	
	EnemyBurstAttackCutInPortraitBaseViewStandardPosX 	= EnemyBurstAttackCutInPortraitBaseView:getX()
	EnemyBurstAttackCutInPortraitBaseViewStandardPosY 	= EnemyBurstAttackCutInPortraitBaseView:getY()
	EnemyBurstAttackCutInViewStandardPosX 				= EnemyBurstAttackCutInView:getX()
	EnemyBurstAttackCutInViewStandardPosY 				= EnemyBurstAttackCutInView:getY()
	EnemyBurstAttackCutInNameBaseViewStandardPosX		= EnemyBurstAttackCutInNameBaseView:getX()
	EnemyBurstAttackCutInNameBaseViewStandardPosY		= EnemyBurstAttackCutInNameBaseView:getY()
	
	EnemyPendingBurstAttackCutInListNum = 5
	EnemyPendingBurstAttackCutInList[0] = {}
	EnemyPendingBurstAttackCutInList[0].CallBackFunction = nil
	EnemyPendingBurstAttackCutInList[0].aPos		= 0
	EnemyPendingBurstAttackCutInList[0].bPos		= 0
	EnemyPendingBurstAttackCutInList[0].RoleInstance = nil
	EnemyPendingBurstAttackCutInList[1] = {}
	EnemyPendingBurstAttackCutInList[1].CallBackFunction = nil
	EnemyPendingBurstAttackCutInList[1].aPos		= 0
	EnemyPendingBurstAttackCutInList[1].bPos		= 0
	EnemyPendingBurstAttackCutInList[1].RoleInstance = nil
	EnemyPendingBurstAttackCutInList[2] = {}
	EnemyPendingBurstAttackCutInList[2].CallBackFunction = nil
	EnemyPendingBurstAttackCutInList[2].aPos		= 0
	EnemyPendingBurstAttackCutInList[2].bPos		= 0
	EnemyPendingBurstAttackCutInList[2].RoleInstance = nil
	EnemyPendingBurstAttackCutInList[3] = {}
	EnemyPendingBurstAttackCutInList[3].CallBackFunction = nil
	EnemyPendingBurstAttackCutInList[3].aPos		= 0
	EnemyPendingBurstAttackCutInList[3].bPos		= 0
	EnemyPendingBurstAttackCutInList[3].RoleInstance = nil
	EnemyPendingBurstAttackCutInList[4] = {}
	EnemyPendingBurstAttackCutInList[4].CallBackFunction = nil
	EnemyPendingBurstAttackCutInList[4].aPos		= 0
	EnemyPendingBurstAttackCutInList[4].bPos		= 0
	EnemyPendingBurstAttackCutInList[4].RoleInstance = nil
	
	EnemyPendingBurstAttackCutInListNextSlot = 0
	EnemyCurrentPlayingBurstAttackCutInIndex = -1
		
	EnemyBurstAttackCutInReset()
end

function EnemyBurstAttackCutInReset()
	EnemyBurstAttackCutInMainView:setHide(true)
end

function EnemyBurstAttackCanBeTriggered()
	if EnemyCurrentPlayingBurstAttackCutInIndex >= 0 then
		return false
	else
		return true
	end
end

function ShowEnemyBurstAttackCutIn(RoleInstance, CallBackFunctionWhenDone, aPos, bPos)
	--XCLOG("OK IN ShowEnemyBurstAttackCutIn")
	if EnemyCurrentPlayingBurstAttackCutInIndex >= 0 then
		--XCLOG("OK IN ShowEnemyBurstAttackCutIn ******************************************************  return")
		return
	end
	IncInProgressActionCount()
	PlaySoundEffect(SoundEffectIDTable["bf300_se_action"], false)
	SetCmdBtnPressedState(kSideEnemySide, PosToCmdIndex(aPos))
	EnemyPendingBurstAttackCutInList[0].aPos 				= aPos
	EnemyPendingBurstAttackCutInList[0].bPos 				= bPos
	EnemyPendingBurstAttackCutInList[0].CallBackFunction 	= CallBackFunctionWhenDone
	EnemyPendingBurstAttackCutInList[0].RoleInstance 		= RoleInstance
	EnemyPendingBurstAttackCutInListNextSlot = 1
	TriggerEnemyBurstAttackCutIn(0)
end

function EnemyBurstAttackCutInAbort()
	EnemyBurstAttackCutInDone()
	EnemyBurstAttackCutInPlayFlowControl = false
end

function TriggerEnemyBurstAttackCutIn(Index)
	EnemyCurrentPlayingBurstAttackCutInIndex = Index
	SetupEnemyCutInViews(EnemyPendingBurstAttackCutInList[Index].RoleInstance)
	StartEnemyBurstAttackCutIn()
end

function SetupEnemyCutInViews(RoleInstance)
	local resID = BattleInfo[0].EnemyInfo[RoleInstance.Pos].PortraitRoleName

	EnemyBurstAttackCutInCurrentPortrait = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/1.png"
	thisGroup:RetainDynamicImage(EnemyBurstAttackCutInCurrentPortrait)
	
	local profileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(resID))
	local profileInfo = json4lua_decode(profileInfoStr)	
	EnemyBurstAttackCutInPortraitImgView:setSize(profileInfo.width, profileInfo.height)
	EnemyBurstAttackCutInPortraitImgView:setDynamicImage(EnemyBurstAttackCutInCurrentPortrait)
	EnemyBurstAttackCutInPortraitImgView:setPosition((EnemyBurstAttackCutInPortraitBaseView:getWidth() - profileInfo.width) - (profileInfo.x_offset + 60), profileInfo.y_offset)
	
	local ski = BattleInfo[0].EnemyInfo[RoleInstance.Pos].BigSkillInfo
	if ski == nil then
		EnemyBurstAttackCutInAbort()
		return
	end

	if ski.skill_voice ~= nil then  --技能音效
    BurstAttackCutInCurrentName = ski.skill_voice
    end

	EnemyBurstAttackCutInCurrentSkillName = "png/battle/BigSkillName/" .. ski.namePic
	thisGroup:RetainDynamicImage(EnemyBurstAttackCutInCurrentSkillName)
	EnemyBurstAttackCutInNameImgView:setDynamicImage(EnemyBurstAttackCutInCurrentSkillName)
	
	EnemyBurstAttackCutInPortraitBaseView:setX(-(EnemyBurstAttackCutInPortraitBaseView:getWidth() + 180))
	EnemyBurstAttackCutInView:setX(-(EnemyBurstAttackCutInView:getWidth() + 50))
	EnemyBurstAttackCutInNameBaseView:setX(-(EnemyBurstAttackCutInNameBaseView:getWidth()))
end

function StartEnemyBurstAttackCutIn()
	--XCLOG("OK IN StartEnemyBurstAttackCutIn")
    EnemyBurstAttackCutInParticleBgFXView:setHide(false)
	EnemyBurstAttackCutInMainView:setHide(false)
	EnemyBurstAttackCutInPortraitBaseView:setHide(false)
	EnemyBurstAttackCutInView:setHide(false)
	EnemyBurstAttackCutInNameBaseView:setHide(false)
	
	if EnemyBurstAttackCutInPlayFlowControl == true then
		EnemyBurstAttackCutInAbort()
		return
	end
	EnemyBurstAttackCutInMainView:setAlpha(0)
	EnemyBurstAttackCutInMainView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)

	local x1 = EnemyBurstAttackCutInPortraitBaseView:getX()
	local y1 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosX
	local y2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_QUART, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "AfterEnemyBurstAttackPortraitShown1", 0, kBattleMainIUGroupID)
	
	x1 = EnemyBurstAttackCutInView:getX()
	y1 = EnemyBurstAttackCutInViewStandardPosY
	x2 = EnemyBurstAttackCutInViewStandardPosX
	y2 = EnemyBurstAttackCutInViewStandardPosY
	EnemyBurstAttackCutInView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)	
	
	x1 = EnemyBurstAttackCutInNameBaseView:getX()
	y1 = EnemyBurstAttackCutInNameBaseViewStandardPosY
	x2 = EnemyBurstAttackCutInNameBaseViewStandardPosX
	y2 = EnemyBurstAttackCutInNameBaseViewStandardPosY
	EnemyBurstAttackCutInNameBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.3, "", "", "", 0, kBattleMainIUGroupID)
	
	PlaySoundEffect(SoundEffectIDTable["mx25_buff"], false)
	if BurstAttackCutInCurrentName~= nil then
	PlaySoundEffect(SkillVoiceTable[BurstAttackCutInCurrentName], false)	
	BurstAttackCutInCurrentName = nil
    end
end

function AfterEnemyBurstAttackPortraitShown1(ft, c, ud, fc)
	--XCLOG("OK IN AfterEnemyBurstAttackPortraitShown1")
	if EnemyBurstAttackCutInPlayFlowControl == true then
		EnemyBurstAttackCutInAbort()
		return
	end
	local x1 = EnemyBurstAttackCutInPortraitBaseView:getX()
	local y1 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = x1 + 80
	local y2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "AfterEnemyBurstAttackPortraitShown2", 0, kBattleMainIUGroupID)
end

function AfterEnemyBurstAttackPortraitShown2(ft, c, ud, fc)
	--XCLOG("OK IN AfterEnemyBurstAttackPortraitShown2")
	if EnemyBurstAttackCutInPlayFlowControl == true then
		EnemyBurstAttackCutInAbort()
		return
	end
	local a1 = 255
	local a2 = 0
	local x1 = EnemyBurstAttackCutInPortraitBaseView:getX()
	local y1 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = x1 + 500
	local y2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	EnemyBurstAttackCutInPortraitBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	EnemyBurstAttackCutInView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	EnemyBurstAttackCutInNameBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	EnemyBurstAttackCutInMainView:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "EnemyBurstAttackCutInDone", 0, kBattleMainIUGroupID)
end

function EnemyBurstAttackCutInDone()
	--XCLOG("OK IN EnemyBurstAttackCutInDone EnemyCurrentPlayingBurstAttackCutInIndex:" .. EnemyCurrentPlayingBurstAttackCutInIndex)
	DecInProgressActionCount()
	EnemyBurstAttackCutInPortraitBaseView:setHide(true)
	EnemyBurstAttackCutInPortraitBaseView:setAlpha(255)
	EnemyBurstAttackCutInView:setHide(true)
	EnemyBurstAttackCutInView:setAlpha(255)
	EnemyBurstAttackCutInNameBaseView:setHide(true)
	EnemyBurstAttackCutInNameBaseView:setAlpha(255)
	EnemyBurstAttackCutInMainView:setHide(true)
	EnemyBurstAttackCutInParticleBgFXView:setHide(true)
	EnemyBurstAttackCutInMainView:setHide(true)
	EnemyBurstAttackCutInMainView:setAlpha(255)
	
	local aPos = EnemyPendingBurstAttackCutInList[EnemyCurrentPlayingBurstAttackCutInIndex].aPos
	local bPos = EnemyPendingBurstAttackCutInList[EnemyCurrentPlayingBurstAttackCutInIndex].bPos
	EnemyPendingBurstAttackCutInList[EnemyCurrentPlayingBurstAttackCutInIndex].CallBackFunction(kActionIDBurstAttack, aPos, bPos)
	EnemyPendingBurstAttackCutInList[EnemyCurrentPlayingBurstAttackCutInIndex].CallBackFunction = nil
	EnemyCurrentPlayingBurstAttackCutInIndex = -1

	thisGroup:ReleaseDynamicImage(EnemyBurstAttackCutInCurrentPortrait)
	thisGroup:ReleaseDynamicImage(EnemyBurstAttackCutInCurrentSkillName)
end


function DeleteBothSideRoleInstance()
	--XCLOG("OK IN DeleteBothSideRoleInstance... ")
	DeleteOurTeamRoleInstance()
	DeleteEnemyTeamRoleInstance()
	RemoveSoundEffect()
end

function DeleteBFActionLayerAllContent()
	--XCLOG("OK IN DeleteBFActionLayerAllContent... ")
	ToggleAttackDropItemAnimation(kOFF)
	DeleteBothSideRoleInstance()
	QuickCollectDrop()
	OurQuickCollectDrop()
	ClearDropList()
	ClearOurDropList()
	thisGroup:ReleaseAllDynamicImage()
end

function DeleteOurTeamRoleInstance()
	local obj = nil
	for i = 0, 4 do
		obj = OurTeam[i]
		if obj ~= nil then
			--XCLOG("OK IN DeleteOurTeamRoleInstance... i = " .. i)
			DeleteRole(obj.BaseView, obj.RoleView)
			obj.BaseView:deleteAllSubView()
			BFActionLayer:deleteSubView(obj.BaseView:getTag())
		end
		OurTeam[i] = nil
	end
	HideOurPetModel()
end

function DeleteEnemyTeamRoleInstance()
	local obj = nil
	for i = 0, 4 do
		obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil then
			--XCLOG("OK IN DeleteEnemyTeamRoleInstance... i = " .. i)
			DeleteRole(obj.BaseView, obj.RoleView)
			obj.BaseView:deleteAllSubView()
			BFActionLayer:deleteSubView(obj.BaseView:getTag())
		end
		BattleInfo[0].EnemyInfo[i] = nil
	end
	HideRivalPetModel()
end










-- *************************************************************************************************************
-- Batter Attack Functions ---
-- *************************************************************************************************************
BatterAttackTable = {}

function BatterAttackInitialization()
	BatterAttackTable[kSideOurSide] 	= {}
	BatterAttackTable[kSideEnemySide] 	= {}
	
	for i = 0, 4 do
		BatterAttackTable[kSideOurSide][i] 		= {}
		BatterAttackTable[kSideOurSide][i][0]   = {}
		BatterAttackTable[kSideOurSide][i][0].i = -1
		BatterAttackTable[kSideOurSide][i][0].n	= 0
		
		BatterAttackTable[kSideOurSide][i][1]   = {}
		BatterAttackTable[kSideOurSide][i][1].i = -1
		BatterAttackTable[kSideOurSide][i][1].n	= 0
		
		BatterAttackTable[kSideOurSide][i][2]   = {}
		BatterAttackTable[kSideOurSide][i][2].i = -1
		BatterAttackTable[kSideOurSide][i][2].n	= 0
		
		BatterAttackTable[kSideOurSide][i][3]   = {}
		BatterAttackTable[kSideOurSide][i][3].i = -1
		BatterAttackTable[kSideOurSide][i][3].n	= 0
		
		BatterAttackTable[kSideOurSide][i][4]   = {}
		BatterAttackTable[kSideOurSide][i][4].i = -1
		BatterAttackTable[kSideOurSide][i][4].n	= 0
		
		BatterAttackTable[kSideEnemySide][i] 		= {}
		BatterAttackTable[kSideEnemySide][i][0]   	= {}
		BatterAttackTable[kSideEnemySide][i][0].i 	= -1
		BatterAttackTable[kSideEnemySide][i][0].n	= 0
		
		BatterAttackTable[kSideEnemySide][i][1]   	= {}
		BatterAttackTable[kSideEnemySide][i][1].i 	= -1
		BatterAttackTable[kSideEnemySide][i][1].n	= 0
		
		BatterAttackTable[kSideEnemySide][i][2]   	= {}
		BatterAttackTable[kSideEnemySide][i][2].i 	= -1
		BatterAttackTable[kSideEnemySide][i][2].n	= 0
		
		BatterAttackTable[kSideEnemySide][i][3]   	= {}
		BatterAttackTable[kSideEnemySide][i][3].i 	= -1
		BatterAttackTable[kSideEnemySide][i][3].n	= 0
		
		BatterAttackTable[kSideEnemySide][i][4]   	= {}
		BatterAttackTable[kSideEnemySide][i][4].i 	= -1
		BatterAttackTable[kSideEnemySide][i][4].n	= 0
	end
end

function BatterAttackResetSlot(Side, Pos)
	BatterAttackTable[Side][Pos][0].i   = -1
	BatterAttackTable[Side][Pos][1].i   = -1
	BatterAttackTable[Side][Pos][2].i   = -1
	BatterAttackTable[Side][Pos][3].i   = -1
	BatterAttackTable[Side][Pos][4].i   = -1
	
	BatterAttackTable[Side][Pos][0].n   = 0
	BatterAttackTable[Side][Pos][1].n   = 0
	BatterAttackTable[Side][Pos][2].n   = 0
	BatterAttackTable[Side][Pos][3].n   = 0
	BatterAttackTable[Side][Pos][4].n   = 0
end

function BatterAttackSetAttack(Side, Pos, TargetPos, Num)
	BatterAttackTable[Side][Pos][0].i   = Num
	BatterAttackTable[Side][Pos][1].i   = Num
	BatterAttackTable[Side][Pos][2].i   = Num
	BatterAttackTable[Side][Pos][3].i   = Num
	BatterAttackTable[Side][Pos][4].i   = Num
	
	BatterAttackTable[Side][Pos][0].n   = Num
	BatterAttackTable[Side][Pos][1].n   = Num
	BatterAttackTable[Side][Pos][2].n   = Num
	BatterAttackTable[Side][Pos][3].n   = Num
	BatterAttackTable[Side][Pos][4].n   = Num
end

function BatterAttackGetAttackNum(Side, Pos, TargetPos)
	local res = BatterAttackTable[Side][Pos][TargetPos].i
	BatterAttackTable[Side][Pos][TargetPos].i = res - 1
	return res, BatterAttackTable[Side][Pos][TargetPos].n
end

-- *************************************************************************************************************
-- Joint Attack Functions ---
-- *************************************************************************************************************
JointAttackMainTimer = nil
JointAttackPool = {}
JointAttackTolerenceInFrame = 2

function JointAttackInitialization()
	JointAttackPool[kSideOurSide] = {}
	JointAttackPool[kSideEnemySide] = {}

	for i = 0, 4 do
		JointAttackPool[kSideOurSide][i] = {}
		JointAttackPool[kSideEnemySide][i] = {}
	end
	
	for i = 0, 4 do
		for j = 0, 4 do
			JointAttackPool[kSideOurSide][i][j] = 0
			JointAttackPool[kSideEnemySide][i][j] = 0
		end
	end

	JointAttackMainTimer = thisGroup:StoneTimerRegisterCallBack("JointAttackMainTimerFunction", 0, true)
	StoneTimerEnableTimer(JointAttackMainTimer)
end

function RegisterAttack(DefSide, AtkPos, DefPos)
	JointAttackPool[DefSide][DefPos][AtkPos] = JointAttackPool[DefSide][DefPos][AtkPos] + JointAttackTolerenceInFrame
end

function JointAttackMainTimerFunction(ft)
	for i = 0, 4 do
		for j = 0, 4 do
			JointAttackPool[kSideOurSide][i][j] = JointAttackPool[kSideOurSide][i][j] - 1
			if JointAttackPool[kSideOurSide][i][j] < 0 then
				JointAttackPool[kSideOurSide][i][j] = 0
			end
			JointAttackPool[kSideEnemySide][i][j] = JointAttackPool[kSideEnemySide][i][j] - 1
			if JointAttackPool[kSideEnemySide][i][j] < 0 then
				JointAttackPool[kSideEnemySide][i][j] = 0
			end
		end
	end
end

function CheckJointAttack(DefSide, AtkPos, DefPos)
	for i = 0, 4 do
		if JointAttackPool[DefSide][DefPos][i] > 0 and i ~= AtkPos then
			return true
		end
	end
	return false
end

-- *************************************************************************************************************
-- Special Attack Show Functions ---
-- *************************************************************************************************************

SpecialAttackShowViewPoolSize = 20
SpecialAttackShowViewPool = {}

function SpecialAttackShowViewPoolInitialization()
	for i = 0, SpecialAttackShowViewPoolSize - 1 do
		local bv = HPShowContainer:addControl("View")
		bv:setTag("sp" .. tostring(i))
		bv:setSize(10, 10)
		bv:setPosition(0, 0)
		bv:setHide(true)
		local fx = bv:addControl("ParticleView")
		fx:setTag(tostring(i))
		fx:setParticleViewUIGroup()
    	fx:setSize(10, 10)
    	fx:setPosition(0, 0)
    	fx:setHide(false)
    	bv:setRenderScaleAnchor(ANCHOR_CENTER)
    	bv:setRenderScale(0.5)
    	SpecialAttackShowViewPool[i] = {}
    	SpecialAttackShowViewPool[i].bv = bv
    	SpecialAttackShowViewPool[i].fx = fx
    	SpecialAttackShowViewPool[i].available = true
	end
end

function GetASpecialAttackShowViewAndPlay(FXID, posX, posY)
	local index = -1;
	for i = 0, SpecialAttackShowViewPoolSize - 1 do
		if SpecialAttackShowViewPool[i].available == true then
			index = i
			break
		end
	end
	if index < 0 then
		--XCLOG("OK IN GetASpecialAttackShowViewAndPlay .. NOT ENOUGH SLOT ... EARLY RETURN")
		return
	end
	SpecialAttackShowViewPool[index].available = false
	SpecialAttackShowViewPool[index].bv:setPosition(posX, posY)
	SpecialAttackShowViewPool[index].bv:setHide(false)
	SpecialAttackShowViewPool[index].fx:setParticleAciton(FXID)
	SpecialAttackShowViewPool[index].fx:setParticleLoop(1)
	SpecialAttackShowViewPool[index].fx:setParticleCallbackWithUserData("OnSpecialAttackShowPlayEnd", index)
end

function OnSpecialAttackShowPlayEnd(view, index)
	--XCLOG("OK IN OnSpecialAttackShowPlayEnd ... +++++++++++++++++++++++++++++ INDEX:" .. index)
	SpecialAttackShowViewPool[index].bv:setHide(true)
	SpecialAttackShowViewPool[index].available = true
end


-- *************************************************************************************************************
-- Item Drop Functions ---  For Our Attacking Enemy    Drop From Enemies's Body
-- *************************************************************************************************************
AttackDropList = {}
AttackDropListSize = {}
AttackDropIconSize = {}
AttackDropCollectPos = {}
AttackDropAnimationFrameNum = {}
AttackDropAnimationFrameFileName = {}

AttackDropMainTimer = nil
AttackDropMainTimerCounter = 0
AttackDropItemAnimationHashFactor = 4

function AttackDropInitialization()
	AttackDropList[kAttackDropTypeHeart] 	= {}
	AttackDropList[kAttackDropTypeBP] 		= {}

	AttackDropListSize[kAttackDropTypeHeart] 	= 0
	AttackDropListSize[kAttackDropTypeBP] 		= 0

	AttackDropIconSize[kAttackDropTypeHeart] 	= {}
	AttackDropIconSize[kAttackDropTypeBP] 		= {}
	
	AttackDropIconSize[kAttackDropTypeHeart].w 	= 27
	AttackDropIconSize[kAttackDropTypeHeart].h 	= 25
	AttackDropIconSize[kAttackDropTypeBP].w 	= 18
	AttackDropIconSize[kAttackDropTypeBP].h 	= 42
	
	AttackDropCollectPos[kAttackDropTypeHeart] 	= {}
	AttackDropCollectPos[kAttackDropTypeBP] 	= {}
	
	AttackDropCollectPos[kAttackDropTypeHeart].x 	= -1
	AttackDropCollectPos[kAttackDropTypeHeart].y 	= -1
	AttackDropCollectPos[kAttackDropTypeBP].x 		= -1
	AttackDropCollectPos[kAttackDropTypeBP].y 		= -1
	
	AttackDropAnimationFrameNum[kAttackDropTypeHeart] 	= 8
	AttackDropAnimationFrameNum[kAttackDropTypeBP] 		= 6
	
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeBP] 	= {}
	
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][0] = "png/common/heart/1.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][1] = "png/common/heart/2.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][2] = "png/common/heart/3.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][3] = "png/common/heart/4.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][4] = "png/common/heart/5.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][5] = "png/common/heart/4.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][6] = "png/common/heart/3.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart][7] = "png/common/heart/2.png"
	
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][0] = "png/common/bp/1.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][1] = "png/common/bp/2.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][2] = "png/common/bp/3.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][3] = "png/common/bp/4.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][4] = "png/common/bp/5.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeBP][5] = "png/common/bp/5.png"

	AttackDropMainTimer = RegistTimerEvent(0.2, AttackDropMainTimerFunction, nil)
	ToggleAttackDropItemAnimation(kOFF)
end

function ToggleAttackDropItemAnimation(sw)
	if sw == kON then
		EnableTimer(AttackDropMainTimer)
		EnableTimer(OurAttackDropMainTimer)
	else
		DisableTimer(AttackDropMainTimer)
		DisableTimer(OurAttackDropMainTimer)
	end
end

function AttackDropMainTimerFunction()
	AttackDropMainTimerCounter = (AttackDropMainTimerCounter + 1) % AttackDropItemAnimationHashFactor
	for DropType = kAttackDropTypeHeart, kAttackDropTypeBP do
		local MaxDropIndex = AttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			if AttackDropMainTimerCounter == DropIndex % AttackDropItemAnimationHashFactor then				
				StartAttackDropItemAnimating(DropType, DropIndex)
			end
		end
	end
end

function StartAttackDropItemAnimating(DropType, Index)
--	--XCLOG("OK IN StartAttackDropItemAnimating .. DropType:" .. DropType .. " Index:" .. Index)
	local DropItem = AttackDropList[DropType][Index]
	if DropItem == nil or DropItem.IsAnimating == true then
		return
	end
	local DropItemTag = DropType * 10000 + Index
	DropItem.IsAnimating = true
	DropItem.BaseView:setValueTrans(1, AttackDropAnimationFrameNum[DropType] - 1, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "InAttackDropItemAnimating", "AfterAttackDropItemAnimating", DropItemTag, kBattleMainIUGroupID)
end

function InAttackDropItemAnimating(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= AttackDropList[DropType][Index]
	if DropItem == nil then
		return
	end
	local CurrentFrame = DropItem.CurrentFrame
	local NextFrame = int(c)
	if NextFrame == CurrentFrame then
		return
	end
	DropItem.FrameViews[CurrentFrame]:setHide(true)
	DropItem.FrameViews[NextFrame]:setHide(false)
	DropItem.CurrentFrame = NextFrame
end

function AfterAttackDropItemAnimating(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= AttackDropList[DropType][Index]
	if DropItem == nil then
		return
	end
	DropItem.FrameViews[DropItem.CurrentFrame]:setHide(true)
	DropItem.FrameViews[0]:setHide(false)
	DropItem.CurrentFrame = 0
	DropItem.IsAnimating = false
end

function EnemyNewAttackDrop(DropType, ePos, X, Y, Amount)	-- X,Y 掉落出现的位置（人物身高的一半）
	local Index = AttackDropListSize[DropType]
	local MidPosX, MidPosY, LandPosX, LandPosY 	= DecideAttackDropLandPos(ePos, X, Y)
	local DropItemWidth 		= AttackDropIconSize[DropType].w
	local DropItemHeight 		= AttackDropIconSize[DropType].h
	local BaseView 				= AddView(BFActionLayer, "atkdrp:" .. tostring(DropType) .. tostring(Index), X, Y, DropItemWidth, DropItemHeight, false, false)
	local FrameViews 			= CreateAttackDropAnimationImages(BaseView, DropType, DropItemWidth, DropItemHeight)	
	BaseView:setHide(true)
	BaseView:setZIndex(LandPosY - DropItemHeight)
	
	AttackDropList[DropType][Index] = {}
	AttackDropList[DropType][Index].BaseView 		= BaseView
	AttackDropList[DropType][Index].FrameViews 		= FrameViews
	AttackDropList[DropType][Index].CurrentFrame 	= 0
	AttackDropList[DropType][Index].StartX 			= X
	AttackDropList[DropType][Index].StartY 			= Y
	AttackDropList[DropType][Index].MidPosX 		= MidPosX
	AttackDropList[DropType][Index].MidPosY	 		= MidPosY
	AttackDropList[DropType][Index].LandPosX 		= LandPosX
	AttackDropList[DropType][Index].LandPosY 		= LandPosY - DropItemHeight
	AttackDropList[DropType][Index].Amount			= Amount
	AttackDropList[DropType][Index].IsAnimating		= false
	AttackDropListSize[DropType] = Index + 1
	StartAttackDrop(DropType, Index)
end

function DecideAttackDropLandPos(ePos, X, Y)
	local ePosX, ePosY = StandPointToXY(kSideEnemySide, ePos)
	local Dir = 1
	
	if randNum(100) < 38 then
		Dir = -1
	end
	
	local FirstPartOffsetXPure 	= randNum(35)
	local FirstPartOffsetX 		= Dir * FirstPartOffsetXPure
	local FirstPartOffsetY 		= -(60 + randNum(100))
	
	local MidX				= X + FirstPartOffsetX
	local MidY				= Y + FirstPartOffsetY
	
	local SecondPartOffsetX = Dir * FirstPartOffsetXPure * 2
	local SecondPartOffsetY = ePosY + (5 + randNum(20))
	local LandX				= MidX + SecondPartOffsetX
	local LandY				= SecondPartOffsetY

	return MidX, MidY, LandX, LandY
end

function CreateAttackDropAnimationImages(ParentView, DropType, W, H)
	local FrameNum = AttackDropAnimationFrameNum[DropType]
	local FrameViews = {}
	local ImgView = nil
	for i = 0, FrameNum - 1 do
		ImgView = AddImageView(ParentView, tostring(i), 0, 0, W, H, false, false, false, AttackDropAnimationFrameFileName[DropType][i])
		ImgView:setHide(true)
		FrameViews[i] = ImgView
	end
	return FrameViews
end

function StartAttackDrop(DropType, Index)
	local DropItem = AttackDropList[DropType][Index]
	local DropItemTag = DropType * 10000 + Index
	DropItem.FrameViews[0]:setHide(false)
	DropItem.BaseView:setHide(false)
	
	AttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.StartX, DropItem.StartY, DropItem.MidPosX, DropItem.MidPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.35, 0.0, "", "", "WhenAttackDropLand", DropItemTag, kBattleMainIUGroupID)
	if DropItem.StartX < DropItem.MidPosX then
		AttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(0, 360, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0)
	else
		AttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(360, 0, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0)
	end
end

function WhenAttackDropLand(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= AttackDropList[DropType][Index]
	AttackDropList[DropType][Index].AniID1 = nil
	AttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.MidPosX, DropItem.MidPosY, DropItem.LandPosX, DropItem.LandPosY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEOUT, 0.9, 0.0, "", "", "", ud, kBattleMainIUGroupID)
end

function DecideHeartCollectPos()
	local t 	= {}
	local c 	= 0
	for i = 0, 4 do
		local obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		local pos = t[randNum(c)]
		obj = OurTeam[pos]
		PosX, PosY = StandPointToXY(kSideOurSide, pos)
		return PosX, PosY - 50, pos
	else
		--XCLOG("OK IN DecideHeartCollectPos .. test failed")
		local pos = AutoDecideOurTeamPos()
		if pos ~= nil then
			obj = OurTeam[pos]
			PosX, PosY = StandPointToXY(kSideOurSide, pos)
			return PosX, PosY - 50, pos
		else
			return nil
		end
	end
end

function DecideBPCollectPos()
	local t 	= {}
	local c 	= 0
	
	for i = 0, 4 do
		local obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.BP < obj.MaxBP then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		local pos = t[randNum(c)]
		obj = OurTeam[pos]
		local PosX, PosY = StandPointToXY(kSideOurSide, pos)
		return PosX, PosY - 50, pos
	else
		--XCLOG("OK IN DecideBPCollectPos .. test failed")
		local pos = AutoDecideOurTeamPos()
		if pos ~= nil then
			obj = OurTeam[pos]
			local PosX, PosY = StandPointToXY(kSideOurSide, pos)
			return PosX, PosY - 50, pos
		else
			return nil
		end
	end
end

function CollectDropHeart()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.1
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeHeart
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX, CollectPosY, TargetPos = DecideHeartCollectPos()
		if CollectPosX ~= nil then
			AttackDropList[DropType][DropIndex].TargetPos = TargetPos
			DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
			if AttackDropList[DropType][DropIndex].AniID1 ~= nil then
				cancelViewAnimation(AttackDropList[DropType][DropIndex].AniID1)
			end
			DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
		end
	end
end

function CollectDropBP()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.2
	local CollectTimeRandomFactor	= 65
	
		
	local DropType 		= kAttackDropTypeBP
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX, CollectPosY, TargetPos	= DecideBPCollectPos()
		if CollectPosX ~= nil then
			AttackDropList[DropType][DropIndex].TargetPos = TargetPos
			DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
			if DropItem.AniID1 ~= nil then
				cancelViewAnimation(DropItem.AniID1)
			end
			DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
		end
	end
end

function CollectDrops()
	--XCLOG("OK IN CollectDrops .. ")
	--local delay = 0.1
--	MainFrame:setDelayEvent(delay, "CollectDropHeart", 0)
--	MainFrame:setDelayEvent(delay, "CollectDropBP", 0)
	CollectDropHeart()
	CollectDropBP()
end

function ClearDropList()
	--XCLOG("OK IN ClearDropList .. ")
	RoundManagerTimerFunctionCollectDropsFlag = false
	local MaxDropIndex
	for DropType = 1, 2 do
		MaxDropIndex = AttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			AttackDropList[DropType][DropIndex] = nil
		end
		AttackDropListSize[DropType] = 0
	end
end

function QuickCollectDrop()
	--XCLOG("OK IN QuickCollectDrop .. ")
	local MaxDropIndex, DropItem, viewTag
	for DropType = 1, 2 do
		MaxDropIndex = AttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			DropItem = AttackDropList[DropType][DropIndex]	
			if DropItem ~= nil then 
				if DropItem.AniID1 ~= nil then
					cancelViewAnimation(DropItem.AniID1)
				end
				viewTag = "atkdrp:" .. tostring(DropType) .. tostring(DropIndex)
				BFActionLayer:deleteSubView(viewTag)
				AttackDropList[DropType][DropIndex] = nil
			end
		end
		AttackDropListSize[DropType] = 0
	end
end

function AfterDroppedItemBeenCollected(ft, c, ud)
	----XCLOG("OK IN AfterDroppedItemBeenCollected " .. ud)
	local Amount	= int(ud / 100000)
	local ud1 		= int(ud % 100000)
	local DropType 	= int(ud1 / 10000)
	local Index		= int(ud1 % 10000)
	local DropItem 	= AttackDropList[DropType][Index]
		
	local viewTag = "atkdrp:" .. tostring(DropType) .. tostring(Index)
	BFActionLayer:deleteSubView(viewTag)	
	if DropType == kAttackDropTypeHeart then
		if DropItem.TargetPos ~= nil then
			RestoreOurHP(DropItem.TargetPos, Amount)
		end
	elseif DropType == kAttackDropTypeBP then
		if DropItem.TargetPos ~= nil then
			RestoreOurBP(DropItem.TargetPos, Amount)
		end
	end
	AttackDropList[DropType][Index] = nil
end

function IsAttackDropAllCollect()
	for DropType = 1, 2 do
		local MaxDropIndex = AttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			if AttackDropList[DropType][DropIndex] ~= nil then
				return false
			end
		end
	end
	return true
end

function HasAnyAttackDrops()
	local n1 = AttackDropListSize[1]
	local n2 = AttackDropListSize[2]
	return ((n1 + n2) > 0)
end

function RestoreOurHP(Pos, HeartCount)
	local obj 		= OurTeam[Pos]
	local oldHP 	= obj.HP
	local deltaHP 	= int(CalculateRecuPoint(kSideOurSide, Pos) * 0.2) * HeartCount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreOurHP  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	SetCmdBtnHP(kSideOurSide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  25
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
	ShowHP(int(deltaHP), X, Y, kHPShowDamageSizeM, false)
end





function RestoreOurBP(Pos, BPCount)
	--XCLOG("OK IN RestoreOurBP .. " .. BPCount)
	local obj = OurTeam[Pos]
	local oldBP = obj.BP
	local newBP = oldBP + BPCount
	if newBP > obj.MaxBP then
		newBP = obj.MaxBP
	end
	SetCmdBtnBP(kSideOurSide, PosToCmdIndex(Pos), newBP, obj.MaxBP)
end


function RestoreOurHP2(Pos, Amount)
	local obj = OurTeam[Pos]
	local oldHP = obj.HP
	local deltaHP = Amount
	local newHP = oldHP + deltaHP
	--XCLOG("OK IN RestoreOurHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	if newHP <= 0 then
		GoToHeaven(obj.RoleView)
		SetCmdBtnDeadState(kSideOurSide, PosToCmdIndex(Pos))
	end
	SetCmdBtnHP(kSideOurSide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  25
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
    
    local isDamage = false
    if Amount < 0 then
    	isDamage = true
    	Amount = -Amount
    end
    if isDamage == false then
    	Amount = Amount * PVPHealCtrlFactor
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end

function RestoreEnemyHP2(Pos, Amount)
	local obj = BattleInfo[0].EnemyInfo[Pos]
	if obj == nil then
		return
	end
	local oldHP 	= obj.HP
	local deltaHP 	= Amount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreEnemyHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	if newHP <= 0 then
		GoToHell(obj.RoleView)
		SetCmdBtnDeadState(kSideEnemySide, PosToCmdIndex(Pos))
	end
	SetCmdBtnHP(kSideEnemySide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
		
	local X, Y 		= StandPointToXY(kSideEnemySide, Pos)
    X				= X + randNum(30) -  25
    local BodyCenterY = Y - obj.RoleView.FootPosY / 2
    Y				= BodyCenterY + randNum(30) -  15
    
    local isDamage = false
    if Amount < 0 then
    	isDamage = true
    	Amount = -Amount
    end
    if isDamage == false then
    	Amount = Amount * PVPHealCtrlFactor
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end

function RestoreOurHP3(Pos, Amount)
	local obj = OurTeam[Pos]
	local oldHP = obj.HP
	local deltaHP = Amount
	local newHP = oldHP + deltaHP
	--XCLOG("OK IN RestoreOurHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	if newHP <= 0 then
		GoToHeaven(obj.RoleView)
		SetCmdBtnDeadState(kSideOurSide, PosToCmdIndex(Pos))
	end
	SetCmdBtnHP(kSideOurSide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  25
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
    
    local isDamage = false
    if Amount <= 0 then
    	isDamage = true
    	Amount = -Amount
    end
    if isDamage == false then
    	Amount = Amount * PVPHealCtrlFactor
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end

function RestoreEnemyHP3(Pos, Amount)
	local obj = BattleInfo[0].EnemyInfo[Pos]
	if obj == nil then
		return
	end
	local oldHP 	= obj.HP
	local deltaHP 	= Amount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreEnemyHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	if newHP <= 0 then
		GoToHell(obj.RoleView)
		SetCmdBtnDeadState(kSideEnemySide, PosToCmdIndex(Pos))
	end
	SetCmdBtnHP(kSideEnemySide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
		
	local X, Y 		= StandPointToXY(kSideEnemySide, Pos)
    X				= X + randNum(30) -  25
    local BodyCenterY = Y - obj.RoleView.FootPosY / 2
    Y				= BodyCenterY + randNum(30) -  15
    
    local isDamage = false
    if Amount <= 0 then
    	isDamage = true
    	Amount = -Amount
    end
    if isDamage == false then
    	Amount = Amount * PVPHealCtrlFactor
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end


-- *************************************************************************************************************
-- Item Drop Functions ---  For Enemy Attacking Us    Drop From Our Body
-- *************************************************************************************************************
OurAttackDropList = {}
OurAttackDropListSize = {}
OurAttackDropIconSize = {}
OurAttackDropCollectPos = {}
OurAttackDropAnimationFrameNum = {}
OurAttackDropAnimationFrameFileName = {}

OurAttackDropMainTimer = nil
OurAttackDropMainTimerCounter = 0
OurAttackDropItemAnimationHashFactor = 4

function OurAttackDropInitialization()
	OurAttackDropList[kAttackDropTypeHeart] 	= {}
	OurAttackDropList[kAttackDropTypeBP] 		= {}

	OurAttackDropListSize[kAttackDropTypeHeart] 	= 0
	OurAttackDropListSize[kAttackDropTypeBP] 		= 0

	OurAttackDropIconSize[kAttackDropTypeHeart] 	= {}
	OurAttackDropIconSize[kAttackDropTypeBP] 		= {}
	
	OurAttackDropIconSize[kAttackDropTypeHeart].w 	= 27
	OurAttackDropIconSize[kAttackDropTypeHeart].h 	= 25
	OurAttackDropIconSize[kAttackDropTypeBP].w 	= 18
	OurAttackDropIconSize[kAttackDropTypeBP].h 	= 42
	
	OurAttackDropCollectPos[kAttackDropTypeHeart] 	= {}
	OurAttackDropCollectPos[kAttackDropTypeBP] 		= {}
	
	OurAttackDropCollectPos[kAttackDropTypeHeart].x 	= -1
	OurAttackDropCollectPos[kAttackDropTypeHeart].y 	= -1
	OurAttackDropCollectPos[kAttackDropTypeBP].x 		= -1
	OurAttackDropCollectPos[kAttackDropTypeBP].y 		= -1
	
	OurAttackDropAnimationFrameNum[kAttackDropTypeHeart] 	= 8
	OurAttackDropAnimationFrameNum[kAttackDropTypeBP] 		= 6
	
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart] 	= {}
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP] 	= {}
	
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][0] = "png/common/heart/1.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][1] = "png/common/heart/2.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][2] = "png/common/heart/3.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][3] = "png/common/heart/4.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][4] = "png/common/heart/5.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][5] = "png/common/heart/4.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][6] = "png/common/heart/3.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeHeart][7] = "png/common/heart/2.png"
	
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][0] = "png/common/bp/1.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][1] = "png/common/bp/2.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][2] = "png/common/bp/3.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][3] = "png/common/bp/4.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][4] = "png/common/bp/5.png"
	OurAttackDropAnimationFrameFileName[kAttackDropTypeBP][5] = "png/common/bp/5.png"

	OurAttackDropMainTimer = RegistTimerEvent(0.2, OurAttackDropMainTimerFunction, nil)
end

function OurAttackDropMainTimerFunction()
	OurAttackDropMainTimerCounter = (OurAttackDropMainTimerCounter + 1) % OurAttackDropItemAnimationHashFactor
	for DropType = kAttackDropTypeHeart, kAttackDropTypeBP do
		local MaxDropIndex = OurAttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			if OurAttackDropMainTimerCounter == DropIndex % OurAttackDropItemAnimationHashFactor then				
				OurStartAttackDropItemAnimating(DropType, DropIndex)
			end
		end
	end
end

function OurStartAttackDropItemAnimating(DropType, Index)
--	--XCLOG("OK IN OurStartAttackDropItemAnimating .. DropType:" .. DropType .. " Index:" .. Index)
	local DropItem = OurAttackDropList[DropType][Index]
	if DropItem == nil or DropItem.IsAnimating == true then
		return
	end
	local DropItemTag = DropType * 10000 + Index
	DropItem.IsAnimating = true
	DropItem.BaseView:setValueTrans(1, OurAttackDropAnimationFrameNum[DropType] - 1, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "OurInAttackDropItemAnimating", "OurAfterAttackDropItemAnimating", DropItemTag, kBattleMainIUGroupID)
end

function OurInAttackDropItemAnimating(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= OurAttackDropList[DropType][Index]
	if DropItem == nil then
		return
	end
	local CurrentFrame = DropItem.CurrentFrame
	local NextFrame = int(c)
	if NextFrame == CurrentFrame then
		return
	end
	DropItem.FrameViews[CurrentFrame]:setHide(true)
	DropItem.FrameViews[NextFrame]:setHide(false)
	DropItem.CurrentFrame = NextFrame
end

function OurAfterAttackDropItemAnimating(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= OurAttackDropList[DropType][Index]
	if DropItem == nil then
		return
	end
	DropItem.FrameViews[DropItem.CurrentFrame]:setHide(true)
	DropItem.FrameViews[0]:setHide(false)
	DropItem.CurrentFrame = 0
	DropItem.IsAnimating = false
end

function OurNewAttackDrop(DropType, ePos, X, Y, Amount)	-- X,Y 掉落出现的位置（人物身高的一半）
	local Index = OurAttackDropListSize[DropType]
	local MidPosX, MidPosY, LandPosX, LandPosY 	= OurDecideAttackDropLandPos(ePos, X, Y)
	local DropItemWidth 		= OurAttackDropIconSize[DropType].w
	local DropItemHeight 		= OurAttackDropIconSize[DropType].h
	local BaseView 				= AddView(BFActionLayer, "ouratkdrp:" .. tostring(DropType) .. tostring(Index), X, Y, DropItemWidth, DropItemHeight, false, false)
	local FrameViews 			= OurCreateAttackDropAnimationImages(BaseView, DropType, DropItemWidth, DropItemHeight)	
	BaseView:setHide(true)
	BaseView:setZIndex(LandPosY - DropItemHeight)
	
	OurAttackDropList[DropType][Index] = {}
	OurAttackDropList[DropType][Index].BaseView 		= BaseView
	OurAttackDropList[DropType][Index].FrameViews 		= FrameViews
	OurAttackDropList[DropType][Index].CurrentFrame 	= 0
	OurAttackDropList[DropType][Index].StartX 			= X
	OurAttackDropList[DropType][Index].StartY 			= Y
	OurAttackDropList[DropType][Index].MidPosX 		= MidPosX
	OurAttackDropList[DropType][Index].MidPosY	 		= MidPosY
	OurAttackDropList[DropType][Index].LandPosX 		= LandPosX
	OurAttackDropList[DropType][Index].LandPosY 		= LandPosY - DropItemHeight
	OurAttackDropList[DropType][Index].Amount			= Amount
	OurAttackDropList[DropType][Index].IsAnimating		= false
	OurAttackDropListSize[DropType] = Index + 1
	StartOurAttackDrop(DropType, Index)
end

function OurDecideAttackDropLandPos(ePos, X, Y)
	local ePosX, ePosY = StandPointToXY(kSideOurSide, ePos)
	local Dir = 1
	
	if randNum(100) < 38 then
		Dir = -1
	end
	
	local FirstPartOffsetXPure 	= randNum(35)
	local FirstPartOffsetX 		= Dir * FirstPartOffsetXPure
	local FirstPartOffsetY 		= -(60 + randNum(100))
	
	local MidX				= X + FirstPartOffsetX
	local MidY				= Y + FirstPartOffsetY
	
	local SecondPartOffsetX = Dir * FirstPartOffsetXPure * 2
	local SecondPartOffsetY = ePosY + (5 + randNum(20))
	local LandX				= MidX + SecondPartOffsetX
	local LandY				= SecondPartOffsetY

	return MidX, MidY, LandX, LandY
end

function OurCreateAttackDropAnimationImages(ParentView, DropType, W, H)
	local FrameNum = OurAttackDropAnimationFrameNum[DropType]
	local FrameViews = {}
	local ImgView = nil
	for i = 0, FrameNum - 1 do
		ImgView = AddImageView(ParentView, tostring(i), 0, 0, W, H, false, false, false, OurAttackDropAnimationFrameFileName[DropType][i])
		ImgView:setHide(true)
		FrameViews[i] = ImgView
	end
	return FrameViews
end

function StartOurAttackDrop(DropType, Index)
	local DropItem = OurAttackDropList[DropType][Index]
	local DropItemTag = DropType * 10000 + Index
	DropItem.FrameViews[0]:setHide(false)
	DropItem.BaseView:setHide(false)
	
	OurAttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.StartX, DropItem.StartY, DropItem.MidPosX, DropItem.MidPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.35, 0.0, "", "", "OurWhenAttackDropLand", DropItemTag, kBattleMainIUGroupID)
	if DropItem.StartX < DropItem.MidPosX then
		OurAttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(0, 360, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0)
	else
		OurAttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(360, 0, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0)
	end
end

function OurWhenAttackDropLand(ft, c, ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= OurAttackDropList[DropType][Index]
	OurAttackDropList[DropType][Index].AniID1 = nil
	OurAttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.MidPosX, DropItem.MidPosY, DropItem.LandPosX, DropItem.LandPosY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEOUT, 0.9, 0.0, "", "", "", ud, kBattleMainIUGroupID)
end

function DecideOurHeartCollectPos()
	local t 	= {}
	local c 	= 0
	for i = 0, 4 do
		local obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		local pos = t[randNum(c)]
		obj = BattleInfo[0].EnemyInfo[pos]
		PosX, PosY = StandPointToXY(kSideEnemySide, pos)
		return PosX, PosY - 50, pos
	else
		--XCLOG("OK IN DecideOurHeartCollectPos .. test failed")
		local pos = AutoDecideEnemyPos()
		if pos ~= nil then
			obj = BattleInfo[0].EnemyInfo[pos]
			PosX, PosY = StandPointToXY(kSideEnemySide, pos)
			return PosX, PosY - 50, pos
		else
			return nil
		end
	end
end

function DecideOurBPCollectPos()
	local t 	= {}
	local c 	= 0
	for i = 0, 4 do
		local obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.BeingShown == true and obj.BP < obj.MaxBP then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then
		local pos = t[randNum(c)]
		obj = BattleInfo[0].EnemyInfo[pos]
		local PosX, PosY = StandPointToXY(kSideEnemySide, pos)
		return PosX, PosY - 50, pos
	else
		--XCLOG("OK IN DecideOurBPCollectPos .. test failed")
		local pos = AutoDecideEnemyPos()
		if pos ~= nil then
			obj = BattleInfo[0].EnemyInfo[pos]
			local PosX, PosY = StandPointToXY(kSideEnemySide, pos)
			return PosX, PosY - 50, pos
		else
			return nil
		end
	end
end

function CollectOurDropHeart()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.1
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeHeart
	local MaxDropIndex 	= OurAttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= OurAttackDropList[DropType][DropIndex]
		if DropItem == nil then
			--XCLOG("OK IN CollectOurDropHeart ... DropItem == nil  DropType:" .. DropType .. " DropIndex:" .. DropIndex)
		end
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX, CollectPosY, TargetPos = DecideOurHeartCollectPos()
		if CollectPosX ~= nil then
			OurAttackDropList[DropType][DropIndex].TargetPos = TargetPos
			DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
			if OurAttackDropList[DropType][DropIndex].AniID1 ~= nil then
				cancelViewAnimation(OurAttackDropList[DropType][DropIndex].AniID1)
			end
			DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterOurDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
		end
	end
end

function CollectOurDropBP()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.2
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeBP
	local MaxDropIndex 	= OurAttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= OurAttackDropList[DropType][DropIndex]
		if DropItem == nil then
			--XCLOG("OK IN CollectOurDropBP ... DropItem == nil  DropType:" .. DropType .. " DropIndex:" .. DropIndex)
		end
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX, CollectPosY, TargetPos	= DecideOurBPCollectPos()
		if CollectPosX ~= nil then
			OurAttackDropList[DropType][DropIndex].TargetPos = TargetPos
			DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
			if DropItem.AniID1 ~= nil then
				cancelViewAnimation(DropItem.AniID1)
			end
			DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterOurDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
		end
	end
end

function CollectOurDrops()
	--XCLOG("OK IN CollectOurDrops .. ")
	--local delay = 0.1
--	MainFrame:setDelayEvent(delay, "CollectOurDropHeart", 0)
--	MainFrame:setDelayEvent(delay, "CollectOurDropBP", 0)
	
	CollectOurDropHeart()
	CollectOurDropBP()
end

function ClearOurDropList()
	--XCLOG("OK IN ClearOurDropList .. ")
	local MaxDropIndex
	for DropType = 1, 2 do
		MaxDropIndex = OurAttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			OurAttackDropList[DropType][DropIndex] = nil
		end
		OurAttackDropListSize[DropType] = 0
	end
end

function OurQuickCollectDrop()
	--XCLOG("OK IN OurQuickCollectDrop .. ")
	local MaxDropIndex, DropItem, viewTag
	for DropType = 1, 2 do
		MaxDropIndex = OurAttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			DropItem = OurAttackDropList[DropType][DropIndex]	
			if DropItem ~= nil then 
				if DropItem.AniID1 ~= nil then
					cancelViewAnimation(DropItem.AniID1)
				end
				viewTag = "ouratkdrp:" .. tostring(DropType) .. tostring(DropIndex)
				BFActionLayer:deleteSubView(viewTag)
				OurAttackDropList[DropType][DropIndex] = nil
			end
		end
		OurAttackDropListSize[DropType] = 0
	end
end

function AfterOurDroppedItemBeenCollected(ft, c, ud)
	----XCLOG("OK IN AfterOurDroppedItemBeenCollected " .. ud)
	local Amount	= int(ud / 100000)
	local ud1 		= int(ud % 100000)
	local DropType 	= int(ud1 / 10000)
	local Index		= int(ud1 % 10000)
	local DropItem 	= OurAttackDropList[DropType][Index]
		
	local viewTag = "ouratkdrp:" .. tostring(DropType) .. tostring(Index)
	BFActionLayer:deleteSubView(viewTag)	
	if DropType == kAttackDropTypeHeart then
		if DropItem.TargetPos ~= nil then
			RestoreEnemyHP(DropItem.TargetPos, Amount)
		end
	elseif DropType == kAttackDropTypeBP then
		if DropItem.TargetPos ~= nil then
			RestoreEnemyBP(DropItem.TargetPos, Amount)
		end
	end
	OurAttackDropList[DropType][Index] = nil
end

function IsOurAttackDropAllCollect()
	for DropType = 1, 2 do
		local MaxDropIndex = OurAttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			if OurAttackDropList[DropType][DropIndex] ~= nil then
				return false
			end
		end
	end
	return true
end

function HasAnyOurAttackDrops()
	local n1 = OurAttackDropListSize[1]
	local n2 = OurAttackDropListSize[2]
	return ((n1 + n2) > 0)
end

function RestoreEnemyHP(Pos, HeartCount)
	local obj 		= BattleInfo[0].EnemyInfo[Pos]
	local oldHP 	= obj.HP
	local deltaHP 	= int(CalculateRecuPoint(kSideEnemySide, Pos) * 0.2) * HeartCount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreEnemyHP  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	SetCmdBtnHP(kSideEnemySide, PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideEnemySide, Pos)
    X					= X + randNum(30) -  25
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
	ShowHP(int(deltaHP), X, Y, kHPShowDamageSizeM, false)
end

function RestoreEnemyBP(Pos, BPCount)
	--XCLOG("OK IN RestoreEnemyBP .. " .. BPCount)
	local obj = BattleInfo[0].EnemyInfo[Pos]
	local oldBP = obj.BP
	local newBP = oldBP + BPCount
	if newBP > obj.MaxBP then
		newBP = obj.MaxBP
	end
	SetCmdBtnBP(kSideEnemySide, PosToCmdIndex(Pos), newBP, obj.MaxBP)
end

-- *************************************************************************************************************
-- Buff System  Functions ---
-- *************************************************************************************************************
BuffIconPath = "png/item/buff/"

--1-buff
--2-debuff
--3-异常状态

--kBuffTypeAddBuff 			= 1			-- Buff
--kBuffTypeDeBuff 			= 2			-- DeBuff
--kBuffTypeAbnormalState	= 3			-- 异常状态

--kBuffEffectTypeNone 				= 0
--kBuffEffectTypeHP						= 1
--kBuffEffectTypeAtk					= 2
--kBuffEffectTypeDef					= 3
--kBuffEffectTypeRes					= 4
--kBuffEffectTypeHatred				= 5		--仇恨
--kBuffEffectTypeSpeed				= 6
--kBuffEffectTypeCritRate 			= 7		--暴击率
--kBuffEffectTypeExtraCriticalDamage  = 8  	--暴击额外伤害
--kBuffEffectTypeHPPercentage 		= 9		--HP
--kBuffEffectTypeAtkPercentage 		= 10 	--攻击百分比
--kBuffEffectTypeDefPercentage 		= 11 	--防御百分比
--kBuffEffectTypeResPercentage		= 12
--kBuffEffectTypeSpeedPercentage 		= 13	--速度
--kBuffEffectTypeRestoreHP			= 14  	--持续回血 / 掉血
--kBuffEffectTypeHit					= 15
--kBuffEffectTypeMiss					= 16
--kBuffEffectTypeAC					= 17
--kBuffEffectTypeAbsDmg				= 18
--kBuffEffectTypeDmgReduce			= 19


local BuffTable 		= nil
BuffIconSwitchTimer 	= nil

function BuffSystemInitialization()
	TempBuffDataBaseInit()
	ResetBuffSystem()
	BuffIconSwitchTimer = RegistTimerEvent(1.8, BuffIconSwitchTimerFunction, nil)
	EnableTimer(BuffIconSwitchTimer)
end

function ResetBuffSystem()
	TempBuffDataBaseReset()
	ResetAbnormalStatus()
	
	BuffTable = nil
	BuffTable = {}
	BuffTable[kSideOurSide] 	= {}
	BuffTable[kSideEnemySide] 	= {}
	
	for i = kPosition0, kPosition4 do
		BuffTable[kSideOurSide][i] = {}
		BuffTable[kSideOurSide][i].Buff = {}
		BuffTable[kSideOurSide][i].BuffCapacity = 0
		BuffTable[kSideOurSide][i].BuffIconDisplayIndex = -1
		BuffTable[kSideOurSide][i].BuffCount = 0
		if OurTeam[i] ~= nil then
			HideRoleObjBuffIcon(OurTeam[i])
		end
		
		BuffTable[kSideEnemySide][i] = {}
		BuffTable[kSideEnemySide][i].Buff = {}
		BuffTable[kSideEnemySide][i].BuffCapacity = 0
		BuffTable[kSideEnemySide][i].BuffIconDisplayIndex = -1
		BuffTable[kSideEnemySide][i].BuffCount = 0
		if BattleInfo[0] ~= nil and BattleInfo[0].EnemyInfo ~= nil then
			if BattleInfo[0].EnemyInfo[i] ~= nil and BattleInfo[0].EnemyInfo[i].BuffIconView ~= nil then
				HideRoleObjBuffIcon(BattleInfo[0].EnemyInfo[i])
			end
		end
	end
end


function ShowRoleObjBuffIcon(obj)
	if obj.AbnormalIconView:isHide() == false then
		if obj.BuffIconView:isHide() == false then

		else
			
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 - 1)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX + 1)
		end
	else
		if obj.BuffIconView:isHide() == false then

		else
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
	obj.BuffIconView:setHide(false)
end

function HideRoleObjBuffIcon(obj)
	if obj.AbnormalIconView:isHide() == true then
		if obj.BuffIconView:isHide() == true then

		else
			
		end
	else
		if obj.BuffIconView:isHide() == true then

		else
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
	obj.BuffIconView:setHide(true)
end



function BuffIconSwitchTimerFunction()
	local i 				= 0
	local max_i			 	= 0
	local curr_i			= 0
	local BuffItems			= nil
	local lastIndex 		= 0
	local iconfile			= ""
	local obj			 	= nil
	for pos = kPosition0, kPosition4 do
		obj = OurTeam[pos]
		if obj ~= nil and BuffTable[kSideOurSide][pos].BuffCount > 0 then
			BuffItems 	= BuffTable[kSideOurSide][pos].Buff
			lastIndex 	= BuffTable[kSideOurSide][pos].BuffIconDisplayIndex
			max_i 		= BuffTable[kSideOurSide][pos].BuffCapacity
			for i = 1, max_i do
				curr_i = int((i + lastIndex) % max_i)
				if BuffItems[curr_i] ~= nil and BuffItems[curr_i].Invisible ~= true then
					iconfile = BuffIconPath .. BuffItems[curr_i].Info.icon
					thisGroup:RetainDynamicImage(iconfile)
--					--XCLOG("OK IN BuffIconSwitchTimerFunction kSideOurSide ... iconfile " .. iconfile .. " i :" .. i)
					obj.BuffIconView:setDynamicImage(iconfile)
					BuffTable[kSideOurSide][pos].BuffIconDisplayIndex = curr_i
					break
				end
			end
		end
		
		obj = BattleInfo[0].EnemyInfo[pos]
		if obj ~= nil and BuffTable[kSideEnemySide][pos].BuffCount > 0 then
			BuffItems 	= BuffTable[kSideEnemySide][pos].Buff
			lastIndex 	= BuffTable[kSideEnemySide][pos].BuffIconDisplayIndex
			max_i 		= BuffTable[kSideEnemySide][pos].BuffCapacity
			for i = 1, max_i do
				curr_i = int((i + lastIndex) % max_i)
				if BuffItems[curr_i] ~= nil and BuffItems[curr_i].Invisible ~= true then
					iconfile = BuffIconPath .. BuffItems[curr_i].Info.icon
--					--XCLOG("OK IN BuffIconSwitchTimerFunction kSideEnemySide ... iconfile " .. iconfile .. " i :" .. i)
					thisGroup:RetainDynamicImage(iconfile)
					obj.BuffIconView:setDynamicImage(iconfile)
					BuffTable[kSideEnemySide][pos].BuffIconDisplayIndex = curr_i
					break
				end
			end
		end
	end
	AbnormalIconSwitchTimerFunction()
end

function BuffID2BuffBaseTable(buffID)
	--XCLOG("OK IN BuffID2BuffBaseTable buffID:" .. buffID)
	local str = DataCenterGetUserArchiveObjectString("buff_base&&" .. buffID)
	--XCLOG("OK IN BuffID2BuffBaseTable str:" .. tostring(str))
	local tbl = nil
	if str ~= nil then
		tbl = json4lua_decode(str)
	else
		tbl = QueryTmpBuffObjInTempBuffDataBase(buffID)
	end
	return tbl
end

function RegisterNewBuff(Side, Pos, BuffID, ASide, APos, Invisible)
	--XCLOG("OK IN RegisterNewBuff ... BuffID:" .. BuffID .. " Side:" .. Side .. " Pos:" .. Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	if obj == nil then
		return
	end
	local tmpBuffTable 	= BuffTable[Side][Pos]
	local buffItems		= tmpBuffTable.Buff
	local max_i 		= tmpBuffTable.BuffCapacity - 1
	local TmpBuffInfo	= BuffID2BuffBaseTable(BuffID)
	if TmpBuffInfo == nil then
		return
	end

	if TmpBuffInfo.effectType == kBuffEffectTypeImmuneAbnormal then
		--XCLOG("effectType .. kBuffEffectTypeImmuneAbnormal")
		for i=1,5 do
			if HasAbnormalStatus(Side, Pos, i) > 0 then
				--XCLOG("HasAbnormalStatus .. kBuffEffectTypeImmuneAbnormal" .. i)
				RemoveAbnormalStatusByType(Side, Pos, i)
			end
		end
	end


	local InsertPos = nil
	for i = 0, max_i do
		if buffItems[i] == nil then
			InsertPos = i
		else
			if buffItems[i].BuffID == BuffID and buffItems[i].ASide == ASide and buffItems[i].APos == APos then
				InsertPos = i
			end
		end
	end
	if InsertPos == nil then
		InsertPos = max_i + 1
		BuffTable[Side][Pos].BuffCapacity = BuffTable[Side][Pos].BuffCapacity + 1
	end
	
	BuffTable[Side][Pos].BuffCount = BuffTable[Side][Pos].BuffCount + 1
	BuffTable[Side][Pos].Buff[InsertPos] = nil
	BuffTable[Side][Pos].Buff[InsertPos] = {}
	BuffTable[Side][Pos].Buff[InsertPos].BuffID = BuffID
	BuffTable[Side][Pos].Buff[InsertPos].Info = TmpBuffInfo
	BuffTable[Side][Pos].Buff[InsertPos].ASide = ASide
	BuffTable[Side][Pos].Buff[InsertPos].APos = APos
	if Invisible == true then
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = true
	else
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = false
	end
	if TmpBuffInfo.effectValue < 0 then
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = true
	else
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = false
	end
	
	if BuffID == 1364 then
		--XCLOG("... ChrisDEBUGBUFF OK IN RegisterNewBuff ... buffid:" .. tostring(BuffTable[Side][Pos].Buff[InsertPos].Info.rounds));
	end
	BuffTable[Side][Pos].Buff[InsertPos].Rounds = BuffTable[Side][Pos].Buff[InsertPos].Info.rounds
	if Invisible ~= true then
		ShowRoleObjBuffIcon(obj)
	end
end

function HasImmuneAbnormalBuff(Side, Pos, Type)
	--XCLOG("OK IN HasImmuneAbnormalBuff .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " Type:" .. tostring(Type))
	local t = BuffTable[Side][Pos].Buff
	for key, value in pairs(t) do
		--XCLOG("BuffTable..gg .. " .. key)
		if t[key].Info.effectType == Type then
			return key+1
		end
	end
	return 0
end

function RegisterNewBuffByBuffObj(Side, Pos, BuffObj, ASide, APos, Invisible)
	if BuffObj == nil then
		return
	end
	--XCLOG("OK IN RegisterNewBuffByBuffObj ... buffid:" .. tostring(BuffObj.id) .. " Side:" .. Side .. " Pos:" .. Pos )
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	if obj == nil then
		return
	end
	local tmpBuffTable 	= BuffTable[Side][Pos]
	local buffItems		= tmpBuffTable.Buff
	local max_i 		= tmpBuffTable.BuffCapacity - 1
	local TmpBuffInfo	= BuffObj
	if TmpBuffInfo == nil then
		return
	end

	local InsertPos		= nil
	for i = 0, max_i do
		if buffItems[i] == nil then
			InsertPos = i
		else
			if buffItems[i].BuffID == BuffID and buffItems[i].ASide == ASide and buffItems[i].APos == APos then
				InsertPos = i
			end
		end
	end
	if InsertPos == nil then
		InsertPos = max_i + 1
		BuffTable[Side][Pos].BuffCapacity = BuffTable[Side][Pos].BuffCapacity + 1
	end
	
	BuffTable[Side][Pos].BuffCount = BuffTable[Side][Pos].BuffCount + 1
	BuffTable[Side][Pos].Buff[InsertPos] = nil
	BuffTable[Side][Pos].Buff[InsertPos] = {}
	BuffTable[Side][Pos].Buff[InsertPos].BuffID = TmpBuffInfo.id
	BuffTable[Side][Pos].Buff[InsertPos].Info = TmpBuffInfo
	BuffTable[Side][Pos].Buff[InsertPos].ASide = ASide
	BuffTable[Side][Pos].Buff[InsertPos].APos = APos
	if Invisible == true then
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = true
	else
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = false
	end
	if TmpBuffInfo.effectValue < 0 then
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = true
	else
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = false
	end

	BuffTable[Side][Pos].Buff[InsertPos].Rounds = BuffTable[Side][Pos].Buff[InsertPos].Info.rounds	
	if Invisible ~= true then
		ShowRoleObjBuffIcon(obj)
	end
end

function FindExistBuffIndexByEffectType(Side, Pos, EffectType)
	local tmpBuffTable 	= BuffTable[Side][Pos]
	local buffItems		= tmpBuffTable.Buff
	local max_i 		= tmpBuffTable.BuffCapacity - 1
	local index			= nil
	for i = 0, max_i do
		if buffItems[i] ~= nil and buffItems[i].Info.effectType == EffectType then
			index = i
			break 
		end
	end
	return index
end

function DeleteAllBuff()
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= 0
	local BuffItems			= nil
	local tmpRounds			= 0

	for i = kPosition0, kPosition4 do
		BuffIteratorEnd = BuffTable[kSideOurSide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideOurSide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			if BuffItems[BuffIterator] ~= nil then
				BuffTable[kSideOurSide][i].Buff[BuffIterator].Rounds = 0
				DeleteBuffByIndex(kSideOurSide, i, BuffIterator)
			end
		end
		
		BuffIteratorEnd = BuffTable[kSideEnemySide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideEnemySide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			if BuffItems[BuffIterator] ~= nil then
				BuffTable[kSideEnemySide][i].Buff[BuffIterator].Rounds = 0
				DeleteBuffByIndex(kSideEnemySide, i, BuffIterator)
			end
		end
	end
end

function HasAnyDebuffStatus(Side, Pos)
	--XCLOG("ok in HasAnyDebuffStatus .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local b = BuffTable[Side][Pos]
	local BuffIteratorEnd 	= b.BuffCapacity - 1
	local buffs = b.Buff
	for i = 0, BuffIteratorEnd do
		if buffs[i] ~= nil and buffs[i].IsDeBuff == true then
			return true
		end
	end
	return false
end

function DeleteDeBuff(Side, Pos)
	--XCLOG("ok in DeleteDeBuff .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local b = BuffTable[Side][Pos]
	local BuffIteratorEnd 	= b.BuffCapacity - 1
	local buffs = b.Buff
	for i = 0, BuffIteratorEnd do
		if buffs[i] ~= nil and buffs[i].IsDeBuff == true then
			DeleteBuffByIndex(Side, Pos, i)
		end
	end
end

function FindInvisibleBuff(Side, Pos)
	local b = BuffTable[Side][Pos]
	local BuffIteratorEnd 	= b.BuffCapacity - 1
	local buffs = b.Buff
	local buff = nil
	for i = 0, BuffIteratorEnd do
		buff = buffs[i]
		if buff ~= nil and buff.Invisible == true then
			return i
		end
	end
	return -1
end

function DeleteBuffByIndex(Side, Pos, BuffIndex)
	--XCLOG("OK IN DeleteBuffByIndex .. SIDE:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " BuffIndex:" .. tostring(BuffIndex))
	local buffItem = BuffTable[Side][Pos].Buff[BuffIndex]
	BuffTable[Side][Pos].Buff[BuffIndex] = nil
	RemoveBuffEffect(Side, Pos, buffItem)
	local tmpCount = BuffTable[Side][Pos].BuffCount
	tmpCount = tmpCount - 1
	if tmpCount <= 0 then
		tmpCount = 0
		if Side == kSideOurSide then
			HideRoleObjBuffIcon(OurTeam[Pos])
		else
			HideRoleObjBuffIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	end
	BuffTable[Side][Pos].BuffCount = tmpCount
end

function RemoveBuffEffect(Side, Pos, buffItem)
	local bt = buffItem.Info.effectType
	if bt == kBuffEffectTypeHatred then
		RemoveHatredBuff(Side, Pos)
	elseif bt == kBuffEffectTypeHPPercentage then
		RemoveHPPercentageBuff(Side, Pos)
	elseif bt == kBuffEffectTypeHP then
		RemoveHealthPointBuff(Side, Pos)
	elseif bt == kBuffEffectTypeSpeedPercentage then
		RemoveSpeedPercentageBuff(Side, Pos)
	end
end

function DeleteBuffByID(Side, Pos, BuffID)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil and BuffItems[BuffIterator].BuffID == BuffID then
			BuffTable[Side][Pos].Buff[BuffIterator] = nil
			local tmpCount = BuffTable[Side][Pos].BuffCount
			tmpCount = tmpCount - 1
			if tmpCount <= 0 then
				tmpCount = 0
				if Side == kSideOurSide then
					HideRoleObjBuffIcon(OurTeam[Pos])
				else
					HideRoleObjBuffIcon(BattleInfo[0].EnemyInfo[Pos])
				end
			end
			BuffTable[Side][Pos].BuffCount = tmpCount
			break
		end
	end
end

function DeleteBuffByPos(Side, Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			DeleteBuffByIndex(Side, Pos, BuffIterator)
		end
	end			
	if Side == kSideOurSide then
		HideRoleObjBuffIcon(OurTeam[Pos])
	else
		HideRoleObjBuffIcon(BattleInfo[0].EnemyInfo[Pos])
	end
	BuffTable[Side][Pos].BuffCount = 0			
end

function SmartShowBuffIcon(Side, Pos)
	--XCLOG("OK IN SmartShowBuffIcon .. Side:" .. Side .. " Pos:" .. Pos)
	SmartShowAbnormalIcon(Side, Pos)
	if BuffTable[Side][Pos] == nil then
		--XCLOG("OK IN SmartShowBuffIcon .. RETURN")
		return
	end
	local tmpCount = BuffTable[Side][Pos].BuffCount
	if tmpCount > 0 then
		if Side == kSideOurSide then
			ShowRoleObjBuffIcon(OurTeam[Pos])
		else
			ShowRoleObjBuffIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	else
		--XCLOG("OK IN SmartShowBuffIcon .. RETURN2")
	end
end

function SmartHideBuffIcon(Side, Pos)
	SmartHideAbnormalIcon(Side, Pos)
	if BuffTable[Side][Pos] == nil then
		return
	end
	local tmpCount = BuffTable[Side][Pos].BuffCount
	if tmpCount > 0 then
		if Side == kSideOurSide then
			HideRoleObjBuffIcon(OurTeam[Pos])
		else
			HideRoleObjBuffIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	end
end

function CreateOnRoleBuffImageView(RoleView, Side)
	--XCLOG("OK IN CreateOnRoleBuffImageView..")
	local W = 32
	local H = 29
	local X = RoleView.FootPosX - W - 1
	local Y = RoleView.FootPosY - 180 + H
	local iv = AddImageView(RoleView.MainView, "b", X, Y, W, H, true, false, false, nil)
	return iv
end

function GetBuffInfo(BuffEffectType, Side, Pos)
--	--XCLOG("OK IN GetBuffInfo.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	local BuffItemInfo		= nil
	local Value				= 0
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			BuffItemInfo = BuffItems[BuffIterator].Info
			if BuffItemInfo ~= nil then
				if BuffItemInfo.effectType == BuffEffectType then
					Value = Value + BuffItemInfo.effectValue
				end
			end
		end
	end
	if tonumber(Value * 100) == 33 then 
		--XCLOG("BuffItems BuffItems BuffItems " .. json4lua_encode(BuffItems))
	end
	return Value
end

function GetBuffInfoWithSource(BuffEffectType, Side, Pos)
--	--XCLOG("OK IN GetBuffInfo.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	local BuffItemInfo		= nil
	local Value				= 0
	local ASide				= 0
	local APos				= 0
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			BuffItemInfo = BuffItems[BuffIterator].Info
			if BuffItemInfo ~= nil then
				if BuffItemInfo.effectType == BuffEffectType then
					Value = Value + BuffItemInfo.effectValue
					ASide = BuffItems[BuffIterator].ASide
					APos  = BuffItems[BuffIterator].APos
				end
			end
		end
	end
	return Value, ASide, APos
end

function GetAddHPBuffInfoWithSource(BuffEffectType, Side, Pos)
	--XCLOG("OK IN GetAddHPBuffInfoWithSource.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	local BuffItemInfo		= nil
	local Value				= 0
	local ASide				= 0
	local APos				= 0
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			BuffItemInfo = BuffItems[BuffIterator].Info
			if BuffItemInfo ~= nil then
				if BuffItemInfo.effectType == BuffEffectType and BuffItemInfo.effectValue > 0 then
					Value = Value + BuffItemInfo.effectValue
					ASide = BuffItems[BuffIterator].ASide
					APos  = BuffItems[BuffIterator].APos
				end
			end
		end
	end
	return Value, ASide, APos
end

function GetDecHPBuffInfoWithSource(BuffEffectType, Side, Pos)
	--XCLOG("OK IN GetDecHPBuffInfoWithSource.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	local BuffItemInfo		= nil
	local Value				= 0
	local ASide				= 0
	local APos				= 0
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			BuffItemInfo = BuffItems[BuffIterator].Info
			if BuffItemInfo ~= nil then
				if BuffItemInfo.effectType == BuffEffectType and BuffItemInfo.effectValue < 0 then
					Value = Value + BuffItemInfo.effectValue
					ASide = BuffItems[BuffIterator].ASide
					APos  = BuffItems[BuffIterator].APos
				end
			end
		end
	end
	return Value, ASide, APos
end

function CheckPetSkillBuffStatus()
	local cmdIndex = 0
	for pos = 0, 4 do
		cmdIndex = PosToCmdIndex(pos)
		if FindInvisibleBuff(kSideOurSide, pos) >= 0 then
			InfoPanelCtrl[kSideOurSide][pos].PetSkillIndicator:setHide(false)
		else
			InfoPanelCtrl[kSideOurSide][pos].PetSkillIndicator:setHide(true)
		end

		if FindInvisibleBuff(kSideEnemySide, pos) >= 0 then
			InfoPanelCtrl[kSideEnemySide][pos].PetSkillIndicator:setHide(false)
		else
			InfoPanelCtrl[kSideEnemySide][pos].PetSkillIndicator:setHide(true)
		end
	end
end

function UpdateBuffSystem()
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= 0
	local BuffItems			= nil
	local tmpRounds			= 0
	ExecuteRestoreHPBuff()
	for i = kPosition0, kPosition4 do
		BuffIteratorEnd = BuffTable[kSideOurSide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideOurSide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			if BuffItems[BuffIterator] ~= nil then
				tmpRounds = BuffItems[BuffIterator].Rounds
				if tmpRounds > 0 then
					--XCLOG("OK IN UpdateBuffSystem .. kSideOurSide .. ROUND -1   ID:" .. BuffTable[kSideOurSide][i].Buff[BuffIterator].BuffID)
					BuffTable[kSideOurSide][i].Buff[BuffIterator].Rounds = tmpRounds - 1
					if BuffTable[kSideOurSide][i].Buff[BuffIterator].Rounds <= 0 then
						--XCLOG("OK IN UpdateBuffSystem .. kSideOurSide .. CANCELED   ID:" .. BuffTable[kSideOurSide][i].Buff[BuffIterator].BuffID)
						DeleteBuffByIndex(kSideOurSide, i, BuffIterator)
					end
				end
			end
		end
		
		BuffIteratorEnd = BuffTable[kSideEnemySide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideEnemySide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			if BuffItems[BuffIterator] ~= nil then
				tmpRounds = BuffItems[BuffIterator].Rounds
				if tmpRounds > 0 then
					--XCLOG("OK IN UpdateBuffSystem .. kSideEnemySide .. ROUND -1   ID:" .. BuffTable[kSideEnemySide][i].Buff[BuffIterator].BuffID)
					BuffTable[kSideEnemySide][i].Buff[BuffIterator].Rounds = tmpRounds - 1
					if BuffTable[kSideEnemySide][i].Buff[BuffIterator].Rounds <= 0 then
						--XCLOG("OK IN UpdateBuffSystem .. kSideEnemySide .. CANCELED   ID:" .. BuffTable[kSideEnemySide][i].Buff[BuffIterator].BuffID)
						DeleteBuffByIndex(kSideEnemySide, i, BuffIterator)
					end
				end
			end
		end
	end
	CheckPetSkillBuffStatus()
end

function ExecuteRestoreHPBuff()
	ExecuteAddHPBuff()
	ExecuteDecHPBuff()
end

function ExecuteAddHPBuff()
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 4 do
		Side = kSideOurSide
		BuffValue, ASide, APos = GetAddHPBuffInfoWithSource(kBuffEffectTypeRestoreHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreOurHP2 ...")
				RestoreOurHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreOurHP2 ... reduce...")
				local Damage = int(BuffValue * TargetObj.HP)
				RestoreOurHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
		
		Side = kSideEnemySide
		BuffValue, ASide, APos = GetAddHPBuffInfoWithSource(kBuffEffectTypeRestoreHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = BattleInfo[0].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = BattleInfo[0].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ...reduce...")
				local Damage = int(BuffValue * TargetObj.HP)
				RestoreEnemyHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
	end
end

function ExecuteDecHPBuff()
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	local CurChannel = getConfig("channel")
	for Pos = 0, 4 do
		Side = kSideOurSide
		BuffValue, ASide, APos = GetDecHPBuffInfoWithSource(kBuffEffectTypeRestoreHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ...")
				RestoreOurHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ... reduce...")
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 .." .. Damage)
				if (IsYNPlatformChannel() == false) then
					local dmgReduce = TargetObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideOurSide, Pos) / 100)
					--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ...伤害减免..." .. dmgReduce)
					if dmgReduce == nil then
						dmgReduce = 0
					end
					Damage = int(Damage * (1.0 - dmgReduce))
					if Damage > 0 then
						Damage = 0
					end
					--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ... reduce... Damage:" .. tostring(Damage))
					RestoreOurHP3(Pos, Damage)
				else
					RestoreOurHP2(Pos, Damage)
				end
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
		
		Side = kSideEnemySide
		BuffValue, ASide, APos = GetDecHPBuffInfoWithSource(kBuffEffectTypeRestoreHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = BattleInfo[0].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = BattleInfo[0].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...reduce...")
				local Damage = int(BuffValue * TargetObj.HP)				
				if IsYNPlatformChannel() == false then
					local dmgReduce = TargetObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideEnemySide, Pos) / 100)
					--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...伤害减免..." .. dmgReduce)
					if dmgReduce == nil then
						dmgReduce = 0
					end
					Damage = int(Damage * (1.0 - dmgReduce))
					if Damage > 0 then
						Damage = 0
					end
					--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ... reduce... Damage:" .. tostring(Damage))
					RestoreEnemyHP3(Pos, Damage)
				else
					RestoreEnemyHP2(Pos, Damage)
				end
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
	end
end

function ExecuteHatredBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHatredBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
		local BuffValue = nil
		BuffValue = GetBuffInfo(kBuffEffectTypeHatred, Side, Pos)
		if BuffValue ~= 0 then
			--XCLOG("OK IN ExecuteHatredBuff 1 ...")
			SetHatredTable(Side, Pos, TargetObj.Hatred + BuffValue)
			UpdateHatredTable(Side)
			UpdateHatredParticleFX(Side)
		end
	end
end

function RemoveHatredBuff(Side, Pos)
	--XCLOG("OK IN RemoveHatredBuff ... Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil then
		--XCLOG("OK IN RemoveHatredBuff 1 ...")
		SetHatredTable(Side, Pos, TargetObj.Hatred)
		UpdateHatredTable(Side)
		UpdateHatredParticleFX(Side)
	end
end

function ExecuteHPPercentageBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHPPercentageBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
		local BuffValue = nil
		BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, Side, Pos)
		if BuffValue ~= 0 then
			--XCLOG("OK IN ExecuteHPPercentageBuff 1 ...")
			local extra = 0
			if Side == kSideOurSide then
				extra = ExtraTeamCheerUpAttribs.HealthPoint
			else
				if TargetObj.IsBot == true then
					extra = 0
				else
					extra = RivalExtraTeamCheerUpAttribs.HealthPoint
				end
			end
			local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * (TargetObj.Attrib.HP_ADD + BuffValue) + extra)
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
			SetCmdBtnHP(Side, PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
		end
	end
end 

function RemoveHPPercentageBuff(Side, Pos)
	--XCLOG("OK IN RemoveHPPercentageBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil then
		local BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, Side, Pos)
		--XCLOG("OK IN RemoveHPPercentageBuff 1 ...BuffValue:" .. tostring(BuffValue))
		local extra = 0
		if Side == kSideOurSide then
			extra = ExtraTeamCheerUpAttribs.HealthPoint
		else
			if TargetObj.IsBot == true then
				extra = 0
			else
				extra = RivalExtraTeamCheerUpAttribs.HealthPoint
			end
		end
		local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * (TargetObj.Attrib.HP_ADD + BuffValue) + extra)
		local ol = TargetObj.MaxHP
		local nh = int(TargetObj.HP * (nl / ol))
		TargetObj.MaxHP = nl
		TargetObj.HP 	= nh
		SetCmdBtnHP(Side, PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
	end
end 

function ExecuteHealthPointBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHealthPointBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
		local BuffValue = nil
		BuffValue = GetBuffInfo(kBuffEffectTypeHP, Side, Pos)
		if BuffValue ~= 0 then
			--XCLOG("OK IN ExecuteHealthPointBuff 1 ...")
			local extra = 0
			if Side == kSideOurSide then
				extra = ExtraTeamCheerUpAttribs.HealthPoint
			else
				if TargetObj.IsBot == true then
					extra = 0
				else
					extra = RivalExtraTeamCheerUpAttribs.HealthPoint
				end
			end
			local nl = math.ceil((TargetObj.Attrib.HEALTH_POINT + BuffValue) * TargetObj.Attrib.HP_ADD + extra)
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
			SetCmdBtnHP(Side, PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
		end
	end
end 

function RemoveHealthPointBuff(Side, Pos)
	--XCLOG("OK IN RemoveHealthPointBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil then
		--XCLOG("OK IN RemoveHealthPointBuff 1 ...")
		local extra = 0
		if Side == kSideOurSide then
			extra = ExtraTeamCheerUpAttribs.HealthPoint
		else
			if TargetObj.IsBot == true then
				extra = 0
			else
				extra = RivalExtraTeamCheerUpAttribs.HealthPoint
			end
		end
		local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * TargetObj.Attrib.HP_ADD + extra)
		local ol = TargetObj.MaxHP
		local nh = int(TargetObj.HP * (nl / ol))
		TargetObj.MaxHP = nl
		TargetObj.HP 	= nh
		SetCmdBtnHP(Side, PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
	end
end 

function ExecuteSpeedPercentageBuff(Side, Pos)
	--XCLOG("OK IN ExecuteSpeedPercentageBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
		local BuffValue = nil
		BuffValue = GetBuffInfo(kBuffEffectTypeSpeedPercentage, Side, Pos)
		if BuffValue ~= 0 then
			--XCLOG("OK IN ExecuteSpeedPercentageBuff 1 ..."..TargetObj.Attrib.SPEED .. "   " .. tostring(TargetObj.Attrib.SPEED_ADD) .. "    " .. tostring(BuffValue))
			TargetObj.Speed = TargetObj.Attrib.SPEED * (TargetObj.Attrib.SPEED_ADD + BuffValue)
			InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:setText(tostring(math.floor(TargetObj.Speed)))
			-- local channelID = getChannel()
			-- if channelID == CHANNEL_APP_THAI or channelID == CHANNEL_ANDROID_THAI then
			-- 	--XCLOG("OK SHOW XXXXXXX "..InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:getX())
			-- 	local Offx = InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:checkLabelStrWidth(tostring(TargetObj.Speed)) / 2
			-- 	InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:setX(SpeedOffX[Side][PosToCmdIndex(Pos)] - Offx + 2)
			-- end
			--XCLOG("OK SHOW Num @@#!!##")
			AOASlotSortBySpeedForTheLeft()
		end
	end
end 

function RemoveSpeedPercentageBuff(Side, Pos)
	--XCLOG("OK IN RemoveSpeedPercentageBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[0].EnemyInfo[Pos]
	end
	if TargetObj ~= nil then
		local BuffValue = 0
		BuffValue = GetBuffInfo(kBuffEffectTypeSpeedPercentage, Side, Pos)
		--XCLOG("OK IN RemoveSpeedPercentageBuff 1 ...")
		TargetObj.Speed = TargetObj.Attrib.SPEED * (TargetObj.Attrib.SPEED_ADD + BuffValue)
		InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:setText(tostring(math.floor(TargetObj.Speed)))
		-- local channelID = getChannel()
		-- if channelID == CHANNEL_APP_THAI or channelID == CHANNEL_ANDROID_THAI then
		-- 	--XCLOG("OK SHOW XXXXXXX "..InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:getX())
		-- 	local Offx = InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:checkLabelStrWidth(tostring(TargetObj.Speed)) / 2
		-- 	InfoPanelCtrl[Side][PosToCmdIndex(Pos)].SpeedValue:setX(SpeedOffX[Side][PosToCmdIndex(Pos)] - Offx + 2)
		-- end
	end
end 







-- *************************************************************************************************************
-- Hatred Point  Functions ---
-- *************************************************************************************************************
HatredFXViewTable = nil
HatredTmpTable = nil

function HatredInitialization()
	ResetHatredFXViewTable()
	ClearHatredTable()
end

function ResetHatredFXViewTable()
	HatredFXViewTable = nil
	HatredFXViewTable = {}
	HatredFXViewTable[kSideOurSide] = {}
	HatredFXViewTable[kSideEnemySide] = {}
	for i = 0, 4 do
		HatredFXViewTable[kSideOurSide][i] = {}
		HatredFXViewTable[kSideOurSide][i].bv = nil
		HatredFXViewTable[kSideOurSide][i].fx = nil
		HatredFXViewTable[kSideOurSide][i].name = ""
		
		HatredFXViewTable[kSideEnemySide][i] = {}
		HatredFXViewTable[kSideEnemySide][i].bv = nil
		HatredFXViewTable[kSideEnemySide][i].fx = nil
		HatredFXViewTable[kSideEnemySide][i].name = ""
	end
end 

function ClearHatredTable()
	HatredTable = nil
	HatredTable = {}
	HatredTable[kSideOurSide] 	= {}
	HatredTable[kSideEnemySide] = {}
	for i = 1, 5 do
		HatredTable[kSideOurSide][i] = {}
		HatredTable[kSideOurSide][i].Pos = {}
		HatredTable[kSideOurSide][i].Hatred = -999999
		
		HatredTable[kSideEnemySide][i] = {}
		HatredTable[kSideEnemySide][i].Pos = {}
		HatredTable[kSideEnemySide][i].Hatred = -999999
	end
	
	HatredTmpTable = nil
	HatredTmpTable = {}
	HatredTmpTable[kSideOurSide] 	= {}
	HatredTmpTable[kSideEnemySide] = {}
	for i = 1, 5 do
		HatredTmpTable[kSideOurSide][i] = {}
		HatredTmpTable[kSideOurSide][i].Pos = -1
		HatredTmpTable[kSideOurSide][i].Hatred = -999999
		
		HatredTmpTable[kSideEnemySide][i] = {}
		HatredTmpTable[kSideEnemySide][i].Pos = -1
		HatredTmpTable[kSideEnemySide][i].Hatred = -999999
	end
end

function HatredCompare(a, b)
	if a.Hatred > b.Hatred then
		return true
	else
		return false
	end
end

function SetHatredTable(Side, Pos, HatredPoint)
	--XCLOG("OK IN SetHatredTable  SIDE:" .. Side .. " Pos:" .. Pos .. " HatredPoint:" .. HatredPoint)
	local t = HatredTmpTable[Side]
	local it = nil
	for i = 1, 5 do
		it = t[i]		
		if it.Pos == Pos then
			HatredTmpTable[Side][i].Hatred = HatredPoint
			break
		elseif it.Pos == -1 then
			HatredTmpTable[Side][i].Pos = Pos
			HatredTmpTable[Side][i].Hatred = HatredPoint
			break
		end
	end
	table.sort(HatredTmpTable[Side], HatredCompare)
	
	--for i = 1, 5 do
--		--XCLOG("OK IN SetHatredTable ... result:" .. i .. "  Pos:" .. HatredTmpTable[Side][i].Pos .. " HatredPoint:" .. HatredTmpTable[Side][i].Hatred)
--	end
end

function UpdateHatredTable(Side)
	--XCLOG("OK IN UpdateHatredTable  SIDE:" .. Side)
	local t 	= HatredTable[Side]
	local tt 	= HatredTmpTable[Side]
	local it 	= nil
	local itt	= nil
	local p 	= -1
	
	--for i = 1, 5 do				bad code
--		itt = tt[i]
--		p = itt.Pos
--		if p >= 0 then
--			for j = 1, 5 do
--				it = t[j]
--				if itt.Hatred >= it.Hatred then
--					HatredTable[Side][j].Hatred = itt.Hatred
--					table.insert(HatredTable[Side][j].Pos, p)
--					break
--				end
--			end
--		end
--	end
	
-- 每一次用HatredTmpTable的项目去填充HatredTable时，先要清空HatredTable， 防止重复填充
	for k = 1, 5 do
		HatredTable[Side][k].Pos = nil
		HatredTable[Side][k].Pos = {}
		HatredTable[Side][k].Hatred = -999999
	end
-- 用HatredTmpTable的项目去填充HatredTable ， HatredTmpTable里保存了当前仇恨变化后的5个角色的仇恨排名顺序
	for i = 1, 5 do
		itt = tt[i]
		p = itt.Pos
		if p >= 0 then
			for j = 1, 5 do
				it = t[j]
				if itt.Hatred >= it.Hatred then
					HatredTable[Side][j].Hatred = itt.Hatred
					table.insert(HatredTable[Side][j].Pos, p)
					break
				end
			end
		end
	end
	
	for i = 1, 5 do
		--XCLOG("OK IN UpdateHatredTable ... result  i:" .. i .. "   HatredPoint:" .. HatredTable[Side][i].Hatred)
		local n = #(HatredTable[Side][i].Pos)
		for j = 1, n do
			--XCLOG("OK IN UpdateHatredTable ... result     HatredPoint:" .. HatredTable[Side][i].Hatred .. " has position:" .. HatredTable[Side][i].Pos[j])
		end
	end
end

--function UpdateHatredParticleFX(Side)
--	local ht 	= HatredTable[Side]
--	local pt 	= nil
--	local pl	= 0
--	local p 	= -1
--	local obj 	= nil
--	local ot 	= nil
--	local fxn 	= ""
--	local fxo 	= nil
--	
--	if Side == kSideOurSide then
--		ot = OurTeam
--	else
--		ot = BattleInfo[0].EnemyInfo
--	end
--	for i = 1, 5 do
--		pt = ht[i].Pos
--		pl = #pt
--		for j = 1, pl do
--			p = pt[j]
--			obj = ot[p]
--			if obj ~= nil and obj.BeingShown == true then
--				fxn = HatredFXTable[i]
--				--XCLOG("OK IN UpdateHatredParticleFX .. SIDE:" .. Side .. " Pos:" .. p .. " FX:" .. fxn) 
--				fxo = HatredFXViewTable[Side][p]
--				if fxo.name ~= fxn then
--					HatredFXViewTable[Side][p].name = fxn
--					fxo.bv:setHide(false)
--					fxo.fx:setHide(false)
--					fxo.fx:setParticleAciton(fxn)
--					fxo.fx:setParticleLoop(-1)
--				end
--			end
--		end
--	end
--end

function UpdateHatredParticleFX(Side)
	local ht 	= HatredTable[Side]
	local pt 	= nil
	local pl	= 0
	local p 	= -1
	local obj 	= nil
	local ot 	= nil
	local fxn 	= ""
	local fxo 	= nil
	local h		= 0
	
	if Side == kSideOurSide then
		ot = OurTeam
	else
		ot = BattleInfo[0].EnemyInfo
	end
	for i = 1, 5 do
		--XCLOG("OK IN UpdateHatredParticleFX .. SIDE:" .. tostring(Side) .. " i:" .. i)
		pt = ht[i].Pos
		pl = #pt
		for j = 1, pl do
			p = pt[j]
			obj = ot[p]
			if obj ~= nil and obj.BeingShown == true then
				local buffValue = GetBuffInfo(kBuffEffectTypeHatred, Side, p)
--				--XCLOG("OK IN UpdateHatredParticleFX .. buffValue:" .. tostring(buffValue))
				h = obj.Hatred + buffValue
				if h > 100 and h <= 200 then
					fxn = HatredFXTable[6]
				elseif h > 200 then
					fxn = HatredFXTable[1]
				else
					fxn = ""
				end
				--XCLOG("OK IN UpdateHatredParticleFX .. SIDE:" .. Side .. " Pos:" .. p .. " FX:" .. fxn .. " hatredPoint:" .. tostring(h)) 
				fxo = HatredFXViewTable[Side][p]
				if fxn ~= "" then
					if fxo.name ~= fxn then
						HatredFXViewTable[Side][p].name = fxn
						fxo.bv:setHide(false)
						fxo.fx:setHide(false)
						fxo.fx:setParticleAciton(fxn)
						fxo.fx:setParticleLoop(-1)
					end
				else
					HatredFXViewTable[Side][p].name = ""
					fxo.bv:setHide(true)
				end
			end
		end
	end
end

function AddHatredParticleFXView(side, pos, OffsetX, OffsetY)
	local objRoleBaseView 	= nil
	local obj				= nil
	local roleInstance		= nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	roleInstance 	= obj.RoleView
	objRoleBaseView = obj.BaseView
	local ow = objRoleBaseView:getWidth()
	local oh = objRoleBaseView:getHeight()
	local bv = AddView(objRoleBaseView, tostring(side)..tostring(pos), roleInstance.FootPosX, roleInstance.FootPosY, ow, oh, false, true)
	local fx = bv:addControl("ParticleView");
    fx:setTag("0")
    fx:setSize(10, 100)
    fx:setPosition(0, 0)
    fx:setHide(true)
    bv:setRenderScaleAnchor(ANCHOR_TOPLEFT)
    
    bv:setRenderScaleY(0.26)
    bv:setZIndex(-100)
    objRoleBaseView:sortByZIndex()
    HatredFXViewTable[side][pos].bv = bv
    HatredFXViewTable[side][pos].fx = fx
    return bv
end



-- *************************************************************************************************************
-- Magic Suite Fx  Functions ---
-- *************************************************************************************************************

function MagicSuiteFXInit()

end

function AddMagicSuiteParticleFXView(side, pos, OffsetX, OffsetY)
	local objRoleBaseView 	= nil
	local obj				= nil
	local roleInstance		= nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	roleInstance 	= obj.RoleView
	objRoleBaseView = obj.BaseView
	local ow = objRoleBaseView:getWidth()
	local oh = objRoleBaseView:getHeight()
	local bv = AddView(objRoleBaseView, tostring(side)..tostring(pos), 0, 0, ow, oh, false, true)
	local fx = bv:addControl("ParticleView");
    fx:setTag("0")
    fx:setSize(10, 100)
    fx:setPosition(roleInstance.FootPosX, roleInstance.FootPosY + 20)
    fx:setHide(true)
    
    bv:setRenderScaleAnchor(ANCHOR_CENTER)
    bv:setRenderScaleX(0.6)
    bv:setRenderScaleY(0.6)
        
    bv:setZIndex(-99)
    objRoleBaseView:sortByZIndex()
    return bv, fx
end 

function TurnOnMagicSuiteParticleFX(side, pos, fx)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	obj.MagicSuiteFXBaseView:setHide(false)
	obj.MagicSuiteFXView:setHide(false)
	obj.MagicSuiteFXView:setParticleAciton(fx)
	obj.MagicSuiteFXView:setParticleLoop(-1)
end



-- *************************************************************************************************************
-- Battle Statistics  Functions ---
-- *************************************************************************************************************

BattleStatsInfo = nil

BattleStatsCtrlTable = {}
BattleStatsFrameView = nil

function BattleStatsInit()
	BattleStatsReset()
	BattleStatsCtrlInit()
end

function BattleStatsReset()
	BattleStatsInfo = nil
	BattleStatsInfo = {}
	
	BattleStatsInfo[kSideOurSide] = {}
	BattleStatsInfo[kSideEnemySide] = {}
	for i = 0, 5 do
		BattleStatsInfo[kSideOurSide][i] = {}
		BattleStatsInfo[kSideOurSide][i].ap = 0		-- Attack Point
		
		BattleStatsInfo[kSideEnemySide][i] = {}
		BattleStatsInfo[kSideEnemySide][i].ap = 0	-- Attack Point
	end
end

function BattleStatsRecordNewAttack(Side, Pos, Damage)
	if Damage < 0 then
		Damage = -Damage
	end
	if BattleStatsInfo[Side] ~= nil and BattleStatsInfo[Side][Pos] ~= nil then
		BattleStatsInfo[Side][Pos].ap = BattleStatsInfo[Side][Pos].ap + Damage
		if BattleStatsInfo[Side][Pos].ap < 0 then
			BattleStatsInfo[Side][Pos].ap = 0
		end
	end
end

function BattleStatsGetAtkPoint(Side, Pos)
	return BattleStatsInfo[Side][Pos].ap
end

function BattleStatsCtrlInit()
	BattleStatsFrameView = MainFrame_VSPanelFrame_VSResultStat
	
	BattleStatsCtrlTable[kSideOurSide] = {}
	BattleStatsCtrlTable[kSideEnemySide] = {}
	for i = 1, 5 do
		BattleStatsCtrlTable[kSideOurSide][i] = {}
		BattleStatsCtrlTable[kSideEnemySide][i] = {}
	end            
       
	BattleStatsCtrlTable[kSideEnemySide][1].Group 		= MainFrame_VSPanelFrame_VSResultStat_r1
	BattleStatsCtrlTable[kSideEnemySide][1].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_r1_HeadBg
	BattleStatsCtrlTable[kSideEnemySide][1].HeadIcon	= MainFrame_VSPanelFrame_VSResultStat_r1_HeadIcon
	BattleStatsCtrlTable[kSideEnemySide][1].HeadFrame	= MainFrame_VSPanelFrame_VSResultStat_r1_HeadFrame
	BattleStatsCtrlTable[kSideEnemySide][1].Pro			= MainFrame_VSPanelFrame_VSResultStat_r1_Pro
	BattleStatsCtrlTable[kSideEnemySide][1].Name		= MainFrame_VSPanelFrame_VSResultStat_r1_Name
	BattleStatsCtrlTable[kSideEnemySide][1].BarBg		= MainFrame_VSPanelFrame_VSResultStat_r1_BarBg
	BattleStatsCtrlTable[kSideEnemySide][1].Bar			= MainFrame_VSPanelFrame_VSResultStat_r1_Bar
	BattleStatsCtrlTable[kSideEnemySide][1].Speed		= MainFrame_VSPanelFrame_VSResultStat_r1_Speed
	BattleStatsCtrlTable[kSideEnemySide][1].AP			= MainFrame_VSPanelFrame_VSResultStat_r1_AP
	
	BattleStatsCtrlTable[kSideEnemySide][2].Group 		= MainFrame_VSPanelFrame_VSResultStat_r2
	BattleStatsCtrlTable[kSideEnemySide][2].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_r2_HeadBg
	BattleStatsCtrlTable[kSideEnemySide][2].HeadIcon	= MainFrame_VSPanelFrame_VSResultStat_r2_HeadIcon
	BattleStatsCtrlTable[kSideEnemySide][2].HeadFrame	= MainFrame_VSPanelFrame_VSResultStat_r2_HeadFrame
	BattleStatsCtrlTable[kSideEnemySide][2].Pro			= MainFrame_VSPanelFrame_VSResultStat_r2_Pro
	BattleStatsCtrlTable[kSideEnemySide][2].Name		= MainFrame_VSPanelFrame_VSResultStat_r2_Name
	BattleStatsCtrlTable[kSideEnemySide][2].BarBg		= MainFrame_VSPanelFrame_VSResultStat_r2_BarBg
	BattleStatsCtrlTable[kSideEnemySide][2].Bar			= MainFrame_VSPanelFrame_VSResultStat_r2_Bar
	BattleStatsCtrlTable[kSideEnemySide][2].Speed		= MainFrame_VSPanelFrame_VSResultStat_r2_Speed
	BattleStatsCtrlTable[kSideEnemySide][2].AP			= MainFrame_VSPanelFrame_VSResultStat_r2_AP
	
	BattleStatsCtrlTable[kSideEnemySide][3].Group 		= MainFrame_VSPanelFrame_VSResultStat_r3
	BattleStatsCtrlTable[kSideEnemySide][3].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_r3_HeadBg
	BattleStatsCtrlTable[kSideEnemySide][3].HeadIcon	= MainFrame_VSPanelFrame_VSResultStat_r3_HeadIcon
	BattleStatsCtrlTable[kSideEnemySide][3].HeadFrame	= MainFrame_VSPanelFrame_VSResultStat_r3_HeadFrame
	BattleStatsCtrlTable[kSideEnemySide][3].Pro			= MainFrame_VSPanelFrame_VSResultStat_r3_Pro
	BattleStatsCtrlTable[kSideEnemySide][3].Name		= MainFrame_VSPanelFrame_VSResultStat_r3_Name
	BattleStatsCtrlTable[kSideEnemySide][3].BarBg		= MainFrame_VSPanelFrame_VSResultStat_r3_BarBg
	BattleStatsCtrlTable[kSideEnemySide][3].Bar			= MainFrame_VSPanelFrame_VSResultStat_r3_Bar
	BattleStatsCtrlTable[kSideEnemySide][3].Speed		= MainFrame_VSPanelFrame_VSResultStat_r3_Speed
	BattleStatsCtrlTable[kSideEnemySide][3].AP			= MainFrame_VSPanelFrame_VSResultStat_r3_AP
	
	BattleStatsCtrlTable[kSideEnemySide][4].Group 		= MainFrame_VSPanelFrame_VSResultStat_r4
	BattleStatsCtrlTable[kSideEnemySide][4].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_r4_HeadBg
	BattleStatsCtrlTable[kSideEnemySide][4].HeadIcon	= MainFrame_VSPanelFrame_VSResultStat_r4_HeadIcon
	BattleStatsCtrlTable[kSideEnemySide][4].HeadFrame	= MainFrame_VSPanelFrame_VSResultStat_r4_HeadFrame
	BattleStatsCtrlTable[kSideEnemySide][4].Pro			= MainFrame_VSPanelFrame_VSResultStat_r4_Pro
	BattleStatsCtrlTable[kSideEnemySide][4].Name		= MainFrame_VSPanelFrame_VSResultStat_r4_Name
	BattleStatsCtrlTable[kSideEnemySide][4].BarBg		= MainFrame_VSPanelFrame_VSResultStat_r4_BarBg
	BattleStatsCtrlTable[kSideEnemySide][4].Bar			= MainFrame_VSPanelFrame_VSResultStat_r4_Bar
	BattleStatsCtrlTable[kSideEnemySide][4].Speed		= MainFrame_VSPanelFrame_VSResultStat_r4_Speed
	BattleStatsCtrlTable[kSideEnemySide][4].AP			= MainFrame_VSPanelFrame_VSResultStat_r4_AP
	
	BattleStatsCtrlTable[kSideEnemySide][5].Group 		= MainFrame_VSPanelFrame_VSResultStat_r5
	BattleStatsCtrlTable[kSideEnemySide][5].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_r5_HeadBg
	BattleStatsCtrlTable[kSideEnemySide][5].HeadIcon	= MainFrame_VSPanelFrame_VSResultStat_r5_HeadIcon
	BattleStatsCtrlTable[kSideEnemySide][5].HeadFrame	= MainFrame_VSPanelFrame_VSResultStat_r5_HeadFrame
	BattleStatsCtrlTable[kSideEnemySide][5].Pro			= MainFrame_VSPanelFrame_VSResultStat_r5_Pro
	BattleStatsCtrlTable[kSideEnemySide][5].Name		= MainFrame_VSPanelFrame_VSResultStat_r5_Name
	BattleStatsCtrlTable[kSideEnemySide][5].BarBg		= MainFrame_VSPanelFrame_VSResultStat_r5_BarBg
	BattleStatsCtrlTable[kSideEnemySide][5].Bar			= MainFrame_VSPanelFrame_VSResultStat_r5_Bar
	BattleStatsCtrlTable[kSideEnemySide][5].Speed		= MainFrame_VSPanelFrame_VSResultStat_r5_Speed
	BattleStatsCtrlTable[kSideEnemySide][5].AP			= MainFrame_VSPanelFrame_VSResultStat_r5_AP
	
	BattleStatsCtrlTable[kSideOurSide][1].Group 		= MainFrame_VSPanelFrame_VSResultStat_s1
	BattleStatsCtrlTable[kSideOurSide][1].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_s1_HeadBg
	BattleStatsCtrlTable[kSideOurSide][1].HeadIcon		= MainFrame_VSPanelFrame_VSResultStat_s1_HeadIcon
	BattleStatsCtrlTable[kSideOurSide][1].HeadFrame		= MainFrame_VSPanelFrame_VSResultStat_s1_HeadFrame
	BattleStatsCtrlTable[kSideOurSide][1].Pro			= MainFrame_VSPanelFrame_VSResultStat_s1_Pro
	BattleStatsCtrlTable[kSideOurSide][1].Name			= MainFrame_VSPanelFrame_VSResultStat_s1_Name
	BattleStatsCtrlTable[kSideOurSide][1].BarBg			= MainFrame_VSPanelFrame_VSResultStat_s1_BarBg
	BattleStatsCtrlTable[kSideOurSide][1].Bar			= MainFrame_VSPanelFrame_VSResultStat_s1_Bar
	BattleStatsCtrlTable[kSideOurSide][1].Speed			= MainFrame_VSPanelFrame_VSResultStat_s1_Speed
	BattleStatsCtrlTable[kSideOurSide][1].AP			= MainFrame_VSPanelFrame_VSResultStat_s1_AP
	
	BattleStatsCtrlTable[kSideOurSide][2].Group 		= MainFrame_VSPanelFrame_VSResultStat_s2
	BattleStatsCtrlTable[kSideOurSide][2].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_s2_HeadBg
	BattleStatsCtrlTable[kSideOurSide][2].HeadIcon		= MainFrame_VSPanelFrame_VSResultStat_s2_HeadIcon
	BattleStatsCtrlTable[kSideOurSide][2].HeadFrame		= MainFrame_VSPanelFrame_VSResultStat_s2_HeadFrame
	BattleStatsCtrlTable[kSideOurSide][2].Pro			= MainFrame_VSPanelFrame_VSResultStat_s2_Pro
	BattleStatsCtrlTable[kSideOurSide][2].Name			= MainFrame_VSPanelFrame_VSResultStat_s2_Name
	BattleStatsCtrlTable[kSideOurSide][2].BarBg			= MainFrame_VSPanelFrame_VSResultStat_s2_BarBg
	BattleStatsCtrlTable[kSideOurSide][2].Bar			= MainFrame_VSPanelFrame_VSResultStat_s2_Bar
	BattleStatsCtrlTable[kSideOurSide][2].Speed			= MainFrame_VSPanelFrame_VSResultStat_s2_Speed
	BattleStatsCtrlTable[kSideOurSide][2].AP			= MainFrame_VSPanelFrame_VSResultStat_s2_AP
	
	BattleStatsCtrlTable[kSideOurSide][3].Group 		= MainFrame_VSPanelFrame_VSResultStat_s3
	BattleStatsCtrlTable[kSideOurSide][3].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_s3_HeadBg
	BattleStatsCtrlTable[kSideOurSide][3].HeadIcon		= MainFrame_VSPanelFrame_VSResultStat_s3_HeadIcon
	BattleStatsCtrlTable[kSideOurSide][3].HeadFrame		= MainFrame_VSPanelFrame_VSResultStat_s3_HeadFrame
	BattleStatsCtrlTable[kSideOurSide][3].Pro			= MainFrame_VSPanelFrame_VSResultStat_s3_Pro
	BattleStatsCtrlTable[kSideOurSide][3].Name			= MainFrame_VSPanelFrame_VSResultStat_s3_Name
	BattleStatsCtrlTable[kSideOurSide][3].BarBg			= MainFrame_VSPanelFrame_VSResultStat_s3_BarBg
	BattleStatsCtrlTable[kSideOurSide][3].Bar			= MainFrame_VSPanelFrame_VSResultStat_s3_Bar
	BattleStatsCtrlTable[kSideOurSide][3].Speed			= MainFrame_VSPanelFrame_VSResultStat_s3_Speed
	BattleStatsCtrlTable[kSideOurSide][3].AP			= MainFrame_VSPanelFrame_VSResultStat_s3_AP
	
	BattleStatsCtrlTable[kSideOurSide][4].Group 		= MainFrame_VSPanelFrame_VSResultStat_s4
	BattleStatsCtrlTable[kSideOurSide][4].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_s4_HeadBg
	BattleStatsCtrlTable[kSideOurSide][4].HeadIcon		= MainFrame_VSPanelFrame_VSResultStat_s4_HeadIcon
	BattleStatsCtrlTable[kSideOurSide][4].HeadFrame		= MainFrame_VSPanelFrame_VSResultStat_s4_HeadFrame
	BattleStatsCtrlTable[kSideOurSide][4].Pro			= MainFrame_VSPanelFrame_VSResultStat_s4_Pro
	BattleStatsCtrlTable[kSideOurSide][4].Name			= MainFrame_VSPanelFrame_VSResultStat_s4_Name
	BattleStatsCtrlTable[kSideOurSide][4].BarBg			= MainFrame_VSPanelFrame_VSResultStat_s4_BarBg
	BattleStatsCtrlTable[kSideOurSide][4].Bar			= MainFrame_VSPanelFrame_VSResultStat_s4_Bar
	BattleStatsCtrlTable[kSideOurSide][4].Speed			= MainFrame_VSPanelFrame_VSResultStat_s4_Speed
	BattleStatsCtrlTable[kSideOurSide][4].AP			= MainFrame_VSPanelFrame_VSResultStat_s4_AP
	
	BattleStatsCtrlTable[kSideOurSide][5].Group 		= MainFrame_VSPanelFrame_VSResultStat_s5
	BattleStatsCtrlTable[kSideOurSide][5].HeadBg		= MainFrame_VSPanelFrame_VSResultStat_s5_HeadBg
	BattleStatsCtrlTable[kSideOurSide][5].HeadIcon		= MainFrame_VSPanelFrame_VSResultStat_s5_HeadIcon
	BattleStatsCtrlTable[kSideOurSide][5].HeadFrame		= MainFrame_VSPanelFrame_VSResultStat_s5_HeadFrame
	BattleStatsCtrlTable[kSideOurSide][5].Pro			= MainFrame_VSPanelFrame_VSResultStat_s5_Pro
	BattleStatsCtrlTable[kSideOurSide][5].Name			= MainFrame_VSPanelFrame_VSResultStat_s5_Name
	BattleStatsCtrlTable[kSideOurSide][5].BarBg			= MainFrame_VSPanelFrame_VSResultStat_s5_BarBg
	BattleStatsCtrlTable[kSideOurSide][5].Bar			= MainFrame_VSPanelFrame_VSResultStat_s5_Bar
	BattleStatsCtrlTable[kSideOurSide][5].Speed			= MainFrame_VSPanelFrame_VSResultStat_s5_Speed
	BattleStatsCtrlTable[kSideOurSide][5].AP			= MainFrame_VSPanelFrame_VSResultStat_s5_AP
end

function HideBattleStats()
	BattleStatsFrameView:setHide(true)
	MainFrame_VSResultStatTitle:setHide(true)
end

function ShowBattleStats()
	BattleStatsFrameView:setHide(false)
	MainFrame_VSResultStatTitle:setHide(false)
	BattleStatsFrameView:setAlpha(0)
	MainFrame_VSResultStatTitle:setAlpha(0)
	local ChannelID = getChannel()
	local obj 	= nil
	local t		= nil
	local namestr = ""
	for i = 0, 4 do
		obj = OurTeam[i]
		t 	= BattleStatsCtrlTable[kSideOurSide][i + 1]
		if obj ~= nil then
			t.Group:setHide(false)
			namestr = obj.DisplayName
			if obj.Attrib.ADV_LV ~= nil and obj.Attrib.ADV_LV > 0 then
				namestr = namestr .. " +" .. tostring(obj.Attrib.ADV_LV)
			end
			if IsYNPlatformChannel() then
				t.Name:setHide(true)
			else
				t.Name:setText(namestr)
			end
			t.Bar:setSize(0, 12)
			t.Bar:setX(195)
			t.AP:setText(0)
		else
			t.Group:setHide(true)
		end
		
		obj = BattleInfo[0].EnemyInfo[i]
		t 	= BattleStatsCtrlTable[kSideEnemySide][i + 1]
		if obj ~= nil then
			t.Group:setHide(false)
			namestr = obj.DisplayName
			if obj.Attrib.ADV_LV ~= nil and obj.Attrib.ADV_LV > 0 then
				namestr = namestr .. " +" .. tostring(obj.Attrib.ADV_LV)
			end
			if IsYNPlatformChannel() then
				t.Name:setHide(true)
			else
				t.Name:setText(namestr)
			end
			t.Bar:setSize(0, 12)
			t.AP:setText(0)
		else
			t.Group:setHide(true)
		end
	end
	
	BattleStatsFrameView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.2, 0, "", "", "ShowBattleStatsPart1", 0)
	MainFrame_VSResultStatTitle:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.2, 0.0, "", "", "", 0)
end

MaxBattleStatsValue = 0
function ShowBattleStatsPart1()
	MaxBattleStatsValue = MaxBattleStats()
	BattleStatsFrameView:setValueTrans(0.0, 1.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.2, 0.2, "", "ShowBattleStatsPart2", "ShowBattleStatsPart3", 0)
end

function ShowBattleStatsPart2(ft, c, ud)
	local t = nil
	local v = 0
	local s = 0
	for i = 0, 4 do
		v = BattleStatsInfo[kSideOurSide][i].ap
		t = BattleStatsCtrlTable[kSideOurSide][i + 1]
		s = int(c * 186 * (v / MaxBattleStatsValue))
		t.Bar:setSize(s, 12)
		t.Bar:setX(195 - s)
		t.AP:setText(tostring(int(v * c)))
		
		v = BattleStatsInfo[kSideEnemySide][i].ap
		t = BattleStatsCtrlTable[kSideEnemySide][i + 1]
		s = int(c * 186 * (v / MaxBattleStatsValue))
		t.Bar:setSize(s, 12)
		t.AP:setText(tostring(int(v * c)))
	end
end

function ShowBattleStatsPart3(ft, c, ud)
	if VSResultWinOrLose == kVSResultLose then
		local level = GetGlobalSettingsValueByKey( "IsShowArenaLoseLevel" )
		local userLevel = GetDataCenterInfoTool("UserArchive&&player_info&&level")
		if userLevel < level then
			InitUpFightMsg()
		end
	end
	MainFrame_ResultContinue:setHide(false)
end

function MaxBattleStats()
	local m = 0
	local t = 0
	for i = 0, 4 do
		t = BattleStatsInfo[kSideOurSide][i].ap
		if t > m then
			m = t
		end
		t = BattleStatsInfo[kSideEnemySide][i].ap
		if t > m then
			m = t
		end
	end
	if m <= 0 then
		m = 1
	end
	return m
end

-- *************************************************************************************************************
-- Abnormal Status  Functions ---
-- *************************************************************************************************************

--kAbnormalStatusTypeNone 		= 0
--kAbnormalStatusTypeWILD 		= 1
--kAbnormalStatusTypeINVISIBLE 	= 2
--kAbnormalStatusTypeSILENT		= 3
--kAbnormalStatusTypeDIZZY		= 4

AbnormalStatusIconFile = {}
AbnormalStatusIconFile[kAbnormalStatusTypeWILD] 		= ""
AbnormalStatusIconFile[kAbnormalStatusTypeINVISIBLE] 	= ""
AbnormalStatusIconFile[kAbnormalStatusTypeSILENT] 		= "png/item/buff/Chenmo_01.png"
AbnormalStatusIconFile[kAbnormalStatusTypeDIZZY] 		= "png/item/buff/Xuanyun_01.png"
AbnormalStatusIconFile[kAbnormalStatusTypeSLEEP]        = "png/item/buff/shuimian_01.png"

AbnormalStatusIndicatorFXNames = {}
AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeWILD] = ""
AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeINVISIBLE] = ""
AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeSILENT] = "chenmo"
AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeDIZZY] = "yunxuan"
AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeSLEEP] = "shuimian"

AbnormalStatusTable = nil

AbnormalStatusIndicator = nil

--反常状态初始化
function AbnormalStatusInit()
	AbnormalStatusIndicator = {}
	AbnormalStatusIndicator[kSideOurSide] = {}
	AbnormalStatusIndicator[kSideOurSide][0] = {}
	AbnormalStatusIndicator[kSideOurSide][0].bv = MainFrame_VSPanelFrame_O_1_AbnormalFX
	AbnormalStatusIndicator[kSideOurSide][0].fx = MainFrame_VSPanelFrame_O_1_AbnormalFX_FX
	AbnormalStatusIndicator[kSideOurSide][1] = {}
	AbnormalStatusIndicator[kSideOurSide][1].bv = MainFrame_VSPanelFrame_O_2_AbnormalFX
	AbnormalStatusIndicator[kSideOurSide][1].fx = MainFrame_VSPanelFrame_O_2_AbnormalFX_FX
	AbnormalStatusIndicator[kSideOurSide][2] = {}
	AbnormalStatusIndicator[kSideOurSide][2].bv = MainFrame_VSPanelFrame_O_3_AbnormalFX
	AbnormalStatusIndicator[kSideOurSide][2].fx = MainFrame_VSPanelFrame_O_3_AbnormalFX_FX
	AbnormalStatusIndicator[kSideOurSide][3] = {}
	AbnormalStatusIndicator[kSideOurSide][3].bv = MainFrame_VSPanelFrame_O_4_AbnormalFX
	AbnormalStatusIndicator[kSideOurSide][3].fx = MainFrame_VSPanelFrame_O_4_AbnormalFX_FX
	AbnormalStatusIndicator[kSideOurSide][4] = {}
	AbnormalStatusIndicator[kSideOurSide][4].bv = MainFrame_VSPanelFrame_O_5_AbnormalFX
	AbnormalStatusIndicator[kSideOurSide][4].fx = MainFrame_VSPanelFrame_O_5_AbnormalFX_FX
	AbnormalStatusIndicator[kSideEnemySide] = {}
	AbnormalStatusIndicator[kSideEnemySide][0] = {}
	AbnormalStatusIndicator[kSideEnemySide][0].bv = MainFrame_VSPanelFrame_E_1_AbnormalFX
	AbnormalStatusIndicator[kSideEnemySide][0].fx = MainFrame_VSPanelFrame_E_1_AbnormalFX_FX
	AbnormalStatusIndicator[kSideEnemySide][1] = {}
	AbnormalStatusIndicator[kSideEnemySide][1].bv = MainFrame_VSPanelFrame_E_2_AbnormalFX
	AbnormalStatusIndicator[kSideEnemySide][1].fx = MainFrame_VSPanelFrame_E_2_AbnormalFX_FX
	AbnormalStatusIndicator[kSideEnemySide][2] = {}
	AbnormalStatusIndicator[kSideEnemySide][2].bv = MainFrame_VSPanelFrame_E_3_AbnormalFX
	AbnormalStatusIndicator[kSideEnemySide][2].fx = MainFrame_VSPanelFrame_E_3_AbnormalFX_FX
	AbnormalStatusIndicator[kSideEnemySide][3] = {}
	AbnormalStatusIndicator[kSideEnemySide][3].bv = MainFrame_VSPanelFrame_E_4_AbnormalFX
	AbnormalStatusIndicator[kSideEnemySide][3].fx = MainFrame_VSPanelFrame_E_4_AbnormalFX_FX
	AbnormalStatusIndicator[kSideEnemySide][4] = {}
	AbnormalStatusIndicator[kSideEnemySide][4].bv = MainFrame_VSPanelFrame_E_5_AbnormalFX
	AbnormalStatusIndicator[kSideEnemySide][4].fx = MainFrame_VSPanelFrame_E_5_AbnormalFX_FX
	for i = 0, 4 do
		AbnormalStatusIndicator[kSideOurSide][i].bv:setRenderScaleAnchor(ANCHOR_CENTER)
		AbnormalStatusIndicator[kSideOurSide][i].bv:setRenderScaleX(-0.2)
		AbnormalStatusIndicator[kSideOurSide][i].bv:setRenderScaleY(0.2)
		
		AbnormalStatusIndicator[kSideEnemySide][i].bv:setRenderScaleAnchor(ANCHOR_CENTER)
		AbnormalStatusIndicator[kSideEnemySide][i].bv:setRenderScale(0.2)
	end
	ResetAbnormalStatus()
end

--重置
function ResetAbnormalStatus()
	AbnormalStatusTable = nil
	AbnormalStatusTable = {}
	AbnormalStatusTable[kSideOurSide] = {}
	AbnormalStatusTable[kSideEnemySide] = {}
	for i = 0, 4 do
		AbnormalStatusTable[kSideOurSide][i] = {}
		AbnormalStatusTable[kSideOurSide][i].Abnormal = {}
		AbnormalStatusTable[kSideOurSide][i].IconDisplayIndex = -1
		
		AbnormalStatusTable[kSideEnemySide][i] = {}
		AbnormalStatusTable[kSideEnemySide][i].Abnormal = {}
		AbnormalStatusTable[kSideEnemySide][i].IconDisplayIndex = -1
		
		AbnormalStatusIndicator[kSideOurSide][i].bv:setHide(true)
		AbnormalStatusIndicator[kSideEnemySide][i].bv:setHide(true)
	end
end

function RemoveAllAbnormalStatus()
	
end

function ShowRoleObjAbnormalIcon(obj)
	if obj.BuffIconView:isHide() == false then
		if obj.AbnormalIconView:isHide() == false then

		else
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 - 1)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX + 1)
		end
	else
		if obj.AbnormalIconView:isHide() == false then

		else
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
	obj.AbnormalIconView:setHide(false)
end

function HideRoleObjAbnormalIcon(obj)
	if obj.BuffIconView:isHide() == true then
		if obj.AbnormalIconView:isHide() == true then

		else
			
		end
	else
		if obj.AbnormalIconView:isHide() == true then

		else
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
	obj.AbnormalIconView:setHide(true)
end

function SmartShowAbnormalStatusIndicator(Side, Pos, Type)
	--XCLOG("OK IN SmartShowAbnormalStatusIndicator .. Side:" .. Side .. " Pos:" .. Pos .. " Type:" .. Type)
	if HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeDIZZY) > 0 then
		--XCLOG("OK IN SmartHideAbnormalStatusIndicator .. already has dizzy do nothing")
		return
	elseif HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeSILENT) > 0 then
		if Type == kAbnormalStatusTypeSILENT then
			--XCLOG("OK IN SmartHideAbnormalStatusIndicator .. no dizzy but has silent, do nothing for this silent")
			return
		end
	elseif HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeSLEEP) > 0 then
		return
	end

	local o = AbnormalStatusIndicator[Side][PosToCmdIndex(Pos)]
	o.bv:setHide(false)
	local v = o.fx
	v:setParticleAciton(AbnormalStatusIndicatorFXNames[Type])
    v:setParticleLoop(-1)
end

function SmartHideAbnormalStatusIndicator(Side, Pos)
	--XCLOG("OK IN SmartHideAbnormalStatusIndicator .. Side:" .. Side .. " Pos:" .. Pos)
	if HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeDIZZY) > 0 then
		--XCLOG("OK IN SmartHideAbnormalStatusIndicator .. already has dizzy do nothing")
		return		
	elseif HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeSILENT) > 0 then
			--XCLOG("OK IN SmartHideAbnormalStatusIndicator .. no dizzy but has silent")
			local o = AbnormalStatusIndicator[Side][PosToCmdIndex(Pos)]
			o.bv:setHide(false)
			local v = o.fx
			v:setParticleAciton(AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeSILENT])
			v:setParticleLoop(-1)
			return
	elseif HasAbnormalStatus(Side, Pos, kAbnormalStatusTypeSLEEP) > 0 then
		return	
	end
	AbnormalStatusIndicator[Side][PosToCmdIndex(Pos)].bv:setHide(true)
end

function HideAbnormalStatusIndicator(Side, Pos)
	AbnormalStatusIndicator[Side][PosToCmdIndex(Pos)].bv:setHide(true)
end

function AddAbnormalStatus(Side, Pos, Type, Rounds, Icon)
	--XCLOG("OK IN AddAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " Type:" .. tostring(Type) .. " Rounds:" .. tostring(Rounds) .. " Icon:" .. tostring(Icon))
	local obj = nil
	if HasImmuneAbnormalBuff(Side, Pos, kBuffEffectTypeImmuneAbnormal) >0 then
		--XCLOG("hhhhhhhdhdhdhhdhdhdhhdhdhdh")
		return
	end
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
		if obj == nil then
			return
		else
			SmartShowAbnormalStatusIndicator(Side, Pos, Type)
		end
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
		if obj == nil then
			return
		else
			SmartShowAbnormalStatusIndicator(Side, Pos, Type)
		end
	end

	local i = HasAbnormalStatus(Side, Pos, Type)
	if i > 0 then
		AbnormalStatusTable[Side][Pos].Abnormal[i].Rounds = AbnormalStatusTable[Side][Pos].Abnormal[i].Rounds + Rounds
	else
		local t 	= {}
		t.Type 		= Type
		t.Rounds 	= Rounds
		t.Count 	= 1
		t.Icon		= Icon
		table.insert(AbnormalStatusTable[Side][Pos].Abnormal, t)
		AddAbnormalStatusEffect(Side, Pos, Type)
		SmartShowAbnormalIcon(Side, Pos)
	end
end

function RemoveAbnormalStatusByIndex(Side, Pos, Index)
	--XCLOG("OK IN RemoveAbnormalStatusByIndex .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " Index:" .. tostring(Index))
	RemoveAbnormalStatusEffect(Side, Pos, AbnormalStatusTable[Side][Pos].Abnormal[Index].Type)
	AbnormalStatusTable[Side][Pos].Abnormal[Index] = nil
end

function RemoveAbnormalStatusByType(Side, Pos, Type)
	--XCLOG("OK IN RemoveAbnormalStatusByType .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " Type:" .. tostring(Type))
	local t = AbnormalStatusTable[Side][Pos].Abnormal
	local l = #(t)
	for i = 1, l do
		if t[i].Type == Type then
			RemoveAbnormalStatusByIndex(Side, Pos, i)
		end
	end
	ShrinkAbnormalStatusTable(Side, Pos)
end

function FindNilInAbnormalStatusTable(Side, Pos)
	--XCLOG("OK IN FindNilInAbnormalStatusTable .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local t = AbnormalStatusTable[Side][Pos].Abnormal
	local l = #(t)
	for i = 1, l do
		if t[i] == nil then
			return i
		end
	end
	return 0
end

function ShrinkAbnormalStatusTable(Side, Pos)
	--XCLOG("OK IN ShrinkAbnormalStatusTable .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local t = AbnormalStatusTable[Side][Pos].Abnormal
	local i = FindNilInAbnormalStatusTable(Side, Pos)
	while i > 0 do
		AbnormalStatusTable[Side][Pos].Abnormal[i] = nil
		table.remove(AbnormalStatusTable[Side][Pos].Abnormal, i)
		i = FindNilInAbnormalStatusTable(Side, Pos)
	end 
	if #(t) <= 0 then
		if Side == kSideOurSide then
			HideRoleObjAbnormalIcon(OurTeam[Pos])
		else
			HideRoleObjAbnormalIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	end
	SmartHideAbnormalStatusIndicator(Side, Pos)
end

function QueryAbnormalStatus(Side, Pos)
	--XCLOG("OK IN QueryAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	return AbnormalStatusTable[Side][Pos].Abnormal
end

function HasAnyAbnormalStatus(Side, Pos)
	--XCLOG("OK IN HasAnyAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	return #(AbnormalStatusTable[Side][Pos].Abnormal) > 0
end

function HasAbnormalStatus(Side, Pos, Type)
	--XCLOG("OK IN HasAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " Type:" .. tostring(Type))
	local t = AbnormalStatusTable[Side][Pos].Abnormal
	local l = #(t)
	for i = 1, l do
		if t[i].Type == Type then
			return i
		end
	end
	return 0
end

function UpdateAbnormalStatusSystem()
	--XCLOG("OK IN UpdateAbnormalStatusSystem .. kSideOurSide")
	local abs 	= AbnormalStatusTable[kSideOurSide]
	local abst 	= nil
	local absti = nil
	local abstl = 0
	local obj 	= nil
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
			abst 	= abs[i].Abnormal
			abstl 	= #(abst)
			--XCLOG("OK IN UpdateAbnormalStatusSystem .. kSideOurSide Pos:" .. i .. " abstl:" .. abstl)
			for j = 1, abstl do
				absti = abst[j]
				if absti ~= nil then
					if absti.Count >= absti.Rounds then
						RemoveAbnormalStatusByIndex(kSideOurSide, i, j)
					else
						absti.Count = absti.Count + 1
					end
				end
			end
			ShrinkAbnormalStatusTable(kSideOurSide, i)
		end
	end
	--XCLOG("OK IN UpdateAbnormalStatusSystem .. kSideEnemySide")
	abs 	= AbnormalStatusTable[kSideEnemySide]
	abst 	= nil
	absti 	= nil
	abstl 	= 0
	obj 	= nil
	for i = 0, 5 do
		obj = BattleInfo[0].EnemyInfo[i]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
			abst 	= abs[i].Abnormal
			abstl 	= #(abst)
			--XCLOG("OK IN UpdateAbnormalStatusSystem .. kSideEnemySide Pos:" .. i .. " abstl:" .. abstl)
			for j = 1, abstl do
				absti = abst[j]
				if absti ~= nil then
					if absti.Count >= absti.Rounds then
						RemoveAbnormalStatusByIndex(kSideEnemySide, i, j)
					else
						absti.Count = absti.Count + 1
					end
				end
			end
			ShrinkAbnormalStatusTable(kSideEnemySide, i)
		end
	end
end

function SmartShowAbnormalIcon(Side, Pos)
	--XCLOG("OK IN SmartShowAbnormalIcon .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local tmpCount = #(AbnormalStatusTable[Side][Pos].Abnormal)
	if tmpCount > 0 then
		if Side == kSideOurSide then
			ShowRoleObjAbnormalIcon(OurTeam[Pos])
		else
			ShowRoleObjAbnormalIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	else
		--XCLOG("OK IN SmartShowAbnormalIcon .. RETURN2")
	end
end

function SmartHideAbnormalIcon(Side, Pos)
	--XCLOG("OK IN SmartHideAbnormalIcon .. Side:" .. Side .. " Pos:" .. Pos)
	local tmpCount = #(AbnormalStatusTable[Side][Pos].Abnormal)
	if tmpCount > 0 then
		if Side == kSideOurSide then
			HideRoleObjAbnormalIcon(OurTeam[Pos])
		else
			HideRoleObjAbnormalIcon(BattleInfo[0].EnemyInfo[Pos])
		end
	end
end

function CreateOnRoleAbnormalIconView(RoleView, Side)
	--XCLOG("OK IN CreateOnRoleAbnormalIconView..")
	local W = 32
	local H = 29
	local X = RoleView.FootPosX + 1
	local Y = RoleView.FootPosY - 180 + H

	local iv = AddImageView(RoleView.MainView, "b", X, Y, W, H, true, false, false, nil)
	return iv
end

function AbnormalIconSwitchTimerFunction()
	local curr_i			= 0
	local AbnormalItems		= nil
	local lastIndex 		= 0
	local iconfile			= ""
	local obj			 	= nil
	local l					= 0
	for pos = 0, 4 do
		obj = OurTeam[pos]
		AbnormalItems = AbnormalStatusTable[kSideOurSide][pos].Abnormal
		l	= #(AbnormalItems)
		if obj ~= nil and l > 0 then
			lastIndex 	= AbnormalStatusTable[kSideOurSide][pos].IconDisplayIndex
			curr_i = int((lastIndex + 1) % l) + 1
			if AbnormalItems[curr_i] ~= nil and AbnormalItems[curr_i].Type ~= kAbnormalStatusTypeNone then
				--iconfile = AbnormalStatusToIconFile(AbnormalItems[curr_i].Type)
				iconfile = BuffIconPath .. AbnormalItems[curr_i].Icon
				thisGroup:RetainDynamicImage(iconfile)
				--XCLOG("OK IN AbnormalIconSwitchTimerFunction kSideOurSide ... iconfile " .. iconfile)
				obj.AbnormalIconView:setDynamicImage(iconfile)
				AbnormalStatusTable[kSideOurSide][pos].IconDisplayIndex = curr_i - 1
			end
		end
		
		obj = BattleInfo[0].EnemyInfo[pos]
		AbnormalItems = AbnormalStatusTable[kSideEnemySide][pos].Abnormal
		l	= #(AbnormalItems)
		if obj ~= nil and l > 0 then
			lastIndex 	= AbnormalStatusTable[kSideEnemySide][pos].IconDisplayIndex
			curr_i = int((lastIndex + 1) % l) + 1
			if AbnormalItems[curr_i] ~= nil and AbnormalItems[curr_i].Type ~= kAbnormalStatusTypeNone then
--				iconfile = AbnormalStatusToIconFile(AbnormalItems[curr_i].Type)
				iconfile = BuffIconPath .. AbnormalItems[curr_i].Icon
				thisGroup:RetainDynamicImage(iconfile)
				--XCLOG("OK IN AbnormalIconSwitchTimerFunction kSideEnemySide ... iconfile " .. iconfile)
				obj.AbnormalIconView:setDynamicImage(iconfile)
				AbnormalStatusTable[kSideEnemySide][pos].IconDisplayIndex = curr_i - 1
			end
		end
	end
end

function AbnormalStatusToIconFile(t)
	local f = AbnormalStatusIconFile[t]
	if f ~= nil then
		return f
	else
		return ""
	end
end

function AddAbnormalStatusEffect(Side, Pos, Type)
	if Type == kAbnormalStatusTypeWILD then
	
	elseif Type == kAbnormalStatusTypeINVISIBLE then
		RoleBecomeInvisible(Side, Pos)
	elseif Type == kAbnormalStatusTypeSILENT then
	
	elseif Type == kAbnormalStatusTypeDIZZY then

	elseif Type == kAbnormalStatusTypeSLEEP then

	end	
end

function RemoveAbnormalStatusEffect(Side, Pos, Type)
	if Type == kAbnormalStatusTypeWILD then
	
	elseif Type == kAbnormalStatusTypeINVISIBLE then
		RoleBecomeVisible(Side, Pos)
	elseif Type == kAbnormalStatusTypeSILENT then
	
	elseif Type == kAbnormalStatusTypeDIZZY then

	elseif Type == kAbnormalStatusTypeSLEEP then
	end	
end

function RoleBecomeInvisible(Side, Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	if obj.BeingShown == false then
		return
	end
	obj.BeingShown = false
	obj.BaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3, 0.0, "", "", "RoleBecomeInvisible1", Pos, kBattleMainIUGroupID)
end

function RoleBecomeInvisible1(ft, c, ud)
	local Pos = ud
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	obj.BaseView:setHide(true)
end

function RoleBecomeVisible(Side, Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	if obj.BeingShown == true then
		return
	end
	obj.BaseView:setHide(false)
	obj.BaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3, 0.0, "", "", "RoleBecomeVisible1", Pos, kBattleMainIUGroupID)
end

function RoleBecomeVisible1(ft, c, ud)
	local Pos = ud
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end
	obj.BeingShown = true
end





-- *************************************************************************************************************
-- Arena Rules Guide Functions ---
-- *************************************************************************************************************


ArenaRulesGuidePageOriginalPosX = 0
ArenaRulesGuidePageOriginalPosY = 0
ArenaRulesGuideAfterShownActionFunc = nil
ArenaRulesGuideAniID = 0
ArenaRulesGuideAniID2 = 0
OnPressRulesGuidePageLocalFlag = false

function ArenaRulesGuideInit()
	ArenaRulesGuidePageOriginalPosX = RulesGuide:getX()
	ArenaRulesGuidePageOriginalPosY = RulesGuide:getY()
end

function SetArenaRulesGuideAfterShownAction(f)
	ArenaRulesGuideAfterShownActionFunc = f
end

function ShowArenaRulesGuide()
	RulesGuide:setHide(false)
	RulesGuide:setAlpha(255)
	RulesGuide:setX(-600)
	ArenaRulesGuideAniID = RulesGuide:setPositionTrans(-600, ArenaRulesGuidePageOriginalPosY, ArenaRulesGuidePageOriginalPosX, ArenaRulesGuidePageOriginalPosY,
		TWEEN_TYPE_BACK, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.0, "", "", "ShowArenaRulesGuideAux1", 0)
	ArenaRulesGuideAniID2 = MainFrame:setValueTrans(1.0, 0.12, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "ShowArenaRulesGuideAux4", "", 0)
end

function ShowArenaRulesGuideAux4(ft, c, ud)
	MainFrame:enableBrightnessDecay(c)
end

function ShowArenaRulesGuideAux1(ft, c, ud)
	ArenaRulesGuideAniID = RulesGuide:setPositionTrans(ArenaRulesGuidePageOriginalPosX, ArenaRulesGuidePageOriginalPosY, sw + 100, ArenaRulesGuidePageOriginalPosY,
		TWEEN_TYPE_BACK, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 7.0, "ShowArenaRulesGuideAux3", "", "ShowArenaRulesGuideAux2", 0)
	ArenaRulesGuideAniID2 = MainFrame:setValueTrans(0.12, 1.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 7.0, "", "ShowArenaRulesGuideAux4", "", 0)
end

function ShowArenaRulesGuideAux2(ft, c, ud)
	RulesGuide:setHide(true)
	ArenaRulesGuideAniID = 0
	ArenaRulesGuideAniID2 = 0
	OnPressRulesGuidePageLocalFlag = false
	MainFrame:disableBrightnessDecay()
end

function ShowArenaRulesGuideAux3(ft, c, ud)
	if ArenaRulesGuideAfterShownActionFunc ~= nil then
		ArenaRulesGuideAfterShownActionFunc()
		ArenaRulesGuideAfterShownActionFunc = nil
	end
end


function OnPressRulesGuidePage(self)
	if RulesGuide:getX() ~= ArenaRulesGuidePageOriginalPosX or OnPressRulesGuidePageLocalFlag == true then
		return
	end
	OnPressRulesGuidePageLocalFlag = true
	cancelViewAnimation(ArenaRulesGuideAniID)
	cancelViewAnimation(ArenaRulesGuideAniID2)
	ShowArenaRulesGuideAux3(0, 0, 0)
	ArenaRulesGuideAniID = RulesGuide:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "ShowArenaRulesGuideAux2", 0)
end

function CardTalentToColorStr(t)
	if t <= 10 then
		return "green"
	elseif t < 13 then
		return "blue"
	elseif t < 15 then
		return "purple"
    elseif t < 16 then
        return "orange"
	else
		return "red"
	end
end

function CardTalentToItemBgFile(t)
	if t <= 10 then
		return "png/battle/UI/headbg_green.png"
	elseif t < 13 then
		return "png/battle/UI/headbg_blue.png"
	elseif t < 15 then
		return "png/battle/UI/headbg_purple.png"
    elseif t < 16 then
        return "png/battle/UI/headbg_orange.png"
	else
		return "png/battle/UI/headbg_red.png"
	end
end

function CardTalentToHeadFrameFile(t)
	if t <= 10 then
		return "png/battle/UI/headframe_green.png"
	elseif t < 13 then
		return "png/battle/UI/headframe_blue.png"
	elseif t < 15 then
		return "png/battle/UI/headframe_purple.png"
    elseif t < 16 then
        return "png/battle/UI/headframe_orange.png"
	else
		return "png/battle/UI/headframe_red.png"
	end
end







-- *************************************************************************************************************
-- “我要变强” Functions ---
-- *************************************************************************************************************

UpFightSendWindows = {}
UpFightSendWindows[1] = "GameFunctionRemind"
UpFightSendWindows[2] = "EquipmentWindow"
UpFightSendWindows[3] = "EquipmentWindow"
UpFightSendWindows[4] = "TrumpWindow"
UpFightSendWindows[5] = "SkillUpgradeWindow"
UpFightSendWindows[6] = "EquipmentWindow"
UpFightSendWindows[7] = "EquipmentWindow"

UpFightShowBtnMode = nil

function InitUpFightMsg()
	-- --XCLOG("OK IN InitUpFightMsg ...")
 --    -- showAwaitingPrompt("正在收集玩家数据")
 --    showAwaitingPrompt(GetMultiLang("ml_Arena&&GatheringPlayerInfoPrompt"))

 --    UpFightMsgIds = {}
 --    UpFightShowBtnMode = {}
	-- --XCLOG("OK IN InitUpFightMsg ...1")
 --    local bos = ByteArrayOutputStream()
 --    bos:writeInt(1)
 --    bos:writeUTF8("Arena")
 --    local bis = OutputStreamToInputStream(bos)
 --    sendEvent( EVENT_UP_FIGHT_ON_LOSE_BATTLE, bis, UpFightSendWindows[1], true)
	-- --XCLOG("OK IN InitUpFightMsg ...2")
	UpFightMsgIds = {}
    table.insert(UpFightMsgIds, GetUpFightMsgMembers(1))
    table.insert(UpFightMsgIds, GetUpFightMsgMembers(2))
    table.insert(UpFightMsgIds, GetUpFightMsgMembers(3))
    table.insert(UpFightMsgIds, GetUpFightMsgMembers(4))
    for i=1, 4 do
        ShowImproveFightView(UpFightMsgIds[i].type, UpFightMsgIds[i].data, true)
    end
end

UpFightMsgIds = {}
function ShowUpFightMsg(is, targetType)
    --XCLOG(" ShowUpFightMsg ")

    local tmpFlag = nil
    local tmpType = nil
    local tmpParamStr = nil

    if (targetType == nil) then
        tmpFlag = is:readBool()
        tmpType = is:readInt()
        tmpParamStr = is:readUTF8()
        tmpParam = json4lua_decode(tmpParamStr)
        --XCLOG("tmpType : " .. tostring(tmpType))

        if (tmpFlag == true and UpFightShowBtnMode[UpFightSendWindows[tmpType]] == nil) then
            table.insert(UpFightMsgIds, GetUpFightMsgMembers(tmpType, tmpParam))
            UpFightShowBtnMode[UpFightSendWindows[tmpType]] = 1
        end
    else
        tmpType = targetType
    end

    --XCLOG("#UpFightMsgIds :  " .. tostring(#UpFightMsgIds))

    if (#UpFightMsgIds >= 2) then

        for i=1, 2 do
            ShowImproveFightView(UpFightMsgIds[i].type, UpFightMsgIds[i].data, true)
        end
        hideAwaitingPrompt()

    else
        local newType = tmpType + 1
        if (UpFightSendWindows[newType] ~= nil) then
            --XCLOG("send  EVENT_UP_FIGHT_ON_LOSE_BATTLE  newType : " .. tostring(newType))

            local bos = ByteArrayOutputStream()
            bos:writeInt( newType )
            bos:writeUTF8("Arena")
            local bis = OutputStreamToInputStream(bos)
            sendEvent( EVENT_UP_FIGHT_ON_LOSE_BATTLE, bis, UpFightSendWindows[newType], true)

        else

            table.insert(UpFightMsgIds, GetUpFightMsgMembers(newType))
            ShowUpFightMsg(nil, newType)
        end
    end
end

function UpFightBtnClick(is)
	--XCLOG("OK IN UpFightBtnClick ...")
    local len = is:readInt()
    --XCLOG("OK IN UpFightBtnClick ... LEN:" .. len)
    if (len == 1) then
        TargetWindowName = is:readUTF8()
  --       --XCLOG("OK IN UpFightBtnClick ...TargetWindowName:" .. TargetWindowName)
		-- local bos1 = ByteArrayOutputStream()
		-- bos1:writeUTF8(thisGroup:getID())
		-- local bin1 = OutputStreamToInputStream(bos1)	
		-- sendEvent(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, bin1, TargetWindowName, true)
        
        --XCLOG("OK IN UpFightBtnClick ...1")
		-- local bos = ByteArrayOutputStream()
		-- bos:writeUTF8("UIMainView")
		-- bos:writeBool(false)
		-- bos:writeBool(true)
		-- bos:writeUTF8(TargetWindowName)
		-- local bis = OutputStreamToInputStream(bos)
		-- sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")


		ShowWindowByName(TargetWindowName,true)
		
		--XCLOG("OK IN UpFightBtnClick ...2")
		PlayUIBGMusic("MainUIMusic")
		VSResultMainFrame:setHide(true)
		MainFrame_ResultContinue:setHide(true)
		HideArenaField()
		ShowUIFrame()
		HideArenaConfirmUI()
		ShowChallengeMainUI(false)
		ToggleActionMainTimerSortZIndex(false)
		DeleteBFActionLayerAllContent()
		BattleIsON = false
		thisGroup:setHide(true)

    end
end


ChangeUpFightTypeData = {}
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_HERO] = IMPROVE_FIGHT_TIP_UPGRADE_HERO
ChangeUpFightTypeData[UP_FIGHT_ADD_EQUIP] = IMPROVE_FIGHT_TIP_ADD_EQUIPMENT
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_EQUIP] = IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT
ChangeUpFightTypeData[UP_FIGHT_ADD_EQUIP2] = IMPROVE_FIGHT_TIP_ADD_TRUMP
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_SKILL] = IMPROVE_FIGHT_TIP_SKILL_UPGRADE
ChangeUpFightTypeData[UP_FIGHT_ADD_MAGIC] = IMPROVE_FIGHT_TIP_ADD_MAGIC
ChangeUpFightTypeData[UP_FIGHT_ADD_GEM] = IMPROVE_FIGHT_TIP_ADD_GEM
ChangeUpFightTypeData[UP_FIGHT_CALL_HERO] = IMPROVE_FIGHT_TIP_CALL_HERO
ChangeUpFightTypeData[UP_FIGHT_SWALLOW] = IMPROVE_FIGHT_TIP_SWALLOW_HERO

function GetUpFightMsgMembers(type, params)

    if (params == nil) then
        params = {}
    end

    params.openWindow = "Arena"

    local tmpTable = {}
    tmpTable.type = ChangeUpFightTypeData[type]
    tmpTable.data = params

    return tmpTable

end





-- *************************************************************************************************************
-- Miss Effect Functions ---
-- *************************************************************************************************************

MissEffectPool = nil
MissEffectPoolCapacity = 20
MissEffectPoolSize = 0


function MissEffectInit()
	MissEffectPool = {}
	MissEffectPoolCapacity = 20
	
	for i = 1, MissEffectPoolCapacity do
		local bv = HPShowContainer:addControl("View")
		bv:setTag("sp_miss:" .. tostring(i))
		bv:setSize(83, 30)
		bv:setPosition(0, 0)
		bv:setHide(true)
		local fx = AddImageView(bv, tostring(i), 0, 0, 83, 30, false, false, false, "png/battle/UI/special_miss.png", false)

    	MissEffectPool[i] = {}
    	MissEffectPool[i].bv = bv
    	MissEffectPool[i].fx = fx
    	MissEffectPool[i].available = true
	end
end

function ShowMiss(Side, Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[0].EnemyInfo[Pos]
	end

	if obj == nil then
		return
	end
	
	GetAMissAttackShowViewAndPlay(obj.BaseView:getX() - 41 + (obj.BaseView:getWidth() / 2), obj.BaseView:getY())
end

function GetAMissAttackShowViewAndPlay(posX, posY)
	local index = -1;
	for i = 1, MissEffectPoolCapacity do
		if MissEffectPool[i].available == true then
			index = i
			break
		end
	end
	if index < 0 then
		--XCLOG("OK IN GetAMissAttackShowViewAndPlay .. NOT ENOUGH SLOT ... EARLY RETURN")
		return
	end
	MissEffectPool[index].available = false
	MissEffectPool[index].bv:setPosition(posX, posY)
	MissEffectPool[index].bv:setHide(false)
	MissEffectPool[index].bv:setAlpha(255)
	
	MissEffectPool[index].bv:setPositionTrans(posX, posY, posX, posY - 100, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "MissAttackShowDone", index, kBattleMainIUGroupID)
	MissEffectPool[index].bv:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.6, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function MissAttackShowDone(ft, c, ud)
	MissEffectPool[ud].available = true
	MissEffectPool[ud].bv:setPosition(0, 0)
	MissEffectPool[ud].bv:setHide(true)
end



-- *************************************************************************************************************
-- SpeedUp UI Functions ---
-- *************************************************************************************************************
SpeedUpBtnIsShown = false

function ResetSpeedUpBtn()
	SpeedUpBtnIsShown = false
	MainFrame_SpeedUpSwitcher:setHide(true)
	MainFrame_SpeedUpSwitcherImg:setAlpha(0)
	MainFrame_SpeedUpSwitcherImg:setHide(true)
end

function ShowSpeedUpBtn()
	if SpeedUpBtnIsShown == true then
		return
	end
	SpeedUpBtnIsShown = true
	MainFrame_SpeedUpSwitcher:setHide(false)
	MainFrame_SpeedUpSwitcherImg:setHide(false)
	MainFrame_SpeedUpSwitcherImg:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "", 0)
end

function HideSpeedUpBtn()
	SpeedUpBtnIsShown = false
	MainFrame_SpeedUpSwitcher:setHide(true)
	MainFrame_SpeedUpSwitcherImg:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "OnHideSpeedUpBtnAnimationDone", 0)
end

function OnHideSpeedUpBtnAnimationDone(ft, c, ud)
	MainFrame_SpeedUpSwitcherImg:setHide(true)
end

function OnPressSpeedUpSwitch(self)
	HideSpeedUpBtn()
	SetBattleSpeed3X()
end

function FreezeBattleField()
	--XCLOG("OK IN FreezeBattleField ...")
	SetIUGroupMode(kBattleMainIUGroupID, kBattleSpeedPause)
end

function UnfreezeBattleField()
	--XCLOG("OK IN UnfreezeBattleField ...")
	SetIUGroupMode(kBattleMainIUGroupID, BattleSpeed)
end

function SetBattleSpeed1X()
	BattleSpeed = kBattleSpeed1X
	SetIUGroupMode(kBattleMainIUGroupID, BattleSpeed)
end

function SetBattleSpeed2X()
	BattleSpeed = kBattleSpeed2X
	SetIUGroupMode(kBattleMainIUGroupID, BattleSpeed)
end

function SetBattleSpeed3X()
	BattleSpeed = kBattleSpeed3X
	SetIUGroupMode(kBattleMainIUGroupID, BattleSpeed)
end

function SetBattleSpeed4X()
	BattleSpeed = kBattleSpeed4X
	SetIUGroupMode(kBattleMainIUGroupID, BattleSpeed)
end

function OnPressAutoAtkPrompt(self)
	local str = GetMultiLang("ml_Arena&&AutoAtkPrompt")
	if str == nil or str == "" then
		str = "少侠，比武战斗是自动进行的哦，请安心观战！"
	end
	ShowFloatMessage(str, 2.0)
end


-- *************************************************************************************************************
-- InfoPanel Atk Indicating Functions ---
-- *************************************************************************************************************
InfoPanelAtkIndicatingDmgLabelTable = nil
InfoPanelAtkIndicatingDmgLabelNum = 30

IPAIDLPos={}
IPAIDLPos[kSideOurSide] = {}
IPAIDLPos[kSideOurSide][kPosition0] = {}
IPAIDLPos[kSideOurSide][kPosition0].x = 275
IPAIDLPos[kSideOurSide][kPosition0].y = 227

IPAIDLPos[kSideOurSide][kPosition1] = {}
IPAIDLPos[kSideOurSide][kPosition1].x = 355
IPAIDLPos[kSideOurSide][kPosition1].y = 227

IPAIDLPos[kSideOurSide][kPosition2] = {}
IPAIDLPos[kSideOurSide][kPosition2].x = 436
IPAIDLPos[kSideOurSide][kPosition2].y = 227

IPAIDLPos[kSideOurSide][kPosition3] = {}
IPAIDLPos[kSideOurSide][kPosition3].x = 516
IPAIDLPos[kSideOurSide][kPosition3].y = 227

IPAIDLPos[kSideOurSide][kPosition4] = {}
IPAIDLPos[kSideOurSide][kPosition4].x = 598
IPAIDLPos[kSideOurSide][kPosition4].y = 227

IPAIDLPos[kSideEnemySide] = {}
IPAIDLPos[kSideEnemySide][kPosition0] = {}
IPAIDLPos[kSideEnemySide][kPosition0].x = 41
IPAIDLPos[kSideEnemySide][kPosition0].y = 63

IPAIDLPos[kSideEnemySide][kPosition1] = {}
IPAIDLPos[kSideEnemySide][kPosition1].x = 123
IPAIDLPos[kSideEnemySide][kPosition1].y = 63

IPAIDLPos[kSideEnemySide][kPosition2] = {}
IPAIDLPos[kSideEnemySide][kPosition2].x = 204
IPAIDLPos[kSideEnemySide][kPosition2].y = 63

IPAIDLPos[kSideEnemySide][kPosition3] = {}
IPAIDLPos[kSideEnemySide][kPosition3].x = 285
IPAIDLPos[kSideEnemySide][kPosition3].y = 63

IPAIDLPos[kSideEnemySide][kPosition4] = {}
IPAIDLPos[kSideEnemySide][kPosition4].x = 366          
IPAIDLPos[kSideEnemySide][kPosition4].y = 63



function InfoPanelAtkIndicatingInit()
	GenerateInfoPanelAtkIndicatingDmgLabel()
end

function GenerateInfoPanelAtkIndicatingDmgLabel()
	InfoPanelAtkIndicatingDmgLabelTable = {}
	local bv = nil
	local lv = nil
	for i = 1, InfoPanelAtkIndicatingDmgLabelNum do
		bv = AddView(MainFrame_VSPanelFrame, tostring(i), 0, 0, 100, 30, false, true)
		bv:setRenderScaleAnchor(ANCHOR_CENTER)
		bv:setRenderScale(0.45)
		lv = AddLabelView(bv, tostring(i), 0, 0, 100, 30, 2, "Battle-Damage64", 64, nil, false, "0")
		InfoPanelAtkIndicatingDmgLabelTable[i] = {}
		InfoPanelAtkIndicatingDmgLabelTable[i].bv = bv
		InfoPanelAtkIndicatingDmgLabelTable[i].lv = lv
		InfoPanelAtkIndicatingDmgLabelTable[i].avail = true
	end
end

function ResetInfoPanelAtkIndicating()
	local it = nil
	for i = 1, InfoPanelAtkIndicatingDmgLabelNum do
		it = InfoPanelAtkIndicatingDmgLabelTable[i]
		it.bv:setHide(true)
		it.avail = true
	end
end

function FindAvailableAtkIndicatingDmgLabelIndex()
	local mi 	= InfoPanelAtkIndicatingDmgLabelNum
	local t 	= InfoPanelAtkIndicatingDmgLabelTable
	for i = 1, mi do
		if t[i].avail == true then
			return i
		end
	end
	return nil
end

function ShowInfoPanelAtkDmgIndicator(Side, Pos, Value)
	local i = FindAvailableAtkIndicatingDmgLabelIndex()
	if i == nil then
		return
	end
	local t = InfoPanelAtkIndicatingDmgLabelTable[i]
	local sx = IPAIDLPos[Side][Pos].x - 50
	local sy = IPAIDLPos[Side][Pos].y
	t.bv:setPosition(sx, sy)
	t.lv:setText(tostring(Value))
	t.bv:setHide(false)
	t.avail = false
	t.bv:setPositionTrans(sx, sy, sx, sy - 100, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "InfoPanelAtkDmgIndicatorAniDone", i)
	t.bv:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.6, 0.0, "", "", "", 0)
	InfoPanelAtkDmgShake(Side, Pos)
end

function InfoPanelAtkDmgIndicatorAniDone(ft, c, ud)
	local t = InfoPanelAtkIndicatingDmgLabelTable[ud]
	t.bv:setHide(true)
	t.avail = true
end

function InfoPanelAtkDmgShake(Side, Pos)
	do return end
	local v 	= InfoPanelCtrl[Side][Pos].Frame
	local p = InfoPanelCtrlFramePos[Side][Pos]
	local x = p.x
	local y = p.y
	v:setPositionTrans(x + 8, y + 15, x, y, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function InfoPanelShowAttacker(Side, Pos)
	local v 	= InfoPanelCtrl[Side][Pos].Frame
	local p = InfoPanelCtrlFramePos[Side][Pos]
	local x = p.x
	local y = p.y
	v:setPositionTrans(x, y, x, y - 25, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	local flag = Side * 10 + Pos
	v:setDelayEvent(0.4, "InfoPanelHideAttacker2", flag)
end

function InfoPanelHideAttacker2(ft, c, ud)
	local Side = int(ud / 10)
	local Pos = int(ud % 10)
	local v = InfoPanelCtrl[Side][Pos].Frame
	local p = InfoPanelCtrlFramePos[Side][Pos]
	local x = p.x
	local y = p.y
	local flag = Side * 10 + Pos
	v:setPositionTrans(x, y - 25, x, y, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "InfoPanelHideAttackerDone", flag, kBattleMainIUGroupID)
end

function InfoPanelHideAttacker(Side, Pos)
	local v = InfoPanelCtrl[Side][Pos].Frame
	local p = InfoPanelCtrlFramePos[Side][Pos]
	local x = p.x
	local y = p.y
	local flag = Side * 10 + Pos
	v:setPositionTrans(x, y - 25, x, y, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "InfoPanelHideAttackerDone", flag, kBattleMainIUGroupID)
end

function InfoPanelHideAttackerDone(ft, c, ud)
	local Side = int(ud / 10)
	local Pos = int(ud % 10)
	InfoPanelCtrl[Side][PosToCmdIndex(Pos)].Frame:enableBrightnessDecay(0.45)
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
	
	MainFrame_VSFieldFrame:enableBrightnessDecay(0.25)
	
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
	MainFrame_VSFieldFrame:disableBrightnessDecay()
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







-- *************************************************************************************************************
-- General Purpose Single X Y Play Particle FX Functions ---
-- *************************************************************************************************************

GPPlayParticleFX2OnPlayEndCallBackFunction = nil
GPPlayParticleFX2OnPlayEndCallBackFunctionUserData = nil

GPPlayParticleFX2BaseView = {}
GPPlayParticleFX2FXView = {}

function GPPlayParticleFX2(FxBaseView, FxView, DuringTime, ParticleFX, SoundFX, CallBackFunc, Userdata)
	--XCLOG("ok in  GPPlayParticleFX2 ...Userdata:" .. tostring(Userdata))
	if SoundFX ~= nil then
		local s = SoundEffectIDTable[SoundFX]
		if s ~= nil then
			PlaySoundEffect(s, false)
		end
	end
	
	MainFrame_VSFieldFrame_BL:enableBrightnessDecay(0.25)
	
	local bv = FxBaseView
	local fx = FxView
	if bv == nil or fx == nil or ParticleFX == nil then
		--XCLOG("OK IN GPPlayParticleFX2 RETURN ")
		return
	end
	if CallBackFunc ~= nil then
		GPPlayParticleFX2OnPlayEndCallBackFunction = CallBackFunc
	end
	if Userdata ~= nil then
		GPPlayParticleFX2OnPlayEndCallBackFunctionUserData = Userdata
	end
	GPPlayParticleFX2BaseView[Userdata] = FxBaseView
	GPPlayParticleFX2FXView[Userdata]	 = FxView

	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(ParticleFX)
    fx:setParticleLoop(1)
	bv:setDelayEvent(DuringTime, "OnGPParticleFX2PlayEnd", Userdata, kBattleMainIUGroupID)
end

function OnGPParticleFX2PlayEnd(ft, c, ud)
	--XCLOG("ok in  OnGPParticleFX2PlayEnd ...ud:" .. tostring(ud))
	MainFrame_VSFieldFrame_BL:disableBrightnessDecay()
	GPPlayParticleFX2BaseView[ud]:setHide(true)
	GPPlayParticleFX2FXView[ud]:setHide(true)
	if GPPlayParticleFX2OnPlayEndCallBackFunction ~= nil then
		if GPPlayParticleFX2OnPlayEndCallBackFunctionUserData ~= nil then
			GPPlayParticleFX2OnPlayEndCallBackFunction(GPPlayParticleFX2OnPlayEndCallBackFunctionUserData)
		else
			GPPlayParticleFX2OnPlayEndCallBackFunction()
		end
	end
	GPPlayParticleFX2OnPlayEndCallBackFunction = nil
	GPPlayParticleFX2OnPlayEndCallBackFunctionUserData = nil
end




function PetSkinID2SkinInfo(SkinID)
	--XCLOG("OK IN PetSkinID2SkinInfo .. SkinID:" .. tostring(SkinID))
	if SkinID <= 0 then
		--XCLOG("OK IN PetSkinID2SkinInfo .. ERROR SkinID:" .. SkinID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("pet_skin&&" .. SkinID)
	local tbl = json4lua_decode(str)
	return tbl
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






-- *************************************************************************************************************
-- PetStand Functions ---
-- *************************************************************************************************************


PetStandContainer = nil

OurPetStandPosX = 555
OurPetStandPosY = 250

RivalPetStandPosX = 73
RivalPetStandPosY = 250

OurPetStand = nil
RivalPetStand = nil

OurPetStandBaseView = nil
RivalPetStandBaseView = nil
function PetStandInit()
	PetStandContainer 		= MainFrame_VSFieldFrame_PetStand
	OurPetStandBaseView 	= MainFrame_VSFieldFrame_PetStand_Our
	RivalPetStandBaseView 	= MainFrame_VSFieldFrame_PetStand_Rival
	OurPetStand 		= nil
	RivalPetStand 		= nil
end

function PetStandReset()
	PetStandContainer:setHide(true)
	OurPetStandBaseView:setHide(true)
	RivalPetStandBaseView:setHide(true)
	OurPetStand 		= nil
	RivalPetStand 		= nil
end

function ShowOurPetModel(ResID)
	--XCLOG("ok in ShowOurPetModel .. resid:" .. ResID)
	PetStandContainer:setHide(false)
	OurPetStandBaseView:setHide(false)

	OurPetStand = {}

	OurPetStand.RoleView = CreateRoleView(OurPetStandBaseView, RoleResIDFilter(ResID), "OurPetStand" .. ResID, false)
	OurPetStandBaseView:setSize(OurPetStand.RoleView.MainView:getWidth(), OurPetStand.RoleView.MainView:getHeight())
    OurPetStandBaseView:setPosition(OurPetStandPosX - OurPetStand.RoleView.FootPosX, OurPetStandPosY - OurPetStand.RoleView.FootPosY)

	MainFrame_VSFieldFrame_PetStand_OurFX:setSize(OurPetStandBaseView:getWidth(), OurPetStandBaseView:getHeight())
	MainFrame_VSFieldFrame_PetStand_OurFX:setPosition(OurPetStandBaseView:getX(), OurPetStandBaseView:getY())

	MainFrame_VSFieldFrame_PetStand_OurFX_FX:setSize(MainFrame_VSFieldFrame_PetStand_OurFX:getWidth(), MainFrame_VSFieldFrame_PetStand_OurFX:getHeight())
	MainFrame_VSFieldFrame_PetStand_OurFX_FX:setPosition(MainFrame_VSFieldFrame_PetStand_OurFX:getWidth()/2, MainFrame_VSFieldFrame_PetStand_OurFX:getHeight()/2)

    OurPetStand.RoleView.MainView:setRenderScaleAnchor(ANCHOR_BOTTOM)
	OurPetStand.RoleView.MainView:setRenderScale(1.3)

	ShowRoleAction(OurPetStand.RoleView, kActionIDStandBy)
	PlayRoleAction(OurPetStand.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end

function HideOurPetModel()
	OurPetStandBaseView:setHide(true)
	if OurPetStand ~= nil then
		DeleteRole(OurPetStandBaseView, OurPetStand.RoleView)
	end
end

function ShowRivalPetModel(ResID)
	--XCLOG("ok in ShowRivalPetModel .. resid:" .. ResID)
	PetStandContainer:setHide(false)
	RivalPetStandBaseView:setHide(false)

	RivalPetStand = {}

	RivalPetStand.RoleView = CreateRoleView(RivalPetStandBaseView, RoleResIDFilter(ResID), "RivalPetStand" .. ResID, true)
	RivalPetStandBaseView:setSize(RivalPetStand.RoleView.MainView:getWidth(), RivalPetStand.RoleView.MainView:getHeight())
    RivalPetStandBaseView:setPosition(RivalPetStandPosX - RivalPetStand.RoleView.FootPosX, RivalPetStandPosY - RivalPetStand.RoleView.FootPosY)

    MainFrame_VSFieldFrame_PetStand_RivalFX:setSize(RivalPetStandBaseView:getWidth(), RivalPetStandBaseView:getHeight())
	MainFrame_VSFieldFrame_PetStand_RivalFX:setPosition(RivalPetStandBaseView:getX(), RivalPetStandBaseView:getY())

	MainFrame_VSFieldFrame_PetStand_RivalFX_FX:setSize(MainFrame_VSFieldFrame_PetStand_RivalFX:getWidth(), MainFrame_VSFieldFrame_PetStand_RivalFX:getHeight())
	MainFrame_VSFieldFrame_PetStand_RivalFX_FX:setPosition(MainFrame_VSFieldFrame_PetStand_RivalFX:getWidth()/2, MainFrame_VSFieldFrame_PetStand_RivalFX:getHeight()/2)

    RivalPetStand.RoleView.MainView:setRenderScaleAnchor(ANCHOR_BOTTOM)
	RivalPetStand.RoleView.MainView:setRenderScale(1.3)

	ShowRoleAction(RivalPetStand.RoleView, kActionIDStandBy)
	PlayRoleAction(RivalPetStand.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end

function HideRivalPetModel()
	RivalPetStandBaseView:setHide(true)
	if RivalPetStand ~= nil then
		DeleteRole(RivalPetStandBaseView, RivalPetStand.RoleView)
	end
end



--技能配音
 SkillVoiceTable={} --
function LoadSkillVoiceEffect(skill)
 	local item = ""
 
 	if skill~= nil and skill.skill_voice~= nil and skill.skill_voice~= "" then
 		item = skill.skill_voice
     	SkillVoiceTable[item] = LoadSoundEffect("skillvoice/" .. item)
 	end
end

--移除加载的音效文件

function RemoveSoundEffect()
	if SkillVoiceTable~= nil then
		for key,value in ipairs(SkillVoiceTable) do
			UnloadSoundEffect(value)
		end
	end
end

--**********************************************************************
--飞升特效
--**********************************************************************
function AddFeiShengSuiteParticleFX( side, pos, OffsetX, OffsetY )
	local objRoleBaseView 	= nil
	local obj				= nil
	local roleInstance		= nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	roleInstance 	= obj.RoleView
	objRoleBaseView = obj.BaseView
	local ow = objRoleBaseView:getWidth()
	local oh = objRoleBaseView:getHeight()
	local bv = AddView(objRoleBaseView, tostring(side)..tostring(pos), 0, 0, ow, oh, false, true)

	local fx = bv:addControl("ParticleView");
    fx:setTag("0")
    fx:setSize(1, 100)
    fx:setPosition(roleInstance.FootPosX , roleInstance.FootPosY - 50)
    --XCLOG("OK SHOW AddFeiShengSuiteParticleFX " .. roleInstance.FootPosX .. "   " .. roleInstance.FootPosY )
    fx:setHide(false)
    
    bv:setRenderScaleAnchor(ANCHOR_CENTER)
    bv:setRenderScaleX(1.2)
    bv:setRenderScaleY(1.2)
        
    -- bv:setZIndex(-99)
    objRoleBaseView:sortByZIndex()
    
    return bv, fx
end

function TurnOnFeiShengSuiteParticleFX(side, pos, fx)
	--XCLOG("OK IN TurnOnFeiShengSuiteParticleFX .. SIDE:" .. side .. " pos:" .. pos .. " fx:" .. fx)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
		--XCLOG("OK SHOW OurTeam FeiSheng" .. fx)
	else
		obj = BattleInfo[0].EnemyInfo[pos]
	end
	-- obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView
	obj.FeiShengSuiteFXBaseView:setHide(false)
	obj.FeiShengSuiteFXView:setHide(false)
	obj.FeiShengSuiteFXView:setParticleAciton(fx)
	
	obj.FeiShengSuiteFXView:setParticleLoop(-1)
end






























