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
CardImageTable              = {}
NeedClearHeroID             = nil
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************


FONT_TYPE                   = "Default-20"
FONT_SIZE                   = 20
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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    InitData()
    AddHeroToList()
end

function onHide()
   
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    HeroList = MainWindow_HeroList
    for i,currentType in ipairs(CARD_ELEMENT_DICT) do
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. currentType .. ".png")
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
	if msgid == EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID then
        XCLOG("EVENT_NOTICE_ALLHEROSWINDOW_CLEAR_ID")
        local heroID = is:readUTF8()
        ClearHero(heroID)
    end
end

function InitData()
    XCLOG("ok in InitData")
    local allHerosJson = nil
    allHerosJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    if allHerosJson ~= nil then
        AllHerosData = json4lua_decode(allHerosJson)
    end
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]
    local len = #curTeam
    local currentTeam2 = userFormation.partner[userFormation.currId+1]
    local len2 = #currentTeam2

    XCLOG("InitData  2" )
    AllHerosTable = {}
    local index = 1
    XCLOG("InitData  3" )
    local requireXP = nil
    local fiveElementCard = nil
    local cardId = nil
    local flag = false
    if AllHerosData ~= nil then
        XCLOG("InitData  4" )
        for key, value in pairs(AllHerosData) do
            XCLOG("key...key...key" .. key)
            flag = false
            cardId = value.cardId
            XCLOG("cardId...cardId...cardId" .. cardId)
            fiveElementJson = DataCenterGetUserArchiveObjectString("card_five_element&&" .. cardId)
            XCLOG("fiveElementJson..." .. tostring(fiveElementJson))
            if fiveElementJson ~= nil then
                XCLOG("fiveElementJson...")
                fiveElementData = json4lua_decode(fiveElementJson)
                requireXP = GetDataFromDataCenterByKey("card_level&&" .. fiveElementData.requireLevel .. "&&xp")
                XCLOG("requireXP..." .. requireXP)
                if value.xp >= requireXP then
                    for i=1,len do
                        if tonumber(value.id) == tonumber(curTeam[i]) then
                            flag = true
                        end
                    end
                    for i=1,len2 do
                        if tonumber(value.id) == tonumber(currentTeam2[i]) then
                            flag = true
                        end
                    end
                    if flag == false then
                        table.insert(AllHerosTable, fiveElementData)
                        AllHerosTable[index].archiveId = value.id
                        index = index + 1
                    end
                end
            end
        end
    end
    XCLOG("InitData is complete")
end

function AddHeroToList()
    HeroItemWidth    = 105
    HeroItemHeight   = 105
    GapX             = 10
    GapY             = 10
    RowHeight        = 105
    RowWidth         = 565
    
    NextItemX        = 0    
    HeroListRowY     = 0
    HeroItemOffsetX  = 37.5
    HeroItemOffsetY  = 0
    local index      = 1
    HeroList:deleteAllSubView()
    for i=1, #AllHerosTable do
        XCLOG("AllHerosTable...." .. i)
        AddOneHero(HeroList, tostring(AllHerosTable[i].archiveId), AllHerosTable[i])
        if index%5 == 0 then
            index = 1
            HeroItemOffsetX = 37.5
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        else
            index = index + 1
            HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        end
    end
    HeroList:setSize(HeroList:getWidth(), HeroList:getHeight())
    XCLOG("AddHeroToList IS COMPLETE")
end


function AddOneHero(partnerView, key, data)
    local currentCardJson       = nil
    local currentCard           = nil
    local currentCardBase       = nil

    --创建view
    local cardMaxLevel      = nil
    local baseview          = AddView( partnerView, data.archiveId, HeroItemOffsetX, HeroItemOffsetY, HeroItemWidth, HeroItemHeight, false, false )
    --AllHerosViewTable[key] = baseview
    

    currentCardJson         = DataCenterGetCardUIAttrib(key)
    currentCard             = json4lua_decode(currentCardJson)
    currentCardBase         = GetCardBaseInfoByCardId( tostring(data.id) )
    cardMaxLevel            = GetCardStarLevelBaseByLevel( tostring(currentCardBase.starLevel))
    -- cardMaxLevel = 6
    local HeroImageUrl      = nil
    local ElementIconUrl    = nil
    local HeroBgUrl         = nil
    local HeroFrameUrl      = nil
    local StarCount         = 1
    local elementType       = "fire"

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType         = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        HeroImageUrl        = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
        StarCount           = currentCardBase.starLevel
        CardImageTable[tostring(data.id)] = HeroImageUrl
    end
    ElementIconUrl          = "png/ui/icons/element_" .. elementType .. ".png"
    local maxStarLevel      = currentCardBase.maxStarLevel
    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(currentCardBase.talent)
    XCLOG("AddOneHero HeroBgUrl ..... " .. HeroBgUrl)
    XCLOG("AddOneHero HeroFrameUrl ..... " .. HeroFrameUrl)
    local HeroBg            = AddImageView(baseview, "bg", 2, 2, 100, 100, false, false, false, HeroBgUrl,true)
    if HeroImageUrl ~= nil then
        local HeroImage     = AddImageView(baseview, "image", 4, 4, HeroItemWidth - 8, HeroItemHeight -8, false, false, false, HeroImageUrl,true)
    end
    local HeroFrame         = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, HeroFrameUrl,true)
    local HeroElementIcon   = AddImageView(baseview, "icon",2, 2,  22, 22, false, false, false, ElementIconUrl,true)
    local HeroBottomView    = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
    
    local levelDes          = AddLabelView( baseview, "levelDes", 0, 67, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, true, "" )
    local levelInfo         = nil
    local levelFontColor    = FONT_COLOR_WHITE
    XCLOG("WHAT FUCK 1")
    if currentCard.LEVEL >= cardMaxLevel then
        levelInfo           = "Lv.MAX"
        levelFontColor      = FONT_COLOR_GREEN
        --levelInfo = "等级" .. cardMaxLevel
    -- else
    --     if currentCard.LEVEL >= CardLimitLevel then
    --         levelFontColor  = FONT_COLOR_RED
    --     end
    --     levelInfo           = GetMultiLang("ml_GeneralLang&&level") .. currentCard.LEVEL
    end
    local levelLabel        = AddLabelView( baseview, "herolevel", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, levelInfo )
    local nameLabel         = nil --AddLabelView( baseview, "heroName", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    if IsYNPlatformChannel() then
        nameLabel           = AddRichTextView( baseview, "heroName", 0, 100, HeroItemWidth - 10, 75, false,FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    else
        nameLabel           = AddLabelView( baseview, "heroName", 0, 90, HeroItemWidth, 20, AlignCenter, FONT_TYPE, FONT_SIZE, levelFontColor, true, currentCardBase.name )
    end
            
    local posX          = 0
    local starUrl       = ""
    local starView      = nil
    maxStarLevel = maxStarLevel
    StarCount = StarCount 
    if StarCount < 6 then
        if maxStarLevel > 5 then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= 5 then
                if i <= StarCount then
                    starUrl     = "png/ui/icons/small_star_1.png"
                else
                    starUrl     = "png/ui/icons/big_star_off.png"
                end
                AddImageView(HeroBottomView, i, posX, 0, 18, 18, false, false, false, starUrl, true)
                posX            = posX + 18
            end
        end
    else
        StarCount = StarCount - 5
        for i=1,5 do
            if i <=  StarCount then
                AddImageView(HeroBottomView, i, posX, -4, 22, 22, false, false, false,"png/ui/icons/big_star_on.png" )
                posX = posX + 18
            else
                AddImageView(HeroBottomView, "herostar", posX, 0, 18, 18, false, false, false,"png/ui/icons/small_star_1.png" )
                posX = posX + 18
            end
        end
    end
    if currentCardBase.starLevel > 5 then
        posX = 18 * 5
    end
    HeroBottomView:setSize(posX,19)
    HeroBottomView:setX((HeroItemWidth - posX)/2)

    local ClickButton      = AddButtonView( baseview, data.archiveId, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    ClickButton:setOnHoldScript("onHeroItemHold")
    ClickButton:setButtonOnHoldTime(BUTTON_HOLD_DURATION)
    ClickButton:setDefaultClick(false)
    
    XCLOG("AddOneHero....end")
end

function ClearHero(id)
    for i=1, #AllHerosTable do
         if AllHerosTable[i].archiveId == id then
            table.remove(AllHerosTable, i)
        end
    end
    AddHeroToList()
end

function GetCardStarLevelBaseByLevel( level )
    local cardStarLevelBaseJson = DataCenterGetUserArchiveObjectString("card_star_level&&" .. level .. "&&maxLevel")
    local cardStarLevelBase = json4lua_decode(cardStarLevelBaseJson)
    return tonumber(cardStarLevelBase)
end

function GetCardBaseInfoByCardId( cardId, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local currentCardBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId .. str)
    local cardBaseInfo = json4lua_decode(currentCardBaseJson)
    return cardBaseInfo
end

function OnHeroItemClicked(self)
    local id = self:getTag()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8(id)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_FIVE_ELEMENT_HERO_ID, bis, "FiveElementWindow" )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnGoBackButtonPressed()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

