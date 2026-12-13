

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************

ShouldPlayStoryLineDEMO = false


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
SELECT_HERO_TAI_EFFECT[1] = "l"
SELECT_HERO_TAI_EFFECT[2] = "h"
SELECT_HERO_TAI_EFFECT[3] = "s"

SELECT_HERO_EFFECT = {}
SELECT_HERO_EFFECT[1] = "htai"
SELECT_HERO_EFFECT[2] = "stai"
SELECT_HERO_EFFECT[3] = "ltai"

HeroDesc = {}
HeroDesc[1] = "雷系：震慑万物，正天地之气，惩世间奸邪。"
HeroDesc[2] = "火系：侵袭掠扰，迅烈刚猛，不可遏止。"
HeroDesc[3] = "水系：虚纳万物而倒映七彩，无意得失而唱绝天响。"


CurId = nil
CurPassWord = nil
OldSaveIDData = nil

AreaData = nil
CurArea = nil
OldSaveAreaData = nil

CurUserId = nil
CurSelectIDKey = nil

QuickIDFlag = nil
IconPlayFlag = nil

OldSaveData = nil
Logined = nil

LONG = 500
SHORT = 200

-- AllSelectCardId = {1012, 1004, 1008}
-- RealId = {1009, 1001, 1005}
AllSelectCardId = {412, 384}  --选择时显示高星级cardId
RealId = {409, 381}           --发送给后台时选则角色Id为低星级的cardId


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
IsShowVersion = true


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

testflag = false

function onShow()
	if testflag == true then
    	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    end
    testflag = true



    if (Logined) then
        HidePlatformToolsBar()
    else
        ShowPlatformToolsBar()
    end


    if (Logined) then
        InitCurArea()
        RefreshBottomSelectView()
    end


    MainWindow:setEnable(true)
    MainWindow:setHide(false)
    MainWindow2:setHide(true)
    HideAllView()
    QuickStartView:setHide(false)

    InitData()


    if (ChangeDefaultIdFlag) then
        ChangeDefaultIdFlag = false
        OnChangeQuickIDClick()
    end

    PauseBackgroundMusic()

    GuideStep = 0

end

function onHide()
    QuickStartHide(true)
    QuickIDFlag = false
    SelectHeroFlag = false
    IconPlayFlag = nil
    ResumeBackgroundMusic()
end

function onLoad()
    thisGroup:addListener("DataCenter")
    thisGroup:addListener("NetWork")
    
    thisGroup:addListenerMsgRange(EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE, EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_DEFAULT_ID, EVENT_CHANGE_DEFAULT_ID)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM91_LOGIN, EVENT_CHANNEL_PLATFORM91_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_TB_LOGIN, EVENT_CHANNEL_PLATFORM_TB_LOGIN)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_PP_LOGIN, EVENT_CHANNEL_PLATFORM_PP_LOGIN)

    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_APP_ON_VIDEO_PLAY_END, EVENT_APP_ON_VIDEO_PLAY_END)
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST, EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST)
    thisGroup:addListenerMsgRange(EVENT_RESOURCE_DOWNLOAD_FINISHED, EVENT_RESOURCE_DOWNLOAD_FINISHED)

	GeneralInitialization()
	CancelVideoBtn:setHide(true)
    thisGroup:setHide(false)


    toggleGameInitDebugMode(true)

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    -- LeftPartView = MainWindow_LeftPart
    -- RightPartView = MainWindow_RightPart

    QuickStartView = MainWindow_QuickStartView
    QuickStartIcon = MainWindow_QuickStartView_QuickStartIcon
    EnterGameIcon = MainWindow_QuickStartView_EnterGameIcon

    CreateIDView = MainWindow_CreateIDView
    IDEditor = MainWindow_CreateIDView_IDEditor
    PassWordEditor = MainWindow_CreateIDView_PassWordEditor
    CheckPassWordEditor = MainWindow_CreateIDView_CheckPassWordEditor

    ResetIDView = MainWindow_ResetIDView
    ResetIDEditor = MainWindow_ResetIDView_IDEditor
    ResetPassWordEditor = MainWindow_ResetIDView_PassWordEditor
    ResetCheckPassWordEditor = MainWindow_ResetIDView_CheckPassWordEditor

    LoginView = MainWindow_LoginView
    LoginIDEditor = MainWindow_LoginView_IDEditor
    LoginIDEditor:setText("190000010")
    LoginPassWordEditor = MainWindow_LoginView_PassWordEditor

    SelectAreaView = MainWindow_SelectAreaView
    AreaScrollView = MainWindow_SelectAreaView_AreaScrollView

    ChangeIDView = MainWindow_ChangeIDView
    IDScrollView = MainWindow_ChangeIDView_IDScrollView

    -- ChangeQuickIdBtn = MainWindow_LoginView_ChangeQuickIdBtn

    BottomSelectAreaLabel = MainWindow_SelectAreaBottomView_SelectAreaLabel
    BottomSelectAreaChange = MainWindow_SelectAreaBottomView_SelectAreaChange
    NewIcon = MainWindow_SelectAreaBottomView_NewIcon

    BottomSelectIDLabel = MainWindow_SelectIDBottomView_SelectIDLabel
    BottomSelectIDChange = MainWindow_SelectIDBottomView_SelectIDChange

    CreateIDBottomView = MainWindow_CreateIDBottomView
    SelectIDBottomView = MainWindow_SelectIDBottomView
    SelectAreaBottomView = MainWindow_SelectAreaBottomView

    BottomSelectIDChange:setHide(true)
    NewIcon:setHide(true)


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

    MainWindow_CreateIDView_OkBtnLabel:setEnable(false)
    MainWindow_CreateIDView_CancleBtnLabel:setEnable(false)

    MainWindow_ResetIDView_ChangeBtnLabel:setEnable(false)
    MainWindow_ResetIDView_CancleBtnLabel:setEnable(false)

    MainWindow_LoginView_LoginBtnLabel:setEnable(false)
    MainWindow_LoginView_CancleBtnLabel:setEnable(false)
    --MainWindow_LoginView_ChangeIdLabel:setEnable(false)

    ScrollUpButton = MainWindow2_ScrollUpButton
    ScrollDownButton = MainWindow2_ScrollDownButton
    ScrollUpBtnTable = {MainWindow2_ScrollUpButton_UpButton1,MainWindow2_ScrollUpButton_UpButton2,MainWindow2_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {MainWindow2_ScrollDownButton_DownButton1,MainWindow2_ScrollDownButton_DownButton2,MainWindow2_ScrollDownButton_DownButton3}

    -- MainWindow_LoginView_ChangeQuickIdBtn_Label:setEnable(false)

    MainWindow2_BigHeroView:setAlpha(100)

    local curResVer = DataCenterGetResourceVersion()

    if (IsShowVersion) then
        MainWindow_Version:setHide(false)
    else
        MainWindow_Version:setHide(true)
    end


    MainWindow_Version:setText(getAppVersion() .. "." .. curResVer)


    local channelID = getConfig("channel")
    --if channelID ~= CHANNEL_APP_STORE then
        CreateIDBottomView:setHide(true)
        --SelectIDBottomView:setHide(true)
        --SelectAreaBottomView:setX((MainWindow:getWidth() - SelectAreaBottomView:getWidth()) / 2)
    --end

    TimerInitialization()
    InitCheckResourcePanelView()
end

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


function InitButtonTimer()
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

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


function RedressArenaTitle()
    local v = 1
    local jsonstr = json4lua_encode(v)
    DataCenterUpdateUserArchiveObject("UserArchive&&player_info&&title", jsonstr)
end

function onEvent(msgid, is)

    if msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        --loadUser结束后调用
        XCLOG("ok in EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE")
        if CheckShouldShowResourceDownload()==true then
            MainWindow:setEnable(true)
            ShowDownLoadResourceAddOnTip()
        else
            RedressArenaTitle()
            GameInitialization()
            SubmitGameRoleInfo()
        end

    elseif msgid == EVENT_CHANGE_DEFAULT_ID then

        ChangeDefaultIdFlag = true
        
    elseif msgid == EVENT_CHANNEL_PLATFORM91_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM91_LOGIN")
        MainWindow:setEnable(true)
    	if is:available() then
			OnEventDealWithPlatformLogin(is, CHANNEL_IOS_91)
		end

    elseif msgid == EVENT_CHANNEL_PLATFORM_TB_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_TB_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_TB)
        end

    elseif msgid == EVENT_CHANNEL_PLATFORM_PP_LOGIN then
        XCLOG("ok in EVENT_CHANNEL_PLATFORM_PP_LOGIN")
        MainWindow:setEnable(true)
        if is:available() then
            OnEventDealWithPlatformLogin(is, CHANNEL_IOS_PP)
        end

    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG("ok in EVENT_GAME_LOG_OUT")



        MainWindow:setEnable(true)
        local ec = is:readInt()
        if (ec == ERROR_CODE_OTHER_LOGIN) then
            if (IdErrorShowFlag ~= true) then
                IdErrorShowFlag = true
                ShowMessage(MainWindow, "idErrorTip", nil, "您的账号已在别处登录", nil, nil, IdErrorTipClick, nil, false)
                -- ShowMessage(MainWindow, "idErrorTip", nil, "网络异常", nil, nil, IdErrorTipClick, nil, false)
            end
        elseif (ec == ERROR_CODE_WEI_HU) then

            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, "服务器维护中 ...", nil, nil, IdErrorTipClick, nil, false)

        elseif (ec == ERROR_CODE_NEED_UPDATE) then

            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, "资源版本有更新，请点击确定开始更新", nil, nil, RestartGame, nil, false)

        elseif (ec == ERROR_CODE_12_HOUR_REFRESH) then

            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, "网络异常，请重登游戏", nil, nil, IdErrorTipClick, nil, false)

        elseif (ec == ERROR_CODE_ID_LOCKED) then

            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, "您的账号已经被冻结", nil, nil, IdErrorTipClick, nil, false)

        elseif (ec == ERROR_CODE_NOT_DO_THINGS) then

            ShowMessage(MainWindow, "idErrorTip" .. ec, nil, "您长时间未进行操作，请重新登录", nil, nil, IdErrorTipClick, nil, false)
        end

        if (Logined) then

            HidePlatformToolsBar()

            LoginOutStart()
        end
    
    elseif msgid == EVENT_APP_ON_VIDEO_PLAY_END then

        if (SelectHeroFlag) then
            ResumeBackgroundMusic()
            PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
        end

        CancelVideoBtn:setHide(true)
    
    elseif msgid == EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST then  
        XCLOG("OK IN onEvent .. msgid : EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST")

			local zone_str = is:readUTF8()
			AreaData = json4lua_decode(zone_str)
            XCLOG("zone_str  >>>>> " .. zone_str)

            local tempFlag = false
            for key in pairs(AreaData) do
                tempFlag = true
                break
            end

            if (tempFlag ~= true) then
                EnterGameIcon:setHide(true)
                ShowMessage(MainWindow, "tip", nil, "服务器获取失败，请稍后尝试", nil, nil, nil, nil, false)
                return
            end

			InitCurArea()
			InitView()
			-- MainWindow:setEnable(true)


    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED then
        --人物资源包下载完成 
        XCLOG( "Receive EVENT_RESOURCE_DOWNLOAD_FINISHED")
        OnDownLoadResourceComplete()
    end
end

function IdErrorTipClick()
    IdErrorShowFlag = false
end


function RestartGame()	
	IdErrorShowFlag = false
	TriggerResourceHotUpdate()
end



function OnEventDealWithPlatformLogin(is, targetChannel)
	XCLOG("OK IN OnEventDealWithPlatformLogin ...")
	local channelID = getConfig("channel")
	if channelID ~= targetChannel then
        ShowMessage(MainWindow, "tip", nil, "当前平台ID与目标平台ID不符", nil, nil, nil, nil, false)
		return
	end
	local UserID = is:readUTF8()
	local SessionID = is:readUTF8()
    local username = is:readUTF8()
    XCLOG("username : " .. tostring(username))
    local IDFA = getIDFA()

    local errorFlag = false
    local errorCodeStr = ""

    if (UserID == nil or UserID == "") then
        errorFlag = true
        errorCodeStr = errorCodeStr .. "0x01"
    end

    if (SessionID == nil or SessionID == "") then
        errorFlag = true
        errorCodeStr = errorCodeStr .. "0x02"
    end

    if (CurArea == nil) then
        errorFlag = true
        errorCodeStr = errorCodeStr .. "0x03"

    elseif (CurArea.zoneId == nil or CurArea.zoneId == "") then
        errorFlag = true
        errorCodeStr = errorCodeStr .. "0x04"

    end

    if (IDFA == nil) then
        IDFA = ""
    end

    if (errorFlag) then

        ShowMessage(MainWindow, "tip", nil, "游戏初始化参数异常: " .. errorCodeStr .. ", 请重新登录", nil, nil, GameInitError, nil, false)
        return
    end

    do return end

    MainWindow:setEnable(false)
    QuickStartView:setHide(true)

    
	local dataStr = "\"userid\":\"" .. UserID .. "\",\"session_key\":\"" .. SessionID .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. IDFA .. "\""
    if (username ~= nil) then
        dataStr = dataStr .. ",\"username\":\"" .. username .. "\""
    end
	XCLOG("OK IN OnEventDealWithPlatformLogin .. dataStr:" .. dataStr)
    local interface = "game_init.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)
end



function GameInitError()
    local channelID = getConfig("channel")
    if channelID == CHANNEL_IOS_91 then
    	Platform91Logout()
    elseif channelID == CHANNEL_IOS_TB then
    	PlatformTBLogout()
    elseif channelID == CHANNEL_IOS_PP then
        PlatformPPLogout()
    end
end


function DataCenterComp()
	XCLOG("OK IN DataCenterComp ..")
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    local table = nil
    if (jsonStr ~= nil) then
        table = json4lua_decode(jsonStr)
    end
    if (table == nil) then
        table = {}
    end
	XCLOG("OK IN DataCenterComp1 ..jsonStr:" .. jsonStr)

    local jsonStr1 = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    local playerInfo = json4lua_decode(jsonStr)
    XCLOG("OK IN DataCenterComp2 ..jsonStr1:" .. jsonStr1)

    XCLOG("playerInfo.level ___ " .. playerInfo.level)

    if (table == nil or playerInfo.level == 0) then
		XCLOG("OK IN DataCenterComp .. CALLING ShowSelectHeroView")
        ShowSelectHeroView()

    else
        GameInitialization()
    end

end

function ShowSelectHeroView()
    XCLOG(" in ShowSelectHeroView")

	if ShouldPlayStoryLineDEMO == true then
		StartStory()
		return
	end


    if (IsShowVideo) then
        SelectHeroFlag = true

        CancelVideoBtn:setHide(false)
        playVideo("video/intro2", "mp4")
    else

        ResumeBackgroundMusic()
        PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    end

    CurHero1Angle = 90
    SelectHeroIndex = 1
    InitSelectHeroView()

    MainWindow:setHide(true)
    MainWindow2:setHide(false)

    Addeffect(RoleEffectView[1], SELECT_HERO_TAI_EFFECT[1], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)
    Addeffect(RoleEffectView[2], SELECT_HERO_TAI_EFFECT[2], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)
    Addeffect(RoleEffectView[3], SELECT_HERO_TAI_EFFECT[3], -1, "effect", "EquipUpEffectEnd", false, 0, 600, nil, 0.9, 0.25)

    -- RoleEffectView[1]:setHide(true)
    RoleEffectView[2]:setHide(true)
    RoleEffectView[3]:setHide(true)

end


function GameInitialization()

    ShowPlatformToolsBar()


    DataCenterSetCustomData("zone_name", json4lua_encode(CurArea.name))
    XCLOG("zone_name  >>>>>  " .. CurArea.name)
    DataCenterSetCustomData("zone_open_time", CurArea.openTime)
    XCLOG("zone_open_time  >>>>>  " .. CurArea.openTime)

    DataCenterSetCustomData("zone_cur_id", CurArea.zoneId)
    XCLOG("zone_cur_id  >>>>>  " .. CurArea.zoneId)

    XCLOG("CurArea  data : " .. tostring(json4lua_encode(CurArea)))

    if CurArea.activityIds ~= nil then
        XCLOG("_____1.")
        DataCenterSetCustomData("zone_activityids", json4lua_encode(CurArea.activityIds))
        XCLOG("_____2.")
    end

    XCLOG("_____3.")
    DataCenterSetCustomData("user_num_uid", UserNumUid)
    XCLOG("_____4.")

    local json = DataCenterGetCustomData("user_num_uid")
    XCLOG("json : " .. json)
    XCLOG( "playerid : " .. json )

    RefreshAllHeroEquipData()
    RefreshAllHeroTrumpData()
    RefreshAllHeroAnimalData()


    if (OldSaveIDData ~= nil and OldSaveIDData[CurSelectIDKey] ~= nil) then

        local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")

        local playerData = json4lua_decode(jsonStr)
        OldSaveIDData[CurSelectIDKey].hashKey = playerData.hashKey

        SaveIDInDocuments()
    end

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    XCLOG("player_info  >>>  ... " .. jsonStr)
    local playerInfo = json4lua_decode(jsonStr)

    -- TGStatSetAccountID(playerInfo.hashKey)
    -- TGStatSetAccountName(playerInfo.customName)
    -- TGStatSetAccountLevel(playerInfo.level)
    -- TGStatSetGameServer(CurArea.name)

    local channelID = getConfig("channel")
    -- if channelID == CHANNEL_IOS_91 then
    --     TGStatSetAccountType(kAccountND91)

    -- elseif channelID == CHANNEL_APP_STORE then
    --     TGStatSetAccountType(kAccountRegistered)

    -- elseif channelID == CHANNEL_IOS_TB then
    --     TGStatSetAccountType(kAccountTB)
    
    -- elseif channelID == CHANNEL_IOS_PP then
    --     TGStatSetAccountType(kAccountPP)

    -- end


	StartGuideMode()

    QuickStartView:setHide(true)

    if (Logined) then
        sendEvent( EVENT_RELOAD_GAME, nil, "UIMainFrame")
        thisGroup:setHide(true)
        return
    end




    LoadGroup()

    XCLOG("end >>>>>>>>>>>>>")

    Logined = true
end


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


function InitData()
    InitSaveData()

--    InitSelectID()
--    InitAreaData() -- 不再需要了  服务器列表由ONEVENT事件传入
end

function InitAreaData()

   -- MainWindow:setEnable(false)
--
--    local dataStr = ""
--    local interface = "get_zones.php"
--    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitAreaDataEnd", 1)
end

function InitAreaDataEnd(msgid, is)

    --local ec = is:readInt()
--    local ud = is:readInt()
--    local str = is:readUTF8()
--
--    XCLOG( "str : " .. str )
--    XCLOG( "ec : " .. ec)
--
--    if (ec == 0) then
--
--		XCLOG("OK IN InitAreaDataEnd .. str :" .. str)
--        AreaData = json4lua_decode(str).zones
--
--        InitCurArea()
--        InitView()
--    else
--   		XCLOG("OK IN InitAreaDataEnd .. str :XXXXX")
--        ShowMessage(MainWindow, "tip", nil, "获取服务器失败", "重连", nil, InitAreaData, nil, false)
--
--    end
--
--    MainWindow:setEnable(true)

end

function InitSaveData()
    OldSaveData = {}

    local fis = FileInputStream("../Documents/SaveData")
    if fis:available() == 0 then
        OldSaveData = {}
        return
    end
    local str = fis:readUTF8()

    OldSaveData = json4lua_decode(str)

    if (OldSaveData == nil) then
        OldSaveData = {}
    end


    OldSaveIDData = OldSaveData.idData
    OldSaveAreaData = OldSaveData.areaData

XCLOG("type(OldSaveIDData) __ " .. type(OldSaveIDData))
end


function InitSelectID()
    if (OldSaveIDData == nil) then
        return
    end

    local oldTime = 0
    for key, value in pairs(OldSaveIDData) do
        if (value.time > oldTime) then

            CurSelectIDKey = key

            if (value.userid) then
                CurUserId = value.userid
            end

            CurId = value.id
            CurPassWord = value.pw

            oldTime = value.time
        end
    end
end



function InitView()

    HideAllView()
    ShowQuickStartView()
    RefreshBottomSelectView()
    RefreshBottomSelectAreaView()
    InitSound()

    if (ChangeDefaultIdFlag) then
        ChangeDefaultIdFlag = false
        OnChangeQuickIDClick()
    end

end

function InitSound()
    if (Logined) then
        return
    end

    if (OldSaveData.closeSound == 1 ) then
        MuteSound(true)
    end

    if (OldSaveData.closeMusic == 1 ) then
        MuteMusic(true)
    end

end


function OnBottomCreateIDClick()

    HideAllView()
    ShowCreateIDView()
end


function OnBottomSelectIDClick()

    HideAllView()
    ShowLoginView()
end


function OnBottomSelectAreaClick()

    HideAllView()
    ShowSelectAreaView()
end

function ShowQuickStartView()

   -- QuickStartView:setHide(false)
    QuickStartIconShow()

    if (QuickIDFlag == true) then
        CurSelectIDKey = "-1"
    end

    if (CurId == nil) then
        QuickStartIcon:setHide(false)
        EnterGameIcon:setHide(true)
        XCLOG(" EnterGameIcon:setHide(true)  .. ")
    else
        EnterGameIcon:setHide(false)
        QuickStartIcon:setHide(true)
        XCLOG(" EnterGameIcon:setHide(false)  .. ")
    end
end


function ShowCreateIDView()

    CreateIDView:setHide(false)

    IDEditor:setText("")
    PassWordEditor:setText("")
    CheckPassWordEditor:setText("")

end

function ShowLoginView(targetUid)

    LoginView:setHide(false)

    if (CurId == nil) then
        return
    end


    if (CurSelectIDKey == "-1") then

        -- ChangeQuickIdBtn:setHide(false)
    else

        -- ChangeQuickIdBtn:setHide(true)
    end


    if (targetUid ~= nil) then

        if (targetUid == "-1") then
            LoginIDEditor:setText(OldSaveIDData[tostring(targetUid)].id)
            LoginPassWordEditor:setText("******")
        else
            LoginIDEditor:setText(targetUid)
            LoginPassWordEditor:setText("")
        end

    else

        if (CurSelectIDKey == "-1") then
            LoginIDEditor:setText(OldSaveIDData[tostring(CurSelectIDKey)].id)
            LoginPassWordEditor:setText(OldSaveIDData[tostring(CurSelectIDKey)].pw)
        else
            LoginIDEditor:setText(CurId)
            LoginPassWordEditor:setText(CurPassWord)
        end

    end

end



function ShowSelectAreaView()

    SelectAreaView:setHide(false)
    AddAreaToList()

end



function OnCreateIDBtnClick()

    local userId = IDEditor:getText()
    local pw1 = PassWordEditor:getText()
    local pw2 = CheckPassWordEditor:getText()


    local a, num = string.gsub(userId, "%W", ".")

    if (string.len(userId) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, "请输入6~12位 英文/数字 账号", nil, nil, nil, nil, false)
        return
    end

    local firstWord = string.sub(userId, 1, 1)
    a, num = string.gsub(firstWord, "%A", ".")

    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, "账号请以字母开头", nil, nil, nil, nil, false)
        return
    end


    a, num = string.gsub(pw1, "%W", ".")

    if (string.len(pw1) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, "请输入6~12位 英文/数字 密码", nil, nil, nil, nil, false)
        return
    end

    if (pw1 ~= pw2) then
        ShowMessage(MainWindow, "tip", nil, "输入的两次密码不一致", nil, nil, nil, nil, false)
        return
    end


    CreateIDStart(userId, pw1)

end

function CreateIDStart(userId, pw)

    CurId = userId
    CurPassWord = pw

    MainWindow:setEnable(false)

    local dataStr = "\"username\":\"" .. userId .. "\",\"passwd\":\"" .. pw .. "\""
    local interface = "user_register.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "CreateIDEnd", 1)
end

function CreateIDEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "CreateIDEnd  str : " .. str )
    XCLOG( "ec : " .. ec)

    MainWindow:setEnable(true)

    if (ec == 0) then

        if (CurId ~= "") then

            CreateIDView:setHide(true)
            CurSelectIDKey = CurId
            ShowLoginView()
            RefreshBottomSelectView()

        else
            local table = json4lua_decode(str)
            XCLOG("str >>>>>..   " .. str)
            if (table.exist ~= nil and table.exist == 1) then
                ShowMessage(MainWindow, "tip", table, "您的设备已注册过默认账号，是否使用已有默认账号", "使用", nil, CreateIDEndQuickStart, CancleSelectExistID)
            else
                CreateIDEndQuickStart(table)
            end

        end

    elseif (ec == 1002) then
        ShowMessage(MainWindow, "tip", nil, "账号已存在", nil, nil, nil, nil, false)
    end

end

function CreateIDEndQuickStart(table)

    CurUserId = table.userid
    CurSelectIDKey = "-1"
    LoginStart()

end

function CancleSelectExistID()
    CurId = nil
end



function RefreshBottomSelectView()
    QuickIDFlag = nil

    if (CurId == nil) then
        BottomSelectIDChange:setHide(true)
        BottomSelectIDLabel:setX(0)
        BottomSelectIDLabel:setText("登录已有账号")
        return
    end

    local text
    if (CurSelectIDKey == "-1") then
        QuickIDFlag = true
        text = "账号:" .. OldSaveIDData[tostring(CurSelectIDKey)].id
    else
        text = "账号:" .. CurId
    end

    BottomSelectIDLabel:setText(text)
    BottomSelectIDLabel:setX(-25)

    local labelX = BottomSelectIDLabel:getX()
    local labelW = BottomSelectIDLabel:getWidth()
    local TextW = BottomSelectIDLabel:checkLabelStrWidth(text)

    local iconTargetX = labelX + labelW/2 + TextW/2 + 4

    BottomSelectIDChange:setX(iconTargetX)

    BottomSelectIDChange:setHide(false)
end

function InitCurArea()
	XCLOG("OK IN InitCurArea.. ")
    if (OldSaveAreaData ~= nil) then
    	XCLOG("OK IN InitCurArea.. 1")
        local time = 0
        for key, value in pairs(OldSaveAreaData) do
            if (value.time > time) then

                CurArea = value
                time = value.time
            end
        end

    elseif (AreaData ~= nil) then
		XCLOG("OK IN InitCurArea.. 2")
        local openTime = 0
        for key, value in pairs(AreaData) do
            if (openTime == 0 or value.openTime > openTime) then

                CurArea = value
                openTime = value.openTime
            end
        end
    end


    if (OldSaveAreaData ~= nil) then
        RefreshZones(CurArea.zoneId)
    end


    DataCenterSetCustomData("zone_open_time", CurArea.openTime)
    GetMaxZoneId()
end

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



function RefreshBottomSelectAreaView()
    NewIcon:setHide(true)

    if (CurArea == nil) then

        BottomSelectAreaChange:setHide(true)
        BottomSelectAreaLabel:setX(0)
        BottomSelectAreaLabel:setText("服务器列表")
        return
    end

    local text = CurArea.name .. "(" .. CurArea.zoneId .. "区)"
    BottomSelectAreaLabel:setText(text)
    BottomSelectAreaLabel:setX(-25)

    local labelX = BottomSelectAreaLabel:getX()
    local labelW = BottomSelectAreaLabel:getWidth()
    local TextW = BottomSelectAreaLabel:checkLabelStrWidth(text)

    local offX = 4
    if (CurArea.zoneId == MaxZoneId and MaxZoneId ~= 1) then
        offX = 40
        NewIcon:setHide(false)
        NewIcon:setX(labelX + labelW/2 + TextW/2+2)
    end

    local iconTargetX = labelX + labelW/2 + TextW/2 + offX

    BottomSelectAreaChange:setX(iconTargetX)

    BottomSelectAreaChange:setHide(false)
end


function CreateIDCancleClick()

    QuickStartView:setHide(false)
    CreateIDView:setHide(true)
end


function OnLoginBtnClick()
    local userid = LoginIDEditor:getText()
    MainWindow:setEnable(false)

    local dataStr = "\"userid\":\"" .. userid .. "\",\"debug_code\":\"" .. "YDbDsVnZanE5GRCF" .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. tostring( getIDFA() ).. "\""
    XCLOG("OK IN OnLoginBtnClick .. dataStr:" .. dataStr)
    local interface = "game_init_debug.php"
    XCLOG("initGame dataStr " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)

do return end

    local dataStr = "\"userid\":\"" .. userid .. "\"" -- ,\"username\":\"" .. id .. "\",\"passwd\":\"" .. pw .. "\""
    local interface = "game_init_debug.php"
    XCLOG(" dataStr : " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "LoginEnd2", 1)
end



function LoginEnd2(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    if (ec == 0) then

    end

end




function OnLoginBtnClick2()
    local userId = LoginIDEditor:getText()
    local pw1 = LoginPassWordEditor:getText()


    if (userId == "") then
        ShowMessage(MainWindow, "tip", nil, "账号不能为空", nil, nil, nil, nil, false)
        return
    end

    if (pw1 == "") then
        ShowMessage(MainWindow, "tip", nil, "密码不能为空", nil, nil, nil, nil, false)
        return
    end


    CurId = userId
    CurPassWord = pw1

    LoginStart()

end

function LoginStart()
    local userid
    local id
    local pw

    if (CurSelectIDKey == "-1") then

        userid = CurUserId
        id = ""
        pw = ""

    else
        userid = ""
        id = CurId
        pw = CurPassWord
    end

    MainWindow:setEnable(false)

    local dataStr = "\"userid\":\"" .. userid .. "\",\"username\":\"" .. id .. "\",\"passwd\":\"" .. pw .. "\""
    local interface = "user_login.php"
    XCLOG(" dataStr : " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "LoginEnd", 1)
end


function LoginEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    XCLOG( "LoginEnd  ec : " .. ec)

    if (ec == 0) then

        SaveIDData()
        -- SaveAreaData()

        local table = json4lua_decode(str)
        InitGame(table)

    elseif (ec == 1001) then
        if (OldSaveIDData == nil) then
            CurId = nil
        else
            XCLOG("OldSaveIDData ... " .. json4lua_encode(OldSaveIDData))
        end

        ShowMessage(MainWindow, "tip", nil, "账号不存在", nil, nil, nil, nil, false)
        MainWindow:setEnable(true)

    elseif (ec == 1005) then

        ShowMessage(MainWindow, "tip", nil, "密码错误", nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
    else
        ShowMessage(MainWindow, "tip", nil, "登录失败，请重新连接", nil, nil, nil, nil, false)
        MainWindow:setEnable(true)
    end



end

function InitGame(data)

    QuickStartView:setHide(true)

    local dataStr = "\"userid\":\"" .. data.userid .. "\",\"session_key\":\"" .. data.session_key .. "\",\"zoneId\":\"" .. CurArea.zoneId .. "\",\"idfa\":\"" .. tostring( getIDFA() ).. "\""
	XCLOG("OK IN InitGame .. dataStr:" .. dataStr)
    local interface = "game_init.php"
    XCLOG("initGame dataStr " .. dataStr)
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "InitGameEnd", 1)
end

function InitGameEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "InitGameEnd  str : " .. str )

    if (ec == 0) then

        SaveAreaData()

        if (Logined) then
            DataCenterSetUnavailable()
        end
		
        local table = json4lua_decode(str)
        setBackEndCommMainInfo(table.uid, CurArea.zoneId, table.ezSig)
        UserNumUid = table.uid

        if ( table.isNew == 1 ) then
            sendBuiltInStatEvent(22001)
        	XCLOG("OK IN InitGameEnd  CALLING ShowSelectHeroView...")
            ShowSelectHeroView()
        else
            loadUserArchive()
            return
        end
    elseif (ec == 1049) then
        ShowMessage(MainWindow, "tip", nil, "服务器选择错误", nil, nil, nil, nil, false)
        QuickStartView:setHide(false)
    else
        local channelID = getConfig("channel")
        if channelID == CHANNEL_IOS_91 then
            Platform91ClearLoginFlag()
        elseif channelID == CHANNEL_IOS_TB then
            PlatformTBClearLoginFlag()
        elseif channelID == CHANNEL_IOS_PP then
            PlatformPPClearLoginFlag()
        end
        ShowMessage(MainWindow, "tip", nil, "初始化游戏失败", nil, nil, nil, nil, false)
        QuickStartView:setHide(false)
    end

    MainWindow:setEnable(true)

end


function SaveIDData()

    if (OldSaveIDData == nil) then
        OldSaveIDData = {}
    end

    if (CurId == nil or CurSelectIDKey == "-1") then

        OldSaveIDData["-1"] = {["id"]="[默认账号]", ["pw"]="******", ["time"]=getCurrTime(), ["userid"]=CurUserId}
    else

        OldSaveIDData[tostring(CurId)] = {["id"]=CurId, ["pw"]=CurPassWord, ["time"]=getCurrTime()}
    end

    SaveIDInDocuments()
end


function SaveAreaData()
    do return end

    if (OldSaveAreaData == nil) then
        OldSaveAreaData = {}
    end
    OldSaveAreaData[tostring( CurArea.zoneId )] = CurArea
    OldSaveAreaData[tostring( CurArea.zoneId )].time = getCurrTime()

    OldSaveData.areaData = OldSaveAreaData

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()

end



function LoginCancleClick()

    QuickStartView:setHide(false)
    LoginView:setHide(true)
end

function OnChangeIDBtnClick()

    HideAllView()
    ChangeIDView:setHide(false)

    ShowChangeIDView()
end






function ShowChangeIDView()
    AddIDToList()
end


function AddIDToList()
    local listBgWidth = 581
    local listBgHeight = 89
    local gapX = 10
    local gapY = 10

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 30
    local itemOffsetY  = 0
    local xNum = 1

    IDScrollView:deleteAllSubView()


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
            itemOffsetX = 30
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    IDScrollView:setSize(IDScrollView:getWidth(), IDScrollView:getHeight())

end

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

function AddOneID( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    --  local AlignCenter = 2
    local fontType = "Default-24"
    local levelFontSize = 24
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40

    local baseview = AddView( IDScrollView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/login_change_id_bg.png")

    if (key == nil) then
        return
    end

    AddLabelView(baseview, "levelLabel", 0, 2, listBgWidth, listBgHeight, AlignCenter, fontType, levelFontSize, levelFontColor, false, data.id)
    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnIDItemClick")
    btn:setDefaultClick(false)

end

function OnIDItemClick(btn)
    local key = btn:getTag()

    CurSelectIDKey = key
    if (CurSelectIDKey == "-1") then
        CurUserId = OldSaveIDData[tostring(CurSelectIDKey)].userid
    end

    ChangeIDView:setHide(true)
    ShowLoginView(CurSelectIDKey)
end


function AddAreaToList()
    local listBgWidth = 277
    local listBgHeight = 89
    local gapX = 10
    local gapY = 10

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 30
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
        XCLOG("OldSaveAreaData  json ： " .. json4lua_encode(OldSaveAreaData))

        arr = ChangeArrData(OldSaveAreaData)

        table.sort(arr, SortByTime)

        AddLabelView(AreaScrollView, "title1", 292, 20, 40, 22, AlignCenter, fontType, titleFontSize, fontColor, false, "最近登录")
        listRowY = listRowY + 50

        len = #arr
        for k=1, len do

            AddOneArea(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].zoneId, arr[k])
            itemOffsetX = itemOffsetX + listBgWidth + gapX

            j = j + 1

            if (j > xNum) then
                itemOffsetX = 30
                listRowY = listRowY + listBgHeight + gapY

                j = 1
                i = i + 1
            end

        end

        AreaScrollView:setSize(AreaScrollView:getWidth(), AreaScrollView:getHeight())

    end


    if (len ~= nil and len % 2 ~= 0) then
        itemOffsetX = 30
        listRowY = listRowY + listBgHeight + gapY
    end



    arr = ChangeArrData(AreaData)
    XCLOG("arr  areada  : " .. json4lua_encode(arr))
    table.sort(arr, SortByZoneId)

    AddLabelView(AreaScrollView, "title1", 292, listRowY + 20, 40, 22, AlignCenter, fontType, titleFontSize, fontColor, false, "服务器列表")
    listRowY = listRowY + 50

    i = 1
    j = 1

    len = #arr
    for k=1, len do

        AddOneArea(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].zoneId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 30
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    AreaScrollView:setSize(AreaScrollView:getWidth(), AreaScrollView:getHeight())

end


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

    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/login_select_area_bg.png")

    if (key == nil) then
        return
    end

    local text = data.name .. "(" .. data.zoneId .. "区)"
    AddLabelView(baseview, "areaLabel", -15, 2, listBgWidth, listBgHeight, AlignCenter, fontType, levelFontSize, levelFontColor, false, text)

    if (data.zoneId == MaxZoneId and MaxZoneId ~= 1) then

        local labelX = -15
        local labelW = listBgWidth
        local textW = BottomSelectAreaLabel:checkLabelStrWidth(text)

        AddImageView(baseview, "newIcon", labelX + labelW/2 + textW/2+4, listBgHeight/2 - 13,  30,  30, false, false, false, "png/ui/icons/red_new.png")
    end

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnAreaItemClick")
    btn:setDefaultClick(false)

end

function OnAreaItemClick(btn)

    local key = tostring(btn:getTag())

    

    CurArea = AreaData[key]
    RefreshBottomSelectAreaView()

    OnSelectAreaClose()
end


function OnChangeIDClose()

    LoginView:setHide(false)
    ChangeIDView:setHide(true)
end


function OnSelectAreaClose()

    QuickStartView:setHide(false)
    SelectAreaView:setHide(true)
end

function HideAllView()
    QuickStartView:setHide(true)
    CreateIDView:setHide(true)
    LoginView:setHide(true)
    ChangeIDView:setHide(true)
    SelectAreaView:setHide(true)
    ResetIDView:setHide(true)

    QuickStartHide()
end


function OnSelectHero(btn)
    local tag = btn:getTag()

    local id = RealId[SelectHeroIndex]


    MainWindow2:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.pickInitCard"
    DataTable[2] = {id}
    paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnSelectHeroEnd", 1)

end

function LeftMove()
    RoleChangePosition(true)
end

function RightMove()
    RoleChangePosition()
end

function OnSelectHeroEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str _: " .. str )

    if (ec == 0) then

        sendBuiltInStatEvent(22002)
        loadUserArchive()
    else
        ShowMessage(MainWindow, "tip", nil, "选择主角失败", nil, nil, nil, nil, false)
    end

	
    MainWindow2:setEnable(true)
end


function OnQuickStartClick()
	XCLOG("OK IN OnQuickStartClick ..")

    OnBottomSelectIDClick()
    do return end

	
    local tempFlag = false
    for key in pairs(AreaData) do
        tempFlag = true
        break
    end

    if (tempFlag ~= true) then
        EnterGameIcon:setHide(true)
        ShowMessage(MainWindow, "tip", nil, "服务器获取失败，请稍后尝试", nil, nil, nil, nil, false)
        return
    end


	local channelID = getConfig("channel")
	if channelID == CHANNEL_IOS_91 then
        --MainWindow:setEnable(false)
		Platform91Login()

    elseif channelID == CHANNEL_IOS_TB then
        -- MainWindow:setEnable(false)
        PlatformTBLogin()

    elseif channelID == CHANNEL_IOS_PP then
        -- MainWindow:setEnable(false)
        PlatformPPLogin()

	else
		if (CurId == nil) then

			CreateIDStart("", "")
		else

			if (QuickIDFlag ~= true) then
				CurSelectIDKey = nil
			end

			LoginStart()
		end
    end
end


function OnChangeQuickIDClick()
    HideAllView()
    ShowResetIDView()
end

function ShowResetIDView()
    ResetIDView:setHide(false)
end

function OnResetIDClick()
    local userId = ResetIDEditor:getText()
    local pw1 = ResetPassWordEditor:getText()
    local pw2 = ResetCheckPassWordEditor:getText()


    local a, num = string.gsub(userId, "%W", ".")

    if (string.len(userId) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, "请输入6~12位 英文/数字 账号", nil, nil, nil, nil, false)
        return
    end

    local firstWord = string.sub(userId, 1, 1)
    a, num = string.gsub(firstWord, "%A", ".")

    if (num > 0) then
        ShowMessage(MainWindow, "tip", nil, "账号请以字母开头", nil, nil, nil, nil, false)
        return
    end

    a, num = string.gsub(pw1, "%W", ".")

    if (string.len(pw1) < 6 or num > 0) then
        ShowMessage(MainWindow, "tip", nil, "请输入6~12位 英文/数字 密码", nil, nil, nil, nil, false)
        return
    end

    if (pw1 ~= pw2) then
        ShowMessage(MainWindow, "tip", nil, "输入的两次密码不一致", nil, nil, nil, nil, false)
        return
    end

    ResetIDStart(userId, pw1)
end

function ResetIDStart(userId, pw)

    CurId = userId
    CurPassWord = pw

    MainWindow:setEnable(false)

    local dataStr = "\"userid\":\"" .. CurUserId .. "\",\"username\":\"" .. userId .. "\",\"passwd\":\"" .. pw .. "\""
    local interface = "user_edituser.php"
    sendBackEndLoginRequest(thisGroup, interface, dataStr, "ResetIDEnd", 1)
end

function ResetIDEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then
        OldSaveIDData["-1"] = nil
        SaveIDInDocuments()


        ResetIDView:setHide(true)
        CurSelectIDKey = CurId
        QuickIDFlag = false
        ShowLoginView()
        RefreshBottomSelectView()

    elseif (ec == 1002) then

        ShowMessage(MainWindow, "tip", nil, "账号已存在", nil, nil, nil, nil, false)
    end

    MainWindow:setEnable(true)

end

function SaveIDInDocuments()

    OldSaveData.idData = OldSaveIDData

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
end



function ResetIDCancleClick()
    ResetIDView:setHide(true)
    LoginView:setHide(false)
end



function QuickStartIconShow()
    QuickStartView:setHide(false)
    if (IconPlayFlag == true) then
        return
    end
    IconPlayFlag = true
    QuickStartPlayShow()
end

function QuickStartHide(stopFlag)
    QuickStartView:setHide(true)
    if (stopFlag == true) then
        IconPlayFlag = false
    end
end

function QuickStartPlayShow()
    if (IconPlayFlag == false) then return end

    QuickStartView:setAlphaTrans(255, 0, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEIN, 1.2, 0, "", "", "QuickStartPlayHide", 0)
end

function QuickStartPlayHide()
    if (IconPlayFlag == false) then return end

    QuickStartView:setAlphaTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1.2, 0, "", "", "QuickStartPlayShow", 0)
end

function OnIDEditorDone()
    if (CurSelectIDKey == "-1" and LoginIDEditor:getText() ~= "[默认账号]") then
        CurSelectIDKey = nil
    end
XCLOG("OnIDEditorDone __")
end


function LoginOutStart()
    XCLOG(" ok in  LoginOutStart" )

    sendEvent( EVENT_GAME_LOG_OUT, nil, "UIMainFrame" )

    local view = UI:FindGroup("LoginWindow")
    if view==nil then
        view=UI:LoadFromXml("ui/LoginWindow.xml")
    end
    if view~=nil then
        view:setHide(false)
        -- thisGroup:setHide(true)
    end

    local channelID = getConfig("channel")
    if channelID == CHANNEL_IOS_91 then
        Platform91ClearLoginFlag()
    elseif channelID == CHANNEL_IOS_TB then
        PlatformTBClearLoginFlag()
    elseif channelID == CHANNEL_IOS_PP then
        PlatformPPClearLoginFlag()
    end


end

function InitSelectHeroView()
    InitButtonTimer()

    SetHeroImage( GetBaseCardName(AllSelectCardId[1]), RoleImgs[1], RoleViews[1], RoleImgOffXY[1] )
    SetHeroImage( GetBaseCardName(AllSelectCardId[2]), RoleImgs[2], RoleViews[2], RoleImgOffXY[2] )
    SetHeroImage( GetBaseCardName(AllSelectCardId[3]), RoleImgs[3], RoleViews[3], RoleImgOffXY[3] )

    UpdateHeroPosition(nil, CurHero1Angle)
    HeroMoveEnd()
end



function GetBaseCardName(cardId)

    local cardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardId);
    if cardXMLInfoStr==nil or cardXMLInfoStr=="" then
        return nil;
    end
    local cardXMLInfo = json4lua_decode( cardXMLInfoStr );
    return cardXMLInfo.resID

end



function SetHeroImage( HeroName , img, view, toSaveXYData)
    XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. tostring(kPortraitTypeRoleProfile) .. ".png"
    thisGroup:RetainImage(ImageSrc)
    local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        img:setSize( ImageInfo.width/1.5, ImageInfo.height/1.5 )
        view:setPosition( (ImageInfo.x_offset)/4-125, (ImageInfo.y_offset-140)/4-370 )
        img:setImage(ImageSrc)

        XCLOG("ImageInfo : " .. json4lua_encode(ImageInfo))

        toSaveXYData.offX = ImageInfo.x_offset/1.5
        toSaveXYData.offY = ImageInfo.y_offset/1.5
    end
end


function RoleChangePosition(leftFlag)

    if (HeroMoveFlag == true) then
        return
    end

    HeroMoveStart(leftFlag)
end


function HeroMoveStart(leftFlag)
    if (CurHero1Angle > 360) then
        CurHero1Angle = CurHero1Angle - 360
    elseif (CurHero1Angle < 0) then
        CurHero1Angle = 360 + CurHero1Angle
    end

    HeroMoveFlag = true
    HideBgHero()

    local addAngle = 0
    if (leftFlag) then
        addAngle = 120
        SelectHeroIndex = SelectHeroIndex - 1
    else
        addAngle = -120
        SelectHeroIndex = SelectHeroIndex + 1
    end

    if (SelectHeroIndex > 3) then
        SelectHeroIndex = 1
    elseif (SelectHeroIndex < 1) then
        SelectHeroIndex = 3
    end

    RoleViews[1]:setValueTrans(CurHero1Angle, CurHero1Angle+addAngle, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "UpdateHeroPosition", "HeroMoveEnd", 1)

    local cardId = AllSelectCardId[SelectHeroIndex]

    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local heroBaseData = json4lua_decode( json )




    -- RoleViews[2]:setValueTrans(120, 480, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 10, 0, "", "UpdateHeroPosition", "", 2)
    -- RoleViews[3]:setValueTrans(240, 600, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 10, 0, "", "UpdateHeroPosition", "", 3)
end

function UpdateHeroPosition(t, num, ud)

    local x = 240   * math.cos(math.rad(num)) ;
    local y = 10  * math.sin(math.rad(num)) - 100;
    RoleViews[1]:setPosition(x, y)
    RoleViews[1]:setZIndex(y)

    x = 240   * math.cos(math.rad(num+120)) ;
    y = 10  * math.sin(math.rad(num+120)) - 100;
    RoleViews[2]:setPosition(x, y)
    RoleViews[2]:setZIndex(y)

    x = 240   * math.cos(math.rad(num+240)) ;
    y = 10  * math.sin(math.rad(num+240)) - 100;
    RoleViews[3]:setPosition(x, y)
    RoleViews[3]:setZIndex(y)

    local tmpScale = nil
    local tmpY = nil
    for i=1, 3 do
        tmpY = RoleViews[i]:getY()
        XCLOG("RoleViews[" .. i .. "]:getY() " .. tmpY)



        scale = (90 - 70) / (-tmpY - 70)
        RoleViews[i]:setRenderScale(scale)

        RoleViews[i]:enableBrightnessDecay(scale)

        RoleImgs[i]:setX((RoleImgOffXY[i].offX)-225)
        RoleImgs[i]:setY((RoleImgOffXY[i].offY)-225)

        XCLOG("scale __ " .. scale)
    end

    RoleCenterView:sortByZIndex()

    CurHero1Angle = num
end

function HeroMoveEnd()
    HeroMoveFlag = false

    SetHeroInfo()
end

function SetHeroInfo()
    local cardId = AllSelectCardId[SelectHeroIndex]

    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local heroBaseData = json4lua_decode( json )

    local heroType = CARD_ELEMENT_DICT[heroBaseData.elementAttr]

    HeroTypeIcon:deleteAllSubView()
    AddImageView(HeroTypeIcon, "Icon", 0, 0, 40, 40, false, false, false, "png/ui/icons/element_" .. heroType .. ".png")

    HeroName:setText(heroBaseData.name)
    Description:setText(HeroDesc[SelectHeroIndex])

    ConfigProfileDes(heroBaseData.resID)
    -- SetBigHeroImage(GetBaseCardName(AllSelectCardId[SelectHeroIndex]), BigHeroContainer)

    ShowBgHero(heroBaseData)

end

function ConfigProfileDes(resId)
    local ProfileData = GetProfileData(resId)
    if ProfileData ~= nil then
        local nameIconUrl = "png/ui/roleInfo/" .. ProfileData.charNameFile
        local desIconUrl = "png/ui/roleInfo/" .. ProfileData.charDescFile

        thisGroup:RetainImage(nameIconUrl)
        thisGroup:RetainImage(desIconUrl)

        HeroNameIcon:setImage(nameIconUrl)
        HeroDesIcon:setImage(desIconUrl)

        HeroNameIcon:setSize(ProfileData.charNameWidth, ProfileData.charNameHeight)
        HeroDesIcon:setSize(ProfileData.charDescWidth, ProfileData.charDescHeight)

        -- HeroDesIcon:setY((sh-ProfileData.charDescHeight) / 2-100)
    end
end

function SetBigHeroImage( HeroName , img)
    XCLOG( "CurrentHeroName is : " .. HeroName)
    local ImageSrc = "png/role/" .. RoleResIDFilter(HeroName) .. "/portrait/" .. tostring(kPortraitTypeRoleProfile) .. ".png"   -- 2.png  3.png 4.png
    thisGroup:RetainImage(ImageSrc)
    local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(HeroName) );
    if ImageInfoStr ~= nil then
        local ImageInfo = json4lua_decode( ImageInfoStr )
        img:setSize( ImageInfo.width*1.7, ImageInfo.height*1.7 )
        img:setPosition( (ImageInfo.x_offset-200), (ImageInfo.y_offset)-260 )
        img:setImage(ImageSrc)

    end
end

function ShowBgHero(heroBaseData)

    Addeffect(EffectView, SELECT_HERO_EFFECT[heroBaseData.elementAttr], -1, "effect", "EquipUpEffectEnd", false, 330, 540, 0.9)
    RoleEffectView[SelectHeroIndex]:setHide(false)

   -- BigHeroContainer:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.4, 0, "", "", "SyntheticBtnPlayHide", 0)
end

function HideBgHero()

    EffectView:deleteAllSubView()
    RoleEffectView[SelectHeroIndex]:setHide(true)

   -- BigHeroContainer:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.4, 0, "", "", "SyntheticBtnPlayHide", 0)
end


function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale, TmpScaleX, TmpScaleY)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    if (TmpScale ~= nil) then
        SubContainer = AddView(TmpContainer, tag, -320*TmpScale, -320*TmpScale, 640, 960, true, false)
    else
        SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 960, true, false)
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
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end


function GetMaxZoneId()
    for key, value in pairs(AreaData) do
        if (value.zoneId > MaxZoneId) then
            MaxZoneId = value.zoneId
        end
    end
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
    GetGuideStep()
    XCLOG("GuideStep _____ " .. GuideStep)
    if GuideStep == 0 then
    	RequestBackEndToRecordGuideStep()
    	StartTutorialFirstBattle()
    	PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    elseif GuideStep == GUIDE_BATTLE_FIRST then
    	PlayBackgroundMusic("audio/battleBg/Battle1.mp3", true)
    	StartTutorialFirstBattle()
    else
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
	local bos2 = ByteArrayOutputStream()
	bos2:writeInt(10001)
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_STORY_MANAGER_START_STORY_LINE, bis2, "StoryManager")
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
    XCLOG("player_info  >>>  ... " .. tostring(jsonStr))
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
    XCLOG("Chris Debug 1")
    OnDownLoadResourceConfirmed()
    XCLOG("Chris Debug 2")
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
        -- if ShouldShowGetDownloadRewardTip == true then
        --     ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_role_download_success") )      --提示玩家领取奖励
        -- end
        StartLoadGame()
    end

    -- if CheckResourceAddonFlagFromStorage(kResourceAddonTypeRole)==false then
    --     -- ShowFloatMessage( GetMultiLang("ml_GeneralLang&&resource_download_pack_check_failed") )
    --     ShowMessage( GetMultiLang("ml_GeneralLang&&"))
    --     ShowDownLoadResourceAddOnTip()
    --     return
    -- else
        
    -- end
end

function StartLoadGame()
    RedressArenaTitle()
    GameInitialization()
    SubmitGameRoleInfo()
end

-- *************************************************
-- 检查资源包 end
-- *************************************************



























