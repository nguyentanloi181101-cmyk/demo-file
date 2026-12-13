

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


WantOpenWindowName = nil
CurTargetName = nil

ChangeNameStep = 0
NameLengthLimit = 6
ChannelID = ""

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


--- 获取utf8编码字符串正确长度的方法
-- @param str
-- @return number
function utfstrlen(str)
    local len = #str;
    local left = len;
    local cnt = 0;
    local arr={0,0xc0,0xe0,0xf0,0xf8,0xfc};
    while left ~= 0 do
        local tmp=string.byte(str,-left);
        local i=#arr;
        while arr[i] do
            if tmp>=arr[i] then left=left-i;break;end
            i=i-1;
        end
        cnt=cnt+1;
    end
    return cnt;
end



-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()


    InitView()
    OnRandomClick()

end



function onHide()

end

function onLoad()
    ChannelID = getConfig("channel")
	GeneralInitialization()
    thisGroup:setHide(false)
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart

    SearchNameEditor = MainWindow_RightPart_SearchNameEditor
    OkBtn = MainWindow_RightPart_OkBtn
    RandomChangeBtn = MainWindow_RightPart_RandomChangeBtn

    RightPartViewOldY = RightPartView:getY()
    RightPartViewOldX = RightPartView:getX()

    MainWindow_RightPart_SearchNameInfo:setText(GetMultiLang("ml_CreateNameWindow&&createNameTip"))
    

    MainWindow_RightPart_OkLabel:setEnable(false)
    MainWindow_RightPart_OkLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )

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

    if msgid == EVENT_RECORD_LAST_WINDOW then

        WantOpenWindowName = is:readUTF8()

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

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
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "StartGuideMode", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
    
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end




--设置默认名字 为当前名字
function InitView()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
    local customName = json4lua_decode(jsonStr)
    SearchNameEditor:setText(customName)

    RightPartView:setPosition(0, RightPartViewOldY)

end


-- 确定起名
function OnCreateNameClick()
    XCLOG("Enter OnCreateNameClick")
    CurTargetName = SearchNameEditor:getText()

    --不能含有特殊字符
    local a, num = string.gsub(CurTargetName, "[%_%!%`%'%\"%:%/%^%\\%&%%%$%#%@%(%)%-%+*]", ".")
    XCLOG( "a : " .. tostring(a) )
    XCLOG( "num : " .. tostring(num) )
    if (a == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    end

    --首字符末字符不能是空格
    local firstChar = string.sub(CurTargetName,1,1)
    local endChar = string.sub(CurTargetName,-1,-1)
    XCLOG( "firstChar : " .. tostring(firstChar ) )
    XCLOG( "endChar : " .. tostring(endChar ) )
    if firstChar==" " or endChar==" " then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegal_first_or_end_char"), nil, nil, nil, nil, false)
        return
    end

    --ChannelID = CHANNEL_ANDROID_USA
    local nameNum = utfstrlen(CurTargetName)
    if IsYNPlatformChannel() or ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI or ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
        NameLengthLimit = 20
    elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        NameLengthLimit = 12
    elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
        NameLengthLimit = 15
    end
    if (nameNum <= 1 or nameNum > NameLengthLimit) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_CreateNameWindow&&lenLimite", 2, 2, NameLengthLimit), nil, nil, nil, nil, false)
        return
    end

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
    local customName = json4lua_decode(jsonStr)


    if (customName == CurTargetName) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&theSameName"), nil, nil, nil, nil, false)
        return
    end

    if (customName ~= "") then
        if (GetBagArchiveId(5001) == nil) then

            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&itmeNotEnough"), GetMultiLang("ml_BagWindow&&goShop"), nil, GotoShop, nil)
            return
        end
    end


    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.editCustomName"
    DataTable[2] = {CurTargetName}

    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "ChangeEnd", 1)

end


--接口 回调
function ChangeEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "str : " .. str )
    local contentInfo = nil
    local duration = 1
    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 0) then
            DataCenterUpdateUserArchiveObject("UserArchive&&player_info&&customName", json4lua_encode(CurTargetName))
            sendEvent(EVENT_DATACENTER_PLAYER_INFO_CHANGE_CUSTOMNAME, nil, "Header")
            SelectEnterGameType(CurTargetName)
            SendPlatformStatistics()
            local channelID = getConfig("channel")
            if channelID == CHANNEL_ANDROID_CN_JHQYZ or channelID == CHANNEL_APPSTORE_CN_JHQYZ or channelID == CHANNEL_ANDROID_CN_BTJHQYZ or channelID == CHANNEL_APPSTORE_CN_BTJHQYZ 
                or channelID == CHANNEL_ANDROID_CN_QINIANBT or channelID == CHANNEL_APPSTORE_CN_QINIANBT then
                SubmitGameRoleInfo(6)
            else
                SubmitGameRoleInfo(3)
            end
            MainWindow:setEnable(true)
            if PlatformM50CreateRole ~= nil then
                local roleId         = tostring(GetPlayerUID())
                local zoneId         = tostring(GetZoneId())
                PlatformM50CreateRole(roleId, CurTargetName, zoneId)
            end
            if PlatformMyanmarCreateRole ~= nil then
                local roleId         = tostring(GetPlayerUID())
                local zoneId         = tostring(GetZoneId())
                PlatformMyanmarCreateRole(roleId, CurTargetName, zoneId)
            end
            return
        elseif (tmpTable.flag == 1) then
            contentInfo = GetMultiLang("ml_CreateNameWindow&&illegalCharacter")
        elseif (tmpTable.flag == 2) then
            contentInfo = GetMultiLang("ml_CreateNameWindow&&repetition")
        end
        ShowMessage(MainWindow, "tip", nil, contentInfo, nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end


-- 随机名字  作为默认名字
function OnRandomClick()

    local randomName = GetRandomName()
    SearchNameEditor:setText(randomName)

end


--获得随机名字
function GetRandomName()
    local randomName    = ""
    local FirstNameLen  = 0
    local LastNameLen   = 0

    if ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW or ChannelID == CHANNEL_ANDROID_JODO_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
        FirstNameLen = #FirstNameTable_TW
        randomName = FirstNameTable_TW[math.random(FirstNameLen)]

        LastNameLen = #LastNameTable_TW
        randomName = randomName .. LastNameTable_TW[math.random(LastNameLen)]
    elseif IsYNPlatformChannel() then
        local subChannelID = ""
        if GetSubChannelID ~= nil then
            subChannelID = GetSubChannelID()
        end
        if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            FirstNameLen = #FirstNameTable_USA
            randomName = FirstNameTable_USA[math.random(FirstNameLen)]
            LastNameLen = #LastNameTable_USA
            randomName = randomName .. " " .. LastNameTable_USA[math.random(LastNameLen)]
        else
            FirstNameLen = #FirstNameTable_YN
            randomName = FirstNameTable_YN[math.random(FirstNameLen)]

            LastNameLen = #LastNameTable_YN
            randomName = randomName .. LastNameTable_YN[math.random(LastNameLen)]
        end

    elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
        FirstNameLen = #FirstNameTable_THAI
        randomName = FirstNameTable_THAI[math.random(FirstNameLen)]
        LastNameLen = #LastNameTable_THAI
        randomName = randomName .. LastNameTable_THAI[math.random(LastNameLen)]

    elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
        FirstNameLen = #FirstNameTable_KOREA
        randomName = FirstNameTable_KOREA[math.random(FirstNameLen)]
        LastNameLen = #LastNameTable_KOREA
        randomName = randomName .. LastNameTable_KOREA[math.random(LastNameLen)]
    elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US 
    or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH 
        or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS or ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
        FirstNameLen = #FirstNameTable_USA
        randomName = FirstNameTable_USA[math.random(FirstNameLen)]
        LastNameLen = #LastNameTable_USA
        randomName = randomName .. " " .. LastNameTable_USA[math.random(LastNameLen)]
    elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
        FirstNameLen = #FirstNameTable_MM
        randomName = FirstNameTable_MM[math.random(FirstNameLen)]
        LastNameLen = #LastNameTable_MM
        randomName = randomName .. LastNameTable_MM[math.random(LastNameLen)] 
    else
        FirstNameLen = #FirstNameTable
        randomName = FirstNameTable[math.random(FirstNameLen)]

        LastNameLen = #LastNameTable
        randomName = randomName .. LastNameTable[math.random(LastNameLen)]
    end

    return randomName
end


--判断是否有指定物品
function GetBagArchiveId(keyId)

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local userItem = nil
    if (json == nil) then
        userItem = {}
    else
        userItem = json4lua_decode(json)
        for key, value in pairs(userItem) do
            if (value.itemId == keyId) then
                return key
            end
        end
    end

    return nil
end


--去商店
function GotoShop()

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEnterTown")
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        ShowFloatMessageOnHomeWindow("商店功能" .. tmpInfo.value .. "级开启", 1 )-- GetMultiLang( "ml_Dock&&villageLevelLock"), 1 )
        return
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ShopWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--同 ShowFloatMessage
function ShowFloatMessageOnHomeWindow( contentInfo , duration )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end


--键盘弹出
function OnSearchNameKeyboardShow()

    RightPartView:setPositionTrans(0, RightPartViewOldY, 0, RightPartViewOldY-100, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)

    if (GuideStep == GUIDE_CREATE_NAME and ChangeNameStep == 1) then

        ChangeNameStep = 2
        IntoGuideMode()
    end

    -- MainWindow:setY(-230)
end

--键盘消失
function OnSearchNameKeyboardHide()

    RightPartView:setPositionTrans(0, RightPartViewOldY-100, 0, RightPartViewOldY, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
    -- MainWindow:setY(0)
end



--选择进入新手向导 战斗
function SelectEnterGameType(playerName)
	PlayVoicePrompt(1, 3, MainWindow)	--引导开始-好胆识，做训练 
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&guideReward")
    local tmpInfo = json4lua_decode( json )
    local rewardYuanBao = tonumber(tmpInfo.value)

    -- ShowMessage(MainWindow, "tip", nil, playerName .. "少侠，江湖险恶让我们先进行一下简单的训练吧！完成训练后将获得 " .. rewardYuanBao .. "元宝 奖励哦。", "开始训练", nil, SelectGuideEnterGame, nil, false)
    -- ShowMessage(MainWindow, "tip", nil, playerName .. "少俠，江湖險惡讓我們先進行一下簡單的訓練吧！完成訓練后將獲得 " .. rewardYuanBao .. "元寶 獎勵哦。", "開始訓練", nil, SelectGuideEnterGame, nil, false)
    ShowMessage(MainWindow, "tip", nil,GetMultiLang2("ml_CreateNameWindow&&xunlian",2,playerName,rewardYuanBao) , GetMultiLang("ml_CreateNameWindow&&kaishi"), nil, SelectGuideEnterGame, nil, false)
end

--进入新手向导 战斗
function SelectGuideEnterGame()
	StopCurrentVoicePrompt()
    StartGuideMode()
    LoadGroup()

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




function OnGoBackButtonPressed()
    if (WantOpenWindowName == nil) then
        WantOpenWindowName = "SetupWindow"
    end

    AnimationOnHide()

end

-- *************************************************
-- onEvent Functions
-- *************************************************






-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil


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
    if PlatformM50TutorialBegin ~= nil then
        PlatformM50TutorialBegin()
    end
    if PlatformMyanmarTutorialBegin ~= nil then
        PlatformMyanmarTutorialBegin()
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
	bos2:writeUTF8( "0" )
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_BATTLE_INFO, bis2, "BattleMainFrame")
end

function SendPlatformStatistics()
    local channelID = getConfig("channel")
    if channelID == CHANNEL_ANDROID_SYM or channelID == CHANNEL_ANDROID_SYM2 then
        ChannelSYMLevelStatistics("createrole")
    elseif channelID == CHANNEL_ANDROID_CN_RD_2 or channelID == CHANNEL_IOS_CN_RD_2 or channelID == CHANNEL_ANDROID_CN_RD_3 or channelID == CHANNEL_ANDROID_CN_JIANWAN or channelID == CHANNEL_IOS_CN_JIANWAN then
        ChannelRDLevelStatistics("createrole")
    end
end
























