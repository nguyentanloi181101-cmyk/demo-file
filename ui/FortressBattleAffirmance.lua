-- ************************************************************************************************************************************
-- Fortress My Mines
-- ************************************************************************************************************************************



local BgImageUrlStartPart		= "png/ui/frames/"
local BgImageUrlEndPart 		= "_bg.png"
local MaskImageUrlStartPart 	= "png/ui/frames/"
local MaskImageUrlEndPart		= "_frame.png"



-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

local currentTeam = {}

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- MainWindow_RightPart_

local XShift = 640
local VEnemyTeamInfoViews = {}
local enemyTeamInfoViewsX = {}
local enemyTeamInfoViewsY = 0

local VOurTeamInfoViews = {}
local ourTeamInfoViewsX = {}
local ourTeamInfoViewsY = 0


local LRivalName = nil
local LResourceOutputSpeed = nil
local LResourceOutputCurrent = nil


function InitBattleAffirmanceView()
	VEnemyTeamInfoViews[1] = {}
    VEnemyTeamInfoViews[2] = {}
    VEnemyTeamInfoViews[3] = {}
    VEnemyTeamInfoViews[4] = {}
    VEnemyTeamInfoViews[5] = {}
    VEnemyTeamInfoViews[6] = {}

    VEnemyTeamInfoViews[1].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_1
	VEnemyTeamInfoViews[1].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_1_Bg
	VEnemyTeamInfoViews[1].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_1_Bg1
	VEnemyTeamInfoViews[1].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_1_Card
	VEnemyTeamInfoViews[1].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_1_Frame
	VEnemyTeamInfoViews[1].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_1_Element
	VEnemyTeamInfoViews[1].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_1_KungFu
	VEnemyTeamInfoViews[1].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_1_Level
	VEnemyTeamInfoViews[1].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_1_LeaderMark
	VEnemyTeamInfoViews[1].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_1_1
	VEnemyTeamInfoViews[1].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_1, 0, 5, 105, 105, 2)
	VEnemyTeamInfoViews[2].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_2
	VEnemyTeamInfoViews[2].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_2_Bg
	VEnemyTeamInfoViews[2].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_2_Bg1
	VEnemyTeamInfoViews[2].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_2_Card
	VEnemyTeamInfoViews[2].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_2_Frame
	VEnemyTeamInfoViews[2].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_2_Element
	VEnemyTeamInfoViews[2].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_2_KungFu
	VEnemyTeamInfoViews[2].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_2_Level
	VEnemyTeamInfoViews[2].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_2_LeaderMark
	VEnemyTeamInfoViews[2].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_2_2
	VEnemyTeamInfoViews[2].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_2, 0, 5, 105, 105, 2)
	VEnemyTeamInfoViews[3].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_3
	VEnemyTeamInfoViews[3].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_3_Bg
	VEnemyTeamInfoViews[3].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_3_Bg1
	VEnemyTeamInfoViews[3].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_3_Card
	VEnemyTeamInfoViews[3].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_3_Frame
	VEnemyTeamInfoViews[3].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_3_Element
	VEnemyTeamInfoViews[3].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_3_KungFu
	VEnemyTeamInfoViews[3].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_3_Level
	VEnemyTeamInfoViews[3].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_3_LeaderMark
	VEnemyTeamInfoViews[3].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_3_3
	VEnemyTeamInfoViews[3].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_3, 0, 5, 105, 105, 2)
	VEnemyTeamInfoViews[4].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_4
	VEnemyTeamInfoViews[4].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_4_Bg
	VEnemyTeamInfoViews[4].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_4_Bg1
	VEnemyTeamInfoViews[4].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_4_Card
	VEnemyTeamInfoViews[4].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_4_Frame
	VEnemyTeamInfoViews[4].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_4_Element
	VEnemyTeamInfoViews[4].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_4_KungFu
	VEnemyTeamInfoViews[4].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_4_Level
	VEnemyTeamInfoViews[4].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_4_LeaderMark
	VEnemyTeamInfoViews[4].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_4_4
	VEnemyTeamInfoViews[4].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_4, 0, 5, 105, 105, 2)	
	VEnemyTeamInfoViews[5].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_5
	VEnemyTeamInfoViews[5].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_5_Bg
	VEnemyTeamInfoViews[5].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_5_Bg1
	VEnemyTeamInfoViews[5].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_5_Card
	VEnemyTeamInfoViews[5].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_5_Frame
	VEnemyTeamInfoViews[5].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_5_Element
	VEnemyTeamInfoViews[5].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_5_KungFu
	VEnemyTeamInfoViews[5].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_5_Level
	VEnemyTeamInfoViews[5].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_5_LeaderMark
	VEnemyTeamInfoViews[5].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_5_5
	VEnemyTeamInfoViews[5].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_5, 0, 5, 105, 105, 2)
	VEnemyTeamInfoViews[6].BaseView  = MainWindow_RightPart_Affirmance_EnemyTeam_6
	VEnemyTeamInfoViews[6].Bg 		= MainWindow_RightPart_Affirmance_EnemyTeam_6_Bg
	VEnemyTeamInfoViews[6].Bg1 		= MainWindow_RightPart_Affirmance_EnemyTeam_6_Bg1
	VEnemyTeamInfoViews[6].Card 		= MainWindow_RightPart_Affirmance_EnemyTeam_6_Card
	VEnemyTeamInfoViews[6].Frame 	= MainWindow_RightPart_Affirmance_EnemyTeam_6_Frame
	VEnemyTeamInfoViews[6].Element 	= MainWindow_RightPart_Affirmance_EnemyTeam_6_Element
	VEnemyTeamInfoViews[6].KungFu 	= MainWindow_RightPart_Affirmance_EnemyTeam_6_KungFu
	VEnemyTeamInfoViews[6].Level 	= MainWindow_RightPart_Affirmance_EnemyTeam_6_Level
	VEnemyTeamInfoViews[6].LeaderMark= MainWindow_RightPart_Affirmance_EnemyTeam_6_LeaderMark
	VEnemyTeamInfoViews[6].Btn		= MainWindow_RightPart_Affirmance_EnemyTeam_6_6
	VEnemyTeamInfoViews[6].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_EnemyTeam_6, 0, 5, 105, 105, 2)
	

	enemyTeamInfoViewsX[1] = VEnemyTeamInfoViews[1].BaseView:getX()
    enemyTeamInfoViewsX[2] = VEnemyTeamInfoViews[2].BaseView:getX()
    enemyTeamInfoViewsX[3] = VEnemyTeamInfoViews[3].BaseView:getX()
    enemyTeamInfoViewsX[4] = VEnemyTeamInfoViews[4].BaseView:getX()
    enemyTeamInfoViewsX[5] = VEnemyTeamInfoViews[5].BaseView:getX()
    enemyTeamInfoViewsX[6] = VEnemyTeamInfoViews[6].BaseView:getX()
	enemyTeamInfoViewsY = VEnemyTeamInfoViews[1].BaseView:getY()

    VOurTeamInfoViews[1] = {}
    VOurTeamInfoViews[2] = {}
    VOurTeamInfoViews[3] = {}
    VOurTeamInfoViews[4] = {}
    VOurTeamInfoViews[5] = {}
	VOurTeamInfoViews[6] = {}
	
	VOurTeamInfoViews[1].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_1
	VOurTeamInfoViews[1].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_1_Bg
	VOurTeamInfoViews[1].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_1_Bg1
	VOurTeamInfoViews[1].Card 		= MainWindow_RightPart_Affirmance_OurTeam_1_Card
	VOurTeamInfoViews[1].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_1_Frame
	VOurTeamInfoViews[1].Element 	= MainWindow_RightPart_Affirmance_OurTeam_1_Element
	VOurTeamInfoViews[1].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_1_KungFu
	VOurTeamInfoViews[1].Level 	= MainWindow_RightPart_Affirmance_OurTeam_1_Level
	VOurTeamInfoViews[1].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_1_LeaderMark
	VOurTeamInfoViews[1].Btn		= MainWindow_RightPart_Affirmance_OurTeam_1_1
	VOurTeamInfoViews[1].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_1, 0, 5, 105, 105, 2)
	VOurTeamInfoViews[2].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_2
	VOurTeamInfoViews[2].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_2_Bg
	VOurTeamInfoViews[2].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_2_Bg1
	VOurTeamInfoViews[2].Card 		= MainWindow_RightPart_Affirmance_OurTeam_2_Card
	VOurTeamInfoViews[2].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_2_Frame
	VOurTeamInfoViews[2].Element 	= MainWindow_RightPart_Affirmance_OurTeam_2_Element
	VOurTeamInfoViews[2].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_2_KungFu
	VOurTeamInfoViews[2].Level 	= MainWindow_RightPart_Affirmance_OurTeam_2_Level
	VOurTeamInfoViews[2].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_2_LeaderMark
	VOurTeamInfoViews[2].Btn		= MainWindow_RightPart_Affirmance_OurTeam_2_2
	VOurTeamInfoViews[2].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_2, 0, 5, 105, 105, 2)
	VOurTeamInfoViews[3].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_3
	VOurTeamInfoViews[3].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_3_Bg
	VOurTeamInfoViews[3].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_3_Bg1
	VOurTeamInfoViews[3].Card 		= MainWindow_RightPart_Affirmance_OurTeam_3_Card
	VOurTeamInfoViews[3].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_3_Frame
	VOurTeamInfoViews[3].Element 	= MainWindow_RightPart_Affirmance_OurTeam_3_Element
	VOurTeamInfoViews[3].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_3_KungFu
	VOurTeamInfoViews[3].Level 	= MainWindow_RightPart_Affirmance_OurTeam_3_Level
	VOurTeamInfoViews[3].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_3_LeaderMark
	VOurTeamInfoViews[3].Btn		= MainWindow_RightPart_Affirmance_OurTeam_3_3
	VOurTeamInfoViews[3].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_3, 0, 5, 105, 105, 2)
	VOurTeamInfoViews[4].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_4
	VOurTeamInfoViews[4].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_4_Bg
	VOurTeamInfoViews[4].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_4_Bg1
	VOurTeamInfoViews[4].Card 		= MainWindow_RightPart_Affirmance_OurTeam_4_Card
	VOurTeamInfoViews[4].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_4_Frame
	VOurTeamInfoViews[4].Element 	= MainWindow_RightPart_Affirmance_OurTeam_4_Element
	VOurTeamInfoViews[4].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_4_KungFu
	VOurTeamInfoViews[4].Level 	= MainWindow_RightPart_Affirmance_OurTeam_4_Level
	VOurTeamInfoViews[4].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_4_LeaderMark
	VOurTeamInfoViews[4].Btn		= MainWindow_RightPart_Affirmance_OurTeam_4_4
	VOurTeamInfoViews[4].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_4, 0, 5, 105, 105, 2)	
	VOurTeamInfoViews[5].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_5
	VOurTeamInfoViews[5].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_5_Bg
	VOurTeamInfoViews[5].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_5_Bg1
	VOurTeamInfoViews[5].Card 		= MainWindow_RightPart_Affirmance_OurTeam_5_Card
	VOurTeamInfoViews[5].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_5_Frame
	VOurTeamInfoViews[5].Element 	= MainWindow_RightPart_Affirmance_OurTeam_5_Element
	VOurTeamInfoViews[5].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_5_KungFu
	VOurTeamInfoViews[5].Level 	= MainWindow_RightPart_Affirmance_OurTeam_5_Level
	VOurTeamInfoViews[5].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_5_LeaderMark
	VOurTeamInfoViews[5].Btn		= MainWindow_RightPart_Affirmance_OurTeam_5_5
	VOurTeamInfoViews[5].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_5, 0, 5, 105, 105, 2)
	VOurTeamInfoViews[6].BaseView  = MainWindow_RightPart_Affirmance_OurTeam_6
	VOurTeamInfoViews[6].Bg 		= MainWindow_RightPart_Affirmance_OurTeam_6_Bg
	VOurTeamInfoViews[6].Bg1 		= MainWindow_RightPart_Affirmance_OurTeam_6_Bg1
	VOurTeamInfoViews[6].Card 		= MainWindow_RightPart_Affirmance_OurTeam_6_Card
	VOurTeamInfoViews[6].Frame 	= MainWindow_RightPart_Affirmance_OurTeam_6_Frame
	VOurTeamInfoViews[6].Element 	= MainWindow_RightPart_Affirmance_OurTeam_6_Element
	VOurTeamInfoViews[6].KungFu 	= MainWindow_RightPart_Affirmance_OurTeam_6_KungFu
	VOurTeamInfoViews[6].Level 	= MainWindow_RightPart_Affirmance_OurTeam_6_Level
	VOurTeamInfoViews[6].LeaderMark= MainWindow_RightPart_Affirmance_OurTeam_6_LeaderMark
	VOurTeamInfoViews[6].Btn		= MainWindow_RightPart_Affirmance_OurTeam_6_6
	VOurTeamInfoViews[6].Stars		= AddStarIndicator(MainWindow_RightPart_Affirmance_OurTeam_6, 0, 5, 105, 105, 2)
	
	ourTeamInfoViewsX[1] = VOurTeamInfoViews[1].BaseView:getX()
    ourTeamInfoViewsX[2] = VOurTeamInfoViews[2].BaseView:getX()
    ourTeamInfoViewsX[3] = VOurTeamInfoViews[3].BaseView:getX()
    ourTeamInfoViewsX[4] = VOurTeamInfoViews[4].BaseView:getX()
    ourTeamInfoViewsX[5] = VOurTeamInfoViews[5].BaseView:getX()
    ourTeamInfoViewsX[6] = VOurTeamInfoViews[6].BaseView:getX()
	ourTeamInfoViewsY = VOurTeamInfoViews[1].BaseView:getY()
    
    LRivalName = MainWindow_RightPart_Affirmance_RivalName
    LResourceOutputSpeed = MainWindow_RightPart_Affirmance_OutputSpeed
	LResourceOutputCurrent = MainWindow_RightPart_Affirmance_OutputNow
	
	ResetAllHeroSlots()
	HideHeroSlots()

	for i = 1, 5 do
		currentTeam[i] = 0
	end
end

function InitBattleAffirmanceImgResource()
    -- thisGroup:RetainImage(freeButtonImage[1])
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function ShowBattleAffirmance()
	FillRivalInfo()
	FillEnemySlots()
    VBattleAffirmance:setHide(false)
	ShowMask()
	ShowHeroSlots()
end

function HideBattleAffirmance()
    VBattleAffirmance:setHide(true)
	HideMask()
	HideHeroSlots()
end

function RefreshCurrentMineOutputMineralsCount()
	if VBattleAffirmance:isHide() == true or currentSelectedMineData.startTime == 0 or currentSelectedMineData.startTime == "0" then
        return
    end
    local currentPoint = math.floor((serverTime - tonumber(currentSelectedMineData.startTime)) * currentSelectedMineData.outputPointPerSecond)
    AnimateAffirmanceCurrentMineralsOutput(currentPoint - currentSelectedMineData.outputPointPerSecond, currentPoint, 0)
end

function AnimateAffirmanceCurrentMineralsOutput(currentValue, targetValue, index)
    if currentValue == targetValue then
        return
    end
    MainWindow:setValueTrans(currentValue, targetValue, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.33, 0, "", "OnAnimatingAffirmanceCurrentMineralsOutput", "", 0)    
end
function OnAnimatingAffirmanceCurrentMineralsOutput(ft, c, ud)
    LResourceOutputCurrent:setText(tostring(math.floor(c)))
end

function FillRivalInfo()
	local mineConfig = staticConfig.mineConfig[currentSelectedMineData.id]
	local levelConfig = staticConfig.levelConfig[tostring(mineConfig.levelId)]
	LResourceOutputSpeed:setText(tostring(math.floor(levelConfig.outputPoint*3600)) .. " /" .. langText.main.hour)
	currentSelectedMineData.outputPointPerSecond = levelConfig.outputPoint

	if currentSelectedMineData.ownerId == "0" or currentSelectedMineData.ownerId == 0 then
		LRivalName:setText(langText.main.vacant)		
		LResourceOutputCurrent:setText("0")
	else
		LRivalName:setText(tostring(currentSelectedMineData.customName))
		local currentPoint = math.floor((serverTime - tonumber(currentSelectedMineData.startTime)) * currentSelectedMineData.outputPointPerSecond)
		LResourceOutputCurrent:setText(tostring(currentPoint))
	end	
end

function OnClickCloseAffirmance()
    HideBattleAffirmance()
end

function FillSlots()
	FillOurTeamPetSlot()
end

function ShowHeroSlots()
	for i = 1, 5 do
		ResetSlot(VOurTeamInfoViews[i])
		currentTeam[i] = 0
	end
	FillSlots()

	local delay = 0
	local enemyMemberNum = 5
	if VEnemyTeamInfoViews[6].BaseView:isHide() == false then
		enemyMemberNum = enemyMemberNum + 1
	end
	local ourMemberNum = 5
	if VOurTeamInfoViews[6].BaseView:isHide() == false then
		ourMemberNum = ourMemberNum + 1
	end

	local X = (640 - (105 * enemyMemberNum)) / 2
	for i = 1, enemyMemberNum do
		VEnemyTeamInfoViews[i].BaseView:setPositionTrans(enemyTeamInfoViewsX[i] + XShift, enemyTeamInfoViewsY, X, enemyTeamInfoViewsY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.3, delay, "", "", "", 0)
		delay = delay + 0.06
		X = X + 105
	end
	delay = 0.06
	X = (640 - (105 * ourMemberNum)) / 2
	for i = 1, ourMemberNum do
		VOurTeamInfoViews[i].BaseView:setPositionTrans(ourTeamInfoViewsX[i] + XShift, ourTeamInfoViewsY, X, ourTeamInfoViewsY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.3, delay, "", "", "", 0)
		delay = delay + 0.06
		X = X + 105
	end
end

function HideHeroSlots()
	for i = 1, 6 do
		VEnemyTeamInfoViews[i].BaseView:setX(enemyTeamInfoViewsX[i] + XShift)
		VOurTeamInfoViews[i].BaseView:setX(ourTeamInfoViewsX[i] + XShift)
	end
end

function ResetAllHeroSlots()
	for i = 1, 6 do
		ResetSlot(VEnemyTeamInfoViews[i])
		ResetSlot(VOurTeamInfoViews[i])
	end
	VEnemyTeamInfoViews[6].BaseView:setHide(true)
	VOurTeamInfoViews[6].BaseView:setHide(true)
end

function ResetSlot(obj)
	obj.Bg:setHide(true)
	obj.Bg1:setHide(false)
	obj.Card:setHide(true)
	obj.Frame:setHide(true)
	obj.Element:setHide(true)
	obj.Level:setHide(true)
	obj.LeaderMark:setHide(true)
	for i = 1, #(obj.Stars) do
		obj.Stars[i]:setHide(true)
	end
end

local currentPressedSlotId = 0
function OnPressOurTeamMemberButton(btn)
	currentPressedSlotId = tonumber(btn:getTag())
	local hId = currentTeam[currentPressedSlotId]
	local heroId = tostring(hId)

	if AlreadyInPosition(hId) then
		ShowAllHerosWindow()
	else
		if AlreadyExceedBattleLimit(heroId) == true then
			if AlreadyExceedBuyBattleLimit(heroId) == false then
				local coinNeeded = GetHeroBattleTimeCost(hId)
				local promptText = langText.main.doYouWantToBuyOneMoreBattleTimeA .. tostring(coinNeeded) .. langText.main.doYouWantToBuyOneMoreBattleTimeB
				ShowMessage(MainWindow, "", hId, promptText, langText.main.buy, langText.main.select, OnBuyOkClicked, OnBuyCancelClicked, true)
			else
				ShowAllHerosWindow()
			end
		else
			ShowAllHerosWindow()
		end
	end
end

function GetHeroBattleTimeCost(hId)
	local heroId = tostring(hId)
	local buyTime = 0
	if heroBattleCount[heroId] ~= nil then
		buyTime = heroBattleCount[heroId][2] + 1
	end
	local coinNeeded = dailyHeroBuyBattleCountFactorA * buyTime + dailyHeroBuyBattleCountFactorB
	--XCLOG("ok in GetHeroBattleTimeCost ... heroId:" .. heroId .. " buytime:" .. tostring(buyTime) .. " cost:" .. tostring(coinNeeded))
	return coinNeeded
end

function OnBuyOkClicked(hId)
	local coinNeeded = GetHeroBattleTimeCost(hId)
	local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	if playerCoin < coinNeeded then
		ShowFloatMessage(langText.main.notEnoughCoins, 2.0)
	else
		BuyOneMoreTimeBattleCount(hId)
	end
end

function OnBuyCancelClicked()
	ShowAllHerosWindow()
end

function BuyOneMoreTimeBattleCount(hId)
	-- MineBattle.buyHeroBattleCount
	-- 参数 英雄dbid	
	local requestData = {}
	requestData[1] = "MineBattle.buyHeroBattleCount"
	requestData[2] = {}
	requestData[2][1] = hId
	local requestDataJsonStr = json4lua_encode( requestData )
	--XCLOG("ok in BuyOneMoreTimeBattleCount .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnBuyOneMoreTimeBattleCountCallBack", 1)
end

-- ["MineBattle.buyHeroBattleCount",[35093]],12]], data_len:[210]
-- data:
-- {
-- 	"heroBattleCount":{"35093":[2,1],"35094":[2,0],"35097":[2,0],"35102":[2,0],"35154":[2,0],"35158":[2,0],"35160":[2,0],"35168":[2,0],"35272":[2,0],"35661":[1,0]},
-- 	"myInfo":[{"id":"101","ownerId":"1900000114","startTime":"1606938660","zone":"0"}]
-- }
function OnBuyOneMoreTimeBattleCountCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnBuyOneMoreTimeBattleCountCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
        UpdateMyInfo(data.myInfo)
		UpdateHeroBattleCountInfo(data.heroBattleCount)
		CheckTeamMemberAvailability()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function GetAllHeroesInPosition()
	local array = nil
	array = {}
	local index = 1
	for i, v in ipairs(mainState) do
		for j, w in ipairs(v.formation) do
			if w > 0 then
				array[index] = w
				index = index + 1
			end
		end
	end
	--XCLOG("OK in GetAllHeroesInPosition data:" .. tostring(json4lua_encode(array)))
	return array
end


function ShowAllHerosWindow()
	local heroBattleCountFilterData = {}
	heroBattleCountFilterData[1] = heroBattleCount
	heroBattleCountFilterData[2] = dailyHeroBattleCountLimit
	heroBattleCountFilterData[3] = GetAllHeroesInPosition()
	local bos0 = ByteArrayOutputStream()	
    bos0:writeUTF8(json4lua_encode(heroBattleCountFilterData))
    local bis0 = OutputStreamToInputStream(bos0)
	sendEvent(EVENT_SET_FORTRESS_HERO_FILTER_DATA, bis0, "AllHerosWindow", true)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("Fortress")
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow", true)

	forceNoUpdateMainStateOnShow = true
	MainWindow:setEnable(false)
    ShowWindowByName("AllHerosWindow", true)
end

function AlreadyInPosition(hId)
	for i, v in ipairs(GetAllHeroesInPosition()) do
		if v == hId then
			return true
		end
	end
	return false
end

function AlreadyJoinedTeam(hId)
	for i = 1, #(currentTeam) do
		if currentTeam[i] == hId then
			return true
		end
	end
	return false
end

function AlreadyExceedBattleLimit(heroId)
	--XCLOG("ok in AlreadyExceedBattleLimit heroId:" .. heroId)
	local result = (heroBattleCount[heroId] ~= nil) and (heroBattleCount[heroId][1] >= (dailyHeroBattleCountLimit + heroBattleCount[heroId][2]))
	--XCLOG("dailyHeroBattleCountLimit:" .. tostring(dailyHeroBattleCountLimit) .. " result:" .. tostring(result))
	return result
end

function AlreadyExceedBuyBattleLimit(heroId)
	--XCLOG("ok in AlreadyExceedBuyBattleLimit heroId:" .. heroId)
	local result = (heroBattleCount[heroId] ~= nil) and (heroBattleCount[heroId][2] >= dailyHeroBuyBattleCountLimit)
	return result
end

function FillCurrentSelectedSlot(heroId)
	--XCLOG("ok in FillCurrentSelectedSlot heroId: " .. tostring(heroId) .. " currentPressedSlotId:" .. currentPressedSlotId)
	local hId = tonumber(heroId)
	if AlreadyJoinedTeam(hId) == true then
		return
	end

	local needToBeGrey = false
	if AlreadyExceedBattleLimit(heroId) or AlreadyInPosition(hId) then
		-- ShowFloatMessage(langText.main.reachDailyHeroBattleCountLimit, 2.0)
		-- return
		needToBeGrey = true
	end

	currentTeam[currentPressedSlotId] = hId
	local tmpCardIdData	= json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroId))
	-- local tmpCardId	= json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroId .. "&&cardId"));
	local tmpCardId	= tmpCardIdData.cardId
	local tmpCardXMLInfoStr = DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
	local tmpCardXMLInfo = json4lua_decode(tmpCardXMLInfoStr)
		

	if VOurTeamInfoViews[currentPressedSlotId] == nil then
		--XCLOG("ok in FillCurrentSelectedSlot early returned.")
		return
	end

	--XCLOG("ok in FillCurrentSelectedSlot ...")
	local color	 = CardTalentToColorStr(tmpCardXMLInfo.talent)
	local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
	VOurTeamInfoViews[currentPressedSlotId].Bg1:setHide(true)
	VOurTeamInfoViews[currentPressedSlotId].Bg:setImage(bgfile)
	VOurTeamInfoViews[currentPressedSlotId].Bg:setHide(false)
	VOurTeamInfoViews[currentPressedSlotId].Bg:setGrey(needToBeGrey)
	
	local HeroImageSrc = "png/role/" .. RoleResIDFilter(tmpCardXMLInfo.resID) .. "/portrait/" .. "3.png"
	thisGroup:RetainDynamicImage(HeroImageSrc)
	VOurTeamInfoViews[currentPressedSlotId].Card:setDynamicImage(HeroImageSrc)
	VOurTeamInfoViews[currentPressedSlotId].Card:setHide(false)
	VOurTeamInfoViews[currentPressedSlotId].Card:setGrey(needToBeGrey)
	-- RegisterImgViewToRestore(OurTeamInfoViews[X][Y].HeadPortrait, HeroImageSrc)
	
	local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
	VOurTeamInfoViews[currentPressedSlotId].Frame:setImage(maskfile)
	VOurTeamInfoViews[currentPressedSlotId].Frame:setHide(false)
	VOurTeamInfoViews[currentPressedSlotId].Frame:setGrey(needToBeGrey)
			
	local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tmpCardXMLInfo.elementAttr] .. ".png"
	VOurTeamInfoViews[currentPressedSlotId].Element:setImage(elementfile)
	VOurTeamInfoViews[currentPressedSlotId].Element:setHide(false)
	VOurTeamInfoViews[currentPressedSlotId].Element:setGrey(needToBeGrey)

	local kungfuAwake = 1
    if tmpCardIdData.kungfu ~= nil then
        kungfuAwake = tmpCardIdData.kungfu.awake
    end
	SetHeroPracticeInternalBadgeImages(VOurTeamInfoViews[currentPressedSlotId].KungFu, kungfuAwake)	

	RearrangeStarIndicator(VOurTeamInfoViews[currentPressedSlotId].Stars, tmpCardXMLInfo.starLevel, tmpCardXMLInfo.maxStarLevel, 105, 105, 2)
	for j = 1, #(VOurTeamInfoViews[currentPressedSlotId].Stars) do
		VOurTeamInfoViews[currentPressedSlotId].Stars[j]:setGrey(needToBeGrey)
	end
end

local PetDBID = "111"
function FillOurTeamPetSlot()
	local petData = GetDataFromDataCenterByKey("UserArchive&&user_card&&111")
	if petData == nil then
		VOurTeamInfoViews[6].BaseView:setHide(true)
	else
		VOurTeamInfoViews[6].BaseView:setHide(false)

		local tmpCardId 			= json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. PetDBID .. "&&cardId"));
		local tmpCardXMLInfoStr 	= DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
		local tmpCardXMLInfo 		= json4lua_decode(tmpCardXMLInfoStr)
		local skinId        = json4lua_decode(DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. PetDBID .. "&&data&&skinId"));

		--XCLOG("ok in FillOurTeamPetSlot ...")
		local color	 = CardTalentToColorStr(tmpCardXMLInfo.talent)
		local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
		VOurTeamInfoViews[6].Bg:setImage(bgfile)
		VOurTeamInfoViews[6].Bg:setHide(false)
		VOurTeamInfoViews[6].Bg1:setHide(true)
		
		local resID = GetDataFromDataCenterByKey("pet_skin&&"..skinId.."&&resID2")
		local HeroImageSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
		thisGroup:RetainDynamicImage(HeroImageSrc)
		VOurTeamInfoViews[6].Card:setDynamicImage(HeroImageSrc)
		VOurTeamInfoViews[6].Card:setHide(false)
		-- RegisterImgViewToRestore(OurTeamInfoViews[X][Y].HeadPortrait, HeroImageSrc)
		
		local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
		VOurTeamInfoViews[6].Frame:setImage(maskfile)
		VOurTeamInfoViews[6].Frame:setHide(false)
						
		local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tmpCardXMLInfo.elementAttr] .. ".png"
		VOurTeamInfoViews[6].Element:setImage(elementfile)
		VOurTeamInfoViews[6].Element:setHide(false)
		-- RearrangeStarIndicator(VOurTeamInfoViews[6].Stars, tmpCardXMLInfo.starLevel, tmpCardXMLInfo.maxStarLevel, 105, 105, 2)

		local kungfuAwake = 1
		if petData.kungfu ~= nil then
			kungfuAwake = petData.kungfu.awake
		end
		SetHeroPracticeInternalBadgeImages(VOurTeamInfoViews[6].KungFu, kungfuAwake)
	end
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

function CheckTeamMemberAvailability()
	local totalResult = true
	local num = #(currentTeam)
	for i = 1, num do
		if AlreadyExceedBattleLimit(tostring(currentTeam[i])) == true then			
			ToggleOurTeamMemberGrey(i, true)
			totalResult = false
		else			
			ToggleOurTeamMemberGrey(i, false)
		end
	end
	return totalResult
end

function ToggleOurTeamMemberGrey(i, isGrey)
	VOurTeamInfoViews[i].Bg:setGrey(isGrey)
	VOurTeamInfoViews[i].Card:setGrey(isGrey)
	VOurTeamInfoViews[i].Frame:setGrey(isGrey)
	VOurTeamInfoViews[i].Element:setGrey(isGrey)
	for j = 1, #(VOurTeamInfoViews[i].Stars) do
		VOurTeamInfoViews[i].Stars[j]:setGrey(isGrey)
	end
end

function OnStartBattle(btn)	
	if CheckTeamMemberAvailability() == false then
		ShowFloatMessage(langText.main.reachDailyHeroBattleCountLimit2, 2.0)
		return
	end

    if serverTime <= attackMainCDEndTimeStamp then
        local cdLeftSecs = math.floor(attackMainCDEndTimeStamp - serverTime)
        -- ShowFloatMessage(langText.main.attackCoolingDownInProgress, 2.0)
        ShowFloatMessage("Nghỉ ngơi còn " .. tostring(cdLeftSecs) .. " giây!", 2.0)
        return
    end

	local teamMemberIdSum = 0
	for i, v in ipairs(currentTeam) do
		teamMemberIdSum = teamMemberIdSum + v
		if AlreadyInPosition(v) then
			ToggleOurTeamMemberGrey(i, true)
			ShowFloatMessage(langText.main.heroIsGuardingAnotherMine, 2.0)
			return
		end
	end
	if teamMemberIdSum == 0 then
		ShowFloatMessage(langText.main.noHeroSelected, 2.0)
		return
	end

	local alreadyTakenNum = 0
	if mainState ~= nil then
		alreadyTakenNum = #(mainState)
	end
	if alreadyTakenNum >= maxTakenMineNum then
		ShowFloatMessage(langText.main.cannotTakeMoreMines, 2.0)
		return
	end

	local enemyHeroIdSum = 0
	for i, v in ipairs(currentSelectedMineData.formation) do		
		if v ~= 111 then
			enemyHeroIdSum = enemyHeroIdSum + v
		end
		--XCLOG("ok in OnStartBattle ..i:"..tostring(i) .. " v:" .. tostring(v))
	end
	--XCLOG("ok in OnStartBattle ..enemyHeroIdSum:"..tostring(enemyHeroIdSum))

	if currentSelectedMineData.ownerId == "0" or currentSelectedMineData.ownerId == 0 or enemyHeroIdSum == 0  then
		TakeItDirectly()
	else
		GotoBattle()
	end	
end

function TakeItDirectly()
	local requestData = {}
	requestData[1] = "MineBattle.attackMine"
	requestData[2] = {}
	requestData[2][1] = currentSelectedMineData.id
	requestData[2][2] = currentTeam
	local requestDataJsonStr = json4lua_encode( requestData )
	--XCLOG("ok in TakeItDirectly .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnTakeItDirectlyCallBack", 1)   
end

function OnTakeItDirectlyCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnTakeItDirectlyCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)

        attackMainCDEndTimeStamp = data.attackEndTime
        if attackMainCDEndTimeStamp == nil then
            attackMainCDEndTimeStamp = 0
        end
		
        UpdateMyInfo(data.myInfo)
		UpdateHeroBattleCountInfo(data.heroBattleCount)
		HideBattleAffirmance()
		GetAreaData(currentAreaId)
		CheckTeamMemberAvailability()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function GotoBattle()
	local sendingInfo = {}
	sendingInfo[1] = currentSelectedMineData

	local requestData = {}
	requestData[1] = "MineBattle.attackMine"
	requestData[2] = {}
	requestData[2][1] = currentSelectedMineData.id
	requestData[2][2] = currentTeam
	sendingInfo[2] = requestData

	local currentSelectedMineDataJsonString = json4lua_encode(sendingInfo)
	local bos = ByteArrayOutputStream()
	bos:writeUTF8(currentSelectedMineDataJsonString)
	local bis = OutputStreamToInputStream( bos )
	sendEvent(EVENT_SHOW_FORTRESS_PVP_CONFIRM_WINDOW, bis, "MessageLayer")
end

function FillEnemySlots()
	for i = 1, 5 do
		ResetSlot(VEnemyTeamInfoViews[i])
	end
	VEnemyTeamInfoViews[6].BaseView:setHide(true)

	for i, v in ipairs(currentSelectedMineData.formation) do		
		local heroId = tostring(v)
		if heroId == "111" then
			VEnemyTeamInfoViews[6].BaseView:setHide(false)
			local heroData	= currentSelectedMineData.user_card[heroId]
			local tmpCardId 			= currentSelectedMineData.attrs[heroId].BASE_ID
			local tmpCardXMLInfoStr 	= DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
			local tmpCardXMLInfo 		= json4lua_decode(tmpCardXMLInfoStr)
			local skinId = currentSelectedMineData.attrs[heroId].SKIN

			--XCLOG("ok in FillOurTeamPetSlot ...")
			local color	 = CardTalentToColorStr(tmpCardXMLInfo.talent)
			local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
			VEnemyTeamInfoViews[6].Bg:setImage(bgfile)
			VEnemyTeamInfoViews[6].Bg:setHide(false)
			VEnemyTeamInfoViews[6].Bg1:setHide(true)
			
			local resID = GetDataFromDataCenterByKey("pet_skin&&"..skinId.."&&resID2")
			local HeroImageSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
			thisGroup:RetainDynamicImage(HeroImageSrc)
			VEnemyTeamInfoViews[6].Card:setDynamicImage(HeroImageSrc)
			VEnemyTeamInfoViews[6].Card:setHide(false)
			-- RegisterImgViewToRestore(OurTeamInfoViews[X][Y].HeadPortrait, HeroImageSrc)
			
			local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
			VEnemyTeamInfoViews[6].Frame:setImage(maskfile)
			VEnemyTeamInfoViews[6].Frame:setHide(false)
					
			local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tmpCardXMLInfo.elementAttr] .. ".png"
			VEnemyTeamInfoViews[6].Element:setImage(elementfile)
			VEnemyTeamInfoViews[6].Element:setHide(false)

			local kungfuAwake = 1
			if heroData.kungfu ~= nil then
				kungfuAwake = heroData.kungfu.awake
			end
			SetHeroPracticeInternalBadgeImages(VEnemyTeamInfoViews[i].KungFu, kungfuAwake)	
		else			
			--XCLOG("ok in FillEnemySlots heroId: " .. tostring(heroId))
			if heroId ~= "0" then
				local heroData	= currentSelectedMineData.user_card[heroId]
				local tmpCardId	= currentSelectedMineData.attrs[heroId].BASE_ID
				local tmpCardXMLInfoStr = DataCenterGetUserArchiveObjectString("card_base&&" .. tmpCardId);
				local tmpCardXMLInfo = json4lua_decode(tmpCardXMLInfoStr)

				--XCLOG("ok in FillCurrentSelectedSlot ...")
				local color	 = CardTalentToColorStr(tmpCardXMLInfo.talent)
				local bgfile = BgImageUrlStartPart .. color .. BgImageUrlEndPart
				VEnemyTeamInfoViews[i].Bg:setImage(bgfile)
				VEnemyTeamInfoViews[i].Bg:setHide(false)
				VEnemyTeamInfoViews[i].Bg1:setHide(true)
				
				local HeroImageSrc = "png/role/" .. RoleResIDFilter(tmpCardXMLInfo.resID) .. "/portrait/" .. "3.png"
				thisGroup:RetainDynamicImage(HeroImageSrc)
				VEnemyTeamInfoViews[i].Card:setDynamicImage(HeroImageSrc)
				VEnemyTeamInfoViews[i].Card:setHide(false)
				-- RegisterImgViewToRestore(OurTeamInfoViews[X][Y].HeadPortrait, HeroImageSrc)
				
				local maskfile = MaskImageUrlStartPart .. color .. MaskImageUrlEndPart
				VEnemyTeamInfoViews[i].Frame:setImage(maskfile)
				VEnemyTeamInfoViews[i].Frame:setHide(false)
						
				local elementfile = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tmpCardXMLInfo.elementAttr] .. ".png"
				VEnemyTeamInfoViews[i].Element:setImage(elementfile)
				VEnemyTeamInfoViews[i].Element:setHide(false)
				local kungfuAwake = 1
				if heroData.kungfu ~= nil then
					kungfuAwake = heroData.kungfu.awake
				end
				SetHeroPracticeInternalBadgeImages(VEnemyTeamInfoViews[i].KungFu, kungfuAwake)	
				RearrangeStarIndicator(VEnemyTeamInfoViews[i].Stars, tmpCardXMLInfo.starLevel, tmpCardXMLInfo.maxStarLevel, 105, 105, 2)
			end
		end
	end
end

-- {
-- 	"errorCode":0,
-- 	"data":
-- 	{
-- 		"challenger":
-- 		{
-- 			"uid":1900000114,"name":"Test1002","battlePoint":null
-- 		},
-- 		"challenged":
-- 		{
-- 			"uid":"1900000113","name":"Test1001","battlePoint":null
-- 		},
-- 		"actors":
-- 		{
-- 			"0":{"ID":631,"dbID":35166,"HP":1196,"MP":10,"S":71.5,"HATRED":100,"MAGIC":"","team":1,"aura":{},"damage":0},
-- 			"10":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":1,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1014,"skill2":1111,"skill3":1087,"skill4":1112,"skill5":1081}},
-- 			"11":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":2,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1070,"skill2":1032,"skill3":1008,"skill4":1118}}
-- 		},
-- 		"actions":
-- 		{
-- 			"-2":[{"A":"6","atr":10,"am":0,"val":{"id":50087,"MHP":1196,"HP":1196,"S":71.5,"hatred":100}}],
-- 			"0":[{"A":"100","atr":""}]
-- 		},
-- 		"win":1,
-- 		"key":"brave_mkh3test2battle_report_mkh3test2_1900000114_41",
-- 		"myInfo":
-- 		[
-- 			{"zone":"1","id":"128","ownerId":"1900000114","startTime":"1606278643"},
-- 			{"zone":"1","id":"130","ownerId":"1900000114","startTime":"1606278494"},
-- 			{"zone":"1","id":"132","ownerId":"1900000114","startTime":"1606278303"},
-- 			{"zone":"1","id":"134","ownerId":"1900000114","startTime":"1606277928"},
-- 			{"zone":"1","id":"140","ownerId":"1900000114","startTime":"1606280192"}
-- 		],
-- 		"heroBattleCount":{"35094":[2,0],"35097":[2,0],"35168":[2,0],"35278":[2,0],"35277":[2,0],"35093":[2,0],"35274":[1,0],"35275":[1,0],"35102":[1,0],"35106":[1,0],"35098":[1,0],"35156":[2,0],"35155":[2,0],"35166":[1,0]}
-- 	},
-- 	"playerinfo":{"level":70,"xp":1118338,"energy":619,"energyCheckTime":1606280192,"silver":941724375,"coin":3484459,"soul":782265911,"heroSoul":3000,"equip2Point":0,"lingshouPoint":0,"title":1,"arenaCount":0,"vipPoint":170205000,"battlePoint":599464,"maxBattlePoint":956533,"bagLevel":16,"cardBoxLevel":15,"currLeader":1161,"monthCardTime":0,"customName":"Test1002","createTime":1586660671,"lastLogin":1606278455,"hashKey":"eygl7fv","heroPoints":[135528,131410,85253,89366,115694,42213]},"items":[],"equipments":[],"equipments2":[],"gems":[],"cardlist":{"card":[],"item":[]},"achievement_task":[],"daily_task":[],"active_point":0,"msgs":{"2086":{"id":2086,"type":11,"params":{"isWin":1,"zone":"1","reportKey":"brave_mkh3test2battle_report_mkh3test2_1900000114_41","level":70,"customName":"Test1001"},"createTime":1606280192,"targetUser":{"uid":1900000113,"player_info":{"level":70,"xp":1088338,"energy":1613,"energyCheckTime":1606280192,"heroSoul":0,"equip2Point":0,"lingshouPoint":0,"title":1,"arenaCount":0,"vipPoint":170205000,"battlePoint":48205,"maxBattlePoint":956533,"currLeader":111,"monthCardTime":0,"customName":"Test1001","lastLogin":1606277231,"hashKey":"dxgl7fv","heroPoints":[0,11992,0,0,0,36213]},"alliance_info":{"alliance_id":4,"alliance_name":"test01","alliance_icon":"3"}}}},"mails":{"1114":{"id":1114,"title":"\u83b7\u5f97\u636e\u70b9\u79ef\u5206","content":"\u653b\u5360\u636e\u70b9\u6210\u529f\uff0c\u83b7\u5f97\u636e\u70b9\u79ef\u5206","itemId":0,"count":0,"items":{"102":546},"createTime":1606280192,"deleteTime":0,"flag":0}},"lingshous":[],"notices":[],"ts":1606280192,"transId":18,"gameVersion":1}
