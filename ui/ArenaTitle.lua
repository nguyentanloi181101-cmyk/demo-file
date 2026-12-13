-- *************************************************
-- Arena Title Functions
-- *************************************************
StageTitleListContainer = nil
StageTitleListIsFilled  = false

StageTitleListViews = nil
MaxStageTitleLevel = 34


STDNameView = nil
STDTitleNameView = nil
STDTokenNameView = nil
STDTokenImgView = nil
STDTokenAttribDescView = nil

STDRankView = nil
STDRepuView = nil
STDNextRepuView = nil

STDNextTitleNameView = nil
STDNextGiftNameView = nil
STDNextGiftIconView = nil
STDNextGiftContentView = nil
STDPackageContentsView = {}

STGNameView = nil
STGRepuView = nil
STGTitleName = nil
STGGiftNameView = nil
STGGiftIconView = nil
STGGiftContentView = nil
STGTokenNameView = nil
STGTokenIconView = nil
STGTokenAttribDescView = nil
STGPackageContentsView = {}

function StageTitleInitialization()
	StageTitleListContainer = UIMainFrame_StageTitleList_List
	
	StageTitleListIsFilled  = false
	StageTitleListViews		= {}
	
	STDNameView 			= UIMainFrame_StageTitleDetailInfo_TitleDetail_para1_pos1
	STDTitleNameView 		= UIMainFrame_StageTitleDetailInfo_TitleDetail_para1_pos2
	STDTokenNameView 		= UIMainFrame_StageTitleDetailInfo_TitleDetail_para1_pos3
	STDTokenImgView			= UIMainFrame_StageTitleDetailInfo_TitleDetail_para1_pos4
	STDTokenAttribDescView 	= UIMainFrame_StageTitleDetailInfo_TitleDetail_para1_pos5

	STDRankView 			= UIMainFrame_StageTitleDetailInfo_TitleDetail_para2_pos1
	STDRepuView 			= UIMainFrame_StageTitleDetailInfo_TitleDetail_para2_pos2
	
	STDNextRepuView 		= UIMainFrame_StageTitleDetailInfo_TitleDetail_para3_pos1

	STDNextTitleNameView 	= UIMainFrame_StageTitleDetailInfo_TitleDetail_para4_pos1
	STDNextGiftNameView 	= UIMainFrame_StageTitleDetailInfo_TitleDetail_para4_pos2
	STDNextGiftIconView 	= UIMainFrame_StageTitleDetailInfo_TitleDetail_para4_pos3
	STDNextGiftContentView 	= UIMainFrame_StageTitleDetailInfo_TitleDetail_para4_pos4
        
	STGNameView 				= UIMainFrame_StageTitleGet_GetTitle_para1_pos1
	STGRepuView 				= UIMainFrame_StageTitleGet_GetTitle_para1_pos2
	STGTitleName 				= UIMainFrame_StageTitleGet_GetTitle_subTitleText
	STGGiftNameView 			= UIMainFrame_StageTitleGet_GetTitle_subTitle2Name
	STGTokenNameView 			= UIMainFrame_StageTitleGet_GetTitle_tokenName
	STGTokenIconView 			= UIMainFrame_StageTitleGet_GetTitle_tokenImg
	STGTokenAttribDescView 		= UIMainFrame_StageTitleGet_GetTitle_tokenAttrib
	
	STDPackageContentsView[0] 	= {}
	STDPackageContentsView[0].Bg   = UIMainFrame_StageTitleDetailInfo_TitleDetail_pibg1
	STDPackageContentsView[0].Icon = UIMainFrame_StageTitleDetailInfo_TitleDetail_pii1
	STDPackageContentsView[0].Text = UIMainFrame_StageTitleDetailInfo_TitleDetail_pid1
	STDPackageContentsView[1] 	= {}
	STDPackageContentsView[1].Bg   = UIMainFrame_StageTitleDetailInfo_TitleDetail_pibg2
	STDPackageContentsView[1].Icon = UIMainFrame_StageTitleDetailInfo_TitleDetail_pii2
	STDPackageContentsView[1].Text = UIMainFrame_StageTitleDetailInfo_TitleDetail_pid2
	STDPackageContentsView[2] 	= {}
	STDPackageContentsView[2].Bg   = UIMainFrame_StageTitleDetailInfo_TitleDetail_pibg3
	STDPackageContentsView[2].Icon = UIMainFrame_StageTitleDetailInfo_TitleDetail_pii3
	STDPackageContentsView[2].Text = UIMainFrame_StageTitleDetailInfo_TitleDetail_pid3
	STDPackageContentsView[3] 	= {}
	STDPackageContentsView[3].Bg   = UIMainFrame_StageTitleDetailInfo_TitleDetail_pibg4
	STDPackageContentsView[3].Icon = UIMainFrame_StageTitleDetailInfo_TitleDetail_pii4
	STDPackageContentsView[3].Text = UIMainFrame_StageTitleDetailInfo_TitleDetail_pid4
	
	STGPackageContentsView[0] 	= {}
	STGPackageContentsView[0].Bg   = UIMainFrame_StageTitleGet_GetTitle_pibg1
	STGPackageContentsView[0].Icon = UIMainFrame_StageTitleGet_GetTitle_pii1
	STGPackageContentsView[0].Text = UIMainFrame_StageTitleGet_GetTitle_pid1
	STGPackageContentsView[1] 	= {}
	STGPackageContentsView[1].Bg   = UIMainFrame_StageTitleGet_GetTitle_pibg2
	STGPackageContentsView[1].Icon = UIMainFrame_StageTitleGet_GetTitle_pii2
	STGPackageContentsView[1].Text = UIMainFrame_StageTitleGet_GetTitle_pid2
	STGPackageContentsView[2] 	= {}
	STGPackageContentsView[2].Bg   = UIMainFrame_StageTitleGet_GetTitle_pibg3
	STGPackageContentsView[2].Icon = UIMainFrame_StageTitleGet_GetTitle_pii3
	STGPackageContentsView[2].Text = UIMainFrame_StageTitleGet_GetTitle_pid3
	STGPackageContentsView[3] 	= {}
	STGPackageContentsView[3].Bg   = UIMainFrame_StageTitleGet_GetTitle_pibg4
	STGPackageContentsView[3].Icon = UIMainFrame_StageTitleGet_GetTitle_pii4
	STGPackageContentsView[3].Text = UIMainFrame_StageTitleGet_GetTitle_pid4
end

function OnPressStageTitleListButton(self)
	UIMainFrame_TopPanel_RankList:setHide(true)
    UIMainFrame_TopPanel_OfficialStage:setHide(true)
	ShowStageTitle()
	UIMainFrame_TopPanel_Title:setText("")
end

function ShowStageTitle()
	if StageTitleListIsFilled == false then
		FillStageTitleList()
	end
	SetupStageTitleListItems()
	UIMainFrame_StageTitleList:setHide(false)
end

function HideStageTitle()
	UIMainFrame_TopPanel_RankList:setHide(false)
    UIMainFrame_TopPanel_OfficialStage:setHide(false)
	UIMainFrame_StageTitleList:setHide(true)
end


function FillStageTitleList()
	--XCLOG("OK IN FillStageTitleList...")
	StageTitleListIsFilled  = true
	local ItemWidth = 480
	local ItemHeight = 105
	local GapY = 4
	local NextY = 4
	
	AddImageView(StageTitleListContainer, "sline0", 0, 0, 481, 4, false, false, false, "png/arena/StageInfoLine.png")
	local TitleInfo = nil
	local TitleGiftInfo = nil
	for i = MaxStageTitleLevel, 2, -1 do
		--XCLOG("OK IN FillStageTitleList... I = " .. i)
		local TitleInfoStr 	= DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(i))
		TitleInfo 			= json4lua_decode(TitleInfoStr)
		TitleGiftInfo 		= GetDailyRewardContentDesc(i)
	
		StageTitleListViews[i] = {}
		local baseview = AddView(StageTitleListContainer, "bv" .. tostring(i), 0, NextY, ItemWidth, ItemHeight, false, false)
		StageTitleListViews[i].Base		 	= baseview
		StageTitleListViews[i].Bg			= AddImageView(baseview, "bg", 0, 0, ItemWidth, ItemHeight, false, false, false, "png/arena/StageTitle/listitem1.png")
		StageTitleListViews[i].Bg:setHide(true)
		StageTitleListViews[i].TitleBg	 	= AddImageView(baseview, "tbg", 10, 3, 196, 33, false, false, false, "png/arena/StageTitle/titlebg2.png")
		StageTitleListViews[i].Title		= AddLabelView(baseview, "t", 3, 3, 196, 33, 2, "Default-24", 24, "FFFFFFFF", false, TitleInfo.name)
		AddImageView(baseview, "ww3", 50, 70, 46, 22, false, false, false, "png/arena/StageTitle/ww3.png")
		
		local giftItem = nil
		local giftItemX = 100
		for i = 0, 3 do
			giftItem = TitleGiftInfo[i]
			if giftItem ~= nil then
				AddImageView(baseview, "pbg", giftItemX, 40, 60, 60, false, false, false, "png/ui/frames/item_bg.png")
				AddImageView(baseview, "pi", giftItemX + 5, 45, 50, 50, false, false, false, giftItem.Icon, true)
				AddLabelView(baseview, tostring(i), giftItemX, 45 + 50, 60, 15, 2, "ColorNumber-White-14", 14, "FFFFFFFF", false, tostring(giftItem.Num))
				giftItemX = giftItemX + 65
			end
		end
		
		AddImageView(baseview, "repudesc", 380, 35, 89, 22, false, false, false, "png/arena/StageTitle/ww2.png")
		StageTitleListViews[i].Repu			= AddLabelView(baseview, "r", 320, 70, 150, 22, 1, "Default-22", 22, "FFFFFFFF", false, tostring(TitleInfo.requirePoint))
		StageTitleListViews[i].Stamp		= AddImageView(baseview, "st", 380, 15, 76, 80, false, false, false, "png/arena/StageTitle/ww6.png")
		StageTitleListViews[i].Stamp:setRotate(-25)
		StageTitleListViews[i].Stamp:setHide(true)
		
		StageTitleListViews[i].Button		= AddButtonView(baseview, tostring(i), 0, 0, ItemWidth, ItemHeight, "OnPressStageTitleListItem", nil, nil, nil, true, nil, nil, nil, nil)
		StageTitleListViews[i].Button:setDefaultClick(false)
		
		AddImageView(StageTitleListContainer, "sline" .. tostring(i), 0, NextY + ItemHeight, 481, 4, false, false, false, "png/arena/StageInfoLine.png")
		NextY = NextY + GapY + ItemHeight
	end
	StageTitleListContainer:setSize(StageTitleListContainer:getWidth(), StageTitleListContainer:getHeight())
end

function SetupStageTitleListItems()
	local currentTitle = SelfInfo.PlayerInfo.title
	for i = 2, currentTitle do
		StageTitleListViews[i].Button:setHide(false)
		StageTitleListViews[i].Stamp:setHide(false)
	end
	
	for i = 2, MaxStageTitleLevel do
		StageTitleListViews[i].Bg:setHide(true)
	end
	if currentTitle >= 2 then
		StageTitleListViews[currentTitle].Bg:setHide(false)
	end
	
	if currentTitle > 5 then
		local tmpIndex = currentTitle + 2
		if tmpIndex > MaxStageTitleLevel then
			tmpIndex = MaxStageTitleLevel
		end
		--XCLOG("OK IN SetupStageTitleListItems ...currentTitle:" .. currentTitle .. " tmpIndex:" .. tmpIndex .. " StageTitleListViews[tmpIndex].Base:getY():" .. StageTitleListViews[tmpIndex].Base:getY())
		StageTitleListContainer:scrollToPosition(StageTitleListViews[tmpIndex].Base:getY())
	else
		StageTitleListContainer:scrollToBottom()
	end
end

function OnPressStageTitleListItem(self)
	--XCLOG("OK IN OnPressStageTitleListItem ...")
	local t = self:getTag()
	local index = tonumber(t)
	if index == nil or index < 2 or index > MaxStageTitleLevel then
		--XCLOG("OK IN OnPressStageTitleListItem INVALID INDEX:" .. tostring(index))
		return
	end
	ShowStageTitleDetail(index)
	UIMainFrame_StageTitleList:setHide(true)
end

function PrepareStageTitleDetail(StageTitleLevel)
	--XCLOG("OK IN PrepareStageTitleDetail... StageTitleLevel:" .. StageTitleLevel)
	
	local TitleInfoStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel))
	TitleInfo = json4lua_decode(TitleInfoStr)
	
	STDNameView:setText(SelfInfo.PlayerInfo.customName)
	STDTitleNameView:setText(TitleInfo.name)
	STDTokenNameView:setText(TitleInfo.tokenName)
	local tokenImage = "png/item/arena_token_small/" .. TitleInfo.resIcon
	thisGroup:RetainImage(tokenImage)
	STDTokenImgView:setImage(tokenImage)
	STDTokenAttribDescView:rtClear()
	local TokenAttribDescStr = GetTokenAttribDesc(StageTitleLevel)
	STDTokenAttribDescView:rtAppendText(TokenAttribDescStr, "Default-20", 20, "ffffffff", "")

	local currentRepu = ArenaInfo.myArena.point
	STDRankView:setText(tostring(ArenaInfo.myArena.rank))
	
	local repuPer10Min = ArenaRankToRepuPoint(ArenaInfo.myArena.rank)
	STDRepuView:setText(tostring(repuPer10Min * 6))
	
	local currentArenaLevel = DataCenterArenaReputation2LevelTmp(currentRepu)
	local nextLevelRepu     = 0
	if currentArenaLevel < MaxStageTitleLevel then
		--XCLOG("OK IN PrepareStageTitleDetail  currentArenaLevel:" .. currentArenaLevel)
		local NextTitleRepuStr 	= DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(currentArenaLevel + 1) .. "&&requirePoint")
		--XCLOG("OK IN PrepareStageTitleDetail  NextTitleRepuStr:" .. NextTitleRepuStr)
		local tmpValue = json4lua_decode(NextTitleRepuStr)
		nextLevelRepu = int(tonumber(tmpValue) - currentRepu)
		--XCLOG("OK IN PrepareStageTitleDetail ... nextLevelRepu:" .. nextLevelRepu)
	end
	
	if StageTitleLevel < MaxStageTitleLevel then	
		STDNextRepuView:setText(tostring(nextLevelRepu))

		local NextTitleInfoStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel + 1))
		NextTitleInfo = json4lua_decode(NextTitleInfoStr)

		STDNextTitleNameView:setText(NextTitleInfo.name)
		STDNextGiftNameView:setHide(true)
		
		local TitleGiftInfo	= GetDailyRewardContentDesc(StageTitleLevel + 1)
		for i = 0, 3 do
			giftItem = TitleGiftInfo[i]
			if giftItem ~= nil then
				STDPackageContentsView[i].Bg:setHide(false)
				STDPackageContentsView[i].Icon:setHide(false)
				STDPackageContentsView[i].Text:setHide(false)
				thisGroup:RetainDynamicImage(giftItem.Icon)
				STDPackageContentsView[i].Icon:setDynamicImage(giftItem.Icon)
				STDPackageContentsView[i].Text:setText(tostring(giftItem.Num))
			else
				STDPackageContentsView[i].Bg:setHide(true)
				STDPackageContentsView[i].Icon:setHide(true)
				STDPackageContentsView[i].Text:setHide(true)
			end
		end
	
		UIMainFrame_StageTitleDetailInfo_TitleDetail_subbg:setHide(false)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_sline2:setHide(false)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_sline3:setHide(false)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_para3:setHide(false)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_para4:setHide(false)
	else
		UIMainFrame_StageTitleDetailInfo_TitleDetail_subbg:setHide(true)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_sline2:setHide(true)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_sline3:setHide(true)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_para3:setHide(true)
        UIMainFrame_StageTitleDetailInfo_TitleDetail_para4:setHide(true)
        
        for i = 0, 3 do
			STDPackageContentsView[i].Bg:setHide(true)
			STDPackageContentsView[i].Icon:setHide(true)
			STDPackageContentsView[i].Text:setHide(true)
		end
	end
end

function ShowStageTitleDetail(StageTitleLevel)
	--XCLOG("OK IN ShowStageTitleDetail... StageTitleLevel:" .. StageTitleLevel)
	PrepareStageTitleDetail(StageTitleLevel)
	UIMainFrame_StageTitleDetailInfo:setHide(false)
end

function HideStageTitleDetail()
	--XCLOG("OK IN HideStageTitleDetail...")
	UIMainFrame_StageTitleDetailInfo:setHide(true)
end

function PrepareStageTitleGet(StageTitleLevel)
	--XCLOG("OK IN PrepareStageTitleGet... StageTitleLevel:" .. StageTitleLevel)
	
	local TitleInfoStr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel))
	TitleInfo = json4lua_decode(TitleInfoStr)
	
	STGNameView:setText(SelfInfo.PlayerInfo.customName)
	local currentRepu = ArenaInfo.myArena.point
	STGRepuView:setText(tostring(currentRepu))
	STGTitleName:setText(TitleInfo.name)
	
	STGGiftNameView:setText(TitleInfo.PackageName)
	
	local TitleGiftInfo	= GetGiftContentDesc2(StageTitleLevel)
	for i = 0, 3 do
		giftItem = TitleGiftInfo[i]
		if giftItem ~= nil then
			STGPackageContentsView[i].Bg:setHide(false)
			STGPackageContentsView[i].Icon:setHide(false)
			STGPackageContentsView[i].Text:setHide(false)
			thisGroup:RetainDynamicImage(giftItem.Icon)
			STGPackageContentsView[i].Icon:setDynamicImage(giftItem.Icon)
			STGPackageContentsView[i].Text:setText(tostring(giftItem.Num))
		else
			STGPackageContentsView[i].Bg:setHide(true)
			STGPackageContentsView[i].Icon:setHide(true)
			STGPackageContentsView[i].Text:setHide(true)
		end
	end
	
	
	STGTokenNameView:setText(TitleInfo.tokenName)
	local tokenImage = "png/item/arena_token_small/" .. TitleInfo.resIcon
	thisGroup:RetainImage(tokenImage)
	STGTokenIconView:setImage(tokenImage)
	STGTokenAttribDescView:rtClear()
	local TokenAttribDescStr = GetTokenAttribDesc(StageTitleLevel)
	STGTokenAttribDescView:rtAppendText(TokenAttribDescStr, "Default-20", 20, "ffffffff", "")
end

function ShowStageTitleGet(StageTitleLevel)
	--XCLOG("OK IN ShowStageTitleGet... StageTitleLevel:" .. StageTitleLevel)
	PrepareStageTitleGet(StageTitleLevel)
	sendEvent(EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
	UIMainFrame_StageTitleGet:setHide(false)
end

function HideStageTitleGet()
	--XCLOG("OK IN HideStageTitleGet...")
	UIMainFrame_StageTitleGet:setHide(true)
end

function OnPressNewTitleConfirmButton(self)
	HideStageTitleGet()
end


--属性类型：属性数值|属性类型：属性数值
--1.气血上限
--2.攻击
--3.防御
--4.回复
--6.速度
--7.暴击
--8.暴击伤害加成

--物品ID：数量|物品ID：数量


TokenAttribDescTable = {}
TokenAttribDescTable[1] = "气血上限"
TokenAttribDescTable[2] = "攻击"
TokenAttribDescTable[3] = "防御"
TokenAttribDescTable[4] = "回复"
TokenAttribDescTable[5] = ""
TokenAttribDescTable[6] = "速度"
TokenAttribDescTable[7] = "暴击"
TokenAttribDescTable[8] = "暴击伤害加成"
function GetTokenAttribDesc(StageTitleLevel)
	local Text = ""
	local itemstr = DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel) .. "&&attrs")
	if itemstr == nil then
		return ""
	end
	local attribTable = json4lua_decode(itemstr)
	local attribTableSize = #attribTable
	for i = 1, attribTableSize do
		local t 	= attribTable[i][1]
		local value = attribTable[i][2]
		Text = Text .. tostring(TokenAttribDescTable[t]) .. "+" .. tostring(value)
		if i ~= attribTableSize then
			Text = Text .. ", "
		end
	end
	Text = Text .. "."
	return Text
end

function GetGiftContentDesc(StageTitleLevel)
	local Text = ""
	local hashstr 	= "arena_title&&" .. tostring(StageTitleLevel) .. "&&items"
	local itemstr 	= DataCenterGetUserArchiveObjectString(hashstr)
	local size		= DataCenterGetUserArchiveObjectSize(hashstr)
	if itemstr == nil then
		return ""
	end
	local ItemTable = json4lua_decode(itemstr)
	local count = 1
	for key, value in pairs(ItemTable) do
		local itemID = value.id
		local itemNum = value.value
		local itemNameStr = DataCenterGetUserArchiveObjectString("item_base&&" .. tostring(itemID))
		if itemNameStr ~= nil then
			local itemName = json4lua_decode(itemNameStr)
			Text = Text .. tostring(itemName.name) .. "x" .. tostring(itemNum)
			if count ~= size then
				Text = Text .. ", "
			end
		end
		count = count + 1
	end
	Text = Text .. "."
	return Text
end

function GetGiftContentDesc2(StageTitleLevel)
	local Text = ""
	local hashstr 	= "arena_title&&" .. tostring(StageTitleLevel) .. "&&items"
	local itemstr 	= DataCenterGetUserArchiveObjectString(hashstr)
	local size		= DataCenterGetUserArchiveObjectSize(hashstr)
	if itemstr == nil then
		return ""
	end
	local ItemTable = json4lua_decode(itemstr)
	local resTable = {}
	local count = 0
	for key, value in pairs(ItemTable) do
		local itemID = value.id
		local itemNum = value.value
		local itemInfoStr = DataCenterGetUserArchiveObjectString("item_base&&" .. tostring(itemID))
		if itemInfoStr ~= nil then
			local itemInfo = json4lua_decode(itemInfoStr)
			resTable[count] = {}
			resTable[count].Icon 	= ITEM_TYPE_TO_RES_PATH[itemInfo.type] .. itemInfo.icon
			resTable[count].Num		= itemNum
			count = count + 1
		end
	end
	return resTable
end

function ArenaRankToRepuPoint(Rank)
	local ArenaRankRangeStr = DataCenterGetUserArchiveObjectMemberKeys("arena_point")
	local ArenaRankRangeTmpTable = json4lua_decode(ArenaRankRangeStr)
	local size = #ArenaRankRangeTmpTable
	local ArenaRankRangeTable = {}
	for i = 1, size do
		ArenaRankRangeTable[i] = tonumber(ArenaRankRangeTmpTable[i])
	end
	table.sort(ArenaRankRangeTable)
	for i = 1, size do
		if Rank <= ArenaRankRangeTable[i] then
			local itemstr = DataCenterGetUserArchiveObjectString("arena_point&&" .. tostring(ArenaRankRangeTable[i]))
			local item = json4lua_decode(itemstr)
			return item.point
		end
	end
	return 1
end





-- *************************************************
-- Arena Daily Reward Functions
-- *************************************************
DRCurrentTitleView = nil
DRCurrentRepuView = nil
DRNextRepuDisView = nil
DRNextTitleView = nil

DRContentView = {}
DRNextContentView = {}

DailyRewardGetButtonOriginalPosX = 0
DailyRewardGetButtonOriginalPosY = 0

function DailyRewardInitialization()
	DRCurrentTitleView 	= UIMainFrame_DailyRewardGet_GetReward_titletext
	DRCurrentRepuView 	= UIMainFrame_DailyRewardGet_GetReward_currentRepu
	DRNextRepuDisView 	= UIMainFrame_DailyRewardGet_GetReward_RepuDis
	DRNextTitleView 	= UIMainFrame_DailyRewardGet_GetReward_NextTitle
	
	DRContentView[0] = {}
	DRContentView[0].Bg 	= UIMainFrame_DailyRewardGet_GetReward_pibg1
	DRContentView[0].Icon 	= UIMainFrame_DailyRewardGet_GetReward_pii1
	DRContentView[0].Text 	= UIMainFrame_DailyRewardGet_GetReward_pid1
	
	DRContentView[1] = {}
	DRContentView[1].Bg 	= UIMainFrame_DailyRewardGet_GetReward_pibg2
	DRContentView[1].Icon 	= UIMainFrame_DailyRewardGet_GetReward_pii2
	DRContentView[1].Text 	= UIMainFrame_DailyRewardGet_GetReward_pid2
	
	DRContentView[2] = {}
	DRContentView[2].Bg 	= UIMainFrame_DailyRewardGet_GetReward_pibg3
	DRContentView[2].Icon 	= UIMainFrame_DailyRewardGet_GetReward_pii3
	DRContentView[2].Text 	= UIMainFrame_DailyRewardGet_GetReward_pid3
	
	DRContentView[3] = {}
	DRContentView[3].Bg 	= UIMainFrame_DailyRewardGet_GetReward_pibg4
	DRContentView[3].Icon 	= UIMainFrame_DailyRewardGet_GetReward_pii4
	DRContentView[3].Text 	= UIMainFrame_DailyRewardGet_GetReward_pid4
        
	DRNextContentView[0] = {}
	DRNextContentView[0].Bg 	= UIMainFrame_DailyRewardGet_GetReward_npibg1
	DRNextContentView[0].Icon 	= UIMainFrame_DailyRewardGet_GetReward_npii1
	DRNextContentView[0].Text 	= UIMainFrame_DailyRewardGet_GetReward_npid1
	
	DRNextContentView[1] = {}
	DRNextContentView[1].Bg 	= UIMainFrame_DailyRewardGet_GetReward_npibg2
	DRNextContentView[1].Icon 	= UIMainFrame_DailyRewardGet_GetReward_npii2
	DRNextContentView[1].Text 	= UIMainFrame_DailyRewardGet_GetReward_npid2
	
	DRNextContentView[2] = {}
	DRNextContentView[2].Bg 	= UIMainFrame_DailyRewardGet_GetReward_npibg3
	DRNextContentView[2].Icon 	= UIMainFrame_DailyRewardGet_GetReward_npii3
	DRNextContentView[2].Text 	= UIMainFrame_DailyRewardGet_GetReward_npid3

	DRNextContentView[3] = {}
	DRNextContentView[3].Bg 	= UIMainFrame_DailyRewardGet_GetReward_npibg4
	DRNextContentView[3].Icon 	= UIMainFrame_DailyRewardGet_GetReward_npii4
	DRNextContentView[3].Text 	= UIMainFrame_DailyRewardGet_GetReward_npid4
end


function HideDailyRewardGet()
	UIMainFrame_DailyRewardGet:setHide(true)
end

function OnPressDailyRewardConfirmButton(self)
	HideDailyRewardGet()
end

function PrepareDailyRewardGet(StageTitleLevel)
	--XCLOG("OK IN PrepareDailyRewardGet... StageTitleLevel:" .. StageTitleLevel)
	
	local TitleInfoStr 	= DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel))
	local TitleInfo 	= json4lua_decode(TitleInfoStr)
	local currentRepu	= ArenaInfo.myArena.point

	DRCurrentTitleView:setText(TitleInfo.name)
	DRCurrentRepuView:setText(tostring(currentRepu))
	
	local DRInfo 	= GetDailyRewardContentDesc(StageTitleLevel)
	local ItemInfo 	= nil
	for i = 0, 3 do
		ItemInfo = DRInfo[i]
		if ItemInfo ~= nil then
			DRContentView[i].Bg:setHide(false)
			DRContentView[i].Icon:setHide(false)
			DRContentView[i].Text:setHide(false)
			thisGroup:RetainDynamicImage(ItemInfo.Icon)
			DRContentView[i].Icon:setDynamicImage(ItemInfo.Icon)
			DRContentView[i].Text:setText(tostring(ItemInfo.Num))
		else
			DRContentView[i].Bg:setHide(true)
			DRContentView[i].Icon:setHide(true)
			DRContentView[i].Text:setHide(true)
		end
	end

	local NextTitleInfo 	= nil
	local NextTitleInfoStr 	= DataCenterGetUserArchiveObjectString("arena_title&&" .. tostring(StageTitleLevel + 1))
	if NextTitleInfoStr ~= nil and NextTitleInfoStr ~= "null" then
		NextTitleInfo = json4lua_decode(NextTitleInfoStr)
	end
	
	if NextTitleInfo == nil then
		DRNextRepuDisView:setHide(true)
		DRNextTitleView:setHide(true)

        UIMainFrame_DailyRewardGet_GetReward_w5:setHide(true)
        UIMainFrame_DailyRewardGet_GetReward_w6:setHide(true)
        UIMainFrame_DailyRewardGet_GetReward_NextTitlebg:setHide(true)
        UIMainFrame_DailyRewardGet_GetReward_NextTitle:setHide(true)
        UIMainFrame_DailyRewardGet_GetReward_w7:setHide(true)

		for i = 0, 3 do
			DRNextContentView[i].Bg:setHide(true)
			DRNextContentView[i].Icon:setHide(true)
			DRNextContentView[i].Text:setHide(true)
		end
	
	else
		local nextTitleRequirePoint = NextTitleInfo.requirePoint
		local repuDis 				= nextTitleRequirePoint - currentRepu
		if repuDis < 0 then
			repuDis = 0
		end
	
		UIMainFrame_DailyRewardGet_GetReward_w5:setHide(false)
        UIMainFrame_DailyRewardGet_GetReward_w6:setHide(false)
        UIMainFrame_DailyRewardGet_GetReward_NextTitlebg:setHide(false)
        UIMainFrame_DailyRewardGet_GetReward_NextTitle:setHide(false)
        UIMainFrame_DailyRewardGet_GetReward_w7:setHide(false)
	
		DRNextRepuDisView:setHide(false)
		DRNextTitleView:setHide(false)
		DRNextRepuDisView:setText(tostring(repuDis))
		DRNextTitleView:setText(NextTitleInfo.name)
		
		local NDRInfo 	= GetDailyRewardContentDesc(StageTitleLevel + 1)
		ItemInfo = nil
		for i = 0, 3 do
			ItemInfo = NDRInfo[i]
			if ItemInfo ~= nil then
				DRNextContentView[i].Bg:setHide(false)
				DRNextContentView[i].Icon:setHide(false)
				DRNextContentView[i].Text:setHide(false)
				thisGroup:RetainDynamicImage(ItemInfo.Icon)
				DRNextContentView[i].Icon:setDynamicImage(ItemInfo.Icon)
				DRNextContentView[i].Text:setText(tostring(ItemInfo.Num))
			else
				DRNextContentView[i].Bg:setHide(true)
				DRNextContentView[i].Icon:setHide(true)
				DRNextContentView[i].Text:setHide(true)
			end
		end
	end	
end


function GetDailyRewardContentDesc(StageTitleLevel)
	local Text = ""
	local hashstr 	= "arena_title&&" .. tostring(StageTitleLevel) .. "&&dailyItems"
	local itemstr 	= DataCenterGetUserArchiveObjectString(hashstr)
	local size		= DataCenterGetUserArchiveObjectSize(hashstr)
	if itemstr == nil then
		return ""
	end
	local ItemTable = json4lua_decode(itemstr)
	local resTable = {}
	local count = 0
	for key, value in pairs(ItemTable) do
		local itemID = value.id
		local itemNum = value.value
		local itemInfoStr = DataCenterGetUserArchiveObjectString("item_base&&" .. tostring(itemID))
		if itemInfoStr ~= nil then
			local itemInfo = json4lua_decode(itemInfoStr)
			resTable[count] = {}
			resTable[count].Icon 	= ITEM_TYPE_TO_RES_PATH[itemInfo.type] .. itemInfo.icon
			resTable[count].Num		= itemNum
			count = count + 1
		end
	end
	return resTable
end

function OnPressGetDailyRewardBtn(self)
	--XCLOG("OK IN OnPressGetDailyRewardBtn .. ")
	sendBackEndRequest(thisGroup, "[\"Battle.drawArenaDailyReward\",[]]", "OnGetDailyRewardCallBack", 0)
end

function OnGetDailyRewardCallBack(event, is)
	--XCLOG("OK IN OnGetDailyRewardCallBack ..")
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnGetDailyRewardCallBack ... UD:" .. ud .. " STR:" .. str)
	end
	if (ec == 0) then
		local v = 1
		local jsonstr = json4lua_encode(v)
		DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&arenaReward", jsonstr)
		ShowDailyRewardGet(SelfInfo.PlayerInfo.title)
    elseif ec == -2 then
    	-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    
    elseif ec == -3 then
    	-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, nil, nil, false)
    	
    else
		-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
	end	
end


-- *************************************************
-- Repu Exchanges Functions
-- *************************************************

RepuExchangeListIsFilled = false
RepuExchangeListCtrls = nil
RepuExchangeItemIDList = nil
RepuExchangrItemBuyCount = nil
RepuExchangeItemNum = 0

function RepuExchangeInit()

	
end


function OnPressRepuExchangeButton(self)
	UIMainFrame_TopPanel_RankList:setHide(true)
    UIMainFrame_TopPanel_OfficialStage:setHide(true)
	-- UIMainFrame_TopPanel_Title:setText("声望兑换")
	UIMainFrame_TopPanel_Title:setText(GetMultiLang("ml_Arena&&RepuExchange"))
	ShowRepuExchangeList()
	HideArenaHistoryEntry()
	HideCurrentRepuPanel()
end

UserVipLevel = 0
function GetUserVipLevel()
	local vipPoint = GetDataFromDataCenterByKey("UserArchive&&player_info&&vipPoint")
	local vipLevel = DataCenterVipExp2Level(vipPoint)
	UserVipLevel = vipLevel
	--XCLOG("vipLevel:"..UserVipLevel)
end
function InitRepuExchangrItemBuyCount()
	GetUserVipLevel()
	RepuExchangrItemBuyCount = {}
	local max_id = DataCenterGetUserArchiveObjectSize("exchange_point")
	for i=1,max_id do
		local tab = {}

		local v = GetDataFromDataCenterByKey("exchange_point&&" .. tostring(i))
		if v.dailyCountCap == 0 then
			if v.countCap == 0 then
				--无限制
				tab.type = 1           
				tab.count = GetItemBuyTimesLeft( i , 1 , nil)
			else
				--总次数限购
				tab.type = 2  
				tab.count = GetItemBuyTimesLeft( i , 2 , v.countCap)         
			end
		else
			--每日限购
			--XCLOG("每日限购 VIP"..UserVipLevel.."//"..v.doubleVip)
			--XCLOG("dailyCountCap..."..v.dailyCountCap)
			tab.type = 3
			tab.count = GetItemBuyTimesLeft( i , 3 , v.dailyCountCap , v)
			if tab.count < 0 then
				tab.count = 0
			end             
		end
		RepuExchangrItemBuyCount[i] = tab
	end
	--XCLOG("物品购买信息："..json4lua_encode(RepuExchangrItemBuyCount))
end

function ShowRepuExchangeList()
	--初始化RepuExchangrItemBuyCount数据
	if RepuExchangrItemBuyCount == nil then
		InitRepuExchangrItemBuyCount()
	end

	PrepareRepuExchangeList()
	AdjustRepuExchangeItemDisplayInfo()
	UIMainFrame_RepuExchange:setHide(false)
end

function HideRepuExchangeList()
	UIMainFrame_RepuExchange:setHide(true)
end

function PrepareRepuExchangeList()
	UIMainFrame_RepuExchange_CurrRepu:setText(tostring(ArenaInfo.myArena.point))

	if RepuExchangeListIsFilled == true then
		return
	end
	RepuExchangeListIsFilled 	= true
	RepuExchangeListCtrls 		= {}
	RepuExchangeItemIDList 		= {}
	
	local c = 1
	local items = nil
	local itemId = 0
	local itemNum = 0
	local itemInfo = nil
	local iconfile = ""
	
	local max_id = DataCenterGetUserArchiveObjectSize("exchange_point")
	RepuExchangeItemNum = max_id
	local recommend_list = {}
	for i = 1, max_id do
		recommend_list[i] = false
	end
	local recommend_raw_list = GetDataFromDataCenterByKey("UserArchive&&exchange_point_recommend")
	if recommend_raw_list ~= nil then
		for i = 1, #(recommend_raw_list) do
			local id = recommend_raw_list[i]
			if id ~= nil and id > 0 and id <= max_id then
				recommend_list[id] = true
			end
		end
	end

	for i = 1, max_id do
		local v = GetDataFromDataCenterByKey("exchange_point&&" .. tostring(i))
		if v ~= nil then
			items = v.items
			for s, t in pairs(items) do
				itemId = t.id
				itemNum = t.value
				break
			end
			itemInfo = GetDataFromDataCenterByKey("item_base&&" .. itemId)
			if itemInfo ~= nil then
				iconfile = ITEM_TYPE_TO_RES_PATH[itemInfo.type]
				if iconfile == nil then
					iconfile = ""
				else
					iconfile = iconfile .. itemInfo.icon
				end

				RepuExchangeListCtrls[c] 	= CreateARepuExchangeBlock(c, itemInfo.name, itemNum, iconfile, v.point, v.requiredLv, RepuExchangrItemBuyCount[i] , GetFontColorByQuality(itemInfo.color), recommend_list[i])
				RepuExchangeItemIDList[c] 	= {}
				RepuExchangeItemIDList[c].id 	= v.id
				RepuExchangeItemIDList[c].repu 	= v.point
				RepuExchangeItemIDList[c].lv 	= v.requiredLv
				RepuExchangeItemIDList[c].iconFile = iconfile
				RepuExchangeItemIDList[c].name = itemInfo.name
				RepuExchangeItemIDList[c].itemId = itemId
				RepuExchangeItemIDList[c].desc = itemInfo.desc1

				c = c + 1
			end
		end
	end
	UIMainFrame_RepuExchange_List:setSize(UIMainFrame_RepuExchange_List:getWidth(), UIMainFrame_RepuExchange_List:getHeight())
end

--获取物品可以购买的数量
function GetItemBuyTimesLeft( itemIndex , aType , Num , v)
	
	if aType == 1 then
		return -1
	end

	if aType == 3 then
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&exchangedArenaItems&&" .. itemIndex )
		--XCLOG("aaaaaaa:"..tostring(json))

		local buyedCount = 0
		if json~=nil then
			buyedCount = json4lua_decode( json )
		end
		if (v.doubleVip ~= 0) and (UserVipLevel >= v.doubleVip) then 
			Num = 2 * Num
			--XCLOG("双倍")
		end  

		return Num - buyedCount
	end

	if aType == 2 then
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&item_shop&&exchangedArenaItems&&" .. itemIndex )
		--XCLOG("sssssssss:"..tostring(json))
		local buyedCount = 0
		if json~=nil then
			buyedCount = json4lua_decode( json )
		end
		return Num - buyedCount
	end
end

function AdjustRepuExchangeItemDisplayInfo()
	local LV = SelfInfo.PlayerInfo.level
	for i = 1, RepuExchangeItemNum do
		if RepuExchangeItemIDList[i] ~= nil then
			if RepuExchangeItemIDList[i].lv <= LV then
				RepuExchangeListCtrls[i].RequireLv:setHide(true)
			else
				--等级不足
				RepuExchangeListCtrls[i].RequireLv:setHide(false)
				RepuExchangeListCtrls[i].CountCap:setHide(true)
			end
		end
	end
end

 

function CreateARepuExchangeBlock(Count, ItemName, ItemNum, ItemIcon, RepuRequired, LVRequired, table , ItemNameColor, isRecommend)
	local ct = {}
	local X = 4
	local StartY = 5
	local Y = StartY + (144 * (Count - 1))
	local Tag = tostring(Count)
	ct.Base 		= AddView(UIMainFrame_RepuExchange_List, Tag, X, Y, 571, 144, false, false)
	ct.Bg			= AddImageView(ct.Base, Tag, 0, 0, 571, 144, false, false, false, "png/arena/repu_excg_block.png", false)
	ct.ItemName 	= AddLabelView(ct.Base, Tag, 145, 15, 160, 28, 0, "Default-22", 22, ItemNameColor, false, ItemName)
	ct.RequireLv	= AddLabelView(ct.Base, Tag, 390, 15, 160, 28, 1, "Default-20", 20, "FFFFFFFF", false, GetMultiLang("ml_Arena&&LevelRequired") .. tostring(LVRequired))

	--XCLOG("创建Cell:"..tostring(json4lua_encode(table)))
	if table.type == 1 then
		ct.CountCap	= AddLabelView(ct.Base, Tag, 390, 15, 160, 28, 1, "Default-20", 20, "FFFFFFFF", false, "")
	elseif table.type == 2 then
		ct.CountCap  = AddLabelView(ct.Base, Tag, 390, 15, 160, 28, 1, "Default-20", 20, "FFFFFFFF", false, GetMultiLang("ml_Arena&&duihuan") .. tostring(table.count))
	elseif table.type == 3 then
		--XCLOG("创建")
		ct.CountCap	= AddLabelView(ct.Base, Tag, 390, 15, 160, 28, 1, "Default-20", 20, "FFFFFFFF", false, GetMultiLang("ml_Arena&&jinriduihuan") .. tostring(table.count))
	end
	
	ct.ItemNum		= AddLabelView(ct.Base, Tag, 145, 64, 160, 24, 0, "Default-20", 20, "FFFFFFFF", false,  GetMultiLang("ml_Arena&&Number") .. tostring(ItemNum))
	ct.RequireRepu	= AddLabelView(ct.Base, Tag, 145, 100, 160, 24, 0, "Default-20", 20, "FFFFFFFF", false, GetMultiLang("ml_Arena&&RepuRequired") .. tostring(RepuRequired))
	
	ct.IconBg		= AddImageView(ct.Base, Tag, 21, 28, 91, 91, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png", false)
	ct.IconBg1		= AddImageView(ct.Base, Tag, 25, 32, 83, 83, false, false, false, "png/ui/frames/item_bg.png", false)
	ct.Icon			= AddImageView(ct.Base, Tag, 30, 37, 72, 72, false, false, false, ItemIcon, false)
	
	if isRecommend == true then
		ct.IconLabel = AddImageView(ct.Base, Tag, 61, 29, 50, 52, false, false, false, "png/ui/icons/Recommend.png", false)
	end
	
	ct.TipBtn		= AddButtonView(ct.Base, Tag, 21, 28, 90, 90, "OnPressRepuExchangeTipButton", nil, nil, nil, false, nil, nil, nil, 1, false)

	ct.BtnView 		= AddView(ct.Base, Tag, 440, 54, 120, 80, false, false)
	-- ct.Btn			= AddButtonView(ct.BtnView, Tag, 0, 0, 120, 80, "OnPressStartRepuExchangeButton", "Default-22", 22, "FFFFFFFF", false, "兑换", "png/ui/generalButtons/green_small_btn.png", "", 1, false)
	ct.Btn			= AddButtonView(ct.BtnView, Tag, 0, 0, 120, 80, "OnPressStartRepuExchangeButton", "Default-20", 20, "FFFFFFFF", false, GetMultiLang("ml_Arena&&Exchange"), "png/ui/generalButtons/green_small_btn.png", "", 1, false)
	
	return ct
end

function OnPressRepuExchangeTipButton(self)
	local t = self:getTag()
	local i = tonumber(t)
	if i == nil then
		return
	end
	local e = RepuExchangeItemIDList[i]
	if e == nil then
		return
	end
	local ox = 200
	local oy = 100
	ShowToolTip(UIMainFrame_RepuExchange, RepuExchangeListCtrls[i].TipBtn, e.iconFile, e.name, e.desc, 300, ox, oy)
end


CurrentSelectCell = nil
function OnPressStartRepuExchangeButton(self)
	local t = self:getTag()
	local i = tonumber(t)
	if i == nil then
		return
	end
	local e = RepuExchangeItemIDList[i]
	if e == nil then
		return
	end
	
	local cr = ArenaInfo.myArena.point
	local cl = SelfInfo.PlayerInfo.level
	if cl < e.lv then
		-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "抱歉, 您当前等级过低, 无法进行兑换.", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&LevelTooLowToExchangePrompt"), nil, nil, nil, nil, false)
		return
	end
	if cr < e.repu then
		-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "您当前声望值不足, 无法进行兑换.", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&NotEnoughRepuPrompt"), nil, nil, nil, nil, false)
		return
	end

	if RepuExchangrItemBuyCount[i].type ~= 1 and RepuExchangrItemBuyCount[i].count <= 0 then
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&buyCountLittle"), nil, nil, nil, nil, false)
		return
	end
	CurrentSelectCell = e.id
	sendBackEndRequest(thisGroup, "[\"Battle.exchangeArenaPoint\",[" .. tostring(e.id) .. "]]", "OnRepuExchangeCallBack", 0)

end

function OnRepuExchangeCallBack(event, is)
	--XCLOG("OK IN OnRepuExchangeCallBack ..")
	local ec, ud
	local str = "null"
	if is:available() then
		ec = is:readInt()
		ud = is:readInt()
		str = is:readUTF8()
		--XCLOG("OK IN OnRepuExchangeCallBack ... UD:" .. ud .. " STR:" .. str .. "ec" .. ec)
	end
	if (ec == 0) then
		-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "恭喜少侠, 兑换成功!", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&ExchangeDonePrompt"), nil, nil, nil, nil, false)
		local t = json4lua_decode(str)
		local nr = t.point

		ArenaInfo.myArena.point = nr
		PrepareRepuExchangeList()
		FlushBuyCount( CurrentSelectCell )
		ShowCurrentRepuPanel()
    elseif ec == -2 then
    	-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    
    elseif ec == -3 then
    	-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, nil, nil, false)
    	ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, nil, nil, false)
    	
    else
		-- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
		ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
	end	
end


function FlushBuyCount( index )
	if RepuExchangrItemBuyCount[index].type ~= 1 then
		RepuExchangrItemBuyCount[index].count = RepuExchangrItemBuyCount[index].count - 1

		if RepuExchangrItemBuyCount[index].type == 2 then
			RepuExchangeListCtrls[index].CountCap:setText(GetMultiLang("ml_Arena&&duihuan")..RepuExchangrItemBuyCount[index].count)
		else
			RepuExchangeListCtrls[index].CountCap:setText(GetMultiLang("ml_Arena&&jinriduihuan")..RepuExchangrItemBuyCount[index].count)
		end
	end
end




























