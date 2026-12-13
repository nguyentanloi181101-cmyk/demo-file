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

HerosListView           = nil
ListVGap                = 20
RewardsTable            = nil
ListViewTable           = nil
NeedShowHeroIDs         = nil
ParticleFXViewTable     = nil
ParticleIndex           = 1
NeedPlaying             = false
LabelViewTable        = {}
LabelTransIDs         = {}
CallHeroView = nil
CardShopData = nil
LeftTime = 0
SeniorCallCost = 0
TenSeniorCallCost = 0
IfGoldenFree = false
NeedShowCallButton = false
UserCardData = nil
UserCardTable = nil
PlayerInfo = nil
ExtraRewardObj = nil

FONT_TYPE = "Default-20"
FONT_SIZE = 20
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
    ParticleIndex = 1
    ConfigCallHeroInfo()
    if NeedPlaying then
        SortOnRewards()
        CallHeroView:setHide(true)
    end
    ConfigRewardsList()
    if NeedPlaying then
        MainWindow_ParticleFX:setHide(false)
        GoBackButton:setEnable(false)
        MainWindow:setDelayEvent(0.1, "ShowRewardsView", 0)
    end
    ConfigExtraRewardView()
    NeedPlaying = false
end

function onHide()
    ListViewTable = nil
    ListViewTable = {}
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end

function InitViewTarget()
    HerosListView       = MainWindow_HerosList
    GoBackButton        = MainWindow_GoBackButton
    CallHeroView        = MainWindow_CallHeroView
    GoldenFree          = MainWindow_CallHeroView_GoldenFree
    ParticleFXViewTable = {}
    for i=1, 11 do
        local ParticleFXView = MainWindow_ParticleFX:addControl("ParticleView")
        ParticleFXView:setTag("pv")
        ParticleFXView:setSize(10, 10)
        ParticleFXView:setHide(true)
        table.insert(ParticleFXViewTable, ParticleFXView)
    end
    ExtraRewardView     = MainWindow_ExtraRewardView
    ExtraRewardIcon     = MainWindow_ExtraRewardView_ExtraRewardIcon
    ExtraRewardInfo     = MainWindow_ExtraRewardView_ExtraRewardInfo
    CardPieceInfo       = MainWindow_CardPieceInfo
    CardPieceInfo:setText(GetMultiLang("ml_ShowNewHerosWindow&&card_exchange_hint"))
end

function ClearWindow()
    HerosListView:deleteAllSubView()
    LabelViewTable = nil
    LabelViewTable = {}
    ClearTransIDs()
    thisGroup:ReleaseAllDynamicImage()
    MainWindow:setEnable(true)
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    ChannelId = getChannel()
    TimerInitialization()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    local value = json4lua_decode(globalSettingJson)
    return value
end

function ConfigCallHeroInfo()
    if NeedShowCallButton == false then
        return
    end
    local playerInfoJson    = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo              = json4lua_decode(playerInfoJson)

    local userCardJson      = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData            = json4lua_decode(userCardJson)
    UserCardTable           = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end

    local cardShopJson      = DataCenterGetUserArchiveObjectString("UserArchive&&card_shop")
    CardShopData            = {}
    if cardShopJson ~= nil then
        CardShopData = json4lua_decode(cardShopJson)
    else
        CardShopData.seniorTime = 0
        CardShopData.juniorTime = 0
        CardShopData.count = 10
    end
    MainWindow_CallHeroView_CallCount:setText(CardShopData.count)
    MainWindow_CallHeroView_CallCount:setText(CardShopData.count)
    if CardShopData.count <= 3 then
        MainWindow_CallHeroView_CallCount:setHide(true)
        MainWindow_CallHeroView_CallHintIcon:setHide(true)
        MainWindow_CallHeroView_CountHintLabel:setHide(true)
    else
        MainWindow_CallHeroView_CallCount:setHide(true)
        MainWindow_CallHeroView_CallHintIcon:setHide(true)
        MainWindow_CallHeroView_CountHintLabel:setHide(true)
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

function ConfigExtraRewardView()
    ExtraRewardView:setHide(true)
    CardPieceInfo:setHide(true)
    if ExtraRewardObj ~= nil then
        ExtraRewardInfo:setText(GetItemBaseInfoById(ExtraRewardObj.id,"name") .. "x" .. ExtraRewardObj.count)
        local extraIconUrl = GetItemImageByID(ExtraRewardObj.id)
        thisGroup:RetainDynamicImage(extraIconUrl)
        ExtraRewardIcon:setImage(extraIconUrl)
        if not NeedPlaying then
            ExtraRewardView:setHide(false)
            CardPieceInfo:setHide(false)
        end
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
            sendEvent( EVENT_SEND_HEROID, heroBis, "HeroCallingWindow")
            
            local quality = GetCardBaseInfoById(CalledHeroData["cardId"],"talent")
            local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(quality)
            if qualityType == CARD_QUALITY_TYPE_PURPLE then
                UpdateOpenServiceCalling(1,0)
            elseif qualityType == CARD_QUALITY_TYPE_ORANGE then
                 UpdateOpenServiceCalling(0,1)
            end
        else
            heroBos:writeUTF8( tostring( CalledHeroData["cardId"] ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_CARDID, heroBis, "HeroCallingWindow")
        end
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "NewHeroIntroWindow")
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

function UpdateOpenServiceCalling(purpleCount, OrangeCount)
    ProgressData                = {}
    local progressJson          = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&kaifu_card")
    if progressJson ~= nil then
        ProgressData            = json4lua_decode(progressJson)
    else
        ProgressData.rewards    = {}
        ProgressData.count      = {}
        ProgressData.count["1"] = 0
        ProgressData.count["2"] = 0
    end
    ProgressData.count["1"]     = ProgressData.count["1"] + purpleCount
    ProgressData.count["2"]     = ProgressData.count["2"] + OrangeCount
    DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_card", json4lua_encode(ProgressData))
    sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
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
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateTenCallsForDataCenter()
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "ShowNewHerosWindow")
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

function UpdateTenCallsForDataCenter()
    local cardData      = CalledHeroData.cards
    local purpleCount   = 0
    local orangeCount   = 0
    for key in pairs(cardData) do
        UserCardData[ key ] = cardData[key]
        local obj = {}
        obj.id = key
        obj.cardId = cardData[key].cardId
        
        local quality = GetCardBaseInfoById(cardData[key]["cardId"],"talent")
        local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(quality)
        if qualityType == CARD_QUALITY_TYPE_PURPLE then
            purpleCount = purpleCount + 1
        elseif qualityType == CARD_QUALITY_TYPE_ORANGE then
            orangeCount = orangeCount + 1
        end
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    
    if purpleCount > 0 or orangeCount > 0 then
        UpdateOpenServiceCalling(purpleCount,orangeCount)
    end
    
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
    local index = 1
    --local btnCount = 2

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

    if IsInSaodangMode==true then
        ExitSaodangMode()
        IsInSaodangMode = false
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

function SortOnRewards()
    if RewardsTable ~= nil then
        local maxLevel = 0
        for i, currentReward in ipairs(RewardsTable) do
            maxLevel = GetCardBaseInfoByCardId( currentReward.cardId , "maxStarLevel" )
            currentReward.maxLevel = maxLevel
        end
    end
    table.sort(RewardsTable,SortHerosByMaxLevel)
end

function SortHerosByMaxLevel(a,b)
    return a.maxLevel > b.maxLevel
end

function ConfigRewardsList()
    ListViewTable = {}
    NeedShowHeroIDs = {}
    HeroItemWidth    = 105
	HeroItemHeight   = 105
	GapX             = 10
	GapY             = 38
    HeroItemOffsetX  = 37.5
	HeroItemOffsetY  = 0
    HeroListRowY     = 0
    local index      = 1
    local dataIndex = 1
    for i, currentReward in ipairs(RewardsTable) do
        renderHerosInfo(currentReward,dataIndex)
        if index%5 == 0 then
            index = 1
            HeroItemOffsetX = 37.5
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        else
            index = index + 1
            HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        end
        dataIndex = dataIndex + 1
    end
    HerosListView:setSize(HerosListView:getWidth(), HerosListView:getHeight())
end

function renderHerosInfo( currentReward, index )
    local cardId = currentReward.cardId
    local currentCardBase = GetCardBaseInfoByCardId( cardId )
    local baseParrentview = AddView( HerosListView, cardId, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight+10, false, false )
    ParticleFXViewTable[index]:setPosition(HeroItemOffsetX + 50, HeroListRowY + 50)
    ParticleFXViewTable[index]:setHide(true)
    local baseview = AddView( baseParrentview, cardId, 0, 0, HeroItemWidth, HeroItemHeight+10, false, NeedPlaying )
    local HeroImageUrl = nil
    local ElementIconUrl = nil
    local HeroBgUrl = nil
    local HeroFrameUrl = nil
    local starCount = 1
    local maxStarCount = 1
    
    local elementType = "fire"

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        HeroImageUrl = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
        starCount = currentCardBase.starLevel
        maxStarCount = currentCardBase.maxStarLevel
    end
    ElementIconUrl = "png/ui/icons/element_" .. elementType .. ".png"

    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(currentCardBase.talent)

	local HeroBg = AddImageView(baseview, "bg", 2, 2, 100, 100, false, false, false, HeroBgUrl)
    if HeroImageUrl ~= nil then
        local HeroImage = AddImageView(baseview, "image", 4, 4, HeroItemWidth - 8, HeroItemHeight -8, false, false, false, HeroImageUrl)
    end
	local HeroFrame = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, HeroFrameUrl)	
	local HeroElementIcon = AddImageView(baseview, "icon",3, 3,  22, 22, false, false, false, ElementIconUrl)
    
    local posX = 0
    local starUrl = ""
    local starView = nil
    starView = AddView(baseview, "starView", 0, HeroItemHeight-15, 18, 19, false, false)
    if starCount < 6 then
        for i=1, starCount do
            starUrl = "png/ui/icons/small_star_1.png"
            AddImageView( starView, i, posX, 0, 18, 19, false, false, false, starUrl)
            posX = posX + 18
        end
    else
        starCount = starCount - 5
        for i=1,5 do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( starView, i, posX, -2, 22, 22, false, false, false, starUrl)
                posX = posX + 18
            else
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( starView, i, posX, 0, 18, 19, false, false, false, starUrl)
                posX = posX + 18
            end
        end
    end
    starView:setSize(posX,19)
    starView:setX( (baseview:getWidth() - posX)/2 )
    table.insert(ListViewTable, baseview)
    if IsYNPlatformChannel() then
        AddLabelView( baseview, "", 0, 110, 105, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, false, currentCardBase.name )
    end

    local obj = {}
    obj.cardId = currentReward.cardId
    obj.heroId = currentReward.dbid
    local tag = json4lua_encode(obj)
    if currentReward.dbid == 0 then
        local pieceID = nil
        local pieceCount = 0

        pieceID = currentCardBase.breakPieceId
        pieceCount = currentCardBase.breakPieceCount


        AddImageView(baseview, "image", 0, 26, 105, 53, false, false, false, "png/ui/windows/ShowNewHerosWindow/hint_bg.png")
        AddLabelView( baseview, "", 0, 30, 105, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_ShowNewHerosWindow&&has_exchanged") )
        AddLabelView( baseview, "", 0, 50, 105, 20, AlignCenter,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_ShowNewHerosWindow&&cardPiece") .. "x" .. pieceCount )
    end
    AddButtonView( baseview, tag, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
end

function OnHeroItemClicked(self)
    local tag = self:getTag()
    local obj = json4lua_decode(tag)

    local idBos = ByteArrayOutputStream()
    if obj.heroId ~= 0 then
        idBos:writeUTF8( obj.heroId )
        local idBis = OutputStreamToInputStream( idBos )
        sendEvent( EVENT_SEND_HEROID, idBis, "NewHeroIntroWindow" )
    else
        idBos:writeUTF8( obj.cardId )
        local idBis = OutputStreamToInputStream( idBos )
        sendEvent( EVENT_SEND_CARDID, idBis, "NewHeroIntroWindow" )
    end

    --sendEvent( EVENT_NEED_SHOW_CALLBUTTON, nil, "NewHeroIntroWindow" )

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "NewHeroIntroWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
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

function ShowRewardsView()
    for i, currentView in ipairs(ListViewTable) do
        currentView:setValueTrans(2, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.15, 0, "", "ChangeRenderTrans", "AfterChangeRender",i)
        currentView:setHide(false)
        
        local ParticleFXView = ParticleFXViewTable[ParticleIndex]
        ParticleFXView:setHide(false)
        ParticleFXView:setParticleAciton("UI-shilian")
        ParticleFXView:setParticleLoop(1)
        ParticleIndex = ParticleIndex + 1
        return
    end
    GoBackButton:setEnable(true)
    MainWindow_ParticleFX:setHide(true)
    if NeedShowCallButton and (GetIsForAppStoreReview() == false) then
        CallHeroView:setHide(false)
    end
    if ExtraRewardObj ~= nil then
        ExtraRewardView:setHide(false)
        CardPieceInfo:setHide(false)
    end
end

function ChangeRenderTrans(ft, c, ud)
	ListViewTable[ud]:setRenderScale(c)
end

function AfterChangeRender(ft, c, ud)
    table.remove(ListViewTable,ud)
	ShowRewardsView()
end

function OnGoBackClicked( self )
    local count = #NeedShowHeroIDs
    if count > 0 then
        local idBos = ByteArrayOutputStream()
        idBos:writeUTF8( NeedShowHeroIDs[1] )
        local idBis = OutputStreamToInputStream( idBos )
        sendEvent( EVENT_SEND_HEROID, idBis, "NewHeroIntroWindow" )

        local showIDBos = ByteArrayOutputStream()
        local needShowIDJson = json4lua_encode(NeedShowHeroIDs)
        showIDBos:writeUTF8( needShowIDJson )
        local showIDBis = OutputStreamToInputStream( showIDBos )
        sendEvent( EVENT_NEED_SHOW_HERO_INFO, showIDBis, "HeroFullInfoWindow" )
        
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "NewHeroIntroWindow" )
        bos:writeBool( false )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
        ExtraRewardObj = nil
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_TEN_CALLS_HERO_ID then
   		local rewardsJson = is:readUTF8()
        XCLOG("rewardsJson" .. rewardsJson)
        RewardsTable = json4lua_decode(rewardsJson)
        NeedPlaying = true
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
    end
end

function ConfigExtraRewardInfo( pieceInfo )
    XCLOG("pieceInfo: " .. pieceInfo)
    local pieces = json4lua_decode(pieceInfo)
    ExtraRewardObj = {}
    for key in pairs(pieces) do
        ExtraRewardObj.id = key
        ExtraRewardObj.count = pieces[key]
    end
end

function LabelHideTrans( ft, c, ud )
    local transView = LabelViewTable[ud]
    if transView ~= nil then
        local transID = transView:setValueTrans(255, 0.0, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 0.6, 0, "", "LabelGoToHideTrans", "LabelShowTrans",ud)
        table.insert(LabelTransIDs,transID)
    end
end

function LabelGoToHideTrans(ft, c, ud)
	LabelViewTable[ud]:setAlpha(c)
end
function LabelShowTrans(ft, c, ud)
    local transView = LabelViewTable[ud]
    if transView ~= nil then
        LabelTransIDs[ud] = transView:setValueTrans(0.0, 255, TWEEN_DIR_EASEIN, TWEEN_DIR_EASEOUT, 0.6, 0, "", "LabelGoToShowTrans", "LabelHideTrans",ud)
    end
end
function  LabelGoToShowTrans(ft, c, ud)
	LabelViewTable[ud]:setAlpha(c)
end

function ClearTransIDs()
    if LabelTransIDs ~= nil then
        for i, currentTransID in ipairs(LabelTransIDs) do
            cancelViewAnimation(currentTransID)
        end
    end
    LabelTransIDs = nil
    LabelTransIDs = {}
end




























