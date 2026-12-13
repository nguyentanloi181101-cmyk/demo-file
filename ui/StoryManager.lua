-- StoryManager.lua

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


kNodeType_SHOW_UI						= 1
kNodeType_HIDE_UI						= 2
kNodeType_BATTLE_ENTER_STORY_MODE		= 3
kNodeType_BATTLE_LEAVE_STORY_MODE		= 4
kNodeType_BATTLE_STORY_MODE_LOAD_ROLE	= 26
kNodeType_BATTLE_STORY_MODE_ADD_ROLE	= 5
kNodeType_BATTLE_STORY_MODE_ROLE_GO_INTO_POSITION = 20
kNodeType_BATTLE_STORY_MODE_KILL_ROLE	= 6
kNodeType_BATTLE_STORY_MODE_ATTACK		= 7
kNodeType_CONVERSATION					= 8
kNodeType_PLAY_BG_MUSIC					= 9
kNodeType_STOP_BG_MUSIC					= 10
kNodeType_SHOW_CONVERSATION_BOX			= 11
kNodeType_SHOW_CONVERSATION_FULLSCREEN	= 12
kNodeType_HIDE_CONVERSATION_UI			= 13
kNodeType_SHOW_BLACK_SCREEN				= 14
kNodeType_HIDE_BLACK_SCREEN				= 15
kNodeType_PLAY_VOCAL					= 16
kNodeType_STOP_VOCAL					= 17
kNodeType_SHOW_LOADING					= 18
kNodeType_HIDE_LOADING					= 19
kNodeType_CLEAR_CONVERSATION			= 21

kNodeType_CONVERSATION_MODE_2			= 22
kNodeType_HIDE_CONVERSATION_MODE_2		= 23

kNodeType_SHOW_SKIP_STORYLINE_BUTTON	= 24
kNodeType_HIDE_SKIP_STORYLINE_BUTTON	= 25




CurrentStoryLineHeadID = 0
CurrentStoryLineSkipID = 0
CurrentStoryLineCallBackGroup = ""
EventParserTable = {}

kSideOurSide = 0
kSideEnemySide = 1

kTransitionTypeDelay 	= 0
kTransitionTypeCB		= 1 -- CALL BACK

NextNodeID = 0
CurrentNodeID = 0

SkipFlag = false

DelayEventSkipFlag = false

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


function PlayUIBGMusic(MusicKey)
	local src = BGMusicSrcs[MusicKey]
	if src == nil then
		src = BGMusicSrcs["MainUIMusic"]
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(src)
    bos:writeBool(true)
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_CHANGE_MUSIC, bis, "UIMainFrame")
end


-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
end 

function onHide()
end

function onLoad()
	thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_START_STORY_LINE, EVENT_STORY_MANAGER_START_STORY_LINE)
    thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_STOP_STORY_LINE, EVENT_STORY_MANAGER_STOP_STORY_LINE)
    thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_ACTION_DID_FINISHED, EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
    thisGroup:addListenerMsgRange(EVENT_STORY_MANAGER_SKIP, EVENT_STORY_MANAGER_SKIP)
    

	GeneralInitialization()
	MainInitialization()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
end


function MainInitialization()
	CurrentStoryLineHeadID = 0
	CurrentStoryLineSkipID = 0
	EventParserTable[kNodeType_CONVERSATION] 						= PEFConversation
	EventParserTable[kNodeType_BATTLE_STORY_MODE_ADD_ROLE] 			= PEFBattleStoryModeAddRole
	EventParserTable[kNodeType_BATTLE_STORY_MODE_KILL_ROLE]		 	= PEFBattleStoryModeKillRole
	EventParserTable[kNodeType_BATTLE_STORY_MODE_ATTACK] 			= PEFBattleStoryModeAttack
	EventParserTable[kNodeType_BATTLE_ENTER_STORY_MODE] 			= PEFBattleEnterStoryMode
	EventParserTable[kNodeType_BATTLE_LEAVE_STORY_MODE] 			= PEFBattleLeaveStoryMode
	EventParserTable[kNodeType_SHOW_UI] 							= PEFShowUI
	EventParserTable[kNodeType_HIDE_UI] 							= PEFHideUI
	EventParserTable[kNodeType_PLAY_BG_MUSIC] 						= PEFPlayBGMusic
	EventParserTable[kNodeType_STOP_BG_MUSIC] 						= PEFStopBGMusic
	EventParserTable[kNodeType_SHOW_CONVERSATION_BOX]				= PEFShowConversationBox
	EventParserTable[kNodeType_HIDE_CONVERSATION_UI]				= PEFHideConversationUI
	EventParserTable[kNodeType_SHOW_BLACK_SCREEN]					= PEFShowBlackScreen
	EventParserTable[kNodeType_HIDE_BLACK_SCREEN]					= PEFHideBlackScreen
	EventParserTable[kNodeType_SHOW_CONVERSATION_FULLSCREEN]		= PEFShowConversationFullScreen
	EventParserTable[kNodeType_PLAY_VOCAL]							= PEFPlayVocal
	EventParserTable[kNodeType_STOP_VOCAL]							= PEFStopVocal
	EventParserTable[kNodeType_SHOW_LOADING]						= PEFShowLoading
	EventParserTable[kNodeType_HIDE_LOADING]						= PEFHideLoading
	EventParserTable[kNodeType_BATTLE_STORY_MODE_ROLE_GO_INTO_POSITION]	= PEFBattleStoryModeRoleGoIntoPosition
	EventParserTable[kNodeType_CLEAR_CONVERSATION]					= PEFClearConversation
	EventParserTable[kNodeType_CONVERSATION_MODE_2]					= PEFConversationMode2
	EventParserTable[kNodeType_HIDE_CONVERSATION_MODE_2]			= PEFHideConversationMode2
	EventParserTable[kNodeType_SHOW_SKIP_STORYLINE_BUTTON]			= PEFShowSkipStorylineButton
	EventParserTable[kNodeType_HIDE_SKIP_STORYLINE_BUTTON]			= PEFHideSkipStorylineButton
	EventParserTable[kNodeType_BATTLE_STORY_MODE_LOAD_ROLE]			= PEFBattleStoryModeLoadRole
	
end

function onEvent(msgid, is)
	if msgid == EVENT_GAME_LOG_OUT then
	
		OnEventGameLogout()
		
   	elseif msgid == EVENT_STORY_MANAGER_ACTION_DID_FINISHED then
   		
   			OnEventActionDidFinished(is)
   		
   	elseif msgid == EVENT_STORY_MANAGER_START_STORY_LINE then
   		if is:available() then
   			OnEventStartStoryLine(is)
   		end
   	elseif msgid == EVENT_STORY_MANAGER_STOP_STORY_LINE then
   		if is:available() then
   			OnEventStopStoryLine(is)
   		end
   		
   	elseif msgid == EVENT_STORY_MANAGER_SKIP then
   		
   		OnEventSkipStoryLine()
   	
    end
end  


-- *************************************************
-- onEvent Functions
-- *************************************************

function OnEventSkipStoryLine()
--	SkipFlag = true
	NextNodeID = CurrentStoryLineSkipID
	DelayEventSkipFlag = true
end

function ResetStoryManager()
	StopBackgroundMusic()
	CurrentStoryLineHeadID = 0
	CurrentStoryLineSkipID = 0
	CurrentStoryLineCallBackGroup = ""

	NextNodeID = 0
	CurrentNodeID = 0

	SkipFlag = false
	DelayEventSkipFlag = false
end

function OnEventGameLogout()
	ResetStoryManager()
end

function OnEventActionDidFinished(is)
	XCLOG("OK IN OnEventActionDidFinished ... NextNodeID:" .. NextNodeID .. " CurrentNodeID:" .. CurrentNodeID)
	if SkipFlag == true then
		return
	end
	if NextNodeID <= 0 then
		StoryLineDidFinished()
		return
	end
	
	local groupName = is:readUTF8()
	local EventNodeInfoStr 		= DataCenterGetUserArchiveObjectString("sub_conversation&&" .. tostring(CurrentNodeID))
	local EventNodeInfoTable 	= json4lua_decode(EventNodeInfoStr)
	if EventNodeInfoTable.uiGroup ~= groupName then
		return
	end
	
	EventNodeInfoStr 		= DataCenterGetUserArchiveObjectString("sub_conversation&&" .. tostring(NextNodeID))
	XCLOG("OK IN OnEventActionDidFinished ... EventNodeInfoStr:" .. EventNodeInfoStr)
	EventNodeInfoTable 	= json4lua_decode(EventNodeInfoStr)
	
	if TransitionTypeStringToTransitionType(EventNodeInfoTable.transType) == kTransitionTypeCB then
		XCLOG("OK IN OnEventActionDidFinished ... EventNodeInfoStr:" .. EventNodeInfoStr .. " DealWithEventNode...")
		DealWithEventNode(NextNodeID) 
	end
end

function OnEventStartStoryLine(is)
	XCLOG("OK IN OnEventStartStoryLine ...")
	SkipFlag						= false
	DelayEventSkipFlag				= false
	CurrentStoryLineHeadID 			= is:readInt()
	CurrentStoryLineSkipID 			= is:readInt()
	CurrentStoryLineCallBackGroup 	= is:readUTF8()
	XCLOG("OK IN OnEventStartStoryLine ...CurrentStoryLineHeadID:" .. CurrentStoryLineHeadID)
	DealWithEventNode(CurrentStoryLineHeadID)
end

function OnEventStopStoryLine(is)
	CurrentStoryLineHeadID = 0
end


-- *************************************************
-- Main Functions
-- *************************************************

function TransitionTypeStringToTransitionType(TypeString)
	if TypeString == "DELAY" then
		return kTransitionTypeDelay
	else
		return kTransitionTypeCB
	end
end

function SideStringToSideType(SideString)
	if SideString == "ENEMY" then
		return kSideEnemySide
	else
		return kSideOurSide
	end
end

function AttackTypeStrToAttackType(TypeString)
	if TypeString == "BURST" then
		return kActionIDBurstAttack
	else
		return kActionIDAttack
	end
end

function BoolStrToBoolValue(String)
	if String == "TRUE" then
		return true
	else
		return false
	end
end

function NodeTypeStrToNodeTypeIndex(NodeTypeStr)
	if NodeTypeStr == "CONVERSATION" then
		return kNodeType_CONVERSATION
	elseif NodeTypeStr == "BATTLE_STORY_MODE_ADD_ROLE" then
		return kNodeType_BATTLE_STORY_MODE_ADD_ROLE
	elseif NodeTypeStr == "BATTLE_STORY_MODE_LOAD_ROLE" then
		return kNodeType_BATTLE_STORY_MODE_LOAD_ROLE
	elseif NodeTypeStr == "BATTLE_STORY_MODE_ROLE_GO_INTO_POSITION" then
		return kNodeType_BATTLE_STORY_MODE_ROLE_GO_INTO_POSITION
	elseif NodeTypeStr == "BATTLE_STORY_MODE_KILL_ROLE" then
		return kNodeType_BATTLE_STORY_MODE_KILL_ROLE
	elseif NodeTypeStr == "BATTLE_STORY_MODE_ATTACK" then
		return kNodeType_BATTLE_STORY_MODE_ATTACK
	elseif NodeTypeStr == "BATTLE_ENTER_STORY_MODE" then
		return kNodeType_BATTLE_ENTER_STORY_MODE
	elseif NodeTypeStr == "BATTLE_LEAVE_STORY_MODE" then
		return kNodeType_BATTLE_LEAVE_STORY_MODE
	elseif NodeTypeStr == "SHOW_UI" then
		return kNodeType_SHOW_UI
	elseif NodeTypeStr == "HIDE_UI" then
		return kNodeType_HIDE_UI
	elseif NodeTypeStr == "PLAY_BG_MUSIC" then
		return kNodeType_PLAY_BG_MUSIC
	elseif NodeTypeStr == "STOP_BG_MUSIC" then
		return kNodeType_STOP_BG_MUSIC
	elseif NodeTypeStr == "SHOW_CONVERSATION_BOX" then
		return kNodeType_SHOW_CONVERSATION_BOX
	elseif NodeTypeStr == "HIDE_CONVERSATION" then
		return kNodeType_HIDE_CONVERSATION_UI
	elseif NodeTypeStr == "SHOW_BLACK_SCREEN" then
		return kNodeType_SHOW_BLACK_SCREEN
	elseif NodeTypeStr == "HIDE_BLACK_SCREEN" then
		return kNodeType_HIDE_BLACK_SCREEN
	elseif NodeTypeStr == "SHOW_CONVERSATION_FULL_SCREEN" then
		return kNodeType_SHOW_CONVERSATION_FULLSCREEN
	elseif NodeTypeStr == "PLAY_VOCAL" then
		return kNodeType_PLAY_VOCAL
	elseif NodeTypeStr == "STOP_VOCAL" then
		return kNodeType_STOP_VOCAL
	elseif NodeTypeStr == "SHOW_LOADING" then
		return kNodeType_SHOW_LOADING
	elseif NodeTypeStr == "HIDE_LOADING" then
		return kNodeType_HIDE_LOADING
	elseif NodeTypeStr == "CLEAR_CONVERSATION" then
		return kNodeType_CLEAR_CONVERSATION
	elseif NodeTypeStr == "CONVERSATION_MODE_2" then
		return kNodeType_CONVERSATION_MODE_2
	elseif NodeTypeStr == "HIDE_CONVERSATION_MODE_2" then
		return kNodeType_HIDE_CONVERSATION_MODE_2
	elseif NodeTypeStr == "SHOW_SKIP_STORYLINE_BUTTON" then
		return kNodeType_SHOW_SKIP_STORYLINE_BUTTON
	elseif NodeTypeStr == "HIDE_SKIP_STORYLINE_BUTTON" then
		return kNodeType_HIDE_SKIP_STORYLINE_BUTTON
	else
		return 0
	end
end

function DealWithEventNode(start_node_id)
	XCLOG("OK IN DealWithEventNode ... start_node_id:" .. start_node_id)
	if SkipFlag == true then
		return
	end
	
	local EventNodeID			= start_node_id
	if EventNodeID <= 0 then
		StoryLineDidFinished()
		return
	end
	local EventNodeInfoStr 		= DataCenterGetUserArchiveObjectString("sub_conversation&&" .. tostring(EventNodeID))
	XCLOG("OK IN DealWithEventNode ... EventNodeInfoStr:" .. EventNodeInfoStr)
	local EventNodeInfoTable 	= json4lua_decode(EventNodeInfoStr)
	
	while EventNodeID ~= 0 do
		if SkipFlag == true then
			return
		end
		ParseEventNode(EventNodeInfoTable)
		CurrentNodeID 		= EventNodeID
		EventNodeID			= EventNodeInfoTable.nextId
		NextNodeID			= EventNodeID
		if EventNodeID ~= 0 then
			XCLOG("OK IN DealWithEventNode ... NextNodeID:" .. NextNodeID)
			EventNodeInfoStr	= DataCenterGetUserArchiveObjectString("sub_conversation&&" .. tostring(EventNodeID))
			EventNodeInfoTable 	= json4lua_decode(EventNodeInfoStr)
			if TransitionTypeStringToTransitionType(EventNodeInfoTable.transType) == kTransitionTypeDelay then
				XCLOG("OK IN DealWithEventNode ... NextNode:delay")
				if EventNodeInfoTable.delay > 0.0 then
					XCLOG("OK IN DealWithEventNode ... NextNodedelayTime:" .. EventNodeInfoTable.delay)
					DelayParseFunction(EventNodeInfoTable.delay)
					return
				end
			else
				XCLOG("OK IN DealWithEventNode ... DealwithNextNode")
				return
			end
		end
	end
	if NextNodeID <= 0 then
		StoryLineDidFinished()
	end
end

function StoryLineDidFinished()
	local bos = ByteArrayOutputStream()
	bos:writeInt(CurrentStoryLineHeadID)
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_STORY_MANAGER_STORY_LINE_DID_FINISHED, bis, CurrentStoryLineCallBackGroup)
end

function DelayParseFunction(delayTime)
	MainFrame:setDelayEvent(delayTime, "DelayParseFunctionCallBack", NextNodeID)
end

function DelayParseFunctionCallBack(ft, c, ud)
	if DelayEventSkipFlag == true then
		DelayEventSkipFlag = false
		return
	end
	XCLOG("OK IN DelayParseFunctionCallBack ... node_id:" .. ud)
	DealWithEventNode(ud)
end

function ParseEventNode(EventNodeInfoTable)
	local Parser = EventParserTable[NodeTypeStrToNodeTypeIndex(EventNodeInfoTable.eventType)] 
	if Parser ~= nil then
		XCLOG("OK IN ParseEventNode ... START PARSE NODE, ID:" .. EventNodeInfoTable.id)
		SendGuideStepEvent( EventNodeInfoTable.id )
		Parser(EventNodeInfoTable)
	end
end

function PEFBattleStoryModeLoadRole(EventNodeInfoTable)
	local bos = ByteArrayOutputStream() 
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeInt(kBattleStoryModeActionTypeLoadRole)
	
	bos:writeInt(SideStringToSideType(EventNodeInfoTable.eventData[1]))
	bos:writeInt(EventNodeInfoTable.eventData[2])
	bos:writeInt(EventNodeInfoTable.eventData[3])
	bos:writeInt(EventNodeInfoTable.eventData[4])
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_BATTLE_STORY_MODE_ACTION, bis, "BattleMainFrame")
end

function PEFBattleStoryModeAddRole(EventNodeInfoTable)
	local bos = ByteArrayOutputStream() 
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeInt(kBattleStoryModeActionTypeRoleAppear)
	
	bos:writeInt(SideStringToSideType(EventNodeInfoTable.eventData[1]))
	bos:writeInt(EventNodeInfoTable.eventData[2])
	bos:writeInt(EventNodeInfoTable.eventData[3])
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[4]))
	bos:writeInt(EventNodeInfoTable.eventData[5])
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_BATTLE_STORY_MODE_ACTION, bis, "BattleMainFrame")
end

function PEFBattleStoryModeRoleGoIntoPosition(EventNodeInfoTable)
	local bos = ByteArrayOutputStream() 
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeInt(kBattleStoryModeActionTypeRoleGoIntoPosition)
	
	bos:writeInt(SideStringToSideType(EventNodeInfoTable.eventData[1]))
	bos:writeInt(EventNodeInfoTable.eventData[2])
	bos:writeInt(EventNodeInfoTable.eventData[3])
	bos:writeInt(EventNodeInfoTable.eventData[4])
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_BATTLE_STORY_MODE_ACTION, bis, "BattleMainFrame")
end

function PEFBattleStoryModeKillRole(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id) 
	bos:writeInt(kBattleStoryModeActionTypeRoleDisappear)
	bos:writeInt(SideStringToSideType(EventNodeInfoTable.eventData[1]))
	bos:writeInt(EventNodeInfoTable.eventData[2])
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_BATTLE_STORY_MODE_ACTION, bis, "BattleMainFrame")
end

function PEFBattleStoryModeAttack(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id) 
	bos:writeInt(kBattleStoryModeActionTypeAttack)
	bos:writeInt(AttackTypeStrToAttackType(EventNodeInfoTable.eventData[1]))
	bos:writeInt(SideStringToSideType(EventNodeInfoTable.eventData[2]))
	bos:writeInt(EventNodeInfoTable.eventData[3])
	bos:writeInt(EventNodeInfoTable.eventData[4])
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_BATTLE_STORY_MODE_ACTION, bis, "BattleMainFrame")
end

function PEFBattleEnterStoryMode(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
	bos:writeUTF8(thisGroup:getID())
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[1]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[2]))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SETUP_BATTLE_ENTER_STORY_MODE, bis, "BattleMainFrame")
end

function PEFBattleLeaveStoryMode(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[1]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[2]))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SETUP_BATTLE_LEAVE_STORY_MODE, bis, "BattleMainFrame")
end

function PEFShowUI(EventNodeInfoTable)
	XCLOG("OK IN PEFShowUI ... " .. EventNodeInfoTable.uiGroup)
	local group = UI:FindGroup(EventNodeInfoTable.uiGroup)
	if group ~= nil then
		XCLOG("OK IN PEFShowUI ... group FOUND.")
		group:setHide(false)
	end
end

function PEFHideUI(EventNodeInfoTable)
	XCLOG("OK IN PEFHideUI ... " .. EventNodeInfoTable.uiGroup)
	local group = UI:FindGroup(EventNodeInfoTable.uiGroup)
	if group ~= nil then
		XCLOG("OK IN PEFHideUI ... group FOUND.")
		group:setHide(true)
	end
end

function PEFPlayBGMusic(EventNodeInfoTable)
	PlayBackgroundMusic(EventNodeInfoTable.eventData[1], true)
end

function PEFStopBGMusic(EventNodeInfoTable)
	StopBackgroundMusic()
end


function PEFConversationMode2(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeUTF8(thisGroup:getID())
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[1]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[2]))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SHOW_TOLLGATE_CONVERSATION, bis, "Conversation")
end

function PEFConversation(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeUTF8(thisGroup:getID())
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[1]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[2]))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SHOW_CONVERSATION_WITHID, bis, "Conversation")
end

function PEFShowConversationBox(EventNodeInfoTable)
	sendEvent(EVENT_SHOW_CONVERSATION, nil, "Conversation", true)
end

function PEFHideConversationUI(EventNodeInfoTable)
	sendEvent(EVENT_HIDE_CONVERSATION, nil, "Conversation", true)
end

function PEFShowConversationFullScreen(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeInt(EventNodeInfoTable.id)
	bos:writeUTF8(thisGroup:getID())
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
	bos:writeFloat(EventNodeInfoTable.eventData[1])
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[2]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[3]))
	bos:writeBool(BoolStrToBoolValue(EventNodeInfoTable.eventData[4]))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SHOW_CONVERSATION_WITHOUT_HEADER, bis, "Conversation")
end

function PEFShowBlackScreen(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeFloat(EventNodeInfoTable.eventData[1])
	bos:writeUTF8(thisGroup:getID())
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_SHOW_BLACK_SCREEN_DURATION_CUSTOMIZED, bis, "BlackScreen")
end

function PEFHideBlackScreen(EventNodeInfoTable)
	local bos = ByteArrayOutputStream()
	bos:writeFloat(EventNodeInfoTable.eventData[1])
	bos:writeUTF8(thisGroup:getID())
	bos:writeInt(EVENT_STORY_MANAGER_ACTION_DID_FINISHED)
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_HIDE_BLACK_SCREEN_DURATION_CUSTOMIZED, bis, "BlackScreen")
end

function PEFPlayVocal(EventNodeInfoTable)
	PlayVoicePrompt(EventNodeInfoTable.eventData[1], EventNodeInfoTable.eventData[2])
end

function PEFStopVocal(EventNodeInfoTable)
	StopCurrentVoicePrompt()
end

function PEFShowLoading(EventNodeInfoTable)
	showAwaitingPrompt()
end

function PEFHideLoading(EventNodeInfoTable)
	hideAwaitingPrompt()
end

function PEFClearConversation(EventNodeInfoTable)
	sendEvent(EVENT_CLEAR_CONVERSATION, nil, "Conversation", true)
end

function PEFHideConversationMode2(EventNodeInfoTable)
	sendEvent(EVENT_HIDE_TOLLGATE_CONVERSATION, nil, "Conversation", true)
end

function PEFShowSkipStorylineButton()
	sendEvent(EVENT_SHOW_SKIP_STORYLINE_BUTTON_IN_CONVERSATION, nil, "Conversation", true)
end

function PEFHideSkipStorylineButton()
	sendEvent(EVENT_HIDE_SKIP_STORYLINE_BUTTON_IN_CONVERSATION, nil, "Conversation", true)
end

GuideEventTable = {}
GuideEventTable["10018"] = 782	--老夫重见天日，必要铲除东方老贼，夺回日月神教，以消老夫心头之恨；东方老贼给我滚出来！
GuideEventTable["10019"] = 784	--呵呵。。。
GuideEventTable["10020"] = 786	--我看你们是不见棺材不掉泪
GuideEventTable["10021"] = 788	--，吸心大法。。。
GuideEventTable["10029"] = 790	--哈哈哈哈，我已练就宝典神功，你这是自寻死路！看我葵花无影针！
GuideEventTable["10032"] = 792	--爹。。。。。。。东方老贼我跟你拼了!
GuideEventTable["10035"] = 794	--敢伤我盈盈， 看招！ 独孤九剑！
GuideEventTable["10037"] = 796	--【主角名称】，我已决定退出江湖，东方虽败，但魔教还在，江湖上还有很多事情等着你去行侠仗义。我会让我的师妹xxx跟随你。愿你早日成为一代大侠！
GuideEventTable["10038"] = 798	--少侠，我是令狐师妹，今后我会伴你闯荡江湖
--向导剧情统计
function SendGuideStepEvent( conversationId )
	if GuideEventTable[tostring(conversationId)]~=nil then
		XCLOG( "send conversationId : " .. conversationId )
		sendBuiltInStatEvent( GuideEventTable[tostring(conversationId)] )
	end
end
