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

TeamMemberInfo = {}
UserItem = {}
UserGem = {}
GuideStep = 0
SwallowCount = 0
SwallowFlag = 5
WanderOpenWindow = nil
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

function onShow()
end

function onHide()
end

function onLoad()
    thisGroup:addListener("NetWork")
    thisGroup:addListener("DataCenter")
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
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
   	if msgid == EVENT_SEND_CARD_PIECE_ITEM then
        if is:available() then
            local piecesJson = is:readUTF8()
            RemindToUpgradeHero(piecesJson)
        end
    elseif msgid == EVENT_SEND_NEW_CARD_NUM then
        if is:available() then
            local count = is:readInt()
            RemindToSwallowHero(count)
        end
    elseif msgid == EVENT_GAME_LOG_OUT or msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        GuideStep = 0
        SwallowCount = 0
    elseif msgid == EVENT_UP_FIGHT_ON_LOSE_BATTLE then
        XCLOG(" in EVENT_UP_FIGHT_ON_LOSE_BATTLE ")
        if is:available() then
            XCLOG(" in EVENT_UP_FIGHT_ON_LOSE_BATTLE 1")
            local type = is:readInt()
            XCLOG(" in EVENT_UP_FIGHT_ON_LOSE_BATTLE 2")
            WanderOpenWindow = is:readUTF8()
            XCLOG(" in EVENT_UP_FIGHT_ON_LOSE_BATTLE 3")
            RemindHeroCanUpgrade()
            XCLOG(" in EVENT_UP_FIGHT_ON_LOSE_BATTLE 4")
        end
    elseif msgid == EVENT_GAMEFUNCIONT_CALL_HERO then
        XCLOG(" in EVENT_GAMEFUNCIONT_CALL_HERO")
        RemindHeroCanCallHero()
    end
end

function GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    end
end

function GetTeamMemberInfo()
    TeamMemberInfo = {}
    local teamJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    if teamJson ~= nil then
        local teamData = json4lua_decode(teamJson)
        TeamMemberInfo = teamData.data[1]
    end
end

function ConfigUserItemInfo()
    UserItem = {}
    UserGem = {}
    --当前拥有的item
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
    
    local UserGemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if UserGemJson ~= nil then
        UserGem = json4lua_decode(UserGemJson)
    end
end

-- *************************************************
-- 获取item数量
-- *************************************************

function GetItemCountByBaseID( baseId )
    local count = 0
    for key in pairs(UserItem) do
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function GetPieceCountByBaseID( baseId )
    local count = 0
    for key in pairs(UserGem) do
        if tonumber(key) == tonumber(baseId) then
            count = count + UserGem[key].count
        end
    end
    return count
end

-- *************************************************
-- 提示升星进阶
-- *************************************************

function RemindToUpgradeHero(piecesJson)
    GetGuideStep()
    if GuideStep < GUIDE_FINAL_STEP then
        return
    end
    ConfigUserItemInfo()
    GetTeamMemberInfo()

    local newPieces = {}
    local currentHeroData = nil

    XCLOG("piecesJson: " .. piecesJson)
    if piecesJson ~= nil then
        newPieces = json4lua_decode(piecesJson)
    end

    for i,heroId in ipairs(TeamMemberInfo) do
        if heroId ~= 0 then
            local currentHeroDataJson   = DataCenterGetCardUIAttrib(heroId)
            currentHeroData             = json4lua_decode(currentHeroDataJson)
            XCLOG("cardId: " .. currentHeroData.BASE_ID)
            local advMaterial           = GetCardBaseInfoById(currentHeroData.BASE_ID,"advMaterial")
            local advId                 = GetCardBaseInfoById(currentHeroData.BASE_ID,"advId")
            local isRightPiece          = false
            local needShowRemind        = true
            --是否是所需的碎片，并且等级是否符合要求
            for i,pieceId in ipairs(newPieces) do
                XCLOG("pieceId: " .. pieceId)
                for key in pairs(advMaterial) do
                    if key == tostring(pieceId) then
                        local upgradeLevelLimit = 0
                        local starLevel = GetCardBaseInfoById(currentHeroData.BASE_ID,"starLevel")
                        local upgradeLevelLimitJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. starLevel .. "&&upgradeLevelLimt")
                        upgradeLevelLimit = json4lua_decode(upgradeLevelLimitJson)
                        if currentHeroData.LEVEL >= upgradeLevelLimit then
                            isRightPiece = true
                        end
                    end
                end
            end
            --判断材料数量够不够
            if isRightPiece == true and advId ~= 0 then
                for key in pairs(advMaterial) do
                    local itemType = GetItemBaseInfoById(key,"type")
                    local ownCount = 0
                    if itemType == 8 then
                        ownCount = GetPieceCountByBaseID(key)
                    else
                        ownCount = GetItemCountByBaseID(key)
                    end
                    if ownCount < advMaterial[key].value then
                        needShowRemind = false
                        break
                    end
                end
                if needShowRemind == true then
                    local obj = {}
                    obj.heroId = heroId
                    local window = UI:FindGroup("UpgradeHeroWindow")
                    if window == nil or window:isHide() == true then
                        ShowImproveFightView(IMPROVE_FIGHT_TIP_UPGRADE_HERO, obj)
                    end
                    return
                end
            end
        end
    end
end

-- *************************************************
-- 提示武侠吞噬
-- *************************************************

function RemindToSwallowHero(count)
    GetGuideStep()
    if GuideStep < GUIDE_FINAL_STEP then
        return
    end
    GetTeamMemberInfo()
    XCLOG("RemindToSwallowHero: " .. count)
    SwallowCount = SwallowCount + count
    if SwallowCount >= SwallowFlag then
        local playerLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
        local playerLevel = json4lua_decode( playerLeveljson )
        if playerLevel > 10 then
            return
        end

        local canRemindSwallow = false
        for i,heroId in ipairs(TeamMemberInfo) do
            if heroId ~= 0 then
                local currentHeroDataJson = DataCenterGetCardUIAttrib(heroId)
                currentHeroData = json4lua_decode(currentHeroDataJson)
            
                local CardLimitLevel = 80
                local cardLimitLevelJson = DataCenterGetUserArchiveObjectString("user_level&&" .. playerLevel .. "&&cardLevelLimit")
                if cardLimitLevelJson ~= nil then
                    CardLimitLevel = json4lua_decode(cardLimitLevelJson)
                end
                if currentHeroData.LEVEL < CardLimitLevel then
                    canRemindSwallow = true
                    break
                end
            end
        end
        if canRemindSwallow == true then
            SwallowCount = 0
            ShowImproveFightView(IMPROVE_FIGHT_TIP_SWALLOW_HERO)
        end
    end
end

-- *************************************************
-- 我要变强提示升星进阶
-- *************************************************

function RemindHeroCanUpgrade()
    XCLOG(" in RemindHeroCanUpgrade 1 ")
    ConfigUserItemInfo()
    XCLOG(" in RemindHeroCanUpgrade 2 ")
    GetTeamMemberInfo()
    XCLOG("OK IN RemindHeroCanUpgrade()")
    local currentHeroData = nil
    for i,heroId in ipairs(TeamMemberInfo) do
        if heroId ~= 0 then
            local reachLevel            = false
            local needShowRemind        = true
            local currentHeroDataJson   = DataCenterGetCardUIAttrib(heroId)
            currentHeroData             = json4lua_decode(currentHeroDataJson)
            local advMaterial           = GetCardBaseInfoById(currentHeroData.BASE_ID,"advMaterial")
            local advId                 = GetCardBaseInfoById(currentHeroData.BASE_ID,"advId")
            local upgradeLevelLimit     = 0
            local starLevel             = GetCardBaseInfoById(currentHeroData.BASE_ID,"starLevel")
            local upgradeLevelLimitJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. starLevel .. "&&upgradeLevelLimt")
            upgradeLevelLimit           = json4lua_decode(upgradeLevelLimitJson)
            if currentHeroData.LEVEL >= upgradeLevelLimit then
                reachLevel = true
            end
            --判断材料数量够不够
            if reachLevel == true and advId ~= 0 then
                for key in pairs(advMaterial) do
                    local itemType = GetItemBaseInfoById(key,"type")
                    local ownCount = 0
                    if itemType == 8 then
                        ownCount = GetPieceCountByBaseID(key)
                    else
                        ownCount = GetItemCountByBaseID(key)
                    end
                    if ownCount < advMaterial[key].value then
                        needShowRemind = false
                        break
                    end
                end
                if needShowRemind == true then
                    local obj = {}
                    obj.heroId = heroId
                    local bos = ByteArrayOutputStream()
                    bos:writeBool( true )
                    bos:writeInt( UP_FIGHT_UPGRADE_HERO )
                    bos:writeUTF8( json4lua_encode(obj) )
                    local bis = OutputStreamToInputStream( bos )
                    sendEvent( EVENT_SEND_HELP_MSG, bis, WanderOpenWindow)
                    return
                end
            end
        end
    end
    local bos = ByteArrayOutputStream()
    local obj = {}
    bos:writeBool( false )
    bos:writeInt( UP_FIGHT_UPGRADE_HERO )
    bos:writeUTF8( json4lua_encode(obj) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, WanderOpenWindow)
end

-- *************************************************
-- 吞噬
-- *************************************************

function RemindHeroCanCallHero()
    GetGuideStep()
    if GuideStep < GUIDE_FINAL_STEP then
        return
    end

    if (CallHeroGroupIsHide() == false) then
        XCLOG("CallHeroGroupIsHide() == false")
        return
    end

    local levelLimit      = 10
    local countLimit      = 2
    local playerLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
    local playerLevel = json4lua_decode( playerLeveljson )
    if playerLevel > 10 then
        return
    end
    ConfigUserItemInfo()
    local CommonItemCount = GetItemCountByBaseID("2019")
    local HighItemCount   = GetItemCountByBaseID("2020")

    XCLOG(" CommonItemCount + HighItemCount : " .. tostring(CommonItemCount + HighItemCount))
    XCLOG(" countLimit : " .. tostring(countLimit))

    if CommonItemCount + HighItemCount >= countLimit then
        ShowImproveFightView(IMPROVE_FIGHT_TIP_CALL_HERO)
    end
end

function CallHeroGroupIsHide(  )

    local group = UI:FindGroup("CallHeroWindow")
    if group ~= nil then
        return group:isHide()
    end

    return true
end














