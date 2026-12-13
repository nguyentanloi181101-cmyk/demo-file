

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


EQUIP_BASE_URL = "png/item/equip/"
GEM_BASE_URL = "png/item/gem/"
POTION_BASE_URL = "png/item/potion/"
MATERIAL_BASE_URL = "png/item/material/"

EFFECT_TYPE_BIAN_QIANG = "UI-bianqiang"
EFFECT_TYPE_LEVEL_UP = "UI-dengjitishengxg"
EFFECT_TYPE_XING_XING = "UI-xingxing"
JING_YING_GUAN_QIA_TYPE = -1
ACTIVITY_GUAN_QIA_TYPE = 4
ACTIVITY_GUAN_QIA2_TYPE = 5
ACTIVITY_GUAN_QIA3_TYPE = 6
ACTIVITY_GUAN_QIA4_TYPE = 7

DynamicImages = {}



StarLv = nil
LevelData = nil
ItemBaseData = nil
HeroBaseData = nil

GetSilver = 0
GetSoul = 0
GetXp = 0
GetHeroSoul = 0
TotalXp = 0

NewItems = nil
ItemsData = nil

NewHeros = nil
HerosData = nil

EventFlag = nil
ShowViewFlag = nil
ShowHeroFlag = nil

PlayerData = nil
TwiceAddExp = -1

CurHuiMuId = nil
DetailInfoData = nil
RewardsData = nil

GetArchiveHerosCount = 0
ArchiveHeros = nil
FriendId = nil
ShowFriendCount = 0
FriendDetailFlag = false
NeedShowHero = {}

UpFightFlag = false


UpFightData = {}

ChangeUpFightListFlag = 0
NewLevel = 0


NeedSendEndBattleData = nil
SendBattleDataEndFlag = false
LevelUpCount = 0
OldPlayerData = nil

LevelUpAddEnergy = 0
LastExp = 0

UpgradeArrowW = 0
DamageBatTotalLen = 0
DamageBarHeight = 0

FirstWin = false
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


    MainWindow:setEnable(true)
    BlackMaskImg:setHide(true)

    if (ShowHeroFlag) then
        --从展示新武侠界面跳回来
        XCLOG("ShowHeroFlag == true")
        RetainDynamicImages()
        ShowDetailFlag = false
        ShowHeroFlag = false

        return
    end

    if (ShowDetailFlag == true) then
        --显示好友武侠界面跳回来
        XCLOG("ShowDetailFlag == true")
        RetainDynamicImages()

        ShowDetailFlag = false
        return
    end


    ReleaseDynamicImages()

    XCLOG(" enter onShow")


    --显示工具条
    ShowPlatformToolsBar()
    RewardView:setHide(true)

    --登录界面已显示出来 标记位
    ShowViewFlag = true
    --隐藏提升战力界面
    HideImproveFightTip()
    onShowStart()
end


function RetainDynamicImages()

    for key, value in pairs(DynamicImages) do
        thisGroup:RetainDynamicImage(key)
        XCLOG(" thisGroup:RetainDynamicImage : " .. key)
    end
end


function ReleaseDynamicImages()

    XCLOG(" in ReleaseDynamicImages ")

    DynamicImages = nil
    DynamicImages = {}

end




function onShowStart()
    XCLOG("in  onShowStart  ")
    --接受到数据 并且 接受到战斗发的结算事件才继续
    if (ShowViewFlag ~= true or EventFlag ~= true) then
        return
    end


    --界面已显示出来  在这里向后台发送数据 （元素和论剑在收到事件后直接发）（部分结算需要界面显示出来可调后台）
    if (NeedSendEndBattleData ~= nil) then

        if (GuanQiaType ~= ACTIVITY_GUAN_QIA3_TYPE and GuanQiaType ~= ACTIVITY_GUAN_QIA4_TYPE) then
            XCLOG("NeedSendEndBattleData :  " .. NeedSendEndBattleData)
            -- 向后台发送结算数据
            sendBackEndRequest(thisGroup, NeedSendEndBattleData, "SendEnd", 1, true, false)
            NeedSendEndBattleData = nil
        else
            NeedSendEndBattleData = nil
        end
    end


    if (GuanQiaType ~= ACTIVITY_GUAN_QIA3_TYPE) then
        --显示结算顶部  普通模式下的
        NormalTopView:setHide(false)
        ActivityTopView:setHide(true)
    else
        --显示结算顶部  特殊模式下的（元素祭坛）
        NormalTopView:setHide(true)
        ActivityTopView:setHide(false)
    end


    XCLOG(" enter onShowStart")

    RewardView:setHide(false)   --把战斗结算主区域显示出来

    --重置这两个显示条件
    ShowViewFlag = false
    EventFlag = false

    --获取等级向导数据
    GetLevelGuideData()

    --清空各个view
    InitView()

    -- 经验钱币等 划入
    XCLOG("GuanQiaType : " .. tostring(GuanQiaType))
    if (GuanQiaType ~= ACTIVITY_GUAN_QIA3_TYPE) then
        --非元素神坛 滑入
        CoinShow()
        ExpPartShow()
    else
        --元素神坛，直接显示
        ActivityPartShow()
    end
    BattleInfoDelayShow()   --伤害结算的动画显示，会延迟一点
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame",true)

    --播放背景音
    PlayBGMusic()

end


-- 初始化view
function InitView()
    CoinIcon        =   MainWindow_RewardView_NormalTopView_CoinIcon
    CoinInfo        =   MainWindow_RewardView_NormalTopView_CoinInfo
    CoinNum         =   MainWindow_RewardView_NormalTopView_CoinNum
    SoulIcon        =   MainWindow_RewardView_NormalTopView_SoulIcon
    SoulInfo        =   MainWindow_RewardView_NormalTopView_SoulInfo
    SoulNum         =   MainWindow_RewardView_NormalTopView_SoulNum
    ExpBg           =   MainWindow_RewardView_NormalTopView_ExpBg
    ExpStrip        =   MainWindow_RewardView_NormalTopView_ExpStrip
    ExpIcon         =   MainWindow_RewardView_NormalTopView_ExpIcon
    ExpNum          =   MainWindow_RewardView_NormalTopView_ExpNum
    ExpNextInfo     =   MainWindow_RewardView_NormalTopView_ExpNextInfo
    ExpNextNum      =   MainWindow_RewardView_NormalTopView_ExpNextNum
    HeroIcon        =   MainWindow_RewardView_HeroIcon
    ItemIcon        =   MainWindow_RewardView_ItemIcon
    HeroContainers  =   MainWindow_RewardView_HeroContainers
    ViewBtn         =   MainWindow_ViewBtn
    ShowViewStage   =   0

    CoinIcon:setHide(true)
    CoinInfo:setHide(true)
    CoinNum:setHide(true)
    SoulIcon:setHide(true)
    SoulInfo:setHide(true)
    SoulNum:setHide(true)
    ExpBg:setHide(true)
    ExpStrip:setHide(true)
    ExpIcon:setHide(true)
    ExpNum:setHide(true)
    ExpNextInfo:setHide(true)
    ExpNextNum:setHide(true)
    HeroIcon:setHide(true)
    ItemIcon:setHide(true)
    HeroContainers:setHide(true)
    FriendView:setHide(true)
    UpFightView:setHide(true)
    FriendDetailView:setX(640)
    BackBtnView:setX(-640)
    UpgradeTipView:setHide(true)
    BattleInfoView:setHide(true)
    BattleRewardView:setHide(true)


    UpdateCoinsNum(0, 0)
    UpdateSoulNum(0, 0)
    UpdateExpNum(0, 0)
    UpdateNextExpNum(0, 0)

    UpdateActivityTongGuanNum(0,0)
    UpdateActivityStarNum(0,0)
    UpdateActivityCoinNum(0,0)
    UpdateActivitySoulNum(0,0)

    InitContainers()
    InitStripWidth()
    InitStars()


    if (QuickBattleFlag) then
        InitShowHeroOnQuickBattle()
    else
        InitShowHero()
    end


    AddItemsToList()

    RewardView:setX(0)
    FriendView:setX(640)
    FriendDetailView:setX(640)
    BattleRewardView:setX(640)

end


function onHide()
    LastWindowName = nil
    ResumeBackgroundMusic()
    NewItems = nil
    NewHeros = nil
    HerosData = nil
    UpFightFlag = false
    SendBattleDataEndFlag = false
    LevelUpCount = 0
    OldPlayerData = nil

    XCLOG(" EndBattle onHide ")
    HasOldPlayerData = false
    LastExp = 0

    GetSilver = 0
    GetSoul = 0
    GetXp = 0
    GetHeroSoul = 0
    TotalXp = 0
    thisGroup:ReleaseAllDynamicImage()


    XCLOG("ShowImproveFightFlag : " .. tostring(ShowImproveFightFlag))
    if (ShowImproveFightFlag == true) then
        ShowImproveFightTip()
    else
        CloseImproveFightTip()
    end

    ShowImproveFightFlag = false
    GuanQiaType = nil
    FirstWin = false
end

function onLoad()
    XCLOG("onLoadonLoadonLoadonLoad")
    InitUpFightData()
	GeneralInitialization()
end

function InitUpFightData()
    UpFightData    = {}
    UpFightData[1] = {}
    UpFightData[1]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_1")
    UpFightData[1]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_1")
    UpFightData[1]["openWindow"] = "SwallowHeroWindow"
    UpFightData[1]["openLevel"] = 0
    UpFightData[1]["fontColor"] = FONT_COLOR_WHITE

    UpFightData[2] = {}
    UpFightData[2]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_2")
    UpFightData[2]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_2")
    UpFightData[2]["openWindow"] = "EquipmentWindow"
    UpFightData[2]["globalSettingKey"] = "requireLevelEnterTown"
    UpFightData[2]["openLevel"] = 0
    UpFightData[2]["fontColor"] = FONT_COLOR_WHITE

    UpFightData[3] = {}
    UpFightData[3]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_3")
    UpFightData[3]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_3")
    UpFightData[3]["openWindow"] = "UpgradeHeroWindow"
    UpFightData[3]["openLevel"] = 0
    UpFightData[3]["fontColor"] = FONT_COLOR_PURPLE

    UpFightData[4] = {}
    UpFightData[4]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_4")
    UpFightData[4]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_4")
    UpFightData[4]["openWindow"] = "CallHeroWindow"
    UpFightData[4]["openLevel"] = 0
    UpFightData[4]["fontColor"] = FONT_COLOR_PURPLE

    UpFightData[5] = {}
    UpFightData[5]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_5")
    UpFightData[5]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_5")
    UpFightData[5]["openWindow"] = "SkillUpgradeWindow"
    UpFightData[5]["globalSettingKey"] = "requireLevelUpgradeSkill"
    UpFightData[5]["openLevel"] = 0
    UpFightData[5]["fontColor"] = FONT_COLOR_WHITE

    --[[UpFightData[6] = {}
    UpFightData[6]["btnText"] = "魂石修炼"
    UpFightData[6]["desc"] = "魂石修炼大幅提高英雄基础战力，每20级开启一颗魂石"
    UpFightData[6]["openWindow"] = "SoulStoneHeroWindow"
    UpFightData[6]["globalSettingKey"] = "requireLevelBuySprit"
    UpFightData[6]["openLevel"] = 0
    UpFightData[6]["fontColor"] = FONT_COLOR_PURPLE--]]

    UpFightData[6] = {}
    UpFightData[6]["btnText"] = GetMultiLang("ml_EndBattleWindow&&upFight_btn_6")
    UpFightData[6]["desc"] = GetMultiLang("ml_EndBattleWindow&&upFight_desc_6")
    UpFightData[6]["openWindow"] = "HeroTrainingWindow"
    UpFightData[6]["globalSettingKey"] = "requireLevelTraining"
    UpFightData[6]["openLevel"] = 0
    UpFightData[6]["fontColor"] = FONT_COLOR_PURPLE
end


function GeneralInitialization()

    XCLOG("GeneralInitialization 11111111")

    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LevelUpEffectView = MainWindow_LevelUpEffectView
    RewardView = MainWindow_RewardView
    FriendView = MainWindow_FriendView
    FriendViewContainer = MainWindow_FriendView_Container
    FriendDetailView = MainWindow_FriendDetailView
    PlayerView = MainWindow_FriendDetailView_PlayerView
    UpFightBtnView = MainWindow_FriendView_UpFightBtnView
    UpFightView = MainWindow_UpFightView
    UpFightEffectView = MainWindow_FriendView_UpFightBtnView_UpFightEffectView

    CardIconView = MainWindow_FriendDetailView_HerosView_CardIconView
    LeaderSkillDesc = MainWindow_FriendDetailView_HerosView_LeaderSkillDesc

    DetailLevel = MainWindow_FriendDetailView_HerosView_Level
    DetailName = MainWindow_FriendDetailView_HerosView_Name
    DetailVipView = MainWindow_FriendDetailView_HerosView_VipLevelView
    DetailArenaName = MainWindow_FriendDetailView_HerosView_OfficialStageName
    DetailBattlePoint = MainWindow_FriendDetailView_HerosView_BattlePoint
    OfficialStageToken = MainWindow_FriendDetailView_HerosView_OfficialStageToken

    LeaderSkillQualityIcon = MainWindow_FriendDetailView_HerosView_LeaderSkillQualityIcon

    BackBtnView = MainWindow_BackBtnView
    HuimuName = MainWindow_RewardView_NormalTopView_Info1
    GuanqiaName = MainWindow_RewardView_NormalTopView_Info2
    BackBtnDesc = MainWindow_BackBtnView_DescriptionInfo
    NormalTopView = MainWindow_RewardView_NormalTopView
    ActivityTopView = MainWindow_RewardView_ActivityTopView
    ActivityTongGuanValueLabel = MainWindow_RewardView_ActivityTopView_TongGuanValueLabel
    ActivityStarValueLabel = MainWindow_RewardView_ActivityTopView_StarValueLabel
    ActivityCoinValueLabel = MainWindow_RewardView_ActivityTopView_CoinValueLabel
    ActivitySoulValueLabel = MainWindow_RewardView_ActivityTopView_SoulValueLabel


    UpgradeTipView = MainWindow_UpgradeTipView
    LevelUpLabel = MainWindow_UpgradeTipView_LevelUpLabel
    LevelUpLabelArrow = MainWindow_UpgradeTipView_LevelUpLabelArrow
    LevelUpLabel2 = MainWindow_UpgradeTipView_LevelUpLabel2
    EnergyUpLabel = MainWindow_UpgradeTipView_EnergyUpLabel
    EnergyUpLabelArrow = MainWindow_UpgradeTipView_EnergyUpLabelArrow
    EnergyUpLabel2 = MainWindow_UpgradeTipView_EnergyUpLabel2
    CardLimitUpLabel = MainWindow_UpgradeTipView_CardLimitUpLabel
    CardLimitUpLabelArrow = MainWindow_UpgradeTipView_CardLimitUpLabelArrow
    CardLimitUpLabel2 = MainWindow_UpgradeTipView_CardLimitUpLabel2
    EquipLimitUpLabel = MainWindow_UpgradeTipView_EquipLimitUpLabel
    EquipLimitUpLabelArrow = MainWindow_UpgradeTipView_EquipLimitUpLabelArrow
    EquipLimitUpLabel2 = MainWindow_UpgradeTipView_EquipLimitUpLabel2
    CanBattleHeroLabel = MainWindow_UpgradeTipView_CanBattleHeroLabel
    CanBattleHeroLabelArrow = MainWindow_UpgradeTipView_CanBattleHeroLabelArrow
    CanBattleHeroLabel2 = MainWindow_UpgradeTipView_CanBattleHeroLabel2
    CanBattleHeroInfo = MainWindow_UpgradeTipView_Info5

    HeroSoulView = MainWindow_RewardView_NormalTopView_HeroSoulView
    HeroSoulIcon = MainWindow_RewardView_NormalTopView_HeroSoulView_HeroSoulIcon
    HeroSoulInfo = MainWindow_RewardView_NormalTopView_HeroSoulView_HeroSoulInfo
    HeroSoulNum = MainWindow_RewardView_NormalTopView_HeroSoulView_HeroSoulNum

    BattleInfoView = MainWindow_RewardView_BattleInfoView
    BattleRewardView = MainWindow_RewardView_BattleRewardView
    ItemContainers = MainWindow_RewardView_BattleRewardView_ItemContainers


    BattleSubViews = {}
    BattleSubViews[1] = MainWindow_RewardView_BattleInfoView_SubView1
    BattleSubViews[2] = MainWindow_RewardView_BattleInfoView_SubView2
    BattleSubViews[3] = MainWindow_RewardView_BattleInfoView_SubView3
    BattleSubViews[4] = MainWindow_RewardView_BattleInfoView_SubView4
    BattleSubViews[5] = MainWindow_RewardView_BattleInfoView_SubView5
    BattleSubViews[6] = MainWindow_RewardView_BattleInfoView_SubView6

    SubViewElementIcons = {}
    SubViewElementIcons[1] = MainWindow_RewardView_BattleInfoView_SubView1_ElementIcon
    SubViewElementIcons[2] = MainWindow_RewardView_BattleInfoView_SubView2_ElementIcon
    SubViewElementIcons[3] = MainWindow_RewardView_BattleInfoView_SubView3_ElementIcon
    SubViewElementIcons[4] = MainWindow_RewardView_BattleInfoView_SubView4_ElementIcon
    SubViewElementIcons[5] = MainWindow_RewardView_BattleInfoView_SubView5_ElementIcon
    SubViewElementIcons[6] = MainWindow_RewardView_BattleInfoView_SubView6_ElementIcon

    SubViewHeroNameS = {}
    SubViewHeroNameS[1] = MainWindow_RewardView_BattleInfoView_SubView1_HeroName
    SubViewHeroNameS[2] = MainWindow_RewardView_BattleInfoView_SubView2_HeroName
    SubViewHeroNameS[3] = MainWindow_RewardView_BattleInfoView_SubView3_HeroName
    SubViewHeroNameS[4] = MainWindow_RewardView_BattleInfoView_SubView4_HeroName
    SubViewHeroNameS[5] = MainWindow_RewardView_BattleInfoView_SubView5_HeroName
    SubViewHeroNameS[6] = MainWindow_RewardView_BattleInfoView_SubView6_HeroName

    SubViewDamageBars = {}
    SubViewDamageBars[1] = MainWindow_RewardView_BattleInfoView_SubView1_DamagePointBar
    SubViewDamageBars[2] = MainWindow_RewardView_BattleInfoView_SubView2_DamagePointBar
    SubViewDamageBars[3] = MainWindow_RewardView_BattleInfoView_SubView3_DamagePointBar
    SubViewDamageBars[4] = MainWindow_RewardView_BattleInfoView_SubView4_DamagePointBar
    SubViewDamageBars[5] = MainWindow_RewardView_BattleInfoView_SubView5_DamagePointBar
    SubViewDamageBars[6] = MainWindow_RewardView_BattleInfoView_SubView6_DamagePointBar

    SubViewDamageBarsBg = {}
    SubViewDamageBarsBg[1] = MainWindow_RewardView_BattleInfoView_SubView1_DamagePointBg
    SubViewDamageBarsBg[2] = MainWindow_RewardView_BattleInfoView_SubView2_DamagePointBg
    SubViewDamageBarsBg[3] = MainWindow_RewardView_BattleInfoView_SubView3_DamagePointBg
    SubViewDamageBarsBg[4] = MainWindow_RewardView_BattleInfoView_SubView4_DamagePointBg
    SubViewDamageBarsBg[5] = MainWindow_RewardView_BattleInfoView_SubView5_DamagePointBg
    SubViewDamageBarsBg[6] = MainWindow_RewardView_BattleInfoView_SubView6_DamagePointBg

    SubViewDamageNums = {}
    SubViewDamageNums[1] = MainWindow_RewardView_BattleInfoView_SubView1_DamagePointNum
    SubViewDamageNums[2] = MainWindow_RewardView_BattleInfoView_SubView2_DamagePointNum
    SubViewDamageNums[3] = MainWindow_RewardView_BattleInfoView_SubView3_DamagePointNum
    SubViewDamageNums[4] = MainWindow_RewardView_BattleInfoView_SubView4_DamagePointNum
    SubViewDamageNums[5] = MainWindow_RewardView_BattleInfoView_SubView5_DamagePointNum
    SubViewDamageNums[6] = MainWindow_RewardView_BattleInfoView_SubView6_DamagePointNum

    BlackMaskImg = MainWindow_BlackMaskImg



    DamageBatTotalLen = SubViewDamageBars[1]:getWidth()
    DamageBarHeight = SubViewDamageBars[1]:getHeight()
    XCLOG("DamageBatTotalLen : " .. DamageBatTotalLen)
    XCLOG("DamageBarHeight : " .. DamageBarHeight)

    UpFightEffectView:setTouchEnable(0)


    UpgradeArrowW = LevelUpLabelArrow:getWidth()


    RightPart = MainWindow_UpFightView_RightPart
    MainWindow_UpFightView_ContinueLabel:setEnable(false)
    MainWindow_UpgradeTipView_OkLabel:setEnable(false)

    local json = DataCenterGetUserArchiveObjectString("global_setting&&maxUserLevel")
    local maxLvData = json4lua_decode(json)
    --最大玩家等级
    MaxUserLevel = tonumber(maxLvData.value)

    local jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&levelUpAddEnergy")
    XCLOG("<>1<>")
    local levelUpAddEnergyData = json4lua_decode(jsonStr)
    --升级增加的体力
    LevelUpAddEnergy = levelUpAddEnergyData.value
    XCLOG("<>1<>")

    CurChannelID = getConfig("channel")
    if IsYNPlatformChannel() then
        for i = 1, 6 do
            SubViewDamageBars[i]:setHide(true)
            SubViewDamageBarsBg[i]:setHide(true)
        end
    end

    InitXmlAllText()

    --我要变强
    AddUpFightView()
    --我要变强特效
    AddUpFightEffect()
    --我要变强开启等级
    SetOpenLevel()

    TimerInitialization()
    InitCheckResourcePanelView()        --初始化资源包下载提示面板 
end

function InitXmlAllText( )
    MainWindow_RewardView_NormalTopView_ExpNextInfo:setText(GetMultiLang("ml_EndBattleWindow&&nextLeveldistance"))
    MainWindow_RewardView_NormalTopView_CoinInfo:setText(GetMultiLang("ml_EndBattleWindow&&getSilver"))
    MainWindow_RewardView_NormalTopView_SoulInfo:setText(GetMultiLang("ml_EndBattleWindow&&getFood"))
    MainWindow_RewardView_NormalTopView_HeroSoulView_HeroSoulInfo:setText(GetMultiLang("ml_EndBattleWindow&&getHeroSoul"))
    MainWindow_RewardView_ActivityTopView_TongGuanInfo:setText(GetMultiLang("ml_EndBattleWindow&&challenge"))
    MainWindow_RewardView_ActivityTopView_StarInfo:setText(GetMultiLang("ml_EndBattleWindow&&getAppraise"))
    MainWindow_RewardView_ActivityTopView_CoinInfo:setText(GetMultiLang("ml_EndBattleWindow&&getSilver"))
    MainWindow_RewardView_ActivityTopView_SoulInfo:setText(GetMultiLang("ml_EndBattleWindow&&getFood"))
    MainWindow_UpgradeTipView_Info1:setText(GetMultiLang("ml_EndBattleWindow&&playerLevel") .. "          ")
    MainWindow_UpgradeTipView_Info2:setText(GetMultiLang("ml_EndBattleWindow&&curEnergy") .. "          ")
    MainWindow_UpgradeTipView_Info3:setText(GetMultiLang("ml_EndBattleWindow&&cardLevelMaxLimit") .. "   ")
    MainWindow_UpgradeTipView_Info4:setText(GetMultiLang("ml_EndBattleWindow&&equipStrengthenLimit") .. "   ")
    MainWindow_UpgradeTipView_Info5:setText(GetMultiLang("ml_EndBattleWindow&&canBattleNum") .. " ")
    MainWindow_UpgradeTipView_OkLabel:setText(GetMultiLang("ml_GeneralLang&&ok"))
    MainWindow_FriendView_Info1:setText(GetMultiLang("ml_EndBattleWindow&&checkAddFriendTip1"))
    MainWindow_FriendView_Info2:setText(GetMultiLang("ml_EndBattleWindow&&checkAddFriendTip2"))
    MainWindow_FriendDetailView_HerosView_BattlePointLabel:setText(GetMultiLang("ml_EndBattleWindow&&fightPoint"))
    MainWindow_RewardView_ActivityTopView_TongGuanInfo2:setText(GetMultiLang("ml_EndBattleWindow&&guan"))
end


--提升战力面板 用到的数据
function SetOpenLevel()

    local json = nil
    local tmpInfo = nil
    local len = #UpFightData
    for i=1, len do

        if (UpFightData[i].globalSettingKey ~= nil) then
            json = DataCenterGetUserArchiveObjectString( "global_setting&&" .. UpFightData[i].globalSettingKey)
            tmpInfo = json4lua_decode( json )
            UpFightData[i].openLevel = tmpInfo.value
        end
    end

end


--添加提升战力 一条 到 list
function AddUpFightView()

    local listBgWidth = 519
    local listBgHeight = 82
    local gapX = 10
    local gapY = 10

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 60
    local itemOffsetY  = 0
    local xNum = 1

    RightPart:deleteAllSubView()


    local arr = UpFightData -- ChangeArrData(data)

    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneUpFightItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 60
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end
    RightPart:setSize(RightPart:getWidth(), RightPart:getHeight())

end

--添加提升战力特效
function AddUpFightEffect()

    Addeffect(UpFightEffectView, EFFECT_TYPE_BIAN_QIANG, -1, "effect", "SpritEffectEnd", false, -1, 11, 1)

end


--添加一个提升战力item
function AddOneUpFightItem(ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, data)
    local AlignCenter = 2
    local LevelFontType = "Default-24"
    local LevelCostFontSize = 24
    local LevelFontColor = "ffffffff"

    local LevelFontType2 = "Default-20"
    local LevelCostFontSize2 = 20

    local baseview = AddView( RightPart, "itemContainer" .. key,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/generalBackground/end_battle_list_bg.png")

    local btnView = AddView( baseview, "btn" .. key,  6,  8,  150,  69, false, false )

	AddButtonView( btnView, key, 0, 0,  150,  69, "OnAcceptClicked", LevelFontType, LevelCostFontSize, LevelFontColor, false, data.btnText, "png/ui/generalButtons/blue_empty_btn.png", "png/ui/generalButtons/blue_empty_btn_on.png")


    data.linkBtn = btnView

    data.richText = AddRichTextView( baseview, "tipInfo", 162, 5, 347, 72, true,LevelFontType2, LevelCostFontSize2, data.fontColor, false, data.desc)

    if (data.baseview == nil) then
        data.baseview = baseview

        data.px = ItemOffsetX
        data.py = ListRowY
    end

end

--点击提升战力按钮
function OnAcceptClicked(btn)

    local index = tonumber( btn:getTag() )
    LastWindowName = UpFightData[index].openWindow

    BackHomeView2()

end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


AllGuanQiaCompFlag = false
ElementBattleIndex = 0
function onEvent(msgid, is)

    if msgid == EVENT_BATTLE_SEND_BATTLEWIN_INFO or msgid == EVENT_BATTLE_SEND_BATTLEWIN_INFO_2 or msgid == EVENT_BATTLE_SEND_BATTLEWIN_INFO_LUN_JIAN then
        XCLOG("in EVENT_BATTLE_SEND_BATTLEWIN_INFO")
        --获得结算数据
        QuickBattleFlag = false

        CurBattleId = is:readUTF8()                 --关卡ID
        StarLv = is:readInt()                       --星星数
        local jsonStr = is:readUTF8()               --奖励数据
        FriendId = is:readUTF8()                    --好友
        local useItemStr = is:readUTF8()            --用掉物品
        local reviveTimes = is:readInt()
        local battleInfoStr = is:readUTF8()         --我方武侠伤害值
        local friendBattleInfoStr = is:readUTF8()   --好友武侠伤害值

        if (msgid == EVENT_BATTLE_SEND_BATTLEWIN_INFO_2) then
            AllGuanQiaCompFlag = is:readBool()          --元素神坛类型关卡 是否完成
            ElementBattleIndex = is:readInt()

        else

        end

        XCLOG("useItemStr _____ "  .. useItemStr)
        XCLOG("battleInfoStr ____ " .. battleInfoStr)
        XCLOG("friendBattleInfoStr ____ " .. friendBattleInfoStr)

        local useItemData = json4lua_decode(useItemStr)
         SendUseItem = GetUseItemData(useItemData.Item, useItemData.ItemNum)


         --小于5级 不显示添加好友信息
        local playerLevel = GetDataCenterInfoTool("UserArchive&&player_info", "level")
        if (playerLevel <= 5) then
            FriendId = nil
        end


        XCLOG("jsonStr ___  " .. jsonStr)

        --设置武侠伤害数据
        SetBattleInfoValue(battleInfoStr, friendBattleInfoStr)
        --奖励数据
        RewardsData = json4lua_decode(jsonStr)

        jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data")
        OldCardList = json4lua_decode(jsonStr)
        if (OldCardList == nil) then
            OldCardList = {}
        end

        SendFlag = false
        GetArchiveHerosCount = 0
        ShowFriendCount = 0


        if (msgid == EVENT_BATTLE_SEND_BATTLEWIN_INFO_LUN_JIAN) then
            --CurBattleId = GetDataCenterInfoTool("UserArchive&&lunjian_mission", "currLevel")
            --发送轮奸数据
            SetLunJianData()
        else
            --发送普通关卡结算数据
            SetData()
        end

        XCLOG("SendItems _____  " .. json4lua_encode(SendItems))
        XCLOG("SendUseItem ____ " .. json4lua_encode(SendUseItem))

        GetNewGuideStep()
        local newXp = PlayerData.xp + GetXp
        NewLevel = DataCenterUserExp2Level(newXp)


        --先后台发送数据
        
        if (GuanQiaType == ACTIVITY_GUAN_QIA3_TYPE) then
            --元素神坛
            if (AllGuanQiaCompFlag == false) then

                if (SendUseItem == nil) then
                    SendUseItem = {}
                end

                local DataTable = {}
                DataTable[1] = "Battle.ElementMissionClear"
                DataTable[2] = {ElementBattleIndex, "0", SendUseItem, SendItems, reviveTimes, {}}
                NeedSendEndBattleData = json4lua_encode( DataTable )
                XCLOG( "Json For Send : " .. NeedSendEndBattleData )
                sendBackEndRequest(thisGroup, NeedSendEndBattleData, "ActivitySendEnd", 1, true, false)
                -- return
            else
                GetArchiveHeros()
                SendBattleDataEndFlag = true
            end
             EventFlag = true
            onShowStart()
            return
        end

        XCLOG( "GuanQiaType : ")
        if (GuanQiaType == ACTIVITY_GUAN_QIA4_TYPE) then
            --华山论剑
            local DataTable = {}
            DataTable[1] = "Battle.endLunjianBattle"
            DataTable[2] = {CurBattleId, 1, SendUseItem}
            NeedSendEndBattleData = json4lua_encode( DataTable )
            XCLOG( "Json For Send : " .. NeedSendEndBattleData )
            sendBackEndRequest(thisGroup, NeedSendEndBattleData, "LunJianSendEnd", 1, true, false)
            NeedSendEndBattleData=nil

            EventFlag = true
            onShowStart()
            return
        end

        XCLOG( "EVENT_BATTLE_SEND_BATTLEWIN_INFO or EVENT_BATTLE_SEND_BATTLEWIN_INFO_2 or EVENT_BATTLE_SEND_BATTLEWIN_INFO_LUN_JIAN GuanQiaType : " .. tostring(GuanQiaType) )
        XCLOG( "OnEvent Battle.endMissionBattle")
        local DataTable = {}
        DataTable[1] = "Battle.endMissionBattle"
        DataTable[2] = {CurBattleId, StarLv, SendUseItem, SendItems, reviveTimes, {}}
        if (CheckSendNewGuideEvent(NewLevel)) then
            RequestBackEndToRecordNewGuideStep( DataTable )
        end
        NeedSendEndBattleData = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. NeedSendEndBattleData )
       sendBackEndRequest(thisGroup, NeedSendEndBattleData, "SendEnd", 1, true, false)
       NeedSendEndBattleData=nil

        EventFlag = true
        onShowStart()


    elseif msgid == EVENT_SHOW_HERO_END then

        local ShowEndHero = is:readUTF8()


    elseif msgid == EVENT_CHECK_NEXT_NEW_HERO then

        CheckNextNewHero()


    elseif msgid == EVENT_ON_SAODANG_COMPLETE then

        QuickBattleFlag = true

        CurBattleId = is:readUTF8()
        local jsonStr = is:readUTF8()
        local count = is:readInt()



        RewardsData = json4lua_decode(jsonStr)
        XCLOG("EVENT_ON_SAODANG_COMPLETE  data __  " .. jsonStr)

        SetBattleInfoValue()

        if (RewardsData.item_shop ~= nil and RewardsData.item_shop ~= false) then
            XCLOG("RewardsData.item_shop ~= nil and RewardsData.item_shop ~= false")
            XCLOG( "EVENT_ON_SAODANG_COMPLETE ItemShopFlag change to true")
            ItemShopFlag = true

            local writeJson = json4lua_encode( RewardsData.item_shop.item_shop )
            DataCenterUpdateUserArchiveObject("UserArchive&&item_shop", writeJson)

            local bos1 = ByteArrayOutputStream()
            bos1:writeBool(false)
            local bis1 = OutputStreamToInputStream( bos1 )
            sendEvent(EVENT_SHOW_JUNIOR_MARKET_BUTTON, bis1, "HomeWindow", true)


        end

        SendBattleDataEndFlag = true
        ShowUpgradeTip()

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
        PlayerData = json4lua_decode(jsonStr)

        GetNewGuideStep()
        if (CheckSendNewGuideEvent(PlayerData.level)) then
            RequestBackEndToRecordNewGuideStep2( DataTable )
        end


        SendFlag = false
        GetArchiveHerosCount = 0

        CurNewCards = RewardsData.cards
        GetArchiveHeros()

        SetQuickBattleData(count)
        EventFlag = true
        onShowStart()
        
        
	

    elseif msgid == EVENT_GET_CARD_LIST_NOW then

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data")
        OldCardList = json4lua_decode(jsonStr)
        if (OldCardList == nil) then
            OldCardList = {}
        end

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
        
    elseif msgid == EVENT_ON_MINGJIANG_SAODANG_COMPLETE then

        QuickBattleFlag = true

        local countArrStr = is:readUTF8()
        
        local jsonStr = is:readUTF8()

		XCLOG("countArrStr  : " .. tostring(countArrStr))
		XCLOG("jsonStr  : " .. tostring(jsonStr))

        local countArr = json4lua_decode(countArrStr)
        RewardsData = json4lua_decode(jsonStr)
        XCLOG("EVENT_ON_MINGJIANG_SAODANG_COMPLETE  data __  " .. jsonStr)

        SetBattleInfoValue()

        if (RewardsData.item_shop ~= nil and RewardsData.item_shop ~= false) then
            XCLOG("RewardsData.item_shop ~= nil and RewardsData.item_shop ~= false")
            XCLOG( "EVENT_ON_MINGJIANG_SAODANG_COMPLETE ItemShopFlag change to true ")
            ItemShopFlag = true

            local writeJson = json4lua_encode( RewardsData.item_shop.item_shop )
            DataCenterUpdateUserArchiveObject("UserArchive&&item_shop", writeJson)

            local bos1 = ByteArrayOutputStream()
            bos1:writeBool(false)
            local bis1 = OutputStreamToInputStream( bos1 )
            sendEvent(EVENT_SHOW_JUNIOR_MARKET_BUTTON, bis1, "HomeWindow", true)


        end

        SendBattleDataEndFlag = true
        ShowUpgradeTip()

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
        PlayerData = json4lua_decode(jsonStr)

        GetNewGuideStep()
        if (CheckSendNewGuideEvent(PlayerData.level)) then
            RequestBackEndToRecordNewGuideStep2( DataTable )
        end


        SendFlag = false
        GetArchiveHerosCount = 0

        CurNewCards = RewardsData.cards
        GetArchiveHeros()

        SetQuickBattleData(1, countArr)
        EventFlag = true
        onShowStart()

    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
        -- 人物资源包下载完毕
        OnDownLoadResourceComplete()

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG( "Receive event EVENT_GAME_LOG_OUT")
        ResetResourceDownloadInfo()
    elseif msgid == EVENT_SHOW_FIRST_WIN then
        FirstWin = is:readBool()
    end

end


--元素神坛接口  回调
function ActivitySendEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "ActivitySendEnd  str : " .. str )
    XCLOG( "ActivitySendEnd  ec : " .. ec)

    if (ec == 0) then

        XCLOG("CurGuanQiaNum : " .. tostring(CurGuanQiaNum))
        XCLOG("StarLv : " .. tostring(StarLv))

        DataCenterUpdateUserArchiveObject("UserArchive&&element_mission&&maxStarNum", StarLv)
        DataCenterUpdateUserArchiveObject("UserArchive&&element_mission&&maxMission", CurGuanQiaNum)

        local currTypeIndex = GetCurrentDayBattleElementByServerTime()

        local bestMissionNum = GetDataCenterInfoTool("UserArchive&&element_mission&&data&&" .. currTypeIndex .. "&&missionNum" )
        if (bestMissionNum == nil or bestMissionNum < CurGuanQiaNum) then
            DataCenterUpdateUserArchiveObject("UserArchive&&element_mission&&data&&" .. currTypeIndex .. "&&missionNum", CurGuanQiaNum)
        end

        XCLOG(GetDataCenterInfoTool("UserArchive&&element_mission&&maxStarNum"))
        XCLOG(GetDataCenterInfoTool("UserArchive&&element_mission&&maxMission"))

        GetArchiveHeros()
        SendBattleDataEndFlag = true
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&linkFail"), GetMultiLang("ml_EndBattleWindow&&relink"), nil, ResendData2, nil, false)
    end

    MainWindow:setEnable(true)

end

--元素神坛算接口  重新调用
function ResendData2()

    local DataTable = {}
    DataTable[1] = "Battle.ElementMissionClear"
    DataTable[2] = {ElementBattleIndex, "0", SendUseItem, SendItems, {}, {}}
    NeedSendEndBattleData = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. NeedSendEndBattleData )
    sendBackEndRequest(thisGroup, NeedSendEndBattleData, "ActivitySendEnd", 1, true, false)

end

--论剑接口  回调
function LunJianSendEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "LunJianSendEnd  str : " .. str )
    XCLOG( "LunJianSendEnd  ec : " .. ec)

    if (ec == 0) then

        XCLOG("<>2<>")
        local tmpTable = json4lua_decode(str)
        local lunjianData = tmpTable.lunjian
        XCLOG("<>2<>")
        if (lunjianData ~= nil) then
            DataCenterUpdateUserArchiveObject("UserArchive&&lunjian_mission", json4lua_encode(lunjianData))
        end

        GetArchiveHeros()
        SendBattleDataEndFlag = true

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&linkFail"), GetMultiLang("ml_EndBattleWindow&&relink"), nil, ResendData3, nil, false)
    end

    MainWindow:setEnable(true)

end

--论剑接口  重新调用
function ResendData3()

    local DataTable = {}
    DataTable[1] = "Battle.endLunjianBattle"
    DataTable[2] = {CurBattleId}
    NeedSendEndBattleData = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. NeedSendEndBattleData )
    sendBackEndRequest(thisGroup, NeedSendEndBattleData, "LunJianSendEnd", 1, true, false)

end


ItemShopFlag = false
--普通pve 结算接口  回调
function SendEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "SendEnd  str : " .. str )
    XCLOG( "SendEnd  ec : " .. ec)

    if (ec == 0) then

        XCLOG("<>3<>")
        local tmpTable = json4lua_decode(str)
        CurNewCards = tmpTable.cards
        XCLOG("<>3<>")
        GetArchiveHeros()

        local tmpFlag = false
        local tmpTable = json4lua_decode(str)
        for key, value in pairs(tmpTable.help_friends) do
            tmpFlag = true
            break
        end
        --刷新助阵好友
        if (tmpFlag) then

            local writeJson = json4lua_encode( tmpTable.help_friends )
            DataCenterUpdateUserArchiveObject("UserArchive&&help_friends", writeJson)

            sendEvent(EVENT_REFRESH_HELPER_INFO, nil, "SelectPartnerWindow")
        end

        --神秘商店数据
        if (tmpTable.item_shop ~= nil and tmpTable.item_shop ~= false) then
            XCLOG( "SendEnd ItemShopFlag change to true")
            ItemShopFlag = true

            local writeJson = json4lua_encode( tmpTable.item_shop.item_shop )
            DataCenterUpdateUserArchiveObject("UserArchive&&item_shop", writeJson)

            local bos1 = ByteArrayOutputStream()
            bos1:writeBool(false)
            local bis1 = OutputStreamToInputStream( bos1 )
            sendEvent(EVENT_SHOW_JUNIOR_MARKET_BUTTON, bis1, "HomeWindow", true)

        end

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
        local tmpPlayerData = json4lua_decode(jsonStr)

        --暂时废弃 永远false
        if (CheckShowUpFightBtn(tmpPlayerData) == true) then
            UpFightBtnView:setHide(false)
            RefreshUpFightBtn(tmpPlayerData)
        else
            UpFightBtnView:setHide(true)
        end

        SendBattleDataEndFlag = true
        ShowUpgradeTip()

        GetFriendData()
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&linkFail"), GetMultiLang("ml_EndBattleWindow&&relink"), nil, ResendData, nil, false)
    end

end

--普通pve 结算接口  重调
function ResendData()
    XCLOG( " ResendData Battle.endMissionBattle")
    local DataTable = {}
    DataTable[1] = "Battle.endMissionBattle"
    DataTable[2] = {CurBattleId, StarLv, {}, SendItems, {}}
    if (CheckSendNewGuideEvent(NewLevel)) then
        RequestBackEndToRecordNewGuideStep( DataTable )
    end
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendEnd", 1, true, false)

end


--检测新武侠 图鉴没有并且是蓝色以上武侠
function GetArchiveHeros()
    XCLOG( "Enter GetArchiveHeros GetArchiveHerosCount : " .. GetArchiveHerosCount )
    GetArchiveHerosCount = GetArchiveHerosCount + 1

    if (GetArchiveHerosCount >= 2) then


        ArchiveHeros = {}
        local len = #NeedShowHero
        XCLOG("#NeedShowHero  ___  " .. len)

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
        local userCard = json4lua_decode(jsonStr)

        if (CurNewCards == nil) then
            CurNewCards = {}
        end

        local tempTable = {}
        XCLOG("NeedShowHero  >>>>>  " .. json4lua_encode(NeedShowHero))
        XCLOG("CurNewCards  >>>>> " .. json4lua_encode(CurNewCards))
        for key, value in pairs(CurNewCards) do

            for i=1, len do
                if (value.cardId == NeedShowHero[i] and tempTable[NeedShowHero[i]] == nil) then
                 XCLOG("value.cardId  >>>>> " .. value.cardId)
                 XCLOG("NeedShowHero[i]  >>>>> " .. NeedShowHero[i])
                    table.insert(ArchiveHeros, value.id)
                    tempTable[NeedShowHero[i]] = true
                    break
                end

            end

            userCard[key] = value
        end

        local writeJson = json4lua_encode( userCard )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", writeJson)

        SendFlag = true
        XCLOG("ArchiveHeros  >>>>>  " .. json4lua_encode(ArchiveHeros))
        CheckNewHero()
        -- ArchiveHeros = {1001}
    end
end


--设置扫到结算数据
function SetQuickBattleData(times, guanqianArr)

    if (times == nil) then
        times = 1
    end

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission")
    local userMission = nil
    if (jsonStr ~= nil) then
        userMission = json4lua_decode( jsonStr )
    end
    if (userMission == nil) then
        userMission = {}
    end

    XCLOG("userMission : " .. tostring(json4lua_encode(userMission)))
    XCLOG("guanqianArr : " .. tostring(json4lua_encode(guanqianArr)))

    if (guanqianArr ~= nil) then
        local len = #guanqianArr
        for i=1, len do
            CurBattleId =  tostring(guanqianArr[i])
            StarLv = userMission.data[CurBattleId].starLv
            userMission.data[CurBattleId].count = userMission.data[CurBattleId].count + times
        end

    else

        StarLv = userMission.data[CurBattleId].starLv
        userMission.data[CurBattleId].count = userMission.data[CurBattleId].count + times
    end


    local writeJson = json4lua_encode( userMission )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_mission", writeJson)


    jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. CurBattleId)
    local guanqiaData = json4lua_decode(jsonStr)

    jsonStr = DataCenterGetUserArchiveObjectString("map_huimu&&" .. guanqiaData.HuiMuID)
    local huimuData = json4lua_decode(jsonStr)

    HuimuName:setText(huimuData.name)
    GuanqiaName:setText(guanqiaData.name)

    CurHuiMuId = tostring(guanqiaData.HuiMuID)

    GuanQiaType = guanqiaData.type
    XCLOG("GuanQiaType : " .. tostring(GuanQiaType))

    local tmpNum = RewardsData.items["31"]
    if (tmpNum ~= nil) then
        GetXp = tmpNum
    end

    tmpNum = RewardsData.items["1"]
    if (tmpNum ~= nil) then
        GetSilver = tmpNum
    end

    tmpNum = RewardsData.items["11"]
    if (tmpNum ~= nil) then
        GetSoul = tmpNum
    end

    tmpNum = guanqiaData.rewards["61"]
    if (tmpNum ~= nil and tmpNum > 0 ) then
        GetHeroSoul = tmpNum
        HeroSoulView:setHide(false)
    else
        HeroSoulView:setHide(true)
    end



    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode(jsonStr)


    local newLv = PlayerData.level
    PlayerData.xp = PlayerData.xp - GetXp
    PlayerData.level = DataCenterUserExp2Level(PlayerData.xp)

    PlayerData.energy = PlayerData.energy - (newLv - PlayerData.level) * LevelUpAddEnergy

    if PlayerData.level >= MaxUserLevel then
        TotalXp = 0
    else
        TotalXp = GetLevelDataByKey(PlayerData.level+1).xp - GetLevelDataByKey(PlayerData.level).xp
    end


    NewItems = GetNewItemsOnQuickBattile(RewardsData.items)

    SetItemData()

    -- NewHeros = GetNewHerosOnQuickBattile()  -- GetNewHerosData(RewardsData.Card, RewardsData.CardNum)
    SetHeroDataOnQuickBattle(RewardsData.cards)

end



--获取新的的物品 转换格式
function GetNewItemsOnQuickBattile(items)

    local tempTable = {}
    for key, value in pairs(items) do
        if (tonumber(key) > 100) then

            local tempData = {}
            tempData["id"] = key
            tempData["count"] = value

            table.insert(tempTable, tempData)
        end

    end

    return tempTable
end


--获取新的武侠 转换格式
function SetHeroDataOnQuickBattle(cards)
    HerosData = {}
    local index = 1

    if (cards ~= nil) then
        for key, value in pairs(cards) do
            HerosData[index] = GetCardBaseDataBykey(value.cardId)
            HerosData[index].archiveId = index

            index = index + 1
        end
    end


end


GuanQiaType = nil
--设置结算数据
function SetData()
    --设置关卡星级
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission")
    local userMission
    if (jsonStr ~= nil) then
        userMission = json4lua_decode( jsonStr )
    end
    if (userMission.data[CurBattleId] == nil) then

        userMission.data[CurBattleId] = {["starLv"]=0, ["count"]=0}
    end

    local userMissionStarLv = userMission.data[CurBattleId].starLv
    if (userMissionStarLv == 0 or userMissionStarLv == nil) then
        NewGuanqiaFlag = true
    end

    local oldStar = userMission.data[CurBattleId].starLv
    if oldStar == nil then
        oldStar = 0
    end
    
    if (StarLv > oldStar) then
        userMission.data[CurBattleId].starLv = StarLv
    end

    userMission.data[CurBattleId].count = userMission.data[CurBattleId].count + 1


    local writeJson = json4lua_encode( userMission )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_mission", writeJson)

    XCLOG("CurBattleId : " .. tostring(CurBattleId))

    jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. CurBattleId)
    local guanqiaData = json4lua_decode(jsonStr)

    jsonStr = DataCenterGetUserArchiveObjectString("map_huimu&&" .. guanqiaData.HuiMuID)
    local huimuData = json4lua_decode(jsonStr)

    local missionsLen = #huimuData.missions
    if (huimuData.missions[missionsLen] == tonumber(CurBattleId) and guanqiaData.type ~= JING_YING_GUAN_QIA_TYPE
    and guanqiaData.type ~= ACTIVITY_GUAN_QIA_TYPE and guanqiaData.type ~= ACTIVITY_GUAN_QIA2_TYPE
    and guanqiaData.type ~= ACTIVITY_GUAN_QIA3_TYPE and guanqiaData.type ~= ACTIVITY_GUAN_QIA4_TYPE) then
        LastGuanqiaFlag = true
    end



    HuimuName:setText(huimuData.name)
    GuanqiaName:setText(guanqiaData.name)

    CurHuiMuId = tostring(guanqiaData.HuiMuID)
    GuanQiaType = guanqiaData.type

    --获得的经验
    local tmpXp = guanqiaData.rewards["31"]
    if (tmpXp ~= nil) then
        GetXp = tonumber(tmpXp.value)
    end


    local guanQiaRewardsArr = GetGuanQiaRewards(CurBattleId)
    XCLOG("guanQiaRewardsArr : " .. tostring( json4lua_encode(guanQiaRewardsArr) ))
    local guanQiaRewardsData = GetAllGuanQiaRewards(guanQiaRewardsArr)
    XCLOG("guanQiaRewardsData : " .. tostring( json4lua_encode(guanQiaRewardsData) ))

    NewItems = GetNewItems(RewardsData.Item, RewardsData.ItemNum, guanQiaRewardsData)
    XCLOG("NewItems : " .. tostring( json4lua_encode(NewItems) ))
    SetItemData()
    XCLOG("SetData 1")

    NewHeros = RewardsData.Card -- GetNewHerosData(RewardsData.Card, RewardsData.CardNum)
    SetHeroData()
    XCLOG("SetData 2")

    GetSilver = RewardsData.Coin
    GetSoul = RewardsData.Food
    --获得的银币存入数据
    if (GetSilver) then
        SendItems["1"] = GetSilver
    end

    --获得武魂存入数据
    if (GetSoul) then
        SendItems["11"] = GetSoul
    end

    local tempCoin = guanqiaData.rewards["1"]
    if (tempCoin ~= nil) then
        GetSilver = GetSilver + tonumber(tempCoin.value)
    end

    local tempFood = guanqiaData.rewards["11"]
    if (tempFood ~= nil) then
        GetSoul = GetSoul + tonumber(tempFood.value)
    end

    local tempHeroSoul = guanqiaData.rewards["61"]
    if (tempHeroSoul ~= nil and tonumber(tempHeroSoul.value) > 0 ) then
        GetHeroSoul = tonumber(tempHeroSoul.value)
        HeroSoulView:setHide(false)
    else
        HeroSoulView:setHide(true)
    end
    XCLOG("SetData 3")
    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode(jsonStr)



    if PlayerData.level >= MaxUserLevel then
        TotalXp = 0
    else
        TotalXp = GetLevelDataByKey(PlayerData.level+1).xp - GetLevelDataByKey(PlayerData.level).xp
    end

    XCLOG("TotalXp : " .. TotalXp)
end


--设置论剑结算数据
function SetLunJianData()


    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_mission")
    local userMission

    if (jsonStr ~= nil) then
        userMission = json4lua_decode( jsonStr )
    end
    if (userMission.data[CurBattleId] == nil) then

        userMission.data[CurBattleId] = {["starLv"]=0, ["count"]=0}
    end

    local userMissionStarLv = userMission.data[CurBattleId].starLv
    if (userMissionStarLv == 0 or userMissionStarLv == nil) then
        --NewGuanqiaFlag = true
    end

    local oldStar = userMission.data[CurBattleId].starLv
    if (StarLv > oldStar) then
        userMission.data[CurBattleId].starLv = StarLv
    end

    userMission.data[CurBattleId].count = userMission.data[CurBattleId].count + 1


    local writeJson = json4lua_encode( userMission )
    DataCenterUpdateUserArchiveObject("UserArchive&&user_mission", writeJson)

    XCLOG("CurBattleId : " .. tostring(CurBattleId))

    jsonStr = DataCenterGetUserArchiveObjectString("map_lunjian&&" .. CurBattleId)
    local guanqiaData = json4lua_decode(jsonStr)



    GuanQiaType = ACTIVITY_GUAN_QIA4_TYPE
    guanqiaData.rewards = {}


    local tmpXp = guanqiaData.rewards["31"]
    if (tmpXp ~= nil) then
        GetXp = tonumber(tmpXp.value)
    end


    local guanQiaRewardsArr = {[1]=guanqiaData.rewards}  --GetGuanQiaRewards(CurBattleId)
    XCLOG("guanQiaRewardsArr : " .. tostring( json4lua_encode(guanQiaRewardsArr) ))
    local guanQiaRewardsData = GetAllGuanQiaRewards(guanQiaRewardsArr)
    XCLOG("guanQiaRewardsData : " .. tostring( json4lua_encode(guanQiaRewardsData) ))

    NewItems = GetNewItems(RewardsData.Item, RewardsData.ItemNum, guanQiaRewardsData)
    XCLOG("NewItems : " .. tostring( json4lua_encode(NewItems) ))
    SetItemData()

    NewHeros = RewardsData.Card -- GetNewHerosData(RewardsData.Card, RewardsData.CardNum)
    SetHeroData()

    GetSilver = RewardsData.Coin
    GetSoul = RewardsData.Food

    if (GetSilver) then
        SendItems["1"] = GetSilver
    end

    if (GetSoul) then
        SendItems["11"] = GetSoul
    end

    local tempCoin = guanqiaData.rewards["1"]
    if (tempCoin ~= nil) then
        GetSilver = GetSilver + tonumber(tempCoin.value)
    end

    local tempFood = guanqiaData.rewards["11"]
    if (tempFood ~= nil) then
        GetSoul = GetSoul + tonumber(tempFood.value)
    end

    local tempHeroSoul = guanqiaData.rewards["61"]
    if (tempHeroSoul ~= nil and tonumber(tempHeroSoul.value) > 0 ) then
        GetHeroSoul = tonumber(tempHeroSoul.value)
        HeroSoulView:setHide(false)
    else
        HeroSoulView:setHide(true)
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode(jsonStr)



    if PlayerData.level >= MaxUserLevel then
        TotalXp = 0
    else
        TotalXp = GetLevelDataByKey(PlayerData.level+1).xp - GetLevelDataByKey(PlayerData.level).xp
    end

    XCLOG("TotalXp : " .. TotalXp)

end


--通关关卡奖励数据
function GetGuanQiaRewards(battleId)

    XCLOG("GetGuanQiaRewards  battleId : " .. tostring(battleId))

    jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. battleId)
    local guanqiaData = json4lua_decode(jsonStr)
    local guanqiaReward = guanqiaData.rewards
    local firstReward = guanqiaData.firstRewards
    local newGuanqiaData = {}

    for i,v in pairs(guanqiaReward) do
        newGuanqiaData[i] = v
    end

    if FirstWin == true and firstReward ~= nil then
        for i,v in pairs(firstReward) do
            XCLOG("ddddssssss22")
            newGuanqiaData[i] = v
        end
    end

    jsonStr = DataCenterGetUserArchiveObjectString("map_huimu&&" .. guanqiaData.HuiMuID)
    local huimuData = json4lua_decode(jsonStr)

    if (huimuData.id == 5001) then

        local tmpGuanQiaRewardsData = nil
        local tmpRewards = {}
        local guanqiaArr = huimuData.missions
        local len = #guanqiaArr
        for i=1, len do
            if (guanqiaArr[i] == tonumber(battleId)) then

                if (AllGuanQiaCompFlag == true) then

                    tmpGuanQiaRewardsData = GetDataCenterInfoTool("map_guanqia", guanqiaArr[i] .. "&&rewards")
                    table.insert(tmpRewards, tmpGuanQiaRewardsData)

                    CurGuanQiaNum = i
                else
                    CurGuanQiaNum = i-1
                end
                XCLOG("tmpRewards : " .. json4lua_encode(tmpRewards))
                return tmpRewards


            else
                tmpGuanQiaRewardsData = GetDataCenterInfoTool("map_guanqia", guanqiaArr[i] .. "&&rewards")
                XCLOG("tmpGuanQiaRewardsData : " .. json4lua_encode(tmpGuanQiaRewardsData))
                table.insert(tmpRewards, tmpGuanQiaRewardsData)
            end

            XCLOG(" guanqiaArr[i] : " .. tostring( guanqiaArr[i]))
        end

    else
        return {[1]=newGuanqiaData}
    end

end

--转换通关关卡奖励数据
function GetAllGuanQiaRewards(arr)

    local tmpTable = {}
    local tmpRewards = nil
    local len = #arr
    for i=1, len do
        tmpRewards = arr[i]
        for key, value in pairs(tmpRewards) do
            if (tonumber(key) > 1000) then

                if (tmpTable[tostring(value.id)] == nil) then
                    tmpTable[tostring(value.id)] = 0
                end

                tmpTable[tostring(value.id)] = tmpTable[tostring(value.id)] + value.value
            end
        end

    end

    return tmpTable

end


--转换获得新物品的格式
function GetNewItems(itemArr, len, guanQiaRewards)
    SendItems = nil
    SendItems = {}
    local data = {}
    for i=1, len do

        if (data[itemArr[i]] == nil) then
            data[itemArr[i]] = 0
        end

        data[itemArr[i]] = data[itemArr[i]] + 1
    end


    if (guanQiaRewards ~= nil) then
        for key, value in pairs(guanQiaRewards) do

            if (data[key] == nil) then
                data[key] = 0
            end

            data[key] = data[key] + value

        end
    end

    local tempTable = {}
    for key, value in pairs(data) do
        local tempData = {}
        tempData["id"] = key
        tempData["count"] = value

        table.insert(tempTable, tempData)

        if (key == 1 or key == 11) then
            SendItems[tostring(key)] = value
        end
    end

    return tempTable
end

--获得使用掉的物品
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


function GetNewHerosData()

end

--设置最终itemsData 物品数据
function SetItemData()
    ItemsData = {}
    local index = 1
    for key, value in pairs(NewItems) do
        XCLOG("value.id ____ " .. value.id)
        ItemsData[index] = GetItemBaseDataByKey(value.id)
        ItemsData[index].archiveId = key
        XCLOG("value.id ____ end ")

        index = index + 1
    end
    XCLOG("SetItemData  end ")
end

--设置最终HerosData 武侠数据
function SetHeroData()
    HerosData = {}
    local index = 1
    local len = #NewHeros

    for i=1, len do
        XCLOG("NewHeros[i].CardID : " .. tostring(NewHeros[i].CardID))
        HerosData[index] = GetCardBaseDataBykey(NewHeros[i].CardID)
        HerosData[index].archiveId = i

        index = index + 1
    end
end


--清空物品list
function InitContainers()

    ItemContainers:deleteAllSubView()

end


--初始化经验条
function InitStripWidth()
    if (ExpStripOldW == nil) then
        ExpStripOldW = ExpStrip:getWidth()
    end

    if (PlayerData.level >= MaxUserLevel) then
        ExpStrip:setSize(0, ExpStrip:getHeight())
        return
    end

    local curExp    = PlayerData.xp - GetLevelDataByKey(PlayerData.level).xp
    local needExp   = TotalXp
    local curW      = int(curExp / needExp * ExpStripOldW)

    ExpStrip:setSize(curW, ExpStrip:getHeight())
end


--初始化星级
function InitStars()
    local stars     = {MainWindow_RewardView_NormalTopView_Star1, MainWindow_RewardView_NormalTopView_Star2, MainWindow_RewardView_NormalTopView_Star3}
    local starNum   = StarLv

    -- Addeffect(LevelUpEffectView, EFFECT_TYPE_XING_XING, -1, "effect", "SpritEffectEnd", false, -180, -50, 1)

    for i=1, 3 do
        if (i > starNum) then
            stars[i]:setHide(true)
        else
            stars[i]:setHide(false)
        end
    end
end

--初始化好友view
function InitFriendView(data, targetView)
    local listBgWidth = 557
    local listBgHeight = 150

    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


    local baseview = nil

    if (targetView ~= nil) then
        baseview = targetView
    else
        FriendViewContainer:deleteAllSubView(data)
        baseview = AddView( FriendViewContainer, "itembaseview", (640 - listBgWidth)/2, 0, listBgWidth, listBgHeight, false, false )
    end

    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_message_bg.png", true)
    DynamicImages["png/ui/generalBackground/friend_message_bg.png"] = true

    if (data == nil) then
        data = PlayerData
    end



    local playerInfo = data -- data.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    local curHeroBaseData = nil
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. playerInfo.currLeader)
    if (json ~= nil) then
        curHeroBaseData = json4lua_decode( json )
    end

    AddLabelView(baseview, "levelLabel", 20, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang2("ml_SelectPartnerWindow&&level",1,playerInfo.level))
   -- if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
        AddImageView(baseview, "vipIcon", 105, 12,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
        DynamicImages["png/arena/v" .. vipLevel .. ".png"] = true
   -- end
    AddLabelView(baseview, "nameLabel", 147, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, playerInfo.customName)
    AddImageView(baseview, "arenaIcon", 328, 11,  28,  28, false, false, false, Aliance_Icon, true)
    AddLabelView(baseview, "titleLabel", 356, 13, 170, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false, Aliance_Name)
    DynamicImages[Aliance_Icon] = true


    if (curHeroBaseData ~= nil) then

        local dataType = CARD_ELEMENT_DICT[curHeroBaseData.elementAttr]

        local qualityType = ""
        local maxStarLevel = curHeroBaseData.maxStarLevel
        if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
            qualityType = "green"
        elseif maxStarLevel == 4 then
            qualityType = "blue"
        elseif maxStarLevel == 5 then
            qualityType = "purple"
        end
        local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(curHeroBaseData.talent)

        local herobg = AddImageView(baseview, "bg", 1+heroIconOffX, 2+heroIconOffY, 100, 100, false, false, false, heroBgUrl, true)
        DynamicImages[heroBgUrl] = true
        local imageUrl = ""
            if (curHeroBaseData.resID ~= nil and curHeroBaseData.resID ~= "") then
            imageUrl = "png/role/" .. RoleResIDFilter(curHeroBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"

            local heroicon = AddImageView(baseview, "icon", 4+heroIconOffX, 4+heroIconOffY, heroItemWidth - 9, heroItemHeight -9, false, false, false, imageUrl, true)
            DynamicImages[imageUrl] = true
        end
        local heroframe = AddImageView(baseview, "frame", 0+heroIconOffX, 0+heroIconOffY, heroItemWidth, heroItemHeight, false, false, false, heroFrameUrl, true)
        DynamicImages[heroFrameUrl] = true
        local elementIcon = AddImageView(baseview, "icon",3+heroIconOffX, 3+heroIconOffY,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
        DynamicImages["png/ui/icons/element_" .. dataType .. ".png"] = true

        local herobottomview = AddView(baseview, "bottomview", 10, heroItemHeight+20, 84, 19, false, false)


        local posX = 0
        local starUrl = ""
        local starView = nil
        local starCount = curHeroBaseData.starLevel
        
        if starCount < 6 then
            if maxStarLevel > 5  then
                maxStarLevel = 5
            end
            for i=1, maxStarLevel do
                if i <= starCount then
                    starUrl = "png/ui/icons/small_star_1.png"
                else
                    starUrl = "png/ui/icons/big_star_off.png"
                end
                AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
                posX = posX + 18
            end
        else
            starCount = starCount - 5 
            for i=1,5 do
                if i <= starCount then
                    starUrl = "png/ui/icons/small_star_1.png"
                    AddImageView( herobottomview, i, posX,  - 4, 22, 22, false, false, false, starUrl, true)
                else
                    starUrl = "png/ui/icons/small_star_1.png"
                    AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
                end
                posX = posX + 18
            end
        end
        if curHeroBaseData.starLevel > 5 then
            posX = 18 * 5
        end
        herobottomview:setSize(posX,19)
        herobottomview:setX( heroIconOffX + (heroItemWidth - posX)/2 )

    end

    if (targetView == nil) then
        AddButtonView( baseview, "bgBtn", 0, 0, listBgWidth, listBgHeight, "OnDetailInfoClick")
    end

    AddButtonView( baseview, key, 385, 58,  157,  80, "BackHomeView", "", 10, ffffff, false, nil, "png/ui/generalButtons/cancle_request_btn.png", "png/ui/generalButtons/cancle_request_btn_on.png")

    AddButtonView( baseview, key, 225, 58,  157,  80, "SendFriendMsg", "", 10, ffffff, false, nil, "png/ui/generalButtons/add_friend_btn.png", "png/ui/generalButtons/add_friend_btn_on.png")


end

--初始化扫荡显示的view
function InitShowHeroOnQuickBattle()
    NeedShowHero = {}


    local data = RewardsData.cards

    if (data == nil) then
        data = {}
    end

    local needShowFlag = nil
    local tempTable = {}

    XCLOG("RewardsData.cards ___ " .. json4lua_encode(RewardsData.cards))

    XCLOG("OldCardList ___ " .. json4lua_encode(OldCardList))

    for key, value in pairs(data) do

        needShowFlag = true

        for key2, value2 in pairs(OldCardList) do

            if (value2 == 2 and tonumber(key2) == value.cardId) then
                needShowFlag = false
                break
            end
        end

        if (needShowFlag) then
            XCLOG("needShowFlag___ == true ")

            if (tempTable[value.cardId] == nil) then

                if (CheckGreenCard(value.cardId) == false) then
                    --不是绿将
                    table.insert(NeedShowHero, value.cardId)
                end

                tempTable[value.cardId] = true
            end

        end
    end



    GetArchiveHeros()
end


--判断是否为绿卡
function CheckGreenCard(cardId)

    local maxStarLevel = GetDataCenterInfoTool("card_base", cardId .. "&&maxStarLevel")
    if (maxStarLevel <= 3) then
        return true
    end

end


--初始化 展示的武侠
function InitShowHero()
    NeedShowHero = {}


    local data = RewardsData.Card

    if (RewardsData.cards ~= nil) then
        data = RewardsData.cards
    end

    if (data == nil) then
        data = {}
    end

    XCLOG("RewardsData.Card ___ " .. json4lua_encode(RewardsData.Card))

    XCLOG("OldCardList ___ " .. json4lua_encode(OldCardList))

    local needShowFlag = nil
    local tempTable = {}

    for key, value in pairs(data) do

        needShowFlag = true

        for key2, value2 in pairs(OldCardList) do

            if (value2 == 2 and tonumber(key2) == value.CardID) then
                needShowFlag = false
                break
            end
        end

        if (needShowFlag) then
            XCLOG("needShowFlag___ == true ")

            if (tempTable[value.CardID] == nil) then
                if (CheckGreenCard(value.CardID) == false) then
                    --不是绿将
                    table.insert(NeedShowHero, value.CardID)
                end

                tempTable[value.CardID] = true
            end

        end
    end



    GetArchiveHeros()

end


--添加获得的物品 和 武侠 到list
function AddItemsToList()

    local listBgWidth = 85
    local listBgHeight = 85
    local gapX = 10
    local gapY = 10

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 6

    ItemContainers:deleteAllSubView()

   -- local data = NewItems

    local arr = ItemsData -- ChangeArrData(data)
    XCLOG("AddItemsToList  ItemsData ： " .. json4lua_encode(ItemsData))
    table.sort(arr, SortItemBySortId)

    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        --AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight)
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1


        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end
    ItemContainers:setSize(ItemContainers:getWidth(), ItemContainers:getHeight())

    if (len > 0 and (j ~= 1)) then

        itemOffsetX = 40
        listRowY = listRowY + listBgHeight + gapY
    end


    --获得武侠
    local listBgWidth = 105
    local listBgHeight = 105
    local gapX = 10
    local gapY = 10

    --local listRowY = 0
    local index = 0
    local itemOffsetX  = 37
    local itemOffsetY  = 0
    local xNum = 5

    HeroContainers:deleteAllSubView()

    local arr = HerosData -- ChangeArrData(data)
    table.sort(arr, SortItemBySortId)

    local i = 1
    local j = 1
    local len = #arr


    for k=1, len do

        AddOneHero(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        --AddOneHero(listRowY, itemOffsetX, listBgWidth, listBgHeight)
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1


        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end
    HeroContainers:setSize(HeroContainers:getWidth(), HeroContainers:getHeight())
    XCLOG("AddItemsToList  hero len: " .. tostring(len))

    local bos = ByteArrayOutputStream()
    bos:writeInt( len )
    local bis = OutputStreamToInputStream( bos  )
    sendEvent( EVENT_SEND_NEW_CARD_NUM, bis, "GameFunctionRemind")

end


--添加一个item
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, data)
    local AlignCenter = 2
    local LevelFontType = "Default-24"
    local LevelCostFontSize = 24
    local LevelFontColor = "ffffffff"

    local baseview = AddView( ItemContainers, "itemContainer",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)

    if (key == nil) then
        return
    end
    DynamicImages["png/ui/frames/item_bg.png"] = true

    local itemUrl = ITEM_TYPE_TO_RES_PATH[data.type] .. data.icon

    AddImageView(baseview, "item", 6, 8,  ItemWidth-10,  ItemHeight-10, false, false, false, itemUrl, true)
    DynamicImages[itemUrl] = true

    local count = 0
    if NewItems~=nil then
        count = NewItems[key].count
    end

    AddLabelView(baseview, "numberLabel", 40, 3, 40, 22, AlignCenter, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x" .. tostring(count))

end


--获取物品url
function GetItemUrl()
    local randomNum = math.random(3)
    local str
    local str2

    if (randomNum == 1) then
        str = "png/Item/jiabao"
    elseif (randomNum == 2) then
        str = "png/Item/jiafang"
    elseif (randomNum == 3) then
        str = "png/Item/jiagong"
    end

    randomNum = math.random(2)
    if (randomNum == 1) then
        str2 = str .. "dan.png"
    elseif (randomNum == 2) then
        str2 = str .. "qun.png"
    end
    return str2
end




--添加一个武侠 到 list
function AddOneHero( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, Index, data)

    if (Index == nil) then
        local baseview = AddView( ItemContainers, "heroContainer",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
        local heroBgUrl = "png/ui/frames/" .. "green" .. "_bg.png"
        local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true )
        return
    end


    local elementType = CARD_ELEMENT_DICT[data.elementAttr]

    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local heroUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
    local elementIconUrl = "png/ui/icons/element_" .. elementType .. ".png"



    local baseview = AddView( ItemContainers, "heroContainer" .. Index,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true )
    DynamicImages[heroBgUrl] = true
    local heroicon = AddImageView(baseview, "icon", 4, 4, ItemWidth - 9, ItemHeight -9, false, false, false, heroUrl, true)
    DynamicImages[heroUrl] = true
    local heroframe = AddImageView(baseview, "frame", 0, 0, ItemWidth, ItemHeight, false, false, false, heroFrameUrl, true )
    DynamicImages[heroFrameUrl] = true
    local heroElementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, elementIconUrl, true)
    DynamicImages[elementIconUrl] = true


    local herobottomview = AddView(baseview, "bottomview", 10, ItemHeight-15, 84, 19, false, false)


    local posX = 0
    local starUrl = ""
    local starView = nil
    local starCount = data.starLevel
    
    if starCount < 6 then
        if maxStarLevel > 5  then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            posX = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, -4, 22, 22, false, false, false, starUrl, true)
            else
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            end
            posX = posX + 18
        end
    end
    if data.starLevel > 5 then
        posX = 18 * 5
    end
    herobottomview:setSize(posX,19)
    herobottomview:setX( (ItemWidth - posX)/2 )

end

function GetHeroUrl()
    local randomNum = math.random(5)
    if (randomNum == 1) then
        return "dongfangbubai5", "png/ui/frames/fire_bg.png", "png/ui/frames/fire_frame.png", "png/ui/icons/element_fire.png"
    elseif (randomNum == 2) then
        return "linghuchong4", "png/ui/frames/water_bg.png", "png/ui/frames/water_frame.png", "png/ui/icons/element_water.png"
    elseif (randomNum == 3) then
        return "huangrong3", "png/ui/frames/thunder_bg.png", "png/ui/frames/thunder_frame.png", "png/ui/icons/element_thunder.png"
    elseif (randomNum == 4) then
        return "yangguo4", "png/ui/frames/dark_bg.png", "png/ui/frames/dark_frame.png", "png/ui/icons/element_dark.png"
    elseif (randomNum == 5) then
        return "xiaolongnv3", "png/ui/frames/light_bg.png", "png/ui/frames/light_frame.png", "png/ui/icons/element_light.png"
    end

end


function ActivityPartShow()
    XCLOG("in  ActivityPartShow")

    ActivityTongGuanValueLabel:setValueTrans(0, CurGuanQiaNum, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateActivityTongGuanNum", "", 0)
    ActivityStarValueLabel:setValueTrans(0, StarLv, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateActivityStarNum", "", 0)
    ActivityCoinValueLabel:setValueTrans(0, GetSilver, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateActivityCoinNum", "", 0)
    ActivitySoulValueLabel:setValueTrans(0, GetSoul, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateActivitySoulNum", "ItemShow", 0)

end


function UpdateActivityTongGuanNum(t, num)
    ActivityTongGuanValueLabel:setText(math.floor(num))
end

function UpdateActivityStarNum(t, num)
    ActivityStarValueLabel:setText(math.floor(num))
end

function UpdateActivityCoinNum(t, num)
    ActivityCoinValueLabel:setText(math.floor(num))
end

function UpdateActivitySoulNum(t, num)
    ActivitySoulValueLabel:setText(math.floor(num))
end


--移入动画 银币
function CoinShow()
    local baseDis = CoinIcon:getX();

    CoinIcon:setHide(false)
    CoinInfo:setHide(false)
    CoinNum:setHide(false)

    SoulIcon:setHide(false)
    SoulInfo:setHide(false)
    SoulNum:setHide(false)


    CoinIcon:setPositionTrans(640, CoinIcon:getY(), CoinIcon:getX(), CoinIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    CoinInfo:setPositionTrans(640 + CoinInfo:getX() - baseDis, CoinInfo:getY(), CoinInfo:getX(), CoinInfo:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    CoinNum:setPositionTrans(640 + CoinNum:getX() - baseDis, CoinNum:getY(), CoinNum:getX(), CoinNum:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)

    SoulIcon:setPositionTrans(640, SoulIcon:getY(), SoulIcon:getX(), SoulIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    SoulInfo:setPositionTrans(640 + SoulInfo:getX() - baseDis, SoulInfo:getY(), SoulInfo:getX(), SoulInfo:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    SoulNum:setPositionTrans(640 + SoulNum:getX() - baseDis, SoulNum:getY(), SoulNum:getX(), SoulNum:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "ShowCoinsNum", 0)

    HeroSoulView:setPositionTrans(640, HeroSoulView:getY(), HeroSoulView:getX(), HeroSoulView:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
end

function ShowCoinsNum()
    CoinNum:setValueTrans(1, GetSilver, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 0.7, 0, "", "UpdateCoinsNum", "", 0)
    SoulNum:setValueTrans(1, GetSoul, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 0.7, 0, "", "UpdateSoulNum", "", 0)
    HeroSoulNum:setValueTrans(1, GetHeroSoul, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 0.7, 0, "", "UpdateHeroSoulNum", "", 0)
end

function UpdateCoinsNum(t, num)
    CoinNum:setText(math.floor(num))
end

function UpdateSoulNum(t, num)
    SoulNum:setText(math.floor(num))
end

function UpdateHeroSoulNum(t, num)
    HeroSoulNum:setText(math.floor(num))
end






--移入 各武侠伤害数据
function BattleInfoDelayShow()
    BattleInfoView:setDelayEvent(0.6, "BattleInfoShow", 0)
end

function BattleInfoShow()

    BattleInfoView:setPositionTrans(640, BattleInfoView:getY(), BattleInfoView:getX(), BattleInfoView:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "BattleInfoNumRun", 0)
    BattleInfoView:setHide(false)
end

function BattleInfoNumRun()

    local curLable = nil
    local curBar = nil
    for key, value in pairs(NeedShowPlaySubViews) do

        MainWindow:setValueTrans(0, value.num, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateBattleInfoNum", "", key)

        if IsYNPlatformChannel() then
            SubViewDamageBars[key]:setHide(true)
            SubViewDamageBarsBg[key]:setHide(true)
        else
            MainWindow:setValueTrans(0, value.width, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateBattleBarWidth", "", key)
        end
    end
end

function UpdateBattleInfoNum(t, num, ud)

    SubViewDamageNums[ud]:setText(math.floor(num))

end

function UpdateBattleBarWidth(t, num, ud)

    SubViewDamageBars[ud]:setSize(math.floor(num), DamageBarHeight)

end


--移入经验条
function ExpPartShow()
    local baseDis = ExpBg:getX();

    ExpBg:setHide(false)
    ExpStrip:setHide(false)
    ExpIcon:setHide(false)
    ExpNum:setHide(false)
    ExpNextInfo:setHide(false)
    ExpNextNum:setHide(false)

    ExpIcon:setPositionTrans(640 + ExpIcon:getX() - baseDis, ExpIcon:getY(), ExpIcon:getX(), ExpIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    ExpNum:setPositionTrans(640, ExpNum:getY(), ExpNum:getX(), ExpNum:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    ExpNextInfo:setPositionTrans(640 + ExpNextInfo:getX() - baseDis, ExpNextInfo:getY(), ExpNextInfo:getX(), ExpNextInfo:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    ExpNextNum:setPositionTrans(640 + ExpNextNum:getX() - baseDis, ExpNextNum:getY(), ExpNextNum:getX(), ExpNextNum:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "ShowExpNum", 0)

    UpdateUpgradeTip(true)
    ExpNum:setText(GetXp)

    ExpBg:setAlphaTrans(0, 255, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.3, 0, "", "", "", 0)
    ExpStrip:setAlphaTrans(0, 255, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.6, 0, "", "", "", 0)

end


--播放经验滚动动画
function ShowExpNum()

    if (PlayerData.level >= MaxUserLevel) then
        ExpStrip:setSize(0, ExpStrip:getHeight())
        TwiceAddExp = -1
        StripShowEnd()
        return
    end

    local totalExp  = TotalXp
    local curExp    = PlayerData.xp - GetLevelDataByKey(PlayerData.level).xp
    XCLOG( "ok in ShowExpNum PlayerData.level:" .. tostring(PlayerData.level))
    XCLOG( "ok in ShowExpNum PlayerData.xp:" .. tostring(PlayerData.xp) .. " GetLevelDataByKey(PlayerData.level).xp:" .. tostring(GetLevelDataByKey(PlayerData.level).xp))
    local newExp    = GetXp

    local targetExp = curExp + newExp

    if (targetExp >= totalExp) then
        TwiceAddExp = targetExp - totalExp
        targetExp = totalExp
        Addeffect(LevelUpEffectView, EFFECT_TYPE_LEVEL_UP, 1, "effect", "SpritEffectEnd", false, 0, -50, 1)
        LevelUpCount = LevelUpCount + 1


        newExp = newExp - TwiceAddExp
    else
        TwiceAddExp = -1
    end

    local targetW   = ExpStripOldW * (targetExp / TotalXp)

    if (targetW > ExpStripOldW) then
        targetW = ExpStripOldW
    end

    XCLOG( "totalExp ___ " .. totalExp)
    XCLOG( "curExp ___ " .. curExp)
    XCLOG( "targetExp ____ " .. targetExp)


    XCLOG( "ok in ExpStrip:setValueTrans start:" .. tostring(ExpStrip:getWidth()) .. " end:" .. tostring(targetW) )
    ExpStrip:setValueTrans(ExpStrip:getWidth(), targetW, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, targetW/180, 0, "", "UpdateExpStripWidth", "StripShowEnd", 0);
    -- ExpNum:setValueTrans(LastExp, LastExp + newExp, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, targetW/180, 0, "", "UpdateExpNum", "", 0)
    ExpNextNum:setValueTrans(totalExp - curExp, totalExp - (targetExp), TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, targetW/180, 0, "", "UpdateNextExpNum", "", 0)

    LastExp = LastExp + newExp
end

--经验条 播放完毕
function StripShowEnd()
    if (thisGroup:isHide()) then
        return
    end

    if (TwiceAddExp >= 0) then
        PlayerData.level = PlayerData.level + 1

        if (PlayerData.level >= MaxUserLevel) then
            ExpStrip:setSize(0, ExpStrip:getHeight())
            TwiceAddExp = -1
            StripShowEnd()
            return
        end


        PlayerData.xp = GetLevelDataByKey(PlayerData.level).xp
        GetXp = TwiceAddExp

        TotalXp = GetLevelDataByKey(PlayerData.level+1).xp - GetLevelDataByKey(PlayerData.level).xp

        ExpStrip:setSize(0, ExpStrip:getHeight())

       -- Addeffect(LevelUpEffectView, EFFECT_TYPE_LEVEL_UP, 1, "effect", "SpritEffectEnd", true, -180, 30, 1)



        if (TwiceAddExp == 0) then
            
            if (LevelUpCount > 0) then
                ShowUpgradeTip()
                CheckSetLunJianData()
            else
                ItemShow()
            end
        else
            ShowExpNum()
        end

    else
        if (LevelUpCount > 0) then
            ShowUpgradeTip()
            CheckSetLunJianData()
        else
            ItemShow()
        end

    end
end


--检测是否需要添加 论剑数据
function CheckSetLunJianData()

    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelHuashan")
    local tmpInfo = json4lua_decode( json )

    local level = GetDataCenterInfoTool("UserArchive&&player_info", "level")
    if (level < tmpInfo.value) then
        XCLOG("CheckSetLunJianData  level < tmpInfo.value")
        return
    end

    local currLevel = GetDataCenterInfoTool("UserArchive&&lunjian_mission", "currLevel")
    if (currLevel == nil or currLevel == 0) then

        MainWindow:setEnable(false)

        local DataTable = {}
        DataTable[1] = "Battle.getLunjianData"
        local paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "GetLunjianDataEnd", 1, true, false)

    end

end


--论剑数据 接口 回调
function GetLunjianDataEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetLunjianDataEnd  str : " .. str )

    if (ec == 0) then

        XCLOG("<>4<>")
        local tmpTable = json4lua_decode(str)
        local lunjianData = tmpTable.lunjian
        XCLOG("<>4<>")
        DataCenterUpdateUserArchiveObject("UserArchive&&lunjian_mission", json4lua_encode(lunjianData))

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&lunjianDataFail"), GetMultiLang("ml_EndBattleWindow&&relink"), nil, GetLunjianData, nil, false)
    end

    MainWindow:setEnable(true)

end

--重新发送论剑数据
function GetLunjianData()

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Battle.getLunjianData"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetLunjianDataEnd", 1, true, false)

end



--显示升级tip
function ShowUpgradeTip()
    XCLOG("ShowUpgradeTip  ")
    XCLOG(" LevelUpCount : " .. tostring(LevelUpCount))
    XCLOG(" SendBattleDataEndFlag : " .. tostring(SendBattleDataEndFlag))
    if (LevelUpCount > 0 and SendBattleDataEndFlag) then
        UpdateUpgradeTip()
        UpgradeTipView:setHide(false)


        XCLOG("PlayerData.level :: " .. tostring(PlayerData.level))
        if PlayerData.level == 3 then
            XCLOG("Send EVENT_REFRESH_CALLING_ACTIONS")
            sendEvent(EVENT_REFRESH_CALLING_ACTIONS, nil, "CallHeroWindow")
        end

        sendEvent(EVENT_PLAYER_LEVEL_UP, nil, "HomeWindow", true)
        sendEvent(EVENT_REFRESH_ACTIVITY_ACTIONS, nil, "ActivitysWindow")
    end
end

--关闭升级tip
function UpgradeTipClick()
    HideUpgradeTip()
    ItemShow()
    XCLOG( "UpgradeTipClick : " .. tostring(OldplayerLevel))
    XCLOG( "PlayerData.level : " .. tostring(PlayerData.level) )
    if GetIsForAppStoreReview()==false and OldplayerLevel<GetGlobalSettingsValueByKey( "ResourceRoleDownLoadTipLevel" ) and PlayerData.level>=GetGlobalSettingsValueByKey( "ResourceRoleDownLoadTipLevel" ) and (StartResourceAddonCheck(kResourceAddonTypeRole) == false) then
        --检查是否需要下载人物资源包
        ShowDownLoadResourceAddOnTip()
    end
end

function HideUpgradeTip()
    UpgradeTipView:setHide(true)
end


HasOldPlayerData = false
OldplayerLevel = 0
OldplayerEnergy = 0
OldUserLevelData = nil
--更新升级tip显示的数据
function UpdateUpgradeTip(oldFlag)
    XCLOG("in  UpdateUpgradeTip ")
    XCLOG(" oldFlag  : " .. tostring(oldFlag))
    XCLOG(" HasOldPlayerData  : " .. tostring(HasOldPlayerData))
    if (oldFlag == true) then
        XCLOG(" oldFlag == true  ")
        HasOldPlayerData = true

        OldplayerLevel = PlayerData.level
        OldplayerEnergy = PlayerData.energy
        OldUserLevelData = GetLevelDataByKey(OldplayerLevel)

    elseif (HasOldPlayerData == true) then
        XCLOG(" oldFlag ~= true    HasOldPlayerData == true ")
        HasOldPlayerData = false

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
        PlayerData = json4lua_decode(jsonStr)

        local curUserLevelData = GetLevelDataByKey(PlayerData.level)
        LevelUpLabel:setText(tostring(OldplayerLevel))
        EnergyUpLabel:setText(tostring(OldplayerEnergy))
        CardLimitUpLabel:setText(tostring(OldUserLevelData.cardLevelLimit))
        EquipLimitUpLabel:setText(tostring(OldUserLevelData.strengthLimit))

        local gapX = 2
        local gapX2 = 6
        local labelX = LevelUpLabel:getX()

        local textW = LevelUpLabel:checkLabelStrWidth(LevelUpLabel:getText())
        local targetX = labelX + textW + gapX
        LevelUpLabelArrow:setX(targetX)
        LevelUpLabel2:setX(targetX + UpgradeArrowW + gapX2)
        LevelUpLabel2:setText(PlayerData.level)
        XCLOG("textW1 : " .. textW)
        XCLOG("targetX1 : " .. targetX)

        textW = EnergyUpLabel:checkLabelStrWidth(EnergyUpLabel:getText())
        targetX = labelX + textW + gapX
        EnergyUpLabelArrow:setX(targetX)
        EnergyUpLabel2:setX(targetX + UpgradeArrowW + gapX2)
        EnergyUpLabel2:setText(OldplayerEnergy + LevelUpCount * LevelUpAddEnergy)
        XCLOG("textW2 : " .. textW)
        XCLOG("targetX2 : " .. targetX)

        textW = CardLimitUpLabel:checkLabelStrWidth(CardLimitUpLabel:getText())
        targetX = labelX + textW + gapX
        CardLimitUpLabelArrow:setX(targetX)
        CardLimitUpLabel2:setX(targetX + UpgradeArrowW + gapX2)
        CardLimitUpLabel2:setText(curUserLevelData.cardLevelLimit)
        XCLOG("textW3 : " .. textW)
        XCLOG("targetX3 : " .. targetX)

        textW = EquipLimitUpLabel:checkLabelStrWidth(EquipLimitUpLabel:getText())
        targetX = labelX + textW + gapX
        EquipLimitUpLabelArrow:setX(targetX)
        EquipLimitUpLabel2:setX(targetX + UpgradeArrowW + gapX2)
        EquipLimitUpLabel2:setText(curUserLevelData.strengthLimit)
        XCLOG("textW4 : " .. textW)
        XCLOG("targetX4 : " .. targetX)


        CanBattleHeroLabel:setHide(true)
        CanBattleHeroInfo:setHide(true)
        CanBattleHeroLabel2:setHide(true)
        CanBattleHeroLabelArrow:setHide(true)

        if (PlayerData.level <= 14) then


            local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
            local userFormation = nil
            if jsonStr~=nil then
                userFormation = json4lua_decode( jsonStr )
            end


            local curTeamId = userFormation.currId + 1
            local curTeamData = userFormation.data[curTeamId]
            XCLOG("curTeamData :  " .. json4lua_encode(curTeamData))
            XCLOG(" curTeamId : " .. curTeamId)

            local curBattleNum = 3
            if (curTeamData[4] ~= 0) then
                curBattleNum = 4
            end
            if (curTeamData[5] ~= 0) then
                curBattleNum = 5
            end

            local json = DataCenterGetUserArchiveObjectString( "global_setting&&battleFormPostion4Level")
            local tmpInfo = json4lua_decode( json )

            if (PlayerData.level >= tmpInfo.value and curBattleNum < 4) then

                CanBattleHeroLabel:setHide(false)
                CanBattleHeroInfo:setHide(false)
                CanBattleHeroLabel2:setHide(false)
                CanBattleHeroLabelArrow:setHide(false)

                local canBattleNum = 4
                if (PlayerData.level == tmpInfo.value) then
                    canBattleNum = 3
                end
                CanBattleHeroLabel:setText(tostring(canBattleNum))
                textW = CanBattleHeroLabel:checkLabelStrWidth(tostring(canBattleNum))
                targetX = labelX + textW + gapX
                CanBattleHeroLabelArrow:setX(targetX)
                CanBattleHeroLabel2:setX(targetX + UpgradeArrowW + gapX2)
                CanBattleHeroLabel2:setText("4")

            end


            local json = DataCenterGetUserArchiveObjectString( "global_setting&&battleFormPostion5Level")
            local tmpInfo = json4lua_decode( json )

            if (PlayerData.level >= tmpInfo.value and curBattleNum < 5) then

                CanBattleHeroLabel:setHide(false)
                CanBattleHeroInfo:setHide(false)
                CanBattleHeroLabel2:setHide(false)
                CanBattleHeroLabelArrow:setHide(false)


                local canBattleNum = 5
                if (PlayerData.level == tmpInfo.value) then
                    canBattleNum = 4
                end

                CanBattleHeroLabel:setText(tostring(canBattleNum))
                textW = CanBattleHeroLabel:checkLabelStrWidth(tostring(canBattleNum))
                targetX = labelX + textW + gapX
                CanBattleHeroLabelArrow:setX(targetX)
                CanBattleHeroLabel2:setX(targetX + UpgradeArrowW + gapX2)
                CanBattleHeroLabel2:setText("5")
            end


        end

    end

end

function SpritEffectEnd()

end


function UpdateExpStripWidth(t, num)
    ExpStrip:setSize(int(num), 9)    
end

function UpdateExpNum(t, num)
    ExpNum:setText(int(num))
end

function UpdateNextExpNum(t, num)
    ExpNextNum:setText(int(num))
end

--获得的物品 移入
function ItemShow()
    XCLOG(" in ItemShow ")
    XCLOG("#NewItems : " .. #NewItems )
    XCLOG("#HerosData : " .. #HerosData )
    if (#NewItems == 0 and #HerosData == 0) then
        -- ShowViewStage = 2
        -- HeroShow()
        ItemShowEnd()
        return
    end

    MainWindow:setEnable(false)

    --ItemIcon:setPositionTrans(-ItemIcon:getWidth(), ItemIcon:getY(), ItemIcon:getX(), ItemIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    BattleRewardView:setPositionTrans(640, BattleRewardView:getY(), 0, BattleRewardView:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "ItemShowEnd", 0)

    --ItemIcon:setHide(false)
    BattleRewardView:setHide(false)
end

--获得的物品 移入完成
function ItemShowEnd()
    MainWindow:setEnable(true)
    ShowViewStage = 3
end


function ItemHide()

    MainWindow:setEnable(false)
    ItemIcon:setPositionTrans(ItemIcon:getX(), ItemIcon:getY(), -ItemContainers:getWidth()-ItemContainers:getX(), ItemIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    ItemContainers:setPositionTrans(ItemContainers:getX(), ItemContainers:getY(), -ItemContainers:getWidth(), ItemContainers:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "HeroShow", 0)

    ItemIcon:setHide(true)
    ItemContainers:setHide(false)
end

--获得的武侠 移入
function HeroShow()
    MainWindow:setEnable(true)
    if (#HerosData == 0) then
        HeroShowEnd()
        OnViewClick()
        return
    end


    MainWindow:setEnable(false)
    HeroIcon:setPositionTrans(-HeroIcon:getWidth(), HeroIcon:getY(), HeroIcon:getX(), HeroIcon:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    HeroContainers:setPositionTrans(HeroContainers:getWidth(), HeroContainers:getY(), HeroContainers:getX(), HeroContainers:getY(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "HeroShowEnd", 0)

    HeroIcon:setHide(false)
    HeroContainers:setHide(false)
end


--获得的武侠 移入 完成
function HeroShowEnd()
    MainWindow:setEnable(true)
    ShowViewStage = 3

    CheckNewHero()
end



--退出结算面板前的一些判断  如向导 神秘商店
function BackHomeView()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerData = json4lua_decode(jsonStr)

    XCLOG("BackHomeView  ")
    if (FriendId == nil or FriendId == "" or FriendId == "0") then
    XCLOG("FriendId == nil or FriendId == ''  ")

        XCLOG("BackHomeView ItemShopFlag ==  " .. tostring(ItemShopFlag))
        if (ItemShopFlag == true) then
            -- 显示神秘商店
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&shop2Appear"), GetMultiLang("ml_EndBattleWindow&&goto"), nil, GoJuniorMarketWindow, CancelGoJuniorMarket)
            ShowImproveFightFlag = true
            return
        end


        --永久关闭 我要变强 暂时没用 
        if (math.random(2) == -1) then
            if ( CheckShowUpFightBtn() ) then

                RefreshUpFightBtn()
                UpFightView:setHide(false)
                RightPart:scrollToTop()

                ViewPlayShow(RewardView, 0, -640, "RewardViewMoveEnd")
                ViewPlayShow(UpFightView, 640, 0, "FriendViewMoveEnd")

                ShowImproveFightFlag = true
                return
            end

        end
    end


    GetNewGuideStep()

    XCLOG("PlayerData.level .. : " .. PlayerData.level)
    XCLOG("NewGuideStep .. : " .. NewGuideStep)


    --装备向导
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEquipment")
    local tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and NewGuideStep == 0) then

        ClientEventData.newGuide = NewGuideStep + 1
        UpdateDateCenterForClientEvent()
        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&equipOpen"), LevelGuideBtnTypeEquip)

        return

    end



    --奇遇向导
    -- json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity")
    -- tmpInfo = json4lua_decode( json )

    -- if (PlayerData.level >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_UP_SKILL_FINAL) then
    --     XCLOG("in  NewGuide 奇遇 !! ")
    --     ClientEventData.newGuide = NEW_GUIDE_ACTIVITY
    --     UpdateDateCenterForClientEvent()
    --     LastWindowName = "HomeWindow"
    --     ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&acitivityOpen"), LevelGuideBtnTypeActivity)

    --     return
    -- end


    
    --比武大会向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_SPECIAL_MISSION_FINAL) then
        ClientEventData.newGuide = NEW_GUIDE_SPECIAL_MISSION_FINAL + 1
        UpdateDateCenterForClientEvent()
        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&pvpOpen"), LevelGuideBtnTypePVPMission)

        return
    end
    
    if (GetGemChannels() ~= true) then
        --魂石向导
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBuySprit")
        tmpInfo = json4lua_decode( json )

        if (PlayerData.level >= tmpInfo.value and NewGuideStep == NEW_GUIDE_ARENA_FINAL) then
            ClientEventData.newGuide = NewGuideStep + 1
            UpdateDateCenterForClientEvent()
            LastWindowName = "HomeWindow"
            ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&soulStoneOpen"), LevelGuideBtnTypeSoulStone)

            return
        end
    end


    --活动关卡向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_ACTIVITY_MISSION)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&activiteOpen"), LevelGuideBtnTypeActivityMission)

        return
    end


    --附灵向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_MAGIC)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&magicOpen"), LevelGuideBtnTypeMagic)

        return
    end


    --武侠培养向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTraining")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_HERO_TRAINING)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&trainOpen"), LevelGuideBtnTypeHeroTraining)

        return
    end


    --武侠突破向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBreakthrough")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_BREAK_THROGH)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&breakThtoughOpen"), LevelGuideBtnTypeHeroBreakThrough)

        return
    end


    --炼化神殿向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_PIECE_SHOP)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&pieceShopOpen"), LevelGuideBtnTypePieceShop)

        return
    end


    --名将楼向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMINGJIANGLOU")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_TRUMP)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&mingJiangLouOpen"), LevelGuideBtnTypeMingJiangLou)

        return
    end


    --论剑向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelHuashan")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_LUN_JIAN)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&lunJianOpen"), LevelGuideBtnTypeLunJian)

        return
    end



    --技能向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_SKILL)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&upSkillOpen"), LevelGuideBtnTypeSkill)

        return
    end


    --帮派向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAlliance")
    tmpInfo = json4lua_decode( json )

    if (PlayerData.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] == nil) then
        LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] = 1

        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_ALLIANCE)

        LastWindowName = "HomeWindow"
        ShowNewOpenMsg(GetMultiLang("ml_EndBattleWindow&&allianceOpen"), LevelGuideBtnTypeAlliance)

        return
    end


    ShowImproveFightFlag = true

    XCLOG("BackHomeView2 ItemShopFlag ==  " .. tostring(ItemShopFlag))
    if (ItemShopFlag == true) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&shop2Appear"), GetMultiLang("ml_EndBattleWindow&&goto"), GetMultiLang("ml_GeneralLang&&cancle"), GoJuniorMarketWindow, CancelGoJuniorMarket)
        return
    end
    

    BackHomeView2()
end


--去神秘商店
function GoJuniorMarketWindow()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&item_shop")
    XCLOG(" in GoJuniorMarketWindow ")
    XCLOG(" jsonStr：  " .. tostring(jsonStr))

    local bos1 = ByteArrayOutputStream()
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent(EVENT_SHOW_JUNIOR_MARKET_BUTTON, bis1, "HomeWindow", true)

    LastWindowName = "HomeWindow"
    BackHomeView2()
end


function CancelGoJuniorMarket()
    BackHomeView2()

end


LevelGuideBtnTypeEquip = 1
LevelGuideBtnTypeSkill = 2
LevelGuideBtnTypeActivity = 3
LevelGuideBtnTypeJingDianMission = 4
LevelGuideBtnTypePVPMission = 5
LevelGuideBtnTypeSoulStone = 6
LevelGuideBtnTypeActivityMission = 7
LevelGuideBtnTypeMagic = 8
LevelGuideBtnTypeHeroTraining = 9
LevelGuideBtnTypeHeroBreakThrough = 10
LevelGuideBtnTypePieceShop = 11
LevelGuideBtnTypeMingJiangLou = 12
LevelGuideBtnTypeLunJian = 13
LevelGuideBtnTypeAlliance = 14


LevelGuideMsgBtn = {}
LevelGuideMsgBtn[LevelGuideBtnTypeEquip] = "png/ui/windows/HeroManagerWindow/equipButton"
LevelGuideMsgBtn[LevelGuideBtnTypeSkill] = "png/ui/windows/HeroManagerWindow/upgradeSkillButton"
LevelGuideMsgBtn[LevelGuideBtnTypeActivity] = "png/ui/windows/HeroManagerWindow/activityButton" --奇遇
LevelGuideMsgBtn[LevelGuideBtnTypeJingDianMission] = "png/ui/windows/HomeWindow/elite_battle_btn_new"
LevelGuideMsgBtn[LevelGuideBtnTypePVPMission] = "png/ui/windows/HomeWindow/pvp_battle_btn_new"
LevelGuideMsgBtn[LevelGuideBtnTypeSoulStone] = "png/ui/windows/HeroManagerWindow/trainXinfaButton"
LevelGuideMsgBtn[LevelGuideBtnTypeActivityMission] = "png/ui/windows/HomeWindow/weekly_activity_battle_btn_new"
LevelGuideMsgBtn[LevelGuideBtnTypeMagic] = "png/ui/windows/HeroManagerWindow/magicButton"
LevelGuideMsgBtn[LevelGuideBtnTypeHeroTraining] = "png/ui/windows/HeroManagerWindow/heroTrainingButton"
LevelGuideMsgBtn[LevelGuideBtnTypeHeroBreakThrough] = "png/ui/windows/HeroManagerWindow/heroBreakThroughButton"
LevelGuideMsgBtn[LevelGuideBtnTypePieceShop] = "png/ui/windows/HeroManagerWindow/pieceShopButton" --炼化神殿
LevelGuideMsgBtn[LevelGuideBtnTypeMingJiangLou] = "png/ui/windows/HeroManagerWindow/mingJiangLouButton" --名将楼
LevelGuideMsgBtn[LevelGuideBtnTypeLunJian] = "png/ui/windows/HeroManagerWindow/lunJianButton"
LevelGuideMsgBtn[LevelGuideBtnTypeAlliance] = "png/ui/windows/HeroManagerWindow/allianceButton"

LevelGuideMsgBigBtn = {}
LevelGuideMsgBigBtn[tostring(LevelGuideBtnTypeJingDianMission)] = true
LevelGuideMsgBigBtn[tostring(LevelGuideBtnTypePVPMission)] = true
LevelGuideMsgBigBtn[tostring(LevelGuideBtnTypeActivityMission)] = true


--新功能开启的tip
function ShowNewOpenMsg(labelText, btnType)


    local params = {}
    local btnCount = 1
    params[1] = {}
    params[1].label = labelText
    params[1].func = BackHomeView2
    params[1].btnUrl = LevelGuideMsgBtn[btnType]
    if (LevelGuideMsgBigBtn[tostring(btnType)] == true) then
        params[1].btnW = 157
        params[1].btnH = 141
    else
        params[1].btnW = 245
        params[1].btnH = 119
    end


    local titleObj = {}
    titleObj.url = "png/ui/windows/EndBattleWindow/open_new_title.png"
    titleObj.w = 250
    titleObj.h = 52

    ShowMultiChooseMessage(MainWindow, "", btnCount, params, titleObj)
    BlackMaskImg:setHide(false)
end




--真正的退出结算界面
function BackHomeView2()
    MainWindow:setEnable(false)
    if (NewGuanqiaFlag and LastGuanqiaFlag) then
        if( LastWindowName == nil or LastWindowName == "SelectBattleWindow" ) then
            LastWindowName = "BattleMainWindow"
        end
    end

    if (GuanQiaType == ACTIVITY_GUAN_QIA3_TYPE) then
        if( LastWindowName == nil or LastWindowName == "SelectBattleWindow" ) then
            LastWindowName = "WeeklyActivityBattleWindow"
        end
    end

    if (GuanQiaType == ACTIVITY_GUAN_QIA4_TYPE) then
        if( LastWindowName == nil or LastWindowName == "SelectBattleWindow" ) then
            LastWindowName = "HuaShanLunJianBattleWindow"
        end
    end

    if( LastWindowName == nil ) then
        LastWindowName = "SelectBattleWindow"
    end

    -- if (LastWindowName == "SelectBattleWindow") then

    if (CurHuiMuId ~= nil) then

        if (LastWindowName == "SelectBattleWindow") then

            local bos1 = ByteArrayOutputStream()
            bos1:writeUTF8(CurHuiMuId)
            local bis1 = OutputStreamToInputStream( bos1 )
            sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis1, "SelectBattleWindow",true)
        end
    end
    -- end

    GetGuideStep()
    if (GuideStep == GUIDE_SWALLOW_CARD or GuideStep == GUIDE_UPGRADE_HERO) then
        LastWindowName = "HomeWindow"
    end



    -- 进入吞噬面板
    if (LastWindowName == "SwallowHeroWindow") then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "SwallowHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        LastWindowName = "AllHerosWindow"
    end

    -- 进入转生面板
    if (LastWindowName == "UpgradeHeroWindow") then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "UpgradeHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        LastWindowName = "AllHerosWindow"
    end

    if (LastWindowName == "HeroTrainingWindow") then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroTrainingWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

        LastWindowName = "AllHerosWindow"
    end


    XCLOG("LastWindowName .. " .. LastWindowName)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName ) 
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    local bos2 = ByteArrayOutputStream()
    bos2:writeInt( BGTypeMain )
    local bis2 = OutputStreamToInputStream( bos2 )
    XCLOG( "EVENT_CHANGE_VIEW_BACKGROUND  Enter EndBattleWindow BackHomeView")
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis2, "UIMainView")
    XCLOG( "sendEvent  EVENT_CHANGE_VIEW_BACKGROUND_TYPE")

    DetailInfoData = nil
    FriendId = nil

    StopBackgroundMusic()

    if (LastWindowName == "SelectBattleWindow") then

        XCLOG( "LastWindowName == SelectBattleWindow")
        local bos = ByteArrayOutputStream()
        bos:writeUTF8(BGMusicSrcs["SelectBattle"] )
        bos:writeBool( true )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
        XCLOG( "sendEvent EVENT_CHANGE_MUSIC")
    end

    if (NewGuanqiaFlag and LastGuanqiaFlag) then
        XCLOG( "sendEvent EVENT_SHOW_NEW_HUIMU_EFFECT")
        sendEvent( EVENT_SHOW_NEW_HUIMU_EFFECT, nil, "BattleMainWindow",true)
    end

    NewGuanqiaFlag = false
    LastGuanqiaFlag = false
    FriendDetailFlag = false
    XCLOG( "BackHomeView2 ItemShopFlag change to false ")
    ItemShopFlag = false

end

function CheckSendNewGuideEvent(playerLevel)

    --奇遇向导
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity")
    local tmpInfo = json4lua_decode( json )

    if (playerLevel >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_UP_SKILL_FINAL) then
        return true
    end



    --比武大会向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena")
    tmpInfo = json4lua_decode( json )

    if (playerLevel >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_SPECIAL_MISSION_FINAL) then
        return true
    end

    if (GetGemChannels() ~= true) then
        --魂石向导
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBuySprit")
        tmpInfo = json4lua_decode( json )

        if (playerLevel >= tmpInfo.value and NewGuideStep == NEW_GUIDE_ARENA_FINAL) then
            return true
        end
    end

    --装备向导
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )

    if (playerLevel >= tmpInfo.value and NewGuideStep == 0) then
        return true
    end


    return false
end


--点击结算面板
function OnViewClick()


    if (ShowViewStage == 3 and SendFlag == true) then
        sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
        CheckFriend()   --检查是否有可加的好友
        -- BackHomeView()
    end

    if (ShowViewStage == 4) then
        --退出时检查等级向导
        BackHomeView()
    end
end

--检测是否有新武侠
function CheckNewHero()

    if (ShowViewStage == 3 and SendFlag == true) then
        XCLOG(" ShowViewStage == 3 and SendFlag == true ！")
        XCLOG("ArchiveHeros  >>>>>  " .. json4lua_encode(ArchiveHeros))
        --local heroId = GetNewCard()

        if (#ArchiveHeros > 0) then
        XCLOG("ArchiveHeros  >>>>>  " .. json4lua_encode(ArchiveHeros))
            XCLOG(" heroId ~= nil ！")
           ShowHeroInfo(ArchiveHeros[1])
        end
    end
end


--检测是否显示好友 
function CheckFriend()

    if (FriendId ~= nil and FriendId ~= "" and FriendId ~= "0") then
        XCLOG("CheckFriend 1 ")
        XCLOG("FriendId :  " .. tostring(FriendId))
        ShowFriend()
    else
        XCLOG("CheckFriend 2 ")
        BackHomeView()
    end

end

--获取新卡的id
function GetNewCard()
    if (#ArchiveHeros == 0 ) then
        return nil
    end

    local showId = ArchiveHeros[1]
    table.remove(ArchiveHeros, 1)
    return showId
end

--展示武侠
function ShowHeroInfo(heroId)

    -- CheckNextNewHero(heroId)

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( tostring(heroId) )
    bos2:writeBool( true )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_CHECK_NEXT_NEW_HERO, bis2, "NewHeroIntroWindow")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "NewHeroIntroWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    if (#ArchiveHeros > 0) then

        local showIDBos = ByteArrayOutputStream()

        local needShowIDJson = json4lua_encode(ArchiveHeros)
        showIDBos:writeUTF8( needShowIDJson )
        local showIDBis = OutputStreamToInputStream( showIDBos )
        XCLOG("needShowIDJson  >>>> " .. needShowIDJson)
        sendEvent( EVENT_NEED_SHOW_HERO_INFO, showIDBis, "HeroFullInfoWindow" )

    end
end


--展示好友
function ShowFriend()

    if (ShowViewStage == 3 and SendFlag == true and FriendDetailFlag == true) then

        ViewPlayShow(RewardView, 0, -640, "RewardViewMoveEnd")
        ViewPlayShow(FriendView, 640, 0, "FriendViewMoveEnd")

    end
end

function RewardViewMoveEnd()

end

function FriendViewMoveEnd()
    ShowViewStage = 4
end


--点击好友view
function OnDetailInfoClick(btn)

   -- CurSelectKey = tostring(btn:getTag())

    if (DetailInfoData ~= nil) then
        ShowDetailInfoView()
        return
    end

end

Aliance_Name = nil
Aliance_Icon = nil
--获取好友数据  回调
function CallEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "CallEnd ____  str : " .. str )


    FriendDetailFlag = true
    if (ec == 0) then

        DetailInfoData = json4lua_decode(str)
        if DetailInfoData.alliance_id ~= 0 then
            Aliance_Name = DetailInfoData.alliance_name
            Aliance_Icon = "png/ui/alliance/allianceIcon/icon_" .. DetailInfoData.alliance_icon..".png"
        else
            Aliance_Name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
            Aliance_Icon = ""
        end
        InitFriendView(DetailInfoData.player_info, nil, DetailInfoData)
        ShowFriend()
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&friendDataFail"), GetMultiLang("ml_EndBattleWindow&&relink"), nil, GetFriendData, nil, false)
    end


end

--显示好友详情
function ShowDetailInfoView()

    PlayerView:deleteAllSubView()
    InitFriendView(DetailInfoData.player_info, PlayerView, DetailInfoData)
    SetDetailInfoView()
    BackBtnDesc:setText(GetMultiLang("ml_EndBattleWindow&&detailInfo"))

    ViewPlayShow(FriendView, 0, -640, "")
    ViewPlayShow(FriendDetailView, 640, 0, "")
    ViewPlayShow(BackBtnView, -640, 0, "")
end

--显示好友详情
function SetDetailInfoView()
    CardIconView:deleteAllSubView()

    local playerInfo = DetailInfoData.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    DetailLevel:setText(GetMultiLang("ml_EndBattleWindow&&levelTitle").. " " .. playerInfo.level)
    DetailName:setText(playerInfo.customName)

    DetailVipView:deleteAllSubView()

    -- if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
        AddImageView(DetailVipView, "vipIcon", 0, 0,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
        DynamicImages["png/arena/v" .. vipLevel .. ".png"] = true
    -- end

    DetailArenaName:setText(Aliance_Name)
    OfficialStageToken:setImage(Aliance_Icon)

    local tmpString = json4lua_encode(DetailInfoData)
    DataCenterSetupTmpDataBase(tmpString)
    CurBattlePoint = 0

    local formation = DetailInfoData.user_formation.data[DetailInfoData.user_formation.currId+1]
    local leaderPos = DetailInfoData.user_formation.leaderPos
    local len = #formation
    for i=1, len do
        if (i == leaderPos) then
            AddOneFriendHero((i-1) * 107, -10, 105, 105, formation[i], true)
        else
            AddOneFriendHero((i-1) * 107, -10, 105, 105, formation[i])
        end
    end

    -- local extraFightingNum = GetExtraTeamCheerUpAttribFromTmpDB(len) 
    -- InitFriendAllianceSkillData()
    -- local extraFightingNum2 = GetExtraFriendAllianceFightingNum()
    -- local showBattlePoint = roundNumber(CurBattlePoint + extraFightingNum + extraFightingNum2)

    local showBattlePoint = playerInfo.battlePoint
    if showBattlePoint == nil or showBattlePoint == 0 then
        showBattlePoint = 1000
        XCLOG("异常！！！！！对方战力值存储错误")
    end
    DetailBattlePoint:setText(showBattlePoint)
end

-- --战力计算
-- function GetExtraTeamCheerUpAttribFromTmpDB( teamMemberCount )
--     DataCenterSetupTmpDataBase(json4lua_encode(DetailInfoData))    
--     CalculateExtraTeamCheerUpAttribFromTmpDB()

--     local t = ExtraTeamGetCheerUpAttribFromTmpDB()
--     XCLOG( "GetExtraTeamCheerUpAttribFromTmpDB json : " .. json4lua_encode(t) )

--     local extraFightingNum = ( t.HealthPoint*0.2 + t.AtkPoint*1 + t.DefPoint*1 + t.RecuPoint*0.2 ) * teamMemberCount

--     return extraFightingNum

-- end

--添加一个好友武侠头像
function AddOneFriendHero(iconX, iconY, iconW, iconH, key, leaderFlag)
    local cardData = DetailInfoData.user_card[tostring(key)]
    if (cardData == nil or cardData.cardId == nil) then

        local dataType = "light"
        local baseview = AddView( CardIconView, "itembaseview", iconX, iconY, iconW, iconH, false, false )
        local heroframe = AddImageView(baseview, "frame", 0, 0, iconW, iconH, false, false, false, "png/ui/frames/hero_frame_empty.png", true)
        DynamicImages["png/ui/frames/hero_frame_empty.png"] = true
        return
    end

    local str = DataCenterGetBattleAttribFromTmpDataBase(key)
    local tbl = json4lua_decode(str)
    CurBattlePoint = CurBattlePoint + tbl["BATTLE_RATING"]

    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardData.cardId)
    local data = json4lua_decode( json )

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]

    local baseview = AddView( CardIconView, "itembaseview", iconX, iconY, iconW, iconH, false, false )

    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)
    DynamicImages[heroBgUrl] = true

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
        local heroicon = AddImageView(baseview, "icon", 4, 4, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
        DynamicImages[ImageUrl] = true
    end



    local heroframe = AddImageView(baseview, "frame", 0, 0, iconW, iconH, false, false, false, heroFrameUrl, true)
    DynamicImages[heroFrameUrl] = true
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    DynamicImages["png/ui/icons/element_" .. dataType .. ".png"] = true
    local herobottomview = AddView(baseview, "bottomview", 10, iconH-15, 84, 19, false, false)


    local posX = 0
    local starUrl = ""
    local starView = nil
    local starCount = data.starLevel
    
    if starCount < 6 then
        if maxStarLevel > 5  then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            posX = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, -4, 22, 22, false, false, false, starUrl, true)
            else
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            end
            posX = posX + 18
        end
    end
    if data.starLevel > 5 then
        posX = 18 * 5
    end
    herobottomview:setSize(posX,19)
    herobottomview:setX( (iconW - posX)/2 )

    if (leaderFlag == true) then
        AddImageView(baseview, "teamIcon", 58, 0,  41, 43, false, false, false, "png/ui/icons/team_flag.png")
    end

    local ClickButton = AddButtonView( baseview, key, 0, 0, iconW, iconH, "OnHeroItemClicked", "", 10, ffffff, false)

end

--点击返回按钮
function OnBackBtnClick()
    if (UpFightFlag) then

        ViewPlayShow(UpFightView, 0, 640, "")
        ViewPlayShow(FriendView, -640, 0, "")
        ViewPlayShow(BackBtnView, 0, -640, "")

        UpFightFlag = false
        return
    end

    ViewPlayShow(FriendDetailView, 0, 640, "")
    ViewPlayShow(FriendView, -640, 0, "")
    ViewPlayShow(BackBtnView, 0, -640, "")
end



--view划入划出
function ViewPlayShow(view, curX, targetX, compFunc)
    local curY = view:getY()
    view:setPositionTrans(curX, curY, targetX, curY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "", compFunc, 0.5)
    view:setHide(false)
end


--添加特效
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1.2)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

--加侧下一个新的武侠
function CheckNextNewHero(_heroId)
    XCLOG(" in CheckNextNewHero ")
    local heroId = nil
    if (_heroId == nil) then
        heroId = GetNewCard()
    else
        heroId = _heroId
    end

    if (heroId ~= nil) then

        ShowHeroFlag = true
        local len = #ArchiveHeros
        XCLOG("len" .. len)
        local tempLastName = nil

        tempLastName = "NewHeroIntroWindow"
        needCheckFlag = true

        local lastWindowBos = ByteArrayOutputStream()
        lastWindowBos:writeUTF8( tempLastName )
        local lastWindowBis = OutputStreamToInputStream( lastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_FOR_NEWHEROINFO, lastWindowBis, "HeroFullInfoWindow" )

        local bos2 = ByteArrayOutputStream()
        bos2:writeUTF8( tostring(heroId) )
        bos2:writeBool( true )
        local bis2 = OutputStreamToInputStream( bos2 )
        sendEvent( EVENT_CHECK_NEXT_NEW_HERO, bis2, "NewHeroIntroWindow")
    else

        local bos2 = ByteArrayOutputStream()
        bos2:writeUTF8( "-1" )
        bos2:writeBool( false )
        local bis2 = OutputStreamToInputStream( bos2 )
        sendEvent( EVENT_CHECK_NEXT_NEW_HERO, bis2, "NewHeroIntroWindow")

        local lastWindowBos = ByteArrayOutputStream()
        lastWindowBos:writeUTF8( "EndBattleWindow" )
        local lastWindowBis = OutputStreamToInputStream( lastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_FOR_NEWHEROINFO, lastWindowBis, "HeroFullInfoWindow" )
    end

end


--获取好友数据
function GetFriendData()
    if (FriendId == nil or FriendId == "" or FriendId == "0") then
        return
    end


    local DataTable = {}
    DataTable[1] = "User.viewUserDetail"
    DataTable[2] = {FriendId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CallEnd", 1, true, false)
end


--发送申请好友
function SendFriendMsg(btn)

    MainWindow:setEnable(false)


    local DataTable = {}
    DataTable[1] = "Msg.sendFriendMsg"
    DataTable[2] = {FriendId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendFriendMsgEnd", 1, true, false)

end


--发送申请好友 回调
function SendFriendMsgEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "SendFriendMsgEnd  str : " .. str )
    if (ec == 0) then

        local message = nil
        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            message = GetMultiLang("ml_FriendListWindow&&targetFriendMax")
        elseif (tmpTable.flag == 2) then
            message = GetMultiLang("ml_FriendListWindow&&yourFriendMax")
        elseif (tmpTable.flag == 3) then
            message = GetMultiLang("ml_FriendListWindow&&hasFriend")
        else
            message = GetMultiLang("ml_FriendListWindow&&applySuccess")
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, BackHomeView, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&addFriendFail"), nil, nil, BackHomeView, nil, false)
    end

    MainWindow:setEnable(true)
end



function GetLevelDataByKey(key)
    XCLOG("key ;;;;; >>  " .. key)
    local jsonStr = DataCenterGetUserArchiveObjectString("user_level&&" .. key)
    return json4lua_decode(jsonStr)
end

function GetItemBaseDataByKey(key)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode(jsonStr)
end

function GetCardBaseDataBykey(key)
    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. key)
    return json4lua_decode(jsonStr)
end


function PlayBGMusic()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( BGMusicSrcs["BattleEnd"] )
    bos:writeBool( false )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
end


function OnUpFightBtnClick()
    UpFightView:setHide(false)
    BackBtnDesc:setText(GetMultiLang("ml_EndBattleWindow&&upFight"))
    UpFightFlag = true

    RightPart:scrollToTop()

    ViewPlayShow(FriendView, 0, -640, "RewardViewMoveEnd")
    ViewPlayShow(UpFightView, 640, 0, "FriendViewMoveEnd")
    ViewPlayShow(BackBtnView, -640, 0, "")
end


--检测是否要显示我要变强
function CheckShowUpFightBtn(pData)

    do return false end

	local data = pData
	if (data == nil) then
		data = PlayerData
	end

    if (data.level < 3) then
        return false
    end

    if (ItemShopFlag == true) then
        return false
    end


    GetGuideStep()

    if (GuideStep == GUIDE_SWALLOW_CARD or GuideStep == GUIDE_UPGRADE_HERO) then
        return false
    end



    GetNewGuideStep()

    XCLOG("data.level .. : " .. data.level)
    XCLOG("NewGuideStep .. : " .. NewGuideStep)

    --奇遇向导
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity")
    local tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_UP_SKILL_FINAL) then
        return false
    end




    --比武大会向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and NewGuideStep <= NEW_GUIDE_SPECIAL_MISSION_FINAL) then
        return false
    end

    if (GetGemChannels() ~= true) then
        --魂石向导
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBuySprit")
        tmpInfo = json4lua_decode( json )

        if (data.level >= tmpInfo.value and NewGuideStep == NEW_GUIDE_ARENA_FINAL) then
            return false
        end
    end


    --装备向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and NewGuideStep == 0) then
        return false
    end



    --附灵向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
    tmpInfo = json4lua_decode( json )
 
    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == nil) then
        return false
    end

    --名将楼向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMINGJIANGLOU")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == nil) then
        return false
    end

    --炼化神殿向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] == nil) then
        return false
    end

    --活动关卡向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] == nil) then
        return false
    end

    --武侠培养向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTraining")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_HERO_TRAINING] == nil) then
        return false
    end

    --武侠突破向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelBreakthrough")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_BREAK_THROGH] == nil) then
        return false
    end

    --论剑向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelHuashan")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] == nil) then
        return false
    end
    
    
    --技能向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == nil) then

        return false
    end

    --帮派向导
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelAlliance")
    tmpInfo = json4lua_decode( json )

    if (data.level >= tmpInfo.value and LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] == nil) then

        return false
    end


    --确定要显示 调换位置
    if (ChangeUpFightListFlag == 1) then

        ChangeUpFightListPosition()
        ChangeUpFightListFlag = 0
    else
        ChangeUpFightListFlag = ChangeUpFightListFlag + 1
    end

    return true

end


--每次显示战力提升 需要转换列表位置
function ChangeUpFightListPosition()


    local data = nil
    local lastData = nil
    local len = #UpFightData

    local moveToX = UpFightData[len].px
    local moveToY = UpFightData[len].py

    local tempX = 0
    local tempY = 0

    for i = 1, len do
        data = UpFightData[i]
        tempX = data.px
        tempY = data.py

        data.px = moveToX
        data.py = moveToY

        data.baseview:setX(data.px)
        data.baseview:setY(data.py)

        moveToX = tempX
        moveToY = tempY

    end

end

--刷新提升战力按钮
function RefreshUpFightBtn(pData)
	local data = pData
	if (data == nil) then
		data = PlayerData
	end

    local playerLevel = data.level

    local linkBtn = nil
    local richText = nil

    local len = #UpFightData
    for i=1, len do

        linkBtn = UpFightData[i].linkBtn
        richText = UpFightData[i].richText


        if (playerLevel >= UpFightData[i].openLevel) then

            linkBtn:setEnable(true)
            linkBtn:enableBrightnessDecay(1)

            richText:rtClear()
            richText:rtAppendText(UpFightData[i].desc, "Default-24", 24, UpFightData[i].fontColor, "")
        else

            linkBtn:setEnable(false)
            linkBtn:enableBrightnessDecay(0.4)

            richText:rtClear()
            richText:rtAppendText(GetMultiLang2("ml_EndBattleWindow&&levelLimit", 1, UpFightData[i].openLevel), "Default-24", 24, "ffffffff", "")
        end
    end

end


--退出结算
function OnContinueBtnClick()

    BackHomeView2()
end




function SortItemBySortId(a, b)

    return a.sortId < b.sortId
end


--添加英雄伤害结算
function SetBattleInfoValue(dataStr, friendDataStr)


    if (dataStr == nil) then
        BattleInfoData = {}
    else
        BattleInfoData = json4lua_decode(dataStr)
    end



    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation&&data")
    local curTeamId = GetDataCenterInfoTool("UserArchive&&user_formation&&currId")
    local curTeamData = userFormation[curTeamId+1]

    XCLOG("curTeamData : " .. json4lua_encode(curTeamData))

    NeedShowPlaySubViews = nil
    NeedShowPlaySubViews = {}

    local curHeroKey = nil
    local curArchiveData = nil

    local ShowTable = {}
    for i=1, 5 do

        curHeroKey = nil
        curArchiveData = nil
        for j=1, 5 do
            if (curTeamData[j] ~= nil) then
                if (curTeamData[j] == 0) then
                    table.remove(curTeamData, j)
                    j = j - 1

                else
                    curHeroKey = curTeamData[j]
                    curArchiveData = GetDataCenterInfoTool("UserArchive&&user_card", curHeroKey)
                    table.remove(curTeamData, j)
                    break
                end
            end
        end

        table.insert(ShowTable, curArchiveData)

    end


    if (friendDataStr ~= nil) then
        local friendData = json4lua_decode(friendDataStr)

        local tmpFriendAttrib, tmpFriendInstanceInfo = FriendUID2AttribInfo(friendData.FriendUID)
        if (tmpFriendInstanceInfo ~= nil) then

            tmpFriendInstanceInfo.id = "-1"
            BattleInfoData["-1"] = friendData.AP

            table.insert(ShowTable, tmpFriendInstanceInfo)
        end
    end


    local maxDamage = GetBattleMaxDamage()
    for i=1, 6 do

        AddOneBattleSubView(ShowTable[i], i, maxDamage)
    end

end

NeedShowPlaySubViews = {}
--添加一个伤害结算
function AddOneBattleSubView(archiveData, index, maxDamage)

    XCLOG(" in AddOneBattleSubView " )
    XCLOG(" index:  " .. tostring(index) )
    XCLOG(" maxDamage:  " .. tostring(maxDamage) )


    XCLOG(">>>>>archiveData 1 : " .. tostring(json4lua_encode(archiveData)))
    if (archiveData == nil) then

        BattleSubViews[index]:setHide(true)
        return
    end

    BattleSubViews[index]:setHide(false)

    XCLOG(">>>>>archiveData 2 : " .. tostring(json4lua_encode(archiveData)))
    local baseData = GetDataCenterInfoTool("card_base", archiveData.cardId)
    XCLOG(">>>>>baseData : " .. tostring(json4lua_encode(baseData)))

    --武侠属性
    local dataType = CARD_ELEMENT_DICT[baseData.elementAttr]
    local iconUrl = "png/ui/icons/element_" .. dataType .. ".png"
    thisGroup:RetainImage(iconUrl)
    SubViewElementIcons[index]:setImage(iconUrl)

    --武侠名称
    local advLevel = ""
    if (archiveData.advLevel ~= nil and archiveData.advLevel ~= 0) then
        advLevel = " +" .. archiveData.advLevel
    end

    XCLOG(" SubViewDamageNums[index]:getText : " .. SubViewDamageNums[index]:getText())
    XCLOG("SubViewDamagindexeNums : " .. index)
    XCLOG("baseData.name : " .. baseData.name)
    XCLOG("advLevel : " .. advLevel)
    SubViewHeroNameS[index]:setText(baseData.name .. advLevel)
    local fontColor = GetHeroColor(baseData.id)
    SubViewHeroNameS[index]:setColor(fontColor)

    XCLOG("=========")

    SubViewDamageBars[index]:setSize(0, DamageBarHeight)
    SubViewDamageNums[index]:setText(0)

    local curDamage = BattleInfoData[tostring(archiveData.id)]
    if (curDamage == nil) then
        return
    end
    NeedShowPlaySubViews[index] = {}
    NeedShowPlaySubViews[index].width = curDamage / maxDamage * DamageBatTotalLen
    NeedShowPlaySubViews[index].num = curDamage


end


--获得武侠颜色
function GetHeroColor(cardId)

    local talent = GetDataCenterInfoTool("card_base", cardId .. "&&talent")

    local fontColor = nil
    if talent <= 10 then
        fontColor = FONT_COLOR_GREEN
    elseif talent < 13 then
        fontColor = FONT_COLOR_BLUE
    elseif talent < 15 then
        fontColor = FONT_COLOR_PURPLE
    else
        fontColor = "FFFF9900"--FONT_COLOR_ORANGE
    end

    return fontColor

end


--获取武侠最大伤害数值
function GetBattleMaxDamage()
    XCLOG(" in GetBattleMaxDamage")

    local maxDamage = 0
    for key, value in pairs(BattleInfoData) do

        if (value > maxDamage) then
            maxDamage = value
        end
    end

    return maxDamage

end

--获得好友各项属性
function FriendUID2AttribInfo(FriendUID)
    local str1, str2 = DataCenterGetFriendAttribString(FriendUID)
    local tbl1 = json4lua_decode(str1)  -- info for battle
    local tbl2 = json4lua_decode(str2)  -- instance info
    return tbl1, tbl2
end





ShowDetailFlag = false
--点击好友武侠头像 显示详情
function OnHeroItemClicked(btn)

    ShowDetailFlag = true

    DataCenterSetupTmpDataBase(json4lua_encode(DetailInfoData))

    local tag = btn:getTag()
    local curHeroId = tag

    XCLOG("OnHeroItemClicked   curHeroId : " .. curHeroId)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( curHeroId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_FRIEND_HERO_INFO_ID, bis, "HeroFullInfoWindow" )

    local bos3 = ByteArrayOutputStream()
    bos3:writeUTF8( "HeroFullInfoWindow" )
    bos3:writeBool( true )
    bos3:writeBool( true )
    bos3:writeBool( true )
    local bis3 = OutputStreamToInputStream( bos3 )
    sendEvent( EVENT_OPEN_WINDOW, bis3, "UIMainView")

end


--关闭战力提升浮动窗口
function CloseImproveFightTip()

    sendEvent( EVENT_CLOSE_IMPROVE_FIGHT_VIEW, nil, "MessageLayer")

end


-- *************************************************
-- onEvent Functions
-- *************************************************








-- *************************************************
-- 新手向导
-- *************************************************
ClientEventData = nil
GuideStep = nil

function GetGuideStep()
    GuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end

end


NewGuideStep = nil
function GetNewGuideStep()

    NewGuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.newGuide then
        NewGuideStep = ClientEventData.newGuide
    else
        ClientEventData.newGuide = 0
    end

end


LevelGuideData = nil
function GetLevelGuideData()

    LevelGuideData = {}
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.levelGuide then
        LevelGuideData = ClientEventData.levelGuide
    end

end



function RequestBackEndToRecordNewGuideStep(DataTable)
    if NewGuideStep == 0 or NewGuideStep == NEW_GUIDE_UP_SKILL or NewGuideStep == NEW_GUIDE_UP_SKILL_FINAL or NewGuideStep == NEW_GUIDE_ACTIVITY_FINAL
        or NewGuideStep == NEW_GUIDE_SPECIAL_MISSION_FINAL or NewGuideStep == NEW_GUIDE_ARENA_FINAL then

        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        DataTable[3] = {obj, NewGuideStepName[NewGuideStep]}

        -- UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end



function RequestBackEndToRecordNewGuideStep2()
    if NewGuideStep == 0 or NewGuideStep == NEW_GUIDE_UP_SKILL or NewGuideStep == NEW_GUIDE_UP_SKILL_FINAL or NewGuideStep == NEW_GUIDE_ACTIVITY_FINAL
    or NewGuideStep == NEW_GUIDE_SPECIAL_MISSION_FINAL or NewGuideStep == NEW_GUIDE_ARENA_FINAL then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)
    end
end



function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 1 then
        ClearRookieGuideMask()
        ClientEventData.levelGuide = LevelGuideData
        local obj = {}
        obj.levelGuide = ClientEventData.levelGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, LevelGuideType .. LevelGuideData[LevelGuideType]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)

        UpdateDateCenterForClientEvent()
    end
end



-- *************************************************
-- 检查资源包 start
-- *************************************************

-- 初始化资源包下载提示的显示单元 
function InitCheckResourcePanelView()
    ResourceDownloadTipView = MainWindow_ResourceDownloadTipView
    ResourceDonwLoadTipContent = MainWindow_ResourceDownloadTipView_Content
    ConfirmButtonLabel = MainWindow_ResourceDownloadTipView_ConfirmButtonLabel
    -- CancelButtonLabel = MainWindow_ResourceDownloadTipView_CancelButtonLabel
    WifiTipLabel = MainWindow_ResourceDownloadTipView_TipLabel

    ResourceDonwLoadTipContent:rtClear()
    ResourceDonwLoadTipContent:rtAppendText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_title") .. "\n", "Default-18", 18,"ffffffff")
    ResourceDonwLoadTipContent:rtAppendText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_content"),"Default-18", 18 ,"ffffffff")

    WifiTipLabel:setText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_wifi_content") )

    ConfirmButtonLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )
    -- CancelButtonLabel:setText( GetMultiLang("ml_GeneralLang&&cancle") )
    ConfirmButtonLabel:setTouchEnable(0)

    ResetResourceDownloadInfo()
end

-- 重置资源包下载相关参数 
function ResetResourceDownloadInfo()
    -- ShouldShowGetDownloadRewardTip = false                  --本次是否需要领取奖励

    DownLoadSuccessStatusTable = {}
    DownLoadSuccessStatusTable[1] = {}
    DownLoadSuccessStatusTable[1].type = kResourceAddonTypeRole
    DownLoadSuccessStatusTable[1].successed = false
    DownLoadSuccessStatusTable[2] = {}
    DownLoadSuccessStatusTable[2].type = kResourceAddonTypeChapter
    DownLoadSuccessStatusTable[2].successed = false
    DownLoadSuccessStatusTable[3] = {}
    DownLoadSuccessStatusTable[3].type = kResourceAddonTypeUI
    DownLoadSuccessStatusTable[3].successed = false
end

-- 初始化资源包下载状态，看已经下载了哪几类资源包
function InitResourceDownloadStatus()
    local length = #DownLoadSuccessStatusTable
    for i=1,length do
        DownLoadSuccessStatusTable[i].successed = StartResourceAddonCheck(DownLoadSuccessStatusTable[i].type)
    end
    if CurChannelID==CHANNEL_APP_STORE then
        --Appstore不下载UI和地图资源包
        DownLoadSuccessStatusTable[2].successed = true
        DownLoadSuccessStatusTable[3].successed = true
    end
end

-- 显示资源包下载提示面板
function ShowDownLoadResourceAddOnTip()
    XCLOG( "Enter ShowDownLoadResourceAddOnTip")
    InitResourceDownloadStatus()
    ResourceDownloadTipView:setHide(false)
end

-- 关闭资源包下载提示面板
function CloseDownLoadResourceAddOnTip()
    XCLOG( "Enter CloseDownLoadResourceAddOnTip" )
    ResourceDownloadTipView:setHide(true)
end

ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT = "role_resource_download_choise_event"
ResourceDownloadEventTable = {}
ResourceDownloadEventTable["role_resource_download_choise_event_ok"]       = 70000
ResourceDownloadEventTable["role_resource_download_choise_event_cancel"]   = 70001
-- 点击确定下载
function OnConfirmRerouscePackDownLoad()
    -- CloseDownLoadResourceAddOnTip()
    OnDownLoadResourceConfirmed()

    local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
    local key = ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT
    if ReadDataFromDisk( dataType, key )~="1" then
        --统计下载资源面吧的点击选择，每个帐号仅统计一次
        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_ok" ) ] )
        WriteDataToDisk( dataType, key, "1" )
    end
end

-- 点击取消下载
function OnCancelRerouscePackDownLoad()
    -- CloseDownLoadResourceAddOnTip()
    if CheckResourceAddonJobState(kResourceAddonTypeRole)==false and DownLoadSuccessStatusTable[1].successed==true and DownLoadSuccessStatusTable[2].successed==true
        and DownLoadSuccessStatusTable[3].successed==true  then
        -- 之前下载过资源，但是后台标记上没有，记上标记给玩家奖励(此种情况一般是小号)
        SetupUserAddonPreference(kResourceAddonTypeRole,OnSetupUserAddonPreferenceCallback )
    else
        ResourceDownloadTipView:setHide(true)   --领过，并且本地有资源，无需下载
    end

    local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
    local key = ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT
    if ReadDataFromDisk( dataType, key )~="1" then
        --统计下载资源面吧的点击选择，每个帐号仅统计一次
        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_cancel" ) ] )
        WriteDataToDisk( dataType, key, "1" )
    end
end

-- 开始下载 
function OnDownLoadResourceConfirmed()
    XCLOG( "Enter OnDownLoadResourceConfirmed")
    if CheckResourceAddonJobState(kResourceAddonTypeRole)==false then
        -- 在后台无下载记录，请求后台
            -- ShouldShowGetDownloadRewardTip = true
        SetupUserAddonPreference(kResourceAddonTypeRole,OnSetupUserAddonPreferenceCallback )
    else
        if DownLoadSuccessStatusTable[1].successed==false or DownLoadSuccessStatusTable[2].successed==false or DownLoadSuccessStatusTable[3].successed==false then
            --在后台有过下载记录，本地缺少资源，开始下载
            StartDownload()
        end
    end
end


-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallback")
    if success==true then
        --成功，开始下载
        if DownLoadSuccessStatusTable[1].successed==false or DownLoadSuccessStatusTable[2].successed==false or DownLoadSuccessStatusTable[3].successed==false then
            --本地没有资源，开始下载
            StartDownload()
        end
        ResourceDownloadTipView:setHide(true)   --只有在后台校验成功的时候，才能关闭面板
    else
        --失败
        ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 1 )
    end
end

-- 开始资源下载
function StartDownload()
    DownloadResourceAddon( not(DownLoadSuccessStatusTable[1].successed), not(DownLoadSuccessStatusTable[2].successed), not(DownLoadSuccessStatusTable[3].successed) ) 
end

--资源下载完成
function OnDownLoadResourceComplete()
    XCLOG( "Enter OnDownLoadResourceComplete")
    --进行资源校验
    local resourceTypeLength = #DownLoadSuccessStatusTable
    local allSuccessed = true
    for i=1,resourceTypeLength do
        if CheckResourceAddonFlagFromStorage( DownLoadSuccessStatusTable[i].type )==true or DownLoadSuccessStatusTable[i].successed==true then
            DownLoadSuccessStatusTable[i].successed = true
        else
            allSuccessed = false
        end
    end

    -- 有下载不成功的资源，提示玩家重新下载
    if allSuccessed==false then 
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_GeneralLang&&resource_download_tip_role_failed"), "", "", StartDownload, nil, true )
    -- else
    --     if ShouldShowGetDownloadRewardTip == true then
    --         ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_role_download_success") )      --提示玩家领取奖励
    --     end
    end
end

-- *************************************************
-- 检查资源包 end
-- *************************************************














