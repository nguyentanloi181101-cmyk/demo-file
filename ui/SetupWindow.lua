

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON     = 0
kOFF    = 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP            = 0
local ANCHOR_BOTTOM         = 1 
local ANCHOR_LEFT           = 2 
local ANCHOR_RIGHT          = 3
local ANCHOR_CENTER         = 4 
local ANCHOR_TOPLEFT        = 5
local ANCHOR_TOPRIGHT       = 6
local ANCHOR_BOTTOMLEFT     = 7 
local ANCHOR_BOTTOMRIGHT    = 8

local TWEEN_DIR_EASEIN      = 0
local TWEEN_DIR_EASEOUT     = 1
local TWEEN_DIR_EASEINOUT   = 2

local TWEEN_TYPE_LINEAR     = 0
local TWEEN_TYPE_QUAD       = 1
local TWEEN_TYPE_CUBIC      = 2
local TWEEN_TYPE_QUART      = 3
local TWEEN_TYPE_QUINT      = 4
local TWEEN_TYPE_SINE       = 5
local TWEEN_TYPE_EXPO       = 6
local TWEEN_TYPE_CIRC       = 7
local TWEEN_TYPE_ELASTIC    = 8
local TWEEN_TYPE_BACK       = 9
local TWEEN_TYPE_BOUNCE     = 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1




-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

WantOpenWindowName = nil
SoundCloseFlag = nil
MusicCloseFlag = nil
OldSaveData = nil

DefaultHashKey = nil
NeedCustomServiceGuide = false

CurrentChannel = ""

-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum                      = 0
local TimerInterval                 = {}
local TimeStamp                     = {}
local TimerFunction                 = {}
local TimerState                    = {}
local TimerUserData                 = {}

function TimerInitialization()
    TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
    TimerInterval[TimerNum]     = Interval
    TimerFunction[TimerNum]     = EventFunction
    TimeStamp[TimerNum]         = 0
    TimerState[TimerNum]        = kOFF
    TimerUserData[TimerNum]     = UserData
    local oldTimerNum           = TimerNum
    TimerNum                    = TimerNum + 1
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
        TimerState[timer]   = kOFF
        TimeStamp[timer]        = 0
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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Home" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    InitView()
    --SetComoleteMessageButtonShow()
    SetPlatForm360Button()
    AnimateOnShowInitialization()
    AnimationOnShow()
    -- GetCurrentSupplementCount()
    ConfigPrivacyButton()
    MainWindow2:setHide(true)    
end

function onHide()
    DefaultHashKey = nil
    if NeedCustomServiceGuide == true then
        NeedCustomServiceGuide = false
        ClearRookieGuideMask()
    end
end

function onLoad()
    CurrentChannel = getConfig("channel")
    GeneralInitialization()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart

    SoundCloseButton = MainWindow_LeftPart_SoundCloseButton
    SoundOpenButton = MainWindow_LeftPart_SoundOpenButton
    MusicCloseButton = MainWindow_LeftPart_MusicCloseButton
    MusicOpenButton = MainWindow_LeftPart_MusicOpenButton
    PlatformButton = MainWindow_RightPart_PlatformButton
    CustomerServiceButton = MainWindow_RightPart_CustomerServiceButton
    ComoleteMessageButton = MainWindow_RightPart_CompleteMessageButton
    RegisterNameButton = MainWindow_RightPart_RegisterNameButton
    AntiAddictionButton = MainWindow_RightPart_AntiAddictionButton
    OfficialButton = MainWindow_RightPart_OfficialButton
    ChangeNameButton = MainWindow_RightPart_ChangeNameButton
    GiftButton = MainWindow_RightPart_GiftButton
    BackLoginButton = MainWindow_RightPart_BackLoginButton
    PrivacyButton = MainWindow_RightPart_PrivacyButton
    AchievementsButton = MainWindow_RightPart_AchievementsButton
    InitXmlAllData()
    ConfigWindowText()

    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_SET_CUSTOMSERVICE_GUIDE, EVENT_SET_CUSTOMSERVICE_GUIDE)
    thisGroup:addListenerMsgRange(EVENT_CHANNEL_PLATFORM_ON_SDK_ACCOUNT_BIND_SUCCESS, EVENT_CHANNEL_PLATFORM_ON_SDK_ACCOUNT_BIND_SUCCESS)                                     -- 通知战斗系统设置战斗场景信息
    thisGroup:addListenerMsgRange(EVENT_SMLEGEND_SET_PASSWORD_BACK, EVENT_SMLEGEND_SET_PASSWORD_BACK)
    
    
    -- if IsGiftCodeFunctionHide() then
    --     GiftButton:setHide(true)
    --     BackLoginButton:setPosition(GiftButton:getPosition())
    -- end

    -- if IsYN1PlatformChannel() then
    --     MainWindow_RightPart_BackLoginButton:setHide(true)
    -- end

    -- if IsYN2PlatformChannel() then
    --     MainWindow_RightPart_BackLoginButton:setHide(true)
    --     GiftButton:setPosition(CustomerServiceButton:getPosition())
    --     CustomerServiceButton:setHide(true)
    -- end
    
    if IsYNPlatformChannel() then
        -- MainWindow_RightPart_BackLoginButton:setHide(true)
        -- GiftButton:setPosition(CustomerServiceButton:getPosition()) -- control whether to display the giftcode button
        PlatformButton:setPosition(CustomerServiceButton:getPosition())
        CustomerServiceButton:setHide(true)
    end

    -- mkh3 enable giftcode
    -- if GetMKHClientID ~= nil and GetMKHClientID() == "83327799100840" then 
    --     MainWindow_RightPart_GiftButton:setHide(false)
    --     MainWindow_RightPart_GiftButton:setPosition(MainWindow_RightPart_InviteButton:getPosition())
    --     MainWindow_RightPart_GiftButton:setY(MainWindow_RightPart_GiftButton:getY()+40)
    -- end

    if CurrentChannel == CHANNEL_ANDROID_IPART_TW then
        GiftButton:setPosition(ChangeNameButton:getPosition())
        ChangeNameButton:setPosition(OfficialButton:getPosition())
        BackLoginButton:setPosition(CustomerServiceButton:getPosition())
        OfficialButton:setHide(true)
        CustomerServiceButton:setHide(true)
    end

    if CurrentChannel == CHANNEL_IOS_IDN or CurrentChannel == CHANNEL_ANDROID_IDN or CurrentChannel == CHANNEL_ANDROID_TWLZ then
        BackLoginButton:setPosition(CustomerServiceButton:getPosition())
        CustomerServiceButton:setHide(true)
    end
    if CurrentChannel == CHANNEL_ANDROID_IDN then
        AchievementsButton:setHide(false)
    end   
end

function InitXmlAllData(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_SetupWindow&&setup"))
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()


    TimerInitialization()

end

IsSupplementCount = 0
function GetCurrentSupplementCount()
    local DataTable = {}
    DataTable[1] = "User.getReturnFee"
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GotPhoneFeeDataCallBack", 1)
end

function GotPhoneFeeDataCallBack( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("返还话费.....："..tostring(str))
    local touchGot = false
    if ec == 0 then
        local strTab = json4lua_decode(str)
        XCLOG("电话号码："..tostring(strTab.return_fee.phone))
        if strTab.return_fee.phone == "" or strTab.return_fee.phone == nil then
            MainWindow_LeftPart_PhoneRateButton:setHide(true)
            touchGot = false
            return
        else
            touchGot = true
        end

        XCLOG("目前已充值："..tostring(strTab.return_fee.payNum))
        local returnedFee = strTab.return_fee.payNum
        local isSupplement = true
        if touchGot then
            if returnedFee < 100 then
                MainWindow_LeftPart_PhoneRateButton:setHide(true)
                isSupplement = false
                return
            end
        end

        local allTab = strTab.return_fee.fee
        local returnFeeCount = 0
        for i=15,42,3 do
            local key = "lv"..i
            XCLOG("key"..key)
            if allTab[key] ~= nil and allTab[key] == 1 then
                returnFeeCount = returnFeeCount + 10
            end 
        end
    
        if isSupplement then
            if returnFeeCount >= 100 then
                MainWindow_LeftPart_PhoneRateButton:setHide(true)
                return
            else
                MainWindow_LeftPart_PhoneRateButton:setHide(false)
            end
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


function onEvent(msgid, is)
    if msgid == EVENT_SET_CUSTOMSERVICE_GUIDE then
        NeedCustomServiceGuide = true
    elseif msgid == EVENT_CHANNEL_PLATFORM_ON_SDK_ACCOUNT_BIND_SUCCESS then
        HideSGMYAccountBindButton()
    elseif msgid == EVENT_SMLEGEND_SET_PASSWORD_BACK then
        thisGroup:setHide(false)
    end
end

function SmartShowSGMYAccountBindButton()
    if PlatformSGMYIsVisitorAccount() == true then
        PlatformButton:setHide(false)
        local channelID = getChannel()
        if channelID == CHANNEL_ANDROID_USA or channelID == CHANNEL_APPSTORE_EN or channelID == CHANNEL_APPSTORE_EN or channelID == CHANNEL_ANDROID_EN_KH or channelID == CHANNEL_IOS_ENUS or channelID == CHANNEL_ANDROID_ENUS then
            MainWindow_RightPart_PlatformButton:setText("Bind Account")
        elseif channelID == CHANNEL_IOS_KOREA then
            MainWindow_RightPart_PlatformButton:setText("계정귀속")
        else
            MainWindow_RightPart_PlatformButton:setText("绑定账号")
        end
    elseif PlatformKoreaIsVisitorAccount() == true then
        MainWindow_RightPart_PlatformButton:setText("계정귀속")
        PlatformButton:setHide(false)
    end
end

function HideSGMYAccountBindButton()
    MainWindow_RightPart_PlatformButton:setText("")
    PlatformButton:setHide(true)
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
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    if WaitingToGoBack==true then
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
        WaitingToGoBack =false
    else
        showWindow(WantOpenWindowName, false)
    end
end


function ConfigWindowText()

    MainWindow_RightPart_NoticeButton:setText(GetMultiLang("ml_SetupWindow&&notice"))
    MainWindow_RightPart_OfficialButton:setText(GetMultiLang("ml_SetupWindow&&officialMsg"))
    MainWindow_RightPart_GiftButton:setText(GetMultiLang("ml_SetupWindow&&gift"))
    MainWindow_RightPart_InviteButton:setText(GetMultiLang("ml_SetupWindow&&invite"))
    MainWindow_RightPart_ChangeNameButton:setText(GetMultiLang("ml_SetupWindow&&changeName"))
    MainWindow_RightPart_BackLoginButton:setText(GetMultiLang("ml_SetupWindow&&louOut"))
    CustomerServiceButton:setText(GetMultiLang("ml_SetupWindow&&customer_service"))
    MainWindow_RightPart_PrivacyButton:setText(GetMultiLang("ml_SetupWindow&&privacyPolicy"))
    if CurrentChannel == CHANNEL_APP_TW or CurrentChannel == CHANNEL_ANDROID_TW then
        CustomerServiceButton:setText("客戶服務")
    end

    if IsInChinaJHHYPlatForm() == true then
        MainWindow_RightPart_BackLoginButton:setText("用户中心")
    end
    MainWindow_RightPart_InviteButton:setHide(true)



    if ((GetIsForAppStoreReview() == true) or (GiftCodeFunctionEnable() == true)) then
        MainWindow_RightPart_GiftButton:setHide(true)
        MainWindow_RightPart_BackLoginButton:setX(MainWindow_RightPart_BackLoginButton:getX() - 250)
    end

    if GetIsForAppStoreReview() == true then
        MainWindow_RightPart_BackLoginButton:setHide(true)
    end

    --越狱渠道平台
    local channelID = getConfig("channel")
    if channelID == CHANNEL_IOS_TB then
        MainWindow_RightPart_PlatformButton:setText("同步平台")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_PP then
        MainWindow_RightPart_PlatformButton:setText("PP平台")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_HM then
        MainWindow_RightPart_PlatformButton:setText("用户中心")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_ANDROID_UMIPAY then
        MainWindow_RightPart_PlatformButton:setText("有米平台")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_KY then
        MainWindow_RightPart_PlatformButton:setText("快用平台")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_IT then
        MainWindow_RightPart_PlatformButton:setText("iTools平台")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_XY then
        MainWindow_RightPart_PlatformButton:setText("XY平台中心")
        PlatformButton:setHide(false)
    elseif channelID == CHANNEL_IOS_I4 then
        MainWindow_RightPart_PlatformButton:setText("爱思平台")
        PlatformButton:setHide(false)
    elseif IsYNMKHPlatformChannel() then
        MainWindow_RightPart_PlatformButton:setText(GetMultiLang("ml_IdManagerWindow&&changePw"))
        PlatformButton:setHide(false)
    else 
        PlatformButton:setHide(true)
    end


    if (channelID == CHANNEL_APP_STORE or channelID == CHANNEL_WIN_PHONE_8 or channelID == CHANNEL_WIN_PHONE_8_TW ) then
        MainWindow_RightPart_BackLoginButton:setText(GetMultiLang("ml_IdManagerWindow&&idManager"))
    end

    if channelID == CHANNEL_APP_SGMY or channelID == CHANNEL_ANDROID_SGMY or channelID == CHANNEL_ANDROID_USA or channelID == CHANNEL_ANDROID_KOREA or 
        channelID == CHANNEL_ANDROID_NSTORE_KOREA or channelID == CHANNEL_ANDROID_GOOGLE_KOREA or channelID == CHANNEL_IOS_KOREA or channelID == CHANNEL_APPSTORE_EN or channelID == CHANNEL_ANDROID_EN_KH or channelID == CHANNEL_IOS_ENUS or channelID == CHANNEL_ANDROID_ENUS then
        SmartShowSGMYAccountBindButton()
    end
    if CurrentChannel == CHANNEL_ANDROID_IDN then
        AchievementsButton:setText("Achievements")
    end
end

--完善信息
function SetComoleteMessageButtonShow()
    --是否显示完善信息按钮
    --15级以下不现实完善信息
    local jsonlevel = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
    local currentUserLevel = json4lua_decode( jsonlevel )

    ComoleteMessageButton:setHide(true)
    if currentUserLevel < 15 then
        ComoleteMessageButton:setHide(true)
    else
        ComoleteMessageButton:setHide(false)
    end

    --完善信息按钮位置
    if PlatformButton:isHide() == false then
        ComoleteMessageButton:setX(346)
    else
        ComoleteMessageButton:setX(96)
    end

end

function SetPlatForm360Button()
    if GetChannelID() == CHANNEL_ID_360 then
        RegisterNameButton:setHide(false)
        AntiAddictionButton:setHide(false)
    else
        RegisterNameButton:setHide(true)
        AntiAddictionButton:setHide(true)
    end
end

function InitData()
    InitSaveData()
end

--获得本地数据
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

--存储本地数据
function ToSaveData()

    local systemFile=FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(OldSaveData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end


function InitView()

    InitFlag()
    InitBtn()

end

--刷新flag
function InitFlag()
    SoundCloseFlag = OldSaveData.closeSound
    MusicCloseFlag = OldSaveData.closeMusic
end

--设置音乐音量 开启关闭状态
function InitBtn()
    if (SoundCloseFlag == 1) then
        SoundCloseButton:setHide(false)
        SoundOpenButton:setHide(true)
    else
        SoundCloseButton:setHide(true)
        SoundOpenButton:setHide(false)
    end

    if (MusicCloseFlag == 1) then
        MusicCloseButton:setHide(false)
        MusicOpenButton:setHide(true)
    else
        MusicCloseButton:setHide(true)
        MusicOpenButton:setHide(false)
    end

    if CurrentChannel == CHANNEL_APP_THAI or CurrentChannel == CHANNEL_ANDROID_THAI then
        XCLOG("thai test IsFaceBookLongIn(): " .. tostring(IsFaceBookLongIn()))
        if IsFaceBookLongIn() == false then
            MainWindow_RightPart_BackLoginButton:setText(GetMultiLang("ml_IdManagerWindow&&idManager"))
        else
            MainWindow_RightPart_BackLoginButton:setText(GetMultiLang("ml_SetupWindow&&louOut"))
        end
    end
end


--打开音效
function ToOpendSound()
    MuteSound(false)
    OldSaveData.closeSound = nil

    ToSaveData()
    InitFlag()
    InitBtn()
end

--关闭音效
function ToCloseSound()
    MuteSound(true)
    OldSaveData.closeSound = 1

    ToSaveData()
    InitFlag()
    InitBtn()
end

--打开音乐
function ToOpendMusic()
    MuteMusic(false)
    OldSaveData.closeMusic = nil

    ToSaveData()
    InitFlag()
    InitBtn()
end

--关闭音乐
function ToCloseMusic()
    MuteMusic(true)
    OldSaveData.closeMusic = 1

    ToSaveData()
    InitFlag()
    InitBtn()
end



function showWindow(windowName,showBlack)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlack )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end


--获得默认账号 hashkey
function getDefaultHashKey()
    local idData = OldSaveData.idData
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

--登出
function Logout()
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


--返回
WaitingToGoBack = false
function OnGoBackButtonPressed()
    WaitingToGoBack = true
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************


function OnButtonPressed(self)
    local buttonID = self:getTag()


    if buttonID == "NoticeButton" then
        WantOpenWindowName = "SystemNoticeWindow"

    elseif buttonID == "OfficialButton" then
        WantOpenWindowName = "OfficialWindow"

    elseif buttonID == "GiftButton" then
        WantOpenWindowName = "GiftWindow"

    elseif buttonID == "InviteButton" then
        WantOpenWindowName = "InviteWindow"

    elseif buttonID == "ChangeNameButton" then
        WantOpenWindowName = "ChangeNameWindow"

    elseif buttonID == "BackLoginButton" then

        WantOpenWindowName = nil
        local channelID = getConfig("channel")
        if channelID == CHANNEL_APP_TW or channelID == CHANNEL_APP_TWTY then
            PlatformAPPTWLogout()
            Logout()
        -- elseif channelID == CHANNEL_IOS_CN_SF_ZJW or channelID == CHANNEL_IOS_CN_SF_ZJW2 or channelID == CHANNEL_IOS_CN_SF_ZJW3 or channelID == CHANNEL_IOS_CN_DWX 
        -- or channelID == CHANNEL_IOS_CN_DWX2 or channelID == CHANNEL_IOS_CN_DWX4 or IsYN3PlatformChannel() == true or channelID == CHANNEL_APPSTORE_CN_JHQYZ1 
        -- or channelID == CHANNEL_APPSTORE_CN_JHQYZ2 or channelID == CHANNEL_APPSTORE_CN_WXMZ or channelID == CHANNEL_APPSTORE_CN_JHQYZ3 or channelID == CHANNEL_APPSTORE_CN_JHQYZ4 
        -- or channelID == CHANNEL_APPSTORE_CN_JHQYZ5 or channelID == CHANNEL_APPSTORE_CN_JHQYZ6 or channelID == CHANNEL_APPSTORE_CN_JHQYZ7 or channelID == CHANNEL_APPSTORE_CN_JHQYZ8 
        -- or channelID == CHANNEL_APPSTORE_CN_JHQYZ9 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF9 
        -- or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF14 or channelID == CHANNEL_APPSTORE_CN_JHQYZ10 then

        elseif IsYNMKHPlatformChannel() or channelID == CHANNEL_ANDROID_TW_JWDZS then
            XCLOG("ok in OnButtonPressed...   buttonID == BackLoginButton  IsYNMKHPlatformChannel() or IsYNMVHPlatformChannel()")
            Logout()
        elseif IsYNMVHPlatformChannel() then
            XCLOG("ok in OnButtonPressed...   IsYNMVHPlatformChannel")
            WantOpenWindowName = "IdManagerWindow"
        elseif channelID == CHANNEL_IOS_CN_SF_ZJW or channelID == CHANNEL_IOS_CN_SF_ZJW2 or channelID == CHANNEL_IOS_CN_SF_ZJW3 or channelID == CHANNEL_IOS_CN_DWX 
        or channelID == CHANNEL_IOS_CN_DWX2 or channelID == CHANNEL_IOS_CN_DWX4 or IsYN3PlatformChannel() == true or channelID == CHANNEL_APPSTORE_CN_JHQYZ1 
        or channelID == CHANNEL_APPSTORE_CN_JHQYZ2 or channelID == CHANNEL_APPSTORE_CN_WXMZ or channelID == CHANNEL_APPSTORE_CN_JHQYZ3 or channelID == CHANNEL_APPSTORE_CN_JHQYZ4 
        or channelID == CHANNEL_APPSTORE_CN_JHQYZ5 or channelID == CHANNEL_APPSTORE_CN_JHQYZ6 or channelID == CHANNEL_APPSTORE_CN_JHQYZ7 or channelID == CHANNEL_APPSTORE_CN_JHQYZ8 
        or channelID == CHANNEL_APPSTORE_CN_JHQYZ9 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF7 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF8 then
            WantOpenWindowName = "IdManagerWindow"
        elseif channelID == CHANNEL_APP_STORE or channelID == CHANNEL_WIN_PHONE_8 or channelID == CHANNEL_WIN_PHONE_8_TW or channelID == CHANNEL_WIN_PHONE_8_BRAZIL or channelID == CHANNEL_WIN_PHONE_8_US or channelID == CHANNEL_WIN_PHONE_8_EU or channelID == CHANNEL_WIN_PHONE_8_AU then
            WantOpenWindowName = "IdManagerWindow"
        elseif channelID == CHANNEL_APP_THAI or channelID == CHANNEL_ANDROID_THAI then
            if IsFaceBookLongIn() == true then
                PlatformFbLogout()
                Logout()
            else
                WantOpenWindowName = "IdManagerWindow"
            end
        elseif channelID == CHANNEL_ANDROID_WYX or channelID == CHANNEL_ANDROID_WYX2 then
            PlatformANWYXLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_BAIDU then
            PlatformANBAIDULogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_PPS then
            PlatformANPPSLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_49YOU then
            PlatformAN49YOULogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_YOUKU then
            PlatformANYoukuLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_UMIPAY then
            PlatformANUmipayLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_XMW then
            PlatformANXmwLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TENCENT then
            PlatformANTencentLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TENCENT2 then
            PlatformANTencent2Logout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TENCENT3 then
            PlatformANTencent3Logout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TENCENTY then
            PlatformANTencentYLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_UC then
            PlatformANUCLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_SOUGOU then
            PlatformANSougouLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TW or channelID == CHANNEL_ANDROID_TWTY then
            PlatformANTWLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_SNAIL then
            PlatformANSnailLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_SINA then
            PlatformANSinaLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_JODO or channelID == CHANNEL_ANDROID_JODO_2 or channelID == CHANNEL_ANDROID_JODO_TW then
            PlatformANJODOLogout()
            Logout()
        elseif channelID == CHANNEL_APP_YN or channelID == CHANNEL_APP_YN2 or channelID == CHANNEL_APP_YN3 or channelID == CHANNEL_APP_MKH then
            XCLOG("ok in OnButtonPressed Back Login button... channelID == CHANNEL_APP_MKH.. ")
            -- no implementation in C++ side any more
            -- PlatformAPPYNLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_YN or channelID == CHANNEL_ANDROID_YN2 then
            PlatformANYNLogout()
            Logout()
        elseif channelID == CHANNEL_WIN_PHONE_8_YN or channelID == CHANNEL_WIN_PHONE_8_YN2 or channelID == CHANNEL_WIN_PHONE_8_YN3 then
            PlatformWP8YNLogout()
            Logout()
        elseif channelID == CHANNEL_WIN_PHONE_8_SF or channelID == CHANNEL_WIN_PHONE_8_SF_MZZB then
            PlatformWP8YNLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_58PAY then
            PlatformTWAN58PayLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TUI then
            PlatformANTuiLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_TWLZ then
            PlatformTWANLZLogout()
            Logout()
        elseif channelID == CHANNEL_IOS_WEIXIN or channelID == CHANNEL_ANDROID_WEIXIN then
            PlatformENWeiXinLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_IPART_TW then
            PlatformTWIPARTLogout()
            Logout()
        elseif channelID == CHANNEL_IOS_IDN or channelID == CHANNEL_ANDROID_IDN then
            PlatformIDNLogout()
            Logout()
            ShowIconToogleView()
        elseif channelID == CHANNEL_ANDROID_U9 then
            PlatformANU9Logout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_SF or channelID == CHANNEL_ANDROID_SF2 or IsInSFPlatform() then
            PlatformANSFLogout()
            Logout()
        elseif channelID == CHANNEL_IOS_EN_M50 or channelID == CHANNEL_ANDROID_EN_M50 or channelID == CHANNEL_IOS_CN_M50 or channelID == CHANNEL_ANDROID_CN_M50 then
            PlatformM50Logout()
            Logout()
        elseif channelID == CHANNEL_IOS_MYANMAR or channelID == CHANNEL_ANDROID_MYANMAR then
            PlatformMyanmarLogout()
            Logout()
        elseif channelID == CHANNEL_IOS_CN_RD_2 or channelID == CHANNEL_ANDROID_CN_RD_2 or channelID == CHANNEL_ANDROID_CN_RD_3 or channelID == CHANNEL_ANDROID_CN_JIANWAN or channelID == CHANNEL_IOS_CN_JIANWAN then
            PlatformReDaoLogout()
            Logout()
            
        elseif channelID == CHANNEL_ANDROID_FEE_ZHU  then
            PlatformFeeZhuLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_SYM or channelID == CHANNEL_ANDROID_SYM2 then
            PlatformSYMLogout()
            Logout()
        elseif IsInChinaJHHYPlatForm() == true then
            PlatformJHHYNLogout() 
            local curType = 5
            SubmitGameRoleInfo(curType)
        elseif channelID == CHANNEL_ANDROID_CN_JHDLD or channelID == CHANNEL_APPSTORE_CN_JHDLD then
            PlatformJhdldLogout()
            Logout()
        elseif channelID == CHANNEL_ANDROID_CN_JHQYZ or channelID == CHANNEL_APPSTORE_CN_JHQYZ or channelID == CHANNEL_ANDROID_CN_JHQYZ_XQ or channelID == CHANNEL_APPSTORE_CN_JHQYZ_XQ 
        or channelID == CHANNEL_ANDROID_CN_BTJHQYZ or channelID == CHANNEL_APPSTORE_CN_BTJHQYZ or channelID == CHANNEL_ANDROID_CN_QINIANBT or channelID == CHANNEL_APPSTORE_CN_QINIANBT then
            PlatformJhqyLogout()
            Logout()
        elseif channelID == CHANNEL_APPSTORE_CN_JHRWX or channelID == CHANNEL_APPSTORE_CN_WLQXZ or channelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ then
            PlatformSfrzLogout()
            Logout()
        elseif channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF1 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF2 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF3 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF4 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF5 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF6 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF10 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF11 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF12 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF13 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF15 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF16 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF17 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF18 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF19 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF20 or channelID == CHANNEL_APPSTORE_CN_JHQYZ_HF21 then
            Logout()
        elseif channelID == CHANNEL_APPSTORE_CN_MR1 or channelID == CHANNEL_APPSTORE_CN_MR2 then
            PlatformMRLogout()
            Logout()
        else
            if IsAnysdkChannel() == true then
                PlatformAnysdkLogout()
                Logout()
            end
        end

    elseif buttonID == "PlatformButton" then
        local channelID = getConfig("channel")
        if channelID == CHANNEL_IOS_TB then
            PlatformTBEnterCenter()

        elseif channelID == CHANNEL_IOS_PP then
            PlatformPPEnterCenter()

        elseif channelID == CHANNEL_IOS_HM then
            PlatformHMEnterCenter()

        elseif channelID == CHANNEL_ANDROID_UMIPAY then
            PlatformANUmipayEnterCenter()
            
        elseif channelID == CHANNEL_IOS_KY then
            PlatformKYEnterCenter()

        elseif channelID == CHANNEL_IOS_IT then
            PlatformITEnterCenter()
        elseif channelID == CHANNEL_IOS_XY then
            PlatformXYEnterCenter()
        elseif channelID == CHANNEL_IOS_I4 then
            PlatformI4EnterCenter()
        elseif channelID == CHANNEL_APP_SGMY or channelID == CHANNEL_ANDROID_SGMY or channelID == CHANNEL_ANDROID_USA or channelID == CHANNEL_APPSTORE_EN or channelID == CHANNEL_IOS_KOREA or channelID == CHANNEL_ANDROID_EN_KH or channelID == CHANNEL_IOS_ENUS or channelID == CHANNEL_ANDROID_ENUS then
            PlatformSGMYShowBindAccount()
        elseif channelID == CHANNEL_ANDROID_KOREA or channelID == CHANNEL_ANDROID_NSTORE_KOREA or channelID == CHANNEL_ANDROID_GOOGLE_KOREA then
            PlatformKoreaShowBindAccount()
        elseif IsYNMKHPlatformChannel() then
            local subChannelID = ""
            if GetSubChannelID ~= nil then
                subChannelID = GetSubChannelID()
            end
            if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
                sendEvent( EVENT_MKH_SET_PASSWORD, nil, "LoginWindow" )
                thisGroup:setHide(true)
            else
                sendEvent( EVENT_MKH_SET_PASSWORD, nil, "LoginWindow" )
                Logout()
            end
        end
        return
    elseif buttonID == "CustomerServiceButton" then
        if CurrentChannel == CHANNEL_APP_TW and GetIsForAppStoreReview() == false then
            -- PlatformAppTWEnterCenter()
            openUrl("http://gtgame.net/customer_service")
            return
        elseif CurrentChannel == CHANNEL_ANDROID_TW then
            PlatformANTWEnterCenter()
            return
        elseif CurrentChannel == CHANNEL_APP_SGMY or CurrentChannel == CHANNEL_ANDROID_SGMY or CurrentChannel == CHANNEL_ANDROID_USA or CurrentChannel == CHANNEL_APPSTORE_EN or CurrentChannel == CHANNEL_IOS_KOREA or CurrentChannel == CHANNEL_ANDROID_EN_KH or CurrentChannel == CHANNEL_IOS_ENUS or CurrentChannel == CHANNEL_ANDROID_ENUS then
            XCLOG("ok in channelID == CHANNEL_APP_SGMY ... ")
            local userName = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
            if userName == nil then
                userName = ""
            end
            XCLOG("ok in channelID == CHANNEL_APP_SGMY ... userName:" .. tostring(userName))
            PlatformSGMYShowService(userName)
        elseif CurrentChannel == CHANNEL_ANDROID_KOREA or CurrentChannel == CHANNEL_ANDROID_NSTORE_KOREA or CurrentChannel == CHANNEL_ANDROID_GOOGLE_KOREA then
            local userName = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
            if userName == nil then
                userName = ""
            end
            PlatformKoreaShowService(userName)
        elseif CurrentChannel == CHANNEL_IOS_WEIXIN or CurrentChannel ==  CHANNEL_ANDROID_WEIXIN then
            local userName = GetDataFromDataCenterByKey("UserArchive&&player_info&&customName")
            PlatformShowENWeiXinServer(userName)
        else 
            WantOpenWindowName = "CustomerServiceWindow"
        end

    elseif buttonID == "CompleteMessageButton" then
        --WantOpenWindowName = "CompleteMessageView"
        WantOpenWindowName = "FreePhoneRate"
    elseif buttonID == "AchievementsButton" then
        PlatformShowAchievements()
    elseif buttonID == "ClearButton" then
        XCLOG("ClearButton")
        ClearGameUpdateResource()
    end

    if WantOpenWindowName ~= nil then
        AnimationOnHide()
    end
end

function OnRegisterClick( self )
    RealNameRegister()
end

function OnAntiClick( self )
    AntiAddictionQuery()
end

function ConfigPrivacyButton()
    local channelID = getConfig("channel")
    if channelID == CHANNEL_WIN_PHONE_8_BRAZIL or channelID == CHANNEL_WIN_PHONE_8_US or channelID == CHANNEL_WIN_PHONE_8_EU or channelID == CHANNEL_WIN_PHONE_8_AU or channelID == CHANNEL_WIN_PHONE_8 or channelID == CHANNEL_WIN_PHONE_8_TW then
        MainWindow_RightPart_PrivacyButton:setHide(false)
    else
        MainWindow_RightPart_PrivacyButton:setHide(true)
    end
end

function OnPrivacyButtonClick( self )
    local channelID = getConfig("channel")
    if channelID == CHANNEL_WIN_PHONE_8_BRAZIL or channelID == CHANNEL_WIN_PHONE_8_US or channelID == CHANNEL_WIN_PHONE_8_EU or channelID == CHANNEL_WIN_PHONE_8_AU then
        SetPrivacyView( "en" )
    elseif channelID == CHANNEL_WIN_PHONE_8 or channelID == CHANNEL_WIN_PHONE_8_TW then
        SetPrivacyView( "cn" )
    end
    MainWindow2:setHide(false)
end

function SetPrivacyView( lang )
    MainWindow2_BgView_Title:setText(GetMultiLang("ml_SetupWindow&&privacyPolicy"))
    if lang == "en" then
        MainWindow2_BgView_MessageInfo:rtClear()
        MainWindow2_BgView_MessageInfo:rtAppendText("http://enwx.efunfun.com/privacy_policy/en.html", "Default-24", 24, "ffffffff", "")
        MainWindow2_BgView_OKButton:setTag("http://enwx.efunfun.com/privacy_policy/en.html")
    elseif lang == "cn" then
        MainWindow2_BgView_MessageInfo:rtClear()
        MainWindow2_BgView_MessageInfo:rtAppendText("http://enwx.efunfun.com/privacy_policy/cn.html", "Default-24", 24, "ffffffff", "")
        MainWindow2_BgView_OKButton:setTag("http://enwx.efunfun.com/privacy_policy/cn.html")
    end
end

function OnOpenUrlClicked( self )
    local tag = self:getTag()
    openUrl(tag)
end

function OnCloseClicked( self )
    MainWindow2:setHide(true)
end

function OnGetPhoneRate(self)
    local DataTable = {}
    DataTable[1] = "User.returnFee"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send GotAward : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GotPhoneFee", 1)
end
CurrentUserLevel = 0
function GotPhoneFee( event , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("返还话费："..tostring(str))
    if ec == 0 then
        XCLOG("返还所有花费")
        local strTable = json4lua_decode(str)
        local total = strTable.total
        XCLOG("total:"..tostring(total))
        CurrentUserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
        if total == 0 then
            if CurrentUserLevel > 42 then
                ShowFloatMessageGroup(GetMultiLang("ml_FreePhoneRate&&GetAllPhoneFee"),1.5)
                return
            end
            --如果返还的花费为0，说明等级不足
            ShowFloatMessageGroup( GetMultiLang("ml_FreePhoneRate&&LevelNumNotEnough"),1.5)
        else
            ShowFloatMessageGroup( GetMultiLang2("ml_FreePhoneRate&&ReturnPhoneFeeFinish",1,tostring(strTable.total)) ,1.5)
        end
    end
    GetCurrentSupplementCount()
end
-- *************************************************
-- 向导部分
-- *************************************************

function AnimationOnShowEnd()
    if NeedCustomServiceGuide == true then
        SetCustomServiceGudeMode()
    end
end

function SetCustomServiceGudeMode()
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(CustomerServiceButton)
    RookieGuideRegisterGroup("SetupWindow")
    RookieGuideShowMaskMode4(tx, ty, tw, th, false)
    RookieGuideShowFingerTip(tcx, ty)
end






























