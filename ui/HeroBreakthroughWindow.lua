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
IsRendered = false
AdvanceBaseInfo = nil
MaterialID = nil
MaterialCount = nil
AddPercent = 0
MaxAdvanceLevel = 10
OwnMaterialCount = 0
HeroImageUrl = nil
HeroBgUrl = nil
HeroFrameUrl = nil
HeroTypeUrl = nil
NextDataInfo = nil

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
    InitImgResource()
    ConfigUserItem()
    ConfigHeroBaseInfo()
    ConfigBreakThroughInfo()
    ConfigHeroImage()
    ConfigHeroName()
    if IsRendered == false then
        ConfigWindowStatus()
    end
    ConfigAdvanceInfo()
    ConfigHeroInfoView()
    ConfigMaterialInfo()
    
    IsRendered = true
    ResultView:setHide(true)
    RefreshButtons()
end

function onHide()
    ClearWindow()
end

function onLoad()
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
    DefLabel = MainWindow_RightPart_HeroInfoView_DefLabel
    RecoverLabel = MainWindow_RightPart_HeroInfoView_RecoverLabel
    SpeedLabel = MainWindow_RightPart_HeroInfoView_SpeedLabel
    
    NextHPLabel = MainWindow_RightPart_HeroInfoView_NextHPLabel
    NextAttackLabel = MainWindow_RightPart_HeroInfoView_NextAttackLabel
    NextDefLabel = MainWindow_RightPart_HeroInfoView_NextDefLabel
    NextRecoverLabel = MainWindow_RightPart_HeroInfoView_NextRecoverLabel
    NextSpeedLabel = MainWindow_RightPart_HeroInfoView_NextSpeedLabel
    MaterialIcon = MainWindow_RightPart_HeroInfoView_MaterialIcon
    
    ResultView = MainWindow_ResultView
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
end

function ConfigHeroBaseInfo()
    HeroBaseInfo = {}
    HeroDataInfo = {}
    local heroDataInfoJson = DataCenterGetCardUIAttrib(HeroID)
    if HeroDataInfo ~= nil then
        HeroDataInfo = json4lua_decode(heroDataInfoJson)
    end

    local currentHeroBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. HeroDataInfo.BASE_ID)
    if currentHeroBaseJson ~= nil then
        HeroBaseInfo = json4lua_decode(currentHeroBaseJson)
    end
end

function ConfigHeroImage()
    local elementType = ""
    HeroImageUrl = ""
    if HeroBaseInfo.resID ~= "" then
        elementType = CARD_ELEMENT_DICT[HeroBaseInfo.elementAttr]
        HeroImageUrl = "png/role/" .. RoleResIDFilter(HeroBaseInfo.resID) .. "/portrait/" .. "3.png"
    end
    
    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(HeroBaseInfo.talent)
    HeroTypeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    MainWindow_RightPart_HeroInfoView_HeroIconBG:setImage(HeroBgUrl)
    MainWindow_RightPart_HeroInfoView_HeroFrameIcon:setImage(HeroFrameUrl)
    MainWindow_RightPart_HeroInfoView_HeroTypeIcon:setImage(HeroTypeUrl)
    MainWindow_RightPart_HeroInfoView_NewHeroIconBG:setImage(HeroBgUrl)
    MainWindow_RightPart_HeroInfoView_NewHeroFrameIcon:setImage(HeroFrameUrl)
    MainWindow_RightPart_HeroInfoView_NewHeroTypeIcon:setImage(HeroTypeUrl)
    
    thisGroup:RetainDynamicImage(HeroImageUrl)
    MainWindow_RightPart_HeroInfoView_HeroIcon:setImage(HeroImageUrl)
    MainWindow_RightPart_HeroInfoView_NewHeroIcon:setImage(HeroImageUrl)
    
    MainWindow_RightPart_HeroInfoView_LevelLabel:setText(GetMultiLang("ml_GeneralLang&&level") .. ": " .. HeroDataInfo.LEVEL)
    MainWindow_RightPart_HeroInfoView_NewLevelLabel:setText(GetMultiLang("ml_GeneralLang&&level") .. ": " .. HeroDataInfo.LEVEL)
end

function ConfigHeroName()
    local nameInfo = ""
    if HeroDataInfo.ADV_LV <= 0 then
        nameInfo = HeroBaseInfo.name
    else
        nameInfo = HeroBaseInfo.name .. "+" .. HeroDataInfo.ADV_LV
    end
    MainWindow_RightPart_HeroInfoView_NameLabel:setText(nameInfo)
    
    local nextNameInfo = ""
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        nextNameInfo = HeroBaseInfo.name .. "+" .. HeroDataInfo.ADV_LV
    else
        nextNameInfo = HeroBaseInfo.name .. "+" .. HeroDataInfo.ADV_LV + 1
    end
    MainWindow_RightPart_HeroInfoView_NewNameLabel:setText(nextNameInfo)
end

function ConfigWindowStatus()
    MainWindow_RightPart_HeroInfoView_NeedMaterialLabel:setText(GetMultiLang("ml_HeroBreakthroughWindow&&need_material_hint"))
    MainWindow_RightPart_TrainingInfoView_HintLabel:setText(GetMultiLang("ml_HeroBreakthroughWindow&&breakThrough_hint"))
    MainWindow_RightPart_SaveBtn:setText(GetMultiLang("ml_HeroBreakthroughWindow&&advance_button"))
    MainWindow_RightPart_TrainingButton:setText(GetMultiLang("ml_HeroBreakthroughWindow&&goto_train"))
    MainWindow_LeftPart_DescriptionInfo:setText(GetMultiLang("ml_HeroManagerWindow&&heroBreakThroughBtn"))
    MainWindow_ResultView_ResultLabel:setText(GetMultiLang("ml_HeroBreakthroughWindow&&training_value_up"))
    
    MainWindow_ResultView_HPTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&hp"))
    MainWindow_ResultView_AttackTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&attack"))
    MainWindow_ResultView_DefTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&defense"))
    MainWindow_ResultView_RecoverTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&recovery"))
    MainWindow_ResultView_SpeedTitle:setText(GetMultiLang("ml_UpgradeHeroWindow&&speed"))
end

function ConfigHeroInfoView()
    HPLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&hp") .. " " .. roundNumber(HeroDataInfo.HEALTH_POINT))
    AttackLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&attack") .. " " .. roundNumber(HeroDataInfo.ATK_POINT))
    DefLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&defense") .. " " .. roundNumber(HeroDataInfo.DEF_POINT))
    RecoverLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&recovery") .. " " .. roundNumber(HeroDataInfo.RECU_POINT))
    SpeedLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&speed") .. " " .. roundNumber(HeroDataInfo.SPEED))
    
    local currentHeroData
    local currentHeroJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID)
    XCLOG("currentHeroJson: " .. currentHeroJson)
    if currentHeroJson ~= nil then
        currentHeroData = json4lua_decode(currentHeroJson)
        if currentHeroData.advLevel < MaxAdvanceLevel then
            currentHeroData.advLevel = currentHeroData.advLevel + 1
        end
    end
    NextDataInfo = GetCardUINewAttrib(HeroID,currentHeroData)
    NextHPLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&hp") .. " " .. roundNumber(NextDataInfo.HEALTH_POINT))
    NextAttackLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&attack") .. " " .. roundNumber(NextDataInfo.ATK_POINT))
    NextDefLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&defense") .. " " .. roundNumber(NextDataInfo.DEF_POINT))
    NextRecoverLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&recovery") .. " " .. roundNumber(NextDataInfo.RECU_POINT))
    NextSpeedLabel:setText(GetMultiLang("ml_UpgradeHeroWindow&&speed") .. " " .. roundNumber(NextDataInfo.SPEED))
end

function ConfigAdvanceInfo()
    local nextLevel = 0
    local percentHintInfo = ""
    local labelColor = FONT_COLOR_GREEN
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        nextLevel = MaxAdvanceLevel
    else
        nextLevel = HeroDataInfo.ADV_LV+1
    end
    AdvanceBaseInfo = {}
    local nextAdvJson = DataCenterGetUserArchiveObjectString("card_advance_level&&" .. nextLevel)
    if nextAdvJson ~= nil then
        AdvanceBaseInfo = json4lua_decode(nextAdvJson)
    end
    local nextAddValue = 0
    for i,currentAdv in ipairs(AdvanceBaseInfo.advAttrs) do
        nextAddValue = currentAdv[2]
        break
    end
    
    local currentAddValue = 0
    local currentAdvanceBaseInfo = {}
    local currentAdvJson = DataCenterGetUserArchiveObjectString("card_advance_level&&" .. HeroDataInfo.ADV_LV)
    if currentAdvJson ~= nil then
        currentAdvanceBaseInfo = json4lua_decode(currentAdvJson)
        for i,currentAdv in ipairs(currentAdvanceBaseInfo.advAttrs) do
            currentAddValue = currentAdv[2]
            break
        end
    end
    AddPercent = nextAddValue - currentAddValue
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        labelColor = FONT_COLOR_RED
        percentHintInfo = GetMultiLang("ml_HeroBreakthroughWindow&&reach_max")
    else
        labelColor = FONT_COLOR_GREEN
        percentHintInfo = GetMultiLang2("ml_HeroBreakthroughWindow&&advance_percent",1, AddPercent*100 .. "%")
    end
    MainWindow_RightPart_HeroInfoView_AdvancePercentHint:setText(percentHintInfo)
    MainWindow_RightPart_HeroInfoView_AdvancePercentHint:setColor(labelColor)
end

function ConfigMaterialInfo()
    for key in pairs(AdvanceBaseInfo.requireItems) do
        MaterialID = key
        MaterialCount = AdvanceBaseInfo.requireItems[key].value
    end
    
    local currentItemInfo = GetItemBaseById(MaterialID)
    local iconURL = ITEM_TYPE_TO_RES_PATH[currentItemInfo.type] .. currentItemInfo.icon
    thisGroup:RetainDynamicImage(iconURL)
    MaterialIcon:setImage(iconURL)
    
    MainWindow_RightPart_HeroInfoView_MaterialNameLabel:setText(currentItemInfo.name)
    OwnMaterialCount = GetItemCountByBaseID( MaterialID )
    MainWindow_RightPart_HeroInfoView_MaterialCountLabel:setText(OwnMaterialCount .. " / " .. MaterialCount)
    if OwnMaterialCount >= MaterialCount then
        MainWindow_RightPart_HeroInfoView_MaterialCountLabel:setColor(FONT_COLOR_WHITE)
    else
        MainWindow_RightPart_HeroInfoView_MaterialCountLabel:setColor(FONT_COLOR_RED)
    end
    
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        MainWindow_RightPart_HeroInfoView_NeedMaterialLabel:setHide(true)
        MainWindow_RightPart_HeroInfoView_MaterialBg:setHide(true)
        MaterialIcon:setHide(true)
        MainWindow_RightPart_HeroInfoView_MaterialNameLabel:setHide(true)
        MainWindow_RightPart_HeroInfoView_MaterialCountLabel:setHide(true)
        MainWindow_RightPart_HeroInfoView_MaterialBtn:setHide(true)
    else
        MainWindow_RightPart_HeroInfoView_NeedMaterialLabel:setHide(false)
        MainWindow_RightPart_HeroInfoView_MaterialBg:setHide(false)
        MaterialIcon:setHide(false)
        MainWindow_RightPart_HeroInfoView_MaterialNameLabel:setHide(false)
        MainWindow_RightPart_HeroInfoView_MaterialCountLabel:setHide(false)
        MainWindow_RightPart_HeroInfoView_MaterialBtn:setHide(false)
    end
end

function OnMaterialClick(self)
    XCLOG("OnMaterialClick")
    local currentItemInfo = GetItemBaseById(MaterialID)
    local iconURL = ITEM_TYPE_TO_RES_PATH[currentItemInfo.type] .. currentItemInfo.icon
    XCLOG("currentItemInfo.desc2: " .. currentItemInfo.desc2 )
    ShowToolTipCenter(iconURL, currentItemInfo.name, currentItemInfo.desc2,MaterialID)
end

function ConfigBreakThroughInfo()
    MaxAdvanceLevel = GetGlobalSettingsByKey("maxAdvanceLevel")
    MaxTrainingValue = GetGlobalSettingsByKey("trainLimitInit") + GetGlobalSettingsByKey("trianLimitPerAdvlevel") * HeroDataInfo.ADV_LV + GetGlobalSettingsByKey("trainLimitPerLevel") * (HeroDataInfo.LEVEL - 1)
    MaxTrainingValueHP = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange1")
    MaxTrainingValueAttack = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange2")
    MaxTrainingValueDef = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange3")
    MaxTrainingValueRec = MaxTrainingValue * GetGlobalSettingsByKey("trainExchange4")
    
    local nextAdvLevel = 0
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        nextAdvLevel = MaxAdvanceLevel
    else
        nextAdvLevel = HeroDataInfo.ADV_LV + 1
    end
    NextMaxTrainingValue = GetGlobalSettingsByKey("trainLimitInit") + GetGlobalSettingsByKey("trianLimitPerAdvlevel") * nextAdvLevel + GetGlobalSettingsByKey("trainLimitPerLevel") * (HeroDataInfo.LEVEL - 1)
    NextMaxTrainingValueHP = NextMaxTrainingValue * GetGlobalSettingsByKey("trainExchange1")
    NextMaxTrainingValueAttack = NextMaxTrainingValue * GetGlobalSettingsByKey("trainExchange2")
    NextMaxTrainingValueDef = NextMaxTrainingValue * GetGlobalSettingsByKey("trainExchange3")
    NextMaxTrainingValueRec = NextMaxTrainingValue * GetGlobalSettingsByKey("trainExchange4")
    
    MainWindow_RightPart_TrainingInfoView_MaxHP:setText(GetMultiLang("ml_HeroFullInfoWindow&&hp") .. " " .. MaxTrainingValueHP)
    MainWindow_RightPart_TrainingInfoView_NewMaxHP:setText(NextMaxTrainingValueHP)
    MainWindow_RightPart_TrainingInfoView_MaxAttack:setText(GetMultiLang("ml_HeroFullInfoWindow&&attack") .. " " .. MaxTrainingValueAttack)
    MainWindow_RightPart_TrainingInfoView_NewMaxAttack:setText(NextMaxTrainingValueAttack)
    MainWindow_RightPart_TrainingInfoView_MaxDef:setText(GetMultiLang("ml_HeroFullInfoWindow&&defense") .. " " .. MaxTrainingValueDef)
    MainWindow_RightPart_TrainingInfoView_NewMaxDef:setText(NextMaxTrainingValueDef)
    MainWindow_RightPart_TrainingInfoView_MaxRecover:setText(GetMultiLang("ml_HeroFullInfoWindow&&recovery") .. " " .. MaxTrainingValueRec)
    MainWindow_RightPart_TrainingInfoView_NewMaxRecover:setText(NextMaxTrainingValueRec)
end

function RefreshButtons()
    if HeroDataInfo.ADV_LV >= MaxAdvanceLevel then
        MainWindow_RightPart_SaveBtn:setHide(true)
    else
        MainWindow_RightPart_SaveBtn:setHide(false)
    end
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

function OnBuyMaterialPressed( self )
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_TREASURE_BOX )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    showWindow("ActivitysWindow",false,true)
end

function OnAdcanceHero(self)
    if OwnMaterialCount < MaterialCount then
        if GetIsForAppStoreReview() == true then
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HeroBreakthroughWindow&&material_not_enough") ,nil,nil,nil,nil,false )
        else
            ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HeroBreakthroughWindow&&material_not_enough") ,nil,nil,OnBuyMaterialPressed,nil )
        end
        
        return
    end
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true )
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Card.advacneCard"
    DataTable[2] = { HeroID }
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "HandleJson For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnAdvanceCallback", 1)
end

function OnAdvanceCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local callBackData = json4lua_decode(dataJson)
        XCLOG("HandledataJson: " .. dataJson)
        
        local heroData = {}
        local currentHeroJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID)
        if currentHeroJson ~= nil then
            heroData = json4lua_decode(currentHeroJson)
        end
        heroData.advLevel = callBackData.card.advLevel
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroID, json4lua_encode(heroData))
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")

        ConfigResultView()
        ConfigUserItem()
        ConfigHeroBaseInfo()
        ConfigHeroName()
        ConfigAdvanceInfo()
        ConfigHeroInfoView()
        ConfigBreakThroughInfo()
        ConfigMaterialInfo()
        RefreshButtons()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock",true )
end

function ConfigResultView()
    ResultView:setHide(false)
    MainWindow_ResultView_HeroIconBG:setImage(HeroBgUrl)
    MainWindow_ResultView_HeroIcon:setImage(HeroImageUrl)
    MainWindow_ResultView_HeroFrameIcon:setImage(HeroFrameUrl)
    MainWindow_ResultView_HeroTypeIcon:setImage(HeroTypeUrl)
    MainWindow_ResultView_NameLabel:setText(HeroBaseInfo.name .. " + " .. HeroDataInfo.ADV_LV + 1)
    MainWindow_ResultView_OKBtn:setText(GetMultiLang("ml_GeneralLang&&ok"))

    MainWindow_ResultView_HPLabel:setText(roundNumber(HeroDataInfo.HEALTH_POINT))
    MainWindow_ResultView_AttackLabel:setText(roundNumber(HeroDataInfo.ATK_POINT))
    MainWindow_ResultView_DefLabel:setText(roundNumber(HeroDataInfo.DEF_POINT))
    MainWindow_ResultView_RecoverLabel:setText(roundNumber(HeroDataInfo.RECU_POINT))
    MainWindow_ResultView_SpeedLabel:setText(roundNumber(HeroDataInfo.SPEED))
    
    MainWindow_ResultView_NextHPLabel:setText(roundNumber(NextDataInfo.HEALTH_POINT))
    MainWindow_ResultView_NextAttackLabel:setText(roundNumber(NextDataInfo.ATK_POINT))
    MainWindow_ResultView_NextDefLabel:setText(roundNumber(NextDataInfo.DEF_POINT))
    MainWindow_ResultView_NextRecoverLabel:setText(roundNumber(NextDataInfo.RECU_POINT))
    MainWindow_ResultView_NextSpeedLabel:setText(roundNumber(NextDataInfo.SPEED))
    
    MainWindow_ResultView_HPAdd:setText("( +" .. AddPercent*100 .. "%" .. " )")
    MainWindow_ResultView_AttackAdd:setText("( +" .. AddPercent*100 .. "%" .. " )")
    MainWindow_ResultView_DefAdd:setText("( +" .. AddPercent*100 .. "%" .. " )")
    MainWindow_ResultView_RecoverAdd:setText("( +" .. AddPercent*100 .. "%" .. " )")
    MainWindow_ResultView_SpeedAdd:setText("( +" .. AddPercent*100 .. "%" .. " )")
end

function OnConfirmResult(self)
    ResultView:setHide(true)
end

function OnGotoTraining(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( HeroID )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroTrainingWindow" )
    showWindow("HeroTrainingWindow",false,true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















