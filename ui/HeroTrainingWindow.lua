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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
HeroID = nil
HeroBaseInfo = nil
HeroDataInfo = nil
MaxTrainingValue = nil
MaxTrainingValueHP = nil
MaxTrainingValueAttack = nil
MaxTrainingValueDef = nil
MaxTrainingValueRec = nil
TrainingMode = false
IsRendered = false
CardTrain = nil
MaterialID = nil
MaterialName = nil
UserItem = {}
TrainingType = 1
NewTraining = {}
MaxWidth = 222
HandleType = 0              --0放弃 1接受
CommonMaterialCount = 0
CommonCost = 0
SeniorMaterialCount = 0
SeniorCost = 0
PlayerInfo = nil
MaterialTotalCount = 0
MaterialURL = nil
CoinIncon = nil
CurChannel = nil

FONT_TYPE = "Default-24"
FONT_SIZE = 24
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
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigPlayerInfo()
    ConfigUserItem()
    ConfigHeroBaseInfo()
    ConfigHeroImage()
    ConfigWindowStatus()
    if IsRendered == false then
        ConfigTrainingMaterial()
    end
    ConfigHeroCurrentInfo()
    RefreshTrainingInfo()
    RefreshTrainingMode()
    RefreshTrainingView()
    InitImgResource()
    IsRendered = true
end

function onHide()
    ClearWindow()
end

function onLoad()
    CurChannel = getConfig("channel")
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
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
        if is:available() then
            HeroID = is:readUTF8()
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    HPLabel = MainWindow_RightPart_HeroInfoView_HPLabel
    AttackLabel = MainWindow_RightPart_HeroInfoView_AttackLabel
    DefenseLabel = MainWindow_RightPart_HeroInfoView_DefenseLabel
    RecoverLabel = MainWindow_RightPart_HeroInfoView_RecoverLabel
    HPGrowValue = MainWindow_RightPart_TrainingInfoView_HPGrowValue
    AttackGrowValue = MainWindow_RightPart_TrainingInfoView_AttackGrowValue
    DefGrowValue = MainWindow_RightPart_TrainingInfoView_DefGrowValue
    RecoverGrowValue = MainWindow_RightPart_TrainingInfoView_RecoverGrowValue
    SeniorTrainingLabel = MainWindow_RightPart_TrainingModeView_SeniorTrainingLabel
    CommonCostLabel = MainWindow_RightPart_TrainingModeView_CommonCostLabel
    SeniorCostLabel = MainWindow_RightPart_TrainingModeView_SeniorCostLabel
    TrainingOne = MainWindow_RightPart_TrainingOne
    TrainingTen = MainWindow_RightPart_TrainingTen
    TrainingHundred = MainWindow_RightPart_TrainingHundred
    SaveBtn = MainWindow_RightPart_SaveBtn
    CancleBtn = MainWindow_RightPart_CancleBtn
    SaveHintLabel = MainWindow_RightPart_SaveHintLabel
    HPAddBar = MainWindow_RightPart_TrainingInfoView_HPAddBar
    HPProgressBar = MainWindow_RightPart_TrainingInfoView_HPProgressBar
    HPSubBar = MainWindow_RightPart_TrainingInfoView_HPSubBar
    AttackAddBar = MainWindow_RightPart_TrainingInfoView_AttackAddBar
    AttackProgressBar = MainWindow_RightPart_TrainingInfoView_AttackProgressBar
    AttackSubBar = MainWindow_RightPart_TrainingInfoView_AttackSubBar
    DefAddBar = MainWindow_RightPart_TrainingInfoView_DefAddBar
    DefProgressBar = MainWindow_RightPart_TrainingInfoView_DefProgressBar
    DefSubBar = MainWindow_RightPart_TrainingInfoView_DefSubBar
    RecoverAddBar = MainWindow_RightPart_TrainingInfoView_RecoverAddBar
    RecoverProgressBar = MainWindow_RightPart_TrainingInfoView_RecoverProgressBar
    RecoverSubBar = MainWindow_RightPart_TrainingInfoView_RecoverSubBar
    LeftMaterialCountLabel = MainWindow_RightPart_TrainingModeView_LeftMaterialCountLabel
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
    TrainingType = 1
    TrainingMode = false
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

end

function OnHideTweenComplete( ft, c, ud )
    --返回武侠详情 显示各编辑按钮
    if (LastWindowName == "HeroFullInfoWindow") then
        sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)
    end
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function GetItemBaseById( id, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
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

function OnGoBackButtonPressed( self )
    AnimationOnHide()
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
    thisGroup:RetainDynamicImage("png/ui/icons/big_star_off.png")
    for i,currentType in ipairs(CARD_ELEMENT_DICT) do
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. currentType .. ".png")
    end
    if MaterialURL ~= nil then
        thisGroup:RetainDynamicImage(MaterialURL)
    end
    if CoinIncon ~= nil then
        thisGroup:RetainDynamicImage(CoinIncon)
    end
end

function ConfigHeroBaseInfo()
    HeroBaseInfo = {}
    HeroDataInfo = {}
    local heroDataInfoJson = DataCenterGetCardUIAttrib(HeroID)
    if heroDataInfoJson ~= nil then
        HeroDataInfo = json4lua_decode(heroDataInfoJson)
    end

    local currentHeroBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. HeroDataInfo.BASE_ID)
    if currentHeroBaseJson ~= nil then
        HeroBaseInfo = json4lua_decode(currentHeroBaseJson)
    end
    MaxTrainingValue = GetGlobalSettingsByKey("trainLimitInit") + GetGlobalSettingsByKey("trianLimitPerAdvlevel") * HeroDataInfo.ADV_LV + GetGlobalSettingsByKey("trainLimitPerLevel") * (HeroDataInfo.LEVEL - 1)
    MaxTrainingValueHP = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange1")
    MaxTrainingValueAttack = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange2")
    MaxTrainingValueDef = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange3")
    MaxTrainingValueRec = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange4")
end

function ConfigHeroImage()
    local elementType = ""
    local imageUrl = ""
    if HeroBaseInfo.resID ~= "" then
        elementType = CARD_ELEMENT_DICT[HeroBaseInfo.elementAttr]
        imageUrl = "png/role/" .. RoleResIDFilter(HeroBaseInfo.resID) .. "/portrait/" .. "3.png"
    end

    local bgUrl, frameUrl = GetCardFrameByQuality(HeroBaseInfo.talent)
    local typeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    MainWindow_RightPart_HeroInfoView_HeroIconBG:setImage(bgUrl)
    MainWindow_RightPart_HeroInfoView_HeroFrameIcon:setImage(frameUrl)
    MainWindow_RightPart_HeroInfoView_HeroTypeIcon:setImage(typeUrl)
    
    thisGroup:RetainDynamicImage(imageUrl)
    MainWindow_RightPart_HeroInfoView_HeroIcon:setImage(imageUrl)
end

function ConfigWindowStatus()
    local nameInfo = ""
    if HeroDataInfo.ADV_LV <= 0 then
        nameInfo = HeroBaseInfo.name
    else
        nameInfo = HeroBaseInfo.name .. "+" .. HeroDataInfo.ADV_LV
    end
    MainWindow_RightPart_HeroInfoView_NameLabel:setText(nameInfo)
    MainWindow_RightPart_HeroInfoView_LevelLabel:setText(GetMultiLang("ml_GeneralLang&&level") .. ":" .. HeroDataInfo.LEVEL)
    MainWindow_RightPart_TrainingInfoView_HPGrowLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&hp_grow"))
    MainWindow_RightPart_TrainingInfoView_AttackGrowLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&attack_grow"))
    MainWindow_RightPart_TrainingInfoView_DefGrowLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&defense_grow"))
    MainWindow_RightPart_TrainingInfoView_RecoverGrowLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&recovery_grow"))
    MainWindow_RightPart_TrainingInfoView_TrainingHint:setText(GetMultiLang("ml_HeroTrainingWindow&&training_hint"))
    MainWindow_RightPart_TrainingModeView_CommonTrainingLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&common_training"))
    SeniorTrainingLabel:rtClear()

    local fontType = FONT_TYPE
    local fontSize = FONT_SIZE
    --CurChannel = CHANNEL_ANDROID_USA      --测试用
    if CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_EN_KH 
        or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_ENUS or  CurChannel == CHANNEL_IOS_IDN or CurChannel == CHANNEL_ANDROID_IDN then
        fontType = "Default-18"
        fontSize = 18
    end
    SeniorTrainingLabel:rtAppendText( GetMultiLang("ml_HeroTrainingWindow&&senior_training"), fontType, fontSize, FONT_COLOR_TOOTH_WHITE, "" )
    SeniorTrainingLabel:rtAppendText( " ( " .. GetMultiLang("ml_GeneralLang&&recommend") .. " )", fontType, fontSize, FONT_COLOR_YELLOW, "" )
    TrainingOne:setText(GetMultiLang("ml_HeroTrainingWindow&&training_one"))
    TrainingTen:setText(GetMultiLang("ml_HeroTrainingWindow&&training_ten"))
    XCLOG("OK SHOW ml_HeroTrainingWindow&&training_ten" .. GetMultiLang("ml_HeroTrainingWindow&&training_ten"))
    TrainingHundred:setText(GetMultiLang("ml_HeroTrainingWindow&&training_hundred"))
    -- TrainingHundred:setText(GetMultiLang("ml_HeroTrainingWindow&&training_ten"))

    SaveBtn:setText(GetMultiLang("ml_GeneralLang&&save_btn"))
    CancleBtn:setText(GetMultiLang("ml_GeneralLang&&cancle"))
    SaveHintLabel:setText(GetMultiLang("ml_HeroTrainingWindow&&save_hint"))
    MainWindow_RightPart_AdvanceButton:setText(GetMultiLang("ml_HeroTrainingWindow&&goto_advance"))
    MainWindow_LeftPart_DescriptionInfo:setText(GetMultiLang("ml_HeroManagerWindow&&heroTrainingBtn"))
    if IsYNPlatformChannel() then
        MainWindow_RightPart_HeroInfoView_LevelLabel:setHide(true)
    end
end

function ConfigHeroCurrentInfo()
    HPLabel:rtClear()
    HPLabel:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&hp") .. ":" .. roundNumber(HeroDataInfo.HEALTH_POINT), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    
    AttackLabel:rtClear()
    AttackLabel:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&attack") .. ":" .. roundNumber(HeroDataInfo.ATK_POINT), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    
    DefenseLabel:rtClear()
    DefenseLabel:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&defense") .. ":" .. roundNumber(HeroDataInfo.DEF_POINT), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
    
    RecoverLabel:rtClear()
    RecoverLabel:rtAppendText( GetMultiLang("ml_HeroFullInfoWindow&&recovery") .. ":" .. roundNumber(HeroDataInfo.RECU_POINT), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
end

function ConfigTrainingMaterial()
    local cardTrainJson = DataCenterGetUserArchiveObjectString("card_train")
    if cardTrainJson ~= nil then
        cardTrain = json4lua_decode(cardTrainJson)
    end
    if cardTrain ~= nil then
        local materialInfo = ""
        CommonCostLabel:rtClear()
        for key in pairs(cardTrain["1"].requireItems) do
            MaterialID = key
            MaterialName = GetItemBaseById(key,"name")
            CommonMaterialCount = cardTrain["1"].requireItems[key].value
            materialInfo =  "x" .. CommonMaterialCount
            
            MaterialURL = GetItemImageByID(MaterialID)
            thisGroup:RetainDynamicImage(MaterialURL)
            
            CommonCostLabel:rtAppendImage(MaterialURL, 50,50)
            CommonCostLabel:rtAppendText( materialInfo, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, "" )
        end
        if cardTrain["1"].coin > 0 then
            CommonCost = cardTrain["1"].coin
            materialInfo = GetMultiLang("ml_GeneralLang&&yuanbao") .. " x" .. CommonCost
            CommonCostLabel:rtAppendText( ", " .. materialInfo, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, "" )
        end
        
        SeniorCostLabel:rtClear()
        for key in pairs(cardTrain["2"].requireItems) do
            MaterialID = key
            MaterialName = GetItemBaseById(key,"name")
            SeniorMaterialCount = cardTrain["2"].requireItems[key].value
            materialInfo = " x" .. SeniorMaterialCount
            
            SeniorCostLabel:rtAppendImage(MaterialURL, 50,50)
            SeniorCostLabel:rtAppendText( materialInfo, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, "" )
        end
        if cardTrain["2"].coin > 0 then
            SeniorCost = cardTrain["2"].coin
            materialInfo = " x" .. SeniorCost
            CoinIncon = "png/item/resource/Yuan_bao_01_small.png"
            thisGroup:RetainDynamicImage(CoinIncon)
            
            SeniorCostLabel:rtAppendText( " , ", "Default-20", 20, FONT_COLOR_TOOTH_WHITE, "" )
            SeniorCostLabel:rtAppendImage(CoinIncon, 36,36)
            SeniorCostLabel:rtAppendText( materialInfo, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, "" )
        end
    end
end

function RefreshTrainingMode()
    MaterialTotalCount = GetItemCountByBaseID(MaterialID)
    --LeftMaterialCountLabel:setText(GetMultiLang("ml_GeneralLang&&left_hint") .. MaterialName)
    LeftMaterialCountLabel:rtClear()
    LeftMaterialCountLabel:rtAppendText( GetMultiLang("ml_GeneralLang&&left_hint") .. MaterialName, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
    LeftMaterialCountLabel:rtAppendImage(MaterialURL, 40,40)
    LeftMaterialCountLabel:rtAppendText( " : ", "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
    LeftMaterialCountLabel:rtAppendText( MaterialTotalCount, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, "" )
    LeftMaterialCountLabel:rtSetCenter(true)

    if TrainingType == 1 then
        MainWindow_RightPart_TrainingModeView_CommonMark:setHide(false)
        MainWindow_RightPart_TrainingModeView_SeniorMark:setHide(true)
    else
        MainWindow_RightPart_TrainingModeView_CommonMark:setHide(true)
        MainWindow_RightPart_TrainingModeView_SeniorMark:setHide(false)
    end
end

function RefreshTrainingView()
    if TrainingMode == false then
        MainWindow_RightPart_TrainingModeView:setHide(false)
        TrainingOne:setHide(false)
        TrainingTen:setHide(false)

        local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
        local training_hundredLevel = GetDataFromDataCenterByKey("global_setting&&heroTrainingBatchRequiredLevel")
        if training_hundredLevel == nil then
            training_hundredLevel = 100000
        else
            training_hundredLevel = training_hundredLevel.value
        end
    
        -- training_hundredLevel = PollEndTime.value
        -- XCLOG("OK SHOW level >= training_hundredLevel level " .. level .. training_hundredLevel)
        level = json4lua_decode(json)
        if level >= training_hundredLevel then
            XCLOG("OK SHOW level >= training_hundredLevel")
            TrainingOne:setX(79)
            TrainingTen:setX(250)
            TrainingHundred:setX(420)
            TrainingHundred:setHide(false)
        else
            XCLOG("OK SHOW level < training_hundredLevel")
            TrainingOne:setX(164)
            TrainingTen:setX(335)
            -- TrainingTen:setX(250)
            TrainingHundred:setHide(true)
        end
        
        SaveHintLabel:setHide(true)
        SaveBtn:setHide(true)
        CancleBtn:setHide(true)
    else
        MainWindow_RightPart_TrainingModeView:setHide(true)
        TrainingOne:setHide(true)
        TrainingTen:setHide(true)
        TrainingHundred:setHide(true)
        
        SaveHintLabel:setHide(false)
        SaveBtn:setHide(false)
        CancleBtn:setHide(false)
    end
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function ConfigUserItem()
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
end

function GetItemCountByBaseID( baseId )
    if UserItem == nil then
        ConfigUserItem()
    end
    local count = 0
    for key in pairs(UserItem) do
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function RefreshTrainingInfo()
    local currentHPTraining = HeroDataInfo.TRAINING[kConfigAttribTypeCardExtraHP]
    local currentAtkTraining = HeroDataInfo.TRAINING[kConfigAttribTypeCardExtraAtk]
    local currentDefTraining = HeroDataInfo.TRAINING[kConfigAttribTypeCardExtraDef]
    local currentRecTraining = HeroDataInfo.TRAINING[kConfigAttribTypeCardExtraRecuperate]
    
    HPProgressBar:setSize( roundNumber(currentHPTraining / MaxTrainingValueHP * MaxWidth),16)
    AttackProgressBar:setSize( roundNumber(currentAtkTraining / MaxTrainingValueAttack * MaxWidth),16)
    DefProgressBar:setSize( roundNumber(currentDefTraining / MaxTrainingValueDef * MaxWidth),16)
    RecoverProgressBar:setSize( roundNumber(currentRecTraining / MaxTrainingValueRec * MaxWidth),16)
    
    if TrainingMode == false then
        HPGrowValue:rtClear()
        HPGrowValue:rtAppendText( currentHPTraining .. "/" .. MaxTrainingValueHP, "Default-20", 20, FONT_COLOR_WHITE, "" )
        AttackGrowValue:rtClear()
        AttackGrowValue:rtAppendText( currentAtkTraining .. "/" .. MaxTrainingValueAttack, "Default-20", 20, FONT_COLOR_WHITE, "" )
        DefGrowValue:rtClear()
        DefGrowValue:rtAppendText( currentDefTraining .. "/" .. MaxTrainingValueDef, "Default-20", 20, FONT_COLOR_WHITE, "" )
        RecoverGrowValue:rtClear()
        RecoverGrowValue:rtAppendText( currentRecTraining .. "/" .. MaxTrainingValueRec, "Default-20", 20, FONT_COLOR_WHITE, "" )
        
        HPAddBar:setHide(true)
        HPSubBar:setHide(true)
        AttackAddBar:setHide(true)
        AttackSubBar:setHide(true)
        DefAddBar:setHide(true)
        DefSubBar:setHide(true)
        RecoverAddBar:setHide(true)
        RecoverSubBar:setHide(true)
    else
        local HPTrainRes = NewTraining[kConfigAttribTypeCardExtraHP] - currentHPTraining
        local hpColor = nil
        local hpDes = ""
        if HPTrainRes < 0 then
            hpColor = FONT_COLOR_RED
            hpDes = " - " .. math.abs(HPTrainRes)
            
            local hpWidth = roundNumber(math.abs(HPTrainRes) / MaxTrainingValueHP * MaxWidth)
            HPSubBar:setHide(false)
            HPSubBar:setSize(hpWidth,16)
            HPSubBar:setX(HPProgressBar:getX() + HPProgressBar:getWidth() - hpWidth)
        else
            hpColor = FONT_COLOR_GREEN
            hpDes = " + " .. HPTrainRes
            HPAddBar:setHide(false)
            HPAddBar:setSize( (currentHPTraining + HPTrainRes) / MaxTrainingValueHP * MaxWidth,16)
        end
        HPGrowValue:rtClear()
        HPGrowValue:rtAppendText( currentHPTraining, "Default-20", 20, FONT_COLOR_WHITE, "" )
        HPGrowValue:rtAppendText( hpDes, "Default-20", 20, hpColor, "" )
        
        local AttackTrainRes = NewTraining[kConfigAttribTypeCardExtraAtk] - currentAtkTraining
        local attackColor = nil
        local attackDes = ""
        if AttackTrainRes < 0 then
            attackColor = FONT_COLOR_RED
            attackDes = " - " .. math.abs(AttackTrainRes)
            
            local attackWidth = roundNumber(math.abs(AttackTrainRes) / MaxTrainingValueAttack * MaxWidth)
            AttackSubBar:setHide(false)
            AttackSubBar:setSize(attackWidth ,16)
            AttackSubBar:setX(AttackProgressBar:getX() + AttackProgressBar:getWidth() - attackWidth)
        else
            attackColor = FONT_COLOR_GREEN
            attackDes = " + " .. AttackTrainRes
            
            AttackAddBar:setHide(false)
            AttackAddBar:setSize( (currentAtkTraining + AttackTrainRes) / MaxTrainingValueAttack * MaxWidth,16)
        end
        AttackGrowValue:rtClear()
        AttackGrowValue:rtAppendText( currentAtkTraining, "Default-20", 20, FONT_COLOR_WHITE, "" )
        AttackGrowValue:rtAppendText( attackDes, "Default-20", 20, attackColor, "" )
        
        local DefTrainRes = NewTraining[kConfigAttribTypeCardExtraDef] - currentDefTraining
        local defColor = nil
        local defDes = ""
        if DefTrainRes < 0 then
            defColor = FONT_COLOR_RED
            defDes = " - " .. math.abs(DefTrainRes)
            
            local defWidth = roundNumber(math.abs(DefTrainRes) / MaxTrainingValueDef * MaxWidth)
            DefSubBar:setHide(false)
            DefSubBar:setSize(defWidth,16)
            DefSubBar:setX(DefProgressBar:getX() + DefProgressBar:getWidth() - defWidth)
        else
            defColor = FONT_COLOR_GREEN
            defDes = " + " .. DefTrainRes
            
            DefAddBar:setHide(false)
            DefAddBar:setSize( (currentDefTraining + DefTrainRes) / MaxTrainingValueDef * MaxWidth,16)
        end
        DefGrowValue:rtClear()
        DefGrowValue:rtAppendText( currentDefTraining, "Default-20", 20, FONT_COLOR_WHITE, "" )
        DefGrowValue:rtAppendText( defDes, "Default-20", 20, defColor, "" )
        
        local RecTrainRes = NewTraining[kConfigAttribTypeCardExtraRecuperate] - currentRecTraining
        local recColor = nil
        local recDes = ""
        if RecTrainRes < 0 then
            recColor = FONT_COLOR_RED
            recDes = " - " .. math.abs(RecTrainRes)
            
            local recoverWidth = roundNumber(math.abs(RecTrainRes) / MaxTrainingValueRec * MaxWidth)
            RecoverSubBar:setHide(false)
            RecoverSubBar:setSize(recoverWidth,16)
            RecoverSubBar:setX(RecoverProgressBar:getX() + RecoverProgressBar:getWidth() - recoverWidth)
        else
            recColor = FONT_COLOR_GREEN
            recDes = " + " .. RecTrainRes
            
            RecoverAddBar:setHide(false)
            RecoverAddBar:setSize( (currentRecTraining + RecTrainRes) / MaxTrainingValueRec * MaxWidth,16)
        end
        RecoverGrowValue:rtClear()
        RecoverGrowValue:rtAppendText( currentRecTraining, "Default-20", 20, FONT_COLOR_WHITE, "" )
        RecoverGrowValue:rtAppendText( recDes, "Default-20", 20, recColor, "" )
    end
end

function OnSelectedCommon(self)
    TrainingType = 1
    MainWindow_RightPart_TrainingModeView_CommonMark:setHide(false)
    MainWindow_RightPart_TrainingModeView_SeniorMark:setHide(true)
end

function OnSelectedSenior(self)
    TrainingType = 2
    MainWindow_RightPart_TrainingModeView_CommonMark:setHide(true)
    MainWindow_RightPart_TrainingModeView_SeniorMark:setHide(false)
end

function OnTrainingHero(self)
    local tag = self:getTag()
    local trainingCount = 1
    if tag == "TrainingTen" then
        trainingCount = 10
    elseif tag == "TrainingHundred" then
        trainingCount = 100
    end
    
    local needCount = 0
    local needCost = 0
    if TrainingType == 1 then
        needCount = CommonMaterialCount * trainingCount
        needCost = CommonCost * trainingCount
    else
        needCount = SeniorMaterialCount * trainingCount
        needCost = SeniorCost * trainingCount
    end
    
    ConfigPlayerInfo()
    if MaterialTotalCount < needCount then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HeroTrainingWindow&&material_not_enough") ,nil,nil,OnBuyMaterialPressed,nil )
        return
    elseif PlayerInfo.coin < needCost then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
        return
    end
    
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Card.startTrain"
    DataTable[2] = { HeroID,TrainingType,trainingCount }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnStartTrainCallback", 1)
end

function OnStartTrainCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        NewTraining = callBackData.newAttrs
        TrainingMode = true
        ConfigUserItem()
        RefreshTrainingInfo()
        RefreshTrainingView()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
end

function OnBuyMaterialPressed( self )
    sendEvent( EVENT_ARENA_JUMP_INTO_EXCHANGE, nil, "Arena",true)
    -- local bos = ByteArrayOutputStream()
    -- bos:writeUTF8( "Arena" )
    -- bos:writeBool(true)
    -- bos:writeBool(true)
    -- local bis = OutputStreamToInputStream( bos )
    -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
    
    showWindow( "Arena", true , true )
end

function OnGotoRecharge(self)
    showWindow("RechargeWindow",true,true)
end

function OnHandleTraining(self)
    local tag = self:getTag()
    if tag == "CancleBtn" then
        HandleType = 0
    else
        HandleType = 1
    end
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Card.trainResult"
    DataTable[2] = { HeroID,HandleType }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "HandleJson For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnHandleResultCallback", 1)
end

function OnHandleResultCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        TrainingMode = false
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        XCLOG("HandledataJson: " .. dataJson)
        
        if HandleType == 1 then
            local heroData = {}
            local currentHeroJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID)
            if currentHeroJson ~= nil then
                heroData = json4lua_decode(currentHeroJson)
            end
            if heroData.extraAttr == nil then
                heroData.extraAttr = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
            end
            heroData.extraAttr[kConfigAttribTypeCardExtraHP] = callBackData.card.extraAttr[kConfigAttribTypeCardExtraHP]
            heroData.extraAttr[kConfigAttribTypeCardExtraAtk] = callBackData.card.extraAttr[kConfigAttribTypeCardExtraAtk]
            heroData.extraAttr[kConfigAttribTypeCardExtraDef] = callBackData.card.extraAttr[kConfigAttribTypeCardExtraDef]
            heroData.extraAttr[kConfigAttribTypeCardExtraRecuperate] = callBackData.card.extraAttr[kConfigAttribTypeCardExtraRecuperate]
            DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroID, json4lua_encode(heroData))
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
            ConfigHeroBaseInfo()
            ConfigHeroCurrentInfo()
        end

        RefreshTrainingMode()
        RefreshTrainingInfo()
        RefreshTrainingView()
        sendEvent( EVENT_CALCULATE_PARTNER_ATTR, nil, "EditTeamWindow" )
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
end

function OnGotoAdvance(self)
    local requireLevel = GetGlobalSettingsValueByKey("requireLevelBreakthrough")
    if PlayerInfo.level < requireLevel then
        ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&trainingLock", 1, requireLevel), 2 )
    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( HeroID )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_HEROID, bis, "HeroBreakthroughWindow" )
        showWindow("HeroBreakthroughWindow",false,true)
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















