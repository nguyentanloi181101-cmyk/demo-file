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
GroupInitialized            = false

LastWindowName              = nil

LeftPartView            = nil 
RightPartView           = nil 
BottomPartView          = nil
LeftPartPositionX       = 0
RightPartPositionX      = 0

IfGoldenFree            = nil
IfSilverFree            = nil
HasHighItem             = nil
HasCommonItem           = nil

CalledHeroData          = nil
CardShopData            = nil
CallingTimer            = nil
UserCardData            = nil
UserCardTable           = {}
PriceHasRendered        = false
JuniorCallCost          = nil
SeniorCallCost          = nil
TenSeniorCallCost       = nil

FONT_TYPE               = "Default-20"
FONT_SIZE               = 20

RenderScale             = 0.56
RenderScale_type2       = 0.54  --0.45
RenderScale_type3       = 0.54
CommonProResID          = "xinmuwanqing2"
HighProResID            = "linchaoying3" -- 旧的角色 "xiaolongnv4"
TenProResID             = "xinyuebuqun4"

CommonProResID_YN2      = "yuelingshan3"
HighProResID_YN2        = "yangguo5"
TenProResID2_YN2        = "shizongdawang5"

HasRendered             = false
ActivityConfigData      = nil
HasCommonPiece          = false
HasHighPiece            = false
HasTenPiece             = nil
UserItem                = nil
CommonItemCount         = nil
HighItemCount           = nil
HasInited               = false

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
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(false)
    ResetGameBg()
    FBAdsOnShow()
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	InitWindow()
    ConfigPlayerInfo()
    ConfigUserCardInfo()
    ConfigCallingPrice()
    CoifigCardShopInfo()
    ConfigUserItemInfo()
    InitTimer()
    AnimationOnShow()
    if HasRendered == false then
        ConfigCardPieceInfo()
        ConfigProfileImage()
        HasRendered = true
    end
    ConfigCardPieceView()
    RefreshWindowStatus()
    --ShowScrollingTip(GetMultiLang("ml_ScrollingTipLabel&&call_hero"),SCROLLING_TIP_WINDOW)
    InitializationForAppStoreReview()
end

function InitializationForAppStoreReview()
    -- if GetIsForAppStoreReview() == true then
    --     TenPrice:setHide(true)
    --     TenPriceIcon:setHide(true)
    --     TenBtnLabel:setHide(false)
    --     TenFreeBtnLabel:setHide(false)
    --     CommonTipView:setHide(true)
    --     HighTipView:setHide(true)
    --     TenTipView:setHide(true)
    --     SilverFree:setHide(true)
    --     GoldenFree:setHide(true)
    -- else
    TenFreeBtnLabel:setHide(true)
        -- SilverFree:setHide(true)
        -- GoldenFree:setHide(true)
    --end
end

function ResetGameBg()
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "CallHero" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )
end

function onHide()
    if CardShopData.sum == 1 then
        ClearRookieGuideMask()
    end
end

function onLoad()
    thisGroup:addListener("Network")
    thisGroup:addListener("DataCenter")
    GeneralInitialization()
    FBAdsOnLoad()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    
    LeftPartView        = MainWindow_TopLeftPanel
    RightPartView       = MainWindow_TopRightPanel
    GoldenFree          = MainWindow_TopRightPanel_HighCallView_GoldenFree
    HighFreeTime        = MainWindow_TopRightPanel_HighCallView_FreeTime
    SilverFree          = MainWindow_TopRightPanel_CommonCallView_SilverFree
    FreeTime            = MainWindow_TopRightPanel_CommonCallView_FreeTime
    AnimateOnShowInitialization()  
    
    CommonProfileIcon   = MainWindow_TopRightPanel_CommonCallView_ProfileView_CommonProfileIcon
    HighProfileIcon     = MainWindow_TopRightPanel_HighCallView_ProfileView_HighProfileIcon
    TenProfileIcon      = MainWindow_TopRightPanel_TenCallView_ProfileView_TenProfileIcon

    CommonProfileView   = MainWindow_TopRightPanel_CommonCallView_ProfileView
    HighProfileView     = MainWindow_TopRightPanel_HighCallView_ProfileView
    TenProfileView      = MainWindow_TopRightPanel_TenCallView_ProfileView
    
    CommonPrice         = MainWindow_TopRightPanel_CommonCallView_Price
    CommonPriceIcon     = MainWindow_TopRightPanel_CommonCallView_PriceIcon
    CommonFreeBtnLabel  = MainWindow_TopRightPanel_CommonCallView_FreeBtnLabel
    CommonBtnLabel      = MainWindow_TopRightPanel_CommonCallView_BtnLabel
    
    HighPrice           = MainWindow_TopRightPanel_HighCallView_Price
    HighPriceIcon       = MainWindow_TopRightPanel_HighCallView_PriceIcon
    HighFreeBtnLabel    = MainWindow_TopRightPanel_HighCallView_FreeBtnLabel
    HighBtnLabel        = MainWindow_TopRightPanel_HighCallView_BtnLabel

    TenFreeBtnLabel    = MainWindow_TopRightPanel_TenCallView_FreeBtnLabel
    TenPrice            = MainWindow_TopRightPanel_TenCallView_Price
    TenPriceIcon        = MainWindow_TopRightPanel_TenCallView_PriceIcon

    TenBtnLabel         = MainWindow_TopRightPanel_TenCallView_BtnLabel
    
    CommonTipView       = MainWindow_TopRightPanel_CommonCallView_TipView
    HighTipView         = MainWindow_TopRightPanel_HighCallView_TipView
    TenTipView          = MainWindow_TopRightPanel_TenCallView_TipView
    TipViewTable        = {}
    TipViewTable        = {HighTipView, TenTipView, CommonTipView}
    
    CommonPieceView     = MainWindow_TopRightPanel_CommonCallView_TipView_PieceView
    HighPieceView       = MainWindow_TopRightPanel_HighCallView_TipView_PieceView
    TenPieceView        = MainWindow_TopRightPanel_TenCallView_TipView_PieceView
    PieceViewTable      = {}
    PieceViewTable      = {HighPieceView, TenPieceView, CommonPieceView}
    
    CommonTipTime       = MainWindow_TopRightPanel_CommonCallView_TipView_TipTime
    HighTipTime         = MainWindow_TopRightPanel_HighCallView_TipView_TipTime
    TenTipTime          = MainWindow_TopRightPanel_TenCallView_TipView_TipTime
    
    CommonItemView      = MainWindow_TopRightPanel_CommonCallView_ItemView
    HighItemView        = MainWindow_TopRightPanel_HighCallView_ItemView
    CountHint           = MainWindow_TopRightPanel_HighCallView_CountHint
    
    TimerInitialization()
end

function InitWindow()
    if HasInited == false then
        SilverFree:setText(GetMultiLang("ml_CallHeroWindow&&free_times"))
        GoldenFree:setText(GetMultiLang("ml_CallHeroWindow&&free_times"))
        CommonFreeBtnLabel:setText(GetMultiLang("ml_GeneralLang&&free_hint"))
        HighFreeBtnLabel:setText(GetMultiLang("ml_GeneralLang&&free_hint"))
        TenFreeBtnLabel:setText(GetMultiLang("ml_GeneralLang&&free_hint"))
        CommonBtnLabel:setText(GetMultiLang("ml_ShowActivityHeroWindow&&call_hero"))
        HighBtnLabel:setText(GetMultiLang("ml_ShowActivityHeroWindow&&call_hero"))
        TenBtnLabel:setText(GetMultiLang("ml_CallHeroWindow&&ten_calls"))
        HasInited = true
    end
end

function ConfigProfileImage()
    local channelId = getChannel()
    local CommonProResIDOffsetX = 0
    local TenProfileIconOffsetX = 0
    local TenProfileIconOffsetY = 0
    if IsYN2PlatformChannel() or channelId == CHANNEL_IOS_EN_M50 or  channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_CN_M50 or channelId == CHANNEL_ANDROID_CN_M50 then
        CommonProResID = CommonProResID_YN2
        HighProResID = HighProResID_YN2
        TenProResID = TenProResID2_YN2
        CommonProResIDOffsetX = 100
        TenProfileIconOffsetX = 0
        TenProfileIconOffsetY = 50
    end
    
    local commonImageSrc = "png/role/" .. RoleResIDFilter(CommonProResID) .. "/portrait/" .. "1.png"
    thisGroup:RetainDynamicImage(commonImageSrc)
    CommonProfileIcon:setImage(commonImageSrc)
    local commonProfileData = {}
    local commonProfileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(CommonProResID) )
    if commonProfileJson ~= nil then
        commonProfileData = json4lua_decode(commonProfileJson)
        CommonProfileIcon:setSize( commonProfileData.width * RenderScale,commonProfileData.height * RenderScale )
        CommonProfileIcon:setX( CommonProfileView:getX() - math.abs(commonProfileData.x_offset * RenderScale) - CommonProResIDOffsetX )
        CommonProfileIcon:setY( -10 )
    end
    local highImageSrc
    highImageSrc = "png/role/" .. RoleResIDFilter(HighProResID) .. "/portrait/" .. "1.png"
    thisGroup:RetainDynamicImage(highImageSrc)
    HighProfileIcon:setImage(highImageSrc)
    local highProfileData = {}
    local highProfileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(HighProResID) )
    if highProfileJson ~= nil then
        highProfileData = json4lua_decode(highProfileJson)
        HighProfileIcon:setSize( highProfileData.width * RenderScale_type2,highProfileData.height * RenderScale_type2 )
        HighProfileIcon:setX( HighProfileView:getX() - math.abs(highProfileData.x_offset * RenderScale_type2) + 30 )
        HighProfileIcon:setY( 50 )
    end
    
    local newResId = RoleResIDFilter(TenProResID)
    local tenImageSrc = "png/role/" .. newResId .. "/portrait/" .. "1.png"
    local Xoffset = 0
    if newResId == TenProResID then
        Xoffset = 50
    else
        Xoffset = 25
    end
    thisGroup:RetainDynamicImage(tenImageSrc)
    TenProfileIcon:setImage(tenImageSrc)
    local tenProfileData = {}
    local tenProfileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. newResId )
    if tenProfileJson ~= nil then
        tenProfileData = json4lua_decode(tenProfileJson)
        TenProfileIcon:setSize( tenProfileData.width * RenderScale_type3,tenProfileData.height * RenderScale_type3 )
        TenProfileIcon:setX( TenProfileView:getX() - math.abs(tenProfileData.x_offset * RenderScale_type3) - Xoffset - TenProfileIconOffsetX )
        TenProfileIcon:setY( -45 + TenProfileIconOffsetY)
    end
end

function RefreshWindowStatus()
    if CardShopData.sum >= 1 then
        MainWindow_TopRightPanel_HighCallView_HighCallHint:setHide(true)
    else
        MainWindow_TopRightPanel_HighCallView_HighCallHint:setHide(false)
    end
end

function ConfigPlayerInfo()
    local playerInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfo = json4lua_decode(playerInfoJson)
end

function ConfigUserCardInfo()
    local userCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    UserCardData = json4lua_decode(userCardJson)
    UserCardTable = {}
    if UserCardData ~= nil then
        for key in pairs(UserCardData) do
            table.insert(UserCardTable,UserCardData[key])
        end
    end
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key)
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function ConfigCallingPrice()
    if PriceHasRendered == false then
        JuniorCallCost = GetGlobalSettingsByKey("juniorCallCost").value
        SeniorCallCost = GetGlobalSettingsByKey("seniorCallCost").value
        TenSeniorCallCost = SeniorCallCost * 10
        HighPrice:setText( SeniorCallCost )
        TenPrice:setText( TenSeniorCallCost )
        CommonPrice:setText( JuniorCallCost )
    end
    PriceHasRendered = true
end

function CoifigCardShopInfo()
    local cardShopJson = DataCenterGetUserArchiveObjectString("UserArchive&&card_shop")
    XCLOG("CoifigCardShopInfo cardShopJson .... " .. tostring(cardShopJson))
    CardShopData = {}
    if cardShopJson ~= nil then
        CardShopData = json4lua_decode(cardShopJson)
    else
        CardShopData.seniorTime = 0
        CardShopData.juniorTime = 0
        CardShopData.count = 10
        CardShopData.sum = 0
    end
    CountHint:setText( GetMultiLang2("ml_CallHeroWindow&&count_hint", 1, CardShopData.count) )
end

function ConfigUserItemInfo()
    UserItem = {}
    --当前拥有的item
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
    CommonItemCount = GetItemCountByBaseID("2019")
    HighItemCount   = GetItemCountByBaseID("2020")
end

function GetItemCountByBaseID( baseId )
    local count = 0
    for key in pairs(UserItem) do
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function ConfigCardPieceInfo()
    local activityConfigJson = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")
    XCLOG("OK SHOW ConfigCardPieceInfo() " .. tostring(activityConfigJson))
    local allActivitysData = {}
    ActivityConfigData = nil
    if activityConfigJson ~= nil then
        allActivitysData = json4lua_decode(activityConfigJson)
    end
    local severTime         = DataCenterGetServerTime()
    for i,currentActivity in ipairs(allActivitysData) do
        if currentActivity.type == "24" and severTime < tonumber(currentActivity.endTime) and severTime >= tonumber(currentActivity.startTime)  then
            ActivityConfigData = {}
            ActivityConfigData = currentActivity
            break
        end
    end
    if ActivityConfigData ~= nil then
        
            for i,currentReward in ipairs(ActivityConfigData.rewards) do
                ListPosX        = 0
                ListPosY        = 0
                ItemHeight      = 57
                ItemWidth       = 57
                local index     = 1
                local GapY      = 5
                local GapX      = 3
                local ListWidth = 0
                local ListHeight = 0
                
                local listView = TipViewTable[currentReward.num]
                local baseView = PieceViewTable[currentReward.num]
                if currentReward.num == 1 then
                    HasHighPiece = true
                elseif currentReward.num == 2 then
                    HasTenPiece = true
                elseif currentReward.num == 3 then
                    HasCommonPiece = true
                end

                for i,currentData in ipairs(currentReward.items) do
                    RenderCardPieces(baseView, currentData)
                    if index%3 == 0 then
                        index               = 1
                        ListWidth           = ListPosX + ItemWidth
                        ListPosX            = 0
                        ListPosY            = ListPosY + ItemHeight + GapY
                    else
                        index               = index + 1
                        ListPosX            = ListPosX + ItemWidth + GapX
                        ListWidth           = math.max(ListWidth, ListPosX - GapX)
                        ListHeight          = ListPosY + ItemHeight
                    end
                end
                baseView:setSize(ListWidth,ListHeight)
                baseView:setX(listView:getX() + (listView:getWidth() - ListWidth)/2)
                listView:setSize(listView:getWidth(), ListHeight + 50)
            end
            CommonTipTime:setText(ActivityConfigData.content)
            HighTipTime:setText(ActivityConfigData.content)
            TenTipTime:setText(ActivityConfigData.content)
        
    end
end

function RenderCardPieces(baseView, currentData)
    AddImageView(baseView, "icon", ListPosX, ListPosY, ItemWidth, ItemHeight, false, false, false, GetItemImageByID(currentData.itemId))
    local tipButton = AddButtonView( baseView, currentData.itemId, ListPosX, ListPosY, ItemWidth, ItemHeight, "OnItemClicked", "", 10, ffffff, false,nil,nil,nil,1)
end

function OnItemClicked( self )
    local id = self:getTag()
    local itemName          = GetItemBaseInfoById(id, "name")
    local desc              = GetItemBaseInfoById(id, "desc1")
    local iconURL           = GetItemImageByID(id)
    ShowToolTip(MainWindow, self, iconURL, itemName, desc, nil, 0, 280, id)
end

function ConfigCardPieceView()
    CommonTipView:setHide(true)
    HighTipView:setHide(true)
    TenTipView:setHide(true)
    if ActivityConfigData ~= nil then
        local severTime = DataCenterGetServerTime()
        if severTime < tonumber(ActivityConfigData.endTime) and severTime >= tonumber(ActivityConfigData.startTime) then
            if HasCommonPiece == true then
                CommonTipView:setHide(false)
            end
            if HasHighPiece == true then
                HighTipView:setHide(false)
            end
            if HasTenPiece == true then
                TenTipView:setHide(false)
            end
        end
    end
end

function GetCardCapacity()
    local capacityCount = GetGlobalSettingsByKey("cardBoxCapacity").value + PlayerInfo.cardBoxLevel * GetGlobalSettingsByKey("cardBoxAddNumPreLevel").value
    return capacityCount
end

function InitTimer()
    onCallingTimerCallBack()
    if CallingTimer == nil then
        CallingTimer = thisGroup:StoneTimerRegisterCallBack("onCallingTimerCallBack", 1, true)
        StoneTimerEnableTimer(CallingTimer)
    end
end

function onCallingTimerCallBack(ft)
    local severTime = DataCenterGetServerTime()
    HighLeftTime = CardShopData.seniorTime + GetGlobalSettingsByKey("seniorCallCd").value - severTime
    if HighLeftTime < 0 then
        HighItemView:setHide(true)
        GoldenFree:setHide(false)
        HighFreeTime:setHide(true)
        IfGoldenFree = true
        HasHighItem  = false
        HighPrice:setHide(true)
        HighPriceIcon:setHide(true)
        HighFreeBtnLabel:setHide(false)
    elseif HighItemCount > 0 then
        HighItemView:setHide(false)
        GoldenFree:setHide(true)
        HighFreeTime:setHide(false)
        IfGoldenFree = false
        HasHighItem  = true
        HighPrice:setHide(true)
        HighPriceIcon:setHide(true)
        HighFreeBtnLabel:setHide(true)
    else
        HighItemView:setHide(true)
        GoldenFree:setHide(true)
        HighFreeTime:setHide(false)
        IfGoldenFree = false
        HasHighItem  = false
        HighPrice:setHide(false)
        HighPriceIcon:setHide(false)
        HighFreeBtnLabel:setHide(true)
    end
    HighFreeTime:setText( GetMultiLang2("ml_CallHeroWindow&&free_hint", 1, FormatDuration(HighLeftTime)) )
    
    CommonLeftTime = CardShopData.juniorTime + GetGlobalSettingsByKey("juniorCallCd").value - severTime
    if CommonLeftTime < 0 then
        CommonItemView:setHide(true)
        SilverFree:setHide(false)
        FreeTime:setHide(true)
        IfSilverFree    = true
        HasCommonItem   = false
        CommonPrice:setHide(true)
        CommonPriceIcon:setHide(true)
        CommonFreeBtnLabel:setHide(false)
    elseif CommonItemCount > 0 then
        IfSilverFree    = false
        HasCommonItem   = true
        CommonItemView:setHide(false)
        SilverFree:setHide(true)
        FreeTime:setHide(false)
        CommonPrice:setHide(true)
        CommonPriceIcon:setHide(true)
        CommonFreeBtnLabel:setHide(true)
    else
        CommonItemView:setHide(true)
        SilverFree:setHide(true)
        FreeTime:setHide(false)
        IfSilverFree    = false
        HasCommonItem   = false
        CommonPrice:setHide(false)
        CommonPriceIcon:setHide(false)
        CommonFreeBtnLabel:setHide(true)
    end
    FreeTime:setText( GetMultiLang2("ml_CallHeroWindow&&free_hint", 1, FormatDuration(CommonLeftTime)) )
end

function OnGoBackButtonPressed(s)

	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    do return end
    
	LastWindowName = "HeroManagerWindow"
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( LastWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

function HintForOverCard()
    local params = {}
    --local btnCount = 2
    local index = 1

    params[index] = {}
    params[index].label = GetMultiLang("ml_GeneralLang&&swallow_hero")
    params[index].func = onSwallowCard

    if PlayerInfo.level >= GetGlobalSettingsByKey("requireLevelPieceShop").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&crack_hero")
        params[index].func = crackCard
    end
        
    if PlayerInfo.cardBoxLevel < GetGlobalSettingsByKey("cardBoxMaxExtendLevel").value then
        index = index + 1
        params[index] = {}
        params[index].label = GetMultiLang("ml_GeneralLang&&extend_hero")
        params[index].func = onAddCardBoxCapacity
        --btnCount = 3
    end
    ShowMultiChooseMessage(MainWindow, GetMultiLang("ml_GeneralLang&&hero_full_hint"), index, params)
end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function onHandleHigherCall( s )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif SeniorCallCost > PlayerInfo.coin and IfGoldenFree == false and HasHighItem == false then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        LastWindowName = "HeroCallingWindow"
        --英雄召唤
        local callingType = nil
        if IfGoldenFree == true then
            callingType = 1
        elseif HasHighItem == true then
            callingType = 2
        else
            callingType = 0
        end
        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.seniorCall"
        DataTable[2] = {callingType}
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestHeroCallingCallback", 1)
        SendCallingType( "higher" )
    end
end

function OnTenCallsButtonClicked( s )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif TenSeniorCallCost > PlayerInfo.coin then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        SendCallingType( "tenCalls" )

        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.batchSeniorCall"
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnTenCallsCallback", 1)
    end
end

function OnTenCallsCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: >>>>>>>  " .. dataJson)
        UpdateTenCallsForDataCenter()
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "ShowNewHerosWindow")
        end
        
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroCallingWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        ShowErrorCodeMessage(ec)
    end
end

function UpdateTenCallsForDataCenter()
    local cardData      = CalledHeroData.cards
    local purpleCount   = 0
    local orangeCount   = 0
    for key in pairs(cardData) do
        UserCardData[ key ] = cardData[key]
        local quality = GetCardBaseInfoById(cardData[key]["cardId"],"talent")
        local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(quality)
        if qualityType == CARD_QUALITY_TYPE_PURPLE then
            purpleCount = purpleCount + 1
        elseif qualityType == CARD_QUALITY_TYPE_ORANGE then
            orangeCount = orangeCount + 1
        end
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    
    if purpleCount > 0 or orangeCount > 0 then
        UpdateOpenServiceCalling(purpleCount,orangeCount)
    end
    
    CardShopData.count = CalledHeroData.count
    CardShopData.sum = CardShopData.sum + 11
    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
    
    local tenCallsJson = json4lua_encode(CalledHeroData.cardIds)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tenCallsJson )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_TEN_CALLS_HERO_ID, bis, "ShowNewHerosWindow")
end

function OnCallButtonPressed( s )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()
    elseif JuniorCallCost > PlayerInfo.coin and IfSilverFree == false and HasCommonItem == false then
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil )
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        LastWindowName = "HeroCallingWindow"
        --英雄召唤
        local callingType = nil
        if IfSilverFree == true then
            callingType = 1
        elseif HasCommonItem == true then
            callingType = 2
        else
            callingType = 0
        end
        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.juniorCall"
        DataTable[2] = {callingType}
        RequestBackEndToRecordGuideStep(DataTable)
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestHeroCallingCallback", 1)
        SendCallingType( "common" )
        if GuideStep == GUIDE_CALL_HERO then
            sendBuiltInStatEvent(20202)
        end
    end
end

function onAddCardBoxCapacity()
    ShowWindow("AllHerosWindow")
    sendEvent( EVENT_SHOW_EXTEND_HERO_WINDOW, nil, "AllHerosWindow",true)
end

function onSwallowCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SwallowHeroWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end

function onSellCard()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SellMode" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    ShowWindow("AllHerosWindow")
end

function crackCard()
    ShowWindow("PieceShopWindow")
end

function ShowWindow( windowName )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnRequestHeroCallingCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: " .. dataJson)
        UpdateUserCardForDataCenter()
        
        local heroBos = ByteArrayOutputStream()
        if CalledHeroData["card"] ~= nil then
            heroBos:writeUTF8( tostring( CalledHeroData["card"].id ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_HEROID, heroBis, LastWindowName)
            
            local quality = GetCardBaseInfoById(CalledHeroData["cardId"],"talent")
            local bgUrl, frameUrl , qualityType = GetCardFrameByQuality(quality)
            if qualityType == CARD_QUALITY_TYPE_PURPLE then
                UpdateOpenServiceCalling(1,0)
            elseif qualityType == CARD_QUALITY_TYPE_ORANGE then
                 UpdateOpenServiceCalling(0,1)
            end
        else
            heroBos:writeUTF8( tostring( CalledHeroData["cardId"] ) )
            local heroBis = OutputStreamToInputStream( heroBos )
            sendEvent( EVENT_SEND_CARDID, heroBis, LastWindowName)
        end
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "NewHeroIntroWindow")
        end

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( LastWindowName )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        
        RefreshDockActions()
    else
        ShowErrorCodeMessage(ec)
    end
end

function UpdateOpenServiceCalling(purpleCount, OrangeCount)
    ProgressData                = {}
    local progressJson          = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&kaifu_card")
    if progressJson ~= nil then
        ProgressData            = json4lua_decode(progressJson)
    else
        ProgressData.rewards    = {}
        ProgressData.count      = {}
        ProgressData.count["1"] = 0
        ProgressData.count["2"] = 0
    end
    ProgressData.count["1"]     = ProgressData.count["1"] + purpleCount
    ProgressData.count["2"]     = ProgressData.count["2"] + OrangeCount
    DataCenterUpdateUserArchiveObject("UserArchive&&user_activity&&data&&kaifu_card", json4lua_encode(ProgressData))
    sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
end

function SendCallingType( type )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CALLING_HERO_TYPE, bis, "HeroCallingWindow")
end

function UpdateUserCardForDataCenter()
    if CalledHeroData["card"] ~= nil then
        UserCardData[ tostring( CalledHeroData["card"].id ) ] = CalledHeroData["card"]
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
    end
    
    if CalledHeroData.seniorTime ~= nil then
        CardShopData.seniorTime = CalledHeroData.seniorTime
        CardShopData.sum = CardShopData.sum + 1
        SetWeakGuideFlag()
    end
    if CalledHeroData.juniorTime ~= nil then
        CardShopData.juniorTime = CalledHeroData.juniorTime
    end
    if CalledHeroData.count ~= nil then
        CardShopData.count = CalledHeroData.count
    end

    DataCenterUpdateUserArchiveObject("UserArchive&&card_shop", json4lua_encode(CardShopData))
end


function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
--	BottomPartHideY = BottomPartPositionY + BottomPartView:getHeight()
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
--	BottomPartView:setY( BottomPartHideY )
--	BottomPartView:setHide( true )
end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "StartGuideMode", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)

end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    XCLOG("ok in callherowindow onEvent...");
   	if msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_REFRESH_CALLING_ACTIONS then
        RefreshDockActions()
    elseif msgid == EVENT_GAME_LOG_OUT or msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
        HasRendered     = false
        HasCommonPiece  = false
        HasHighPiece    = false
        HasTenPiece     = false
        CommonPieceView:deleteAllSubView()
        HighPieceView:deleteAllSubView()
        TenPieceView:deleteAllSubView()
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in callherowindow onEvent...go into EVENT_FACEBOOK_AN_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)
    elseif msgid == EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED then
        XCLOG("ok in callherowindow onEvent...go into EVENT_GOOGLE_ADMOB_REWARDED_VIDEO_COMPLETED");
        FBAdsOnRewardedVideoCompletedWrapper(is)        
    end
end  


-- *************************************************
-- onEvent Functions
-- *************************************************



-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil

function StartGuideMode()
    MainWindow:setEnable(true)
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        StartWeakGuide()
        return
    end
    IntoGuideMode()
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end

function IntoGuideMode()
    sendEvent(EVENT_NO_NEED_CONTINIOUS, bis, "HomeWindow")
    if GuideStep == GUIDE_CALL_HERO then
        PlayVoicePrompt(3,2,MainWindow) -- 召唤强力武侠帮你参展，这里云集了很多盖世枭雄
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopRightPanel_CommonCallView_CallButton)
        RookieGuideRegisterGroup("CallHeroWindow")
        RookieGuideShowMaskMode1(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        RookieGuideTopPanelAppendText(GetMultiLang("ml_Guide&&5_CallHeroWindow_HigherCallView"), "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    elseif GuideStep == GUIDE_EDIT_TEAM_SECOND then
        --RookieGuideRegisterGroup("CallHeroWindow")
        --local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopLeftPanel_BackButton)
        --RookieGuideRegisterGroup("CallHeroWindow")
        --RookieGuideShowMaskMode1(tx, ty, tw, th, false)
        --RookieGuideShowFingerTip(tcx, ty)
    end
end

function RequestBackEndToRecordGuideStep(DataTable)
    if GuideStep == GUIDE_CALL_HERO then
        ClearRookieGuideMask()
        ClientEventData.guide = GuideStep + 1
        local obj = {}
        obj.guide = ClientEventData.guide
        DataTable[3] = {obj, GuideStepName[GuideStep]}
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", json4lua_encode(ClientEventData))
end






--DOCK操作提示
DockActions = 0
DelayID = nil
function RefreshDockActions()
    local delayTime         = 0
    DockActions             = 0
    CoifigCardShopInfo()
    local severTime         = DataCenterGetServerTime()
    local seniorLeftTime    = CardShopData.seniorTime + GetGlobalSettingsByKey("seniorCallCd").value - severTime
    local juniorLeftTime    = CardShopData.juniorTime + GetGlobalSettingsByKey("juniorCallCd").value - severTime
    if seniorLeftTime <= 0 then
        DockActions         = DockActions + 1
    else
        delayTime           = seniorLeftTime
    end
    if juniorLeftTime <= 0 then
        DockActions         = DockActions + 1
    elseif juniorLeftTime < seniorLeftTime then
        delayTime           = juniorLeftTime
    end
    ConfigUserItemInfo()
    DockActions             = DockActions + CommonItemCount + HighItemCount
    SendActionsEvent()
    if delayTime > 0 then
        cancelViewAnimation(DelayID)
        DelayID             = MainWindow:setDelayEvent(delayTime, "RefreshDockActions", 0)
    end
end

function SendActionsEvent()
    local bos = ByteArrayOutputStream()
    bos:writeInt( DockActions )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_FREE_CALLING_ACTIONS, bis, "Dock")
end

-- *************************************************
-- 弱引导部分
-- *************************************************

function StartWeakGuide()
    if CardShopData.sum == 0 then
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainWindow_TopRightPanel_HighCallView_CallButton)
        RookieGuideRegisterGroup("CallHeroWindow")
        RookieGuideShowMultiFingerTip2Sec(0,tcx,ty)
    end
end

function SetWeakGuideFlag()
    if CardShopData.sum == 1 then
        DataCenterSetCustomData("EditTeamWeakGuideFlag", json4lua_encode(1))
        ClearRookieGuideMask()
    end
end









-- ************************************************************************************************************************************
-- FB Ads Service 
-- ************************************************************************************************************************************

function FBAdsCustomInit()
    FBAdsSetFBAdsServiceID(FBADsServiceID_AdvSummon)
    FBAdsSetServiceEnable(FBADsServiceID_AdvSummon, FBAdsShouldEnableInCurrentSubChannel())
    FBAdsSetServiceButtonImages(FBADsServiceID_AdvSummon, "png/ui/extras/facebookAdsButtons/Summon/btn_sum_ads.png", "png/ui/extras/facebookAdsButtons/Summon/btn_sum_ads_disable.png")
    FBAdsSetAnimatingDriverControl(MainWindow)
    FBAdsSetCountDownDigitsImageControls(
        FBADsServiceID_AdvSummon,
        MainWindow_TopRightPanel_TenCallView_CountDown, 
        MainWindow_TopRightPanel_TenCallView_CountDown_H0, 
        MainWindow_TopRightPanel_TenCallView_CountDown_H1, 
        MainWindow_TopRightPanel_TenCallView_CountDown_M0, 
        MainWindow_TopRightPanel_TenCallView_CountDown_M1, 
        MainWindow_TopRightPanel_TenCallView_CountDown_S0, 
        MainWindow_TopRightPanel_TenCallView_CountDown_S1)
    FBAdsSetButtonControl(FBADsServiceID_AdvSummon, MainWindow_TopRightPanel_TenCallView_3)
    FBAdsSetServiceCallingFunction(FBADsServiceID_AdvSummon, FBAds_OnTenCallsButtonClicked)
    if FBAdsIsEnabled(FBADsServiceID_AdvSummon) then
        MainWindow_TopRightPanel_TenCallView_Quality:setHide(true)
        MainWindow_TopRightPanel_TenCallView_TenCallHint:setHide(true)
    else
        FBAdsSetServiceControlHide(FBADsServiceID_AdvSummon, true)
    end
end


function FBAds_OnTenCallsButtonClicked( s )
    if #UserCardTable >= GetCardCapacity() then
        HintForOverCard()    
    else
        PauseBackgroundMusic()
        MainWindow:setEnable(false)
        SendCallingType( "tenCalls" )

        local DataTable = {}
        local paraTableJsonStr = nil
        DataTable[1] = "Card.batchSeniorCall"
        DataTable[2] = {0, 1}
        paraTableJsonStr = json4lua_encode( DataTable )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "FBAds_OnTenCallsCallback", 1)
    end
end

function FBAds_OnTenCallsCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    MainWindow:setEnable(true)
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    if ec == 0 then
        local dataJson = is:readUTF8()
        CalledHeroData = json4lua_decode(dataJson)
        XCLOG("dataJson: >>>>>>>  " .. dataJson)
        UpdateTenCallsForDataCenter()
        
        if CalledHeroData["pieces"] ~= nil then
            local pieceBos = ByteArrayOutputStream()
            pieceBos:writeUTF8( json4lua_encode( CalledHeroData["pieces"] ) )
            local pieceBis = OutputStreamToInputStream( pieceBos )
            sendEvent( EVENT_EXTRA_CALLING_REWARD, pieceBis, "ShowNewHerosWindow")
        end
        
        FBAdsModifyStateData(FBADsServiceID_AdvSummon)
        FBAdsEnableTimer()

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "HeroCallingWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
    else
        ShowErrorCodeMessage(ec)
    end
end



