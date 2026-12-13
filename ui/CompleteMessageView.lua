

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


EDITORMOVEUPLARGE           = 400
EDITORMOVEUPSMALL           = 200
EDITORMOVEUPNULL            = 0
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
sw                             = 0
sh                             = 0

EditorMovedUp                  = nil

LeftPartViewPosX               = 0 
LeftPartViewPosY               = 0
RightPartViewPosX              = 0
RightPartViewPosY              = 0
ErrorSrc                       = "png/ui/generalBackground/decline_icon.png"
RightSrc                       = "png/ui/windows/AllianceHallWindow/allow_icon.png"


InputRealname                  = nil
InputUsefulQQ                  = nil
InputEmailUrl                  = nil
InputPhoneNum                  = nil
InputIdentifyingCode           = nil
IsInputRealname                = false
IsInputUsefulQQ                = false
IsInputEmailUrl                = false
IsInputPhoneNum                = false
IsInputInputIdentifyingCode    = false


LeftPartView                   = nil
RightPartView                  = nil
RealNameEditor                 = nil
UsefulQQEditor                 = nil
EmailUrlEditor                 = nil
PhoneNumEditor                 = nil
IdentiferCodeEditor            = nil

RealNameEditorTag              = nil
UsefulQQEditorTag              = nil
EmailUrlEditorTag              = nil
PhoneNumEditorTag              = nil
IdentiferCodeEditorTag         = nil

GotIdentifyingCodeBtn          = nil
GotAwardBtn                    = nil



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

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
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
	AnimationOnShow()
	HideDock()
	ShowHeader()
end

function onHide()
end

function onLoad()
	thisGroup:RetainImage(RightSrc)
	InitViewLabelForLang()
	GeneralInitialization()
end

function HideDock()
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	
end

function ShowHeader()
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
end

function GeneralInitialization()
	sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    
	LeftPartView                   = MainWindow_LeftPart
	RightPartView                  = MainWindow_RightPart

	RealNameEditor                 = MainWindow_RightPart_realNameView_realNameEditor
	UsefulQQEditor                 = MainWindow_RightPart_usefulQQView_usefulQQEditor
	EmailUrlEditor                 = MainWindow_RightPart_emailUrlView_emailUrlEditor
	PhoneNumEditor                 = MainWindow_RightPart_phoneNumView_phoneNumEditor
	IdentiferCodeEditor            = MainWindow_RightPart_identifyingCodeView_identifyingCodeEditor

	RealNameEditorTag              = MainWindow_RightPart_realNameView_errorShow
	UsefulQQEditorTag              = MainWindow_RightPart_usefulQQView_errorShow
	EmailUrlEditorTag              = MainWindow_RightPart_emailUrlView_errorShow
	PhoneNumEditorTag              = MainWindow_RightPart_phoneNumView_errorShow
	IdentiferCodeEditorTag         = MainWindow_RightPart_identifyingCodeView_errorShow

	GotIdentifyingCodeBtn          = MainWindow_RightPart_identifyingCodeBtnView_gotIdentifyingCodeBtn
	GotAwardBtn  				   = MainWindow_RightPart_gotAwardView_gotAwardBtn

	LeftPartViewPosX               = LeftPartView:getX()
	LeftPartViewPosY               = LeftPartView:getY()
	RightPartViewPosX              = RightPartView:getX()
	RightPartViewPosY              = RightPartView:getY()

	GotIdentifyingCodeBtnEnable()
	GotAwardBtnEnable()
end


function InitViewLabelForLang()
	MainWindow_RightPart_realNameView_realName:setText(GetMultiLang("ml_CompleteMessageView&&realName"))
	MainWindow_RightPart_usefulQQView_usefulQQId:setText(GetMultiLang("ml_CompleteMessageView&&usefulQQId"))
	MainWindow_RightPart_emailUrlView_emailUrl:setText(GetMultiLang("ml_CompleteMessageView&&emailUrl"))
	MainWindow_RightPart_phoneNumView_phoneNumName:setText(GetMultiLang("ml_CompleteMessageView&&phoneNumName"))
	MainWindow_RightPart_identifyingCodeBtnView_gotIdentifyingCode:setText(GetMultiLang("ml_CompleteMessageView&&gotIdentifyingCode"))
	MainWindow_RightPart_identifyingCodeView_identifyingCodeName:setText(GetMultiLang("ml_CompleteMessageView&&identifyingCodeName"))
	MainWindow_RightPart_gotAwardView_GotAward:setText(GetMultiLang("ml_CompleteMessageView&&GotAward"))
end
---
---滑入
---
function AnimationOnShow()
	LeftPartView:setPositionTrans(-LeftPartView:getWidth() ,LeftPartViewPosY,LeftPartViewPosX,LeftPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
	RightPartView:setPositionTrans(RightPartViewPosX + sw ,RightPartViewPosY,RightPartViewPosX,RightPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

---
---滑出
---
function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartViewPosX,LeftPartViewPosY,-LeftPartView:getWidth(),LeftPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
	RightPartView:setPositionTrans(RightPartViewPosX,RightPartViewPosY,RightPartViewPosX + sw,RightPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnHideTweenComplete", 0.5)
end
---
---隐藏页面
---
function OnHideTweenComplete( ft, c, ud )
    CleanEditor()
    ShowWindowByName("FreePhoneRate",false)
    --sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end





---
---获得验证码
---
function gotIdentifyingCodeBtnPress( self )
	if IsInputPhoneNum == false then
		PhoneNumEditorDone(PhoneNumEditor)
	else 
		local DataTable = {}
    	DataTable[1] = "User.sendBindPhoneCode"
    	DataTable[2] = {InputPhoneNum}
    	local paraTableJsonStr = json4lua_encode( DataTable )
    	XCLOG( "Json For Send IdentifyingCode: " .. paraTableJsonStr )
    	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnIdentifyingCodeComplete", 1)

    	GotIdentifyingCodeBtnDisable()
		return
	end
	ShowFloatMessageGroup( GetMultiLang("ml_CompleteMessageView&&InpurPhoneNum") ,1.5)
end

---
---领取按钮
---
function gotAwardBtnPress( self )
	XCLOG("领取按钮")
	--ShowWindowByName("FreePhoneRate",true)
	if IsInputRealname == false then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&NameCanNotBeNull"),1.5)
		return
	end

	if IsInputPhoneNum == false then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InputRightPhoneNum") ,1.5)
		return
	end

	if IsInputUsefulQQ == false then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InputRightQQNum") ,1.5)
		return
	end

	if IsInputEmailUrl == false then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InputRightEmailUrl"), 1.5 )
		return
	end

	if IsInputInputIdentifyingCode == false then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InputRightIdentiferCode") ,1.5)
		return
	end
	
	--向后台发送消息
	local DataTable = {}
	DataTable[1] = "User.bindPhoneVerify"
	DataTable[2] = {InputPhoneNum,InputIdentifyingCode,InputRealname,InputUsefulQQ,InputEmailUrl}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send GotAward : " .. paraTableJsonStr )
	GotAwardBtnDisable()
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGotAwardBtnPressComplete", 1)
end

---
---返回按钮
---
function onGoBackBtnPress( self )
	AnimationOnHide()
end


-- *************************************************
-- CallBack Functions
-- *************************************************
function OnIdentifyingCodeComplete( event ,is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("JSON For Str:"..str)
    if ec == 0 then
    	local flags = json4lua_decode(str)
    	local flagNum = tonumber(flags.flag)
    	XCLOG("flags:"..tostring(flagNum))
    	if flagNum == 0 then
    		--验证码已发送
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&IdentiferCodeSended"),1.5)
    		return
    	elseif flagNum == 1 then
    		--手机号已被绑定
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&PhoneNumBindinged"),1.5)
    	elseif flagNum == 2 then
    		--冷却中
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&CoolingOff"),1.5)
    	elseif flagNum == 3 then
    		--发送端信息错误
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&SendError"),1.5)
    	elseif flagNum == 4 then
    		--手机号错误
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&PhoneNumError"),1.5)
    	else
    		--输入手机号
    		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InpurPhoneNum"),1.5)
    	end
    	return
    end
    --网络错误
    ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InternetError"),1.5)
end

function OnGotAwardBtnPressComplete( event , is )
	local ec = is:readInt()
	local ud = is:readInt()
	local str = is:readUTF8()
	XCLOG("strLff:"..str)
	if ec == 0 then
		local falgs = json4lua_decode(str)
		local falgNum = tonumber(falgs.flag)
		if falgNum == 0 then
			--绑定成功
			sendEvent(EVENT_COMEPLTE_MESSAGE_SUCCESS,nil,"FreePhoneRate")
			ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&BindingSuccessful"),1.5)
			MainWindow:setDelayEvent(1.5, "AnimationOnHide", 0)
		elseif falgNum == 1 then
			--账号已经绑定
			ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&AccountNumBindinged"),1.5)
		elseif falgNum == 2 then
			--验证码已过有效期
			ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&IdentiferCodeOverdue"),1.5)
		elseif falgNum == 3 then
			--验证码错误
			ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&IdentiferCodeError"),1.5)
		elseif falgNum == 4 then
			--手机号已被使用
			ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&PhondNumberUsed"),1.5)
		end
		GotAwardBtnEnable()
		return
	end
	ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InternetError"),1.5)
end
-- *************************************************
-- onEvent Functions
-- *************************************************
function onEvent(msgid, is)
   if msgid == EVENT_GAME_LOG_OUT then
   		CleanEditor()
   end
end



-- *************************************************
-- onEditor Function
-- *************************************************
--键盘出现,输入框上移
function OnSearchNameKeyboardShow(self)
	local editorPosY = self:getYFromPhoneScreen()
	GotAwardBtnEnable()
	if self:getTag() == "phoneNumEditor" then
		GotIdentifyingCodeBtnEnable()
	end

	if editorPosY < 600 then
		LeftPartView:setPositionTrans(LeftPartViewPosX,LeftPartViewPosY,LeftPartViewPosX,LeftPartViewPosY - 150,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		RightPartView:setPositionTrans(RightPartViewPosX ,RightPartViewPosY,RightPartViewPosX,RightPartViewPosY - 150,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		EditorMovedUp = EDITORMOVEUPSMALL
	else
		LeftPartView:setPositionTrans(LeftPartViewPosX,LeftPartViewPosY,LeftPartViewPosX,LeftPartViewPosY - 350,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		RightPartView:setPositionTrans(RightPartViewPosX ,RightPartViewPosY,RightPartViewPosX,RightPartViewPosY - 350,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		EditorMovedUp = EDITORMOVEUPLARGE
	end
end

--键盘消失，输入框移回来
function OnSearchNameKeyboardHide(self)
	local editorPosY = self:getYFromPhoneScreen()
	if EditorMovedUp == EDITORMOVEUPSMALL then
		LeftPartView:setPositionTrans(LeftPartViewPosX,LeftPartViewPosY - 150,LeftPartViewPosX,LeftPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		RightPartView:setPositionTrans(RightPartViewPosX ,RightPartViewPosY - 150,RightPartViewPosX,RightPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
	elseif EditorMovedUp == EDITORMOVEUPLARGE then
		LeftPartView:setPositionTrans(LeftPartViewPosX,LeftPartViewPosY - 350,LeftPartViewPosX,LeftPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
		RightPartView:setPositionTrans(RightPartViewPosX ,RightPartViewPosY - 350,RightPartViewPosX,RightPartViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)
	end
	EditorMovedUp = nil
end

--输入完成
function RealNameEditorDone(self)
	OnSearchNameKeyboardHide(self)
	XCLOG("realName:"..self:getText())
	InputRealname = self:getText()
	-- body
	if InputRealname == "" then
		ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&NameCanNotBeNull"),1.5)
		SetErrorShowError(RealNameEditorTag)
		InputRealname = nil
		IsInputRealname = false
	else
		SetErrorShowRight(RealNameEditorTag)
		IsInputRealname = true
	end
	
end

function UsefulQQEditorDone(self)
	OnSearchNameKeyboardHide(self)
	XCLOG("QQ:"..self:getText())
	local QQNum = self:getText()
	if isNumbers(QQNum)   then
		if stringLength(QQNum) < 12 then
			SetErrorShowRight(UsefulQQEditorTag)
			InputUsefulQQ = QQNum
			IsInputUsefulQQ = true
			return
		end
	end
	SetErrorShowError(UsefulQQEditorTag)
	ShowFloatMessageGroup(GetMultiLang("ml_CompleteMessageView&&InputRightQQNum"),1.5)
end


function EmailUrlEditorDone(self)
	OnSearchNameKeyboardHide(self)
	XCLOG("Email:"..self:getText())
	local emailUrl = self:getText()
	if isEmail(emailUrl) then
		XCLOG("正确")
		SetErrorShowRight(EmailUrlEditorTag)
		InputEmailUrl = emailUrl
		IsInputEmailUrl = true
	else
		XCLOG("错误")
		SetErrorShowError(EmailUrlEditorTag)
		ShowFloatMessageGroup( GetMultiLang("ml_CompleteMessageView&&InputRightEmailUrl"), 1.5 )
	end
end


function PhoneNumEditorDone(self)
	OnSearchNameKeyboardHide(self)
	XCLOG("Phone:"..self:getText())
	local str = self:getText()
	SetErrorShowRight(PhoneNumEditorTag)
	if isNumbers( str ) then
		if stringLength( str ) == 11 then
			InputPhoneNum = str
			IsInputPhoneNum = true
			return
		end
	end
	InputPhoneNum = nil
	IsInputPhoneNum = false
	SetErrorShowError(PhoneNumEditorTag)
	ShowFloatMessageGroup( GetMultiLang("ml_CompleteMessageView&&InpurPhoneNum") ,1.5)
end

function IdentifyingCodeEditorDone(self)
	OnSearchNameKeyboardHide(self)
	XCLOG("IdentiferCode:"..self:getText())
	InputIdentifyingCode = self:getText()
	IsInputInputIdentifyingCode = true
	-- body
end



function CleanEditor()
	InputRealname                  = nil
	InputUsefulQQ                  = nil
	InputEmailUrl                  = nil
	InputPhoneNum                  = nil
	InputIdentifyingCode           = nil
	IsInputRealname                = false
	IsInputUsefulQQ                = false
	IsInputEmailUrl                = false
	IsInputPhoneNum                = false
	IsInputInputIdentifyingCode    = false
	RealNameEditor:editorClear()
	UsefulQQEditor:editorClear()
	EmailUrlEditor:editorClear()
	PhoneNumEditor:editorClear()
	IdentiferCodeEditor:editorClear()
	SetErrorShowError(RealNameEditorTag)
	SetErrorShowError(UsefulQQEditorTag)
	SetErrorShowError(EmailUrlEditorTag)
	SetErrorShowError(PhoneNumEditorTag)
	SetErrorShowError(IdentiferCodeEditorTag)
end

--设置获取验证码按钮不可用
function GotIdentifyingCodeBtnDisable()
	GotIdentifyingCodeBtn:setTouchEnable(0)
	GotIdentifyingCodeBtn:setStateImage(0,"png/ui/generalButtons/green_long_btn_on.png")
	GotIdentifyingCodeBtn:setStateImage(1,"png/ui/generalButtons/green_long_btn_on.png")
end

--设置获取验证码按钮可用
function GotIdentifyingCodeBtnEnable()
	GotIdentifyingCodeBtn:setTouchEnable(1)
	GotIdentifyingCodeBtn:setStateImage(0,"png/ui/generalButtons/green_long_btn.png")
	GotIdentifyingCodeBtn:setStateImage(1,"png/ui/generalButtons/green_long_btn_on.png")
end

--设置获取奖励按钮不可用
function GotAwardBtnDisable()
	GotAwardBtn:setTouchEnable(0)
	GotAwardBtn:setStateImage(0,"png/ui/generalButtons/light_green_big_btn_on.png")
	GotAwardBtn:setStateImage(1,"png/ui/generalButtons/light_green_big_btn_on.png")
end

--设置获取奖励按钮可用
function GotAwardBtnEnable()
	GotAwardBtn:setTouchEnable(1)
	GotAwardBtn:setStateImage(0,"png/ui/generalButtons/light_green_big_btn.png")
	GotAwardBtn:setStateImage(1,"png/ui/generalButtons/light_green_big_btn_on.png")
end

-- *************************************************
-- Help Function
-- *************************************************
function SetErrorShowRight( aImageView )
	aImageView:setImage(RightSrc)
end

function SetErrorShowError( aImageView )
	aImageView:setImage(ErrorSrc)
end

---
---是否符合邮箱地址
---
function isEmail(str)
    --return string.find(aStr,"%w+([-+.]%w+)*@%w+([-.]%w+)*%.%w+([-.]%w+)*")
     if string.len(str or "") < 6 then return false end
     local b,e = string.find(str or "", '@')
     local bstr = ""
     local estr = ""
     if b then
         bstr = string.sub(str, 1, b-1)
         estr = string.sub(str, e+1, -1)
     else
         return false
     end
     -- check the string before '@'
     local p1,p2 = string.find(bstr, "[%w_]+")
     if (p1 ~= 1) or (p2 ~= string.len(bstr)) then return false end
     
     -- check the string after '@'
     if string.find(estr, "^[%.]+") then return false end
     if string.find(estr, "%.[%.]+") then return false end
     if string.find(estr, "@") then return false end
     if string.find(estr, "[%.]+$") then return false end
 
     _,count = string.gsub(estr, "%.", "")
    if (count < 1 ) or (count > 3) then
         return false
    end
    return true
end

---
---字符串是否是数字串
---
function isNumbers( str )
	return string.find(str,"^[+-]?%d+$")
end

---
---字符串长度
---
function stringLength( str )
	return string.len(str)
end