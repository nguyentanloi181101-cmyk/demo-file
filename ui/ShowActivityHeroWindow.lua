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
ActivityID = nil
ActivityConfigData = nil
CardBaseData = nil
ProfileData = nil
RoleView = nil
StandingAniPlayCount = 0
FlagIndex = 1
GetHeroType = "1"         --1表示召唤途径获得

FONT_TYPE = "Default-20"
FONT_SIZE = 20
HeroItemWidth = 105
HeroItemHeight = 105
ListHasRendered = false
LastIndex = 1
HeroViewTable = {}
ImageTable = {}
CurrentHeroColor = ""
CurChannel = ""

CardElementTypeWordSrcs = {}
CardElementTypeWordSrcs[1] = "png/ui/words/word_huo.png"
CardElementTypeWordSrcs[2] = "png/ui/words/word_shui.png"
CardElementTypeWordSrcs[3] = "png/ui/words/word_lei.png"
CardElementTypeWordSrcs[4] = "png/ui/words/word_guang.png"
CardElementTypeWordSrcs[5] = "png/ui/words/word_an.png"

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    InitImgResource()
    ConfigActivityData()
    ConfigWindowStatus()
    InitProfileInfo()
    PlayParticle()
    StoneTimerEnableTimer(ActionMainTimer)
end

function onHide()
    ClearWindow()
end

function onLoad()
    thisGroup:addListener("NetWork")

	GeneralInitialization()
    InitViewTarget()
    ActionParserInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        ListHasRendered = false
        HeroList:deleteAllSubView()
        HeroViewTable = {}
        ImageTable = {}
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function InitViewTarget()
    ProfileBgView       = MainWindow_ProfileBgView
    ProfileBg           = MainWindow_ProfileBgView_ProfileBg
    ParticleSmoke       = MainWindow_UpgradeBgCloudView:addControl("ParticleView")
    ParticleSmoke:setTag("pv")
    ParticleSmoke:setPosition(320, 180)
    GetHeroButton       = MainWindow_GetHeroButtonText
    GetHeroHint         = MainWindow_GetHeroHint
    ActivityTime        = MainWindow_ActivityTime
    QualityBg           = MainWindow_QualityBg
    ElementIcon         = MainWindow_ElementIcon
    HeroName            = MainWindow_HeroName
    HeroStarView        = MainWindow_HeroStarView
    InitAttr            = MainWindow_HeroBaseInfoView_InitAttr
    TalentValue         = MainWindow_HeroBaseInfoView_TalentValue
    GrowTitle           = MainWindow_HeroBaseInfoView_GrowTitle
    HpTitle             = MainWindow_HeroBaseInfoView_HpTitle
    HpValue             = MainWindow_HeroBaseInfoView_HpValue
    HpGrowValue         = MainWindow_HeroBaseInfoView_HpGrowValue
    AttackTitle         = MainWindow_HeroBaseInfoView_AttackTitle
    AttackValue         = MainWindow_HeroBaseInfoView_AttackValue
    AttackGrowValue     = MainWindow_HeroBaseInfoView_AttackGrowValue
    DefTitle            = MainWindow_HeroBaseInfoView_DefTitle
    DefValue            = MainWindow_HeroBaseInfoView_DefValue
    DefGrowValue        = MainWindow_HeroBaseInfoView_DefGrowValue
    RecTitle            = MainWindow_HeroBaseInfoView_RecTitle
    RecValue            = MainWindow_HeroBaseInfoView_RecValue
    RecGrowValue        = MainWindow_HeroBaseInfoView_RecGrowValue
    SpeedTitle          = MainWindow_HeroBaseInfoView_SpeedTitle
    SpeedValue          = MainWindow_HeroBaseInfoView_SpeedValue
    -- CritTitle = MainWindow_HeroBaseInfoView_CritTitle
    -- CritValue = MainWindow_HeroBaseInfoView_CritValue
    HateTitle           = MainWindow_HeroBaseInfoView_HateTitle
    HateValue           = MainWindow_HeroBaseInfoView_HateValue
    -- SkillQuality = MainWindow_HeroBaseInfoView_SkillQuality
    -- LeaderSkillInfo = MainWindow_HeroBaseInfoView_LeaderSkillInfo
    BigSkillName        = MainWindow_HeroBaseInfoView_BigSkillName
    BigSkillQuality     = MainWindow_HeroBaseInfoView_BigSkillQuality
    BigSkillInfo        = MainWindow_HeroBaseInfoView_BigSkillInfo
    HeroRoleStageView   = MainWindow_HeroRoleStageView
    HeroDesIcon         = MainWindow_HeroDesIcon
    HeroList            = MainWindow_HeroList
    HeroTypeBg          = MainWindow_HeroBaseInfoView_HeroTypeBg
    HeroTypeIcon        = MainWindow_HeroBaseInfoView_HeroTypeIcon
    HeroTypeName        = MainWindow_HeroBaseInfoView_HeroTypeName

    PriceView           = MainWindow_ShowPrizeView
    CurPriceLabel       = MainWindow_ShowPrizeView_ShowPricelabel
    OldPriceLabel       = MainWindow_ShowPrizeView_Pricelabel

    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_GREEN])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_BLUE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_PURPLE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_ORANGE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_RED])

    if IsYNPlatformChannel() then
        MainWindow_HeroBaseInfoView_InfoBg:setSize(230,410)
        HpValue:setX(75)
        AttackValue:setX(75)
        DefValue:setX(75)
        RecValue:setX(75)
        SpeedValue:setX(75)
        HateValue:setX(75)

        GrowTitle:setX(137)
        HpGrowValue:setX(137)
        AttackGrowValue:setX(137)
        DefGrowValue:setX(137)
        RecGrowValue:setX(137)
        BigSkillInfo:setSize(160,105)
    end
end

function InitImgResource()
    thisGroup:RetainDynamicImage("png/ui/frames/green_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_bg.png")
    thisGroup:RetainDynamicImage("png/ui/frames/green_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/blue_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/purple_frame.png")
    thisGroup:RetainDynamicImage("png/ui/frames/orange_frame.png")
    thisGroup:RetainDynamicImage("png/ui/icons/small_star_1.png")
    for i,currentType in ipairs(CARD_ELEMENT_DICT) do
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. currentType .. ".png")
    end
    for i,currentUrl in ipairs(ImageTable) do
        thisGroup:RetainDynamicImage(currentUrl)
    end
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
    StoneTimerDisableTimer(ActionMainTimer)
    if RoleView ~= nil then
        DeleteRole(HeroRoleStageView, RoleView)
        RoleView = nil
    end
    for i,currentBaseView in ipairs(HeroViewTable) do
        currentBaseView:enableBrightnessDecay(0.4)
    end
    LastIndex = 1
    HeroList:deleteAllSubView()
    HeroViewTable = {}
    HeroCost = {}
end

function PlayParticle()
    ParticleSmoke:setParticleAciton("UI-smoke")
    ParticleSmoke:setParticleLoop(-1)
end

function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
    ActivityTime:setText(ActivityConfigData.content)
    InitAttr:setText(GetMultiLang("ml_UpgradeHeroWindow&&init_attr"))
    GrowTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&grow_rate"))
    HpTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&hp"))
    AttackTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&attack"))
    DefTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&defense"))
    RecTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&recovery"))
    SpeedTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&speed"))
    -- CritTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&crite"))
    HateTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&hate"))
end

HeroCost = {}
HeroBuyCountTab  = {}
function InitProfileInfo()
    local heroIds = {}
    if ActivityConfigData.type == "32" then
        PriceView:setHide(false)
        for k,v in pairs(ActivityConfigData.rewards) do
            table.insert(heroIds,v.cardId) 

            local costTab = {}
            costTab.curCost = v.price
            costTab.showCost = v.price_show
            table.insert(HeroCost , costTab)

            local countTab = {}
            countTab.itemId = v.cardId
            countTab.count  = v.count
            table.insert(HeroBuyCountTab , countTab)
        end
        
    else
        PriceView:setHide(true)
        heroIds = ActivityConfigData.rewards[1].ids
    end
    
    if #heroIds >= 1 then
        HeroListRowY = 0
        HeroList:setHide(false)
        HeroDesIcon:setHide(true)
        --if ListHasRendered == false then
            HeroList:deleteAllSubView()
            for i,cardId in ipairs(heroIds) do
                renderHero(cardId, i)
            end
        --end
        ListHasRendered = true
    else
        HeroList:setHide(true)
        HeroDesIcon:setHide(false)
    end
    XCLOG("heroIds......"..tostring(json4lua_encode(heroIds)))

    for i,key in ipairs(heroIds) do
        FlagIndex = 1
        LastIndex = 1
        ConfigProfileInfo(key)
        break
    end
    HeroList:setSize(HeroList:getWidth(), HeroList:getHeight())
end

function CheckHeroBuyCount(allHero)
    XCLOG("allHero:"..json4lua_encode(allHero))

    local activityTab = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&"..ActivityID.."&&rewards")

    XCLOG("activityTab.."..tostring(json4lua_encode(activityTab)))

    if activityTab ~= nil then
        for buyHeroId,buyHeroCount in pairs(activityTab) do
            XCLOG("buyHeroId.."..buyHeroId)
            XCLOG("buyHeroCount.."..buyHeroCount)

            if tostring(allHero.itemId) == buyHeroId then
                if allHero.count <= buyHeroCount then
                    XCLOG("次数用完")
                    MainWindow_GetHeroButton:setTouchEnable(0)
                    MainWindow_UnTouchButtonImage:setHide(false)
                    return
                end
            end
        end
    end
    XCLOG("次数没用完")
    MainWindow_GetHeroButton:setTouchEnable(1)
    MainWindow_UnTouchButtonImage:setHide(true)
end

function renderHero(cardId, index)
    local currentCardBase = GetCardBaseInfoById( cardId )
    
    local elementType = "fire"
    local imageUrl = nil

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        imageUrl = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
    end
    table.insert(ImageTable,imageUrl)
    local baseview = AddView( HeroList, cardId, 0, HeroListRowY, HeroItemWidth, HeroItemHeight + 10, false, false )

    local maxLevel = 5
    if ActivityConfigData.type == "32" then
        maxLevel = currentCardBase.starLevel
    else
        maxLevel = currentCardBase.maxStarLevel
    end
    local bgUrl, frameUrl = GetCardFrameByQuality(currentCardBase.talent)
    local heroBG = AddImageView( baseview, "bg", 3, 3, 100, 100, false, false, false, bgUrl,true)
    if imageUrl ~= nil then
        local heroImage = AddImageView( baseview, "image", 4, 4, 97, 97, false, false, false, imageUrl,true)
    end

    local heroFrame = AddImageView( baseview, "frame", 0, 0, 105, 105, false, false, false, frameUrl,true)

    local typeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    local typeIcon = AddImageView( baseview, "type", 2, 2, 22, 22, false, false, false, typeUrl,true)
    
    local obj = {}
    obj.cardId = cardId
    obj.index = index
    local ClickButton = AddButtonView( baseview, json4lua_encode(obj), 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, "ffffffff", false)
    ClickButton:setDefaultClick(false)
    
    local HeroBottomView = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
    HeroBottomView:setEnable(false)

    local CurHeroStarLevelJson = DataCenterGetUserArchiveObjectString( "global_setting&&maxCardStarLevelInServer")
    local CurHeroStarLevel
    if CurHeroStarLevelJson == nil then
       CurHeroStarLevel = 5
    else
        CurHeroStarLevel = json4lua_decode(CurHeroStarLevelJson)
        CurHeroStarLevel = CurHeroStarLevel.value
    end

    local starUrl = ""
    local StarStartX = 0
    
    if maxLevel > CurHeroStarLevel then
        maxLevel = CurHeroStarLevel
    end

    if maxLevel < 6  then
       for i=1, maxLevel do
            starUrl = "png/ui/icons/small_star_1.png"
            AddImageView(HeroBottomView, i, StarStartX, 0, 18, 19, false, false, false, starUrl,true)
            StarStartX = StarStartX + 18
        end
    else
        for i=1,5 do
            starUrl = "png/ui/icons/small_star_1.png"
            AddImageView(HeroBottomView, i, StarStartX, 0, 22, 22, false, false, false, starUrl,true)
            StarStartX = StarStartX + 18
        end
    end
    
    local starwidth = StarStartX
    HeroBottomView:setSize(starwidth,19)
    HeroBottomView:setX( (HeroItemWidth - starwidth)/2 )
    
    table.insert(HeroViewTable,baseview)
    baseview:enableBrightnessDecay(0.4)
    
    HeroListRowY = HeroListRowY + HeroItemHeight + 8
end

function OnHeroItemClicked(self)
    local tag = self:getTag()
    local obj = json4lua_decode(tag)
    if obj.cardId == tostring(CardBaseData.id) then
        return
    end
    FlagIndex = obj.index
    HeroViewTable[LastIndex]:enableBrightnessDecay(0.4)
    LastIndex = obj.index
    ConfigProfileInfo(obj.cardId)
end

function ConfigProfileInfo(cardId)
    CardBaseData = GetCardBaseInfoById(cardId)
    if CardBaseData == nil then
        return
    end
    XCLOG("cardId.."..cardId)
    XCLOG("LastIndex.."..LastIndex)
    XCLOG("HeroViewTable.."..#HeroViewTable)
    XCLOG("ActivityConfigData.type.."..#ActivityConfigData.type)
    
    local activityTab = GetDataFromDataCenterByKey("UserArchive&&pay_activity")
    XCLOG("activityTab.."..json4lua_encode(activityTab))

    HeroViewTable[LastIndex]:disableBrightnessDecay()
    SetCostlabel( LastIndex )
    CheckHeroBuyCount(HeroBuyCountTab[ LastIndex ])

    if ActivityConfigData.type == "32" then
        XCLOG("ActivityID.."..ActivityID)
        GetHeroType = "3"
    else
        GetHeroType = ActivityConfigData.rewards[1].flags[FlagIndex]
        XCLOG("GetHeroType.."..GetHeroType)
    end
    ConfigWindowBg()
    ConfigProfileBg()
    ConfigHeroInfo()
    -- ConfigLeaderSkill()
    ConfigBigSkill()
    ConfigRoleView()
    RefreshTextInfo()
end

function SetCostlabel( pos )
    if pos == nil then
        pos = 1
    end
    XCLOG("POS.."..pos)
    XCLOG("HeroCost.."..tostring(json4lua_encode(HeroCost)))
    if #HeroCost == 0 then
        return
    end

    if HeroCost[pos].curCost == nil then
        XCLOG("现价为空")
    else
        CurPriceLabel:setText(HeroCost[pos].curCost)
    end
    if HeroCost[pos].showCost == nil then
        XCLOG("原价为空")
    else
        OldPriceLabel:setText(HeroCost[pos].showCost)
    end
    
    
end

function ConfigWindowBg()
    local talent        = GetCardBaseInfoById(CardBaseData.id, "talent")
    local bgUrl         = ""
    local frameUrl      = ""
    bgUrl, frameUrl, CurrentHeroColor = GetCardFrameByQuality(talent)
    MainWindow_TalentBg:setImage(BackgroundByQualityTable[CurrentHeroColor])
end

function ConfigProfileBg()
    local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(CardBaseData.resID))
    if profileJson ~= nil then
        ProfileData = json4lua_decode(profileJson)
    end
    local ImageSrc = "png/role/" .. RoleResIDFilter(CardBaseData.resID) .. "/portrait/" .. "1.png"
    thisGroup:RetainDynamicImage(ImageSrc)
    ProfileBg:setImage(ImageSrc)
    ProfileBg:setSize( ProfileData.width,ProfileData.height )
    ProfileBg:setX(ProfileData.x_offset)
    ProfileBg:setY( 840 - ProfileData.height)
    
    local desIconUrl = "png/ui/roleInfo/" .. ProfileData.charDescFile
    thisGroup:RetainDynamicImage(desIconUrl)
    HeroDesIcon:setImage(desIconUrl)
    HeroDesIcon:setSize(ProfileData.charDescWidth, ProfileData.charDescHeight)
    local channelId = getChannel()
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    if IsHideCardDesc() == true or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        HeroDesIcon:setHide(true)
    end
end

function ConfigHeroInfo()
    local elementType = CardBaseData.elementAttr
    local elementIconUrl = "png/ui/windows/ElementActivityWindow/element_icon_" .. CARD_ELEMENT_DICT[elementType] .. ".png"
    thisGroup:RetainDynamicImage(elementIconUrl)
    ElementIcon:setImage(elementIconUrl)
    
    local bgUrl, frameUrl, qualityType = GetCardFrameByQuality(CardBaseData.talent)
    local qualityBgUrl = "png/ui/windows/HeroFullInfoWindow/description_background_" .. qualityType .. ".png"
    thisGroup:RetainDynamicImage(qualityBgUrl)
    QualityBg:setImage(qualityBgUrl)
    HeroTypeBg:setImage(qualityBgUrl)
    XCLOG("CardBaseData:"..tostring(json4lua_encode(CardBaseData)))
    thisGroup:RetainDynamicImage(CardTypeIconSrcs[CardBaseData.HeroType])
    thisGroup:RetainDynamicImage(CardTypeWordSrcs[CardBaseData.HeroType])
    HeroTypeIcon:setImage(CardTypeIconSrcs[CardBaseData.HeroType])
    HeroTypeName:setImage(CardTypeWordSrcs[CardBaseData.HeroType])

    HeroName:setText(CardBaseData.name)
    HeroStarView:deleteAllSubView()


    local starX = 0
    local maxStarLevel = 5
    if ActivityConfigData.type == "32" then
        maxStarLevel = CardBaseData.starLevel
    else
        maxStarLevel = CardBaseData.maxStarLevel
    end
    if maxStarLevel < 6 then
        for i=1, maxStarLevel do
            AddImageView(HeroStarView, "star", starX, 0, 30, 35, false, false, false, "png/ui/windows/HeroFullInfoWindow/star_on.png",true)
            starX = starX + 30
        end
    else
        maxStarLevel = maxStarLevel - 5
        for i=1,5 do
            if i <= maxStarLevel then
                AddImageView(HeroStarView, "star", starX, -10, 40, 45, false, false, false, "png/ui/windows/HeroFullInfoWindow/star_on.png",true)
                starX = starX + 40
            else
                AddImageView(HeroStarView, "star", starX, 0, 30, 35, false, false, false, "png/ui/windows/HeroFullInfoWindow/star_on.png",true)
                starX = starX + 30
            end
        end
    end

    
    HeroStarView:setSize(starX,35)
    HeroStarView:setX(QualityBg:getX() + (QualityBg:getWidth() - HeroStarView:getWidth())/2)

    
    TalentValue:setText(CardBaseData.talent)
    HpValue:setText(CardBaseData.hp)
    HpGrowValue:setText(CardBaseData.hpGrow)
    AttackValue:setText(CardBaseData.attack)
    AttackGrowValue:setText(CardBaseData.attackGrow)
    DefValue:setText(CardBaseData.defense)
    DefGrowValue:setText(CardBaseData.defenseGrow)
    RecValue:setText(CardBaseData.resume)
    RecGrowValue:setText(CardBaseData.resumeGrow)
    SpeedValue:setText(CardBaseData.speed)
    -- CritValue:setText((CardBaseData.critRate)/10 .. "%")
    HateValue:setText(CardBaseData.InitHatred)
end

function ConfigLeaderSkill()
    local leaderSkillInfo = {}
    local memberCondition = {}
    local memberLength = 0
    LeaderSkillInfo:rtClear()
    local leaderSkillInfoStr = DataCenterGetUserArchiveObjectString( "skill_leader&&" .. CardBaseData.leaderSkillId)
    if leaderSkillInfoStr ~= nil then
        leaderSkillInfo = json4lua_decode( leaderSkillInfoStr )
        memberCondition = leaderSkillInfo.condition[2]
        memberLength = #memberCondition
        if memberCondition[1]==0 then
            LeaderSkillInfo:rtAppendText( GetMultiLang2("ml_ShowActivityHeroWindow&&leaderSkill_hint_1",1,memberLength) .. ",", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            LeaderSkillInfo:rtAppendText( leaderSkillInfo.desc, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
        else
            local typeUrl = ""
            for i=1, memberLength do
                typeUrl = CardElementTypeWordSrcs[memberCondition[i]]
                thisGroup:RetainDynamicImage(typeUrl)
                LeaderSkillInfo:rtAppendImage(typeUrl, 23,26)
            end
            LeaderSkillInfo:rtAppendText( GetMultiLang("ml_ShowActivityHeroWindow&&in_team") .. " ", FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
            LeaderSkillInfo:rtAppendText( leaderSkillInfo.desc, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
        end
        local qualityUrl = Skill_Quality_Icon_Srcs[leaderSkillInfo.skill_quality]
        thisGroup:RetainDynamicImage(qualityUrl)
        SkillQuality:setImage(qualityUrl)
    else
        LeaderSkillInfo:rtAppendText( GetMultiLang("ml_GeneralLang&&none_hint"), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    end
end

function ConfigBigSkill()
    BigSkillInfo:rtClear()
    local bigSkillInfo = {}
    local bigSkillInfoStr = DataCenterGetUserArchiveObjectString( "skill_base&&" .. CardBaseData.bigSkillId)
    if bigSkillInfoStr ~= nil then
        bigSkillInfo = json4lua_decode( bigSkillInfoStr )
        BigSkillName:setText(bigSkillInfo.name)
        local qualityUrl = Skill_Quality_Icon_Srcs[bigSkillInfo.skill_quality]
        thisGroup:RetainDynamicImage(qualityUrl)
        BigSkillQuality:setImage(qualityUrl)
        BigSkillInfo:rtAppendText( bigSkillInfo.desc, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    end
end

function ConfigRoleView()
    StandingAniPlayCount = 0
    if RoleView ~= nil then
        DeleteRole(HeroRoleStageView, RoleView)
        RoleView = nil
    end
    HeroRoleStageView:deleteAllSubView()
    RoleView = CreateRoleView(HeroRoleStageView, RoleResIDFilter(CardBaseData.resID), CardBaseData.name, false)
    RoleView.MainView:setPosition(-RoleView.FootPosX, -RoleView.FootPosY)
    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end

function StandingEnd()
    StandingAniPlayCount = StandingAniPlayCount + 1
    if (StandingAniPlayCount >= 2) then
        XCLOG("ShowRoleAction StandingEnd: ")
        ShowRoleAction(RoleView, kActionIDAttack)
        PlayRoleAction(RoleView, kActionIDAttack, kActionPlayModeOnce, -1, -1, nil, nil, AttackEnd)
    end
end

function AttackEnd()
    StandingAniPlayCount = 0
    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, StandingEnd)
end

function RefreshTextInfo()
    if GetHeroType == "1" then
        GetHeroButton:setText(GetMultiLang("ml_ShowActivityHeroWindow&&call_hero"))
        GetHeroHint:setText(GetMultiLang("ml_ShowActivityHeroWindow&&call_hint"))
    elseif GetHeroType == "2" then
    	GetHeroButton:setText(GetMultiLang("ml_ShowActivityHeroWindow&&soul_shop"))
        GetHeroHint:setText(GetMultiLang("ml_ShowActivityHeroWindow&&heroSoul_hint"))
    elseif GetHeroType == "3" then
        GetHeroButton:setText(GetMultiLang("ml_ShowActivityHeroWindow&&buy_hero"))
        GetHeroHint:setText(GetMultiLang("ml_ShowActivityHeroWindow&&buy_hint"))
    end
end

function OnGoBackButtonPressed( self )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnGetHero(self)
	local requireLevel  		= 0
	local PlayerLevel			= 0
	local playerInfoLevelJson 	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	if playerInfoLevelJson ~= nil then
   		PlayerLevel = json4lua_decode(playerInfoLevelJson)
   	end
    if GetHeroType == "1" then
        ShowWindowByName("CallHeroWindow",false)
    elseif GetHeroType == "2" then
    	requireLevel = GetGlobalSettingsValueByKey("requireLevelPieceShop")
        if PlayerLevel < requireLevel or GetIsForAppStoreReview()  == true   then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&soulShop_lock", 1, requireLevel), 2 )
        else
            ShowWindowByName("SoulShopWindow",true)
        end
    elseif GetHeroType == "3" then
        XCLOG("HeroCost.."..HeroCost[LastIndex].curCost)
        XCLOG("ActivityConfigData.."..json4lua_encode(ActivityConfigData))
        local cardId = ActivityConfigData.rewards[LastIndex].cardId

        local coin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
        if coin < ActivityConfigData.rewards[LastIndex].price then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, onPayBtnClicked, nil )
            return
        end
        local requestData = {}
        requestData[1] = "Activity.buyCardActivity"
        requestData[2] = {ActivityID , cardId}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "onBuyHeroCallBack", 1)
    end
end

function onPayBtnClicked( self )
    ShowWindowByName("RechargeWindow",true)
end

function onBuyHeroCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str.."..str..":"..ec)
    if ec == 0 then
        local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
        XCLOG("userCardJson:"..userCardJson)
        local userCard = {}
        if userCardJson ~= nil then
            userCard = json4lua_decode(userCardJson)
        end
        local tab = json4lua_decode(str)

        if tab.card == nil then
            --碎片
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tab.cardId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_CARDID, bis, "NewHeroIntroWindow")
        else
            --武侠
            userCard[tostring(tab.card.id)] = {}
            userCard[tostring(tab.card.id)].advLevel = 0
            userCard[tostring(tab.card.id)].bigSkillId = tab.card.bigSkillId
            userCard[tostring(tab.card.id)].cardId = tab.card.cardId
            userCard[tostring(tab.card.id)].data = nil
            userCard[tostring(tab.card.id)].equipment = {}
            userCard[tostring(tab.card.id)].equipment2 = {}
            userCard[tostring(tab.card.id)].extraAttr = nil
            userCard[tostring(tab.card.id)].id = tab.card.id
            userCard[tostring(tab.card.id)].profession = tab.card.profession
            userCard[tostring(tab.card.id)].sprit = nil
            userCard[tostring(tab.card.id)].xp  = 0

            XCLOG("newCard:"..json4lua_encode(userCard[tostring(tab.card.id)]))
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card",json4lua_encode(userCard))

            GetDataFromDataCenterByKey("UserArchive&&user_card&&"..tab.card.id)

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( tab.card.id )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "NewHeroIntroWindow")
        end
        ShowWindowByName("NewHeroIntroWindow",true)

        -- local tab1 = {}
        -- tab1[tostring(ActivityID)] = {}
        -- tab1[tostring(ActivityID)].rewards = {}
        -- DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(tab1))
        -- GetDataFromDataCenterByKey("UserArchive&&pay_activity")
    

        if GetDataFromDataCenterByKey("UserArchive&&pay_activity&&"..ActivityID) == nil then
            local aTab = {}
            aTab[tostring(ActivityID)] = {}
            aTab[tostring(ActivityID)].rewards = {}
            XCLOG("aTab......"..json4lua_encode(aTab))
            DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity",json4lua_encode(aTab))
            GetDataFromDataCenterByKey("UserArchive&&pay_activity")
        end

        local buyHeroTab = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&"..ActivityID.."&&rewards")
        if buyHeroTab == nil then
            buyHeroTab = {}
        end
        if buyHeroTab[tostring(tab.cardId)] == nil then
            buyHeroTab[tostring(tab.cardId)] = 1
        else
            buyHeroTab[tostring(tab.cardId)] = buyHeroTab[tostring(tab.cardId)] + 1
        end
        XCLOG("buyHeroTab..。。"..json4lua_encode(buyHeroTab))

        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity&&"..ActivityID.."&&rewards",json4lua_encode(buyHeroTab))

        CheckHeroBuyCount(HeroBuyCountTab[ LastIndex ])
        --HeroViewTable[LastIndex]:disableBrightnessDecay()
        --ShowMessage(MainWindow, "hint", nil, "购买成功。", nil,nil,nil,nil,false )
    else
        ShowErrorCodeMessage(ec)
    end
end
-- *************************************************
-- onEvent Functions
-- *************************************************

















