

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
subChannelID = ""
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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Home" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()
end

function onHide()
    SearchListShowFlag = false
    DetailInfoFlag = nil
    ChangeNameStep = 0
end

function onLoad()
	GeneralInitialization()
    ChannelID = getConfig("channel")
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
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

    MainWindow_RightPart_OkLabel:setEnable(false)
    MainWindow_RightPart_OkLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_RightPart_SearchNameInfo:setText(GetMultiLang("ml_CreateNameWindow&&createNameTip"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_CreateNameWindow&&changeName"))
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





function InitView()

    --设置默认名字 为当前名字
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
    local customName = json4lua_decode(jsonStr)
    SearchNameEditor:setText(customName)

    RightPartView:setPosition(0, RightPartViewOldY)

end



--点击确定按钮 （确定修改名称）
function OnCreateNameClick()
    CurTargetName = SearchNameEditor:getText()

    XCLOG("CurTargetName  : " .. tostring(CurTargetName))

    --不能含有特殊字符
    local a, num = string.gsub(CurTargetName, "[%_%!%`%'%\"%:%/%^%\\%&%%%$%#%@%(%)%-%+*]", ".")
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


    if IsYNPlatformChannel() or ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
        if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            NameLengthLimit = 12
        else
            NameLengthLimit = 20
        end
    elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH  or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        NameLengthLimit = 12
    elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
        NameLengthLimit = 15
    end
    local nameNum = utfstrlen(CurTargetName)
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
    RequestBackEndToRecordGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "ChangeEnd", 1)

end


--调用接口  回调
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
            contentInfo = GetMultiLang("ml_AllianceHallWindow&&changeSuccess")

            DataCenterUpdateUserArchiveObject("UserArchive&&player_info&&customName", json4lua_encode(CurTargetName))
            sendEvent(EVENT_DATACENTER_PLAYER_INFO_CHANGE_CUSTOMNAME, nil, "Header")


            --如果新手向导
            if GuideStep == GUIDE_CREATE_NAME then

                UpdateDateCenterForClientEvent()

                local guideMessage = ""
                guideMessage = GetMultiLang("ml_Guide&&3_Dock_HomeButton")
                local bos = ByteArrayOutputStream()
                bos:writeUTF8( guideMessage )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_GUIDE_DOCK_HOMEBTN, bis, "Dock")

            end

        elseif (tmpTable.flag == 1) then
            contentInfo = GetMultiLang("ml_CreateNameWindow&&illegalCharacter")
        elseif (tmpTable.flag == 2) then
            contentInfo = GetMultiLang("ml_CreateNameWindow&&repetition")
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( contentInfo )
        bos:writeInt( duration )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")

    else
        ShowErrorCodeMessage(ec)
    end



    MainWindow:setEnable(true)

end


--点击随机按钮
function OnRandomClick()

    local randomName = GetRandomName()
    SearchNameEditor:setText(randomName)

    if GuideStep == GUIDE_CREATE_NAME then
        ChangeNameStep = ChangeNameStep + 1
        IntoGuideMode()
    end

end

--获取随机名称
function GetRandomName()
    local randomName    = ""
    local FirstNameLen  = 0
    local LastNameLen   = 0

    if ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW or ChannelID == CHANNEL_ANDROID_JODO_TW or  ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
        FirstNameLen = #FirstNameTable_TW
        randomName = FirstNameTable_TW[math.random(FirstNameLen)]

        LastNameLen = #LastNameTable_TW
        randomName = randomName .. LastNameTable_TW[math.random(LastNameLen)] 
    elseif IsYNPlatformChannel() then
        if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
            FirstNameLen = #FirstNameTable_USA
            randomName = FirstNameTable_USA[math.random(FirstNameLen)]
            LastNameLen = #LastNameTable_USA
            randomName = randomName .. LastNameTable_USA[math.random(LastNameLen)]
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
    elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH  or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
        FirstNameLen = #FirstNameTable_USA
        randomName = FirstNameTable_USA[math.random(FirstNameLen)]
        LastNameLen = #LastNameTable_USA
        randomName = randomName .. LastNameTable_USA[math.random(LastNameLen)]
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


--获取背包中是否有指定物品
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
        -- ShowFloatMessageOnHomeWindow("商店功能" .. tmpInfo.value .. "级开启", 1 )-- GetMultiLang( "ml_Dock&&villageLevelLock"), 1 )
        -- return
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "5001" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_SHOP_TARGET_ID, bis, "ShopWindow", true)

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


--键盘弹出时
function OnSearchNameKeyboardShow()

    RightPartView:setPositionTrans(0, RightPartViewOldY, 0, RightPartViewOldY-100, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)

    if (GuideStep == GUIDE_CREATE_NAME and ChangeNameStep == 1) then

        ChangeNameStep = 2
        IntoGuideMode()
    end

    -- MainWindow:setY(-230)
end

--键盘隐藏时
function OnSearchNameKeyboardHide()

    RightPartView:setPositionTrans(0, RightPartViewOldY-100, 0, RightPartViewOldY, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
    -- MainWindow:setY(0)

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
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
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

function IntoGuideMode()
    if GuideStep == GUIDE_CREATE_NAME then
        if (ChangeNameStep == 0) then

            RookieGuideRegisterGroup("ChangeNameWindow")

            local tx, ty, tw, th, tcx, tcy = GetTargetPos(OkBtn)
            RookieGuideShowMaskMode4(tcx-266, ty-170, 540, 260, false)
            RookieGuideShowFingerTip(tcx,  ty-190)

            OnRandomClick()

        elseif (ChangeNameStep == 2) then

            ClearRookieGuideMask()
            RookieGuideRegisterGroup("ChangeNameWindow")
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(OkBtn)
            RookieGuideShowMaskMode4(tcx-266, ty-170, 540, 260, false)
            -- RookieGuideShowFingerTip(tcx,  ty-20)
        end
    end
end

function RequestBackEndToRecordGuideStep(DataTable)
    if GuideStep == GUIDE_CREATE_NAME then
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        DataTable[3] = {obj, GuideStepName[GuideStep]}

    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end






























