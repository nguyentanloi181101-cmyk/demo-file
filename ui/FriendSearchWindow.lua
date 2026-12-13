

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
CurTargetName = nil
SearchListData = nil

SearchListShowFlag = nil
DetailInfoFlag = nil

RightPartViewOldX = nil
RightPartViewOldY = nil
SearchListViewOldX = nil
DetailInfoViewOldX = nil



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


--- 获取utf8编码字符串正确长度的方法
-- @param str
-- @return number
function utfstrlen(str)
    local len = #str;
    local left = len;
    local cnt = 0;
    local arr={0,0xc0,0xe0,0xf0,0xf8,0xfc};
    while left ~= 0 do
        local tmp=string.byte(str,-left);
        local i=#arr;
        while arr[i] do
            if tmp>=arr[i] then left=left-i;break;end
            i=i-1;
        end
        cnt=cnt+1;
    end
    return cnt;
end



-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    if (ShowDetailFlag == true) then
        ShowDetailFlag = false
        DetailInfoFlag = true
        return
    end


    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()
    SearchListShowFlag = false
    DetailInfoFlag = false

    if (ShowDetailFlag == false) then

        thisGroup:ReleaseAllDynamicImage()
    end

end

function onLoad()
	GeneralInitialization()



end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    SearchListView = MainWindow_SearchListView
    DetailInfoView = MainWindow_DetailInfoView
    PlayerView = MainWindow_DetailInfoView_PlayerView
    CardIconView = MainWindow_DetailInfoView_HerosView_CardIconView
    LeaderSkillDesc = MainWindow_DetailInfoView_HerosView_LeaderSkillDesc

    DetailLevel = MainWindow_DetailInfoView_HerosView_Level
    DetailName = MainWindow_DetailInfoView_HerosView_Name
    DetailVipView = MainWindow_DetailInfoView_HerosView_VipLevelView
    DetailArenaName = MainWindow_DetailInfoView_HerosView_OfficialStageName
    DetailBattlePoint = MainWindow_DetailInfoView_HerosView_BattlePoint
    OfficialStageToken = MainWindow_DetailInfoView_HerosView_OfficialStageToken

    LeaderSkillQualityIcon = MainWindow_DetailInfoView_HerosView_LeaderSkillQualityIcon

    SearchNameEditor = MainWindow_RightPart_SearchNameEditor
    SearchNameInfo = MainWindow_RightPart_SearchNameInfo
    SearchNameBg = MainWindow_RightPart_SearchNameBg
    SearchNameBtn = MainWindow_RightPart_SearchNameBtn

    SearchIDEditor = MainWindow_RightPart_SearchIDEditor

    OfflinePVPButtonView = MainWindow_DetailInfoView_OfflinePVPButtonView
    OfflinePVPButtonLabel = MainWindow_DetailInfoView_OfflinePVPButtonView_Content
    OfflinePVPButtonLabel:setTouchEnable(0)

    RightPartViewOldX = RightPartView:getX()
    RightPartViewOldY = RightPartView:getY()
    SearchListViewOldX = SearchListView:getX()
    DetailInfoViewOldX = DetailInfoView:getX()

    InitXmlAllText()
    InitDeleteButtonView( )
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_RightPart_SearchNameInfo:setText(GetMultiLang("ml_FriendSearchWindow&&tipInfo1"))
    MainWindow_RightPart_SearchIDInfo:setText(GetMultiLang("ml_FriendSearchWindow&&tipInfo2"))
    MainWindow_DetailInfoView_HerosView_BattlePointLabel:setText(GetMultiLang("ml_EndBattleWindow&&fightPoint"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_FriendSearchWindow&&searchPlayer"))
    OfflinePVPButtonLabel:setText( GetMultiLang("ml_GeneralLang&&offline_pvp_battle") )
end

--初始化删除好友按钮和切磋按钮的位置
function InitDeleteButtonView( )
    if CanShowOfflinePVPButton()==true then
        OfflinePVPButtonView:setHide(false)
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
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )


    do return end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( WantOpenWindowName )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")


end





function InitView()
    SearchListView:setHide(true)
    DetailInfoView:setHide(true)
    RightPartView:setHide(false)

    SearchNameEditor:setText("")
    SearchIDEditor:setText("")
    RightPartView:setPosition(0, RightPartViewOldY)
end

--点击搜索按钮 uid
function OnSearchByIdClick()
    CurTargetId = SearchIDEditor:getText()

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&hashKey")
    if (CurTargetId == json4lua_decode(jsonStr)) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendSearchWindow&&noPlayer"), nil, nil, nil, nil, false)
        return
    end

    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.searchUserByUid"
    DataTable[2] = {CurTargetId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SearchByNameEnd", 1)
end

--点击搜索按钮 名字关键字
function OnSearchByNameClick()
    CurTargetName = SearchNameEditor:getText()

    if (utfstrlen(CurTargetName) <= 1) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_FriendSearchWindow&&keyLenLimit", 1, 2), nil, nil, nil, nil, false)
        return
    end


    MainWindow:setEnable(false)

    local DataTable = {}
    DataTable[1] = "User.searchUser"
    DataTable[2] = {CurTargetName}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SearchByNameEnd", 1)

end


--搜索名称 接口回调
function SearchByNameEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "SearchByNameEnd str : " .. str )

    if (ec == 0) then


        SearchListData = json4lua_decode(str)
        for key, value in pairs(SearchListData) do
            ShowSearchList()
            break
        end

        if (SearchListShowFlag ~= true) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendSearchWindow&&noPlayer"), nil, nil, nil, nil, false)
        end

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end

--显示搜索结果 列表
function ShowSearchList()
    SearchListShowFlag = true

    AddPlayerToList()

    RightPartView:setPosition(0, RightPartViewOldY)

    ViewPlayShow(RightPartView, RightPartViewOldX, -640, "")
    ViewPlayShow(SearchListView, 640, SearchListViewOldX, "SearchListShowEnd")
end

--隐藏详情界面
function HideDetailView()
    SearchListShowFlag = true

    AddPlayerToList()

    ViewPlayShow(DetailInfoView, DetailInfoViewOldX, 640, "")
    ViewPlayShow(SearchListView, -640, SearchListViewOldX, "SearchListShowEnd")
end


function SearchListShowEnd()
    RightPartView:setHide(true)
    DetailInfoView:setHide(true)
    SearchListView:setHide(false)
end

--添加数据到list
function AddPlayerToList()
    local listBgWidth = 557
    local listBgHeight = 150
    local gapX = 20
    local gapY = 20

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 41
    local itemOffsetY  = 0
    local xNum = 1

    SearchListView:deleteAllSubView()


    local arr = ChangeArrData(SearchListData)


    local i = 1
    local j = 1

    for k=1, #arr do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 41
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    SearchListView:setSize(SearchListView:getWidth(), SearchListView:getHeight())

end

--添加一个到list
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)

    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


    local baseview = AddView( SearchListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (targetView ~= nil) then
        baseview = targetView
    end
    AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_message_bg.png", true)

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

    AddLabelView(baseview, "levelLabel", 20, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang2("ml_SelectPartnerWindow&&level",1,playerInfo.level) )
   -- if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
        AddImageView(baseview, "vipIcon", 105, 12,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
  --  end
    AddLabelView(baseview, "nameLabel", 147, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, playerInfo.customName)


    local arenaLv = playerInfo.title
    if (arenaLv == 0) then
        arenaLv = 1
    end
    
    local alianceJson = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info")
    XCLOG("alianceJsonxxxx:"..tostring(json4lua_encode(data)))
    if data.alliance_id ~= 0 then
        AddLabelView(baseview, "titleLabel", 430, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, data.alliance_name)
        AddImageView(baseview, "arenaIcon", 395, 11,  28,  28, false, false, false, "png/ui/alliance/allianceIcon/icon_" .. data.alliance_icon..".png", true)
    else
        AddLabelView(baseview, "titleLabel", 452, 13, 40, 22, AlignRight, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_FriendListWindow&&NoneAlliance"))
    end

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
        starCount = starCount
        maxStarLevel = maxStarLevel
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

    if (targetView == nil) then
        local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnDetailInfoClick")
        btn:setDefaultClick(false)
    end

    local btn = AddButtonView( baseview, key, 370, 58,  157,  80, "SendFriendMsg", "", 10, ffffff, false, nil, "png/ui/generalButtons/add_friend_btn.png", "png/ui/generalButtons/add_friend_btn_on.png")
    btn:setDefaultClick(false)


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

    end

    return arr
end



--点击调用获取详情接口
function OnDetailInfoClick(btn)


    CurSelectKey = tostring(btn:getTag())

    local DataTable = {}
    DataTable[1] = "User.viewUserDetail"
    DataTable[2] = {CurSelectKey}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CallEnd", 1)

end


Aliance_Name = nil
Aliance_Icon = nil
--详情接口 回调
function CallEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then
        DetailInfoData = json4lua_decode(str)
        if DetailInfoData.alliance_id ~= 0 then
            Aliance_Name = DetailInfoData.alliance_name
            Aliance_Icon = "png/ui/alliance/allianceIcon/icon_" .. DetailInfoData.alliance_icon..".png"
        else
            Aliance_Name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
            Aliance_Icon = ""
        end
        ShowDetailInfoView()
        for key, value in pairs(DetailInfoData) do
            XCLOG("key _____ " .. key)
        end
    else
        ShowErrorCodeMessage(ec)
    end

end

--显示详情
function ShowDetailInfoView()
    DetailInfoFlag = true

    PlayerView:deleteAllSubView()
    AddOneItem(0, 0, 557, 150, CurSelectKey, SearchListData[CurSelectKey], PlayerView)
    SetDetailInfoView()

    ViewPlayShow(SearchListView, SearchListViewOldX, -640, "")
    ViewPlayShow(DetailInfoView, 640, DetailInfoViewOldX, "DetailInfoViewShowEnd")
end

function DetailInfoViewShowEnd()
    RightPartView:setHide(true)
    SearchListView:setHide(true)
    DetailInfoView:setHide(false)
end



--设置详情view
function SetDetailInfoView()
    CardIconView:deleteAllSubView()

    local playerInfo = DetailInfoData.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    DetailLevel:setText( GetMultiLang2( "ml_SelectPartnerWindow&&level" , 1, playerInfo.level))
    DetailName:setText(playerInfo.customName)

    DetailVipView:deleteAllSubView()


    AddImageView(DetailVipView, "vipIcon", 0, 0,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
  
    DetailArenaName:setText(Aliance_Name)
    OfficialStageToken:setImage(Aliance_Icon)
    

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

--点击队伍详情头像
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

    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end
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
    starCount = starCount 
    maxStarLevel = maxStarLevel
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




function ViewPlayShow(view, curX, targetX, compFunc)
    local curY = view:getY()
    view:setPositionTrans(curX, curY, targetX, curY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.4, 0, "", "", compFunc, 0.5)
    view:setHide(false)
end

function ShowRightViewEnd()
    RightPartView:setHide(false)
    SearchListView:setHide(true)
    DetailInfoView:setHide(true)
end

--发送申请好友接口
function SendFriendMsg(btn)
    CurSelectKey = tostring(btn:getTag())

    local DataTable = {}
    DataTable[1] = "Msg.sendFriendMsg"
    DataTable[2] = {CurSelectKey}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendFriendMsgEnd", 1)

end

--申请好友接口回调
function SendFriendMsgEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )
    if (ec == 0) then

        local message = nil
        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            message = GetMultiLang("ml_FriendListWindow&&targetFriendMax")
        elseif (tmpTable.flag == 2) then
            message = GetMultiLang("ml_FriendListWindow&&yourFriendMax")
        elseif (tmpTable.flag == 3) then
            message = GetMultiLang("ml_FriendListWindow&&hasFriend")
        else
            message = GetMultiLang("ml_FriendListWindow&&applySuccess")
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, BackHomeView, nil, false)

        XCLOG( " SendFriendMsgEnd ")

    else
        ShowErrorCodeMessage(ec)
    end

end

--键盘出现时
function OnSearchIDKeyboardShow()

    RightPartView:setPositionTrans(0, RightPartViewOldY, 0, RightPartViewOldY-265, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)

    SearchNameInfo:setHide(true)
    SearchNameBg:setHide(true)
    SearchNameEditor:setHide(true)
    SearchNameBtn:setHide(true)

    -- MainWindow:setY(-230)
end


--键盘小时时
function OnSearchIDKeyboardHide()

    RightPartView:setPositionTrans(0, RightPartViewOldY-265, 0, RightPartViewOldY, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
    -- MainWindow:setY(0)

    SearchNameInfo:setHide(false)
    SearchNameBg:setHide(false)
    SearchNameEditor:setHide(false)
    SearchNameBtn:setHide(false)
end


ShowDetailFlag = false
--点击详情队伍中 武侠头像时
function OnHeroItemClicked(btn)
    local tag = btn:getTag()
    if tag == "111" then
        ShowDetailFlag = true
        --UIMainFrame:setHide(true)
        local bos0 = ByteArrayOutputStream()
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



function OnGoBackButtonPressed()
    if (DetailInfoFlag) then
        DetailInfoFlag = false

        HideDetailView()
        return
    end

    if (SearchListShowFlag) then
        SearchListShowFlag = false

        ViewPlayShow(SearchListView, SearchListViewOldX, 640, "")
        ViewPlayShow(RightPartView, -640, RightPartViewOldX, "ShowRightViewEnd")

        return
    end


    WantOpenWindowName = "FriendManagerWindow"
    AnimationOnHide()

end

--点击切磋按钮
function OnOfflinePVPButtonPressed()
    if CurSelectKey~=nil then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( tostring(CurSelectKey) )
        local bis = OutputStreamToInputStream( bos )

        sendEvent( EVENT_SHOW_OFFLINE_PVP_CONFIRM_WINDOW, bis, "MessageLayer" )
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************































