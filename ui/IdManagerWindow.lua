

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


RefreshVerifyTime = 0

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
    RegistRareItemRefreshTimer()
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

    XCLOG(" TaskWindow  onshow  ")

    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    InitView()


    if (RefreshVerifyTime ~= 0) then
        EnableTimer( RareItemRefreshTimer )
    end


    AnimateOnShowInitialization()
    AnimationOnShow()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end



function onHide()

    DefaultHashKey = nil
end

function onLoad()
	GeneralInitialization()

end


function ClearWindow()
    NoticeListView:deleteAllSubView()
end


CurChannelID = nil
function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    RightPartView = MainWindow_RightPart
    LeftPartView = MainWindow_LeftPart

    ManagerView = MainWindow_RightPart_ManagerView
    ChangePwView = MainWindow_RightPart_ChangePwView
    BindingView = MainWindow_RightPart_BindingView

    DefaultIdView = MainWindow_RightPart_ManagerView_DefaultIdView
    NormalIdView = MainWindow_RightPart_ManagerView_NormalIdView

    UIDLabel = MainWindow_RightPart_ManagerView_UIDLabel
    ManagerIdLabel = MainWindow_RightPart_ManagerView_NormalIdView_IdLabel
    ManagerPwLabel = MainWindow_RightPart_ManagerView_NormalIdView_PwLabel


    DefaultTip1 = MainWindow_RightPart_ManagerView_DefaultIdView_Tip
    DefaultTip2 = MainWindow_RightPart_ManagerView_DefaultIdView_Tip2

    OldPwEditor = MainWindow_RightPart_ChangePwView_OldPwEditor
    NewPwEditor = MainWindow_RightPart_ChangePwView_NewPwEditor
    NewPwEditor2 = MainWindow_RightPart_ChangePwView_NewPwEditor2

    PhoneEditor = MainWindow_RightPart_BindingView_PhoneEditor
    VerifyEditor = MainWindow_RightPart_BindingView_VerifyEditor

    BindingLabel = MainWindow_RightPart_ManagerView_BindingLabel
    BindingBtn = MainWindow_RightPart_ManagerView_BindingBtn
    BindingBtnLabel = MainWindow_RightPart_ManagerView_BindingBtn_Label

    GetVerifyBtn = MainWindow_RightPart_BindingView_GetVerifyBtn
    GetVerifyLabel = MainWindow_RightPart_BindingView_GetVerifyLabel


    MainWindow_RightPart_ManagerView_NormalIdView_ChangePwBtnLabel:setEnable(false)
    MainWindow_RightPart_ChangePwView_OkBtnLabel:setEnable(false)
    MainWindow_RightPart_ChangePwView_CancleBtnLabel:setEnable(false)
    MainWindow_RightPart_ManagerView_BindingBtn_Label:setEnable(false)
    MainWindow_RightPart_BindingView_BandingPhoneLabel:setEnable(false)
    MainWindow_RightPart_BindingView_CancleBtnLabel:setEnable(false)
    MainWindow_RightPart_LogoutBtnLabel:setEnable(false)


    GetVerifyLabel:setEnable(false)

    InitXmlAllText()


    local defaultTipStr = GetMultiLang("ml_IdManagerWindow&&noticeTip")
    DefaultTip1:rtClear()
    DefaultTip1:rtAppendText(defaultTipStr, "Default-20", 20, FONT_COLOR_YELLOW)

    defaultTipStr = GetMultiLang("ml_IdManagerWindow&&setIdAndPw")
    DefaultTip2:rtClear()
    DefaultTip2:rtAppendText(defaultTipStr, "Default-30", 30, FONT_COLOR_GREEN, "SetDefaultId")


    CurChannelID = getConfig("channel")

    TimerInitialization()
end

function InitXmlAllText(  )
    MainWindow_RightPart_ManagerView_DefaultIdView_IdLabel:setText( GetMultiLang("ml_IdManagerWindow&&account") .. ": " .. GetMultiLang("ml_LoginWindow&&defaultAccount"))
    MainWindow_RightPart_ManagerView_DefaultIdView_PwLabel:setText(GetMultiLang("ml_IdManagerWindow&&account") .. ": " .. GetMultiLang("ml_EndBattleWindow&&nothing") )
    MainWindow_RightPart_ManagerView_NormalIdView_IdLabel:setText(GetMultiLang("ml_IdManagerWindow&&account") .. ": " .. GetMultiLang("ml_LoginWindow&&defaultAccount"))
    MainWindow_RightPart_ManagerView_NormalIdView_PwLabel:setText(GetMultiLang("ml_IdManagerWindow&&account") .. ": " .. GetMultiLang("ml_EndBattleWindow&&nothing") )
    MainWindow_RightPart_ManagerView_NormalIdView_ChangePwBtnLabel:setText(GetMultiLang("ml_IdManagerWindow&&changePw"))

    MainWindow_RightPart_ChangePwView_Label1:setText(GetMultiLang("ml_IdManagerWindow&&oldPassword"))
    MainWindow_RightPart_ChangePwView_Label2:setText(GetMultiLang("ml_IdManagerWindow&&newPassword"))
    MainWindow_RightPart_ChangePwView_Label3:setText(GetMultiLang("ml_IdManagerWindow&&checkNewPassword"))

    MainWindow_RightPart_ChangePwView_OkBtnLabel:setText(GetMultiLang( "ml_GeneralLang&&ok"))
    MainWindow_RightPart_ChangePwView_CancleBtnLabel:setText(GetMultiLang( "ml_GeneralLang&&cancle"))
    MainWindow_RightPart_LogoutBtnLabel:setText(GetMultiLang("ml_IdManagerWindow&&logOut"))

    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_IdManagerWindow&&idManager"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function CloseClickedFunction()
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( LastWindowName )
	bos:writeBool( true )
    bos:writeBool( true )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )

end


function InitData()



    InitSaveData()
    InitIdData()

end

function InitIdData()

    CurUID = GetDataCenterInfoTool("UserArchive&&player_info", "hashKey")
    XCLOG("CurUID : " .. CurUID)

    local idData = OldSaveData.idData
    CurIdData = idData[OldSaveData.curAccount]

    XCLOG("CurIdData : " .. tostring( json4lua_encode(CurIdData) ))
end



function InitView()

    ManagerView:setHide(false)
    ChangePwView:setHide(true)
    BindingView:setHide(true)


    UIDLabel:setText("UID: " .. CurUID)

    if (CurUID == DefaultHashKey) then
        --默认账号
        DefaultIdView:setHide(false)
        NormalIdView:setHide(true)

    else
        --正常账号
        DefaultIdView:setHide(true)
        NormalIdView:setHide(false)

        SetNormalIdView()
    end

    if (CurChannelID == CHANNEL_APP_STORE) then
        --判断有没有手机绑定
        if (CurIdData.isBindMobile ~= true) then
            --没有绑定手机
            if (OldSaveData.curAccount == "-1") then
                --默认账号
                BindingBtn:setHide(true)
                BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&notBangdingPhone1"))
            else
                BindingBtn:setHide(false)
                BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&notBangdingPhone2"))
            end

        else
            --绑定手机
            BindingBtn:setHide(true)
            BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&BangdingPhone"))
        end

    else
        --判断有没有密保
        if (CurIdData.setted_quest ~= 1) then
            --没有密保
            if (OldSaveData.curAccount == "-1") then
                --默认账号
                BindingBtn:setHide(true)
                BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&notPwProtection1"))
            else
                BindingBtn:setHide(false)
                BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&notPwProtection2"))
            end
        else
            BindingBtn:setHide(true)
            BindingLabel:setText(GetMultiLang("ml_IdManagerWindow&&PwProtection"))
        end

        BindingBtnLabel:setText(GetMultiLang("ml_IdManagerWindow&&setup"))

    end

end

--设置普通账号view
function SetNormalIdView()

    local len = string.len( CurIdData.pw )
    local pwText = ""
    for i=1, len do
        pwText = pwText .. "*"
    end

    ManagerIdLabel:setText(GetMultiLang("ml_IdManagerWindow&&account") .. ": " .. CurIdData.id)
    ManagerPwLabel:setText(GetMultiLang("ml_IdManagerWindow&&password") .. ": " .. pwText)

end



FirstFlag = true
--绑定默认账号
function SetDefaultId()

    XCLOG(" in SetDefaultId  ")

    sendEvent( EVENT_CHANGE_DEFAULT_ID, nil, "LoginWindow", true )

    GameLogout()

    local view = UI:FindGroup("LoginWindow")
    if view==nil then
        view=UI:LoadFromXml("ui/LoginWindow.xml")
    end
    if view~=nil then
        view:setHide(false)
        thisGroup:setHide(true)
    end

end

--初始化本地数据
function InitSaveData()

    local fis = FileInputStream("../Documents/SaveData")
    OldSaveData = {}
    if fis:available() ~= 0 then
        local str = fis:readUTF8()
        OldSaveData = json4lua_decode(str)
        if getPlatformToStr() == "Windows Phone 8" then
            fis:delete()
        end
    end

    getDefaultHashKey()

end


--获取默认账号 hashKey
function getDefaultHashKey()

    local idData = OldSaveData.idData

    XCLOG("idData : " .. json4lua_encode(idData))

    if (idData ~= nil) then
        for key, value in pairs(idData) do
            XCLOG("getDefaultHashKey  key ,,, " .. key)
            if (key == "-1") then
                DefaultHashKey = value.hashKey
                break
            end

        end
    end

    if (DefaultHashKey == nil) then
        DefaultHashKey = -1
    end

end

--显示修改密码界面
function OnChangePwPressed()
    ManagerView:setHide(true)
    ChangePwView:setHide(false)
end


--修改密码
function OnChangePasswordClick()


    local oldPw = OldPwEditor:getText()
    local newPw = NewPwEditor:getText()
    local newPw2 = NewPwEditor2:getText()


    if (string.len(oldPw) < 1 or string.len(newPw) < 1 or string.len(newPw2) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end


    local a, num = string.gsub(newPw, "%W", ".")

    if (string.len(newPw) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end

    if (newPw ~= newPw2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end

    if (oldPw == newPw) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip2"), nil, nil, nil, nil, false)
        return
    end


    MainWindow:setEnable(false)

    local dataStr = nil
    if (CurChannelID == CHANNEL_APP_STORE) then
        dataStr = "\"userid\":\"" .. tostring(CurIdData.userid) .. "\",\"username\":\"" .. tostring(CurIdData.id) .. "\",\"token\":\"" .. tostring(CurIdData.token) .. "\",\"passwd\":\"" .. tostring(oldPw) ..
                "\",\"newpasswd\":\"" .. tostring(newPw) .. "\""
    else
        dataStr = "\"userid\":\"" .. tostring(CurIdData.userid) .. "\",\"username\":\"" .. tostring(CurIdData.id) .. "\",\"session_key\":\"" .. tostring(CurIdData.session_key) .. "\",\"passwd\":\"" .. tostring(oldPw) ..
                "\",\"newpasswd\":\"" .. tostring(newPw) .. "\""
    end
     

    XCLOG(" IN OnChangePasswordClick .. dataStr:" .. dataStr)
    local interface = "change_password.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnChangePasswordClickEnd", 1)

end


--修改密码 回调
function OnChangePasswordClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnChangePasswordClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    MainWindow:setEnable(true)

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        CurIdData.token = tmpTable.token
        CurIdData.tokenExpire = tmpTable.tokenExpire
        CurIdData.pw = NewPwEditor:getText()
        SaveIDInDocuments()

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), nil, nil, nil, nil, false)
        OnChangePasswordCancleClick()
    elseif (ec == (550 + 10000) or ec == 1005) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&oldPwFail"), nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&changeFail"), nil, nil, nil, nil, false)
    end

end

--取消修改密码
function OnChangePasswordCancleClick()

    ChangePwView:setHide(true)
    ManagerView:setHide(false)
    CleanChangePwViewEditor()
end

--进入绑定view  
function EnterBindingView()

    if (CurChannelID == CHANNEL_APP_STORE) then
        --绑定手机
        ManagerView:setHide(true)
        BindingView:setHide(false)
        CleanBindingViewEditor()
    else
        --密保绑定
        sendEvent(EVENT_SET_MI_BAO, nil , "LoginWindow", true)
        ShowWindowByName("LoginWindow")
    end

end


--获取绑定手机 验证码
function OnVerifyBtnClick()


    local phoneNum = PhoneEditor:getText()
    local a, num = string.gsub(phoneNum, "%D", ".")
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end


    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end


    local dataStr = "\"userid\":\"" .. CurIdData.userid .. "\",\"username\":\"" .. CurIdData.id .. "\",\"token\":\"" .. CurIdData.token .. "\",\"mobile\":\"" .. phoneNum ..
    "\",\"act\":\"bindmobile\""

    XCLOG(" IN OnVerifyBtnClick .. dataStr:" .. dataStr)
    local interface = "bind_mobile.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnVerifyBtnClickEnd", 1)
end

--验证码 接口回调
function OnVerifyBtnClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnVerifyBtnClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    MainWindow:setEnable(true)

    if (ec == 0) then

        GetVerifyBtn:setHide(true)
        RefreshVerifyTime = DataCenterGetServerTime() + 200
        EnableTimer( RareItemRefreshTimer )

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip1"), nil, nil, nil, nil, false)
    elseif (ec == (570 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip2"), nil, nil, nil, nil, false)
    elseif (ec == (440 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip3"), nil, nil, nil, nil, false)
    elseif (ec == (490 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip4"), nil, nil, nil, nil, false)
    elseif (ec == (520 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip5"), nil, nil, nil, nil, false)
    elseif (ec == (560 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip6"), nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip7"), nil, nil, nil, nil, false)
    end


end


--输入验证码 绑定手机
function OnBandingPhoneClick()


    local phoneNum = PhoneEditor:getText()
    local verifyCode = VerifyEditor:getText()

    local a, num = string.gsub(phoneNum, "%D", ".")
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end


    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end

    if (string.len(verifyCode) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyNull"), nil, nil, nil, nil, false)
        return
    end


    local dataStr = "\"userid\":\"" .. CurIdData.userid .. "\",\"username\":\"" .. CurIdData.id .. "\",\"token\":\"" .. CurIdData.token .. "\",\"mobile\":\"" .. phoneNum ..
    "\",\"verifyCode\":\"" .. verifyCode .. "\",\"act\":\"verifymobile\""

    XCLOG(" IN OnBandingPhoneClick .. dataStr:" .. dataStr)
    local interface = "bind_mobile.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnBandingPhoneClickEnd", 1)

end


--绑定手机 接口回调
function OnBandingPhoneClickEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnBandingPhoneClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    MainWindow:setEnable(true)

    if (ec == 0) then


        CurIdData.isBindMobile = true
        SaveIDInDocuments()

        InitView()

        ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_IdManagerWindow&&bingDingSuccess"), nil, nil, nil, nil, false)
        BandingPhoneCancleClick()

    elseif (ec == (440 + 10000)) then
        ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_IdManagerWindow&&verifyTip3"), nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_IdManagerWindow&&bingDingFail"), nil, nil, nil, nil, false)
    end

end

--进入绑定手机界面
function BandingPhoneCancleClick()

    BindingView:setHide(true)
    ManagerView:setHide(false)

end


RareItemRefreshTimer = nil
function RegistRareItemRefreshTimer()
    XCLOG("  in  RegistRareItemRefreshTimer")
    RareItemRefreshTimer = RegistTimerEvent( 1, UpdateTime, nil )
end

--获取验证码 一定时间内无法重复调用 计时用
function UpdateTime()
    local CurrentTime = DataCenterGetServerTime()
    local tmpTime = RefreshVerifyTime - CurrentTime


    GetVerifyLabel:setText( GetMultiLang("ml_LoginWindow&&hasSend") .. " " .. math.floor(tmpTime) .. "s")

    if (tmpTime <= 0) then
        GetVerifyBtn:setHide(false)
        RareItemRefreshTimer = 0
        DisableTimer(RareItemRefreshTimer)
        GetVerifyLabel:setText(GetMultiLang("ml_IdManagerWindow&&getVerify"))
    end

end

--登出
function OnLogoutBtnPressed()
    GameLogout()

    local view = UI:FindGroup("LoginWindow")
    if view==nil then
        view=UI:LoadFromXml("ui/LoginWindow.xml")
    end
    if view~=nil then
        view:setHide(false)
        thisGroup:setHide(true)
    end
end

--存储到本地
function SaveIDInDocuments()
    OldSaveData.idData[OldSaveData.curAccount] = CurIdData

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end


function CleanChangePwViewEditor()

    OldPwEditor:editorClear()
    NewPwEditor:editorClear()
    NewPwEditor2:editorClear()
end

function CleanBindingViewEditor()
    PhoneEditor:editorClear()
    VerifyEditor:editorClear()
end


function OnGoBackButtonPressed()
	WaitingToGoBack = true
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_RECORD_LAST_WINDOW then

    end
end
































