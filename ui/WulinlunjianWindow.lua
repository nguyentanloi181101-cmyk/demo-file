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

PVPDmgCtrlFactor = 1.0
PVPHealCtrlFactor = 1.0

QuitArenaWindow = false

kPhaseNotOpened = 0
kPhaseBeginSeason = 1
kPhaseERound = 2
kPhaseFRound = 3
kPhaseEndSeason = 4
kPhaseWaiting = 5

local tssNextPhaseStart = 0

local CurrentPhase = kPhaseNotOpened
local TeamMemberSlots = nil

local ERoundRefreshTime = 0

local FRoundTargetSlots = nil
local FRoundSelfSlot = nil
local EndSeasonRankingSlots = nil

local staticConfig = nil
local globalSettings = nil
local myInfo = nil
local teamMembers = nil
local eRoundTargets = {}
local fRoundTargets = {}
 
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

AlignLeft = 0
AlignRight = 1
AlignCenter = 2

local teamIconUrl = {}
teamIconUrl[1] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_1.png"
teamIconUrl[2] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_2.png"
teamIconUrl[3] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_3.png"
teamIconUrl[4] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_4.png"
teamIconUrl[5] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_5.png"
teamIconUrl[6] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_6.png"
teamIconUrl[7] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_7.png"
teamIconUrl[8] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_8.png"
teamIconUrl[9] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_9.png"
teamIconUrl[10] = "png/ui/windows/Wulinlunjian/BeginSeason/CreateTeam/icon/icon_10.png"

local selfInfo = nil
local teamInfo = nil


local RankRewardListView  = {}
ItemViewCurrentX = 0
ItemViewCurrentY = 0
ItemViewWidth = 85
ItemViewHight = 85
ItemViewCurrentOffX = 10

RewardItemView = {}
RewardItemView[1] = {}
RewardItemView[2] = {}
KDailyRewardIndex = 1
KRankRewardIndex = 2

-- *************************************************
-- Timer Functions
-- *************************************************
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
--moved to CtrlUtilities function printf(fmt, ...)
--moved to CtrlUtilities     local callStack = debug.traceback()
--moved to CtrlUtilities     --XCLOG(string.format(fmt, ...) .. '\n' .. callStack)
--moved to CtrlUtilities end
--moved to CtrlUtilities function printcf(condition, fmt, ...)
--moved to CtrlUtilities     if condition then
--moved to CtrlUtilities         local callStack = debug.traceback()
--moved to CtrlUtilities         print(string.format(fmt, ...) .. '\n' .. callStack)
--moved to CtrlUtilities     end
--moved to CtrlUtilities end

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

function HideGroup()
    thisGroup:setHide(true)
end

function onLoad()
    GeneralInitialization()
    LoadStaticConfig()
    MainInitialization()
    SetupRewardItem()
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
end

function onShow()
    --XCLOG("show WulinlunjianWindow")
    
    QuitArenaWindow = true
    sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true )

    if NeedToRestoreImgViewsFlag() == true then
        RestoreRegisteredImgViews()
    end
    GetCurrentPhaseByServerTime()
    SwitchUILayout()
end


function GeneralInitialization()
	thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    -- thisGroup:addListenerMsgRange(LOCAL_EVENT_TEAM_PAGE_CHANGED, LOCAL_EVENT_TEAM_PAGE_CHANGED)
    -- thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    -- thisGroup:addListenerMsgRange(EVENT_ARENA_JUMP_INTO_EXCHANGE, EVENT_ARENA_JUMP_INTO_EXCHANGE)
    -- thisGroup:addListenerMsgRange(EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW, EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW)
    -- thisGroup:addListenerMsgRange(EVENT_SEND_HELP_MSG, EVENT_SEND_HELP_MSG)
    -- thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_CALLBACK, EVENT_UP_FIGHT_CALLBACK)
    -- thisGroup:addListenerMsgRange(EVENT_HIDE_ARENA_VIEW,EVENT_HIDE_ARENA_VIEW)
    -- thisGroup:addListenerMsgRange(EVENT_SEND_ARENA_BATTLE_INFO,EVENT_SEND_ARENA_BATTLE_INFO)
    thisGroup:addListenerMsgRange(EVENT_ARENA_SEND_WULINLUNJIAN_STAGE1_PVP_BATTLE_RESULT, EVENT_ARENA_SEND_WULINLUNJIAN_STAGE1_PVP_BATTLE_RESULT)

    RankRewardListView[1] = {}
    RankRewardListView[2] = {}
    RankRewardListView[3] = {}
    RankRewardListView[4] = {}
    RankRewardListView[5] = {}
    RankRewardListView[6] = {}

    RankRewardListView[1].label = RewardView_RankRewardInfo_1
    RankRewardListView[2].label = RewardView_RankRewardInfo_2
    RankRewardListView[3].label = RewardView_RankRewardInfo_3
    RankRewardListView[4].label = RewardView_RankRewardInfo_4
    RankRewardListView[5].label = RewardView_RankRewardInfo_5
    RankRewardListView[6].label = RewardView_RankRewardInfo_6

    RankRewardListView[1].list = RewardView_RankRewardInfo_L1
    RankRewardListView[2].list = RewardView_RankRewardInfo_L2
    RankRewardListView[3].list = RewardView_RankRewardInfo_L3
    RankRewardListView[4].list = RewardView_RankRewardInfo_L4
    RankRewardListView[5].list = RewardView_RankRewardInfo_L5
    RankRewardListView[6].list = RewardView_RankRewardInfo_L6

    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    InitBeginSeasonUI()
    InitERoundUI()
    InitFRoundUI()
    InitEndSeasonUI()
end

function MainInitialization()
    MultiLangInit()
    ActionParserInitialization()
    -- ArenaConfirmUIInitialization()
    -- StageTitleInitialization()
    -- ChallengeInitialization()
    -- DailyRewardInitialization()
    -- ImgResourceInit()
    -- RepuExchangeInit()
    -- ArenaRulesGuideInit()
    -- ArenaHistoryInit()
    -- CloudMovingInit()

    -- RankListAccessRequiredLevel = GetDataFromDataCenterByKey("global_setting&&arenaRankListAccessRequiredLevel&&value")
    -- if RankListAccessRequiredLevel == nil then
    	-- RankListAccessRequiredLevel = 0
    -- end
end

function ImgResourceInit()
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "0.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "1.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "2.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "3.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "4.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "5.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "6.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "7.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "8.png")
    thisGroup:RetainImage(RedNumberCharImgFilePath .. "9.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "9.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "8.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "7.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "6.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "5.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "4.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "3.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "2.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "1.png")
    thisGroup:RetainImage(NormalNumberCharImgFilePath .. "0.png")
    thisGroup:RetainImage("png/ui/frames/green_bg.png")
    thisGroup:RetainImage("png/ui/frames/blue_bg.png")
    thisGroup:RetainImage("png/ui/frames/purple_bg.png")
    thisGroup:RetainImage("png/ui/frames/green_frame.png")
    thisGroup:RetainImage("png/ui/frames/blue_frame.png")
    thisGroup:RetainImage("png/ui/frames/purple_frame.png")
    thisGroup:RetainImage("png/ui/frames/orange_bg.png")
    thisGroup:RetainImage("png/ui/frames/orange_frame.png")
    thisGroup:RetainImage("png/ui/frames/red_bg.png")
    thisGroup:RetainImage("png/ui/frames/red_frame.png")
    thisGroup:RetainImage(BattleElementImageFile[kElementFire])
    thisGroup:RetainImage(BattleElementImageFile[kElementWater])
    thisGroup:RetainImage(BattleElementImageFile[kElementThunder])
    thisGroup:RetainImage(BattleElementImageFile[kElementDark])
    thisGroup:RetainImage(BattleElementImageFile[kElementLight])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[1])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[2])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[3])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[4])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[5])
    thisGroup:RetainImage(Skill_Quality_Icon_Srcs[6])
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
    thisGroup:RetainImage("png/battle/UI/headbg_green.png")
    thisGroup:RetainImage("png/battle/UI/headbg_blue.png")
    thisGroup:RetainImage("png/battle/UI/headbg_red.png")
    thisGroup:RetainImage("png/battle/UI/headbg_purple.png")
    thisGroup:RetainImage("png/battle/UI/headbg_orange.png")

    thisGroup:RetainImage("png/battle/UI/headframe_green.png")
    thisGroup:RetainImage("png/battle/UI/headframe_blue.png")
    thisGroup:RetainImage("png/battle/UI/headframe_purple.png")
    thisGroup:RetainImage("png/battle/UI/headframe_orange.png")
    thisGroup:RetainImage("png/battle/UI/headframe_red.png")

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

function onEvent(msgid, is)
    if msgid == LOCAL_EVENT_TEAM_PAGE_CHANGED then
        --XCLOG("LOCAL_EVENT_TEAM_PAGE_CHANGED")
        SetCurrentSelectedTeamPageID(is:readInt())
        UpdateLeaderSkillDesc()
    elseif msgid == EVENT_PAUSE_GAME_IN_BATTLE then
        --XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 1")
        if (BattleIsON == false) then
            --XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
            return
        end 
        PauseBattleAndBgMusic()
        --XCLOG("EVENT_PAUSE_GAME_IN_BATTLE ..... 2")
    elseif msgid == EVENT_RESUME_GAME_IN_BATTLE then
        --XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 1")
        if (BattleIsON == false) then
            --XCLOG("EVENT_RESUME_GAME_IN_BATTLE ..... hide" .. tostring(BattleIsON))
            return
        end 
        ShowMessage(MainFrame, "hint", nil, GetMultiLang("ml_BattleMainFrame&&ResumeGame"), nil, nil, ResumeBattleAndBgMusic, nil, false)
        --XCLOG("EVENT_RESUME_GAME_IN_BATTLE .... 2")
        
    elseif msgid == EVENT_GAME_LOG_OUT then
        OnEventGameLogout()

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
        
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
        
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
    elseif msgid == EVENT_ARENA_JUMP_INTO_EXCHANGE then
        --XCLOG("通知pvp显示声望兑换界面")
        NeedToShowExchangeAfterOnShow = true
        
    elseif msgid == EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW then
        --XCLOG("EVENT_CALLBACK_FROM_HERO_FULL_INFO_WINDOW")
        UIMainFrame:setHide(false)
        
    elseif msgid == EVENT_SEND_HELP_MSG then
        --XCLOG("战斗失败发送显示按钮")
        ShowUpFightMsg(is)

    elseif msgid == EVENT_UP_FIGHT_CALLBACK then
        --XCLOG("我要变强")
        UpFightBtnClick(is)

    elseif msgid == EVENT_HIDE_ARENA_VIEW then
        --XCLOG("返回！！！！！！")
        --从比武兑换界面连续返回两次，到HomeWindow
        OnPressBackButton()
        local window = UI:FindGroup("HomeWindow")
        if window:isHide() == false then
            window:setHide(true)
        end
        QuitArena()
        OnPressBackButton()
    elseif msgid == EVENT_SEND_ARENA_BATTLE_INFO then
        local enemydata = is:readUTF8()
        ArenaBattleEndDataJson = is:readUTF8()
        StartAllianceCastleBattle(enemydata)

    elseif msgid == EVENT_ARENA_SEND_WULINLUNJIAN_STAGE1_PVP_BATTLE_RESULT then
        local battleCount = is:readInt()
        if myInfo ~= nil then
            myInfo.battleCount = myInfo.battleCount + battleCount
        end
    end
end

-- *************************************************
-- Multi Language Management Functions Begin
-- *************************************************
MultiLangTable = {}

function MultiLangInit()
	MultiLangTable["Speed"] = GetMultiLang("ml_HeroFullInfoWindow&&speed")

    MultiLangTable.kickOutThisMember  = "Đá đội viên?" -- = "踢掉该队员？"
    MultiLangTable.stillInCreatingTeamCD  = "Khoảng cách thời gian tạo đội quá ngắn, vui lòng thử lại sau." -- =  "创建队伍时间间隔太短，请稍后再试。"
    MultiLangTable.stillInJoinTeamCD  = "Khoảng cách thời gian vào đội quá ngắn, vui lòng thử lại sau." -- =  "加入队伍时间间隔太短，请稍后再试。"
    MultiLangTable.nameCannotBeAnEmptyString  = "Tên không được trống" -- = "名称不能为空"
    MultiLangTable.nameCannotContainSpaces  = "Tên không được có khoảng cách" -- = "名称不能有空格"
    MultiLangTable.createTeamUsingYuanbao  = "Có tiêu tốn KNB tạo đội 1 lần không?" -- = "是否花费元宝来创建一次队伍？"
    MultiLangTable.reachTeamCreatingLimit  = "Đã hết lượt tạo đội" -- = "没有多余的创建次数了"
    MultiLangTable.teamIsnotEmptyCannotDismiss  = "Trong đội còn có đội viên khác, không thể giải tán." -- = "队伍里还有其他队员，不能解散队伍。"
    MultiLangTable.teamIDCannotBeAnEmptyString  = "ID đội không được để trống" -- = "队伍ID不能为空"
    MultiLangTable.teamIDCannotContainsSpaces  = "ID đội không được có khoảng cách" -- = "队伍ID不能有空格"
    MultiLangTable.joinRequestHasBeenSent  = "Đã gửi yêu cầu thành công" -- = "申请已经成功发送"
    MultiLangTable.teamNotFound = "Đội không tồn tại" -- = "队伍不存在"
    MultiLangTable.teamIsFull = "Đội đã đầy thành viên." -- = "队伍已满员。"
    MultiLangTable.reachMaxBattleCount  = "Đã hết lượt thi đấu." -- = "没有剩余比赛次数了。"

    MultiLangTable.youAreNotInERound = "Bạn chưa vào Vòng Loại." -- "您没有进入淘汰赛。"
    MultiLangTable.youAreNotInFRound = "Bạn chưa vào Chung Kết." -- "您没有进入决赛。"

    MultiLangTable.youAreNotInATeam = "You are not in any team."

    MultiLangTable.confirmToLeaveTeam = "Xác nhận rời khỏi đội hiện tại?" -- "确定退出当前队伍？"
    MultiLangTable.confirmToDismissTeam = "Xác nhận giải tán đội?" -- "确定解散队伍？"
    MultiLangTable.noBattleHistoryYet = "Hiện không có lịch sử chiến đấu" -- "当前没有对战记录"

    MultiLangTable.finalRankInfo = "Xếp hạng đội của bạn là " -- "你的队伍排名是?"
    MultiLangTable.finalRankInfoNoRank = "Sự kiện đã kết thúc" -- "活动已经结束"

    MultiLangTable.userHasJoinedOtherTeam = "Người chơi này đã vào đội khác" -- "该玩家已经加入别的队伍"
    MultiLangTable.emptyRankList = "Hiện không có thông tin xếp hạng" -- "暂时没有排行榜信息"

    -- UIMainFrame_RepuExchange_RepuTitle:setText(GetMultiLang("ml_Arena&&CurrentRepu"))
    -- UIMainFrame_Affirmance_EnemyTeam_BattlePointLabel:setText(GetMultiLang("ml_Arena&&FightingRating"))
    -- UIMainFrame_TopPanel_OfficialStage:setText(GetMultiLang("ml_Arena&&jiangli"))
    -- UIMainFrame_TopPanel_RankList:setText(GetMultiLang("ml_HeroAltarWindow&&rank_btn"))
    -- ArenaHistory_Nothing:setText(GetMultiLang("ml_Arena&&biwujilu"))
    -- MainFrame_VSResultFrame_BanPickResult_GradeAddLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeAdd"))
    -- MainFrame_VSResultFrame_BanPickResult_CurrentGradeLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeNum"))
    -- MainFrame_VSResultFrame_BanPickResult_GradeInfoLabel:setText(GetMultiLang("ml_BanPickWindow&&resultGradeName"))
    UIMainFrame_Affirmance_EnemyTeam_BattlePointLabel:setText(GetMultiLang("ml_Arena&&FightingRating"))
end

function GetMultiLangStr(key)
	local s = MultiLangTable[key]
	if s == nil then
		s = ""
	end
	return s
end
-- *************************************************
-- Multi Language Management Functions End
-- *************************************************

-- *************************************************
-- Utilities Begin
-- *************************************************
function RankCompare(a, b)
    if a.rank < b.rank then
        return true
    else
        return false
    end
end
-- *************************************************
-- Utilities End
-- *************************************************


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function LoadStaticConfig()
    if globalSettings == nil then
        globalSettings = {}
        globalSettings.freeCreateTeamTimes = GetGlobalSettingsValueByKey("WuLinLunJianFreeCreateCount")         -- WuLinLunJianFreeCreateCount in Config.globalSettings
        globalSettings.maxCreateTeamTimes = GetGlobalSettingsValueByKey("WuLinLunJianMaxCreateCount")           -- WuLinLunJianMaxCreateCount in Config.globalSettings 5
        globalSettings.joinTeamCD = GetGlobalSettingsValueByKey("WuLinLunJianJoinTeamCD")                       -- WuLinLunJianJoinTeamCD in Config.globalSettings
        globalSettings.createTeamYuanbaoCost = GetGlobalSettingsValueByKey("WuLinLunJianCreateTeamCoin")        -- WuLinLunJianCreateTeamCoin in Config.globalSettings
        globalSettings.joinRequestLimit = GetGlobalSettingsValueByKey("WuLinLunApplyListMaxCount")              -- WuLinLunApplyListMaxCount in Config.globalSettings
        globalSettings.unlockLevel = GetGlobalSettingsValueByKey("WuLinLunJianUnlockLevel")                     -- WuLinLunJianUnlockLevel in Config.globalSettings
        globalSettings.joinTeamCD = globalSettings.joinTeamCD * 60
        globalSettings.refreshTargetCDInERoundInSeconds = GetGlobalSettingsValueByKey("leitaiRefreshCD")        -- leitaiRefreshCD in Config.globalSettings
    end

    if staticConfig == nil then
        local configJsonString = DataCenterGetUserArchiveObjectString("UserArchive&&wulin_lunjian_config")
        --XCLOG("OK in Wulinlunjian LoadStaticConfig .... str:" .. tostring(configJsonString))
        staticConfig = json4lua_decode(configJsonString)
        -- "wulin_lunjian_config":
        -- {
        --     "activityId": 1,
        --     "activityType": 3,
        --     "startZone": 2,
        --     "endZone": 3,
        --     "checkinStartTime": 1735693200,
        --     "checkinEndTime": 1736096399,
        --     "stage1StartTime": 1736211600,
        --     "stage1EndTime": 1736355599,
        --     "stage2StartTime": 1736384400,
        --     "stage2EndTime": 1757523599,
        --     "stage1Count": 30,
        --     "stage2Count": 100,
        --     "refreshCost": 1000,
        --     "rewardConfig": [
        --         {
        --             "rank": 1,
        --             "items": {
        --                 "101": 100,
        --                 "102": 10
        --             }
        --         },
        --         {
        --             "rank": 3,
        --             "items": {
        --                 "101": 50,
        --                 "102": 5
        --             }
        --         },
        --         {
        --             "rank": 100,
        --             "items": {
        --                 "101": 10,
        --                 "102": 1
        --             }
        --         }
        --     ]
        -- }
    end
end

function GetCurrentPhaseByServerTime()
    local serverNowTSS = DataCenterGetServerTime()
    if staticConfig.checkinStartTime < serverNowTSS and serverNowTSS < staticConfig.checkinEndTime then
        CurrentPhase = kPhaseBeginSeason
    elseif staticConfig.checkinEndTime < serverNowTSS and serverNowTSS < staticConfig.stage1StartTime then
        tssNextPhaseStart = staticConfig.stage1StartTime
        CurrentPhase = kPhaseWaiting

    elseif staticConfig.stage1StartTime < serverNowTSS and serverNowTSS < staticConfig.stage1EndTime then
        CurrentPhase = kPhaseERound
    elseif staticConfig.stage1EndTime < serverNowTSS and serverNowTSS < staticConfig.stage2StartTime then
        tssNextPhaseStart = staticConfig.stage2StartTime
        CurrentPhase = kPhaseWaiting

    elseif staticConfig.stage2StartTime < serverNowTSS and serverNowTSS < staticConfig.stage2EndTime then
        CurrentPhase = kPhaseFRound
    elseif staticConfig.stage2EndTime < serverNowTSS then
        CurrentPhase = kPhaseEndSeason
    end
    -- tssNextPhaseStart = staticConfig.stage1StartTime
    -- CurrentPhase = kPhaseWaiting
    printf("Wulinlunjian.GetCurrentPhaseByServerTime : %d serverNowTSS:%d", CurrentPhase, serverNowTSS)
end

function SwitchUILayout()
    if CurrentPhase == kPhaseBeginSeason then
        ShowBeginSeasonUI(true)
        HideERoundUI()
        HideFRoundUI()
        HideEndSeasonUI()
    elseif CurrentPhase == kPhaseERound then
        HideBeginSeasonUI()
        ShowERoundUI()
        HideFRoundUI()
        HideEndSeasonUI()
    elseif CurrentPhase == kPhaseFRound then
        HideBeginSeasonUI()
        HideERoundUI()
        ShowFRoundUI()
        HideEndSeasonUI()
    elseif CurrentPhase == kPhaseEndSeason then
        HideBeginSeasonUI()
        HideERoundUI()
        HideFRoundUI()
        ShowEndSeasonUI()

    elseif CurrentPhase == kPhaseWaiting then
        ShowBeginSeasonUI(true)
        HideERoundUI()
        HideFRoundUI()
        HideEndSeasonUI()
    end
end

function QuitWulinlunjian()
	--XCLOG("ok in QuitWulinlunjian ...")
	-- HideArenaConfirmUI()
	-- HideChallengeMainUI()
	-- HideArenaField()
	-- ClearImgViewContainer()
    DeleteTeamMemberRoles()
    DeleteFRoundTargetRoles()
    DeleteEndSeasonTeamMemberRoles()
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil, "UIMainView" )
end

function GetTeamInfo()
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getMyTeamInfo\",[]]", "OnGetTeamInfoCallBack", 0)
end

function OnGetTeamInfoCallBack(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetTeamInfoCallBack")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetTeamInfoCallBack ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end

        myInfo = tmptable.myInfo
        teamMembers = tmptable.teamMembers
        if CurrentPhase == kPhaseBeginSeason then
            RefreshTeamInfo()
            if shouldRefreshJoinRequestAfterGotTeamInfo then
                GetJoinRequests()
            end
        elseif CurrentPhase == kPhaseERound then
            if myInfo.stage == 0 then
                local messageInfo = MultiLangTable.youAreNotInERound
                ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, messageInfo, nil, nil, QuitWulinlunjian, nil, false)
                return
            else
                if (tmptable.wulinRefreshTime ~= nil) then
                    ERoundRefreshTime = tmptable.wulinRefreshTime
                end
                RefreshERoundTeamInfo()
            end
        elseif CurrentPhase == kPhaseFRound then
            if myInfo.stage == 0 then
                local messageInfo = MultiLangTable.youAreNotInFRound
                ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, messageInfo, nil, nil, QuitWulinlunjian, nil, false)
                return
            else
                SendGetFRoundTargetsRequest()
            end

        elseif CurrentPhase == kPhaseWaiting then
            local teamMemberCount = #teamMembers
            if teamMemberCount == 0 then
                local messageInfo = MultiLangTable.youAreNotInATeam
                ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, messageInfo, nil, nil, QuitWulinlunjian, nil, false)
                return
            end
            ShowWait(DoRealJobSetupTeamPanelForWaitingPhase, UIMainFrameBeginSeason_Main)
        end

    elseif ec == 43 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "今天的比武次数已用完！", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ChallengeTicketsRunOutPrompt1"), nil, nil, nil, nil, false)
    elseif ec == -2 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    elseif ec == -3 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, SendGetArenaInfoRequest, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendGetArenaInfoRequest, nil, false)
    else
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    end
end


-- 更新奖励
function SetupRewardItem()
    RankRewardListView[1].label:setText("Hạng 1:")
    RankRewardListView[2].label:setText("Hạng 2:")
    RankRewardListView[3].label:setText("Hạng 3:")
    RankRewardListView[4].label:setText("hạng 4-7:")
    RankRewardListView[5].label:setText("Hạng 8-12:")
    RankRewardListView[6].label:setText("Hạng 13-20:")

    local index = 1
    for rewardId, reward in ipairs(staticConfig.rewardConfig) do
        ItemViewCurrentX = 0
        index = 1
        if RewardItemView[KRankRewardIndex][rewardId] == nil then
            RewardItemView[KRankRewardIndex][rewardId] = {}
        end
        for k, v in pairs(reward.items) do
            if RewardItemView[KRankRewardIndex][rewardId][index] == nil then
                RewardItemView[KRankRewardIndex][rewardId][index] = AddItemViewToBaseView(RankRewardListView[rewardId].list, ItemViewCurrentX, ItemViewCurrentY, ItemViewWidth, ItemViewHight, v, k)
            else
                UpdateItemView(RewardItemView[KRankRewardIndex][rewardId][index], v, k)
            end
            index = index + 1
            ItemViewCurrentX = ItemViewCurrentX + ItemViewWidth + ItemViewCurrentOffX
            RankRewardListView[rewardId].label:setHide(false)
            RankRewardListView[rewardId].list:setHide(false)
        end
    end
end

function OnPressRewardPreviewButton()
    ShowRewardListView()
end

function OnPressCloseRewardListViewButton()
    CloseRewardListView()
end

function CloseRewardListView()
    RewardView:setHide(true)
end

function ShowRewardListView()
    RewardView:setHide(false)
end