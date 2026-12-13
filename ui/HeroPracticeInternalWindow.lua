-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local TWEEN_TYPE_LINEAR 	= 0
local TWEEN_TYPE_QUAD		= 1
local TWEEN_TYPE_CUBIC		= 2
local TWEEN_TYPE_QUART		= 3
local TWEEN_TYPE_QUINT		= 4
local TWEEN_TYPE_SINE		= 5
local TWEEN_TYPE_EXPO		= 6
local TWEEN_TYPE_CIRC		= 7
local TWEEN_TYPE_ELASTIC	= 8
local TWEEN_TYPE_BACK		= 9
local TWEEN_TYPE_BOUNCE		= 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
local ITEM_TYPE_BREAKTHROUGH = 1 	-- 突破类型
local SLIDE_STRIP_WIDTH  	 = 436  -- 选择数量滑条长度
local PROGRESS_WIDTH  		 = 338  -- 进度条长度
local PROGRESS_LEFT_WIDTH 	 = 22   -- 进度条左边宽度
local PROGRESS_LIGHT_WIDTH   = 40   -- 进度条光效
local PROGRESSS_LIGHT_OFFX   = 4    -- 光效偏移
local STUDY_BUTTON_WIDTH 	 = 138  -- 修炼按钮宽度、突破按钮宽度
local AWAKEN_MAX_NUM         = 5    -- 突破最大层数
local STUDY_MAX_NUM          = 15   -- 修炼的最大等级
local BUTTON_OFFSETX         = 20   -- 修炼和突破按钮x偏移量
local AWAKEN_RANGE_LIMIT     = 100  -- 突破最大幅度限制
local AWAKEN_FAIL_EFFECT_NAME     = "UI-tuposhibai"
local AWAKEN_SUCCESS_EFFECT_NAME  = "UI-baguakaiqi4"
local STUDY_SUCCCESS_EFFECT_NAME  = "UI-shengjichenggong"

RoleActionView 				= nil   -- 武将动画
HeroId 						= 0 	-- 武将数据库id
CardData 					= nil   -- 武将数据
StudyData 					= nil   -- 修炼数据
AwakenData 					= nil   -- 突破数据
SelectedAwakenItemIndex 	= 0    	-- 选中的突破item index
HeroPieceId 				= 0     -- 武将碎片id
MaxAwakenRange 				= 0  	-- 突破最大幅度
AwakenCanUseMaxItemNum  	= 0
IsResetBreakThroughProgress = true  -- 是否需要重置突破进度条
CurrentStudyLevel 			= 0     -- 当前学习的等级
PracticeStarsTable 			= {}
PracticeInfoViewTable 		= {}
StudyItemViewTable      	= {}    -- 修炼所需物品
BreakThroughItemViewTable 	= {}    -- 突破所需物品
SelectedAwakenItemsTable 	= {}  	-- 已选择的突破item 
AttrData 					= {}    -- 属性基础数据

-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum						= 0
local TimerInterval					= {}
local TimeStamp						= {}
local TimerFunction					= {}
local TimerState					= {}
local TimerUserData					= {}

function TimerInitialization()
	TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
	TimerInterval[TimerNum] 	= Interval
	TimerFunction[TimerNum]		= EventFunction
	TimeStamp[TimerNum]			= 0
	TimerState[TimerNum]		= kOFF
	TimerUserData[TimerNum]		= UserData
	local oldTimerNum			= TimerNum
	TimerNum 					= TimerNum + 1
	return oldTimerNum
end

function EnableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] = kON
	end
end

function SetTimerInterval(timer, newinterval)
    if timer >= 0 and timer < TimerNum then
		TimerInterval[timer] = newinterval
	end
end

function DisableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] 	= kOFF
		TimeStamp[timer]		= 0
	end
end

function TimerUpdate(self, ft)
	for i = 0, TimerNum - 1 do
		if TimerState[i] == kON then
			TimeStamp[i] = TimeStamp[i] + ft
			if TimeStamp[i] >= TimerInterval[i] then
				TimeStamp[i] = 0
				if TimerUserData[i] == nil then
					TimerFunction[i]()
				elseif TimerUserData[i] == "FT" then
					TimerFunction[i](ft)
				else
					TimerFunction[i](TimerUserData[i])
				end
			end	
		end
	end
end


-- *************************************************
-- General Utilities Functions
-- *************************************************

function RectIncludePoint(rectX, rectY, rectW, rectH, pX, pY)
	return (pX >= rectX) and (pX <= rectX + rectW) and (pY >= rectY) and (pY <= rectY + rectH)
end

function RectIntersect(rectAx, rectAy, rectAw, rectAh, rectBx, rectBy, rectBw, rectBh)
    local minx = math.max(rectAx, rectBx)
	local miny = math.max(rectAy, rectBy)
	local maxx = math.min(rectAx+rectAw, rectBx+rectBw)
	local maxy = math.min(rectAy+rectAh, rectBy+rectBh)
	
	if (minx > maxx) or (miny > maxy) then
		return false
	else
		return true
	end
end

function RoundBack(CurrentValue, Increament, MinValue, MaxValue)
	local tmpValue = CurrentValue + Increament
	if tmpValue > MaxValue then
		tmpValue = MinValue
	end
	return tmpValue
end

function lua_string_split(str, split_char)
    local sub_str_tab = {};
    while (true) do
        local pos = string.find(str, split_char);
        if (not pos) then
            sub_str_tab[#sub_str_tab + 1] = str;
            break;
        end
        local sub_str = string.sub(str, 1, pos - 1);
        sub_str_tab[#sub_str_tab + 1] = sub_str;
        str = string.sub(str, pos + 1, #str);
    end
    return sub_str_tab;
end

function int(x)
	return x>=0 and math.floor(x) or math.ceil(x)
end

function Normalize2Digit(source)
	if source > 99 or source < 0 then
		return 00
	else
		if source < 10 then
			return "0"..source
		else
			return source
		end
	end
end


-- *************************************************
-- UI Group General Functions
-- *************************************************
function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function HideGroup()
    thisGroup:setHide(true)
end

function onLoad()
    GeneralInitialization()
    ActionParserInitialization()
    TimerInitialization()
    InitXmlLanguage()
    InitAttrInfoView()
end

function onShow()
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    -- sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    RefreshPracticeInternalData()
    ShowHeroView()
	RefreshPracticeInternalView()
	RefreshAttrInfoView()
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

	PracticeInfoViewTable[1] = {}
	PracticeInfoViewTable[1].bgOn 			= MainWindow_PracticeView_PracticeInfoView_GreenView_GreenBgOn
	PracticeInfoViewTable[1].bgOff 			= MainWindow_PracticeView_PracticeInfoView_GreenView_GreenBgOff
	PracticeInfoViewTable[1].particleView 	= MainWindow_PracticeView_PracticeInfoView_GreenView_ParticleView
	PracticeInfoViewTable[2] = {}
	PracticeInfoViewTable[2].bgOn 			= MainWindow_PracticeView_PracticeInfoView_BlueView_BlueBgOn
	PracticeInfoViewTable[2].bgOff 			= MainWindow_PracticeView_PracticeInfoView_BlueView_BlueBgOff
	PracticeInfoViewTable[2].particleView 	= MainWindow_PracticeView_PracticeInfoView_BlueView_ParticleView
	PracticeInfoViewTable[3] = {}
	PracticeInfoViewTable[3].bgOn 			= MainWindow_PracticeView_PracticeInfoView_PurpleView_PurpleBgOn
	PracticeInfoViewTable[3].bgOff 			= MainWindow_PracticeView_PracticeInfoView_PurpleView_PurpleBgOff
	PracticeInfoViewTable[3].particleView 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_ParticleView
	PracticeInfoViewTable[4] = {}
	PracticeInfoViewTable[4].bgOn 			= MainWindow_PracticeView_PracticeInfoView_OrangeView_OrangeBgOn
	PracticeInfoViewTable[4].bgOff 			= MainWindow_PracticeView_PracticeInfoView_OrangeView_OrangeBgOff
	PracticeInfoViewTable[4].particleView 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_ParticleView
	PracticeInfoViewTable[5] = {}
	PracticeInfoViewTable[5].bgOn 			= MainWindow_PracticeView_PracticeInfoView_RedView_RedBgOn
	PracticeInfoViewTable[5].bgOff 			= MainWindow_PracticeView_PracticeInfoView_RedView_RedBgOff
	PracticeInfoViewTable[5].particleView 	= MainWindow_PracticeView_PracticeInfoView_RedView_ParticleView

	PracticeStarsTable[1] = {}
	PracticeStarsTable[1].starOn 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOn1
	PracticeStarsTable[1].starOff 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOff1
	PracticeStarsTable[2] = {}
	PracticeStarsTable[2].starOn 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOn2
	PracticeStarsTable[2].starOff 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOff2
	PracticeStarsTable[3] = {}
	PracticeStarsTable[3].starOn 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOn3
	PracticeStarsTable[3].starOff 	= MainWindow_PracticeView_PracticeInfoView_GreenView_StarView_StarOff3
	PracticeStarsTable[4] = {}
	PracticeStarsTable[4].starOn 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOn1
	PracticeStarsTable[4].starOff 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOff1
	PracticeStarsTable[5] = {}
	PracticeStarsTable[5].starOn 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOn2
	PracticeStarsTable[5].starOff 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOff2
	PracticeStarsTable[6] = {}
	PracticeStarsTable[6].starOn 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOn3
	PracticeStarsTable[6].starOff 	= MainWindow_PracticeView_PracticeInfoView_BlueView_StarView_StarOff3
	PracticeStarsTable[7] = {}
	PracticeStarsTable[7].starOn 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOn1
	PracticeStarsTable[7].starOff 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOff1
	PracticeStarsTable[8] = {}
	PracticeStarsTable[8].starOn 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOn2
	PracticeStarsTable[8].starOff 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOff2
	PracticeStarsTable[9] = {}
	PracticeStarsTable[9].starOn 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOn3
	PracticeStarsTable[9].starOff 	= MainWindow_PracticeView_PracticeInfoView_PurpleView_StarView_StarOff3
	PracticeStarsTable[10] = {}
	PracticeStarsTable[10].starOn 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOn1
	PracticeStarsTable[10].starOff 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOff1
	PracticeStarsTable[11] = {}
	PracticeStarsTable[11].starOn 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOn2
	PracticeStarsTable[11].starOff 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOff2
	PracticeStarsTable[12] = {}
	PracticeStarsTable[12].starOn 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOn3
	PracticeStarsTable[12].starOff 	= MainWindow_PracticeView_PracticeInfoView_OrangeView_StarView_StarOff3
	PracticeStarsTable[13] = {}
	PracticeStarsTable[13].starOn 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOn1
	PracticeStarsTable[13].starOff 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOff1
	PracticeStarsTable[14] = {}
	PracticeStarsTable[14].starOn 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOn2
	PracticeStarsTable[14].starOff 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOff2
	PracticeStarsTable[15] = {}
	PracticeStarsTable[15].starOn 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOn3
	PracticeStarsTable[15].starOff 	= MainWindow_PracticeView_PracticeInfoView_RedView_StarView_StarOff3

	HeroView 					= MainWindow_PracticeView_HeroView
	PracticeBottomPanel 		= MainWindow_PracticeView_PracticeBottomView
	AttrButtonLabel 			= MainWindow_PracticeView_PracticeBottomView_AttrButtonLabel
	StudyView 					= MainWindow_PracticeView_PracticeBottomView_StudyView
	StudyProgressLeft 			= MainWindow_PracticeView_PracticeBottomView_StudyView_ProgressLeft
	StudyProgressRight 			= MainWindow_PracticeView_PracticeBottomView_StudyView_ProgressRight
	StudyProgressCenter 		= MainWindow_PracticeView_PracticeBottomView_StudyView_ProgressCenter
	StudyProgressLight 			= MainWindow_PracticeView_PracticeBottomView_StudyView_ProgressLight
	StudyExpNum 				= MainWindow_PracticeView_PracticeBottomView_StudyView_StudyExpNum
	StudyButtonView 			= MainWindow_PracticeView_PracticeBottomView_StudyView_StudyButtonView
	StudyButton 				= MainWindow_PracticeView_PracticeBottomView_StudyView_StudyButtonView_StudyButton
	StudySilverLabel 			= MainWindow_PracticeView_PracticeBottomView_StudyView_StudyButtonView_SilverLabel
	BreakThroughView 			= MainWindow_PracticeView_PracticeBottomView_BreakThroughView
	BreakThroughProgressLeft 	= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_ProgressLeft
	BreakThroughProgressRight	= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_ProgressRight
	BreakThroughProgressCenter 	= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_ProgressCenter
	BreakThroughProgressLight 	= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_ProgressLight
	BreakThroughNum 			= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_BreakThroughNum
	BreakThroughBtnView 		= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_BreakThroughBtnView
	BreakThroughBtnOff 			= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_BreakThroughBtnView_BreakThroughBtnOff
	BreakThroughBtnOn 			= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_BreakThroughBtnView_BreakThroughBtnOn
	BreakThroughButton 			= MainWindow_PracticeView_PracticeBottomView_BreakThroughView_BreakThroughBtnView_BreakThroughButton	
	ReachLimitView 				= MainWindow_PracticeView_PracticeBottomView_ReachLimitView
	ReachLimitLabel 			= MainWindow_PracticeView_PracticeBottomView_ReachLimitView_ReachLimitLabel
	HelpButton 					= MainWindow_PracticeView_HelpButton
	AttrInfoView 				= MainWindow_AttrInfoView
	AttrList 					= MainWindow_AttrInfoView_AttrView_AttrList
	QuickSelectedView 			= MainWindow_QuickSelectedView
	SelectedTitle 				= MainWindow_QuickSelectedView_SelectedView_SelectedTitle
    SlideStripLeft				= MainWindow_QuickSelectedView_SelectedView_SlideStripLeft
    SlideStripCenter			= MainWindow_QuickSelectedView_SelectedView_SlideStripCenter
    SlideItem 					= MainWindow_QuickSelectedView_SelectedView_SlideItem
    SelectedNumTitle			= MainWindow_QuickSelectedView_SelectedView_SelectedNumTitle
    SelectedNumLabel 			= MainWindow_QuickSelectedView_SelectedView_SelectedNum
    SelectedOkBtnLabel			= MainWindow_QuickSelectedView_SelectedView_SelectedOkBtnLabel
	SelectedCancelBtnLabel		= MainWindow_QuickSelectedView_SelectedView_SelectedCancelBtnLabel
	MaxNumButtonLabel			= MainWindow_QuickSelectedView_SelectedView_MaxNumButtonLabel
	RuleView 					= MainWindow_RuleView	
	RuleTitle					= MainWindow_RuleView_RuleTitle
	RuleDetail 					= MainWindow_RuleView_RuleDetail
	EffectView 					= MainWindow_EffectView
	Effect 						= MainWindow_EffectView_Effect

    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_SEND_CARDID, EVENT_SEND_CARDID)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitXmlLanguage()
	AttrButtonLabel:setText(GetMultiLang("ml_PracticeInternalWindow&&attrLabel"))
	ReachLimitLabel:setText(GetMultiLang("ml_PracticeInternalWindow&&practiceMax"))
	HelpButton:setText(GetMultiLang("ml_PracticeInternalWindow&&help"))
	SelectedTitle:setText(GetMultiLang("ml_PracticeInternalWindow&&slideTitle"))
	SelectedNumTitle:setText(GetMultiLang("ml_PracticeInternalWindow&&slideNum"))
	SelectedOkBtnLabel:setText(GetMultiLang("ml_PracticeInternalWindow&&enterLabel"))
	SelectedCancelBtnLabel:setText(GetMultiLang("ml_PracticeInternalWindow&&cancelLabel"))
	MaxNumButtonLabel:setText(GetMultiLang("ml_PracticeInternalWindow&&slideMax"))
	StudyButton:setText(GetMultiLang("ml_PracticeInternalWindow&&practiceLabel"))
	BreakThroughButton:setText(GetMultiLang("ml_PracticeInternalWindow&&awakenLabel"))
	RuleTitle:setText(GetMultiLang("ml_PracticeInternalWindow&&ruleTitle"))
	RuleDetail:rtAppendText(GetMultiLang("ml_PracticeInternalWindow&&ruleInfo"), "Default-20", 20, FONT_COLOR_WHITE)
end

function onEvent(msgid, is)
	if msgid == EVENT_SEND_CARDID then
		HeroId = is:readUTF8()  --数据库id
		XCLOG("EVENT_SEND_CARDID HeroId: "..tostring(HeroId))
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end

-- *************************************************
-- General Functions
-- *************************************************
-- "kungfu":{"awake":1,"study":1,"xp":0,"subItem":[]
function RefreshPracticeInternalData()
	CardData 	= nil
	StudyData 	= nil
	AwakenData 	= nil
	MaxAwakenRange = 0  -- 最大觉醒幅度
	CurrentSelectedAwakenNum = 0
	SelectedAwakenItemsTable = {}
	AwakenCanUseMaxItemNum = 0

	CardData = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..HeroId)
	CurrentStudyLevel = CardData.kungfu.study
	XCLOG("CardData: "..tostring(json4lua_encode(CardData)))
	if CardData.kungfu.awake > AWAKEN_MAX_NUM then
		return
	end
	StudyData = GetDataFromDataCenterByKey("card_kungfu_study&&"..CardData.kungfu.study)
	if CardData.kungfu.xp >= StudyData.maxXp then
		--突破
		AwakenData = GetDataFromDataCenterByKey("card_kungfu_awaken&&"..CardData.kungfu.awake)
		for i, v in pairs(AwakenData.requireItem) do 
			MaxAwakenRange = v[4] + MaxAwakenRange  --v[4] 单个物品突破的最大幅度
		end
		if MaxAwakenRange > AWAKEN_RANGE_LIMIT then
			MaxAwakenRange = AWAKEN_RANGE_LIMIT
		end
	end		
end

function ShowHeroView()
	if RoleActionView ~= nil then
		DeleteRoleStandByOnly(HeroView, RoleActionView)
	end
	local resId = GetCardBaseInfoById( CardData.cardId, "resID2" )
	RoleActionView = CreateRoleViewStandByOnly(HeroView, RoleResIDFilter(resId), "roleActionView", false)
    if RoleActionView ~= nil then
        RoleActionView.MainView:setRenderScale(1.3)
        RoleActionView.MainView:setPosition(HeroView:getWidth()/2 - RoleActionView.FootPosX, HeroView:getHeight()/2 + 10-RoleActionView.FootPosY)
        ShowRoleAction(RoleActionView, kActionIDStandBy)
        PlayRoleAction(RoleActionView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    end
end

function RefreshPracticeInternalView()
	ReachLimitView:setHide(true)
	AttrInfoView:setHide(true)
	RuleView:setHide(true)
	QuickSelectedView:setHide(true)
	StudyView:setHide(true)
	BreakThroughView:setHide(true)
	if StudyData == nil then  -- 修炼数据为nil 则为达到上限
		ReachLimitView:setHide(false)
		for i, v in ipairs(PracticeStarsTable) do
			v.starOn:setHide(false)
			v.starOff:setHide(true)
		end
		for i, v in ipairs(PracticeInfoViewTable) do
			v.bgOn:setHide(false)
			v.bgOff:setHide(true)
			v.particleView:setHide(false)
		end
		return
	end
	--星星 背景
	for i, v in ipairs(PracticeStarsTable) do
		if i < CardData.kungfu.study then
			v.starOn:setHide(false)
			v.starOff:setHide(true)
		else
			v.starOn:setHide(true)
			v.starOff:setHide(false)
		end
	end
	if CardData.kungfu.xp >= StudyData.maxXp then
		PracticeStarsTable[CardData.kungfu.study].starOn:setHide(false)
		PracticeStarsTable[CardData.kungfu.study].starOff:setHide(true)
	end
	for i, v in ipairs(PracticeInfoViewTable) do
		if i <= CardData.kungfu.awake then
			v.bgOn:setHide(false)
			v.bgOff:setHide(true)
			v.particleView:setHide(false)
			-- if i == CardData.kungfu.awake then
			-- 	v.particleView:setHide(true)
			-- else
			-- v.particleView:setHide(false)
			-- end
		else
			v.bgOn:setHide(true)
			v.bgOff:setHide(false)
			v.particleView:setHide(true)
		end
	end
	PracticeInfoViewTable[CardData.kungfu.awake].particleView:setHide(true)
	-- 刷新 突破或者修炼  突破数据为nil 则显示修炼
	if AwakenData == nil then
		StudyView:setHide(false)
		RefreshStudyView()
	else
		BreakThroughView:setHide(false)
		BreakThroughButton:setEnable(false)
		BreakThroughBtnOn:setHide(true)
		BreakThroughBtnOff:setHide(false)
		RefreshBreakThroughView()
	end	
end

--刷新修炼面板
function RefreshStudyView()
	local currentWidth = CardData.kungfu.xp * PROGRESS_WIDTH / StudyData.maxXp
	local posX = 0
	if currentWidth < PROGRESS_LEFT_WIDTH then
		StudyProgressRight:setHide(true)
		StudyProgressCenter:setHide(true)
		StudyProgressLeft:setHide(false)
		StudyProgressLight:setHide(true)
		StudyProgressLeft:setSize(currentWidth, StudyProgressLeft:getHeight())
		-- StudyProgressLight:setSize(currentWidth - PROGRESSS_LIGHT_OFFX, StudyProgressLight:getHeight())
		-- StudyProgressLight:setX(StudyProgressLeft:getX() + PROGRESSS_LIGHT_OFFX)
	else
		StudyProgressRight:setHide(true)
		StudyProgressCenter:setHide(false)
		StudyProgressLeft:setHide(false)
		StudyProgressLight:setHide(false)
		StudyProgressLeft:setSize(PROGRESS_LEFT_WIDTH, StudyProgressLeft:getHeight())
		-- StudyProgressLight:setSize(PROGRESS_LIGHT_WIDTH, StudyProgressLight:getHeight())
		StudyProgressCenter:setSize(currentWidth-PROGRESS_LEFT_WIDTH, StudyProgressCenter:getHeight())
		posX = StudyProgressCenter:getX() + StudyProgressCenter:getWidth() - StudyProgressLight:getWidth()/2 - 10
		StudyProgressLight:setX(posX)
	end
	StudyExpNum:setText(CardData.kungfu.xp.."/"..StudyData.maxXp)
	StudySilverLabel:setText(StudyData.requireSilver)
	local currentSilverNum = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
	if StudyData.requireSilver <= currentSilverNum then
		StudySilverLabel:setColor(FONT_COLOR_WHITE)
	else
		StudySilverLabel:setColor(FONT_COLOR_RED)
	end

	local itemNum    = #StudyData.requireItem
	local itemWidth  = 80
	local itemHeight = 80
	local itemGapX   = 25
	local itemPosX   = (sw - (itemNum * (itemWidth + itemGapX) + STUDY_BUTTON_WIDTH))/2
	local itemPosY   = 70
	for i=1, itemNum do 
		if StudyItemViewTable[i] == nil then
			StudyItemViewTable[i] = CreateOneItem(StudyView, nil, itemPosX, itemPosY, itemWidth, itemHeight)
		end
		UpdateStudyItem(i, itemPosX, itemPosY)
		itemPosX = itemPosX + itemWidth + itemGapX
	end
	StudyButtonView:setX(itemPosX + BUTTON_OFFSETX)
	for i = itemNum + 1, #StudyItemViewTable do
		StudyItemViewTable[i].baseView:setHide(true)
	end
end

--刷新突破面板
function RefreshBreakThroughView()
	if IsResetBreakThroughProgress == true then
		BreakThroughProgressLeft:setHide(true)
		BreakThroughProgressRight:setHide(true)
		BreakThroughProgressCenter:setHide(true)
		BreakThroughProgressLight:setHide(true)
		BreakThroughNum:setText("0%")
	else
		IsResetBreakThroughProgress = true
	end
	local itemNum    = #AwakenData.requireItem
	local itemWidth  = 80
	local itemHeight = 80
	local itemGapX   = 25
	local itemPosX   = (sw - (itemNum * (itemWidth + itemGapX) + STUDY_BUTTON_WIDTH))/2
	local itemPosY   = 70
	for i=1, itemNum do 
		if BreakThroughItemViewTable[i] == nil then
			BreakThroughItemViewTable[i] = CreateOneItem(BreakThroughView, ITEM_TYPE_BREAKTHROUGH, itemPosX, itemPosY, itemWidth, itemHeight)
		end
		UpdateBreakThroughItem(i, itemPosX, itemPosY)
		itemPosX = itemPosX + itemWidth + itemGapX
	end
	BreakThroughBtnView:setX(itemPosX + BUTTON_OFFSETX)
	for i = itemNum + 1, #BreakThroughItemViewTable do
		BreakThroughItemViewTable[i].baseView:setHide(true)
	end
end

function RefreshBreakThroughProgress()
	local addRangeNum = 0
	for i, v in pairs(SelectedAwakenItemsTable) do
		XCLOG("ok in RefreshBreakThroughProgress i:" .. tostring((i)))
		XCLOG("ok in RefreshBreakThroughProgress v:" .. tostring((json4lua_encode(v))))
		if v == nil or v == 0 then
			break
		else
			addRangeNum = addRangeNum + v * AwakenData.requireItem[i][3] / AwakenData.requireItem[i][2]  --[3]:单次提升的幅度 [2]:单次突破所需的物品数量
			XCLOG("ok in RefreshBreakThroughProgress addRangeNum:" .. tostring((addRangeNum)))
		end
	end

	local currentRangeNum = addRangeNum * 100 / MaxAwakenRange 
	local currentWidth = currentRangeNum * PROGRESS_WIDTH / 100
	if currentWidth < PROGRESS_LEFT_WIDTH then
		BreakThroughProgressLeft:setHide(false)
		BreakThroughProgressRight:setHide(true)
		BreakThroughProgressCenter:setHide(true)
		BreakThroughProgressLight:setHide(true)
		BreakThroughProgressLeft:setSize(currentWidth, BreakThroughProgressLeft:getHeight())
		-- BreakThroughProgressLight:setSize(currentWidth - PROGRESSS_LIGHT_OFFX, BreakThroughProgressLight:getHeight())
		-- BreakThroughProgressLight:setX(BreakThroughProgressLeft:getX() + PROGRESSS_LIGHT_OFFX)
	elseif currentWidth < PROGRESS_WIDTH then
		BreakThroughProgressRight:setHide(true)
		BreakThroughProgressCenter:setHide(false)
		BreakThroughProgressLeft:setHide(false)
		BreakThroughProgressLight:setHide(false)
		BreakThroughProgressLeft:setSize(PROGRESS_LEFT_WIDTH, BreakThroughProgressLeft:getHeight())
		-- BreakThroughProgressLight:setSize(PROGRESS_LIGHT_WIDTH, BreakThroughProgressLight:getHeight())
		BreakThroughProgressCenter:setSize(currentWidth-PROGRESS_LEFT_WIDTH, BreakThroughProgressCenter:getHeight())
		posX = BreakThroughProgressCenter:getX() + BreakThroughProgressCenter:getWidth() - BreakThroughProgressLight:getWidth()/2
		BreakThroughProgressLight:setX(posX)
	else
		BreakThroughProgressRight:setHide(false)
		BreakThroughProgressCenter:setHide(false)
		BreakThroughProgressLeft:setHide(false)
		BreakThroughProgressLight:setHide(true)
		BreakThroughProgressLeft:setSize(PROGRESS_LEFT_WIDTH, BreakThroughProgressLeft:getHeight())
		BreakThroughProgressCenter:setSize(PROGRESS_WIDTH-PROGRESS_LEFT_WIDTH, BreakThroughProgressCenter:getHeight())
	end
	BreakThroughNum:setText(math.floor(addRangeNum).."%")

	XCLOG("ok in RefreshBreakThroughProgress SelectedAwakenItemsTable Length:" .. tostring((#(SelectedAwakenItemsTable))))
	XCLOG("ok in RefreshBreakThroughProgress MaxAwakenRange:" .. tostring((MaxAwakenRange)))
	XCLOG("ok in RefreshBreakThroughProgress addRangeNum:" .. tostring((addRangeNum)))
	XCLOG("ok in RefreshBreakThroughProgress currentRangeNum:" .. tostring((currentRangeNum)))
	XCLOG("ok in RefreshBreakThroughProgress AwakenData:" .. tostring(json4lua_encode(AwakenData)))

	if addRangeNum >= AwakenData.limit and #(SelectedAwakenItemsTable) == #(AwakenData.requireItem) then
		BreakThroughButton:setEnable(true)
		BreakThroughBtnOff:setHide(true)
		BreakThroughBtnOn:setHide(false)
	else
		BreakThroughButton:setEnable(false)
		BreakThroughBtnOff:setHide(false)
		BreakThroughBtnOn:setHide(true)		
	end
end

--**********************************************
--刷新修炼item
function UpdateStudyItem(index, offX, offY)
	local itemViewTable = StudyItemViewTable[index]
	local itemData = StudyData.requireItem[index]
	itemViewTable.baseView:setHide(false)
	itemViewTable.baseView:setX(offX)
	itemViewTable.baseView:setY(offY)
	local iconUrl = GetItemImageByID(itemData[1]) --[1] 物品Id
	thisGroup:RetainDynamicImage(iconUrl)
	itemViewTable.item:setImage(iconUrl)

	local currentNum = GetHaveItemCount(itemData[1])
	itemViewTable.currentNum:setText(currentNum)
	itemViewTable.needNum:setText("/"..itemData[2])  --[2] 物品数量
	local posX = itemViewTable.needNum:getX() - itemViewTable.needNum:checkLabelStrWidth(itemViewTable.needNum:getText())
	itemViewTable.currentNum:setX(posX)
	if currentNum >= itemData[2] then
		itemViewTable.currentNum:setColor(FONT_COLOR_WHITE)
	else
		itemViewTable.currentNum:setColor(FONT_COLOR_RED)
	end
end

--刷新突破item
function UpdateBreakThroughItem(index, offX, offY)
	local itemViewTable = BreakThroughItemViewTable[index]
	local itemData = AwakenData.requireItem[index]
	itemViewTable.baseView:setHide(false)
	itemViewTable.baseView:setX(offX)
	itemViewTable.baseView:setY(offY)

	local iconUrl = nil
	if itemData[1] == -1 then -- -1:当前所选的武将
		itemViewTable.bg:setHide(true)
		HeroPieceId = GetCardBaseInfoById(CardData.cardId, "breakPieceId")
		iconUrl = GetItemImageByID(HeroPieceId)
		currentNum = GetHaveItemCount(HeroPieceId)
	else
		itemViewTable.bg:setHide(false)
		iconUrl = GetItemImageByID(itemData[1])   --[1] 物品id
		currentNum = GetHaveItemCount(itemData[1])
	end
	thisGroup:RetainDynamicImage(iconUrl)
	itemViewTable.item:setImage(iconUrl)
	if currentNum >= itemData[2] then    -- [2]物品数量
		XCLOG("ok in AaaaAaaaAaaaAaaa 1 currentNum:" .. currentNum .. "  itemData[2]:" .. itemData[2])
		itemViewTable.currentNum:setHide(true)
		itemViewTable.needNum:setHide(true)
		itemViewTable.addBg:setHide(false)		
		itemViewTable.count:setText(itemData[2])
		if SelectedAwakenItemsTable[index] ~= nil then
			itemViewTable.count:setHide(false)
			XCLOG("ok in AaaaAaaaAaaaAaaa 1 SelectedAwakenItemsTable[index]:" .. tostring(SelectedAwakenItemsTable[index]))
			itemViewTable.count:setText(SelectedAwakenItemsTable[index])
		else
			itemViewTable.count:setHide(true)
		end
	else
		XCLOG("ok in AaaaAaaaAaaaAaaa 2")
		itemViewTable.currentNum:setHide(false)
		itemViewTable.needNum:setHide(false)
		itemViewTable.addBg:setHide(true)
		itemViewTable.count:setHide(true)
		itemViewTable.currentNum:setText(currentNum)
		itemViewTable.needNum:setText("/"..itemData[2]) -- [2]物品数量
		local posX = itemViewTable.currentNum:getX() + itemViewTable.currentNum:checkLabelStrWidth(itemViewTable.currentNum:getText())
		itemViewTable.needNum:setX(posX)
	end
	itemViewTable.btn:setTag(index)
end

function CreateOneItem(parentView, itemType, offX, offY, width, height)
	local itemView = {}
	local baseView 	  = AddView( parentView, "baseView", offX, offY, width, height, false, false)
	itemView.baseView = baseView
	itemView.bg 	  = AddImageView(baseView, "bg", 0, 0, width, height, false, false, false, "png/ui/frames/item_bg.png")
	itemView.item 	  = AddImageView(baseView, "item", 4, 4, width-4, height-4, false, false, false, "")
	if itemType == ITEM_TYPE_BREAKTHROUGH then
		itemView.addBg 	    = AddImageView(baseView, "addBg", 2, height-22, 24, 22, false, false, false, "png/ui/windows/HeroPracticeInternalWindow/addBg.png")
		itemView.currentNum = AddLabelView(baseView, "currentNum", 4, height-20, width, 18, AlignLeft, "Default-18", 18, FONT_COLOR_RED, false, "0")
		itemView.needNum    = AddLabelView(baseView, "needNum", 4, height-20, width, 18, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "/1")
		itemView.count      = AddLabelView(baseView, "count", 4, height-20, width, 18, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "")
		itemView.btn 	    = AddButtonView(baseView, "btn", 0, 0, width, height, "OnBreakThroughItemClicked", nil, nil, nil, false, "", nil, nil, 0)
		itemView.btn:setDefaultClick(false)
	else
		itemView.currentNum = AddLabelView(baseView, "currentNum", 5, height-20, width, 18, AlignRight, "Default-18", 18, FONT_COLOR_RED, false, "0")
		itemView.needNum    = AddLabelView(baseView, "needNum", 4, height-20, width, 18, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "/1")
	end
	return itemView
end

--突破item 点击事件
function OnBreakThroughItemClicked(btn)
	SelectedAwakenItemIndex = tonumber(btn:getTag())
	local itemData = AwakenData.requireItem[SelectedAwakenItemIndex]
	local currentNum = 0
	if itemData[1] == -1 then  -- -1 所选的武将
		currentNum = GetHaveItemCount(HeroPieceId)
	else
		currentNum = GetHaveItemCount(itemData[1])
	end
	if currentNum >= itemData[2] then
		ShowQuickSelectedView()
	else
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_PracticeInternalWindow&&notEnough") ,nil, nil, nil, nil, false)
	end
end

--*************************************************
--滑动选择数量 start
--************************************************
function ShowQuickSelectedView()
	QuickSelectedView:setHide(false)
	local itemData = AwakenData.requireItem[SelectedAwakenItemIndex]
	local currentSelectedNum = SelectedAwakenItemsTable[SelectedAwakenItemIndex]
	local addRangeNum = 0
	if currentSelectedNum == nil or currentSelectedNum == 0 then
		SlideStripCenter:setSize(0, SlideStripCenter:getHeight())
		SlideItem:setX(SlideStripCenter:getX()-SlideItem:getWidth()/2)
		SelectedNumLabel:setText(0)
	else
		if AwakenCanUseMaxItemNum == 0 then
			CheckAwakenUseItemMaxNum()
		end
		local offWidth = currentSelectedNum / AwakenCanUseMaxItemNum * SLIDE_STRIP_WIDTH
		SlideStripCenter:setSize(offWidth, SlideStripCenter:getHeight())
		SlideItem:setX(SlideStripCenter:getX() + offWidth - SlideItem:getWidth()/2)
		SelectedNumLabel:setText(currentSelectedNum)
	end	
end

function CheckAwakenUseItemMaxNum()
	local itemData = AwakenData.requireItem[SelectedAwakenItemIndex]
	--拥有的物品数量
	local itemCount = 0
	if itemData[1] == -1 then
		itemCount = GetHaveItemCount(HeroPieceId)
	else
		itemCount = GetHaveItemCount(itemData[1])  -- 物品id
	end
	--当前已选择的物品的总幅度
	local addRangeNum = 0
	for i, v in pairs(SelectedAwakenItemsTable) do
		if v == nil or v == 0 or i == SelectedAwakenItemIndex then
			break
		else
			addRangeNum = addRangeNum + v * AwakenData.requireItem[i][3]/AwakenData.requireItem[i][2]  --[3] 单次提升的幅度  [2] 单次提升所需物品数量
		end
	end
	--可使用的幅度
	local canUseRangeNum = MaxAwakenRange - addRangeNum
	if canUseRangeNum > itemData[4] then  -- itemData[4] -- 单个物品的上限幅度
		canUseRangeNum = itemData[4]
	end
	--可使用的数量
	AwakenCanUseMaxItemNum = math.floor(canUseRangeNum * itemData[2] / itemData[3]) --[3] 单次提升的幅度  [2] 单次提升所需物品数量
	if AwakenCanUseMaxItemNum > itemCount then
		AwakenCanUseMaxItemNum = itemCount - itemCount%itemData[2]
	end
end

function OnSlideValueChanged(btn, value, offX)
	SlideStripCenter:setSize(offX, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX() + offX - SlideItem:getWidth()/2)
	if AwakenCanUseMaxItemNum == 0 then
		CheckAwakenUseItemMaxNum()
	end
	CurrentSelectedAwakenNum = offX * AwakenCanUseMaxItemNum / SLIDE_STRIP_WIDTH
	local itemData = AwakenData.requireItem[SelectedAwakenItemIndex]
	if CurrentSelectedAwakenNum ~= 0 then
		local muchNum = CurrentSelectedAwakenNum % itemData[2]   -- [2] 单次提升所需物品数量
		if muchNum ~= 0 then
			CurrentSelectedAwakenNum = CurrentSelectedAwakenNum - muchNum + itemData[2]
		end
	end
	SelectedNumLabel:setText(CurrentSelectedAwakenNum)
end

--确认选择
function OnSelectedOkBtnPressed(btn)
	QuickSelectedView:setHide(true)
	if CurrentSelectedAwakenNum ~= 0 then
		SelectedAwakenItemsTable[SelectedAwakenItemIndex] = CurrentSelectedAwakenNum
	end
	CurrentSelectedAwakenNum    = 0
	AwakenCanUseMaxItemNum      = 0
	IsResetBreakThroughProgress = false
	RefreshBreakThroughView()
	RefreshBreakThroughProgress()
end

--取消选择
function OnSelectedCancleBtnPressed(btn)
	QuickSelectedView:setHide(true)
	CurrentSelectedAwakenNum = 0
	AwakenCanUseMaxItemNum = 0
end

--最大数量
function OnMaxNumButtonClicked(btn)
	SlideStripCenter:setSize(SLIDE_STRIP_WIDTH, SlideStripCenter:getHeight())
	SlideItem:setX(SlideStripCenter:getX() + SLIDE_STRIP_WIDTH - SlideItem:getWidth()/2)
	if AwakenCanUseMaxItemNum == 0 then
		CheckAwakenUseItemMaxNum()
	end
	CurrentSelectedAwakenNum = AwakenCanUseMaxItemNum
	SelectedNumLabel:setText(AwakenCanUseMaxItemNum)
end
--************************************************
--滑动选择数量 end
--*************************************************

--按钮事件
--返回
function OnGoBackButtonPressed()
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end

--帮助
function OnHelpButtonPressed(btn)
	RuleView:setHide(false)
end

--学习
function OnStudyButtonPressed(btn)
	local currentSilverNum = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
	if StudyData.requireSilver > currentSilverNum then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_EquipmentWindow&&silverNotEnoughTip") ,nil, nil, OnGotoExchange, nil)
		return
	end
	local currentNum = 0
	for i, v in ipairs(StudyData.requireItem) do
		currentNum = GetHaveItemCount(v[1])
		if currentNum < v[2] then -- [2] 修炼所需物品数量
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_PracticeInternalWindow&&notEnough") ,nil, nil, nil, nil, false)
			return
		end
	end

	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Card.cardKungfuStudyUp"
    DataTable[2] = {HeroId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG("OnStudyButtonPressed: "..tostring(paraTableJsonStr))
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnStudyButtonPressedCallBack", 1)
end

--学习回调
function OnStudyButtonPressedCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	local str = is:readUTF8()
    	XCLOG("OK SHOW SendRequestAwakeCallBack" .. tostring(str))
    	local callBackData = json4lua_decode(str)
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..HeroId, json4lua_encode(callBackData.card))
    	if CurrentStudyLevel ~= callBackData.card.kungfu.study then
    		ShowEffectView(STUDY_SUCCCESS_EFFECT_NAME)
    	end
    	RefreshPracticeInternalData()
    	RefreshPracticeInternalView()
    	RefreshAttrInfoView()
    else
    	ShowErrorCodeMessage(ec)
    end
	MainWindow:setEnable(true)
end

--突破
function OnBreakThroughButtonPressed(btn)
	XCLOG("OnBreakThroughButtonPressed")
	local materialData = {}
	for i, v in pairs(SelectedAwakenItemsTable) do
		if v ~= nil and v ~= 0 then
			if AwakenData.requireItem[i][1] == -1 then  -- -1:当前所选武将  [1] 物品id
				materialData[tostring(HeroPieceId)] = v
			else
				materialData[tostring(AwakenData.requireItem[i][1])] = v  
			end
		end
	end
	MainWindow:setEnable(false)
	local DataTable = {}
	DataTable[1] = "Card.cardKungfuAwakeUp"
    DataTable[2] = {HeroId, materialData}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG("OnBreakThroughButtonPressed : "..tostring(paraTableJsonStr))
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBreakThroughBtnPressedCallBack", 1)
end

--突破回调
function OnBreakThroughBtnPressedCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	local str = is:readUTF8()
    	XCLOG("OK SHOW OnBreakThroughBtnPressedCallBack" .. tostring(str))
    	local callBackData = json4lua_decode(str)
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..HeroId, json4lua_encode(callBackData.card))
    	RefreshPracticeInternalData()
    	RefreshPracticeInternalView()
    	RefreshAttrInfoView()
    	if CardData.kungfu.awake > AWAKEN_MAX_NUM then
    		ShowEffectView(AWAKEN_SUCCESS_EFFECT_NAME)
    	else
	    	if CardData.kungfu.xp >= StudyData.maxXp then
	    		ShowEffectView(AWAKEN_FAIL_EFFECT_NAME)
	    	else
	    		ShowEffectView(AWAKEN_SUCCESS_EFFECT_NAME)
	    	end
	    end
    else
    	ShowErrorCodeMessage(ec)
    end
	MainWindow:setEnable(true)
end

--*************************************************
--显示属性面板
function OnAttrButtonPressed(btn)
	AttrInfoView:setHide(false)
end

--关闭属性面板
function OnCloseAttrInfoButtonPressed(btn)
	AttrInfoView:setHide(true)
end

function OnGotoExchange(btn)
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_EXCHANGE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow", true)
end

--关闭规则面板
function OnRuleCloseButtonPressed(btn)
	RuleView:setHide(true)
end

--属性面板
function InitAttrInfoView()
	-- AttrInfo:rtClear()
	-- AttrInfo:rtAppendText(AttrData[tostring(v)].talentDesc.."\n", "Default-20", 20, FONT_COLOR_GREEN)
	-- AttrInfo:rtSetCenter(true)
	AttrData = GetDataFromDataCenterByKey("card_kungfu_talent")
	local itemWidth  = 460 
	local itemHeight = 22
	local itemGapY   = 5
	local itemPosX   = 0
	local itemPosY   = 5
	local awakenStarNum = 3 -- 达到三颗星突破一次
	StudyAttrsTable = {}
	AwakenAttrsTable = {}
	local index = 1
	for i=1, STUDY_MAX_NUM do
		StudyAttrsTable[i] = AddLabelView(AttrList, i, itemPosX, itemPosY, itemWidth, itemHeight, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
		itemPosY = itemPosY + itemHeight + itemGapY
		if i % awakenStarNum == 0 then
			AwakenAttrsTable[index] = AddLabelView(AttrList, index, itemPosX, itemPosY, itemWidth, itemHeight, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, "")
			index = index + 1
			itemPosY = itemPosY + itemHeight + itemGapY
		end
	end
	AttrList:setSize(AttrList:getWidth(), AttrList:getHeight())
end

function RefreshAttrInfoView()
	local heroCid   = GetCardBaseInfoById(CardData.cardId, "cid")
	local heroData  = GetDataCenterInfoTool("card_cid_2_id", heroCid)
	XCLOG("RefreshAttrInfoView heroCid: "..tostring(heroCid))
	XCLOG("heroData: "..tostring(json4lua_encode(heroData)))
	local studyNum  = CardData.kungfu.study - 1
	local awakenNum = CardData.kungfu.awake - 1
	if CardData.kungfu.awake > AWAKEN_MAX_NUM then
		studyNum  = STUDY_MAX_NUM
		awakenNum = AWAKEN_MAX_NUM
	end
	for i, v in ipairs(StudyAttrsTable) do
		v:setText(AttrData[tostring(heroData.studyKungfuAttrs[i])].talentDesc)
		if i <= studyNum then
			v:setColor(FONT_COLOR_GREEN)
		else
			v:setColor(FONT_COLOR_WHITE)
		end
	end
	if CardData.kungfu.awake <= AWAKEN_MAX_NUM and StudyData.maxXp <= CardData.kungfu.xp then
		StudyAttrsTable[CardData.kungfu.study]:setColor(FONT_COLOR_GREEN)
	end
	for i, v in ipairs(AwakenAttrsTable) do
		v:setText(AttrData[tostring(heroData.awakenKungfuAttrs[i])].talentDesc)
		if i <= awakenNum then
			v:setColor(FONT_COLOR_GREEN)
		else
			v:setColor(FONT_COLOR_WHITE)
		end
	end
end

function ShowEffectView(effectName)
	EffectView:setHide(false)
	Effect:setParticleAciton(effectName)
	Effect:setParticleLoop(1)
	Effect:setParticleCallbackWithUserData("HideEffectView", 0)
end

function HideEffectView()
	EffectView:setHide(true)
end



