-- FairyLand.lua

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



local FlashOutAlpha 	= 130
local NormalAlpha 		= 255
local FlashAdjustment 	= 15

BuildingIsShown = false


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


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	XCLOG("ok in fairyland onShow")
	EnableTimer(BuildingFloatingMainTimer)
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_CHATINGROOM , nil, "UIMainFrame",true)

    InitAllianceData()
end

function OnBackEndCallback(event, is)
	
end

function onHide()
	XCLOG("ok in fairyland onHide")
	MainFrame:setEnable(true)
	DisableTimer(BuildingFloatingMainTimer)
	sendEvent( EVENT_HIDE_CHATINGROOM , nil, "UIMainFrame",true)
end

function onLoad()
    XCLOG("OK IN VILLAGE onLoad")
	GeneralInitialization()
	MainInitialization()
	
    XCLOG("OK IN VILLAGE onLoad over")

    if IsHidePetFunction() == true or GetIsForAppStoreReview() == true then
    	MainFrame_5_ImgTitle:setHide(true)
		MainFrame_5_5:setHide(true)
		MainFrame_1_ImgTitle:setHide(true)
		MainFrame_1_1:setHide(true)
    else
		MainFrame_5_ImgTitle:setHide(false)
		MainFrame_5_5:setHide(false)
		MainFrame_1_ImgTitle:setHide(false)
		MainFrame_1_1:setHide(false)
    end
end


function GeneralInitialization()
	sw = UI:ScreenWidth()
	sh = UI:ScreenHeight()

	thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_ENTER_FAIRY_LAND, EVENT_ENTER_FAIRY_LAND)
	thisGroup:addListenerMsgRange(EVENT_LEAVE_ALLIANCE, EVENT_LEAVE_ALLIANCE)

	MainFrame_1:setRenderScaleX(0.7)
	MainFrame_1:setRenderScaleY(0.7)

	TimerInitialization()
	if AllianceBattleFunctionEnable() == false then
		MainFrame_6_ImgTitle:setHide(true)
	end
end

function MainInitialization()
	BuildingIsShown = false
	FXInitialization()
	BuildingFloatingInitialization()
end



function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
   		AllianceDetailData = nil
   		CheckAllianceDataFlag = true
   		FirstEnterFlag = false

	elseif msgid == EVENT_ENTER_FAIRY_LAND then
		XCLOG("FirstEnterFlag = true 1")
		FirstEnterFlag = true

	elseif msgid == EVENT_LEAVE_ALLIANCE then
		XCLOG(" in EVENT_LEAVE_ALLIANCE")
   		AllianceDetailData = nil
   		CheckAllianceDataFlag = true
   		FirstEnterFlag = false

   		sendEvent(EVENT_LEAVE_ALLIANCE, nil, "AllianceHallWindow", true)

    end
end  


-- *************************************************
-- onEvent Functions
-- *************************************************
FX1 = nil
FX2 = nil
FX3 = nil
FX4 = nil
FX5 = nil
FX6 = nil
function FXInitialization()
	FX4 = MainFrame_CloudFX:addControl("ParticleView")	-- 云
	FX4:setTag("")
	FX4:setSize(10, 10)
	FX4:setPosition(355, 245)
	FX4:setParticleAciton("pubu-4")
	FX4:setParticleLoop(-1)
	MainFrame_CloudFX:setAngle(-8)
	FX4:preWarmParticleView(30.0)
	
	FX1 = MainFrame_FX1:addControl("ParticleView")		-- 底层瀑布
	FX1:setTag("")
	FX1:setSize(10, 10)
	FX1:setPosition(320, 475)
	FX1:setParticleAciton("pubu-1")
	FX1:setParticleLoop(-1)
	MainFrame_FX1:setRenderScaleAnchor(ANCHOR_CENTER)
	MainFrame_FX1:setRenderScaleX(1.0)
	MainFrame_FX1:setRenderScaleY(1.5)
	
	-- FX2 = MainFrame_FX2:addControl("ParticleView")	-- 瀑布水花
	-- FX2:setTag("")
	-- FX2:setSize(10, 10)
	-- FX2:setPosition(320, 480)
	-- FX2:setParticleAciton("pubu-2")
	-- FX2:setParticleLoop(-1)
	-- MainFrame_FX2:setRenderScaleAnchor(ANCHOR_CENTER)
	-- MainFrame_FX2:setRenderScaleX(1.05)
	-- MainFrame_FX2:setRenderScaleY(1.55)
	
	FX3 = MainFrame_FX3:addControl("ParticleView")	-- 前端雾气
	FX3:setTag("")
	FX3:setSize(10, 10)
	FX3:setPosition(320, 400)
	FX3:setParticleAciton("pubu-3")
	FX3:setParticleLoop(-1)
	
	FX5 = MainFrame_FX5:addControl("ParticleView")  -- 飞鹤
	FX5:setTag("")
	FX5:setSize(10, 10)
	FX5:setPosition(320, 500)
	FX5:setParticleAciton("pubu-5")
	FX5:setParticleLoop(-1)
	
	FX6 = MainFrame_FX6:addControl("ParticleView")	-- 边上的小瀑布
	FX6:setTag("")
	FX6:setSize(10, 10)
	FX6:setPosition(345, 480)
	FX6:setParticleAciton("pubu-6")
	FX6:setParticleLoop(-1)
	MainFrame_FX6:setRenderScaleAnchor(ANCHOR_CENTER)
	MainFrame_FX6:setRenderScaleY(1.55)
end


BuildingNum						= 6
BuildingState 					= {}
BuildingFloatingMainTimer 		= nil

function BuildingFloatingInitialization()
	BuildingState[0] = {}
	BuildingState[0].view = MainFrame_1
	BuildingState[0].ox = MainFrame_1:getX()
	BuildingState[0].oy = MainFrame_1:getY()
	BuildingState[0].cx = BuildingState[0].ox
	BuildingState[0].cy = BuildingState[0].oy
	BuildingState[0].alpha = 255
	BuildingState[0].fxView = nil
	BuildingState[0].reflectionBaseLevel = 0
	BuildingState[0].reflectionView = nil
	BuildingState[0].reflectionViewOX = 0
	BuildingState[0].reflectionViewOY = 0
	BuildingState[0].reflectionViewCX = 0
	BuildingState[0].reflectionViewCY = 0
	BuildingState[0].reflectionViewAlpha = 0
	BuildingState[0].moving	= false
	BuildingState[0].flashing = false
	BuildingState[0].driftRange = 15
	BuildingState[0].startMoving = false
	BuildingState[0].driftTime = 3.0
	
	BuildingState[1] = {}
	BuildingState[1].view = MainFrame_2
	BuildingState[1].ox = MainFrame_2:getX()
	BuildingState[1].oy = MainFrame_2:getY()
	BuildingState[1].cx = BuildingState[1].ox
	BuildingState[1].cy = BuildingState[1].oy
	BuildingState[1].alpha = 255
	BuildingState[1].fxView = nil
	BuildingState[1].reflectionBaseLevel = 560
	BuildingState[1].reflectionView = MainFrame_r2
	BuildingState[1].reflectionViewOX = MainFrame_2:getX()
	BuildingState[1].reflectionViewOY = BuildingState[1].reflectionBaseLevel + (BuildingState[1].reflectionBaseLevel - BuildingState[1].oy)
	BuildingState[1].reflectionViewCX = BuildingState[1].reflectionViewOX
	BuildingState[1].reflectionViewCY = BuildingState[1].reflectionViewOY
	BuildingState[1].reflectionViewAlpha = 80
	BuildingState[1].reflectionView:setPosition(BuildingState[1].reflectionViewCX, BuildingState[1].reflectionViewCY)
	BuildingState[1].moving	= false
	BuildingState[1].flashing = false
	BuildingState[1].driftRange = 18
	BuildingState[1].startMoving = false
	BuildingState[1].driftTime = 3.0
	
	BuildingState[2] = {}
	BuildingState[2].view = MainFrame_3
	BuildingState[2].ox = MainFrame_3:getX()
	BuildingState[2].oy = MainFrame_3:getY()
	BuildingState[2].cx = BuildingState[2].ox
	BuildingState[2].cy = BuildingState[2].oy
	BuildingState[2].alpha = 255
	BuildingState[2].fxView = nil
	BuildingState[2].reflectionBaseLevel = 470
	BuildingState[2].reflectionView = MainFrame_r3
	BuildingState[2].reflectionViewOX = MainFrame_3:getX()
	BuildingState[2].reflectionViewOY = BuildingState[2].reflectionBaseLevel + (BuildingState[2].reflectionBaseLevel - BuildingState[2].oy)
	BuildingState[2].reflectionViewCX = BuildingState[2].reflectionViewOX
	BuildingState[2].reflectionViewCY = BuildingState[2].reflectionViewOY
	BuildingState[2].reflectionViewAlpha = 50
	BuildingState[2].reflectionView:setPosition(BuildingState[2].reflectionViewCX, BuildingState[2].reflectionViewCY)
	BuildingState[2].moving	= false
	BuildingState[2].flashing = false
	BuildingState[2].driftRange = 50
	BuildingState[2].startMoving = false
	BuildingState[2].driftTime = 5.5
	
	BuildingState[3] = {}
	BuildingState[3].view = MainFrame_4
	BuildingState[3].ox = MainFrame_4:getX()
	BuildingState[3].oy = MainFrame_4:getY()
	BuildingState[3].cx = BuildingState[3].ox
	BuildingState[3].cy = BuildingState[3].oy
	BuildingState[3].alpha = 255
	BuildingState[3].fxView = nil
	BuildingState[3].reflectionBaseLevel = 650
	BuildingState[3].reflectionView = MainFrame_r4
	BuildingState[3].reflectionViewOX = MainFrame_4:getX()
	BuildingState[3].reflectionViewOY = BuildingState[3].reflectionBaseLevel + (BuildingState[3].reflectionBaseLevel - BuildingState[3].oy)
	BuildingState[3].reflectionViewCX = BuildingState[3].reflectionViewOX
	BuildingState[3].reflectionViewCY = BuildingState[3].reflectionViewOY
	BuildingState[3].reflectionViewAlpha = 128
	BuildingState[3].reflectionView:setPosition(BuildingState[3].reflectionViewCX, BuildingState[3].reflectionViewCY)
	BuildingState[3].moving	= false
	BuildingState[3].flashing = false
	BuildingState[3].driftRange = 35
	BuildingState[3].startMoving = false
	BuildingState[3].driftTime = 5.0
	
	BuildingState[4] = {}
	BuildingState[4].view = MainFrame_5
	BuildingState[4].ox = MainFrame_5:getX()
	BuildingState[4].oy = MainFrame_5:getY()
	BuildingState[4].cx = BuildingState[4].ox
	BuildingState[4].cy = BuildingState[4].oy
	BuildingState[4].alpha = 255
	BuildingState[4].fxView = nil
	BuildingState[4].reflectionBaseLevel = 0
	BuildingState[4].reflectionView = nil
	BuildingState[4].reflectionViewOX = 0
	BuildingState[4].reflectionViewOY = 0
	BuildingState[4].reflectionViewCX = 0
	BuildingState[4].reflectionViewCY = 0
	BuildingState[4].reflectionViewAlpha = 0
	BuildingState[4].moving	= false
	BuildingState[4].flashing = false
	BuildingState[4].driftRange = 18
	BuildingState[4].startMoving = false
	BuildingState[4].driftTime = 3.0
	
	BuildingState[5] = {}
	BuildingState[5].view = MainFrame_6
	BuildingState[5].ox = MainFrame_6:getX()
	BuildingState[5].oy = MainFrame_6:getY()
	BuildingState[5].cx = BuildingState[5].ox
	BuildingState[5].cy = BuildingState[5].oy
	BuildingState[5].alpha = 255
	BuildingState[5].fxView = nil
	BuildingState[5].reflectionBaseLevel = 660
	BuildingState[5].reflectionView = MainFrame_r6
	BuildingState[5].reflectionViewOX = MainFrame_6:getX()
	BuildingState[5].reflectionViewOY = BuildingState[5].reflectionBaseLevel + (BuildingState[5].reflectionBaseLevel - BuildingState[5].oy)
	BuildingState[5].reflectionViewCX = BuildingState[5].reflectionViewOX
	BuildingState[5].reflectionViewCY = BuildingState[5].reflectionViewOY
	BuildingState[5].reflectionViewAlpha = 100
	BuildingState[5].reflectionView:setPosition(BuildingState[5].reflectionViewCX, BuildingState[5].reflectionViewCY)
	BuildingState[5].moving	= false
	BuildingState[5].flashing = false
	BuildingState[5].driftRange = 35
	BuildingState[5].startMoving = false
	BuildingState[5].driftTime = 6.0
		
	for i = 0, BuildingNum - 1 do
		BuildingState[i].view:setAlpha(0)
		if BuildingState[i].reflectionView ~= nil then
			BuildingState[i].reflectionView:setAlpha(0)
		end
	end
	BuildingFloatingMainTimer = RegistTimerEvent(0.05, BuildingFloatingMainTimerFunction, nil)
end


function BuildingFloatingMainTimerFunction()
	if BuildingIsShown == false then
		ShowBuildings()
		BuildingIsShown = true
	end
	for i = 0, BuildingNum - 1 do
		if BuildingState[i].startMoving == false then
			--XCLOG("OK IN BuildingFloatingMainTimerFunction... 11")
			local r = randNum(100)
			if r > 70 then
				BuildingState[i].startMoving = true
			end
			return
		else
			--XCLOG("OK IN BuildingFloatingMainTimerFunction... 12")
			if BuildingState[i].startMoving == true and BuildingState[i].moving == false then
				--XCLOG("OK IN BuildingFloatingMainTimerFunction... 121")
				local r = randNum(10)
				local time_r = randNum(10) + 2
			
				local sx = 0
				local sy = 0
				local ex = 0
				local ey = 0
				
				local rsx = 0
				local rsy = 0
				local rex = 0
				local rey = 0
				BuildingState[i].startMoving = true
				if BuildingState[i].cy > BuildingState[i].oy then
					--XCLOG("OK IN BuildingFloatingMainTimerFunction... 1211")
					sx = BuildingState[i].cx;
					sy = BuildingState[i].cy;
					ex = sx
					ey = sy - BuildingState[i].driftRange
					BuildingState[i].view:setPositionTrans(sx, sy, ex, ey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime, 0.0, "", "", "WhenMovingEnd", i)
					
					if BuildingState[i].reflectionView ~= nil then
						rsx = BuildingState[i].reflectionViewCX;
						rsy = BuildingState[i].reflectionViewCY;
						rex = rsx
						rey = rsy + BuildingState[i].driftRange
						BuildingState[i].reflectionView:setPositionTrans(rsx, rsy, rex, rey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime, 0.0, "", "", "", i)
					end
				elseif BuildingState[i].cy < BuildingState[i].oy then
					--XCLOG("OK IN BuildingFloatingMainTimerFunction... 1212")
					sx = BuildingState[i].cx;
					sy = BuildingState[i].cy;
					ex = sx
					ey = sy + BuildingState[i].driftRange
					BuildingState[i].view:setPositionTrans(sx, sy, ex, ey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime, 0.0, "", "", "WhenMovingEnd", i)
					
					if BuildingState[i].reflectionView ~= nil then
						rsx = BuildingState[i].reflectionViewCX;
						rsy = BuildingState[i].reflectionViewCY;
						rex = rsx
						rey = rsy - BuildingState[i].driftRange
						BuildingState[i].reflectionView:setPositionTrans(rsx, rsy, rex, rey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime, 0.0, "", "", "", i)
					end
				else
					--XCLOG("OK IN BuildingFloatingMainTimerFunction... 1213")
					sx = BuildingState[i].cx;
					sy = BuildingState[i].cy;
					ex = sx
					ey = sy + BuildingState[i].driftRange / 2
					BuildingState[i].view:setPositionTrans(sx, sy, ex, ey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime / 2, 0.0, "", "", "WhenMovingEnd", i)
					
					if BuildingState[i].reflectionView ~= nil then
						rsx = BuildingState[i].reflectionViewCX;
						rsy = BuildingState[i].reflectionViewCY;
						rex = rsx
						rey = rsy - BuildingState[i].driftRange / 2
						BuildingState[i].reflectionView:setPositionTrans(rsx, rsy, rex, rey, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEINOUT, BuildingState[i].driftTime, 0.0, "", "", "", i)
					end
				end
			
				BuildingState[i].moving = true
			end
		end
	end	
	BuildingFlashingMainControl()
end

function WhenMovingEnd(ft, c, ud)
	--XCLOG("OK IN WhenMovingEnd... ft:" .. ft .. " c:" .. c .. " ud:" .. ud)
	BuildingState[ud].cx = BuildingState[ud].view:getX()
	BuildingState[ud].cy = BuildingState[ud].view:getY()
	
	if BuildingState[ud].reflectionView ~= nil then
		BuildingState[ud].reflectionViewCX = BuildingState[ud].reflectionView:getX()
		BuildingState[ud].reflectionViewCY = BuildingState[ud].reflectionView:getY()
	end
	BuildingState[ud].moving = false
end

BuildingFlashingMainControlCount = 0
function BuildingFlashingMainControl()
	BuildingFlashingMainControlCount = BuildingFlashingMainControlCount + 1
	if BuildingFlashingMainControlCount > 99999999 then
		BuildingFlashingMainControlCount = 0
	end
	if BuildingFlashingMainControlCount % 30 == 0 then
		local r = randNum(36)
		if r % 6 == 0 then
			local index = r / 6
			if BuildingState[index].flashing == false then
				if BuildingState[index].alpha < 255 then
					BuildingAlphaFlashingIn(index)
				else
					BuildingAlphaFlashingOut(index)
				end
			end
		end
	end
end

function BuildingAlphaFlashingOut(index)
	if BuildingState[index].flashing == true then
		return
	end
	BuildingState[index].flashing = true
	BuildingState[index].view:setValueTrans(NormalAlpha - FlashAdjustment, FlashOutAlpha, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 3.0, 0.0, "", "WhenAlphaDecreasing", "WhenAlphaDecreasingDone", index)
end

function WhenAlphaDecreasing(ft, v, ud, fc)
	if fc % 3 == 0 then
		v = v + FlashAdjustment
	end
	BuildingState[ud].view:setAlpha(v)
	if BuildingState[ud].reflectionView ~= nil then
		BuildingState[ud].reflectionView:setAlpha(v/255 * BuildingState[ud].reflectionViewAlpha)
	end
end

function WhenAlphaDecreasingDone(ft, c, ud, fc)
	BuildingState[ud].flashing = false
	BuildingState[ud].view:setAlpha(FlashOutAlpha)
	BuildingState[ud].alpha = FlashOutAlpha
end

function BuildingAlphaFlashingInStart(index)
	if BuildingState[index].flashing == true then
		return
	end
	BuildingState[index].flashing = true
	BuildingState[index].view:setValueTrans(0, NormalAlpha, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.0, 0.0, "", "WhenAlphaIncreasing", "WhenAlphaIncreasingDone", index)
end

function BuildingAlphaFlashingIn(index)
	if BuildingState[index].flashing == true then
		return
	end
	BuildingState[index].flashing = true
	BuildingState[index].view:setValueTrans(FlashOutAlpha, NormalAlpha, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 3.0, 0.0, "", "WhenAlphaIncreasing", "WhenAlphaIncreasingDone", index)
end

function WhenAlphaIncreasing(ft, v, ud, fc)
	if fc % 3 == 0 then
		v = v - FlashAdjustment
	end
	if v < 0 then
		v = 0
	end
	BuildingState[ud].view:setAlpha(v)
	if BuildingState[ud].reflectionView ~= nil then
		BuildingState[ud].reflectionView:setAlpha(v/255 * BuildingState[ud].reflectionViewAlpha)
	end
end

function WhenAlphaIncreasingDone(ft, c, ud, fc)
	BuildingState[ud].flashing = false
	BuildingState[ud].view:setAlpha(NormalAlpha)
	if BuildingState[ud].reflectionView ~= nil then
		BuildingState[ud].reflectionView:setAlpha(BuildingState[ud].reflectionViewAlpha)
	end
	BuildingState[ud].alpha = NormalAlpha
end

function ShowBuildings()
	for i = 0, BuildingNum - 1 do
		local delay = randNum(30) / 20
		MainFrame:setDelayEvent(delay, "AfterDelay", i)
	end
end

function AfterDelay(ft, c, ud)
	BuildingAlphaFlashingInStart(ud)
end

function OnBack(self)
    XCLOG("ok in OnBack")
    if LastWindowName == nil or string.find(LastWindowName,"HeroCallingWindow") ~= nil then
        LastWindowName = "HomeWindow"
    end
    XCLOG("########## LastWindowName: " .. LastWindowName)
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
            do return end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end




function OnPressFairyLandBuilding(self)
	XCLOG("OK IN OnPressFairyLandBuilding .. ")
	local index = tonumber(self:getTag())
	if index == nil or index < 1 or index > 6 then
		XCLOG("OK IN OnPressFairyLandBuilding .. RETURN")
		return
	end
	
	if  index == 1 then           --帮派副本
		XCLOG("index == 1")
		if (AllianceDetailData == nil) then
			ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&noAllianceNow"), nil, nil, nil, nil, false)
			return
		end 
		ShowWindowByName("FactionCopyWindow")
	elseif index == 2 then --练武场
		XCLOG("index == 2")
		if (AllianceDetailData == nil) then
			ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&noAllianceNow"), nil, nil, nil, nil, false)
			return
		end
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "AllianceLearnSkillWindow" )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

	elseif index == 3 then --忠义堂
		XCLOG("index == 3")
		local bos = ByteArrayOutputStream()
		if (AllianceDetailData == nil) then
	    	bos:writeUTF8( "AllianceCreateWindow" )
		else
	    	bos:writeUTF8( "AllianceHallWindow" )
		end
        bos:writeBool(true)
    	bos:writeBool(true)
    	local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

	elseif index == 4 then --帮派商店
		XCLOG("index == 4")
		if (AllianceDetailData == nil) then
			ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&noAllianceNow"), nil, nil, nil, nil, false)
			return
		end
		local bos = ByteArrayOutputStream()
    	bos:writeUTF8( "AllianceShopWindow" )
        bos:writeBool(true)
    	bos:writeBool(true)
    	local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

	elseif index == 5 then               --神兽
		XCLOG("index == 5")
		--ShowWindowByName("MythicalAnimalsWindow")

		local bos = ByteArrayOutputStream()
        bos:writeUTF8( "MythicalAnimalsWindow" )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

	elseif index == 6 then 
		XCLOG("index == 6")
		local IsOpenAllianceBattle = AllianceBattleFunctionEnable()
		if IsOpenAllianceBattle == false then
			XCLOG("IsOpenAllianceBattle is false")
			return
		elseif IsOpenAllianceBattle == true then
			XCLOG("IsOpenAllianceBattle is true")
			if (AllianceDetailData == nil) then
				ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&noAllianceNow"), nil, nil, nil, nil, false)
				return
			end
			local bos = ByteArrayOutputStream()	
    		bos:writeUTF8("AllianceBattle")
        	bos:writeBool(true)
    		bos:writeBool(true)
    		local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")	
		end
		
	end	
end




-- *************************************************
-- 帮派
-- *************************************************


AllianceDetailData = nil
FirstEnterFlag = false
CheckAllianceDataFlag = true

function InitAllianceData(  )
	XCLOG(" in  InitAllianceData")
	GetAllianceDetailData()
end


function GetAllianceDetailData(  )
	MainFrame:setEnable(false)
	
	local DataTable = {}
	DataTable[1] = "Alliance.getAllianceInfo"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceDetailDataEnd", 1)

end

function ShowAllianceCreateWindow(  )
	ShowWindowByName("AllianceCreateWindow")
	XCLOG(" show  AllianceCreateWindow  !! ")
end


function GetAllianceDetailDataEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetAllianceDetailDataEnd  str : " .. str )

    if (ec == 0) then
    	AllianceDetailData = json4lua_decode(str)	
	    DataCenterSetCustomData("alliance_detail_data", str)
	    DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", str)
	    DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(AllianceDetailData.myInfo))

	    CheckShowCreateAllianceView()

	elseif (ec == 102) then
		CheckShowCreateAllianceView()

    else

        ShowErrorCodeMessage(ec)
    end
    sendEvent(EVENT_REFRESH_HEADER_ALLIANCE, nil, "Header",true)
	MainFrame:setEnable(true)
end

function CheckShowCreateAllianceView(  )
	
	local allianceId = GetDataCenterInfoTool("UserArchive&&user_alliance", "allianceId")

	XCLOG("CheckShowCreateAllianceView   UserArchive&&user_alliance : " .. tostring(DataCenterGetUserArchiveObjectString("UserArchive&&user_alliance")))
	--无帮派
	if (allianceId == nil or allianceId == 0) then
		if (FirstEnterFlag == true) then

			-- MainFrame:setDelayEvent(0.3, "ShowAllianceCreateWindow",0)
			ShowAllianceCreateWindow()
			FirstEnterFlag = false
		end
	end

	FirstEnterFlag = false

end

