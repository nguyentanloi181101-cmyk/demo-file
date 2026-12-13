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
LeftPartView        = nil
RightPartView       = nil
LeftPartPositionX   = nil
RightPartPositionX  = nil
ChoosedHero         = nil
ProfessionType      = nil
ChoosedHeroBase     = nil
HasChanged          = false
ItemCount           = nil
ItemID              = nil
ItemCostCount       = 0
NewChoosedHero      = nil
NewProfessionType   = nil
HeroCardData        = nil
ParticleFXView      = nil
ParticleFXView2     = nil
StarLevel           = nil
HasConfiged         = false

CardTypeIconSrcs = {}
CardTypeIconSrcs[1] = "png/ui/windows/HeroFullInfoWindow/type_icon_hp.png"
CardTypeIconSrcs[2] = "png/ui/windows/HeroFullInfoWindow/type_icon_attack.png"
CardTypeIconSrcs[3] = "png/ui/windows/HeroFullInfoWindow/type_icon_defense.png"
CardTypeIconSrcs[4] = "png/ui/windows/HeroFullInfoWindow/type_icon_recovery.png"
CardTypeIconSrcs[5] = "png/ui/windows/HeroFullInfoWindow/type_icon_speed.png"

FONT_TYPE = "Default-20"
FONT_SIZE = 20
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
    ConfigWindowStatus()
    ConfigChoosedHeroInfo()
    ConfigChangeHeroView()
    ConfigTitleInfo()
    ConfigHeroInfo()
    ConfigItemCount()
    ConfigNewTypeHeroInfo()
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
        HeroID = is:readUTF8()
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
    end
end

function InitViewTarget()
    LeftPartView        = MainWindow_LeftPart
	RightPartView       = MainWindow_RightPart
    FightView           = MainWindow_RightPart_FightView
    NewFightView        = MainWindow_RightPart_NewFightView
    ChangeTypeButton    = MainWindow_RightPart_ChangeTypeButton
    
    ParticleFXView      = MainWindow_RightPart_ParticleFX:addControl("ParticleView")
    ParticleFXView:setSize(10, 10)
    ParticleFXView:setHide(true)
    
    ParticleFXView2 = MainWindow_RightPart_ParticleFX2:addControl("ParticleView")
    ParticleFXView2:setSize(10, 10)
    ParticleFXView2:setHide(true)

    StartSoundID	= LoadSoundEffect("audio/SoundEffect/CallHeroStart.mp3")
end

function ClearWindow()
    HasChanged = false
    FightView:deleteAllSubView()
    NewFightView:deleteAllSubView()
    thisGroup:ReleaseAllDynamicImage()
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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ChangeHeroTypeWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    if (LastWindowName == "HeroFullInfoWindow") then
        sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)
    end
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigWindowStatus()
    if HasConfiged == false then
        ChangeTypeButton:setText( GetMultiLang( "ml_HeroManagerWindow&&changeTypeBtn") )
        MainWindow_RightPart_HeroInfo_HpTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&hp"))
        MainWindow_RightPart_HeroInfo_DamageTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&attack"))
        MainWindow_RightPart_HeroInfo_DefenseTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&defense"))
        MainWindow_RightPart_HeroInfo_RecoverTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&recovery"))
        MainWindow_RightPart_HeroInfo_SpeedTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&speed"))
        MainWindow_RightPart_HeroInfo_CriticalTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&critical_rate"))
        MainWindow_RightPart_HeroInfo_CriticalDamageTitle:setText( GetMultiLang( "ml_HeroFullInfoWindow&&critical_damage") )
        
        MainWindow_RightPart_NewHeroInfo_HpTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&hp"))
        MainWindow_RightPart_NewHeroInfo_DamageTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&attack"))
        MainWindow_RightPart_NewHeroInfo_DefenseTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&defense"))
        MainWindow_RightPart_NewHeroInfo_RecoverTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&recovery"))
        MainWindow_RightPart_NewHeroInfo_SpeedTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&speed"))
        MainWindow_RightPart_NewHeroInfo_CriticalTitle:setText(GetMultiLang( "ml_HeroFullInfoWindow&&critical_rate"))
        MainWindow_RightPart_NewHeroInfo_CriticalDamageTitle:setText( GetMultiLang( "ml_HeroFullInfoWindow&&critical_damage") )
        
        MainWindow_RightPart_Itemlabel:setEnable(false)

        HasConfiged = true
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

function ConfigChoosedHeroInfo()
    local ChoosedHeroJson = DataCenterGetCardUIAttrib(HeroID)
    ChoosedHero = json4lua_decode(ChoosedHeroJson)
    
    local ChoosedHeroBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. ChoosedHero.BASE_ID)
    ChoosedHeroBase = json4lua_decode(ChoosedHeroBaseJson)

    local heroCardDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID)
    HeroCardData  = json4lua_decode(heroCardDataJson)
    ProfessionType = HeroCardData.profession
end

function ConfigChangeHeroView()
    local elementType = "fire"
    local imageUrl = nil
    if ChoosedHeroBase ~= nil and ChoosedHeroBase.resID ~= "" then
        elementType = CARD_ELEMENT_DICT[ChoosedHeroBase.elementAttr]
        imageUrl = "png/role/" .. RoleResIDFilter(ChoosedHeroBase.resID) .. "/portrait/" .. "3.png"
    end
    if imageUrl ~= nil then
        thisGroup:RetainDynamicImage(imageUrl)
        MainWindow_RightPart_HeroIcon:setImage(imageUrl)
    end

    local bgUrl, frameUrl = GetCardFrameByQuality(ChoosedHeroBase.talent)
    local typeUrl = "png/ui/icons/element_" .. elementType .. ".png"
    thisGroup:RetainDynamicImage(bgUrl)
    thisGroup:RetainDynamicImage(frameUrl)
    thisGroup:RetainDynamicImage(typeUrl)
    MainWindow_RightPart_HeroIconBG:setImage(bgUrl)
    MainWindow_RightPart_HeroFrameIcon:setImage(frameUrl)
    MainWindow_RightPart_HeroTypeIcon:setImage(typeUrl)

    local startCount = ChoosedHeroBase.starLevel
    MainWindow_RightPart_Star1:setHide(true)
    MainWindow_RightPart_Star2:setHide(true)
    MainWindow_RightPart_Star3:setHide(true)
    MainWindow_RightPart_Star4:setHide(true)
    MainWindow_RightPart_Star5:setHide(true)
    MainWindow_RightPart_Star6:setHide(true)
    MainWindow_RightPart_Star7:setHide(true)
    MainWindow_RightPart_Star8:setHide(true)
    MainWindow_RightPart_Star9:setHide(true)
    MainWindow_RightPart_Star10:setHide(true)

    if startCount == 1 then
        MainWindow_RightPart_Star1:setHide(false)
    elseif startCount == 2 then
        MainWindow_RightPart_Star2:setHide(false)
    elseif startCount == 3 then
        MainWindow_RightPart_Star3:setHide(false)
    elseif startCount == 4 then
        MainWindow_RightPart_Star4:setHide(false)
    elseif startCount == 5 then
        MainWindow_RightPart_Star5:setHide(false)
    elseif startCount == 6 then
        MainWindow_RightPart_Star6:setHide(false)
    elseif startCount == 7 then
        MainWindow_RightPart_Star7:setHide(false)
    elseif startCount == 8 then
        MainWindow_RightPart_Star8:setHide(false)
    elseif startCount == 9 then
        MainWindow_RightPart_Star9:setHide(false)
    elseif startCount == 10 then
        MainWindow_RightPart_Star10:setHide(false)
    end
end

function ConfigNewChoosedHeroInfo()
    local ChoosedHeroJson = DataCenterGetCardUIAttrib(HeroID)
    NewChoosedHero = json4lua_decode(ChoosedHeroJson)

    local professionJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroID .. "&&profession")
    NewProfessionType  = json4lua_decode(professionJson)
    XCLOG("NewProfessionType: " .. NewProfessionType)
end

function ConfigTitleInfo()
    local cardNum = ChoosedHeroBase.cardNum;
	if cardNum<10 then
		cardNum = "00" .. cardNum
	elseif cardNum<100 then
		cardNum = "0" .. cardNum
	end
    MainWindow_LeftPart_CIDNumber:setText( GetMultiLang2( "ml_ChangeHeroTypeWindow&&hero_cid", 1, cardNum) )
    local nameInfo = ChoosedHeroBase.name
    if ChoosedHero.ADV_LV > 0 then
        nameInfo = nameInfo .. " + " .. ChoosedHero.ADV_LV
    end
    MainWindow_LeftPart_HeroName:setText( nameInfo )
    
    local ImageSrc = "png/ui/icons/element_" .. CARD_ELEMENT_DICT[ChoosedHeroBase.elementAttr] .. ".png"
    thisGroup:RetainDynamicImage(ImageSrc)
    MainWindow_LeftPart_ElementTypeIcon:setImage(ImageSrc)
    
    MainWindow_LeftPart_StarView:deleteAllSubView()
    local posX = 0
    local starUrl = ""
    maxLevel = ChoosedHeroBase.maxStarLevel
    StarLevel = ChoosedHeroBase.starLevel
   if StarLevel < 6 then
        if maxLevel > 5 then
            maxLevel = 5
        end
        for i=1, maxLevel do
            if i <= StarLevel then
                starUrl = "png/ui/icons/star_rare_on.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( MainWindow_LeftPart_StarView, i, posX, 0, 27, 28, false, false, false, starUrl)
            posX = posX + 27
        end
    else
        StarLevel = StarLevel - 5
        for i=1,5 do
            if i <= StarLevel then
                starUrl = "png/ui/icons/star_rare_on.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( MainWindow_LeftPart_StarView, i, posX, 0, 32, 32, false, false, false, starUrl)
            posX = posX + 27
        end
    end
    MainWindow_LeftPart_StarView:setSize(posX,30)
end

function ConfigHeroInfo()
    MainWindow_RightPart_HeroInfo_CurrentHp:setText(roundNumber(ChoosedHero.HEALTH_POINT))
    MainWindow_RightPart_HeroInfo_CurrentDamage:setText(roundNumber(ChoosedHero.ATK_POINT))
    MainWindow_RightPart_HeroInfo_CurrentDefense:setText(roundNumber(ChoosedHero.DEF_POINT))
    MainWindow_RightPart_HeroInfo_CurrentRecover:setText(roundNumber(ChoosedHero.RECU_POINT))
    MainWindow_RightPart_HeroInfo_CurrentSpeed:setText(roundNumber(ChoosedHero.SPEED))
    MainWindow_RightPart_HeroInfo_CurrentCritical:setText((ChoosedHero.CRITICAL_RATE)*100 .. "%")
    MainWindow_RightPart_HeroInfo_CurrentCriticalDamage:setText( (ChoosedHero.CRITICAL_DMG_ADD*100) .. "%" )
    
    local ImageSrc = CardTypeIconSrcs[ProfessionType]
    thisGroup:RetainDynamicImage(ImageSrc)
    MainWindow_RightPart_TypeIcon:setImage(ImageSrc)
    
    local fightValue = tonumber(ChoosedHero.BATTLE_RATING)
    local numLen = string.len(fightValue)
    local value = nil
    local xOffset = 0
    for i=1, numLen do
        value = tonumber(string.sub(fightValue, i, i))
        AddImageView( FightView, value, xOffset, 0, 31, 40, false, false, false, "png/ui/numbers/fightingNum/" .. value .. ".png")
        xOffset = xOffset + 18
    end
    FightView:setSize(xOffset+13,40)
    local xPos = 122 + (115 - (xOffset+13))/2
    FightView:setX( xPos )
end

function ConfigNewTypeHeroInfo()
    MainWindow_RightPart_Itemlabel:setText( GetMultiLang2( "ml_ChangeHeroTypeWindow&&item_count", 2, ItemCount, ItemCostCount) )
    local ImageSrc = ""
    if HasChanged == false then
        MainWindow_RightPart_NewHeroInfo_CurrentHp:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentDamage:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentDefense:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentRecover:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentSpeed:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentCritical:setText("????")
        MainWindow_RightPart_NewHeroInfo_CurrentCriticalDamage:setText("????")
        ImageSrc = "png/ui/words/not_sure.png"
        MainWindow_RightPart_NewTypeIcon:setSize(50,24)
        MainWindow_RightPart_NewTypeIcon:setY(197)
        MainWindow_RightPart_FightingNotSure:setHide(false)
    else
        ConfigNewChoosedHeroInfo()
        MainWindow_RightPart_NewHeroInfo_CurrentHp:setText(roundNumber(NewChoosedHero.HEALTH_POINT))
        MainWindow_RightPart_NewHeroInfo_CurrentDamage:setText(roundNumber(NewChoosedHero.ATK_POINT))
        MainWindow_RightPart_NewHeroInfo_CurrentDefense:setText(roundNumber(NewChoosedHero.DEF_POINT))
        MainWindow_RightPart_NewHeroInfo_CurrentRecover:setText(roundNumber(NewChoosedHero.RECU_POINT))
        MainWindow_RightPart_NewHeroInfo_CurrentSpeed:setText(roundNumber(NewChoosedHero.SPEED))
        MainWindow_RightPart_NewHeroInfo_CurrentCritical:setText((NewChoosedHero.CRITICAL_RATE)*100 .. "%")
        MainWindow_RightPart_NewHeroInfo_CurrentCriticalDamage:setText( (NewChoosedHero.CRITICAL_DMG_ADD*100) .. "%" )
        ImageSrc = CardTypeIconSrcs[NewProfessionType]
        MainWindow_RightPart_NewTypeIcon:setSize(68,62)
        MainWindow_RightPart_NewTypeIcon:setY(175)
        
        MainWindow_RightPart_FightingNotSure:setHide(true)
        NewFightView:deleteAllSubView()
        local newFightValue = tonumber(NewChoosedHero.BATTLE_RATING)
        local numLen = string.len(newFightValue)
        local value = nil
        local xOffset = 0
        for i=1, numLen do
            value = tonumber(string.sub(newFightValue, i, i))
            AddImageView( NewFightView, value, xOffset, 0, 31, 40, false, false, false, "png/ui/numbers/fightingNum/" .. value .. ".png")
            xOffset = xOffset + 18
        end
        NewFightView:setSize(xOffset+13,40)
        local xPos = 462 + (115 - (xOffset+13))/2
        NewFightView:setX( xPos )
    end

    thisGroup:RetainDynamicImage(ImageSrc)
    MainWindow_RightPart_NewTypeIcon:setImage(ImageSrc)
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function OnChangeButtonPressed( self )
    if ItemCount < ItemCostCount then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_ChangeHeroTypeWindow&&item_not_enough"), nil, nil, OnBuyButtonPressed, nil )
    else
        MainWindow:setEnable(false)
        local DataTable = {}
        DataTable[1] = "Card.resetProfession"
        DataTable[2] = { tonumber(HeroID) }
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestCallback", 1)
    end
end

function OnRequestCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        local CallBackData = json4lua_decode(dataJson)
        HeroCardData.profession = CallBackData.profession
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroID .. "&&profession", HeroCardData.profession)
        --更新战力
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        
        ItemCount = ItemCount - ItemCostCount
        HasChanged = true
        
        PlaySoundEffect(StartSoundID, false)
        ParticleFXView:setHide(false)
        ParticleFXView:setParticleAciton("UI-bagua3")
        ParticleFXView:setParticleLoop(1)
        ParticleFXView:setParticleCallback("onParticl1CallBack")
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function onParticl1CallBack()
    ConfigNewTypeHeroInfo()
    ParticleFXView:setHide(true)

    ParticleFXView2:setHide(false)
    ParticleFXView2:setParticleAciton("chongzhichenggong")
    ParticleFXView2:setParticleLoop(1)
    ParticleFXView2:setParticleCallback("onParticl2CallBack")
end

function onParticl2CallBack()
    MainWindow:setEnable(true)
    ParticleFXView2:setHide(true)
end

function OnBuyButtonPressed( self )
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( ItemID )
	local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow")
    showWindow("ShopWindow",true,true)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

-- *************************************************
-- 获取item数量
-- *************************************************

function ConfigItemCount()
    local needMaterialJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. StarLevel .. "&&resetMaterial")
    local needMaterial = json4lua_decode(needMaterialJson)
    for key in pairs(needMaterial) do
        ItemID = tonumber(key)
        ItemCostCount = needMaterial[key].value
    end

    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local UserItem = json4lua_decode(UserItemJson)
    if UserItem == nil then
        UserItem = {}
    end
    local count = 0
    for key in pairs(UserItem) do
        if tonumber(UserItem[key].itemId) == ItemID then
            count = count + UserItem[key].count
        end
    end
    ItemCount = count
end

















