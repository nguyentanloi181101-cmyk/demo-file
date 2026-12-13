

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


WantOpenWindowName = nil
CurServerTime = nil
ChatVipLimitLevel = 0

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

    if (ShowDetailFlag == true) then

        ShowDetailFlag = false
        DetailInfoFlag = true
        return
    end


    InitData()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()
    DetailInfoFlag = false

    if (ShowDetailFlag == false) then
        thisGroup:ReleaseAllDynamicImage()
    end
end

ChannelId = nil
function onLoad()
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    ChannelId = getChannel()
    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart

    DetailInfoView = MainWindow_DetailInfoView
    PlayerView = MainWindow_DetailInfoView_PlayerView
    CardIconView = MainWindow_DetailInfoView_HerosView_CardIconView
    LeaderSkillDesc = MainWindow_DetailInfoView_HerosView_LeaderSkillDesc

    DetailLevel = MainWindow_DetailInfoView_HerosView_Level
    DetailName = MainWindow_DetailInfoView_HerosView_Name
    DetailArenaName = MainWindow_DetailInfoView_HerosView_OfficialStageName
    DetailVipView = MainWindow_DetailInfoView_HerosView_VipLevelView
    DetailBattlePoint = MainWindow_DetailInfoView_HerosView_BattlePoint
    OfficialStageToken = MainWindow_DetailInfoView_HerosView_OfficialStageToken

    DescriptionInfo = MainWindow_LeftPart_DescriptionPart_DescriptionInfo
    LeaderSkillQualityIcon = MainWindow_DetailInfoView_HerosView_LeaderSkillQualityIcon

    DeleteButtonView = MainWindow_DetailInfoView_DeleteBtn
    OfflinePVPButtonView = MainWindow_DetailInfoView_OfflinePVPButtonView
    OfflinePVPButtonLabel = MainWindow_DetailInfoView_OfflinePVPButtonView_Content

    PrivateMessageButtonView = MainWindow_DetailInfoView_PrivateMessageView
    PrivateMessageButtonLabel = MainWindow_DetailInfoView_PrivateMessageView_Content

    OfflinePVPButtonLabel:setTouchEnable(0)
    PrivateMessageButtonLabel:setTouchEnable(0)

    DetailInfoViewOldX = DetailInfoView:getX()
    RightPartViewOldX = RightPartView:getX()

    ChatVipLimitLevel = GetGlobalSettingsValueByKey("chatVipLimitLevel")

    InitXmlAllText()

    TimerInitialization()
    InitDeleteButtonView( )
    FlowerListButtonShow()

end

--鲜花榜按钮
function FlowerListButtonShow( )
     if IsShowFunctionThrowFlowerAndEgg() == false then
        MainWindow_LeftPart_FlowerRankingButton:setHide(true)
        MainWindow_LeftPart_FlowerRankingButtonLabel:setHide(true)
    end
end

--初始化删除好友按钮、切磋按钮、私聊按钮的位置
function InitDeleteButtonView( )
    if CanShowOfflinePVPButton()==true then
        if HidePrivateMessageBtn==true then
            DeleteButtonView:setX( 93 )
            OfflinePVPButtonView:setHide(false)
        else
            DeleteButtonView:setX( 60 )
            OfflinePVPButtonView:setX(420)
            PrivateMessageButtonView:setX(240)
            OfflinePVPButtonView:setHide(false)
            PrivateMessageButtonView:setHide(false)
        end
    else
        if HidePrivateMessageBtn==false then
            DeleteButtonView:setX( 93 )
            PrivateMessageButtonView:setHide(false)
        end
    end
end

function InitXmlAllText(  )
    --MainWindow_DetailInfoView_HerosView_BattlePointLabel:setText(GetMultiLang("ml_FriendListWindow&&fightPoint"))
    --XCLOG("战力：：：：："..GetMultiLang("ml_FriendListWindow&&fightPoint"))
    MainWindow_DetailInfoView_HerosView_BattlePointLabel:setText(GetMultiLang("ml_FriendListWindow&&force"))
    MainWindow_LeftPart_FlowerRankingButtonLabel:setText(GetMultiLang("ml_FriendManagerWindow&&flowerList"))
    OfflinePVPButtonLabel:setText( GetMultiLang("ml_GeneralLang&&offline_pvp_battle") )
    PrivateMessageButtonLabel:setText(GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)

    if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    end
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


function InitData()
    DetailInfoView:setHide(true)
    RightPartView:setHide(false)

    InitFriendData()
end


--调用获取好友接口
function InitFriendData()


    MainWindow:setEnable(false)


    local DataTable = {}
    DataTable[1] = "User.getFriends"
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetFriendData", 1)


end


--接口回调
function GetFriendData(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetFriendData str : " .. str )
    if (ec == 0) then
        FriendsData = json4lua_decode( str )
        table.sort(FriendsData, SortItemFunc)

        
        InitView()
    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end





function InitView()

    AddFriendToList()
end


--添加数据到list
function AddFriendToList()
    local listBgWidth = 557
    local listBgHeight = 150
    local gapX = 20
    local gapY = 20

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 1

    RightPartView:deleteAllSubView()

    CurServerTime = DataCenterGetServerTime()

  --  local data = FriendsData

    local arr = FriendsData -- ChangeArrData(data)


    local i = 1
    local j = 1

    for k=1, #arr do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 40
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    RightPartView:setSize(RightPartView:getWidth(), RightPartView:getHeight())

    local vipPoint = tonumber(DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint"))
    local vipLevel = DataCenterVipExp2Level(vipPoint)

    local maxFriendNum = DataCenterGetUserArchiveObjectString("user_vip&&" .. vipLevel .."&&friendNum")

    DescriptionInfo:setText(GetMultiLang("ml_FriendListWindow&&friendNum") .. " " .. #arr .. "/" .. maxFriendNum)
end


--添加list中的一条
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)
    XCLOG("shujiaa:"..json4lua_encode(data))
    XCLOG("key:"..json4lua_encode(key))

    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


    local baseview = AddView( RightPartView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (targetView ~= nil) then
        baseview = targetView
    end

    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_list_bg.png", true)

    if (key == nil) then
        return
    end

    local playerInfo = data.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    local curHeroBaseData = nil
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. playerInfo.currLeader)
    if (json ~= nil) then
        curHeroBaseData = json4lua_decode( json )
    end

    AddLabelView(baseview, "levelLabel", 20, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_EndBattleWindow&&levelTitle") .. playerInfo.level)
  --  if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
        AddImageView(baseview, "vipIcon", 105, 12,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
  --  end
    AddLabelView(baseview, "nameLabel", 147, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, playerInfo.customName)


    local aliance = {}
    if data.alliance_id ~= 0 then
        aliance.name = data.alliance_name
        aliance.icon = "png/ui/alliance/allianceIcon/icon_" .. tostring(data.alliance_icon)..".png"
    else
        aliance.name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
        aliance.icon = ""
    end
    AddImageView(baseview, "arenaIcon", 345, 11,  28,  28, false, false, false, aliance.icon, true)
    AddLabelView(baseview, "titleLabel", 373, 13, 170, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false, aliance.name)
    
    if (curHeroBaseData ~= nil) then

        local dataType = CARD_ELEMENT_DICT[curHeroBaseData.elementAttr]

        local qualityType = ""
        local maxStarLevel = curHeroBaseData.maxStarLevel
        if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
            qualityType = "green"
        elseif maxStarLevel == 4 then
            qualityType = "blue"
        elseif maxStarLevel == 5 then
            qualityType = "purple"
        end
        local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(curHeroBaseData.talent)

        local herobg = AddImageView(baseview, "bg", 1+heroIconOffX, 2+heroIconOffY, 100, 100, false, false, false, heroBgUrl, true)
        local imageUrl = ""
        if (curHeroBaseData.resID ~= nil and curHeroBaseData.resID ~= "") then
            imageUrl = "png/role/" .. RoleResIDFilter(curHeroBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"

            local heroicon = AddImageView(baseview, "icon", 4+heroIconOffX, 4+heroIconOffY, heroItemWidth - 9, heroItemHeight -9, false, false, false, imageUrl, true)
        end
        local heroframe = AddImageView(baseview, "frame", 0+heroIconOffX, 0+heroIconOffY, heroItemWidth, heroItemHeight, false, false, false, heroFrameUrl, true)
        local elementIcon = AddImageView(baseview, "icon",3+heroIconOffX, 3+heroIconOffY,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)

        local herobottomview = AddView(baseview, "bottomview", 10, heroItemHeight-15, 84, 19, false, false)


        local posX = 0
        local starUrl = ""
        local starView = nil
        local starCount = curHeroBaseData.starLevel 
        
        if starCount < 6 then
            if maxStarLevel > 5  then
                maxStarLevel = 5
            end
            for i=1, maxStarLevel do
                if i <= starCount then
                    starUrl = "png/ui/icons/small_star_1.png"
                else
                    starUrl = "png/ui/icons/big_star_off.png"
                end
                AddImageView( herobottomview, i, posX, heroIconOffY, 18, 18, false, false, false, starUrl, true)
                posX = posX + 18
            end
        else
            starCount = starCount - 5 
            for i=1,5 do
                if i <= starCount then
                    starUrl = "png/ui/icons/small_star_1.png"
                    AddImageView( herobottomview, i, posX,  heroIconOffY- 4, 22, 22, false, false, false, starUrl, true)
                else
                    starUrl = "png/ui/icons/small_star_1.png"
                    AddImageView( herobottomview, i, posX, heroIconOffY, 18, 18, false, false, false, starUrl, true)
                end
                posX = posX + 18
            end
        end
        if curHeroBaseData.starLevel > 5 then
            posX = 18 * 5
        end
        herobottomview:setSize(posX,19)
        herobottomview:setX( heroIconOffX + (heroItemWidth - posX)/2 )

    end

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnDetailInfoClick")
    btn:setDefaultClick(false)
    AddLabelView(baseview, "lastLogin", 500, 60, 40, 22, AlignRight, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_AllianceHallWindow&&lastLogin") .. ": " .. getLastLoginStr( roundNumber(CurServerTime - data.player_info.lastLogin) ))
    --AddLabelView(baseview, "friendPoint", 410, 100, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_FriendListWindow&&friendLevel") .. ": " .. data.point)
    if IsShowFunctionThrowFlowerAndEgg() == true then
        AddImageView(baseview, "songhua", 120, 60, 72, 72, false, false, false, "png/ui/windows/WeichiGameWindow/songxianhua.png")
        AddImageView(baseview, "jidan", 200, 60, 72, 72, false, false, false, "png/ui/windows/WeichiGameWindow/rengjidan.png")
        if (targetView == nil) then
            MainWindow_LeftPart_FlowerRankingButton:setHide(true)
            MainWindow_LeftPart_FlowerRankingButtonLabel:setHide(true)
        else
            MainWindow_LeftPart_FlowerRankingButton:setHide(false)
            MainWindow_LeftPart_FlowerRankingButtonLabel:setHide(false)
            AddButtonView( baseview, json4lua_encode(data), 200, 60, 72, 72, "OnThrowEggButtonPress")
            AddButtonView( baseview, json4lua_encode(data), 120, 60, 72, 72, "OnGiveFloewrButtonPress")
        end
    end

    
end

function OnThrowEggButtonPress( self )
    local tag = self:getTag()
    local playerInfo = json4lua_decode(tag)
    XCLOG("OnThrowEggButtonPress"..tag)
    local allEggCount = GetDataFromDataCenterByKey("global_setting&&dailyEggCount&&value")
    local curEggCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&eggCount")
    if curEggCount == nil then
        curEggCount = 0
    end
    if allEggCount <= curEggCount then
        local strInfo = GetMultiLang("ml_FriendManagerWindow&&eggCountUseUp")
        ShowMessage(MainWindow, "egg", nil , strInfo, nil, nil, nil, nil, false, nil)
    else
        local eggTargetSubPoint = GetDataFromDataCenterByKey("global_setting&&eggTargetSubPoint&&value")
        local leaveTimes = allEggCount - curEggCount

        local strInfo = GetMultiLang2("ml_FriendManagerWindow&&sendFriendEgg",3,playerInfo.player_info.customName,eggTargetSubPoint,leaveTimes)
        ShowMessage(MainWindow, "egg", playerInfo.uid, strInfo, "", "", sendFriendEgg)
    end
end

function OnGiveFloewrButtonPress( self )
    local tag = self:getTag()
    local playerInfo = json4lua_decode(tag)
    XCLOG("OnGiveFloewrButtonPress"..tag)
    local allFlowerCount = GetDataFromDataCenterByKey("global_setting&&dailyFlowerCount&&value")
    local curFlowerCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&flowerCount")
    if curFlowerCount == nil then
        curFlowerCount = 0
    end
    if allFlowerCount <= curFlowerCount then
        local strInfo = GetMultiLang("ml_FriendManagerWindow&&flowerCountUseUp")
        ShowMessage(MainWindow, "flower", nil , strInfo, nil, nil, nil, nil, false, nil)
    else
        local flowerTargetAddPoint = GetDataFromDataCenterByKey("global_setting&&flowerTargetAddPoint&&value")
        local flowerMeAddPoint = GetDataFromDataCenterByKey("global_setting&&flowerMeAddPoint&&value")
        local leaveTimes = allFlowerCount - curFlowerCount
        XCLOG("leaveTimes..."..leaveTimes)
        local strInfo = GetMultiLang2("ml_FriendManagerWindow&&sendFriendFlower", 4, playerInfo.player_info.customName, tostring(flowerTargetAddPoint), tostring(flowerMeAddPoint) ,tostring(leaveTimes))
        XCLOG("strInfo..."..strInfo)
        ShowMessage(MainWindow, "flower", playerInfo.uid, strInfo, "", "", sendFriendFlower)
    end
end

function sendFriendFlower( uid )
    XCLOG("sendFriendFlower  uid" .. uid)
    local requestData = {}
    requestData[1] = "Social.sendFriendFlower"
    requestData[2] = {uid}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onSendFriendFlowerCallBack", 1)
end

function onSendFriendFlowerCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec..."..ec)
    if ec == 0 then
        local curFlowerCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&flowerCount")
        if curFlowerCount == nil then
            curFlowerCount = 0
        end
        curFlowerCount = curFlowerCount + 1
        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&flowerCount", json4lua_encode(curFlowerCount))

        GetDataFromDataCenterByKey("UserArchive&&daily_count&&flowerCount")
        ShowFloatMessage(GetMultiLang("ml_FriendManagerWindow&&sendFlowerSuccess"),1.0)
    else
        ShowErrorCodeMessage(ec)
    end
end

function sendFriendEgg( uid )
    XCLOG("sendFriendEgg  uid" .. uid)
    local requestData = {}
    requestData[1] = "Social.sendFriendEgg"
    requestData[2] = {uid}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onSendFriendEggCallBack", 1)
end

function onSendFriendEggCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec..."..ec)
    if ec == 0 then
        local curEggCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&eggCount")
        if curEggCount == nil then
            curEggCount = 0
        end
        curEggCount = curEggCount + 1

        DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&eggCount", json4lua_encode(curEggCount))

        GetDataFromDataCenterByKey("UserArchive&&daily_count&&eggCount")

        ShowFloatMessage(GetMultiLang("ml_FriendManagerWindow&&sendEggSuccess"),1.0)
    else
        ShowErrorCodeMessage(ec)
    end
end


SECOND_2_HOUR_NUM = 3600
SECOND_2_DAY_NUM = 86400
--获取最后登录时间
function getLastLoginStr(disTime)

    local lastLoginStr = ""
    if (disTime / SECOND_2_DAY_NUM) > 1 then

        local day = math.floor(disTime / SECOND_2_DAY_NUM)

        if (day >= 7) then
            lastLoginStr = GetMultiLang("ml_AllianceHallWindow&&lastLoginMax")
        else
            lastLoginStr = day .. GetMultiLang("ml_AllianceHallWindow&&lastLoginDay")
        end

    elseif (disTime / SECOND_2_HOUR_NUM) > 1 then

        local hour = math.floor(disTime / SECOND_2_HOUR_NUM)
        lastLoginStr = hour .. GetMultiLang("ml_AllianceHallWindow&&lastLoginHour")

    else

        lastLoginStr = GetMultiLang("ml_AllianceHallWindow&&lastLoginMin")

    end

    return lastLoginStr

end



--获取等级
function GetLvByCount(exp)
    local curLv = 0
    local json = nil
    local tmpExp = nil
    for i=1, 20 do
        json = DataCenterGetUserArchiveObjectString("arena_title&&" .. i .. "&&requirePoint")
        tmpExp = tonumber(json)
        if (exp >= tmpExp) then
            curLv = i
        else
            break
        end
    end

    return curLv
end


function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key

            index = index + 1
        end

        table.sort(arr, SortItemFunc)
    end

    return arr
end


function SortItemFunc(a, b)
    return a.point > b.point
end


--显示好友详细数据
function OnDetailInfoClick(btn)
    if (DetailInfoFlag) then
        return
    end
    CurSelectKey = tonumber(btn:getTag())

    local data = FriendsData[CurSelectKey]

    local DataTable = {}
    DataTable[1] = "User.viewUserDetail"
    DataTable[2] = {data.uid}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CallEnd", 1)

end

Aliance_Name = nil
Aliance_Icon = nil
--获取详细信息回调
function CallEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "sssssssssssstr : " .. str )

    if (ec == 0) then

        DetailInfoData = json4lua_decode(str)
        if DetailInfoData.alliance_id ~= 0 then
            Aliance_Name = DetailInfoData.alliance_name
            Aliance_Icon = "png/ui/alliance/allianceIcon/icon_" .. tostring(DetailInfoData.alliance_icon) ..".png"
        else
            Aliance_Name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
            Aliance_Icon = ""
        end

        ShowDetailInfoView()
    else
        ShowErrorCodeMessage(ec)
    end

end


--显示详细信息view
function ShowDetailInfoView()
    DetailInfoFlag = true

    PlayerView:deleteAllSubView()
    AddOneItem(0, 0, 557, 150, CurSelectKey, FriendsData[CurSelectKey], PlayerView)
    SetDetailInfoView()

    ViewPlayShow(RightPartView, RightPartViewOldX, -640, "")
    ViewPlayShow(DetailInfoView, 640, DetailInfoViewOldX, "DetailInfoViewShowEnd")
end


function DetailInfoViewShowEnd()
    RightPartView:setHide(true)
    DetailInfoView:setHide(false)
end

--设置详情view
function SetDetailInfoView()
  
    CardIconView:deleteAllSubView()

    local playerInfo = DetailInfoData.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    XCLOG("SetDetailInfoView   DetailInfoData json : " .. json4lua_encode(DetailInfoData))

    DetailLevel:setText(GetMultiLang("ml_EndBattleWindow&&levelTitle") .. " " .. playerInfo.level)
    DetailName:setText(playerInfo.customName)

    DetailVipView:deleteAllSubView()

    AddImageView(DetailVipView, "vipIcon", 0, 0,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
 
    if DetailInfoData.alliance_name ~= nil then
        DetailArenaName:setText(DetailInfoData.alliance_name)
        OfficialStageToken:setImage("png/ui/alliance/allianceIcon/icon_" .. DetailInfoData.alliance_icon..".png")
    else
        DetailArenaName:setText(GetMultiLang("ml_FriendListWindow&&NoneAlliance"))
        OfficialStageToken:setHide(true)
    end
    

    

    local tmpString = json4lua_encode(DetailInfoData)
    DataCenterSetupTmpDataBase(tmpString)
    CurBattlePoint = 0

    local PosX = 0
    if DetailInfoData.user_card["111"] ~= nil then
        PosX = 0
        XCLOG("Pet_data..."..json4lua_encode(DetailInfoData.user_card["111"]))
    else
        PosX = 53
    end

    local formation = DetailInfoData.user_formation.data[DetailInfoData.user_formation.currId+1]
    local leaderPos = DetailInfoData.user_formation.leaderPos
    local len = #formation
    for i=1, len do
        if (i == leaderPos) then
            AddOneHero((i-1) * 107 + PosX, -10, 105, 105, formation[i], true)
        else
            AddOneHero((i-1) * 107 + PosX, -10, 105, 105, formation[i])
        end
    end
    if DetailInfoData.user_card["111"] ~= nil then
        AddOneHero(535, -10, 105, 105, 111)
    end

    local showBattlePointNum = playerInfo.battlePoint
    if showBattlePointNum == nil then
        showBattlePointNum = 0
    end
    DetailBattlePoint:setText(showBattlePointNum)

end


--添加一个详情中 武侠头像
function AddOneHero(iconX, iconY, iconW, iconH, key, leaderFlag)
    local cardData = DetailInfoData.user_card[tostring(key)]
    if (cardData == nil or cardData.cardId == nil) then
        local baseview = AddView( CardIconView, "itembaseview", iconX, iconY, iconW, iconH, false, false )
        local heroframe = AddImageView(baseview, "frame", 0, 0, iconW, iconH, false, false, false, "png/ui/frames/hero_frame_empty.png", true)
        return
    end

    local str = DataCenterGetBattleAttribFromTmpDataBase(key)
    local tbl = json4lua_decode(str)
    CurBattlePoint = CurBattlePoint + tbl["BATTLE_RATING"]


    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardData.cardId)
    local data = json4lua_decode( json )

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]

    local baseview = AddView( CardIconView, "itembaseview", iconX, iconY, iconW, iconH, false, false )

    --local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    -- if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
    --     qualityType = "green"
    -- elseif maxStarLevel == 4 then
    --     qualityType = "blue"
    -- elseif maxStarLevel == 5 then
    --     qualityType = "purple"
    -- end

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        if key == 111 then
            local resID = GetDataFromDataCenterByKey("pet_skin&&"..cardData.data.skinId.."&&resID2")
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        else
            ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        end
        local heroicon = AddImageView(baseview, "icon", 4, 4, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, iconW, iconH, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    local herobottomview = AddView(baseview, "bottomview", 10, iconH-15, 84, 19, false, false)


    local posX = 0
    local starUrl = ""
    local starView = nil
    local starCount = data.starLevel
    
    
    if starCount < 6 then
        if maxStarLevel > 5  then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            posX = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX,  0- 4, 22, 22, false, false, false, starUrl, true)
            else
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            end
            posX = posX + 18
        end
    end
    if data.starLevel > 5 then
        posX = 18 * 5
    end
    herobottomview:setSize(posX,19)
    herobottomview:setX( (iconW - posX)/2 )

    if (leaderFlag == true) then
        AddImageView(baseview, "teamIcon", 58, 0,  41, 43, false, false, false, "png/ui/icons/team_flag.png")
    end

    local ClickButton = AddButtonView( baseview, key, 0, 0, iconW, iconH, "OnHeroItemClicked", "", 10, ffffff, false)
end

ShowDetailFlag = false
--点击详情中武侠头像
function OnHeroItemClicked(btn)
    local tag = btn:getTag()
    if tag == "111" then
        ShowDetailFlag = true
        --UIMainFrame:setHide(true)
        local bos0 = ByteArrayOutputStream()
        XCLOG("OK SHOW DetailInfoData.user_card[tag]" .. json4lua_encode(DetailInfoData.user_card[tag]))
        XCLOG("OK SHOW DetailInfoData.player_info.heroPoints[6])" .. json4lua_encode(DetailInfoData.player_info.heroPoints[6]))
        if DetailInfoData.player_info.heroPoints[6] == nil then
            DetailInfoData.player_info.heroPoints[6] = 0
        end
        bos0:writeUTF8(json4lua_encode(DetailInfoData.user_card[tag]))
        bos0:writeInt(json4lua_encode(DetailInfoData.player_info.heroPoints[6])) 

        local bin0 = OutputStreamToInputStream(bos0)    
        sendEvent(EVENT_SEND_PET_DATA_TO_PETINFOVIEW, bin0, "PetInfoWindow", true)

        local bos2 = ByteArrayOutputStream()
        bos2:writeUTF8("PetInfoWindow")
        bos2:writeBool(true)
        bos2:writeBool(true)
        local bis2 = OutputStreamToInputStream(bos2)
        sendEvent(EVENT_OPEN_WINDOW, bis2, "UIMainView")
    else
        ShowDetailFlag = true
        DataCenterSetupTmpDataBase(json4lua_encode(DetailInfoData))
        local curHeroId = tag
        XCLOG("OnHeroItemClicked   curHeroId : " .. curHeroId)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( curHeroId )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_FRIEND_HERO_INFO_ID, bis, "HeroFullInfoWindow" )
        local bos3 = ByteArrayOutputStream()
        bos3:writeUTF8( "HeroFullInfoWindow" )
        bos3:writeBool( true )
        bos3:writeBool( true )
        bos3:writeBool( true )
        local bis3 = OutputStreamToInputStream( bos3 )
        sendEvent( EVENT_OPEN_WINDOW, bis3, "UIMainView")
    end
end




function ViewPlayShow(view, curX, targetX, compFunc)
    local curY = view:getY()
    view:setPositionTrans(curX, curY, targetX, curY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "", compFunc, 0.5)
    view:setHide(false)
end


function HideDetailView()
    AddFriendToList()
    ViewPlayShow(DetailInfoView, DetailInfoViewOldX, 640, "")
    ViewPlayShow(RightPartView, -640, RightPartViewOldX, "ShowRightViewEnd")
end

function ShowRightViewEnd()
    RightPartView:setHide(false)
    DetailInfoView:setHide(true)
end


function OnDeleteFriend()

    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendListWindow&&checkDeleteFriendTip"), GetMultiLang("ml_FriendListWindow&&delete"), nil, DeleteFriendStart)
end

--调用删除好友接口
function DeleteFriendStart()
    MainWindow:setEnable(false)
    local data = FriendsData[CurSelectKey]

    local DataTable = {}
    DataTable[1] = "Msg.removeFriend"
    DataTable[2] = {data.uid}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "DeleteFriendEnd", 1)

end

--删除好友接口回调
function DeleteFriendEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then
        table.remove(FriendsData, CurSelectKey)
        OnGoBackButtonPressed()
    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end

--点击切磋按钮
function OnOfflinePVPButtonPressed()
    local data = FriendsData[CurSelectKey]

    if data~=nil and data.uid~=nil then
        XCLOG( "OnOfflinePVPButtonPressed data.uid : " .. tostring(data.uid) ) 
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( tostring(data.uid) )
        local bis = OutputStreamToInputStream( bos )

        sendEvent( EVENT_SHOW_OFFLINE_PVP_CONFIRM_WINDOW, bis, "MessageLayer" )
    end
end

function OnPrivateMessageButtonPressed( self )
    if GetUserVipLevel() < ChatVipLimitLevel then
        ShowFloatMessageGroup(GetMultiLang2("ml_ChatingRoomWindow&&chatVipLevelLimit", 1, ChatVipLimitLevel), 1.0)
        return
    end
    local data = FriendsData[CurSelectKey]
    XCLOG("PrivateMessage.."..tostring(json4lua_encode(data)))
    if data ~= nil and data.uid ~= nil then
        local messageData = {}
        messageData.uid = data.uid
        messageData.name = data.player_info.customName
        XCLOG("messageData.."..json4lua_encode(messageData))
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( json4lua_encode(messageData) )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_PRIVATE_MESSAGE_FRIEND_ENEMY_INFO, bis, "ChatingRoomWindow")
    end
end

function OnGoBackButtonPressed()
    if (DetailInfoFlag) then
        DetailInfoFlag = false

        HideDetailView()
        return
    end


    WantOpenWindowName = "FriendManagerWindow"
    AnimationOnHide()

end

function OnFlowerRankingButtonPressed( ... )
    ShowWindowByName("FlowerRankingListView",true)
end

function GetUserVipLevel()
    local vipPoint = GetDataFromDataCenterByKey("UserArchive&&player_info&&vipPoint")
    local vipLevel = DataCenterVipExp2Level(vipPoint)
    return vipLevel
end

-- *************************************************
-- onEvent Functions
-- *************************************************

































