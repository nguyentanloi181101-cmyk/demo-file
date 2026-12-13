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
LeftPartView            = nil
RightPartView           = nil
LeftPartPositionX       = nil
RightPartPositionX      = nil
FazhenBig               = nil
FazhenSmall             = nil
UpgradeInfo             = nil
UpgradeInfo2            = nil
LeftMaterialStage       = nil
CenterMaterialStage     = nil
RightMaterialStage      = nil
LeftHeroStage           = nil
RightHeroStage          = nil
ScrollBtn1              = nil
ScrollBtn2              = nil
ScrollBtn3              = nil
scrollBtnTable          = {}
CoinLabel               = nil
ChoosedHero             = {}
ChoosedHeroBase         = {}
NextStageHeroBase       = {}
MaterialsData           = {}
RotateTimer             = nil
ButtonTimer             = nil
ButtonTimerFlag         = nil
MaterialStageTable      = nil
RoleViewTeam            = {}
HeroID                  = nil
UserItem                = {}
UserGem                 = {}
PlayerInfo              = {}
NeedCostSoul            = nil
IsLowDevice             = nil
CardStarLevelBase       = nil
HasStatusConfiged       = false
MaterialNotEnough       = false
SoulNotEnough           = false
LevelNotEnough          = false
UpgradeLevelLimit       = 0
LackMaterials           = nil
LackSoulCount           = nil
NeedCoins               = nil
VipRequired             = false
ProfessionType          = nil
GrowRatio               = nil
CheckMaxLevel           = false
VipRequireValue         = 0
VipReach3               = false
AllHeroWindowMode       = "UpgradeHeroWindow"
FONT_TYPE               = "Default-20"
FONT_SIZE               = 20
OpenSpecialWindow       = nil
CurrentHeroColor        = ""
UseSpecialMaterial      = 0
CurChannel              = nil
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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent(EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    InitGameBG()
    InitData()
    ConfigWindowStatus()
    GetGuideStep()
    AnimationOnShow()
    ConfigPlayerInfo()
    ConfigChoosedHeroInfo()
    ConfigMaterialInfo()
    ConfigHeroInfo()
    ConfigWindowBg()
    ConfigNextLevelHeroInfo()
    ConfigHeroView()
    ConfigMaterialView()
    ConfigSoulInfo()
    ConfigVipRequireInfo()
    StoneTimerEnableTimer(ActionMainTimer)
    ShowScrollingTip(GetMultiLang("ml_ScrollingTipLabel&&upgrade_hero"),SCROLLING_TIP_WINDOW)
    ConfigViewPos()
    MainWindow_SiillTip:setHide(true)
    initFeishengView()
end
function initFeishengView()
    local channelID = getChannel()
    if IsYNPlatformChannel() then
       MainWindow_RightPart_FeiShengSkill:setHide(true) 
    end
end

function onHide()
    ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
    CurChannel = getConfig("channel")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
    ActionParserInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SEND_HEROID then
        HeroID = is:readUTF8()
    elseif msgid == EVENT_UPGRADEHEROWINDOW_RETURN_MODE then
        if is:available() then
           AllHeroWindowMode = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        OpenSpecialWindow = is:readUTF8()

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
    end
end

function InitData()
    NeedCoins = 0
    LackMaterials = {}
    LackSoulCount = 0
    ParticleFXView:setHide(true)
end

function InitGameBG()
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function InitViewTarget()
    LeftPartView            = MainWindow_LeftPart
	RightPartView           = MainWindow_RightPart
    FazhenBig               = MainWindow_RightPart_UpgradeBgFazhenBig
    FazhenSmall             = MainWindow_RightPart_UpgradeBgFazhenSmall
    UpgradeInfo             = MainWindow_RightPart_HeroInfo_UpgradeInfo
    UpgradeInfo2            = MainWindow_RightPart_HeroInfo_UpgradeInfo2
    LeftMaterialStage       = MainWindow_RightPart_LeftMaterial
    CenterMaterialStage     = MainWindow_RightPart_CenterMaterial
    RightMaterialStage      = MainWindow_RightPart_RightMaterial
    LeftHeroStage           = MainWindow_RightPart_LeftHeroStage
    RightHeroStage          = MainWindow_RightPart_RightHeroStage
    ScrollBtn1              = MainWindow_RightPart_HeroInfo_ScrollBtn1
    ScrollBtn2              = MainWindow_RightPart_HeroInfo_ScrollBtn2
    ScrollBtn3              = MainWindow_RightPart_HeroInfo_ScrollBtn3
    scrollBtnTable          = {ScrollBtn1,ScrollBtn2,ScrollBtn3}
    MaterialStageTable      = {LeftMaterialStage,CenterMaterialStage,RightMaterialStage}
    CoinLabel               = MainWindow_RightPart_CoinLabel
    CoinIcon                = MainWindow_RightPart_CoinIcon
    LevelHintLabel          = MainWindow_RightPart_LevelHintLabel

    LevelTitle              = MainWindow_RightPart_HeroInfo_LevelTitle
    HpTitle                 = MainWindow_RightPart_HeroInfo_HpTitle
    DamageTitle             = MainWindow_RightPart_HeroInfo_DamageTitle
    DefenseTitle            = MainWindow_RightPart_HeroInfo_DefenseTitle
    RecoverTitle            = MainWindow_RightPart_HeroInfo_RecoverTitle
    SpeedTitle              = MainWindow_RightPart_HeroInfo_SpeedTitle
    CriticalTitle           = MainWindow_RightPart_HeroInfo_CriticalTitle
    DescriptionInfo         = MainWindow_LeftPart_DescriptionInfo
    UpgradeButton           = MainWindow_RightPart_UpgradeButton

    AgainstTitle            = MainWindow_RightPart_HeroInfo_AgainstTitle
    CurrentAgainst          = MainWindow_RightPart_HeroInfo_CurrentAgainst
    NextAgainst             = MainWindow_RightPart_HeroInfo_NextAgainst
    HitPointTitle           = MainWindow_RightPart_HeroInfo_HitPointTitle
    CurrentHitPoint         = MainWindow_RightPart_HeroInfo_CurrentHitPoint
    NextHitPoint            = MainWindow_RightPart_HeroInfo_NextHitPoint
    SideStepTitle           = MainWindow_RightPart_HeroInfo_SideStepTitle
    CurrentSideStep         = MainWindow_RightPart_HeroInfo_CurrentSideStep
    NextSideStep            = MainWindow_RightPart_HeroInfo_NextSideStep
    ZhenSkilNameLeft        = MainWindow_RightPart_FeiShengSkill_FeiShengSkillBeganLabel
    ZhenSkilButtonLeft      = MainWindow_RightPart_FeiShengSkill_FeiShengSkillBeganButton
    ZhenSkilNameRight       = MainWindow_RightPart_FeiShengSkill_FeiShengSkillEndLabel
    ZhenSkilButtonRight     = MainWindow_RightPart_FeiShengSkill_FeiShengSkillEndButton

    ParticleSmoke           = MainWindow_RightPart_UpgradeBgCloudView:addControl("ParticleView")
    ParticleSmoke:setTag("pv")
    ParticleSmoke:setPosition(320, 180)
    
    ParticleFXView          = MainWindow_RightPart_ParticleFX:addControl("ParticleView")
    ParticleFXView:setTag("pv")
    ParticleFXView:setSize(10, 10)
    ParticleFXView:setPosition(0, -30)
    ParticleFXView:setHide(true)
    MainWindow_FXVIEWLEFT:setRenderScaleY(1.5)
    MainWindow_FXVIEWLEFT:setRenderScaleX(1.5)
    MainWindow_FXVIEWRIGHT:setRenderScaleY(1.5)
    MainWindow_FXVIEWRIGHT:setRenderScaleX(1.5)
    IsLowDevice = lowDevicePerformance()

    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_GREEN])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_BLUE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_PURPLE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_ORANGE])
    thisGroup:RetainImage(BackgroundByQualityTable[CARD_QUALITY_TYPE_RED])

end

function ConfigWindowStatus()
    if HasStatusConfiged == false then
        LevelTitle:setText( GetMultiLang("ml_GeneralLang&&level") )
        HpTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&hp") )
        DamageTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&attack") )
        DefenseTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&defense") )
        RecoverTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&recovery") )
        SpeedTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&speed") )
        CriticalTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&crite") )
        UpgradeButton:setText( GetMultiLang("ml_UpgradeHeroWindow&&upgrade_hero") )
        AgainstTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&against") )
        HitPointTitle:setText( GetMultiLang("ml_UpgradeHeroWindow&&hitpoint") )
        SideStepTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&sidestep"))
        DescriptionInfo:setText(GetMultiLang("ml_HeroManagerWindow&&upgradeHeroBtn"))
        MainWindow_RightPart_SixStarFeisheng_FeiShengLabel:setText(GetMultiLang("ml_HeroManagerWindow&&SixStarFeiSheng"))
    end
    HasStatusConfiged = true
end

function ClearWindow()
    for i,currentStage in ipairs(MaterialStageTable) do
        if currentStage ~= nil then
            currentStage:deleteSubView("icon")
            currentStage:deleteSubView("name")
            currentStage:deleteSubView("count")
            currentStage:deleteSubView("needCount")
        end
    end
    
    for i,currentObject in ipairs(RoleViewTeam) do
        DeleteRoleStandByOnly(currentObject.parrentView, currentObject.roleView)
    end
    RoleViewTeam        = nil
    RoleViewTeam        = {}
    MaterialsData       = nil
    MaterialsData       = {}
    UserItem            = nil
    UserItem            = {}
    UserGem             = nil
    UserGem             = {}
    LackMaterials       = nil
    LackMaterials       = {}
    StoneTimerDisableTimer(ActionMainTimer)
    MaterialNotEnough   = false
    SoulNotEnough       = false
    LevelNotEnough      = false
    VipRequired         = false
    NeedCoins           = nil
    LackMaterials       = nil
    LackSoulCount       = nil
    CheckMaxLevel       = false
    OpenSpecialWindow   = nil
    AllHeroWindowMode   = "UpgradeHeroWindow"

    if ParticleDelayID ~= nil then
        cancelViewAnimation(ParticleDelayID)
        ParticleDelayID = nil
    end
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()
    InitTimer()
    ParticleSmoke:setParticleAciton("UI-smoke")
    ParticleSmoke:setParticleLoop(-1)
    StartGuideMode()
end

function OnHideTweenComplete( ft, c, ud )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( AllHeroWindowMode )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
    
    if WaitingToGoBack==true then
        if (OpenSpecialWindow ~= nil) then
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( OpenSpecialWindow )
            bos:writeBool(true)
            bos:writeBool(true)
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
            
            thisGroup:setHide(true)
        else
            
            --返回武侠详情 显示各编辑按钮
            if (LastWindowName == "HeroFullInfoWindow") then
                sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)
            end
            sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
        end
    	WaitingToGoBack = false
    end
end

function showWindow(windowName,showBlack,addToStack)
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function InitTimer()
    if RotateTimer == nil then
        RotateTimer = thisGroup:StoneTimerRegisterCallBack("onRotateTimerCallBack", 0.03, true)
        StoneTimerEnableTimer(RotateTimer)
    end
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onRotateTimerCallBack(ft)
    FazhenBig:setAngle(FazhenBig:getAngle()-1)
    FazhenSmall:setAngle(FazhenSmall:getAngle()+2)
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            scrollBtnTable[i]:setHide(false)
        else
            scrollBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function ConfigChoosedHeroInfo()
    local ChoosedHeroJson = DataCenterGetCardUIAttrib(HeroID)
    ChoosedHero = json4lua_decode(ChoosedHeroJson)

    local ChoosedHeroBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. ChoosedHero.BASE_ID)
    ChoosedHeroBase = json4lua_decode(ChoosedHeroBaseJson)
    ProfessionType  = ChoosedHeroBase.HeroType
    
    local NextStageHeroBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. ChoosedHeroBase.advId)
    XCLOG("ChoosedHeroBase.advId: " .. ChoosedHeroBase.advId)

    NextStageHeroBase = json4lua_decode(NextStageHeroBaseJson)
    
    local GrowRatioJson = DataCenterGetUserArchiveObjectString("global_setting&&professionAddition&&value")
    XCLOG("lalalala GrowRatioJson: " .. tostring(GrowRatioJson))
    GrowRatio = json4lua_decode(GrowRatioJson)
    
    local cardStarLevelBaseJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. ChoosedHeroBase.starLevel)
    XCLOG("lalalala cardStarLevelBaseJson: " .. tostring(cardStarLevelBaseJson))
    CardStarLevelBase = json4lua_decode(cardStarLevelBaseJson)

    local talent        = GetCardBaseInfoById(ChoosedHero.BASE_ID, "talent")
    local bgUrl         = ""
    local frameUrl      = ""
    bgUrl, frameUrl, CurrentHeroColor = GetCardFrameByQuality(talent)
end

function ConfigWindowBg()
    MainWindow_QualityBg:setImage(BackgroundByQualityTable[CurrentHeroColor])
end

function GetItemBaseById( id )
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    XCLOG("lalalala itemBaseJson" .. tostring(itemBaseJson))
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function ConfigMaterialInfo()
    --当前拥有的item
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
    if UserItem == nil then
        UserItem = {}
    end
    
    local UserGemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if UserGemJson ~= nil then
        UserGem = json4lua_decode(UserGemJson)
    end
    if UserGem == nil then
        UserGem = {}
    end

    -- --升级所需材料
    -- MaterialsData = {}
    -- local index = 1
    -- local ownCount = 0
    -- local pieceEnough = false
    -- local advMaterials2 = ChoosedHeroBase.advMaterial2
    -- for key in pairs(advMaterials2) do
    --     table.insert(MaterialsData,advMaterials2[key])
    --     MaterialsData[index].sortId = tonumber(key)
    --     index = index + 1
    --     if string.len(key) == 6 then
    --         ownCount = GetItemCountByBaseID(key)
    --         XCLOG("ConfigMaterialInfo ownCount: " .. ownCount)
    --         XCLOG("ConfigMaterialInfo needCount: " .. advMaterials2[key].value)
    --         if ownCount >= advMaterials2[key].value then
    --             pieceEnough = true
    --             UseSpecialMaterial = 1
    --         else
    --             pieceEnough = false
    --         end
    --     end
    -- end
    
    -- if pieceEnough == false then
    --     UseSpecialMaterial = 0
    --     index = 1
    --     MaterialsData = {}
    --     local advMaterials = ChoosedHeroBase.advMaterial
    --     for key in pairs(advMaterials) do
    --         table.insert(MaterialsData,advMaterials[key])
    --         MaterialsData[index].sortId = tonumber(key)
    --         index = index + 1
    --     end
    -- end
    -- table.sort(MaterialsData,SortMaterialsByID)

    --升级所需材料
    MaterialsData = {}
    local materialsData1 = {}
    local index = 1
    local ownCount = 0
    local pieceEnough = false
    local advMaterials = ChoosedHeroBase.advMaterial
    UseSpecialMaterial = 0
    for key in pairs(advMaterials) do
        table.insert(materialsData1,advMaterials[key])
        materialsData1[index].sortId = tonumber(key)
        index = index + 1
        local itemType = GetItemBaseInfoById(key, "type")
        XCLOG("itemType @@@@@@@ is " .. key .. "   is " .. itemType);
        if itemType == kItemTypeCardPiece then
            ownCount = GetPieceCountByBaseID(key)
            XCLOG("ownCount @@@@@@@ is " .. key .. "   is " .. ownCount);
            if ownCount >= advMaterials[key].value then
                pieceEnough = true
            else
                pieceEnough = false
            end
        end
    end

    local materialsData2 = {}
    if pieceEnough == false then
        index = 1
        local advMaterials2 = ChoosedHeroBase.advMaterial2
        for key in pairs(advMaterials2) do
            table.insert(materialsData2,advMaterials2[key])
            materialsData2[index].sortId = tonumber(key)
            index = index + 1
            if string.len(key) == 6 then
                ownCount = GetItemCountByBaseID(key)
                if ownCount >= advMaterials2[key].value then
                    UseSpecialMaterial = 1
                end
            end
        end
    end

    if UseSpecialMaterial == 1 then
        MaterialsData = materialsData2;
    else
        MaterialsData = materialsData1;
    end
    table.sort(MaterialsData,SortMaterialsByID)
end

function SortMaterialsByID(a,b)
    return a.sortId < b.sortId
end

function ConfigHeroInfo()
    UpgradeLevelLimit = CardStarLevelBase.upgradeLevelLimt
    MainWindow_RightPart_HeroInfo_CurrentLevel:setText(ChoosedHero.LEVEL)

    MainWindow_RightPart_HeroInfo_CurrentHp:setText(roundNumber(ChoosedHero.HEALTH_POINT))
    MainWindow_RightPart_HeroInfo_CurrentDamage:setText(roundNumber(ChoosedHero.ATK_POINT))
    MainWindow_RightPart_HeroInfo_CurrentDefense:setText(roundNumber(ChoosedHero.DEF_POINT))
    MainWindow_RightPart_HeroInfo_CurrentRecover:setText(roundNumber(ChoosedHero.RECU_POINT))
    MainWindow_RightPart_HeroInfo_CurrentSpeed:setText(roundNumber(ChoosedHero.SPEED))
    MainWindow_RightPart_HeroInfo_CurrentCritical:setText(ChoosedHero.CRITICAL_RATE * 100 .. "%")
    CurrentAgainst:setText( ChoosedHero.AG_CRITICAL * 100 .. "%" )
    CurrentHitPoint:setText( ChoosedHero.HIT_POINT * 100 .. "%" )
    CurrentSideStep:setText( ChoosedHero.SIDESTEP * 100 .. "%" )

    UpgradeInfo:rtClear()
    UpgradeInfo:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&upgrade_hint_1"), FONT_TYPE, FONT_SIZE, FONT_COLOR_YELLOW, "" )
    UpgradeInfo:rtSetCenter(true)
    
    UpgradeInfo2:rtClear()
    UpgradeInfo2:rtAppendText( GetMultiLang("ml_UpgradeHeroWindow&&upgrade_hint_2"), FONT_TYPE, FONT_SIZE, FONT_COLOR_YELLOW, "" )
    UpgradeInfo2:rtSetCenter(true)
    
    if ChoosedHero.LEVEL < UpgradeLevelLimit then
        LevelNotEnough = true
        CoinIcon:setHide(true)
        CoinLabel:setHide(true)
        LevelHintLabel:setHide(false)
        LevelHintLabel:setText(GetMultiLang2("ml_UpgradeHeroWindow&&level_require",1,UpgradeLevelLimit))
    else
        CoinIcon:setHide(false)
        CoinLabel:setHide(false)
        LevelHintLabel:setHide(true)
    end
end

function ConfigNextLevelHeroInfo()
    local nextStarDataJson = DataCenterGetNextStageCardUIAttrib(HeroID)
    XCLOG("lalalala nextStarDataJson: " .. tostring(nextStarDataJson))
    local nextStarData = json4lua_decode(nextStarDataJson)
    XCLOG("OK JSON OK ")
    MainWindow_RightPart_HeroInfo_NextLevel:setText("Lv" .. ChoosedHero.LEVEL)
    XCLOG("OK JSON OK 1")
    MainWindow_RightPart_HeroInfo_NextHp:setText(roundNumber(nextStarData.HEALTH_POINT))
    XCLOG("OK JSON OK 2")
    MainWindow_RightPart_HeroInfo_NextDamage:setText(roundNumber(nextStarData.ATK_POINT))
    XCLOG("OK JSON OK 3")
    MainWindow_RightPart_HeroInfo_NextDefense:setText(roundNumber(nextStarData.DEF_POINT))
    XCLOG("OK JSON OK 4")
    MainWindow_RightPart_HeroInfo_NextRecover:setText(roundNumber(nextStarData.RECU_POINT))
    XCLOG("OK JSON OK 5")
    MainWindow_RightPart_HeroInfo_NextSpeed:setText(roundNumber(nextStarData.SPEED))
    XCLOG("OK JSON OK 6")
    MainWindow_RightPart_HeroInfo_NextCritical:setText(nextStarData.CRITICAL_RATE * 100 .. "%")
    XCLOG("OK JSON OK 7")
    NextAgainst:setText( nextStarData.AG_CRITICAL * 100 .. "%" )
    XCLOG("OK JSON OK 8")
    NextHitPoint:setText( nextStarData.HIT_POINT * 100 .. "%" )
    XCLOG("OK JSON OK 9")
    NextSideStep:setText( nextStarData.SIDESTEP * 100 .. "%" )
    XCLOG("OK JSON OK 10")
end

LeftSkilID = nil
RightSkilID = nil
function ConfigHeroView()
    local characterPosX = 96
    local characterPosY = 27
    local heroStageTable = {LeftHeroStage,RightHeroStage}
    local imageUrl = nil
    local starIcon = nil
    local starCount = nil
    local maxLevel = nil
    local left = true
    MainWindow_FXVIEWLEFT:setHide(true)
    MainWindow_FXVIEWRIGHT:setHide(true)
    for i,currentStage in ipairs(heroStageTable) do
        local ShownBaseInfo = nil
        if i == 1 then
            ShownBaseInfo = ChoosedHeroBase
        else
            ShownBaseInfo = NextStageHeroBase
        end
        XCLOG("OK SHOW ConfigHeroView 1 " ..  ShownBaseInfo.bigSkillId)
        local zhenSkilName = DataCenterGetUserArchiveObjectString("skill_base&&" .. ShownBaseInfo.bigSkillId .. "&&name")
        XCLOG("OK SHOW ConfigHeroView 1 " ..  zhenSkilName)
        zhenSkilName = json4lua_decode(zhenSkilName)
        XCLOG("OK SHOW ConfigHeroView 2 ")
        if ShownBaseInfo.resID ~= "" then
            currentStage:deleteSubView("starView")
            XCLOG("ShownBaseInfo.resID2: " .. ShownBaseInfo.resID2)
            local RoleView = CreateRoleViewStandByOnly(currentStage, RoleResIDFilter(ShownBaseInfo.resID2), ShownBaseInfo.resID2 .. tostring(i), false)
            if RoleView ~= nil then
                XCLOG("RoleView.FootPosX: " .. RoleView.FootPosX)
                XCLOG("RoleView.FootPosY: " .. RoleView.FootPosY)
                RoleView.MainView:setPosition(characterPosX - RoleView.FootPosX, characterPosY - RoleView.FootPosY)
                ShowRoleAction(RoleView, kActionIDStandBy)
                PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
                local roleObject = {}
                roleObject.parrentView = currentStage
                roleObject.roleView = RoleView
                table.insert(RoleViewTeam,roleObject)
            end
            local posX = 0
            local posY = 5
            local starUrl = ""
            local starView = nil
            maxLevel = ShownBaseInfo.maxStarLevel
            starCount = ShownBaseInfo.starLevel
            maxLevel = maxLevel 
            starCount = starCount 
            starView = AddView(currentStage, "starView", 0, 53, 32, 30, false, false)
            local height = 25
            local width = 27
            if starCount < 6 then
                if maxLevel > 5 then
                    maxLevel = 5
                end
                for i=1, maxLevel do
                    if i <= starCount then
                        starUrl = "png/ui/icons/big_star_on.png"
                    else
                        starUrl = "png/ui/icons/big_star_off.png"
                    end
                    AddImageView( starView, i, posX, posY, width, height, false, false, false, starUrl,true)
                    posX = posX + width - 5
                end
                MainWindow_RightPart_SixStarFeisheng:setHide(true)
                MainWindow_RightPart_FeiShengSkill:setHide(true)
                if starCount == 5 and left == true then
                    ZhenSkilNameLeft:setText(zhenSkilName)
                    LeftSkilID = ShownBaseInfo.bigSkillId

                    ZhenSkilButtonLeft:setHide(false)
                else
                    ZhenSkilButtonLeft:setHide(true)
                end
            else
                if starCount == 6 and left == false then
                    MainWindow_RightPart_SixStarFeisheng:setHide(false)
                    MainWindow_RightPart_FeiShengSkill:setHide(false)
                    ZhenSkilNameRight:setText(zhenSkilName)
                    RightSkilID = ShownBaseInfo.bigSkillId
                    ZhenSkilButtonRight:setHide(false)
                    
                else
                    MainWindow_RightPart_FeiShengSkill:setHide(true)
                    MainWindow_RightPart_SixStarFeisheng:setHide(true)
                    ZhenSkilButtonRight:setHide(true)
                end
                if left == true then
                    MainWindow_FXVIEWLEFT:setHide(false)
                else
                    MainWindow_FXVIEWRIGHT:setHide(false)
                end
                XCLOG("OK SHOW bigStarNum " .. starCount)
                local bigStarNum = starCount - 5 
                
                for i=1,5 do
                    if i <= bigStarNum then
                        starUrl = "png/ui/icons/big_star_on.png"
                        width = 37
                        height = 35
                        posY = -5
                    else
                        starUrl = "png/ui/icons/big_star_on.png"
                        height = 25
                        width = 27
                        posY = 5
                    end
                    thisGroup:RetainDynamicImage(starUrl)
                    AddImageView( starView, i, posX, posY, width, height, false, false, false, starUrl,true)
                    posX = posX + width - 5
                end
            end
            -- if starCount > 5 then
            --     posX = 24 * 5
            -- end
            starView:setSize(posX,30)
            starView:setX( (currentStage:getWidth() - posX)/2 )
        end
        if left == true then
            left = false
        end
    end
end

function ConfigMaterialView()
    local AlignLeft = 0
	local AlignRight = 1
	local AlignCenter = 2
    local LabelFontType = FONT_TYPE
	local LabelFontSize = FONT_SIZE
    local FontColor = "ffffffff"
    
    LackMaterials = {}

    local index = 1
    for i,currentMaterial in pairs(MaterialsData) do
        local currentStage = MaterialStageTable[index]
        index = index + 1
        local currentItemInfo = GetItemBaseById(currentMaterial.id)

        local imageUrl = currentItemInfo.icon
        local itemIcon = AddImageView(currentStage, "icon", 9, 10, 72, 72, false, false, false, GetItemImageUrl(currentItemInfo.type, imageUrl),true)
        local nameLabel = AddLabelView( currentStage, "name", 3, 90, 86, 22, AlignCenter,LabelFontType, LabelFontSize, FontColor, false, currentItemInfo.name )
        
        local itemBtn = AddButtonView( currentStage, currentMaterial.id, 9, 10, 72, 100, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        
        local needCount = currentMaterial.value
        local ownCount = 0
        if currentItemInfo.type == 8 then
            ownCount = GetPieceCountByBaseID(currentMaterial.id)
        else
            ownCount = GetItemCountByBaseID(currentMaterial.id)
        end
        if GuideStep == GUIDE_UPGRADE_HERO then
            ownCount = needCount
        end
        local lackCount = needCount - ownCount
        if lackCount > 0 then
            MaterialNotEnough = true
            LackMaterials[tostring(currentMaterial.id)] = lackCount
            -- XCLOG("currentMaterial.id: " .. currentMaterial.id)
            -- local materialShopJson = DataCenterGetUserArchiveObjectString("material_shop&&" .. currentMaterial.id)
            -- XCLOG("materialShopJson: " .. materialShopJson)
            -- local materialShopData = json4lua_decode(materialShopJson)
        end
        local countLabel = AddLabelView( currentStage, "count", 65, 60, 31, 22, AlignRight,LabelFontType, LabelFontSize, FontColor, false, ownCount )
        AddLabelView( currentStage, "needCount", 97, 60, 31, 22, AlignLeft,LabelFontType, LabelFontSize, FontColor, false, "/" .. needCount )
        if ownCount >= needCount then
            countLabel:setColor(FONT_COLOR_WHITE)
        else
            countLabel:setColor(FONT_COLOR_RED)
        end
    end
    local stageIndex = index - 1
    if stageIndex == 1 then
        MaterialStageTable[1]:setHide(false)
        MaterialStageTable[1]:setX(275)
        MaterialStageTable[2]:setHide(true)
        MaterialStageTable[3]:setHide(true)
    elseif stageIndex == 2 then
        MaterialStageTable[1]:setHide(false)
        MaterialStageTable[1]:setX(190)
        MaterialStageTable[2]:setHide(false)
        MaterialStageTable[2]:setX(355)
        MaterialStageTable[3]:setHide(true)
    elseif stageIndex == 3 then
        MaterialStageTable[1]:setHide(false)
        MaterialStageTable[1]:setX(144)
        MaterialStageTable[2]:setHide(false)
        MaterialStageTable[2]:setX(275)
        MaterialStageTable[3]:setHide(false)
        MaterialStageTable[3]:setX(404)
    end
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end

function ConfigSoulInfo()
    NeedCostSoul = CardStarLevelBase.advSoul
    CoinLabel:setText( NeedCostSoul )
    if NeedCostSoul > PlayerInfo.soul then
        SoulNotEnough = true
        LackSoulCount = NeedCostSoul - PlayerInfo.soul
        local supplySoulModJson = DataCenterGetUserArchiveObjectString("global_setting&&supplySoulMod")
        XCLOG("lalalala supplySoulModJson: " .. tostring(supplySoulModJson))
        local supplySoulMod = json4lua_decode(supplySoulModJson)
        --NeedCoins = NeedCoins + math.ceil(LackSoulCount * supplySoulMod.value)
        CoinLabel:setColor(FONT_COLOR_RED)
    else
        CoinLabel:setColor(FONT_COLOR_WHITE)
    end
end

function ConfigVipRequireInfo()
    local vipRequireValueJson = DataCenterGetUserArchiveObjectString("global_setting&&requireVipUpgradeFilled&&value")
    XCLOG("lalalala vipRequireValueJson: " .. tostring(vipRequireValueJson))
    VipRequireValue = json4lua_decode(vipRequireValueJson)
    local vipLevel = DataCenterVipExp2Level(PlayerInfo.vipPoint)
    if vipLevel >= VipRequireValue then
        VipRequired = true
    end
    if vipLevel >= 3 then
        VipReach3 = true
    end
end

WaitingToGoBack = false
function OnGoBackButtonPressed( self )
	WaitingToGoBack = true
    AnimationOnHide()
end

function OnUpgradeButtonPressed( self )
    --XCLOG("NeedCoins: " .. NeedCoins)
    local messageInfo = nil
    if LevelNotEnough then
        messageInfo = GetMultiLang2("ml_UpgradeHeroWindow&&level_hint",1,UpgradeLevelLimit)
    elseif SoulNotEnough or MaterialNotEnough then
        local lackInfo = ""
        if MaterialNotEnough then
            lackInfo = GetMultiLang("ml_GeneralLang&&material")
        elseif SoulNotEnough then
            lackInfo = GetMultiLang("ml_GeneralLang&&soul")
        end
        if VipRequired then
            messageInfo = GetMultiLang2("ml_UpgradeHeroWindow&&material_not_enough_1", 1, lackInfo)
        else
            if VipReach3 == true and VipRequireValue ~= 999 then
                messageInfo = GetMultiLang2("ml_UpgradeHeroWindow&&vip_not_reach", 2, lackInfo, VipRequireValue)
            else
                if MaterialNotEnough == true then
                    messageInfo = GetMultiLang2("ml_UpgradeHeroWindow&&material_not_enough_1", 1, lackInfo)
                elseif SoulNotEnough == true then
                    messageInfo = GetMultiLang2("ml_UpgradeHeroWindow&&material_not_enough_3", 1, lackInfo)
                end
            end
        end
    end
    if LevelNotEnough then
        ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, nil, nil, false )
    elseif SoulNotEnough or MaterialNotEnough then
        if VipRequired then
            --ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, onHintRequestUpgradeStar,nil)
            ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, nil,nil,false)
        else
            if VipReach3 == true and VipRequireValue ~= 999 then
                ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, OnGotoRecharge,nil)
            else
                if MaterialNotEnough == true then
                    ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, nil,nil,false)
                else
                    ShowMessage(MainWindow, "hint", nil, messageInfo, nil, nil, OnGotoExchange,nil)
                end
            end
        end
    else
        RequestUpgradeStar()
    end
end

-- function onHintRequestUpgradeStar()
--     if PlayerInfo.coin >= NeedCoins then
--         RequestUpgradeStar()
--     else
--         ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
--     end
-- end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGotoExchange(self)
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_EXCHANGE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)
end

function RequestUpgradeStar()
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Card.upgradeStar"
    DataTable[2] = {HeroID,NeedCoins,LackMaterials,LackSoulCount,UseSpecialMaterial}
    RequestBackEndToRecordGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
    if GuideStep == GUIDE_UPGRADE_HERO then
        sendBuiltInStatEvent(20704)
    end
end

function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID)
        local currentCardData = json4lua_decode(userCardJson)
        currentCardData.cardId = ChoosedHeroBase.advId
        currentCardData.xp = callBackData["card"].xp
        currentCardData.bigSkillId = callBackData["card"].bigSkillId
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroID, json4lua_encode(currentCardData))

        local lastWindowBos = ByteArrayOutputStream()
        lastWindowBos:writeUTF8( "AllHerosWindow" )
        local lastWindowBis = OutputStreamToInputStream( lastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_FOR_NEWHEROINFO, lastWindowBis, "HeroFullInfoWindow" )

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( HeroID )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "NewHeroIntroWindow" )
        sendEvent( EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID, bis, "AllHerosWindow" )
        
        sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )

        if IsLowDevice == false then
            local effectLevel = 2
            if NextStageHeroBase.talent <= 10 then
                effectLevel = 2
            elseif NextStageHeroBase.talent < 13 then
                effectLevel = 3
            elseif NextStageHeroBase.talent < 15 then
                effectLevel = 4
            elseif NextStageHeroBase.talent < 16 then
                effectLevel = 5
            else
                effectLevel = 5
            end
            ParticleFXView:setHide(false)
            ParticleFXView:setParticleAciton("UI-baguakaiqi" .. effectLevel)
            ParticleFXView:setParticleLoop(1)
            ParticleDelayID = MainWindow:setDelayEvent(1.5, "onParticlCallBack", 0)
        else
            onParticlCallBack()
        end

        
        --更新战力
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        sendEvent( EVENT_CALCULATE_PARTNER_ATTR, nil, "EditTeamWindow" )
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function onParticlCallBack()
    MainWindow:setEnable(true)
    showWindow("NewHeroIntroWindow",true,false)
end

function OnCheckButtonPressed(self)
    if CheckMaxLevel then
        CheckMaxLevel = false
    else
        CheckMaxLevel = true
    end
    ConfigNextLevelHeroInfo()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

-- *************************************************
-- 获取item数量
-- *************************************************

function GetItemCountByBaseID( baseId )
    local count = 0
    for key in pairs(UserItem) do
        XCLOG("key: " .. key)
        XCLOG("baseId: " .. baseId)
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function GetPieceCountByBaseID( baseId )
    local count = 0
    for key in pairs(UserGem) do
        XCLOG("key: " .. key)
        XCLOG("baseId: " .. baseId)
        if tonumber(key) == tonumber(baseId) then
            count = count + UserGem[key].count
        end
    end
    return count
end

function OnItemClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseById(id)
    local iconURL = GetItemImageUrl(currentItemInfo.type, currentItemInfo.icon)
    ShowToolTipCenter(iconURL, currentItemInfo.name, currentItemInfo.desc2,id)
end

function ConfigViewPos()
    if IsYNPlatformChannel() then
        local xpos1 = -20
        local xpos2 = 40
        LevelTitle:setX( xpos1 )
        HpTitle:setX( xpos1 )
        DamageTitle:setX( xpos1 )
        DefenseTitle:setX( xpos1 )
        RecoverTitle:setX( xpos1 )
        SpeedTitle:setX( xpos1 )
        CriticalTitle:setX( xpos1 )
        AgainstTitle:setX( xpos1 )
        HitPointTitle:setX( xpos1 )
        SideStepTitle:setX( xpos1 )

        MainWindow_RightPart_HeroInfo_CurrentHp:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentDamage:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentDefense:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentRecover:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentSpeed:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentCritical:setX(xpos2)
        CurrentAgainst:setX( xpos2 )
        CurrentHitPoint:setX( xpos2 )
        CurrentSideStep:setX( xpos2 )
    elseif CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel == CHANNEL_WIN_PHONE_8_AU or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 
        or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS or CurChannel == CHANNEL_IOS_IDN or CurChannel == CHANNEL_ANDROID_IDN then
        local xpos1 = -30
        local xpos2 = 45
        LevelTitle:setX( xpos1 )
        HpTitle:setX( xpos1 )
        DamageTitle:setX( xpos1 )
        DefenseTitle:setX( xpos1 )
        RecoverTitle:setX( xpos1 )
        SpeedTitle:setX( xpos1 )
        CriticalTitle:setX( xpos1 )
        AgainstTitle:setX( xpos1 )
        HitPointTitle:setX( xpos1 )
        SideStepTitle:setX( xpos1 )

        MainWindow_RightPart_HeroInfo_CurrentHp:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentDamage:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentDefense:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentRecover:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentSpeed:setX(xpos2)
        MainWindow_RightPart_HeroInfo_CurrentCritical:setX(xpos2)
        CurrentAgainst:setX( xpos2 )
        CurrentHitPoint:setX( xpos2 )
        CurrentSideStep:setX( xpos2 )
    end
end

-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil

function StartGuideMode()
    MainWindow:setEnable(true)
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
    sendEvent( EVENT_HIDE_MESSAGE_LAYER, nil , "MessageLayer", true )
end

function GetGuideStep()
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

function IntoGuideMode()
    if GuideStep == GUIDE_UPGRADE_HERO then
        PlayVoicePrompt(6,4,MainWindow) -- 酷比了，材料齐全，开始升星吧
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_RightPart_UpgradeButton)
        RookieGuideRegisterGroup("UpgradeHeroWindow")
        RookieGuideShowMaskMode4(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        RookieGuideTopPanelAppendText(GetMultiLang("ml_Guide&&10_UpgradeHeroWindow_UpgradeButton"), "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    end
end

function RequestBackEndToRecordGuideStep(DataTable)
    if GuideStep == GUIDE_UPGRADE_HERO then
        ClearRookieGuideMask()
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        DataTable[3] = {obj, GuideStepName[GuideStep]}
        UpdateDateCenterForClientEvent()
        sendEvent(EVENT_GUIDE_FINAL_STEP_NOTICE, nil, "NewHeroIntroWindow")
    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end

leftbuttontag = "FeiShengSkillBeganButton"
rightbuttontag = "FeiShengSkillEndButton"

-- LeftSkilID = nil
-- RightSkilID = nil
--显示ToolTip
function ShowItemInfo(self , x , y)
    local tag = self:getTag()
    XCLOG("tag.."..tag)
    local desc = "测试"
    MainWindow_SiillTip:setHide(false)
    if tag == leftbuttontag then
        MainWindow_SiillTip:setX(20)
        desc = DataCenterGetUserArchiveObjectString("skill_base&&" .. LeftSkilID .. "&&desc")
        XCLOG("OK SHOW LeftSkilID" .. LeftSkilID .. desc)
    else
        MainWindow_SiillTip:setX(410)
        desc = DataCenterGetUserArchiveObjectString("skill_base&&" .. RightSkilID .. "&&desc")
        XCLOG("OK SHOW LeftSkilID" .. RightSkilID .. desc)
    end
    desc = json4lua_decode(desc)
    XCLOG("OK SHOW desc " .. json4lua_encode(desc))
    MainWindow_SiillTip_SiillInfo:rtClear()
    MainWindow_SiillTip_SiillInfo:rtAppendText(desc, "Default-18", 18, FONT_COLOR_WHITE)
end

function OnHideSkillTip()
    MainWindow_SiillTip:setHide(true)
end














