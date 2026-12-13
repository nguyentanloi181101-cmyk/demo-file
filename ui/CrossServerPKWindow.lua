-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1

CrossSerVerEndTime = nil --跨服战结束时间 >
PollEndTime = nil --跨服战竞猜时间 >=
       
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
 
SKILL_DESC_FONT_COLOR = "FFF7EBD8"

FONT_TYPE = "Default-18"
FONT_SIZE = 18

Initialized = false


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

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
--Data
posx = 70
posY = -20
ArenaChallengerPosition = {}
ArenaChallengerPosition[1] = {}; ArenaChallengerPosition[1].x = 320 ; ArenaChallengerPosition[1].y = 343 + posY;
ArenaChallengerPosition[2] = {}; ArenaChallengerPosition[2].x = 120; ArenaChallengerPosition[2].y = 448 + posY;
ArenaChallengerPosition[3] = {}; ArenaChallengerPosition[3].x = 525; ArenaChallengerPosition[3].y = 482 + posY;
ArenaChallengerPosition[4] = {}; ArenaChallengerPosition[4].x = 170; ArenaChallengerPosition[4].y = 638 + posY;
ArenaChallengerPosition[5] = {}; ArenaChallengerPosition[5].x = 500; ArenaChallengerPosition[5].y = 671 + posY;

ArenaChallengerPosition[6] = {}; ArenaChallengerPosition[6].x = 245 + posx ; ArenaChallengerPosition[6].y = 824 + posY;
ArenaChallengerPosition[7] = {}; ArenaChallengerPosition[7].x = 28 + posx ; ArenaChallengerPosition[7].y = 911 + posY;
ArenaChallengerPosition[8] = {}; ArenaChallengerPosition[8].x = 451 + posx ; ArenaChallengerPosition[8].y = 944 + posY;
ArenaChallengerPosition[9] = {}; ArenaChallengerPosition[9].x = 88 + posx ; ArenaChallengerPosition[9].y = 1107 + posY;
ArenaChallengerPosition[10] = {}; ArenaChallengerPosition[10].x = 383 + posx ; ArenaChallengerPosition[10].y = 1135 + posY;

ArenaChallengerPosition[11] = {}; ArenaChallengerPosition[11].x = 245 + posx ; ArenaChallengerPosition[11].y = 1285 + posY;
ArenaChallengerPosition[12] = {}; ArenaChallengerPosition[12].x = 28 + posx ; ArenaChallengerPosition[12].y = 1352 + posY;
ArenaChallengerPosition[13] = {}; ArenaChallengerPosition[13].x = 451 + posx ; ArenaChallengerPosition[13].y = 1384 + posY;
ArenaChallengerPosition[14] = {}; ArenaChallengerPosition[14].x = 88 + posx ; ArenaChallengerPosition[14].y = 1543 + posY;
ArenaChallengerPosition[15] = {}; ArenaChallengerPosition[15].x = 383 + posx ; ArenaChallengerPosition[15].y = 1575 + posY;

ArenaChallengerPosition[16] = {}; ArenaChallengerPosition[16].x = 245 + posx ; ArenaChallengerPosition[16].y = 1727 + posY;
ArenaChallengerPosition[17] = {}; ArenaChallengerPosition[17].x = 28 + posx ; ArenaChallengerPosition[17].y = 1794 + posY;
ArenaChallengerPosition[18] = {}; ArenaChallengerPosition[18].x = 451 + posx ; ArenaChallengerPosition[18].y = 1826 + posY;
ArenaChallengerPosition[19] = {}; ArenaChallengerPosition[19].x = 88 + posx ; ArenaChallengerPosition[19].y = 1984 + posY;
ArenaChallengerPosition[20] = {}; ArenaChallengerPosition[20].x = 383 + posx ; ArenaChallengerPosition[20].y = 2017 + posY;

ArenaRivalPlatformBgFile = {}
ArenaRivalPlatformBgFile[1] = "png/arena/01.png"
ArenaRivalPlatformBgFile[2] = "png/arena/02.png"
ArenaRivalPlatformBgFile[3] = "png/arena/03.png"
ArenaRivalPlatformBgFile[4] = "png/arena/04.png"
ArenaRivalPlatformBgFile[5] = "png/arena/04.png"
ArenaRivalPlatformBgFile[6] = "png/arena/04.png"
ArenaRivalPlatformBgFile[7] = "png/arena/04.png"
ArenaRivalPlatformBgFile[8] = "png/arena/04.png"
ArenaRivalPlatformBgFile[9] = "png/arena/04.png"
ArenaRivalPlatformBgFile[10] = "png/arena/04.png"
ArenaRivalPlatformBgFileDefault = "png/arena/05.png"
ArenaRivalPlatformBgDefaultWidth 	= 165
ArenaRivalPlatformBgDefaultHeight 	= 106

ArenaRoleExcuePosition = {}
ArenaRoleExcuePosition[1] = {} ; ArenaRoleExcuePosition[1].y = 69 ; ArenaRoleExcuePosition[1].x = 116;
ArenaRoleExcuePosition[2] = {} ; ArenaRoleExcuePosition[2].y = 34 ; ArenaRoleExcuePosition[2].x = 101;
ArenaRoleExcuePosition[3] = {} ; ArenaRoleExcuePosition[3].y = 31 ; ArenaRoleExcuePosition[3].x = 96;
ArenaRoleExcuePosition[4] = {} ; ArenaRoleExcuePosition[4].y = 32 ; ArenaRoleExcuePosition[4].x = 83;
ArenaRoleExcuePosition[5] = {} ; ArenaRoleExcuePosition[5].y = 32 ; ArenaRoleExcuePosition[5].x = 83;
ArenaRoleExcuePosition[6] = {} ; ArenaRoleExcuePosition[6].y = 32 ; ArenaRoleExcuePosition[6].x = 83;
ArenaRoleExcuePosition[7] = {} ; ArenaRoleExcuePosition[7].y = 32 ; ArenaRoleExcuePosition[7].x = 83;
ArenaRoleExcuePosition[8] = {} ; ArenaRoleExcuePosition[8].y = 32 ; ArenaRoleExcuePosition[8].x = 83;
ArenaRoleExcuePosition[9] = {} ; ArenaRoleExcuePosition[9].y = 32 ; ArenaRoleExcuePosition[9].x = 83;
ArenaRoleExcuePosition[10]= {} ; ArenaRoleExcuePosition[10].y = 32 ; ArenaRoleExcuePosition[10].x = 83;
ArenaRoleExcuePosition[11] = {} ; ArenaRoleExcuePosition[11].y = 32 ; ArenaRoleExcuePosition[11].x = 83;
ArenaRoleExcuePosition[12] = {} ; ArenaRoleExcuePosition[12].y = 32 ; ArenaRoleExcuePosition[12].x = 83;
ArenaRoleExcuePosition[13]= {} ; ArenaRoleExcuePosition[13].y = 32 ; ArenaRoleExcuePosition[13].x = 83;
ArenaRoleExcuePosition[14] = {} ; ArenaRoleExcuePosition[14].y = 32 ; ArenaRoleExcuePosition[14].x = 83;
ArenaRoleExcuePosition[15] = {} ; ArenaRoleExcuePosition[15].y = 32 ; ArenaRoleExcuePosition[15].x = 83;
ArenaRoleExcuePosition[16]= {} ; ArenaRoleExcuePosition[16].y = 32 ; ArenaRoleExcuePosition[16].x = 83;
ArenaRoleExcuePosition[17] = {} ; ArenaRoleExcuePosition[17].y = 32 ; ArenaRoleExcuePosition[17].x = 83;
ArenaRoleExcuePosition[18] = {} ; ArenaRoleExcuePosition[18].y = 32 ; ArenaRoleExcuePosition[18].x = 83;
ArenaRoleExcuePosition[19]= {} ; ArenaRoleExcuePosition[19].y = 32 ; ArenaRoleExcuePosition[19].x = 83;
ArenaRoleExcuePosition[20]= {} ; ArenaRoleExcuePosition[20].y = 32 ; ArenaRoleExcuePosition[20].x = 83;
ArenaRoleExcuePositionDefaultY = 32
ArenaRoleExcuePositionDefaultX = 82

ArenaRivalPlatformBgSize = {}
ArenaRivalPlatformBgSize[1] = {}; ArenaRivalPlatformBgSize[1].w = 240; ArenaRivalPlatformBgSize[1].h = 182;
ArenaRivalPlatformBgSize[2] = {}; ArenaRivalPlatformBgSize[2].w = 203; ArenaRivalPlatformBgSize[2].h = 141;
ArenaRivalPlatformBgSize[3] = {}; ArenaRivalPlatformBgSize[3].w = 193; ArenaRivalPlatformBgSize[3].h = 133;
ArenaRivalPlatformBgSize[4] = {}; ArenaRivalPlatformBgSize[4].w = 166; ArenaRivalPlatformBgSize[4].h = 121;
ArenaRivalPlatformBgSize[5] = {}; ArenaRivalPlatformBgSize[5].w = 165; ArenaRivalPlatformBgSize[5].h = 106;
ArenaRivalPlatformBgSize[6] = {}; ArenaRivalPlatformBgSize[6].w = 165; ArenaRivalPlatformBgSize[6].h = 106;
ArenaRivalPlatformBgSize[7] = {}; ArenaRivalPlatformBgSize[7].w = 165; ArenaRivalPlatformBgSize[7].h = 106;
ArenaRivalPlatformBgSize[8] = {}; ArenaRivalPlatformBgSize[8].w = 165; ArenaRivalPlatformBgSize[8].h = 106;
ArenaRivalPlatformBgSize[9] = {}; ArenaRivalPlatformBgSize[9].w = 165; ArenaRivalPlatformBgSize[9].h = 106;
ArenaRivalPlatformBgSize[10] = {}; ArenaRivalPlatformBgSize[10].w = 165; ArenaRivalPlatformBgSize[10].h = 106;
ArenaRivalPlatformBgSize[11] = {}; ArenaRivalPlatformBgSize[11].w = 165; ArenaRivalPlatformBgSize[11].h = 106;
ArenaRivalPlatformBgSize[12] = {}; ArenaRivalPlatformBgSize[12].w = 165; ArenaRivalPlatformBgSize[12].h = 106;
ArenaRivalPlatformBgSize[13] = {}; ArenaRivalPlatformBgSize[13].w = 165; ArenaRivalPlatformBgSize[13].h = 106;
ArenaRivalPlatformBgSize[14] = {}; ArenaRivalPlatformBgSize[14].w = 165; ArenaRivalPlatformBgSize[14].h = 106;
ArenaRivalPlatformBgSize[15] = {}; ArenaRivalPlatformBgSize[15].w = 165; ArenaRivalPlatformBgSize[15].h = 106;
ArenaRivalPlatformBgSize[16] = {}; ArenaRivalPlatformBgSize[16].w = 165; ArenaRivalPlatformBgSize[16].h = 106;
ArenaRivalPlatformBgSize[17] = {}; ArenaRivalPlatformBgSize[17].w = 165; ArenaRivalPlatformBgSize[17].h = 106;
ArenaRivalPlatformBgSize[18] = {}; ArenaRivalPlatformBgSize[18].w = 165; ArenaRivalPlatformBgSize[18].h = 106;
ArenaRivalPlatformBgSize[19] = {}; ArenaRivalPlatformBgSize[19].w = 165; ArenaRivalPlatformBgSize[19].h = 106;
ArenaRivalPlatformBgSize[20] = {}; ArenaRivalPlatformBgSize[20].w = 165; ArenaRivalPlatformBgSize[20].h = 106;


RankingRolePosition =  {}
RankingRolePosition[1] = {} ; RankingRolePosition[1].y = 313 ; RankingRolePosition[1].x = 211 ;
RankingRolePosition[2] = {} ; RankingRolePosition[2].y = 448 ; RankingRolePosition[2].x = 10 ;
RankingRolePosition[3] = {} ; RankingRolePosition[3].y = 482 ; RankingRolePosition[3].x = 437 ;
RankingRolePosition[4] = {} ; RankingRolePosition[4].y = 638 ; RankingRolePosition[4].x = 88 ;
RankingRolePosition[5] = {} ; RankingRolePosition[5].y = 671 ; RankingRolePosition[5].x = 383 ;
RankingRolePosition[6] = {} ; RankingRolePosition[6].y = 824 ; RankingRolePosition[6].x = 245 ;
RankingRolePosition[7] = {} ; RankingRolePosition[7].y = 911 ; RankingRolePosition[7].x = 28 ;
RankingRolePosition[8] = {} ; RankingRolePosition[8].y = 944 ; RankingRolePosition[8].x = 451 ;
RankingRolePosition[9] = {} ; RankingRolePosition[9].y = 1107 ; RankingRolePosition[9].x = 88 ;
RankingRolePosition[10] = {} ; RankingRolePosition[10].y = 1135 ; RankingRolePosition[10].x = 383 ;
RankingRolePosition[11] = {} ; RankingRolePosition[11].y = 1285 ; RankingRolePosition[11].x = 245 ;
RankingRolePosition[12] = {} ; RankingRolePosition[12].y = 1352 ; RankingRolePosition[12].x = 28 ;
RankingRolePosition[13] = {} ; RankingRolePosition[13].y = 1384 ; RankingRolePosition[13].x = 451 ;
RankingRolePosition[14] = {} ; RankingRolePosition[14].y = 1543 ; RankingRolePosition[14].x = 88 ;
RankingRolePosition[15] = {} ; RankingRolePosition[15].y = 1575 ; RankingRolePosition[15].x = 383 ;
RankingRolePosition[16] = {} ; RankingRolePosition[16].y = 1727 ; RankingRolePosition[16].x = 245 ;
RankingRolePosition[17] = {} ; RankingRolePosition[17].y = 1794 ; RankingRolePosition[17].x = 28 ;
RankingRolePosition[18] = {} ; RankingRolePosition[18].y = 1826 ; RankingRolePosition[18].x = 451 ;
RankingRolePosition[19] = {} ; RankingRolePosition[19].y = 1984 ; RankingRolePosition[19].x = 88 ;
RankingRolePosition[20] = {} ; RankingRolePosition[20].y = 2017 ; RankingRolePosition[20].x = 383 ;

HeroTable = {"xinrenyingying5","jiumozhi2","dongfangbubai5","jinmaoshiwang5","xinrenyingying5","murongfu2"}

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	-- 延迟一秒可点屏幕，防止人物动作出现错误
	sendEvent(EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer",true)
	StoneTimerEnableTimer(ActionMainTimer)
	MainWindow:setDelayEvent(1, "HideMeaagae", 0)
	OnGetCrossArenaInfo()
	RegisTimer()
	ArenaHistoryInit()
end

function HideMeaagae()
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer",true)
end

function onHide()
	StoneTimerDisableTimer(ActionMainTimer)
	DisaTimer()
	thisGroup:ReleaseAllDynamicImage()
	UpRankData = true
end
-- 删除所有人物动画
function DeleteRolesRemain()
	DeleteRoles()
	DeletePollListViewTable()
end

function onLoad()
	GeneralInitialization()
	RulePanelInfo()
end

function onEvent(msgid, is)
	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end

EnemyViewTable = {}
OurTeamViewTable = {}
RewardsTable = {}
PollNum = nil--竞猜的人数
function GeneralInitialization()
	ActionParserInitialization()
	EnemyViewTable.level = MainWindow_Affirmance_EnemyTeam_Level
	EnemyViewTable.name = MainWindow_Affirmance_EnemyTeam_Name
	EnemyViewTable.VipIcon = MainWindow_Affirmance_EnemyTeam_VipLevel
	EnemyViewTable.alliance_name = MainWindow_Affirmance_EnemyTeam_OfficialStageName
	EnemyViewTable.alliance_icon = MainWindow_Affirmance_EnemyTeam_OfficialStageToken
	EnemyViewTable.battlePointLable = MainWindow_Affirmance_EnemyTeam_BattlePointLabel
	EnemyViewTable.battlePoint = MainWindow_Affirmance_EnemyTeam_BattlePoint
	EnemyViewTable.Hero = {}
	EnemyViewTable.Hero[1]={}
	EnemyViewTable.Hero[1].baseview = MainWindow_Affirmance_EnemyTeam_1
	EnemyViewTable.Hero[1].Bg = MainWindow_Affirmance_EnemyTeam_1_Bg
	EnemyViewTable.Hero[1].Card = MainWindow_Affirmance_EnemyTeam_1_Card
	EnemyViewTable.Hero[1].Element =  MainWindow_Affirmance_EnemyTeam_1_Element
	EnemyViewTable.Hero[1].Frame = MainWindow_Affirmance_EnemyTeam_1_Frame
	EnemyViewTable.Hero[1].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_1, 1, 5, 105, 105, 0)

	EnemyViewTable.Hero[2]={}
	EnemyViewTable.Hero[2].baseview = MainWindow_Affirmance_EnemyTeam_2
	EnemyViewTable.Hero[2].Bg = MainWindow_Affirmance_EnemyTeam_2_Bg
	EnemyViewTable.Hero[2].Card = MainWindow_Affirmance_EnemyTeam_2_Card
	EnemyViewTable.Hero[2].Element =  MainWindow_Affirmance_EnemyTeam_2_Element
	EnemyViewTable.Hero[2].Frame = MainWindow_Affirmance_EnemyTeam_2_Frame
	EnemyViewTable.Hero[2].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_2, 1, 5, 105, 105, 0)

	EnemyViewTable.Hero[3]={}
	EnemyViewTable.Hero[3].baseview = MainWindow_Affirmance_EnemyTeam_3
	EnemyViewTable.Hero[3].Bg = MainWindow_Affirmance_EnemyTeam_3_Bg
	EnemyViewTable.Hero[3].Card = MainWindow_Affirmance_EnemyTeam_3_Card
	EnemyViewTable.Hero[3].Element =  MainWindow_Affirmance_EnemyTeam_3_Element
	EnemyViewTable.Hero[3].Frame = MainWindow_Affirmance_EnemyTeam_3_Frame
	EnemyViewTable.Hero[3].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_3, 1, 5, 105, 105, 0)

	EnemyViewTable.Hero[4]={}
	EnemyViewTable.Hero[4].baseview = MainWindow_Affirmance_EnemyTeam_4
	EnemyViewTable.Hero[4].Bg = MainWindow_Affirmance_EnemyTeam_4_Bg
	EnemyViewTable.Hero[4].Card = MainWindow_Affirmance_EnemyTeam_4_Card
	EnemyViewTable.Hero[4].Element =  MainWindow_Affirmance_EnemyTeam_4_Element
	EnemyViewTable.Hero[4].Frame = MainWindow_Affirmance_EnemyTeam_4_Frame
	EnemyViewTable.Hero[4].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_4, 1, 5, 105, 105, 0)

	EnemyViewTable.Hero[5]={}
	EnemyViewTable.Hero[5].baseview = MainWindow_Affirmance_EnemyTeam_5
	EnemyViewTable.Hero[5].Bg = MainWindow_Affirmance_EnemyTeam_5_Bg
	EnemyViewTable.Hero[5].Card = MainWindow_Affirmance_EnemyTeam_5_Card
	EnemyViewTable.Hero[5].Element =  MainWindow_Affirmance_EnemyTeam_5_Element
	EnemyViewTable.Hero[5].Frame = MainWindow_Affirmance_EnemyTeam_5_Frame
	EnemyViewTable.Hero[5].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_5, 1, 5, 105, 105, 0)

	EnemyViewTable.Hero[6]={}
	EnemyViewTable.Hero[6].baseview = MainWindow_Affirmance_EnemyTeam_6
	EnemyViewTable.Hero[6].Bg = MainWindow_Affirmance_EnemyTeam_6_Bg
	EnemyViewTable.Hero[6].Card = MainWindow_Affirmance_EnemyTeam_6_Card
	EnemyViewTable.Hero[6].Element =  MainWindow_Affirmance_EnemyTeam_6_Element
	EnemyViewTable.Hero[6].Frame = MainWindow_Affirmance_EnemyTeam_6_Frame
	EnemyViewTable.Hero[6].Stars = AddStarIndicator(MainWindow_Affirmance_EnemyTeam_6, 1, 5, 105, 105, 0)

	OurTeamViewTable[1] = {}
	OurTeamViewTable[1].baseview = MainWindow_Affirmance_OurTeam_1
	OurTeamViewTable[1].Bg = MainWindow_Affirmance_OurTeam_1_Bg
	OurTeamViewTable[1].Card = MainWindow_Affirmance_OurTeam_1_Card
	OurTeamViewTable[1].Element =  MainWindow_Affirmance_OurTeam_1_Element
	OurTeamViewTable[1].Frame = MainWindow_Affirmance_OurTeam_1_Frame
	OurTeamViewTable[1].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_1, 1, 5, 105, 105, 0)

	OurTeamViewTable[2] = {}
	OurTeamViewTable[2].baseview = MainWindow_Affirmance_OurTeam_2
	OurTeamViewTable[2].Bg = MainWindow_Affirmance_OurTeam_2_Bg
	OurTeamViewTable[2].Card = MainWindow_Affirmance_OurTeam_2_Card
	OurTeamViewTable[2].Element =  MainWindow_Affirmance_OurTeam_2_Element
	OurTeamViewTable[2].Frame = MainWindow_Affirmance_OurTeam_2_Frame
	OurTeamViewTable[2].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_2, 1, 5, 105, 105, 0)

	OurTeamViewTable[3] = {}
	OurTeamViewTable[3].baseview = MainWindow_Affirmance_OurTeam_3
	OurTeamViewTable[3].Bg = MainWindow_Affirmance_OurTeam_3_Bg
	OurTeamViewTable[3].Card = MainWindow_Affirmance_OurTeam_3_Card
	OurTeamViewTable[3].Element =  MainWindow_Affirmance_OurTeam_3_Element
	OurTeamViewTable[3].Frame = MainWindow_Affirmance_OurTeam_3_Frame
	OurTeamViewTable[3].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_3, 1, 5, 105, 105, 0)

	OurTeamViewTable[4] = {}
	OurTeamViewTable[4].baseview = MainWindow_Affirmance_OurTeam_4
	OurTeamViewTable[4].Bg = MainWindow_Affirmance_OurTeam_4_Bg
	OurTeamViewTable[4].Card = MainWindow_Affirmance_OurTeam_4_Card
	OurTeamViewTable[4].Element =  MainWindow_Affirmance_OurTeam_4_Element
	OurTeamViewTable[4].Frame = MainWindow_Affirmance_OurTeam_4_Frame
	OurTeamViewTable[4].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_4, 1, 5, 105, 105, 0)

	OurTeamViewTable[5] = {}
	OurTeamViewTable[5].baseview = MainWindow_Affirmance_OurTeam_5
	OurTeamViewTable[5].Bg = MainWindow_Affirmance_OurTeam_5_Bg
	OurTeamViewTable[5].Card = MainWindow_Affirmance_OurTeam_5_Card
	OurTeamViewTable[5].Element =  MainWindow_Affirmance_OurTeam_5_Element
	OurTeamViewTable[5].Frame = MainWindow_Affirmance_OurTeam_5_Frame
	OurTeamViewTable[5].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_5, 1, 5, 105, 105, 0)

	OurTeamViewTable[6] = {}
	OurTeamViewTable[6].baseview = MainWindow_Affirmance_OurTeam_6
	OurTeamViewTable[6].Bg = MainWindow_Affirmance_OurTeam_6_Bg
	OurTeamViewTable[6].Card = MainWindow_Affirmance_OurTeam_6_Card
	OurTeamViewTable[6].Element =  MainWindow_Affirmance_OurTeam_6_Element
	OurTeamViewTable[6].Frame = MainWindow_Affirmance_OurTeam_6_Frame
	OurTeamViewTable[6].Stars = AddStarIndicator(MainWindow_Affirmance_OurTeam_6, 1, 5, 105, 105, 0)

	RewardsTable = GetDataFromDataCenterByKey("service_match_reward")
	MainWindow_sun:setRenderScaleY(1.2)
	MainWindow_sun:setRenderScaleX(1.2)

	MainWindow_TopPanel_RankList:setText(GetMultiLang("ml_Arena&&Ranklist"))
	MainWindow_TopPanel_OfficialStage:setText(GetMultiLang("ml_PVEBattleRankWindow&&rule_title"))
	MainWindow_ArenaPollView_PollBtn:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerRankPoll"))
	MainWindow_PollInfoView_Receive_ReceiveReward:setText(GetMultiLang("ml_CrossServerPKWindow&&RewardPoll"))
	MainWindow_PollInfoView_Receive_SavePoll:setText(GetMultiLang("ml_CrossServerPKWindow&&SavePoll"))
	MainWindow_AllPollListView_title:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerSelectPollTitle"))
	MainWindow_RuleView_RulePanelView_IKnow:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerIKnow"))
	local num = GetDataFromDataCenterByKey("global_setting&&CrossServerQuizCount")
	PollNum = num.value

	CrossSerVerEndTime = GetDataFromDataCenterByKey("global_setting&&crossServerArenaBattleEndTime")
	CrossSerVerEndTime = CrossSerVerEndTime.value

	PollEndTime = GetDataFromDataCenterByKey("global_setting&&crossServerArenaQuizTime")
	PollEndTime = PollEndTime.value

	MainWindow_ListOfParticipantsView_InfoView_Title:setText(GetMultiLang("ml_CrossServerPKWindow&&ListOfParticipantsInfo"))
	MainWindow_ListOfParticipantsView_InfoView_IKnow:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerIKnow"))
	MainWindow_ListOfParticipantsBtn_btn:setText(GetMultiLang("ml_CrossServerPKWindow&&CurrServerBattleInfo"))
end


--*********************************************************************
--初始化方法
--*********************************************************************
RoleStageTable = {} --显示的莲花
RoleViewTable = {} -- 显示的对手viewtable
ShowHeroData = {} --显示对手的玩家数据
ShowRankHeroData = {} --排行榜的玩家数据
myRank = nil --当前玩家的排名
CurUid =nil --当前玩家的uid
PollRankTable = {} --竞猜排行榜
AllRankList = {} --前100数据
PollListViewTable = {} -- 显示排行榜的人物动画的View
PollListStageTable = {}  --显示排行榜的莲花view
IsOnshowPoll = false 	--当前显示的竞猜
IsOnShowRank = false 	--当前显示的是排行榜
CurPollPlace = nil 		--当前竞猜的名次
CurPollUid = nil 		--竞猜的当前名次的uid
CurBattleEnemy = nil    -- 当前选择挑战的敌人
-- 构造对手数据
function CreateRoleViewData(DataTable)
	ShowHeroData = {}
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	playinfotable = json4lua_decode(json)
	ShowHeroData[1] = {}
	ShowHeroData[1].rank = DataTable.crossArena.rank
	myRank = DataTable.crossArena.rank
	ShowHeroData[1].name = playinfotable.customName
	ShowHeroData[1].currLeader = playinfotable.currLeader
	ShowHeroData[1].resID = GetDataFromDataCenterByKey("card_base&&"..playinfotable.currLeader.."&&resID2")
	ShowHeroData[1].zone = DataTable.crossArena.zone
	ShowHeroData[1].uid = DataTable.crossArena.uid
	CurUid = DataTable.crossArena.uid
	XCLOG("OK TEST CreateRoleViewData " ..#DataTable.users)
	for i,v in ipairs(DataTable.users) do
		ShowHeroData[i + 1] = {}
		ShowHeroData[i + 1].rank = v.rank
		if v.name == nil then
			v.name = ""
			v.currLeader = 101
			v.zone = 1
		end
		ShowHeroData[i + 1].name = v.name
		ShowHeroData[i + 1].currLeader = v.currLeader
		ShowHeroData[i + 1].resID = GetDataFromDataCenterByKey("card_base&&"..v.currLeader.."&&resID2")
		ShowHeroData[i + 1].zone = v.zone
		ShowHeroData[i + 1].uid = v.uid
		-- ShowHeroData[i + 1].startBattleTime = v.startbattleTime
	end
	XCLOG("OK TEST CreateRoleViewData11111 " .. json4lua_encode(ShowHeroData))

	local sortFunc = function(a, b) return tonumber(a.rank)<tonumber(b.rank) end
	table.sort(ShowHeroData, sortFunc)
	XCLOG("OK TEST CreateRoleViewData " .. json4lua_encode(ShowHeroData))
	CreateRoleView(MainWindow_PKOpponent_StageView, MainWindow_PKOpponent_RoleView)
end
-- 创建对手动画
function CreateRoleView(StageView, RoleView)
	DeleteRolesRemain()
	local len = #ShowHeroData
	if len > 20 then
		len = 20
	end
	for i=1,len do
		RoleStageTable[i]=AddRoleView(StageView, RoleView, ShowHeroData[i].rank , ShowHeroData[i].zone , ShowHeroData[i].name, 0 , 0)
		RoleViewTable[i]=CreateStandRoleView(StageView, RoleView, ShowHeroData[i].resID,ShowHeroData[i].rank , 0 , 0 , i ,i)
	end
	for i=1,len do
		RoleStageTable[i].baseView:setPosition(ArenaChallengerPosition[i].x,ArenaChallengerPosition[i].y)
		RoleStageTable[i].baseView:setHide(false)
	end
end
-- 添加一个对手动画
function AddRoleView(StageView, RoleView, rank , zone , name , bgW , bgH)
	local stageView = {}
	if ArenaRivalPlatformBgFile[rank] ~= nil then
		bgW = ArenaRivalPlatformBgSize[rank].w
		bgH = ArenaRivalPlatformBgSize[rank].h
		stageView.baseView = AddView(StageView, "stage", 300, 400, bgW, bgH, false, false)
		stageView.stage = AddImageView(stageView.baseView, "pbg", -bgW/2, -bgH-10, bgW, bgH, false, false, false, ArenaRivalPlatformBgFile[rank])
	else
		bgW = ArenaRivalPlatformBgDefaultWidth
		bgH = ArenaRivalPlatformBgDefaultHeight
		stageView.baseView = AddView(RoleView, "stage", 300, 400, bgW, bgH, false, false)
		stageView.stage = AddImageView(stageView.baseView, "pbg", -bgW/2, -bgH-10, bgW, bgH, false, false, false, ArenaRivalPlatformBgFileDefault)
	end
	
	stageView.bg 	= AddImageView(stageView.baseView, "rankbg", -63, -34, 126, 44, false, false, false, "png/arena/NameBg.png")
    stageView.rank 	= AddLabelView(stageView.baseView, "rank", 0, -23, 10, 20, 2, "Default-20", 20, nil, false, GetMultiLang("ml_Arena&&Rank") .. " " .. tostring(rank))
    
	stageView.level = AddLabelView(stageView.baseView, "name", 0, -46, 10, 20, 2, "Default-20", 20, nil, false, GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRankInfo", 2, tostring(zone), name))
	return stageView

end
-- 创建人物站立动画
function CreateStandRoleView(StageView, RoleView, resID , rank , bgW , bgH , i , index)
	if ArenaRivalPlatformBgFile[rank] ~= nil then
		bgW = ArenaRivalPlatformBgSize[rank].w
		bgH = ArenaRivalPlatformBgSize[rank].h
	else
		bgW = ArenaRivalPlatformBgDefaultWidth
		bgH = ArenaRivalPlatformBgDefaultHeight
	end
	local RV = CreateRoleViewStandByOnly(RoleView, RoleResIDFilter(resID), "rank" .. tostring(rank), false)
	XCLOG("OK SHOW DATAT TABLE " .. i)
	if ArenaRoleExcuePosition[rank] ~= nil then
		RoleStandOnXY(RV , ArenaChallengerPosition[i].x , ArenaChallengerPosition[i].y - bgH + ArenaRoleExcuePosition[rank].y - 7)
	else
		RoleStandOnXY(RV , ArenaChallengerPosition[i].x , ArenaChallengerPosition[i].y + ArenaRoleExcuePositionDefaultY - 113)
	end			
	ShowRoleAction(RV, kActionIDStandBy)
	PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)

	--挑战按钮
	local btn = AddButtonView(RoleView, i, ArenaChallengerPosition[i].x - bgW/2, ArenaChallengerPosition[i].y - 2*bgH + 20, 
		bgW, 2*bgH - 20, "OnPressChallengeRival", nil, nil, nil, false, nil, nil, nil, nil)
	btn:setDefaultClick(false)
	return RV
end
ShowInfoTable = {}
EnemyPetRes = ""
--初始化对手的数据
function CreateEnemyInfoData(StrTable)
	ShowInfoTable = {}
	ShowInfoTable.Enemy = {}
	if StrTable.user.alliance_id ~= 0 and StrTable.user.alliance_icon ~= nil and StrTable.user.alliance_name ~= nil then
		ShowInfoTable.Enemy.alliance_icon = "png/ui/alliance/allianceIcon/icon_" .. StrTable.user.alliance_icon ..".png"
		ShowInfoTable.Enemy.alliance_name = StrTable.user.alliance_name
	else
		ShowInfoTable.Enemy.alliance_icon = ""
		ShowInfoTable.Enemy.alliance_name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
	end
	
	XCLOG("OK SHOW StrTable.user.player_info " .. json4lua_encode(StrTable.user))
	ShowInfoTable.Enemy.battlePoint = StrTable.user.battlePoint
	ShowInfoTable.Enemy.level = StrTable.user.level
	ShowInfoTable.Enemy.customName = StrTable.user.name
	ShowInfoTable.Enemy.vipPoint = StrTable.user.vipPoint
	XCLOG("OK SHOW StrTable.user.user_formation.data " .. json4lua_encode(StrTable.user.user_formation.data[StrTable.user.user_formation.currId + 1]))
	ShowInfoTable.Enemy.CardIdTable = {}
	local team = StrTable.user.user_formation.data[StrTable.user.user_formation.currId + 1]
	for i,v in ipairs(team) do
		if v ~= 0 then
			table.insert(ShowInfoTable.Enemy.CardIdTable ,StrTable.user.user_card[tostring(v)].cardId)
			XCLOG("OK SHOW CARD ID " .. StrTable.user.user_card[tostring(v)].cardId)
		else
			table.insert(ShowInfoTable.Enemy.CardIdTable ,0)
		end
	end
	if StrTable.user.user_card["111"] ~=nil and StrTable.user.user_card["111"].cardId ~= nil then
		table.insert(ShowInfoTable.Enemy.CardIdTable, StrTable.user.user_card["111"].cardId)
		EnemyPetRes = GetPetResIdByskinId(StrTable.user.user_card["111"].data.skinId)
	else
		table.insert(ShowInfoTable.Enemy.CardIdTable ,0)
	end
	OnShowEnemyInfo()
end

--初始化排行榜对方的数据
function CreateEnemyRankInfoData(StrTable)
	XCLOG("OK SHOW CreateEnemyRankInfoData table" .. json4lua_encode(StrTable))
	ShowInfoTable = {}
	ShowInfoTable.Enemy = {}
	if StrTable.user.alliance_id ~= 0 then
		ShowInfoTable.Enemy.alliance_icon = "png/ui/alliance/allianceIcon/icon_" .. StrTable.user.alliance_icon ..".png"
		ShowInfoTable.Enemy.alliance_name = StrTable.user.alliance_name
	else
		ShowInfoTable.Enemy.alliance_icon = ""
		ShowInfoTable.Enemy.alliance_name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
	end
	XCLOG("OK SHOW StrTable.user.player_info " .. json4lua_encode(StrTable.user))
	ShowInfoTable.Enemy.battlePoint = StrTable.user.player_info.battlePoint
	ShowInfoTable.Enemy.level = StrTable.user.player_info.level
	ShowInfoTable.Enemy.customName = StrTable.user.player_info.customName
	ShowInfoTable.Enemy.vipPoint = StrTable.user.player_info.vipPoint
	XCLOG("OK SHOW StrTable.user.user_formation.data " .. json4lua_encode(StrTable.user.user_formation.data[StrTable.user.user_formation.currId + 1]))
	ShowInfoTable.Enemy.CardIdTable = {}
	local team = StrTable.user.user_formation.data[StrTable.user.user_formation.currId + 1]
	for i,v in ipairs(team) do
		if v ~= 0 then
			table.insert(ShowInfoTable.Enemy.CardIdTable ,StrTable.user.user_card[tostring(v)].cardId)
			XCLOG("OK SHOW CARD ID " .. StrTable.user.user_card[tostring(v)].cardId)
		else
			table.insert(ShowInfoTable.Enemy.CardIdTable ,0)
		end
	end
	if StrTable.user.user_card["111"] ~=nil and StrTable.user.user_card["111"].cardId ~= nil then
		table.insert(ShowInfoTable.Enemy.CardIdTable, StrTable.user.user_card["111"].cardId)
		EnemyPetRes = GetPetResIdByskinId(StrTable.user.user_card["111"].data.skinId)
	else
		table.insert(ShowInfoTable.Enemy.CardIdTable ,0)
	end
	XCLOG("OK SHOW SHOW ShowInfoTable " .. json4lua_encode(ShowInfoTable))
	OnShowEnemyInfo()
end
--显示对方的武侠信息
function OnShowEnemyInfo()
	XCLOG("OK SHOW ShowInfoTable.Enemy " .. json4lua_encode(ShowInfoTable.Enemy))
	EnemyViewTable.level:setText(ShowInfoTable.Enemy.level)
	EnemyViewTable.name:setText(ShowInfoTable.Enemy.customName)
	EnemyViewTable.VipIcon:setImage("png/arena/v" .. DataCenterVipExp2Level(ShowInfoTable.Enemy.vipPoint) .. ".png")
	EnemyViewTable.alliance_name:setText(ShowInfoTable.Enemy.alliance_name)
	EnemyViewTable.alliance_icon:setImage(ShowInfoTable.Enemy.alliance_icon)
	EnemyViewTable.battlePointLable:setText(GetMultiLang("ml_FriendListWindow&&force"))
	EnemyViewTable.battlePoint:setText(ShowInfoTable.Enemy.battlePoint)
	for i=1,6 do
		if ShowInfoTable.Enemy.CardIdTable[i] ~= 0 then
			local cardData = GetDataFromDataCenterByKey("card_base&&"..ShowInfoTable.Enemy.CardIdTable[i])
			local elementType = CARD_ELEMENT_DICT[cardData.elementAttr]
    		local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(cardData.talent)

			thisGroup:RetainDynamicImage(heroBgUrl)
			EnemyViewTable.Hero[i].Bg:setImage(heroBgUrl)

			local heroUrl = "png/role/" .. RoleResIDFilter(cardData.resID2) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			if i == 6 then
				heroUrl = "png/role/" .. EnemyPetRes .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			end
    		thisGroup:RetainDynamicImage(heroUrl)
			EnemyViewTable.Hero[i].Card:setImage(heroUrl)

			local elementIconUrl = "png/ui/icons/element_" .. elementType .. ".png"
			thisGroup:RetainDynamicImage(elementIconUrl)
			EnemyViewTable.Hero[i].Element:setImage(elementIconUrl)

			thisGroup:RetainDynamicImage(heroFrameUrl)
			EnemyViewTable.Hero[i].Frame:setImage(heroFrameUrl)
			
			RearrangeStarIndicator(EnemyViewTable.Hero[i].Stars, cardData.starLevel, cardData.maxStarLevel, 105, 105, 0)
		else
			EnemyViewTable.Hero[i].Bg:setImage("png/ui/frames/hero_frame_empty.png")
			EnemyViewTable.Hero[i].Card:setImage("")
			EnemyViewTable.Hero[i].Element:setImage("")
			EnemyViewTable.Hero[i].Frame:setImage("")
			RearrangeStarIndicator(EnemyViewTable.Hero[i].Stars,0, 0, 105, 105, 0)
		end
	end
	if IsOnShowRank == true then
		MainWindow_Affirmance_OurTeam:setHide(true)
		MainWindow_Affirmance_Fight:setHide(true)
	else
		CreatOurTeamHero()
		MainWindow_Affirmance_OurTeam:setHide(false)
		MainWindow_Affirmance_Fight:setHide(false)
	end
	MainWindow_ArenaPollView:setHide(true)
	MainWindow_ArenaHistoryEntry:setHide(true)
	MainWindow_ListOfParticipantsBtn:setHide(true)
end
--创建本玩家的详细武侠信息
function CreatOurTeamHero()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	XCLOG("OK SHOW UserArchive&&user_formation " .. json)
	local userdata = json4lua_decode(json)
	local TeamData = userdata.data[userdata.currId + 1]
	local UserCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
	XCLOG("OK SHOW CARD " ..UserCardJson)
	local UserCardData = json4lua_decode(UserCardJson)
	local ourteamCardId = {}
	for i,v in ipairs(TeamData) do
		if v ~= 0 then
			table.insert(ourteamCardId, UserCardData[tostring(v)].cardId)
		else
			table.insert(ourteamCardId, 0)
		end
	end
	if UserCardData["111"] ~= nil and UserCardData["111"].cardId ~= nil then
		table.insert(ourteamCardId, UserCardData["111"].cardId)
	else
		table.insert(ourteamCardId, 0)
	end
	for i=1,6 do
		if ourteamCardId[i] ~= 0 then
			local cardData = GetDataFromDataCenterByKey("card_base&&"..ourteamCardId[i])
			local elementType = CARD_ELEMENT_DICT[cardData.elementAttr]
    		local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(cardData.talent)

			thisGroup:RetainDynamicImage(heroBgUrl)
			OurTeamViewTable[i].Bg:setImage(heroBgUrl)
			local heroUrl = "png/role/" .. RoleResIDFilter(cardData.resID2) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			if i == 6 then
				heroUrl = "png/role/" ..GetPetResIdByskinId(UserCardData["111"].data.skinId).. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			end
    		thisGroup:RetainDynamicImage(heroUrl)
			OurTeamViewTable[i].Card:setImage(heroUrl)

			local elementIconUrl = "png/ui/icons/element_" .. elementType .. ".png"
			thisGroup:RetainDynamicImage(elementIconUrl)
			OurTeamViewTable[i].Element:setImage(elementIconUrl)

			thisGroup:RetainDynamicImage(heroFrameUrl)
			OurTeamViewTable[i].Frame:setImage(heroFrameUrl)
			
			RearrangeStarIndicator(OurTeamViewTable[i].Stars, cardData.starLevel, cardData.maxStarLevel, 105, 105, 0)
		else
			OurTeamViewTable[i].Bg:setImage("png/ui/frames/hero_frame_empty.png")
			OurTeamViewTable[i].Card:setImage("")
			OurTeamViewTable[i].Element:setImage("")
			OurTeamViewTable[i].Frame:setImage("")
			RearrangeStarIndicator(OurTeamViewTable[i].Stars,0, 0, 105, 105, 0)
		end
	end
end

OnShowPollViewTable = {}
--显示竞猜view
function OnShowPoll(PollTable)
	CrossPoll()
end
--创建竞猜view
function CreatePollView()
	local ItemWidth = 100
	local PosY = 5
	XCLOG("OK SHOW OnShowPoll TABLE VIEW " .. json4lua_encode(PollRankTable))
	for i=1,PollNum do
		AddOneLinePoll(MainWindow_PollInfoView_PollList, ""..i, 0, ItemWidth * (i - 1 ) + PosY, 592, 98 , PollRankTable[tostring(i)], i)
	end
	MainWindow_PollInfoView_PollList:setSize(MainWindow_PollInfoView_PollList:getWidth(), MainWindow_PollInfoView_PollList:getHeight())
	MainWindow_PollInfoView:setHide(false)
end
--添加一个可以竞猜的位置
function AddOneLinePoll(addView, Tag, x, y, w, h, data, index)
	if OnShowPollViewTable[index] == nil then
		local baseview = AddView(addView, Tag, x, y, w, h, true, false)
		local Bg = AddImageView(baseview, "Bg", 0, 0, w, h, false, false, false, "png/ui/windows/CrossServerPKWindow/yellowish_line.png")
		-- local rank = AddLabelView(baseview, "rank", 25, 35, 100, 30, AlignLeft, "Default-24", 24, ffffffff, false, GetMultiLang2("ml_ElementActivityWindow&&rank_reward_title",1 ,index))
		local rank = AddLabelView(baseview, "rank", 25, 35, 100, 30, AlignLeft, "Default-24", 24, ffffffff, false, "NO."..index)
		local heroUrl
		local pollInfo  
		if data == nil then
			heroUrl = "png/ui/generalBackground/bag_add_bg.png"
			pollInfo = AddLabelView(baseview, "rank", 200, 35, 200, 30, AlignLeft, "Default-24", 24, ffffffff, false, GetMultiLang("ml_CrossServerPKWindow&&CrossServerSelectPoll"))
		else
			if data.currLeader == nil or  data.zone == nil or data.customName == nil  then
				data.currLeader = 101
				data.zone = 1
				data.customName = ""
			end
			local resID2 = GetDataFromDataCenterByKey("card_base&&"..data.currLeader.."&&resID2")
			heroUrl = "png/role/" .. RoleResIDFilter(resID2) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			pollInfo = AddLabelView(baseview, "rank", 200, 35, 200, 30, AlignLeft, "Default-24", 24, ffffffff, false, GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRankInfo", 2, data.zone, data.customName))
		end
		local AddBg = AddImageView(baseview, "AddBg", 110, 5, 83, 84, false, false, false, heroUrl)
		local AddButton = AddButtonView(baseview, Tag, 0, 0, w - 100 , h , "AddPollToTable", "", 1, fffffff, false)
		thisGroup:RetainDynamicImage("png/ui/windows/CrossServerPKWindow/PollCorrect.png")
		local guess = AddImageView(baseview, "guess", 380, 2, 98, 101, true, false, false, "png/ui/windows/CrossServerPKWindow/PollCorrect.png")
		XCLOG("OK SHOW RewardsTable is " .. json4lua_encode(RewardsTable))
		local rewarId 
		for k,v in pairs(RewardsTable["1"].pollItem) do
			rewarId = v.id
		end
		local reward = GetDataFromDataCenterByKey("item_base&&"..rewarId)
		XCLOG("OK SHOW ITEM URL"..json4lua_encode(reward))
		AddImageView(baseview, "reward", 510, 13, 69, 69, false, false, false, ITEM_TYPE_TO_RES_PATH[reward.type] .. reward.icon)
		XCLOG("OK SHOW ITEM URL " .. ITEM_TYPE_TO_RES_PATH[reward.type] .. reward.icon)
		AddButtonView(baseview, rewarId, 510, 13, 69, 69, "ShowItemInfo", "", 1, fffffff, false)
		AddButton:setDefaultClick(false)
		OnShowPollViewTable[index] = {}
		OnShowPollViewTable[index].baseview = baseview
		OnShowPollViewTable[index].guess = guess
		OnShowPollViewTable[index].rank = rank
		OnShowPollViewTable[index].AddBg = AddBg
		OnShowPollViewTable[index].pollInfo = pollInfo
	else
		if data == nil then
			XCLOG("OK SHOW ERR INDEX" .. index)
			heroUrl = "png/ui/generalBackground/bag_add_bg.png"
			OnShowPollViewTable[index].AddBg:setImage(heroUrl)
			thisGroup:RetainDynamicImage(heroUrl)
			OnShowPollViewTable[index].pollInfo:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerSelectPoll"))	
		else
			if data.currLeader == nil or  data.zone == nil or data.customName == nil  then
				data.currLeader = 101
				data.zone = 1
				data.customName = ""
			end
			local resID2 = GetDataFromDataCenterByKey("card_base&&"..data.currLeader.."&&resID2")
			heroUrl = "png/role/" .. RoleResIDFilter(resID2) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
			thisGroup:RetainDynamicImage(heroUrl)
			OnShowPollViewTable[index].AddBg:setImage(heroUrl)
			OnShowPollViewTable[index].pollInfo:setText(GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRankInfo", 2, data.zone, data.customName))	
		end
	end
end
OnShowAllPollListTable = {}
--点击竞猜的名次
function AddPollToTable(self)
	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()

	if hour >= PollEndTime or weekday ~= 7 then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_CrossServerPKWindow&&CrossServerPollTimeEnd"), nil, nil, nil, nil, false)
		return
	end
	XCLOG("OK AddPollToTable INDEX IS 1")
	IsOnshowPoll = true
	XCLOG("OK AddPollToTable INDEX IS 2")
	-- IsOnShowRank = false
	XCLOG("OK AddPollToTable INDEX IS 3")
	local parent = self:getSuper()
	XCLOG("OK AddPollToTable INDEX IS 4")
	local index = tonumber(parent:getTag())
	XCLOG("OK INDEX IS 1")
	XCLOG("OK INDEX IS "..index)
	CurPollPlace = index
	GetCrossRank()
end
--隐藏竞猜view
function OnHidePoll(self)
	local tag = self:getTag()
	if tag ~= nil and tag == "SavePoll" then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&SaveQuizSuccess"), nil, nil, nil)
	end
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	MainWindow_PollInfoView:setHide(true)
	IsOnshowPoll = false
	HideToolTip()
end
--显示可以竞猜的玩家view
function OnshowAllPollListView()
	MainWindow_AllPollListView:setHide(false)
	AddOneAllPollList()
	
end
--隐藏可以竞猜的玩家view
function OnHideAllPollListView()
	MainWindow_AllPollListView:setHide(true)
end

ListNum = 100
--添加可以竞猜的玩家list
function AddOneAllPollList()
	local ItemWidth  = 590
	local ItemHeight = 44
	local posY = 2
	for i=1,ListNum do
		AddOneOnePollToList(MainWindow_AllPollListView_PollList, ""..i, 0,ItemHeight * (i - 1 ) + posY, ItemWidth, ItemHeight - posY, ShowRankHeroData[i], i)
	end
	MainWindow_AllPollListView_PollList:setSize(MainWindow_AllPollListView_PollList:getWidth(), MainWindow_AllPollListView_PollList:getHeight())
end
--添加一个可以竞猜的玩家
function AddOneOnePollToList(addView, Tag, x, y, w, h, data, index)
	if OnShowAllPollListTable[index] == nil then
		if data ~= nil then
			local baseview = AddView(addView, Tag, x, y, w, h, true, false)
			if index%2 ==1 then
				local Bg = AddImageView(baseview, "Bg", 0, 0, w, h, false, false, false, "png/ui/windows/CrossServerPKWindow/blue_line_bg.png")
			else
				local Bg = AddImageView(baseview, "Bg", 0, 0, w, h, false, false, false, "png/ui/windows/CrossServerPKWindow/dull_red_line_bg.png")
			end
			local PollInfo = AddLabelView(baseview, "rank", 13, 11, 160, 22, AlignLeft, "Default-20", 20, ffffffff, false, GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRankInfo", 2, data.zone, data.name))
			local BattlePoint = AddLabelView(baseview, "rank", 240, 11, 160, 22, AlignLeft, "Default-20", 20, ffffffff, false, GetMultiLang("ml_FriendListWindow&&force")..data.battlePoint)
			local LastWeekRank
			if data.lastRank ~= nil then
				LastWeekRank = AddLabelView(baseview, "rank", 430, 11, 160, 22, AlignLeft, "Default-20", 20, ffffffff, false, GetMultiLang2("ml_CrossServerPKWindow&&CrossServerLastWeekRank" , 1, data.lastRank))
			else
				LastWeekRank = AddLabelView(baseview, "rank", 430, 11, 160, 22, AlignLeft, "Default-20", 20, ffffffff, false, GetMultiLang2("ml_CrossServerPKWindow&&CrossServerLastWeekRank" , 1, index))
			end
			local button = AddButtonView(baseview, Tag, 0, 0,  w, h, "OnClickPollList", "", 1, fffffff, false)
			button:setDefaultClick(false)
			OnShowAllPollListTable[index] = {}
			OnShowAllPollListTable[index].PollInfo = PollInfo
			OnShowAllPollListTable[index].BattlePoint = BattlePoint
			OnShowAllPollListTable[index].LastWeekRank = LastWeekRank
		end
	else
		if data ~= nil  then
			OnShowAllPollListTable[index].PollInfo:setText(GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRankInfo", 2, data.zone, data.name))
			OnShowAllPollListTable[index].BattlePoint:setText(data.battlePoint)
			OnShowAllPollListTable[index].LastWeekRank:setText(GetMultiLang2("ml_CrossServerPKWindow&&CrossServerLastWeekRank" , 1, index))
		end
	end
end
--点击要竞猜的玩家
function OnClickPollList(self)
	local parent = self:getSuper()
	local index =tonumber(parent:getTag()) 
	XCLOG("OK INDEX IS "..CurPollPlace.." IS "..json4lua_encode(ShowRankHeroData[index]))
	local pollUser = {CurPollPlace, ShowRankHeroData[index].uid ,ShowRankHeroData[index].currLeader ,ShowRankHeroData[index].zone, ShowRankHeroData[index].name}
	CrossPoll(1, pollUser)
end
--工具
function RoleStandOnXY(RoleInstance, X, Y)
	local standY = Y - RoleInstance.FootPosY
	RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end
--删除对手动画
function DeleteRoles()
	XCLOG("OK IN DeleteRoles")
	if RoleViewTable ~= nil and RoleViewTable ~= {} then 
		for k,v in pairs(RoleViewTable) do
			DeleteRoleStandByOnly(MainWindow_PKOpponent_RoleView , v)
		end
	end
	RoleViewTable = {}
	MainWindow_PKOpponent_StageView:deleteAllSubView()
	MainWindow_PKOpponent_RoleView:deleteAllSubView()
	
end
--删除排行榜的武侠动画
function DeletePollListViewTable()
	if PollListStageTable ~= nil and PollListStageTable ~= {} then
		for k,v in pairs(PollListStageTable) do
			DeleteRoleStandByOnly(MainWindow_ChartsRoleView_RoleView , v)
		end
	end
	PollListStageTable = {}
	MainWindow_ChartsRoleView_RoleView:deleteAllSubView()
	MainWindow_ChartsRoleView_StageView:deleteAllSubView()
end
--初始化排行榜数据
function CreatChartsRoleData()
	XCLOG("OK SHOW heroTable is " .. json4lua_encode(AllRankList))
	local index = 1
	for i,v in pairs(AllRankList.info) do
		if i ~= "updateTime" then
			XCLOG("OK SHOW v is " .. json4lua_encode(v) .. " key " .. i)
			ShowRankHeroData[index] = {}
			ShowRankHeroData[index].rank = v.rank
			ShowRankHeroData[index].name = tostring(v.customName)
			if v.currLeader == nil then
				v.currLeader = 101
			end
			ShowRankHeroData[index].currLeader = v.currLeader
			XCLOG("ShowRankHeroData[index].currLeader" .. v.currLeader)
			ShowRankHeroData[index].resID = GetDataFromDataCenterByKey("card_base&&"..ShowRankHeroData[index].currLeader.."&&resID2")
			if v.zone == nil then
				v.zone = 1
			end
			ShowRankHeroData[index].zone = v.zone

			ShowRankHeroData[index].uid = v.uid
			if v.battlePoint == nil then
				v.battlePoint = 100000
			end
			ShowRankHeroData[index].battlePoint = v.battlePoint
			index = index + 1
		end
	end
	local sortFunc = function(a, b) return tonumber(a.rank)<tonumber(b.rank) end
	table.sort(ShowRankHeroData, sortFunc)
	XCLOG("OK TEST CreatChartsRoleData " .. json4lua_encode(ShowRankHeroData))
	if IsOnshowPoll == true then
    	OnshowAllPollListView()
	elseif IsOnShowRank == true then
	    CreateRankRoleView(MainWindow_ChartsRoleView_RoleView, MainWindow_ChartsRoleView_RoleView)
    end
end
--创建排行榜
function CreateRankRoleView(StageView, RoleView)
	DeleteRolesRemain()
	local len  = #ShowRankHeroData
	if len > 20  then
		len = 20
	end
	for i=1,len do
		PollListViewTable[i]=AddRoleView(StageView, RoleView, ShowRankHeroData[i].rank, ShowRankHeroData[i].zone, ShowRankHeroData[i].name, 0, 0)
		PollListStageTable[i]=CreateStandRoleView(StageView, RoleView, ShowRankHeroData[i].resID, i, 0, 0, i, i)
	end
	for i=1,len do
		PollListViewTable[i].baseView:setPosition(ArenaChallengerPosition[i].x,ArenaChallengerPosition[i].y) 
		PollListViewTable[i].baseView:setHide(false)
	end
end
--*********************************************************************
--调用接口，获取数据
--*********************************************************************
--获取对手
function OnGetCrossArenaInfo()
    local requestData = {}
    requestData[1] = "Battle.getCrossArenaInfo"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetCrossArenaInfoCallBack", 1)

end
--获取对手回调
function OnGetCrossArenaInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
    if ec == 0 then
    	XCLOG("OK SHOW OnGetCrossArenaInfoCallBack" .. str)
    	local jsonTable = json4lua_decode(str)
    	
    	if jsonTable.flag ==nil then
    		CreateRoleViewData(jsonTable)
    	elseif jsonTable.flag == 0 then
    		MainWindow_ChartsRoleView:setHide(false)
    		MainWindow_SlideBtn:setHide(false)
			MainWindow_TopPanel:setHide(false)
			MainWindow_TopPanel_RankList:setHide(true)
			MainWindow_BackButton:setHide(true)
			IsOnshowPoll = false
			IsOnShowRank = true
			GetCrossRank()
    	end
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--用uid 获取玩家详情
function GetViewUserInfo(battleId,rank,zone)
	local requestData = {}
	if IsOnShowRank == true then
		requestData[1] ="User.viewUserDetail" 
	else
		requestData[1] = "Battle.getCrossArenaUserDetail"
	end
	requestData[2] = {battleId,rank,zone}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetViewUserInfoCallBack", 1)
end
--获取玩家详情回调
function GetViewUserInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
    if ec == 0 then
    	XCLOG("OK SHOW GetViewUserInfoCallBack" .. str)
    	local jsonTable = json4lua_decode(str)
    	if jsonTable.flag == 0 then
    		CreateEnemyInfoData(jsonTable)
    	else
    		CreateEnemyRankInfoData(jsonTable)
    	end
    	MainWindow_Affirmance:setHide(false)
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end

--获取所有排名
function GetCrossRank()
	if UpRankData == false then
		if IsOnshowPoll == true then
    		OnshowAllPollListView()
		elseif IsOnShowRank == true then
	    	CreateRankRoleView(MainWindow_ChartsRoleView_RoleView, MainWindow_ChartsRoleView_RoleView)
    	end
		if IsBattleEnd == true then
			sendEvent(EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true)
			if ( AllRankList.final ~= nil and AllRankList.final ~= 1 ) or AllRankList.final == nil then
				ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&GetCrossfinallyRank"), nil, nil,  GetCrossRank)
				UpRankData = true
    			return
    		end
    		IsBattleEnd = false
    		InitGuessView()
    	end
		return
	end
	local requestData = {}
	requestData[1] = "Battle.getCrossRank"
	local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetCrossRankCallBack", 1)
end
--获取所有排名回调
function GetCrossRankCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	XCLOG("OK SHOW GetCrossRankCallBack" .. str)
    	AllRankList = json4lua_decode(str)
    	CreatChartsRoleData()
    	if IsBattleEnd == true then
    		sendEvent(EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true)
    		if ( AllRankList.final ~= nil and AllRankList.final ~= 1 ) or AllRankList.final == nil  then
    			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&GetCrossfinallyRank"), nil, nil,  GetCrossRank)
    			return
    		end
    		IsBattleEnd = false
    		InitGuessView()
    		return
    	end
    	UpRankData = false
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--开始战斗
function StartCrossArenaBattle(battleId,rank)
	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
	if hour >= CrossSerVerEndTime or weekday ~= 7 then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_CrossServerPKWindow&&CrossServerEnd"), nil, nil, nil, nil, false)
		return
	elseif hour == 21 and min >= 58 and weekday == 7 then
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_CrossServerPKWindow&&CrossServerBattleSoonEnd"), nil, nil, nil, nil, false)
		return
	end
	-- HideAffirmanceView()
 --    local bos = ByteArrayOutputStream()
 --    bos:writeUTF8(ShowHeroData[CurBattleEnemy].uid)
 --    bos:writeUTF8(ShowHeroData[CurBattleEnemy].rank)
 --    bos:writeUTF8(ShowHeroData[CurBattleEnemy].zone)
 --    local bis = OutputStreamToInputStream( bos )
	-- sendEvent( EVENT_ARENA_START_CROSS_SERVER_PVP, bis, "Arena", true)
	-- showWindow("Arena")
	-- HideGroup()
	-- local requestData = {}
	-- requestData[1] = "Battle.startCrossArenaBattle"
	-- requestData[2] = {battleId,rank}
	-- local requestDataJsonStr = json4lua_encode(requestData)
 --    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
 --    sendBackEndRequest(thisGroup, requestDataJsonStr, "StartCrossArenaBattleCallBack", 1)
 	local requestJsonStr = "[\"Battle.getCrossArenaBattleReport\",[" .. ShowHeroData[CurBattleEnemy].uid .. "]]"
    sendBackEndRequest(thisGroup, requestJsonStr, "StartCrossArenaBattleCallBack", 0)
end
--开始战斗,回调
function StartCrossArenaBattleCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	XCLOG("OK SHOW StartCrossArenaBattleCallBack" .. str)
    	local enemyData  = json4lua_decode(str)
    	if enemyData.flag ~=nil and enemyData.flag == 0 then
    		XCLOG("OK SHOW ArenaBattle")
    		HideAffirmanceView()
    		local bos = ByteArrayOutputStream()
    		bos:writeUTF8(ShowHeroData[CurBattleEnemy].uid)
    		bos:writeUTF8(ShowHeroData[CurBattleEnemy].rank)
    		bos:writeUTF8(ShowHeroData[CurBattleEnemy].zone)
    		XCLOG("OK SHOW ArenaBattle2")
    		bos:writeUTF8(str)
    		XCLOG("OK SHOW ArenaBattle3")
    		local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_ARENA_START_CROSS_SERVER_PVP, bis, "Arena", true)
			showWindow("Arena")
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
end
function onRefreshCrossArena()
	OnGetCrossArenaInfo()
	HideAffirmanceView()
end
--1进行竞猜 2获取竞猜
--竞猜
function CrossPoll(PollType,usertable)
	local requestData = {}
	requestData[1] = "Battle.crossPoll"
	if PollType == nil then
		requestData[2] = {2}
	else
		requestData[2] = {1,usertable}
		local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()

		if hour >= PollEndTime or weekday ~= 7 then
			ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_CrossServerPKWindow&&CrossServerPollTimeEnd"), nil, nil, nil, nil, false)
			return
		end
	end
	local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    if PollType == nil then
    	sendBackEndRequest(thisGroup, requestDataJsonStr, "GetCrossPollCallBack", 1)
	else
		sendBackEndRequest(thisGroup, requestDataJsonStr, "CrossPollCallBack", 1)
	end
end
--获取竞猜回调
function GetCrossPollCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	XCLOG("OK SHOW GetCrossPollCallBack" .. str)
    	local polltable = json4lua_decode(str)
    	if polltable.poll == nil then
    		polltable.poll = {}
    	end
    	PollRankTable = polltable.poll
    	XCLOG("OK SHOW GetCrossPollCallBack polltable.poll " .. json4lua_encode(PollRankTable))
    	if IsBattleEnd == true then
    		GetCrossRank()
    		XCLOG("OK SHOW IsBattleEnd is true")
    		return
    	end
    	sendEvent(EVENT_HIDE_HEADER, nil, "UIMainFrame")
    	CreatePollView()
    	local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
    	XCLOG("OK SHOW CURR TIME " .. hour)

    	if hour >= CrossSerVerEndTime or weekday ~= 7  then
    		InitGuessView()
    	end
    	
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--竞猜回调
function CrossPollCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	XCLOG("OK SHOW CrossPollCallBack" .. str)
    	MainWindow_AllPollListView:setHide(true)
    	CrossPoll()
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end

--领取奖励
function CrossPollEnd()
	local requestData = {}
	requestData[1] = "Battle.crossPollEnd"
	local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "CrossPollEndCallBack", 1)
end
--领取奖励回调
function CrossPollEndCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	XCLOG("OK SHOW CrossPollEndCallBack" .. str)
    	local infotable = json4lua_decode(str)
    	if infotable.count ~= nil and infotable.count == 0 then
    		--奖励为0
    		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&CrossServerCrossPoll0"), nil, nil, nil, nil, false)
    	elseif infotable.flag == nil then
    		InitPlayerData()
    		-- ShowMessage(MainWindow, "hint", nil, "领取奖励成功", nil, nil, nil, nil, false)
    		local rewardsStr = GetRewardsString(json4lua_encode(infotable.pollItem))
            CheckShowTrumpTip(rewardsStr)
            local bos = ByteArrayOutputStream()
            bos:writeUTF8(rewardsStr)
            local bis = OutputStreamToInputStream(bos)
            sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
    	elseif infotable.flag ~= nil and infotable.flag == 0 then
    		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_CrossServerPKWindow&&CrossServerCrossPollLose"), nil, nil, nil, nil, false)
    	else
    		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    	end
    	
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--***************************************************
--按钮的点击事件
--***************************************************
function OnGoBackButtonPressed()
	XCLOG("OK SHOW OnGoBackButtonPressed")
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end
--点击排行榜武侠或者对手
function OnPressChallengeRival(self)
	local index = tonumber(self:getTag())
	XCLOG("OK IN OnPressChallengeRival index:" .. index)
	
	if IsOnShowRank  == true then
		if CurUid == ShowRankHeroData[index].uid then
			return
		end
		GetViewUserInfo(ShowRankHeroData[index].uid,ShowRankHeroData[index].rank,ShowRankHeroData[index].zone)
	else
		if CurUid == ShowHeroData[index].uid then
			return
		end
		GetViewUserInfo(ShowHeroData[index].uid,ShowHeroData[index].rank,ShowHeroData[index].zone)
	end
	
	CurBattleEnemy = index
	
	MainWindow_ArenaPollView:setHide(true)
	MainWindow_ArenaHistoryEntry:setHide(true)
	if IsOnShowRank == true then
		MainWindow_Affirmance_Fight:setHide(true)
	else
		MainWindow_Affirmance_Fight:setHide(false)
	end
end
--隐藏双方详情
function HideAffirmanceView()
	MainWindow_ArenaPollView:setHide(false)
	MainWindow_ArenaHistoryEntry:setHide(false)
	MainWindow_ListOfParticipantsBtn:setHide(false)
	MainWindow_Affirmance:setHide(true)
end
--点击挑战按钮
function OnBeganBattle()
	-- local BattleCooldownTime = 60
	-- local QuitCooldownTime = 180
	-- local EnemyStartTime = CurrTime - ShowHeroData[CurBattleEnemy].startBattleTime
	-- local playEndBattleTime = CurrTime - CurrHeroEndBattleTime
	-- local playStartBattleTime = CurrTime - CurrHeroStartBattleTime
	-- XCLOG("OK SHOW playStartBattleTime " .. playStartBattleTime .. "  " .. playEndBattleTime)
	-- if CurrHeroStartBattleTime > CurrHeroEndBattleTime and CurrTime - CurrHeroStartBattleTime < 300 then
	-- 	ShowMessage(MainWindow, "hint", nil,GetMultiLang2("ml_CrossServerPKWindow&&BattleCooldown",1,CurrTime - CurrHeroStartBattleTime), nil, nil, nil, nil, false)
	-- end
	-- if playEndBattleTime > BattleCooldownTime and playStartBattleTime > 100 then
		StartCrossArenaBattle(ShowHeroData[CurBattleEnemy].uid,ShowHeroData[CurBattleEnemy].rank)
	-- 	return
	-- end
	-- if EnemyStartTime < QuitCooldownTime then
	-- 	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&BattleInProgressPrompt"), nil, nil, nil, nil, false)
	-- 	return
	-- end
	-- local Mintime 
	-- if playStartBattleTime > QuitCooldownTime then
	-- 	Mintime = playEndBattleTime
	-- 	Mintime = BattleCooldownTime - math.floor(Mintime)
	-- else
	-- 	Mintime = playStartBattleTime
	-- 	Mintime = QuitCooldownTime - math.floor(Mintime)
	-- end
	-- ShowMessage(MainWindow, "hint", nil,GetMultiLang2("ml_CrossServerPKWindow&&BattleCooldown",1,Mintime), nil, nil, nil, nil, false)
		
	XCLOG("OK 攻击" .. ShowHeroData[CurBattleEnemy].uid .."  " .. ShowHeroData[CurBattleEnemy].rank)
	
end
--显示排行榜
function OnshowChartsRoleView()
	MainWindow_ChartsRoleView:setHide(false)
	MainWindow_SlideBtn:setHide(false)
	MainWindow_TopPanel:setHide(true)
	MainWindow_SlideBtn:setHide(false)
	MainWindow_BackButton:setHide(false)
	MainWindow_ArenaPollView:setHide(false)
	MainWindow_ArenaHistoryEntry:setHide(false)
	MainWindow_ListOfParticipantsBtn:setHide(false)
	IsOnshowPoll = false
	IsOnShowRank = true
	MainWindow_ChartsRoleView_RoleView:setY(0)
	GetCrossRank()
end

--按钮的滑动
FrontBgSlantY=nil -- 滑动的距离
SlideSpeed = 1
IsOnSlide = false
function OnSlideSpeedValueSlider(button, value, startY)
	IsOnSlide = true
	XCLOG("value ... " .. value )
    XCLOG("startX ... " .. startY )
    if value>640 or value<-640 then
    	return
    end
    FrontBgSlantY = MainWindow_ChartsRoleView_RoleView:getY()-(value*SlideSpeed)
    XCLOG("OK SHOW YYYYYYYY" .. FrontBgSlantY)
    if FrontBgSlantY < -1240 then
    	FrontBgSlantY = -1240
    elseif FrontBgSlantY > 0 then
    	FrontBgSlantY = 0
    end
    MainWindow_ChartsRoleView_RoleView:setY(FrontBgSlantY)
    MainWindow_ItemBg:setY(FrontBgSlantY*0.163)
    MainWindow_sun:setY(350 + FrontBgSlantY*0.163)
end
function OnButtonClick(self , x , y)
	if IsOnSlide == true then
		IsOnSlide = false
		return
	end
	y=y+(MainWindow_ChartsRoleView_RoleView:getY()*-1)
	local index  = ISClickDefend(x,y)
	XCLOG("OK SHOW INDEX WHO  "..x.."  "..y.." " ..index )
	if index == 0 or CurUid == ShowRankHeroData[index].uid  then
		return
	end
	GetViewUserInfo(ShowRankHeroData[index].uid,ShowRankHeroData[index].rank,ShowRankHeroData[index].zone)
end
-- 判断是否点击到了武侠
function ISClickDefend(x,y)
	local bgW = 0
	local bgH = 0
	for i,v in ipairs(ArenaChallengerPosition) do
		if ArenaRivalPlatformBgFile[i] ~= nil then
			bgW = ArenaRivalPlatformBgSize[i].w
			bgH = ArenaRivalPlatformBgSize[i].h
		else
			bgW = ArenaRivalPlatformBgDefaultWidth
			bgH = ArenaRivalPlatformBgDefaultHeight
		end
		if x > v.x - bgW/2 and x < v.x - bgW/2 + bgW and y > v.y - 2*bgH + 20 and y < v.y + 2*bgH - 20 then
			return i
		end
	end
	return 0
end
function showWindow( windowName,showBlackScreen,addToStack )
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool(true)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
-- 隐藏竞猜面板
function OnHidePollListView()
	MainWindow_ChartsRoleView:setHide(true)
	MainWindow_TopPanel:setHide(false)
	MainWindow_ArenaPollView:setHide(false)
	MainWindow_ArenaHistoryEntry:setHide(false)
	MainWindow_ListOfParticipantsBtn:setHide(false)
	CreateRoleView(MainWindow_PKOpponent_StageView, MainWindow_PKOpponent_RoleView)
	IsOnShowRank = false
	MainWindow_SlideBtn:setHide(true)
	MainWindow_BackButton:setHide(true)
    MainWindow_ItemBg:setY(0)
end
--显示规则面板
function OnShowRulePanelView()
	MainWindow_RuleView:setHide(false)
end
function OnHideRulePanelView()
	MainWindow_RuleView:setHide(true)
end

--规则面板
--规则面板
RuleContentKeys = {}
-- RuleContentKeys[1] = "CrossServerRuleTitle"
RuleContentKeys[1] = "CrossServerRuleInfo1"
RuleContentKeys[2] = "CrossServerRuleInfo2"
RuleContentKeys[3] = "CrossServerRuleInfo3"
RuleContentKeys[4] = "CrossServerRuleInfo4"
RuleContentKeys[5] = "CrossServerRuleInfo5"
RuleContentKeys[6] = "CrossServerRuleInfo6"

RuleContentColors = {}
RuleContentColors[1] = "fff4bf03"
RuleContentColors[2] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[3] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[4] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[5] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[6] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[7] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[8] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[9] = FONT_COLOR_TOOTH_WHITE
function RulePanelInfo()
	local tmpKey = nil
	local tmpColor = nil
	local tmpContent = nil
	local length = #RuleContentKeys
	MainWindow_RuleView_RulePanelView_Title:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerRuleTitle"))
	local RewardsTable = GetDataFromDataCenterByKey("service_match_reward")

	local reward1 = ""
	for k,v in pairs(RewardsTable["1"].rankItem) do
		reward1 =reward1 .. "\n\t"..GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. ";"
	end

	local reward2 = "" 
	for k,v in pairs(RewardsTable["2"].rankItem) do
		reward2 =reward2.. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end

	local reward3 = ""
	for k,v in pairs(RewardsTable["3"].rankItem) do
		reward3 =reward3.. "\n\t" ..  GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	
	end

	local reward4 = ""
	for k,v in pairs(RewardsTable["4"].rankItem) do
		reward4 =reward4.. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end

	local reward7 = ""
	for k,v in pairs(RewardsTable["7"].rankItem) do
		reward7 = reward7.. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end
	local reward11 = ""
	
	for k,v in pairs(RewardsTable["11"].rankItem) do
		reward11 = reward11.. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end

	local reward21 = ""
	
	for k,v in pairs(RewardsTable["21"].rankItem) do
		reward21 =reward21.. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end

	local reward51 = ""
	for k,v in pairs(RewardsTable["51"].rankItem) do
		reward51 =reward51.. "\n\t" ..  GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. " * " .. v.value .. "; "
	end
	for i=1, length - 1 do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang("ml_CrossServerPKWindow&&" .. tmpKey)
		MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)
	end
	tmpKey = RuleContentKeys[length]
	tmpColor = RuleContentColors[length]
	tmpContent = GetMultiLang("ml_CrossServerPKWindow&&CrossServerRuleInfo6")
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	XCLOG(" OK SHOW FOR end ")
	tmpKey = RuleContentKeys[length]
	tmpColor = RuleContentColors[length]
	
	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_1", 1 ,reward1)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_2", 1 ,reward2)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_3", 1,reward3)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_4", 1,reward4)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_5", 1,reward7)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_6", 1,reward11)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_7", 1,reward21)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_8", 1,reward51)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	MainWindow_RuleView_RulePanelView_IKnow:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerIKnow"))
end
CurrTime = nil
CurrDay22hour = nil
CurrWeedDay = nil
function RegisTimer()
	XCLOG("OK in RegisTimer")
	local year, mon, day, hour, min, sec, WeedDay = DataCenterGetBrokenDownServerTime()
	CurrWeedDay = WeedDay
	local delayTime = 1
	if EnergyDataTimer == nil then
		EnergyDataTimer = RegistTimerEvent(1, UpDataTime, nil)
		EnableTimer(EnergyDataTimer)
	end
	CurrTime = DataCenterGetServerTime()
	local time0 =  getCustomizedDayStartTimeStampUTC8(CurrTime)
	CurrDay22hour = time0 + (CrossSerVerEndTime) * 3600  + delayTime * 60
end
function DisaTimer()
	DisableTimer(EnergyDataTimer)
	EnergyDataTimer = nil
end
IsBattleEnd = false --战斗结束领取奖励
UpRankData = true
function UpDataTime()
	if CurrDay22hour - CurrTime > 0 and CurrWeedDay == 7 then
		CurrTime = CurrTime + 1
		Currmin = CurrTime/60%60
		XCLOG("OK SHOW 剩余时间 " .. CurrDay22hour - CurrTime .. "Currmin" .. Currmin .. "   " .. CurrTime)
		Currmin = math.floor(Currmin)
		if Currmin == 2 and UpRankData == false then
			UpRankData = true
		end
	else
		ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_CrossServerPKWindow&&CrossServerMessageInfo"), nil, nil, OnShowPoll, nil, false)
		DisaTimer()
		IsBattleEnd = true
		CrossPoll()
		UpRankData = true
		sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil , "MessageLayer",true)
		-- GetCrossRank()
	end
end
-- 初始化竞猜面板
function InitGuessView()
	XCLOG("OK SHOW POLL TABLE " .. json4lua_encode(PollRankTable))
	XCLOG("OK SHOW POLL TABLE 2" .. json4lua_encode(ShowRankHeroData))
	
	MainWindow_PollInfoView_Receive_ReceiveReward:setHide(false)
	MainWindow_PollInfoView_Receive_SavePoll:setHide(true)
	for k,v in pairs(PollRankTable) do
		XCLOG("OK SHOW TONUMBER K " .. k)
		if ShowRankHeroData[tonumber(k)] ~= nil and  v.uid == ShowRankHeroData[tonumber(k)].uid  then
			if OnShowPollViewTable[tonumber(k)] ~= nil and OnShowPollViewTable[tonumber(k)].guess ~= nil then
				OnShowPollViewTable[tonumber(k)].guess:setHide(false)
			end
		else
			if OnShowPollViewTable[tonumber(k)] ~= nil and OnShowPollViewTable[tonumber(k)].guess ~= nil then
				OnShowPollViewTable[tonumber(k)].guess:setHide(true)
			end
		end
	end
end
function ShowItemInfo(self)
	local itemId = self:getTag()
	XCLOG("itemId.."..itemId)
   	local iconURL = GetItemImageByID(itemId)
	XCLOG("iconURL.."..iconURL)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	XCLOG("name.."..name)
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	XCLOG("des.."..des)
	ShowToolTip( MainWindow, self, iconURL, name, des,nil,nil,nil,itemId)
end

--转化奖励数据格式
function GetRewardsString(str)
	XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end
--显示宝物tip
function CheckShowTrumpTip(rewardsStr)
    local level = PlayerInfoData.level
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump");
    local tmpInfo = json4lua_decode( json )
    if level >= tmpInfo.value then
        return
    end
    local tmpFlag = false
    local tmpType = nil
    local rewardsData = json4lua_decode(rewardsStr)
    for key, value in pairs(rewardsData) do
        tmpType = GetDataCenterInfoTool("item_base", key .. "&&type")
        if (tmpType == kItemTypeEquip2) then
            tmpFlag = true
            break
        end
    end
    if (tmpFlag == false) then
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BagWindow" )
    bos:writeInt( EVENT_SHOW_USE_TRUMP_TIP )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOWREWARDS_CALLBACK_GROUP, bis, "ShowRewardsWindow" , true)
end

--初始化 PlayerInfoData
function InitPlayerData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode( jsonStr )
    if (PlayerInfoData == nil) then
        PlayerInfoData = {}
    end

    if (PlayerInfoData.bagLevel == nil) then
        PlayerInfoData.bagLevel = 0
    end
end

-- 本服参战人员名单详情面板
ListOfParticipants = nil
function OnshowListOfParticipantsView()
	if ListOfParticipants == nil then
		GetListOfParticipantsInfo()
		return
	end
	MainWindow_ListOfParticipantsView:setHide(false)
end
function OnHideListOfParticipantsView()
	MainWindow_ListOfParticipantsView:setHide(true)
end
InitListOfParticipantsInfo = false
function GetListOfParticipantsInfo()
	local requestData = {}
	requestData[1] = "Battle.crossArenaInfomation"
	local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "GetListOfParticipantsInfoCallBack", 1)
end

function GetListOfParticipantsInfoCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
 		XCLOG("GetListOfParticipantsInfoCallBack .. " .. str)
 		ListOfParticipants = json4lua_decode(str)
 		InitListOfParticipantsView()
 	else
        ShowErrorCodeMessage(ec)
 	end
end
-- 初始化当前服务器战况
function InitListOfParticipantsView()
	local OffX = 220
	local OffX2 = 30
	local OffY = 33
	local Index = 1
	local labelWidth = 100
	local labelHeight = 50
	AddLabelView(MainWindow_ListOfParticipantsView_InfoView_Info, "info", 0, 0, labelWidth, labelHeight, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_CrossServerPKWindow&&ExtractionTopFiveByArenaBattle"))
	if ListOfParticipants.originRank == nil then
		ListOfParticipants.originRank ={}
	end
	for k,v in ipairs(ListOfParticipants.originRank) do
		AddLabelView(MainWindow_ListOfParticipantsView_InfoView_Info, "info", OffX2, Index * OffY, labelWidth, labelHeight, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, v.name)
		Index = Index + 1
	end
	AddLabelView(MainWindow_ListOfParticipantsView_InfoView_Info, "info", 0, Index* OffY, labelWidth, labelHeight, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_CrossServerPKWindow&&ExtractionByBattlePoint"))
	Index = Index + 1
	if ListOfParticipants.originRigistration == nil then
		ListOfParticipants.originRigistration ={}
	end
	for k,v in ipairs(ListOfParticipants.originRigistration) do
		AddLabelView(MainWindow_ListOfParticipantsView_InfoView_Info, "info", OffX2, Index* OffY, labelWidth, labelHeight, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, v.name)
		AddLabelView(MainWindow_ListOfParticipantsView_InfoView_Info, "info", OffX, Index * OffY, labelWidth, labelHeight, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_FriendListWindow&&force")..v.battlePoint)
		Index = Index + 1
	end
	MainWindow_ListOfParticipantsView_InfoView_Info:setSize(MainWindow_ListOfParticipantsView_InfoView_Info:getWidth(), MainWindow_ListOfParticipantsView_InfoView_Info:getHeight())
	OnshowListOfParticipantsView()
end
-- 获取神兽Id
function GetPetResIdByskinId(skinId)
	local PetRes = GetDataFromDataCenterByKey("pet_skin&&"..skinId.."&&resID2")
	if PetRes ~= nil then
		return PetRes
	else
		return ""
	end
end


