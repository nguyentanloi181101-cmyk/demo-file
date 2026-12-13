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

CurChannel = ""

HeroID = nil
HeroCardID = nil
ParticleStageView = nil
EffectType = nil
LastWindowName = nil
ProfileScaleValue = 0.7
HeroInfo = nil
ProfileData = nil
CallHeroView = nil
CardShopData = nil
LeftTime = 0
SeniorCallCost = 0
TenSeniorCallCost = 0
IfGoldenFree = false
NeedShowCallButton = false
HideCallView = false
UserCardData = nil
UserCardTable = nil
PlayerInfo = nil
ExtraRewardObj = nil
NeedShowRewardView = false
QUALITY_GREEN = "green"
QUALITY_BLUE = "blue"
QUALITY_PURPLE = "purple"
QUALITY_ORANGE = "orange"
IsFinalStep = false

-- ************************************************************************************************************************************

CheckNewHeroFlag = nil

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    GetGuideStep()
    ConfigProfileDes()
    ConfigHeroStars()
    ConfigCallHeroInfo()
    ConfigRewardView()
    Start()
    XCLOG(" enter onShow --------1")
    HideImproveFightTip()
end

function onHide()
    MainWindow_HeroInfoView_StarsContainer:deleteAllSubView()

    if (CheckNewHeroFlag == true) then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( HeroID )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_CHECK_NEXT_NEW_HERO, bis, "EndBattleWindow")
    end
    ResumeBackgroundMusic()
    NeedShowCallButton = false
    HideCallView = false
    ExtraRewardObj = nil
    NeedShowRewardView = false
    IsFinalStep = false
    thisGroup:ReleaseAllDynamicImage()
    ShowImproveFightTip()
end

function onLoad()
	GeneralInitialization()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    CurChannel = getConfig("channel")
    TimerInitialization()

    MainWindow_PotFXContainer:setRenderScaleY(0.15)
    CallHeroView = MainWindow_CallHeroView
    GoldenFree = MainWindow_CallHeroView_GoldenFree
    ParticleStageView = MainWindow_PotFXContainer:addControl("ParticleView")
    ParticleStageView:setTag("stage")
    ParticleStageView:setSize(10, 10)
    ParticleStageView:setPosition(0, -350)
    ParticleStageView:setHide(false)

    HeroTitleView = MainWindow_HeroTitleContainer:addControl("ParticleView")
    HeroTitleView:setTag("heroTitle")
    HeroTitleView:setSize(10, 10)
    HeroTitleView:setPosition(0, 0)
    HeroTitleView:setHide(true)
    
    ParticleSmoke = MainWindow_SmokeContainer:addControl("ParticleView")
    ParticleSmoke:setTag("smoke")
    ParticleSmoke:setSize(10, 10)
    ParticleSmoke:setPosition(0, 0)
    
    RewardView = MainWindow_RewardView
    HeroCardView = MainWindow_RewardView_HeroCardView
    CardPieceView = MainWindow_RewardView_CardPieceView
    ExtraRewardView = MainWindow_RewardView_ExtraRewardView
    CardPieceIcon = MainWindow_RewardView_CardPieceView_CardPieceIcon
    ExtraRewardIcon = MainWindow_RewardView_ExtraRewardView_ExtraRewardIcon
    CardPieceInfo = MainWindow_RewardView_CardPieceView_CardPieceInfo
    CardPieceEffect = MainWindow_RewardView_CardPieceView_CardPieceEffect
    ExtraRewardInfo = MainWindow_RewardView_ExtraRewardView_ExtraRewardInfo
    
    HeroCardBg = MainWindow_RewardView_HeroCardView_HeroCardBg
    HeroCardIcon = MainWindow_RewardView_HeroCardView_HeroCardIcon
    HeroCardFrame = MainWindow_RewardView_HeroCardView_HeroCardFrame
    HeroCardInfo = MainWindow_RewardView_HeroCardView_HeroCardInfo
    HeroTypeIcon = MainWindow_RewardView_HeroCardView_HeroTypeIcon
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
        HeroCardID = nil
        HeroID = is:readUTF8()
        ConfigCalledHeroImage()
    elseif msgid == EVENT_SEND_CARDID then
        HeroID = nil
        HeroCardID = is:readUTF8()
        XCLOG("HeroCardID.."..HeroCardID)
        ConfigCalledHeroImage()
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()

    elseif msgid == EVENT_CHECK_NEXT_NEW_HERO then
        HeroID = is:readUTF8()
        CheckNewHeroFlag = is:readBool()
        if (CheckNewHeroFlag == true) then
            ConfigCalledHeroImage()
        end
    elseif msgid == EVENT_NEED_SHOW_CALLBUTTON then
        NeedShowCallButton = true
    elseif msgid == EVENT_EXTRA_CALLING_REWARD then
        if is:available() then
            local pieceInfo = is:readUTF8()
            ConfigExtraRewardInfo(pieceInfo)
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_GUIDE_FINAL_STEP_NOTICE then
        IsFinalStep = true
    end
end

function ConfigExtraRewardInfo( pieceInfo )
    local pieces = json4lua_decode(pieceInfo)
    ExtraRewardObj = {}
    for key in pairs(pieces) do
        ExtraRewardObj.id = key
        ExtraRewardObj.count = pieces[key]
    end
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    local value = json4lua_decode(globalSettingJson)
    return value
end

function ConfigCallHeroInfo()
    local guideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event&&guide")
    if clientEventJson ~= nil then
       guideStep = json4lua_decode(clientEventJson)
    end
    if guideStep == GUIDE_EDIT_TEAM then
        PlayVoicePrompt(3,3,MainWindow) -- 少侠手气不错哦
    end
    if IsFinalStep == true then
        PlayVoicePrompt(6,5,MainWindow) -- 升星成功，武侠属性大幅度提升
    end
    if NeedShowCallButton == false or guideStep < GUIDE_FINAL_STEP then
        HideCallView = true
        return
    end
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)

    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData = json4lua_decode(userCardJson)
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end

    local cardShopJson = DataCenterGetUserArchiveObjectString("UserArchive&&card_shop")
    CardShopData = {}
    if cardShopJson ~= nil then
        CardShopData = json4lua_decode(cardShopJson)
    else
        CardShopData.seniorTime = 0
        CardShopData.juniorTime = 0
        CardShopData.count = 10
    end
    MainWindow_CallHeroView_CallCount:setText(CardShopData.count)
    if CardShopData.count <= 3 then
        MainWindow_CallHeroView_CallCount:setHide(false)
        MainWindow_CallHeroView_CallHintIcon:setHide(false)
        MainWindow_CallHeroView_CountHintLabel:setHide(true)
    else
        MainWindow_CallHeroView_CallCount:setHide(true)
        MainWindow_CallHeroView_CallHintIcon:setHide(true)
        MainWindow_CallHeroView_CountHintLabel:setHide(false)
        MainWindow_CallHeroView_CountHintLabel:rtClear()
        MainWindow_CallHeroView_CountHintLabel:rtAppendText( GetMultiLang("ml_CallHeroWindow&&ten_calls_hint"), "Default-24", 24, FONT_COLOR_CYAN, "" )
        MainWindow_CallHeroView_CountHintLabel:rtAppendText( " " .. GetMultiLang("ml_CallHeroWindow&&purple_card"), "Default-24", 24, FONT_COLOR_PURPLE, "" )
    end
    local severTime = DataCenterGetServerTime()
    LeftTime = CardShopData.seniorTime + GetGlobalSettingsByKey("seniorCallCd") - severTime
    if LeftTime < 0 then
        GoldenFree:setHide(false)
        MainWindow_CallHeroView_CallButtonInfoView:setHide(true)
        IfGoldenFree = true
    else
        GoldenFree:setHide(true)
        MainWindow_CallHeroView_CallButtonInfoView:setHide(false)
        IfGoldenFree = false
    end

    MainWindow_CallHeroView_CallButtonInfoView_CallTimes:setText(GetMultiLang("ml_CallHeroWindow&&go_on_calling"))
    MainWindow_CallHeroView_TenCallsButtonInfoView_CallTimes:setText(GetMultiLang("ml_CallHeroWindow&&ten_calls"))
    if SeniorCallCost == 0 then
        SeniorCallCost = GetGlobalSettingsByKey("seniorCallCost")
    end
    TenSeniorCallCost = SeniorCallCost * 10
    MainWindow_CallHeroView_CallButtonInfoView_Price:setText(SeniorCallCost)
    MainWindow_CallHeroView_TenCallsButtonInfoView_Price:setText(SeniorCallCost * 10)
end

function ConfigRewardView()
    RewardView:setHide(true)
    HeroCardView:setHide(true)
    CardPieceView:setHide(true)
    ExtraRewardView:setHide(true)
    if HeroCardID ~= nil then
        NeedShowRewardView = true
        CardPieceView:setHide(false)
        MainWindow_RewardView_CardPieceView_Des:setText(GetMultiLang2("ml_NewHeroIntroWindow&&card_to_piece",1,HeroInfo.name))
        local pieceID = nil
        local pieceCount = 0

        pieceID = HeroInfo.breakPieceId
        pieceCount = HeroInfo.breakPieceCount

        CardPieceInfo:setText(GetItemBaseInfoById(pieceID,"name") .. "x" .. pieceCount)
        local pieceIconUrl = GetItemImageByID(pieceID)
        thisGroup:RetainDynamicImage(pieceIconUrl)
        CardPieceIcon:setImage(pieceIconUrl)
    elseif HeroID ~= nil then
        HeroCardView:setHide(false)
        local bgUrl, frameUrl = GetCardFrameByQuality(HeroInfo.talent)
        local heroIconUrl = "png/role/" .. RoleResIDFilter(HeroInfo.resID) .. "/portrait/" .. "3.png"
        local elementType = CARD_ELEMENT_DICT[HeroInfo.elementAttr]
        local heroTypeUrl = "png/ui/icons/element_" .. elementType .. ".png"
        thisGroup:RetainDynamicImage(bgUrl)
        thisGroup:RetainDynamicImage(heroIconUrl)
        thisGroup:RetainDynamicImage(frameUrl)
        thisGroup:RetainDynamicImage(heroTypeUrl)
        HeroCardBg:setImage(bgUrl)
        HeroCardIcon:setImage(heroIconUrl)
        HeroCardFrame:setImage(frameUrl)
        HeroCardInfo:setText(HeroInfo.name)
        HeroTypeIcon:setImage(heroTypeUrl)
        
        local startCount = HeroInfo.starLevel
        MainWindow_RewardView_HeroCardView_Star1:setHide(true)
        MainWindow_RewardView_HeroCardView_Star2:setHide(true)
        MainWindow_RewardView_HeroCardView_Star3:setHide(true)
        MainWindow_RewardView_HeroCardView_Star4:setHide(true)
        MainWindow_RewardView_HeroCardView_Star5:setHide(true)
        if startCount == 1 then
            MainWindow_RewardView_HeroCardView_Star1:setHide(false)
        elseif startCount == 2 then
            MainWindow_RewardView_HeroCardView_Star2:setHide(false)
        elseif startCount == 3 then
            MainWindow_RewardView_HeroCardView_Star3:setHide(false)
        elseif startCount == 4 then
            MainWindow_RewardView_HeroCardView_Star4:setHide(false)
        elseif startCount == 5 then
            MainWindow_RewardView_HeroCardView_Star5:setHide(false)
        end
    end
    if ExtraRewardObj ~= nil then
        NeedShowRewardView = true
        ExtraRewardView:setHide(false)
        MainWindow_RewardView_ExtraRewardView_Des:setText(GetMultiLang("ml_NewHeroIntroWindow&&extra_reward"))
        ExtraRewardInfo:setText(GetItemBaseInfoById(ExtraRewardObj.id,"name") .. "x" .. ExtraRewardObj.count)
        local extraIconUrl = GetItemImageByID(ExtraRewardObj.id)
        thisGroup:RetainDynamicImage(extraIconUrl)
        ExtraRewardIcon:setImage(extraIconUrl)
    end
end

function GetCardCapacity()
    local capacityCount = GetGlobalSettingsByKey("cardBoxCapacity") + PlayerInfo.cardBoxLevel * GetGlobalSettingsByKey("cardBoxAddNumPreLevel")
    return capacityCount
end

function OnCallHeroClicked( self )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif SeniorCallCost > PlayerInfo.coin and IfGoldenFree == false then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        LastWindowName = "HeroCallingWindow"
        --英雄召唤
        local callingType = nil
        if IfGoldenFree then
            callingType = 1
        else
            callingType = 0
        end
        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.seniorCall"
        DataTable[2] = {callingType}
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestHeroCallingCallback", 1)
        SendCallingType( "higher" )
    end
end

function OnRequestHeroCallingCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateUserCardForDataCenter()
        
        local heroBos = ByteArrayOutputStream()
        if CalledHeroData["card"] ~= nil then
            heroBos:writeUTF8( tostring( CalledHeroData["card"].id ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_HEROID, heroBis, LastWindowName)
        else
            heroBos:writeUTF8( tostring( CalledHeroData["cardId"] ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_CARDID, heroBis, LastWindowName)
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroCallingWindow" )
        bos:writeBool( true )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        ShowErrorCodeMessage(ec)
    end
end

function UpdateUserCardForDataCenter()
    if CalledHeroData["card"] ~= nil then
        UserCardData[ tostring( CalledHeroData["card"].id ) ] = CalledHeroData["card"]
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    end
    
    if CalledHeroData.seniorTime ~= nil then
        CardShopData.seniorTime = CalledHeroData.seniorTime
    end
    if CalledHeroData.juniorTime ~= nil then
        CardShopData.juniorTime = CalledHeroData.juniorTime
    end
    if CalledHeroData.count ~= nil then
        CardShopData.count = CalledHeroData.count
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
end

function OnTenCallsButtonClicked( self )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif TenSeniorCallCost > PlayerInfo.coin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        SendCallingType( "tenCalls" )

        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.batchSeniorCall"
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnTenCallsCallback", 1)
    end
end

function OnTenCallsCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateTenCallsForDataCenter()
        
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroCallingWindow" )
        bos:writeBool( true )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        ShowErrorCodeMessage(ec)
    end
end

function UpdateTenCallsForDataCenter()
    local cardData = CalledHeroData.cards
    for key in pairs(cardData) do
        UserCardData[ key ] = cardData[key]
        local obj = {}
        obj.id = key
        obj.cardId = cardData[key].cardId
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    
    CardShopData.count = CalledHeroData.count
    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
    
    local tenCallsJson = json4lua_encode(CalledHeroData.cardIds)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tenCallsJson )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_TEN_CALLS_HERO_ID, bis, "ShowNewHerosWindow")
end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function SendCallingType( type )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CALLING_HERO_TYPE, bis, "HeroCallingWindow")
end

function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard

    if PlayerInfo.level >= GetGlobalSettingsByKey("requireLevelPieceShop") then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end

    if PlayerInfo.cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel") then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end
    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params)
end

function onAddCardBoxCapacity()
    ShowWindow("AllHerosWindow")
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end

function onSellCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SellMode" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end

function crackCard()
    ShowWindow("PieceShopWindow")
end

function ShowWindow( windowName )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function Start()
    local effectLevel = nil
    if EffectType == QUALITY_GREEN then
        effectLevel = 2
    elseif EffectType == QUALITY_BLUE then
        effectLevel = 3
    elseif EffectType == QUALITY_PURPLE then
        effectLevel = 4
    elseif EffectType == QUALITY_ORANGE then
        effectLevel = 5
    elseif EffectType == QUALITY_RED then
        effectLevel = 6
    end
    ParticleStageView:setParticleAciton("UI-taizi" .. effectLevel)
    ParticleStageView:setParticleLoop(-1)
    ParticleSmoke:setParticleAciton("UI-xx" .. effectLevel)
    ParticleSmoke:setParticleLoop(-1)
    
    MainWindow_HeroInfoView:setHide(true)
    HeroTitleView:setHide(true)
    MainWindow_ShowFullInfoButton:setEnable(false)
    CallHeroView:setHide(true)
    MainWindow_ProfileView:setRenderScale(0)
    MainWindow_WindowBgView:setRenderScale(0)

    MainWindow:setDelayEvent(0.1, "startPlay", 0)
    MainWindow_MaxLevelIcon_MaxLevel4Icon:setHide(true)
    MainWindow_MaxLevelIcon_MaxLevel5Icon:setHide(true)
end

function startPlay()
    MainWindow_ProfileView:setRenderScaleAnchor(ANCHOR_BOTTOM)
	MainWindow_ProfileView:setValueTrans(0.0, 2, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "ChangeBigTrans", "AfterChangeBig", 0)
    MainWindow_WindowBgView:setValueTrans(0.0, 3, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "BgChangeBigTrans", "AfterBgChangeBig", 0)
end

function ChangeBigTrans(ft, c, ud)
	MainWindow_ProfileView:setRenderScale(c)
end

function AfterChangeBig(ft, c, ud)
	MainWindow_ProfileView:setValueTrans(2, ProfileScaleValue, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, 0.6, 0, "", "ChangeNormal", "ShowHeroTitle", 0)
end

function ChangeNormal(ft, c, ud)
    MainWindow_ProfileView:setRenderScale(c)
end

function BgChangeBigTrans(ft, c, ud)
	MainWindow_WindowBgView:setRenderScale(c)
end

function AfterBgChangeBig(ft, c, ud)
	MainWindow_WindowBgView:setValueTrans(3, 2.2, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, 0.6, 0, "", "BgChangeNormal", "", 0)
end

function BgChangeNormal(ft, c, ud)
    MainWindow_WindowBgView:setRenderScale(c)
end

function ShowHeroTitle()
    HeroTitleView:setHide(false)
    local particleName = ""
    if EffectType == QUALITY_GREEN then
        particleName = "UI-lvsexg"
    elseif EffectType == QUALITY_BLUE then
        particleName = "UI-lansexg"
    elseif EffectType == QUALITY_PURPLE then
        particleName = "UI-zisexg"
    elseif EffectType == QUALITY_ORANGE then
        particleName = "UI-chesexg"
    elseif EffectType == QUALITY_RED then
        particleName = "UI-hongsexg"
    end
    HeroTitleView:setParticleAciton(particleName)
    HeroTitleView:setParticleLoop(-1)
    MainWindow_ShowFullInfoButton:setEnable(true)
    
    MainWindow_HeroInfoView:setHide(false)
    if HideCallView == false then
        CallHeroView:setHide(false)
    end
    -- if HeroInfo.maxStarLevel == 4 then
    --     MainWindow_MaxLevelIcon_MaxLevel4Icon:setHide(false)
    -- elseif HeroInfo.maxStarLevel == 5 then
    --     MainWindow_MaxLevelIcon_MaxLevel5Icon:setHide(false)
    -- end
    if NeedShowRewardView then
        RewardView:setHide(false)
    end
end

function ConfigCalledHeroImage()
    local cardId = ""
    if HeroID ~= nil then
        local currentHeroJson = DataCenterGetCardUIAttrib(HeroID)
        local currentHero = json4lua_decode(currentHeroJson)
        cardId = tostring(currentHero.BASE_ID)
    elseif HeroCardID ~= nil then
        cardId = HeroCardID
        CardPieceEffect:setText(GetMultiLang("ml_NewHeroIntroWindow&&card_effect_hint"))
    end
    local heroInfoJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    XCLOG( "cardId : " .. tostring(cardId))
    HeroInfo = json4lua_decode(heroInfoJson)
    if HeroInfo.talent <= 10 then
        EffectType = QUALITY_GREEN
    elseif HeroInfo.talent < 13 then
        EffectType = QUALITY_BLUE
    elseif HeroInfo.talent < 15 then
        EffectType = QUALITY_PURPLE
    elseif HeroInfo.talent < 16 then
        EffectType = QUALITY_ORANGE
    else
        EffectType = QUALITY_RED
    end
    
    if HeroInfo.resID ~= "" then
        local ImageSrc = "png/role/" .. RoleResIDFilter(HeroInfo.resID) .. "/portrait/" .. "1.png"
        thisGroup:RetainDynamicImage(ImageSrc)
        MainWindow_ProfileView_ProfileImg:setImage(ImageSrc)
        MainWindow_WindowBgView_WindowBg:setImage(ImageSrc)
        MainWindow_WindowBgView:setAlpha(200)
    
        local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HeroInfo.resID))
        if profileJson ~= nil then
            ProfileData = json4lua_decode(profileJson)
            MainWindow_ProfileView_ProfileImg:setSize( ProfileData.width,ProfileData.height )
            MainWindow_ProfileView:setRenderScale(ProfileScaleValue)
            MainWindow_ProfileView_ProfileImg:setX( ProfileData.x_offset )
            MainWindow_ProfileView_ProfileImg:setY( MainWindow_PotFXContainer:getY() - ProfileData.height - 30 )
            
            MainWindow_WindowBgView_WindowBg:setSize( ProfileData.width,ProfileData.height )
            MainWindow_WindowBgView_WindowBg:setX( ProfileData.x_offset )
            MainWindow_WindowBgView_WindowBg:setY( (sh - ProfileData.height)/2 - 20)
        end
    end
end

function ConfigProfileDes()
    if ProfileData ~= nil then
        local nameIconUrl = "png/ui/roleInfo/" .. ProfileData.charNameFile
        local desIconUrl = "png/ui/roleInfo/" .. ProfileData.charDescFile

        thisGroup:RetainDynamicImage(nameIconUrl)
        thisGroup:RetainDynamicImage(desIconUrl)
        XCLOG("ProfileData..."..json4lua_encode(ProfileData))

        MainWindow_HeroInfoView_HeroNameIcon:setImage(nameIconUrl)
        MainWindow_HeroInfoView_HeroDesIcon:setImage(desIconUrl)
        MainWindow_HeroInfoView_HeroNameIcon:setSize(ProfileData.charNameWidth, ProfileData.charNameHeight)
        MainWindow_HeroInfoView_HeroDesIcon:setSize(ProfileData.charDescWidth, ProfileData.charDescHeight)
        if IsYNPlatformChannel() then
            MainWindow_HeroInfoView_HeroDesIcon:setX( 640-ProfileData.charDescWidth - 20 )
        end

        local subChannelID = ""
        if GetSubChannelID ~= nil then
            subChannelID = GetSubChannelID()
        end

        local channelId = getChannel()
        if IsHideCardDesc() == true or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            MainWindow_HeroInfoView_HeroDesIcon:setHide(true)
        end
    end
end

function ConfigHeroStars()
    MainWindow_HeroInfoView_StarsContainer:setY(MainWindow_HeroInfoView_HeroNameIcon:getHeight() + 10)
    local posY = 0
    local posX = 0
    local starUrl = ""
    local maxStarLevel = HeroInfo.maxStarLevel
    maxStarLevel = maxStarLevel 
    local starLevel =HeroInfo.starLevel 
    if starLevel < 6 then
        if maxStarLevel > 5 then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starLevel then
                starUrl = "png/ui/icons/big_star_on.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( MainWindow_HeroInfoView_StarsContainer, i, posX, posY, 32, 30, false, false, false, starUrl,true)
            posY = posY + 35
        end
    else
        local bigStarNum = HeroInfo.starLevel - 5 
        local height = 30
        local width = 32
        for i=1,5 do
            if i <= bigStarNum then
                starUrl = "png/ui/icons/big_star_on.png"
                width = 42
                height = 40
                posX = 0
            else
                starUrl = "png/ui/icons/big_star_on.png"
                height = 30
                width = 32
                posX = 5
            end
            AddImageView( MainWindow_HeroInfoView_StarsContainer, i, posX, posY, width, height, false, false, false, starUrl,true)
            posY = posY + 35
        end
    end
    
end

function OnShowFullInfoBtnPressed( s )
    if HeroID ~= nil then
        if GuideStep >= GUIDE_FINAL_STEP then
            local idBos = ByteArrayOutputStream()
            idBos:writeUTF8( HeroID )
            local idBis = OutputStreamToInputStream( idBos )
            sendEvent( EVENT_SEND_HEROID, idBis, "HeroFullInfoWindow" )
        
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( "HeroFullInfoWindow" )
            bos:writeBool( true )
            bos:writeBool( false )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
        else
            ShowWindowByName("HomeWindow", false)
        end
    elseif LastWindowName == "BatchSeniorCallSendCard" then
        ShowWindowByName("BatchSeniorCallSendCard", false)
    else
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
end

function showWindow(windowName,showBlack)
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnClosedRewardView(self)
    RewardView:setHide(true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************


-- *************************************************
-- 向导部分
-- *************************************************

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





