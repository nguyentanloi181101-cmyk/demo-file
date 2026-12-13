-- BattleMainFramePro.lua

-- ************************************************************************************************************************************
-- PVE Enemy Professional and HP Slot SEGMENT 
-- ************************************************************************************************************************************

EnemyProSlot = nil
EnemyProSlotHPMaxWidth 	= 64
EnemyProSlotHPHeight   	= 8

BossEnemyProSlotHPMaxWidth 	= 79
BossEnemyProSlotHPHeight   	= 11

EnemyProIconWidth		= 34
EnemyProIconHeight		= 40

ShouldDisplayEnemyProSlot = true


function ProfessionSlotInit()
	EnemyProSlot = {}
	for i = 0, 4 do
		EnemyProSlot[i] = {}
		EnemyProSlot[i].Pro = 0
		EnemyProSlot[i].ProIconView = nil
		EnemyProSlot[i].HPFrameView = nil
		EnemyProSlot[i].HPView	= nil
		EnemyProSlot[i].HPViewMaxWidth = 0
		EnemyProSlot[i].HPViewHeight = 0
		EnemyProSlot[i].enemyType = 0
	end
	ShouldDisplayEnemyProSlot = true
end

function ResetProfessionSlot()
	
end

function SetupEnemySideProfessionSlots(obj)
	--XCLOG("OK IN SetupEnemySideProfessionSlots ..")
	if obj == nil then
		return
	end
	local Pos 		= obj.Pos
	local RoleView 	= obj.RoleView.MainView
	local HPMaxWidth 	= EnemyProSlotHPMaxWidth
	local HPHeight		= EnemyProSlotHPHeight
	local enemyType = obj.InfoTable.enemyType
	local HPFrameImg 	= "png/battle/UI/ehp_frame.png"
	local HPRedImg 		= "png/battle/UI/ehp_red.png"
	local HPGreenImg 	= "png/battle/UI/ehp_green.png"
	local HPPosX		= 1

	if enemyType == 3 then
		HPMaxWidth 	= BossEnemyProSlotHPMaxWidth
		HPHeight	= BossEnemyProSlotHPHeight
		HPFrameImg 	= "png/battle/UI/ehp_frame2.png"
		HPRedImg	= "png/battle/UI/ehp_red2.png"
		HPGreenImg 	= "png/battle/UI/ehp_green2.png"
		HPPosX 		= 2
	end
	
	local W = EnemyProIconWidth
	local H = EnemyProIconHeight

	local TotalWidth = HPMaxWidth
	local X = obj.RoleView.FootPosX - (TotalWidth / 2)
	local Y = obj.RoleView.FootPosY - 140
	
	EnemyProSlot[Pos].Pro = obj.Profession
	local iv 	= AddImageView(RoleView, "b", X - EnemyProIconWidth, Y, W, H, true, false, false, "png/item/pro/" .. tostring(EnemyProSlot[Pos].Pro) .. ".png")

	local hpbv	= AddView(RoleView, "b",  X, Y + 25, HPMaxWidth, HPHeight, false, true)						-- view
	local hpbgv	= AddGroupView(hpbv, "b", HPPosX, 1, HPMaxWidth - (HPPosX*2), HPHeight - 2, "55000000", "00000000", false, false, false)		-- bg
	local hprv 	= AddImageView(hpbv, "b", HPPosX, 1, HPMaxWidth - (HPPosX*2), HPHeight - 2, true, false, false, HPRedImg)						-- red
	local hpgv 	= AddImageView(hpbv, "b", HPPosX, 1, HPMaxWidth - (HPPosX*2), HPHeight - 2, false, false, false, HPGreenImg)					-- green
	local hpfv 	= AddImageView(hpbv, "b", 0, 0, HPMaxWidth, HPHeight, false, false, false, HPFrameImg)							-- frame
	
	EnemyProSlot[Pos].ProIconView 		= iv
	EnemyProSlot[Pos].HPFrameView 		= hpbv
	EnemyProSlot[Pos].HPBgView			= hpbgv
	EnemyProSlot[Pos].HPRedView			= hprv
	EnemyProSlot[Pos].HPGreenView		= hpgv
	EnemyProSlot[Pos].HPMaxWidth		= HPMaxWidth - (HPPosX*2)
	EnemyProSlot[Pos].HPHeight 			= HPHeight - 2
	EnemyProSlot[Pos].enemyType			= obj.InfoTable.enemyType
	return iv
end

function SetEnemyProfessionSlotHP(Pos, HP, MaxHP)
	--XCLOG("ok in SetEnemyProfessionSlotHP Pos:" .. tostring(Pos))
	if IsInStoryMode() == true then
		return
	end
	local slot = EnemyProSlot[Pos]
	if slot == nil or slot.HPFrameView == nil then
		return
	end
	local ratio = HP / MaxHP
	--XCLOG("ok in SetEnemyProfessionSlotHP ratio:" .. tostring(ratio))
	if slot.enemyType == 4 then
		ratio = ratio * 100
		local r1 = int(ratio / 10)	-- 百分比的10位
		local ratio2 = (ratio - r1 * 10) / 10	-- 百分比的个位和小数部分 再转换为百分比
		local size = ratio2 * slot.HPMaxWidth
		--XCLOG("ok in SetEnemyProfessionSlotHP r1:" .. tostring(r1) .. " ratio2:" .. tostring(ratio2) .. " size:" .. tostring(size))

		if r1 > 9 then	-- 100%
			slot.HPBgView:setHide(true)
			slot.HPRedView:setHide(true)
			slot.HPGreenView:setHide(false)
			slot.HPGreenView:setSize(slot.HPMaxWidth, slot.HPHeight)
			slot.HPGreenView:setImage(AllianceBossHPImage[9])

		elseif r1 == 9 then	-- 90%-100%
			slot.HPBgView:setHide(true)
			slot.HPRedView:setHide(false)
			slot.HPRedView:setSize(slot.HPMaxWidth, slot.HPHeight)
			slot.HPRedView:setImage(AllianceBossHPImage[8])
			slot.HPGreenView:setHide(false)
			slot.HPGreenView:setSize(size, slot.HPHeight)
			slot.HPGreenView:setImage(AllianceBossHPImage[9])

		elseif r1 <= 0 then						-- 0% - 10%
			slot.HPBgView:setHide(false)
			slot.HPRedView:setHide(false)
			slot.HPRedView:setSize(size, slot.HPHeight)
			slot.HPRedView:setImage(AllianceBossHPImage[0])
			slot.HPGreenView:setHide(true)
			
		else 									-- 10% - 90%
			slot.HPBgView:setHide(true)
			slot.HPRedView:setHide(false)
			slot.HPRedView:setSize(slot.HPMaxWidth, slot.HPHeight)
			slot.HPRedView:setImage(AllianceBossHPImage[r1 - 1])
			slot.HPGreenView:setHide(false)
			slot.HPGreenView:setSize(size, slot.HPHeight)
			slot.HPGreenView:setImage(AllianceBossHPImage[r1])
		end
	else
		if ratio > 1.0 then
			ratio = 1.0
		end
		if ratio < 0 then
		 	ratio = 0
		end
		local size = ratio * slot.HPMaxWidth
		if ratio < 0.35 then
			slot.HPRedView:setHide(false)
			slot.HPRedView:setSize(size, slot.HPHeight)
			slot.HPGreenView:setHide(true)
		else
			slot.HPRedView:setHide(true)
			slot.HPGreenView:setHide(false)
			slot.HPGreenView:setSize(size, slot.HPHeight)
		end
	end
	--XCLOG("ok in SetEnemyProfessionSlotHP end Pos:" .. tostring(Pos))
end

function HPRatioToHexColorStr(Ratio)
	-- --XCLOG("ok in HPRatioToHexColorStr Ratio:" .. tostring(Ratio))
	if Ratio > 1 then
		Ratio = 1
	end
	if Ratio < 0 then
		Ratio = 0
	end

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

local DecToHexMap = {[0] = "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F"}
function DecToHexStr(s)
	-- --XCLOG("ok in DecToHexStr s:" .. tostring(s))
	return DecToHexMap[int(s / 16)] .. DecToHexMap[s % 16]
end

function ShowEnemyProfessionSlot(Pos)
	if IsInStoryMode() == true then
		return
	end
	local slot = EnemyProSlot[Pos]
	if slot == nil or slot.HPFrameView == nil then
		return
	end
	if ShouldDisplayEnemyProSlot == true then
		if slot.enemyType ~= 4 then
			slot.ProIconView:setHide(false)
		end
		slot.HPFrameView:setHide(false)
	end
end

function HideEnemyProfessionSlot(Pos)
	if IsInStoryMode() == true then
		return
	end
	if EnemyProSlot[Pos] == nil or EnemyProSlot[Pos].HPFrameView == nil then
		return
	end
	EnemyProSlot[Pos].HPFrameView:setHide(true)
	EnemyProSlot[Pos].ProIconView:setHide(true)
end

function ToggleEnemyProSlotDisplay()
	if IsInStoryMode() == true then
		return
	end
	--XCLOG("OK IN ToggleEnemyProSlotDisplay ... ")
	local e = nil
	local obj = nil
	if ShouldDisplayEnemyProSlot == true then
		--XCLOG("OK IN ToggleEnemyProSlotDisplay ... TURN OFF")
		ShouldDisplayEnemyProSlot = false
		for i = 0, 4 do
			obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
			if obj ~= nil and obj.BeingShown == true then
				e = EnemyProSlot[i]
				if e ~= nil and e.HPFrameView ~= nil then
					e.HPFrameView:setHide(true)
					e.ProIconView:setHide(true)
				end
			end
		end
	else
		--XCLOG("OK IN ToggleEnemyProSlotDisplay ... TURN ON")
		ShouldDisplayEnemyProSlot = true
		for i = 0, 4 do
			obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
			if obj ~= nil and obj.BeingShown == true then
				e = EnemyProSlot[i]
				if e ~= nil and e.HPFrameView ~= nil then
					e.HPFrameView:setHide(false)
					e.ProIconView:setHide(false)
				end
			end
		end
	end	
end









