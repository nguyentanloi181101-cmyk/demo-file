-- BattleMainFrame.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0

kBattleMainIUGroupID 				= 1
kBattleBurstAttackCutInIUGroupID 	= 0

kBattleSpeedPause = 0
kBattleSpeed1X = 1
kBattleSpeed2X = 2
kBattleSpeed3X = 3
kBattleSpeed4X = 4
BattleSpeed = kBattleSpeed1X

PVPDmgCtrlFactor = 1.0
PVPHealCtrlFactor = 1.0

IsFortressPVP = false -- 矿洞据点
IsDirectPVP = false -- 是否是切磋战
IsLeiTaiPVP = false -- 是否是擂台战
IsWulinlunjianERoundPVP = false -- 是否是Wulinlunjian Stage1
IsWulinlunjianFRoundPVP = false -- 是否是Wulinlunjian Stage1
IsCrossServerPKPVP  = false -- 是否是跨服战
IsAlliacneCrossServerCastlePK = false -- 是否是帮派跨服战
IsBanPickPVP = false -- 是否为banpick 战斗

QuitArenaWindow = false
 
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

NeedToShowExchangeAfterOnShow = false

CommandBtnHPWidth = 64
CommandBtnHPHeight = 10

kActionEventSingleDamage 		= 1
kActionEventTotalDamage 		= 2
kActionEventPlayParticleFX		= 3
kActionEventPlaySound			= 4
kActionEventBodyShake			= 5
kActionEventSingleBuf			= 6
kActionEventTotalBuf			= 7
kActionEventPlayParticleFX2 	= 8
kActionEventAdditionalStatus 	= 9
kActionEventColectHp			= 17 --收集红心
kActionEventHeroDead 			= 19 -- 武侠死亡
kActionEventRemoveBuffEffect	= 21 --移除buff效果
kActionEventBuffReduceHp		= 20 --每回合持续掉血
kActionEventBuffRestoreHp		= 26 --每回合持续回血
kActionEventRestoreHp			= 23 --技能回血
kActionEventRestoreBp			= 24 --技能回蓝
kActionEventCurRoundNum			= 28 --当前的回合数
kActionEventReboundDamage       = 29 --反弹伤害

kElementNone			= -1
kElementFire			= 1
kElementWater			= 2
kElementThunder			= 3
kElementLight			= 4
kElementDark			= 5

kBattlerStateNone		= 0
kBattlerStateNormal		= 1
kBattlerStateDying		= 2
kBattlerStateDead		= 3


kAttackDropTypeHeart 	= 1
kAttackDropTypeBP		= 2

-- Atk UP DOWN Data
kBuffTypeNone 	= 0
kBuffTypeUp		= 1
kBuffTypeDown	= 2

CurrentAtkBuffFrame = {}
CurrentAtkBuffType	= {}
AttackBuffTimer		= nil

BattleElementImageFile = {}
BattleElementImageFile[kElementNone] 		= ""
BattleElementImageFile[kElementFire] 		= "png/ui/icons/element_fire.png"
BattleElementImageFile[kElementWater] 		= "png/ui/icons/element_water.png"
BattleElementImageFile[kElementThunder] 	= "png/ui/icons/element_thunder.png"
BattleElementImageFile[kElementDark] 		= "png/ui/icons/element_dark.png"
BattleElementImageFile[kElementLight] 		= "png/ui/icons/element_light.png"

ProfessionImageFile = {}
ProfessionImageFile[1] 		= "png/item/pro/1.png"
ProfessionImageFile[2] 		= "png/item/pro/2.png"
ProfessionImageFile[3] 		= "png/item/pro/3.png"
ProfessionImageFile[4] 		= "png/item/pro/4.png"
ProfessionImageFile[5] 		= "png/item/pro/5.png"

CmdBtnStarFile = {}
CmdBtnStarFile[1] = "png/battle/UI/1star.png"
CmdBtnStarFile[2] = "png/battle/UI/2star.png"
CmdBtnStarFile[3] = "png/battle/UI/3star.png"
CmdBtnStarFile[4] = "png/battle/UI/4star.png"
CmdBtnStarFile[5] = "png/battle/UI/5star.png"
CmdBtnStarFile[6] = "png/battle/UI/6star.png"
CmdBtnStarFile[7] = "png/battle/UI/7star.png"
CmdBtnStarFile[8] = "png/battle/UI/8star.png"
CmdBtnStarFile[9] = "png/battle/UI/9star.png"
CmdBtnStarFile[10] = "png/battle/UI/10star.png"

-- Battle Field Data
kSideOurSide 	= 0
kSideEnemySide	= 1

kCmdSlotStateEnabled 	= 0
kCmdSlotStatePressed 	= 1
kCmdSlotStateDisabled 	= 2

CmdSlotMidLayerImageFile = {}
CmdSlotMidLayerImageFile["normal"] 	= "png/arena/RolePanelBgNormal.png"
CmdSlotMidLayerImageFile["pressed"] = "png/arena/RolePanelBgPressed.png"
CmdSlotMidLayerImageFile["danger"] 	= "png/arena/RolePanelBgDanger.png"
CmdSlotMidLayerImageFile["dead"] 	= "png/arena/RolePanelBgDead.png"

kCmdSlotID0				= 0
kCmdSlotID1				= 1
kCmdSlotID2				= 2
kCmdSlotID3				= 3
kCmdSlotID4				= 4

CommandSlotNum = 5

kPosition0 = 0
kPosition1 = 1
kPosition2 = 2
kPosition3 = 3
kPosition4 = 4
kPosition5 = 5
local PosToCmdIndexTable = {[0]=0, 1, 2, 3, 4}
function PosToCmdIndex(Pos)
	return PosToCmdIndexTable[Pos]
end
local CmdIndexToPosTable = {[0]=0, 1, 2, 3, 4}
function CmdIndexToPos(CmdSlotID)
	return CmdIndexToPosTable[CmdSlotID]
end

BattleFieldOurPosition = {}
BattleFieldOurPosition[0] = {}
BattleFieldOurPosition[0].x = 457
BattleFieldOurPosition[0].y = 490

BattleFieldOurPosition[3] = {}
BattleFieldOurPosition[3].x = 419
BattleFieldOurPosition[3].y = 366

BattleFieldOurPosition[4] = {}
BattleFieldOurPosition[4].x = 575
BattleFieldOurPosition[4].y = 543

BattleFieldOurPosition[2] = {}
BattleFieldOurPosition[2].x = 589
BattleFieldOurPosition[2].y = 412

BattleFieldOurPosition[1] = {}
BattleFieldOurPosition[1].x = 499
BattleFieldOurPosition[1].y = 318


BattleFieldEnemyPosition = {}
BattleFieldEnemyPosition[0] = {}
BattleFieldEnemyPosition[0].x = 189
BattleFieldEnemyPosition[0].y = 489

BattleFieldEnemyPosition[3] = {}
BattleFieldEnemyPosition[3].x = 228
BattleFieldEnemyPosition[3].y = 368

BattleFieldEnemyPosition[4] = {}
BattleFieldEnemyPosition[4].x = 71
BattleFieldEnemyPosition[4].y = 544

BattleFieldEnemyPosition[2] = {}
BattleFieldEnemyPosition[2].x = 72
BattleFieldEnemyPosition[2].y = 410

BattleFieldEnemyPosition[1] = {}
BattleFieldEnemyPosition[1].x = 150
BattleFieldEnemyPosition[1].y = 320


-- Battle Info
BattleIsON			= false
BattleID			= ""
CurrentBattleStaticInfoTable = nil
BattleInfo = {}
HatredTable = nil

IsFirstOpenArena = true

RoleSlot = nil

SelfInfo = nil

ArenaInfo 				= nil
ArenaRivalNum			= 0
ArenaRivalInfo 			= nil
ArenaInfoRankListInfo 	= nil
ArenaInfoRankListItemNum = 0

RivalVipIcon = ""
RivalFightingNum = 0
SelfFightingNum = 0

kArenaChallengerPanelModeChallengeList 	= 0
kArenaChallengerPanelModeRankList		= 1
ArenaChallengerPanelMode 				= kArenaChallengerPanelModeChallengeList

-- Battler Info
OurTeamMemberNum = 0
OurTeam = {}


BFBgLayer 		= nil
BFActionLayer 	= nil
BFFgLayer 		= nil

-- HP Show Data
kHPShowDamageSizeS = 0
kHPShowDamageSizeM = 1
kHPShowDamageSizeL = 2
kHPShowDamageSizeG = 3

kHPShowCureSizeS	= 0
kHPShowCureSizeL	= 1
kHPShowCureSizeG	= 2

HPShowContainer = nil
HPShowTable = {}
HPShowNum = 0

HPShowGCTimer = nil

BattleWinEventSendFlag = false

CurrentOurAttackType = {}
CurrentOurAttackType[kPosition0] = kActionIDAttack
CurrentOurAttackType[kPosition1] = kActionIDAttack
CurrentOurAttackType[kPosition2] = kActionIDAttack
CurrentOurAttackType[kPosition3] = kActionIDAttack
CurrentOurAttackType[kPosition4] = kActionIDAttack

CurrentEnemyAttackType = {}
CurrentEnemyAttackType[kPosition0] = kActionIDAttack
CurrentEnemyAttackType[kPosition1] = kActionIDAttack
CurrentEnemyAttackType[kPosition2] = kActionIDAttack
CurrentEnemyAttackType[kPosition3] = kActionIDAttack
CurrentEnemyAttackType[kPosition4] = kActionIDAttack

NormalNumberCharImgFilePath = "png/ui/numbers/normal/"
RedNumberCharImgFilePath 	= "png/ui/numbers/red/"

SoundEffectIDTable						= {}
RoleActionEventSoundTable 				= {}
RoleActionEventSoundTableNum 			= 0
RoleActionEventParticleFXTable 			= {}
RoleActionEventParticleFXTableNum 		= 0

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- Event CONSTANT DEFINE SEGMENT

LOCAL_EVENT_ATTACK_DAMAGE_HAPPENED 			= 1
LOCAL_EVENT_ATTACK_PLAY_PARTICLE_FX 		= 2
LOCAL_EVENT_ATTACK_PLAY_SOUND				= 3
LOCAL_EVENT_ATTACK_BODY_SHAKE				= 4
LOCAL_EVENT_ATTACK_PLAY_SINGLE_PARTICLE_FX 	= 5

EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW = 10001024

currentMinStageTitleLevel = 1
currentMaxStageTitleLevel = 1

HatredFXTable = {}
HatredFXTable[1] = "UI-chouheng1"
HatredFXTable[2] = "UI-chouheng2"
HatredFXTable[3] = "UI-chouheng3"
HatredFXTable[4] = "UI-chouheng4"
HatredFXTable[5] = "UI-chouheng5"
HatredFXTable[6] = "UI-chouheng6"

ExtraTeamCheerUpAttribs = {}
ExtraTeamCheerUpAttribs.AtkPoint = 0
ExtraTeamCheerUpAttribs.DefPoint = 0
ExtraTeamCheerUpAttribs.HealthPoint = 0
ExtraTeamCheerUpAttribs.RecuPoint = 0

RivalExtraTeamCheerUpAttribs = {}
RivalExtraTeamCheerUpAttribs.AtkPoint = 0
RivalExtraTeamCheerUpAttribs.DefPoint = 0
RivalExtraTeamCheerUpAttribs.HealthPoint = 0
RivalExtraTeamCheerUpAttribs.RecuPoint = 0


RankListAccessRequiredLevel = 0

ArenaOurPetSkinInfo = nil
ArenaRivalPetSkinInfo = nil

ArenaRivalPetInstanceInfo = nil
ArenaPetInstanceInfo = nil

PetSkillIndicatorImg = {}
PetSkillIndicatorImg[0] = "png/common/uparrow/1.png"
PetSkillIndicatorImg[1] = "png/common/uparrow/2.png"
PetSkillIndicatorImg[2] = "png/common/uparrow/3.png"
PetSkillIndicatorImg[3] = "png/common/uparrow/4.png"


LOCAL_EVENT_TEAM_PAGE_CHANGED = 100001
LastWindowName = nil

AreanBattleActors = nil
AreanBattleActions = nil
EndArenaBattleInfo = nil
EndLeiTaiBattleInfo = nil
CurAttackFrame = 0
NewAttackFrame = -1
OurTeamNumber = 5
OurColectHpPos = {}
EnemyColectHpPos = {}
RoundEndRestoreHp = {}
RoundEndReduceHp = {}
RoundRemoveBuffEffect = {}
HeroDead = {}
HeroCanStartAttack = true
isCollectItem	= false
SelfHeroInfo = nil
RivalHeroInfo = nil
IsBattlePlayBack = false
IsDefense = false
SkipBattleLimitLevel = 0
SkipBattleLimitTime = 0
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

function Split(str, split_char)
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



-- 接口返回JSON 结构

--  user_load info
--	{
--		"card_shop":
--		{
--			"count":2,
--			"juniorTime":1389333950,
--			"seniorTime":1389333927
--		},
--		"daily_count":
--		{
--			"resetSprit":0
--		},
--		"help_friends":
--		{
--			"friends":[],
--			"random":
--			[
--				{
--					"helped":0,
--					"player_info":
--					{
--						"currLeader":1006,
--						"customName":"",
--						"energy":60,
--						"energyCheckTime":1390034414,
--						"hashKey":"cur",
--						"lastLogin":0,
--						"level":1,
--						"title":0,
--						"vipPoint":0,
--						"xp":0
--					},
--					"uid":1002,
--					"user_card":
--					{
--						"1001":
--						{
--							"bigSkillId":10051,
--							"cardId":1006,
--							"equipment":[],
--							"id":1001,
--							"profession":1,
--							"sprit":[   "1":[{"type":3,"value":36},{"type":1,"value":144}]   ],
--							"xp":0
--						}
--					},
--					"user_equipment":[],
--					"user_formation":
--					{
--						"currId":0,
--						"data":
--						[
--							[1001,0,0,0,0],
--							[1001,0,0,0,0],
--							[1001,0,0,0,0],
--							[1001,0,0,0,0],
--							[1001,0,0,0,0]
--						]
--					}
--				}
--			]
--		},
--		"item_shop":
--		{
--			"buyedItems":[],
--			"item1":{"count":0,"itemId":0},
--			"item2":{"count":0,"itemId":0},
--			"refreshTime":0
--		},
--		"player_info":
--		{
--			"bagLevel":0,"cardBoxLevel":1,"coin":9750,"createTime":1386571987,"currLeader":1006,"customName":"南瓜","energy":60,"energyCheckTime":1389696305,"hashKey":"i0s","lastLogin":0,"level":30,"silver":99799,"soul":1800,"title":0,"vipPoint":0,"xp":5800
--		},
--		"user_card":
--		{
--			"1001":{"bigSkillId":10001,"cardId":1006,"equipment":[1002],"id":1001,"profession":1,"sprit":[],"xp":0},
--			"1002":{"bigSkillId":10001,"cardId":1015,"equipment":[],"id":1002,"profession":1,"sprit":[],"xp":50}
--		},
--		"user_equipment":
--		{
--			"1002":{"gems":{"1":0},"id":1002,"itemId":1001,"level":1,"ownerId":1001}
--		},
--		"user_formation":
--		{
--			"currId":0,
--			"data":[[1001,1002,1005,1004,1013],[1001,0,0,0,0],[1001,0,0,0,0],[1001,0,0,0,0],[1001,0,0,0,0]]
--		},
--		"user_gem":null,
--		"user_item":
--		{
--			"1001":{"count":1,"id":1001,"itemId":2001}
--		},
--		"user_mail":null,
--		"user_mission":
--		{
--			"currMission":[],
--			"data":{"1001":{"count":0,"starLv":3}},
--			"drugs":[1001,1002],
--			"rewards":[]
--		},
--		"user_msg":[],
--		"viewMailIndex":0,
--		"viewMsgIndex":0
--	}


--Battle.getArenaUserDetail result:
--{
--	"flag":0,
--	"user":
--	{
--		"player_info":
--		{
--			"currLeader":1006,"customName":"zhangSan","energy":60,"energyCheckTime":1389694979,"hashKey":"cur","lastLogin":0,"level":6,"title":0,"vipPoint":0,"xp":500
--		},
--		"user_card":
--		{
--			"1001":{"bigSkillId":10051,"cardId":1006,"equipment":[1001],"id":1001,"profession":1,"sprit":[],"xp":1320},
--			"1029":{"bigSkillId":10731,"cardId":1073,"equipment":[],"id":1029,"profession":4,"sprit":null,"xp":0}
--		},
--		"user_equipment":
--		{
--			"1001":{"gems":{"1":0},"id":1001,"itemId":1005,"level":0,"ownerId":1001}
--		},
--		"user_formation":
--		{
--			"currId":1,
--			"data":[[1001,1002,0,0,0],[1001,1029,0,0,0],[1001,0,0,0,0],[1001,0,0,0,0],[1001,0,0,0,0]]
--		}
--	}
--}



--[[
Battle.getArenaInfo result:
{
	"myArena":
	{
		"count":0,
		"level":0,
		"point":0,
		"rank":"2",
		"updateTime":1389248069
	},
	"users":
	[
		{
			"player_info":
			{
				"currLeader":1006,
				"customName":"张三",
				"energy":60,
				"energyCheckTime":1389248438,
				"lastLogin":0,
				"level":6,
				"title":0,
				"vipPoint":0,
				"xp":500
			},
			"rank":1,
			"uid":1002
		}
	]
}
]]

--[
--	{
--		"id":1001,
--		"monsters":
--		[
--			{"id":1001,"card":[],"item":[]},
--			{"id":1002,"card":[],"item":[]},
--			{"id":1003,"card":[],"item":[]},
--			{"id":1005,"card":[],"item":[]},
--			{"id":1006,"card":[],"item":[]}
--		]
--	},
--	{
--		"id":1002,
--		"monsters":
--		[
--			{"id":1001,"card":[],"item":[]},
--			{"id":1002,"card":[],"item":[]},
--			{"id":1003,"card":[{"xp":30,"cardId":1239}],"item":[]},
--			{"id":1006,"card":[],"item":[2001]},
--			{"id":1006,"card":[],"item":[]}
--		]
--	},
--	{
--		"id":1003,
--		"monsters":
--		[
--			{"id":1001,"card":[],"item":[]},
--			{"id":1002,"card":[{"xp":30,"cardId":1236}],"item":[]},
--			{"id":1003,"card":[{"xp":30,"cardId":1239}],"item":[]},
--			{"id":1004,"card":[],"item":[]},
--			{"id":1005,"card":[],"item":[]}
--		]
--	}
--]


















