-- UIGroupTemplate.lua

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

InfoList            = nil
RelationData        = {}
EquipFateData       = {}
ItemPosY            = 5
ItemGap             = 15
ItemHeight          = 140
HeroId              = ""
CardData            = {}
TeamCids            = {}
CurChannel          = nil

FONT_TYPE           = "Default-20"
FONT_SIZE           = 20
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
    ConfigHeroCardId()
    ConfigFateInfoList()
end

function onHide()

end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end

function InitViewTarget()
    InfoList = MainWindow_InfoList
end

function ClearWindow()
    InfoList:deleteAllSubView()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
    if IsYNPlatformChannel() then
        ItemGap = 40
    end
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function ConfigHeroCardId( )
    local cardIdJson    = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. HeroId .. "&&cardId")
    if cardIdJson ~= nil then
        CardId          = json4lua_decode(cardIdJson)
        CardData        = GetCardBaseInfoById(CardId)
    end
end

function ConfigTeamData()
    TeamInfo            = {}
    local teamStr       = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    if teamStr ~= nil then
        TeamInfo        = json4lua_decode(teamStr)
    end
end

function ConfigFateInfoList()
    ItemPosY            = 5
    for i, currentFate in ipairs(RelationData) do
        RenderFateItem(currentFate)
    end

    for i, currentEquip in ipairs(EquipFateData) do
        RenderEquipItem(currentEquip)
    end
    InfoList:setSize(InfoList:getWidth(), InfoList:getHeight())
    InfoList:scrollToTop()
end

function RenderFateItem( currentFate )
    local fateBg        = ""
    local baseView      = AddView( InfoList, "baseView", 2, ItemPosY, 630, ItemHeight, false, false )
    if currentFate.avaliable then
        fateBg          = "png/ui/windows/HeroFullInfoWindow/band_green.png"
    else
        fateBg          = "png/ui/windows/HeroFullInfoWindow/band_grey.png"
    end
    AddImageView( baseView, "itemBg", 0, 0, 630, 34, false, false, false, fateBg )
    AddImageView( baseView, "word_yuan", 5, 1, 33, 32, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
    AddLabelView( baseView, "fateName", 50, 6,135, 22, AlignLeft,"Default-22", 22, FONT_COLOR_WHITE, false, currentFate.relation.teamName )

    local effectDes     = GetMultiLang("ml_HeroFullInfoWindow&&fate_effect_content_prefix")
    for j, currentEffect in ipairs(currentFate.relation.effectAttr) do
        effectDes       = effectDes .. " " .. GetAttribAllInfo(currentEffect[1],currentEffect[2])
    end
    AddLabelView( baseView, "effectDes", 200, 6,250, 22, AlignLeft,"Default-22", 22, FONT_COLOR_WHITE, false, effectDes )

    local fateView          = AddView( baseView, "fateView", 40, 40, 560, 120, false, false )
    local itemWidth         = 83
    local itemHeight        = 83
    local headerWidth       = 72
    local headerHeight      = 72
    local posX              = 0
    local posXGap           = 20
    local HeroImageUrl      = ""
    local HeroBgUrl         = ""
    local HeroFrameUrl      = ""

    -- 当前英雄
    local fateBaseView      = AddView( fateView, "fateBaseView", posX, 0, itemWidth, itemHeight + 10, false, false )
    HeroImageUrl            = "png/role/" .. RoleResIDFilter(CardData.resID) .. "/portrait/" .. "3.png"
    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(CardData.talent)
    AddImageView(fateBaseView, "bg", 1, 1, itemWidth-3, itemHeight-3, false, false, false, HeroBgUrl,true)
    if HeroImageUrl ~= nil then
    AddImageView(fateBaseView, "image", 5, 5, headerWidth, headerHeight, false, false, false, HeroImageUrl,true)
    end
    AddImageView(fateBaseView, "frame", 0, 0, itemWidth, itemHeight, false, false, false, HeroFrameUrl,true)
    if IsYNPlatformChannel() then
        AddRichTextView( fateBaseView, "cardName", 0, itemHeight + 3,itemWidth, 48, true,"Default-18", 18, FONT_COLOR_GREEN, false, CardData.name )
    else
        AddLabelView(fateBaseView, "cardName", 0, itemHeight + 3,itemWidth, 18, AlignCenter,"Default-18", 18, FONT_COLOR_GREEN, false, CardData.name)
    end

    local tipButton         = AddButtonView( fateBaseView, CardData.id, 0, 0, 83, 100, "OnHeroClicked", "", 10, ffffff, false,nil,nil,nil,1)
    tipButton:setDefaultClick(false)
    posX                    = posX + itemWidth + posXGap

    local currentCardIdJson = ""
    local currentCardIdTable = {}
    local currentCardId     = ""
    local curentResId       = ""
    local curentTalent      = ""
    local curentName        = ""
    local fontColor         = FONT_COLOR_WHITE
    for i, currentCid in ipairs(currentFate.relation.co_cid) do
        currentCardIdJson   = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. currentCid .. "&&cardId")
        if currentCardIdJson ~= nil then
            currentCardIdTable      = json4lua_decode(currentCardIdJson)
            currentCardId           = currentCardIdTable[#currentCardIdTable - 1]
            curentResId             = GetCardBaseInfoById(currentCardId, "resID")
            curentTalent            = GetCardBaseInfoById(currentCardId, "talent")
            curentName              = GetCardBaseInfoById(currentCardId, "name")
            local fateBaseView      = AddView( fateView, "fateBaseView", posX, 0, itemWidth, itemHeight + 10, false, false )
            HeroImageUrl            = "png/role/" .. RoleResIDFilter(curentResId) .. "/portrait/" .. "3.png"
            HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(curentTalent)
            AddImageView(fateBaseView, "bg", 1, 1, itemWidth-3, itemHeight-3, false, false, false, HeroBgUrl,true)
            if HeroImageUrl ~= nil then
            AddImageView(fateBaseView, "image", 5, 5, headerWidth, headerHeight, false, false, false, HeroImageUrl,true)
            end
            AddImageView(fateBaseView, "frame", 0, 0, itemWidth, itemHeight, false, false, false, HeroFrameUrl,true)
            if IsInTeam(currentCid) == true then
                fontColor = FONT_COLOR_GREEN
            else
                fontColor = FONT_COLOR_WHITE
            end
            if IsYNPlatformChannel() then
                AddRichTextView( fateBaseView, "cardName", 0, itemHeight + 3,itemWidth, 48, true,"Default-18", 18, fontColor, false, curentName )
            else
                AddLabelView(fateBaseView, "cardName", 0, itemHeight + 3,itemWidth, 18, AlignCenter,"Default-18", 18, fontColor, false, curentName)
            end

            local tipButton2         = AddButtonView( fateBaseView, currentCardId, 0, 0, 83, 100, "OnHeroClicked", "", 10, ffffff, false,nil,nil,nil,1)
            tipButton2:setDefaultClick(false)
            posX                    = posX + itemWidth + posXGap
        end
    end

    ItemPosY                = ItemPosY + ItemHeight + ItemGap
end

function RenderEquipItem( currentEquip )
    local fateBg        = ""
    local fontColor     = ""
    local baseView      = AddView( InfoList, "baseView", 2, ItemPosY, 630, ItemHeight, false, false )
    if currentEquip.avaliable then
        fateBg          = "png/ui/windows/HeroFullInfoWindow/band_green.png"
        fontColor       = FONT_COLOR_GREEN
    else
        fateBg          = "png/ui/windows/HeroFullInfoWindow/band_grey.png"
        fontColor       = FONT_COLOR_WHITE
    end
    AddImageView( baseView, "itemBg", 0, 0, 630, 34, false, false, false, fateBg )
    AddImageView( baseView, "word_yuan", 5, 1, 33, 32, false, false, false, "png/ui/windows/HeroFullInfoWindow/word_yuan.png" )
    AddLabelView( baseView, "fateName", 50, 6,135, 22, AlignLeft,"Default-22", 22, FONT_COLOR_WHITE, false, currentEquip.name )
    local effectDes     = ""
    effectDes           = GetMultiLang("ml_HeroFullInfoWindow&&equip_fate_effect_content_prefix") .. " " .. GetAttribAllInfo(currentEquip.relation[2],currentEquip.relation[3])
    AddLabelView( baseView, "effectDes", 200, 6,250, 22, AlignLeft,"Default-22", 22, FONT_COLOR_WHITE, false, effectDes )

    local itemWidth     = 83
    local itemHeight    = 83
    local headerWidth   = 72
    local headerHeight  = 72


    local equipName     = GetItemBaseInfoById( currentEquip.relation[1],"name" )
    local equipItemSrc  = GetItemImageByID( currentEquip.relation[1] )

    local fateView      = AddView( baseView, "fateView", 40, 40, itemWidth, itemHeight, false )
    
    AddImageView( fateView, "background", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HeroFullInfoWindow/header_background.png" )
    AddImageView( fateView, "header", (itemWidth-headerWidth)/2, (itemHeight-headerHeight)/2 , headerWidth, headerHeight, false, false, false, equipItemSrc )
    if IsYNPlatformChannel() then
        AddRichTextView( fateView, "heroName", 0, itemHeight + 3,itemWidth, 48, true,"Default-18", 18, fontColor, false, equipName )
    else
        AddLabelView( fateView, "heroName", 0, itemHeight + 3, itemWidth, 18, AlignCenter, "Default-18", 18, fontColor, false, equipName )
    end
    local tipButton     = AddButtonView( fateView, currentEquip.relation[1], 0, 0, 83, 100, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
    tipButton:setDefaultClick(false)

    ItemPosY            = ItemPosY + ItemHeight + ItemGap
end

function IsInTeam( cid )
    for i, currentCid in ipairs(TeamCids) do
        if currentCid == cid then
            return true
        end
    end
    return false
end

function OnHeroClicked( self )
    local id                    = self:getTag()
    local name                  = GetCardBaseInfoById(id, "name")
    local resId                 = GetCardBaseInfoById(id, "resID")
    local cid                   = GetCardBaseInfoById(id, "cid")
    local iconURL               = "png/role/" .. RoleResIDFilter(resId) .. "/portrait/" .. "3.png"

    local getWayJson            = DataCenterGetUserArchiveObjectString("card_cid_2_id&&" .. cid .. "&&getWay")
    local getWay                = ""
    if getWayJson ~= nil then
        getWay                  = json4lua_decode(getWayJson)
    end
    ShowToolTip(MainWindow, self, iconURL, name, getWay, 280,0, 25)
end

function OnItemClicked( self )
    local id                    = self:getTag()
    local itemBaseJson          = DataCenterGetUserArchiveObjectString("item_base&&" .. id)
    local currentItemInfo       = json4lua_decode(itemBaseJson)
    local name                  = GetItemBaseInfoById(id, "name")
    local des                   = GetItemBaseInfoById(id, "desc2")
    local iconURL               = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, name, des,nil,nil,nil,id)
end

function CloseClickedFunction(self)
    ClearWindow()
    thisGroup:setHide(true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_SHOW_FATE_INFO then
        if is:available() then
            local heroIdJson        = is:readUTF8()
            local fateInfoJson      = is:readUTF8()
            local equipInfoJson     = is:readUTF8()
            local teamCidsJson      = is:readUTF8()
            XCLOG("heroId" .. heroIdJson)
            XCLOG("fateInfoJson" .. fateInfoJson)
            XCLOG("equipInfoJson" .. equipInfoJson)
            HeroId                  = json4lua_decode(heroIdJson)
            RelationData            = json4lua_decode(fateInfoJson)
            EquipFateData           = json4lua_decode(equipInfoJson)
            TeamCids                = json4lua_decode(teamCidsJson)
            thisGroup:setHide(false)
        end
    end
end
































