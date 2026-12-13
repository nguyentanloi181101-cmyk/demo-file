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
 
SKILL_DESC_FONT_COLOR = "FFF7EBD8"

FONT_TYPE = "Default-18"
FONT_SIZE = 18

Initialized = false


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
    if (ThisGroupCanHideFlag == false) then
        return
    end
	thisGroup:setHide(true)
end
SendHeroTabel = {}
SendHeroData = {}
function onShow()
	sendEvent(EVENT_SHOW_DOCK, nil, "UIMainFrame")
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	local infostr = DataCenterGetCustomData("Activity_Send_Heros")
    SendHeroTabel = json4lua_decode(infostr)
    XCLOG("OK SHOW Activity_Send_Heros " .. tostring(infostr))
    local DataStr = DataCenterGetCustomData("Activity_Send_Heros_Data")
    SendHeroData = json4lua_decode(DataStr)
    XCLOG("OK SHOW Activity_Send_Heros_Data " .. tostring(DataStr))
    AddFriendToList()
end

function onHide()
end

function onLoad()
	MainWindow_LeftPart_BackButton:setText(GetMultiLang("ml_GeneralLang&&return_back"))
    MainWindow_NoHaveSendHero_NoHero:rtAppendText( GetMultiLang("ml_ActivitysWindow&&NoHaveSendHero"), "Default-24", 24, "ffffffff" )
    -- MainWindow_helpHero_NoHero:rtAppendText( GetMultiLang("ml_ActivitysWindow&&AddHerpFriend"), "Default-22", 22, "ffffffff" )
    MainWindow_NoHaveSendHero_SendHeroLabel:setText(GetMultiLang("ml_AllianceTipWindow&&addFriend"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_ActivitysWindow&&HelpList"))
    -- MainWindow_helpHero_SendHeroLabel:setText(GetMultiLang("ml_ActivitysWindow&&Help"))
	RightPartView = MainWindow_RightPart
    InitText()
end


function OnGoBackButtonPressed()
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end
function AddFriendToList()
	local listBgWidth = 557
    local listBgHeight = 150
    local gapX = 20
    local gapY = 12

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 1
    RightPartView:deleteAllSubView()

    local i = 1
    local j = 1
    HelpButton = {}
	for k,v in pairs(SendHeroTabel.friend) do
		AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, v)
		j = j + 1
        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
	end
    if i == 1 then
        MainWindow_NoHaveSendHero:setHide(false)
        -- MainWindow_helpHero:setHide(true)
    else
        MainWindow_NoHaveSendHero:setHide(true)
        -- MainWindow_helpHero:setHide(false)
    end
    RightPartView:setSize(RightPartView:getWidth(), RightPartView:getHeight())
    
end
--添加list中的一条
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)
    
    XCLOG("shujiaa:"..json4lua_encode(data))
    XCLOG("key:"..json4lua_encode(key))

    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


    local baseview = AddView( RightPartView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (targetView ~= nil) then
        baseview = targetView
    end
    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_list_bg.png", true)
    if (key == nil) then
        return
    end
    local playerInfo = data
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)
    local curHeroBaseData = nil
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. playerInfo.currLeader)
    if (json ~= nil) then
        curHeroBaseData = json4lua_decode( json )
    end
    XCLOG("OK SHOW VIIIIIIP " .. vipLevel)
    AddLabelView(baseview, "levelLabel", 20, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_EndBattleWindow&&levelTitle") .. playerInfo.level)
    thisGroup:RetainDynamicImage("png/arena/v" .. vipLevel .. ".png")
    AddImageView(baseview, "vipIcon", 105, 12,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
    AddLabelView(baseview, "nameLabel", 147, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false,tostring(playerInfo.name))

    local aliance = {}
    if data.alliance_id ~= 0 then
        aliance.name = data.alliance_name
        aliance.icon = "png/ui/alliance/allianceIcon/icon_" .. data.alliance_icon..".png"
    else
        aliance.name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
        aliance.icon = ""
    end
    AddImageView(baseview, "arenaIcon", 345, 11,  28,  28, false, false, false, aliance.icon, true)
    AddLabelView(baseview, "titleLabel", 373, 13, 170, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false,tostring(aliance.name))
    
    if (curHeroBaseData ~= nil) then
        local dataType = CARD_ELEMENT_DICT[curHeroBaseData.elementAttr]
        local qualityType = ""
        local maxStarLevel = curHeroBaseData.maxStarLevel
        if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
            qualityType = "green"
        elseif maxStarLevel == 4 then
            qualityType = "blue"
        elseif maxStarLevel == 5 then
            qualityType = "purple"
        end
        local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(curHeroBaseData.talent)

        local herobg = AddImageView(baseview, "bg", 1+heroIconOffX, 2+heroIconOffY, 100, 100, false, false, false, heroBgUrl, true)
        local imageUrl = ""
        if (curHeroBaseData.resID ~= nil and curHeroBaseData.resID ~= "") then
            imageUrl = "png/role/" .. RoleResIDFilter(curHeroBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
            local heroicon = AddImageView(baseview, "icon", 4+heroIconOffX, 4+heroIconOffY, heroItemWidth - 9, heroItemHeight -9, false, false, false, imageUrl, true)
        end
        local heroframe = AddImageView(baseview, "frame", 0+heroIconOffX, 0+heroIconOffY, heroItemWidth, heroItemHeight, false, false, false, heroFrameUrl, true)
        local elementIcon = AddImageView(baseview, "icon",3+heroIconOffX, 3+heroIconOffY,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)

        local herobottomview = AddView(baseview, "bottomview", 0+heroIconOffX, 0+heroIconOffY, heroItemWidth, heroItemHeight, false, false)
        AddStarIndicator(herobottomview, curHeroBaseData.starLevel, maxStarLevel,heroItemWidth, heroItemHeight, 0)
    end
    HelpButton[tostring(key)] = AddButtonView(baseview, key, 370, 60, 138, 56, "SendGeneralsDispatchMsgs", "Default-30", 30, "ffffffff", false, GetMultiLang("ml_ActivitysWindow&&RequestHelp"), "png/ui/generalButtons/learn_skill.png", "png/ui/generalButtons/learn_skill_on.png")
    if #SendHeroData.task[tostring(SendHeroTabel.id)].reciver >0 then
        for i,v in ipairs(SendHeroData.task[tostring(SendHeroTabel.id)].reciver) do
            if tonumber(key) == v then
                HelpButton[tostring(key)]:setEnable(false)
                HelpButton[tostring(key)]:setColor(BUTTONHIDECOLOR)
                HelpButton[tostring(key)]:setTextColor(BUTTONHIDECOLOR)
                HelpButton[tostring(key)]:setText(GetMultiLang("ml_ActivitysWindow&&WaitHelp"))
                break
            end
        end
    end
end
HelpFriendId = nil
--派遣武侠
function SendGeneralsDispatchMsgs(self)
	local uid = self:getTag()
	local taskId = SendHeroTabel.taskId
	local id = SendHeroTabel.id
    HelpFriendId = uid
	local createTime = SendHeroTabel.createTime
	local card = SendHeroTabel.friend[tostring(uid)].card
    local requestData = {}
    requestData[1] = "Msg.sendGeneralsDispatchMsgs"
    requestData[2] = {uid,id,taskId,createTime,card}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "SendGeneralsDispatchMsgsCallBack", 1)
end

function SendGeneralsDispatchMsgsCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    if ec == 0 then
        XCLOG("OK SHOW SendGeneralsDispatchMsgsCallBack " .. tostring(str))
        local CallData = json4lua_decode(str)
        if CallData.flag == 0 then
            XCLOG("OK SHOW kkkkkkk222222" .. tostring(HelpFriendId))
            HelpButton[tostring(HelpFriendId)]:setEnable(false)
            HelpButton[tostring(HelpFriendId)]:setColor(BUTTONHIDECOLOR)
            HelpButton[tostring(HelpFriendId)]:setTextColor(BUTTONHIDECOLOR)
            HelpButton[tostring(HelpFriendId)]:setText(GetMultiLang("ml_ActivitysWindow&&WaitHelp"))
        elseif CallData.flag == 1 then
        	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&RequestBeyond"), nil, nil, nil, nil, false)
        elseif CallData.flag == 2 then
        	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&NoFriend"), nil, nil, nil, nil, false)
        elseif CallData.flag == 3 then
        	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_ActivitysWindow&&RequestRepeat"), nil, nil, nil, nil, false)
        	
        end
    elseif ec == 43 then
        ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end


function Addfrend()
    -- local taskInfo = GetDataCenterInfoTool("travel_task_base",SendHeroTabel.taskId)
    -- local DataTable = {}
    -- local Index = tonumber(SendHeroTabel.id) 
    -- DataTable[1] = "Chat.chatZone"
    -- DataTable[2] = {GetMultiLang2("ml_ActivitysWindow&&HelpDes",1,GetTaskEndDes(taskInfo)), 0,Index}
    -- local paraTableJsonStr = json4lua_encode(DataTable)
    -- local str = 1
    -- XCLOG( "Json For Send : " .. paraTableJsonStr )
    -- sendBackEndRequest(thisGroup, paraTableJsonStr, "WorldChattingCallBack", 1)
    ShowWindowByName("FriendManagerWindow",true)
end

--世界 回调
function WorldChattingCallBack(event,is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        local jsonData = json4lua_decode(dataJson)
        if jsonData.flag == 0 then
            XCLOG("OK SHOW WorldChattingCallBack " .. tostring(dataJson))
            local callData = json4lua_decode(dataJson)
            local str = callData.chat_history.zone[1].content
            local bos = ByteArrayOutputStream()
            bos:writeUTF8(tostring(str))
            local bis = OutputStreamToInputStream(bos)
            sendEvent( EVENT_SET_TELL_DATA, bis, "ChatingRoomWindow")
            ShowFloatMessageGroup(GetMultiLang("ml_ActivitysWindow&&HelpEnd"),1.0)
        elseif jsonData.flag == 2 then
            XCLOG("OK SHOW WorldChattingCallBack " .. tostring(dataJson))
            local CurrTime = DataCenterGetServerTime()
            local Cd = (jsonData.time + 1800 ) -  CurrTime
            Cd = math.floor(Cd)
            ShowFloatMessageGroup(GetMultiLang2("ml_ActivitysWindow&&SendHelpCd",1,FormatStandardDuration(Cd)),1.0)
        end
    else
        ShowFloatMessageGroup(GetMultiLang("ml_ChatingRoomWindow&&SendErrorMessage"),1.0)
    end
end

function GetTaskEndDes(TaskInfo)
    local des = ""
    if TaskInfo.type == 1 then
        des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo1",1,GetTaskEndDesByTtpe1(TaskInfo))
    elseif TaskInfo.type == 2 then
        des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo2",1,GetTaskEndDesByTtpe2(TaskInfo))
    elseif TaskInfo.type == 3 then
        -- des = "派遣"..GetTaskEndDesByTtpe2(TaskInfo)..GetTaskEndDesByTtpe1(TaskInfo)
        des = GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo3",2,GetTaskEndDesByTtpe2(TaskInfo),GetTaskEndDesByTtpe1(TaskInfo))
    end
    return des
end
function GetTaskEndDesByTtpe1(TaskInfo)
    if TaskInfo.generals[1] == 1 then
        return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroTeam[TaskInfo.generals[2]])
    elseif TaskInfo.generals[1] == 2 then
        return GetDataCenterInfoTool("card_cid_2_id", TaskInfo.generals[2] .. "&&cardName")
    elseif TaskInfo.generals[1] == 3 then
        return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroType[TaskInfo.generals[2]])
    elseif TaskInfo.generals[1] == 4 then
        return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo4",1,HeroSkillType[TaskInfo.generals[2]])
    elseif TaskInfo.generals[1] == 5 then
        return GetMultiLang2("ml_ActivitysWindow&&SendHeroInfo5",2,GetCardBaseById(TaskInfo.generals[2], "starLevel"),GetCardBaseById(TaskInfo.generals[2], "name"))
    end
    return "" 
end

function GetTaskEndDesByTtpe2(TaskInfo)
    if TaskInfo.attribute[1] == 1 then
        return GetMultiLang2("ml_ActivitysWindow&&LevelLock2",1,TaskInfo.attribute[2])
    elseif TaskInfo.attribute[1] == 2 then
        return GetMultiLang2("ml_ActivitysWindow&&LevelLock3",1,TaskInfo.attribute[2])
    end
    return ""
end

HeroTeam = {}
HeroType = {}
HeroSkillType = {}
function InitText()

    HeroSkillType[1] = GetMultiLang("ml_ActivitysWindow&&ShouLunBiSha")
    HeroSkillType[2] = GetMultiLang("ml_ActivitysWindow&&CiLunBiSha")
    HeroSkillType[3] = GetMultiLang("ml_ActivitysWindow&&WuXianBiSha")

    HeroType[1] = GetMultiLang("ml_ActivitysWindow&&FangYuXing")
    HeroType[2] = GetMultiLang("ml_ActivitysWindow&&GongJiXing")
    HeroType[3] = GetMultiLang("ml_ActivitysWindow&&FuZhuXing")
    HeroType[4] = GetMultiLang("ml_ActivitysWindow&&ZhiLiaoXing")

    HeroTeam[1] = GetMultiLang("ml_ActivitysWindow&&fire")
    HeroTeam[2] = GetMultiLang("ml_ActivitysWindow&&water")
    HeroTeam[3] = GetMultiLang("ml_ActivitysWindow&&mine")
    HeroTeam[4] = GetMultiLang("ml_ActivitysWindow&&Light")
    HeroTeam[5] = GetMultiLang("ml_ActivitysWindow&&dark")

end
function GetCardBaseById(id, property)
    XCLOG("OK SHOW id" .. id )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end
function TimeToString(time)
    if time/3600 >= 1 then
        local hour = math.floor(time/3600)
        local min = math.floor(time/60)%60
        if hour<10 then
            hour = "0"..hour
        end
        if min < 10 then
            min = "0"..min
        end
        return hour..":"..min
    else
        local min = math.floor(time/60)%60
        local sec = time%60
        if min<10 then
            min = "0"..min
        end
        if sec < 10 then
            sec = "0"..sec
        end
        return min..":"..sec
    end
end
