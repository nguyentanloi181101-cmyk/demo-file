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
FONT_TYPE = "Default-24"
FONT_SIZE = 24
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
-- General Data
-- *************************************************
KYEBOARD_MAX_MOVELENGTH = 650
KYEBOARD_MIN_MOVELENGTH = 450

--屏幕宽高
sw                                       = 0
sh                                       = 0
POSX                                     = nil
POSY          			                 = nil

--聊天面板坐标
ChatingViewPosX                          = 0
ChatingViewPosY                          = 0              

ChattingButtonFrontX                     = 0
ChattingButtonFrontY                     = 0

--显示聊天界面
ShowChattingView                         = true           

--控件
RedRoundBackground                       = nil
RedRoundLabel                            = nil
ChatingView                              = nil

WorldChatingScorllView                   = nil
PersonChatingScorllView                  = nil
GuildChatingScorllView                   = nil

WorldChatingView                         = nil
WorldChatingLabel                        = nil
WorldChatingButton                       = nil
GuildChatingView                         = nil
GuildChatingLabel                        = nil
GuildChatingButton                       = nil
PrivateChatingView                       = nil
PrivateChatingLabel                      = nil
PrivateChatingButton                     = nil
BackButton                               = nil
PoindOutLabel                            = nil
PersonalEditorView                       = nil

--世界聊天
WorldChatFreeLabel                       = nil
WorldChatYuanBaoImage                    = nil
WorldChatShowLabel                       = nil

TimeInterval                             = nil


--聊天记录用到的数据
MAXMESSAGECOUNT                          = 50
WORLDTYPE                                = 1
GUILDTYPE                                = 2
PERSONTYPE                               = 3

WorldMessageCurrentCount                 = 0
GuildMessageCurrentCount                 = 0
PrivateMessageCurrentCount               = 0

WorldPosY                                = 0
GuildPosY                                = 0
PersonPosY                               = 0

--小红点数字
RedRoundCount                            = 0
--世界消息数
WorldMessageCount                        = 0
--公会消息数
GuildMessageCount                        = 0
--私人消息数
PrivateMessageCount                      = 0

--定时器
FlushMessageTimer                        = nil

--当前的聊天方式
CurrentChattingMode                      = nil

--当前自己说过的话
CurrentChattingDesc                      = nil

--自己的名字
UserName                                 = nil

--自己的VIP等级
VIPLevel                                 = nil

--公会Id
UserGuildId                              = nil 

--自己的UID               
UserUID                                  = nil

--当前时间
CurrentDateString                        = nil

--当前私聊对象uid
CurrentPersonalChattingUID1              = nil
CurrentPersonalChattingUID2              = nil

--当前私聊对象名字
CurrentPersonalChattingName              = "自己"
 

ChattedMessageTime                       = nil

WorldChattingFreeCount                   = nil
WorldChattedFreeCount                    = nil
WorldChattingCost                        = nil
WorldIntervalTimer                       = nil

--保存所有聊天时用到的信息
CurrentChattingCellDataTab               = {}
CurrentChattingCellDataTab.zone          = {}
CurrentChattingCellDataTab.guild         = {}
CurrentChattingCellDataTab.personal      = {}

--保存姓名和uid
UidToName                                = nil
IsLogOut                                 = false
PersonalNameStr                          = GetMultiLang("ml_ChatingRoomWindow&&SelectPersonalChat")  

KeyBoardMoveLength                       = 0
ChatVipLimitLevel 						 = 0    

-- *************************************************
-- UI Group General Functions
-- *************************************************
function onShow()
   CreateWorldChatingIntervalTimer()
   if IsLogOut == true then
   		XCLOG("注销---2")
		ProcessDataToShowMessage()
		GotWorldChattingCount()
		GotChattingCost()
		SettingWorldChatting( WorldChattedFreeCount )
		IsLogOut = false
   end
   SettingWorldChatting( WorldChattedFreeCount )
   SetChattingButtonGray( 1 , 0.5 , 0.5)
   ChattingMessageEditor:editorClear()
   CurrentChattingDesc = nil
   GetUserNameAndVipLevel()
   GetUserGuildId()
   GetUserUID()


   if CurrentChattingCellDataTab ~= nil then
   		XCLOG("进来了")
   		UpdateChattingMessage(CurrentChattingCellDataTab)
   		ScoreToBottom()

   end
   UpdateRedRound(CurrentChattingCellDataTab)
   CurrentChattingCellDataTab = {}

   -- if ChatingView:isHide()==false then
		 --   XCLOG( "Send EVENT_HIDE_WEAK_GUIDE")
		 --   sendEvent( EVENT_HIDE_WEAK_GUIDE, nil, "HomeWindow" )
	  --  end

end

function CreateWorldChatingIntervalTimer( )
	XCLOG("创建定时器-------")
	if WorldIntervalTimer == nil then
		WorldIntervalTimer = RegistTimerEvent(1.0 , WorldIntervalTimerFun , nil)
		EnableTimer(WorldIntervalTimer)
	end
end

time = 0
IsPassTime = false
function WorldIntervalTimerFun( ft )
	if time >= TimeInterval then
		IsPassTime = false
		time = 0
	end
	if IsPassTime then
		time = time + 1
	end
end

function SetRedROund()
	RedRoundCount = 0
	WorldMessageCount = 0

	GuildMessageCount = 0
	PrivateMessageCount = 0
	local worldTab = CurrentChattingCellDataTab.zone
	if worldTab ~= nil and #worldTab > 0 then
		local count = #worldTab
		for i=count,1,-1 do
			if worldTab[i].ts > ChattedMessageTime then
				WorldMessageCount = WorldMessageCount + 1
			end
		end
	end
	local guildTab = CurrentChattingCellDataTab.alliance
	XCLOG("guildTab:"..json4lua_encode(guildTab))
	if guildTab ~= nil and #guildTab > 0 then
		local count = #guildTab
		for i=count,1,-1 do
			if guildTab[i].ts > ChattedMessageTime then
				GuildMessageCount = GuildMessageCount + 1
			end
		end
	end
	local personTab = CurrentChattingCellDataTab.personal
	XCLOG("...PERSONTYPE:"..json4lua_encode(personTab))
	if personTab ~= nil and #personTab > 0 then
		local count = #personTab
		for i=count,1,-1 do
			if personTab[i].ts > ChattedMessageTime then
				RedRoundCount = RedRoundCount + 1
				PrivateMessageCount = PrivateMessageCount + 1
			end
		end
	end
end

function onHide()
	XCLOG("退出去了")
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
end

function onLoad()
    GeneralInitialization()
    ProcessDataToShowMessage()
    GotWorldChattingCount()
	GotChattingCost()
	GetTimeInterval()
	--CreateWorldChatingIntervalTimer()
    InitLabel()
    SetSensitiveWorlds()
end

function GetTimeInterval( )
	local timeJson = DataCenterGetUserArchiveObjectString("global_setting&&TimeInterval&&value")
	XCLOG("timeJson:::"..timeJson)
	if timeJson ~= nil then
	    TimeInterval = json4lua_decode(timeJson)
	end 
end

function ProcessDataToShowMessage()
	RegisteTimer()
	XCLOG("注销---3")
    local json1 = DataCenterGetUserArchiveObjectString("UserArchive&&chat_history")
    local json2 = DataCenterGetUserArchiveObjectString("UserArchive&&chat_time")
    local json3 = DataCenterGetUserArchiveObjectString("UserArchive&&daily_count&&chatCount")
    XCLOG("...初始json1"..tostring(json1))
    XCLOG("...初始json2"..tostring(json2))
    XCLOG("...初始json3"..tostring(json3))
    if json2 ~= nil then
    	ChattedMessageTime = json4lua_decode(json2)
    	local year,mon,day,hour,min = DataCenterGetBrokenDownCustomizedTime(ChattedMessageTime)
    	local timeSend = tostring(hour)..":"..tostring(min)
    	XCLOG("下线时间："..timeSend)
    end

    if json1 ~= nil then
    	local table = RemoveRededMessage(json4lua_decode(json1))
    	SaveChattingData(table)
    end

    if json3 ~= nil then
    	WorldChattedFreeCount = json4lua_decode(json3)
    else
    	WorldChattedFreeCount = 0
    end
end

--整理数据
function SaveChattingData( chatData )
	CurrentChattingCellDataTab = {}
	CurrentChattingCellDataTab.zone = {}
	CurrentChattingCellDataTab.guild = {}
	CurrentChattingCellDataTab.personal = {}
	for zoneKey,zoneValue in pairs(chatData.zone) do
		local a = {}
		a.name = zoneValue.name
		a.uid = zoneValue.uid
		a.text = zoneValue.content
		a.viplevel = DataCenterVipExp2Level(zoneValue.vipPoint)
		a.time = zoneValue.ts
		table.insert(CurrentChattingCellDataTab.zone , a)
 	end

	for allianceKey , allianceValue in pairs(chatData.alliance) do
		local a = {}
		a.name = allianceValue.name
		a.uid = allianceValue.uid
		a.text = allianceValue.content
		a.viplevel = DataCenterVipExp2Level(allianceValue.vipPoint)
		a.time = allianceValue.ts
		table.insert(CurrentChattingCellDataTab.guild , a)
	end

	for personalKey ,personalValue in pairs(chatData.personal) do
		local a = {}
		a.name = personalValue.name
		a.uid = personalValue.uid
		a.text = personalValue.content
		a.viplevel = DataCenterVipExp2Level(personalValue.vipPoint)
		a.time = personalValue.ts
		a.type = personalValue.type
		table.insert(CurrentChattingCellDataTab.personal , a)
	end
	XCLOG("整理后的数据："..json4lua_encode(CurrentChattingCellDataTab))
end

--去除以前度过的消息
function RemoveRededMessage(jsonData)
	local jsonTable = {}
	jsonTable.zone = {}
	jsonTable.alliance = {}
	jsonTable.personal = {}

	for key1,value1 in ipairs(jsonData.zone) do
		if value1.ts > ChattedMessageTime then
			table.insert(jsonTable.zone , value1)
		end
	end
	for key2,value2 in ipairs(jsonData.alliance) do
		if value2.ts > ChattedMessageTime then
			table.insert(jsonTable.alliance , value2)
		end
	end
	for key3,value3 in ipairs(jsonData.personal) do
		if value3.ts > ChattedMessageTime then
			table.insert(jsonTable.personal , value3)
		end
	end

	XCLOG("删除后的数据："..json4lua_encode(jsonTable))
	return jsonTable
end


PersonalTalkLimitLevel = nil
function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    POSX = ChatingButtonView:getX()
    POSY = ChatingButtonView:getY()
    ChatingButtonView:setX(POSX + BG:getXFromPhoneScreen())
    KeyBoardMoveLength = GetKeyBoardMoveLength()

    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_PRIVATE_CHATING_ALLIANCE, EVENT_PRIVATE_CHATING_ALLIANCE)
    thisGroup:addListenerMsgRange(EVENT_PRIVATE_MESSAGE_FRIEND_ENEMY_INFO, EVENT_PRIVATE_MESSAGE_FRIEND_ENEMY_INFO)
    thisGroup:addListenerMsgRange(EVENT_SET_TELL_DATA, EVENT_SET_TELL_DATA)

    RedRoundBackground        = ChatingButtonView_redRoundBg
	RedRoundLabel             = ChatingButtonView_redRoundLabel
	ChatingView               = ChatingView

	PersonChatingScorllView   = ChatingView_ChatingScorllViewContainer_PersonChatingScorllView
	WorldChatingScorllView    = ChatingView_ChatingScorllViewContainer_WorldChatingScorllView
	GuildChatingScorllView    = ChatingView_ChatingScorllViewContainer_GuildChatingScorllView

	WorldChatingView          = ChatingView_ChatingMethodView_WorldChatingView
	WorldChatingLabel         = ChatingView_ChatingMethodView_WorldChatingView_worldLabel
	WorldChatingButton        = ChatingView_ChatingMethodView_WorldChatingView_worldButton
	GuildChatingView          = ChatingView_ChatingMethodView_GuildChatingView
	GuildChatingLabel         = ChatingView_ChatingMethodView_GuildChatingView_GuildLabel
	GuildChatingButton        = ChatingView_ChatingMethodView_GuildChatingView_GuildButton
	PrivateChatingView        = ChatingView_ChatingMethodView_PrivateChatingView
	PrivateChatingLabel       = ChatingView_ChatingMethodView_PrivateChatingView_PrivateLabel
	PrivateChatingButton      = ChatingView_ChatingMethodView_PrivateChatingView_PrivateButton
	BackButton                = ChatingView_ChatingMethodView_backButton
	ChattingMessageEditor     = ChatingView_EditorView_messageEditor
	PoindOutLabel             = ChatingView_EditorView_pointOutLab
	PersonalEditorView        = ChatingView_EditorView_PersonalEditorView
	PersonalMessageEditor     = ChatingView_EditorView_PersonalEditorView_PersonalMessageEditor
	NameLabel                 = ChatingView_EditorView_PersonalEditorView_NameLabel

	-- WorldChatFreeLabel        = ChatingView_EditorView_WorldChatBtnView_FreeLabel
	WorldChatYuanBaoImage     = ChatingView_EditorView_WorldChatBtnView_yuanbaoBg
	-- WorldChatShowLabel        = ChatingView_EditorView_WorldChatBtnView_CountLabel


	FrameView = ChatingView_AddFriendView_FrameView
	FrameView_BG = ChatingView_AddFriendView_FrameView_bg
	PersonalChattingLabel = ChatingView_AddFriendView_FrameView_PersonalChattingLabel
	AddFriendLabel = ChatingView_AddFriendView_FrameView_AddFriendLabel
	OfflinePVPButtonView = ChatingView_AddFriendView_FrameView_OfflinePVPButtonView
    OfflinePVPButtonLabel = ChatingView_AddFriendView_FrameView_OfflinePVPButtonView_Content
    OfflinePVPButtonLabel:setTouchEnable(0)


	ChatingButtonView_ChattingButton:setOnMovingScript("OnChattingButtonMoved")
	ChatingButtonView_ChattingButton:setOnHoldScript("ChattingButtonOnHold")
	ChatingButtonView_ChattingButton:setOnReleaseScript("ChatingButtonOnRelease")

	ChatingViewPosX           = ChatingView:getX()
	ChatingViewPosY           = ChatingView:getY()
	ChatingView:setX(ChatingViewPosX + sw)

	CurrentChattingMode = WORLDTYPE

	CurrentChattingCellDataTab   = {}
	CurrentChattingCellDataTab.zone = {}
	CurrentChattingCellDataTab.guild = {}
	CurrentChattingCellDataTab.personal = {}

	InitFrameView()

	PersonalTalkLimitLevel = GetGlobalSettingsValueByKey("PresonalTalkLimitLevel")
	WorldTalkLimitLevel = GetGlobalSettingsValueByKey("WorldTalkLimitLevel")
	ChatVipLimitLevel = GetGlobalSettingsValueByKey("chatVipLimitLevel")
end

function InitLabel()
	WorldChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInWorld"))
	GuildChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInGuild"))
	PrivateChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate"))
	-- ChatingView_EditorView_WorldChatBtnView_FreeLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&FreeLabel"))
	ChatingView_EditorView_pointOutLab:setText(GetMultiLang("ml_ChatingRoomWindow&&touchTalk"))

	PersonalChattingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate"))
	AddFriendLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&AddFriend"))
	OfflinePVPButtonLabel:setText( GetMultiLang("ml_GeneralLang&&offline_pvp_battle") )
end

function InitFrameView()
	if CanShowOfflinePVPButton()==true then
        FrameView:setSize( 500, 112 )
        FrameView_BG:setSize( 500, 112 )
        OfflinePVPButtonView:setHide(false)
    end
end

--注册定时器
function RegisteTimer()
	XCLOG("注册定时器")
	FlushMessageTimer = RegistTimerEvent(20.0 , RefreshMessage , nil)
	MessageNoticeTimer = RegistTimerEvent(50.0 , MessageNotice , nil)
    EnableTimer(FlushMessageTimer)
    EnableTimer(MessageNoticeTimer)
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

-- *************************************************
-- onButton Functions
-- *************************************************
function WorldChatingButtonPressed( self )
	SetTimerInterval(FlushMessageTimer,20)
	SetChattingButtonGray( 1 , 0.5 , 0.5)
	ChangeModeAnimation( WORLDTYPE )

	PersonalEditorView:setHide(true)
	ChattingMessageEditor:setHide(false)
	PoindOutLabel:setHide(false)
	ChattingMessageEditor:editorClear()
	PersonalMessageEditor:editorClear()

	WorldChatingButton:setTouchEnable(0)
	GuildChatingButton:setTouchEnable(1)
	PrivateChatingButton:setTouchEnable(1)
	CurrentChattingMode = WORLDTYPE
	WorldRedROundCountZero()
	WorldChattingIsOn()
	XCLOG( "Send EVENT_HIDE_WEAK_GUIDE")
	sendEvent( EVENT_HIDE_WEAK_GUIDE, nil, "HomeWindow" )
end

function GuildChatingButtonPressed( self )
	SetTimerInterval(FlushMessageTimer,20)
	SetChattingButtonGray( 0.5 , 1 , 0.5)
	ChangeModeAnimation( GUILDTYPE )

	PersonalEditorView:setHide(true)
	ChattingMessageEditor:setHide(false)
	PoindOutLabel:setHide(false)
	ChattingMessageEditor:editorClear()
	PersonalMessageEditor:editorClear()

	WorldChatingButton:setTouchEnable(1)
	GuildChatingButton:setTouchEnable(0)
	PrivateChatingButton:setTouchEnable(1)
	CurrentChattingMode = GUILDTYPE
	GuildMessageCountZero()
	WorldChattingIsOff()
end

function PrivateChatingButtonPressed( self )
	SetTimerInterval(FlushMessageTimer,5)
	SetChattingButtonGray( 0.5 , 0.5 , 1)
	ChangeModeAnimation( PERSONTYPE )

	PersonalEditorView:setHide(false)
	ChattingMessageEditor:setHide(true)
	PoindOutLabel:setHide(false)
	NameLabel:setHide(true)
	SetPersonalEditorPos()
	ChattingMessageEditor:editorClear()
	PersonalMessageEditor:editorClear()

	WorldChatingButton:setTouchEnable(1)
	GuildChatingButton:setTouchEnable(1)
	PrivateChatingButton:setTouchEnable(0)
	CurrentChattingMode = PERSONTYPE
	PersonalMessageCountZero()
	WorldChattingIsOff()
end

function SetPersonalEditorPos()
	local str = PersonalNameStr
	if str ~= GetMultiLang("ml_ChatingRoomWindow&&SelectPersonalChat") then
		--str = "对 "..PersonalNameStr.."说:"
		str = GetMultiLang2("ml_ChatingRoomWindow&&ChatingTo",1,PersonalNameStr)
	end
	NameLabel:setText(str)
	local  labWidth = NameLabel:checkLabelStrWidth(str)
	NameLabel:setSize(labWidth , 51)
	XCLOG("获取label控件文本串的真实宽度:"..PersonalNameStr.."??"..labWidth)
	local x = 482-labWidth
	PersonalMessageEditor:setSize(x , 51)
	PersonalMessageEditor:setX(labWidth + 5)
end

function OnGoBackButtonPressed( self )
	XCLOG("OnGoBackButtonPressed")
	BackButton:setTouchEnable(0)
	AnimationOnHide()
	if QuitChatMessageView == true then
		thisGroup:setHide(true)
		QuitChatMessageView = false
	end
end

function OnSendButtonPressed( self )
	ScoreToBottom()
	XCLOG("OnSendButtonPressed")
	showAwaitingPrompt()
	CurrentChattingDesc = SensitiveWordExchange( CurrentChattingDesc )
	hideAwaitingPrompt()
	if CurrentChattingDesc == nil or CurrentChattingDesc == "" then
		ShowFloatMessageGroup( GetMultiLang("ml_ChatingRoomWindow&&NoEmptyChatting"), 1.0 )
		return
	end

	local aData = MakeUpTellingToSelfData( CurrentChattingDesc )
	XCLOG("aaaaaaaaaaData:"..json4lua_encode(aData))
	local jsonCoin = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
	local coin = json4lua_decode(jsonCoin)
	XCLOG("coin...."..coin)
	if CurrentChattingMode == WORLDTYPE then
		-- if SendWorlcCost > coin then
		-- 	ShowMessage(ChatingView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, onGoToSupplement, nil )
		-- 	return
		-- end
		local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
		if userLevel < WorldTalkLimitLevel then
			ShowFloatMessageGroup(GetMultiLang2("ml_ChatingRoomWindow&&levelNotEnoughTalk",1,WorldTalkLimitLevel),1)
			return
		end
		if IsPassTime == true then
			ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&TalkToQuick"), 1.0)
			return
		end
		CreateChatingCellByType(aData , WORLDTYPE)
		PoindOutLabel:setHide(false)
		--向后台发送消息
		local DataTable = {}
		DataTable[1] = "Chat.chatZone"
		DataTable[2] = {CurrentChattingDesc , SendWorlcCost}
		local paraTableJsonStr = json4lua_encode( DataTable )
		local str = 1
		XCLOG( "Json For Send : " .. paraTableJsonStr )
		sendBackEndRequest(thisGroup, paraTableJsonStr, "WorldChattingCallBack", 1)

	elseif CurrentChattingMode == GUILDTYPE then
		if UserGuildId == 0 then
			ChattingMessageEditor:editorClear()
			ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&NoJoinAlliance"),1.0)
			return
		end
		CreateChatingCellByType(aData , GUILDTYPE)
		PoindOutLabel:setHide(false)
		--向后台发送消息
		local DataTable = {}
		DataTable[1] = "Chat.chatAlliance"
		DataTable[2] = {CurrentChattingDesc,UserGuildId}
		local paraTableJsonStr = json4lua_encode( DataTable )
		XCLOG( "Json For Send : " .. paraTableJsonStr )
		sendBackEndRequest(thisGroup, paraTableJsonStr, "GuildChattingCallBack", 1)

	elseif CurrentChattingMode == PERSONTYPE then 
		XCLOG("PERSONTYPE")
		local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
		if userLevel < PersonalTalkLimitLevel then
			ShowFloatMessageGroup(GetMultiLang2("ml_ChatingRoomWindow&&levelNotEnoughTalk",1,PersonalTalkLimitLevel),1)
			return
		end
		--向后台发送消息
		local DataTable = {}
		DataTable[1] = "Chat.chatPersonal"
		if CurrentPersonalChattingUID2 == nil then
			ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SelectPersonalChat"),1.0)
			return
		end
		--local str1 = "我 对 ".. UidToName .." 说："
		local str1 = GetMultiLang2("ml_ChatingRoomWindow&&ChatToSb",1,UidToName)
		XCLOG("str1..."..str1)
		CreateChatingCellByType(aData , PERSONTYPE , str1 )
		PoindOutLabel:setHide(true)
		XCLOG("CurrentChattingDesc.."..CurrentChattingDesc)
		XCLOG("CurrentPersonalChattingUID2.."..CurrentPersonalChattingUID2)
		DataTable[2] = {CurrentChattingDesc,CurrentPersonalChattingUID2}
		local paraTableJsonStr = json4lua_encode( DataTable )
		XCLOG( "Json For Send : " .. paraTableJsonStr )
		sendBackEndRequest(thisGroup, paraTableJsonStr, "PersnalChattingCallBack", 1)
	end
	CurrentChattingDesc = nil
	ChattingMessageEditor:editorClear()
	PersonalMessageEditor:editorClear()
end


function onGoToSupplement( self )
	XCLOG("前去充值")
	ShowWindowByName("RechargeWindow", true)
end

function OnHideBgButtonPressed( self )
	ChatingView_AddFriendView:setHide(true)
end

function OnPersonalButtonPressed( self )
	PrivateChatingButtonPressed( self )
	CurrentPersonalChattingUID2 = CurrentPersonalChattingUID1
	PersonalNameStr = CurrentPersonalChattingName
	SetPersonalEditorPos()
	ChatingView_AddFriendView:setHide(true)
end


--拉黑
function OnSetBlackButtonPressed( self )
	
end


--加好友
function OnFriendButtonPressed( self )
	local DataTable = {}
	DataTable[1] = "Msg.sendFriendMsg"
	DataTable[2] = {CurrentPersonalChattingUID1}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "AddFriendCallBack", 1)
end

function AddFriendCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("is-ec:"..tostring(ec))
     if (ec == 0) then
        local message = nil
        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            message = GetMultiLang("ml_ChatingRoomWindow&&TooManyFriendForOthen")
        elseif (tmpTable.flag == 2) then
            message = GetMultiLang("ml_ChatingRoomWindow&&TooManyFriendForYou")
        elseif (tmpTable.flag == 3) then
            message = GetMultiLang("ml_ChatingRoomWindow&&AddFriendFinish")
        else
            message = GetMultiLang("ml_ChatingRoomWindow&&ApplyFriendSuccess")
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)
    else
    	ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EndBattleWindow&&addFriendFail"), nil, nil, nil, nil, false)
    end
end

--私聊
function PersonalChattingButtonPressed( self )
	
	CurrentPersonalChattingUID1 = self:getTag()
	CurrentPersonalChattingUID2 = nil
	UidToName = self:getSuper():getTag()
	XCLOG("私聊名："..UidToName)
	--[[
	local json = DataCenterGetCustomData("user_num_uid")
	local uid = "1"

	if json ~= nil then
		uid = json4lua_decode(json)
	end

	XCLOG("CurrentPersonalChattingUID:"..CurrentPersonalChattingUID)
	XCLOG("111111111:"..self:getTag())
	XCLOG("222222222:"..uid)
]]	
	if self:getTag() == tostring(UserUID) then
		ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&CanNotChatToSelf"),1.0)
		return
	end

	-- local posY = self:getYFromPhoneScreen() - 10
	-- XCLOG("私聊:"..posY.. "|" ..self:getTag())
	local posY_1 = ChatingView_ChatingScorllViewContainer:getYFromPhoneScreen()
	local posY = self:getYFromPhoneScreen() - posY_1 + 10

	CurrentPersonalChattingName = self:getSuper():getTag()
	PersonalNameStr = GetMultiLang("ml_ChatingRoomWindow&&SelectPersonalChat")
	FrameView:setY(posY)

	
	ChatingView_AddFriendView:setHide(false)
	
end
--- *************************************************
---聊天按钮移动
--- *************************************************
--按下
function ChattingButtonOnHold( self , x , y )
	XCLOG("1..:"..tostring(x))
	ShowChattingView = true
	ChattingButtonFrontX   = x
	ChattingButtonFrontY   = y
	XCLOG("按下："..tostring(ShowChattingView))
	OnAnimationBig()
end

function OnAnimationBig()
	ChatingButtonView:setValueTrans(1, 1.5, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.2, 0, "", "hideOrderDishesTrans", "", 0)
end

function OnAnimationSmall()
	ChatingButtonView:setValueTrans(1.5, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.3, 0, "", "hideOrderDishesTrans", "", 0)
	--ChatingButtonView:setRenderScale(1)
end

function hideOrderDishesTrans( ft , c , ud )
	ChatingButtonView:setRenderScale(c)
end

--抬起
function ChatingButtonOnRelease( self , x , y )
	XCLOG("2..:"..tostring(x))
	ChattingButtonFrontX = 0
	ChattingButtonFrontY = 0
	OnAnimationSmall()
	if ChatVipLimitLevel > VIPLevel then
		ShowFloatMessageGroup(GetMultiLang2("ml_ChatingRoomWindow&&chatVipLevelLimit", 1, ChatVipLimitLevel), 1.0)
		return
	end
	--ChatingButtonView:setRenderScale(1)
	if ShowChattingView then
		self:setTouchEnable(0)
		BackButton:setTouchEnable(1)
		AnimationOnShow()
 	end
 	ShowChattingView = true
 	XCLOG("抬起："..tostring(ShowChattingView))
end

--移动
function OnChattingButtonMoved( self , x , y )
	XCLOG("x..:"..tostring(x))
	XCLOG("y..:"..tostring(y))
	

	ShowChattingView = false
	XCLOG("移动："..tostring(ShowChattingView))
	local xx = self:getXFromPhoneScreen()
	local yy = self:getYFromPhoneScreen()

	local extraX = BG:getXFromPhoneScreen()
	local extraY = BG:getYFromPhoneScreen()

	local touchX = xx + x
	local touchY = yy + y
	if touchY < 125 + extraY then
		touchY = 125 + extraY
	end
	if touchY > 1015 + extraY then
		touchY = 1015 + extraY
	end
	if touchX < 40 + extraX then
		touchX = 40 + extraX
	end
	if touchX > 600 + extraX then
		touchX = 600 + extraX
	end

	XCLOG("touchX..:"..tostring(touchX))
	XCLOG("touchY..:"..tostring(touchY))
	ChatingButtonView:setX(touchX - 40)
	ChatingButtonView:setY(touchY - 37)

	--[[
	ChatingButtonView:setX( ChatingButtonView:getX() + (x - ChattingButtonFrontX) )
	ChatingButtonView:setY( ChatingButtonView:getY() + (y - ChattingButtonFrontY) )
	XCLOG("POSX..:"..tostring(ChatingButtonView:getX()))
	]]

	--ChattingButtonFrontX = x
	--ChattingButtonFrontY = y
	--[[
	chattingWidth = ChatingButtonView:getWidth()
	moveLength    = chattingWidth - 
	if (x - ChattingButtonFrontX) > 0 then
		ChatingButtonView:setX( ChatingButtonView:getX() + x )
	else
		ChatingButtonView:setX( ChatingButtonView:getX() - x )
	end

	if (y - ChattingButtonFrontY) > 0 then
		ChatingButtonView:setY( ChatingButtonView:getY() + y )
	else
		ChatingButtonView:setY( ChatingButtonView:getY() - y )
	end
	ChattingButtonFrontX = x
	ChattingButtonFrontY = y
	]]
end


-- *************************************************
-- onTimer Functions
-- *************************************************
function RefreshMessage( ft )
	XCLOG("RefreshMessage..:"..tostring(ft))
	--ShowFloatMessageGroup("RefreshMessage" , 1)
	sendBackEndChatRequest(thisGroup, "ShowChatCellView")
end

function OnAnimationBig1()
	ChatingButtonView:setValueTrans(1, 1.5, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.2, 0, "", "hideOrderDishesTrans", "OnAnimationSmall", 0)
end

function MessageNotice( ft )
	if (WorldMessageCurrentCount > 0) then
		OnAnimationBig1()
	end
end

function ShowChatCellView( event , is )
	local ec = is:readInt()
	local ud = is:readInt()
	if ec == 0 then
		local json = is:readUTF8()
		XCLOG("读取 json: "..tostring(json))
		local jsonData = json4lua_decode(json)
		XCLOG("XXXXXXXXJSON:"..tostring(json))
		if jsonData.flag == 34 then
			ShowFloatMessageGroup(GetMultiLang("ml_LoginWindow&&loginError1"),1.0)
		elseif jsonData.flag == 0 then
			--ShowFloatMessageGroup( json , 5)
			--jsonData.chat_history = RemoveMySelfSay(jsonData.chat_history)
			XCLOG("OK in ShowChatCellView....1")
			SaveChattingData( jsonData.chat_history )
			XCLOG("OK in ShowChatCellView....2")
			--RemoveRededMessage()
			RemoveMySelfSay(CurrentChattingCellDataTab)
			XCLOG("OK in ShowChatCellView....3")
			UpdateRedRound(CurrentChattingCellDataTab)
			XCLOG("OK in ShowChatCellView....4")
			UpdateChattingMessage(CurrentChattingCellDataTab)
			XCLOG("OK in ShowChatCellView....5")
			CurrentChattingCellDataTab = {}
		end

	end
end

function UpdateRedRound( jsonData )
	XCLOG("OK in UpdateRedRound....1")
	if jsonData == nil then 
		WorldMessageCurrentCount = WorldMessageCurrentCount
		GuildMessageCurrentCount = GuildMessageCurrentCount
		PrivateMessageCurrentCount = PrivateMessageCurrentCount
	else
		if jsonData.zone == nil then
			WorldMessageCurrentCount = WorldMessageCurrentCount
		else
			WorldMessageCurrentCount = #jsonData.zone + WorldMessageCurrentCount
		end
		if jsonData.guild == nil then
			GuildMessageCurrentCount = GuildMessageCurrentCount
		else
			GuildMessageCurrentCount = #jsonData.guild + GuildMessageCurrentCount
		end
		if jsonData.personal == nil then
			PrivateMessageCurrentCount = PrivateMessageCurrentCount
		else
			PrivateMessageCurrentCount = #jsonData.personal + PrivateMessageCurrentCount
		end
	end
	
	XCLOG("OK in UpdateRedRound....2")
	--如果聊天界面显示，某一个聊天信息数为0
	if ChatingView:isHide() == false then
		if CurrentChattingMode == WORLDTYPE then
			WorldMessageCurrentCount = 0
		elseif CurrentChattingMode == GUILDTYPE then
			GuildMessageCurrentCount = 0
		elseif CurrentChattingMode == PERSONTYPE then
			PrivateMessageCurrentCount = 0
		end
	end
	XCLOG("OK in UpdateRedRound....3")
	if WorldMessageCurrentCount == 0 then
		XCLOG("OK in UpdateRedRound....31")
		WorldChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInWorld"))
	else
		XCLOG("OK in UpdateRedRound....32")
		WorldChatingLabel:setText(GetMultiLang2("ml_ChatingRoomWindow&&WorldMessageCount",1,WorldMessageCurrentCount))		
	end

	XCLOG("OK in UpdateRedRound....4")
	if GuildMessageCurrentCount == 0 then
		XCLOG("OK in UpdateRedRound....41")
		GuildChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInGuild"))
	else
		XCLOG("OK in UpdateRedRound....42")
		GuildChatingLabel:setText(GetMultiLang2("ml_ChatingRoomWindow&&GuildMessageCount",1,GuildMessageCurrentCount))
		RedRoundBackground:setHide(false)
		XCLOG("OK in UpdateRedRound....43")
		RedRoundLabel:setText(tostring(GuildMessageCurrentCount))
	end

	XCLOG("OK in UpdateRedRound....5")
	if PrivateMessageCurrentCount == 0 then
		XCLOG("OK in UpdateRedRound....51")
		PrivateChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate"))
	else
		XCLOG("OK in UpdateRedRound....52")
		PrivateChatingLabel:setText(GetMultiLang2("ml_ChatingRoomWindow&&PersonalMessageCount",1,PrivateMessageCurrentCount))
		RedRoundBackground:setHide(false)
		XCLOG("OK in UpdateRedRound....53")
		RedRoundLabel:setText(tostring(PrivateMessageCurrentCount + GuildMessageCurrentCount))
	end
	XCLOG("OK in UpdateRedRound....6")
	if PrivateMessageCurrentCount == 0 and GuildMessageCurrentCount == 0 then
		RedRoundBackground:setHide(true)
	end
	XCLOG("OK in UpdateRedRound....7")
end

function WorldRedROundCountZero()
	WorldMessageCurrentCount = 0
	WorldChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInWorld"))
end

function GuildMessageCountZero()
	GuildMessageCurrentCount = 0
	GuildChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&ChatingInGuild"))
end

function PersonalMessageCountZero()
	PrivateMessageCurrentCount = 0
	PrivateChatingLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate"))
	RedRoundLabel:setText("")
	RedRoundBackground:setHide(true)
end

function RemoveMySelfSay( jsonData )
	for chattingType,chattingTab in pairs(jsonData) do
		for key , value in pairs(chattingTab) do
			XCLOG("value.uid"..value.uid)
			XCLOG("UserUID"..UserUID)
			if value.type == 1 then
				table.remove(chattingTab , key)
			else
				if value.uid == UserUID then
					table.remove(chattingTab , key)
					XCLOG("删除")
				end
			end
			
		end
	end
	XCLOG("删除以后："..json4lua_encode(jsonData))
end

function UpdateChattingMessage( jsonData )
	local worldTab = jsonData.zone
	XCLOG("worldTab:"..json4lua_encode(worldTab))
	if worldTab ~= nil and worldTab ~= {} then
		local count = #worldTab
		for i=count,1,-1 do
			--local msg = MakeUpTellingSelfToData(worldTab[i] , WORLDTYPE)
			CreateChatingCellByType(worldTab[i] , WORLDTYPE)
		end
	end
	
	local guildTab = jsonData.guild
	XCLOG("guildTab:"..json4lua_encode(guildTab))
	if guildTab ~= nil and guildTab ~= {} then
		local count = #guildTab
		for i=count,1,-1 do
			--local msg = MakeUpTellingSelfToData(guildTab[i] , GUILDTYPE)
			CreateChatingCellByType(guildTab[i] , GUILDTYPE)
		end
	end
	
	local personTab = jsonData.personal
	XCLOG("...PERSONTYPE:"..json4lua_encode(personTab))
	if personTab ~= nil and personTab ~= {} then
		local count = #personTab
		for i=count,1,-1 do
			--local msg = MakeUpTellingSelfToData(personTab[i] , PERSONTYPE)
			local str1 = nil
			if personTab[i].type == 1 then
				--str1 = "我 对 ".. personTab[1].name .." 说："
				str1 = GetMultiLang2("ml_ChatingRoomWindow&&ChatToSb",1,personTab[1].name)
			else
				str1 = personTab[1].name .. GetMultiLang("ml_ChatingRoomWindow&&SayToMe")
			end
			
			CreateChatingCellByType(personTab[i] , PERSONTYPE ,str1)
		end
	end
end
-- *************************************************
-- Tool Functions
-- *************************************************
--聊天面板滑入，滑出。
function AnimationOnShow()
	--sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	BG:setHide(false)
	OnAnimationSmall()
	ChatingView:setHide(false)
	WorldChatingButtonPressed(nil)
	ChatingView:setPositionTrans(ChatingViewPosX + sw ,ChatingViewPosY,ChatingViewPosX,ChatingViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end
function AnimationOnHide()
	BG:setHide(true)
	ChatingButtonView_ChattingButton:setTouchEnable(1)
	ChatingView:setPositionTrans(ChatingViewPosX,ChatingViewPosY,ChatingViewPosX + sw,ChatingViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnHideTweenComplete", 0.5)
end

function AllianceGayChating(msg)
	BackButton:setTouchEnable(1)
	BG:setHide(false)
	ChatingView:setHide(false)
	OnAnimationSmall()
	ChatingView:setPositionTrans(ChatingViewPosX + sw ,ChatingViewPosY,ChatingViewPosX,ChatingViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)

	PrivateChatingButtonPressed( self )
	CurrentPersonalChattingUID2 = msg.uid
	PersonalNameStr = msg.name
	UidToName = msg.name
	SetPersonalEditorPos()
end
--世界，公会，私人3个按钮的亮度调节
function SetChattingButtonGray( world , Guild , Private)
	WorldChatingView:enableBrightnessDecay( world )
    GuildChatingView:enableBrightnessDecay( Guild )
    PrivateChatingView:enableBrightnessDecay( Private )
end

function OnHideTweenComplete()  
	--sendEvent( EVENT_DISABLE_DOCK, nil, "Dock",true)
	ChatingView:setHide(true)
end

function GetKeyBoardMoveLength()
	if (IsRunningOnLowMemoryDevice() == true) and (getPlatformToStr() == "Windows Phone 8") then
		return KYEBOARD_MAX_MOVELENGTH
	else
		return KYEBOARD_MIN_MOVELENGTH
	end
end

--键盘显示和消失时，聊天面板向上，向下移动
function OnChatingMessageKeyboardShow( self )
	NameLabel:setHide(false)
	PoindOutLabel:setHide(true)
	CurrentChattingDesc = nil
	XCLOG("OnChatingMessageKeyboardShow")
	local curX = ChatingView:getX()
	--local curY = ChatingView:getY()
	
	local curY = 88
	XCLOG("curY...:"..curY)
	local endY = curY - KeyBoardMoveLength
	--ChatingView:setY(endY)
	ChatingView:setPositionTrans(curX,curY,curX,endY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "ScoreToBottom", 0.5)
end
function OnChatingMessageKeyboardHide( self )
	--ChattingMessageEditor:editorClear()
	--PoindOutLabel:setHide(false)
	XCLOG("OnChatingMessageKeyboardShow")
	ChatingView:setPositionTrans(ChatingViewPosX,ChatingViewPosY - KeyBoardMoveLength,ChatingViewPosX,ChatingViewPosY,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "ScoreToBottom", 0.5)
	CurrentChattingDesc = self:getText()
	
	if CurrentChattingDesc == "" then
		PoindOutLabel:setHide(false)
		NameLabel:setHide(true)
	else
		NameLabel:setHide(false)
	end
end

--ListView滑动到底部
function ScoreToBottom()
	if CurrentChattingMode == WORLDTYPE then
		WorldChatingScorllView:scrollToBottom()          --滑动到底部
	elseif CurrentChattingMode == GUILDTYPE then
		GuildChatingScorllView:scrollToBottom()
	elseif CurrentChattingMode == PERSONTYPE then
		PersonChatingScorllView:scrollToBottom()
	end	
end

--世界，公会，私人3种聊天方式的改变
function ChangeModeAnimation( type )
	if type == WORLDTYPE then
		XCLOG("..............WORLDTYPE")
		GuildChatingScorllView:setHide(true)
		PersonChatingScorllView:setHide(true)
		WorldChatingScorllView:setX( WorldChatingScorllView:getX() + 640 )
		WorldChatingScorllView:setHide(false)
		WorldChatingScorllView:setPositionTrans(WorldChatingScorllView:getX(),WorldChatingScorllView:getY(),WorldChatingScorllView:getX()-640,WorldChatingScorllView:getY(),
			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)

	elseif type == GUILDTYPE then
		XCLOG("..............GUILDTYPE")
		PersonChatingScorllView:setHide(true)
		WorldChatingScorllView:setHide(true)
		GuildChatingScorllView:setX( GuildChatingScorllView:getX() + 640 )
		GuildChatingScorllView:setHide(false)
		GuildChatingScorllView:setPositionTrans(GuildChatingScorllView:getX(),GuildChatingScorllView:getY(),GuildChatingScorllView:getX()-640,GuildChatingScorllView:getY(),
			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)

	elseif type == PERSONTYPE then
		XCLOG("..............PERSONTYPE")
		GuildChatingScorllView:setHide(true)
		WorldChatingScorllView:setHide(true)
		PersonChatingScorllView:setX( PersonChatingScorllView:getX() + 640 )
		PersonChatingScorllView:setHide(false)
		PersonChatingScorllView:setPositionTrans(PersonChatingScorllView:getX(),PersonChatingScorllView:getY(),PersonChatingScorllView:getX()-640,PersonChatingScorllView:getY(),
			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0.5)

	end 
end

--创建cell
function CreateChatingCellByType(aData, type, str1)
	if type == WORLDTYPE then
		local cellView = CreateChatingCell( aData , WorldChatingScorllView , WorldPosY ,false , nil)
		WorldPosY = WorldPosY + cellView:getHeight()
		WorldChatingScorllView:setSize(WorldChatingScorllView:getWidth(),WorldChatingScorllView:getHeight())

	elseif type == GUILDTYPE then
		local cellView = CreateChatingCell( aData , GuildChatingScorllView , GuildPosY ,false , nil)
		GuildPosY = GuildPosY + cellView:getHeight()
		GuildChatingScorllView:setSize(GuildChatingScorllView:getWidth(),GuildChatingScorllView:getHeight())

	elseif type == PERSONTYPE then
		local cellView = CreateChatingCell( aData , PersonChatingScorllView , PersonPosY , true , str1)
		PersonPosY = PersonPosY + cellView:getHeight()
		PersonChatingScorllView:setSize(PersonChatingScorllView:getWidth(),PersonChatingScorllView:getHeight())
	end
end

function CreateChatingCell(aData, parent, posY, personal, str1)
	XCLOG("注销---4")

	XCLOG("...........aData:"..json4lua_encode(aData))
	local cellView = AddView( parent , aData.name , 0, posY, 640, 100, true, false)
	XCLOG("----------1")
	AddImageView(cellView, "vipImg", 30, 22, 35, 28, false, false, false, "png/arena/v"..aData.viplevel..".png", false)
	XCLOG("----------2")
	AddImageView(cellView, "moJiImg", 70, 20, 150, 32, false, false, false, "png/ui/windows/ChatingSystem/moji.png", false)
	XCLOG("----------3")

	
	local name = nil
	if personal == true then
		name = str1
	else
		name = aData.name
	end

	local uid = nil
	if personal == true then
		if aData.type == 1 then
			uid = UserUID
		else
			uid = aData.uid
		end
	else
		uid = aData.uid
	end

	AddLabelView(cellView, "sagTo", 80, 20, 250, 32, AlignLeft, "Default-30", 30,"ff7dd3fb", false, name)
	XCLOG("----------4")
	local year,mon,day,hour,min = DataCenterGetBrokenDownCustomizedTime(aData.time)
	local h = tostring(hour)
	local m = tostring(min)
	if hour/10 < 1 then
		h = "0"..hour
	end
	if min/10 < 1 then
		m = "0"..min
	end

    local timeSend = h..":"..m
	AddLabelView(cellView, "timeTo", 500, 20, 50, 32, AlignLeft, "Default-26", 26,"FFF7EBD8", false, timeSend)
	XCLOG("----------5")
	AddButtonView(cellView, uid, 80, 20, 250, 32, "PersonalChattingButtonPressed", "Default-30", 30, "00ffffff", false, "", "", "")
	XCLOG("----------6")
	local dec = aData.text
	local chattingMsg = AddRichTextView(cellView, "chattingMessage", 80, 70, 500, 50, false, "Default-26", 26, "FFF7EBD8", false, dec)
	chattingMsg:rtClear()
	XCLOG("ssssssssss:"..tostring(dec))
    textHeight = chattingMsg:rtAppendText( dec, "Default-26", 26, "FFF7EBD8" )
    chattingMsg:setSize(chattingMsg:getWidth(), textHeight)

    cellView:setSize(cellView:getWidth(),textHeight+93)
    AddImageView(cellView, "lineImg", 2, cellView:getHeight()-3, 636, 3, false, false, false, "png/ui/windows/ChatingSystem/moji.png", false)
    XCLOG("创建完成")
	return cellView
end

--构建自己对别人说的话的数据
function MakeUpTellingToSelfData(str)
	local chattingData = {}
	GetCurrentTime()
	
	chattingData.viplevel = VIPLevel
	chattingData.name = UserName
	chattingData.time = CurrentDateString
	chattingData.text = str
	chattingData.uid = UserUID
	
	return chattingData
end

--构建别人对自己说的话的数据
function MakeUpTellingSelfToData(data , type)
	local chattingData = {}
	if type == WORLDTYPE then
		chattingData[1] = DataCenterVipExp2Level(data.vipPoint)
		chattingData[2] = data.name
		local y,m,d,h,m = DataCenterGetBrokenDownCustomizedTime(data.ts)
		local timeStr   = h.." : "..m
		chattingData[3] = timeStr
		chattingData[4] = data.content
		chattingData[5] = data.uid
	elseif type == GUILDTYPE then
		chattingData[1] = DataCenterVipExp2Level(data.vipPoint)
		chattingData[2] = data.name
		local y,m,d,h,m = DataCenterGetBrokenDownCustomizedTime(data.ts)
		local timeStr   = h.." : "..m
		chattingData[3] = timeStr
		chattingData[4] = data.content
		chattingData[5] = data.uid
	elseif type == PERSONTYPE then
		chattingData[1] = DataCenterVipExp2Level(data.vipPoint)
		chattingData[2] = data.name .. GetMultiLang("ml_ChatingRoomWindow&&SayToMe")
		local y,m,d,h,m = DataCenterGetBrokenDownCustomizedTime(data.ts)
		local timeStr   = h.." : "..m
		chattingData[3] = timeStr
		chattingData[4] = data.content
		chattingData[5] = data.uid
	end
	return chattingData 
end

--获得玩家姓名，vip
function GetUserNameAndVipLevel()
	local nameJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&customName" )
	UserName = json4lua_decode(nameJson)
	local vipPointJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&vipPoint" )
	local vipPointData = json4lua_decode(vipPointJson)
    VIPLevel = DataCenterVipExp2Level(vipPointData)
end

--获得当前时间
function GetCurrentTime()
	--local date =  DataCenterGetServerTime()
	--local year,mon,day,hour,min = DataCenterGetBrokenDownCustomizedTime(date)
	--XCLOG("时间："..tostring(year).."/"..tostring(mon).."/"..tostring(day).."  "..tostring(hour)..":"..tostring(min))
	CurrentDateString =  DataCenterGetServerTime()
end

--获得公会Id
function GetUserGuildId()
	local guildIdJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_alliance&&allianceId")
	UserGuildId = json4lua_decode(guildIdJson)
	XCLOG("UserGuildId:"..tostring(UserGuildId))
end

--获得用户UID
function GetUserUID()
	local uidJson = DataCenterGetCustomData("user_num_uid")
	if uidJson ~= nil then
		UserUID = json4lua_decode(uidJson)
	end
end

--世界 回调
function WorldChattingCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("is-ec:"..tostring(ec))
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("wwwwwwwwwwwwwdataJson:"..dataJson)
        WorldChattedFreeCount = WorldChattedFreeCount + 1
        SettingWorldChatting( WorldChattedFreeCount )
        SendWorlcCost = WorldChattingCost
        IsPassTime = true
        local jsonData = json4lua_decode(dataJson)
        if jsonData.flag ~= 0 then
        	ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
        end
    else
    	ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
    end
end

--公会 回调
function GuildChattingCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("is-ec:"..tostring(ec))
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson:"..dataJson)
    else
    	ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
    end
end

--私聊回调
function PersnalChattingCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("is-ec:"..tostring(ec))
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("persondataJson:"..dataJson)
    else
    	ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
    end
end
-- *************************************************
-- onEvent Functions
-- *************************************************
QuitChatMessageView = false
function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
   		XCLOG("注销---1")
   		WorldChatingScorllView:deleteAllSubView()
   		GuildChatingScorllView:deleteAllSubView()
   		PersonChatingScorllView:deleteAllSubView()
   		WorldChatingScorllView:setSize(WorldChatingScorllView:getWidth() , WorldChatingScorllView:getHeight())
   		GuildChatingScorllView:setSize(GuildChatingScorllView:getWidth() , GuildChatingScorllView:getHeight())
   		PersonChatingScorllView:setSize(PersonChatingScorllView:getWidth() , PersonChatingScorllView:getHeight())
   		WorldPosY = 0
   		GuildPosY = 0
   		PersonPosY = 0
   		DisableTimer(FlushMessageTimer)
   		DisableTimer(WorldIntervalTimer)
		WorldIntervalTimer = nil
   		AnimationOnHide()
   		CurrentChattingMode = WORLDTYPE
   		IsLogOut = true
   		thisGroup:setHide(true)
   	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
   		MessageOKCallBack()
   	elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
   		MessageCancelCallBack()
   	elseif msgid == EVENT_PRIVATE_CHATING_ALLIANCE then
   		local str = is:readUTF8()
   		XCLOG("str......"..str)
   		local privateChaterMsg = json4lua_decode(str)
   		AllianceGayChating(privateChaterMsg)
   	elseif msgid == EVENT_PRIVATE_MESSAGE_FRIEND_ENEMY_INFO then
   		thisGroup:setHide(false)
   		local str = is:readUTF8()
   		XCLOG("str......"..str)
   		local privateChaterMsg = json4lua_decode(str)
   		AllianceGayChating(privateChaterMsg)
   		QuitChatMessageView = true
	elseif msgid == EVENT_SET_TELL_DATA then
   		local str = is:readUTF8()
   		XCLOG("OK SHOW EVENT_SET_TELL_DATA" .. tostring(str))
   		local aData = MakeUpTellingToSelfData(str)
   		CreateChatingCellByType(aData , WORLDTYPE)
   	end
end

--  ********************
--  刷新世界聊天按钮显示
--  ********************

--获得关于世界聊天设置
function GotWorldChattingCount( )
	local json = DataCenterGetUserArchiveObjectString("global_setting&&WorldChattingFreeCount&&value")
	XCLOG("设置的聊天次数："..json)
	if json ~= nil then
		WorldChattingFreeCount = json4lua_decode(json)
	end
end

--获得世界聊天每次花费
function GotChattingCost( )
	local json = DataCenterGetUserArchiveObjectString("global_setting&&WorldChattingCost&&value")
	XCLOG("设置的花费："..json)
	if json ~= nil then
		WorldChattingCost = json4lua_decode(json)
	end
end

function SettingWorldChatting( count )
	if count >= WorldChattingFreeCount then
		-- WorldChatShowLabel:setText(WorldChattingCost)
		-- WorldChatFreeLabel:setHide(true)
		-- WorldChatYuanBaoImage:setHide(false)
		SendWorlcCost = WorldChattingCost
	else
		-- WorldChatShowLabel:setText(WorldChattingFreeCount - count)
		-- WorldChatFreeLabel:setHide(false)
		-- WorldChatYuanBaoImage:setHide(true)
		SendWorlcCost = 0
	end
end

function WorldChattingIsOn()
	ChatingView_EditorView_WorldChatBtnView:setHide(false)
	ChatingView_EditorView_ChatButton:setHide(true)
end

function WorldChattingIsOff()
	ChatingView_EditorView_WorldChatBtnView:setHide(true)
	ChatingView_EditorView_ChatButton:setHide(false)
end


--  ********************
--  切磋功能
--  ********************

function OnOfflinePVPButtonPressed()
	if CurrentPersonalChattingUID1~=nil and CurrentPersonalChattingUID1~="" then
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( CurrentPersonalChattingUID1 )
	    local bis = OutputStreamToInputStream( bos )

	    sendEvent( EVENT_SHOW_OFFLINE_PVP_CONFIRM_WINDOW, bis, "MessageLayer" )
	end
end

