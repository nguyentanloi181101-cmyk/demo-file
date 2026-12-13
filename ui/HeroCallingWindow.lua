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
GroupInitialized            = false

LastWindowName              = nil
HeroID                  = nil
HeroCardID              = nil

LeftPartView            = nil 
RightPartView           = nil 
BottomPartView          = nil
LeftPartShowPositionX	= 0
LeftPartHidePositionX   = 0
LeftPartPositionY   = 0

RightPartShowPositionX	= 0
RightPartHidePositionX  = 0
RightPartPositionY	= 0

ParticleFXView			= nil
ParticleFXView1			= nil


StartSoundID			= nil
OpenDoorSoundID			= nil
SummonSoundID			= nil

EffectType              = nil
CallingHeroType         = nil
IsLowDevice             = nil
-- ************************************************************************************************************************************
-- CODE SEGMENT 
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


function onShow()
	XCLOG("OK IN ONSHOW")
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    ConfigDoorsType()
	Start()
    HideImproveFightTip()
end

function onHide()
    ShowImproveFightTip()
end

function onLoad()
	XCLOG("OK IN ONLOAD")
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    
    TimerInitialization()
    
    StartSoundID	= LoadSoundEffect("audio/SoundEffect/CallHeroStart.mp3")
    OpenDoorSoundID = LoadSoundEffect("audio/SoundEffect/CallHeroOpenDoor.mp3")
    SummonSoundID	= LoadSoundEffect("audio/SoundEffect/bf251_se_whiteout.mp3")
   
    LeftPartView = MainWindow_TopLeftPanel 
    RightPartView = MainWindow_TopRightPanel 
    
    AnimateOnShowInitialization()
    
    MainWindow_TaijiCenter_Taiji:setRotate(90)
	
	ParticleFXView = MainWindow_ParticleFX:addControl("ParticleView")
    ParticleFXView:setTag("pv")
    ParticleFXView:setSize(10, 10)
    ParticleFXView:setPosition(0, 15)
    ParticleFXView:setHide(true)

    ParticleFXView1 = MainWindow_ParticleFX2:addControl("ParticleView")
    ParticleFXView1:setTag("pv")
    ParticleFXView1:setSize(10, 10)
    ParticleFXView1:setPosition(0, 0)
    ParticleFXView1:setHide(true)

        
    MainWindow_ParticleFX:setRenderScaleAnchor(ANCHOR_CENTER)
    MainWindow_ParticleFX:setRenderScale(2.0)
    

    MainWindow_ParticleFX2:setRenderScaleAnchor(ANCHOR_CENTER)
    MainWindow_ParticleFX2:setRenderScale(2.3)
    
    IsLowDevice = lowDevicePerformance()
end
 

function OnGoBackButtonPressed(s)
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
	LastWindowName = "HomeWindow"
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

function AnimateOnShowInitialization()
	
	LeftPartShowPositionX	= LeftPartView:getX()
	LeftPartHidePositionX   = -sw
	LeftPartPositionY   	= LeftPartView:getY()

	RightPartShowPositionX	= RightPartView:getX()
	RightPartHidePositionX  = sw + 1
	RightPartPositionY		= RightPartView:getY()
	
end

function onEvent(msgid, is)
    if msgid == EVENT_CALLING_HERO_TYPE then
        CallingHeroType = is:readUTF8()
        if CallingHeroType == "tenCalls" then
            ConfigEffectType()
        end
   	elseif msgid == EVENT_SEND_HEROID then
        HeroCardID = nil
        HeroID = is:readUTF8()
        ConfigEffectType()
    elseif msgid == EVENT_SEND_CARDID then
        HeroID = nil
        HeroCardID = is:readUTF8()
        ConfigEffectType()
    end
end  


function PrepareToStart()
    MainWindow_TaijiCenter_Taiji:setRotate(90)
    MainWindow_TaijiCenter:setHide(false)
    LeftPartView:setPosition(LeftPartShowPositionX, LeftPartPositionY)
	RightPartView:setPosition(RightPartShowPositionX, RightPartPositionY)
end

function ConfigDoorsType()
    local rightDoorUrl = nil
    local leftDoorUrl = nil
    if CallingHeroType == "common" then
        rightDoorUrl = "png/ui/windows/HeroCallingWindow/taiji_door_right.png"
        leftDoorUrl = "png/ui/windows/HeroCallingWindow/taiji_door_left.png"
    elseif CallingHeroType == "higher" or CallingHeroType == "tenCalls" then
        rightDoorUrl = "png/ui/windows/HeroCallingWindow/higher_taiji_door_right.png"
        leftDoorUrl = "png/ui/windows/HeroCallingWindow/higher_taiji_door_left.png"
    end
    thisGroup:RetainImage(rightDoorUrl)
    thisGroup:RetainImage(leftDoorUrl)
    MainWindow_TopRightPanel_TaijiDoorRight:setImage(rightDoorUrl)
    MainWindow_TopLeftPanel_TaijiDoorLeft:setImage(leftDoorUrl)
end

function Start()
	PlaySoundEffect(StartSoundID, false)
	PrepareToStart()
	MainWindow:setDelayEvent(1.0, "RotateTaiji", 0)
	PlayFX1()
end

function PlayFX1()
    local baguaType = 1
    if CallingHeroType == "common" then
        baguaType = 1
    elseif CallingHeroType == "higher" then
        baguaType = 2
    elseif CallingHeroType == "tenCalls" then
        baguaType = 4
    end
    if IsLowDevice == false then
        ParticleFXView:setHide(false)
        ParticleFXView:setParticleAciton("UI-bagua" .. baguaType)
        ParticleFXView:setParticleLoop(1)
    end
end

function RotateTaiji()
	MainWindow_TaijiCenter_Taiji:setRotateTrans(90, 0, ANCHOR_CENTER, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.5, 0, "", "", "WhenRotateTaijiDone", 0)
end

function WhenRotateTaijiDone()
	MainWindow_TaijiCenter:setHide(true)
	OpenDoor1Delay()
end

function OpenDoor1Delay()
    MainWindow:setDelayEvent(0.2, "OpenDoor1", 0)
end

function OpenDoor1()
	PlaySoundEffect(OpenDoorSoundID, false)
	LeftPartView:setPositionTrans(LeftPartShowPositionX, LeftPartPositionY, LeftPartShowPositionX - 2, LeftPartPositionY, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartShowPositionX, RightPartPositionY, RightPartShowPositionX + 2, RightPartPositionY, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "OpenDoor2Delay", 0)
end

function OpenDoor2Delay()
    PlayFX2()
    MainWindow:setDelayEvent(1.2, "OpenDoor2", 0)
end


function OpenDoor2()

	PlaySoundEffect(SummonSoundID, false)
	LeftPartView:setPositionTrans(LeftPartShowPositionX - 2, LeftPartPositionY, LeftPartHidePositionX, LeftPartPositionY, TWEEN_TYPE_SINE, TWEEN_DIR_EASEIN, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, 1.5, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartShowPositionX + 2, RightPartPositionY, RightPartHidePositionX, RightPartPositionY, TWEEN_TYPE_SINE, TWEEN_DIR_EASEIN, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, 1.0, 0, "", "", "", 0)
end

function PlayFX2()
    if IsLowDevice == false then
        ParticleFXView1:setHide(false)
        ParticleFXView1:setParticleAciton("UI-kai" .. EffectType)
        ParticleFXView1:setParticleLoop(1)
    end
    MainWindow:setDelayEvent(2.1, "ShowHeroInfoWindow", 0)
end


function ShowHeroInfoWindow(self)
    if CallingHeroType == "tenCalls" then
        EffectType = 6
        sendEvent( EVENT_NEED_SHOW_CALLBUTTON, nil, "ShowNewHerosWindow" )
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "ShowNewHerosWindow" )
        bos:writeBool( true )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        LastWindowName = "NewHeroIntroWindow"

        local lastWindowBos = ByteArrayOutputStream()
        lastWindowBos:writeUTF8( "CallHeroWindow" )
        local lastWindowBis = OutputStreamToInputStream( lastWindowBos )
        sendEvent( EVENT_RECORD_LAST_WINDOW_FOR_NEWHEROINFO, lastWindowBis, "HeroFullInfoWindow" )
	
        local idBos = ByteArrayOutputStream()
        if HeroID ~= nil then
            idBos:writeUTF8( HeroID )
            local idBis = OutputStreamToInputStream( idBos )
            sendEvent( EVENT_SEND_HEROID, idBis, "NewHeroIntroWindow" )
        elseif HeroCardID ~= nil then
            idBos:writeUTF8( HeroCardID )
            local idBis = OutputStreamToInputStream( idBos )
            sendEvent( EVENT_SEND_CARDID, idBis, "NewHeroIntroWindow" )
        end
        --[[if CallingHeroType ~= "common" then
            sendEvent( EVENT_NEED_SHOW_CALLBUTTON, nil, "NewHeroIntroWindow" )
        end--]]

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( LastWindowName )
        bos:writeBool( false )
        bos:writeBool( false )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    end
end

function ConfigEffectType()
    if CallingHeroType == "tenCalls" then
        EffectType = 6
    else
        local cardId = ""
        if HeroID ~= nil then
            local currentHeroJson = DataCenterGetCardUIAttrib(HeroID)
            local currentHero = json4lua_decode(currentHeroJson)
            cardId = tostring(currentHero.BASE_ID)
        elseif HeroCardID ~= nil then
            cardId = HeroCardID
        end


        local talentJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId .. "&&talent")
        local talent = json4lua_decode(talentJson)
        
        if talent <= 10 then
            EffectType = 2
        elseif talent < 13 then
            EffectType = 3
        elseif talent < 15 then
            EffectType = 4
        else
            EffectType = 5
        end
    end
end













