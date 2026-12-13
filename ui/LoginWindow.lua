
IsShowGoogleAdMob = false


local useFakeQuickLogin = 0
-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
ShouldPlayStoryLineDEMO = true
ShouldSkipOnShowFlag	= false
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
ERROR_CODE_NEED_UPDATE = 10
ERROR_CODE_12_HOUR_REFRESH = 29
ERROR_CODE_OTHER_LOGIN = 34
ERROR_CODE_WEI_HU = 3
ERROR_CODE_ID_LOCKED = 30
ERROR_CODE_NOT_DO_THINGS = 31
SELECT_HERO_TAI_EFFECT = {}
SELECT_HERO_TAI_EFFECT[1] = "s"
SELECT_HERO_TAI_EFFECT[2] = "h"
SELECT_HERO_TAI_EFFECT[3] = "h"
SELECT_HERO_EFFECT = {}
SELECT_HERO_EFFECT[1] = "htai"
SELECT_HERO_EFFECT[2] = "stai"
SELECT_HERO_EFFECT[3] = "ltai"
SELECT_HERO_EFFECT[4] = "htai"
SELECT_HERO_EFFECT[5] = "stai"
HeroDesc = {}
HeroDesc[1] = "水系：虚纳万物而倒映七彩，无意得失而唱绝天响。"
HeroDesc[2] = "火系：侵袭掠扰，迅烈刚猛，不可遏止。"
HeroDesc[3] = "雷系：震慑万物，正天地之气，惩世间奸邪。"
EFFECT_DA_YAN = "SY-dayan"
EFFECT_PI_FENG = "SY-pifeng"
EFFECT_SHU_YE = "SY-shuye"
CurId = nil       --当前账号
CurAccountType = nil
CurPassWord = nil --当前密码
OldSaveIDData = nil --本地存储账号的数据
AreaData = nil --大区数据
CurArea = nil --当前大区数据
OldSaveAreaData = nil --本地存储大区的数据
CurUserId = nil --当前的userId
CurSelectIDKey = nil --当默认账号时 为－1 否则等与普通账号名
QuickIDFlag = nil --一键注册标记位
IconPlayFlag = nil --进入游戏闪动画面
OldSaveData = nil --本地存储总数据
Logined = nil --已经登录过时 为true
LONG = 500
SHORT = 200
UID_58PLAY = ""

YNMKH_Client_ID = ""
YNMKH_Client_Secret_ID = ""

local subChannelID = ""

local SMLegendSpecialResetPasswordFlag = false

--[[
AllSelectCardId = {1012, 1004, 1008}
RealId = {1009, 1001, 1005}
]]

--默认
AllSelectCardId = {412, 384}  --选择时显示高星级cardId
RealId = {409, 381}           --发送给后台时选则角色Id为低星级的cardId

--  AllSelectCardId = {125}  --选择时显示高星级cardId
-- RealId = {121}           --发送给后台时选则角色Id为低星级的cardId

-- AllSelectCardId = {711, 716, 716}
-- RealId = {711, 716, 716}


RoleImgOffXY = {}
RoleImgOffXY[1] = {}
RoleImgOffXY[2] = {}
RoleImgOffXY[3] = {}
CurHero1Angle = 0
SelectHeroIndex = nil
SelectHeroFlag = false
IdErrorShowFlag = nil

IsShowVideo = false
MaxZoneId = 0
EnterGameZoneLabelY = 0
EnterGameZoneBgY = 0
CurrentChannelID = ""
LoginAccountType = ""
SGMYLoginData = nil


local MKH_LoginAPI_ErrMsgs = {}

MKH_LoginAPI_ErrMsgs.Register = {}
MKH_LoginAPI_ErrMsgs.Register[101] = {}
MKH_LoginAPI_ErrMsgs.Register[101].VN = "Tài khoản đã tồn tại hoặc thông tin chưa hợp lệ."
MKH_LoginAPI_ErrMsgs.Register[101].EN = "Account already exists!"
MKH_LoginAPI_ErrMsgs.Register[102] = {}
MKH_LoginAPI_ErrMsgs.Register[102].VN = "Thông tin không hợp lệ!"
MKH_LoginAPI_ErrMsgs.Register[102].EN = "Invalid sign."
MKH_LoginAPI_ErrMsgs.Register[103] = {}
MKH_LoginAPI_ErrMsgs.Register[103].VN = "Thông tin xác thực client không chính xác."
MKH_LoginAPI_ErrMsgs.Register[103].EN = "The client credentials were incorrect."

MKH_LoginAPI_ErrMsgs.Login = {}
MKH_LoginAPI_ErrMsgs.Login[101] = {}
MKH_LoginAPI_ErrMsgs.Login[101].VN = "Dữ liệu xác thực không thành công"
MKH_LoginAPI_ErrMsgs.Login[101].EN = "Input validation failed"
MKH_LoginAPI_ErrMsgs.Login[102] = {}
MKH_LoginAPI_ErrMsgs.Login[102].VN = "Thông tin không hợp lệ!"
MKH_LoginAPI_ErrMsgs.Login[102].EN = "Invalid sign."
MKH_LoginAPI_ErrMsgs.Login[103] = {}
MKH_LoginAPI_ErrMsgs.Login[103].VN = "Thông tin xác thực client không chính xác"
MKH_LoginAPI_ErrMsgs.Login[103].EN = "The client credentials were incorrect."
MKH_LoginAPI_ErrMsgs.Login[104] = {}
MKH_LoginAPI_ErrMsgs.Login[104].VN = "Thông tin đăng nhập không chính xác."
MKH_LoginAPI_ErrMsgs.Login[104].EN = "Login or password is invalid!"

MKH_LoginAPI_ErrMsgs.Reset = {}
MKH_LoginAPI_ErrMsgs.Reset[101] = {}
MKH_LoginAPI_ErrMsgs.Reset[101].VN = "Dữ liệu xác thực không thành công"
MKH_LoginAPI_ErrMsgs.Reset[101].EN = "Input validation failed"
MKH_LoginAPI_ErrMsgs.Reset[102] = {}
MKH_LoginAPI_ErrMsgs.Reset[102].VN = "Thông tin không hợp lệ!"
MKH_LoginAPI_ErrMsgs.Reset[102].EN = "Invalid sign."
MKH_LoginAPI_ErrMsgs.Reset[103] = {}
MKH_LoginAPI_ErrMsgs.Reset[103].VN = "Thông tin xác thực client không chính xác"
MKH_LoginAPI_ErrMsgs.Reset[103].EN = "The client credentials were incorrect."
MKH_LoginAPI_ErrMsgs.Reset[107] = {}
MKH_LoginAPI_ErrMsgs.Reset[107].VN = "Tài khoản hoặc mã bảo vệ không chính xác. "
MKH_LoginAPI_ErrMsgs.Reset[107].EN = "Login or security code is invalid!"

MKH_LoginAPI_ErrMsgs.Social = {}
MKH_LoginAPI_ErrMsgs.Social[101] = {}
MKH_LoginAPI_ErrMsgs.Social[101].VN = "Dữ liệu xác thực không thành công"
MKH_LoginAPI_ErrMsgs.Social[101].EN = "Input validation failed"
MKH_LoginAPI_ErrMsgs.Social[102] = {}
MKH_LoginAPI_ErrMsgs.Social[102].VN = "Thông tin không hợp lệ!"
MKH_LoginAPI_ErrMsgs.Social[102].EN = "Invalid sign."
MKH_LoginAPI_ErrMsgs.Social[103] = {}
MKH_LoginAPI_ErrMsgs.Social[103].VN = "Thông tin xác thực client không chính xác"
MKH_LoginAPI_ErrMsgs.Social[103].EN = "The client credentials were incorrect."
MKH_LoginAPI_ErrMsgs.Social[104] = {}
MKH_LoginAPI_ErrMsgs.Social[104].VN = "Thông tin đăng nhập không chính xác."
MKH_LoginAPI_ErrMsgs.Social[104].EN = "The user credentials were incorrect."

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
function Split(str, split_char)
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
-- *************************************************
-- UI Group General Functions
-- *************************************************

function HideGroup()
	thisGroup:setHide(true)
end
testflag = false
FirstOnShowFlg = true
function onShow()
	if ShouldSkipOnShowFlag == true then
		return
	end
	if testflag == true and LoadUserFlag == true then
    	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    end
    testflag = true
    --talkingData 统计用
    if (FirstOnShowFlg == true) then
        FirstOnShowFlg = false
        TDStatOnStart()
    end
    --登录过 则隐藏工具条 否则显示出来
    if (Logined) then
        HidePlatformToolsBar()
    else
        ShowPlatformToolsBar()
    end
    --初始化本地存储数据 （默认选中上次登录大区 和 账号）
    InitData()
    --出事话声音
    InitSound()
    MainWindow:setEnable(true)
    --显示登录界面
    MainWindow:setHide(false)
    --隐藏选人界面
    MainWindow2:setHide(true)
    --若登录过 重新获取大区列表
    if (Logined) then
        InitAreaData()
    end
    --"进入游戏" 闪动
    EnterGameIconShow()
    PauseBackgroundMusic()
    --登出时显示的进入游戏界面 若是自有账号 进入登录界面
    CheckCurShowView()
    GuideStep = 0
    QuickStartCreateIdFlag = false
    HasSetMIBAOFlag = 0
    HasSetPhoneFlag = false
    --进入绑定账号界面
    if (ChangeDefaultIdFlag == true) then
        ShowBindingIdView()
    end
    --进入密保绑定界面
    if (ShowMiBaoViewFlag == true) then
        ShowMiBaoView()
    end
    --显示Google广告
    if (IsShowGoogleAdMob == true and CurChannelID == CHANNEL_APP_STORE) then
        ShowGoogleAdMobBanner()
    end
    
    if CurChannelID == CHANNEL_APP_TW then
        QuickStartBtn:setHide(false)
    elseif CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI then
        FaceBookLoginView:setHide(false)
    end
    ShowHealthMessage()

    -- local SFWindow = UI:LoadFromXml("ui/Fortress.xml")
	-- if SFWindow ~= nil then
	-- 	SFWindow:setHide(false)
	-- end
end

ShowMiBaoViewFlag = false
CurrentClientVersion = nil
function onEvent(msgid, is)
    XCLOG("in LoginWindow onEvten  msgid: " .. tostring(msgid))
    if msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        --loadUser结束后调用
        XCLOG("ok in EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE")
        if CheckShouldShowResourceDownload()==true and subChannelID ~= CHANNEL_ANDROID_TW_JWDZS then
            MainWindow:setEnable(true)
            ShowDownLoadResourceAddOnTip()
        else
            RedressArenaTitle()
            GameInitialization()
            SubmitGameRoleInfo(3)
        end
    elseif msgid == EVENT_SEND_BIND_ACCOUNT_MESSAGE then
        XCLOG("EVENT_SEND_BIND_ACCOUNT_MESSAGE ... ")
        CurrentClientVersion = getAppVersion()
        if ( ValidateClientVersion( CurrentClientVersion , "1.5.5" ) == true ) then
            XCLOG("EVENT_SEND_BIND_ACCOUNT_MESSAGE ..... 1")
            ChangeDefaultIdFlag = false
        else
            XCLOG("EVENT_SEND_BIND_ACCOUNT_MESSAGE ..... 2")
            ChangeDefaultIdFlag = true
        end

    elseif msgid == EVENT_CHANGE_DEFAULT_ID then
        --进入绑定id模式
        ChangeDefaultIdFlag = true
    
    elseif msgid == EVENT_CHANNEL_PLATFORM_ADTW_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_ADTW_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_TW)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ADTWTY_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_ADTWTY_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_TWTY)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_APPTW_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_APPTW_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_APP_TW)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_APPTWTY_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_APPTWTY_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_APP_TWTY)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_IOSFB_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_IOSFB_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithFaceBookLogin(is, CHANNEL_FACEBOOK)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ADTHAI_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_ADTHAI_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithFaceBookLogin(is, CHANNEL_ANDROID_THAI)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_WP8_SF_LOGIN then
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_WIN_PHONE_8_SF)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_WP8_SF_MZZB_LOGIN then
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_WIN_PHONE_8_SF_MZZB)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_MYANMAR_LOGIN then
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, getChannel())
        end
    elseif msgid == EVENT_SEND_USERID_IDN then-----
        XCLOG("loginwindow EVENT_SEND_USERID_IDN")
        local userid = is:readUTF8()
        EnterGameIdLabel:setText(userid)
    elseif msgid == EVENT_SHOW_MMOGBALL_IDN then-----
        XCLOG("loginwindow EVENT_SHOW_MMOGBALL_IDN")
        ShowmmogBall()
    elseif msgid == EVENT_HIDE_MMOGBALL_IDN then-----
        XCLOG("loginwindow EVENT_HIDE_MMOGBALL_IDN")
        HidemmogBall()
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY)
        end  
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY2)
        end  
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN3 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY3)
        end  
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN4 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY4)
        end  
     elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN5 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY5)
        end 
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN6 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY6)
        end 
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN7 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN7")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY7)
        end 
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHHY_LOGIN8 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_JHHY_LOGIN8")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_JHHY8)
        end   
    elseif msgid == EVENT_SEND_USERID_JHHY then-----
        XCLOG("loginwindow EVENT_SEND_USERID_IDN")
        local userid = is:readUTF8()
        EnterGameIdLabel:setText(userid)
    elseif msgid == EVENT_RECEIVE_USERID_BY_LOGIN then
        XCLOG("loginwindow EVENT_RECEIVE_USERID_BY_LIGIN")
        local userid = is:readUTF8()
        EnterGameIdLabel:setText(userid)
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF_LOGIN2 then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF_LOGIN2")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF2)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSFDM_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSFDM_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_DM)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSFRD_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSFRD_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_RD)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF37_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF37_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_37)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSFLC_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSFLC_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_LC)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF185_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF185_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_185)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_IOSSF185_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF185_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_SF_185)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF456_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF456_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_456)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSFSW_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSFSW_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_SW)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSFLHH_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSFLHH_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_LHH)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_ANSF16WIFI_LOGIN then-----
        XCLOG("loginwindow EVENT_CHANNEL_PLATFORM_ANSF16WIFI_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_SF_16WIFI)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_M50_LOGIN then
        MainWindow:setEnable(true)
        XCLOG("EVENT_CHANNEL_PLATFORM_M50_LOGIN 1....")
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_M50_LOGIN 2....")
            OnEventDealWithPlatformLogin(is, CurrentChannelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_TKW_LOGIN then
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_TKW_LOGIN 2....")
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_CN_SF_TKW)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_FEE_ZHU_LOGIN then
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_TKW_LOGIN 2....")
            OnEventDealWithPlatformLogin(is, CHANNEL_ANDROID_FEE_ZHU)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_SYM_LOGIN then
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_TKW_LOGIN 2....")
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_REDAO2_LOGIN then
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_TKW_LOGIN 2....")
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_JIANWAN_LOGIN then
        if is:available() then
            XCLOG("EVENT_CHANNEL_PLATFORM_JIANWAN_LOGIN 2....")
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_SFRZ_LOGIN then
        XCLOG("EVENT_CHANNEL_PLATFORM_SFRZ_LOGIN ")
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_MR_LOGIN then
        XCLOG("EVENT_CHANNEL_PLATFORM_MR_LOGIN ")
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHQY_TXY then
        XCLOG("EVENT_CHANNEL_PLATFORM_JHQY_TXY ")
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_JHQY_HIGAME then
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end
    elseif msgid == EVENT_CHANNEL_PLATFORM_YNMKH_LOGIN then
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithFaceBookLogin(is, channelID)
        end
    elseif msgid == EVENT_MKH_SET_PASSWORD then
        XCLOG("EVENT_MKH_SET_PASSWORD ")                
        if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            thisGroup:setHide(false)
            SMLegendSpecialResetPasswordFlag = true
        end
        OnIdManagerBtnClick()
        HideIdManagerAllView()
        MKHSetNewPasswordView:setHide(false)

    elseif msgid == EVENT_CHANNEL_PLATFORM_JHQYBT then
        XCLOG("EVENT_CHANNEL_PLATFORM_JHQYBT ")
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithPlatformLogin(is, channelID)
        end   

    elseif msgid == EVENT_CHANNEL_PLATFORM_JWDZS then
        XCLOG("EVENT_CHANNEL_PLATFORM_JWDZS ")
        if is:available() then
            local channelID = getConfig("channel")
            OnEventDealWithFaceBookLogin(is, channelID)
        end   

    elseif msgid == EVENT_GAME_LOG_OUT then
        --登出
        XCLOG("ok in  LoginWindow  EVENT_GAME_LOG_OUT")
        HasShownNotice = false
        MainWindow:setEnable(true)
        local ec = is:readInt()
        if (ec == ERROR_CODE_OTHER_LOGIN) then
            if (IdErrorShowFlag ~= true) then
                IdErrorShowFlag = true
                ShowMessage(MainWindow, "idErrorTip", nil, GetMultiLang("ml_LoginWindow&&loginError1"), nil, nil, IdErrorTipClick, nil, false)
                -- ShowMessage(MainWindow, "idErrorTip", nil, "网络异常", nil, nil, IdErrorTipClick, nil, false)
            end
        elseif (ec == ERROR_CODE_WEI_HU) then
            --维护
            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, GetMultiLang("ml_LoginWindow&&loginError2"), nil, nil, ServerIsShutDown, nil, false)
        elseif (ec == ERROR_CODE_NEED_UPDATE) then
            --需升级
            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, GetMultiLang("ml_LoginWindow&&loginError3"), nil, nil, RestartGame, nil, false)
        elseif (ec == ERROR_CODE_12_HOUR_REFRESH) then
            --12点刷新
            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, GetMultiLang("ml_LoginWindow&&loginError4"), nil, nil, IdErrorTipClick, nil, false)
        elseif (ec == ERROR_CODE_ID_LOCKED) then
            --账号冷冻
            -- ShowMessage(MainWindow, "idErrorTip" .. ec, nil, GetMultiLang("ml_LoginWindow&&loginError5"), nil, nil, IdErrorTipClick, nil, false)
            local msgInfo = "您好，您的游戏账号数据出现异常，请联系官方工作人员进行相关处理。"
            if CurChannelID==CHANNEL_APP_THAI or CurChannelID==CHANNEL_ANDROID_THAI then
                msgInfo = "ไอดีคุณถูกระงับการใช้งาน โปรติดต่อ 026872777"
            elseif IsYNPlatformChannel() then
                msgInfo = "Tài khoản đang tạm khóa"
            elseif CurChannelID==CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU then
                msgInfo = "Your game account data is abnormal, please contact the official staff to solve your problem."
            end
            ShowMessage(MainWindow, "idErrorTip" .. ec, msgInfo, msgInfo, nil, nil, RepeatShowMsg, nil, false)
        elseif (ec == ERROR_CODE_NOT_DO_THINGS) then
            --长时间未进行操作
            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, GetMultiLang("ml_LoginWindow&&loginError6"), nil, nil, IdErrorTipClick, nil, false)
        end
        if (LoadUserFlag == true) then
            --之前进入过游戏 那么发送事件给UIMainFrame
            sendEvent( EVENT_GAME_LOG_OUT, nil, "UIMainFrame", true )
        else
            thisGroup:setHide(false)
        end

        LoginSuccessFlag = false
        GameInitSuccessFlag = false  --gameinit接口回调成功时 为true
        PlatformLoginDataStr = nil
        SGMYLoginData = nil
        XCLOG("anysdk test logoutevent resive 1" .. tostring(Logined))
        if (Logined) then
            XCLOG("anysdk test logoutevent resive 2" .. tostring(Logined))
            --隐藏工具条
            HidePlatformToolsBar()
            --清空登录标记
            -- LoginOutStart()
        end
        local channelID = getConfig("channel")
        if channelID == CHANNEL_ANDROID_TW_JWDZS then
            PlatformFbLogin()
        end
    
    elseif msgid == EVENT_APP_ON_VIDEO_PLAY_END then
        XCLOG("EVENT_APP_ON_VIDEO_PLAY_END  ....... //// 1")
        --播完动画
        if (SelectHeroFlag) then
            XCLOG("EVENT_APP_ON_VIDEO_PLAY_END  ....... //// 2")
            ResumeBackgroundMusic()
            PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
        end
        XCLOG("EVENT_APP_ON_VIDEO_PLAY_END  ....... //// 3")
        PlayVideoFinished = true
        ShowSelectHeroView()
        CancelVideoBtn:setHide(true)
        XCLOG("EVENT_APP_ON_VIDEO_PLAY_END  ....... //// 4")
    elseif msgid == EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST then  
        --获取大区列表
        XCLOG("OK IN onEvent .. msgid : EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST")
        local zone_str = is:readUTF8()
        local skipZoneNum   = is:readUTF8()
        -- ChrisHoo 20200909
        useFakeQuickLogin   = is:readInt()
        XCLOG("ok in EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST ...useFakeQuickLogin:" .. tostring(useFakeQuickLogin))
        HideZoneNum = tonumber(skipZoneNum)
        XCLOG("HideZoneNum..." .. HideZoneNum)
        AreaData = json4lua_decode(zone_str)
        XCLOG("zone_str  >>>>> " .. zone_str)
        local tempFlag = false
        for key in pairs(AreaData) do
            --大区列表中有数据
            tempFlag = true
            break
        end
        --大区列表中 无数据
        if (tempFlag ~= true) then
            EnterGameIcon:setHide(true)
            RetryGetZone()
            -- ShowMessage(MainWindow, "tip", nil,  "服务器获取失败，请点击重试", nil, nil, RetryGetZone, nil, false)
        end
        --初始化最后一次选中大区 无本地数据 则选择最新大区
        InitCurArea()
        --初始化view
        InitView()
        -- MainWindow:setEnable(true)
            
    elseif msgid == EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED then    
        --剧情相关
        if is:available() then
            OnEventDealWithStoryLineDidFinished(is)
        end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_SET_MI_BAO then
        --需要进入密保界面
        ShowMiBaoViewFlag = true
    elseif msgid == EVENT_GAME_ENTER_BACKGROUND then
        XCLOG("ok in loginwindow onevent EVENT_GAME_ENTER_BACKGROUND")
    elseif msgid == EVENT_GAME_ENTER_FOREGROUND then
        XCLOG("ok in loginwindow onevent EVENT_GAME_ENTER_FOREGROUND")
        XCLOG("anysdk test SetupWindow show 1")
        if IsAnysdkChannel() == true then
            XCLOG("anysdk test SetupWindow show 2")
            if CurrentChannelID ~= CHANNEL_ID_HUAWEI then
                ShowPlatformToolsBar()
            end
        elseif CurChannelID == CHANNEL_ANDROID_SOUGOU then
            XCLOG("anysdk test SetupWindow show 2")
            ShowPlatformToolsBar()
        end
    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
        --人物资源包下载完成 
        XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED")
        OnDownLoadResourceComplete()
    elseif msgid == EVENT_CHANNEL_PLATFORM_ON_SDK_SERVER_SELECT_END then
        local serverID      = is:readUTF8()
        local serverName    = is:readUTF8()
        OnSDKServerSelectionEnd(serverID, serverName)

    end
end

--越狱渠道不可进入登录界面
function CheckCurShowView()
    if ((CurChannelID == CHANNEL_APP_STORE or CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or 
        CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU or CurChannelID == CHANNEL_APP_THAI or 
        CurChannelID == CHANNEL_ANDROID_THAI or CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 or IsYNPlatformChannel() ) and Logined == true and LoginSuccessFlag == false) then
        -- 点击回到主页
        OnBackMainBtnClick()
    end
end
function onHide()
    --各参数初始化
    QuickIDFlag = false
    SelectHeroFlag = false
    IconPlayFlag = nil
    EnterGameIconHide(true)
    ShowMiBaoViewFlag = false
    ResumeBackgroundMusic()
    --隐藏goole广告
    if (IsShowGoogleAdMob == true and CurChannelID == CHANNEL_APP_STORE) then
        HideGoogleAdMobBanner()
    end
    thisGroup:ReleaseAllDynamicImage()
end
function onLoad()
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    XCLOG("onLoad..subChannelID:" .. tostring(subChannelID))
    thisGroup:addListener("DataCenter")
    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE, EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_DEFAULT_ID, EVENT_CHANGE_DEFAULT_ID) 
    thisGroup:addListenerMsgRange(EVENT_MKH_SET_PASSWORD, EVENT_MKH_SET_PASSWORD)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_IOSFB_LOGIN, EVENT_CHANNEL_PLATFORM_IOSFB_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ADTHAI_LOGIN, EVENT_CHANNEL_PLATFORM_ADTHAI_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_YNMKH_LOGIN, EVENT_CHANNEL_PLATFORM_YNMKH_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_WP8_SF_LOGIN, EVENT_CHANNEL_PLATFORM_WP8_SF_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_WP8_SF_MZZB_LOGIN, EVENT_CHANNEL_PLATFORM_WP8_SF_MZZB_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ADIPART_LOGIN, EVENT_CHANNEL_PLATFORM_ADIPART_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_SEND_USERID_IDN, EVENT_SEND_USERID_IDN)
    thisGroup:addListenerMsgRange(EVENT_SHOW_MMOGBALL_IDN, EVENT_SHOW_MMOGBALL_IDN)
    thisGroup:addListenerMsgRange(EVENT_HIDE_MMOGBALL_IDN, EVENT_HIDE_MMOGBALL_IDN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_SEND_USERID_JHHY, EVENT_SEND_USERID_JHHY)
    thisGroup:addListenerMsgRange(EVENT_RECEIVE_USERID_BY_LOGIN, EVENT_RECEIVE_USERID_BY_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN2)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN3, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN3)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN4, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN4)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN5, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN5)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN6, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN6)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN7, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN7)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHHY_LOGIN8, EVENT_CHANNEL_PLATFORM_JHHY_LOGIN8)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANU9_LOGIN, EVENT_CHANNEL_PLATFORM_ANU9_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF_LOGIN, EVENT_CHANNEL_PLATFORM_ANSF_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF_LOGIN2, EVENT_CHANNEL_PLATFORM_ANSF_LOGIN2)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSFDM_LOGIN, EVENT_CHANNEL_PLATFORM_ANSFDM_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSFRD_LOGIN, EVENT_CHANNEL_PLATFORM_ANSFRD_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF37_LOGIN, EVENT_CHANNEL_PLATFORM_ANSF37_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSFLC_LOGIN, EVENT_CHANNEL_PLATFORM_ANSFLC_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF185_LOGIN, EVENT_CHANNEL_PLATFORM_ANSF185_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_IOSSF185_LOGIN, EVENT_CHANNEL_PLATFORM_IOSSF185_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF456_LOGIN, EVENT_CHANNEL_PLATFORM_ANSF456_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSFSW_LOGIN, EVENT_CHANNEL_PLATFORM_ANSFSW_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSFLHH_LOGIN, EVENT_CHANNEL_PLATFORM_ANSFLHH_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ANSF16WIFI_LOGIN, EVENT_CHANNEL_PLATFORM_ANSF16WIFI_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ADPYW_LOGIN, EVENT_CHANNEL_PLATFORM_ADPYW_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_M50_LOGIN, EVENT_CHANNEL_PLATFORM_M50_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_APP_ON_VIDEO_PLAY_END, EVENT_APP_ON_VIDEO_PLAY_END)
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST, EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST)
    thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED, EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_SET_MI_BAO, EVENT_SET_MI_BAO)
    thisGroup:addListenerMsgRange(EVENT_GAME_ENTER_BACKGROUND, EVENT_GAME_ENTER_BACKGROUND)
    thisGroup:addListenerMsgRange(EVENT_GAME_ENTER_FOREGROUND, EVENT_GAME_ENTER_FOREGROUND)
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWNLOAD_FINISHED, EVENT_RESOURCE_DOWNLOAD_FINISHED)
    thisGroup:addListenerMsgRange(EVENT_SEND_BIND_ACCOUNT_MESSAGE, EVENT_SEND_BIND_ACCOUNT_MESSAGE)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_MYANMAR_LOGIN, EVENT_CHANNEL_PLATFORM_MYANMAR_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_REDAO2_LOGIN, EVENT_CHANNEL_PLATFORM_REDAO2_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JIANWAN_LOGIN, EVENT_CHANNEL_PLATFORM_JIANWAN_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_SFRZ_LOGIN, EVENT_CHANNEL_PLATFORM_SFRZ_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_MR_LOGIN, EVENT_CHANNEL_PLATFORM_MR_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHQY_TXY, EVENT_CHANNEL_PLATFORM_JHQY_TXY)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHQY_HIGAME, EVENT_CHANNEL_PLATFORM_JHQY_HIGAME)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JHQYBT, EVENT_CHANNEL_PLATFORM_JHQYBT)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_JWDZS, EVENT_CHANNEL_PLATFORM_JWDZS)
    
	GeneralInitialization()
	CancelVideoBtn:setHide(true)
    thisGroup:setHide(false)
    CurrentChannelID = getChannel()
    SetupBackgroundImage(CurrentChannelID)
    InitStartButtonSize()


    SendCheckUpdateDummyRequest()

end

local SendCheckUpdateDummyRequestLock = false
function SendCheckUpdateDummyRequest()
    XCLOG("OK IN LoginWindow SendCheckUpdateDummyRequest ... ")
    if SendCheckUpdateDummyRequestLock == true then
		return
	end
	SendCheckUpdateDummyRequestLock = true
    local currentClientVersion	= getAppVersion()
    local currentResVer         = DataCenterGetResourceVersion()
    local AndroidPackageName    = getAndroidPackageName()
	XCLOG("OK IN LoginWindow SendCheckUpdateDummyRequest AndroidPackageName:[" .. tostring(AndroidPackageName) .. "]")
    sendBackEndLoginRequest(thisGroup, "get_zones2.php", "\"packageName\":\"" .. AndroidPackageName .. "\"," .. "\"currentResVer\":" .. currentResVer .. "," .. "\"clientVersion\":\"" .. currentClientVersion .. "\"", "OnSendCheckUpdateDummyRequest", 1)
end


function OnSendCheckUpdateDummyRequest(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "str : " .. tostring(str) )
    XCLOG( "OnSendCheckUpdateDummyRequest ec : " .. ec)
    SendCheckUpdateDummyRequestLock = false

    if (ec == 0) then
        local dataTable = json4lua_decode(str)
        if dataTable.st ~= nil and dataTable.st == 3 then
            XCLOG("OK IN OnSendCheckUpdateDummyRequest   st == 3...")
            ShowMessage(MainFrame, "nc", nil, tostring(dataTable.msg), nil, nil, SendCheckUpdateDummyRequest, nil, false )
        end
    else
        XCLOG("OK IN OnSendCheckUpdateDummyRequest   网络链接失败,请检查网络链接")
		local messageInfo = "网络连接失败，请检查网络连接后重试。"		
        ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateDummyRequest, nil, false )
    end
end
            
            

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    if (GetMKHClientID ~= nil) and (YNMKH_Client_Secret_ID ~= nil) then 
        YNMKH_Client_ID = GetMKHClientID()
        YNMKH_Client_Secret_ID = GetMKHClientSecret()
    else 
        -- believe that all new MKH3 and MKH1 has GetMKHClientID() and GetMKHClientSecret() implemented
        YNMKH_Client_ID = "255023264737475"
        YNMKH_Client_Secret_ID = "470172e5-0c45-401a-8c45-e0d343847647"
    end

    XCLOG("ok in loginWindow GeneralInitialization ... YNMKH_Client_ID:[" .. tostring(YNMKH_Client_ID) .. "]")
    XCLOG("ok in loginWindow GeneralInitialization ... YNMKH_Client_Secret_ID:[" .. tostring(YNMKH_Client_Secret_ID) .. "]")

    IDEditor = MainWindow_IdManagerView_RegisterView_AccountEditor
    PassWordEditor = MainWindow_IdManagerView_RegisterView_Password1Editor
    CheckPassWordEditor = MainWindow_IdManagerView_RegisterView_Password2Editor

    MKHIDEditor = MainWindow_IdManagerView_MKHRegisterView_AccountEditor
    MKHPassWordEditor = MainWindow_IdManagerView_MKHRegisterView_Password1Editor
    MKHCheckPassWordEditor = MainWindow_IdManagerView_MKHRegisterView_Password2Editor
    MKHPhoneEditor = MainWindow_IdManagerView_MKHRegisterView_PhoneEditor
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        MKHPhoneEditor:setHide(true)
        MainWindow_IdManagerView_MKHRegisterView_PhoneBg:setHide(true)
    end

    if subChannelID == "appstoremkh3" or subChannelID == "mkh3mdh" or 
        subChannelID == "mkh3apple" or subChannelID == "mkh3android" or 
        subChannelID == "mkh4apple" or subChannelID == "mkh4android" or
        subChannelID == "mkh4enapple" or subChannelID == "mkh4enandroid"
        then
        MainWindow_IdManagerView_MKHIdLoginView_FBLoginBtn:setHide(true)
    end

    -- chrishoo 20200417 mkh1 disable facebook login
    local curChannelID = getConfig("channel")
    if curChannelID == "androidgoogleyn3new" or curChannelID == "appstoreyn3new" then
        MainWindow_IdManagerView_MKHIdLoginView_FBLoginBtn:setHide(true)
    end

    -- if (subChannelID == "mkh2mmc") or (subChannelID == "mkh2apple") or (subChannelID == "mkh2android") then
	-- 	thisGroup:RetainImage( "png/ui/windows/LoginWindow/enter_game_bg_MMC.png")
    --     MainWindow_EnterGameView_Bg:setImage("png/ui/windows/LoginWindow/enter_game_bg_MMC.png")
	-- end

    LoginIDEditor = MainWindow_IdManagerView_IdLoginView_AccountEditor
    LoginPassWordEditor = MainWindow_IdManagerView_IdLoginView_PasswordEditor

    MKHLoginIDEditor = MainWindow_IdManagerView_MKHIdLoginView_AccountEditor
    MKHLoginPassWordEditor = MainWindow_IdManagerView_MKHIdLoginView_PasswordEditor

    AreaScrollView = MainWindow_IdManagerView_SelectZoneView_AreaScrollView
    RoleCenterView = MainWindow2_CenterView
    HeroName = MainWindow2_HeroName
    Description = MainWindow2_Description
    HeroTypeIcon = MainWindow2_HeroTypeIcon
    HeroNameIcon = MainWindow2_HeroNameIcon
    HeroDesIcon = MainWindow2_HeroDesIcon
    BigHeroContainer = MainWindow2_BigHeroView_BigHeroContainer
    CenterMoveBtn = MainWindow2_CenterMoveBtn
    EffectView = MainWindow2_EffectView
    RoleViews = {}
    RoleViews[1] = MainWindow2_CenterView_RoleView1
    RoleViews[2] = MainWindow2_CenterView_RoleView2
    RoleViews[3] = MainWindow2_CenterView_RoleView3
    RoleImgs = {}
    RoleImgs[1] = MainWindow2_CenterView_RoleView1_Img
    RoleImgs[2] = MainWindow2_CenterView_RoleView2_Img
    RoleImgs[3] = MainWindow2_CenterView_RoleView3_Img
    RoleEffectView = {}
    RoleEffectView[1] = MainWindow2_CenterView_RoleView1_EffectView
    RoleEffectView[2] = MainWindow2_CenterView_RoleView2_EffectView
    RoleEffectView[3] = MainWindow2_CenterView_RoleView3_EffectView
    MainWindow2_OkBtnLabel:setEnable(false)
    ScrollUpButton = MainWindow2_ScrollUpButton
    ScrollDownButton = MainWindow2_ScrollDownButton
    ScrollUpBtnTable = {MainWindow2_ScrollUpButton_UpButton1,MainWindow2_ScrollUpButton_UpButton2,MainWindow2_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {MainWindow2_ScrollDownButton_DownButton1,MainWindow2_ScrollDownButton_DownButton2,MainWindow2_ScrollDownButton_DownButton3}
    MainWindow2_BigHeroView:setAlpha(100)
    EnterGameView = MainWindow_EnterGameView
    IdManagerView = MainWindow_IdManagerView
    IdLoginView = MainWindow_IdManagerView_IdLoginView
    MKHIdLoginView = MainWindow_IdManagerView_MKHIdLoginView
    RegisterView = MainWindow_IdManagerView_RegisterView
    MKHRegisterView = MainWindow_IdManagerView_MKHRegisterView
    SelectZoneView = MainWindow_IdManagerView_SelectZoneView
    GetPasswordView = MainWindow_IdManagerView_GetPasswordView
    MKHGetPasswordView = MainWindow_IdManagerView_MKHGetPasswordView
    SetNewPasswordView = MainWindow_IdManagerView_SetNewPasswordView
    MKHSetNewPasswordView = MainWindow_IdManagerView_MKHSetNewPasswordView
    AllIdView = MainWindow_IdManagerView_IdLoginView_AllIdView
    IdListView = MainWindow_IdManagerView_IdLoginView_AllIdView_IdListView
    BingdingIdView = MainWindow_IdManagerView_BingdingIdView
    BingdingPhoneView = MainWindow_IdManagerView_BingdingPhoneView
    EnterGameEffectView = MainWindow_EnterGameView_EnterGameEffectView
    EnterGamePIFENGEffectView = MainWindow_EnterGameView_EnterGamePIFENGEffectView
    EnterGameViewRightLogo = MainWindow_EnterGameView_RightLogo
    GetPwByQuestAccountView = MainWindow_IdManagerView_GetPwByQuestAccountView
    SetPwQuestView = MainWindow_IdManagerView_SetPwQuestView
    AllQuestView1 = MainWindow_IdManagerView_SetPwQuestView_AllQuestView1
    AllQuestView2 = MainWindow_IdManagerView_SetPwQuestView_AllQuestView2
    GetPwByQuestAnswerView = MainWindow_IdManagerView_GetPwByQuestAnswerView
    AllQuestListView1 = MainWindow_IdManagerView_SetPwQuestView_AllQuestView1_AllQuestListView1
    AllQuestListView2 = MainWindow_IdManagerView_SetPwQuestView_AllQuestView2_AllQuestListView2
    GetPasswordBtn = MainWindow_IdManagerView_IdLoginView_GetPasswordBtn
    GetPasswordLabel = MainWindow_IdManagerView_IdLoginView_GetPasswordLabel
    PrivacyPolicyView = MainWindow_IdManagerView_IdLoginView_PrivacyPolicyView
    GetPasswordBtnOldX = GetPasswordBtn:getX()
    GetPasswordLabelOldX = GetPasswordLabel:getX()
    EnterGameIdLabel = MainWindow_EnterGameView_EnterGameIdLabel
    EnterGameZoneLabel = MainWindow_EnterGameView_EnterGameZoneLabel
    EnterGameIdBg = MainWindow_EnterGameView_EnterGameIdBg
    EnterGameZoneBg = MainWindow_EnterGameView_EnterGameZoneBg
    EnterGameZoneBtn = MainWindow_EnterGameView_ZoneBtn
    EnterGameIdBtn = MainWindow_EnterGameView_IdBtn
    EnterGameZoneBgY = EnterGameZoneBg:getY()
    EnterGameZoneLabelY = EnterGameZoneLabel:getY()
    ResetIDEditor = MainWindow_IdManagerView_BingdingIdView_AccountEditor
    ResetPassWordEditor = MainWindow_IdManagerView_BingdingIdView_Password1Editor
    ResetCheckPassWordEditor = MainWindow_IdManagerView_BingdingIdView_Password2Editor
    PhoneEditor = MainWindow_IdManagerView_BingdingPhoneView_PhoneEditor
    VerifyEditor = MainWindow_IdManagerView_BingdingPhoneView_VerifyEditor
    GetPwEditor2 = MainWindow_IdManagerView_GetPasswordView_PhoneEditor
    GetPwEditor3 = MainWindow_IdManagerView_GetPasswordView_VerifyEditor

    MKHGetPwEditor2 = MainWindow_IdManagerView_MKHGetPasswordView_AccountEditor
    MKHGetPwEditor3 = MainWindow_IdManagerView_MKHGetPasswordView_PhoneEditor

    GetPwEditor4 = MainWindow_IdManagerView_SetNewPasswordView_Password1Editor
    GetPwEditor5 = MainWindow_IdManagerView_SetNewPasswordView_Password2Editor

    MKHGetPwEditor4 = MainWindow_IdManagerView_MKHSetNewPasswordView_Password1Editor
    MKHGetPwEditor5 = MainWindow_IdManagerView_MKHSetNewPasswordView_Password2Editor
    MKHGetPwEditor6 = MainWindow_IdManagerView_MKHSetNewPasswordView_Password0Editor

    GetPwByQuestAccountEditor = MainWindow_IdManagerView_GetPwByQuestAccountView_AccountEditor
    GetPwAnswerEditor1 = MainWindow_IdManagerView_GetPwByQuestAnswerView_AnswerEditor1
    GetPwAnswerEditor2 = MainWindow_IdManagerView_GetPwByQuestAnswerView_AnswerEditor2
    SetPwAnswerEditor1 = MainWindow_IdManagerView_SetPwQuestView_AnswerEditor1
    SetPwAnswerEditor2 = MainWindow_IdManagerView_SetPwQuestView_AnswerEditor2
    QuickRegisterBtn = MainWindow_IdManagerView_IdLoginView_QuickRegisterBtn
    QuickRegisterBtnLabel = MainWindow_IdManagerView_IdLoginView_QuickRegisterBtnLabel
    RegisterBtn = MainWindow_IdManagerView_IdLoginView_RegisterBtn
    RegisterBtnLabel = MainWindow_IdManagerView_IdLoginView_RegisterBtnLabel
    EnterGameIcon = MainWindow_EnterGameView_EnterGameIcon
    SetPwQuestLabel1 = MainWindow_IdManagerView_SetPwQuestView_QuestLabel1
    SetPwQuestLabel2 = MainWindow_IdManagerView_SetPwQuestView_QuestLabel2
    PiFengImg = MainWindow_EnterGameView_PiFeng
    BingdingIdBtn = MainWindow_IdManagerView_IdLoginView_BingdingIdBtn
    BingdingIdBtnLabel = MainWindow_IdManagerView_IdLoginView_BingdingIdBtnLabel
    BingdingIdBtnLabel:setEnable(false)
    QuickStartBtn = MainWindow_EnterGameView_QuickStartBtn
    FaceBookLoginView = MainWindow_EnterGameView_FaceBookLoginView
    Version = MainWindow_EnterGameView_Version
    BuildLabel = MainWindow_EnterGameView_Build
    HealthMessage1 = MainWindow_EnterGameView_HealthMessage1
    HealthMessage2 = MainWindow_EnterGameView_HealthMessage2
    HideIdManagerAllView()
    LoginViewBackBtn = MainWindow_IdManagerView_BackMainBtn
    LoginViewBackBtnLabel = MainWindow_IdManagerView_BackMainBtnLabel
    QuestLabel1 = MainWindow_IdManagerView_GetPwByQuestAnswerView_QuestLabel1
    QuestLabel2 = MainWindow_IdManagerView_GetPwByQuestAnswerView_QuestLabel2
    MainWindow_IdManagerView_IdLoginView_LoginBtnLabel:setEnable(false)
    MainWindow_IdManagerView_IdLoginView_GetPasswordLabel:setEnable(false)
    MainWindow_IdManagerView_IdLoginView_RegisterBtnLabel:setEnable(false)
    MainWindow_IdManagerView_IdLoginView_QuickRegisterBtnLabel:setEnable(false)
    MainWindow_IdManagerView_RegisterView_RegisterBtnLabel:setEnable(false)
    MainWindow_IdManagerView_MKHRegisterView_RegisterBtnLabel:setEnable(false)
    MainWindow_IdManagerView_BingdingIdView_RegisterBtnLabel:setEnable(false)
    MainWindow_IdManagerView_GetPasswordView_VerifyBtnLabel:setEnable(false)
    MainWindow_IdManagerView_GetPasswordView_GetNewPwBtnLabel:setEnable(false)
    MainWindow_IdManagerView_BingdingPhoneView_BingdingPhoneBtnLabel:setEnable(false)
    MainWindow_IdManagerView_SetNewPasswordView_OkBtnLabel:setEnable(false)
    MainWindow_IdManagerView_SetNewPasswordView_BackBtnLabel:setEnable(false)
    MainWindow_IdManagerView_BingdingPhoneView_VerifyBtnLabel:setEnable(false)
    MainWindow_IdManagerView_GetPwByQuestAccountView_GetPwByQuestBtnLabel:setEnable(false)
    MainWindow_IdManagerView_SetPwQuestView_SetPwByQuestBtnLabel:setEnable(false)
    MainWindow_IdManagerView_GetPwByQuestAnswerView_GetPwByQuestBtnLabel:setEnable(false)
    LoginViewBackBtnLabel:setEnable(false)

    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        MainWindow_IdManagerView_MKHIdLoginView_GetPasswordBtn:setHide(true)
        MainWindow_IdManagerView_MKHIdLoginView_GetPasswordLabel:setHide(true)
    end

    --初始化xml中文
    InitXmlAllText()
    --当前版本号
    local curResVer = DataCenterGetResourceVersion()
    local currBuild = GetAppBuildNumber()
    --判断显示版本号
    local channelID = getConfig("channel")
    Version:setText("Ver "..getAppVersion() .. "." .. curResVer)

    BuildLabel:setText("Build "..currBuild)
    CurChannelID = getConfig("channel")
    XCLOG("CurChannelID lalala: " .. CurChannelID)
    --非越狱渠道 显示账号管理按钮 （可进入自有登录系统）
    if (CurChannelID ~= CHANNEL_APP_STORE and CurChannelID ~= CHANNEL_APP_THAI and 
        CurChannelID ~= CHANNEL_ANDROID_THAI and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW2 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW3 and 
        CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW4 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW5 and CurChannelID ~= CHANNEL_IOS_CN_DWX and CurChannelID ~= CHANNEL_IOS_CN_DWX2 and CurChannelID ~= CHANNEL_IOS_CN_DTJH and 
        IsYNPlatformChannel() == false and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ1 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ2 and CurChannelID ~= CHANNEL_APPSTORE_CN_WXMZ and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ3 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ4 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ5 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ6 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ9 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF9 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF14 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ10 )  then

        MainWindow_EnterGameView_IdBtn:setEnable(false)
        MainWindow_EnterGameView_IdManagerBtn:setHide(true)
        local tmpBtn = MainWindow_EnterGameView_SelectZoneBtn
        tmpBtn:setPosition(tmpBtn:getX(), tmpBtn:getY() + 100)
    end
    -- MainWindow_LoginBg:setHide(true)
    MainWindow_LoginBg2:setHide(false)
    if CurChannelID ~= CHANNEL_WIN_PHONE_8_BRAZIL and CurChannelID ~= CHANNEL_WIN_PHONE_8_US and CurChannelID ~= CHANNEL_WIN_PHONE_8_EU 
        and CurChannelID ~= CHANNEL_WIN_PHONE_8_AU and CurChannelID ~= CHANNEL_APP_YN2 and CurChannelID ~= CHANNEL_ANDROID_YN2 
        and CurChannelID ~= CHANNEL_WIN_PHONE_8_YN2 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW2 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ2 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_WXMZ and CurChannelID ~= CHANNEL_APPSTORE_CN_WLQXZ and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ3 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ4 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ5 and CurChannelID ~= CHANNEL_APPSTORE_CN_SFRZ_WLQZ 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ6 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF1 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF2 and CurChannelID ~= CHANNEL_APPSTORE_CN_MR1 and CurChannelID ~= CHANNEL_APPSTORE_CN_MR2 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF3 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF4 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF5 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF6 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ9 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF9 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF10 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF11 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF12 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF13 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF14 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF15 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ10 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF16 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF17 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF18 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF19 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF20 
        and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF21 and CurChannelID ~= CHANNEL_APP_YN3 and CurChannelID ~= CHANNEL_GOOGLE_ANDROID_YN3 then
        --添加登录界面 树叶 大雁等特效

        if (subChannelID ~= "qinianmjh") and 
            (subChannelID ~= SUBCHANNEL_APP_MKH4) and (subChannelID ~= SUBCHANNEL_ANDROID_MKH4) and
            (subChannelID ~= SUBCHANNEL_APP_MKH4EN) and (subChannelID ~= SUBCHANNEL_ANDROID_MKH4EN)
            then            
            AddBgEffect()
        end
    end
    if CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ2 or CurChannelID == CHANNEL_APPSTORE_CN_WXMZ or CurChannelID == CHANNEL_APPSTORE_CN_WLQXZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ3 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ5 or CurChannelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ6 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF2 or CurChannelID == CHANNEL_APPSTORE_CN_MR1 
    or CurChannelID == CHANNEL_APPSTORE_CN_MR2 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF3 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF5 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF6 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF10 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF11 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF12 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF13 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF14 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF15 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ10 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF16 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF17 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF18 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF19 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF20 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF21 or (subChannelID == "qinianmjh") then
        HidePiFeng()
    end
    -- if IsYN3PlatformChannel() == true then
    --     AllSelectCardId = {635, 125}
    --     RealId = {631, 121}
    -- end

    if IsYNMVHPlatformChannel() == true then -- mkh1, mvh2019
        AllSelectCardId = {635, 125}
        RealId = {631, 121}
        HidePiFeng()
    end    

    if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then --mkh2
        AllSelectCardId = {151, 871, 846}
        RealId = {151, 871, 846}
        -- AllSelectCardId = {125, 135, 130}
        -- RealId = {121, 131, 126}
    end

    AllSelectCardId = {151, 871, 846}
    RealId = {151, 871, 846}

    if subChannelID == SUBCHANNEL_APP_MKH4 or subChannelID == SUBCHANNEL_ANDROID_MKH4 or
        subChannelID == SUBCHANNEL_APP_MKH4EN or subChannelID == SUBCHANNEL_ANDROID_MKH4EN then  -- mkh4 change initial characters
        XCLOG("ok change init chars ...101, 851, 926")
        AllSelectCardId = {101, 851, 926}
        RealId = {101, 851, 926}
    end

    if IsInChinaJHHYPlatForm() then
        XCLOG("ok IsInChinaJHHYPlatForm.......init....")
        InitJHHYPlatformSDK()
    end

    if subChannelID == SUBCHANNEL_APP_MKH4EN or subChannelID == SUBCHANNEL_ANDROID_MKH4EN then 
        MainWindow_IdManagerView_MKHRegisterView_AccountInfo:setText("Maximum 24 characters.")
        MainWindow_IdManagerView_MKHRegisterView_Password1Info:setText("Please enter a password.")
        MainWindow_IdManagerView_MKHRegisterView_Password2Info:setText("Confirm password.")
        MainWindow_IdManagerView_MKHRegisterView_PhoneInfo:setText("Numbers only, max 11 digits.")
        MainWindow_IdManagerView_MKHRegisterView_PhoneLabel:setText("Security Code")
        MainWindow_IdManagerView_MKHGetPasswordView_PhoneLabel:setText("Security Code")
    end

    --隐私条款
    InitPrivacyPolicy()
    InitCheckResourcePanelView()        --初始化资源包下载提示面板
    TimerInitialization()
end
function InitXmlAllText(  )
    MainWindow_IdManagerView_IdLoginView_Title1:setText(GetMultiLang("ml_LoginWindow&&login1"))
    MainWindow_IdManagerView_IdLoginView_LoginBtnLabel:setText(GetMultiLang("ml_LoginWindow&&login2"))
    MainWindow_IdManagerView_IdLoginView_GetPasswordLabel:setText(GetMultiLang("ml_LoginWindow&&forgetPw") .. "？")
    MainWindow_IdManagerView_IdLoginView_RegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&register"))
    MainWindow_IdManagerView_IdLoginView_QuickRegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&quickRegister"))
    MainWindow_IdManagerView_IdLoginView_BingdingIdBtnLabel:setText(GetMultiLang("ml_LoginWindow&&bingDingAccount"))

    MainWindow_IdManagerView_MKHIdLoginView_Title1:setText(GetMultiLang("ml_LoginWindow&&login1"))
    MainWindow_IdManagerView_MKHIdLoginView_LoginBtnLabel:setText(GetMultiLang("ml_LoginWindow&&login2"))
    MainWindow_IdManagerView_MKHIdLoginView_GetPasswordLabel:setText(GetMultiLang("ml_LoginWindow&&forgetPw"))
    MainWindow_IdManagerView_MKHIdLoginView_RegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&register"))
    MainWindow_IdManagerView_MKHIdLoginView_AccountLabel:setText(GetMultiLang("ml_LoginWindow&&account"))
    MainWindow_IdManagerView_MKHIdLoginView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&password"))

    MainWindow_IdManagerView_RegisterView_Title1:setText(GetMultiLang("ml_LoginWindow&&registerAccount"))
    MainWindow_IdManagerView_RegisterView_AccountLabel:setText(GetMultiLang("ml_LoginWindow&&account"))
    MainWindow_IdManagerView_RegisterView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&password"))
    MainWindow_IdManagerView_RegisterView_Password2Label:setText(GetMultiLang("ml_LoginWindow&&checkPw"))
    MainWindow_IdManagerView_RegisterView_RegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&register2"))

    MainWindow_IdManagerView_MKHRegisterView_Title1:setText(GetMultiLang("ml_LoginWindow&&registerAccount"))
    MainWindow_IdManagerView_MKHRegisterView_AccountLabel:setText(GetMultiLang("ml_LoginWindow&&account"))
    MainWindow_IdManagerView_MKHRegisterView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&password"))
    MainWindow_IdManagerView_MKHRegisterView_Password2Label:setText(GetMultiLang("ml_LoginWindow&&checkPw"))
    MainWindow_IdManagerView_MKHRegisterView_PhoneLabel:setText("Mã thay mật khẩu")
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        MainWindow_IdManagerView_MKHRegisterView_PhoneLabel:setHide(true)
    end
    MainWindow_IdManagerView_MKHRegisterView_RegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&register2"))

    MainWindow_IdManagerView_GetPasswordView_Title1:setText(GetMultiLang("ml_LoginWindow&&forgetPw"))
    MainWindow_IdManagerView_MKHGetPasswordView_Title1:setText(GetMultiLang("ml_LoginWindow&&forgetPw"))

    MainWindow_IdManagerView_MKHGetPasswordView_AccountLabel:setText(GetMultiLang("ml_LoginWindow&&account"))
    MainWindow_IdManagerView_MKHGetPasswordView_PhoneLabel:setText("Mã thay mật khẩu")
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        MainWindow_IdManagerView_MKHGetPasswordView_PhoneLabel:setHide(true)
    end
    MainWindow_IdManagerView_MKHGetPasswordView_OKBtnLabel:setText(GetMultiLang("ml_LoginWindow&&Ok"))

    MainWindow_IdManagerView_GetPasswordView_Title2:setText(GetMultiLang("ml_LoginWindow&&tip1"))
    MainWindow_IdManagerView_GetPasswordView_VerifyBtnLabel:setText(GetMultiLang("ml_IdManagerWindow&&getVerify"))
    MainWindow_IdManagerView_GetPasswordView_GetNewPwBtnLabel:setText(GetMultiLang("ml_LoginWindow&&getPwNow"))
    MainWindow_IdManagerView_GetPasswordView_Title3:setText(GetMultiLang("ml_LoginWindow&&tip2"))
    MainWindow_IdManagerView_GetPasswordView_Title4:setText(GetMultiLang("ml_LoginWindow&&getWay1"))
    MainWindow_IdManagerView_GetPasswordView_Title5:setText(GetMultiLang("ml_LoginWindow&&getWay2"))
    MainWindow_IdManagerView_BingdingPhoneView_Title1:setText(GetMultiLang("ml_LoginWindow&&bingDingPhone"))
    MainWindow_IdManagerView_BingdingPhoneView_Title2:setText(GetMultiLang("ml_LoginWindow&&bingDingPhoneTip"))
    MainWindow_IdManagerView_BingdingPhoneView_VerifyBtnLabel:setText(GetMultiLang("ml_IdManagerWindow&&getVerify"))
    MainWindow_IdManagerView_BingdingPhoneView_BingdingPhoneBtnLabel:setText(GetMultiLang("ml_LoginWindow&&bingDingAccountNow"))
    MainWindow_IdManagerView_SetNewPasswordView_Title1:setText(GetMultiLang("ml_LoginWindow&&setPw"))
    MainWindow_IdManagerView_SetNewPasswordView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&newPassword"))
    MainWindow_IdManagerView_SetNewPasswordView_Password2Label:setText(GetMultiLang("ml_LoginWindow&&checkNewPw"))
    MainWindow_IdManagerView_SetNewPasswordView_OkBtnLabel:setText(GetMultiLang("ml_LoginWindow&&Ok"))
    MainWindow_IdManagerView_SetNewPasswordView_BackBtnLabel:setText(GetMultiLang("ml_LoginWindow&&back"))
    MainWindow_IdManagerView_MKHSetNewPasswordView_Title1:setText(GetMultiLang("ml_LoginWindow&&setPw"))
    MainWindow_IdManagerView_MKHSetNewPasswordView_Password0Label:setText(GetMultiLang("ml_IdManagerWindow&&oldPassword"))
    MainWindow_IdManagerView_MKHSetNewPasswordView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&newPassword"))
    MainWindow_IdManagerView_MKHSetNewPasswordView_Password2Label:setText(GetMultiLang("ml_LoginWindow&&checkNewPw"))
    MainWindow_IdManagerView_MKHSetNewPasswordView_OkBtnLabel:setText(GetMultiLang("ml_LoginWindow&&Ok"))
    MainWindow_IdManagerView_BingdingIdView_Title1:setText(GetMultiLang("ml_LoginWindow&&idBingDing"))
    MainWindow_IdManagerView_BingdingIdView_AccountLabel:setText(GetMultiLang("ml_IdManagerWindow&&account"))
    MainWindow_IdManagerView_BingdingIdView_Password1Label:setText(GetMultiLang("ml_IdManagerWindow&&password"))
    MainWindow_IdManagerView_BingdingIdView_Password2Label:setText(GetMultiLang("ml_LoginWindow&&checkPw"))
    MainWindow_IdManagerView_BingdingIdView_RegisterBtnLabel:setText(GetMultiLang("ml_LoginWindow&&bingDing"))
    MainWindow_IdManagerView_GetPwByQuestAccountView_Title1:setText(GetMultiLang("ml_LoginWindow&&getpw2"))
    MainWindow_IdManagerView_GetPwByQuestAccountView_AccountLabel:setText(GetMultiLang("ml_IdManagerWindow&&account"))
    MainWindow_IdManagerView_GetPwByQuestAccountView_GetPwByQuestBtnLabel:setText(GetMultiLang("ml_LoginWindow&&getPw"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_Title1:setText(GetMultiLang("ml_LoginWindow&&getpw2"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_QuestTitle1:setText(GetMultiLang("ml_LoginWindow&&question1"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_AnswerTitle1:setText(GetMultiLang("ml_LoginWindow&&answer"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_QuestTitle2:setText(GetMultiLang("ml_LoginWindow&&question2"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_AnswerTitle2:setText(GetMultiLang("ml_LoginWindow&&answer"))
    MainWindow_IdManagerView_GetPwByQuestAnswerView_GetPwByQuestBtnLabel:setText(GetMultiLang("ml_LoginWindow&&Ok"))
    MainWindow_IdManagerView_SetPwQuestView_Title1:setText(GetMultiLang("ml_LoginWindow&&setPw"))
    MainWindow_IdManagerView_SetPwQuestView_QuestTitle1:setText(GetMultiLang("ml_LoginWindow&&question1"))
    MainWindow_IdManagerView_SetPwQuestView_AnswerLabel1:setText(GetMultiLang("ml_LoginWindow&&answer"))
    MainWindow_IdManagerView_SetPwQuestView_QuestTitle2:setText(GetMultiLang("ml_LoginWindow&&question2"))
    MainWindow_IdManagerView_SetPwQuestView_AnswerLabel2:setText(GetMultiLang("ml_LoginWindow&&answer"))
    MainWindow_IdManagerView_SetPwQuestView_SetPwByQuestBtnLabel:setText(GetMultiLang("ml_LoginWindow&&Ok"))
    MainWindow_IdManagerView_BackMainBtnLabel:setText(GetMultiLang("ml_LoginWindow&&backMain"))
    MainWindow_EnterGameView_EnterGameIdLabel:setText(GetMultiLang("ml_IdManagerWindow&&account"))
    MainWindow_EnterGameView_EnterGameZoneLabel:setText(GetMultiLang("ml_LoginWindow&&zone"))
    MainWindow2_Title:setText(GetMultiLang("ml_LoginWindow&&selectHeroTip1"))
    MainWindow2_Description:setText(GetMultiLang("ml_LoginWindow&&selectHeroTip1"))
    MainWindow2_OkBtnLabel:setText(GetMultiLang("ml_GeneralLang&&ok"))
end

--判断是否显示隐私条款
function InitPrivacyPolicy(  )
    if CurChannelID == CHANNEL_APP_STORE then
        GetPasswordBtn:setX(GetPasswordBtnOldX - 100)
        GetPasswordLabel:setX(GetPasswordLabelOldX - 100)
        AddRichTextView(PrivacyPolicyView, "tip", 0, 0, PrivacyPolicyView:getWidth(), PrivacyPolicyView:getHeight(),
         true, "", 26, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_LoginWindow&&privacyPolicy"), "OpenPrivacyPolicy")
    end
end
--点击隐私条款跳转页面
function OpenPrivacyPolicy(  )
    openUrl("http://dwxwy.game.weibo.com/?_a=privateItem&_c=ttmx")
end
--获取武侠profile_info
function GetProfileData(resID)
    local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(resID))
    if profileJson ~= nil then
        return json4lua_decode(profileJson)
    end
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

--选人箭头按钮
function InitButtonTimer()
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end
--选人箭头按钮
function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            ScrollUpBtnTable[i]:setHide(false)
            ScrollDownBtnTable[i]:setHide(false)
        else
            ScrollUpBtnTable[i]:setHide(true)
            ScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end
function ValidateClientVersion( CurrentClientVersion , ValidClientVersion )
    local CurrentClientVersionNum1 = 1
    local CurrentClientVersionNum2 = 0
    local CurrentClientVersionNum3 = 0
    local ValidClientVersionNum1 = 1
    local ValidClientVersionNum2 = 0
    local ValidClientVersionNum3 = 0
    XCLOG("OK IN ValidateClientVersion .. CurrentClientVersion:" .. CurrentClientVersion .. " ValidClientVersion:" .. ValidClientVersion)
    local ct = Split(CurrentClientVersion, "%.")
    if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) then
        CurrentClientVersionNum1 = tonumber(ct[1])
        if CurrentClientVersionNum1 == nil then
            CurrentClientVersionNum1 = 1
        end
    end
    if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) and (ct[2] ~= nil and tonumber(ct[2]) ~= nil) then
        CurrentClientVersionNum2 = tonumber(ct[2])
        if CurrentClientVersionNum2 == nil then
            CurrentClientVersionNum2 = 0
        end
    end
    if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) and (ct[2] ~= nil and tonumber(ct[2]) ~= nil) and (ct[3] ~= nil and tonumber(ct[3]) ~= nil) then
        CurrentClientVersionNum3 = tonumber(ct[3])
        if CurrentClientVersionNum3 == nil then
            CurrentClientVersionNum3 = 0
        end
    end
    local vt = Split(ValidClientVersion, "%.")
    if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) then
        ValidClientVersionNum1 = tonumber(vt[1])
        if ValidClientVersionNum1 == nil then
            ValidClientVersionNum1 = 1
        end
    end
    if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) and (vt[2] ~= nil and tonumber(vt[2]) ~= nil) then
        ValidClientVersionNum2 = tonumber(vt[2])
        if ValidClientVersionNum2 == nil then
            ValidClientVersionNum2 = 0
        end
    end
    if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) and (vt[2] ~= nil and tonumber(vt[2]) ~= nil) and (vt[3] ~= nil and tonumber(vt[3]) ~= nil) then
        ValidClientVersionNum3 = tonumber(vt[3])
        if ValidClientVersionNum3 == nil then
            ValidClientVersionNum3 = 0
        end
    end
    XCLOG("OK IN ValidateClientVersion .. CurrentClientVersion:" .. CurrentClientVersionNum1 .. " " .. CurrentClientVersionNum2 .. " " .. CurrentClientVersionNum3)
    XCLOG("OK IN ValidateClientVersion .. ValidClientVersion:" .. ValidClientVersionNum1 .. " " .. ValidClientVersionNum2 .. " " .. ValidClientVersionNum3)
    if CurrentClientVersionNum1 > ValidClientVersionNum1 then
        XCLOG("OK IN ValidateClientVersion First Valid Successful!  PASS VALIDATION.")
        return true
    elseif CurrentClientVersionNum1 == ValidClientVersionNum1 then
        XCLOG("OK IN ValidateClientVersion First Same Version Check Second ...")
        if CurrentClientVersionNum2 > ValidClientVersionNum2 then
            XCLOG("OK IN ValidateClientVersion Second Valid Successful!  PASS VALIDATION.")
            return true
        elseif CurrentClientVersionNum2 == ValidClientVersionNum2 then
            XCLOG("OK IN ValidateClientVersion Second Same Version Check Third ...")
            if CurrentClientVersionNum3 > ValidClientVersionNum3 then
                XCLOG("OK IN ValidateClientVersion Third Valid Successful!  PASS VALIDATION.")
                return true
            elseif CurrentClientVersionNum3 == ValidClientVersionNum3 then
                XCLOG("OK IN ValidateClientVersion Third Same Version.  PASS VALIDATION.")
                return true
            else
                XCLOG("OK IN ValidateClientVersion Third Valid Failed! VALIDATION Failed.")
                return false
            end
        else
            XCLOG("OK IN ValidateClientVersion Second Valid Failed! VALIDATION Failed.")
            return false
        end
    else
        XCLOG("OK IN ValidateClientVersion First Valid Failed! VALIDATION Failed.")
        return false
    end
end

function OnSDKServerSelectionEnd(serverID, serverName)
    XCLOG("ok in OnSDKServerSelectionEnd ... serverID:" .. tostring(serverID) .. " serverName:" .. tostring(serverName))
    EnterGameZoneLabel:setText(tostring(serverName))
    if SGMYLoginData ~= nil and SGMYLoginData.zoneId ~= nil and CurArea ~= nil then
        SGMYLoginData.zoneId = serverID
        CurArea.zoneId = serverID
        CurArea.name = serverName
        if AreaData[serverID] ~= nil then
            CurArea.openTime = AreaData[serverID].openTime
            CurArea.activityIds = AreaData[serverID].activityIds
        end
    end
end
--重复提示的消息
function RepeatShowMsg( msg )
    ShowMessage(MainWindow, "idErrorTip", msg, msg, nil, nil, RepeatShowMsg, nil, false)
end

--重新尝试获取大区
function RetryGetZone( )
    local currentResVer = DataCenterGetResourceVersion()
    sendBackEndLoginRequest(thisGroup, "get_zones2.php", "\"currentResVer\":" .. currentResVer, "OnGetZoneCallBack", 1)
end
--重新尝试获取大区 回调
function OnGetZoneCallBack(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if (ec == 0) then
        XCLOG("OnGetZoneCallBack: " .. str)
        local dataTable             = json4lua_decode(str)
        local serverListString      = json4lua_encode( dataTable.zones )
        local bos                   = ByteArrayOutputStream()
        bos:writeUTF8(serverListString)
        local bis                   = OutputStreamToInputStream(bos)
        sendEvent(EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST, bis, "LoginWindow", true)
    end
end
function RedressArenaTitle()
	local v = 1
	local jsonstr = json4lua_encode(v)
	DataCenterUpdateUserArchiveObject("UserArchive&&player_info&&title", jsonstr)
end

--点击了 出错信息的确定 
function IdErrorTipClick()
    IdErrorShowFlag = false
    ResetGameLoginStatus()
end

--重新尝试开始游戏
function RestartGame()	
	IdErrorShowFlag = false
	TriggerResourceHotUpdate()
end
--显示维护提示
function ServerIsShutDown()
    IdErrorShowFlag = false
    ShowMessage(MainWindow, "idErrorTip", nil, GetMultiLang("ml_LoginWindow&&loginError2"), nil, nil, ServerIsShutDown, nil, false)
end

PlatformLoginDataStr = nil
--渠道登入
function OnEventDealWithPlatformLogin(is, targetChannel)
	XCLOG("OK IN OnEventDealWithPlatformLogin ...")
    MainWindow:setEnable(true)
	local channelID = getConfig("channel")
	if channelID ~= targetChannel then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&loginError8"), nil, nil, nil, nil, false)
		return
	end
	local UserID = is:readUTF8()
    local SessionID = is:readUTF8()
    XCLOG( "OnEventDealWithPlatformLogin chris UserID:" .. tostring(UserID) .. " SessionID:" .. tostring(SessionID))
    local username = is:readUTF8()
    XCLOG("username : " .. tostring(username))
    local IDFA = getIDFA()
    UID_58PLAY = UserID
    XCLOG( "OnEventDealWithPlatformLogin MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    local deviceModel = GetDeviceModel()
    local deviceIP = GetDeviceIP()
    local OSLang = GetOSPreferredLanguage()
    local OSVersion = GetOSVersion()
    local clientVersion = getAppVersion()
    local dataStr = ""
    XCLOG("CurArea...."..json4lua_encode(CurArea))
    XCLOG("CurArea...."..json4lua_encode(CurArea))
    if channelID == CHANNEL_ANDROID_SF_456 or channelID == CHANNEL_ANDROID_SF_SW then
        local sign = is:readUTF8()
        XCLOG("sfsfsf test sign: " .. sign)
        dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"sign\":\"" .. sign .. "\""    
    elseif channelID == CHANNEL_ANDROID_SF_DM then
        local logintime = is:readUTF8()
        dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"logintime\":\"" .. logintime .. "\""    
    elseif channelID == CHANNEL_ANDROID_SYM or channelID == CHANNEL_ANDROID_SYM2 or channelID == CHANNEL_ANDROID_CN_RD_2 or channelID == CHANNEL_ANDROID_CN_RD_3 or channelID == CHANNEL_ANDROID_CN_JHDLD or channelID == CHANNEL_APPSTORE_CN_JHDLD then
        local sdkId = is:readUTF8()
        local appId  = is:readUTF8()
        dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"sdk\":\""..sdkId.. "\",\"app\":\""..appId.. "\""  
    elseif channelID == CHANNEL_ANDROID_CN_JIANWAN or channelID == CHANNEL_IOS_CN_JIANWAN then
        local channel  = is:readUTF8()
        dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"channel_code\":\""..channel.. "\""
    else
        dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\",\"clientVersion\":\"" .. clientVersion .. "\""
    end

    if (username ~= nil) then
        dataStr = dataStr .. ",\"username\":\"" .. username .. "\""
    end
    if channelID == CHANNEL_ANDROID_UMIPAY then 
        dataStr = dataStr .. ",\"timestamp\":\"" .. username .. "\""
    end

    if subChannelID == CHANNEL_ANDROID_TW_JWDZS then 
        local acc = 3
        if GetLoginSDKAccountType ~= nil then
            acc = GetLoginSDKAccountType()
        end
        dataStr = dataStr .. ",\"accountType\":" .. tostring(acc)
    end

    local interface = "game_init.php"
    if (GameInitSuccessFlag == true) then
        PlatformLoginDataStr = dataStr
        return
    end
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)
end

function OnEventDealWithFaceBookLogin( is, targetChannel )
    XCLOG("ok in OnEventDealWithFaceBookLogin...")
    MainWindow:setEnable(false)
    local UserID            = is:readUTF8()
    local SessionID         = is:readUTF8()
    local IDFA              = getIDFA()
    local deviceModel       = GetDeviceModel()
    local deviceIP          = GetDeviceIP()
    local OSLang            = GetOSPreferredLanguage()
    local OSVersion         = GetOSVersion()
    local clientVersion     = getAppVersion()
    local dataStr           = ""
    local interface         = "game_init.php"

    XCLOG("ok in OnEventDealWithFaceBookLogin...UserID:" .. tostring(UserID))
    XCLOG("ok in OnEventDealWithFaceBookLogin...SessionID:" .. tostring(SessionID))

    --虽已接到渠道登录事件 界面仍在战斗中 未接受到登出事件  暂缓发送登录数据
    if (GameInitSuccessFlag == true) then
        PlatformLoginDataStr = dataStr
        return
    end
    local channelID = getConfig("channel")
	
    if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        XCLOG("ok in OnEventDealWithFaceBookLogin...1")
        local appflyerUniqueDeviceID = "0000"
        if GetAppflyerUniqueDeviceID ~= nil then
            appflyerUniqueDeviceID = GetAppflyerUniqueDeviceID()
        end
        local vn_ts = getCurrTime() * 1000
        local md5Str = UserID.."facebook"..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
        dataStr = "\"provider_id\":\"" .. UserID .. "\",\"access_token\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion 
                    .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"provider\":\"".."facebook".. "\",\"client_id\":\""..YNMKH_Client_ID .. "\",\"ref_id\":\"" .. appflyerUniqueDeviceID .. "\",\"vn_ts\":\""..vn_ts.. "\",\"sign\":\""..GetMD5(md5Str).. "\""
        interface         = "social_login"
        LoginAccountType = "FB"
        sendBackEndLoginRequest(thisGroup, interface, dataStr, "LoginEnd", 1)
    elseif channelID == CHANNEL_ANDROID_TW_JWDZS then
        XCLOG("ok in OnEventDealWithFaceBookLogin...2")
        LoadUserFlag = false
        CurLoginEndData = {}
        CurLoginEndData.username = ""
        CurLoginEndData.userid = UserID
        CurLoginEndData.token = SessionID

        --登录数据存入本地
        XCLOG("CurLoginEndData.userid .... " .. CurLoginEndData.userid)
        CurId = CurLoginEndData.userid
        CurLoginEndData.type = LoginAccountType
        SaveIDData(CurLoginEndData)
        LoginData = CurLoginEndData
        XCLOG("CurSelectIDKey .... " .. LoginAccountType)        
                
        CurSelectIDKey = CurId
        --刷新 ‘进入游戏’界面 填入账号
        RefreshEnterGameView(CurId)
        --隐藏登录界面
        IdManagerView:setHide(true)
        --显示进入游戏界面
        EnterGameView:setHide(false)
        LoginSuccessFlag = true
        MainWindow:setEnable(true)
        --如果是一键注册 那么直接进入游戏 无需点击‘进入游戏’ 
        if (CreateQuickIDFlag == true) then
            OnEnterGameBtnClick()
            CreateQuickIDFlag = false
        end
    else
        XCLOG("ok in OnEventDealWithFaceBookLogin...3")
        dataStr                 = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion 
                    .. "\",\"clientVersion\":\"" .. clientVersion .. "\",\"isFb\":\"" .. 1 .. "\",\"accountType\":1"
        interface         = "game_init.php"

        if IsYNMVHPlatformChannel() then
            XCLOG("ok in OnEventDealWithFaceBookLogin...31")
            local currentLoginEndData = {}
            currentLoginEndData.type = "FB"
            currentLoginEndData.userid = UserID
            currentLoginEndData.session_key = SessionID
            SaveIDDataMVH(currentLoginEndData)
            PlatformLoginDataStr = dataStr;      

            CurSelectIDKey = CurId
            --刷新 ‘进入游戏’界面 填入账号
            RefreshEnterGameView(CurId)
            --隐藏登录界面
            IdManagerView:setHide(true)
            --显示进入游戏界面
            EnterGameView:setHide(false)
            LoginSuccessFlag = true
            MainWindow:setEnable(true)   
        elseif subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            XCLOG("ok in OnEventDealWithFaceBookLogin...32")
            CurId = UserID
            local currentLoginEndData = {}
            currentLoginEndData.type = "FB"
            currentLoginEndData.userid = UserID
            currentLoginEndData.session_key = SessionID
            SaveIDData(currentLoginEndData)
            PlatformLoginDataStr = dataStr;      

            CurSelectIDKey = CurId
            --刷新 ‘进入游戏’界面 填入账号
            RefreshEnterGameView(UserID)
            --隐藏登录界面
            IdManagerView:setHide(true)
            --显示进入游戏界面
            EnterGameView:setHide(false)
            LoginSuccessFlag = true
            MainWindow:setEnable(true)               

        else    
            sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)
        end
    end
end

function InitGameBefore(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    local data = ""
    XCLOG( "InitGameBefore  str : " .. str )
    XCLOG( "InitGameBefore ec : " .. ec) 
    if (ec == 0) then
        if (str ~= nil) then
            data = json4lua_decode(str)
        end 
        local bos = ByteArrayOutputStream()  
        local xmwbos = ByteArrayOutputStream()                                                                         
        bos:writeUTF8( "" )
        bos:writeUTF8( data.access_token )
        bos:writeUTF8( "" )
        XCLOG("data.access_token=" .. data.access_token)
        xmwbos:writeUTF8( data.access_token )
        XCLOG("xmwdata.access_token=" .. data.access_token)
        local xmwbis = OutputStreamToInputStream( xmwbos )
        sendEvent( EVENT_XMWPAY_WINDOW, xmwbis, "RechargeWindow",true)
        DataCenterSetUnavailable()
        local bis = OutputStreamToInputStream( bos )
        OnEventDealWithPlatformLogin(bis, CHANNEL_ANDROID_XMW )
    end
end
--调用登录游戏接口
function PlatformLoginWithDataStr(  )
    sendBackEndLoginRequest(thisGroup, "game_init.php", PlatformLoginDataStr, "InitGameEnd", 1)
end
PlayVideoFinished = false
--显示 选人界面
function ShowSelectHeroView()
    --是否显示动画
    if (IsShowVideo == true) then
        SelectHeroFlag = true
        CancelVideoBtn:setHide(false)
        playVideo("video/intro2", "mp4")
    else
        ResumeBackgroundMusic()
        PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    end
    if (IsShowVideo == true) and (PlayVideoFinished == false) then
        return
    end
    if IsYNPlatformChannel() == true and PlatformMKHTrackingStartTrial ~= nil then
        PlatformMKHTrackingStartTrial()
    end
	if ShouldPlayStoryLineDEMO == true  then
		StartStory()
		return
	end
	PlayVoicePrompt(1, 2, MainWindow) --选择一个武侠踏上征程吧
	ToggleButtonClickSound(false)
    --初始化选人数据
    CurHero1Angle = 90
    SelectHeroIndex = 1
    InitSelectHeroView()
    --隐藏登录界面
    MainWindow:setHide(true)
    --显示选人界面
    MainWindow2:setHide(false)
    --属性特效
    Addeffect(RoleEffectView[1], SELECT_HERO_TAI_EFFECT[1], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)
    Addeffect(RoleEffectView[2], SELECT_HERO_TAI_EFFECT[2], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)
    Addeffect(RoleEffectView[3], SELECT_HERO_TAI_EFFECT[3], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)
    --属性特效
    RoleEffectView[1]:setHide(true)
    RoleEffectView[2]:setHide(true)
    RoleEffectView[3]:setHide(true)
    PlayVideoFinished = false
end

LoadUserFlag = false
--loaduser之后 调用
function GameInitialization()
    -- SinaLoginAnalytic()
    LoadUserFlag = true
    --写入当前大区名字
    DataCenterSetCustomData("zone_name", json4lua_encode(CurArea.name))
    XCLOG("zone_name  >>>>>  " .. CurArea.name)
    --写入当前大区开区事件
    DataCenterSetCustomData("zone_open_time", CurArea.openTime)
    XCLOG("zone_open_time  >>>>>  " .. CurArea.openTime)
    --写入当前大区zoneId
    DataCenterSetCustomData("zone_cur_id", CurArea.zoneId)
    XCLOG("zone_cur_id  >>>>>  " .. CurArea.zoneId)
    XCLOG("CurArea  data : " .. tostring(json4lua_encode(CurArea)))
    --写入当前大区活动id
    if CurArea.activityIds ~= nil then
        DataCenterSetCustomData("zone_activityids", json4lua_encode(CurArea.activityIds))
    end
    --写入当前用户的数字型uid
    DataCenterSetCustomData("user_num_uid", UserNumUid)
    --刷新阵上装备 穿到 武侠
    RefreshAllHeroEquipData()
    --刷新阵上宝物 穿到 武侠
    RefreshAllHeroTrumpData()
    --刷新阵上灵兽 穿到 武侠
    RefreshAllHeroAnimalData()
    if (OldSaveIDData ~= nil and OldSaveIDData[CurSelectIDKey] ~= nil) then
        --如果是默认账号 那么默认账号数据uid 到 本地
        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
        local playerData = json4lua_decode(jsonStr)
        OldSaveIDData[CurSelectIDKey].hashKey = playerData.hashKey
        --保存账号数据到本地
        SaveIDInDocuments()
    end
    --58play传递uid
    if CurChannelID == CHANNEL_ANDROID_58PAY then
        XCLOG("58play test login 1")
        local bos = ByteArrayOutputStream()
        XCLOG("58play test login 2")
        bos:writeUTF8( UID_58PLAY )
        local bis = OutputStreamToInputStream( bos )
        XCLOG("58play test login 3")
        sendEvent(EVENT_58PLAY_GET_USERID, bis, "RechargeWindow",true)
        XCLOG("58play test login ")
    end
    --统计相关
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    XCLOG("player_info  >>>  ... " .. jsonStr)
    local playerInfo = json4lua_decode(jsonStr)
    -- TGStatSetAccountID(playerInfo.hashKey)
    -- TGStatSetAccountName(playerInfo.customName)
    -- TGStatSetAccountLevel(playerInfo.level)
    -- TGStatSetGameServer(CurArea.name)
    XCLOG("GameInitialization .... -1")
    local channelID = getConfig("channel")
    
    if channelID == CHANNEL_ANDROID_SYM or channelID == CHANNEL_ANDROID_SYM2 then
        ChanneSYMStatistics()
        ChannelSYMLevelStatistics("enterServer")
    elseif channelID == CHANNEL_ANDROID_CN_RD_2 or channelID == CHANNEL_IOS_CN_RD_2 or channelID == CHANNEL_ANDROID_CN_RD_3 or channelID == CHANNEL_ANDROID_CN_JIANWAN or channelID == CHANNEL_IOS_CN_JIANWAN then
        XCLOG("GameInitialization .... 0-1")
        ChanneRDStatistics()
        XCLOG("GameInitialization .... 0-0")
        ChannelRDLevelStatistics("enterServer")
        XCLOG("GameInitialization .... 0-2")
    elseif channelID == CHANNEL_ANDROID_CN_JHDLD then
        SubmitGameRoleInfo(1)
    end
    --刷新header
    sendEvent( EVENT_REFRESH_WINDOW, nil , "Header")
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
    local customName = json4lua_decode(jsonStr)
    XCLOG("GameInitialization .... 1")
    --获取向导数据
    GetGuideStep()
    XCLOG("GameInitialization .... 2")
    -- 没起过名字 进入起名字面板
    if (customName == "") then
        CreateName()
        Logined = true
        return
    else
        --进入向导
        StartGuideMode()
    end
    XCLOG("GameInitialization .... 3")
    --等待框
    if (GuideStep ~= 0 and GuideStep ~= GUIDE_BATTLE_FIRST) then
        showAwaitingPrompt(GetMultiLang("ml_LoginWindow&&enterGameNow"))
    end
    if (Logined) then
         --登录过 发送RELOAD事件
        sendEvent( EVENT_RELOAD_GAME, nil, "UIMainFrame")
        thisGroup:setHide(true)
        return
    end
    --加载UIMainFrame
    LoadGroup()
    Logined = true
end
--加载UIMainFrame
function LoadGroup()
    local group = UI:FindGroup("UIMainFrame")
    if group == nil then
        group = UI:LoadFromXml("ui/UIMainFrame.xml")
    end
    if group ~= nil then
        thisGroup:setHide(true)
    end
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
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end
function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "OnHideTweenComplete", 0)
end
function OnHideTweenComplete( ft, c, ud )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
--初始化本地存储数据 （默认选中上次登录大区 和 账号）
function InitData()
    --初始化本地存储数据 
    InitSaveData()
    -- （默认选中上次登录大区 和 账号）
    InitSelectID()
--    InitAreaData() -- 不再需要了  服务器列表由ONEVENT事件传入
end
--获取大区列表
function InitAreaData()
    XCLOG( "InitAreaData MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    local dataStr = ""
    local interface = "get_zones2.php"
    local currentResVer = DataCenterGetResourceVersion()
    sendBackEndLoginRequest(thisGroup, "get_zones2.php", "\"currentResVer\":" .. currentResVer, "InitAreaDataEnd", 1)
end
--获取大区列表  接口回调
function InitAreaDataEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
		XCLOG("OK IN InitAreaDataEnd .. str :" .. str)
        AreaData = json4lua_decode(str).zones
        --初始化最后一次选中大区 无本地数据 则选择最新大区
        InitCurArea()
        
    end
    MainWindow:setEnable(true)
end

--初试话 本地存储数据
function InitSaveData()
    local fis = FileInputStream("../Documents/SaveData")
    if fis:available() == 0 then
        OldSaveData = {}
        return
    end
    local str = fis:readUTF8()
    --本地存储数据
    OldSaveData = json4lua_decode(str)
    if getPlatformToStr() == "Windows Phone 8" then
        fis:delete()
    end
    if (OldSaveData == nil) then
        OldSaveData = {}
    end
    --记录账号
    OldSaveIDData = OldSaveData.idData
    --记录大区
    OldSaveAreaData = OldSaveData.areaData
    --统计用
    OldSaveDevData = OldSaveData.devData

    XCLOG("type(OldSaveIDData) __ " .. type(OldSaveIDData))
end

local AccountFirstLogin = true
--初始化 最后一次使用账号
function InitSelectID()
    XCLOG(" in InitSelectID")
   
    if (OldSaveIDData == nil) then
        XCLOG("OldSaveIDData == nil")
        return
    end
    local oldTime = 0
    for key, value in pairs(OldSaveIDData) do
        --取历史记录中  时间最新的账号（最近登录的）
        if (value.time > oldTime) then
            CurSelectIDKey = key
            --若存在userid 说明为默认账号  id会标记为 "-1"
            if (value.userid) then
                CurUserId = value.userid
                CurToken = value.token
            end
            CurId = value.id
            CurPassWord = value.pw
            CurAccountType = value.type
            oldTime = value.time
            if value.firstlogin ~= nil then
                AccountFirstLogin = false
            end
            XCLOG("OldSaveIDData == nil")
        end
    end
    XCLOG("CurId : " .. tostring(CurId))
    XCLOG("CurPassWord : " .. tostring(CurPassWord))
    XCLOG("CurAccountType : " .. tostring(CurAccountType))
    XCLOG("CurSelectIDKey : " .. tostring(CurSelectIDKey))    
end

--初始化view
function InitView()
    --初始化本地存储数据 （默认选中上次登录大区 和 账号）
    InitData()
    if CurChannelID == CHANNEL_APP_STORE or CurChannelID == CHANNEL_WIN_PHONE_8 then
        --国内IOS新版叫 "寻欢武侠"
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_appstore.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_appstore.png" )
    end
    if CurChannelID == CHANNEL_IOS_CN_SF_ZJW then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_jhxkz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_jhxkz.png" )
    elseif CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 then
        EnterGameViewRightLogo:setHide(true)
    elseif CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_rxwxol.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_rxwxol.png" )
    elseif CurChannelID == CHANNEL_IOS_CN_DWX then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_jhqyz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_jhqyz.png" )
    elseif CurChannelID == CHANNEL_IOS_CN_DWX2 then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_dwx.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_dwx.png" )
    elseif CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_wxjh.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wxjh.png" )
     elseif CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_wxjhby.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wxjhby.png" )
    elseif CurChannelID == CHANNEL_IOS_CN_DTJH then 
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_dtjh.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_dtjh.png" )
    elseif CurChannelID == CHANNEL_ANDROID_CN_JHDLD or CurChannelID == CHANNEL_APPSTORE_CN_JHDLD then 
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_jhdld.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_jhdld.png" )
    elseif CurChannelID == CHANNEL_ANDROID_CN_JHQYZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ or CurChannelID == CHANNEL_ANDROID_CN_JHQYZ_XQ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_XQ or CurChannelID == CHANNEL_ANDROID_CN_QINIANBT or CurChannelID == CHANNEL_APPSTORE_CN_QINIANBT then 
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_jhqyz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_jhqyz.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_WXMZ then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_wxmz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wxmz.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ3 then
        thisGroup:RetainImage( "png/ui/windows/LoginWindow/right_logo_wxdbz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wxdbz.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF1 then
        thisGroup:RetainImage("png/ui/windows/LoginWindow/right_logo_wlzz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wlzz.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF2 then
        thisGroup:RetainImage("png/ui/windows/LoginWindow/right_logo_gjqxz.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_gjqxz.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_MR1 then
        thisGroup:RetainImage("png/ui/windows/LoginWindow/right_logo_mhjh.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_mhjh.png" )
    elseif CurChannelID == CHANNEL_APPSTORE_CN_MR2 then
        thisGroup:RetainImage("png/ui/windows/LoginWindow/right_logo_wlmx.png")
        EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo_wlmx.png" )
    end
    --初始化 非 越狱渠道登录
    if (CurChannelID == CHANNEL_APP_STORE or CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or 
        CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or 
        CurChannelID == CHANNEL_WIN_PHONE_8_AU or CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 or 
        CurChannelID == CHANNEL_IOS_CN_DTJH or IsYNPlatformChannel() or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ2 or CurChannelID == CHANNEL_APPSTORE_CN_WXMZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ3 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ5 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ6 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF14 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ10 )  then
        --刷新登录页 放入最近登录账号及密码
        RefreshLoginView(CurId, CurPassWord)
        --判断是否显示一件注册按钮
        CheckQuickBtnHide()
        --判断是否可以直接登录  若本地存有账号数据 直接调用登录接口 否则停在登录页 
        CheckCanLogin()

    else        
        --初始化 越狱渠道登录
        InitPlatformLogin()
    end
    if CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU 
        or CurChannelID == CHANNEL_IOS_IDN or CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_IOS_ENUS or CurChannelID == CHANNEL_ANDROID_ENUS 
        or CurChannelID == CHANNEL_ANDROID_SF or CurChannelID == CHANNEL_ANDROID_SF2 or CurChannelID == CHANNEL_WIN_PHONE_8_SF or CurChannelID == CHANNEL_WIN_PHONE_8_SF_MZZB or CurChannelID == CHANNEL_ANDROID_SF_185 or CurChannelID == CHANNEL_IOS_SF_185 
        or CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_CN_M50 or CurChannelID == CHANNEL_ANDROID_CN_M50 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ2 or CurChannelID == CHANNEL_APPSTORE_CN_JHRWX or CurChannelID == CHANNEL_APPSTORE_CN_WLQXZ 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ5 or CurChannelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ6 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF15 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ10 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF16 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF21 or IsYNPlatformChannel() then
        EnterGameViewRightLogo:setHide(true)
    end

    -- overriding for MKH3 
    if GetMKHClientID ~= nil then
        local YNMKH_Client_ID = GetMKHClientID()
        if YNMKH_Client_ID == "83327799100840" then
            EnterGameViewRightLogo:setImage( "png/ui/windows/LoginWindow/right_logo.png" )
            EnterGameViewRightLogo:setHide(false)
        end
    end
end
--初始化 声音
function InitSound()
    if (Logined == true) then
        -- return
    end

    XCLOG(" in InitSound ")
    --关闭音效
    if (OldSaveData.closeSound == 1 ) then
        MuteSound(true)
        XCLOG("MuteSound set  'true' ")
    else
        --打开音效
        MuteSound(false)
        XCLOG("MuteSound set  'false' ")
    end
    --关闭音乐
    if (OldSaveData.closeMusic == 1 ) then
        MuteMusic(true)
        XCLOG("MuteMusic set  'true' ")
    else
        --打开音乐
        MuteMusic(false)
        XCLOG("MuteMusic set  'false' ")
    end

    -- PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    XCLOG(" in InitSound end ")
end

--点击创建账号按钮
function OnCreateIDBtnClick()
    local userId = nil
    local pw1 = nil
    local pw2 = nil
    local phone = nil
    if IsYNMKHPlatformChannel() then
        userId = MKHIDEditor:getText()
        pw1 = MKHPassWordEditor:getText()
        pw2 = MKHCheckPassWordEditor:getText()
        phone = MKHPhoneEditor:getText()
    else
        userId = IDEditor:getText()
        pw1 = PassWordEditor:getText()
        pw2 = CheckPassWordEditor:getText()
    end
    
    XCLOG("创建账号---1")
    local a, num = string.gsub(userId, "%W", ".")
    --账号位数不对
    if (string.len(userId) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&inputTip"), nil, nil, nil, nil, false)
        return
    end
    local firstWord = string.sub(userId, 1, 1)
    a, num = string.gsub(firstWord, "%A", ".")
    --不能数字开头
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerIdTip"), nil, nil, nil, nil, false)
        return
    end
    if (pw1 == "") or (pw2 == "") then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end
    a, num = string.gsub(pw1, "%W", ".")
    --密码位数不对
    if (string.len(pw1) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end

    --两次密码不一致
    if (pw1 ~= pw2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end

    if IsYNMKHPlatformChannel() then
       --手机格式不对
        local a, num = string.gsub(phone, "%D", ".")
        if (num > 0) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
            return
        end
        XCLOG("创建账号---2")
    end
    --调用创建账号接口
    CreateIDStart(userId, pw1, pw2, phone)
end

--调用创建账号接口
function CreateIDStart(userId, pw, pw2, phone)
    CurId = userId
    CurPassWord = pw
    CurAccountType = "EZGame"
    XCLOG( "CreateIDStart MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    local dataStr = nil
    local interface = nil    

    if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        local vn_ts = getCurrTime() * 1000
        local md5Str = userId..pw..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
        dataStr = "\"username\":\"" .. userId .. "\",\"password\":\"" .. pw .. "\",\"re_password\":\"" .. pw2 .. "\",\"phone\":\"" .. phone .. "\",\"client_id\":\"" .. YNMKH_Client_ID .. "\",\"sign\":\"" .. GetMD5(md5Str) .. "\",\"vn_ts\":\"" .. vn_ts .. "\""
        interface = "register"
    else
        dataStr = "\"username\":\"" .. userId .. "\",\"passwd\":\"" .. pw .. "\""
        interface = "user_register.php"
    end
    XCLOG(" CreateIDStart  dataStr : " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "CreateIDEnd", 1)
end

QuickStartCreateIdFlag = false
--创建找好 接口回调
function CreateIDEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "CreateIDEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    MainWindow:setEnable(true)
    if (ec == 0) then
        local table = json4lua_decode(str)
        local userid = nil 
        if IsYNMKHPlatformChannel() then
            userid = table.username
        else
            userid = table.userid
        end
        -- moved to the LoginEnd function
        -- if PlatformMKHTrackingRegister ~= nil then 
        --     PlatformMKHTrackingRegister()
        -- end
        TDStatOnRegister(userid)
        --正常账号
        if (CurId ~= "") then
            CurSelectIDKey = CurId
            LoginSuccessFlag = false
            --填入登录页的账号和密码
            RefreshLoginView(CurId, CurPassWord)
            --账号数据存入本地
            if (OldSaveIDData == nil) then
                OldSaveIDData = {}
            end
            OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime(), ["type"]="EZGame"}
            SaveIDInDocuments()
            --返回登录页
            OnBackMainBtnClick()
            --点击登录按钮
            OnLoginBtnClick()
        else
            -- 默认账号
            XCLOG("str >>>>>..   " .. str)
            QuickStartCreateIdFlag = true
            CreateIDEndQuickStart(table)
        end
        --判断是否显示一件注册按钮
        if not IsYNMKHPlatformChannel() then
            CheckQuickBtnHide(true)
        end
        
    elseif (ec == (410 + 10000) or ec == 1002 ) then
        XCLOG("_____________________ " .. tostring(GetMultiLang("ml_LoginWindow&&registerErr1")))
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerErr1"), nil, nil, nil, nil, false)
    elseif (ec == 101 or ec == 102 or ec == 103 or ec == 104) then        
        local message = is:readUTF8()
        if subChannelID == SUBCHANNEL_APP_MKH4EN or subChannelID == SUBCHANNEL_ANDROID_MKH4EN then
            message = MKH_LoginAPI_ErrMsgs.Register[ec].EN
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerFail"), nil, nil, nil, nil, false)
    end
end

--快速注册 直接开始
function CreateIDEndQuickStart(table)
    CurUserId = table.userid
    CurSelectIDKey = "-1"
    CurToken = table.token
    --填入登录页账号和密码
    RefreshLoginView(CurSelectIDKey, "******")
    --保存账号数据到本地
    if (OldSaveIDData == nil) then
        OldSaveIDData = {}
    end
    OldSaveIDData[tostring(CurSelectIDKey)] = {["id"]=GetMultiLang("ml_LoginWindow&&defaultAccount"), ["pw"]="******", ["time"]=getCurrTime(), ["userid"]=CurUserId, ["token"]=table.token}
    SaveIDInDocuments()
    LoginStart()
end
function CancleSelectExistID()
    CurId = nil
end

BangDingFlag = false
--初始化最后一次选中大区 无本地数据 则选择最新大区
function InitCurArea()
	XCLOG("OK IN InitCurArea.. ")
    --有本地数据
    if (OldSaveAreaData ~= nil) then
    	XCLOG("OK IN InitCurArea.. 1")
        local time = 0
        --最近登录大区
        for key, value in pairs(OldSaveAreaData) do
            if (value.time > time) then
                CurArea = value
                time = value.time
            end
        end
    elseif (AreaData ~= nil) then
        --无本地数据  获取最新大区
		XCLOG("OK IN InitCurArea.. 2")
        local openTime = 0
        for key, value in pairs(AreaData) do
            if (openTime == 0 or value.openTime > openTime) then
                CurArea = value
                openTime = value.openTime
            end
        end
    end

    --刷新大区信息 与服务器同步
    if (OldSaveAreaData ~= nil) then
        RefreshZones(CurArea.zoneId)
    end
    --大区开放事件
    DataCenterSetCustomData("zone_open_time", CurArea.openTime)
    --获取最新大区
    GetMaxZoneId()
end
--刷新大区信息 与服务器同步
function RefreshZones(zoneId)
    if (AreaData ~= nil) then
        for key, value in pairs(AreaData) do
            if (value.zoneId == zoneId) then
                CurArea = value
                return
            end
        end
    end
end

--点击登录按钮
function OnLoginBtnClick()
    local userId = nil
    local pw1 = nil
    if IsYNMKHPlatformChannel() or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        userId = MKHLoginIDEditor:getText()
        pw1 = MKHLoginPassWordEditor:getText()
    else
        userId = LoginIDEditor:getText()
        pw1 = LoginPassWordEditor:getText()
        -- for MVH facebook 
        if (userId == "" or pw1 == "") and IsYNMVHPlatformChannel() then
            userId = MKHLoginIDEditor:getText()
            pw1 = MKHLoginPassWordEditor:getText()
        end
    end
    --账号不能为空
    if (userId == "") then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&accountNull"), nil, nil, nil, nil, false)
        return
    end
    --密码不能为空
    if (pw1 == "") then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end
    --正常账号登录时 CurSelectIDKey＝账号 
    if not(CurSelectIDKey == "-1" and userId == GetMultiLang("ml_LoginWindow&&defaultAccount")) then
        CurSelectIDKey = userId
    end
    CurId = userId --账号
    CurPassWord = pw1 --密码
    LoginStart()
end


--调用登录接口
function LoginStart()
    local userid
    local id
    local pw
    XCLOG("LoginStart  CurSelectIDKey : " .. tostring(CurSelectIDKey))
    XCLOG("LoginStart  subChannel : " .. tostring(subChannelID))
    local dataStr = nil
    local interface = nil
    if (IsYNMKHPlatformChannel()) and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        userid = ""
        id = CurId
        pw = CurPassWord
        LoginAccountType = "EZGame"
        interface = "login"
        local appflyerUniqueDeviceID = "0000"
        if GetAppflyerUniqueDeviceID ~= nil then
            appflyerUniqueDeviceID = GetAppflyerUniqueDeviceID()
        end
        local vn_ts = getCurrTime() * 1000
        local md5Str = id..pw..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
        XCLOG("LoginStart  getCurrTime() : " .. tostring(getCurrTime()))
        dataStr = "\"userid\":\"" .. userid .. "\",\"username\":\"" .. id .. "\",\"password\":\"" .. pw .. "\",\"client_id\":\"" .. YNMKH_Client_ID .. "\",\"ref_id\":\"" .. appflyerUniqueDeviceID .. "\",\"sign\":\"" .. GetMD5(md5Str) .. "\",\"vn_ts\":\"" .. vn_ts .. "\"" 
    else
        XCLOG("LoginStart  CCC CurUserId: " .. tostring(CurUserId))
        --默认账号登录
        if (CurSelectIDKey == "-1") then
            userid = CurUserId
            id = ""
            pw = ""
            dataStr = "\"userid\":\"" .. tostring(userid) .. "\",\"username\":\"" .. id .. "\",\"passwd\":\"" .. pw .. "\",\"token\":\"" .. tostring(CurToken) .. "\""
        else
            --正常账号登录
            userid = ""
            id = CurId
            pw = CurPassWord
            dataStr = "\"userid\":\"" .. userid .. "\",\"username\":\"" .. id .. "\",\"passwd\":\"" .. pw .. "\",\"accountType\":0"
        end
        LoginAccountType = "EZGame"
        interface = "user_login.php"
    end
    XCLOG(" dataStr : " .. dataStr)
    MainWindow:setEnable(false)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "LoginEnd", 1)
end

LoginData = nil
CurLoginEndData = nil
LoginSuccessFlag = false --登录是否成功
--调用登录接口回调
function LoginEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "LoginEnd str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
        LoadUserFlag = false
        CurLoginEndData = json4lua_decode(str)
        if (not IsYNMKHPlatformChannel()) or (subChannelID == CHANNEL_ANDROID_IND_SMLEGEND) then
            XCLOG("ok in LoginEnd .... A")
            HasSetMIBAOFlag = CurLoginEndData.setted_quest
            HasSetPhoneFlag = CurLoginEndData.isBindMobile
            --统计数据
            TDStatOnLogin(CurLoginEndData.userid)
            -- TDStatOnRegister(table.username)
            --登录数据存入本地
            if IsYNMVHPlatformChannel() then
                CurLoginEndData.type = LoginAccountType
            end
            XCLOG("ok in LoginEnd .... A LoginAccountType:" .. tostring(LoginAccountType))
            if CurLoginEndData.type == nil then
                CurLoginEndData.type = LoginAccountType
            end
            SaveIDData(CurLoginEndData)
            LoginData = json4lua_decode(str)
            XCLOG("CurSelectIDKey .... " .. CurSelectIDKey)


            XCLOG("AccountFirstLogin .... " .. tostring(AccountFirstLogin))
            if AccountFirstLogin == true then
                if LoginAccountType == "FB" then
                    if PlatformMKHTrackingFacebookRegister ~= nil then
                        PlatformMKHTrackingFacebookRegister()
                    end
                elseif LoginAccountType == "EZGame" then
                    if PlatformMKHTrackingRegister ~= nil then
                        PlatformMKHTrackingRegister()
                    end
                end
            end


            --默认账号登入 显示绑定按钮
            if (CurSelectIDKey == "-1") then
                CheckHideBingdingBtn(false)
            else
                --隐藏绑定按钮
                CheckHideBingdingBtn(true)
            end
            local bos               = ByteArrayOutputStream()
            bos:writeUTF8( CurSelectIDKey )
            local bis               = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_TOURIAL_ACCOUNT_FLAG, bis , "SystemNoticeWindow" )
        else
            --登录数据存入本地
            XCLOG("ok in LoginEnd .... B")
            XCLOG("CurLoginEndData.uuid .... " .. tostring(CurLoginEndData.uuid))

            XCLOG("AccountFirstLogin .... " .. tostring(AccountFirstLogin))
            if AccountFirstLogin == true then
                if LoginAccountType == "FB" then
                    if PlatformMKHTrackingFacebookRegister ~= nil then
                        PlatformMKHTrackingFacebookRegister()
                    end
                elseif LoginAccountType == "EZGame" then
                    if PlatformMKHTrackingRegister ~= nil then
                        PlatformMKHTrackingRegister()
                    end
                end
            end

            CurId = CurLoginEndData.username
            CurLoginEndData.type = LoginAccountType
            CurLoginEndData.firstlogin = false
            SaveIDData(CurLoginEndData)
            LoginData = CurLoginEndData
            XCLOG("LoginAccountType .... " .. tostring(LoginAccountType))
        end
                
        CurSelectIDKey = CurId
        --刷新 ‘进入游戏’界面 填入账号
        RefreshEnterGameView(CurId)
        --隐藏登录界面
        IdManagerView:setHide(true)
        --显示进入游戏界面
        EnterGameView:setHide(false)
        LoginSuccessFlag = true
        MainWindow:setEnable(true)
        --如果是一键注册 那么直接进入游戏 无需点击‘进入游戏’ 
        if (CreateQuickIDFlag == true) then
            OnEnterGameBtnClick()
            CreateQuickIDFlag = false
        end
    elseif (ec == (470 + 10000)) then
        --用户名或密码错误
        if (OldSaveIDData == nil) then
            CurId = nil
        else
            XCLOG("OldSaveIDData ... " .. json4lua_encode(OldSaveIDData))
        end
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&loginError10"), nil, nil, nil, nil, false)
        MainWindow:setEnable(true)

    elseif (ec == 101) or (ec == 102) or (ec == 103) or (ec == 104) then
        local message = is:readUTF8()
        if (OldSaveIDData == nil) then
            CurId = nil
        else
            XCLOG("OldSaveIDData ... " .. json4lua_encode(OldSaveIDData))
        end

        if subChannelID == SUBCHANNEL_APP_MKH4EN or subChannelID == SUBCHANNEL_ANDROID_MKH4EN then
            message = MKH_LoginAPI_ErrMsgs.Login[ec].EN
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
    else
        --登录失败
        if (OldSaveIDData == nil) then
            CurId = nil
        else
            XCLOG("OldSaveIDData ... " .. json4lua_encode(OldSaveIDData))
        end
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&loginError11"), nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
    end

end

--判断隐藏绑定按钮
function CheckHideBingdingBtn( hideFlag )
    BingdingIdBtn:setHide(hideFlag)
    BingdingIdBtnLabel:setHide(hideFlag)
end

--初始化游戏 调用game_init接口
function InitGame(data)
    XCLOG("OK IN InitGame ..")
    MainWindow:setEnable(true)
    XCLOG("OK IN InitGame ..1")
    local deviceModel = GetDeviceModel()
    XCLOG("OK IN InitGame ..2")
    local deviceIP = GetDeviceIP()
    XCLOG("OK IN InitGame ..3")
    local OSLang = GetOSPreferredLanguage()
    XCLOG("OK IN InitGame ..4") 
    local OSVersion = GetOSVersion()
    XCLOG("OK IN InitGame ..5")
    local session_key = nil
    if (data.token ~= nil) then
        session_key = data.token
    elseif (data.access_token ~= nil) then
        session_key = data.access_token
    else
        session_key = data.session_key
    end
    XCLOG("OK IN InitGame ..6")
    local dataStr = nil
    if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        if PlatformMKHSetCustomeUserUUID ~= nil then
            PlatformMKHSetCustomeUserUUID(data.uuid)
        end
        dataStr = "\"userid\":\"" .. data.uuid .. "\",\"session_key\":\"" .. session_key .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. tostring( getIDFA() )
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\""
    else
        if PlatformMKHSetCustomeUserUUID ~= nil then
            PlatformMKHSetCustomeUserUUID(data.userid)
        end
        dataStr = "\"userid\":\"" .. data.userid .. "\",\"session_key\":\"" .. session_key .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. tostring( getIDFA() )
                    .. "\", \"deviceModel\":\"" .. deviceModel .. "\",\"deviceIP\":\"" .. deviceIP .. "\",\"OSLang\":\"" .. OSLang .. "\",\"OSVersion\":\"" .. OSVersion .. "\""
    end
    XCLOG("OK IN InitGame ..7")

    if subChannelID == CHANNEL_ANDROID_TW_JWDZS then 
        local acc = 3
        if GetLoginSDKAccountType ~= nil then
            acc = GetLoginSDKAccountType()
        end
        dataStr = dataStr .. ",\"accountType\":" .. tostring(acc)
    end


	XCLOG("OK IN InitGame .. dataStr:" .. dataStr)
    local interface = "game_init.php"
    XCLOG("InitGame dataStr " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)
end

GameInitEndData = nil
--初始化接口 回调
function InitGameEnd(msgid, is)
    XCLOG( " ok ok in InitGameEnd  ....")
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    local data = ""
    XCLOG( "InitGameEnd  str : " .. str )
    XCLOG( "InitGameEnd ec : " .. ec)
    GameInitSuccessFlag = false
    if (ec == 0) then
        GameInitSuccessFlag = true
        XCLOG("anysdk test InitGameEnd 1")
        --当前选中大区 存入本地
        SaveAreaData()
        XCLOG("anysdk test InitGameEnd 2")
        --主要数据 存入datacenter
        if (Logined) then
            DataCenterSetUnavailable()
        end		
        local table = json4lua_decode(str)
        setBackEndCommMainInfo(table.uid, CurArea.zoneId, table.ezSig)
        UserNumUid = table.uid
        if CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 then
            PlatformZJWRegistAppWithCompany( UserNumUid )
        end

        if CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 then
            PlatformZJWReportUserId( UserNumUid )
        end
        
        --设备统计
        local channelID = getConfig("channel")
        if (channelID ~= CHANNEL_APP_STORE) then
            SendDevData()
        --AppStore  ipad设备 统计
        else
            XCLOG("GetDeviceModel :" .. tostring(GetDeviceModel()))
            local subStr = string.sub(GetDeviceModel(), 1, 4)
            XCLOG("subStr : " .. tostring(subStr))
            if (subStr == "iPad") then
                SendDevData()
            end
        end
        EnterGameIcon:setHide(true)
        --无角色  进入选人界面
        if ( table.isNew == 1 ) then
            sendBuiltInStatEvent(22001)
            ShowSelectHeroView()
        else
            --loadUser
            loadUserArchive()
            return
        end
    elseif (ec == 1049) then
        --没有这个服务器
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&loginError12"), nil, nil, nil, nil, false)
        local channelID = getConfig("channel")
        if channelID == CHANNEL_ANDROID_TW or channelID == CHANNEL_ANDROID_TWTY then
            PlatformANTWResetLoginFlag()
        elseif channelID == CHANNEL_WIN_PHONE_8_SF or channelID == CHANNEL_WIN_PHONE_8_SF_MZZB then
            PlatformWP8YNResetLoginFlag()
        elseif channelID == CHANNEL_ANDROID_SF or channelID == CHANNEL_ANDROID_SF2 or IsInSFPlatform() then
            PlatformANSFLoginFlag()
        elseif IsInChinaJHHYPlatForm() == true then
            PlatformJHHYNLoginFlag() 
        end
    else
        --失败
        local channelID = getConfig("channel")
        if channelID == CHANNEL_ANDROID_TW or channelID == CHANNEL_ANDROID_TWTY then
            PlatformANTWResetLoginFlag()
        elseif channelID == CHANNEL_WIN_PHONE_8_SF or channelID == CHANNEL_WIN_PHONE_8_SF_MZZB then
            PlatformWP8YNResetLoginFlag()
        elseif channelID == CHANNEL_ANDROID_SF or channelID == CHANNEL_ANDROID_SF2 or IsInSFPlatform() then
            PlatformANSFLoginFlag()
        elseif IsInChinaJHHYPlatForm() == true then
            PlatformJHHYNLoginFlag() 
        end
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
    PlatformLoginDataStr = nil
end

function ChanneSYMStatistics()
    local uid = tostring(UserNumUid)
    local userName = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&customName"))
    local userLevel = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&level")) 
    local zoneId = tostring(CurArea.zoneId)
    local zoneName = tostring(CurArea.name)
    PlatformSYMLoginEnd(uid, userName, userLevel, zoneId, zoneName)
end

function ChanneRDStatistics()
    local uid = tostring(UserNumUid)
    local userName = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&customName"))
    local userLevel = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&level")) 
    local zoneId = tostring(CurArea.zoneId)
    local zoneName = tostring(CurArea.name)
    PlatformRDLoginEnd(uid, userName, userLevel, zoneId, zoneName)
end

--保存账号到本地
function SaveIDDataMVH(data)
    if (OldSaveIDData == nil) then
        OldSaveIDData = {}
    end
    XCLOG("SaveIDDataMVH CurId : " .. tostring(CurId))
    XCLOG("SaveIDDataMVH CurSelectIDKey : " .. tostring(CurSelectIDKey))

    if IsYNMVHPlatformChannel() then      
        CurId = data.userid
        OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime(), ["token"]=data.session_key, ["tokenExpire"]=data.tokenExpire, 
                                            ["isBindMobile"]=data.isBindMobile, ["userid"]=data.userid, ["setted_quest"]=data.setted_quest, ["session_key"]=data.session_key, ["type"]=data.type}
        OldSaveData["curAccount"] = tostring(CurId)    
    end
    -- 保存到本地
    SaveIDInDocuments()
end

function SaveIDData(data)
    if (OldSaveIDData == nil) then
        OldSaveIDData = {}
    end
    XCLOG("ok in SaveIDData CurId : " .. tostring(CurId))
    XCLOG("ok in SaveIDData CurSelectIDKey : " .. tostring(CurSelectIDKey))
    XCLOG("ok in SaveIDData data.type : " .. tostring(data.type))
    --是默认账号  保存到本地
    if (CurId == nil or CurSelectIDKey == "-1") then
        OldSaveIDData["-1"] = {["id"]=GetMultiLang("ml_LoginWindow&&defaultAccount"), ["pw"]="******", ["time"]=getCurrTime(), ["userid"]=CurUserId, ["token"]=data.token, 
                                ["tokenExpire"]=data.tokenExpire, ["isBindMobile"]=data.isBindMobile, ["setted_quest"]=data.setted_quest, ["session_key"]=data.session_key}
        OldSaveData["curAccount"] = "-1"
        CurSelectIDKey = "-1"
        CurId = "-1"
        CurToken = data.token
    else
        --是普通账号 保存到本地
        if data.firstlogin == nil then
            OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime(), ["token"]=data.token, ["tokenExpire"]=data.tokenExpire, 
                                        ["isBindMobile"]=data.isBindMobile, ["userid"]=data.userid, ["setted_quest"]=data.setted_quest, ["session_key"]=data.session_key, ["type"]=data.type, ["firstlogin"]=false}
            OldSaveData["curAccount"] = tostring(CurId)
        else
            OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime(), ["token"]=data.token, ["tokenExpire"]=data.tokenExpire, 
                                        ["isBindMobile"]=data.isBindMobile, ["userid"]=data.userid, ["setted_quest"]=data.setted_quest, ["session_key"]=data.session_key, ["type"]=data.type, ["firstlogin"]=false}
            OldSaveData["curAccount"] = tostring(CurId)
        end
    end
    -- 保存到本地
    SaveIDInDocuments()
end

--保存大区到本地
function SaveAreaData()
    if (OldSaveAreaData == nil) then
        OldSaveAreaData = {}
    end
    --大区数据
    OldSaveAreaData[tostring( CurArea.zoneId )] = CurArea
    --存入时间
    OldSaveAreaData[tostring( CurArea.zoneId )].time = getCurrTime()
    OldSaveData.areaData = OldSaveAreaData
    --存入本地
    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end

--显示账号历史列表
function ShowChangeIDView()
    AddIDToList()
end

--历史账号 添加到小list
function AddIDToList()
    local listBgWidth = 349
    local listBgHeight = 35
    local gapX = 0
    local gapY = 10
    local listRowY = 0
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1
    IdListView:deleteAllSubView()
    local arr = ChangeArrData(OldSaveIDData)
    table.sort(arr, SortByTime)
    local i = 1
    local j = 1
    local len = #arr
    for k=1, len do
        AddOneID(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].key, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX
        j = j + 1
        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
    end
    IdListView:setSize(IdListView:getWidth(), IdListView:getHeight())
end
--转换成数组格式
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do
            arr[index] = value
            arr[index].key = key
            index = index + 1
        end
    end
    return arr
end
function SortByTime(a, b)
    return a.time > b.time
end
function SortByZoneId(a, b)
    return a.zoneId > b.zoneId
end
--添加一个id到list （历史账号列表）
function AddOneID( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)
    --  local AlignCenter = 2
    local fontType = "Default-24"
    local levelFontSize = 24
    local levelFontColor = "ffffffff"
    local heroItemWidth = 105
    local heroItemHeight = 105
    local heroIconOffX = 7
    local heroIconOffY = 40
    local baseview = AddView( IdListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (key == nil) then
        return
    end
    AddLabelView(baseview, "levelLabel", 0, 2, listBgWidth, listBgHeight, AlignCenter, fontType, levelFontSize, levelFontColor, false, data.id)
    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnIDItemClick")
    btn:setDefaultClick(false)
end
--点击列表中历史id
function OnIDItemClick(btn)
    local key = btn:getTag()
    CurSelectIDKey = key
    if (CurSelectIDKey == "-1") then
        CurUserId = OldSaveIDData[tostring(CurSelectIDKey)].userid
        CurToken = OldSaveIDData[tostring(CurSelectIDKey)].token
    end
    XCLOG("OnIDItemClick  CurSelectIDKey :  " .. CurSelectIDKey)
    CurId = CurSelectIDKey
    CurPassWord = OldSaveIDData[tostring(CurSelectIDKey)].pw
    --填入登录页账号和密码
    RefreshLoginView(CurSelectIDKey, CurPassWord)
    AllIdView:setHide(true)
end
--添加大区 到 list
function AddAreaToList()
    local listBgWidth = 242
    local listBgHeight = 58
    local gapX = 50
    local gapY = 10
    local listRowY = 0
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 2
    AreaScrollView:deleteAllSubView()
    local arr = nil
    local fontType = "Default-24"
    local titleFontSize = 24
    local fontColor = "ffffffff"
    local i = 1
    local j = 1
    local len = nil
    if (OldSaveAreaData ~= nil) then
        --添加历史大区 到 list
        XCLOG("OldSaveAreaData  json ： " .. json4lua_encode(OldSaveAreaData))
        arr = ChangeArrData(OldSaveAreaData)
        table.sort(arr, SortByTime)
        if IsYNMKHPlatformChannel() then
            AddImageView(AreaScrollView, "title1", 66, 0,  463,  91, false, false, false, "png/ui/windows/LoginWindow/login_title_bg.png", true)
            AddLabelView(AreaScrollView, "titleLabel1", 66, 0, 463, 91, AlignCenter, "", 26, "ffffffff", false, GetMultiLang("ml_LoginWindow&&lastLogin"))
            listRowY = listRowY + 130
        else
            AddImageView(AreaScrollView, "title1", 0, 0,  596,  58, false, false, false, "png/ui/windows/LoginWindow/login_title_bg.png", true)
            AddLabelView(AreaScrollView, "titleLabel1", 0, 0, 596, 58, AlignCenter, "", 26, "ffbea68e", false, GetMultiLang("ml_LoginWindow&&lastLogin"))
            listRowY = listRowY + 100
        end
        
        len = #arr
        for k=1, len do
            AddOneArea(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].zoneId, arr[k])
            itemOffsetX = itemOffsetX + listBgWidth + gapX
            j = j + 1
            if (j > xNum) then
                itemOffsetX = 40
                listRowY = listRowY + listBgHeight + gapY
                j = 1
                i = i + 1
            end
        end
    end
    if (len ~= nil and len % 2 ~= 0) then
        itemOffsetX = 40
        listRowY = listRowY + listBgHeight + gapY
    end
    --添加现有大区 到 list
    arr = ChangeArrData(AreaData)
    XCLOG("arr  areada  : " .. json4lua_encode(arr))
    --改成以开服时间排序
    table.sort(arr, SortByOpenZoneTime)
    if IsYNMKHPlatformChannel() then
        AddImageView(AreaScrollView, "title1", 66, listRowY + 20,  463,  91, false, false, false, "png/ui/windows/LoginWindow/login_title_bg.png", true)
        AddLabelView(AreaScrollView, "titleLabel1", 66, listRowY + 20, 463, 91, AlignCenter, "", 26, "ffffffff", false, GetMultiLang("ml_LoginWindow&&allZone"))
        listRowY = listRowY + 130
    else
        AddImageView(AreaScrollView, "title1", 0, listRowY + 20,  596,  58, false, false, false, "png/ui/windows/LoginWindow/login_title_bg.png", true)
        AddLabelView(AreaScrollView, "titleLabel1", 0, listRowY + 20, 596, 58, AlignCenter, "", 26, "ffbea68e", false, GetMultiLang("ml_LoginWindow&&allZone"))
        listRowY = listRowY + 100
    end
    i = 1
    j = 1
    len = #arr
    for k=1, len - HideZoneNum do
        -- AddOneArea(listRowY, itemOffsetX, listBgWidth, listBgHeight)
        AddOneArea(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].zoneId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX
        j = j + 1
        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
    end
    AreaScrollView:setSize(AreaScrollView:getWidth(), AreaScrollView:getHeight())
end
function SortByOpenZoneTime( a , b )
    return a.openTime > b.openTime
end
--添加一个大区到list
function AddOneArea( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)
    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"
    local heroItemWidth = 105
    local heroItemHeight = 105
    local heroIconOffX = 7
    local heroIconOffY = 40
    local baseview = AddView( AreaScrollView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/windows/LoginWindow/zone_bg.png", true)
    if (key == nil) then
        return
    end
    local text = ""
    if IsYNPlatformChannel() then
        text = GetMultiLang("ml_LoginWindow&&zone3") .. data.zoneId .. " " ..  data.name
    else
        text = data.name .. "(" .. (data.zoneId - HideZoneNum) .. GetMultiLang("ml_LoginWindow&&zone3") .. ")"
    end
    AddLabelView(baseview, "areaLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, fontType, levelFontSize, levelFontColor, false, text)
    local zoneIconUrl = ""
    if (data.zoneId == MaxZoneId and MaxZoneId ~= 1) then
        zoneIconUrl = "png/ui/windows/LoginWindow/new_icon.png"
    else
        zoneIconUrl = "png/ui/windows/LoginWindow/hot_icon.png"
    end
    AddImageView(baseview, "newIcon", -29, 0,  58,  58, false, false, false, zoneIconUrl, true)
    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnAreaItemClick")
    btn:setDefaultClick(false)
end
--点击列表中 历史大区
function OnAreaItemClick(btn)
    local key = tostring(btn:getTag())
    CurArea = AreaData[key]
    --刷新'进入游戏'界面 大区label
    if IsYNPlatformChannel() then
        EnterGameZoneLabel:setText(GetMultiLang("ml_LoginWindow&&zone3") .. CurArea.zoneId .. " " .. CurArea.name)
    else
        if CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_CN_M50 or CurChannelID == CHANNEL_ANDROID_CN_M50 then
            EnterGameZoneLabel:setText("S" .. (CurArea.zoneId - HideZoneNum) .. " " .. CurArea.name)
        else
            EnterGameZoneLabel:setText((CurArea.zoneId - HideZoneNum) .. GetMultiLang("ml_LoginWindow&&zone3") .. " " .. CurArea.name)
        end
    end
    if IsInChinaJHHYPlatForm() == true then
        RecordGameRoleInfo("", "", "", CurArea.zoneId, CurArea.name, 1)
    end
    IdManagerView:setHide(true)
    EnterGameView:setHide(false)
end
--选中英雄 调用接口
function OnSelectHero(btn)
    local tag = btn:getTag()
    local id = RealId[SelectHeroIndex]
    MainWindow2:setEnable(false)
    local DataTable = {}
    DataTable[1] = "User.pickInitCard"
    DataTable[2] = {id}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG("Json For Send paraTableJsonStr .... " .. tostring(paraTableJsonStr))
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSelectHeroEnd", 1)
end
--选英雄左移
function LeftMove()
    RoleChangePosition(true)
end
--选英雄右移
function RightMove()
    RoleChangePosition()
end
--选英雄 接口回调
HeroPickedSoundID = 0
function DoRealJobPlayHeroPickedSound()
    PlaySoundEffect(HeroPickedSoundID, false)
end
function OnSelectHeroEnd(msgid, is)
    HeroPickedSoundID = LoadSoundEffect("audio/SoundEffect/hero_picked.mp3")
    MainWindow:setDelayEvent(0.3, "DoRealJobPlayHeroPickedSound", 0)
	ToggleButtonClickSound(true)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "str _: " .. str )
    if (ec == 0) then
        --统计数据
        sendBuiltInStatEvent(22002)
        TDStatOnCustomEvent(TD_EVENT_CREATE_HERO)
        --loaduser
        loadUserArchive()
    else
        ShowErrorCodeMessage(ec)
        --ShowMessage(MainWindow, "tip", nil, "选择主角失败", nil, nil, nil, nil, false)
    end
    MainWindow2:setEnable(true)
end

--绑定账号
function OnResetIDClick()
    local userId = ResetIDEditor:getText()
    local pw1 = ResetPassWordEditor:getText()
    local pw2 = ResetCheckPassWordEditor:getText()

    local a, num = string.gsub(userId, "%W", ".")
    --账号位数不对
    if (string.len(userId) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&inputTip"), nil, nil, nil, nil, false)
        return
    end
    local firstWord = string.sub(userId, 1, 1)
    a, num = string.gsub(firstWord, "%A", ".")
    --数字不能开头
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerIdTip"), nil, nil, nil, nil, false)
        return
    end
    a, num = string.gsub(pw1, "%W", ".")
    --密码位数不对
    if (string.len(pw1) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end
    --两次输入密码不一致
    if (pw1 ~= pw2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end
    ResetIDStart(userId, pw1)
end
--调用绑定账号接口
function ResetIDStart(userId, pw)
    CurId = userId
    CurPassWord = pw
    XCLOG( "ResetIDStart MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    local dataStr = "\"userid\":\"" .. CurUserId .. "\",\"username\":\"" .. userId .. "\",\"passwd\":\"" .. pw .. "\",\"token\":\"" .. tostring(CurToken) .. "\""
    local interface = "user_edituser.php"
    XCLOG("ResetIDStart   dataStr ： " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "ResetIDEnd", 1)
end

--绑定账号接口回调
function ResetIDEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "str : " .. str )
    XCLOG("ec : " .. ec)
    if (ec == 0) then
        OldSaveIDData["-1"] = nil
        local data = json4lua_decode(str)
        --保存账号数据到本地
        if (OldSaveIDData == nil) then
            OldSaveIDData = {}
        end
        OldSaveIDData[CurId] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime(), ["token"]=data.token, ["tokenExpire"]=data.tokenExpire, ["isBindMobile"]=false, ["userid"]=data.userid}
        SaveIDInDocuments()
        CurSelectIDKey = CurId
        -- （默认选中上次登录大区 和 账号）
        InitSelectID()
        --点击回到主页
        OnBackMainBtnClick()
        --填入登录页账号和密码
        RefreshLoginView(CurId, CurPassWord)
        --刷新 ‘进入游戏’界面 填入账号
        RefreshEnterGameView(CurId)
    elseif (ec == (410 + 10000) or ec == 1002) then
        --错误信息
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerErr1"), nil, nil, nil, nil, false)
    elseif (ec == (480 + 10000)) then
        --错误信息
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&registerErr1"), nil, nil, nil, nil, false)
    end
    MainWindow:setEnable(true)
end
--保存账号数据到本地
function SaveIDInDocuments()
    OldSaveData.idData = OldSaveIDData
    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end
--保存统计数据 到本地
function SaveDevDataInDocuments(key, value)
    if (OldSaveData.devData == nil) then
        OldSaveData.devData = {}
    end
    OldSaveData.devData[key] = value
    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end

--闪烁 ｀进入游戏｀图标
function EnterGameIconShow(  )
    if (IconPlayFlag == true) then
        return
    end
    EnterGameIcon:setHide(false)
    IconPlayFlag = true
    EnterGameIconPlayShow()
end
--闪烁 ｀进入游戏｀图标
function EnterGameIconHide(stopFlag)
    if (stopFlag == true) then
        IconPlayFlag = false
    end
end
--闪烁 ｀进入游戏｀图标
function EnterGameIconPlayShow()
    if (IconPlayFlag == false) then return end
    EnterGameIcon:setAlphaTrans(255, 0, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEIN, 1.2, 1, "", "", "EnterGameIconPlayHide", 0)
end
--闪烁 ｀进入游戏｀图标
function EnterGameIconPlayHide()
    if (IconPlayFlag == false) then return end
    EnterGameIcon:setAlphaTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1.2, 0, "", "", "EnterGameIconPlayShow", 0)
end

--清空登录标记
function LoginOutStart()
end

--初始化 选人物大图 位置
function InitSelectHeroView()
    InitButtonTimer()
    if AllSelectCardId[1] ~= nil then
        SetHeroImage( GetBaseCardName(AllSelectCardId[1]), RoleImgs[1], RoleViews[1], RoleImgOffXY[1] )
    end
    if AllSelectCardId[2] ~= nil then
        SetHeroImage( GetBaseCardName(AllSelectCardId[2]), RoleImgs[2], RoleViews[2], RoleImgOffXY[2] )
    end
    if AllSelectCardId[3] ~= nil then
        SetHeroImage( GetBaseCardName(AllSelectCardId[3]), RoleImgs[3], RoleViews[3], RoleImgOffXY[3] )
    end
    UpdateHeroPosition(nil, CurHero1Angle)
    HeroMoveEnd()
end
--获取卡牌名称
function GetBaseCardName(cardId)
    local cardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardId);
    if cardXMLInfoStr==nil or cardXMLInfoStr=="" then
        return nil;
    end
    local cardXMLInfo = json4lua_decode( cardXMLInfoStr );
    return cardXMLInfo.resID
end
--选人界面 设置角色图片
function SetHeroImage( HeroName , img, view, toSaveXYData)
    XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. tostring(kPortraitTypeRoleProfile) .. ".png"
    thisGroup:RetainDynamicImage(ImageSrc)
    local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        img:setSize( ImageInfo.width/1.5, ImageInfo.height/1.5 )
        view:setPosition( (ImageInfo.x_offset)/4, (ImageInfo.y_offset-140)/4)
        img:setDynamicImage(ImageSrc)
        --偏移
        toSaveXYData.offX = ImageInfo.x_offset/1.5 --(- 95)
        toSaveXYData.offY = ImageInfo.y_offset/1.5 --(- 170)
    end
end
--选人旋转
function RoleChangePosition(leftFlag)
    if (HeroMoveFlag == true) then
        return
    end
    HeroMoveStart(leftFlag)
end
--选人移动
function HeroMoveStart(leftFlag)
    if (CurHero1Angle > 360) then
        CurHero1Angle = CurHero1Angle - 360
    elseif (CurHero1Angle < 0) then
        CurHero1Angle = 360 + CurHero1Angle
    end
    HeroMoveFlag = true
    HideBgHero()

    local addAngle = 0
    local heroCount = #AllSelectCardId
    if (leftFlag) then
        addAngle = 360/heroCount
        SelectHeroIndex = SelectHeroIndex - 1
    else
        addAngle = -360/heroCount
        SelectHeroIndex = SelectHeroIndex + 1
    end
    if (SelectHeroIndex > heroCount) then
        SelectHeroIndex = 1
    elseif (SelectHeroIndex < 1) then
        SelectHeroIndex = heroCount
    end
    RoleViews[1]:setValueTrans(CurHero1Angle, CurHero1Angle+addAngle, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "UpdateHeroPosition", "HeroMoveEnd", 1)
    local cardId = AllSelectCardId[SelectHeroIndex]
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local heroBaseData = json4lua_decode( json )
end
--选人 更新角色位置
function UpdateHeroPosition(t, num, ud)
    local selectCount = #AllSelectCardId
    local deltaAngle = 360/selectCount
    local tmpAngle = 0
    if selectCount == 2 then
        tmpAngle = -30
    else
        tmpAngle = 0
    end
    
    local x = 0
    local y = 0
    local tmpY = nil
    RoleViews[1]:setHide(true)
    RoleViews[2]:setHide(true)
    RoleViews[3]:setHide(true)
    for i=1, selectCount do
        x = 240 * math.cos(math.rad(num+tmpAngle)) ;
        y = 10 * math.sin(math.rad(num+tmpAngle)) - 100;
        -- if selectCount == 2 then
        --     x = x + 80
        -- end

        XCLOG("UpdateHeroPosition X .... " .. x)
        XCLOG("UpdateHeroPosition Y .... " .. y)

        tmpAngle = tmpAngle + deltaAngle
        RoleViews[i]:setPosition(x, y)
        RoleViews[i]:setZIndex(y)

        tmpY = RoleViews[i]:getY()
        scale = 20 / (-tmpY - 70)
        RoleViews[i]:setHide(false)
        RoleViews[i]:setRenderScale(scale)
        RoleViews[i]:enableBrightnessDecay(scale)
        RoleImgs[i]:setX((RoleImgOffXY[i].offX)-225)
        RoleImgs[i]:setY((RoleImgOffXY[i].offY)-225)
    end
    RoleCenterView:sortByZIndex()
    CurHero1Angle = num
end
--选人 移动结束
function HeroMoveEnd()
    HeroMoveFlag = false
    SetHeroInfo()
end
--选人界面 设置当前角色信息
function SetHeroInfo()
    local cardId = AllSelectCardId[SelectHeroIndex]
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local heroBaseData = json4lua_decode( json )
    local heroType = CARD_ELEMENT_DICT[heroBaseData.elementAttr]
    HeroTypeIcon:deleteAllSubView()
    AddImageView(HeroTypeIcon, "Icon", 0, 0, 40, 40, false, false, false, "png/ui/icons/element_" .. heroType .. ".png", true)
    HeroName:setText(heroBaseData.name)
    Description:setText(HeroDesc[SelectHeroIndex])
    ConfigProfileDes(heroBaseData.resID)
    ShowBgHero(heroBaseData)
end
--设置当前角色名称 描述等
function ConfigProfileDes(resId)
    local ProfileData = GetProfileData(resId)
    if ProfileData ~= nil then
        local nameIconUrl = "png/ui/roleInfo/" .. ProfileData.charNameFile
        local desIconUrl = "png/ui/roleInfo/" .. ProfileData.charDescFile
        thisGroup:RetainDynamicImage(nameIconUrl)
        thisGroup:RetainDynamicImage(desIconUrl)
        HeroNameIcon:setDynamicImage(nameIconUrl)
        HeroDesIcon:setDynamicImage(desIconUrl)
        HeroNameIcon:setSize(ProfileData.charNameWidth, ProfileData.charNameHeight)
        HeroDesIcon:setSize(ProfileData.charDescWidth, ProfileData.charDescHeight)
        -- HeroDesIcon:setY((sh-ProfileData.charDescHeight) / 2-100)
        if IsHideCardDesc() == true or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            HeroDesIcon:setHide(true)
        end
    end
end
--选人界面 设置大图
function SetBigHeroImage( HeroName , img)
    XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. tostring(kPortraitTypeRoleProfile) .. ".png"   -- 2.png  3.png 4.png
    thisGroup:RetainDynamicImage(ImageSrc)
    local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        img:setSize( ImageInfo.width*1.7, ImageInfo.height*1.7 )
        img:setPosition( (ImageInfo.x_offset-200), (ImageInfo.y_offset)-260 )
        img:setDynamicImage(ImageSrc)
    end
end
--登录界面  显示特效
function ShowBgHero(heroBaseData)
    Addeffect(EffectView, SELECT_HERO_EFFECT[heroBaseData.elementAttr], -1, "effect", "EquipUpEffectEnd", false, 400, 520, 0.9)
    RoleEffectView[SelectHeroIndex]:setHide(false)
end
--登录界面 隐藏特效
function HideBgHero()
    EffectView:deleteAllSubView()
    RoleEffectView[SelectHeroIndex]:setHide(true)
end
--添加特效小工具
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale, TmpScaleX, TmpScaleY)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end
    if (TmpScale ~= nil) then
        SubContainer = AddView(TmpContainer, tag, -420*TmpScale, -320*TmpScale, 840, 960, true, false)
    else
        SubContainer = AddView(TmpContainer, tag, -420, -320, 840, 960, true, false)
    end
    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    elseif (TmpScaleX ~= nil) then
        SubContainer:setRenderScaleX(TmpScaleX)
        SubContainer:setRenderScaleY(TmpScaleY)
    else
        SubContainer:setRenderScale(1)
    end
    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(420 + offX, 320 + offY)
    else
        TmpParticle:setPosition(420, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)
    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
    return TmpParticle
end

--获取最新大区
function GetMaxZoneId()
    for key, value in pairs(AreaData) do
        if (value.zoneId > MaxZoneId) then
            MaxZoneId = value.zoneId
        end
    end
end
--调用起名字面板
function CreateName()
    XCLOG("CreateName .... 1")
	MainWindow:setDelayEvent(1.5, "DelayedVocalPlay", 0)  -- 延迟播放 取名字  和选择英雄之后的音效避开
    local group = UI:FindGroup("CreateNameWindow")
    if group == nil then
        group = UI:LoadFromXml("ui/CreateNameWindow.xml")
    end
    group:setHide(false)
    thisGroup:setHide(true)
    XCLOG("CreateName .... 2")
end
function DelayedVocalPlay()
	PlayVoicePrompt(1, 5, MainWindow) -- 取名字
end
--获取绑定手机 验证码
function OnVerifyBtnClick()
    local phoneNum = PhoneEditor:getText()
    local a, num = string.gsub(phoneNum, "%D", ".")
    --格式不对
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end
    --字数不对
    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end
    --接口调用
    local dataStr = "\"userid\":\"" .. LoginData.userid .. "\",\"username\":\"" .. CurId .. "\",\"token\":\"" .. LoginData.token .. "\",\"mobile\":\"" .. phoneNum ..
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
    MainWindow:setEnable(true)
    if (ec == 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip1"), nil, nil, nil, nil, false)
    elseif (ec == (570 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip2"), nil, nil, nil, nil, false)
    elseif (ec == (560 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&verifyErr2"), nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip7"), nil, nil, nil, nil, false)
    end
end
--输入验证码 绑定手机
function OnBingdingPhoneBtnClick()
    local phoneNum = PhoneEditor:getText()
    local verifyCode = VerifyEditor:getText()
    local a, num = string.gsub(phoneNum, "%D", ".")
    --格式不对
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end
    --号码字数不对
    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end
    --验证码字数不对
    if (string.len(verifyCode) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyNull"), nil, nil, nil, nil, false)
        return
    end
    --调用接口
    local dataStr = "\"userid\":\"" .. LoginData.userid .. "\",\"username\":\"" .. CurId .. "\",\"token\":\"" .. LoginData.token .. "\",\"mobile\":\"" .. phoneNum ..
                     "\",\"verifyCode\":\"" .. verifyCode .. "\",\"act\":\"verifymobile\""
    XCLOG(" IN OnBingdingPhoneBtnClick .. dataStr:" .. dataStr)
    local interface = "bind_mobile.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnBingdingPhoneBtnClickEnd", 1)
end
--绑定手机 回调
function OnBingdingPhoneBtnClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    MainWindow:setEnable(true)
    if (ec == 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&bingDingSuccess"), nil, nil, nil, nil, false)
        --点击回到主页
        OnBackMainBtnClick()
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&bingDingFail"), nil, nil, nil, nil, false)
    end
end

--获取找回密码验证码
function OnGetPwVerifyClick()
    local userName = LoginIDEditor:getText()
    local phoneNum = GetPwEditor2:getText()
    --账号不能为空
    if (string.len(userName) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&accountNull"), nil, nil, nil, nil, false)
        return
    end
    --手机不能为空
    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end
    --手机格式不对
    local a, num = string.gsub(phoneNum, "%D", ".")
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end
    XCLOG("OnGetPwVerifyClick MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    --调用接口
    local dataStr = "\"username\":\"" .. userName .. "\",\"mobile\":\"" .. phoneNum .. "\",\"act\":\"verify\""
    XCLOG(" IN OnGetPwVerifyClick .. dataStr:" .. dataStr)
    local interface = "bind_mobile.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnGetPwVerifyClickEnd", 1)

end

--获取找回密码验证码 回调
function OnGetPwVerifyClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnGetPwVerifyClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    MainWindow:setEnable(true)
    if (ec == 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip1"), nil, nil, nil, nil, false)
    elseif (ec == (440 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip3"), nil, nil, nil, nil, false)
    elseif (ec == (490 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip4"), nil, nil, nil, nil, false)
    elseif (ec == (520 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&verifyErr3"), nil, nil, nil, nil, false)
    elseif (ec == (560 + 10000)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&verifyErr2"), nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyTip7"), nil, nil, nil, nil, false)
    end
end
--点击获得密码
function OnGetNewPwBtnClick1(  )
    HideIdManagerAllView()
    SetNewPasswordView:setHide(false)
end
--设置新密码
function OnSetNewPasswordClick()
    if (CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU 
        or CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI or CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2) then
        OnSetNewPasswordByMIBAO()
        return
    end
    local userName = LoginIDEditor:getText()
    local phoneNum = GetPwEditor2:getText()
    local verifyCode = GetPwEditor3:getText()
    local newpasswd = GetPwEditor4:getText()
    local newpasswd2 = GetPwEditor5:getText()
    --字数不对
    if (string.len(userName) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&accountNull"), nil, nil, nil, nil, false)
        return
    end
    --字数不对
    if (string.len(phoneNum) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
        return
    end
    --字数不对
    if (string.len(verifyCode) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&verifyNull"), nil, nil, nil, nil, false)
        return
    end
    --字数不对
    if (string.len(newpasswd) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end
    --手机格式不对
    local a, num = string.gsub(phoneNum, "%D", ".")
    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
        return
    end
    local a, num = string.gsub(newpasswd, "%W", ".")
    --字数不对
    if (string.len(newpasswd) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end
    --两次密码不一致
    if (newpasswd ~= newpasswd2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end
    XCLOG( "OnSetNewPasswordClick MainWindow:setEnable(false)")
    MainWindow:setEnable(false)
    local dataStr = "\"username\":\"" .. userName .. "\",\"mobile\":\"" .. phoneNum .. "\",\"verifyCode\":\"" .. verifyCode ..
                    "\",\"newpasswd\":\"" .. newpasswd .."\",\"act\":\"forgetpassword\""
    XCLOG(" IN OnSetNewPasswordClick .. dataStr:" .. dataStr)
    local interface = "bind_mobile.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnSetNewPasswordClickEnd", 1)
end


function OnSMLegendSetNewPasswordClick()
    local userName = LoginIDEditor:getText()
    local newpasswd = MKHGetPwEditor4:getText()
    local newpasswd2 = MKHGetPwEditor5:getText()
    local oldpasswd = MKHGetPwEditor6:getText()
    
    if (CurAccountType ~= "EZGame") then
        ShowMessage(MainWindow, "tip", nil, "Cannot reset facebook password.", nil, nil, nil, nil, false)
        return
    end


    --字数不对
    if (string.len(newpasswd) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end
    
    local a, num = string.gsub(newpasswd, "%W", ".")
    --字数不对
    if (string.len(newpasswd) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end
    --两次密码不一致
    if (newpasswd ~= newpasswd2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end

    MainWindow:setEnable(false)

    
    local dataStr = "\"userid\":\"" .. tostring(CurLoginEndData.userid) .. "\",\"username\":\"" .. tostring(userName) .. "\",\"session_key\":\""
                     .. tostring(CurLoginEndData.session_key) .. "\",\"passwd\":\"" .. tostring(oldpasswd)
                     .. "\",\"newpasswd\":\"" .. tostring(newpasswd) .. "\""

    XCLOG(" IN OnSMLegendSetNewPasswordClick .. dataStr:" .. dataStr)
    local interface = "change_password.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnSMLegendSetNewPasswordClickEnd", 1)    
end

function OnSMLegendSetNewPasswordClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnSetNewPasswordClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    MainWindow:setEnable(true)
    if (ec == 0) then
        local data = json4lua_decode(str)
        if (OldSaveIDData == nil) then
            OldSaveIDData = {}
        end
        local userName = LoginIDEditor:getText()
        local newpasswd = GetPwEditor4:getText()
        OldSaveIDData[userName] = {["id"]=userName, ["pw"]=newpasswd, ["time"]=getCurrTime(), ["token"]=data.token, ["tokenExpire"]=data.tokenExpire, ["isBindMobile"]=true, ["userid"]=data.userid}
        --保存账号数据到本地
        SaveIDInDocuments()
        --填入登录页账号和密码
        RefreshLoginView(userName, newpasswd)

        ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), nil, nil, nil, nil, false)

        MKHSetNewPasswordView:setHide(true)
        thisGroup:setHide(true)
        XCLOG( "OnSMLegendSetNewPasswordClickEnd ...")
        SMLegendSpecialResetPasswordFlag = false
        sendEvent( EVENT_SMLEGEND_SET_PASSWORD_BACK, nil, "SetupWindow" )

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

--设置新密码回调
function OnSetNewPasswordClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnSetNewPasswordClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    MainWindow:setEnable(true)
    if (ec == 0) then
        local data = json4lua_decode(str)
        if (OldSaveIDData == nil) then
            OldSaveIDData = {}
        end
        local userName = LoginIDEditor:getText()
        local newpasswd = GetPwEditor4:getText()
        OldSaveIDData[userName] = {["id"]=userName, ["pw"]=newpasswd, ["time"]=getCurrTime(), ["token"]=data.token, ["tokenExpire"]=data.tokenExpire, ["isBindMobile"]=true, ["userid"]=data.userid}
        --保存账号数据到本地
        SaveIDInDocuments()
        --填入登录页账号和密码
        RefreshLoginView(userName, newpasswd)
        --点击回到主页
        OnBackMainBtnClick()

        ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), nil, nil, nil, nil, false)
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


--设置新密码
function OnMKHSetNewPasswordClick()
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        OnSMLegendSetNewPasswordClick()
        return 
    end
    local newpasswd = MKHGetPwEditor4:getText()
    local newpasswd2 = MKHGetPwEditor5:getText()
    local oldpasswd = MKHGetPwEditor6:getText()
    --字数不对
    if (string.len(newpasswd) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end
    local a, num = string.gsub(newpasswd, "%W", ".")
    --字数不对
    if (string.len(newpasswd) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end
    --两次密码不一致
    if (newpasswd ~= newpasswd2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end
    MainWindow:setEnable(false)
    local vn_ts = getCurrTime() * 1000
    local md5Str = CurLoginEndData.uuid..oldpasswd..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
    local dataStr = "\"password\":\"" .. newpasswd .. "\",\"re_password\":\"" .. newpasswd2 .. "\",\"old_password\":\"" .. oldpasswd .."\",\"uuid\":\"" .. 
        CurLoginEndData.uuid .."\",\"client_id\":\"" .. YNMKH_Client_ID .."\",\"sign\":\"" .. GetMD5(md5Str) .."\",\"vn_ts\":\"" .. vn_ts .."\""
    XCLOG(" IN OnSetNewPasswordClick .. dataStr:" .. dataStr)
    local interface = "changepassword"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnMKHSetNewPasswordClickEnd", 1)
end

--设置新密码回调
function OnMKHSetNewPasswordClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    local message = is:readUTF8()
    XCLOG( "OnSetNewPasswordClickEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    MainWindow:setEnable(true)
    if (ec == 0) then
        local data = json4lua_decode(str)
        if (OldSaveIDData == nil) then
            OldSaveIDData = {}
        end
        local userName = CurId
        local newpasswd = MKHGetPwEditor4:getText()
        OldSaveIDData[userName] = {["id"]=userName, ["pw"]=newpasswd, ["time"]=getCurrTime(), ["token"]=CurLoginEndData.access_token, ["tokenExpire"]="", ["isBindMobile"]=true, ["userid"]=userName}
        --保存账号数据到本地
        SaveIDInDocuments()
        --填入登录页账号和密码
        RefreshLoginView(userName, newpasswd)
        --点击回到主页
        OnBackMainBtnClick()
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    end
end

CurZeroTime = 0
LoginDayNeedSaveData = {}
LoginDayNeedSaveData["1"] = 1
LoginDayNeedSaveData["2"] = 2
LoginDayNeedSaveData["3"] = 3
LoginDayNeedSaveData["7"] = 7
LoginDayNeedSaveData["15"] = 15
LoginDayNeedSaveData["30"] = 30
--发送设备统计
function SendDevData()
    if (OldSaveDevData == nil) then
        OldSaveDevData = {}
    end
    local curServerTime = DataCenterGetServerTime()
    CurZeroTime = getCustomizedDayStartTimeStampUTC8( curServerTime)
    XCLOG("CurZeroTime : " .. CurZeroTime)

    XCLOG("OldSaveDevData.act_dev : " .. tostring(OldSaveDevData.act_dev))
    if (OldSaveDevData.act_dev == nil) then
        --首次安装
        OldSaveDevData.act_dev = CurZeroTime
        SendActDev()
    end
    XCLOG("OldSaveDevData.dau_user : " .. tostring(OldSaveDevData.dau_user))
    if (OldSaveDevData.dau_user == nil or OldSaveDevData.dau_user ~= CurZeroTime) then
        --每日首次登陆
        OldSaveDevData.dau_user = CurZeroTime
        SendDauUser()
    end

    local dayNum = math.floor((CurZeroTime - OldSaveDevData.act_dev) / 86400) + 1
    local dayNumStr = tostring(dayNum)
    XCLOG("dayNumStr : " .. tostring(dayNumStr))
    XCLOG("LoginDayNeedSaveData[dayNumStr] : " .. tostring(LoginDayNeedSaveData[dayNumStr]))
    XCLOG("OldSaveDevData.dev_ren : " .. tostring(OldSaveDevData.dev_ren))
    if (LoginDayNeedSaveData[dayNumStr] ~= nil and OldSaveDevData.dev_ren ~= dayNumStr) then
        --距首次登陆 固定的几天是否有登录
        OldSaveDevData.dev_ren = dayNumStr
        SendDevRen()
    end
    XCLOG("LoginDayNeedSaveData[dayNumStr] : " .. tostring(LoginDayNeedSaveData[dayNumStr]))
   XCLOG("OldSaveDevData.dev_ren_row : " .. tostring(OldSaveDevData.dev_ren_row))
    if (LoginDayNeedSaveData[dayNumStr] ~= nil and OldSaveDevData.dev_ren_row == tostring(dayNum - 1) or OldSaveDevData.dev_ren_row == nil) then
        --连续登录
        OldSaveDevData.dev_ren_row = dayNumStr
        SendDevRenRow()
    end
end

--发送统计数据 act_dev
function SendActDev()

    local dataStr = "dev_act|act_dev"
    XCLOG("SendActDev  dataStr : " .. dataStr)
    sendBuiltInStatEvent(dataStr)
    SaveDevDataInDocuments("act_dev", OldSaveDevData.act_dev)
end
--统计数据回调 act_dev
function SendActDevEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "SendActDevEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    if (ec == 0) then
        SaveDevDataInDocuments("act_dev", OldSaveDevData.act_dev)
    else
        --ShowErrorCodeMessage(ec)
    end
end
--发送统计数据 dau_user
function SendDauUser()
    local dataStr = "dev_act|dau_user"
    XCLOG("SendDauUser  dataStr : " .. dataStr)
    sendBuiltInStatEvent(dataStr)
    SaveDevDataInDocuments("dau_user", OldSaveDevData.dau_user)

end
--统计数据回调 dau_user
function SendDauUserEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "SendDauUserEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    if (ec == 0) then
        SaveDevDataInDocuments("dau_user", OldSaveDevData.dau_user)
    else
        --ShowErrorCodeMessage(ec)
    end
end
--发送统计数据 dev_ren
function SendDevRen()
    local dataStr = "dev_ren|" .. OldSaveDevData.dev_ren
    XCLOG("SendDevRen  dataStr : " .. dataStr)
    sendBuiltInStatEvent(dataStr)
    SaveDevDataInDocuments("dev_ren", OldSaveDevData.dev_ren)
end

--统计数据回调 dev_ren
function SendDevRenEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "SendDevRenEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    if (ec == 0) then
        SaveDevDataInDocuments("dev_ren", OldSaveDevData.dev_ren)
    else
        --ShowErrorCodeMessage(ec)
    end
end

--发送统计数据 dev_ren_row
function SendDevRenRow()
    local dataStr = "dev_ren_row|" .. OldSaveDevData.dev_ren_row
    XCLOG("SendDevRenRow  dataStr : " .. dataStr)
    sendBuiltInStatEvent(dataStr)
    SaveDevDataInDocuments("dev_ren_row", OldSaveDevData.dev_ren_row)
end

--统计数据回调 dev_ren_row
function SendDevRenRowEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "SendDevRenRowEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    if (ec == 0) then
        SaveDevDataInDocuments("dev_ren_row", OldSaveDevData.dev_ren_row)
    else
        --ShowErrorCodeMessage(ec)
    end
end

--点击历史账号 下拉箭头
function OnAccountListBtnClick(  )
    if (AllIdView:isHide()) then
        ShowChangeIDView()
        AllIdView:setHide(false)
    else
        AllIdView:setHide(true)
    end
end

--去注册
function ToRegisterView()
    if IsYNMKHPlatformChannel() then
        MKHIdLoginView:setHide(true)
        MKHRegisterView:setHide(false)
        MKHIDEditor:editorClear()
        MKHPassWordEditor:editorClear()
        MKHCheckPassWordEditor:editorClear()
        MKHPhoneEditor:editorClear()
        MainWindow_IdManagerView_MKHRegisterView_AccountInfo:setHide(false)
        MainWindow_IdManagerView_MKHRegisterView_Password1Info:setHide(false)
        MainWindow_IdManagerView_MKHRegisterView_Password2Info:setHide(false)
        MainWindow_IdManagerView_MKHRegisterView_PhoneInfo:setHide(false)
        if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            MainWindow_IdManagerView_MKHRegisterView_AccountInfo:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_Password1Info:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_Password2Info:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_PhoneInfo:setHide(true)
            MKHPhoneEditor:setHide(true)
        end

    else
        if IsYNMVHPlatformChannel() then
            MKHIdLoginView:setHide(true)
            MKHRegisterView:setHide(true)
            MKHIDEditor:editorClear()
            MKHPassWordEditor:editorClear()
            MKHCheckPassWordEditor:editorClear()
            MKHPhoneEditor:editorClear()
            MainWindow_IdManagerView_MKHRegisterView_AccountInfo:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_Password1Info:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_Password2Info:setHide(true)
            MainWindow_IdManagerView_MKHRegisterView_PhoneInfo:setHide(true)
        end
        IdLoginView:setHide(true)
        RegisterView:setHide(false)
        IDEditor:editorClear()
        PassWordEditor:editorClear()
        CheckPassWordEditor:editorClear()
    end
end

--点击回到主页 若是越狱渠道或者已经登录状态 那么进入‘进入游戏’界面 否则停在登录界面
function OnBackMainBtnClick()    
    XCLOG("OnBackMainBtnClick  LoginSuccessFlag : " .. tostring(LoginSuccessFlag))
    XCLOG("OnBackMainBtnClick  CurChannelID : " .. tostring(CurChannelID))
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND and SMLegendSpecialResetPasswordFlag == true then
        MKHSetNewPasswordView:setHide(true)
        thisGroup:setHide(true)
        SMLegendSpecialResetPasswordFlag = false
        sendEvent( EVENT_SMLEGEND_SET_PASSWORD_BACK, nil, "SetupWindow" )
    end

    if (LoginSuccessFlag == true or (CurChannelID ~= CHANNEL_APP_STORE and CurChannelID ~= CHANNEL_WIN_PHONE_8 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW2 
        and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW3 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW4 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW5 and CurChannelID ~= CHANNEL_IOS_CN_DWX 
        and CurChannelID ~= CHANNEL_IOS_CN_DWX2) or (CurId == nil or CurId == "")) then
        IdManagerView:setHide(true)
        EnterGameView:setHide(false)
    else
        HideIdManagerAllView()
        IdManagerView:setHide(false)
        EnterGameView:setHide(true)
    end
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        IdLoginView:setHide(true)
        MKHIdLoginView:setHide(false)
    else
        IdLoginView:setHide(false)
        MKHIdLoginView:setHide(true)
    end
end
--点击选择大区
function OnSelectZoneBtnClick(  )
    HideIdManagerAllView()
    IdManagerView:setHide(false)
    AddAreaToList()
    SelectZoneView:setHide(false)
    EnterGameView:setHide(true)
end
--点击账号管理
function OnIdManagerBtnClick()
    if (CurChannelID ~= CHANNEL_APP_STORE and CurChannelID ~= CHANNEL_WIN_PHONE_8 and CurChannelID ~= CHANNEL_WIN_PHONE_8_TW and 
        CurChannelID ~= CHANNEL_WIN_PHONE_8_BRAZIL and CurChannelID ~= CHANNEL_WIN_PHONE_8_US and CurChannelID ~= CHANNEL_WIN_PHONE_8_EU and 
        CurChannelID ~= CHANNEL_WIN_PHONE_8_AU and CurChannelID ~= CHANNEL_APP_THAI and CurChannelID ~= CHANNEL_ANDROID_THAI and 
        CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW2 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW3 and 
        CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW4 and CurChannelID ~= CHANNEL_IOS_CN_SF_ZJW5 and CurChannelID ~= CHANNEL_IOS_CN_DWX and CurChannelID ~= CHANNEL_IOS_CN_DWX2 and 
        CurChannelID ~= CHANNEL_IOS_CN_DTJH and IsYNPlatformChannel() == false and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ1 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ2 and CurChannelID ~= CHANNEL_APPSTORE_CN_WXMZ and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ3 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ4 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ5 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ6 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ9 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF7 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF8 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF9 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ_HF14 and CurChannelID ~= CHANNEL_APPSTORE_CN_JHQYZ10 )  then
        return
    end
    HideIdManagerAllView()
    IdManagerView:setHide(false)
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        MKHIdLoginView:setHide(false)
    else
        IdLoginView:setHide(false)
    end
    -- MainWindow_IdManagerView_MKHIdLoginView_DelAccountBtn:setHide((LoginData == nil))
    MainWindow_IdManagerView_MKHIdLoginView_DelAccountBtn:setHide(true)

    EnterGameView:setHide(true)
end

--隐藏登录部分view
function HideIdManagerAllView(  )
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        MKHIdLoginView:setHide(true)
    else
        IdLoginView:setHide(true)
    end
    RegisterView:setHide(true)
    MKHRegisterView:setHide(true)
    SelectZoneView:setHide(true)
    GetPasswordView:setHide(true)
    MKHGetPasswordView:setHide(true)
    SetNewPasswordView:setHide(true)
    MKHSetNewPasswordView:setHide(true)
    BingdingIdView:setHide(true)
    BingdingPhoneView:setHide(true)
    GetPwByQuestAccountView:setHide(true)
    SetPwQuestView:setHide(true)
    GetPwByQuestAnswerView:setHide(true)
end
--忘记密码
function OnGetPasswordBtnClick(  )
    HideIdManagerAllView()
    if (CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 
        or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2) then
        GetPwByQuestAccountView:setHide(false)
    else
        if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
            MKHGetPasswordView:setHide(false)
        else
            GetPasswordView:setHide(false)
        end
    end
    GetPwEditor2:editorClear()
    GetPwEditor3:editorClear()
end

--填入登录页账号和密码
function RefreshLoginView( id, pw )
    XCLOG("in  RefreshLoginView ")
    XCLOG("id : " .. tostring(id))
    XCLOG("pw : " .. tostring(pw))
    if (id == nil) then
        return
    end
    if (id == "-1") then
        id = GetMultiLang("ml_LoginWindow&&defaultAccount")
    end
    if (pw == nil) then
        pw = ""
    end

    if IsYNMKHPlatformChannel() or subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
        if CurAccountType == "EZGame" then
            MKHLoginIDEditor:setText(id)
            MKHLoginPassWordEditor:setText(pw)
        end
    else
        LoginIDEditor:setText(id)
        LoginPassWordEditor:setText(pw)
    end
end
--刷新 ‘进入游戏’界面 填入账号
function RefreshEnterGameView( id )
    --默认账号
    if (id == "-1") then
        id = GetMultiLang("ml_LoginWindow&&defaultAccount")
    end
    EnterGameIdLabel:setText(id)
    
    if IsYNPlatformChannel() or CurChannelID == CHANNEL_IOS_CN_SF_ZJW or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 then
        EnterGameZoneLabel:setText(GetMultiLang("ml_LoginWindow&&zone3") .. CurArea.zoneId .. " " .. CurArea.name)
    else
        EnterGameZoneLabel:setText((CurArea.zoneId - HideZoneNum) ..GetMultiLang("ml_LoginWindow&&zone3") .. " " .. CurArea.name)
    end
    -- if CurChannelID == CHANNEL_ANDROID_TENCENT or CurChannelID == CHANNEL_ANDROID_TENCENT2 or CurChannelID == CHANNEL_ANDROID_TENCENT3 or CurChannelID == CHANNEL_ANDROID_TENCENTY then
    --     if false then
    --         EnterGameIdLabel:setHide(true)
    --         EnterGameIdBg:setHide(true)
    --     end
    -- else
        EnterGameIdLabel:setHide(false)
        EnterGameIdBg:setHide(false)
    -- end
    EnterGameZoneBg:setY(EnterGameZoneBgY)
    EnterGameZoneLabel:setY(EnterGameZoneLabelY)
    EnterGameZoneBtn:setY(EnterGameZoneLabelY)
    EnterGameIdBtn:setEnable(true)
end

--隐藏历史账号下拉列表
function HideAllIdView(  )
    AllIdView:setHide(true)
end

function MakeLoginStr(t)
    local s = "\"userid\":" .. "\"" .. tostring(t.userid) .. "\"," .. "\"session_key\":" .. "\"" .. tostring(t.session_key) .. "\"," .. "\"zoneId\":" .. "\"" .. tostring(t.zoneId) .. "\"," .. "\"idfa\":" .. "\"" .. tostring(t.idfa) .. "\"," .. "\"deviceModel\":" .. "\"" .. tostring(t.deviceModel) .. "\"," .. "\"deviceIP\":" .. "\"" .. tostring(t.deviceIP) .. "\"," .. "\"OSLang\":" .. "\"" .. tostring(t.OSLang) .. "\"," .. "\"OSVersion\":" .. "\"" .. tostring(t.OSVersion) .. "\"," .. "\"clientVersion\":" .. "\"" .. tostring(t.clientVersion) .. "\""
    XCLOG("ok in MakeLoginStr .. s:" .. tostring(s))
    return s
end

function GoogleAdMobShowAdWrapper()
    -- FBAudienceNetworkShowAd()
    -- GoogleAdMobShowAd()
end

HasSetMIBAOFlag = 0
HasSetPhoneFlag = false
CreateQuickIDFlag = false
--点击进入游戏按钮
function OnEnterGameBtnClick()
    -- local groupName = "ActivityRechargeTiers"  
	-- local group = UI:FindGroup(groupName)
    -- if group == nil then
    --     group = UI:LoadFromXml("ui/" .. groupName .. ".xml")
    -- end
    -- group:setHide(false)
    -- return

    -- MainWindow:setDelayEvent(0.1, "GoogleAdMobShowAdWrapper", 0)
    -- GoogleAdMobToggleTestAd(true)

    XCLOG("OnEnterGameBtn Click 111 222 333: " .. CurChannelID)

    if IsYNPlatformChannel() == true and PlatformMKHTrackingStartLogin ~= nil then
        PlatformMKHTrackingStartLogin()
    end
    --存有暂还登录数据 直接用此数据登录
    if (PlatformLoginDataStr ~= nil) then
        PlatformLoginWithDataStr()
        return
    end

    if CurChannelID == CHANNEL_ANDROID_TW_JWDZS and LoginSuccessFlag ~= true then
        PlatformFbLogin()
        return
    end


    XCLOG("OnEnterGameBtnClick CurId: " .. tostring(CurId))
    XCLOG("OnEnterGameBtnClick IsYNPlatformChannel: " .. tostring(IsYNPlatformChannel()))
    if ((CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or CurChannelID == CHANNEL_APP_STORE 
        or CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI or CurChannelID == CHANNEL_IOS_CN_SF_ZJW 
        or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5
        or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 or CurChannelID == CHANNEL_IOS_CN_DTJH
        or IsYNPlatformChannel() == true or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ2 or CurChannelID == CHANNEL_APPSTORE_CN_WXMZ 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ3 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ5 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ6 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF14 
        or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ10 ) and (CurId == nil or CurId == "")) then
        CheckWantQuickStart()
        return
    end
    XCLOG("OnEnterGameBtnClick 111: " .. 2)
    -- 正常进入游戏
    if (CurChannelID == CHANNEL_APP_STORE or CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or 
        CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or 
        CurChannelID == CHANNEL_WIN_PHONE_8_AU or CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 or 
        CurChannelID == CHANNEL_IOS_CN_DTJH or IsYNPlatformChannel() == true or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ2 or 
        CurChannelID == CHANNEL_APPSTORE_CN_WXMZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ3 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ5 or 
        CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ6 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ9 or 
        CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF9 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF14 or 
        CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ10 or CurChannelID == CHANNEL_ANDROID_TW_JWDZS ) then
        if IsYNPlatformChannel() and CurLoginEndData == nil then
            CheckWantQuickStart()
        else
            InitGame(CurLoginEndData)
        end
        
    elseif IsInChinaJHHYPlatForm() == true then
        PlatformJHHYLogin()
    elseif CurChannelID == CHANNEL_ANDROID_SF or CurChannelID == CHANNEL_ANDROID_SF2 or IsInSFPlatform() then
        PlatformSFLogin()
    elseif CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_CN_M50 or CurChannelID == CHANNEL_ANDROID_CN_M50 then
        XCLOG("OnEnterGameBtnClick M50 .... ")
        PlatformM50Login()
    elseif CurChannelID == CHANNEL_ANDROID_MYANMAR or CurChannelID == CHANNEL_IOS_MYANMAR then
        PlatformMyanmarLogin()
    elseif CurChannelID == CHANNEL_IOS_CN_RD_2 or CurChannelID == CHANNEL_ANDROID_CN_RD_2 or CurChannelID == CHANNEL_ANDROID_CN_RD_3 or CurChannelID == CHANNEL_ANDROID_CN_JIANWAN or CurChannelID == CHANNEL_IOS_CN_JIANWAN then
        PlatformReDaoLogin()
    elseif CurChannelID == CHANNEL_ANDROID_CN_JHDLD or CurChannelID == CHANNEL_APPSTORE_CN_JHDLD then
        PlatformJhdldLogin()
    elseif CurChannelID == CHANNEL_ANDROID_CN_JHQYZ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ or CurChannelID == CHANNEL_ANDROID_CN_JHQYZ_XQ 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_XQ or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF1 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF2 
    or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF20 or CurChannelID == CHANNEL_ANDROID_CN_BTJHQYZ or CurChannelID == CHANNEL_APPSTORE_CN_BTJHQYZ 
    or CurChannelID == CHANNEL_ANDROID_CN_QINIANBT or CurChannelID == CHANNEL_APPSTORE_CN_QINIANBT  then
        XCLOG("OnEnterGameBtnClick CHANNEL_ANDROID_CN_JHQYZ")
        PlatformJhqyLogin()
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHRWX or CurChannelID == CHANNEL_APPSTORE_CN_WLQXZ or CurChannelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ then
        PlatformSfrzLogin()
    elseif CurChannelID == CHANNEL_APPSTORE_CN_MR1 or CurChannelID == CHANNEL_APPSTORE_CN_MR2 then
        PlatformMRLogin()
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF3 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF4 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF5 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF6 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF10 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF11 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF12 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF13 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF17 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF18 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF19 then
        PlatformJHQYTxyLogin()
    elseif CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF15 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF16 or CurChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF21 then
        PlatformJHQYHiGameLogin()
    else
        if IsAnysdkChannel() == true then
            PlatformAnysdkLogin()
        else
            MainWindow:setEnable(true)
        end
    end
end
--无历史账号  快速开始
function CheckWantQuickStart()
    if useFakeQuickLogin == 1 then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&checkToRegister1"), GetMultiLang("ml_LoginWindow&&checkToRegister2"), GetMultiLang("ml_LoginWindow&&checkToRegister3"), WantQuickStart, WantRegisterId)
    else
        if IsYNMKHPlatformChannel() then
            OnIdManagerBtnClick()
        else
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&checkToRegister1"), GetMultiLang("ml_LoginWindow&&checkToRegister2"), GetMultiLang("ml_LoginWindow&&checkToRegister3"), WantQuickStart, WantRegisterId)
        end
    end
end

--快速开始
function WantQuickStart(  )
    CreateQuickIDFlag = true
    if useFakeQuickLogin == 1 then
        local curServerTimeAsID = math.floor(DataCenterGetServerTime())
        CreateIDStart(curServerTimeAsID, "123456", "123456", "13386561233")
    else
        CreateIDStart("", "")
    end
end
--稍后开始  去注册
function WantRegisterId()
    OnIdManagerBtnClick()
    ToRegisterView()
end
--点击一键注册
function OnQuickRegisterBtnClick(  )
    CreateIDStart("", "")
end
--点击账号管理按钮
function OnEnterGameIdBtnClick()
    if CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_CN_M50 or CurChannelID == CHANNEL_ANDROID_CN_M50 then
        PlatformM50Logout()
        PlatformM50Login()
    else
        OnIdManagerBtnClick()
    end
end
--显示绑定按钮 
function ShowBindingIdView()
    XCLOG("ShowBindingIdView ..... ")
    HideIdManagerAllView()
    BingdingIdView:setHide(false)
    IdManagerView:setHide(false)
    EnterGameView:setHide(true)
end
--显示密保按钮
function ShowMiBaoView(  )
    HideIdManagerAllView()
    SetPwQuestView:setHide(false)
    IdManagerView:setHide(false)
    EnterGameView:setHide(true)
end
--判断一键注册 是否显示
function CheckQuickBtnHide( hideFlag )
    if (hideFlag == true or (CurId ~= nil and CurId ~= "")) then
        QuickRegisterBtn:setHide(true)
        QuickRegisterBtnLabel:setHide(true)
        RegisterBtn:setPosition(RegisterBtn:getX(), RegisterBtn:getY() + 10)
        RegisterBtnLabel:setPosition(RegisterBtnLabel:getX(), RegisterBtnLabel:getY() + 10)
    end
end
--判断是否可以登录  可以登录自动登录
function CheckCanLogin()
    XCLOG("ok in CheckCanLogin  CurAccountType.." .. tostring(CurAccountType))
    if (CurId ~= nil and CurId ~= "") then
        if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
            if CurAccountType == "FB" then
                OnFBLogin()
            else
                OnLoginBtnClick()
            end
        else
            OnLoginBtnClick()
        end
    else
        EnterGameIdLabel:setHide(true)
        EnterGameIdBg:setHide(true)
        EnterGameZoneBg:setY(EnterGameZoneBgY - 20)
        EnterGameZoneLabel:setY(EnterGameZoneLabelY - 20)

        EnterGameZoneBtn:setY(EnterGameZoneLabelY - 20)
        EnterGameIdBtn:setEnable(false)
        EnterGameZoneLabel:setText((CurArea.zoneId - HideZoneNum).. GetMultiLang("ml_LoginWindow&&zone3") .. " " .. CurArea.name)
        IdManagerView:setHide(true)
        EnterGameView:setHide(false)
    end
end
--初始化 越狱渠道  进入游戏界面  越狱渠道需隐藏账号栏
function InitPlatformLogin(  )
    if CurChannelID == CHANNEL_ANDROID_TW or CurChannelID == CHANNEL_APP_TW or IsYNPlatformChannel() or CurChannelID == CHANNEL_ANDROID_TWLZ or 
        CurChannelID == CHANNEL_ANDROID_IPART_TW or CurChannelID == CHANNEL_ANDROID_COOINS_TW or CurChannelID == CHANNEL_IOS_IDN or 
        CurChannelID == CHANNEL_ANDROID_IDN or CurChannelID == CHANNEL_ANDROID_SF or CurChannelID == CHANNEL_ANDROID_SF2 or 
        CurChannelID == CHANNEL_WIN_PHONE_8_SF or IsInSFPlatform() or CurChannelID == CHANNEL_APP_TWTY or CurChannelID == CHANNEL_ANDROID_TWTY or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 then
        EnterGameIdLabel:setHide(true)
        EnterGameIdBg:setHide(true)
        EnterGameZoneBg:setY(EnterGameZoneBgY - 20)
        EnterGameZoneLabel:setY(EnterGameZoneLabelY - 20)
        EnterGameZoneBtn:setY(EnterGameZoneLabelY - 20)
        EnterGameIdBtn:setEnable(false)
    elseif CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 then
        EnterGameIdBtn:setEnable(true)
        EnterGameIdLabel:setText("Account")
    elseif CurChannelID == CHANNEL_IOS_CN_M50 or CurChannelID == CHANNEL_ANDROID_CN_M50 then
        EnterGameIdBtn:setEnable(true)
        EnterGameIdLabel:setText("账号")
    else
        if IsAnysdkChannel() == true then
            EnterGameIdLabel:setHide(true)
            EnterGameIdBg:setHide(true)
            EnterGameZoneBg:setY(EnterGameZoneBgY - 20)
            EnterGameZoneLabel:setY(EnterGameZoneLabelY - 20)
            EnterGameZoneBtn:setY(EnterGameZoneLabelY - 20)
            EnterGameIdBtn:setEnable(false)
        end
    end
    if IsYNPlatformChannel() or CurChannelID == CHANNEL_IOS_CN_SF_ZJW or CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or 
        CurChannelID == CHANNEL_IOS_CN_DWX2 then
        EnterGameZoneLabel:setText(GetMultiLang("ml_LoginWindow&&zone3") .. CurArea.zoneId .. " " .. CurArea.name)
    elseif CurChannelID == CHANNEL_ANDROID_TWLZ or CurChannelID == CHANNEL_APP_TW or CurChannelID == CHANNEL_ANDROID_TW then
        EnterGameZoneLabel:setText((CurArea.zoneId - HideZoneNum).. GetMultiLang("ml_LoginWindow&&zone3") .. " " .. CurArea.name)
    elseif CurChannelID == CHANNEL_IOS_EN_M50 or CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_CN_M50 or 
        CurChannelID == CHANNEL_ANDROID_CN_M50 then
        EnterGameZoneLabel:setText("S" .. (CurArea.zoneId - HideZoneNum) .. " " .. CurArea.name)
    else
        EnterGameZoneLabel:setText(CurArea.name)
    end
    IdManagerView:setHide(true)
    EnterGameView:setHide(false)
end

function OnAccountEditorShow(  )
    if IsYNMKHPlatformChannel() then
        MKHLoginIDEditor:editorClear()
    else
        LoginIDEditor:editorClear()
    end
end



function OnRegisterEditor1Show()
    XCLOG("ok in OnRegisterEditor1Show....")
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        MainWindow_IdManagerView_MKHRegisterView_AccountInfo:setHide(true)
    end
end

function OnRegisterEditor2Show()
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        MainWindow_IdManagerView_MKHRegisterView_Password1Info:setHide(true)
    end
end

function OnRegisterEditor3Show()
    if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
        MainWindow_IdManagerView_MKHRegisterView_Password2Info:setHide(true)
    end
end

function OnRegisterEditor4Show()
    if IsYNMKHPlatformChannel() then
        MainWindow_IdManagerView_MKHRegisterView_PhoneInfo:setHide(true)
    end
end

--进入 获得新密码界面
function ToGetNewPwView()
    HideIdManagerAllView()
    if (CurChannelID == CHANNEL_WIN_PHONE_8 or CurChannelID == CHANNEL_WIN_PHONE_8_TW or CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or 
        CurChannelID == CHANNEL_WIN_PHONE_8_US or CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU or 
        CurChannelID == CHANNEL_APP_THAI or CurChannelID == CHANNEL_ANDROID_THAI or CurChannelID == CHANNEL_IOS_CN_SF_ZJW or 
        CurChannelID == CHANNEL_IOS_CN_SF_ZJW2 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW3 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW4 or CurChannelID == CHANNEL_IOS_CN_SF_ZJW5 or CurChannelID == CHANNEL_IOS_CN_DWX or CurChannelID == CHANNEL_IOS_CN_DWX2 or IsYNPlatformChannel() == true ) then
        GetPwByQuestAnswerView:setHide(false)
    else
        GetPasswordView:setHide(false)
    end
end

function OnResetPasswordBtnClick()
    local userName = MKHGetPwEditor2:getText()
    local phoneNum = MKHGetPwEditor3:getText()
    --账号不能为空
    if (string.len(userName) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&accountNull"), nil, nil, nil, nil, false)
        return
    end
        --手机不能为空
        if (string.len(phoneNum) < 1) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail2"), nil, nil, nil, nil, false)
            return
        end
        --手机格式不对
        local a, num = string.gsub(phoneNum, "%D", ".")
        if (num > 0) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&phoneFail1"), nil, nil, nil, nil, false)
            return
        end

        MainWindow:setEnable(false)
        --调用接口
        local vn_ts = getCurrTime() * 1000
        local md5Str = userName..phoneNum..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
        local dataStr = "\"username\":\"" .. userName .. "\",\"phone\":\"" .. phoneNum .. "\",\"client_id\":\"" .. YNMKH_Client_ID .. "\",\"sign\":\"" .. GetMD5(md5Str) .. "\",\"vn_ts\":\"" .. vn_ts .. "\""
        local interface = "resetpassword"
        sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnResetPasswordClickEnd", 1)
end

function OnResetPasswordClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    local message = is:readUTF8()
    MainWindow:setEnable(true)
    if (ec == 0) then
        OnBackMainBtnClick()
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    end
end


--进入 密保找回界面 接口调用
function OnGetPwByQuestBtn1Click()
    local userId = GetPwByQuestAccountEditor:getText()
    local a, num = string.gsub(userId, "%W", ".")
    if (string.len(userId) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&inputTip"), nil, nil, nil, nil, false)
        return
    end
    local dataStr = "\"username\":\"" .. userId .. "\""
    local interface = "forget_password.php"
    XCLOG("OnGetPwByQuestBtn1Click   dataStr : " .. tostring(dataStr))
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnGetPwByQuestBtn1ClickEnd", 1)
end

--密码找回   密保  接口回调
SavedQuestId1 = nil
SavedQuestId2 = nil
function OnGetPwByQuestBtn1ClickEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnGetPwByQuestBtn1ClickEnd   str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        SavedQuestId1 = tmpTable.quest1
        SavedQuestId2 = tmpTable.quest2
        local info1 = GetDataCenterInfoTool("password_quest", SavedQuestId1 .. "&&Desc")
        local info2 = GetDataCenterInfoTool("password_quest", SavedQuestId2 .. "&&Desc")
        QuestLabel1:setText(info1)
        QuestLabel2:setText(info2)
        GetPwAnswerEditor1:editorClear()
        GetPwAnswerEditor2:editorClear()
        HideIdManagerAllView()
        GetPwByQuestAnswerView:setHide(false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&notPwProtection"), nil, nil, nil, nil, false)
    end
end

--添加特效
function AddBgEffect()
    if IsYNMKHPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        XCLOG("AddBgEffect 1111")

        if subChannelID == SUBCHANNEL_APP_MKH3 or subChannelID == SUBCHANNEL_ANDROID_MKH3 then
            Addeffect(EnterGameEffectView, "MKH4_logo_vi", -1, "effect1", "", true, 0, 0, 1.5)
            local x = EnterGameEffectView:getX()
            local y = EnterGameEffectView:getY()
            EnterGameEffectView:setRenderScale(0.505)
            EnterGameEffectView:setPosition(x + 117, y - 238)
        else
            Addeffect(EnterGameEffectView, "MKH_denglujiemian", -1, "effect1", "", true, 140, -65, 1.5)
        end
        HidePiFeng()
    else
        if subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
            Addeffect(EnterGameEffectView, EFFECT_DA_YAN, -1, "effect1", "", true, 160, 150, 1.8)
        end
        Addeffect(EnterGamePIFENGEffectView, EFFECT_PI_FENG, -1, "effect2", "", true, 495, -595, nil, 0.32, 0.16)
        Addeffect(EnterGameEffectView, EFFECT_SHU_YE, -1, "effect3", "", true, 200, 220, 1.7)
        MainWindow:setDelayEvent(0.55, "HidePiFeng", 0)
    end
end
function HidePiFeng()
    PiFengImg:setHide(true)
end
function OnQuestListBtn1Click()
    AddQuestList(QUEST_1_TAG)
    AllQuestView1:setHide(false)
end
function OnQuestListBtn2Click()
    AddQuestList(QUEST_2_TAG)
    AllQuestView2:setHide(false)
end
function HideAllQuestView1()
    AllQuestView1:setHide(true)
end
function HideAllQuestView2()
    AllQuestView2:setHide(true)    
end

-- 设置密保 确认按钮 交互
SelectQuest1 = nil
SelectQuest2 = nil
function OnSetPwByQuestBtnClick(  )
    if (SelectQuest1 == nil or SelectQuest2 == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&answerNull"), nil, nil, nil, nil, false)
        return
    end
    local answer1 = SetPwAnswerEditor1:getText()
    local answer2 = SetPwAnswerEditor2:getText()
    local a1, num1 = string.gsub(answer1, "%W", ".")
    local a2, num2 = string.gsub(answer2, "%W", ".")
    if (string.len(answer1) < 2 or string.len(answer2) < 2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&answerErr1"), nil, nil, nil, nil, false)
        return
    end
    if (num1 > 0 or num2 > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&answerErr2"), nil, nil, nil, nil, false)
        return
    end
    local quests = {}
    quests.quest1 = SelectQuest1
    quests.quest2 = SelectQuest2
    quests.answer1 = answer1
    quests.answer2 = answer2
    XCLOG("OnSetPwByQuestBtnClick  CurLoginEndData : " .. tostring(json4lua_encode(CurLoginEndData)))  
    local dataStr = "\"userid\":\"" .. CurLoginEndData.userid .. "\",\"username\":\"" .. CurId .. "\",\"session_key\":\"" .. CurLoginEndData.session_key 
                    .. "\",\"quests\":" .. json4lua_encode(quests) ..",\"passwd\":\"" .. CurPassWord .. "\""
    local interface = "bind_question.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnSetPwByQuestBtnClickEnd", 1)
end
--密保回调
function OnSetPwByQuestBtnClickEnd( msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnSetPwByQuestBtnClickEnd   str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&setupSuccess"), nil, nil, OnBackMainBtnClick, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end
--点击找回
function OnGetPwByQuestBtnClick(  )
    local userId = GetPwByQuestAccountEditor:getText()
    local answer1 = GetPwAnswerEditor1:getText()
    local answer2 = GetPwAnswerEditor2:getText()

    local a1, num1 = string.gsub(answer1, "%W", ".")
    local a2, num2 = string.gsub(answer2, "%W", ".")
    if (num1 > 0 or num2 > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&answerErr2"), nil, nil, nil, nil, false)
        return
    end
    HideIdManagerAllView()
    SetNewPasswordView:setHide(false)
end
--设置密保
function OnSetNewPasswordByMIBAO(  )
    local newpasswd = GetPwEditor4:getText()
    local newpasswd2 = GetPwEditor5:getText()

    if (string.len(newpasswd) < 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwNull"), nil, nil, nil, nil, false)
        return
    end

    local a, num = string.gsub(newpasswd, "%W", ".")
    if (string.len(newpasswd) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&idTip"), nil, nil, nil, nil, false)
        return
    end
    if (newpasswd ~= newpasswd2) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_IdManagerWindow&&pwTip1"), nil, nil, nil, nil, false)
        return
    end

    local username = GetPwByQuestAccountEditor:getText()
    local answer1 = GetPwAnswerEditor1:getText()
    local answer2 = GetPwAnswerEditor2:getText()
    local quests = {}
    quests.quest1 = SavedQuestId1
    quests.quest2 = SavedQuestId2
    quests.answer1 = answer1
    quests.answer2 = answer2
    local data = {}
    data.username = username
    data.quests = quests
    data.passwd = newpasswd
    local dataStr = json4lua_encode( data )
    XCLOG("dataStr : " .. tostring(dataStr))
    local interface = "forget_password.php"
    local dataStr = "\"username\":\"" .. username .. "\",\"quests\":" .. json4lua_encode(quests) .. ",\"passwd\":\"" .. newpasswd .. "\""
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnSetNewPasswordByMIBAOEnd", 1)
end

--设置密保 回调
function OnSetNewPasswordByMIBAOEnd( msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnSetNewPasswordByMIBAOEnd  str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), nil, nil, nil, nil, false)
        CurId = GetPwByQuestAccountEditor:getText()
        CurPassWord = GetPwEditor4:getText()
        CurSelectIDKey = CurId
        LoginSuccessFlag = false
        --填入登录页账号和密码
        RefreshLoginView(CurId, CurPassWord)
        if (OldSaveIDData == nil) then
            OldSaveIDData = {}
        end
        OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime()}
        --保存账号数据到本地
        SaveIDInDocuments()
        HideIdManagerAllView()
        if IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel() then
            MKHIdLoginView:setHide(false)
        else
            IdLoginView:setHide(false)
        end
        --判断是否显示一件注册按钮
        CheckQuickBtnHide(true)
    elseif (ec == 1013) then
        ShowMessage(MainWindow, "tip", nil,GetMultiLang("ml_LoginWindow&&pwProtectionFail"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end

QUEST_1_TAG = 1
QUEST_2_TAG = 2
--添加提示 到 list
function AddQuestList( tag )
    
    local listBgWidth = 349
    local listBgHeight = 35
    local gapX = 0
    local gapY = 10
    local listRowY = 0
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1

    local list = nil
    if (tag == QUEST_1_TAG) then
        list = AllQuestListView1
    else
        list = AllQuestListView2
    end
    list:deleteAllSubView()
    local data = GetDataCenterInfoTool("password_quest")
    data = RemoveSameItem(tag, data)
    XCLOG("AddQuestList  data : " .. tostring(json4lua_encode(data)))
    local arr = ChangeArrData(data)
    -- table.sort(arr, SortByTime)

    local i = 1
    local j = 1
    local len = #arr
    for k=1, len do

        AddOneQuest(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].id, arr[k], tag)
        itemOffsetX = itemOffsetX + listBgWidth + gapX
        j = j + 1
        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
    end
    list:setSize(list:getWidth(), list:getHeight())
end
--移除相同的问题 
function RemoveSameItem( tag, data )
    local targetQuestId = nil
    if (tag == QUEST_1_TAG) then
        targetQuestId = SelectQuest2
    else
        targetQuestId = SelectQuest1
    end
    if (targetQuestId == nil) then
        return data
    end
    data[tostring(targetQuestId)] = nil
    return data
end
--添加回答到list
function AddOneQuest( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, tag)
    --  local AlignCenter = 2
    local fontType = "Default-24"
    local levelFontSize = 24
    local levelFontColor = "ffffffff"
    local heroItemWidth = 105
    local heroItemHeight = 105
    local heroIconOffX = 7
    local heroIconOffY = 40
    local listView = nil
    local clickFunc = nil
    if (tag == QUEST_1_TAG) then
        listView = AllQuestListView1
        clickFunc = "OnQuest1ItemClick"
    else
        listView = AllQuestListView2
        clickFunc = "OnQuest2ItemClick"
    end
    local baseview = AddView( listView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (key == nil) then
        return
    end
    AddLabelView(baseview, "levelLabel", 0, 2, listBgWidth, listBgHeight, AlignCenter, fontType, levelFontSize, levelFontColor, false, data.Desc)
    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, clickFunc)
    btn:setDefaultClick(false)
end
--点击问题1
function OnQuest1ItemClick( btn )
    local key = btn:getTag()
    local passwordQuestData = GetDataCenterInfoTool("password_quest", key)
    SelectQuest1 = passwordQuestData.id
    SetPwQuestLabel1:setText(passwordQuestData.Desc)
    HideAllQuestView1()
end
--点击问题2
function OnQuest2ItemClick( btn )
    local key = btn:getTag()
    local passwordQuestData = GetDataCenterInfoTool("password_quest", key)
    SelectQuest2 = passwordQuestData.id
    SetPwQuestLabel2:setText(passwordQuestData.Desc)
    HideAllQuestView2()
end
function ShowSetPwQuestView(  )
    SetPwQuestView:setHide(false)
    SelectQuest1 = nil
    SelectQuest2 = nil
    SetPwQuestLabel1:setText("")
    SetPwQuestLabel2:setText("")
    SetPwAnswerEditor1:editorClear()
    SetPwAnswerEditor2:editorClear()
end

function OnGoBackButtonPressed()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
            do return end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "HomeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
-- *************************************************
-- onEvent Functions
-- *************************************************



-- *************************************************
-- Tutorial Functions
-- *************************************************
GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
function StartGuideMode()
   -- GetGuideStep()
    XCLOG("GuideStep _____ " .. GuideStep)
    if GuideStep == 0 then
    	RequestBackEndToRecordGuideStep()
    	StartTutorialFirstBattle()
    	PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    elseif GuideStep == GUIDE_BATTLE_FIRST then
    	PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    	StartTutorialFirstBattle()
    else
        ShowPlatformToolsBar()
        return
    end
end
function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end
function RequestBackEndToRecordGuideStep()
    if GuideStep == 0 then
        ClearRookieGuideMask()
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, GuideStepName[GuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        UpdateDateCenterForClientEvent()
    end
end
function UpdateDateCenterForClientEvent()
	local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end

function StartTutorialFirstBattle()
	XCLOG("OK IN StartTutorialFirstBattle !!!!!!!!_____________===============")
	local DataTable = {}
	DataTable[1] = "Battle.startMissionBattle"
	local missionId = 9999
	DataTable[2] = {0,missionId,"",0}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "ok in StartTutorialFirstBattle  Jsonstr : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestFirstBattleInfoComplete", 1)
end
function OnRequestFirstBattleInfoComplete( event, is )
	XCLOG("OK IN OnRequestFirstBattleInfoComplete ...")
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	if errorCode~=0 then
		return
	end
	--打开战斗界面
	local currTeamId = 0
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
	
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( 9999 )
    bos2:writeUTF8( "" )
	bos2:writeUTF8( dataStr )
	bos2:writeBool( false )
	bos2:writeInt( 0 )
	bos2:writeBool( false )
	bos2:writeUTF8("0")
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
end
function OnPressCancelVideoBtn(self)
	XCLOG("OK IN OnPressCancelVideoBtn ...")
    if (SelectHeroFlag) then
    	XCLOG("OK IN OnPressCancelVideoBtn RETURN")
        return
    end
	
	stopVideo()
	CancelVideoBtn:setHide(true)
end

function StartStory()
	showAwaitingPrompt(GetMultiLang("ml_LoginWindow&&wait"))
	MainWindow:setDelayEvent(0, "DoStartStoryRealJob", 0)
end
function DoStartStoryRealJob()
	HidePlatformToolsBar()
	local group = UI:FindGroup("BattleMainFrame")
	if group == nil then
		group = UI:LoadFromXml("ui/BattleMainFrame.xml")
		group:setHide(true)
	end
	group = UI:FindGroup("StoryManager")
	if group == nil then
		group = UI:LoadFromXml("ui/StoryManager.xml")
		group:setHide(true)
	end
	group = UI:FindGroup("Conversation")
	if group == nil then
		group = UI:LoadFromXml("ui/Conversation.xml")
		group:setHide(true)
	end
    local EndIdJson = DataCenterGetUserArchiveObjectString("sub_conversation&&999999&&nextId")
    local EndId = 10050
    if EndIdJson ~= nil then
        EndId = json4lua_decode(EndIdJson)
        EndId = tonumber(EndId)
        XCLOG("OK SHOW EndIdJson " .. EndIdJson)
    end
    local bos2 = ByteArrayOutputStream()
    bos2:writeInt(10001)
    bos2:writeInt(EndId)
    bos2:writeUTF8(thisGroup:getID())
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_STORY_MANAGER_START_STORY_LINE, bis2, "StoryManager")
	-- local bos2 = ByteArrayOutputStream()
	-- bos2:writeInt(10001)
	-- bos2:writeInt(10063)
	-- bos2:writeUTF8(thisGroup:getID())
 --    local bis2 = OutputStreamToInputStream( bos2 )
	-- sendEvent( EVENT_STORY_MANAGER_START_STORY_LINE, bis2, "StoryManager")
	thisGroup:setHide(true)
--	hideAwaitingPrompt()
end

function OnEventDealWithStoryLineDidFinished(is)
	XCLOG("OK IN OnEventDealWithStoryLineDidFinished ... ")
	local StorylineStartID = is:readInt()
	if StorylineStartID == 10001 then
		ShouldSkipOnShowFlag = true
		thisGroup:setHide(false)
		ShouldSkipOnShowFlag = false
		ShouldPlayStoryLineDEMO = false
		ShowSelectHeroView()
		ShouldPlayStoryLineDEMO = true
	end
end
ttt={}
ttt[0]="UP"
ttt[1]="fire"
ttt[2]="water"
ttt[3]="wood"
ttt[4]="thunder"
ttt[5]="light"
ttt[6]="dark"
ttt[7]="ui-1"
ttt[8]="BOSSchuxian2"
ttt[9]="BOSSchuxian"
ttt[10]="UI-kezhi"
ttt[11]="UI-beike"
ttt[12]="TZ-chenggong1"
ttt[13]="TZ-chenggong2"
ttt[14]="TZ-shibai1"
ttt[15]="TZ-shibai2"
ttt[16]="kaizhan"
ttt[17]="shexian"
ttt[18]="UI-lianhuaxg"
ttt[19]="UI-baoxiang01"
ttt[20]="tiankongchangjing"
ttt[21]="CJ-X"
ttt[22]="CJ-H"
ttt[23]="pubu"
ttt[24]="pubu-1"
ttt[25]="pubu-2"
ttt[26]="pubu-3"
ttt[27]="pubu-4"
ttt[28]="pubu-5"
ttt[29]="pubu-6"
ttt[30]="jianzuxiaoguo1"
ttt[31]="jianzuxiaoguo3"
ttt[32]="jianzuxiaoguo4"
ttt[33]="jianzuxiaoguo5"
ttt[34]="jianzuxiaoguo6"
ttt[35]="jianzuxiaoguo2"
ttt[36]="DJ"
ttt[37]="chuanxiandonghua"
ttt[38]="H-LH"
ttt[39]="B-LH"
ttt[40]="L-LH"
ttt[41]="A-LH"
ttt[42]="m-LH"
ttt[43]="jiaxue_M"
ttt[44]="jiaxue_B"
ttt[45]="jiaxue_G"
ttt[46]="+xue"
ttt[47]="A-explode"
ttt[48]="A-explode1"
ttt[49]="A-explode2"
ttt[50]="A-explode3"
ttt[51]="A-explode4"
ttt[52]="A-Q1"
ttt[53]="A-Q2"
ttt[54]="A-yg-1"
ttt[55]="A-yg-2"
ttt[56]="A-ryy1"
ttt[57]="A-ryy2"
ttt[58]="A-xxdf"
ttt[59]="A-bsbaoji"
ttt[60]="G-explode1"
ttt[61]="G-explode2"
ttt[62]="G-explode3"
ttt[63]="G-Q1"
ttt[64]="G-Q2"
ttt[65]="G-Q3"
ttt[66]="G-buff1"
ttt[67]="ParticleSystem273327"
ttt[68]="G-jiangong"
ttt[69]="H-explode1"
ttt[70]="H-explode2"
ttt[71]="H-explode3"
ttt[72]="H-explode4"
ttt[73]="H-explode5"
ttt[74]="H-explode6"
ttt[75]="H-D1"
ttt[76]="H-Q1"
ttt[77]="H-buff1"
ttt[78]="H-buff3"
ttt[79]="H-qf-1"
ttt[80]="H-dfbb-1"
ttt[81]="cj-yun"
ttt[82]="H-bsjiagong"
ttt[83]="B-explode1"
ttt[84]="B-explode2"
ttt[85]="B-explode3"
ttt[86]="B-explode4"
ttt[87]="B-explode5"
ttt[88]="B-Q1"
ttt[89]="B-buff1"
ttt[90]="B-buff2"
ttt[91]="B-lhc-1"
ttt[92]="B-D"
ttt[93]="H-explode5_复制"
ttt[94]="B-yzpzdxg"
ttt[95]="B-bsjiafang"
ttt[96]="B-murongfudz"
ttt[97]="L-explode1"
ttt[98]="L-explode2"
ttt[99]="L-explode3"
ttt[100]="L-yczdz"
ttt[101]="L-explode5"
ttt[102]="L-Q1"
ttt[103]="L-buff1"
ttt[104]="L-buff2"
ttt[105]="L-hr-1"
ttt[106]="L-D1"
ttt[107]="L-jianfang"
ttt[108]="L-jiangong"
ttt[109]="L-bsjianfang"
ttt[110]="UI-dengjitisheng"
ttt[111]="UI-xingxing"
ttt[112]="UI-bisha-kuang"
ttt[113]="UI-bisha-yan"
ttt[114]="UI-xin"
ttt[115]="UI-bagua1"
ttt[116]="UI-bagua2"
ttt[117]="UI-baguakaiqi1"
ttt[118]="UI-baguakaiqi2"
ttt[119]="UI-baguakaiqi3"
ttt[120]="UI-baguakaiqi4"
ttt[121]="UI-baguakaiqi5"
ttt[122]="UI-taizi1"
ttt[123]="UI-taizi2"
ttt[124]="UI-taizi3"
ttt[125]="UI-taizi4"
ttt[126]="UI-taizi5"
ttt[127]="UI-chenggong"
ttt[128]="UI-techenggong"
ttt[129]="UI-feichangchenggong"
ttt[130]="UI-xintukaiqi"
ttt[131]="UI-saodang"
ttt[132]="UI-smoke"
ttt[133]="win!!"
ttt[134]="UI-gong"
ttt[135]="UI-fang"
ttt[136]="UI-BS-1"
ttt[137]="UI-BS-2"
ttt[138]="UI-BS-3"
ttt[139]="UI-BS-4"
ttt[140]="UI-BS-5"
ttt[141]="UI-BS-6"
ttt[142]="UI-XZ"
ttt[143]="Z-baoji"
ttt[144]="Z-heliyiji"
ttt[145]="UI-qianghuadengji3"
ttt[146]="UI-qianghuadengji2"
ttt[147]="UI-qianghuadengji1"
ttt[148]="UI-tubiaochengong"
ttt[149]="UI-shengjiechenggong"
ttt[150]="UI-Z1"
ttt[151]="UI-Z2"
ttt[152]="UI-Z3"
ttt[153]="UI-Z4"
ttt[154]="UI-Z5"
ttt[155]="tishikuang"
ttt[156]="UI-shengjichenggong"
ttt[157]="UI-shengjishibai"
ttt[158]="UI-jianying"
ttt[159]="UI-daoying"
ttt[160]="UI-kai1"
ttt[161]="UI-kai2"
ttt[162]="UI-kai3"
ttt[163]="UI-kai4"
ttt[164]="UI-kai5"
ttt[165]="UI-xx1"
ttt[166]="UI-xx2"
ttt[167]="UI-xx3"
ttt[168]="UI-xx4"
ttt[169]="UI-xx5"
ttt[170]="L-Q2"
ttt[171]="B-lhcb"
ttt[172]="B-Q2"
ttt[173]="A-Q3"
ttt[174]="L-zmdz"
ttt[175]="L-explode4"
ttt[176]="L-hr-2"
ttt[177]="B-lhc-2"
ttt[178]="H-buff2"
ttt[179]="AA"
ttt[180]="A"
ttt[181]="zhuangbeiquanbuzhanso"
ttt[182]="UI-chongzhifx"
ttt[183]="bossmohua"
ttt[184]="UI-wood"
ttt[185]="UI-water"
ttt[186]="UI-drak"
ttt[187]="UI-fire"
ttt[188]="UI-chouheng6"
ttt[189]="UI-chouheng5"
ttt[190]="UI-chouheng4"
ttt[191]="UI-chouheng3"
ttt[192]="UI-chouheng2"
ttt[193]="UI-chouheng1"
ttt[194]="zhuangbeilv"
ttt[195]="zhuangbeilan"
ttt[196]="zhuangbeilang"
ttt[197]="zhuangbeizi"
ttt[198]="zhuangbeizig"
ttt[199]="zhuangbeizif"
ttt[200]="zhuangbeicheng"
ttt[201]="zhuangbeicheng+"
ttt[202]="zhuangbeichengf"
ttt[203]="zhuangbeichengsb"
ttt[204]="zhuangbeichengjf"
ttt[205]="UI-lingqizhi"
ttt[206]="UI-zajiu"
ttt[207]="UI-lianhualu"
ttt[208]="UI-lianhualu1"
ttt[209]="B-zuolengcanxz"
ttt[210]="B-zuolengcandz"
ttt[211]="H-zhangwujixz"
ttt[212]="H-zhangwujidz"
ttt[213]="B-duanyuxz"
ttt[214]="B-duanyudz"
ttt[215]="B-wangchongyangdz"
ttt[216]="UI-zshaizi"
ttt[217]="SY-dayan"
ttt[218]="SY-shuye"
ttt[219]="SY-pifeng"
ttt[220]="B-lingcgaoyingda"
ttt[221]="B-zishanlongwnag"
ttt[222]="H-yangxiaodz"
ttt[223]="G-zhoubtdz"
ttt[224]="G-dingxianshitaidz"
ttt[225]="ParticleSystem356375"
ttt[226]="BOSSchuxianxg"
ttt[227]="winxg"
ttt[228]="kaizhanxg"
ttt[229]="TZ-chenggongxg"
ttt[230]="TZ-shibaixg"
ttt[231]="UI-shengjiechenggongxg"
ttt[232]="UI-dengjitishengxg"
ttt[233]="UI-qianghuadengji1xg"
ttt[234]="UI-qianghuadengji2xg"
ttt[235]="UI-qianghuadengji3xg"
ttt[236]="UI-bagua3"
ttt[237]="UI-renwu"
ttt[238]="chongzhichenggong"
ttt[239]="UI-shilian"
ttt[240]="UI-bagua4"
ttt[241]="UI-kai6"
ttt[242]="UI-lvsexg"
ttt[243]="UI-lansexg"
ttt[244]="UI-zisexg"
ttt[245]="UI-chesexg"
ttt[246]="UI-lianhua01"
ttt[247]="UI-bagua5"
ttt[248]="UI-bianqiang"
ttt[249]="UI-qianghchenggong"
ttt[250]="htai"
ttt[251]="stai"
ttt[252]="ltai"
ttt[253]="h"
ttt[254]="s"
ttt[255]="l"
ttt[256]="UI-jianying"
ttt[257]="UI-shengjichenggong"
ttt[258]="UI-shengjishibai"
ttt[259]="jia5"
ttt[260]="UI-chenggongxg"
ttt[261]="UI-techenggongxg"
ttt[262]="UI-feichangchenggongxg"
ttt[263]="UI-wanmei"
ttt[264]="UI-fulinglv"
ttt[265]="UI-fulinglan"
ttt[266]="UI-fulingzi"
ttt[267]="UI-fulingcheng"
ttt[268]="UI-fulingchenggong"
ttt[269]="Boss-zibao"
ttt[270]="Boss-zhaohuan"
ttt[271]="UI-zhandoudaojian"
ttt[272]="UI-zhaguanray"
ttt[273]="jia1yf"
ttt[274]="jianyiyf"
ttt[275]="bosspan"
ttt[276]="bossbf"
ttt[277]="A-ck1"
ttt[278]="A-ck2"
ttt[279]="A-dz2"
ttt[280]="A-xz1"
ttt[281]="A-diaonvxz"
ttt[282]="A-diaonvdz"
ttt[283]="A-xmwqdz"
ttt[284]="A-xiangwentianxz"
ttt[285]="A-xiangwentiandz"
ttt[286]="A-qingyifuwang"
ttt[287]="G-hlb1"
ttt[288]="G-hlb2"
ttt[289]="G-lmc2"
ttt[290]="G-dz1"
ttt[291]="G-xz1"
ttt[292]="G-dz2"
ttt[293]="G-ydds2"
ttt[294]="G-lmcdz"
ttt[295]="G-mjstxz"
ttt[296]="G-mjstdz"
ttt[297]="G-baimeiyingwangxz"
ttt[298]="G-baimeiyingwangdz"
ttt[299]="H-tbg1"
ttt[300]="H-tbg2"
ttt[301]="H-dz2"
ttt[302]="H-xz1"
ttt[303]="H-dz3"
ttt[304]="H-xz3"
ttt[305]="H-dz5"
ttt[306]="H-xz5"
ttt[307]="H-dfbb"
ttt[308]="H-qiaofeng2"
ttt[309]="H-tianbgxz"
ttt[310]="H-tianbgdz"
ttt[311]="H-xiexunxz"
ttt[312]="H-xiexundz2"
ttt[313]="H-xiexundz"
ttt[314]="H-fanyaoxz"
ttt[315]="H-fanyaodz"
ttt[316]="H-guojingxz"
ttt[317]="H-guojingdz"
ttt[318]="L-jf1"
ttt[319]="L-xz1"
ttt[320]="L-h2"
ttt[321]="L-ybqxg"
ttt[322]="L-mdxxz"
ttt[323]="L-mdxdz"
ttt[324]="L-miaorenfengxz"
ttt[325]="L-miaorenfengdz"
ttt[326]="L-xuzhudz"
ttt[327]="B-xz1"
ttt[328]="B-lhcxg"
ttt[329]="B-yuelingshanxz"
ttt[330]="B-yuelingshandz"
ttt[331]="B-zzrdz"
ttt[332]="B-zhouzhiruoxz"
ttt[333]="B-zhouzhiruo"
ttt[334]="B-yilinxz"
ttt[335]="B-yilindz"
ttt[336]="A-dz1"
ttt[337]="A-ryyxdz"
ttt[338]="A-ryydz"
ttt[339]="A-bydz1"
ttt[340]="A-bydz2"
ttt[341]="A-bydz4"
ttt[342]="H-bydz1"
ttt[343]="H-qf-2"
ttt[344]="H-dz4"
ttt[345]="L-bydz1"
ttt[346]="L-dz1"
ttt[347]="L-sxh2"
ttt[348]="L-ybq2"
ttt[349]="pubu66"
ttt[350]="B-bydz2"
ttt[351]="B-mrfdz"
ttt[352]="B-bbbbb"
ttt[353]="B-bzd2"
ttt[354]="G-yyz"
ttt[355]="H-yangxdz"
ttt[356]="A-xidudz"
ttt[357]="L-huanglxdz"
ttt[358]="G-hqgdzd"
ttt[359]="yunxuan"
ttt[360]="chenmo"
ttt[361]="H-liqiushuiqg"
ttt[362]="bishashanguang"
ttt[363]="yindaohuadong"
ttt[364]="huadong"
ttt[365]="shoudianji"
ttt[366]="bishaqiu"

cccc = 1
function OnPressxxxbtn(self)
	if (cccc % 3) == 0 then
		local x = randNum(540)
		local y = randNum(860)
		local fxi = randNum(367)
		local fx = FXContainer:addControl("ParticleView");
		fx:setTag("0")
		fx:setParticleViewUIGroup()
		fx:setSize(10,10)
		fx:setPosition(x, y)
		fx:setHide(false)
		fx:setParticleAciton("ui-1")
		fx:setParticleLoop(-1)
	else
		for i = 0, 0 do
			local x = randNum(540)
			local y = randNum(860)
			local fxi = randNum(367)
			local fx = FXContainer:addControl("ParticleView");
			fx:setTag("0")
			fx:setParticleViewUIGroup()
			fx:setSize(10,10)
			fx:setPosition(x, y)
			fx:setHide(false)
			--fx:setParticleAciton(ttt[fxi])
			fx:setParticleAciton("UI-chouheng1")
			fx:setParticleLoop(-1)
		end
	end
	cccc = cccc + 1
end
-- *************************************************
-- 检查资源包 start
-- *************************************************
-- ShouldShowGetDownloadRewardTip = false                  --本次是否需要领取奖励 
DownLoadSuccessStatusTable = {}
DownLoadSuccessStatusTable[1] = {}
DownLoadSuccessStatusTable[1].type = kResourceAddonTypeRole
DownLoadSuccessStatusTable[1].successed = false
DownLoadSuccessStatusTable[2] = {}
DownLoadSuccessStatusTable[2].type = kResourceAddonTypeChapter
DownLoadSuccessStatusTable[2].successed = false
DownLoadSuccessStatusTable[3] = {}
DownLoadSuccessStatusTable[3].type = kResourceAddonTypeUI
DownLoadSuccessStatusTable[3].successed = false

--点击下载的统计
ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT = "role_resource_download_choise_event"
ResourceDownloadEventTable = {}
ResourceDownloadEventTable["role_resource_download_choise_event_ok"]       = 70000
ResourceDownloadEventTable["role_resource_download_choise_event_cancel"]   = 70001
--检查是否该显示人物包提示下载页面
function CheckShouldShowResourceDownload()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    XCLOG("player_info  >>>  ... " .. jsonStr)
    local playerInfo = json4lua_decode(jsonStr)
    if  GetIsForAppStoreReview()==false and playerInfo.level >= GetGlobalSettingsValueByKey( "ResourceRoleDownLoadTipLevel" ) and StartResourceAddonCheck(kResourceAddonTypeRole) == false then
        --提示玩家进行人物资源包下载(IOS提审的时候不能显示)
        ShowDownLoadResourceAddOnTip()
        return true
    end
    return false
end
function InitCheckResourcePanelView()
    ResourceDownloadTipView = MainWindow_ResourceDownloadTipView
    ResourceDonwLoadTipContent = MainWindow_ResourceDownloadTipView_Content
    ConfirmButtonLabel = MainWindow_ResourceDownloadTipView_ConfirmButtonLabel
    -- CancelButtonLabel = MainWindow_ResourceDownloadTipView_CancelButtonLabel
    WifiTipLabel = MainWindow_ResourceDownloadTipView_TipLabel
    ResourceDonwLoadTipContent:rtClear()
    ResourceDonwLoadTipContent:rtAppendText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_title") .. "\n", "Default-18", 18,"ffffffff")
    ResourceDonwLoadTipContent:rtAppendText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_content"),"Default-18", 18 ,"ffffffff")
    WifiTipLabel:setText( GetMultiLang("ml_GeneralLang&&resource_download_tip_role_wifi_content") )
    ConfirmButtonLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )
    -- CancelButtonLabel:setText( GetMultiLang("ml_GeneralLang&&cancle") )
    ConfirmButtonLabel:setTouchEnable(0)
    -- CancelButtonLabel:setTouchEnable(0)
    if CurChannelID==CHANNEL_APP_STORE then
        --Appstore不下载UI和地图资源包
        DownLoadSuccessStatusTable[2].successed = true
        DownLoadSuccessStatusTable[3].successed = true
    end
end
function OnConfirmRerouscePackDownLoad()
    
    OnDownLoadResourceConfirmed()
    ResourceDownloadTipView:setHide(true)
    local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
    local key = ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT
    if ReadDataFromDisk( dataType, key )~="1" then
        --统计下载资源面吧的点击选择，每个帐号仅统计一次
        XCLOG( ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT .. "ok")
        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_ok" ) ] )
        WriteDataToDisk( dataType, key, "1" )
    end
end
function OnCancelRerouscePackDownLoad()
    ResourceDownloadTipView:setHide(true)
    StartLoadGame()
    local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
    local key = ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT
    if ReadDataFromDisk( dataType, key )~="1" then
        XCLOG( ROLE_RESOURCE_DOWNLOAD_CHOISE_EVENT .. "_cancel")
        --统计下载资源面吧的点击选择，每个帐号仅统计一次
        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_cancel" ) ] )
        WriteDataToDisk( dataType, key, "1" )
    end
end
function ShowDownLoadResourceAddOnTip()
    XCLOG( "Enter ShowDownLoadResourceAddOnTip")
    ResourceDownloadTipView:setHide(false)
end

-- 确定开始资源下载
function OnDownLoadResourceConfirmed()
    XCLOG( "Enter OnDownLoadResourceConfirmed")
    if CheckResourceAddonJobState(kResourceAddonTypeRole)==false then
        -- 校验之前是否点击过下载
        -- ShouldShowGetDownloadRewardTip = true
        SetupUserAddonPreference(kResourceAddonTypeRole,OnSetupUserAddonPreferenceCallback )
    else
        --在后台有过下载记录，开始下载
        DownloadResourceAddon(not(DownLoadSuccessStatusTable[1].successed), not(DownLoadSuccessStatusTable[2].successed), not(DownLoadSuccessStatusTable[3].successed))
    end
end

-- 资源下载【后台校验】回调
function OnSetupUserAddonPreferenceCallback( success )
    XCLOG( "Enter OnSetupUserAddonPreferenceCallback")
    if success==true then
        --成功，开始下载
        DownloadResourceAddon( not(DownLoadSuccessStatusTable[1].successed), not(DownLoadSuccessStatusTable[2].successed), not(DownLoadSuccessStatusTable[3].successed) ) 
    else
        --失败
        ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_preference_failed"), 1 )
    end
end
--资源下载完成
function OnDownLoadResourceComplete()
    XCLOG( "Enter OnDownLoadResourceComplete")
    --进行资源校验
    local resourceTypeLength = #DownLoadSuccessStatusTable
    local allSuccessed = true
    for i=1,resourceTypeLength do
        if CheckResourceAddonFlagFromStorage( DownLoadSuccessStatusTable[i].type )==true or DownLoadSuccessStatusTable[i].successed==true then
            DownLoadSuccessStatusTable[i].successed = true
        else
            allSuccessed = false
        end
    end
    if allSuccessed==false then 
        XCLOG( "allSuccessed false ")
        ShowMessage(parrentView, "tip", nil, GetMultiLang("ml_GeneralLang&&resource_download_tip_role_failed"), "", "", ShowDownLoadResourceAddOnTip, nil, true )
    else
        XCLOG( "allSuccessed true ")
        StartLoadGame()
    end
end
function StartLoadGame()
    RedressArenaTitle()
    GameInitialization()
    local curType = 3
    SubmitGameRoleInfo(curType)
end
-- *************************************************
-- 台湾ios快速登入
-- *************************************************
function OnTWQuickStartBtnClick( self )
    ShowMessage(MainWindow, "quickStart", nil, "使用一鍵登入時，未免賬號遺失問題，請務必記住角色名稱和設置內的UID，否則賬號遺失將無法找回。", nil, nil, SendQuickStartRequest, nil)
end
function SendQuickStartRequest( )
    local currentUserId = OldSaveData["TW_USERID"]
    XCLOG("OnTWQuickStartBtnClick currentUserId: " .. tostring(currentUserId))
    if currentUserId ~= nil  then
        XCLOG("OnTWQuickStartBtnClick has logined")
        local dataStr = "\"gamecode\":\"" .. "cutefighters" .. "\",\"userid\":\"" .. currentUserId .. "\""
        local interface = "quick_login.php"
        sendBackEndLoginRequest(thisGroup, interface, dataStr, "QuickStartEnd", 1)
    else
        XCLOG("OnTWQuickStartBtnClick first login")
        local dataStr = "\"gamecode\":\"" .. "cutefighters" .. "\""
        local interface = "quick_register.php"
        sendBackEndLoginRequest(thisGroup, interface, dataStr, "QuickStartEnd", 1)
    end
end
function QuickStartEnd( msgid, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnTWQuickStartBtnClick ec: " .. ec)
    XCLOG("OnTWQuickStartBtnClick ec: " .. ud)
    XCLOG("OnTWQuickStartBtnClick ec: " .. str)
    if ec == 0 then
        local data = json4lua_decode(str)
        OldSaveData["TW_USERID"] = data.userid
        local bos = ByteArrayOutputStream()                                                                       
        bos:writeUTF8( data.userid )
        bos:writeUTF8( data.sessionid )
        bos:writeUTF8( "" )
        local bis = OutputStreamToInputStream( bos )
        OnEventDealWithPlatformLogin(bis, CHANNEL_APP_TW )
    end
end

-- *************************************************
-- facebook登入
-- *************************************************
function OnFBLogin( self )
    PlatformFbLogin()
end
-- *************************************************
-- 游戏登出重置状态
-- *************************************************
function ResetGameLoginStatus()
    if CurChannelID == CHANNEL_ANDROID_TW or CurChannelID == CHANNEL_ANDROID_TWTY then
        PlatformANTWResetLoginFlag()
    elseif CurChannelID == CHANNEL_APP_TW or CurChannelID == CHANNEL_APP_TWTY then
        PlatformAPPTWClearLoginFlag()
    -- elseif CurChannelID == CHANNEL_APP_YN or CurChannelID == CHANNEL_APP_YN2 or CurChannelID == CHANNEL_APP_YN3 then
    --     PlatformAPPYNResetLoginFlag()
    -- elseif CurChannelID == CHANNEL_ANDROID_YN or CurChannelID == CHANNEL_ANDROID_YN2 or CurChannelID == CHANNEL_ANDROID_YN3 then
    --     PlatformANYNResetLoginFlag()
    -- elseif CurChannelID == CHANNEL_WIN_PHONE_8_YN or CurChannelID == CHANNEL_WIN_PHONE_8_YN2 or CurChannelID == CHANNEL_WIN_PHONE_8_YN3 then
    --     PlatformWP8YNResetLoginFlag()
    elseif CurChannelID == CHANNEL_WIN_PHONE_8_SF or CurChannelID == CHANNEL_WIN_PHONE_8_SF_MZZB then
        PlatformWP8YNResetLoginFlag()
    -- elseif CurChannelID == CHANNEL_ANDROID_TWLZ then
    --     PlatformTWANLZLoginFlag()
    -- elseif CurChannelID == CHANNEL_ANDROID_COOINS_TW then
    --     PlatformTWCOOINSLoginFlag()
    -- elseif CurChannelID == CHANNEL_ANDROID_IPART_TW then
    --     PlatformTWIPARTLoginFlag()
    -- elseif channelID == CHANNEL_ANDROID_IDN then
    --     PlatformANIDNLoginFlag()
    -- elseif channelID == CHANNEL_ANDROID_U9 then
    --     PlatformANU9LoginFlag()
    elseif channelID == CHANNEL_ANDROID_SF or channelID == CHANNEL_ANDROID_SF2 or IsInSFPlatform() then
        PlatformANSFLoginFlag()
    elseif IsInChinaJHHYPlatForm() == true then
        PlatformJHHYNLoginFlag() 
    end
end

function InitStartButtonSize( )
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    XCLOG("ok in InitStartButtonSize... subChannelID:" .. tostring(subChannelID))
    XCLOG("ok in InitStartButtonSize... CurChannelID:" .. tostring(CurChannelID))
    if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND or CurChannelID == CHANNEL_ANDROID_USA or CurChannelID == CHANNEL_APPSTORE_EN or CurChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannelID == CHANNEL_WIN_PHONE_8_US or 
        CurChannelID == CHANNEL_WIN_PHONE_8_EU or CurChannelID == CHANNEL_WIN_PHONE_8_AU or CurChannelID == CHANNEL_ANDROID_EN_KH or CurChannelID == CHANNEL_IOS_ENUS or CurChannelID == CHANNEL_ANDROID_ENUS or 
        CurChannelID == CHANNEL_ANDROID_EN_M50 or CurChannelID == CHANNEL_IOS_EN_M50 then
        XCLOG("ok in InitStartButtonSize... A")
        MainWindow_EnterGameView_StartGameBg:setSize(223,210)
        EnterGameIcon:setSize(220,95)
        EnterGameIcon:setPosition(37,715)
    elseif CurChannelID == CHANNEL_APP_TW or CurChannelID == CHANNEL_ANDROID_IPART_TW or CurChannelID == CHANNEL_ANDROID_TW or CurChannelID == CHANNEL_ANDROID_58PAY or 
        CurChannelID == CHANNEL_ANDROID_TWLZ or CurChannelID == CHANNEL_ANDROID_JODO_TW or CurChannelID == CHANNEL_ANDROID_COOINS_TW then
            XCLOG("ok in InitStartButtonSize... B")
        MainWindow_EnterGameView_StartGameBg:setSize(223,210)
        EnterGameIcon:setSize(138,167)
        EnterGameIcon:setPosition(77,680)
    elseif IsYNPlatformChannel() then
        XCLOG("ok in InitStartButtonSize... C")
        if subChannelID == SUBCHANNEL_APP_MKH4EN or subChannelID == SUBCHANNEL_ANDROID_MKH4EN then
            MainWindow_EnterGameView_StartGameBg:setSize(223,210)
            EnterGameIcon:setSize(220,95)
            EnterGameIcon:setPosition(37,715)
        else
            EnterGameIcon:setSize( 236, 184 )
            EnterGameIcon:setPosition(28,665)
        end
        HidePiFeng()
    elseif CurChannelID==CHANNEL_IOS_IDN or CurChannelID==CHANNEL_ANDROID_IDN then
        --设置印尼的开始游戏按钮大小和位置
        XCLOG("ok in InitStartButtonSize... D")
        XCLOG("Enter Set Indonisia start icon")
        EnterGameIcon:setSize( 138, 167 )
        EnterGameIcon:setPosition(77,688)
    elseif CurChannelID==CHANNEL_IOS_MYANMAR or CurChannelID==CHANNEL_ANDROID_MYANMAR then
        XCLOG("ok in InitStartButtonSize... E")
        MainWindow_EnterGameView_StartGameBg:setSize(223,210)
        MainWindow_EnterGameView_EnterGameIcon:setSize(138,167)
        MainWindow_EnterGameView_EnterGameIcon:setPosition(73,678)
    else
        XCLOG("ok in InitStartButtonSize... F")
        MainWindow_EnterGameView_StartGameBg:setSize(223,210)
        MainWindow_EnterGameView_EnterGameIcon:setSize(138,167)
        MainWindow_EnterGameView_EnterGameIcon:setPosition(77,680)
    end
end

-----印尼显示左下角圆球点击事件
function OnShowmmogView(self)
    XCLOG("ok in OnShowmmogVIew")
    ShowmmogView()
end
function ShowmmogBall()
    MainWindow_EnterGameView_IDNmmogBall:setHide(false)
end
function HidemmogBall()
    MainWindow_EnterGameView_IDNmmogBall:setHide(true)
end
--****************************************
-- Login Window Background Image Config
--****************************************
function SetupBackgroundImage(curChannel)
    if LoginWindowBackgroundImageIsCustomized[curChannel] == true then
        local fn = "png/ui/windows/LoginWindow/" .. LoginWindowBackgroundImageMainName .. "_" .. tostring(curChannel) .. ".png"
        thisGroup:RetainImage(fn)
        MainWindow_EnterGameView_Bg:setImage(fn)
    end
end
--****************************************
-- Login show health message
--****************************************
function ShowHealthMessage()
    if IsInChinaJHHYPlatForm() == true then 
        HealthMessage1:setHide(false)
        HealthMessage2:setHide(false)
        HealthMessage1:setText(GetMultiLang("ml_LoginWindow&&HealthMessage1"))
        HealthMessage2:setText(GetMultiLang("ml_LoginWindow&&HealthMessage2"))
    else
        Version:setX(Version:getX() + 100)
        Version:setY(Version:getY() + 30)
        BuildLabel:setX(BuildLabel:getX() - 100)
        BuildLabel:setY(BuildLabel:getY() + 60)
    end
end



--****************************************
-- Account Deletion
--****************************************

function OnDelAccountBtnClicked()
    ShowMessage(MainWindow, "DelAcc", nil, "Bạn đồng ý chia tay tài khoản của mình sao ?", "Chia Tay", "Nghĩ Lại", DoubleCheckAccountDelete, DoubleCheckAccountDeleteUserCanceled, true, "Xóa Tài Khoản" )
    -- ShowMessage(parrentView, Tag, params, contentInfo, okBtnLabel, cancleBtnLabel, OkClickedFunction, CancleClickedFunction, needCancleBtn, title)
end

function DoubleCheckAccountDelete()
    MainWindow:setDelayEvent(0.5, "DoubleCheckAccountDeleteShowMessage", 0)
end

function DoubleCheckAccountDeleteUserCanceled()
end

function DoubleCheckAccountDeleteShowMessage()
    ShowMessage(MainWindow, "DelAcc2", nil, "Bạn chắc chắn chưa ? Chúng ta hẹn gặp lại nhau ở 1 Huyễn Mộng khác !", "Chia Tay", "Nghĩ Lại", ToSendDelAccountRequest, DoubleCheckAccountDeleteUserCanceled, true, "Xóa Tài Khoản" )
end

function ToSendDelAccountRequest()
    MainWindow:setDelayEvent(0.5, "SendDelAccountRequest", 0)
end

function SendDelAccountRequest()
    XCLOG("SendDelAccountRequest  CurSelectIDKey : " .. tostring(CurSelectIDKey))
    XCLOG("SendDelAccountRequest  subChannel : " .. tostring(subChannelID))
    local dataStr = nil
    local interface = "delete-account-confirmed"
    local uuid = LoginData.uuid
    
    local vn_ts = getCurrTime() * 1000
    local md5Str = tostring(uuid)..YNMKH_Client_ID..YNMKH_Client_Secret_ID..vn_ts
    XCLOG("SendDelAccountRequest  getCurrTime() : " .. tostring(getCurrTime()))
    dataStr = "\"uuid\":\"" .. uuid .. "\",\"client_id\":\"" .. YNMKH_Client_ID .. "\",\"sign\":\"" .. GetMD5(md5Str) .. "\",\"vn_ts\":\"" .. vn_ts .. "\"" 
    
    XCLOG("SendDelAccountRequest dataStr : " .. dataStr)
    MainWindow:setEnable(false)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "OnSendDelAccountRequestCallBack", 1)
end


function OnSendDelAccountRequestCallBack(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnSendDelAccountRequestCallBack str : " .. str )
    XCLOG( "ec : " .. ec)
    if (ec == 0) then
        LoginData = nil
        CurLoginEndData = nil
        LoginSuccessFlag = false --登录是否成功
        CurId = nil       --当前账号
        CurAccountType = nil
        CurPassWord = nil --当前密码
        MainWindow:setDelayEvent(0.5, "CleanUIAfterAccountDeletion", 0)
    else

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_LoginWindow&&loginError11"), nil, nil, nil, nil, false)
    end
    MainWindow:setEnable(true)
end

function CleanUIAfterAccountDeletion()
    MainWindow_IdManagerView_MKHIdLoginView_DelAccountBtn:setHide(true)
    MainWindow_IdManagerView_MKHIdLoginView_AccountEditor:editorClear()
    MainWindow_IdManagerView_MKHIdLoginView_PasswordEditor:editorClear()
    MainWindow_EnterGameView_EnterGameIdLabel:setText(GetMultiLang("ml_IdManagerWindow&&account"))
    MainWindow_EnterGameView_EnterGameZoneLabel:setText(GetMultiLang("ml_LoginWindow&&zone"))
end