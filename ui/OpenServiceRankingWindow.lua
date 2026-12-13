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
LeftPartView        = nil
RightPartView       = nil
LeftPartPositionX   = nil
RightPartPositionX  = nil
RankType            = 1         --1比武排行，2等级排行
RankData            = nil
PlayerUID           = nil
CurChannel          = ""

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
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    AnimationOnShow()
    ConfigWindowStatus()
    GetRankData()
end

function onHide()
    ClearWindow()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
    AnimateOnShowInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    CurChannel = getConfig("channel")
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SET_OPENSERVICE_RANKING_TYPE then
        if is:available() then
            RankType = is:readInt()
        end
    end
end

function InitViewTarget()
    LeftPartView    = MainWindow_LeftPart
	RightPartView   = MainWindow_RightPart
    RankingView     = MainWindow_RightPart_RankingView
    PKTitle         = MainWindow_RightPart_PKTitle
    LVTitle         = MainWindow_RightPart_LVTitle
    NoDataView      = MainWindow_RightPart_NoDataView
    NoDataHint      = MainWindow_RightPart_NoDataView_NoDataHint
    DataRefreshHint = MainWindow_RightPart_DataRefreshHint
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
    RankingView:deleteAllSubView()
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()

end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function ConfigWindowStatus()
    if RankType == 1 then
        PKTitle:setHide(false)
        LVTitle:setHide(true)
    else
        PKTitle:setHide(true)
        LVTitle:setHide(false)
    end
    NoDataHint:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&no_rank_data"))
    DataRefreshHint:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&refresh_data_hint"))
end

function GetRankData()
    RankData = {}
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.getKaifuRank"
    DataTable[2] = {RankType}
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetRankData", 1)
end

function OnGetRankData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("dataJson: " .. dataJson)
        RankData = json4lua_decode(dataJson)
        ConfigRankingList()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ConfigRankingList()
    if RankData.rank == nil or #RankData.rank == 0 then
        NoDataView:setHide(false)
    else
        NoDataView:setHide(true)
    end
    HeroItemWidth    = 105
	HeroItemHeight   = 105
    ItemWidth        = 572
    ItemHeight       = 110
    ItemPosY         = 0
    GapY             = 2
    PlayerUID        = GetPlayerUID()
    for i,currentData in ipairs(RankData.rank) do
        RenderRankingView(currentData)
        ItemPosY = ItemPosY + ItemHeight + GapY
    end
    RankingView:setSize(RankingView:getWidth(), RankingView:getHeight())
end

function RenderRankingView(currentData)
    local leaderID          = ""
    local playerName        = ""
    local bgURL             = ""
    if tonumber(currentData.rank) >= 4 then
        bgURL               = "png/ui/windows/TaskWindow/bg_normal.png"
    else
        bgURL               = "png/ui/windows/OpenServiceActivitysWindow/RankingWindow/rank_bg_" .. currentData.rank .. ".png"
    end
    if PlayerUID == currentData.uid then
        bgURL               = "png/ui/windows/TaskWindow/bg_get_reward.png"
    end
    local baseView          = AddView( RankingView, "", 0, ItemPosY, ItemWidth, ItemHeight, false, false )
    AddImageView( baseView, "itemBg", 0, 0, ItemWidth, ItemHeight, false, false, false, bgURL)
    AddLabelView( baseView, "rank", 30, 43, 80, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang2("ml_HeroAltarWindow&&ranking_num",1,currentData.rank) )
    if RankType == 1 then
        if currentData.isBot == false then
            leaderID        = currentData.currLeader
            playerName      = currentData.name
        else
            local botData   = {}
            local botJson   = DataCenterGetUserArchiveObjectString("arena_bot&&" .. currentData.uid)
            if botJson ~= nil then
                botData                 = json4lua_decode(botJson)
                if IsYNPlatformChannel() then
                    currentData.name    = botData.name_vn
                elseif CurChannel == CHANNEL_APP_THAI or CurChannel == CHANNEL_ANDROID_THAI then
                    currentData.name    = botData.name_thai
                elseif CurChannel == CHANNEL_ANDROID_KOREA or CurChannel == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or CurChannel == CHANNEL_IOS_KOREA then
                    currentData.name    = botData.name_korea
                elseif CurChannel == CHANNEL_ANDROID_ENUS or CurChannel == CHANNEL_IOS_ENUS or CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_ANDROID_EN_KH or CurChannel == CHANNEL_ANDROID_USA or CurChannel == CHANNEL_APPSTORE_EN or CurChannel == CHANNEL_WIN_PHONE_8_US or CurChannel == CHANNEL_WIN_PHONE_8_BRAZIL or CurChannel == CHANNEL_WIN_PHONE_8_EU or CurChannel ==  CHANNEL_WIN_PHONE_8_AU  then
                    currentData.name    = botData.name_en
                else
                    currentData.name    = botData.name
                end
                
                currentData.currLeader  = botData.formation[1]
                currentData.level       = botData.userLevel
                currentData.vipPoint    = botData.vipLevel
            else
                currentData.name        = ""
                currentData.level       = 60
                currentData.vipPoint    = 0
            end
            leaderID        = currentData.currLeader
            playerName      = currentData.name
        end
    else
        leaderID            = currentData.currLeader
        playerName          = currentData.name
    end
    
    local cardView          = AddView( baseView, "", 120, 2, HeroItemWidth, HeroItemHeight, false, false )
    local currentCardBase   = GetCardBaseInfoById( leaderID )
    local HeroImageUrl      = nil
    local ElementIconUrl    = nil
    local HeroBgUrl         = nil
    local HeroFrameUrl      = nil
    local StarCount         = 1
    local maxStarLevel      = 1
    local elementType       = ""

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        elementType         = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        HeroImageUrl        = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
        StarCount           = currentCardBase.starLevel
    end
    ElementIconUrl          = "png/ui/icons/element_" .. elementType .. ".png"
    maxStarLevel            = currentCardBase.maxStarLevel
    HeroBgUrl, HeroFrameUrl = GetCardFrameByQuality(currentCardBase.talent)

	local HeroBg            = AddImageView(cardView, "bg", 2, 2, 100, 100, false, false, false, HeroBgUrl,true)
    if HeroImageUrl ~= nil then
        local HeroImage     = AddImageView(cardView, "image", 4, 4, HeroItemWidth - 8, HeroItemHeight -8, false, false, false, HeroImageUrl,true)
    end
	local HeroFrame         = AddImageView(cardView, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, HeroFrameUrl,true)
	local HeroElementIcon   = AddImageView(cardView, "icon",2, 2,  22, 22, false, false, false, ElementIconUrl,true)
	local HeroBottomView    = AddView(cardView, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
    local posX              = 0
    local starUrl           = ""
    local starView          = nil
    if StarCount < 6 then
        if maxStarLevel > 5 then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= StarCount then
                starUrl         = "png/ui/icons/small_star_1.png"
            else
                starUrl         = "png/ui/icons/big_star_off.png"
            end
            AddImageView( HeroBottomView, i, posX, 0, 18, 19, false, false, false, starUrl,true)
            posX                = posX + 18
        end
    else
        StarCount = StarCount - 5 
        for i=1,5 do
            if i <= StarCount then
                AddImageView(HeroBottomView, "herostar", posX, -4, 22, 26, false, false, false,"png/ui/icons/big_star_on.png" )
                posX = posX + 18
            else
                AddImageView(HeroBottomView, "herostar", posX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
                posX = posX + 18
            end
        end
    end
    
    HeroBottomView:setSize(posX,19)
    HeroBottomView:setX( (HeroItemWidth - posX)/2 )
    cardView:setRenderScale(0.85)

    local vipIcon           = ""
    local vipUrl            = ""
    local vipLevel          = 1
    if RankType == 1 and currentData.isBot == true then
        vipLevel            = currentData.vipPoint
    else
        vipLevel            = DataCenterVipExp2Level(currentData.vipPoint)
    end
    vipUrl                  = "png/arena/v" .. vipLevel .. ".png"
    vipIcon                 = AddImageView(baseView, "vip", 230, 41, 35, 28, false, false, false,vipUrl,true)
    local nameLabel         = AddLabelView( baseView, "name", 280, 43, 80, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, currentData.name )
    local levelLabel        = AddLabelView( baseView, "level", 415, 43, 80, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang("ml_GeneralLang&&level") .. ": " .. currentData.level )
    if RankType == 1 then
        vipIcon:setPosition(230, 41)
        nameLabel:setPosition(280, 43)
        levelLabel:setPosition(415, 43)
    elseif RankType == 2 then
        vipIcon:setPosition(230, 24)
        nameLabel:setPosition(280, 24)
        levelLabel:setPosition(280, 63)
        local xpLabel       = AddLabelView( baseView, "xp", 400, 63, 80, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang("ml_GeneralLang&&xp") .. ": " .. currentData.xp )
    end
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















