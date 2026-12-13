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

HeroItemOffsetX             = 0
RoleViewContainer           = nil
RoleResID                   = nil
RoleCardID                  = nil
ActivityPosition            = {}
PagesIDTable                = {}
CurrentActivityID           = 1
NeedReadEvent               = true
ClickID                     = nil
ActivitysList               = nil
BgView                      = nil
BgOfssetX                   = 0
ActivityData                = nil
PlayerInfo                  = nil
NeedRefreshResource         = false
ScrollUpButton              = nil
ScrollDownButton            = nil
ScrollUpBtnTable            = nil
ScrollDownBtnTable          = nil
ButtonTimer                 = nil
ButtonTimerFlag             = nil
HasActivitysListRendered    = false
HasBgViewRendered           = false
HasPagesRendered            = false
ActionHintViewTable         = nil
HasRoleViewRendered         = false
DockActions                 = 0
UserItem                    = nil
UserGem                     = nil
ActionImgs                  = {}
CoverView                   = nil
CoverLevelHint              = nil
IsFirstIn                   = false
InvestPageId                = nil
HasInvestEnd                = false
ChannelID                   = ""

FONT_TYPE                   = "Default-20"
FONT_SIZE                   = 20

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
    ResetGameBg()
    ResetWindowStatus()
    InitImgResource()
    ConfigActivityData()
    GetTeamLeaderRoleResId()
    GetInvestStatus()
    --ConfigBgView()
    ConfigPlayerInfo()
    ConfigStreetView()
    ConfigPagesView()
    ConfigLeaderRoleView()
    StoneTimerEnableTimer(ActionMainTimer)
    PlayBGMusic()
    InitButtonTimer()

end
function InitACTIVITYSIndex()
    ACTIVITYS_TREASURE_BOX      = 5
    ACTIVITYS_EXCHANGE          = 6
    ACTIVITYS_ORDER_DISHES      = 7
    ACTIVITYS_ROB_MAGIC         = 8
    ACTIVITYS_WORKINGSHOP       = 9

    ActivitysLockLevel[ACTIVITYS_FLOWERS]       = 1
    ActivitysLockLevel[ACTIVITYS_LEVEL_REWARDS] = 1
    ActivitysLockLevel[ACTIVITYS_GUESS]         = 1
    ActivitysLockLevel[ACTIVITYS_DRINK_WINE]    = 1
    ActivitysLockLevel[ACTIVITYS_WORKINGSHOP]   = 1
    ActivitysLockLevel[ACTIVITYS_EXCHANGE]      = 1
    ActivitysLockLevel[ACTIVITYS_TREASURE_BOX]  = 5
    ActivitysLockLevel[ACTIVITYS_ORDER_DISHES]  = 11
    ActivitysLockLevel[ACTIVITYS_ROB_MAGIC]     = 30
-- ActivitysLockLevel[ACTIVITYS_SEMDHERO]      = 15
end
function ResetGameBg()
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Activity" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )
end

function InitImgResource()
    if ActionImgs ~= nil then
        for i,currentUrl in ipairs(ActionImgs) do
            thisGroup:RetainDynamicImage( currentUrl )
        end
    end
end

function onHide()
    ClickID             = nil
    NeedReadEvent       = true
    NeedRefreshResource = false
    XCLOG("avtivity onhide 1")
    StoneTimerDisableTimer(ActionMainTimer)
    XCLOG("avtivity onhide 2")
    ClearAllTransIDs()
    XCLOG("avtivity onhide 3")
    ResetDrinkDelayID()
    XCLOG("avtivity onhide 4")
    ClearOrderDishesRewardsView()
    XCLOG("avtivity onhide 5")
    PlayMainBGMusic()
    XCLOG("avtivity onhide 6")
    thisGroup:ReleaseAllDynamicImage()
    XCLOG("avtivity onhide 7")
    ShowVIPHint()
    XCLOG("avtivity onhide 8")
    HideSendHeroInfo()
end

function ClearAllTransIDs()
    ClearRoleViewTransIDs()
    cancelViewAnimation(RefreshDishesIconShowTransID)
    cancelViewAnimation(RefreshDishesIconHideTransID)
    ClearGrowUpTransIDs()
    ClearLevelRewardsTransIDs()
end

function ResetDrinkDelayID()
    if DrinkDelayID ~= nil then
        cancelViewAnimation(DrinkDelayID)
        DrinkDelayID = nil
        HasSetDelayEvent = false
    end
end

function ClearOrderDishesRewardsView()
    if OrderDishesRewardsView ~= nil and HasPagesRendered == true then
        OrderDishesRewardsView:deleteAllSubView()
    end
end

function PlayMainBGMusic()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( BGMusicSrcs["MainUIMusic"] )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
end

function onLoad()
    thisGroup:addListener("NetWork")
    thisGroup:addListener("DataCenter")
    InitViewTarget()
	GeneralInitialization()
    ActionParserInitialization()
    ChannelID = getConfig("channel")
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
   	if msgid == EVENT_PAGE_FLIP then
        OnHandlePageFlipEvent()
    elseif msgid == EVENT_CHANGE_TEAM then
        OnHandleChangeTeamEvent()
    elseif msgid == EVENT_GAME_LOG_OUT then
        OnHandleGameLogOutEvent()
    elseif msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        XCLOG("ACTIVITY EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE")
        ActivityData = nil
        HasRefreshed = false
    elseif msgid == EVENT_REFRESH_ACTIVITY_ACTIONS then
        RefreshDockActions()
    elseif msgid == EVENT_SET_ACTIVITY_PAGE_ID then
        if is:available() then
            CurrentActivityID = is:readInt()
        end
    elseif msgid == EVENT_GAME_ENTER_FOREGROUND then
        -- if thisGroup:isHide() == false and HasPagesRendered == true then
        --     onHide()
        --     onShow()
        -- end
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_ACTIVITY_FIRST_ENTER then
        IsFirstIn = true
    elseif msgid == EVENT_SEND_CARDID then
        local cardId = is:readUTF8()
        onShowSelectHeroCallBackInfo(cardId)
    end
end  

function InitViewTarget()
    XCLOG("activity onload lalala")
    BgView              = MainWindow_BgView
    ActivitysList       = MainWindow_ActivitysList
    RuleInfoView        = MainWindow_RuleInfoView
    RuleTitle           = MainWindow_RuleInfoView_RuleTitle
    RuleInfo            = MainWindow_RuleInfoView_RuleInfo
    PageViewContainer   = MainWindow_PageViewContainer
    ScrollUpButton      = MainWindow_ScrollUpButton
    ScrollDownButton    = MainWindow_ScrollDownButton
    ScrollUpBtnTable    = {MainWindow_ScrollUpButton_UpButton1,MainWindow_ScrollUpButton_UpButton2,MainWindow_ScrollUpButton_UpButton3}
    ScrollDownBtnTable  = {MainWindow_ScrollDownButton_DownButton1,MainWindow_ScrollDownButton_DownButton2,MainWindow_ScrollDownButton_DownButton3}
    AddButtonView( ScrollUpButton, "scrollUp", 0, 0, 46, 45, "OnScrollUpClicked", "", 10, ffffff, false)
    AddButtonView( ScrollDownButton, "scrollDown", 0, 0, 46, 45, "OnScrollDownClicked", "", 10, ffffff, false)
    PagesView           = AddPagesView(PageViewContainer, "pagesView", 0, 0, 640, 648, false, false, kPagesViewLayoutFlat)
    PagesView:setPageFlipEventID(EVENT_PAGE_FLIP)
    -- PagesView:setForceClipPages(true)
    HasPagesRendered    = false
end

function ResetWindowStatus()
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    RuleInfoView:setHide(true)
end

function InitButtonTimer()
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            ScrollUpBtnTable[i]:setHide(false)
            ScrollDownBtnTable[i]:setHide(false)
        else
            ScrollUpBtnTable[i]:setHide(true)
            ScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

function OnScrollUpClicked()
    PagesView:gotoPrevPage()
end

function OnScrollDownClicked()
    PagesView:gotoNextPage()
end

function GetTeamLeaderRoleResId()
    if HasRoleViewRendered == false then
        local teamJson              = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
        local TeamData              = json4lua_decode(teamJson)
        local index                 = TeamData["currId"] + 1
        local leaderPos             = TeamData["leaderPos"]
        local heroId                = TeamData["data"][index][leaderPos]
        if heroId ~= 0 then
            local userCardIDJson    = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroId .. "&&cardId")
            RoleCardID              = json4lua_decode(userCardIDJson)
            local cardBaseResIDJson = DataCenterGetUserArchiveObjectString("card_base&&" .. RoleCardID .. "&&resID2")
            RoleResID               = json4lua_decode(cardBaseResIDJson)
        end
    end
end

function ConfigLeaderRoleView()
    if ActivityPosition[CurrentActivityID] == nil then
        return
    end
    if HasRoleViewRendered == true then
        RoleViewContainer:setX(ActivityPosition[CurrentActivityID] + (ActivitysData[CurrentActivityID].width - 226)/2)
        return
    end
    RoleViewContainer       = AddView( ActivitysList, "roleContainer", 58, 79, 226, 84, false, false )
    AddImageView( RoleViewContainer, "bg", 0, 0, 226, 84, false, false, false, "png/ui/windows/ActivitysWindow/role_base.png")
    ActionImgs              = nil
    ActionImgs              = {}
    RoleView, ActionImgs    = CreateRoleViewStandByOnly(RoleViewContainer, RoleResIDFilter(RoleResID), "role", true)
    RoleView.MainView:setPosition(RoleViewContainer:getWidth()/2 - RoleView.FootPosX, 79 - RoleView.FootPosY)
    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    RoleView.MainView:setRenderScale(0.7)
    RoleViewContainer:setEnable(false)
    RoleViewContainer:setX(ActivityPosition[CurrentActivityID] + (ActivitysData[CurrentActivityID].width - 226)/2)
    RoleViewContainer:setRenderScaleAnchor(ANCHOR_BOTTOM)
    HasRoleViewRendered     = true
end

function ConfigActivityData()
    XCLOG( "Enter ConfigActivityData")
    if ActivityData == nil then
        local activityJson  = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity")
        if activityJson ~= nil then
            ActivityData    = json4lua_decode(activityJson)
            XCLOG("activityJson: " .. activityJson)
        end
    end
end

function ConfigPlayerInfo()
    XCLOG( "Enter ConfigPlayerInfo")
    local playerInfoJson    = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo              = json4lua_decode(playerInfoJson)
    if NeedRefreshResource and HasPagesRendered == true then
        ConfigExchangeResourceInfo()
    end
    NeedRefreshResource     = true
end

function GetItemBaseById( id, property )
    local str = ""
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    local itemBaseData = json4lua_decode(itemBaseJson)
    return itemBaseData
end

function ConfigUserItem()
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
end

function ConfigUserGem()
    UserGem = {}
    local UserGemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if UserGemJson ~= nil then
        UserGem = json4lua_decode(UserGemJson)
    end
end

function GetItemCountByBaseID( baseId )
    if UserItem == nil then
        ConfigUserItem()
    end
    local count = 0
    for key in pairs(UserItem) do
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function GetGemCountByBaseID(baseId)
    if UserGem == nil then
        ConfigUserGem()
    end
    local count = 0
    for key in pairs(UserGem) do
        if tonumber(UserGem[key].itemId) == tonumber(baseId) then
            count = count + UserGem[key].count
        end
    end
    return count
end

function GetItemImageUrl( type, iconName )
    return ITEM_TYPE_TO_RES_PATH[type] .. iconName
end

function GetItemColor( color )
    local fontColor = FONT_COLOR_GREEN
    if color == 1 then
        fontColor = FONT_COLOR_GREEN
    elseif color == 2 then
        fontColor = FONT_COLOR_BLUE
    elseif color == 3 then
        fontColor = FONT_COLOR_PURPLE
    elseif color == 4 then
        fontColor = FONT_COLOR_ORANGE
    end
    return fontColor
end

function ConfigBgView()
    BgOfssetX = 0
    if HasBgViewRendered == false then
        for i, currentData in ipairs(ActivitysData) do

            RenderBgView(currentData)
        end
    end
    BgView:scrollToTop()
    HasBgViewRendered = true
end

function RenderBgView(renderData)
    local baseview  = AddView( BgView, renderData.id, BgOfssetX, 0, renderData.bgWidth, 648, false, false )
    AddImageView( baseview, "bg", 0, 0, renderData.bgWidth, 648, false, false, false, renderData.bgUrl)
    BgOfssetX       = BgOfssetX + renderData.bgWidth
    BgView:setSize(BgView:getWidth(),BgView:getHeight())
end

function ConfigStreetView()
    HeroItemOffsetX = 0
    if HasActivitysListRendered == false then
        for i, currentData in ipairs(ActivitysData) do
            RenderStreetInfo(currentData)
        end
       
        ActionHintViewTable         = {}
        for i,currentValue in ipairs(ActivityPosition) do
            local xOffset           = (ActivitysData[i].width - 123)/2
            local actionHintView    = AddView( ActivitysList, "hintView", currentValue + xOffset + 89, 4, 30, 30, false, false )
            ActionHintViewTable[i]  = CreateRedPointView(actionHintView)
        end
    end
    ActivitysList:setSize(ActivitysList:getWidth(),ActivitysList:getHeight())
    if CurrentActivityID <= 5 then
        ActivitysList:scrollToTop()
    else
        ActivitysList:scrollToBottom()
    end
    HasActivitysListRendered        = true
end

function RenderStreetInfo(renderData)
    if HasInvestEnd == true and renderData.id == ACTIVITYS_WORKINGSHOP then
        return
    end
    if renderData.id == ACTIVITYS_SEMDHERO and  HeroSendFunctionEnable() == false then
        return
    end
    table.insert(ActivityPosition,HeroItemOffsetX)
    local baseview      = AddView( ActivitysList, renderData.id, HeroItemOffsetX, 0, renderData.width, renderData.height, false, false )
    local mapBg         = AddImageView( baseview, "bg", 0, 0, renderData.width, renderData.height, false, false, false, renderData.url)
    local titleBg       = AddImageView( baseview, "titleBg", 0, 5, 123, 34, false, false, false, "png/ui/windows/ActivitysWindow/title_bg.png")
    titleBg:setX( (renderData.width - titleBg:getWidth())/2)
    local titleLabel    = AddLabelView( baseview, "title", titleBg:getX(), 13, 110, 19, 2,FONT_TYPE, FONT_SIZE, "ffffffff", false, renderData.name )
    local activityButton    = AddButtonView( baseview, renderData.id, 0, 0, renderData.width, renderData.height, "OnActivityClicked", "", 10, "", false)
    HeroItemOffsetX         = HeroItemOffsetX + renderData.width
    activityButton:setDefaultClick(false)
end

function ConfigPagesView()
    for i, currentData in ipairs(ActivitysData) do
        RenderPagesInfo(currentData)
    end
    if HasPagesRendered == false then
        CoverView           = AddView( PagesView, "coverView", 0, 0, 640, 648, false, true )
        AddGroupView(CoverView, "cover", 0, 0, 640, 648, "99000000", "00000000", false, false, false)
        AddImageView(CoverView, "coverHintBg", 0, 300, 640, 75, false, false, false, "png/ui/generalBackground/message_frame_center.png")
        CoverLevelHint      = AddLabelView( CoverView, "coverHint", 0, 322, 640, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, "")
    end
    PagesView:setCurrentPage(PagesIDTable[CurrentActivityID])
    HasPagesRendered        = true
    RefreshCoverViewStatus(CurrentActivityID)
end

function RenderPagesInfo(renderData)
    --pages
    local pageID = nil
    local pageBaseview = nil
    if HasPagesRendered == false then
        if HasInvestEnd == true and renderData.id == ACTIVITYS_WORKINGSHOP then
            return
        end
        if renderData.id == ACTIVITYS_SEMDHERO and HeroSendFunctionEnable() == false then
            return
        end
        pageID = PagesView:addPage(tostring(renderData.id), 640, 648)
        pageBaseview = PagesView:getPageView(pageID)
        table.insert(PagesIDTable, pageID)
        if renderData.id == ACTIVITYS_WORKINGSHOP then
            InvestPageId = pageID
        end
    end
    
    if renderData.id == ACTIVITYS_FLOWERS then
        ShowFlowersPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_ORDER_DISHES then
        ShowOrderDishesPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_TREASURE_BOX then
        ShowTreasureBoxPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_WORKINGSHOP then
        if HasInvestEnd == false then
            ShowWorkingShopPage(pageBaseview)
        end
    elseif renderData.id == ACTIVITYS_EXCHANGE then
        ShowExchangePage(pageBaseview)
    elseif renderData.id == ACTIVITYS_DRINK_WINE then
        ShowDrinkWinePage(pageBaseview)
    elseif renderData.id == ACTIVITYS_LEVEL_REWARDS then
        ShowLevelRewardsPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_GUESS then
        ShowGuessPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_ROB_MAGIC then
        ShowRobMagicPage(pageBaseview)
    elseif renderData.id == ACTIVITYS_SEMDHERO then
        if HeroSendFunctionEnable() == true then
            ShowHeroSendPage(pageBaseview)
        end
        -- ShowRobMagicPage(pageBaseview)
    -- elseif renderData.id == 10 then
    --     ShowInviteFriendsPage(pageBaseview)

    end
end

function OnActivityClicked( self )
    local tag       = nil
    if self ~= nil then
        tag         = self:getTag()
        XCLOG("OnActivityClicked tag: " .. tag)
        -- if ClickID == tonumber(tag) then
        --     return
        -- end
        NeedReadEvent = false
        ClickID     = tonumber(tag)
        if ClickID >= ACTIVITYS_SEMDHERO and HeroSendFunctionEnable() == false then
            ClickID = ClickID - 1
            CurrentActivityID = ClickID
            NeedReadEvent = true
        end
        XCLOG("OnActivityClicked tag: " .. ClickID)
        PagesView:jumpToPage(PagesIDTable[tonumber(ClickID)])
    else
        tag         = CurrentActivityID
        XCLOG("OK SHOW tagtag @@tag " .. tostring(tag))
        ClickID     = tonumber(CurrentActivityID)
        if ClickID >= ACTIVITYS_SEMDHERO and HeroSendFunctionEnable() == false then
            ClickID = ClickID - 1
        end
    end
    RefreshCoverViewStatus(ClickID)
    ClearRoleViewTransIDs()
	ValueTransID1 = RoleViewContainer:setValueTrans(1.0, 0.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToHideTrans1", "", 0)
	ValueTransID2 = RoleViewContainer:setValueTrans(1.0, 2.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToHideTrans2", "", 0)
	ValueTransID3 = RoleViewContainer:setValueTrans(255, 0,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToHideTrans3", "AfterGoHide", ClickID)
end

function RefreshCoverViewStatus( value )
    if value >= 5 and HeroSendFunctionEnable() == false then
        value = value + 1
    end
    if ActivitysLockLevel[value] ~= nil then
        if PlayerInfo.level < ActivitysLockLevel[value] then
            CoverLevelHint:setText(GetMultiLang2("ml_GeneralLang&&level_lock", 1, ActivitysLockLevel[value]))
            CoverView:setHide(false)
        else
            CoverView:setHide(true)
        end
    end
end

function ClearRoleViewTransIDs()
    cancelViewAnimation(ValueTransID1)
    cancelViewAnimation(ValueTransID2)
    cancelViewAnimation(ValueTransID3)
    cancelViewAnimation(ValueTransID4)
    cancelViewAnimation(ValueTransID5)
    cancelViewAnimation(ValueTransID6)
end

function GoToHideTrans1(ft, c, ud)
	RoleViewContainer:setRenderScaleX(c)
end

function GoToHideTrans2(ft, c, ud)
	RoleViewContainer:setRenderScaleY(c)
end

function GoToHideTrans3(ft, c, ud)
	RoleViewContainer:setAlpha(c)
end

function AfterGoHide(ft, c, ud)
    RoleViewContainer:setX(ActivityPosition[tonumber(ud)] + (ActivitysData[tonumber(ud)].width - 226)/2)
    ValueTransID4 = RoleViewContainer:setValueTrans(0.0, 1.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToShowTrans1", "", 0)
	ValueTransID5 = RoleViewContainer:setValueTrans(2.0, 1.0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToShowTrans2", "", 0)
	ValueTransID6 = RoleViewContainer:setValueTrans(0, 255,   TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.6, 0, "", "GoToShowTrans3", "", tag)
end

function GoToShowTrans1(ft, c, ud)
    RoleViewContainer:setRenderScaleX(c)
end

function GoToShowTrans2(ft, c, ud)
	RoleViewContainer:setRenderScaleY(c)
end

function GoToShowTrans3(ft, c, ud)
	RoleViewContainer:setAlpha(c)
end


function PlayBGMusic()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( BGMusicSrcs["Qiyu"] )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
end


function showWindow( windowName,showBlackScreen )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function IsBagFull()
    local baseBagNum        = GetGlobalSettingsValueByKey("bagCapacity")
    local addNum            = GetGlobalSettingsValueByKey("bagAddNumPreLevel")
    local MaxBagNum         = baseBagNum + PlayerInfo.bagLevel * addNum
    
    local jsonStr           = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems          = {}
    if jsonStr ~= nil then
        bagItems            = json4lua_decode( jsonStr )
    end

    jsonStr                 = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    local bagEquipments     = {}
    if jsonStr ~= nil then
        bagEquipments       = json4lua_decode( jsonStr )
    end

    local bagCurNum = 0
    for key in pairs(bagItems) do
        bagCurNum           = bagCurNum + 1
    end

    for key, value in pairs(bagEquipments) do
        if value.ownerId == 0 then
            bagCurNum       = bagCurNum + 1
        end
    end
    if bagCurNum >= MaxBagNum then
        return true
    end
    return false
end

function onGotoBagWindow( self )
    showWindow("BagWindow",true)
end

function OnHideRuleInfo( self )
    RuleInfoView:setHide(true)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

function OnHandlePageFlipEvent()
    local CurrentPageID         = PagesView:getCurrentPageID()
    local CurrentPage           = PagesView:getPageView(CurrentPageID)
    CurrentActivityID           = tonumber(CurrentPage:getTag())
    if NeedReadEvent == true then
        if CurrentActivityID ~= 0 then
            OnActivityClicked(nil)
            if tonumber(CurrentActivityID) <= 5 then
                ActivitysList:scrollToTop()
            else
                XCLOG("ActivitysList:scrollTo: ")
                ActivitysList:scrollToBottom()
            end
        end
    elseif ClickID == CurrentActivityID then
        NeedReadEvent           = true
    end
end

function OnHandleChangeTeamEvent()
    HasRoleViewRendered         = false
    if RoleViewContainer ~= nil and RoleView ~= nil then
        DeleteRoleStandByOnly(RoleViewContainer, RoleView)
        RoleView                = nil
    end
    ActivitysList:deleteSubView("roleContainer")
end

function OnHandleGameLogOutEvent()
    XCLOG("ACTIVITY EVENT_GAME_LOG_OUT")
    DeleteRoles()
    ActivityData                = nil
    CurrentActivityID           = 1
    HasRoleViewRendered         = false
    HasFlowerRendered           = false
    HasActivitysListRendered    = false
    ActivityPosition            = {}
    HasPagesRendered            = false
    PagesIDTable                = {}
    PlatformHeroTable           = {}
    RoleViewTable.Ac = {}
    RoleViewTable.View = {}
    SendHeroView                = nil
    SendHeroInfoView = nil
    rewardViewTable = {}


    StoneTimerDisableTimer(GuessTimer)
    StoneTimerDisableTimer(FreeBoxTimer)
    StoneTimerDisableTimer(ButtonTimer)
    StoneTimerDisableTimer(InvestTimer)
    StoneTimerDisableTimer(ActionMainTimer)
    RoleView                    = nil

    ActivitysList:deleteAllSubView()
    PagesView:deleteAllPages()
    PagesView:deleteAllSubView()
end

function ShowVIPHint()
    if IsFirstIn == true then
        if VipLevel <= 1 then
            sendEvent(EVENT_SHOW_VIP_LEVEL_UP, nil, "HomeWindow", true)
        end
    end
    IsFirstIn = false
end


-- *************************************************
-- 刷新小红点提示
-- *************************************************
function RefreshDockActions()
    XCLOG( "Enter RefreshDockActions")
    DockActions = 0
    ConfigActivityData()
    if ActivityData ~= nil then
        ConfigPlayerInfo()
        RefreshDockFlowerActions()
        RefreshDockDrinkActions()
        RefreshDockGuessActions()
        RefreshDockLevelRewardsActions()
        RefreshDockGrowUpActions()
        RefreshDockBoxActions()
        RefreshDockRobMagicActions()

        RefreshDockHeroSendRed()
        SendActionsEvent()
    end
end

function SendActionsEvent()
    local bos = ByteArrayOutputStream()
    bos:writeInt( DockActions )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_DOCK_ACTIVITY_ACTIONS, bis, "Dock")
end

function GetInvestStatus()
    if ActivityData == nil then
        HasInvestEnd = false
        return
    end
    
    local severTime             = DataCenterGetServerTime()
    local createTimeJson        = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
    local createTime            = json4lua_decode(createTimeJson)
    local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(createTime)
    local endTimeStamp          = currentDayTimeStamp + 604800
    
    local flag = ActivityData.data.growup.buyed
    if flag == 1 then
        local hasGotRewardIDs       = ActivityData.data.growup.rewards
        local rewardsLen            = #hasGotRewardIDs
        if rewardsLen >= 6 and severTime > endTimeStamp then
            HasInvestEnd = true
        else
            HasInvestEnd = false
        end
    else
        
        if severTime > endTimeStamp then
            HasInvestEnd = true
        else
            HasInvestEnd = false
        end
    end

end





























