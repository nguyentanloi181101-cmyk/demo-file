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

IsShowAllianceNoneGift = true
IsInAllianceGift       = false
function onShow()
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame" )
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame" )
	ChangeUIMainViewBG( BGTypePVPFairyland )
	UpdatePlayerInfo()
	if Initialized==false then
		UpdateAllianceName()
		UpdateAllianceContributionView()
		UpdateAllianceLevel()
		InitData()
		InitView()
		Initialized = true
	end
	SetDonateTimes()
	InitShopGift()
	
	if IsHidePetFunction() == false and GetIsForAppStoreReview() == false then
		if IsShowAllianceNoneGift and IsInAllianceGift then
			MainWindow_RightPart_ShopGiftView:setHide(false)
		else
			MainWindow_RightPart_ShopGiftView:setHide(true)
		end
		if IsShowTreasureBowl == true then
			IsShowTreasureBowl = false
			UpdateTagSelectedStatus( TAG_GIT )
		else
			UpdateTagSelectedStatus( TAG_SHOP )
		end
		
	end
	StarRunTime()
	FlushTreasureBowlButtonStatus()
end 

PlayerInfo = nil
function UpdatePlayerInfo()
	PlayerInfo=nil
	PlayerInfo={}

	local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
	if jsonStr~=nil then
		PlayerInfo = json4lua_decode( jsonStr)
	end
end

function onHide()
	BuyCancel()
    thisGroup:ReleaseAllDynamicImage()
    EndRunTime()
end

function onLoad()
	GeneralInitialization()
	thisGroup:addListener("NetWork")
	thisGroup:addListener("DataCenter")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_REFRESH_DONATE_DATA, EVENT_REFRESH_DONATE_DATA )
	thisGroup:addListenerMsgRange(EVENT_ALLIANCE_LEVEL_UP, EVENT_ALLIANCE_LEVEL_UP )
	thisGroup:addListenerMsgRange(EVENT_CHANGE_ALLIANCE, EVENT_CHANGE_ALLIANCE )
	thisGroup:addListenerMsgRange( EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP, EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP )
	thisGroup:addListenerMsgRange( EVENT_GET_TREASURE_BOEW_REWARDS , EVENT_GET_TREASURE_BOEW_REWARDS )
	thisGroup:addListenerMsgRange( EVENT_REFRESH_TREASURE_BOEL_REDPOINT , EVENT_REFRESH_TREASURE_BOEL_REDPOINT )
	thisGroup:addListenerMsgRange( EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL, EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL )
	
	thisGroup:setHide( true )
	IsShowAllianceNoneGift = true
	IsInAllianceGift       = false
	MainWindow_RightPart_ShopGiftView:setHide(true)

	if IsHideAllianceGift() == true then
		MainWindow_RightPart_TagContainer_AllianceGiftView:setHide(true)
		if IsHidePetFunction() == true or GetIsForAppStoreReview() == true then
			MainWindow_RightPart_TagContainer_AllianceGit:setHide(true)
			MainWindow_RightPart_TagContainer_TagShop:setX(174)
		else
			MainWindow_RightPart_TagContainer_AllianceGit:setHide(false)
			MainWindow_RightPart_TagContainer_TagShop:setX(85)
			MainWindow_RightPart_TagContainer_AllianceGit:setX(224)
		end
	else
		MainWindow_RightPart_TagContainer_AllianceGiftView:setHide(false)
		SetAllianceShopGiftDetailInfo()
		if IsHidePetFunction() == true or GetIsForAppStoreReview() == true then
			MainWindow_RightPart_TagContainer_AllianceGit:setHide(true)
			MainWindow_RightPart_TagContainer_TagShop:setX(85)
			MainWindow_RightPart_TagContainer_AllianceGiftView:setX(224)
		else
			MainWindow_RightPart_TagContainer_AllianceGit:setHide(false)
			MainWindow_RightPart_TagContainer_TagShop:setX(35)
			MainWindow_RightPart_TagContainer_AllianceGiftView:setX(174)
		end
	end

	
	LoadTreasureBowlRuleText()
	initMultiLang()

	InitTreasureBowlXML()
	LoadTreasureBowlDataTable()
	InitTreasureBowlOnLoad()
end

function initMultiLang( )
	MainWindow_RightPart_TagContainer_TagShop_TagLabel:setText(GetMultiLang("ml_AllianceShopWindow&&alliance_shop"))
	MainWindow_RightPart_TagContainer_AllianceGiftView_TagLabel:setText(GetMultiLang("ml_AllianceShopWindow&&alliance_gift"))
	MainWindow_RightPart_TagContainer_AllianceGit_TagLabel:setText(GetMultiLang("ml_AllianceShopWindow&&TreasureBowl"))
	MainWindow_RightPart_AllianceGitView_RuleLabel:setText(GetMultiLang("ml_PVEBattleRankWindow&&rule_title"))
end

function SetAllianceShopGiftDetailInfo()
	local channelId = getChannel()
	local str = nil
	local str1 = nil
	if channelId == CHANNEL_APP_SGMY or channelId == CHANNEL_ANDROID_SGMY then
		XCLOG("～～～～～～～～～～～～～winPhone8")
		str = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM1").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM2").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM3")
		str1 = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo5").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM4")
		
	elseif channelId == CHANNEL_ANDROID_TWLZ  then
		str = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM1").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM5").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM3")
		str1 = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo5").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfoXM4")
	else
		str = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo1").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo2").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo3").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo4")
		str1 = GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo5").."\n"..GetMultiLang("ml_AllianceHallWindow&&giftDetailInfo6")
	end

	MainWindow_RightPart_PromotLabel_DetailPromot:rtClear()
	
	local rtHeight = MainWindow_RightPart_PromotLabel_DetailPromot:rtAppendText( str, FONT_TYPE, FONT_SIZE, "ff2f9629", "")
	MainWindow_RightPart_PromotLabel_DetailPromot:setSize(MainWindow_RightPart_PromotLabel_DetailPromot:getWidth(),rtHeight)

	MainWindow_RightPart_PromotLabel_DetailPromot1:rtClear()
	
	local rtHeight1 = MainWindow_RightPart_PromotLabel_DetailPromot1:rtAppendText(str1,FONT_TYPE,FONT_SIZE,"ff1fc9ac")
	MainWindow_RightPart_PromotLabel_DetailPromot1:setSize(MainWindow_RightPart_PromotLabel_DetailPromot1:getWidth(),rtHeight1)

	MainWindow_RightPart_PromotLabel_DetailPromot1:setY(rtHeight + 4)
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    AllianceNameTf = MainWindow_TitleView_AllianceNameTf
    AllianceLevelTf = MainWindow_TitleView_LevelTf
    AllianceContriTf = MainWindow_RightPart_ContributionView_DetailTf
    ShopItemListContainer = MainWindow_RightPart_ShopItemContainer
    ShopGiftListContainer = MainWindow_RightPart_ShopGiftContainer

    TagLabelShop = MainWindow_RightPart_TagContainer_TagShop_TagLabel
    TagLabelOther = MainWindow_RightPart_TagContainer_TagOther_TagLabel

    TreasureBowlBar = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_SlideBar

    --初始化购买面板
    CheckBuyNumView = MainWindow_CheckBuyNumView
    SlideItem = MainWindow_CheckBuyNumView_SlideItem
    SlideStripC = MainWindow_CheckBuyNumView_SlideStripC
    SlideStripL = MainWindow_CheckBuyNumView_SlideStripL
    SlideBgR = MainWindow_CheckBuyNumView_SlideBgR

    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    BuyNum = MainWindow_CheckBuyNumView_BuyNum
    CostNum = MainWindow_CheckBuyNumView_CostNum
    CostIcon = MainWindow_CheckBuyNumView_CostIcon
    CostNumX = CostNum:getX()

    MainWindow_CheckBuyNumView_Info1:setText( GetMultiLang( "ml_AllianceShopWindow&&info1"))
    MainWindow_CheckBuyNumView_BuyNumTitle:setText( GetMultiLang("ml_AllianceShopWindow&&buy_num_title") )
    MainWindow_CheckBuyNumView_CostNumTitle:setText( GetMultiLang("ml_AllianceShopWindow&&cost_num_title"))
    MainWindow_RightPart_TagContainer_TagShop:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_shop"))
    MainWindow_RightPart_TagContainer_AllianceGiftView:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_gift"))
	MainWindow_RightPart_TagContainer_AllianceGit:setText(GetMultiLang("ml_GeneralLang&&alliance_shop&&alliance_house"))


    OkLabel = MainWindow_CheckBuyNumView_OkLabel
    CancleLabel = MainWindow_CheckBuyNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckBuyNumView_MaxButtonLabel

    OkLabel:setText( GetMultiLang("ml_GeneralLang&&ok") )
    CancleLabel:setText( GetMultiLang("ml_GeneralLang&&cancle") )
    MaxButtonLabel:setText( GetMultiLang("ml_GeneralLang&&max") )
    MainWindow_RightPart_ShopGiftView_RewardDetailTf:setText(GetMultiLang("ml_AllianceShopWindow&&getAlliance_gift"))
    MainWindow_RightPart_AllianceGiftView_DetailClear:setText(GetMultiLang("ml_AllianceShopWindow&&alliance_clear_gift"))
    MainWindow_RightPart_PromotLabel_DetailPromot:rtClear()
	MainWindow_RightPart_PromotLabel_DetailPromot:rtAppendText(GetMultiLang("ml_AllianceShopWindow&&alliance_detail_text"), "Default-22", 22, "ffffffff")

	Daily_Shop_Gift_Donate = GetGlobalSettingsValueByKey( "dailyShopGiftDonate" )
	Daily_Shop_Gift_Get    = GetGlobalSettingsValueByKey( "dailyShopGiftGet" )
    TimerInitialization()
    UpdateShopGiftTitle()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

IsShowTreasureBowl = false
function onEvent(msgid, is)
   	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()

    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_CHANGE_ALLIANCE then
    	--更换帮派，下次显示时整体刷新
    	Initialized = false
   	elseif msgid == EVENT_REFRESH_DONATE_DATA then
   		--帮贡变化时，刷新当前拥有的帮贡
   		XCLOG( "AllianceShopWindow receive EVENT_REFRESH_DONATE_DATA")
   		UpdateAllianceContributionView()
   	elseif msgid == EVENT_ALLIANCE_LEVEL_UP then
   		--帮派等级变化时，刷新物品的解锁状态
   		XCLOG( "AllianceShopWindow receive EVENT_ALLIANCE_LEVEL_UP")
   		UpdateAllianceLevel()
   		UpdateAllShopItemViews()
   	elseif msgid == EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP then
   		--个人等级升级时，刷新物品的解锁状态
   		UpdatePlayerInfo()
   		UpdateAllShopItemViews()
   	elseif msgid == EVENT_GET_TREASURE_BOEW_REWARDS then
   		GetTreasureBowlRewards()
   	elseif msgid == EVENT_REFRESH_TREASURE_BOEL_REDPOINT then
   		XCLOG("EVENT_REFRESH_TREASURE_BOEL_REDPOINT")
   		RefreshRedPoint()
   	elseif msgid == EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL then
   		XCLOG("EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL")
   		IsShowTreasureBowl = true
   	elseif msgid==EVENT_GAME_LOG_OUT then	
   		ResetWindow()
	end
end

function InitData()
	InitSkillItemsData()
	--GetShopGiftData()
end

function InitView()
	InitShopItemListView()
	--初始状态下选中第一个
	if CurrentSelectedItemIndex==nil then
		CurrentSelectedItemIndex = 1
	end
end

--重置状态
function ResetWindow()
	Initialized = false
	thisGroup:setHide(true)
end

--  ***********************************************
--	帮派礼包
--  ***********************************************
ShopGiftDataTable    =  {}
ShopGiftListTable    =  {}

function InitShopGift()
	if IsHideAllianceGift() == true then
		MainWindow_RightPart_AllianceGiftView:setHide(true)
	else
		MainWindow_RightPart_AllianceGiftView:setHide(false)
		GetShopGiftData()
	end
end

function GetShopGiftData( )
	--sendBackEndRequest("Alliance.getPacks" , nil , nil)
	local requestData = {}
	requestData[1] = "Alliance.getPacks"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onGetShopGiftData", 1)
end

function onGetShopGiftData( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec--------1:"..ec)
    if ec == 0 then
    	local dataJson = is:readUTF8()
    	XCLOG("dataJson----1:"..dataJson)
    	local dataTable = json4lua_decode(dataJson)
    	ShopGiftDataTable = dataTable["packs"]
    	table.sort(ShopGiftDataTable , sortFunc)
    	XCLOG("ShopGiftDataTable----1:"..json4lua_encode(ShopGiftDataTable))

    	--礼包显示
		local len = #ShopGiftDataTable
		XCLOG("len_________1:"..len)
		InitShopGiftView( len )
    end
end
--排序
function sortFunc( a , b )
	return a.ts > b.ts
end

function InitShopGiftView( len )
	ShopGiftListContainer:deleteAllSubView()
	XCLOG("len:"..len)
	if len == 0 then
		IsShowAllianceNoneGift = true
	else
		IsShowAllianceNoneGift = false
	end
	if len < 10 then
		len = 10
	end
	local index = 1
	local x = 0
	local y = 0
	for i=1,len do
		if index > 2 then
			index = 1
			y = y + 125
			x = 0
		end
		local item = AddOneEmptyItemToGiftView(i , x , y)
		ShopGiftListTable[i] = item
		index = index + 1
		x = x + 272
	end
	ShopGiftListContainer:setSize(ShopGiftListContainer:getWidth(),ShopGiftListContainer:getHeight())
end

function AddOneEmptyItemToGiftView( index , x , y )
	local donateCount = SetDonateTime()
	
	local itemWidth = 269
	local itemHeight = 116
	local viewTable = {}
	local backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_unlock.png"
	local baseView = AddView( ShopGiftListContainer, tostring(index), x, y, itemWidth, itemHeight, false, false )
	AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, backgroundImageSrc )
	viewTable.baseView = baseView

	XCLOG("ShopGiftDataTable:"..json4lua_encode(ShopGiftDataTable[index]))
	if ShopGiftDataTable[index] ~= nil then
		local src = GetItemImageByID( 4226 )
		AddImageView(baseView, "giftIcon", 20, 20, 72, 72, false, false, false, src )
		local buttonTip = AddButtonView(baseView, "4226", 20, 20, 72, 72, "OnGetGiftIconPressed", nil, nil, nil, false, "", "", "",1)
		buttonTip:setDefaultClick(false)

		local countLab = AddLabelView(baseView, "content", 20, 20, 72, 25, AlignRight, "Default-20", 20, ffffffff, false, ShopGiftDataTable[index].count )
		viewTable.count = countLab
		AddLabelView(baseView, "content", 110, 20, 136, 25, AlignLeft, "Default-20", 20, "ffffffff", false, ShopGiftDataTable[index].name )
		AddLabelView(baseView, "content", 120, 20, 136, 25, AlignRight, "Default-20", 20, "ffffffff", false, "提供" )
		local getButton = AddButtonView(baseView, "button", 125, 55, 105, 43, "OnGetGiftButtonPressed", nil, nil, nil, false, "", "png/ui/generalButtons/lingqu_on.png", "png/ui/generalButtons/lingqu.png")
		viewTable.button = getButton
		local getLab = AddLabelView(baseView, "content", 125, 55, 105, 43, AlignCenter, "Default-22", 22, ffffffff, false, "领 取")
		getLab:setTouchEnable(0)
		getButton:setDefaultClick(false)

		XCLOG("donateCount:"..donateCount)
		XCLOG("AwardShopGiftCount:"..Daily_Shop_Gift_Get)

		--领取次数已超
		if CurrentGetShopGaftCount >= Daily_Shop_Gift_Get then
			SetButtonTouchEnable( getButton )
		end
		-- --捐献次数不足
		-- if donateCount < 5 then
		-- 	SetButtonTouchEnable( getButton )
		-- end
	end
	return viewTable
end

--不可领取
function SetButtonTouchEnable( button )
	button:setTouchEnable(0)
	button:setStateImage(0, "png/ui/generalButtons/lingqu.png")
	button:setStateImage(1, "png/ui/generalButtons/lingqu.png")
end

CurrentSelectIndex = 0
function OnGetGiftButtonPressed( self )
	local count = SetDonateTime()
	if count >= 5 then
		local index = tonumber(self:getSuper():getTag())
		CurrentSelectIndex = index
		XCLOG("OnGetGiftButtonPressed ---- index:"..index)

		--不可重复点击
		--ShopGiftListTable[index].button:setTouchEnable(0)

		local requestData = {}
		requestData[1] = "Alliance.drawPack"
		--local uid = GetPlayerUID()
		local uid = ShopGiftDataTable[index].uid
		requestData[2] = {uid,1}
		local requestDataJsonStr = json4lua_encode( requestData )
		XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
		sendBackEndRequest(thisGroup, requestDataJsonStr, "onShopGiftData", 1)
	else
		ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&bunenglingqu"),1.5)
	end
	
end

function OnGetGiftIconPressed( self )
	local itemId = 4226
	local iconURL = GetItemImageByID( itemId )
	XCLOG("iconURL.."..iconURL)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	XCLOG("name.."..name)
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	XCLOG("des.."..des)
	ShowToolTip( MainWindow, self, iconURL, name, des)
end

function onShopGiftData( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("ec--------1:"..ec)
    XCLOG( "onShopGiftData: " .. str )
	XCLOG( "onShopGiftData: ---1")
    if ec == 0 then
    	XCLOG( "onShopGiftData: ---2")
    	local shopGiftData = json4lua_decode(str)
    	local transData = {}
    	XCLOG("shopGiftData.rewards:"..json4lua_encode(shopGiftData.rewards))

    	for k,v in pairs(shopGiftData.rewards) do
    		XCLOG(k)
    		XCLOG(v)
    		transData[k] = {}
    		transData[k].id = k
    		transData[k].value = v
    		table.insert(transData , reward)
    	end
    	local levelRewardsJson = json4lua_encode(transData)
		local bos = ByteArrayOutputStream()
		bos:writeUTF8( levelRewardsJson )
		local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

		--刷新界面
		CurrentGetShopGaftCount = CurrentGetShopGaftCount + 1
		MainWindow_RightPart_AllianceGiftView_DetailGetCount:setText(GetMultiLang2("ml_AllianceShopWindow&&draw_gift_times",2,CurrentGetShopGaftCount,Daily_Shop_Gift_Get))
		if CurrentGetShopGaftCount >= Daily_Shop_Gift_Get then
			for k,v in pairs(ShopGiftListTable) do
				if v.button ~= nil then
					SetButtonTouchEnable(v.button)
				end
			end
		end

		ShopGiftDataTable[CurrentSelectIndex].count = ShopGiftDataTable[CurrentSelectIndex].count - 1
		ShopGiftListTable[CurrentSelectIndex].count:setText("X"..ShopGiftDataTable[CurrentSelectIndex].count )
		if ShopGiftDataTable[CurrentSelectIndex].count <= 0 then
			InitShopGift()
		end
    end
end

IsAwardDouble   = false         --双倍奖励
function SetDonateTime()
	local c1 = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&donate1Count")
	local c2 = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&donate2Count")
	local c3 = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&donate3Count")
	if c1 == nil then
		c1 = 0
	end

	if c2 == nil then
		c2 = 0
	end

	if c3 == nil then
		c3 = 0
	end

	local c4 = c2 + c3           -- 付费捐献次数
	local c5 = 3      -- 配置里达成领奖的次数
	if c4 >= c5 then
		IsAwardDouble = true
	else
		IsAwardDouble = false
	end
	local allCount = c1 + c2 + c3
	return allCount
end

CurrentGetShopGaftCount = 0
function UpdateShopGiftTitle( )
	local x = SetDonateTime()
	CurrentGetShopGaftCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliPackCount")
	MainWindow_RightPart_AllianceGiftView_DetailDonate:setText(GetMultiLang2("ml_AllianceShopWindow&&daily_subscriber",1,x))
	MainWindow_RightPart_AllianceGiftView_DetailGetCount:setText(GetMultiLang2("ml_AllianceShopWindow&&draw_gift_times",2,CurrentGetShopGaftCount,Daily_Shop_Gift_Get))
end

function SetDonateTimes( ... )
	local x = SetDonateTime()
	MainWindow_RightPart_AllianceGiftView_DetailDonate:setText(GetMultiLang2("ml_AllianceShopWindow&&daily_subscriber",1,x))
end

-- *************************************************
--  创建、刷新数据：帮贡、item数据
-- *************************************************

ShopItemInfos = nil
ShopItemIndexTable = nil
AllianceLevel = 0
SkillMaxLevel = 0
--初始化技能item列表的XML数据，进行排序
function InitSkillItemsData()
	XCLOG( "Enter InitSkillItemsData")
	--创建Skill的静态数据
	ShopItemInfos = nil 
	ShopItemInfos = {}
	ShopItemIndexTable = nil
	ShopItemIndexTable = {}
	UpdateAllianceLevel()

	local json = DataCenterGetUserArchiveObjectString( "alliance_shop" )
	XCLOG( "alliance_shop@@@@@ : " .. json )
	local info = json4lua_decode( json )
	for key, value in pairs(info) do
		XCLOG("OK ShOW "..value.itemId)
		if tonumber(value.itemId) == 3301 then
			local buyedCount = 0
			local json = DataCenterGetUserArchiveObjectString( "UserArchive&&item_shop&&buyedAlliItems&&3301")
			-- XCLOG("OK SHOW "..json)
			if json~=nil then
				buyedCount = json4lua_decode( json )
			end
			if value.countCap -  buyedCount > 0 then
				table.insert(ShopItemInfos, value)
			end
		else
			table.insert(ShopItemInfos, value)
		end
		
	end
	--对技能数据进行排序
	local sortFunc = function( a, b ) return a.sortId<b.sortId end
	table.sort( ShopItemInfos, sortFunc )

	--更新item的动态数据
	local length = #ShopItemInfos
	local tmpJson = nil
	local tmpItemId = nil
	local tmpIcon = nil
	for i=1, length do
		tmpItemId = ShopItemInfos[i].itemId
		ShopItemIndexTable[ tmpItemId ] = i		--建立item索引列表
		CombineItemBase( tmpItemId )
		UpdateSingleShopItemData( tmpItemId )
	end
end

--从item_base里取一些需要的属性出来
function CombineItemBase( itemId )
	local itemIndex = ShopItemIndexTable[itemId]
	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId )
	local info = json4lua_decode( json )
	ShopItemInfos[ itemIndex ].name = info.name
	ShopItemInfos[ itemIndex ].type = info.type
	ShopItemInfos[ itemIndex ].icon = info.icon
	ShopItemInfos[ itemIndex ].color = info.color
end

--更新item的动态数据
function UpdateSingleShopItemData( itemId )
	XCLOG( "Enter UpdateSingleShopItemData")
	-- local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&skills" .. tmpSkillId )
	local itemIndex = ShopItemIndexTable[itemId]

	ShopItemInfos[itemIndex].buyedTimesLeft = GetItemBuyTimesLeft(itemIndex)
end

-- *************************************************
--  控制帮派名、帮贡、学习按钮的显示
-- *************************************************

--刷新帮派名称
function UpdateAllianceName()
	XCLOG( "Enter UpdateAllianceName")
	AllianceNameTf:setText( GetAllianceName() )
end

--刷新拥有的帮贡数值显示
function UpdateAllianceContributionView()
	XCLOG( "Enter UpdateAllianceContributionView")
	AllianceContriTf:setText( GetMultiLang2("ml_AllianceShopWindow&&contribution_title", 2, GetCurrContriPoint(), GetTotalContriPoint() ) )
	-- AllianceContriTf:setText( "当前帮贡：" .. GetCurrContriPoint() .. " / " .. GetTotalContriPoint() )
end

-- *************************************************
--  创建、刷新技能item，描述
-- *************************************************
CurrentSelectedItemIndex = nil
TimesLeftTfViews = nil
ShopItemContentContainers = {}
ShopItemBackgroundImageViews = {}
--初始化技能列表
function InitShopItemListView()
	XCLOG( "Enter InitShopItemListView")
	TimesLeftTfViews = nil
	TimesLeftTfViews = {}
	ShopItemContentContainers = nil
	ShopItemContentContainers = {}
	ShopItemBackgroundImageViews = nil
	ShopItemBackgroundImageViews = {}

	local countPerRow = 2

	local startOffsetX = 0
	local currOffsetX = startOffsetX
	local currOffsetY = 0
	local itemWidth = 269
	local itemHeight = 116
	local gapX = 5
	local gapY = 8

	local length = #ShopItemInfos
	XCLOG( "ShopItemInfos length : " .. length)
	local rowCount = math.ceil( length/countPerRow )
	XCLOG( "rowCount : " .. rowCount)
	local i = 1
	for m=1, rowCount do
		for n=1,countPerRow do
			AddShopItemToList( i, currOffsetX, currOffsetY, itemWidth, itemHeight )
			currOffsetX = currOffsetX + itemWidth + gapX
			XCLOG( "n : " .. n )
			XCLOG( "i : " .. i )
			XCLOG( "currOffsetX : " .. currOffsetX )
			XCLOG( "currOffsetY : " .. currOffsetY )
			i = i + 1
			if i>length then
				ShopItemListContainer:setSize( ShopItemListContainer:getWidth(), ShopItemListContainer:getHeight() )
				return
			end
		end
		XCLOG( "m : " .. m )
		currOffsetX = startOffsetX
		currOffsetY = currOffsetY + itemHeight + gapY
	end
end

--添加单个技能item
function AddShopItemToList( index, offsetX, offsetY, itemWidth, itemHeight )
	XCLOG( "Enter AddShopItemToList index : " .. index)
	local itemImageWidth = 72
	local itemImageHeight = 72
	local shopItemInfo = ShopItemInfos[index]

	local nameFontColor = GetFontColorByQuality( shopItemInfo.color )
	local backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_unlock.png"
	local baseView = AddView( ShopItemListContainer, tostring(index), offsetX, offsetY, itemWidth, itemHeight, false, false )
	local BGImageView = AddImageView( baseView, "background", 0, 0, itemWidth, itemHeight, false, false, false, backgroundImageSrc )
	local itemImage = AddImageView( baseView, "itemImage", 20, 20, itemImageWidth, itemImageHeight, false, false, false,  ITEM_TYPE_TO_RES_PATH[shopItemInfo.type] .. shopItemInfo.icon )
	local itemNameTf = AddLabelView( baseView, "itemName", 115, 20, 120, 25, AlignLeft, "Default-22", 22, nameFontColor, false, shopItemInfo.name )
	local timesLeftTf = AddLabelView( baseView, "timesLeft", 22, 22, 75, 25, AlignRight, "Default-22", 22, FONT_COLOR_WHITE, false, shopItemInfo.buyedTimesLeft )
	--创建按钮显示部分
	local contentContainer = AddView( baseView, "contentContainer", 115, 52, 136, 48, false, false )
	
	
	XCLOG( "Enter AddShopItemToList 1")
	local button = AddButtonView( baseView, "button", 0, 0, itemWidth, itemHeight, "OnItemSelectedButtonPressed", "", 10, ffffffff, false)
	button:setDefaultClick(false)

	TimesLeftTfViews[index] = timesLeftTf
	ShopItemContentContainers[ index ] = contentContainer
	ShopItemBackgroundImageViews[ index ] = BGImageView

	UpdateShopItemTimesLeft( index )
	UpdateShopItemContentView( index, false )
end

--刷新单个物品的显示
function UpdateSingleShopItemView( index )
	local shopItemInfo = ShopItemInfos[index]
	UpdateShopItemTimesLeft( index )
	UpdateShopItemContentView( index, true )
end

function UpdateShopItemTimesLeft( index )
	local shopItemInfo = ShopItemInfos[index]
	local timesLeftTf = TimesLeftTfViews[index]
	if shopItemInfo.buyedTimesLeft<=0 then
		timesLeftTf:setHide(true)
	else
		timesLeftTf:setHide(false)
		timesLeftTf:setText( shopItemInfo.buyedTimesLeft )
	end
end

--刷新购买按钮位置的显示信息
function UpdateShopItemContentView( index, deleteAll )
	XCLOG( "Enter UpdateShopItemContentView")
	local shopItemInfo = ShopItemInfos[index]
	local container = ShopItemContentContainers[index]
	if deleteAll==true then
		container:deleteAllSubView()
	end
	local content = shopItemInfo.point
	local contentTfColor = FONT_COLOR_TOOTH_WHITE
	local contentFontType = "Default-24"
	local contentBackground = nil
	local contriIcon = nil
	local contentTf = nil
	XCLOG( "requireLevel : " .. shopItemInfo.requireLevel )
	XCLOG( "player level : " .. PlayerInfo.level )
	if shopItemInfo.unlockLevel>AllianceLevel then
		XCLOG( "alliance_level_not_enough")
		--帮派等级不够
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_lock.png"
		content = GetMultiLang2( "ml_AllianceShopWindow&&alliance_level_not_enough", 1, shopItemInfo.unlockLevel )
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_24"
		
		AddLabelView( container, "content", 5, 11, 120, 25, AlignRight, contentFontType, 24, contentTfColor, false, content )

	elseif tonumber(shopItemInfo.requireLevel)>tonumber(PlayerInfo.level) then
		--用户等级不足
		XCLOG( "player_level_not_enough")
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_lock.png"
		content = GetMultiLang2( "ml_AllianceShopWindow&&player_level_not_enough", 1, shopItemInfo.requireLevel )
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_24"
		
		AddLabelView( container, "content", 5, 11, 120, 25, AlignRight, contentFontType, 24, contentTfColor, false, content )

	elseif shopItemInfo.buyedTimesLeft==0 then
		XCLOG( "buy times left is 0" )
		--达到购买上限
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_sold_out.png"
		contentTfColor = FONT_COLOR_BROWN
		contentFontType = "Default_22"
		if shopItemInfo.countCap>0 then
			--达到总购买上限
			content = GetMultiLang( "ml_AllianceShopWindow&&sold_out")	
		elseif shopItemInfo.dailyCountCap>0 then
			--达到今天购买上限
			content = GetMultiLang( "ml_AllianceShopWindow&&sold_out_today")
		end
		contentBackground = AddImageView( container, "contentBackground", 0, 0, 136, 48, false, false, false,  "png/ui/generalButtons/gang_small_btn.png" )
		AddLabelView(container, "content", 0, 11, 136, 25, AlignCenter, contentFontType, 22, contentTfColor, false, content )
	else
		XCLOG( "available to buy ")
		backgroundImageSrc = "png/ui/windows/AllianceShopWindow/item_background_unlock.png"
		contentBackground = AddImageView( container, "contentBackground", 0, 0, 136, 48, false, false, false,  "png/ui/generalButtons/gang_small_btn.png" )
		contriIcon = AddImageView( container, "contentBackground", 10, 1, 41, 47, false, false, false,  "png/ui/windows/AllianceLearnSkillWindow/icon_contribution_small.png" )
		AddLabelView(container, "content", 68, 11, 60, 25, AlignLeft, contentFontType, 24, contentTfColor, false, content )
	end
	thisGroup:RetainImage( backgroundImageSrc )
	ShopItemBackgroundImageViews[index]:setImage( backgroundImageSrc )
end

--刷新所有item的显示，一般在帮派等级变化时调用
function UpdateAllShopItemViews()
	if ShopItemInfos==nil then
		return
	end
	local length = #ShopItemInfos
	for i=1,length do
		UpdateSingleShopItemView(i)
	end
end
-- *************************************************
--  item点击事件处理
-- *************************************************

function OnItemSelectedButtonPressed( self )
	XCLOG( "Enter OnItemSelectedButtonPressed")
	XCLOG( "CurrentSelectedItemIndex : " .. CurrentSelectedItemIndex )

	local parent = self:getSuper()
	CurrentSelectedItemIndex = tonumber( parent:getTag() )
	XCLOG( "CurrentSelectedItemIndex AFTER : " .. CurrentSelectedItemIndex )
	ShowBuyItemPanel()
end

function ShowBuyItemPanel(  )

    local shopItem = ShopItemInfos[CurrentSelectedItemIndex]
    XCLOG( "CurrentSelectedItemIndex : " .. CurrentSelectedItemIndex )
    XCLOG( "buyedTimesLeft : " .. shopItem.buyedTimesLeft )

    if AllianceLevel<shopItem.unlockLevel then
    	--帮派等级不足
    	ShowFloatMessage( GetMultiLang2( "ml_AllianceShopWindow&&alliance_level_not_enough", 1, tostring(shopItem.unlockLevel) ))
    	return
    elseif shopItem.requireLevel>PlayerInfo.level then
    	--个人等级不足
    	ShowFloatMessage( GetMultiLang2( "ml_AllianceShopWindow&&player_level_not_enough_tip", 1, tostring(shopItem.requireLevel) ))
    	return
    elseif shopItem.buyedTimesLeft==0 then
    	--购买次数不足
    	if shopItem.countCap>0 then
    		--总购买次数不足
    		ShowFloatMessage( GetMultiLang("ml_AllianceShopWindow&&sold_out") )
    		do return end
    	elseif shopItem.dailyCountCap>0 then
    		--每日购买次数不足
    		ShowFloatMessage( GetMultiLang("ml_AllianceShopWindow&&sold_out_today") )
    		do return end
    	end
    end

	CurItemCost = shopItem.point
	
    XCLOG("OnBuyBtnClick  1")

    if shopItem.buyedTimesLeft==-1 then
    	CurItemMaxNum = 10
	else
		CurItemMaxNum = shopItem.buyedTimesLeft
    end
    
    XCLOG( "CurItemMaxNum : " .. CurItemMaxNum)

	MainWindow_CheckBuyNumView:setHide(false)
	UpdateSpeedValue(SlideStripMinX)
end


function OnSlideSpeedValueSlider(button, value, startX)
    XCLOG("value ... " .. value)
    XCLOG("startX ... " .. startX)

    if (startX <= SlideItemX-640 or startX >= (SlideItemX + SlideItemW) + 640) then
        return
    end

    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end


    if tmpValue2 < SlideStripMinX + 45 then
        tmpValue2 = SlideStripMinX + 45

    elseif tmpValue2 > SlideStripMaxX + 45 then
        tmpValue2 = SlideStripMaxX + 45
    end


    UpdateSpeedValue(tmpValue2 - 45)
end

function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)

    local curW = value - SlideStripCX
    XCLOG( "curW : " .. curW )
    CurBuyNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    BuyNum:setText(CurBuyNum)
    CostNum:setText(CurBuyNum * CurItemCost)

    local TextW = CostNum:checkLabelStrWidth(CurBuyNum * CurItemCost)
    local iconTargetX = CostNumX + TextW + 4
    CostIcon:setX(iconTargetX)

    SlideItemX = value
end

function GoToMaxNum( ... )
	XCLOG( "Enter GoToMaxNum")
	UpdateSpeedValue(SlideStripMaxX)
end

function BuyStart( ... )
    local shopItemInfo = ShopItemInfos[CurrentSelectedItemIndex]

    XCLOG( "BuyStart CurItemCost : " .. CurItemCost )
    XCLOG( "BuyStart CurBuyNum : " .. CurBuyNum )
    if (GetCurrContriPoint() < CurItemCost*CurBuyNum) then
    	--帮贡不足
        ShowMessage( MainWindow, "contri_not_enough", nil, GetMultiLang("ml_AllianceLearnSkillWindow&&contri_not_enough_to_upgrade_skill"), 
							nil, nil, OnContriNotEnoughCallback, nil, true )
        return
    end

    if (GetCanPushNum() <= 0) then
    	--背包已满
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_EquipmentWindow&&bagFull"), nil, nil, gotoBag, nil, false)
        return
    end

    local DataTable = {}
	DataTable[1] = "Alliance.buyItem"
	DataTable[2] = {shopItemInfo.itemId, CurBuyNum}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBuyItemComplete", 1)
end

--购买物品数据处理
function OnRequestBuyItemComplete( event, is )
	XCLOG( "Enter OnRequestLearnSkillComplete")
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	XCLOG( "OnRequestCompleteRewardComplete dataStr : " .. dataStr )
	
	if errorCode~=0 then
		if errorCode==102 then
			--不在帮派中
			ShowMessage( MainWindow, "kicked_out_tip", nil, GetMultiLang("ml_AllianceShopWindow&&kicked_out_tip"),"", "", OnKickedOutTipCloseCallback, nil, false )
		else
			ShowErrorCodeMessage( errorCode )
		end
		return
	end
	local dataInfo = json4lua_decode( dataStr )
	local shopItemInfo = ShopItemInfos[CurrentSelectedItemIndex]
	local contriCost = CurItemCost*CurBuyNum
	--设置新的数据
	DataCenterUpdateUserArchiveObject( "UserArchive&&item_shop", json4lua_encode(dataInfo.item_shop) )
	DataCenterUpdateUserArchiveObject( "UserArchive&&daily_count", json4lua_encode(dataInfo.daily_count) )
	DataCenterUpdateUserArchiveObject( "UserArchive&&user_alliance&&currPoint", json4lua_encode( ( GetCurrContriPoint()- contriCost) ) )

	--刷新显示
	UpdateSingleShopItemData( shopItemInfo.itemId )
	UpdateSingleShopItemView( CurrentSelectedItemIndex )
	UpdateAllianceContributionView()

	-- UpdateSingl()

	--提示购买成功
	ShowFloatMessage( GetMultiLang( "ml_AllianceShopWindow&&buy_success_tip"), 0.6)

	--关闭选数量面板
	BuyCancel()

	--通知帮派技能面板
	sendEvent( EVENT_REFRESH_DONATE_DATA, nil, "AllianceLearnSkillWindow" )
end

function BuyCancel( ... )
	CheckBuyNumView:setHide(true)
end

function OnContriNotEnoughCallback( ... )
	XCLOG( "Enter OnContriNotEnoughCallback")
	BuyCancel()
	sendEvent(EVENT_SHOW_ADD_CONTRIB_VIEW, nil, "AllianceTipWindow", true)
	-- showWindow( "" )
end

function OnKickedOutTipCloseCallback()
	sendEvent( EVENT_LEAVE_ALLIANCE, nil, "FairyLand" )
	sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView" )
	showWindow( "FairyLand", false, false )
end

function GetCanPushNum()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local bagItems = nil
    if (jsonStr == nil) then
        bagItems = {}
    else
        bagItems = json4lua_decode( jsonStr )
        if (bagItems == nil) then
            bagItems = {}
        end
    end

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment")
    local bagEquipments = nil
    if (jsonStr == nil) then
        bagEquipments ={}
    else
        bagEquipments = json4lua_decode( jsonStr )
        if (bagEquipments == nil) then
            bagEquipments = {}
        end
    end


    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    local playerInfo = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
    local bagCapacity = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
    local bagAddNumPreLevel = json4lua_decode( jsonStr )

    local bagMaxNum = bagCapacity.value + bagAddNumPreLevel.value * playerInfo.bagLevel
    local bagCurNum = 0
    for key, value in pairs (bagItems) do
        bagCurNum = bagCurNum + 1
    end

    XCLOG("bagCurItemNum __" .. bagCurNum)

    for key, value in pairs (bagEquipments) do
XCLOG("value.ownerId ___ " .. value.ownerId)
        if (value.ownerId == 0) then
            bagCurNum = bagCurNum + 1
        end
    end


    XCLOG("bagCurTotalNum __" .. bagCurNum)
    XCLOG("bagMaxNum __" .. bagMaxNum)

    local canPushNum = bagMaxNum - bagCurNum
    XCLOG("canPushNum __ " .. canPushNum)
    return canPushNum
end

-- *************************************************
--  标签页的点击处理
-- *************************************************

TAG_SKILL = "TagSkill"
TAG_OTHER = "TagOther"
TAG_GIT   = "AllianceGit"
TAG_ALLIANCE_GIFT = "AllianceGiftView"
TAG_SHOP  = "TagShop"

--初始化标签页上的文字
function InitTagButtonLabel( ... )
	TagLabelShop:setText( GetMultiLang("ml_AllianceLearnSkillWindow&&tag_label_skill"))
	TagLabelOther:setText( GetMultiLang("ml_AllianceLearnSkillWindow&&tag_label_not_open"))
end
--标签页点击事件
function OnTagSelectedButtonPressed( self )
	XCLOG( "Enter OnTagPressed")
	local parent = self:getSuper()
	local tagName = parent:getTag()
	if tagName==TAG_OTHER then
		ShowFloatMessage( GetMultiLang("ml_HeroManagerWindow&&willOpen"), 1 )
	else
		UpdateTagSelectedStatus( tagName )
	end
end

--todo 改变标签页的选中状态
function UpdateTagSelectedStatus( tagName )
	XCLOG( "Enter UpdateTagSelectedStatus")
	if tagName == TAG_SHOP then
		MainWindow_RightPart_AllianceGiftView:setHide(true)
		MainWindow_RightPart_AllianceGitView:setHide(true)
		MainWindow_RightPart_ContributionView:setHide(false)
		MainWindow_RightPart_TagContainer_TagShop_Selected:setHide(false)
		MainWindow_RightPart_TagContainer_TagShop_UnSelected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGiftView_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGiftView_UnSelected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGit_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGit_UnSelected:setHide(false)
		MainWindow_RightPart_PromotLabel:setHide(true)
		MainWindow_RightPart_ShopItemContainer:setHide(false)
		MainWindow_RightPart_ShopGiftContainer:setHide(true)
		MainWindow_RightPart_ShopGitContainer:setHide(true)
		MainWindow_RightPart_ShopGiftView:setHide(true)
		MainWindow_RightPart_bowlBG:setHide(true)
		MainWindow_RightPart_TopCuttingLine:setHide(false)
		MainWindow_RightPart_BottomCuttingLine:setHide(false)
		IsInAllianceGift = false
		HideScrollingTip()
	elseif tagName == TAG_ALLIANCE_GIFT then
		MainWindow_RightPart_AllianceGiftView:setHide(false)
		MainWindow_RightPart_ContributionView:setHide(true)
		MainWindow_RightPart_AllianceGitView:setHide(true)
		MainWindow_RightPart_TagContainer_TagShop_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_TagShop_UnSelected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGiftView_Selected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGiftView_UnSelected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGit_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGit_UnSelected:setHide(false)
		MainWindow_RightPart_PromotLabel:setHide(false)
		MainWindow_RightPart_ShopItemContainer:setHide(true)
		MainWindow_RightPart_ShopGitContainer:setHide(true)
		MainWindow_RightPart_ShopGiftContainer:setHide(false)
		MainWindow_RightPart_bowlBG:setHide(true)
		MainWindow_RightPart_TopCuttingLine:setHide(false)
		MainWindow_RightPart_BottomCuttingLine:setHide(false)
		IsInAllianceGift = true
		HideScrollingTip()
		if IsInAllianceGift and IsShowAllianceNoneGift then
			MainWindow_RightPart_ShopGiftView:setHide(false)
		end
	elseif tagName == TAG_GIT then
		MainWindow_RightPart_AllianceGiftView:setHide(true)
		MainWindow_RightPart_ContributionView:setHide(true)
		MainWindow_RightPart_AllianceGitView:setHide(false)
		MainWindow_RightPart_TagContainer_TagShop_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_TagShop_UnSelected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGiftView_Selected:setHide(true)
		MainWindow_RightPart_TagContainer_AllianceGiftView_UnSelected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGit_Selected:setHide(false)
		MainWindow_RightPart_TagContainer_AllianceGit_UnSelected:setHide(true)
		MainWindow_RightPart_PromotLabel:setHide(true)
		MainWindow_RightPart_ShopItemContainer:setHide(true)
		MainWindow_RightPart_ShopGiftContainer:setHide(true)
		MainWindow_RightPart_ShopGitContainer:setHide(false)
		MainWindow_RightPart_ShopGiftView:setHide(true)
		MainWindow_RightPart_bowlBG:setHide(false)
		MainWindow_RightPart_TopCuttingLine:setHide(true)
		MainWindow_RightPart_BottomCuttingLine:setHide(true)

		ShowScrollingTip(GetMultiLang("ml_AllianceShopWindow&&ScorllInfo"),SCROLLING_TIP_WINDOW)
	end		
end
-- *************************************************
--  工具型方法
-- *************************************************
function showWindow( windowName , showBlackScreen, addToStack )
	XCLOG( "Enter showWindow")
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( addToStack )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--获取帮派名称
function GetAllianceName()
	XCLOG( "Enter GetAllianceName")
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info&&name" )
	local name = "帮派名称"
	if json~=nil then
		name = json4lua_decode( json )
	end
	return name
end

--刷新帮派等级
function UpdateAllianceLevel()
	XCLOG( "Enter UpdateAllianceLevel")
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info&&xp" )
	local xp  = 0
	if json~=nil then
		xp = json4lua_decode( json )
	end
	AllianceLevel = GetAllianceLevelCapacityByXp( xp )
	AllianceLevelTf:setText( tostring(AllianceLevel) )
end

--获取当前剩余帮贡
function GetCurrContriPoint( ... )
	XCLOG( "Enter GetCurrContriPoint")
	local  currPoint = 0
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&currPoint")
	if json~=nil then
		currPoint = json4lua_decode( json )
	end
	XCLOG( "currPoint : " .. currPoint )
	return currPoint
end

--获取总帮贡
function GetTotalContriPoint( ... )
	XCLOG( "Enter GetTotalContriPoint")
	local  totalPoint = 0
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&totalPoint")
	if json~=nil then
		totalPoint = json4lua_decode( json )
	end
	return totalPoint
end

--获取物品可以购买的数量
function GetItemBuyTimesLeft( itemIndex )
	XCLOG( "Enter GetItemBuyTimesLeft")
	local itemInfo = ShopItemInfos[itemIndex]
	local timesLeft = -1 	--代表没有限制
	local json = nil
	XCLOG( "GetItemBuyTimesLeft itemId : " .. itemInfo.itemId)
	local buyedCount = 0
	if itemInfo.dailyCountCap>0 then
		local key = "UserArchive&&daily_count&&buyedAlliItems&&" .. itemInfo.itemId
		json = DataCenterGetUserArchiveObjectString( key )
		-- XCLOG( "dailyCap buyedTimes : " .. json )
		if json~=nil then
			buyedCount = json4lua_decode( json )
		end
		timesLeft = itemInfo.dailyCountCap - buyedCount
	elseif itemInfo.countCap>0 then
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&item_shop&&buyedAlliItems&&" .. itemInfo.itemId )
		-- XCLOG( "countCap buyedTimes : " .. json )
		if json~=nil then
			buyedCount = json4lua_decode( json )
		end
		timesLeft = itemInfo.countCap - buyedCount
	end
	XCLOG( "times left : " .. timesLeft )
	return	timesLeft
end

function ChangeUIMainViewBG( type )
	local bos = ByteArrayOutputStream()
    bos:writeInt( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end
-- *************************************************
-- 其他点击事件处理
-- *************************************************

--返回上一个面板
function OnGoBackButtonPressed( self )
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnHideRewardsButtonPress( ... )
	MainWindow_TreasureBowlRewardsView:setHide(true)
end

function TreasureBowlRuleButtonPressed( self )
	XCLOG("TreasureBowlRuleButtonPressed")
	MainWindow_TreasureBowlRuleView:setHide(false)
end

DonateSilverId = nil
CurrAlliancePoint = 0
function OnInputCoinButtonPressed( self )
	XCLOG("OnInputCoinButtonPressed..."..self:getTag())
	local tag = self:getTag()
	DonateSilverId = tag
	local silver = GetDataFromDataCenterByKey("alliance_treasure_donate&&"..tag.."&&silver")
	local playerSilver = PlayerInfo.silver

	XCLOG("silver"..silver)
	XCLOG("playerSilver"..playerSilver)
	if silver > playerSilver then
		ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&silverNotEnough"), nil, nil, nil, nil, false)
        return
	else
		local DataTable = {}
		DataTable[1] = "Alliance.treasureDonate"
		DataTable[2] = {tag}
		local paraTableJsonStr = json4lua_encode( DataTable )
		XCLOG("////"..tostring(GetCurrContriPoint()))

		CurrAlliancePoint = tonumber(GetDataFromDataCenterByKey("alliance_treasure_donate&&"..tag.."&&point")) + GetCurrContriPoint()
		XCLOG("====="..CurrAlliancePoint)
		sendBackEndRequest(thisGroup, paraTableJsonStr, "OnTreasureDonateCallEnd", 1)
	end
	
end

function OnTreasureDonateCallEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnTreasureDonateCallEnd  str : " .. tostring(str) )
    if (ec == 0) then
    	local data = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure")
    	if data == nil then
    		data = {}
    	end
    	data.silver = GetDataFromDataCenterByKey("alliance_treasure_donate&&"..DonateSilverId.."&&silver")
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance&&currPoint", json4lua_encode(CurrAlliancePoint))
    	CurrAlliancePoint = 0
    	UpdateAllianceContributionView()
       	FlushTreasureBowlButtonStatus()
    else
       	ShowErrorCodeMessage(ec)
    end
end

CurrentSelectBox = nil
function OnBoxButtonPressed( self )
	local tag = self:getTag()
	XCLOG("CurrentSelectBox..."..tag)
	CurrentSelectBox = tag
	ShowRewards( tag )
end


function OnCloseButtonPressed( self )
	MainWindow_TreasureBowlRuleView:setHide(true)
end

function LoadTreasureBowlRuleText( ... )
	DetailInfo = MainWindow_TreasureBowlRuleView_DetailInfo
	local str1 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRuleTitie")
	local str2 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRuleInfo")
	local str3 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRule1")
	local str4 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRule2")
	local str5 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRule3")
	local str6 = GetMultiLang("ml_AllianceShopWindow&&TreasureBowlRule4")
	MainWindow_TreasureBowlRuleView_TitleLabel:setText(str1)

	DetailInfo:rtClear()
	DetailInfo:rtAppendText(str2, FONT_TYPE, FONT_SIZE, FONT_COLOR_YELLOW, "")
	DetailInfo:rtAppendText("\n\n"..str3, FONT_TYPE, FONT_SIZE, "ffffffff", "")
	DetailInfo:rtAppendText("\n\n"..str4, FONT_TYPE, FONT_SIZE, "ffffffff", "")
	DetailInfo:rtAppendText("\n\n"..str5, FONT_TYPE, FONT_SIZE, "ffffffff", "")
	local rtHeight = DetailInfo:rtAppendText("\n\n"..str6, FONT_TYPE, FONT_SIZE, "ffffffff", "")
	DetailInfo:setSize(DetailInfo:getWidth(),rtHeight)
end

function InitTreasureBowlXML()
	InputCoinTable = {}
    InputCoinTable["1"] = {}
    InputCoinTable["1"].btnLabel = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_btnText1
    InputCoinTable["1"].btn = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_1
    InputCoinTable["1"].info = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_infoText1

    InputCoinTable["2"] = {}
    InputCoinTable["2"].btnLabel = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_btnText2
    InputCoinTable["2"].btn = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_2
    InputCoinTable["2"].info = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_infoText2

    InputCoinTable["3"] = {}
    InputCoinTable["3"].btnLabel = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_btnText3
    InputCoinTable["3"].btn = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_3
    InputCoinTable["3"].info = MainWindow_RightPart_ShopGitContainer_ButtonViewContainer_infoText3

    TerasureBoxTable = {}
    TerasureBoxTable["1"] = {}
    TerasureBoxTable["1"].on = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOn1
    TerasureBoxTable["1"].off = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOff1
    TerasureBoxTable["1"].info = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_infoText1
    TerasureBoxTable["1"].btn = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_1
    TerasureBoxTable["1"].partical = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_particalView1

    TerasureBoxTable["2"] = {}
    TerasureBoxTable["2"].on = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOn2
    TerasureBoxTable["2"].off = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOff2
    TerasureBoxTable["2"].info = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_infoText2
    TerasureBoxTable["2"].btn = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_2
    TerasureBoxTable["2"].partical = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_particalView2

    TerasureBoxTable["3"] = {}
    TerasureBoxTable["3"].on = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOn3
    TerasureBoxTable["3"].off = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOff3
    TerasureBoxTable["3"].info = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_infoText3
    TerasureBoxTable["3"].btn = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_3
    TerasureBoxTable["3"].partical = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_particalView3

    TerasureBoxTable["4"] = {}
    TerasureBoxTable["4"].on = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOn4
    TerasureBoxTable["4"].off = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_BoxOff4
    TerasureBoxTable["4"].info = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_infoText4
    TerasureBoxTable["4"].btn = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_4
    TerasureBoxTable["4"].partical = MainWindow_RightPart_ShopGitContainer_BoxViewContainer_particalView4

    for k,v in pairs(TerasureBoxTable) do
    	v.partical:deleteAllSubView()
		local bgPartical = v.partical:addControl("ParticleView")
		bgPartical:setTag("pv")
		bgPartical:setPosition(30, 32)
		bgPartical:setParticleAciton("UI-baoxiang01")
		bgPartical:setParticleLoop(-1)
    end
end

function LoadTreasureBowlDataTable( ... )
	InputCoinData = GetDataFromDataCenterByKey("alliance_treasure_donate")
	if InputCoinData == nil then
		InputCoinData = {}
	end
	TerasureBoxData = GetDataFromDataCenterByKey("alliance_treasure_reward")
	if TerasureBoxData == nil then
		TerasureBoxData = {}
	end
end

function InitTreasureBowlOnLoad( ... )
	for k,v in pairs(TerasureBoxTable) do
		XCLOG("....."..tostring(json4lua_encode(TerasureBoxData[k].info)))
		v.info:setText(GetMultiLang2("ml_AllianceShopWindow&&Coin",1,TerasureBoxData[k].info))
		v.btn:setTag(json4lua_encode(TerasureBoxData[k].id))
	end

	for k,v in pairs(InputCoinTable) do
		XCLOG("....."..tostring(json4lua_encode(InputCoinData[k])))
		v.btnLabel:setText(GetMultiLang2("ml_AllianceShopWindow&&InputCoin",1,InputCoinData[k].info))
		v.info:setText(GetMultiLang2("ml_AllianceShopWindow&&GetContribution",1,InputCoinData[k].point))
	end
end

function FlushTreasureBowlButtonStatus()
	local allianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
	local DataTable = {}
    DataTable[1] = "Alliance.getAllianceInfo"
    DataTable[2] = {allianceId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceDetailDataEnd", 1)
end

BoxCountGot                = 0
TreasureBowlBarPosX        = 24
TreasureBowlBarLength      = {}
TreasureBowlBarLength[1] = 80
TreasureBowlBarLength[2] = 125
TreasureBowlBarLength[3] = 125
TreasureBowlBarLength[4] = 125
TreasureBowlBarLength[5] = 80
function GetAllianceDetailDataEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "GetAllianceDetailDataEnd  str : " .. str )
    BoxCountGot = 0
    if (ec == 0) then
    	local allianceData = json4lua_decode(str)
       	local memberCount = #(allianceData.members)
       	local treasureData = allianceData.treasure
       	-- DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance&&treasure", json4lua_encode(treasureData))
       	-- local treasurePersonalData = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure")
       	local treasurePersonalData = allianceData.myInfo.treasure
       	if treasurePersonalData == nil then
       		treasurePersonalData = {}
       	end
       	XCLOG("treasurePersonalData...."..json4lua_encode(treasurePersonalData))

       	--参与人数
       	MainWindow_RightPart_AllianceGitView_InputSliveryCount:setText(GetMultiLang2("ml_AllianceShopWindow&&JoinPersonCount",2,treasureData.count,memberCount))

       	--宝箱按钮
       	XCLOG("BoxCountGot..."..BoxCountGot)
       	for k,v in pairs(TerasureBoxTable) do
       		v.partical:setHide(false)
       		v.on:setHide(false)
       		if treasureData.sum >= TerasureBoxData[k].requireSilver then
       			BoxCountGot = BoxCountGot + 1
       			XCLOG("BoxCountGot..."..BoxCountGot)
       			if treasurePersonalData.rewards == nil or treasurePersonalData.rewards == {} then
       				v.partical:setHide(false)
       				v.on:setHide(false)
       			else
       				for key,value in pairs(treasurePersonalData.rewards) do
       					if value == k then
       						BoxCountGot = BoxCountGot - 1
       						XCLOG("BoxCountGot..."..BoxCountGot)
       						v.partical:setHide(true)
       						v.on:setHide(true)
       					end
       				end
       			end
       		else
       			--未达到领取条件
       			v.partical:setHide(true)
       			v.on:setHide(true)
       		end
       	end
       	
   		XCLOG("BoxCountGot...."..BoxCountGot)
   		local bos = ByteArrayOutputStream()
		bos:writeInt( BoxCountGot )
		local bis = OutputStreamToInputStream( bos )
   		sendEvent(EVENT_GET_TREASURE_BOEW_BOX_COUNT, bis, "Dock", true)

       	--银币投入
       	for k,v in pairs(InputCoinTable) do
       		XCLOG("InputCoinTable..." .. treasurePersonalData.silver)
       		if treasurePersonalData.silver == nil or treasurePersonalData.silver <= 0 then
       			v.btn:setHide(false)
       		else
       			v.btn:setHide(true)
       		end
       	end

       	--进度条
       	local barLength = 0
       	local preTag = nil
       	local preKey = "1"
       	local terasureBoxData = ObjectToArray( TerasureBoxData )
       	table.sort( terasureBoxData, sortfunction )
       	for k,v in pairs(terasureBoxData) do
       		if treasurePersonalData == nil or treasurePersonalData == {} then
       			barLength = 0
       			TreasureBowlBar:setSizesetSize(barLength,TreasureBowlBar:getHeight())
       			TreasureBowlBar:setX(TreasureBowlBarPosX)
       			XCLOG("barLength1..."..barLength)
       			return
       		else
				if treasureData.sum >= v.requireSilver then
					barLength = barLength + TreasureBowlBarLength[k]
					preTag = v
					preKey = k
       			else
       				if preTag == nil then
       					XCLOG("TreasureBowlBarLength[k].."..TreasureBowlBarLength[k])
       					XCLOG("treasureData.sum.."..treasureData.sum)
       					XCLOG("v.silver.."..v.requireSilver)
       					barLength = barLength + ( TreasureBowlBarLength[k] * treasureData.sum ) / v.requireSilver
		   				TreasureBowlBar:setSize(barLength,TreasureBowlBar:getHeight())
		   				TreasureBowlBar:setX(TreasureBowlBarPosX)
		   				XCLOG("barLength2..."..barLength)
		   				return
       				else
       					XCLOG("TreasureBowlBarLength[k].."..TreasureBowlBarLength[k])
       					XCLOG("treasureData.sum.."..treasureData.sum)
       					XCLOG("v.silver.."..v.requireSilver)
						barLength = barLength + ( TreasureBowlBarLength[k] * (treasureData.sum - preTag.requireSilver) ) / (v.requireSilver - preTag.requireSilver)
		   				TreasureBowlBar:setSize(barLength,TreasureBowlBar:getHeight())
		   				TreasureBowlBar:setX(TreasureBowlBarPosX)
		   				XCLOG("barLength3..."..barLength)
		   				return
       				end
       			end
       		end
       	end
    else
       ShowErrorCodeMessage(ec)
    end
end

function RefreshRedPoint( ... )
	local allianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
	if allianceId == 0 then
		return
	end
	local DataTable = {}
    DataTable[1] = "Alliance.getAllianceInfo"
    DataTable[2] = {allianceId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "RefreshRedPointEnd", 1)
end

function RefreshRedPointEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "RefreshRedPointEnd  str : " .. str )
    local treasurePersonalData = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure")
   	if treasurePersonalData == nil then
   		treasurePersonalData = {}
   	end
   	local treasureData = json4lua_decode(str).treasure
    BoxCountGot = 0
    if (ec == 0) then
    	--宝箱按钮
       	for k = 1,4 do
       		k = tostring(k)
       		if treasureData.sum >= TerasureBoxData[k].requireSilver then
       			if treasurePersonalData.rewards == nil or treasurePersonalData.rewards == {} then
       				BoxCountGot = BoxCountGot + 1
       			else
       				BoxCountGot = BoxCountGot + 1
       				for key,value in pairs(treasurePersonalData.rewards) do
       					if value == k then
       						BoxCountGot = BoxCountGot - 1
       					end
       				end
       			end
       		end
       	end
       	
       	if BoxCountGot > 0 then
       		XCLOG("BoxCountGot...."..BoxCountGot)
       		local bos = ByteArrayOutputStream()
			bos:writeInt( BoxCountGot )
			local bis = OutputStreamToInputStream( bos )
       		sendEvent(EVENT_GET_TREASURE_BOEW_BOX_COUNT, bis, "Dock", true)
       	end
    end
end

function ObjectToArray( object )
	local array = {}
	for k,v in pairs(object) do
		table.insert(array,v)
	end
	return array
end

function sortfunction( a , b )
	return a.requireSilver < b.requireSilver
end

RunTimeFlag = nil
CurrentTimeToFive = 0
function StarRunTime()
	if RunTimeFlag == nil then
		local currentTime = DataCenterGetServerTime()
		local currentZeroTime = getCustomizedDayStartTimeStampUTC8(currentTime)
		CurrentTimeToFive = currentZeroTime + 29*3600 - currentTime
		RunTimeFlag = thisGroup:StoneTimerRegisterCallBack("RunTimeData",1.0,true)
    	StoneTimerEnableTimer(RunTimeFlag)
    end
end

function EndRunTime()
	if RunTimeFlag ~= nil then
		StoneTimerDisableTimer(RunTimeFlag)
		RunTimeFlag = nil
	end
end

function RunTimeData()
	local str = FormatDuration( CurrentTimeToFive )
	XCLOG(CurrentTimeToFive)
	XCLOG(str)
	MainWindow_RightPart_AllianceGitView_LeaveTimeText:setText(GetMultiLang2("ml_AllianceShopWindow&&LeaveTime",1,str))
	CurrentTimeToFive = CurrentTimeToFive - 1
end

function ShowRewards( rewardsStr )
	--MainWindow_TreasureBowlRewardsView:setHide( false )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( rewardsStr )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_TREASURE_BOWL_REWARD, bis, "DailyTaskTipWindow", true)
end

function SortBySortId( array )
	table.sort(array,sortByItemSortId)
end

function sortByItemSortId( a , b )
	local sort1 = GetDataFromDataCenterByKey("item_base&&"..a.id.."&&sortId")
	local sort2 = GetDataFromDataCenterByKey("item_base&&"..b.id.."&&sortId")
	return sort1 > sort2
end

function GetTreasureBowlRewards()
	local DataTable = {}
	DataTable[1] = "Alliance.treasureReward"
	DataTable[2] = {CurrentSelectBox}
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnTreasureRewardCallEnd", 1)
end

function OnTreasureRewardCallEnd( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "OnTreasureDonateCallEnd  str : " .. tostring(str) )
    if (ec == 0) then
    	local data = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&treasure")
    	if data == nil then
    		data = {}
    	end
    	if data.rewards == nil then
    		data.rewards = {}
    	end
    	XCLOG("CurrentSelectBox.."..CurrentSelectBox)
    	XCLOG("rewards..1"..json4lua_encode(data.rewards))
    	table.insert(data.rewards , CurrentSelectBox)
    	XCLOG("rewards..2"..json4lua_encode(data.rewards))
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance&&treasure", json4lua_encode(data))
    	FlushTreasureBowlButtonStatus()
 	else
       	ShowErrorCodeMessage(ec)
    end
end




