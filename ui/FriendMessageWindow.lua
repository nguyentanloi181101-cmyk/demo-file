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
-- ************************************************************************************************************************************



WantOpenWindowName = nil

DetailInfoFlag = nil
DetailInfoViewOldX = nil
RightPartViewOldX = nil

MaxMsgId = 0
AllListView = {}
AllListIndex = 1
MsgDetailData = {}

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
    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()

    DetailInfoFlag = false
    MsgDetailData = nil
    MsgDetailData = {}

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

    DetailInfoViewOldX = DetailInfoView:getX()
    RightPartViewOldX = RightPartView:getX()


    thisGroup:addListener("NetWork")

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_DetailInfoView_HerosView_BattlePointLabel:setText(GetMultiLang("ml_EndBattleWindow&&fightPoint"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_FriendManagerWindow&&friendMsg"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
        RightPartView:deleteAllSubView()
        AllListView = nil
        AllListView = {}

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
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

end

function InitData()
    -- SendFriendMsg()
    InitMessageData()
end

UserMsgData = nil
UserMsgSubData = nil
--获取消息数据

function InitMessageData()

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_msg")

    if (json ~= nil) then
        XCLOG("InitMessageData   json >>>> " .. json)
        UserMsgData = json4lua_decode( json )
    end
    if (UserMsgData == nil) then
        UserMsgData = {}
    end

    UserMsgSubData = {}


    for key, value in pairs(UserMsgData) do

        if ((value.type == 1) or (value.type == 2 and value.params and value.params.isWin == 1))  or (value.type == 4) then
            UserMsgSubData[key] = value
        end

    end


    XCLOG("UserMsgData >>> " .. json4lua_encode(UserMsgData))
    XCLOG("UserMsgSubData >>> " .. json4lua_encode(UserMsgSubData))

end


--初始化view 并发送后台 当前查看的消息的最高id（红点用）
function InitView()

    DetailInfoView:setHide(true)
    RightPartView:setHide(false)

    MaxMsgId = 0

    AddMessageToList()

    local DataTable = {}
    DataTable[1] = "Msg.viewMsgs"
    DataTable[2] = {MaxMsgId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "ViewMsgSendEnd", 1)
end

function ViewMsgSendEnd(event , is)
    DataCenterUpdateUserArchiveObject("UserArchive&&viewMsgIndex", MaxMsgId)
end

--添加数据到list
function AddMessageToList()
    local listBgWidth = 557
    local listBgHeight = 150
    local gapX = 20
    local gapY = 20

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 40
    local itemOffsetY  = 0
    local xNum = 1

    -- RightPartView:deleteAllSubView()

	AllListIndex = 1
    local data = UserMsgSubData --UserMsgData


    local arr = ChangeArrData(data)

    local i = 1
    local j = 1

    for k=1, #arr do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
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
    
    
    local listLen = #AllListView
    local arrLen = #arr
    local tmpLen = listLen - arrLen
    if (tmpLen > 0) then
    	for i = 1, tmpLen do
    	
    		DeleteListView(arrLen+1)
    	end
    end
end

--添加一条到list
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)

  --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40

	XCLOG("AddOneItem  >>>  data : " .. tostring(json4lua_encode(data)))

    local baseview = nil
    if (targetView ~= nil) then
        XCLOG("targetView ~= nil  >>>  ")
        baseview = targetView
    else
        XCLOG("targetView == nil  >>>  ")
		
		if (AllListView[AllListIndex] == nil) then
			baseview = AddView( RightPartView, "itembaseview" .. AllListIndex,  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )

			AllListView[AllListIndex] = {}
			AllListView[AllListIndex]["key"] = key
			AllListView[AllListIndex]["tag"] = "itembaseview" .. AllListIndex
			AllListView[AllListIndex]["baseview"] = baseview
			AllListView[AllListIndex]["px"] = itemOffsetX
			AllListView[AllListIndex]["py"] = listRowY


		else
			XCLOG("RefreshOneItem  >>>  ")
			RefreshOneItem(key, data)
			return
		end
 		

    end

    XCLOG("ADD VIEW !!!!! "  .. AllListIndex)



    local playerInfo = data.targetUser.player_info

	local msgView = AddView( baseview, "msgView",  0,  0,  listBgWidth,  listBgHeight, false, false )
	local msgBgImg = AddImageView(msgView, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_message_bg.png")
	local msgLabel = AddLabelView(msgView, "msgLabel", 120, 80, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_FriendMessageWindow&&applyInfo"))
	
	local enemyView = AddView( baseview, "enemyView",  0,  0,  listBgWidth,  listBgHeight, false, false )
	local enemyBgImg = AddImageView(enemyView, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/enemy_list_bg.png")
	local enemyLabel1 = AddLabelView(enemyView, "enemyLabel1", 120, 60, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, "")
	local enemyLabel2 = AddLabelView(enemyView, "enemyLabel2", 120, 100, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, "")

    if (data.type == 1) then
    	msgView:setHide(false)
    	enemyView:setHide(true)

        -- local msgBgImg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/friend_message_bg.png")
        -- local msgLabel1 = AddLabelView(baseview, "addLabel", 120, 80, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, "申请加你为好友")
    else
    	msgView:setHide(true)
    	enemyView:setHide(false)
    	


--        AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, "png/ui/generalBackground/enemy_list_bg.png")

        local tmpText1 = nil
        local tmpText2 = nil
        XCLOG("data  json >>>  "  .. json4lua_encode(data))
        if (data.params and data.params.isWin == 1) then

            tmpText1 = GetMultiLang("ml_FriendMessageWindow&&pvpFail")
            tmpText2 = GetMultiLang2("ml_FriendMessageWindow&&pvpFail2", 2, data.params.oldRank, data.params.newRank)
        elseif data.type == 4 then
            msgView:setHide(false)
            enemyView:setHide(true)
            msgLabel:setText(GetMultiLang("ml_ActivitysWindow&&HelpFriend"))
        else

            tmpText1 = GetMultiLang("ml_FriendMessageWindow&&pvpWin")
            tmpText2 = GetMultiLang2("ml_FriendMessageWindow&&pvpWin2", 1, playerInfo.customName)
        end

		--enemyLabel1:setText(tmpText1)
		--enemyLabel2:setText(tmpText2)

--        AddLabelView(baseview, "addLabel", 120, 60, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, tmpText1)
--        AddLabelView(baseview, "addLabel", 120, 100, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, tmpText2)
    end


    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    local curHeroBaseData = nil
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. playerInfo.currLeader)
    if (json ~= nil) then
         XCLOG("playerInfo.currLeader  add oneItem  >>>  " .. json)
        curHeroBaseData = json4lua_decode( json )
    end



    local playerLevelLabel = AddLabelView(baseview, "levelLabel", 20, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_EndBattleWindow&&levelTitle") .. playerInfo.level)
    -- if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
    local vipImg = AddImageView(baseview, "vipIcon", 105, 12,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png")
    -- end
    local playerNameLabel = AddLabelView(baseview, "nameLabel", 147, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, playerInfo.customName)

    local arenaLv = playerInfo.title
    if (arenaLv == 0) then
        arenaLv = 1
    end
    


    local alianceData = {}
    if (data.targetUser.alliance_info.alliance_id ~= nil and data.targetUser.alliance_info.alliance_id ~= 0) then
        alianceData.name = data.targetUser.alliance_info.alliance_name
        alianceData.icon = "png/ui/alliance/allianceIcon/icon_" .. data.targetUser.alliance_info.alliance_icon..".png"
    else
        alianceData.name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
        alianceData.icon = ""
    end

    XCLOG("")

    local arenaNameLabel = AddLabelView(baseview, "titleLabel", 400, 13, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, alianceData.name)
    local arenaIconImg = AddImageView(baseview, "arenaIcon", 365, 11,  28,  28, false, false, false, alianceData.icon,true)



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

        local herobg = AddImageView(baseview, "herobg", 1+heroIconOffX, 2+heroIconOffY, 100, 100, false, false, false, heroBgUrl)
        local imageUrl = ""
        if (curHeroBaseData.resID ~= nil and curHeroBaseData.resID ~= "") then
            imageUrl = "png/role/" .. RoleResIDFilter(curHeroBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"

        end
        local heroicon = AddImageView(baseview, "heroicon", 4+heroIconOffX, 4+heroIconOffY, heroItemWidth - 9, heroItemHeight -9, false, false, false, imageUrl)
        local heroframe = AddImageView(baseview, "heroframe", 0+heroIconOffX, 0+heroIconOffY, heroItemWidth, heroItemHeight, false, false, false, heroFrameUrl)
        local elementIcon = AddImageView(baseview, "elementIcon",3+heroIconOffX, 3+heroIconOffY,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png")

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

		if (targetView == nil) then
			AllListView[AllListIndex]["herobg"] = herobg
			AllListView[AllListIndex]["heroicon"] = heroicon
			AllListView[AllListIndex]["heroframe"] = heroframe
			AllListView[AllListIndex]["elementIcon"] = elementIcon
            AllListView[AllListIndex]["herobottomview"] = herobottomview
		end

    end


    local detailBtn = nil
    if (targetView == nil) then
        detailBtn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnDetailInfoClick", 0)
        detailBtn:setDefaultClick(false)
    end

	
	local acceptBtn = AddButtonView( baseview, key, 350, 58,  96,  72, "OnAcceptClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/accept_btn.png", "png/ui/generalButtons/accept_btn_on.png")
    acceptBtn:setDefaultClick(false)
    local deleteBtn = AddButtonView( baseview, key, 450, 58,  96,  72, "OnDeleteClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/decline_btn.png", "png/ui/generalButtons/decline_btn_on.png")
    deleteBtn:setDefaultClick(false)
	
	local addEnemyBtn = AddButtonView( baseview, key, 370, 58,  157,  80, "OnAddEnemyClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/add_enemy_btn.png", "png/ui/generalButtons/add_enemy_btn_on.png")
    addEnemyBtn:setDefaultClick(false)

	


	if (targetView == nil) then
	
		AllListView[AllListIndex]["msgView"] = msgView
		AllListView[AllListIndex]["msgBgImg"] = msgBgImg
		AllListView[AllListIndex]["msgLabel"] = msgLabel
		AllListView[AllListIndex]["enemyView"] = enemyView
		AllListView[AllListIndex]["enemyBgImg"] = enemyBgImg
		AllListView[AllListIndex]["enemyLabel1"] = enemyLabel1
		AllListView[AllListIndex]["enemyLabel2"] = enemyLabel2

		AllListView[AllListIndex]["playerLevelLabel"] = playerLevelLabel
		AllListView[AllListIndex]["vipImg"] = vipImg
		AllListView[AllListIndex]["playerNameLabel"] = playerNameLabel
		AllListView[AllListIndex]["arenaNameLabel"] = arenaNameLabel
		AllListView[AllListIndex]["arenaIconImg"] = arenaIconImg

		AllListView[AllListIndex]["detailBtn"] = detailBtn
		AllListView[AllListIndex]["acceptBtn"] = acceptBtn
		AllListView[AllListIndex]["deleteBtn"] = deleteBtn
		AllListView[AllListIndex]["addEnemyBtn"] = addEnemyBtn
	end

    if (data.type == 1) then
    	acceptBtn:setHide(false)
    	deleteBtn:setHide(false)
--        AddButtonView( baseview, key, 350, 58,  96,  72, "OnAcceptClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/accept_btn.png", "png/ui/generalButtons/accept_btn_on.png")
--        AddButtonView( baseview, key, 450, 58,  96,  72, "OnDeleteClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/decline_btn.png", "png/ui/generalButtons/decline_btn_on.png")
    	addEnemyBtn:setHide(true)
    elseif (data.type == 4) then
        acceptBtn:setHide(false)
        deleteBtn:setHide(false)
        addEnemyBtn:setHide(true)
    else
    	addEnemyBtn:setHide(false)
--        AddButtonView( baseview, key, 370, 58,  157,  80, "OnAddEnemyClicked", "", 10, ffffff, false, nil, "png/ui/generalButtons/add_enemy_btn.png", "png/ui/generalButtons/add_enemy_btn_on.png")
		acceptBtn:setHide(true)
    	deleteBtn:setHide(true)
    end


    if (data.id > MaxMsgId) then

        MaxMsgId = data.id
    end


	AllListIndex = AllListIndex + 1
end


--刷新
function RefreshOneItem(key, data)

    local heroItemWidth = 105
    local heroItemHeight = 105

    local heroIconOffX = 7
    local heroIconOffY = 40


	local curUI = AllListView[AllListIndex]
	
		AllListView[AllListIndex]["key"] = key

    local playerInfo = data.targetUser.player_info


    if (data.type == 1) then
    	curUI.msgView:setHide(false)
    	curUI.enemyView:setHide(true)

    else
    	curUI.msgView:setHide(true)
    	curUI.enemyView:setHide(false)
    	

        local tmpText1 = nil
        local tmpText2 = nil
        if (data.params and data.params.isWin == 1) then

            tmpText1 = GetMultiLang("ml_FriendMessageWindow&&pvpFail")
            tmpText2 = GetMultiLang2("ml_FriendMessageWindow&&pvpFail2", 2, data.params.oldRank, data.params.newRank)
        elseif data.type == 4 then
        
            curUI.msgView:setHide(false)
            curUI.enemyView:setHide(true)
            curUI.msgLabel:setText(GetMultiLang("ml_ActivitysWindow&&HelpFriend"))
        else

            tmpText1 = GetMultiLang("ml_FriendMessageWindow&&pvpWin")
            tmpText2 = GetMultiLang2("ml_FriendMessageWindow&&pvpWin2", 1, playerInfo.customName)
        end

		curUI.enemyLabel1:setText(tmpText1)
		curUI.enemyLabel2:setText(tmpText2)

    end


    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    local curHeroBaseData = nil
    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. playerInfo.currLeader)

    if (json ~= nil) then
        XCLOG("playerInfo.currLeader  >>>  " .. json)
        curHeroBaseData = json4lua_decode( json )
    end



    curUI.playerLevelLabel:setText(GetMultiLang("ml_EndBattleWindow&&levelTitle") .. playerInfo.level) 
    -- if (playerInfo.vipPoint ~= nil and playerInfo.vipPoint > 0) then
    curUI.vipImg:setImage("png/arena/v" .. vipLevel .. ".png")
    -- end
    curUI.playerNameLabel:setText(playerInfo.customName)


    --local alianceJson = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info")
    XCLOG("alianceJsonxxxx:"..tostring(json4lua_encode(data)))
    local alianceData = {}
    if data.targetUser.alliance_info.alliance_id ~= nil and data.targetUser.alliance_info.alliance_id ~= 0 then
        alianceData.name = data.targetUser.alliance_info.alliance_name
        alianceData.icon = "png/ui/alliance/allianceIcon/icon_" .. data.targetUser.alliance_info.alliance_icon..".png"
    else
        alianceData.name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
        alianceData.icon = ""
    end

    curUI.arenaNameLabel:setText(alianceData.name) 
    curUI.arenaIconImg:setImage(alianceData.icon)
    
    if (curHeroBaseData ~= nil) then

        local dataType = CARD_ELEMENT_DICT[curHeroBaseData.elementAttr]

        local imageUrl = ""
        if (curHeroBaseData.resID ~= nil and curHeroBaseData.resID ~= "") then
            imageUrl = "png/role/" .. RoleResIDFilter(curHeroBaseData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"


        end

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


        thisGroup:RetainDynamicImage("png/ui/frames/" .. dataType .. "_bg.png")
        thisGroup:RetainDynamicImage(imageUrl)
        thisGroup:RetainDynamicImage("png/ui/frames/" .. dataType .. "_frame.png")
        thisGroup:RetainDynamicImage("png/ui/icons/element_" .. dataType .. ".png")

        curUI.herobg:setDynamicImage(heroBgUrl)
        curUI.heroicon:setDynamicImage(imageUrl)
        curUI.heroframe:setDynamicImage(heroFrameUrl)
        curUI.elementIcon:setDynamicImage("png/ui/icons/element_" .. dataType .. ".png")

        local herobottomview = curUI.herobottomview
        herobottomview:deleteAllSubView()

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



    curUI.detailBtn:setTag(key)
	curUI.acceptBtn:setTag(key)
    curUI.deleteBtn:setTag(key)

	curUI.addEnemyBtn:setTag(key)


    if (data.type == 1) or (data.type == 4) then
    	curUI.acceptBtn:setHide(false)
    	curUI.deleteBtn:setHide(false)
    	curUI.addEnemyBtn:setHide(true)
    else
    	curUI.addEnemyBtn:setHide(false)
		curUI.acceptBtn:setHide(true)
    	curUI.deleteBtn:setHide(true)
    end

    if (data.id > MaxMsgId) then

        MaxMsgId = data.id
    end


	AllListIndex = AllListIndex + 1
	
end

--删除一条 从list
function DeleteListViewByKey(key)
	
	local len =  #AllListView
	for i=1, len do
	
		if (AllListView[i]["key"] == key) then
            -- table.remove(AllListView, i)
			DeleteListView(i)
			return
		end
	end
end


--删除一条 从list
function DeleteListView(index)

	if (AllListView[index] ~= nil) then
		local deleteTag = AllListView[index]["tag"]
		
		XCLOG("deleteTag >>>  " .. deleteTag)
		
		local len = #AllListView

		local curX = AllListView[index]["px"]
		local curY = AllListView[index]["py"]
		local curTag = AllListView[index]["tag"]
		local newX = curX
		local newY = curY
		local newTag = curTag
		
		RightPartView:deleteSubView(deleteTag)
		
		if (AllListView[index + 1] ~= nil) then
			for i = (index + 1), len do
				curX = AllListView[i]["px"]
				curY = AllListView[i]["py"]
				curTag = AllListView[i]["tag"]
				
				AllListView[i]["baseview"]:setPosition(newX, newY)
				AllListView[i]["px"] = newX
				AllListView[i]["py"] = newY
				AllListView[i]["baseview"]:setTag(newTag)
				AllListView[i]["tag"] = newTag

				newX = curX
				newY = curY
				newTag = curTag

			end
		end
		
		table.remove(AllListView, index)

	end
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
    return a.createTime > b.createTime
end


--点击允许
function OnAcceptClicked(btn)
    CurUserMsgKey = btn:getTag()
    if UserMsgSubData[tostring(CurUserMsgKey)].type == 4 then
        ProcessGeneralsDispatchMsgs(1)
    else
        AddFriend(1)
    end
end

--点击删除
function OnDeleteClicked(btn)
    CurUserMsgKey = btn:getTag()
    if UserMsgSubData[tostring(CurUserMsgKey)].type == 4 then
        ProcessGeneralsDispatchMsgs(0)
    else
        AddFriend(0)
    end
end
--调用援助好友
function ProcessGeneralsDispatchMsgs(clickType)
    MainWindow:setEnable(false)
    local id = UserMsgData[CurUserMsgKey].id
    local DataTable = {}
    DataTable[1] = "Msg.processGeneralsDispatchMsgs"
    DataTable[2] = {id, clickType}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "ProcessGeneralsDispatchMsgsCallBack", 1)
end

function ProcessGeneralsDispatchMsgsCallBack(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "AddFriendEnd   str : " .. str )
    if (ec == 0) then
        XCLOG("OK SHOW ProcessGeneralsDispatchMsgsCallBack" .. tostring(str))
        local tmpTable = json4lua_decode(str)

        UserMsgData[CurUserMsgKey] = nil
        UserMsgSubData[CurUserMsgKey] = nil

        local writeJson = nil
        local emptyFlag = true
        for key, value in pairs(UserMsgData) do
            emptyFlag = false
            break
        end

        if (emptyFlag) then
            XCLOG("emptyFlag == true！！！！")
            DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", "null")
        else
            local writeJson = json4lua_encode( UserMsgData )
            DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", writeJson)
        end

        DeleteListViewByKey(CurUserMsgKey)
          
        if (tmpTable.flag == 0) and tmpTable.rewards ~= nil then
            if tmpTable.rewards["21"] == 0 then
                ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ActivitysWindow&&HelpSendHeroMax"), nil ,nil, nil, nil, false)
            else
                local rewardsStr = GetRewardsString(str)
                local bos = ByteArrayOutputStream()
                bos:writeUTF8(rewardsStr)
                local bis = OutputStreamToInputStream(bos)
                sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
            end
            
        elseif (tmpTable.flag == 1) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ActivitysWindow&&TaskEnd"), nil ,nil, nil, nil, false)

        elseif (tmpTable.flag == 2) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ActivitysWindow&&HaveFriendHelp"), nil ,nil, nil, nil, false)

        elseif (tmpTable.flag == 3) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_ActivitysWindow&&NohaveHero"), nil ,nil, nil, nil, false)

        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

--调用添加好友接口
function AddFriend(clickType)

    MainWindow:setEnable(false)

    XCLOG("UserMsgData .... " .. json4lua_encode(UserMsgData))
    XCLOG("CurUserMsgKey ... " .. tostring(CurUserMsgKey))

    local id = nil

    id = UserMsgData[CurUserMsgKey].id


    local DataTable = {}
    DataTable[1] = "Msg.processFriendMsg"
    DataTable[2] = {id, clickType}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddFriendEnd", 1)

end

--添加好友回调
function AddFriendEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddFriendEnd   str : " .. str )
    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 0) then

            UserMsgData[CurUserMsgKey] = nil
            UserMsgSubData[CurUserMsgKey] = nil

            local writeJson = nil

            local emptyFlag = true
            for key, value in pairs(UserMsgData) do
                emptyFlag = false
                break
            end

            if (emptyFlag) then
                XCLOG("emptyFlag == true！！！！")
                DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", "null")

            else
                local writeJson = json4lua_encode( UserMsgData )
                DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", writeJson)
            end



			DeleteListViewByKey(CurUserMsgKey)
            --InitMessageData()
            --AddMessageToList()

            if (DetailInfoFlag) then
                OnGoBackButtonPressed()
            end


        elseif (tmpTable.flag == 1) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendMessageWindow&&targetFriendMax"), nil ,nil, nil, nil, false)

        elseif (tmpTable.flag == 2) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendMessageWindow&&yourFriendMax"), nil ,nil, nil, nil, false)

        elseif (tmpTable.flag == 3) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_FriendMessageWindow&&hasFriend"), nil ,nil, nil, nil, false)

        end

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end


--添加添加仇人
function OnAddEnemyClicked(btn)

    MainWindow:setEnable(false)

    CurUserMsgKey = btn:getTag()

    local DataTable = {}
    DataTable[1] = "Msg.addEnemy"
    DataTable[2] = {UserMsgData[CurUserMsgKey].id}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddEnemyEnd", 1)

end


--添加仇人 回调
function AddEnemyEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddEnemyEnd   str : " .. str )
    if (ec == 0) then

        UserMsgData[CurUserMsgKey] = nil
        UserMsgSubData[CurUserMsgKey] = nil

        local writeJson = nil

        local emptyFlag = true
        for key, value in pairs(UserMsgData) do
            emptyFlag = false
            break
        end

        if (emptyFlag) then
            XCLOG("emptyFlag == true！！！！")
            DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", "null")

        else
            local writeJson = json4lua_encode( UserMsgData )
            DataCenterUpdateUserArchiveObject("UserArchive&&user_msg", writeJson)
        end



		DeleteListViewByKey(CurUserMsgKey)
        --InitMessageData()
        --AddMessageToList()

        if (DetailInfoFlag) then
            OnGoBackButtonPressed()
        end

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)

end


--点删除按钮
function OnDetailInfoClick(btn)

    CurSelectKey = tostring(btn:getTag())
    
	if (MsgDetailData[CurSelectKey] ~= nil) then

		DetailInfoData = MsgDetailData[CurSelectKey]
		ShowDetailInfoView()
	else
	
	    local DataTable = {}
	    DataTable[1] = "User.viewUserDetail"
	    DataTable[2] = {UserMsgData[CurSelectKey].targetUser.uid}
	    paraTableJsonStr = json4lua_encode( DataTable )
	    XCLOG( "Json For Send : " .. paraTableJsonStr )
	    sendBackEndRequest(thisGroup, paraTableJsonStr, "CallEnd", 1)
    end

end

Aliance_Name = nil
Aliance_Icon = nil
--删除按钮回调
function CallEnd(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "........str : " .. str )

    if (ec == 0) then

        DetailInfoData = json4lua_decode(str)
        MsgDetailData[CurSelectKey] = DetailInfoData

        if DetailInfoData.alliance_id ~= 0 then
            Aliance_Name = DetailInfoData.alliance_name
            Aliance_Icon = "png/ui/alliance/allianceIcon/icon_" .. DetailInfoData.alliance_icon..".png"
        else
            Aliance_Name = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
            Aliance_Icon = ""
        end
        
        ShowDetailInfoView()
    else
        ShowErrorCodeMessage(ec)
    end

end

--显示玩家详情
function ShowDetailInfoView()
    DetailInfoFlag = true

    PlayerView:deleteAllSubView()
    AddOneItem(0, 0, 557, 150, CurSelectKey, UserMsgData[CurSelectKey], PlayerView)
    SetDetailInfoView()

    ViewPlayShow(RightPartView, RightPartViewOldX, -640, "")
    ViewPlayShow(DetailInfoView, 640, DetailInfoViewOldX, "DetailInfoViewShowEnd")
end


function DetailInfoViewShowEnd()
    RightPartView:setHide(true)
    DetailInfoView:setHide(false)
end

--设置详情数据
function SetDetailInfoView()
    CardIconView:deleteAllSubView()

    local playerInfo = DetailInfoData.player_info
    local vipLevel = DataCenterVipExp2Level(playerInfo.vipPoint)

    DetailLevel:setText( GetMultiLang("ml_EndBattleWindow&&levelTitle") .. playerInfo.level)
    DetailName:setText(playerInfo.customName)

    DetailVipView:deleteAllSubView()


    AddImageView(DetailVipView, "vipIcon", 0, 0,  35,  28, false, false, false, "png/arena/v" .. vipLevel .. ".png", true)
 
    XCLOG("DetailInfoData:"..json4lua_encode(DetailInfoData))
   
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

    -- local extraFightingNum = GetExtraTeamCheerUpAttribFromTmpDB(len) 
    -- InitFriendAllianceSkillData()
    -- local extraFightingNum2 = GetExtraFriendAllianceFightingNum()
    -- local showBattlePoint = roundNumber(CurBattlePoint + extraFightingNum + extraFightingNum2)

    local showBattlePointNum = playerInfo.battlePoint
    if showBattlePointNum == nil then
        showBattlePointNum = 0
    end
    DetailBattlePoint:setText(showBattlePointNum)
end

--详情virw 添加一个武侠头像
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

    XCLOG(" add  ClickButton")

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

function HideDetailView()
    -- AddMessageToList()
    ViewPlayShow(DetailInfoView, DetailInfoViewOldX, 640, "")
    ViewPlayShow(RightPartView, -640, RightPartViewOldX, "ShowRightViewEnd")
end

function ShowRightViewEnd()
    RightPartView:setHide(false)
    DetailInfoView:setHide(true)
end


ShowDetailFlag = false
--点击详情中武侠头像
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

    WantOpenWindowName = "FriendManagerWindow"
    AnimationOnHide()

end
--转化奖励数据格式
function GetRewardsString(str)
    XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable.rewards) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end
-- *************************************************
-- onEvent Functions
-- *************************************************

































