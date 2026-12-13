-- ActionParser.lua




-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
kBaseFrameTime 			= 0.03330

kActionPlayModeNone 		= 0
kActionPlayModeOnce			= 1
kActionPlayModeTwice		= 2
kActionPlayModeThrice		= 3
kActionPlayModeRepeat 		= 8

kMoveStateNone 		= 0
kMoveStateMoving 	= 1


ActionInstancePool 		= {}		
ActionInstanceNameTable = {}
ActionInstanceNum 		= 0

ActionMainTimer			= nil

ActionParentView 		= nil

ActionMainTimerNeedSortZIndex = false

function ToggleActionMainTimerSortZIndex(value)
	ActionMainTimerNeedSortZIndex = value
end

function GetBlankActionInstanceNameTableSlot()
	local max_i = ActionInstanceNum - 1
	for i = 0, max_i do
		if ActionInstanceNameTable[i] == nil or ActionInstanceNameTable[i] == "" then
			return i
		end
	end
	ActionInstanceNum = ActionInstanceNum + 1
	return ActionInstanceNum - 1
end

function DeleteRoleInActionInstancePool(RoleName)
	--XCLOG("ok in DeleteRoleInActionInstancePool RoleName:" .. RoleName)
	ActionInstancePool[RoleName] = nil
end

function FindSameRoleResource(RoleName)
	local max_i = ActionInstanceNum - 1
	local RoleInstance
	for i = 0, max_i do
		RoleInstance = ActionInstancePool[ActionInstanceNameTable[i]]
		if RoleInstance ~= nil and RoleInstance.RoleName == RoleName then
			return true
		end
	end
	return false
end


function CreateRoleView(ParentView, RoleName, ActuralName, IsFlipH)
	--XCLOG("CreateRoleView RoleName:" .. RoleName .. " ActuralName:" .. ActuralName)
	if ParentView == nil then
        --XCLOG("CreateRoleView ERROR: ParentView == nil")
		return nil
	end
	local RoleSlot = GetDataFromDataCenterByKey("role_res_table&&" .. RoleName)
	if RoleSlot == nil then
        --XCLOG("CreateRoleView ERROR: RoleSlot == nil")
		return nil
	end
	
	local Role 			= {}
	Role.ID 			= 0
	Role.Index			= GetBlankActionInstanceNameTableSlot()
	Role.RoleName		= RoleName
	Role.ActuralName 	= ActuralName
	Role.Actions 		= {}
	Role.ActionsID		= {}
	Role.ActionsNum		= ActionsNum
	Role.CurrentAction  = kActionIDNone
    Role.MoveState		= kMoveStateNone
    Role.MoveDescPosX	= 0
    Role.MoveDescPosY	= 0
    Role.MoveSrcPosX	= 0
    Role.MoveSrcPosY	= 0
    Role.MoveTotalDistance	= 0
    Role.MoveCurrentT	= 0
    Role.MoveSpeed		= 0
    Role.MovePreEventFunction 	= nil
    Role.MoveFrameEventFunction = nil
    Role.MovePostEventFunction 	= nil 
    
    if IsFlipH == true then
    	Role.Side			= 1 -- kSideEnemySide
    else
    	Role.Side			= 0	-- kSideOurSide
    end
	Role.TargetPos		= -1
	Role.Pos			= -1
	
	local RoleView = ParentView:addControl("View")
	RoleView:setTag(ActuralName)
	RoleView:setPosition(0, 0)
	RoleView:setSize(0, 0)
	RoleView:setNeedClip(false)
	RoleView:setHide(true)
	Role.MainView = RoleView
	
	for i = 0, RoleActionNameTableNum - 1 do
		local ActionTypeName				= RoleActionNameTable[i]
		local ActionTypeID					= RoleActionIDTable[i]
		
		local ActionSlot					= RoleSlot.Actions[ActionTypeName]
		local ActionWidth					= ActionSlot.DryFrames[1][kDryFrameAttribIndexFrameW]
		local ActionHeight					= ActionSlot.DryFrames[1][kDryFrameAttribIndexFrameH]
		local FootPosX						= ActionSlot.DryFrames[1][kDryFrameAttribIndexFootPosX]
		local FootPosY						= ActionSlot.DryFrames[1][kDryFrameAttribIndexFootPosY]
		if IsFlipH == true then
			FootPosX						= ActionWidth - FootPosX
		end
		
		if ActionTypeID == kActionIDStandBy then	
			Role.FrameWidth 	= ActionWidth
			Role.FrameHeight 	= ActionHeight
			Role.FootPosX		= FootPosX
			Role.FootPosY		= FootPosY
			Role.CloseDistance 	= ActionSlot.DryFrames[1][kDryFrameAttribIndexCloseDistance]
--			Role.MainView:setNeedUpdateZbyUserData(true)
--			Role.MainView:setUserDataForUpdateZ(FootPosY)
			Role.MainView:setSize(Role.FrameWidth, Role.FrameHeight)
		end
		
		Role.ActionsID[i]								= ActionTypeID
		Role.Actions[ActionTypeID] 						= {}
		local ActionPosX								= FootPosX - Role.FootPosX
		local ActionPosY								= FootPosY - Role.FootPosY
		local ActionView 								= AddView(RoleView, tostring(ActionTypeID), -ActionPosX, -ActionPosY, ActionWidth, ActionHeight, false, true)
		Role.Actions[ActionTypeID].View					= ActionView
		Role.Actions[ActionTypeID].Role					= Role
		Role.Actions[ActionTypeID].ID					= ActionTypeID
		Role.Actions[ActionTypeID].CurrentWetFrame 		= 1
		Role.Actions[ActionTypeID].FootPosX				= FootPosX
		Role.Actions[ActionTypeID].FootPosY				= FootPosY
		Role.Actions[ActionTypeID].DryFrames			= {}
		Role.Actions[ActionTypeID].DryFrameNum			= ActionSlot.DryFrameNum
		Role.Actions[ActionTypeID].WetFrames			= {}
		Role.Actions[ActionTypeID].WetFrameNum			= ActionSlot.WetFrameNum
        Role.Actions[ActionTypeID].WetFrameCount        = 0        
        Role.Actions[ActionTypeID].ExtraDistance		= ActionSlot.DryFrames[1][kDryFrameAttribIndexCloseDistance]
        
		Role.Actions[ActionTypeID].HoldFrameID			= -1
		Role.Actions[ActionTypeID].FrameDelayCounter	= 0
		Role.Actions[ActionTypeID].PlayMode				= kActionPlayModeNone
		Role.Actions[ActionTypeID].Pause				= false
		Role.Actions[ActionTypeID].PlayCount			= 0
		Role.Actions[ActionTypeID].BeginFrame			= -1
		Role.Actions[ActionTypeID].EndFrame				= -1
		Role.Actions[ActionTypeID].PreEventFunction		= nil
		Role.Actions[ActionTypeID].FrameEventFunction   = nil
		Role.Actions[ActionTypeID].PostEventFunction	= nil
		
--		--XCLOG("OK IN CreateRoleView RoleName:" .. RoleName .. " ActionTypeID:" .. ActionTypeID .. " ActionSlot.ShowType:" .. tostring(ActionSlot.ShowType))
		if ActionTypeID == kActionIDAttack or ActionTypeID == kActionIDBurstAttack then
			
			Role.Actions[ActionTypeID].AttackType = ActionSlot.ShowType
			if ActionSlot.ShowType == kAttackShowTypeMA then
				Role.Actions[ActionTypeID].MoveForward 	= AddImageView(ActionView, tostring(98), 0, 0, ActionWidth, ActionHeight, true, IsFlipH, false, ActionSlot.MoveForward, true)
				Role.Actions[ActionTypeID].MoveBackward = AddImageView(ActionView, tostring(99), 0, 0, ActionWidth, ActionHeight, true, IsFlipH, false, ActionSlot.MoveBackward, true)
			elseif ActionSlot.ShowType == kAttackShowTypeDSA then
				Role.Actions[ActionTypeID].DF = ActionSlot.DF
				Role.Actions[ActionTypeID].SF = ActionSlot.SF
				Role.Actions[ActionTypeID].MF = ActionSlot.MF
			end
		end
		
		for j = 1, ActionSlot.DryFrameNum do
			local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
			local OffsetX 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameOffsetX]
			if IsFlipH == true then
				OffsetX = ActionView:getWidth() - ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameW] - ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameOffsetX]
			end
			local ActionFrame 	= AddImageView(ActionView, tostring(j), OffsetX, ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameOffsetY], ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameW], ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameH], true, IsFlipH, false, ImageSrc,true)			
			Role.Actions[ActionTypeID].DryFrames[j] = ActionFrame
		end
		
		for j = 1, ActionSlot.WetFrameNum do
			Role.Actions[ActionTypeID].WetFrames[j] = ActionSlot.WetFrames[j]
		end
	end
	ActionInstancePool[ActuralName] 			= Role
	ActionInstanceNameTable[Role.Index]			= ActuralName
	return Role
end

function DeleteRole(ParentView, RoleInstance)
    --XCLOG("ok in DeleteRole .. ParentView:" .. ParentView:getTag())
    --XCLOG("ok in DeleteRole .. RoleInstance:" .. RoleInstance.MainView:getTag())
	ParentView:deleteSubView(RoleInstance.MainView:getTag())
	ActionInstanceNameTable[RoleInstance.Index]	= ""
	
	if FindSameRoleResource(RoleInstance.RoleName) == false then	
		local RoleSlot 			= GetDataFromDataCenterByKey("role_res_table&&" .. RoleInstance.RoleName)
		local ActionTypeName	= "standby"
		local ActionSlot 	= RoleSlot.Actions[ActionTypeName]
		for j = 1, ActionSlot.DryFrameNum do
			local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
			--XCLOG("ok in DeleteRole standby .. ImageSrc:" .. ImageSrc)
			thisGroup:ReleaseDynamicImage(ImageSrc)
		end
	
		ActionTypeName 	= "attack"
		ActionSlot		= RoleSlot.Actions[ActionTypeName]
		for j = 1, ActionSlot.DryFrameNum do
			local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
			--XCLOG("ok in DeleteRole attack .. ImageSrc:" .. ImageSrc)
			thisGroup:ReleaseDynamicImage(ImageSrc)
		end
		--XCLOG("ok in DeleteRole attack .. 98 ImageSrc:" .. tostring(ActionSlot.MoveForward))
		--XCLOG("ok in DeleteRole attack .. 99 ImageSrc:" .. tostring(ActionSlot.MoveBackward))
		if ActionSlot.MoveForward ~= nil then
			thisGroup:ReleaseDynamicImage(ActionSlot.MoveForward)
		end
		if ActionSlot.MoveBackward ~= nil then
			thisGroup:ReleaseDynamicImage(ActionSlot.MoveBackward)
		end
	
		ActionTypeName 	= "burstattack"
		ActionSlot 		= RoleSlot.Actions[ActionTypeName]
		for j = 1, ActionSlot.DryFrameNum do
			local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
			--XCLOG("ok in DeleteRole burstattack .. ImageSrc:" .. ImageSrc)
			thisGroup:ReleaseDynamicImage(ImageSrc)
		end
		--XCLOG("ok in DeleteRole burstattack .. 98 ImageSrc:" .. tostring(ActionSlot.MoveForward))
		--XCLOG("ok in DeleteRole burstattack .. 99 ImageSrc:" .. tostring(ActionSlot.MoveBackward))
		if ActionSlot.MoveForward ~= nil then
			thisGroup:ReleaseDynamicImage(ActionSlot.MoveForward)
		end
		if ActionSlot.MoveBackward ~= nil then
			thisGroup:ReleaseDynamicImage(ActionSlot.MoveBackward)
		end
	end
	
	DeleteRoleInActionInstancePool(RoleInstance.ActuralName)
	RoleInstance = nil
end
 
function ActionMainTimerFunction(ft)
	local Role
	for i = 0, ActionInstanceNum - 1 do
		Role = ActionInstancePool[ActionInstanceNameTable[i]]
		if Role ~= nil then
			local actionID 			= Role.CurrentAction
			local actionInstance 	= Role.Actions[actionID]
			if actionInstance ~= nil and actionInstance.PlayMode ~= kActionPlayModeNone then
				OnRoleActionEvent(Role, actionInstance)
			else
				--if actionInstance == nil then
--					----XCLOG("OK IN ActionMainTimerFunction ... actionInstance == NIL OHMYGOD!")
--				else
--					----XCLOG("OK IN ActionMainTimerFunction ... actionInstance.PlayMode:" .. actionInstance.PlayMode)
--				end
			end
			if Role.MoveState ~= kMoveStateNone then
				OnRoleMovingEvent(Role)
			end
		end
	end
    if ActionMainTimerNeedSortZIndex == true and ActionParentView ~= nil then
        ActionParentView:sortByZIndex()
    end
end


function OnRoleMovingEvent(RoleInstance)
	do
		return
	end
	local X0		= RoleInstance.MoveSrcPosX
	local Y0		= RoleInstance.MoveSrcPosY
	local X1		= RoleInstance.MoveDescPosX
	local Y1		= RoleInstance.MoveDescPosY
	local speed 	= RoleInstance.MoveSpeed
	local deltaT 	= speed * kBaseFrameTime
	local currentT 	= RoleInstance.MoveCurrentT
	local nextT		= currentT + deltaT
    RoleInstance.MoveCurrentT = nextT

	local DisX = X1 - X0
	local DisY = Y1 - Y0
	local nextX = X0 + nextT * (DisX/(RoleInstance.MoveTotalDistance))
	local nextY = Y0 + nextT * (DisY/(RoleInstance.MoveTotalDistance))
	
	local XFlag = false
	local YFlag = false
	if DisX > 0 then
		if nextX > X1 then
			nextX = X1
			XFlag = true
		end
	else
		if nextX < X1 then
			nextX = X1
			XFlag = true
		end
	end
	if DisY > 0 then
		if nextY > Y1 then
			nextY = Y1
			YFlag = true
		end
	else
		if nextY < Y1 then
			nextY = Y1
			YFlag = true
		end
	end
	if XFlag == true and YFlag == true then
		RoleInstance.MoveState = kMoveStateNone
		if RoleInstance.MovePostEventFunction ~= nil then
			RoleInstance.MovePostEventFunction()
		end
	else
		if RoleInstance.MoveFrameEventFunction ~= nil then
			RoleInstance.MoveFrameEventFunction(nextT)
		end
	end
	RoleInstance.MainView:setPosition(nextX - RoleInstance.FootPosX, nextY - RoleInstance.FootPosY)
end

function OnRoleActionEvent(RoleInstance, ActionInstance)
	-- --XCLOG("OK IN OnRoleActionEvent RoleInstance:" .. RoleInstance.RoleName)
	if ActionInstance.Pause == true then
		return
	end
	local BeginFrame 	= ActionInstance.BeginFrame
	local EndFrame		= ActionInstance.EndFrame
	local curFrame 		= ActionInstance.CurrentWetFrame
	local DryFrameTable = ActionInstance.DryFrames
	local WetFrameTable = ActionInstance.WetFrames
	if ActionInstance.HoldFrameID == curFrame then
		ActionInstance.Pause = true
		return
	end
	if BeginFrame ~= -1 and EndFrame ~= -1 then
		ActionInstance.CurrentWetFrame = RoundBack(curFrame, 1, BeginFrame, EndFrame)
	else
		ActionInstance.CurrentWetFrame = (curFrame + 1) % ActionInstance.WetFrameNum		
	end
	if ActionInstance.FrameEventFunction ~= nil then
		ActionInstance.FrameEventFunction(curFrame, ActionInstance.WetFrameCount, ActionInstance.Role)				-- 逐帧回调会传回一个当前帧号的参数
	end

	if ActionInstance.PlayMode == kActionPlayModeRepeat then
		if ActionInstance.CurrentWetFrame == ActionInstance.BeginFrame then
			if ActionInstance.PostEventFunction ~= nil then
				ActionInstance.PostEventFunction()
			end	
		end
		DryFrameTable[WetFrameTable[curFrame]]:setHide(true)
		DryFrameTable[WetFrameTable[ActionInstance.CurrentWetFrame]]:setHide(false)
	else
		if ActionInstance.CurrentWetFrame == ActionInstance.BeginFrame then
            --if ActionInstance.WetFrameCount > ActionInstance.WetFrameNum - 1 then
                ActionInstance.PlayCount = ActionInstance.PlayCount + 1
                if ActionInstance.PlayCount >= ActionInstance.PlayMode then
                    ActionInstance.PlayMode = kActionPlayModeNone
                    if ActionInstance.PostEventFunction ~= nil then
                        ActionInstance.PostEventFunction(ActionInstance.Role)
                    end				
                else
                    DryFrameTable[WetFrameTable[curFrame]]:setHide(true)
					DryFrameTable[WetFrameTable[ActionInstance.CurrentWetFrame]]:setHide(false)
                end
            --end
		else
			DryFrameTable[WetFrameTable[curFrame]]:setHide(true)
			DryFrameTable[WetFrameTable[ActionInstance.CurrentWetFrame]]:setHide(false)
		end
	end
	
    ActionInstance.WetFrameCount = ActionInstance.WetFrameCount + 1
end

function OnAttackFrameEvent(ActionInstance)
	local kAttackFrameEventNone				= 0
	local kAttackFrameEventDamage			= 1
	local kAttackFrameEventPlaySoundEffect 	= 10
	local kAttackFrameEventPlayParticleFX 	= 100
	
	local eventTable = ActionInstance.FrameEvent

	local Role = ActionInstance.Role
	local eventID = eventTable[ActionInstance.CurrentFrame]
	if eventID >= kAttackFrameEventPlayParticleFX then
		eventID = eventID - kAttackFrameEventPlayParticleFX
		local bos = ByteArrayOutputStream()
		bos:writeByte(Role.Side)
		bos:writeByte(Role.Pos)
		bos:writeByte(Role.TargetPos)
		local bin = OutputStreamToInputStream(bos)
		sendEvent(LOCAL_EVENT_ATTACK_PLAY_PARTICLE_FX, bin, "BattleMainFrame")
	end
	if eventID >= kAttackFrameEventPlaySoundEffect then
		eventID = eventID - kAttackFrameEventPlaySoundEffect
	end
	if eventID >= kAttackFrameEventDamage then
		eventID = eventID - kAttackFrameEventDamage
		local bos = ByteArrayOutputStream()
		bos:writeByte(Role.Side)
		bos:writeByte(Role.Pos)
		bos:writeByte(Role.TargetPos)
		local bin = OutputStreamToInputStream(bos)
		sendEvent(LOCAL_EVENT_ATTACK_DAMAGE_HAPPENED, bin, "BattleMainFrame")
	end
end

function HoldRoleAction(RoleInstance, ActionID, HoldFrameID, PlayMode, BeginFrame, EndFrame, PreEventFunction, FrameEventFunction, PostEventFunction)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	
	ActionInstance.PlayMode = PlayMode
	ActionInstance.HoldFrameID = HoldFrameID
	ActionInstance.PlayCount = 0
	if BeginFrame ~= -1 and EndFrame ~= -1 then
		ActionInstance.BeginFrame 	= BeginFrame
		ActionInstance.EndFrame		= EndFrame
	else
		ActionInstance.BeginFrame 	= 1
		ActionInstance.EndFrame		= ActionInstance.WetFrameNum
	end
    
	local FrameNum = ActionInstance.WetFrameNum
	if ActionID == kActionIDStandBy then
		ActionInstance.CurrentWetFrame	= randNum(FrameNum) + 1
	else
		ActionInstance.CurrentWetFrame	= 1
	end
	ActionInstance.FrameDelayCounter	= 0
    ActionInstance.WetFrameCount		= 0
	ActionInstance.PreEventFunction		= PreEventFunction
	ActionInstance.FrameEventFunction 	= FrameEventFunction
	ActionInstance.PostEventFunction 	= PostEventFunction
	
	local DFT = ActionInstance.DryFrames
	local WFT = ActionInstance.WetFrames
	local DFN = ActionInstance.DryFrameNum
	for i = 1, DFN do
		DFT[i]:setHide(true)
	end
	DFT[WFT[ActionInstance.CurrentWetFrame]]:setHide(false)
	if ActionInstance.PreEventFunction ~= nil then
		ActionInstance.PreEventFunction()
	end
end

function ShowRoleMovingForward(RoleInstance)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[kActionIDAttack]
	if ActionInstance == nil or ActionInstance.AttackType ~= kAttackShowTypeMA then
		--XCLOG("XXXXXXXX FUCK!!!  ActionInstance.AttackType:" .. ActionInstance.AttackType)
		return
	end

	local DFT = ActionInstance.DryFrames
	local DFN = ActionInstance.DryFrameNum
	for i = 1, DFN do
		DFT[i]:setHide(true)
	end
	ActionInstance.MoveForward:setHide(false)
	ActionInstance.View:setHide(false)
end

function HideRoleMovingForward(RoleInstance)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[kActionIDAttack]
	if ActionInstance == nil or ActionInstance.AttackType ~= kAttackShowTypeMA then
		return
	end
	ActionInstance.MoveForward:setHide(true)
	ActionInstance.View:setHide(true)
end

function ShowRoleMovingBackward(RoleInstance)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[kActionIDAttack]
	if ActionInstance == nil or ActionInstance.AttackType ~= kAttackShowTypeMA then
		return
	end

	local DFT = ActionInstance.DryFrames
	local DFN = ActionInstance.DryFrameNum
	for i = 1, DFN do
		DFT[i]:setHide(true)
	end
	ActionInstance.MoveBackward:setHide(false)
	ActionInstance.View:setHide(false)
end

function HideRoleMovingBackward(RoleInstance)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[kActionIDAttack]
	if ActionInstance == nil or ActionInstance.AttackType ~= kAttackShowTypeMA then
		return
	end
	ActionInstance.MoveBackward:setHide(true)
	ActionInstance.View:setHide(true)
end

function PlayRoleAction(RoleInstance, ActionID, PlayMode, BeginFrame, EndFrame, PreEventFunction, FrameEventFunction, PostEventFunction)
--	--XCLOG("OK IN PlayRoleAction .. ActionID:" .. ActionID .. " PlayMode:" .. PlayMode .. " BeginFrame:" .. BeginFrame .. " EndFrame:" .. EndFrame)
	if RoleInstance == nil then
		--XCLOG("OK IN PlayRoleAction .. RoleInstance == NIL")
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	ActionInstance.PlayMode = PlayMode
	ActionInstance.PlayCount = 0
	if BeginFrame ~= -1 and EndFrame ~= -1 then
		ActionInstance.BeginFrame 	= BeginFrame
		ActionInstance.EndFrame		= EndFrame
	else
		ActionInstance.BeginFrame 	= 1
		ActionInstance.EndFrame		= ActionInstance.WetFrameNum
	end
	local FrameNum = ActionInstance.WetFrameNum
	if ActionID == kActionIDStandBy then
		ActionInstance.CurrentWetFrame		= randNum(FrameNum) + 1
	else
		ActionInstance.CurrentWetFrame		= ActionInstance.BeginFrame
	end
	ActionInstance.FrameDelayCounter	= 0
    ActionInstance.WetFrameCount		= 0
	ActionInstance.PreEventFunction		= PreEventFunction
	ActionInstance.FrameEventFunction 	= FrameEventFunction
	ActionInstance.PostEventFunction 	= PostEventFunction
	local DFT = ActionInstance.DryFrames
	local WFT = ActionInstance.WetFrames
	local DFN = ActionInstance.DryFrameNum
	for i = 1, DFN do
		DFT[i]:setHide(true)
	end
	DFT[WFT[ActionInstance.CurrentWetFrame]]:setHide(false)
	if ActionInstance.PreEventFunction ~= nil then
		(ActionInstance.PreEventFunction)(ActionInstance.Role)
	end
end

function StopRoleAction(RoleInstance, ActionID, EndFrame)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	if EndFrame ~= -1 then
		ActionInstance.PlayMode = kOnce
		ActionInstance.EndFrame = EndFrame
		return
	end
end

function PauseRoleAction(RoleInstance, ActionID)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	ActionInstance.Pause = true
end


function ResumeRoleAction(RoleInstance, ActionID)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	ActionInstance.HoldFrameID	= -1
	ActionInstance.Pause 		= false
end




function ResetRoleAction(RoleInstance, ActionID, BeginFrame)
	if RoleInstance == nil then
		return
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	RoleInstance.CurrentAction = kActionIDNone
	
	local FrameNum = ActionInstance.WetFrameNum
	if BeginFrame == -1 then
		ActionInstance.CurrentWetFrame = randNum(FrameNum) + 1
	else
		ActionInstance.CurrentWetFrame = BeginFrame
	end
	
	local DFT = ActionInstance.DryFrames
	local WFT = ActionInstance.WetFrames
	local DFN = ActionInstance.DryFrameNum
	for i = 1, DFN do
		DFT[i]:setHide(true)
	end
	DFT[WFT[ActionInstance.CurrentWetFrame]]:setHide(false)
	ActionInstance.PlayMode 			= kActionPlayModeNone
	ActionInstance.HoldFrameID			= -1
	ActionInstance.Pause				= false
	ActionInstance.PlayCount			= 0
	ActionInstance.FrameDelayCounter	= 0
    ActionInstance.WetFrameCount		= 0
	ActionInstance.BeginFrame 			= -1
	ActionInstance.EndFrame 			= -1
	ActionInstance.PreEventFunction 	= nil
	ActionInstance.FrameEventFunction 	= nil
	ActionInstance.PostEventFunction 	= nil
	ActionInstance.FrameDelayCounter	= 0
end

function ShowRoleAction(RoleInstance, ActionID)
	if RoleInstance == nil then
		--XCLOG("ShowRoleAction RoleInstance Is NIL")
		return
	end
	local oldActionID = RoleInstance.CurrentAction
	if oldActionID ~= kActionIDNone then
		local OldActionInstance = RoleInstance.Actions[oldActionID]
		if OldActionInstance ~= nil then
			OldActionInstance.View:setHide(true)
		end
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		--XCLOG("ShowRoleAction ActionInstance Is NIL")
		return
	end
	RoleInstance.CurrentAction = ActionID
	ActionInstance.View:setHide(false)
	RoleInstance.MainView:setHide(false)
end

function HideRoleAction(RoleInstance, ActionID)
	if RoleInstance == nil then
		return
	end
	local oldActionID = RoleInstance.CurrentAction
	if oldActionID ~= kActionIDNone then
		local OldActionInstance = RoleInstance.Actions[oldActionID]
		if OldActionInstance ~= nil then
			OldActionInstance.View:setHide(true)
		end
	end
	local ActionInstance = RoleInstance.Actions[ActionID]
	if ActionInstance == nil then
		return
	end
	RoleInstance.CurrentAction = kActionIDNone
	ActionInstance.View:setHide(true)
end


function SetRolePosition(RoleInstance, posX, posY)
end

function HideRole(RoleInstance)
	RoleInstance.MainView:setHide(true)
end

function ActionParserInitialization(UseInGroupTimer)
	if UseInGroupTimer ~= nil and UseInGroupTimer == true then
  		ActionMainTimer = RegistTimerEvent(0.0, ActionMainTimerFunction, nil)
		EnableTimer(ActionMainTimer)
	else
		ActionMainTimer = thisGroup:StoneTimerRegisterCallBack("ActionMainTimerFunction", 0.0)
		StoneTimerEnableTimer(ActionMainTimer)
	end
end



function MoveRoleToPosition(RoleInstance, X, Y, Speed, PreFunction, FrameFunction, PostFunction)
	if RoleInstance == nil then
		return
	end	
	local curX = RoleInstance.MainView:getX() + RoleInstance.FootPosX
	local curY = RoleInstance.MainView:getY() + RoleInstance.FootPosY
	local DisX = (X - curX)
	local DisY = (Y - curY)
	RoleInstance.MoveState 			= kMoveStateMoving
	RoleInstance.MoveDescPosX 		= X
	RoleInstance.MoveDescPosY		= Y
	RoleInstance.MoveSrcPosX		= curX
	RoleInstance.MoveSrcPosY		= curY
	RoleInstance.MoveTotalDistance 	= math.sqrt(DisX*DisX + DisY*DisY)
	RoleInstance.MoveCurrentT		= 0
	RoleInstance.MoveSpeed			= Speed
	RoleInstance.MovePreEventFunction	= PreFunction
	RoleInstance.MoveFrameEventFunction = FrameFunction
	RoleInstance.MovePostEventFunction	= PostFunction
	if PreFunction ~= nil then
		PreFunction()
	end
end

function SetActionParentView(v)
	ActionParentView	= v
end

function CreateRoleViewStandByOnly(ParentView, RoleName, ActuralName, IsFlipH)
	--XCLOG("CreateRoleViewStandByOnly RoleName:" .. RoleName .. " ActuralName:" .. ActuralName)
	if ParentView == nil then
        --XCLOG("CreateRoleViewStandByOnly ERROR: ParentView == nil")
		return nil
	end
	local RoleSlot = GetDataFromDataCenterByKey("role_res_table&&" .. RoleName)
	if RoleSlot == nil then
        --XCLOG("CreateRoleViewStandByOnly ERROR: RoleSlot == nil")
		return nil
	end
	
	local dynamicImageTable = {}
	local dynamicImageTableIndex = 1
	
	local Role 			= {}
	Role.ID 			= 0
	Role.Index			= GetBlankActionInstanceNameTableSlot()
	Role.RoleName		= RoleName
	Role.ActuralName 	= ActuralName
	Role.Actions 		= {}
	Role.ActionsID		= {}
	Role.ActionsNum		= ActionsNum
	Role.CurrentAction  = kActionIDNone
    Role.MoveState		= kMoveStateNone
    Role.MoveDescPosX	= 0
    Role.MoveDescPosY	= 0
    Role.MoveSrcPosX	= 0
    Role.MoveSrcPosY	= 0
    Role.MoveTotalDistance	= 0
    Role.MoveCurrentT	= 0
    Role.MoveSpeed		= 0
    Role.MovePreEventFunction 	= nil
    Role.MoveFrameEventFunction = nil
    Role.MovePostEventFunction 	= nil 
    
    if IsFlipH == true then
    	Role.Side			= 1 -- kSideEnemySide
    else
    	Role.Side			= 0	-- kSideOurSide
    end
	Role.TargetPos		= -1
	Role.Pos			= -1
	
	local RoleView = ParentView:addControl("View")
	RoleView:setTag(ActuralName)
	RoleView:setPosition(0, 0)
	RoleView:setSize(0, 0)
	RoleView:setNeedClip(false)
	RoleView:setHide(true)
	Role.MainView = RoleView
	
	local ActionTypeID					= kActionIDStandBy
	local ActionTypeName				= "standby"
	local ActionSlot					= RoleSlot.Actions[ActionTypeName]
	
	local ActionWidth					= ActionSlot.DryFrames[1][kDryFrameAttribIndexFrameW]
	local ActionHeight					= ActionSlot.DryFrames[1][kDryFrameAttribIndexFrameH]
	local FootPosX						= ActionSlot.DryFrames[1][kDryFrameAttribIndexFootPosX]
	local FootPosY						= ActionSlot.DryFrames[1][kDryFrameAttribIndexFootPosY]
	if IsFlipH == true then
		FootPosX						= ActionWidth - FootPosX
	end
	if ActionTypeID == kActionIDStandBy then		
		Role.FrameWidth 	= ActionWidth
		Role.FrameHeight 	= ActionHeight
		Role.FootPosX		= FootPosX
		Role.FootPosY		= FootPosY
		Role.CloseDistance 	= ActionSlot.DryFrames[1][kDryFrameAttribIndexCloseDistance]
--		Role.MainView:setNeedUpdateZbyUserData(true)
--		Role.MainView:setUserDataForUpdateZ(FootPosY)
		Role.MainView:setSize(Role.FrameWidth, Role.FrameHeight)
	end
	
	Role.ActionsID[0]								= ActionTypeID
	Role.Actions[ActionTypeID] 						= {}
	local ActionPosX								= FootPosX - Role.FootPosX
	local ActionPosY								= FootPosY - Role.FootPosY
	local ActionView 								= AddView(RoleView, tostring(ActionTypeID), -ActionPosX, -ActionPosY, ActionWidth, ActionHeight, false, true)
	Role.Actions[ActionTypeID].View					= ActionView
	Role.Actions[ActionTypeID].Role					= Role
	Role.Actions[ActionTypeID].ID					= ActionTypeID
	Role.Actions[ActionTypeID].CurrentWetFrame 		= 1
	Role.Actions[ActionTypeID].FootPosX				= FootPosX
	Role.Actions[ActionTypeID].FootPosY				= FootPosY
	Role.Actions[ActionTypeID].DryFrames			= {}
	Role.Actions[ActionTypeID].DryFrameNum			= ActionSlot.DryFrameNum
	Role.Actions[ActionTypeID].WetFrames			= {}
	Role.Actions[ActionTypeID].WetFrameNum			= ActionSlot.WetFrameNum
	Role.Actions[ActionTypeID].WetFrameCount        = 0
	
	Role.Actions[ActionTypeID].HoldFrameID			= -1
	Role.Actions[ActionTypeID].FrameDelayCounter	= 0
	Role.Actions[ActionTypeID].PlayMode				= kActionPlayModeNone
	Role.Actions[ActionTypeID].Pause				= false
	Role.Actions[ActionTypeID].PlayCount			= 0
	Role.Actions[ActionTypeID].BeginFrame			= -1
	Role.Actions[ActionTypeID].EndFrame				= -1
	Role.Actions[ActionTypeID].PreEventFunction		= nil
	Role.Actions[ActionTypeID].FrameEventFunction   = nil
	Role.Actions[ActionTypeID].PostEventFunction	= nil
	
	for j = 1, ActionSlot.DryFrameNum do
		local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
		dynamicImageTable[dynamicImageTableIndex] = ImageSrc
		dynamicImageTableIndex = dynamicImageTableIndex + 1
		local ActionFrame 	= AddImageView(ActionView, tostring(j), 0, 0, ActionWidth, ActionHeight, true, IsFlipH, false, ImageSrc, true)
		Role.Actions[ActionTypeID].DryFrames[j] = ActionFrame
	end
	
	for j = 1, ActionSlot.WetFrameNum do
		Role.Actions[ActionTypeID].WetFrames[j] = ActionSlot.WetFrames[j]
	end
	
	ActionInstancePool[ActuralName] 			= Role
	ActionInstanceNameTable[Role.Index]			= ActuralName
	return Role, dynamicImageTable
end

function DeleteRoleStandByOnly(ParentView, RoleInstance)
    --XCLOG("ok in DeleteRoleStandByOnly .. ParentView:" .. ParentView:getTag())
    --XCLOG("ok in DeleteRoleStandByOnly .. RoleInstance:" .. RoleInstance.MainView:getTag())
	ParentView:deleteSubView(RoleInstance.MainView:getTag())
	ActionInstanceNameTable[RoleInstance.Index]	= ""
	
	if FindSameRoleResource(RoleInstance.RoleName) == false then
		local RoleSlot = GetDataFromDataCenterByKey("role_res_table&&" .. RoleInstance.RoleName)
		local ActionTypeName 	= "standby"
		local ActionSlot 		= RoleSlot.Actions[ActionTypeName]
		for j = 1, ActionSlot.DryFrameNum do
			local ImageSrc 		= ActionSlot.DryFrames[j][kDryFrameAttribIndexFrameFile]
			thisGroup:ReleaseDynamicImage(ImageSrc)
		end
	end
	
	DeleteRoleInActionInstancePool(RoleInstance.ActuralName)
	RoleInstance = nil
end






