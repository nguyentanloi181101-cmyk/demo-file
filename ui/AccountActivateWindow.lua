-- UIGroupTemplate.lua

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

local ACCOUTN_TIP_DELAYTIME = 10
local ACCOUNT_ENTER_DELAYTIME = 1800
local ACCOUNT_MIN_LENGTH    = 6

local ACCOUNT_NOT_EXIST  	= 1001  --账号不存在
local ACCOUNT_EXIST  		= 1002  --账号已存在
local PASSWORD_ERROR   		= 1005  --密码错误

UserAccount 				= nil
UserPassword 				= nil
RegisterUserStep 			= nil
RegisterUserTime            = 0
AccountTipNum 				= 0
EnterAccountTimer           = nil
UserInfo 					= {}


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

function onLoad()
	GeneralInitialization()
	InitXmlAllText()
end

function onShow()
	XCLOG("onShow account")
	GetUserAccountInfo()
end 

function onHide()
	RemoveEnterAccountTimer()
end


function onEvent(msgid, is)
	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end

function GeneralInitialization()
	AccountView 				= MainWindow_AccountView
	RegisterView 				= MainWindow_AccountView_RegisterView
	RegisterAccountEditor 		= MainWindow_AccountView_RegisterView_RegisterAccountView_AccountEditor
	RegisterPasswordEditor 		= MainWindow_AccountView_RegisterView_RegisterAccountView_PasswordEditor
	RegisterPasswordEnterEditor = MainWindow_AccountView_RegisterView_RegisterAccountView_PasswordEnterEditor
	RegisterAccountLabel 		= MainWindow_AccountView_RegisterView_RegisterAccountView_AccountEditorLabel
	RegisterPasswordLabel       = MainWindow_AccountView_RegisterView_RegisterAccountView_PasswordEditorLabel
	RegisterPasswordEnterLabel  = MainWindow_AccountView_RegisterView_RegisterAccountView_PasswordEnterEditorLabel
	RegisterRewardLabel 		= MainWindow_AccountView_RegisterView_RewardLabel
	RegisterBtnMask 			= MainWindow_AccountView_RegisterView_RegisterBtnMask
	FirstStepInfo 				= MainWindow_AccountView_RegisterView_FirstStepInfo

	ActivateView 				= MainWindow_AccountView_ActivateView
	SecondStepInfo              = MainWindow_AccountView_ActivateView_SecondStepInfo
	ActivateAccountEditorLabel  = MainWindow_AccountView_ActivateView_ActivateAccountView_ActivateAccountEditorLabel
	ActivateAccountEditor  		= MainWindow_AccountView_ActivateView_ActivateAccountView_ActivateAccountEditor
	ActivatePasswordEditorLabel = MainWindow_AccountView_ActivateView_ActivateAccountView_ActivatePasswordEditorLabel
	ActivatePasswordEditor  	= MainWindow_AccountView_ActivateView_ActivateAccountView_ActivatePasswordEditor
	ActivateRewardLabel    		= MainWindow_AccountView_ActivateView_ActivateRewardLabel
	ActivateBtnMask 			= MainWindow_AccountView_ActivateView_ActivateBtnMask

	EnterAccountView 			= MainWindow_AccountView_EnterAccountView
	ThirdStepInfo               = MainWindow_AccountView_EnterAccountView_ThirdStepInfo
	EnterAccountEditorLabel  	= MainWindow_AccountView_EnterAccountView_EnterView_EnterAccountEditorLabel
	EnterAccountEditor  		= MainWindow_AccountView_EnterAccountView_EnterView_EnterAccountEditor
	EnterPasswordEditorLabel 	= MainWindow_AccountView_EnterAccountView_EnterView_EnterPasswordEditorLabel
	EnterPasswordEditor  		= MainWindow_AccountView_EnterAccountView_EnterView_EnterPasswordEditor
	EnterRewardLabel    		= MainWindow_AccountView_EnterAccountView_EnterRewardLabel
	TimeInfo 					= MainWindow_AccountView_EnterAccountView_TimeInfo
	EnterBtnMask         		= MainWindow_AccountView_EnterAccountView_EnterBtnMask

	ModifyPasswordView 			= MainWindow_ModifyPasswordView
	ModifyAccountLabel 			= MainWindow_ModifyPasswordView_ModifyPasswordView_AccountLabel
	ModifyPasswordEditorLabel 	= MainWindow_ModifyPasswordView_ModifyPasswordView_ModifyPasswordEditorLabel
	ModifyPasswordEditor 		= MainWindow_ModifyPasswordView_ModifyPasswordView_ModifyPasswordEditor
	ModifyPasswordAgainLabel 	= MainWindow_ModifyPasswordView_ModifyPasswordView_ModifyPasswordAgainLabel
	ModifyPasswordAgainEditor 	= MainWindow_ModifyPasswordView_ModifyPasswordView_ModifyPasswordEnterEditor

	AccountTipView 				= MainWindow_AccountTipView
	PlatformId 					= MainWindow_AccountTipView_AccountTipInfoView_PlatformId
	ServerId 					= MainWindow_AccountTipView_AccountTipInfoView_ServerId
	AccountLabel 				= MainWindow_AccountTipView_AccountTipInfoView_AccountLabel
	PasswordLabel 				= MainWindow_AccountTipView_AccountTipInfoView_PasswordLabel
	NextStepBtn 				= MainWindow_AccountTipView_AccountTipInfoView_NextStepBtn
	NextStepLabel 				= MainWindow_AccountTipView_AccountTipInfoView_NextStepLabel
	NextStepBtnMask 			= MainWindow_AccountTipView_AccountTipInfoView_NextStepBtnMask

	RewardsView 				= MainWindow_RewardsView
	RewardCloseButton 			= MainWindow_RewardsView_InfoView_CloseRewardBtn
	InfoView 					= MainWindow_RewardsView_InfoView

	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
end

function InitXmlAllText()
	RegisterAccountLabel:setText(GetMultiLang("ml_AccountActivateWindow&&accountLabel"))
	RegisterPasswordLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordLabel"))
	RegisterPasswordEnterLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordEnterLabel"))
	FirstStepInfo:setText(GetMultiLang("ml_AccountActivateWindow&&firstStep"))
	RegisterRewardLabel:setText(GetGlobalSettingsValueByKey("registerUserReward1"))
	SecondStepInfo:setText(GetMultiLang("ml_AccountActivateWindow&&secondStep"))
	ActivateAccountEditorLabel:setText(GetMultiLang("ml_AccountActivateWindow&&accountLabel"))
	ActivatePasswordEditorLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordLabel"))
	ActivateRewardLabel:setText(GetGlobalSettingsValueByKey("registerUserReward2"))
	ThirdStepInfo:setText(GetMultiLang("ml_AccountActivateWindow&&thirdStep"))
	EnterAccountEditorLabel:setText(GetMultiLang("ml_AccountActivateWindow&&accountLabel"))
	EnterPasswordEditorLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordLabel"))
	EnterRewardLabel:setText(GetGlobalSettingsValueByKey("registerUserReward3"))
	ModifyPasswordEditorLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordLabel"))
	ModifyPasswordAgainLabel:setText(GetMultiLang("ml_AccountActivateWindow&&passwordEnterLabel"))
	RewardCloseButton:setText(GetMultiLang("ml_AccountActivateWindow&&enterLabel"))
end

function OnRegisterAccountEditorShow()
	XCLOG("OnRegisterAccountEditorShow 1")
end

function OnRegisterAccountEditorKeyboardHide()
	XCLOG("OnRegisterAccountEditorShow 2")
end

function OnRegisterAccountEditorKeyboardDone()
	XCLOG("OnRegisterAccountEditorShow 3")
end

function OnCloseAccountButtonClicked()
	XCLOG("OnAccountCloseButtonClicked")
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

--获取注册数据
function GetUserAccountInfo()
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.getUserInfo"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "ShowAccountActivateView For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetUserAccountInfoCallBack", 1)
end

function OnGetUserAccountInfoCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("GetUserAccountInfo: "..tostring(str))
    if ec == 0 then
        if str ~= nil then
            local data = json4lua_decode(str)
            ("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
            RegisterUserStep = data.registerUser
			RegisterUserTime = data.registerUserTime
			UserAccount = data.username
			ShowAccountActivateView()
        end
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ShowAccountActivateView()
	AccountView:setHide(false)
	RegisterView:setHide(true)
	ActivateView:setHide(true)
	EnterAccountView:setHide(true)
	ModifyPasswordView:setHide(true)
	AccountTipView:setHide(true)
	RewardsView:setHide(true)

	RegisterAccountEditor:editorClear()
	RegisterPasswordEditor:editorClear()
	RegisterPasswordEnterEditor:editorClear()
	ActivateAccountEditor:editorClear()
	ActivatePasswordEditor:editorClear()
	EnterAccountEditor:editorClear()
	EnterPasswordEditor:editorClear()
	ModifyPasswordEditor:editorClear()
	ModifyPasswordAgainEditor:editorClear()

	if RegisterUserStep == nil or RegisterUserStep == 0 then
		RegisterView:setHide(false)
	elseif RegisterUserStep == ACCOUNT_ACTIVATE_STEP_ONE then
		ActivateView:setHide(false)
	elseif RegisterUserStep == ACCOUNT_ACTIVATE_STEP_TWO then
		EnterAccountView:setHide(false)
		RegisterEnterAccountTimer()
	end
end

--*********************************************
--注册
function OnRegisterBtnClicked()
	XCLOG("OnRegisterBtnClicked")
	local account = RegisterAccountEditor:getText()
	local password = RegisterPasswordEditor:getText()
	--不能含有特殊字符
    local str, num = string.gsub(account, "[%_%!%`%'%\"%:%/%^%\\%&%%%$%#%@%(%)%-%+*]", ".")
    if str == nil or num == nil or num > 0 then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    end
    --首字符末字符不能是空格
    local firstChar = string.sub(account, 1, 1)
    local endChar = string.sub(account, -1, -1)
    XCLOG("firstChar : " .. tostring(firstChar))
    XCLOG("endChar : " .. tostring(endChar))
    if firstChar == " " or endChar == " " then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&illegalFirstOrEnd"), nil, nil, nil, nil, false)
        return
    end

	local accountLen = string.len(account)
	local passwordLen = string.len(password)
	local passwordEnter = RegisterPasswordEnterEditor:getText()
	if account == "" or password == "" or passwordEnter == "" or ACCOUNT_MIN_LENGTH > accountLen or ACCOUNT_MIN_LENGTH > passwordLen or password ~= passwordEnter then
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountTipInfo"), nil, nil, nil, nil, false)
		return
	end

	-- if password ~= passwordEnter then  --密码输入错误
	-- 	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&passwordError"), nil, nil, nil, nil, false)
	-- 	return
	-- end
	RegisterBtnMask:setHide(true)

	UserPassword = password
	--调用接口
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.createUserInfo"
    requestData[2] = {account, password}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnRegisterBtnClickedCallBack", 1)
end

function OnRegisterBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnRegisterBtnClickedCallBack: "..tostring(str))
    if ec == 0 then
    	if str ~= nil then
    		local data = json4lua_decode(str)
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
    		RegisterUserStep = data.registerUser
			RegisterUserTime = data.registerUserTime
			UserAccount = data.username
			UserInfo = data
    		AccountTipView:setHide(false)
    		NextStepBtnMask:setHide(false)
    		-- RefreshAccountTipView(data.userid, data.zone, data.username, UserPassword)
    		ShowRewardsView(data.rewards)
    	end
    elseif ec == ACCOUNT_EXIST then
    	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountExist"), nil, nil, nil, nil, false)
    elseif ec == ACCOUNT_NOT_EXIST then
    	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountNotExist"), nil, nil, nil, nil, false)
    else
    	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountTipInfo"), nil, nil, nil, nil, false)
    end
    MainWindow:setEnable(true)
end

--*********************************************
--激活
function OnActivateBtnClicked()
	XCLOG("OnActivateBtnClicked")
	local account = ActivateAccountEditor:getText()
	local password = ActivatePasswordEditor:getText()
	local accountLen = string.len(account)
	local passwordLen = string.len(password)
	if account == "" or password == "" or ACCOUNT_MIN_LENGTH > accountLen or ACCOUNT_MIN_LENGTH > passwordLen then
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&passwordError"), GetMultiLang("ml_AccountActivateWindow&&inputAgain"), GetMultiLang("ml_AccountActivateWindow&&modifyPassword"), OnClosePasswordErrorView, OnModifyPasswordErrorBtnClicked, true, GetMultiLang("ml_AccountActivateWindow&&warmLabel"))
		return
	end

	--调用接口
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.verifyUserInfo"
    requestData[2] = {account, password}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnActivateBtnClickedCallBack", 1)
end

function OnActivateBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnActivateBtnClickedCallBack: "..tostring(str))
    if ec == 0 then
    	if str ~= nil then
    		local data = json4lua_decode(str)
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
    		RegisterUserStep = data.registerUser
			RegisterUserTime = data.registerUserTime
			UserAccount = data.username
			ActivateView:setHide(true)
			EnterAccountView:setHide(false)
			RegisterEnterAccountTimer()

			--奖励
			ShowRewardsView(data.rewards)
		end
 	else
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&passwordError"), GetMultiLang("ml_AccountActivateWindow&&inputAgain"), GetMultiLang("ml_AccountActivateWindow&&modifyPassword"), OnClosePasswordErrorView, OnModifyPasswordErrorBtnClicked, true, GetMultiLang("ml_AccountActivateWindow&&warmLabel"))
	end
	MainWindow:setEnable(true)
end


--*********************************************
--更新时间
function RegisterEnterAccountTimer()
    XCLOG("OK in RegisTimer")
    if EnterAccountTimer == nil then
        EnterAccountTimer = RegistTimerEvent(1, UpdateEnterAccountTimer, nil)
        EnableTimer(EnterAccountTimer)
    end
end

function UpdateEnterAccountTimer()
    local currentTime = DataCenterGetServerTime()
    local endTime = RegisterUserTime + ACCOUNT_ENTER_DELAYTIME
    local deltaTime = endTime - currentTime
    if deltaTime > 0 then
        local timeStr = FormatDuration( deltaTime )
        local textInfo = GetMultiLang2("ml_AccountActivateWindow&&delayTimeLabel", 1, timeStr)
        DynamicConfigRichTextColor(TimeInfo, textInfo, "Default-20", 20, FONT_COLOR_WHITE, true)
    else
        RemoveEnterAccountTimer()
        EnterBtnMask:setHide(true)
        TimeInfo:setHide(true)
    end
end

function RemoveEnterAccountTimer()
    XCLOG("EnterAccountTimer")
    DisableTimer(EnterAccountTimer)
    EnterAccountTimer = nil
end

--关闭修改密码
function OnClosePasswordErrorView()
	XCLOG("OnClosePasswordErrorView")
	ActivatePasswordEditor:setText("")
end

--message 修改密码
function OnModifyPasswordErrorBtnClicked()
	XCLOG("OnModifyPasswordErrorBtnClicked")
	ModifyAccountLabel:setText(UserAccount)
	ModifyPasswordView:setHide(false)
end

--确认账号
function OnEnterAccountBtnClicked()
	XCLOG("OnEnterAccountBtnClicked")
	local currentTime = DataCenterGetServerTime()
    local endTime = RegisterUserTime + ACCOUNT_ENTER_DELAYTIME
    local deltaTime = endTime - currentTime
    if deltaTime > 0 then
    	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&notGetReward"), nil, nil, nil, nil, false)
    	return
    end

	local account = EnterAccountEditor:getText()
	local password = EnterPasswordEditor:getText()
	local accountLen = string.len(account)
	local passwordLen = string.len(password)
	if account == "" or password == "" or ACCOUNT_MIN_LENGTH > accountLen or ACCOUNT_MIN_LENGTH > passwordLen then
		-- ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountTipInfo"), nil, nil, nil, nil, false)
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&passwordError"), GetMultiLang("ml_AccountActivateWindow&&inputAgain"), GetMultiLang("ml_AccountActivateWindow&&modifyPassword"), OnClosePasswordErrorView, OnModifyPasswordErrorBtnClicked, true, GetMultiLang("ml_AccountActivateWindow&&warmLabel"))
		return
	end

	--调用接口
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.verifyUserInfo"
    requestData[2] = {account, password}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnEnterAccountBtnClickedCallBack", 1)
end

function OnEnterAccountBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnEnterAccountBtnClickedCallBack: "..tostring(str))
    if ec == 0 then
    	if str ~= nil then
    		local data = json4lua_decode(str)
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
    		RegisterUserStep = data.registerUser
			RegisterUserTime = data.registerUserTime
			UserAccount = data.username

			--奖励
			ShowRewardsView(data.rewards)
		end
 	else
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&passwordError"), GetMultiLang("ml_AccountActivateWindow&&inputAgain"), GetMultiLang("ml_AccountActivateWindow&&modifyPassword"), OnClosePasswordErrorView, OnModifyPasswordErrorBtnClicked, true, GetMultiLang("ml_AccountActivateWindow&&warmLabel"))
	end
	MainWindow:setEnable(true)
end

--*********************************************
--修改密码
function OnModifyPasswordBtnClicked()
	local password = ModifyPasswordEditor:getText()
	local passwordEnter = ModifyPasswordAgainEditor:getText()
	local passwordEnterLen = string.len(passwordEnter)
	local passwordLen = string.len(password)
	if password == "" or passwordEnter == "" or password ~= passwordEnter or ACCOUNT_MIN_LENGTH > passwordLen or ACCOUNT_MIN_LENGTH > passwordEnterLen then
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AccountActivateWindow&&accountTipInfo"), nil, nil, nil, nil, false)
		return
	end
	UserPassword = password
	--调用接口
	MainWindow:setEnable(false)
	local requestData = {}
    requestData[1] = "Activity.changePassword"
    requestData[2] = {UserAccount, password}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnModifyPasswordBtnClickedCallBack", 1)
end

function OnModifyPasswordBtnClickedCallBack(event, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnRegisterBtnClickedCallBack: "..tostring(str))
    if ec == 0 then
    	if str ~= nil then
    		local data = json4lua_decode(str)
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
    		RegisterUserStep = data.registerUser
			RegisterUserTime = data.registerUserTime

			ModifyPasswordView:setHide(true)
    		AccountTipView:setHide(false)
    		NextStepBtnMask:setHide(false)
    		RefreshAccountTipView(data.userid, data.zone, data.username, UserPassword)
    	end
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnCloseModifyPasswordBtnClicked()
	ModifyPasswordView:setHide(true)
end

--账号信息下一步
function OnNextStepBtnClicked()
	AccountTipView:setHide(true)
	ShowAccountActivateView()
end

function RefreshAccountTipView(platformId, serverId, account, password)
	PlatformId:setText(platformId)
	ServerId:setText(serverId)
	AccountLabel:setText(account)
	PasswordLabel:setText(password)
	AccountTipNum = ACCOUTN_TIP_DELAYTIME
	NextStepBtn:setEnable(false)
	NextStepLabel:setText(GetMultiLang("ml_AccountActivateWindow&&nextStepInfo", 1, ACCOUTN_TIP_DELAYTIME))
	MainWindow:setDelayEvent(1, "RefreshAccountTipButtonState", 0)
end

function RefreshAccountTipButtonState()
	AccountTipNum = AccountTipNum - 1
	if AccountTipNum == 0 then
		NextStepBtnMask:setHide(true)
		NextStepBtn:setEnable(true)
		NextStepLabel:setText(GetMultiLang("ml_AccountActivateWindow&&nextStep"))
	else
		NextStepLabel:setText(GetMultiLang2("ml_AccountActivateWindow&&nextStepInfo", 1, AccountTipNum))
		MainWindow:setDelayEvent(1, "RefreshAccountTipButtonState", 0)
	end
end

function OnCloseRewardBtnClicked()
	RewardsView:setHide(true)
	XCLOG("OnCloseRewardBtnClicked1: "..tostring(RegisterUserStep))
	if RegisterUserStep == ACCOUNT_ACTIVATE_STEP_ONE then
		RefreshAccountTipView(UserInfo.userid, UserInfo.zone, UserInfo.username, UserPassword)
	elseif RegisterUserStep == ACCOUNT_ACTIVATE_STEP_THREE then
		XCLOG("OnCloseRewardBtnClicked2: "..tostring(ACCOUNT_ACTIVATE_STEP_THREE))
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
	end
end

function ShowRewardsView(data)
	RewardsView:setHide(false)
	XCLOG("ShowRewardsView: "..tostring(json4lua_encode(data)))
	InfoView:deleteSubView("rewardItem")
	local itemData = GetItemBaseInfoById(data[1])
	local baseView = AddView( InfoView, "rewardItem", 279, 130, 82, 82, false, false )
    AddImageView( baseView, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
    AddImageView( baseView, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageByID(data[1]))
    AddLabelView( baseView, "count", 0, 57, 80, 22, AlignRight, "Default-20", 20, "ffffffff", false, data[2] )
end




