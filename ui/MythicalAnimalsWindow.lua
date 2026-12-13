-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON     = 0
kOFF    = 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP                  = 0
local ANCHOR_BOTTOM               = 1 
local ANCHOR_LEFT                 = 2 
local ANCHOR_RIGHT                = 3
local ANCHOR_CENTER               = 4 
local ANCHOR_TOPLEFT              = 5
local ANCHOR_TOPRIGHT             = 6
local ANCHOR_BOTTOMLEFT           = 7 
local ANCHOR_BOTTOMRIGHT          = 8

local SELECT_SHENSHOU_VIEW        = 1
local SELECT_SHENGJI_VIEW         = 2
local SELECT_SHENGXING_VIEW       = 3
local SELECT_BEIDGONGJINENG_VIEW  = 4

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
IsBuyMultiSkill                 = true       --是否十连购买技能
SelectViewType                  = 1          --默认选中神兽
IsPlaySkillEffect               = false      --十连或者单抽是否播放动画
SkillStaticData                 = {}         --被动技能静态数据
SelectPos                       = 1

PetPassiveSkillMaxNum           = 10          --被动技能最大格子数
CurrentPassiveSkillGridNum      = 0          -- 当前被动技能开启的数量
PetTalent                       = 1          -- 神兽的资质
PetPassiveSkillLowTalentGridNum = 5          -- 神兽低资质的格子数量
PassivePageSkillTable           = {}         --被动技能分页新增多个被动技能
PassivePageSkillMask            = nil        --被动技能分页列表遮罩 用于低品质神兽
PetPagePassiveSkillTable        = {}         --神兽分页被动技能列表
PetPagePassiveSkillMask         = nil        --神兽分页被动技能遮罩
IsShowNewAddedPassiveSkill      = true       --是否展示新增加的被动技能格子
CurrentPetSkinMaxGridNum        = 0          --当前神兽皮肤的最大格子数
PetPassiveSkillGridStarLevel    = 10   
PetSkinsData                    = {}       

SkillFrame                  = {}
SkillFrame[1]               = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
SkillFrame[2]               = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
SkillFrame[3]               = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
SkillFrame[4]               = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
SkillFrame[5]               = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
SkillFrame[6]               = "png/ui/windows/AllianceFactoryCopy/frame_silver.png"
SkillFrame[7]               = "png/ui/windows/AllianceFactoryCopy/frame_golden.png"

--被动技能预览
GOLDEN_TYPE = 7
SILVER_TYPE = 6
RED_TYPE    = 5
ORANGE_TYPE = 4
PURE_TYPE   = 3
BLUE_TYPE   = 2
GREEN_TYPE  = 1

local passiveSkillFrameSrcArray = {}
passiveSkillFrameSrcArray[GREEN_TYPE]   = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
passiveSkillFrameSrcArray[BLUE_TYPE]    = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
passiveSkillFrameSrcArray[PURE_TYPE]    = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
passiveSkillFrameSrcArray[ORANGE_TYPE]  = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
passiveSkillFrameSrcArray[RED_TYPE]     = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
passiveSkillFrameSrcArray[SILVER_TYPE]  = "png/ui/windows/AllianceFactoryCopy/frame_silver.png"
passiveSkillFrameSrcArray[GOLDEN_TYPE]  = "png/ui/windows/AllianceFactoryCopy/frame_golden.png"

SkillBg                     = {}
SkillBg[1]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png"
SkillBg[2]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png"
SkillBg[3]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png"
SkillBg[4]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png"
SkillBg[5]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png"
SkillBg[6]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_silver_bg.png"
SkillBg[7]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_golden_bg.png"




SkillNameColor              = {}
SkillNameColor[1]           = FONT_COLOR_GREEN
SkillNameColor[2]           = FONT_COLOR_BLUE
SkillNameColor[3]           = FONT_COLOR_PURPLE
SkillNameColor[4]           = FONT_COLOR_ORANGE
SkillNameColor[5]           = FONT_COLOR_RED
SkillNameColor[6]           = FONT_COLOR_SILVER
SkillNameColor[7]           = FONT_COLOR_GOLDEN



-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum                      = 0
local TimerInterval                 = {}
local TimeStamp                     = {}
local TimerFunction                 = {}
local TimerState                    = {}
local TimerUserData                 = {}

function TimerInitialization()
    TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
    TimerInterval[TimerNum]     = Interval
    TimerFunction[TimerNum]     = EventFunction
    TimeStamp[TimerNum]         = 0
    TimerState[TimerNum]        = kOFF
    TimerUserData[TimerNum]     = UserData
    local oldTimerNum           = TimerNum
    TimerNum                    = TimerNum + 1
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
        TimerState[timer]   = kOFF
        TimeStamp[timer]        = 0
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
    InitializationOnshow()  --标题，帮派名，等级
    FBAdsOnShow()
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    GetUserPetData()
    if SelectViewType == SELECT_BEIDGONGJINENG_VIEW then
        OnBeiDongJiNengButtonPressed()
        SelectViewType = 1
    elseif SelectViewType == SELECT_SHENSHOU_VIEW then
        OnShenShouButtonPressed()
    end 
end



function onHide()
    thisGroup:ReleaseAllDynamicImage()
    DeleteRoles()
end

function DeleteRoles( )
    if PetRole ~= nil then
        DeleteRole(PetView, PetRole)
        PetRole = nil
    end
    if UpgradeStarLevelRole ~= nil then
        DeleteRole(ShenShouStandView, UpgradeStarLevelRole)
        UpgradeStarLevelRole = nil
    end
    if PetLevelRole ~= nil then
        DeleteRole(ShenShouLevelStandView, PetLevelRole)
        PetLevelRole = nil
    end
end

function onLoad()    
    GeneralInitialization()
    InitializationXML()
    InitMultiLang()
    GetSkillStaticData()        --获取被动技能的静态数据
    UpgradeStarButtonAction()   --升星属性箭头动画
    GetPassiveSkillData()       --被动技能预览数据
    CreatePassiveSkillList()    --创建被动技能预览列表
    CreateParticle()            --创建升星 ，升级云雾动画
    ActionParserInitialization(true) 
    SliderDataInit()
    --新增被动技能格子
    if IsShowPetPassiveSkillAddedPosition() == true then
        IsShowNewAddedPassiveSkill = true
        PetPassiveSkillView:setHide(true)
        PetPagePassiveSkillView:setHide(false)
        BDJNPassiveSkillView:setHide(true)
        PassivePageNewSkillView:setHide(false)
    else
        IsShowNewAddedPassiveSkill = false
        PetPagePassiveSkillView:setHide(true)
        PetPassiveSkillView:setHide(false)
        PassivePageNewSkillView:setHide(true)
        BDJNPassiveSkillView:setHide(false)
    end
    XCLOG("IsShowPetPassiveSkillAddedPosition: "..tostring(IsShowPetPassiveSkillAddedPosition()))
    FBAdsOnLoad()
end

function onEvent(msgid, is)
    XCLOG("ok in mythicalanimalswindow onEvent...");
    if msgid == EVENT_GAME_LOG_OUT then

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_PAGE_FLIP then
        PageScoreEvent()

    elseif msgid == EVENT_PASSIVESKILL_BACK then
        SelectViewType = is:readInt()
        XCLOG("SelectViewType..."..SelectViewType)
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in mythicalanimalswindow onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in mythicalanimalswindow onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)        
    end
end

function InitializationXML()
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png") 
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png") 
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png") 
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png") 
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png")
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_silver_bg.png")
    thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_golden_bg.png")
    for i = 1, 7 do
        thisGroup:RetainImage(passiveSkillFrameSrcArray[i])
    end

    AlianceNameLabel = MainView_TitleView_AllianceNameTf
    AlianceLevelLabel = MainView_TitleView_LevelTf
    ShenShouView = MainView_PagingView_ShenShouView
    ShengJiView = MainView_PagingView_ShengJiView
    ShengXingView = MainView_PagingView_ShengXingView
    BeiDongJiNengView = MainView_PagingView_BeiDongJiNengView
    ShenShouBarSelected = MainView_PagingTitleView_PagingShenShou_selected
    ShenShouBarUnSelected = MainView_PagingTitleView_PagingShenShou_unSelected
    ShenShouBarLabel = MainView_PagingTitleView_PagingShenShou_AllianceNameTf
    ShenShouBarButton = MainView_PagingTitleView_PagingShenShou_ShenShouButton
    ShengJiBarSelected = MainView_PagingTitleView_PagingShengJi_selected
    ShengJiBarUnSelected = MainView_PagingTitleView_PagingShengJi_unSelected
    ShengJiBarLabel = MainView_PagingTitleView_PagingShengJi_AllianceNameTf
    ShengJiBarButton = MainView_PagingTitleView_PagingShengJi_ShengJiButton
    ShengXingBarSelected = MainView_PagingTitleView_PagingShengXing_selected
    ShengXingBarUnSelected = MainView_PagingTitleView_PagingShengXing_unSelected
    ShengXingBarLabel = MainView_PagingTitleView_PagingShengXing_AllianceNameTf
    ShengXingBarButton = MainView_PagingTitleView_PagingShengXing_ShengXingButton
    BeiDongJiNengBarSelected = MainView_PagingTitleView_PagingBeiDongJiNeng_selected
    BeiDongJiNengBarUnSelected = MainView_PagingTitleView_PagingBeiDongJiNeng_unSelected
    BeiDongJiNengBarLabel = MainView_PagingTitleView_PagingBeiDongJiNeng_AllianceNameTf
    BeiDongJiNengBarButton = MainView_PagingTitleView_PagingBeiDongJiNeng_BeiDongJiNengButton
    ShenShouNameLabel = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_ShenShouNameTf
    ResetShenShouNameLabel = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_ResetNameTf
    ShenShouNameEditor = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_SearchNameEditor
    PassiveSkillList = MainView_ShowSkillView_SkillListView_PassiveSkillList
    PetStarLabel   = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevel1
    PetStarImage   = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevel2
    PetBloodNum    = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_BloodNum
    PetHurtAbs     = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbs
    PetLevel       = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_LevelName
    PetResume      = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_Resuem
    PetHurtAbsFree = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsFree
    FightNumTf     = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_FightNum
    LearnPassSkillButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_LearnPassSkillButton
    LearnPassSkillLabl = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_LearnPassSkillLabl
    PetSkillList = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView
    PetPassiveSkillView = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView

    EggView = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetEggView
    EggImage = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetEggView_Egg
    PetView = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetView

    FuHuaButton = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_FuHuaButton
    FuHuaTf = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_FuHuaTf
    PiFuButton = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PiFuButton
    PiFuTf = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PiFuTf

    ResetNameTf = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_ResetNameTf
    SearchNameEditor = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_SearchNameEditor
    ShenShouNameTf = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouNameView_ShenShouNameTf

    SkillName = MainView_SkillTipView_SkillTipView_SkillName
    BGIcon = MainView_SkillTipView_SkillTipView_BGIcon
    SkillDetail = MainView_SkillTipView_SkillTipView_SkillDetail
    BGFrame = MainView_SkillTipView_SkillTipView_BGFrame
    ColorName = MainView_SkillTipView_SkillTipView_ColorName

    UpgradeBloodBegin = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeBloodBegin
    UpgradeBloodEnd  = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeBloodEnd
    UpgradeResuemStar = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeResuemStar
    UpgradeResuemEnd = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeResuemEnd
    UpgradeHurtAbsBegin = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtAbsBegin
    UpgradeHurtAbsEnd = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtAbsEnd
    UpgradeHurtFreeBegin = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtFreeBegin
    UpgradeHurtFreeEnd = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtFreeEnd

    UpgradeStarLevelButton = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeStarLevelButton
    UpgradeStarImageOn = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeStarImageOn
    UpgradeStarImage = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeStarImage

    ShenShouStandView = MainView_PagingView_ShengXingView_ShengXingMessageView_ShenShouStandView
    UpgradeView = MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeView

    ShenShouLevelStandView = MainView_PagingView_ShengJiView_ShengJiMessageView_ShenShouLevelStandView
    UpgradeLeveView = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeLeveView

    NoticeInfo = MainView_PagingView_ShengXingView_ShengXingMessageView_NoticeInfo

    SwallowList = MainView_UpgradeSwallowView_SwallowListView_SwallowList

    expLabel   = MainView_PagingView_ShengJiView_ShengJiMessageView_expLabel
    UpgradeLevel = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeLevel
    UpgradeStar = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeStar
    UpgradeHurtAbs = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtAbs
    UpgradeHurtFree = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtFree
    UpgradeBlood = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeBlood
    UpgradeResuem = MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeResuem

    SlideItem = MainView_SwallowArticleCountView_SlideItem
    SlideStripC = MainView_SwallowArticleCountView_SlideStripC
    SlideStripL = MainView_SwallowArticleCountView_SlideStripL
    SlideBgR = MainView_SwallowArticleCountView_SlideBgR

    BDJNEmptyView = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView
    BDJNEquipView = MainView_PagingView_BeiDongJiNengView_BDJNEquipView
    GetFreePassviewSkillButton2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_GetFreePassviewSkillButton2
    LingWuSkillButton = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_LingWuSkillButton


    passiveSkillBg1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_passiveSkillBg
    SkillHeadIcon1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_SkillHeadIcon
    SkillInfo1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_SkillInfo
    YuanBaoIcon1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_YuanBaoIcon
    YuanBaoLabel1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_YuanBaoLabel

    passiveSkillBg2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_passiveSkillBg1
    SkillHeadIcon2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_SkillHeadIcon1
    SkillInfo2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_SkillInfo1


    passiveSkillBg3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_passiveSkillBg2
    -- SkillHeadIcon3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_SkillHeadIcon2
    SkillInfo3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_SkillInfo2
    YuanBaoIcon3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_YuanBaoIcon2
    YuanBaoLabel3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_YuanBaoLabel2
    skillNameLabel1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_skillNameLabel
    skillNameLabel2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_skillNameLabel1 
    -- skillNameLabel3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_skillNameLabel2

    learnSkillartical1 = MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_partical
    -- learnSkillartical2 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_partical1
    learnSkillartical3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_partical2

    ShengXingMaterialPartical1 = MainView_PagingView_ShengXingView_ShengXingMaterialView_partical1
    ShengXingMaterialPartical2 = MainView_PagingView_ShengXingView_ShengXingMaterialView_partical2

    SXAllianceLabel = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXAllianceLabel
    -- LearnPassviewSkillButton = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_LearnPassviewSkillButton

    --************************----
    --新增
    YuanBaoIcon4 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_YuanBaoIcon3
    YuanBaoLabel4 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_YuanBaoLabel3
    GetFreePassviewSkillButton3 = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_GetFreePassviewSkillButton3
    -- CheckBoxAtuoStop = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CheckBoxAtuoStop
    PassviewSkillLastBuyButton = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_PassviewSkillLastBuyButton
    BarginBg = MainView_PagingView_BeiDongJiNengView_BDJNEquipView_BarginBg
    --*************************
    
    SXTable = {}
    SXTable["1"] = {}
    SXTable["1"].SXIcon = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXIcon1
    SXTable["1"].SXButton = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXButton1
    SXTable["1"].SXCount = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXCount1
    SXTable["1"].SXName = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXName1
    SXTable["2"] = {}
    SXTable["2"].SXIcon = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXIcon2
    SXTable["2"].SXButton = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXButton2
    SXTable["2"].SXCount = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXCount2
    SXTable["2"].SXName = MainView_PagingView_ShengXingView_ShengXingMaterialView_SXName2


    PetSkillTable = {}
    PetSkillTable[1] = {}
    PetSkillTable[1].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1
    PetSkillTable[1].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillLock
    PetSkillTable[1].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillIcon
    PetSkillTable[1].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillFrame
    PetSkillTable[1].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillName
    PetSkillTable[1].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_UsedImage
    PetSkillTable[1].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_UseLabel
    PetSkillTable[1].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_UsingLabel
    PetSkillTable[1].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_UnUsedImage
    PetSkillTable[1].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_1
    PetSkillTable[1].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_tip
    PetSkillTable[1].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill1_Partical

    PetSkillTable[2] = {}
    PetSkillTable[2].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2
    PetSkillTable[2].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillLock
    PetSkillTable[2].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillIcon
    PetSkillTable[2].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillFrame
    PetSkillTable[2].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillName
    PetSkillTable[2].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_UsedImage
    PetSkillTable[2].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_UseLabel
    PetSkillTable[2].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_UsingLabel
    PetSkillTable[2].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_UnUsedImage
    PetSkillTable[2].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_2
    PetSkillTable[2].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_tip
    PetSkillTable[2].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill2_Partical

    PetSkillTable[3] = {}
    PetSkillTable[3].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3
    PetSkillTable[3].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillLock
    PetSkillTable[3].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillIcon
    PetSkillTable[3].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillFrame
    PetSkillTable[3].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillName
    PetSkillTable[3].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_UsedImage
    PetSkillTable[3].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_UseLabel
    PetSkillTable[3].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_UsingLabel
    PetSkillTable[3].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_UnUsedImage
    PetSkillTable[3].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_3
    PetSkillTable[3].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_tip
    PetSkillTable[3].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill3_Partical

    PetSkillTable[4] = {}
    PetSkillTable[4].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4
    PetSkillTable[4].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillLock
    PetSkillTable[4].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillIcon
    PetSkillTable[4].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillFrame
    PetSkillTable[4].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillName
    PetSkillTable[4].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_UsedImage
    PetSkillTable[4].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_UseLabel
    PetSkillTable[4].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_UsingLabel
    PetSkillTable[4].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_UnUsedImage
    PetSkillTable[4].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_4
    PetSkillTable[4].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_tip
    PetSkillTable[4].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill4_Partical

    PetSkillTable[5] = {}
    PetSkillTable[5].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5
    PetSkillTable[5].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillLock
    PetSkillTable[5].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillIcon
    PetSkillTable[5].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillFrame
    PetSkillTable[5].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillName
    PetSkillTable[5].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_UsedImage
    PetSkillTable[5].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_UseLabel
    PetSkillTable[5].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_UsingLabel
    PetSkillTable[5].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_UnUsedImage
    PetSkillTable[5].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_5
    PetSkillTable[5].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_tip
    PetSkillTable[5].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill5_Partical

    PetSkillTable[6] = {}
    PetSkillTable[6].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6
    PetSkillTable[6].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillLock
    PetSkillTable[6].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillIcon
    PetSkillTable[6].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillFrame
    PetSkillTable[6].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillName
    PetSkillTable[6].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_UsedImage
    PetSkillTable[6].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_UseLabel
    PetSkillTable[6].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_UsingLabel
    PetSkillTable[6].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_UnUsedImage
    PetSkillTable[6].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_6
    PetSkillTable[6].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_tip
    PetSkillTable[6].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill6_Partical


    PetSkillTable[7] = {}
    PetSkillTable[7].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7
    PetSkillTable[7].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillLock
    PetSkillTable[7].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillIcon
    PetSkillTable[7].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillFrame
    PetSkillTable[7].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillName
    PetSkillTable[7].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_UsedImage
    PetSkillTable[7].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_UseLabel
    PetSkillTable[7].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_UsingLabel
    PetSkillTable[7].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_UnUsedImage
    PetSkillTable[7].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_7
    PetSkillTable[7].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_tip
    PetSkillTable[7].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill7_Partical

    PetSkillTable[8] = {}
    PetSkillTable[8].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8
    PetSkillTable[8].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillLock
    PetSkillTable[8].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillIcon
    PetSkillTable[8].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillFrame
    PetSkillTable[8].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillName
    PetSkillTable[8].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_UsedImage
    PetSkillTable[8].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_UseLabel
    PetSkillTable[8].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_UsingLabel
    PetSkillTable[8].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_UnUsedImage
    PetSkillTable[8].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_8
    PetSkillTable[8].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_tip
    PetSkillTable[8].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill8_Partical

    PetSkillTable[9] = {}
    PetSkillTable[9].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9
    PetSkillTable[9].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillLock
    PetSkillTable[9].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillIcon
    PetSkillTable[9].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillFrame
    PetSkillTable[9].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillName
    PetSkillTable[9].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_UsedImage
    PetSkillTable[9].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_UseLabel
    PetSkillTable[9].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_UsingLabel
    PetSkillTable[9].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_UnUsedImage
    PetSkillTable[9].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_9
    PetSkillTable[9].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_tip
    PetSkillTable[9].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill9_Partical

    PetSkillTable[10] = {}
    PetSkillTable[10].base      = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10
    PetSkillTable[10].SkillLock = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillLock
    PetSkillTable[10].SkillIcon = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillIcon
    PetSkillTable[10].SkillFrame = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillFrame
    PetSkillTable[10].SkillName = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillName
    PetSkillTable[10].UsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_UsedImage
    PetSkillTable[10].UseLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_UseLabel
    PetSkillTable[10].UsingLabel = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_UsingLabel
    PetSkillTable[10].UnUsedImage = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_UnUsedImage
    PetSkillTable[10].Button = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_10
    PetSkillTable[10].TipButton = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_tip
    PetSkillTable[10].Partical = MainView_PagingView_ShenShouView_ShenShouSkillView_SkillView_Skill10_Partical

    PetPagePassiveSkillView = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PetPagePassiveSkillView
    PetPagePassiveSkillList = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PetPagePassiveSkillView_PetPageSkillList
    
    PetPassiveSkillTable = {}
    PetPassiveSkillTable["1"] = {}
    PetPassiveSkillTable["1"].SkillIcon = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillIcon
    PetPassiveSkillTable["1"].SkillFrame = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillFrame
    PetPassiveSkillTable["1"].SkillLock = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillLock
    PetPassiveSkillTable["1"].SkillName = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillName
    PetPassiveSkillTable["1"].Partical = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_Partical
    PetPassiveSkillTable["1"].TipButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_tip

    PetPassiveSkillTable["2"] = {}
    PetPassiveSkillTable["2"].SkillIcon = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillIcon
    PetPassiveSkillTable["2"].SkillFrame = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillFrame
    PetPassiveSkillTable["2"].SkillLock = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillLock
    PetPassiveSkillTable["2"].SkillName = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillName
    PetPassiveSkillTable["2"].Partical = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_Partical
    PetPassiveSkillTable["2"].TipButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_tip

    PetPassiveSkillTable["3"] = {}
    PetPassiveSkillTable["3"].SkillIcon = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillIcon
    PetPassiveSkillTable["3"].SkillFrame = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillFrame
    PetPassiveSkillTable["3"].SkillLock = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillLock
    PetPassiveSkillTable["3"].SkillName = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillName
    PetPassiveSkillTable["3"].Partical = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_Partical
    PetPassiveSkillTable["3"].TipButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_tip

    PetPassiveSkillTable["4"] = {}
    PetPassiveSkillTable["4"].SkillIcon = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillIcon
    PetPassiveSkillTable["4"].SkillFrame = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillFrame
    PetPassiveSkillTable["4"].SkillLock = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillLock
    PetPassiveSkillTable["4"].SkillName = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillName
    PetPassiveSkillTable["4"].Partical = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_Partical
    PetPassiveSkillTable["4"].TipButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_tip

    PetPassiveSkillTable["5"] = {}
    PetPassiveSkillTable["5"].SkillIcon = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillIcon
    PetPassiveSkillTable["5"].SkillFrame = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillFrame
    PetPassiveSkillTable["5"].SkillLock = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillLock
    PetPassiveSkillTable["5"].SkillName = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillName
    PetPassiveSkillTable["5"].Partical = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_Partical
    PetPassiveSkillTable["5"].TipButton = MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_tip

    BDJNPassiveSkillView = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView
    PassivePageNewSkillView = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassivePageNewSkillView
    PassivePageNewSkillList = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassivePageNewSkillView_PassivePageNewSkillList
    
    PetBDJNSkillTable = {}
    PetBDJNSkillTable["1"] = {}
    PetBDJNSkillTable["1"].SkillIcon = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_SkillIcon
    PetBDJNSkillTable["1"].SkillFrame = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_SkillFrame
    PetBDJNSkillTable["1"].SkillLock = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_SkillLock
    PetBDJNSkillTable["1"].SkillName = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_SkillName
    PetBDJNSkillTable["1"].Partical = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_Partical
    PetBDJNSkillTable["1"].TipButton = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill1_1

    PetBDJNSkillTable["2"] = {}
    PetBDJNSkillTable["2"].SkillIcon = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_SkillIcon
    PetBDJNSkillTable["2"].SkillFrame = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_SkillFrame
    PetBDJNSkillTable["2"].SkillLock = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_SkillLock
    PetBDJNSkillTable["2"].SkillName = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_SkillName
    PetBDJNSkillTable["2"].Partical = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_Partical
    PetBDJNSkillTable["2"].TipButton = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill2_2

    PetBDJNSkillTable["3"] = {}
    PetBDJNSkillTable["3"].SkillIcon = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_SkillIcon
    PetBDJNSkillTable["3"].SkillFrame = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_SkillFrame
    PetBDJNSkillTable["3"].SkillLock = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_SkillLock
    PetBDJNSkillTable["3"].SkillName = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_SkillName
    PetBDJNSkillTable["3"].Partical = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_Partical
    PetBDJNSkillTable["3"].TipButton = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill3_3

    PetBDJNSkillTable["4"] = {}
    PetBDJNSkillTable["4"].SkillIcon = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_SkillIcon
    PetBDJNSkillTable["4"].SkillFrame = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_SkillFrame
    PetBDJNSkillTable["4"].SkillLock = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_SkillLock
    PetBDJNSkillTable["4"].SkillName = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_SkillName
    PetBDJNSkillTable["4"].Partical = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_Partical
    PetBDJNSkillTable["4"].TipButton = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill4_4

    PetBDJNSkillTable["5"] = {}
    PetBDJNSkillTable["5"].SkillIcon = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_SkillIcon
    PetBDJNSkillTable["5"].SkillFrame = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_SkillFrame
    PetBDJNSkillTable["5"].SkillLock = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_SkillLock
    PetBDJNSkillTable["5"].SkillName = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_SkillName
    PetBDJNSkillTable["5"].Partical = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_Partical
    PetBDJNSkillTable["5"].TipButton = MainView_PagingView_BeiDongJiNengView_BDJNShowView_PassiveSkillView_PassiveSkill5_5


    SwallowMaterialConTiner = {}
    SwallowMaterialConTiner["1"] = {}
    SwallowMaterialConTiner["1"].icon = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXIcon1
    SwallowMaterialConTiner["1"].count = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXCount1
    SwallowMaterialConTiner["2"] = {}
    SwallowMaterialConTiner["2"].icon = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXIcon2
    SwallowMaterialConTiner["2"].count = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXCount2
    SwallowMaterialConTiner["3"] = {}
    SwallowMaterialConTiner["3"].icon = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXIcon3
    SwallowMaterialConTiner["3"].count = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXCount3
    SwallowMaterialConTiner["4"] = {}
    SwallowMaterialConTiner["4"].icon = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXIcon4
    SwallowMaterialConTiner["4"].count = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXCount4
    SwallowMaterialConTiner["5"] = {}
    SwallowMaterialConTiner["5"].icon = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXIcon5
    SwallowMaterialConTiner["5"].count = MainView_PagingView_ShengJiView_ShengJiMeterialView_SXCount5


    UpgradeLevelButton = MainView_PagingView_ShengJiView_ShengJiMeterialView_UpgradeLevelButton
    SwallowExpLabel = MainView_PagingView_ShengJiView_ShengJiMeterialView_SwallowExpLabel
    SwallowExpBg = MainView_PagingView_ShengJiView_ShengJiMeterialView_SwallowExpBg
    SkinPagesViewContener = MainView_PetSkinView_SkillListView_SkinPageView

    UpgradeStarTable = MainView_PagingView_ShengXingView_ShengXingMessageView_StarView_Star


    ActionButton = {}
    ActionButton[1] = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeButtonView_1
    ActionButton[2] = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeButtonView_2
    ActionButton[3] = MainView_PagingView_ShengXingView_ShengXingMaterialView_UpgradeButtonView_3

    ActionButton1 = {}
    ActionButton1[1] = MainView_PetSkinView_DownButtonView_1
    ActionButton1[2] = MainView_PetSkinView_DownButtonView_2
    ActionButton1[3] = MainView_PetSkinView_DownButtonView_3

    ActionButton2 = {}
    ActionButton2[1] = MainView_PetSkinView_UpButtonView_1
    ActionButton2[2] = MainView_PetSkinView_UpButtonView_2
    ActionButton2[3] = MainView_PetSkinView_UpButtonView_3

    ParticalEggView = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetEggView_ParticalEggView
    ParticalEggDuckView = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetEggView_ParticalEggDuckView
    ParticalPetView = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetView

    UseNum = MainView_SwallowArticleCountView_UseNum
    UseNumAll = MainView_SwallowArticleCountView_UseNumAll        
end

function InitMultiLang()
    FuHuaTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&fuhua"))
    PiFuTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&pifu"))
    ResetNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&touchToTeset"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevelTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&starLevel"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_BloodNumTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bloodCount"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hurtAbs"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_LevelNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&level"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_ResuemTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resuem"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsFreeTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hureResume"))
    MainView_PagingView_ShenShouView_ShenShouSkillView_ArrowBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skill"))
    MainView_PagingView_ShenShouView_ShenShouSkillView_LineBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&unUsedInPKForSkill"))
    MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_FightNumTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&force"))
    for k,v in pairs(PetSkillTable) do
        v.UsingLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&using"))
        v.UseLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&used"))
    end
    MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_ArrowBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&passiveSkill"))
    MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_LineBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&learnToGetPassiveskill"))
    MainView_PagingView_ShenShouView_ShenShouPassiveSkillView_LearnPassSkillLabl:setText(GetMultiLang("ml_MythicalAnimalsWindow&&learn"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeLevelTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&level"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeStarTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&starLevel"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtAbsTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hurtAbs"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtFreeTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hureResume"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeBloodTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bloodCount"))

    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeLevelTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&level"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeStarTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&starLevel"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtAbsTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hurtAbs"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeHurtFreeTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hureResume"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeBloodTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bloodCount"))
    MainView_PagingView_ShengJiView_ShengJiMeterialView_SXAllianceLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&swallow"))


    MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtAbsTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hurtAbs"))
    MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeHurtFreeTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hureResume"))
    MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeBloodTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bloodCount"))
    MainView_PagingView_ShengXingView_ShengXingMessageView_UpgradeResuemTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resuem"))
    MainView_PagingView_ShengXingView_ShengXingMaterialView_SXAllianceLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&fullStarLevel"))
    MainView_PagingView_ShengXingView_ShengXingMaterialView_SXUpgradeStarLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&upgradeStar"))
    SXAllianceLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&fullStarLevel"))

    MainView_PagingView_BeiDongJiNengView_BDJNMidView_LineBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&learnSkill"))
    MainView_PagingView_BeiDongJiNengView_BDJNMidView_BDJNShowAllLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&showSkill"))
    MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_TitleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&currentSkill"))
    MainView_PagingView_BeiDongJiNengView_BDJNEmptyView_LearnPassviewSkillLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&lingWu"))

    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_TitleLabel1:setText(GetMultiLang("ml_MythicalAnimalsWindow&&currentSkill"))
    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_TitleLabel2:setText(GetMultiLang("ml_MythicalAnimalsWindow&&learnSkillTitle"))
    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_GetFreePassviewSkillLabel2:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resetSkill"))
    -- MainView_PagingView_BeiDongJiNengView_BDJNEquipView_LearnPassviewSkillLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&studyConfirm"))

    MainView_ShowSkillView_ShowSkillTitleTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&passiveSkillShow"))
    MainView_UpgradeSwallowView_SwallowViewTitleTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&selectSwallowMaterial"))
    MainView_SwallowArticleCountView_UseNumTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&splitCount"))
    MainView_SwallowArticleCountView_UseNumAllTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&total"))
    MainView_SwallowArticleCountView_OkLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&split"))
    MainView_SwallowArticleCountView_CancleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&cancle"))
    MainView_SwallowArticleCountView_MaxButtonLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&max"))
    MainView_SkillTipView_SkillTipView_TitleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skillEffective"))
    MainView_PetSkinView_SkillListView_TitleLabel1:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skinExchange"))
    MainView_PetSkinView_SkillListView_TitleLabel2:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skinTip"))

    MainView_PagingTitleView_PagingShenShou_AllianceNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&pet"))
    MainView_PagingTitleView_PagingShengJi_AllianceNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&shengji"))
    MainView_PagingTitleView_PagingShengXing_AllianceNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&shengxing"))
    MainView_PagingTitleView_PagingBeiDongJiNeng_AllianceNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&passiveSkill"))

    MainView_PagingView_ShengXingView_UpgradeStarTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&upgradeStarLevel"))
    MainView_PagingView_ShengJiView_UpgradeStarTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&swallowMaterial"))
    MainView_PagingView_ShengJiView_ShengJiMessageView_UpgradeResuemTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resuem"))

    MainView_ResultView_HPTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&xueliang"))
    MainView_ResultView_AttackTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&huifu"))
    MainView_ResultView_DefTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&jueduishanghai"))
    MainView_ResultView_RecoverTitle:setText(GetMultiLang("ml_MythicalAnimalsWindow&&shanghaijianmian"))

    MainView_UpgradeSwallowView_ShowSkillTitleTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&xuanze"))

    --新增 ************************
    -- MainView_PagingView_BeiDongJiNengView_BDJNEquipView_AutoStopLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&autoStop"))
    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_GetFreePassviewSkillLabel3:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resetMultiSkill"))
    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_PassviewSkillLastBuyLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&lastBuy"))
    MainView_PagingView_BeiDongJiNengView_BDJNEquipView_BarginLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bargainInfo"))
end

function CreateParticle()
    --升级界面的云
    ParticleSmoke       = MainView_PagingView_ShengJiView_ShengJiMessageView_YunView:addControl("ParticleView")
    ParticleSmoke:setSize(590,185)
    ParticleSmoke:setTag("apv")
    ParticleSmoke:setPosition(280, -70)

    --升星界面的云
    ParticleSmoke2      = MainView_PagingView_ShengXingView_ShengXingMessageView_YunView:addControl("ParticleView")
    ParticleSmoke2:setSize(590,185)
    ParticleSmoke2:setTag("apv2")
    ParticleSmoke2:setPosition(280, -70)

    --神兽头像背景
    ParticleSmoke3      = MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_ParticalBgView:addControl("ParticleView")
    ParticleSmoke3:setSize(250,280)
    ParticleSmoke3:setTag("apv3")
    ParticleSmoke3:setPosition(125, 280)

    Addeffect(ParticalEggView, "DAN-dd", -1, "tag", "", nil, 125, 140, 1)


    ParticleSmoke:setParticleAciton("UI-smoke")
    ParticleSmoke:setParticleLoop(-1)

    ParticleSmoke2:setParticleAciton("UI-smoke")
    ParticleSmoke2:setParticleLoop(-1)

    ParticleSmoke3:setParticleAciton("SS-daijibeijing-1")
    ParticleSmoke3:setParticleLoop(-1)
end

function GeneralInitialization()
    thisGroup:addListener("Network")
    thisGroup:addListenerMsgRange(EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED, EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED)
    thisGroup:addListenerMsgRange(EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED, EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED)
    thisGroup:addListenerMsgRange(EVENT_PASSIVESKILL_BACK, EVENT_PASSIVESKILL_BACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitializationOnshow()
    MainView_BackButton:setTouchEnable(1)

    --Alliance Title Name
    local allianceName = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&name")
    local allianceXp = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&xp")
    local allianceLevel = 1
    if allianceName == nil then
        allianceName = GetMultiLang("ml_FactionCopyWindow&&noAlliance")
        allianceLevel = 1
    else
        allianceLevel = GetAllianceLevelCapacityByXp( allianceXp )
    end
    MainView_TitleView_LevelTf:setText(allianceLevel)
    MainView_TitleView_AllianceNameTf:setText(allianceName)
end

function UpgradeStarButtonAction()
    ActionMainTimer = thisGroup:StoneTimerRegisterCallBack("ButtonAction",1.0,true)
    StoneTimerEnableTimer(ActionMainTimer)
end

local i = 1
function ButtonAction( ft )
    for k,v in pairs(ActionButton) do
        v:setHide(true)
        if tonumber(k) == i then
            v:setHide(false)
        end
    end
    for k,v in pairs(ActionButton1) do
        v:setHide(true)
        if tonumber(k) == i then
            v:setHide(false)
        end
    end
    for k,v in pairs(ActionButton2) do
        v:setHide(true)
        if tonumber(k) == i then
            v:setHide(false)
        end
    end
    i = i + 1
    if i > 3 then
        i = 1
    end
end

-- **********************************************
-- paging turing
-- **********************************************

function OnShenShouButtonPressed( self )
    SelectShenShou()
    UnSelectShengJi()
    UnSelectShengXing()
    UnSelectBeiDongJiNeng()

    GetUserPetData()
    ShowUserPet()
    SelectPos = 1   --被动技能默认选中第一个
end

function OnShengJiButtonPressed( self )
    SelectShengJi()
    UnSelectShenShou()
    UnSelectShengXing()
    UnSelectBeiDongJiNeng()

    GetUserPetData()
    ShowPetLevelUpgrade()
    SelectPos = 1  --被动技能默认选中第一个
end

function OnShengXingButtonPressed( self )
    UnSelectShengJi()
    UnSelectShenShou()
    SelectShengXing()
    UnSelectBeiDongJiNeng()

    GetUserPetData()
    ShowPetStarUpgrade()
    SelectPos = 1   --被动技能默认选中第一个
end

function OnBeiDongJiNengButtonPressed( self )
    UnSelectShengJi()
    UnSelectShenShou()
    UnSelectShengXing()
    SelectBeiDongJiNeng()

    GetUserPetData()
    ShowPetPassiveSkill()
end

function SelectShenShou( ... )
    ShenShouBarButton:setTouchEnable(0)
    ShenShouView:setHide(false)
    ShenShouBarSelected:setHide(false)
    ShenShouBarUnSelected:setHide(true)
end

function SelectShengJi( ... )
    ShengJiBarButton:setTouchEnable(0)
    ShengJiView:setHide(false)
    ShengJiBarSelected:setHide(false)
    ShengJiBarUnSelected:setHide(true)
end

function SelectShengXing( ... )
    ShengXingBarButton:setTouchEnable(0)
    ShengXingView:setHide(false)
    ShengXingBarSelected:setHide(false)
    ShengXingBarUnSelected:setHide(true)
end

function SelectBeiDongJiNeng( ... )
    BeiDongJiNengBarButton:setTouchEnable(0)
    BeiDongJiNengView:setHide(false)
    BeiDongJiNengBarSelected:setHide(false)
    BeiDongJiNengBarUnSelected:setHide(true)
end

function UnSelectShenShou( ... )
    ShenShouBarButton:setTouchEnable(1)
    ShenShouView:setHide(true)
    ShenShouBarSelected:setHide(true)
    ShenShouBarUnSelected:setHide(false)
end

function UnSelectShengJi( ... )
    ShengJiBarButton:setTouchEnable(1)
    ShengJiView:setHide(true)
    ShengJiBarSelected:setHide(true)
    ShengJiBarUnSelected:setHide(false)
end

function UnSelectShengXing( ... )
    ShengXingBarButton:setTouchEnable(1)
    ShengXingView:setHide(true)
    ShengXingBarSelected:setHide(true)
    ShengXingBarUnSelected:setHide(false)
end

function UnSelectBeiDongJiNeng( ... )
    BeiDongJiNengBarButton:setTouchEnable(1)
    BeiDongJiNengView:setHide(true)
    BeiDongJiNengBarSelected:setHide(true)
    BeiDongJiNengBarUnSelected:setHide(false)
end

-- ***************************************************
-- back
-- ***************************************************
function OnBackButtonPressed( self )
    MainView_BackButton:setTouchEnable(0)
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnSwallowBackButtonPressed( self )
    SwallowMaterialTable = {}
    MainView_UpgradeSwallowView:setHide(true)
    for k,v in pairs(SwallowMaterialConTiner) do
        v.icon:setImage("")
        v.count:setHide(true)
    end
end

-- ***************************************************
-- skin fuhua
-- ***************************************************
hatchPetMaterial = "3301"
function OnFuHuaButtonPressed( self )
    XCLOG("OnFuHuaButtonPressed")
    --判断材料是否齐全
    local count = GetDataFromDataCenterByKey("global_setting&&hatchPetMaterialNum&&value")
    local userPetmaterial = GetDataFromDataCenterByKey("UserArchive&&user_item")
    if userPetmaterial == nil then
        userPetmaterial = {}
    end
    for k,v in pairs(userPetmaterial) do
        XCLOG("v.itemId.."..v.itemId)
        if tostring(v.itemId) == hatchPetMaterial then
            if v.count >= count then
                --材料齐全，调用接口
                local name = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
                local requestData = {}
                requestData[1] = "Alliance.hatchPet"
                requestData[2] = {name}
                local requestDataJsonStr = json4lua_encode( requestData )
                XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
                sendBackEndRequest(thisGroup, requestDataJsonStr, "OnHatcPetCallBack", 1)
                return
            else
                local materName = GetDataFromDataCenterByKey("item_base&&"..hatchPetMaterial.."&&name")
                local num = v.count
                if num == nil then
                    num = 0
                end
                --local str = "孵化需要"..count.."个"..materName..",您背包当前拥有"..num.."个。"..materName.."可以在帮派副本中获得。"
                local str = GetMultiLang2("ml_MythicalAnimalsWindow&&materialLessForPet",4,count,materName,num,materName)
                ShowMessage(MainView, "Tag", nil, str, nil, nil, nil, nil, false)
                return
            end
        end
    end
    local materName = GetDataFromDataCenterByKey("item_base&&"..hatchPetMaterial.."&&name")
    --local str = "孵化需要"..count.."个"..materName..",您背包没有该物品。您可以在帮派副本中获得"..materName
    local str = GetMultiLang2("ml_MythicalAnimalsWindow&&materialNoneForPet",2,count,materName)
    ShowMessage(MainView, "Tag", nil, str, nil, nil, nil, nil, false)
    return
end

function OnHatcPetCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        local petData = json4lua_decode(str)
        cardTable[PetDBID] = petData.card
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))

        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        --播放动画
        thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/breach_egg.png")
        EggImage:setImage("png/ui/windows/MythicalAnimalsWindow/breach_egg.png")
        ParticalEggDuckView:setHide(false)
        Addeffect(ParticalEggDuckView, "DAN-chuxian", 1, "tag", "OnEggParticalActionEnd", nil, 125, 140, 1)
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnEggParticalActionEnd( )
    --刷新界面显示
    GetUserPetData()
    ShowUserPet()
end

function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -480, 640, 960, true, false)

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
        TmpParticle:setPosition(320 + offX, 480 + offY)
    else
        TmpParticle:setPosition(320, 480)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
    return TmpParticle
end

-- ***************************************************
-- keyBoard
-- ***************************************************
function OnShenShouNameKeyboardShow()
    XCLOG("keyBoard onShow")
    ShenShouNameLabel:setHide(true)
    ResetShenShouNameLabel:setHide(true)
end

function OnShenShouNameKeyboardHide()
    XCLOG("keyBoard onHide")
    ShenShouNameLabel:setHide(false)
    local nameStr = ShenShouNameEditor:getText()
    ShenShouNameEditor:setText("")
    XCLOG("nameStr..."..nameStr)
    if string.len(nameStr) > 18 then
        --ShowFloatMessage("名字输入过长，请重新输入。",2)
        ShowFloatMessage(GetMultiLang("ml_MythicalAnimalsWindow&&inputNameTooLong"),2)
        ResetShenShouNameLabel:setHide(false)
        return
    end
    if nameStr == nil or nameStr == "" then
        ShenShouNameLabel:setHide(false)
    else
        local requestData = {}
        requestData[1] = "Alliance.editPetName"
        requestData[2] = {nameStr}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnShenShouNameCallBack", 1)
    end
    ResetShenShouNameLabel:setHide(false)
end 

function OnShenShouNameCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    XCLOG("ec..."..ec)
    if ec == 0 then
        
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        local petData = json4lua_decode(str)
        if petData.flag == 0 then
            cardTable[PetDBID] = petData.card
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))
            XCLOG("customName..."..tostring(petData.card.data.customName))
            ShenShouNameLabel:setText(cardTable[PetDBID].data.customName)
            ShenShouNameLabel:setHide(false)
        else
            --ShowFloatMessage( "命名中含有非法字符。", 1.5 )
            ShowFloatMessage(GetMultiLang("ml_MythicalAnimalsWindow&&illegalCharacter"), 1.5 )
            ShenShouNameLabel:setHide(false)
        end
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnSearchNameKeyboardDone()
    XCLOG("keyBoard onDone")
end


-- ***************************************************
-- 被动技能
-- ***************************************************
--被动技能预览关闭
function OnHideSkillButtonPressed( self )
    MainView_ShowSkillView:setHide(true)
end

--被动技能预览显示
function OnBDJNShowAllButtonPressed( self )
    MainView_ShowSkillView:setHide(false)
end

PassiveSkillTable = {}
function GetPassiveSkillData( ... )
    local skillTable = GetDataFromDataCenterByKey("skill_pet_passive")
    for k,v in pairs(skillTable) do
        local aTab = {}
        aTab.src = v.icon
        aTab.name = v.name
        aTab.type = v.color
        aTab.id   = v.id
        aTab.sortId = v.sortId
        table.insert(PassiveSkillTable , aTab)
    end
    table.sort(PassiveSkillTable , SortBySortId)
end

function SortBySortId(a,b)
    return a.sortId < b.sortId
end

function CreatePassiveSkillList( ... )
    PosX = 32
    PosY = 30
    CellIndex = 1
    for k,v in pairs(PassiveSkillTable) do
        CreatePassiveSkillCell(PosX,PosY,v)
        PosX = PosX + 105
        CellIndex = CellIndex + 1
        if CellIndex > 5 then
            PosX = 32
            PosY = PosY + 105
            CellIndex = 1
        end
    end
    PassiveSkillList:setSize(PassiveSkillList:getWidth(),PassiveSkillList:getHeight())
end

function GetPassiveSkillFrameSrc(type)
    return passiveSkillFrameSrcArray[type]
end

function GetPassiveSkillBackgroundSrc(type)
    return SkillBg[type]
end

function CreatePassiveSkillCell( PosX , PosY , passiveTab )
    XCLOG("ok in CreatePassiveSkillCell...")
    local baseView = AddView(PassiveSkillList, "baseView", PosX, PosY, 85, 85, true, false)
    local src = "png/item/petSkill/"..passiveTab.src
    AddImageView(baseView, "head", 6, 6, 72, 72, false, false, false, src)

    local srcFrame = GetPassiveSkillFrameSrc(passiveTab.type)
    -- if passiveTab.type == RED_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
    -- elseif passiveTab.type == ORANGE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
    -- elseif passiveTab.type == PURE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
    -- elseif passiveTab.type == BLUE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
    -- elseif passiveTab.type == GREEN_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
    -- end
    AddImageView(baseView, "head", 0, 0, 85, 85, false, false, false, srcFrame)
    AddLabelView(baseView, "name", 0, 75, 85, 10, AlignCenter, "Default-18", 18, "ffffffff", false, passiveTab.name)
    local tipBtn = AddButtonView(baseView, passiveTab.id, 0, 0, 85, 85, "OnPassiveSkillTipPressed", "Default-18", 18, "ffffffff", false, "", "", "",1)
    tipBtn:setDefaultClick(false)
end


function OnPassiveSkillTipPressed( self )
    local tag = self:getTag()
    XCLOG("tag..."..tag)
    local src = "png/item/petSkill/"..GetDataFromDataCenterByKey("skill_pet_passive&&"..tag.."&&icon")
    local fontColor = 1
    local color = GetDataFromDataCenterByKey("skill_pet_passive&&"..tag.."&&color")
    local srcFrame = GetPassiveSkillFrameSrc(color)
    if color == RED_TYPE then
        fontColor = "FFFC5F40"
    elseif color == ORANGE_TYPE then
        fontColor = "FFDE6B26"
    elseif color == PURE_TYPE then
        fontColor = "FFCD58F9"
    elseif color == BLUE_TYPE then
        fontColor = "FF3C78FF"
    elseif color == GREEN_TYPE then
        fontColor = "FF58f37c"
    elseif color == SILVER_TYPE then
        fontColor = FONT_COLOR_SILVER
    elseif color == GOLDEN_TYPE then
        fontColor = FONT_COLOR_GOLDEN
    end
    local desc = GetDataFromDataCenterByKey("skill_pet_passive&&"..tag.."&&desc")
    local name = GetDataFromDataCenterByKey("skill_pet_passive&&"..tag.."&&name")
    ShowPetSkillTips( MainView , self , name , color , fontColor , src , srcFrame , desc )
end

UpgradeArticleTable = {}
function GetUpgradeLevelData( ... )
end

-- ***************************************************
-- 获得玩家神兽
-- ***************************************************
PetDBID = "111"
PetTable = nil
function GetUserPetData()
    PetTable = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID)
    XCLOG("ok in GetUserPetData()  PetTable:"..tostring(json4lua_encode(PetTable)))
    -- local newTb = GetDataFromDataCenterByKey("UserArchive&&user_attr")
    -- &&player_info&&herosInfo
    -- XCLOG("开始学习"..tostring(json4lua_encode(newTb)))
    -- XCLOG("学习结束3."..json4lua_encode(SelectViewType))
    -- XCLOG("学习结束2.."..json4lua_encode(PetTable))
    if IsShowNewAddedPassiveSkill == true then
        GetPetPassiveSkillData()
    end
end

--获取被动技能开启的格子数量
function GetPetPassiveSkillData()
    CurrentPassiveSkillGridNum = 0
    CurrentPetSkinMaxGridNum = 0
    PetTalent = 1
    if PetTable ~= nil then
        PetSkinsData = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId)
        XCLOG("GetPetPassiveSkillData :"..tostring(json4lua_encode(PetSkinsData)))
        PetTalent = PetSkinsData.talent
        local starLevel    = GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&starLevel")
        -- local positionData = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&position&&"..starLevel)
        -- if starLevel > PetPassiveSkillGridStarLevel then
        --     starLevel = PetPassiveSkillGridStarLevel
        -- end
        local positionData = PetSkinsData.position[tostring(starLevel)] 
        XCLOG("CurrentPetSkinMaxGridNum0 :"..tostring(count))
        CurrentPetSkinMaxGridNum = PetSkinsData.position[tostring(PetPassiveSkillGridStarLevel)].value
        XCLOG("CurrentPetSkinMaxGridNum :"..tostring(CurrentPetSkinMaxGridNum))
        CurrentPassiveSkillGridNum = positionData.value
    end
end 

-- ***************************************************
-- 神兽分页
-- ***************************************************
function ShowUserPet()
    SetHeadImage(PetTable)
    SetNameLabel( PetTable )
    SetMythicalAnimalsAttributes( PetTable )
    SetMythicalAnimalsSkill( PetTable )
    if IsShowNewAddedPassiveSkill == true then
        ShowPetPagePassiveSkillView()
    else
        SetMythicalAnimalsPassiveSkill( PetTable )
    end
end

PetRole = nil
--设置头像
function SetHeadImage( petTable )
    if petTable == nil then
        EggView:setHide(false)
        PetView:setHide(true)
        EggImage:setHide(false)
        FuHuaButton:setHide(false)
        FuHuaTf:setHide(false)
        PiFuButton:setHide(true)
        PiFuTf:setHide(true)

        --蛋动画
        ParticalEggView:setHide(false)
        --Addeffect(ParticalEggView, "DAN-dd", -1, "tag", "", nil, 125, 140, 1)
        MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_ParticalBgView:setHide(true)
    else
        EggView:setHide(true)
        PetView:setHide(false)
        EggImage:setHide(true)
        FuHuaButton:setHide(true)
        FuHuaTf:setHide(true)
        PiFuButton:setHide(false)
        PiFuTf:setHide(false)

        ParticalEggView:setHide(true)
        MainView_PagingView_ShenShouView_ShenShouMessageView_ShenShouHeadView_ParticalBgView:setHide(false)
        --神兽动画
        local resId = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&resID2")
        XCLOG("resId.."..resId)

        if PetRole == nil then
            PetRole = CreateRoleView(PetView , RoleResIDFilter(resId) ,"roleStand2" , false)
            PetRole.MainView:setHide(false)
            RoleStandOnXY(PetRole, 130, 210)
        end
        ShowRoleAction(PetRole, kActionIDStandBy)
        PlayRoleAction(PetRole, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    end
end

--皮肤
function OnPiFuButtonPressed( self )
    XCLOG("OnPiFuButtonPressed")
    MainView_PetSkinView:setHide(false)
    CreateSkinPages()
end

function OnHidePetSkinViewButtonPressed( self )
    for k,v in pairs(PetSkinTable) do
        DeleteRole(PetSkinParentTable[k], v)
    end
    PetSkinTable = {}
    PageIdTable  = {}
    LastPageIndex = 0
    MainView_PetSkinView:setHide(true)

    DeleteRoles()
    GetUserPetData() 
    OnShenShouButtonPressed()
end

PagesView = nil
function CreateSkinPages()
    if PetSkinTable == nil then
        PetSkinTable = {}
    end
    for k,v in pairs(PetSkinTable) do
        DeleteRole(PetSkinParentTable[k], v)
    end
    PetSkinTable = {}
    SkinPagesViewContener:deleteAllSubView()
    PagesView = AddPagesView(SkinPagesViewContener, "pagesView", 0, 0, 500, 643, false, false, kPagesViewLayoutFlat)
    CreateAllPagesView()                                                                                      
    PagesView:setPageSwipeMode(true)
    PagesView:setPageFlipEventID(EVENT_PAGE_FLIP) 
end

PageIdTable  = {}
PetSkinTable = {}
PetSkinParentTable = {}
LastPageIndex = 0
function CreateAllPagesView( )
    local skinTable = GetDataFromDataCenterByKey("pet_skin")
    XCLOG("CreateAllPagesView skinTable :"..tostring(json4lua_encode(skinTable)))
    local index = 1
    PagesView:deleteAllSubView()

    if PetSkinTable == nil then
        PetSkinTable = {}
    end
    for k,v in pairs(PetSkinTable) do
        DeleteRole(PetSkinParentTable[k], v)
    end
    PetSkinTable = {}
    MainView_PetSkinView_DownButtonView:setHide(false)
    MainView_PetSkinView_UpButtonView:setHide(true)
    --计算皮肤数量
    local len = 0
    for k,v in pairs(skinTable) do
        len = len + 1
    end

    --创建分页，级皮肤项
    local baseview = nil
    for i=0,len-1 do
        --2表示每页里有两个皮肤
        local posX = 259
        if i%2 == 0 then             
            local pageId = i/2 + 1
            XCLOG("pageId.."..pageId)
            PageIdTable[pageId] = PagesView:addPage(tostring(pageId), 500, 643)
            baseview = PagesView:getPageView(PageIdTable[pageId])
            LastPageIndex = pageId
            posX = 0
        end
        local tag = i+1
        local petSkinData = skinTable[tostring(tag)]
        XCLOG("CreateAllPagesView :"..tostring(json4lua_encode(petSkinData)))
        XCLOG("posX......"..posX)
        local skinView = AddView(baseview, "parent"..tag, posX, 0, 241, 642, false, false)
        local bgImage = AddImageView(skinView, "bg2", 12, 10, 215, 247, false, false, false, "png/ui/windows/MythicalAnimalsWindow/animal_show_bg.png")
        local bgFrame = AddImageView(skinView, "frame", 0, 0, 241, 268, false, false, false, "png/ui/windows/MythicalAnimalsWindow/animal_show_frame.png")
        local skillImage = AddImageView(skinView, "bg2", 10, 265, 222, 357, false, false, false, "png/ui/windows/MythicalAnimalsWindow/animal_pSkill_frame.png")

        local particalCon = AddView(skinView, "partical"..tag, 12, 10, 215, 247, false, false)
        local partical = particalCon:addControl("ParticleView")
        partical:setTag("bpv"..tag)
        partical:setPosition(107, 247)
        partical:setParticleAciton("SS-daijibeijing-1")
        partical:setParticleLoop(-1)
        partical:setHide(false)

        PetSkinParentTable[tag] = AddView(skinView, "role"..tag, 12, 10, 215, 247, false, false)
        local resId = petSkinData.resID2
        XCLOG("resId.."..tostring(resId))

        if PetSkinTable[tag] == nil then
            XCLOG("创建神兽皮肤。。。")
            PetSkinTable[tag] = CreateRoleView(PetSkinParentTable[tag] , RoleResIDFilter(resId) ,resId , false)
            PetSkinTable[tag].MainView:setHide(false)
            RoleStandOnXY(PetSkinTable[tag], 110, 205)
        end
        ShowRoleAction(PetSkinTable[tag], kActionIDStandBy)
        PlayRoleAction(PetSkinTable[tag], kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)

        if IsShowNewAddedPassiveSkill == true then
            AddImageView(skinView, "talentBg", 20, 20, 40, 40, false, false, false, "png/ui/windows/MythicalAnimalsWindow/animal_talent_"..petSkinData.talent..".png")
        end

        AddImageView(skinView, "moji", 55, 225, 124, 33, false, false, false, "png/ui/windows/MythicalAnimalsWindow/moji.png")
        AddLabelView(skinView, "name", 0, 225, 215, 33, AlignCenter, "Default-24", 24, "ffffffff", false, petSkinData.name)

        AddLabelView(skinView, "get", 0, 270, 240, 30, AlignCenter, "Default-24", 24, "FFDE6B26" , false, petSkinData.name1)
        AddRichTextView(skinView, "rt", 20, 303, 200, 45, true, "Default-18", 18, "ffffffff", false, petSkinData.skill1Desc)
        
        AddLabelView(skinView, "get", 0, 350, 240, 30, AlignCenter, "Default-24", 24, "FFDE6B26" , false, petSkinData.name2)
        AddRichTextView(skinView, "rt", 20, 383, 200, 45, true, "Default-18", 18, "ffffffff", false, petSkinData.skill2Desc)

        AddLabelView(skinView, "get", 0, 430, 240, 30, AlignCenter, "Default-24", 24, "FFDE6B26" , false, petSkinData.name3)
        AddRichTextView(skinView, "rt", 20, 463, 200, 45, true, "Default-18", 18, "ffffffff", false, petSkinData.skill3Desc)

        AddLabelView(skinView, "get", 0, 510, 240, 30, AlignCenter, "Default-24", 24, "FFDE6B26" , false, petSkinData.name4)
        AddRichTextView(skinView, "rt", 20, 543, 200, 45, true, "Default-18", 18, "ffffffff", false, petSkinData.skill4Desc)

        XCLOG("CreateSkinPages() : i0 "..tostring(i))
        --是否含有当前皮肤
        IsHavePetSkin = false

        local userSkins = GetDataFromDataCenterByKey("UserArchive&&pet_skins")
        local isHaveSkin = false
        local isHavePiece = false
        for k,v in pairs(userSkins) do
            if v == tag then
                --启用的皮肤
                if PetTable.data.skinId == v then
                    AddImageView(skinView, "usePressOn", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/blue_type_1_on.png")
                    AddLabelView(skinView, "use", 67, 590, 110, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MythicalAnimalsWindow&&qiyong"))
                else
                    AddImageView(skinView, "usePressOn", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/blue_type_1_on.png")
                    AddImageView(skinView, "usePressUp", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/blue_type_1.png")
                    AddLabelView(skinView, "use", 67, 590, 110, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MythicalAnimalsWindow&&qiyong"))
                    AddButtonView(skinView, tag, 67, 590, 110, 48, "OnUseSkinButtonPressed", nil, nil, nil, false)
                end
                isHaveSkin = true
            end
        end 
        XCLOG("CreateSkinPages() : i1 "..tostring(i))   
        if isHaveSkin == false then
            --没有的皮肤
            local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
            thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/animal_show_bg_wb.png")
            thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/animal_show_frame_wb.png")
            thisGroup:RetainImage("png/ui/windows/MythicalAnimalsWindow/animal_pSkill_frame_wb.png")
            local count = 0
            for k,v in pairs(userItem) do
                if (v.itemId == petSkinData.pieceId) then
                    count = count + v.count
                    isHavePiece = true
                    XCLOG("petSkinData itemId: "..tostring(v.itemId).." pieceCount: "..tostring(count))
                    break
                end
            end
            XCLOG("petSkinData: "..tostring(petSkinData.pieceId))
            if (count >= petSkinData.pieceCount) then
                bgImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_bg_wb.png")
                bgFrame:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_frame_wb.png")
                skillImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_pSkill_frame_wb.png")
                AddLabelView(skinView, "count", 120, 20, 110, 48, AlignCenter, "Default-30", 30, "ffffffff", false, count.."/"..petSkinData.pieceCount)
                AddImageView(skinView, "createPressOn", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn_on.png")
                AddImageView(skinView, "createPressUp", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn.png")
                AddLabelView(skinView, "create", 67, 590, 110, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MythicalAnimalsWindow&&hecheng"))
                AddButtonView(skinView, tag, 67, 590, 110, 48, "OncreateButtonPressed", nil, nil, nil, false)
            else
                bgImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_bg_wb.png")
                bgFrame:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_frame_wb.png")
                skillImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_pSkill_frame_wb.png")
                AddLabelView(skinView, "count", 120, 20, 110, 48, AlignCenter, "Default-30", 30, "ffffffff", false, count.."/"..petSkinData.pieceCount)
                AddImageView(skinView, "getPressOn", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn_on.png")
                AddImageView(skinView, "getPressUp", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn.png")
                AddLabelView(skinView, "get", 67, 590, 110, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MythicalAnimalsWindow&&huoqu"))
                AddButtonView(skinView, tag, 67, 590, 110, 48, "OngetButtonPressed", nil, nil, nil, false)
            end

            if isHavePiece == false then
                local count = 0
                bgImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_bg_wb.png")
                bgFrame:setImage("png/ui/windows/MythicalAnimalsWindow/animal_show_frame_wb.png")
                skillImage:setImage("png/ui/windows/MythicalAnimalsWindow/animal_pSkill_frame_wb.png")
                AddLabelView(skinView, "count", 120, 20, 110, 48, AlignCenter, "Default-30", 30, "ffffffff", false, count.."/"..petSkinData.pieceCount)
                AddImageView(skinView, "getPressOn", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn_on.png")
                AddImageView(skinView, "getPressUp", 67, 590, 110, 48, false, false, false, "png/ui/generalButtons/green_empty_small_btn.png")
                AddLabelView(skinView, "get", 67, 590, 110, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MythicalAnimalsWindow&&huoqu"))
                AddButtonView(skinView, tag, 67, 590, 110, 48, "OngetButtonPressed", nil, nil, nil, false)
            end
        end
        XCLOG("CreateSkinPages() : 01")
    end
end

function OngetButtonPressed( self )
    local userAllianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
    local skinId = self:getTag()
    if skinId == "8" then
        ShowWindowByName("WeeklyActivityBattleWindow",true)
        return
    end
    if userAllianceId == 0 then
        ShowMessage(MainView, "Tag", nil, GetMultiLang("ml_AllianceCreateWindow&&noAlliance"), nil, nil, nil, nil, false)
    else
        ShowWindowByName("FactionCopyWindow",true)
    end 
end

CurrentSelectskinId = 1
function OnUseSkinButtonPressed( self )
    local tag = self:getTag()
    local skinTable = GetDataFromDataCenterByKey("pet_skin")
    local petSkinData = skinTable[tag]
    CurrentSelectskinId = tonumber(tag)
    --高品质替换为低品质需弹出提示信息
    XCLOG("OnUseSkinButtonPressed")
    if IsShowNewAddedPassiveSkill == true then
        if PetTalent > petSkinData.talent then
            ShowMessage(MainView, "tip", nil, GetMultiLang("ml_MythicalAnimalsWindow&&changePetSkimMessage"), nil, nil, OkUseSkinFunction, nil, true)
            return
        end 
    end
    -- local requestData = {}
    -- requestData[1] = "Alliance.changePetSkin"
    -- requestData[2] = {CurrentSelectskinId}
    -- local requestDataJsonStr = json4lua_encode( requestData )
    -- XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    -- sendBackEndRequest(thisGroup, requestDataJsonStr, "OnchangePetSkinCallBack", 1)
    OkUseSkinFunction()
end

function OkUseSkinFunction()
    local requestData = {}
    requestData[1] = "Alliance.changePetSkin"
    requestData[2] = {CurrentSelectskinId}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnchangePetSkinCallBack", 1)
end  

function OnchangePetSkinCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnchangePetSkinCallBack str0 ..."..tostring(str))
    XCLOG("OnchangePetSkinCallBack str1 ..."..tostring(CurrentSelectskinId))

    if ec == 0 then
        --更新数据中心
        GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID.."&&data&&skinId")
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&skinId", json4lua_encode(CurrentSelectskinId))
        GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID.."&&data&&skinId")
        
        GetUserPetData()
        CreateSkinPages()
    else
        ShowErrorCodeMessage(ec)
    end
end

function OncreateButtonPressed( self )
    local requestData = {}
    requestData[1] = "Alliance.composePetSkin"
    requestData[2] = {self:getTag()}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OncomposePetSkinCallBack", 1)
end

function OncomposePetSkinCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        DataCenterUpdateUserArchiveObject("UserArchive&&pet_skins", json4lua_encode(json4lua_decode(str).skins))
        GetUserPetData()
        CreateSkinPages()
    else
        ShowErrorCodeMessage(ec)
    end
end


function PageScoreEvent()
    local curPageID = PagesView:getCurrentPageID()
    XCLOG("curPageID : " .. tostring(curPageID))
    if (curPageID == 0) then
        MainView_PetSkinView_DownButtonView:setHide(false)
        MainView_PetSkinView_UpButtonView:setHide(true)
    elseif (curPageID == (LastPageIndex-1)) then
        MainView_PetSkinView_DownButtonView:setHide(true)
        MainView_PetSkinView_UpButtonView:setHide(false)
    end
end

function RoleStandOnXY(RoleInstance, X, Y)
    local standY = Y - RoleInstance.FootPosY
    RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end

--设置名字
function SetNameLabel( petTable )
    if petTable == nil then
        ResetNameTf:setHide(true)
        SearchNameEditor:setHide(true)
        --local name = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName").."的宠物蛋"
        local name = GetMultiLang2("ml_MythicalAnimalsWindow&&chongwudan",1,GetDataFromDataCenterByKey("UserArchive&&player_info&&customName"))
        ShenShouNameTf:setText(name)
    else
        ResetNameTf:setHide(false)
        SearchNameEditor:setHide(false)
        XCLOG("petTable.."..json4lua_encode(petTable))
        ShenShouNameLabel:setText(petTable.data.customName)
    end
end

--设置属性
function SetMythicalAnimalsAttributes( petTable )
    XCLOG("petTable.."..json4lua_encode(petTable))
    if petTable == nil then
        ShengJiBarButton:setTouchEnable(0)
        ShengXingBarButton:setTouchEnable(0)
        BeiDongJiNengBarButton:setTouchEnable(0)

        PetStarLabel:setHide(false)
        PetStarImage:setHide(true)
        LearnPassSkillButton:setHide(true)
        LearnPassSkillLabl:setHide(true)
        PetBloodNum:setText("——")
        PetHurtAbs:setText("——")
        PetLevel:setText("——")
        PetResume:setText("——")
        PetHurtAbsFree:setText("——")
        FightNumTf:setHide("——")
    else
        ShengJiBarButton:setTouchEnable(1)
        ShengXingBarButton:setTouchEnable(1)
        BeiDongJiNengBarButton:setTouchEnable(1)

        PetStarLabel:setHide(true)
        PetStarImage:setHide(false)
        LearnPassSkillButton:setHide(false)
        LearnPassSkillLabl:setHide(false)

        local starLevel = GetDataFromDataCenterByKey("card_base&&"..petTable.cardId.."&&starLevel")
        local petTab = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID)
        local petLevel = DataCenterCardExp2Level(petTab.xp ,starLevel )
        XCLOG("petLevel.."..petLevel)

        --星级
        if starLevel == 1 then
            thisGroup:RetainImage("png/battle/UI/1star.png")
            PetStarImage:setImage("png/battle/UI/1star.png")
        elseif starLevel == 2 then
            thisGroup:RetainImage("png/battle/UI/2star.png")
            PetStarImage:setImage("png/battle/UI/2star.png")
        elseif starLevel == 3 then
            thisGroup:RetainImage("png/battle/UI/3star.png")
            PetStarImage:setImage("png/battle/UI/3star.png")
        elseif starLevel == 4 then
            thisGroup:RetainImage("png/battle/UI/4star.png")
            PetStarImage:setImage("png/battle/UI/4star.png")
        elseif starLevel == 5 then
            thisGroup:RetainImage("png/battle/UI/5star.png")
            PetStarImage:setImage("png/battle/UI/5star.png")
        elseif starLevel == 6 then
            thisGroup:RetainImage("png/battle/UI/6star.png")
            PetStarImage:setImage("png/battle/UI/6star.png")
        elseif starLevel == 7 then
            thisGroup:RetainImage("png/battle/UI/7star.png")
            PetStarImage:setImage("png/battle/UI/7star.png")
        elseif starLevel == 8 then
            thisGroup:RetainImage("png/battle/UI/8star.png")
            PetStarImage:setImage("png/battle/UI/8star.png")
        elseif starLevel == 9 then
            thisGroup:RetainImage("png/battle/UI/9star.png")
            PetStarImage:setImage("png/battle/UI/9star.png")
        elseif starLevel == 10 then
            thisGroup:RetainImage("png/battle/UI/10star.png")
            PetStarImage:setImage("png/battle/UI/10star.png")
        end

        local attributeJson = DataCenterGetCardUIAttrib(PetDBID)
        local attributeTable = json4lua_decode(attributeJson)

        PetBloodNum:setText(math.floor(attributeTable.HEALTH_POINT))
        PetHurtAbs:setText(attributeTable.ABS_DMG)
        PetLevel:setText(petLevel)
        PetResume:setText(math.floor(attributeTable.RECU_POINT))
        PetHurtAbsFree:setText(tostring(attributeTable.DMG_REDUCE*100).."%")

        FightNumTf:setText(CalculatePassiveSkillBattleRating().."/"..CalculatePassiveSkillBattleRating2())
    end
end

--计算神兽额外加的战力
function CalculatePassiveSkillBattleRating()
    XCLOG("ok in CalculatePassiveSkillBattleRating ...")
    return GetDataFromDataCenterByKey("UserArchive&&player_info&&heroPoints&&5")
end

--计算神兽额外加的战力
function CalculatePassiveSkillBattleRating2()
    XCLOG("ok in CalculatePassiveSkillBattleRating ...")
    local PetInstanceID = 111

    local petInstanceInfo = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. PetInstanceID)
    if petInstanceInfo == nil then
        return 0
    end
    
    local TotalPoint = 0
    local sid = petInstanceInfo.data.passiveSkills.skill1
    if sid ~= nil then
        XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
        local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
        if info ~= nil then
            TotalPoint = TotalPoint + info.color
        end
    end

    sid = petInstanceInfo.data.passiveSkills.skill2
    if sid ~= nil then
        XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
        local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
        if info ~= nil then
            TotalPoint = TotalPoint + info.color
        end
    end

    sid = petInstanceInfo.data.passiveSkills.skill3
    if sid ~= nil then
        XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
        local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
        if info ~= nil then
            TotalPoint = TotalPoint + info.color
        end
    end

    sid = petInstanceInfo.data.passiveSkills.skill4
    if sid ~= nil then
        XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
        local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
        if info ~= nil then
            TotalPoint = TotalPoint + info.color
        end
    end

    sid = petInstanceInfo.data.passiveSkills.skill5
    if sid ~= nil then
        XCLOG("ok in SetupPassiveSkillInfo ...1:" .. tostring(sid))
        local info = GetDataFromDataCenterByKey("skill_pet_passive&&" .. tostring(sid))
        if info ~= nil then
            TotalPoint = TotalPoint + info.color
        end
    end

    XCLOG( "TotalPoint : " .. TotalPoint )

    local json = DataCenterGetCardUIAttrib(111)
    local attriRating = 0
    if json~=nil then
        local cardAttriInfo = json4lua_decode( json )
        attriRating = cardAttriInfo.BATTLE_RATING
    end
    XCLOG( "CalculatePassiveSkillBattleRating attriRating : " .. attriRating )
    
    return TotalPoint * 500 + attriRating
end


--主动技能
function SetMythicalAnimalsSkill( petTable )
    local starTable = GetDataFromDataCenterByKey("card_pet_star_level")
    XCLOG("starTable.."..json4lua_encode(starTable))

    for k,v in pairs(PetSkillTable) do
        v.Button:setDefaultClick(false)
        v.TipButton:setDefaultClick(false)
        v.base:setHide(true)
        v.base:setX(0)
    end
    local posX = 10
    local starArray = ObjectToArray(starTable)
    table.sort(starArray, SortByStarLevel)
    -- if #starArray <= 5 then
    --     PetSkillList:setTouchEnable(0)
    -- else
    --     PetSkillList:setTouchEnable(1)
    -- end
    for k,v in pairs(starArray) do
        XCLOG("OK v.petBigSkill" ..json4lua_encode(v))
        local src = "png/item/petSkill/"..GetDataFromDataCenterByKey("skill_pet_skill&&".. v.petBigSkill .."&&icon")
        thisGroup:RetainImage(src)
        PetSkillTable[k].base:setHide(false)
        PetSkillTable[k].base:setX( posX )
        PetSkillTable[k].SkillLock:setHide(false)
        PetSkillTable[k].SkillIcon:setImage(src)
        PetSkillTable[k].TipButton:setTag(v.petBigSkill)
        PetSkillTable[k].UsedImage:setHide(true)
        PetSkillTable[k].Button:setHide(false)
        PetSkillTable[k].UseLabel:setHide(false)
        PetSkillTable[k].Button:setTouchEnable(0)
        PetSkillTable[k].UsingLabel:setHide(true)
        PetSkillTable[k].SkillName:setText(k..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        PetSkillTable[k].Partical:deleteAllSubView()
        local particleView = PetSkillTable[k].Partical:addControl("ParticleView")
        particleView:setSize(85,85)
        PetSkillTable[k].Partical:setRenderScale(0.5)
        particleView:setTag("cpv"..k)
        particleView:setPosition(40, 40)
        particleView:setParticleAciton("UI-fulingzi")     --SS-xunhuankuang-1
        particleView:setParticleLoop(-1)
        PetSkillTable[k].Partical:setHide(true)
        posX = posX + 110
    end
    
    if petTable ~= nil then
        --可以解锁的技能
        local cardId = petTable.cardId
        XCLOG("cardId ...... " .. cardId)
        local starLevel = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&starLevel")
        for i=1,starLevel do
            PetSkillTable[i].UsedImage:setHide(false)
            PetSkillTable[i].Button:setTouchEnable(1)
            PetSkillTable[i].SkillLock:setHide(true)
            PetSkillTable[i].UseLabel:setHide(false)
            PetSkillTable[i].UsingLabel:setHide(true)
            PetSkillTable[i].Button:setHide(false)

            local skillId = starArray[i].petBigSkill
            local name = GetDataFromDataCenterByKey("skill_base&&"..skillId.."&&name")
            PetSkillTable[i].SkillName:setText(name)
        end
        --装备的技能
        local bigSkill = petTable.bigSkillId
        if bigSkill == 1 then
            return
        else
            for key,value in pairs(starArray) do
                if value.petBigSkill == bigSkill then
                   PetSkillTable[key].UsedImage:setHide(true)
                   PetSkillTable[key].Button:setHide(true)
                   PetSkillTable[key].UnUsedImage:setHide(true)
                   PetSkillTable[key].UseLabel:setHide(true)
                   PetSkillTable[key].UsingLabel:setHide(false)
                   PetSkillTable[key].Partical:setHide(false)
                end
            end
        end
    end
    PetSkillList:setSize(PetSkillList:getWidth(), PetSkillList:getHeight())
end

function SortByStarLevel( a, b )
    return a.starLevel < b.starLevel
end

---------------------------------------------------
--神兽分页 被动技能展示
function ShowPetPagePassiveSkillView()
    local itemPosX   = 10
    local itemPosY   = 20
    local itemWidth  = 85
    local itemHeight = 125
    local itemGapX   = 20
    XCLOG("ShowMultiPetPassiveSkillView"..tostring(PetPassiveSkillMaxNum))
    for i=1, PetPassiveSkillMaxNum do 
        if PetPagePassiveSkillTable[i] == nil then
            PetPagePassiveSkillTable[i] = CreatePetPassiveSkillItem(PetPagePassiveSkillList, i, itemPosX, itemPosY, itemWidth, itemHeight, false)
        end 
        RefreshPetPassiveSkillItem(i, PetPagePassiveSkillTable[i], itemPosX, itemPosY, itemWidth, itemHeight, false)
        itemPosX = itemPosX + itemWidth + itemGapX
    end 
    --低品质皮肤要显示遮罩
    -- if CurrentPetSkinMaxGridNum < PetPassiveSkillMaxNum then
    --     ShowPetPagePassiveSkillMask()
    -- else
    --     HidePetPagePassiveSkillMask()
    -- end
    local petTalent = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&talent")
    if petTalent == 1 then  -- 1低资质神兽
        ShowPetPagePassiveSkillMask()
    else
        HidePetPagePassiveSkillMask()
    end 
    PetPagePassiveSkillList:setSize(PetPagePassiveSkillList:getWidth(), PetPagePassiveSkillList:getHeight())
end

function ShowPetPagePassiveSkillMask()
    if PetPagePassiveSkillMask == nil then
        PetPagePassiveSkillMask = AddGroupView(PetPagePassiveSkillList, "PasssiveSkillMask", PetPagePassiveSkillList:getWidth()-18, 25, PetPagePassiveSkillList:getWidth()-65, 70, "99000000", "00000000", true, false, false)
        AddLabelView(PetPagePassiveSkillMask, "maskInfo", 0, 22, PetPagePassiveSkillList:getWidth()-65, 22, AlignCenter, FONT_DEFAULT_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_MythicalAnimalsWindow&&highPetSkinInfo"))
    else
        PetPagePassiveSkillMask:setHide(false)
    end 
end 

function HidePetPagePassiveSkillMask()
    if PetPagePassiveSkillMask ~= nil then
        PetPagePassiveSkillMask:setHide(true)
    end
end
--------------------------------------------------

--被动技能
function SetMythicalAnimalsPassiveSkill( petTable )
    --所有被动技能槽
    for k,v in pairs(PetPassiveSkillTable) do
        v.SkillIcon:setHide(true)
        v.SkillFrame:setHide(true)
        v.SkillLock:setHide(false)
        v.SkillName:setText(k..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        v.SkillName:setHide(false)
        v.Partical:setHide(true)
        v.TipButton:setHide(true)
    end
    --可用的技能槽
    if petTable ~= nil then
       local starLevel = GetDataFromDataCenterByKey("card_base&&"..petTable.cardId.."&&starLevel") 
        for i=1,starLevel do
            if PetPassiveSkillTable[tostring(i)] ~= nil then
                PetPassiveSkillTable[tostring(i)].SkillName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&deblocked"))
                PetPassiveSkillTable[tostring(i)].SkillName:setHide(false)
                PetPassiveSkillTable[tostring(i)].SkillLock:setHide(true)
            end
        end
    end
    --装备的被动技能
    if petTable == nil then
        return
    end
    if petTable.data.passiveSkills == nil then
        return
    end

    local passiveSkills = petTable.data.passiveSkills
    if passiveSkills.skill1 ~= nil and passiveSkills.skill1 ~= 0 then
        XCLOG("passiveSkills.skill1.."..passiveSkills.skill1)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill1)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["1"].SkillName:setText(name)
        PetPassiveSkillTable["1"].SkillIcon:setHide(false)
        PetPassiveSkillTable["1"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetPassiveSkillTable["1"].SkillFrame:setHide(false)
        PetPassiveSkillTable["1"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["1"].TipButton:setHide(false)
        PetPassiveSkillTable["1"].TipButton:setTag(passiveSkills.skill1)
    end

    if passiveSkills.skill2 ~= nil and passiveSkills.skill2 ~= 0 then
        XCLOG("passiveSkills.skill2.."..passiveSkills.skill2)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill2)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["2"].SkillName:setText(name)
        PetPassiveSkillTable["2"].SkillIcon:setHide(false)
        PetPassiveSkillTable["2"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetPassiveSkillTable["2"].SkillFrame:setHide(false)
        PetPassiveSkillTable["2"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["2"].TipButton:setHide(false)
        PetPassiveSkillTable["2"].TipButton:setTag(passiveSkills.skill2)
    end

    if passiveSkills.skill3 ~= nil and passiveSkills.skill3 ~= 0 then
        XCLOG("passiveSkills.skill3.."..passiveSkills.skill3)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill3)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["3"].SkillName:setText(name)
        PetPassiveSkillTable["3"].SkillIcon:setHide(false)
        PetPassiveSkillTable["3"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetPassiveSkillTable["3"].SkillFrame:setHide(false)
        PetPassiveSkillTable["3"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["3"].TipButton:setHide(false)
        PetPassiveSkillTable["3"].TipButton:setTag(passiveSkills.skill3)
    end

    if passiveSkills.skill4 ~= nil and passiveSkills.skill4 ~= 0 then
        XCLOG("passiveSkills.skill4.."..passiveSkills.skill4)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill4)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["4"].SkillName:setText(name)
        PetPassiveSkillTable["4"].SkillIcon:setHide(false)
        PetPassiveSkillTable["4"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetPassiveSkillTable["4"].SkillFrame:setHide(false)
        PetPassiveSkillTable["4"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["4"].TipButton:setHide(false)
        PetPassiveSkillTable["4"].TipButton:setTag(passiveSkills.skill4)
    end

    if passiveSkills.skill5 ~= nil and passiveSkills.skill5 ~= 0 then
        XCLOG("passiveSkills.skill5.."..passiveSkills.skill5)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill5)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["5"].SkillName:setText(name)
        PetPassiveSkillTable["5"].SkillIcon:setHide(false)
        PetPassiveSkillTable["5"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetPassiveSkillTable["5"].SkillFrame:setHide(false)
        PetPassiveSkillTable["5"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["5"].TipButton:setHide(false)
        PetPassiveSkillTable["5"].TipButton:setTag(passiveSkills.skill5)
    end
end

ChangeSkillId = nil
--更换主动技能
function OnUseButtonPressed( self )
    ChangeSkillId = GetDataFromDataCenterByKey("card_pet_star_level&&"..self:getTag().."&&petBigSkill")
    XCLOG("ChangeSkillId.."..ChangeSkillId)
    local requestData = {}
    requestData[1] = "Alliance.changePetSkill"
    requestData[2] = {self:getTag()}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnUseSkillCallBack", 1)
end

function OnUseSkillCallBack( evnet , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        cardTable[PetDBID].bigSkillId = ChangeSkillId
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))
        
        GetUserPetData()
        SetMythicalAnimalsSkill( PetTable )
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnSkillTipButtonPressed( self )
    local tag = tostring(self:getTag())
    XCLOG("tag..:"..tostring(self:getTag()))

    local skillTable = GetDataFromDataCenterByKey("skill_base&&"..tag)
    MainView_SkillTipView:setHide(false)
    SkillName:setText(skillTable.name)
    local str = "png/item/petSkill/"..GetDataFromDataCenterByKey("skill_pet_skill&&".. tag .."&&icon")
    BGFrame:setImage("png/ui/windows/AllianceFactoryCopy/frame_orange.png")
    ColorName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&colorFour"))
    BGIcon:setImage(str)
    SkillDetail:rtClear()
    SkillDetail:rtAppendText(skillTable.desc,"Default-20",20,"ffffffff")
end

function OnHideSkillTipButtonPressed( self )
    XCLOG("tag:"..tostring(self:getTag()))
    MainView_SkillTipView:setHide(true)
end

function OnPassiveSkillButtonPressed( self )
    XCLOG("tag:"..tostring(self:getTag()))
    local tag = tostring(self:getTag())
    MainView_SkillTipView:setHide(false)

    local skillTable = GetDataFromDataCenterByKey("skill_pet_passive&&"..tag)
    MainView_SkillTipView:setHide(false)
    SkillName:setText(skillTable.name)
    local str = "png/item/petSkill/"..skillTable.icon
    BGIcon:setImage(str)
    SkillDetail:rtClear()
    SkillDetail:rtAppendText(skillTable.desc,"Default-20",20,"ffffffff")

    local color = skillTable.color
    local srcFrame = GetPassiveSkillFrameSrc(color)
    -- if color == RED_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
    -- elseif color == ORANGE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
    -- elseif color == PURE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
    -- elseif color == BLUE_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
    -- elseif color == GREEN_TYPE then
    --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
    -- end
    BGFrame:setImage(srcFrame)
    ColorName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&colorIs")..color)
end

function OnScoreToDownButtonPressed( self )
    PagesView:gotoNextPage()
end

function OnScoreToUpButtonPressed( self )
    PagesView:gotoPrevPage()
end
-- ***************************************************
-- 升级分页
-- ***************************************************
function ShowPetLevelUpgrade()
    CreatePetLevelRoleView()
    InitPetLevelMessage()
end

PetLevelRole = nil
PreUpgraidLevelPetTable = nil
PreUpgraidLevel = nil
function CreatePetLevelRoleView()
    --神兽动画
    --local resId = GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&resID2")
    local resId = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&resID2")
    XCLOG("resId.."..resId)
    if PetLevelRole == nil then
        ShenShouLevelStandView:setHide(false)
        PetLevelRole = CreateRoleView(ShenShouLevelStandView , RoleResIDFilter(resId) ,"roleStand3" , false)
        PetLevelRole.MainView:setHide(false)
        RoleStandOnXY(PetLevelRole, 165, 260)
    end
    ShowRoleAction(PetLevelRole, kActionIDStandBy)
    PlayRoleAction(PetLevelRole, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end

function InitPetLevelMessage()
    local petId = PetTable.cardId
    local starLevel = GetDataFromDataCenterByKey("card_base&&"..petId.."&&starLevel")
    local curPetLevel = DataCenterCardExp2Level(PetTable.xp , GetDataFromDataCenterByKey("card_base&&"..petId.."&&starLevel"))
    local nextlevel =  curPetLevel + 1
    local maxLevel = GetGlobalSettingsValueByKey( "maxUserLevel" )
    if curPetLevel == maxLevel then
        nextlevel = curPetLevel
    end
    
    local nextXp = GetDataFromDataCenterByKey("card_level&&"..nextlevel).xp
    local str = PetTable.xp.."/"..nextXp
    expLabel:setText(str)
    UpgradeLevel:setText(curPetLevel)
    if starLevel == 1 then
            thisGroup:RetainImage("png/battle/UI/1star.png")
            UpgradeStar:setImage("png/battle/UI/1star.png")
        elseif starLevel == 2 then
            thisGroup:RetainImage("png/battle/UI/2star.png")
            UpgradeStar:setImage("png/battle/UI/2star.png")
        elseif starLevel == 3 then
            thisGroup:RetainImage("png/battle/UI/3star.png")
            UpgradeStar:setImage("png/battle/UI/3star.png")
        elseif starLevel == 4 then
            thisGroup:RetainImage("png/battle/UI/4star.png")
            UpgradeStar:setImage("png/battle/UI/4star.png")
        elseif starLevel == 5 then
            thisGroup:RetainImage("png/battle/UI/5star.png")
            UpgradeStar:setImage("png/battle/UI/5star.png")
        elseif starLevel == 6 then
            thisGroup:RetainImage("png/battle/UI/6star.png")
            UpgradeStar:setImage("png/battle/UI/6star.png")
        elseif starLevel == 7 then
            thisGroup:RetainImage("png/battle/UI/7star.png")
            UpgradeStar:setImage("png/battle/UI/7star.png")
        elseif starLevel == 8 then
            thisGroup:RetainImage("png/battle/UI/8star.png")
            UpgradeStar:setImage("png/battle/UI/8star.png")
        elseif starLevel == 9 then
            thisGroup:RetainImage("png/battle/UI/9star.png")
            UpgradeStar:setImage("png/battle/UI/9star.png")
        elseif starLevel == 10 then
            thisGroup:RetainImage("png/battle/UI/10star.png")
            UpgradeStar:setImage("png/battle/UI/10star.png")
        end

    local attributeJson = DataCenterGetCardUIAttrib(PetDBID)
    local attributeTable = json4lua_decode(attributeJson)    
    --PreUpgraidLevelPetTable = attributeTable
    --PreUpgraidLevel = curPetLevel
    UpgradeHurtAbs:setText(attributeTable.ABS_DMG)
    UpgradeHurtFree:setText(tostring(attributeTable.DMG_REDUCE*100).."%")
    UpgradeBlood:setText(math.floor(attributeTable.HEALTH_POINT) )
    UpgradeResuem:setText(math.floor(attributeTable.RECU_POINT) )

    ClearSwallowMater()         --清空吞噬升级的物品
end 

SwallowMaterialTable = {}
AllSwallowMaterialTable = {}
function ClearSwallowMater()
    for k,v in pairs(SwallowMaterialConTiner) do
        v.icon:setImage("")
        v.count:setText("0")
        v.count:setHide(true)
    end
    SwallowMaterialTable = {}
    UpgradeLevelButton:setHide(true)
    SwallowExpLabel:setHide(true)
    SwallowExpBg:setHide(true)
end

--刷新数据函数
function GetSwallowAllData()
    AllSwallowMaterialTable = {}
    local userItems = GetDataFromDataCenterByKey("UserArchive&&user_item")
    for k,v in pairs(userItems) do
        local xp = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&petXp")
        if xp > 0 then
            local tab = {}
            tab.dbId = k
            tab.itemId = v.itemId
            tab.count = v.count
            tab.xp = xp
            table.insert(AllSwallowMaterialTable,tab)
        end
    end
    for k,v in pairs(SwallowMaterialTable) do
        for key,value in pairs(AllSwallowMaterialTable) do
            if value.dbId == v.dbId then
                value.count = value.count - v.count
                if value.count <= 0 then
                    table.remove(AllSwallowMaterialTable , key)
                end
            end
        end
    end
    table.sort(SwallowMaterialTable,sortFunByItemId)
    table.sort(AllSwallowMaterialTable,sortFunByItemId)
    XCLOG("SwallowMaterialTable.."..json4lua_encode(SwallowMaterialTable))
    XCLOG("AllSwallowMaterialTable.."..json4lua_encode(AllSwallowMaterialTable))
end

function sortFunByItemId( a , b )
    return a.itemId > b.itemId
end

SwallowXp = 0
function CreateSwallowMaterialList()
    GetSwallowAllData()
    MainView_UpgradeSwallowView:setHide(false)
    SwallowList:deleteAllSubView()

    if #SwallowMaterialTable <= 0 then
        MainView_UpgradeSwallowView_SelectedButton:setHide(true)
    else
        MainView_UpgradeSwallowView_SelectedButton:setHide(false)
    end

    local posx = 40
    local posy = 30
    local index = 1
    SwallowXp = 0
    for k,v in pairs(SwallowMaterialTable) do
        if index > 5 then
            index = 1
            posy = posy + 106
            posx = 40
        end
        CreateSwallowCell(SwallowList , posx , posy , v , true)
        index = index + 1
        posx = posx + 105
        SwallowXp = SwallowXp + v.xp * v.count
    end
    MainView_UpgradeSwallowView_ExperienceText:setText(GetMultiLang("ml_MythicalAnimalsWindow&&experienceIs")..SwallowXp)

    for k,v in pairs(AllSwallowMaterialTable) do
        if index > 5 then
            index = 1
            posy = posy + 106
            posx = 40
        end
        CreateSwallowCell(SwallowList , posx , posy , v , false)
        index = index + 1
        posx = posx + 105
    end
    SwallowList:setSize(SwallowList:getWidth(),SwallowList:getHeight())
end

function CreateSwallowCell( parentView , posx , posy , data , isSwallow )
    local baseView = AddView(parentView, "parentView", posx, posy, 80, 80, false, false)
    AddImageView(baseView, "bgImage", 0, 0, 80, 80, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
    if isSwallow == true then
        AddImageView(baseView, "frame", 0, 0, 85, 85, false, false, false, "png/ui/windows/AllianceFactoryCopy/frame_orange.png")
    end
    local src = GetItemImageByID(data.itemId)
    AddImageView(baseView, "icon", 4, 4, 72, 72, false, false, false, src)
    AddLabelView(baseView, "count", 4, 4, 72, 20, AlignRight, "Default-20", 20, "ffffffff", false, data.count)

    if isSwallow == true then
        AddImageView(baseView, "icon", 50, 50, 34, 30, false, false, false, "png/ui/windows/AllianceHallWindow/allow_icon.png")
    else
        XCLOG("Add Button")
        local btn = AddButtonView(baseView, json4lua_encode(data), 0, 0, 72, 72, "SelectMaterialCountView", nil, nil, nil, false, "")
        btn:setDefaultClick(false)
    end
end


function SelectMaterialCountView( self )
    local tag = self:getTag()
    XCLOG("tag..."..tag)
    local data = json4lua_decode(tag)
    SelectMaterialCount( data )
end

CurrentSelectMaterial = nil   -- 选中的物品
SelectMaterial = nil         -- 添加到吞噬的物品
CurItemMaxNum = 0
function SelectMaterialCount( data )
    MainView_SwallowArticleCountView:setHide(false)
    UseNum:setText(data.count)
    UseNumAll:setText(data.count)
    CurItemMaxNum = data.count
    local nameStr = GetDataFromDataCenterByKey("item_base&&"..data.itemId.."&&name")
    MainView_SwallowArticleCountView_Info1:setText(nameStr)
    XCLOG("data...."..json4lua_encode(data))
    CurrentSelectMaterial = data
    SelectMaterial = data
    GoToMaxNum()
end

function SliderDataInit( ... )
    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()
end

function OnSlideSpeedValueSlider( button, value, startX )
    startX = startX - 22
    if (startX <= SlideItemX-640 or startX >= (SlideItemX + SlideItemW) + 640) then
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

--刷新划块对应数据
function UpdateSpeedValue(value)
    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)
    local curW = value - SlideStripCX
    CurUseNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    UseNum:setText(CurUseNum)
    SlideItemX = value
end

function UseStart( self )
    XCLOG("SelectMaterial.."..json4lua_encode(SelectMaterial))
    SelectMaterial.count = CurUseNum
    if #SwallowMaterialTable >= 5 then
        ShowFloatMessage(GetMultiLang("ml_MythicalAnimalsWindow&&swallowSlotFull"),1.5)
    else
        table.insert(SwallowMaterialTable , SelectMaterial)
    end
    XCLOG("SwallowMaterialTable.."..json4lua_encode(SwallowMaterialTable))
    MainView_SwallowArticleCountView:setHide(true)
    CreateSwallowMaterialList()
end 

function UseCancel( self )
    CurrentSelectMaterial = {}
    MainView_SwallowArticleCountView:setHide(true)
end 

function GoToMaxNum( self )
    --SelectMaterial.count = CurrentSelectMaterial.count
    UpdateSpeedValue(SlideStripMaxX)
end 

--选择吞噬物品
function OnSelectedUpgradePressed( self )
    local tag = self:getTag()
    XCLOG("tag...."..tag)
    XCLOG("SwallowMaterialTable.."..json4lua_encode(SwallowMaterialTable[tonumber(tag)]))
    if SwallowMaterialTable[tonumber(tag)] == nil then
        CreateSwallowMaterialList()
    else
        table.remove(SwallowMaterialTable,tonumber(tag))
        SetMaterialSelect()
    end
    XCLOG("SwallowMaterialTable...."..json4lua_encode(SwallowMaterialTable))
end

function SetMaterialSelect()
    for k,v in pairs(SwallowMaterialConTiner) do
        v.icon:setImage("")
        v.count:setHide(true)
    end
    local xp = 0
    for k,v in pairs(SwallowMaterialTable) do
        local src = GetItemImageByID(v.itemId)
        xp = xp + v.xp * v.count
        SwallowMaterialConTiner[tostring(k)].icon:setImage(src)
        SwallowMaterialConTiner[tostring(k)].count:setHide(false)
        SwallowMaterialConTiner[tostring(k)].count:setText(v.count)
    end
    if #SwallowMaterialTable == 0 then
        UpgradeLevelButton:setHide(true)
        SwallowExpLabel:setHide(true)
        SwallowExpBg:setHide(true)
    else
        SwallowExpLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&experienceIs")..xp)
        SwallowExpBg:setHide(false)
    end
end

--物品选择界面的选择按钮
function OnSelectedButtonPressed( self )
    if #SwallowMaterialTable >= 0 then
        UpgradeLevelButton:setHide(false)
        SwallowExpLabel:setHide(false)
        SwallowExpBg:setHide(false)
    else
        UpgradeLevelButton:setHide(true)
        SwallowExpLabel:setHide(true)
        SwallowExpBg:setHide(true)
    end
    for k,v in pairs(SwallowMaterialConTiner) do
        v.icon:setImage("")
        v.count:setHide(true)
    end
        
    for k,v in pairs(SwallowMaterialTable) do
        local src = GetItemImageByID(v.itemId)
        SwallowMaterialConTiner[tostring(k)].icon:setImage(src)
        SwallowMaterialConTiner[tostring(k)].count:setText(v.count)
        SwallowMaterialConTiner[tostring(k)].count:setHide(false)
    end
    SwallowExpLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&experienceIs")..SwallowXp)
    MainView_UpgradeSwallowView:setHide(true)
end

function OnUpgradeLevelButtonPressed( self )
    UpgradeLevelButton:setTouchEnable(0)
    local maxLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    local maxXp = GetDataFromDataCenterByKey("card_level&&"..maxLevel.."&&xp")
    XCLOG("maxXp...."..maxXp)
    local currentXp = PetTable.xp
    local addedXp = currentXp + SwallowXp
    if currentXp >= maxXp then
        UpgradeLevelButton:setTouchEnable(1)
        ShowMessage(MainView, "tip", nil, GetMultiLang("ml_MythicalAnimalsWindow&&levelMax"), nil, nil, nil, nil, true)
        return
    end
    if addedXp > maxXp then
        ShowMessage(MainView, "tip", nil, GetMultiLang("ml_MythicalAnimalsWindow&&experienceOverFloat"), nil, nil, OkClickedFunction, CancleClickedFunction, true)
    else
        OkClickedFunction()
    end
    --UpgradeLevelButton:setTouchEnable(1)
end

function CancleClickedFunction( self )
    UpgradeLevelButton:setTouchEnable(1)
end

function OkClickedFunction()
    local swallowData = {}
    for k,v in pairs(SwallowMaterialTable) do
        if swallowData[tostring(v.itemId)] ~= nil then
            swallowData[tostring(v.itemId)] = v.count + swallowData[tostring(v.itemId)]
        else
            swallowData[tostring(v.itemId)] = v.count
        end
    end
    local attributeJson = DataCenterGetCardUIAttrib(PetDBID) 
    PreUpgraidLevelPetTable = json4lua_decode(attributeJson)
    PreUpgraidLevel = DataCenterCardExp2Level(PetTable.xp , GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&starLevel"))
    local requestData = {}
    requestData[1] = "Alliance.swallowItem"
    requestData[2] = {swallowData}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnUpgradeLevelCallBack", 1)
end

function OnUpgradeLevelCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        local petData = json4lua_decode(str)
        cardTable[PetDBID] = petData.card
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))
        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        --播放动画
        Addeffect(UpgradeLeveView, "SS-shengjitexiao-1", 1, "tag", "OnUpgradeLevelActionEnd", nil, 150, 200, 1)
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnUpgradeLevelActionEnd()
    UpgradeLevelButton:setTouchEnable(1)
    GetUserPetData()
    ShowPetLevelUpgrade()
    ShowUpgradeLevelView()
end

function ShowUpgradeLevelView()
    MainView_ResultView:setHide(false)
    MainView_ResultView_HeroIconBG:setImage("png/ui/frames/orange_bg.png")
    local resID = GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&resID2")
    local headImg = "png/role/"..resID.."/portrait/3.png"
    thisGroup:RetainImage(headImg)
    MainView_ResultView_HeroIcon:setImage(headImg)
    MainView_ResultView_HeroFrameIcon:setImage("png/ui/frames/orange_frame.png")
    MainView_ResultView_NameLabel:setText(PetTable.data.customName)

    MainView_ResultView_LVLabel:setText("Lv  "..PreUpgraidLevel)
    local curLevel = DataCenterCardExp2Level(PetTable.xp , GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&starLevel"))
    MainView_ResultView_NextLVLabel:setText("Lv  "..curLevel)

    local attributeJson = DataCenterGetCardUIAttrib(PetDBID)
    local attributeTable = json4lua_decode(attributeJson)

    
    MainView_ResultView_HPLabel:setText(math.floor(PreUpgraidLevelPetTable.HEALTH_POINT))
    MainView_ResultView_NextHPLabel:setText(math.floor(attributeTable.HEALTH_POINT))
    MainView_ResultView_HPGrowLabel:setText("(+"..(math.floor(attributeTable.HEALTH_POINT)-math.floor(PreUpgraidLevelPetTable.HEALTH_POINT))..")")

    MainView_ResultView_AttackLabel:setText(math.floor(PreUpgraidLevelPetTable.RECU_POINT))
    MainView_ResultView_NextAttackLabel:setText(math.floor(attributeTable.RECU_POINT))
    MainView_ResultView_AttackGrowLabel:setText("(+"..(math.floor(attributeTable.RECU_POINT)-math.floor(PreUpgraidLevelPetTable.RECU_POINT))..")")

    MainView_ResultView_DefLabel:setText(PreUpgraidLevelPetTable.ABS_DMG)
    MainView_ResultView_NextDefLabel:setText(attributeTable.ABS_DMG)
    MainView_ResultView_DefGrowLabel:setText("(+"..(attributeTable.ABS_DMG-PreUpgraidLevelPetTable.ABS_DMG)..")")

    MainView_ResultView_RecoverLabel:setText(tostring(PreUpgraidLevelPetTable.DMG_REDUCE*100).."%")
    MainView_ResultView_NextRecoverLabel:setText(tostring(attributeTable.DMG_REDUCE*100).."%")
    MainView_ResultView_RecoverGrowLabel:setText("(+"..tostring((attributeTable.DMG_REDUCE-PreUpgraidLevelPetTable.DMG_REDUCE)*100).."%)")
end

function OnConfirmResult( self )
    MainView_ResultView:setHide(true)
end
-- ***************************************************
-- 升星分页
-- ***************************************************

function ShowPetStarUpgrade()
    StarUpgradeAttribute()
    StarUpgradematerial()
    CreateUpgradePetRole()
end

CurPetLevel = 0
PetStarLevel = 1
--设置属性增加
function StarUpgradeAttribute()
    local curStarPetId = PetTable.cardId
    PetStarLevel = GetDataFromDataCenterByKey("card_base&&"..curStarPetId.."&&starLevel")
    local curPetLevel = DataCenterCardExp2Level(PetTable.xp , PetStarLevel)
    CurPetLevel = curPetLevel
    XCLOG("PetStarLevel..."..PetStarLevel)

    local nextStarPetId = GetDataFromDataCenterByKey("card_base&&"..curStarPetId.."&&advId")
    if nextStarPetId == 0 then
        nextStarPetId = curStarPetId
    end
     XCLOG("nextStarPetId..."..nextStarPetId)
    local nextPetLevel = DataCenterCardExp2Level(PetTable.xp , GetDataFromDataCenterByKey("card_base&&"..nextStarPetId.."&&starLevel"))

    local str = ""
    if (PetStarLevel == 5) and (nextStarPetId == curStarPetId) then
        nextStarPetId = curStarPetId
        --str = "已达满星。"
        str = GetMultiLang("ml_MythicalAnimalsWindow&&streLevelMax")
        SXAllianceLabel:setHide(false)
    else
        local name = GetDataFromDataCenterByKey("skill_base&&"..GetDataFromDataCenterByKey("card_base&&"..nextStarPetId.."&&bigSkillId").."&&name")
        --str = "升星后神兽可获得"..name.."且可以解锁一个技能槽"
        str = GetMultiLang2("ml_MythicalAnimalsWindow&&upgradeStarLevelReward",1,name)
        SXAllianceLabel:setHide(true)
    end

    local curPetTable = GetDataFromDataCenterByKey("card_base&&"..curStarPetId)
    local nextPetTable = GetDataFromDataCenterByKey("card_base&&"..nextStarPetId)

    local attributeBeginJson = DataCenterGetCardUIAttrib(PetDBID)
    local attributeBeginTable = json4lua_decode(attributeBeginJson)

    UpgradeBloodBegin:setText(math.floor(attributeBeginTable.HEALTH_POINT) )
    UpgradeResuemStar:setText(math.floor(attributeBeginTable.RECU_POINT) )
    UpgradeHurtAbsBegin:setText(attributeBeginTable.ABS_DMG)
    UpgradeHurtFreeBegin:setText(tostring(attributeBeginTable.DMG_REDUCE*100).."%")

    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&cardId",json4lua_encode(nextStarPetId))
    local attributeEndJson = DataCenterGetCardUIAttrib(PetDBID)
    local attributeEndTable = json4lua_decode(attributeEndJson)
    UpgradeBloodEnd:setText(math.floor(attributeEndTable.HEALTH_POINT) )
    UpgradeResuemEnd:setText(math.floor(attributeEndTable.RECU_POINT) )
    UpgradeHurtAbsEnd:setText(attributeEndTable.ABS_DMG)
    UpgradeHurtFreeEnd:setText(tostring(attributeEndTable.DMG_REDUCE*100).."%")

    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&cardId",json4lua_encode(curStarPetId))
    NoticeInfo:rtClear()
    NoticeInfo:rtAppendText(str,"Default-18",18,"FF58f37c")

    --星级
    if PetStarLevel == 1 then
        thisGroup:RetainImage("png/battle/UI/1star.png")
        UpgradeStarTable:setImage("png/battle/UI/1star.png")
    elseif PetStarLevel == 2 then
        thisGroup:RetainImage("png/battle/UI/2star.png")
        UpgradeStarTable:setImage("png/battle/UI/2star.png")
    elseif PetStarLevel == 3 then
        thisGroup:RetainImage("png/battle/UI/3star.png")
        UpgradeStarTable:setImage("png/battle/UI/3star.png")
    elseif PetStarLevel == 4 then
        thisGroup:RetainImage("png/battle/UI/4star.png")
        UpgradeStarTable:setImage("png/battle/UI/4star.png")
    elseif PetStarLevel == 5 then
        thisGroup:RetainImage("png/battle/UI/5star.png")
        UpgradeStarTable:setImage("png/battle/UI/5star.png")
    elseif PetStarLevel == 6 then
        thisGroup:RetainImage("png/battle/UI/6star.png")
        UpgradeStarTable:setImage("png/battle/UI/6star.png")
    elseif PetStarLevel == 7 then
        thisGroup:RetainImage("png/battle/UI/7star.png")
        UpgradeStarTable:setImage("png/battle/UI/7star.png")
    elseif PetStarLevel == 8 then
        thisGroup:RetainImage("png/battle/UI/8star.png")
        UpgradeStarTable:setImage("png/battle/UI/8star.png")
    elseif PetStarLevel == 9 then
        thisGroup:RetainImage("png/battle/UI/9star.png")
        UpgradeStarTable:setImage("png/battle/UI/9star.png")
    elseif PetStarLevel == 10 then
        thisGroup:RetainImage("png/battle/UI/10star.png")
        UpgradeStarTable:setImage("png/battle/UI/10star.png")
    end
end

UpgradeStarLevelRole = nil
function CreateUpgradePetRole( )
    --神兽动画
    local resId = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&resID2")
    XCLOG("resId.."..resId)

    if UpgradeStarLevelRole == nil then
        ShenShouStandView:setHide(false)
        UpgradeStarLevelRole = CreateRoleView(ShenShouStandView , RoleResIDFilter(resId) ,"roleStand1" , false)
        UpgradeStarLevelRole.MainView:setHide(false)
        --UpgradeStarLevelRole.MainView:setPosition(50, 50)
        RoleStandOnXY(UpgradeStarLevelRole, 165, 260)
    end
    ShowRoleAction(UpgradeStarLevelRole, kActionIDStandBy)
    PlayRoleAction(UpgradeStarLevelRole, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end

function ObjectToArray( aObj )
    local aArray = {}
    for k,v in pairs(aObj) do
        table.insert(aArray , v)
    end
    return aArray
end

function SortFun( a , b )
    return a.id > b.id
end

IsHaveMaterial = {}
IsHaveMaterial["1"] = false
IsHaveMaterial["2"] = false
function StarUpgradematerial()
    local materialTab = ObjectToArray(GetDataFromDataCenterByKey("card_base&&"..PetTable.cardId.."&&advMaterial"))
    table.sort( materialTab, SortFun )
    XCLOG("materialTab..."..json4lua_encode(materialTab))

    if #materialTab == 0 then
        SXTable["1"].SXIcon:setHide( true )
        SXTable["1"].SXButton:setHide( true )
        SXTable["1"].SXCount:setHide( true )
        SXTable["1"].SXName:setHide(true)

        SXTable["2"].SXIcon:setHide( true )
        SXTable["2"].SXButton:setHide( true )
        SXTable["2"].SXCount:setHide( true )
        SXTable["2"].SXName:setHide(true)
    end

    local userItem = GetDataFromDataCenterByKey("UserArchive&&user_item")
    IsHaveMaterial["1"] = false
    IsHaveMaterial["2"] = false
    local i = 1
    for k,v in pairs(materialTab) do
        local src = GetItemImageByID( v.id )
        local count = 0
        for key,value in pairs(userItem) do
            if value.itemId == v.id then
                count = count + value.count
            end
        end
        local str = count.."/"..v.value
        local name = GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name")
        thisGroup:RetainImage(src)
        SXTable[tostring(i)].SXIcon:setHide( false )
        SXTable[tostring(i)].SXButton:setHide( false )
        SXTable[tostring(i)].SXCount:setHide( false )
        SXTable[tostring(i)].SXName:setHide( false )
        SXTable[tostring(i)].SXIcon:setImage( src )
        SXTable[tostring(i)].SXButton:setTag( v.id )
        SXTable[tostring(i)].SXCount:setText( str )
        SXTable[tostring(i)].SXName:setText( name )

        if count >= v.value then
            IsHaveMaterial[tostring(i)] = true
            SXTable[tostring(i)].SXCount:setColor("ffffffff")
            SXTable[tostring(i)].SXName:setColor("ffffffff")
        else
            SXTable[tostring(i)].SXCount:setColor("FFFC5F40")
             SXTable[tostring(i)].SXName:setColor("FFFC5F40")
        end
        i = i + 1
    end
    if IsHaveMaterial["1"] and IsHaveMaterial["2"] then
        UpgradeStarImageOn:setHide(false)
        UpgradeStarImage:setHide(false)
        UpgradeStarLevelButton:setTouchEnable(1)
    else
        UpgradeStarImageOn:setHide(false)
        UpgradeStarImage:setHide(true)
        UpgradeStarLevelButton:setTouchEnable(0)
    end
end

function OnSXButtonPressed( self )
    local tag = self:getTag()
    XCLOG("tag...."..tag)
    local iconURL = GetItemImageByID(tag)
    local name = GetDataFromDataCenterByKey("item_base&&"..tag.."&&name")
    local des1 = GetDataFromDataCenterByKey("item_base&&"..tag.."&&desc1")
    local des2 = GetDataFromDataCenterByKey("item_base&&"..tag.."&&desc2")
    local des = des1.."\n"..des2
    ShowToolTip( MainView, self, iconURL, name, des ,nil,nil,nil,tag)
end


function OnUpgradeStarLevelButtonPressed( self )
    UpgradeStarLevelButton:setTouchEnable(0)
    local limitLevel  = GetDataFromDataCenterByKey("card_pet_star_level&&"..PetStarLevel.."&&upgradePetLevelLimt")
    if CurPetLevel >= limitLevel then
        local requestData = {}
        requestData[1] = "Alliance.upgradePetStar"
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnUpgradeStarLevelCallBack", 1)
    else
        --local str = "升到下一星阶需要神兽等级达到"..limitLevel.."级。"
        local str = GetMultiLang2("ml_MythicalAnimalsWindow&&upgradeStarRechargelevel",1,limitLevel)
        UpgradeStarLevelButton:setTouchEnable(1)
        ShowMessage(MainView, "Tag", nil, str, nil, nil, nil, nil, false)
    end
end

function OnUpgradeStarLevelCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        local petData = json4lua_decode(str)
        cardTable[PetDBID] = petData.card
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))
        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        --播放动画
        ShengXingMaterialPartical1:deleteAllSubView()
        ShengXingMaterialPartical2:deleteAllSubView()
        Addeffect(ShengXingMaterialPartical1, "SS-wupinxiaohao-1", 1, "tag1", nil, nil, 62, 62, 0.6)
        Addeffect(ShengXingMaterialPartical2, "SS-wupinxiaohao-1", 1, "tag2", nil, nil, 62, 62, 0.6)
        Addeffect(UpgradeView, "SS-shengxingtexiao-1", 1, "tag3", "OnUpgradeStarLevelActionEnd", nil, 150, 200, 1)
    else
        UpgradeStarLevelButton:setTouchEnable(1)
        ShowErrorCodeMessage(ec)
    end
end

function OnUpgradeStarLevelActionEnd()
    UpgradeStarLevelButton:setTouchEnable(1)
    GetUserPetData()
    ShowPetStarUpgrade()
end

-- ***************************************************
-- 被动技能分页
-- ***************************************************
function ShowPetPassiveSkill()
    XCLOG("ok in ShowPetPassiveSkill...")
    if IsShowNewAddedPassiveSkill == true then
        XCLOG("ok in ShowPetPassiveSkill...A")
        ShowPassiveSkillPageSkillView()
        SelectedPassiveSkill(SelectPos)
    else
        XCLOG("ok in ShowPetPassiveSkill...B")
        SetPetPassiveSkillToip( PetTable )
        SelectPassiveSkillMsg( tostring(SelectPos) )
    end
end

-------------------------------------------------------
--新增被动技能十个格
function ShowPassiveSkillPageSkillView()
    local itemPosX   = 10
    local itemPosY   = 20
    local itemWidth  = 85
    local itemHeight = 125
    local itemGapX   = 20
    for i=1, PetPassiveSkillMaxNum do 
        if PassivePageSkillTable[i] == nil then
            PassivePageSkillTable[i] = CreatePetPassiveSkillItem(PassivePageNewSkillList, i, itemPosX, itemPosY, itemWidth, itemHeight, true)
        end 
        RefreshPetPassiveSkillItem(i, PassivePageSkillTable[i], itemPosX, itemPosY, itemWidth, itemHeight, true)
        itemPosX = itemPosX + itemWidth + itemGapX
    end 
    --低品质皮肤要显示遮罩
    -- if CurrentPetSkinMaxGridNum < PetPassiveSkillMaxNum then
    --     ShowPassivePageSkillMask()
    -- else
    --     HidePassivePageSkillMask()
    -- end 
    local petTalent = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&talent")
    if petTalent == 1 then  -- 1低资质神兽
        ShowPassivePageSkillMask()
    else
        HidePassivePageSkillMask()
    end
    PassivePageNewSkillList:setSize(PassivePageNewSkillList:getWidth(), PassivePageNewSkillList:getHeight())
end

function ShowPassivePageSkillMask()
    if PassivePageSkillMask == nil then
        PassivePageSkillMask = AddGroupView(PassivePageNewSkillList, "PassivePageSkillMask", PassivePageNewSkillList:getWidth()-18, 25, PassivePageNewSkillList:getWidth()-65, 70, "99000000", "00000000", true, false, false)
        AddLabelView(PassivePageSkillMask, "maskInfo", 0, 22, PassivePageNewSkillList:getWidth()-65, 22, AlignCenter, FONT_DEFAULT_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_MythicalAnimalsWindow&&highPetSkinInfo"))
    else
        PassivePageSkillMask:setHide(false)
    end 
end 

function HidePassivePageSkillMask()
    if PassivePageSkillMask ~= nil then
        PassivePageSkillMask:setHide(true)
    end
end

function RefreshPetPassiveSkillItem(index, container, posx, posy, width, height, isPassiveView)    
    --技能槽未开启
    XCLOG("RefreshPetPassiveSkillItem 0 : "..tostring(CurrentPassiveSkillGridNum).." "..tostring(PetPassiveSkillMaxNum))
    XCLOG("RefreshPetPassiveSkillItem 1 : "..tostring(CurrentPetSkinMaxGridNum))
    XCLOG("RefreshPetPassiveSkillItem 2 : "..tostring(PetPassiveSkillLowTalentGridNum))
    XCLOG("OK in RefreshPetPassiveSkillItem  index : "..tostring(index))
    XCLOG("OK in RefreshPetPassiveSkillItem  PetSkinsData : "..tostring(json4lua_encode(PetSkinsData)))
    container.particle:setHide(true)
    if index > CurrentPassiveSkillGridNum then
        container.skillIcon:setHide(true)
        container.skillFrame:setHide(true)
        container.skillLock:setHide(false)
        local positionData = PetSkinsData.position[tostring(index)]
        if CurrentPetSkinMaxGridNum == PetPassiveSkillMaxNum then
            container.skillName:setText(positionData.value..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        else
            if PetPassiveSkillLowTalentGridNum < index then
                container.skillName:setText("")
            else
                container.skillName:setText(positionData.value..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
            end 
        end 
        container.skillName:setHide(false)
        container.skillButton:setHide(true)
    else
        local skillStr = "skill"..index
        local skillId  =  PetTable.data.passiveSkills[skillStr]
        XCLOG("RefreshPetPassiveSkillItem.. "..tostring(skillId))
        -- container.particle:setHide(true)
        if skillId ~= nil and skillId ~= 0 then
            --有技能槽有技能 
            local passiveData = GetDataFromDataCenterByKey("skill_pet_passive&&"..skillId)
            local imgSrc = "png/item/petSkill/"..passiveData.icon
            thisGroup:RetainDynamicImage(imgSrc)
            container.skillName:setText(passiveData.name)
            container.skillIcon:setHide(false)
            container.skillIcon:setImage(imgSrc)
            container.skillFrame:setHide(false)
            container.skillFrame:setImage(SkillFrame[passiveData.color])
            container.skillButton:setHide(false)
            if isPassiveView == false then
                container.skillButton:setTag(skillId)
            end 
        else
            --有技能槽无技能
            container.skillName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&deblocked"))
            container.skillName:setHide(false)
            -- container.skillLock:setHide(true)
            if isPassiveView == true then
                container.skillButton:setHide(false)
            else
                container.skillButton:setHide(true)
            end 
        end  
        container.skillLock:setHide(true)
    end  
end

function CreatePetPassiveSkillItem(parentView, index, posx, posy, width, height, isPassiveView)
    local itemContainer = {}
    local baseView = AddView(parentView, index, posx, posy, width, height, false, false)
    itemContainer.skillBg       = AddImageView(baseView, "skillBg"..index, (width-72)/2, 4, 72, 72, false, false, false, "png/ui/windows/MythicalAnimalsWindow/skill_frame.png")
    itemContainer.skillIcon     = AddImageView(baseView, "skillIcon"..index, (width-70)/2, 5, 70, 70, false, false, false, "")
    itemContainer.skillFrame    = AddImageView(baseView, "skillFrame"..index, (width-74)/2, 3, 74, 74, false, false, false, "")
    itemContainer.skillLock     = AddImageView(baseView, "skillLock"..index, (width-72)/2, 4, 72, 72, false, false, false, "png/ui/windows/MythicalAnimalsWindow/skill_lock.png")
    itemContainer.particle      = AddEffectView(baseView, "SS-xunhuankuang-1", "particle"..index, -1, nil, true, 81, 77, 0.5)
    itemContainer.particle:setHide(true)
    if isPassiveView == true then
        itemContainer.skillButton   = AddButtonView(baseView, index, (width-72)/2, 4, 72, 72, "OnNewAddedPassiveSkillButtonPressed", nil, nil, nil, false, "", "", "", 1)
    else
        itemContainer.skillButton   = AddButtonView(baseView, index, (width-72)/2, 4, 72, 72, "OnPassiveSkillButtonPressed", nil, nil, nil, false, "", "", "", 1)
    end 
    itemContainer.skillButton:setDefaultClick(false)
    itemContainer.skillName     = AddLabelView(baseView, "skillName"..index, 0, 85, 85, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    return itemContainer
end 

function OnNewAddedPassiveSkillButtonPressed(btn)
    SelectPos = tonumber(btn:getTag())
    SelectedPassiveSkill( SelectPos )
end 

function SelectedPassiveSkill(tag)
    XCLOG("SelectedPassiveSkill...."..tag)
    local tagStr = "skill"..tag
    local skillId = PetTable.data.passiveSkills[tagStr]
    for i=1, PetPassiveSkillMaxNum do
        if i == tag then
            PassivePageSkillTable[i].particle:setHide(false)
        else
            PassivePageSkillTable[i].particle:setHide(true)
        end
    end
    -- local freeTimes = GetDataFromDataCenterByKey("global_setting&&refreshPetSkillFreeCount&&value")
    -- local refreshCost = GetDataFromDataCenterByKey("global_setting&&refreshPetSkillCost&&value")
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    if dailyCount == nil then
        dailyCount = 0
    end

    if skillId~=nil and skillId~=0 then
        BDJNEmptyView:setHide(true)
        BDJNEquipView:setHide(false)
        XCLOG("skillId...."..tostring(skillId))
        local passiveTable = GetDataFromDataCenterByKey("skill_pet_passive&&"..skillId)
        local color = passiveTable.color
        local skillIcon = "png/item/petSkill/"..passiveTable.icon
        skillNameLabel2:setColor(SkillNameColor[color])
        skillNameLabel2:setText(passiveTable.name)
        passiveSkillBg2:setImage(SkillBg[color])
        SkillHeadIcon2:setImage(skillIcon)
        SkillInfo2:rtClear()
        SkillInfo2:rtAppendText(passiveTable.desc , "Default-20" , 20 , "ffffffff")
        SkillInfo3:rtClear()
        SkillInfo3:rtAppendText(GetMultiLang("ml_MythicalAnimalsWindow&&resetGetSkill"), "Default-20" , 20 , "ffffffff")
        if dailyCount >= SkillStaticData.FreeTimes then
            YuanBaoLabel3:setText(SkillStaticData.OnceCost)
        else
            YuanBaoLabel3:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
        end

    else
        BDJNEmptyView:setHide(false)
        BDJNEquipView:setHide(true)
        if dailyCount >= SkillStaticData.FreeTimes then
            YuanBaoLabel1:setText(SkillStaticData.OnceCost)
        else
            YuanBaoLabel1:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
        end
        passiveSkillBg1:setHide(false)
        SkillHeadIcon1:setHide(true)
        SkillInfo1:setHide(true)
        skillNameLabel1:setHide(true)
    end
    YuanBaoLabel4:setText(SkillStaticData.MultiCost)
end

------------------------------------------------------
--被动技能
function SetPetPassiveSkillToip( petTable )
    -- CheckBoxAtuoStop:setChecked( IsAutoStopReset )
    --所有被动技能槽
    for k,v in pairs(PetBDJNSkillTable) do
        v.SkillIcon:setHide(true)
        v.SkillFrame:setHide(true)
        v.SkillLock:setHide(false)
        v.SkillName:setText(k..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        v.SkillName:setHide(false)
        v.Partical:setHide(true)
        v.TipButton:setHide(true)
    end

    --可用的技能槽
    if petTable ~= nil then
       local starLevel = GetDataFromDataCenterByKey("card_base&&"..petTable.cardId.."&&starLevel") 
        for i=1,starLevel do
            if PetBDJNSkillTable[tostring(i)] ~= nil then
                PetBDJNSkillTable[tostring(i)].SkillName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&deblocked"))
                PetBDJNSkillTable[tostring(i)].SkillName:setHide(false)
                PetBDJNSkillTable[tostring(i)].SkillLock:setHide(true)
                PetBDJNSkillTable[tostring(i)].TipButton:setHide(false)

                PetBDJNSkillTable[tostring(i)].Partical:setHide(false)
                PetBDJNSkillTable[tostring(i)].Partical:setRenderScale(0.5)
                PetBDJNSkillTable[tostring(i)].Partical:deleteAllSubView()
                local partical1 = PetBDJNSkillTable[tostring(i)].Partical:addControl("ParticleView")
                partical1:setSize(85,85)
                partical1:setTag("pv"..i)
                partical1:setPosition(42, 42)
                partical1:setParticleAciton("SS-xunhuankuang-1")
                partical1:setParticleLoop(-1)
            end
        end
    end

    local passiveSkills = petTable.data.passiveSkills
    XCLOG("passiveSkills...."..json4lua_encode(passiveSkills))
    if passiveSkills.skill1 ~= nil and passiveSkills.skill1 ~= 0 then
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill1)
        XCLOG("passiveTab...."..json4lua_encode(passiveTab))
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetBDJNSkillTable["1"].SkillName:setText(name)
        PetBDJNSkillTable["1"].SkillIcon:setHide(false)
        PetBDJNSkillTable["1"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end

        PetBDJNSkillTable["1"].SkillFrame:setHide(false)
        PetBDJNSkillTable["1"].SkillFrame:setImage(srcFrame)
    end
    if passiveSkills.skill2 ~= nil and passiveSkills.skill2 ~= 0 then
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill2)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetBDJNSkillTable["2"].SkillName:setText(name)
        PetBDJNSkillTable["2"].SkillIcon:setHide(false)
        PetBDJNSkillTable["2"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetBDJNSkillTable["2"].SkillFrame:setHide(false)
        PetBDJNSkillTable["2"].SkillFrame:setImage(srcFrame)
    end
    if passiveSkills.skill3 ~= nil and passiveSkills.skill3 ~= 0 then
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill3)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetBDJNSkillTable["3"].SkillName:setText(name)
        PetBDJNSkillTable["3"].SkillIcon:setHide(false)
        PetBDJNSkillTable["3"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetBDJNSkillTable["3"].SkillFrame:setHide(false)
        PetBDJNSkillTable["3"].SkillFrame:setImage(srcFrame)
    end
    if passiveSkills.skill4 ~= nil and passiveSkills.skill4 ~= 0 then
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill4)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetBDJNSkillTable["4"].SkillName:setText(name)
        PetBDJNSkillTable["4"].SkillIcon:setHide(false)
        PetBDJNSkillTable["4"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetBDJNSkillTable["4"].SkillFrame:setHide(false)
        PetBDJNSkillTable["4"].SkillFrame:setImage(srcFrame)
    end
    if passiveSkills.skill5 ~= nil and passiveSkills.skill5 ~= 0 then
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill5)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetBDJNSkillTable["5"].SkillName:setText(name)
        PetBDJNSkillTable["5"].SkillIcon:setHide(false)
        PetBDJNSkillTable["5"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        -- if color == RED_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        -- elseif color == ORANGE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        -- elseif color == PURE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        -- elseif color == BLUE_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        -- elseif color == GREEN_TYPE then
        --     srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        -- end
        PetBDJNSkillTable["5"].SkillFrame:setHide(false)
        PetBDJNSkillTable["5"].SkillFrame:setImage(srcFrame)
    end

    --新增
    YuanBaoLabel4:setText(SkillStaticData.MultiCost)
    -- MainView_PagingView_BeiDongJiNengView_BDJNEquipView_BarginBg:setAngle(40)
    -- MainView_PagingView_BeiDongJiNengView_BDJNEquipView_BarginLabel:setAngle(43)
end

SelectPos = 1
function OnBDJNButtonPressed( self )
    local tag = self:getTag()
    SelectPos = tonumber(tag)
    SelectPassiveSkillMsg( tag )
end

function SelectPassiveSkillMsg( tag )
    XCLOG("tag...."..tag)
    local tagStr = "skill"..tag
    local petData = PetTable.data.passiveSkills[tagStr]

    for i=1,5 do
        if tostring(i) == tag then
            PetBDJNSkillTable[tostring(i)].Partical:setHide(false)
        else
            PetBDJNSkillTable[tostring(i)].Partical:setHide(true)
        end
    end
    local freeTimes = GetDataFromDataCenterByKey("global_setting&&refreshPetSkillFreeCount&&value")
    local refreshCost = GetDataFromDataCenterByKey("global_setting&&refreshPetSkillCost&&value")
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    if dailyCount == nil then
        dailyCount = 0
    end

    if petData~=nil and petData~=0 then
        BDJNEmptyView:setHide(true)
        BDJNEquipView:setHide(false)

        XCLOG("petData...."..petData)

        local passiveTable = GetDataFromDataCenterByKey("skill_pet_passive&&"..petData)
        local color = passiveTable.color
        local srcFrame = GetPassiveSkillFrameSrc(color)
        local skillBg = ""
        if color == RED_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png"
            fontColor = "FFFC5F40"
        elseif color == ORANGE_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png"
            fontColor = "FFDE6B26"
        elseif color == PURE_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png"
            fontColor = "FFCD58F9"
        elseif color == BLUE_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png"
            fontColor = "FF3C78FF"
        elseif color == GREEN_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png"
            fontColor = "FF58f37c"
        elseif color == SILVER_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_silver_bg.png"
            fontColor = "FF59636C"
        elseif color == GOLDEN_TYPE then
            -- srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
            skillBg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_golden_bg.png"
            fontColor = "FF74481C"
        end
        thisGroup:RetainImage(srcFrame)
        local skillIcon = "png/item/petSkill/"..passiveTable.icon
        skillNameLabel2:setColor(fontColor)
        skillNameLabel2:setText(passiveTable.name)
        passiveSkillBg2:setImage(skillBg)
        SkillHeadIcon2:setImage(skillIcon)
        SkillInfo2:rtClear()
        SkillInfo2:rtAppendText(passiveTable.desc , "Default-20" , 20 , "ffffffff")
        --[[
        if (PetTable.data.passiveSkills.learnPos ~= nil) and (tostring(PetTable.data.passiveSkills.learnPos) == tag) then
            
            local skillId = PetTable.data.passiveSkills.learnSkill
            XCLOG("learnSkill..."..skillId)

            local passiveTable = GetDataFromDataCenterByKey("skill_pet_passive&&"..skillId)
            local color = passiveTable.color
            local srcFrame = ""
            local bg = ""
            if color == RED_TYPE then
                srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
                bg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png"
                fontColor = "FFFC5F40"
            elseif color == ORANGE_TYPE then
                srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
                bg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png"
                fontColor = "FFDE6B26"
            elseif color == PURE_TYPE then
                srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
                bg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png"
                fontColor = "FFCD58F9"
            elseif color == BLUE_TYPE then
                srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
                bg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png"
                fontColor = "FF3C78FF"
            elseif color == GREEN_TYPE then
                srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
                bg = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png"
                fontColor = "FF58f37c"
            end

            passiveSkillBg3:setImage(bg)
            local skillIcon = "png/item/petSkill/"..passiveTable.icon
            SkillHeadIcon3:setImage(skillIcon)
            SkillInfo3:rtClear()
            SkillInfo3:rtAppendText(passiveTable.desc , "Default-20" , 20 , "ffffffff")
            skillNameLabel3:setColor(fontColor)
            skillNameLabel3:setText(passiveTable.name)

            if dailyCount >= freeTimes then
                YuanBaoIcon3:setHide(false)
                YuanBaoLabel3:setText(refreshCost)
            else
                YuanBaoLabel3:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
            end
            LearnPassviewSkillButton:setHide(false)
            
        else
            passiveSkillBg3:setImage("png/ui/windows/MythicalAnimalsWindow/passiveSkills_gray_bg.png")
            SkillHeadIcon3:setImage("")
            SkillInfo3:rtClear()
            SkillInfo3:rtAppendText(GetMultiLang("ml_MythicalAnimalsWindow&&resetGetSkill"), "Default-20" , 20 , "ffffffff")
            skillNameLabel3:setText("")

            if dailyCount >= freeTimes then
                YuanBaoIcon3:setHide(false)
                YuanBaoLabel3:setText(refreshCost)
            else
                YuanBaoLabel3:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
            end
            LearnPassviewSkillButton:setHide(true)
        end
        --]]

        SkillInfo3:rtClear()
        SkillInfo3:rtAppendText(GetMultiLang("ml_MythicalAnimalsWindow&&resetGetSkill"), "Default-20" , 20 , "ffffffff")


        if dailyCount >= freeTimes then
            YuanBaoLabel3:setText(SkillStaticData.OnceCost)
        else
            YuanBaoLabel3:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
        end

    else
        BDJNEmptyView:setHide(false)
        BDJNEquipView:setHide(true)
        if dailyCount >= freeTimes then
            YuanBaoLabel1:setText(refreshCost)
        else
            YuanBaoLabel1:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
        end
        passiveSkillBg1:setHide(false)
        SkillHeadIcon1:setHide(true)
        SkillInfo1:setHide(true)
        skillNameLabel1:setHide(true)
    end
end

function ShowEquipPassiveSkill()
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新数据中心
        local cardTable = GetDataFromDataCenterByKey("UserArchive&&user_card")
        if cardTable == nil then
            cardTable = {}
        end
        local petData = json4lua_decode(str)
        cardTable[PetDBID] = petData.card
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(cardTable))
        --播放动画
        Addeffect(UpgradeView, "SS-shengxingtexiao-1", 1, "tag", "OnUpgradeStarLevelActionEnd", nil, 150, 140, 1)
    else
        ShowErrorCodeMessage(ec)
    end
end


--重置一次  
--Alliance.newRefreshPetPassiveSkill接口参数含义：requestData[2] = {0,1,0,SelectPos}  参数1:是否选择十连 参数2:是否使用元宝  参数3：是否自动停止(十连抽到高品质技能自动停止) 参数4:学习技能的位置
function OnPassviewLearnButtonPressed( self )
    GetFreePassviewSkillButton2:setTouchEnable(0)
    IsPlaySkillEffect = true
    IsBuyMultiSkill = false
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    if dailyCount == nil then
        dailyCount = 0
    end
    if dailyCount < SkillStaticData.FreeTimes then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {0, 0, 0, SelectPos}  --参数含义详见 3215行
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
    else
        local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
        if userCoin >= SkillStaticData.OnceCost then
            local requestData = {}
            requestData[1] = "Alliance.newRefreshPetPassiveSkill"
            requestData[2] = {0,1,0,SelectPos} 
            local requestDataJsonStr = json4lua_encode( requestData )
            XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
            sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
        else
            GetFreePassviewSkillButton2:setTouchEnable(1)
            ShowMessage(ChatingView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OnGoToShop, nil )
            return
        end 
    end
end 

--重置十次
function OnPassviewResetMultiButtonPressed( self )
    GetFreePassviewSkillButton3:setTouchEnable(0)
    XCLOG(" 重置十次 ")     
    IsPlaySkillEffect = true
    IsBuyMultiSkill = true
    local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    if userCoin >= SkillStaticData.MultiCost then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {1, 1, 1, SelectPos}  --参数含义详见 3215行
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
    else
        GetFreePassviewSkillButton3:setTouchEnable(1)
        ShowMessage(MainView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OnGoToShop, nil )
        return
    end
end 

--上次购买
function OnLastBuyButtonPressed( self )
    PassviewSkillLastBuyButton:setTouchEnable(0)
    IsPlaySkillEffect = false
    local skillsData = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills")
    local newLearnSkillStr = json4lua_encode(skillsData.newLearnSkill)
    XCLOG(" lastBuy.. "..tostring(newLearnSkillStr))
    if skillsData.learnPos ~= nil and skillsData.newLearnSkill ~= nil and next(skillsData.newLearnSkill) ~= nil then 
        OpenPassiveSkillMultiWindow()
        PassviewSkillLastBuyButton:setTouchEnable(1)
    else
        --上次购买技能已经学习
        ShowFloatMessage( GetMultiLang("ml_MythicalAnimalsWindow&&canNotGoback"), 3 )
        PassviewSkillLastBuyButton:setTouchEnable(1)
    end 
end 

function OnGoToShop( self )
    ShowWindowByName("RechargeWindow", true)
end

function OnGetPassiveSkillCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    XCLOG(" PETPET..."..PetDBID)
    GetFreePassviewSkillButton2:setTouchEnable(1)
    GetFreePassviewSkillButton3:setTouchEnable(1)
    if ec == 0 then
        if IsBuyMultiSkill == false then 
        --重置一次更新免费次数
            local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
            local freeTimes = SkillStaticData.FreeTimes
            if dailyCount == nil then
                dailyCount = 0
            end

            if dailyCount < freeTimes then
                DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&refreshPetSkillCount",json4lua_encode(dailyCount+1))
            end
        end 

        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))

        OpenPassiveSkillMultiWindow()

        --播放动画，刷新页面显示
        -- Addeffect(learnSkillartical2, "SS-shuaxinjineng-1", 1, "tag", "OnReplaceSkillActionEnd", nil, 55, 55, 0.8)
    else
        ShowErrorCodeMessage(ec)
    end   
end
 

--学习
function OnLearnPassviewSkillButtonPressed( self )
    local requestData = {}
    requestData[1] = "Alliance.newLearnPetPassiveSkill"
    requestData[2] = {PetTable.data.passiveSkills.learnPos, PetTable.data.passiveSkills.newLearnSkill[1]}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnLearnPassiveSkillCallBack", 1)
end

function OnLearnPassiveSkillCallBack( evnet , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))
        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        --播放动画，刷新页面显示
        Addeffect(learnSkillartical3, "SS-shuaxinjineng-1", 1, "tag1", "OnReplaceSkillActionEnd", nil, 55, 55, 0.8)
    else
        ShowErrorCodeMessage(ec)
    end
end

--领悟
function OnGetAndLearnPassviewButtonPressed( self )
    XCLOG("tag-----"..self:getTag())
    LingWuSkillButton:setTouchEnable(0)
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    if dailyCount == nil then
        dailyCount = 0
    end
    if dailyCount < SkillStaticData.FreeTimes then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {0, 0, 0, SelectPos}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAndLearnPassviewCallBack", 1)
    else
        local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
        if userCoin >= SkillStaticData.OnceCost then
            local requestData = {}
            requestData[1] = "Alliance.newRefreshPetPassiveSkill"
            requestData[2] = {0, 1, 0, SelectPos}
            local requestDataJsonStr = json4lua_encode( requestData )
            XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
            sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAndLearnPassviewCallBack", 1)
        else
            LingWuSkillButton:setTouchEnable(1)
            ShowMessage(ChatingView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OnGoToShop, nil )
            return
        end 
    end
end

function OnGetAndLearnPassviewCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新免费次数
        local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
        local freeTimes = SkillStaticData.FreeTimes
        if dailyCount == nil then
            dailyCount = 0
        end
        if dailyCount < freeTimes then
            DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&refreshPetSkillCount",json4lua_encode(dailyCount+1))
        end 
        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        local requestData = {}
        requestData[1] = "Alliance.newLearnPetPassiveSkill"
        requestData[2] = {passiveSkill.passiveSkills.learnPos, passiveSkill.passiveSkills.newLearnSkill[1]}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnReplaceSkillActionEnd2", 1)
    else
        LingWuSkillButton:setTouchEnable(1)
        ShowErrorCodeMessage(ec)
    end
end

function OnReplaceSkillActionEnd()
    LingWuSkillButton:setTouchEnable(1)
    GetFreePassviewSkillButton2:setTouchEnable(1)
    GetUserPetData()
    ShowPetPassiveSkill()
end

function OnReplaceSkillActionEnd2( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))
        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        Addeffect(learnSkillartical1, "SS-shuaxinjineng-1", 1, "tag", "OnReplaceSkillActionEnd", nil, 55, 55, 0.8)
    else
        ShowErrorCodeMessage(ec)
    end
end

--是否有高品质技能
function IsHaveHighValueSkill()
    local highColor = GetGlobalSettingsValueByKey( "HighSkillColor" )
    local skillsData = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills")
    local newLearnSkillStr = json4lua_encode(skillsData.newLearnSkill)
    if skillsData.learnPos ~= nil and skillsData.newLearnSkill ~= nil and next(skillsData.newLearnSkill) ~= nil then 
        for i,v in ipairs(skillsData.newLearnSkill) do 
            local skillDetailData = GetSkillDetailDataById( v )
            if skillDetailData.color >= highColor then 
                return true
            end 
        end 
    end 
    return false
end 

function GetSkillDetailDataById( skillId )
    return GetDataFromDataCenterByKey("skill_pet_passive&&"..skillId)
end

function OpenWindow( windowName, showBlack, addToStack)
    if addToStack==nil then
        addToStack = true
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlack )
    bos:writeBool( addToStack )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end 

function OpenPassiveSkillMultiWindow()
    local bos       = ByteArrayOutputStream()
    bos:writeUTF8( PetDBID )
    bos:writeBool( IsPlaySkillEffect )
    bos:writeBool( IsBuyMultiSkill )
    local bis       = OutputStreamToInputStream( bos )
    sendEvent( EVENT_PASSIVE_SKILL_BUY_MULTI, bis, "PassiveSkillBuyMultiAwardWindow", true)
    OpenWindow( "PassiveSkillBuyMultiAwardWindow", false, true)
end

--静态数据
function GetSkillStaticData()
    SkillStaticData = {}
    local multiCost = GetGlobalSettingsValueByKey( "PassiveSkillLearnMultiNeedCoin" )
    local freeTimes = GetGlobalSettingsValueByKey( "refreshPetSkillFreeCount" )
    local onceCost = GetGlobalSettingsValueByKey( "refreshPetSkillCost" )
    SkillStaticData.MultiCost = multiCost
    SkillStaticData.FreeTimes = freeTimes
    SkillStaticData.OnceCost = onceCost

    local passiveSkillNum = GetGlobalSettingsValueByKey( "PetPassiveSkillMaxNum" )
    if passiveSkillNum ~= 0 then
        PetPassiveSkillMaxNum = GetGlobalSettingsValueByKey( "PetPassiveSkillMaxNum" )
    end
end
 

-- ************************************************************************************************************************************
-- FB Ads Service 
-- ************************************************************************************************************************************

function FBAdsCustomInit()
    FBAdsSetFBAdsServiceID(FBADsServiceID_PhuThe)
    FBAdsSetServiceEnable(FBADsServiceID_PhuThe, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_PhuThe, "png/ui/extras/facebookAdsButtons/Phu_the/btn_free.png", "png/ui/extras/facebookAdsButtons/Phu_the/disable.png")
    FBAdsSetAnimatingDriverControl(MainView)
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_PhuThe,
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_H0, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_H1, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_M0, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_M1, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_S0, 
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_PhuThe, MainView_PagingView_BeiDongJiNengView_BDJNEquipView_1)
    FBAdsSetServiceCallingFunction(FBADsServiceID_PhuThe, FBAds_OnPassviewResetMultiButtonPressed)
    if FBAdsIsEnabled(FBADsServiceID_PhuThe) then
        PassviewSkillLastBuyButton:setX(PassviewSkillLastBuyButton:getX() - 115)
        MainView_PagingView_BeiDongJiNengView_BDJNEquipView_PassviewSkillLastBuyLabel:setX(MainView_PagingView_BeiDongJiNengView_BDJNEquipView_PassviewSkillLastBuyLabel:getX() - 115)
        FBAdsSetServiceControlHide(FBADsServiceID_PhuThe, false)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_PhuThe, true)
    end
end

function FBAds_OnPassviewResetMultiButtonPressed( self )
    XCLOG("ok in FBAds_OnPassviewResetMultiButtonPressed...")
    GetFreePassviewSkillButton3:setTouchEnable(0)
    XCLOG(" 重置十次 ")     
    IsPlaySkillEffect = true
    IsBuyMultiSkill = true
    -- local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    -- if userCoin >= SkillStaticData.MultiCost then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {1, 1, 1, SelectPos, 1}  --参数含义详见 3215行
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "ok in FBAds_OnPassviewResetMultiButtonPressed requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "FBAds_OnGetPassiveSkillCallBack", 1)
    -- else
    --     GetFreePassviewSkillButton3:setTouchEnable(1)
    --     ShowMessage(MainView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OnGoToShop, nil )
    --     return
    -- end
end 

function FBAds_OnGetPassiveSkillCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("ok in FBAds_OnGetPassiveSkillCallBack str..."..str)
    XCLOG(" PETPET..."..PetDBID)
    GetFreePassviewSkillButton2:setTouchEnable(1)
    GetFreePassviewSkillButton3:setTouchEnable(1)
    if ec == 0 then
        if IsBuyMultiSkill == false then 
        --重置一次更新免费次数
            local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
            local freeTimes = SkillStaticData.FreeTimes
            if dailyCount == nil then
                dailyCount = 0
            end

            if dailyCount < freeTimes then
                DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&refreshPetSkillCount",json4lua_encode(dailyCount+1))
            end
        end 

        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))

        OpenPassiveSkillMultiWindow()

        --播放动画，刷新页面显示
        -- Addeffect(learnSkillartical2, "SS-shuaxinjineng-1", 1, "tag", "OnReplaceSkillActionEnd", nil, 55, 55, 0.8)
        
        FBAdsModifyStateData(FBADsServiceID_PhuThe)
        FBAdsEnableTimer()
    else
        ShowErrorCodeMessage(ec)
    end   
end

















