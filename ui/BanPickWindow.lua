-- UIGroupTemplate.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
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
local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
local IMAGE_PATH    	= "png/ui/windows/BanPickWindow/"
local CELL_BG_TABLE = {}
CELL_BG_TABLE[1] 	= IMAGE_PATH.."match_cell_bg_5.png"
CELL_BG_TABLE[2] 	= IMAGE_PATH.."match_cell_bg_4.png"
CELL_BG_TABLE[3] 	= IMAGE_PATH.."match_cell_bg_3.png"
CELL_BG_TABLE[4] 	= IMAGE_PATH.."match_cell_bg_2.png"
CELL_BG_TABLE[5] 	= IMAGE_PATH.."match_cell_bg_1.png"

local SEARCH_ENEMY_TIME = 20  --匹配对手的时间
local RANK_SHOW_NUM 	= 20 --展示前20名排行榜
local CELL_BG_COUNT 	= 5  -- 5种排行背景
local REWARD_ITEM_NUM 	= 3  -- 每行最多3个物品
local ITEM_INDEX_ID 	= 1
local ITEM_INDEX_NUM 	= 2
local INDEX_RANK 		= 1
local INDEX_REWARD 		= 2  -- 奖励index
local INDEX_RANK_DELTA  = 3 
local INDEX_GRADE_ID 	= 1  	
local FIGHT_ITEM_ID 	= 0 --2023 --残杀令 id	现在是动态获取的了
local SEARCH_END_TIME   = 5 -- 5秒后进入选武侠面板
local CARD_COL_NUM      = 5 --武侠展示为5列
local TURN_TYPE_PLAYER  = 1  -- 1 先手
local TURN_TYPE_ENEMY   = 2  -- 2 后手
local OPERATE_TYPE_BAN  = 1  -- 禁选
local OPERATE_TYPE_SELECT = 2 -- 选择
local GO_BATTLE_TIME_NUM = 5  -- 进入战斗倒计时
local NET_CONNECT_NUM	 = 3  --连接次数限制
local BATTLE_RECORD_TYPE_DEF = 9
local BATTLE_RECORD_TYPE_ATT = 10
local ONE_MIN_SECOND    = 60
local ONE_HOUR_SECOND   = 3600
local ONE_DAY_SECOND    = 86400
local NET_HEART_TIME    = 10 --心跳10秒发一次
local NET_HEART_TIMEOUT = 20 -- 心跳超时时间
local WAIT_TIME_NUM     = 5 -- ban 倒计时结束后 未收到数据等待5秒重连

local NETWORK_CONNECT_CODE 			= 1  -- 建立连接
local NETWORK_DISCONNECT_CODE 		= 2  -- 断开连接
local NETWORK_MATCH_CODE 			= 3  -- 开始匹配
local NETWORK_DISMATCH_CODE 		= 4  -- 取消匹配
local NETWORK_MATCH_RESULT_CODE 	= 5  -- 匹配结果
local NETWORK_JOIN_ROOM_CODE 		= 6  -- 加入房间
local NETWORK_OPERATING_CODE 		= 7  -- 回合操作
local NETWORK_OPERATE_RESOULT_CODE 	= 8  -- 回合操作结果
local NETWORK_BATTLE_CODE 			= 9  -- 战斗信息
local NETWORK_STATE_CHANGE 			= 10 --状态改变
local NETWORK_ERROR_CODE 			= 99 -- 错误操作
local NETWORK_STATE_VERIFY_ERROR 	= 0  -- 验证未通过
local NETWORK_STATE_VERIFY_PASS 	= 1  -- 验证通过
local NETWORK_STATE_MATCHING 		= 2  -- 匹配中
local NETWORK_STATE_MATCH_SUCCESS 	= 3  -- 匹配成功
local NETWORK_STATE_IN_ROOM 		= 4  -- 在房间中
local NETWORK_HEAD					= "ws://"

EnemyHeroTable 		= {}
PlayerHeroTable 	= {}
EnemyTeamTable 		= {}
PlayerTeamTable 	= {}
RankItemsTable  	= {} --排行榜items
DynamicImageTable 	= {} --动态加载的图片
RecordItemViewTable = {} -- 战报item

AllRankData			= {} --排行榜数据
BanPickGradeData 	= {} --段位数据
PlayerRankRewardItem = {}  -- 玩家排行奖励
AllCardBaseData 	= {} -- 所有卡牌属性
AllCanUseCards 		= {} --可使用的所有卡牌
AllHerosTable 		= {} --可选择的武侠
HerosIdToIndex 		= {} -- 武侠id 映射

CurrentBanPickData  = {}  --bp 数据
BattleKey 			= nil 
BattleRecordData    = {}  --战报数据
PlayersData 		= {}  --玩家和对手的信息

SearchEnemyTimer 	= nil  --搜索对手timer
SearchTimeNum       = 0
BanPickTimer 		= nil  -- ban 选定时器
GoBattleTimer 		= nil
GoBattleTimeNum 	= 0

IsConnect 			= false  --是否连接成功
IsMatchSuccess 		= false -- 是否匹配成功
HaveCardDataState 	= 1  -- 1 未获取 0 获取 
IsWinSteak 			= false -- 是否连胜
SelectedHeroIndex 	= nil
UserName 			= nil
UserUid 			= nil
IsShowHeroDetail    = false -- 是否为查看详情

EnemyUid 			= nil 
EnemyPoint 			= 0
-- RoomId 				= nil -- 房间id
IsSelectedHero      = false -- 是否选择了武侠
IsPlayRecord 		= nil -- 是否为播放战报
IsReconnect 		= false
BanPickHost 		= nil  -- 长连接地址
BanPickPort 		= nil  -- 长连接端口号
IsFirstRound 		= true  -- 是否为第一回合
IsSearchTimeOut 	= false  --是否搜索超时
CurrentConnectState = 0   -- 当前连接状态
LaseOperateUid 		= nil -- 上一回合的操作对象
IsStartBattle       = false
IsActiveDisconnect  = false  --是否主动断开连接
ConnectErrorNum     = 0  -- 连接次数，超过三次就弹错误提示
HeroSelectView 		= nil

BanPickStartBattleTime = 0
BanPickEndBattleTime   = 0

BanpickBuyCostCoin = 99999999;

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

function onLoad()
	GeneralInitialization()
	ConfigBanPickData()
	InitXmlMultiLang()
	InitGradeRewardView()
	InitRankRewardView()
	InitSearchEnemyView()
end

function onShow()
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame", true)
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame", true)
    InitDynamicImage()
    UpdateRecordData()
    if IsShowHeroDetail == false then
    	GetRankData()
    	RefreshFightCardNum()
    	RefreshBattleRecordRedPoint()
    else
    	IsShowHeroDetail = false
    end
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
	ReleaseDynamicImageByTable()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    BanPickMainView 		= MainWindow_BanPickMainView
    BanPickTitle 			= MainWindow_BanPickMainView_BanPickTitle
    RewardBtn 				= MainWindow_BanPickMainView_RewardBtn
	FightRecordBtn 			= MainWindow_BanPickMainView_FightRecordBtn
	FightRecordRedPoint 	= MainWindow_BanPickMainView_FightRecordRedPoint
	RuleBtn 				= MainWindow_BanPickMainView_RuleBtn
	RankList    			= MainWindow_BanPickMainView_RankList
	NoRankInfo 				= MainWindow_BanPickMainView_NoRankInfo
	PlayerRankView 			= MainWindow_BanPickMainView_PlayerRankView
	PlayerInRankView        = MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView
	PlayerRankIcon 			= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerRankIcon
	PlayerRank 				= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerRank
	PlayerName 				= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerName
	PlayerGrade 			= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerGrade
	PlayerGradeScore 	 	= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerGradeScore
	PlayerRewardItemView 	= MainWindow_BanPickMainView_PlayerRankView_PlayerInRankView_PlayerRewardItemView
	PlayerNotInRankInfo 	= MainWindow_BanPickMainView_PlayerRankView_PlayerNotInRankInfo

	FightCardNum 			= MainWindow_BanPickMainView_FightCardNum
	FightBtnLabel 			= MainWindow_BanPickMainView_FightBtnLabel
	FightBtnCardNum 		= MainWindow_BanPickMainView_FightBtnCardNum
	RewardView 				= MainWindow_BanPickMainView_RewardView
	GradeRewardBtnOn 		= MainWindow_BanPickMainView_RewardView_RewardBtnView_GradeRewardBtnOn
	GradeRewardBtnLabel     = MainWindow_BanPickMainView_RewardView_RewardBtnView_GradeRewardBtnLabel
	RankRewardBtnOn         = MainWindow_BanPickMainView_RewardView_RewardBtnView_RankRewardBtnOn
	RankRewardBtnLabel 		= MainWindow_BanPickMainView_RewardView_RewardBtnView_RankRewardBtnLabel
	GradeRewardView 		= MainWindow_BanPickMainView_RewardView_GradeRewardView
	GradeLabel 				= MainWindow_BanPickMainView_RewardView_GradeRewardView_GradeLabel
	GradeRewardLabel 		= MainWindow_BanPickMainView_RewardView_GradeRewardView_GradeRewardLabel
	GradeRewardList 		= MainWindow_BanPickMainView_RewardView_GradeRewardView_GradeRewardList
	RankRewardView 			= MainWindow_BanPickMainView_RewardView_RankRewardView
	RankLabel 				= MainWindow_BanPickMainView_RewardView_RankRewardView_RankLabel
	RankRewardLabel 		= MainWindow_BanPickMainView_RewardView_RankRewardView_RankRewardLabel
	RankRewardList 			= MainWindow_BanPickMainView_RewardView_RankRewardView_RankRewardList
	FightRecordView 		= MainWindow_FightRecordView
	RecordList 				= MainWindow_FightRecordView_FightRecord_RecordList
	NoRecord 				= MainWindow_FightRecordView_FightRecord_NoRecord
	RuleView 				= MainWindow_RuleView
	RuleTitle 				= MainWindow_RuleView_RuleTitle
	RuleDetail 				= MainWindow_RuleView_RuleDetail

	BanPickView 			= MainWindow_BanPickView
	SearchEnemyView 		= MainWindow_BanPickView_SearchEnemyView
	SearchBackBtn 			= MainWindow_BanPickView_SearchEnemyView_SearchBackBtn
	SearchRuleBtn 			= MainWindow_BanPickView_SearchEnemyView_SearchRuleBtn
	SearchPlayerIconBg 		= MainWindow_BanPickView_SearchEnemyView_SearchPlayerIconBg
	SearchPlayerIcon 		= MainWindow_BanPickView_SearchEnemyView_SearchPlayerIcon
	SearchPlayerName 		= MainWindow_BanPickView_SearchEnemyView_SearchPlayerName
	SearchPlayerFrame 		= MainWindow_BanPickView_SearchEnemyView_SearchPlayerFrame
	SearchPlayerGradeInfo 	= MainWindow_BanPickView_SearchEnemyView_SearchPlayerGradeInfo
	SearchingView 			= MainWindow_BanPickView_SearchEnemyView_SearchingView
	SearchingIcon 			= MainWindow_BanPickView_SearchEnemyView_SearchingView_SearchingIcon
	SearchingLabel 			= MainWindow_BanPickView_SearchEnemyView_SearchingView_SearchingLabel
	SearchCancelBtn 		= MainWindow_BanPickView_SearchEnemyView_SearchingView_SearchCancelBtn
 	SearchAgainView 		= MainWindow_BanPickView_SearchEnemyView_SearchAgainView
	SearchAgainIcon 		= MainWindow_BanPickView_SearchEnemyView_SearchAgainView_SearchAgainIcon
	SearchAgainBtn 			= MainWindow_BanPickView_SearchEnemyView_SearchAgainView_SearchAgainBtn
	SearchEndView 			= MainWindow_BanPickView_SearchEnemyView_SearchEndView
	SearchEnemyInfoView 	= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView
	SearchEndLabel 			= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEndLabel
	SearchEndTimeInfo 		= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEndTimeInfo
	SearchEnemyIconBg 		= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView_SearchEnemyIconBg
	SearchEnemyIcon 		= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView_SearchEnemyIcon
	SearchEnemyFrame 		= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView_SearchEnemyFrame
	SearchEnemyName 		= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView_SearchEnemyName
	SearchEnemyGradeInfo 	= MainWindow_BanPickView_SearchEnemyView_SearchEndView_SearchEnemyInfoView_SearchEnemyGradeInfo
	SelectHeroView 			= MainWindow_BanPickView_SelectHeroView
	SelectEnemyName 		= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_SelectEnemyName
	SelectEnemyGradeNum 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_SelectEnemyGradeNum
	EnemyHeroMask 			= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHeroMask
	EnemyTuoGuanLabel 		= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyTuoGuanLabel
	EnemyHeroTable[1] 			= {}
	EnemyHeroTable[1].baseView 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero1
	EnemyHeroTable[1].heroBg 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero1_HeroBg
	EnemyHeroTable[1].heroIcon 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero1_HeroIcon
	EnemyHeroTable[1].heroFrame = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero1_HeroFrame
	EnemyHeroTable[1].element   = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero1_Element
	EnemyHeroTable[2] 			= {}
	EnemyHeroTable[2].baseView 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero2
	EnemyHeroTable[2].heroBg 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero2_HeroBg
	EnemyHeroTable[2].heroIcon 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero2_HeroIcon
	EnemyHeroTable[2].heroFrame = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero2_HeroFrame
	EnemyHeroTable[2].element   = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero2_Element
	EnemyHeroTable[3] 			= {}
	EnemyHeroTable[3].baseView 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero3
	EnemyHeroTable[3].heroBg 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero3_HeroBg
	EnemyHeroTable[3].heroIcon 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero3_HeroIcon
	EnemyHeroTable[3].heroFrame = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero3_HeroFrame
	EnemyHeroTable[3].element   = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero3_Element
	EnemyHeroTable[4] 			= {}
	EnemyHeroTable[4].baseView 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero4
	EnemyHeroTable[4].heroBg 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero4_HeroBg
	EnemyHeroTable[4].heroIcon 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero4_HeroIcon
	EnemyHeroTable[4].heroFrame = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero4_HeroFrame
	EnemyHeroTable[4].element   = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero4_Element
	EnemyHeroTable[5] 			= {}
	EnemyHeroTable[5].baseView 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero5
	EnemyHeroTable[5].heroBg 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero5_HeroBg
	EnemyHeroTable[5].heroIcon 	= MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero5_HeroIcon
	EnemyHeroTable[5].heroFrame = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero5_HeroFrame
	EnemyHeroTable[5].element   = MainWindow_BanPickView_SelectHeroView_EnemyHeroView_EnemyHero5_Element
	SelectPlayerName 			= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_SelectPlayerName
	SelectPlayerGradeNum 		= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_SelectPlayerGradeNum
	PlayerHeroMask 				= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHeroMask
	PlayerHeroTable[1] 			= {}
	PlayerHeroTable[1].baseView = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero1
	PlayerHeroTable[1].heroBg 	= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero1_HeroBg
	PlayerHeroTable[1].heroIcon = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero1_HeroIcon
	PlayerHeroTable[1].heroFrame = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero1_HeroFrame
	PlayerHeroTable[1].element  = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero1_Element
	PlayerHeroTable[2] 			= {}
	PlayerHeroTable[2].baseView = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero2
	PlayerHeroTable[2].heroBg 	= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero2_HeroBg
	PlayerHeroTable[2].heroIcon = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero2_HeroIcon
	PlayerHeroTable[2].heroFrame = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero2_HeroFrame
	PlayerHeroTable[2].element  = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero2_Element
	PlayerHeroTable[3] 			= {}
	PlayerHeroTable[3].baseView = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero3
	PlayerHeroTable[3].heroBg 	= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero3_HeroBg
	PlayerHeroTable[3].heroIcon = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero3_HeroIcon
	PlayerHeroTable[3].heroFrame = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero3_HeroFrame
	PlayerHeroTable[3].element  = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero3_Element
	PlayerHeroTable[4] 			= {}
	PlayerHeroTable[4].baseView = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero4
	PlayerHeroTable[4].heroBg 	= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero4_HeroBg
	PlayerHeroTable[4].heroIcon = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero4_HeroIcon
	PlayerHeroTable[4].heroFrame = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero4_HeroFrame
	PlayerHeroTable[4].element  = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero4_Element
	PlayerHeroTable[5] 			= {}
	PlayerHeroTable[5].baseView = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero5
	PlayerHeroTable[5].heroBg 	= MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero5_HeroBg
	PlayerHeroTable[5].heroIcon = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero5_HeroIcon
	PlayerHeroTable[5].heroFrame = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero5_HeroFrame
	PlayerHeroTable[5].element  = MainWindow_BanPickView_SelectHeroView_PlayerHeroView_PlayerHero5_Element

	DoOperateBtn 			= MainWindow_BanPickView_SelectHeroView_DoOperateBtn
	TuoGuanInfo 			= MainWindow_BanPickView_SelectHeroView_TuoGuanInfo
	SwordParticleView 		= MainWindow_BanPickView_SelectHeroView_SwordParticleView
	SwordParticle 			= MainWindow_BanPickView_SelectHeroView_SwordParticleView_SwordParticle
	SwordLabel 				= MainWindow_BanPickView_SelectHeroView_SwordParticleView_SwordLabel
	SwordWinLabel 			= MainWindow_BanPickView_SelectHeroView_SwordParticleView_SwordWinLabel
	SwordResultParticle 	= MainWindow_BanPickView_SelectHeroView_SwordParticleView_SwordResultParticle
	AllHerosView 			= MainWindow_BanPickView_SelectHeroView_AllHerosView
	CurrentSelectBg 		= MainWindow_BanPickView_SelectHeroView_AllHerosView_CurrentSelectBg
	CurrentSelectName 		= MainWindow_BanPickView_SelectHeroView_AllHerosView_CurrentSelectName
	CurrentSelectDownTime 	= MainWindow_BanPickView_SelectHeroView_AllHerosView_CurrentSelectDownTime
	AllHerosList 			= MainWindow_BanPickView_SelectHeroView_AllHerosView_AllHerosList
	SelectedHeroBtnView 	= MainWindow_BanPickView_SelectHeroView_AllHerosView_SelectedHeroBtnView
	HeroDetailBtn 			= MainWindow_BanPickView_SelectHeroView_AllHerosView_SelectedHeroBtnView_HeroDetailBtn
	SelectHeroEnterBtn 		= MainWindow_BanPickView_SelectHeroView_AllHerosView_SelectedHeroBtnView_SelectHeroEnterBtn
	NotOperateBtn 			= MainWindow_BanPickView_SelectHeroView_AllHerosView_NotOperateBtn
	TeamView 				= MainWindow_BanPickView_TeamView
	TeamTitle 		 		= MainWindow_BanPickView_TeamView_TeamTitle
	FightTimeDownLabel 		= MainWindow_BanPickView_TeamView_FightTimeDownLabel
	EnemyTeamName 			= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeamName
	EnemyTeamGradeInfo 		= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeamGradeInfo
	EnemyTeamTable[1]		   	= {}
	EnemyTeamTable[1].baseView 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1
	EnemyTeamTable[1].heroBg 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1_Bg
	EnemyTeamTable[1].heroIcon 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1_HeroIcon
	EnemyTeamTable[1].heroFrame = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1_HeroFrame
	EnemyTeamTable[1].element   = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1_Element
	EnemyTeamTable[1].btn       = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1_1
	EnemyTeamTable[1].stars     = AddStarIndicator(MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam1, 0, 5, 105, 105, 2)
	EnemyTeamTable[2]		   	= {}
	EnemyTeamTable[2].baseView 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2
	EnemyTeamTable[2].heroBg 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2_Bg
	EnemyTeamTable[2].heroIcon 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2_HeroIcon
	EnemyTeamTable[2].heroFrame = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2_HeroFrame
	EnemyTeamTable[2].element   = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2_Element
	EnemyTeamTable[2].btn       = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2_2		     
	EnemyTeamTable[2].stars     = AddStarIndicator(MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam2, 0, 5, 105, 105, 2)
	EnemyTeamTable[3]		   	= {}
	EnemyTeamTable[3].baseView 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3
	EnemyTeamTable[3].heroBg 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3_Bg
	EnemyTeamTable[3].heroIcon 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3_HeroIcon
	EnemyTeamTable[3].heroFrame = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3_HeroFrame
	EnemyTeamTable[3].element   = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3_Element
	EnemyTeamTable[3].btn       = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3_3		     
	EnemyTeamTable[3].stars     = AddStarIndicator(MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam3, 0, 5, 105, 105, 2)
	EnemyTeamTable[4]		   	= {}
	EnemyTeamTable[4].baseView 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4
	EnemyTeamTable[4].heroBg 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4_Bg
	EnemyTeamTable[4].heroIcon 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4_HeroIcon
	EnemyTeamTable[4].heroFrame = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4_HeroFrame
	EnemyTeamTable[4].element   = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4_Element
	EnemyTeamTable[4].btn       = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4_4		     
	EnemyTeamTable[4].stars     = AddStarIndicator(MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam4, 0, 5, 105, 105, 2)
	EnemyTeamTable[5]		   	= {}
	EnemyTeamTable[5].baseView 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5
	EnemyTeamTable[5].heroBg 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5_Bg
	EnemyTeamTable[5].heroIcon 	= MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5_HeroIcon
	EnemyTeamTable[5].heroFrame = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5_HeroFrame
	EnemyTeamTable[5].element   = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5_Element
	EnemyTeamTable[5].btn       = MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5_5		     
	EnemyTeamTable[5].stars     = AddStarIndicator(MainWindow_BanPickView_TeamView_EnemyTeamView_EnemyTeam5, 0, 5, 105, 105, 2)

	PlayerTeamName 				= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeamName
	PlayerTeamGradeInfo 		= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeamGradeInfo
	PlayerTeamTable[1] 			= {}
	PlayerTeamTable[1].baseView = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1
	PlayerTeamTable[1].heroBg 	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1_Bg
	PlayerTeamTable[1].heroIcon = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1_HeroIcon
	PlayerTeamTable[1].heroFrame = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1_HeroFrame
	PlayerTeamTable[1].element  = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1_Element
	PlayerTeamTable[1].btn  	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1_1
	PlayerTeamTable[1].stars    = AddStarIndicator(MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam1, 0, 5, 105, 105, 2)
	PlayerTeamTable[2] 			= {}
	PlayerTeamTable[2].baseView = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2
	PlayerTeamTable[2].heroBg 	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2_Bg
	PlayerTeamTable[2].heroIcon = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2_HeroIcon
	PlayerTeamTable[2].heroFrame = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2_HeroFrame
	PlayerTeamTable[2].element  = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2_Element
	PlayerTeamTable[2].btn  	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2_2
	PlayerTeamTable[2].stars    = AddStarIndicator(MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam2, 0, 5, 105, 105, 2)
	PlayerTeamTable[3] 			= {}
	PlayerTeamTable[3].baseView = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3
	PlayerTeamTable[3].heroBg 	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3_Bg
	PlayerTeamTable[3].heroIcon = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3_HeroIcon
	PlayerTeamTable[3].heroFrame = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3_HeroFrame
	PlayerTeamTable[3].element  = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3_Element
	PlayerTeamTable[3].btn  	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3_3
	PlayerTeamTable[3].stars    = AddStarIndicator(MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam3, 0, 5, 105, 105, 2)
	PlayerTeamTable[4] 			= {}
	PlayerTeamTable[4].baseView = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4
	PlayerTeamTable[4].heroBg 	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4_Bg
	PlayerTeamTable[4].heroIcon = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4_HeroIcon
	PlayerTeamTable[4].heroFrame = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4_HeroFrame
	PlayerTeamTable[4].element  = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4_Element
	PlayerTeamTable[4].btn  	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4_4
	PlayerTeamTable[4].stars    = AddStarIndicator(MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam4, 0, 5, 105, 105, 2)
	PlayerTeamTable[5] 			= {}
	PlayerTeamTable[5].baseView = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5
	PlayerTeamTable[5].heroBg 	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5_Bg
	PlayerTeamTable[5].heroIcon = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5_HeroIcon
	PlayerTeamTable[5].heroFrame = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5_HeroFrame
	PlayerTeamTable[5].element  = MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5_Element
	PlayerTeamTable[5].btn  	= MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5_5
	PlayerTeamTable[5].stars    = AddStarIndicator(MainWindow_BanPickView_TeamView_PlayerTeamView_PlayerTeam5, 0, 5, 105, 105, 2)

	for i, v in ipairs(CELL_BG_TABLE) do
		AddDynamicImage(v)
	end 

	thisGroup:addListener("WebSocketClient")
    thisGroup:addListener("NetWork")
    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_BACK_TO_BAN_PICK, EVENT_BACK_TO_BAN_PICK)
    thisGroup:addListenerMsgRange(EVENT_UWS_CONNECT_SUCCESS, EVENT_UWS_CONNECT_SUCCESS)
	thisGroup:addListenerMsgRange(EVENT_UWS_CONNECT_FAILED, EVENT_UWS_CONNECT_FAILED)
	thisGroup:addListenerMsgRange(EVENT_UWS_PACKAGE_CALLBACK, EVENT_UWS_PACKAGE_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_UWS_HEARTBEAT_CALLBACK, EVENT_UWS_HEARTBEAT_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_UWS_DISCONNECT_CALLBACK, EVENT_UWS_DISCONNECT_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_UWS_DATA_PARSER_ERROR, EVENT_UWS_DATA_PARSER_ERROR)
	thisGroup:addListenerMsgRange(EVENT_NEED_SEND_NETHEART_DATA, EVENT_NEED_SEND_NETHEART_DATA)

    UserName = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
    UserUid  = tostring(GetPlayerUID())

    BanPickStartBattleTime = GetGlobalSettingsValueByKey("banpickStartTime")
	BanPickEndBattleTime   = GetGlobalSettingsValueByKey("banpickEndTime")

	local bpTicketID = GetDataFromDataCenterByKey("UserArchive&&banpick_ticket")
	if bpTicketID ~= nil then
		FIGHT_ITEM_ID = bpTicketID
		if FIGHT_ITEM_ID > 0 then
			BanpickBuyCostCoin = GetGlobalSettingsValueByKey("banpickBuyCostCoin")
		end
	end
end

function InitXmlMultiLang()
	BanPickTitle:setText(BanPickConfigData.name)
	RewardBtn:setText(GetMultiLang("ml_BanPickWindow&&rewardLabel"))
	FightRecordBtn:setText(GetMultiLang("ml_BanPickWindow&&fightHistory"))
	RuleBtn:setText(GetMultiLang("ml_BanPickWindow&&ruleTitle"))
	NoRankInfo:setText(GetMultiLang("ml_BanPickWindow&&notHaveRankLabel"))
	FightBtnLabel:setText(GetMultiLang("ml_BanPickWindow&&startFight"))
	GradeRewardBtnLabel:setText(GetMultiLang("ml_BanPickWindow&&gradeBtnTitle"))
	RankRewardBtnLabel:setText(GetMultiLang("ml_BanPickWindow&&rankBtnTitle"))
	GradeLabel:setText(GetMultiLang("ml_BanPickWindow&&gradeLabel"))
	GradeRewardLabel:setText(GetMultiLang("ml_BanPickWindow&&rewardLabel"))
	RankLabel:setText(GetMultiLang("ml_BanPickWindow&&rankLabel"))
	RankRewardLabel:setText(GetMultiLang("ml_BanPickWindow&&rewardLabel"))
	NoRecord:setText(GetMultiLang("ml_BanPickWindow&&notHaveRecord"))
	RuleTitle:setText(GetMultiLang("ml_BanPickWindow&&ruleTitle"))
	SearchCancelBtn:setText(GetMultiLang("ml_BanPickWindow&&searchCancel"))
	SearchAgainBtn:setText(GetMultiLang("ml_BanPickWindow&&searchEnemy"))
	SearchEndLabel:setText(GetMultiLang("ml_BanPickWindow&&searchEndLabel"))
	EnemyTuoGuanLabel:setText(GetMultiLang("ml_BanPickWindow&&tuoGuanInfo"))
	FightBtnCardNum:setText(GetMultiLang2("ml_BanPickWindow&&fightItemNumLabel", 1, 1))
	SearchRuleBtn:setText(GetMultiLang("ml_BanPickWindow&&ruleTitle"))
	SwordLabel:setText(GetMultiLang("ml_BanPickWindow&&swordPkLabel"))
	HeroDetailBtn:setText(GetMultiLang("ml_BanPickWindow&&detailBtnLabel"))
	SelectHeroEnterBtn:setText(GetMultiLang("ml_BanPickWindow&&enterLabel"))
	local timeStr = DealBanPickTime(BanPickConfigData.startTime).."~"..DealBanPickTime(BanPickConfigData.endTime)
	TeamTitle:setText(GetMultiLang2("ml_BanPickWindow&&fightInfo", 2, BanPickConfigData.name, timeStr))
	SelectPlayerName:setText(UserName)
	TuoGuanInfo:setText(GetMultiLang("ml_BanPickWindow&&tuoGuanInfo"))
	RuleDetail:rtClear()
	RuleDetail:rtAppendText(GetMultiLang2("ml_BanPickWindow&&BanPickRuleInfo", 1, timeStr), "Default-22", 22, FONT_COLOR_TOOTH_WHITE)
end

--**********************************************************
function ConfigBanPickData()
	BanPickConfigData = GetDataFromDataCenterByKey("UserArchive&&ban_pick_config")
	XCLOG("ConfigBanPickData: "..tostring(json4lua_encode(BanPickConfigData)))

	BanPickHost = GetDataFromDataCenterByKey("UserArchive&&ban_pick_host")
	BanPickPort = GetDataFromDataCenterByKey("UserArchive&&ban_pick_port")
	XCLOG("BanPickHost is: "..tostring(BanPickHost).." BanPickPort: "..tostring(BanPickPort))

	--段位数据
	local gradeData = GetDataFromDataCenterByKey("ban_pick_level")
	local nextData = nil
	local index = 1
	for k, v in pairs(gradeData) do 
		nextData = gradeData[tostring(tonumber(k)+1)]
		v.maxPoint = 0
		if nextData ~= nil then
			v.maxPoint = nextData.point - 1
		end
		BanPickGradeData[index] = v
		index = index + 1
	end
	table.sort( BanPickGradeData, function(a, b) return a.id > b.id end)
	XCLOG("DealGradeData "..tostring(json4lua_encode(BanPickGradeData)))

	--排行奖励
	table.sort(BanPickConfigData.rankRewards, function(a, b) return tonumber(a[INDEX_RANK]) < tonumber(b[INDEX_RANK]) end)
	for i, v in ipairs(BanPickConfigData.rankRewards) do
		v[INDEX_RANK_DELTA] = 0 		
		if i ~= 1 then
			local lastRank = tonumber(BanPickConfigData.rankRewards[i-1][INDEX_RANK])
			if tonumber(v[INDEX_RANK]) - lastRank > 1 then
				v[INDEX_RANK_DELTA] = lastRank + 1
			end
		end
	end
	XCLOG("RankRewardData: "..tostring(json4lua_encode(BanPickConfigData.rankRewards)))
end

function UpdateRecordData()
	local recordData = GetDataFromDataCenterByKey("UserArchive&&user_msg")
	XCLOG("UserMag recordData: "..tostring(json4lua_encode(recordData)))
	if recordData == nil then
		return
	end
	local recordCount = 1
	for k, v in pairs(recordData) do
		if v.type == BATTLE_RECORD_TYPE_DEF or v.type == BATTLE_RECORD_TYPE_ATT then
			BattleRecordData[recordCount] = v
			recordCount = recordCount + 1
		end
	end
	if recordCount > 1 then
		table.sort( BattleRecordData, function(a, b) return a.id > b.id end)
	end
	XCLOG("BattleRecordData "..tostring(json4lua_encode(BattleRecordData)))
end

function GetRankData()
	MainWindow:setEnable(false)
	local dataTable = {}
	dataTable[1] = "Battle.getBanPickRank"
	dataTable[2] = { BanPickConfigData.id, HaveCardDataState }
	local dataTableJsonStr = json4lua_encode( dataTable )
	XCLOG("GetRankData: "..tostring(dataTableJsonStr))
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnGetRankDataCallback", 1)
end

function OnGetRankDataCallback(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetRankDataCallback: "..tostring(dataJson))
        AllRankData = json4lua_decode(dataJson)
        if HaveCardDataState == 1 then -- 1 未获取所有卡牌数据
        	AllCardBaseData = AllRankData.cards
        end
        if AllRankData.myInfo.data.start ~= nil and AllRankData.myInfo.data.start ~= 0 then
        	IsWinSteak = true
        else
        	IsWinSteak = false
        end
        HaveCardDataState = 0 -- 0 已获取所有卡牌数据
        ShowRankView()
        RefreshPlayerRankInfo()
        if IsWinSteak == true and IsPlayRecord == false and IsOpenBanPickBattle() == true then
        	XCLOG("ShowSearchAgainView")
        	IsPlayRecord = nil
    		ShowSearchAgainView()
    	end
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


--**********************************************************
--奖励
function OnRewardBtnPressed(btn)
	RewardView:setHide(false)
	XCLOG("OnRewardBtnPressed")
end

--奖励面板返回
function OnRewardBackBtnPressed(btn)
	RewardView:setHide(true)
end

--排行榜
function ShowRankView() 
	BanPickMainView:setHide(false)
	BanPickView:setHide(true)
	local itemWidth = 524 
	local itemHeight = 100
	local itemPosX = 18
	local itemPosY = 3
	local itemGapY = 15
	local rankDataCount = 0
	if AllRankData.ranks ~= nil then
		rankDataCount = #AllRankData.ranks
		if rankDataCount > RANK_SHOW_NUM then
			rankDataCount = RANK_SHOW_NUM
		end
	end
	if rankDataCount == 0 then
		--显示暂无排行
		NoRankInfo:setHide(false)
	else
		NoRankInfo:setHide(true)
	end
	for i = 1, rankDataCount do
		if RankItemsTable[i] == nil then
			RankItemsTable[i] = CreateOneRankItem(RankList, i, itemPosX, itemPosY, itemWidth, itemHeight)
		end
		RefreshRankItem(RankItemsTable[i], i, itemPosY)
		itemPosY = itemPosY + itemHeight + itemGapY
	end
	for i = rankDataCount + 1, #RankItemsTable do
		RankItemsTable[i].baseView:setHide(true)
	end
	RankList:setSize(RankList:getWidth(), RankList:getHeight())
end

function RefreshRankItem(itemViewTable, index, offsetY)
	local data = AllRankData.ranks[index]
	XCLOG("RefreshRankItem: "..tostring(json4lua_encode(data)))
	itemViewTable.baseView:setHide(false)
	itemViewTable.baseView:setY(offsetY)
	local gradeData = GetGradeDataByGradePoint(tonumber(data.point))
	XCLOG("RefreshRankItem gradeData:"..tostring(json4lua_encode(gradeData)))
	itemViewTable.bg:setImage(IMAGE_PATH..gradeData.bg)
	local iconImage = IMAGE_PATH..gradeData.image
	thisGroup:RetainDynamicImage(iconImage)
	itemViewTable.rankIcon:setImage(iconImage)
	itemViewTable.rankLabel:setText(GetMultiLang2("ml_BanPickWindow&&rankInfo", 2, data.rank, data.zone))
	itemViewTable.name:setText(data.name)
	itemViewTable.grade:setText(gradeData.name)
	itemViewTable.gradeNum:setText(GetMultiLang2("ml_BanPickWindow&&gradeScoreLabel", 1, data.point))
	local strWidth = getStringWidth("Default-20", 20, gradeData.name)
	itemViewTable.gradeNum:setX(itemViewTable.grade:getX() + strWidth + 10)
	local rewardData = GetRankRewardDataByRank(tonumber(data.rank))
	for i, v in ipairs(itemViewTable.rewardItems) do
		RefreshBaseItem(v, rewardData[i][ITEM_INDEX_ID], rewardData[i][ITEM_INDEX_NUM])
	end
end

function CreateOneRankItem(parentView, index, offsetX, offsetY, width, height)
	local itemViewTable = {}
	local baseView 			= AddView(parentView, "baseView", offsetX, offsetY, width, height, false, true)
	itemViewTable.baseView  = baseView
	itemViewTable.bg 		= AddImageView(baseView, "bg", 0, 0, width, height, false, false, false, "")
	itemViewTable.rankIcon 	= AddImageView(baseView, "rankIcon", 5, 10, 81, 81, false, false, false, "")
	itemViewTable.rankLabel = AddLabelView(baseView, "rankLabel", 90, 15, 120, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	itemViewTable.name 		= AddLabelView(baseView, "name", 90, 40, 120, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	itemViewTable.grade 	= AddLabelView(baseView, "grade", 90, 65, 120, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	itemViewTable.gradeNum 	= AddLabelView(baseView, "gradeNum", 90, 65, 120, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	local rewardView = AddView(baseView, "rewardView", 280, 15, 234, 70, false, false)
	local rewardItemWidth 	= 70
	local rewardItemHeight 	= 70
	local rewardItemPosX  	= 2
	local rewardItemPosY 	= 0
	local rewardItemGapX 	= 10
	itemViewTable.rewardItems = {}
	for i=1, REWARD_ITEM_NUM do
		itemViewTable.rewardItems[i] = CreateOneBaseItem(rewardView, i, rewardItemPosX, rewardItemPosY, rewardItemWidth, rewardItemHeight)
		rewardItemPosX = rewardItemPosX + rewardItemWidth + rewardItemGapX
	end
	return itemViewTable
end

function RefreshPlayerRankInfo()
	if AllRankData.myInfo.rank == nil or AllRankData.myInfo.rank == 0 or AllRankData.myInfo.rank > RANK_SHOW_NUM then
		PlayerRank:setText(GetMultiLang("ml_BanPickWindow&&notInRank"))
		PlayerRewardItemView:setHide(true)
	else
		PlayerRank:setText(GetMultiLang2("ml_BanPickWindow&&rankInfo", 2, AllRankData.myInfo.rank, AllRankData.myInfo.zone))
		PlayerRewardItemView:setHide(false)
		local rewardData = GetRankRewardDataByRank(tonumber(AllRankData.myInfo.rank))
		-- PlayerRankRewardItem
		local rewardDataCount = #rewardData
		if rewardDataCount > REWARD_ITEM_NUM then
			rewardDataCount = REWARD_ITEM_NUM
		end
		local itemWidth  = 70
		local itemHeight = 70
		local offsetX 	 = 5
		local offsetY    = 0
		local itemGapX   = 10
		for i=1, rewardDataCount do
			if PlayerRankRewardItem[i] == nil then
				PlayerRankRewardItem[i] = CreateOneBaseItem(PlayerRewardItemView, i, offsetX, offsetY, itemWidth, itemHeight)
			end
			RefreshBaseItem(PlayerRankRewardItem[i], rewardData[i][ITEM_INDEX_ID], rewardData[i][ITEM_INDEX_NUM])
			offsetX = offsetX + itemWidth + itemGapX
		end
		for i = rewardDataCount + 1, #PlayerRankRewardItem do
			PlayerRankRewardItem[i].baseView:setHide(true)
		end
	end
	local gradeData = GetGradeDataByGradePoint(tonumber(AllRankData.myInfo.point))
	XCLOG("gradeData is: "..tostring(json4lua_encode(gradeData)))
	AddDynamicImage(IMAGE_PATH..gradeData.image)
	PlayerRankIcon:setImage(IMAGE_PATH..gradeData.image)
	PlayerName:setText(UserName)
	PlayerGrade:setText(gradeData.name)
	PlayerGradeScore:setText(GetMultiLang2("ml_BanPickWindow&&gradeScoreLabel", 1, AllRankData.myInfo.point))
	local strWidth = getStringWidth("Default-20", 20, gradeData.name)
	PlayerGradeScore:setX(PlayerGrade:getX() + strWidth + 10)
end

--通过段位分获取段位数据
function GetGradeDataByGradePoint(point)
	if point == 0 then
		point = 1
	end
	if BanPickGradeData[1].point <= point then
		return BanPickGradeData[1]
	end 
	for i, v in ipairs(BanPickGradeData) do
		if v.point <= point and point <= v.maxPoint then
			return v
		end
	end
end

--通过排名获取奖励物品
function GetRankRewardDataByRank(rankNum)
	for i, v in ipairs(BanPickConfigData.rankRewards) do
		if rankNum <= tonumber(v[INDEX_RANK]) and rankNum >= v[INDEX_RANK_DELTA] then
			return v[INDEX_REWARD]
		end
	end
end

--***********************************************
--段位奖励
function OnGradeRewardBtnPressed(btn)
	GradeRewardBtnOn:setHide(false)
	RankRewardBtnOn:setHide(true)
	GradeRewardView:setHide(false)
	RankRewardView:setHide(true)
end

--段位奖励
function InitGradeRewardView()
	local dataCount = #BanPickGradeData
	local itemWidth = 524
	local itemHeight = 100
	local offsetX 	= 18
	local offsetY 	= 3
	local itemGapY 	= 10
	for i=1, dataCount do
		CreateOneRewardItem(GradeRewardList, i, BanPickGradeData[i], offsetX, offsetY, itemWidth, itemHeight, false)
		offsetY = offsetY + itemHeight + itemGapY
	end
	GradeRewardList:setSize(GradeRewardList:getWidth(), GradeRewardList:getHeight())
	XCLOG("InitGradeRewardView  end 1 ")
end

function GetRewardDataByGrade(gradeNum)
	for i, v in pairs(BanPickConfigData.levelRewards) do
		if tonumber(v[INDEX_GRADE_ID]) == gradeNum then  
			return v[INDEX_REWARD]
		end
	end
end

--***************************************************
--排名奖励
function OnRankRewardBtnPressed(btn)
	GradeRewardBtnOn:setHide(true)
	RankRewardBtnOn:setHide(false)
	GradeRewardView:setHide(true)
	RankRewardView:setHide(false)
end

--排行奖励
function InitRankRewardView()
	XCLOG("InitRankRewardView start")
	XCLOG("BanPickConfigData.rankRewards "..tostring(json4lua_encode(BanPickConfigData.rankRewards)))
	local itemWidth = 524
	local itemHeight = 100
	local offsetX 	= 18
	local offsetY 	= 3
	local itemGapY 	= 10
	for i, v in ipairs(BanPickConfigData.rankRewards) do
		CreateOneRewardItem(RankRewardList, i, v, offsetX, offsetY, itemWidth, itemHeight, true)
		offsetY = offsetY + itemHeight + itemGapY
	end
	RankRewardList:setSize(RankRewardList:getWidth(), RankRewardList:getHeight())
	XCLOG("InitRankRewardView end")
end

function CreateOneRewardItem(parentView, index, data, offsetX, offsetY, width, height, isRankReward)
	local cellBg = nil
	local labelStr = ""
	local rewardData = nil
	if isRankReward == true then
		XCLOG("CreateOneRewardItem "..tostring(json4lua_encode(data)))
		if data[INDEX_RANK_DELTA] == 0 then  --RANK_INDEX_DELTA 上个排名
			labelStr = GetMultiLang2("ml_BanPickWindow&&rankNumLabel1", 1, data[INDEX_RANK])  --当前排名
		else
			labelStr = GetMultiLang2("ml_BanPickWindow&&rankNumLabel2", 2, data[INDEX_RANK_DELTA], data[INDEX_RANK])  --INDEX_RANK_DELTA 上个排名 
		end
		rewardData = data[INDEX_REWARD] -- 排名奖励
		XCLOG("rewardData: "..tostring(json4lua_encode(rewardData)))
		cellBg = CELL_BG_TABLE[index]
		if cellBg == nil then
			cellBg = CELL_BG_TABLE[CELL_BG_COUNT]
		end
	else --段位奖励
		XCLOG("CreateOneRewardItem "..tostring(json4lua_encode(data)))
		rewardData = GetRewardDataByGrade(data.id)
		cellBg = IMAGE_PATH..data.bg
		if data.maxPoint ~= 0 then
			labelStr = GetMultiLang2("ml_BanPickWindow&&gradeNumLabel", 3, data.name, data.point, data.maxPoint)
		else
			labelStr = GetMultiLang2("ml_BanPickWindow&&gradeNumLabel2", 2, data.name, data.point)
		end
	end
	local baseView = AddView(parentView, "baseView", offsetX, offsetY, width, height, false, false)
	AddImageView(baseView, "bg", 0, 0, width, height, false, false, false, cellBg)
	AddLabelView(baseView, "grade", 20, 40, 120, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, labelStr)
	--奖励物品
	local rewardView = AddView(baseView, "rewardView", 270, 15, 234, 70, false, false)
	local rewardItemWidth 	= 70
	local rewardItemHeight 	= 70
	local rewardItemPosX  	= 2
	local rewardItemPosY 	= 0
	local rewardItemGapX 	= 10
	local rewardCount = #rewardData
	if rewardCount > REWARD_ITEM_NUM then
		rewardCount = REWARD_ITEM_NUM
	end
	local rewardItems = {}
	for i=1, rewardCount do
		rewardItems[i] = CreateOneBaseItem(rewardView, i, rewardItemPosX, rewardItemPosY, rewardItemWidth, rewardItemHeight)
		RefreshBaseItem(rewardItems[i], rewardData[i][ITEM_INDEX_ID], rewardData[i][ITEM_INDEX_NUM]) -- ITEM_INDEX_ID itemId  ITEM_INDEX_NUM itemNum
		rewardItemPosX = rewardItemPosX + rewardItemWidth + rewardItemGapX
	end
end

--创建物品item
function CreateOneBaseItem(parentView, index, offsetX, offsetY, width, height)
	local itemViewTable = {}
	local baseView 			= AddView(parentView, "baseView", offsetX, offsetY, width, height, false, false)
	itemViewTable.baseView  = baseView
	AddImageView(baseView, "itembg", 0, 0, width, height, false, false, false, "png/ui/frames/item_bg.png")
	itemViewTable.icon 		= AddImageView(baseView, "icon", 0, 0, width, height, false, false, false, "")
	itemViewTable.numLabel 	= AddLabelView(baseView, "numLabel", 0, 50, 70, 20, AlignRight, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	itemViewTable.btn 		= AddButtonView(baseView, "btn", 0, 0, width, height, "OnItemClicked", nil, nil, nil, false, "", nil, nil, 1)
	itemViewTable.btn:setDefaultClick(false)
	return itemViewTable
end

--刷新物品item
function RefreshBaseItem(itemViewTable, itemId, itemNum)
	itemViewTable.baseView:setHide(false)
	local itemData = GetItemBaseInfoById( itemId )
	local iconImage = GetItemImageByID( itemId )
    AddDynamicImage(iconImage)
    itemViewTable.icon:setImage(iconImage)
    if itemNum ~= nil then
    	itemViewTable.numLabel:setText(itemNum)  
    end
    itemViewTable.btn:setTag(itemId)
end 
--*********************************************************************************


--主界面返回
function OnGoBackBtnPressed( btn )
	ShowWindowByName("SelectArenaBattleWindow", true)
	TcpDisConnect()
end

function RefreshFightCardNum()
	local fightItemCount = GetHaveItemCount(FIGHT_ITEM_ID)
	XCLOG("RefreshFightCardNum: "..tostring(fightItemCount))
	if fightItemCount == nil then
		fightItemCount = 0
	end
	FightCardNum:setText(GetMultiLang2("ml_BanPickWindow&&fightItemNumLabel", 1, fightItemCount))
end

--增加残杀令牌按钮
function OnAddFightCardBtnPressed(btn)
	local currentBuyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&banpickBuyLimitCount")
	local limitCount = GetGlobalSettingsValueByKey("banpickBuyLimitCount")  --残杀令数量限制
	if currentBuyCount >= limitCount then
		ShowFloatMessage(GetMultiLang("ml_BanPickWindow&&fightItemLimitInfo"), 2)
		return
	end
	ShowMessage(MainWindow, "message", nil, GetMultiLang2("ml_BanPickWindow&&buyMessageInfo", 2, BanpickBuyCostCoin, 1), nil, nil, OnEnterBuyBtnClicked, nil, true, nil)
end

--购买残杀令
function OnEnterBuyBtnClicked()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Battle.buyBanPickItem"
    requestData[2] = { 1 }
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG("OnEnterBuyBtnClicked.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnEnterBuyBtnClickedCallBack", 1)
end

function OnEnterBuyBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
    	local dataJson = is:readUTF8()
        local callBackData = DataCenterJsonDecode(dataJson)
        XCLOG("OnEnterBuyBtnClickedCallBack: "..tostring(dataJson))
        local currentBuyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&banpickBuyLimitCount")
    	DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&banpickBuyLimitCount", json4lua_encode(currentBuyCount+1))
    	RefreshFightCardNum()
    else	
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--通过uid 在排行榜中查询对应的段位分
function GetGradePointByUid(uid)
	for i, v in ipairs(AllRankData.ranks) do
		if v.uid == uid then
			return v.point
		end
	end
end

--********************************************************************************
--心跳定时器
function CheckNetHeartTimer()
	XCLOG("CheckNetHeartTimer")
	if NetHeartTimer == nil then
		NetHeartTime = 0
		SendNetData(nil, true)
		NetHeartTimer = RegistTimerEvent(1, UpdateNetHeartTimer, nil)
		EnableTimer(NetHeartTimer)
	end
end

function UpdateNetHeartTimer()
	NetHeartTime = NetHeartTime + 1
	-- XCLOG("UpdateNetHeartTimer: "..tostring(NetHeartTime))
	if NetHeartTime == NET_HEART_TIME then
		SendNetData(nil, true)
	elseif NetHeartTime >= NET_HEART_TIMEOUT then
		XCLOG("heart disconnect")
		RemoveNetHeartTimer()
		ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)

	end
end

function RemoveNetHeartTimer()
	XCLOG("RemoveNetHeartTimer")
	if NetHeartTimer ~= nil then
		DisableTimer(NetHeartTimer)
		NetHeartTimer = nil
	end
end

--********************************************************
function onEvent(msgid, is)
	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_BACK_TO_BAN_PICK then
    	IsShowHeroDetail = is:readBool()
    	local heartTime = is:readInt()
    	XCLOG("back banpicktime0: "..tostring(heartTime))
    	if heartTime > NET_HEART_TIME then
    		heartTime = NET_HEART_TIME - 1
    	end
    	NetHeartTime = heartTime

   	elseif msgid == EVENT_UWS_CONNECT_SUCCESS then  --连接成功
   		XCLOG("BanPickWindow EVENT_UWS_CONNECT_SUCCESS")
   		ConnectErrorNum = 0
   		local data = {}
   		data["act"] = NETWORK_CONNECT_CODE
   		data["uid"] = GetPlayerUID()
   		data["zone"] = GetZoneId()
   		data["token"] = NetworkToken
		SendNetData(data, false)
   	elseif msgid == EVENT_UWS_CONNECT_FAILED then  --连接失败
   		XCLOG("BanPickWindow EVENT_UWS_CONNECT_FAILED")
   		IsConnect = false
   		if ConnectErrorNum == 3 then  --3 连接错误最大次数
   			ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
   		else
   			TcpConnect()
   		end

   	elseif msgid == EVENT_UWS_PACKAGE_CALLBACK then  --收到消息
   		XCLOG("BanPickWindow EVENT_UWS_PACKAGE_CALLBACK")
   		local dataJson = is:readUTF8()
   		XCLOG("EVENT_UWS_PACKAGE_CALLBACK dataJson: "..tostring(dataJson))
		local data = json4lua_decode(dataJson)
		ReceiveNetData(data)
   	elseif msgid == EVENT_UWS_HEARTBEAT_CALLBACK then  --心跳
   		XCLOG("BanPickWindow EVENT_UWS_HEARTBEAT_CALLBACK")
   		NetHeartTime = 0
   	elseif msgid == EVENT_UWS_DISCONNECT_CALLBACK then
   		XCLOG("EVENT_UWS_DISCONNECT_CALLBACK")
   		if IsConnect == true and IsActiveDisconnect == false then
   			XCLOG("dis connection by server!!!")
   			ResetBanPickData()
   			ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
   		end
   	elseif msgid == EVENT_UWS_DATA_PARSER_ERROR then
   		ResetBanPickData()
   		ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
   	elseif msgid == EVENT_NEED_SEND_NETHEART_DATA then -- 进入查看详情面板发送心跳事件
   		XCLOG("EVENT_NEED_SEND_NETHEART_DATA")
		SendNetData(nil, true)
    end
end

-- 长连接
function TcpConnect()
	XCLOG("OK in TcpConnect...")
	if IsConnect then
		XCLOG("OK in TcpConnect...A")
		IsActiveDisconnect = true
		tcpDisconnector()
		ResetBanPickData()
	end
	if IsConnect == false then
		XCLOG("OK in TcpConnect...B")
		MainWindow:setEnable(false)
		IsActiveDisconnect = false
		ConnectErrorNum = ConnectErrorNum + 1
		tcpConnect(NETWORK_HEAD..BanPickHost..":"..BanPickPort)
	end
end

--断开连接
function TcpDisConnect()
	XCLOG("TcpDisConnect")
	if IsConnect then
		IsActiveDisconnect = true
		tcpDisconnector()
	end
	ResetBanPickData()
end

function SendNetData(data, isHeart)
	XCLOG("SendNetData: "..tostring(json4lua_encode(data)).." isheart: "..tostring(isHeart))
	sendDataStream(json4lua_encode(data), isHeart)
end

--接收到推送的数据
function ReceiveNetData(receiveData)
	XCLOG("receiveData act: "..tostring(receiveData.act))
	XCLOG("receiveData: "..tostring(json4lua_encode(receiveData)))
	if receiveData.act == NETWORK_MATCH_RESULT_CODE then --匹配结果
		CurrentConnectState = NETWORK_STATE_MATCH_SUCCESS
		-- RoomId = receiveData.roomId
		local data = {}
   		data["act"] = NETWORK_JOIN_ROOM_CODE
		SendNetData(data, false)
	elseif receiveData.act == NETWORK_OPERATE_RESOULT_CODE then --回合结果
		LastOperateType = CurrentBanPickData.operateType
		LaseOperateUid = CurrentBanPickData.uid
		if LastOperateType == nil then
			LastOperateType = receiveData.data.operateType
			LaseOperateUid = receiveData.data.uid
		end
		CurrentBanPickData = receiveData.data
		if IsFirstRound == false then
			RefreshSelectHeroView()
		else
			AllCanUseCards = CurrentBanPickData.cards
			PlayersData = CurrentBanPickData.players
			IsMatchSuccess = true
			GetEnemyInfo()
			if CurrentBanPickData.reconnect == nil then 
				ShowSearchEndView()
			elseif CurrentBanPickData.reconnect == 1 then
				CheckNetHeartTimer()
				IsReconnect = true
				MainWindow:setEnable(true)
				ShowSelectHeroView()
			end
			IsFirstRound = false
		end
	elseif receiveData.act == NETWORK_BATTLE_CODE then
		XCLOG("NETWORK_BATTLE_CODE")
		IsStartBattle = true
		BattleKey = receiveData.key
		ShowTeamView()
	elseif receiveData.act == NETWORK_STATE_CHANGE then
		MatchStatusChange(receiveData.status)
	elseif receiveData.act == NETWORK_ERROR_CODE then
		ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
	end
end

--匹配状态改变
function MatchStatusChange(status)
	XCLOG("MatchStatusChange: "..tostring(status).." CurrentConnectState: "..tostring(CurrentConnectState))
	if status == NETWORK_STATE_VERIFY_ERROR then  --验证失败
		ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
		CurrentConnectState = NETWORK_STATE_VERIFY_ERROR
	elseif status == NETWORK_STATE_VERIFY_PASS then --验证通过 开始匹配
		IsConnect = true
		if CurrentConnectState == NETWORK_STATE_MATCHING then
			CurrentConnectState = NETWORK_STATE_VERIFY_PASS
			return
		end
		CurrentConnectState = NETWORK_STATE_VERIFY_PASS
		if IsSearchTimeOut == false and IsStartBattle == false then
			local data = {}
   			data["act"] = NETWORK_MATCH_CODE
			SendNetData(data, false)
			CheckNetHeartTimer()
		end
	elseif status == NETWORK_STATE_MATCHING then  -- 匹配中
		CurrentConnectState = NETWORK_STATE_MATCHING
		ShowSearchEnemyView() 
		
	elseif status == NETWORK_STATE_MATCH_SUCCESS then  -- 匹配成功
		CurrentConnectState = NETWORK_STATE_MATCH_SUCCESS
	elseif status == NETWORK_STATE_IN_ROOM then  -- 在房间中
		CurrentConnectState = NETWORK_STATE_IN_ROOM
	end
end

function IsOpenBanPickBattle()
	XCLOG("IsOpenBanPickBattle 0")
	if BanPickStartBattleTime == 0 and BanPickEndBattleTime == 0 then
		return true
	end
	XCLOG("IsOpenBanPickBattle 1")
	local year, mon, day, hour, min, sec = DataCenterGetBrokenDownServerTime()
	if BanPickStartBattleTime <= hour and hour < BanPickEndBattleTime then
		return true
	end
	XCLOG("IsOpenBanPickBattle 2")
	return false
end

--开始战斗
function OnFightBtnPressed(btn)
	XCLOG("OnFightBtnPressed")
	-- if IsOpenBanPickBattle() == false then
	-- 	ShowFloatMessage(GetMultiLang("ml_BanPickWindow&&banpickNotOpen", 2))
	-- 	return
	-- end
	--要判断是否连胜
	if IsWinSteak == false then
		local fightItemCount = GetHaveItemCount(FIGHT_ITEM_ID)
		XCLOG("fightItemCount "..tostring(fightItemCount))
		if fightItemCount == nil then
			fightItemCount = 0
		end
		if fightItemCount <= 0 then
			OnAddFightCardBtnPressed()
			return
		end
	end
	IsSearchTimeOut = false
	MainWindow:setEnable(false)
	local dataTable = {}
	dataTable[1] = "Battle.startBanPickBattle"
	local dataTableJsonStr = json4lua_encode( dataTable )
	XCLOG("OnFightBtnPressed: "..tostring(dataTableJsonStr))
	sendBackEndRequest(thisGroup, dataTableJsonStr, "OnFightBtnPressedCallback", 1)
end

function OnFightBtnPressedCallback(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    MainWindow:setEnable(true)
    XCLOG("OnFightBtnPressedCallback: "..tostring(str))
    if ec == 0 then
    	local data = json4lua_decode(str)
    	NetworkToken = data.token
    	TcpConnect()
    else
    	ShowErrorCodeMessage(ec)
    end
    
end

function InitSearchEnemyView()
	local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
	local teamData = userFormation.data[userFormation.currId + 1]
	local leaderCardId = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. teamData[userFormation.leaderPos] .. "&&cardId")
    local leaderCardData = GetDataFromDataCenterByKey("card_base&&" .. leaderCardId)
    local heroIconUrl = "png/role/" .. leaderCardData.resID2 .. "/portrait/3.png"
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(leaderCardData.talent)
    AddDynamicImage(heroIconUrl)
    AddDynamicImage(heroBgUrl)
    AddDynamicImage(heroFrameUrl)
    SearchPlayerIconBg:setImage(heroBgUrl)
	SearchPlayerIcon:setImage(heroIconUrl)
	SearchPlayerFrame:setImage(heroFrameUrl)
	SearchPlayerName:setText(UserName)
end

function GetEnemyInfo()
	for k, v in pairs(PlayersData) do
		if k ~= UserUid then
			EnemyUid = k
			break
		end
	end
	EnemyPoint = PlayersData[EnemyUid].point
	if tonumber(EnemyPoint) == 0 then
		EnemyPoint = 1
	end
	XCLOG("GetEnemyInfo: "..tostring(EnemyPoint))
	local gradeData = GetGradeDataByGradePoint(tonumber(EnemyPoint))
	EnemyGradeName = gradeData.name
end

--搜索对手
function ShowSearchEnemyView()
	XCLOG("ShowSearchEnemyView")
	MainWindow:setEnable(true)
	BanPickMainView:setHide(true)
	SelectHeroView:setHide(true)
	TeamView:setHide(true)
	BanPickView:setHide(false)
	SearchEnemyView:setHide(false)
	SearchingView:setHide(false)
	SearchAgainView:setHide(true)
	SearchEndView:setHide(true)

	SearchBackBtn:setHide(true)

	local gradeData = GetGradeDataByGradePoint(tonumber(AllRankData.myInfo.point))
	SearchPlayerGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&playerInfo", 2, gradeData.name, AllRankData.myInfo.point))
	SearchingLabel:setText(GetMultiLang2("ml_BanPickWindow&&searching", 1, SEARCH_ENEMY_TIME))
	RegisterSearchTimer()
end

--搜索对手定时器
function RegisterSearchTimer()
	XCLOG("OK in RegisterSearchTimer")
	if SearchEnemyTimer == nil then
		SearchTimeNum = SEARCH_ENEMY_TIME
		SearchEnemyTimer = RegistTimerEvent(1, UpdateSearchTimer, nil)
		EnableTimer(SearchEnemyTimer)
	end
end

function RemoveSearchEnemyTimer()
	if SearchEnemyTimer ~= nil then
		XCLOG("RemoveSearchEnemyTimer")
		DisableTimer(SearchEnemyTimer)
		SearchEnemyTimer = nil
	end
	IsSearchTimeOut = false	
end

function UpdateSearchTimer(ft)
	XCLOG("UpdateSearchTimer: "..tostring(SearchTimeNum))
	SearchTimeNum = SearchTimeNum - 1
	SearchingLabel:setText(GetMultiLang2("ml_BanPickWindow&&searching", 1, SearchTimeNum))
	if SearchTimeNum == 0 then
		IsMatchSuccess = false
		IsSearchTimeOut = true
		RemoveSearchEnemyTimer()
		--添加提示信息 并再次搜索
		ShowFloatMessage(GetMultiLang("ml_BanPickWindow&&searchFailInfo", 2))
		ShowSearchAgainView()
	else	
		if IsMatchSuccess == true then
			RemoveSearchEnemyTimer()
			IsMatchSuccess = false
		end
	end
end

--再次搜索对手
function ShowSearchAgainView()
	XCLOG("ShowSearchAgainView")
	BanPickMainView:setHide(true)
    BanPickView:setHide(false)
	SelectHeroView:setHide(true)
	TeamView:setHide(true)
    SearchEnemyView:setHide(false)
    SearchingView:setHide(true)
    SearchAgainView:setHide(false)
    SearchEndView:setHide(true)
	SearchBackBtn:setHide(false)
	-- SearchRuleBtn:setHide(false)
	local gradeData = GetGradeDataByGradePoint(tonumber(AllRankData.myInfo.point))
	SearchPlayerGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&playerInfo", 2, gradeData.name, AllRankData.myInfo.point))
end

--取消搜素
function OnSearchCancelBtnPressed(btn)
	XCLOG("OnSearchCancelBtnPressed")
	RemoveSearchEnemyTimer()
	TcpDisConnect()
	BanPickMainView:setHide(false)
	SearchEnemyView:setHide(true)
	BanPickView:setHide(true)
end

--再次搜索按钮
function OnSearchAgainBtnPressed(btn)
	XCLOG("OnSearchAgainBtnPressed IsConnect: "..tostring(IsConnect))
	IsSearchTimeOut = false
	if IsConnect == false then
		OnFightBtnPressed()
	else
		if CurrentConnectState == NETWORK_STATE_MATCHING then
			local data = {}
	   		data["act"] = NETWORK_DISMATCH_CODE
			SendNetData(data, false)
		elseif CurrentConnectState == NETWORK_STATE_VERIFY_PASS then
			local data = {}
	   		data["act"] = NETWORK_MATCH_CODE
			SendNetData(data, false)
		end
	end
end

--搜索到对手之后
function ShowSearchEndView()
	XCLOG("ShowSearchEndView: ")
	-- local enemyData = CurrentBanPickData.players[EnemyUid]
	-- local leaderCardId = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. enemyData.currLeader .. "&&cardId")
 --    local leaderCardData = GetDataFromDataCenterByKey("card_base&&" .. enemyData.currLeader)
 --    local heroIconUrl = "png/role/" .. leaderCardData.resID2 .. "/portrait/3.png"
 --    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(leaderCardData.talent)
	-- thisGroup:RetainDynamicImage(heroFrameUrl)
	-- thisGroup:RetainDynamicImage(heroBgUrl)
 --    thisGroup:RetainDynamicImage(heroIconUrl)
 --    SearchEnemyIconBg:setImage(heroBgUrl)
	-- SearchEnemyIcon:setImage(heroIconUrl)
	-- SearchEnemyFrame:setImage(heroFrameUrl)
	-- SearchEnemyName:setText(enemyData.customName)
	-- SearchEnemyGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&playerInfo", 2, EnemyGradeName, EnemyPoint))
	BanPickMainView:setHide(true)
	BanPickView:setHide(false)
	RemoveSearchEnemyTimer()
	IsMatchSuccess = false
	--去掉倒计时 直接开始选人
	SearchEnemyView:setHide(true)
	AllHerosView:setHide(true)
	TeamView:setHide(true)
	PlayerHeroMask:setHide(true)
	EnemyHeroMask:setHide(true)
	TuoGuanInfo:setHide(true)
	EnemyTuoGuanLabel:setHide(true)
	SelectHeroView:setHide(false)
	ShowSwordParticleView()
end

function ShowSwordParticleView()
	SwordParticleView:setHide(false)
	SwordParticle:setHide(false)
	SwordResultParticle:setHide(true)
	SwordLabel:setHide(false)

	SwordWinLabel:setHide(true)
	SwordParticle:setParticleAciton("daojianpengzhuang")
	SwordParticle:setParticleLoop(1)
	SwordParticle:setParticleCallbackWithUserData("PlaySwordParticleCallBack", 0)
end

function PlaySwordParticleCallBack()
	XCLOG("PlaySwordParticleCallBack")
	local particleName = "jianduan"
	SwordResultParticle:setHide(false)
	if CurrentBanPickData.uid == tonumber(UserUid) then
		if TURN_TYPE_PLAYER == CurrentBanPickData.turnType then -- 先手
			SwordWinLabel:setText(GetMultiLang("ml_BanPickWindow&&blueStartLabel"))
		else
			particleName = "daoduan"
			SwordWinLabel:setText(GetMultiLang("ml_BanPickWindow&&redStartLabel"))
		end
	else
		if TURN_TYPE_PLAYER == CurrentBanPickData.turnType then -- 先手
			particleName = "daoduan"
			SwordWinLabel:setText(GetMultiLang("ml_BanPickWindow&&redStartLabel"))
		else
			SwordWinLabel:setText(GetMultiLang("ml_BanPickWindow&&blueStartLabel"))
		end
	end
	
	SwordResultParticle:setParticleAciton(particleName)
	SwordResultParticle:setParticleLoop(1)
	SwordResultParticle:setParticleCallbackWithUserData("ShowSelectHeroView", 0)
	SwordLabel:setHide(true)
	SwordWinLabel:setHide(false)
end

----------------------------------
--ban 选 界面
function ShowSelectHeroView()
	BanPickMainView:setHide(true)
	SearchEnemyView:setHide(true)
	SwordParticleView:setHide(true)
	SelectedHeroBtnView:setHide(true)
	BanPickView:setHide(false)
	SelectHeroView:setHide(false)
	AllHerosView:setHide(false)

	SelectPlayerGradeNum:setText(GetMultiLang2("ml_BanPickWindow&&gradeNumTitle", 1, AllRankData.myInfo.point))
	XCLOG("ShowSelectHeroView")
	SelectEnemyName:setText(PlayersData[EnemyUid].customName)
	SearchEnemyGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&playerInfo", 2, EnemyGradeName, EnemyPoint))

	ShowAllCardView()
	RefreshSelectHeroView()
end

--可选的卡牌
function ShowAllCardView()	
	XCLOG("ShowAllCardView start")
	local itemWidth  = 105
	local itemHeight = 105
	local itemPosX   = 17
	local itemPosY   = 5
	local itemGapX   = 15
	local itemGapY   = 15
	local index      = 1
	local cardId     = 0
	for i, v in ipairs(AllCanUseCards) do
		if AllHerosTable[i] == nil then
			AllHerosTable[i] = CreateOneCardItem(AllHerosList, i, itemPosX, itemPosY, itemWidth, itemHeight)
		end
		XCLOG("ShowAllCardView start 0 "..tostring(i))
		HerosIdToIndex[tostring(v)] = i
		RefreshCardItem(AllHerosTable[i], i, v, itemPosX, itemPosY, false)
		XCLOG("ShowAllCardView start 1 ")
		itemPosX = itemPosX + itemWidth + itemGapX
		if i % CARD_COL_NUM == 0 then
			itemPosX = 17
			itemPosY = itemPosY + itemHeight + itemGapY
		end
	end
	local dataCount = #AllCanUseCards
	local herosCount = #AllHerosTable
	for i=dataCount+1, herosCount do
		AllHerosTable[i].baseView:setHide(true)
	end
	AllHerosList:setSize(AllHerosList:getWidth(), AllHerosList:getHeight())
	XCLOG("ShowAllCardView end")
	InitHeroSelectView()
end

function RefreshCardItem(itemViewTable, index, cardId, posX, posY, isUpdate, isBan, isEnemy) -- isUpdate true 更新状态  false 正常显示  --isBan true 当前为ban  false 当前为选   --isEnemy true  敌方  false 我方
	if isUpdate == false then 
		XCLOG("RefreshCardItem isUpdate: "..tostring(isUpdate))
		itemViewTable.baseView:setHide(false)
		itemViewTable.baseView:setX(posX)
		itemViewTable.baseView:setY(posY)
		local cardData = GetDataFromDataCenterByKey("card_base&&" .. cardId)
	    local iconUrl = "png/role/" .. cardData.resID2 .. "/portrait/3.png"
	    local bgUrl, frameUrl = GetCardFrameByQuality(cardData.talent)
		local elementIcon = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[cardData.elementAttr] .. ".png"
		thisGroup:RetainDynamicImage(iconUrl)
		thisGroup:RetainDynamicImage(bgUrl)
		thisGroup:RetainDynamicImage(frameUrl)
		thisGroup:RetainDynamicImage(elementIcon)
		itemViewTable.bg:setImage(bgUrl)
		itemViewTable.icon:setImage(iconUrl)
		itemViewTable.frame:setImage(frameUrl)
		itemViewTable.elementIcon:setImage(elementIcon)
		itemViewTable.mask:setHide(true) 	
		itemViewTable.blueFlag:setHide(true)
		itemViewTable.redFlag:setHide(true)
		itemViewTable.lock:setHide(true)
		-- itemViewTable.particle:setHide(true)
		itemViewTable.btn:setTouchEnable(1)
		itemViewTable.btn:setTag(index)
	else
		--刷新武侠的状态
		itemViewTable.mask:setHide(false) 	
		-- itemViewTable.particle:setHide(true)
		itemViewTable.btn:setTouchEnable(0)
		if isBan == true then
			itemViewTable.mask:setHide(false)
			itemViewTable.lock:setHide(false)
		else
			if isEnemy == false then
				itemViewTable.blueFlag:setHide(false)
			else
				itemViewTable.redFlag:setHide(false)
			end
		end
	end
end

function CreateOneCardItem(parentView, index, posX, posY, itemWidth, itemHeight)
	local itemViewTable = {}
	local baseView = AddView(parentView, index, posX, posY, itemWidth, itemHeight, false, false)
	itemViewTable.baseView = baseView

	itemViewTable.bg      		= AddImageView(baseView, index, 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/green_bg.png")
	itemViewTable.icon 			= AddImageView(baseView, "icon", 3, 3, itemWidth-6, itemHeight-6, false, false, false, "")
	itemViewTable.frame 		= AddImageView(baseView, "frame", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/green_frame.png")
	itemViewTable.elementIcon 	= AddImageView(baseView, "elementIcon", 0, 0, 25, 25, false, false, false, "png/ui/icons/element_dark.png")
	itemViewTable.mask 			= AddImageView(baseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, IMAGE_PATH.."hero_black_bg.png")
	itemViewTable.blueFlag		= AddImageView(baseView, "blueFlag", 9, 15, 87, 76, false, false, false, IMAGE_PATH.."blue_ok.png")
	itemViewTable.redFlag 		= AddImageView(baseView, "redFlag", 9, 15, 87, 76, false, false, false, IMAGE_PATH.."red_ok.png")
	itemViewTable.lock			= AddImageView(baseView, "lock", 1, 1, 102, 103, false, false, false, IMAGE_PATH.."lock.png")
	-- itemViewTable.particle 		= AddEffectView(baseView, "UI-fulingcheng", "particle", -1, nil, true, 83, 83, 0.65)
	-- itemViewTable.particle:setHide(true)
	itemViewTable.btn 			= AddButtonView(baseView, index, 0, 0, itemWidth, itemHeight, "OnHeroSelectedBtnPressed", nil, nil, nil, false, nil, nil, nil, 1)
	itemViewTable.btn:setDefaultClick(false)
	return itemViewTable
end

function InitHeroSelectView()
	if HeroSelectView == nil then
		HeroSelectView = AddView( AllHerosList, "HeroSelectView",  0,  0, 105, 105, false, true)
    	AddEffectView(HeroSelectView, "UI-fulingcheng", "particle", -1, nil, true, 83, 83, 0.65)
    else
    	HeroSelectView:setHide(true)
    end
end

--ban pick 武侠选择
function OnHeroSelectedBtnPressed(btn)
	SelectedHeroIndex = tonumber(btn:getTag())
	XCLOG("OnHeroSelectedBtnPressed: "..tostring(SelectedHeroIndex))
	HeroSelectView:setHide(false)
	HeroSelectView:setX(AllHerosTable[SelectedHeroIndex].baseView:getX())
	HeroSelectView:setY(AllHerosTable[SelectedHeroIndex].baseView:getY())
	SelectedHeroBtnView:setHide(false)
end

--查看武侠详情
function OnHeroDetailBtnPressed(btn)
	XCLOG("OnHeroDetailBtnPressed")
	IsShowHeroDetail = true
	local cardId = AllCanUseCards[SelectedHeroIndex]
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( cardId )
    XCLOG("OnHeroDetailBtnPressed: "..tostring(cardId))
    bos:writeUTF8(json4lua_encode(AllCardBaseData[tostring(cardId)]))  --武侠属性数据
    bos:writeInt(math.modf(CurrentBanPickData.timeOut - DataCenterGetServerTime())-2)  --banPick 倒计时 -- -2为了防止打开时间过长
    bos:writeInt(NetHeartTime+2) -- +2 防止打开时间过长
    bos:writeInt(NET_HEART_TIME) --心跳最大时间
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_BANPICK_SEND_HERO, bis, "HeroBookDetailInfoWindow" )

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "HeroBookDetailInfoWindow" )
    bos2:writeBool( true )
    bos2:writeBool( true )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_OPEN_WINDOW, bis2, "UIMainView" )
end

--确定选择
function OnSelectHeroEnterBtnPressed(btn)
	XCLOG("OnSelectHeroEnterBtnPressed")
	XCLOG("AllCanUseCards[SelectedHeroIndex]: "..tostring(AllCanUseCards[SelectedHeroIndex]))
	HeroSelectView:setHide(true)
	SelectedHeroBtnView:setHide(true)
	local data = {}
	data["act"] = NETWORK_OPERATING_CODE
	data["cardId"] = AllCanUseCards[SelectedHeroIndex]
	local dataJson = json4lua_encode( data )
	XCLOG("enter select: "..tostring(dataJson))
	SendNetData(data, false)
	IsSelectedHero = true
end

--选择武侠
function RefreshSelectHeroView()
	XCLOG("RefreshSelectHeroView: "..tostring(CurrentBanPickData.isEnd))
	if IsReconnect == true then
		for i, v in ipairs(CurrentBanPickData.banCards) do 
			RefreshCardItem(AllHerosTable[HerosIdToIndex[tostring(v)]], 0, v, 0, 0, true, true)
		end
		for i, v in ipairs(CurrentBanPickData.formations[UserUid]) do
			RefreshCardItem(AllHerosTable[HerosIdToIndex[tostring(v)]], 0, v, 0, 0, true, false, false)
			RefreshCurrentTeamView(i, v, false)
		end
		for i, v in ipairs(CurrentBanPickData.formations[EnemyUid]) do
			RefreshCardItem(AllHerosTable[HerosIdToIndex[tostring(v)]], 0, v, 0, 0, true, false, true)
			RefreshCurrentTeamView(i, v, true)
		end
		IsReconnect = false
	else
		--刷新武侠 阵容
		if LastOperateType == OPERATE_TYPE_BAN then
			local banCardNum = #CurrentBanPickData.banCards
			if banCardNum > 0 then 
				local cardId = CurrentBanPickData.banCards[banCardNum]
				RefreshCardItem(AllHerosTable[HerosIdToIndex[tostring(cardId)]], 0, cardId, 0, 0, true, true)
				local posY = AllHerosTable[HerosIdToIndex[tostring(cardId)]].baseView:getY()
				AllHerosList:scrollToPosition(posY)	
			end
		else
			local isUpdateEnemy = false
			local formation = {}
			if LaseOperateUid == tonumber(EnemyUid) then
				isUpdateEnemy = true
				formation = CurrentBanPickData.formations[EnemyUid]
			else
				formation = CurrentBanPickData.formations[UserUid]
			end
			XCLOG("RefreshSelectHeroView aa")
			local formationCount = #formation
			XCLOG("formation is "..tostring(json4lua_encode(formation)).. " formationCount: "..tostring(formationCount))
			if formationCount > 0 then
				local cardId = formation[formationCount]
				RefreshCardItem(AllHerosTable[HerosIdToIndex[tostring(cardId)]], 0, cardId, 0, 0, true, false, isUpdateEnemy)
				XCLOG("RefreshSelectHeroView bb")
				RefreshCurrentTeamView(formationCount, cardId, isUpdateEnemy)
				local posY = AllHerosTable[HerosIdToIndex[tostring(cardId)]].baseView:getY()
				AllHerosList:scrollToPosition(posY)
			end
		end
	end
	if CurrentBanPickData.isEnd == true then
		--最后一轮
		IsSelectedHero = false
		CloseBanPickTimer()
		return
	end

	--当前选择方的背景条  名称 倒计时 是否添加不可点击
	XCLOG("CurrentBanPickData uid: "..tostring(UserUid))
	if CurrentBanPickData.uid == tonumber(UserUid) then  --玩家
		XCLOG("player state")
		thisGroup:RetainDynamicImage(IMAGE_PATH.."bp_blue_bg.png")
		CurrentSelectBg:setImage(IMAGE_PATH.."bp_blue_bg.png")
		EnemyHeroMask:setHide(false)
		PlayerHeroMask:setHide(true)
		NotOperateBtn:setHide(true)
		if CurrentBanPickData.operateType == OPERATE_TYPE_BAN then -- 1 ban 
			CurrentSelectName:setText(GetMultiLang2("ml_BanPickWindow&&banHero", 1, UserName))
		else -- 2 选
			CurrentSelectName:setText(GetMultiLang2("ml_BanPickWindow&&selectHero", 1, UserName))
		end
		if CurrentBanPickData.onlines[EnemyUid] == 0 then -- 1 未托管  0 托管
			EnemyTuoGuanLabel:setHide(false)
		else
			EnemyTuoGuanLabel:setHide(true)
		end
		if CurrentBanPickData.onlines[UserUid] == 0 then
			PlayerHeroMask:setHide(false)
			TuoGuanInfo:setHide(false)
		else
			TuoGuanInfo:setHide(true)
		end
	else   --对手
		XCLOG("refresh enemy state")
		thisGroup:RetainDynamicImage(IMAGE_PATH.."bp_red_bg.png")
		CurrentSelectBg:setImage(IMAGE_PATH.."bp_red_bg.png")
		EnemyHeroMask:setHide(true)
		PlayerHeroMask:setHide(false)
		NotOperateBtn:setHide(false)
		if CurrentBanPickData.operateType == OPERATE_TYPE_BAN then -- 1 ban 
			CurrentSelectName:setText(GetMultiLang2("ml_BanPickWindow&&banHero", 1, PlayersData[EnemyUid].customName))
		else -- 2 选
			CurrentSelectName:setText(GetMultiLang2("ml_BanPickWindow&&selectHero", 1, PlayersData[EnemyUid].customName))
		end
		if CurrentBanPickData.onlines[EnemyUid] == 0 then -- 1 未托管  0 托管
			EnemyHeroMask:setHide(false)
			EnemyTuoGuanLabel:setHide(false)
		else
			EnemyTuoGuanLabel:setHide(true)
		end
		if CurrentBanPickData.onlines[UserUid] == 0 then
			XCLOG("tuoguan player 2")
			TuoGuanInfo:setHide(false)
		else
			TuoGuanInfo:setHide(true)
		end
	end
	XCLOG("RefreshSelectHeroView() end 0")
	--开启定时器
	CurrentSelectDownTime:setText(GetMultiLang2("ml_BanPickWindow&&timeDownLable", 1, math.modf(CurrentBanPickData.timeOut - DataCenterGetServerTime())))
	XCLOG("CurrentBanPickData.timeOut "..tostring(CurrentBanPickData.timeOut).."  "..tostring(DataCenterGetServerTime()))
	StartBanPickTimer()
	XCLOG("RefreshSelectHeroView() end 1")
end

--开启ban pick 定时器
function StartBanPickTimer()
	XCLOG("StartBanPickTimer  "..tostring(math.modf(CurrentBanPickData.timeOut - DataCenterGetServerTime()))) 
	if IsShowHeroDetail == false and BanPickTimer ~= nil then
		CloseBanPickTimer()
	end
	
	if BanPickTimer == nil then
		BanPickTimer = RegistTimerEvent(1, UpdateBanPickTimer, nil)
		EnableTimer(BanPickTimer)		
	end
end

function UpdateBanPickTimer()
	local st = DataCenterGetServerTime()
	local banPickTimeNum = math.modf(CurrentBanPickData.timeOut - st) + WAIT_TIME_NUM
	-- XCLOG("UpdateBanPickTimer banPickTimeNum: "..tostring(banPickTimeNum))
	XCLOG("UpdateBanPickTimer CurrentBanPickData.timeOut: "..tostring(CurrentBanPickData.timeOut))
	XCLOG("UpdateBanPickTimer st: "..tostring(st))
	XCLOG("UpdateBanPickTimer WAIT_TIME_NUM: "..tostring(WAIT_TIME_NUM))
	XCLOG("UpdateBanPickTimer banPickTimeNum: "..tostring(banPickTimeNum))
	if banPickTimeNum <= 0 then
		CloseBanPickTimer()
		if IsSelectedHero == true then --未收到消息 重连
			XCLOG("not receive data reconnect")
			ShowMessage(MainWindow, "message", nil, GetMultiLang("ml_BanPickWindow&&netTryAgain"), nil, nil, OnNetErrorEnter, OnNetErrorCancel, true, nil)
		end
	else
		if banPickTimeNum >= WAIT_TIME_NUM then
			CurrentSelectDownTime:setText(GetMultiLang2("ml_BanPickWindow&&timeDownLable", 1, banPickTimeNum-WAIT_TIME_NUM))
		end
		if banPickTimeNum == WAIT_TIME_NUM then -- 未点确认(未操作) 设置为托管
			SelectedHeroBtnView:setHide(true)
			HeroSelectView:setHide(true)
			--显示托管
			if CurrentBanPickData.uid == tonumber(UserUid) then --玩家设置为托管
				PlayerHeroMask:setHide(false)
				DoOperateBtn:setHide(false)
				TuoGuanInfo:setHide(false)
			else  --对手设置为托管
				EnemyHeroMask:setHide(false)
				EnemyTuoGuanLabel:setHide(false)
			end
		end
	end
end

function CloseBanPickTimer()
	if BanPickTimer ~= nil then
		XCLOG("CloseBanPickTimer")
		DisableTimer(BanPickTimer)
		BanPickTimer = nil
	end
end

function HideSelectedHeroView()
	for i, v in ipairs(EnemyHeroTable) do
		v.baseView:setHide(true)
	end
	for i, v in ipairs(PlayerHeroTable) do
		v.baseView:setHide(true)
	end
end

--刷新阵容
function RefreshCurrentTeamView(index, cardId, isEnemy)
	local cardData = GetDataFromDataCenterByKey("card_base&&" .. cardId)
	XCLOG("RefreshCurrentTeamView cardId 0 : "..tostring(cardId))
    local iconUrl = "png/role/" .. cardData.resID2 .. "/portrait/3.png"
    local bgUrl, frameUrl = GetCardFrameByQuality(cardData.talent)
	local elementIcon = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[cardData.elementAttr] .. ".png"
	thisGroup:RetainDynamicImage(iconUrl)
	thisGroup:RetainDynamicImage(bgUrl)
	thisGroup:RetainDynamicImage(frameUrl)
	thisGroup:RetainDynamicImage(elementIcon)
	XCLOG("RefreshCurrentTeamView cardId 1 ")
	if isEnemy then
		EnemyHeroTable[index].baseView:setHide(false)
		EnemyHeroTable[index].heroBg:setImage(bgUrl)
		EnemyHeroTable[index].heroIcon:setImage(iconUrl)
		EnemyHeroTable[index].heroFrame:setImage(frameUrl)
		EnemyHeroTable[index].element:setImage(elementIcon)
	else
		PlayerHeroTable[index].baseView:setHide(false)
		PlayerHeroTable[index].heroBg:setImage(bgUrl)
		PlayerHeroTable[index].heroIcon:setImage(iconUrl)
		PlayerHeroTable[index].heroFrame:setImage(frameUrl)
		PlayerHeroTable[index].element:setImage(elementIcon)
	end	
	XCLOG("RefreshCurrentTeamView cardId 2 ")
end

--无法操作提示
function OnNotOperateBtnPressed(btn)
	ShowFloatMessage(GetMultiLang("ml_BanPickWindow&&notOperable"), 2)
end

--监听操作
function OnDoOperateBtnPressed(btn)
	XCLOG("DoOperateBtn do")
	DoOperateBtn:setHide(true)
	TuoGuanInfo:setHide(true)
end

--************************************************************
function ShowTeamView()
	SelectHeroView:setHide(true)
	TeamView:setHide(false)
	HideSelectedHeroView()
	EnemyTeamName:setText(PlayersData[EnemyUid].customName)
	EnemyTeamGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&playerInfo", 2, EnemyGradeName, EnemyPoint))
	--玩家信息
	PlayerTeamName:setText(UserName)
	PlayerTeamGradeInfo:setText(GetMultiLang2("ml_BanPickWindow&&gradeNumTitle", 1, AllRankData.myInfo.point))
	for i, v in ipairs(EnemyTeamTable) do
		local cardData = GetDataFromDataCenterByKey("card_base&&" .. CurrentBanPickData.formations[EnemyUid][i])
	    local iconUrl = "png/role/" .. cardData.resID2 .. "/portrait/3.png"
	    local bgUrl, frameUrl = GetCardFrameByQuality(cardData.talent)
		local elementIcon = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[cardData.elementAttr] .. ".png"
		thisGroup:RetainDynamicImage(iconUrl)
		thisGroup:RetainDynamicImage(bgUrl)
		thisGroup:RetainDynamicImage(frameUrl)
		thisGroup:RetainDynamicImage(elementIcon)
		v.heroBg:setImage(bgUrl)
		v.heroIcon:setImage(iconUrl)
		v.heroFrame:setImage(frameUrl)
		v.element:setImage(elementIcon)
		RearrangeStarIndicator(v.stars, cardData.starLevel, cardData.starLevel, 105, 105, 0)
	end
	for i, v in ipairs(PlayerTeamTable) do
		local cardData = GetDataFromDataCenterByKey("card_base&&" .. CurrentBanPickData.formations[UserUid][i])
	    local iconUrl = "png/role/" .. cardData.resID2 .. "/portrait/3.png"
	    local bgUrl, frameUrl = GetCardFrameByQuality(cardData.talent)
		local elementIcon = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[cardData.elementAttr] .. ".png"
		thisGroup:RetainDynamicImage(iconUrl)
		thisGroup:RetainDynamicImage(bgUrl)
		thisGroup:RetainDynamicImage(frameUrl)
		thisGroup:RetainDynamicImage(elementIcon)
		v.heroBg:setImage(bgUrl)
		v.heroIcon:setImage(iconUrl)
		v.heroFrame:setImage(frameUrl)
		v.element:setImage(elementIcon)
		RearrangeStarIndicator(v.stars, cardData.starLevel, cardData.starLevel, 105, 105, 0)
	end

	--开始倒计时进入战斗 5s
	RegisterGoBattleTimer()
	FightTimeDownLabel:setText(GetMultiLang2("ml_BanPickWindow&&startFightTimeLabel", 1, GO_BATTLE_TIME_NUM))
end

--开启ban pick 定时器
function RegisterGoBattleTimer()
	if GoBattleTimer == nil then
		GoBattleTimeNum = GO_BATTLE_TIME_NUM
		GoBattleTimer = RegistTimerEvent(1, UpdateGoBattleTimer, nil)
		EnableTimer(GoBattleTimer)
	end
end

function DisableGoBattleTimer()
	if GoBattleTimer ~= nil then
		DisableTimer(GoBattleTimer)
		GoBattleTimer = nil
	end
end

function UpdateGoBattleTimer()
	GoBattleTimeNum = GoBattleTimeNum -1
	FightTimeDownLabel:setText(GetMultiLang2("ml_BanPickWindow&&startFightTimeLabel", 1, GoBattleTimeNum))	
	if GoBattleTimeNum == 0 then
		DisableGoBattleTimer()
		--进入战斗
		IsPlayRecord = false
		XCLOG("startbattle disconnect")
		TcpDisConnect()
		StartBattle(BattleKey)
	end
end

function StartBattle(reportKey)
	XCLOG("StartBattle")
	local bos = ByteArrayOutputStream()
	bos:writeBool(IsPlayRecord)
    bos:writeUTF8(reportKey)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SEND_BAN_PICK_BATTLE_INTO, bis, "Arena", true)
	ShowWindowByName("Arena")

	TeamView:setHide(true)
	BanPickView:setHide(true)
	BanPickMainView:setHide(false)
	if IsPlayRecord == true then
		local writeJson = json4lua_encode(BattleRecordData[1].id)
		DataCenterUpdateUserArchiveObject("UserArchive&&viewBanPickMsgsIndex", writeJson)
	end
	ResetBanPickData()
end

function ResetBanPickData()
	IsConnect 			= false
	IsFirstRound 		= true  -- 是否为第一回合
	IsSearchTimeOut 	= false  --是否搜索超时
	CurrentConnectState = 0  -- 当前连接状态
	IsStartBattle       = false 
    IsSelectedHero      = false -- 是否选择了武侠
    IsReconnect 		= false
    ConnectErrorNum 	= 0
    SelectedHeroIndex   = nil
    RemoveNetHeartTimer()
    RemoveSearchEnemyTimer()
    CloseBanPickTimer()
    DisableGoBattleTimer()
end

--*************************************************************
--敌人详情
function OnPressEnemyHeroDetailBtn(btn)
	XCLOG("OnPressEnemyHeroDetailBtn")
end

--玩家详情
function OnPressPlayerHeroDetailBtn(btn)
	XCLOG("OnPressPlayerHeroDetailBtn")
end

--搜索返回
function OnSearchBackBtnPressed(btn)
	BanPickView:setHide(true)
	BanPickMainView:setHide(false)
	TcpDisConnect()
end

--匹配规则  搜索界面规则
function OnSearchRuleBtnPressed(btn)
	-- RuleView:setHide(false)
	-- RuleDetail:rtClear()
	-- RuleDetail:rtAppendText(GetMultiLang("ml_BanPickWindow&&matchRuleInfo"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE)
end

--bp规则 主界面规则
function OnRuleBtnPressed(btn)
	RuleView:setHide(false)
	-- RuleDetail:rtClear()
	-- RuleDetail:rtAppendText(GetMultiLang("ml_BanPickWindow&&BanPickRuleInfo"), "Default-22", 22, FONT_COLOR_TOOTH_WHITE)
end

--关闭bp规则
function OnRuleCloseButtonPressed(btn)
	RuleView:setHide(true)
end

--战报
function OnFightRecordBtnPressed(btn)
	XCLOG("OnFightRecordBtnPressed")
	ShowFightRecordView()
end

--关闭战报
function OnCloseFightRecordBtnPressed(btn)
	FightRecordView:setHide(true)
end

--显示战报列表
function ShowFightRecordView()
	XCLOG("ShowFightRecordView")
	FightRecordView:setHide(false)
	local data = {}
	local dataCount = #BattleRecordData
	if dataCount == 0 then
		NoRecord:setHide(false)
	else
		NoRecord:setHide(true)
	end
	local itemWidth  = 546
	local itemHeight = 70
	local itemPosX   = 0
	local itemPosY   = 0
	local itemGapY   = 30
	for i, v in ipairs(BattleRecordData) do
		if RecordItemViewTable[i] == nil then
			RecordItemViewTable[i] = CreateRecordItem(RecordList, i, itemPosX, itemPosY, itemWidth, itemHeight)
		end
		UpdateRecordItem(i, itemPosX, itemPosY)
		itemPosY = itemPosY + itemHeight + itemGapY
	end
	for i=dataCount+1, #RecordItemViewTable do
		RecordItemViewTable.baseView:setHide(true)
	end
	RecordList:setSize(RecordList:getWidth(), RecordList:getHeight())
end

function UpdateRecordItem(index, posX, posY)
	local itemViewTable = RecordItemViewTable[index]
	local data = BattleRecordData[index]
	-- XCLOG("UpdateRecordItem: "..tostring(json4lua_encode(data)))
	local bgUrl = "png/arena/history/bg_lose.png"
	local resultImage = "png/arena/history/challenge_lose.png"
	if data.params.isWin == 1 then
		bgUrl = "png/arena/history/bg_win.png"
		resultImage = "png/arena/history/challenge_win.png"
	end
	thisGroup:RetainDynamicImage(bgUrl)
	thisGroup:RetainDynamicImage(resultImage)

	itemViewTable.baseView:setHide(false)
	itemViewTable.bg:setImage(bgUrl)
	itemViewTable.resultFlag:setImage(resultImage)
	itemViewTable.lv:setText(data.params.level)
	itemViewTable.name:setText(data.params.customName)
	itemViewTable.playBtn:setTag(index)
	local deltaTime = DataCenterGetServerTime() - data.createTime
	local timeStr = ""
	if deltaTime < ONE_HOUR_SECOND then
		timeStr = GetMultiLang2("ml_BanPickWindow&&minBefore", 1, tostring(int(deltaTime / ONE_MIN_SECOND)))
	elseif deltaTime < ONE_DAY_SECOND then
		timeStr = GetMultiLang2("ml_BanPickWindow&&hourBefore", 1, tostring(int(deltaTime / ONE_HOUR_SECOND)))
	else
		timeStr = GetMultiLang2("ml_BanPickWindow&&dayBefore", 1, tostring(int(deltaTime / ONE_DAY_SECOND)))
	end
	itemViewTable.playTime:setText(timeStr)
end

function CreateRecordItem(parentView, index, x, y, w, h)
	local itemViewTable = {}
	local baseView 			= AddView(parentView, index, x, y, w, h, false, true)
	itemViewTable.baseView 	= baseView
	itemViewTable.bg 		= AddImageView(baseView, index, 0, 0, w, h, false, false, false, "")
	itemViewTable.resultFlag = AddImageView(baseView, index, 18, 0, 75, 70, false, false, false, "")
	local lvBg 				= AddImageView(baseView, index, 160, 10, 51, 51, false, false, false, "png/arena/history/lv.png", false)
	itemViewTable.lv 		= AddLabelView(baseView, index, 166, 15, 40, 40, 2, "Default-24", 24, FONT_COLOR_WHITE, false, "")
	itemViewTable.name 		= AddLabelView(baseView, index, 217, 15, 150, 40, 0, "Default-22", 22, FONT_COLOR_WHITE, false, "")
	itemViewTable.playBtn 	= AddButtonView(baseView, index, 390, 12, 51, 51, "OnPlayBackBtnPressed", nil, 0, nil, false, nil, "png/arena/history/backplay.png")
	itemViewTable.playBtn:setDefaultClick(false)
	itemViewTable.playTime 	=  AddLabelView(baseView, index, 435, 15, 100, 40, 2, "Default-20", 20, FONT_COLOR_WHITE, false, "")
	return itemViewTable
end

--播放战报
function OnPlayBackBtnPressed(btn)
	MainWindow:setEnable(false)
	local tag = tonumber(btn:getTag())
	XCLOG("OnPlayBackBtnPressed: "..tostring(tag))
	IsPlayRecord = true
	local lastMsgIndex = GetDataFromDataCenterByKey("UserArchive&&viewBanPickMsgsIndex")
	if lastMsgIndex ~= nil and lastMsgIndex ~= BattleRecordData[1].id then
		local dataTable = {}
		dataTable[1] = "Msg.viewBanPickMsgs"
		dataTable[2] = { BattleRecordData[1].id }
		local dataTableJsonStr = json4lua_encode( dataTable )
		XCLOG("GoBattleRequest: "..tostring(dataTableJsonStr))
		sendBackEndRequest(thisGroup, dataTableJsonStr, "", 1)
	end
	XCLOG("OnPlayBackBtnPressed reportId : "..tostring(BattleRecordData[tag].id))
	StartBattle(BattleRecordData[tag].params.reportKey)
end
--*********************************

--显示物品详情tip
function OnItemClicked(btn)
    local id = btn:getTag()
    local currentItemInfo = GetItemBaseInfoById(id)
    local iconURL = GetItemImageByID( id )
    ShowToolTip(MainWindow, btn, iconURL, currentItemInfo.name, currentItemInfo.desc1, nil, nil, nil, id)
end

function OnPayBtnClicked( btn )
	ShowWindowByName("RechargeWindow", true)
end

function RefreshBattleRecordRedPoint()
	local recordData = GetDataFromDataCenterByKey("UserArchive&&user_msg")
	local redFlag = false
	if recordData ~= nil then
		local lastMsgIndex = GetDataFromDataCenterByKey("UserArchive&&viewBanPickMsgsIndex")
		if lastMsgIndex == nil then
			lastMsgIndex = 0
		else
			lastMsgIndex = tonumber(lastMsgIndex)
		end
		XCLOG("RefreshBattleRecordRedPoint lastMsgIndex:" .. tostring(lastMsgIndex))
		local currentTime = tonumber(DataCenterGetServerTime())
		for k, v in ipairs(BattleRecordData) do
			if  (currentTime - v.createTime) < ONE_DAY_SECOND then
				if v.id > lastMsgIndex then
					redFlag = true
					break
				end
			end
		end
	end
	if redFlag == true then
		FightRecordRedPoint:setHide(false)
	else
		FightRecordRedPoint:setHide(true)
	end
end

function OnNetErrorEnter()
	HideSelectedHeroView()
	if IsConnect then
		TcpDisConnect()
	end
	ResetBanPickData()
	TcpConnect()
end

function OnNetErrorCancel()
	HideSelectedHeroView()
	if IsConnect then
		TcpDisConnect()
	end
	ResetBanPickData()
	MainWindow:setEnable(true)
	BanPickView:setHide(true)
	BanPickMainView:setHide(false)
end

--*******************************************************************************
--动态图片处理
function InitDynamicImage()
	XCLOG("InitDynamicImage DynamicImageTable: "..tostring(json4lua_encode(DynamicImageTable)))
    for k, v in pairs(DynamicImageTable) do
        AddDynamicImage( k )
    end
end

function AddDynamicImage( imageSrc )
    if DynamicImageTable[imageSrc] == nil or DynamicImageTable[imageSrc] == false then
        thisGroup:RetainDynamicImage(imageSrc)
        DynamicImageTable[imageSrc] = true
    end
end

function ReleaseDynamicImageByTable()
	XCLOG("ReleaseDynamicImageByTable")
    for k, v in pairs(DynamicImageTable) do
        v = false
    end
end

function DealBanPickTime(time)
	XCLOG("DealBanPickTime time "..tostring(time))
	local year, mon, day, hour, min = DataCenterGetBrokenDownCustomizedTime(tonumber(time))
	XCLOG("mon "..tostring(mon).." day "..tostring(day).." hour "..tostring(hour).." min "..tostring(min))
	return GetMultiLang2("ml_BanPickWindow&&fightTime", 4, Normalize2Digit(mon), Normalize2Digit(day), Normalize2Digit(hour), Normalize2Digit(min))
end












