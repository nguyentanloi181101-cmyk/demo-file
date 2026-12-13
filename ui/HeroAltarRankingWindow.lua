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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil
ActivityID = nil
ActivityConfigData = nil
RankData = nil
PlayerUID = nil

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
    ConfigAltarData()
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
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            ActivityID = is:readUTF8()
        end
    end
end

function InitViewTarget()
    LeftPartView = MainWindow_LeftPart
	RightPartView = MainWindow_RightPart
    RankingView = MainWindow_RightPart_RankingView
    DescriptionInfo = MainWindow_LeftPart_DescriptionInfo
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

function ConfigAltarData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData = {}
    local activityData = {}
    if activityConfigJson ~= nil then
        activityData = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            break
        end
    end
end

function ConfigWindowStatus()
    DescriptionInfo:setText(GetMultiLang("ml_HeroAltarWindow&&altar_ranking_title"))
end

function GetRankData()
    RankData = {}
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Activity.getDrawPackRank"
    DataTable[2] = {ActivityID}
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetRankData", 1)
end

function OnGetRankData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        RankData = json4lua_decode(dataJson)
        ConfigRankingList()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function ConfigRankingList()
    ItemWidth = 571
    ItemHeight = 109
    ItemPosY = 0
    GapY = 5
    PlayerUID = GetPlayerUID()
    for i,currentData in ipairs(RankData) do
        RenderRankingView(currentData)
        ItemPosY = ItemPosY + ItemHeight + GapY
    end
    RankingView:setSize(RankingView:getWidth(), RankingView:getHeight())
end

function RenderRankingView(currentData)
    local baseView = AddView( RankingView, "", 0, ItemPosY, ItemWidth, ItemHeight, false, false )
    local bgURL = "png/ui/windows/TaskWindow/bg_normal.png"
    if PlayerUID == currentData.uid then
        bgURL = "png/ui/windows/TaskWindow/bg_get_reward.png"
    end
    AddImageView( baseView, "itemBg", 0, 0, ItemWidth, ItemHeight, false, false, false, bgURL)
    AddLabelView( baseView, "rank", 30, 25, 80, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang2("ml_HeroAltarWindow&&ranking_num",1,currentData.rank) )
    AddLabelView( baseView, "name", 130, 25, 150, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, currentData.name )
    AddLabelView( baseView, "auraValue", 30, 65, 150, 24, AlignLeft,FONT_TYPE, FONT_SIZE, "ffffffff", false, GetMultiLang("ml_HeroAltarWindow&&aura_value") .. " : " .. currentData.sum )
    
    local rewardItemX = 0
    local rewardView = AddView( baseView, "", 0, 13, 83, 83, false, false )
    local items = {}
    for i, currentReward in ipairs(ActivityConfigData["rewards"]) do
        if currentReward.num == currentData.rank then
            items = currentReward.items
            break
        end
    end

    for key in pairs(items) do
        AddImageView( rewardView, "itemBg", rewardItemX, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
        AddImageView( rewardView, "itemImage", rewardItemX+5, 5, 72, 72, false, false, false, GetItemImageByID(key))
        local countInfo = "x" .. items[key]
        AddLabelView( rewardView, "count", rewardItemX, 2, 83, 22, AlignCenter,"Default-20", 20, "ffffffff", false, countInfo )
        local tipButton = AddButtonView( rewardView, key, rewardItemX, 0, 83, 83, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
        tipButton:setDefaultClick(false)
        rewardItemX = rewardItemX + 85
    end
    rewardView:setSize(rewardItemX,83)
    rewardView:setX(baseView:getX() + baseView:getWidth() - rewardItemX - 15)
end

function OnItemClicked( self )
    local id = self:getTag()
    local currentItemInfo = GetItemBaseInfoById(id)
    local iconURL = ITEM_TYPE_TO_RES_PATH[currentItemInfo.type] .. currentItemInfo.icon
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function showWindow(windowName,showBlack,addToStack)
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnGoBackButtonPressed( self )
    AnimationOnHide()
end

function OnGotoRecharge(self)
    showWindow("RechargeWindow",true,true)
end

-- *************************************************
-- onEvent Functions
-- *************************************************

















