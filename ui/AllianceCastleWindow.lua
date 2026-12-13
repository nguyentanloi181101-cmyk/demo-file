-- AllianceCastleWindow.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1

kTrue  	= 1
kFalse 	= 0

KONTIME = true   --是否开启时间控制
        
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



-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
SignUpListView = {}
ListViewWidth = 543
ListViewHight = 81
ListViewCurrentX = 12
ListViewCurrentY = 0
ListViewOffY = 6

ListViewBg = {}
ListViewBg[1] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/ChampionRankBg.png"
ListViewBg[2] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/ThirdRunnerRankBg.png"
ListViewBg[3] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RunnerUpRankBg.png"
ListViewBg[4] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RankBg.png"

RankIconSrc = {}
RankIconSrc[1] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RankIcon1.png"
RankIconSrc[2] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RankIcon2.png"
RankIconSrc[3] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RankIcon3.png"
RankIconSrc[4] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignUp/RankIcon4.png"

-- GongChengLingId = 2022
-- 20260312 replaced with 2026
GongChengLingId = 2026

ItemViewCurrentX = 0
ItemViewCurrentY = 0
ItemViewWidth = 85
ItemViewHight = 85
ItemViewCurrentOffX = 10

PutOnItemsViewTable = {}
PutOnListCurrentX = 12
PutOnListCurrentY = 0
PutOnListWidth = 592
PutOnListHight = 98
PutOnListCurrentOffY = 10

AllCastleStatusData = {}
CurrentSelectCastle = 1

BangZhuPost = 1
FuBangZhuPost = 2
ZhangLangPost = 3

CityBattleRewardConfig = {}
CityBattleTime = {}

CurrentCastleInfo = {}

CurrentAlliancePutOnInfo = {}

OneWeekTimeSecond = 604800

RewardItemView = {}
RewardItemView[1] = {}
RewardItemView[2] = {}
KDailyRewardIndex = 1
KRankRewardIndex = 2

KDataTypeInCastlePKAlliance = 1

local subChannelID = ""

local Castle9View = nil
local useCastle9View = false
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
function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame", true)
	sendEvent(EVENT_HIDE_HEADER, nil, "UIMainFrame")
	GetAllCastleStatus()
	UpdateRewardButtonView()

end

function onHide()

end

function onLoad()
	if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	useCastle9View = (subChannelID == SUBCHANNEL_APP_MKH3 or subChannelID == SUBCHANNEL_ANDROID_MKH3)

	GeneralInitialization()
	InitXmlMultiLang()
end

function GeneralInitialization()

	SignUpInfoList 	= MainWindow_SignUpView_SignUpInfo_SignUpList -- tbd
	SignUpView 		= MainWindow_SignUpView -- tbd
	RewardView 		= MainWindow_RewardView

	DailyRewardListView		= {}
	DailyRewardListView[1] 	= MainWindow_RewardView_DailyRewardInfo_BangZhuReward
	DailyRewardListView[2] 	= MainWindow_RewardView_DailyRewardInfo_FuBangZhuReward
	DailyRewardListView[3] 	= MainWindow_RewardView_DailyRewardInfo_BangZhongReward

	DailyRewardButtonView 		= {}
	DailyRewardButtonView[1] 	= MainWindow_RewardView_DailyRewardInfo_1
	DailyRewardButtonView[2] 	= MainWindow_RewardView_DailyRewardInfo_2
	DailyRewardButtonView[3] 	= MainWindow_RewardView_DailyRewardInfo_3

	RankRewardListView		= {}
	RankRewardListView[1] 	= MainWindow_RewardView_RankRewardInfo_FirstReward
	RankRewardListView[2] 	= MainWindow_RewardView_RankRewardInfo_SecondReward
	RankRewardListView[3] 	= MainWindow_RewardView_RankRewardInfo_OtherReward

	CastleView = {}
	CastleView[1] 			= {}
	CastleView[1].baseView 	= MainWindow_CastleView_Castle1
	CastleView[1].nameBg 	= MainWindow_CastleView_Castle1_AllianceNameBg
	CastleView[1].name 		= MainWindow_CastleView_Castle1_AllianceName
	CastleView[1].SignUpMark= MainWindow_CastleView_Castle1_SignUpMark
	CastleView[1].SignUpMarkLabel = MainWindow_CastleView_Castle1_SignUpMarkLabel

	CastleView[2] 			= {}
	CastleView[2].baseView 	= MainWindow_CastleView_Castle2
	CastleView[2].nameBg 	= MainWindow_CastleView_Castle2_AllianceNameBg
	CastleView[2].name 		= MainWindow_CastleView_Castle2_AllianceName
	CastleView[2].SignUpMark= MainWindow_CastleView_Castle2_SignUpMark
	CastleView[2].SignUpMarkLabel = MainWindow_CastleView_Castle2_SignUpMarkLabel

	CastleView[3] 			= {}
	CastleView[3].baseView 	= MainWindow_CastleView_Castle3
	CastleView[3].nameBg 	= MainWindow_CastleView_Castle3_AllianceNameBg
	CastleView[3].name 		= MainWindow_CastleView_Castle3_AllianceName
	CastleView[3].SignUpMark= MainWindow_CastleView_Castle3_SignUpMark
	CastleView[3].SignUpMarkLabel = MainWindow_CastleView_Castle3_SignUpMarkLabel

	CastleView[4] 			= {}
	CastleView[4].baseView 	= MainWindow_CastleView_Castle4
	CastleView[4].nameBg 	= MainWindow_CastleView_Castle4_AllianceNameBg
	CastleView[4].name 		= MainWindow_CastleView_Castle4_AllianceName
	CastleView[4].SignUpMark= MainWindow_CastleView_Castle4_SignUpMark
	CastleView[4].SignUpMarkLabel = MainWindow_CastleView_Castle4_SignUpMarkLabel

	CastleView[5] 			= {}
	CastleView[5].baseView 	= MainWindow_CastleView_Castle5
	CastleView[5].nameBg 	= MainWindow_CastleView_Castle5_AllianceNameBg
	CastleView[5].name 		= MainWindow_CastleView_Castle5_AllianceName
	CastleView[5].SignUpMark= MainWindow_CastleView_Castle5_SignUpMark
	CastleView[5].SignUpMarkLabel = MainWindow_CastleView_Castle5_SignUpMarkLabel

	CastleView[6] 			= {}
	CastleView[6].baseView 	= MainWindow_CastleView_Castle6
	CastleView[6].nameBg 	= MainWindow_CastleView_Castle6_AllianceNameBg
	CastleView[6].name 		= MainWindow_CastleView_Castle6_AllianceName
	CastleView[6].SignUpMark= MainWindow_CastleView_Castle6_SignUpMark
	CastleView[6].SignUpMarkLabel = MainWindow_CastleView_Castle6_SignUpMarkLabel

	CastleView[7] 			= {}
	CastleView[7].baseView 	= MainWindow_CastleView_Castle7
	CastleView[7].nameBg 	= MainWindow_CastleView_Castle7_AllianceNameBg
	CastleView[7].name 		= MainWindow_CastleView_Castle7_AllianceName
	CastleView[7].SignUpMark= MainWindow_CastleView_Castle7_SignUpMark
	CastleView[7].SignUpMarkLabel = MainWindow_CastleView_Castle7_SignUpMarkLabel

	if useCastle9View then
		Castle9View = {}
		Castle9View[1] 					= {}
		Castle9View[1].baseView 		= MainWindow_Castle9View_Castle1
		Castle9View[1].nameBg 			= MainWindow_Castle9View_Castle1_AllianceNameBg
		Castle9View[1].name 			= MainWindow_Castle9View_Castle1_AllianceName
		Castle9View[1].SignUpMark		= MainWindow_Castle9View_Castle1_SignUpMark
		Castle9View[1].SignUpMarkLabel 	= MainWindow_Castle9View_Castle1_SignUpMarkLabel

		Castle9View[2] 					= {}
		Castle9View[2].baseView 		= MainWindow_Castle9View_Castle2
		Castle9View[2].nameBg 			= MainWindow_Castle9View_Castle2_AllianceNameBg
		Castle9View[2].name 			= MainWindow_Castle9View_Castle2_AllianceName
		Castle9View[2].SignUpMark		= MainWindow_Castle9View_Castle2_SignUpMark
		Castle9View[2].SignUpMarkLabel 	= MainWindow_Castle9View_Castle2_SignUpMarkLabel

		Castle9View[3] 					= {}
		Castle9View[3].baseView 		= MainWindow_Castle9View_Castle3
		Castle9View[3].nameBg 			= MainWindow_Castle9View_Castle3_AllianceNameBg
		Castle9View[3].name 			= MainWindow_Castle9View_Castle3_AllianceName
		Castle9View[3].SignUpMark		= MainWindow_Castle9View_Castle3_SignUpMark
		Castle9View[3].SignUpMarkLabel	= MainWindow_Castle9View_Castle3_SignUpMarkLabel

		Castle9View[4] 					= {}
		Castle9View[4].baseView 		= MainWindow_Castle9View_Castle4
		Castle9View[4].nameBg 			= MainWindow_Castle9View_Castle4_AllianceNameBg
		Castle9View[4].name 			= MainWindow_Castle9View_Castle4_AllianceName
		Castle9View[4].SignUpMark		= MainWindow_Castle9View_Castle4_SignUpMark
		Castle9View[4].SignUpMarkLabel 	= MainWindow_Castle9View_Castle4_SignUpMarkLabel

		Castle9View[5] 					= {}
		Castle9View[5].baseView 		= MainWindow_Castle9View_Castle5
		Castle9View[5].nameBg 			= MainWindow_Castle9View_Castle5_AllianceNameBg
		Castle9View[5].name 			= MainWindow_Castle9View_Castle5_AllianceName
		Castle9View[5].SignUpMark		= MainWindow_Castle9View_Castle5_SignUpMark
		Castle9View[5].SignUpMarkLabel 	= MainWindow_Castle9View_Castle5_SignUpMarkLabel
		
		Castle9View[6] 					= {}
		Castle9View[6].baseView 		= MainWindow_Castle9View_Castle6
		Castle9View[6].nameBg 			= MainWindow_Castle9View_Castle6_AllianceNameBg
		Castle9View[6].name 			= MainWindow_Castle9View_Castle6_AllianceName
		Castle9View[6].SignUpMark		= MainWindow_Castle9View_Castle6_SignUpMark
		Castle9View[6].SignUpMarkLabel 	= MainWindow_Castle9View_Castle6_SignUpMarkLabel
		
		Castle9View[7] 					= {}
		Castle9View[7].baseView 		= MainWindow_Castle9View_Castle7
		Castle9View[7].nameBg 			= MainWindow_Castle9View_Castle7_AllianceNameBg
		Castle9View[7].name 			= MainWindow_Castle9View_Castle7_AllianceName
		Castle9View[7].SignUpMark		= MainWindow_Castle9View_Castle7_SignUpMark
		Castle9View[7].SignUpMarkLabel 	= MainWindow_Castle9View_Castle7_SignUpMarkLabel

		Castle9View[8] 					= {}
		Castle9View[8].baseView 		= MainWindow_Castle9View_Castle8
		Castle9View[8].nameBg 			= MainWindow_Castle9View_Castle8_AllianceNameBg
		Castle9View[8].name 			= MainWindow_Castle9View_Castle8_AllianceName
		Castle9View[8].SignUpMark		= MainWindow_Castle9View_Castle8_SignUpMark
		Castle9View[8].SignUpMarkLabel 	= MainWindow_Castle9View_Castle8_SignUpMarkLabel

		Castle9View[9] 					= {}
		Castle9View[9].baseView 		= MainWindow_Castle9View_Castle9
		Castle9View[9].nameBg 			= MainWindow_Castle9View_Castle9_AllianceNameBg
		Castle9View[9].name 			= MainWindow_Castle9View_Castle9_AllianceName
		Castle9View[9].SignUpMark		= MainWindow_Castle9View_Castle9_SignUpMark
		Castle9View[9].SignUpMarkLabel 	= MainWindow_Castle9View_Castle9_SignUpMarkLabel

		MainWindow_CastleView:setHide(true)
		MainWindow_Castle9View:setHide(false)
	end

	RewardPageButtonView				= {}
	RewardPageButtonView[1] 			= {}
	RewardPageButtonView[1].baseView 	= MainWindow_RewardView_PagingView_RankReward
	RewardPageButtonView[1].bg 			= MainWindow_RewardView_PagingView_RankReward_Bg
	RewardPageButtonView[1].onBg 		= MainWindow_RewardView_PagingView_RankReward_OnBg
	RewardPageButtonView[1].rewardView 	= MainWindow_RewardView_RankRewardInfo

	RewardPageButtonView[2] 			= {}
	RewardPageButtonView[2].baseView 	= MainWindow_RewardView_PagingView_DailyReward
	RewardPageButtonView[2].bg 			= MainWindow_RewardView_PagingView_DailyReward_Bg
	RewardPageButtonView[2].onBg 		= MainWindow_RewardView_PagingView_DailyReward_OnBg
	RewardPageButtonView[2].rewardView 	= MainWindow_RewardView_DailyRewardInfo

	--投入界面 
	PutOnView = MainWindow_PutOnView
	PutOnList = MainWindow_PutOnView_PutOnInfo_ListView

	-- 选择数量
	SelectPutOnNumView 	= MainWindow_SelectPutOnNumView
    SlideItem 			= MainWindow_SelectPutOnNumView_SlideItem
    SlideStripC 		= MainWindow_SelectPutOnNumView_SlideStripC
    SlideStripL 		= MainWindow_SelectPutOnNumView_SlideStripL
    SlideBgR 			= MainWindow_SelectPutOnNumView_SlideBgR
    UseNum 				= MainWindow_SelectPutOnNumView_UseNum

    SlideStripMinX 		= SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX 		= SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen 	= SlideStripMaxX - SlideStripMinX

    SlideStripCX 		= SlideStripC:getX()
    SlideStripCW 		= SlideStripC:getWidth()
    SlideStripCH 		= SlideStripC:getHeight()
    SlideItemW 			= SlideItem:getWidth()
    SlideItemX 			= SlideItem:getX()

    OkLabel 			= MainWindow_SelectPutOnNumView_OkLabel
    CancelLabel 		= MainWindow_SelectPutOnNumView_CancleLabel 
    MaxButtonLabel 		= MainWindow_SelectPutOnNumView_MaxButtonLabel

    BlankPrompt 		= MainWindow_SignUpView_SignUpInfo_BlankPromptView_BlankPrompt
    BlankPromptView 	= MainWindow_SignUpView_SignUpInfo_BlankPromptView

    GoToBattleButton 	= MainWindow_SignUpView_SignUpInfo_GoToBattle

    SignUpInAllianceRank 	= MainWindow_SignUpView_SignUpInfo_AllianceRank
    SignUpInAllianceName 	= MainWindow_SignUpView_SignUpInfo_AllianceName
    SignUpInCount 			= MainWindow_SignUpView_SignUpInfo_Count

    SelfSignUpInfoBaseView 		= MainWindow_SignUpView_SignUpInfo_SelfInfo
    SelfSignUpInfoAllainceIcon 	= MainWindow_SignUpView_SignUpInfo_SelfInfo_Icon
    SelfSignUpInfoRank 			= MainWindow_SignUpView_SignUpInfo_SelfInfo_Rank
    SelfSignUpInfoName 			= MainWindow_SignUpView_SignUpInfo_SelfInfo_AllianceName
    SelfSignUpInfoCount 		= MainWindow_SignUpView_SignUpInfo_SelfInfo_Count

    SignUpBtn 					= MainWindow_SignUpView_SignUpInfo_SignUpBtn
    SelectErrorPrompt 			= MainWindow_SignUpView_SignUpInfo_SelectError

    PutOnButton 				= MainWindow_SignUpView_SignUpInfo_SelfInfo_PutOn
    LookPutInfoButton			= MainWindow_SignUpView_SignUpInfo_SelfInfo_LookPutInfo

    GetRewardButton 			= MainWindow_SignUpView_GetReward
    DailyRewardOkButton			= MainWindow_RewardView_DailyRewardInfo_OkBtn
    RankRewardOkButton			= MainWindow_RewardView_RankRewardInfo_OkBtn

    RulePanelView 				= MainWindow_RulePanelView
    RulePanelTitle				= MainWindow_RulePanelView_Rule_Title
    RulePanelRuleRich			= MainWindow_RulePanelView_Rule_RuleRichText

    OpenTimeLabel				= MainWindow_OpenTimeView_OpenTimeLabel 
    
    RuleButton 					= MainWindow_Rule
    
    CityBattleRewardConfig = GetDataCenterInfoTool("UserArchive&&city_battle_config")
    --XCLOG("OK SHOW CityBattleRewardConfig " .. json4lua_encode(CityBattleRewardConfig))
    CityBattleTime = GetDataCenterInfoTool("UserArchive&&city_battle_time")
	CastleBattleData = GetDataCenterInfoTool("UserArchive&&city_battle_data")
	UpdateOpenTime()
end

function InitXmlMultiLang()
	OkLabel:setText(GetMultiLang("ml_GeneralLang&&ok"))
	CancelLabel:setText(GetMultiLang("ml_GeneralLang&&cancle"))
	MainWindow_SelectPutOnNumView_Info1:setText(GetMultiLang("ml_BagWindow&&checkUseTip"))
    MainWindow_SelectPutOnNumView_UseNumTitle:setText(GetMultiLang("ml_BagWindow&&useNum"))
    MaxButtonLabel:setText(GetMultiLang("ml_BagWindow&&max"))
    BlankPrompt:rtAppendText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&BlankPrompt"), "Default-24", 24, FONT_COLOR_WHITE, nil)
    
    GoToBattleButton:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&GoInBattle"))
    SignUpBtn:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleSingnOn"))
    PutOnButton:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&PutOn"))
    LookPutInfoButton:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&look"))
    GetRewardButton:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&GetReward"))
    DailyRewardOkButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
    RankRewardOkButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
    RuleButton:setText(GetMultiLang("ml_PVEBattleRankWindow&&rule_title"))

    MainWindow_RewardView_DailyRewardInfo_BangZhu:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&DailyRewardTag1"))
	MainWindow_RewardView_DailyRewardInfo_FuBangZhu:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&DailyRewardTag2"))
	MainWindow_RewardView_DailyRewardInfo_BangZhong:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&DailyRewardTag3"))

	MainWindow_RewardView_RankRewardInfo_FirstLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&RankRewardTag1"))
	MainWindow_RewardView_RankRewardInfo_SecondLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&RankRewardTag2"))
	MainWindow_RewardView_RankRewardInfo_OtherLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&RankRewardTag3"))

	MainWindow_SignUpView_SignUpInfo_AllianceRank:setText(GetMultiLang("ml_Arena&&Rank"))
	MainWindow_SignUpView_SignUpInfo_AllianceName:setText(GetMultiLang("ml_EndBattleWindow&&allianceOpen"))
	MainWindow_SignUpView_SignUpInfo_Count:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&PutOnCount"))

	RulePanelTitle:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&RuleTitle"))

	MainWindow_RewardView_PagingView_RankReward_title:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&RankReward"))
	MainWindow_RewardView_PagingView_DailyReward_title:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&DailyReward"))

	for i=1,8 do
		RulePanelRuleRich:rtAppendText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&Rule"..i).."\n", "Default-24", 24, FONT_COLOR_WHITE, nil)
	end
	
	for i,v in ipairs(CastleView) do
		v.SignUpMarkLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&registered"))
	end

	if useCastle9View then
		for i,v in ipairs(Castle9View) do
			v.SignUpMarkLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&registered"))
		end
	end
	
	for i,v in ipairs(DailyRewardButtonView) do
		v:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&GetReward"))
	end
end

function OnGoBackButtonPressed()
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end
-- 获取城池战信息
function GetAllCastleStatus()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getAllCityInfo"
    requestData[2] = {index}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetAllCastleStatusCallBack", 1)
end

function GetAllCastleStatusCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW GetAllCastleStatusCallBack " .. dataJson)
        AllCastleStatusData = json4lua_decode(dataJson)
        if AllCastleStatusData.alliance.id == "0" then -- tbd
        	AllCastleStatusData.alliance = {}
        end
		if useCastle9View then
			UpdateCastle9Views()
		else
        	UpdateCastleViews()
		end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- 更新城池的显示信息
function UpdateCastleViews()
	local index = 0
	for k,v in pairs(AllCastleStatusData.city) do
		index = tonumber(k)
		if next(v) == nil then
			CastleView[index].name:setHide(true)
			CastleView[index].nameBg:setHide(true)
		else
			CastleView[index].name:setHide(false)
			CastleView[index].name:setText(v.name)
			CastleView[index].nameBg:setHide(false)
		end
		
	end
	if AllCastleStatusData.alliance.id ~= nil then
		CastleView[tonumber(AllCastleStatusData.alliance.id)].SignUpMark:setHide(false)
		CastleView[tonumber(AllCastleStatusData.alliance.id)].SignUpMarkLabel:setHide(false)
	end
end

-- 更新城池的显示信息
function UpdateCastle9Views()
	local index = 0
	for k,v in pairs(AllCastleStatusData.city) do
		index = tonumber(k)
		if next(v) == nil then
			Castle9View[index].name:setHide(true)
			Castle9View[index].nameBg:setHide(true)
		else
			Castle9View[index].name:setHide(false)
			Castle9View[index].name:setText(v.name)
			Castle9View[index].nameBg:setHide(false)
		end
		
	end
	if AllCastleStatusData.alliance.id ~= nil then
		Castle9View[tonumber(AllCastleStatusData.alliance.id)].SignUpMark:setHide(false)
		Castle9View[tonumber(AllCastleStatusData.alliance.id)].SignUpMarkLabel:setHide(false)
	end
end

-- 点击一个城池
function OnSelectCastleClick(self)
	CurrentSelectCastle = tonumber(self:getTag())
	GetOneCastleInfo(CurrentSelectCastle)
end

function OnSelectCastle9Click(self)
	CurrentSelectCastle = tonumber(self:getTag())
	GetOneCastleInfo(CurrentSelectCastle)
end

-- 获取一个城池的城池的信息，报名信息，捐献信息等
function GetOneCastleInfo(index)
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getCityInfo"
    requestData[2] = {index}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetOneCastleInfoCallBack", 1)
end

function GetOneCastleInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW GetOneCastleInfoCallBack " .. dataJson)
        CurrentCastleInfo = json4lua_decode(dataJson)
        ShowSignUpfoView(CurrentSelectCastle)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
-- 报名
function SendSignUp()
	-- 只有相应的职位才能报名 帮助，副帮主
	local userPost = GetUserAlliancePost()
	if userPost == nil then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCreateWindow&&noAlliance") , 1.0)
		return
	elseif not(userPost == BangZhuPost or userPost == FuBangZhuPost) then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&JustBangZhuSignUp"), 1.0)
		return
	end

	if IsSundayTime() == true then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&InBattleTime"), 1.0)
		return
	end

	local allianceExp = GetDataCenterInfoTool("UserArchive&&alliance_info&&xp")
	if allianceExp == nil then
		allianceExp = 0
	end
	-- Modified by ChrisHoo Begin
	-- for MKH3 
	-- --XCLOG("OK in CityBattle.cityBattleCheckIn Debug 111");
	-- if GetMKHClientID ~= nil and GetMKHClientID() == "83327799100840" then 
		--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 112 tostring(CurrentSelectCastle):" .. tostring(CurrentSelectCastle));
		local cityBattleInfoConfig = CityBattleRewardConfig[tostring(CurrentSelectCastle)]
		--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 113 sz:" .. tostring(cityBattleInfoConfig.startZone));
		--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 113 ez:" .. tostring(cityBattleInfoConfig.endZone));
		if cityBattleInfoConfig.startZone ~= nil and cityBattleInfoConfig.endZone ~= nil then
			if cityBattleInfoConfig.startZone ~= 0 or cityBattleInfoConfig.endZone ~= 0 then
				--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 114");
				local zoneID = GetZoneId()
				--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 115 zoneID:" .. tostring(zoneID));
				if zoneID < cityBattleInfoConfig.startZone or zoneID > cityBattleInfoConfig.endZone then
					--XCLOG("OK in CityBattle.cityBattleCheckIn Debug 120");
					ShowFloatMessageGroup("Thành trì này chỉ dành cho server " .. tostring(cityBattleInfoConfig.startZone) .. "-" .. tostring(cityBattleInfoConfig.endZone) .. ".", 1.0)
					return
				end
			end
		end
	-- end
	-- Modified by ChrisHoo End

	local currentCityConfig = CityBattleRewardConfig[""..CurrentSelectCastle]
	local allianceLevel = GetAllianceLevelCapacityByXp(allianceExp)
	if allianceLevel >= currentCityConfig.allianceLevel then
		MainWindow:setEnable(false)
		local requestData = {}
	    requestData[1] = "CityBattle.cityBattleCheckIn"
	    requestData[2] = {CurrentSelectCastle}
	    local requestDataJsonStr = json4lua_encode(requestData)
	    sendBackEndRequest(thisGroup, requestDataJsonStr, "SendSignUpCallBack", 1)
	else
		ShowFloatMessageGroup(GetMultiLang2("ml_AllianceCrossServerCastlePKWindow&&GoToUpAllianceLevel", 1, currentCityConfig.allianceLevel), 1.0)
	end
end

function SendSignUpCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW SnedCallBack " .. dataJson)
        local callbackData = json4lua_decode(dataJson)
        if callbackData.flag == nil or callbackData.flag == 0 then
        	AllCastleStatusData.alliance = callbackData.alliance
	        CurrentCastleInfo = callbackData.allAlliances
	        ShowSignUpfoView(CurrentSelectCastle)
	    else
	    	ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&CheckInFailure"), 1.0)
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- 显示报名详情
function ShowSignUpfoView(index)
	SignUpView:setHide(false)
	UpdateSignUpListView()
end

function HideSignUpfoView()
	SignUpView:setHide(true)
end

-- 更新报名列表
function UpdateSignUpListView()
	local dataCount = #CurrentCastleInfo
	ListViewCurrentY = 0
	for i = 1,dataCount do
		AddAllianceSignUpInfoToList(i, CurrentCastleInfo[i])
		ListViewCurrentY = ListViewCurrentY + ListViewHight + ListViewOffY
	end
	for i = dataCount + 1,#SignUpListView do
		SignUpListView[i].baseView:setY(0)
		SignUpListView[i].baseView:setHide(true)
	end

	if dataCount > 0 then
		HideBlankPromptView()
	else
		ShowBlankPromptView()
	end

	UpdateSelfSignUpInfoView()

	SignUpInfoList:setSize(SignUpInfoList:getWidth(), SignUpInfoList:getHeight())
end

-- 添加报名到列表里
function AddAllianceSignUpInfoToList(index, data)
	local bgSrc = ListViewBg[data.rank]
	if bgSrc == nil then
		bgSrc = ListViewBg[#ListViewBg]
	end

	local rankIconSrc = RankIconSrc[data.rank]
	if rankIconSrc == nil then
		rankIconSrc = RankIconSrc[#RankIconSrc]
	end

	if SignUpListView[index] == nil then
		local baseView 		= AddView(SignUpInfoList, tostring(index), ListViewCurrentX, ListViewCurrentY, ListViewWidth, ListViewHight, false, false)
		local bg 			= AddImageView(baseView, "bg", 0, 0, ListViewWidth, ListViewHight, false, false, false, bgSrc)
		local rankIcon 		= AddImageView(baseView, "rankIcon", 36, 18, 44, 44, false, false, false, rankIconSrc)
		local rank 			= AddLabelView(baseView, "allianceName", 36, 18, 44, 44, AlignCenter, "Default-24", 24, "ffffffff", false, tostring(data.rank))
		local allianceName 	= AddLabelView(baseView, "allianceName", 150, 25, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, tostring(data.name) )
		local count 		= AddLabelView(baseView, "count", 290, 25, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, tostring(data.point))
		
		SignUpListView[index] 				= {}
		SignUpListView[index].baseView 		= baseView
		SignUpListView[index].bg 			= bg
		SignUpListView[index].rankIcon 		= rankIcon
		SignUpListView[index].rank 			= rank
		SignUpListView[index].allianceName 	= allianceName
		SignUpListView[index].count 		= count
	else
		SignUpListView[index].baseView:setHide(false)
		SignUpListView[index].baseView:setY(ListViewCurrentY)
		SignUpListView[index].bg:setImage(bgSrc)
		SignUpListView[index].rankIcon:setImage(rankIconSrc)
		SignUpListView[index].rank:setText(tostring(data.rank))
		SignUpListView[index].allianceName:setText(tostring(data.name))
		SignUpListView[index].count:setText(tostring(data.point))
	end
end
-- 显示空包的报名列表
function ShowBlankPromptView()
	SignUpInAllianceRank:setHide(true)
    SignUpInAllianceName:setHide(true)
    SignUpInCount:setHide(true)
	BlankPromptView:setHide(false)
end

function HideBlankPromptView()
	SignUpInAllianceRank:setHide(false)
    SignUpInAllianceName:setHide(false)
    SignUpInCount:setHide(false)
	BlankPromptView:setHide(true)
end
-- 更新本帮派的帮名详情
function UpdateSelfSignUpInfoView()
	if next(AllCastleStatusData.alliance) == nil then
		SelfSignUpInfoBaseView:setHide(true)
		SignUpBtn:setHide(false)
		GoToBattleButton:setHide(true)
		SelectErrorPrompt:setHide(true)
	elseif tonumber(AllCastleStatusData.alliance.id) == CurrentSelectCastle then
		if AllCastleStatusData.alliance.rank == nil then
			AllCastleStatusData.alliance.rank = 1
		end
		SelfSignUpInfoBaseView:setHide(false)
		local rankIconSrc = RankIconSrc[AllCastleStatusData.alliance.rank]
		if rankIconSrc == nil then
			rankIconSrc = RankIconSrc[#RankIconSrc]
		end
		SelfSignUpInfoAllainceIcon:setImage(rankIconSrc) -- tbd
	    SelfSignUpInfoRank:setText(tostring(AllCastleStatusData.alliance.rank))
	    SelfSignUpInfoName:setText(tostring(AllCastleStatusData.alliance.name))
	    SelfSignUpInfoCount:setText(tostring(AllCastleStatusData.alliance.point))
	    SignUpBtn:setHide(true)
	    GoToBattleButton:setHide(false)
	    SelectErrorPrompt:setHide(true)
	else
		SelfSignUpInfoBaseView:setHide(true)
		SignUpBtn:setHide(true)
		GoToBattleButton:setHide(true)
		SelectErrorPrompt:setHide(false)
		SelectErrorPrompt:rtClear()
		SelectErrorPrompt:rtAppendText(GetMultiLang2("ml_AllianceCrossServerCastlePKWindow&&SelectRrror", 1, AllCastleStatusData.alliance.id), "Default-24", 24, FONT_COLOR_WHITE, nil) --tbd
	end
end
-- 分页按钮事件
function OnPageBtnClick(self)
	local index = tonumber(self:getTag())
	for i,v in ipairs(RewardPageButtonView) do
		if i == index then
			v.bg:setHide(true)
			v.onBg:setHide(false)
			v.rewardView:setHide(false)
		else
			v.bg:setHide(false)
			v.onBg:setHide(true)
			v.rewardView:setHide(true)
		end
	end
end

function ShowRewardView()
	RewardView:setHide(false)
	UpdateRewardItem()
end

function HideRewardView()
	RewardView:setHide(true)
end
-- 更新奖励
function UpdateRewardItem()
	local currentCastleReward = CityBattleRewardConfig[""..CurrentSelectCastle]
	local index = 1
	for rewardId,reward in ipairs(currentCastleReward.allianceReward) do
		ItemViewCurrentX = 0
		index = 1
		if RewardItemView[KDailyRewardIndex][rewardId] == nil then
			RewardItemView[KDailyRewardIndex][rewardId] = {}
		end
		for k,v in pairs(reward.items) do
			if RewardItemView[KDailyRewardIndex][rewardId][index] == nil then
				RewardItemView[KDailyRewardIndex][rewardId][index] = AddItemViewToBaseView(DailyRewardListView[rewardId], ItemViewCurrentX, ItemViewCurrentY, ItemViewWidth, ItemViewHight, v, k)
			else
				UpdateItemView(RewardItemView[KDailyRewardIndex][rewardId][index], v, k)
			end
			index = index + 1
			ItemViewCurrentX = ItemViewCurrentX + ItemViewWidth + ItemViewCurrentOffX
		end
	end

	for rewardId,reward in ipairs(currentCastleReward.rankReward) do
		ItemViewCurrentX = 0
		index = 1
		if RewardItemView[KRankRewardIndex][rewardId] == nil then
			RewardItemView[KRankRewardIndex][rewardId] = {}
		end
		for k,v in pairs(reward.items) do
			if RewardItemView[KRankRewardIndex][rewardId][index] == nil then
				RewardItemView[KRankRewardIndex][rewardId][index] = AddItemViewToBaseView(RankRewardListView[rewardId], ItemViewCurrentX, ItemViewCurrentY, ItemViewWidth, ItemViewHight, v, k)
			else
				UpdateItemView(RewardItemView[KRankRewardIndex][rewardId][index], v, k)
			end
			index = index + 1
			ItemViewCurrentX = ItemViewCurrentX + ItemViewWidth + ItemViewCurrentOffX
		end
	end
end
-- 更新奖励领取按钮状态
function UpdateRewardButtonView()
	for i,v in ipairs(DailyRewardButtonView) do
		v:setStateImage(0, "png/ui/generalButtons/doMagic_on.png")
		v:setTextColor("ff545454")
	end
	local userPost = GetUserAlliancePost()
	if userPost ~= nil then
		if userPost == ZhangLangPost then
			userPost = FuBangZhuPost
		end
		if userPost == BangZhuPost and CastleBattleData.isAllianceReward == kFalse then
			DailyRewardButtonView[1]:setTextColor("ffffffff")
			DailyRewardButtonView[1]:setStateImage(0, "png/ui/generalButtons/doMagic.png")
		elseif userPost == FuBangZhuPost and CastleBattleData.isAllianceReward == kFalse then
			DailyRewardButtonView[2]:setTextColor("ffffffff")
			DailyRewardButtonView[2]:setStateImage(0, "png/ui/generalButtons/doMagic.png")
		elseif CastleBattleData.isAllianceReward == kFalse then
			DailyRewardButtonView[3]:setTextColor("ffffffff")
			DailyRewardButtonView[3]:setStateImage(0, "png/ui/generalButtons/doMagic.png")
		end
	end
end
-- 领取奖励
function OnSendGetRewardClick(self)
	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
	if weekday == 1 then
        ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&GetRewardTimeError"), 1.0)
        return
	end
    if hour < 6 or hour >= 22 then
        ShowFloatMessageGroup("Vui lòng nhận quà từ 6:00 - 22:00", 1.0)
        return
    end

	--XCLOG("OnSendGetRewardClick: "..tostring(CurrentSelectCastle))
	local post = tonumber(self:getTag())
	local userPost = GetUserAlliancePost()
	if userPost == nil then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCreateWindow&&noAlliance"), 1.0)
	elseif CastleBattleData.isAllianceReward == kFalse then -- tbd
		if userPost == ZhangLangPost then
			userPost = FuBangZhuPost
		end
		local currentPlayerAllianceID = GetDataCenterInfoTool("UserArchive&&user_alliance&&allianceId")
		if AllCastleStatusData.city[""..CurrentSelectCastle].allianceId ~= nil and AllCastleStatusData.city[""..CurrentSelectCastle].allianceId == currentPlayerAllianceID then
			if post == userPost then
				GetDailyRewardRequest(post)
			elseif post ~= BangZhuPost and post ~= FuBangZhuPost and userPost ~= BangZhuPost and userPost ~= FuBangZhuPost then
				GetDailyRewardRequest(post)
			end
		else
			ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&NotWin"), 1.0)
		end
	end
end

function GetDailyRewardRequest(post)
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.cityBattleDrawDailyRewards"
    requestData[2] = {CurrentSelectCastle}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetDailyRewardCallBack", 1)
end

function GetDailyRewardCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW GetDailyRewardCallBack " .. dataJson)
        local callbackData = json4lua_decode(dataJson)
        local rewardsStr = GetRewardsString(json4lua_encode(callbackData.rewards))
        local bos = ByteArrayOutputStream()
        bos:writeUTF8(rewardsStr)
        local bis = OutputStreamToInputStream(bos)
        sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        CastleBattleData.isAllianceReward = kTrue
        UpdateRewardButtonView()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
-- 显示投放
function ShowPutOnView()
	GetAlliancePutOnInfo()
end

function GetAlliancePutOnInfo()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.cityBattleAllianceInfo"
    requestData[2] = {CurrentSelectCastle}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetAlliancePutOnInfoCallBack", 1)
end

function GetAlliancePutOnInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW SendPutOnCallBack " .. dataJson)
        CurrentAlliancePutOnInfo = json4lua_decode(dataJson)
        if CurrentAlliancePutOnInfo.players == nil then
			ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&BlankPutOn"), 1.0) 
			MainWindow:setEnable(true)
			return
		end
        UpdatePutOnListView()
        PutOnView:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function HidePutOnView()
	PutOnView:setHide(true)
end
-- 更新投放详情
function UpdatePutOnListView()
	local count = 1
	PutOnListCurrentY = 0
	if CurrentAlliancePutOnInfo.players == nil then
		CurrentAlliancePutOnInfo.players = {}
	end
	for k,v in pairs(CurrentAlliancePutOnInfo.players) do
		UpdateOnePutOnInfo(count,v)
		PutOnListCurrentY = PutOnListCurrentY + PutOnListHight + PutOnListCurrentOffY
		count = count + 1
	end
	for i=count,#PutOnItemsViewTable do
		PutOnItemsViewTable[i].baseView:setHide(true)
		PutOnItemsViewTable[i].baseView:setY(0)
	end
	PutOnList:setSize(PutOnList:getWidth(), PutOnList:getHeight())
end

function UpdateOnePutOnInfo(index, data)
	if PutOnItemsViewTable[index] == nil then
		local baseView = AddView(PutOnList, tostring(index), PutOnListCurrentX, PutOnListCurrentY, PutOnListWidth, PutOnListHight, false, false)
		local bg = AddImageView(baseView, "bg", 0, 0, PutOnListWidth, PutOnListHight, false, false, false, "png/ui/windows/AllianceHallWindow/gang_list_bg.png")
		local cardResID = GetDataCenterInfoTool("card_base&&" .. data.currLeader, "resID2")
		local cardTalent = GetDataCenterInfoTool("card_base&&" .. data.currLeader, "talent")
		local bgUrl, frameUrl = GetCardFrameByQuality( cardTalent )
		local cardImage = "png/role/" .. RoleResIDFilter(cardResID) .. "/portrait/3.png"

		local heroBg = AddImageView(baseView, "bg", 12, 12, 72, 72, false, false, false, bgUrl)
		local hero = AddImageView(baseView, "hero", 14, 14, 68, 68, false, false, false, cardImage)
		local frame = AddImageView(baseView, "frame", 12, 12, 72, 72, false, false, false, frameUrl)

		local name = AddLabelView(baseView, "name", 116, 15, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, data.customName)
		local count = AddLabelView(baseView, "count", 300, 15, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, data.point)
		local post = AddLabelView(baseView, "post", 450, 15, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, GetDataCenterInfoTool("alliance_post&&" .. data.myPost, "name"))

		PutOnItemsViewTable[index] = {}
		PutOnItemsViewTable[index].baseView = baseView
		PutOnItemsViewTable[index].bg = bg
		PutOnItemsViewTable[index].heroBg = heroBg
		PutOnItemsViewTable[index].hero = hero
		PutOnItemsViewTable[index].frame = frame
		PutOnItemsViewTable[index].name = name
		PutOnItemsViewTable[index].count = count
		PutOnItemsViewTable[index].post = post
	else
		local ViewTable = PutOnItemsViewTable[index]
		ViewTable.baseView:setHide(false)
		ViewTable.baseView:setY(PutOnListCurrentY)

		local cardResID = GetDataCenterInfoTool("card_base&&" .. data.currLeader, "resID2")
		local cardTalent = GetDataCenterInfoTool("card_base&&" .. data.currLeader, "talent")
		local bgUrl, frameUrl = GetCardFrameByQuality( cardTalent )
		local cardImage = "png/role/" .. RoleResIDFilter(cardResID) .. "/portrait/3.png"

		thisGroup:RetainDynamicImage(bgUrl)
		thisGroup:RetainDynamicImage(frameUrl)
		thisGroup:RetainDynamicImage(cardImage)

		ViewTable.heroBg:setImage(bgUrl)
		ViewTable.frame:setImage(frameUrl)
		ViewTable.hero:setImage(cardImage)

		ViewTable.name:setText(data.customName)
		ViewTable.count:setText(data.point)
		ViewTable.post:setText(GetDataCenterInfoTool("alliance_post&&" .. data.myPost, "name"))
	end
end
-- 显示选择投放数量
function ShowSelectCountWindow()
	if JoinAllianceTimeIsCurrentWeek() == false then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&joinTimeError"), 1.0)
		return
	end
	
	if IsSundayTime() == true then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&PutOnEnd"), 1.0)
		return
	end

	CurItemMaxNum = GetGongChengLingCount()
	if CurItemMaxNum > 0 then
		SelectPutOnNumView:setHide(false)
		UpdateSpeedValue(SlideStripMaxX)
	else
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&NotHaveGongChengLing"), 1.0)
	end
end

function HideSelectCountWindow()
	SelectPutOnNumView:setHide(true)
end
-- 获取攻城令的数量
function GetGongChengLingCount()
	local count = 0
	local userItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
	local userItem = {}
	if userItemJson ~= nil then
		userItem = json4lua_decode(userItemJson)
	end
	for k,v in pairs(userItem) do
		if v.itemId == GongChengLingId then
			count = count + v.count
		end
	end
	return count
end

--批量使用  划块移动
function OnSlideSpeedValueSlider(button, value, startX)
    --XCLOG("value ... " .. value)
    --XCLOG("startX ... " .. startX)
    startX = startX - 22
    if (startX <= SlideItemX - 640 or startX >= (SlideItemX + SlideItemW) + 640) then
        return
    end
    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end
    if tmpValue2 < SlideStripMinX + 45 then
        tmpValue2 = SlideStripMinX + 45

    elseif tmpValue2 > SlideStripMaxX + 45 then
        tmpValue2 = SlideStripMaxX + 45
    end
    UpdateSpeedValue(tmpValue2 - 45)
end

--刷新批量使用
function UpdateSpeedValue(value)
    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)
    local curW = value - SlideStripCX
    CurUseNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    UseNum:setText(CurUseNum)
    SlideItemX = value
end

--点击使用按钮
function UseStart()
	SendPutOn(CurUseNum)
end
-- 发送投放接口
function SendPutOn(count)
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.cityBattleNumberIncreased"
    requestData[2] = {CurrentSelectCastle, count}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "SendPutOnCallBack", 1)
end

function SendPutOnCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW SendPutOnCallBack " .. dataJson)
        local callbackData = json4lua_decode(dataJson)
        CurrentCastleInfo = callbackData.allAlliances
        AllCastleStatusData.alliance.point = callbackData.point
        AllCastleStatusData.alliance.rank = callbackData.rank
        UpdateSignUpListView()
        UpdateSelfSignUpInfoView()
        UseCancel()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--取消使用
function UseCancel()
    SelectPutOnNumView:setHide(true)
end

--批量使用  到最大数量
function GoToMaxNum()
    UpdateSpeedValue(SlideStripMaxX)
end
-- 进入战场
function OnGoToBattleWindow() 
	local currentTime = DataCenterGetServerTime()
	if currentTime > CityBattleTime.start_time and currentTime < CityBattleTime.end_time then
		GetInCastlePKAlliance()
	else
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&ValidTime"), 1.0)
	end
end
-- 获取当前可以Pk的帮派
function GetInCastlePKAlliance()
	if JoinAllianceTimeIsCurrentWeek() == false then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&joinTimeError"), 1.0)
		return
	end
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getCityInfo"
    requestData[2] = {CurrentSelectCastle, KDataTypeInCastlePKAlliance}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetInCastlePKAllianceCallBack", 1)
end

function GetInCastlePKAllianceCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        --XCLOG("OK SHOW GetInCastlePKAllianceCallBack " .. dataJson)
        local currentPlayerAllianceID = GetDataCenterInfoTool("UserArchive&&user_alliance&&allianceId")
        local callbackData = json4lua_decode(dataJson)
        local inCastlePK = false
        for i,v in ipairs(callbackData) do
        	if v.allianceId == currentPlayerAllianceID then
        		inCastlePK = true
        		break
        	end
        end
        if inCastlePK == true then
        	SendSelectCastle()
        	ShowWindowByName("AllianceCrossServerCastlePKWindow", true)
        else
        	ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&OutOfPhase"), 1.0)
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- 发送选择的城池
function SendSelectCastle()
	local bos = ByteArrayOutputStream()
    bos:writeInt(CurrentSelectCastle)
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_SEND_CASTLE_ID, bis , "AllianceCrossServerCastlePKWindow",true)
end

function ShowRulePanelView()
	RulePanelView:setHide(false)
end

function HideRulePanelView()
	RulePanelView:setHide(true)
end

function UpdateOpenTime()
	OpenTimeLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&openTime"))
end

--转化奖励数据格式
function GetRewardsString(str)
	--XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end

-- tbd 加入帮派时间判断
function JoinAllianceTimeIsCurrentWeek() -- 判断加入帮派时间满一周
	local joinTime = GetDataCenterInfoTool("UserArchive&&user_alliance&&joinTime")
	if joinTime == nil then
		joinTime = 0
	end
	local currentTime = DataCenterGetServerTime()
	if currentTime > (joinTime + OneWeekTimeSecond) then
		return true
	else
		return false
	end
end

-- 判断是否是周日
function IsSundayTime() 
	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
	if weekday == 1 then
		return true
	else
		return false
	end
end
-- 获取自己在帮派中的职位
function GetUserAlliancePost()
	local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    local ProxyId
    if ProxyjsonStr == nil or GetAllianceProxyBangzhuChannels() == false then
        ProxyId = 0
    else
        ProxyId = json4lua_decode(ProxyjsonStr)
    end
    local uidJson = DataCenterGetCustomData("user_num_uid")
    local userUid = json4lua_decode(uidJson)
    if tonumber(ProxyId) == tonumber(userUid) then
    	return BangZhuPost
    end
	local myPost = GetDataCenterInfoTool("UserArchive&&user_alliance&&myPost")
	return myPost
end

