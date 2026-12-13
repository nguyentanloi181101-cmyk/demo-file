-- *************************************************
-- 武将派遣
-- *************************************************
TaskTypeByLock = 1
TaskTypeByBlank = 2
TaskTypeBySend = 3 
TaskTypeGetReward = 4

PlatformPosTale = {} 
PlatformPosTale[1] = {};PlatformPosTale[1].x=140;PlatformPosTale[1].y=206
PlatformPosTale[2] = {};PlatformPosTale[2].x=550;PlatformPosTale[2].y=206
PlatformPosTale[3] = {};PlatformPosTale[3].x=357;PlatformPosTale[3].y=366
PlatformPosTale[4] = {};PlatformPosTale[4].x=140;PlatformPosTale[4].y=527
PlatformPosTale[5] = {};PlatformPosTale[5].x=550;PlatformPosTale[5].y=527
PlatformSize = {}
PlatformSize[TaskTypeByLock] = {};PlatformSize[TaskTypeByLock].w = 183;PlatformSize[TaskTypeByLock].h = 86;
PlatformSize[TaskTypeByBlank]={};PlatformSize[TaskTypeByBlank].w = 183;PlatformSize[TaskTypeByBlank].h = 86;
PlatformSize[TaskTypeBySend] = {};PlatformSize[TaskTypeBySend].w = 202;PlatformSize[TaskTypeBySend].h = 181;
PlatformSize[TaskTypeGetReward] = {};PlatformSize[TaskTypeGetReward].w = 202;PlatformSize[TaskTypeGetReward].h = 181;
PlatformOff = {} 
PlatformOff[TaskTypeByLock] = {};PlatformOff[TaskTypeByLock].x = -108;PlatformOff[TaskTypeByLock].y = -17;
PlatformOff[TaskTypeByBlank]={};PlatformOff[TaskTypeByBlank].x = -111;PlatformOff[TaskTypeByBlank].y = -39;
PlatformOff[TaskTypeBySend] = {};PlatformOff[TaskTypeBySend].x = -123;PlatformOff[TaskTypeBySend].y = -24;
PlatformOff[TaskTypeGetReward] = {};PlatformOff[TaskTypeGetReward].x = -123;PlatformOff[TaskTypeGetReward].y = -24;
PlatformImage = {}
PlatformImage[TaskTypeByLock] = "png/ui/windows/ActivitysWindow/HeroSend/LockPlatform.png"
PlatformImage[TaskTypeByBlank] = "png/ui/windows/ActivitysWindow/HeroSend/BlankPlatform.png"
PlatformImage[TaskTypeBySend] = "png/ui/windows/ActivitysWindow/HeroSend/SendPlatform.png"
PlatformImage[TaskTypeGetReward] = "png/ui/windows/ActivitysWindow/HeroSend/SendPlatform.png"




function ShowHeroSendPage(currentPageView) 
	--XCLOG("OK SHIW currentPageView")
    if currentPageView ~= nil then
        HeroSendBaseView = currentPageView
        HeroSendBaseView:setOnUpdate("TimerUpdate")
        InitText()
    end
    InitHeroSendView()
    GeneralsDispatchInfo()
end
taskStarTable = {}
function InitHeroSendView()
	EnemyView = MainWindow_SendHeroInfo_TaskInfo_EnemyView
	CourseInfo = MainWindow_SendHeroInfo_TaskInfo_CourseInfo
	SelectSendHero = MainWindow_SendHeroInfo_TaskInfo_SelectSendHero
	RewardView = MainWindow_SendHeroInfo_TaskInfo_RewardView
	SendHeroButton = MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHero
	SendHeroButtonLabel = MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel
	GetRewardButton = MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetReward
	GetRewardButtonLabel = MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel
	SendHeroButtonView = MainWindow_SendHeroInfo_TaskInfo_SendHeroView
	TaskDes = MainWindow_SendHeroInfo_TaskInfo_TaskDes
	ConditionInfo = MainWindow_SendHeroInfo_TaskInfo_ConditionInfo
	SendHeroTypeLabel = MainWindow_SendHeroInfo_TaskInfo_SendHeroTypeLabel
	taskStarTable[1] = MainWindow_SendHeroInfo_TaskInfo_star1
	taskStarTable[2] = MainWindow_SendHeroInfo_TaskInfo_star2
	taskStarTable[3] = MainWindow_SendHeroInfo_TaskInfo_star3
	taskStarTable[4] = MainWindow_SendHeroInfo_TaskInfo_star4
	taskStarTable[5] = MainWindow_SendHeroInfo_TaskInfo_star5
end
PlatformHeroTable = {}
SendHeroView = nil
RoleViewTable={}
RoleViewTable.Ac = {}
RoleViewTable.View = {}
SendHeroRedPoint = 0
CurrSendHeroRedPoint = 0
function CreatePlatform()
	DeleteRoles()
	local CurrTime = DataCenterGetServerTime()
	--XCLOG("OK SHOW CreatePlatform CurrTime " .. tostring(CurrTime))
	CurrSendHeroRedPoint = 0
	if SendHeroView == nil then
		SendHeroView = AddView(HeroSendBaseView, "", 0, 0, 640, 670, true, false)
	end
	for i=1,5 do
		AddHero(i)
	end
	InitTime()
	ChangeRedPointNumByViewId(ActionHintViewTable[ACTIVITYS_SEMDHERO], CurrSendHeroRedPoint)
	DockActions = DockActions - SendHeroRedPoint
	DockActions = DockActions + CurrSendHeroRedPoint
	SendHeroRedPoint = CurrSendHeroRedPoint
	--XCLOG("OK SHOW CurrSendHeroRedPoint CurrSendHeroRedPoint " .. tostring(CurrSendHeroRedPoint))
	SendActionsEvent()
end
SendHeroInfoView = nil
rewardViewTable = {}
function AddHero(Index)
	local PlatformType = GetPlatformTypeByIndex(Index)
	local x,y,w,h,src = GetPlatformInfo(Index,PlatformType)
	if PlatformHeroTable[Index] == nil then
		PlatformHeroTable[Index] = {}
		PlatformHeroTable[Index].Platform = AddImageView( SendHeroView, "Platform1", x, y, w, h, false, false, false, src)
	else
		--XCLOG("OK SHOW  AddHero(Index) 1")
		PlatformHeroTable[Index].Platform:setX(x)
		--XCLOG("OK SHOW  AddHero(Index) 2")
		PlatformHeroTable[Index].Platform:setY(y)
		PlatformHeroTable[Index].Platform:setSize(w,h)
		thisGroup:RetainDynamicImage(src)
		PlatformHeroTable[Index].Platform:setImage(src)
	end
	--XCLOG("OK SHOW  AddHero(Index)  3")
	if RoleViewTable.View[Index] == nil then
		RoleViewTable.View[Index] = AddView(SendHeroView, Index, x + 20, y-190, 200, 200, false, false)
		RoleViewTable.View[Index]:setRenderScale(1.2)
	else
		RoleViewTable.View[Index]:setX(x + 20)
		RoleViewTable.View[Index]:setY(y-190)
	end
	--XCLOG("OK SHOW  AddHero(Index)  4")
	if rewardViewTable[Index] == nil then
	 	rewardViewTable[Index] = AddView(SendHeroView, "reward", x + 120,y-30, 200, 50, false, false)
	 	rewardViewTable[Index]:setEnable(false)
	end
	--XCLOG("OK SHOW  AddHero(Index)  5")
	if PlatformType == TaskTypeGetReward then
		rewardViewTable[Index]:setHide(false)
	else
		rewardViewTable[Index]:setHide(true)
	end
	--XCLOG("OK SHOW  AddHero(Index)  6")
	local TaskStatus = ""
	local color = FONT_COLOR_TOOTH_WHITE
	if PlatformType == TaskTypeByLock then
		local OpenLevel = GetDataCenterInfoTool("travel_task", Index .. "&&level")
		TaskStatus = GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu",1,OpenLevel)
		color = FONT_COLOR_TOOTH_WHITE
	elseif #HeroSendData[Index].reciver > 0 and PlatformType == TaskTypeByBlank then
	 	TaskStatus = GetMultiLang( "ml_ActivitysWindow&&WaitHelp")
	 	color = "ff00ec7a"
	elseif PlatformType == TaskTypeByBlank then
		CurrSendHeroRedPoint = CurrSendHeroRedPoint + 1
	 	TaskStatus = GetMultiLang("ml_ActivitysWindow&&WaitHelp")
	 	color = "fffdec06" 
	elseif PlatformType == TaskTypeBySend then
		local Ac = CreateStandRoleView(RoleViewTable.View[Index],Index,HeroSendData[Index].HeroCid,90,190)
	 	RoleViewTable.Ac[Index] = Ac
	 	TaskStatus = ""
	 	color = FONT_COLOR_TOOTH_WHITE
	elseif PlatformType == TaskTypeGetReward then
		CurrSendHeroRedPoint = CurrSendHeroRedPoint + 1
	 	AddRewardsView(rewardViewTable[Index],x + 100,y+30,HeroSendData[tonumber(Index)].rewards)
	 	TaskStatus = GetMultiLang("ml_ActivitysWindow&&GetReward")
	 	color = "fffdec06"
	end
	--XCLOG("OK SHOW  AddHero(Index)  7")
	if PlatformHeroTable[Index].label == nil then
		PlatformHeroTable[Index].label = AddLabelView( SendHeroView, "info", PlatformPosTale[Index].x - 100, PlatformPosTale[Index].y, 160, 35, AlignCenter,"Default-24", 24, color, false, TaskStatus )
	else
		PlatformHeroTable[Index].label:setText(TaskStatus)
	end
	--XCLOG("OK SHOW  AddHero(Index)  8")
	local clickButton = AddButtonView( SendHeroView, tostring(Index), x, y - 40, w - 50, h , "OnSendInfo", "", 10, nil, false, "", "", "", 1 )
	clickButton:setTouchModel(0)
	clickButton:setDefaultClick(false)
end
function CreateStandRoleView(baseView,Index,Cid,x,y,StandingEnd)
    local RV = CreateRoleViewStandByOnly(baseView, RoleResIDFilter(Cid), "SendHero" .. tostring(Index), false)
    RoleStandOnXY(RV, x, y)
    ShowRoleAction(RV, kActionIDStandBy)
    PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
    return RV
end
function RoleStandOnXY(RoleInstance, X, Y)
	local standY = Y - RoleInstance.FootPosY
	RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end
function GetPlatformTypeByIndex(Index)
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	level = json4lua_decode(json)
	local CurrTime = DataCenterGetServerTime()
	if  HeroSendData[Index] == nil then
		return TaskTypeByLock
	elseif HeroSendData[Index].endTime >= CurrTime  then
		return TaskTypeBySend
	elseif HeroSendData[Index].endTime < CurrTime and HeroSendData[Index].endTime ~= 0  then
		return TaskTypeGetReward
	else
		return TaskTypeByBlank
	end
end
function GetPlatformInfo(Index,PlatformType)
	local x = PlatformPosTale[Index].x+PlatformOff[PlatformType].x
	local y = PlatformPosTale[Index].y+PlatformOff[PlatformType].y
	local w = PlatformSize[PlatformType].w
	local h = PlatformSize[PlatformType].h
	local src = PlatformImage[PlatformType]
	return x,y,w,h,src
end
--删除对手动画
function DeleteRoles()
	if RoleViewTable.Ac ~= nil and RoleViewTable.Ac ~= {} then 
		for i=1,5 do
			if RoleViewTable.Ac[i] ~= nil then
				DeleteRoleStandByOnly(RoleViewTable.View[i] , RoleViewTable.Ac[i])
			end
		end
	end
	RoleViewTable.Ac = {}
end
ScaleNum = 0.2
-- 脚下的坐标
function AddHero1pngByPoint(baseView,HeroCid,Index)
	local HeroImage = AddImageView( baseView, "Hero", 0,0 , 10, 10, false, false, false, "")
	if HeroCid == nil then
		return HeroImage
	end
	local x = PlatformPosTale[Index].x
	local y = PlatformPosTale[Index].y
	local HeroSrc =  "png/role/" .. RoleResIDFilter(HeroCid) .. "/portrait/" .. "1.png"
	thisGroup:RetainDynamicImage(HeroSrc)
	local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HeroCid))
	if profileJson ~= nil then
		ProfileData = json4lua_decode(profileJson)
		HeroImage:setX(x+ProfileData.x_offset * ScaleNum - 70)
		HeroImage:setY((y-( ProfileData.height- ProfileData.y_offset - ProfileData.downOffY) *ScaleNum ) -35)
		HeroImage:setSize(ProfileData.width*ScaleNum,ProfileData.height*ScaleNum)
		HeroImage:setImage(HeroSrc)
	end
	return HeroImage
end
--更新1.png
function UpHero1png(Index,HeroCid)
	if HeroCid == nil then
		PlatformHeroTable[Index].hero:setImage("")
		return
	end
	local x = PlatformPosTale[Index].x
	local y = PlatformPosTale[Index].y
	local HeroSrc =  "png/role/" .. RoleResIDFilter(HeroCid) .. "/portrait/" .. "1.png"
	thisGroup:RetainDynamicImage(HeroSrc)
	local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HeroCid))
	if profileJson ~= nil then
		ProfileData = json4lua_decode(profileJson)
		PlatformHeroTable[Index].hero:setX(x+ProfileData.x_offset * ScaleNum - 70)
		PlatformHeroTable[Index].hero:setY((y-( ProfileData.height- ProfileData.y_offset - ProfileData.downOffY) *ScaleNum ) -35)
		PlatformHeroTable[Index].hero:setSize(ProfileData.width*ScaleNum,ProfileData.height*ScaleNum)
		PlatformHeroTable[Index].hero:setImage(HeroSrc)
	end
end
EnemyAc = nil
SelectHeroAc = nil
SelectTaskIndex = nil
OnClickSendInfo = false
function OnSendInfo(self)
	if OnClickSendInfo == true then
		return
	end
	OnClickSendInfo = true
	local Index = self:getTag()
	SelectTaskIndex = Index
	PlatformType = GetPlatformTypeByIndex(tonumber(SelectTaskIndex))
	if PlatformType == TaskTypeByLock then
		OnClickSendInfo = false
		ShowFloatMessageGroup(GetMultiLang("ml_ActivitysWindow&&LevelLock"), 1.0)
	else
		InitGeneralsDispatchInfo()
	end
	
end
function OnshowSendInfoByIndex(Index,resId)
	--XCLOG("OK SHOW OnshowSendInfoByIndex(Index,resId) ")	
	local PlatformType = GetPlatformTypeByIndex(tonumber(Index))
	if HeroSendData[tonumber(Index)] ~= nil and #HeroSendData[tonumber(Index)].reciver > 0 and HeroSendData[tonumber(Index)].HeroCid == nil then
		SendHeroTypeLabel:setHide(false)
		SendHeroTypeLabel:setY(468)
		SendHeroTypeLabel:setColor("ff00ed70")
		SendHeroTypeLabel:setText(GetMultiLang("ml_ActivitysWindow&&WaitHelp"))

		SendHeroButton:setHide(false)
		SendHeroButtonLabel:setHide(false)
		GetRewardButton:setHide(true)
		GetRewardButtonLabel:setHide(true)
	elseif PlatformType == TaskTypeByBlank then
		SendHeroTypeLabel:setHide(false)
		SendHeroTypeLabel:setY(468)
		SendHeroTypeLabel:setColor("ff00ed70")
		SendHeroTypeLabel:setText(GetMultiLang("ml_ActivitysWindow&&ClickSendHero"))

		SendHeroButton:setHide(false)
		SendHeroButtonLabel:setHide(false)
		GetRewardButton:setHide(true)
		GetRewardButtonLabel:setHide(true)
	elseif PlatformType == TaskTypeByLock then
		ShowFloatMessageGroup(GetMultiLang("ml_ActivitysWindow&&LevelLock"), 1.0)
		return
	elseif PlatformType == TaskTypeGetReward then
		SendHeroTypeLabel:setHide(true)

		SendHeroButton:setHide(true)
		SendHeroButtonLabel:setHide(true)
		GetRewardButton:setHide(false)
		GetRewardButtonLabel:setHide(false)
	elseif PlatformType == TaskTypeBySend then
		SendHeroTypeLabel:setHide(true)
		SendHeroButton:setHide(true)
		SendHeroButtonLabel:setHide(true)
		GetRewardButton:setHide(false)
		GetRewardButtonLabel:setHide(false)

	else
		SendHeroTypeLabel:setHide(true)
		SendHeroButton:setHide(false)
		SendHeroButtonLabel:setHide(false)
		GetRewardButton:setHide(true)
		GetRewardButtonLabel:setHide(true)
	end
	if (resId ~= nil or HeroSendData[tonumber(Index)].HeroCid ~= nil) and PlatformType ~= TaskTypeBySend  then
		SendHeroButtonView:enableBrightnessDecay(1)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel:setTextColor(FONT_COLOR_WHITE)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel:setColor(FONT_COLOR_WHITE)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel:setTextColor(FONT_COLOR_WHITE)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel:setColor(FONT_COLOR_WHITE)
		SendHeroButtonView:setEnable(true)
		SendHeroTypeLabel:setHide(true)
	else
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel:setTextColor(BUTTONHIDECOLOR)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel:setColor(BUTTONHIDECOLOR)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel:setTextColor(BUTTONHIDECOLOR)
		MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel:setColor(BUTTONHIDECOLOR)
		SendHeroButtonView:enableBrightnessDecay(0.3)
		SendHeroButtonView:setEnable(false)
	end
	if HeroSendData[tonumber(Index)].helper["id"] == nil or HeroSendData[tonumber(Index)].helper == {} then
		MainWindow_SendHeroInfo_TaskInfo_HelpHero:setHide(true)
	else
		SendHeroTypeLabel:setHide(true)
		MainWindow_SendHeroInfo_TaskInfo_HelpHero:rtClear()
		MainWindow_SendHeroInfo_TaskInfo_HelpHero:rtAppendText(GetMultiLang2("ml_ActivitysWindow&&HeroForFriends",1,tostring(HeroSendData[tonumber(Index)].helper["name"])), "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
		MainWindow_SendHeroInfo_TaskInfo_HelpHero:setHide(false)
	end
	local taskId = HeroSendData[tonumber(Index)].id
	--XCLOG("OK SHOW OnshowSendInfoByIndex(Index,resId)  fuck ")	
	local taskInfo = GetDataCenterInfoTool("travel_task_base",taskId)
	--XCLOG("OK SHOW OnshowSendInfoByIndex(Index,resId)  fuck end")	
	if EnemyAc ~= nil then
		DeleteRoleStandByOnly(EnemyView , EnemyAc)
		EnemyView:deleteAllSubView()
		EnemyAc = nil
	end
	
	if SelectHeroAc ~= nil then
		DeleteRoleStandByOnly(SelectSendHero , SelectHeroAc)
		SelectSendHero:deleteAllSubView()
		SelectHeroAc = nil
	end
	if HeroSendData[tonumber(Index)].HeroCid ~= nil and (PlatformType == TaskTypeBySend or PlatformType == TaskTypeGetReward)  then
		SelectHeroAc = CreateStandRoleView(SelectSendHero,"selectHero",HeroSendData[tonumber(Index)].HeroCid,123,200)
	elseif resId ~= nil then
		SelectHeroAc = CreateStandRoleView(SelectSendHero,"selectHero",resId,123,200)
	end
	ShowTaskStar(taskInfo.Stars)
	initEnemyHero(EnemyView,"enemy",taskInfo.requireLevel,110,170,StandingEnd)
	local  TaskEndDes = GetTaskEndDes(taskInfo)
	ConditionInfo:rtClear()
	ConditionInfo:rtAppendText(TaskEndDes, "Default-24", 24, FONT_COLOR_TOOTH_WHITE)
	local des = GetTaskDes(taskInfo)
	TaskDes:rtClear()
	TaskDes:rtAppendText(des, "Default-24", 24, FONT_COLOR_WHITE)
	local SendTime = TimeToString(taskInfo.duration)
	CourseInfo:setText(tostring(SendTime))
	Showreward(HeroSendData[tonumber(Index)].rewards)
	thisGroup:RetainDynamicImage("png/ui/windows/ActivitysWindow/HeroSend/"..taskInfo.resName)
	MainWindow_SendHeroInfo_TaskInfo_Title:setImage("png/ui/windows/ActivitysWindow/HeroSend/"..taskInfo.resName)
	MainWindow_SendHeroInfo:setHide(false)
end

--初始化武将动态小人
function initEnemyHero(baseView,Index,Cid,x,y)
	--XCLOG("OK SHOW RoleResIDFilter(Cid)  " .. Cid)
    EnemyAc = CreateRoleView(baseView, RoleResIDFilter(Cid), "SendHero" .. tostring(Index), false)
    RoleStandOnXY(EnemyAc, x, y)
    ShowRoleAction(EnemyAc, kActionIDStandBy)
    PlayRoleAction(EnemyAc, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end
--站两轮 攻一轮
StandingAniPlayCount = 0
function StandingEnd()
    StandingAniPlayCount = StandingAniPlayCount + 1
    if (StandingAniPlayCount >= 2) then
        ShowRoleAction(EnemyAc, kActionIDAttack)
        PlayRoleAction(EnemyAc, kActionIDAttack, kActionPlayModeOnce, -1, -1, nil, nil, AttackEnd)
    end
end

--站两轮 攻一轮
function AttackEnd()
    StandingAniPlayCount = 0
    ShowRoleAction(EnemyAc, kActionIDStandBy)
    PlayRoleAction(EnemyAc, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end
function GetTaskDes(TaskInfo)
	local Des = ""
	if TaskInfo.generals[1] ~= nil and (TaskInfo.generals[1] == 2) then
		if TaskInfo.type == 3 then
			local IdTable = GetDataCenterInfoTool("card_cid_2_id", TaskInfo.generals[2] .. "&&cardId")
	        local Name = GetCardBaseById(IdTable[1], "name")
			local attributeDes = GetTaskEndDesByTtpe2(TaskInfo)
			Des = GetMultiLang2("ml_ActivitySendHero&&des_"..TaskInfo.activePoint,3 ,Name ,attributeDes,Name)
		else
			local IdTable = GetDataCenterInfoTool("card_cid_2_id", TaskInfo.generals[2] .. "&&cardId")
	        local Name = GetCardBaseById(IdTable[1], "name")
			Des = GetMultiLang2("ml_ActivitySendHero&&des_"..TaskInfo.activePoint,2 ,Name ,Name)
		end
		
	elseif TaskInfo.generals[1] ~= nil and (TaskInfo.generals[1] == 5) then
		if TaskInfo.type == 3 then
			local Name = GetCardBaseById(TaskInfo.generals[2],"name")
			local attributeDes = GetTaskEndDesByTtpe2(TaskInfo)
			Des = GetMultiLang2("ml_ActivitySendHero&&des_"..TaskInfo.activePoint,3 ,Name ,attributeDes,Name)
		else
			local Name = GetCardBaseById(TaskInfo.generals[2],"name")
			local star = GetCardBaseById(TaskInfo.generals[2],"starLevel")
			Des = GetMultiLang2("ml_ActivitySendHero&&des_"..TaskInfo.activePoint,3 ,Name ,star..GetMultiLang("ml_ActivitysWindow&&star"),Name)
		end
	else
		Des = GetMultiLang("ml_ActivitySendHero&&des_"..TaskInfo.activePoint)
	end
	--XCLOG("OK SHOW GetTaskDes(TaskInfo) " .. json4lua_encode(TaskInfo))
	return Des
end
function ShowTaskStar(StarLebel)
	for i=1,5 do
		if i > StarLebel then
			taskStarTable[i]:setHide(true)
		else
			taskStarTable[i]:setHide(false)	
		end
	end
end
function Showreward(rewardData)
	local k = 0
	if rewardData == nil  then
		return
	end
	for key,v in pairs(rewardData) do
		local x = 72
		if k~=0 then
			RewardView:setX(370-x/2)
		end
		--XCLOG("OK SHOW ShowrewardShowrewardShowreward")
		local ItemInfo = GetDataCenterInfoTool("item_base",key)
		AddImageView(RewardView, "itembg", x*k, 0, 72, 72, false, false, false,"png/ui/frames/item_bg.png") 
		AddImageView(RewardView, "item", x*k, 0, 72, 72, false, false, false,ITEM_TYPE_TO_RES_PATH[ItemInfo.type] .. ItemInfo.icon)
		AddLabelView(RewardView, "number", 72*k, 50, 72, 22, AlignRight, "Default-22", 22, FONT_COLOR_WHITE, false, ""..v)
		AddButtonView(RewardView, ""..ItemInfo.id, x*k, 0, 72, 72, "ShowItemInfo",  nil, nil, nil, false, "", "", "",1)
		k=k+1
	end
end
function AddRewardsView(baseview,x,y,rewardData)
	baseview:deleteAllSubView()
	
	local k = 0
	local width = 53
	local high = 53
	local offx = 4
	if rewardData == nil then
		return
	end
	local currX = 0
	for key,v in pairs(rewardData) do
		if k~=0 then
			local baseviewOffX = x-width - offx /2
			baseview:setX(baseviewOffX)
			-- Bg:setX(baseviewOffX/2-width/2)
		end
		local ItemInfo = GetDataCenterInfoTool("item_base",key)
		AddImageView(baseview, "bg", currX-14, high-10, 81, 21, false, false, false,"png/ui/windows/ActivitysWindow/HeroSend/shadow.png") 
		AddImageView(baseview, "itembg", currX, 0, width, high, false, false, false,"png/ui/windows/BagWindow/Item_bg.png") 
		AddImageView(baseview, "item", currX, 0, width, high, false, false, false,ITEM_TYPE_TO_RES_PATH[ItemInfo.type] .. ItemInfo.icon)

		-- AddLabelView(rewardView, "number", currX, 30, width, 22, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, ""..v)
		k=k+1
		currX = currX + width + offx
	end

end
function HideSendHeroInfo()
	MainWindow_SendHeroInfo:setHide(true)
end
--获取数据 - 获取派遣详情
function GeneralsDispatchInfo()
	--XCLOG( "Enter ConfigActivityData")
	if HeroSendData == nil then
		local activityJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity")
	    if activityJson ~= nil then
	        ActivityData    = json4lua_decode(activityJson)
	    end
		--XCLOG("OK SHOW GeneralsDispatchInfo " .. json4lua_encode(ActivityData.data.generals_dispatch))
		InitSendData(ActivityData.data.generals_dispatch)
	-- elseif  then
	-- 	--todo
	else
		InitGeneralsDispatchInfo()
		return
	end
    
	CreatePlatform()
	DataCenterSetCustomData("Activity_Send_Heros_Data", json4lua_encode(ActivityData.data.generals_dispatch))
end
function InitGeneralsDispatchInfo()
	local requestData = {}
    requestData[1] = "Activity.generalsDispatchInfo"
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("GeneralsDispatchGet For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "InitGeneralsDispatchInfoCallBack", 1)
end
function InitGeneralsDispatchInfoCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
    	--XCLOG("InitGeneralsDispatchInfoCallBack For Send : " .. str)
    	local sendData = json4lua_decode(str)
    	InitSendData(sendData.generals_dispatch)
    	DataCenterSetCustomData("Activity_Send_Heros_Data", json4lua_encode(sendData.generals_dispatch))
    	if OnClickSendInfo == true then
    		OnClickSendInfo = false
    		OnshowSendInfoByIndex(SelectTaskIndex)
    	end
    	CreatePlatform()
    elseif ec == 43 then
        ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end

--获取可以派遣的武将
function GeneralsDispatchGet()
	if HeroSendData[tonumber(SelectTaskIndex)].HeroCid ~= nil then
	 	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&HaveSendHero"), nil, nil, nil, nil, false)
	 	return
	end 
	local taskId = HeroSendData[tonumber(SelectTaskIndex)].id
    local requestData = {}
    requestData[1] = "Activity.generalsDispatchGet"
    requestData[2] = {taskId}
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("GeneralsDispatchGet For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GeneralsDispatchGetCallBack", 1)
end

function GeneralsDispatchGetCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
        --XCLOG("OK SHOW GeneralsDispatchGetCallBack " .. tostring(str))
        local HelpData = json4lua_decode(str)
        HelpData.id = SelectTaskIndex
        --XCLOG("OK SHOW GeneralsDispatchGetCallBack" .. tostring(json4lua_encode(HeroSendData)))
        HelpData.createTime = HeroSendData[tonumber(SelectTaskIndex)].createTime
        HelpData.taskId = HeroSendData[tonumber(SelectTaskIndex)].id
        DataCenterSetCustomData("Activity_Send_Heros", json4lua_encode(HelpData))
        local ShowCard = false
        if next(HelpData.my) ~= nil then
        	OpenAllHeroWindow()
        else
        	OpenHelpWindow()
        end
        
    elseif ec == 43 then
        ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--派遣武将 武将
function GeneralsDispatchStart()
	MainWindow:setEnable(false)
	if HeroSendData[tonumber(SelectTaskIndex)].HeroCid ~= nil then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&HaveSendHero"), nil, nil, nil, nil, false)
		return
	elseif SelectSendCardId == nil then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&SelectSendHero"), nil, nil, nil, nil, false)
		return
	end
	local taskId = HeroSendData[tonumber(SelectTaskIndex)].id
    local requestData = {}
    requestData[1] = "Activity.generalsDispatchStart"
    requestData[2] = {SelectTaskIndex,taskId,SelectSendCardId}
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GeneralsDispatchStartCallBack", 1)
end

function GeneralsDispatchStartCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
        --XCLOG("OK SHOW GeneralsDispatchStartCallBack " .. tostring(str))
        local CallData = json4lua_decode(str)
        HeroSendData[tonumber(SelectTaskIndex)] = CallData.task
        HeroSendData[tonumber(SelectTaskIndex)].HeroCid = GetDataCenterInfoTool("card_base", CallData.task.card .. "&&resID2")
        CreatePlatform()
        HideSendHeroInfo()
        SelectSendCardId = nil
    elseif ec == 43 then
        ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
--领取奖励
function DrawGeneralsDispatchReward()
	MainWindow:setEnable(false)
	local taskId = HeroSendData[tonumber(SelectTaskIndex)].id
    local requestData = {}
    requestData[1] = "Activity.drawGeneralsDispatchReward"
    requestData[2] = {SelectTaskIndex,taskId}
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "DrawGeneralsDispatchRewardCallBack", 1)
end

function DrawGeneralsDispatchRewardCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
        --XCLOG("OK SHOW GeneralsDispatchStartCallBack " .. tostring(str))
        local rewardsStr = GetRewardsString(str)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8(rewardsStr)
        local bis = OutputStreamToInputStream(bos)
        sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        local CallData = json4lua_decode(str)
        HeroSendData[tonumber(SelectTaskIndex)] = CallData.data
        CreatePlatform()
        HideSendHeroInfo()
    elseif ec == 43 then
        ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
HeroSendData = nil
--数据转换
function InitSendData(DataTable)
	--XCLOG("OK IN InitSendData(DataTable) ")
	HeroSendData = {}
	if DataTable == nil or DataTable.task == nil then
		return
	end
    --XCLOG("OK IN InitSendData(DataTable) 1")
	for k,v in pairs(DataTable.task) do
        local keyLen = string.len(tostring(k))
        if keyLen > 0 then
            --XCLOG("OK IN InitSendData(DataTable) 2 k:" .. tostring(k))
            HeroSendData[tonumber(k)]={}
            HeroSendData[tonumber(k)] = v
            --XCLOG("OK IN InitSendData(DataTable) 3 k:" .. tostring(k))
            if v.card ~= nil and v.card ~= 0 then
                --XCLOG("OK IN InitSendData(DataTable) 4 k:" .. tostring(v.card))
                HeroSendData[tonumber(k)].HeroCid = GetDataCenterInfoTool("card_base", v.card .. "&&resID2")
                --XCLOG("OK IN InitSendData(DataTable) 5 k:" .. tostring(v.card))
                setupLocalNotification(GetMultiLang("ml_ActivitysWindow&&SendHeroEnd"), "", (v.endTime) * 1000)
                --XCLOG("OK IN InitSendData(DataTable) 6 k:" .. tostring(v.card))
            end
        end
	end
	--XCLOG("OK IN InitSendData(DataTable) end")
end
CurrTime = nil
EnergyDataTimer = nil
function InitTime()
	CurrTime = DataCenterGetServerTime()
	CurrTime = math.floor(CurrTime)
	if EnergyDataTimer == nil then
		EnergyDataTimer = RegistTimerEvent(1, UpdataTime, nil)
		EnableTimer(EnergyDataTimer)
	end
end
--刷新倒计时
function UpdataTime()
	CurrTime = CurrTime + 1
	for i,v in ipairs(HeroSendData) do
		if v.endTime > CurrTime then
			local ti = TimeToString(v.endTime - CurrTime)
			PlatformHeroTable[i].label:setText(tostring(ti))
			PlatformHeroTable[i].label:setColor(FONT_COLOR_WHITE)
		elseif v.endTime ~= 0 then
			PlatformHeroTable[i].label:setText(GetMultiLang("ml_ActivitysWindow&&GetReward"))
			PlatformHeroTable[i].label:setColor("fffdec06")
		elseif #v.reciver > 0 then
			PlatformHeroTable[i].label:setText(GetMultiLang("ml_ActivitysWindow&&WaitHelp"))
			PlatformHeroTable[i].label:setColor("ff00ec7a")
		else
			PlatformHeroTable[i].label:setText(GetMultiLang("ml_ActivitysWindow&&ClickSendHero"))
			PlatformHeroTable[i].label:setColor("fffdec06")
		end
	end
end
function TimeToString(time)
	if time/3600 >= 1 then
		local hour = math.floor(time/3600)
		local min = math.floor(time/60)%60
		local sec = time%60
		if hour<10 then
			hour = "0"..hour
		end
		if min < 10 then
			min = "0"..min
		end
		if sec < 10 then
			sec = "0"..sec
		end
		return hour..":"..min..":"..sec
	else
		local min = math.floor(time/60)%60
		local sec = time%60
		if min<10 then
			min = "0"..min
		end
		if sec < 10 then
			sec = "0"..sec
		end
		return min..":"..sec
	end
end
--点击事件
function OpenAllHeroWindow()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ActivitysWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllHerosWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
function OpenHelpWindow()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SendHeroHelpFriends" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
SelectSendCardId = nil
function onShowSelectHeroCallBackInfo(HeroId)
	--XCLOG(" onShowSelectHeroCallBackInfo" .. tostring(HeroId))
	SelectSendCardId = tonumber(HeroId)
	local cardId = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroId .. "&&cardId")
	cardId = json4lua_decode(cardId)
	-- SelectSendCardId = cardId
	--XCLOG(" onShowSelectHeroCallBackInfo " .. tostring(cardId))
	local resId = GetDataCenterInfoTool("card_base", cardId .. "&&resID2")
	OnshowSendInfoByIndex(SelectTaskIndex,resId)
end

function GetCardBaseById(id, property)
    --XCLOG("OK SHOW id" .. id )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

--转化奖励数据格式
function GetRewardsString(str)
	--XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable.rewards) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end




function GetTaskEndDes(TaskInfo)
	local des = ""
	if TaskInfo.type == 1 then
		--XCLOG("OK SHOW GetTaskEndDesByTtpe1 " .. json4lua_encode(TaskInfo))

		des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo1",1,GetTaskEndDesByTtpe1(TaskInfo))
	elseif TaskInfo.type == 2 then
		des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo2",1,GetTaskEndDesByTtpe2(TaskInfo))
	elseif TaskInfo.type == 3 then
		-- des = "派遣"..GetTaskEndDesByTtpe2(TaskInfo)..GetTaskEndDesByTtpe1(TaskInfo)
		--XCLOG("OK SHOW SendHeroInfo3 " .. json4lua_encode(TaskInfo))
		des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo3",2,GetTaskEndDesByTtpe2(TaskInfo),GetTaskEndDesByTtpe1(TaskInfo))
	end
	return des
end
function GetTaskEndDesByTtpe1(TaskInfo)
	if TaskInfo.generals[1] == 1 then
		return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroTeam[TaskInfo.generals[2]])
	elseif TaskInfo.generals[1] == 2 then
		local IdTable = GetDataCenterInfoTool("card_cid_2_id", TaskInfo.generals[2] .. "&&cardId")
        return GetCardBaseById(IdTable[1], "name")
	elseif TaskInfo.generals[1] == 3 then
		return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroType[TaskInfo.generals[2]])
	elseif TaskInfo.generals[1] == 4 then
		--XCLOG("OK SHOW SendHeroInfo3 " .. json4lua_encode(TaskInfo))
		return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroSkillType[TaskInfo.generals[2]])
	elseif TaskInfo.generals[1] == 5 then
		return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo5",2,GetCardBaseById(TaskInfo.generals[2], "starLevel"),GetCardBaseById(TaskInfo.generals[2], "name"))
	end
	return "" 
end

function GetTaskEndDesByTtpe2(TaskInfo)
	if TaskInfo.attribute[1] == 1 then
		return GetMultiLang2("ml_ActivitysWindow&&LevelLock2",1,TaskInfo.attribute[2])
	elseif TaskInfo.attribute[1] == 2 then
		return GetMultiLang2("ml_ActivitysWindow&&LevelLock3",1,TaskInfo.attribute[2])
	elseif TaskInfo.attribute[1] == 3 then
		return GetMultiLang2("ml_ActivitysWindow&&LevelLock4",1,TaskInfo.attribute[2])
	end
	return ""
end
function RefreshDockHeroSendRed()
	if HeroSendFunctionEnable() == false then
		return
	end

	SendHeroRedPoint = 0
	if HeroSendData == nil then
		local activityJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity")
	    if activityJson ~= nil then
	        ActivityData    = json4lua_decode(activityJson)
	        --XCLOG("activityJson: " .. activityJson)
	    end
	    InitSendData(ActivityData.data.generals_dispatch)
	end
    for i=1,5 do
    	local SendType = GetPlatformTypeByIndex(i)
    	if (SendType == TaskTypeByBlank and #HeroSendData[i].reciver == 0)or SendType == TaskTypeGetReward then
    		SendHeroRedPoint = SendHeroRedPoint + 1
    	end
    end

    DockActions = DockActions + SendHeroRedPoint
    --XCLOG("refresh Dock Red Point RefreshDockHeroSendRed //// " .. DockActions)
end
function ShowItemInfo( self )
	local itemId = self:getTag()
	--XCLOG("itemId.."..itemId)
   	local iconURL = GetItemImageByID(itemId)
	--XCLOG("iconURL.."..iconURL)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	--XCLOG("name.."..name)
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	--XCLOG("des.."..des)
	ShowToolTip( MainWindow, self, iconURL, name, des,nil,nil,nil,itemId)
end
HeroTeam = {}
HeroType = {}
HeroSkillType = {}
function InitText()
	HeroSkillType[1] = GetMultiLang("ml_ActivitysWindow&&ShouLunBiSha")
	HeroSkillType[2] = GetMultiLang("ml_ActivitysWindow&&CiLunBiSha")
	HeroSkillType[3] = GetMultiLang("ml_ActivitysWindow&&WuXianBiSha")
	HeroType[1] = GetMultiLang("ml_ActivitysWindow&&FangYuXing")
	HeroType[2] = GetMultiLang("ml_ActivitysWindow&&GongJiXing")
	HeroType[3] = GetMultiLang("ml_ActivitysWindow&&FuZhuXing")
	HeroType[4] = GetMultiLang("ml_ActivitysWindow&&ZhiLiaoXing")
	HeroType[5] = GetMultiLang("ml_ActivitysWindow&&BiShaXing")
	
	HeroTeam[1] = GetMultiLang("ml_ActivitysWindow&&fire")
	HeroTeam[2] = GetMultiLang("ml_ActivitysWindow&&water")
	HeroTeam[3] = GetMultiLang("ml_ActivitysWindow&&mine")
	HeroTeam[4] = GetMultiLang("ml_ActivitysWindow&&Light")
	HeroTeam[5] = GetMultiLang("ml_ActivitysWindow&&dark")
	MainWindow_SendHeroInfo_TaskInfo_TaskLevel:setText(GetMultiLang("ml_ActivitysWindow&&TaskDiff"))
	MainWindow_SendHeroInfo_TaskInfo_Condition:setText(GetMultiLang("ml_ActivitysWindow&&CompleteTerm"))
	MainWindow_SendHeroInfo_TaskInfo_Course:setText(GetMultiLang("ml_ActivitysWindow&&SendTime"))
	MainWindow_SendHeroInfo_TaskInfo_Reward:setText(GetMultiLang("ml_ActivitysWindow&&CompleteReward"))
	MainWindow_SendHeroInfo_TaskInfo_SendHeroView_SendHeroLabel:setText(GetMultiLang("ml_ActivitysWindow&&SendHero"))
	MainWindow_SendHeroInfo_TaskInfo_SendHeroView_GetRewardLabel:setText(GetMultiLang("ml_ActivitysWindow&&HaveReward"))
end

function SenDHelpToWord()
	local DataTable = {}
	DataTable[1] = "Chat.chatZone"
	DataTable[2] = {CurrentChattingDesc , SendWorlcCost}
	local paraTableJsonStr = json4lua_encode( DataTable )
	local str = 1
	--XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "WorldChattingCallBack", 1)
end
function WorldChattingCallBack(event , is)
	local ec = is:readInt()
    local ud = is:readInt()
    --XCLOG("is-ec:"..tostring(ec))
    if ec == 0 then
	    -- local bos = ByteArrayOutputStream()
	    -- bos:writeUTF8("")
	    -- local bis = OutputStreamToInputStream(bos)
	    -- sendEvent( EVENT_BACKENDCOMM_GOT_NEW_EQUIP2, bis, "ChatingRoomWindow")
    else
    	ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
    end
end
