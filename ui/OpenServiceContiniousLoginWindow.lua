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
ContiniousLoginWordSrcs = {}
ContiniousLoginWordSrcs[1] = "png/ui/words/word_diyitian.png"
ContiniousLoginWordSrcs[2] = "png/ui/words/word_diertian.png"
ContiniousLoginWordSrcs[3] = "png/ui/words/word_disantian.png"
ContiniousLoginWordSrcs[4] = "png/ui/words/word_disitian.png"
ContiniousLoginWordSrcs[5] = "png/ui/words/word_diwutian.png"
ContiniousLoginWordSrcs[6] = "png/ui/words/word_diliutian.png"
ContiniousLoginWordSrcs[7] = "png/ui/words/word_diqitian.png"

FONT_TYPE = "Default-24"
FONT_SIZE = 24
ActionsCount = 0
CurChannel = nil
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
    ConfigWindowStatus()
    ShowContiniousLoginWindow()
end

function onHide()
    ClearWindow()
end

function onLoad()
	CurChannel = getConfig("channel")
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
            if tag == OpenServiceActivity_DailyLoad then
                thisGroup:setHide(false)
            else
                thisGroup:setHide(true)
            end
        end
    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIONS then
        CalculateActionsCount()
    end
end

function InitViewTarget()
    GetRewardButtonContainer = MainWindow_ContiniouseLoginView_GetRewardButtonContainer
    DesLabel1 = MainWindow_ContiniouseLoginView_DesLabel
    DesLabel2 = MainWindow_ContiniouseLoginView_DesLabel2
    GetRewardButton = MainWindow_ContiniouseLoginView_GetRewardButtonContainer_GetRewardButton

    GetRewardButton:setText( GetMultiLang("ml_GeneralLang&&get_btn_label") )
    DesLabel1:setText( GetMultiLang("ml_OpenServiceActivitysWindow&&continious_title1") )
    -- DesLabel2:setText( GetMultiLang("ml_OpenServiceActivitysWindow&&continious_title2") )
    if IsYNPlatformChannel() == false then
    	DesLabel2:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&continious_title2"))
    else
    	DesLabel2:setText(GetMultiLang("ml_OpenServiceActivitysWindow&&continious_title3"))
    end

    if IsYNPlatformChannel() then
    	DesLabel1:setX(120)
        DesLabel1:setAlign(0)
        DesLabel2:setX(DesLabel1:getX() + DesLabel1:checkLabelStrWidth(DesLabel1:getText()))
	end
	
	-- ChrisHoo for QINIANBT
	local channelId = getChannel()
	if channelId == CHANNEL_APPSTORE_CN_QINIANBT or channelId == CHANNEL_ANDROID_CN_QINIANBT then
		DesLabel2:setHide(true)
	end
	-- ChrisHoo for QINIANBT
end

function ClearWindow()
    thisGroup:ReleaseAllDynamicImage()
end

function ConfigWindowStatus()
end

function OnGoToRecharge(self)
    ShowWindowByName("RechargeWindow",true,true)
end

-- *************************************************
--  新手连续7天登陆奖励
-- *************************************************

ContiniousLoginWordKeys = {}
ContiniousLoginWordKeys[1] = "continious_day_1"
ContiniousLoginWordKeys[2] = "continious_day_2"
ContiniousLoginWordKeys[3] = "continious_day_3"
ContiniousLoginWordKeys[4] = "continious_day_4"
ContiniousLoginWordKeys[5] = "continious_day_5"
ContiniousLoginWordKeys[6] = "continious_day_6"
ContiniousLoginWordKeys[7] = "continious_day_7"

ContinouseLoginImageSrcs = {}
ContinouseLoginImageSrcs["yilingqu"] = "png/ui/icons/check_mark.png"
ContinouseLoginImageSrcs["yiguoqi"] = "png/ui/windows/MessageLayer/word_yiguoqi.png"
ContinouseLoginImageSrcs["kelingqu"] = "png/ui/windows/ActivitysWindow/LevelRewards/reach_icon.png"

function GetDayPassed( createTs, currTs )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&create_days" )
	XCLOG( " create_days : " .. json )
	local daypassed = json4lua_decode( json )
	return daypassed
end


MaxLevelQualityBaseImageSrcs = {}
MaxLevelQualityBaseImageSrcs[3] = "png/ui/frames/green_bg.png"
MaxLevelQualityBaseImageSrcs[4] = "png/ui/frames/blue_bg.png"
MaxLevelQualityBaseImageSrcs[5] = "png/ui/frames/purple_bg.png"

MaxLevelQualityMaskImageSrcs = {}
MaxLevelQualityMaskImageSrcs[3] = "png/ui/frames/green_frame.png"
MaxLevelQualityMaskImageSrcs[4] = "png/ui/frames/blue_frame.png"
MaxLevelQualityMaskImageSrcs[5] = "png/ui/frames/purple_frame.png"

StatusImageViews = {}

ForceToShowContiniouseLoginWindow = false
function ShowContiniousLoginWindow()
	XCLOG( "Enter ShowContiniousLoginWindow ")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	XCLOG( "Newer json is " .. json )
	local newerInfo = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
	local createTs = json4lua_decode( json )
--	local createDate = TrimTimeStamp( createTs )
	XCLOG( "CreateTs is " .. createTs )
	
	local currTs = DataCenterGetServerTime()
--	local currDate = TrimTimeStamp( currTs )
	XCLOG( "CurrTs is " .. currTs )
	
	--判断是否今天已领取，如果已领取，不再弹出面板
--	DayPassed = currDate - createDate + 1
	DayPassed = GetDayPassed( createTs, currTs)
	XCLOG( "DayPassed is " .. DayPassed)
	if DayPassed>7 then
--		sendEvent( EVENT_CONTINIOUSLOGIN_HIDED, nil , "HomeWindow")
		return
	end
--	if ForceToShowContiniouseLoginWindow==false and newerInfo[tostring(DayPassed)]==1  then
----		sendEvent( EVENT_CONTINIOUSLOGIN_HIDED, nil , "HomeWindow")
--		return
--	end
	
	if newerInfo[tostring(DayPassed)]==1 then
		MainWindow_ContiniouseLoginView_GetRewardButtonContainer:enableBrightnessDecay(0.3)
		MainWindow_ContiniouseLoginView_GetRewardButtonContainer_GetRewardButton:setTouchEnable( 0 )
	else
		MainWindow_ContiniouseLoginView_GetRewardButtonContainer:enableBrightnessDecay(1)
		MainWindow_ContiniouseLoginView_GetRewardButtonContainer_GetRewardButton:setTouchEnable( 1 )
	end
	--给每个位置添加奖励
	thisGroup:setHide( false )
	MainWindow_ContiniouseLoginView:setHide( false )
	MainWindow_ContiniouseLoginView_Container:deleteAllSubView()
	json = DataCenterGetUserArchiveObjectString( "activity_newer" )
	XCLOG( "activity_newer is " .. json )
	local newerRewardBaseInfo = json4lua_decode( json )
	local startX = 0
	local startY = 0
	local gapX = 40
	local gapY = 13
	local itemWidth = 86
	local itemHeight = 115
	local tmpBaseView = nil
	local currX = 0
	local currY = 0
	local tmpId = nil
	local i=1
	local statusImageView = nil
	while i<=6 do
		currX = startX
		for m=1,3 do
			tmpId = tostring( i )
			tmpBaseView = AddItemToContiniousContainer( newerRewardBaseInfo[tmpId], currX, currY, itemWidth, itemHeight  )
			--加上已领取、已过期、可领取标志
			if newerInfo[tostring(i)]==1 then
				--已领取
				statusImageView = AddImageView( tmpBaseView, "bg", 30, 70, 45, 41, false, false, false, ContinouseLoginImageSrcs["yilingqu"])
			elseif DayPassed==i then
				--可领取
				statusImageView = AddImageView( tmpBaseView, "bg", -10, 70, 101, 55, false, false, false, ContinouseLoginImageSrcs["kelingqu"])
				
				local SubContainer = AddView(MainWindow_ContiniouseLoginView_Container, "view", currX-10, currY-10, 102, 124, true, false)
				SubContainer:setTouchEnable(0)
				SubContainer:setRenderScale(1)
				SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
				local TmpParticle = SubContainer:addControl( "ParticleView" );
				TmpParticle:setTag("character_bg")
			    TmpParticle:setSize(SubContainer:getWidth()+20,SubContainer:getHeight()+20)
			    TmpParticle:setPosition(55, 80)
			    TmpParticle:setParticleAciton( "UI-XZ" )
			    TmpParticle:setParticleLoop(-1)
			    TmpParticle:setHide(false)
				XCLOG( "Enter step2")
--				AddEffect( itemWidth/2-2, itemHeight/2 )
				XCLOG( "Enter step3")
			elseif DayPassed>i then
				--已过期
				statusImageView = AddImageView( tmpBaseView, "bg", -10, 70, 101, 55, false, false, false, ContinouseLoginImageSrcs["yiguoqi"])
			end
			currX = currX + itemWidth + gapX
			StatusImageViews[i] = statusImageView
			i = i + 1
		end
		currY = currY + itemHeight + gapY
	end
	XCLOG( "Create 6 item complete")
	--把第七天的武侠加上去
	local rewardId = tostring(newerRewardBaseInfo["7"].itemId)
	local itemJson = DataCenterGetUserArchiveObjectString("card_base&&" .. rewardId)

	if itemJson ~= nil or itemJson ~= nil then
		XCLOG("ShowContiniousLoginWindow " .. tostring(newerRewardBaseInfo["7"].itemId))
		local json = DataCenterGetUserArchiveObjectString( "card_base&&" .. newerRewardBaseInfo["7"].itemId )
		XCLOG("ShowContiniousLoginWindow json //... " .. tostring(json))
		local itemInfo = json4lua_decode( json )
		local headerImageUrl = "png/role/" .. RoleResIDFilter(itemInfo.resID) .. "/portrait/" .. "3.png"
		local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(itemInfo.talent)
		local baseView = AddView( MainWindow_ContiniouseLoginView_Container, newerRewardBaseInfo["7"].id, 112, 252, 103, 141, false, false )
		local wordDate = AddLabelView( baseView, "count", 10, 0, itemWidth-5, 25, AlignRight,"Default-24", 24, FONT_COLOR_GREEN, false, GetMultiLang( "ml_OpenServiceActivitysWindow&&" .. ContiniousLoginWordKeys[7]) )
		local background = AddImageView( baseView, "bg", 2, 35, 100, 100, false, false, false, heroBgUrl)
		local mask = AddImageView( baseView, "header", 1, 35, 105, 105, false, false, false, heroFrameUrl )
		local headerImage = AddImageView( baseView, "header", 6, 39, 97, 97, false, false, false, headerImageUrl,true )
		
		local lightElementIcon = AddImageView(baseView, "elementType", 4, 37, 21, 21, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[itemInfo.elementAttr] .. ".png" )
		local starContainer = AddView( baseView, "bottomView", 0, 130, 103, 19, true, false )
		AddHeroStarsToContainer( starContainer, itemInfo )
		
		local button = AddButtonView( baseView, "button", 0, 0, 103, itemHeight, "OnContiniousCardPressed", "", 10, ffffffff, false, "", "", "", 0)
		
		XCLOG( "Create 7th item  AAA...")

		local SubContainer1 = AddView(MainWindow_ContiniouseLoginView_Container, "view", 102, 250, 122, 161, true, false)
		SubContainer1:setTouchEnable(0)
		SubContainer1:setRenderScale(0.65)
		SubContainer1:setRenderScaleAnchor(ANCHOR_CENTER)
		local TmpParticleView = SubContainer1:addControl( "ParticleView" );
		TmpParticleView:setTag("ParticleView")
		TmpParticleView:setSize(SubContainer1:getWidth()+20,SubContainer1:getHeight()+20)
		TmpParticleView:setPosition(65, 95)
		TmpParticleView:setParticleAciton( "UI-fulingzi" )
		TmpParticleView:setParticleLoop(-1)
		TmpParticleView:setHide(false)

		if DayPassed==7 then
			if newerInfo[tostring(i)]==1 then
				statusImageView = AddImageView( baseView, "bg", 30, 90, 45, 41, false, false, false, ContinouseLoginImageSrcs["yilingqu"])
			else
				statusImageView = AddImageView( baseView, "bg", 0, 90, 107, 55, false, false, false, ContinouseLoginImageSrcs["kelingqu"])
			end
			
			StatusImageViews[7] = statusImageView
			local SubContainer = AddView(MainWindow_ContiniouseLoginView_Container, "view", 102, 250, 122, 161, true, false)
			SubContainer:setTouchEnable(0)
			SubContainer:setRenderScale(1.2)
			SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
			local TmpParticle = SubContainer:addControl( "ParticleView" );
			TmpParticle:setTag("character_bg")
			TmpParticle:setSize(SubContainer:getWidth()+20,SubContainer:getHeight()+20)
			TmpParticle:setPosition(65, 90)
			TmpParticle:setParticleAciton( "UI-XZ" )
			TmpParticle:setParticleLoop(-1)
			TmpParticle:setHide(false)

			

		end
	else
		XCLOG( "Create 7th item  BBB...")
		--越南改为送龙儿碎片，不送龙儿卡牌 
		tmpBaseView = AddItemToContiniousContainer( newerRewardBaseInfo["7"], 127, 252, itemWidth, itemHeight)
		if DayPassed==7 then	
		--加上已领取、已过期、可领取标志
			if newerInfo[tostring(i)]==1 then
				--已领取
				statusImageView = AddImageView( tmpBaseView, "bg", 30, 70, 45, 41, false, false, false, ContinouseLoginImageSrcs["yilingqu"])
			elseif DayPassed==7 then
				--可领取
				statusImageView = AddImageView( tmpBaseView, "bg", -10, 70, 101, 55, false, false, false, ContinouseLoginImageSrcs["kelingqu"])
			end	
			StatusImageViews[7] = statusImageView
			local SubContainer = AddView(MainWindow_ContiniouseLoginView_Container, "view", 102, 240, 122, 161, true, false)
			SubContainer:setTouchEnable(0)
			SubContainer:setRenderScale(1.2)
			SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
			local TmpParticle = SubContainer:addControl( "ParticleView" );
			TmpParticle:setTag("character_bg")
			TmpParticle:setSize(SubContainer:getWidth()+20,SubContainer:getHeight()+20)
			TmpParticle:setPosition(65, 90)
			TmpParticle:setParticleAciton( "UI-XZ" )
			TmpParticle:setParticleLoop(-1)
			TmpParticle:setHide(false)
		end
	end
	
	
end

function AddHeroStarsToContainer( containerView, itemInfo )
	local containerWidth = containerView:getWidth()
	local containerHeight = containerView:getHeight()
	
	local currStarLevel = itemInfo.starLevel
	local maxStarLevel = itemInfo.maxStarLevel
	XCLOG("ok in AddHeroStarsToContainer.." .. currStarLevel)
	
	local startImageWidth = 18
	local starImagesWidth
	if maxStarLevel > 5 then
		starImagesWidth = 5 * startImageWidth 
	else
		starImagesWidth = maxStarLevel * startImageWidth
	end
	local currStarX =  int( ( containerWidth - starImagesWidth ) / 2 )
	if currStarLevel < 6 then
		if maxStarLevel > 5 then
			maxStarLevel = 5
		end
		for i=1, currStarLevel do
			XCLOG("dddddddddddddd currStarLevel" .. currStarX)
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
			currStarX = currStarX + 18
		end
	
		for i=currStarLevel+1, maxStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/big_star_off.png" )
			currStarX = currStarX + 18
		end
	else
		currStarLevel = currStarLevel - 5 
		for i=1,5 do
			if i <= currStarLevel then
				AddImageView(containerView, "herostar", currStarX, -7, 25, 26, false, false, false,"png/ui/icons/big_star_on.png" )
				currStarX = currStarX + 18
			else
				AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
				currStarX = currStarX + 18
			end
		end
	end
end

function AddItemToContiniousContainer( rewardInfo, offsetX, offsetY, itemWidth, itemHeight )
	XCLOG("AddItemToContiniousContainer rewardInfo .... " .. json4lua_encode(rewardInfo))
	local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardInfo.itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardInfo.itemId .. "&&icon" )
	XCLOG("AddItemToContiniousContainer json .... " .. json4lua_encode(json))
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	
	
	local baseView = AddView( MainWindow_ContiniouseLoginView_Container, rewardInfo.id, offsetX, offsetY, itemWidth, itemHeight, false, false )
	
	local key = ContiniousLoginWordKeys[ tonumber(rewardInfo.id) ]
	XCLOG( "wordDatekey : " .. key )
	local content = GetMultiLang( "ml_OpenServiceActivitysWindow&&" .. key )
	XCLOG( "wordDateContent : " .. content )
	local wordDate = AddLabelView( baseView, "count", 0, 0, itemWidth-5, 25, AlignRight,"Default-24", 24, "ffffffff", false, GetMultiLang( "ml_OpenServiceActivitysWindow&&" .. ContiniousLoginWordKeys[ tonumber(rewardInfo.id) ]) )
	
	local background = AddImageView( baseView, "bg", 0, 28, 83, 83, false, false, false, "png/ui/frames/item_bg.png")
	local itemImage = AddImageView( baseView, "image", 5, 33, 72, 72, false, false, false, itemIconSrc, true )
	local countTf = AddLabelView( baseView, "count", 0, 33, 80, 20, AlignRight,"Default-20", 20, "ffffffff", false, "x" .. rewardInfo.count )
	local button = AddButtonView( baseView, "button", 0, 0, itemWidth, itemHeight, "OnContiniouseRewardItemPressed", "", 10, ffffffff, false, "", "", "", 1)
	
	return baseView
end

function OnContiniousCardPressed( self )
	local json = DataCenterGetUserArchiveObjectString( "activity_newer&&7&&itemId" )
	XCLOG( "activity_newer is " .. json )
	local cardId = json4lua_decode( json )
	
--	local cardId = newerRewardBaseInfo["7"].itemId
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( cardId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroBookDetailInfoWindow" )
    
    local bos1 = ByteArrayOutputStream()
	bos1:writeUTF8( "HeroBookDetailInfoWindow" )
	bos1:writeBool( false )
	bos1:writeBool( false )
	local bis1 = OutputStreamToInputStream( bos1 )
	sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")
    
    MainWindow_ContiniouseLoginView_Container:deleteAllSubView()
    MainWindow_ContiniouseLoginView:setHide( true )
    thisGroup:setHide( true )
end


LastClickContiniouseRewardItemName = nil
function OnContiniouseRewardItemPressed( self )
	local parentView = self:getSuper()
--	if MainWindow_ContiniouseLoginView_Detail:isHide()==false then
--		if LastClickContiniouseRewardItemName==parentView:getTag() then
--			MainWindow_ContiniouseLoginView_Detail:setHide( true )
--		else
--			MainWindow_ContiniouseLoginView_Detail:setHide( false )
--			MainWindow_ContiniouseLoginView_Detail:setPosition( parentView:getX(), 273 + parentView:getY() )
--		end
--	else
--		MainWindow_ContiniouseLoginView_Detail:setHide( false )
--		MainWindow_ContiniouseLoginView_Detail:setPosition( parentView:getX(), 273 + parentView:getY() )
--	end
	
	LastClickContiniouseRewardItemName = parentView:getTag()
	local json = DataCenterGetUserArchiveObjectString( "activity_newer&&" .. parentView:getTag() )
	XCLOG( "activity_newer is " .. json )
	local rewardBaseInfo = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardBaseInfo.itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardBaseInfo.itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardBaseInfo.itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. rewardBaseInfo.itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	XCLOG( "desc is " .. desc)
	
--	MainWindow_ContiniouseLoginView_Detail_ItemImage:setImage( itemIconSrc )
--	MainWindow_ContiniouseLoginView_Detail_ItemInfoTitle:setText( itemName )
--	MainWindow_ContiniouseLoginView_Detail_ItemInfoDes:rtClear()
--    MainWindow_ContiniouseLoginView_Detail_ItemInfoDes:rtAppendText(desc, "Default-20", 20, "FFFFFFFF")
--	XCLOG( "Click " .. parentView:getTag())
	
	ShowToolTip(MainWindow, self, itemIconSrc, itemName, desc,nil,nil,nil,rewardBaseInfo.itemId)
end

function OnGetRewardButtonPressed( self )
	local DataTable = {}
    DataTable[1] = "Activity.drawNewerReward"
    DataTable[2] = {DayPassed}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestGetRewardComplete", 1)
end

function OnRequestGetRewardComplete( msgid, is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    
    if ec~=0 then
		ShowErrorCodeMessage( ec )
		return
	end
	
    if (ec == 0) then
    	--更新每天领奖数据
    	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
		local newerInfo = json4lua_decode( json )
		newerInfo[ tostring(DayPassed) ] = 1
		json = json4lua_encode( newerInfo )
		DataCenterUpdateUserArchiveObject( "UserArchive&&user_activity&&data&&newer", json )

		local rewardInfo = GetDataFromDataCenterByKey("activity_newer&&"..DayPassed)
		if rewardInfo == nil then
			do return end
		end

		local rewardItemInfo = GetDataFromDataCenterByKey("item_base&&" .. rewardInfo.itemId)
		if DayPassed==7 and rewardItemInfo == nil then
			local backendInfo = json4lua_decode( str )
			local cardInfo   = backendInfo.card
			if cardInfo~=nil then
				--将卡片添加到数据中心里
				local userCardJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card" )
				local UserCardData = json4lua_decode( userCardJson )
				UserCardData[ tostring( cardInfo.id ) ] = cardInfo
	    		DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(UserCardData))
				
				local idBos = ByteArrayOutputStream()
			    idBos:writeUTF8( tostring(cardInfo.id) )
			    local idBis = OutputStreamToInputStream( idBos )
			    sendEvent( EVENT_SEND_HEROID, idBis, "NewHeroIntroWindow" )
			else
				-- json = DataCenterGetUserArchiveObjectString( "activity_newer" )
				-- XCLOG( "activity_newer is " .. json )
				-- local newerRewardBaseInfo = json4lua_decode( json )
				-- local itemInfo = newerRewardBaseInfo["7"]
				local idBos = ByteArrayOutputStream()
			    idBos:writeUTF8( tostring(rewardInfo.itemId))
			    local idBis = OutputStreamToInputStream( idBos )
			    sendEvent( EVENT_SEND_CARDID, idBis, "NewHeroIntroWindow" )
			end
		    local bos = ByteArrayOutputStream()
		    bos:writeUTF8( "NewHeroIntroWindow" )
		    bos:writeBool( false )
		    bos:writeBool( false )
		    local bis = OutputStreamToInputStream( bos )
		    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
            sendEvent(EVENT_REFRESH_OPENSERVICE_BTN, nil, "HomeWindow")
		else
			--显示得到的奖励
	        local rewardInfoForUse = {}
	        rewardInfoForUse["1"] = {}
	        rewardInfoForUse["1"]["id"] = rewardInfo.itemId
	        rewardInfoForUse["1"]["value"] = rewardInfo.count
	        local rewardInfoForUseJson = json4lua_encode( rewardInfoForUse )
			local bos = ByteArrayOutputStream()
			bos:writeUTF8( rewardInfoForUseJson )
		    local bis = OutputStreamToInputStream( bos )
			sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow" )
			if DayPassed==1 then
				XCLOG( "SendEvent EVENT_CONTINIOUSLOGIN_HIDED")
                sendEvent(EVENT_CAN_NOT_SHOW_FINGER, nil, "HomeWindow", true)
                ShowWindowByName("HomeWindow",true)
				local bos1 = ByteArrayOutputStream()
				bos1:writeUTF8( "HomeWindow")
				bos1:writeInt( EVENT_CONTINIOUSLOGIN_HIDED )
				local bis1 = OutputStreamToInputStream( bos1 )
				sendEvent( EVENT_SHOWREWARDS_CALLBACK_GROUP, bis1, "ShowRewardsWindow", true)
			end
		end
		
		-- if DayPassed==7 and IsYNPlatformChannel()==false then
			
		-- else
			
		-- end
		ActionsCount = ActionsCount - 1
        SendActionsEvent(ActionsCount,false)
		StatusImageViews[DayPassed]:setImage( ContinouseLoginImageSrcs["yilingqu"] )
		StatusImageViews[DayPassed]:setSize( 45, 41 )
		StatusImageViews[DayPassed]:setPosition( 30, 70 )
        GetRewardButtonContainer:enableBrightnessDecay(0.3)
        MainWindow_ContiniouseLoginView_GetRewardButtonContainer_GetRewardButton:setTouchEnable( 0 )
    end
end

-- *************************************************
-- 小红点
-- *************************************************

function CalculateActionsCount()
    local createTs 				= 0
    local newerInfo 			= {}
    local severTime             = DataCenterGetServerTime()
    ActionsCount                = 0

    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	if json ~= nil then
		newerInfo = json4lua_decode( json )
	end
	
	local createJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
	if createJson ~= nil then
		createTs = json4lua_decode( json )
	end
	
	DayPassed = GetDayPassed( createTs, severTime)
	XCLOG( "DayPassed is " .. DayPassed)
	if DayPassed <= 7 then
		if newerInfo[tostring(DayPassed)] == 0 or newerInfo[tostring(DayPassed)] == nil then
			ActionsCount = ActionsCount + 1
		end

	    SendActionsEvent(ActionsCount,true)
	end
end

function SendActionsEvent(count, addAction)
    local bos = ByteArrayOutputStream()
    bos:writeBool( addAction )
    bos:writeInt( OpenServiceActivity_DailyLoad )
    bos:writeInt( count )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_REFRESH_OPENSERVICE_BUTTON_ACTIONS, bis, "OpenServiceActivitysWindow", true)
end













