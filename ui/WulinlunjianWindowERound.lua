
function InitERoundUI()
    RefreshTargetCDTimer = RegistTimerEvent(1, RefreshTargetCDTimerFunction, nil)
end

function ShowERoundUI()
    --XCLOG("Wulinlunjian.ShowERoundUI...........")

    UIMainFrameERound_RankList_Nothing:setText(MultiLangTable.emptyRankList)
    UIMainFrameERound:setHide(false)
    ShowDefaultERoundUI()
    GetTeamInfo()
end

function HideERoundUI()
    UIMainFrameERound:setHide(true)
end

function ShowDefaultERoundUI()
    UIMainFrameERound_RingFightPlayerView:setHide(true)
    -- UIMainFrameERound_PointRankingView:setHide(true)
    UIMainFrameERound_TeamInfo:setHide(false)
end

function RefreshTargetCDTimerFunction()
    local nextRefreshReadyTime = ERoundRefreshTime + globalSettings.refreshTargetCDInERoundInSeconds
    local secondsToNextRefresh = nextRefreshReadyTime - DataCenterGetServerTime()
    if secondsToNextRefresh < 0 then
        secondsToNextRefresh = 0
    end
    local timeText = FormatDuration(secondsToNextRefresh)
    UIMainFrameERound_TeamInfo_RefreshCDCountingDown:setText(timeText)
    if secondsToNextRefresh == 0 then
        UIMainFrameERound_TeamInfo_RefreshButton:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCostItemIcon:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCostItemCount:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCDCountingDown:setHide(true)
        DisableTimer(RefreshTargetCDTimer)
    end
end

function RefreshERoundTeamInfo()
    UIMainFrameERound_TeamInfo_Score:setText(tostring(myInfo.score1))
    UIMainFrameERound_TeamInfo_TeamId:setText(tostring(myInfo.teamId))
    local battleCountLeft = staticConfig.stage1Count - myInfo.battleCount
    if battleCountLeft < 0 then
        battleCountLeft = 0
    end
    UIMainFrameERound_TeamInfo_BattleCount:setText(string.format("%d / %d", battleCountLeft, staticConfig.stage1Count))
    UIMainFrameERound_TeamInfo_RefreshCostItemCount:setText(tostring(staticConfig.refreshCost))
    SendRefreshERoundTargetsRequest(false)
end

function SendRefreshERoundTargetsRequest(costOrNot)
    printf("WuLinLunJian.SendRefreshERoundTargetsRequest...")
    local requestData = {}
    requestData[1] = "WuLinLunJian.getStage1Targets"
    requestData[2] = {}
    requestData[2][1] = costOrNot
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("SendRefreshERoundTargetsRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnRefreshERoundTargetsCallBack", 0)
end

function OnRefreshERoundTargetsCallBack(event, is)
    --XCLOG("OK IN WuLinLunJian.OnRefreshERoundTargetsCallBack")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnRefreshERoundTargetsCallBack ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        eRoundTargets = tmptable.targets
        if (tmptable.wulinRefreshTime ~= nil) then
            ERoundRefreshTime = tmptable.wulinRefreshTime
        end
        RefreshERoundTargetsUI(eRoundTargets)
    elseif ec == -2 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    elseif ec == -3 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, SendGetArenaInfoRequest, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendGetArenaInfoRequest, nil, false)
    else
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    end
end

function objectToArray( aObject )
    local array = {}
    for k,v in pairs(aObject) do
        table.insert(array,v)
    end
    -- --XCLOG("array.."..json4lua_encode(array))
    return array
end

function sortArrayByBattlePoint(a, b)
    if a.battlePoint == nil then
        a.battlePoint = 0
    end
    if b.battlePoint == nil then
        b.battlePoint = 0
    end
    return a.battlePoint > b.battlePoint
end

function RefreshERoundTargetsUI(targets)
    --取数据
    -- MainView_RingFightPlayerView_BottomView_FlushButton:setTag(index)
    local targetsArray = objectToArray(targets)
    table.sort(targetsArray, sortArrayByBattlePoint)
    --XCLOG("targetsArray.."..json4lua_encode(targetsArray))

    UIMainFrameERound_RingFightPlayerView:setHide(false)
    UIMainFrameERound_RingFightPlayerView_BottomView_ItemList:setHide(false)

    local winLeiTaiPoint = 0
    local parentView = UIMainFrameERound_RingFightPlayerView_BottomView_ItemList
    parentView:deleteAllSubView()
    parentView:scrollToTop()
    local posY = 0
    for k, v in pairs(targetsArray) do
        printf("target[%d]: str:[%s]", k, json4lua_encode(v))
        AddERoundTargetCell(parentView, posY, v)
        posY = posY + 155
        winLeiTaiPoint = winLeiTaiPoint + v.leitaiPoint
    end 
    parentView:setSize(parentView:getWidth(),parentView:getHeight())

    local secondsPassedSinceLastRefresh = DataCenterGetServerTime() - ERoundRefreshTime
    if secondsPassedSinceLastRefresh > globalSettings.refreshTargetCDInERoundInSeconds then
        UIMainFrameERound_TeamInfo_RefreshButton:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCostItemIcon:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCostItemCount:setHide(false)
        UIMainFrameERound_TeamInfo_RefreshCDCountingDown:setHide(true)
        DisableTimer(RefreshTargetCDTimer)
    else
        UIMainFrameERound_TeamInfo_RefreshButton:setHide(true)
        UIMainFrameERound_TeamInfo_RefreshCostItemIcon:setHide(true)
        UIMainFrameERound_TeamInfo_RefreshCostItemCount:setHide(true)
        UIMainFrameERound_TeamInfo_RefreshCDCountingDown:setHide(false)
        RefreshTargetCDTimerFunction()
        EnableTimer(RefreshTargetCDTimer)
    end

    -- local k1 = GetGlobalSettingsValueByKey("leitaiPointModk3")
    -- MainView_RingFightPlayerView_BottomView_WinTitleTf:setText(GetMultiLang2("ml_RingFightingWindow&&fightforpoint",1,math.floor(winLeiTaiPoint*k1)))   
    -- local count = GetGlobalSettingsValueByKey("refreshYXTCount")
    -- MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtClear()
    -- MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendText(GetMultiLang("ml_RingFightingWindow&&fighttoexpend").." " , "Default-24" , 24 , "ffffffff", "")    
    -- YingXiongTieItemImageSrc = GetItemImageByID(YingXiongTieItemID)
    -- thisGroup:RetainDynamicImage(YingXiongTieItemImageSrc)
    -- --XCLOG("YingXiongTieItemImageSrc .... " .. YingXiongTieItemImageSrc)
    -- MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendImage(YingXiongTieItemImageSrc,50,50)
    -- local h = MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:rtAppendText("*"..count, "Default-24" , 24 ,  "ffffffff", "")
    -- MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:setSize(MainView_RingFightPlayerView_BottomView_RefreshKeeperTf:getWidth(),h)
    -- MainView_RingFightPlayerView_BottomView_YingXiongTieCountTf:setText("*"..GetYingXiongTieCount())
end

function AddERoundTargetCell(parentView, posY, targetData)
    -- {"1900000633":{"uid":"1900000633","zone":"1","clear":0,"customName":"Testgame101","battlePoint":4963448,"currLeader":6084,"vipPoint":49117650,"level":106,"alliance_id":0,"leitaiPoint":20}
    local baseView = AddView(parentView, "baseView", 46, posY, 547, 142, true, false)

    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local cellBg = ""
    if targetData.clear == 0 then
		cellBg = "png/ui/windows/RingFightWindow/cellLightBg.png"
	else
		cellBg = "png/ui/windows/RingFightWindow/cellGrayBg.png"
	end
	--cellBg = "png/ui/windows/RingFightWindow/cellBg.png"
	AddImageView(baseView, "bg", 0, 0, 547, 142, false, false, false, cellBg)
	AddLabelView(baseView, "taskTitle", 12, 8, 20, 15, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang2("ml_MythicalAnimalsWindow&&level")..targetData.level)

	-- if targetData.alliance_icon ~= nil and targetData.alliance_icon ~= "" then
	-- 	AddImageView(baseView, "arenaIcon", 345, 5,  28,  28, false, false, false, "png/ui/alliance/allianceIcon/icon_"..targetData.alliance_icon..".png", true)
	-- end
	if targetData.alliance_name == nil or targetData.alliance_name == "" then
		AddLabelView(baseView, "titleLabel", 390, 5, 170, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_FriendListWindow&&NoneAlliance"))
	else
		AddLabelView(baseView, "titleLabel", 390, 5, 170, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, targetData.alliance_name)
	end 
	
	local vipLevel = DataCenterVipExp2Level(targetData.vipPoint)
 	AddImageView(baseView, "vipIcon", 105, 5,  35,  28, false, false, false, "png/arena/v"..vipLevel..".png", true)
 	AddLabelView(baseView, "nameLabel", 147, 5, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, targetData.customName)

 	local talent = GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&talent")
 	local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(talent)

    local herobg = AddImageView(baseView, "bg", 1, 34, 100, 100, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    local iconW = 105
    local iconH = 105
    local resID = GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&resID2")
    if (resID ~= nil and esID ~= "") then
        if key == 111 then
            local resID = GetDataFromDataCenterByKey("pet_skin&&"..cardData.data.skinId.."&&resID2")
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        else
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        end
        local heroicon = AddImageView(baseView, "icon", 4, 36, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
    end


 	local heroframe = AddImageView(baseView, "frame", 0, 32, iconW, iconH, false, false, false, heroFrameUrl, true)

 	local elementId = GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&elementAttr")


    local elementIcon = AddImageView(baseView, "icon",3, 35,  19, 19, false, false, false, "png/ui/icons/element_"..CARD_ELEMENT_DICT[elementId]..".png", true)
    -- local kungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(baseView, "kungfu", 23, 34, 21, 21)
    -- SetHeroPracticeInternalBadgeImages(kungfuInteralIcon, 1)

    local herobottomview = AddView(baseView, "bottomview", 10, iconH+20, 84, 19, false, false)

    local starUrl
 	local starCount = GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&starLevel")
 	local maxStarCount = GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&maxStarLevel")
 	local posX = 0
 	if starCount > 6 then
        if maxStarCount > 5 then
            maxStarCount = 5
        end
        for i=1, maxStarCount do
            if i <= starCount then
                starUrl         = "png/ui/icons/small_star_1.png"
            else
                starUrl         = "png/ui/icons/big_star_off.png"
            end
            AddImageView( HeroBottomView, i, posX, 0, 18, 19, false, false, false, starUrl,true)
            posX                = posX + 18
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                AddImageView(HeroBottomView, "herostar", posX, -4, 22, 26, false, false, false,"png/ui/icons/big_star_on.png" )
                posX = posX + 18
            else
                AddImageView(HeroBottomView, "herostar", posX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
                posX = posX + 18
            end
        end
    end
    if GetDataFromDataCenterByKey("card_base&&"..targetData.currLeader.."&&starLevel") > 5 then
        posX = 18 * 5
    end
    --XCLOG("posX.."..posX)
    herobottomview:setSize(posX,19)
    herobottomview:setX( (iconW - posX)/2 )

    AddLabelView(baseView, "pointLabel", 147, 50, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang2("ml_RingFightingWindow&&addPoint",1,targetData.leitaiPoint))
    AddLabelView(baseView, "fightLabel", 147, 90, 40, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetMultiLang("ml_RingFightingWindow&&ZhanLi")..targetData.battlePoint)


    local detailBtn = AddButtonView( baseView, targetData.uid, 0, 0, 547, 142, "OnPressERoundTargetDetailInfoButton")
    detailBtn:setDefaultClick(false)

    local fightBtn = AddButtonView(baseView, targetData.uid, 370, 40, 94, 96, "OnPressERoundTargetFightingButton", "Default-24", 24, "ffffffff", false, "", "png/ui/windows/RingFightWindow/btn_tiaozhan.png", "png/ui/windows/RingFightWindow/btn_tiaozhan.png")
	fightBtn:setDefaultClick(false)

	-- local taskId = RingFightingTable[tonumber(CurrentSelectRingTask)].id
	-- --XCLOG("taskId ..... " .. taskId)
	-- local changeCount = GetDataFromDataCenterByKey("UserArchive&&user_challenge&&count&&"..tostring(taskId))
	-- -- local changeCount = RingFightingTable[tonumber(CurrentSelectRingTask)].winCount
	-- --XCLOG("changeCount ..... " .. changeCount)
	-- if changeCount == nil then
	-- 	changeCount = 0
	-- end
	-- local yXTUseOneCount = GetGlobalSettingsValueByKey("leitaiCostIncrement")
	-- --XCLOG("yXTUseOneCount ..... " .. yXTUseOneCount)
	-- local costBaseCount = GetGlobalSettingsValueByKey("refreshYXTCount")
	-- --XCLOG("costBaseCount ..... " .. costBaseCount)
	-- local costCount = costBaseCount
	-- if changeCount < yXTUseOneCount then
	-- 	costCount = costBaseCount
	-- else
	-- 	costCount = costBaseCount + (changeCount - yXTUseOneCount) + 1
	-- end
	-- --XCLOG("costCount ..... " .. costCount)
	local icon = AddImageView(baseView, "YXTicon", 465, 100, 32, 32, false, false, false, "png/item/material/yingxiongtie.png", true)
	local cost = AddLabelView(baseView, "costYXT", 505, 110, 40, 22, AlignLeft, "Default-24", 24, levelFontColor, false, "*" .. 1)
	if targetData.clear == 0 then
		detailBtn:setHide(false)
		fightBtn:setHide(false)
		icon:setHide(false)
		cost:setHide(false)
	else
		detailBtn:setHide(true)
		fightBtn:setHide(true)
		icon:setHide(true)
		cost:setHide(true)
	end
end

function OnPressERoundTargetDetailInfoButton(btn)
    local uid = tonumber(btn:getTag())
    printf("WuLinLunJian.OnPressERoundTargetDetailInfoButton uid:%d", uid)
    local requestData = {}
    requestData[1] = "WuLinLunJian.getStage1TargetUserDetail"
    requestData[2] = {}
    requestData[2][1] = uid
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("OnPressERoundTargetDetailInfoButton.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetERoundTargetUserDetailCallback", 0)
end

function OnGetERoundTargetUserDetailCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetERoundTargetUserDetailCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetERoundTargetUserDetailCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
    	local bos = ByteArrayOutputStream()
    	bos:writeInt(0) -- not used
	    bos:writeUTF8(str)
        local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_SEND_RING_KEEPER_MESSAGE, bis, "RingFightingInfoWindow")
        ShowWindowByName("RingFightingInfoWindow", true)
    elseif ec == -2 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    elseif ec == -3 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, SendGetArenaInfoRequest, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendGetArenaInfoRequest, nil, false)
    else
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    end
end

function OnPressERoundTargetFightingButton(btn)
    local uidString = btn:getTag()
    StartERoundFight(uidString)
end

function StartERoundFight(uidString)
	--XCLOG("开始Wulinlunjian Stage1 战斗")
	local bos = ByteArrayOutputStream()
    local currentBattleCount = myInfo.battleCount
    if currentBattleCount == nil then
        currentBattleCount = 0
    end
    local battleCountLeftBeforeCurrentBattle = staticConfig.stage1Count - currentBattleCount
    if battleCountLeftBeforeCurrentBattle <= 0 then
        local messageInfo = MultiLangTable.reachMaxBattleCount
        ShowMessage(UIMainFrameBeginSeason, "xx", nil, messageInfo, nil, nil, nil, nil, false)
        return
    end

    bos:writeInt(battleCountLeftBeforeCurrentBattle)
    bos:writeUTF8(uidString)
    local bis = OutputStreamToInputStream( bos )
	sendEvent(EVENT_ARENA_START_WULINLUNJIAN_STAGE1_PVP, bis, "Arena", true)
end


function OnPressERoundRankListButton()
    ShowERoundRankList()
    SendGetERoundRankListRequest()
end

function OnPressCloseERoundRankListButton()
    HideERoundRankList()
end

function HideERoundRankList()
    UIMainFrameERound_RankList:setHide(true)
end

function ShowERoundRankList()
    UIMainFrameERound_RankList:setHide(false)
end

function SendGetERoundRankListRequest()
    printf("WuLinLunJian.SendGetERoundRankListRequest...")
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getStage1Rank\",[]]", "OnGetERoundRankListRequestCallback", 0)
end

function OnGetERoundRankListRequestCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetERoundRankListRequestCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetERoundRankListRequestCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        RefreshERoundRankListUI(tmptable.rank)
    elseif ec == -2 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接超时，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkTimeoutPrompt"), nil, nil, nil, nil, false)
    elseif ec == -3 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "后台数据已经刷新, 点按确定继续.", nil, nil, SendGetArenaInfoRequest, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataRefreshedPrompt"), nil, nil, SendGetArenaInfoRequest, nil, false)
    else
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "网络连接异常，请检查网络连接后重试。", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    end
end

function RefreshERoundRankListUI(rankList)
    printf("ok in RefreshERoundRankListUI...")
    -- "rank":[[1900000633,3050,"BigBro",1],[1900000638,3000,"BBBBB",3]]
    UIMainFrameERound_RankList_RankList:deleteAllSubView()
    local myTeamRank = 0
    local myTeamScore = 0
    local itemCount = #rankList
    printf("ok in RefreshERoundRankListUI... itemCount:%d", itemCount)
    for i = 1, itemCount do
        local item = rankList[i]
        local teamId = item[1]
        local teamScore = item[2]
        local teamName = item[3]
        local teamIcon = item[4]
        printf("ok in RefreshERoundRankListUI... call AddOneERoundRankListItem i:%d", i)
        AddOneERoundRankListItem(i, teamId, teamName, teamScore, teamIcon)
        if myInfo.teamId == teamId then
            myTeamRank = i
            myTeamScore = teamScore
        end
    end
    UIMainFrameERound_RankList_RankList:setSize(UIMainFrameERound_RankList_RankList:getWidth(), UIMainFrameERound_RankList_RankList:getHeight())

    UIMainFrameERound_RankList_Nothing:setHide(itemCount > 0)

    if itemCount > 0 and myTeamRank > 0 then
        UIMainFrameERound_RankList_YourRank:setText(tostring(myTeamRank))
        UIMainFrameERound_RankList_YourScore:setText(tostring(myTeamScore))
    else
        UIMainFrameERound_RankList_YourRank:setText("-")
        UIMainFrameERound_RankList_YourScore:setText(tostring(myInfo.score1))
    end
end


function AddOneERoundRankListItem(i, teamId, teamName, teamScore, icon)
    printf("ok in AddOneERoundRankListItem i:%d teamId:%s", i, teamId)
    local fontType = "Default-20"
    local fontSize = 20
    local fontColor = "ffffffff"
    local itemWidth = 510
    local itemHeight = 86
    local gapY = 3
    local baseview = AddView(UIMainFrameERound_RankList_RankList, "itembaseview",  0,  (i - 1) * (itemHeight + gapY),  itemWidth,  itemHeight, false, false)
    AddImageView(baseview, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/Wulinlunjian/BeginSeason/tag-info.png", false)
    AddLabelView(baseview, "RankLabel", 100, 7, 50, 20, AlignCenter, fontType, fontSize, fontColor, false, "Hạng ")
    AddLabelView(baseview, "RankNumber", 150, 7, 100, 20, AlignLeft, fontType, fontSize, fontColor, false, i)

    local iconIndex = icon
    if iconIndex == nil or iconIndex < 1 or iconIndex > 10 then
        iconIndex = 1
    end
    AddImageView(baseview, "teamIcon", 30, 37, 45, 45, false, false, false, teamIconUrl[iconIndex], false)
    AddLabelView(baseview, "teamName", 100, 45, 100, 25, AlignLeft, fontType, fontSize, fontColor, false, teamName)

    AddLabelView(baseview, "ScoreLabel", 320, 45, 100, 25, AlignLeft, fontType, fontSize, fontColor, false, "Điểm:")
    AddLabelView(baseview, "Score", 385, 45, 100, 25, AlignLeft, fontType, fontSize, fontColor, false, teamScore)
end


function OnPressERoundRefreshTargetsButton()
    SendRefreshERoundTargetsRequest(true)
end