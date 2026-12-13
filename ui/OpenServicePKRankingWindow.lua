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

HasRendered         = false
DynamicImages       = {}

FONT_TYPE = "Default-22"
FONT_SIZE = 22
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
    ConfigActivityTime()
    ConfigRewardsView()
    InitImgResource()
    RegisTimer()
end

function onHide()
    ClearWindow()
    DisaTimer()
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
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
    if msgid == EVENT_SHOW_OPENSERVICE_ACTIVITY then
        if is:available() then
            local tag = is:readInt()
            if tag == OpenServiceActivity_PK_Ranking then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end
    end
end

function InitViewTarget()
    TimeLabel = MainWindow_TimeLabel
    ListView = MainWindow_ListView
    GoToPKBtn = MainWindow_GoToPKBtn
    RankingBtn = MainWindow_RankingBtn
    GoToPKBtn:setText(GetMultiLang( "ml_OpenServiceActivitysWindow&&go_to_pk"))
    RankingBtn:setText(GetMultiLang( "ml_HeroAltarWindow&&rank_btn"))
end

function InitImgResource()
    for i,currentUrl in ipairs(DynamicImages) do
        thisGroup:RetainDynamicImage(currentUrl)
    end
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end
endTimeStamp = nil
function ConfigActivityTime()
    local currentDayTimeStamp   = GetActivityStartTimeById(OpenServiceActivity_PK_Ranking)
    XCLOG("OK SHOW ConfigActivityTime() XXXX " .. currentDayTimeStamp)
    -- local endTimeStamp = currentDayTimeStamp + ActivitysData[OpenServiceActivity_PK_Ranking].duration
    endTimeStamp = currentDayTimeStamp + ActivitysData[OpenServiceActivity_PK_Ranking].duration
    local CurrTime = DataCenterGetServerTime()
    local SurplusTime = endTimeStamp - CurrTime
    if SurplusTime < 0 then
        SurplusTime = 0
    end
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&pk_ranking_des"),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
    -- local startYear,startMon,startDay,startHour = DataCenterGetBrokenDownCustomizedTime(currentDayTimeStamp)
    -- local endYear,endMon,endDay,endHour = DataCenterGetBrokenDownCustomizedTime(endTimeStamp)
    -- TimeLabel:rtClear()
    -- TimeLabel:rtAppendText( GetMultiLang2("ml_OpenServiceActivitysWindow&&pk_ranking_des",7,startYear,startMon,startDay,endYear,endMon,endDay,endHour), FONT_TYPE, FONT_SIZE, FONT_COLOR_WHITE, "" )
end

function ConfigRewardsView()
    if HasRendered == true then
        return
    end
    local rewardsDtataTable     = {}
    HasRendered                 = true
    DynamicImages               = {}
    ListPosY                    = 5
    local rewardsJson = DataCenterGetUserArchiveObjectString("activity_kaifu_arena")
    local rewardsData = {}
    if rewardsJson ~= nil then
        rewardsData = json4lua_decode(rewardsJson)
    end
    for key in pairs(rewardsData) do
        table.insert(rewardsDtataTable,rewardsData[key])
    end
    table.sort(rewardsDtataTable,sortItemsByRank)
    for i,currentData in ipairs(rewardsDtataTable) do
        RenderItems(currentData)
    end
    ListView:setSize(ListView:getWidth(), ListView:getHeight())
end

function RenderItems(currentReward)
    if currentReward.rank >= 5 and currentReward.rank <= 10 then
        return
    elseif currentReward.rank >= 12 then
        return
    end
    local bgUrl     = ""
    local baseView  = AddView( ListView, "", 7, ListPosY, 450, 126, false, false )
    if currentReward.rank >= 4 then
        bgUrl       = "png/ui/windows/OpenServiceActivitysWindow/PKRanking/rank_bg_4.png"
    else
        bgUrl       = "png/ui/windows/OpenServiceActivitysWindow/PKRanking/rank_bg_" .. currentReward.rank .. ".png"
    end
    AddImageView( baseView, "itemBg", 0, 0, 450, 126, false, false, false, bgUrl)

    local itemsArr = {}
    for key in pairs(currentReward.rewards) do
        table.insert(itemsArr,currentReward.rewards[key])
    end
    table.sort(itemsArr,sortItemsByID)
    
    local itemPositionX = 0
    local itemIconUrl = nil
    local itemsView = AddView( baseView, "itemsView", 20, 35, 400, 83, false, false )
    for i, currentItemObj in pairs(itemsArr) do
        itemIconUrl = GetItemImageByID(currentItemObj.id)
        AddImageView( itemsView, "exchangeItemBg", itemPositionX, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( itemsView, "exchangeItemIcon", itemPositionX+5, 5, 72, 72, false, false, false, itemIconUrl,true)
        table.insert(DynamicImages,itemIconUrl)

        local countLabel = AddLabelView( itemsView, "count", itemPositionX, 5, 80, 20, AlignRight,"Default-20", 20, "ffffffff", false, "x" .. currentItemObj.value )

        local tipButton = AddButtonView( itemsView, currentItemObj.id, itemPositionX, 0, 83, 83, "OnItemClicked", "", 10, nil, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        itemPositionX = itemPositionX + 105
    end
    
    local labelInfo     = currentReward.rank
    local labelColor    = ""
    if currentReward.rank > 3 then
        labelColor = FONT_COLOR_WHITE
    else
        labelColor = FONT_COLOR_YELLOW
    end
    if currentReward.rank == 4 then
        labelInfo = "4-10"
    elseif currentReward.rank == 11 then
        labelInfo = "11-20"
    end
    local hintLabel = AddLabelView( baseView, "hint", 30, 9, 80, 20, AlignLeft,"Default-20", 20, labelColor, false, GetMultiLang2("ml_HeroAltarWindow&&ranking_num", 1, labelInfo) )
    
    ListPosY = ListPosY + 128
end

function sortItemsByID(a,b)
    return a.id < b.id
end

function sortItemsByRank(a,b)
    return a.rank < b.rank
end

function OnItemClicked( self )
    local id = self:getTag()
    local iconURL = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, GetItemBaseInfoById(id,"name"),  GetItemBaseInfoById(id,"desc1"),nil,nil,nil,id)
end

function OnGoToPK(self)
    local playerLeveljson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local playerLevel = json4lua_decode( playerLeveljson )
    local requireLevel = GetGlobalSettingsValueByKey( "requireLevelArena" )
    if playerLevel < requireLevel then
        ShowFloatMessage( GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, requireLevel), 2 )
    else
        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( "Arena" )
        -- bos:writeBool(true)
        -- bos:writeBool(true)
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

        ShowWindowByName( "Arena" )
    end
end

function OnCheckRanking(self)
    local bos = ByteArrayOutputStream()
    bos:writeInt( 1 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_OPENSERVICE_RANKING_TYPE, bis, "OpenServiceRankingWindow")
    ShowWindowByName("OpenServiceRankingWindow",true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************

EnergyDataTimer = nil
CurrDataTime = nil
function RegisTimer()
    CurrDataTime = DataCenterGetServerTime()
    XCLOG("OK in RegisTimer")
    if EnergyDataTimer == nil then
        EnergyDataTimer = RegistTimerEvent(60, UpDataTime, nil)
        EnableTimer(EnergyDataTimer)
    else
        EnableTimer(EnergyDataTimer)
    end
end
function DisaTimer()
    DisableTimer(EnergyDataTimer)
    EnergyDataTimer = nil
end
function UpDataTime()

    CurrDataTime = CurrDataTime + 60

    local SurplusTime = endTimeStamp - CurrDataTime
    if SurplusTime < 0 then
        SurplusTime = 0
    end
    DynamicConfigRichTextColor(TimeLabel,GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&magic_activity_des"),FONT_TYPE,FONT_SIZE, FONT_COLOR_WHITE, true)
    -- XCLOG("OK IN UpDataTime() " .. tostring(CurrDataTime).. tostring(GetSurplusTimeStr(SurplusTime).."\n"..GetMultiLang("ml_OpenServiceActivitysWindow&&call_activity_des")))
end















