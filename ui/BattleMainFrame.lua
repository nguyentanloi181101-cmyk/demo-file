-- BattleMainFrame.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************

kBattleMainIUGroupID 				= 1
kBattleBurstAttackCutInIUGroupID 	= 0

kBattleSpeed = 1

PVEBattleRoundLimit = 100000

AutomaticControlIsEnabled		= false
ThisBattleIsAlreadyCleared 		= false

LogoutFlag	= false

CARD_KUNGFU_TYPE_ATTRIBUTE = 1
CARD_KUNGFU_TYPE_GUANGHUAN = 2
CARD_KUNGFU_TYPE_PISSIVESKILL = 3
AllAttribKey = {}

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


CommandBtnHPWidth = 89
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

kElementNone			= -1
kElementFire			= 1
kElementWater			= 2
kElementThunder			= 3
kElementLight			= 4
kElementDark			= 5

ElementBattleBg = {}
ElementBattleBg[kElementFire] 		= "ch2_fire.png"
ElementBattleBg[kElementWater] 		= "ch2_water.png"
ElementBattleBg[kElementThunder] 	= "ch2_thunder.png"
ElementBattleBg[kElementLight] 		= "ch2_light.png"
ElementBattleBg[kElementDark] 		= "ch2_dark.png"

kBattlerStateNone		= 0
kBattlerStateNormal		= 1
kBattlerStateDying		= 2
kBattlerStateDead		= 3


kAttackDropTypeHeart 	= 1
kAttackDropTypeBP		= 2
kAttackDropTypeCoin		= 3
kAttackDropTypeFood		= 4
kAttackDropTypeCard		= 5
kAttackDropTypeItem		= 6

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


BgImageUrlStartPart		= "png/ui/frames/"
BgImageUrlEndPart 		= "_bg.png"
MaskImageUrlStartPart 	= "png/ui/frames/"
MaskImageUrlEndPart		= "_frame.png"

-- Battle Field Data
kSideOurSide 	= 0
kSideEnemySide	= 1

kPosition0 = 0
kPosition1 = 1
kPosition2 = 2
kPosition3 = 3
kPosition4 = 4
kPosition5 = 5

BattleFieldOurPosition = {}
BattleFieldOurPosition[0] = {}
BattleFieldOurPosition[0].x = 502
BattleFieldOurPosition[0].y = 436

BattleFieldOurPosition[1] = {}
BattleFieldOurPosition[1].x = 411
BattleFieldOurPosition[1].y = 376

BattleFieldOurPosition[2] = {}
BattleFieldOurPosition[2].x = 424
BattleFieldOurPosition[2].y = 495

BattleFieldOurPosition[3] = {}
BattleFieldOurPosition[3].x = 551
BattleFieldOurPosition[3].y = 337

BattleFieldOurPosition[4] = {}
BattleFieldOurPosition[4].x = 574
BattleFieldOurPosition[4].y = 543

BattleFieldOurPosition[5] = {}
BattleFieldOurPosition[5].x = 605
BattleFieldOurPosition[5].y = 436



BattleFieldEnemyPosition = {}
BattleFieldEnemyPosition[0] = {}
BattleFieldEnemyPosition[0].x = 131
BattleFieldEnemyPosition[0].y = 438

BattleFieldEnemyPosition[1] = {}
BattleFieldEnemyPosition[1].x = 78
BattleFieldEnemyPosition[1].y = 337

BattleFieldEnemyPosition[2] = {}
BattleFieldEnemyPosition[2].x = 64
BattleFieldEnemyPosition[2].y = 543

BattleFieldEnemyPosition[3] = {}
BattleFieldEnemyPosition[3].x = 226
BattleFieldEnemyPosition[3].y = 378

BattleFieldEnemyPosition[4] = {}
BattleFieldEnemyPosition[4].x = 215
BattleFieldEnemyPosition[4].y = 496

BattleFieldEnemyPosition[5] = {}
BattleFieldEnemyPosition[5].x = 0
BattleFieldEnemyPosition[5].y = 0


-- Battle Info

BattleIsON				= false
BattleViewIsShow		= false
GlobalQuitBattleFlag = false
BattleBackgroundImgLayer = nil
BattleID			= ""
IsFirstElementBattle = true
ElementBattleOldResource = {}
ElementBattleOldResource.Coin = 0
ElementBattleOldResource.Food = 0
ElementBattleIndex  = 0
ElementBattleStar	= 0
BattleLevelName		= ""	-- guanqia
BattleLevelName2	= ""	-- huimu
IsStraightIntoBattle = false
FriendUID			= ""
LevelHelperID		= ""
CurrentTeamID		= -1
RawBattleInfoTable	= nil
CurrentBattleStaticInfoTable = nil
BattleTotalNum 		= 0
BattleCurrentIndex 	= 0
BattleInfo = {}
HatredTable = nil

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
	
	
RandomAttackPosibilityFactor = 1.0

GameIsOver = false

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
CurrentOurAttackType[kPosition0] = kActionIDNone
CurrentOurAttackType[kPosition1] = kActionIDNone
CurrentOurAttackType[kPosition2] = kActionIDNone
CurrentOurAttackType[kPosition3] = kActionIDNone
CurrentOurAttackType[kPosition4] = kActionIDNone
CurrentOurAttackType[kPosition5] = kActionIDNone


CurrentEnemyAttackType = {}
CurrentEnemyAttackType[kPosition0] = kActionIDNone
CurrentEnemyAttackType[kPosition1] = kActionIDNone
CurrentEnemyAttackType[kPosition2] = kActionIDNone
CurrentEnemyAttackType[kPosition3] = kActionIDNone
CurrentEnemyAttackType[kPosition4] = kActionIDNone
CurrentEnemyAttackType[kPosition5] = kActionIDNone



-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- Event CONSTANT DEFINE SEGMENT

LOCAL_EVENT_ATTACK_DAMAGE_HAPPENED 			= 1
LOCAL_EVENT_ATTACK_PLAY_PARTICLE_FX 		= 2
LOCAL_EVENT_ATTACK_PLAY_SOUND				= 3
LOCAL_EVENT_ATTACK_BODY_SHAKE				= 4
LOCAL_EVENT_ATTACK_PLAY_SINGLE_PARTICLE_FX 	= 5
LOCAL_EVENT_ATTACK_ADD_BUFF					= 6
LOCAL_EVENT_ATTACK_PLAY_OUR_SINGLE_PARTICLE_FX 	= 7
LOCAL_EVENT_ATTACK_PLAY_OUR_PARTICLE_FX 	= 8


-- Battle Resources

BattleResourceTable = {}
BattleResourceTable.Coin = 0
BattleResourceTable.Food = 0
BattleResourceTable.Card = {}
BattleResourceTable.CardNum = 1
BattleResourceTable.Item = {}
BattleResourceTable.ItemNum  = 1

SoundEffectIDTable						= {}
RoleActionEventSoundTable 				= {}
RoleActionEventSoundTableNum 			= 0
RoleActionEventParticleFXTable 			= {}
RoleActionEventParticleFXTableNum 		= 0

-- Battle Consume Resource
BattleConsumeTable = {}
BattleConsumeTable.Coin = 0
BattleConsumeTable.Item = nil
BattleConsumeTable.ItemNum = 0


-- Select Target Functions
TargetCrosshairView = nil               --选中攻击敌人的View
TargetCrosshairRotationTimer = nil      --定时器，让选中敌人时的标志播放转动动画（setAngle()）
TargetCrosshairCurrentAngle = 0         --当前旋转角度

CurrentTargetedEnemyPos = -1

TargetSelectBtn = {}
BattleFieldForegroundLayer = nil


HatredFXTable = {}
HatredFXTable[1] = "UI-chouheng1"		-- 红色
HatredFXTable[2] = "UI-chouheng2"		-- 橙红
HatredFXTable[3] = "UI-chouheng3"		-- 橙色
HatredFXTable[4] = "UI-chouheng4"		-- 屎黄
HatredFXTable[5] = "UI-chouheng5"		-- 土黄
HatredFXTable[6] = "UI-chouheng6"		-- 蛋黄

kEnemyMovesTypeNone			= 0
kEnemyMovesTypeATK 			= 1
kEnemyMovesTypeBURST 		= 2
kEnemyMovesTypeWILD 		= 3
kEnemyMovesTypeEXPLODE 		= 4
kEnemyMovesTypeINVISIBLE 	= 5
kEnemyMovesTypeSUMMON 		= 6

BattleBossWarningSoundID = nil
BattleActionSoundID = nil


BPPosibility1 = 500
BPPosibility2 = 500
BPPosibility3 = 500
BPPosibility1Amount = 1
BPPosibility2Amount = 2
BPPosibility3Amount = 3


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


AllianceBossHPImage = {}
AllianceBossHPImage[0] = "png/battle/UI/ehp_red2.png"
AllianceBossHPImage[1] = "png/battle/UI/hp_20.png"
AllianceBossHPImage[2] = "png/battle/UI/hp_30.png"
AllianceBossHPImage[3] = "png/battle/UI/hp_40.png"
AllianceBossHPImage[4] = "png/battle/UI/hp_50.png"
AllianceBossHPImage[5] = "png/battle/UI/hp_60.png"
AllianceBossHPImage[6] = "png/battle/UI/hp_70.png"
AllianceBossHPImage[7] = "png/battle/UI/hp_80.png"
AllianceBossHPImage[8] = "png/battle/UI/hp_90.png"
AllianceBossHPImage[9] = "png/battle/UI/ehp_green2.png"


AlliancePetSkillToEARTableKey = {}
AlliancePetSkillToEARTableKey["feiyunchedian1"] = {}
AlliancePetSkillToEARTableKey["chijingzhinu1"] = {}
AlliancePetSkillToEARTableKey["lvyexianzong1"] = {}
AlliancePetSkillToEARTableKey["tunafengyun1"] = {}
AlliancePetSkillToEARTableKey["xuebao1"] = {}
AlliancePetSkillToEARTableKey["linshi1"] = {}
AlliancePetSkillToEARTableKey["heiniao1"] = {}
AlliancePetSkillToEARTableKey["kuangniu1"] = {}
AlliancePetSkillToEARTableKey["bailongs1"] = {}
AlliancePetSkillToEARTableKey["chijings1"] = {}
AlliancePetSkillToEARTableKey["longguis1"] = {}
AlliancePetSkillToEARTableKey["xianlus1"] = {}
AlliancePetSkillToEARTableKey["heiniaos1"] = {}
AlliancePetSkillToEARTableKey["kuangnius1"] = {}
AlliancePetSkillToEARTableKey["xuebaos1"] = {}
AlliancePetSkillToEARTableKey["tiannianshou1"] = {}
AlliancePetSkillToEARTableKey["dinianshou1"] = {}
AlliancePetSkillToEARTableKey["jinshizi1"] = {}
AlliancePetSkillToEARTableKey["sanyuanshen1"] = {}
-- for MKH3 shenshou : jiachen1 jiuweihu , temporary fix
AlliancePetSkillToEARTableKey["jiachen1"] = {}
AlliancePetSkillToEARTableKey["jiuweihu1"] = {}
AlliancePetSkillToEARTableKey["kongque1"] = {}
AlliancePetSkillToEARTableKey["huoqilin1"] = {}


PetSkillIndicatorImg = {}
PetSkillIndicatorImg[0] = "png/common/uparrow/1.png"
PetSkillIndicatorImg[1] = "png/common/uparrow/2.png"
PetSkillIndicatorImg[2] = "png/common/uparrow/3.png"
PetSkillIndicatorImg[3] = "png/common/uparrow/4.png"

PetHurtRatioInElementBattle = 0.2
CurChannel 					= nil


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


function PlayUIBGMusic(MusicKey)
	local src = BGMusicSrcs[MusicKey]
	if src == nil then
		src = BGMusicSrcs["MainUIMusic"]
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(src)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_CHANGE_MUSIC, bis, "UIMainFrame")
end


-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	ToggleButtonClickSound(false)             --按钮音效
	SetBattleViewIsShowFlag( true )
	BattleExitButtonInit()
	BattleSpeedUpSetting()
	BattleAttrCheckInit()
end 

function onHide()
	BattleAttrCheckReset()
	ToggleButtonClickSound(true)
	SetBattleViewIsShowFlag( false )
end

local subChannelID = ""    
function onLoad()
	if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	--事件监听
	thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_SETUP_BATTLE_INFO, EVENT_SETUP_BATTLE_INFO)                                     -- 通知战斗系统设置战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_SETUP_ELEMENT_BATTLE_INFO, EVENT_SETUP_ELEMENT_BATTLE_INFO)						-- 通知战斗系统设置元素神坛战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_SETUP_ELEMENT_BATTLE_INFO_2, EVENT_SETUP_ELEMENT_BATTLE_INFO_2)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_CALLBACK, EVENT_ROOKIEGUIDE_CALLBACK) 								--事件回调
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_SETUP_BATTLE_ENTER_STORY_MODE, EVENT_SETUP_BATTLE_ENTER_STORY_MODE)				-- 通知战斗系统进入剧情遥控模式
    thisGroup:addListenerMsgRange(EVENT_SETUP_BATTLE_LEAVE_STORY_MODE, EVENT_SETUP_BATTLE_LEAVE_STORY_MODE)				-- 通知战斗系统离开剧情遥控模式
    thisGroup:addListenerMsgRange(EVENT_BATTLE_STORY_MODE_ACTION, EVENT_BATTLE_STORY_MODE_ACTION)						-- 通知战斗系统剧情模式下做出动作
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)									-- showMessage的ok回调
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)							-- showMessage的cancel回调
    thisGroup:addListenerMsgRange(EVENT_SETUP_HUASHANLUNJIAN_BATTLE_INFO, EVENT_SETUP_HUASHANLUNJIAN_BATTLE_INFO)		-- 通知战斗系统设置华山论剑战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_SEND_HELP_MSG, EVENT_SEND_HELP_MSG)												-- 战斗失败发送显示按钮
	thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_CALLBACK, EVENT_UP_FIGHT_CALLBACK)										-- 战斗输了 按下变强按钮的回调
    thisGroup:addListenerMsgRange(EVENT_SETUP_ALLIANCE_BATTLE_INFO, EVENT_SETUP_ALLIANCE_BATTLE_INFO)	
    thisGroup:addListenerMsgRange(EVENT_SETUP_ALLIANCE_BATTLEFIELD_INFO, EVENT_SETUP_ALLIANCE_BATTLEFIELD_INFO)	        -- 通知战斗系统设置帮派战战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_SETUP_ALLIANCE_DEFENDANIMAL_INFO, EVENT_SETUP_ALLIANCE_DEFENDANIMAL_INFO)	        -- 通知战斗系统设置帮派战战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_PAUSE_GAME_IN_BATTLE, EVENT_PAUSE_GAME_IN_BATTLE)								-- 暂停游戏
    thisGroup:addListenerMsgRange(EVENT_RESUME_GAME_IN_BATTLE, EVENT_RESUME_GAME_IN_BATTLE)								-- 继续游戏
    
	GeneralInitialization()
	MainInitialization()
end

function SetBattleSpeedUpText()
	MainFrame_SpeedLabel:setText(GetMultiLang("ml_BattleMainFrame&&speedUp"))
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization() 												  --时间
    CurChannel = getConfig("channel")
    SetBattleSpeedUpText()
end

BattleLoadFlag = false
--初始化
function MainInitialization()
	ImgResourceInit()
	ActionParserInitialization(true)                                      --定义了一个定时器
	ToggleActionMainTimerSortZIndex(true)								  --给标识赋值，确定是否执行 ActionParentView:sortByZIndex()
	BattleFieldInitialization()											  --战斗区域初始化
    TopPanelInitialization()											  --战斗区域，顶部菜单初始化
    EnemyInfoPanelInitialization()										  --获得xml敌人相关控件				
	CommandPanelInitialization()										  --获得xml中与6个武侠按钮相关的控件
	TransitionInitialization()                                            --获得与xml中与过渡相关的控件
	CommandBtnBPFlashInitialization()                                     --初始化一个监听武侠怒气值的定时器
	SelectTargetInitialization()                                          --选中敌人时，准星和敌人信息的初始化
	RoundInitialization()                                                 --回合初始化
	BattleFunctionInitialization()                                        --战斗系统初始化
	HPShowInitialization()                                                --掉血系统初始化，主要是清空血量数字
	DamageParticleFXInitialization()                                      --伤害数字
	OurBurstAttackCutInInitialization()                                   --武侠必杀初始化
	EnemyBurstAttackCutInInitialization()								  --敌人必杀初始化
	JointAttackInitialization() 										  --攻击数组的初始化
	SpecialAttackShowViewPoolInitialization()                             --血量数字，主要是增加数字View
	AttackDropInitialization()                                            --攻击掉落
	BattleMenuInitialization()                                            --战斗场景菜单初始化
	ItemUseInitialization()                                               --6种药物系统初始化
	BatterAttackInitialization()                                          --战斗系统初始数据初始化
	AbnormalStatusInit()												  --反常状态初始化
	BuffSystemInitialization()                                            --buff系统初始化
	AutoAttackInitialization()                                            --自动战斗初始化
	PendingAttackTableInit()                                              --即将发生攻击表初始化
	MiscInit()                                                            --获得战斗背景
	StoryModeInitialization()                                             --故事模型初始化
	CommandBtnIndicatorInit()                                             --武侠按钮指示
	DynamicCmdBtnIndicatorInit()                                          --初始化DynamicCmdBtnIndicatorStartTime
	HatredInitialization()                                                --仇恨系统初始化
	MagicSuiteFXInit()                                                    --啥也没干。。
	BattleUIMainTouchEventInit()                                          --战斗场景中按钮区域的划分
	BattleStatsInit() 													  --战斗统计初始化
	CommandBtnElementEffectIndicatorInit()								  --战斗中元素加成（元素神坛）
	MissEffectInit()													  --Miss系统初始化
	ProfessionSlotInit()
	BPballInit()
	PetActiveSkillManagerInit()
	PetPassiveSkillManagerInit()
	AllianceBattleBossSkillInit()
	AllianceBattleTimeControlInit()
	ItemDropLimitInit()
    ASUCInit()
    InitAllAttribKey()
end

--获得xml中战斗背景控件
function MiscInit()
	BattleBackgroundImgLayer = MainFrame_BattleFieldFrame_Field_BL_Bg
	BPShowContainer = MainFrame_BattleFieldFrame_Field_FL_BPLayer
	for i = 1, 10 do
		AlliancePetSkillToEARTableKey["feiyunchedian1"][i]	= "feiyunchedian1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["chijingzhinu1"][i]	= "chijingzhinu1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["lvyexianzong1"][i]	= "lvyexianzong1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["tunafengyun1"][i]	= "tunafengyun1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["xuebao1"][i]			= "xuebao1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["linshi1"][i] 		= "linshi1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["heiniao1"][i] 		= "heiniao1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["kuangniu1"][i] 		= "kuangniu1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["bailongs1"][i]       = "bailongs1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["chijings1"][i]       = "chijings1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["longguis1"][i]       = "longguis1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["xianlus1"][i]        = "xianlus1_pet" .. tostring(i)

		AlliancePetSkillToEARTableKey["heiniaos1"][i] 		= "heiniaos1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["kuangnius1"][i] 		= "kuangnius1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["xuebaos1"][i]			= "xuebaos1_pet" .. tostring(i)

		AlliancePetSkillToEARTableKey["tiannianshou1"][i] = "tiannianshou1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["dinianshou1"][i] = "dinianshou1_pet" .. tostring(i)

		AlliancePetSkillToEARTableKey["jinshizi1"][i] = "jinshizi1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["sanyuanshen1"][i] = "sanyuanshen1_pet" .. tostring(i)

		-- for MKH3 shenshou : jiachen1 jiuweihu , temporary fix
		AlliancePetSkillToEARTableKey["jiachen1"][i] = "jiachen1_boss" .. tostring(i)
		AlliancePetSkillToEARTableKey["jiuweihu1"][i] = "jiuweihu1_boss" .. tostring(i)

		AlliancePetSkillToEARTableKey["kongque1"][i] = "kongque1_pet" .. tostring(i)
		AlliancePetSkillToEARTableKey["huoqilin1"][i] = "huoqilin1_pet" .. tostring(i)
	end
	PetHurtRatioInElementBattle = GetDataFromDataCenterByKey("global_setting&&petHurtRatioInElementBattle&&value")
	if PetHurtRatioInElementBattle == nil then
		PetHurtRatioInElementBattle = 0.2
	end
end

function BattleExitButtonInit()
	if BattleExitEnable() == true and CurrentBattleStaticInfoTable.type ~= kGuanqiaTypeHeros and 
		CurrentBattleStaticInfoTable.type ~= kGuanqiaTypeAlliance  then
		MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(false)
		MainFrame_BattleFieldFrame_BattleMenu:setHide(false)
	else
		MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(true)
		MainFrame_BattleFieldFrame_BattleMenu:setHide(true)
	end
end

function SetBattleViewIsShowFlag( bool )
	BattleViewIsShow = bool
end

function GetBattleViewIsShowFlag()
	return BattleViewIsShow
end

function GetPetEARTableKeyBySkillCategory(ResID, SkillCategory)
	--XCLOG("GetPetEARTableKeyBySkillCategory :"..tostring(ResID).."  "..tostring(SkillCategory))
	return AlliancePetSkillToEARTableKey[ResID][SkillCategory]
end

--加载要用到的图片(没发现调用的地方)
function ImgResourceInit()
	thisGroup:RetainImage(BattleElementImageFile[kElementFire])
	thisGroup:RetainImage(BattleElementImageFile[kElementWater])
	thisGroup:RetainImage(BattleElementImageFile[kElementThunder])
	thisGroup:RetainImage(BattleElementImageFile[kElementDark])
	thisGroup:RetainImage(BattleElementImageFile[kElementLight])
	thisGroup:RetainImage("png/battle/UI/pve_at.png")
	thisGroup:RetainImage("png/battle/UI/pve_mt.png")
	thisGroup:RetainImage(ProfessionImageFile[1])
	thisGroup:RetainImage(ProfessionImageFile[2])
	thisGroup:RetainImage(ProfessionImageFile[3])
	thisGroup:RetainImage(ProfessionImageFile[4])
	thisGroup:RetainImage(ProfessionImageFile[5])
	thisGroup:RetainImage(CmdBtnStarFile[1])
	thisGroup:RetainImage(CmdBtnStarFile[2])
	thisGroup:RetainImage(CmdBtnStarFile[3])
	thisGroup:RetainImage(CmdBtnStarFile[4])
	thisGroup:RetainImage(CmdBtnStarFile[5])
	thisGroup:RetainImage(CmdBtnStarFile[6])
	thisGroup:RetainImage(CmdBtnStarFile[7])
	thisGroup:RetainImage(CmdBtnStarFile[8])
	thisGroup:RetainImage(CmdBtnStarFile[9])
	thisGroup:RetainImage(CmdBtnStarFile[10])
	
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headbg_green.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headbg_blue.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headbg_purple.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headbg_orange.png")
    thisGroup:RetainImage("png/battle/2ndGenUI/pve_headbg_red.png")
	
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headframe_green.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headframe_blue.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headframe_purple.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/pve_headframe_orange.png")
    thisGroup:RetainImage("png/battle/2ndGenUI/pve_headframe_red.png")

	thisGroup:RetainImage("png/battle/2ndGenUI/hp_green.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/hp_yellow.png")
	thisGroup:RetainImage("png/battle/2ndGenUI/hp_red.png")

	thisGroup:RetainImage("png/arena/timeup.png")
	thisGroup:RetainImage("png/arena/win.png")
	thisGroup:RetainImage("png/arena/lose.png")

	thisGroup:RetainImage(AllianceBossHPImage[0])
	thisGroup:RetainImage(AllianceBossHPImage[1])
	thisGroup:RetainImage(AllianceBossHPImage[2])
	thisGroup:RetainImage(AllianceBossHPImage[3])
	thisGroup:RetainImage(AllianceBossHPImage[4])
	thisGroup:RetainImage(AllianceBossHPImage[5])
	thisGroup:RetainImage(AllianceBossHPImage[6])
	thisGroup:RetainImage(AllianceBossHPImage[7])
	thisGroup:RetainImage(AllianceBossHPImage[8])
	thisGroup:RetainImage(AllianceBossHPImage[9])

	thisGroup:RetainImage(PetSkillIndicatorImg[0])
	thisGroup:RetainImage(PetSkillIndicatorImg[1])
	thisGroup:RetainImage(PetSkillIndicatorImg[2])
	thisGroup:RetainImage(PetSkillIndicatorImg[3])
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function PauseBattleAndBgMusic()
	FreezeBattleField()
	MuteMusic(true)
	MuteSound(true)
end

function ResumeBattleAndBgMusic()
	UnfreezeBattleField()
	MuteMusic(false)
	MuteSound(false)
end

function onEvent(msgid, is)
	if msgid == EVENT_GAME_LOG_OUT then
		OnEventGameLogout()
   	elseif msgid == EVENT_PAUSE_GAME_IN_BATTLE then
   		--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 1")
   		if (GetBattleViewIsShowFlag() == false) then
   			--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
   			return
   		end 
   		PauseBattleAndBgMusic()
   		--XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 2")
   	elseif msgid == EVENT_RESUME_GAME_IN_BATTLE then
   		--XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 1")
   		if (GetBattleViewIsShowFlag() == false) then
   			--XCLOG("EVENT_RESUME_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
   			return
   		end 
   		ShowMessage(MainFrame, "hint", nil, GetMultiLang("ml_BattleMainFrame&&ResumeGame"), nil, nil, ResumeBattleAndBgMusic, nil, false)
   		--XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 2")
    elseif msgid == EVENT_SETUP_BATTLE_INFO then
    	if is:available() then
    		OnEventPreprocessBattleInfo(is)                             --设置场景信息
    	end 
    
    elseif msgid == EVENT_SETUP_ELEMENT_BATTLE_INFO_2 then
    	if is:available() then
    		OnEventPreprocessElementBattleInfo2(is)
    	end
    
    elseif msgid == EVENT_SETUP_ELEMENT_BATTLE_INFO then
    	if is:available() then
    		OnEventPreprocessElementBattleInfo(is)                      --设置元素神坛场景信息
    	end 
    
    elseif msgid == EVENT_SETUP_HUASHANLUNJIAN_BATTLE_INFO then
    	if is:available() then
    		OnEventPreprocessHuaShanLunJianBattleInfo(is)               --设置华山论剑场景信息
    	end
    	
    elseif msgid == EVENT_ROOKIEGUIDE_CALLBACK then                     --事件回调
    	if is:available() then
    		RookieGuideEventDealer(is)
    	end
    	
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then	
    	if is:available() then
    		RookieGuideOnTargetTouched(is)
    	end
    	
    elseif msgid == EVENT_SETUP_BATTLE_ENTER_STORY_MODE then            --战斗场景进入剧情遥控模式
    	if is:available() then
    		OnEventEnterBattleStoryMode(is)
    	end
    
    elseif msgid == EVENT_SETUP_BATTLE_LEAVE_STORY_MODE then            --离开剧情遥控模式
    	if is:available() then
    		OnEventLeaveBattleStoryMode(is)
    	end
    	
    elseif msgid == EVENT_BATTLE_STORY_MODE_ACTION then                 -- 通知战斗系统剧情模式下做出动作
    	if is:available() then
    		OnEventBattleStoryModeAction(is)
    	end

	elseif msgid == EVENT_SETUP_ALLIANCE_BATTLE_INFO then
		if is:available() then
    		OnEventPreprocessAllianceBattleInfo(is)
    	end
    	
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
        
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
	elseif msgid == EVENT_SEND_HELP_MSG then                            -- 战斗失败发送显示按钮
		ShowUpFightMsg(is)

	elseif msgid == EVENT_UP_FIGHT_CALLBACK then                        -- 战斗输了 按下变强按钮的回调
		UpFightBtnClick(is)

    elseif msgid == EVENT_SETUP_ALLIANCE_BATTLEFIELD_INFO then
    	if is:available() then
    		OnEventPreprocessAllianceBattlefieldInfo(is)           --设置帮派场景信息
    		SetAllianceBattleTime()
    		
    	end
    elseif msgid == EVENT_SETUP_ALLIANCE_DEFENDANIMAL_INFO then
    	if is:available() then
    		OnEventPreprocessAllianceDefendAnimalInfo(is)              --设置帮派场景信息
    		SetAllianceBattleTime()
    	end
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************

--发生账户注销后
function OnEventGameLogout()
	--XCLOG("OK IN OnEventGameLogout ...")
	if thisGroup:isHide() == false and (BattleIsON == true or IsInStoryMode() == true) and LogoutFlag == false and (IsYNPlatformChannel() == false) then
		--XCLOG("OK IN OnEventGameLogout ... PATH A")
		if IsInStoryMode() == true then
			LogoutFromStoryMode()
		else
			QuitBattleWhenLogout()
		end
	else
		--XCLOG("OK IN OnEventGameLogout ... PATH B")
		thisGroup:setHide(true)
		ResetTutorial()
		HideBattleMenu()
		ToggleDynamicCmdBtnIndicatorOFF()
		AutomaticControlIsEnabled		= false
		ThisBattleIsAlreadyCleared 		= false
		StopRoundCircle()
		if BattleIsON == true then
			DeleteBothSideRoleInstance()
		end
		for i = 0, 5 do
			CloseCommandSlot(i)
		end
	end
	ForceLose(false)

end




UserPlayerInfo = nil
AutoAttackEnableUserLevel = 100000
IsRunningOnLowPerformanceDevice = false

function DetermineAutoAttackEnableLevel()
	local key = "pveautoattackenablelevel"
	if IsYNPlatformChannel() then
		key = "pveautoattackenablelevel_alt1"
	end
	local autoatkstr	= DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")                    --托管自动战斗需要玩家等级
	AutoAttackEnableUserLevel = json4lua_decode(autoatkstr)
	AutoAttackEnableUserLevel = tonumber(AutoAttackEnableUserLevel)
end

function TraceMaskState(tag)
	local battleType = nil
	if CurrentBattleStaticInfoTable ~= nil then
		battleType = CurrentBattleStaticInfoTable.type
	end
	local screenMaskHide = "nil"
	if ScreenMask ~= nil then
		screenMaskHide = tostring(ScreenMask:isHide())
	end
	local btHide = "nil"
	local btX = "nil"
	if BTView ~= nil then
		btHide = tostring(BTView:isHide())
		btX = tostring(BTView:getX())
	end
	local mainTouchMaskHide = "nil"
	if MainFrame_MainTouchMask ~= nil then
		mainTouchMaskHide = tostring(MainFrame_MainTouchMask:isHide())
	end
	local battleMenuHide = "nil"
	if BattleMenuFrame ~= nil then
		battleMenuHide = tostring(BattleMenuFrame:isHide())
	end
	local cureFrameHide = "nil"
	if CureFrame ~= nil then
		cureFrameHide = tostring(CureFrame:isHide())
	end
	-- --XCLOG("TRACE_MASK " .. tostring(tag)
	-- 	.. " battleType:" .. tostring(battleType)
	-- 	.. " battleCurrentIndex:" .. tostring(BattleCurrentIndex)
	-- 	.. " battleTotalNum:" .. tostring(BattleTotalNum)
	-- 	.. " elementBattleIndex:" .. tostring(ElementBattleIndex)
	-- 	.. " isFirstElementBattle:" .. tostring(IsFirstElementBattle)
	-- 	.. " battleIsON:" .. tostring(BattleIsON)
	-- 	.. " screenMaskNil:" .. tostring(ScreenMask == nil)
	-- 	.. " screenMaskHide:" .. tostring(screenMaskHide)
	-- 	.. " btNil:" .. tostring(BTView == nil)
	-- 	.. " btHide:" .. tostring(btHide)
	-- 	.. " btX:" .. tostring(btX)
	-- 	.. " mainTouchMaskHide:" .. tostring(mainTouchMaskHide)
	-- 	.. " battleMenuHide:" .. tostring(battleMenuHide)
	-- 	.. " cureFrameHide:" .. tostring(cureFrameHide))
end

function ResetBattleStaticMasksForNewBattle(tag)
	TraceMaskState(tostring(tag) .. " BEFORE_RESET_STATIC_MASKS")
	if ScreenMask ~= nil then
		ScreenMask:setHide(true)
		ScreenMask:setFillColorA(0)
	end
	if MainFrame_MainTouchMask ~= nil then
		MainFrame_MainTouchMask:setHide(true)
	end
	TraceMaskState(tostring(tag) .. " AFTER_RESET_STATIC_MASKS")
end

function DoRealJobPreprocessBattleInfo(t)
	TraceMaskState("DoRealJobPreprocessBattleInfo ENTER")
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")                                           --用户信息
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()
	
	SetNeedToShowCmdBtnElementEffectIndicator(false)
	
	SetInAllianceBattle(false)
	ResetItemDropLimitTable()
	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]
	LevelHelperID					= t[7]			
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. rawjson:" .. str)
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. LevelHelperID:" .. LevelHelperID)
	RawBattleInfoTable = json4lua_decode(str)
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. 1")
	OnPrepareBattle(true)                           --准备战斗
	TraceMaskState("DoRealJobPreprocessBattleInfo AFTER_PREPARE")
	StartGuideMode()
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. 2")
	OnStartBattle()
	--XCLOG("OK IN OnEventPreprocessBattleInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen")
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	TraceMaskState("DoRealJobPreprocessBattleInfo AFTER_SHOW_GROUP")
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	local CouldEnableAutoAttack = false
	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= 0 then
		CouldEnableAutoAttack = true
	end

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then                                               --战斗关卡类型是否是元素神坛，如果是
		TurnOnElementAddtion()																					   --打开元素属性加成
	else
		TurnOffElementAddtion()																					   --如果否就关闭属性加成
	end
	
	if IsInTutorial() == false then
		--XCLOG("OK IN OnEventPreprocessBattleInfo .. ShowAutoAttackUI")		
		if AutomaticControlIsEnabled == true then
			TryEnableAutoAttack()
		else
			DisableAutoAttack()
		end
		ShowAutoAttackUI()
	else
		--XCLOG("OK IN OnEventPreprocessBattleInfo .. HideAutoAttackUI")
		DisableAutoAttack()
		HideAutoAttackUI()
	end
	
	ToggleDynamicCmdBtnIndicatorON()
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_SECOND) then
		SetDynamicCmdBtnIndicatorDelayThreshold(0)
	else
		SetDynamicCmdBtnIndicatorDelayThreshold(2000)
	end
end

--设置战斗场景信息
function OnEventPreprocessBattleInfo(is)
	--XCLOG("OK IN OnEventPreprocessBattleInfo.........")
	ClearRookieGuideMask()                                        --隐藏当前向导遮罩
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()      --是否运行在低硬件环境下
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	t[7]				= is:readUTF8()
	--XCLOG("OK IN OnEventPreprocessBattleInfo.........1")
	ShowWait(DoRealJobPreprocessBattleInfo, MainFrame, t)	
	--XCLOG("OK IN OnEventPreprocessBattleInfo.........2")	
end




function DoRealJobPreprocessElementBattleInfo(t)
	TraceMaskState("DoRealJobPreprocessElementBattleInfo ENTER")
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()
	ResetItemDropLimitTable()
	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]
	IsFirstElementBattle			= t[7]
	LevelHelperID					= ""
	TraceMaskState("DoRealJobPreprocessElementBattleInfo PARAMS_READY")
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. rawjson:" .. str)
	local tt = json4lua_decode(str)
	ElementBattleIndex = tt.idx
	RawBattleInfoTable = tt.monsters
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 1")
	
	SetNeedToShowCmdBtnElementEffectIndicator(true)
	SetInAllianceBattle(false)

	if IsFirstElementBattle == true then
		--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 12")
		if IsStraightIntoBattle == true then
			--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 121")
			SetCoinCollectionCounter(tt.silver)
			SetKarmaCollectionCounter(tt.soul)
			ElementBattleStar = tt.starNum
			SetStarCollectionCounter(ElementBattleStar)		
			OnPrepareBattle(false)		
		else
			--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 122")
			OnPrepareBattle(true)
			ElementBattleStar = 3 * ElementBattleIndex
		end
		--OnPrepareBattle(false)
	else
		--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 13")
		OnPrepareElementBattle()
	end
	TraceMaskState("DoRealJobPreprocessElementBattleInfo AFTER_PREPARE")
	
	StartGuideMode()
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 2")
	OnStartElementBattle()
	
	--XCLOG("OK IN DoRealJobPreprocessElementBattleInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	TraceMaskState("DoRealJobPreprocessElementBattleInfo AFTER_SHOW_GROUP")
	
	ElementBattleOldResource.Coin = BattleResourceTable.Coin
	ElementBattleOldResource.Food = BattleResourceTable.Food
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	local CouldEnableAutoAttack = false
	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= 0 then
		CouldEnableAutoAttack = true
	end

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		TurnOnElementAddtion()
	else
		TurnOffElementAddtion()
	end
	
	if IsInTutorial() == false then
		--XCLOG("OK IN OnEventPreprocessBattleInfo .. ShowAutoAttackUI")		
		if AutomaticControlIsEnabled == true then
			TryEnableAutoAttack()
		else
			DisableAutoAttack()
		end
		ShowAutoAttackUI()
	else
		--XCLOG("OK IN OnEventPreprocessBattleInfo .. HideAutoAttackUI")
		DisableAutoAttack()
		HideAutoAttackUI()
	end
	
	ToggleDynamicCmdBtnIndicatorON()
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_SECOND) then
		SetDynamicCmdBtnIndicatorDelayThreshold(0)
	else
		SetDynamicCmdBtnIndicatorDelayThreshold(2000)
	end
	hideAwaitingPrompt()
	DisableOurTeamAction()
	
	SetupBattleProgressDynamic(ElementBattleIndex + 1)
	TraceMaskState("DoRealJobPreprocessElementBattleInfo BEFORE_SCREEN_MASK_BRANCH")
	
	if IsFirstElementBattle == true then
		TraceMaskState("DoRealJobPreprocessElementBattleInfo FIRST_BEFORE_HIDE_SCREEN_MASK")
		HideScreenMask()
	else
		TraceMaskState("DoRealJobPreprocessElementBattleInfo CONTINUE_BEFORE_FADE_SCREEN_MASK")
		ScreenMask:setValueTrans(255, 0, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.35, 0.0, "", "ScreenMaskFadeAnimationFunc", "HideScreenMask", 0, kBattleMainIUGroupID)
		TraceMaskState("DoRealJobPreprocessElementBattleInfo CONTINUE_AFTER_FADE_SCREEN_MASK_START")
	end
end


BattleProgressDynamicViewOriginalX = 0
BattleProgressDynamicViewOriginalY = 0
BattleProgressDynamicViewInitFlag = false
NormalNumberCharImgFilePath = "png/ui/numbers/green/"
function SetupBattleProgressDynamic(battleIndex)
	if BattleProgressDynamicViewInitFlag == false then
		BattleProgressDynamicViewOriginalX = MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:getX()
		BattleProgressDynamicViewOriginalY = MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:getY()
		BattleProgressDynamicViewInitFlag = true	
	end
	local tmpIndex = battleIndex
	local d1 = int(tmpIndex / 100)
	tmpIndex = int(tmpIndex % 100) 
	local d2 = int(tmpIndex / 10) 
	local d3 = int(tmpIndex % 10)
	local f  = ""
	if battleIndex > 99 then
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d1:setHide(false)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setHide(false)
		f = NormalNumberCharImgFilePath .. tostring(d1) .. ".png"
		thisGroup:RetainImage(f)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d1:setImage(f)
		f = NormalNumberCharImgFilePath .. tostring(d2) .. ".png"
		thisGroup:RetainImage(f)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setImage(f)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d1:setX(0)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setX(46)
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d3:setX(92)
	else
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d1:setHide(true)
		if battleIndex > 9 then
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setHide(false)
			f = NormalNumberCharImgFilePath .. tostring(d2) .. ".png"
			thisGroup:RetainImage(f)
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setImage(f)
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setX(23)
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d3:setX(69)
		else
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d2:setHide(true)
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d3:setX(46)
		end
	end
	f = NormalNumberCharImgFilePath .. tostring(d3) .. ".png"
	thisGroup:RetainImage(f)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic_d3:setImage(f)

	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setAlpha(255)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setRenderScaleAnchor(ANCHOR_CENTER)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setRenderScale(1.0)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setHide(false)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setPosition(BattleProgressDynamicViewOriginalX, BattleProgressDynamicViewOriginalY)
end


function HideScreenMask(ft, c, ud)
	TraceMaskState("HideScreenMask ENTER")
	ScreenMask:setHide(true)
	TraceMaskState("HideScreenMask AFTER_SET_HIDE_TRUE")
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setValueTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.5, "", "BattleProgressDynamicTransitionFunc1", "", 0, kBattleMainIUGroupID)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setValueTrans(1.0, 2.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "BattleProgressDynamicTransitionFunc2", "", 0, kBattleMainIUGroupID)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setPositionTrans(BattleProgressDynamicViewOriginalX, BattleProgressDynamicViewOriginalY, BattleProgressDynamicViewOriginalX, BattleProgressDynamicViewOriginalY - 160, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "", 0)
	
	MainFrame:setDelayEvent(1.2, "ElementBattleStart", 0)
	TraceMaskState("HideScreenMask AFTER_DELAY_ELEMENT_START")
end

function BattleProgressDynamicTransitionFunc1(ft, c, ud)	
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setAlpha(c)
	if c == 0 then
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setHide(true)
	end
end

function BattleProgressDynamicTransitionFunc2(ft, c, ud)
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgressDynamic:setRenderScale(c)
end

function ElementBattleStart()
	PerformPetPassiveSkillHalo()
	PerformPetPassiveSkillFirstRound()
	PerformPetPassiveSkillShow(AfterElementBattlePetPassiveSkillShow)
end

function AfterElementBattlePetPassiveSkillShow()
	CheckPetSkillBuffStatus()
	EnableOurTeamAction()
	StartRoundCircle()
end

function OnEventPreprocessElementBattleInfo(is)
	TraceMaskState("OnEventPreprocessElementBattleInfo EVENT_ENTER")
	ClearRookieGuideMask()
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	t[7]				= true
	TraceMaskState("OnEventPreprocessElementBattleInfo BEFORE_SHOW_WAIT")
	ShowWait(DoRealJobPreprocessElementBattleInfo, MainFrame, t)
end

function OnEventPreprocessElementBattleInfo2(is)
	TraceMaskState("OnEventPreprocessElementBattleInfo2 EVENT_ENTER")
	ClearRookieGuideMask()
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()        
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()
	t[7] 				= false
	TraceMaskState("OnEventPreprocessElementBattleInfo2 BEFORE_SHOW_WAIT")
	ShowWait(DoRealJobPreprocessElementBattleInfo, MainFrame, t)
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
		aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos]
	end
	
	if aObj == nil or aObj.BigSkillInfo == nil then
		return
	end
	if aObj.BigSkillInfo.effectType > 100 then -- 技能类型大于100的 算作神兽主动技能，其对应buff由特殊代码执行，不走正常的自动流程
		return
	end

	local tn 	= aObj.BigSkillInfo.buffTarget
	local bid 	= aObj.BigSkillInfo.buffId
	-- 9999 是预定义的dummy buff 不产生任何实际效果
	if bid == 9999 then 
		return
	end
	if bid ~= nil and bid ~= 0 then
		--XCLOG("OK IN OnEventAddBuff .. tn:" .. tn .. " bid:" .. bid)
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
	--XCLOG("OK IN AddBuff .. buffType:" .. json4lua_encode(TmpBuffInfo) )
	if buffType == 1 then	-- buff or debuff
		local et = TmpBuffInfo.effectType
		--XCLOG("OK IN AddBuff .. etetet:" .. et )
		if tn == 1 then --1.施法单位
			RegisterNewBuff(side, aPos, bid, side, aPos)
			if et == kBuffEffectTypeHatred then
				ExecuteHatredBuff(side, aPos)
			elseif et == kBuffEffectTypeHPPercentage then
				ExecuteHPPercentageBuff(side, aPos)
			elseif et == kBuffEffectTypeHP then
				ExecuteHealthPointBuff(side, aPos)
			elseif et ==  kBuffEffectTypeRestoreBP then
				ExecuteRestoreBPBuff(side, aPos)
			end
		
		elseif tn == 2 then	--2.己方全体
			for i = 0, 5 do
				RegisterNewBuff(side, i, bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(side, i)
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(side, i)
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(side, i)
				elseif et ==  kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, i)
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
			elseif et ==  kBuffEffectTypeRestoreBP then
				ExecuteRestoreBPBuff(eSide, bPos)
			end
		
		elseif tn == 4 then --4.敌方全体
			local eSide = OppositeSide(side)
			for i = 0, 5 do	
				RegisterNewBuff(eSide, i, bid, side, aPos)
				if et == kBuffEffectTypeHatred then
					ExecuteHatredBuff(eSide, i)
				elseif et == kBuffEffectTypeHPPercentage then
					ExecuteHPPercentageBuff(eSide, i)
				elseif et == kBuffEffectTypeHP then
					ExecuteHealthPointBuff(eSide, i)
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(eSide, t[i])
				end
			end
		elseif tn == 42 then --42.敌方随机两名
			--XCLOG("OK IN AddBuff .. tn == 42............");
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(eSide, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(eSide, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(eSide, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(eSide, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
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
				elseif et == kBuffEffectTypeRestoreBP then
					ExecuteRestoreBPBuff(side, t[i])
				end
			end
		end	
	elseif buffType == 3 then -- abnormal status
		local et 	= TmpBuffInfo.effectType
		local r 	= TmpBuffInfo.rounds
		local icon	= TmpBuffInfo.icon
		--XCLOG("OK SHOW buffTypebuffType " .. tostring(tn))
		if tn == 1 then --1.施法单位			
			AddAbnormalStatus(side, aPos, et, r, icon)
		
		elseif tn == 2 then	--2.己方全体
			for i = 0, 5 do
				AddAbnormalStatus(side, i, et, r, icon)
			end
		
		elseif tn == 3 then	--3.效果目标
			local eSide = OppositeSide(side)
			AddAbnormalStatus(eSide, bPos, et, r, icon)
		
		elseif tn == 4 then --4.敌方全体
			local eSide = OppositeSide(side)
			for i = 0, 5 do	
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
	
	if side == kSideOurSide then
		local t = OurTeam[aPos].RoleView.RandomTargets
		if t ~= nil and #t > 0 and OurTeam[aPos].isBurstAttack == true then
			for i=1, #t do
				--XCLOG("wpomeshodufasidf...." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
				PlayOurDamageParticleFX(aPos, t[i], FXID)	
			end
		else
			PlayOurDamageParticleFX(aPos, bPos, FXID)	
		end
	else
		--XCLOG("wpomeshodufddddddssasidf...." .. aPos .. "..bPos.." .. bPos ..  "...FXID...." .. FXID)
		local t = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].RoleView.RandomTargets
		if t ~= nil and #t > 0 and BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].isBurstAttack == true then
			for i=1, #t do
				--XCLOG("wpomdfseshosdufasidf...." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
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
	--XCLOG("OK IN OnEventDamageHappened .. side:" .. side .. " aPos:" .. aPos .. " bPos:" .. bPos)
	local aObj  = nil
	if AttackStoryMode == false then
		if side == kSideOurSide then
			aObj = OurTeam[aPos]
		else
			aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos]
		end
        local targetSameSide = aObj.RoleView.TargetSameSide
        --XCLOG("OK IN OnEventDamageHappened .. targetSameSide:" .. tostring(targetSameSide) )
		if aObj.CurrentTargetNum == nil then
			--XCLOG("OK IN OnEventDamageHappened .. nil:")
			TriggerDamage(side, aPos, bPos, targetSameSide)
		elseif aObj.CurrentTargetNum == 6 then
		    --XCLOG("OK IN OnEventDamageHappened .. all:")
			for i = 0, 5 do
				TriggerDamage(side, aPos, i, targetSameSide)
			end
		elseif aObj.CurrentTargetNum == 1 then
			--XCLOG("OK IN OnEventDamageHappened .. 1:")
			TriggerDamage(side, aPos, bPos, targetSameSide)
		else
			--XCLOG("OK IN OnEventDamageHappened .. 1,2,3,4,5:")
			local t = aObj.RoleView.RandomTargets
			for i = 1, #(t) do	
				--XCLOG("ddssee")
			 	TriggerDamage(side, aPos, t[i], targetSameSide)
			end		
			-- aObj.RoleView.RandomTargets = nil
			-- aObj.RoleView.RandomTargets = {} 
		end
	else
		if bPos == 6 then
			for i = 0, 5 do
				TriggerDamage(side, aPos, i)
			end
		else	
			TriggerDamage(side, aPos, bPos)
		end
	end	

end


function TriggerDamage(attackSide, aPos, bPos, targetSameSide)
	local AdditionalFactor = 1.0
	local isSpark 		= false
	local isCritical 	= false
	--XCLOG("OK IN TriggerDamage attackSide:" .. attackSide .. " aPos:" .. aPos .. " bPos:" .. bPos)
	if attackSide == kSideOurSide then
        local targetSide = (targetSameSide == true) and kSideOurSide or kSideEnemySide
		local aObj = OurTeam[aPos]
		--XCLOG("TriggerDamage --- 1");
		local bObj = (targetSide == kSideEnemySide) and BattleInfo[BattleCurrentIndex].EnemyInfo[bPos] or OurTeam[bPos]
		if aObj == nil or bObj == nil or bObj.BeingShown == false then
			--XCLOG("TriggerDamage --- 12");
			return
		end

		-- added by Chrishoo 20200410 for YN MKH2 initially
		-- Batter Filter : if Batter weight == -1, then this batter should be skipped
		local currentBatterIndex = BatterAttackPeekAttackIndex(attackSide, aPos, bPos)
		local BatterFactor = 0
		--XCLOG("OK IN TriggerDamage currentBatterIndex:" .. tostring(currentBatterIndex))
		if currentBatterIndex > 0 then
			local AttackTypeIndex = CurrentOurAttackType[aPos]
			if AttackTypeIndex == kActionIDAttack then
				BatterFactor = aObj.SkillInfo.batterWeight[currentBatterIndex]
				--XCLOG("OK IN TriggerDamage kActionIDAttack BatterFactor:" .. tostring(BatterFactor))
			elseif AttackTypeIndex == kActionIDBurstAttack then
				BatterFactor = aObj.BigSkillInfo.batterWeight[currentBatterIndex]
				--XCLOG("OK IN TriggerDamage kActionIDBurstAttack BatterFactor:" .. tostring(BatterFactor))
			end
		else
			--XCLOG("OK IN TriggerDamage side == kSideOurSide  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. tostring(BatterIndex))
		end
		if BatterFactor == -1 then
			--XCLOG("OK IN TriggerDamage side == kSideOurSide  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. tostring(BatterIndex) .. " <<< Discarded!!!")
			-- skip current batter
			BatterAttackGetAttackNum(attackSide, aPos, bPos)
			return
		end		

		--XCLOG("TriggerDamage --- 13");
		if UserPlayerInfo ~= nil and UserPlayerInfo.level >= 15 then	-- 命中、闪避 15级开启
			local hit = aObj.HitRate + (GetBuffInfo(kBuffEffectTypeHit, attackSide, aPos) / 1000)
			local miss = bObj.SideStepRate + (GetBuffInfo(kBuffEffectTypeMiss, targetSide, bPos) / 1000)
			--XCLOG("OK IN TriggerDamage  hit:" .. hit .. " miss:" .. miss)
			local hr = hit - miss
			local dice = randNum(100)
			--XCLOG("OK IN TriggerDamage  dice:" .. dice .. " hr:" .. hr .. " aObj.HitRate:" .. aObj.HitRate .. " bObj.SideStepRate:" .. bObj.SideStepRate .. " attackSide:" .. attackSide .. " ShowMiss aPos:" .. aPos .. " bPos:" .. bPos)
			if dice >= hr * 100 then
				--XCLOG("OK IN TriggerDamage attackSide:" .. attackSide .. " ShowMiss aPos:" .. aPos .. " bPos:" .. bPos)
				ShowMiss(targetSide, bPos)
				return
			end
		end
	
		RegisterAttack(targetSide, aPos, bPos)
		if CheckJointAttack(targetSide, aPos, bPos) == true then
			AdditionalFactor = AdditionalFactor * 1.5
			ShowSpark(targetSide, bPos)
			--XCLOG("OK IN TriggerDamage +++++++++++  我们合力一击！！！！" .. AdditionalFactor)
			isSpark = true
		end

		if UserPlayerInfo ~= nil and UserPlayerInfo.level >= 10 then	-- 暴击 10级开启
			-- local CriticalRate = OurTeam[aPos].CriticalRate
            local CriticalRate = aObj.CriticalRate
			--XCLOG("OK IN TriggerDamage +++++++++++  CriticalRate11:" .. tostring(CriticalRate))
			-- local ac = BattleInfo[BattleCurrentIndex].EnemyInfo[bPos].AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, kSideEnemySide, bPos) / 1000)
            local ac = bObj.AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, targetSide, bPos) / 1000)
			CriticalRate = CriticalRate - ac
			--XCLOG("OK IN TriggerDamage +++++++++++  CriticalRate22:" .. tostring(CriticalRate) .. "  anti:" .. tostring(bObj.AntiCritical))
			local CriticalRateBuff = GetBuffInfo(kBuffEffectTypeCritRate, attackSide, aPos)
			if CriticalRateBuff ~= nil then
				CriticalRate = CriticalRate + CriticalRateBuff * 10
				--XCLOG("OK IN TriggerDamage +++++++++++  CriticalRate:" .. tostring(CriticalRate) .. " CriticalRateBuff:" .. tostring(CriticalRateBuff) .. " AntiCritical:" .. tostring(bObj.AntiCritical))
			end
			local critical_rand = randNum(10000)
			if critical_rand < CriticalRate then
				--XCLOG("OK IN TriggerDamage +++++++++++  我们暴击！！！！")
				  --XCLOG("OK IN OnEventDamageHappened +++++++++++  我们暴击  TEST critical_rand:" .. critical_rand .. " CriticalRate:" .. aObj.CriticalRate)
				ShowCritical(targetSide, bPos)
				isCritical 	= true
			end
		end

		if HasAbnormalStatus(targetSide, bPos, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(targetSide, bPos, kAbnormalStatusTypeSLEEP) > 0 then
			RemoveAbnormalStatusByType(targetSide, bPos, kAbnormalStatusTypeSLEEP)
		end

		ShowEnemyDamage(aPos, bPos, isCritical, isSpark, targetSameSide)
	else
        local targetSide = (targetSameSide == true) and kSideEnemySide or kSideOurSide
		local aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos]
		-- local bObj = OurTeam[bPos]
        local bObj = (targetSide == kSideOurSide) and OurTeam[bPos] or BattleInfo[BattleCurrentIndex].EnemyInfo[bPos]
		if aObj == nil or bObj == nil or bObj.BeingShown == false then
			return
		end

		-- added by Chrishoo 20200410 for YN MKH2 initially
		-- Batter Filter : if Batter weight == -1, then this batter should be skipped
		local currentBatterIndex = BatterAttackPeekAttackIndex(attackSide, aPos, bPos)	
		local BatterFactor = 0
		if currentBatterIndex > 0 then
			local AttackTypeIndex = CurrentEnemyAttackType[aPos]
			if AttackTypeIndex == kActionIDAttack then
				BatterFactor = aObj.SkillInfo.batterWeight[currentBatterIndex]
			elseif AttackTypeIndex == kActionIDBurstAttack then
				BatterFactor = aObj.BigSkillInfo.batterWeight[currentBatterIndex]
			end
		else
			--XCLOG("OK IN TriggerDamage side == kSideEnemySide  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. tostring(BatterIndex))
		end
		if BatterFactor == -1 then
			--XCLOG("OK IN TriggerDamage side == kSideEnemySide  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. tostring(BatterIndex) .. " <<< Discarded!!!")
			BatterAttackGetAttackNum(attackSide, aPos, bPos)
			return
		end
	
		if UserPlayerInfo ~= nil and UserPlayerInfo.level >= 15 then	-- 命中、闪避 15级开启
			local hit = aObj.HitRate + (GetBuffInfo(kBuffEffectTypeHit, attackSide, aPos) / 1000)
			local miss = bObj.SideStepRate + (GetBuffInfo(kBuffEffectTypeMiss, targetSide, bPos) / 1000)
			--XCLOG("OK IN TriggerDamage  hit:" .. hit .. " miss:" .. miss)
			local hr = hit - miss
			local dice = randNum(100)
			if dice >= hr * 100 then
				ShowMiss(targetSide, bPos)
				return
			end
		end
	
		RegisterAttack(targetSide, aPos, bPos)
		if CheckJointAttack(targetSide, aPos, bPos) == true then
			AdditionalFactor = AdditionalFactor * 1.5
			ShowSpark(targetSide, bPos)
			--XCLOG("OK IN TriggerDamage +++++++++++  敌人合力一击！！！！" .. AdditionalFactor)
			isSpark = true
		end
		
		if UserPlayerInfo ~= nil and UserPlayerInfo.level >= 10 then	-- 暴击 10级开启
			-- local CriticalRate = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].CriticalRate
            local CriticalRate = aObj.CriticalRate
			--XCLOG("OK IN TriggerDamage +++++++++++  CriticalRate11:" .. tostring(CriticalRate))
			-- local ac = OurTeam[bPos].AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, kSideOurSide, bPos) / 1000)
            local ac = bObj.AntiCritical + (GetBuffInfo(kBuffEffectTypeAC, targetSide, bPos) / 1000)
			CriticalRate = CriticalRate - ac
			local CriticalRateBuff = GetBuffInfo(kBuffEffectTypeCritRate, attackSide, aPos)
			if CriticalRateBuff ~= nil then
				CriticalRate = CriticalRate + CriticalRateBuff * 10
				--XCLOG("OK IN TriggerDamage +++++++++++  CriticalRate:" .. tostring(CriticalRate) .. " CriticalRateBuff:" .. tostring(CriticalRateBuff) .. " AntiCritical:" .. tostring(bObj.AntiCritical))
			end
			local critical_rand = randNum(10000)
			if critical_rand < CriticalRate then
				--XCLOG("OK IN TriggerDamage +++++++++++  敌人暴击！！！！")
				--XCLOG("OK IN OnEventDamageHappened +++++++++++  敌人暴击  TEST critical_rand:" .. critical_rand .. " CriticalRate:" .. aObj.CriticalRate)
				ShowCritical(targetSide, bPos)
				isCritical 	= true
			end
		end

		if HasAbnormalStatus(targetSide, bPos, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(targetSide, bPos, kAbnormalStatusTypeSLEEP) > 0 then
			RemoveAbnormalStatusByType(targetSide, bPos, kAbnormalStatusTypeSLEEP)
		end
		
		ShowOurDamage(aPos, bPos, isCritical, isSpark, targetSameSide)
	end
end


function ShowCritical(side, pos)
	--XCLOG("OK IN ShowCritical .. SIDE:" .. side .. " pos:" .. pos)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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
	local aSide	= is:readByte()
	local aPos 	= is:readByte()
    local bSide = is:readByte()
	local bPos 	= is:readByte()
	local FXID  = is:readUTF8()
	if aSide == kSideOurSide then
        if bSide == kSideOurSide then
            PlayOurDamageParticleFX(aPos, bPos, FXID)
        else
            local t = OurTeam[aPos].RoleView.RandomTargets
            if t ~= nil and #t > 0 and OurTeam[aPos].isBurstAttack == true then
                for i = 1, #t do
                    --XCLOG("wpomeshodufasidf...." .. aPos .. "..bPos.." .. bPos .. "...FXID...." .. FXID)
                    PlayEnemyDamageParticleFX(aPos, t[i], FXID)
                end
            else
                --XCLOG("fuck why in there")
                PlayEnemyDamageParticleFX(aPos, bPos, FXID)
            end
        end
	else -- aSide == kSideEnemySide
        if bSide == kSideEnemySide then
            PlayEnemyDamageParticleFX(aPos, bPos, FXID)
        else 
            --XCLOG("wpomeshodufddddddssasidf...." .. aPos .. "..bPos.." .. bPos ..  "...FXID...." .. FXID)
            local t = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].RoleView.RandomTargets
            if t ~= nil and #t > 0 and BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].isBurstAttack == true then
                for i = 1, #t do
                    --XCLOG("wpomdfseshosdufasidf...." .. aPos .. "..bPos.." .. t[i] .. "...FXID...." .. FXID)
                    PlayOurDamageParticleFX(aPos, t[i], FXID)
                end
            else
                PlayOurDamageParticleFX(aPos, bPos, FXID)
            end
        end
	end
end

function OnEventBodyShake(is)
	--XCLOG("OK IN OnEventBodyShake")
	local aSide	= is:readByte()
	local aPos 	= is:readByte()
    local bSide = is:readByte()
	local bPos 	= is:readByte()
	if bSide == kSideOurSide then
        PlayOurBodyShake(bPos)
	else
        PlayEnemyBodyShake(bPos)
	end
end

-- *************************************************
-- Battle Field Functions
-- *************************************************

function AddPositionMark()
	for i = 0, 5 do
		AddGroupView(BFFgLayer, "our:"..i, BattleFieldOurPosition[i].x - 2, BattleFieldOurPosition[i].y - 2, 4, 4, "FFFF0000", "00000000", false, false, false)
		AddLabelView(BFFgLayer, "our:"..i, BattleFieldOurPosition[i].x + 2, BattleFieldOurPosition[i].y + 2, 4, 4, 0, "AttrName-Bold", 14, "FFFFFFFF", false, tostring(i))
		AddGroupView(BFFgLayer, "enemy:"..i, BattleFieldEnemyPosition[i].x - 2, BattleFieldEnemyPosition[i].y - 2, 4, 4, "FF0000FF", "00000000", false, false, false)
		AddLabelView(BFFgLayer, "our:"..i, BattleFieldEnemyPosition[i].x + 2, BattleFieldEnemyPosition[i].y + 2, 4, 4, 0, "AttrName-Bold", 14, "FFFFFFFF", false, tostring(i))
	end
end

--将xml中的战斗场景中的View取出来，赋值给变量。
--执行ActionParser.lua里的SetActionParentView函数，将BFActionLayer赋值给 ActionParentView
function BattleFieldInitialization()
	BFBgLayer 		= MainFrame_BattleFieldFrame_Field_BL
	BFActionLayer 	= MainFrame_BattleFieldFrame_Field_ML
	BFFgLayer 		= MainFrame_BattleFieldFrame_Field_FL
	SetActionParentView(BFActionLayer)
	BattleFieldReset()
end

function BattleFieldReset()
end

--加载声音资源和粒子
function LoadFXDataFromInputFile()
	local max_i = SoundEffectFileTableNum - 1
	local item = ""
	for i = 0, max_i do
		item = SoundEffectFileTable[i]
		--XCLOG( "OK IN  LoadFXDataFromInputFile  load sound:" .. item )
		SoundEffectIDTable[item] = LoadSoundEffect("audio/SoundEffect/" .. item .. ".mp3")                   --声音资源路径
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
	BattleActionSoundID = LoadSoundEffect("audio/SoundEffect/button_pressed.mp3")
end

function OnPrepareBattle(needResetTopPanel)
	TraceMaskState("OnPrepareBattle ENTER")
	if BattleLoadFlag == false then
		LoadFXDataFromInputFile()                     --加载声音资源和粒子
		BattleLoadFlag = true
	end
	ResetBattleStaticMasksForNewBattle("OnPrepareBattle")
	
	ResetResurrectionCount()                          --
	PetActiveSkillManagerReset()
	BattleStatsReset()
	ResetBPball()
	ToggleAttackDropItemAnimation(kON)
	
	SetupBattleInfo()
	RoundLimitCtrlReset()
	SetupProgressPage()
	SetupTopPanel(needResetTopPanel)
	--	SetupItemPanel()
	SetupOurTeam()
	ResetBuffSystem()
	SetupCommandButton()
	HideTargetCrosshair()
	EnemyInfoPanelReset()
	TraceMaskState("OnPrepareBattle EXIT")
end

function OnPrepareElementBattle()
	--XCLOG("OK IN OnPrepareElementBattle ...")
	TraceMaskState("OnPrepareElementBattle ENTER")
	if BattleLoadFlag == false then
		LoadFXDataFromInputFile()
		BattleLoadFlag = true
	end
	ResetResurrectionCount()
	PetActiveSkillManagerReset()
--	BattleStatsReset()
	ResetBPball()
	ToggleAttackDropItemAnimation(kON)
	
	SetupBattleInfo()
	SetupProgressPage()
	SetupTopPanel(false)
	--	SetupItemPanel()
	SetupOurTeam()
	ResetBuffSystem()
	SetupCommandButton()
	HideTargetCrosshair()
	EnemyInfoPanelReset()
	TraceMaskState("OnPrepareElementBattle EXIT")
end

function OnStartElementBattle()
	--XCLOG("OK IN OnStartElementBattle 1")
	GlobalQuitBattleFlag = false
	PlayUIBGMusic("NormalBattle")
	SetupEnemyTeam()
	SetupEnemyInfoPanel(kPosition0)
	EnableTimer(BuffIconSwitchTimer)
	SetIUGroupMode(1, kBattleSpeed)
end

local BuffEffectTypeHPPercentageGlobalDownLimit = -0.5
local BuffEffectTypeRestoreHPByHPGlobalDownLimit = -0.5
function OnStartBattle()
	--XCLOG("OK IN OnStartBattle 1")
	GlobalQuitBattleFlag = false
	
	if not (IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST) then
		--XCLOG("OK IN OnStartBattle 2")
		if BattleCurrentIndex == 0 then
			--XCLOG("OK IN OnStartBattle 3")
			PlayUIBGMusic("NormalBattle")
		elseif BattleCurrentIndex == BattleTotalNum - 1 then
			--XCLOG("OK IN OnStartBattle 4")
			PlayUIBGMusic("BossBattle")
		end
	end	
	--XCLOG("OK IN OnStartBattle 5")
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		--XCLOG("OK IN OnStartBattle 6")
		local test_flag = false
		if (GetTutorialEventCounter() < kBattleTutorialStep_Battle1_1) then
			test_flag = true
		end
		if test_flag == true then
			MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress:setHide(true)
			ShowTutorialStep(kBattleTutorialStep_PrevTalk1)
		else
			ShowEnemyAndStartBattle()
		end
	else
		ShowEnemyAndStartBattle()
	end	
	
	SetIUGroupMode(1, kBattleSpeed)

	local v = GetGlobalSettingsValueByKey("maxpercentageHPlimitdamage")
	if v ~= nil then
		BuffEffectTypeHPPercentageGlobalDownLimit = v
	end
	v = GetGlobalSettingsValueByKey("maxpercentageHPdamage")
	if v ~= nil then
		BuffEffectTypeRestoreHPByHPGlobalDownLimit = v
	end	
end

function ShowEnemyAndStartBattle()
	SetupEnemyTeam()
	SetupEnemyInfoPanel(kPosition0)

	if BattleCurrentIndex == 0 then
		PerformPetPassiveSkillHalo()
		PerformPetPassiveSkillFirstRound()
		PerformPetPassiveSkillShow(AfterPetPassiveSkillShow)
	else
		StartRoundCircle()
		EnableTimer(BuffIconSwitchTimer)
	end
end

function AfterPetPassiveSkillShow()
	CheckPetSkillBuffStatus()
	StartRoundCircle()
	EnableTimer(BuffIconSwitchTimer)
end



function EnemyID2StaticInfo(eid)
	--XCLOG("OK IN EnemyID2StaticInfo .. eid:" .. eid)
	local s = DataCenterGetUserArchiveObjectString("map_guaiwu&&" .. eid)
	--XCLOG("OK IN EnemyID2StaticInfo .. str:" .. tostring(s))
	if s == "" or s == nil or s == "null" or s=="\n" then
		--XCLOG("OK IN EnemyID2StaticInfo .. USING 2222!!!")
		s = DataCenterGetUserArchiveObjectString("map_guaiwu&&2222") -- 找不到怪物时强制使用2222号怪物
	end
	local tbl = json4lua_decode(s)
	return tbl
end

function AllianceBossID2BossAIRawData(eid)
	--XCLOG("OK IN AllianceBossID2BossAIRawData .. eid:" .. eid)
	local s = DataCenterGetUserArchiveObjectString("bossAI&&" .. eid)
	--XCLOG("OK IN AllianceBossID2BossAIRawData .. str:" .. tostring(s))
	if s == "" or s == nil or s == "null" or s=="\n" then
		--XCLOG("OK IN AllianceBossID2BossAIRawData .. USING 50001!!!")
		s = DataCenterGetUserArchiveObjectString("bossAI&&50001") -- 找不到怪物时强制使用2222号怪物
	end
	local tbl = json4lua_decode(s)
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

function GetCardInstanceID2PetAttriInfo( insID )
	--XCLOG("OK IN GetCardInstanceID2PetAttriInfo .. insID:" .. insID)
	local str = GetDataFromDataCenterByKey("UserArchive&&user_attr&&" .. insID)
	-- local infoTable = json4lua_decode(str)
	return str
end 

-- function CardInstanceID2AttribInfo(insID, friendUID)
-- 	--XCLOG("OK IN CardInstanceID2AttribInfo .. insID:" .. tostring(insID) .. " friendUID:" .. tostring(friendUID))
-- 	local str = DataCenterGetCardBattleAttrib(insID, friendUID)
-- 	local tbl = json4lua_decode(str)
-- 	return tbl
-- end

function CardInstanceID2AttribInfo(insID, friendUID)
    --XCLOG("OK IN CardInstanceID2AttribInfo .. insID:" .. tostring(insID) .. " friendUID:" .. tostring(friendUID))
    local str = DataCenterGetCardBattleAttrib(insID, friendUID)
    local tbl = json4lua_decode(str)
    local tbl2 = GetDataFromDataCenterByKey("UserArchive&&user_attr&&" .. tostring(insID))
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
        
        v = tonumber(tbl2.SPEED);               if v ~= nil then tbl.SPEED = v end
        v = tonumber(tbl2.SPEED_ADD);           if v ~= nil then tbl.SPEED_ADD = v end     
        
        v = tonumber(tbl2.CRITICAL_DMG_ADD);    if v ~= nil then tbl.CRITICAL_DMG_ADD = v end
        v = tonumber(tbl2.CRITICAL_RATE);       if v ~= nil then tbl.CRITICAL_RATE = v end
        
        v = tonumber(tbl2.ABS_DMG);             if v ~= nil then tbl.ABS_DMG = v end
        v = tonumber(tbl2.DMG_REDUCE);          if v ~= nil then tbl.DMG_REDUCE = v end
       
        v = tonumber(tbl2.HIT_POINT);           if v ~= nil then tbl.HIT_POINT = v end
        v = tonumber(tbl2.SIDESTEP);            if v ~= nil then tbl.SIDESTEP = v end

        v = tonumber(tbl2.AG_CRITICAL);         if v ~= nil then tbl.AG_CRITICAL = v end

        tbl.DAMAGE_ADDITION = 0
        v = tonumber(tbl2.DAMAGE_ADDITION);         if v ~= nil then tbl.DAMAGE_ADDITION = v end
        --XCLOG("OK IN CardInstanceID2AttribInfo .. after override str:" .. json4lua_encode(tbl))
    end
    return tbl
end

function PetSkinID2SkinInfo(SkinID)
	--XCLOG("OK IN PetSkinID2SkinInfo00 .. SkinID:" .. tostring(SkinID))
	if SkinID <= 0 then
		--XCLOG("OK IN PetSkinID2SkinInfo .. ERROR SkinID:" .. SkinID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("pet_skin&&" .. SkinID)
	--XCLOG("XIN XIN : "..tostring(str))
	local tbl = json4lua_decode(str)
	return tbl
end

function PetActiveSkillID2BPRuleInfo(SkillID)
	--XCLOG("OK IN PetActiveSkillID2BPRuleInfo .. SkillID:" .. tostring(SkillID))
	if SkillID <= 0 then
		--XCLOG("OK IN PetActiveSkillID2BPRuleInfo .. ERROR SkillID:" .. SkillID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("skill_pet_skill&&" .. SkillID)
	local tbl = json4lua_decode(str)
	return tbl
end

function SkillID2SkillInfo(SkillID)
	--XCLOG("OK IN SkillID2SkillInfo .. SkillID:" .. tostring(SkillID))
	if SkillID <= 0 then
		--XCLOG("OK IN SkillID2SkillInfo .. ERROR SkillID:" .. SkillID)
		return nil
	end
	local str = DataCenterGetUserArchiveObjectString("skill_base&&" .. SkillID)
	local tbl = json4lua_decode(str)

	LoadSkillVoiceEffect(tbl)
	return tbl
end


function FriendUID2AttribInfo(FriendUID)
	--XCLOG("OK IN FriendUID2AttribInfo .. FriendUID:" .. tostring(FriendUID))
	local str1, str2 = DataCenterGetFriendAttribString(FriendUID)
	local tbl1 = json4lua_decode(str1)  -- info for battle
	local tbl2 = json4lua_decode(str2)  -- instance info
	return tbl1, tbl2
end

function HelperID2AttribInfo(HelperID)
	--XCLOG("OK IN HelperID2AttribInfo .. HelperID:" .. tostring(HelperID))
	return GetDataFromDataCenterByKey("map_helper&&" .. tostring(HelperID))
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

function SetupBattleProgressIndicator(curr, total)
	RoundLimitCtrlReset()
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setText(tostring(curr) .."/".. tostring(total))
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
end

function SetupBattleInfo(NeedOurSide)

	--XCLOG("OK IN SetupBattleInfo ... ")
	BattleWinEventSendFlag = false
	BattleTotalNum 		= #RawBattleInfoTable
	
	ClearHatredTable()
	ResetHatredFXViewTable()
	ResetPassiveSkillIndicator()
	RoundReset()
	GameIsOver = false
	BattleCurrentIndex 	= 0
	
	BattleBossWarningSoundID = LoadSoundEffect("audio/battleBg/BossWarning1.mp3")
	
	--XCLOG("OK IN SetupBattleInfo ... 1"..BattleID .. " " ..BattleTotalNum)
	local CurrentBattleStaticInfoJsonString	= DataCenterGetUserArchiveObjectString("map_guanqia&&" .. BattleID)
	if CurrentBattleStaticInfoJsonString == "" or CurrentBattleStaticInfoJsonString == nil or CurrentBattleStaticInfoJsonString == "null" or CurrentBattleStaticInfoJsonString == "\n" then
		CurrentBattleStaticInfoJsonString	= DataCenterGetUserArchiveObjectString("map_guanqia&&2221")
	end
	--XCLOG("OK IN SetupBattleInfo ... aa0 :"..tostring(CurrentBattleStaticInfoJsonString))
	CurrentBattleStaticInfoTable = json4lua_decode(CurrentBattleStaticInfoJsonString)
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
		CurrTeamBlood=json4lua_decode(DataCenterGetCustomData("alliance_battle_my_info")) 
		CurrTeamBlood=CurrTeamBlood.currHp
	end
	--XCLOG("OK IN SetupBattleInfo ... 2"..CurrentBattleStaticInfoJsonString)
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeNormal or CurrentBattleStaticInfoTable.type == kGuanqiaTypeBoss then
		RandomAttackPosibilityFactor = 1.5
		SetupBattleProgressIndicator(1, BattleTotalNum)
	else
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
			RandomAttackPosibilityFactor = 3.0
			SetupBattleProgressIndicator(ElementBattleIndex + 1, "???")
		else
			RandomAttackPosibilityFactor = 1.0
			SetupBattleProgressIndicator(1, BattleTotalNum)
		end
	end
	--XCLOG("OK IN SetupBattleInfo ... 3"..BattleID)
	
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHeros or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
		--XCLOG("OK IN SetupBattleInfo ... ABC1111")
		MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(true)
	else
		--XCLOG("OK IN SetupBattleInfo ... ABC2222")
		MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(false)
	end

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setHide(true)
		MainFrame_BattleFieldFrame_EnemyHPPanel_AllianceBattleTimeCounter_Text:setHide(false)
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setHide(true)
	else
		MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setHide(false)
		MainFrame_BattleFieldFrame_EnemyHPPanel_AllianceBattleTimeCounter_Text:setHide(true)
	end
	
	BPPosibility( CurrentBattleStaticInfoTable.type )
	
	--XCLOG("OK IN SetupBattleInfo ... 2")
	BattleLevelName = CurrentBattleStaticInfoTable.name
	local HuimuID = CurrentBattleStaticInfoTable.HuiMuID
	--XCLOG("OK IN SetupBattleInfo ... aa1 "..tostring(HuimuID))
	if HuimuID == -1 then
		BattleLevelName2 = "新手关"
	else
		local HuimuNameStr = DataCenterGetUserArchiveObjectString("map_huimu&&" .. HuimuID .. "&&name")
		--XCLOG("OK IN SetupBattleInfo ... aa2 "..tostring(HuimuNameStr))
		BattleLevelName2 = json4lua_decode(HuimuNameStr)
	end
	
	--XCLOG("OK IN SetupBattleInfo ... 3")
	
	BattleNormalBackgroundMusic 	= "audio/battleBg/Battle2.mp3"
	BattleBossBackgroundMusic 		= "audio/battleBg/Battle3.mp3"
	
	local battleBgImg = ""
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then		 
		battleBgImg = "png/battle/BattleFieldBg/" .. ElementBattleBg[GetCurrentBattleElement()] 
	else 
		local battleBgImgFN = CurrentBattleStaticInfoTable.bgPic
	
		if battleBgImgFN ~= nil then
			battleBgImg = "png/battle/BattleFieldBg/" .. battleBgImgFN
		else
			battleBgImg = "png/battle/BattleFieldBg/ch1_fire.png"
		end
	end
	
	RivalExtraTeamCheerUpAttribs.AtkPoint = 0
	RivalExtraTeamCheerUpAttribs.DefPoint = 0
	RivalExtraTeamCheerUpAttribs.HealthPoint = 0
	RivalExtraTeamCheerUpAttribs.RecuPoint = 0
	
	thisGroup:RetainDynamicImage(battleBgImg)
	BattleBackgroundImgLayer:setDynamicImage(battleBgImg)
	
	for i = 0, BattleTotalNum - 1 do
		BattleInfo[i]				= {}
		BattleInfo[i].Index 		= i
		local TmpEnemyNum 			= #(RawBattleInfoTable[i+1].monsters)
		--XCLOG("OK IN TmpEnemyNum .. fuck1"..json4lua_encode(RawBattleInfoTable).."   " ..i.."   "..#(RawBattleInfoTable[i+1].monsters) )
		BattleInfo[i].EnemyNum		= TmpEnemyNum
		BattleInfo[i].EnemyInfo		= {}
		for j = 0, 5 do
			if j < TmpEnemyNum then
				local enemyID = (RawBattleInfoTable[i+1].monsters)[j+1].id
				BattleInfo[i].EnemyInfo[j] 		= {}
				BattleInfo[i].EnemyInfo[j].BeingShown			= false
				BattleInfo[i].EnemyInfo[j].RoleView				= nil
				--XCLOG("OK IN SetupBattleInfo .. fuck1" ..enemyID )
				BattleInfo[i].EnemyInfo[j].InfoTable			= EnemyID2StaticInfo(enemyID)
				BattleInfo[i].EnemyInfo[j].RoleName				= BattleInfo[i].EnemyInfo[j].InfoTable.resID
				BattleInfo[i].EnemyInfo[j].RoleAET				= BattleInfo[i].EnemyInfo[j].InfoTable.aetId
				BattleInfo[i].EnemyInfo[j].Name 				= BattleInfo[i].EnemyInfo[j].InfoTable.image .. "enemy" .. tostring(j)
				BattleInfo[i].EnemyInfo[j].DisplayName			= BattleInfo[i].EnemyInfo[j].InfoTable.image
				BattleInfo[i].EnemyInfo[j].MovesRawTable		= BattleInfo[i].EnemyInfo[j].InfoTable.chance
				BattleInfo[i].EnemyInfo[j].MovesPatternLen		= #(BattleInfo[i].EnemyInfo[j].MovesRawTable)
				BattleInfo[i].EnemyInfo[j].MovesWeightTable		= GenerateMovesWeightTable(BattleInfo[i].EnemyInfo[j].MovesRawTable)
					BattleInfo[i].EnemyInfo[j].MovesTable			= CreateMovesTableForObj()
					BattleInfo[i].EnemyInfo[j].CurrentMoveIndex		= 1
					DecideObjNewMoves(BattleInfo[i].EnemyInfo[j], 0)
					DecideObjNewMoves(BattleInfo[i].EnemyInfo[j], 1)
					DecideObjNewMoves(BattleInfo[i].EnemyInfo[j], 2)
					-- --XCLOG("TRACE_BIGSKILL SetupBattleInfo ENEMY"
					-- 	.. " battleIndex:" .. tostring(i)
					-- 	.. " pos:" .. tostring(j)
					-- 	.. " enemyID:" .. tostring(enemyID)
					-- 	.. " name:" .. tostring(BattleInfo[i].EnemyInfo[j].Name)
					-- 	.. " displayName:" .. tostring(BattleInfo[i].EnemyInfo[j].DisplayName)
					-- 	.. " enemyType:" .. tostring(BattleInfo[i].EnemyInfo[j].InfoTable.enemyType)
					-- 	.. " skillId:" .. tostring(BattleInfo[i].EnemyInfo[j].InfoTable.skillId)
					-- 	.. " bigSkillId:" .. tostring(BattleInfo[i].EnemyInfo[j].InfoTable.bigSkillId)
					-- 	.. " chance:" .. tostring(json4lua_encode(BattleInfo[i].EnemyInfo[j].InfoTable.chance))
					-- 	.. " chanceData:" .. tostring(json4lua_encode(BattleInfo[i].EnemyInfo[j].InfoTable.chanceData))
					-- 	.. " movesTable:" .. tostring(json4lua_encode(BattleInfo[i].EnemyInfo[j].MovesTable)))
					
					--XCLOG("OK IN SetupBattleInfo .. EnemyTeam : " .. BattleInfo[i].EnemyInfo[j].DisplayName)
					BattleInfo[i].EnemyInfo[j].Pos 					= j
				if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
					BattleInfo[i].EnemyInfo[j].MaxHP				= BattleInfo[i].EnemyInfo[j].InfoTable.hp
					BattleInfo[i].EnemyInfo[j].HP					= CurrentDefentBlood[i+1]
				else
					BattleInfo[i].EnemyInfo[j].MaxHP				= BattleInfo[i].EnemyInfo[j].InfoTable.hp
					BattleInfo[i].EnemyInfo[j].HP					= BattleInfo[i].EnemyInfo[j].MaxHP
				end
				
				if IsInAllianceBattle() == true and BattleInfo[i].EnemyInfo[j].InfoTable.enemyType == 4 then
					BattleInfo[i].EnemyInfo[j].HP = BattleInfo[i].EnemyInfo[j].HP - GetAllianceBattleBossCurrentHurt()
					SetupAllianceBossTriggerStatus(j, BattleInfo[i].EnemyInfo[j].HP, BattleInfo[i].EnemyInfo[j].MaxHP, 0, AllianceBossID2BossAIRawData(enemyID))

					local rID 		= BattleInfo[i].EnemyInfo[j].RoleName
					local earKey 	= GetEARTableKeyBySkillCategory(rID, 1)
					
					BattleInfo[i].EnemyInfo[j].AET = {}
					BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&attack")

					--XCLOG("BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]: earKey:" .. tostring(earKey))
					--XCLOG("BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]: content:" .. tostring(json4lua_encode(BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack])))

					
					BattleInfo[i].EnemyInfo[j].AET[kActionIDBurstAttack] 	= {}
					
					BattleInfo[i].EnemyInfo[j].AllianceBossSkillAET = {}
					local num = 5
					local channelId = getChannel()
					if IsYN1PlatformChannel() then
						num = 10
					end
					
					for skillCategory = 1, num do
						--XCLOG("skillCategory....." .. skillCategory)
						--XCLOG("rID....." .. rID)
						earKey = GetEARTableKeyBySkillCategory(rID, skillCategory)
						--XCLOG("OK IN SetupBattleInfo .. IsInAllianceBattle ... earKey:" .. tostring(earKey))
						BattleInfo[i].EnemyInfo[j].AllianceBossSkillAET[skillCategory] = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&burstattack")
					end
					BattleInfo[i].EnemyInfo[j].BP 		= 0
				elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss and BattleInfo[i].EnemyInfo[j].InfoTable.enemyType > 60 then
                    local rID       = BattleInfo[i].EnemyInfo[j].RoleName
                    local earKey    = rID .. "_boss" .. tostring(BattleInfo[i].EnemyInfo[j].InfoTable.enemyType - 60)
                    BattleInfo[i].EnemyInfo[j].AET = {}
                    BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]         = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&attack")
                    BattleInfo[i].EnemyInfo[j].AET[kActionIDBurstAttack]    = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&burstattack")
				else
					BattleInfo[i].EnemyInfo[j].AET					= {}
					if BattleInfo[i].EnemyInfo[j].RoleAET ~= nil then
						BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[i].EnemyInfo[j].RoleAET .. "&&attack")
						BattleInfo[i].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[i].EnemyInfo[j].RoleAET .. "&&burstattack")
					else
						BattleInfo[i].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[i].EnemyInfo[j].RoleName .. "&&attack")
						BattleInfo[i].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[i].EnemyInfo[j].RoleName .. "&&burstattack")
					end
				end

				BattleInfo[i].EnemyInfo[j].Element 				= BattleInfo[i].EnemyInfo[j].InfoTable.elementAttr
				BattleInfo[i].EnemyInfo[j].starLevel 			= BattleInfo[i].EnemyInfo[j].InfoTable.starLevel

				BattleInfo[i].EnemyInfo[j].DropCard				= (RawBattleInfoTable[i+1].monsters)[j+1].card
				BattleInfo[i].EnemyInfo[j].DropItem				= (RawBattleInfoTable[i+1].monsters)[j+1].item
				BattleInfo[i].EnemyInfo[j].CriticalRate 		= BattleInfo[i].EnemyInfo[j].InfoTable.critRate * 10
				BattleInfo[i].EnemyInfo[j].CriticalDmg			= BattleInfo[i].EnemyInfo[j].InfoTable.critAddtion / 100 + 1.5
				BattleInfo[i].EnemyInfo[j].Hatred				= 0
				local tPro = tonumber(BattleInfo[i].EnemyInfo[j].InfoTable.Pro)
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				BattleInfo[i].EnemyInfo[j].Profession			= tPro
				
				BattleInfo[i].EnemyInfo[j].RecuPoint	= BattleInfo[i].EnemyInfo[j].InfoTable.resume
				BattleInfo[i].EnemyInfo[j].RecuPointAdd = 1.0
				BattleInfo[i].EnemyInfo[j].RecuPointExtra = 0
				
				BattleInfo[i].EnemyInfo[j].HitRate		= BattleInfo[i].EnemyInfo[j].InfoTable.hitPoint / 1000
				BattleInfo[i].EnemyInfo[j].SideStepRate	= BattleInfo[i].EnemyInfo[j].InfoTable.sideStep / 1000
				BattleInfo[i].EnemyInfo[j].AntiCritical	= BattleInfo[i].EnemyInfo[j].InfoTable.agCritical * 10
				BattleInfo[i].EnemyInfo[j].AbsDamage	= BattleInfo[i].EnemyInfo[j].InfoTable.absDamage
				BattleInfo[i].EnemyInfo[j].DmgReduce	= BattleInfo[i].EnemyInfo[j].InfoTable.dmgReduce / 100
				if BattleInfo[i].EnemyInfo[j].InfoTable.dmgAdd == nil then
					BattleInfo[i].EnemyInfo[j].InfoTable.dmgAdd = 0
				end
				BattleInfo[i].EnemyInfo[j].DmgAdd		= BattleInfo[i].EnemyInfo[j].InfoTable.dmgAdd / 100
				BattleInfo[i].EnemyInfo[j].ResistRate   = BattleInfo[i].EnemyInfo[j].InfoTable.resistRate
				BattleInfo[i].EnemyInfo[j].Speed 		= BattleInfo[i].EnemyInfo[j].InfoTable.speed
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].HitRate:" .. BattleInfo[i].EnemyInfo[j].HitRate)
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].SideStepRate:" .. BattleInfo[i].EnemyInfo[j].SideStepRate)
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].AntiCritical:" .. BattleInfo[i].EnemyInfo[j].AntiCritical)
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].AbsDamage:" .. BattleInfo[i].EnemyInfo[j].AbsDamage)
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].DmgReduce:" .. BattleInfo[i].EnemyInfo[j].DmgReduce)
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].DmgAdd:" .. BattleInfo[i].EnemyInfo[j].DmgAdd)
				
				--XCLOG("OK IN SetupBattleInfo .. fuck2")
				BattleInfo[i].EnemyInfo[j].SkillInfo			= SkillID2SkillInfo(BattleInfo[i].EnemyInfo[j].InfoTable.skillId)
				BattleInfo[i].EnemyInfo[j].BatterNum			= #(BattleInfo[i].EnemyInfo[j].SkillInfo.batterWeight)
				--XCLOG("OK IN SetupBattleInfo .. fuck3")
				--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].BatterNum:" .. BattleInfo[i].EnemyInfo[j].BatterNum)

				if IsInAllianceBattle() == true and BattleInfo[i].EnemyInfo[j].InfoTable.enemyType == 4 then
					AllianceBossLoadBigSkillInfo()
				else
					--XCLOG("OK IN BattleInfo[i].EnemyInfo[j].RoleName " .. tostring(BattleInfo[i].EnemyInfo[j].RoleName))
					BattleInfo[i].EnemyInfo[j].BigSkillInfo			= SkillID2SkillInfo(BattleInfo[i].EnemyInfo[j].InfoTable.bigSkillId)
					BattleInfo[i].EnemyInfo[j].BigBatterNum			= 0
					if BattleInfo[i].EnemyInfo[j].BigSkillInfo ~= nil then
						BattleInfo[i].EnemyInfo[j].BigBatterNum		= #(BattleInfo[i].EnemyInfo[j].BigSkillInfo.batterWeight)
					end
					--XCLOG("OK IN SetupBattleInfo .. BattleInfo[i].EnemyInfo[j].BigBatterNum:" .. BattleInfo[i].EnemyInfo[j].BigBatterNum)
				end
			else
				BattleInfo[i].EnemyInfo[j]		= nil
			end
		end
	end
	
	if NeedOurSide == nil or NeedOurSide == true then
		local currentTeamRawJsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
		local WholeTable			= json4lua_decode(currentTeamRawJsonStr)
		--XCLOG("OK IN SetupBattleInfo .. currentTeamRawJsonStr:" .. tostring(currentTeamRawJsonStr))
		--XCLOG("OK IN SetupBattleInfo .. CurrentTeamID:" .. CurrentTeamID)
		local CurrentTeamInfoTable 	= WholeTable.data[CurrentTeamID + 1]
		OurTeamMemberNum = #(CurrentTeamInfoTable)
		
		CalculateExtraTeamCheerUpAttrib()
		ExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttrib()
		-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
		
		local AllianceExtraAttrib = nil
		InitAllianceSkillData()
		GetExtraGuangHuanAttrib(CurrentTeamInfoTable)
		for i = 0, 4 do
			local CardInstanceID		= CurrentTeamInfoTable[i+1]
			if CardInstanceID ~= 0 then
				OurTeam[i] = {}
				OurTeam[i].BeingShown	= false
				OurTeam[i].RoleView		= nil
				
				OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
				OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
				
				 AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
				 --XCLOG("OK SHOW AllianceExtraAttrib ".. json4lua_encode(AllianceExtraAttrib))
				-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
				
				local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
				OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
				OurTeam[i].PortraitRoleName = OurTeam[i].BaseInfo.resID	-- resID 负责静态插画
				OurTeam[i].RoleName		= OurTeam[i].BaseInfo.resID2	-- resID2 负责动作资源
				OurTeam[i].RoleAET		= OurTeam[i].BaseInfo.aetId
				OurTeam[i].starLevel 	= OurTeam[i].BaseInfo.starLevel
				--XCLOG("OK SHOW OurTeam[i].starLevel "..OurTeam[i].starLevel)
				--XCLOG("OurTeam[i].RoleAET ~= nil" .. tostring(OurTeam[i].RoleAET) .. "   " .. tostring(OurTeam[i].BaseInfo.resID2))
				OurTeam[i].AET			= {}
				if OurTeam[i].RoleAET ~= nil then
					--XCLOG("OurTeam[i].RoleAET ~= nil")
					OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&attack")
					OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&burstattack")
				else
					OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
					OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
				end
				if OurTeam[i].AET[kActionIDAttack] == nil then
					--XCLOG("OurTeam[i].RoleAET " .. tostring(OurTeam[i].RoleAET) .. "\n" .. json4lua_encode(OurTeam[i].AET))
				end
				OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
				OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
				--XCLOG("OK IN SetupBattleInfo .. OurTeam : " .. OurTeam[i].DisplayName)
				OurTeam[i].Pos			= i
				OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
				OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
				OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
				OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)
				

				local tPro = OurTeam[i].BaseInfo.HeroType
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				OurTeam[i].Profession 	= tPro
				
				OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
				OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
				OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
				--XCLOG("OK IN SetupBattleInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
				if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
					OurTeam[i].HP			= OurTeam[i].MaxHP * CurrTeamBlood[i+1]
				else
					OurTeam[i].HP			= OurTeam[i].MaxHP 
				end
				
				OurTeam[i].MaxBP		= OurTeam[i].BaseInfo.moraleMax
				--XCLOG("OK IN OurTeam[i].MaxBP " .. i .. OurTeam[i].MaxBP)
				if OurTeam[i].MaxBP == 999 then
					OurTeam[i].BP		= 999
				else
					OurTeam[i].BP		= 0
				end
				OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
				OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
				--XCLOG("OurTeam[i].CriticalRate..." .. OurTeam[i].CriticalRate)
				OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
				
				OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
				OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
				OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
				OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
				OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
				--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION " .. i .. " ... " .. tostring(OurTeam[i].Attrib.DAMAGE_ADDITION))
				OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
				OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].HitRate:" .. OurTeam[i].HitRate)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].SideStepRate:" .. OurTeam[i].SideStepRate)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].AntiCritical:" .. OurTeam[i].AntiCritical)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].AbsDamage:" .. OurTeam[i].AbsDamage)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].DmgReduce:" .. OurTeam[i].DmgReduce)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].DmgAdd:" .. OurTeam[i].DmgAdd)
				
				--XCLOG("OK IN SetupBattleInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
				OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
				OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)
				--XCLOG("OK IN OurTeam[i].RoleName " .. tostring(OurTeam[i].RoleName))
				OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].InstanceInfo.bigSkillId)
				OurTeam[i].BigBatterNum	= 0
				OurTeam[i].BigSkillTargetNum = 1
				if OurTeam[i].BigSkillInfo ~= nil then
					OurTeam[i].BigBatterNum = #(OurTeam[i].BigSkillInfo.batterWeight)
					OurTeam[i].BigSkillTargetNum = OurTeam[i].BigSkillInfo.targetNum
				else
					--XCLOG("OK SHOW OurTeam[i].InstanceInfo.bigSkillId " .. json4lua_encode(OurTeam[i].InstanceInfo) .. "    " .. tostring(i))
				end
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BatterNum:" .. OurTeam[i].BatterNum)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BigBatterNum:" .. OurTeam[i].BigBatterNum)
				SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
				OurTeam[i].IsBeast = false
			else
				OurTeam[i] = nil
			end
		end
		
		if FriendUID ~= "" and FriendUID ~= "0" then
			local tmpFriendAttrib, tmpFriendInstanceInfo = FriendUID2AttribInfo(FriendUID)
			if tmpFriendAttrib == nil or tmpFriendInstanceInfo == nil then
				OurTeam[5] = nil
			else
				OurTeam[5] = {}
				OurTeam[5].BeingShown	= false
				OurTeam[5].RoleView		= nil
				OurTeam[5].Attrib		= tmpFriendAttrib
				OurTeam[5].InstanceInfo = tmpFriendInstanceInfo
				
				InitFriendAllianceSkillData()
				local friendAllianceExtraAttrib = GetFriendExtraAllianceSkillAttrib(OurTeam[5].InstanceInfo.Id, tmpFriendAttrib)
				MergeBattleAttrib(OurTeam[5].Attrib, friendAllianceExtraAttrib)
				
				local CardBaseID 		= OurTeam[5].Attrib.BASE_ID
				OurTeam[5].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
				OurTeam[5].PortraitRoleName = OurTeam[5].BaseInfo.resID
				OurTeam[5].RoleName		= OurTeam[5].BaseInfo.resID2
				OurTeam[5].RoleAET 		= OurTeam[5].BaseInfo.aetId
				OurTeam[5].starLevel 	= OurTeam[5].BaseInfo.starLevel
				OurTeam[5].AET			= {}		
				if OurTeam[5].RoleAET ~= nil then
					--XCLOG("OurTeam[5].RoleAET ~= nil")
					OurTeam[5].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleAET .. "&&attack")
					OurTeam[5].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleAET .. "&&burstattack")
				else
					OurTeam[5].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleName .. "&&attack")
					OurTeam[5].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleName .. "&&burstattack")
				end			
				OurTeam[5].Name			= OurTeam[5].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(5)
				OurTeam[5].DisplayName	= OurTeam[5].BaseInfo.name
				--XCLOG("OK IN SetupBattleInfo .. OurTeam : " .. OurTeam[5].DisplayName)
				OurTeam[5].Pos			= 5
				OurTeam[5].RecuPoint	= OurTeam[5].Attrib.RECU_POINT
				OurTeam[5].RecuPointAdd = OurTeam[5].Attrib.RECU_ADD
				OurTeam[5].RecuPointExtra = 0				
				
				OurTeam[5].Hatred		= DecideHatredPoint(OurTeam[5])
				local tPro = OurTeam[5].BaseInfo.HeroType
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				OurTeam[5].Profession 	= tPro
				
				OurTeam[5].MagicSuite	= OurTeam[5].Attrib.MAGIC_SUITE
				OurTeam[5].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[5].MagicSuite)
				OurTeam[5].MaxHP		= math.ceil(OurTeam[5].Attrib.HEALTH_POINT * OurTeam[5].Attrib.HP_ADD)
				OurTeam[5].HP			= OurTeam[5].MaxHP
				OurTeam[5].MaxBP		= OurTeam[5].BaseInfo.moraleMax
				if OurTeam[5].MaxBP == 999 then
					OurTeam[5].BP		= 999
				else
					OurTeam[5].BP		= 0
				end
				OurTeam[5].Element		= OurTeam[5].BaseInfo.elementAttr
				OurTeam[5].CriticalRate = OurTeam[5].Attrib.CRITICAL_RATE * 10000
				OurTeam[5].CriticalDmg	= OurTeam[5].Attrib.CRITICAL_DMG_ADD
				
				OurTeam[5].HitRate		= OurTeam[5].Attrib.HIT_POINT
				OurTeam[5].SideStepRate	= OurTeam[5].Attrib.SIDESTEP
				OurTeam[5].AntiCritical	= OurTeam[5].Attrib.AG_CRITICAL * 10000
				OurTeam[5].AbsDamage	= OurTeam[5].Attrib.ABS_DMG
				OurTeam[5].DmgReduce	= OurTeam[5].Attrib.DMG_REDUCE
				if OurTeam[5].Attrib.DAMAGE_ADDITION == nil then
					OurTeam[5].Attrib.DAMAGE_ADDITION = 0
				end
				--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION 5  .... " .. tostring(OurTeam[5].Attrib.DAMAGE_ADDITION))
				OurTeam[5].DmgAdd		= OurTeam[5].Attrib.DAMAGE_ADDITION
				OurTeam[5].Speed		= OurTeam[5].Attrib.SPEED * OurTeam[5].Attrib.SPEED_ADD
				
				OurTeam[5].SkillInfo	= SkillID2SkillInfo(OurTeam[5].BaseInfo.skillId)
				OurTeam[5].BatterNum	= #(OurTeam[5].SkillInfo.batterWeight)
				OurTeam[5].BigSkillInfo	= SkillID2SkillInfo(OurTeam[5].InstanceInfo.bigSkillId)
				OurTeam[5].BigBatterNum	= 0
				OurTeam[5].BigSkillTargetNum = 1
				if OurTeam[5].BigSkillInfo ~= nil then
					OurTeam[5].BigBatterNum = #(OurTeam[5].BigSkillInfo.batterWeight)
					OurTeam[5].BigSkillTargetNum = OurTeam[5].BigSkillInfo.targetNum
				end
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].BatterNum:" .. OurTeam[5].BatterNum)
				--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].BigBatterNum:" .. OurTeam[5].BigBatterNum)
				SetHatredTable(kSideOurSide, 5, OurTeam[5].Hatred)
				OurTeam[5].IsBeast = false
			end
		else
			if LevelHelperID ~= "0" and LevelHelperID ~= "" and LevelHelperID ~= "-1" and LevelHelperID ~= -1 then
				local at = HelperID2AttribInfo(LevelHelperID)
				if at == nil then
					OurTeam[5] = nil
				else
					OurTeam[5] = {}
					OurTeam[5].BeingShown	= false
					OurTeam[5].RoleView		= nil
					OurTeam[5].Attrib		= at
					OurTeam[5].InstanceInfo = nil
				
					local CardBaseID 		= OurTeam[5].Attrib.BASE_ID
					OurTeam[5].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
					OurTeam[5].PortraitRoleName = OurTeam[5].BaseInfo.resID
					OurTeam[5].RoleName		= OurTeam[5].BaseInfo.resID2
					OurTeam[5].RoleAET		= OurTeam[5].BaseInfo.aetId
					OurTeam[5].AET			= {}		
					if OurTeam[5].RoleAET ~= nil then
						--XCLOG("OurTeam[5].RoleAET ~= nil")
						OurTeam[5].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleAET .. "&&attack")
						OurTeam[5].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleAET .. "&&burstattack")
					else
						OurTeam[5].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleName .. "&&attack")
						OurTeam[5].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[5].RoleName .. "&&burstattack")
					end					
					OurTeam[5].Name			= OurTeam[5].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(5)
					OurTeam[5].DisplayName	= OurTeam[5].BaseInfo.name
					--XCLOG("OK IN SetupBattleInfo .. OurTeam : " .. OurTeam[5].DisplayName)
					OurTeam[5].Pos			= 5
					OurTeam[5].RecuPoint	= OurTeam[5].Attrib.RECU_POINT
					OurTeam[5].RecuPointAdd = OurTeam[5].Attrib.RECU_ADD
					OurTeam[5].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
					OurTeam[5].Hatred		= DecideHatredPoint(OurTeam[5])
					local tPro = OurTeam[5].BaseInfo.HeroType
					if tPro == nil or tPro < 1 or tPro > 5 then
						tPro = 1
					end
					OurTeam[5].Profession 	= tPro
					OurTeam[5].MagicSuite	= ""
					OurTeam[5].MagicSuiteFX = nil
					OurTeam[5].MaxHP		= math.ceil(OurTeam[5].Attrib.HEALTH_POINT * OurTeam[5].Attrib.HP_ADD)
					OurTeam[5].HP			= OurTeam[5].MaxHP
					OurTeam[5].MaxBP		= OurTeam[5].BaseInfo.moraleMax
					if OurTeam[5].MaxBP == 999 then
						OurTeam[5].BP		= 999
					else
						OurTeam[5].BP		= 0
					end
					OurTeam[5].Element		= OurTeam[5].BaseInfo.elementAttr
					OurTeam[5].CriticalRate = OurTeam[5].Attrib.CRITICAL_RATE * 10000
					OurTeam[5].CriticalDmg	= OurTeam[5].Attrib.CRITICAL_DMG_ADD + 1.5
				
					OurTeam[5].HitRate		= OurTeam[5].Attrib.HIT_POINT
					OurTeam[5].SideStepRate	= OurTeam[5].Attrib.SIDESTEP
					OurTeam[5].AntiCritical	= OurTeam[5].Attrib.AG_CRITICAL * 10000
					OurTeam[5].AbsDamage	= OurTeam[5].Attrib.ABS_DMG
					OurTeam[5].DmgReduce	= OurTeam[5].Attrib.DMG_REDUCE
					if OurTeam[5].Attrib.DAMAGE_ADDITION == nil then
						OurTeam[5].Attrib.DAMAGE_ADDITION = 0
					end
					OurTeam[5].DmgAdd		= OurTeam[5].Attrib.DAMAGE_ADDITION
					OurTeam[5].Speed		= OurTeam[5].Attrib.SPEED * OurTeam[5].Attrib.SPEED_ADD
				
					OurTeam[5].SkillInfo	= SkillID2SkillInfo(OurTeam[5].BaseInfo.skillId)
					OurTeam[5].BatterNum	= #(OurTeam[5].SkillInfo.batterWeight)
					OurTeam[5].BigSkillInfo	= SkillID2SkillInfo(OurTeam[5].BaseInfo.bigSkillId)
					OurTeam[5].BigBatterNum	= 0
					OurTeam[5].BigSkillTargetNum = 1
					if OurTeam[5].BigSkillInfo ~= nil then
						OurTeam[5].BigBatterNum = #(OurTeam[5].BigSkillInfo.batterWeight)
						OurTeam[5].BigSkillTargetNum = OurTeam[5].BigSkillInfo.targetNum
					end
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].BatterNum:" .. OurTeam[5].BatterNum)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].BigBatterNum:" .. OurTeam[5].BigBatterNum)
					SetHatredTable(kSideOurSide, 5, OurTeam[5].Hatred)
				end
			else
				--XCLOG("ok in SetupBattleInfo  setup beast attrib info ...")
				local i 					= 5
				local CardInstanceID		= 111
				local tstr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. CardInstanceID)
				if tstr == nil then
					OurTeam[i] = nil
				else
					OurTeam[i] = {}
					OurTeam[i].BeingShown	= false
					OurTeam[i].RoleView		= nil
					
					OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
					OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
					
					-- AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
					-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
					
					local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
					--XCLOG("ok in SetupBattleInfo  setup beast attrib info ...CardBaseID:" .. tostring(CardBaseID))
					OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
					--XCLOG("ok in SetupBattleInfo  setup beast attrib info oooooo " .. tostring(GetDataFromDataCenterByKey("ear_table&&chijings1")))
					OurTeam[i].SkinInfo			= PetSkinID2SkinInfo(OurTeam[i].InstanceInfo.data.skinId)
					OurTeam[i].PortraitRoleName = OurTeam[i].SkinInfo.resID2	-- resID 负责静态插画
					OurTeam[i].RoleName			= OurTeam[i].SkinInfo.resID2	-- resID2 负责动作资源

					OurTeam[i].AET			= {}
					OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
					OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
					
					local rID 		= OurTeam[i].RoleName
					local earKey 	= GetPetEARTableKeyBySkillCategory(rID, 1)
					--XCLOG("earKey earKey :"..tostring(earKey))
					OurTeam[i].AET = {}
					OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&attack")
					OurTeam[i].AET[kActionIDBurstAttack] 	= {}
					
					OurTeam[i].AlliancePetSkillAET = {}
					local num = 5
					local channelId = getChannel()
					if IsYN1PlatformChannel() then
						num = 10
					end
					for skillCategory = 1, num do
						earKey = GetPetEARTableKeyBySkillCategory(rID, skillCategory)
						--XCLOG("OK IN SetupBattleInfo .. IsInAllianceBattle ... pet earKey:" .. tostring(earKey))
						OurTeam[i].AlliancePetSkillAET[skillCategory] = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&burstattack")
					end

					OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
					OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
					--XCLOG("OK IN SetupBattleInfo .. OurTeam : " .. OurTeam[i].DisplayName)
					OurTeam[i].Pos			= i
					OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
					OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
					OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
					OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)
					
					local tPro = OurTeam[i].BaseInfo.HeroType
					if tPro == nil or tPro < 1 or tPro > 5 then
						tPro = 1
					end
					OurTeam[i].Profession 	= tPro
					
					OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
					OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
					OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
					--XCLOG("OK IN SetupBattleInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
					OurTeam[i].HP			= OurTeam[i].MaxHP
					
					OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
					OurTeam[i].starLevel 	= OurTeam[i].BaseInfo.starLevel
					OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
					OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
					
					OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
					OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
					OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
					OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
					OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
					OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
					OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].HitRate:" .. OurTeam[i].HitRate)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].SideStepRate:" .. OurTeam[i].SideStepRate)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].AntiCritical:" .. OurTeam[i].AntiCritical)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].AbsDamage:" .. OurTeam[i].AbsDamage)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].DmgReduce:" .. OurTeam[i].DmgReduce)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].DmgAdd:" .. tostring(OurTeam[i].DmgAdd))
					
					--XCLOG("OK IN SetupBattleInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
					OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
					OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)

					OurTeam[i].BigSkillId 	= OurTeam[i].InstanceInfo.bigSkillId
					OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].BigSkillId)
					OurTeam[i].BPRule 		= PetActiveSkillID2BPRuleInfo(OurTeam[i].BigSkillId)
					OurTeam[i].MaxBurstAttackNum = OurTeam[i].BPRule.shifangnumber
					OurTeam[i].CurrentBurstAttackNum = 0
					OurTeam[i].MaxBP		= OurTeam[i].BPRule.moraleMax
					OurTeam[i].BPStep 		= OurTeam[i].BPRule.addmorale
					OurTeam[i].BP			= OurTeam[i].BPRule.moraleInit

					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].bigSkillId:" .. OurTeam[i].BigSkillId)
					OurTeam[i].BigBatterNum			= 0
					OurTeam[i].BigSkillTargetNum 	= 0
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BatterNum:" .. OurTeam[i].BatterNum)
					--XCLOG("OK IN SetupBattleInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BigBatterNum:" .. OurTeam[i].BigBatterNum)
					SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
					OurTeam[i].IsBeast = true

					SetupPassiveSkillInfo()
					IS_ADD_PET_ATTR_CHECK = true
				end
			end
		end
	end
	GetBattleAttrByServer()
end


magicst={[0]="zhuangbeilv", "zhuangbeilang", "zhuangbeizi", "zhuangbeichengjf", "zhuangbeichengsb"}
function SetupOurTeam()
	for i = 0, 5 do
		local pos = i
		local obj = OurTeam[pos]
		--XCLOG(tostring(json4lua_encode(obj)))
		if obj ~= nil then
			
			obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
			obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, false)
			obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
			obj.RoleView.Pos 	= pos
			obj.BeingShown		= true
			obj.BuffIconView	= CreateOnRoleBuffImageView(obj.RoleView, kSideOurSide)
			obj.AbnormalIconView = CreateOnRoleAbnormalIconView(obj.RoleView, kSideOurSide)
			obj.BaseView:setNeedUpdateZbyUserData(true)
			obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
			RoleStandOnPoint(obj, kSideOurSide, pos)
			ShowRoleAction(obj.RoleView, kActionIDStandBy)
			PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
			for fromPos = 0, 5 do
				AddDamageParticleFXView(kSideOurSide, pos, fromPos, 0, obj.RoleView.FootPosY / 2)
			end
			obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideOurSide, pos, 0, 0)
			if IsRunningOnLowPerformanceDevice == false and obj.MagicSuiteFX ~= nil then
				TurnOnMagicSuiteParticleFX(kSideOurSide, pos, obj.MagicSuiteFX)
			end
			obj.HatredFXView = AddHatredParticleFXView(kSideOurSide, pos, 0, 0)
			BPballSetupElement(pos, obj.Element)
			
			if obj.starLevel ~= nil then
				local qipaoFxName = nil
			 	if obj.starLevel > GetGlobalSettingsValueByKey("CardAwakenRequireCardStarLevel") then
					if obj.InstanceInfo ~= nil and obj.InstanceInfo.awake ~= nil and obj.InstanceInfo.awake.awake ~= nil then
						local currentLevel = 1
						local currentCount = 0
						for k,v in pairs(obj.InstanceInfo.awake.awake) do
							currentLevel = tonumber(k) 
							currentCount = v
						end
						if math.floor(currentLevel/3) > 0 then
							qipaoFxName = OurTeamQiPaoFx[math.floor(currentLevel/3)]
						end
					end
				end
				if obj.starLevel > 5 and qipaoFxName == nil then
					qipaoFxName = "qipaoYX"
				end
				if qipaoFxName ~= nil then
					obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView = AddFeiShengSuiteParticleFX(kSideOurSide, pos, 0, 0)
					TurnOnFeiShengSuiteParticleFX(kSideOurSide, pos, qipaoFxName)
				end
			end
			
		end
		AddTotalDamageParticleFXView(kSideOurSide, pos)
		
	end
	UpdateHatredTable(kSideOurSide)
	UpdateHatredParticleFX(kSideOurSide)
end

function SetupEnemyTeam()
	if BattleInfo[BattleCurrentIndex] ~= nil then
		TargetSelectBtn[5]:setHide(true)
		for i = 0, 5 do
			local pos = i
			local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
			if obj ~= nil then
				obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
				obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, true)
				obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
				obj.RoleView.Pos 	= pos
				obj.BeingShown		= true
				obj.BuffIconView	= CreateOnRoleBuffImageView(obj.RoleView, kSideEnemySide)
				obj.AbnormalIconView = CreateOnRoleAbnormalIconView(obj.RoleView, kSideEnemySide)
				obj.BaseView:setNeedUpdateZbyUserData(true)
				obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
				RoleStandOnPoint(obj, kSideEnemySide, pos)
				ShowRoleAction(obj.RoleView, kActionIDStandBy)
				PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
				for fromPos = 0, 5 do
					AddDamageParticleFXView(kSideEnemySide, pos, fromPos, 0, obj.RoleView.FootPosY / 2)
				end
				TargetSelectBtn[i]:setHide(false)
				obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideEnemySide, pos, 0, 0)
				if IsRunningOnLowPerformanceDevice == false and obj.MagicSuiteFX ~= nil then
					TurnOnMagicSuiteParticleFX(kSideEnemySide, pos, obj.MagicSuiteFX)
				end
				if obj.InfoTable.enemyType == 3 or obj.InfoTable.enemyType == 2 then
					obj.BurstAttackIndicator = AddEnemyBurstAttackIndicatorParticleFXView(kSideEnemySide, pos, 0, 0)
					ToggleEnemyBurstAttackIndicator(obj, obj.MovesTable[1])
				end
				if obj.InfoTable.enemyType == 4 and IsInAllianceBattle() == true then
					obj.RoleView.MainView:setRenderScaleAnchor(ANCHOR_BOTTOM)
					obj.RoleView.MainView:setRenderScale(1.3)
				end
				SetupEnemySideProfessionSlots(obj)
				SetEnemyProfessionSlotHP(pos, obj.HP, obj.MaxHP)
				ShowEnemyProfessionSlot(pos)
				
				
				if obj.InfoTable.starLevel ~= nil then
					local qipaoFxName = nil
				 	if obj.InfoTable.starLevel > GetGlobalSettingsValueByKey("CardAwakenRequireCardStarLevel") then
						if obj.InstanceInfo ~= nil and obj.InstanceInfo.awake ~= nil and obj.InstanceInfo.awake.awake ~= nil then
							local currentLevel = 1
							local currentCount = 0
							for k,v in pairs(obj.InstanceInfo.awake.awake) do
								currentLevel = tonumber(k) 
								currentCount = v
							end
							if math.floor(currentLevel/3) > 0 then
								qipaoFxName = EnemyTeamQiPaoFx[math.floor(currentLevel/3)]
							end
						end
					end
					if obj.InfoTable.starLevel > 5 and qipaoFxName == nil then
						qipaoFxName = "qipaoZX"
					end
					if qipaoFxName ~= nil then
						obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView = AddFeiShengSuiteParticleFX(kSideEnemySide, pos, 0, 0)
						TurnOnFeiShengSuiteParticleFX(kSideEnemySide, pos, qipaoFxName)
					end
				end
			else
				TargetSelectBtn[i]:setHide(true)
			end
			AddTotalDamageParticleFXView(kSideEnemySide, pos)
			
		end
	end
end

-- *************************************************
-- Top Panel Functions
-- *************************************************
TPCoinCollectionView 	= nil
TPCoinValue				= nil
TPKarmaCollectionView 	= nil
TPKarmaValue			= nil
TPSoulCollectionView	= nil
TPSoulValue				= nil
TPBattleMenuButton		= nil
TPStarCollectionView 	= nil
TPStarValue				= nil

TPResourceEncryptNum 	= 0

function TopPanelInitialization()
	TPCoinCollectionView 	= MainFrame_BattleFieldFrame_TopPanel_CoinCollection
	TPCoinValue				= MainFrame_BattleFieldFrame_TopPanel_CoinCollection_Value
	TPKarmaCollectionView 	= MainFrame_BattleFieldFrame_TopPanel_KarmaCollection
	TPKarmaValue			= MainFrame_BattleFieldFrame_TopPanel_KarmaCollection_Value
	TPSoulCollectionView	= MainFrame_BattleFieldFrame_TopPanel_SoulCollection
	TPSoulValue				= MainFrame_BattleFieldFrame_TopPanel_SoulCollection_Value
	TPStarCollectionView 	= MainFrame_BattleFieldFrame_TopPanel_StarCollection
	TPStarValue				= MainFrame_BattleFieldFrame_TopPanel_StarCollection_Value
	
	
	TPBattleMenuButton		= MainFrame_BattleFieldFrame_BattleMenu 
	TopPanelReset()
	
	TPCoinCollectionView:setRenderScaleAnchor(ANCHOR_CENTER)
	TPKarmaCollectionView:setRenderScaleAnchor(ANCHOR_CENTER)
	TPSoulCollectionView:setRenderScaleAnchor(ANCHOR_CENTER)
end

function TopPanelReset()
    TPBattleMenuButton:setHide(false)
	SetCoinCollectionCounter(0)
	SetKarmaCollectionCounter(0)
	SetSoulCollectionCounter(0)
	SetStarCollectionCounter(0)
end

function SetupTopPanel(needResetValue)
	TPResourceEncryptNum = randNum(500) + 1
	if needResetValue == true then
		SetCoinCollectionCounter(0)
		SetKarmaCollectionCounter(0)
	end
	if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		if needResetValue == true then
			SetStarCollectionCounter(0)
		end
		TPStarCollectionView:setHide(false)
		TPSoulCollectionView:setHide(true)
	else
		if needResetValue == true then
			SetSoulCollectionCounter(0)
		end
		TPSoulCollectionView:setHide(false)
		TPStarCollectionView:setHide(true)
	end 
	
	BattleResourceTable.Card = nil
	BattleResourceTable.Card = {}
	BattleResourceTable.CardNum = 1
	
	BattleResourceTable.Item = nil
	BattleResourceTable.Item = {}
	BattleResourceTable.ItemNum = 1
	
	BattleConsumeTable = nil
	BattleConsumeTable = {}
	BattleConsumeTable.Coin = 0
	BattleConsumeTable.Item = {}
	BattleConsumeTable.ItemNum = 0
end
 

function ConsumeCoin(value)
	BattleConsumeTable.Coin = BattleConsumeTable.Coin + 1
end

function ConsumeItem(ItemID, num)
	--XCLOG("OK IN ConsumeItem  .. ItemID:" .. ItemID .. " NUM:" .. num)
	local targetIndex = 0
	for i = 1, BattleConsumeTable.ItemNum do
		if BattleConsumeTable.Item[i] ~= nil and BattleConsumeTable.Item[i].ID == ItemID then
			targetIndex = i
			break
		end
	end
	--XCLOG("OK IN ConsumeItem  .. targetIndex:" .. targetIndex)
	if targetIndex == 0 then
		--XCLOG("OK IN ConsumeItem  .. targetIndex:0   BattleConsumeTable.ItemNum:" .. BattleConsumeTable.ItemNum)
		BattleConsumeTable.ItemNum = BattleConsumeTable.ItemNum + 1
		BattleConsumeTable.Item[BattleConsumeTable.ItemNum] = {}
		BattleConsumeTable.Item[BattleConsumeTable.ItemNum].ID = ItemID
		BattleConsumeTable.Item[BattleConsumeTable.ItemNum].Num = 1
	else
		BattleConsumeTable.Item[targetIndex].Num = BattleConsumeTable.Item[targetIndex].Num + 1
	end
end

TopPanelCCCAnimationID = 0
function TopPanelCoinCollectionCounterZooming()
	cancelViewAnimation(TopPanelCCCAnimationID)
	TopPanelCCCAnimationID = TPCoinCollectionView:setValueTrans(1.40, 1.0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "TopPanelCollectionCounterAnimationFunc", "", 0, kBattleMainIUGroupID)
end

TopPanelKCCAnimationID = 0
function TopPanelKarmaCollectionCounterZooming()
	cancelViewAnimation(TopPanelKCCAnimationID)
	TopPanelKCCAnimationID = TPKarmaCollectionView:setValueTrans(1.40, 1.0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "TopPanelCollectionCounterAnimationFunc", "", 1, kBattleMainIUGroupID)
end

TopPanelSCCAnimationID = 0
function TopPanelSoulCollectionCounterZooming()
	cancelViewAnimation(TopPanelSCCAnimationID)
	TopPanelSCCAnimationID = TPSoulCollectionView:setValueTrans(1.40, 1.0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "TopPanelCollectionCounterAnimationFunc", "", 2, kBattleMainIUGroupID)
end

TopPanelStarCCAnimationID = 0
function TopPanelStarCollectionCounterZooming()
	cancelViewAnimation(TopPanelStarCCAnimationID)
	TopPanelStarCCAnimationID = TPStarCollectionView:setValueTrans(1.40, 1.0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "TopPanelCollectionCounterAnimationFunc", "", 3, kBattleMainIUGroupID)
end

function TopPanelCollectionCounterAnimationFunc(ft, c, ud)
	if ud == 0 then
		TPCoinCollectionView:setRenderScale(c)
	elseif ud == 1 then
		TPKarmaCollectionView:setRenderScale(c)
	elseif ud == 2 then
		TPSoulCollectionView:setRenderScale(c)
	elseif ud == 3 then
		TPStarCollectionView:setRenderScale(c)
	end
end

function SetCoinCollectionCounter(value)
	if value ~= 0 then
		TopPanelCoinCollectionCounterZooming()
	end
	--XCLOG("ok in SetCoinCollectionCounter 1 ... value:" .. value .. " BattleResourceTable.Coin:" .. BattleResourceTable.Coin .. " TPResourceEncryptNum:" .. TPResourceEncryptNum)
	-- BattleResourceTable.Coin = TPResourceEncryptNum * 1000000 + value
	BattleResourceTable.Coin = value
	--XCLOG("ok in SetCoinCollectionCounter 2 ... value:" .. value .. " BattleResourceTable.Coin:" .. BattleResourceTable.Coin .. " TPResourceEncryptNum:" .. TPResourceEncryptNum)
	-- BattleResourceTable.Coin = value
	TPCoinValue:setText("X " .. value)
end

function SetKarmaCollectionCounter(value)
	if value ~= 0 then
		TopPanelKarmaCollectionCounterZooming()
	end
	-- BattleResourceTable.Food = TPResourceEncryptNum * 1000000 + value
	BattleResourceTable.Food = value
	-- BattleResourceTable.Food = value
	TPKarmaValue:setText("X " .. value)
end

function SetSoulCollectionCounter(value)
	if value ~= 0 then
		TopPanelSoulCollectionCounterZooming()
	end
	TPSoulValue:setText("X " .. value)
end

function SetStarCollectionCounter(value)
	if value ~= 0 then
		TopPanelStarCollectionCounterZooming()
	end
	TPStarValue:setText("X " .. value)
end

function GetCoinCollectionCounter()
	--XCLOG("ok in GetCoinCollectionCounter ... BattleResourceTable.Coin:" .. BattleResourceTable.Coin .. " TPResourceEncryptNum:" .. TPResourceEncryptNum)
	return BattleResourceTable.Coin -- - TPResourceEncryptNum * 1000000
end

function GetKarmaCollectionCounter()
	return BattleResourceTable.Food -- - TPResourceEncryptNum * 1000000
end

function GetSoulCollectionCounter()
	return BattleResourceTable.CardNum;
end

function BattleResourceGetACard(id, xp)
	BattleResourceTable.Card[BattleResourceTable.CardNum] = {}
	BattleResourceTable.Card[BattleResourceTable.CardNum].CardID 	= id
	BattleResourceTable.Card[BattleResourceTable.CardNum].Exp		= xp
	BattleResourceTable.CardNum = BattleResourceTable.CardNum + 1
	SetSoulCollectionCounter(BattleResourceTable.CardNum - 1)
end

function BattleResourceGetAItem(id)
	BattleResourceTable.Item[BattleResourceTable.ItemNum] = id
	BattleResourceTable.ItemNum = BattleResourceTable.ItemNum + 1
end

-- *************************************************
-- Enemy HP Panel Functions
-- *************************************************

--获得xml里的关于敌人信息的控件
function EnemyInfoPanelInitialization()
    
end

--重置敌人信息
function EnemyInfoPanelReset()
	
end

--当选中的敌人改变时，设置敌人信息（敌人血条，名字，元素属性）
function SetupEnemyInfoPanel(Pos)
	
end

-- *************************************************
-- Cmd Panel Functions
-- *************************************************
kCmdBtnStateEnabled 	= 0
kCmdBtnStatePressed 	= 1
kCmdBtnStateDisabled 	= 2
kCmdBtnStateDead	 	= 3

kCmdSlotID0				= 0
kCmdSlotID1				= 1
kCmdSlotID2				= 2
kCmdSlotID3				= 3
kCmdSlotID4				= 4
kCmdSlotID5				= 5

CommandBtnFuckNumAnimID = {}
CommandBtnFuckNumAnimID[kPosition0] = 0
CommandBtnFuckNumAnimID[kPosition1] = 0
CommandBtnFuckNumAnimID[kPosition2] = 0
CommandBtnFuckNumAnimID[kPosition3] = 0
CommandBtnFuckNumAnimID[kPosition4] = 0
CommandBtnFuckNumAnimID[kPosition5] = 0

CommandBtnNum = 6

CommandBtnFrame					= {}
CommandBtnCloseFrame			= {}
CommandBtn						= {}                  --6个武侠按钮
CommandBtnHeadBg				= {}
CommandBtnHeadIcon				= {}
CommandBtnHeadFrame				= {}
CommandBtnFuckNum				= {}
CommandBtnRestoreBPView 		= {}
CommandBtnPetSkillBuffIndicator = {}


CommandBtnElement				= {}                  --武侠元素属性图片
CommandBtnElementEffectUp		= {}                  --武侠元素属性上升View
CommandBtnElementEffectUpImgs	= {}                  --元素上升图片
CommandBtnElementEffectDown		= {}                  --武侠元素属性下降View
CommandBtnElementEffectDownImgs = {}                  --元素下降图片
CommandBtnBurstFlash			= {}                  --武侠按钮特效图
CommandBtnHP					= {}                  --武侠血量Label
CommandBtnHPSlot				= {}                  --血条槽图片
CommandBtnBP					= {}                  --武侠怒气值图片
CommandBtnBPSlot				= {}                  --怒气值槽图片
CommandBtnBPFlash1				= {}                  --怒气值动画1
CommandBtnBPFlash2				= {}                  --怒气值动画2
CommandBtnDeadImg				= {}                  --死亡图片
CommandBtnState					= {}                  --武侠按钮状态




function CommandPanelInitialization()
	CommandPanelControlInit()
	CommandBtnState[0] = kCmdBtnStateDisabled
	CommandBtnState[1] = kCmdBtnStateDisabled
	CommandBtnState[2] = kCmdBtnStateDisabled
	CommandBtnState[3] = kCmdBtnStateDisabled
	CommandBtnState[4] = kCmdBtnStateDisabled
	CommandBtnState[5] = kCmdBtnStateDisabled
end 

function SetupCommandState(CmdSlotID, RoleObj)
	CommandBtnCloseFrame[CmdSlotID]:setHide(true)
	CommandBtnFrame[CmdSlotID]:setHide(false)
	
	CommandBtnDeadImg[CmdSlotID]:setHide(true)

	local BattleElement = GetCurrentBattleElement()
	--XCLOG("OK IN SetupCommandState  ... RoleObj.Element:" .. RoleObj.Element .. " CurrentBattleElement"  .. BattleElement)
	if IsNeedToShowCmdBtnElementEffectIndicator() == true and RoleObj.Element == BattleElement then
		ShowCommandBtnElementEffectIndicator(CmdSlotID)
	else
		HideCommandBtnElementEffectIndicator(CmdSlotID)
	end
	
	SetCmdBtnHeadIcon(CmdSlotID, "png/role/" .. RoleResIDFilter(RoleObj.PortraitRoleName) .. "/portrait/3.png")
	SetCmdBtnHeadIconBg(CmdSlotID, CardTalentToItemBgFile(RoleObj.BaseInfo.talent))
		
	if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		SetCmdBtnElement(CmdSlotID, RoleObj.Element)
	else
		SetCmdBtnProfession(CmdSlotID, RoleObj.Profession)
	end
	
	--XCLOG("OK IN SetupCommandState  ... RoleObj.HP:" .. RoleObj.HP .. " RoleObj.MaxHP"  .. RoleObj.MaxHP)
	CommandBtnFuckNum[CmdSlotID]:setColor("ff00ff00")

	SetCmdBtnHP(CmdSlotID, RoleObj.HP, RoleObj.MaxHP, false)
	
	EnableBPBall(CmdSlotID)
	SetCmdBtnBP(CmdSlotID, RoleObj.BP, RoleObj.MaxBP)
	
	SetCmdBtnHeadFrame(CmdSlotID, CardTalentToHeadFrameFile(RoleObj.BaseInfo.talent))
	if RoleObj.HP ==0 then
		SetCmdBtnDeadState(CmdSlotID)
	else
		SetCmdBtnEnabledState(CmdSlotID)
	end
	
end

function SetCmdBtnHeadFrame(CmdSlotID, Src)
	CommandBtnHeadFrame[CmdSlotID]:setImage(Src)	
end

function SetCmdBtnHeadIcon(CmdSlotID, Src)
	thisGroup:RetainDynamicImage(Src)
	CommandBtnHeadIcon[CmdSlotID]:setImage(Src)	
end

function SetCmdBtnHeadIconBg(CmdSlotID, Src)
	CommandBtnHeadBg[CmdSlotID]:setImage(Src)	
end


function SetCmdBtnName(CmdSlotID, NameStr)

end

function SetCmdBtnElement(CmdSlotID, ElementType)
	local src = BattleElementImageFile[ElementType] 
	CommandBtnElement[CmdSlotID]:setImage(src)
end

function SetCmdBtnProfession(CmdSlotID, Pro)
	local src = ProfessionImageFile[Pro] 
	CommandBtnElement[CmdSlotID]:setImage(src)
end

function SetCmdBtnHP(CmdSlotID, Value, MaxValue, NeedAnimation)
	--XCLOG("OK IN SetCmdBtnHP .. Value:" .. Value .. " MaxValue:" .. MaxValue)
	local obj = OurTeam[CmdIndexToPos(CmdSlotID)]
	if obj == nil then
		return
	end
	Value = int(Value)
	if Value > MaxValue then
		Value = MaxValue
	end

	if obj.HP <= 0 then
		--XCLOG("诈尸 诈尸 fuck fuck  " .. CmdSlotID .. tostring(Value))
		-- return
	end

	if NeedAnimation == false then
		CommandBtnFuckNum[CmdSlotID]:setText(Value)
	else
		local from = tonumber(CommandBtnFuckNum[CmdSlotID]:getText())
		if from == nil then
			from = 0
		end
		CmdbtnFuckNumAnim(CmdSlotID, from, Value)
	end
	OurTeam[CmdIndexToPos(CmdSlotID)].HP = Value

	local Ratio = Value / MaxValue
	local hpLen = int(CommandBtnHPWidth * Ratio)
	CommandBtnHP[CmdSlotID]:setSize(hpLen, CommandBtnHPHeight)
	if Ratio > 0.85 then
		CommandBtnHP[CmdSlotID]:setImage("png/battle/2ndGenUI/hp_green.png")
	elseif Ratio > 0.45 then
		CommandBtnHP[CmdSlotID]:setImage("png/battle/2ndGenUI/hp_yellow.png")		
	else
		CommandBtnHP[CmdSlotID]:setImage("png/battle/2ndGenUI/hp_red.png")
	end
end

function CancelFuckNumAnim(CmdSlotID)
	cancelViewAnimation(CommandBtnFuckNumAnimID[CmdSlotID])
end

function CmdbtnFuckNumAnim(CmdSlotID, From, To)
	--XCLOG("OK IN CmdbtnFuckNumAnim .. From:" .. From .. " To:" .. To)
	cancelViewAnimation(CommandBtnFuckNumAnimID[CmdSlotID])
	CommandBtnFuckNumAnimID[CmdSlotID] = CommandBtnFuckNum[CmdSlotID]:setValueTrans(From, To, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "OnCmdbtnFuckNumAnimating", "", CmdSlotID, kBattleMainIUGroupID)
end

function OnCmdbtnFuckNumAnimating(ft, c, ud)
	CommandBtnFuckNum[ud]:setText(int(c))
	local mhp = OurTeam[CmdIndexToPos(ud)].MaxHP
	local r = c / mhp
	CommandBtnFuckNum[ud]:setColor(HPRatioToHexColorStr(r))
end


function SetCmdBtnBP(CmdSlotID, Value, MaxValue)
	--XCLOG("OK IN SetCmdBtnBP " .. Value)
	if Value > MaxValue or MaxValue == 999 then
		Value = MaxValue
	end
	local BPos = CmdIndexToPos(CmdSlotID)
	--XCLOG("OK SHOW CurrentOurAttackType[BPos] " .. json4lua_encode(CurrentOurAttackType))
	if Value == MaxValue then
		if CurrentOurAttackType[BPos] == kActionIDNone then
			TurnOnBPBall(CmdSlotID)
		else
			TurnOffBPBall(CmdSlotID)
		end
	else
		TurnOffBPBall(CmdSlotID)
	end
	
	OurTeam[CmdIndexToPos(CmdSlotID)].BP = Value
	
	local bpSize = CommandBtnHPWidth * Value / MaxValue
	if bpSize == 0 then
		bpSize = 2
	end
	CommandBtnBP[CmdSlotID]:setSize(bpSize, CommandBtnHPHeight)
end

function SetCmdBtnDeadState(CmdSlotID)
	CommandBtnDeadImg[CmdSlotID]:setHide(false)
	CommandBtn[CmdSlotID]:setTouchEnable(0)
	SetCmdBtnBP(CmdSlotID, 0, 1)
	TurnOffBPBall(CmdSlotID)
end

function SetCmdBtnPressedState(CmdSlotID)
	CommandBtnDeadImg[CmdSlotID]:setHide(true)
	CommandBtn[CmdSlotID]:setTouchEnable(0)
	CommandBtnState[CmdSlotID] = kCmdBtnStatePressed
	CommandBtnFrame[CmdSlotID]:enableBrightnessDecay(0.45)
	ToggleOffBPBallBtn(CmdSlotID)
end

function SetCmdBtnDisabledState(CmdSlotID)
	CommandBtn[CmdSlotID]:setTouchEnable(0)
	CommandBtnState[CmdSlotID] = kCmdBtnStateDisabled
	CommandBtnFrame[CmdSlotID]:enableBrightnessDecay(0.45)
	DisableBPBall(CmdSlotID)
	ToggleOffBPBallBtn(CmdSlotID)
end

function SetCmdBtnEnabledState(CmdSlotID)
	CommandBtnDeadImg[CmdSlotID]:setHide(true)
	CommandBtn[CmdSlotID]:setHide(false)
	if AutomaticControlIsEnabled == false then
		CommandBtn[CmdSlotID]:setTouchEnable(1)
	end
	TryToggleOnBPBallBtn(CmdSlotID)
	CommandBtnState[CmdSlotID] = kCmdBtnStateEnabled
	CommandBtnFrame[CmdSlotID]:disableBrightnessDecay()
end

function SetCmdBtnMidLayerImage(CmdSlotID, State) -- State : normal / pressed
	
end

function SetCmdBtnMidLayerImage2(CmdSlotID, StateStr) -- State : normal / pressed / danger / dead

end

function SetupCommandButton()
	for i = 0, 5 do
		local obj = OurTeam[i]
		--XCLOG("OK IN SetupCommandButton I:" .. tostring(i))
		CloseCommandSlot(PosToCmdIndex(i))
		if obj ~= nil then
			SetupCommandState(PosToCmdIndex(i), obj)
		end
	end
end


function CloseCommandSlot(CmdSlotID)
	CommandBtnCloseFrame[CmdSlotID]:setHide(false)
	CommandBtnFrame[CmdSlotID]:setHide(true)
end

local PosToCmdIndexTable = {[0]=2, 0, 4, 1, 5, 3}
function PosToCmdIndex(Pos)
	return Pos
--	return PosToCmdIndexTable[Pos]
end
local CmdIndexToPosTable = {[0]=1, 3, 0, 5, 2, 4}
function CmdIndexToPos(CmdSlotID)
	return CmdSlotID
--	return CmdIndexToPosTable[CmdSlotID]
end



function CommandPanelControlInit()
	CommandBtnFrame[0]				= MainFrame_ControlPanelFrame_CommandFrame_1
	CommandBtnFrame[1]				= MainFrame_ControlPanelFrame_CommandFrame_2
	CommandBtnFrame[2]				= MainFrame_ControlPanelFrame_CommandFrame_3
	CommandBtnFrame[3]				= MainFrame_ControlPanelFrame_CommandFrame_4
	CommandBtnFrame[4]				= MainFrame_ControlPanelFrame_CommandFrame_5
	CommandBtnFrame[5]				= MainFrame_ControlPanelFrame_CommandFrame_6
	
	CommandBtnCloseFrame[0]				= MainFrame_ControlPanelFrame_CommandFrame_c1
	CommandBtnCloseFrame[1]				= MainFrame_ControlPanelFrame_CommandFrame_c2
	CommandBtnCloseFrame[2]				= MainFrame_ControlPanelFrame_CommandFrame_c3
	CommandBtnCloseFrame[3]				= MainFrame_ControlPanelFrame_CommandFrame_c4
	CommandBtnCloseFrame[4]				= MainFrame_ControlPanelFrame_CommandFrame_c5
	CommandBtnCloseFrame[5]				= MainFrame_ControlPanelFrame_CommandFrame_c6
	
	--y
	CommandBtn[0]					= MainFrame_ControlPanelFrame_CommandFrame_1_1
	CommandBtn[1]					= MainFrame_ControlPanelFrame_CommandFrame_2_2
	CommandBtn[2]					= MainFrame_ControlPanelFrame_CommandFrame_3_3
	CommandBtn[3]					= MainFrame_ControlPanelFrame_CommandFrame_4_4
	CommandBtn[4]					= MainFrame_ControlPanelFrame_CommandFrame_5_5
	CommandBtn[5]					= MainFrame_ControlPanelFrame_CommandFrame_6_6
	
	-- y
	CommandBtnElement[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_Pro
	CommandBtnElement[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_Pro
	CommandBtnElement[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_Pro
	CommandBtnElement[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_Pro
	CommandBtnElement[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_Pro
	CommandBtnElement[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_Pro

	CommandBtnPetSkillBuffIndicator[0] = MainFrame_ControlPanelFrame_CommandFrame_1_PetSkillBuff
	CommandBtnPetSkillBuffIndicator[1] = MainFrame_ControlPanelFrame_CommandFrame_2_PetSkillBuff
	CommandBtnPetSkillBuffIndicator[2] = MainFrame_ControlPanelFrame_CommandFrame_3_PetSkillBuff
	CommandBtnPetSkillBuffIndicator[3] = MainFrame_ControlPanelFrame_CommandFrame_4_PetSkillBuff
	CommandBtnPetSkillBuffIndicator[4] = MainFrame_ControlPanelFrame_CommandFrame_5_PetSkillBuff
	CommandBtnPetSkillBuffIndicator[5] = MainFrame_ControlPanelFrame_CommandFrame_6_PetSkillBuff
	
	-- y
	CommandBtnElementEffectUp[0]	= MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectUp
	CommandBtnElementEffectUpImgs[0] = {}
	CommandBtnElementEffectUpImgs[0][0] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[0][1] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[0][2] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[0][3] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectUp_4
	
	CommandBtnElementEffectUp[1]	= MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectUp
	CommandBtnElementEffectUpImgs[1] = {}
	CommandBtnElementEffectUpImgs[1][0] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[1][1] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[1][2] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[1][3] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectUp_4
	
	CommandBtnElementEffectUp[2]	= MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectUp
	CommandBtnElementEffectUpImgs[2] = {}
	CommandBtnElementEffectUpImgs[2][0] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[2][1] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[2][2] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[2][3] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectUp_4
	
	CommandBtnElementEffectUp[3]	= MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectUp
	CommandBtnElementEffectUpImgs[3] = {}
	CommandBtnElementEffectUpImgs[3][0] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[3][1] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[3][2] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[3][3] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectUp_4
	
	CommandBtnElementEffectUp[4]	= MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectUp
	CommandBtnElementEffectUpImgs[4] = {}
	CommandBtnElementEffectUpImgs[4][0] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[4][1] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[4][2] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[4][3] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectUp_4
	
	CommandBtnElementEffectUp[5]	= MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectUp
	CommandBtnElementEffectUpImgs[5] = {}
	CommandBtnElementEffectUpImgs[5][0] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectUp_1
	CommandBtnElementEffectUpImgs[5][1] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectUp_2
	CommandBtnElementEffectUpImgs[5][2] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectUp_3
	CommandBtnElementEffectUpImgs[5][3] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectUp_4
	
	-- y
	CommandBtnElementEffectDown[0]	= MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectDown
	CommandBtnElementEffectDownImgs[0] = {}
	CommandBtnElementEffectDownImgs[0][0] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[0][1] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[0][2] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[0][3] = MainFrame_ControlPanelFrame_CommandFrame_1_ElementEffectDown_4
	
	CommandBtnElementEffectDown[1]	= MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectDown
	CommandBtnElementEffectDownImgs[1] = {}
	CommandBtnElementEffectDownImgs[1][0] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[1][1] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[1][2] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[1][3] = MainFrame_ControlPanelFrame_CommandFrame_2_ElementEffectDown_4
	
	CommandBtnElementEffectDown[2]	= MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectDown
	CommandBtnElementEffectDownImgs[2] = {}
	CommandBtnElementEffectDownImgs[2][0] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[2][1] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[2][2] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[2][3] = MainFrame_ControlPanelFrame_CommandFrame_3_ElementEffectDown_4
	
	CommandBtnElementEffectDown[3]	= MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectDown
	CommandBtnElementEffectDownImgs[3] = {}
	CommandBtnElementEffectDownImgs[3][0] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[3][1] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[3][2] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[3][3] = MainFrame_ControlPanelFrame_CommandFrame_4_ElementEffectDown_4
	
	CommandBtnElementEffectDown[4]	= MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectDown
	CommandBtnElementEffectDownImgs[4] = {}
	CommandBtnElementEffectDownImgs[4][0] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[4][1] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[4][2] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[4][3] = MainFrame_ControlPanelFrame_CommandFrame_5_ElementEffectDown_4
	
	CommandBtnElementEffectDown[5]	= MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectDown
	CommandBtnElementEffectDownImgs[5] = {}
	CommandBtnElementEffectDownImgs[5][0] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectDown_1
	CommandBtnElementEffectDownImgs[5][1] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectDown_2
	CommandBtnElementEffectDownImgs[5][2] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectDown_3
	CommandBtnElementEffectDownImgs[5][3] = MainFrame_ControlPanelFrame_CommandFrame_6_ElementEffectDown_4
	
	-- y
	CommandBtnHP[0]					= MainFrame_ControlPanelFrame_CommandFrame_1_HP
	CommandBtnHP[1]					= MainFrame_ControlPanelFrame_CommandFrame_2_HP
	CommandBtnHP[2]					= MainFrame_ControlPanelFrame_CommandFrame_3_HP
	CommandBtnHP[3]					= MainFrame_ControlPanelFrame_CommandFrame_4_HP
	CommandBtnHP[4]					= MainFrame_ControlPanelFrame_CommandFrame_5_HP
	CommandBtnHP[5]					= MainFrame_ControlPanelFrame_CommandFrame_6_HP
	
	CommandBtnHPSlot[0]				= MainFrame_ControlPanelFrame_CommandFrame_1_HPFrame
	CommandBtnHPSlot[1]				= MainFrame_ControlPanelFrame_CommandFrame_2_HPFrame
	CommandBtnHPSlot[2]				= MainFrame_ControlPanelFrame_CommandFrame_3_HPFrame
	CommandBtnHPSlot[3]				= MainFrame_ControlPanelFrame_CommandFrame_4_HPFrame
	CommandBtnHPSlot[4]				= MainFrame_ControlPanelFrame_CommandFrame_5_HPFrame
	CommandBtnHPSlot[5]				= MainFrame_ControlPanelFrame_CommandFrame_6_HPFrame
	
	-- y
	CommandBtnBP[0]					= MainFrame_ControlPanelFrame_CommandFrame_1_BP
	CommandBtnBP[1]					= MainFrame_ControlPanelFrame_CommandFrame_2_BP
	CommandBtnBP[2]					= MainFrame_ControlPanelFrame_CommandFrame_3_BP
	CommandBtnBP[3]					= MainFrame_ControlPanelFrame_CommandFrame_4_BP
	CommandBtnBP[4]					= MainFrame_ControlPanelFrame_CommandFrame_5_BP
	CommandBtnBP[5]					= MainFrame_ControlPanelFrame_CommandFrame_6_BP
	
	-- y
	CommandBtnBPSlot[0]				= MainFrame_ControlPanelFrame_CommandFrame_1_BPFrame
	CommandBtnBPSlot[1]				= MainFrame_ControlPanelFrame_CommandFrame_2_BPFrame
	CommandBtnBPSlot[2]				= MainFrame_ControlPanelFrame_CommandFrame_3_BPFrame
	CommandBtnBPSlot[3]				= MainFrame_ControlPanelFrame_CommandFrame_4_BPFrame
	CommandBtnBPSlot[4]				= MainFrame_ControlPanelFrame_CommandFrame_5_BPFrame
	CommandBtnBPSlot[5]				= MainFrame_ControlPanelFrame_CommandFrame_6_BPFrame
	
	CommandBtnBPFlash1[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_BPFlash1
	CommandBtnBPFlash1[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_BPFlash1
	CommandBtnBPFlash1[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_BPFlash1
	CommandBtnBPFlash1[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_BPFlash1
	CommandBtnBPFlash1[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_BPFlash1
	CommandBtnBPFlash1[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_BPFlash1
	
	CommandBtnBPFlash2[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_BPFlash2
	CommandBtnBPFlash2[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_BPFlash2
	CommandBtnBPFlash2[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_BPFlash2
	CommandBtnBPFlash2[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_BPFlash2
	CommandBtnBPFlash2[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_BPFlash2
	CommandBtnBPFlash2[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_BPFlash2
	
	--y
	CommandBtnDeadImg[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_Dead
	CommandBtnDeadImg[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_Dead
	CommandBtnDeadImg[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_Dead
	CommandBtnDeadImg[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_Dead
	CommandBtnDeadImg[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_Dead
	CommandBtnDeadImg[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_Dead


	CommandBtnHeadBg[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_HeadBg
	CommandBtnHeadBg[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_HeadBg
	CommandBtnHeadBg[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_HeadBg
	CommandBtnHeadBg[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_HeadBg
	CommandBtnHeadBg[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_HeadBg
	CommandBtnHeadBg[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_HeadBg
	
	CommandBtnHeadIcon[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_HeadIcon
	CommandBtnHeadIcon[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_HeadIcon
	CommandBtnHeadIcon[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_HeadIcon
	CommandBtnHeadIcon[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_HeadIcon
	CommandBtnHeadIcon[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_HeadIcon
	CommandBtnHeadIcon[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_HeadIcon
	
	CommandBtnHeadFrame[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_HeadFrame
	CommandBtnHeadFrame[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_HeadFrame
	CommandBtnHeadFrame[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_HeadFrame
	CommandBtnHeadFrame[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_HeadFrame
	CommandBtnHeadFrame[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_HeadFrame
	CommandBtnHeadFrame[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_HeadFrame

	CommandBtnFuckNum[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_Num
	CommandBtnFuckNum[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_Num
	CommandBtnFuckNum[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_Num
	CommandBtnFuckNum[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_Num
	CommandBtnFuckNum[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_Num
	CommandBtnFuckNum[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_Num

	CommandBtnRestoreBPView[0]			= MainFrame_ControlPanelFrame_CommandFrame_1_RestoreBPView
	CommandBtnRestoreBPView[1]			= MainFrame_ControlPanelFrame_CommandFrame_2_RestoreBPView
	CommandBtnRestoreBPView[2]			= MainFrame_ControlPanelFrame_CommandFrame_3_RestoreBPView
	CommandBtnRestoreBPView[3]			= MainFrame_ControlPanelFrame_CommandFrame_4_RestoreBPView
	CommandBtnRestoreBPView[4]			= MainFrame_ControlPanelFrame_CommandFrame_5_RestoreBPView
	CommandBtnRestoreBPView[5]			= MainFrame_ControlPanelFrame_CommandFrame_6_RestoreBPView

	
	--XCLOG("OK IN CommandBtnRestoreBPView ")
	for i=0,5 do
		if CommandBtnRestoreBPView[i] == nil then
			--XCLOG("OK FUCK FUCK WANT FUCK " .. i)
		end
	end

end



-- *************************************************
-- CommandBtnBPFlash Functions
-- *************************************************

CommandBtnBPFlashTimer = nil
CommandBtnBPFlashTimerCount = 0
--注册，开启了一个定时器，每0.1秒执行一次CommandBtnBPFlashTimerFunction函数
function CommandBtnBPFlashInitialization()
--	CommandBtnBPFlashTimer = thisGroup:StoneTimerRegisterCallBack("CommandBtnBPFlashTimerFunction", 0.1, true)
--  StoneTimerEnableTimer(CommandBtnBPFlashTimer)
	CommandBtnBPFlashTimer = RegistTimerEvent(0.1, CommandBtnBPFlashTimerFunction, nil)
	EnableTimer(CommandBtnBPFlashTimer)
end

CommandBtnBurstFlashImg = {[0]="png/battle/UI/burst1.png", "png/battle/UI/burst2.png", "png/battle/UI/burst3.png", "png/battle/UI/burst4.png"}
CommandBtnBurstFlashImgIndex = 0
CommandBtnBurstFlashImgIndexController = 0
--定时器函数
function CommandBtnBPFlashTimerFunction(ft)
	CommandBtnBPFlashTimerCount = CommandBtnBPFlashTimerCount + 1
	-- if IsRunningOnLowPerformanceDevice == true then
	-- 	CommandBtnBurstFlashImgIndexController = (CommandBtnBurstFlashImgIndexController + 1) % 3
	-- 	if CommandBtnBurstFlashImgIndexController == 0 then
	-- 		--每0.3秒执行一次
	-- 		CommandBtnBurstFlashImgIndex = (CommandBtnBurstFlashImgIndex + 1) % 4
	-- 	end
	-- end

	--遍历，如果怒气值满了，播放相应动画（两张图轮换）
	for i = 0, 5 do
		local obj = OurTeam[i]
		local cmdindex = PosToCmdIndex(i)
		
		
		if obj ~= nil and obj.BP == obj.MaxBP and obj.MaxBP > 0 then
			CommandBtnBP[cmdindex]:setHide(true)
			if CommandBtnBPFlash1[cmdindex]:isHide() == false then
				CommandBtnBPFlash1[cmdindex]:setHide(true)
				CommandBtnBPFlash2[cmdindex]:setHide(false)
			else
				CommandBtnBPFlash1[cmdindex]:setHide(false)
				CommandBtnBPFlash2[cmdindex]:setHide(true)
			end
			-- --XCLOG("OK XXZZXX SHOW PosToCmdIndex(i) " .. i .. "  " .. tostring(obj.BP) .. "  " .. tostring(obj.MaxBP))
			-- if IsRunningOnLowPerformanceDevice == true then
			-- 	CommandBtnBurstFlash[cmdindex]:setHide(false)
			-- 	CommandBtnBurstFlash[cmdindex]:setImage(CommandBtnBurstFlashImg[CommandBtnBurstFlashImgIndex])
			-- end
		else
			-- if IsRunningOnLowPerformanceDevice == true then
			-- 	CommandBtnBurstFlash[cmdindex]:setHide(true)
			-- end
			-- if obj ~= nil then
			-- 	--XCLOG("OK XXZZXX HIDE PosToCmdIndex(i) " .. i .. "  " .. tostring(obj.BP) .. "  " .. tostring(obj.MaxBP))
			-- end
			
			CommandBtnBP[cmdindex]:setHide(false)
			CommandBtnBPFlash1[cmdindex]:setHide(true)
			CommandBtnBPFlash2[cmdindex]:setHide(true)
		end
		CommandBtnPetSkillBuffIndicator[cmdindex]:setImage(PetSkillIndicatorImg[int(CommandBtnBPFlashTimerCount % 4)])
	end
end




-- *************************************************
-- Select Target Functions
-- *************************************************

function SelectTargetInitialization()
	TargetCrosshairView = MainFrame_BattleFieldFrame_Field_FL_Crosshair              --战斗场景中，敌人被选中后显示的准星View
	BattleFieldForegroundLayer = MainFrame_BattleFieldFrame_Field_FL                 --战斗场景最上层，boss警告，必杀技动画等
	ResetSelectTarget()                                                              --设置默认选中的敌人目标
--	TargetCrosshairRotationTimer = thisGroup:StoneTimerRegisterCallBack("TargetCrosshairRotationTimerFunction", 0.03, true)
--  StoneTimerEnableTimer(TargetCrosshairRotationTimer)

	TargetCrosshairRotationTimer = RegistTimerEvent(0.03, TargetCrosshairRotationTimerFunction, nil)                   --注册，开启定时器
	EnableTimer(TargetCrosshairRotationTimer)
	SetupTargetSelectBtn()
end

--重新设置敌人被选中的目标（准星）
function ResetSelectTarget()
	TargetCrosshairCurrentAngle = 0                  --当前准星旋转角度
	HideTargetCrosshair()                            --隐藏准星
	CurrentTargetedEnemyPos = -1                     --准星所在的位置
end

--设置敌人的遮罩按钮
--在敌人的View上放置一个隐形按钮，当点击时，选中对应的敌人
function SetupTargetSelectBtn()
	local X = 0
	local Y = 0
	local W = 0
	local H = 0
	
	local pos = {[0]=4, 1, 5, 0, 2, 3}
	for i = 0, 5 do
		W = 100
		H = 100
		X = BattleFieldEnemyPosition[pos[i]].x - W / 2
		Y = BattleFieldEnemyPosition[pos[i]].y - H
		TargetSelectBtn[pos[i]] = AddButtonView(BattleFieldForegroundLayer, tostring(pos[i]), X, Y, W, H, "OnPressTargetSelectBtn", nil, nil, nil, false, nil, nil, nil)
	end
end

--显示准星，设置敌人信息
function ShowTargetCrosshair(Pos)
	--XCLOG("OK IN ShowTargetCrosshair .. POS:" .. tostring(Pos))
	if Pos == nil then
		HideTargetCrosshair()
		return
	end
	local obj = PosToEnemyObj(Pos)
	if obj == nil then
		HideTargetCrosshair()
		return
	end
	CurrentTargetedEnemyPos = Pos
	TargetCrosshairView:setPosition(BattleFieldEnemyPosition[Pos].x - 33, BattleFieldEnemyPosition[Pos].y - obj.RoleView.FrameHeight / 2)
	TargetCrosshairView:setHide(false)
	SetupEnemyInfoPanel(Pos)
end

function TargetCrosshairIsShown()
	return (not TargetCrosshairView:isHide())
end

--隐藏准星
function HideTargetCrosshair()
	TargetCrosshairView:setHide(true)
	CurrentTargetedEnemyPos = -1
end

--定时器函数
function TargetCrosshairRotationTimerFunction(ft)
	--每次旋转角度+3
	TargetCrosshairCurrentAngle = (TargetCrosshairCurrentAngle + 3) % 360
	TargetCrosshairView:setAngle(TargetCrosshairCurrentAngle)
end

--敌人按钮触发的事件
function OnPressTargetSelectBtn(self)
	--XCLOG("OK IN OnPressTargetSelectBtn ...")
	--如果是做向导指引并且是第一次战斗
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then   
		local test_flag = false
		--XCLOG("OK IN OnPressTargetSelectBtn ... GetTutorialEventCounter():" .. GetTutorialEventCounter() .. " BattleCurrentIndex:" .. BattleCurrentIndex)
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_4 and BattleCurrentIndex == 1) then
			test_flag = true
		end
		--if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_7 and BattleCurrentIndex == 2) then
--			test_flag = true
--		end
		if test_flag == true then
			ShowTutorialStep()
		end
	end

	local Pos = tonumber(self:getTag())
	--XCLOG("OK IN OnPressTargetSelectBtn ...Pos:" .. tostring(Pos))
	--不存在
	if Pos == nil then
		return
	end
	--如果敌人已死亡
	local obj = PosToEnemyObj(Pos)
	if obj == nil or obj.HP <= 0 then
		return
	end
	
	--如果点击的敌人已被选中，就取消选中
	if CurrentTargetedEnemyPos == Pos then
		HideTargetCrosshair()
		local pos = AutoDecideEnemyPos()
		if pos ~= nil then
			SetupEnemyInfoPanel(pos)
		end
		return
	end
	
	--显示敌人被选中的准星
	ShowTargetCrosshair(Pos)
end

function PosToEnemyObj(Pos)
	local obj = nil
	for i = 0, 5 do
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
		if obj ~= nil and obj.Pos == Pos then
			return obj
		end
	end
	return nil
end

function PosToBattlerObj(Pos)
	local obj = nil
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.Pos == Pos then
			return obj
		end
	end
	return nil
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

--回合初始化
function RoundInitialization()
--	RoundManagerTimer = thisGroup:StoneTimerRegisterCallBack("RoundManagerTimerFunction", 0, true)
	--注册事件
	RoundManagerTimer = RegistTimerEvent(0, RoundManagerTimerFunction, nil)
	RoundReset()
end

--重置
function RoundReset()
	RoundCounter 			= 0
	OurTeamActionCount 		= 0
	EnemyTeamActionCount 	= 0
	InProgressActionCount 	= 0
end

function StartRoundCircle()
	RoundState = kRoundStateNone
	EnableTimer(RoundManagerTimer)
	StartCommandBtnElementEffectIndicatorAnimation()
	if IsInAllianceBattle() == true then
		AllianceBattleTimeControlStart()
	end
end

function ResumeRoundCircle()
	EnableTimer(RoundManagerTimer)
	StartCommandBtnElementEffectIndicatorAnimation()
end


function StopRoundCircle()
	--XCLOG("OK IN StopRoundCircle ...")
	DisableTimer(RoundManagerTimer)
	StopCommandBtnElementEffectIndicatorAnimation()
end


function OnCmdBtnBPIncrease(ft, c, ud)
	local obj = OurTeam[ud]
	local CmdSlotID = PosToCmdIndex(ud)
	SetCmdBtnBP(CmdSlotID, c, obj.MaxBP)
end

function DealWithTutorialAtRoundStart()
	--XCLOG("OK IN DealWithTutorialAtRoundStart...")
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		local test_flag = false
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_1 and BattleCurrentIndex == 0) then
			test_flag = true
		end
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_3 and BattleCurrentIndex == 1) then
			test_flag = true
		end
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_4 and BattleCurrentIndex == 1) then
			test_flag = true
		end
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_8 and BattleCurrentIndex == 1) then
			test_flag = true
			OnPressTargetSelectBtn(TargetSelectBtn[0])
		end
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_9 and BattleCurrentIndex == 1) then
			--XCLOG("OK IN DealWithTutorialAtRoundStart...GetTutorialEventCounter() == kBattleTutorialStep_Battle1_9")
			test_flag = true
		end
		if test_flag == true then
			ShowTutorialStep()
		end
	else
		ResetDynamicCmdBtnIndicatorTime()
	end
end




--定时器函数
function RoundManagerTimerFunction(ft)

	if InProgressActionCount <= 0 then
		----XCLOG("fuck!!! RoundManagerTimerFunction !!!!!  GoToHeavenAndGoToHell..")
		GoToHeavenAndGoToHell()
	end

	if GetInKillHeroAnimationCount() ~= 0 then
		return
	end

	----XCLOG("fuck!!! RoundManagerTimerFunction !!!!!  0" .. tostring(RoundState))
	if GlobalQuitBattleFlag == true then
		if InProgressActionCount <= 0 then
			QuitBattle()
		end
	end
	if IS_CHECK_CRIBBER then
		-- CheckBattleAttrUnderControl()
	end

	-- --XCLOG("OK SHOW kRoundStateCollectDropItem1 " .. tostring(RoundState))
	if RoundState == kRoundStateCollectDropItem1 then
		-- --XCLOG("fuck!!! RoundState == kRoundStateCollectDropItem1 !!!!!" .. tostring(InProgressActionCount) .. "   " .. tostring(IsAttackDropAllCollect()) )
		if InProgressActionCount <= 0 and IsAttackDropAllCollect() == true then
			
			StartEnemyMove()
			RoundState = kRoundStateEnemyTurn

		end
		-- --XCLOG("OK IN RoundManagerTimerFunction 1")
	elseif RoundState == kRoundStateCollectDropItem2 then
		if InProgressActionCount <= 0 and IsAttackDropAllCollect() == true then
			-- --XCLOG("fuck!!! RoundState == kRoundStateCollectDropItem2 !!!!!")
			BattleWin()
			RoundState = kRoundStateEnemyTurn
		end
		-- --XCLOG("OK IN RoundManagerTimerFunction 2")
	elseif RoundState == kRoundStateNone then
		-- --XCLOG("fuck!!! NewRound")
		if IsAttackDropAllCollect() == true then
			ClearDropList()
		end
		RMTFAttackDropCollectFlag = false
		if BattleTransitionIsFinished == true then
			if CurrentTargetedEnemyPos >= 0 then
				TargetCrosshairView:setHide(false)
			end
			-- --XCLOG("fuck!!! calling NewRound()")
			DealWithTutorialAtRoundStart()
			NewRound()
		end
		-- --XCLOG("OK IN RoundManagerTimerFunction 3")
	elseif RoundState == kRoundStateOurTurn then
		-- --XCLOG("fuck!!! RoundManagerTimerFunction   RoundState == kRoundStateOurTurn  111 OurTeamActionCount:" .. OurTeamActionCount .. " InProgressActionCount:" .. InProgressActionCount)
		if OurTeamActionCount <= 0 and InProgressActionCount <= 0 then
			-- --XCLOG("fuck!!! kRoundStateEnemyTurn")
			DisableOurTeamAction()
			RoundState = kRoundStateEnemyTurn
			
			if CurrentTargetedEnemyPos >= 0 then
				TargetCrosshairView:setHide(true)
			end
			-- --XCLOG("OK SHOW IsAttackDropAllCollect() " .. tostring(IsAttackDropAllCollect()))
			if IsAttackDropAllCollect() == true then
				StartEnemyMove()
			else
				-- --XCLOG("fuck!!! RoundManagerTimerFunction   TEST AAAAA!!!")
				if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
					local test_flag = false
					if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_8 and BattleCurrentIndex == 1) then
						test_flag = true
					end
					if test_flag == true then
						ShowTutorialStep()
						return
					end
				elseif IsInTutorial() and GuideStep == GUIDE_BATTLE_SECOND then
					local test_flag = false
					if (GetTutorialEventCounter() == kBattleTutorialStep_Battle2_1 and BattleCurrentIndex == 0) then
						test_flag = true
					end
					if test_flag == true then
						ShowTutorialStep()
						return
					end
				end
				CollectDrops()
				RoundState = kRoundStateCollectDropItem1
			end

		else
			-- --XCLOG("OK IN RoundManagerTimerFunction 1")
			if OurTeamActionCount > 0 then
				CheckDynamicCmdBtnIndicator()
			end
		end
		if InProgressActionCount <= 0 then
			-- --XCLOG("fuck!!! RoundManagerTimerFunction   RoundState == kRoundStateOurTurn  222")
			local RoundRes = WinOrLose()
			if RoundRes == kRoundStateWin then
				DisableOurTeamAction()
				if IsAttackDropAllCollect() == true then
					BattleWin()
				else
					if OurTeamActionCount > 0 then
						-- --XCLOG("fuck!!! RoundManagerTimerFunction   TEST BBBBB!!!")
						CollectDrops()
					end
					RoundState = kRoundStateCollectDropItem2
				end
			elseif RoundRes == kRoundStateLose then
				Annihilated()
			end	
		end
		
		if IsInTutorial() and GetTutorialEventCounter() == kBattleTutorialStep_Battle1_2 and GuideStep == GUIDE_BATTLE_FIRST then
			-- --XCLOG("OK IN RoundManagerTimerFunction IsInTutorial 1")
			if OurTeamActionCount == 1 and InProgressActionCount <= 0 then
			-- --XCLOG("OK IN RoundManagerTimerFunction IsInTutorial 11")
				ShowTutorialStep()
			end
		end
		
		if AutomaticControlIsEnabled == true and GetPendingAttackTableSize() > 0 then
			-- --XCLOG("OK IN RoundManagerTimerFunction .. GetPendingAttackTableSize() :" .. GetPendingAttackTableSize())
			local obj = PeepNextPendingAttack()
			if obj ~= nil then			
				if obj.AT == kActionIDAttack then
					-- --XCLOG("OK IN RoundManagerTimerFunction .. Trigger kActionIDAttack  pos:" .. obj.Pos)
					TriggerPendingAttack()
				elseif obj.AT == kActionIDBurstAttack then			
					if OurBurstAttackCanBeTriggered() then
						-- --XCLOG("OK IN RoundManagerTimerFunction .. Trigger kActionIDBurstAttack  pos:" .. obj.Pos)
						TriggerPendingAttack()
					end 
				end
			end
		end
	elseif RoundState == kRoundStateEnemyTurn then
		-- --XCLOG("fuck!!! RoundManagerTimerFunction   RoundState == kRoundStateEnemyTurn  333")
		if InProgressActionCount <= 0 then
			-- --XCLOG("fuck!!! RoundManagerTimerFunction   InProgressActionCount <= 0   444")
			if IsInAllianceBattle() == true and GetAllianceBossSkillActionCount() > 0 then
				local RoundRes = WinOrLose()
				if RoundRes == kRoundStateLose then
					-- --XCLOG("fuck!!! RoundManagerTimerFunction  calling Annihilated()")
					Annihilated()
				else
					AllianceBossPerformASkill(false)
				end
			else
				local RoundRes = WinOrLose()
				if RoundRes == kRoundStateNone then
					RoundState = kRoundStateNone
				elseif RoundRes == kRoundStateWin then
					if IsAttackDropAllCollect() == true then
						-- --XCLOG("fuck!!! RoundManagerTimerFunction  calling BattleWin()")
						BattleWin()
					else
						RoundState = kRoundStateCollectDropItem2
					end
				elseif RoundRes == kRoundStateLose then
					-- --XCLOG("fuck!!! RoundManagerTimerFunction  calling Annihilated()")
					Annihilated()
				end			
			end
		end
	end
end



function Annihilated()
	if GameIsOver == true then
		return
	end
	GameIsOver = true
	
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		--XCLOG("You are Fucked!!! kGuanqiaTypeElement")
		StopRoundCircle()
		HandOverToEndBattleWindow(false)
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
		--XCLOG("You are Fucked!!! kGuanqiaTypeAlliance")
		ShowBattleMenuInAllianceBattle(false)
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattle then
		--XCLOG("You are Fucked!!! kGuanqiaTypeAllianceBattle")
		StopRoundCircle()
		OnAllicanceBattlefieldEnd()
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
		--XCLOG("You are Fucked!!! kGuanqiaTypeAllianceBattleBoss")
		StopRoundCircle()
		OnAllicanceBattlefieldEnd()
	else
		--XCLOG("You are Fucked!!! ")
		ShowBattleMenu(kBattleMenuGameOver)
	end
end

function BattleWin()
	if BattleCurrentIndex >= BattleTotalNum - 1 then
		OnBattleWin()
	else
		--XCLOG("OK IN BattleWin .. NOT YET , GOTO NEXT BATTLE")
		DeleteAllRegularBuff()
		ResetAbnormalStatus()
		DeleteEnemyTeamRoleInstance()
		BattleCurrentIndex = BattleCurrentIndex + 1
		StartTrans(BattleCurrentIndex)
	end
end

ForceLoseFlag = false
function ForceLose(sw)
	ForceLoseFlag = sw
end

function WinOrLose()
	if ForceLoseFlag == true then
		--XCLOG("ok in WinorLose ....... ForceLoseFlag == true")
		return kRoundStateLose
	end
	local EnemyNum = CheckLivingEnemyNum()
	if EnemyNum <= 0 then
		return kRoundStateWin
	else
		local BattlerNum = CheckLivingBattlerNum()
		----XCLOG("ok in WinorLose ....... BattlerNum == " .. BattlerNum)
		if BattlerNum <= 0 then
			return kRoundStateLose
		end
	end
	return kRoundStateNone
end

function ResetOurAttackType()
	CurrentOurAttackType[kPosition0] = kActionIDNone
	CurrentOurAttackType[kPosition1] = kActionIDNone
	CurrentOurAttackType[kPosition2] = kActionIDNone
	CurrentOurAttackType[kPosition3] = kActionIDNone
	CurrentOurAttackType[kPosition4] = kActionIDNone
	CurrentOurAttackType[kPosition5] = kActionIDNone
end

function NewRound()
	IncreaseRoundCounter()
	if IsInAllianceBattle() == false and IsRoundCounterExceeded() == true then
		QuitBattle()
	end
	for i=0,5 do
        local obj = OurTeam[i]
        if obj ~= nil and obj.HP > 0 then
            if obj.BP >= obj.MaxBP then
				CurrentOurAttackType[i] = 0
                SetCmdBtnBP(i, obj.BP, obj.MaxBP)
            end
        end
    end
	--XCLOG("OK IN NEWROUND ... InProgressActionCount:" .. InProgressActionCount)
	if InProgressActionCount ~= 0 then
		InProgressActionCount = 0
	end
	UpdateBuffSystem()
	UpdateAbnormalStatusSystem()
	ResetOurAttackType()

	RoundCounter 			= RoundCounter + 1
	if RoundCounter > 1 then
		AddPetBP()
	end
	OurTeamActionCount 		= CheckLivingBattlerNum()
	--XCLOG("OK IN NEWROUND ... OurTeamActionCount:" .. OurTeamActionCount)
	EnemyTeamActionCount 	= CheckLivingEnemyNum()
	--XCLOG("OK IN NEWROUND ... EnemyTeamActionCount:" .. EnemyTeamActionCount)
	RoundState 				= kRoundStateOurTurn
	EnableItemUse()
	EnableOurTeamAction()
end

function EnableOurTeamAction()
	local obj 		= nil
	local CmdSlotID = nil
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
			CmdSlotID = PosToCmdIndex(i)
			if HasAbnormalStatus(kSideOurSide, i, kAbnormalStatusTypeDIZZY) ~= 0 then
				SetCmdBtnPressedState(CmdSlotID)
				DecreaseOurTeamAction()
			elseif HasAbnormalStatus(kSideOurSide, i, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(kSideOurSide, i, kAbnormalStatusTypeSLEEP) ~= 0 then
				SetCmdBtnPressedState(CmdSlotID)
				DecreaseOurTeamAction()
			else
				SetCmdBtnEnabledState(CmdSlotID)
			end
		end
	end
	SetSlideIndicatorRoundFlag(false)
	if AutomaticControlIsEnabled == true then
		StartOurAutoAttack()
	end
end

function DisableOurTeamAction()
	local obj 		= nil
	local CmdSlotID = nil
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
			CmdSlotID = PosToCmdIndex(i)
			SetCmdBtnPressedState(CmdSlotID)
		end
	end
end


function DecreaseOurTeamAction()
	OurTeamActionCount = OurTeamActionCount - 1
	--XCLOG("OK IN DecreaseOurTeamAction ... OurTeamActionCount:" .. OurTeamActionCount)
end

function DecreaseEnemyTeamAction()
	EnemyTeamActionCount = EnemyTeamActionCount - 1
	--XCLOG("OK IN DecreaseEnemyTeamAction ... EnemyTeamActionCount:" .. EnemyTeamActionCount)
end

function GetEnemyTeamActionCount()
	return EnemyTeamActionCount
end

function AddEnemyTeamAction(n)
	--XCLOG("OK IN AddEnemyTeamAction ... before AddEnemyTeamAction:" .. EnemyTeamActionCount)
	EnemyTeamActionCount = EnemyTeamActionCount + n
	--XCLOG("OK IN AddEnemyTeamAction ... after AddEnemyTeamAction:" .. EnemyTeamActionCount)
end

function IncInProgressActionCount()
	--XCLOG("OK IN IncInProgressActionCount ...before InProgressActionCount:" .. InProgressActionCount .. " StoryModeInProgressAction:" .. GetStoryModeInProgressAction())
	if IsInStoryMode() == true then
		StoryModeIncreaseInProgressAction()
		UpdateStoryModeInActionStatus()
	else
		InProgressActionCount = InProgressActionCount + 1
	end
	--XCLOG("OK IN IncInProgressActionCount ...after InProgressActionCount:" .. InProgressActionCount .. " StoryModeInProgressAction:" .. GetStoryModeInProgressAction())
end

function DecInProgressActionCount()
	--XCLOG("OK IN DecInProgressActionCount ...before InProgressActionCount:" .. InProgressActionCount .. " StoryModeInProgressAction:" .. GetStoryModeInProgressAction())
	if IsInStoryMode() == true then
		StoryModeDecreaseInProgressAction()
		UpdateStoryModeInActionStatus()
	else
		InProgressActionCount = InProgressActionCount - 1
		if InProgressActionCount < 0 then
			--XCLOG("OK IN DecInProgressActionCount InProgressActionCount Underflow : " .. tostring(InProgressActionCount))
			InProgressActionCount = 0
		end
	end
	--XCLOG("OK IN DecInProgressActionCount ...after InProgressActionCount:" .. InProgressActionCount .. " StoryModeInProgressAction:" .. GetStoryModeInProgressAction())
end

function CheckLivingBattlerNum()
	local obj = nil
	local count = 0
	for i = 0, 5 do
		obj = OurTeam[i]
		----XCLOG("ok in CheckLivingBattlerNum obj is " .. tostring(obj))
		if obj ~= nil then
		 	----XCLOG("ok in CheckLivingBattlerNum obj.HP : " .. tostring(obj.HP))
		end
		if obj ~= nil and obj.HP > 0 then 
			count = count + 1
		end
	end
	return count
end

function CheckLivingEnemyNum()
	local obj = nil
	local count = 0
	for i = 0, 5 do
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
		if obj ~= nil then
			----XCLOG("obj ~= nilobj ~= nilobj ~= nil")	
			----XCLOG("obj ~= nil..hp" .. obj.HP)	
		else	
			----XCLOG("obj == nil...obj == nil....obj == nil.....")	
		end		

		if obj ~= nil and obj.HP > 0 then		-- 这里不能使用BeingShown检测  会导致下一场的人还没有出现时就判断为真了
			----XCLOG("obj ~= nil and obj.HP > 0")
			count = count + 1
		end
	end
	----XCLOG("...CheckLivingEnemyNum..ff.." .. count)
	return count
end

-- *************************************************
-- Auto Attack Functions
-- *************************************************

AutoAttackOrder = {[0] = 1, 0, 2, 3, 5, 4}
AutoAttackSwitchBtn = nil
AutoAttackSwitchImg = nil
AutoAttackPrompt  	= nil
AutoAttackSwitchLabel = nil
AutoAttackPromptFlashID = nil
function AutoAttackInitialization()
	AutoAttackSwitchBtn = MainFrame_AutoAttackSwitcher
	AutoAttackSwitchImg = MainFrame_AutoAttackSwitcherImg
	AutoAttackSwitchLabel = MainFrame_AutoAttackSwitcherLabel
	AutoAttackPrompt	= MainFrame_BattleFieldFrame_Field_AutoPrompt
	AutoAttackPrompt:setHide(true)
end

function StartOurAutoAttack()
	local obj = nil
	local Pos = nil
	local attackType = kActionIDAttack
	for i = 0, 5 do
		Pos = AutoAttackOrder[i]
		obj = OurTeam[Pos]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true and CommandBtnState[PosToCmdIndex(Pos)] == kCmdBtnStateEnabled then
			if obj.MaxBP > 0 and obj.BP == obj.MaxBP then
				attackType = kActionIDBurstAttack
			else
				attackType = kActionIDAttack
			end
			AddPendingAttack(Pos, attackType)
		end
	end
end

function ShowAutoAttackPromptFlash()
	AutoAttackPrompt:setHide(false)
	cancelViewAnimation(AutoAttackPromptFlashID)
	ShowAutoAttackPromptFlashAnimation1()
end

function ShowAutoAttackPromptFlashAnimation1()
	AutoAttackPromptFlashID = AutoAttackPrompt:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "ShowAutoAttackPromptFlashAnimation2", 0)
end

function ShowAutoAttackPromptFlashAnimation2()
	AutoAttackPromptFlashID = AutoAttackPrompt:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.5, 0.0, "", "", "ShowAutoAttackPromptFlashAnimation1", 0)
end

function HideAutoAttackPromptFlash()
	cancelViewAnimation(AutoAttackPromptFlashID)
	AutoAttackPrompt:setHide(true)
end

function TryEnableAutoAttack()
	--XCLOG("OK IN TryEnableAutoAttack ... ")
--	local vipPointStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
--	if vipPointStr == nil then
--		--XCLOG("OK IN TryEnableAutoAttack ... RETURN  vipPointStr:" .. vipPointStr)
--		return false
--	end
--	local vipPoint = json4lua_decode(vipPointStr)
--	if vipPoint == nil then
--		--XCLOG("OK IN TryEnableAutoAttack ... RETURN  vipPoint:" .. vipPoint)
--		return false
--	end
--	local viplevel = DataCenterVipExp2Level(vipPoint)
--	if viplevel >= 1 then
--		AutomaticControlIsEnabled = true
--		if RoundState == kRoundStateOurTurn then
--			StartOurAutoAttack()
--		end
--		ShowAutoAttackPromptFlash()
--		--XCLOG("OK IN TryEnableAutoAttack ... TRY SUCCESS")
--	else
--		ShowFloatMessage("开启自动战斗需要VIP等级达到3级以上.", 2)
--		--XCLOG("OK IN TryEnableAutoAttack ... TRY FAILED")
--		AutomaticControlIsEnabled = false
--		HideAutoAttackPromptFlash()
--	end

	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= AutoAttackEnableUserLevel then
		if RoundState == kRoundStateOurTurn then
			StartOurAutoAttack()
		end
		ShowAutoAttackPromptFlash()
		AutomaticControlIsEnabled = true
		AutoAttackSwitchImg:setImage("png/battle/UI/pve_mt.png")
		-- AutoAttackSwitchLabel:setText("手动")
		AutoAttackSwitchLabel:setText(GetMultiLang("ml_BattleMainFrame&&ManualAttackButton"))
		AutoAttackSwitchLabel:setColor("ffc4f9c6")
	else
		--ToggleDynamicCmdBtnIndicatorOFF()
		--ShowMessage(MainFrame, "tip1", totalCost, "自动战斗功能" .. AutoAttackEnableUserLevel .. "级开启.", nil, nil, ToggleDynamicCmdBtnIndicatorON, nil, false)
		
		-- ShowFloatMessage("托管功能" .. AutoAttackEnableUserLevel .. "级开启.", 1.5)
		ShowFloatMessage(GetMultiLang2("ml_BattleMainFrame&&AutoAttackPrompt", 1, AutoAttackEnableUserLevel), 1.5)
		
		AutomaticControlIsEnabled = false
	end
	return AutomaticControlIsEnabled
end

function DisableAutoAttack()
	AutomaticControlIsEnabled = false
	AutoAttackSwitchImg:setImage("png/battle/UI/pve_at.png")
	-- AutoAttackSwitchLabel:setText("托管")
	AutoAttackSwitchLabel:setText(GetMultiLang("ml_BattleMainFrame&&AutoAttackButton"))
	AutoAttackSwitchLabel:setColor("fff9dcc4")
	AutoAttackPrompt:setHide(true)
end

function ShowAutoAttackUI()
	--XCLOG("OK IN ShowAutoAttackUI")
	AutoAttackSwitchBtn:setHide(false)
	AutoAttackSwitchImg:setHide(false)

	--英文版要隐藏”手动“、“自动”文字
	local channelId = getChannel()
	if channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_WIN_PHONE_8_BRAZIL or channelId == CHANNEL_WIN_PHONE_8_US or channelId == CHANNEL_WIN_PHONE_8_EU or channelId == CHANNEL_WIN_PHONE_8_AU or channelId == CHANNEL_ANDROID_EN_KH 
	 or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS or channelId == CHANNEL_IOS_IDN or channelId == CHANNEL_ANDROID_IDN then
		AutoAttackSwitchLabel:setHide(true)
    else
    	AutoAttackSwitchLabel:setHide(false)
    end
end

function HideAutoAttackUI()
	--XCLOG("OK IN HideAutoAttackUI")
	AutoAttackSwitchBtn:setHide(true)
	AutoAttackPrompt:setHide(true)
	AutoAttackSwitchImg:setHide(true)
	AutoAttackSwitchLabel:setHide(true)
end

function OnPressAutoAttackSwitch(self)
	--XCLOG("OK IN OnPressAutoAttackSwitch ...")
	if IsInTutorial() == true then
		return
	end
	if AutomaticControlIsEnabled == true then
		DisableAutoAttack()
	else
		TryEnableAutoAttack()
	end
end


BattleSpeedUpIsEnabled = false
function BattleSpeedUpSetting()
	local playerLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
	if playerLevel == nil then
		playerLevel = 0
	end
 	local targetLevel = GetBattleSpeedUpLevel()
 	if targetLevel == 0 then
 		HideBattleSpeedUpView()
 		return
 	else
 		ShowBattleSpeedUpView()
 	end

 	if playerLevel < targetLevel then
 		DisableBattleSpeedUp()
 		return
 	end
	--  --XCLOG("OK IN BattleSpeedUpSetting SAAAAAA")
 	if ((ReadDataFromDisk(DISK_DATA_TYPE_ACCOUNT, "BattleSpeedUp") ~= nil) and (ReadDataFromDisk(DISK_DATA_TYPE_ACCOUNT, "BattleSpeedUp") == 1)) then
 		EnableBattleSpeedUp()
 	else
 		DisableBattleSpeedUp()
 	end
end

function OnPressBattleSpeedUpSwitcher()
	local playerLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
 	local targetLevel = GetBattleSpeedUpLevel()
 	if playerLevel < targetLevel then
 		ShowFloatMessage(GetMultiLang2("ml_BattleMainFrame&&BattleSpeedUpOpenLevel", 1, targetLevel), 2.0)
 		DisableBattleSpeedUp()
 		return
 	end
 	if BattleSpeedUpIsEnabled then
 		DisableBattleSpeedUp()
 	else
 		EnableBattleSpeedUp()
 	end
end

function DisableBattleSpeedUp()
	--XCLOG("Motherfucker1")
	BattleSpeedUpIsEnabled = false
	UI:SetBattleSpeedUp(false)
	MainFrame_SwitcherImage:setHide(true)
	WriteDataToDisk( DISK_DATA_TYPE_ACCOUNT, "BattleSpeedUp", 0 )
end

function EnableBattleSpeedUp()
	--XCLOG("Motherfucker2")
	BattleSpeedUpIsEnabled = true
	UI:SetBattleSpeedUp(true)
	MainFrame_SwitcherImage:setHide(false)
	WriteDataToDisk( DISK_DATA_TYPE_ACCOUNT, "BattleSpeedUp", 1 )
end

function HideBattleSpeedUpView()
	MainFrame_BattleSpeedUpSwitcher:setHide(true)
	MainFrame_SwitcherBg:setHide(true)
	MainFrame_SwitcherImage:setHide(true)
	MainFrame_SpeedLabel:setHide(true)
end

function ShowBattleSpeedUpView()
	MainFrame_BattleSpeedUpSwitcher:setHide(false)
	MainFrame_SwitcherBg:setHide(false)
	MainFrame_SwitcherImage:setHide(false)
	MainFrame_SpeedLabel:setHide(false)
end

-- *************************************************
-- Pending Attack Dealer Functions
-- *************************************************

PendingAttackTable 			= nil
PendingAttackTableLength 	= 0
PendingAttackTableSize 		= 0

--即将发生的攻击表初始化
function PendingAttackTableInit()
	PendingAttackTable 			= {}
	PendingAttackTableLength 	= 0
	PendingAttackTableSize 		= 0
end

function ResetPendingAttackTable()
	PendingAttackTable 			= nil
	PendingAttackTable 			= {}
	PendingAttackTableLength 	= 0
	PendingAttackTableSize 		= 0
end

function AddPendingAttack(Pos, AttackType)
	PendingAttackTable[PendingAttackTableSize] = {}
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
			obj = OurTeam[Pos]
			if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
				return PendingAttackTable[i]
			else
				PendingAttackTable[i] = nil
				PendingAttackTableSize = PendingAttackTableSize - 1
			end
		end
	end
	return nil
end

function TriggerPendingAttack()
	for i = 0, PendingAttackTableLength - 1 do
		if PendingAttackTable[i] ~= nil then
			local obj = PendingAttackTable[i]
			OurTeamStartAutoAttack(obj.Pos, obj.AT)
			PendingAttackTable[i] = nil
			PendingAttackTableSize = PendingAttackTableSize - 1
			return
		end
	end
end

function OurTeamStartAutoAttack(pos, AttackType)
	--XCLOG("OK IN OurTeamStartAutoAttack pos : " .. pos .. " AT : " .. AttackType)
	local obj = OurTeam[pos]
	if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
        local tempt = (HasAbnormalStatus(kSideOurSide, pos, kAbnormalStatusTypeTEMPT) > 0)
        local confused = (HasAbnormalStatus(kSideOurSide, pos, kAbnormalStatusTypeCONFUSION) > 0)
        if tempt or confused then
            AttackType = kActionIDAttack
        end
		if AttackType == kActionIDBurstAttack then
			OnSwipeUpCommandButton(CommandBtn[PosToCmdIndex(pos)])
		elseif AttackType == kActionIDAttack then
			OnPressCommandButton(CommandBtn[PosToCmdIndex(pos)])
		end
	end
end




-- *************************************************
-- Battle Functions
-- *************************************************
--战斗初始化
function BattleFunctionInitialization()
	BattleFunctionReset()
end
--重置
function BattleFunctionReset()

end

function RoleStandOnPoint(RoleObj, Side, PointNum)
	local x, y = StandPointToXY(Side, PointNum)
    RoleObj.BaseView:setPosition(x - RoleObj.RoleView.FootPosX, y - RoleObj.RoleView.FootPosY)
end

function RoleStandOnXY(RoleInstance, X, Y)
	local standY = Y - RoleInstance.FootPosY
	RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end

function GetRoleStandOnXY(RoleInstance, X, Y)
	return (X - RoleInstance.FootPosX), (Y - RoleInstance.FootPosY)
end


function StandPointToXY(Side, PointNum)
	--XCLOG("OK IN StandPointToXY ... Side:" .. tostring(Side) )
	--XCLOG("OK IN StandPointToXY ... PointNum:" .. tostring(PointNum))
	local x = 0
	local y = 0
	if PointNum ~= nil then
		if Side == kSideOurSide then
			x = BattleFieldOurPosition[PointNum].x
			y = BattleFieldOurPosition[PointNum].y
		else
			x = BattleFieldEnemyPosition[PointNum].x
			y = BattleFieldEnemyPosition[PointNum].y
		end
	end
	return x, y
end

function AutoSelectPos(Side, Num)
	local t 	= {}
	local c 	= 1
	local et 	= nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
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

	for k,v in pairs(t1) do
		--XCLOG("OK IN AutoSelectPos output t1:" .. tostring(t1[k]))
	end
	return t1
end

function AutoSelectPos2(Side, Num)--
	local t 	= {}
	local c 	= 1
	local et 	= nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	local obj	= nil
	for i = 0, 5 do
		obj = et[i]
		if obj ~= nil and obj.BeingShown == true then
			if i ~= CurrentTargetedEnemyPos then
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

function AutoSelectNotFullHPPos(Side, Num)--随机选择未满血的武侠
	local t 	= {}
	local c 	= 1
	local et 	= nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	local obj	= nil
	for i = 0, 5 do
		obj = et[i]
		if obj ~= nil and obj.BeingShown == true and obj.HP < obj.MaxHP then
			--XCLOG("i..." .. i .. "...obj.HP.." .. obj.HP.. "...obj.MaxHP..." .. obj.MaxHP)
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

function AutoDecideEnemyPos()
	local t 	= {}
	local c 	= 0
	local et 	= BattleInfo[BattleCurrentIndex].EnemyInfo
	local obj	= nil
	for i = 0, 5 do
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

function AutoDecidedEnemyPos(candidateList)  -----
	local t 	= {}
	local c 	= 0
	local et 	= candidateList
	local obj	= nil
	for i = 0, 5 do
		if et[i] ~= nil then
			obj = BattleInfo[BattleCurrentIndex].EnemyInfo[et[i]]
			if obj ~= nil and obj.BeingShown == true then
				t[c] = et[i]
				c = c + 1
			end
		end
	end
    --XCLOG("AutoDecidedEnemyPos c:" .. tostring(c))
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
	for i = 0, 5 do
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
	local et 	= candidateList
	local obj 	= nil
	for i = 0, 5 do
		if et[i] ~= nil then
			--XCLOG("ok in AutoDecideOurTeamPos2..." .. et[i] .. "i:" .. i )
			obj = OurTeam[et[i]]
			if obj ~= nil and obj.BeingShown == true then
				--XCLOG("ok in AutoDecideOurTeamPos2. c.." .. c .. "i" .. i)
				t[c] = et[i]
				c = c + 1
			end
		end
	end
	if c > 0 then
		local b = t[randNum(c)]
		--XCLOG("ok in AutoDecideOurTeamPos2...t[randNum(c)]" .. b)
		return b
	else
		return nil
	end
end

function AutoDecideEnemyTeamPosByHatred()
	local obj 	= nil
	local ht 	= HatredTable[kSideEnemySide]
	local pt 	= nil
	local pl 	= 0
	local p 	= -1
    local maxPos = 6
	for i = 1, maxPos do
		pt = ht[i].Pos
		pl = #pt
		if pl > 0 then
			if pl == 1 then
				p = pt[1]
				obj = BattleInfo[BattleCurrentIndex].EnemyInfo[p]
				if obj ~= nil and obj.BeingShown == true then
					--XCLOG("OK IN AutoDecideEnemyTeamPosByHatred  1RESULT:" .. p)
					return p
				end
			else
				local t = {}
				for k = 1, pl do
					p = pt[k]
					obj = BattleInfo[BattleCurrentIndex].EnemyInfo[p]
					if obj ~= nil and obj.BeingShown == true then
						table.insert(t, p)
					end
				end
				local tpl = #t
				if tpl > 0 then
					local r = randNum(tpl)
					--XCLOG("OK IN AutoDecideEnemyTeamPosByHatred  2RESULT:" .. t[r+1])
					return t[r+1]
				end
			end
		end
	end
	--XCLOG("OK IN AutoDecideEnemyTeamPosByHatred  RESULT:nil")
	return nil
end

function AutoDecideOurTeamPosByHatred()
	local obj 	= nil
	local ht 	= HatredTable[kSideOurSide]
	local pt 	= nil
	local pl 	= 0
	local p 	= -1
    local maxPos = 6
	for i = 1, maxPos do
		pt = ht[i].Pos
		pl = #pt
		if pl > 0 then
			if pl == 1 then
				p = pt[1]
				obj = OurTeam[p]
				if obj ~= nil and obj.BeingShown == true then
					--XCLOG("OK IN AutoDecideOurTeamPosByHatred  1RESULT:" .. p)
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
					--XCLOG("OK IN AutoDecideOurTeamPosByHatred  2RESULT:" .. t[r+1])
					return t[r+1]
				end
			end
		end
	end
	--XCLOG("OK IN AutoDecideOurTeamPosByHatred  RESULT:nil")
	return nil
end

function AutoDecideMaxSpeedPos(Side)
	--XCLOG("AutoDecideMaxSpeedPos...")
	local pos = 0
	local speed = 0
	local speed2 = 0
	local et = 1
	local obj = nil
	local buffValue = 0
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			buffValue = GetBuffInfo(kBuffEffectTypeSpeedPercentage, Side, i)
			speed = obj.Speed * (1 + buffValue)
			if speed > speed2 then
				speed2 = speed
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMaxSpeedPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMinSpeedPos(Side)
	--XCLOG("AutoDecideMinSpeedPos...")
	local pos = 0
	local speed = 0
	local speed2 = 999999
	local et = 1
	local obj = nil
	local buffValue = 0
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			buffValue = GetBuffInfo(kBuffEffectTypeSpeedPercentage, Side, i)
			speed = obj.Speed * (1 + buffValue)
			if speed < speed2 then
				speed2 = speed
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMinSpeedPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMaxAttackPos(Side)
	--XCLOG("AutoDecideMaxAttackPos..")
	local pos = 0
	local attack1 = 0
	local attack2 = -1
	local et = 1
	local obj = nil
	local t = {}
	local AtkBase = nil
	local AtkExt  = nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		-- if obj ~= nil then
        if obj ~= nil and obj.BeingShown == true then -- 加上是否正在显示中的判断，防止选到虽然是最大，但是已经阵亡的目标
			if Side == kSideOurSide then
				AtkBase = obj.Attrib.ATK_POINT
				AtkExt  = obj.Attrib.ATK_ADD	
				AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, Side, i)
				AtkExt 	= AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, Side, i)
				attack1 = AtkBase * AtkExt + ExtraTeamCheerUpAttribs.AtkPoint
			else
				AtkBase = obj.InfoTable.attack
				AtkExt  = 1.0
				AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, Side, i)
				AtkExt 	= AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, Side, i)
				attack1	= AtkBase * AtkExt + RivalExtraTeamCheerUpAttribs.AtkPoint
			end
		end
		--XCLOG("Atk......attack1:" .. tostring(attack1))
		if attack1 > attack2 then
			attack2 = attack1
			pos = i
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMaxAttackPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMinAttackPos(Side)
	--XCLOG("AutoDecideMinAttackPos..")
	local pos = 0
	local attack1 = 0
	local attack2 = 999999
	local et = 1
	local obj = nil
	local t = {}
	local AtkBase = nil
	local AtkExt  = nil
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			if Side == kSideOurSide then
				AtkBase = obj.Attrib.ATK_POINT
				AtkExt  = obj.Attrib.ATK_ADD	
				AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, Side, i)
				AtkExt 	= AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, Side, i)
				attack1 = AtkBase * AtkExt + ExtraTeamCheerUpAttribs.AtkPoint
			else
				AtkBase = obj.InfoTable.attack
				AtkExt  = 1.0
				AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, Side, i)
				AtkExt 	= AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, Side, i)
				attack1	= AtkBase * AtkExt + RivalExtraTeamCheerUpAttribs.AtkPoint
			end
		end
		--XCLOG("Atk......" .. tostring(Atk))
		if attack1 < attack2 then
			attack2 = attack1
			pos = i
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMinAttackPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMaxHPPos(Side)
	--XCLOG("AutoDecideMaxHPPos...")
	local pos = 0
	local hp1 = 0
	local hp2 = 0
	local et = 1
	local obj = nil
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			hp1 = obj.HP
			if hp1 > hp2 then
				hp2 = hp1
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMaxHPPos.." .. json4lua_encode(t))
	return t
end


function AutoDecideMinHPPos(Side)
	--XCLOG("AutoDecideMinHPPos...")
	local pos = 0
	local hp1 = 0
	local hp2 = 9999999999
	local et = 1
	local obj = nil
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			hp1 = obj.HP
			if hp1 < hp2 then
				hp2 = hp1
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMaxHPPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMaxCriticalPos(Side)
	--XCLOG("AutoDecideMaxCriticalPos...")
	local pos = 0
	local critical1 = 0
	local critical2 = 0
	local et = 1
	local buffValue = 0
	local obj = nil
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			buffValue = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, Side, i) / 100
			critical1 = obj.CriticalDmg + buffValue
			if critical1 > critical2 then
				critical2 = critical1
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMaxCriticalPos.." .. json4lua_encode(t))
	return t
end

function AutoDecideMinCriticalPos(Side)
	--XCLOG("AutoDecideMinCriticalPos...")
	local pos = 0
	local critical1 = 0
	local critical2 = 9999999
	local et = 1
	local buffValue = 0
	local obj = nil
	local t = {}
	if Side == kSideOurSide then
		et = OurTeam
	else
		et = BattleInfo[BattleCurrentIndex].EnemyInfo
	end
	for i=0, 5 do
		obj = et[i]
		if obj ~= nil then
			buffValue = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, Side, i) / 100
			critical1 = obj.CriticalDmg + buffValue
			if critical1 < critical2 then
				critical2 = critical1
				pos = i
			end
		end
	end
	table.insert(t,pos)
	--XCLOG("AutoDecideMinCriticalPos.." .. json4lua_encode(t))
	return t
end

-- *************************************************
-- Attack Damage Particles FX  Functions
-- *************************************************
function PlayEnemyDamageParticleFX(aPos, bPos, FXID)
	-- local aObj = OurTeam[aPos]
	PlayDamageParticleFX(aPos, kSideEnemySide, bPos, FXID)
end

function PlayOurDamageParticleFX(aPos, bPos, FXID)
	-- local aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos]
	PlayDamageParticleFX(aPos, kSideOurSide, bPos, FXID)
end

function PlayTatalEnemyDamageParticleFX(Pos, FXID)
	PlayTotalDamageParticleFX(kSideEnemySide, Pos, FXID)
end

function PlayTatalOurDamageParticleFX(Pos, FXID)
	PlayTotalDamageParticleFX(kSideOurSide, Pos, FXID)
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
function CalculateB2EActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor, targetSameSide)
    local aPos = aObj.Pos
    local bPos = bObj.Pos
	--XCLOG("OK IN CalculateB2EActualDamagePoint CriticalFactor:" .. CriticalFactor .. " SparkFactor:" .. SparkFactor .. " ElementVSFactor:" .. ElementVSFactor .. " BatterFactor:" .. BatterFactor )
	--XCLOG("OK IN CalculateB2EActualDamagePoint aPos:" .. aPos .. " bPos:" .. bPos)
	local SkillFactor = 1.0
	local BaseFactor = 1.0 
	
	local AtkBase = aObj.Attrib.ATK_POINT
	local AtkExt  = aObj.Attrib.ATK_ADD
	--XCLOG("OK IN CalculateB2EActualDamagePoint AtkBase:" .. AtkBase .. " AtkExt:" .. AtkExt)
	AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, kSideOurSide, aPos)
	AtkExt = AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, kSideOurSide, aPos)
	--XCLOG("OK IN CalculateB2EActualDamagePoint AtkExt WithBuff:" .. AtkExt .. " AtkBase WithBuff:" .. AtkBase)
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
	
	local DefBase = (targetSameSide == true) and bObj.Attrib.DEF_POINT or bObj.InfoTable.defense
	local DefExt  = 1.0
	
	DefBase = DefBase + GetBuffInfo(kBuffEffectTypeDef, kSideEnemySide, bObj.Pos)
	DefExt = DefExt + GetBuffInfo(kBuffEffectTypeDefPercentage, kSideEnemySide, bObj.Pos)
	--XCLOG("OK IN CalculateB2EActualDamagePoint DefExt WithBuff:" .. DefExt .. " DefBase:" .. DefBase)
	local Def		= DefBase * DefExt + RivalExtraTeamCheerUpAttribs.DefPoint
	local part11 	= (Atk * SkillFactor - Def)
	local part12 	= 0.05 * Atk * SkillFactor
	local part1 	= math.max(part11, part12)
	
	--XCLOG("CalculateB2EActualDamagePoint aObj.DmgAdd .... " .. tostring(aObj.DmgAdd))
	--XCLOG("CalculateB2EActualDamagePoint bObj.DmgAdd .... " .. tostring(bObj.DmgAdd))
	local dmgReduce = bObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideEnemySide, bObj.Pos) / 100)
	local dmgAdd 	= aObj.DmgAdd + (GetBuffInfo(kBuffEffectTypeDmgAdd, kSideOurSide, aPos) / 100)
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
	local  resDmgPoint = BaseFactor * part1 * CriticalFactor * SparkFactor * ElementVSFactorTable[ElementVSFactor] * BatterFactor * (1.0 - dmgReduce + dmgAdd) + absDamage
	--XCLOG("OK IN CalculateB2EActualDamagePoint   resDmgPoint:" .. tostring(resDmgPoint))
	if CurrentBattleStaticInfoTable ~= nil then 
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattle  then 
			return resDmgPoint * AllianceEncourage * 0.05 + resDmgPoint
		end
	end
	return resDmgPoint
end

function CalculateE2BActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor, targetSameSide)
	local aPos = aObj.Pos
    local bPos = bObj.Pos
	--XCLOG("OK IN CalculateE2BActualDamagePoint CriticalFactor:" .. CriticalFactor .. " SparkFactor:" .. SparkFactor .. " ElementVSFactor:" .. ElementVSFactor .. " BatterFactor:" .. BatterFactor .. " targetSameSide:" .. tostring(targetSameSide))
	--XCLOG("OK IN CalculateE2BActualDamagePoint aPos:" .. aPos .. " bPos:" .. bPos)
	local SkillFactor = 1.0
	local BaseFactor = 1.0 
	
	local AtkBase = aObj.InfoTable.attack
	local AtkExt  = 1.0
	
	AtkBase = AtkBase + GetBuffInfo(kBuffEffectTypeAtk, kSideEnemySide, aPos)
	AtkExt = AtkExt + GetBuffInfo(kBuffEffectTypeAtkPercentage, kSideEnemySide, aPos)
	--XCLOG("OK IN CalculateE2BActualDamagePoint AtkExt WithBuff:" .. AtkExt .. " AtkBase Withbuff:" .. tostring(AtkBase))
	local Atk		= AtkBase * AtkExt + RivalExtraTeamCheerUpAttribs.AtkPoint
	local AttackTypeIndex = CurrentEnemyAttackType[aPos]
	if AttackTypeIndex == kActionIDAttack then
		Atk = Atk * aObj.SkillInfo.effectValue
	elseif AttackTypeIndex == kActionIDBurstAttack then
		Atk = Atk * aObj.BigSkillInfo.effectValue
	end
	
	local DefBase = (targetSameSide == true) and bObj.InfoTable.defense or bObj.Attrib.DEF_POINT
	local DefExt  = (targetSameSide == true) and 1 or bObj.Attrib.DEF_ADD
	
	DefBase = DefBase + GetBuffInfo(kBuffEffectTypeDef, kSideOurSide, bObj.Pos)
	DefExt = DefExt + GetBuffInfo(kBuffEffectTypeDefPercentage, kSideOurSide, bObj.Pos)
	--XCLOG("OK IN CalculateE2BActualDamagePoint DefExt WithBuff:" .. DefExt .. " DefBase:" .. DefBase)
	local Def 		= DefBase * DefExt + ExtraTeamCheerUpAttribs.DefPoint
	local part11 	= (Atk * SkillFactor - Def)
	local part12 	= 0.05 * Atk * SkillFactor
	local part1 	= math.max(part11, part12)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part11 " .. part11)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part12 " .. part12)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " part1 " .. part1)
	--XCLOG("OK IN CalculateE2BActualDamagePoint " .. " ElementVSFactor " .. ElementVSFactor)
	if aObj.DmgAdd == nil then
		aObj.DmgAdd = 0
	end
	
	local dmgReduce = bObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideOurSide, bObj.Pos) / 100)
	local dmgAdd 	= aObj.DmgAdd + (GetBuffInfo(kBuffEffectTypeDmgAdd, kSideEnemySide, aPos) / 100)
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

	return (BaseFactor * part1 * CriticalFactor * SparkFactor * ElementVSFactorTable[ElementVSFactor] * BatterFactor * (1.0 - dmgReduce + dmgAdd) + absDamage)
end

function ShowEnemyDamage(aPos, bPos, isCritical, isSpark, targetSameSide)
	--XCLOG("OK IN ShowEnemyDamage targetSameSide:" .. tostring(targetSameSide))
	local aObj = OurTeam[aPos]
	local bObj = (targetSameSide == true) and OurTeam[bPos] or BattleInfo[BattleCurrentIndex].EnemyInfo[bPos]
	if aObj == nil or bObj == nil or bObj.BeingShown == false then
		return
	end
    local attackSide = kSideOurSide
    local targetSide = (targetSameSide == true) and kSideOurSide or kSideEnemySide
	--XCLOG("OK IN ShowEnemyDamage 1  aObj.Element:" .. tostring(aObj.Element) .. " bObj.Element:" .. tostring(bObj.Element) )
	local ElementVSFactor = ElementVSTable[aObj.Element][bObj.Element] + 1
	--XCLOG("OK IN ShowEnemyDamage 2")
	local CriticalFactor 	= 1.0
	--XCLOG("OK IN ShowEnemyDamage 3")
	if isCritical == true then
		CriticalFactor = aObj.CriticalDmg
		local CriticalDmgBuff = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, attackSide, aPos) / 100
		CriticalFactor = CriticalFactor + CriticalDmgBuff
	end
	local SparkFactor	= 1.0
	if isSpark == true then
		SparkFactor = 1.2
	end
	
	local BatterIndex, BatterFirstIndex = BatterAttackGetAttackNum(attackSide, aPos, bPos)
	local BatterFactor = 0
	if BatterIndex > 0 then
		local AttackTypeIndex = CurrentOurAttackType[aPos]
		if AttackTypeIndex == kActionIDAttack then
			BatterFactor = aObj.SkillInfo.batterWeight[BatterIndex] / 100
		elseif AttackTypeIndex == kActionIDBurstAttack then
			-- --XCLOG("..................." .. BatterIndex)
			-- --XCLOG("..........................i" .. tostring(aObj.BigSkillInfo.batterWeight[BatterIndex]))
			BatterFactor = aObj.BigSkillInfo.batterWeight[BatterIndex] / 100
			--XCLOG("eeeeeeeee BatterFactor:" .. tostring(BatterFactor))
		end
	else
		--XCLOG("OK IN ShowEnemyDamage  BatterIndex Error!!!  ourName:" .. aObj.DisplayName .. " BatterIndex:" .. BatterIndex)
	end
	local DamageHP 	= math.ceil(CalculateB2EActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor, targetSameSide))
	--XCLOG("hhhhhhhhh1...................DamageHP:" .. tostring(DamageHP))
	DamageHP = int(DamageHP * GetElementAddtionAttack(aObj.Element))
	--XCLOG("hhhhhhhhh2...................DamageHP:" .. tostring(DamageHP))
	BattleStatsRecordNewAttack(kSideOurSide, aPos, DamageHP)

	if DamageHP <= 0 then
		DamageHP = 0
	end
	--XCLOG("hhhhhhhhh3...................DamageHP:" .. tostring(DamageHP))
    local X, Y = HPShowGetLastPos(targetSide, bPos)
    local XSameSide, YSameSide = HPShowGetLastPos(kSideOurSide, aPos)
	if BatterFirstIndex == BatterIndex then
        X, Y = StandPointToXY(targetSide, bPos)
        Y = Y - bObj.RoleView.FootPosY / 2
        X = X - 15

        XSameSide, YSameSide = StandPointToXY(kSideOurSide, aPos)
        YSameSide = YSameSide - aObj.RoleView.FootPosY / 2
        XSameSide = XSameSide - 15
	end
	local angle = randNum(60) + 60
	if randNum(100) < 35 then
		angle = randNum(240) + 60
	end
	local dis	= randNum(18) + 12
	local rad	= math.rad(angle)
	
	X = X + int(math.cos(rad) * dis)
	Y = Y - int(math.sin(rad) * dis)

    XSameSide = XSameSide + int(math.cos(rad) * dis)
    YSameSide = YSameSide - int(math.sin(rad) * dis)
    HPShowSetLastPos(kSideOurSide, aPos, XSameSide, YSameSide)

    local Size = kHPShowDamageSizeM
    if isCritical then
    	Size = kHPShowDamageSizeL
    end
    HPShowSetLastPos(targetSide, bPos, X, Y)
	ShowHP(DamageHP, X, Y, Size, true)
    if targetSameSide == true then
        OurTeamDropHP(bPos, DamageHP)
    else
        EnemyTeamDropHP(bPos, DamageHP)
        -- added on 20250507 反伤Buff
        local reboundDamageBuffValue = GetBuffInfo(kBuffEffectTypeReboundDamage, kSideEnemySide, bPos) -- value Range [0.0, 1.0]
        if reboundDamageBuffValue ~= 0 then
            local reboundDamage = reboundDamageBuffValue * DamageHP
            ShowHP(reboundDamage, XSameSide, YSameSide, kHPShowDamageSizeM, true)
            OurTeamDropHP(aPos, reboundDamage)
        end
    end

    if IsInStoryMode() == false and targetSameSide ~= true then
        RandomAttackDrop(aObj, bObj, X, Y)
    end
end

function AfterDieDrop(EnemyObj, X, Y)
	--XCLOG("OK IN AfterDieDrop ... ePos:" .. EnemyObj.Pos)
	local DropItemInfoStr 	= ""
	local DropItemInfoTable = nil
	local ItemImgFilePath 	= ""
	
	local DropIndex = 1
	local DropItemID = EnemyObj.DropItem[DropIndex]
	
	while (DropItemID ~= nil) do
		--XCLOG("OK IN AfterDieDrop ... DropItemID:" .. DropItemID)
		DropItemInfoTable = GetDataFromDataCenterByKey("item_base&&" .. DropItemID)		
		if DropItemInfoTable ~= nil then
			ItemImgFilePath = ITEM_TYPE_TO_RES_PATH[DropItemInfoTable.type]
			if ItemImgFilePath ~= nil then
				SetupAttackDropItemImg(ItemImgFilePath .. DropItemInfoTable.iconForAttackDrop)
				NewAttackDropItem(DropItemID, EnemyObj.Pos, X, Y, 1)
			end
		end
        DropIndex = DropIndex + 1
        DropItemID = EnemyObj.DropItem[DropIndex]
    end
end

function AfterDieDropCard(EnemyObj, X, Y)
	--XCLOG("OK IN AfterDieDropCard ... ")
	if IsInTutorial() == true then
		return
	end
	
	local DropCardInfoStr 	= ""
	local DropCardBaseInfoTable = nil
	
	local DropIndex = 1
	local DropCardTable = EnemyObj.DropCard[DropIndex]
	while (DropCardTable ~= nil) do
		--XCLOG("OK IN AfterDieDropCard ... DropCardTable.cardId:" .. DropCardTable.cardId)
		--DropCardInfoStr 		= DataCenterGetUserArchiveObjectString("card_base&&" .. DropCardTable.cardId)
--		DropCardBaseInfoTable 	= json4lua_decode(DropCardInfoStr)
		
		NewAttackDropCard(EnemyObj.Pos, X, Y, 1, DropCardTable.cardId, DropCardTable.xp)
	
        DropIndex = DropIndex + 1
        DropCardTable = EnemyObj.DropCard[DropIndex]
    end
end

function RandomAttackDrop(OurObj, EnemyObj, X, Y)

	local isAlliancebattle = false
	if CurrentBattleStaticInfoTable ~=nil  then
		if CurrentBattleStaticInfoTable.type ==kGuanqiaTypeAllianceBattle or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
			isAlliancebattle = true
		end	
	end
	--XCLOG("OK IN RandomAttackDrop ... ")
	local DropTable = EnemyObj.InfoTable.attackDrop
	local DropTypeNum = 0
	if DropTable ~= nil then
		DropTypeNum = #(DropTable)
	end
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
	if CurrentOurAttackType[OurObj.Pos] == kActionIDBurstAttack and OurObj.BigSkillTargetNum > 1 then
		DropPosibilityDecay = 0.33333		-- 群攻时掉落几率降为原先1/3
	end
	
	--  随机掉落物品  钱 粮食 物品
	if not (IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST) and isAlliancebattle == false then
		
		local DropPosibility = 0
		for i = 1, DropTypeNum do
			DropSlot = DropTable[i]
			RandomNum = randNum(1000)
			DropPosibility = DropSlot[4] * 1000 * DropPosibilityDecay
			if RandomNum <= DropPosibility then
				ItemID = DropSlot[1]
				ItemStr = DataCenterGetUserArchiveObjectString("item_base&&" .. ItemID)
				ItemInfoTable = json4lua_decode(ItemStr)
				ItemType = ItemInfoTable.type
				dcMax = DropSlot[3]
				Amount = DropSlot[2]
				if ItemID == 1 then -- silver
					for dc = 1, dcMax do
						if DropAmountUpToLimit(1, Amount) == true then
							break
						end
						RegisterDrops(1, Amount)
						NewAttackDrop(kAttackDropTypeCoin, EnemyObj.Pos, X, Y, Amount)
					end
				elseif ItemID == 11 then -- food
					for dc = 1, dcMax do
						if DropAmountUpToLimit(11, Amount) == true then
							break
						end
						RegisterDrops(11, Amount)
						NewAttackDrop(kAttackDropTypeFood, EnemyObj.Pos, X, Y, Amount)
					end
				else 							-- item
					if ItemInfoTable ~= nil then
						ItemImgFilePath = ITEM_TYPE_TO_RES_PATH[ItemInfoTable.type]
						if ItemImgFilePath ~= nil then
							SetupAttackDropItemImg(ItemImgFilePath .. ItemInfoTable.iconForAttackDrop)
							for dc = 1, dcMax do
								if DropAmountUpToLimit(ItemID, Amount) == true then
									break
								end
								RegisterDrops(ItemID, Amount)
								NewAttackDrop(kAttackDropTypeItem, EnemyObj.Pos, X, Y, Amount)
							end
						end
					end
				end
			end
		end
	end
	
	--  随机掉落心
	if not (IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST) then
		RandomNum = randNum(1000)
		if RandomNum <= 400 * DropPosibilityDecay then
			NewAttackDrop(kAttackDropTypeHeart, EnemyObj.Pos, X, Y, 1)
		end
	end
	
	--  随机掉落BP
	local BPFlag = true
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		if GetTutorialEventCounter() >= kBattleTutorialStep_Battle1_8 then
			RandomNum = randNum(1000)
			if RandomNum <= 200 then
				NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 10)
				NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 10)
			elseif RandomNum <= 800 then
				NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 10)
			end
		end	
	else
		RandomNum = randNum(1000)
		--XCLOG("OK IN RandomAttackDrop .. DropPosibilityDecay:" .. DropPosibilityDecay .. " RandomNum:" .. RandomNum .. " BPPosibility1:" .. BPPosibility1 .. " BPPosibility2:" .. BPPosibility2 .. " BPPosibility3:" .. BPPosibility3)
		if RandomNum <= BPPosibility1 * DropPosibilityDecay then
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			
		elseif RandomNum <= BPPosibility2 * DropPosibilityDecay then
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			
		elseif RandomNum <= BPPosibility3 * DropPosibilityDecay then
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			NewAttackDrop(kAttackDropTypeBP, EnemyObj.Pos, X, Y, 1)
			
		end
	end
	
end

function BPPosibility( battleType )
	-- body
	if battleType == kGuanqiaTypeNormal or battleType == kGuanqiaTypeBoss then
		BPPosibility1 = 600
		BPPosibility2 = 1000
		BPPosibility3 = 1000
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3

	elseif battleType == kGuanqiaTypeElite then
		BPPosibility1 = 400
		BPPosibility2 = 700
		BPPosibility3 = 0
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3

	elseif battleType == kGuanqiaTypeActivities then
		BPPosibility1 = 400
		BPPosibility2 = 700
		BPPosibility3 = 0
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3

	elseif battleType == kGuanqiaTypeHeros then
		BPPosibility1 = 400
		BPPosibility2 = 700
		BPPosibility3 = 0
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3

	elseif battleType == kGuanqiaTypeElement then
		BPPosibility1 = 400
		BPPosibility2 = 700
		BPPosibility3 = 1000
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3

	elseif battleType == kGuanqiaTypeHUASHANLUNJIAN then
		BPPosibility1 = 600
		BPPosibility2 = 1000
		BPPosibility3 = 0
		BPPosibility1Amount = 1
		BPPosibility2Amount = 2
		BPPosibility3Amount = 3
	
	end
end


-- kGuanqiaTypeNormal 		= 1
-- kGuanqiaTypeBoss		= 2
-- kGuanqiaTypeElite		= 3
-- kGuanqiaTypeActivities 	= 4
-- kGuanqiaTypeHeros		= 5
-- kGuanqiaTypeElement		= 6
-- kGuanqiaTypeHUASHANLUNJIAN = 7


function ShowOurDamage(aPos, bPos, isCritical, isSpark, targetSameSide)
	--XCLOG("OK IN ShowOurDamage targetSameSide:" .. tostring(targetSameSide))
	local aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[aPos]
	local bObj = (targetSameSide == true) and BattleInfo[BattleCurrentIndex].EnemyInfo[bPos] or OurTeam[bPos]
	if aObj == nil or bObj == nil or bObj.BeingShown == false then
		return
	end
    local attackSide = kSideEnemySide
    local targetSide = (targetSameSide == true) and kSideEnemySide or kSideOurSide
	local ElementVSFactor = ElementVSTable[aObj.Element][bObj.Element] + 1
	local CriticalFactor 	= 1.0
	if isCritical == true then
		CriticalFactor = aObj.CriticalDmg
		local CriticalDmgBuff = GetBuffInfo(kBuffEffectTypeExtraCriticalDamage, attackSide, aPos) / 100
		CriticalFactor = CriticalFactor + CriticalDmgBuff
	end
	
	local SparkFactor	= 1.0
	if isSpark == true then
		SparkFactor = 1.2
	end
	local BatterIndex, BatterFirstIndex = BatterAttackGetAttackNum(attackSide, aPos, bPos)	
	local BatterFactor = 0
	if BatterIndex > 0 then
		local AttackTypeIndex = CurrentEnemyAttackType[aPos]
		if AttackTypeIndex == kActionIDAttack then
			BatterFactor = aObj.SkillInfo.batterWeight[BatterIndex] / 100
		elseif AttackTypeIndex == kActionIDBurstAttack then
			BatterFactor = aObj.BigSkillInfo.batterWeight[BatterIndex] / 100
		end
	else
		--XCLOG("OK IN ShowOurDamage  BatterIndex Error!!!" .. " BatterIndex:" .. BatterIndex)
	end
	local DamageHP 	= math.ceil(CalculateE2BActualDamagePoint(aObj, bObj, CriticalFactor, SparkFactor, ElementVSFactor, BatterFactor, targetSameSide))
	DamageHP = int(DamageHP * GetElementAddtionDamage(bObj.Element))
	
	if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement and bObj.IsBeast == true then
		DamageHP = DamageHP * PetHurtRatioInElementBattle
	end

	if DamageHP <= 0 then
		DamageHP = 0
	end
	local X, Y = HPShowGetLastPos(targetSide, bPos)
    local XSameSide, YSameSide = HPShowGetLastPos(kSideEnemySide, aPos)
	if BatterFirstIndex == BatterIndex then
        X, Y = StandPointToXY(targetSide, bPos)
        Y = Y - bObj.RoleView.FootPosY / 2
        X = X - 15

        XSameSide, YSameSide = StandPointToXY(kSideEnemySide, aPos)
        YSameSide = YSameSide - aObj.RoleView.FootPosY / 2
        XSameSide = XSameSide - 15
	end	
	
	local angle = randNum(60) + 60
	if randNum(100) < 35 then
		angle = randNum(240) + 60
	end
	local dis	= randNum(18) + 12
	local rad	= math.rad(angle)
	
	X = X + int(math.cos(rad) * dis)
	Y = Y - int(math.sin(rad) * dis)

    XSameSide = XSameSide + int(math.cos(rad) * dis)
    YSameSide = YSameSide - int(math.sin(rad) * dis)
    HPShowSetLastPos(kSideEnemySide, aPos, XSameSide, YSameSide)

    local Size = kHPShowDamageSizeM
    if isCritical then
    	Size = kHPShowDamageSizeL
    end
    HPShowSetLastPos(targetSide, bPos, X, Y)
	ShowHP(DamageHP, X, Y, Size, true)
    if targetSameSide == true then
        EnemyTeamDropHP(bPos, DamageHP)
    else
        OurTeamDropHP(bPos, DamageHP)
        -- added on 20250507 反伤Buff
        local reboundDamageBuffValue = GetBuffInfo(kBuffEffectTypeReboundDamage, kSideOurSide, bPos) -- value Range [0.0, 1.0]
        if reboundDamageBuffValue ~= 0 then
            local reboundDamage = reboundDamageBuffValue * DamageHP
            ShowHP(reboundDamage, XSameSide, YSameSide, kHPShowDamageSizeM, true)
            EnemyTeamDropHP(aPos, reboundDamage)
        end
    end
end

function PlayEnemyBodyShake(bPos)
	--XCLOG("OK IN PlayEnemyBodyShake")
	local Obj = BattleInfo[BattleCurrentIndex].EnemyInfo[bPos]
	if Obj ~= nil and Obj.HP > 0 then
		RoleShakeByDamage(Obj.RoleView)
	end
end

function PlayOurBodyShake(bPos)
	--XCLOG("OK IN PlayOurBodyShake")
	local Obj = OurTeam[bPos]
	if Obj ~= nil and Obj.HP > 0 then
		RoleShakeByDamage(Obj.RoleView)
	end
end

function RoleShakeByDamage(RoleInstance)
	--XCLOG("OK IN RoleShakeByDamage .. RoleInstance.Pos:" .. RoleInstance.Pos)
	local v 	= RoleInstance.MainView
--	local side	= RoleInstance.Side
--	
--	local x, y = StandPointToXY(side, RoleInstance.Pos)
--    x = x - RoleInstance.FootPosX
--    y = y - RoleInstance.FootPosY
--	v:setPositionTrans(x+5, y+20, x, y, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	v:setPositionTrans(5, 20, 0, 0, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "", 0)
end


function OurTeamDropHP(Pos, Value)
	--XCLOG("OK IN OurTeamDropHP POS:" .. Pos)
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
		RefreshGuangHuanAttrib(Pos)
		bObj.HP = 0
		GoToHeaven(r)
		SetCmdBtnDeadState(CmdSlotID)
	end
	SetCmdBtnHP(CmdSlotID, bObj.HP, bObj.MaxHP)
end

function EnemyTeamDropHP(Pos, Value)
	--XCLOG("OK IN EnemyTeamDropHP POS:" .. Pos)
	local eObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	if eObj.HP <= 0 then
		eObj.HP = 0
		return
	end
	local r = eObj.RoleView
	RoleShakeByDamage(r)
	eObj.HP = eObj.HP - Value
	if eObj.HP <= 0 then
		eObj.HP = 0
	end

	--XCLOG("OK IN EnemyTeamDropHP 1")
	SetEnemyProfessionSlotHP(Pos, eObj.HP, eObj.MaxHP)
	if eObj.InfoTable.enemyType == 4 then
		ResolveBossTriggerByHP(eObj.HP, eObj.MaxHP)
		AddAllianceBattleBossDamage(Value)
	end
	--XCLOG("OK IN EnemyTeamDropHP 2")
	if CurrentTargetedEnemyPos == Pos or CurrentTargetedEnemyPos < 0 then
		--XCLOG("OK IN EnemyTeamDropHP 3")
		SetupEnemyInfoPanel(Pos)
		--XCLOG("OK IN EnemyTeamDropHP 4")
	end
end

function GoToHeavenAndGoToHell()
	local obj = nil
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP <= 0 and obj.BeingShown == true then
			GoToHeaven(obj.RoleView)
		end
	end
	for i = 0, 5 do
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
		if obj ~= nil and obj.HP <= 0 and obj.BeingShown == true then
			GoToHell(obj.RoleView)
		end
	end
end

function GoToHeaven(RoleInstance)
	local v = OurTeam[RoleInstance.Pos].BaseView
	if v:isHide() == true then
		return
	end
	AddInKillHeroAnimationCount()
	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	OurTeam[Pos].BeingShown = false
	SmartHideBuffIcon(kSideOurSide, Pos)
	HideAbnormalStatusIndicator(Pos)
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans1", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 2.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans2", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHeavenTrans3", "AfterGoToHeaven", Pos, kBattleMainIUGroupID)
	DeleteBuffByPos(kSideOurSide, Pos)
	RemoveAllAbnormalStatus(kSideOurSide, Pos)
	OurTeam[Pos].MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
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
	DecInProgressActionCount()
	local v = OurTeam[ud].RoleView.MainView
	v:setRenderScaleX(1.0)
	v:setRenderScaleY(1.0)
	v:setAlpha(255)
	local v1 = OurTeam[ud].BaseView
	v1:setHide(true)
	MinusInKillHeroAnimationCount()

end
 
function GoToHell(RoleInstance)
	local v = RoleInstance.MainView
	if v:isHide() == true then
		return
	end
	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	TargetSelectBtn[Pos]:setHide(true)
	HideEnemyProfessionSlot(Pos)
	SmartHideBuffIcon(kSideEnemySide, Pos)
	BeforeGoToHell(0, 0, Pos)
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans1", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 2.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans2", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "GoToHellTrans3", "AfterGoToHell", Pos, kBattleMainIUGroupID)
end

function BeforeGoToHell(ft, c, ud)
	local EnemyObj 		= BattleInfo[BattleCurrentIndex].EnemyInfo[ud]
	local X, Y			= StandPointToXY(kSideEnemySide, ud)
    X					= X + randNum(30) -  15
    local BodyCenterY 	= Y - EnemyObj.RoleView.FootPosY / 2
    if IsInStoryMode() == false then
    	AfterDieDrop(EnemyObj, X, BodyCenterY)
    end
	EnemyObj.BeingShown = false
	if CurrentTargetedEnemyPos~= nil and CurrentTargetedEnemyPos == ud then
		local Pos = AutoDecideEnemyPos()
		if Pos ~= nil and IsInStoryMode() == false then
			SetupEnemyInfoPanel(Pos)
			if TargetCrosshairIsShown() then
				ShowTargetCrosshair(Pos)
			end
		else
			HideTargetCrosshair()
		end
	end
	
	local el = CheckLivingEnemyNum()
	if el <= 0 then
		--XCLOG("OK IN BeforeGoToHell... el:" .. el)
		HideCmdBtnIndicators()
		DisableOurTeamAction()
	end
	EnemyObj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function GoToHellTrans1(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleX(c)
end

function GoToHellTrans2(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleY(c)
end

function GoToHellTrans3(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setAlpha(c)
end

function AfterGoToHell(ft, c, ud)
	DecInProgressActionCount()
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].BaseView
	v:setHide(true)
	local EnemyObj 			= BattleInfo[BattleCurrentIndex].EnemyInfo[ud]
	local X, Y				= StandPointToXY(kSideEnemySide, ud)
    X						= X
    local BodyCenterY 		= Y - EnemyObj.RoleView.FootPosY / 2
    if IsInStoryMode() == false then
		AfterDieDropCard(EnemyObj, X, BodyCenterY)
	end
end

-- *************************************************
-- HP Show Functions
-- *************************************************

HPShowDamageSizeScaleTable 	= {[0]=0.45, 0.45, 0.65, 0.75}
HPShowCureSizeScaleTable 	= {[0]=0.45, 0.45, 0.65, 0.75}

HPShowLastPosTable = {}

--初始化掉血view
function HPShowInitialization()
--	HPShowGCTimer = thisGroup:StoneTimerRegisterCallBack("HPShowGCTimerFunction", 2.0, true)
--StoneTimerEnableTimer(HPShowGCTimer)
 	--注册，开启了定时器
	HPShowGCTimer = RegistTimerEvent(2.0, HPShowGCTimerFunction, nil)
	EnableTimer(HPShowGCTimer)
	HPShowContainer = MainFrame_BattleFieldFrame_Field_FL_HPLayer
	HPShowReset()
	
	
	HPShowLastPosTable[kSideOurSide] = {}
	HPShowLastPosTable[kSideEnemySide] = {}
	
	for i = 0, 5 do
		HPShowLastPosTable[kSideOurSide][i] = {}
		HPShowLastPosTable[kSideOurSide][i].x = 0
		HPShowLastPosTable[kSideOurSide][i].y = 0
		
		HPShowLastPosTable[kSideEnemySide][i] = {}
		HPShowLastPosTable[kSideEnemySide][i].x = 0
		HPShowLastPosTable[kSideEnemySide][i].y = 0
	end
end
--重置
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

--定时器函数
--将显示掉血值的view清空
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
	baseview:setScaleTrans(ss, es, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, ANCHOR_CENTER, 0.2, 0.0, "", "", "OnHPShowScaleDone", index, kBattleMainIUGroupID)
	baseview:setPositionTrans(sx, sy, X - 60 * es, Y - 30 * es, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "OnHPShowShakeDone", index, kBattleMainIUGroupID)
end

function OnHPShowScaleDone(ft, count, ud)
	local item = HPShowTable[ud]
	if item ~= nil then
		item.ScaleDone = true
	end
end

function OnHPShowShakeDone(ft, count, ud)
	--XCLOG("OK IN OnHPShowShakeDone...")
	local item = HPShowTable[ud]
	if item ~= nil then
		item.ShakeDone = true
		item.View:setAlphaTrans(255, 0, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.5, 0.5, "", "", "OnHPShowFadeDone", ud, kBattleMainIUGroupID)
	end
end

function OnHPShowFadeDone(ft, count, ud)
	--XCLOG("OK IN OnHPShowFadeDone...")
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

function ShowBP(X, Y, Side, pos, BPCount)
	--XCLOG("OK IN SHOW BP" .. "pos" .. pos .. "   " .. tostring(BPCount))
	local imgPath = nil
	local newCount = 0
	if BPCount < 0 then
		imgPath = "png/battle/Numbers/Bp/minus.png"
		newCount = -BPCount
	else
		imgPath = "png/battle/Numbers/Bp/+.png"
		newCount = BPCount
	end
	local curRestoreBpView = nil
	if Side == kSideOurSide then
		curRestoreBpView = CommandBtnRestoreBPView[pos].RestoreBPView
	else
		curRestoreBpView = nil
	end
	
	--XCLOG("OK SHOW pospospos " .. tostring(pos))
	
	if curRestoreBpView ~= nil then
		CommandBtnRestoreBPView[pos]:setHide(false)
		local baseview = AddView(CommandBtnRestoreBPView[pos], pos, 0, 0, 120, 60, false, false)
		local subview1 = AddImageView(baseview, "bp", 0, 0, 30, 30, false, false, false, "png/battle/Numbers/Bp/bp.png", true)
		local subview2 = AddImageView(baseview, "bp", 30, 0, 30, 30, false, false, false, imgPath, true)
		local subview3 = AddImageView(baseview, "bp", 60, 0, 30, 30, false, false, false, "png/battle/Numbers/Bp/" .. newCount ..".png", true)

		local posX = curRestoreBpView:getX()
		local posY = curRestoreBpView:getY()
		local sy   = posY + 50
		
		baseview:setPositionTrans(posX, sy, posX, posY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "")
	end
	

	local baseview = AddView(BPShowContainer, pos, X, Y, 120, 60, false, false)
	
	local subview1 = AddImageView(baseview, "bp", 0, 0, 30, 30, false, false, false, "png/battle/Numbers/Bp/bp.png", true)
	local subview2 = AddImageView(baseview, "bp", 30, 0, 30, 30, false, false, false, imgPath, true)
	local subview3 = AddImageView(baseview, "bp", 60, 0, 30, 30, false, false, false, "png/battle/Numbers/Bp/" .. newCount ..".png", true)

	local st 		= {[0]=-1, 1}
	local offsetX 	= (randNum(30) + 20)
	local offsetY 	= (randNum(15) + 20)
	local sx 		= X + offsetX
	local sy 		= Y + offsetY
	baseview:setPositionTrans(sx, sy, X, Y, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "OnBPShowShakeDone",pos)
end

function OnBPShowShakeDone(ft,count, ud)
	--XCLOG("OnBPShowShakeDone...tag..." .. tostring(ft) .. ".." .. tostring(count) .. ".." .. tostring(ud))
	BPShowContainer:deleteSubView(ud)
	--HPShowContainer:deleteAllSubView()
	CommandBtnRestoreBPView[ud]:deleteAllSubView()
	--CommandBtnRestoreBPView[ud]:setHide(true)
end

-- *************************************************
-- Transition Functions
-- *************************************************
BTView			= nil
BTCurrentIndex 	= 0
BTTotalNum 		= 0

BTProgressView 	= nil
BTProgressText 	= nil
BTBossWarningView = nil

--获得xml中的控件，设置相关属性
function TransitionInitialization()
	BTView			= MainFrame_BattleTransition
	BTProgressView 	= MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress
	BTProgressText 	= MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text
	BTBossWarningView = MainFrame_BattleFieldFrame_Field_BossWarningFX

	RoundCounterView = MainFrame_BattleFieldFrame_EnemyHPPanel_RoundCounterView
	RoundCounterText = MainFrame_BattleFieldFrame_EnemyHPPanel_RoundCounterView_RoundCounter
	
	BTProgressView:setHide(false)
--	BTProgressView:setRenderScale(0.7)
	-- RoundCounterView:setHide(false)

	BTBossWarningView:setRenderScale(0.5)
	BTBossWarningView:setHide(true)
--	MainFrame_BattleTransition_BossWarning:setRenderScaleAnchor(ANCHOR_CENTER)
--	MainFrame_BattleTransition_BossWarning:setRenderScale(0.7)
--	MainFrame_BattleTransition_BossWarning:setAlpha(0)
end

function SetupProgressPage()
	TraceMaskState("SetupProgressPage ENTER")
	BTTotalNum = BattleTotalNum
	BTView:setX(890)
	BTView:setHide(true)
	TraceMaskState("SetupProgressPage AFTER_RESET_BT")
end


function StartTrans(CurrentIndex)
	BattleTransitionIsFinished = false
	if BTTotalNum < 2 then
		return
	end
	BTCurrentIndex 	= CurrentIndex
	
	if BTCurrentIndex >= BTTotalNum - 1 then
		StopBackgroundMusic()
		PlayVoicePrompt(2, 6, MainFrame)			--07头目出现，少侠当心
		PlaySoundEffect(BattleBossWarningSoundID, false)
		BTBossWarningView:setHide(false)
		BTBossWarningView:setDelayEvent(0.5, "StartWipeIn", 0, kBattleMainIUGroupID)
	else
		StartWipeIn()
	end
end

function StartWipeIn()
	TraceMaskState("StartWipeIn BEFORE_SHOW_BT")
	BTView:setHide(false)
	BTView:setValueTrans(890, -246, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.8, 0.0, "", "DuringWipeIn", "AfterWipeIn", 0, kBattleMainIUGroupID)
	TraceMaskState("StartWipeIn AFTER_SHOW_BT")
end

function DuringWipeIn(ft, c, ud)
	BTView:setX(c)
end

function AfterWipeIn()
	--XCLOG("OK IN AfterWipeIn ... ")
	TraceMaskState("AfterWipeIn ENTER")
	StopRoundCircle()
	--XCLOG("OK IN AfterWipeIn:" .. BTCurrentIndex .. " BTTotalNum:" .. BTTotalNum)

	BTProgressView:setHide(false)
	RoundLimitCtrlReset()
	BTProgressText:setText(tostring(BTCurrentIndex+1) .."/".. tostring(BTTotalNum) )
--	BTProgressView:setAlpha(255)
--	BTProgressView:setRenderScale(0.7)
--  BTProgressView:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.7, 1.0, "", "", "AfterBTProgressTextFadeOut", 0, kBattleMainIUGroupID)
--	BTProgressView:setScaleTrans(0.7, 2.0, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.9, 1.0, "", "", "", 0, kBattleMainIUGroupID)
	BTBossWarningView:setHide(true)
	OnStartBattle()
	BTView:setValueTrans(-246, -1382, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.8, 0.0, "", "DuringWipeOut", "AfterWipeOut", 0, kBattleMainIUGroupID)
	TraceMaskState("AfterWipeIn AFTER_WIPE_OUT_START")
end

function DuringWipeOut(ft, c, ud)
	BTView:setX(c)
end

function AfterWipeOut()
	TraceMaskState("AfterWipeOut ENTER")
	BattleTransitionIsFinished = true
	BTView:setHide(true)
	TraceMaskState("AfterWipeOut AFTER_HIDE_BT")
	
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		local test_flag = false
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_1) then
			test_flag = true
		end
		if test_flag == true then
			ClearRookieGuideMask()                                --隐藏所有向导遮罩
			ShowTutorialStep(kBattleTutorialStep_Battle1_1)
		end
	end	
end

function AfterBTProgressTextFadeOut(ft, c, ud)
	BTProgressView:setHide(false)
end

--function ShowBossWarning()
--	--XCLOG("OK IN ShowBossWarning")
--	PlayBossWarnSound()
--end
--
--function PlayBossWarnSound()
--	--XCLOG("OK IN PlayBossWarnSound")
--	PlaySoundEffect(BattleBossWarningSoundID, false)
--
--	MainFrame_BattleTransition_BossWarning:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.4, 2.0, "", "", "HideBossWarningFXView", 0)
--	MainFrame:setValueTrans(0, 0, TWEEN_TYPE_SINE, TWEEN_DIR_EASEIN, 0.8, 2.0, "", "", "StartBossBattle", 0)
--end
--
--function HideBossWarningFXView()
--	MainFrame_BattleTransition_BossWarning:setHide(true)
--end
--
--function StartBossBattle()
--	OnStartBattle()
--	BTView:setValueTrans(-246, 890, TWEEN_TYPE_SINE, TWEEN_DIR_EASEIN, 0.4, 0.0, "", "DuringWipeOut", "AfterWipeOut", 0)
--end





-- *************************************************
-- DamageParticleFX Functions
-- *************************************************
kDamageParticleFXGeneralScale = 1.0
DPFXTable = {}
DPFXTable[kSideOurSide] = {}
DPFXTable[kSideEnemySide] = {}

--初始化伤害数字显示相关
function DamageParticleFXInitialization()
    for toPos = 0, 5 do
        DPFXTable[kSideOurSide][toPos] = {} 
		DPFXTable[kSideOurSide][toPos].BaseView 		= {}
		DPFXTable[kSideOurSide][toPos].FXView 			= {}
		DPFXTable[kSideOurSide][toPos].TotalBaseView 	= nil
		DPFXTable[kSideOurSide][toPos].TotalFXView 		= nil
		for fromPos = 0, 5 do
			DPFXTable[kSideOurSide][toPos].BaseView[fromPos] 		= nil
			DPFXTable[kSideOurSide][toPos].FXView[fromPos] 			= nil
		end
		
		DPFXTable[kSideEnemySide][toPos] = {} 
		DPFXTable[kSideEnemySide][toPos].BaseView 		= {}
		DPFXTable[kSideEnemySide][toPos].FXView			= {}
		DPFXTable[kSideEnemySide][toPos].TotalBaseView 	= nil
		DPFXTable[kSideEnemySide][toPos].TotalFXView	= nil
		for fromPos = 0, 5 do	
			DPFXTable[kSideEnemySide][toPos].BaseView[fromPos] 		= nil
			DPFXTable[kSideEnemySide][toPos].FXView[fromPos]		= nil
		end
	end
	DamageParticleFXReset()
end

--重置
function DamageParticleFXReset()
	
end

function HideDamageParticleFXView(Side, Pos)
	local bv = nil
	local fx = nil
	for fromPos = 0, 5 do
		bv = DPFXTable[Side][Pos].BaseView[fromPos]
		fx = DPFXTable[Side][Pos].FXView[fromPos]
		if bv ~= nil then
			bv:setHide(true)
		end
		if fx ~= nil then
			fx:setHide(true)
		end
	end
end

function HideTotalDamageParticleFXView(Side)
	local bv = nil
	local fx = nil
	for fromPos = 0, 5 do
		bv = DPFXTable[Side][fromPos].TotalBaseView 
		fx = DPFXTable[Side][fromPos].TotalFXView
		if bv ~= nil then
			bv:setHide(true)
		end
		if fx ~= nil then
			fx:setHide(true)
		end
	end
end


function AddDamageParticleFXView(side, toPos, fromPos, OffsetX, OffsetY)
	if DPFXTable[side][toPos].BaseView[fromPos] ~= nil and DPFXTable[side][toPos].FXView[fromPos] ~= nil then
		--XCLOG("AddDamageParticleFXView .... 0")
		return
	end
	--XCLOG("AddDamageParticleFXView .... 1")
	local X, Y = StandPointToXY(side, toPos)
	local Y = Y - OffsetY + 5
	local bv = AddView(BFActionLayer, "dmgfx" .. tostring(side)..tostring(toPos)..tostring(fromPos), X, Y, 10, OffsetY, false, true)
	local fx = bv:addControl("ParticleView");
    fx:setTag("dmgfx" .. tostring(side)..tostring(toPos)..tostring(fromPos))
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
    
    DPFXTable[side][toPos].BaseView[fromPos] 	= bv
    DPFXTable[side][toPos].FXView[fromPos] 		= fx
end

function AddTotalDamageParticleFXView(side, fromPos)
	--XCLOG("OK IN AddTotalDamageParticleFXView")
	if DPFXTable[side][fromPos].TotalBaseView ~= nil and DPFXTable[side][fromPos].TotalFXView ~= nil then
		--XCLOG("OK IN RETURN")
		return
	end
	local X, Y = StandPointToXY(side, 0)
	Y = Y + 5
	local bv = AddView(BFActionLayer, "totaldmgfx" .. tostring(side)..tostring(fromPos), X, Y, 10, 10, false, true)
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
    bv:setUserDataForUpdateZ(99999 + fromPos)
    bv:setPosition(X, Y)
    
    DPFXTable[side][fromPos].TotalBaseView 	= bv
    DPFXTable[side][fromPos].TotalFXView 	= fx
end


function PlayDamageParticleFX(fromPos, toSide, toPos, FXID)
	--XCLOG("OK IN PlayDamageParticleFX " .. " fromPos:" .. tostring(fromPos) .. " toSide:" .. tostring(toSide) .. " toPos:" .. tostring(toPos) .. " fx:" .. tostring(FXID))
	local bv = DPFXTable[toSide][toPos].BaseView[fromPos]
	local fx = DPFXTable[toSide][toPos].FXView[fromPos]
	if bv == nil or fx == nil then
		--XCLOG("OK IN PlayDamageParticleFX RETURN ")
		return
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(FXID)
    fx:setParticleLoop(1)
    local PosTag = toPos * 10 + fromPos
    if toSide == kSideOurSide then
		fx:setParticleCallbackWithUserData("OnOurDamageParticleFXPlayEnd", PosTag)
	else
		fx:setParticleCallbackWithUserData("OnEnemyDamageParticleFXPlayEnd", PosTag)
	end
end

function PlayTotalDamageParticleFX(side, fromPos, FXID)
	--XCLOG("OK IN PlayTotalDamageParticleFX pos:" .. fromPos .. " FXID:" .. FXID)
	local bv = DPFXTable[side][fromPos].TotalBaseView
	local fx = DPFXTable[side][fromPos].TotalFXView
	if bv == nil or fx == nil then
		--XCLOG("OK IN PlayTotalDamageParticleFX RETURN ")
		return
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton(FXID)
    fx:setParticleLoop(1)
    if side == kSideOurSide then
		fx:setParticleCallbackWithUserData("OnOurTotalDamageParticleFXPlayEnd", fromPos)
	else
		fx:setParticleCallbackWithUserData("OnEnemyTotalDamageParticleFXPlayEnd", fromPos)
	end
end

function OnEnemyTotalDamageParticleFXPlayEnd(view, fromPos)
	--XCLOG("OK IN OnEnemyTotalDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideEnemySide][fromPos].TotalBaseView
	local fx = DPFXTable[kSideEnemySide][fromPos].TotalFXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end

function OnOurTotalDamageParticleFXPlayEnd(view, fromPos)
	--XCLOG("OK IN OnOurTotalDamageParticleFXPlayEnd")
	local bv = DPFXTable[kSideOurSide][fromPos].TotalBaseView
	local fx = DPFXTable[kSideOurSide][fromPos].TotalFXView
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end



function OnEnemyDamageParticleFXPlayEnd(view, PosTag)
	--XCLOG("OK IN OnEnemyDamageParticleFXPlayEnd")
	local toPos 	= int(PosTag / 10)
	local fromPos 	= int(PosTag % 10)
	local bv = DPFXTable[kSideEnemySide][toPos].BaseView[fromPos]
	local fx = DPFXTable[kSideEnemySide][toPos].FXView[fromPos]
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end

function OnOurDamageParticleFXPlayEnd(view, PosTag)
	--XCLOG("OK IN OnEnemyDamageParticleFXPlayEnd")
	local toPos 	= int(PosTag / 10)
	local fromPos 	= int(PosTag % 10)
	local bv = DPFXTable[kSideOurSide][toPos].BaseView[fromPos]
	local fx = DPFXTable[kSideOurSide][toPos].FXView[fromPos]
	bv:setHide(true)
	fx:setHide(true)
	fx:releaseParticleFXResource()
end







function SendRoleActionEventMessage(Role, EventStr)	
	local kvs = Split(EventStr,";")
	local kvCount = #kvs
	local kv
    local roleTargetSameSide = Role.TargetSameSide
	for i = 1, kvCount do
		if kvs[i] ~= "" then
			kv = Split(kvs[i], ":")
			local EventIDStr 	= kv[1]
			local ResIndexStr 	= kv[2]
			--XCLOG("OK IN  SendRoleActionEventMessage EventIDStr : " .. tostring(EventIDStr) .. " ResIndexStr : " .. tostring(ResIndexStr))
			if EventIDStr ~= nil and ResIndexStr ~= nil then
				local EventID 	= tonumber(EventIDStr)
				local ResIndex 	= tonumber(ResIndexStr)		
				if EventID == kActionEventSingleDamage then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 1")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					--XCLOG("OK IN SendRoleActionEventMessage Pos 2" .. "Role.TargetPos " .. Role.TargetPos .. "ResIndex ".. ResIndex)
					if ResIndex < 0 then
						bos:writeByte(Role.TargetPos)
					else
						bos:writeByte(ResIndex)
					end
					local bin = OutputStreamToInputStream(bos)
					OnEventDamageHappened(bin)
					
				elseif EventID == kActionEventTotalDamage then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 3")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
                    if roleTargetSameSide == true then
                        bos:writeByte(Role.Side)
                    else
                        bos:writeByte(OppositeSide(Role.Side))
                    end
					local st = Split(ResIndexStr, ",")
					if st[1] ~= nil and st[2] ~= nil then
						local index 	= tonumber(st[1])
						local fxindex 	= tonumber(st[2])
						--XCLOG("OK IN SendRoleActionEventMessage Pos 4")
						if index < 0 then
							bos:writeByte(Role.TargetPos)
						else
							bos:writeByte(index)
						end
						--XCLOG("adfdgga/----1")
						--XCLOG("fxindex..."..fxindex)
						--XCLOG("OK IN RoleActionEventParticleFXTable[fxindex]：" .. RoleActionEventParticleFXTable[fxindex])
						bos:writeUTF8(RoleActionEventParticleFXTable[fxindex])
						--XCLOG("adfdgga/----2")
						local bin = OutputStreamToInputStream(bos)
						--XCLOG("adfdgga/----3")
						sendEvent(LOCAL_EVENT_ATTACK_PLAY_SINGLE_PARTICLE_FX, bin, "BattleMainFrame")
						--XCLOG("adfdgga/----4")
						OnEventPlaySingleDamageParticleFX(bin)
						--XCLOG("adfdgga/----5")
					end
					
				elseif EventID == kActionEventPlayParticleFX then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 5")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					bos:writeUTF8(RoleActionEventParticleFXTable[ResIndex])
					local bin = OutputStreamToInputStream(bos)
					OnEventPlayDamageParticleFX(bin)
					
				elseif EventID == kActionEventPlaySound then
					PlaySoundEffect(SoundEffectIDTable[RoleActionEventSoundTable[ResIndex]], false)
					
				elseif EventID == kActionEventBodyShake then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 6")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
                    if roleTargetSameSide == true then
                        bos:writeByte(Role.Side)
                    else
                        bos:writeByte(OppositeSide(Role.Side))
                    end
					--XCLOG("OK IN SendRoleActionEventMessage Pos 7")
					if ResIndex < 0 then
						bos:writeByte(Role.TargetPos)
					else
						bos:writeByte(ResIndex)
					end
					local bin = OutputStreamToInputStream(bos)
					OnEventBodyShake(bin)
					
				elseif EventID == kActionEventSingleBuf then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 8")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					bos:writeByte(Role.TargetPos)
					local bin = OutputStreamToInputStream(bos)
					OnEventAddBuff(bin)
					
				elseif EventID == kActionEventTotalBuf then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 9")
					bos:writeByte(Role.Side)
					bos:writeByte(Role.Pos)
					--XCLOG("ResIndexStr.. " .. tostring(ResIndexStr))
					local st = Split(ResIndexStr, ",")
					if st[1] ~= nil and st[2] ~= nil then
						local index 	= tonumber(st[1])
						local fxindex 	= tonumber(st[2])
						--XCLOG("OK IN SendRoleActionEventMessage Pos 10")
						if index < 0 then
							bos:writeByte(Role.TargetPos)
						else
							bos:writeByte(index)
						end
						--XCLOG("RoleActionEventParticleFXTable..."..tostring(RoleActionEventParticleFXTable))
						--XCLOG("RoleActionEventParticleFXTable..."..tostring(fxindex))
						bos:writeUTF8(RoleActionEventParticleFXTable[fxindex])
						local bin = OutputStreamToInputStream(bos)
						OnEventPlayOurSingleParticleFX(bin)
					end
					
				elseif EventID == kActionEventPlayParticleFX2 then
					local bos = ByteArrayOutputStream()
					--XCLOG("OK IN SendRoleActionEventMessage Pos 11")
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


function OnPressPreviewBtn(self)
	--XCLOG("OK IN OnPressPreviewBtn")
--	GenerateRealEventTable(CurrentSelectedRoleName, CurrentSelectedActionName)
	local EPos = CurrentTargetedEnemyPos
	if EPos < 0 then
		EPos = 0
	end
	StartOurAttack(kActionIDAttack, 0, EPos)
end

function OnSlideRightPreviewBtn(self)
	--XCLOG("OK IN OnSlideRightPreviewBtn")
--	GenerateRealEventTable(CurrentSelectedRoleName, CurrentSelectedActionName)
	local EPos = CurrentTargetedEnemyPos
	if EPos < 0 then
		EPos = 0
	end
	StartOurAttack(kActionIDBurstAttack, 0, EPos)
end

function StartOurAttack(AttackType, aPos, bPos, targetSameSide)
	--XCLOG("OK IN StartOurAttack ... AttackType:" .. AttackType .. " aPos:" .. aPos .. " targetSameSide:" .. tostring(targetSameSide))
	CurrentOurAttackType[aPos] = AttackType
	local RoleInstance = OurTeam[aPos].RoleView
	local ActionInstance
	if AttackType == kActionIDAttack then
		ActionInstance = RoleInstance.Actions[kActionIDAttack]
	else
		ActionInstance = RoleInstance.Actions[kActionIDBurstAttack]
	end
	if AttackType == kActionIDBurstAttack then
		SetCmdBtnBP(PosToCmdIndex(aPos), 0, OurTeam[aPos].MaxBP)
	end
	
	--XCLOG("OK IN StartOurAttack ... ActionInstance.AttackType:" .. tostring(ActionInstance.AttackType))
	
	if ActionInstance.AttackType == kAttackShowTypeMA then
		OurAttack(aPos, bPos, targetSameSide)
	elseif ActionInstance.AttackType == kAttackShowTypeSA then
		OurAttackSA(aPos, bPos, targetSameSide)
	elseif ActionInstance.AttackType == kAttackShowTypeDSA then
		OurAttackDSA(aPos, bPos, targetSameSide)
	end
end

function TriggerOneEnemyAttack(AttackType, aPos, bPos, targetSameSide)
	--XCLOG("OK IN TriggerOneEnemyAttack ... AttackType:" .. AttackType .. " aPos:" .. aPos .. " bPos:" .. tostring(bPos) .. " targetSameSide:" .. tostring(targetSameSide))
	CurrentEnemyAttackType[aPos] = AttackType
	local RoleInstance 		= BattleInfo[BattleCurrentIndex].EnemyInfo[aPos].RoleView
	local ActionInstance	
	if AttackType == kActionIDAttack then
		ActionInstance = RoleInstance.Actions[kActionIDAttack]
	else
		ActionInstance = RoleInstance.Actions[kActionIDBurstAttack]
	end
	if ActionInstance.AttackType == kAttackShowTypeMA then
		EnemyAttack(aPos, bPos, targetSameSide)
	elseif ActionInstance.AttackType == kAttackShowTypeSA then
		EnemyAttackSA(aPos, bPos, targetSameSide)
	elseif ActionInstance.AttackType == kAttackShowTypeDSA then
		EnemyAttackDSA(aPos, bPos, targetSameSide)
	end
end

function AfterBurstAttackInFirstBattleTutorial()
	ShowNormalIndicator(1)
end
 

CurrentTargetNum = nil
CurrentTargetNum1 = nil           
function OnSwipeUpCommandButton(self)
	AttackStoryMode = false
	--XCLOG("OK IN OnSwipeUpCommandButton 1")
	local CmdSlotID = tonumber(self:getTag())
	if CmdSlotID == nil or RoundCounter <= 0 then
		return
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 2")
	CmdSlotID = CmdSlotID - 1
	--XCLOG("OK IN OnSwipeUpCommandButton 3 CmdSlotID:" .. CmdSlotID)
	local BPos = CmdIndexToPos(CmdSlotID)
	if CurrentOurAttackType[BPos] ~= kActionIDNone then
		--XCLOG("OK SHOW IN CurrentOurAttackType[BPos] return")
		return
	end
	--XCLOG("OK IN OnSwipeUpCommandButton 4")
	if CheckLivingEnemyNum() <= 0 then
		--XCLOG("OK SHOW IN CheckLivingEnemyNum return")
		return
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 5")
	local obj = OurTeam[BPos]
	--XCLOG("OK SHOW obj.BP 111 obj ")
	if obj.BP < obj.MaxBP or HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSILENT) ~= 0 then
		OnPressCommandButton(self)
		return
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 6")

	if HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSLEEP) ~= nil and HasAbnormalStatus(kSideOurSide, obj.Pos, kAbnormalStatusTypeSLEEP) ~= 0 then
		OnPressCommandButton(self)
		return
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 7")
	if obj.MaxBP <= 0 then
		OnPressCommandButton(self)
		return
	end

    --XCLOG("OK IN OnSwipeUpCommandButton 8")
    --OurTeam[BPos].RoleView.RandomTargets = {}
    OurTeam[BPos].RoleView.RandomTargets = nil 
    OurTeam[BPos].RoleView.RandomTargets = {}
	--XCLOG("OnSwipeUpCommandButton...  CurrentTargetedEnemyPos  ... " .. tostring(CurrentTargetedEnemyPos))
	local EPos = CurrentTargetedEnemyPos
    local tn = obj.BigSkillInfo.targetNum
    local ev = obj.BigSkillInfo.effectType
    obj.CurrentTargetNum = tn
    -- if tn == 6 then
    -- 	CurrentTargetNum1 = true
    -- end
    --XCLOG("OK IN OnSwipeUpCommandButton 9")
	--XCLOG("OnSwipeUpCommandButton...  RoleName  ... " .. tostring(json4lua_encode(obj.RoleName)))
	--XCLOG("OnSwipeUpCommandButton...  RoleAET  ... " .. tostring(json4lua_encode(obj.RoleAET)))
	--XCLOG("OnSwipeUpCommandButton...  SkillInfo  ... " .. tostring(json4lua_encode(obj.BigSkillInfo)))
    --XCLOG("tn = SkillInfo.targetNum ... " .. tn)
	--XCLOG("OnSwipeUpCommandButton...  EPos  ... " .. tostring(EPos))
    --XCLOG("OK IN OnSwipeUpCommandButton 10 CurrentTargetedEnemyPos:" .. tostring(CurrentTargetedEnemyPos) .. " tn:" .. tostring(tn))
    if CurrentTargetedEnemyPos < 0 then
    	if tn ~= nil and tn > 10 and tn < 50 then
    		if tn == 41 then	
	 			--XCLOG("OK IN OnSwipeUpCommandButton .. one ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 1)	
				for i,v in pairs(OurTeam[BPos].RoleView.RandomTargets) do
					--XCLOG("OK IN OnSwipeUpCommandButton .. .. ..:" .. v)
				end
			elseif tn == 42 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. two ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 2)
				for i,v in pairs(OurTeam[BPos].RoleView.RandomTargets) do
					--XCLOG("OK IN OnSwipeUpCommandButton .. ... ..:" .. v)
				end
			elseif tn == 43 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. three ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 3)	
			elseif tn == 44 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. four ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 4)
			elseif tn == 45 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. five ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 5)
			end	
			if EPos < 0 then
		     --EPos = AutoDecideEnemyPos()
		  		--XCLOG("text.......1231")
				EPos = AutoDecidedEnemyPos(OurTeam[BPos].RoleView.RandomTargets)
				-- --XCLOG("text.......1231 ..." .. EPos)
				if EPos == nil then
					return
				end
			end	
		elseif tn > 60 then
			if tn == 61 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxHPPos(kSideOurSide)
			elseif tn == 62 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinHPPos(kSideOurSide)
			elseif tn == 81 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxHPPos(kSideEnemySide)
			elseif tn == 82 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinHPPos(kSideEnemySide)

			elseif tn == 63 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideOurSide)
			elseif tn == 64 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideOurSide)
			elseif tn == 83 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideEnemySide)
			elseif tn == 84 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideEnemySide)

			elseif tn == 71 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideOurSide)
			elseif tn == 72 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinHPPos(kSideOurSide)
			elseif tn == 73 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideEnemySide)
			elseif tn == 74 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinHPPos(kSideEnemySide)

			elseif tn == 75 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideOurSide)
			elseif tn == 76 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideOurSide)
			elseif tn == 77 then	
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideEnemySide)
			elseif tn == 78 then
				OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideEnemySide)
			end


			-- if tn == 77 then	
	 		-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 61 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideEnemySide)
			-- elseif tn == 78 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 62 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideEnemySide)
			-- elseif tn == 73 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 63 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideEnemySide)
			-- elseif tn == 74 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 64 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinAttackPos(kSideEnemySide)
			-- elseif tn == 81 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 65 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxHPPos(kSideEnemySide)
			-- elseif tn == 82 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 66 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinHPPos(kSideEnemySide)
			-- elseif tn == 83 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 67 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideEnemySide)
			-- elseif tn == 84 then
			-- 	--XCLOG("OK IN OnSwipeUpCommandButton .. 68 ..:")
			-- 	OurTeam[BPos].RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideEnemySide)
			-- end	
			if EPos < 0 then
		     --EPos = AutoDecideEnemyPos()
		  		--XCLOG("text.......1231 OurTeam[BPos].RoleView.RandomTargets len:" .. tostring(#(OurTeam[BPos].RoleView.RandomTargets)))
				EPos = AutoDecidedEnemyPos(OurTeam[BPos].RoleView.RandomTargets)
				--XCLOG("text.......1231 ...EPos:" .. tostring(EPos))
				if EPos == nil then
					return
				end
			end	
		else
			if EPos < 0 then
				--XCLOG("jjjjgg")
				if tn == 1 and ev == 3 then
					table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
					--EPos = BPos
				elseif tn == 1 and ev == 2 then
					table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
		      	else
					--XCLOG("OnSwipeUpCommandButton...  OurTeam[BPos].RoleView.RandomTargets 1  ... " .. tostring(OurTeam[BPos].RoleView.RandomTargets))
					OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 1)
					--XCLOG("OnSwipeUpCommandButton...  OurTeam[BPos].RoleView.RandomTargets 2  ... " .. tostring(OurTeam[BPos].RoleView.RandomTargets))
				    --EPos = AutoDecideEnemyPos()
		      		EPos = AutoDecidedEnemyPos(OurTeam[BPos].RoleView.RandomTargets)
					--XCLOG("OnSwipeUpCommandButton...  EPos  ... " .. tostring(EPos))
		      	end
				if EPos == nil then
					return
				end
			end
    	end
    else
    	if tn ~= nil and tn > 10 and tn < 50 then
    		OurTeam[BPos].RoleView.RandomTargets = nil 
    		OurTeam[BPos].RoleView.RandomTargets = {}
    		if tn == 41 then	
	 			--XCLOG("OK IN OnSwipeUpCommandButton .. one1 ..:")
	 			table.insert( OurTeam[BPos].RoleView.RandomTargets,EPos)
				--OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2((kSideEnemySide, 1)	
			elseif tn == 42 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. two2 ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 1)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,EPos )	
			elseif tn == 43 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. three3 ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 2)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,EPos)		
			elseif tn == 44 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. four4 ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 3)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,EPos)		
			elseif tn == 45 then
				--XCLOG("OK IN OnSwipeUpCommandButton .. five5 ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 4)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,EPos)	
		 	end	
			if EPos == nil then
				return
			end

		else
			OurTeam[BPos].RoleView.RandomTargets = nil 
    		OurTeam[BPos].RoleView.RandomTargets = {}
			if tn == 1 and ev == 3 then
				table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
			elseif tn == 1 and ev == 2 then
				table.insert(OurTeam[BPos].RoleView.RandomTargets, BPos)
		    else
				table.insert( OurTeam[BPos].RoleView.RandomTargets, EPos )
			end
			if EPos == nil then
				return
			end
    	end
    end
	--XCLOG("OK IN OnSwipeUpCommandButton 11")
	if tn ~= nil and tn > 50 and tn < 60 then
    	OurTeam[BPos].RoleView.RandomTargets = nil 
    	OurTeam[BPos].RoleView.RandomTargets = {}
    	if tn == 51 then	
	 		--XCLOG("OK IN OnSwipeUpCommandButton .5. one ..:")
	 		if ev == 2 then
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 1)
			end
		elseif tn == 52 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. two ..:")
			if ev == 2 then
				--XCLOG("hhshdfjd.ev == 2")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 2)
			end	
			for i,v in pairs(OurTeam[BPos].RoleView.RandomTargets) do
				--XCLOG("OK IN OnSwipeUpCommandButton .5. ... ..:" .. v)
			end
		elseif tn == 53 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. three ..:")
			if ev == 2 then
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 3)
			end
		elseif tn == 54 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. four ..:")
			if ev == 2 then
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 4)
			end
		elseif tn == 55 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. five ..:")
			if ev == 2 then
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 5)
			end
		end	
	end
	--XCLOG("OK IN OnSwipeUpCommandButton 12")
	--XCLOG("OnSwipeUpCommandButton...  EPos 1 ... " .. tostring(EPos))
	
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		--XCLOG("OK IN OnSwipeUpCommandButton IsInTutorial  GetTutorialEventCounter():" .. GetTutorialEventCounter() .. " BattleCurrentIndex:" .. BattleCurrentIndex)
		if (GetTutorialEventCounter() > kBattleTutorialStep_Battle1_9) then
			MTGestureRestrictNone(1)
			MTGestureRestrictNone(2)
			ClearRookieGuideMask()
			MainFrame:setDelayEvent(1.5, "AfterBurstAttackInFirstBattleTutorial", 0)
		end
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 13")
	--XCLOG("OnSwipeUpCommandButton...  EPos 2 ... " .. tostring(EPos))
	DisableItemUse()
	--XCLOG("OnSwipeUpCommandButton...  EPos 3 ... " .. tostring(EPos))
	HideCmdBtnBurstIndicator(CmdSlotID)
	ResetDynamicCmdBtnIndicatorTime()
    --XCLOG("OK IN OnSwipeUpCommandButton 14")
	
	if OurBurstAttackCanBeTriggered() == false then
		return
	end
	--XCLOG("OK IN OnSwipeUpCommandButton 15")
	--XCLOG("OnSwipeUpCommandButton...  EPos 4 ... " .. tostring(EPos))
	if obj.IsBeast == true then
		SetCmdBtnPressedState(PosToCmdIndex(BPos))
		--XCLOG("OnSwipeUpCommandButton...  EPos 41 ... " .. tostring(EPos))
		PrepareToPerformPetActiveSkill(obj, AutomaticControlIsEnabled)
		--XCLOG("OnSwipeUpCommandButton...  EPos 42 ... " .. tostring(EPos))
		return
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 16")
	--XCLOG("OnSwipeUpCommandButton...  EPos 5 ... " .. tostring(EPos))

	if AutomaticControlIsEnabled == true then
		SetCmdBtnPressedState(PosToCmdIndex(BPos))
		--XCLOG("OnSwipeUpCommandButton...  EPos 51 ... " .. tostring(EPos))
		StartOurAttack(kActionIDBurstAttack, BPos, EPos)
        --XCLOG("OK IN OnSwipeUpCommandButton 16.1")
	else
		--XCLOG("OnSwipeUpCommandButton...  EPos 52 ... " .. tostring(EPos))
		ShowOurBurstAttackCutIn(obj.RoleView, StartOurAttack, BPos, EPos)
        --XCLOG("OK IN OnSwipeUpCommandButton 16.2")
	end
    --XCLOG("OK IN OnSwipeUpCommandButton 17")
end

function OnPressCommandButton(self)
	--XCLOG("OK IN OnPressCommandButton")
	AttackStoryMode = false
	local CmdSlotID = tonumber(self:getTag())
	if CmdSlotID == nil or RoundCounter <= 0 then
		return
	end
	CmdSlotID = CmdSlotID - 1
	local BPos = CmdIndexToPos(CmdSlotID)
	--XCLOG("OK IN OnPressCommandButton .. CmdSlotID:" .. CmdSlotID)
	if CurrentOurAttackType[BPos] ~= kActionIDNone then
		return
	end
	
	if CommandBtnState[CmdSlotID] ~= kCmdBtnStateEnabled then
		return
	end
	
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		--XCLOG("OK IN OnPressCommandButton IsInTutorial  GetTutorialEventCounter():" .. GetTutorialEventCounter() .. " BattleCurrentIndex:" .. BattleCurrentIndex)
		local test_flag = false
		--if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_5 and BattleCurrentIndex == 1) then
--			test_flag = true
--		elseif (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_6 and BattleCurrentIndex == 2) then
--			test_flag = true
--		elseif (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_7 and BattleCurrentIndex == 2) then
--			test_flag = true
--		end
		if test_flag == true then
			ShowTutorialStep()
		end
	end	
	
	if  CheckLivingEnemyNum() <= 0 then
		return
	end

	local obj = OurTeam[BPos]
	--XCLOG("OK IN OnPressCommandButton BPos:" .. tostring(BPos))
	--XCLOG("OK IN OnPressCommandButton skillInfo:" .. tostring(json4lua_encode(obj.SkillInfo)))
    --XCLOG("OK IN CurrentTargetedEnemyPos " .. tostring(CurrentTargetedEnemyPos))
	local EPos = CurrentTargetedEnemyPos
    local tn = obj.SkillInfo.targetNum
    obj.CurrentTargetNum = tn
    --XCLOG("tn = SkillInfo.targetNum11 ... " .. tn)

    if CurrentTargetedEnemyPos < 0 then
	   	if tn ~= nil and tn > 10 then
    		if tn == 41 then	
	 			--XCLOG("OK IN OnPressCommandButton .. one ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 1)	
			elseif tn == 42 then
				--XCLOG("OK IN OnPressCommandButton .. two ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 2)
			elseif tn == 43 then
				--XCLOG("OK IN OnPressCommandButton .. three ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 3)	
			elseif tn == 44 then
				--XCLOG("OK IN OnPressCommandButton .. four ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 4)
			elseif tn == 45 then
				--XCLOG("OK IN OnPressCommandButton .. five ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos(kSideEnemySide, 5)
			end	
			if EPos < 0 then
		      --EPos = AutoDecideEnemyPos()
				EPos = AutoDecidedEnemyPos(OurTeam[BPos].RoleView.RandomTargets)
				if EPos == nil then
					return
				end
			end	
		else
			--XCLOG("OK IN OnPressCommandButton  EPos1" .. tostring(EPos))
			if EPos < 0 then
				EPos = AutoDecideEnemyPos()
				--XCLOG("OK IN OnPressCommandButton  EPos2" .. tostring(EPos))
				if EPos == nil then
					return
				end
			end
		end
 	else
     	if tn ~= nil and tn > 10 then
    		if tn == 41 then	
	 			--XCLOG("OK IN OnPressCommandButton .. one ..:")
	 			table.insert( OurTeam[BPos].RoleView.RandomTargets,BattleInfo[BattleCurrentIndex].EnemyInfo[EPos])
				--OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2((kSideEnemySide, 1)	
			elseif tn == 42 then
				--XCLOG("OK IN OnPressCommandButton .. two ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 1)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,BattleInfo[BattleCurrentIndex].EnemyInfo[EPos] )	
			elseif tn == 43 then
				--XCLOG("OK IN OnPressCommandButton .. three ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 2)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,BattleInfo[BattleCurrentIndex].EnemyInfo[EPos] )		
			elseif tn == 44 then
				--XCLOG("OK IN OnPressCommandButton .. four ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 3)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,BattleInfo[BattleCurrentIndex].EnemyInfo[EPos] )		
			elseif tn == 45 then
				--XCLOG("OK IN OnPressCommandButton .. five ..:")
				OurTeam[BPos].RoleView.RandomTargets = AutoSelectPos2(kSideEnemySide, 4)
				table.insert( OurTeam[BPos].RoleView.RandomTargets,BattleInfo[BattleCurrentIndex].EnemyInfo[EPos] )	
		 	end	
			if EPos == nil then
				return
			end

		else
			if EPos == nil then
				return
			end
    	end
    end


	-- local EPos = CurrentTargetedEnemyPos
	-- if EPos < 0 then
	-- 	EPos = AutoDecideEnemyPos()
	-- 	if EPos == nil then
	--      return
	-- 	end
	-- end
	HideCmdBtnNormalIndicator(CmdSlotID)
	HideCmdBtnBurstIndicator(CmdSlotID)
	ResetDynamicCmdBtnIndicatorTime()
	if AutomaticControlIsEnabled == false then
		PlaySoundEffect(BattleActionSoundID, false)
	end
	SetCmdBtnPressedState(CmdSlotID)
	DisableItemUse()
	HideBPballIndicatorPosX()

    local tempt = (HasAbnormalStatus(kSideOurSide, BPos, kAbnormalStatusTypeTEMPT) > 0)
    local confused = (HasAbnormalStatus(kSideOurSide, BPos, kAbnormalStatusTypeCONFUSION) > 0)
    local confusedAndTargetOurSide = (confused == true) and (randNum(100) < 50)
    local targetSameSide = (tempt == true) or (confusedAndTargetOurSide == true)
    if tempt == true then
        EPos = AutoDecideOurTeamPosByHatred()
    elseif confused == true then
        if targetSameSide then
            EPos = AutoDecideOurTeamPos()
        else
            EPos = AutoDecideEnemyPos()
        end
    end
    StartOurAttack(kActionIDAttack, BPos, EPos, targetSameSide)

	if IsInTutorial() == true and GuideStep == GUIDE_BATTLE_FIRST and OurTeamActionCount <= 0 then
		ClearRookieGuideMask()
	end
end

function OnHoldCommandButton(self, x, y)
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_FIRST and GetTutorialEventCounter() <= kBattleTutorialStep_Battle1_9) then
		--XCLOG("OK IN OnHoldCommandButton ... RETURN 1")
		return
	end	
	local CmdSlotID = tonumber(self:getTag())
	if CmdSlotID == nil then
		return
	end
	CmdSlotID = CmdSlotID - 1
	--XCLOG("OK IN OnHoldCommandButton ... CmdSlotID:" .. CmdSlotID)
	
	local obj = OurTeam[CmdIndexToPos(CmdSlotID)]
	if obj == nil or obj.BeingShown == false then
		return
	end
	if obj.BP < obj.MaxBP then
		return
	end
	if OurBurstAttackCanBeTriggered() == false then
		return
	end	
	-- ShowCmdBtnBurstIndicator(CmdSlotID)
end

function OnReleaseCommandButton(self)
	--XCLOG("OK IN OnReleaseCommandButton ... " )
	local CmdSlotID = tonumber(self:getTag())
	if CmdSlotID == nil then
		return
	end
	CmdSlotID = CmdSlotID - 1
	HideCmdBtnBurstIndicator(CmdSlotID)
end

function OnEndTouchScreen(self)
	--XCLOG("OK IN OnEndTouchScreen ... " )
	local CmdSlotID = tonumber(self:getTag())
	if CmdSlotID == nil then
		return
	end
	CmdSlotID = CmdSlotID - 1
	--XCLOG("OK IN OnEndTouchScreen ... CmdSlotID:" .. CmdSlotID)
end
-- *************************************************************************************************************
-- Our Attack Functions --- DSA 
-- *************************************************************************************************************

function OurAttackDSA(OurPos, TargetPos, targetSameSide)
	--XCLOG("OK IN OurAttackDSA .. OurPos:" .. OurPos .. " TargetPos:" .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	
	local obj 	= OurTeam[OurPos]
	local role 	= obj.RoleView
	obj.isBurstAttack = false
	OurTeam[OurPos].RoleView.TargetPos = TargetPos
	OurTeam[OurPos].RoleView.TargetSameSide = (targetSameSide == true)
	local AttackTypeIndex = CurrentOurAttackType[OurPos]
	 
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, obj.BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, obj.BigBatterNum)
	end
	
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleAction(role, AttackTypeIndex)
	local endFrameNum = role.Actions[AttackTypeIndex].DF
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, 1, endFrameNum, nil, AttackActionEventDealer1DSA, AfterDisappear)
	obj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function AttackActionEventDealer1DSA(curFrame, fc, Role)
	--XCLOG("OK IN AttackActionEventDealer1DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end							
	local fi 				= curFrame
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
    local x2, y2
    if obj.RoleView.TargetSameSide == true then
        x2, y2 = StandPointToXY(kSideOurSide, Role.TargetPos)
    else
	    x2, y2 = StandPointToXY(kSideEnemySide, Role.TargetPos)
    end
	x2 = x2 - Role.FootPosX + BattleInfo[BattleCurrentIndex].EnemyInfo[Role.TargetPos].RoleView.CloseDistance
	y2 = y2 - Role.FootPosY + 5
	local AttackTypeIndex = CurrentOurAttackType[Pos]
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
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
	--XCLOG("OK IN AttackActionEventDealer2DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
	end
	rv:setPosition(x2, y2)	
	local slot = Role.Actions[AttackTypeIndex]
	local beginFrameNum	= slot.DF + slot.SF + 1
	local endFrameNum	= slot.WetFrameNum
	PlayRoleAction(Role, AttackTypeIndex, kActionPlayModeOnce, beginFrameNum, endFrameNum, nil, AttackActionEventDealer3DSA, AfterBackToPositionShow)
	obj.MagicSuiteFXBaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.1, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

function AttackActionEventDealer3DSA(curFrame, fc, Role)
	--XCLOG("OK IN AttackActionEventDealer3DSA ... curFrame:" .. curFrame .. " FrameCount:" .. fc .. " Role:" .. Role.RoleName )
	local Pos				= Role.Pos
	local RoleName 			= Role.RoleName
	local AttackTypeIndex 	= CurrentOurAttackType[Pos]
	local t					= OurTeam[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	DecInProgressActionCount()

  --   if CurrentBattleStaticInfoTable ~= nil then
  --   	local typeBPnumber = GetTypeBPNumber(CurrentBattleStaticInfoTable.type)
		-- RestoreOurBP(Pos, typeBPnumber)
  --   end

	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, Pos)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
end

-- *************************************************************************************************************
-- Our Attack Functions --- MA 
-- *************************************************************************************************************

function OurAttack(OurPos, TargetPos, targetSameSide)
	--XCLOG("OK IN OurAttack OurPos : " .. OurPos .. " TargetPos : " .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	local obj = OurTeam[OurPos]
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentOurAttackType[OurPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideOurSide, OurPos, TargetPos, OurTeam[OurPos].BigBatterNum)
	end
	local obj 	= OurTeam[OurPos]
	local role 	= obj.RoleView
	OurTeam[OurPos].RoleView.TargetPos = TargetPos
    OurTeam[OurPos].RoleView.TargetSameSide = (targetSameSide == true)
	local rv = obj.BaseView
	local x1, y1 = rv:getPosition()

    local x2, y2
    if targetSameSide == true then
        x2, y2 = StandPointToXY(kSideOurSide, TargetPos)
    else
        x2, y2 = StandPointToXY(kSideEnemySide, TargetPos)
    end

	local roleFootX = role.FootPosX
	local battleInfo = BattleInfo[BattleCurrentIndex]
	local enemyInfos = (targetSameSide == true) and OurTeam or battleInfo.EnemyInfo
	local targetEnemyInfo = enemyInfos[TargetPos]
	local targetEnemyInfoRoleView = targetEnemyInfo.RoleView
	local targetCloseDis = targetEnemyInfoRoleView.CloseDistance

	local roleAction = role.Actions[AttackTypeIndex]
	local roleActionED = roleAction.ExtraDistance
	-- x2 = x2 - role.FootPosX + BattleInfo[BattleCurrentIndex].EnemyInfo[TargetPos].RoleView.CloseDistance + role.Actions[AttackTypeIndex].ExtraDistance
	x2 = x2 - role.FootPosX + targetEnemyInfo.RoleView.CloseDistance + role.Actions[AttackTypeIndex].ExtraDistance

	y2 = y2 - role.FootPosY + 5
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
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
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
	end
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleMovingBackward(Role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, Time * 0.7, 0.0, "", "AttackActionEventDealer3", "AfterInPosition", Pos, kBattleMainIUGroupID)


	-- if CurrentBattleStaticInfoTable ~= nil then
 --    local  typeBPnumber = GetTypeBPNumber(CurrentBattleStaticInfoTable.type)
	-- RestoreOurBP(Pos, typeBPnumber)
 --    end
	CheckBurstAttackRestoreHP(kSideOurSide, Pos)
end

function AfterInPosition(ft, c, ud)
	DecInProgressActionCount()

	local role = OurTeam[ud].RoleView
	HideRoleMovingBackward(role)
	ShowRoleAction(role, kActionIDStandBy)
	PlayRoleAction(role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, ud)
end

function AttackActionEventDealer1(ft, c, ud, fc)
	local fi		 	= fc + 1
	local RoleInsance	= OurTeam[ud].RoleView
	local RoleName 		= RoleInsance.RoleName
	local AttackTypeIndex = CurrentOurAttackType[ud]
	local t				= OurTeam[ud].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	if t == nil then
		return
	end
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

function OurAttackSA(OurPos, TargetPos, targetSameSide)
	--XCLOG("OK IN OurAttackSA OurPos : " .. OurPos .. " TargetPos : " .. TargetPos)
	DecreaseOurTeamAction()
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideOurSide, OurPos)
	local obj = OurTeam[OurPos]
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
    OurTeam[OurPos].RoleView.TargetSameSide = (targetSameSide == true)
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
	if t == nil then
		return
	end
	local fi		 	= fc + t.Sec1FrameNum + 1
	--XCLOG("AttackActionEventDealerSA1 fi : " .. fi)
	--XCLOG("AttackActionEventDealerSA1 t.TotalFrameNum : " .. t.TotalFrameNum)
	if fi > t.TotalFrameNum then
		return
	end
	local e = t.Event[fi]
	--XCLOG("AttackActionEventDealerSA1 e : " .. json4lua_encode(e));
	if e ~= nil and e ~= "" then
		SendRoleActionEventMessage(Role, e)
	end
end

function AfterAttackSA(Role)
	local Pos 	= Role.Pos
	DecInProgressActionCount()

	-- if CurrentBattleStaticInfoTable ~= nil then
 --    local  typeBPnumber = GetTypeBPNumber(CurrentBattleStaticInfoTable.type)
	-- RestoreOurBP(Pos, typeBPnumber)
 --    end

	local rv = Role.MainView
	local Pos = Role.Pos
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideOurSide, Pos)
end

function AttackActionEventDealerSA2(ft, c, ud)
end

-- *************************************************************************************************************
-- Enemy Attack Functions --- DSA 
-- *************************************************************************************************************

function EnemyAttackDSA(EnemyPos, TargetPos, targetSameSide)
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	HideEnemyProfessionSlot(EnemyPos)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false

	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BigBatterNum)
	end
	local ro	= BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos]
	local role 	= ro.RoleView
	BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
    BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetSameSide = (targetSameSide == true)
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
	local t					= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	local rv = obj.BaseView
	local x2, y2
    if  obj.RoleView.TargetSameSide == true then
        x2, y2 = StandPointToXY(kSideEnemySide, Role.TargetPos)
    else
        x2, y2 = StandPointToXY(kSideOurSide, Role.TargetPos)
    end
    x2 = x2 - Role.FootPosX - OurTeam[Role.TargetPos].RoleView.CloseDistance
	y2 = y2 - Role.FootPosY + 5
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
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
	local t					= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	local obj 	= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	local rv 	= obj.BaseView
	local x2, y2 = StandPointToXY(kSideEnemySide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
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
	local t					= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
	local fi		 		= curFrame + 1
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
	local obj 	= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	DecInProgressActionCount()
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, Pos)
	ShowEnemyProfessionSlot(Pos)
	obj.MagicSuiteFXBaseView:setAlphaTrans(0, 255, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	if CurrentBattleStaticInfoTable ~= nil and CurrentEnemyAttackType[Pos] ~= kActionIDBurstAttack then
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN or CurrentBattleStaticInfoTable.type==kGuanqiaTypeAllianceBattle then
			RestoreEnemyBP(Pos, 5)
		end
		
	end
end

-- *************************************************************************************************************
-- Enemy Attack Functions --- MA 
-- *************************************************************************************************************
function EnemyAttack(EnemyPos, TargetPos, targetSameSide)
	--XCLOG("OK IN EnemyAttack EnemyPos : " .. tostring(EnemyPos) .. " TargetPos : " .. tostring(TargetPos))
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	HideEnemyProfessionSlot(EnemyPos)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false

	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BigBatterNum)
	end
	
	local ro 	= BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos]
	local role 	= ro.RoleView
	BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
    BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetSameSide = (targetSameSide == true)
	local rv = ro.BaseView
	local x1, y1 = rv:getPosition()

    local x2, y2
    if targetSameSide == true then
        x2, y2 = StandPointToXY(kSideEnemySide, TargetPos)
    else
        x2, y2 = StandPointToXY(kSideOurSide, TargetPos)
    end
    --XCLOG("OK IN EnemyAttack TargetPos : " .. tostring(TargetPos) .. " ExtraDistance : " .. tostring(role.Actions[AttackTypeIndex].ExtraDistance))

    local enemyInfos = (targetSameSide == true) and BattleInfo[BattleCurrentIndex].EnemyInfo or OurTeam
    local targetEnemyInfo = enemyInfos[TargetPos]
    --XCLOG("OK IN EnemyAttack CloseDistance : " .. tostring(targetEnemyInfo.RoleView.CloseDistance) .. " ExtraDistance : " .. tostring(role.Actions[AttackTypeIndex].ExtraDistance))

	x2 = x2 - role.FootPosX - targetEnemyInfo.RoleView.CloseDistance - role.Actions[AttackTypeIndex].ExtraDistance
	y2 = y2 - role.FootPosY + 5
	local AETObj = ro.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
	end
	HideRoleAction(role, kActionIDStandBy)
	ShowRoleMovingForward(role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, Time, 0.0, "", "EnemyAttackActionEventDealer1", "ShowEnemyAttackAction", EnemyPos, kBattleMainIUGroupID)
end

function ShowEnemyAttackAction(ft, c, ud)
	local role = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView
	HideRoleMovingForward(role)
	local AttackTypeIndex = CurrentEnemyAttackType[ud]
	ShowRoleAction(role, AttackTypeIndex)
	PlayRoleAction(role, AttackTypeIndex, kActionPlayModeOnce, -1, -1, nil, EnemyAttackActionEventDealer2, AfterEnemyAttack)
end

function AfterEnemyAttack(Role)
	local Pos = Role.Pos
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	local rv = obj.BaseView
	local x1, y1 = rv:getPosition()
	local x2, y2 = StandPointToXY(kSideEnemySide, Pos)
	x2 = x2 - Role.FootPosX
	y2 = y2 - Role.FootPosY
	local AttackTypeIndex = CurrentEnemyAttackType[Pos]
	local AETObj = obj.AET[AttackTypeIndex]
	local Time = 0.2
	if AETObj ~= nil and AETObj.ActionSpeed ~= nil and AETObj.ActionSpeed ~= 0 then
		Time = AETObj.ActionSpeed
	end
	HideRoleAction(Role, AttackTypeIndex)
	ShowRoleMovingBackward(Role)
	rv:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, Time * 0.7, 0.0, "", "EnemyAttackActionEventDealer3", "AfterEnemyInPosition", Pos, kBattleMainIUGroupID)
	CheckBurstAttackRestoreHP(kSideEnemySide, Pos)
end

function AfterEnemyInPosition(ft, c, ud)
	DecInProgressActionCount()
	local role = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView
	HideRoleMovingBackward(role)
	ShowRoleAction(role, kActionIDStandBy)
	PlayRoleAction(role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, ud)
	ShowEnemyProfessionSlot(ud)
	if CurrentBattleStaticInfoTable ~= nil and CurrentEnemyAttackType[ud] ~= kActionIDBurstAttack then
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN or CurrentBattleStaticInfoTable.type==kGuanqiaTypeAllianceBattle then
			RestoreEnemyBP(ud, 5)
		end
		
	end
end

function EnemyAttackActionEventDealer1(ft, c, ud, fc)
	local fi 			= fc + 1
	local ro 			= BattleInfo[BattleCurrentIndex].EnemyInfo[ud]
	local RoleInsance	= ro.RoleView
	local RoleName 		= RoleInsance.RoleName
	local AttackTypeIndex = CurrentEnemyAttackType[ud]
	local t				= ro.AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	local t				= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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

function EnemyAttackSA(EnemyPos, TargetPos, targetSameSide)
	--XCLOG("OK IN EnemyAttackSA EnemyPos : " .. tostring(EnemyPos) .. " TargetPos : " .. tostring(TargetPos))
	IncInProgressActionCount()
	SmartHideBuffIcon(kSideEnemySide, EnemyPos)
	HideEnemyProfessionSlot(EnemyPos)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos]
	obj.isBurstAttack = false
	local AttackTypeIndex = CurrentEnemyAttackType[EnemyPos]
	if AttackTypeIndex == kActionIDAttack then
		obj.isBurstAttack = false
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BatterNum)
	elseif AttackTypeIndex == kActionIDBurstAttack then
		obj.isBurstAttack = true
		BatterAttackSetAttack(kSideEnemySide, EnemyPos, TargetPos, BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].BigBatterNum)
	end
	
	local role = BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView
    BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetPos = TargetPos
    BattleInfo[BattleCurrentIndex].EnemyInfo[EnemyPos].RoleView.TargetSameSide = (targetSameSide == true)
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
	local t					= BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].AET[AttackTypeIndex]
	if t == nil then
		return
	end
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
	DecInProgressActionCount()
	local rv = Role.MainView
	local Pos = Role.Pos
	ShowRoleAction(Role, kActionIDStandBy)
	PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	SmartShowBuffIcon(kSideEnemySide, Pos)
	ShowEnemyProfessionSlot(Pos)
	if CurrentBattleStaticInfoTable ~= nil and CurrentEnemyAttackType[Pos] ~= kActionIDBurstAttack then
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN or CurrentBattleStaticInfoTable.type==kGuanqiaTypeAllianceBattle then
			RestoreEnemyBP(Pos, 5)
		end
	end
end

function EnemyAttackActionEventDealerSA2(ft, c, ud)
end




-- *************************************************************************************************************
-- Our Burst Attack Cut In Functions 
-- *************************************************************************************************************
OurBurstAttackCutInMainView 			= nil
OurBurstAttackCutInParticleBgBaseView 	= nil
OurBurstAttackCutInParticleBgFXView		= nil
OurBurstAttackCutInPortraitBaseView 	= nil
OurBurstAttackCutInPortraitBaseView2 	= nil
OurBurstAttackCutInPortraitImgView		= nil
OurBurstAttackCutInPortraitImgView2		= nil
OurBurstAttackCutInView 				= nil
OurBurstAttackCutInNameBaseView			= nil
OurBurstAttackCutInNameImgView 			= nil

OurBurstAttackCutInPortraitBaseViewStandardPosX = 0
OurBurstAttackCutInPortraitBaseViewStandardPosY = 0
OurBurstAttackCutInPortraitBaseView2StandardPosX = 0
OurBurstAttackCutInPortraitBaseView2StandardPosY = 0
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
OurBurstAttackCutInCurrentPortrait2 = ""
OurPartnerResID = ""     

BurstAttackCutInCurrentName = nil
function OurBurstAttackCutInInitialization()
	OurBurstAttackCutInMainView 			= MainFrame_BurstAttackCutInB2E
	OurBurstAttackCutInParticleBgBaseView 	= MainFrame_BurstAttackCutInB2E_ParticleBg
	OurBurstAttackCutInParticleBgFXView		= MainFrame_BurstAttackCutInB2E_ParticleBg_FX
	OurBurstAttackCutInPortraitBaseView 	= MainFrame_BurstAttackCutInB2E_Portrait
	OurBurstAttackCutInPortraitBaseView2 	= MainFrame_BurstAttackCutInB2E_Portrait2
	OurBurstAttackCutInPortraitImgView		= MainFrame_BurstAttackCutInB2E_Portrait_Img
	OurBurstAttackCutInPortraitImgView2     = MainFrame_BurstAttackCutInB2E_Portrait2_Img  
	OurBurstAttackCutInView 				= MainFrame_BurstAttackCutInB2E_CutIn
	OurBurstAttackCutInNameBaseView			= MainFrame_BurstAttackCutInB2E_BurstAttackName
	OurBurstAttackCutInNameImgView 			= MainFrame_BurstAttackCutInB2E_BurstAttackName_Img
	
	OurBurstAttackCutInPortraitBaseViewStandardPosX 	= OurBurstAttackCutInPortraitBaseView:getX()
	OurBurstAttackCutInPortraitBaseViewStandardPosY 	= OurBurstAttackCutInPortraitBaseView:getY()
	OurBurstAttackCutInPortraitBaseView2StandardPosX 	= OurBurstAttackCutInPortraitBaseView2:getX()
	OurBurstAttackCutInPortraitBaseView2StandardPosY 	= OurBurstAttackCutInPortraitBaseView2:getY()
	OurBurstAttackCutInViewStandardPosX 				= OurBurstAttackCutInView:getX()
	OurBurstAttackCutInViewStandardPosY 				= OurBurstAttackCutInView:getY()
	OurBurstAttackCutInNameBaseViewStandardPosX			= OurBurstAttackCutInNameBaseView:getX()
	OurBurstAttackCutInNameBaseViewStandardPosY			= OurBurstAttackCutInNameBaseView:getY()
	
	OurBurstAttackCutInParticleBgBaseView:setRenderScaleAnchor(ANCHOR_CENTER)
	OurBurstAttackCutInParticleBgBaseView:setRenderScaleX(1.8)
	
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

--重置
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
	SetCmdBtnPressedState(PosToCmdIndex(aPos))
	OurPendingBurstAttackCutInList[0].aPos 				= aPos
	OurPendingBurstAttackCutInList[0].bPos 				= bPos
	OurPendingBurstAttackCutInList[0].CallBackFunction 	= CallBackFunctionWhenDone
	OurPendingBurstAttackCutInList[0].RoleInstance 		= RoleInstance
	OurPendingBurstAttackCutInListNextSlot = 1
	TriggerOurBurstAttackCutIn(0)
	FreezeBattleField()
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
	local hasJointSkill = OurBigSkillToJointskill(RoleInstance)

	local resID = OurTeam[RoleInstance.Pos].PortraitRoleName
	OurBurstAttackCutInCurrentPortrait = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/1.png"
	thisGroup:RetainDynamicImage(OurBurstAttackCutInCurrentPortrait)
	
	local profileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(resID))
	local profileInfo = json4lua_decode(profileInfoStr)	
	OurBurstAttackCutInPortraitImgView:setSize(profileInfo.width, profileInfo.height)
	OurBurstAttackCutInPortraitImgView:setDynamicImage(OurBurstAttackCutInCurrentPortrait)
	OurBurstAttackCutInPortraitImgView:setPosition(profileInfo.x_offset + 60, profileInfo.y_offset)
	
    if hasJointSkill == true then
    	SetupOurPartnerCutInViews()
    end

	local ski = OurTeam[RoleInstance.Pos].BigSkillInfo
	if ski == nil then
		OurBurstAttackCutInAbort()
		return
	end

	if ski.skill_voice ~= nil then  --技能音效
    	BurstAttackCutInCurrentName = ski.skill_voice
    end

	--XCLOG("OK IN SetupOurCutInViews .. " .. ski.desc)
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
	OurBurstAttackCutInMainView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)

	local x1 = OurBurstAttackCutInPortraitBaseView:getX()
	local y1 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = OurBurstAttackCutInPortraitBaseViewStandardPosX
	local y2 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_QUART, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "AfterOurBurstAttackPortraitShown1", 0)
	
	x1 = OurBurstAttackCutInView:getX()
	y1 = OurBurstAttackCutInViewStandardPosY
	x2 = OurBurstAttackCutInViewStandardPosX
	y2 = OurBurstAttackCutInViewStandardPosY
	OurBurstAttackCutInView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)	
	
	x1 = OurBurstAttackCutInNameBaseView:getX()
	y1 = OurBurstAttackCutInNameBaseViewStandardPosY
	x2 = OurBurstAttackCutInNameBaseViewStandardPosX
	y2 = OurBurstAttackCutInNameBaseViewStandardPosY
	OurBurstAttackCutInNameBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.3, "", "", "", 0)
	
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
	local x2 = x1 - 60
	local y2 = OurBurstAttackCutInPortraitBaseViewStandardPosY
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "AfterOurBurstAttackPortraitShown2", 0)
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
	OurBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	OurBurstAttackCutInPortraitBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	OurBurstAttackCutInView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	OurBurstAttackCutInNameBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	OurBurstAttackCutInMainView:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "OurBurstAttackCutInDone", 0)
end

function OurBurstAttackCutInDone()
	--XCLOG("OK IN OurBurstAttackCutInDone OurCurrentPlayingBurstAttackCutInIndex:" .. OurCurrentPlayingBurstAttackCutInIndex)
	DecInProgressActionCount()
	OurBurstAttackCutInPortraitBaseView:setHide(true)
	OurBurstAttackCutInPortraitBaseView:setAlpha(255)
	OurBurstAttackCutInPortraitBaseView2:setHide(true)
	OurBurstAttackCutInPortraitBaseView2:setAlpha(255)
	OurBurstAttackCutInView:setHide(true)
	OurBurstAttackCutInView:setAlpha(255)
	OurBurstAttackCutInNameBaseView:setHide(true)
	OurBurstAttackCutInNameBaseView:setAlpha(255)
	OurBurstAttackCutInMainView:setHide(true)
	OurBurstAttackCutInParticleBgFXView:setHide(true)
	OurBurstAttackCutInMainView:setHide(true)
	OurBurstAttackCutInMainView:setAlpha(255)
	--XCLOG("OK IN OurBurstAttackCutInDone UnfreezeBattleField 。。。。。 " )
	local aPos = OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].aPos
	local bPos = OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].bPos
	OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].CallBackFunction(kActionIDBurstAttack, aPos, bPos)
	OurPendingBurstAttackCutInList[OurCurrentPlayingBurstAttackCutInIndex].CallBackFunction = nil
	OurCurrentPlayingBurstAttackCutInIndex = -1

	thisGroup:ReleaseDynamicImage(OurBurstAttackCutInCurrentPortrait)
	thisGroup:ReleaseDynamicImage(OurBurstAttackCutInCurrentSkillName)
	--XCLOG("OK IN OurBurstAttackCutInDone UnfreezeBattleField:" .. OurCurrentPlayingBurstAttackCutInIndex)
	UnfreezeBattleField()
end



--判断己方是否有合击技能 有且满足条件则技能变为合击技能
function OurBigSkillToJointskill(RoleInstance)
	--XCLOG("OK IN OurBigSkillToJointskill")
	if  OurTeam[RoleInstance.Pos].BaseInfo ~= nil then 
		local jointSkillID = OurTeam[RoleInstance.Pos].BaseInfo.jointSkillId
		----XCLOG("OK IN OurBigSkillToJointskill ........." .. jointSkillID)
		if jointSkillID ~= nil then
			for i=0, 5 do
				if OurTeam[i] ~= nil and OurTeam[RoleInstance.Pos].BaseInfo.cid2 ==  OurTeam[i].BaseInfo.cid and OurTeam[i].HP > 0 then
					--XCLOG("OK IN OurBigSkillToJointskill ....." .. OurTeam[i].BaseInfo.cid)
					OurTeam[RoleInstance.Pos].BigSkillInfo = SkillID2SkillInfo(jointSkillID)
					if OurTeam[RoleInstance.Pos].BigSkillInfo ~= nil then
						OurTeam[RoleInstance.Pos].BigBatterNum = #(OurTeam[RoleInstance.Pos].BigSkillInfo.batterWeight)
						OurTeam[RoleInstance.Pos].BigSkillTargetNum = OurTeam[RoleInstance.Pos].BigSkillInfo.targetNum
			   		end
					OurPartnerResID = OurTeam[i].PortraitRoleName
					return true	
				end
			end
			local bigSkillID = OurTeam[RoleInstance.Pos].BaseInfo.bigSkillId
		 	if bigSkillID ~= nil then
			 	OurTeam[RoleInstance.Pos].BigSkillInfo = SkillID2SkillInfo(bigSkillID)
			 	if OurTeam[RoleInstance.Pos].BigSkillInfo ~= nil then
					OurTeam[RoleInstance.Pos].BigBatterNum = #(OurTeam[RoleInstance.Pos].BigSkillInfo.batterWeight)
					OurTeam[RoleInstance.Pos].BigSkillTargetNum = OurTeam[RoleInstance.Pos].BigSkillInfo.targetNum
			   	end
			end
			return false
		else
			return false
		end
	end
end


function SetupOurPartnerCutInViews()
	--XCLOG("OK IN SetupOurPartnerCutInViews")
	if OurPartnerResID ~= nil and OurPartnerResID ~= "" then 
		--XCLOG("OK IN SetupOurPartnerCutInViews .." .. OurPartnerResID)
		OurBurstAttackCutInCurrentPortrait2 = "png/role/" .. RoleResIDFilter(OurPartnerResID) .. "/portrait/1.png"
		thisGroup:RetainDynamicImage(OurBurstAttackCutInCurrentPortrait2)
		local profileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(OurPartnerResID))
		local profileInfo = json4lua_decode(profileInfoStr)	
		OurBurstAttackCutInPortraitImgView2:setSize(profileInfo.width, profileInfo.height)
		OurBurstAttackCutInPortraitImgView2:setDynamicImage(OurBurstAttackCutInCurrentPortrait2)
		OurBurstAttackCutInPortraitImgView2:setPosition(profileInfo.x_offset + 60, profileInfo.y_offset)
		OurBurstAttackCutInPortraitImgView2:setImageFlipH(true)
	end
    OurBurstAttackCutInPortraitBaseView2:setX(sw + 180)
    StartOurPartnerBurstAttackCutIn()
end


function StartOurPartnerBurstAttackCutIn()
	--XCLOG("OK IN StartOurPartnerBurstAttackCutIn")
	OurBurstAttackCutInPortraitBaseView2:setHide(false)
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	local x1 = OurBurstAttackCutInPortraitBaseView2:getX()
	local y1 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	local x2 = OurBurstAttackCutInPortraitBaseView2StandardPosX
	local y2 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	OurBurstAttackCutInPortraitBaseView2:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_QUART, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "AfterOurPartnerBurstAttackPortraitShown1", 0)
	
end

function AfterOurPartnerBurstAttackPortraitShown1(ft, c, ud, fc)
	--XCLOG("OK IN AfterOurPartnerBurstAttackPortraitShown1")
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	local x1 = OurBurstAttackCutInPortraitBaseView2:getX()
	local y1 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	local x2 = x1 + 60
	local y2 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	OurBurstAttackCutInPortraitBaseView2:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "AfterOurPartnerBurstAttackPortraitShown2", 0)
end

function AfterOurPartnerBurstAttackPortraitShown2(ft, c, ud, fc)
	--XCLOG("OK IN AfterOurPartnerBurstAttackPortraitShown2")
	if OurBurstAttackCutInPlayFlowControl == true then
		OurBurstAttackCutInAbort()
		return
	end
	local a1 = 255
	local a2 = 0
	local x1 = OurBurstAttackCutInPortraitBaseView2:getX()
	local y1 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	local x2 = x1 + 500
	local y2 = OurBurstAttackCutInPortraitBaseView2StandardPosY
	OurBurstAttackCutInPortraitBaseView2:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	OurBurstAttackCutInPortraitBaseView2:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	
end
-- *************************************************************************************************************
-- Enemy Burst Attack Cut In Functions 
-- *************************************************************************************************************
EnemyBurstAttackCutInMainView 			= nil
EnemyBurstAttackCutInParticleBgBaseView	= nil
EnemyBurstAttackCutInParticleBgFXView	= nil
EnemyBurstAttackCutInPortraitBaseView 	= nil
EnemyBurstAttackCutInPortraitImgView	= nil
EnemyBurstAttackCutInPortraitImgView2	= nil
EnemyBurstAttackCutInPortraitBaseView2 	= nil
EnemyBurstAttackCutInView 				= nil
EnemyBurstAttackCutInNameBaseView		= nil
EnemyBurstAttackCutInNameImgView 		= nil

EnemyBurstAttackCutInPortraitBaseViewStandardPosX = 0
EnemyBurstAttackCutInPortraitBaseViewStandardPosY = 0
EnemyBurstAttackCutInPortraitBaseView2StandardPosX = 0
EnemyBurstAttackCutInPortraitBaseView2StandardPosY = 0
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
EnemyBurstAttackCutInCurrentPortrait2 = ""
EnemyPartnerResID = ""
function EnemyBurstAttackCutInInitialization()
	EnemyBurstAttackCutInMainView 			= MainFrame_BurstAttackCutInE2B
	EnemyBurstAttackCutInParticleBgBaseView	= MainFrame_BurstAttackCutInE2B_ParticleBg
	EnemyBurstAttackCutInParticleBgFXView	= MainFrame_BurstAttackCutInE2B_ParticleBg_FX
	EnemyBurstAttackCutInPortraitBaseView 	= MainFrame_BurstAttackCutInE2B_Portrait
	EnemyBurstAttackCutInPortraitBaseView2 	= MainFrame_BurstAttackCutInE2B_Portrait2
	EnemyBurstAttackCutInPortraitImgView	= MainFrame_BurstAttackCutInE2B_Portrait_Img
	EnemyBurstAttackCutInPortraitImgView2	= MainFrame_BurstAttackCutInE2B_Portrait2_Img
	EnemyBurstAttackCutInView 				= MainFrame_BurstAttackCutInE2B_CutIn
	EnemyBurstAttackCutInNameBaseView		= MainFrame_BurstAttackCutInE2B_BurstAttackName
	EnemyBurstAttackCutInNameImgView 		= MainFrame_BurstAttackCutInE2B_BurstAttackName_Img
	
	EnemyBurstAttackCutInParticleBgBaseView:setRenderScaleAnchor(ANCHOR_CENTER)
	EnemyBurstAttackCutInParticleBgBaseView:setRenderScaleX(-1)
	
	EnemyBurstAttackCutInPortraitBaseViewStandardPosX 	= EnemyBurstAttackCutInPortraitBaseView:getX()
	EnemyBurstAttackCutInPortraitBaseViewStandardPosY 	= EnemyBurstAttackCutInPortraitBaseView:getY()
	EnemyBurstAttackCutInPortraitBaseView2StandardPosX 	= EnemyBurstAttackCutInPortraitBaseView2:getX()
	EnemyBurstAttackCutInPortraitBaseView2StandardPosY 	= EnemyBurstAttackCutInPortraitBaseView2:getY()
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
	EnemyPendingBurstAttackCutInList[0].aPos 				= aPos
	EnemyPendingBurstAttackCutInList[0].bPos 				= bPos
	EnemyPendingBurstAttackCutInList[0].CallBackFunction 	= CallBackFunctionWhenDone
	EnemyPendingBurstAttackCutInList[0].RoleInstance 		= RoleInstance
	EnemyPendingBurstAttackCutInListNextSlot = 1
	TriggerEnemyBurstAttackCutIn(0)
	FreezeBattleField()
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
    --local hasJointSkill = EnemyBigSkillToJointskill(RoleInstance)

	local resID = BattleInfo[0].EnemyInfo[RoleInstance.Pos].PortraitRoleName

	EnemyBurstAttackCutInCurrentPortrait = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/1.png"
	thisGroup:RetainDynamicImage(EnemyBurstAttackCutInCurrentPortrait)
	local profileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(resID))
	local profileInfo = json4lua_decode(profileInfoStr)	
	EnemyBurstAttackCutInPortraitImgView:setSize(profileInfo.width, profileInfo.height)
	EnemyBurstAttackCutInPortraitImgView:setDynamicImage(EnemyBurstAttackCutInCurrentPortrait)
	EnemyBurstAttackCutInPortraitImgView:setPosition((EnemyBurstAttackCutInPortraitBaseView:getWidth() - profileInfo.width) - (profileInfo.x_offset + 60), profileInfo.y_offset)
	
	-- if hasJointSkill == true then
 --    	SetupEnemyPartnerCutInViews()
 --    end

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
	EnemyBurstAttackCutInMainView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)

	local x1 = EnemyBurstAttackCutInPortraitBaseView:getX()
	local y1 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	local x2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosX
	local y2 = EnemyBurstAttackCutInPortraitBaseViewStandardPosY
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_QUART, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "AfterEnemyBurstAttackPortraitShown1", 0)
	
	x1 = EnemyBurstAttackCutInView:getX()
	y1 = EnemyBurstAttackCutInViewStandardPosY
	x2 = EnemyBurstAttackCutInViewStandardPosX
	y2 = EnemyBurstAttackCutInViewStandardPosY
	EnemyBurstAttackCutInView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)	
	
	x1 = EnemyBurstAttackCutInNameBaseView:getX()
	y1 = EnemyBurstAttackCutInNameBaseViewStandardPosY
	x2 = EnemyBurstAttackCutInNameBaseViewStandardPosX
	y2 = EnemyBurstAttackCutInNameBaseViewStandardPosY
	EnemyBurstAttackCutInNameBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0.3, "", "", "", 0)
	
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
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "", "AfterEnemyBurstAttackPortraitShown2", 0)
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
	EnemyBurstAttackCutInPortraitBaseView:setPositionTrans(x1, y1, x2, y2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	EnemyBurstAttackCutInPortraitBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	EnemyBurstAttackCutInView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	EnemyBurstAttackCutInNameBaseView:setAlphaTrans(a1, a2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "", 0)
	EnemyBurstAttackCutInMainView:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "EnemyBurstAttackCutInDone", 0)
end

function EnemyBurstAttackCutInDone()
	--XCLOG("OK IN EnemyBurstAttackCutInDone EnemyCurrentPlayingBurstAttackCutInIndex:" .. EnemyCurrentPlayingBurstAttackCutInIndex)
	DecInProgressActionCount()
	EnemyBurstAttackCutInPortraitBaseView:setHide(true)
	EnemyBurstAttackCutInPortraitBaseView:setAlpha(255)
	EnemyBurstAttackCutInPortraitBaseView2:setHide(true)
	EnemyBurstAttackCutInPortraitBaseView2:setAlpha(255)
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
	UnfreezeBattleField()
end






function FreezeBattleField()
	--XCLOG("OK IN FreezeBattleField ...")
	SetIUGroupMode(1, 0)
end

function UnfreezeBattleField()
	--XCLOG("OK IN UnfreezeBattleField ...")
	SetIUGroupMode(1, kBattleSpeed)
end


function CheckDeadBattlerNum()
	local obj = nil
	local count = 0
	for i = 0, 5 do
		obj = OurTeam[i]
		if obj ~= nil and obj.HP <= 0 then
			count = count + 1
		end
	end
	return count
end

function GetStarRating()
	local deadNum = CheckDeadBattlerNum()
-- new rating rules
	if deadNum == 0 then
		return 3
	elseif deadNum == 1 then
		return 2
	else
		return 1
	end
	
-- old rating rules
--	--XCLOG("OK IN GetStarRating .. RoundCounter:" .. RoundCounter .. " BattleTotalNum:" .. BattleTotalNum .. " DEAD:" ..  deadNum)
--	if deadNum > 0 then
--		return 1
--	elseif RoundCounter <= BattleTotalNum * 2 + 1 then
--		return 3
--	elseif RoundCounter <= BattleTotalNum * 3 + 2 then
--		return 2
--	else
--		return 1
--	end
end

function OnBattleWin()
	if BattleWinEventSendFlag == true then
		return
	end
	--XCLOG("ok in OnBattleWin ... ")
	TraceMaskState("OnBattleWin ENTER")
	BattleWinEventSendFlag = true
	StopRoundCircle()
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		TraceMaskState("OnBattleWin ELEMENT_BEFORE_SHOW_SCREEN_MASK")
		ScreenMask:setHide(false)
		ScreenMask:setFillColorA(0)
		TraceMaskState("OnBattleWin ELEMENT_AFTER_SCREEN_MASK_ALPHA_0")
		ScreenMask:setValueTrans(0, 255, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 1.0, 0.0, "", "ScreenMaskFadeAnimationFunc", "", 0, kBattleMainIUGroupID)
		TraceMaskState("OnBattleWin ELEMENT_AFTER_SCREEN_MASK_FADE_START")
		showAwaitingPrompt()
		ElementBattleWin()
		MainFrame:setDelayEvent(1.5, "DeleteBFActionLayerAllContent", 0, kBattleMainIUGroupID)

	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
		OnAllianceBattleWin()
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattle then
		--XCLOG("ok in OnBattleWin kGuanqiaTypeAllianceBattle")
		StopRoundCircle()
		OnAllicanceBattlefieldEnd()
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
		--XCLOG("ok in OnBattleWin kGuanqiaTypeAllianceBattleBoss")
		StopRoundCircle()
		OnAllicanceBattlefieldEnd()
	else
		NormalBattleWin()
--		MainFrame:setDelayEvent(1.5, "DeleteBFActionLayerAllContent", 0, kBattleMainIUGroupID)
	end
	RequestBackEndToRecordGuideStep()
	BattleIsON = false
end

function ScreenMaskFadeAnimationFunc(ft, c, ud)
	ScreenMask:setFillColorA(c)
	if c == 0 or c == 255 then
		--XCLOG("TRACE_MASK ScreenMaskFadeAnimationFunc c:" .. tostring(c))
	end
end

function HandOverToEndBattleWindow(WinOrLose)
	ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
	BattleIsON = false
	HideBattleMenu()
	ShowPlatformToolsBar()
	
	local eid = EVENT_BATTLE_SEND_BATTLEWIN_INFO
	local bos = ByteArrayOutputStream()
	bos:writeUTF8("UIMainView")
	bos:writeBool(false)
	bos:writeBool(true)
	bos:writeUTF8("EndBattleWindow")
	local bis = OutputStreamToInputStream(bos)
	sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")

	local bos3 = ByteArrayOutputStream()
	bos3:writeUTF8(BattleID)

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then	
		eid = EVENT_BATTLE_SEND_BATTLEWIN_INFO_2
		--XCLOG("ok in HandOverToEndBattleWindow ... ElementBattleStar:" .. ElementBattleStar)
		bos3:writeInt(ElementBattleStar)
	else
		if  CurrentBattleStaticInfoTable.type == 7 then
			eid = EVENT_BATTLE_SEND_BATTLEWIN_INFO_LUN_JIAN
		end
		local starRating = GetStarRating()
		--XCLOG("ok in HandOverToEndBattleWindow ... starRating:" .. starRating)
		bos3:writeInt(starRating)
	end

	BattleResourceTable.CardNum = BattleResourceTable.CardNum - 1
	BattleResourceTable.ItemNum = BattleResourceTable.ItemNum - 1
	BattleResourceTable.Coin = BattleResourceTable.Coin -- - TPResourceEncryptNum * 1000000
	BattleResourceTable.Food = BattleResourceTable.Food -- - TPResourceEncryptNum * 1000000
	local BattleResTableStr = json4lua_encode(BattleResourceTable)
	--XCLOG("OK IN HandOverToEndBattleWindow ... BattleResTableStr:" .. BattleResTableStr)
	bos3:writeUTF8(BattleResTableStr)
	
	if IsFriend(FriendUID) then
		bos3:writeUTF8("")
	else
		bos3:writeUTF8(FriendUID)
	end

	local BattleConsumeTableStr = json4lua_encode(BattleConsumeTable)
	--XCLOG("OK IN HandOverToEndBattleWindow ... BattleConsumeTableStr:" .. BattleConsumeTableStr)
	bos3:writeUTF8(BattleConsumeTableStr)
	bos3:writeInt(GetResurrectionCount())
	
	local r1, r2 = BattleStatsSerialize()
	bos3:writeUTF8(r1)
	bos3:writeUTF8(r2)
	
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		bos3:writeBool(WinOrLose)
		bos3:writeInt(ElementBattleIndex)
	end
	
	local bis3 = OutputStreamToInputStream(bos3)
	sendEvent(eid, bis3, "EndBattleWindow")
end

function NormalBattleWin()
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
		local bos = ByteArrayOutputStream()
		bos:writeUTF8("UIMainView")
		bos:writeBool(false)
		bos:writeBool(true)
		bos:writeUTF8("HomeWindow")
		local bis = OutputStreamToInputStream(bos)
		sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
	else
		HandOverToEndBattleWindow()
	end
end

ElementBattleWinRequestStr = ""
function ElementBattleWin()
	-- --XCLOG("BattleConsumeTable........Item" .. json4lua_encode(BattleConsumeTable.Item)  )
	-- --XCLOG("BattleConsumeTable.ItemNum" .. BattleConsumeTable.ItemNum )
	local sendUseItem = GetUseItemData(BattleConsumeTable.Item, BattleConsumeTable.ItemNum)
	local ConsumeTableJsonStr = json4lua_encode(sendUseItem)
	--XCLOG("OK IN ElementBattleWin ... ConsumeTableJsonStr:" .. ConsumeTableJsonStr)
	local GotResource = "{\"1\":" .. tostring((BattleResourceTable.Coin - ElementBattleOldResource.Coin)) .. ",\"11\":" .. tostring(BattleResourceTable.Food - ElementBattleOldResource.Food) .. "}"
	local starRating 	= GetStarRating()
	ElementBattleStar 	= ElementBattleStar + starRating
	SetStarCollectionCounter(ElementBattleStar)
	ElementBattleWinRequestStr = "[\"Battle.ElementMissionClear\",[" .. ElementBattleIndex .. ", " .. tostring(starRating) .. ", " .. ConsumeTableJsonStr .. ", " .. GotResource .. ", []]]"
	SendElementBattleWinRequest()
end

function SendElementBattleWinRequest()
	sendBackEndRequest(thisGroup, ElementBattleWinRequestStr, "OnElementBattleWinCallback", 0, true, false)
end

NewElementBattleIndex = 0
NewElementBattleInfoStr = ""
function OnElementBattleWinCallback(event, is)
	--XCLOG("OK IN OnElementBattleWinCallback")
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnElementBattleWinCallback ... UD:" .. ud .. " STR:" .. str .. " ec:" .. ec)
	end
	
	if (ec == 0) then
		--XCLOG("OK IN OnElementBattleWinCallback")
        local t = json4lua_decode(str)
        NewElementBattleIndex = t.missionId
        if NewElementBattleIndex ~= nil then
        	NewElementBattleInfoStr = str
			MainFrame:setDelayEvent(2.0, "RestartNewElementBattle", 0, kBattleMainIUGroupID)
		else
			NewElementBattleInfoStr = ""
			HandOverToEndBattleWindow(true)
			hideAwaitingPrompt()
		end
    elseif ec == -2 then
    	-- ShowMessage(BattleMenuFrame, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, SendElementBattleWinRequest, nil, false)
    	ShowMessage(BattleMenuFrame, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, SendElementBattleWinRequest, nil, false)

    else
		-- ShowMessage(BattleMenuFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendElementBattleWinRequest, nil, false)
		ShowMessage(BattleMenuFrame, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkConnectionErrorPrompt"), nil, nil, SendElementBattleWinRequest, nil, false)
	end
end

function RestartNewElementBattle(ft, c, ud)
	local bos2 = ByteArrayOutputStream()
	bos2:writeUTF8(NewElementBattleIndex)
	bos2:writeUTF8(0)
	bos2:writeUTF8(NewElementBattleInfoStr)
	bos2:writeBool(false)
	bos2:writeInt(CurrentTeamID)
	bos2:writeBool(false)
	local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_ELEMENT_BATTLE_INFO_2, bis2, "BattleMainFrame")
end

function DeleteBothSideRoleInstance()
	--XCLOG("OK IN DeleteBothSideRoleInstance... ")
	DeleteOurTeamRoleInstance()
	DeleteEnemyTeamRoleInstance()
	RemoveSoundEffect()
end

function DeleteBFActionLayerAllContent()
	TraceMaskState("DeleteBFActionLayerAllContent ENTER")
	ToggleAttackDropItemAnimation(kOFF)
	DeleteBothSideRoleInstance()
	QuickCollectDrop()
	DisableTimer(BuffIconSwitchTimer)
	thisGroup:ReleaseAllDynamicImage()
	TraceMaskState("DeleteBFActionLayerAllContent EXIT")
end

function DeleteOurTeamRoleInstance()
	local obj = nil
	for i = 0, 5 do
		obj = OurTeam[i]
		CancelFuckNumAnim(PosToCmdIndex(i))
		if obj ~= nil then
			--XCLOG("OK IN DeleteOurTeamRoleInstance... i = " .. i)
			DeleteRole(obj.BaseView, obj.RoleView)
			obj.BaseView:deleteAllSubView()
			BFActionLayer:deleteSubView(obj.BaseView:getTag())
			HideDamageParticleFXView(kSideOurSide, i)
		end
		OurTeam[i] = nil
	end
	HideTotalDamageParticleFXView(kSideOurSide)
	BPballReleaseFXImg()
end

function DeleteEnemyTeamRoleInstance()
	if BattleInfo[BattleCurrentIndex] == nil then
		return
	end
	local obj = nil
	for i = 0, 5 do
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
		if obj ~= nil and obj.BaseView ~= nil then
			--XCLOG("OK IN DeleteEnemyTeamRoleInstance... i = " .. i .. " BattleCurrentIndex:" .. BattleCurrentIndex)
			DeleteRole(obj.BaseView, obj.RoleView)
			obj.BaseView:deleteAllSubView()
			BFActionLayer:deleteSubView(obj.BaseView:getTag())
			HideDamageParticleFXView(kSideEnemySide, i)
		end
		BattleInfo[BattleCurrentIndex].EnemyInfo[i] = nil
	end
	HideTotalDamageParticleFXView(kSideEnemySide)
end

-- *************************************************************************************************************
-- Batter Attack Functions ---
-- *************************************************************************************************************
BatterAttackTable = {}
--战斗系统数据初始化
function BatterAttackInitialization()
	BatterAttackTable[kSideOurSide] 	= {}
	BatterAttackTable[kSideEnemySide] 	= {}
	
	for i = 0, 5 do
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
		
		BatterAttackTable[kSideOurSide][i][5]   = {}
		BatterAttackTable[kSideOurSide][i][5].i = -1
		BatterAttackTable[kSideOurSide][i][5].n	= 0
		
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
		
		BatterAttackTable[kSideEnemySide][i][5]   	= {}
		BatterAttackTable[kSideEnemySide][i][5].i 	= -1
		BatterAttackTable[kSideEnemySide][i][5].n	= 0
	end
end

function BatterAttackResetSlot(Side, Pos)
	BatterAttackTable[Side][Pos][0].i   = -1
	BatterAttackTable[Side][Pos][1].i   = -1
	BatterAttackTable[Side][Pos][2].i   = -1
	BatterAttackTable[Side][Pos][3].i   = -1
	BatterAttackTable[Side][Pos][4].i   = -1
	BatterAttackTable[Side][Pos][5].i   = -1
	
	BatterAttackTable[Side][Pos][0].n   = 0
	BatterAttackTable[Side][Pos][1].n   = 0
	BatterAttackTable[Side][Pos][2].n   = 0
	BatterAttackTable[Side][Pos][3].n   = 0
	BatterAttackTable[Side][Pos][4].n   = 0
	BatterAttackTable[Side][Pos][5].n   = 0
end

function BatterAttackSetAttack(Side, Pos, TargetPos, Num)
	--XCLOG("OK IN BatterAttackSetAttack .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " targetPos:" .. tostring(TargetPos) .. " Num:" .. tostring(Num))
	BatterAttackTable[Side][Pos][0].i   = Num
	BatterAttackTable[Side][Pos][1].i   = Num
	BatterAttackTable[Side][Pos][2].i   = Num
	BatterAttackTable[Side][Pos][3].i   = Num
	BatterAttackTable[Side][Pos][4].i   = Num
	BatterAttackTable[Side][Pos][5].i   = Num
	
	BatterAttackTable[Side][Pos][0].n   = Num
	BatterAttackTable[Side][Pos][1].n   = Num
	BatterAttackTable[Side][Pos][2].n   = Num
	BatterAttackTable[Side][Pos][3].n   = Num
	BatterAttackTable[Side][Pos][4].n   = Num
	BatterAttackTable[Side][Pos][5].n   = Num
end

function BatterAttackGetAttackNum(Side, Pos, TargetPos)	
	local res = BatterAttackTable[Side][Pos][TargetPos].i
	BatterAttackTable[Side][Pos][TargetPos].i = res - 1	
	--XCLOG("OK IN BatterAttackGetAttackNum .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " TargetPos:" .. tostring(TargetPos) .. " res:" .. tostring(res))
	return res, BatterAttackTable[Side][Pos][TargetPos].n
end

function BatterAttackPeekAttackIndex(Side, Pos, TargetPos)
	local res = BatterAttackTable[Side][Pos][TargetPos].i
	--XCLOG("OK IN BatterAttackPeekAttackIndex .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " TargetPos:" .. tostring(TargetPos) .. " res:" .. tostring(res))
	return res
end

-- *************************************************************************************************************
-- Joint Attack Functions ---
-- *************************************************************************************************************
JointAttackMainTimer = nil
JointAttackPool = {}
JointAttackTolerenceInFrame = 2
--初始化攻击table
function JointAttackInitialization()
	JointAttackPool[kSideOurSide] = {}              --己方
	JointAttackPool[kSideEnemySide] = {}            --敌方

	for i = 0, 5 do
		JointAttackPool[kSideOurSide][i] = {}
		JointAttackPool[kSideEnemySide][i] = {}
	end
	
	for i = 0, 5 do
		for j = 0, 5 do
			JointAttackPool[kSideOurSide][i][j] = 0
			JointAttackPool[kSideEnemySide][i][j] = 0
		end
	end

--	JointAttackMainTimer = thisGroup:StoneTimerRegisterCallBack("JointAttackMainTimerFunction", 0, true)
--	StoneTimerEnableTimer(JointAttackMainTimer)
--注册，开启定时器
	JointAttackMainTimer = RegistTimerEvent(0, JointAttackMainTimerFunction, nil)
	EnableTimer(JointAttackMainTimer)
end

function RegisterAttack(DefSide, AtkPos, DefPos)
	JointAttackPool[DefSide][DefPos][AtkPos] = JointAttackPool[DefSide][DefPos][AtkPos] + JointAttackTolerenceInFrame
end

function JointAttackMainTimerFunction(ft)
	for i = 0, 5 do
		for j = 0, 5 do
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
	for i = 0, 5 do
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
--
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
-- Item Drop Functions ---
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

--攻击掉落系统初始化
function AttackDropInitialization()
	AttackDropList[kAttackDropTypeHeart] 	= {}
	AttackDropList[kAttackDropTypeBP] 		= {}
	AttackDropList[kAttackDropTypeCoin] 	= {}
	AttackDropList[kAttackDropTypeFood] 	= {}
	AttackDropList[kAttackDropTypeCard] 	= {}
	AttackDropList[kAttackDropTypeItem] 	= {}

	AttackDropListSize[kAttackDropTypeHeart] 	= 0
	AttackDropListSize[kAttackDropTypeBP] 		= 0
	AttackDropListSize[kAttackDropTypeCoin] 	= 0
	AttackDropListSize[kAttackDropTypeFood] 	= 0
	AttackDropListSize[kAttackDropTypeCard] 	= 0
	AttackDropListSize[kAttackDropTypeItem] 	= 0

	AttackDropIconSize[kAttackDropTypeHeart] 	= {}
	AttackDropIconSize[kAttackDropTypeBP] 		= {}
	AttackDropIconSize[kAttackDropTypeCoin] 	= {}
	AttackDropIconSize[kAttackDropTypeFood] 	= {}
	AttackDropIconSize[kAttackDropTypeCard] 	= {}
	AttackDropIconSize[kAttackDropTypeItem] 	= {}
	
	AttackDropIconSize[kAttackDropTypeHeart].w 	= 27
	AttackDropIconSize[kAttackDropTypeHeart].h 	= 25
	AttackDropIconSize[kAttackDropTypeBP].w 	= 18
	AttackDropIconSize[kAttackDropTypeBP].h 	= 42
	AttackDropIconSize[kAttackDropTypeCoin].w 	= 27
	AttackDropIconSize[kAttackDropTypeCoin].h 	= 28
	AttackDropIconSize[kAttackDropTypeFood].w 	= 34
	AttackDropIconSize[kAttackDropTypeFood].h 	= 35
	AttackDropIconSize[kAttackDropTypeCard].w 	= 80
	AttackDropIconSize[kAttackDropTypeCard].h 	= 80
	AttackDropIconSize[kAttackDropTypeItem].w 	= 64
	AttackDropIconSize[kAttackDropTypeItem].h 	= 64
	
	AttackDropCollectPos[kAttackDropTypeHeart] 	= {}
	AttackDropCollectPos[kAttackDropTypeBP] 	= {}
	AttackDropCollectPos[kAttackDropTypeCoin] 	= {}
	AttackDropCollectPos[kAttackDropTypeFood] 	= {}
	AttackDropCollectPos[kAttackDropTypeCard] 	= {}
	AttackDropCollectPos[kAttackDropTypeItem] 	= {}
	
	AttackDropCollectPos[kAttackDropTypeHeart].x 	= -1
	AttackDropCollectPos[kAttackDropTypeHeart].y 	= -1
	AttackDropCollectPos[kAttackDropTypeBP].x 		= -1
	AttackDropCollectPos[kAttackDropTypeBP].y 		= -1
	AttackDropCollectPos[kAttackDropTypeCoin].x 	= MainFrame_BattleFieldFrame_TopPanel_CoinCollection:getX() + 15
	AttackDropCollectPos[kAttackDropTypeCoin].y 	= 10
	AttackDropCollectPos[kAttackDropTypeFood].x 	= MainFrame_BattleFieldFrame_TopPanel_KarmaCollection:getX() + 15
	AttackDropCollectPos[kAttackDropTypeFood].y 	= 10
	AttackDropCollectPos[kAttackDropTypeCard].x 	= MainFrame_BattleFieldFrame_TopPanel_SoulCollection:getX() + 15
	AttackDropCollectPos[kAttackDropTypeCard].y 	= 10
	AttackDropCollectPos[kAttackDropTypeItem].x 	= MainFrame_BattleFieldFrame_TopPanel_TopRightCorner:getX() + 5
	AttackDropCollectPos[kAttackDropTypeItem].y 	= 0
	
	AttackDropAnimationFrameNum[kAttackDropTypeHeart] 	= 8
	AttackDropAnimationFrameNum[kAttackDropTypeBP] 		= 6
	AttackDropAnimationFrameNum[kAttackDropTypeCoin] 	= 5
	AttackDropAnimationFrameNum[kAttackDropTypeFood] 	= 7
	AttackDropAnimationFrameNum[kAttackDropTypeCard] 	= 1
	AttackDropAnimationFrameNum[kAttackDropTypeItem] 	= 1
	
	AttackDropAnimationFrameFileName[kAttackDropTypeHeart] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeBP] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeFood] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeCard] 	= {}
	AttackDropAnimationFrameFileName[kAttackDropTypeItem] 	= {}
	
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
	
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin][0] = "png/common/coin/1.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin][1] = "png/common/coin/2.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin][2] = "png/common/coin/3.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin][3] = "png/common/coin/4.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeCoin][4] = "png/common/coin/4.png"
	
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][0] = "png/common/food/1.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][1] = "png/common/food/2.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][2] = "png/common/food/3.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][3] = "png/common/food/4.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][4] = "png/common/food/5.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][5] = "png/common/food/6.png"
	AttackDropAnimationFrameFileName[kAttackDropTypeFood][6] = "png/common/food/6.png"
	
	AttackDropAnimationFrameFileName[kAttackDropTypeCard][0] = ""
	
	AttackDropAnimationFrameFileName[kAttackDropTypeItem][0] = ""
	

	AttackDropMainTimer = RegistTimerEvent(0.2, AttackDropMainTimerFunction, nil)
	ToggleAttackDropItemAnimation(kOFF)
end

function ToggleAttackDropItemAnimation(sw)
	if sw == kON then
		EnableTimer(AttackDropMainTimer)
	else
		DisableTimer(AttackDropMainTimer)
	end
end

--定时器函数
--攻击掉落
function AttackDropMainTimerFunction()
	AttackDropMainTimerCounter = (AttackDropMainTimerCounter + 1) % AttackDropItemAnimationHashFactor
	for DropType = kAttackDropTypeHeart, kAttackDropTypeFood do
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

function SetupAttackDropItemImg(ItemFileName)
	AttackDropAnimationFrameFileName[kAttackDropTypeItem][0] = ItemFileName
end

function NewAttackDrop(DropType, ePos, X, Y, Amount)	-- X,Y 掉落出现的位置（人物身高的一半）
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

function NewAttackDropItem(ItemID, ePos, X, Y, Amount)	-- X,Y 掉落出现的位置（人物身高的一半）
	--XCLOG("OK IN NewAttackDropItem .. ItemID:" .. ItemID .. " ePos:" .. ePos)
	if DropAmountUpToLimit2(ItemID, Amount) == true then
		--XCLOG("DropAmountUpToLimit2 ..........")
		return
	end
	RegisterDrops(ItemID, Amount)

	local Index = AttackDropListSize[kAttackDropTypeItem]
	local MidPosX, MidPosY, LandPosX, LandPosY 	= DecideAttackDropLandPos(ePos, X, Y)
	local DropItemWidth 		= AttackDropIconSize[kAttackDropTypeItem].w
	local DropItemHeight 		= AttackDropIconSize[kAttackDropTypeItem].h
	local BaseView 				= AddView(BFActionLayer, "atkdrp:" .. tostring(kAttackDropTypeItem) .. tostring(Index), X, Y, DropItemWidth, DropItemHeight, false, false)
	local FrameViews 			= CreateAttackDropAnimationImages(BaseView, kAttackDropTypeItem, DropItemWidth, DropItemHeight)	
	BaseView:setHide(true)
	BaseView:setZIndex(LandPosY - DropItemHeight)
	
	AttackDropList[kAttackDropTypeItem][Index] = {}
	AttackDropList[kAttackDropTypeItem][Index].BaseView 		= BaseView
	AttackDropList[kAttackDropTypeItem][Index].FrameViews 		= FrameViews
	AttackDropList[kAttackDropTypeItem][Index].CurrentFrame 	= 0
	AttackDropList[kAttackDropTypeItem][Index].StartX 			= X
	AttackDropList[kAttackDropTypeItem][Index].StartY 			= Y
	AttackDropList[kAttackDropTypeItem][Index].MidPosX 			= MidPosX
	AttackDropList[kAttackDropTypeItem][Index].MidPosY	 		= MidPosY
	AttackDropList[kAttackDropTypeItem][Index].LandPosX 		= LandPosX
	AttackDropList[kAttackDropTypeItem][Index].LandPosY 		= LandPosY - DropItemHeight
	AttackDropList[kAttackDropTypeItem][Index].ItemID			= ItemID
	AttackDropList[kAttackDropTypeItem][Index].Amount			= Amount
	AttackDropList[kAttackDropTypeItem][Index].IsAnimating		= false
	AttackDropListSize[kAttackDropTypeItem] = Index + 1
	StartAttackDrop(kAttackDropTypeItem, Index)
end

function NewAttackDropCard(ePos, X, Y, Amount, CardID, CardExp)	-- X,Y 掉落出现的位置（人物身高的一半）
	local Index = AttackDropListSize[kAttackDropTypeCard]
	local DropItemWidth 		= AttackDropIconSize[kAttackDropTypeCard].w
	local DropItemHeight 		= AttackDropIconSize[kAttackDropTypeCard].h
	local BaseView 				= AddView(BFActionLayer, "atkdrp:" .. tostring(kAttackDropTypeCard) .. tostring(Index), X - DropItemWidth / 2, Y, DropItemWidth, DropItemHeight, false, false)
	
	local FrameViews = AddSoulEffectView(BaseView, "soul", 0, 0, DropItemWidth, DropItemHeight, "png/common/soul/1.png", false)
		
	BaseView:setZIndex(Y - DropItemHeight)
	
	AttackDropList[kAttackDropTypeCard][Index] = {}
	AttackDropList[kAttackDropTypeCard][Index].BaseView 		= BaseView
	AttackDropList[kAttackDropTypeCard][Index].FrameViews 		= FrameViews
	AttackDropList[kAttackDropTypeCard][Index].CurrentFrame 	= 0
	AttackDropList[kAttackDropTypeCard][Index].StartX 			= X
	AttackDropList[kAttackDropTypeCard][Index].StartY 			= Y
	AttackDropList[kAttackDropTypeCard][Index].MidPosX 			= 0
	AttackDropList[kAttackDropTypeCard][Index].MidPosY	 		= 0
	AttackDropList[kAttackDropTypeCard][Index].LandPosX 		= 0
	AttackDropList[kAttackDropTypeCard][Index].LandPosY 		= 0
	AttackDropList[kAttackDropTypeCard][Index].Amount			= Amount
	AttackDropList[kAttackDropTypeCard][Index].CardID			= CardID
	AttackDropList[kAttackDropTypeCard][Index].CardExp			= CardExp
	AttackDropList[kAttackDropTypeCard][Index].IsAnimating		= false
	AttackDropListSize[kAttackDropTypeCard] = Index + 1
	
	AttackDropList[kAttackDropTypeCard][Index].FrameViews:setHide(false)
	AttackDropList[kAttackDropTypeCard][Index].BaseView:setHide(false)
	AttackDropList[kAttackDropTypeCard][Index].BaseView:setPosition(AttackDropList[kAttackDropTypeCard][Index].StartX, AttackDropList[kAttackDropTypeCard][Index].StartY)
end

function DecideAttackDropLandPos(ePos, X, Y)
	local ePosX, ePosY = StandPointToXY(kSideEnemySide, ePos)
	local Dir = 1
	
	if randNum(100) < 38 then
		Dir = -1
	end
	
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_FIRST or GuideStep == GUIDE_BATTLE_SECOND) then
		local test_flag = false
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_8 and BattleCurrentIndex == 1) then
			test_flag = true
		end
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle2_1 and BattleCurrentIndex == 0) then
			test_flag = true
		end
		if test_flag == true then
			Dir = 1
		end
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
	if DropType == kAttackDropTypeItem then
		ImgView = AddImageView(ParentView, "0", 0, 0, W, H, false, false, false, AttackDropAnimationFrameFileName[DropType][0], true)
		ImgView:setHide(false)
		FrameViews[0] = ImgView
	elseif DropType == kAttackDropTypeCard then
	
	else
		for i = 0, FrameNum - 1 do
			ImgView = AddImageView(ParentView, tostring(i), 0, 0, W, H, false, false, false, AttackDropAnimationFrameFileName[DropType][i])
			ImgView:setHide(true)
			FrameViews[i] = ImgView
		end
	end
	return FrameViews
end

function StartAttackDrop(DropType, Index)
	--XCLOG("OK IN StartAttackDrop .. DropType:" .. DropType .. " Index:" .. Index)
	local DropItem = AttackDropList[DropType][Index]
	local DropItemTag = DropType * 10000 + Index
	DropItem.FrameViews[0]:setHide(false)
	DropItem.BaseView:setHide(false)
	
	AttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.StartX, DropItem.StartY, DropItem.MidPosX, DropItem.MidPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.35, 0.0, "", "", "WhenAttackDropLand", DropItemTag, kBattleMainIUGroupID)
	if DropItem.StartX < DropItem.MidPosX then
		AttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(0, 360, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	else
		AttackDropList[DropType][Index].AniID2 = DropItem.BaseView:setRotateTrans(360, 0, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "", 0, kBattleMainIUGroupID)
	end
end

function WhenAttackDropLand(ft, c, ud)
	--XCLOG("OK IN WhenAttackDropLand UD:" .. ud)
	local DropType 	= int(ud / 10000)
	local Index		= int(ud % 10000)
	local DropItem 	= AttackDropList[DropType][Index]
	AttackDropList[DropType][Index].AniID1 = nil
	AttackDropList[DropType][Index].AniID1 = DropItem.BaseView:setPositionTrans(DropItem.MidPosX, DropItem.MidPosY, DropItem.LandPosX, DropItem.LandPosY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_BOUNCE, TWEEN_DIR_EASEOUT, 0.9, 0.0, "", "", "", ud, kBattleMainIUGroupID)
end

function DecideHeartCollectPos()
	local t 	= {}
	local c 	= 0
	for i = 0, 5 do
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
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		local test_flag = false
		if (GetTutorialEventCounter() == kBattleTutorialStep_Battle1_9) then
			test_flag = true
		end
		if test_flag == true then
			local obj = OurTeam[0]
			local PosX, PosY = StandPointToXY(kSideOurSide, 0)
			return PosX, PosY - 50, 0
		end
	end	
	
	local t 	= {}
	local c 	= 0
	
	for i = 0, 5 do 	-- first pass, select candidates
		local obj = OurTeam[i]
		if obj ~= nil and obj.BeingShown == true and obj.MaxBP ~= 999 and obj.IsBeast ~= true then
			t[c] = i
			c = c + 1
		end
	end
	if c > 0 then 		-- second pass, random selection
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
	local CollectTimeBase			= 0.56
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
	local CollectTimeBase			= 0.66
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

function CollectDropFood()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.6
	local CollectTimeRandomFactor	= 65
	
		
	local DropType 		= kAttackDropTypeFood
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX 	= AttackDropCollectPos[DropType].x + randNum(20)
		CollectPosY		= 10
		DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
		if DropItem.AniID1 ~= nil then
			cancelViewAnimation(DropItem.AniID1)
		end
		DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
	end
end

function CollectDropCoin()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.5
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeCoin
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX 	= AttackDropCollectPos[DropType].x + randNum(20)
		CollectPosY		= 10
		DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
		if DropItem.AniID1 ~= nil then
			cancelViewAnimation(DropItem.AniID1)
		end
		DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
	end
end

function CollectDropCard()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.5
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeCard
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0 + 0.4
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0) + 0.2
		CollectPosX 	= AttackDropCollectPos[DropType].x + randNum(20)
		CollectPosY		= -35
		DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
		if DropItem.AniID1 ~= nil then
			cancelViewAnimation(DropItem.AniID1)
		end
		DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
	end
end

function CollectDropItem()
	local DropItem		= nil
	local CollectTime 	= 0
	local CollectDelay 	= 0
	local CollectPosX 	= 0
	local CollectPosY 	= 0
	local DropItemTag   = 0
	local TargetPos		= 0
	
	local CollectDelayRandomFactor 	= 20
	local CollectTimeBase			= 0.5
	local CollectTimeRandomFactor	= 65
	
	local DropType 		= kAttackDropTypeItem
	local MaxDropIndex 	= AttackDropListSize[DropType] - 1
	for DropIndex = 0, MaxDropIndex do
		DropItem 		= AttackDropList[DropType][DropIndex]
		CollectDelay 	= randNum(CollectDelayRandomFactor) / 100.0
		CollectTime 	= CollectTimeBase + (randNum(CollectTimeRandomFactor) / 100.0)
		CollectPosX 	= AttackDropCollectPos[DropType].x + randNum(20)
		CollectPosY		= 10
		DropItemTag 	= (DropType * 10000 + DropIndex) + (DropItem.Amount * 100000)
		if DropItem.AniID1 ~= nil then
			cancelViewAnimation(DropItem.AniID1)
		end
		DropItem.BaseView:setPositionTrans(DropItem.BaseView:getX(), DropItem.BaseView:getY(), CollectPosX, CollectPosY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, CollectTime, CollectDelay, "", "", "AfterDroppedItemBeenCollected", DropItemTag, kBattleMainIUGroupID)
	end
end

function CollectDrops()
	local delay = 0
	MainFrame:setDelayEvent(delay, "CollectDropHeart", 0, kBattleMainIUGroupID)
	MainFrame:setDelayEvent(delay, "CollectDropBP", 0, kBattleMainIUGroupID)
	MainFrame:setDelayEvent(delay, "CollectDropFood", 0, kBattleMainIUGroupID)
	MainFrame:setDelayEvent(delay, "CollectDropCoin", 0, kBattleMainIUGroupID)
	MainFrame:setDelayEvent(delay, "CollectDropCard", 0, kBattleMainIUGroupID)
	MainFrame:setDelayEvent(delay, "CollectDropItem", 0, kBattleMainIUGroupID)
end

function ClearDropList()
	--XCLOG("OK IN ClearDropList .. ")
	local MaxDropIndex
	for DropType = 1, 6 do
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
	for DropType = 1, 6 do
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
	
	if DropType == kAttackDropTypeCard then
		DropItem.FrameViews:setAlphaTrans(255, 0, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.5, 0.15, "", "", "DelayedCardCollection", ud, kBattleMainIUGroupID)
	else	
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
		elseif DropType == kAttackDropTypeCoin then
			if IsInAllianceBattle() == true then
				Amount = Amount * 5
			end
			SetCoinCollectionCounter(GetCoinCollectionCounter() + Amount)
		elseif DropType == kAttackDropTypeFood then
			if IsInAllianceBattle() == true then
				Amount = Amount * 5
			end
			SetKarmaCollectionCounter(GetKarmaCollectionCounter() + Amount)
		elseif DropType == kAttackDropTypeItem then
			BattleResourceGetAItem(DropItem.ItemID)
		end
		AttackDropList[DropType][Index] = nil
	end
end

function DelayedCardCollection(ft, c, ud)
--	--XCLOG("ok in DelayedCardCollection  ...")
	local Amount	= int(ud / 100000)
	local ud1 		= int(ud % 100000)
	local DropType 	= int(ud1 / 10000)
	local Index		= int(ud1 % 10000)
	local DropItem 	= AttackDropList[kAttackDropTypeCard][Index]
--	if DropItem ~= nil then
		BattleResourceGetACard(DropItem.CardID, DropItem.CardExp)
		local viewTag = "atkdrp:" .. tostring(kAttackDropTypeCard) .. tostring(Index)
		BFActionLayer:deleteSubView(viewTag)
		AttackDropList[kAttackDropTypeCard][Index] = nil
--	end
end

function IsAttackDropAllCollect()
	for DropType = 1, 6 do
		local MaxDropIndex = AttackDropListSize[DropType] - 1
		for DropIndex = 0, MaxDropIndex do
			if AttackDropList[DropType][DropIndex] ~= nil then
				return false
			end
		end
	end
	return true
end


function CalculateRecuPoint(Side, Pos)
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	elseif Side == kSideEnemySide then
		local i = BattleCurrentIndex
		if CurrentBattleStaticInfoTable ~= nil then
			if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN or CurrentBattleStaticInfoTable.type==kGuanqiaTypeAllianceBattle then
				i = 0
			end
		end
		obj = BattleInfo[i].EnemyInfo[Pos]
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

function RestoreOurHP(Pos, HeartCount)
	local obj 		= OurTeam[Pos]
	local oldHP 	= obj.HP
	local deltaHP 	= int(CalculateRecuPoint(kSideOurSide, Pos) * 0.2) * HeartCount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreOurHP  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	if newHP > obj.MaxHP then
		newHP = obj.MaxHP
	end
	SetCmdBtnHP(PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  50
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
	SetCmdBtnBP(PosToCmdIndex(Pos), newBP, obj.MaxBP)
end

function RestoreOurBP2(Pos, BPCount)
	--XCLOG("OK IN RestoreOurBP .. " .. BPCount)
	local obj = OurTeam[Pos]
	local oldBP = obj.BP
	local newBP = oldBP + BPCount
	if newBP > obj.MaxBP then
		newBP = obj.MaxBP
	end
	if newBP < 0 then
		newBP = 0
	end
	SetCmdBtnBP(PosToCmdIndex(Pos), newBP, obj.MaxBP)

	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  50
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
	ShowBP(X, Y, kSideOurSide, Pos, BPCount)
end


-- *************************************************************************************************************
-- Battle Menu Functions ---
-- *************************************************************************************************************

kBattleMenuGameOver = 0
kBattleMenuPause 	= 1
kBattleMenuAlliance = 2

BattleMenuHuimuNameContainer = nil
BattleMenuBattleNameContainer = nil
BattleMenuBattleProgressContainer = nil
BattleMenuGetSilverCoinAmountContainer = nil
BattleMenuGetFoodAmountContainer = nil

BattleMenuGetItemGridTable = {}
BattleMenuGetItemMaxNum = 12
BattleMenuGetCardGridTable = {}
BattleMenuGetCardMaxNum = 5

BattleMenuQuitButtonOriginalPosX = 0
BattleMenuQuitButtonQriginalPosY = 0
BattleMenuQuitButtonSpecialPosX  = 0

BattleMenuDescription = nil

BattleMenuBackButton = nil
BattleMenuQuitButton = nil
BattleMenuResurrectionButton = nil

ResurrectionCounter = 0

--菜单初始化   
function BattleMenuInitialization()
	BattleMenuHuimuNameContainer = BattleMenuFrame_HuimuName
	BattleMenuBattleNameContainer = BattleMenuFrame_GuanqiaName
	BattleMenuBattleProgressContainer = BattleMenuFrame_BattleProgress
	BattleMenuGetSilverCoinAmountContainer = BattleMenuFrame_SilverAmount
	BattleMenuGetFoodAmountContainer = BattleMenuFrame_FoodAmount

	
	BattleMenuGetCardGridTable = {}
	BattleMenuGetCardMaxNum = 5
	
	BattleMenuGetItemGridTable[0] = {}
	BattleMenuGetItemGridTable[0].Frame = BattleMenuFrame_GetItemGrid_1
	BattleMenuGetItemGridTable[0].Item = BattleMenuFrame_GetItemGrid_1_Item
	BattleMenuGetItemGridTable[1] = {}
	BattleMenuGetItemGridTable[1].Frame = BattleMenuFrame_GetItemGrid_2
	BattleMenuGetItemGridTable[1].Item = BattleMenuFrame_GetItemGrid_2_Item
	BattleMenuGetItemGridTable[2] = {}
	BattleMenuGetItemGridTable[2].Frame = BattleMenuFrame_GetItemGrid_3
	BattleMenuGetItemGridTable[2].Item = BattleMenuFrame_GetItemGrid_3_Item
	BattleMenuGetItemGridTable[3] = {}
	BattleMenuGetItemGridTable[3].Frame = BattleMenuFrame_GetItemGrid_4
	BattleMenuGetItemGridTable[3].Item = BattleMenuFrame_GetItemGrid_4_Item
	BattleMenuGetItemGridTable[4] = {}
	BattleMenuGetItemGridTable[4].Frame = BattleMenuFrame_GetItemGrid_5
	BattleMenuGetItemGridTable[4].Item = BattleMenuFrame_GetItemGrid_5_Item
	BattleMenuGetItemGridTable[5] = {}
	BattleMenuGetItemGridTable[5].Frame = BattleMenuFrame_GetItemGrid_6
	BattleMenuGetItemGridTable[5].Item = BattleMenuFrame_GetItemGrid_6_Item
	BattleMenuGetItemGridTable[6] = {}
	BattleMenuGetItemGridTable[6].Frame = BattleMenuFrame_GetItemGrid_7
	BattleMenuGetItemGridTable[6].Item = BattleMenuFrame_GetItemGrid_7_Item
	BattleMenuGetItemGridTable[7] = {}
	BattleMenuGetItemGridTable[7].Frame = BattleMenuFrame_GetItemGrid_8
	BattleMenuGetItemGridTable[7].Item = BattleMenuFrame_GetItemGrid_8_Item
	BattleMenuGetItemGridTable[8] = {}
	BattleMenuGetItemGridTable[8].Frame = BattleMenuFrame_GetItemGrid_9
	BattleMenuGetItemGridTable[8].Item = BattleMenuFrame_GetItemGrid_9_Item
	BattleMenuGetItemGridTable[9] = {}
	BattleMenuGetItemGridTable[9].Frame = BattleMenuFrame_GetItemGrid_10
	BattleMenuGetItemGridTable[9].Item = BattleMenuFrame_GetItemGrid_10_Item
	BattleMenuGetItemGridTable[10] = {}
	BattleMenuGetItemGridTable[10].Frame = BattleMenuFrame_GetItemGrid_11
	BattleMenuGetItemGridTable[10].Item = BattleMenuFrame_GetItemGrid_11_Item
	BattleMenuGetItemGridTable[11] = {}
	BattleMenuGetItemGridTable[11].Frame = BattleMenuFrame_GetItemGrid_12
	BattleMenuGetItemGridTable[11].Item = BattleMenuFrame_GetItemGrid_12_Item
	
	BattleMenuGetCardGridTable[0] = {}
	BattleMenuGetCardGridTable[0].Frame 		= BattleMenuFrame_GetCardGrid_1
	BattleMenuGetCardGridTable[0].Card 			= BattleMenuFrame_GetCardGrid_1_Card
	BattleMenuGetCardGridTable[0].Element 		= BattleMenuFrame_GetCardGrid_1_Element
	BattleMenuGetCardGridTable[0].Bg 			= BattleMenuFrame_GetCardGrid_1_Bg
	BattleMenuGetCardGridTable[0].Mask 			= BattleMenuFrame_GetCardGrid_1_Frame
	BattleMenuGetCardGridTable[0].Stars 		= AddStarIndicator(BattleMenuFrame_GetCardGrid_1, 0, 5, 105, 105, 1)
	
	BattleMenuGetCardGridTable[1] = {}
	BattleMenuGetCardGridTable[1].Frame 		= BattleMenuFrame_GetCardGrid_2
	BattleMenuGetCardGridTable[1].Card 			= BattleMenuFrame_GetCardGrid_2_Card
	BattleMenuGetCardGridTable[1].Element 		= BattleMenuFrame_GetCardGrid_2_Element
	BattleMenuGetCardGridTable[1].Bg 			= BattleMenuFrame_GetCardGrid_2_Bg
	BattleMenuGetCardGridTable[1].Mask 			= BattleMenuFrame_GetCardGrid_2_Frame
	BattleMenuGetCardGridTable[1].Stars 		= AddStarIndicator(BattleMenuFrame_GetCardGrid_2, 0, 5, 105, 105, 1)
	
	BattleMenuGetCardGridTable[2] = {}
	BattleMenuGetCardGridTable[2].Frame 		= BattleMenuFrame_GetCardGrid_3
	BattleMenuGetCardGridTable[2].Card 			= BattleMenuFrame_GetCardGrid_3_Card
	BattleMenuGetCardGridTable[2].Element 		= BattleMenuFrame_GetCardGrid_3_Element
	BattleMenuGetCardGridTable[2].Bg 			= BattleMenuFrame_GetCardGrid_3_Bg
	BattleMenuGetCardGridTable[2].Mask 			= BattleMenuFrame_GetCardGrid_3_Frame
	BattleMenuGetCardGridTable[2].Stars 		= AddStarIndicator(BattleMenuFrame_GetCardGrid_3, 0, 5, 105, 105, 1)
	
	BattleMenuGetCardGridTable[3] = {}
	BattleMenuGetCardGridTable[3].Frame 		= BattleMenuFrame_GetCardGrid_4
	BattleMenuGetCardGridTable[3].Card 			= BattleMenuFrame_GetCardGrid_4_Card
	BattleMenuGetCardGridTable[3].Element 		= BattleMenuFrame_GetCardGrid_4_Element
	BattleMenuGetCardGridTable[3].Bg 			= BattleMenuFrame_GetCardGrid_4_Bg
	BattleMenuGetCardGridTable[3].Mask 			= BattleMenuFrame_GetCardGrid_4_Frame
	BattleMenuGetCardGridTable[3].Stars 		= AddStarIndicator(BattleMenuFrame_GetCardGrid_4, 0, 5, 105, 105, 1)
	
	BattleMenuGetCardGridTable[4] = {}
	BattleMenuGetCardGridTable[4].Frame 		= BattleMenuFrame_GetCardGrid_5
	BattleMenuGetCardGridTable[4].Card 			= BattleMenuFrame_GetCardGrid_5_Card
	BattleMenuGetCardGridTable[4].Element 		= BattleMenuFrame_GetCardGrid_5_Element
	BattleMenuGetCardGridTable[4].Bg 			= BattleMenuFrame_GetCardGrid_5_Bg
	BattleMenuGetCardGridTable[4].Mask 			= BattleMenuFrame_GetCardGrid_5_Frame
	BattleMenuGetCardGridTable[4].Stars 		= AddStarIndicator(BattleMenuFrame_GetCardGrid_5, 0, 5, 105, 105, 1)
	
	BattleMenuDescription 			= BattleMenuFrame_Desc

	BattleMenuBackButton 			= BattleMenuFrame_BackButton
	BattleMenuQuitButton 			= BattleMenuFrame_QuitButton
	BattleMenuResurrectionButton 	= BattleMenuFrame_ResurrectionButton
	
	BattleMenuQuitButtonOriginalPosX 	= BattleMenuQuitButton:getX()
	BattleMenuQuitButtonOriginalPosY 	= BattleMenuQuitButton:getY()
	BattleMenuQuitButtonSpecialPosX		= int((BattleMenuFrame:getWidth() - BattleMenuQuitButton:getWidth()) / 2)
	
	HideBattleMenu()
end


function GetResurrectionCount()
	--XCLOG("ok in GetResurrectionCount .. ResurrectionCounter:" .. tostring(ResurrectionCounter))
	return ResurrectionCounter
end

function AddResurrectionCount()
	--XCLOG("ok in AddResurrectionCount .. before ResurrectionCounter:" .. tostring(ResurrectionCounter))
	ResurrectionCounter = ResurrectionCounter + 1
	--XCLOG("ok in AddResurrectionCount .. after ResurrectionCounter:" .. tostring(ResurrectionCounter))
end

function SetResurrectionCount(v)
	ResurrectionCounter = v
end

function ResetResurrectionCount()
	ResurrectionCounter = 0
end

function OnPressBattleTopPanelMenu(self)
	if IsInTutorial() == true then
		--XCLOG("OK IN OnPressBattleTopPanelMenu RETURN 1")
		return
	end	
	
	if CurrentBattleStaticInfoTable ~= nil then
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeHeros or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
			--XCLOG("OK IN OnPressBattleTopPanelMenu RETURN 2")
			return
		end
		
	end
	
	PlaySoundEffect(BattleActionSoundID, false)
	--XCLOG("OK IN OnPressBattleTopPanelMenu RETURN")
	--ShowBattleMenu(kBattleMenuPause)
	ShowExitBattleMenu()
end

function ShowExitBattleMenu()
	if AutomaticControlIsEnabled == true then
		OnPressAutoAttackSwitch()
	end
	BattleMenuFrame_Bg:setHide(false)
	ToggleDynamicCmdBtnIndicatorOFF()
	ShowMessage(MainFrame, "hint", nil, GetMultiLang("ml_BattleMainFrame&&ExitBattle"), nil, nil, OnPressBattleMenuQuitButton, nil)
end

function ShowBattleMenu(MenuType)
	if AutomaticControlIsEnabled == true then
		OnPressAutoAttackSwitch()
	end
	PrepareBattleMenu(MenuType)
	BattleMenuFrame:setHide(false)
	ToggleDynamicCmdBtnIndicatorOFF()
end

function HideBattleMenu()
	BattleMenuFrame:setHide(true)
	ToggleDynamicCmdBtnIndicatorON()
end

function PrepareBattleMenu(MenuType)
	--XCLOG("ok in PrepareBattleMenu .. MenuType:" .. MenuType)
	if MenuType == kBattleMenuGameOver then
		BattleMenuBackButton:setHide(true)
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeNormal or CurrentBattleStaticInfoTable.type == kGuanqiaTypeBoss then 
			-- BattleMenuResurrectionButton:setHide(false)
			-- BattleMenuQuitButton:setPosition(BattleMenuQuitButtonOriginalPosX, BattleMenuQuitButtonOriginalPosY)
			BattleMenuResurrectionButton:setHide(true)
			BattleMenuQuitButton:setPosition(BattleMenuQuitButtonSpecialPosX, BattleMenuQuitButtonOriginalPosY)
		else
			BattleMenuResurrectionButton:setHide(true)
			BattleMenuQuitButton:setPosition(BattleMenuQuitButtonSpecialPosX, BattleMenuQuitButtonOriginalPosY)
		end
		BattleMenuFrame_battleFailed1:setHide(false)
    	BattleMenuFrame_battleFailed2:setHide(false)
    	BattleMenuFrame_battleFailed3:setHide(false)
	else
		BattleMenuBackButton:setHide(false)
		BattleMenuResurrectionButton:setHide(true)
		BattleMenuQuitButton:setPosition(BattleMenuQuitButtonOriginalPosX, BattleMenuQuitButtonOriginalPosY)
	end

	BattleMenuFrame_DmgLabel:setHide(true)
    BattleMenuFrame_DmgAmount:setHide(true)
    BattleMenuFrame_TotalDmgLabel:setHide(true)
    BattleMenuFrame_TotalDmgAmount:setHide(true)

    BattleMenuFrame_SilverImage:setHide(true)
	BattleMenuFrame_SilverLabel:setHide(true)
	BattleMenuFrame_SilverAmount:setHide(true)
	BattleMenuFrame_FoodImage:setHide(true)
	BattleMenuFrame_FoodLabel:setHide(true)
	BattleMenuFrame_FoodAmount:setHide(true)
	
	BattleMenuHuimuNameContainer:setText(BattleLevelName2)
	BattleMenuBattleNameContainer:setText(BattleLevelName)
	-- BattleMenuBattleProgressContainer:setText("战斗进程 " .. tostring(BattleCurrentIndex+1) .. "/" .. tostring(BattleTotalNum))
	BattleMenuBattleProgressContainer:setText(GetMultiLang("ml_BattleMainFrame&&BattleProgress") .. tostring(BattleCurrentIndex+1) .. "/" .. tostring(BattleTotalNum))
	-- BattleMenuGetSilverCoinAmountContainer:setText(tostring(BattleResourceTable.Coin - TPResourceEncryptNum * 1000000))
	-- BattleMenuGetFoodAmountContainer:setText(tostring(BattleResourceTable.Food - TPResourceEncryptNum * 1000000))
	BattleMenuGetSilverCoinAmountContainer:setText(tostring(BattleResourceTable.Coin))
	BattleMenuGetFoodAmountContainer:setText(tostring(BattleResourceTable.Food))
	
	local fileName = ""
	local bro_id = nil
	local broInfoStr = ""
	local broInfo = nil
	local broImgFilePath = ""
	for i = 0, 11 do
		bro_id = BattleResourceTable.Item[i+1]
		if bro_id ~= nil then
			--XCLOG("OK IN PrepareBattleMenu ... bro_id:" .. bro_id)
			broInfoStr 	= DataCenterGetUserArchiveObjectString("item_base&&" .. bro_id)
			broInfo 	= json4lua_decode(broInfoStr)
			if broInfo ~= nil then
				broImgFilePath = ITEM_TYPE_TO_RES_PATH[broInfo.type]
				if broImgFilePath ~= nil then
					fileName = broImgFilePath .. broInfo.icon
					-- --XCLOG("OK IN iconfileiconfileiconfile 1" .. tostring(fileName))
					thisGroup:RetainDynamicImage(fileName)
					BattleMenuGetItemGridTable[i].Item:setDynamicImage(fileName)
				end
			end
			BattleMenuGetItemGridTable[i].Frame:setHide(false)
			BattleMenuGetItemGridTable[i].Item:setHide(false)
		else
			BattleMenuGetItemGridTable[i].Frame:setHide(true)
			BattleMenuGetItemGridTable[i].Item:setHide(true)
		end
	end
	--XCLOG("OK IN PrepareBattleMenu setup role ")
	local broInfo	= nil
	local resID 	= ""
	local element 	= 0
	for i = 0, 4 do
		bro_id = BattleResourceTable.Card[i+1]
		if bro_id ~= nil then
			--XCLOG("OK IN PrepareBattleMenu ... bro_id:" .. bro_id.CardID)
			broInfoStr 	= DataCenterGetUserArchiveObjectString("card_base&&" .. bro_id.CardID)
			broInfo		= json4lua_decode(broInfoStr)
			resID		= broInfo.resID
			element		= broInfo.elementAttr
			if resID ~= nil and element ~= nil then
				broImgFilePath = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/3.png"
				thisGroup:RetainDynamicImage(broImgFilePath)
				BattleMenuGetCardGridTable[i].Card:setDynamicImage(broImgFilePath)
				BattleMenuGetCardGridTable[i].Element:setImage(BattleElementImageFile[element])
			end
			BattleMenuGetCardGridTable[i].Frame:setHide(false)
			BattleMenuGetCardGridTable[i].Card:setHide(false)
			BattleMenuGetCardGridTable[i].Element:setHide(false)
			BattleMenuGetCardGridTable[i].Bg:setHide(false)
			BattleMenuGetCardGridTable[i].Mask:setHide(false)
			
			local bgfile = BgImageUrlStartPart .. CardTalentToColorStr(broInfo.talent) .. BgImageUrlEndPart
			BattleMenuGetCardGridTable[i].Bg:setImage(bgfile)
			
			local maskfile = MaskImageUrlStartPart .. CardTalentToColorStr(broInfo.talent) .. MaskImageUrlEndPart
			BattleMenuGetCardGridTable[i].Mask:setImage(maskfile)
			
			--XCLOG("OK IN OK IN PrepareBattleMenu bro_id.CardID:" .. bro_id.CardID .. " broInfo.starLevel:" .. broInfo.starLevel .. " broInfo.maxStarLevel:" .. broInfo.maxStarLevel)
			RearrangeStarIndicator(BattleMenuGetCardGridTable[i].Stars, broInfo.starLevel, broInfo.maxStarLevel, 105, 105, 1)
		else
			BattleMenuGetCardGridTable[i].Frame:setHide(true)
			BattleMenuGetCardGridTable[i].Card:setHide(true)
			BattleMenuGetCardGridTable[i].Element:setHide(true)
			BattleMenuGetCardGridTable[i].Bg:setHide(true)
			BattleMenuGetCardGridTable[i].Mask:setHide(true)
			RearrangeStarIndicator(BattleMenuGetCardGridTable[i].Stars, 0, 0, 105, 105, 1)
		end
	end
end

function OnPressBattleMenuQuitButton()
	--XCLOG("OK IN OnPressBattleMenuQuitButton ...")
	AbortAutoQuit()
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAlliance then
		AllianceBattleOnPressBattleMenuQuitButtonHandler()
	elseif CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattle then
		ShowMessage(MainFrame, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleQuitBattle"), nil, nil, nil, nil, false)
	
	else
	    local RoundRes = WinOrLose()
	    if RoundRes == kRoundStateLose then
	        --XCLOG("OK IN OnPressBattleMenuQuitButton ...1")
	        InitUpFightMsg()
	    else
	    	--XCLOG("OK IN OnPressBattleMenuQuitButton ...2")
	        ShowCheckEndMsg()
	    end
	end
end

function ShowHelpMsg()
	--XCLOG("ok in ShowHelpMsg ... ")
    local params = {}
    local btnCount = 2
    params[1] = {}
    params[1].label = GetMultiLang("ml_BattleMainFrame&&HeroSwallow")  -- "武侠吞噬"
    params[1].func = GoSwallowHeroWindow


    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )
	if level >= tmpInfo.value then
		params[2] = {}
		params[2].label = GetMultiLang("ml_BattleMainFrame&&EquipStrenthen") --"强化装备"
		params[2].func = GoEquipmentWindow
		
	    params[3] = {}
	    params[3].label = GetMultiLang("ml_BattleMainFrame&&HeroSummon") --"武侠召唤"
		params[3].func = GoCallHeroWindow
		
		btnCount = 3
	else
	    params[2] = {}
	    params[2].label = GetMultiLang("ml_BattleMainFrame&&HeroSummon") --"武侠召唤"
		params[2].func = GoCallHeroWindow
	
	end
	
	local titleObj = {}
	titleObj.url = "png/ui/windows/EndBattleWindow/up_fight_title.png"
	titleObj.w = 291
	titleObj.h = 53
    -- ShowMultiChooseMessage(BattleMenuFrame, "少侠不要气馁，稍作休息再战江湖！", btnCount, params, titleObj, true, OnPressBattleMenuQuitButton2)
    ShowMultiChooseMessage(BattleMenuFrame, GetMultiLang("ml_BattleMainFrame&&CftPrompt"), btnCount, params, titleObj, true, OnPressBattleMenuQuitButton2)
end

function ShowCheckEndMsg()
	--XCLOG("ok in ShowCheckEndMsg ... ")
	OnPressBattleMenuQuitButton2()
--    ShowMessage(BattleMenuFrame, "tip2", totalCost, "确认要退出战斗吗？", nil, nil, OnPressBattleMenuQuitButton2)
end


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
    -- showAwaitingPrompt(GetMultiLang("ml_BattleMainFrame&&GatheringPlayerInfoPrompt"))

    
    -- UpFightShowBtnMode = {}
    -- local bos = ByteArrayOutputStream()
    -- bos:writeInt(1)
    -- bos:writeUTF8("BattleMainFrame")
    -- local bis = OutputStreamToInputStream(bos)
    -- sendEvent( EVENT_UP_FIGHT_ON_LOSE_BATTLE, bis, UpFightSendWindows[1], true)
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

    if (#UpFightMsgIds >= 4) then
        for i=1, 4 do
            ShowImproveFightView(UpFightMsgIds[i].type, UpFightMsgIds[i].data, true)
        end
        hideAwaitingPrompt()
    else
        local newType = tmpType + 1
        if (UpFightSendWindows[newType] ~= nil) then
    
            local bos = ByteArrayOutputStream()
            bos:writeInt( newType )
            bos:writeUTF8("BattleMainFrame")
            local bis = OutputStreamToInputStream(bos)
            sendEvent( EVENT_UP_FIGHT_ON_LOSE_BATTLE, bis, UpFightSendWindows[newType], true)
        else
            table.insert(UpFightMsgIds, GetUpFightMsgMembers(newType))
            ShowUpFightMsg(nil, newType)
        end

    end


end

function UpFightBtnClick(is)
    local len = is:readInt()
    if (len == 1) then
        TargetWindowName = is:readUTF8()
    else
        TargetWindowName = nil
    end
    OnPressBattleMenuQuitButton2()
end


ChangeUpFightTypeData = {}
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_HERO] = IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE
ChangeUpFightTypeData[UP_FIGHT_ADD_EQUIP] = IMPROVE_FIGHT_TIP_ADD_EQUIPMENT
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_EQUIP] = IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT
ChangeUpFightTypeData[UP_FIGHT_ADD_EQUIP2] = IMPROVE_FIGHT_TIP_ADD_TRUMP
ChangeUpFightTypeData[UP_FIGHT_UPGRADE_SKILL] = IMPROVE_FIGHT_TIP_SKILL_UPGRADE
ChangeUpFightTypeData[UP_FIGHT_ADD_MAGIC] = IMPROVE_FIGHT_TIP_ADD_MAGIC
ChangeUpFightTypeData[UP_FIGHT_ADD_GEM] = IMPROVE_FIGHT_TIP_ADD_GEM
ChangeUpFightTypeData[UP_FIGHT_CALL_HERO] = IMPROVE_FIGHT_TIP_CALL_HERO
ChangeUpFightTypeData[UP_FIGHT_SWALLOW] = IMPROVE_FIGHT_TIP_SWALLOW_HERO
ChangeUpFightTypeData[UP_FIGHT_TRAINING] = IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING
ChangeUpFightTypeData[UP_FIGHT_BRAKTHROUGH] = IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH

function GetUpFightMsgMembers(type, params)

    if (params == nil) then
        params = {}
    end

    params.openWindow = "BattleMainFrame"

    local tmpTable = {}
    tmpTable.type = ChangeUpFightTypeData[type]
    tmpTable.data = params

    return tmpTable

end





HelpMsgParams = nil
function GetHelpMsgDataByIds(idArr)

    if (HelpMsgParams == nil) then
        HelpMsgParams = GetHelpMsgParams()
    end

    local tmpTable = {}
    for i=1, 2 do
        if (idArr[i] ~= nil) then
            table.insert( tmpTable, HelpMsgParams[idArr[i]] )
        end
    end

    return tmpTable
end

function GetHelpMsgParams()

    local params = {}

    params[UP_FIGHT_UPGRADE_HERO] = {}
    params[UP_FIGHT_UPGRADE_HERO].label = GetMultiLang("ml_BattleMainFrame&&HeroStageUp") -- "升星进阶"
    params[UP_FIGHT_UPGRADE_HERO].func = GoUpgradeHeroWindow

    params[UP_FIGHT_ADD_EQUIP] = {}
    params[UP_FIGHT_ADD_EQUIP].label = GetMultiLang("ml_BattleMainFrame&&Equipment") --"穿戴装备"
    params[UP_FIGHT_ADD_EQUIP].func = GoEquipmentWindowAdd

    params[UP_FIGHT_UPGRADE_EQUIP] = {}
    params[UP_FIGHT_UPGRADE_EQUIP].label = GetMultiLang("ml_BattleMainFrame&&EquipStageUp") --"升阶装备"
    params[UP_FIGHT_UPGRADE_EQUIP].func = GoEquipmentWindowUp

    params[UP_FIGHT_ADD_EQUIP2] = {}
    params[UP_FIGHT_ADD_EQUIP2].label = GetMultiLang("ml_BattleMainFrame&&EquipTreasure") --"穿戴宝物"
    params[UP_FIGHT_ADD_EQUIP2].func = GoTrumpWindow

    params[UP_FIGHT_UPGRADE_SKILL] = {}
    params[UP_FIGHT_UPGRADE_SKILL].label = GetMultiLang("ml_BattleMainFrame&&SkillLevelUp") --"技能升级"
    params[UP_FIGHT_UPGRADE_SKILL].func = GoSkillUpgradeWindow

    params[UP_FIGHT_ADD_MAGIC] = {}
    params[UP_FIGHT_ADD_MAGIC].label = GetMultiLang("ml_BattleMainFrame&&EquipAddition") --"装备附灵"
    params[UP_FIGHT_ADD_MAGIC].func = GoEquipmentWindowMagic

    params[UP_FIGHT_ADD_GEM] = {}
    params[UP_FIGHT_ADD_GEM].label = GetMultiLang("ml_BattleMainFrame&&EmbedGem") --"镶嵌宝石"
    params[UP_FIGHT_ADD_GEM].func = GoEquipmentWindowGem

    params[UP_FIGHT_CALL_HERO] = {}
    params[UP_FIGHT_CALL_HERO].label = GetMultiLang("ml_BattleMainFrame&&HeroSummon") --"武侠召唤"
    params[UP_FIGHT_CALL_HERO].func = GoCallHeroWindow

    params[UP_FIGHT_CALL_HERO] = {}
    params[UP_FIGHT_CALL_HERO].label = GetMultiLang("ml_BattleMainFrame&&HeroSwallow") --"武侠吞噬"
    params[UP_FIGHT_CALL_HERO].func = GoSwallowHeroWindow

    return params
end

function GoEquipmentWindowGem()
    sendEvent( EVENT_JUMP_TO_EQUIP_GEM, nil, "EquipmentWindow", true)

    TargetWindowName = "EquipmentWindow"
    OnPressBattleMenuQuitButton2()
end

function GoEquipmentWindowMagic()
    sendEvent( EVENT_JUMP_TO_EQUIP_MAGIC, nil, "EquipmentWindow", true)

    TargetWindowName = "EquipmentWindow"
    OnPressBattleMenuQuitButton2()
end

function GoSkillUpgradeWindow()
    TargetWindowName = "UpgradeSkillWindow"
    OnPressBattleMenuQuitButton2()
end

function GoTrumpWindow()
    TargetWindowName = "TrumpWindow"
    OnPressBattleMenuQuitButton2()
end

function GoEquipmentWindowUp()
    sendEvent( EVENT_SHOW_UPGRADE_EQUIP, nil, "EquipmentWindow", true)

    TargetWindowName = "EquipmentWindow"
    OnPressBattleMenuQuitButton2()
end

function GoEquipmentWindowAdd()
    sendEvent( EVENT_ADD_EMPTY_EQUIP, nil, "EquipmentWindow", true)

    TargetWindowName = "EquipmentWindow"
    OnPressBattleMenuQuitButton2()
end

function GoUpgradeHeroWindow()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "UpgradeHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    TargetWindowName = "AllHerosWindow"
    OnPressBattleMenuQuitButton2()
end

function GoSwallowHeroWindow()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

	TargetWindowName = "AllHerosWindow"
	OnPressBattleMenuQuitButton2()
end

function GoCallHeroWindow()
	TargetWindowName = "CallHeroWindow"
	OnPressBattleMenuQuitButton2()
end



function OnPressBattleMenuQuitButton2(self)
    --XCLOG("OnPressBattleMenuQuitButton2")
	StopBackgroundMusic()
	GlobalQuitBattleFlag = true
	if InProgressActionCount > 0 then
		-- showAwaitingPrompt("请稍后")
		showAwaitingPrompt(GetMultiLang("ml_BattleMainFrame&&AwaitingPrompt"))
	end
end

function QuitBattleWhenLogout()
    --XCLOG("ok in QuitBattleWhenLogout ...")
    LogoutFlag = true
	StopBackgroundMusic()
	GlobalQuitBattleFlag = true
	if InProgressActionCount > 0 then
		-- showAwaitingPrompt("请稍后")
		showAwaitingPrompt(GetMultiLang("ml_BattleMainFrame&&AwaitingPrompt"))
	end
end

function OnPressBattleMenuBackButton(self)
	BackToBattle()
end

function OnPressBattleMenuResurrectionButton(self)
	--XCLOG("OK IN OnPressBattleMenuResurrectionButton...")
	local PlayerInfoStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	local PlayerInfo = json4lua_decode(PlayerInfoStr)
	if PlayerInfo.coin >= 10 then
		ConsumeCoin(10)
		AddResurrectionCount()
		OurTeamResurrection()
		HideBattleMenu()
	else
		-- ShowMessage(BattleMenuFrame, "mb", nil, "您的元宝不足。", nil, nil, nil, nil, false)
		ShowMessage(BattleMenuFrame, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), nil, nil, nil, nil, false)
	end
	AbortAutoQuit()
end

function OurTeamResurrection()
	--XCLOG("OK IN OurTeamResurrection...")
	
	GameIsOver = false
	local obj = nil
	local cmdslotID = nil
	DeleteAllRegularBuff()
	for Pos = 0, 5 do
		obj = OurTeam[Pos]
		if obj ~= nil then
			--XCLOG("OK IN OurTeamResurrection... pos:" .. Pos)
			obj.BaseView:setHide(false)
			obj.MagicSuiteFXBaseView:setAlpha(255)
			obj.BeingShown = true
			cmdslotID = PosToCmdIndex(Pos)
			SetCmdBtnHP(cmdslotID, obj.MaxHP, obj.MaxHP)
			if obj.IsBeast == true then
				SetCmdBtnBP(cmdslotID, 0, obj.MaxBP)
			else
				SetCmdBtnBP(cmdslotID, obj.MaxBP, obj.MaxBP)
			end
		end
	end
	StartRoundCircle()
end



function QuitBattle()
	--XCLOG("OK IN QuitBattle ...")
	StopRoundCircle()
	hideAwaitingPrompt()
	
	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		HandOverToEndBattleWindow(false)
	else
		SendQuitBattleRequest()
	end
end

function SendQuitBattleRequest()
	--XCLOG("OK IN SendQuitBattleRequest ...")
	if LogoutFlag == true then
		local bos = ByteArrayOutputStream()
		bos:writeInt(0)
		bos:writeInt(0)
		bos:writeUTF8("gamelogout")
		local bis = OutputStreamToInputStream(bos)
		OnQuitBattleRequestCallback(0, bis)
	else
		local backEndCmd = "Battle.endMissionBattle"
		if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN then
			backEndCmd = "Battle.endLunjianBattle"
		end

		local sendUseItem = GetUseItemData(BattleConsumeTable.Item, BattleConsumeTable.ItemNum)
		local ConsumeTableJsonStr = json4lua_encode(sendUseItem)
		--XCLOG("OK IN SendQuitBattleRequest ... ConsumeTableJsonStr:" .. ConsumeTableJsonStr .. " backEndCmd:" .. backEndCmd)
		local resurTimes = GetResurrectionCount()
		local requestJsonStr =  "[\"" .. backEndCmd .. "\",[" .. BattleID .. ", 0, " .. ConsumeTableJsonStr .. ", []," .. tostring(resurTimes) .. ", []]]"
		sendBackEndRequest(thisGroup, requestJsonStr, "OnQuitBattleRequestCallback", 0, true, false)
	end
end

function GetUseItemData(useItemArr, len)
    if (len == 0) then
        return nil
    end

    local data = {}
    for i=1, len do
        data[tostring( useItemArr[i]["ID"] )] = useItemArr[i]["Num"]
    end
    return data
end


function OnQuitBattleRequestCallback(event, is)
	--XCLOG("OK IN OnQuitBattleRequestCallback")
	local ec, ud, str
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnQuitBattleRequestCallback ... UD:" .. ud .. " STR:" .. str .. " ec:" .. ec)
	end
	
	if (ec == 0) then
		--XCLOG("OK IN OnQuitBattleRequestCallback")
		if str == "gamelogout" then
			ShowWait(DoRealJobDeleteBFActionLayerAllContentAndBroadCastLogoutEvent, MainFrame)
		else		
			ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
		
			local tmpFlag 	= false
			local tmpTable 	= json4lua_decode(str)
			if tmpTable.help_friends ~= nil then
				for key, value in pairs(tmpTable.help_friends) do
					tmpFlag = true
					break
				end
			end
			if tmpFlag == true then
				local writeJson = json4lua_encode( tmpTable.help_friends )
				DataCenterUpdateUserArchiveObject("UserArchive&&help_friends", writeJson)
				sendEvent(EVENT_REFRESH_HELPER_INFO, nil, "SelectPartnerWindow")
			end
		
			if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN and tmpTable.lunjian ~= nil then
				local encoded_data = json4lua_encode(tmpTable.lunjian)
				--XCLOG("OK IN OnQuitBattleRequestCallback ... IN HUASHANLUNJIAN SET DATACENTER KEY:UserArchive&&lunjian_mission VALUE:[" .. tostring(encoded_data) .. "]")
				DataCenterUpdateUserArchiveObject("UserArchive&&lunjian_mission", encoded_data)
			end
		 
			local openWindowName = ""
			if (TargetWindowName ~= nil) then
				openWindowName = TargetWindowName
				TargetWindowName = nil
			elseif IsStraightIntoBattle == true then
				openWindowName = "HomeWindow"
			else
				if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN then
					openWindowName = "HuaShanLunJianBattleWindow"
				else
					openWindowName = "SelectBattleWindow"
				end
			end
			--XCLOG("OnQuitBattleRequestCallback  openWindowName : " .. tostring(openWindowName))

			local bos = ByteArrayOutputStream()
			bos:writeUTF8("UIMainView")
			bos:writeBool(false)
			bos:writeBool(true)
			bos:writeUTF8(openWindowName)
			local bis = OutputStreamToInputStream(bos)
			sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
			thisGroup:setHide(true)

			BattleIsON = false
			HideBattleMenu()
			ShowPlatformToolsBar()
			PlayUIBGMusic("SelectBattle")
		end
    elseif ec == -2 then
    	-- ShowMessage(BattleMenuFrame, "mb", nil,  "网络连接超时，请检查网络连接后重试。", nil, nil, SendQuitBattleRequest, nil, false)
    	ShowMessage(BattleMenuFrame, "mb", nil,  GetMultiLang("ml_BattleMainFrame&&NetworkTimeoutPrompt"), nil, nil, SendQuitBattleRequest, nil, false)
    else
		-- ShowMessage(BattleMenuFrame, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, SendQuitBattleRequest, nil, false)
		ShowMessage(BattleMenuFrame, "mb", nil, GetMultiLang("ml_BattleMainFrame&&NetworkConnectionErrorPrompt"), nil, nil, SendQuitBattleRequest, nil, false)
	end
end

function BackToBattle()
	HideBattleMenu()
end

function DoRealJobDeleteBFActionLayerAllContent()
	DeleteBFActionLayerAllContent()
end

function DoRealJobDeleteBFActionLayerAllContentAndBroadCastLogoutEvent()
	--XCLOG("ok in DoRealJobDeleteBFActionLayerAllContentAndBroadCastLogoutEvent ...")
	DeleteBFActionLayerAllContent()
	LogoutFlag = false
	thisGroup:setHide(true)
	BattleIsON = false
	BroadCastGameLogoutEvent(0)
end

-- *************************************************************************************************************
-- Item Menu Functions ---
-- *************************************************************************************************************


kItemTypeEquip		= 1
kItemTypePotion		= 2
kItemTypeMaterial	= 3
kItemTypeGift		= 4
kItemTypeGem		= 5

ItemTypeToResPath = {}
ItemTypeToResPath[kItemTypeEquip] 		= "png/item/equip/"
ItemTypeToResPath[kItemTypePotion] 		= "png/item/potion/"
ItemTypeToResPath[kItemTypeMaterial] 	= "png/item/material/"
ItemTypeToResPath[kItemTypeGift] 		= "png/item/gift/"
ItemTypeToResPath[kItemTypeGem] 		= "png/item/gem/"

ItemPanelCtrlTable = {}
ItemPanelAttrTable = nil
ItemPanelCapacity = 6

ItemCureRoleSelectButton = {}
ItemCureRoleSelectMask = {}

ItemPanelDisableMask = nil

--6种血药初始化
--获得xml中的控件
function ItemUseInitialization()
	ItemCureRoleSelectButton[0] = CureFrame_0
	ItemCureRoleSelectButton[1] = CureFrame_1
	ItemCureRoleSelectButton[2] = CureFrame_2
	ItemCureRoleSelectButton[3] = CureFrame_3
	ItemCureRoleSelectButton[4] = CureFrame_4
	ItemCureRoleSelectButton[5] = CureFrame_5
	
	ItemCureRoleSelectMask[0] = CureFrame_CureDiableMask1
	ItemCureRoleSelectMask[1] = CureFrame_CureDiableMask2
	ItemCureRoleSelectMask[2] = CureFrame_CureDiableMask3
	ItemCureRoleSelectMask[3] = CureFrame_CureDiableMask4
	ItemCureRoleSelectMask[4] = CureFrame_CureDiableMask5
	ItemCureRoleSelectMask[5] = CureFrame_CureDiableMask6

	ItemPanelCtrlTable[0] = {}
	ItemPanelCtrlTable[0].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg1
	ItemPanelCtrlTable[0].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_1
	ItemPanelCtrlTable[0].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_1_Item
	ItemPanelCtrlTable[0].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_1_Num
	ItemPanelCtrlTable[0].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_1_Name
	ItemPanelCtrlTable[0].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_1_0
	
	ItemPanelCtrlTable[1] = {}
	ItemPanelCtrlTable[1].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg2
	ItemPanelCtrlTable[1].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_2
	ItemPanelCtrlTable[1].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_2_Item
	ItemPanelCtrlTable[1].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_2_Num
	ItemPanelCtrlTable[1].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_2_Name
	ItemPanelCtrlTable[1].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_2_1
	
	ItemPanelCtrlTable[2] = {}
	ItemPanelCtrlTable[2].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg3
	ItemPanelCtrlTable[2].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_3
	ItemPanelCtrlTable[2].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_3_Item
	ItemPanelCtrlTable[2].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_3_Num
	ItemPanelCtrlTable[2].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_3_Name
	ItemPanelCtrlTable[2].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_3_2
	
	ItemPanelCtrlTable[3] = {}
	ItemPanelCtrlTable[3].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg4
	ItemPanelCtrlTable[3].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_4
	ItemPanelCtrlTable[3].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_4_Item
	ItemPanelCtrlTable[3].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_4_Num
	ItemPanelCtrlTable[3].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_4_Name
	ItemPanelCtrlTable[3].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_4_3
	
	ItemPanelCtrlTable[4] = {}
	ItemPanelCtrlTable[4].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg5
	ItemPanelCtrlTable[4].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_5
	ItemPanelCtrlTable[4].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_5_Item
	ItemPanelCtrlTable[4].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_5_Num
	ItemPanelCtrlTable[4].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_5_Name
	ItemPanelCtrlTable[4].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_5_4
	
	ItemPanelCtrlTable[5] = {}
	ItemPanelCtrlTable[5].Bg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_Bg6
	ItemPanelCtrlTable[5].Fg 	= MainFrame_ControlPanelFrame_ItemFrame_Items_6
	ItemPanelCtrlTable[5].Item 	= MainFrame_ControlPanelFrame_ItemFrame_Items_6_Item
	ItemPanelCtrlTable[5].Num 	= MainFrame_ControlPanelFrame_ItemFrame_Items_6_Num
	ItemPanelCtrlTable[5].Name 	= MainFrame_ControlPanelFrame_ItemFrame_Items_6_Name
	ItemPanelCtrlTable[5].Btn 	= MainFrame_ControlPanelFrame_ItemFrame_Items_6_5
	
	ItemPanelDisableMask = MainFrame_ControlPanelFrame_ItemFrame_DisableMask
	
	HideCurePanel()           --嗑药界面
end

function DisableItemUse()
	if not ItemPanelCtrlTable[0].Fg:isHide() then
		ItemPanelDisableMask:setHide(false)
	end
end

function EnableItemUse()
	ItemPanelDisableMask:setHide(true)
end

function SetupItemPanel()
	--XCLOG("ok in SetupItemPanel")
	ItemPanelAttrTable = nil
	ItemPanelAttrTable = {}
	for i = 0, ItemPanelCapacity - 1 do
		ItemPanelCtrlTable[i].Bg:setHide(false)
		ItemPanelCtrlTable[i].Fg:setHide(true)
	end
	EnableItemUse()
--	local PotionJsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission&&drugs")
--	--XCLOG("OK IN SetupItemPanel  PotionJsonStr:" .. PotionJsonStr)
	local PotionJsonStr = "[2001,2002,2003,2004,2006,2008]"
	local PotionTable 	= json4lua_decode(PotionJsonStr)
	
	if PotionTable ~= nil then
		local PotionNum = #PotionTable
--		--XCLOG("OK IN SetupItemPanel .. PotionNum:" .. PotionNum)
		
		local ItemJsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
--		--XCLOG("OK IN SetupItemPanel ItemJsonStr:" .. ItemJsonStr)
		local ItemTable = json4lua_decode(ItemJsonStr)

        if ItemTable ~= nil then
            local find_flag = false
            for ic = 1, 6 do
            	find_flag = false
            	for key, value in pairs(ItemTable) do
            		if value.itemId == PotionTable[ic] then
                        ItemPanelAttrTable[ic-1] = {}
                        ItemPanelAttrTable[ic-1].SQLID 	= value.id
                        ItemPanelAttrTable[ic-1].Count 	= value.count
                        ItemPanelAttrTable[ic-1].ItemID = value.itemId
--                        --XCLOG("XXXXX111:ItemID " .. value.itemId .. "  ic-1 = " .. ic-1)
                        find_flag = true
                        break
                    end
            	end
            	if find_flag == false then
            		ItemPanelAttrTable[ic-1] = {}
                    ItemPanelAttrTable[ic-1].SQLID 	= 0
                    ItemPanelAttrTable[ic-1].Count 	= 0
                    ItemPanelAttrTable[ic-1].ItemID = PotionTable[ic]
            	end
            end
            
            local ItemPanelCount = 0
            local tmpStr = ""
            local tmpTable = nil
            local ItemID = nil
--            --XCLOG("XXXXX:PotionNum " .. PotionNum)
            for i = 1, PotionNum do
                ItemPanelCtrlTable[ItemPanelCount].Bg:setHide(true)
                ItemPanelCtrlTable[ItemPanelCount].Fg:setHide(false)
--                --XCLOG("XXXXX:ItemPanelCount:" .. ItemPanelCount) 
--                --XCLOG("XXXXX:ItemID " .. ItemPanelAttrTable[ItemPanelCount].ItemID)
                tmpStr = DataCenterGetUserArchiveObjectString("item_base&&" .. ItemPanelAttrTable[ItemPanelCount].ItemID)
--                --XCLOG("XXXXX:tmpStr " .. tmpStr)
                tmpTable = json4lua_decode(tmpStr)
                ItemPanelAttrTable[ItemPanelCount].Name 		= tmpTable.name
                ItemPanelCtrlTable[ItemPanelCount].Name:setText(tmpTable.name)
                ItemPanelAttrTable[ItemPanelCount].Type			= tmpTable.type
                ItemPanelAttrTable[ItemPanelCount].FileName 	= ItemTypeToResPath[tmpTable.type] .. tmpTable.icon
                ItemPanelAttrTable[ItemPanelCount].Desc 		= tmpTable.desc1
                ItemPanelAttrTable[ItemPanelCount].Limit 		= tmpTable.drugStackLimit
                if ItemPanelAttrTable[ItemPanelCount].Count >= ItemPanelAttrTable[ItemPanelCount].Limit then
                    ItemPanelCtrlTable[ItemPanelCount].Num:setText("x" .. tostring(ItemPanelAttrTable[ItemPanelCount].Limit))
                    ItemPanelAttrTable[ItemPanelCount].NumValue = ItemPanelAttrTable[ItemPanelCount].Limit
                else
                    ItemPanelCtrlTable[ItemPanelCount].Num:setText("x" .. tostring(ItemPanelAttrTable[ItemPanelCount].Count))
                    ItemPanelAttrTable[ItemPanelCount].NumValue = ItemPanelAttrTable[ItemPanelCount].Count
                end
                local itemIconFN = ItemPanelAttrTable[ItemPanelCount].FileName
                thisGroup:RetainDynamicImage(itemIconFN)
                ItemPanelCtrlTable[ItemPanelCount].Item:setDynamicImage(itemIconFN)
                ItemPanelCount = ItemPanelCount + 1
            end
        end
	end
end

function OnPressItemPanelPotionButton(self)
	local index = tonumber(self:getTag())
	if index == nil or index < 0 or index > 5 then
		return
	end
	if ItemPanelAttrTable[index].NumValue <= 0 then
		return
	end
	--XCLOG("OK IN OnPressItemPanelPotionButton : " .. index .. " ItemPanelAttrTable[index].Count:" .. ItemPanelAttrTable[index].Count)
	ShowCurePanel(index)
end

function ShowCurePanel(index)
	PrepareCurePanel(index)
	CureFrame:setHide(false)
end

--隐藏嗑药界面
function HideCurePanel()
	CureFrame:setHide(true)
end

function PrepareCurePanel(index)
	SetCurrentSelectedPotionIndex(index)
	local tbl = ItemPanelAttrTable[index]
	CureFrame_Desc_Icon_Item:setImage(tbl.FileName)
    CureFrame_Desc_Name:setText(tbl.Name)
    CureFrame_Desc_Amount:setText(tbl.NumValue)
    CureFrame_Desc_Desc:rtClear()
    CureFrame_Desc_Desc:rtAppendText(tbl.Desc, "AttrName-Bold", 20, "FFFFFFFF")
    
	local obj = nil
    for i = 0, 5 do
    	obj = OurTeam[CmdIndexToPos(i)]
		if obj ~= nil and obj.HP > 0 then
			ItemCureRoleSelectButton[i]:setHide(false)
			ItemCureRoleSelectMask[i]:setHide(true)
		else
			ItemCureRoleSelectButton[i]:setHide(true)
			ItemCureRoleSelectMask[i]:setHide(false)
		end 
    end
end

local CurrentSelectedPotionIndex = -1
function SetCurrentSelectedPotionIndex(value)
	CurrentSelectedPotionIndex = value
end

function OnPressCurePanelRoleButton(self)
	local index = tonumber(self:getTag())
	if index == nil or index < 0 or index > 5 then
		return
	end
	
	--XCLOG("OK IN OnPressCurePanelRoleButton : " .. index)
	HideCurePanel()
	StartCure(index)
end


--1.即时回血
--2.解除眩晕
--3.解除减攻
--4.解除减防
--5.解除所有异常
--6.获得buff

--kPotionCureTypeRestoreHP 			= 1
--kPotionCureTypeRemoveDizzy 			= 2
--kPotionCureTypeRemoveAtkDown 		= 3
--kPotionCureTypeRemoveDefDown 		= 4
--kPotionCureTypeRemoveAllAbnormal 	= 5
--kPotionCureTypeGetBuff 				= 6



function StartCure(index)
	local ItemBaseID 	= ItemPanelAttrTable[CurrentSelectedPotionIndex].ItemID
	local PotionInfoStr = DataCenterGetUserArchiveObjectString("item_consum&&" .. ItemBaseID)
	local PotionInfo 	= json4lua_decode(PotionInfoStr)
	local eType			= PotionInfo.effectType
	if eType == kPotionCureTypeRestoreHP then
		local targetNum = PotionInfo.targetNum
		if targetNum == 1 then
			local pos = CmdIndexToPos(index)
			local obj = OurTeam[pos]
			if obj ~= nil and obj.HP > 0 and obj.HP < obj.MaxHP then
				ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue = ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue - 1
				ConsumeItem(ItemBaseID, 1)
				ItemPanelCtrlTable[CurrentSelectedPotionIndex].Num:setText("x" .. tostring(ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue))
				--XCLOG("OK IN StartCure .. pos:" .. pos .. " PotionInfo.effectValue:" .. PotionInfo.effectValue .. " obj.Attrib.RecuPoint:" .. obj.RecuPoint)
				RestoreOurHP2(pos, int(PotionInfo.effectValue * CalculateRecuPoint(kSideOurSide, pos)))
			end
		elseif targetNum == 6 then
			local pos = 0
			local obj = nil
			ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue = ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue - 1
			ConsumeItem(ItemBaseID, 1)
			ItemPanelCtrlTable[CurrentSelectedPotionIndex].Num:setText("x" .. tostring(ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue))
			for i = 0, 5 do
				pos = i
				obj = OurTeam[pos]
				if obj ~= nil and obj.HP > 0 and obj.HP < obj.MaxHP then
					--XCLOG("OK IN StartCure .. pos:" .. pos .. " PotionInfo.effectValue:" .. PotionInfo.effectValue .. " obj.Attrib.RecuPoint:" .. obj.RecuPoint)
					RestoreOurHP2(pos, int(PotionInfo.effectValue * CalculateRecuPoint(kSideOurSide, pos)))
				end
			end
		end
	elseif eType == kPotionCureTypeRemoveDizzy then
	
	elseif eType == kPotionCureTypeRemoveAtkDown then
	
	elseif eType == kPotionCureTypeRemoveDefDown then
	
	elseif eType == kPotionCureTypeRemoveAllAbnormal then
	
	elseif eType == kPotionCureTypeGetBuff then
		--local BuffID 	= PotionInfo.buffID
--		local targetNum = PotionInfo.targetNum
--		if targetNum == 1 then
--			local pos = CmdIndexToPos(index)
--			local obj = OurTeam[pos]
--			if obj ~= nil and obj.BeingShown == true then
--				ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue = ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue - 1
--				ItemPanelCtrlTable[CurrentSelectedPotionIndex].Num:setText("x" .. tostring(ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue))
--				--XCLOG("OK IN StartCure  ADDBUFF .. pos:" .. pos .. " BuffID:" .. BuffID)
--				ConsumeItem(ItemBaseID, 1)
--				RegisterNewBuff(kSideOurSide, pos, BuffID)
--			end
--		elseif targetNum == 6 then
--			local pos = 0
--			local obj = nil
--			ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue = ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue - 1
--			ItemPanelCtrlTable[CurrentSelectedPotionIndex].Num:setText("x" .. tostring(ItemPanelAttrTable[CurrentSelectedPotionIndex].NumValue))
--			ConsumeItem(ItemBaseID, 1)
--			for i = 0, 5 do
--				pos = i
--				obj = OurTeam[pos]
--				if obj ~= nil and obj.BeingShown == true then
--					--XCLOG("OK IN StartCure  ADDBUFF .. pos:" .. pos .. " BuffID:" .. BuffID)
--					RegisterNewBuff(kSideOurSide, pos, BuffID)
--				end
--			end
--		end
	end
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
		SetCmdBtnDeadState(kSideOurSide)
	end
	SetCmdBtnHP(PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  50
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
    local isDamage = false
    if Amount < 0 then
    	isDamage = true
    	Amount = -Amount
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end

function RestoreEnemyHP2(Pos, Amount)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	if obj == nil then
		return
	end
	local oldHP 	= obj.HP
	local deltaHP 	= Amount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreEnemyHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	local maxHP = obj.MaxHP
	if newHP > maxHP then
		newHP = maxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].HP = newHP
	SetEnemyProfessionSlotHP(Pos, newHP, maxHP)
	
	if newHP <= 0 then
		GoToHell(obj.RoleView)
	end
	
	local X, Y 		= StandPointToXY(kSideEnemySide, Pos)
    X				= X + randNum(30) -  25
    local BodyCenterY = Y - obj.RoleView.FootPosY / 2
    Y				= BodyCenterY + randNum(30) -  15
    local isDamage = false
    if Amount < 0 then
    	isDamage = true
    	Amount = -Amount
    	if obj.InfoTable.enemyType == 4 then
			ResolveBossTriggerByHP(obj.HP, obj.MaxHP)
			AddAllianceBattleBossDamage(Amount)
		end
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
	
	if CurrentTargetedEnemyPos == Pos or CurrentTargetedEnemyPos < 0 then
		SetupEnemyInfoPanel(Pos)
	end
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
		SetCmdBtnDeadState(kSideOurSide)
	end
	SetCmdBtnHP(PosToCmdIndex(Pos), newHP, obj.MaxHP)
	
	local X, Y 			= StandPointToXY(kSideOurSide, Pos)
    X					= X + randNum(30) -  50
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
    local isDamage = false
    if Amount <= 0 then
    	isDamage = true
    	Amount = -Amount
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
end

function RestoreEnemyHP3(Pos, Amount)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	if obj == nil then
		return
	end
	local oldHP 	= obj.HP
	local deltaHP 	= Amount
	local newHP 	= oldHP + deltaHP
	--XCLOG("OK IN RestoreEnemyHP2  给 " .. obj.DisplayName .. " 加血 .. oldHP:" .. oldHP .. " newHP:" .. newHP .. " deltaHP:" .. deltaHP)
	local maxHP = obj.MaxHP
	if newHP > maxHP then
		newHP = maxHP
	end
	if newHP < 0 then
		newHP = 0
	end
	
	BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].HP = newHP
	SetEnemyProfessionSlotHP(Pos, newHP, maxHP)
	
	if newHP <= 0 then
		GoToHell(obj.RoleView)
	end
	
	local X, Y 		= StandPointToXY(kSideEnemySide, Pos)
    X				= X + randNum(30) -  25
    local BodyCenterY = Y - obj.RoleView.FootPosY / 2
    Y				= BodyCenterY + randNum(30) -  15
    local isDamage = false
    if Amount <= 0 then
    	isDamage = true
    	Amount = -Amount
    	if obj.InfoTable.enemyType == 4 then
			ResolveBossTriggerByHP(obj.HP, obj.MaxHP)
			AddAllianceBattleBossDamage(Amount)
		end
    end
	ShowHP(int(Amount), X, Y, kHPShowDamageSizeM, isDamage)
	
	if CurrentTargetedEnemyPos == Pos or CurrentTargetedEnemyPos < 0 then
		SetupEnemyInfoPanel(Pos)
	end
end

-- *************************************************************************************************************
-- Burst Attack Effect Functions ---
-- *************************************************************************************************************

function CheckBurstAttackRestoreHP(Side, Pos)
	--XCLOG("OK IN CheckBurstAttackRestoreHP .. Side:" .. Side .. " Pos:" .. Pos)
	if Side == kSideOurSide then		
		if CurrentOurAttackType[Pos] == kActionIDBurstAttack then
			--XCLOG("OK IN CheckBurstAttackRestoreHP .. kActionIDBurstAttack:")
			local aObj = OurTeam[Pos]
			local bsi = aObj.BigSkillInfo
			--XCLOG("...bsi.effectType..." .. bsi.effectType)
			if bsi ~= nil and bsi.effectType == 2 then
				local tn = bsi.targetNum
				local ev = bsi.effectValue
				--XCLOG("....j..tn..." .. tn)
				if tn == 1 then
					--XCLOG("OK IN CheckBurstAttackRestoreHP ..1 Side:" .. Side .. " Pos:" .. Pos)
					RestoreOurHP2(Pos, int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
				elseif tn == 51 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..51  Side:" .. Side .. " t[i]" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
						end
					end
				elseif tn == 52 then
					--XCLOG("OK IN CheckBurstAttackRestoreHP ..52 ..Side:" .. Side)
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..52 Side:" .. Side .. " t[i]" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
						end
					end
				elseif tn == 53 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..53  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
						end
					end
				elseif tn == 54 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..54  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
						end
					end
				elseif tn == 55 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = OurTeam[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..55 Side:" .. Side .. " t[i]:" .. t[i])
							RestoreOurHP2(t[i], int(ev * CalculateRecuPoint(kSideOurSide, Pos)))
						end
					end				
				else
					for i = 0, 5 do
						aObj = OurTeam[i]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..66666  Side:" .. Side .. " i:" .. i)
							RestoreOurHP2(i, int(ev * CalculateRecuPoint(kSideOurSide, Pos))) -- 这里不能是i  ，因为技能回血要以放技能的角色的回复值来计算
						end
					end
				end
			end
		end
	elseif Side == kSideEnemySide then
		--XCLOG("OK IN CheckBurstAttackRestoreHP .. kSideEnemySide Pos:" .. Pos)
		if CurrentEnemyAttackType[Pos] == kActionIDBurstAttack then
			--XCLOG("OK IN CheckBurstAttackRestoreHP .. kActionIDBurstAttack Pos:" .. Pos)
			local aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			local bsi = aObj.BigSkillInfo
			if bsi ~= nil and bsi.effectType == 2 then
				local tn = bsi.targetNum
				local ev = bsi.effectValue
				--XCLOG("OK IN CheckBurstAttackRestoreHP tn:" .. tn .. " ev:" .. ev)
				if tn == 1 then
					--XCLOG("OK IN CheckBurstAttackRestoreHP .. tn == 1 ")
					RestoreEnemyHP2(Pos, int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
				elseif tn == 51 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..51  Side:" .. Side .. " t[i]" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
						end
					end
				elseif tn == 52 then
					--XCLOG("OK IN CheckBurstAttackRestoreHP ..52 ..Side:" .. Side)
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..52 Side:" .. Side .. " t[i]" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
						end
					end
				elseif tn == 53 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..53  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
						end
					end
				elseif tn == 54 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..54  Side:" .. Side .. " t[i]:" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
						end
					end
				elseif tn == 55 then
					local t = aObj.RoleView.RandomTargets
					for i = 1, #(t) do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[t[i]]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..55 Side:" .. Side .. " t[i]:" .. t[i])
							RestoreEnemyHP2(t[i], int(ev * CalculateRecuPoint(kSideEnemySide, Pos)))
						end
					end				
				else
					--XCLOG("OK IN CheckBurstAttackRestoreHP .. tn == 6 ")
					for i = 0, 4 do
						aObj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
						if aObj ~= nil and aObj.BeingShown == true then
							--XCLOG("OK IN CheckBurstAttackRestoreHP ..RestoreEnemyHP2  Side:" .. Side .. " Pos:" .. Pos)
							RestoreEnemyHP2(i, int(ev * CalculateRecuPoint(kSideEnemySide, Pos))) -- 这里不能是i  ，因为技能回血要以放技能的角色的回复值来计算
						end
					end
				end
			end
		end	
	end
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
--kBuffEffectTypeRestoreHPByHP			= 14  	--持续回血 / 掉血
--kBuffEffectTypeHit					= 15
--kBuffEffectTypeMiss					= 16
--kBuffEffectTypeAC					= 17
--kBuffEffectTypeAbsDmg				= 18
--kBuffEffectTypeDmgReduce			= 19
--kBuffEffectTypeRestoreBP			= 20  --持续回怒气 / 减怒气
--kBuffEffectTypeRestoreHP			= 23  	--持续回血 / 掉血
--kBuffEffectTypeReboundDamage        = 24    -- added on 20250507 反弹



local BuffTable 		= nil
BuffIconSwitchTimer 	= nil

function BuffSystemInitialization()
	TempBuffDataBaseInit()
	ResetBuffSystem()
	BuffIconSwitchTimer = RegistTimerEvent(1.8, BuffIconSwitchTimerFunction, nil)
	--EnableTimer(BuffIconSwitchTimer)
end

function ResetBuffSystem()
	TempBuffDataBaseReset()
	ResetAbnormalStatus()
	
	BuffTable = nil
	BuffTable = {}
	BuffTable[kSideOurSide] 	= {}
	BuffTable[kSideEnemySide] 	= {}
	
	for i = kPosition0, kPosition5 do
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
		if BattleInfo[BattleCurrentIndex] ~= nil and BattleInfo[BattleCurrentIndex].EnemyInfo ~= nil then
			if BattleInfo[BattleCurrentIndex].EnemyInfo[i] ~= nil and BattleInfo[BattleCurrentIndex].EnemyInfo[i].BuffIconView ~= nil then
				HideRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[i])
			end
		end
	end
end


function ShowRoleObjBuffIcon(obj)
	--XCLOG("ok in ShowRoleObjBuffIcon ...")
	if IsInStoryMode() == true then
		--XCLOG("OK ShowRoleObjBuffIcon(obj) return")
		return
	end
	if obj.AbnormalIconView:isHide() == false then
		--XCLOG("ok in ShowRoleObjBuffIcon ...111")
		if obj.BuffIconView:isHide() == false then
			--XCLOG("ok in ShowRoleObjBuffIcon ...112")
		else
			--XCLOG("ok in ShowRoleObjBuffIcon ...113")
			obj.BuffIconView:setHide(false)
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 - 1)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX + 1)
		end
	else
		--XCLOG("ok in ShowRoleObjBuffIcon ...114")
		if obj.BuffIconView:isHide() == false then
			--XCLOG("ok in ShowRoleObjBuffIcon ...115")
		else
			--XCLOG("ok in ShowRoleObjBuffIcon ...116")
			obj.BuffIconView:setHide(false)
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
end

function HideRoleObjBuffIcon(obj)
	--XCLOG("ok in HideRoleObjBuffIcon ...")
	if IsInStoryMode() == true then
		return
	end
	if obj.AbnormalIconView:isHide() == true then
		--XCLOG("ok in HideRoleObjBuffIcon ...111")
		if obj.BuffIconView:isHide() == true then
			--XCLOG("ok in HideRoleObjBuffIcon ...112")
		else
			--XCLOG("ok in HideRoleObjBuffIcon ...113")
			obj.BuffIconView:setHide(true)
		end
	else
		--XCLOG("ok in HideRoleObjBuffIcon ...114")
		if obj.BuffIconView:isHide() == true then
			--XCLOG("ok in HideRoleObjBuffIcon ...115")
		else
			--XCLOG("ok in HideRoleObjBuffIcon ...116")
			obj.BuffIconView:setHide(true)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
end

function BuffIconSwitchTimerFunction()
	local i 				= 0
	local max_i			 	= 0
	local curr_i			= 0
	local BuffItems			= nil
	local lastIndex 		= 0
	local iconfile			= ""
	local obj			 	= nil
	for pos = kPosition0, kPosition5 do
		-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideOurSide ... pos " .. pos )
		obj = OurTeam[pos]
		if obj ~= nil and BuffTable[kSideOurSide][pos].BuffCount > 0 then
			-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideOurSide ... pos " .. pos  .. "  ->>1")
			BuffItems 	= BuffTable[kSideOurSide][pos].Buff
			lastIndex 	= BuffTable[kSideOurSide][pos].BuffIconDisplayIndex
			max_i 		= BuffTable[kSideOurSide][pos].BuffCapacity
			obj.BuffIconView:setDynamicImage("")
			-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideOurSide ... max_i " .. max_i .. "  ->>1")
			for i = 1, max_i do
				curr_i = int((i + lastIndex) % max_i)
				-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideOurSide ... pos " .. pos  .. "  ->>2  i:" .. i .. " curr_i:" .. curr_i)
				if BuffItems[curr_i] ~= nil and BuffItems[curr_i].Invisible ~= true and BuffItems[curr_i].Info.icon ~= nil and BuffItems[curr_i].Info.icon ~= "" and BuffItems[curr_i].Info.icon ~= 0 then
					-- --XCLOG("OK IN iconfileiconfileiconfile 2" .. json4lua_encode(BuffItems[curr_i]))
					iconfile = BuffIconPath .. BuffItems[curr_i].Info.icon
					thisGroup:RetainDynamicImage(iconfile)
					obj.BuffIconView:setDynamicImage(iconfile)
					BuffTable[kSideOurSide][pos].BuffIconDisplayIndex = curr_i
					break
				end
			end
		end
		-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideEnemySide ... pos " .. pos )
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
		if obj ~= nil and BuffTable[kSideEnemySide][pos].BuffCount > 0 then
			-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideEnemySide ... pos " .. pos  .. "  ->>1")
			BuffItems 	= BuffTable[kSideEnemySide][pos].Buff
			lastIndex 	= BuffTable[kSideEnemySide][pos].BuffIconDisplayIndex
			max_i 		= BuffTable[kSideEnemySide][pos].BuffCapacity
			obj.BuffIconView:setDynamicImage("")
			for i = 1, max_i do
				curr_i = int((i + lastIndex) % max_i)
				-- --XCLOG("OK IN BuffIconSwitchTimerFunction kSideEnemySide ... pos " .. pos  .. "  ->>2  i:" .. i .. " curr_i:" .. curr_i)
				if BuffItems[curr_i] ~= nil and BuffItems[curr_i].Info.icon ~= nil and BuffItems[curr_i].Info.icon ~= "" and BuffItems[curr_i].Info.icon ~= 0 then
					iconfile = BuffIconPath .. BuffItems[curr_i].Info.icon
					-- --XCLOG("OK IN iconfileiconfileiconfile 3" .. tostring(iconfile) .. "   " .. json4lua_encode(BuffItems[curr_i].Info))
	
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
	--XCLOG("OK IN RegisterNewBuff ... BuffID:" .. BuffID .. " Side:" .. Side .. " Pos:" .. Pos )
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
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
	if Side == kSideEnemySide and obj.InfoTable.enemyType == 4 and TmpBuffInfo.effectValue < 0 then -- In Alliance Battle, Boss won't get a debuff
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

	if HasImmuneAbnormalBuff(Side, Pos, TmpBuffInfo.effectType) > 0 then
		--XCLOG("hfhfhfhfhfhfhfhfhfhhfhfhfhfhfhf")
		DeleteBuffByID(Side, Pos, BuffID)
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
	
	BuffTable[Side][Pos].Buff[InsertPos] = nil
	BuffTable[Side][Pos].Buff[InsertPos] = {}
	BuffTable[Side][Pos].Buff[InsertPos].BuffID = BuffID
	BuffTable[Side][Pos].Buff[InsertPos].Info = TmpBuffInfo
	BuffTable[Side][Pos].Buff[InsertPos].ASide = ASide
	BuffTable[Side][Pos].Buff[InsertPos].APos = APos
	if Invisible == true then
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = true
	else
		BuffTable[Side][Pos].BuffCount = BuffTable[Side][Pos].BuffCount + 1 -- BuffCount 仅指可以在头顶显示图标的个数
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = false
	end
	if TmpBuffInfo.effectValue < 0 then
		--XCLOG("OK IN RegisterNewBuff ...Got A DEBUFF  BuffID:" .. BuffID .. " Side:" .. Side .. " Pos:" .. Pos .. " InsertPos:" .. tostring(InsertPos))
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = true
	else
		BuffTable[Side][Pos].Buff[InsertPos].IsDeBuff = false
	end

	BuffTable[Side][Pos].Buff[InsertPos].Rounds = BuffTable[Side][Pos].Buff[InsertPos].Info.rounds	
	if Invisible ~= true then
		ShowRoleObjBuffIcon(obj)
	else
		--XCLOG("OK IN FUCK Invisible " .. tostring(Invisible))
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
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
	if Side == kSideEnemySide and obj.InfoTable.enemyType == 4 and TmpBuffInfo.effectValue < 0 then -- In Alliance Battle, Boss won't get a debuff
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
	
	BuffTable[Side][Pos].Buff[InsertPos] = nil
	BuffTable[Side][Pos].Buff[InsertPos] = {}
	BuffTable[Side][Pos].Buff[InsertPos].BuffID = TmpBuffInfo.id
	BuffTable[Side][Pos].Buff[InsertPos].Info = TmpBuffInfo
	BuffTable[Side][Pos].Buff[InsertPos].ASide = ASide
	BuffTable[Side][Pos].Buff[InsertPos].APos = APos
	if Invisible == true then
		BuffTable[Side][Pos].Buff[InsertPos].Invisible = true
	else
		BuffTable[Side][Pos].BuffCount = BuffTable[Side][Pos].BuffCount + 1 -- BuffCount 仅指可以在头顶显示图标的个数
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

	for i = kPosition0, kPosition5 do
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

function DeleteAllRegularBuff() -- 用于实现神兽战吼的隐藏buff不删除
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= 0
	local BuffItems			= nil
	local BuffItem 			= nil
	local tmpRounds			= 0

	for i = kPosition0, kPosition5 do
		BuffIteratorEnd = BuffTable[kSideOurSide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideOurSide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			BuffItem = BuffItems[BuffIterator]
			if BuffItem ~= nil and BuffItem.Invisible == false then
				BuffTable[kSideOurSide][i].Buff[BuffIterator].Rounds = 0
				DeleteBuffByIndex(kSideOurSide, i, BuffIterator)
			end
		end
		
		BuffIteratorEnd = BuffTable[kSideEnemySide][i].BuffCapacity - 1
		BuffItems = BuffTable[kSideEnemySide][i].Buff
		for BuffIterator = 0, BuffIteratorEnd do
			BuffItem = BuffItems[BuffIterator]
			if BuffItem ~= nil and BuffItem.Invisible == false then
				BuffTable[kSideEnemySide][i].Buff[BuffIterator].Rounds = 0
				DeleteBuffByIndex(kSideEnemySide, i, BuffIterator)
			end
		end
	end
end

function HasAnyDebuffStatus(Side, Pos)
	-- --XCLOG("ok in HasAnyDebuffStatus .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local b = BuffTable[Side][Pos]
	local BuffIteratorEnd 	= b.BuffCapacity - 1
	local buffs = b.Buff
	-- --XCLOG("ok in HasAnyDebuffStatus .. BuffIteratorEnd:" .. tostring(BuffIteratorEnd))
	for i = 0, BuffIteratorEnd do
		if buffs[i] ~= nil and buffs[i].IsDeBuff == true then
			-- --XCLOG("ok in HasAnyDebuffStatus ..return true  in  BuffIteratorEnd:" .. tostring(i))
			return true
		end
	end
	-- --XCLOG("ok in HasAnyDebuffStatus ..return false")
	return false
end

function DeleteDeBuff(Side, Pos)
	--XCLOG("ok in DeleteDeBuff Start .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local b = BuffTable[Side][Pos]
	local BuffIteratorEnd 	= b.BuffCapacity - 1
	local buffs = b.Buff
	for i = 0, BuffIteratorEnd do
		if buffs[i] ~= nil and buffs[i].IsDeBuff == true then
			DeleteBuffByIndex(Side, Pos, i)
		end
	end
	--XCLOG("ok in DeleteDeBuff End .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
end

function DeleteBuffByIndex(Side, Pos, BuffIndex)
	--XCLOG("ok in DeleteBuffByIndex .. side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " BuffIndex:" .. tostring(BuffIndex))
	local buffItem = BuffTable[Side][Pos].Buff[BuffIndex]
	BuffTable[Side][Pos].Buff[BuffIndex] = nil
	RemoveBuffEffect(Side, Pos, buffItem)
	if buffItem.Invisible == false then
		local tmpCount = BuffTable[Side][Pos].BuffCount
		tmpCount = tmpCount - 1
		--XCLOG("ok in DeleteBuffByIndex .. tmpCount:" .. tostring(tmpCount))
		if tmpCount <= 0 then
			tmpCount = 0
			if Side == kSideOurSide then
				HideRoleObjBuffIcon(OurTeam[Pos])
			else
				HideRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
			end
		end
		BuffTable[Side][Pos].BuffCount = tmpCount
	end
end

function RemoveBuffEffect(Side, Pos, buffItem)
	local bt = buffItem.Info.effectType
	if bt == kBuffEffectTypeHatred then
		RemoveHatredBuff(Side, Pos)
	elseif bt == kBuffEffectTypeHPPercentage then
		RemoveHPPercentageBuff(Side, Pos)
	elseif bt == kBuffEffectTypeHP then
		RemoveHealthPointBuff(Side, Pos)
	end
end

function FindInvisibleBuff(Side, Pos)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	local Buff 				= nil
	for BuffIterator = 0, BuffIteratorEnd do
		Buff = BuffItems[BuffIterator]
		if Buff ~= nil and Buff.Invisible == true then
			return BuffIterator
		end
	end
	return -1
end


function DeleteBuffByID(Side, Pos, BuffID)
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= BuffTable[Side][Pos].BuffCapacity - 1
	local BuffItems 		= BuffTable[Side][Pos].Buff
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil and BuffItems[BuffIterator].BuffID == BuffID then
			local buffItem = BuffTable[Side][Pos].Buff[BuffIterator]
			BuffTable[Side][Pos].Buff[BuffIterator] = nil
			if buffItem.Invisible == false then
				local tmpCount = BuffTable[Side][Pos].BuffCount
				tmpCount = tmpCount - 1
				if tmpCount <= 0 then
					tmpCount = 0
					if Side == kSideOurSide then
						HideRoleObjBuffIcon(OurTeam[Pos])
					else
						HideRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
					end
				end
				BuffTable[Side][Pos].BuffCount = tmpCount
			end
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
		HideRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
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
			ShowRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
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
			HideRoleObjBuffIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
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
	--XCLOG("OK IN GetBuffInfo.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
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
	return Value
end

function GetBuffInfoWithSource(BuffEffectType, Side, Pos)
	--XCLOG("OK IN GetBuffInfo.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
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
	if BuffEffectType == kBuffEffectTypeRestoreHPByHP then
		--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 1");
		Value = 1
	end
	local tmpEffectValue	= 0
	local ASide				= 0
	local APos				= 0
	for BuffIterator = 0, BuffIteratorEnd do
		if BuffItems[BuffIterator] ~= nil then
			BuffItemInfo = BuffItems[BuffIterator].Info
			if BuffItemInfo ~= nil then
				if BuffItemInfo.effectType == BuffEffectType and BuffItemInfo.effectValue < 0 then
					-- added by chrishoo on 20200611 special treatment to kBuffEffectTypeRestoreHPByHP buffeffecttype 23
					if BuffEffectType == kBuffEffectTypeRestoreHPByHP then									
						--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 2 Value Before:" .. tostring(Value));			
						tmpEffectValue = 1 + BuffItemInfo.effectValue
						Value = Value * tmpEffectValue;
						ASide = BuffItems[BuffIterator].ASide
						APos  = BuffItems[BuffIterator].APos
						--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 2 BuffItemInfo.effectValue:" .. tostring(BuffItemInfo.effectValue));
						--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 2 tmpEffectValue:" .. tostring(tmpEffectValue));
						--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 2 Value After:" .. tostring(Value));
					else
						Value = Value + BuffItemInfo.effectValue
						ASide = BuffItems[BuffIterator].ASide
						APos  = BuffItems[BuffIterator].APos
					end
				end
			end
		end
	end
	if BuffEffectType == kBuffEffectTypeRestoreHPByHP then
		--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 3 Value:" .. tostring(Value));
		Value = -(1 - Value)
		if Value < BuffEffectTypeRestoreHPByHPGlobalDownLimit then
			--XCLOG("OK IN GetDecHPBuffInfoWithSource override Value to " .. tostring(BuffEffectTypeRestoreHPByHPGlobalDownLimit))
			Value = BuffEffectTypeRestoreHPByHPGlobalDownLimit 
		end
		--XCLOG("OK IN GetDecHPBuffInfoWithSource Special Path 4 Value:" .. tostring(Value));
	end
	return Value, ASide, APos
end

function CheckPetSkillBuffStatus()
	local cmdIndex = 0
	for pos = 0, 5 do
		cmdIndex = PosToCmdIndex(pos)
		if FindInvisibleBuff(kSideOurSide, pos) >= 0 then
			CommandBtnPetSkillBuffIndicator[cmdIndex]:setHide(false)
		else
			CommandBtnPetSkillBuffIndicator[cmdIndex]:setHide(true)
		end
	end
end

function UpdateBuffSystem()
	local BuffIterator 		= 0
	local BuffIteratorEnd 	= 0
	local BuffItems			= nil
	local tmpRounds			= 0
	ExecuteRestoreHPBuff()
	--ExecuteRestoreBPBuff()
	for i = kPosition0, kPosition5 do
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
	--XCLOG("OK IN ExecuteRestoreHPBuff")
	ExecuteAddHPBuff()
	ExecuteDecHPBuff()

	ExecuteAddHPBuffByHP()
	ExecuteDecHPBuffByHP()
end

function ExecuteAddHPBuff()
	--XCLOG("OK IN ExecuteAddHPBuff")
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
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
				--XCLOG("OK IN ExecuteAddHPBuff RestoreOurHP2 ... reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteAddHPBuff RestoreOurHP2 ... reduce... Damage:" .. tostring(Damage))
				RestoreOurHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
		
		Side = kSideEnemySide
		BuffValue, ASide, APos = GetAddHPBuffInfoWithSource(kBuffEffectTypeRestoreHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ...reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ... reduce... Damage:" .. tostring(Damage))
				RestoreEnemyHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
	end
end

function ExecuteDecHPBuff()
	--XCLOG("OK IN ExecuteDecHPBuff")
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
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
				--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ... reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ... reduce... Damage:" .. tostring(Damage))
				if IsYNPlatformChannel() == false then
					local dmgReduce = TargetObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideOurSide, Pos) / 100)
					local dmgAdd = TargetObj.DmgAdd + (GetBuffInfo(kBuffEffectTypeDmgAdd, kSideOurSide, Pos) / 100)
					--XCLOG("OK IN ExecuteDecHPBuff RestoreOurHP2 ...伤害减免..." .. dmgReduce)
					if dmgReduce == nil then
						dmgReduce = 0
					end
					Damage = int(Damage * (1.0 - dmgReduce + dmgAdd))
					if Damage > 0 then
						Damage = 0
					end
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
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ... reduce... Damage:" .. tostring(Damage))
				if (IsYNPlatformChannel() == false) then
					local dmgReduce = TargetObj.DmgReduce + (GetBuffInfo(kBuffEffectTypeDmgReduce, kSideEnemySide, Pos) / 100)
					local dmgAdd = TargetObj.DmgAdd + (GetBuffInfo(kBuffEffectTypeDmgAdd, kSideOurSide, Pos) / 100)
					--XCLOG("OK IN ExecuteDecHPBuff RestoreEnemyHP2 ...伤害减免..." .. dmgReduce)
					if dmgReduce == nil then
						dmgReduce = 0
					end
					Damage = int(Damage * (1.0 - dmgReduce + dmgAdd))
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

function ExecuteAddHPBuffByHP()
	--XCLOG("OK IN ExecuteAddHPBuff")
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
		Side = kSideOurSide
		BuffValue, ASide, APos = GetAddHPBuffInfoWithSource(kBuffEffectTypeRestoreHPByHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreOurHP2 ...")
				RestoreOurHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		end
		
		Side = kSideEnemySide
		BuffValue, ASide, APos = GetAddHPBuffInfoWithSource(kBuffEffectTypeRestoreHPByHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddHPBuff RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		end
	end
end

function ExecuteDecHPBuffByHP()
	--XCLOG("OK IN ExecuteDecHPBuffByHP")
	local Side = 0
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
		Side = kSideOurSide
		BuffValue, ASide, APos = GetDecHPBuffInfoWithSource(kBuffEffectTypeRestoreHPByHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreOurHP2 ...")
				RestoreOurHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreOurHP2 ... reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreOurHP2 ... reduce... Damage:" .. tostring(Damage))
				RestoreOurHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
		
		Side = kSideEnemySide
		BuffValue, ASide, APos = GetDecHPBuffInfoWithSource(kBuffEffectTypeRestoreHPByHP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreEnemyHP2 ...")
				RestoreEnemyHP2(Pos, int(BuffValue * CalculateRecuPoint(Side, Pos)))
			end
		elseif BuffValue < 0 then
			TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreEnemyHP2 ...reduce... BuffValue:" .. tostring(BuffValue))
				local Damage = int(BuffValue * TargetObj.HP)
				--XCLOG("OK IN ExecuteDecHPBuffByHP RestoreEnemyHP2 ... reduce... Damage:" .. tostring(Damage))
				RestoreEnemyHP2(Pos, Damage)
				BattleStatsRecordNewAttack(ASide, APos, Damage)
			end
		end
	end
end

function ExecuteHatredBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHatredBuff side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
		local BuffValue = nil
		BuffValue = GetBuffInfo(kBuffEffectTypeHatred, Side, Pos)
		--XCLOG("OK IN ExecuteHatredBuff 0 ... BuffValue:" .. tostring(BuffValue))
		if BuffValue ~= 0 then
			--XCLOG("OK IN ExecuteHatredBuff 1 ...")
			SetHatredTable(Side, Pos, TargetObj.Hatred + BuffValue)
			UpdateHatredTable(Side)
			UpdateHatredParticleFX(Side)
		end
	end
end

function RemoveHatredBuff(Side, Pos)
	--XCLOG("OK IN RemoveHatredBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	if TargetObj ~= nil then
		--XCLOG("OK IN RemoveHatredBuff 1 ...")
		SetHatredTable(Side, Pos, TargetObj.Hatred)
		UpdateHatredTable(Side)
		UpdateHatredParticleFX(Side)
	end
end

function ExecuteHPPercentageBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHPPercentageBuff Side:" .. Side .. " Pos:" .. Pos)
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
		if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
			local BuffValue = nil
			BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, Side, Pos)
			if BuffValue ~= 0 then
				--XCLOG("OK IN ExecuteHPPercentageBuff 1 ... Side == kSideOurSide")
				local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * (TargetObj.Attrib.HP_ADD + BuffValue) + ExtraTeamCheerUpAttribs.HealthPoint)
				local ol = TargetObj.MaxHP
				local nh = int(TargetObj.HP * (nl / ol))
				TargetObj.MaxHP = nl
				TargetObj.HP 	= nh
				SetCmdBtnHP(PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
			end
		end
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
			local BuffValue = nil
			BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, Side, Pos)
			if BuffValue < BuffEffectTypeHPPercentageGlobalDownLimit then
				--XCLOG("OK IN ExecuteHPPercentageBuff Side == kSideEnemySide1 override to" .. tostring(BuffEffectTypeHPPercentageGlobalDownLimit))
				BuffValue = BuffEffectTypeHPPercentageGlobalDownLimit 
				--XCLOG("OK IN ExecuteHPPercentageBuff Side == kSideEnemySide2" .. BuffValue)
			end
			if BuffValue ~= 0 then
				--XCLOG("OK IN ExecuteHPPercentageBuff 1 ... Side == kSideEnemySide")
				local nl = math.ceil(TargetObj.InfoTable.hp * (1.0 + BuffValue))
				local ol = TargetObj.MaxHP
				local nh = int(TargetObj.HP * (nl / ol))
				TargetObj.MaxHP = nl
				TargetObj.HP 	= nh
			end
		end
	end
end 

function RemoveHPPercentageBuff(Side, Pos)
	--XCLOG("OK IN RemoveHPPercentageBuff")
	local TargetObj = nil
	local BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, Side, Pos)
	if Side == kSideOurSide  then
		TargetObj = OurTeam[Pos]
		if TargetObj ~= nil and TargetObj.HP > 0 then
			--XCLOG("OK IN RemoveHPPercentageBuff 1 ... Side == kSideOurSide")
			local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * (TargetObj.Attrib.HP_ADD + BuffValue) + ExtraTeamCheerUpAttribs.HealthPoint)
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
			SetCmdBtnHP(PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
		end
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if TargetObj ~= nil and TargetObj.HP > 0 then
			--XCLOG("OK IN RemoveHPPercentageBuff 1 ... Side == kSideEnemySide")
			if BuffValue < BuffEffectTypeHPPercentageGlobalDownLimit then
				--XCLOG("OK IN RemoveHPPercentageBuff Side == kSideEnemySide1 overrided to " .. BuffEffectTypeHPPercentageGlobalDownLimit)
				BuffValue = BuffEffectTypeHPPercentageGlobalDownLimit 
				--XCLOG("OK IN RemoveHPPercentageBuff Side == kSideEnemySide2" .. BuffValue)
			end
			local nl = math.ceil(TargetObj.InfoTable.hp * (1.0 + BuffValue))
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
		end
	end
end 



function ExecuteHealthPointBuff(Side, Pos)
	--XCLOG("OK IN ExecuteHealthPointBuff Side:" .. Side .. " Pos:" .. Pos)
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
		if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
			local BuffValue = nil
			BuffValue = GetBuffInfo(kBuffEffectTypeHP, Side, Pos)
			if BuffValue ~= 0 then
				--XCLOG("OK IN ExecuteHealthPointBuff 1 ... Side == kSideOurSide")
				local nl = math.ceil((TargetObj.Attrib.HEALTH_POINT + BuffValue) * TargetObj.Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
				local ol = TargetObj.MaxHP
				local nh = int(TargetObj.HP * (nl / ol))
				TargetObj.MaxHP = nl
				TargetObj.HP 	= nh
				SetCmdBtnHP(PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
			end
		end
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
			local BuffValue = nil
			BuffValue = GetBuffInfo(kBuffEffectTypeHP, Side, Pos)
			if BuffValue ~= 0 then
				--XCLOG("OK IN ExecuteHealthPointBuff 1 ... Side == kSideEnemySide")
				local nl = math.ceil((TargetObj.InfoTable.hp + BuffValue) * 1.0)
				local ol = TargetObj.MaxHP
				local nh = int(TargetObj.HP * (nl / ol))
				TargetObj.MaxHP = nl
				TargetObj.HP 	= nh
			end
		end
	end
end 

function RemoveHealthPointBuff(Side, Pos)
	--XCLOG("OK IN RemoveHealthPointBuff")
	local TargetObj = nil
	if Side == kSideOurSide then
		TargetObj = OurTeam[Pos]
		if TargetObj ~= nil and TargetObj.HP > 0 then
			--XCLOG("OK IN RemoveHealthPointBuff 1 ... Side == kSideOurSide")
			local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * TargetObj.Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
			SetCmdBtnHP(PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
		end
	else
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if TargetObj ~= nil and TargetObj.HP > 0 then
			--XCLOG("OK IN RemoveHealthPointBuff 1 ... Side == kSideEnemySide")
			local nl = math.ceil(TargetObj.InfoTable.hp)
			local ol = TargetObj.MaxHP
			local nh = int(TargetObj.HP * (nl / ol))
			TargetObj.MaxHP = nl
			TargetObj.HP 	= nh
		end
	end
end 

-----------------------------------------------
function GetAddBPBuffInfoWithSource(BuffEffectType, Side, Pos)
	--XCLOG("OK IN GetAddBPBuffInfoWithSource.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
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
				if BuffItemInfo.effectType == BuffEffectType  then
					Value = Value + BuffItemInfo.effectValue
					ASide = BuffItems[BuffIterator].ASide
					APos  = BuffItems[BuffIterator].APos
				end
			end
		end
	end
	return Value, ASide, APos
end

function GetDecBPBuffInfoWithSource(BuffEffectType, Side, Pos)
	--XCLOG("OK IN GetDecBPBuffInfoWithSource.. 1 BuffEffectType:" .. BuffEffectType .. " Side:" .. Side .. " Pos:" .. Pos)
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


function ExecuteRestoreBPBuff(Side, Pos)
	--XCLOG("OK IN ExecuteRestoreBPBuff")
	-- ExecuteAddBPBuff()
	-- ExecuteDecBPBuff()
	local TargetObj = nil
	local ASide = 0
	local APos = 0
	local BuffValue = 0
	BuffValue, ASide, APos = GetAddBPBuffInfoWithSource(kBuffEffectTypeRestoreBP, Side, Pos)
	if Side == kSideOurSide then
		--XCLOG("OK IN ExecuteRestoreBPBuff...2" .. tostring(BuffValue))
		TargetObj = OurTeam[Pos]
		if BuffValue > 0 then
			--XCLOG("OK IN ExecuteRestoreBPBuff...3")			
			if TargetObj ~= nil and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddBPBuff RestoreOurBP ...")
				RestoreOurBP2(Pos, BuffValue)
			end
		elseif BuffValue < 0 then
			--XCLOG("OK IN ExecuteRestoreBPBuff...4")	
			if TargetObj ~= nil and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddBPBuff RestoreOurBP ...")
				RestoreOurBP2(Pos, BuffValue)
			end
		end
	elseif Side == kSideEnemySide then
		
		--XCLOG("OK IN ExecuteRestoreBPBuff...5" .. tostring(BattleCurrentIndex) .. "   " .. tostring(Pos) .. "   " .. tostring(BuffValue))
		TargetObj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if BuffValue > 0 then			
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddBPBuff RestoreOurBP ...")
				RestoreEnemyBP2(Pos, tonumber(kSideEnemySide))
			end
		elseif BuffValue < 0 then
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddBPBuff RestoreOurBP ...")
				RestoreEnemyBP2(Pos, BuffValue)
			end
		end
	end
	--XCLOG("OK IN ExecuteRestoreBPBuff...6")
end

function ExecuteAddBPBuff()
	--XCLOG("OK IN ExecuteAddBPBuff")
	local Side = kSideOurSide
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
		BuffValue, ASide, APos = GetAddBPBuffInfoWithSource(kBuffEffectTypeRestoreBP, Side, Pos)
		if BuffValue > 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteAddBPBuff RestoreOurBP ...")
				RestoreOurBP(Pos, int(BuffValue * TargetObj.BP+2))
			end
	    end
		
	end
end

function ExecuteDecBPBuff()
	--XCLOG("OK IN ExecuteDecBPBuff")
	local Side = kSideOurSide
	local TargetObj = nil
	local BuffValue = nil
	local tmpRounds = 0
	local ASide = 0
	local APos = 0
	for Pos = 0, 5 do
		BuffValue, ASide, APos = GetDecBPBuffInfoWithSource(kBuffEffectTypeRestoreBP, Side, Pos)
		if BuffValue < 0 then
			TargetObj = OurTeam[Pos]
			if TargetObj ~= nil and TargetObj.BeingShown == true and TargetObj.HP > 0 then
				--XCLOG("OK IN ExecuteDecBPBuff RestoreOurBP ...")
				RestoreOurBP(Pos, int(BuffValue * TargetObj.BP-2))
			end
	
		end
		
	end
end

-- *************************************************************************************************************
-- Story Mode  Functions ---
-- *************************************************************************************************************
--kBattleStoryModeActionTypeAttack 			= 1
--kBattleStoryModeActionTypeRoleAppear 		= 2
--kBattleStoryModeActionTypeRoleDisappear 	= 3
--kBattleStoryModeActionTypeRoleMoveTo		= 4

StoryModeEnabled = false

BattleStoryModeCallbackEventID 			= 0
BattleStoryModeCallbackEventUserData 	= 0
BattleStoryModeCallbackGroupName 		= ""

StoryModeTimer = nil

StoryModeInProgressActionCount	= 0

--故事模型初始化
function StoryModeInitialization()
	StoryModeTimer = RegistTimerEvent(0.1, StoryModeTimerFunction, nil)
end

function IsInStoryMode()
	return StoryModeEnabled
end

function StoryModeIncreaseInProgressAction()
	--XCLOG("OK IN StoryModeIncreaseInProgressAction ...")
	StoryModeInProgressActionCount = StoryModeInProgressActionCount + 1
end

function StoryModeDecreaseInProgressAction()
	--XCLOG("OK IN StoryModeDecreaseInProgressAction ...")
	StoryModeInProgressActionCount = StoryModeInProgressActionCount - 1
end

function GetStoryModeInProgressAction ()
	return StoryModeInProgressActionCount
end

function HideAnythingNotRelevant()
	MainFrame_BattleFieldFrame_EnemyHPPanel:setHide(true)
	MainFrame_BattleFieldFrame_TopPanel:setHide(true)
    MainFrame_BattleFieldFrame_BattleMenu:setHide(true)
    MainFrame_AutoAttackSwitcher:setHide(true)
    MainFrame_AutoAttackSwitcherImg:setHide(true)
    MainFrame_AutoAttackSwitcherLabel:setHide(true)
end

function ResumeAnythingNotRelevant()
	MainFrame_BattleFieldFrame_EnemyHPPanel:setHide(false)
	MainFrame_BattleFieldFrame_TopPanel:setHide(false)
    MainFrame_BattleFieldFrame_BattleMenu:setHide(false)
    MainFrame_AutoAttackSwitcher:setHide(false)
    MainFrame_AutoAttackSwitcherImg:setHide(false)
    MainFrame_AutoAttackSwitcherLabel:setHide(false)
end

function RoleStandOnOffScreenPoint(RoleObj, Side, PointNum)
	local x, y = OffScreenStandPointToXY(Side, PointNum)
    RoleObj.BaseView:setPosition(x - RoleObj.RoleView.FootPosX, y - RoleObj.RoleView.FootPosY)
end

function OffScreenStandPointToXY(Side, PointNum)
	local x = 0
	local y = 0
	if Side == kSideOurSide then
		x = 800
		y = BattleFieldOurPosition[PointNum].y
	else
		x = -500
		y = BattleFieldEnemyPosition[PointNum].y
	end
	return x, y
end


function SetupBattleStoryModeInfo(BgImgFile)
	--XCLOG("OK IN SetupBattleStoryModeInfo ... ")
	BattleWinEventSendFlag = false
	BattleTotalNum 		= 1
	RoundReset()
	ResetPassiveSkillIndicator()
	GameIsOver = false
	BattleCurrentIndex 	= 0
--	BattleBossWarningSoundID = LoadSoundEffect("audio/battleBg/BossWarning1.mp3")
	CurrentBattleStaticInfoTable  	= nil
	BattleLevelName = ""
	BattleLevelName2 = ""	
--  BattleNormalBackgroundMusic 	= "audio/battleBg/Battle2.mp3"
--	BattleBossBackgroundMusic 		= "audio/battleBg/Battle3.mp3"
	local battleBgImg = ""
	if BgImgFile ~= nil then
		battleBgImg = "png/battle/BattleFieldBg/" .. BgImgFile
	else
		if IsYNMKH4ENPlatform() then
			battleBgImg = "png/battle/BattleFieldBg/intro_01.png"
		else
			battleBgImg = "png/battle/BattleFieldBg/ch2_thunder.png"
		end
	end
	thisGroup:RetainDynamicImage(battleBgImg)
	BattleBackgroundImgLayer:setDynamicImage(battleBgImg)
end

function OnEventEnterBattleStoryMode(is)
	StoryModeEnabled = true
	StoryModeInProgressActionCount			= 0
	BattleStoryModeCallbackEventID 			= is:readInt()
	BattleStoryModeCallbackGroupName		= is:readUTF8()
	local NeedCleanBattleField 				= is:readBool()	
	local NeedHideControlField 				= is:readBool()	
	EnterBattleStoryMode(NeedCleanBattleField, NeedHideControlField)
end

function OnEventLeaveBattleStoryMode(is)
	StoryModeEnabled = false
	DisableTimer(StoryModeTimer)
	BattleStoryModeCallbackEventUserData 	= is:readInt()
	local NeedCleanBattleField 				= is:readBool()
	local EndBattle 						= is:readBool()
	LeaveBattleStoryMode(NeedCleanBattleField, EndBattle)
end

function LogoutFromStoryMode()
	LogoutFlag = true
	StoryModeEnabled = false
	DisableTimer(StoryModeTimer)
	BattleStoryModeCallbackEventUserData 	= 0
	LeaveBattleStoryMode(true, true)
end

function EnterBattleStoryMode(NeedCleanBattleField, NeedHideControlField)
	--XCLOG("OK IN EnterBattleStoryMode ..")
	MainFrame_ControlPanelFrame:setHide(NeedHideControlField)
	if NeedCleanBattleField == true then
		--XCLOG("OK IN EnterBattleStoryMode .. NeedCleanBattleField == true")
		CleanBattleField()
		if BattleLoadFlag == false then
			LoadFXDataFromInputFile()
			BattleLoadFlag = true
		end
		ToggleAttackDropItemAnimation(kOFF)
		SetupBattleStoryModeInfo()
		SetupTopPanel(false)
		SetupProgressPage()
		ResetBuffSystem()
		if NeedHideControlField == false then
			--XCLOG("OK IN EnterBattleStoryMode ... 1")
			SetupCommandButton()
		end
	else
		StopRoundCircle()
	end
	HideBattleSpeedUpView()
	HideAnythingNotRelevant()
	EnableTimer(StoryModeTimer)
end

function LeaveBattleStoryMode(NeedCleanBattleField, EndBattle)
	MainFrame_ControlPanelFrame:setHide(false)
	if NeedCleanBattleField == true then
		CleanBattleField()
	end
	if EndBattle == true then
		
	end
	ResumeAnythingNotRelevant()
	ShowBattleSpeedUpView()
	if LogoutFlag == true then
		LogoutFlag = false
		thisGroup:setHide(true)
		BroadCastGameLogoutEvent(0)
	end
end

function CleanBattleField()
	DeleteOurTeamRoleInstance()
	DeleteEnemyTeamRoleInstance()
end

function OnEventBattleStoryModeAction(is)
	BattleStoryModeCallbackEventUserData = is:readInt()
	local ActionType = is:readInt()
	if ActionType == kBattleStoryModeActionTypeAttack then
		local AttackType 	= is:readInt()
		local AttackSide 	= is:readInt()
		local AttackPos		= is:readInt()
		local TargetPos		= is:readInt()
		TriggerAttackForStoryMode(AttackType, AttackSide, AttackPos, TargetPos)
		
	elseif ActionType == kBattleStoryModeActionTypeRoleAppear then
		local Side			= is:readInt()
		local Pos			= is:readInt()
		local RoleID		= is:readInt()
		local NeedFadeIn	= is:readBool()
		local Index			= is:readInt()
		SetupRoleInfoForStoryMode(Side, Pos, RoleID, Index, NeedFadeIn)
		
	elseif ActionType == kBattleStoryModeActionTypeRoleDisappear then
		local Side			= is:readInt()
		local Pos			= is:readInt()
		KillRoleForStoryMode(Side, Pos)
		
	elseif ActionType == kBattleStoryModeActionTypeRoleMoveTo then
		local Side			= is:readInt()
		local Pos			= is:readInt()
		local NewPosX		= is:readInt()
		local NewPosY		= is:readInt()
		
	elseif ActionType == kBattleStoryModeActionTypeRoleGoIntoPosition then
		local Side			= is:readInt()
		local Pos			= is:readInt()
		local RoleID		= is:readInt()
		local Index			= is:readInt()
		SetupRoleInfoForStoryMode(Side, Pos, RoleID, Index, false, true)
		
	elseif ActionType == kBattleStoryModeActionTypeLoadRole then
		local Side			= is:readInt()
		local Pos			= is:readInt()
		local RoleID		= is:readInt()
		local Index			= is:readInt()
		LoadARoleToStoryModeBackstage(Side, Pos, RoleID, Index)
	end
end

function KillRoleForStoryMode(Side, Pos)
	--XCLOG("OK IN KillRoleForStoryMode ... Side:" .. Side .. " Pos:" .. Pos .. " BattleCurrentIndex:" .. BattleCurrentIndex)
	if Side == kSideEnemySide then
		GoToHellForStoryMode(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].RoleView)
	elseif Side == kSideOurSide then
 		GoToHeavenForStoryMode(OurTeam[Pos].RoleView)
 	end
end

function TriggerAttackForStoryMode(AttackType, Side, Pos, TargetPos)
	--XCLOG("OK IN TriggerAttackForStoryMode ... AttackType:" .. AttackType)
	AttackStoryMode = true
	if Side == kSideOurSide then
		--XCLOG("OK IN TriggerAttackForStoryMode 1 - 1 ... ")
		if AttackType == kActionIDAttack then
			StartOurAttack(AttackType, Pos, TargetPos)
		elseif AttackType == kActionIDBurstAttack then
			if OurTeam[Pos] == nil then
				--XCLOG("OK IN TriggerAttackForStoryMode nil ... ")
			end
			ShowOurBurstAttackCutIn(OurTeam[Pos].RoleView, StartOurAttack, Pos, TargetPos)
		end
	else
		if AttackType == kActionIDAttack then
			TriggerOneEnemyAttack(AttackType, Pos, TargetPos)
		elseif AttackType == kActionIDBurstAttack then
			ShowEnemyBurstAttackCutIn(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos], TriggerOneEnemyAttack, Pos, TargetPos)
		end
	end
end

StoryModeBackstage = {}
StoryModeBackstage[kSideOurSide] = {}
StoryModeBackstage[kSideEnemySide] = {}
function LoadARoleToStoryModeBackstage(Side, Pos, RoleID, Index)
	local obj = nil
	if Side == kSideEnemySide then
		local enemyID = RoleID
		obj 		= {}
		obj.BeingShown				= false
		obj.RoleView				= nil
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. fuck1")
		obj.InfoTable				= EnemyID2StaticInfo(enemyID)
		obj.PortraitRoleName 		= obj.InfoTable.resID	-- resID 负责静态插画
		obj.RoleName				= obj.InfoTable.resID
		obj.RoleAET					= obj.InfoTable.aetId
		obj.AET						= {}
		if obj.RoleAET ~= nil then
			obj.AET[kActionIDAttack]		= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleAET .. "&&attack")
			obj.AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleAET .. "&&burstattack")
		else
			obj.AET[kActionIDAttack]		= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleName .. "&&attack")
			obj.AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleName .. "&&burstattack")
		end
		obj.Name 					= obj.InfoTable.image .. "enemy" .. tostring(Pos)
		obj.DisplayName			= obj.InfoTable.image
		obj.MovesRawTable			= obj.InfoTable.chance
		obj.MovesPatternLen		= #(obj.MovesRawTable)
		obj.MovesWeightTable		= GenerateMovesWeightTable(obj.MovesRawTable)
		obj.MovesTable				= CreateMovesTableForObj()
		obj.CurrentMoveIndex		= 1
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. EnemyTeam : " .. obj.DisplayName)
		obj.Pos 					= Pos
		obj.MaxHP					= obj.InfoTable.hp
		obj.HP						= obj.MaxHP
		obj.Element 				= obj.InfoTable.elementAttr
		obj.DropCard				= nil
		obj.DropItem				= nil
		obj.CriticalRate 			= obj.InfoTable.critRate * 10
		obj.CriticalDmg			= obj.InfoTable.critAddtion / 100 + 1.5
		obj.Speed				= obj.InfoTable.speed
		
		obj.Profession				= 1
		
		obj.HitRate		= 1
		obj.SideStepRate	= 0
		obj.AntiCritical	= 0
		obj.AbsDamage		= 0
		obj.DmgReduce		= 0
		obj.DmgAdd 			= 0
		
		obj.RecuPoint	= 0
		obj.RecuPointAdd = 0
		obj.RecuPointExtra = 0
		
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. fuck2")
		obj.SkillInfo				= SkillID2SkillInfo(obj.InfoTable.skillId)
		obj.BatterNum				= #(obj.SkillInfo.batterWeight)
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. fuck3")
		obj.BigSkillInfo			= SkillID2SkillInfo(obj.InfoTable.bigSkillId)
		obj.BigBatterNum			= 0
		if obj.BigSkillInfo ~= nil then
			obj.BigBatterNum		= #(obj.BigSkillInfo.batterWeight)
		end
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. BattleInfo[i].EnemyInfo[j].BatterNum:" .. obj.BatterNum)
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. BattleInfo[i].EnemyInfo[j].BigBatterNum:" .. obj.BigBatterNum)
		
		obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
		obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, true)
		obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
		obj.RoleView.Pos 	= Pos
		obj.BeingShown		= true
		obj.BuffIconView	= CreateOnRoleBuffImageView(obj.RoleView, kSideEnemySide)
		obj.BaseView:setNeedUpdateZbyUserData(true)
		obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
		
		--if NeedGotoPosition == true then
--			RoleStandOnOffScreenPoint(obj, kSideEnemySide, Pos)
--		else
--			RoleStandOnPoint(obj, kSideEnemySide, Pos)
--		end
		
		--ShowRoleAction(obj.RoleView, kActionIDStandBy)
--		PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
		--for fromPos = 0, 5 do
--			AddDamageParticleFXView(kSideEnemySide, Pos, fromPos, 0, obj.RoleView.FootPosY / 2)
--		end
--		AddTotalDamageParticleFXView(kSideEnemySide, Pos)
--		obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideEnemySide, Pos, 0, 0)
		
		--if NeedGotoPosition == true then
--			StoryModeRoleGotoPosition(kSideEnemySide, obj)
--		else		
--			if NeedFadeIn == true then
--				obj.RoleView.MainView:setAlpha(0)
--				StoryModeFadeInEnemyFighter(Pos)
--			end
--		end
	else	
		local CardInstanceID		= RoleID
		obj = {}
		obj.BeingShown				= false
		obj.RoleView				= nil
		obj.InstanceInfo			= EnemyID2StaticInfo(CardInstanceID)
		obj.Attrib						= {}
		obj.Attrib.ATK_POINT			= obj.InstanceInfo.attack
		obj.Attrib.ATK_ADD				= 1.0
		obj.Attrib.DEF_POINT			= obj.InstanceInfo.defense
		obj.Attrib.DEF_ADD				= 1.0
		obj.Attrib.HEALTH_POINT		= obj.InstanceInfo.hp
		obj.Attrib.HP_ADD				= 1.0
		obj.Attrib.RECU_POINT			= obj.InstanceInfo.resume
		obj.Attrib.RECU_ADD			= 1.0
		obj.Attrib.SPEED				= obj.InstanceInfo.speed
		obj.Attrib.CRITICAL_RATE		= obj.InstanceInfo.critRate
		obj.Attrib.CRITICAL_DMG_ADD	= obj.InstanceInfo.critAddtion + 1.5
		obj.Attrib.HATRED_POINT		= 0
		
		obj.PortraitRoleName 		= obj.InstanceInfo.resID	-- resID 负责静态插画
		obj.RoleName				= obj.InstanceInfo.resID	-- resID2 负责动作资源
		obj.RoleAET					= obj.InstanceInfo.aetId
		obj.AET						= {}
		if obj.RoleAET ~= nil then
			obj.AET[kActionIDAttack]		= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleAET .. "&&attack")
			obj.AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleAET .. "&&burstattack")
		else
			obj.AET[kActionIDAttack]		= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleName .. "&&attack")
			obj.AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. obj.RoleName .. "&&burstattack")
		end
		obj.Name					= obj.InstanceInfo.image .. tostring(6 + 1) .. tostring(Pos)
		obj.DisplayName			= obj.InstanceInfo.image
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. OurTeam RoleID : " .. RoleID)
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. OurTeam : " .. obj.DisplayName)
		obj.Pos					= Pos
		obj.MaxHP					= math.ceil(obj.Attrib.HEALTH_POINT * obj.Attrib.HP_ADD)
		obj.HP						= obj.MaxHP
		obj.MaxBP					= 0
		obj.BP						= 0
		obj.Element				= obj.InstanceInfo.elementAttr
		obj.CriticalRate 			= obj.Attrib.CRITICAL_RATE * 10000
		obj.CriticalDmg			= obj.Attrib.CRITICAL_DMG_ADD
		
		obj.HitRate		= 1
		obj.SideStepRate	= 0
		obj.AntiCritical	= 0
		obj.AbsDamage		= 0
		obj.DmgReduce		= 0
		obj.DmgAdd 			= 0
		obj.Speed			= 0
		
		obj.RecuPoint	= 0
		obj.RecuPointAdd = 0
		obj.RecuPointExtra = 0
		
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. OurTeam CRITICAL_DMG_ADD : " .. obj.CriticalDmg)
		obj.SkillInfo				= SkillID2SkillInfo(obj.InstanceInfo.skillId)
		obj.BatterNum				= #(obj.SkillInfo.batterWeight)
		obj.BigSkillInfo			= SkillID2SkillInfo(obj.InstanceInfo.bigSkillId)
		obj.BigBatterNum			= 0
		obj.BigSkillTargetNum 		= 1
		if obj.BigSkillInfo ~= nil then
			obj.BigBatterNum 		= #(obj.BigSkillInfo.batterWeight)
			obj.BigSkillTargetNum 	= obj.BigSkillInfo.targetNum
		end
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. OurTeam[i].DisplayName:" .. obj.DisplayName .. " OurTeam[i].BatterNum:" .. obj.BatterNum)
		--XCLOG("OK IN SetupRoleInfoForStoryMode .. OurTeam[i].DisplayName:" .. obj.DisplayName .. " OurTeam[i].BigBatterNum:" .. obj.BigBatterNum)	
		
		obj.BaseView		= AddView(BFActionLayer, obj.Name, 0, 0, 0, 0, false, false)
		obj.RoleView 		= CreateRoleView(obj.BaseView, RoleResIDFilter(obj.RoleName), obj.Name, false)
		obj.BaseView:setSize(obj.RoleView.MainView:getWidth(), obj.RoleView.MainView:getHeight())
		obj.RoleView.Pos 	= Pos
		obj.BeingShown		= true
		obj.BuffIconView	= CreateOnRoleBuffImageView(obj.RoleView, kSideOurSide)
		obj.BaseView:setNeedUpdateZbyUserData(true)
		obj.BaseView:setUserDataForUpdateZ(obj.RoleView.FootPosY)
		obj.IsBeast = false
		--if NeedGotoPosition == true then
--			RoleStandOnOffScreenPoint(obj, kSideOurSide, Pos)
--		else
--			RoleStandOnPoint(obj, kSideOurSide, Pos)
--		end
--		ShowRoleAction(obj.RoleView, kActionIDStandBy)
--		PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
--		for fromPos = 0, 5 do
--			AddDamageParticleFXView(kSideOurSide, Pos, fromPos, 0, obj.RoleView.FootPosY / 2)
--		end		
--		AddTotalDamageParticleFXView(kSideOurSide, Pos)
--		
--		obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideOurSide, Pos, 0, 0)
--		
--		
--		if NeedGotoPosition == true then
--			StoryModeRoleGotoPosition(kSideOurSide, obj)
--		else		
--			if NeedFadeIn == true then
--				obj.RoleView.MainView:setAlpha(0)
--				StoryModeFadeInOurFighter(Pos)
--			end
--		end
	end
	--XCLOG("OK IN SetupRoleInfoForStoryMode .. RoleID : " .. RoleID)
	--XCLOG("LoadARoleToStoryModeBackstage Side : " .. Side  .. "," .. " Index " .. Index)
	StoryModeBackstage[Side][Index] = obj
end

function SetupRoleInfoForStoryMode(Side, Pos, RoleID, Index, NeedFadeIn, NeedGotoPosition)
	--XCLOG("OK IN SetupRoleInfoForStoryMode ... Side:" .. Side .. " Pos:" .. Pos .. " ID:" .. RoleID .. " Index:" .. Index)
	if StoryModeBackstage[Side] == nil or StoryModeBackstage[Side][Index] == nil then
		return
	end
	if NeedFadeIn == true then
		IncInProgressActionCount()
	end
	if Side == kSideEnemySide then
		local TmpBattleCurrentIndex = BattleCurrentIndex
		if BattleInfo[TmpBattleCurrentIndex] == nil then
			TmpBattleCurrentIndex 	= 0
			BattleCurrentIndex		= 0
			BattleInfo[TmpBattleCurrentIndex] = {}
			BattleInfo[TmpBattleCurrentIndex].EnemyInfo = {}
		end
	
		BattleInfo[TmpBattleCurrentIndex].EnemyInfo[Pos] = StoryModeBackstage[Side][Index]
		StoryModeBackstage[Side][Index] = nil
		local obj = BattleInfo[TmpBattleCurrentIndex].EnemyInfo[Pos]
		if NeedGotoPosition == true then
			RoleStandOnOffScreenPoint(obj, kSideEnemySide, Pos)
		else
			RoleStandOnPoint(obj, kSideEnemySide, Pos)
		end
		ShowRoleAction(obj.RoleView, kActionIDStandBy)
		PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
		for fromPos = 0, 5 do
			AddDamageParticleFXView(kSideEnemySide, Pos, fromPos, 0, obj.RoleView.FootPosY / 2)
		end
		TargetSelectBtn[Pos]:setHide(true)
		
		obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideEnemySide, Pos, 0, 0)
		
		if NeedGotoPosition == true then
			StoryModeRoleGotoPosition(kSideEnemySide, obj)
		else		
			if NeedFadeIn == true then
				obj.RoleView.MainView:setAlpha(0)
				StoryModeFadeInEnemyFighter(Pos)
			end
		end
	else	
		OurTeam[Pos] = StoryModeBackstage[Side][Index]
		--XCLOG("SetupRoleInfoForStoryMode Pos ... " .. Pos)
		--XCLOG("SetupRoleInfoForStoryMode RoleID ... " .. RoleID)
		
		StoryModeBackstage[Side][Index] = nil
		local obj = OurTeam[Pos]
		if NeedGotoPosition == true then
			--XCLOG("SetupRoleInfoForStoryMode 1 ... ")
			RoleStandOnOffScreenPoint(obj, kSideOurSide, Pos)
		else
			--XCLOG("SetupRoleInfoForStoryMode 2 ... ")
			RoleStandOnPoint(obj, kSideOurSide, Pos)
		end
		--XCLOG("SetupRoleInfoForStoryMode 3 ... ")
		ShowRoleAction(obj.RoleView, kActionIDStandBy)
		--XCLOG("SetupRoleInfoForStoryMode 3 - 1... ")
		PlayRoleAction(obj.RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
		--XCLOG("SetupRoleInfoForStoryMode 3 - 2... ")
		for fromPos = 0, 5 do
			AddDamageParticleFXView(kSideOurSide, Pos, fromPos, 0, obj.RoleView.FootPosY / 2)
		end		
		--XCLOG("SetupRoleInfoForStoryMode 4 ... ")
		obj.MagicSuiteFXBaseView, obj.MagicSuiteFXView = AddMagicSuiteParticleFXView(kSideOurSide, Pos, 0, 0)
		if NeedGotoPosition == true then
			StoryModeRoleGotoPosition(kSideOurSide, obj)
		else
			if NeedFadeIn == true then
				obj.RoleView.MainView:setAlpha(0)
				StoryModeFadeInOurFighter(Pos)
			end
		end
	end
	for fromPos=0,5 do
		AddTotalDamageParticleFXView(kSideOurSide, fromPos)
		AddTotalDamageParticleFXView(kSideEnemySide, fromPos)
	end
end

function StoryModeRoleGotoPosition(side, obj)
	local IsMAAttack = (obj.RoleView.Actions[kActionIDAttack].AttackType == kAttackShowTypeMA)	
	local rv = obj.BaseView
	local role = obj.RoleView
	local sx = rv:getX()
	local sy = rv:getY()
	local tx, ty = StandPointToXY(side, obj.Pos)
	local ex, ey = GetRoleStandOnXY(obj.RoleView, tx, ty)
	local afterFunction = ""
	if side == kSideOurSide then
		afterFunction = "StoryModeRoleGotoPosition1OurSide"
		if IsMAAttack == true then
			HideRoleAction(role, kActionIDStandBy)
			ShowRoleMovingForward(role)
		else
			ShowRoleAction(Role, kActionIDStandBy)
			PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
		end
		obj.BaseView:setPositionTrans(sx, sy, ex, ey, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", afterFunction, obj.Pos, kBattleMainIUGroupID)
	else
		afterFunction = "StoryModeRoleGotoPosition1EnemySide"
		if IsMAAttack == true then
			HideRoleAction(role, kActionIDStandBy)
			ShowRoleMovingForward(role)
		else
			ShowRoleAction(Role, kActionIDStandBy)
			PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
		end
		obj.BaseView:setPositionTrans(sx, sy, ex, ey, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", afterFunction, obj.Pos, kBattleMainIUGroupID)
	end
end

function StoryModeRoleGotoPosition1OurSide(ft, c, ud)
	local obj = OurTeam[ud]
	local Role = obj.RoleView
	local IsMAAttack = (Role.Actions[kActionIDAttack].AttackType == kAttackShowTypeMA)
	if IsMAAttack == true then
		HideRoleMovingForward(Role)
		ShowRoleAction(Role, kActionIDStandBy)
		PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	end
	StoryModeActionDidFinish()
end

function StoryModeRoleGotoPosition1EnemySide(ft, c, ud)
	local obj = BattleInfo[0].EnemyInfo[ud]
	local Role = obj.RoleView
	local IsMAAttack = (Role.Actions[kActionIDAttack].AttackType == kAttackShowTypeMA)
	if IsMAAttack == true then
		HideRoleMovingForward(Role)
		ShowRoleAction(Role, kActionIDStandBy)
		PlayRoleAction(Role, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	end
	StoryModeActionDidFinish()
end

function StoryModeFadeInOurFighter(Pos)
	local v = OurTeam[Pos].RoleView.MainView
	v:setAlphaTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "StoryModeAfterFadeInOurFighter", Pos, kBattleMainIUGroupID)
end

function StoryModeAfterFadeInOurFighter(ft, c, ud)
	DecInProgressActionCount()
end

function StoryModeFadeInEnemyFighter(Pos)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos].RoleView.MainView
	v:setAlphaTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 1.5, 0.0, "", "", "StoryModeAfterFadeInOurFighter", Pos, kBattleMainIUGroupID)
end

function StoryModeAfterFadeInEnemyFighter(ft, c, ud)
	DecInProgressActionCount()
end


LastStoryModeInProgressActionCount = 0
StoryModeInAction = false

function ToggleStoryModeInActionON()
	StoryModeInAction = true
end

function ToggleStoryModeInActionOFF()
	StoryModeInAction = false
end

function GetStoryModeInActionStatus()
	return StoryModeInAction
end

function UpdateStoryModeInActionStatus()
	if StoryModeInProgressActionCount > 0 then
		ToggleStoryModeInActionON()
	end
end

--定时器函数
--
function StoryModeTimerFunction()
--	--XCLOG("OK IN StoryModeTimerFunction ...")
	if GetStoryModeInActionStatus() == true then
--		--XCLOG("OK IN StoryModeTimerFunction ... StoryModeInAction == true")
		if StoryModeInProgressActionCount <= 0 then
--			--XCLOG("OK IN StoryModeTimerFunction ... action finished callback!!")
			ToggleStoryModeInActionOFF()
			StoryModeActionDidFinish()
		end
	else
--		--XCLOG("OK IN StoryModeTimerFunction ... StoryModeInAction == false")
		if LastStoryModeInProgressActionCount <= 0 and StoryModeInProgressActionCount > 0 then
--			--XCLOG("OK IN StoryModeTimerFunction ... Start Action!")
			ToggleStoryModeInActionON()
		end
	end
	LastStoryModeInProgressActionCount = StoryModeInProgressActionCount
end

function StoryModeActionDidFinish()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(thisGroup:getID())
    local bis = OutputStreamToInputStream(bos)
	sendEvent(BattleStoryModeCallbackEventID, bis, BattleStoryModeCallbackGroupName)
end

function GoToHellForStoryMode(RoleInstance)
	--XCLOG("OK IN GoToHellForStoryMode ...Pos:" .. RoleInstance.Pos)
	local v = RoleInstance.MainView
	if v:isHide() == true then
		--XCLOG("OK IN GoToHellForStoryMode ...RETURN !!! Pos:" .. RoleInstance.Pos)
		return
	end
	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	PauseRoleAction(RoleInstance, kActionIDStandBy)
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.7, 0.0, "", "GoToHellTrans1ForStoryMode", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 1.8, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.7, 0.0, "", "GoToHellTrans2ForStoryMode", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.7, 0.0, "", "GoToHellTrans3ForStoryMode", "AfterGoToHellForStoryMode", Pos, kBattleMainIUGroupID)
end

function GoToHellTrans1ForStoryMode(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleX(c)
end

function GoToHellTrans2ForStoryMode(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setRenderScaleY(c)
end

function GoToHellTrans3ForStoryMode(ft, c, ud)
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].RoleView.MainView
	v:setAlpha(c)
end

function AfterGoToHellForStoryMode(ft, c, ud)
	--XCLOG("OK IN AfterGoToHellForStoryMode ...ud:" .. ud)
	DecInProgressActionCount()
	local v = BattleInfo[BattleCurrentIndex].EnemyInfo[ud].BaseView
	v:setHide(true)
	local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[ud]
	DeleteRole(obj.BaseView, obj.RoleView)
	obj.BaseView:deleteAllSubView()
	BFActionLayer:deleteSubView(obj.BaseView:getTag())
	BattleInfo[BattleCurrentIndex].EnemyInfo[ud] = nil
end

function GoToHeavenForStoryMode(RoleInstance)
	--XCLOG("OK IN GoToHeavenForStoryMode ...")
	local v = RoleInstance.MainView
	if v:isHide() == true then
		return
	end

	v:setRenderScaleAnchor(ANCHOR_BOTTOM)
	IncInProgressActionCount()
	local Pos = RoleInstance.Pos
	PauseRoleAction(RoleInstance, kActionIDStandBy)
	OurTeam[Pos].BeingShown = false
	v:setValueTrans(1.0, 0.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3.0, 0.0, "", "GoToHeavenTrans1ForStoryMode", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(1.0, 2.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3.0, 0.0, "", "GoToHeavenTrans2ForStoryMode", "", Pos, kBattleMainIUGroupID)
	v:setValueTrans(255, 0,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3.0, 0.0, "", "GoToHeavenTrans3ForStoryMode", "AfterGoToHeavenForStoryMode", Pos, kBattleMainIUGroupID)
	DeleteBuffByPos(kSideOurSide, Pos)
end

function GoToHeavenTrans1ForStoryMode(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setRenderScaleX(c)
end

function GoToHeavenTrans2ForStoryMode(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setRenderScaleY(c)
end

function GoToHeavenTrans3ForStoryMode(ft, c, ud)
	local v = OurTeam[ud].RoleView.MainView
	v:setAlpha(c)
end

function AfterGoToHeavenForStoryMode(ft, c, ud)
	--XCLOG("OK IN AfterGoToHeavenForStoryMode ... ud:" .. ud)
	DecInProgressActionCount()
	local v = OurTeam[ud].BaseView
	v:setRenderScaleX(1.0)
	v:setRenderScaleY(1.0)
	v:setAlpha(255)
	v:setHide(true)
	local obj = OurTeam[ud]
	DeleteRole(obj.BaseView, obj.RoleView)
	obj.BaseView:deleteAllSubView()
	BFActionLayer:deleteSubView(obj.BaseView:getTag())
	OurTeam[ud] = nil
end

-- *************************************************************************************************************
-- Dynamic Command Button Indicator  Functions ---
-- *************************************************************************************************************

DynamicCmdBtnIndicatorStartTime = 0

DynamicCmdBtnIndicatorShowType = kDynamicCmdBtnIndicatorShowTypeNone
kDynamicCmdBtnIndicatorShowTypeNone 	= 0
kDynamicCmdBtnIndicatorShowTypeNormal 	= 1
kDynamicCmdBtnIndicatorShowTypeBurst 	= 2

DynamicCmdBtnIndicatorDelayThreshold = 2000

DynamicCmdBtnIndicatorIsEnabled = true

--初始化DynamicCmdBtnIndicatorStartTime
function DynamicCmdBtnIndicatorInit()
	DynamicCmdBtnIndicatorStartTime = 0
end

function ToggleDynamicCmdBtnIndicatorON()
	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= AutoAttackEnableUserLevel then
		DynamicCmdBtnIndicatorIsEnabled = false
	else
		DynamicCmdBtnIndicatorIsEnabled = true
	end
	return DynamicCmdBtnIndicatorIsEnabled
end

function ToggleDynamicCmdBtnIndicatorOFF()
	if DynamicCmdBtnIndicatorShowType ~= kDynamicCmdBtnIndicatorShowTypeNone then
		HideCmdBtnIndicators()
	end
	DynamicCmdBtnIndicatorIsEnabled = false
end

function SetDynamicCmdBtnIndicatorDelayThreshold(value)
	DynamicCmdBtnIndicatorDelayThreshold = value
end

function ResetDynamicCmdBtnIndicatorTime()
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		return
	end
	DynamicCmdBtnIndicatorStartTime = getCurrTimeMSec()
	DynamicCmdBtnIndicatorShowType 	= kDynamicCmdBtnIndicatorShowTypeNone
end

function CheckDynamicCmdBtnIndicator()
	if DynamicCmdBtnIndicatorIsEnabled == false then
		return
	end
	if AutomaticControlIsEnabled == true then
		return
	end
	if IsInTutorial() and GuideStep == GUIDE_BATTLE_FIRST then
		return
	end
	if DynamicCmdBtnIndicatorShowType == kDynamicCmdBtnIndicatorShowTypeNormal or DynamicCmdBtnIndicatorShowType == kDynamicCmdBtnIndicatorShowTypeBurst then
		return
	end
	local timeNow = getCurrTimeMSec()
	if (timeNow - DynamicCmdBtnIndicatorStartTime) >= DynamicCmdBtnIndicatorDelayThreshold then
		--XCLOG("OK IN CheckDynamicCmdBtnIndicator... ShowCmdBtnIndicators...")
		DynamicCmdBtnIndicatorShowType = ShowCmdBtnIndicators()
	end
end

function HideCmdBtnIndicators()
	--XCLOG("OK IN HideCmdBtnIndicators...")
	for i = kPosition0, kPosition5 do
		DynamicCmdBtnIndicatorShowType 	= kDynamicCmdBtnIndicatorShowTypeNone
--		HideNormalIndicator(i)
		HideBurstIndicator(i)
	end
end

function HideCmdBtnBurstIndicator(CmdSlotID)
	--XCLOG("OK IN HideCmdBtnBurstIndicator .. CmdSlotID:" .. CmdSlotID)
	HideBurstIndicator(CmdSlotID)
	DynamicCmdBtnIndicatorShowType 	= kDynamicCmdBtnIndicatorShowTypeNone
end

function HideCmdBtnNormalIndicator(CmdSlotID)
	--XCLOG("OK IN HideCmdBtnNormalIndicator .. ")
	HideNormalIndicator(CmdSlotID)
end

function ShowCmdBtnBurstIndicator(CmdSlotID)
	do return end
	--XCLOG("OK IN ShowCmdBtnBurstIndicator .. CmdSlotID:" .. CmdSlotID)
	ShowBurstIndicator2Sec(CmdSlotID)
	ShowBPballIndicatorPosX(CmdSlotID)
	DynamicCmdBtnIndicatorShowType = kDynamicCmdBtnIndicatorShowTypeBurst
end

function ShowCmdBtnIndicators()
	--XCLOG("OK IN ShowCmdBtnIndicators...")
	local Pos = 0
	local NormalCmdIndex = -1
	local obj = nil
	for i = kPosition0, kPosition5 do
		Pos = CmdIndexToPos(i)
		obj = OurTeam[Pos]
		if obj ~= nil and obj.BeingShown == true and obj.MaxBP > 0 and obj.BP == obj.MaxBP and CommandBtnState[i] == kCmdBtnStateEnabled then
			if NormalCmdIndex < 0 then
				NormalCmdIndex = i
			end
			if obj.BaseInfo.talent >= 11 then
				--ShowBurstIndicator2Sec(i)
				--XCLOG("OK SHOW IN ShowCmdBtnIndicators() FUCK")
				ShowBPballIndicatorPosX(i)
				return kDynamicCmdBtnIndicatorShowTypeBurst
			end
		end
	end
	if NormalCmdIndex >= 0 then
		ShowBurstIndicator2Sec(NormalCmdIndex)
		ShowBPballIndicatorPosX(NormalCmdIndex)
		return kDynamicCmdBtnIndicatorShowTypeBurst
	end
	
	for i = kPosition0, kPosition5 do
		Pos = CmdIndexToPos(i)
		obj = OurTeam[Pos]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true and CommandBtnState[i] == kCmdBtnStateEnabled then
			--ShowNormalIndicator2Sec(i)
			if HasSlidedInCurrentRound() == false then
				ShowSlideIndicator()
				break
			end
		end
	end
	return kDynamicCmdBtnIndicatorShowTypeNormal 
end






-- *************************************************************************************************************
-- Hatred Point  Functions ---
-- *************************************************************************************************************
HatredFXViewTable = nil
HatredTmpTable = nil
--仇恨系统初始化
function HatredInitialization()
	ResetHatredFXViewTable()
	ClearHatredTable()
end
--重置仇恨系统
function ResetHatredFXViewTable()
	HatredFXViewTable = nil
	HatredFXViewTable = {}
	HatredFXViewTable[kSideOurSide] = {}
	HatredFXViewTable[kSideEnemySide] = {}
	for i = 0, 5 do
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
--清空仇恨表
function ClearHatredTable()
	HatredTable = nil
	HatredTable = {}
	HatredTable[kSideOurSide] 	= {}
	HatredTable[kSideEnemySide] = {}
	for i = 1, 6 do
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
	for i = 1, 6 do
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
	for i = 1, 6 do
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
	
	for i = 1, 6 do
		--XCLOG("OK IN SetHatredTable ... result:" .. i .. "  Pos:" .. HatredTmpTable[Side][i].Pos .. " HatredPoint:" .. HatredTmpTable[Side][i].Hatred)
	end
end

function UpdateHatredTable(Side)
	--XCLOG("OK IN UpdateHatredTable  SIDE:" .. Side)
	local t 	= HatredTable[Side]
	local it 	= nil
	local tt 	= HatredTmpTable[Side]
	local itt	= nil
	local p 	= -1
	for c = 1, 6 do
		if HatredTable[Side][c] ~= nil then
			HatredTable[Side][c].Pos = nil
			HatredTable[Side][c].Pos = {}
			HatredTable[Side][c].Hatred = -999999
		end
	end
	for i = 1, 6 do
		itt = tt[i]
		p = itt.Pos
		if p >= 0 then
			for j = 1, 6 do
				it = t[j]
				if itt.Hatred >= it.Hatred then
					HatredTable[Side][j].Hatred = itt.Hatred
					table.insert(HatredTable[Side][j].Pos, p)
					break
				end
			end
		end
	end
	
	for i = 1, 6 do
		--XCLOG("OK IN UpdateHatredTable ... result  i:" .. i .. "   HatredPoint:" .. HatredTable[Side][i].Hatred)
		local n = #(HatredTable[Side][i].Pos)
		for j = 1, n do
			--XCLOG("OK IN UpdateHatredTable ... result     HatredPoint:" .. HatredTable[Side][i].Hatred .. " has position:" .. HatredTable[Side][i].Pos[j])
		end
	end
end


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
		ot = BattleInfo[BattleCurrentIndex].EnemyInfo
		return
	end
	for i = 1, 6 do
		pt = ht[i].Pos
		pl = #pt
		for j = 1, pl do
			p = pt[j]
			obj = ot[p]
			if obj ~= nil and obj.BeingShown == true then
				h = ht[i].Hatred
				if h > 100 and h <= 200 then
					fxn = HatredFXTable[6]
				elseif h > 200 then
					fxn = HatredFXTable[1]
				else
					fxn = ""
				end
				--XCLOG("OK IN UpdateHatredParticleFX .. SIDE:" .. Side .. " Pos:" .. p .. " FX:" .. fxn .. " h:" .. tostring(h)) 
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
					HatredFXViewTable[Side][p].name = fxn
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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

function AddEnemyBurstAttackIndicatorParticleFXView(side, pos, OffsetX, OffsetY)
	local objRoleBaseView 	= nil
	local obj				= nil
	local roleInstance		= nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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
    fx:setHide(false)
    fx:setParticleAciton("bosspan")
	fx:setParticleLoop(-1)
    bv:setRenderScaleAnchor(ANCHOR_TOPLEFT)
    bv:setRenderScaleY(0.26)
    bv:setZIndex(-100)
    objRoleBaseView:sortByZIndex()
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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
	--XCLOG("OK IN TurnOnMagicSuiteParticleFX .. SIDE:" .. side .. " pos:" .. pos .. " fx:" .. fx)
	local obj = nil
	if side == kSideOurSide then
		obj = OurTeam[pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
	end
	obj.MagicSuiteFXBaseView:setHide(false)
	obj.MagicSuiteFXView:setHide(false)
	obj.MagicSuiteFXView:setParticleAciton(fx)
	obj.MagicSuiteFXView:setParticleLoop(-1)
end



-- *************************************************************************************************************
-- Main Touch Event  Functions ---
-- *************************************************************************************************************

kGestureTypeNone			= 0
kGestureTypeTAP 			= 1
kGestureTypeSWIPEUP 		= 2
kGestureTypeSWIPEDOWN 		= 3
kGestureTypeSWIPELEFT 		= 4
kGestureTypeSWIPERIGHT 		= 5
kGestureTypeHOLD			= 6
kGestureTypeRELEASE			= 7
    
T 	= nil
TL 	= 0
TT	= nil
TC	= 0
TP  = nil
TPI = 0
THold = false


function BattleUIMainTouchEventInit()
	T 		= {}
	TP 		= {}
	for i = 1, 500 do
		TP[i] = {}
		TP[i].x = 0
		TP[i].y = 0
		TP[i].i = 0
	end
	TPI 	= 0
	TT 		= RegistTimerEvent(0, TTF, "FT")
	FillMainTouchTable()
end

function EnableBattleUIMainTouchTimer()
	EnableTimer(TT)
	TC = 0
end

function DisableBattleUIMainTouchTimer()
	DisableTimer(TT)
	TC = 0
end

function RecT(x, y, i)
	TPI = TPI + 1
	if TPI > 500 then
		TPI = 500
	end
	TP[TPI].x = x
	TP[TPI].y = y
	TP[TPI].i = i
end

function ResetTP()
	TPI = 0
end

function FillMainTouchTable()
--	t = nil; 	t = {};		t.x = 0; 	t.y = 0; 	t.w = 0; 	t.h = 0; 	t.b = nil; 	t.f = nil;  table.insert(T, t);	-- xxx  
--	t.m = 0  model="down",   t.m = 1 model="up"

	local t = nil
	t = nil; 	t = {}; 	t.x = 5; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 0; 	t.f = E1; 	t.m = 1;	t.r = 0;	table.insert(T, t);	-- commandbtn0
	t = nil; 	t = {};		t.x = 110; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 1; 	t.f = E1; 	t.m = 1;	t.r = 0; 	table.insert(T, t);	-- commandbtn1
	t = nil; 	t = {};		t.x = 215; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 2; 	t.f = E1;	t.m = 1;	t.r = 0;  	table.insert(T, t);	-- commandbtn2
	t = nil; 	t = {};		t.x = 322; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 3; 	t.f = E1;	t.m = 1;	t.r = 0;  	table.insert(T, t);	-- commandbtn3
	t = nil; 	t = {};		t.x = 427; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 4; 	t.f = E1;	t.m = 1;	t.r = 0;  	table.insert(T, t);	-- commandbtn4
	t = nil; 	t = {};		t.x = 532; 	t.y = 0; 	t.w = 103; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = 5; 	t.f = E1;	t.m = 1;	t.r = 0;  	table.insert(T, t);	-- commandbtn5      
	
	t = nil; 	t = {};		t.x = 0; 	t.y = 0; 	t.w = 640; 	t.h = 183;	t.X = t.x+t.w;	t.Y = t.y+t.h; 	t.d = -1; 	t.f = ENull;	t.m = 0;	t.r = 0;  	table.insert(T, t);	-- stub, for removing "if"
	TL = #(T)
end

function E1(t, gt)	-- command btn
	--XCLOG("OK IN e1 ... gt:" .. gt)
	if gt == kGestureTypeSWIPERIGHT then
		E1Aux(0)
		return
	elseif gt == kGestureTypeSWIPELEFT then
		E1Aux(1)
		return
	end
	local i = t.d
	if CommandBtnState[i] == kCmdBtnStateEnabled then	
		if gt == kGestureTypeTAP then
			OnPressCommandButton(CommandBtn[i])
		elseif gt == kGestureTypeSWIPEUP then
			OnSwipeUpCommandButton(CommandBtn[i])
		elseif gt == kGestureTypeHOLD then
			OnHoldCommandButton(CommandBtn[i])
		end
	elseif gt == kGestureTypeRELEASE then
		OnReleaseCommandButton(CommandBtn[i])
	end
end

function E1Aux(Dir)
	local delay = 0
	--XCLOG("OK IN E1Aux ... HideSlideIndicator")
	SetSlideIndicatorRoundFlag(true)
	HideSlideIndicator()
	if Dir == 0 then
		for i = kPosition0, kPosition5 do
			if OurTeam[i] ~= nil and CommandBtnState[i] == kCmdBtnStateEnabled then
				MainFrame:setDelayEvent(delay, "E1Aux1", i, kBattleBurstAttackCutInIUGroupID)
				delay = delay + 0.03
			end 
		end
	else
		for i = kPosition5, kPosition0, -1 do
			if OurTeam[i] ~= nil and CommandBtnState[i] == kCmdBtnStateEnabled then	
				MainFrame:setDelayEvent(delay, "E1Aux1", i, kBattleBurstAttackCutInIUGroupID)
				delay = delay + 0.03
			end 
		end
	end
end

function E1Aux1(ft, c, ud)
	OnPressCommandButton(CommandBtn[ud])
end

function TD(x, y)
	local t = nil
	--XCLOG("OK IN TD X:" .. x .. " Y:" .. y  .. " TL:" .. TL)
	for i = 1, TL do
		t = T[i]
		--XCLOG("OK IN TD i:" .. i .. " t.d:" .. tostring(t.d))
		if FastRectIncludePoint(t.x, t.y, t.X, t.Y, x, y) then
			return i
		end
	end
	return TL
end

function ENull()

end

function FastRectIncludePoint(x, y, X, Y, u, v)
	return x < u and u < X and y < v and v < Y
end

function TTF(ft)
	TC = TC + ft
	if THold == false and TPI > 0 and TC > 0.2 then
		THold 	= true
		local t = T[TP[1].i]
		t.f(t, kGestureTypeHOLD)
	end
end

function MTClick(self, x, y)
	--XCLOG("OK IN MTClick ... x:" .. x .. " y:" .. y)
	if TPI > 0 then
		return
	end
	if x == 0 and y == 0 then
		return
	end
	--XCLOG("OK IN MTClick   X:" .. tostring(x) .. " Y:" .. tostring(y))
	
	local i = TD(x, y)
	local t = T[i]
	if t.m == 0 then
		t.f(t)
		ResetTP()
	else
		EnableBattleUIMainTouchTimer()
		RecT(x, y, i)
	end
end

function MTMove(self, x, y)
	if TPI <= 0 then
		return
	end
	if x == 0 and y == 0 then
		return
	end
	local i = TD(x, y)
	RecT(x, y, i)
end

function MTEnd(self, x, y)
	if TPI <= 0 then
		return
	end
	--XCLOG("OK IN MTEnd   X:" .. tostring(x) .. " Y:" .. tostring(y))
	local i = TD(x, y)
	RecT(x, y, i)
	
	local t = T[TP[1].i]
	if t ~= nil then
		t.f(t, GestureRecognize(t))
		if THold == true then
			t.f(t, kGestureTypeRELEASE)
			THold = false
		end
	end
	DisableBattleUIMainTouchTimer()
	ResetTP()
end

function FilteringTP()
	local s = nil
	for i = 1, TPI do
		s = TP[i]
		if s.y > 183 and s.y < 594 then
			s.y = 0
		end
--		--XCLOG("OK IN FilteringTP ... x:" .. s.x .. " y:" .. s.y)
	end
end


function GestureRecognize(t)
	FilteringTP()
	local gt = kGestureTypeTAP
	--XCLOG("OK IN GestureRecognize ... TPI:" .. TPI)
	if TPI >= 4 then
		local sp = int(TPI/2)
		local s = TP[sp]
		local S = nil
		local y = s.y
		local Y = TP[TPI].y
		local x = s.x
		local X = TP[TPI].x
		--XCLOG("OK IN GestureRecognize ... x:" .. x .. " X:" .. X)
		--XCLOG("OK IN GestureRecognize ... y:" .. y .. " Y:" .. Y)
		if X - x > 20 then
			--XCLOG("OK IN GestureRecognizing  kGestureTypeSWIPERIGHT..")
			local swipe_right_test_flag = true
			local fault_count = 0
			for i = sp, TPI do
				S = TP[i]
				--XCLOG("OK IN GestureRecognize ... i:" .. i .. " sx:" .. s.x ..  " SX:" .. S.x)
				if S.x < s.x then
					--XCLOG("OK IN GestureRecognize failed ... i:" .. i .. " sy:" .. s.y ..  " SY:" .. S.y)
					fault_count = fault_count + 1
					if (fault_count > 5) then
						swipe_right_test_flag = false
						break
					end
				end
				s = S
			end
			if swipe_right_test_flag == true then
				gt = kGestureTypeSWIPERIGHT
				if (IsInTutorial() == true and BattleCurrentIndex == 1 and GetTutorialEventCounter() >= kBattleTutorialStep_Battle1_4) then
					HideSlideIndicator()
				end
				--XCLOG("OK IN GestureRecognize ... kGestureTypeSWIPERIGHT") 
			end
		elseif x - X > 20 then
			--XCLOG("OK IN GestureRecognizing  kGestureTypeSWIPELEFT..")
			local swipe_left_test_flag = true
			local fault_count = 0
			for i = sp, TPI do
				S = TP[i]
				--XCLOG("OK IN GestureRecognize ... i:" .. i .. " sx:" .. s.x ..  " SX:" .. S.x)
				if S.x > s.x then
					--XCLOG("OK IN GestureRecognize failed ... i:" .. i .. " sy:" .. s.y ..  " SY:" .. S.y)
					fault_count = fault_count + 1
					if (fault_count > 5) then
						swipe_left_test_flag = false
						break
					end
				end
				s = S
			end
			if swipe_left_test_flag == true then
				gt = kGestureTypeSWIPELEFT
				--XCLOG("OK IN GestureRecognize ... kGestureTypeSWIPELEFT") 
			end
		--elseif y - Y > 20 then
--			--XCLOG("OK IN GestureRecognizing  kGestureTypeSWIPEUP..")
--			local swipe_up_test_flag = true
--			for i = sp, TPI do
--				S = TP[i]
--				--XCLOG("OK IN GestureRecognize ... i:" .. i .. " sx:" .. s.x ..  " SX:" .. S.x)
--				if S.y > s.y then
--					--XCLOG("OK IN GestureRecognize ...failed  i:" .. i .. " sy:" .. s.y ..  " SY:" .. S.y)
--					swipe_up_test_flag = false
--					break
--				end
--				s = S
--			end
--			if swipe_up_test_flag == true then
--				gt = kGestureTypeSWIPEUP
--				--XCLOG("OK IN GestureRecognize ... kGestureTypeSWIPEUP") 
--			end
		end
	end
	local gr = t.r
	if gr ~= kGestureTypeNone then
		if gr ~= gt then
			return kGestureTypeNone
		end
	end
	return gt
end

function MTGestureRestrictTAP(i)
	T[i].r = kGestureTypeTAP
end

function MTGestureRestrictSWIPEUP(i)
	T[i].r = kGestureTypeSWIPEUP
end

function MTGestureRestrictNone(i)
	T[i].r = kGestureTypeNone
end

function MTGestureRestrictSWIPERIGHT(i)
	T[i].r = kGestureTypeSWIPERIGHT
end






-- *************************************************************************************************************
-- Battle Statistics  Functions ---
-- *************************************************************************************************************

BattleStatsInfo = nil
--战斗统计初始化
function BattleStatsInit()
	BattleStatsReset()
end

--重置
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

function BattleStatsSerialize()
	local r1 = "{"
	local r2 = "{"
	local o = nil
	for i = 0, 4 do
		o = OurTeam[i]
		if o ~= nil then
			r1 = r1 .. "\"" .. tostring(o.InstanceInfo.id) .. "\":" .. tostring(BattleStatsGetAtkPoint(kSideOurSide, i))
		else
			r1 = r1 .. "\"0\":0"
		end
		if i ~= 4 then
			r1 = r1 .. ","
		end
	end
	
	if OurTeam[5] ~= nil then
		r2 = r2 .. "\"FriendUID\":" .. tostring(FriendUID) .. ", \"AP\":" .. tostring(BattleStatsGetAtkPoint(kSideOurSide, 5))
	end
	
	r1 = r1 .. "}"
	r2 = r2 .. "}"
	--XCLOG("OK IN BattleStatsSerialize ... R1:" .. tostring(r1) .. " R2:" .. r2)
	return r1, r2
end


-- *************************************************************************************************************
-- Elements Battle Special Functions ---
-- *************************************************************************************************************

ElementAddtionAttack = 1;
ElementAddtionDamage = 1;
CurrentBattleElement = -1;

function TurnOnElementAddtion()
	ElementAddtionAttack = 5
	ElementAddtionDamage = 0.2
	CurrentBattleElement = GetCurrentBattleElement()
end

function TurnOffElementAddtion()
	ElementAddtionAttack = 1
	ElementAddtionDamage = 1
	CurrentBattleElement = -1
end

function GetElementAddtionAttack(element)
	if element == CurrentBattleElement then
		return ElementAddtionAttack
	else
		return 1.0
	end
end

function GetElementAddtionDamage(element)
	if element == CurrentBattleElement then
		return ElementAddtionDamage
	else
		return 1.0
	end
end

function GetCurrentBattleElement()
	return GetCurrentDayBattleElementByServerTime()
end






-- ************************************************************************************************************************************
-- Enemy Moves SEGMENT 
-- ************************************************************************************************************************************

kEnemyMovesTypeNone			= 0
kEnemyMovesTypeATK 			= 1
kEnemyMovesTypeBURST 		= 2
kEnemyMovesTypeWILD 		= 3
kEnemyMovesTypeEXPLODE 		= 4
kEnemyMovesTypeINVISIBLE 	= 5
kEnemyMovesTypeSUMMON 		= 6

function CreateMovesTableForObj()
	local t = {}
	return t
end

function GenerateMovesWeightTable(MovesRawTable)
	local t = {}
	local MovesPatternLen = #(MovesRawTable)
	for i = 1, MovesPatternLen do
		t[i] = {}
		t[i].a = {}			--  a表是必出的招数 配置中概率权重配成0的
		t[i].w = {}			--  w表是权重配置转换后的表 便于进行权重匹配 
		local moveItemsArray 	= MovesRawTable[i]
		local moveItemsArrayLen = #(moveItemsArray)
		local moveItem 			= nil
		local moveItemType 		= 0
		local moveItemWeight 	= 0
		local totalWeight		= 0
		for j = 1, moveItemsArrayLen do
			moveItem 		= moveItemsArray[j]
			moveItemType 	= int(moveItem / 1000)
			moveItemWeight 	= int(moveItem % 1000)
			if moveItemWeight > 0 then
				totalWeight = totalWeight + moveItemWeight
				local ti = {}
				ti.mt = moveItemType		-- 招式类型
				ti.w  = moveItemWeight		-- 权重
				ti.wc = totalWeight			-- 累计到当前的权重, 也是用于权重匹配的比较节点
				table.insert(t[i].w, ti)
			else
				table.insert(t[i].a, moveItemType)
			end
		end
		t[i].tw = totalWeight -- 累计出来的整体权重
	end
	return t
end

function DecideObjNewMoves(RoleObj, NewRound)
	if RoleObj.MovesPatternLen <= 0 then
		--XCLOG("OK IN DecideObjNewMoves ... EARLY RETURNED.   ROLE:" .. tostring(RoleObj.Name) .. " Round:" .. tostring(NewRound))
		return
	end
	
	local decidedTable = {}
	local i = int(NewRound % RoleObj.MovesPatternLen)
	local tItem = RoleObj.MovesWeightTable[i + 1]
	local aLen = #(tItem.a)
	for j = 1, aLen do
		table.insert(decidedTable, tItem.a[j])
	end
	
	local RandomPointer = randNum(tItem.tw)
	local wLen = #(tItem.w)
	for i = 1, wLen do
		if RandomPointer < tItem.w[i].wc then
			table.insert(decidedTable, tItem.w[i].mt)
			break
		end
	end
	--XCLOG("OK IN DecideObjNewMoves ... ROLE:" .. tostring(RoleObj.Name) .. " Round:" .. tostring(NewRound) .. " decideTableLength:" .. #(decidedTable))
	table.insert(RoleObj.MovesTable, decidedTable)	
end




function StartEnemyMove()
	local obj 				= nil
	local moveType 			= kEnemyMovesTypeNone
	local attackType 		= kActionIDAttack
	local currentMoveIndex 	= 0
	local currentMovesTable = nil
	local moveItemsArray	= nil
	local moveItemsArrayLen = 0
	local chanceDataTable 	= nil
	local chanceDataItem	= nil
	local enemyType			= nil
	for i = 0, 5 do
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
		if obj ~= nil and obj.HP > 0 and obj.BeingShown == true then
			enemyType = obj.InfoTable.enemyType
			if IsInAllianceBattle() == true and enemyType == 4 then
				StartBossMoveAllianceBattle(obj)
				DecreaseEnemyTeamAction()
			else
					currentMoveIndex 	= obj.CurrentMoveIndex
					--XCLOG("OK IN StartEnemyMove .. Pos:" .. i .. " currentMoveIndex:" .. tostring(currentMoveIndex))
					currentMovesTable 	= obj.MovesTable
					moveItemsArray		= currentMovesTable[currentMoveIndex]
					chanceDataTable		= obj.InfoTable.chanceData
					-- --XCLOG("TRACE_BIGSKILL StartEnemyMove PICK"
					-- 	.. " pos:" .. tostring(i)
					-- 	.. " name:" .. tostring(obj.Name)
					-- 	.. " displayName:" .. tostring(obj.DisplayName)
					-- 	.. " enemyType:" .. tostring(obj.InfoTable and obj.InfoTable.enemyType)
					-- 	.. " bigSkillId:" .. tostring(obj.InfoTable and obj.InfoTable.bigSkillId)
					-- 	.. " currentMoveIndex:" .. tostring(currentMoveIndex)
					-- 	.. " movesPatternLen:" .. tostring(obj.MovesPatternLen)
					-- 	.. " moveItemsArray:" .. tostring(json4lua_encode(moveItemsArray))
					-- 	.. " movesTable:" .. tostring(json4lua_encode(currentMovesTable))
					-- 	.. " chance:" .. tostring(json4lua_encode(obj.InfoTable and obj.InfoTable.chance)))
					if moveItemsArray ~= nil and chanceDataTable ~= nil then
					moveItemsArrayLen = #(moveItemsArray)
					--XCLOG("OK IN StartEnemyMove .. moveItemsArrayLen:" .. moveItemsArrayLen)
					for j = 1, moveItemsArrayLen do
						moveType 		= moveItemsArray[j]
						--XCLOG("OK IN StartEnemyMove .. j:" .. j .. " moveType:" .. tostring(moveType))
						chanceDataItem 	= chanceDataTable[moveType]
						if moveType ~= nil and chanceDataItem ~= nil then
							ExecuteEnemyMove(obj, moveType, chanceDataItem)
						end
					end
					DecreaseEnemyTeamAction()
					DecideObjNewMoves(obj, #(currentMovesTable))
					
					if enemyType == 3 or enemyType == 2 then
						ToggleEnemyBurstAttackIndicator(obj, currentMovesTable[currentMoveIndex + 1])
					end
					local tf = HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeDIZZY)
					local tf2 = HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSLEEP)
					--XCLOG("OK IN StartEnemyMove tf:" .. tostring(tf))
					if tf == 0 and tf2 == 0 then
						--XCLOG("OK IN StartEnemyMove .. branch!!! in obj.CurrentMoveIndex + 1 ")
						obj.CurrentMoveIndex = obj.CurrentMoveIndex + 1
					end
				end
			end
		end
	end
end

function ToggleEnemyBurstAttackIndicator(obj, moveItemsArray)
	if obj == nil or moveItemsArray == nil or obj.BurstAttackIndicator == nil then
		return
	end
	local moveItemsArrayLen = #(moveItemsArray)
	--XCLOG("OK IN ToggleEnemyBurstAttackIndicator .. moveItemsArrayLen:" .. moveItemsArrayLen)
	for j = 1, moveItemsArrayLen do
		moveType 		= moveItemsArray[j]
		--XCLOG("OK IN ToggleEnemyBurstAttackIndicator .. j:" .. j .. " moveType:" .. tostring(moveType))
		if moveType == kEnemyMovesTypeBURST then
			obj.BurstAttackIndicator:setHide(false)
			return
		end
	end
	obj.BurstAttackIndicator:setHide(true)
end

function ExecuteEnemyMove(obj, MoveType, MoveData)
	--XCLOG("OK IN ExecuteEnemyMove ... obj:" .. tostring(obj.Name) .. " MoveType:" .. tostring(MoveType))	
	local OriginalMoveType = MoveType
	local CurrentBattleType = nil
	if CurrentBattleStaticInfoTable ~= nil then
		CurrentBattleType = CurrentBattleStaticInfoTable.type
	end
	-- --XCLOG("TRACE_BIGSKILL ExecuteEnemyMove ENTER"
	-- 	.. " battleType:" .. tostring(CurrentBattleType)
	-- 	.. " pos:" .. tostring(obj.Pos)
	-- 	.. " name:" .. tostring(obj.Name)
	-- 	.. " enemyType:" .. tostring(obj.InfoTable and obj.InfoTable.enemyType)
	-- 	.. " bigSkillId:" .. tostring(obj.InfoTable and obj.InfoTable.bigSkillId)
	-- 	.. " bigSkillInfoNil:" .. tostring(obj.BigSkillInfo == nil)
	-- 	.. " bigBatterNum:" .. tostring(obj.BigBatterNum)
	-- 	.. " bp:" .. tostring(obj.BP)
	-- 	.. " maxBP:" .. tostring(obj.MaxBP)
	-- 	.. " moveType:" .. tostring(MoveType)
	-- 	.. " moveData:" .. tostring(json4lua_encode(MoveData)))
	if (CurrentBattleStaticInfoTable.type == kGuanqiaTypeHUASHANLUNJIAN or CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattle) and obj.BP == obj.MaxBP then
		-- --XCLOG("TRACE_BIGSKILL ExecuteEnemyMove BP_FORCE_BURST BEFORE"
		-- 	.. " pos:" .. tostring(obj.Pos)
		-- 	.. " originalMoveType:" .. tostring(OriginalMoveType)
		-- 	.. " bp:" .. tostring(obj.BP)
		-- 	.. " maxBP:" .. tostring(obj.MaxBP)
		-- 	.. " bigSkillId:" .. tostring(obj.InfoTable and obj.InfoTable.bigSkillId)
		-- 	.. " bigSkillInfoNil:" .. tostring(obj.BigSkillInfo == nil))
		MoveType = kEnemyMovesTypeBURST
		if obj.MaxBP < 999 then
			obj.BP = 0
		end
		if obj.MaxBP <= 0 then
			MoveType = kEnemyMovesTypeATK
		end
		-- --XCLOG("TRACE_BIGSKILL ExecuteEnemyMove BP_FORCE_BURST AFTER"
		-- 	.. " pos:" .. tostring(obj.Pos)
		-- 	.. " finalMoveType:" .. tostring(MoveType)
		-- 	.. " bp:" .. tostring(obj.BP)
		-- 	.. " maxBP:" .. tostring(obj.MaxBP)
		-- 	.. " bigSkillInfoNil:" .. tostring(obj.BigSkillInfo == nil))
	end
	
	if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeDIZZY) > 0 then			-- 眩晕不再有动作
		--XCLOG("OK IN ExecuteEnemyMove ... ACTION FORBIDDEN COZ DIZZY")
		return
	end

	if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeINVISIBLE) > 0 then		-- 隐身也不再有动作
		--XCLOG("OK IN ExecuteEnemyMove ... ACTION FORBIDDEN COZ INVISIBLE")
		return
	end
	if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSILENT) > 0 then			-- 沉默全部转换成普攻
		--XCLOG("OK IN ExecuteEnemyMove ... ALL ACTION TRANS TO NORMAL ATK COZ SILENT")
		MoveType = kEnemyMovesTypeATK
	end

    if HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeSLEEP) > 0 then			-- 睡眠不再有动作
		--XCLOG("OK IN ExecuteEnemyMove ... ACTION FORBIDDEN COZ SLEEP")
		return
	end

	    local tempt = (HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeTEMPT) > 0)
	    local confused = (HasAbnormalStatus(kSideEnemySide, obj.Pos, kAbnormalStatusTypeCONFUSION) > 0)
	    if tempt or tempt then
	        MoveType = kEnemyMovesTypeATK
	    end
	    local confusedAndTargetEnemySide = (confused == true) and (randNum(100) < 50)
	    local targetSameSide = (tempt == true) or (confusedAndTargetEnemySide == true)
	-- --XCLOG("TRACE_BIGSKILL ExecuteEnemyMove FINAL"
	-- 	.. " pos:" .. tostring(obj.Pos)
	-- 	.. " originalMoveType:" .. tostring(OriginalMoveType)
	-- 	.. " finalMoveType:" .. tostring(MoveType)
	-- 	.. " tempt:" .. tostring(tempt)
	-- 	.. " confused:" .. tostring(confused)
	-- 	.. " targetSameSide:" .. tostring(targetSameSide)
	-- 	.. " bigSkillId:" .. tostring(obj.InfoTable and obj.InfoTable.bigSkillId)
	-- 	.. " bigSkillInfoNil:" .. tostring(obj.BigSkillInfo == nil)
	-- 	.. " bp:" .. tostring(obj.BP)
	-- 	.. " maxBP:" .. tostring(obj.MaxBP))

	if MoveType == kEnemyMovesTypeATK then	-- 普攻
        if tempt == true then
            local targetPos = AutoDecideEnemyTeamPosByHatred()
            if targetPos == nil then
                targetPos = AutoDecideEnemyPos()
            end
            obj.CurrentTargetNum = 1
            TriggerOneEnemyAttack(kActionIDAttack, obj.Pos, targetPos, targetSameSide)
        elseif confused == true then
            local targetPos
            if targetSameSide then
                targetPos = AutoDecideEnemyPos()
            else
                targetPos = AutoDecideOurTeamPos()
            end
            obj.CurrentTargetNum = 1
            TriggerOneEnemyAttack(kActionIDAttack, obj.Pos, targetPos, targetSameSide)
        else
            local targetPos = AutoDecideOurTeamPosByHatred()
            local tn = obj.SkillInfo.targetNum
            obj.CurrentTargetNum = tn
            if targetPos ~= nil then
                TriggerOneEnemyAttack(kActionIDAttack, obj.Pos, targetPos, targetSameSide)
            end
        end
		elseif MoveType == kEnemyMovesTypeBURST then -- 必杀
			-- --XCLOG("TRACE_BIGSKILL ExecuteEnemyMove DO_BURST"
			-- 	.. " pos:" .. tostring(obj.Pos)
			-- 	.. " bigSkillId:" .. tostring(obj.InfoTable and obj.InfoTable.bigSkillId)
			-- 	.. " bigSkillInfoNil:" .. tostring(obj.BigSkillInfo == nil)
			-- 	.. " bigBatterNum:" .. tostring(obj.BigBatterNum)
			-- 	.. " bp:" .. tostring(obj.BP)
			-- 	.. " maxBP:" .. tostring(obj.MaxBP))
			PlayBossBurstAttackParticleFX(obj.Pos, 0.8)
			--TriggerOneEnemyAttack(kActionIDBurstAttack, obj.Pos, AutoDecideOurTeamPosByHatred())
		
	elseif MoveType == kEnemyMovesTypeWILD then -- 狂暴
	
	elseif MoveType == kEnemyMovesTypeEXPLODE then -- 自爆
	
	elseif MoveType == kEnemyMovesTypeINVISIBLE then -- 隐身
	
	elseif MoveType == kEnemyMovesTypeSUMMON then -- 召唤
	
	end
end



function SelfExplode(Side, Pos)

end

function Summon(Side, Pos, Data)

end




-- *************************************************************************************************************
-- Abnormal Status  Functions ---
-- *************************************************************************************************************

--kAbnormalStatusTypeNone 		= 0
--kAbnormalStatusTypeWILD 		= 1
--kAbnormalStatusTypeINVISIBLE 	= 2
--kAbnormalStatusTypeSILENT		= 3
--kAbnormalStatusTypeDIZZY		= 4
--kAbnormalStatusTypeSLEEP      = 5 -- 睡眠

AbnormalStatusIconFile = {}
AbnormalStatusIconFile[kAbnormalStatusTypeWILD] 		= ""
AbnormalStatusIconFile[kAbnormalStatusTypeINVISIBLE] 	= ""
AbnormalStatusIconFile[kAbnormalStatusTypeSILENT] 		= "png/item/buff/Chenmo_01.png"
AbnormalStatusIconFile[kAbnormalStatusTypeDIZZY] 		= "png/item/buff/Xuanyun_01.png"

AbnormalStatusIconFile[kAbnormalStatusTypeSLEEP]        = "png/item/buff/Liuxue_01.png"
                                                         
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
	AbnormalStatusIndicator[0] = {}
	AbnormalStatusIndicator[0].bv = MainFrame_ControlPanelFrame_CommandFrame_1_AbnormalFX
	AbnormalStatusIndicator[0].fx = MainFrame_ControlPanelFrame_CommandFrame_1_AbnormalFX_FX
	AbnormalStatusIndicator[1] = {}
	AbnormalStatusIndicator[1].bv = MainFrame_ControlPanelFrame_CommandFrame_2_AbnormalFX
	AbnormalStatusIndicator[1].fx = MainFrame_ControlPanelFrame_CommandFrame_2_AbnormalFX_FX
	AbnormalStatusIndicator[2] = {}
	AbnormalStatusIndicator[2].bv = MainFrame_ControlPanelFrame_CommandFrame_3_AbnormalFX
	AbnormalStatusIndicator[2].fx = MainFrame_ControlPanelFrame_CommandFrame_3_AbnormalFX_FX
	AbnormalStatusIndicator[3] = {}
	AbnormalStatusIndicator[3].bv = MainFrame_ControlPanelFrame_CommandFrame_4_AbnormalFX
	AbnormalStatusIndicator[3].fx = MainFrame_ControlPanelFrame_CommandFrame_4_AbnormalFX_FX
	AbnormalStatusIndicator[4] = {}
	AbnormalStatusIndicator[4].bv = MainFrame_ControlPanelFrame_CommandFrame_5_AbnormalFX
	AbnormalStatusIndicator[4].fx = MainFrame_ControlPanelFrame_CommandFrame_5_AbnormalFX_FX
	AbnormalStatusIndicator[5] = {}
	AbnormalStatusIndicator[5].bv = MainFrame_ControlPanelFrame_CommandFrame_6_AbnormalFX
	AbnormalStatusIndicator[5].fx = MainFrame_ControlPanelFrame_CommandFrame_6_AbnormalFX_FX
	for i = 0, 5 do
		AbnormalStatusIndicator[i].bv:setRenderScaleAnchor(ANCHOR_CENTER)
		AbnormalStatusIndicator[i].bv:setRenderScale(0.3)
	end
	ResetAbnormalStatus()
end

--重置
function ResetAbnormalStatus()
	AbnormalStatusTable = nil
	AbnormalStatusTable = {}
	AbnormalStatusTable[kSideOurSide] = {}
	AbnormalStatusTable[kSideEnemySide] = {}
	for i = 0, 5 do
		AbnormalStatusTable[kSideOurSide][i] = {}
		AbnormalStatusTable[kSideOurSide][i].Abnormal = {}
		AbnormalStatusTable[kSideOurSide][i].IconDisplayIndex = -1
		
		AbnormalStatusTable[kSideEnemySide][i] = {}
		AbnormalStatusTable[kSideEnemySide][i].Abnormal = {}
		AbnormalStatusTable[kSideEnemySide][i].IconDisplayIndex = -1
		
		AbnormalStatusIndicator[i].bv:setHide(true)
	end
end


function ShowRoleObjAbnormalIcon(obj)
	if IsInStoryMode() == true then
		return
	end
	if obj.BuffIconView:isHide() == false then
		if obj.AbnormalIconView:isHide() == false then
		--XCLOG("hahahhahshsdssacvbgghfdsdfasd")
		else
			--XCLOG("hahahhahshdsdfafffsd")
			obj.AbnormalIconView:setHide(false)
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 - 1)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX + 1)
		end
	else
		if obj.AbnormalIconView:isHide() == false then

		else
			obj.AbnormalIconView:setHide(false)
			obj.AbnormalIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
end

function HideRoleObjAbnormalIcon(obj)
	if IsInStoryMode() == true then
		return
	end
	if obj.BuffIconView:isHide() == true then
		if obj.AbnormalIconView:isHide() == true then

		else
			obj.AbnormalIconView:setHide(true)
		end
	else
		if obj.AbnormalIconView:isHide() == true then

		else
			obj.AbnormalIconView:setHide(true)
			obj.BuffIconView:setX(obj.RoleView.FootPosX - 32 / 2)
		end
	end
end


function SmartShowAbnormalStatusIndicator(Pos, Type)
	if HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeDIZZY) > 0 then
		return
	elseif HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeSILENT) > 0 then
		if Type == kAbnormalStatusTypeSILENT then
			return
		end
	elseif HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeSLEEP) > 0 then
		return
	end

	local o = AbnormalStatusIndicator[PosToCmdIndex(Pos)]
	o.bv:setHide(false)
	local v = o.fx
	v:setParticleAciton(AbnormalStatusIndicatorFXNames[Type])
    v:setParticleLoop(-1)
end

function SmartHideAbnormalStatusIndicator(Pos)
	if HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeDIZZY) > 0 then
		return		
	elseif HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeSILENT) > 0 then
			local o = AbnormalStatusIndicator[PosToCmdIndex(Pos)]
			o.bv:setHide(false)
			local v = o.fx
			v:setParticleAciton(AbnormalStatusIndicatorFXNames[kAbnormalStatusTypeSILENT])
			v:setParticleLoop(-1)
			return
		--end
	elseif HasAbnormalStatus(kSideOurSide, Pos, kAbnormalStatusTypeSLEEP) > 0 then
		return	
	end
	AbnormalStatusIndicator[PosToCmdIndex(Pos)].bv:setHide(true)
end

function HideAbnormalStatusIndicator(Pos)
	AbnormalStatusIndicator[PosToCmdIndex(Pos)].bv:setHide(true)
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
		if obj == nil or obj.BeingShown == false or obj.HP <= 0 then
			return
		else
			SmartShowAbnormalStatusIndicator(Pos, Type)
		end
	else
		local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
		if obj == nil or obj.InfoTable.enemyType == 4 then 		-- In Alliance Battle, Boss won't get an abnormal status.
			return
		end
		local isResistAbnormal = PossibleResistAbnormal(obj, Type)
		if isResistAbnormal == true then
			--XCLOG("isResistAbnormal true....")
			return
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

		--XCLOG("OK IN AddAbnormalStatus  ")

		AddAbnormalStatusEffect(Side, Pos, Type)
		SmartShowAbnormalIcon(Side, Pos)
        
	end
end 


--怪物抵抗异常状态
function PossibleResistAbnormal(obj, type)
	--XCLOG("OK IN PossibleResistAbnormal")
	local isResist = false
	local num = randNum(100)
	--XCLOG("randNum(100)....." .. num)
	local rateTab = obj.ResistRate
	if obj.ResistRate ~= nil then
		for key, value in pairs(rateTab) do
			--XCLOG("rateTab...value[1]" .. value[1] .. "value[2]..." .. value[2])
			if type == value[1] then
				--XCLOG("PossibleResistAbnormal ... ... rate " .. value[2])
				if num < value[2] * 100 then
					isResist = true
				end
			end
		end
	end
	return isResist
end


function RemoveAllAbnormalStatus(Side, Pos)
	--XCLOG("OK IN RemoveAllAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:")
	local t = AbnormalStatusTable[Side][Pos].Abnormal
	local l = #(t)
	for i = 1, l do
		RemoveAbnormalStatusByIndex(Side, Pos, i)
	end
	ShrinkAbnormalStatusTable(Side, Pos)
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
			HideRoleObjAbnormalIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
		end
	end
	if Side == kSideOurSide then
		SmartHideAbnormalStatusIndicator(Pos)
	end
end

function QueryAbnormalStatus(Side, Pos)
	--XCLOG("OK IN QueryAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos))
	return AbnormalStatusTable[Side][Pos].Abnormal
end

function HasAnyAbnormalStatus(Side, Pos)
	--XCLOG("OK IN HasAnyAbnormalStatus .. Side:" .. tostring(Side) .. " Pos:" .. tostring(Pos) .. " len:" .. tostring(#(AbnormalStatusTable[Side][Pos].Abnormal)))
	return #(AbnormalStatusTable[Side][Pos].Abnormal) > 0
end

function HasAbnormalStatus(Side, Pos, Type)
    -- if Type == kAbnormalStatusTypeTEMPT or Type == kAbnormalStatusTypeCONFUSION then
    --     return 1
    -- end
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[i]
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
	--XCLOG("OK IN SmartShowAbnormalIcon .. Side:" .. Side .. " Pos:" .. Pos)
	local tmpCount = #(AbnormalStatusTable[Side][Pos].Abnormal)
	--XCLOG("hhdhdhdhhdhd/...." .. tmpCount)
	if tmpCount > 0 then
		if Side == kSideOurSide then
			ShowRoleObjAbnormalIcon(OurTeam[Pos])
		else
			--XCLOG("gdgdgdgdgsgsgjasdfjkadkj")
			ShowRoleObjAbnormalIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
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
			HideRoleObjAbnormalIcon(BattleInfo[BattleCurrentIndex].EnemyInfo[Pos])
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
	for pos = kPosition0, kPosition5 do
		obj = OurTeam[pos]
		AbnormalItems = AbnormalStatusTable[kSideOurSide][pos].Abnormal
		l	= #(AbnormalItems)
		if obj ~= nil and l > 0 then
			lastIndex 	= AbnormalStatusTable[kSideOurSide][pos].IconDisplayIndex
			curr_i = int((lastIndex + 1) % l) + 1
			if AbnormalItems[curr_i] ~= nil and AbnormalItems[curr_i].Type ~= kAbnormalStatusTypeNone then
				--iconfile = AbnormalStatusToIconFile(AbnormalItems[curr_i].Type)
				iconfile = BuffIconPath .. AbnormalItems[curr_i].Icon
				--XCLOG("OK IN iconfileiconfileiconfile 4" .. tostring(iconfile) .. "   " .. tostring(AbnormalItems[curr_i].Icon))
				if AbnormalItems[curr_i].Icon ~= nil and AbnormalItems[curr_i].Icon ~= "" and AbnormalItems[curr_i].Icon ~= 0 then
					thisGroup:RetainDynamicImage(iconfile)
					obj.AbnormalIconView:setDynamicImage(iconfile)
					AbnormalStatusTable[kSideOurSide][pos].IconDisplayIndex = curr_i - 1
				end
				
			end
		end
		
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
		AbnormalItems = AbnormalStatusTable[kSideEnemySide][pos].Abnormal
		l	= #(AbnormalItems)
		if obj ~= nil and l > 0 then
			lastIndex 	= AbnormalStatusTable[kSideEnemySide][pos].IconDisplayIndex
			curr_i = int((lastIndex + 1) % l) + 1
			if AbnormalItems[curr_i] ~= nil and AbnormalItems[curr_i].Type ~= kAbnormalStatusTypeNone then
--				iconfile = AbnormalStatusToIconFile(AbnormalItems[curr_i].Type)
				iconfile = BuffIconPath .. AbnormalItems[curr_i].Icon
				--XCLOG("OK IN iconfileiconfileiconfile 5" .. tostring(iconfile))
				if AbnormalItems[curr_i].Icon ~= nil and AbnormalItems[curr_i].Icon ~= "" and AbnormalItems[curr_i].Icon ~= 0 then
						
					thisGroup:RetainDynamicImage(iconfile)
					obj.AbnormalIconView:setDynamicImage(iconfile)
					AbnormalStatusTable[kSideEnemySide][pos].IconDisplayIndex = curr_i - 1
				end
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
	--XCLOG("OK IN RoleBecomeInvisible(Side, Pos)")
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	if obj.BeingShown == false then
		return
	end
	obj.BeingShown = false
	AddInKillHeroAnimationCount()
	obj.BaseView:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 3, 0.0, "", "", "RoleBecomeInvisible1", Pos, kBattleMainIUGroupID)
end

function RoleBecomeInvisible1(ft, c, ud)
	local Pos = ud
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	MinusInKillHeroAnimationCount()
	obj.BaseView:setHide(true)

end

function RoleBecomeVisible(Side, Pos)
	--XCLOG("OK IN RoleBecomeVisible(Side, Pos)")
	local obj = nil
	if Side == kSideOurSide then
		obj = OurTeam[Pos]
	else
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	obj.BeingShown = true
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
		return "png/battle/2ndGenUI/pve_headbg_green.png"
	elseif t < 13 then
		return "png/battle/2ndGenUI/pve_headbg_blue.png"
	elseif t < 15 then
		return "png/battle/2ndGenUI/pve_headbg_purple.png"
	elseif t < 16 then
		return "png/battle/2ndGenUI/pve_headbg_orange.png"
    else
        return "png/battle/2ndGenUI/pve_headbg_red.png"
	end
end

function CardTalentToHeadFrameFile(t)
	if t <= 10 then
		return "png/battle/2ndGenUI/pve_headframe_green.png"
	elseif t < 13 then
		return "png/battle/2ndGenUI/pve_headframe_blue.png"
	elseif t < 15 then
		return "png/battle/2ndGenUI/pve_headframe_purple.png"
    elseif t < 16 then
        return "png/battle/2ndGenUI/pve_headframe_orange.png"
	else
		return "png/battle/2ndGenUI/pve_headframe_red.png"
	end
end

-- *************************************************************************************************************
-- Command Button Element Effect Functions ---
-- *************************************************************************************************************

CommandBtnElementEffectIndicatorTimer = nil
CommandBtnElementEffectIndicatorAnimationIndex = 0

NeedToShowCmdBtnElementEffectIndicator = false

function IsNeedToShowCmdBtnElementEffectIndicator()
	return NeedToShowCmdBtnElementEffectIndicator
end

function SetNeedToShowCmdBtnElementEffectIndicator(sw)
	NeedToShowCmdBtnElementEffectIndicator = sw
end

--
function CommandBtnElementEffectIndicatorInit()
	CommandBtnElementEffectIndicatorTimer = RegistTimerEvent(0.2, CommandBtnElementEffectIndicatorTimerFunction, nil)
	CommandBtnElementEffectIndicatorAnimationIndex = 0
end

function StartCommandBtnElementEffectIndicatorAnimation()
	EnableTimer(CommandBtnElementEffectIndicatorTimer)
end

function StopCommandBtnElementEffectIndicatorAnimation()
	DisableTimer(CommandBtnElementEffectIndicatorTimer)
end

function CommandBtnElementEffectIndicatorTimerFunction(ft)
	local oldIndex = CommandBtnElementEffectIndicatorAnimationIndex
	CommandBtnElementEffectIndicatorAnimationIndex = int((CommandBtnElementEffectIndicatorAnimationIndex + 1) % 4)
	for i = 0, 5 do
		CommandBtnElementEffectUpImgs[i][oldIndex]:setHide(true)
		CommandBtnElementEffectUpImgs[i][CommandBtnElementEffectIndicatorAnimationIndex]:setHide(false)
		CommandBtnElementEffectDownImgs[i][oldIndex]:setHide(true)
		CommandBtnElementEffectDownImgs[i][CommandBtnElementEffectIndicatorAnimationIndex]:setHide(false)
	end
end

function ShowCommandBtnElementEffectIndicator(CmdSlotID)
	--XCLOG("OK IN ShowCommandBtnElementEffectIndicator... CmdSlotID" .. tostring(CmdSlotID))
	CommandBtnElementEffectUp[CmdSlotID]:setHide(false)
end

function HideCommandBtnElementEffectIndicator(CmdSlotID)
	--XCLOG("OK IN HideCommandBtnElementEffectIndicator... CmdSlotID" .. tostring(CmdSlotID))
	CommandBtnElementEffectUp[CmdSlotID]:setHide(true)
end

function OnEventPreprocessAllianceBattleInfo(is)
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........")
	ClearRookieGuideMask()                                        --隐藏当前向导遮罩
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()      --是否运行在低硬件环境下
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	t[7]				= is:readUTF8()
	t[8]				= is:readInt()
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........1")
	ShowWait(DoRealJobPreprocessAllianceBattleInfo, MainFrame, t)	
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........2")	
end

function DoRealJobPreprocessAllianceBattleInfo(t)
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")                                           --用户信息
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()
	
	SetNeedToShowCmdBtnElementEffectIndicator(false)
	
	SetInAllianceBattle(true)
	ResetAllianceBattleBossDamage()
	AllianceBattleTimeControlReset()
	SetAllianceBattleTimeControlCounter()
	ResetItemDropLimitTable()

	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]
	LevelHelperID					= t[7]			
	SetAllianceBattleBossCurrentHurt(t[8])

	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. rawjson:" .. str)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. LevelHelperID:" .. LevelHelperID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. boss hurt:" .. t[8])
	RawBattleInfoTable = json4lua_decode(str)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 1")
	OnPrepareBattle(true)                           --准备战斗
	StartGuideMode()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 2")
	OnStartBattle()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	
	CouldEnableAutoAttack = true
	TurnOffElementAddtion()																					   --如果否就关闭属性加成
	
	-- if AutomaticControlIsEnabled == true then
	-- 	TryEnableAutoAttack()
	-- else
	-- 	DisableAutoAttack()
	-- end
	DelayShowAuto()
	-- ShowAutoAttackUI()
	ToggleDynamicCmdBtnIndicatorOFF()
	SetDynamicCmdBtnIndicatorDelayThreshold(2000)
end

HUASHANUNJIANINFO = nil
function OnEventPreprocessHuaShanLunJianBattleInfo(is)
	ClearRookieGuideMask()
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	-- 
	HUASHANUNJIANINFO = t
	if GetHuaShanLunJianDataByServerChannels ~= nil and GetHuaShanLunJianDataByServerChannels() == true then
		startLunjianBattle()
	else
		ShowWait(DoRealJobPreprocessHuaShanLunJianBattleInfo, MainFrame, t)
	end
end
function startLunjianBattle()
	--XCLOG("OK SHOW startLunjianBattle()")
    local DataTable = {}
    DataTable[1] = "Battle.startLunjianBattle"
    local paraTableJsonStr = json4lua_encode(DataTable)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "startLunjianBattleCallBack", 1)
    --XCLOG("OK SHOW startLunjianBattle() end")
end

function startLunjianBattleCallBack(event,is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local str = is:readUTF8()
    	--XCLOG("OK SHOW startLunjianBattleCallBack"..str)
    	DoRealJobPreprocessHuaShanLunJianBattleInfo(HUASHANUNJIANINFO)

    else
        ShowMessage(MainFrame, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, startLunjianBattle, nil, false)
    end
end
function DoRealJobPreprocessHuaShanLunJianBattleInfo(t)
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()
	
	SetNeedToShowCmdBtnElementEffectIndicator(false)
	SetInAllianceBattle(false)
	ResetItemDropLimitTable()
	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]	
	IsFirstElementBattle			= false
	LevelHelperID					= ""		
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. rawjson:" .. str)
	RawBattleInfoTable = json4lua_decode(str)
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. 1")
	OnPrepareHuaShanLunJianBattle(true)
	StartGuideMode()
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. 2")
	OnStartBattle()
	--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	local CouldEnableAutoAttack = false
	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= 0 then
		CouldEnableAutoAttack = true
	end

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		TurnOnElementAddtion()
	else
		TurnOffElementAddtion()
	end
	
	if IsInTutorial() == false then
		--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. ShowAutoAttackUI")		
		-- if AutomaticControlIsEnabled == true then
		-- 	TryEnableAutoAttack()
		-- else
		-- 	DisableAutoAttack()
		-- end
		-- ShowAutoAttackUI()
		-- MainFrame:setDelayEvent(2, "DelayShowAuto", 0, kBattleMainIUGroupID)
		DelayShowAuto()
	else
		--XCLOG("OK IN DoRealJobPreprocessHuaShanLunJianBattleInfo .. HideAutoAttackUI")
		DisableAutoAttack()
		HideAutoAttackUI()
	end
	
	ToggleDynamicCmdBtnIndicatorON()
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_SECOND) then
		SetDynamicCmdBtnIndicatorDelayThreshold(0)
	else
		SetDynamicCmdBtnIndicatorDelayThreshold(2000)
	end
end
HuashanneedResetTopPanel = nil
function OnPrepareHuaShanLunJianBattle(needResetTopPanel)
	if BattleLoadFlag == false then
		LoadFXDataFromInputFile()
		BattleLoadFlag = true
	end
	ResetBattleStaticMasksForNewBattle("OnPrepareHuaShanLunJianBattle")
	
	ResetResurrectionCount()
	PetActiveSkillManagerReset()
	BattleStatsReset()
	ResetBPball()
	ToggleAttackDropItemAnimation(kON)
	HuashanneedResetTopPanel = needResetTopPanel
	--XCLOG("OK SHOW HuashanneedResetTopPanel = needResetTopPanel()")
	-- startLunjianBattle()
	SetupHuaShanLunJianBattleInfo()
	RoundLimitCtrlReset()
	SetupProgressPage()
	SetupTopPanel(HuashanneedResetTopPanel)
	--	SetupItemPanel()
	SetupOurTeam()
	ResetBuffSystem()
	SetupCommandButton()
	HideTargetCrosshair()
	EnemyInfoPanelReset()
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

function EnemyCardInstanceID2DynamicInfo(insID)
	local str = DataCenterGetObjectStringFromTmpDataBase("user_card&&" .. insID)
	--XCLOG("OK IN EnemyCardInstanceID2DynamicInfo .. ID:" .. insID .. " STR:" .. str)
	local tbl = json4lua_decode(str)
	return tbl
end
function EnemyCardInstanceID2AttribInfo(insID)
	local str = DataCenterGetBattleAttribFromTmpDataBase(insID)
	--XCLOG("OK IN EnemyCardInstanceID2AttribInfo .. ID:" .. insID .. " STR:" .. str)
	local tbl = json4lua_decode(str)
	return tbl
end

function SetupHuaShanLunJianBattleInfo(NeedOurSide)
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... ")
	BattleWinEventSendFlag = false
	BattleTotalNum 		= 1
	
	ClearHatredTable()
	ResetHatredFXViewTable()
	RoundReset()
	ResetPassiveSkillIndicator()
	GameIsOver = false
	BattleCurrentIndex 	= 0
	
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... 1 BattleID:" .. tostring(BattleID))
	local CurrentBattleStaticInfoJsonString	= DataCenterGetUserArchiveObjectString("map_lunjian&&" .. BattleID)
	CurrentBattleStaticInfoTable = json4lua_decode(CurrentBattleStaticInfoJsonString)
--	CurrentBattleStaticInfoTable = {}
	-- CurrentBattleStaticInfoTable.name = "华山论剑"
	CurrentBattleStaticInfoTable.name = GetMultiLang("ml_BattleMainFrame&&HUASHANLUNJIAN")
	CurrentBattleStaticInfoTable.type = kGuanqiaTypeHUASHANLUNJIAN
	
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... ABC111")
	MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(false)
	
	--BPPosibility( kGuanqiaTypeHUASHANLUNJIAN )
	
	local AtkFactor = CurrentBattleStaticInfoTable.AtkFactor
	local HPFactor 	= CurrentBattleStaticInfoTable.HPFactor
	RandomAttackPosibilityFactor = 3
	SetupBattleProgressIndicator(1, BattleTotalNum)
	
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... 2")
	BattleLevelName = CurrentBattleStaticInfoTable.name
	BattleLevelName2 = ""
	
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... 3")
	
	BattleNormalBackgroundMusic 	= "audio/battleBg/Battle2.mp3"
	BattleBossBackgroundMusic 		= "audio/battleBg/Battle3.mp3"
	
	local battleBgImg = "" 
	local battleBgImgFN = "huashan.png"
	if battleBgImgFN ~= nil then
		battleBgImg = "png/battle/BattleFieldBg/" .. battleBgImgFN
	else
		battleBgImg = "png/battle/BattleFieldBg/ch1_fire.png"
	end	
	thisGroup:RetainDynamicImage(battleBgImg)
	BattleBackgroundImgLayer:setDynamicImage(battleBgImg)
	
	
	if RawBattleInfoTable.IsBot == true then
	
	else
		local tmpString = json4lua_encode(RawBattleInfoTable)
		DataCenterSetupTmpDataBase(tmpString)
		RawBattleInfoTable.UserName = RawBattleInfoTable.player_info.customName
		local CurrentEnemyTeamInfoTable 	= RawBattleInfoTable.user_formation.data[tonumber(RawBattleInfoTable.user_formation.currId) + 1]
		BattleInfo[0]				= {}
		BattleInfo[0].Index 		= 0
		BattleInfo[0].EnemyNum		= EnemyTeamMemberNum(CurrentEnemyTeamInfoTable)
		BattleInfo[0].EnemyInfo		= {}
	
		CalculateExtraTeamCheerUpAttribFromTmpDB()		
		RivalExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttribFromTmpDB()
		-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
		
		for j = 0, 4 do
			local enemyID = CurrentEnemyTeamInfoTable[j+1]
			if enemyID ~= nil and enemyID > 0 then								
				BattleInfo[0].EnemyInfo[j] 		= {}
				BattleInfo[0].EnemyInfo[j].BeingShown			= false
				BattleInfo[0].EnemyInfo[j].RoleView				= nil
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. fuck1")
				BattleInfo[0].EnemyInfo[j].InstanceInfo 	= EnemyCardInstanceID2DynamicInfo(enemyID)
				BattleInfo[0].EnemyInfo[j].Attrib			= EnemyCardInstanceID2AttribInfo(enemyID)
				local EnemyCardBaseID						= BattleInfo[0].EnemyInfo[j].InstanceInfo.cardId
				BattleInfo[0].EnemyInfo[j].BaseInfo			= CardBaseID2StaticInfo(EnemyCardBaseID)
				
				local tmpInfoTable = {}
				tmpInfoTable.id 		= 0
				tmpInfoTable.image 		= BattleInfo[0].EnemyInfo[j].BaseInfo.name
				tmpInfoTable.resID 		= BattleInfo[0].EnemyInfo[j].BaseInfo.resID2
				tmpInfoTable.starLevel  = BattleInfo[0].EnemyInfo[j].BaseInfo.starLevel
				if tmpInfoTable.starLevel == nil then
					--XCLOG("WHAT IS FUCK START LEVEL IS NIL WHY" .. json4lua_encode(BattleInfo[0].EnemyInfo[j].BaseInfo))
				
				end

				tmpInfoTable.attack 	= BattleInfo[0].EnemyInfo[j].Attrib.ATK_POINT * BattleInfo[0].EnemyInfo[j].Attrib.ATK_ADD * AtkFactor
				tmpInfoTable.defense	= BattleInfo[0].EnemyInfo[j].Attrib.DEF_POINT * BattleInfo[0].EnemyInfo[j].Attrib.DEF_ADD
				tmpInfoTable.hp			= math.ceil(BattleInfo[0].EnemyInfo[j].Attrib.HEALTH_POINT * BattleInfo[0].EnemyInfo[j].Attrib.HP_ADD + RivalExtraTeamCheerUpAttribs.HealthPoint) * HPFactor
				tmpInfoTable.resume		= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT * BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD + RivalExtraTeamCheerUpAttribs.RecuPoint
				tmpInfoTable.speed		= BattleInfo[0].EnemyInfo[j].Attrib.SPEED * BattleInfo[0].EnemyInfo[j].Attrib.SPEED_ADD
				tmpInfoTable.critRate		= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_RATE * 10000
				tmpInfoTable.critAddtion	= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_DMG_ADD
				tmpInfoTable.elementAttr	= BattleInfo[0].EnemyInfo[j].BaseInfo.elementAttr
				tmpInfoTable.skillId		= BattleInfo[0].EnemyInfo[j].BaseInfo.skillId
				tmpInfoTable.bigSkillId		= BattleInfo[0].EnemyInfo[j].InstanceInfo.bigSkillId
				tmpInfoTable.chance			= json4lua_decode("[[01000]]")
				tmpInfoTable.chanceData		= json4lua_decode("[[0],[0],[0,0],[0],[0],[0,0]]")
				tmpInfoTable.ai 			= 0
				tmpInfoTable.attackDrop		= {}
				tmpInfoTable.rareDropItem	= {}
				tmpInfoTable.enemyType 		= 1
				
				tmpInfoTable.hitPoint		= BattleInfo[0].EnemyInfo[j].Attrib.HIT_POINT
				tmpInfoTable.sideStep		= BattleInfo[0].EnemyInfo[j].Attrib.SIDESTEP
				tmpInfoTable.agCritical		= BattleInfo[0].EnemyInfo[j].Attrib.AG_CRITICAL * 10000
				tmpInfoTable.absDamage		= BattleInfo[0].EnemyInfo[j].Attrib.ABS_DMG
				tmpInfoTable.dmgReduce		= BattleInfo[0].EnemyInfo[j].Attrib.DMG_REDUCE
				tmpInfoTable.dmgAdd			= BattleInfo[0].EnemyInfo[j].Attrib.DAMAGE_ADDITION
				
				BattleInfo[0].EnemyInfo[j].InfoTable			= tmpInfoTable
				BattleInfo[0].EnemyInfo[j].RoleName				= BattleInfo[0].EnemyInfo[j].InfoTable.resID
				BattleInfo[0].EnemyInfo[j].RoleAET				= BattleInfo[0].EnemyInfo[j].InfoTable.aetId

				BattleInfo[0].EnemyInfo[j].AET					= {}
				if BattleInfo[0].EnemyInfo[j].RoleAET ~= nil then
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&burstattack")
				else
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&burstattack")
				end
				BattleInfo[0].EnemyInfo[j].Name 				= BattleInfo[0].EnemyInfo[j].InfoTable.image .. "enemy" .. tostring(j)
				BattleInfo[0].EnemyInfo[j].DisplayName			= BattleInfo[0].EnemyInfo[j].InfoTable.image
				BattleInfo[0].EnemyInfo[j].MovesRawTable		= BattleInfo[0].EnemyInfo[j].InfoTable.chance
				BattleInfo[0].EnemyInfo[j].MovesPatternLen		= #(BattleInfo[0].EnemyInfo[j].MovesRawTable)
				BattleInfo[0].EnemyInfo[j].MovesWeightTable		= GenerateMovesWeightTable(BattleInfo[0].EnemyInfo[j].MovesRawTable)
				BattleInfo[0].EnemyInfo[j].MovesTable			= CreateMovesTableForObj()
				BattleInfo[0].EnemyInfo[j].CurrentMoveIndex		= 1
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 0)
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 1)
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 2)
				
				-- local tPro = tonumber(BattleInfo[0].EnemyInfo[j].InstanceInfo.profession)
				local tPro =GetHeroTypeByCardId(BattleInfo[0].EnemyInfo[j].InstanceInfo.cardId)
				--XCLOG("OK SHOW HERI INFO OurTeam[i].InstanceInfo " .. json4lua_encode(BattleInfo[0].EnemyInfo[j].InstanceInfo))
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				BattleInfo[0].EnemyInfo[j].Profession	= tPro
				
				BattleInfo[0].EnemyInfo[j].RecuPoint	= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT
				BattleInfo[0].EnemyInfo[j].RecuPointAdd = BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD
				BattleInfo[0].EnemyInfo[j].RecuPointExtra = 0
				
				BattleInfo[0].EnemyInfo[j].MagicSuite	= BattleInfo[0].EnemyInfo[j].Attrib.MAGIC_SUITE
				BattleInfo[0].EnemyInfo[j].MagicSuiteFX = MagicSuiteInfo2FX(BattleInfo[0].EnemyInfo[j].MagicSuite)
				
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. EnemyTeam : " .. BattleInfo[0].EnemyInfo[j].DisplayName)
				BattleInfo[0].EnemyInfo[j].Pos 					= j
				BattleInfo[0].EnemyInfo[j].MaxHP				= BattleInfo[0].EnemyInfo[j].InfoTable.hp
				BattleInfo[0].EnemyInfo[j].HP					= BattleInfo[0].EnemyInfo[j].MaxHP
				BattleInfo[0].EnemyInfo[j].MaxBP				= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleMax
				if BattleInfo[0].EnemyInfo[j].MaxBP == 999 then
					BattleInfo[0].EnemyInfo[j].BP = 999
				else
					BattleInfo[0].EnemyInfo[j].BP = BattleInfo[0].EnemyInfo[j].BaseInfo.moraleInit
				end
				BattleInfo[0].EnemyInfo[j].Element 				= BattleInfo[0].EnemyInfo[j].InfoTable.elementAttr
				BattleInfo[0].EnemyInfo[j].Hatred				= 0
				BattleInfo[0].EnemyInfo[j].DropCard				= {}
				BattleInfo[0].EnemyInfo[j].DropItem				= {}
				BattleInfo[0].EnemyInfo[j].CriticalRate 		= BattleInfo[0].EnemyInfo[j].InfoTable.critRate * 10
				BattleInfo[0].EnemyInfo[j].CriticalDmg			= BattleInfo[0].EnemyInfo[j].InfoTable.critAddtion / 100 + 1.5				
				BattleInfo[0].EnemyInfo[j].HitRate				= BattleInfo[0].EnemyInfo[j].InfoTable.hitPoint
				BattleInfo[0].EnemyInfo[j].SideStepRate			= BattleInfo[0].EnemyInfo[j].InfoTable.sideStep
				BattleInfo[0].EnemyInfo[j].AntiCritical			= BattleInfo[0].EnemyInfo[j].InfoTable.agCritical
				BattleInfo[0].EnemyInfo[j].AbsDamage			= BattleInfo[0].EnemyInfo[j].InfoTable.absDamage
				BattleInfo[0].EnemyInfo[j].DmgReduce			= BattleInfo[0].EnemyInfo[j].InfoTable.dmgReduce
				BattleInfo[0].EnemyInfo[j].DmgAdd				= BattleInfo[0].EnemyInfo[j].InfoTable.dmgAdd
				BattleInfo[0].EnemyInfo[j].Speed				= BattleInfo[0].EnemyInfo[j].InfoTable.speed
				-- BattleInfo[i].EnemyInfo[j].ResistRate   = BattleInfo[i].EnemyInfo[j].InfoTable.resistRate
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. fuck2")
				BattleInfo[0].EnemyInfo[j].SkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].InfoTable.skillId)
				BattleInfo[0].EnemyInfo[j].BatterNum			= #(BattleInfo[0].EnemyInfo[j].SkillInfo.batterWeight)
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. fuck3")
				BattleInfo[0].EnemyInfo[j].BigSkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].InfoTable.bigSkillId)
				BattleInfo[0].EnemyInfo[j].BigBatterNum			= 0
				if BattleInfo[0].EnemyInfo[j].BigSkillInfo ~= nil then
					BattleInfo[0].EnemyInfo[j].BigBatterNum		= #(BattleInfo[0].EnemyInfo[j].BigSkillInfo.batterWeight)
				end
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. BattleInfo[0].EnemyInfo[j].BatterNum:" .. BattleInfo[0].EnemyInfo[j].BatterNum)
				--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. BattleInfo[0].EnemyInfo[j].BigBatterNum:" .. BattleInfo[0].EnemyInfo[j].BigBatterNum)
			else
				BattleInfo[0].EnemyInfo[j]		= nil
			end
		end
	end
		
	local currentTeamRawJsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	local WholeTable			= json4lua_decode(currentTeamRawJsonStr)
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. CurrentTeamID:" .. CurrentTeamID)
	local CurrentTeamInfoTable 	= WholeTable.data[CurrentTeamID + 1]
	OurTeamMemberNum = #(CurrentTeamInfoTable)
	
	CalculateExtraTeamCheerUpAttrib()
	ExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttrib()
	-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
	
	local AllianceExtraAttrib = nil
	InitAllianceSkillData()
	GetExtraGuangHuanAttrib(CurrentTeamInfoTable)
	for i = 0, 4 do
		local CardInstanceID		= CurrentTeamInfoTable[i+1]
		if CardInstanceID ~= 0 then
			OurTeam[i] = {}
			OurTeam[i].BeingShown	= false
			OurTeam[i].RoleView		= nil
			OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
			OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
			
			-- AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
			-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
			
			local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
			OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
			OurTeam[i].PortraitRoleName = OurTeam[i].BaseInfo.resID	-- resID 负责静态插画
			OurTeam[i].RoleName		= OurTeam[i].BaseInfo.resID2	-- resID2 负责动作资源
			OurTeam[i].RoleAET		= OurTeam[i].BaseInfo.aetId
			OurTeam[i].starLevel 	= OurTeam[i].BaseInfo.starLevel

			OurTeam[i].AET			= {}
			if OurTeam[i].RoleAET ~= nil then
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&burstattack")
			else
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
			end
			OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
			OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam : " .. OurTeam[i].DisplayName)
			OurTeam[i].Pos			= i
			OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
			OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
			OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
			OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[i]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)			
			-- local tPro = OurTeam[i].InstanceInfo.profession
			--XCLOG("OK SHOW HERI INFO OurTeam[i].InstanceInfo " .. json4lua_encode(OurTeam[i].InstanceInfo))
			local tPro =GetHeroTypeByCardId(OurTeam[i].InstanceInfo.cardId)
			if tPro == nil or tPro < 1 or tPro > 5 then
				tPro = 1
			end
			OurTeam[i].Profession 	= tPro
			OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
			OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
			OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
			OurTeam[i].HP			= OurTeam[i].MaxHP 
			OurTeam[i].MaxBP		= OurTeam[i].BaseInfo.moraleMax
			--XCLOG("OK I NEED MaxBp"..OurTeam[i].MaxBP)
			if OurTeam[i].MaxBP == 999 then
				OurTeam[i].BP		= 999
			else
				OurTeam[i].BP		= 5
			end
			OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
			OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
			OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
			
			OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
			OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
			OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
			OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
			OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
			--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION ... 3" .. tostring(OurTeam[i].Attrib.DAMAGE_ADDITION))
			OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
			OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
			
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
			OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
			OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)
			OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].InstanceInfo.bigSkillId)
			OurTeam[i].BigBatterNum	= 0
			OurTeam[i].BigSkillTargetNum = 1
			if OurTeam[i].BigSkillInfo ~= nil then
				OurTeam[i].BigBatterNum = #(OurTeam[i].BigSkillInfo.batterWeight)
				OurTeam[i].BigSkillTargetNum = OurTeam[i].BigSkillInfo.targetNum
			end
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BatterNum:" .. OurTeam[i].BatterNum)
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BigBatterNum:" .. OurTeam[i].BigBatterNum)
			SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
			OurTeam[i].IsBeast = false
		else
			OurTeam[i] = nil
		end
	end

	--XCLOG("ok in SetupHuaShanLunJianBattleInfo  setup beast attrib info ...")
	local i 					= 5
	local CardInstanceID		= 111
	local tstr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. CardInstanceID)
	if tstr == nil then
		OurTeam[i] = nil
	else
		OurTeam[i] = {}
		OurTeam[i].BeingShown	= false
		OurTeam[i].RoleView		= nil
		
		OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
		OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
		
		-- AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
		-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
		
		local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
		--XCLOG("ok in SetupHuaShanLunJianBattleInfo  setup beast attrib info ...CardBaseID:" .. tostring(CardBaseID))
		OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)

		OurTeam[i].SkinInfo			= PetSkinID2SkinInfo(OurTeam[i].InstanceInfo.data.skinId)
		--XCLOG("OK IN NEW INFO : "..tostring(json4lua_encode(OurTeam[i].SkinInfo)))
		OurTeam[i].PortraitRoleName = OurTeam[i].SkinInfo.resID2	-- resID 负责静态插画
		OurTeam[i].RoleName			= OurTeam[i].SkinInfo.resID2	-- resID2 负责动作资源

		OurTeam[i].AET			= {}
		OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
		OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
		
		local rID 		= OurTeam[i].RoleName
		local earKey 	= GetPetEARTableKeyBySkillCategory(rID, 1)
		OurTeam[i].AET = {}
		OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&attack")
		OurTeam[i].AET[kActionIDBurstAttack] 	= {}
		
		OurTeam[i].AlliancePetSkillAET = {}
		local num = 5
		local channelId = getChannel()
		if IsYN1PlatformChannel() then
			num = 10
		end
		for skillCategory = 1, num do
			earKey = GetPetEARTableKeyBySkillCategory(rID, skillCategory)
			--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. IsInAllianceBattle ... pet earKey:" .. tostring(earKey))
			OurTeam[i].AlliancePetSkillAET[skillCategory] = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&burstattack")
		end

		OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
		OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam : " .. OurTeam[i].DisplayName)
		OurTeam[i].Pos			= i
		OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
		OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
		OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
		OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)
		
		-- local tPro = OurTeam[i].InstanceInfo.profession
		--XCLOG("OK SHOW HERI INFO OurTeam[i].InstanceInfo " .. json4lua_encode(OurTeam[i].InstanceInfo))
		local tPro =GetHeroTypeByCardId(OurTeam[i].InstanceInfo.cardId)
		if tPro == nil or tPro < 1 or tPro > 5 then
			tPro = 1
		end
		OurTeam[i].Profession 	= tPro
		
		OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
		OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
		OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
		OurTeam[i].HP			= OurTeam[i].MaxHP
		
		OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
		OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
		OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
		
		OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
		OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
		OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
		OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
		OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
		--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION ... 4" .. tostring(OurTeam[i].Attrib.DAMAGE_ADDITION))
		OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
		OurTeam[i].Speed 		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].HitRate:" .. OurTeam[i].HitRate)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].SideStepRate:" .. OurTeam[i].SideStepRate)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].AntiCritical:" .. OurTeam[i].AntiCritical)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].AbsDamage:" .. OurTeam[i].AbsDamage)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].DmgReduce:" .. OurTeam[i].DmgReduce)
		
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
		OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
		OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)

		OurTeam[i].BigSkillId 	= OurTeam[i].InstanceInfo.bigSkillId
		OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].BigSkillId)
		OurTeam[i].BPRule 		= PetActiveSkillID2BPRuleInfo(OurTeam[i].BigSkillId)
		OurTeam[i].MaxBurstAttackNum = OurTeam[i].BPRule.shifangnumber
		OurTeam[i].CurrentBurstAttackNum = 0
		OurTeam[i].MaxBP		= OurTeam[i].BPRule.moraleMax
		OurTeam[i].BPStep 		= OurTeam[i].BPRule.addmorale
		OurTeam[i].BP			= OurTeam[i].BPRule.moraleInit

		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].bigSkillId:" .. OurTeam[i].BigSkillId)
		OurTeam[i].BigBatterNum			= 0
		OurTeam[i].BigSkillTargetNum 	= 0
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BatterNum:" .. OurTeam[i].BatterNum)
		--XCLOG("OK IN SetupHuaShanLunJianBattleInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BigBatterNum:" .. OurTeam[i].BigBatterNum)
		SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
		OurTeam[i].IsBeast = true

		SetupPassiveSkillInfo()
	end
end

function RestoreEnemyBP(Pos, BPCount)
	--XCLOG("OK IN RestoreEnemyBP .. " .. BPCount .. " Pos:" .. Pos)
	local obj = BattleInfo[0].EnemyInfo[Pos]
	if obj == nil then
		--XCLOG("OK IN RestoreEnemyBP return .. Pos:" .. Pos)
		return
	end
	local oldBP = obj.BP
	if oldBP == nil then
		oldBP = 0
	end
	local newBP = oldBP + BPCount
	if newBP > obj.MaxBP then
		newBP = obj.MaxBP
	end	
	
	local MaxValue 	= obj.MaxBP
	local Value 	= newBP	
	
	Value = int(Value)
	if Value > MaxValue then
		Value = MaxValue
	end
	BattleInfo[0].EnemyInfo[Pos].BP = Value
end

function RestoreEnemyBP2(Pos, BPCount)
	--XCLOG("OK IN RestoreEnemyBP2 .. " .. BPCount .. "  " .. Pos)
	local obj = BattleInfo[0].EnemyInfo[Pos]
	if obj == nil then
		--XCLOG("OK SHOW RestoreEnemyBP2 return")
		return 
	end
	--XCLOG("OK SHOW RestoreEnemyBP2 return  11")
	local oldBP = obj.BP
	if oldBP == nil then
		oldBP = 0
	end
	if obj.MaxBP == nil then
		obj.MaxBP = 0
	end
	local newBP = oldBP + BPCount
	if newBP > obj.MaxBP then
		newBP = obj.MaxBP
	end
	if newBP < 0 then
		newBP = 0
	end
	--XCLOG("OK SHOW RestoreEnemyBP2 return  22")
	-- SetCmdBtnBP(kSideEnemySide, PosToCmdIndex(Pos), newBP, obj.MaxBP)
	--XCLOG("OK SHOW RestoreEnemyBP2 return  33")
	local X, Y 			= StandPointToXY(kSideEnemySide, Pos)
    X					= X + randNum(30) -  40
	--XCLOG("OK SHOW RestoreEnemyBP2 return  44")
    local BodyCenterY 	= Y - obj.RoleView.FootPosY / 2
    Y					= BodyCenterY + randNum(30) -  15
	--XCLOG("OK SHOW RestoreEnemyBP2 return  55" .. BPCount)
    ShowBP(X, Y, kSideEnemySide, Pos, BPCount)
	-- ShowBP(X, Y, Pos, BPCount)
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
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
	
	MissEffectPool[index].bv:setPositionTrans(posX, posY, posX, posY - 100, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "MissAttackShowDone", index)
	MissEffectPool[index].bv:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.6, 0.0, "", "", "", 0)
end

function MissAttackShowDone(ft, c, ud)
	MissEffectPool[ud].available = true
	MissEffectPool[ud].bv:setPosition(0, 0)
	MissEffectPool[ud].bv:setHide(true)
end




-- *************************************************************************************************************
-- Boss Burst Attack Effect Functions ---
-- *************************************************************************************************************

function PlayBossBurstAttackParticleFX(Pos, DuringTime)
	IncInProgressActionCount()
	PlaySoundEffect(SoundEffectIDTable["mx25_buff"], false)
	local obj = nil
	if BattleInfo ~= nil and BattleInfo[BattleCurrentIndex] ~= nil and BattleInfo[BattleCurrentIndex].EnemyInfo ~= nil then
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
	end
	-- --XCLOG("TRACE_BIGSKILL PlayBossBurstAttackParticleFX"
	-- 	.. " battleIndex:" .. tostring(BattleCurrentIndex)
	-- 	.. " pos:" .. tostring(Pos)
	-- 	.. " duringTime:" .. tostring(DuringTime)
	-- 	.. " objNil:" .. tostring(obj == nil)
	-- 	.. " bigSkillId:" .. tostring(obj and obj.InfoTable and obj.InfoTable.bigSkillId)
	-- 	.. " bigSkillInfoNil:" .. tostring(obj == nil or obj.BigSkillInfo == nil)
	-- 	.. " bp:" .. tostring(obj and obj.BP)
	-- 	.. " maxBP:" .. tostring(obj and obj.MaxBP)
	-- 	.. " currentEnemyAttackType:" .. tostring(CurrentEnemyAttackType[Pos]))
		
	MainFrame_BattleFieldFrame_Field_BL:enableBrightnessDecay(0.25)
	
	local bv = DPFXTable[kSideEnemySide][Pos].BaseView[0]
	local fx = DPFXTable[kSideEnemySide][Pos].FXView[0]
	if bv == nil or fx == nil then
		--XCLOG("OK IN PlayBossBurstAttackParticleFX RETURN ")
		return
	end
	bv:setHide(false)
	fx:setHide(false)
	fx:setParticleAciton("bossbf")
    fx:setParticleLoop(1)
	bv:setDelayEvent(DuringTime, "OnBossBurstAttackParticleFXPlayEnd", Pos, kBattleMainIUGroupID)
end

function OnBossBurstAttackParticleFXPlayEnd(ft, c, Pos)
	DecInProgressActionCount()
	MainFrame_BattleFieldFrame_Field_BL:disableBrightnessDecay()
	DPFXTable[kSideEnemySide][Pos].BaseView[0]:setHide(true)
	DPFXTable[kSideEnemySide][Pos].FXView[0]:setHide(true)
    local obj = BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]
    --XCLOG("OnBossBurstAttackParticleFXPlayEnd.  ")
    --XCLOG("BattleCurrentIndex: "..tostring(BattleCurrentIndex).." pos : "..tostring(Pos))
    -- --XCLOG("TRACE_BIGSKILL OnBossBurstAttackParticleFXPlayEnd BEFORE_INDEX"
	-- 	.. " battleIndex:" .. tostring(BattleCurrentIndex)
	-- 	.. " pos:" .. tostring(Pos)
	-- 	.. " objNil:" .. tostring(obj == nil)
	-- 	.. " name:" .. tostring(obj and obj.Name)
	-- 	.. " enemyType:" .. tostring(obj and obj.InfoTable and obj.InfoTable.enemyType)
	-- 	.. " bigSkillId:" .. tostring(obj and obj.InfoTable and obj.InfoTable.bigSkillId)
	-- 	.. " bigSkillInfoNil:" .. tostring(obj == nil or obj.BigSkillInfo == nil)
	-- 	.. " bigBatterNum:" .. tostring(obj and obj.BigBatterNum)
	-- 	.. " bp:" .. tostring(obj and obj.BP)
	-- 	.. " maxBP:" .. tostring(obj and obj.MaxBP)
	-- 	.. " currentEnemyAttackType:" .. tostring(CurrentEnemyAttackType[Pos]))
    --XCLOG("obj: "..tostring(json4lua_encode(obj.BigSkillInfo)))
	local tn = obj.BigSkillInfo.targetNum
	local ev = obj.BigSkillInfo.effectType
	local targetPos = nil
	obj.RoleView.RandomTargets = nil 
	obj.RoleView.RandomTargets = {}
	--XCLOG("BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]..bigskillid .." .. tostring(obj.BigSkillInfo.id) )
	--XCLOG("BattleInfo[BattleCurrentIndex].EnemyInfo[Pos]..tn .." .. tostring(tn) )
    obj.CurrentTargetNum = tn
	if tn ~= nil and tn > 10  and tn < 50 then
    	if tn == 41 then	
	 		--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. one ..:")
			obj.RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 1)	
			for i,v in pairs(obj.RoleView.RandomTargets) do
				--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. .. ..:" .. v)
			end
		elseif tn == 42 then
			--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. two ..:")
			obj.RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 2)
			for i,v in pairs(obj.RoleView.RandomTargets) do
				--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. ... ..:" .. v)
			end
		elseif tn == 43 then
			--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. three ..:")
			obj.RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 3)	
		elseif tn == 44 then
			--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. four ..:")
			obj.RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 4)
		elseif tn == 45 then
			--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. five ..:")
			obj.RoleView.RandomTargets = AutoSelectPos(kSideOurSide, 5)
		end
		targetPos = AutoDecideOurTeamPos2(obj.RoleView.RandomTargets)
	elseif tn > 60 then
		if tn == 61 then
			obj.RoleView.RandomTargets = AutoDecideMaxHPPos(kSideEnemySide)
		elseif  tn == 62 then
			obj.RoleView.RandomTargets = AutoDecideMinHPPos(kSideEnemySide)
		elseif tn == 81 then
			obj.RoleView.RandomTargets = AutoDecideMaxHPPos(kSideOurSide)
		elseif tn == 82 then
			obj.RoleView.RandomTargets = AutoDecideMinHPPos(kSideOurSide)

		elseif tn == 63 then
			obj.RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideEnemySide)
		elseif tn == 64 then
			obj.RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideEnemySide)
		elseif tn == 83 then
			obj.RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideOurSide)
		elseif tn == 84 then
			obj.RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideOurSide)

		elseif tn == 71 then
			obj.RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideEnemySide)
		elseif tn == 72 then
			obj.RoleView.RandomTargets = AutoDecideMinAttackPos(kSideEnemySide)
		elseif  tn == 73 then
			obj.RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideOurSide)
		elseif tn == 74 then
			obj.RoleView.RandomTargets = AutoDecideMinAttackPos(kSideOurSide)

		elseif tn == 75 then
			obj.RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideEnemySide)
		elseif tn == 76 then
			obj.RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideEnemySide)
		elseif tn == 77 then	
			obj.RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideOurSide)
		elseif tn == 78 then
			obj.RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideOurSide)
		
		end
		-- if tn == 77 then	
	 	-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 77 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMaxSpeedPos(kSideOurSide)
		-- elseif tn == 78 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 78 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMinSpeedPos(kSideOurSide)
		-- elseif tn == 73 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 73 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMaxAttackPos(kSideOurSide)
		-- elseif tn == 74 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 74 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMinAttackPos(kSideOurSide)
		-- elseif tn == 81 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd ..  81 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMaxHPPos(kSideOurSide)
		-- elseif tn == 82 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 82 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMinHPPos(kSideOurSide)
		-- elseif tn == 83 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 83 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMaxCriticalPos(kSideOurSide)
		-- elseif tn == 84 then
		-- 	--XCLOG("OK IN OnBossBurstAttackParticleFXPlayEnd .. 84 ..:")
		-- 	obj.RoleView.RandomTargets = AutoDecideMinCriticalPos(kSideOurSide)
		-- end	
		targetPos = AutoDecideOurTeamPos2(obj.RoleView.RandomTargets)
	else
		--obj.RoleView.RandomTargets = AutoDecideOurTeamPosByHatred()
		--table.insert( obj.RoleView.RandomTargets,4)
		--targetPos = AutoDecideOurTeamPos2(obj.RoleView.RandomTargets)
		if tn == 1 and ev == 3 then
			targetPos = Pos
			table.insert(obj.RoleView.RandomTargets, Pos)
		elseif tn == 1 and ev == 2 then
			targetPos = Pos
			table.insert(obj.RoleView.RandomTargets, Pos)
		else
			targetPos = AutoDecideOurTeamPosByHatred()
			table.insert(obj.RoleView.RandomTargets, targetPos)
			--XCLOG("dfsdfrgdfhfghfg..hfj....." .. targetPos)
		end
		
	end

	if tn ~= nil and tn > 50 then
    	obj.RoleView.RandomTargets = nil 
		obj.RoleView.RandomTargets = {}
    	if tn == 51 then	
	 		--XCLOG("OK IN OnSwipeUpCommandButton .5. one ..:")
	 		if ev == 2 then
				obj.RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 1)
			end
		elseif tn == 52 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. two ..:")
			if ev == 2 then
				--XCLOG("hhshdfjd.ev == 2")
				obj.RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 2)
			end	
			for i,v in pairs(obj.RoleView.RandomTargets) do
				--XCLOG("OK IN OnSwipeUpCommandButton .5. ... ..:" .. v)
			end
		elseif tn == 53 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. three ..:")
			if ev == 2 then
				obj.RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 3)
			end
		elseif tn == 54 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. four ..:")
			if ev == 2 then
				obj.RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 4)
			end
		elseif tn == 55 then
			--XCLOG("OK IN OnSwipeUpCommandButton .5. five ..:")
			if ev == 2 then
				obj.RoleView.RandomTargets = AutoSelectNotFullHPPos(kSideEnemySide, 5)
			end
		end	
	end
	--local targetPos = AutoDecideOurTeamPosByHatred()
	if targetPos ~= nil then
		--XCLOG("dfsdfrgdfhfghfg..hfjd....." .. targetPos)
		TriggerOneEnemyAttack(kActionIDBurstAttack, Pos, targetPos)

	end
end




-- *************************************************************************************************************
-- BP ball Effect Functions ---
-- *************************************************************************************************************
bpstartfx = {}
bpstartfx[0]  = "png/battle/bpfx/start/1.png"
bpstartfx[1]  = "png/battle/bpfx/start/2.png"
bpstartfx[2]  = "png/battle/bpfx/start/3.png"
bpstartfx[3]  = "png/battle/bpfx/start/4.png"
bpstartfx[4]  = "png/battle/bpfx/start/5.png"
bpstartfx[5]  = "png/battle/bpfx/start/6.png"
bpstartfx[6]  = "png/battle/bpfx/start/7.png"
bpstartfx[7]  = "png/battle/bpfx/start/8.png"
bpstartfx[8]  = "png/battle/bpfx/start/9.png"
bpstartfx[9]  = "png/battle/bpfx/start/10.png"
bpstartfx[10] = "png/battle/bpfx/start/11.png"
bpstartfx[11] = "png/battle/bpfx/start/12.png"
bpstartfx[12] = "png/battle/bpfx/start/13.png"
bpstartfx[13] = "png/battle/bpfx/start/14.png"
bpstartfx[14] = "png/battle/bpfx/start/15.png"

bpendfx = {}
bpendfx[0]  = "png/battle/bpfx/end/1.png"
bpendfx[1]  = "png/battle/bpfx/end/2.png"
bpendfx[2]  = "png/battle/bpfx/end/3.png"
bpendfx[3]  = "png/battle/bpfx/end/4.png"
bpendfx[4]  = "png/battle/bpfx/end/5.png"
bpendfx[5]  = "png/battle/bpfx/end/6.png"
bpendfx[6]  = "png/battle/bpfx/end/7.png"
bpendfx[7]  = "png/battle/bpfx/end/8.png"
bpendfx[8]  = "png/battle/bpfx/end/9.png"
bpendfx[9]  = "png/battle/bpfx/end/10.png"
bpendfx[10] = "png/battle/bpfx/end/11.png"
bpendfx[11] = "png/battle/bpfx/end/12.png"

bpfxDark = {}
bpfxDark[0] = "png/battle/bpfx/dark/2/1.png"
bpfxDark[1] = "png/battle/bpfx/dark/2/2.png"
bpfxDark[2] = "png/battle/bpfx/dark/2/3.png"
bpfxDark[3] = "png/battle/bpfx/dark/2/4.png"
bpfxDark[4] = "png/battle/bpfx/dark/2/5.png"
bpfxDark[5] = "png/battle/bpfx/dark/2/6.png"
bpfxDark[6] = "png/battle/bpfx/dark/2/7.png"
bpfxDark[7] = "png/battle/bpfx/dark/2/8.png"
bpfxDark[8] = "png/battle/bpfx/dark/2/9.png"
bpfxDark[9] = "png/battle/bpfx/dark/2/10.png"
bpfxDark[10] = "png/battle/bpfx/dark/2/11.png"
bpfxDark[11] = "png/battle/bpfx/dark/2/12.png"
bpfxDark[12] = "png/battle/bpfx/dark/2/13.png"
bpfxDark[13] = "png/battle/bpfx/dark/2/14.png"
bpfxDark[14] = "png/battle/bpfx/dark/2/15.png"
bpfxDark[15] = "png/battle/bpfx/dark/2/16.png"
bpfxDark[16] = "png/battle/bpfx/dark/2/17.png"
bpfxDark[17] = "png/battle/bpfx/dark/2/18.png"
bpfxDark[18] = "png/battle/bpfx/dark/2/19.png"
bpfxDark[19] = "png/battle/bpfx/dark/2/20.png"
bpfxDark[20] = "png/battle/bpfx/dark/2/21.png"
bpfxDark[21] = "png/battle/bpfx/dark/2/22.png"
bpfxDark[22] = "png/battle/bpfx/dark/2/23.png"
bpfxDark[23] = "png/battle/bpfx/dark/2/24.png"
bpfxDark[24] = "png/battle/bpfx/dark/2/25.png"
bpfxDark[25] = "png/battle/bpfx/dark/2/26.png"
bpfxDark[26] = "png/battle/bpfx/dark/2/27.png"
bpfxDark[27] = "png/battle/bpfx/dark/2/28.png"
bpfxDark[28] = "png/battle/bpfx/dark/2/29.png"
bpfxDark[29] = "png/battle/bpfx/dark/2/30.png"
bpfxDark[30] = "png/battle/bpfx/dark/2/31.png"
bpfxDark[31] = "png/battle/bpfx/dark/2/32.png"
bpfxFire = {}
bpfxFire[0] = "png/battle/bpfx/fire/2/1.png"
bpfxFire[1] = "png/battle/bpfx/fire/2/2.png"
bpfxFire[2] = "png/battle/bpfx/fire/2/3.png"
bpfxFire[3] = "png/battle/bpfx/fire/2/4.png"
bpfxFire[4] = "png/battle/bpfx/fire/2/5.png"
bpfxFire[5] = "png/battle/bpfx/fire/2/6.png"
bpfxFire[6] = "png/battle/bpfx/fire/2/7.png"
bpfxFire[7] = "png/battle/bpfx/fire/2/8.png"
bpfxFire[8] = "png/battle/bpfx/fire/2/9.png"
bpfxFire[9] = "png/battle/bpfx/fire/2/10.png"
bpfxFire[10] = "png/battle/bpfx/fire/2/11.png"
bpfxFire[11] = "png/battle/bpfx/fire/2/12.png"
bpfxFire[12] = "png/battle/bpfx/fire/2/13.png"
bpfxFire[13] = "png/battle/bpfx/fire/2/14.png"
bpfxFire[14] = "png/battle/bpfx/fire/2/15.png"
bpfxFire[15] = "png/battle/bpfx/fire/2/16.png"
bpfxFire[16] = "png/battle/bpfx/fire/2/17.png"
bpfxFire[17] = "png/battle/bpfx/fire/2/18.png"
bpfxFire[18] = "png/battle/bpfx/fire/2/19.png"
bpfxFire[19] = "png/battle/bpfx/fire/2/20.png"
bpfxFire[20] = "png/battle/bpfx/fire/2/21.png"
bpfxFire[21] = "png/battle/bpfx/fire/2/22.png"
bpfxFire[22] = "png/battle/bpfx/fire/2/23.png"
bpfxFire[23] = "png/battle/bpfx/fire/2/24.png"
bpfxFire[24] = "png/battle/bpfx/fire/2/25.png"
bpfxFire[25] = "png/battle/bpfx/fire/2/26.png"
bpfxFire[26] = "png/battle/bpfx/fire/2/27.png"
bpfxFire[27] = "png/battle/bpfx/fire/2/28.png"
bpfxFire[28] = "png/battle/bpfx/fire/2/29.png"
bpfxFire[29] = "png/battle/bpfx/fire/2/30.png"
bpfxFire[30] = "png/battle/bpfx/fire/2/31.png"
bpfxFire[31] = "png/battle/bpfx/fire/2/32.png"
bpfxWater = {}
bpfxWater[0] = "png/battle/bpfx/water/2/1.png"
bpfxWater[1] = "png/battle/bpfx/water/2/2.png"
bpfxWater[2] = "png/battle/bpfx/water/2/3.png"
bpfxWater[3] = "png/battle/bpfx/water/2/4.png"
bpfxWater[4] = "png/battle/bpfx/water/2/5.png"
bpfxWater[5] = "png/battle/bpfx/water/2/6.png"
bpfxWater[6] = "png/battle/bpfx/water/2/7.png"
bpfxWater[7] = "png/battle/bpfx/water/2/8.png"
bpfxWater[8] = "png/battle/bpfx/water/2/9.png"
bpfxWater[9] = "png/battle/bpfx/water/2/10.png"
bpfxWater[10] = "png/battle/bpfx/water/2/11.png"
bpfxWater[11] = "png/battle/bpfx/water/2/12.png"
bpfxWater[12] = "png/battle/bpfx/water/2/13.png"
bpfxWater[13] = "png/battle/bpfx/water/2/14.png"
bpfxWater[14] = "png/battle/bpfx/water/2/15.png"
bpfxWater[15] = "png/battle/bpfx/water/2/16.png"
bpfxWater[16] = "png/battle/bpfx/water/2/17.png"
bpfxWater[17] = "png/battle/bpfx/water/2/18.png"
bpfxWater[18] = "png/battle/bpfx/water/2/19.png"
bpfxWater[19] = "png/battle/bpfx/water/2/20.png"
bpfxWater[20] = "png/battle/bpfx/water/2/21.png"
bpfxWater[21] = "png/battle/bpfx/water/2/22.png"
bpfxWater[22] = "png/battle/bpfx/water/2/23.png"
bpfxWater[23] = "png/battle/bpfx/water/2/24.png"
bpfxWater[24] = "png/battle/bpfx/water/2/25.png"
bpfxWater[25] = "png/battle/bpfx/water/2/26.png"
bpfxWater[26] = "png/battle/bpfx/water/2/27.png"
bpfxWater[27] = "png/battle/bpfx/water/2/28.png"
bpfxWater[28] = "png/battle/bpfx/water/2/29.png"
bpfxWater[29] = "png/battle/bpfx/water/2/30.png"
bpfxWater[30] = "png/battle/bpfx/water/2/31.png"
bpfxWater[31] = "png/battle/bpfx/water/2/32.png"
bpfxLight = {}
bpfxLight[0] = "png/battle/bpfx/light/2/1.png"
bpfxLight[1] = "png/battle/bpfx/light/2/2.png"
bpfxLight[2] = "png/battle/bpfx/light/2/3.png"
bpfxLight[3] = "png/battle/bpfx/light/2/4.png"
bpfxLight[4] = "png/battle/bpfx/light/2/5.png"
bpfxLight[5] = "png/battle/bpfx/light/2/6.png"
bpfxLight[6] = "png/battle/bpfx/light/2/7.png"
bpfxLight[7] = "png/battle/bpfx/light/2/8.png"
bpfxLight[8] = "png/battle/bpfx/light/2/9.png"
bpfxLight[9] = "png/battle/bpfx/light/2/10.png"
bpfxLight[10] = "png/battle/bpfx/light/2/11.png"
bpfxLight[11] = "png/battle/bpfx/light/2/12.png"
bpfxLight[12] = "png/battle/bpfx/light/2/13.png"
bpfxLight[13] = "png/battle/bpfx/light/2/14.png"
bpfxLight[14] = "png/battle/bpfx/light/2/15.png"
bpfxLight[15] = "png/battle/bpfx/light/2/16.png"
bpfxLight[16] = "png/battle/bpfx/light/2/17.png"
bpfxLight[17] = "png/battle/bpfx/light/2/18.png"
bpfxLight[18] = "png/battle/bpfx/light/2/19.png"
bpfxLight[19] = "png/battle/bpfx/light/2/20.png"
bpfxLight[20] = "png/battle/bpfx/light/2/21.png"
bpfxLight[21] = "png/battle/bpfx/light/2/22.png"
bpfxLight[22] = "png/battle/bpfx/light/2/23.png"
bpfxLight[23] = "png/battle/bpfx/light/2/24.png"
bpfxLight[24] = "png/battle/bpfx/light/2/25.png"
bpfxLight[25] = "png/battle/bpfx/light/2/26.png"
bpfxLight[26] = "png/battle/bpfx/light/2/27.png"
bpfxLight[27] = "png/battle/bpfx/light/2/28.png"
bpfxLight[28] = "png/battle/bpfx/light/2/29.png"
bpfxLight[29] = "png/battle/bpfx/light/2/30.png"
bpfxLight[30] = "png/battle/bpfx/light/2/31.png"
bpfxLight[31] = "png/battle/bpfx/light/2/32.png"
bpfxThunder = {}
bpfxThunder[0] = "png/battle/bpfx/thunder/2/1.png"
bpfxThunder[1] = "png/battle/bpfx/thunder/2/2.png"
bpfxThunder[2] = "png/battle/bpfx/thunder/2/3.png"
bpfxThunder[3] = "png/battle/bpfx/thunder/2/4.png"
bpfxThunder[4] = "png/battle/bpfx/thunder/2/5.png"
bpfxThunder[5] = "png/battle/bpfx/thunder/2/6.png"
bpfxThunder[6] = "png/battle/bpfx/thunder/2/7.png"
bpfxThunder[7] = "png/battle/bpfx/thunder/2/8.png"
bpfxThunder[8] = "png/battle/bpfx/thunder/2/9.png"
bpfxThunder[9] = "png/battle/bpfx/thunder/2/10.png"
bpfxThunder[10] = "png/battle/bpfx/thunder/2/11.png"
bpfxThunder[11] = "png/battle/bpfx/thunder/2/12.png"
bpfxThunder[12] = "png/battle/bpfx/thunder/2/13.png"
bpfxThunder[13] = "png/battle/bpfx/thunder/2/14.png"
bpfxThunder[14] = "png/battle/bpfx/thunder/2/15.png"
bpfxThunder[15] = "png/battle/bpfx/thunder/2/16.png"
bpfxThunder[16] = "png/battle/bpfx/thunder/2/17.png"
bpfxThunder[17] = "png/battle/bpfx/thunder/2/18.png"
bpfxThunder[18] = "png/battle/bpfx/thunder/2/19.png"
bpfxThunder[19] = "png/battle/bpfx/thunder/2/20.png"
bpfxThunder[20] = "png/battle/bpfx/thunder/2/21.png"
bpfxThunder[21] = "png/battle/bpfx/thunder/2/22.png"
bpfxThunder[22] = "png/battle/bpfx/thunder/2/23.png"
bpfxThunder[23] = "png/battle/bpfx/thunder/2/24.png"
bpfxThunder[24] = "png/battle/bpfx/thunder/2/25.png"
bpfxThunder[25] = "png/battle/bpfx/thunder/2/26.png"
bpfxThunder[26] = "png/battle/bpfx/thunder/2/27.png"
bpfxThunder[27] = "png/battle/bpfx/thunder/2/28.png"
bpfxThunder[28] = "png/battle/bpfx/thunder/2/29.png"
bpfxThunder[29] = "png/battle/bpfx/thunder/2/30.png"
bpfxThunder[30] = "png/battle/bpfx/thunder/2/31.png"
bpfxThunder[31] = "png/battle/bpfx/thunder/2/32.png"


kBPBallOn = 0
kBPBallOff = 1
kBPBallDisabled = -1

BPballAnimationTimer = nil
BPballButton = nil
BPballState = nil

BPballIsStarting = {}
BPballIsEnding = {}

BPballFC1 = {}
BPballFC2 = {}
BPballFC3 = {}
BPballElement = {}

BPballFrame = {}
BPballBg = {}
BPballFX = {}
BPballSp = {}
BPballStartFX = {}
BPballStartFXFrame = {}
BPballEndFX	= {}
BPballEndFXFrame = {}
BPballBtn = {}

bpfxImg1 = nil
bpfxImg2 = {}
bpfxImg3 = nil

function BPballInit()

	bpfxImg2[ELEMENT_FIRE] 		= bpfxFire
	bpfxImg2[ELEMENT_WATER] 	= bpfxWater
	bpfxImg2[ELEMENT_THUNDER] 	= bpfxThunder
	bpfxImg2[ELEMENT_LIGHT] 	= bpfxLight
	bpfxImg2[ELEMENT_DARK] 		= bpfxDark
	
	BPballFrame[0] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame0
	BPballFrame[1] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame1
	BPballFrame[2] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame2
	BPballFrame[3] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame3
	BPballFrame[4] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame4
	BPballFrame[5] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame5

	BPballBg[0] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame0_bg
	BPballBg[1] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame1_bg
	BPballBg[2] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame2_bg
	BPballBg[3] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame3_bg
	BPballBg[4] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame4_bg
	BPballBg[5] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame5_bg


	BPballFX[0] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame0_fx
	BPballFX[1] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame1_fx
	BPballFX[2] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame2_fx
	BPballFX[3] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame3_fx
	BPballFX[4] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame4_fx
	BPballFX[5] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame5_fx

	BPballSp[0] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame0_sp
	BPballSp[1] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame1_sp
	BPballSp[2] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame2_sp
	BPballSp[3] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame3_sp
	BPballSp[4] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame4_sp
	BPballSp[5] = MainFrame_ControlPanelFrame_CommandFrame_BPBallFrame5_sp

	BPballBtn[0] = MainFrame_ControlPanelFrame_CommandFrame_10
	BPballBtn[1] = MainFrame_ControlPanelFrame_CommandFrame_20
	BPballBtn[2] = MainFrame_ControlPanelFrame_CommandFrame_30
	BPballBtn[3] = MainFrame_ControlPanelFrame_CommandFrame_40
	BPballBtn[4] = MainFrame_ControlPanelFrame_CommandFrame_50
	BPballBtn[5] = MainFrame_ControlPanelFrame_CommandFrame_60

	BPballStartFX[0] = MainFrame_ControlPanelFrame_CommandFrame_bpfx1_fx
	BPballStartFX[1] = MainFrame_ControlPanelFrame_CommandFrame_bpfx2_fx
	BPballStartFX[2] = MainFrame_ControlPanelFrame_CommandFrame_bpfx3_fx
	BPballStartFX[3] = MainFrame_ControlPanelFrame_CommandFrame_bpfx4_fx
	BPballStartFX[4] = MainFrame_ControlPanelFrame_CommandFrame_bpfx5_fx
	BPballStartFX[5] = MainFrame_ControlPanelFrame_CommandFrame_bpfx6_fx

	BPballStartFXFrame[0] = MainFrame_ControlPanelFrame_CommandFrame_bpfx1
	BPballStartFXFrame[1] = MainFrame_ControlPanelFrame_CommandFrame_bpfx2
	BPballStartFXFrame[2] = MainFrame_ControlPanelFrame_CommandFrame_bpfx3
	BPballStartFXFrame[3] = MainFrame_ControlPanelFrame_CommandFrame_bpfx4
	BPballStartFXFrame[4] = MainFrame_ControlPanelFrame_CommandFrame_bpfx5
	BPballStartFXFrame[5] = MainFrame_ControlPanelFrame_CommandFrame_bpfx6

	BPballEndFX[0] = MainFrame_ControlPanelFrame_CommandFrame_bpfx1_fx
	BPballEndFX[1] = MainFrame_ControlPanelFrame_CommandFrame_bpfx2_fx
	BPballEndFX[2] = MainFrame_ControlPanelFrame_CommandFrame_bpfx3_fx
	BPballEndFX[3] = MainFrame_ControlPanelFrame_CommandFrame_bpfx4_fx
	BPballEndFX[4] = MainFrame_ControlPanelFrame_CommandFrame_bpfx5_fx
	BPballEndFX[5] = MainFrame_ControlPanelFrame_CommandFrame_bpfx6_fx

	BPballEndFXFrame[0] = MainFrame_ControlPanelFrame_CommandFrame_bpfx1
	BPballEndFXFrame[1] = MainFrame_ControlPanelFrame_CommandFrame_bpfx2
	BPballEndFXFrame[2] = MainFrame_ControlPanelFrame_CommandFrame_bpfx3
	BPballEndFXFrame[3] = MainFrame_ControlPanelFrame_CommandFrame_bpfx4
	BPballEndFXFrame[4] = MainFrame_ControlPanelFrame_CommandFrame_bpfx5
	BPballEndFXFrame[5] = MainFrame_ControlPanelFrame_CommandFrame_bpfx6

	for i = 0, 14 do
		thisGroup:RetainImage(bpstartfx[i])
	end

	for i = 0, 11 do
		thisGroup:RetainImage(bpendfx[i])
	end

	BPballState = {}
	
	BPballAnimationTimer = thisGroup:StoneTimerRegisterCallBack("BPballAnimationTimerFunction", 0, true)                   --注册，开启定时器
	StoneTimerEnableTimer(BPballAnimationTimer)

	ResetBPball()
end

function ResetBPball()
	for i = 0, 5 do
		DisableBPBall(i)
		BPballFC1[i] = 0
		BPballFC2[i] = randNum(32)
		BPballFC3[i] = 0
		BPballElement[i] 	= 0
		BPballIsStarting[i] = false
		BPballIsEnding[i] 	= false
		BPballStartFXFrame[i]:setHide(true)
		BPballEndFXFrame[i]:setHide(true)
	end
	HideBPballIndicatorPosX()
end

function BPballAnimationTimerFunction(ft, c, ud)
	for i = 0, 5 do
		-- --XCLOG("OK IN BPballAnimationTimerFunction " .. i .. "  " .. tostring(BPballState[i]))
		if BPballState[i] == kBPBallOn then
			BPballFC2[i] = int((BPballFC2[i] + 1) % 32)
			BPballFX[i]:setImage(bpfxImg2[BPballElement[i]][BPballFC2[i]])
		end
		if BPballIsStarting[i] == true then
			BPballFC1[i] = int((BPballFC1[i] + 1) % 15)
			-- --XCLOG("ok in BPballAnimationTimerFunction .. bpstartfx[BPballFC1[i]]: " .. tostring(bpstartfx[BPballFC1[i]]))
			BPballStartFX[i]:setImage(bpstartfx[BPballFC1[i]])
			if BPballFC1[i] == 0 then
				-- --XCLOG("ok in BPballAnimationTimerFunction .. end i:" .. i .. " BPballFC1[i]:" .. BPballFC1[i])
				BPballIsStarting[i] = false
				BPballStartFXFrame[i]:setHide(true)
			end
		end
		if BPballIsEnding[i] == true then
			BPballFC3[i] = int((BPballFC3[i] + 1) % 12)
			BPballEndFX[i]:setImage(bpendfx[BPballFC3[i]])
			if BPballFC3[i] == 0 then
				BPballIsEnding[i] = false
				BPballEndFXFrame[i]:setHide(true)
			end
		end
	end
end	

function BPballSetupElement(CmdSlotID, Element)
	--Element = int((CmdSlotID + 1) % 5) + 1
	BPballElement[CmdSlotID] = Element
	-- --XCLOG("ok in BPballSetupElement .. CmdSlotID:" .. CmdSlotID .. " Element:" .. Element)
	for i = 0, 31 do
		thisGroup:RetainDynamicImage(bpfxImg2[Element][i])
	end
end

function BPballReleaseFXImg()
	local e = 0
	for p = 0, 5 do
		e = BPballElement[p]
		if e > 0 then
			for i = 0, 31 do
				thisGroup:ReleaseDynamicImage(bpfxImg2[e][i])
			end
		end
	end
end

function EnableBPBall(CmdSlotID)
	BPballState[CmdSlotID] = kBPBallOff
	BPballBtn[CmdSlotID]:setHide(true)
	BPballSp[CmdSlotID]:setHide(false)
	BPballFX[CmdSlotID]:setHide(true)
	BPballBg[CmdSlotID]:setHide(false)
end

function DisableBPBall(CmdSlotID)
	BPballState[CmdSlotID] = kBPBallDisabled
	BPballBtn[CmdSlotID]:setHide(true)
	BPballSp[CmdSlotID]:setHide(true)
	BPballFX[CmdSlotID]:setHide(true)
	BPballBg[CmdSlotID]:setHide(false)
end

function TurnOnBPBall(CmdSlotID)
	--XCLOG("OK IN TurnOnBPBall .. CmdSlotID:" .. CmdSlotID)
	if BPballState[CmdSlotID] == kBPBallDisabled then
		return
	end
	if BPballState[CmdSlotID] == kBPBallOn then
		return
	end
	BPballIsStarting[CmdSlotID] = true
	BPballStartFXFrame[CmdSlotID]:setHide(false)
	BPballState[CmdSlotID] = kBPBallOn
	BPballBg[CmdSlotID]:setHide(true)
	BPballFX[CmdSlotID]:setHide(false)
	TryToggleOnBPBallBtn(CmdSlotID)
end

function TurnOffBPBall(CmdSlotID)
	--XCLOG("OK IN TurnOffBPBall .. CmdSlotID:" .. CmdSlotID)
	if BPballState[CmdSlotID] == kBPBallDisabled then
		return
	end
	if BPballState[CmdSlotID] == kBPBallOff then
		return
	end
	BPballIsEnding[CmdSlotID] = true
	BPballEndFXFrame[CmdSlotID]:setHide(false)
	BPballState[CmdSlotID] = kBPBallOff
	BPballBg[CmdSlotID]:setHide(false)
	BPballFX[CmdSlotID]:setHide(true)
end

function TryToggleOnBPBallBtn(CmdSlotID)
	--XCLOG("OK IN TryToggleOnBPBallBtn .. CmdSlotID:" .. CmdSlotID)
	if BPballState[CmdSlotID] == kBPBallDisabled then
		return
	end
	if BPballState[CmdSlotID] == kBPBallOn then
		BPballBtn[CmdSlotID]:setHide(false)
	end
end

function ToggleOffBPBallBtn(CmdSlotID)
	--XCLOG("OK IN ToggleOffBPBallBtn .. CmdSlotID:" .. CmdSlotID)
	BPballBtn[CmdSlotID]:setHide(true)
end

function OnPressBPBallBtn(self)
	local i = tonumber(self:getTag())
	i = int(i / 10) - 1
	if i ~= nil and i >= 0 and i < 6 then
		if OurBurstAttackCanBeTriggered() == true then
			TurnOffBPBall(i)
			HideBPballIndicatorPosX()
			OnSwipeUpCommandButton(CommandBtn[i])
		end
	end
end



BPballIndicatorPosX = {[0]=5, 110, 214, 322, 427, 532}
function ShowBPballIndicatorPosX(CmdIndexID)
	MainFrame_ControlPanelFrame_CommandFrame_BPBallIndicator:setX(BPballIndicatorPosX[CmdIndexID])
	MainFrame_ControlPanelFrame_CommandFrame_BPBallIndicator:setHide(false)
end

function HideBPballIndicatorPosX()
	MainFrame_ControlPanelFrame_CommandFrame_BPBallIndicator:setHide(true)
end

-- *************************************************************************************************************
-- Round Limit Control Functions ---
-- *************************************************************************************************************
PVEBattleRoundCounter = 0
function RoundLimitCtrlInit()
	
end
GetBattleRoundCounterStrTable = {}
GetBattleRoundCounterStrTable[kGuanqiaTypeNormal] = "NormalBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeBoss] = "BossBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeElite] = "EliteBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeHeros] = "HerosBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeActivities] = "ActivitiesBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeElement] = "ElementBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeHUASHANLUNJIAN] = "LUNJIANBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeAlliance] = "AlliancePetBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeAllianceBattleBoss] = "BossAllianceBattleRoundCounter"
GetBattleRoundCounterStrTable[kGuanqiaTypeAllianceBattle] = "PlayerAllianceBattleRoundCounter"
function RoundLimitCtrlReset()
	local getBattleRoundCounterStr = ""
	if CurrentBattleStaticInfoTable ~= nil and CurrentBattleStaticInfoTable.type ~= nil and GetBattleRoundCounterStrTable[CurrentBattleStaticInfoTable.type] ~= nil then
		getBattleRoundCounterStr = GetBattleRoundCounterStrTable[CurrentBattleStaticInfoTable.type]
	end
	if CurrentBattleStaticInfoTable == nil  then
		--XCLOG("OK SHOW CurrentBattleStaticInfoTable == nil")
	elseif CurrentBattleStaticInfoTable.type == nil then
		--XCLOG("OK SHOW CurrentBattleStaticInfoTable.type == nil ")
	elseif GetBattleRoundCounterStrTable[CurrentBattleStaticInfoTable.type] == nil then
		--XCLOG("OK SHOW CurrentBattleStaticInfoTable.type == nil ")
	end
	--XCLOG("OK SHOW getBattleRoundCounterStr"..getBattleRoundCounterStr)
	if getBattleRoundCounterStr ~="" then
		local PVEBattleRoundLimitTable = GetDataFromDataCenterByKey("global_setting&&"..getBattleRoundCounterStr)
		if PVEBattleRoundLimitTable == nil then
			--XCLOG("OK SHOW PVEBattleRoundLimitTable == nil")
			PVEBattleRoundLimitTable = {}
			PVEBattleRoundLimitTable.value = 999
		end
		PVEBattleRoundLimit = PVEBattleRoundLimitTable.value
	end
	
	PVEBattleRoundCounter = 0
	if PVEBattleRoundLimit == 999 or PVEBattleRoundLimit == 100000 then
		RoundCounterView:setHide(true)
	else
		RoundCounterView:setHide(false)
		RoundCounterText:setText(PVEBattleRoundCounter.."/"..PVEBattleRoundLimit)
		local OffX = RoundCounterView:getX() + RoundCounterText:checkLabelStrWidth(PVEBattleRoundCounter.."/"..PVEBattleRoundLimit) + 60
		BTProgressView:setX(OffX)
	end
end

function IncreaseRoundCounter()
	PVEBattleRoundCounter = PVEBattleRoundCounter + 1
	RoundCounterText:setText(PVEBattleRoundCounter.."/"..PVEBattleRoundLimit)
	-- RoundCounterText:setText(GetMultiLang2("ml_BattleMainFrame&&Round", 2, PVEBattleRoundCounter, PVEBattleRoundLimit))
end

function IsRoundCounterExceeded()
	local  surplusRound =PVEBattleRoundLimit - PVEBattleRoundCounter 
	--XCLOG("OK SHOW IsRoundCounterExceeded " .. surplusRound)
	if surplusRound > 1 then
		HideRoundFXView()
	elseif surplusRound > 0 then
		if PVEBattleRoundLimit == 20 then
			ShowRoundFXView(19)
		elseif PVEBattleRoundLimit == 30 then
			ShowRoundFXView(29)
		end
	elseif surplusRound == 0 then
		--todo
		if PVEBattleRoundLimit == 20 then
			ShowRoundFXView(20)
		elseif PVEBattleRoundLimit == 30 then
			ShowRoundFXView(30)
		end
		RoundCounterView:setHide(true)
	end
	return (PVEBattleRoundCounter > PVEBattleRoundLimit)
end

function GetCurrentRoundCount()
	return PVEBattleRoundCounter
end

function ShowRoundFXView(RoundCount)
	--XCLOG("OK SHOW RoundCount" .. RoundCount)
	BattleEndTipView_FX:setHide(false)
	BattleEndTipView_FX:setParticleAciton("h"..RoundCount)
	BattleEndTipView_FX:setParticleLoop(1)
	BattleEndTipView_FX:setParticleCallbackWithUserData("HideRoundFXView", 0)
end
function HideRoundFXView(index)
	BattleEndTipView_FX:setHide(true)
end


-- ************************************************************************************************************************************
-- Item Drop Limiter
-- ************************************************************************************************************************************
ItemDropLimitTable = nil

function ItemDropLimitInit()
	ResetItemDropLimitTable()
end

function ResetItemDropLimitTable()
	ItemDropLimitTable = nil
	ItemDropLimitTable = GetDataFromDataCenterByKey("item_drop_limit")
end

function RegisterDrops(itemID, Amount)
	if ItemDropLimitTable == nil then
		--XCLOG("ok in RegisterDrops ... ItemDropLimitTable == nil")
		return
	end
	--XCLOG("ok in RegisterDrops ... itemID:" .. tostring(itemID) .. " Amount:" .. tostring(Amount))
	local l = ItemDropLimitTable[tostring(itemID)]
	if l == nil then
		--XCLOG("ok in RegisterDrops ... l == nil")
		return
	end
	if CurrentBattleStaticInfoTable == nil then
		return
	end
	if l.current == nil then
		ItemDropLimitTable[tostring(itemID)].current = 0
	end
	local LimitTable = ItemDropLimitTable[tostring(itemID)].battleTypeLimit
	for i=1,#LimitTable do
		--XCLOG("ok in DropAmountUpToLimit ... l.battleType:" .. tostring(LimitTable[i][1]))
		if LimitTable[i][1] == 0 or LimitTable[i][1] == CurrentBattleStaticInfoTable.type then
			ItemDropLimitTable[tostring(itemID)].current = ItemDropLimitTable[tostring(itemID)].current + Amount
		end
	end
	-- if l.battleType == 0 or l.battleType == CurrentBattleStaticInfoTable.type then
	-- 	ItemDropLimitTable[tostring(itemID)].current = ItemDropLimitTable[tostring(itemID)].current + Amount
	-- else
	-- 	return
	-- end
end

function DropAmountUpToLimit(itemID, Amount)
	if ItemDropLimitTable == nil then
		--XCLOG("ok in DropAmountUpToLimit ... ItemDropLimitTable == nil")
		return false
	end
	--XCLOG("ok in DropAmountUpToLimit ... itemID:" .. tostring(itemID) .. " Amount:" .. tostring(Amount))
	local l = ItemDropLimitTable[tostring(itemID)]
	if l == nil then
		--XCLOG("ok in DropAmountUpToLimit ... l == nil")
		return true
	end
	if CurrentBattleStaticInfoTable == nil then
		return false
	end
	if l.current == nil then
		ItemDropLimitTable[tostring(itemID)].current = 0
	end
	
	--XCLOG("ok in DropAmountUpToLimit ... l.battleType222:" .. tostring(CurrentBattleStaticInfoTable.type))
	local LimitTable = ItemDropLimitTable[tostring(itemID)].battleTypeLimit
	for i=1,#LimitTable do
		--XCLOG("ok in DropAmountUpToLimit ... l.battleType:" .. tostring(LimitTable[i][1]))
		--XCLOG("ok in DropAmountUpToLimit ... l.battleType333:" .. tostring(LimitTable[i][2]))
		if LimitTable[i][1] == 0 or LimitTable[i][1] == CurrentBattleStaticInfoTable.type then
			if l.current + Amount > LimitTable[i][2] then
		 		return true
		 	else
		 		return false
		 	end
		end
	end
	return false
	-- if l.battleType == 0 or l.battleType == CurrentBattleStaticInfoTable.type then
	-- 	--XCLOG("ok in DropAmountUpToLimit ... l.current:" .. tostring(l.current) .. " l.limit:" .. tostring(l.limit))
	-- 	 if l.current + Amount > l.limit then
	-- 	 	return true
	-- 	 else
	-- 	 	return false
	-- 	 end
	-- else
	-- 	--XCLOG("ok in DropAmountUpToLimit ... no compare")
	-- 	return false
	-- end
end

function DropAmountUpToLimit2(itemID, Amount)
	if ItemDropLimitTable == nil then
		--XCLOG("ok in DropAmountUpToLimit ... ItemDropLimitTable == nil2")
		return false
	end
	--XCLOG("ok in DropAmountUpToLimit ... itemID:" .. tostring(itemID) .. " Amount:" .. tostring(Amount))
	local l = ItemDropLimitTable[tostring(itemID)]
	if l == nil then
		--XCLOG("ok in DropAmountUpToLimit ... l == nil2")
		return false
	end
	if CurrentBattleStaticInfoTable == nil then
		return false
	end
	if l.current == nil then
		ItemDropLimitTable[tostring(itemID)].current = 0
	end
	
	--XCLOG("ok in DropAmountUpToLimit ... l.battleType222:" .. tostring(CurrentBattleStaticInfoTable.type))
	local LimitTable = ItemDropLimitTable[tostring(itemID)].battleTypeLimit
	for i=1,#LimitTable do
		--XCLOG("ok in DropAmountUpToLimit ... l.battleType:" .. tostring(LimitTable[i][1]))
		--XCLOG("ok in DropAmountUpToLimit ... l.battleType333:" .. tostring(LimitTable[i][2]))
		if LimitTable[i][1] == 0 or LimitTable[i][1] == CurrentBattleStaticInfoTable.type then
			if l.current + Amount > LimitTable[i][2] then
		 		return true
		 	else
		 		return false
		 	end
		end
	end
	return false
end




-- ************************************************************************************************************************************
-- 每种关卡类型  怒气恢复值
-- ************************************************************************************************************************************

-- -- 关卡类型
-- kGuanqiaTypeNormal 			= 1
-- kGuanqiaTypeBoss			= 2
-- kGuanqiaTypeElite			= 3
-- kGuanqiaTypeHeros 			= 4
-- kGuanqiaTypeActivities		= 5
-- kGuanqiaTypeElement			= 6
-- kGuanqiaTypeHUASHANLUNJIAN 	= 7
-- kGuanqiaTypeAlliance		= 8

kOneRoundRestoreBP = {}
kOneRoundRestoreBP[kGuanqiaTypeNormal] = 5
kOneRoundRestoreBP[kGuanqiaTypeBoss] = 5
kOneRoundRestoreBP[kGuanqiaTypeElite] = 5
kOneRoundRestoreBP[kGuanqiaTypeHeros] = 5
kOneRoundRestoreBP[kGuanqiaTypeActivities] = 5
kOneRoundRestoreBP[kGuanqiaTypeElement] = 5
kOneRoundRestoreBP[kGuanqiaTypeHUASHANLUNJIAN] = 5
kOneRoundRestoreBP[kGuanqiaTypeAlliance] = 5


function GetTypeBPNumber(type)
	local kGuanqiaType = type
	if kGuanqiaType == nil then
		return 0
	else
 	return kOneRoundRestoreBP[kGuanqiaType]
    end
end






 --加载技能音效
 SkillVoiceTable={} --
 BattleMusicEffect=nil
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

--*************************************************
--帮派战
--*************************************************

function OnEventPreprocessAllianceBattlefieldInfo(is)
	ClearRookieGuideMask()
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	t[7]     			= is:readUTF8()
	t[8]                = is:readUTF8()
	ShowWait(DoRealJobPreprocessAllianceBattlefieldInfo, MainFrame, t)
end
function DoRealJobPreprocessAllianceBattlefieldInfo( t )
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()
	
	SetNeedToShowCmdBtnElementEffectIndicator(false)
	SetInAllianceBattle(false)
	ResetItemDropLimitTable()
	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]	
	CurrentDefentBlood              = t[7]
	Place                           = t[8]
	IsFirstElementBattle			= false
	LevelHelperID					= ""		
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. rawjson:" .. str)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. CurrentDefentBlood:" .. CurrentDefentBlood)
	CurrTeamBlood=json4lua_decode(DataCenterGetCustomData("alliance_battle_my_info")) 
	CurrTeamBlood=CurrTeamBlood.currHp
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. alliance_battle_Curr_Blood:"..json4lua_encode(CurrTeamBlood))
	CurrentDefentBloodTable=json4lua_decode(CurrentDefentBlood)
	PlaceTable=json4lua_decode(Place)
	RawBattleInfoTable = json4lua_decode(str)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. 1")
	OnPrepareAllianceBattlefield(true)
	StartGuideMode()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. 2")
	OnStartBattle()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	local CouldEnableAutoAttack = false
	if UserPlayerInfo ~= nil and UserPlayerInfo.level ~= nil and UserPlayerInfo.level >= 0 then
		CouldEnableAutoAttack = true
	end

	if CurrentBattleStaticInfoTable.type == kGuanqiaTypeElement then
		TurnOnElementAddtion()
	else
		TurnOffElementAddtion()
	end
	
	if IsInTutorial() == false then
		--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. ShowAutoAttackUI")		
		-- if AutomaticControlIsEnabled == true then
		-- 	TryEnableAutoAttack()
		-- else
		-- 	DisableAutoAttack()
		-- end
		-- ShowAutoAttackUI()
		-- MainFrame:setDelayEvent(2, "DelayShowAuto", 0, kBattleMainIUGroupID)
		DelayShowAuto()
	else
		--XCLOG("OK IN DoRealJobPreprocessAllianceBattlefieldInfo .. HideAutoAttackUI")
		DisableAutoAttack()
		HideAutoAttackUI()
	end
	
	ToggleDynamicCmdBtnIndicatorON()
	if IsInTutorial() and (GuideStep == GUIDE_BATTLE_SECOND) then
		SetDynamicCmdBtnIndicatorDelayThreshold(0)
	else
		SetDynamicCmdBtnIndicatorDelayThreshold(2000)
	end
end
function OnPrepareAllianceBattlefield( needResetTopPanel )
	if BattleLoadFlag == false then
		LoadFXDataFromInputFile()
		BattleLoadFlag = true
	end
	ResetBattleStaticMasksForNewBattle("OnPrepareAllianceBattlefield")
	
	ResetResurrectionCount()
	PetActiveSkillManagerReset()
	BattleStatsReset()
	ResetBPball()
	ToggleAttackDropItemAnimation(kON)
	
	SetupAllianceBattlefieldBattleInfo()
	RoundLimitCtrlReset()
	SetupProgressPage()
	SetupTopPanel(needResetTopPanel)
	--	SetupItemPanel()
	SetupOurTeam()
	ResetBuffSystem()
	SetupCommandButton()
	HideTargetCrosshair()
	EnemyInfoPanelReset()
end
function SetupAllianceBattlefieldBattleInfo( NeedOurSide )
	--XCLOG("OK IN SetupAllianceBattlefieldInfo ... ")
	BattleWinEventSendFlag = false
	BattleTotalNum 		= 1
	
	ClearHatredTable()
	ResetHatredFXViewTable()
	RoundReset()
	ResetPassiveSkillIndicator()
	GameIsOver = false
	BattleCurrentIndex 	= 0
	
	--XCLOG("OK IN SetupAllianceBattlefieldInfo ... 1 BattleID:" .. tostring(BattleID))
	local CurrentBattleStaticInfoJsonString	= DataCenterGetUserArchiveObjectString("map_lunjian&&" .. BattleID)
	--XCLOG("OK IN CurrentBattleStaticInfoJsonString ... 1 BattleID:" .. CurrentBattleStaticInfoJsonString)
	CurrentBattleStaticInfoTable = json4lua_decode(CurrentBattleStaticInfoJsonString)
--	CurrentBattleStaticInfoTable = {}
	
	CurrentBattleStaticInfoTable.name = GetMultiLang("ml_BattleMainFrame&&HUASHANLUNJIAN")
	CurrentBattleStaticInfoTable.type = kGuanqiaTypeAllianceBattle
	MainFrame_BattleFieldFrame_EnemyHPPanel_BattleProgress_Text:setHide(true)
	--XCLOG("OK IN SetupHuaShanLunJianBattleInfo ... ABC111")
	MainFrame_BattleFieldFrame_TopPanel_BattleMenuImg:setHide(false)
	
	BPPosibility( kGuanqiaTypeHUASHANLUNJIAN )
	
	local AtkFactor = CurrentBattleStaticInfoTable.AtkFactor --伤害加成
	local HPFactor 	= CurrentBattleStaticInfoTable.HPFactor  --血量加成
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	AllianceEncourage = my_info.encourageCount

	RandomAttackPosibilityFactor = 3
	SetupBattleProgressIndicator(1, BattleTotalNum)
	
	--XCLOG("OK IN SetupAllianceBattlefieldInfo ... 2")
	BattleLevelName = CurrentBattleStaticInfoTable.name
	BattleLevelName2 = ""
	
	--XCLOG("OK IN SetupAllianceBattlefieldInfo ... 3")
	
	BattleNormalBackgroundMusic 	= "audio/battleBg/Battle2.mp3"
	BattleBossBackgroundMusic 		= "audio/battleBg/Battle3.mp3"
	
	local battleBgImg = "" 
	local battleBgImgFN = "huashan.png"
	if battleBgImgFN ~= nil then
		battleBgImg = "png/battle/BattleFieldBg/" .. battleBgImgFN
	else
		battleBgImg = "png/battle/BattleFieldBg/ch1_fire.png"
	end	
	thisGroup:RetainDynamicImage(battleBgImg)
	BattleBackgroundImgLayer:setDynamicImage(battleBgImg)
	
	
	if RawBattleInfoTable.IsBot == true then
	
	else
		local tmpString = json4lua_encode(RawBattleInfoTable)
		DataCenterSetupTmpDataBase(tmpString)
		RawBattleInfoTable.UserName = RawBattleInfoTable.player_info.customName
		local CurrentEnemyTeamInfoTable 	= RawBattleInfoTable.user_formation.data[tonumber(RawBattleInfoTable.user_formation.currId) + 1]
		BattleInfo[0]				= {}
		BattleInfo[0].Index 		= 0
		BattleInfo[0].EnemyNum		= EnemyTeamMemberNum(CurrentEnemyTeamInfoTable)
		BattleInfo[0].EnemyInfo		= {}
	
		CalculateExtraTeamCheerUpAttribFromTmpDB()		
		RivalExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttribFromTmpDB()
		-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
		
		for j = 0, 4 do
			local enemyID = CurrentEnemyTeamInfoTable[j+1]
			if enemyID ~= nil and enemyID > 0 then								
				BattleInfo[0].EnemyInfo[j] 		= {}
				BattleInfo[0].EnemyInfo[j].BeingShown			= false
				BattleInfo[0].EnemyInfo[j].RoleView				= nil
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. fuck1")
				BattleInfo[0].EnemyInfo[j].InstanceInfo 	= EnemyCardInstanceID2DynamicInfo(enemyID)
				BattleInfo[0].EnemyInfo[j].Attrib			= EnemyCardInstanceID2AttribInfo(enemyID)
				local EnemyCardBaseID						= BattleInfo[0].EnemyInfo[j].InstanceInfo.cardId
				BattleInfo[0].EnemyInfo[j].BaseInfo			= CardBaseID2StaticInfo(EnemyCardBaseID)
				
				local tmpInfoTable = {}
				tmpInfoTable.id 		= 0
				tmpInfoTable.image 		= BattleInfo[0].EnemyInfo[j].BaseInfo.name
				tmpInfoTable.resID 		= BattleInfo[0].EnemyInfo[j].BaseInfo.resID2
				tmpInfoTable.aetID 		= BattleInfo[0].EnemyInfo[j].BaseInfo.aetId
				tmpInfoTable.attack 	= BattleInfo[0].EnemyInfo[j].Attrib.ATK_POINT * BattleInfo[0].EnemyInfo[j].Attrib.ATK_ADD * AtkFactor
				tmpInfoTable.defense	= BattleInfo[0].EnemyInfo[j].Attrib.DEF_POINT * BattleInfo[0].EnemyInfo[j].Attrib.DEF_ADD
				tmpInfoTable.hp			= math.ceil(BattleInfo[0].EnemyInfo[j].Attrib.HEALTH_POINT * BattleInfo[0].EnemyInfo[j].Attrib.HP_ADD + RivalExtraTeamCheerUpAttribs.HealthPoint)
				tmpInfoTable.resume		= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT * BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD + RivalExtraTeamCheerUpAttribs.RecuPoint
				tmpInfoTable.speed		= BattleInfo[0].EnemyInfo[j].Attrib.SPEED * BattleInfo[0].EnemyInfo[j].Attrib.SPEED_ADD
				tmpInfoTable.critRate		= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_RATE * 10000
				tmpInfoTable.critAddtion	= BattleInfo[0].EnemyInfo[j].Attrib.CRITICAL_DMG_ADD
				tmpInfoTable.elementAttr	= BattleInfo[0].EnemyInfo[j].BaseInfo.elementAttr
				tmpInfoTable.skillId		= BattleInfo[0].EnemyInfo[j].BaseInfo.skillId
				tmpInfoTable.bigSkillId		= BattleInfo[0].EnemyInfo[j].InstanceInfo.bigSkillId
				tmpInfoTable.chance			= json4lua_decode("[[01000]]")
				tmpInfoTable.chanceData		= json4lua_decode("[[0],[0],[0,0],[0],[0],[0,0]]")
				tmpInfoTable.ai 			= 0
				tmpInfoTable.attackDrop		= {}
				tmpInfoTable.rareDropItem	= {}
				tmpInfoTable.enemyType 		= 1
				
				tmpInfoTable.hitPoint		= BattleInfo[0].EnemyInfo[j].Attrib.HIT_POINT
				tmpInfoTable.sideStep		= BattleInfo[0].EnemyInfo[j].Attrib.SIDESTEP
				tmpInfoTable.agCritical		= BattleInfo[0].EnemyInfo[j].Attrib.AG_CRITICAL * 10000
				tmpInfoTable.absDamage		= BattleInfo[0].EnemyInfo[j].Attrib.ABS_DMG
				tmpInfoTable.dmgReduce		= BattleInfo[0].EnemyInfo[j].Attrib.DMG_REDUCE
				tmpInfoTable.dmgadd			= BattleInfo[0].EnemyInfo[j].Attrib.DAMAGE_ADDITION
				
				
				BattleInfo[0].EnemyInfo[j].InfoTable			= tmpInfoTable
				BattleInfo[0].EnemyInfo[j].RoleName				= BattleInfo[0].EnemyInfo[j].InfoTable.resID
				BattleInfo[0].EnemyInfo[j].RoleName				= BattleInfo[0].EnemyInfo[j].InfoTable.resID
				BattleInfo[0].EnemyInfo[j].RoleAET				= BattleInfo[0].EnemyInfo[j].InfoTable.aetID

				BattleInfo[0].EnemyInfo[j].AET					= {}
				if BattleInfo[0].EnemyInfo[j].RoleAET ~= nil then
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleAET .. "&&burstattack")
				else
					BattleInfo[0].EnemyInfo[j].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&attack")
					BattleInfo[0].EnemyInfo[j].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. BattleInfo[0].EnemyInfo[j].RoleName .. "&&burstattack")
				end
				BattleInfo[0].EnemyInfo[j].Name 				= BattleInfo[0].EnemyInfo[j].InfoTable.image .. "enemy" .. tostring(j)
				BattleInfo[0].EnemyInfo[j].DisplayName			= BattleInfo[0].EnemyInfo[j].InfoTable.image
				BattleInfo[0].EnemyInfo[j].MovesRawTable		= BattleInfo[0].EnemyInfo[j].InfoTable.chance
				BattleInfo[0].EnemyInfo[j].MovesPatternLen		= #(BattleInfo[0].EnemyInfo[j].MovesRawTable)
				BattleInfo[0].EnemyInfo[j].MovesWeightTable		= GenerateMovesWeightTable(BattleInfo[0].EnemyInfo[j].MovesRawTable)
				BattleInfo[0].EnemyInfo[j].MovesTable			= CreateMovesTableForObj()
				BattleInfo[0].EnemyInfo[j].CurrentMoveIndex		= 1
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 0)
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 1)
				DecideObjNewMoves(BattleInfo[0].EnemyInfo[j], 2)
				
				local tPro = GetHeroTypeByCardId(BattleInfo[0].EnemyInfo[j].InstanceInfo.cardId)
				if tPro == nil or tPro < 1 or tPro > 5 then
					tPro = 1
				end
				BattleInfo[0].EnemyInfo[j].Profession	= tPro
				
				BattleInfo[0].EnemyInfo[j].RecuPoint	= BattleInfo[0].EnemyInfo[j].Attrib.RECU_POINT
				BattleInfo[0].EnemyInfo[j].RecuPointAdd = BattleInfo[0].EnemyInfo[j].Attrib.RECU_ADD
				BattleInfo[0].EnemyInfo[j].RecuPointExtra = 0
				
				BattleInfo[0].EnemyInfo[j].MagicSuite	= BattleInfo[0].EnemyInfo[j].Attrib.MAGIC_SUITE
				BattleInfo[0].EnemyInfo[j].MagicSuiteFX = MagicSuiteInfo2FX(BattleInfo[0].EnemyInfo[j].MagicSuite)
				
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. EnemyTeam : " .. BattleInfo[0].EnemyInfo[j].DisplayName)
				BattleInfo[0].EnemyInfo[j].Pos 					= j
				BattleInfo[0].EnemyInfo[j].MaxHP				= BattleInfo[0].EnemyInfo[j].InfoTable.hp
				BattleInfo[0].EnemyInfo[j].HP					= CurrentDefentBloodTable[j+1]

				BattleInfo[0].EnemyInfo[j].MaxBP				= BattleInfo[0].EnemyInfo[j].BaseInfo.moraleMax
				if BattleInfo[0].EnemyInfo[j].MaxBP == 999 then
					BattleInfo[0].EnemyInfo[j].BP = 999
				else
					BattleInfo[0].EnemyInfo[j].BP = BattleInfo[0].EnemyInfo[j].BaseInfo.moraleInit
				end
				BattleInfo[0].EnemyInfo[j].Element 				= BattleInfo[0].EnemyInfo[j].InfoTable.elementAttr
				BattleInfo[0].EnemyInfo[j].starLevel 			= BattleInfo[0].EnemyInfo[j].InfoTable.starLevel
				BattleInfo[0].EnemyInfo[j].Hatred				= 0
				BattleInfo[0].EnemyInfo[j].DropCard				= {}
				BattleInfo[0].EnemyInfo[j].DropItem				= {}
				BattleInfo[0].EnemyInfo[j].CriticalRate 		= BattleInfo[0].EnemyInfo[j].InfoTable.critRate * 10
				BattleInfo[0].EnemyInfo[j].CriticalDmg			= BattleInfo[0].EnemyInfo[j].InfoTable.critAddtion / 100 + 1.5				
				BattleInfo[0].EnemyInfo[j].HitRate		= BattleInfo[0].EnemyInfo[j].InfoTable.hitPoint
				BattleInfo[0].EnemyInfo[j].SideStepRate	= BattleInfo[0].EnemyInfo[j].InfoTable.sideStep
				BattleInfo[0].EnemyInfo[j].AntiCritical	= BattleInfo[0].EnemyInfo[j].InfoTable.agCritical
				BattleInfo[0].EnemyInfo[j].AbsDamage	= BattleInfo[0].EnemyInfo[j].InfoTable.absDamage
				BattleInfo[0].EnemyInfo[j].DmgReduce	= BattleInfo[0].EnemyInfo[j].InfoTable.dmgReduce
				BattleInfo[0].EnemyInfo[j].DmgAdd		= BattleInfo[0].EnemyInfo[j].InfoTable.dmgAdd
				BattleInfo[0].EnemyInfo[j].Speed		= BattleInfo[0].EnemyInfo[j].InfoTable.speed

				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. fuck2")
				BattleInfo[0].EnemyInfo[j].SkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].InfoTable.skillId)
				BattleInfo[0].EnemyInfo[j].BatterNum			= #(BattleInfo[0].EnemyInfo[j].SkillInfo.batterWeight)
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. fuck3")
				BattleInfo[0].EnemyInfo[j].BigSkillInfo			= SkillID2SkillInfo(BattleInfo[0].EnemyInfo[j].InfoTable.bigSkillId)
				BattleInfo[0].EnemyInfo[j].BigBatterNum			= 0
				if BattleInfo[0].EnemyInfo[j].BigSkillInfo ~= nil then
					BattleInfo[0].EnemyInfo[j].BigBatterNum		= #(BattleInfo[0].EnemyInfo[j].BigSkillInfo.batterWeight)
				end
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. BattleInfo[0].EnemyInfo[j].BatterNum:" .. BattleInfo[0].EnemyInfo[j].BatterNum)
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. BattleInfo[0].EnemyInfo[j].BigBatterNum:" .. BattleInfo[0].EnemyInfo[j].BigBatterNum)
				--XCLOG("OK IN SetupAllianceBattlefieldInfo .. Hp"..CurrentDefentBloodTable[j+1])
			else
				BattleInfo[0].EnemyInfo[j]		= nil
			end
		end
	end
		
	local currentTeamRawJsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	local WholeTable			= json4lua_decode(currentTeamRawJsonStr)
	--XCLOG("OK IN SetupAllianceBattlefieldInfo .. CurrentTeamID:" .. CurrentTeamID)
	local CurrentTeamInfoTable 	= WholeTable.data[CurrentTeamID + 1]
	OurTeamMemberNum = #(CurrentTeamInfoTable)
	
	CalculateExtraTeamCheerUpAttrib()
	ExtraTeamCheerUpAttribs = ExtraTeamGetCheerUpAttrib()
	-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
	
	local AllianceExtraAttrib = nil
	InitAllianceSkillData()
	GetExtraGuangHuanAttrib(CurrentTeamInfoTable)
	for i = 0, 4 do
		local CardInstanceID		= CurrentTeamInfoTable[i+1]
		if CardInstanceID ~= 0 then
			OurTeam[i] = {}
			OurTeam[i].BeingShown	= false
			OurTeam[i].RoleView		= nil
			OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
			OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
			
			-- AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
			-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
			
			local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
			OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)
			OurTeam[i].PortraitRoleName = OurTeam[i].BaseInfo.resID	-- resID 负责静态插画
			OurTeam[i].RoleName		= OurTeam[i].BaseInfo.resID2	-- resID2 负责动作资源
			OurTeam[i].RoleAET		= OurTeam[i].BaseInfo.aetId

			OurTeam[i].AET			= {}
			if OurTeam[i].RoleAET ~= nil then
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleAET .. "&&burstattack")
			else
				OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
				OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
			end
			OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
			OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam : " .. OurTeam[i].DisplayName)
			OurTeam[i].Pos			= i
			OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
			OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
			OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
			OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[i]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)			
			local tPro = OurTeam[i].InstanceInfo.profession
			if tPro == nil or tPro < 1 or tPro > 5 then
				tPro = 1
			end
			OurTeam[i].Profession 	= tPro
			OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
			OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
			OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
			--XCLOG("OK IN SetupAllianceBattlefieldInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
			OurTeam[i].HP			= OurTeam[i].MaxHP * CurrTeamBlood[i+1]
			OurTeam[i].MaxBP		= OurTeam[i].BaseInfo.moraleMax
			if OurTeam[i].MaxBP == 999 then
				OurTeam[i].BP		= 999
			else
				OurTeam[i].BP		= 5
			end
			OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
			OurTeam[i].starLevel 	= OurTeam[i].BaseInfo.starLevel
			OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
			OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
			
			OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
			OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
			OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
			OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
			OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
			--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION ... 5" .. tostring(OurTeam[i].Attrib.DAMAGE_ADDITION))
			OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
			OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD

			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
			OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
			OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)
			OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].InstanceInfo.bigSkillId)
			OurTeam[i].BigBatterNum	= 0
			OurTeam[i].BigSkillTargetNum = 1
			if OurTeam[i].BigSkillInfo ~= nil then
				OurTeam[i].BigBatterNum = #(OurTeam[i].BigSkillInfo.batterWeight)
				OurTeam[i].BigSkillTargetNum = OurTeam[i].BigSkillInfo.targetNum
			end
			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BatterNum:" .. OurTeam[i].BatterNum)
			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[i].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[i].BigBatterNum:" .. OurTeam[i].BigBatterNum)
			SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
			OurTeam[i].IsBeast = false
		else
			OurTeam[i] = nil
		end
	end

	--XCLOG("ok in SetupAllianceBattlefieldInfo  setup beast attrib info ...")
	local i 					= 5
	local CardInstanceID		= 111
	local tstr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. CardInstanceID)
	if tstr == nil then
		OurTeam[i] = nil
	else
		OurTeam[i] = {}
		OurTeam[i].BeingShown	= false
		OurTeam[i].RoleView		= nil
		
		OurTeam[i].InstanceInfo = CardInstanceID2DynamicInfo(CardInstanceID)
		OurTeam[i].Attrib		= CardInstanceID2AttribInfo(CardInstanceID, FriendUID)
		
		-- AllianceExtraAttrib 	= GetExtraAllianceSkillAttrib(CardInstanceID, OurTeam[i].Attrib)
		-- MergeBattleAttrib(OurTeam[i].Attrib, AllianceExtraAttrib)
		
		local CardBaseID 		= OurTeam[i].InstanceInfo.cardId
		--XCLOG("ok in SetupAllianceBattlefieldInfo  setup beast attrib info ...CardBaseID:" .. tostring(CardBaseID))
		OurTeam[i].BaseInfo		= CardBaseID2StaticInfo(CardBaseID)

		OurTeam[i].SkinInfo			= PetSkinID2SkinInfo(OurTeam[i].InstanceInfo.data.skinId)
		--XCLOG("OurTeam[i].SkinInfo :"..tostring(json4lua_encode(OurTeam[i].SkinInfo)))
		OurTeam[i].PortraitRoleName = OurTeam[i].SkinInfo.resID2	-- resID 负责静态插画
		OurTeam[i].RoleName			= OurTeam[i].SkinInfo.resID2	-- resID2 负责动作资源

		OurTeam[i].AET			= {}
		OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&attack")
		OurTeam[i].AET[kActionIDBurstAttack]	= GetDataFromDataCenterByKey("ear_table&&" .. OurTeam[i].RoleName .. "&&burstattack")
		
		local rID 		= OurTeam[i].RoleName
		local earKey 	= GetPetEARTableKeyBySkillCategory(rID, 1)
		OurTeam[i].AET = {}
		OurTeam[i].AET[kActionIDAttack]			= GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&attack")
		OurTeam[i].AET[kActionIDBurstAttack] 	= {}
		
		OurTeam[i].AlliancePetSkillAET = {}
		local num = 5
		local channelId = getChannel()
		if IsYN1PlatformChannel() then
			num = 10
		end
		for skillCategory = 1, num do
			earKey = GetPetEARTableKeyBySkillCategory(rID, skillCategory)
			--XCLOG("OK IN SetupAllianceBattlefieldInfo .. IsInAllianceBattle ... pet earKey:" .. tostring(earKey))
			OurTeam[i].AlliancePetSkillAET[skillCategory] = GetDataFromDataCenterByKey("ear_table&&" .. earKey .. "&&burstattack")
		end

		OurTeam[i].Name			= OurTeam[i].BaseInfo.name .. tostring(WholeTable.currId + 1) .. tostring(i)
		OurTeam[i].DisplayName	= OurTeam[i].BaseInfo.name
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam : " .. OurTeam[i].DisplayName)
		OurTeam[i].Pos			= i
		OurTeam[i].RecuPoint	= OurTeam[i].Attrib.RECU_POINT
		OurTeam[i].RecuPointAdd = OurTeam[i].Attrib.RECU_ADD
		OurTeam[i].RecuPointExtra = ExtraTeamCheerUpAttribs.RecuPoint
		OurTeam[i].Hatred		= DecideHatredPoint(OurTeam[i])
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5]:" .. i .. "  hatred:" .. OurTeam[i].Hatred)
		
		local tPro = GetHeroTypeByCardId(OurTeam[i].InstanceInfo.cardId)
		if tPro == nil or tPro < 1 or tPro > 5 then
			tPro = 1
		end
		OurTeam[i].Profession 	= tPro
		
		OurTeam[i].MagicSuite	= OurTeam[i].Attrib.MAGIC_SUITE
		OurTeam[i].MagicSuiteFX = MagicSuiteInfo2FX(OurTeam[i].MagicSuite)
		OurTeam[i].MaxHP		= math.ceil(OurTeam[i].Attrib.HEALTH_POINT * OurTeam[i].Attrib.HP_ADD + ExtraTeamCheerUpAttribs.HealthPoint)
		--XCLOG("OK IN SetupAllianceBattlefieldInfo fuck!!! .. HEALTH_POINT : " .. OurTeam[i].Attrib.HEALTH_POINT .. " HP_ADD : " .. OurTeam[i].Attrib.HP_ADD)
		OurTeam[i].HP			= OurTeam[i].MaxHP
		
		OurTeam[i].Element		= OurTeam[i].BaseInfo.elementAttr
		OurTeam[i].CriticalRate = OurTeam[i].Attrib.CRITICAL_RATE * 10000
		OurTeam[i].CriticalDmg	= OurTeam[i].Attrib.CRITICAL_DMG_ADD
		
		OurTeam[i].HitRate		= OurTeam[i].Attrib.HIT_POINT
		OurTeam[i].SideStepRate	= OurTeam[i].Attrib.SIDESTEP
		OurTeam[i].AntiCritical	= OurTeam[i].Attrib.AG_CRITICAL * 10000
		OurTeam[i].AbsDamage	= OurTeam[i].Attrib.ABS_DMG
		OurTeam[i].DmgReduce	= OurTeam[i].Attrib.DMG_REDUCE
		--XCLOG("OurTeam[i].Attrib.DAMAGE_ADDITION ... 6" .. tostring(OurTeam[i].Attrib.DAMAGE_ADDITION))
		OurTeam[i].DmgAdd		= OurTeam[i].Attrib.DAMAGE_ADDITION
		OurTeam[i].Speed		= OurTeam[i].Attrib.SPEED * OurTeam[i].Attrib.SPEED_ADD
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].HitRate:" .. OurTeam[i].HitRate)
		--XCLOG("OK IN SetupAllianceBattlefieldnfo .. OurTeam[5].SideStepRate:" .. OurTeam[i].SideStepRate)
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].AntiCritical:" .. OurTeam[i].AntiCritical)
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].AbsDamage:" .. OurTeam[i].AbsDamage)
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].DmgReduce:" .. OurTeam[i].DmgReduce)
		
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam CRITICAL_DMG_ADD : " .. OurTeam[i].CriticalDmg)
		OurTeam[i].SkillInfo	= SkillID2SkillInfo(OurTeam[i].BaseInfo.skillId)
		OurTeam[i].BatterNum	= #(OurTeam[i].SkillInfo.batterWeight)

		OurTeam[i].BigSkillId 	= OurTeam[i].InstanceInfo.bigSkillId
		OurTeam[i].BigSkillInfo	= SkillID2SkillInfo(OurTeam[i].BigSkillId)
		OurTeam[i].BPRule 		= PetActiveSkillID2BPRuleInfo(OurTeam[i].BigSkillId)
		OurTeam[i].MaxBurstAttackNum = OurTeam[i].BPRule.shifangnumber
		OurTeam[i].CurrentBurstAttackNum = 0
		OurTeam[i].MaxBP		= OurTeam[i].BPRule.moraleMax
		OurTeam[i].BPStep 		= OurTeam[i].BPRule.addmorale
		OurTeam[i].BP			= OurTeam[i].BPRule.moraleInit

		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].bigSkillId:" .. OurTeam[i].BigSkillId)
		OurTeam[i].BigBatterNum			= 0
		OurTeam[i].BigSkillTargetNum 	= 0
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BatterNum:" .. OurTeam[i].BatterNum)
		--XCLOG("OK IN SetupAllianceBattlefieldInfo .. OurTeam[5].DisplayName:" .. OurTeam[i].DisplayName .. " OurTeam[5].BigBatterNum:" .. OurTeam[i].BigBatterNum)
		SetHatredTable(kSideOurSide, i, OurTeam[i].Hatred)
		OurTeam[i].IsBeast = true

		SetupPassiveSkillInfo()
	end
end
function OnAllicanceBattlefieldEnd()
 	if GetAllianceBattleAntiCheatChannels() == true then
		OnRealTime()
	else
		OnUpAllicanceBattle()
 		DisableTimer(AllianceBattleDataTimer)
 		AllianceBattleTimeLabel:setHide(true)
 		currTime = nil
	end
end
function OnRealTime()
	 local requestData = {}
    requestData[1] = "Battle.realTime"
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("Battle.realTime : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnRealTimeCallBack", 1)
end
function OnRealTimeCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str
 	if ec == 0 then
 		str = is:readUTF8()
 		local CurrServerTime = DataCenterGetServerTime()
 		--XCLOG("OK SHOW TIME >>>>>>>>" .. CurrServerTime .."    " ..CurrBattleTime)
 		if CurrBattleTime - CurrServerTime < 20 then
 			OnUpAllicanceBattle()
 			DisableTimer(AllianceBattleDataTimer)
 			currTime = nil
 			AllianceBattleTimeLabel:setHide(true)
 		else
 			BattleTimeErrorUpAllicanceBattle()
 			DisableTimer(AllianceBattleDataTimer)
 			AllianceBattleTimeLabel:setHide(true)
 			currTime = nil
 			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&BattleTimeError"), nil, nil, nil, nil, false)
 		end
    else
        ShowErrorCodeMessage(ec)
 	end
end
function BattleTimeErrorUpAllicanceBattle()
	local requestData = {}
	--XCLOG("OK SHOW BattleTimeWrongUpAllicanceBattle")
    requestData[1] = "AlliBattle.endBattle"
    if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then		
    	requestData[2] = {PlaceTable[1],PlaceTable[2],CurrentDefentBlood,CurrTeamBlood, 1}
	else
		requestData[2] = {PlaceTable[1],PlaceTable[2],CurrentDefentBloodTable,CurrTeamBlood, 1}
	end
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG( "Refresh For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "BattleTimeErrorUpAllicanceBattleCallBack", 1)
end
function BattleTimeErrorUpAllicanceBattleCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	if ec == 0 then
    	--XCLOG("BattleTimeWrongUpAllicanceBattleCallBack is begin 3")
		local bos = ByteArrayOutputStream()
		bos:writeUTF8("UIMainView")
		bos:writeBool(false)
		bos:writeBool(true)
		bos:writeUTF8("AllianceBattlefield")
		local bis = OutputStreamToInputStream(bos)
		sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
		thisGroup:setHide(true)
		ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
		ForceLose(false)
    else
        ShowErrorCodeMessage(ec)
    end
end
function OnUpAllicanceBattle(self)
	local requestData = {}
	--XCLOG("OK SHOW OnUpAllicanceBattle")
    requestData[1] = "AlliBattle.endBattle"
    local CruuHero = {}
    local EnemyData = {}
    local RoundRes = WinOrLose()
	if RoundRes == kRoundStateWin then
		for i=0,4 do
    		if OurTeam[i] ~= nil then
    			table.insert(CruuHero,OurTeam[i].HP/OurTeam[i].MaxHP)
    		else
    			table.insert(CruuHero,0)
    		end
    	end
	elseif RoundRes == kRoundStateLose then
		for i=0,4 do
    		if OurTeam[i] ~= nil then
    			table.insert(CruuHero,0)
    		else
    			table.insert(CruuHero,0)
    		end
    	end
	end	
    
    for i=0,4 do
    	if BattleInfo[0].EnemyInfo[i] ~= nil then
    		table.insert(EnemyData,BattleInfo[0].EnemyInfo[i].HP)
    	else
    		table.insert(EnemyData,0)
    	end
    end
   
    if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then		
    	requestData[2] = {PlaceTable[1],PlaceTable[2],{EnemyData[1]},{CruuHero[1],CruuHero[2],CruuHero[3],CruuHero[4],CruuHero[5]}}	
	else
		requestData[2] = {PlaceTable[1],PlaceTable[2],{EnemyData[1],EnemyData[2],EnemyData[3],EnemyData[4],EnemyData[5]},{CruuHero[1],CruuHero[2],CruuHero[3],CruuHero[4],CruuHero[5]}}
	end
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG( "Refresh For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnUpAllicanceBattleCallBack", 1)
    --XCLOG(" OnUpAllicanceBattle is end")
end
function OnUpAllicanceBattleCallBack( event,is )
	--XCLOG(" OnUpAllicanceBattleCallBack is begin 1")
	local ec = is:readInt()
 	local ud = is:readInt() 
 	--XCLOG(" OnUpAllicanceBattleCallBack is begin 2")
    if ec == 0 then
    	--XCLOG(" OnUpAllicanceBattleCallBack is begin 3")
    	-- sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
    	local dataJson = is:readUTF8()
    	--XCLOG("ok in  OnGetAlliBattleCallBack dataJson: " .. dataJson)
    	local info=json4lua_decode(dataJson)
		local bos = ByteArrayOutputStream()
		bos:writeUTF8("UIMainView")
		bos:writeBool(false)
		bos:writeBool(true)
		bos:writeUTF8("AllianceBattlefield")
		local bis = OutputStreamToInputStream(bos)
		sendEvent( EVENT_OPEN_VIEW_WITH_WINDOW, bis, "UIMainFrame")
		local CruuHero = {}
    	local EnemyData = {}
    	local RoundRes = WinOrLose()
    	if RoundRes == kRoundStateWin then
			for i=0,4 do
    			if OurTeam[i] ~= nil then
    				table.insert(CruuHero,OurTeam[i].HP/OurTeam[i].MaxHP)
    			else
    				table.insert(CruuHero,0)
    			end
    		end
		elseif RoundRes == kRoundStateLose then
			for i=0,4 do
    			if OurTeam[i] ~= nil then
    				table.insert(CruuHero,0)
    			else
    				table.insert(CruuHero,0)
    			end
    		end
		end	
    	for i=0,4 do
    		if BattleInfo[0].EnemyInfo[i] ~= nil then
    			table.insert(EnemyData,BattleInfo[0].EnemyInfo[i].HP)
    		else
    			table.insert(EnemyData,0)
    		end
    	end
		if info.my_info ~=nil then
			--XCLOG("战斗结束发送数据")
			DataCenterSetCustomData("alliance_battle_my_info",json4lua_encode(info.my_info))
		else
			--XCLOG("战斗结束发送数据.info.my_info==nil")
			CurrTeamBlood = json4lua_decode(DataCenterGetCustomData("alliance_battle_my_info")) 
			CurrTeamBlood.currHp = {CruuHero[1],CruuHero[2],CruuHero[3],CruuHero[4],CruuHero[5]}
			DataCenterSetCustomData("alliance_battle_my_info",json4lua_encode(CurrTeamBlood))
		end
		if CurrentBattleStaticInfoTable.type == kGuanqiaTypeAllianceBattleBoss then
			local enemy_blood = {}
			enemy_blood.id=PlaceTable[1]
			enemy_blood.place=PlaceTable[2]
			enemy_blood.HP={BattleInfo[0].EnemyInfo[0].HP}
			DataCenterSetCustomData("alliance_battle_DenfendInfo",json4lua_encode(enemy_blood))
		else
			local enemy_blood = {}
			enemy_blood.id=PlaceTable[1]
			enemy_blood.place=PlaceTable[2]
			enemy_blood.HP={EnemyData[1],EnemyData[2],EnemyData[3],EnemyData[4],EnemyData[5]}
			DataCenterSetCustomData("alliance_battle_DenfendInfo",json4lua_encode(enemy_blood))
		end
		if info.abpoint ~= 0 and info.abpoint ~= nil then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_AllianceBattle&&AllianceBattleGetScore", 1, info.abpoint), nil, nil, nil, nil, false)
		end
		thisGroup:setHide(true)
		ShowWait(DoRealJobDeleteBFActionLayerAllContent, MainFrame)
		ForceLose(false)
    else
        ShowErrorCodeMessage(ec)
    end
end


function OnEventPreprocessAllianceDefendAnimalInfo(is)
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........")
	ClearRookieGuideMask()                                        --隐藏当前向导遮罩
	IsRunningOnLowPerformanceDevice = lowDevicePerformance()      --是否运行在低硬件环境下
	local t = {}
	t[1] 				= is:readUTF8()
	t[2]				= is:readUTF8()
	t[3] 				= is:readUTF8()
	t[4] 				= is:readBool()
	t[5]				= is:readInt()
	t[6] 				= is:readBool()		
	t[7]				= is:readUTF8()
	t[8]				= is:readUTF8()
	t[9]				= is:readUTF8()
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........1")
	ShowWait(DoRealJobPreprocessAllianceDefendAnimalInfo, MainFrame, t)	
	--XCLOG("OK IN OnEventPreprocessAllianceBattleInfo.........2")	
end

function DoRealJobPreprocessAllianceDefendAnimalInfo(t)
	local PlayerInfoStr	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info")                                           --用户信息
	UserPlayerInfo 		= nil
	UserPlayerInfo 		= json4lua_decode(PlayerInfoStr)
	
	DetermineAutoAttackEnableLevel()                                																--托管
	
	SetNeedToShowCmdBtnElementEffectIndicator(false)																				--
	
	SetInAllianceBattle(false)
	-- ResetAllianceBattleBossDamage()
	-- AllianceBattleTimeControlReset()
	-- SetAllianceBattleTimeControlCounter()
	ResetItemDropLimitTable()

	BattleID 						= t[1]
	FriendUID						= t[2]
	local str 						= t[3]
	IsStraightIntoBattle 			= t[4]
	CurrentTeamID					= t[5]
	ThisBattleIsAlreadyCleared 		= t[6]
	LevelHelperID					= t[7]			
	CurrentDefentBlood              = t[8]
	Place                           = t[9]
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. BattleID:" .. BattleID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. FriendUID:" .. FriendUID)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. rawjson:" .. str)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. LevelHelperID:" .. LevelHelperID)
	
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	AllianceEncourage = my_info.encourageCount

	RawBattleInfoTable = json4lua_decode(str)
	CurrentDefentBlood=json4lua_decode(CurrentDefentBlood)
	SetAllianceBattleBossCurrentHurt(500)
	PlaceTable=json4lua_decode(Place)
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 1")
	OnPrepareBattle(true)                           --准备战斗
	StartGuideMode()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 2")
	OnStartBattle()
	--XCLOG("OK IN DoRealJobPreprocessAllianceBattleInfo .. 3")
	sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil ,"MessageLayer",true)
	sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	thisGroup:setHide(false)
	
	BattleIsON = true
	HidePlatformToolsBar()
	
	
	CouldEnableAutoAttack = true
	TurnOffElementAddtion()																					   --如果否就关闭属性加成
	
	-- if AutomaticControlIsEnabled == true then
	-- 	TryEnableAutoAttack()
	-- else
	-- 	DisableAutoAttack()
	-- end
	
	-- ShowAutoAttackUI()
	-- MainFrame:setDelayEvent(2, "DelayShowAuto", 0, kBattleMainIUGroupID)
	DelayShowAuto()
	ToggleDynamicCmdBtnIndicatorOFF()
	SetDynamicCmdBtnIndicatorDelayThreshold(2000)
end
CurrBattleTime = 0
--时间控制
function SetAllianceBattleTime()
	CurrBattleTime = DataCenterGetServerTime()
	AllianceBattleTimeTable = GetDataFromDataCenterByKey("global_setting&&alliBattleFightingTime")
	if AllianceBattleTimeTable == nil then
		AllianceBattleTimeTable = {}
		AllianceBattleTimeTable.value = 180
	end
	AllianceBattleTime = AllianceBattleTimeTable.value
	if AllianceBattleTimeLabel == nil then
		
		AllianceBattleTimeLabel = AddLabelView(MainFrame, "AllianceBattleTimeLabel", 430, 560, 100, 30, AlignCenter, "Default-30", 30, ffffffff, false, "")
	else 
		AllianceBattleTimeLabel:setText("")
		AllianceBattleTimeLabel:setHide(false)
	end
	
	AllianceBattleDataTimer = RegistTimerEvent(0.1, AllianceBattleUpDataTime, nil)
	EnableTimer(AllianceBattleDataTimer)
end
currTime = nil
function AllianceBattleUpDataTime()
	if currTime == nil then
		currTime = DataCenterGetServerTime()
	else
		local NewTime = DataCenterGetServerTime()
		if NewTime -  currTime >= 1 or currTime < 0 then
			currTime = NewTime
		else
			return
		end
	end
	AllianceBattleTime = AllianceBattleTime - 1
	CurrBattleTime = CurrBattleTime + 1
	--XCLOG("OK in UpDataTime " .. AllianceBattleTime)
	if AllianceBattleTime <= 0 then
		ForceLose(true)
	else
		local sec = int(AllianceBattleTime%60)
		if sec < 10 then
			sec="0"..sec
		end
		AllianceBattleTimeLabel:setText(""..int(AllianceBattleTime/60).." : "..sec)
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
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
		obj = BattleInfo[BattleCurrentIndex].EnemyInfo[pos]
	end
	-- obj.FeiShengSuiteFXBaseView, obj.FeiShengSuiteFXView
	obj.FeiShengSuiteFXBaseView:setHide(false)
	obj.FeiShengSuiteFXView:setHide(false)
	obj.FeiShengSuiteFXView:setParticleAciton(fx)
	obj.FeiShengSuiteFXView:setParticleLoop(-1)
end

-- ************************************************************************************************************************************
-- Anti Speed Up Cheating
-- ************************************************************************************************************************************
local ASUCGameUpdateTimerCounter = 0
local ASUCCheckInterval = 10
local ASUCFrameTime = 0.03333
local ASUCSystemTimeStamp = 0
local ASUCControlFactor = 0.9
local ASUCCompareA = 0.0
local ASUCCompareB = 0.0

function ASUCInit()
    ASUCGameUpdateTimerCounter = 0
    ASUCCheckInterval = 60
    ASUCFrameTime = 0.03333
    ASUCSystemTimeStamp = 0
    ASUCControlFactor = 0.9
end

function ASUCGameUpdateFunction()
    ASUCGameUpdateTimerCounter = (ASUCGameUpdateTimerCounter + 1) % ASUCCheckInterval
    if ASUCGameUpdateTimerCounter == 0 then
        if ASUCSystemTimeStamp ~= 0 then
            ASUCCompareA = getCurrTime() - ASUCSystemTimeStamp
            ASUCCompareB = ASUCFrameTime * ASUCCheckInterval
            --XCLOG("ok in ASUCGameUpdateFunction ... systemTime:" .. ASUCCompareA .. " gameTime:" .. ASUCCompareB)
            if ASUCCompareA < ASUCCompareB * ASUCControlFactor then
                ShowMessage(BattleMenuFrame, "mb", nil, "想作弊？逮到你了", nil, nil, nil, nil, false)
            end
        end
        ASUCSystemTimeStamp = getCurrTime()
    end
    --XCLOG("ok in ASUCGameUpdateFunction ... ASUCGameUpdateTimerCounter:" .. ASUCGameUpdateTimerCounter .. " ASUCSystemTimeStamp:" .. ASUCSystemTimeStamp)
end

function GetHeroTypeByCardId(cardid)
    local cardBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardid .. "&&HeroType")
    local HeroTyprData
    if cardBaseJson ~= nil then
    	HeroTyprData = json4lua_decode(cardBaseJson)
    else
    	HeroTyprData = 1
    end
    return HeroTyprData
end



function DelayShowAuto()
	ShowAutoByDelay()
end

function ShowAutoByDelay()
	if AutomaticControlIsEnabled == true then
		TryEnableAutoAttack()
	else
		DisableAutoAttack()
	end
	ShowAutoAttackUI()
end

InKillHeroAnimationCount = 0
function AddInKillHeroAnimationCount()
	InKillHeroAnimationCount = InKillHeroAnimationCount + 1
end

function MinusInKillHeroAnimationCount()
	InKillHeroAnimationCount = InKillHeroAnimationCount - 1
end

function GetInKillHeroAnimationCount()
	return InKillHeroAnimationCount
end



--*******************************************************************
--
--*******************************************************************
function GetExtraGuangHuanAttrib(CurrentTeamInfoTable)
	--XCLOG("OK IN GetExtraGuangHuanAttrib")
	local cardInstanceID = nil
	local instanceInfo = nil
	local kungfuTalentIds = nil
	local kungfuAttr = {}

	local effectType = nil
	local effectValue = nil

	ExtraGuangHuanAttrib = {}
	HeroGuangHuanAttrib = {}
	if IsOpenPracticeInternalFunction() == false then
		return
	end 
	for i=0,4 do
		HeroGuangHuanAttrib[i+1] = {}
		cardInstanceID	= CurrentTeamInfoTable[i+1]
		if cardInstanceID ~= 0 then
			instanceInfo 	= CardInstanceID2DynamicInfo(cardInstanceID)
			--XCLOG("instanceInfo....." .. tostring(json4lua_encode(instanceInfo)))
			if instanceInfo.kungfu ~= nil then
				kungfuTalentIds = GetKungfuTalentIds(instanceInfo, GetCardKungfuStudyLevel(instanceInfo), GetCardKungfuAwakenLevel(instanceInfo))
				for k,v in pairs(kungfuTalentIds) do
					kungfuAttr 		= GetDataCenterInfoTool("card_kungfu_talent&&" .. v .. "&&attributeAdds")
					if kungfuAttr[1] == CARD_KUNGFU_TYPE_GUANGHUAN then

						effectType, effectValue = GetExtraAttriInfo(kungfuAttr)
						HeroGuangHuanAttrib[i+1][#HeroGuangHuanAttrib[i+1]+1] = {effectType, effectValue}
						if ExtraGuangHuanAttrib[effectType] ~= nil then
							ExtraGuangHuanAttrib[effectType] = ExtraGuangHuanAttrib[effectType] + effectValue
						else
							ExtraGuangHuanAttrib[effectType] = effectValue
						end
					end
				end
			end
		end
	end
	--XCLOG("HeroGuangHuanAttrib..." .. json4lua_encode(HeroGuangHuanAttrib))
	--XCLOG("GetExtraGuangHuanAttrib..." .. json4lua_encode(ExtraGuangHuanAttrib))
end

function GetExtraAttriInfo(data)
	local effectType = AllAttribKey[data[2]]
	local effectValue = data[3]
	return effectType, effectValue
end

function RefreshGuangHuanAttrib(pos)
	--XCLOG("OK IN RefreshGuangHuanAttrib(pos) " .. tostring(pos))
	local obj = OurTeam[pos]
	local addEndAttrib = HeroGuangHuanAttrib[pos+1]
	if addEndAttrib == nil then
		return
	end
	for i=0,4 do
		obj = OurTeam[i]
		if obj ~= nil then
			for i,v in ipairs(addEndAttrib) do
				obj["Attrib"][v[1]] = obj["Attrib"][v[1]] - v[2]
				if obj["Attrib"][v[1]] <= 0 then
					obj["Attrib"][v[1]] = 0
				end
			end
			obj.RecuPoint		= obj.Attrib.RECU_POINT
			obj.RecuPointAdd 	= obj.Attrib.RECU_ADD
			obj.CriticalRate 	= obj.Attrib.CRITICAL_RATE * 10000
			obj.CriticalDmg		= obj.Attrib.CRITICAL_DMG_ADD
			
			obj.HitRate			= obj.Attrib.HIT_POINT
			obj.SideStepRate	= obj.Attrib.SIDESTEP
			obj.AntiCritical	= obj.Attrib.AG_CRITICAL * 10000
			obj.AbsDamage		= obj.Attrib.ABS_DMG
			obj.DmgReduce		= obj.Attrib.DMG_REDUCE
			obj.DmgAdd			= obj.Attrib.DAMAGE_ADDITION
			RefreshHeroHp(i)
		end
		
	end
end


function RefreshHeroAttrib(pos)
	local attrib = {}
	local key = nil
	local obj = nil
	if HeroGuangHuanAttrib[pos+1][1] ~= 0 then
		attrib 	= OurTeam[pos].Attrib
		key 	= HeroGuangHuanAttrib[pos+1][1]
		for i=0, 4 do
			obj = OurTeam[i]
			if obj ~= nil then
				obj[Attrib][key]	= obj[Attrib][key] - HeroGuangHuanAttrib[pos+1][2]
				obj.RecuPoint		= obj.Attrib.RECU_POINT
				obj.RecuPointAdd 	= obj.Attrib.RECU_ADD
				obj.CriticalRate 	= obj.Attrib.CRITICAL_RATE * 10000
				obj.CriticalDmg		= obj.Attrib.CRITICAL_DMG_ADD
				
				obj.HitRate			= obj.Attrib.HIT_POINT
				obj.SideStepRate	= obj.Attrib.SIDESTEP
				obj.AntiCritical	= obj.Attrib.AG_CRITICAL * 10000
				obj.AbsDamage		= obj.Attrib.ABS_DMG
				obj.DmgReduce		= obj.Attrib.DMG_REDUCE
				obj.DmgAdd			= obj.Attrib.DAMAGE_ADDITION
				RefreshHeroHp(i)
			end
		end
	end
end

function RefreshHeroHp(Pos)
	local BuffValue = nil
	local TargetObj = OurTeam[Pos]
	BuffValue = GetBuffInfo(kBuffEffectTypeHPPercentage, kSideOurSide, Pos)
	if BuffValue ~= 0 and TargetObj.HP > 0 then
		--XCLOG("OK IN ExecuteHPPercentageBuff 1 ... Side == kSideOurSide .. " .. BuffValue)
		local nl = math.ceil(TargetObj.Attrib.HEALTH_POINT * (TargetObj.Attrib.HP_ADD + BuffValue) + ExtraTeamCheerUpAttribs.HealthPoint)
		if nl < 0 or nl == 0 then
			nl = 1
		end
		local ol = TargetObj.MaxHP
		local nh = int(TargetObj.HP * (nl / ol))
		if nh < 0 or nh == 0 then
			nh = 1
		end
		TargetObj.MaxHP = nl
		TargetObj.HP 	= nh
		SetCmdBtnHP(PosToCmdIndex(Pos), TargetObj.HP, TargetObj.MaxHP)
	end
end

-- 获取内功等级
function GetCardKungfuStudyLevel( cardData )
	if cardData.kungfu == nil then
		return 0
	end
	local studyData = GetDataFromDataCenterByKey("card_kungfu_study&&"..cardData.kungfu.study)
	if cardData.kungfu.xp >= studyData.maxXp then
		if cardData.kungfu.study == 0 then
			return DataCenterGetUserArchiveObjectSize("card_kungfu_study")
		else
			return cardData.kungfu.study
		end 
	else
		return cardData.kungfu.study - 1
	end
end

function GetCardKungfuAwakenLevel( cardData )
	if cardData.kungfu == nil then
		return 0
	end
	return cardData.kungfu.awake - 1
end

-- 获取内功增加的天赋id,存在数组中
function GetKungfuTalentIds( instanceInfo, kungfuStudyLevel, kungfuAwakeLevel )
	local cid = GetDataFromDataCenterByKey("card_base&&".. instanceInfo.cardId .. "&&cid")
	local studyIds = GetDataFromDataCenterByKey("card_cid_2_id&&" .. cid .. "&&studyKungfuAttrs")
	local awakeIds = GetDataFromDataCenterByKey("card_cid_2_id&&" .. cid .. "&&awakenKungfuAttrs")
	local attr = {}
	for i=1, kungfuStudyLevel do
		table.insert(attr, studyIds[i])
	end
	for i=1, kungfuAwakeLevel do
		table.insert(attr, awakeIds[i])
	end
	return attr
end

function InitAllAttribKey()
    AllAttribKey[kConfigAttribTypeCardExtraAtk] = "ATK_POINT"
    AllAttribKey[kConfigAttribTypeCardExtraDef] = "DEF_POINT"
    AllAttribKey[kConfigAttribTypeCardExtraHP] = "HEALTH_POINT"
    AllAttribKey[kConfigAttribTypeCardExtraRecuperate] = "RECU_POINT"
    AllAttribKey[kConfigAttribTypeAtkPercentageAddition] = "ATK_ADD"
    AllAttribKey[kConfigAttribTypeDefPercentageAddition] = "DEF_ADD"
    AllAttribKey[kConfigAttribTypeHealthPercentageAddition] = "HP_ADD"
    AllAttribKey[kConfigAttribTypeRecuperatePercentageAddition] = "RECU_ADD"
    AllAttribKey[kConfigAttribTypeHatred] = "HATRED_POINT"
    AllAttribKey[kConfigAttribTypeCardExtraSpeed] = "SPEED"
    AllAttribKey[kConfigAttribTypeExtraShangHaiJiaCheng] = "DAMAGE_ADDITION"
    AllAttribKey[kConfigAttribTypeExtraShangHaiJianMian] = "DMG_REDUCE"
    AllAttribKey[kConfigAttribTypeExtraMingZhong] = "HIT_POINT"
    AllAttribKey[kConfigAttribTypeExtraShanBi] = "SIDESTEP"
    AllAttribKey[kConfigAttribTypeExtraCriticalRate] = "CRITICAL_RATE"
    AllAttribKey[kConfigAttribTypeExtraCriticalDmg] = "CRITICAL_DMG_ADD"
    AllAttribKey[kConfigAttribTypeExtraKangBao] = "AG_CRITICAL"
    AllAttribKey[kConfigAttribTypeExtraJueDuiShangHai] = "ABS_DMG"
    AllAttribKey[kConfigAttribTypeSpeedPercentageAddition] = "SPEED_ADD"
end


-- 
--	战斗属性验证
--
CheckCribberTimeRun = 0
CRIBBER_TOTAL_TIME = 150
ATTR_CONTROL_PERCENT = 0.1
IS_CHECK_CRIBBER = false
IS_ADD_PET_ATTR_CHECK = false
function BattleAttrCheckInit()
	CheckCribberTimeRun = CRIBBER_TOTAL_TIME
	-- IS_ADD_PET_ATTR_CHECK = false
	-- IS_CHECK_CRIBBER = false
end

function BattleAttrCheckReset()
	-- CheckCribberTimeRun = CRIBBER_TOTAL_TIME
	IS_ADD_PET_ATTR_CHECK = false
	IS_CHECK_CRIBBER = false
end

function GetBattleAttrByServer()
	--XCLOG("OK IN GetBattleAttrByServer !!!!!!!!")
	local DataTable = {}
	DataTable[1] = "Battle.battleAttrSum"
	DataTable[2] = FriendUID
	
	paraTableJsonStr = json4lua_encode( DataTable )
	--XCLOG( "ok in GetBattleAttrByServer  Jsonstr : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetBattleAttrByServerComplete", 1)
end

function OnGetBattleAttrByServerComplete( event, is )
	--XCLOG("OK IN OnGetBattleAttrByServerComplete ...")
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	if errorCode~=0 then
		return
	end
	--XCLOG("OK IN OnGetBattleAttrByServerComplete ..." .. tostring(dataStr))
	local battleAttr = json4lua_decode(dataStr)
	if #battleAttr > 0 then
		WriteDataToDisk( "battle", "battleAttrSum", battleAttr[1] )
		WriteDataToDisk( "battle", "battleAttrPercentSum", battleAttr[2] )
	end
	IS_CHECK_CRIBBER = true
end

function GetBattleAttrByDisk()
	-- --XCLOG("OK IN OnGetBattleAttrBy SAAAAAA")
	return {ReadDataFromDisk("battle", "battleAttrSum"), ReadDataFromDisk("battle", "battleAttrPercentSum")} 
end

-- "ADV_LV":0,"CRITICAL_DMG_ADD":2.6700000762939,"HP_ADD":1,"SIDESTEP":0.025000000372529,"HIT_POINT":1.1499999761581,"DEF_POINT":20614.69921875,
--"RECU_POINT":20163.19921875,"HEALTH_POINT":148270.203125,"ABS_DMG":0,"LEVEL":23,"DAMAGE_ADDITION":0,"BASE_ID":702,"AG_CRITICAL":0.20000000298023,
--"RECU_ADD":1,"TRAINING":[1840,734,368,368,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],"MAGIC_SUITE":[[7013,5]],"DMG_REDUCE":0,"DEF_ADD":1,"HATRED_POINT":100,
--"ATK_ADD":1,"BATTLE_RATING":30473,"ATK_POINT":45333.3203125,"SPEED_ADD":1,"CRITICAL_RATE":0.80500000715256,"SPEED":417}
function CheckBattleAttrUnderControl()
	CheckCribberTimeRun = CheckCribberTimeRun + 1
	if CheckCribberTimeRun > CRIBBER_TOTAL_TIME then
		CheckCribberTimeRun = 0
		return
	end
	
	local targetAttrs = GetBattleAttrByDisk()
	local x = 0
	local y = 0
	
	-- for i, v in pairs(OurTeam) do
	-- 	if(i ~= 5) then
	-- 	 and (IS_ADD_PET_ATTR_CHECK) )
	-- 	-- 数值1：攻击，防御，恢复，速度，绝对伤害 血量
	--  	x = x + math.ceil(v.Attrib.ATK_POINT + v.Attrib.DEF_POINT + v.Attrib.RECU_POINT + v.Attrib.SPEED + v.Attrib.ABS_DMG + v.Attrib.HEALTH_POINT) 
	--  	-- 数值2：暴击，命中，伤害减免，爆伤，抗暴，闪避
	--  	y = y + (v.Attrib.AG_CRITICAL + v.Attrib.HIT_POINT + v.Attrib.CRITICAL_RATE + v.Attrib.CRITICAL_DMG_ADD + v.Attrib.SIDESTEP + v.Attrib.DMG_REDUCE)

	-- 	--XCLOG("OK IN CheckBattleAttrUnderControl #OurTeam :" .. i)
	-- end 

	local v = nil
	for i=0, 4 do
		v = OurTeam[i]
		if v ~= nil then
		    -- 数值1：攻击，防御，恢复，速度，绝对伤害 血量
	 	   	x = x + math.ceil(v.Attrib.ATK_POINT + v.Attrib.DEF_POINT + v.Attrib.RECU_POINT + v.Attrib.SPEED + v.Attrib.ABS_DMG + v.Attrib.HEALTH_POINT) 
	 	    -- 数值2：暴击，命中，伤害减免，爆伤，抗暴，闪避
	 		y = y + (v.Attrib.AG_CRITICAL + v.Attrib.HIT_POINT + v.Attrib.CRITICAL_RATE + v.Attrib.CRITICAL_DMG_ADD + v.Attrib.SIDESTEP + v.Attrib.DMG_REDUCE)
	 	end
	end

	if IS_ADD_PET_ATTR_CHECK then
		v = OurTeam[5]
		if v ~= nil then 
		    -- 数值1：攻击，防御，恢复，速度，绝对伤害 血量
	 		x = x + math.ceil(v.Attrib.ATK_POINT + v.Attrib.DEF_POINT + v.Attrib.RECU_POINT + v.Attrib.SPEED + v.Attrib.ABS_DMG + v.Attrib.HEALTH_POINT) 
	 	    -- 数值2：暴击，命中，伤害减免，爆伤，抗暴，闪避
	 		y = y + (v.Attrib.AG_CRITICAL + v.Attrib.HIT_POINT + v.Attrib.CRITICAL_RATE + v.Attrib.CRITICAL_DMG_ADD + v.Attrib.SIDESTEP + v.Attrib.DMG_REDUCE)
	 	end
	end

	-- --XCLOG("OK IN CheckBattleAttrUnderControl 服务器数值 1 :" .. targetAttrs[1])
	-- --XCLOG("OK IN CheckBattleAttrUnderControl 服务器数值 2 :" .. targetAttrs[2])
	-- --XCLOG("OK IN CheckBattleAttrUnderControl 客户端数值 1 :" .. x)
	-- --XCLOG("OK IN CheckBattleAttrUnderControl 客户端数值 2 :" .. y)

	if (((math.abs(targetAttrs[1] - x)/targetAttrs[1]) > ATTR_CONTROL_PERCENT) or ((math.abs(targetAttrs[2] - y)/targetAttrs[2]) > ATTR_CONTROL_PERCENT)) then
		SendCribberToServer()
	end
end

function SendCribberToServer()
	--XCLOG("OK IN GetBattleAttrByServer !!!!!!!!")
	local DataTable = {}
	DataTable[1] = "Battle.battleCheatRecord"
	DataTable[2] = BattleID
	
	paraTableJsonStr = json4lua_encode( DataTable )
	--XCLOG( "ok in GetBattleAttrByServer  Jsonstr : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnCribberToServerComplete", 1)
end

function OnCribberToServerComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	if errorCode~=0 then
		return
	end
	OnPressBattleMenuQuitButton2()
end



