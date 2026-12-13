-- *************************************************
-- UI Group General Functions
-- *************************************************

RankingRolePosition =  {}
RankingRolePosition[1] = {} ; RankingRolePosition[1].y = 313 ; RankingRolePosition[1].x = 211 ;
RankingRolePosition[2] = {} ; RankingRolePosition[2].y = 448 ; RankingRolePosition[2].x = 10 ;
RankingRolePosition[3] = {} ; RankingRolePosition[3].y = 482 ; RankingRolePosition[3].x = 437 ;
RankingRolePosition[4] = {} ; RankingRolePosition[4].y = 638 ; RankingRolePosition[4].x = 88 ;
RankingRolePosition[5] = {} ; RankingRolePosition[5].y = 671 ; RankingRolePosition[5].x = 383 ;
RankingRolePosition[6] = {} ; RankingRolePosition[6].y = 824 ; RankingRolePosition[6].x = 245 ;
RankingRolePosition[7] = {} ; RankingRolePosition[7].y = 911 ; RankingRolePosition[7].x = 28 ;
RankingRolePosition[8] = {} ; RankingRolePosition[8].y = 944 ; RankingRolePosition[8].x = 451 ;
RankingRolePosition[9] = {} ; RankingRolePosition[9].y = 1107 ; RankingRolePosition[9].x = 88 ;
RankingRolePosition[10] = {} ; RankingRolePosition[10].y = 1135 ; RankingRolePosition[10].x = 383 ;
RankingRolePosition[11] = {} ; RankingRolePosition[11].y = 1285 ; RankingRolePosition[11].x = 245 ;
RankingRolePosition[12] = {} ; RankingRolePosition[12].y = 1352 ; RankingRolePosition[12].x = 28 ;
RankingRolePosition[13] = {} ; RankingRolePosition[13].y = 1384 ; RankingRolePosition[13].x = 451 ;
RankingRolePosition[14] = {} ; RankingRolePosition[14].y = 1543 ; RankingRolePosition[14].x = 88 ;
RankingRolePosition[15] = {} ; RankingRolePosition[15].y = 1575 ; RankingRolePosition[15].x = 383 ;
RankingRolePosition[16] = {} ; RankingRolePosition[16].y = 1727 ; RankingRolePosition[16].x = 245 ;
RankingRolePosition[17] = {} ; RankingRolePosition[17].y = 1794 ; RankingRolePosition[17].x = 28 ;
RankingRolePosition[18] = {} ; RankingRolePosition[18].y = 1826 ; RankingRolePosition[18].x = 451 ;
RankingRolePosition[19] = {} ; RankingRolePosition[19].y = 1984 ; RankingRolePosition[19].x = 88 ;
RankingRolePosition[20] = {} ; RankingRolePosition[20].y = 2017 ; RankingRolePosition[20].x = 383 ;



RangkingListTable = {}
function CreateRankingListData()
	for k,v in pairs(ArenaInfoRankListInfo.users) do
			RangkingListTable[k] = {}
		if v.isBot == 1 then
			local ChannelID = getChannel()
			local botName = "name"
			if IsYNPlatformChannel() then
  				botName = "name_vn"
  			elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  				botName = "name_thai"
  			elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
  				botName = "name_korea"
  			elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_KH
                or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  				botName = "name_en"
  			else
  				botName = "name"
  			end

			local LeadID = DataCenterGetUserArchiveObjectString( "arena_bot&&" .. v.uid .. "&&formation&&0")
			LeadID = json4lua_decode(LeadID)
			resID2 = DataCenterGetUserArchiveObjectString("card_base&&" .. LeadID .. "&&resID2")

			RangkingListTable[k].rank = v.rank
			RangkingListTable[k].name = GetDataFromDataCenterByKey( "arena_bot&&" .. v.uid .. "&&" .. botName)
			RangkingListTable[k].level = GetDataFromDataCenterByKey( "arena_bot&&" .. v.uid .. "&&userLevel")
			RangkingListTable[k].resID2 = json4lua_decode(resID2)	
		else
			RangkingListTable[k].rank = v.rank
			RangkingListTable[k].name = v.player_info.customName
			RangkingListTable[k].level = v.player_info.level
			RangkingListTable[k].resID2 = GetDataFromDataCenterByKey("card_base&&" .. v.player_info.currLeader .. "&&resID") 
		end
	end
	XCLOG("ArenaInfoRankListInfo:"..json4lua_encode(RangkingListTable))
end

function CreateRankingListRoleStage( level , name , rank )
	local stageView = {}
	if ArenaRivalPlatformBgFile[rank] ~= nil then
		bgW = ArenaRivalPlatformBgSize[rank].w
		bgH = ArenaRivalPlatformBgSize[rank].h
		stageView.baseView = AddView(UIMainFrame_Challenge_RankingListView_StageView, "stage", 300, 400, bgW, bgH, false, false)
		stageView.stage = AddImageView(stageView.baseView, "pbg", 0, -160, bgW, bgH, false, false, false, ArenaRivalPlatformBgFile[rank])
	else
		bgW = ArenaRivalPlatformBgDefaultWidth
		bgH = ArenaRivalPlatformBgDefaultHeight
		stageView.baseView = AddView(UIMainFrame_Challenge_RankingListView_StageView, "stage", 300, 400, bgW, bgH, false, false)
		stageView.stage = AddImageView(stageView.baseView, "pbg", 0, -160, bgW, bgH, false, false, false, ArenaRivalPlatformBgFileDefault)
	end
	
	stageView.bg 	= AddImageView(stageView.baseView, "rankbg", bgW/2-63, -160+bgH-25, 126, 44, false, false, false, "png/arena/NameBg.png")
    stageView.rank 	= AddLabelView(stageView.baseView, "rank", bgW/2, -160+bgH-12, 10, 20, 2, "Default-20", 20, nil, false, GetMultiLang("ml_Arena&&Rank") .. tostring(rank))
	stageView.level 	= AddLabelView(stageView.baseView, "name", bgW/2, -160+bgH-35, 10, 20, 2, "Default-20", 20, nil, false, GetMultiLang("ml_Arena&&Level") .. tostring(level) .. " " .. name)
	return stageView
end

IsDeleteRankingListRole = true
function CreateRankingListRoleView( resID , rank )
	IsDeleteRankingListRole = false
	if ArenaRivalPlatformBgFile[rank] ~= nil then
		bgW = ArenaRivalPlatformBgSize[rank].w
		bgH = ArenaRivalPlatformBgSize[rank].h
	else
		bgW = ArenaRivalPlatformBgDefaultWidth
		bgH = ArenaRivalPlatformBgDefaultHeight
	end
	local RV = CreateRoleViewStandByOnly(UIMainFrame_Challenge_RankingListView_RoleView, RoleResIDFilter(resID), "rank" .. tostring(rank), false)
	if ArenaRoleExcuePosition[rank] ~= nil then
		RoleStandOnXY(RV , RankingRolePosition[rank].x + ArenaRoleExcuePosition[rank].x , RankingRolePosition[rank].y + ArenaRoleExcuePosition[rank].y -160)
	else
		RoleStandOnXY(RV , RankingRolePosition[rank].x + bgW/2 , RankingRolePosition[rank].y + ArenaRoleExcuePositionDefaultY -160)
	end
	
	ShowRoleAction(RV, kActionIDStandBy)
	PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)

	return RV
end

RankingListStageTable = {}
RanfkingListRoleView = {}
function CreateRankingListCell()
	for k,v in pairs(RangkingListTable) do
		RankingListStageTable[k] = CreateRankingListRoleStage(v.level , v.name , v.rank)
		RanfkingListRoleView[k] = CreateRankingListRoleView(v.resID2 , v.rank)
	end
	for k,v in pairs(RankingListStageTable) do
		XCLOG("k:"..k)
		XCLOG("RankingRolePosition:"..RankingRolePosition[k].x..":"..RankingRolePosition[k].y)
		v.baseView:setPosition(RankingRolePosition[k].x,RankingRolePosition[k].y)
	end
end

function RemoveRolesAndStage()
	if IsDeleteRankingListRole == false then
		for k,v in pairs(RanfkingListRoleView) do
			DeleteRoleStandByOnly(UIMainFrame_Challenge_RankingListView_RoleView, v)
		end
		RanfkingListRoleView = {}
	end
	IsDeleteRankingListRole = true
end

function OpenRankingList()
	XCLOG("OpenRankingList.........!!!!!!")
	UIMainFrame_Challenge_RankingListView:setHide(false)
	CloudsBeginMoving()
	CreateRankingListData()
	CreateRankingListCell()
end

function CloseRankingList()
	XCLOG("CloseRankingList.........!!!!!!")
	UIMainFrame_Challenge_Bg:setY(0)
	UIMainFrame_Challenge_RankingListView_YunView:setY(0)
	UIMainFrame_Challenge_RankingListView_StageView:setY(0)
	UIMainFrame_Challenge_RankingListView_RoleView:setY(0)
	UIMainFrame_Challenge_RankingListView_StageView:deleteAllSubView()
	UIMainFrame_Challenge_RankingListView:setHide(true)
	CloudStopMoving()
	RemoveRolesAndStage()
end


IsClick = true
--移动事件
function OnSlideScreen( button, value, currY )
	XCLOG( "value : " .. value)
	XCLOG( "currY : " .. currY)
	IsClick = false
	local bgY = 0
	local cloudY = 0
	local stageY = 0
	local roleY = 0
	bgY = UIMainFrame_Challenge_Bg:getY() - (value * 363 / 1372)
	cloudY = UIMainFrame_Challenge_RankingListView_YunView:getY() - value 
	stageY = UIMainFrame_Challenge_RankingListView_StageView:getY() - value
	roleY = UIMainFrame_Challenge_RankingListView_RoleView:getY() - value

	--滑动到顶
	if bgY >= 0 then
		bgY = 0
		cloudY = 0
		stageY = 0
		roleY = 0
	end

	--滑动到底
	if bgY <= -203 then
		bgY = -203
		cloudY = -1372
		stageY = -1372
		roleY = -1372
	end

	UIMainFrame_Challenge_Bg:setY(bgY)
	UIMainFrame_Challenge_RankingListView_YunView:setY(cloudY)
	UIMainFrame_Challenge_RankingListView_StageView:setY(stageY)
	UIMainFrame_Challenge_RankingListView_RoleView:setY(roleY)
end

--点击事件
function OnButtonPressed( self , x , y )
	local mainFrameY = UIMainFrame:getYFromPhoneScreen()
	y = y + mainFrameY + 160
	if IsClick == true then
		for k,v in pairs(RankingListStageTable) do
			local posY = v.baseView:getYFromPhoneScreen() 
			local posX = v.baseView:getXFromPhoneScreen()

			if (posX < x) and (x < (posX + v.baseView:getWidth())) then
				if (posY > y) and (y > (posY - 300)) then
					SendGetRankListItemDetailInfoRequest(k)
				end
			end
		end
	else
		IsClick = true
	end
end

CloudView = {}
function CloudViewInitialition()
	CloudView[1] = UIMainFrame_Challenge_RankingListView_YunView_Yum1
	CloudView[2] = UIMainFrame_Challenge_RankingListView_YunView_Yum2
	CloudView[3] = UIMainFrame_Challenge_RankingListView_YunView_Yum3
	CloudView[4] = UIMainFrame_Challenge_RankingListView_YunView_Yum4
	CloudView[5] = UIMainFrame_Challenge_RankingListView_YunView_Yum5
	CloudView[6] = UIMainFrame_Challenge_RankingListView_YunView_Yum6
	CloudView[7] = UIMainFrame_Challenge_RankingListView_YunView_Yum7
	CloudView[8] = UIMainFrame_Challenge_RankingListView_YunView_Yum8
	CloudView[9] = UIMainFrame_Challenge_RankingListView_YunView_Yum9
	CloudView[10] = UIMainFrame_Challenge_RankingListView_YunView_Yum10
	CloudView[11] = UIMainFrame_Challenge_RankingListView_YunView_Yum11
	CloudView[12] = UIMainFrame_Challenge_RankingListView_YunView_Yum12
	CloudView[13] = UIMainFrame_Challenge_RankingListView_YunView_Yum13
	CloudView[14] = UIMainFrame_Challenge_RankingListView_YunView_Yum14
	CloudView[15] = UIMainFrame_Challenge_RankingListView_YunView_Yum15
	CloudView[16] = UIMainFrame_Challenge_RankingListView_YunView_Yum16
	CloudView[17] = UIMainFrame_Challenge_RankingListView_YunView_Yum17
	CloudView[18] = UIMainFrame_Challenge_RankingListView_YunView_Yum18
	CloudView[19] = UIMainFrame_Challenge_RankingListView_YunView_Yum19
	CloudView[20] = UIMainFrame_Challenge_RankingListView_YunView_Yum20
	CloudView[21] = UIMainFrame_Challenge_RankingListView_YunView_Yum21
	CloudView[22] = UIMainFrame_Challenge_RankingListView_YunView_Yum22
	CloudView[23] = UIMainFrame_Challenge_RankingListView_YunView_Yum23
	CloudView[24] = UIMainFrame_Challenge_RankingListView_YunView_Yum24
	for k,v in pairs(CloudView) do
		v:setSize(v:getWidth()*0.7 , v:getHeight()*0.7)
	end
end

MovingCloudTable = {}
function CloudsBeginMoving()
	for k,v in pairs(CloudView) do
		CloudBeginMoving(k)
	end
end

function CloudBeginMoving(k)
	XCLOG("MovingCloudTable---"..k)
	local t = (1 - CloudView[k]:getX()/640) * 30    --云从左至右是30秒
	MovingCloudTable[k] = CloudView[k]:setPositionTrans(CloudView[k]:getX(), CloudView[k]:getY(), 640, CloudView[k]:getY() , 
			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,  t, 0, "", "", "CloudMovingBack", k)
end
function CloudMovingBack(ft, c, ud, fc)
	CloudView[ud]:setX(-CloudView[ud]:getWidth())
	CloudBeginMoving(ud)
end

function CloudStopMoving()
	for k,v in pairs(MovingCloudTable) do
		cancelViewAnimation(v)
	end
	MovingCloudTable = {}
end











