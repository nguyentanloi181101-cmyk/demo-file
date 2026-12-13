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


kRookieGuideTopPortraitGuide 			= 0
kRookieGuideTopPortraitDevil 			= 1
kRookieGuideTopPortraitGuoxiang 		= 2
kRookieGuideTopPortraitXiaobao 			= 3
kRookieGuideTopPortraitYuanchengzhi 	= 4

CurrentRookieGuideTopPortrait = kRookieGuideTopPortraitGuide

GroupName = ""

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- Event CONSTANT DEFINE SEGMENT

ClickCallBackID = 1000


Mask1BgLeft = nil
Mask1BgRight = nil
Mask1BgTop = nil
Mask1BgBottom = nil

MarkT = nil

Mask1Width 	= 0
Mask1Height = 0
Mask1TopLeftX = 0
Mask1TopLeftY = 0

kMaskMode1 = 0
kMaskMode2 = 1

DescMarkTable = nil

FingerTipView = nil
FingerTipViewX = 0
FingerTipViewY1 = 0
FingerTipViewY2 = 0
FingerTipAnimationSwitch = kOFF
FingerTipAnimationID1 = nil
FingerTipAnimationID2 = nil


BurstTipView = nil
BurstTipFingerView = nil
BurstTipFingerViewX1 = 0
BurstTipFingerViewY1 = 0
BurstTipFingerViewX2 = 0
BurstTipFingerViewY2 = 0
BurstTipFingerAniID  = 0
BurstTipFingerAniID1 = 0
BurstTipFingerAniID2 = 0
BurstTipFingerAniID3 = 0
BurstTipFingerAniID4 = 0


TPPortrait = {}
MultiFingerTipView = {}
MultiFingerTipShowCount = 0

MultiFingerTipViewX 	= {}
MultiFingerTipViewX[0] 	= 0
MultiFingerTipViewX[1] 	= 0
MultiFingerTipViewX[2] 	= 0
MultiFingerTipViewX[3] 	= 0
MultiFingerTipViewX[4] 	= 0
MultiFingerTipViewX[5] 	= 0

MultiFingerTipViewY 	= {}
MultiFingerTipViewY[0] 	= 0
MultiFingerTipViewY[1] 	= 0
MultiFingerTipViewY[2] 	= 0
MultiFingerTipViewY[3] 	= 0
MultiFingerTipViewY[4] 	= 0
MultiFingerTipViewY[5] 	= 0

MultiFingerTipAnimationID_Y1 	= 0
MultiFingerTipAnimationID_Y2 	= 0
MultiFingerTipAnimationID_Alpha = 0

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
	XCLOG("OK IN ROOKIEGUIDEMASK ONSHOW")
end 



function onHide()
	XCLOG("OK IN ROOKIEGUIDEMASK onHide")
end

function onLoad()
	XCLOG("OK IN ROOKIEGUIDEMASK ONLOAD")
	
	thisGroup:addListener("NetWork")
    
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SETUP_GROUP, EVENT_ROOKIEGUIDE_SETUP_GROUP)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MASK1, EVENT_ROOKIEGUIDE_SHOW_MASK1)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MASK2, EVENT_ROOKIEGUIDE_SHOW_MASK2)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MASK3, EVENT_ROOKIEGUIDE_SHOW_MASK3)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MASK4, EVENT_ROOKIEGUIDE_SHOW_MASK4)
    
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_ALL, EVENT_ROOKIEGUIDE_HIDE_ALL)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SET_TOP_DESC, EVENT_ROOKIEGUIDE_SET_TOP_DESC)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SET_DESC, EVENT_ROOKIEGUIDE_SET_DESC)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_DEL_DESC, EVENT_ROOKIEGUIDE_DEL_DESC)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SET_TOP_PORTRAIT, EVENT_ROOKIEGUIDE_SET_TOP_PORTRAIT)
    
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_FINGERTIP, EVENT_ROOKIEGUIDE_SHOW_FINGERTIP)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_FINGERTIP, EVENT_ROOKIEGUIDE_HIDE_FINGERTIP)
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP, EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP, EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO, EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP_SOLO, EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP_SOLO)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_FINGERTIP_SOLO, EVENT_ROOKIEGUIDE_SHOW_FINGERTIP_SOLO)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_FINGERTIP_SOLO, EVENT_ROOKIEGUIDE_HIDE_FINGERTIP_SOLO)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP, EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_HIDE_MULTI_FINGERTIP, EVENT_ROOKIEGUIDE_HIDE_MULTI_FINGERTIP)
    
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP_2_SECOND, EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP_2_SECOND)
    thisGroup:addListenerMsgRange(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO_2_SECOND, EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO_2_SECOND)
    
    
    
	GeneralInitialization()
	MainInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end

function MainInitialization()
	MainInit()
end



function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
	if msgid == EVENT_ROOKIEGUIDE_SETUP_GROUP then
		if is:available() then
            OnEventSetupGroup(is)
        end
   	elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MASK1 then
   		if is:available() then
            OnEventShowMask1(is)
        end
   	elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MASK2 then
		if is:available() then
            OnEventShowMask2(is)
		end
	elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MASK3 then
		if is:available() then
			OnEventShowMask3(is)
		end
	elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MASK4 then
		if is:available() then
			OnEventShowMask4(is)
		end
   	elseif msgid == EVENT_ROOKIEGUIDE_HIDE_ALL then

        	OnEventHideAll(is)
        
   	elseif msgid == EVENT_ROOKIEGUIDE_SET_TOP_DESC then
   		if is:available() then
            OnEventSetTopPanelDescText(is)
        end
   	elseif msgid == EVENT_ROOKIEGUIDE_SET_DESC then
   		if is:available() then
            OnEventSetDesc(is)
        end
	elseif msgid == EVENT_ROOKIEGUIDE_DEL_DESC then
   		if is:available() then
            OnEventDelDesc(is)
        end
    elseif msgid == EVENT_ROOKIEGUIDE_SET_TOP_PORTRAIT then    
        if is:available() then
            OnEventSetupTopPanelPortrait(is)
        end
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_FINGERTIP then    
        if is:available() then
            OnEventShowFingerTip(is)
        end  
        
    elseif msgid == EVENT_ROOKIEGUIDE_HIDE_FINGERTIP then
    
    	HideFingerTip()
    
    elseif msgid == EVENT_GAME_LOG_OUT then
    
    	OnEventHideAll(is)
    	
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP then
    	if is:available() then
    		OnEventShowBurstAttackTip(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP then
    	
    	OnEventHideBurstAttackTip(is)
    	
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO then
    	if is:available() then
    		OnEventShowBurstAttackTipSolo(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP_SOLO then
    	
    	OnEventHideBurstAttackTipSolo(is)
    	
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_FINGERTIP_SOLO then
		if is:available() then
    		OnEventShowFingerTipSolo(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_HIDE_FINGERTIP_SOLO then
    	
    	OnEventHideFingerTipSolo(is)
    		
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP then
    	if is:available() then
    		OnEventShowMultiFingerTip(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_HIDE_MULTI_FINGERTIP then
    	if is:available() then
    		OnEventHideMultiFingerTip(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP_2_SECOND then
   		if is:available() then
    		OnEventShowMultiFingerTip2Sec(is)
    	end
    elseif msgid == EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO_2_SECOND then
   		if is:available() then
    		OnEventShowBurstAttackTipSolo2Sec(is)
    	end
    	
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************
function OnEventShowMultiFingerTip(is)
	local index = is:readInt()
	if index < 0 or index > 5 then
		return
	end
	local x = is:readInt()
	local y = is:readInt()
	if MultiFingerTipView[index]:isHide() == true then
		MultiFingerTipShowCount = MultiFingerTipShowCount + 1	
		ShowFingerTip1(index, x, y)
	end
end

function OnEventShowMultiFingerTip2Sec(is)
	local index = is:readInt()
	if index < 0 or index > 5 then
		return
	end
	local x = is:readInt()
	local y = is:readInt()
	if MultiFingerTipView[index]:isHide() == true then
		MultiFingerTipShowCount = MultiFingerTipShowCount + 1	
		ShowFingerTip1(index, x, y, true)
	end
end 

function OnEventHideMultiFingerTip(is)
	local index = is:readInt()
	if index < 0 or index > 5 then
		return
	end
	if MultiFingerTipView[index]:isHide() == false then
		MultiFingerTipShowCount = MultiFingerTipShowCount - 1
		HideFingerTip1(index)
	end
end

function OnEventShowFingerTipSolo(is)
	local x = is:readInt()
	local y = is:readInt()
	HideAll()
	ShowFingerTip(x, y)
	thisGroup:setHide(false)
end

function OnEventHideFingerTipSolo(is)
	HideFingerTip()
	--HideAll()
	--thisGroup:setHide(true)
end

function OnEventSetupGroup(is)
	GroupName = is:readUTF8()
end

function OnEventShowMask1(is)
	local x = is:readInt()
	local y = is:readInt()
	local w = is:readInt()
	local h = is:readInt()
	local showTopPanel = is:readBool()
	SetupMask1Hole(x, y, w, h)
	ShowMask1(showTopPanel)
end

function OnEventShowMask2(is)
	local showTopPanel = is:readBool()
	ShowMask2(showTopPanel)
end

function OnEventShowMask3(is)
	local showTopPanel = is:readBool()
	ShowMask3(showTopPanel)
end

function OnEventShowMask4(is)
	local x = is:readInt()
	local y = is:readInt()
	local w = is:readInt()
	local h = is:readInt()
	local showTopPanel = is:readBool()
	SetupMask4Hole(x, y, w, h)
	ShowMask4(showTopPanel)
end

function OnEventShowFingerTip(is)
	local x = is:readInt()
	local y = is:readInt()
	ShowFingerTip(x, y)
end

function OnEventHideAll(is)
	HideAll()
end

function OnEventSetTopPanelDescText(is)
	TopPanel_Desc:rtClear()
	local blockNum = is:readInt()
	local blockType
	local blockContent
	local blockFontType
	local blockFontSize
	local blockColor
	local blockImgWidth
	local blockImgHeight
	for i = 1, blockNum do
		blockType 		= is:readByte()
		if blockType == 0 then		-- text
			blockContent 	= is:readUTF8()
			blockFontType 	= is:readUTF8()
			blockFontSize 	= is:readByte()
			blockColor		= is:readUTF8()
			TopPanel_Desc:rtAppendText(blockContent, blockFontType, blockFontSize, blockColor)
		else						-- img
			blockContent 	= is:readUTF8()
			blockImgWidth	= is:readInt()
			blockImgHeight	= is:readInt()
			TopPanel_Desc:rtAppendImage(blockContent, blockImgWidth, blockImgHeight)
		end
	end
end

function OnEventSetDesc(is)
	local index 	= is:readByte()
	local X 		= is:readInt()
	local Y 		= is:readInt()
	local text 		= is:readUTF8()
	local ft 		= is:readUTF8()
	local fs 		= is:readByte()
	local fc 		= is:readUTF8()
	local needUpsideDown = is:readBool()
	
	if needUpsideDown == true then
		local TextWidth = getStringWidth(ft, fs, text)
		if TextWidth > 150 then
			local BgWidth = TextWidth + 20
			DescMark6_C:setSize(BgWidth, 45)
			DescMark6_C:setX((170 - BgWidth) / 2)
		else
			DescMark6_C:setSize(170, 45)
			DescMark6_C:setX(0)
		end
		DescMark6_Text:setFont(ft, fs)
		DescMark6_Text:setText(text)
		DescMark6_Text:setColor(fc)
		DescMark6:setPosition((X - 85), (Y + 5))
		DescMark6:setHide(false)		
	else
		local TextWidth = getStringWidth(ft, fs, text)
		if TextWidth > 150 then
			local BgWidth = TextWidth + 20
			DescMarkTable[index].ContentBg:setSize(BgWidth, 45)
			DescMarkTable[index].ContentBg:setX((170 - BgWidth) / 2)
		else
			DescMarkTable[index].ContentBg:setSize(170, 45)
			DescMarkTable[index].ContentBg:setX(0)
		end
		DescMarkTable[index].Text:setFont(ft, fs)
		DescMarkTable[index].Text:setText(text)
		DescMarkTable[index].Text:setColor(fc)
		DescMarkTable[index].MainView:setPosition((X - 85), (Y - 80))
		DescMarkTable[index].MainView:setHide(false)		
	end
end

function OnEventDelDesc(is)
	local index = is:readByte()
	DescMarkTable[index].MainView:setHide(true)
end

function OnEventSetupTopPanelPortrait(is)
	local imgKey = is:readByte()
	CurrentRookieGuideTopPortrait = imgKey
end

function OnEventShowBurstAttackTip(is)
	local x = is:readInt()
	local y = is:readInt()
	ShowBurstTip(x, y)
end

function OnEventHideBurstAttackTip(is)
	HideBurstTip()
end

function OnEventShowBurstAttackTipSolo(is)
	XCLOG("OK IN OnEventShowBurstAttackTipSolo ...")
	local x = is:readInt()
	local y = is:readInt()
	HideAll()
	ShowBurstTip(x, y)
	thisGroup:setHide(false)
end

function OnEventShowBurstAttackTipSolo2Sec(is)
	XCLOG("OK IN OnEventShowBurstAttackTipSolo ...")
	local x = is:readInt()
	local y = is:readInt()
	HideAll()
	ShowBurstTip(x, y, true)
	thisGroup:setHide(false)
end

function OnEventHideBurstAttackTipSolo(is)
	XCLOG("OK IN OnEventHideBurstAttackTipSolo ...")
	--HideAll()
	HideBurstTip()
	--thisGroup:setHide(true)
end

function ShowBurstTip(x, y, needAutoHide)
	BurstTipView:setHide(false)
	BurstTipView:setPosition(x - 83, y - 340)
	if needAutoHide == true then
		BurstTipView:setAlpha(0)
		cancelViewAnimation(BurstTipFingerAniID3)
		ShowBurstTipBurstTipViewAlphaTrans1()
	else
		BurstTipView:setAlpha(255)
	end
	ShowBurstTipFingerAnimation()
end


function ShowBurstTipFingerAnimation()
	cancelViewAnimation(BurstTipFingerAniID)
	cancelViewAnimation(BurstTipFingerAniID1)
	cancelViewAnimation(BurstTipFingerAniID2)
	BurstTipFingerView:setAlpha(255)
	BurstTipFingerView:setPosition(BurstTipFingerViewX1, BurstTipFingerViewY1)
	BurstTipFingerAniID 	= BurstTipFingerView:setPositionTrans(BurstTipFingerViewX1, BurstTipFingerViewY1, BurstTipFingerViewX2, BurstTipFingerViewY2, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.6, 0.4, "", "", "ShowBurstTipFingerAnimation1", 0)
	BurstTipFingerAniID2 	= BurstTipFingerView:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, 0.8, "", "", "", 0)
end

function ShowBurstTipFingerAnimation1()
	BurstTipFingerAniID1 = BurstTipFingerView:setDelayEvent(0.8, "ShowBurstTipFingerAnimation", 0)
end

function ShowBurstTipBurstTipViewAlphaTrans1()
	ShowBurstTipFingerAnimation()
	BurstTipFingerAniID3 = BurstTipView:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.4, 0.0, "", "", "ShowBurstTipBurstTipViewAlphaTrans2", 0)
end

function ShowBurstTipBurstTipViewAlphaTrans2()
	BurstTipFingerAniID3 = BurstTipView:setDelayEvent(3.6, "ShowBurstTipBurstTipViewAlphaTrans3", 0)
end

function ShowBurstTipBurstTipViewAlphaTrans3()
	BurstTipFingerAniID3 = BurstTipView:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.6, 0.0, "", "", "ShowBurstTipBurstTipViewAlphaTrans4", 0)
end

function ShowBurstTipBurstTipViewAlphaTrans4()
	BurstTipFingerAniID3 = BurstTipView:setDelayEvent(2.0, "ShowBurstTipBurstTipViewAlphaTrans1", 0)
end




function HideBurstTip()
	cancelViewAnimation(BurstTipFingerAniID)
	cancelViewAnimation(BurstTipFingerAniID1)
	cancelViewAnimation(BurstTipFingerAniID2)
	cancelViewAnimation(BurstTipFingerAniID3)
	BurstTipView:setHide(true)
end

-- *************************************************
-- Main Functions
-- *************************************************

function MainInit()
	Mask1BgLeft 	= BgL
	Mask1BgRight 	= BgR
	Mask1BgTop 		= BgT
	Mask1BgBottom 	= BgB
	MarkT			= TBg
	
	Mask1BgLeftBtn 		= BgL_b
	Mask1BgRightBtn 	= BgR_b
	Mask1BgTopBtn 		= BgT_b
	Mask1BgBottomBtn 	= BgB_b

	local ch = getChannel()
	if ch == CHANNEL_APP_TW or ch == CHANNEL_ANDROID_TW or ch == CHANNEL_ANDROID_58PAY or ch == CHANNEL_ANDROID_TWLZ or ch == CHANNEL_ANDROID_IPART_TW or ch == CHANNEL_ANDROID_COOINS_TW or ch == CHANNEL_APP_TWTY or ch == CHANNEL_ANDROID_TWTY then
		TPPortrait[kRookieGuideTopPortraitGuide] 		= TopPanel_XiaobaoImg
	    TPPortrait[kRookieGuideTopPortraitDevil] 		= TopPanel_DevilImg
	    TPPortrait[kRookieGuideTopPortraitGuoxiang] 	= TopPanel_GuoxiangImg
	    TPPortrait[kRookieGuideTopPortraitXiaobao] 		= TopPanel_GuideImg
	    TPPortrait[kRookieGuideTopPortraitYuanchengzhi] = TopPanel_YuanchengzhiImg
	else
		TPPortrait[kRookieGuideTopPortraitGuide] 		= TopPanel_GuideImg
	    TPPortrait[kRookieGuideTopPortraitDevil] 		= TopPanel_DevilImg
	    TPPortrait[kRookieGuideTopPortraitGuoxiang] 	= TopPanel_GuoxiangImg
	    TPPortrait[kRookieGuideTopPortraitXiaobao] 		= TopPanel_XiaobaoImg
	    TPPortrait[kRookieGuideTopPortraitYuanchengzhi] = TopPanel_YuanchengzhiImg
	end
	
	Mask1Width 	= 640
	Mask1Height = 960
	Mask1TopLeftX = (sw - Mask1Width) / 2
	Mask1TopLeftY = (sh - Mask1Height) / 2
	
	XCLOG("OK IN MainInit .. Mask1TopLeftX:" .. Mask1TopLeftX .. " Mask1TopLeftY" .. Mask1TopLeftY)
	
	DescMarkTable = {}
	DescMarkTable[0] = {}
	DescMarkTable[1] = {}
	DescMarkTable[2] = {}
	DescMarkTable[3] = {}
	DescMarkTable[4] = {}
	
	DescMarkTable[0].MainView = DescMark1
	DescMarkTable[1].MainView = DescMark2
	DescMarkTable[2].MainView = DescMark3
	DescMarkTable[3].MainView = DescMark4
	DescMarkTable[4].MainView = DescMark5
	
	DescMarkTable[0].ContentBg = DescMark1_C
	DescMarkTable[1].ContentBg = DescMark2_C
	DescMarkTable[2].ContentBg = DescMark3_C
	DescMarkTable[3].ContentBg = DescMark4_C
	DescMarkTable[4].ContentBg = DescMark5_C
	
	DescMarkTable[0].Text = DescMark1_Text
	DescMarkTable[1].Text = DescMark2_Text
	DescMarkTable[2].Text = DescMark3_Text
	DescMarkTable[3].Text = DescMark4_Text
	DescMarkTable[4].Text = DescMark5_Text
	
	FingerTipView = FingerTip
	
	MultiFingerTipView[0] = FingerTip1
	MultiFingerTipView[1] = FingerTip2
	MultiFingerTipView[2] = FingerTip3
	MultiFingerTipView[3] = FingerTip4
	MultiFingerTipView[4] = FingerTip5
	MultiFingerTipView[5] = FingerTip6
	
	BurstTipView = BurstAttackTip
	BurstTipFingerView = BurstAttackTip_F
	BurstTipFingerViewX1 = 35  + 35
	BurstTipFingerViewY1 = 222 + 95
	BurstTipFingerViewX2 = 135 + 35
	BurstTipFingerViewY2 = 15  + 95
	
	TopPanel:setY(Mask1TopLeftY + 50) 
end

function ShowTopPanelPortrait()
	for i = 0, 4 do
		if CurrentRookieGuideTopPortrait == i then
			TPPortrait[i]:setHide(false)
		else
			TPPortrait[i]:setHide(true)
		end
	end
end


function SetupMask1Hole(x, y, w, h)	
	--Mask1BgTop:setSize(Mask1Width, y)
--	Mask1BgTop:setPosition(Mask1TopLeftX, Mask1TopLeftY)
--	
--	Mask1BgBottom:setSize(Mask1Width, Mask1Height - y - h)
--	Mask1BgBottom:setPosition(Mask1TopLeftX, Mask1TopLeftY + y + h)
--	
--	Mask1BgLeft:setSize(x, h)
--	Mask1BgLeft:setPosition(Mask1TopLeftX, Mask1TopLeftY + y)
--	
--	Mask1BgRight:setSize(Mask1Width - x - w, h)
--	Mask1BgRight:setPosition(Mask1TopLeftX + x + w, Mask1TopLeftY + y)
	
	Mask1BgTop:setSize(Mask1Width, y - Mask1TopLeftY)
	Mask1BgTopBtn:setSize(Mask1Width, y - Mask1TopLeftY)
	Mask1BgTop:setPosition(Mask1TopLeftX, Mask1TopLeftY)
	
	Mask1BgBottom:setSize(Mask1Width, Mask1Height - y - h + Mask1TopLeftY)
	Mask1BgBottomBtn:setSize(Mask1Width, Mask1Height - y - h + Mask1TopLeftY)
	Mask1BgBottom:setPosition(Mask1TopLeftX, Mask1TopLeftY + y + h - Mask1TopLeftY)
	
	Mask1BgLeft:setSize(x - Mask1TopLeftX, h)
	Mask1BgLeftBtn:setSize(x - Mask1TopLeftX, h)
	Mask1BgLeft:setPosition(Mask1TopLeftX, Mask1TopLeftY + y - Mask1TopLeftY)
	
	Mask1BgRight:setSize(Mask1Width - x - w + Mask1TopLeftX, h)
	Mask1BgRightBtn:setSize(Mask1Width - x - w + Mask1TopLeftX, h)
	Mask1BgRight:setPosition(Mask1TopLeftX + x + w - Mask1TopLeftX, Mask1TopLeftY + y - Mask1TopLeftY)
end

function ShowMask1(NeedShowTopPanel)
	XCLOG("OK IN ShowMask1 ...")
	Mask1BgTop:setHide(false)
	Mask1BgBottom:setHide(false)
	Mask1BgLeft:setHide(false)
	Mask1BgRight:setHide(false)
	
	Mask1BgTop:setFillColor("88000000")
	Mask1BgBottom:setFillColor("88000000")
	Mask1BgLeft:setFillColor("88000000")
	Mask1BgRight:setFillColor("88000000")
	
	MarkT:setHide(true)
	click:setHide(true)
	if NeedShowTopPanel == true then
		ShowTopPanel()
	else
		HideTopPanel()
	end
	thisGroup:setHide(false)
end

function SetupMask4Hole(x, y, w, h)	
	Mask1BgTop:setSize(Mask1Width, y - Mask1TopLeftY)
	Mask1BgTopBtn:setSize(Mask1Width, y - Mask1TopLeftY)
	Mask1BgTop:setPosition(Mask1TopLeftX, Mask1TopLeftY)
	
	Mask1BgBottom:setSize(Mask1Width, Mask1Height - y - h + Mask1TopLeftY)
	Mask1BgBottomBtn:setSize(Mask1Width, Mask1Height - y - h + Mask1TopLeftY)
	Mask1BgBottom:setPosition(Mask1TopLeftX, Mask1TopLeftY + y + h - Mask1TopLeftY)
	
	Mask1BgLeft:setSize(x - Mask1TopLeftX, h)
	Mask1BgLeftBtn:setSize(x - Mask1TopLeftX, h)
	Mask1BgLeft:setPosition(Mask1TopLeftX, Mask1TopLeftY + y - Mask1TopLeftY)
	
	Mask1BgRight:setSize(Mask1Width - x - w + Mask1TopLeftX, h)
	Mask1BgRightBtn:setSize(Mask1Width - x - w + Mask1TopLeftX, h)
	Mask1BgRight:setPosition(Mask1TopLeftX + x + w - Mask1TopLeftX, Mask1TopLeftY + y - Mask1TopLeftY)
end

function ShowMask4(NeedShowTopPanel)
	XCLOG("OK IN ShowMask4 ...")
	Mask1BgTop:setHide(false)
	Mask1BgBottom:setHide(false)
	Mask1BgLeft:setHide(false)
	Mask1BgRight:setHide(false)
	
	Mask1BgTop:setFillColor("00000000")
	Mask1BgBottom:setFillColor("00000000")
	Mask1BgLeft:setFillColor("00000000")
	Mask1BgRight:setFillColor("00000000")
	
	MarkT:setHide(true)
	click:setHide(true)
	if NeedShowTopPanel == true then
		ShowTopPanel()
	else
		HideTopPanel()
	end
	thisGroup:setHide(false)
end



function ShowMask2(NeedShowTopPanel)
	XCLOG("OK IN ShowMask2 ...")
	Mask1BgTop:setSize(Mask1Width, Mask1Height)
	Mask1BgTop:setPosition(Mask1TopLeftX, Mask1TopLeftY)
	
	Mask1BgTop:setHide(false)
	Mask1BgBottom:setHide(true)
	Mask1BgLeft:setHide(true)
	Mask1BgRight:setHide(true)
	MarkT:setHide(true)
	click:setHide(false)
	if NeedShowTopPanel == true then
		ShowTopPanel()
	else
		HideTopPanel()
	end
	thisGroup:setHide(false)
end

function ShowMask3(NeedShowTopPanel)
	XCLOG("OK IN ShowMask3 ...")
	Mask1BgTop:setHide(true)
	Mask1BgBottom:setHide(true)
	Mask1BgLeft:setHide(true)
	Mask1BgRight:setHide(true)
	MarkT:setHide(false)
	click:setHide(false)
	if NeedShowTopPanel == true then
		ShowTopPanel()
	else
		HideTopPanel()
	end
	thisGroup:setHide(false)
end

function ShowTopPanel()
	ShowTopPanelPortrait()
	TopPanel:setHide(false)
end

function HideTopPanel()
	CurrentRookieGuideTopPortrait = kRookieGuideTopPortraitGuide
	TopPanel:setHide(true)
end

function ShowFingerTip(x, y)
	FingerTipView:setHide(false)
	FingerTipViewX = x - 60
	FingerTipViewY1 = y - 140
	FingerTipViewY2 = FingerTipViewY1 - 20
	cancelViewAnimation(FingerTipAnimationID1)
	cancelViewAnimation(FingerTipAnimationID2)
	FingerTipAnimationID1 = FingerTipView:setPositionTrans(FingerTipViewX, FingerTipViewY1, FingerTipViewX, FingerTipViewY2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "FingerTipViewMove2", 0)
end

function HideFingerTip()
	cancelViewAnimation(FingerTipAnimationID1)
	cancelViewAnimation(FingerTipAnimationID2)
	FingerTipView:setHide(true)
end

function FingerTipViewMove1()
	FingerTipAnimationID1 = FingerTipView:setPositionTrans(FingerTipViewX, FingerTipViewY1, FingerTipViewX, FingerTipViewY2, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "FingerTipViewMove2", 0)
end

function FingerTipViewMove2()
	FingerTipAnimationID2 = FingerTipView:setPositionTrans(FingerTipViewX, FingerTipViewY2, FingerTipViewX, FingerTipViewY1, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "FingerTipViewMove1", 0)
end


function HideMask()
	Mask1BgTop:setHide(true)
	Mask1BgBottom:setHide(true)
	Mask1BgLeft:setHide(true)
	Mask1BgRight:setHide(true)
end

function HideAll()
	XCLOG("OK IN HideAll ... ")
	click:setHide(true)
	HideMask()
	HideTopPanel()
	HideAllDescMark()
	HideFingerTip()
	HideBurstTip()
	HideAllMultiFingerTip()
	thisGroup:setHide(true)
	CurrentRookieGuideTopPortrait = kRookieGuideTopPortraitGuide
end

function HideAllDescMark()
	for i = 0, 4 do
		DescMarkTable[i].MainView:setHide(true)
	end
	DescMark6:setHide(true)
end

function OnPressClickLayer(self, x, y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(ClickCallBackID)
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_CALLBACK, bin, GroupName, true)
end

function ShowFingerTip1(index, x, y, needAutoHide)
	XCLOG("OK IN ShowFingerTip1 ... index :" .. index .. " x:" .. x .. " y:" .. y)
	local view = MultiFingerTipView[index]
	view:setHide(false)
	MultiFingerTipViewX[index] = x - 60
	MultiFingerTipViewY[index] = y - 140
	view:setPosition(MultiFingerTipViewX[index], MultiFingerTipViewY[index])
	if MultiFingerTipShowCount == 1 then
		XCLOG("OK IN ShowFingerTip1 ... MultiFingerTipShowCount :" .. MultiFingerTipShowCount .. " start animation" )
		cancelViewAnimation(MultiFingerTipAnimationID_Y1)
		cancelViewAnimation(MultiFingerTipAnimationID_Y2)
		cancelViewAnimation(MultiFingerTipAnimationID_Alpha)
		MultiFingerTipAnimationID_Y1 	= FingerTip1:setValueTrans(0, 20, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "MultiFingerTipViewMoveFrame", "MultiFingerTipViewMove2", 0)
		if needAutoHide == true then
			view:setAlpha(0)
			MultiFingerTipViewAlpha1()
		else
			view:setAlpha(255)
		end
		thisGroup:setHide(false)		
	end
end

function HideFingerTip1(index)
	local view = MultiFingerTipView[index]
	view:setHide(true)
	if MultiFingerTipShowCount <= 0 then
		cancelViewAnimation(MultiFingerTipAnimationID_Y1)
		cancelViewAnimation(MultiFingerTipAnimationID_Y2)
		cancelViewAnimation(MultiFingerTipAnimationID_Alpha)
	end
end

function HideAllMultiFingerTip()
	MultiFingerTipShowCount 		= 0
	for i = 0, 5 do
		MultiFingerTipView[i]:setHide(true)
	end
end

-- Position Trans
function MultiFingerTipViewMoveFrame(ft, c, ud)
	local v = nil
	for i = 0, 5 do
		v = MultiFingerTipView[i]
		if v:isHide() == false then
			v:setPosition(MultiFingerTipViewX[i], MultiFingerTipViewY[i] - c)
		end
	end
end

function MultiFingerTipViewMove1()
	MultiFingerTipAnimationID_Y1 = FingerTip1:setValueTrans(0, 20, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "MultiFingerTipViewMoveFrame", "MultiFingerTipViewMove2", 0)	
end

function MultiFingerTipViewMove2()
	MultiFingerTipAnimationID_Y2 = FingerTip1:setValueTrans(20, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "MultiFingerTipViewMoveFrame", "MultiFingerTipViewMove1", 0)	
end

-- Alpha Trans
function MultiFingerTipViewChangeAlpha(ft, c, ud)
	local v = nil
	for i = 0, 5 do
		v = MultiFingerTipView[i]
		if v:isHide() == false then
			v:setAlpha(c)
		end
	end
end

function MultiFingerTipViewAlpha1()
	MultiFingerTipAnimationID_Alpha = FingerTip1:setValueTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.1, 0.0, "", "MultiFingerTipViewChangeAlpha", "MultiFingerTipViewAlpha2", 0)
end

function MultiFingerTipViewAlpha2()
	MultiFingerTipAnimationID_Alpha = FingerTip1:setDelayEvent(1.5, "MultiFingerTipViewAlpha3", 0)
end

function MultiFingerTipViewAlpha3()
	MultiFingerTipAnimationID_Alpha = FingerTip1:setValueTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.1, 0.0, "", "MultiFingerTipViewChangeAlpha", "MultiFingerTipViewAlpha4", 0)
end

function MultiFingerTipViewAlpha4()
	MultiFingerTipAnimationID_Alpha = FingerTip1:setDelayEvent(3.0, "MultiFingerTipViewAlpha1", 0)
end




function OnPressRookieGuideMask(self)
	ShowFloatMessageGroup(GetMultiLang("ml_Guide&&shaoxia"), 1.0)
end




