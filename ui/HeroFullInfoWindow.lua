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

CurChannel = ""


starImageUrls = {}
starImageUrls[1] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[2] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[3] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[4] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[5] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"

starImageUrls[6] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[7] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[8] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[9] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[10] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"

starImageUrls[11] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[12] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[13] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[14] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[15] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LastWindowName = nil

-- Added By Hujinnan
ComeFromSpecialUIGroupName = ""
ComeFromSpecialUIGroupCallBackEvent = 0

FightingNumImageFileNames = {}
FightingNumImageFileNames[0] = "png/ui/numbers/fightingNum/0.png"
FightingNumImageFileNames[1] = "png/ui/numbers/fightingNum/1.png"
FightingNumImageFileNames[2] = "png/ui/numbers/fightingNum/2.png"
FightingNumImageFileNames[3] = "png/ui/numbers/fightingNum/3.png"
FightingNumImageFileNames[4] = "png/ui/numbers/fightingNum/4.png"
FightingNumImageFileNames[5] = "png/ui/numbers/fightingNum/5.png"
FightingNumImageFileNames[6] = "png/ui/numbers/fightingNum/6.png"
FightingNumImageFileNames[7] = "png/ui/numbers/fightingNum/7.png"
FightingNumImageFileNames[8] = "png/ui/numbers/fightingNum/8.png"
FightingNumImageFileNames[9] = "png/ui/numbers/fightingNum/9.png"

CardElementTypeIconSrcs = {}
CardElementTypeIconSrcs[1] = "png/ui/icons/element_fire.png"
CardElementTypeIconSrcs[2] = "png/ui/icons/element_water.png"
CardElementTypeIconSrcs[3] = "png/ui/icons/element_thunder.png"
CardElementTypeIconSrcs[4] = "png/ui/icons/element_light.png"
CardElementTypeIconSrcs[5] = "png/ui/icons/element_dark.png"

CardElementTypeWordSrcs = {}
CardElementTypeWordSrcs[1] = "png/ui/words/word_huo.png"
CardElementTypeWordSrcs[2] = "png/ui/words/word_shui.png"
CardElementTypeWordSrcs[3] = "png/ui/words/word_lei.png"
CardElementTypeWordSrcs[4] = "png/ui/words/word_guang.png"
CardElementTypeWordSrcs[5] = "png/ui/words/word_an.png"

DescriptionBackgroundSrcs = {}
DescriptionBackgroundSrcs[CARD_QUALITY_TYPE_GREEN] = "png/ui/windows/HeroFullInfoWindow/description_background_green_small.png"
DescriptionBackgroundSrcs[CARD_QUALITY_TYPE_BLUE] = "png/ui/windows/HeroFullInfoWindow/description_background_blue_small.png"
DescriptionBackgroundSrcs[CARD_QUALITY_TYPE_PURPLE] = "png/ui/windows/HeroFullInfoWindow/description_background_purple_small.png"
DescriptionBackgroundSrcs[CARD_QUALITY_TYPE_ORANGE] = "png/ui/windows/HeroFullInfoWindow/description_background_orange_small.png"
DescriptionBackgroundSrcs[CARD_QUALITY_TYPE_RED] = "png/ui/windows/HeroFullInfoWindow/description_background_red_small.png"

EQUIP_TYPE = {}
EQUIP_TYPE[1] = "EquipmentHat"
EQUIP_TYPE[2] = "EquipmentWeapen"
EQUIP_TYPE[3] = "EquipmentArmor"
EQUIP_TYPE[4] = "EquipmentBelt"
EQUIP_TYPE[5] = "EquipmentMagicWeapen"

EFFECT_TYPE_MAGICS = {}
EFFECT_TYPE_MAGICS[1] = "UI-fulinglv"
EFFECT_TYPE_MAGICS[2] = "UI-fulinglan"
EFFECT_TYPE_MAGICS[3] = "UI-fulingzi"
EFFECT_TYPE_MAGICS[4] = "UI-fulingcheng"
EFFECT_TYPE_MAGICS[5] = "UI_lingfu"


EquipData = nil
EquipXmlData = nil
EquipBaseData = nil


EQUIP_BASE_URL = "png/item/equip/"

ColorIconUrl = {}
ColorIconUrl[1] = "png/ui/frames/green_arrow.png"
ColorIconUrl[2] = "png/ui/frames/blue_arrow.png"
ColorIconUrl[3] = "png/ui/frames/purple_arrow.png"
ColorIconUrl[4] = "png/ui/frames/orange_arrow.png"
ColorIconUrl[5] = "png/ui/frames/yellow_arrow.png"

JumpEquipFlag = nil
CurSelectEquipId = nil
ShowEquipBtnFlag = false
ShowInfoIDs = nil
DynamicImages = {}
TrumpId = nil
ToTrumpWindowFlag = false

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
	if IsFriendHero == false then
   		UpdateHeroData(HeroId)
   		UpdateHeroView()
 
		BuildCurrentTeamHeroIds()
	end
	InitHaveHeroData()
	InitEquipData()
	if (NeedRefreshFlag == true) then
		NeedRefreshFlag = false
		RefreshCurHero()
	end
	RoleView = nil
	StoneTimerEnableTimer(ActionMainTimer)
	sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	HideFightingDetail()
    GetLevelGuideData()
    RefreshButtonStauts()
    InitDynamicImages()
    CheckNeedAddEquip2()
    CheckShowWordImgs()
    MainWindow_MainPart:scrollToTop()
	CheckShowCleverAnimalView()
    OnDetailInfoButtonPressed( nil )
    if IsDoMagicTipViewShow()==false then
    	--无装备，不显示套装按钮
    	MainWindow_MainPart_MegicTipButtonView:setHide(true)
    else
    	if IsFriendHero==false then
    		MainWindow_MainPart_MegicTipButtonView:setHide(false)	
    	else
    		MainWindow_MainPart_MegicTipButtonView:setHide(true)
    	end
    end

end

function InitLabel( )
	MainWindow_MainPart_MagicTipDetailInfoView_OwnedMegicTip:setText(GetMultiLang("ml_HeroFullInfoWindow&&equiped_magic_tip"))
	MainWindow_MainPart_MagicTipDetailInfoView_DoMagicTipView_DoMagicTipLabel:setText(GetMultiLang("ml_HeroFullInfoWindow&&equip_magic"))
	MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView_QuanTaoLabel:setText(GetMultiLang("ml_HeroFullInfoWindow&&show_magic_suit"))
	MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip2Megic:setText(GetMultiLang("ml_HeroFullInfoWindow&&magic_suit_2"))
	MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip4Megic:setText(GetMultiLang("ml_HeroFullInfoWindow&&magic_suit_4"))
	MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip5Megic:setText(GetMultiLang("ml_HeroFullInfoWindow&&magic_suit_5"))
	MainWindow_MainPart_HeroInfoButtonView_DetailInfoLabel:setText(GetMultiLang("ml_HeroFullInfoWindow&&detailsMessage"))

	MegicTipLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&magic_title") )
	NoneFateInfoContenView:setText( GetMultiLang("ml_HeroFullInfoWindow&&no_fate_for_this_hero") )
end

function onHide()
	ParticleViewTable = {}
	HideEquipmentInfo()
	DeleteHeroRoleView( )
	HideTypeInfoView()		--隐藏英雄职业介绍面板 
	StoneTimerDisableTimer(ActionMainTimer)
    CurSelectEquipId = nil
    TrumpId = nil
    HoleIndex = nil

    if (LastSelectedBg ~= nil) then
        LastSelectedBg:setHide(true)
        LastSelectedBg = nil

        BottomEquipView:setHide(true)
        BottomSkillInfoView:setHide(false)
    end

    thisGroup:ReleaseAllDynamicImage()
    HaveEqumentTable = nil
    HeroTeamBycid = nil
end

function onLoad()
	ActionParserInitialization()
	GeneralInitialization()
	InitLabel()
end


function GeneralInitialization()
	CurChannel = getConfig("channel")
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
	
	thisGroup:RetainImage(starImageUrls[1])
    thisGroup:RetainImage(starImageUrls[6])
    thisGroup:RetainImage(starImageUrls[11])

    RetainStaticImages()
    TimerInitialization()
    WindowInitialization()
    InitSkillQualityName()
    InitHeroTypeText()
end

function ClearWindow()
	local starLength =  #HeroStars
	local emptyStarLength = #HeroEmptyStars
	for i=1, starLength do
		HeroStars[i]:setHide(true)
	end
	for i=1, emptyStarLength do
		HeroEmptyStars[i]:setHide(true)
	end
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

HeroInfo = nil
function onEvent(msgid, is)
   	if msgid == EVENT_SEND_HEROID then
   		ClearWindow()
        XCLOG("EVENT_SEND_HEROID" )
   		HeroId = is:readUTF8()
   		XCLOG( "To Show Hero Id is" .. HeroId )
   		IsFriendHero = false
   		
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        if(JumpEquipFlag == true) then
            return
        end
   		LastWindowName = is:readUTF8()
        XCLOG("LastWindowName ___ " .. LastWindowName)

        if (LastWindowName == "NewHeroIntroWindow") then
            --HideEquipsView()
        else
            --ShowEquipsView()
        end


    elseif msgid == EVENT_SHOW_EQUIP_BTN then
        XCLOG(" in EVENT_SHOW_EQUIP_BTN")
        ShowEquipBtnFlag = true
    elseif msgid == EVENT_NEED_SHOW_HERO_INFO then
        if is:available() then
            local showIDs = is:readUTF8()
            ShowInfoIDs = json4lua_decode(showIDs)
        end
    
    elseif msgid == EVENT_SET_FRIEND_HERO_INFO_ID then
        XCLOG("EVENT_SET_FRIEND_HERO_INFO_ID ")
    	HeroId = is:readUTF8()
   		XCLOG( "To Show Hero Id is" .. HeroId )
   		IsFriendHero = true
        ShowEquipBtnFlag = false
   		UpdateFriendHeroData(HeroId)
   		UpdateHeroView()
    elseif msgid == EVENT_SEND_EQUIP2_ID then
        TrumpId = is:readUTF8()
        ToTrumpWindowFlag = is:readBool()
        HoleIndex = is:readInt()
        
    elseif msgid == EVENT_GO_TO_IMPROVE_HERO then
    	local buttonName = is:readUTF8()
    	XCLOG("buttonName:"..buttonName)

    	local bos = ByteArrayOutputStream()
    	bos:writeUTF8( HeroId )
    	local bis = OutputStreamToInputStream( bos ) 
		sendEvent(EVENT_TRANS_DBID , bis ,"SkillUpgradeWindow")
		GoToImproveHero( buttonName )
		
	elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then -- Added by Hujinnan
    	ComeFromSpecialUIGroupName = is:readUTF8()
    	ComeFromSpecialUIGroupCallBackEvent = is:readInt()

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
    	--ShowMessage的点击确定事件
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()	

    elseif msgid == EVENT_NEED_REFRESH then
   		ClearWindow()
        XCLOG("EVENT_NEED_REFRESH" )
   		XCLOG( "To Show Hero Id is" .. HeroId )
   		IsFriendHero = false
   		UpdateHeroData(HeroId)
   		UpdateHeroView()
   		XCLOG( "Hero Info Update Success")
		BuildCurrentTeamHeroIds()
    end
end

--引入所有静态图片
function RetainStaticImages(  )
	thisGroup:RetainImage( "png/ui/windows/HeroFullInfoWindow/word_xiangxixinxi.png" )
	thisGroup:RetainImage( BackgroundByQualityTable[CARD_QUALITY_TYPE_GREEN] )
	thisGroup:RetainImage( BackgroundByQualityTable[CARD_QUALITY_TYPE_BLUE] )
	thisGroup:RetainImage( BackgroundByQualityTable[CARD_QUALITY_TYPE_PURPLE] )
	thisGroup:RetainImage( BackgroundByQualityTable[CARD_QUALITY_TYPE_ORANGE] )
	thisGroup:RetainImage( BackgroundByQualityTable[CARD_QUALITY_TYPE_RED] )
end

HeroNameTf = nil
HeroElementTypeIcon = nil
HeroElementTypeWord = nil
HeroStars = {}
HeroEmptyStars = {}

HeroType = nil
HeroLevelTf = nil
HeroHPInfoTf = nil
HeroAttackInfoTf = nil
HeroDefenseInfoTf = nil
HeroRecoveryInfoTf = nil

EquipmentHatButton = nil
EquipmentWeapenButton = nil
EquipmentArmorButton = nil
EquipmentBeltButton = nil
EquipmentMagicWeapenButton = nil

HeroFightingNums = {}
ShowDetailButton = nil
HideDetailButton = nil
DetailView = nil
HpInfoInDetailView = nil
HpGrowthInDetailView = nil
AttackInfoInDetailView = nil
AttackGrowthTf = nil
DefenseInfoInDetailView = nil
DefenseGrowthTf = nil
RecoveryInfoInDetailView = nil
RecoveryGrowthTf = nil
SpeedInfoInDetailView = nil
--SpeedGrowthTf = nil
CriticalRateInDetailView = nil
CriticalDamageInfoDetailView = nil

BottomSkilInfoView = nil
LeaderSkillDesTf = nil
SkillNameTf = nil
SkillNameTf2 = nil
SkillLevelTf = nil
SkillDesTf = nil
TrumpInfoDetail = nil
MagicInfoDetail = nil

function WindowInitialization()
	MainWindow_MainPart_BackButton:setDefaultClick(false)
	BackgroundImage = MainWindow_BG
	DescriptionBg = MainWindow_MainPart_DescriptionPart_DescriptionBg
	HeroNameTf = MainWindow_LeftPart_HeroNameLabel
	HeroElementTypeIcon = MainWindow_LeftPart_ElementTypeIcon
	HeroLevelTf = MainWindow_LeftPart_HeroLevelTf
	HeroQualityInfoTf = MainWindow_MainPart_QualityInfo
	HeroStarsContainer = MainWindow_LeftPart_HeroStarsContainer
	HeroStars = {}
--	HeroStars[1] = MainWindow_MainPart_DescriptionPart_HeroStar1
--	HeroStars[2] = MainWindow_MainPart_DescriptionPart_HeroStar2
--	HeroStars[3] = MainWindow_MainPart_DescriptionPart_HeroStar3
--	HeroStars[4] = MainWindow_MainPart_DescriptionPart_HeroStar4
--	HeroStars[5] = MainWindow_MainPart_DescriptionPart_HeroStar5
	
	HeroStars[1] = MainWindow_LeftPart_HeroStarsContainer_HeroStar1
	HeroStars[2] = MainWindow_LeftPart_HeroStarsContainer_HeroStar2
	HeroStars[3] = MainWindow_LeftPart_HeroStarsContainer_HeroStar3
	HeroStars[4] = MainWindow_LeftPart_HeroStarsContainer_HeroStar4
	HeroStars[5] = MainWindow_LeftPart_HeroStarsContainer_HeroStar5
	HeroStarFeiSheng = MainWindow_LeftPart_HeroStarsContainer_HeroStarFeiSheng
	HeroEmptyStars = {}
--	HeroEmptyStars[1] = MainWindow_MainPart_DescriptionPart_HeroEmptyStar1
--	HeroEmptyStars[2] = MainWindow_MainPart_DescriptionPart_HeroEmptyStar2
--	HeroEmptyStars[3] = MainWindow_MainPart_DescriptionPart_HeroEmptyStar3
--	HeroEmptyStars[4] = MainWindow_MainPart_DescriptionPart_HeroEmptyStar4
--	HeroEmptyStars[5] = MainWindow_MainPart_DescriptionPart_HeroEmptyStar5
	
	HeroEmptyStars[1] = MainWindow_LeftPart_HeroStarsContainer_HeroEmptyStar1
	HeroEmptyStars[2] = MainWindow_LeftPart_HeroStarsContainer_HeroEmptyStar2
	HeroEmptyStars[3] = MainWindow_LeftPart_HeroStarsContainer_HeroEmptyStar3
	HeroEmptyStars[4] = MainWindow_LeftPart_HeroStarsContainer_HeroEmptyStar4
	HeroEmptyStars[5] = MainWindow_LeftPart_HeroStarsContainer_HeroEmptyStar5
	
	HeroTypeIcon = MainWindow_MainPart_DescriptionPart_TypeIcon
	HeroTypeWord = MainWindow_MainPart_DescriptionPart_TypeWord
	HeroTypeInfoView = MainWindow_MainPart_TypeInfoView
	
	HeroHPInfoTf = MainWindow_MainPart_HeroPropertiesView_HPInfo
	HeroAttackInfoTf = MainWindow_MainPart_HeroPropertiesView_AttackInfo
	HeroDefenseInfoTf = MainWindow_MainPart_HeroPropertiesView_DefenseInfo
	HeroRecoveryInfoTf = MainWindow_MainPart_HeroPropertiesView_RecoveryInfo
	HeroSpeedInfoTf = MainWindow_MainPart_HeroPropertiesView_SpeedInfo
	HeroHatredInfoTf = MainWindow_MainPart_HeroPropertiesView_HatredInfo
	
	EquipmentContainers = {}
	EquipmentContainers[1] = MainWindow_EquipmentHat
	EquipmentContainers[2] = MainWindow_EquipmentWeapen
	EquipmentContainers[3] = MainWindow_EquipmentArmor
	EquipmentContainers[4] = MainWindow_EquipmentBelt
	EquipmentContainers[5] = MainWindow_EquipmentMagicWeapen
	
	MainWindow_MainPart_FightingInfoDetail_HeroInfoTitle:setImage( "png/ui/windows/HeroFullInfoWindow/word_xiangxixinxi.png")
	-- MainWindow_MainPart_FightingInfoDetail_HeroInfoTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&info_detail_title") )
	FightingNumContainer = MainWindow_MainPart_FightingAbilityInfo_FightingNumContainer
	ShowDetailButton = MainWindow_MainPart_FightingAbilityInfo_ClickToShow
	HideDetailButton = MainWindow_MainPart_FightingAbilityInfo_ClickToHide
	DetailView = MainWindow_FightingInfoDetail
	HpInfoInDetailView = MainWindow_MainPart_FightingInfoDetail_HP
	HpGrowthInDetailView = MainWindow_MainPart_FightingInfoDetail_HPGrowth
	AttackInfoInDetailView = MainWindow_MainPart_FightingInfoDetail_Attack
	AttackGrowthTf = MainWindow_MainPart_FightingInfoDetail_AttackGrowth
	DefenseInfoInDetailView = MainWindow_MainPart_FightingInfoDetail_Defense
	DefenseGrowthTf = MainWindow_MainPart_FightingInfoDetail_DefenseGrowth
	RecoveryInfoInDetailView = MainWindow_MainPart_FightingInfoDetail_Recovery
	RecoveryGrowthTf = MainWindow_MainPart_FightingInfoDetail_RecoveryGrowth
	SpeedInfoInDetailView = MainWindow_MainPart_FightingInfoDetail_Speed
	CriticalDamageInfoDetailView = MainWindow_MainPart_FightingInfoDetail_CriticalDamage
	HitPointInfoDetailView = MainWindow_MainPart_FightingInfoDetail_HitPoint
	SideStepInfoDetailView = MainWindow_MainPart_FightingInfoDetail_SideStep
	CriticalRateInDetailView = MainWindow_MainPart_FightingInfoDetail_CriticalRate
	AGCriticalInfoDetailView = MainWindow_MainPart_FightingInfoDetail_AGCritical
	AbsDMGInfoDetailView = MainWindow_MainPart_FightingInfoDetail_AbsDMG
	DMGReduceInfoDetailView = MainWindow_MainPart_FightingInfoDetail_DMGReduce
	DMGAdditionInfoDetailView = MainWindow_MainPart_FightingInfoDetail_DMGAddition
	
	-- BottomSkillInfoView = MainWindow_BottomInfoBar
	-- LeaderSkillDesTf = MainWindow_BottomInfoBar_LeaderSkillDescription
	SkillNameTf  = MainWindow_MainPart_HeroPropertiesView_SkillNameTf
	SkillNameTf2  = MainWindow_MainPart_HeroPropertiesView_SkillNameTf2
--	SkillLevelTf = MainWindow_BottomInfoBar_SkillLevel
	SkillDesTf = MainWindow_MainPart_HeroPropertiesView_SkillDescription
    -- ImproveSkillButton = MainWindow_BottomInfoBar_ImproveSkillButton
    
 --    BottomEquipView = MainWindow_BottomEquipPanel
 --    ItemNameLabel = MainWindow_BottomEquipPanel_ItemName
	-- QiangHuaLevelLabel = MainWindow_BottomEquipPanel_QiangHuaLevel
 --    ItemUsage = MainWindow_BottomEquipPanel_ItemUsage
 --    MagicAttrib = MainWindow_BottomEquipPanel_MagicAttrib
 --    GemUsage = MainWindow_BottomEquipPanel_GemUsage
 --    ColorArrowView = MainWindow_BottomEquipPanel_ColorArrowView
	-- ItemImage = MainWindow_BottomEquipPanel_ItemImage
	-- AvailableLevelLabel = MainWindow_BottomEquipPanel_AvailableLevel
	-- CountLabel = MainWindow_BottomEquipPanel_Count
	-- PriceLabel = MainWindow_BottomEquipPanel_Price
	-- ItemInfoLabel = MainWindow_BottomEquipPanel_ItemInfo
    
 --    StrengthenBtn = MainWindow_BottomEquipPanel_StrengthenBtn
 --    MagicBtn = MainWindow_BottomEquipPanel_MagicBtn
 --    ChangeEquip2Btn = MainWindow_BottomEquipPanel_ChangeEquip2Btn
 --    UpEquip2Btn = MainWindow_BottomEquipPanel_UpEquip2Btn
    TrumpInfoDetail = MainWindow_MainPart_FightingInfoDetail_TrumpInfoDetail
    MagicInfoDetail = MainWindow_MainPart_FightingInfoDetail_MagicInfoDetail
    FightingDetailListView = MainWindow_MainPart_FightingInfoDetail_ListView

 	ImproveHeroButton = MainWindow_LeftPart_ImproveHeroButton

    
    SelectedBgImageViews[1] = MainWindow_MainPart_EquipmentHatView_SelectedBg
    SelectedBgImageViews[2] = MainWindow_MainPart_EquipmentWeapenView_SelectedBg
    SelectedBgImageViews[3] = MainWindow_MainPart_EquipmentArmorView_SelectedBg
    SelectedBgImageViews[4] = MainWindow_MainPart_EquipmentBeltView_SelectedBg
    SelectedBgImageViews[5] = MainWindow_MainPart_EquipmentMagicWeapenView_SelectedBg

    EquipsView = {}
    EquipsView[1] = MainWindow_MainPart_EquipmentHatView
    EquipsView[2] = MainWindow_MainPart_EquipmentWeapenView
    EquipsView[3] = MainWindow_MainPart_EquipmentArmorView
    EquipsView[4] = MainWindow_MainPart_EquipmentBeltView
    EquipsView[5] = MainWindow_MainPart_EquipmentMagicWeapenView



    EquipContainers = {}
    EquipContainers[1] = MainWindow_MainPart_EquipmentHatView_EquipContainer
    EquipContainers[2] = MainWindow_MainPart_EquipmentWeapenView_EquipContainer
    EquipContainers[3] = MainWindow_MainPart_EquipmentArmorView_EquipContainer
    EquipContainers[4] = MainWindow_MainPart_EquipmentBeltView_EquipContainer
    EquipContainers[5] = MainWindow_MainPart_EquipmentMagicWeapenView_EquipContainer

    Equip2Containers = {}
    Equip2Containers[1] = MainWindow_MainPart_Trump1View_Equip2Container
    Equip2Containers[2] = MainWindow_MainPart_Trump2View_Equip2Container
    Equip2Containers[3] = MainWindow_MainPart_Trump3View_Equip2Container

    Equip2LockViews = {}
    Equip2LockViews[1] = MainWindow_MainPart_Trump1View_LockView
    Equip2LockViews[2] = MainWindow_MainPart_Trump2View_LockView
    Equip2LockViews[3] = MainWindow_MainPart_Trump3View_LockView

    Equip2Icons = {}
    Equip2Icons[1] = MainWindow_MainPart_Trump1View_Equip2Container_Equip2Icon
    Equip2Icons[2] = MainWindow_MainPart_Trump2View_Equip2Container_Equip2Icon
    Equip2Icons[3] = MainWindow_MainPart_Trump3View_Equip2Container_Equip2Icon

    Equip2SelectBg = {}
    Equip2SelectBg[1] = MainWindow_MainPart_Trump1View_SelectedBg
    Equip2SelectBg[2] = MainWindow_MainPart_Trump2View_SelectedBg
    Equip2SelectBg[3] = MainWindow_MainPart_Trump3View_SelectedBg

    Equip2LevelLabels = {}
    Equip2LevelLabels[1] = MainWindow_MainPart_Trump1View_Equip2Container_LevelLabel
    Equip2LevelLabels[2] = MainWindow_MainPart_Trump2View_Equip2Container_LevelLabel
    Equip2LevelLabels[3] = MainWindow_MainPart_Trump3View_Equip2Container_LevelLabel

    AnimalImage = MainWindow_MainPart_CleverAnimalView_AnimalContainer_Icon
    -- SkillLeaderConditionElements = {}
    -- SkillLeaderConditionElements[1] = MainWindow_BottomInfoBar_Element1
    -- SkillLeaderConditionElements[2] = MainWindow_BottomInfoBar_Element2
    -- SkillLeaderConditionElements[3] = MainWindow_BottomInfoBar_Element3
    -- SkillLeaderConditionElements[4] = MainWindow_BottomInfoBar_Element4
    -- SkillLeaderConditionElements[5] = MainWindow_BottomInfoBar_Element5

    DarkChains = {}
    DarkChains[1] = MainWindow_MainPart_Trump1View_Equip2Container_DarkChain
    DarkChains[2] = MainWindow_MainPart_Trump2View_Equip2Container_DarkChain
    DarkChains[3] = MainWindow_MainPart_Trump3View_Equip2Container_DarkChain

    GreenChains = {}
    GreenChains[1] = MainWindow_MainPart_Trump1View_Equip2Container_GreenChain
    GreenChains[2] = MainWindow_MainPart_Trump2View_Equip2Container_GreenChain
    GreenChains[3] = MainWindow_MainPart_Trump3View_Equip2Container_GreenChain

    WeerWordImgs = {}
    WeerWordImgs[1] = MainWindow_MainPart_Trump1View_WordImg
    WeerWordImgs[2] = MainWindow_MainPart_Trump2View_WordImg
    WeerWordImgs[3] = MainWindow_MainPart_Trump3View_WordImg


    WeerWordImgs[1]:setEnable(true)
    WeerWordImgs[2]:setEnable(true)
    WeerWordImgs[3]:setEnable(true)

    MegicTipLabel = MainWindow_MainPart_MegicTipButtonView_MegicTipLabel

    -- OldBottomItemInfoX = GemUsage:getX()
    -- OldItemUsageX = ItemUsage:getX()
    
--    MaxWidth = MainWindow_MainPart_ChatacterImageContainer_CharacterImg:getWidth()
--	MaxHeight = MainWindow_MainPart_ChatacterImageContainer_CharacterImg:getHeight()

	-- MainWindow_BottomEquipPanel_AvailableLevelTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&usage_level") )
	-- MainWindow_BottomEquipPanel_CountTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&type") )
	-- MainWindow_BottomEquipPanel_PriceTitle:setText( GetMultiLang("ml_HeroFullInfoWindow&&sell_title") )

	FateInfoContainer = MainWindow_MainPart_FateInfoView	--配缘容器
	NoneFateInfoView = MainWindow_MainPart_NoneFateInfoView	--无配缘时的显示
	NoneFateInfoContenView = MainWindow_MainPart_NoneFateInfoView_Content

	HeroAwakeView = MainWindow_MainPart_HeroAwake
	HeroAwakeStar = MainWindow_MainPart_HeroAwake_Star
	HeroAwakeSchedule = MainWindow_MainPart_HeroAwake_Schedule
	HeroAwakeInfo = MainWindow_MainPart_HeroAwake_AwakeInfo

	UpdateTypeInfoView()	--更新类型描述界面

	BuildImageIconInfo()
end


CurEquipTipId = nil
function ChangeBottomEquipPanel(id)

	BottomEquipView:setHide(false)
    CurEquip2Flag = false
    CurSelectEquipId = id

    CurEquipTipId = id
    local data = EquipData[id]
    local itemBase = EquipBaseData[id]
    local xmlData = EquipXmlData[id]
    local sellPrice = GetEquipmentSellPrice(id, xmlData.id)

	ItemNameLabel:setText(GetSoulEquipName(itemBase.name, data.magic))
	AvailableLevelLabel:setText(xmlData.requireLevel)
	CountLabel:setText(GetEquipPartName(xmlData.part))
	ItemImage:setImage(EQUIP_BASE_URL .. itemBase.icon)
    PriceLabel:setText(sellPrice)
    ItemInfoLabel:rtClear()
	ItemInfoLabel:rtAppendText(itemBase.desc2, "Default-20", 20, "FFFFFFFF")
    QiangHuaLevelLabel:setText( GetMultiLang2("ml_HeroFullInfoWindow&&qianghua_title",1,data.level) )

    ColorArrowView:deleteAllSubView()
    AddImageView( ColorArrowView, "icon", 0, 0, 132, 42, false, false, false, ColorIconUrl[itemBase.color])

    local effectValue = xmlData.effectValue + data.level * xmlData.strengthValue
    local tempText = SetEquipValue(nil, xmlData.effectType, effectValue, true)
    ItemUsage:setText(tempText)

    local magicAttribText = ""
    if (data.magic ~= nil and data.magic ~= 0) then
        XCLOG("data.magic : " .. tostring(data.magic))
        local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. data.magic)
        local magicData = json4lua_decode(json)

        local curPartSoulEffect = magicData["magicEffect"..xmlData.part]
        curPartSoulEffect = curPartSoulEffect[1]
        XCLOG("curPartEffect : " .. json4lua_encode(curPartEffect))

        magicAttribText = " (+" .. GetAttribPercentValue(curPartSoulEffect[1], curPartSoulEffect[2]) .. ")"

        MagicAttrib:setText(magicAttribText)
        local textW = ItemUsage:checkLabelStrWidth(tempText)
        MagicAttrib:setX(OldItemUsageX + textW)

        MagicAttrib:setHide(false)
    else
        MagicAttrib:setHide(true)
    end

    local TextW = ItemUsage:checkLabelStrWidth(tempText .. magicAttribText)
    AddGemUsageText(TextW, data.gems)

    if (xmlData.part ~= 5 and ShowEquipBtnFlag == true) then
        StrengthenBtn:setHide(false)
    else
        StrengthenBtn:setHide(true)
    end

    UpEquip2Btn:setHide(true)
    ChangeEquip2Btn:setHide(true)

	BottomSkillInfoView:setHide(true)

end

CurEquip2Flag = false
function ChangeBottomEquipPanel2(archiveId)


    BottomEquipView:setHide(false)
    CurEquip2Flag = true
    CurSelectEquipId = archiveId

    local data = UserEquipment2Data[tostring(archiveId)]
    local itemBase = GetDataCenterInfoTool("item_base", data.itemId)
    local equip2EffectData = GetDataCenterInfoTool("item_equipment2", data.itemId .. "&&baseEffectID")


    ItemNameLabel:setText(itemBase.name)
    AvailableLevelLabel:setText(1)
    CountLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&treasure_title") )
    ItemImage:setImage(GetItemImageByID(itemBase.id))
    PriceLabel:setText(itemBase.sellPrice)
    ItemInfoLabel:rtClear()
    ItemInfoLabel:rtAppendText(itemBase.desc2, "Default-20", 20, "FFFFFFFF")
    local level = 0
    if (data.level ~= nil) then
        level = data.level
    end
    QiangHuaLevelLabel:setText("Lv." .. level)

    ColorArrowView:deleteAllSubView()
    AddImageView( ColorArrowView, "icon", 0, 0, 132, 42, false, false, false, ColorIconUrl[itemBase.color])


    local attribStr = ""
    local tmpText = ""
    local tmpValue = 0

    for i=1, 3 do

        if (equip2EffectData[i] ~= nil) then

            local level = 0
            if (data.level ~= nil) then
                level = data.level
            end
            tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * level
            tmpText = GetAttribAllInfo(equip2EffectData[i][1], tmpValue)
            attribStr = attribStr .. tmpText .. " "
        end

    end


    ItemUsage:setText(attribStr)

    GemUsage:setHide(true)
    MagicAttrib:setHide(true)

    UpEquip2Btn:setHide(false)
    ChangeEquip2Btn:setHide(false)
    
    BottomSkillInfoView:setHide(true)
end


function GetHeroInfoById( id )
-- 	local cardInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card&&" .. id);
--     XCLOG("GetHeroInfoById: " .. id)
-- 	local cardInfo = json4lua_decode( cardInfoStr );
--     XCLOG("cardInfoStr: " .. cardInfoStr)
-- 	local cardPropertyInfoStr = DataCenterGetCardUIAttrib( id );
-- 	if cardPropertyInfoStr~=nil then
-- 		XCLOG( "cardPropertyInfoStr : " .. cardPropertyInfoStr)
-- 		local cardPropertyInfo = json4lua_decode( cardPropertyInfoStr )
-- 		cardInfo.hp = roundNumber(cardPropertyInfo.HEALTH_POINT);
-- 		cardInfo.attack = roundNumber(cardPropertyInfo.ATK_POINT);
-- 		cardInfo.defense = roundNumber(cardPropertyInfo.DEF_POINT);
-- 		cardInfo.recovery = roundNumber(cardPropertyInfo.RECU_POINT);
-- 		cardInfo.speed = math.floor(cardPropertyInfo.SPEED);
-- 		cardInfo.criticalRate = cardPropertyInfo.CRITICAL_RATE;
-- 		cardInfo.criticalDamage = cardPropertyInfo.CRITICAL_DMG_ADD;
-- 		cardInfo.fightingNum = cardPropertyInfo.BATTLE_RATING;
-- 		cardInfo.level = cardPropertyInfo.LEVEL;
--         cardInfo.advLevel = cardPropertyInfo.ADV_LV
--         cardInfo.hitPoint = cardPropertyInfo.HIT_POINT
--         cardInfo.sideStep = cardPropertyInfo.SIDESTEP
--         cardInfo.agCritical = cardPropertyInfo.AG_CRITICAL
--         cardInfo.absDMG = cardPropertyInfo.ABS_DMG
--         cardInfo.dmgReduce = cardPropertyInfo.DMG_REDUCE

-- --		cardInfo.level = GetCardLevelByCardExp( cardInfo.xp )
-- 	end
	
-- 	local cardPropertyBattleInfoStr = DataCenterGetCardBattleAttrib( id, "" )
-- 	if cardPropertyBattleInfoStr~=nil then
-- 		local cardPropertyBattleInfo = json4lua_decode( cardPropertyBattleInfoStr )
-- 		cardInfo.hatred = cardPropertyBattleInfo.HATRED_POINT-10000
-- 	end
-- 	-- cardInfo.typeIconSrc = CardTypeIconSrcs[ cardInfo.profession ]
-- 	-- cardInfo.typeWordSrc = CardTypeWordSrcs[ cardInfo.profession ]
	
-- 	if IsHeroInTeam()==true then
-- 		--获取小伙伴里的助威加成
-- 		CalculateExtraTeamCheerUpAttrib()
-- 		local t = ExtraTeamGetCheerUpAttrib()
-- 		XCLOG( "ExtraTeamGetCheerUpAttrib json : " .. json4lua_encode(t) )
-- 		cardInfo.hp = roundNumber(cardInfo.hp + t.HealthPoint)
-- 		cardInfo.attack = roundNumber( cardInfo.attack + t.AtkPoint )
-- 		cardInfo.defense = roundNumber( cardInfo.defense + t.DefPoint )
-- 		cardInfo.recovery = roundNumber( cardInfo.recovery + t.RecuPoint )
-- 		cardInfo.fightingNum = cardInfo.fightingNum + GetExtraCheerUpAttribFightingNum(t)
-- 	end

-- 	--获取帮派技能的额外属性
-- 	InitAllianceSkillData()
-- 	local skillExtraInfo = GetExtraAllianceSkillAttrib( id, cardPropertyInfo )
-- 	XCLOG( "skillExtraInfo" .. json4lua_encode( skillExtraInfo ) )
-- 	cardInfo.hp = cardInfo.hp + roundNumber(skillExtraInfo.HEALTH_POINT);
-- 	cardInfo.attack = cardInfo.attack + roundNumber(skillExtraInfo.ATK_POINT);
-- 	cardInfo.defense = cardInfo.defense + roundNumber(skillExtraInfo.DEF_POINT);
-- 	cardInfo.recovery = cardInfo.recovery + roundNumber(skillExtraInfo.RECU_POINT);
-- 	cardInfo.speed = cardInfo.speed + roundNumber(skillExtraInfo.SPEED);
-- 	cardInfo.criticalRate = cardInfo.criticalRate + skillExtraInfo.CRITICAL_RATE;
-- 	cardInfo.criticalDamage = cardInfo.criticalDamage + skillExtraInfo.CRITICAL_DMG_ADD;
--     cardInfo.hitPoint = cardInfo.hitPoint + skillExtraInfo.HIT_POINT
--     cardInfo.sideStep = cardInfo.sideStep + skillExtraInfo.SIDESTEP
--     cardInfo.agCritical = cardInfo.agCritical + skillExtraInfo.AG_CRITICAL
--     cardInfo.absDMG = cardInfo.absDMG + skillExtraInfo.ABS_DMG
--     cardInfo.dmgReduce = cardInfo.dmgReduce + skillExtraInfo.DMG_REDUCE



--     local userFormation = GetDataFromDataCenterByKey("UserArchive&&user_formation")
--     local currentTeam = userFormation.data[userFormation.currId + 1]
--     XCLOG("currentTeam...."..json4lua_encode(currentTeam))
--     XCLOG("id...."..id)
--     local userFormationIndex = nil
--     for k,v in pairs(currentTeam) do
--     	if v == tonumber(id) then
--     		userFormationIndex = k
--     		XCLOG("userFormationIndex.."..userFormationIndex)
--     	end
--     end
--     if userFormationIndex == nil then
-- 		cardInfo.fightingNum =  roundNumber( cardInfo.fightingNum + GetExtraSkillAttribFightingNum( skillExtraInfo ) )
-- 		XCLOG( "Get FightingNum from client fightingNum: " .. tostring(cardInfo.fightingNum) )
--     else
--     	local userFormationIndexInEngine = userFormationIndex-1			--通过引擎直接取数据时，角标要从0开始
-- 		cardInfo.fightingNum = GetDataFromDataCenterByKey("UserArchive&&player_info&&heroPoints&&"..(userFormationIndexInEngine) )
-- 		XCLOG( "Get FightingNum from server userFormationIndexInEngine : " .. tostring(userFormationIndexInEngine) )
-- 		XCLOG( "Get FightingNum from server fightingNum: " .. tostring(cardInfo.fightingNum) )
--     end	
-- 	return cardInfo;
	local cardInfo = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. id);
    local cardPropertyInfo = GetDataFromDataCenterByKey("UserArchive&&user_attr&&"..id)
    if cardPropertyInfo == nil then
        XCLOG("GetHeroInfoById cardPropertyInfo is nil ")
        cardPropertyInfo = json4lua_decode(DataCenterGetCardBattleAttrib( id ))
    end
    XCLOG("GetHeroInfoById 1 cardInfo .... " .. json4lua_encode(cardInfo))
    XCLOG("GetHeroInfoById cardPropertyInfo .... " .. json4lua_encode(cardPropertyInfo))
    if cardPropertyInfo ~= nil then
        local v = 0
        v = tonumber(cardPropertyInfo.HEALTH_POINT);        if v ~= nil then cardInfo.hp = math.floor(v) end
        v = tonumber(cardPropertyInfo.ATK_POINT);           if v ~= nil then cardInfo.attack = math.floor(v) end
        v = tonumber(cardPropertyInfo.DEF_POINT);           if v ~= nil then cardInfo.defense = math.floor(v) end
        v = tonumber(cardPropertyInfo.RECU_POINT);          if v ~= nil then cardInfo.recovery = math.floor(v) end
        v = tonumber(cardPropertyInfo.SPEED);               if v ~= nil then cardInfo.speed = math.floor(v) end 
        v = tonumber(cardPropertyInfo.CRITICAL_RATE);       if v ~= nil then cardInfo.criticalRate = v end
        v = tonumber(cardPropertyInfo.CRITICAL_DMG_ADD);    if v ~= nil then cardInfo.criticalDamage = v end
        v = tonumber(cardPropertyInfo.BATTLE_RATING);       if v ~= nil then cardInfo.fightingNum = math.floor(v) end
        v = tonumber(cardPropertyInfo.LEVEL);               if v ~= nil then cardInfo.level = math.floor(v) end
        v = tonumber(cardPropertyInfo.ADV_LV);              if v ~= nil then cardInfo.advLevel = math.floor(v) end
        v = tonumber(cardPropertyInfo.HATRED_POINT);        if v ~= nil then cardInfo.hatred = math.floor(v) end
        v = tonumber(cardPropertyInfo.HIT_POINT);           if v ~= nil then cardInfo.hitPoint = v end
        v = tonumber(cardPropertyInfo.SIDESTEP);            if v ~= nil then cardInfo.sideStep = v end
        v = tonumber(cardPropertyInfo.AG_CRITICAL);         if v ~= nil then cardInfo.agCritical = v end
        v = tonumber(cardPropertyInfo.ABS_DMG);             if v ~= nil then cardInfo.absDMG = math.floor(v) end
		v = tonumber(cardPropertyInfo.DMG_REDUCE);          if v ~= nil then cardInfo.dmgReduce = v end
		v = tonumber(cardPropertyInfo.DAMAGE_ADDITION);		if v ~= nil then cardInfo.dmgAddition = v end
    end
    XCLOG("GetHeroInfoById 2 cardInfo .... " .. json4lua_encode(cardInfo))
	return cardInfo;
end

--获得助威增加的战力
function GetExtraCheerUpAttribFightingNum( t )
	XCLOG( "ExtraTeamGetCheerUpAttrib json : " .. json4lua_encode(t) )

	local extraFightingNum = t.HealthPoint*0.2 + t.AtkPoint*1 + t.DefPoint*1 + t.RecuPoint*0.2

	return extraFightingNum
end

function GetHeroInfoByIdFromTmpDataBase( id )
	local cardInfoStr = DataCenterGetObjectStringFromTmpDataBase( "user_card&&" .. id);
    XCLOG("GetHeroInfoByIdFromTmpDataBase: " .. id)
	local cardInfo = json4lua_decode( cardInfoStr );
    XCLOG("cardInfoStr: " .. cardInfoStr)
	local cardPropertyInfoStr = DataCenterGetObjectStringFromTmpDataBase( "attr&&" .. id);
    XCLOG("GetHeroInfoByIdFromTmpDataBase cardPropertyInfoStr ... " .. cardPropertyInfoStr)
    if cardPropertyInfoStr == nil then
        cardPropertyInfoStr = DataCenterGetBattleAttribFromTmpDataBase( id );
    end
    local cardPropertyInfo = json4lua_decode(cardPropertyInfoStr)
	if cardPropertyInfo~=nil then
		local v = 0
        v = tonumber(cardPropertyInfo.HEALTH_POINT);        if v ~= nil then cardInfo.hp = math.floor(v) end
        v = tonumber(cardPropertyInfo.ATK_POINT);           if v ~= nil then cardInfo.attack = math.floor(v) end
        v = tonumber(cardPropertyInfo.DEF_POINT);           if v ~= nil then cardInfo.defense = math.floor(v) end
        v = tonumber(cardPropertyInfo.RECU_POINT);          if v ~= nil then cardInfo.recovery = math.floor(v) end
        v = tonumber(cardPropertyInfo.SPEED);               if v ~= nil then cardInfo.speed = math.floor(v) end 
        v = tonumber(cardPropertyInfo.CRITICAL_RATE);       if v ~= nil then cardInfo.criticalRate = v end
        v = tonumber(cardPropertyInfo.CRITICAL_DMG_ADD);    if v ~= nil then cardInfo.criticalDamage = v end
        v = tonumber(cardPropertyInfo.BATTLE_RATING);       if v ~= nil then cardInfo.fightingNum = math.floor(v) end
        v = tonumber(cardPropertyInfo.LEVEL);               if v ~= nil then cardInfo.level = math.floor(v) end
        v = tonumber(cardPropertyInfo.ADV_LV);              if v ~= nil then cardInfo.advLevel = math.floor(v) end
        v = tonumber(cardPropertyInfo.HATRED_POINT);        if v ~= nil then cardInfo.hatred = math.floor(v) end
        v = tonumber(cardPropertyInfo.HIT_POINT);           if v ~= nil then cardInfo.hitPoint = v end
        v = tonumber(cardPropertyInfo.SIDESTEP);            if v ~= nil then cardInfo.sideStep = v end
        v = tonumber(cardPropertyInfo.AG_CRITICAL);         if v ~= nil then cardInfo.agCritical = v end
        v = tonumber(cardPropertyInfo.ABS_DMG);             if v ~= nil then cardInfo.absDMG = math.floor(v) end
		v = tonumber(cardPropertyInfo.DMG_REDUCE);          if v ~= nil then cardInfo.dmgReduce = v end
		v = tonumber(cardPropertyInfo.DAMAGE_ADDITION);		if v ~= nil then cardInfo.dmgAddition = v end
	end
    XCLOG("cardInfoStr 2 : " .. json4lua_encode(cardInfo))
	return cardInfo;
end

function GetHeroXMLInfoByCardId( cardId )
	local cardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardId);
	XCLOG("cardXMLInfoStr : " .. cardXMLInfoStr)
	if cardXMLInfoStr==nil or cardXMLInfoStr=="" then
		return nil;
	end
	local cardXMLInfo = json4lua_decode( cardXMLInfoStr );
	
    local playerLevelInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
    local playerLevel = json4lua_decode(playerLevelInfoJson)
    local currentMaxLevel = 0
    local cardLimitLevelJson = DataCenterGetUserArchiveObjectString("user_level&&" .. playerLevel .. "&&cardLevelLimit")
    if cardLimitLevelJson ~= nil then
        currentMaxLevel = json4lua_decode(cardLimitLevelJson)
    else
        currentMaxLevel = 80
    end
	cardXMLInfo.levelMax = currentMaxLevel
	
	local cardNum = cardXMLInfo.cardNum;
	if cardNum<10 then
		cardNum = "00" .. cardNum
	elseif cardNum<100 then
		cardNum = "0" .. cardNum
	end
	cardXMLInfo.cardNum = cardNum

	cardXMLInfo.typeIconSrc = CardTypeIconSrcs[ cardXMLInfo.HeroType ]
	cardXMLInfo.typeWordSrc = CardTypeWordSrcs[ cardXMLInfo.HeroType ]

	return cardXMLInfo;
end
HeroIsInTeam = false
function UpdateHeroData( id )
	XCLOG("ok in UpdateHeroData id:" .. tostring(id))
	HeroInfo = nil
	HeroXMLInfo = nil
    HeroInfo = GetHeroInfoById( id )
--	HeroInfo = CurrentHeroInfo
	HeroXMLInfo = GetHeroXMLInfoByCardId( HeroInfo.cardId)
	if SelfHeroIDToTeamPosition(HeroId) == 0 then
		HeroIsInTeam = false
	else
		HeroIsInTeam = true
	end
	UpdateEquipmentData()
    UpdateEquipment2Data()
	UpdateCleverAnimalData()
	UpdateHeroAwakeView()
end

function UpdateFriendHeroData( id )
	XCLOG("ok in UpdateFriendHeroData id:" .. tostring(id))
	HeroInfo = nil
	HeroXMLInfo = nil
	HeroInfo = GetHeroInfoByIdFromTmpDataBase( id )
	HeroXMLInfo = GetHeroXMLInfoByCardId( HeroInfo.cardId)
	UpdateFriendEquipmentData()
    UpdateFriendEquipment2Data()
    UpdateFriendCleverAnimalData()
    UpdateHeroAwakeView()
end

function UpdateEquipment2Data()

    if (HeroInfo.equipment2 == nil) then
        HeroInfo.equipment2 = {[1]=0, [2]=0, [3]=0}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroInfo.id, json4lua_encode(HeroInfo))
    end

    UserEquipment2Data = GetDataCenterInfoTool("UserArchive&&user_equipment2")

    if (UserEquipment2Data == nil) then
        UserEquipment2Data = {}
    end

end

function UpdateFriendEquipment2Data()

    if (HeroInfo.equipment2 == nil) then
        HeroInfo.equipment2 = {[1]=0, [2]=0, [3]=0}
    end


    local json = DataCenterGetObjectStringFromTmpDataBase("user_equipment2")
    XCLOG("装备："..json)
    if (json ~= nil) then

        UserEquipment2Data = json4lua_decode(json)
    end
    if (UserEquipment2Data == nil) then
        UserEquipment2Data = {}
    end
end

function UpdateHeroAwakeView()
	local json          = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level         = json4lua_decode(json)

	if CardAwakeEnable() == true and HeroXMLInfo.starLevel > GetGlobalSettingsValueByKey("CardAwakenRequireCardStarLevel") and level >= GetGlobalSettingsValueByKey("CardAwakenShowLevel") then
		HeroAwakeView:setHide(false)
		local awakeLevel = 1
		local awakeCount = 0
		if HeroInfo.awake == nil or HeroInfo.awake.awake == nil then
			HeroInfo.awake = {["awake"] = {}}
		end
		for k,v in pairs(HeroInfo.awake.awake) do
			awakeLevel = tonumber(k)
			awakeCount = v
		end
		if awakeLevel > 9 then
			awakeLevel = 9
			awakeCount = GetDataCenterInfoTool("card_awaken_star&&"..awakeLevel.."&&xpMax")
		end

		local xpMax = GetDataCenterInfoTool("card_awaken_star&&"..awakeLevel.."&&xpMax")
		local starImage = ""
		if xpMax == awakeCount then
			starImage = "png/ui/windows/HeroAwakenWindow/"..awakeLevel..".png"
		else
			starImage = "png/ui/windows/HeroAwakenWindow/mask"..(math.floor((awakeLevel+2)/3))..".png"
		end
		thisGroup:RetainDynamicImage(starImage)
		HeroAwakeStar:setImage(starImage)

		HeroAwakeSchedule:setSize(176*(awakeCount/xpMax),20)
		HeroAwakeInfo:setText(awakeCount.."/"..xpMax)
	else
		HeroAwakeView:setHide(true)
	end
end

--刷新装备数据 
function UpdateEquipmentData()
    EquipData = nil
    EquipXmlData = nil
    EquipBaseData = nil

    EquipData = {}
    EquipXmlData = {}
    EquipBaseData = {}

    local jsonStr = nil
    local equipmentsId = HeroInfo.equipment
    XCLOG( "HeroInfosId :" .. json4lua_encode( HeroInfosId ))

    local data = nil
    local xmlData = nil

    if (equipmentsId ~= nil) then
        local loopLen = #equipmentsId
        XCLOG( "EquipData length : " .. loopLen )
        for i=1, loopLen do
            equipId = equipmentsId[i]
            jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment&&" .. equipmentsId[i])
            data = json4lua_decode (jsonStr)
            EquipData[data.id] = data

            jsonStr = DataCenterGetUserArchiveObjectString("item_equipment&&" .. data.itemId)
            EquipXmlData[data.id] = json4lua_decode (jsonStr)

            jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. data.itemId)
            EquipBaseData[data.id] = json4lua_decode (jsonStr)
        end
    end
end

function UpdateFriendEquipmentData()
    EquipData = nil
    EquipXmlData = nil
    EquipBaseData = nil

    EquipData = {}
    EquipXmlData = {}
    EquipBaseData = {}

    local jsonStr = nil
    local equipmentsId = HeroInfo.equipment

    local data = nil
    local xmlData = nil

    jsonStr = DataCenterGetObjectStringFromTmpDataBase("user_equipment")
    XCLOG("UpdateFriendEquipmentData  jsonStr : " .. tostring(jsonStr))

    if (equipmentsId ~= nil) then
        local loopLen = #equipmentsId
        for i=1, loopLen do
            equipId = equipmentsId[i]
            jsonStr = DataCenterGetObjectStringFromTmpDataBase("user_equipment&&" .. equipmentsId[i])
            data = json4lua_decode (jsonStr)
            EquipData[data.id] = data

            jsonStr = DataCenterGetUserArchiveObjectString("item_equipment&&" .. data.itemId)
            EquipXmlData[data.id] = json4lua_decode (jsonStr)

            jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. data.itemId)
            EquipBaseData[data.id] = json4lua_decode (jsonStr)
        end
    end
end


function UpdateEquipmentView()
	CleanEquips()
    local equipmentsId = HeroInfo.equipment
    XCLOG("UpdateEquipmentView  equipmentsId : " .. json4lua_encode(equipmentsId))

    ParticleViewTable = {}
    local equipPartData = {}
	for key, value in pairs( EquipData ) do
		XCLOG( "Enter UpdateEquipmentView")
		AddOneEquip(EquipData[key], EquipXmlData[key], EquipBaseData[key])
        equipPartData[EquipXmlData[key].part] = true
	end

    for i=1, 5 do

        -- if (equipPartData[i] == nil) then
            AddButtonView(EquipContainers[i], tostring(i), 5, 5, 74, 74, "OnToEquipmentWindow", "", 10, "ffffffff", false, "", nil, nil, 0)
        -- end
    end

end


function UpdateEquipment2View()

    CleanEquip2()

    local len = GetEquip2HoleNum()
    local equip3 = HeroInfo.equipment2
    XCLOG("equip3:"..json4lua_encode(equip3))
    local equip2 = {}
    --UserEquipment2Data = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
    for k,v in pairs(equip3) do
    	XCLOG("V......"..v)
    	if v ~= 0 then
			XCLOG("UserEquipment2Data[tostring(v)]"..json4lua_encode(UserEquipment2Data[tostring(v)])) 
    		equip2[UserEquipment2Data[tostring(v)].pos] = v 
    	end
    end

    XCLOG("UpdateEquipment2View   equip2 : " .. json4lua_encode(equip2))
    for i=1, len do
        AddOneEquip2(equip2[i], i)
    end
end

function CleanEquip2()

    for i=1, 3 do

        Equip2LockViews[i]:setHide(false)
        Equip2Containers[i]:setHide(true)
    end
end

function GetEquip2HoleNum()

    local starLevel = HeroXMLInfo.starLevel
    if (starLevel >= 3) then
        return 3
    elseif (starLevel == 2) then
        return 2
    elseif (starLevel == 1) then
        return 1
    else
        return 0
    end
end



function UpdateHeroView( id )
    SetHeroImage( HeroXMLInfo.resID )
	--标题部分
    XCLOG("HeroInfo : " .. json4lua_encode(HeroInfo))
    XCLOG("HeroInfo.advLevel : " .. tostring(HeroInfo.advLevel))
    local nameInfo = HeroXMLInfo.name
    if HeroInfo.advLevel > 0 then
        nameInfo = nameInfo .. "+" .. HeroInfo.advLevel
    end
    local cardQualityBGUrl, cardQualityFrameUrl, cardQualityType = GetCardFrameByQuality( HeroXMLInfo.talent )
    DescriptionBg:setImage( DescriptionBackgroundSrcs[cardQualityType] )
    BackgroundImage:setImage( BackgroundByQualityTable[cardQualityType] )
	HeroNameTf:setText ( nameInfo )
	thisGroup:RetainImage( CardElementTypeIconSrcs[HeroXMLInfo.elementAttr] )
	HeroElementTypeIcon:setImage( CardElementTypeIconSrcs[HeroXMLInfo.elementAttr])
	local CurrStarNum = HeroXMLInfo.starLevel
	local MaxStarNum = HeroXMLInfo.maxStarLevel
	if CurrStarNum < 6 then
		for i=1,CurrStarNum do
			HeroStars[i]:setHide(false)
		end
		if MaxStarNum > 5  then
			MaxStarNum = 5
		end
		for i=MaxStarNum, (CurrStarNum+1),-1 do
			HeroEmptyStars[i]:setHide( false )
		end
		HeroStarFeiSheng:setHide(true)
	else
		for i=1,5 do
			HeroStars[i]:setHide(true)
			HeroEmptyStars[i]:setHide(true)
		end
		local ImageUrl = "png/ui/windows/HomeWindow/character_star_"..HeroXMLInfo.starLevel..".png"
		XCLOG("OK SHOW IMAGE URL ".. ImageUrl)
		thisGroup:RetainDynamicImage(ImageUrl)
		HeroStarFeiSheng:setHide(false)
		HeroStarFeiSheng:setImage(ImageUrl)
	end
	
	-- HeroStarsContainer:setPosition( (MainWindow_MainPart_DescriptionPart:getWidth() - totalStarWidth)/2 ,HeroStarsContainer:getY() )
	--左侧的英雄属性部分
	thisGroup:RetainImage( HeroXMLInfo.typeIconSrc )
	HeroTypeIcon:setImage( HeroXMLInfo.typeIconSrc )
	thisGroup:RetainImage( HeroXMLInfo.typeWordSrc )
	HeroTypeWord:setImage( HeroXMLInfo.typeWordSrc )
	-- HeroLevelTf:setText( HeroInfo.level .. "/" .. HeroXMLInfo.levelMax )

	HeroLevelTf:setText( "Lv " .. HeroInfo.level )
	HeroQualityInfoTf:setText( HeroXMLInfo.talent )
	HeroHPInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&hp") .. HeroInfo.hp )
	HeroAttackInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&attack") .. HeroInfo.attack )
	HeroDefenseInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&defense") .. HeroInfo.defense )
	HeroRecoveryInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&recovery") .. HeroInfo.recovery )
	HeroSpeedInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&speed") .. HeroInfo.speed )
	HeroHatredInfoTf:setText( GetMultiLang("ml_HeroFullInfoWindow&&hatred") ..  (HeroInfo.hatred))

	
--	XCLOG( "Hp word " .. GetMultiLang("ml_HeroFullInfoWindow&&hp"))
--	XCLOG( GetMultiLang("ml_HeroFullInfoWindow&&hp"))
	--详细属性及属性成长
	HpInfoInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&hp") .. " " .. HeroInfo.hp )
	HpGrowthInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&growth") .. " " .. GetPreciseDecimal(HeroXMLInfo.hpGrow, 2))
	AttackInfoInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&attack") .. " " .. HeroInfo.attack)
	AttackGrowthTf:setText( GetMultiLang( "ml_HeroFullInfoWindow&&growth") .. " " .. GetPreciseDecimal(HeroXMLInfo.attackGrow, 2))
	DefenseInfoInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&defense") .. " " .. HeroInfo.defense )
	DefenseGrowthTf:setText( GetMultiLang( "ml_HeroFullInfoWindow&&growth") .. " " .. GetPreciseDecimal(HeroXMLInfo.defenseGrow, 2))
	RecoveryInfoInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&recovery") .. " " .. HeroInfo.recovery )
	RecoveryGrowthTf:setText( GetMultiLang( "ml_HeroFullInfoWindow&&growth") .. " " .. GetPreciseDecimal(HeroXMLInfo.resumeGrow, 2))
	SpeedInfoInDetailView:setText ( GetMultiLang( "ml_HeroFullInfoWindow&&speed") .. " " .. HeroInfo.speed )
--	SpeedGrowthTf:setText( GetMultiLang( "ml_HeroFullInfoWindow&&growth") .. " " .. HeroXMLInfo.speedGrow )
	CriticalRateInDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&critical_rate") .. " " .. GetPreciseDecimal(HeroInfo.criticalRate * 100, 2)  .. "%" )
	CriticalDamageInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&critical_damage") .. " " .. GetPreciseDecimal(HeroInfo.criticalDamage * 100, 2) .. "%" )

	HitPointInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&hit_point") .. " " .. GetPreciseDecimal(HeroInfo.hitPoint * 100, 2) .. "%" )
	SideStepInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&side_step") .. " " .. GetPreciseDecimal(HeroInfo.sideStep * 100, 2) .. "%" )
	AGCriticalInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&ag_critical") .. " " .. GetPreciseDecimal(HeroInfo.agCritical * 100, 2)  .. "%" )
	AbsDMGInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&abs_dmg") .. " " .. GetPreciseDecimal(HeroInfo.absDMG, 2))
	DMGReduceInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&dmg_reduce") .. " " .. GetPreciseDecimal(HeroInfo.dmgReduce*100, 2)  .. "%" )

	if HeroInfo.dmgAddition ~= nil then
		DMGAdditionInfoDetailView:setText( GetMultiLang( "ml_HeroFullInfoWindow&&dmg_addition") .. " " .. GetPreciseDecimal(HeroInfo.dmgAddition*100, 2)  .. "%" )
	else
		DMGAdditionInfoDetailView:setHide(true)
	end

    --专属宝物部分
    -- AddTrumpInfo()

    --附灵属性
    -- AddMagicInfo()

    XCLOG("AddMagicInfo ")
    -- FightingDetailListView:setSize(FightingDetailListView:getWidth(), FightingDetailListView:getHeight())

    if HeroInfo.fightingNum == nil then
    	HeroInfo.fightingNum = 0
    end
	UpdateFightingNum( HeroInfo.fightingNum );
	XCLOG( "UpdatFightingNum Success")
    UpdateSkillInfo( HeroInfo.bigSkillId )
    XCLOG( "UpdateSkillInfo Success")
    -- UpdateLeaderSkillInfo( HeroXMLInfo.leaderSkillId )
	XCLOG("type(HeroInfo)2 ____  " .. type(HeroInfo))
	UpdateEquipmentView()
    UpdateEquipment2View()
    if IsFriendHero == false then
	    UpdateCleverAnimalView()
	end
    
    BuildFateView()

    MainWindow_MainPart:setSize( MainWindow_MainPart:getWidth(), MainWindow_MainPart:getHeight() )
end

function UpdateSkillInfo ( skillId )
	XCLOG( "ok in UpdateSkillInfo skillId : " .. tostring(skillId))
	local skillInfoStr = DataCenterGetUserArchiveObjectString( "skill_base&&" .. skillId);
    if skillInfoStr ~= nil then
        local skillInfo = json4lua_decode( skillInfoStr )
        local levelTitle = GetMultiLang( "ml_GeneralLang&&level")

        if IsYNPlatformChannel() then
        	SkillNameTf:setHide(true)
        	SkillNameTf2:setHide(false)
        	SkillNameTf2:rtClear()
        	SkillNameTf2:rtAppendText( skillInfo.name , "Default-18" , 18 , "ffffffff", "")

        else
        	SkillNameTf2:setHide(true)
        	SkillNameTf:setHide(false)
			SkillNameTf:setText( skillInfo.name )
        end

        SkillDesTf:rtClear()
        XCLOG( "skill description : " .. levelTitle .. " " .. skillInfo.level .. " : ".. skillInfo.desc )
        SkillDesTf:rtAppendText( skillInfo.desc, "Default-18", 18, "ffffffff" )
        
        if skillInfo.skill_quality>0 then
        	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[skillInfo.skill_quality])
		   	MainWindow_MainPart_HeroPropertiesView_SkillQualityIcon:setHide( false )
		   	XCLOG( "Skill_Quality_Icon_Srcs : " .. Skill_Quality_Icon_Srcs[skillInfo.skill_quality] )
	    	MainWindow_MainPart_HeroPropertiesView_SkillQualityIcon:setImage( Skill_Quality_Icon_Srcs[skillInfo.skill_quality] )
	    else
	    	MainWindow_MainPart_HeroPropertiesView_SkillQualityIcon:setHide( true )
        end
	else
		XCLOG( "ok in UpdateSkillInfo skillInfoStr is nil")
    	SkillNameTf2:setHide(true)
    	SkillNameTf:setHide(false)
        SkillNameTf:setText( GetMultiLang("ml_GeneralLang&&none_hint") )
        SkillDesTf:setText( GetMultiLang("ml_GeneralLang&&none_hint") )
        
        MainWindow_MainPart_HeroPropertiesView_SkillQualityIcon:setHide( true )
    end
end

function UpdateLeaderSkillInfo ( leaderSkillId )
	--先将所有元素图片隐藏
	for i=1,5 do
		SkillLeaderConditionElements[i]:setHide( true )
	end
	
    if leaderSkillId ~= nil then
    	local leaderSkillInfoStr = DataCenterGetUserArchiveObjectString( "skill_leader&&" .. leaderSkillId);
    	if leaderSkillInfoStr~=nil then
    		XCLOG( "leaderSkillInfoStr is "  .. leaderSkillInfoStr)
	    	local leaderSkillInfo = json4lua_decode( leaderSkillInfoStr )
	        local condition = leaderSkillInfo.condition
	        local memberCondition = condition[2]
	        local memberLength = #memberCondition
	        
	        --更新领队技能品质icon
	        if leaderSkillInfo.skill_quality>0 then
	        	thisGroup:RetainImage(Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality])
		        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( false )
		        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setImage( Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality] )
	        else
	        	MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
	        end
	        
	        
	        local startX = 153
	        local startY = 24
	        local currX = startX
	        local gapX = 26
	        
	        if memberCondition[1]==0 then
	        --仅要求一定数量的武侠上阵
	        	LeaderSkillDesTf:setPosition( startX, startY+2 )
	        	LeaderSkillDesTf:setText( GetMultiLang2("ml_HeroFullInfoWindow&&leader_skill_condition", 3, tostring(memberLength), " ", leaderSkillInfo.desc ) )
	        else
	        --要求指定数量的指定属性的武侠上阵
	        	for i=1, memberLength do
		        	tmpMemberType = memberCondition[i]
		        	XCLOG( "tmpMemberType " .. tmpMemberType)
		        	SkillLeaderConditionElements[i]:setPosition( currX, startY )
		        	SkillLeaderConditionElements[i]:setImage( CardElementTypeWordSrcs[ tmpMemberType ])
		        	SkillLeaderConditionElements[i]:setHide( false )
		        	currX = currX + gapX
		        end
		        LeaderSkillDesTf:setPosition( startX+gapX*memberLength, startY+2 )
	        	LeaderSkillDesTf:setText( GetMultiLang2("ml_HeroFullInfoWindow&&leader_skill_desc",2, " ", leaderSkillInfo.desc ) )
	        end
	    else
	    	LeaderSkillDesTf:setText( GetMultiLang("ml_GeneralLang&&none_hint") )
        	LeaderSkillDesTf:setPosition( 153 , 20)
        	MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
    	end
    else
        LeaderSkillDesTf:setText( GetMultiLang("ml_GeneralLang&&none_hint") )
        LeaderSkillDesTf:setPosition( 153 , 20)
        MainWindow_BottomInfoBar_LeaderSkillQualityIcon:setHide( true )
    end
end

function SetHeroImage( HeroName )
	XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. "1.png"
 	XCLOG( "CurrentHeroName 1 is : " .. ImageSrc)
	thisGroup:RetainDynamicImage(ImageSrc)
	XCLOG( "CurrentHeroName 2 is : " .. RoleResIDFilter(HeroName))
	
	local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
	XCLOG( "CurrentHeroName 3 is : " .. tostring(RoleResIDFilter(HeroName)))
	XCLOG( "CurrentHeroName 4 is : " .. tostring(json4lua_encode(ImageInfoStr)))
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        MainWindow_MainPart_CharacterImg:setSize( ImageInfo.width, ImageInfo.height )
        MainWindow_MainPart_CharacterImg:setPosition( ImageInfo.x_offset, ImageInfo.y_offset-230 )
        MainWindow_MainPart_CharacterImg:setImage(ImageSrc)
    end

	-- local containerWidth = MainWindow_MainPart_ChatacterImageContainer:getWidth()
	-- local containerHeight = MainWindow_MainPart_ChatacterImageContainer:getHeight()
 --    local ImageSrc = "png/role/" .. HeroName .. "/portrait/" .. "1.png"
	-- thisGroup:RetainDynamicImage(ImageSrc)
	-- local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. HeroName );
--    if ImageInfoStr ~= nil then
--        local ImageInfo = json4lua_decode( ImageInfoStr )
--        local scaleX = MaxWidth / ImageInfo.width 
--        local scaleY = MaxHeight / ImageInfo.height 
--        local scale = math.min( scaleX, scaleY )
--        local currWidth = int(ImageInfo.width*scale)
--        local currHeight = int(ImageInfo.height*scale)
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setSize( currWidth, currHeight )
----        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setPosition( int( (containerWidth-currWidth)/2), int( (containerHeight-currHeight)/2 ) )
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setPosition( int( (containerWidth-currWidth)/2), int( (containerHeight-currHeight)/2 ) )
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setImage(ImageSrc)
--    end
    
--    if ImageInfoStr ~= nil then
--        local ImageInfo = json4lua_decode( ImageInfoStr )
----        local scaleX = MaxWidth / ImageInfo.width 
----        local scaleY = MaxHeight / ImageInfo.height 
----        local scale = math.min( scaleX, scaleY )
----        local currWidth = int(ImageInfo.width*scale)
----        local currHeight = int(ImageInfo.height*scale)
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setSize( ImageInfo.width, ImageInfo.height )
----        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setPosition( int( (containerWidth-currWidth)/2), int( (containerHeight-currHeight)/2 ) )
----        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setPosition( int( (containerWidth-currWidth)/2), int( (containerHeight-currHeight)/2 ) )
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setPosition( ImageInfo.x_offset, ImageInfo.y_offset )
--        MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setImage(ImageSrc)
--    end
-- 	if ImageInfoStr ~= nil then
--         local ImageInfo = json4lua_decode( ImageInfoStr )
--         local subContainerWidth = MainWindow_MainPart_ChatacterImageContainer_SubContainer:getWidth()
--         local scale = subContainerWidth/640
-- --        local currWidth = int(ImageInfo.width*scale)
-- --        local currHeight = int(ImageInfo.height*scale)
		
-- --		MainWindow_MainPart_ChatacterImageContainer:setSize( 640, 620 )
--         MainWindow_MainPart_ChatacterImageContainer_SubContainer_CharacterImg:setSize( ImageInfo.width*scale, ImageInfo.height*scale )
--         MainWindow_MainPart_ChatacterImageContainer_SubContainer_CharacterImg:setPosition( (ImageInfo.x_offset)*scale, (ImageInfo.y_offset-170)*scale )
--         MainWindow_MainPart_ChatacterImageContainer_SubContainer_CharacterImg:setImage(ImageSrc)
-- --        MainWindow_MainPart_ChatacterImageContainer:setRenderScale( 0.7 )
--     end
end

--更新战斗力数值--
function UpdateFightingNum( Value )
	XCLOG( "CurrentFightingNum is : " .. Value)
	if Value > 999999 then
		Value = 999999
	end
	-- FightingNumTf:setText( tostring(Value) )
	
	-- do return end
	
	local numImageWidth = 31
	local numImageHeight = 40
	local numGap = -13
	local MaxNumLength = 6
	local Nums = {}
	
	local NumEffectived = false	--判断是否已经是有效数字
	local DividedValue = 0
	local Pow = 0
	
	local PowValue = 0
	--创建有效数字数组--
	while Value>0 do
		PowValue = Value % 10
		Value = int(Value / 10)
		table.insert( Nums,PowValue )
	end
	--为数字赋值--
	local NumLength = #Nums
	--重新设置容器宽度--
	FightingNumContainer:deleteAllSubView()
	FightingNumContainer:setSize( NumLength*numImageWidth + (NumLength-1)*numGap,FightingNumContainer:getHeight() )
	for i=1,NumLength do
		AddImageView( FightingNumContainer, tostring(i) , (numImageWidth+numGap)*(i-1), 0, numImageWidth, numImageHeight, false, false, false, FightingNumImageFileNames[ table.remove( Nums ) ]  )
		-- HeroFightingNums[i]:setImage( FightingNumImageFileNames[ table.remove( Nums ) ] )
		-- HeroFightingNums[i]:setHide( false )
	end
	
	-- local ContainerLength = #HeroFightingNums
	-- for i=NumLength+1,ContainerLength do
	-- 	HeroFightingNums[i]:setHide( true )
	-- end
	
	
	-- FightingNumContainer:setSize( NumLength*NumImageWidth + (NumLength-1)*NumGap,FightingNumContainer:getHeight() )

	--居中显示
    local CenterX = (MainWindow_MainPart_FightingAbilityInfo:getWidth() - FightingNumContainer:getWidth())/2
	FightingNumContainer:setPosition( CenterX, FightingNumContainer:getY() )
end

function GetCardLevelBaseByLevel( level )
    local cardLevelJson = DataCenterGetUserArchiveObjectString("card_level&&" .. level)
    local cardLevelBase = json4lua_decode(cardLevelJson)
    return cardLevelBase
end

function BuildImageIconInfo()
	do return end
	AllHeroNames = {}
	local json = DataCenterGetUserArchiveObjectString( "card_base" )
	local info = json4lua_decode( json )
	for key,value in pairs( info ) do
		table.insert( AllHeroNames, value.resID )
	end
	HeroNameLength = #AllHeroNames
	HeroNameIndex = 1
end

function OnGoBackButtonPressed( self )
--	if HeroNameIndex<=HeroNameLength then
--		SetHeroImage( AllHeroNames[HeroNameIndex] )
--		HeroNameIndex = HeroNameIndex + 1
--	end
--	do return end
	XCLOG( "Enter OnGoBackButtonPressed")
	if GuideStep ~= GUIDE_FINAL_STEP then
		GetGuideStep()
	end

	if GuideStep == GUIDE_EDIT_TEAM then
		XCLOG( "OnGoBackButtonPressed GuideStep : " .. GuideStep )
		ShowWindowByName("HomeWindow",false)
	elseif ComeFromSpecialUIGroupName ~= "" then							-- Add By Hujinnan
		XCLOG("OK IN OnGoBackButtonPressed ... NEW PATH...")
		local g = UI:FindGroup(ComeFromSpecialUIGroupName)
		if g ~= nil then
			g:setHide(false)
		end
		sendEvent( ComeFromSpecialUIGroupCallBackEvent, nil, ComeFromSpecialUIGroupName, true)
		g = UI:FindGroup("UIMainView")
		if g ~= nil then
			g:setHide(true)
		end
		thisGroup:setHide(true)
		ComeFromSpecialUIGroupName = ""
	elseif GetEditiTeamWeakGuideStatus()==1 then
		--进入上阵紫卡的弱引导 
		showWindow("HomeWindow")
	else
		XCLOG( "Enter OnGoBackButtonPressed ShowInfoIDs")

		if ShowInfoIDs ~= nil then
			table.remove(ShowInfoIDs, 1)
			local count = #ShowInfoIDs
			if count > 0 then
				XCLOG( "ShowInfoIDs count : " .. tostring(count) ) 
				local idBos = ByteArrayOutputStream()
				idBos:writeUTF8( ShowInfoIDs[1] )
				local idBis = OutputStreamToInputStream( idBos )
				sendEvent( EVENT_SEND_HEROID, idBis, "NewHeroIntroWindow" )
		
				local bos = ByteArrayOutputStream()
				bos:writeUTF8( "NewHeroIntroWindow" )
				bos:writeBool( false )
				bos:writeBool( false )
				local bis = OutputStreamToInputStream( bos )
				sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
				return
			end
		end

		JumpEquipFlag = nil
		ShowEquipBtnFlag = false
		DynamicImages = nil
		DynamicImages = {}

		if (ToTrumpWindowFlag) then
			local bos = ByteArrayOutputStream()
			bos:writeUTF8( "TrumpWindow" )
			bos:writeBool( true )
			bos:writeBool( true )
			local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
			ToTrumpWindowFlag = false
			return
		end

		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
	end
	--OnDetailInfoButtonPressed(nil)
	ClearWindow()
end

SelectedBgImageViews = {}
SelectedEquipmentButtonId = nil
LastSelectedBg = nil
function OnEquipmentButtonClicked( self )
	if GuideStep == 0 then
		GetGuideStep()
	end

	--向导阶段不能跳转到装备页面
	if GuideStep<GUIDE_FINAL_STEP then
		return
	end

	local ButtonId = self:getTag()
	local SelectedEquipmentBg = nil

    local xmlData = EquipXmlData[tonumber(ButtonId)]


	if SelectedEquipmentButtonId == xmlData.part then
		HideEquipmentInfo()
        LastSelectedBg = nil
	else
		--隐藏原有被选中按钮的背景，显示新的

--[[

		local NewSelectedEquipmentBg = SelectedBgImageViews[xmlData.part]
		NewSelectedEquipmentBg:setHide( false )
		if SelectedEquipmentButtonId~=nil then
			SelectedEquipmentBg = SelectedBgImageViews[SelectedEquipmentButtonId]
			SelectedEquipmentBg:setHide(true)		
		end
]]

        if (LastSelectedBg ~= nil) then
            LastSelectedBg:setHide(true)
        end
        local NewSelectedEquipmentBg = SelectedBgImageViews[xmlData.part]
        NewSelectedEquipmentBg:setHide( false )
        LastSelectedBg = NewSelectedEquipmentBg

		--todo 显示新的装备的详细信息
		SelectedEquipmentButtonId = xmlData.part
		ChangeBottomEquipPanel(tonumber(ButtonId))
	end

end

function HideEquipmentInfo()
	if SelectedEquipmentButtonId~=nil then
		local SelectedEquipmentBg = SelectedBgImageViews[SelectedEquipmentButtonId]
		SelectedEquipmentBg:setHide(true)
		SelectedEquipmentButtonId = nil
		BottomEquipView:setHide(true)
		BottomSkillInfoView:setHide(false)
	end
end

--添加英雄装备
function AddEquipment(NeedGetInfo)
    if (HeroInfo == nil) then
        return
    end

    if (NeedGetInfo == true) then
        HeroInfo = GetHeroInfoById(HeroInfo.id)
    end

    CleanEquips()
    
    EquipData = nil
    EquipXmlData = nil
    EquipBaseData = nil

    EquipData = {}
    EquipXmlData = {}
    EquipBaseData = {}

    local jsonStr = nil
    HeroInfosId = HeroInfo.equipment


    local data = nil
    local xmlData = nil
    local equipPosition = {}

    if (equipmentsId ~= nil) then
        local loopLen = #equipmentsId
        for i=1, loopLen do
            equipId = equipmentsId[i]
            jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment&&" .. equipmentsId[i])
            data = json4lua_decode (jsonStr)
            EquipData[data.id] = data

            jsonStr = DataCenterGetUserArchiveObjectString("item_equipment&&" .. data.itemId)
            EquipXmlData[data.id] = json4lua_decode (jsonStr)

            jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. data.itemId)
            EquipBaseData[data.id] = json4lua_decode (jsonStr)


            AddOneEquip(EquipData[data.id], EquipXmlData[data.id], EquipBaseData[data.id])
            equipPosition[EquipXmlData[data.id].part] = true
        end
    end


end

function CleanEquips()
    for i=1, 5 do
        EquipContainers[i]:deleteAllSubView()
    end
end

function AddOneEquip(data, xmlData, itemBase)
    local equipWidth = 74
    local equipHeight = 74

    DynamicImages[EQUIP_BASE_URL .. itemBase.icon] = true
    AddImageView(EquipContainers[xmlData.part], "icon", 5, 5, equipWidth, equipHeight, false, false, false, EQUIP_BASE_URL .. itemBase.icon,true)

    XCLOG("data ::: " .. json4lua_encode(data))

    if (data.magic ~= nil and data.magic ~= 0) then
        local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. data.magic)
        if (jsonStr ~= nil) then
            local magicBaseData = json4lua_decode(jsonStr)
            XCLOG("magicBaseData : " .. json4lua_encode(magicBaseData))
            Addeffect(EquipContainers[xmlData.part], EFFECT_TYPE_MAGICS[tonumber(magicBaseData.color)], -1, "effect", "", true, 78, 81, 0.55 , data.magic)
        end
    end

    -- AddButtonView(EquipContainers[xmlData.part], data.id, 5, 5, equipWidth, equipHeight, "OnEquipmentButtonClicked", "", 10, "ffffffff", false, "", nil, nil, 0)
end

starImgViews = {}
starImgViews[1] = {}
starImgViews[2] = {}
starImgViews[3] = {}

function AddOneEquip2(key, index)
    XCLOG("AddOneEquip2 ")
    local equipWidth = 74
    local equipHeight = 74


    Equip2LockViews[index]:setHide(true)

    if (key ~= 0 and key ~= nil) then

        Equip2Containers[index]:setHide(false)

        local data = UserEquipment2Data[tostring(key)]
        --local xmlData
        local itemBase = GetDataCenterInfoTool("item_base", data.itemId)

        local iconUrl = GetItemImageByID(itemBase.id)
        XCLOG("iconUrl :   " .. iconUrl)
        DynamicImages[iconUrl] = true
        thisGroup:RetainDynamicImage(iconUrl)
        Equip2Icons[index]:setDynamicImage(iconUrl)		

		-- UpStar By Chris
		for k, v in pairs(starImgViews[index]) do
			Equip2Containers[index]:deleteSubView(v:getTag())
		end
		starImgViews[index] = {}
		local starLv = data.starLevel
		if (starLv == nil) then
			starLv = 0
		end
		if (starLv > 0) then
			local yStep = 1
			local imgSize = 15
			for i = 0, 4 do
				local imgIndex = starLv - i
				if (imgIndex > 0) then
					starImgViews[index][tostring(i)] = AddImageView(Equip2Containers[index], "starImg" .. tostring(i), 12 + 81 - imgSize - 10, 6 + yStep + imgSize * i, imgSize, imgSize, false, false, false, starImageUrls[imgIndex], true)
				end
			end
		end

        local Equip2Level = 0
        if (data.level ~= nil) then
            Equip2Level = data.level
        end
        Equip2LevelLabels[index]:setText("Lv." .. Equip2Level)


        local specialCID = GetDataCenterInfoTool("item_equipment2", data.itemId .. "&&specialCID")
        XCLOG("specialCID : " .. json4lua_encode(specialCID))
        XCLOG("HeroXMLInfo.cid : " .. HeroXMLInfo.cid)

        local len = #specialCID
        local specialFlag = false
        for i=1, len do

            if (specialCID[i] == HeroXMLInfo.cid) then
                specialFlag = true
                break
            end
        end


		GreenChains[index]:setHide(true)
        DarkChains[index]:setHide(true)
        -- if (specialFlag) then

        --     GreenChains[index]:setHide(false)
        --     DarkChains[index]:setHide(true)
        -- else
        --     GreenChains[index]:setHide(true)
        --     DarkChains[index]:setHide(false)
        -- end


    end

end




function SetEquipValue(label, type, value, returnFlag)
    local text = GetAttribAllInfo(type, value)

--[[


    local text = nil
    if(type == 7) then
        text = GetInfoType(type) .. " +" .. value/10 .. "%"
    else
        text = GetInfoType(type) .. " +" .. value
    end
]]


    if (returnFlag == true or label == nil) then
        return text
    else
        label:setText(text)
    end
end

function AddGemUsageText(TextW, gems)
    GemUsage:setText("")

    GemUsage:setHide(false)

    local text = nil
    local curText = nil
    local lastText = ""

    local firstFlag = true
    local gemKey = nil
    for i=1, 3 do

        gemKey = gems[tostring(i)]
        if (gemKey ~= nil and gemKey ~= 0) then


            json = DataCenterGetUserArchiveObjectString("item_gem&&" .. gemKey)
            local tempGemBaseData = json4lua_decode( json )


            text = SetEquipValue(GemUsage, tempGemBaseData.effectType, tempGemBaseData.effectValue, true)

            if (firstFlag == true) then
                curText = text
                firstFlag = false
            else
                curText = lastText .. " " .. text
            end

            GemUsage:setText(curText)

            lastText = curText
        end
    end

    if (TextW ~= nil) then
        GemUsage:setX(OldBottomItemInfoX + TextW + 10)
    end

end

function OnToEquipmentWindow(btn)
	XCLOG( "Enter OnToEquipmentWindow")
	local tag = 1
    if (ShowEquipBtnFlag ~= true) then
        return
    end
    XCLOG("未上阵武侠不能添加装备。")
    XCLOG("随机数："..math.random(1,8))
	if SelfHeroIDToTeamPosition(HeroId) == 0 then
    	ShowFloatMessage( GetMultiLang("ml_HeroFullInfoWindow&&can_not_wear_equip_for_not_in_team") ,1)
    	return
    end

    if btn~=nil then
    	tag = btn:getTag()
    end

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEquipment");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&equipmentLock", 1, tmpInfo.value), 2 )
        return
    end


    local data = {}
    -- data.lastWindow = "HeroFullInfoWindow"
    data.targetHeroId = HeroInfo.id
    data.targetEquipPart = tonumber(tag)
--    data.lastWindowBack = LastWindowName

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( json4lua_encode(data) )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_JUMP_TO_EQUIP_WINDOW, bis2, "EquipmentWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "EquipmentWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    JumpEquipFlag = true

end


function OnUpgradeClicked(self)
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&maxCardStarLevelInServer")
	local CurOpenStarLevel
	if json == nil then
		CurOpenStarLevel = 5
	else
		local tmpInfo = json4lua_decode(json)
		CurOpenStarLevel = tmpInfo.value
	end
	XCLOG("OK SHOW STAR LEVEL  OnUpgradeClicked" ..HeroXMLInfo.starLevel .. "   " .. CurOpenStarLevel )
	if HeroXMLInfo.starLevel >= CurOpenStarLevel then
		ShowFloatMessage(GetMultiLang("ml_AllHerosWindow&&card_can_not_upgrade"),1)
		return
	end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( HeroId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "UpgradeHeroWindow" )
    showWindow("UpgradeHeroWindow",true)
end

function showWindow(windowName,inStack)
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( true )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnChangeEquipPressed()


    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroFullInfoWindow&&equip_available_level_tip",1 ,tmpInfo.value ), 1 )-- GetMultiLang( "ml_Dock&&villageLevelLock"), 1 )
        return
    end

    local data = {}
    data.lastWindow = "HeroFullInfoWindow"
    data.targetHeroId = HeroInfo.id
    data.targetEquipPart = tonumber(EquipXmlData[CurEquipTipId].part)
    data.targetTag = 1


    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( json4lua_encode(data) )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_JUMP_TO_EQUIP_WINDOW, bis2, "EquipmentWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "EquipmentWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

    JumpEquipFlag = true
end

function GetCardBaseInfoByCardId( cardId, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local currentCardBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId .. str)
    local cardBaseInfo = json4lua_decode(currentCardBaseJson)
    return cardBaseInfo
end

function RefreshButtonStauts()
    if ShowEquipBtnFlag == false then
    	XCLOG("set ImproveHeroButton to hide true")
        ImproveHeroButton:setHide(true)
        -- StrengthenBtn:setHide(true)
        -- MagicBtn:setHide(true)

        -- ChangeEquip2Btn:setEnable(false)
        -- UpEquip2Btn:setEnable(false)
        -- ChangeEquip2Btn:enableBrightnessDecay(0.4)
        -- UpEquip2Btn:enableBrightnessDecay(0.4)
    else
    	XCLOG("set ImproveHeroButton to hide false")
        ImproveHeroButton:setHide(false)
        -- StrengthenBtn:setHide(false)
        -- MagicBtn:setHide(false)

        -- ChangeEquip2Btn:setEnable(true)
        -- UpEquip2Btn:setEnable(true)
        -- ChangeEquip2Btn:enableBrightnessDecay(1)
        -- UpEquip2Btn:enableBrightnessDecay(1)
    end
end

function ShowEquipsView()
    for i=1, 5 do
        EquipsView[i]:setHide(false)
    end

end

function HideEquipsView()
    for i=1, 5 do
        EquipsView[i]:setHide(true)
    end

--    MainWindow_MainPart_ChatacterImageContainer_CharacterImg:setX(MainWindow_MainPart_ChatacterImageContainer_CharacterImg:getX() + 75)

end

--开关 战斗值 详细信息
function OnToggleFightingDetailButtonPressed( self )
	if ShowDetailButton:isHide()==false then
		ShowFightingDetail()
	else
		HideFightingDetail()
	end
end

function ShowFightingDetail()
	MainWindow_MainPart_FightingInfoDetail:setHide(false)
    HideDetailButton:setHide(false)
    ShowDetailButton:setHide(true)
end

function HideFightingDetail()
	MainWindow_MainPart_FightingInfoDetail:setHide(true)
    HideDetailButton:setHide(true)
    ShowDetailButton:setHide(false)
end

--跳转到升级技能界面
function OnImproveSkillButtonPressed( self )
	local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( HeroId )
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_SEND_HEROID, bis1, "SkillUpgradeWindow" , true )
    
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SkillUpgradeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


function InitDynamicImages()

    for key, value in pairs(DynamicImages) do

        thisGroup:RetainDynamicImage(key)
    end
end

ParticleViewTable = {}
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale , magic)
	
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
    local tab = {}
    tab.magic = magic
    tab.container = SubContainer
    table.insert(ParticleViewTable , tab)
end

RemoveEquip2HeroId = nil
function CheckNeedAddEquip2()
    MainWindow:setEnable(true)

    if TrumpId ~= nil then

        --  **************************************************************************************************************
         local teamPosition = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&ownerId")
         local ownerId = SelfTeamPositionToHeroID(teamPosition)
        --  **************************************************************************************************************

        --local ownerId = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&ownerId")
        if (ownerId ~= nil and ownerId ~= 0) then
            RemoveEquip2HeroId = tostring(ownerId)
            --RemoveEquip2()
            RemoveEquip2EndSuccess(ownerId)
        else
            AddEquip2()
        end

    end

end

function RemoveEquip2()

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "Item.takeoffEquipment2"
    DataTable[2] = {RemoveEquip2HeroId, TrumpId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "RemoveEquip2End", 1)

end


function RemoveEquip2End(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "RemoveEquip2End str : " .. str )
    if (ec == 0) then

        RemoveEquip2EndSuccess()


--[[

        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", 0)

        local heroInfo = GetDataCenterInfoTool("UserArchive&&user_card", RemoveEquip2HeroId)
        local cardEquipment2 = heroInfo.equipment2

        for i=1, 3 do
            if (cardEquipment2[i] == tonumber(TargetItemId)) then
                cardEquipment2[i] = 0
                break
            end
        end


        XCLOG("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2", json4lua_encode(cardEquipment2))

        AddEquip2()
]]


    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end


function RemoveEquip2EndSuccess(curOwnerId)

    local equipment2 = GetDataCenterInfoTool("UserArchive&&user_card", curOwnerId .. "&&equipment2")
    local len = #equipment2
    for i=1, len do

        if (equipment2[i] == tonumber(TrumpId)) then
            equipment2[i] = 0
            break
        end

    end

    local equipment2Str = json4lua_encode(equipment2)
    XCLOG("equipment2Str : " .. tostring(equipment2Str))

    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. curOwnerId .. "&&equipment2", equipment2Str)

    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", 0)

    local heroInfo = GetDataCenterInfoTool("UserArchive&&user_card", RemoveEquip2HeroId)
    local cardEquipment2 = heroInfo.equipment2

    for i=1, 3 do
        if (cardEquipment2[i] == tonumber(TargetItemId)) then
            cardEquipment2[i] = 0
            break
        end
    end


    XCLOG("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2", json4lua_encode(cardEquipment2))

    AddEquip2()

end



HoleIndex = nil
function AddEquip2()


    MainWindow:setEnable(false)

    if (HoleIndex == nil or HoleIndex == -1) then
        HoleIndex = GetCanAddEquip2Hole()
    end

    local DataTable = {}
    DataTable[1] = "Item.wearEquipment2"
    DataTable[2] = {HeroInfo.id, TrumpId, HoleIndex-1}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddEquip2End", 1)

end

function GetCanAddEquip2Hole()

    local cardEquipment2 = HeroInfo.equipment2

    local len = HeroXMLInfo.starLevel
    if (len > 3) then
        len = 3
    end

    for i=1, len do
        if(cardEquipment2 == nil or cardEquipment2[i] == 0) then
            return i
        end
    end

    XCLOG(" 没有可用的宝物槽 ")

end

function AddEquip2End(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddEquip2End str : " .. str )


    MainWindow:setEnable(true)

    if (ec == 0) then


        XCLOG("1 >>>>>AddEquip2End ")

        --  **************************************************************************************************************
         local teamPosition = SelfHeroIDToTeamPosition(HeroInfo.id)
         XCLOG("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId   : " .. teamPosition)
         DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", teamPosition)
        --  **************************************************************************************************************

        --XCLOG("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId   : " .. HeroInfo.id)
        --DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", HeroInfo.id)

        XCLOG("2 >>>>>AddEquip2End ")
        local cardEquipment2 = HeroInfo.equipment2
        cardEquipment2[HoleIndex] = tonumber(TrumpId)
        XCLOG("3 >>>>>AddEquip2End ")

        XCLOG("UserArchive&&user_card&&" .. HeroInfo.id .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroInfo.id .. "&&equipment2", json4lua_encode(cardEquipment2))
        XCLOG("4 >>>>>AddEquip2End ")

        --ShowFloatMessage("穿戴成功", 2)
        UpdateHeroData(HeroId)
        UpdateHeroView()

        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")

    else
        ShowErrorCodeMessage(ec)
    end

end


Equip2BtnTags = {}
Equip2BtnTags["Trump1Btn"] = 1
Equip2BtnTags["Trump2Btn"] = 2
Equip2BtnTags["Trump3Btn"] = 3
Equip2BtnTags["Equip2Btn1"] = 1
Equip2BtnTags["Equip2Btn2"] = 2
Equip2BtnTags["Equip2Btn3"] = 3

function OnEmptyEquip2Click(btn)
    if (ShowEquipBtnFlag ~= true) then
        return
    end
    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessage( GetMultiLang2( "ml_HomeWindow&&trump_lock", 1, tmpInfo.value), 2 )
        return
    end


    local tag = btn:getTag()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( HeroInfo.id )
    bos:writeInt( Equip2BtnTags[tag] )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "TrumpWindow", true)

    showWindow("TrumpWindow")
end

--点击宝物
function OnEquipment2ButtonClicked(btn)
	if GuideStep == 0 then
		GetGuideStep()
	end

	--向导阶段不能跳转到装备页面
	if GuideStep<GUIDE_FINAL_STEP then
		return
	end

    local tag = btn:getTag()
    local index = Equip2BtnTags[tag]
    local curSelectBg = Equip2SelectBg[index]
    if (LastSelectedBg ~= nil) then

        LastSelectedBg:setHide(true)
        if (LastSelectedBg == curSelectBg) then

            BottomEquipView:setHide(true)
            BottomSkillInfoView:setHide(false)

            LastSelectedBg = nil
        else
            curSelectBg:setHide(false)
            LastSelectedBg = curSelectBg

            local equip2 = HeroInfo.equipment2
            ChangeBottomEquipPanel2(equip2[index])
        end

    else
        curSelectBg:setHide(false)
        LastSelectedBg = curSelectBg


        BottomEquipView:setHide(false)
        BottomSkillInfoView:setHide(true)

        local equip2 = HeroInfo.equipment2
        ChangeBottomEquipPanel2(equip2[index])

    end

end

--点击宝物升级按钮
function OnUpgradePressed()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( CurSelectEquipId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID, bis, "TrumpUpgradeWindow", true)

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "TrumpUpgradeWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end

--更换宝物
function OnChangeEquip2Pressed()

    local equip2 = HeroInfo.equipment2
    local index = 0
    for i=1, 3 do
        if (equip2[i] == tonumber(CurSelectEquipId)) then
            index = i
        end
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( HeroInfo.id )
    bos:writeInt( index )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "TrumpWindow", true)

    showWindow("TrumpWindow")

end

function OnMagicPressed()

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelMagic")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroFullInfoWindow&&magic_available_level_tip",1, tmpInfo.value ) , 1 )
        return
    end

    local data = {}
    data.lastWindow = "HeroFullInfoWindow"
    data.targetHeroId = HeroInfo.id
    data.targetEquipPart = tonumber(EquipXmlData[CurEquipTipId].part)
    data.targetTag = 2


    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( json4lua_encode(data) )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_JUMP_TO_EQUIP_WINDOW, bis2, "EquipmentWindow", true)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "EquipmentWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

function AddTrumpInfo()

    TrumpInfoDetail:deleteAllSubView()
    TrumpInfoDetail:setHide(false)
    AddLabelView(TrumpInfoDetail, "trumpTitle", 30, 0, 130, 30, AlignLeft, "", 27, "ffe1ae17", false, GetMultiLang("ml_HeroFullInfoWindow&&yuanfen") )

    local offY = 40

    XCLOG("HeroXMLInfo.cid : " .. tostring(HeroXMLInfo.cid))
    local relationshipIndex = GetDataCenterInfoTool("card_relationship_index", HeroXMLInfo.cid .. "&&indexID")
    XCLOG("relationshipIndex : " .. tostring(json4lua_encode(relationshipIndex)))
    if (relationshipIndex ~= nil) then
        local len = #relationshipIndex
        local relationshipData = nil
        for i=1, len do
            relationshipData = GetDataCenterInfoTool("card_relationship", relationshipIndex[i])

            if (relationshipData ~= nil) then
                offY = AddOneHeroRelationship(relationshipData, offY)

                offY = offY + 10
            end
        end
    end


    local specialEquip = GetDataCenterInfoTool("card_base", HeroInfo.cardId .. "&&specialEquip")
    local len = #specialEquip
    local heroTrump = nil

    for i=1, len do
        XCLOG("specialEquip : " .. json4lua_encode(specialEquip[i]))
        heroTrump = specialEquip[i]
        if (heroTrump[1] ~= 0) then

            offY = AddOneHeroTrumpInfo(heroTrump, offY)

            offY = offY + 10
        end
    end


    local tmpRt = AddRichTextView( TrumpInfoDetail, "des", 28, offY-2, 340, 0, true,"Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, "1")
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&trump_desc"), "Default-20", 20, FONT_COLOR_TOOTH_WHITE)
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    offY = offY + textHeight + 10

    TrumpInfoDetail:setSize(TrumpInfoDetail:getWidth(), offY)

end

CurTeamAllCid = {}
function AddOneHeroRelationship(relationshipData, offY)

	if (IsFriendHero == true) then
		CurTeamAllCid = GetFriendCurTeamAllCid()
	else
	    CurTeamAllCid = GetCurTeamAllCid()
	end
    local relationshipStr, fontColor = GetHeroRelationshipStr(relationshipData)
    if (CurTeamAllCid[ tostring(HeroXMLInfo.cid) ] == nil) then
        fontColor = FONT_COLOR_WHITE
    end

    AddLabelView( TrumpInfoDetail, "wayLabel", 17, offY, 60, 20, AlignLeft,"Default-22", 22, fontColor, false, CombinationStrByBracket( relationshipData.teamName ))

    offY = offY + 25

    local tmpRt = AddRichTextView( TrumpInfoDetail, "des", 28, offY-2, 340, 0, true,"Default-20", 20, fontColor, false, relationshipStr)
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( relationshipStr, "Default-20", 20, fontColor)
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    return offY + textHeight

end

function GetCurTeamAllCid()

    local data = {}

    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local currTeamId = userFormation.currId
    local formationInfo = userFormation.data
    local currTeamIds = formationInfo[currTeamId+1]
    local tmpCardId = nil
    local tmpCid = nil
    for i=1, 5 do

        if (currTeamIds[i] ~= nil and currTeamIds[i] ~= 0) then
            tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", currTeamIds[i] .. "&&cardId")
            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
            data[tmpCid] = true
        end
    end


    formationInfo = userFormation.partner
    currTeamIds = formationInfo[currTeamId+1]
    for i=1, 6 do

        if (currTeamIds[i] ~= nil and currTeamIds[i] ~= 0) then
            tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", currTeamIds[i] .. "&&cardId")
            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
            data[tmpCid] = true
        end
    end

    return data

end

function GetFriendCurTeamAllCid(  )
    local data = {}

    local userFormation = GetDataFromDataCenterFromTmpDataBaseByKey("user_formation")
    if (userFormation == nil) then
    	return
    end

    local currTeamId = userFormation.currId
    local formationInfo = userFormation.data
    local currTeamIds = formationInfo[currTeamId+1]
    local tmpCardId = nil
    local tmpCid = nil
    for i=1, 5 do

        if (currTeamIds[i] ~= nil and currTeamIds[i] ~= 0) then

            tmpCardId = GetDataFromDataCenterFromTmpDataBaseByKey("user_card&&" .. currTeamIds[i] .. "&&cardId")

            if (tmpCardId ~= nil) then
	            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
	            data[tmpCid] = true
	        end
        end
    end


    formationInfo = userFormation.partner
    currTeamIds = formationInfo[currTeamId+1]
    for i=1, 6 do

        if (currTeamIds[i] ~= nil and currTeamIds[i] ~= 0) then

            tmpCardId = GetDataFromDataCenterFromTmpDataBaseByKey("user_card&&" .. currTeamIds[i] .. "&&cardId")

            if (tmpCardId ~= nil) then
	            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
	            data[tmpCid] = true
	        end
        end
    end

    return data
end



function GetHeroRelationshipStr(data)

    local relationshipStr = GetMultiLang( "ml_EditTeamWindow&&and")
    local cids = data.co_cid
    local len = #cids
    local tmpStr = nil

    local yuanfenCount = 0

    for i=1, len do

        tmpStr = GetDataCenterInfoTool("card_cid_2_id", cids[i] .. "&&cardName")
        if (tmpStr ~= nil) then
            relationshipStr = relationshipStr .. tmpStr

            if (i ~= len) then
                relationshipStr = relationshipStr .. "、"
            end
        end

        if (CurTeamAllCid[tostring( cids[i] )] ~= nil) then
            yuanfenCount = yuanfenCount + 1
        end
    end

    local fontColor = FONT_COLOR_WHITE
    if (yuanfenCount == len) then
        fontColor = FONT_COLOR_GREEN
    end

    relationshipStr = relationshipStr ..  GetMultiLang("ml_EditTeamWindow&&in_same_team") .. "，"

    local effectAttr = data.effectAttr
    len = #effectAttr
    for i=1, len do

        relationshipStr = relationshipStr .. GetAttribAllInfo(effectAttr[i][1], effectAttr[i][2])
        if (i ~= len) then
            relationshipStr = relationshipStr .. ", "
        end
    end



    return relationshipStr, fontColor

end


function AddOneHeroTrumpInfo(heroTrump, offY)

    local trumpStr, fontColor = GetHeroTrumpStr(heroTrump)
    --AddLabelView(TrumpInfoDetail, "tip" .. i, 30, offY, 110, 20, AlignLeft, "Default-20", 20, fontColor, false, trumpStr)



    local equip2Name = GetDataCenterInfoTool("item_base", heroTrump[1] .. "&&name")

    AddLabelView( TrumpInfoDetail, "wayLabel", 17, offY, 60, 20, AlignLeft,"Default-22", 22, fontColor, false, CombinationStrByBracket( equip2Name ))

    offY = offY + 25

    local tmpRt = AddRichTextView( TrumpInfoDetail, "des", 28, offY-2, 340, 0, true,"Default-20", 20, fontColor, false, trumpStr)
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( trumpStr, "Default-20", 20, fontColor)
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    return offY + textHeight

end

function GetHeroTrumpStr(data)

    local equip2Name = GetDataCenterInfoTool("item_base", data[1] .. "&&name")
    local attribInfo = GetAttribAllInfo(data[2], data[3])
    local info = GetMultiLang("ml_EditTeamWindow&&equipment") .. equip2Name .. ", " .. attribInfo

    local fontColor = FONT_COLOR_WHITE
    local equipment2 = HeroInfo.equipment2
    local equipment2Id = nil
    XCLOG("equipment2 : " .. tostring(json4lua_encode(equipment2)))
    XCLOG("UserEquipment2Data : " .. tostring(json4lua_encode(UserEquipment2Data)))
    if (equipment2 ~= nil) then
        local len = #equipment2
        for i=1, len do
            if (equipment2[i] ~= 0) then

                equipment2Id = UserEquipment2Data[tostring(equipment2[i])].itemId
                if (data[1] == tonumber(equipment2Id)) then
                    fontColor = FONT_COLOR_GREEN
                    break
                end

            end
        end
    end

    return info, fontColor

end


function AddMagicInfo()

    MagicInfoDetail:deleteAllSubView()
    MagicInfoDetail:setHide(false)
    MagicInfoDetail:setY(TrumpInfoDetail:getY() + TrumpInfoDetail:getHeight() + 8)


    local equipment = HeroInfo.equipment
    if (equipment == nil) then
        equipment = {}
    end

    local allMagicSuitData, hasSuitAttribFlag = GetMagicSuitData(equipment)
    local enableSuitArr = GetEnableSuitData(allMagicSuitData)

    if (hasSuitAttribFlag == false) then


        MagicInfoDetail:setSize(MagicInfoDetail:getWidth(), 0)

        if (EmptyTestView ~= nil) then
            FightingDetailListView:deleteSubView("EmptyTestView")
        end

        EmptyTestView = AddView(FightingDetailListView, "EmptyTestView", 0,  MagicInfoDetail:getY(), 1, 1, true, false)

        return
    end



    AddLabelView(MagicInfoDetail, "magicTitle", 30, 0, 130, 30, AlignLeft, "", 27, "ffe1ae17", false, GetMultiLang("ml_HeroFullInfoWindow&&magic_title") )

    local offY = 40


    local tmpBaseData = nil
    local tmpMagicData = nil
    local magicCount = 0
    local len = #enableSuitArr
    for i=1, len do
        tmpBaseData = enableSuitArr[i].baseData
        tmpMagicData = enableSuitArr[i].magicData
        magicCount = enableSuitArr[i].count

        local fontColor = GetFontColorByQuality(tmpBaseData.color)
        AddLabelView(MagicInfoDetail, "tip" .. i, 22, offY, 110, 20, AlignLeft, "Default-20", 20, fontColor, false, CombinationStrByBracket( tmpMagicData.magicName ))
        AddLabelView(MagicInfoDetail, "tip" .. i, 82, offY, 110, 20, AlignLeft, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2("ml_HeroFullInfoWindow&&magic_tip",1, tostring(magicCount) ) )

        offY = offY + 30

        offY = AddSuitAttrib(tmpMagicData, 30, offY, magicCount)


    end


    MagicInfoDetail:setSize(MagicInfoDetail:getWidth(), offY)

    if (EmptyTestView ~= nil) then
        FightingDetailListView:deleteSubView("EmptyTestView")
    end

    EmptyTestView = AddView(FightingDetailListView, "EmptyTestView", 0,  MagicInfoDetail:getY()+offY, 1, 1, true, false)


end

function AddSuitAttrib(magicData, labelX, labelY, count)


    for i=2, count do

        if (magicData["addition" .. i][1] ~= nil) then

            -- 添加套装属性
            local attribArr = magicData["addition" .. i]
            local len = #attribArr
            local str = ""
            XCLOG("attribArr : " .. json4lua_encode(attribArr))
            XCLOG("attribArr[1] : " .. json4lua_encode(attribArr[1]))

            for j=1, len do
                str = str .. GetAttribAllInfo(attribArr[j][1], attribArr[j][2])
                if (j ~= len) then
                    str = str .. " , "
                end
            end


            AddLabelView(MagicInfoDetail, "des", labelX, labelY, 110, 20, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang2("ml_HeroFullInfoWindow&&count_title",1,tostring(i)) )

            local tmpRt = AddRichTextView( MagicInfoDetail, "des", labelX + 45 , labelY, 270, 0, true,"Default-20", 20, "ffffffff", false, str )
            tmpRt:rtClear()
            local tmpH = tmpRt:rtAppendText(str, "Default-20", 20, FONT_COLOR_WHITE)
            tmpRt:setSize(270, tmpH)
            labelY = labelY + tmpH + 5

        end

    end

    return labelY

end


function GetMagicSuitData(equipment)

    local len = #equipment
    local tmpMagic = nil
    local magicSuitData = {}
    local hasSuitAttribFlag = false
    local tmpEquipment = nil
    for i=1, len do

        tmpMagic = nil
        tmpEquipment = EquipData[equipment[i]]

        if (tmpEquipment ~= nil) then
            tmpMagic = tmpEquipment.magic
        end

        if (tmpMagic ~= nil and tmpMagic ~= 0) then

            if (magicSuitData[tostring(tmpMagic)] == nil) then
                magicSuitData[tostring(tmpMagic)] = 0
            end

            magicSuitData[tostring(tmpMagic)] = magicSuitData[tostring(tmpMagic)] + 1


            if (magicSuitData[tostring(tmpMagic)] == 2) then
                hasSuitAttribFlag = true
            end
        end
    end

    return magicSuitData, hasSuitAttribFlag

end

function GetEnableSuitData(magicData)

    local tmpTable = nil
    local enableSuitArr = {}
    for key, value in pairs(magicData) do

        if (value >= 2) then

            tmpTable = {}
            tmpTable["baseData"] = GetDataCenterInfoTool("item_base", key)
            tmpTable["magicData"] = GetDataCenterInfoTool("item_magic", key)
            tmpTable["count"] = value

            table.insert(enableSuitArr, tmpTable)
        end
    end

    table.sort(enableSuitArr, SortByBaseData)

    return enableSuitArr
end

function SortByBaseData(a, b)

    return a.baseData.sortId < b.baseData.sortId
end


function CheckShowWordImgs()
	do return end

    local playerLevel = GetDataCenterInfoTool("UserArchive&&player_info", "level")
    if (playerLevel == nil) then
        playerLevel = 0
    end


    local hideFlag = true
    if (playerLevel >= 15 and ShowEquipBtnFlag == true) then
        hideFlag = false
    end

    local len = #WeerWordImgs
    for i=1, len do
        WeerWordImgs[i]:setHide(hideFlag)
    end


end


-- *************************************************
-- 滑动切换英雄相关逻辑
-- *************************************************
CurrentHeroIndexInTeam = 1
CanSwipeHero = false
CurrentTeamHeroIds = {}

--创建当前队伍
function BuildCurrentTeamHeroIds()
	CurrentTeamHeroIds = nil
	CurrentTeamHeroIds = {}
	CanSwipeHero = false
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&data");
	local formationInfo = json4lua_decode( json )
	local currTeamIds = formationInfo[currTeamId+1]
	local tmpHeroId = nil
	--排除掉空的id，并且
	for i=1,5 do
		tmpHeroId = tostring(currTeamIds[i])
		XCLOG( "tmpHeroId : " .. tmpHeroId )
		if tmpHeroId~="0" then
			table.insert( CurrentTeamHeroIds, tmpHeroId )
			if HeroId==tmpHeroId then
				CurrentHeroIndexInTeam = #CurrentTeamHeroIds
				CanSwipeHero = true
			end
		end
	end
end

function GetNextHeroId()
	local length = #CurrentTeamHeroIds
	if CurrentHeroIndexInTeam>=length then
		return nil
	else
		CurrentHeroIndexInTeam = CurrentHeroIndexInTeam+1
		return CurrentTeamHeroIds[CurrentHeroIndexInTeam]
	end
end

function GetPrevHeroId()
	if CurrentHeroIndexInTeam<=1 then
		return nil
	else
		CurrentHeroIndexInTeam = CurrentHeroIndexInTeam-1
		return CurrentTeamHeroIds[CurrentHeroIndexInTeam]
	end
end

function OnSlideToShowNextHero()
	XCLOG( "Enter OnSlideToShowNextHero")
	if CanSwipeHero==false then
		return
	end
	local newHeroId = GetNextHeroId()
	if newHeroId~=nil then
		ClearWindow()
   		HeroId = newHeroId
   		XCLOG( "To Show Hero Id is" .. HeroId )
   		IsFriendHero = false
   		UpdateHeroData(HeroId)
   		UpdateHeroView()
   		XCLOG( "Hero Info Update Success")
	end
end

function OnSlideToShowPrevHero()
	XCLOG( "Enter OnSlideToShowPrevHero")
	if CanSwipeHero==false then
		return
	end
	local newHeroId = GetPrevHeroId()
	if newHeroId~=nil then
		ClearWindow()
   		HeroId = newHeroId
   		XCLOG( "To Show Hero Id is" .. HeroId )
   		IsFriendHero = false
   		UpdateHeroData(HeroId)
   		UpdateHeroView()
   		XCLOG( "Hero Info Update Success")
	end
end

-- *************************************************
-- 点击武侠提升按钮后的相关逻辑
-- *************************************************

function OnImproveHeroButtonPressed(self)
	if GuideStep == 0 then
		GetGuideStep()
	end

	--向导阶段不能跳转到装备页面
	if GuideStep<GUIDE_FINAL_STEP then
		return
	end
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( HeroId )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SHOW_IMPROVE_PANEL, bis , "MessageLayer" )
end

function GoToImproveHero( buttonName )
	XCLOG( "Enter GoToImproveHero")
    local playerLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local playerLevel = json4lua_decode( playerLeveljson )
    local requireLevel = nil
	if buttonName == "UpgradeHeroButton" then
		local json = DataCenterGetUserArchiveObjectString( "global_setting&&maxCardStarLevelInServer")
		local CurOpenStarLevel
		if json == nil then
			CurOpenStarLevel = 5
		else
			local tmpInfo = json4lua_decode(json)
			CurOpenStarLevel = tmpInfo.value
		end
		XCLOG("OK SHOW STAR LEVEL " ..HeroXMLInfo.starLevel .. "   " .. CurOpenStarLevel )
		if HeroXMLInfo.starLevel >= CurOpenStarLevel then
			ShowFloatMessage(GetMultiLang("ml_AllHerosWindow&&card_can_not_upgrade"),1)
			-- ShowEquipBtnFlag = false
			return
		end
        requireLevel = GetGlobalSettingsValueByKey( "requireLevelUpgradeStar" )
        if playerLevel < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&upgradeHeroLock", 1, tmpInfo.value), 2 )
        else
            local advId = GetCardBaseInfoByCardId( tostring(HeroInfo.cardId), "advId" )
            if tonumber(advId) <= 0 then
                ShowFloatMessage(GetMultiLang("ml_AllHerosWindow&&card_can_not_upgrade"),1)
            else
                local bos = ByteArrayOutputStream()
                bos:writeUTF8( HeroId )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_SEND_HEROID, bis, "UpgradeHeroWindow" )
                showWindow("UpgradeHeroWindow",true)
            end
        end

    elseif buttonName == "SwallowHeroButton" then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( HeroId )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "SwallowHeroWindow" )
        showWindow("SwallowHeroWindow",true)

    elseif buttonName == "HeroTrainingButton" then
        requireLevel = GetGlobalSettingsValueByKey( "requireLevelTraining" )
        if playerLevel < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&trainingLock", 1, requireLevel), 2 )
        else
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( HeroId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "HeroTrainingWindow" )
            showWindow("HeroTrainingWindow",true)
        end

    elseif buttonName == "HeroBreakThroughButton" then
        requireLevel = GetGlobalSettingsValueByKey( "requireLevelBreakthrough" )
        if playerLevel < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&breakThroughLock", 1, requireLevel), 2 )
        else
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( HeroId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "HeroBreakthroughWindow" )
            showWindow("HeroBreakthroughWindow",true)
        end

    elseif buttonName == "ChangeTypeButton" then
        requireLevel = GetGlobalSettingsValueByKey( "requireLevelResetProfession" )
        if playerLevel < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&changeTypeLock", 1, tmpInfo.value), 2 )
        else
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( HeroId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "ChangeHeroTypeWindow" )
            showWindow("ChangeHeroTypeWindow",true)
        end

    elseif buttonName == "TrainXinfaButton" then
        requireLevel = GetGlobalSettingsValueByKey( "requireLevelBuySprit" )
        if playerLevel < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&soulStoneLock", 1, tmpInfo.value), 2 )
        else
            if HeroInfo.level == nil or HeroInfo.level < 20 then
                -- ShowFloatMessageOnHomeWindow( "武侠20级以后可修炼魂石。", 1 )
                ShowFloatMessageOnHomeWindow( GetMultiLang("ml_HeroFullInfoWindow&&hunshi_available_level_tip"), 1 )
            else

                local bos = ByteArrayOutputStream()
                bos:writeUTF8( HeroInfo.id )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_REFRESH_WINDOW, bis, "SoulStoneCreateWindow" , true)

                sendEvent( EVENT_BACK_LAST_WINDOW, nil, "SoulStoneCreateWindow" , true)

                showWindow("SoulStoneCreateWindow", true)
            end
        
        end
    elseif buttonName == "UpgradeSkillButton" then
    	XCLOG("升级技能---1")
    	requireLevel = GetGlobalSettingsValueByKey("requireLevelUpgradeSkill")
        if playerLevel < requireLevel then
            ShowFloatMessageOnHomeWindow( GetMultiLang2( "ml_HeroManagerWindow&&upgradeSkillLock", 1, requireLevel), 2 )
        else
        	XCLOG("升级技能---2")
            WantOpenWindowName = "SkillUpgradeWindow"
            ShowWindowByName("SkillUpgradeWindow",true)
        end
        if (LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] == 1) then
            LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] = 2
            RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_SKILL)
        end

    elseif buttonName == "PracticeInternalButton" then
    	requireLevel = GetGlobalSettingsValueByKey("cardKungfuRequireLevel")
        if playerLevel < requireLevel then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&OpenPracticeInternalInfo", 1, requireLevel), 2 )
        else
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( HeroId )
            local bis = OutputStreamToInputStream( bos )

            sendEvent( EVENT_SEND_CARDID, bis, "HeroPracticeInternalWindow" )
            showWindow("HeroPracticeInternalWindow", true)
        end
    end
    ShowEquipBtnFlag = false
end

function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 2 then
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

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end

-- *************************************************
-- 创建配缘相关的显示
-- *************************************************
FateItemHeight = 127
TopBGHeight = 10
function BuildFateView(  )
	XCLOG( "Enter BuildFateView")
	
	BuildTeamCidInfo()
	BuildEquipFateInfos()
	BuildLingShouFateInfos()
	BuildCurrHeroFateInfos()
	if #RelationInfos==0 then
		FateInfoContainer:setHide( true )
		NoneFateInfoView:setHide( false )
		return
	else
		FateInfoContainer:setHide( false )
		NoneFateInfoView:setHide( true )
	end
	SetFateBackground()
	AddAllFateView()
end

--创建配缘的数据
function BuildCurrHeroFateInfos()
	XCLOG( "Enter BuildCurrHeroFateInfos")
	RelationInfos = nil
	RelationInfos = {}
	XCLOG( "Hero Card Id : " .. HeroInfo.cardId )
	local heroCid = GetCardBaseInfoById( HeroInfo.cardId, "cid" )
	local relationIndexJson = DataCenterGetUserArchiveObjectString("card_relationship_index&&" .. heroCid .. "&&indexID")
	if relationIndexJson ~= nil then
		XCLOG("relationIndexJson: " .. relationIndexJson)
		local relationIndexData = json4lua_decode(relationIndexJson)
		local relationJson = nil
		local tmpHeroInfo = nil
		local tmpRelationInfo = nil
		for key, value in pairs(relationIndexData) do
			XCLOG("relationName currentIndex: " .. value)
			relationJson = DataCenterGetUserArchiveObjectString("card_relationship&&" .. value)
			
			if relationJson~=nil then
				tmpRelationInfo = json4lua_decode( relationJson )
				table.insert(tmpRelationInfo.co_cid , 1 ,heroCid)
				XCLOG( "relationJson : " .. relationJson )
				table.insert( RelationInfos, tmpRelationInfo )
			end
		end

		sortFunc = function(a,b) return a.id<b.id end
		table.sort( RelationInfos, sortFunc )
	end

end

--创建装备配缘
function BuildEquipFateInfos()
	XCLOG( "Enter BuildEquipFateInfos")
	EquipRelationInfos = nil
	EquipRelationInfos = GetCardBaseInfoById( HeroInfo.cardId, "specialEquip" )
	if EquipRelationInfos==nil then
		EquipRelationInfos = {}
	end
end

function BuildLingShouFateInfos()
	LingShouRelationInfos = nil
	local cid = GetCardBaseInfoById( HeroInfo.cardId, "cid" )
	LingShouRelationInfos = GetDataCenterInfoTool("card_cid_2_id", cid .. "&&specialLingshou")
	if LingShouRelationInfos==nil then
		LingShouRelationInfos = {}
	end
end

--创建当前队伍的cid列表
function BuildTeamCidInfo()
	XCLOG( "Enter BuildTeamCidInfo")
	TeamCids = {}
	local teamStr 		  = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
	if teamStr ~= nil then
		XCLOG( "teamStr : " .. teamStr )
		local teamInfo 		= json4lua_decode(teamStr)
		local currentTeamID = 1
		local currTeamInfo = teamInfo.data[currentTeamID]
		local tmpCid = nil
		local tmpCardIDJson = nil
		local tmpCardId = nil
		for i=1, 5 do
			if currTeamInfo[i]~=0 then
				tmpCardIDJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card&&" .. currTeamInfo[i] .. "&&cardId" );
				if tmpCardIDJson~=nil then
					tmpCardId = json4lua_decode( tmpCardIDJson )
					tmpCid = GetCardBaseInfoById( tmpCardId, "cid" )
					table.insert( TeamCids, tmpCid )
				end
			end
		end

		--助阵中的cid
		local currentPartnerInfo = teamInfo.partner[1]
		local length = #currentPartnerInfo
		for i=1,length do
			if currentPartnerInfo[i]~=0 then
				tmpCardIDJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card&&" .. currentPartnerInfo[i] .. "&&cardId" );
				if tmpCardIDJson~=nil then
					tmpCardId = json4lua_decode( tmpCardIDJson )
					tmpCid = GetCardBaseInfoById( tmpCardId, "cid" )
					table.insert( TeamCids, tmpCid )
				end
			end
		end
	end
end

--添加配缘背景
function SetFateBackground()
	XCLOG( "Enter SetFateBackground")
	FateInfoContainer:deleteAllSubView()
	local centerPartHeight = FateItemHeight * (#RelationInfos + #EquipRelationInfos + #LingShouRelationInfos)
	AddImageView( FateInfoContainer, "background_top", 0, 0, 640, TopBGHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/fate_info_background_top.png" )
	AddImageView( FateInfoContainer, "background_top", 0, TopBGHeight, 640, centerPartHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/fate_info_background_center.png" )
	AddImageView( FateInfoContainer, "background_top", 0, TopBGHeight+centerPartHeight, 640, TopBGHeight, false, false, true, "png/ui/windows/HeroFullInfoWindow/fate_info_background_top.png" )
	
	FateInfoContainer:setSize( 640, TopBGHeight*2+centerPartHeight )
end

function AddAllFateView()
	XCLOG( "Enter AddAllFateView")

	--添加英雄配缘
	local length = #RelationInfos
	local offsetY = TopBGHeight
	for i=1,length do
		AddOneFateView( offsetY, RelationInfos[i] )
		offsetY = offsetY + FateItemHeight
	end

	--添加宝物配缘
	length = #EquipRelationInfos
	for i=1,length do
		AddOneEquipFateView( offsetY, EquipRelationInfos[i] )
		offsetY = offsetY + FateItemHeight
	end

	length = #LingShouRelationInfos
	for i=1,length do
		AddOneLingShouFateView( offsetY, LingShouRelationInfos[i] )
		offsetY = offsetY + FateItemHeight
	end
end

function AddOneFateView( offsetY, currFateInfo )
	XCLOG( "Enter AddOneFateView")
	XCLOG( "currFateInfo : " .. json4lua_encode(currFateInfo) )
	local currOffsetX = 25
	local gapX = 5
	local bandWidth = 634
	local bandHeight = 34
	local wordDachengWidth = 77
	local wordDachengHeight = 29
	local wordYuanWidth = 33
	local wordYuanHeight = 32
	local titleLabelWidth = 110
	local contentLabelWidth = 360
	local effectDes = GetMultiLang( "ml_HeroFullInfoWindow&&fate_effect_content_prefix" )
	for key, value in ipairs(currFateInfo.effectAttr) do
			effectDes = effectDes ..  " " .. GetAttribAllInfo(value[1],value[2])
		end

	local baseView = AddView( FateInfoContainer, tostring(currFateInfo.id), 0, offsetY, 640, FateItemHeight, true )
	if IsFateAvailable(currFateInfo.co_cid)==true then
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_green.png" )
		AddImageView( baseView, "word_yidacheng", (bandWidth-wordDachengWidth)-5, (bandHeight-wordDachengHeight)/2, wordDachengWidth, wordDachengHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yidacheng.png" )
	else
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
	end
	AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
	AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, currFateInfo.teamName )
	AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
	
	--配缘英雄
	local length = #currFateInfo.co_cid
	for i=1,length do
		AddOneFateItem( baseView, currOffsetX, currFateInfo.co_cid[i], IsFateHeroInTeam(currFateInfo.co_cid[i]) )
		currOffsetX = currOffsetX + gapX + 83
	end
end

function AddOneFateItem( container, offsetX, cid, isFateSuccess )
	XCLOG( "Enter AddOneFateItem cid : " .. cid )
	local offsetY = 38
	local itemWidth = 83
	local itemHeight = 83
	local headerWidth = 71
	local headerHeight = 71
	local labelHeight = 22
	local fontColor = FONT_COLOR_WHITE

	local heroId = GetMiddleHeroIdByCid( cid )
	if heroId==nil or heroId=="" then
		return
	end

	local heroTalent = GetCardBaseInfoById( heroId, "talent" )
	local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( heroTalent )

	local headerImageSrc = GetHeroHeaderSrcByHeroId( heroId )
	
	local heroName = GetHeroNameByHeroId( heroId )
	if isFateSuccess==true then
		fontColor = FONT_COLOR_GREEN
	end

	local baseView = AddView( container, tostring(cid), offsetX, offsetY, itemWidth, itemHeight, false )
	XCLOG( "Fate headerImageSrc : " .. headerImageSrc )
	AddImageView( baseView, "background", 1, 1, itemWidth-2, itemHeight-2, false, false, false, qualityTypeBGUrl )
	AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, headerImageSrc )
	AddImageView( baseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl )

	if IsYNPlatformChannel() then
		--越南平台不现实武侠名
		AddLabelView( baseView, "heroName", 0, itemHeight-labelHeight-5, itemWidth, labelHeight, AlignCenter, "Default-18", 18, fontColor, false, heroName )
	end
	
	local btn = AddButtonView( baseView, heroId,0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed",nil,nil,nil,false,nil,nil,nil,1)
	btn:setDefaultClick(false)
end

--添加一整条装备配缘
function AddOneEquipFateView( offsetY, currFateInfo )
	XCLOG( "Enter AddOneEquipFateView")
	XCLOG( "currFateInfo : " .. json4lua_encode(currFateInfo) )
	local currOffsetX = 25
	local gapX = 5
	local bandWidth = 634
	local bandHeight = 34
	local wordDachengWidth = 77
	local wordDachengHeight = 29
	local wordYuanWidth = 33
	local wordYuanHeight = 32
	local titleLabelWidth = 110
	local contentLabelWidth = 360
	local fateName = GetEquipName( currFateInfo[1] )
	local effectDes = GetMultiLang( "ml_HeroFullInfoWindow&&equip_fate_effect_content_prefix" ) .. GetAttribAllInfo(currFateInfo[2],currFateInfo[3])

	local baseView = AddView( FateInfoContainer, tostring(currFateInfo[1]), 0, offsetY, 640, FateItemHeight, true )
	local available
	if HeroIsInTeam == true then
		available = IsFateEquipAvailable( currFateInfo[1] )
	else
		available = false
	end
	if available==OnEquip then
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_green.png" )
		AddImageView( baseView, "word_yidacheng", (bandWidth-wordDachengWidth)-5, (bandHeight-wordDachengHeight)/2, wordDachengWidth, wordDachengHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yidacheng.png" )
	else
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
	end
	AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
	AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, fateName )
	AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
	
	--添加装备配缘item
	
	AddOneFateItem( baseView, currOffsetX, GetCardBaseInfoById(HeroInfo.cardId,"cid"), true )
	currOffsetX = currOffsetX + gapX + 83
	AddOneEquipFateItem( baseView, currOffsetX, currFateInfo, available  )
end

--添加单个装备的配缘显示
function AddOneEquipFateItem( container, offsetX, currEquipInfo, isFateSuccess )
	XCLOG( "Enter AddOneEquipFateItem equipId : " .. currEquipInfo[1] )
	local offsetY = 38
	local itemWidth = 83
	local itemHeight = 83
	local headerWidth = 71
	local headerHeight = 71
	local labelHeight = 22
	local fontColor = FONT_COLOR_WHITE

	local equipName = GetEquipName( currEquipInfo[1] )
	local equipItemSrc = GetEquipIconSrc( currEquipInfo[1] )
	
	if isFateSuccess==true then
		fontColor = FONT_COLOR_GREEN
	end

	local baseView = AddView( container, tostring(currEquipInfo[1]), offsetX, offsetY, itemWidth, itemHeight, false )
	
	AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/header_background.png" )
	AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, equipItemSrc )
	if IsYNPlatformChannel() == false then
		AddLabelView( baseView, "heroName", 0, itemHeight-labelHeight-5, itemWidth, labelHeight, AlignCenter, "Default-18", 18, fontColor, false, equipName )
	end
	local btn = AddButtonView( baseView, currEquipInfo[1],0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed2",nil,nil,nil,false,nil,nil,nil,1)
    btn:setDefaultClick(false)
end


--获取系列英雄最高等级卡牌的id
function GetMiddleHeroIdByCid( cid )
	XCLOG( "Enter GetMiddleHeroIdByCid cid : " .. cid )
	local heroId = ""
	local json = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. cid .. "&&cardId" )
	if json~=nil then
		XCLOG( "GetMiddleHeroIdByCid json : " .. json )
		local info = json4lua_decode( json )
		local length = #info
		if length>3 then
			length = 3
		end
		heroId = info[length]
	end
	return heroId
end

--获取卡牌头像资源
function GetHeroHeaderSrcByHeroId( heroId )
	XCLOG( "Enter GetHeroHeaderSrcByHeroId")
    local headerSrc = ""
    local heroShowType = GetDataFromDataCenterByKey("card_base&&" .. heroId .. "&&HeroShowType")
    if heroShowType == 1 or heroShowType == nil then
        local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. heroId .. "&&resID" )
        XCLOG("json ... " .. json)
        if json~=nil then
            local resID = json4lua_decode( json )
            XCLOG("RoleResIDFilter(resID) .... " .. RoleResIDFilter(resID))
            headerSrc = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"
            XCLOG("headerSrc ... " .. headerSrc)
        end
    elseif heroShowType == 2 then
        local cid = GetDataFromDataCenterByKey("card_base&&" .. heroId .. "&&cid")
        headerSrc = "png/item/hero_silhouette/" .. cid  .. ".png"
    else
        headerSrc = "png/item/hero_silhouette/normalHeroSilhouette.png"
    end
    return headerSrc
end

--获取卡牌名称
function GetHeroNameByHeroId( heroId )
	XCLOG( "Enter GetHeroNameByHeroId")
	local heroName = ""
	local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. heroId .. "&&name" )
	if json~=nil then
		heroName = json4lua_decode( json )
	end
	return heroName
end

--获取配缘装备图标资源
function GetEquipIconSrc( equipId )
	XCLOG( "Enter GetEquipIconSrc equipId : " .. equipId )
	local itemType = nil
	local icon = nil
	local itemIconSrc = ""

	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&type")
	if json~=nil then
		itemType = json4lua_decode( json )
	end
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&icon" )
	if json~=nil then
		icon = json4lua_decode( json )
	end

	if itemType~=nil and icon~=nil then
		itemIconSrc = ITEM_TYPE_TO_RES_PATH[itemType] .. icon
	end

	return itemIconSrc
end

--获取配缘装备名称
function GetEquipName( equipId )
	XCLOG( "Enter GetEquipName equipId : " .. equipId )
	local itemName = ""

	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. equipId .. "&&name")
	if json~=nil then
		itemName = json4lua_decode( json )
	end

	return itemName
end

function GetLingShouName( lingShouId )
	XCLOG( "Enter GetLingShouName equipId : " .. lingShouId )
	local itemName = ""

	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. lingShouId .. "&&name")
	if json~=nil then
		itemName = json4lua_decode( json )
	end

	return itemName
end

HeroTeamBycid = nil
--配缘所需英雄是否在队伍中
function IsFateHeroInTeam( cid )
	if IsFriendHero == true then 
		return false
	end
	XCLOG( "Enter IsFateHeroInTeam cid : " .. cid )
	XCLOG( "TeamCids : " .. json4lua_encode(TeamCids) )
	local isInTeam = false
	if HeroTeamBycid == nil then
		InitHeroTeamTable()
	end
	
	if HeroTeamBycid[tostring(cid)] ~= nil and HeroTeamBycid[tostring(cid)] == cid then
		isInTeam = true
	end

	return isInTeam
end
function InitHeroTeamTable()
	HeroTeamBycid = {}
	for i,v in ipairs(TeamCids) do
		HeroTeamBycid[tostring(v)] = v
	end
end
HaveHeroData = {}
function InitHaveHeroData()
	if IsFriendHero == true then 
		return NotHave
	end
	HaveHeroData = {}
	local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local allCardKey = json4lua_decode(json)
    XCLOG("allCardKey " .. json4lua_encode(allCardKey))
    local tmpCardId = nil
    local tmpCid = nil
    local len = #allCardKey
    for i=1, len do
        tmpCardId = GetDataCenterInfoTool("UserArchive&&user_card", allCardKey[i] .. "&&cardId")
        if (tmpCardId ~= nil) then
        	XCLOG("OK SHOW tmpCardId" .. tmpCardId)
            tmpCid = GetDataCenterInfoTool("card_base", tmpCardId .. "&&cid")
            if tmpCid ~= nil then
            	HaveHeroData[""..tmpCid] = "1"
            end
        end
    end
    XCLOG("OK SHOW ALL HERO DATA >>>>>" .. json4lua_encode(HaveHeroData))
end
function checkHeroByCardId(cid)
	if IsFriendHero == true then 
		return NotHave
	end
	XCLOG("OK SHOW HaveHeroData >>>>  " .. json4lua_encode(HaveHeroData))
	if HaveHeroData[""..cid] ~= nil then
		if IsFateHeroInTeam(cid) == true then
			return OnFront
		else
			return NotFront
		end
	end
	return NotHave
end
HaveEqumentTable = nil
function InitEquipData()
	HaveEqumentTable = {}
	local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment2")
	if json ~= nil then
		local equipInfos = json4lua_decode(json)
		for i,v in ipairs(equipInfos) do
			local itemId = GetDataCenterInfoTool("UserArchive&&user_equipment2", v.."&&itemId")
			local ownerId = GetDataCenterInfoTool("UserArchive&&user_equipment2", v.."&&ownerId")
			if HaveEqumentTable[itemId] == nil then
				HaveEqumentTable[itemId] = {}
				if ownerId ~= 0 then
					local tmpHeroId = SelfTeamPositionToHeroID(ownerId)
					HaveEqumentTable[itemId][""..tmpHeroId] = ownerId
				end
			else
				if ownerId ~= 0 then
					XCLOG("OK SHOW SelfTeamPositionToHeroID " .. json4lua_encode(v))
					local tmpHeroId = SelfTeamPositionToHeroID(ownerId)
					HaveEqumentTable[itemId][""..tmpHeroId] = ownerId
				end
			end
		end
		-- for k,v in pairs(equipInfos) do
		-- 	if HaveEqumentTable[itemId] == nil then
		-- 		HaveEqumentTable[itemId] = {}
		-- 		if v.ownerId ~= 0 then
		-- 			local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
		-- 			HaveEqumentTable[itemId][""..tmpHeroId] = v.ownerId
		-- 		end
		-- 	else
		-- 		if v.ownerId ~= 0 then
		-- 			local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
		-- 			HaveEqumentTable[itemId][""..tmpHeroId] = v.ownerId
		-- 		end
		-- 	end
		-- end
	end
	XCLOG("OK SHOW HaveEqumentTable >>>>>> " .. json4lua_encode(HaveEqumentTable))
end

--装备配缘是否生效
function IsFateEquipAvailable( equipId )
	XCLOG( "Enter IsFateEquipAvailable equipId : " .. equipId )
	if IsFriendHero == true then 
		return NotHave
	end
	local available = false
	if HaveEqumentTable == nil then
		InitEquipData()
	end
	-- local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_equipment2" )
	-- if json~=nil then
	-- 	XCLOG( "user_equipment2 : " .. json )
	-- 	local equipInfos = json4lua_decode( json )
	-- 	for key, value in pairs(equipInfos) do
	-- 		if tonumber(value.itemId)==tonumber(equipId) then

 --                --  **************************************************************************************************************
 --                 local tmpHeroId = SelfTeamPositionToHeroID(value.ownerId)
 --                 if tonumber(tmpHeroId)==tonumber(HeroId) then
 --                --  **************************************************************************************************************

	-- 			--if tonumber(value.ownerId)==tonumber(HeroId) then
	-- 				available = true
	-- 				break
	-- 			end
	-- 		end
	-- 	end
	-- end
	-- if HaveEqumentTable[tostring(equipId)] == nil then
	-- 	available = false
	-- elseif HaveEqumentTable[tostring(equipId)] == 0 then
	-- 	available = true
	-- else
	-- 	available = false
	-- end

	-- return available
	if HaveEqumentTable[equipId] == nil then
		return NotHave
	elseif HaveEqumentTable[equipId][""..HeroId] == nil then
		return NotEquip
	else
		return OnEquip
	end
end

--配缘是否生效
function IsFateAvailable( fateCids)
	XCLOG( "Enter IsFateAvailable")
	if IsFriendHero == true then 
		return false
	end
	local isAvailable = true

	local length = #fateCids
	for i=1,length do
		if IsFateHeroInTeam(fateCids[i])==false then
			isAvailable = false
			break
		end
	end
	
	return isAvailable
end


----------------------------------------
------灵兽配缘 start
----------------------------------------
--添加一整条灵兽配缘
function AddOneLingShouFateView( offsetY, currFateInfo )
	XCLOG( "Enter AddOneLingShouFateView")
	XCLOG( "currFateInfo : " .. json4lua_encode(currFateInfo) )
	local currOffsetX = 25
	local gapX = 5
	local bandWidth = 634
	local bandHeight = 34
	local wordDachengWidth = 77
	local wordDachengHeight = 29
	local wordYuanWidth = 33
	local wordYuanHeight = 32
	local titleLabelWidth = 110
	local contentLabelWidth = 360
	local fateName = GetLingShouName( currFateInfo[1] )
	local effectDes = GetMultiLang( "ml_LingShouWindow&&lingshou_fate_effect_content_prefix" ) .. GetAttribAllInfo(currFateInfo[2],currFateInfo[3])

	local baseView = AddView( FateInfoContainer, tostring(currFateInfo[1]), 0, offsetY, 640, FateItemHeight, true )
	local available
	if HeroIsInTeam == true then
		available = IsFateLingShouAvailable( currFateInfo[1] )
		XCLOG("available...." .. available)
	else
		available = false
	end
	if available==OnEquip then
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_green.png" )
		AddImageView( baseView, "word_yidacheng", (bandWidth-wordDachengWidth)-5, (bandHeight-wordDachengHeight)/2, wordDachengWidth, wordDachengHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yidacheng.png" )
	else
		AddImageView( baseView, "background", (640-bandWidth)/2, 0, bandWidth, bandHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/band_grey.png" )
	end
	AddImageView( baseView, "word_yuan", 10, 1, wordYuanWidth, wordYuanHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
	AddLabelView( baseView, "title", wordYuanWidth+15, 5, titleLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, fateName )
	AddLabelView( baseView, "content", wordYuanWidth+titleLabelWidth+100, 5, contentLabelWidth, 24, AlignLeft, "Default-22", 22, "ffffffff", false, effectDes )
	
	--添加装备配缘item
	
	AddOneFateItem( baseView, currOffsetX, GetCardBaseInfoById(HeroInfo.cardId,"cid"), true )
	currOffsetX = currOffsetX + gapX + 83
	AddOneLingShouFateItem( baseView, currOffsetX, currFateInfo, available  )
end

--添加单个灵兽的配缘显示
function AddOneLingShouFateItem( container, offsetX, currEquipInfo, isFateSuccess )
	XCLOG( "Enter AddOneLingShouFateItem equipId : " .. currEquipInfo[1] )
	local offsetY = 38
	local itemWidth = 83
	local itemHeight = 83
	local headerWidth = 71
	local headerHeight = 71
	local labelHeight = 22
	local fontColor = FONT_COLOR_WHITE

	local equipName = GetLingShouName( currEquipInfo[1] )
	local equipItemSrc = GetEquipIconSrc( currEquipInfo[1] )
	
	if isFateSuccess==true then
		fontColor = FONT_COLOR_GREEN
	end

	local baseView = AddView( container, tostring(currEquipInfo[1]), offsetX, offsetY, itemWidth, itemHeight, false )
	
	AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/header_background.png" )
	AddImageView( baseView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, equipItemSrc )
	if IsYNPlatformChannel() == false then
		AddLabelView( baseView, "heroName", 0, itemHeight-labelHeight-5, itemWidth, labelHeight, AlignCenter, "Default-18", 18, fontColor, false, equipName )
	end
	local btn = AddButtonView( baseView, currEquipInfo[1],0,0,itemWidth,itemHeight,"OnShowMessageButtonPressed2",nil,nil,nil,false,nil,nil,nil,1)
    btn:setDefaultClick(false)
end

HaveLingShouTable = nil
function InitLingShouData()
	HaveLingShouTable = {}
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
	if json ~= nil then
		local lingShouInfos = json4lua_decode(json)
		XCLOG("OK SHOW lingShouInfos >>>>>>>" .. json4lua_encode(lingShouInfos))
		for k,v in pairs(lingShouInfos) do
			if HaveLingShouTable[""..v.itemId] == nil then
				HaveLingShouTable[""..v.itemId] = {}
				if v.ownerId ~= 0 then
					local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
					HaveLingShouTable[""..v.itemId][""..tmpHeroId] = v.ownerId
				end
			else
				if v.ownerId ~= 0 then
					local tmpHeroId = SelfTeamPositionToHeroID(v.ownerId)
					HaveLingShouTable[""..v.itemId][""..tmpHeroId] = v.ownerId
				end
			end
		end
	end
	XCLOG("OK SHOW HaveLingShouTable >>>>>> " .. json4lua_encode(HaveLingShouTable))
end

function IsFateLingShouAvailable(lingshouId )
	if IsFriendHero == true then 
		return NotHave
	end
	local available = false
	--if HaveLingShouTable == nil then
		InitLingShouData()
	--end
	if HaveLingShouTable[""..lingshouId] == nil then
		return NotHave
	elseif HaveLingShouTable[""..lingshouId][""..HeroId] == nil then
		return NotEquip
	else
		return OnEquip
	end
end

----------------------------------------
------灵兽配缘 end
----------------------------------------

NeedRefreshFlag = false
--跳转宝物列表
function OnEnterTrumpWindow()
	if (ShowEquipBtnFlag ~= true) then
		return 
	end

	if SelfHeroIDToTeamPosition(HeroId) == 0 then
    	ShowFloatMessage( GetMultiLang("ml_HeroFullInfoWindow&&can_not_wear_trump_for_not_in_team") , 1 )
    	return
    end

	NeedRefreshFlag = true
	ShowWindowByName("TrumpWindow")
end

--跳转到装备列表
function OnEnterEquipmentWindow(  )
	XCLOG("未上阵武侠不能添加装备。")
	if SelfHeroIDToTeamPosition(HeroId) == 0 then
    	ShowFloatMessage( GetMultiLang("ml_HeroFullInfoWindow&&can_not_wear_equip_for_not_in_team") ,1)
    	return
    end
	ShowWindowByName("EquipmentWindow")
end

--跳转到灵兽列表
function OnEnterCleverAnimalWindow()
	XCLOG("OnEnterCleverAnimalWindow")
	if IsFriendHero == true then
    	ShowFloatMessage( GetMultiLang("ml_HeroFullInfoWindow&&can_not_wear_trump_for_not_in_team") , 1 )
    	return
    end
    NeedRefreshFlag = true
    ShowWindowByName("CleverAnimalWindow")
end

function RefreshCurHero(  )
	if (IsFriendHero == false) then
		ClearWindow()
		XCLOG( "To Show Hero Id is" .. HeroId )
		UpdateHeroData(HeroId)
		UpdateHeroView()
		XCLOG( "Hero Info Update Success")
		BuildCurrentTeamHeroIds()
	end
end

-- *************************************************
-- 开关职业类型的解释
-- *************************************************
function UpdateTypeInfoView()
	-- Text, FontType, FontSize, FontColor, Link )
	MainWindow_MainPart_TypeInfoView_TypeTitleRoudun:setText( GetMultiLang("ml_HeroFullInfoWindow&&type_title_hp"))
	MainWindow_MainPart_TypeInfoView_TypeContentRoudun:rtClear()
	MainWindow_MainPart_TypeInfoView_TypeContentRoudun:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&type_content_hp"),"Default-18",18,"fffffaec" )

	MainWindow_MainPart_TypeInfoView_TypeTitleShanghai:setText( GetMultiLang("ml_HeroFullInfoWindow&&type_title_attack"))
	MainWindow_MainPart_TypeInfoView_TypeContentShanghai:rtClear()
	MainWindow_MainPart_TypeInfoView_TypeContentShanghai:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&type_content_attack"),"Default-18",18,"fffffaec" )

	MainWindow_MainPart_TypeInfoView_TypeTitleBuff:setText( GetMultiLang("ml_HeroFullInfoWindow&&type_title_defense"))
	MainWindow_MainPart_TypeInfoView_TypeContentBuff:rtClear()
	MainWindow_MainPart_TypeInfoView_TypeContentBuff:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&type_content_defense"),"Default-18",18,"fffffaec" )

	MainWindow_MainPart_TypeInfoView_TypeTitleZhiliao:setText( GetMultiLang("ml_HeroFullInfoWindow&&type_title_recovery"))
	MainWindow_MainPart_TypeInfoView_TypeContentZhiliao:rtClear()
	MainWindow_MainPart_TypeInfoView_TypeContentZhiliao:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&type_content_recovery"),"Default-18",18,"fffffaec" )

	MainWindow_MainPart_TypeInfoView_TypeTitleBisha:setText( GetMultiLang("ml_HeroFullInfoWindow&&type_title_speed"))
	MainWindow_MainPart_TypeInfoView_TypeContentBisha:rtClear()
	MainWindow_MainPart_TypeInfoView_TypeContentBisha:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&type_content_speed"),"Default-18",18,"fffffaec" )
end

--开关英雄职业介绍面板 
function ToggoleTypeInfo()
	if HeroTypeInfoView:isHide()==true then
		ShowTypeInfoView()
	else
		HideTypeInfoView()
	end
end

function ShowTypeInfoView()
	HeroTypeInfoView:setHide( false )
end

function HideTypeInfoView()
	HeroTypeInfoView:setHide( true )
end

-- *************************************************
-- 工具方法
-- *************************************************
function ShowFloatMessageOnHomeWindow( contentInfo , duration )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end

--判断武侠是否在队伍中
--@heroId 英雄在数据库中的id，非card_base中的id
function IsHeroInTeam( heroId )
	local isInTeam = false

	if heroId==nil then
		--无参数时判断当前武侠是否在队伍中
		heroId = HeroId
	end

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&data&&0" )
	if json~=nil then
		local teamInfo = json4lua_decode( json )
		for i=1,5 do
			if tostring(teamInfo[i])==tostring(heroId) then
				isInTeam = true
			end
		end
	end

	return isInTeam
end

-- *************************************************
-- 判断向导
-- *************************************************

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

GuideStep = 0
function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    local ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    end
end

-- 获取首抽紫卡后上阵紫卡的向导  的状态， status为1时是应该进入弱引导，直接返回首页
function GetEditiTeamWeakGuideStatus()
	json = DataCenterGetCustomData("EditTeamWeakGuideFlag")
	local status = 0
	if json~=nil then
		status = json4lua_decode( json )
	end
	return status
end

-- **************************************************************************
-- 附灵
-- **************************************************************************
IsShowMagicTipView = false
EquipedMagicTips = {}

function OnMegicTipButtonPressed( self )
	XCLOG("OnMegicTipButtonPressed ------- 1")
	if IsReachDoMagicTip()==false then
		--未达到附灵开启等级
		ShowFloatMessage( GetMultiLang2("ml_HeroFullInfoWindow&&magic_required_level_tip",1,GetGlobalSettingsValueByKey("requireLevelMagic") ), 1  )
		return
	end
	EquipedMagicTips = GetEquipMagicTip()
	if next(EquipedMagicTips)==nil then
		--达到附灵等级，有装备，无附灵，提示去装备页面
		ShowMessage( MainWindow, "go_to_magic_window_tip", nil, GetMultiLang("ml_HeroFullInfoWindow&&go_to_magic_window_tip"), "", "", OnToEquipmentWindow, nil, true )
		return
	end

	IsShowMagicTipView = true
	HideHeroFullInfoView()
	ShowHeroMagicTipView()
	CreateStandedHero( HeroXMLInfo.resID2 )
	CreateMagicTipMode()
	CreateMagicTipInfomation(EquipedMagicTips[1])
end

function OnDetailInfoButtonPressed( self )
	XCLOG("OnDetailInfoButtonPressed ------- 2")
	IsShowMagicTipView = false
	ShowHeroFullInfoView()
	XCLOG("OnDetailInfoButtonPressed ------- 3")
	HideHeroMagicTipView()
	XCLOG("OnDetailInfoButtonPressed ------- 4")
	ShowParticalView()
	XCLOG("OnDetailInfoButtonPressed ------- 5")
	MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView_ParticleView:deleteAllSubView() --去掉人物特效 
	XCLOG("OnDetailInfoButtonPressed ------- 6")
	MainWindow_MainPart_MagicTipDetailInfoView_MagicTipListView:deleteAllSubView()
	XCLOG("OnDetailInfoButtonPressed ------- xxx1")
end

function OnDoMagicTipButtonPressed( self )
	XCLOG("OnDoMagicTipButtonPressed ------- 3")
	OnToEquipmentWindow()
end

--隐藏显示武侠详情面板部分内容
function HideHeroFullInfoView()
	MainWindow_MainPart_Trump1View:setHide(true)
	MainWindow_MainPart_Trump2View:setHide(true)
	MainWindow_MainPart_Trump3View:setHide(true)
	MainWindow_MainPart_DescriptionPart:setHide(true)
	MainWindow_MainPart_FightingAbilityInfo:setHide(true)
	MainWindow_MainPart_QualityIcon:setHide(true)
	MainWindow_MainPart_QualityInfo:setHide(true)
	MainWindow_MainPart_CharacterImg:setHide(true)
	MainWindow_MainPart_FightingInfoDetail:setHide(true)
	MainWindow_MainPart_TypeInfoView:setHide(true)
	MainWindow_MainPart_MegicTipButtonView:setHide(true)
end
function ShowHeroFullInfoView()
	MainWindow_MainPart_Trump1View:setHide(false)
	MainWindow_MainPart_Trump2View:setHide(false)
	MainWindow_MainPart_Trump3View:setHide(false)
	MainWindow_MainPart_DescriptionPart:setHide(false)
	MainWindow_MainPart_FightingAbilityInfo:setHide(false)
	MainWindow_MainPart_QualityIcon:setHide(false)
	MainWindow_MainPart_QualityInfo:setHide(false)
	MainWindow_MainPart_CharacterImg:setHide(false)
	MainWindow_MainPart_MegicTipButtonView:setHide(false)
end

--隐藏显示武侠附灵界面
function HideHeroMagicTipView()
	MainWindow_MainPart_HeroInfoButtonView:setHide(true)
	MainWindow_MainPart_MagicTipDetailInfoView:setHide(true)
end
function ShowHeroMagicTipView()
	MainWindow_MainPart_HeroInfoButtonView:setHide(false)
	MainWindow_MainPart_MagicTipDetailInfoView:setHide(false)
end

RoleView = nil
ImagesTable = {} 
function CreateStandedHero( resID2 )
	local currentStage = MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView
	RoleView , ImagesTable = CreateRoleViewStandByOnly(currentStage, RoleResIDFilter(resID2), resID2 .. tostring(1), false)
	if RoleView ~= nil then
		RoleView.MainView:setPosition(100 - RoleView.FootPosX, 137 - RoleView.FootPosY)
        ShowRoleAction(RoleView, kActionIDStandBy)
        PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
	end
end

function DeleteHeroRoleView( )
	if RoleView ~= nil then
		local parrentView = MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView
		DeleteRoleStandByOnly(parrentView, RoleView)
	end
end

MagicTipSelectedImages = {}
MagicTipUnselectedImages = {}
CurrentSelectedMagicTipKey = nil
--创建左侧附灵类型
function CreateMagicTipMode()
	CurrentSelectedMagicTipKey = nil
	MagicTipSelectedImages = nil
	MagicTipSelectedImages = {}
	MagicTipUnselectedImages = nil
	MagicTipUnselectedImages = {}
	local tipNum = #EquipedMagicTips
	local superView = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipListView
	local deY = 400/(tipNum+1)
	local PosY = 35

	for key,value in pairs(EquipedMagicTips) do
		local str1 , str2 = SearchColorBymMagicTip( value.magic )
		local nameStr = GetMegicTipName( value.magic )
		local imageUnselected = AddImageView( superView, "unselected"..key, 0, PosY, 70, 71, false, false, false, str1, false)
		local imageSelected = AddImageView( superView, "selected"..key, 0, PosY, 70, 71, true, false, false, str2, false)
		local btn = AddButtonView(superView, key, 0, PosY, 70, 71, "OnPressSelectMegicTipMode", "Default-30", 30, "FFFFFFFF", false, nameStr )
		MagicTipSelectedImages[key] = imageSelected
		MagicTipUnselectedImages[key] = imageUnselected

		PosY = PosY + deY
	end
end

function UpdateRoleViewParticleView( magicId )
	local json = DataCenterGetUserArchiveObjectString( "item_magic&&" .. magicId .. "&&fx" )
	local fxInfo = json4lua_decode( json )
	local particleName = fxInfo[ #fxInfo ]

	local TmpContainer = MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView_ParticleView
	TmpContainer:deleteAllSubView()

    local SubContainer = AddView(TmpContainer, tag, 0, 0, TmpContainer:getWidth(), TmpContainer:getHeight(), false, false)

    SubContainer:setRenderScale(1)

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" )
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    TmpParticle:setPosition(TmpContainer:getWidth()/2, TmpContainer:getHeight()/2+50)
    TmpParticle:setParticleAciton( particleName )
    TmpParticle:setParticleLoop(-1)
    TmpParticle:setHide(false)
	
end


function OnPressSelectMegicTipMode( self )
	XCLOG("self:getTag()"..self:getTag())
	local index = tonumber(self:getTag())

	if CurrentSelectedMagicTipKey~=nil then
		XCLOG( "CurrentSelectedMagicTipKey : " .. CurrentSelectedMagicTipKey )
		if CurrentSelectedMagicTipKey==index then
			--选中相同的附灵不做操作
			return
		else
			--切换当前按钮为选中状态，把上一个选中按钮变成未选中状态
			MagicTipSelectedImages[CurrentSelectedMagicTipKey]:setHide(true)
			MagicTipUnselectedImages[CurrentSelectedMagicTipKey]:setHide(false)

			MagicTipSelectedImages[index]:setHide(false)
			MagicTipUnselectedImages[index]:setHide(true)
			CurrentSelectedMagicTipKey = index
		end
	else
		CurrentSelectedMagicTipKey = index
		MagicTipSelectedImages[index]:setHide(false)
		MagicTipUnselectedImages[index]:setHide(true)
	end

	XCLOG("EquipedMagicTips[index]:"..json4lua_encode(EquipedMagicTips[index]))
	CreateMagicTipInfomation(EquipedMagicTips[index])

	for key,value in pairs(ParticleViewTable) do
		if value.magic == EquipedMagicTips[index].magic then
			value.container:setHide(false)
		else
			if value.container~=nil then
				value.container:setHide(true)
			end
			
		end
	end

	UpdateRoleViewParticleView( EquipedMagicTips[index].magic )
end

function GetEquipMagicTip( )
	XCLOG( "Enter GetEquipMagicTip")
	local magicTab = {}
	local isInsert = true
	for key,value in pairs(EquipData) do
		isInsert = true
		if value.magic~=nil and value.magic > 0 then
			XCLOG( "value.magic : " .. value.magic )
			
			for i,j in pairs(magicTab) do
				XCLOG( "Enter GetEquipMagicTip 1")
				XCLOG( "j.magic : " .. j.magic )
				if j.magic == value.magic then
					XCLOG( "Enter GetEquipMagicTip 2")
					isInsert = false
					j.count = j.count + 1
				end
			end
			XCLOG( "Enter GetEquipMagicTip 3")
			local sortJson = DataCenterGetUserArchiveObjectString("item_base&&"..value.magic.."&&sortId")
			if sortJson ~= nil then
				XCLOG( "Enter GetEquipMagicTip 4")
				if isInsert then
					local sortId = json4lua_decode(sortJson)
				    local x = {}
				    x.id = sortId
				    x.magic = value.magic
				    x.count = 1
					table.insert(magicTab , x)
				end
			end
		end
	end
	sortFunc = function(a,b) return b.id<a.id end
	table.sort( magicTab, sortFunc )

	return magicTab
end

function GetMegicTipName( id )
	local nameJson = DataCenterGetUserArchiveObjectString("item_magic&&"..id.."&&magicName")
	if nameJson ~= nil then
		return json4lua_decode(nameJson)
	end
end

function SearchColorBymMagicTip( id )
	local Json = DataCenterGetUserArchiveObjectString("item_base&&"..id.."&&color")
	if Json == nil then
		return
	end
	local color = json4lua_decode(Json)

	if color == 1 then
		return "png/ui/windows/HeroFullInfoWindow/green.png" , "png/ui/windows/HeroFullInfoWindow/green_on.png"
	elseif color == 2 then
		return "png/ui/windows/HeroFullInfoWindow/blue.png" , "png/ui/windows/HeroFullInfoWindow/blue_on.png"
	elseif color == 3 then
		return "png/ui/windows/HeroFullInfoWindow/purse.png" , "png/ui/windows/HeroFullInfoWindow/purse_on.png"
	elseif color == 4 then
		return "png/ui/windows/HeroFullInfoWindow/orenge.png" , "png/ui/windows/HeroFullInfoWindow/orenge_on.png"
	end
end


--人物添加附灵效果
function AddMegicEffects()
	local  superView = MainWindow_MainPart_MagicTipDetailInfoView_HeroStandView
	local effectTable = GetmagicEffectsData()
	for key , value in pairs(effectTable) do
		
	end
end
function GetUserMegicTipData()
	local magicTab = {}
	for equipKey,equipValue in pairs(EquipData) do
		if equipValue.magic > 0 then
			table.insert(magicTab , equipValue.magic)
		end
	end
	return magicTab
end
function GetmagicEffectsData()
	local effectTab = {}
	local aTab = GetUserMegicTipData()
	for key , value in pairs(aTab) do 
		local effectJson = DataCenterGetUserArchiveObjectString("item_magic&&"..value.."&&fx")
		if effectJson ~= nil then 
			local effectData = json4lua_decode(effectJson)
			table.insert(effectTab , effectData)
		end
	end
	return effectTab
end



EquipMegicTipLabel = {}
EquipMegicTipInfoRichText = {}
--添加灵符效果文本
function CreateMagicTipInfomation( tab )
	EquipMegicTipLabel[1] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip2Megic
	EquipMegicTipLabel[2] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip4Megic
	EquipMegicTipLabel[3] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip5Megic
	EquipMegicTipInfoRichText[1] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip2MegicInfo
	EquipMegicTipInfoRichText[2] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip4MegicInfo
	EquipMegicTipInfoRichText[3] = MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_Equip5MegicInfo

	local name = GetMegicTipName( tab.magic )
	MainWindow_MainPart_MagicTipDetailInfoView_MagicTipDetailInfo_title:setText(GetMultiLang2("ml_HeroFullInfoWindow&&magic_suit",2,name,tab.count))
	
	local textTab = GetEffectText( tab.magic )
	XCLOG("EquipedMagicTips[1].magic:"..tab.count)
	
	local color = {}
	color[1] = "FFFFFFFF"
	color[2] = "FFFFFFFF"
	color[3] = "FFFFFFFF"
	if tab.count == 5 then
		EquipMegicTipLabel[3]:setColor("FF55C72D")
		EquipMegicTipLabel[2]:setColor("FF55C72D")
		EquipMegicTipLabel[1]:setColor("FF55C72D")
		color[1] = "FF55C72D"
		color[2] = "FF55C72D"
		color[3] = "FF55C72D"
	else
		if tab.count == 4 then
			EquipMegicTipLabel[3]:setColor("FFFFFFFF")
			EquipMegicTipLabel[2]:setColor("FF55C72D")
			EquipMegicTipLabel[1]:setColor("FF55C72D")
			color[1] = "FF55C72D"
			color[2] = "FF55C72D"
			color[3] = "FFFFFFFF"
		else
			if tab.count == 3 or tab.count == 2 then
				EquipMegicTipLabel[3]:setColor("FFFFFFFF")
				EquipMegicTipLabel[2]:setColor("FFFFFFFF")
				EquipMegicTipLabel[1]:setColor("FF55C72D")
				color[1] = "FF55C72D"
				color[2] = "FFFFFFFF"
				color[3] = "FFFFFFFF"
			else
				EquipMegicTipLabel[3]:setColor("FFFFFFFF")
				EquipMegicTipLabel[2]:setColor("FFFFFFFF")
				EquipMegicTipLabel[1]:setColor("FFFFFFFF")
				color[1] = "FFFFFFFF"
				color[2] = "FFFFFFFF"
				color[3] = "FFFFFFFF"
			end
		end

	end
	for i=1,3 do
		EquipMegicTipInfoRichText[i]:rtClear()
    	local tmpH = EquipMegicTipInfoRichText[i]:rtAppendText( textTab[i], "Default-18", 18, color[i], "" )
    	EquipMegicTipInfoRichText[i]:setSize(EquipMegicTipInfoRichText[i]:getWidth() , tmpH)
	end
end
-- function GetMegicTipText( )
-- 	if EquipedMagicTips == nil then
-- 		EquipedMagicTips = GetEquipMagicTip()
-- 	end
-- 	--local magicId = EquipedMagicTips[1].magic
-- 	for key , value in pairs(EquipedMagicTips) do
-- 		local tab = {}
-- 		tab.id = value.megic
-- 		tab.text = GetEffectText( value.megic )
-- 	end

-- end

function GetEffectText( magicId )
	local text = {}
	local magicJson1 = DataCenterGetUserArchiveObjectString("item_magic&&"..magicId.."&&addition2")
	if magicJson1 == nil then
		return
	end
	local magic2Tab = json4lua_decode(magicJson1)
	text[1] = ""
	for key , value in pairs(magic2Tab) do
		text[1] = text[1] .." ".. GetAttribAllInfo(value[1] , value[2])
	end
	XCLOG("文本1："..text[1])


	local magicJson2 = DataCenterGetUserArchiveObjectString("item_magic&&"..magicId.."&&addition4")
	if magicJson2 == nil then
		return
	end
	local magic4Tab = json4lua_decode(magicJson2)
	text[2] = ""
	for key , value in pairs(magic4Tab) do
		text[2] = text[2].." " .. GetAttribAllInfo(value[1] , value[2])
	end
	XCLOG("文本2："..text[2])



	local magicJson3 = DataCenterGetUserArchiveObjectString("item_magic&&"..magicId.."&&addition5")
	if magicJson3 == nil then
		return
	end
	local magic5Tab = json4lua_decode(magicJson3)
	text[3] = ""
	for key , value in pairs(magic5Tab) do
		text[3] = text[3] .." ".. GetAttribAllInfo(value[1] , value[2])
	end
	XCLOG("文本3："..text[3])
	return text
end

function ShowParticalView( )
	for key,value in pairs(ParticleViewTable) do
		if value.container ~= nil then
			value.container:setHide(false)
		end
	end
end

--没有装备不显示附灵按钮
function IsDoMagicTipViewShow( )
	XCLOG( "ENter IsDoMagicTipViewShow ")
	local isHaveEquip = false
	if EquipData~=nil then
		for key, value in pairs(EquipData) do
			XCLOG( "IsDoMagicTipViewShow EquipData value : " .. json4lua_encode(value))
			isHaveEquip = true
			break
		end
	end

	return isHaveEquip
end

--没有达到开启附灵的等级，提示等级不足
function IsReachDoMagicTip(  )
	local isReach = false

	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	local currPlayerLevel = json4lua_decode( json )
	local requiredLevel = GetGlobalSettingsValueByKey("requireLevelMagic")

	if currPlayerLevel>=requiredLevel then
		isReach = true
	end

	return isReach
end

--达到附灵等级，且有装备，但是没有附灵，提示去附灵界面，确定跳转到装备界面
function GoToDoMagicTip()

end

--  ***************************
--  tip按钮事件
--  ***************************
function OnShowMessageButtonPressed( self )
	XCLOG("XXXXXXXXXXXXXXXXXX")
	local heroId = self:getTag()
	local src = GetHeroHeaderSrcByHeroId( heroId )
	local name = GetHeroNameByHeroId( heroId )
	local desc = GetHeroDescription( heroId )
	XCLOG("OnShowMessageButtonPressed ,,,,, 1")
	local talen = GetDataCenterInfoTool("card_base&&"..heroId,"talent")
	XCLOG("OnShowMessageButtonPressed ,,,,, 2:" .. talen)
	local color = GetCardColorByTalent( talen )
	XCLOG("color:"..tostring(color))
	local cid = GetDataCenterInfoTool("card_base&&"..heroId,"cid")
	local isHave = checkHeroByCardId(cid)
	ShowToolTip1(MainWindow,self,src,name,desc,self:getX(),self:getY()+self:getHeight()/4,color, isHave)
end

function OnShowMessageButtonPressed2( self )
	XCLOG("YYYYYYYYYYYYYYYYYY")
	-- QUALITY_COLORS = {}
	-- QUALITY_COLORS[1] = FONT_COLOR_GREEN
	-- QUALITY_COLORS[2] = FONT_COLOR_BLUE
	-- QUALITY_COLORS[3] = FONT_COLOR_PURPLE
	-- QUALITY_COLORS[4] = FONT_COLOR_ORANGE
    local heroId = self:getTag()
    XCLOG("物品Id:"..heroId)
    local src = GetItemImageByID( heroId )
    local name = GetDataCenterInfoTool("item_base&&"..heroId , "name")
    local desc = GetItemDescription(heroId)
    local talen = GetDataCenterInfoTool("item_base&&"..heroId,"color")
    local color = QUALITY_COLORS[talen]
    local isHave = IsFateEquipAvailable(heroId)
    ShowToolTip1(MainWindow,self,src,name,desc,self:getX(),self:getY()+self:getHeight()/4,color , isHave)
end


--  ***************************
--  tip显示
--  ***************************
TipView   = nil
TipIcon   = nil
TipTitle  = nil
TipDes    = nil
TipBg     = nil
TipBar    = nil
TipBarLabel = nil
NotHave = 1 --未获得
OnEquip = 2 --已装备
NotEquip = 3 --未装备但是已经获得该装备
OnFront = 4 --已上阵
NotFront = 5 --未上阵但是已经获得该武侠
--parrentView,约定为当前group的MainWindow
--targetView,点击的button对象
--iconURL，item资源地址
function ShowToolTip1(parrentView, targetView, iconURL, name, des, xOffset, yOffset , color , IsHave)
    local textHeight = 0
    if xOffset == nil then
        xOffset = 0
    end
    if yOffset == nil then
        yOffset = 0
    end
    if TipView == nil then
        TipView = AddView(parrentView, "tipView", 0, 0, 264, 191, false, false)
        TipBg = AddImageView(TipView, "bg", 0, 0, 264, 191, false, false, false, "png/ui/windows/HeroFullInfoWindow/item_bg.png")
        AddImageView(TipView, "rewardBg", 20, 10, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
        TipIcon = AddImageView(TipView, "bg", 24, 14, 57, 57, false, false, false, iconURL)
        TipTitle = AddLabelView( TipView, "name", 95, 35, 100, 20, AlignLeft,"Default-20", 20, color, false, name )
        TipDes = AddRichTextView( TipView, "des", 20, 83, 230, 0, true,"Default-20", 20, "ffffffff", false, des )
        TipDes:rtClear()
        textHeight = TipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes:setSize(TipDes:getWidth(), textHeight)
        thisGroup:RetainImage("png/ui/windows/HeroFullInfoWindow/greenn_bar.png")
        thisGroup:RetainImage("png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        if IsHave == NotHave then
        	TipBar = AddImageView(TipView, "rewardBg2", 7, 0, 249, 25, false, false, false, "png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel = AddLabelView( TipView, "get", 7, 35, 249, 25, AlignCenter,"Default-20", 20, FFFFFFFF, false, GetMultiLang("ml_HeroFullInfoWindow&&tip_not_have") )
        elseif IsHave == OnEquip then
        	TipBar = AddImageView(TipView, "rewardBg2", 7, 0, 249, 25, false, false, false, "png/ui/windows/HeroFullInfoWindow/greenn_bar.png")
        	TipBarLabel = AddLabelView( TipView, "get", 7, 35, 249, 25, AlignCenter,"Default-20", 20, FFFFFFFF, false, GetMultiLang("ml_HeroFullInfoWindow&&tip_not_on_equip") )
        elseif IsHave == NotEquip then
        	TipBar = AddImageView(TipView, "rewardBg2", 7, 0, 249, 25, false, false, false, "png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel = AddLabelView( TipView, "get", 7, 35, 249, 25, AlignCenter,"Default-20", 20, FFFFFFFF, false, GetMultiLang("ml_HeroFullInfoWindow&&tip_not_equip") )
        elseif IsHave == OnFront then
        	TipBar = AddImageView(TipView, "rewardBg2", 7, 0, 249, 25, false, false, false, "png/ui/windows/HeroFullInfoWindow/greenn_bar.png")
        	TipBarLabel = AddLabelView( TipView, "get", 7, 35, 249, 25, AlignCenter,"Default-20", 20, FFFFFFFF, false, GetMultiLang("ml_HeroFullInfoWindow&&tip_not_on_front") )
        elseif IsHave == NotFront then
        	TipBar = AddImageView(TipView, "rewardBg2", 7, 0, 249, 25, false, false, false, "png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel = AddLabelView( TipView, "get", 7, 35, 249, 25, AlignCenter,"Default-20", 20, FFFFFFFF, false, GetMultiLang("ml_HeroFullInfoWindow&&tip_not_front") )
        end
    else
        TipView:setHide(false)
        thisGroup:RetainImage(iconURL)
        TipIcon:setImage(iconURL)
        TipTitle:setText(name)
        TipTitle:setColor(color)
        TipDes:setText(des)
        TipDes:rtClear()
        textHeight = TipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes:setSize(TipDes:getWidth(), textHeight)
        if IsHave == NotHave then
        	TipBar:setImage("png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel:setText(GetMultiLang("ml_HeroFullInfoWindow&&tip_not_have"))
        elseif IsHave == OnEquip then
        	TipBar:setImage("png/ui/windows/HeroFullInfoWindow/greenn_bar.png")
        	TipBarLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&tip_not_on_equip"))
        elseif IsHave == NotEquip then
        	TipBar:setImage("png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&tip_not_equip"))
        elseif IsHave == OnFront then
        	TipBar:setImage("png/ui/windows/HeroFullInfoWindow/greenn_bar.png")
        	TipBarLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&tip_not_on_front"))
        elseif IsHave == NotFront then
        	TipBar:setImage("png/ui/windows/HeroFullInfoWindow/gray_bar.png")
        	TipBarLabel:setText( GetMultiLang("ml_HeroFullInfoWindow&&tip_not_front"))
        end
    end
    TipDes:rtSetCenter(true)
    TipView:setSize(264, textHeight + 130)
    TipBg:setSize(264, textHeight + 130)
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(targetView)
    local tipx, tipy, tipw, tiph, tipcx, tipcy = GetTargetPos(parrentView)
    local tipPosX = tx + (tw - TipView:getWidth())/2 - tipx
    if tipPosX <= 0 then
        tipPosX = 10
    elseif tipPosX + TipView:getWidth() >= tipw then
        tipPosX = tipw - TipView:getWidth() - 5
    end
    TipBar:setY(textHeight+90)
    TipBarLabel:setY(textHeight+90)
    TipView:setPosition(tipPosX + xOffset, ty - TipView:getHeight() - 15 - tipy + yOffset)
    
    targetView:setEndTouchScript("HideToolTip")
end

function HideToolTip()
    if TipView ~= nil then
        TipView:setHide(true)
    end
end


Skill_Quality_Name = {}
function InitSkillQualityName()
    Skill_Quality_Name[1] = "D"
    Skill_Quality_Name[2] = "C"
    Skill_Quality_Name[3] = "B"
    Skill_Quality_Name[4] = "A"
    Skill_Quality_Name[5] = "S"
    Skill_Quality_Name[6] = "S+"
    Skill_Quality_Name[7] = "S++"
 end 
Hero_Type_Text = {}
function InitHeroTypeText( )
    Hero_Type_Text[1] = GetMultiLang("ml_BookWindow&&hero_type_1")
    Hero_Type_Text[2] = GetMultiLang("ml_BookWindow&&hero_type_2")
    Hero_Type_Text[3] = GetMultiLang("ml_BookWindow&&hero_type_3")
    Hero_Type_Text[4] = GetMultiLang("ml_BookWindow&&hero_type_4")
    Hero_Type_Text[5] = GetMultiLang("ml_BookWindow&&hero_type_5")
end

function GetHeroDescription( key )
    local data = GetDataCenterInfoTool("card_base", key)
    local desc = GetMultiLang2("ml_BookWindow&&heroInfo1",2, data.talent,Hero_Type_Text[data.HeroType])
    local skillBase = GetDataCenterInfoTool("skill_base", data.bigSkillId)
    XCLOG("leaderSkillBase :  " .. tostring(json4lua_encode(leaderSkillBase)))
    if (skillBase ~= nil) then
    	XCLOG("Skill_Quality_Name[skillBase.skill_quality] .... " .. tostring(Skill_Quality_Name[skillBase.skill_quality]))
    	XCLOG("desc .... " .. tostring(desc))
        desc = desc .. ", " .. GetMultiLang2("ml_BookWindow&&heroInfo2",2,Skill_Quality_Name[skillBase.skill_quality] , GetDataCenterInfoTool("card_cid_2_id", data.cid .. "&&getWay"))
    end
    XCLOG("GetHeroDescription desc ... " .. desc)
    return desc
end

function GetItemDescription( key )
   local desc1 = GetDataCenterInfoTool("item_base&&"..key , "desc1")
   local desc2 = GetDataCenterInfoTool("item_base&&"..key , "desc2")
   if desc1 == nil then
   		return
   end
   if desc2 == nil then
   		return
   end
   return desc1.." ; "..desc2
end

-------------------------------------------------
--新添加灵兽相关逻辑
-------------------------------------------------

function UpdateCleverAnimalData()

    if (HeroInfo.lingshou == nil) then
        HeroInfo.lingshou = {0}
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroInfo.id, json4lua_encode(HeroInfo))
    end

    UserCleverAnimalData = GetDataCenterInfoTool("UserArchive&&user_lingshou")
    XCLOG("UserCleverAnimalData..." .. json4lua_encode(UserCleverAnimalData))
    if (UserCleverAnimalData == nil) then
        UserCleverAnimalData = {}
    end
end

function UpdateFriendCleverAnimalData()
	local jsonStr = DataCenterGetObjectStringFromTmpDataBase("user_lingshou")

	XCLOG("OK SHOW UpdateFriendCleverAnimalData() " .. tostring(jsonStr))
    XCLOG("OK SHOW UpdateFriendCleverAnimalData()  "..json4lua_encode(HeroInfo.lingshou))
    local userLingshou = {}
    if jsonStr ~= nil then
    	userLingshou = json4lua_decode(jsonStr)
    else
    	userLingshou = {}
    end

    jsonStr = DataCenterGetObjectStringFromTmpDataBase("user_formation")
    local formation = json4lua_decode(jsonStr)
    local index = 0
    for i,v in ipairs(formation.data[formation.currId + 1]) do
    	if v == tonumber(HeroInfo.id) then
    		index = i
    	end
    end
    XCLOG("OK SHOW UpdateFriendCleverAnimalData() userLingshou  "..tostring(json4lua_encode(userLingshou)))
    if userLingshou ~= nil  then
    	for k,v in pairs(userLingshou) do
	    	if v.ownerId == index then
	    		AddFriendCleverAnimal(k)
	    	end
	    end
    end
    
    XCLOG("OK SHOW UpdateFriendCleverAnimalData()  "..tostring(jsonStr))
    -- AddFriendCleverAnimal(HeroInfo.lingshou[1])
end

function UpdateCleverAnimalView()
    CleanAnimal()
    local animal = HeroInfo.lingshou
    if animal == nil then
    	AddOneCleverAnimal(nil)
    else
    	AddOneCleverAnimal(animal[1])
    end
end

function CleanAnimal()
    AnimalImage:setImage("")
end

function AddOneCleverAnimal(key)
    XCLOG("AddOneCleverAnimal " .. tostring(key))
    local equipWidth = 74
    local equipHeight = 74

    if (key ~= 0 and key ~= nil) then
        local data = UserCleverAnimalData[tostring(key)]
        local itemBase = GetDataCenterInfoTool("item_base", data.itemId)
        local iconUrl = GetItemImageByID(itemBase.id)
        XCLOG("iconUrl :   " .. iconUrl)
        thisGroup:RetainImage(iconUrl)
        AnimalImage:setImage(iconUrl)
    end
end

function AddFriendCleverAnimal(key)
	local equipWidth = 74
    local equipHeight = 74
    if (key ~= 0 and key ~= nil) then
        local itemIdJson = DataCenterGetObjectStringFromTmpDataBase("user_lingshou&&"..key.."&&itemId")
        local itemId = json4lua_decode(itemIdJson)
        local itemBase = GetDataCenterInfoTool("item_base", itemId)
        local iconUrl = GetItemImageByID(itemBase.id)
        XCLOG("iconUrl :   " .. iconUrl)
        thisGroup:RetainImage(iconUrl)
        AnimalImage:setImage(iconUrl)
    end
end

function CheckShowCleverAnimalView()
	MainWindow_MainPart_CleverAnimalView:setHide(true)
	if IsHideLingShou() == true then
    	local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&lingshouRequireLevel");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            return
        end
    	MainWindow_MainPart_CleverAnimalView:setHide(false)
    end
end

function OpenHeroAwake()
	if IsFriendHero == false then
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( HeroInfo.id )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_SEND_CARDID, bis, "HeroAwakenWindow",true)
	    ShowWindowByName("HeroAwakenWindow",true)
	end
end
