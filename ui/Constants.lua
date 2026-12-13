-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

NEW_VER_FLAG = false 		--宝石功能开关，false是打开宝石功能，true是关闭宝石功能
	

SHOW_BLACK_SCREEN_DURATION = 0.2
HIDE_BLACK_SCREEN_DURATION = 0.2
HIDE_BLACK_SCREEN_DELAY = 0.2
TWEEN_SEPERATE_PART_DURATION = 0.2
BUTTON_HOLD_DURATION = 300
GAME_DATA_REFRESH_TIME = 5
ELEMENT_FIRE = 1
ELEMENT_WATER = 2
ELEMENT_THUNDER = 3
ELEMENT_LIGHT = 4
ELEMENT_DARK = 5

HOME_BUTTON_CONTINIOUSE_LOGIN_FIRST7 = "continiouse_login_first7"	--连续7天登录
HOME_BUTTON_ACHIEVEMENG = "achievement"								--成就
HOME_BUTTON_BAG = "bag"												--背包
HOME_BUTTON_MAIL = "mail"											--邮件
HOME_BUTTON_CONFIG = "config"										--设置
HOME_BUTTON_ACTIVENESS = "activeness"								--活跃度
HOME_BUTTON_RECHARGE = "recharge"									--充值
HOME_BUTTON_SWALLOW_HERO = "swallow_hero"							--吞噬卡牌
HOME_BUTTON_EQUIPMENT = "equipment"									--装备
HOME_BUTTON_FRIENDS = "friends"										--好友
HOME_BUTTON_JUNIOR_MARKET = "junior_market"							--集市
HOME_BUTTON_PIECE_SHOP = "piece_shop"								--炼化
HOME_BUTTON_HERO_BOOK = "hero_book"									--图鉴
HOME_BUTTON_TRUMP = "trump"											--宝物
HOME_BUTTON_EDIT_TEAM = "edit_team"									--编辑队伍
HOME_BUTTON_FIVE_ELEMENTS = "five_element" 							--五行武侠
HOME_BUTTON_CLEVER_ANIMAL = "clever_animal" 						--灵兽
HOME_BUTTON_LEVEL_RECHARGE = "level_recharge"						--等级充值

FONT_DEFAULT_19 = "DefaultFont19"
FONT_DEFAULT_20 = "DefaultFont20"
FONT_DEFAULT_21 = "DefaultFont21"
FONT_DEFAULT_22 = "DefaultFont22"
FONT_DEFAULT_32 = "DefaultFont32"
FONT_DEFAULT_34 = "DefaultFont34"

--配置中的elementAttr和英雄元素的映射关系
CARD_ELEMENT_DICT = {}
CARD_ELEMENT_DICT[1] = "fire"
CARD_ELEMENT_DICT[2] = "water"
CARD_ELEMENT_DICT[3] = "thunder"
CARD_ELEMENT_DICT[4] = "light"
CARD_ELEMENT_DICT[5] = "dark"

-- 字体颜色
FONT_COLOR_RED          = "FFFC5F40"      --红色
FONT_COLOR_YELLOW       = "FFFFF43C"      --黄色
FONT_COLOR_GREEN        = "FF58f37c"      --绿色
FONT_COLOR_ORANGE       = "FFDE6B26"      --橙色
FONT_COLOR_PINK         = "FFFD649E"      --粉色
FONT_COLOR_PURPLE       = "FFCD58F9"      --紫色
FONT_COLOR_BLUE         = "FF3C78FF"      --蓝色
FONT_COLOR_CYAN         = "FF20ECE5"      --青色
FONT_COLOR_WHITE        = "FFFFFFFF"      --白色
FONT_COLOR_TOOTH_WHITE  = "FFF7EBD8"      --象牙白
FONT_COLOR_BROWN        = "FF2E0606"      --棕色
FONT_COLOR_DARK_RED     = "FF7E1C11"      --暗红
FONT_COLOR_SILVER       = "FF59636C"      --银色
FONT_COLOR_GOLDEN       = "FF74481C"      --金色


-- 字体颜色索引
COLOR_INDEX_FONT_COLOR_RED          = 1      --红色
COLOR_INDEX_FONT_COLOR_YELLOW       = 2      --黄色
COLOR_INDEX_FONT_COLOR_GREEN        = 3      --绿色
COLOR_INDEX_FONT_COLOR_ORANGE       = 4      --橙色
COLOR_INDEX_FONT_COLOR_PINK         = 5      --粉色
COLOR_INDEX_FONT_COLOR_PURPLE       = 6      --紫色
COLOR_INDEX_FONT_COLOR_BLUE         = 7      --蓝色
COLOR_INDEX_FONT_COLOR_CYAN         = 8      --青色
COLOR_INDEX_FONT_COLOR_WHITE        = 9      --白色
COLOR_INDEX_FONT_COLOR_TOOTH_WHITE  = 10     --象牙白

-- 字体颜色表
COLORTABLE = {}
COLORTABLE[COLOR_INDEX_FONT_COLOR_RED] 		= FONT_COLOR_RED
COLORTABLE[COLOR_INDEX_FONT_COLOR_YELLOW] 	= FONT_COLOR_YELLOW
COLORTABLE[COLOR_INDEX_FONT_COLOR_GREEN] 	= FONT_COLOR_GREEN
COLORTABLE[COLOR_INDEX_FONT_COLOR_ORANGE] 	= FONT_COLOR_ORANGE
COLORTABLE[COLOR_INDEX_FONT_COLOR_PINK] 	= FONT_COLOR_PINK
COLORTABLE[COLOR_INDEX_FONT_COLOR_PURPLE] 	= FONT_COLOR_PURPLE
COLORTABLE[COLOR_INDEX_FONT_COLOR_BLUE] 	= FONT_COLOR_BLUE
COLORTABLE[COLOR_INDEX_FONT_COLOR_CYAN] 	= FONT_COLOR_CYAN
COLORTABLE[COLOR_INDEX_FONT_COLOR_WHITE] 	= FONT_COLOR_WHITE
COLORTABLE[COLOR_INDEX_FONT_COLOR_TOOTH_WHITE] = FONT_COLOR_TOOTH_WHITE


--英雄属性type的映射关系
BATTLE_ATTRIBUTE_TYPE_STRING = {}
BATTLE_ATTRIBUTE_TYPE_STRING[1] = "hp"
BATTLE_ATTRIBUTE_TYPE_STRING[2] = "attack"
BATTLE_ATTRIBUTE_TYPE_STRING[3] = "defense"
BATTLE_ATTRIBUTE_TYPE_STRING[4] = "resume"
BATTLE_ATTRIBUTE_TYPE_STRING[5] = "threat"
BATTLE_ATTRIBUTE_TYPE_STRING[6] = "speed"
BATTLE_ATTRIBUTE_TYPE_STRING[7] = "critRate"
BATTLE_ATTRIBUTE_TYPE_STRING[8] = "critGrow"
BATTLE_ATTRIBUTE_TYPE_STRING[9] = "hpPct"
BATTLE_ATTRIBUTE_TYPE_STRING[10] = "attackPct"
BATTLE_ATTRIBUTE_TYPE_STRING[11] = "defensePct"
BATTLE_ATTRIBUTE_TYPE_STRING[12] = "resumePct"
BATTLE_ATTRIBUTE_TYPE_STRING[13] = "speedPct"





--物品类型和物品目录的映射关系
kItemTypeEquip          = 1
kItemTypePotion         = 2
kItemTypeMaterial       = 3
kItemTypeGift           = 4
kItemTypeGem            = 5
kItemTypeResource       = 6
kItemTypeOther          = 7
kItemTypeCardPiece      = 8
kItemTypeEquip2         = 9
kItemTypeBox            = 10
kItemTypeKey            = 11
kItemTypeMagic          = 12
kItemTypeEquip2Piece    = 13
kItemTypeAllianceSkill	= 14
kItemTypePetSkinPiece   = 15
kItemTypeLingshou   	= 16
kItemTypeLingshouPiece  = 17
kItemTypeGoods          = 99

--使用药品的效果分类
kPotionCureTypeRestoreHP 			= 1
kPotionCureTypeRemoveDizzy 			= 2
kPotionCureTypeRemoveAtkDown 		= 3
kPotionCureTypeRemoveDefDown 		= 4
kPotionCureTypeRemoveAllAbnormal 	= 5
kPotionCureTypeGetBuff 				= 6


ITEM_TYPE_TO_RES_PATH = {}
ITEM_TYPE_TO_RES_PATH[kItemTypeEquip]           = "png/item/equip/"
ITEM_TYPE_TO_RES_PATH[kItemTypePotion]          = "png/item/potion/"
ITEM_TYPE_TO_RES_PATH[kItemTypeMaterial]        = "png/item/material/"
ITEM_TYPE_TO_RES_PATH[kItemTypeGift]            = "png/item/gift/"
ITEM_TYPE_TO_RES_PATH[kItemTypeGem]             = "png/item/gem/"
ITEM_TYPE_TO_RES_PATH[kItemTypeResource]        = "png/item/resource/"
ITEM_TYPE_TO_RES_PATH[kItemTypeOther]           = "png/item/other/"
ITEM_TYPE_TO_RES_PATH[kItemTypeCardPiece]       = "png/item/card_piece/"
ITEM_TYPE_TO_RES_PATH[kItemTypeEquip2]          = "png/item/equip2/"
ITEM_TYPE_TO_RES_PATH[kItemTypeBox]             = "png/item/treasureBox/"
ITEM_TYPE_TO_RES_PATH[kItemTypeKey]             = "png/item/treasureKeys/"
ITEM_TYPE_TO_RES_PATH[kItemTypeMagic]           = "png/item/magic/"
ITEM_TYPE_TO_RES_PATH[kItemTypeEquip2Piece]     = "png/item/equip2_piece/"
ITEM_TYPE_TO_RES_PATH[kItemTypeGoods]           = "png/item/goods/"
ITEM_TYPE_TO_RES_PATH[kItemTypeAllianceSkill]   = "png/item/allianceSkill/"
ITEM_TYPE_TO_RES_PATH[kItemTypePetSkinPiece]    = "png/item/petSkinPiece/"
ITEM_TYPE_TO_RES_PATH[kItemTypeLingshou]    	= "png/item/lingshou/"
ITEM_TYPE_TO_RES_PATH[kItemTypeLingshouPiece]   = "png/item/lingshou_piece/"

-- 关卡类型
kGuanqiaTypeNormal 			= 1
kGuanqiaTypeBoss			= 2
kGuanqiaTypeElite			= 3
kGuanqiaTypeHeros 			= 4
kGuanqiaTypeActivities		= 5
kGuanqiaTypeElement			= 6
kGuanqiaTypeHUASHANLUNJIAN 	= 7
kGuanqiaTypeAlliance		= 8
kGuanqiaTypeAllianceBattleBoss = 9
kGuanqiaTypeAllianceBattle	=10
kGuanqiaTypeKylin 			= 11

KUserMesTypeAllianceCrossServerDefend = 7
KUserMesTypeAllianceCrossServerBattle = 8

--物品使用后跳转页面
OPEN_UI = {}
OPEN_UI[1] = "ChangeNameWindow"

--文字对齐方式
AlignLeft = 0
AlignRight = 1
AlignCenter = 2

--背景音乐路径
BGMusicSrcs = {}
BGMusicSrcs["MainUIMusic"] = "audio/UIBg/MainUI1.mp3"
BGMusicSrcs["SelectBattle"] = "audio/battleBg/Battle1.mp3"
BGMusicSrcs["NormalBattle"] = "audio/battleBg/Battle2.mp3"
BGMusicSrcs["BossBattle"] = "audio/battleBg/Battle3.mp3"
BGMusicSrcs["ArenaBattle"] = "audio/battleBg/Battle2.mp3"
BGMusicSrcs["ArenaStart"] = "audio/battleBg/ArenaStart.mp3"
BGMusicSrcs["BattleEnd"] = "audio/UIBg/BattleEnd.mp3"
BGMusicSrcs["FairyLand"] = "audio/UIBg/FairyLand.mp3"
BGMusicSrcs["Qiyu"] = "audio/UIBg/qiyu1.mp3"


--DEMO所需的战斗数据
--DEMO_BATTLE_DATA = '[{"id":1001,"monsters":[{"card":[],"id":1001,"item":[]},{"card":[1002],"id":1002,"item":[]},{"card":[],"id":1003,"item":[]},{"card":[1002],"id":1006,"item":[]},{"card":[1002],"id":1006,"item":[]}]},{"id":1002,"monsters":[{"card":[],"id":1001,"item":[]},{"card":[],"id":1002,"item":[3003]},{"card":[],"id":1003,"item":[]},{"card":[1002],"id":1006,"item":[]},{"card":[1001],"id":1005,"item":[3004]}]},{"id":1003,"monsters":[{"card":[1001],"id":1001,"item":[]},{"card":[],"id":1002,"item":[]},{"card":[1001],"id":1003,"item":[]},{"card":[1002],"id":1006,"item":[]},{"card":[],"id":1005,"item":[]}]},{"id":1004,"monsters":[{"card":[],"id":1001,"item":[]},{"card":[1002],"id":1002,"item":[]},{"card":[],"id":1003,"item":[]},{"card":[1002],"id":1006,"item":[]},{"card":[],"id":1006,"item":[]}]}]'


--向导步骤id
GUIDE_BATTLE_FIRST      = 1              --第一次战斗
GUIDE_CALL_HERO         = 2              --英雄召唤
GUIDE_EDIT_TEAM         = 3              --编辑队伍
GUIDE_BATTLE_SECOND     = 4              --第二次战斗
GUIDE_SWALLOW_CARD      = 5              --吞噬卡片
GUIDE_UPGRADE_HERO      = 6              --升星进阶
GUIDE_BATTLE_THIRD		= 7			 --第三次战斗


GUIDE_CREATE_NAME       = nil              --取名
GUIDE_EDIT_TEAM_SECOND  = nil              --第二次编辑队伍
GUIDE_SWALLOW_CARD_SECOND     = nil        --第二次吞噬卡片

GUIDE_FINAL_STEP = 999                   --向导最后一步

GuideStepName = {30001, 30002, 30003, 30004, 30005, 30006, 30007}


--等级开启向导步骤

--装备向导
NEW_GUIDE_EQUIP = 1                     --穿装备 购买头盔
NEW_GUIDE_EQUIP_BUY1 = 2                --购买武器

NEW_GUIDE_EQUIP_STRENGTHEN1 = 3         --去强化第1次
NEW_GUIDE_EQUIP_STRENGTHEN2 = 4         --去强化第2次
NEW_GUIDE_EQUIP_FINAL = 5               --穿装向导结束

NEW_GUIDE_UP_SKILL = 6                  --技能升级向导
NEW_GUIDE_UP_SKILL_FINAL = 7            --技能升级向导结束

NEW_GUIDE_ACTIVITY = 8                  --奇遇向导
NEW_GUIDE_ACTIVITY_FINAL = 9            --奇遇向导结束

NEW_GUIDE_SPECIAL_MISSION = 10          --战役向导
NEW_GUIDE_SPECIAL_MISSION_FINAL = 11    --战役向导结束

NEW_GUIDE_ARENA = 12                    --比武向导
NEW_GUIDE_ARENA_FINAL = 13              --比武向导结束

NEW_GUIDE_SOUL_STONE = 14               --魂石向导
NEW_GUIDE_SOUL_STONE_FINAL = 15         --魂石向导结束


LEVEL_GUIDE_TYPE_EQUIPMENT = "equipment"
LEVEL_GUIDE_TYPE_SKILL = "skill"
LEVEL_GUIDE_TYPE_ACTIVITY = "activity"
LEVEL_GUIDE_TYPE_SPECIAL_MISSION = "specialMission"
LEVEL_GUIDE_TYPE_ARENA = "arena"
LEVEL_GUIDE_TYPE_SOUL_STONE = "soulStone"

LEVEL_GUIDE_TYPE_MAGIC = "magic"
LEVEL_GUIDE_TYPE_TRUMP = "trump"
LEVEL_GUIDE_TYPE_ACTIVITY_MISSION = "activityMission"
LEVEL_GUIDE_TYPE_HERO_TRAINING = "heroTraining"
LEVEL_GUIDE_TYPE_BREAK_THROGH = "breakThrough"
LEVEL_GUIDE_TYPE_PIECE_SHOP = "picecShop"
LEVEL_GUIDE_TYPE_LUN_JIAN = "lunjian"
LEVEL_GUIDE_TYPE_ALLIANCE = "alliance"



NewGuideStepName = {"NEW_GUIDE_EQUIP", "NEW_GUIDE_EQUIP_BUY1", "NEW_GUIDE_EQUIP_STRENGTHEN1", 
                    "NEW_GUIDE_EQUIP_STRENGTHEN2", "NEW_GUIDE_EQUIP_FINAL", "NEW_GUIDE_UP_SKILL",
                    "NEW_GUIDE_UP_SKILL_FINAL", "NEW_GUIDE_ACTIVITY", "NEW_GUIDE_ACTIVITY_FINAL",
                    "NEW_GUIDE_SPECIAL_MISSION", "NEW_GUIDE_SPECIAL_MISSION_FINAL", 
                    "NEW_GUIDE_ARENA", "NEW_GUIDE_ARENA_FINAL", "NEW_GUIDE_SOUL_STONE", "NEW_GUIDE_SOUL_STONE_FINAL"}


--向导每步细分
GuideStepDetail = {}
--每步的命名规则, 当前向导步骤id_当前groupId_点击的事件命名

--第一次战斗
GuideStepDetail[1] = {}
GuideStepDetail[1][1] = "1_BattleMainFrame_1"
GuideStepDetail[1][2] = "1_BattleMainFrame_2"
GuideStepDetail[1][3] = "1_BattleMainFrame_3"
GuideStepDetail[1][4] = "1_BattleMainFrame_4"
GuideStepDetail[1][5] = "1_BattleMainFrame_5"
GuideStepDetail[1][6] = "1_BattleMainFrame_6"
GuideStepDetail[1][7] = "1_BattleMainFrame_7"
GuideStepDetail[1][8] = "1_BattleMainFrame_8"

--编辑队伍
GuideStepDetail[2] = {}
GuideStepDetail[2][1] = "2_Dock_HerosButton"
GuideStepDetail[2][2] = "2_HeroManagerWindow_EditTeamButton"
GuideStepDetail[2][3] = "2_EditTeamWindow_Stage"
GuideStepDetail[2][4] = "2_AllHerosWindow_ChooseEditHero"
GuideStepDetail[2][5] = "2_EditTeamWindow_BackButton"

--吞噬卡片
GuideStepDetail[3] = {}
GuideStepDetail[3][1] = "3_HeroManagerWindow_SwallowButton"
GuideStepDetail[3][2] = "3_AllHerosWindow_ChooseSwallowHero"
GuideStepDetail[3][3] = "3_SwallowHeroWindow_ChooseCard"
GuideStepDetail[3][4] = "3_SwallowHeroWindow_HighSwallowButton"
GuideStepDetail[3][5] = "3_Dock_HomeButton"

--第二次战斗
GuideStepDetail[4] = {}
GuideStepDetail[4][1] = "4_HomeWindow_MainBattleButton"
GuideStepDetail[4][2] = "4_BattleMainWindow_SelectChapter"
GuideStepDetail[4][3] = "4_SelectBattleWindow_SelectTask"
GuideStepDetail[4][4] = "4_SelectPartnerWindow_SelectFriend"
GuideStepDetail[4][5] = "4_SelectPartnerWindow_StartBattle"

--英雄召唤
GuideStepDetail[5] = {}
GuideStepDetail[5][1] = "5_Dock_HerosButton"
GuideStepDetail[5][2] = "5_HeroManagerWindow_CallButton"
GuideStepDetail[5][3] = "5_CallHeroWindow_HigherCallView"
GuideStepDetail[5][4] = "5_Dock_HerosButton2"

--第二次编辑队伍
GuideStepDetail[6] = {}
GuideStepDetail[6][1] = "6_HeroManagerWindow_EditTeamButton"
GuideStepDetail[6][2] = "6_EditTeamWindow_Stage"
GuideStepDetail[6][3] = "6_AllHerosWindow_ChooseEditHero"
GuideStepDetail[6][4] = "6_EditTeamWindow_BackButton"

--取名字
GuideStepDetail[7] = {}
GuideStepDetail[7][1] = "7_ChangeNameWindow_OkBtn"

--第三次战斗
GuideStepDetail[8] = {}
GuideStepDetail[8][1] = "8_HomeWindow_MainBattleButton"
GuideStepDetail[8][2] = "8_BattleMainWindow_SelectChapter"
GuideStepDetail[8][3] = "8_SelectBattleWindow_SelectTask"
GuideStepDetail[8][4] = "8_SelectPartnerWindow_SelectFriend"
GuideStepDetail[8][5] = "8_SelectPartnerWindow_StartBattle"

--第二次吞噬卡片
GuideStepDetail[9] = {}
GuideStepDetail[9][1] = "9_Dock_HerosButton"
GuideStepDetail[9][2] = "9_HeroManagerWindow_SwallowButton"
GuideStepDetail[9][3] = "9_AllHerosWindow_ChooseSwallowHero"
GuideStepDetail[9][4] = "9_SwallowHeroWindow_ChooseCard"
GuideStepDetail[9][5] = "9_SwallowHeroWindow_HighSwallowButton"
GuideStepDetail[9][6] = "9_Dock_HerosButton"

--升星进阶
GuideStepDetail[10] = {}
GuideStepDetail[10][1] = "10_HomeWindow_UpgradeHeroButton"
GuideStepDetail[10][2] = "10_AllHerosWindow_ChooseEditHero"
GuideStepDetail[10][3] = "10_UpgradeHeroWindow_UpgradeButton"
GuideStepDetail[10][4] = "10_Dock_HomeButton"


--触控事件(可用于按钮等控件的触控行为强制约束， 比如强制一个按钮执行点击，其他行为无效)
kTouchBehaviorAll			= 0
kTouchBehaviorClick         = 1
kTouchBehaviorHold			= 2
kTouchBehaviorRelease		= 3
kTouchBehaviorSwipeLeft		= 4
kTouchBehaviorSwipeRight	= 5
kTouchBehaviorSwipeUp		= 6
kTouchBehaviorSwipeDown		= 7
kTouchBehaviorDragH			= 8
kTouchBehaviorDragV			= 9
kTouchBehaviorMoving		= 10

kAccountAnonymous = 0      -- 匿名帐户
kAccountRegistered = 1     -- 显性注册帐户
kAccountSianWeibo = 2      -- 新浪微博
kAccountQQ = 3             -- QQ帐户
kAccountTencentWeibo = 4   -- 腾讯微博
kAccountND91 = 5           -- 91帐户
kAccountTB = 6             -- 同步推
kAccountPP = 7             -- PP
kAccountHM = 8             -- HM
kAccountKY = 9             -- KY
kAccountIT = 10 		   -- IT
kAccountXY = 11       	   -- XY
kAccountI4 = 12       	   -- I4
kAccountType3 = 13         -- 预留3
kAccountType4 = 14         -- 预留4
kAccountType5 = 15         -- 预留5
kAccountType6 = 16         -- 预留6
kAccountType7 = 17         -- 预留7
kAccountType8 = 18         -- 预留8
kAccountType9 = 19         -- 预留9
kAccountType10 = 20        -- 预留10


-- Buff相关
kBuffTypeAddBuff 			= 1			-- Buff
kBuffTypeDeBuff 			= 2			-- DeBuff
kBuffTypeAbnormalState 		= 3			-- 异常状态



--1-气血上限增加
--2-攻击增加
--3-防御增加
--4-回复增加
--5-仇恨增加
--6-速度增加
--7-暴击增加
--8-暴击伤害增加
--9-气血上限百分比增加
--10-攻击百分比增加
--11-防御百分比增加
--12-回复百分比增加
--13-速度百分比增加
--14-持续回血/掉血
--15-额外命中
--16-额外闪避
--17-额外抗暴
--18-额外绝对伤害
--19-额外伤害减免
--20-持续回怒气/减怒气
--21-免疫异常状态
kBuffEffectTypeNone 				= 0
kBuffEffectTypeHP					= 1		-- done done  * 1
kBuffEffectTypeAtk					= 2		-- done done  * 1
kBuffEffectTypeDef					= 3		-- done done  * 1
kBuffEffectTypeRes					= 4		-- done done  * 1
kBuffEffectTypeHatred				= 5		-- done done  * 1
kBuffEffectTypeSpeed				= 6		-- 		      * 1
kBuffEffectTypeCritRate 			= 7		-- done done  / 1000
kBuffEffectTypeExtraCriticalDamage  = 8  	-- done done  / 100
kBuffEffectTypeHPPercentage 		= 9		-- done done  * 1
kBuffEffectTypeAtkPercentage 		= 10 	-- done done  * 1	
kBuffEffectTypeDefPercentage 		= 11 	-- done done  * 1
kBuffEffectTypeResPercentage		= 12	-- done done  * 1
kBuffEffectTypeSpeedPercentage 		= 13	-- done done  * 1
kBuffEffectTypeRestoreHP    	    = 14    -- done done  * 1
kBuffEffectTypeHit					= 15	-- done done  / 1000
kBuffEffectTypeMiss					= 16	-- done done  / 1000
kBuffEffectTypeAC					= 17	-- done done  / 1000
kBuffEffectTypeAbsDmg				= 18	-- done done  * 1
kBuffEffectTypeDmgReduce			= 19	-- done done  / 100
kBuffEffectTypeRestoreBP			= 20
kBuffEffectTypeImmuneAbnormal		= 21
kBuffEffectTypeDmgAdd				= 22
kBuffEffectTypeRestoreHPByHP		= 23
kBuffEffectTypeReboundDamage        = 24    -- added on 20250507


AttrName = {}
AttrName[kBuffEffectTypeHP]					    = "HP"
AttrName[kBuffEffectTypeAtk]				    = "ATK"
AttrName[kBuffEffectTypeDef]				    = "DEF"
AttrName[kBuffEffectTypeRes]				    = "RES"
AttrName[kBuffEffectTypeHatred]				    = "HATRED"
AttrName[kBuffEffectTypeSpeed]				    = "SPD"
AttrName[kBuffEffectTypeCritRate] 			    = "CRITICAL"
AttrName[kBuffEffectTypeExtraCriticalDamage]    = "CRITDMG"
AttrName[kBuffEffectTypeHPPercentage] 		    = "HPPCTG"
AttrName[kBuffEffectTypeAtkPercentage] 		    = "ATKPCTG"
AttrName[kBuffEffectTypeDefPercentage] 		    = "DEFPCTG"
AttrName[kBuffEffectTypeResPercentage]		    = "RESPCTG"
AttrName[kBuffEffectTypeSpeedPercentage] 	    = "SPDPCTG"
AttrName[kBuffEffectTypeRestoreHP]    	        = "RESHP"
AttrName[kBuffEffectTypeHit]				    = "HIT"
AttrName[kBuffEffectTypeMiss]				    = "MISS"
AttrName[kBuffEffectTypeAC]					    = "AC"
AttrName[kBuffEffectTypeAbsDmg]				    = "ABSDMG"
AttrName[kBuffEffectTypeDmgReduce]			    = "DMGRDC"
AttrName[kBuffEffectTypeRestoreBP]			    = "RESBP"
AttrName[kBuffEffectTypeImmuneAbnormal]		    = "IMUABN"
AttrName[kBuffEffectTypeDmgAdd]				    = "DMGADD"
AttrName[kBuffEffectTypeRestoreHPByHP]		    = "HPRTO"


-- 异常状态相关
kAbnormalStatusTypeNone         = 0
kAbnormalStatusTypeWILD         = 1	-- 狂暴
kAbnormalStatusTypeINVISIBLE    = 2 -- 隐身
kAbnormalStatusTypeSILENT       = 3 -- 沉默
kAbnormalStatusTypeDIZZY        = 4 -- 眩晕

kAbnormalStatusTypeSLEEP        = 5 -- 睡眠
kAbnormalStatusTypeNOCURE       = 6 -- 禁疗
kAbnormalStatusTypeTEMPT        = 7 -- 魅惑
kAbnormalStatusTypeCONFUSION    = 8 -- 混乱


-- 头像
kPortraitTypeRoleProfile    = 1
kPortraitTypeBattleCmdSlot  = 2
kPortraitTypeItemGrid       = 3
kPortraitTypeTeamGrid       = 4

--背景图类型
BGTypeMain					=	1
BGTypePVEBattle				=	2
BGTypePVPFairyland			=	3
BGTypeHeroFullInfoGreen		=	4
BGTypeHeroFullInfoBlue		= 	5
BGTypeHeroFullInfoPurple	=	6
BGTypeHeroFullInfoOrange	=	7


--****************** 国内平台 Start ******************--
CHANNEL_APP_STORE		=	"appstore"		-- AppStore
CHANNEL_IOS_91			=	"ios91"			-- ios 91
CHANNEL_IOS_TB			=	"iostongbu"		-- ios 同步推
CHANNEL_IOS_PP			=	"iospp"			-- ios pp
CHANNEL_IOS_HM			=	"ioshaima"		-- ios 海马
CHANNEL_IOS_KY			=	"ioskuaiyong"	-- ios 快用
CHANNEL_IOS_IT			=	"iositools"     -- ios iTools
CHANNEL_IOS_XY			=	"iosxy"			-- ios xy
CHANNEL_IOS_I4			=	"iosi4"			-- ios i4
CHANNEL_IOS_JHHY		=   "appstoreyd"	-- ios 佳和互娱
CHANNEL_IOS_JHHY2 		=   "appstoreyd2"   -- ios 佳和互娱
CHANNEL_IOS_JHHY3 		=   "appstoreyd3"   -- ios 佳和互娱
CHANNEL_IOS_JHHY4 		=   "appstoreyd4"   -- ios 佳和互娱
CHANNEL_IOS_JHHY5 		=   "appstoreyd5"   -- ios 佳和互娱
CHANNEL_IOS_JHHY6 		=   "appstoreyd6"   -- ios 佳和互娱
CHANNEL_IOS_JHHY7 		=   "appstoreyd7"   -- ios 佳和互娱
CHANNEL_IOS_JHHY8 		=   "appstoreyd8"   -- ios 佳和互娱
CHANNEL_IOS_SF_185		=   "appstore185"	-- ios 私服185

CHANNEL_ANYSDK				 = "anysdk"
CHANNEL_ANDROID_360          = "android360"    		-- 安卓 360
CHANNEL_ANDROID_DK           = "androidduoku"  		-- 安卓 DuoKu
CHANNEL_ANDROID_WYX          = "androidwyx"     	-- 安卓 wyx
CHANNEL_ANDROID_WYX2         = "androidwyx2"    	-- 安卓 wyx2
CHANNEL_ANDROID_YYH			 = "androidyyh"			-- 应用汇
CHANNEL_ANDROID_BAIDU 		 = "androidbaidu"   	-- 安卓百度
CHANNEL_ANDROID_PPS 		 = "androidpps"     	-- 安卓PPS -
CHANNEL_ANDROID_49YOU 		 = "android49you"   	-- 安卓49you
CHANNEL_ANDROID_YOUKU 		 = "androidyouku"   	-- 安卓youku
CHANNEL_ANDROID_UMIPAY 		 = "androidumipay"  	-- 安卓有米 -
CHANNEL_ANDROID_SNAIL		 = "androidsnail"   	-- 安卓免商店
CHANNEL_ANDROID_TENCENT		 = "androidyyb"     	-- 安卓应用宝
CHANNEL_ANDROID_SINA		 = "androidsina"    	-- 安卓新浪
CHANNEL_ANDROID_UC		 	 = "androiduc"   		-- 安卓UC
CHANNEL_ANDROID_JODO		 = "androidzhuodong" 	-- 安卓卓动 -
CHANNEL_ANDROID_JODO_2		 = "androidzhuodong_2" 	-- 安卓卓动2 -
CHANNEL_ANDROID_YL           = "androidyoulong"   	-- 安卓游龙 -
CHANNEL_ANDROID_TENCENT2     = "androidyyb2"     	-- 应用宝2
CHANNEL_ANDROID_TENCENT3     = "androidyybhy"     	-- 应用宝3
CHANNEL_ANDROID_TENCENTY     = "androidyyby"     	-- 应用宝4
CHANNEL_ANDROID_TUI          = "androidtuitui"    	-- 推推

CHANNEL_ANDROID_91		 	 = "android91"   		-- 安卓91
CHANNEL_ANDROID_MI		 	 = "androidmi"   		-- 安卓小米
CHANNEL_ANDROID_OPPO		 = "androidoppo"   		-- 安卓OPPO
CHANNEL_ANDROID_DANGLE		 = "androiddangle"  	-- 安卓当乐
CHANNEL_ANDROID_HUAWEI		 = "androidhuawei"  	-- 安卓华为
CHANNEL_ANDROID_ANZHI		 = "androidanzhi"   	-- 安卓安智 -
CHANNEL_ANDROID_JINLI	 	 = "androidjinli"   	-- 安卓金立 -
CHANNEL_ANDROID_4399	 	 = "android4399"   		-- 安卓4399
CHANNEL_ANDROID_MZW		 	 = "androidmzw"   		-- 安卓拇指玩 -
CHANNEL_ANDROID_VIVO	 	 = "androidvivo"   		-- 安卓步步高
CHANNEL_ANDROID_PIPAW	 	 = "androidpipaw"   	-- 安卓琵琶网 -
CHANNEL_ANDROID_MEIZU	 	 = "androidmeizu"   	-- 安卓魅族 -
CHANNEL_ANDROID_COOLPAD	 	 = "androidcoolpad" 	-- 安卓酷派
CHANNEL_ANDROID_LENOVO	 	 = "androidlenovo"  	-- 安卓联想 -
CHANNEL_ANDROID_XMW 		 = "androidxmw"  		-- 安卓熊猫玩
CHANNEL_ANDROID_SOUGOU 		 = "androidsougo"  		-- 安卓搜狗
CHANNEL_ANDROID_U9         	 = "androidu9"			-- 安卓U9
CHANNEL_ANDROID_SF			 = "androidsf"          -- 安卓私服
CHANNEL_ANDROID_SF2			 = "androidsf2"         -- 安卓私服2
CHANNEL_ANDROID_SF_DM		 = "androidsfdm"        -- 安卓私服大麦
CHANNEL_ANDROID_SF_16WIFI    = "android16wifi"      -- 安卓私服16wifi
CHANNEL_WIN_PHONE_8_SF	     = "winphone8sf"        -- WP私服
CHANNEL_WIN_PHONE_8_SF_MZZB	 = "winphone8sf_mzzb"   -- WP私服_盟主争霸
CHANNEL_ANDROID_SF_RD		 = "androidrd"			-- 安卓私服热岛
CHANNEL_ANDROID_SF_37		 = "android37"			-- 安卓私服u37733
CHANNEL_ANDROID_SF_LC		 = "androidlc"			-- 安卓私服六城网络
CHANNEL_ANDROID_SF_185		 = "android185"			-- 安卓私服185
CHANNEL_ANDROID_SF_SW		 = "androidsw"			-- 安卓私服说玩
CHANNEL_ANDROID_SF_456		 = "android456"			-- 安卓私服456
CHANNEL_ANDROID_SF_LHH		 = "androidlhh"			-- 安卓私服乐嗨嗨
CHANNEL_ANDROID_PYW		     = "androidpyw"			-- 安卓朋友玩
CHANNEL_ANDROID_FEE_ZHU		 = "androidfz"			-- 安卓飞猪
CHANNEL_ANDROID_SYM 		 = "androidsym" 		-- 安卓手游谜
CHANNEL_ANDROID_SYM2 		 = "androidsym2" 		-- 安卓手游谜
--****************** 国内平台 End ******************--

--****************** 台湾平台 Start ******************--
CHANNEL_APP_TW				 = "appstoretw"			-- ios台湾
CHANNEL_ANDROID_TW		 	 = "androidgoogletw"   	-- 安卓台湾
CHANNEL_ANDROID_58PAY        = "android58play"   	-- 台湾58Pay
CHANNEL_ANDROID_TWLZ         = "androidlongzhong" 	-- 台湾隆中
CHANNEL_ANDROID_JODO_TW		 = "androidzhuodongtw" 	-- 安卓台湾 卓动
CHANNEL_ANDROID_IPART_TW     = "androidiparttw" 	-- 安卓iPart
CHANNEL_ANDROID_COOINS_TW	 = "androidcooinstw" 	-- 安卓台湾Cooins
CHANNEL_APP_TWTY			 = "appstoretwty"		-- ios台湾
CHANNEL_ANDROID_TWTY		 = "androidgoogletwty"  -- 安卓台湾台游
--****************** 台湾平台 End ******************--

--****************** 越南平台 Start ******************--
CHANNEL_APP_YN				 = "appstoreyn"			-- ios 越南
CHANNEL_ANDROID_YN			 = "androidgoogleyn" 	-- 安卓越南
CHANNEL_WIN_PHONE_8_YN		 = "winphone8yn"		-- WP越南
CHANNEL_APP_YN2				 = "appstoreyn2"		-- ios 越南2
CHANNEL_ANDROID_YN2			 = "androidgoogleyn2" 	-- 安卓越南2
CHANNEL_WIN_PHONE_8_YN2		 = "winphone8yn2"		-- WP越南2
-- CHANNEL_APP_YN3				 = "appstoreyn3"		-- ios 越南3
-- CHANNEL_ANDROID_YN3			 = "androidgoogleyn3" 	-- 安卓越南3
CHANNEL_APP_YN3				 = "appstoreyn3new"		-- ios 越南3
CHANNEL_ANDROID_YN3			 = "androidyn3new" 	-- 安卓越南3
CHANNEL_GOOGLE_ANDROID_YN3	 = "androidgoogleyn3new" 	-- 安卓谷歌越南3
CHANNEL_WIN_PHONE_8_YN3		 = "winphone8yn3"		-- WP越南3

CHANNEL_APP_MKH				 = "appstoremkh2"		-- ios 越南3
CHANNEL_ANDROID_MKH			 = "androidmkh2" 	-- 安卓越南3

--****************** 越南平台 End ******************--


--****************** 泰国平台 Start ******************--
CHANNEL_APP_THAI			 = "appstoreini3"		-- ios 泰国
CHANNEL_ANDROID_THAI		 = "androidgoogleini3" 	-- 安卓泰国
--****************** 泰国平台 End ******************--


--****************** 韩国平台 Start ******************--
CHANNEL_IOS_KOREA       	 = "appstorekorea" 		-- ios 韩国
CHANNEL_ANDROID_KOREA        = "androidtstorekorea" --android 韩国 T-Store
CHANNEL_ANDROID_NSTORE_KOREA = "androidnstorekorea" --android 韩国 N-Store
CHANNEL_ANDROID_GOOGLE_KOREA = "androidgooglekorea" --android 韩国 Google
--****************** 韩国平台 End ******************--


--****************** 新马简体 Start ******************--
CHANNEL_APP_SGMY			 = 	"appstorexm"		-- ios新马
CHANNEL_ANDROID_SGMY		 = "androidgooglexm" 	-- 安卓新马
--****************** 新马简体 End ******************--

--****************** 东南亚英文 Start ******************--
CHANNEL_ANDROID_USA          = "androidgoogleen"    -- 东南亚英文版安卓
CHANNEL_APPSTORE_EN  		 = "appstoreen"			-- 东南亚英文版ios
--****************** 东南亚英文 End ******************--

--****************** 柬埔寨英文 Start ******************--
CHANNEL_ANDROID_EN_KH          = "androidgooglekh"
--****************** 柬埔寨英文 End ******************--

--****************** 微信英文 Start ******************--
CHANNEL_ANDROID_WEIXIN		 = "androidweixin"    -- 微信android
CHANNEL_IOS_WEIXIN			 = "appstoreweixin"   -- 微信ios
--****************** 微信亚英文 End ******************--

--****************** WP中文 Start ******************--
CHANNEL_WIN_PHONE_8			 = "winphone8"			-- 简体WP
CHANNEL_WIN_PHONE_8_TW		 = "winphone8tw"		-- 繁体WP
--****************** WP中文 End ******************--

CHANNEL_FACEBOOK 		= 	"facebook"

--****************** WP巴西 Start ******************--
CHANNEL_WIN_PHONE_8_BRAZIL  = "winphone8brazil"
--****************** WP巴西 End ******************--

--****************** 北美 Start ******************--
CHANNEL_WIN_PHONE_8_US  = "winphone8us"      
CHANNEL_IOS_ENUS      	= "appstoreus"
CHANNEL_ANDROID_ENUS	= "androidgoogleus"       
--****************** WP北美 End ********************--

--****************** WP欧洲 Start ******************--
CHANNEL_WIN_PHONE_8_EU  = "winphone8eu"             
--****************** WP欧洲 End ********************--

--****************** WP大洋洲 Start ******************--
CHANNEL_WIN_PHONE_8_AU  = "winphone8au"             
--****************** WP大洋洲 End ********************--

--****************** 印尼平台 Start ******************--
CHANNEL_IOS_IDN      = "appstoreidn"                  -- ios 印尼
CHANNEL_ANDROID_IDN  = "androidgoogleidn"             -- 安卓印尼
--****************** WP北美 End ******************--

--******************* 英文版 M50 平台Begin *************
CHANNEL_IOS_EN_M50   = "appstorem502"
CHANNEL_ANDROID_EN_M50   = "androidgooglem50"
--******************* 英文版 M50 平台End ***************

--******************* 中文版 M50 平台Begin *************
CHANNEL_IOS_CN_M50   = "appstorem50cn"
CHANNEL_ANDROID_CN_M50   = "androidgooglem50cn"
--******************* 中文版 M50 平台End ***************

--******************* 缅甸 平台Begin *************
CHANNEL_IOS_MYANMAR   = "appstoremyanmar"
CHANNEL_ANDROID_MYANMAR   = "androidmyanmar"
--******************* 缅甸 平台End ***************

--******************* 国内 SF 指尖游戏 平台Begin *************
CHANNEL_IOS_CN_SF_ZJW  = "appstorezjw"
CHANNEL_IOS_CN_SF_ZJW2  = "appstorezjw2"
CHANNEL_IOS_CN_SF_ZJW3  = "appstorezjw3"
CHANNEL_IOS_CN_SF_ZJW4  = "appstorezjw4"
CHANNEL_IOS_CN_SF_ZJW5  = "appstorezjw5"
--******************* 国内 SF 指尖游戏   End    *************

--******************* 国内 SF 痛快玩 平台Begin *************
CHANNEL_IOS_CN_SF_TKW  = "androidtkw"
--******************* 国内 SF 痛快玩   End    *************

--******************* 国内 IOS 平台Begin *************
CHANNEL_IOS_CN_DWX  = "appstorech"
CHANNEL_IOS_CN_DWX2  = "appstorech2"
CHANNEL_IOS_CN_DTJH  = "appstoredtjh"  --爱贝和ios
--******************* 国内 IOS   End    *************

--******************* 国内 新热岛 Begin *************
CHANNEL_IOS_CN_RD_2  = "appstoreydzs"
CHANNEL_ANDROID_CN_RD_2  = "androidydzs"
CHANNEL_ANDROID_CN_RD_3  = "androidydzs2"
--******************* 国内 新热岛 End    *************

--******************* 国内 SF185 易接 Begin *************
CHANNEL_ANDROID_CN_JHDLD = "androiddld"
CHANNEL_APPSTORE_CN_JHDLD = "appstoredld"

--******************* 国内 SF185 易接 END *************

--******************* 国内 SF185 易接 Begin *************
CHANNEL_ANDROID_CN_JIANWAN 	= "androidjianwan"
CHANNEL_IOS_CN_JIANWAN 		= "appstorejianwan"
--******************* 国内 SF185 易接 END *************

--******************* 国内 SF quick Begin *************
CHANNEL_ANDROID_CN_JHQYZ 	= "androidjhqy"  		-- 江湖群英传安卓
CHANNEL_APPSTORE_CN_JHQYZ 	= "appstorejhqy" 		-- 江湖群英传越狱
CHANNEL_APPSTORE_CN_JHQYZ1 	= "appstorejhqy1" 		-- iOS 正式1 街机格斗王
CHANNEL_APPSTORE_CN_JHQYZ2 	= "appstorejhqy2" 		-- iOS 正式2 山海经异兽录
CHANNEL_ANDROID_CN_JHQYZ_XQ = "androidjhqyxiao7"  	-- 江湖群英传 安卓小7渠道
CHANNEL_APPSTORE_CN_JHQYZ_XQ = "appstorejhqyxiao7" 	-- 江湖群英传 小7越狱

CHANNEL_APPSTORE_CN_QINIANBT = "appstoreqinian"       -- 七年 大武侠满V
CHANNEL_ANDROID_CN_QINIANBT = "androidqinian"       -- 七年 大武侠满V

CHANNEL_APPSTORE_CN_JHQYZ4  = "appstorejhqy3" 		-- iOS 正式3 街机风云
CHANNEL_APPSTORE_CN_JHQYZ5  = "appstorejhqy4" 		-- iOS 正式4 霸王战纪
CHANNEL_APPSTORE_CN_JHQYZ6  = "appstorejhqy5" 		-- iOS 专服5 三国街机玩
CHANNEL_APPSTORE_CN_JHQYZ7  = "appstorejhqy6" 		-- iOS 专服6 江湖妹妹了解下
CHANNEL_APPSTORE_CN_JHQYZ8  = "appstorejhqy7" 		-- iOS 专服7 三国街机合击
CHANNEL_APPSTORE_CN_JHQYZ9  = "appstorejhqy8" 		-- iOS 专服8 暴点の少女
CHANNEL_APPSTORE_CN_JHQYZ10  = "appstorejhqy9" 	    -- iOS 专服 武侠霸王

CHANNEL_APPSTORE_CN_JHQYZ3    = "appstorejhqyhf" 	-- iOS 混服 武侠大暴走
CHANNEL_APPSTORE_CN_JHQYZ_HF1 = "appstorejhqyhf2" 	-- IOS 混服 武林至尊
CHANNEL_APPSTORE_CN_JHQYZ_HF2 = "appstorejhqyhf3" 	-- IOS 混服 挂机群侠传
CHANNEL_APPSTORE_CN_JHQYZ_HF3 = "appstorejhqyhf4"   -- IOS 混服 大武侠传奇
CHANNEL_APPSTORE_CN_JHQYZ_HF4 = "appstorejhqyhf5"   -- IOS 混服 江湖传奇
CHANNEL_APPSTORE_CN_JHQYZ_HF5 = "appstorejhqyhf7"   -- IOS 混服 武侠物语
CHANNEL_APPSTORE_CN_JHQYZ_HF6 = "appstorejhqyhf8"   -- IOS 混服 征战江湖
CHANNEL_APPSTORE_CN_JHQYZ_HF7 = "appstorejhqyhf9"   -- IOS 混服 江湖Q传
CHANNEL_APPSTORE_CN_JHQYZ_HF8 = "appstorejhqyhf10"  -- IOS 混服 新武侠大暴走
CHANNEL_APPSTORE_CN_JHQYZ_HF9 = "appstorejhqyhf11"  -- IOS 混服 江湖物语
CHANNEL_APPSTORE_CN_JHQYZ_HF10 = "appstorejhqyhf12"  -- IOS 混服 江湖天下
CHANNEL_APPSTORE_CN_JHQYZ_HF11 = "appstorejhqyhf13"  -- IOS 混服 江湖至尊
CHANNEL_APPSTORE_CN_JHQYZ_HF12 = "appstorejhqyhf14"  -- IOS 混服 武林盟主
CHANNEL_APPSTORE_CN_JHQYZ_HF13 = "appstorejhqyhf15"  -- IOS 混服 武林天下
CHANNEL_APPSTORE_CN_JHQYZ_HF14 = "appstorejhqyhf16"  -- IOS 混服 萌卡江湖
CHANNEL_APPSTORE_CN_JHQYZ_HF15 = "appstorejhqyhf17"  -- IOS 混服 笑江湖
CHANNEL_APPSTORE_CN_JHQYZ_HF16 = "appstorejhqyhf18"  -- IOS 混服 大话江湖
CHANNEL_APPSTORE_CN_JHQYZ_HF17 = "appstorejhqyhf19"  -- IOS 混服渠道3 江湖物语 
CHANNEL_APPSTORE_CN_JHQYZ_HF18 = "appstorejhqyhf20"  -- IOS 混服渠道3 江湖至尊 
CHANNEL_APPSTORE_CN_JHQYZ_HF19 = "appstorejhqyhf21"  -- IOS 混服渠道3 武侠物语 
CHANNEL_APPSTORE_CN_JHQYZ_HF20 = "appstorejhqyhf22"  -- IOS 混服渠道2 武侠风云传 
CHANNEL_APPSTORE_CN_JHQYZ_HF21 = "appstorejhqyhf23"  -- IOS 混服渠道6 大侠请留下

CHANNEL_ANDROID_CN_BTJHQYZ 	 = "androidjhqybt" 	 -- 江湖群英传bt 安卓
CHANNEL_APPSTORE_CN_BTJHQYZ  = "appstorejhqybt"  -- 江湖群英传bt 越狱

--******************* 国内 SF quick END *************

--******************* 国内 appstore 三方人子 Begin  *******************
CHANNEL_APPSTORE_CN_JHRWX   = "appstorewlmz"  	-- 江湖任我行
CHANNEL_APPSTORE_CN_WLQXZ   = "appstorewlmz2" 	--武林群侠传
CHANNEL_APPSTORE_CN_WXMZ	= "appstoredh" 		-- 武侠萌传  东海
CHANNEL_APPSTORE_CN_SFRZ_WLQZ = "appstorewlmz3" -- 武林q传
--******************* 国内 appstore 三方人子 End *******************

--******************* 国内 appstore 喵人 Begin  *******************
CHANNEL_APPSTORE_CN_MR1   = "appstorewlmz4"  	-- 萌幻江湖
CHANNEL_APPSTORE_CN_MR2   = "appstorewlmz5" 	-- 武林萌侠
--******************* 国内 appstore 喵人 End  *******************

--******************* 海外 BTSDK 叫我大宗师 BEGIN *******************
CHANNEL_ANDROID_TW_JWDZS   = "androidjwdzs"  	
--******************* 海外 BTSDK 叫我大宗师 END   *******************
--******************* 海外 BTSDK Swordsman Legend BEGIN *******************
CHANNEL_ANDROID_IND_SMLEGEND   = "androidindia"  	
--******************* 海外 BTSDK Swordsman Legend  END   *******************



-- ***********************************************************************
-- 								SubChannel
-- ***********************************************************************
SUBCHANNEL_APP_MKH1             = "mkh1apple"		
SUBCHANNEL_ANDROID_MKH1         = "mkh1android"

SUBCHANNEL_APP_MKH2             = "mkh2apple"		
SUBCHANNEL_ANDROID_MKH2         = "mkh2android"

SUBCHANNEL_APP_MKH3             = "mkh3apple"		
SUBCHANNEL_ANDROID_MKH3         = "mkh3android" 	

SUBCHANNEL_APP_MKH4             = "mkh4apple"		
SUBCHANNEL_ANDROID_MKH4         = "mkh4android" 	

SUBCHANNEL_APP_MKH4EN           = "mkh4enapple"
SUBCHANNEL_ANDROID_MKH4EN       = "mkh4enandroid" 	
-- ***********************************************************************
-- 								渠道号下载0day标记 begin
-- ***********************************************************************
ShouldDownload0Day = {}
ShouldDownload0Day[SUBCHANNEL_APP_MKH1] = true
ShouldDownload0Day[SUBCHANNEL_ANDROID_MKH1] = true

ShouldDownload0Day[SUBCHANNEL_APP_MKH2] = true
ShouldDownload0Day[SUBCHANNEL_ANDROID_MKH2] = true

ShouldDownload0Day[SUBCHANNEL_APP_MKH3] = false
ShouldDownload0Day[SUBCHANNEL_ANDROID_MKH3] = false

ShouldDownload0Day[SUBCHANNEL_APP_MKH4] = false
ShouldDownload0Day[SUBCHANNEL_ANDROID_MKH4] = true

ShouldDownload0Day[SUBCHANNEL_APP_MKH4EN] = false
ShouldDownload0Day[SUBCHANNEL_ANDROID_MKH4EN] = true
-- ***********************************************************************
-- 								渠道号下载0day标记 end
-- ***********************************************************************




--Role Resource 相关
kPortraitTypeRoleProfile		= 1
kPortraitTypeBattleCmdSlot		= 2
kPortraitTypeItemGrid 			= 3
kPortraitTypeTeamGrid			= 4

kAttackFrameEventNone				= 0
kAttackFrameEventSingleDamage		= 1
kAttackFrameEventAllDamage			= 10
kAttackFrameEventPlaySoundEffect 	= 100
kAttackFrameEventPlayParticleFX 	= 1000
kAttackFrameEventShowRoleShake		= 10000

kDryFrameAttribIndexFrameFile		= 1
kDryFrameAttribIndexFrameW			= 2
kDryFrameAttribIndexFrameH			= 3
kDryFrameAttribIndexFootPosX		= 4
kDryFrameAttribIndexFootPosY		= 5
kDryFrameAttribIndexFrameOffsetX	= 6
kDryFrameAttribIndexFrameOffsetY	= 7
kDryFrameAttribIndexCloseDistance	= 8

kActionIDNone			= 0
kActionIDStandBy 		= 1
kActionIDAttack			= 2
kActionIDBurstAttack 	= 3

kAttackShowTypeMA		= 0
kAttackShowTypeSA		= 1
kAttackShowTypeDSA		= 2

RoleActionIDTableNum 	= 3
RoleActionIDTable 		= {}
RoleActionIDTable[0] = kActionIDStandBy
RoleActionIDTable[1] = kActionIDAttack
RoleActionIDTable[2] = kActionIDBurstAttack

RoleActionNameTableNum = 3
RoleActionNameTable = {}
RoleActionNameTable[0] = "standby"
RoleActionNameTable[1] = "attack"
RoleActionNameTable[2] = "burstattack"

kBattleStoryModeActionTypeAttack 				= 1
kBattleStoryModeActionTypeRoleAppear 			= 2
kBattleStoryModeActionTypeRoleDisappear 		= 3
kBattleStoryModeActionTypeRoleMoveTo			= 4
kBattleStoryModeActionTypeRoleGoIntoPosition 	= 5
kBattleStoryModeActionTypeLoadRole				= 6


WeekGuideMaxLevel = 6


-- 任务相关

TASK_CHECK_TYPE_FIGHT_POINT_UP = 1
TASK_CHECK_TYPE_VIP_LEVEL_UP = 2




TASK_CONDITION_TYPE_FIGHT_POINT_UP = 301
TASK_CONDITION_TYPE_VIP_LEVEL_UP = 302

-- 技能品质资源
Skill_Quality_Icon_Srcs = {}
Skill_Quality_Icon_Srcs[1] = "png/ui/icons/skill_quality_d.png"
Skill_Quality_Icon_Srcs[2] = "png/ui/icons/skill_quality_c.png"
Skill_Quality_Icon_Srcs[3] = "png/ui/icons/skill_quality_b.png"
Skill_Quality_Icon_Srcs[4] = "png/ui/icons/skill_quality_a.png"
Skill_Quality_Icon_Srcs[5] = "png/ui/icons/skill_quality_s.png"
Skill_Quality_Icon_Srcs[6] = "png/ui/icons/skill_quality_s_plus.png"
Skill_Quality_Icon_Srcs[7] = "png/ui/icons/skill_quality_s_plus2.png"


--英雄类型资源
CardTypeIconSrcs = {}
CardTypeIconSrcs[1] = "png/ui/windows/HeroFullInfoWindow/type_icon_roudun.png"
CardTypeIconSrcs[2] = "png/ui/windows/HeroFullInfoWindow/type_icon_shanghai.png"
CardTypeIconSrcs[3] = "png/ui/windows/HeroFullInfoWindow/type_icon_buff.png"
CardTypeIconSrcs[4] = "png/ui/windows/HeroFullInfoWindow/type_icon_zhiliao.png"
CardTypeIconSrcs[5] = "png/ui/windows/HeroFullInfoWindow/type_icon_bisha.png"

CardTypeWordSrcs = {}
CardTypeWordSrcs[1] = "png/ui/windows/HeroFullInfoWindow/type_word_roudun.png"
CardTypeWordSrcs[2] = "png/ui/windows/HeroFullInfoWindow/type_word_shanghai.png"
CardTypeWordSrcs[3] = "png/ui/windows/HeroFullInfoWindow/type_word_buff.png"
CardTypeWordSrcs[4] = "png/ui/windows/HeroFullInfoWindow/type_word_zhiliao.png"
CardTypeWordSrcs[5] = "png/ui/windows/HeroFullInfoWindow/type_word_bisha.png"


IMPROVE_FIGHT_TIP_ADD_EQUIPMENT = "addEquipment"
IMPROVE_FIGHT_TIP_ADD_TRUMP = "addTrump"
IMPROVE_FIGHT_TIP_SKILL_UPGRADE = "skillUpgrade"
IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT = "upgradeEquipment"
IMPROVE_FIGHT_TIP_ADD_MAGIC = "addMagic"
IMPROVE_FIGHT_TIP_ADD_GEM   =  "addGem"
IMPROVE_FIGHT_TIP_UPGRADE_HERO = "upgradeHero"
IMPROVE_FIGHT_TIP_SWALLOW_HERO = "swallowHero"
IMPROVE_FIGHT_TIP_CALL_HERO = "callHero"
IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE = "selectHerUpgrade"
IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING = "HeroTraining"
IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH = "HeroBreakthrough"

REFINING_TYPE_CARD = "card"
REFINING_TYPE_PIECE = "cardPiece"


TD_EVENT_CREATE_HERO = 0


--开服活动对应功能id
OpenServiceActivity_DailyLoad   = 1
OpenServiceActivity_FirstPay    = 2
OpenServiceActivity_INVEST      = 3
OpenServiceActivity_TotalPay    = 4
OpenServiceActivity_LV_Award    = 5
OpenServiceActivity_Calling     = 6
OpenServiceActivity_Shenling    = 7
OpenServiceActivity_LV_Ranking  = 8
OpenServiceActivity_PK_Ranking  = 9
--战败时 各功能跳转映射
UP_FIGHT_CALL_HERO          =   1
UP_FIGHT_UPGRADE_HERO       =   2
UP_FIGHT_SWALLOW            =   3
UP_FIGHT_ADD_EQUIP2         =   4
UP_FIGHT_UPGRADE_SKILL      =   5
UP_FIGHT_ADD_MAGIC          =   6
UP_FIGHT_ADD_GEM            =   7
UP_FIGHT_UPGRADE_EQUIP      =   8
UP_FIGHT_ADD_EQUIP          =   9
UP_FIGHT_TRAINING			= 	10
UP_FIGHT_BRAKTHROUGH		= 	11


--磁盘存储数据类型
DISK_DATA_TYPE_MAIL					= "mail"
DISK_DATA_TYPE_RESOURCE_DOWNLOAD	= "resource_download"
DISK_DATA_TYPE_ACCOUNT				= "account"

--入帮条件
CONDITION_TYPE_LEVEL = 1
CONDITION_TYPE_VIP = 2
CONDITION_TYPE_NONE = 3
CONDITION_TYPE_LOCKED = 4

--奇遇功能ID
ACTIVITYS_FLOWERS			= 1
ACTIVITYS_LEVEL_REWARDS		= 2
ACTIVITYS_GUESS				= 3
ACTIVITYS_DRINK_WINE		= 4
ACTIVITYS_SEMDHERO			= 5
ACTIVITYS_TREASURE_BOX		= 6
ACTIVITYS_EXCHANGE			= 7
ACTIVITYS_ORDER_DISHES		= 8
ACTIVITYS_ROB_MAGIC			= 9
ACTIVITYS_WORKINGSHOP		= 10




--anysdk渠道号列表
CHANNEL_ID_360 				= "000023"
CHANNEL_ID_WDJ 				= "000116"
CHANNEL_ID_OPPO 			= "000020"
CHANNEL_ID_UC 				= "000255"
CHANNEL_ID_XIAOMI 			= "000066"
CHANNEL_ID_HUAWEI 			= "000054"


--不同英雄的品质
CARD_QUALITY_TYPE_GREEN     = "green"
CARD_QUALITY_TYPE_BLUE      = "blue"
CARD_QUALITY_TYPE_PURPLE    = "purple"
CARD_QUALITY_TYPE_PURPLE_KING = "purpleKing"
CARD_QUALITY_TYPE_ORANGE    = "orange"
CARD_QUALITY_TYPE_RED       = "red"
CARD_QUALITY_TYPE_RED_kING = "redKing"
CARD_QUALITY_TYPE_ORANGE_kING = "orangeKing"

--不同品质的英雄对应的背景类型
BackgroundByQualityTable = {}
BackgroundByQualityTable[CARD_QUALITY_TYPE_GREEN] 	= "png/ui/background/hero_full_info_background_green.png"	--英雄详情背景：绿色
BackgroundByQualityTable[CARD_QUALITY_TYPE_BLUE] 	= "png/ui/background/main_base.png"							--英雄详情背景：蓝色
BackgroundByQualityTable[CARD_QUALITY_TYPE_PURPLE] 	= "png/ui/background/hero_full_info_background_purple.png"	--英雄详情背景：紫色
BackgroundByQualityTable[CARD_QUALITY_TYPE_ORANGE] 	= "png/ui/background/hero_full_info_background_orange.png"	--英雄详情背景：橙色
BackgroundByQualityTable[CARD_QUALITY_TYPE_RED] 	= "png/ui/background/hero_full_info_background_red.png"     --英雄详情背景：红色
-- BackgroundByQualityTable[CARD_QUALITY_TYPE_PURPLE_KING] = ""
-- BackgroundByQualityTable[CARD_QUALITY_TYPE_ORANGE_kING] = ""


--************************************
-- 游戏内部自制闪屏页设置
--************************************
SplashScreensChannel = {}
SplashScreensEndToDo = {}

-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][1] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][1].img = "png/ui/checkUpdate/splash1_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][1].duration = 3.0
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][2] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][2].img = "png/ui/checkUpdate/splash2_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN][2].duration = 1.0
-- SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_YN] = PlatformWP8YNInitSDK

SplashScreensChannel["qinianmjh"] = {}
SplashScreensChannel["qinianmjh"][1] = {}
SplashScreensChannel["qinianmjh"][1].img = "png/ui/checkUpdate/splash_warn_qinian_mjh.png"
SplashScreensChannel["qinianmjh"][1].duration = 3.0
SplashScreensEndToDo["qinianmjh"] = nil

-- SplashScreensChannel[CHANNEL_APP_YN] = {}
-- SplashScreensChannel[CHANNEL_APP_YN][1] = {}
-- SplashScreensChannel[CHANNEL_APP_YN][1].img = "png/ui/checkUpdate/splash1_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_APP_YN][1].duration = 3.0
-- SplashScreensEndToDo[CHANNEL_APP_YN] = nil

-- SplashScreensChannel[CHANNEL_APP_YN2] = {}
-- SplashScreensChannel[CHANNEL_APP_YN2][1] = {}
-- SplashScreensChannel[CHANNEL_APP_YN2][1].img = "png/ui/checkUpdate/splash1_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_APP_YN2][1].duration = 3.0
-- SplashScreensEndToDo[CHANNEL_APP_YN2] = nil

-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][1] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][1].img = "png/ui/checkUpdate/splash1_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][1].duration = 3.0
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][2] = {}
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][2].img = "png/ui/checkUpdate/splash2_wp8_yn_mgh.png"
-- SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN2][2].duration = 1.0
-- SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_YN2] = PlatformWP8YNInitSDK

-- SplashScreensChannel[CHANNEL_APP_YN3] = {}
-- SplashScreensChannel[CHANNEL_APP_YN3][1] = {}
-- SplashScreensChannel[CHANNEL_APP_YN3][1].img = "png/ui/checkUpdate/splash_mgh3.png"
-- SplashScreensChannel[CHANNEL_APP_YN3][1].duration = 3.0
-- SplashScreensEndToDo[CHANNEL_APP_YN3] = nil

-- SplashScreensChannel[CHANNEL_ANDROID_YN3] = {}
-- SplashScreensChannel[CHANNEL_ANDROID_YN3][1] = {}
-- SplashScreensChannel[CHANNEL_ANDROID_YN3][1].img = "png/ui/checkUpdate/splash_mgh3.png"
-- SplashScreensChannel[CHANNEL_ANDROID_YN3][1].duration = 3.0
-- SplashScreensEndToDo[CHANNEL_ANDROID_YN3] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN3] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN3][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN3][1].img = "png/ui/checkUpdate/splash_mgh3.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_YN3][1].duration = 3.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_YN3] = PlatformWP8YNInitSDK

SplashScreensChannel[CHANNEL_WIN_PHONE_8_US] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_US][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_US][1].img = "png/ui/checkUpdate/splash1_wp8_br.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_US][1].duration = 3.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_US] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_AU] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_AU][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_AU][1].img = "png/ui/checkUpdate/splash1_wp8_br.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_AU][1].duration = 3.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_AU] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_EU] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_EU][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_EU][1].img = "png/ui/checkUpdate/splash1_wp8_br.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_EU][1].duration = 3.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_EU] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_BRAZIL] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_BRAZIL][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_BRAZIL][1].img = "png/ui/checkUpdate/splash1_wp8_br.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_BRAZIL][1].duration = 3.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_BRAZIL] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF][1].img = "png/ui/checkUpdate/splash_eazygame.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF][1].duration = 2.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_SF] = nil

SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF_MZZB] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF_MZZB][1] = {}
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF_MZZB][1].img = "png/ui/checkUpdate/splash_eazygame.png"
SplashScreensChannel[CHANNEL_WIN_PHONE_8_SF_MZZB][1].duration = 2.0
SplashScreensEndToDo[CHANNEL_WIN_PHONE_8_SF_MZZB] = nil


--************************************
-- 渠道支付方式 付款类型
--************************************
PAYMENT_STATE_OPEN							= 1
PAYMENT_STATE_CLOSE							= 2

PAYMENT_TYPE_DEFAULT                        = "Default"
PAYMENT_TYPE_IOS_APPSTORE                   = "AppStore"
PAYMENT_TYPE_ANDROID_GOOGLESTORE            = "GoogleStore"
PAYMENT_TYPE_WINDOWSMOBILE_STORE            = "WindowsPhoneStore"
PAYMENT_TYPE_GFINDER_PAYPAL                 = "PayPal"
PAYMENT_TYPE_GFINDER_PAYMENT_WALL           = "Paymentwall"
PAYMENT_TYPE_OPENXLIVE_PAYPAL               = "OpenXLive_Paypal"
PAYMENT_TYPE_GOOGLE 						= "gwallet"
PAYMENT_TYPE_MOL 							= "mol_acct"
PAYMENT_TYPE_ZJW_APPSTORE					= "zjw_appstore"
PAYMENT_TYPE_ZJW_THIRD_PAY 					= "zjw_third_pay"
PAYMENT_TYPE_CN_APPSTORE					= "CN_AppStore"
PAYMENT_TYPE_CN_WECHAT						= "CN_WeChat"
PAYMENT_TYPE_CN_ALIPAY						= "CN_AliPay"
PAYMENT_TYPE_ZJW_WECHAT                     = "ZJW_WeChat"

-- 国内 IOS 支付 方式
RechargeModeChannels = {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX] 									= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_APPSTORE]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_APPSTORE].id 		= PAYMENT_TYPE_CN_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_APPSTORE].sortId	= 1
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_WECHAT]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_WECHAT].id 		= PAYMENT_TYPE_CN_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_WECHAT].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_WECHAT].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_DWX][PAYMENT_TYPE_CN_WECHAT].lab 		= "微信支付"

RechargeModeChannels[CHANNEL_IOS_CN_DWX2] 									= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_APPSTORE]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_APPSTORE].id 		= PAYMENT_TYPE_CN_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_APPSTORE].sortId	= 1
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_WECHAT]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_WECHAT].id 		= PAYMENT_TYPE_CN_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_WECHAT].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_WECHAT].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_DWX2][PAYMENT_TYPE_CN_WECHAT].lab 		= "微信支付"

-- 国内 指尖玩 支付方式
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW] 										= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_APPSTORE]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_APPSTORE].id 			= PAYMENT_TYPE_ZJW_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_APPSTORE].sortId		= 1
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_APPSTORE].open			= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_APPSTORE].lab 			= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_THIRD_PAY]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_THIRD_PAY].id 			= PAYMENT_TYPE_ZJW_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_THIRD_PAY].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_THIRD_PAY].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW][PAYMENT_TYPE_ZJW_THIRD_PAY].lab 		= "微信支付"

RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2] 										= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_APPSTORE]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_APPSTORE].id 			= PAYMENT_TYPE_ZJW_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_APPSTORE].sortId		= 1
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_THIRD_PAY]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_THIRD_PAY].id 		= PAYMENT_TYPE_ZJW_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_THIRD_PAY].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_THIRD_PAY].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW2][PAYMENT_TYPE_ZJW_THIRD_PAY].lab 		= "微信支付"

RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3] 										= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_APPSTORE]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_APPSTORE].id 			= PAYMENT_TYPE_ZJW_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_APPSTORE].sortId		= 1
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_THIRD_PAY]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_THIRD_PAY].id 		= PAYMENT_TYPE_ZJW_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_THIRD_PAY].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_THIRD_PAY].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW3][PAYMENT_TYPE_ZJW_THIRD_PAY].lab 		= "微信支付"

RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4] 										= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_APPSTORE]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_APPSTORE].id 			= PAYMENT_TYPE_ZJW_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_APPSTORE].sortId		= 1
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_THIRD_PAY]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_THIRD_PAY].id 		= PAYMENT_TYPE_ZJW_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_THIRD_PAY].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_THIRD_PAY].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW4][PAYMENT_TYPE_ZJW_THIRD_PAY].lab 		= "微信支付"

RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5] 										= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_APPSTORE]				= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_APPSTORE].id 			= PAYMENT_TYPE_ZJW_APPSTORE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_APPSTORE].sortId		= 1
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_APPSTORE].open		= PAYMENT_STATE_CLOSE
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_APPSTORE].lab 		= "AppStore支付"
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_THIRD_PAY]			= {}
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_THIRD_PAY].id 		= PAYMENT_TYPE_ZJW_WECHAT
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_THIRD_PAY].sortId		= 2
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_THIRD_PAY].open		= PAYMENT_STATE_OPEN
RechargeModeChannels[CHANNEL_IOS_CN_SF_ZJW5][PAYMENT_TYPE_ZJW_THIRD_PAY].lab 		= "微信支付"


RechargeDefaultModes = {}
RechargeDefaultModes[CHANNEL_IOS_CN_DWX]												= PAYMENT_TYPE_CN_APPSTORE
RechargeDefaultModes[CHANNEL_IOS_CN_SF_ZJW]												= PAYMENT_TYPE_ZJW_APPSTORE	
RechargeDefaultModes[CHANNEL_IOS_CN_SF_ZJW2]											= PAYMENT_TYPE_ZJW_APPSTORE	
RechargeDefaultModes[CHANNEL_IOS_CN_SF_ZJW3]											= PAYMENT_TYPE_ZJW_APPSTORE
RechargeDefaultModes[CHANNEL_IOS_CN_SF_ZJW4]											= PAYMENT_TYPE_ZJW_APPSTORE
RechargeDefaultModes[CHANNEL_IOS_CN_SF_ZJW5]											= PAYMENT_TYPE_ZJW_APPSTORE
--****************************************
-- Login Window Background Image Config
--****************************************
LoginWindowBackgroundImageMainName = "enter_game_bg"
LoginWindowBackgroundImageIsCustomized = {}
LoginWindowBackgroundImageIsCustomized[CHANNEL_WIN_PHONE_8_BRAZIL] = true
LoginWindowBackgroundImageIsCustomized[CHANNEL_WIN_PHONE_8_US] = true
LoginWindowBackgroundImageIsCustomized[CHANNEL_WIN_PHONE_8_EU] = true
LoginWindowBackgroundImageIsCustomized[CHANNEL_WIN_PHONE_8_AU] = true


BUTTONHIDECOLOR = "ff545454" --按钮黑色
TimeCorrection = 0
OurTeamQiPaoFx = {"qipao_lv", "qipao_lan", "qipao_zi"}
EnemyTeamQiPaoFx = {"qipao_lv", "qipao_lan", "qipao_zi"}

--账号绑定激活步骤
ACCOUNT_ACTIVATE_STEP_ONE  = 1   
ACCOUNT_ACTIVATE_STEP_TWO  = 2
ACCOUNT_ACTIVATE_STEP_THREE  = 3

-- get them from cpp side
--YNMKH_Client_ID = "255023264737475"
--YNMKH_Client_Secret_ID = "470172e5-0c45-401a-8c45-e0d343847647"



-- FBADsServiceID 用于广告播放完毕后发送回调时候的识别
-- 1:刷新神兽被动技能
-- 2.抽奖活动
-- 3.高级抽十连
-- 4.武魂商店       蓝
-- 5.宝物精华商店   红
-- 6.灵兽精华商店   紫
FBADsServiceID_PhuThe               = 1
FBADsServiceID_ActivityDig          = 2
FBADsServiceID_AdvSummon            = 3
FBADsServiceID_SoulShop             = 4
FBADsServiceID_EssenceShop          = 5
FBADsServiceID_LingShouShop         = 6
FBADsServiceID_ActivityRewardedVideoAds = 999








