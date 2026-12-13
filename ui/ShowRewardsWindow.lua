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

RewardsListView           = nil
ListVGap                  = 20
RewardsTable              = nil
CallBackGroup             = nil
CallBackEvent             = nil
TitleDes                  = nil
RewardsSortTable          = nil
NeedSort				  = true
CurChannel                = nil

MaxHeight                 = 500

FONT_TYPE = "Default-20"
FONT_SIZE = 20
CustomRewardFlag = false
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
    ConfigTitle()
    ConfigRewardsList()
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock" )
    XCLOG(" enter onShow --------2")
    HideImproveFightTip()
end

function onHide()
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    CustomRewardFlag = false
    TitleDes = nil
end

function onLoad()
	GeneralInitialization()
    InitViewTarget()
end

function InitViewTarget()
    RewardsListView = MainWindow_RewardsList
    BgView          = MainWindow_BgView
    TopFrame        = MainWindow_BgView_TopFrame
    CenterFrame     = MainWindow_BgView_CenterFrame
    BottomFrame     = MainWindow_BgView_BottomFrame
    TitleIcon       = MainWindow_BgView_TitleIcon
    TitleBg         = MainWindow_BgView_TitleBg
end

function ClearWindow()
    CallBackGroup = nil
    NeedSort	  = true
    RewardsListView:deleteAllSubView()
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

function ConfigTitle()
    if TitleDes == nil then
        TitleIcon:setHide(false)
        MainWindow_BgView_Title:setHide(true)
        MainWindow_CloseButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
        TitleBg:setHide(true)
    else
        TitleIcon:setHide(true)
        MainWindow_BgView_Title:setHide(false)
        MainWindow_BgView_Title:setText(TitleDes)
        MainWindow_CloseButton:setText(GetMultiLang("ml_GeneralLang&&ok"))
        TitleBg:setHide(false)
    end
end

function ConfigRewardsList()
    GapX                = 38
    GapY                = 15
    RewardOffsetX       = 30
    RewardOffsetY       = 0
    RewardItemWidth     = 82
    RewardItemHeight    = 110
    MaxOffsetX          = 0
    MaxOffsetY          = 0

    local index         = 1
    XCLOG("CustomRewardFlag : " .. tostring(CustomRewardFlag) )
    if CustomRewardFlag == true then
        for key in pairs(RewardsTable) do
            renderCustomRewardsInfo(RewardsTable[key])
            if index%4 == 0 then
                index           = 1
                MaxOffsetX      = RewardOffsetX + RewardItemWidth
                RewardOffsetX   = 30
                RewardOffsetY   = RewardOffsetY + RewardItemHeight + GapY
            else
                index           = index + 1
                RewardOffsetX   = RewardOffsetX + RewardItemWidth + GapX
                MaxOffsetY      = RewardOffsetY + RewardItemHeight
            end
            if RewardOffsetX > MaxOffsetX then
                MaxOffsetX      = RewardOffsetX - GapX
            end
        end
    else
        RewardsSortTable        = {}
        for key in pairs(RewardsTable) do
            local obj           = {}
            obj.id              = RewardsTable[key].id
            XCLOG("RewardsSortTable id: " .. obj.id)
            obj.value           = RewardsTable[key].value
            obj.sortId          = GetItemBaseInfoById(obj.id, "sortId")
            table.insert(RewardsSortTable, obj)
        end
        if NeedSort == true then
        	table.sort(RewardsSortTable,SortItemsBySortId)
        end
        local onlyOneReward     = false
        if #RewardsSortTable == 1 then
            onlyOneReward       = true
        end
        for i, currentReward in pairs(RewardsSortTable) do
            if onlyOneReward == true then
                MaxOffsetX          = 440
                MaxOffsetY          = 160
            end
            renderRewardsInfo(currentReward, onlyOneReward)
            if onlyOneReward == false then
                if index%4 == 0 then
                    index           = 1
                    MaxOffsetX      = RewardOffsetX + RewardItemWidth
                    RewardOffsetX   = 30
                    RewardOffsetY   = RewardOffsetY + RewardItemHeight + GapY
                else
                    index           = index + 1
                    RewardOffsetX   = RewardOffsetX + RewardItemWidth + GapX
                    MaxOffsetY      = RewardOffsetY + RewardItemHeight
                end
                if RewardOffsetX > MaxOffsetX then
                    MaxOffsetX      = RewardOffsetX - GapX
                end
            end
        end
    end
    ConfigListViewSize()
end

function SortItemsBySortId(a,b)
    if a.sortId ~= nil and b.sortId ~= nil then
        return a.sortId < b.sortId
    end
    return true
end

function renderRewardsInfo( currentReward, onlyOneReward )
    local baseview          = AddView( RewardsListView, "", RewardOffsetX, RewardOffsetY, RewardItemWidth, RewardItemHeight, false, false )
    local itemName          = GetItemBaseInfoById(currentReward.id, "name")
    local itemBg            = AddImageView( baseview, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png" )
    local itemImage         = AddImageView( baseview, "itemImage", 5, 5, 72, 72, false, false, false, GetItemImageByID(currentReward.id) )
    local countInfo         = currentReward.value
    local countLabel        = AddLabelView( baseview, "count", 0, 57, 80, 22, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
    local nameLabel         = AddLabelView( baseview, "name", 0, 85, 82, 18, AlignCenter,"Default-18", 18, FONT_COLOR_TOOTH_WHITE, false, itemName )
    if onlyOneReward == true then
        nameLabel:setHide(true)
        baseview:setSize(MaxOffsetX, MaxOffsetY)
        baseview:setPosition(13, 0)
        itemBg:setPosition(120, 0)
        itemImage:setPosition(125,5)
        countLabel:setPosition(120,57)
        local nameDesLabel  = AddLabelView( baseview, "count", 220, 15, 100, 20, AlignLeft,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, itemName )
        local countDesLabel = AddLabelView( baseview, "count", 220, 50, 100, 20, AlignLeft,FONT_TYPE, FONT_SIZE, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_GeneralLang&&num_hint") .. ": " .. countInfo )
        local itemDes       = AddRichTextView( baseview, "des", 10, 90, MaxOffsetX - 20, 70, true,"Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, GetItemBaseInfoById(currentReward.id, "desc1") )
    else
        if IsYNPlatformChannel() then
            nameLabel:setHide(true)
        end
        AddButtonView( baseview, currentReward.id, 0, 0, 83, 100, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
    end
end

function renderCustomRewardsInfo( currentReward )
    XCLOG(" renderCustomRewardsInfo  ")
    local baseview          = AddView( RewardsListView, "", RewardOffsetX, RewardOffsetY, RewardItemWidth, RewardItemHeight, false, false )
    local itemBg            = AddImageView( baseview, "itemBg", 0, 0, 83, 83, false, false, false, "png/ui/generalBackground/reward_item_background.png")
    local itemImage         = AddImageView( baseview, "itemImage", 5, 5, 72, 72, false, false, false, currentReward.icon)
    local countInfo         = currentReward.count
    local countLabel        = AddLabelView( baseview, "count", 0, 57, 80, 22, AlignRight,FONT_TYPE, FONT_SIZE, "ffffffff", false, countInfo )
    local nameLabel         = AddLabelView( baseview, "name", 0, 85, 82, 22, AlignCenter,FONT_TYPE, FONT_SIZE, "ffffffff", false, currentReward.name )
    if IsYNPlatformChannel() then
        nameLabel:setHide(true)
    end
    -- AddButtonView( baseview, currentReward.id, 0, 0, 83, 100, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
end

function ConfigListViewSize()
    local realWidth = MaxOffsetX + 30
    local realHeight = MaxOffsetY

    if MaxOffsetY > MaxHeight then
        realHeight = MaxHeight
    end
    RewardsListView:setSize(realWidth,realHeight)
    CenterFrame:setSize(499,realHeight + 130)
    BottomFrame:setY(CenterFrame:getY() + CenterFrame:getHeight() - 2)
    BgView:setSize(640, TopFrame:getHeight() + CenterFrame:getHeight() + BottomFrame:getHeight())
    BgView:setY( (MainWindow:getHeight() - BgView:getHeight())/2 )
    RewardsListView:setPosition((640 - RewardsListView:getWidth())/2, BgView:getY() + 80)
    MainWindow_CloseButton:setY(RewardsListView:getY() + realHeight + 28)
    RewardsListView:scrollToTop()
end

function OnItemClicked( self )
    local id = self:getTag()
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. tostring(id))
    local currentItemInfo = json4lua_decode(itemBaseJson)
    local iconURL = GetItemImageUrl(currentItemInfo.type,currentItemInfo.icon)
    ShowToolTip(MainWindow, self, iconURL, currentItemInfo.name, currentItemInfo.desc1,nil,nil,nil,id)
end

function CloseClickedFunction(self)
    if CallBackGroup ~= nil then
        sendEvent( CallBackEvent, nil, CallBackGroup )
    end
    ClearWindow()
    ShowImproveFightTip()
    thisGroup:setHide(true)
end

function GetItemImageUrl( type, iconName )

    return ITEM_TYPE_TO_RES_PATH[type] .. iconName

end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_SEND_REWARDS_LIST then
        if is:available() then
            local rewardsJson = is:readUTF8()
            XCLOG("rewardsJson" .. rewardsJson)
            RewardsTable = json4lua_decode(rewardsJson)
            thisGroup:setHide(false)
        end
    elseif msgid == EVENT_SHOWREWARDS_CALLBACK_GROUP then
        if is:available() then
            CallBackGroup = is:readUTF8()
            CallBackEvent = is:readInt()
        end
    elseif msgid == EVENT_SEND_CUSTOM_REWARDS_LIST then
        if is:available() then
            CustomRewardFlag = true
            local rewardsJson = is:readUTF8()
            XCLOG("custom  rewardsJson  : " .. rewardsJson)
            RewardsTable = json4lua_decode(rewardsJson)
            thisGroup:setHide(false)

        end
    elseif msgid == EVENT_SHOW_REWARDS_TITLE then
        if is:available() then
            TitleDes = is:readUTF8()
        end
    elseif msgid == EVENT_TABLE_NO_SORT then
    	NeedSort = false
    end
end
































