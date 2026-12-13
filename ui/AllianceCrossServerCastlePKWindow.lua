-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1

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

HeroPlatformImage = {}
HeroPlatformImage[1] = "png/arena/01.png"
HeroPlatformImage[2] = "png/arena/02.png"
HeroPlatformImage[3] = "png/arena/03.png"
HeroPlatformImage[4] = "png/arena/04.png"
HeroPlatformImage[5] = "png/arena/05.png"

HeroPlatformSize = {}
HeroPlatformSize[1] = {240,182,119,72}
HeroPlatformSize[2] = {203,141,100,36}
HeroPlatformSize[3] = {193,133,96,33}
HeroPlatformSize[4] = {166,121,82,33}
HeroPlatformSize[5] = {165,106,85,36}

HeroPlatformViewWidth = 240
HeroPlatformViewHeight = 240

ListViewBg = {}
ListViewBg[1] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/ChampionRankBg.png"
ListViewBg[2] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/ThirdRunnerRankBg.png"
ListViewBg[3] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RunnerUpRankBg.png"
ListViewBg[4] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RankBg.png"

RankIconSrc = {}
RankIconSrc[1] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RankIcon1.png"
RankIconSrc[2] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RankIcon2.png"
RankIconSrc[3] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RankIcon3.png"
RankIconSrc[4] = "png/ui/windows/AllianceCrossServerCastlePKWindow/SignIn/RankIcon4.png"

RankListView = {}
ListViewWidth = 543
ListViewHight = 81
ListViewCurrentX = 0
ListViewCurrentY = 0
ListViewOffY = 6

NotesListView = {}
NotesViewWidth = 546
NotesViewHight = 70
NotesViewCurrentX = 0
NotesViewCurrentY = 0
NotesViewOffY = 5


CurrentSelectCastle = 1

CurrentAllOpponentData = {}

UserUid = 0

AllianceCrossServerBattleCount = 20

BattleNotesData = {}

CityBattleTime = {}
CastleBattleData = {}

CurrentTime = nil
EnergyDataTimer = nil

AllainceRankViewCount = 4

CurrentSelectOpponent = 1
ThisGroupDynamicImageTable = {}

KTenMin = 10


KDataTypeRankData = 1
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
	sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame")
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	RegisTimer()
	GetAllOpponentData()
	-- UpdateHeroView()
end

function onHide()
	DeleteHeroView()
	HideSelectBattleView()
	DisaTimer()
end

function onLoad()
	GeneralInitialization()
	InitXmlMultiLang()
end

function onEvent(msgid, is)
	if msgid == EVENT_SEND_CASTLE_ID then
		CurrentSelectCastle = is:readInt()
	end
end

function GeneralInitialization()
	ActionParserInitialization()

	DefendHeroView = {}
	DefendHeroView[1] 			= {}
	DefendHeroView[1].baseView 	= MainWindow_HeroView_HeroView1
	DefendHeroView[1].Platform 	= MainWindow_HeroView_HeroView1_Platform
	DefendHeroView[1].heroView 	= MainWindow_HeroView_HeroView1_Hero
	DefendHeroView[1].rank 		= MainWindow_HeroView_HeroView1_Rank
	DefendHeroView[1].brief 	= MainWindow_HeroView_HeroView1_Brief

	DefendHeroView[2] = {}
	DefendHeroView[2].baseView 	= MainWindow_HeroView_HeroView2
	DefendHeroView[2].Platform 	= MainWindow_HeroView_HeroView2_Platform
	DefendHeroView[2].heroView 	= MainWindow_HeroView_HeroView2_Hero
	DefendHeroView[2].rank 		= MainWindow_HeroView_HeroView2_Rank
	DefendHeroView[2].brief 	= MainWindow_HeroView_HeroView2_Brief

	DefendHeroView[3] = {}
	DefendHeroView[3].baseView 	= MainWindow_HeroView_HeroView3
	DefendHeroView[3].Platform 	= MainWindow_HeroView_HeroView3_Platform
	DefendHeroView[3].heroView 	= MainWindow_HeroView_HeroView3_Hero
	DefendHeroView[3].rank 		= MainWindow_HeroView_HeroView3_Rank
	DefendHeroView[3].brief 	= MainWindow_HeroView_HeroView3_Brief

	DefendHeroView[4] = {}
	DefendHeroView[4].baseView 	= MainWindow_HeroView_HeroView4
	DefendHeroView[4].Platform 	= MainWindow_HeroView_HeroView4_Platform
	DefendHeroView[4].heroView 	= MainWindow_HeroView_HeroView4_Hero
	DefendHeroView[4].rank 		= MainWindow_HeroView_HeroView4_Rank
	DefendHeroView[4].brief 	= MainWindow_HeroView_HeroView4_Brief

	DefendHeroView[5] = {}
	DefendHeroView[5].baseView 	= MainWindow_HeroView_HeroView5
	DefendHeroView[5].Platform 	= MainWindow_HeroView_HeroView5_Platform
	DefendHeroView[5].heroView 	= MainWindow_HeroView_HeroView5_Hero
	DefendHeroView[5].rank 		= MainWindow_HeroView_HeroView5_Rank
	DefendHeroView[5].brief 	= MainWindow_HeroView_HeroView5_Brief

	DefendHeroView[6] = {}
	DefendHeroView[6].baseView 	= MainWindow_HeroView_HeroView6
	DefendHeroView[6].Platform 	= MainWindow_HeroView_HeroView6_Platform
	DefendHeroView[6].heroView 	= MainWindow_HeroView_HeroView6_Hero
	DefendHeroView[6].rank 		= MainWindow_HeroView_HeroView6_Rank
	DefendHeroView[6].brief 	= MainWindow_HeroView_HeroView6_Brief


	OurTeamView = {}
	OurTeamView[1] = {}
	OurTeamView[1].baseView 	= MainWindow_OpponentInfo_OurTeam_1
	OurTeamView[1].bg 			= MainWindow_OpponentInfo_OurTeam_1_Bg
	OurTeamView[1].heroBg 		= MainWindow_OpponentInfo_OurTeam_1_HeroBg
	OurTeamView[1].card 		= MainWindow_OpponentInfo_OurTeam_1_Card
	OurTeamView[1].frame 		= MainWindow_OpponentInfo_OurTeam_1_Frame
	OurTeamView[1].element 		= MainWindow_OpponentInfo_OurTeam_1_Element
	OurTeamView[1].leaderMark 	= MainWindow_OpponentInfo_OurTeam_1_LeaderMark

	OurTeamView[2] = {}
	OurTeamView[2].baseView 	= MainWindow_OpponentInfo_OurTeam_2
	OurTeamView[2].bg 			= MainWindow_OpponentInfo_OurTeam_2_Bg
	OurTeamView[2].heroBg 		= MainWindow_OpponentInfo_OurTeam_2_HeroBg
	OurTeamView[2].card 		= MainWindow_OpponentInfo_OurTeam_2_Card
	OurTeamView[2].frame 		= MainWindow_OpponentInfo_OurTeam_2_Frame
	OurTeamView[2].element 		= MainWindow_OpponentInfo_OurTeam_2_Element
	OurTeamView[2].leaderMark 	= MainWindow_OpponentInfo_OurTeam_2_LeaderMark

	OurTeamView[3] = {}
	OurTeamView[3].baseView 	= MainWindow_OpponentInfo_OurTeam_3
	OurTeamView[3].bg 			= MainWindow_OpponentInfo_OurTeam_3_Bg
	OurTeamView[3].heroBg 		= MainWindow_OpponentInfo_OurTeam_3_HeroBg
	OurTeamView[3].card 		= MainWindow_OpponentInfo_OurTeam_3_Card
	OurTeamView[3].frame 		= MainWindow_OpponentInfo_OurTeam_3_Frame
	OurTeamView[3].element 		= MainWindow_OpponentInfo_OurTeam_3_Element
	OurTeamView[3].leaderMark 	= MainWindow_OpponentInfo_OurTeam_3_LeaderMark

	OurTeamView[4] = {}
	OurTeamView[4].baseView 	= MainWindow_OpponentInfo_OurTeam_4
	OurTeamView[4].bg 			= MainWindow_OpponentInfo_OurTeam_4_Bg
	OurTeamView[4].heroBg 		= MainWindow_OpponentInfo_OurTeam_4_HeroBg
	OurTeamView[4].card 		= MainWindow_OpponentInfo_OurTeam_4_Card
	OurTeamView[4].frame 		= MainWindow_OpponentInfo_OurTeam_4_Frame
	OurTeamView[4].element 		= MainWindow_OpponentInfo_OurTeam_4_Element
	OurTeamView[4].leaderMark 	= MainWindow_OpponentInfo_OurTeam_4_LeaderMark

	OurTeamView[5] = {}
	OurTeamView[5].baseView 	= MainWindow_OpponentInfo_OurTeam_5
	OurTeamView[5].bg 			= MainWindow_OpponentInfo_OurTeam_5_Bg
	OurTeamView[5].heroBg 		= MainWindow_OpponentInfo_OurTeam_5_HeroBg
	OurTeamView[5].card 		= MainWindow_OpponentInfo_OurTeam_5_Card
	OurTeamView[5].frame 		= MainWindow_OpponentInfo_OurTeam_5_Frame
	OurTeamView[5].element 		= MainWindow_OpponentInfo_OurTeam_5_Element
	OurTeamView[5].leaderMark 	= MainWindow_OpponentInfo_OurTeam_5_LeaderMark


	EnemyTeamView = {}
	EnemyTeamView[1] = {}
	EnemyTeamView[1].baseView 	= MainWindow_OpponentInfo_EnemyTeam_1
	EnemyTeamView[1].bg 		= MainWindow_OpponentInfo_EnemyTeam_1_Bg
	EnemyTeamView[1].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_1_HeroBg
	EnemyTeamView[1].card 		= MainWindow_OpponentInfo_EnemyTeam_1_Card
	EnemyTeamView[1].frame 		= MainWindow_OpponentInfo_EnemyTeam_1_Frame
	EnemyTeamView[1].element 	= MainWindow_OpponentInfo_EnemyTeam_1_Element
	EnemyTeamView[1].leaderMark = MainWindow_OpponentInfo_EnemyTeam_1_LeaderMark

	EnemyTeamView[2] = {}
	EnemyTeamView[2].baseView 	= MainWindow_OpponentInfo_EnemyTeam_2
	EnemyTeamView[2].bg 		= MainWindow_OpponentInfo_EnemyTeam_2_Bg
	EnemyTeamView[2].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_2_HeroBg
	EnemyTeamView[2].card 		= MainWindow_OpponentInfo_EnemyTeam_2_Card
	EnemyTeamView[2].frame 		= MainWindow_OpponentInfo_EnemyTeam_2_Frame
	EnemyTeamView[2].element 	= MainWindow_OpponentInfo_EnemyTeam_2_Element
	EnemyTeamView[2].leaderMark = MainWindow_OpponentInfo_EnemyTeam_2_LeaderMark

	EnemyTeamView[3] = {}
	EnemyTeamView[3].baseView 	= MainWindow_OpponentInfo_EnemyTeam_3
	EnemyTeamView[3].bg 		= MainWindow_OpponentInfo_EnemyTeam_3_Bg
	EnemyTeamView[3].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_3_HeroBg
	EnemyTeamView[3].card 		= MainWindow_OpponentInfo_EnemyTeam_3_Card
	EnemyTeamView[3].frame 		= MainWindow_OpponentInfo_EnemyTeam_3_Frame
	EnemyTeamView[3].element 	= MainWindow_OpponentInfo_EnemyTeam_3_Element
	EnemyTeamView[3].leaderMark = MainWindow_OpponentInfo_EnemyTeam_3_LeaderMark

	EnemyTeamView[4] = {}
	EnemyTeamView[4].baseView 	= MainWindow_OpponentInfo_EnemyTeam_4
	EnemyTeamView[4].bg 		= MainWindow_OpponentInfo_EnemyTeam_4_Bg
	EnemyTeamView[4].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_4_HeroBg
	EnemyTeamView[4].card 		= MainWindow_OpponentInfo_EnemyTeam_4_Card
	EnemyTeamView[4].frame 		= MainWindow_OpponentInfo_EnemyTeam_4_Frame
	EnemyTeamView[4].element 	= MainWindow_OpponentInfo_EnemyTeam_4_Element
	EnemyTeamView[4].leaderMark = MainWindow_OpponentInfo_EnemyTeam_4_LeaderMark

	EnemyTeamView[5] = {}
	EnemyTeamView[5].baseView 	= MainWindow_OpponentInfo_EnemyTeam_5
	EnemyTeamView[5].bg 		= MainWindow_OpponentInfo_EnemyTeam_5_Bg
	EnemyTeamView[5].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_5_HeroBg
	EnemyTeamView[5].card 		= MainWindow_OpponentInfo_EnemyTeam_5_Card
	EnemyTeamView[5].frame 		= MainWindow_OpponentInfo_EnemyTeam_5_Frame
	EnemyTeamView[5].element 	= MainWindow_OpponentInfo_EnemyTeam_5_Element
	EnemyTeamView[5].leaderMark = MainWindow_OpponentInfo_EnemyTeam_5_LeaderMark
	
	EnemyTeamView[6] = {}
	EnemyTeamView[6].baseView 	= MainWindow_OpponentInfo_EnemyTeam_6
	EnemyTeamView[6].bg 		= MainWindow_OpponentInfo_EnemyTeam_6_Bg
	EnemyTeamView[6].heroBg 	= MainWindow_OpponentInfo_EnemyTeam_6_HeroBg
	EnemyTeamView[6].card 		= MainWindow_OpponentInfo_EnemyTeam_6_Card
	EnemyTeamView[6].frame 		= MainWindow_OpponentInfo_EnemyTeam_6_Frame
	EnemyTeamView[6].element 	= MainWindow_OpponentInfo_EnemyTeam_6_Element
	EnemyTeamView[6].leaderMark = MainWindow_OpponentInfo_EnemyTeam_6_LeaderMark

	EnemyLevel 				= MainWindow_OpponentInfo_EnemyTeam_Level
	EnemyName 				= MainWindow_OpponentInfo_EnemyTeam_Name
	EnemyVipLevel 			= MainWindow_OpponentInfo_EnemyTeam_VipLevel
	EnemyAllianceName 		= MainWindow_OpponentInfo_EnemyTeam_OfficialStageName
	EnemyAllianceIcon 		= MainWindow_OpponentInfo_EnemyTeam_OfficialStageToken
	EnemyBattlePointLabel 	= MainWindow_OpponentInfo_EnemyTeam_BattlePointLabel
	EnemyBattlePoint 		= MainWindow_OpponentInfo_EnemyTeam_BattlePoint

	RankView = MainWindow_RankView
	RankList = MainWindow_RankView_InfoView_ListView

	AllianceRankView = {}
	AllianceRankView[1] = {}
	AllianceRankView[1].baseView 		= MainWindow_BattleInfo_BattleInfo1
	AllianceRankView[1].allianceName 	= MainWindow_BattleInfo_BattleInfo1_allianceName
	AllianceRankView[1].point 			= MainWindow_BattleInfo_BattleInfo1_point

	AllianceRankView[2] = {}
	AllianceRankView[2].baseView 		= MainWindow_BattleInfo_BattleInfo2
	AllianceRankView[2].allianceName 	= MainWindow_BattleInfo_BattleInfo2_allianceName
	AllianceRankView[2].point 			= MainWindow_BattleInfo_BattleInfo2_point

	AllianceRankView[3] = {}
	AllianceRankView[3].baseView 		= MainWindow_BattleInfo_BattleInfo3
	AllianceRankView[3].allianceName 	= MainWindow_BattleInfo_BattleInfo3_allianceName
	AllianceRankView[3].point 			= MainWindow_BattleInfo_BattleInfo3_point

	AllianceRankView[4] = {}
	AllianceRankView[4].baseView 		= MainWindow_BattleInfo_BattleInfo4
	AllianceRankView[4].allianceName 	= MainWindow_BattleInfo_BattleInfo4_allianceName
	AllianceRankView[4].point 			= MainWindow_BattleInfo_BattleInfo4_point

	OurRankIcon 		= MainWindow_RankView_InfoView_SelfInfo_Icon
	OurRankRank 		= MainWindow_RankView_InfoView_SelfInfo_Rank -- tbd
	OurRankName 		= MainWindow_RankView_InfoView_SelfInfo_Name
	OurRankAllianceName = MainWindow_RankView_InfoView_SelfInfo_AllianceName
	OurRankCount 		= MainWindow_RankView_InfoView_SelfInfo_Count

	RankTitleRank 			= MainWindow_RankView_InfoView_AllianceRank
	RankTitleName 			= MainWindow_RankView_InfoView_Name
	RankTitleAllianceName 	= MainWindow_RankView_InfoView_AllianceName
	RankTitlePoint 			= MainWindow_RankView_InfoView_Point
	-- 比武记录
	BattleNotesView = MainWindow_BattleNotesView -- tbd

	-- 对手详情
	OpponentInfo 	= MainWindow_OpponentInfo
	RankButton 		= MainWindow_Rank
	RefreshButton 	= MainWindow_Refresh
	NotesButton		= MainWindow_NotesBtn
	RankOkButton 	= MainWindow_RankView_InfoView_OkBtn
	OurTeamInfoDesc = MainWindow_OpponentInfo_OurTeamInfoDesc

	LeftTimesLabel 		= MainWindow_BattleInfo_LeftTimesLabel
	LeftTimes 			= MainWindow_BattleInfo_LeftTimes

	GetSpeedLabel 	= MainWindow_BattleInfo_GetSpeedLabel 
	GetSpeed 		= MainWindow_BattleInfo_GetSpeed
	
	NotesList 			= MainWindow_BattleNotesView_InfoView_ListView

	local userUidJson = DataCenterGetCustomData("user_num_uid")
    UserUid = json4lua_decode(userUidJson)

    CastleBattleData = GetDataCenterInfoTool("UserArchive&&city_battle_data")
    CityBattleTime = GetDataCenterInfoTool("UserArchive&&city_battle_time")

end

function InitXmlMultiLang()
	RankButton:setText(GetMultiLang("ml_HeroAltarWindow&&rank_btn"))
	RefreshButton:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleRefresh"))
	NotesButton:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&BattleNotes"))
	RankOkButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
	EnemyBattlePointLabel:setText(GetMultiLang("ml_Arena&&FightingRating"))
	LeftTimesLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&lastCount"))
	GetSpeedLabel:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&GetPointSpeedDesc"))

	RankTitleRank:setText(GetMultiLang("ml_Arena&&Rank"))
	RankTitleName:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&PlayerName"))
	RankTitleAllianceName:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&Alliance"))
	RankTitlePoint:setText(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&Point"))

	local offX = LeftTimesLabel:getX() + LeftTimesLabel:checkLabelStrWidth(LeftTimesLabel:getText())
	LeftTimes:setX(offX)
	offX = GetSpeedLabel:getX() + GetSpeedLabel:checkLabelStrWidth(GetSpeedLabel:getText())
	GetSpeed:setX(offX)

end
-- 刷新对手
function OnRefreshAllOpponentDataClick()
	DeleteHeroView()
	GetAllOpponentData()
end

-- 获取对手数据
function GetAllOpponentData()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getCityBattleRankInfo"
    requestData[2] = {CurrentSelectCastle}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetAllOpponentDataCallBack", 1)
end

function GetAllOpponentDataCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OK GetAllOpponentDataCallBack " .. tostring(dataJson))
        CurrentAllOpponentData = json4lua_decode(dataJson)
        UpdateHeroView()
        UpdateAllainceRankView()
        UpdateBattleInfo()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
-- 更新帮派排名列表
function UpdateAllainceRankView()
	table.sort(CurrentAllOpponentData.alliancesPoint, SortByPoint)
	for i=1,AllainceRankViewCount do
		if CurrentAllOpponentData.alliancesPoint[i] ~= nil then
			AllianceRankView[i].baseView:setHide(false)
			AllianceRankView[i].allianceName:setText(CurrentAllOpponentData.alliancesPoint[i].name)
			AllianceRankView[i].point:setText(CurrentAllOpponentData.alliancesPoint[i].point)
		else
			AllianceRankView[i].baseView:setHide(true)
		end
	end
end

function SortByPoint(a, b)
	return a.point > b.point
end
-- 更新当前帮派战斗信息
function UpdateBattleInfo()
	LeftTimes:setText((AllianceCrossServerBattleCount - CurrentAllOpponentData.battleCount) .. "/" .. AllianceCrossServerBattleCount)
	local ourDataIndex = GetOurIndex()
	local ourRank = CurrentAllOpponentData.users[ourDataIndex].rank
	local ourPoint = RankToRepuPoint(ourRank)
	GetSpeed:setText(ourPoint)
end
-- 显示对手动画
function UpdateHeroView()
	table.sort(CurrentAllOpponentData.users, SortByRank)
	for i=1,6 do
		local data = CurrentAllOpponentData.users[i]
		if data ~= nil then
			DefendHeroView[i].baseView:setHide(false)
			local PlatformSrc, x, y, w, h = GetHeroPlatformImage(data.rank) -- tbd
			AddThisGroupDynamicImage(PlatformSrc)
			DefendHeroView[i].Platform:setImage(PlatformSrc)
			DefendHeroView[i].Platform:setSize(w, h)
			DefendHeroView[i].Platform:setPosition(x, y)

			-- 创建武侠动画
			local resID2 = GetDataCenterInfoTool("card_base&&" .. data.currLeader, "resID2")
			local RV = CreateRoleViewStandByOnly(DefendHeroView[i].heroView, RoleResIDFilter(resID2), "rank" .. i, false)
			RoleStandOnXY(RV , 0 , 0)
			ShowRoleAction(RV, kActionIDStandBy)
			PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
			DefendHeroView[i].hero = RV
			DefendHeroView[i].rank:setText(GetMultiLang("ml_FactionCopyWindow&&ranking") .. data.rank)
			DefendHeroView[i].brief:setText(data.allianceName .. "-" .. data.name)
		else
			DefendHeroView[i].baseView:setHide(true)
		end
	end 
end

function SortByRank(a,b)
	return a.rank < b.rank
end

--删除排行榜的武侠动画
function DeleteHeroView()
	for i,v in ipairs(DefendHeroView) do
		if v.hero ~= nil then
			DeleteRoleStandByOnly(v.heroView, v.hero)
			DefendHeroView[i].heroView:deleteAllSubView()
			v.hero = nil
		end
	end
end

-- 设置武侠动画位置
function RoleStandOnXY(RoleInstance, X, Y)
	local standY = Y - RoleInstance.FootPosY
	RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end
-- 根据排名获取武侠脚下莲花
function GetHeroPlatformImage(rank)
	if HeroPlatformImage[rank] == nil then
		rank = #HeroPlatformImage
	end

	local x = (HeroPlatformViewWidth / 2) - HeroPlatformSize[rank][3] -- tbd
	local y = (HeroPlatformViewWidth / 2) - HeroPlatformSize[rank][4]
	local w = HeroPlatformSize[rank][1]
	local h = HeroPlatformSize[rank][2]
	return HeroPlatformImage[rank], x, y, w, h
end
-- 点击对手
function OnSelectOpponentClick(self)
	CurrentSelectOpponent = tonumber(self:getTag())
	GetOpponentInfo(CurrentSelectOpponent)
end
-- 获取对手详细信息
function GetOpponentInfo(index)
	local opponentUid = CurrentAllOpponentData.users[index].uid
	if UserUid ~= tonumber(opponentUid) then
		MainWindow:setEnable(false)
		local requestData = {}
	    requestData[1] = "CityBattle.getCityBattleRankUserDetail"
	    requestData[2] = {CurrentSelectCastle, opponentUid, CurrentAllOpponentData.users[index].rank}
	    local requestDataJsonStr = json4lua_encode(requestData)
	    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetOpponentInfoCallBack", 1)
	end
end

function GetOpponentInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OK GetOpponentInfoCallBack " .. tostring(dataJson))
        CurrentOpponentData = json4lua_decode(dataJson)
        UpdateOurTeamView()
        UpdateEnemyTeamView(CurrentOpponentData.user)
        OpponentInfo:setHide(false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function HideSelectBattleView()
	OpponentInfo:setHide(true)
end
-- 更新自己的队伍状态
function UpdateOurTeamView()
	local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
	local currId = userFormation.currId
	local teamData = userFormation.data[currId + 1]
	for i,v in ipairs(teamData) do
		if v > 0  then
			OurTeamView[i].heroBg:setHide(false)
			OurTeamView[i].card:setHide(false)
			OurTeamView[i].frame:setHide(false)
			OurTeamView[i].element:setHide(false)
			OurTeamView[i].leaderMark:setHide(true)

			local cardId = GetDataCenterInfoTool("UserArchive&&user_card&&".. v .."&&cardId")
			local cardResID = GetDataCenterInfoTool("card_base&&" .. cardId, "resID2")
			local cardTalent = GetDataCenterInfoTool("card_base&&" .. cardId, "talent")
			local cardLevel = GetDataCenterInfoTool("card_base&&" .. cardId, "starLevel")
			local cardMaxLevel = GetDataCenterInfoTool("card_base&&" .. cardId, "maxStarLevel")
			local bgUrl, frameUrl = GetCardFrameByQuality(cardTalent)
			local cardImage = "png/role/" .. RoleResIDFilter(cardResID) .. "/portrait/3.png"

			AddThisGroupDynamicImage(bgUrl)
			AddThisGroupDynamicImage(frameUrl)
			AddThisGroupDynamicImage(cardImage)

			OurTeamView[i].heroBg:setImage(bgUrl)
			OurTeamView[i].card:setImage(cardImage)
			OurTeamView[i].frame:setImage(frameUrl)

			if OurTeamView[i].starView == nil then
				OurTeamView[i].starView = AddStarIndicator(OurTeamView[i].baseView, cardLevel, cardMaxLevel, 105, 105, 0)
			else
				RearrangeStarIndicator(OurTeamView[i].starView, cardLevel, cardMaxLevel, 105, 105, 0)
			end
		else
			OurTeamView[i].heroBg:setImage("png/ui/frames/hero_frame_empty.png")
			OurTeamView[i].card:setHide(true)
			OurTeamView[i].frame:setHide(true)
			OurTeamView[i].element:setHide(true)
			OurTeamView[i].leaderMark:setHide(true)
			-- OurTeamView[i].starView:setHide(true)
			if OurTeamView[i].starView ~= nil then
				RearrangeStarIndicator(OurTeamView[i].starView, 0, 5, 105, 105, 0)
			end
		end
	end
end
-- 更新对手队伍状态
function UpdateEnemyTeamView(user)
	local teamData = user.detail.user_card

	for i=1,6 do
		if teamData[i] ~= nil then
			local data = teamData[i]
			EnemyTeamView[i].heroBg:setHide(false)
			EnemyTeamView[i].card:setHide(false)
			EnemyTeamView[i].frame:setHide(false)
			EnemyTeamView[i].element:setHide(false)

			local cardResID = GetDataCenterInfoTool("card_base&&" .. data, "resID2")
			if i == 6 then
				cardResID = GetPetResIdByskinId(user.detail.pet_skin)
			end
			
			local cardTalent = GetDataCenterInfoTool("card_base&&" .. data, "talent")
			local bgUrl, frameUrl = GetCardFrameByQuality(cardTalent)
			local cardImage = "png/role/" .. RoleResIDFilter(cardResID) .. "/portrait/3.png"
			local cardLevel = GetDataCenterInfoTool("card_base&&" .. data, "starLevel")
			local cardMaxLevel = GetDataCenterInfoTool("card_base&&" .. data, "maxStarLevel")

			AddThisGroupDynamicImage(bgUrl)
			AddThisGroupDynamicImage(frameUrl)
			AddThisGroupDynamicImage(cardImage)

			EnemyTeamView[i].heroBg:setImage(bgUrl)
			EnemyTeamView[i].card:setImage(cardImage)
			EnemyTeamView[i].frame:setImage(frameUrl)

			if EnemyTeamView[i].starView == nil then
				EnemyTeamView[i].starView = AddStarIndicator(EnemyTeamView[i].baseView, cardLevel, cardMaxLevel, 105, 105, 0)
			else
				RearrangeStarIndicator(EnemyTeamView[i].starView, cardLevel, cardMaxLevel, 105, 105, 0)
			end
		else
			EnemyTeamView[i].heroBg:setImage("png/ui/frames/hero_frame_empty.png")
			EnemyTeamView[i].card:setHide(true)
			EnemyTeamView[i].frame:setHide(true)
			EnemyTeamView[i].element:setHide(true)
			EnemyTeamView[i].leaderMark:setHide(true)
			if EnemyTeamView[i].starView ~= nil then
				RearrangeStarIndicator(EnemyTeamView[i].starView, 0, 0, 105, 105, 0)
			end
		end
	end

	EnemyLevel:setText(GetMultiLang("ml_EndBattleWindow&&levelTitle") .. user.level)
	EnemyName:setText(tostring(user.name))
	EnemyAllianceName:setText(user.allianceName)
	AddThisGroupDynamicImage("png/ui/alliance/allianceIcon/icon_" .. user.allianceIcon .. ".png")
	EnemyAllianceIcon:setImage("png/ui/alliance/allianceIcon/icon_" .. user.allianceIcon .. ".png")
	EnemyBattlePoint:setText(user.battlePoint)
	local VIPLevel = DataCenterVipExp2Level(user.vipPoint) -- tbd
	local vipIcon = "png/arena/v" .. VIPLevel .. ".png" -- tbd
	AddThisGroupDynamicImage(vipIcon)
	EnemyVipLevel:setImage(vipIcon)

	local ourDataIndex = GetOurIndex()
	local ourRank = CurrentAllOpponentData.users[ourDataIndex].rank
	local enemyRank = CurrentAllOpponentData.users[CurrentSelectOpponent].rank
	local ourPoint = RankToRepuPoint(ourRank)
	local enemyPoint = RankToRepuPoint(enemyRank)
	if enemyPoint < ourPoint then
		enemyPoint = ourPoint
	end
	OurTeamInfoDesc:rtClear()
	OurTeamInfoDesc:rtAppendText(GetMultiLang2("ml_AllianceCrossServerCastlePKWindow&&enemyFightInfo", 4, ourRank, enemyRank, ourPoint, enemyPoint), "Default-20", 20, FONT_COLOR_WHITE, nil)
end
-- 获取自己的数字下标
function GetOurIndex()
	for i,v in ipairs(CurrentAllOpponentData.users) do
		if tonumber(v.uid) == UserUid then
			return i
		end
	end
	return 0
end

-- 返回
function OnGoBackButtonPressed()
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end

function AddThisGroupDynamicImage( image )
	if ThisGroupDynamicImageTable[image] == nil then
		thisGroup:RetainDynamicImage(image)
		ThisGroupDynamicImageTable[image] = true
	end
end


function ShowRankView()
	RankView:setHide(false)
	sendEvent(EVENT_HIDE_HEADER, nil, "UIMainFrame")
	GetRankData()
end
-- 显示排行榜
function HideRankView()
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	RankView:setHide(true)
end

-- 获取排行榜数据
function GetRankData()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.cityBattleAllianceInfo"
    requestData[2] = {CurrentSelectCastle, KDataTypeRankData}
    local requestDataJsonStr = json4lua_encode( requestData )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetRankDataCallBack", 1)
end

function GetRankDataCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OK SHOW GetRankDataCallBack(event, is) " .. tostring(dataJson))
        local callbackData = json4lua_decode(dataJson)
        UpdateRankListView(callbackData)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
-- 更新排行榜View
function UpdateRankListView(rankData)
	ListViewCurrentY = 0
	table.sort(rankData.cityBattleRank, SortByRank)
	for i,v in ipairs(rankData.cityBattleRank) do
		AddRankInfoToList(i,v)
		ListViewCurrentY = ListViewCurrentY + ListViewHight + ListViewOffY
	end
	for i=#rankData.cityBattleRank+1,#RankListView do
		RankListView[i].baseView:setY(0)
		RankListView[i].baseView:setHide(true)
	end
	RankList:setSize(RankList:getWidth(), RankList:getHeight())

	local rankIconSrc = RankIconSrc[tonumber(rankData.myCityBattleRank.rank)]
	if rankIconSrc == nil then
		rankIconSrc = RankIconSrc[#RankIconSrc]
	end

	OurRankIcon:setImage(rankIconSrc)
	OurRankRank:setText(rankData.myCityBattleRank.rank)
	OurRankName:setText(rankData.myCityBattleRank.customName)
	OurRankAllianceName:setText(rankData.myCityBattleRank.allianceName)
	OurRankCount:setText(rankData.myCityBattleRank.point)
end

function AddRankInfoToList(index,data)
	if RankListView[index] == nil then
		local bgSrc = ListViewBg[index]
		if bgSrc == nil then
			bgSrc = ListViewBg[#ListViewBg]
		end
		local rankIconSrc = RankIconSrc[index]
		if rankIconSrc == nil then
			rankIconSrc = RankIconSrc[#RankIconSrc]
		end

		local baseView = AddView(RankList, tostring(index), ListViewCurrentX, ListViewCurrentY, ListViewWidth, ListViewHight, false, false)
		local bg = AddImageView(baseView, "bg", 0, 0, ListViewWidth, ListViewHight, false, false, false, bgSrc)
		local rankIcon = AddImageView(baseView, "rankIcon", 36, 18, 44, 44, false, false, false, rankIconSrc)
		local rank = AddLabelView(baseView, "allianceName", 36, 18, 44, 44, AlignCenter, "Default-24", 24, "ffffffff", false, tostring(index))
		local name = AddLabelView(baseView, "name", 130, 25, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, data.customName)
		local allianceName = AddLabelView(baseView, "allianceName", 270, 25, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, data.allianceName)
		local count = AddLabelView(baseView, "count", 410, 25, 100, 30, AlignCenter, "Default-24", 24, "ffffffff", false, data.point)
		
		RankListView[index] = {}
		RankListView[index].baseView = baseView
		RankListView[index].bg = bg
		RankListView[index].rankIcon = rankIcon
		RankListView[index].rank = rank 
		RankListView[index].name = name
		RankListView[index].allianceName = allianceName
		RankListView[index].count = count
	else
		RankListView[index].baseView:setY(ListViewCurrentY)
		RankListView[index].baseView:setHide(false)
		RankListView[index].name:setText(data.customName)
		RankListView[index].allianceName:setText(data.allianceName)
		RankListView[index].count:setText(data.point)
	end
end

-- ****************************************************************************************
-- 比武记录
-- ****************************************************************************************
function ShowBattleNotesView()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_msg")
    if (json ~= nil) then
        XCLOG("InitMessageData   json >>>> " .. json)
        UserMsgData = json4lua_decode( json )
    end
    if (UserMsgData == nil) then
        UserMsgData = {}
    end

    BattleNotesData = {}
    for k,v in pairs(UserMsgData) do
    	if v.type == KUserMesTypeAllianceCrossServerDefend or v.type == KUserMesTypeAllianceCrossServerBattle then
    		BattleNotesData[#BattleNotesData+1] = v
	    end
    end
    UpdataNotesListView()
	BattleNotesView:setHide(false)
end

function UpdataNotesListView()
	local bg = nil
	local battleTypeSrc = nil
	local timeMultiLang = nil
	NotesViewCurrentY = 0
	local CurrTime = DataCenterGetServerTime() -- tbd
	for i,v in ipairs(BattleNotesData) do
		if v.params.isWin == true then
			bg = "png/arena/history/bg_win.png"
			if v.type == KUserMesTypeAllianceCrossServerDefend then
				battleTypeSrc = "png/arena/history/defense_win.png"
			else
				battleTypeSrc = "png/arena/history/challenge_win.png"
			end
		else
			bg = "png/arena/history/bg_lose.png"
			if v.type == KUserMesTypeAllianceCrossServerDefend then
				battleTypeSrc = "png/arena/history/defense_lose.png"
			else
				battleTypeSrc = "png/arena/history/challenge_lose.png"
			end
		end
		
		timeMultiLang = GetTimeMultiLang(CurrTime - v.createTime)
		if NotesListView[i] == nil then
			local baseView = AddView(NotesList, tostring(i), NotesViewCurrentX, NotesViewCurrentY, NotesViewWidth, NotesViewHight, false, false)
			local bg = AddImageView(baseView, "bg", 0, 0, NotesViewWidth, NotesViewHight, false, false, false, bg)
			local battleType = AddImageView(baseView, "battleType", 12, -3, 77, 73, false, false, false, battleTypeSrc)
			local levelBg = AddImageView(baseView, "battleType", 182, 9, 51, 51, false, false, false, "png/arena/history/lv.png")
			local level = AddLabelView(baseView, "level", 182, 9, 51, 51, AlignCenter, "Default-24", 24, "ffffffff", false, v.targetUser.player_info.level)
			local name = AddLabelView(baseView, "name", 233, 9, 51, 51, AlignLeft, "Default-24", 24, "ffffffff", false, v.targetUser.player_info.customName)
			local time = AddLabelView(baseView, "time", 470, 9, 51, 51, AlignLeft, "Default-18", 18, FONT_COLOR_TOOTH_WHITE, false, timeMultiLang)
			local playback = AddButtonView(baseView, i, 410, 5, 57, 61, "OnPlaybackClick", "Default-24", 24, "ffffffff", false, "", "png/arena/history/backplay.png", "png/arena/history/backplay.png", 1)
			
			NotesListView[i] = {}
			NotesListView[i].baseView = baseView
			NotesListView[i].bg = bg
			NotesListView[i].battleType = battleType
			NotesListView[i].levelBg = levelBg
			NotesListView[i].level = level
			NotesListView[i].name = name
			NotesListView[i].time = time
			NotesListView[i].playback = playback
		else
			NotesListView[i].baseView:setHide(false)
			NotesListView[i].baseView:setY(NotesViewCurrentY)
			NotesListView[i].bg:setImage(bg)
			NotesListView[i].battleType:setImage(battleTypeSrc)
			NotesListView[i].level:setText(v.targetUser.player_info.level)
			NotesListView[i].name:setText(v.targetUser.player_info.customName)
			NotesListView[i].time:setText(timeMultiLang)
		end
		NotesViewCurrentY = NotesViewCurrentY + NotesViewHight + NotesViewOffY
	end
	-- 隐藏多余的view + 1 是从数据结束开始到所有的View结束
	for i=#BattleNotesData + 1,#NotesListView do 
		NotesListView[i].baseView:setHide(true)
		NotesListView[i].baseView:setY(0)
	end
end

function GetTimeMultiLang(time)
	local timeLang = ""
	if time < 3600 then
		timeLang = GetMultiLang2("ml_Arena&&MinutesBefore", 1, tostring(int(time / 60)))
	elseif time < 86400 then
		timeLang = GetMultiLang2("ml_Arena&&HoursBefore", 1, tostring(int(time / 3600)))
	else
		timeLang = GetMultiLang2("ml_Arena&&DaysBefore", 1, tostring(int(time / 86400)))
	end
	return timeLang
end

function HideBattleNotesView()
	BattleNotesView:setHide(true)
end

function OnPlaybackClick(self)
	local index = tonumber(self:getTag())
	PlaybackData = BattleNotesData[index]
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getCityBattleRankReport"
    requestData[2] = {CurrentSelectCastle, PlaybackData.targetUser.uid, PlaybackData.params.reportKey}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "PlaybackCallBack", 1)
end

function PlaybackCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	local enemyData  = json4lua_decode(str)
    	if enemyData.flag ~=nil and enemyData.flag == 0 then
    		local ourDataIndex = GetOurIndex()
			local ourRank = PlaybackData.params.oldRank
			local enemyRank = PlaybackData.params.newRank

			if ourRank < enemyRank then
				enemyRank = ourRank
			end

			local enemyPoint = RankToRepuPoint(enemyRank)
			local ourPoint = RankToRepuPoint(ourRank)

			local endBattleData = {ourRank, ourPoint,enemyRank,enemyPoint, (AllianceCrossServerBattleCount - CurrentAllOpponentData.battleCount)}
    		local bos = ByteArrayOutputStream()
    		bos:writeUTF8(str)
    		bos:writeUTF8(json4lua_encode(endBattleData))
    		local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SEND_ARENA_BATTLE_INFO, bis, "Arena", true)
			ShowWindowByName("Arena")
			HideGroup()
		elseif enemyData.flag ~=nil and enemyData.flag == 1 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&RankChangedPrompt")..".", nil, nil, onRefreshCrossArena, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 2 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&BattleInProgressPrompt").."..", nil, nil, nil, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 3 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_CrossServerPKWindow&&BattleCooldown",1,enemyData.freeze_time).."...", nil, nil, nil, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 4 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&CrossServerLastBattleError"), nil, nil, nil, nil, false)
		else
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&BattleInProgressPrompt")..".....", nil, nil, nil, nil, false)
    	end
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

-- ****************************************************************************************
-- 开始战斗
-- ****************************************************************************************
function StartPK()
	if CurrentAllOpponentData.battleCount >= AllianceCrossServerBattleCount then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&NotHaveBattleCount"),1.0)
		return
	end
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "CityBattle.getCityBattleRankReport"
    requestData[2] = {CurrentSelectCastle, CurrentAllOpponentData.users[CurrentSelectOpponent].uid}
    local requestDataJsonStr = json4lua_encode(requestData)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "StartPKCallBack", 1)
end

--开始战斗,回调
function StartPKCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then

    	local enemyData  = json4lua_decode(str)
    	if enemyData.flag ~=nil and enemyData.flag == 0 then
    		local ourDataIndex = GetOurIndex()
			local ourRank = CurrentAllOpponentData.users[ourDataIndex].rank
			local enemyRank = CurrentAllOpponentData.users[CurrentSelectOpponent].rank
			-- 20 18
			if ourRank < enemyRank then
				enemyRank = ourRank
			end

			local ourPoint = RankToRepuPoint(ourRank)
			local enemyPoint = RankToRepuPoint(enemyRank)
			
			CurrentAllOpponentData.battleCount = CurrentAllOpponentData.battleCount + 1
			local endBattleData = {ourRank, ourPoint,enemyRank,enemyPoint, (AllianceCrossServerBattleCount - CurrentAllOpponentData.battleCount)}
			XCLOG("OK SHOW endBattleData " .. json4lua_encode(endBattleData))
    		local bos = ByteArrayOutputStream()
    		bos:writeUTF8(str)
    		bos:writeUTF8(json4lua_encode(endBattleData))
    		local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SEND_ARENA_BATTLE_INFO, bis, "Arena", true)
			ShowWindowByName("Arena")
			HideGroup()
		elseif enemyData.flag ~=nil and enemyData.flag == 1 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&RankChangedPrompt")..".", nil, nil, onRefreshCrossArena, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 2 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&BattleInProgressPrompt").."..", nil, nil, nil, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 3 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_CrossServerPKWindow&&BattleCooldown",1,enemyData.freeze_time).."...", nil, nil, nil, nil, false)
		elseif enemyData.flag ~=nil and enemyData.flag == 4 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&CrossServerLastBattleError"), nil, nil, nil, nil, false)
		else
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&BattleInProgressPrompt")..".....", nil, nil, nil, nil, false)
    	end
    elseif ec == 43 then
    	HideSelectBattleView()
    	GetAllOpponentData()
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
    	HideSelectBattleView()
    	GetAllOpponentData()
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RankToRepuPoint(Rank)
	local ArenaRankRangeStr = DataCenterGetUserArchiveObjectMemberKeys("city_battle_point")
	local ArenaRankRangeTmpTable = json4lua_decode(ArenaRankRangeStr)
	local size = #ArenaRankRangeTmpTable
	local ArenaRankRangeTable = {}
	for i = 1, size do
		ArenaRankRangeTable[i] = tonumber(ArenaRankRangeTmpTable[i])
	end
	table.sort(ArenaRankRangeTable)
	for i = 1, size do
		if Rank <= ArenaRankRangeTable[i] then
			local itemstr = DataCenterGetUserArchiveObjectString("city_battle_point&&" .. tostring(ArenaRankRangeTable[i]))
			local item = json4lua_decode(itemstr)
			return item.point
		end
	end
	return 1
end

function RegisTimer()
	CurrentTime = DataCenterGetServerTime()
	if EnergyDataTimer == nil then
		EnergyDataTimer = RegistTimerEvent(1, UpDateTime, nil)
		EnableTimer(EnergyDataTimer)
	end
end

function DisaTimer()
	DisableTimer(EnergyDataTimer)
	EnergyDataTimer = nil
end

function UpDateTime()
	CurrentTime = CurrentTime + 1
	XCLOG("OK IN UpDateTime()")
	if CurrentTime < CityBattleTime.start_time or CurrentTime > CityBattleTime.end_time then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&BattleEnd"), nil, nil, nil, nil, false)
		OnGoBackButtonPressed()
	end
end

function GetPetResIdByskinId(skinId)
	if skinId == nil then
		return ""
	end
	local PetRes = GetDataFromDataCenterByKey("pet_skin&&"..skinId.."&&resID2")
	if PetRes ~= nil then
		return PetRes
	else
		return ""
	end
end
