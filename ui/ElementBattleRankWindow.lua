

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

DataInitialized = false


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
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	if DataInitialized==false then
		RequestRankData()
	else
		AnimationOnShow()
	end
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    WindowInitialization()
    
    thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
end

function WindowInitialization()
	LeftPartView = MainWindow_TopLeftPanel
	RightPartView = MainWindow_TopRightPanel
	RankListContainer = MainWindow_TopRightPanel_RankView_ListContainer
	
	SelectedTagImages = {}
	SelectedTagImages[1] = MainWindow_TopRightPanel_RankView_ElementBar_SelectedTag1
	SelectedTagImages[2] = MainWindow_TopRightPanel_RankView_ElementBar_SelectedTag2
	SelectedTagImages[3] = MainWindow_TopRightPanel_RankView_ElementBar_SelectedTag3
	SelectedTagImages[4] = MainWindow_TopRightPanel_RankView_ElementBar_SelectedTag4
	SelectedTagImages[5] = MainWindow_TopRightPanel_RankView_ElementBar_SelectedTag5
	
	ElementDateTfs = {}
	ElementDateTfs[1] = MainWindow_TopRightPanel_RankView_ElementBar_DateTf1
	ElementDateTfs[2] = MainWindow_TopRightPanel_RankView_ElementBar_DateTf2
	ElementDateTfs[3] = MainWindow_TopRightPanel_RankView_ElementBar_DateTf3
	ElementDateTfs[4] = MainWindow_TopRightPanel_RankView_ElementBar_DateTf4
	ElementDateTfs[5] = MainWindow_TopRightPanel_RankView_ElementBar_DateTf5

	MainWindow_TopLeftPanel_Title:setText( GetMultiLang("ml_ElementBattleRankWindow&&title") )
	
	AnimateOnShowInitialization()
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
   		ClearAll()
    end
end

function ClearAll()
	RankListContainer:deleteAllSubView()
	
	RankBaseViews = nil
	RankBGImageViews = nil
	RankTfViews = nil
	UserNameTfViews = nil
	CompleteStepTfViews = nil
	StarCountTfViews = nil
	RankRewardBaseViews = nil
	IndexDict = nil
	
	RankBaseViews = {}
	RankBGImageViews = {}
	RankTfViews = {}
	UserNameTfViews = {}
	CompleteStepTfViews = {}
	StarCountTfViews = {}
	RankRewardBaseViews = {}
	IndexDict = {}
	
	RankData = nil
end

RankData = nil
function RequestRankData()
	local DataTable = {}
    DataTable[1] = "Battle.getElementMissionRank"
    DataTable[2] = {}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestRankDataComplete", 1)
end

function OnRequestRankDataComplete( msgid, is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

	if ec~=0 then
		ShowErrorCodeMessage( ec )
		return
	end
	
	if str~=nil then
		XCLOG( "str : " .. str )
		RankDataSource = json4lua_decode( str )
		RebuildRankData()
		UpdateRankList( 2)
		AnimationOnShow()
	end
end

function RebuildRankData()
	XCLOG( "Enter RebuildRankData")
	--构建数据
	if RankDataSource==nil then
		return
	end
	AllRankData = {}
	DateInfos = {}
	local tmpElementTypeIndex = 0
	local tmpRankData = nil
	local sortFunc = function (a,b) return a.rank<b.rank end
	for key, value in pairs(RankDataSource) do
		XCLOG( "RankDataSource key : " .. key )
		XCLOG( "RankDataSource data : " .. json4lua_encode(value) )
		XCLOG( "RankDataSource element : " .. value.element)
		tmpElementTypeIndex = tonumber(value.element) 
		tmpRankData = value.data
		table.sort( tmpRankData, sortFunc )
		AllRankData[tmpElementTypeIndex] = tmpRankData
		DateInfos[tmpElementTypeIndex] = value.rank_date
	end
	DataInitialized = true
end

RankBaseViews = {}
RankBGImageViews = {}
RankTfViews = {}
UserNameTfViews = {}
CompleteStepTfViews = {}
StarCountTfViews = {}
RankRewardBaseViews = {}
IndexDict = {}

function UpdateRankList( typeIndex )
	XCLOG( "Enter UpdateRankList")
	RankListContainer:deleteAllSubView()
	RankBaseViews = nil
	RankBaseViews = {}
	ShowTagByElementType(typeIndex)
	ShowDateTfByElementType(typeIndex)
	
	RankDataSource = AllRankData[typeIndex]
	XCLOG( "UpdateRankList RankDataSource : " .. json4lua_encode(RankDataSource))
	if RankDataSource==nil then
		return
	end
	local dataLength = #RankDataSource
	local gapY = 3
	local offsetX = 0
	local offsetY = 0
	local itemWidth = 571
	local itemHeight = 109
	local currOffsetY = 0
	CurrentOffsetX = 0
	XCLOG( "dataLength : " .. dataLength )
	for i=1,dataLength do
		if RankBaseViews[i]~=nil then
			UpdateSingleRankItem( i, RankDataSource[i] )
		else
			currOffsetY = offsetY + (itemHeight+gapY) * (i-1)
			AddItemToRankList( i, RankDataSource[i], offsetX, currOffsetY, itemWidth, itemHeight )
		end
	end
	
	--如果当前排名数据不足，清楚掉多出的数据
	local baseViewLength = #RankBaseViews
	XCLOG( "baseViewLength : " .. baseViewLength )
	XCLOG( "dataLength : " .. dataLength )
	if dataLength<baseViewLength then
		for i=dataLength+1, baseViewLength do
			XCLOG( "deleteSubView : " .. i )
			RankListContainer:deleteSubView( IndexDict[i] )
			
			RankBaseViews[i] = nil
			RankBGImageViews[i] = nil
			RankTfViews[i] = nil
			UserNameTfViews[i] = nil
			CompleteStepTfViews[i] = nil
			StarCountTfViews[i] = nil
			RankRewardBaseViews[i] = nil
			IndexDict[i] = nil
		end
	end
	RankListContainer:setSize( RankListContainer:getWidth(), RankListContainer:getHeight() )
end

function AddItemToRankList( index, info, offsetX, offsetY, itemWidth , itemHeight )
	XCLOG( "rank info : " .. json4lua_encode( info ))
	XCLOG( "Enter AddItemToRankList")
	--判断是否是自己
	local json = DataCenterGetCustomData( "user_num_uid")
	XCLOG( "playerid : " .. json )
	local playerId = json4lua_decode( json )
	local BGImageSrc = "png/ui/windows/TaskWindow/bg_normal.png"
	local isMyself = false
	if tonumber(playerId)==tonumber(info.uid) then
		isMyself = true
		BGImageSrc = "png/ui/windows/TaskWindow/bg_get_reward.png"
	end
	
	--获取奖励信息
	json = DataCenterGetUserArchiveObjectString( "element_rank&&" .. info.rank .. "&&rewards" )
	XCLOG( "mission_rank : " .. json)
	local rewards = json4lua_decode( json )
	
	--构建普通部分
	local titleFontType = "Default-24"
	local titleFontSize = 24
	local contentFontType = "Default-20"
	local contentFontSize = 20
	local baseView = AddView( RankListContainer, info.uid, offsetX, offsetY, itemWidth, itemHeight, false, false )
	local bgImageView = AddImageView(baseView, "image", 0, 0, itemWidth, itemHeight, false, false, false, BGImageSrc, false )
	local rankTf = nil
	if info.rank==99999 then
		rankTf = AddLabelView( baseView, "rankTf", 25, 20, 110, 30, AlignLeft,titleFontType , titleFontSize, "ffffffff", false, GetMultiLang( "ml_PVEBattleRankWindow&&not_on_rank" ))
	else
		rankTf = AddLabelView( baseView, "rankTf", 25, 20, 110, 30, AlignLeft,titleFontType , titleFontSize, "ffffffff", false, GetMultiLang2( "ml_PVEBattleRankWindow&&rank_title" , 1, info.rank ))
	end
	
	if info.name==nil then
		info.name=" "
	end
	
	local userNameTf = AddLabelView( baseView, "nameTf" ,140 , 20, 200, 30, AlignLeft, titleFontType, titleFontSize, "ffffffff", false, info.name )
	local iconTick = AddImageView( baseView, "iconTick", 30, 56, 33, 30, false, false, false, "png/ui/icons/check_mark.png", false)
	local completeStepTf = AddLabelView( baseView, "completeStepTf", 65, 56, 150, 30, AlignLeft, contentFontType, contentFontSize, "ffffffff", false, GetMultiLang2( "ml_PVEBattleRankWindow&&complete_step_num", 1, info.missionNum))
	local iconStar = AddImageView( baseView, "iconStar", 230, 55, 32, 32, false, false, false, "png/ui/icons/battle_level_star.png", false )
	local starCountTf = AddLabelView( baseView, "starCount", 262, 57, 140, 30, AlignLeft, contentFontType, contentFontSize, "ffffffff", false, GetMultiLang2( "ml_PVEBattleRankWindow&&star_num" , 1, info.starNum ) )
	
	--构建奖励部分
	local rewardBaseView = AddView( baseView, "rewardBase", 393, 18, 150, 72, false, false )
	local offsetX = 0
	local rewardItemWidth = 72
	local rewardItemHeight = 72
	local gapX = 3
	local rewardItemTypeJson = nil
	local rewardItemType = nil
	local rewardItemIconJson = nil
	local rewardItemIcon = nil
	for key, value in pairs( rewards ) do
		rewardItemTypeJson = DataCenterGetUserArchiveObjectString( "item_base&&" .. value.id .. "&&type" )
		XCLOG( "rewardItemTypeJson : " .. rewardItemTypeJson)
		rewardItemType = json4lua_decode( rewardItemTypeJson )
		rewardItemIconJson = DataCenterGetUserArchiveObjectString( "item_base&&" .. value.id .. "&&icon" )
		XCLOG( "rewardItemIconJson : " .. rewardItemIconJson)
		rewardItemIcon = json4lua_decode( rewardItemIconJson )
		
		AddImageView( rewardBaseView, "BGImage", offsetX, 0, rewardItemWidth, rewardItemHeight, false, false, false, "png/ui/frames/item_bg.png", false )
		AddImageView( rewardBaseView, "itemImage", offsetX+5, 5, rewardItemWidth-10, rewardItemHeight-10, false, false, false, ITEM_TYPE_TO_RES_PATH[rewardItemType] .. rewardItemIcon, false )
		AddLabelView( rewardBaseView, "numTf" , offsetX , 0, rewardItemWidth-5, 30, AlignRight, contentFontType, contentFontSize, "ffffffff", false, "x" .. value.value )
		AddButtonView( rewardBaseView, tostring( value.id ), offsetX, 0, rewardItemWidth, rewardItemHeight, "OnRewrdItemPressed","", 10, "", false, "", "", "", 1 )
		
		offsetX = offsetX + rewardItemWidth + gapX
	end
	
	RankBaseViews[index] = baseView
	RankBGImageViews[index] = bgImageView
	RankTfViews[index] = rankTf
	UserNameTfViews[index] = userNameTf
	CompleteStepTfViews[index] = completeStepTf
	StarCountTfViews[index] = starCountTf
	RankRewardBaseViews[index] = rewardBaseView
	IndexDict[index] = info.uid
end

function UpdateSingleRankItem( index, info, offsetX, offsetY )
	--判断是否是自己
	XCLOG( "UpdateSingleRankItem info : " .. json4lua_encode(info) )
	local json = DataCenterGetCustomData( "user_num_uid")
	XCLOG( "UpdateSingleRankItem user_num_uid : " .. json )
	local playerId = json4lua_decode( json )
	local BGImageSrc = "png/ui/windows/TaskWindow/bg_normal.png"
	local isMyself = false
	if tonumber(playerId)==tonumber(info.uid) then
		isMyself = true
		BGImageSrc = "png/ui/windows/TaskWindow/bg_get_reward.png"
	end
	
	--获取奖励信息
	json = DataCenterGetUserArchiveObjectString( "element_rank&&" .. info.rank .. "&&rewards" )
	XCLOG( "UpdateSingleRankItem mission_rank : " .. json )
	local rewards = json4lua_decode( json )
	
	--刷新普通部分
	local titleFontType = "Default-24"
	local titleFontSize = 24
	local contentFontType = "Default-20"
	local contentFontSize = 20
	
	RankBGImageViews[index]:setImage( BGImageSrc )
	local rankTf = nil
	if info.rank==99999 then
		RankTfViews[index]:setText( GetMultiLang( "ml_PVEBattleRankWindow&&not_on_rank" ) )
	else
		RankTfViews[index]:setText( GetMultiLang2( "ml_PVEBattleRankWindow&&rank_title" , 1, info.rank ) )
	end
	
	if info.name==nil then
		info.name=" "
	end
	UserNameTfViews[index]:setText( info.name)
	CompleteStepTfViews[index]:setText( GetMultiLang2( "ml_PVEBattleRankWindow&&complete_step_num", 1, info.missionNum) )
	StarCountTfViews[index]:setText( GetMultiLang2( "ml_PVEBattleRankWindow&&star_num" , 1, info.starNum ) )
	RankRewardBaseViews[index]:deleteAllSubView()
	IndexDict[index] = info.uid
	
	--构建奖励部分
	local rewardBaseView = RankRewardBaseViews[index]
	local offsetX = 0
	local rewardItemWidth = 72
	local rewardItemHeight = 72
	local gapX = 3
	local rewardItemTypeJson = nil
	local rewardItemType = nil
	local rewardItemIconJson = nil
	local rewardItemIcon = nil
	for key, value in pairs( rewards ) do
		rewardItemTypeJson = DataCenterGetUserArchiveObjectString( "item_base&&" .. value.id .. "&&type" )
		rewardItemType = json4lua_decode( rewardItemTypeJson )
		rewardItemIconJson = DataCenterGetUserArchiveObjectString( "item_base&&" .. value.id .. "&&icon" )
		rewardItemIcon = json4lua_decode( rewardItemIconJson )
		
		AddImageView( rewardBaseView, "BGImage", offsetX, 0, rewardItemWidth, rewardItemHeight, false, false, false, "png/ui/frames/item_bg.png", false )
		AddImageView( rewardBaseView, "itemImage", offsetX+5, 5, rewardItemWidth-10, rewardItemHeight-10, false, false, false, ITEM_TYPE_TO_RES_PATH[rewardItemType] .. rewardItemIcon, true )
		AddLabelView( rewardBaseView, "numTf" , offsetX , 0, rewardItemWidth-5, 30, AlignRight, contentFontType, contentFontSize, "ffffffff", false, "x" .. value.value )
		AddButtonView( rewardBaseView, tostring( value.id ), offsetX, 0, rewardItemWidth, rewardItemHeight, "OnRewrdItemPressed","", 10, "", false, "", "", "", 1 )
		
		offsetX = offsetX + rewardItemWidth + gapX
	end
end

function ShowTagByElementType( elementIndex )
	local length = #SelectedTagImages
	for i=1, length do
		if i==elementIndex then
			SelectedTagImages[i]:setHide( false )
		else
			SelectedTagImages[i]:setHide( true )
		end
	end
end

function ShowDateTfByElementType( elementIndex )
	local length = #ElementDateTfs
	for i=1, length do
		if i==elementIndex then
			ElementDateTfs[i]:setHide( false )
			if DateInfos[elementIndex]==nil then
				ElementDateTfs[i]:setText( GetMultiLang("ml_ElementBattleRankWindow&&no_rank_data") )
			else
				ElementDateTfs[i]:setText( DateInfos[elementIndex] )
			end
		else
			ElementDateTfs[i]:setHide( true )
		end
	end
end
-- *************************************************
-- 缓动处理
-- *************************************************

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0- sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
	
	local LeftPartViewHideX = LeftPartView:getX()
	local LeftPartViewHideY = LeftPartView:getY()
	
	local RightPartViewHideX = RightPartView:getX()
	local RightPartViewHideY = RightPartView:getY()	
	
	LeftPartView:setPositionTrans(LeftPartViewHideX, LeftPartViewHideY, LeftPartPositionX, LeftPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewHideX, RightPartViewHideY, RightPartPositionX, RightPartViewHideY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)

end

function AnimationOnHide()

	local LeftPartViewCurrentX = LeftPartView:getX()
	local LeftPartViewCurrentY = LeftPartView:getY()
	
	local RightPartViewCurrentX = RightPartView:getX()
	local RightPartViewCurrentY = RightPartView:getY()
	
	LeftPartView:setPositionTrans(LeftPartViewCurrentX, LeftPartViewCurrentY, -sw, LeftPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartViewCurrentX, RightPartViewCurrentY, sw, RightPartViewCurrentY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideAnimationComplete", 0)
end

function OnHideAnimationComplete()
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
	WaitingToGoBack = false
end

-- *************************************************
-- 点击事件处理
-- *************************************************

function OnGoBackButtonPressed( self )
	AnimationOnHide()
end

function OnRewrdItemPressed( self )
	local itemId = self:getTag()
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	XCLOG( "desc is " .. desc)
	
	ShowToolTip( MainWindow, self, itemIconSrc, itemName, desc,nil,nil,nil,itemId)
end

function OnGoToRuleWindowButtonPressed( self )
	XCLOG( "Enter OnGoToRuleWindowButtonPressed")
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "SoulStoneRuleWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnElementButtonPressed( self )
	local buttonName = self:getTag()
	local typeIndex = 1
	if buttonName=="ElementFireButton" then
		typeIndex = 1
	elseif buttonName=="ElementWaterButton" then
		typeIndex = 2
	elseif buttonName=="ElementThunderButton" then
		typeIndex = 3
	elseif buttonName=="ElementLightButton" then
		typeIndex = 4
	elseif buttonName=="ElementDarkButton" then
		typeIndex = 5
	end
	
	UpdateRankList( typeIndex )
end





























