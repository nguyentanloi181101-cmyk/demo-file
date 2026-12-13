
function InitFRoundUI()
    FRoundTargetSlots = {}
    FRoundTargetSlots[1] = {}
    FRoundTargetSlots[2] = {}
    FRoundTargetSlots[3] = {}
    FRoundTargetSlots[4] = {}
    FRoundTargetSlots[5] = {}
    
    FRoundTargetSlots[1].standPoint = UIMainFrameFRound_Main_Team_m1_StandPoint
    FRoundTargetSlots[1].nameBg = UIMainFrameFRound_Main_Team_m1_NameBg
    FRoundTargetSlots[1].nameInfo = UIMainFrameFRound_Main_Team_m1_NameInfo
    FRoundTargetSlots[1].button = UIMainFrameFRound_Main_Team_m1_1

    FRoundTargetSlots[2].standPoint = UIMainFrameFRound_Main_Team_m2_StandPoint
    FRoundTargetSlots[2].nameBg = UIMainFrameFRound_Main_Team_m2_NameBg
    FRoundTargetSlots[2].nameInfo = UIMainFrameFRound_Main_Team_m2_NameInfo
    FRoundTargetSlots[2].button = UIMainFrameFRound_Main_Team_m2_2

    FRoundTargetSlots[3].standPoint = UIMainFrameFRound_Main_Team_m3_StandPoint
    FRoundTargetSlots[3].nameBg = UIMainFrameFRound_Main_Team_m3_NameBg
    FRoundTargetSlots[3].nameInfo = UIMainFrameFRound_Main_Team_m3_NameInfo
    FRoundTargetSlots[3].button = UIMainFrameFRound_Main_Team_m3_3

    FRoundTargetSlots[4].standPoint = UIMainFrameFRound_Main_Team_m4_StandPoint
    FRoundTargetSlots[4].nameBg = UIMainFrameFRound_Main_Team_m4_NameBg
    FRoundTargetSlots[4].nameInfo = UIMainFrameFRound_Main_Team_m4_NameInfo
    FRoundTargetSlots[4].button = UIMainFrameFRound_Main_Team_m4_4

    FRoundTargetSlots[5].standPoint = UIMainFrameFRound_Main_Team_m5_StandPoint
    FRoundTargetSlots[5].nameBg = UIMainFrameFRound_Main_Team_m5_NameBg
    FRoundTargetSlots[5].nameInfo = UIMainFrameFRound_Main_Team_m5_NameInfo
    FRoundTargetSlots[5].button = UIMainFrameFRound_Main_Team_m5_5

    FRoundSelfSlot = {}
    FRoundSelfSlot.standPoint = UIMainFrameFRound_Main_Team_self_StandPoint
    FRoundSelfSlot.nameBg = UIMainFrameFRound_Main_Team_self_NameBg
    FRoundSelfSlot.nameInfo = UIMainFrameFRound_Main_Team_self_NameInfo

    ArenaConfirmUIInitialization()
    ArenaHistoryInit()
end

function ShowFRoundUI(NeedRefresh)
    --XCLOG("Wulinlunjian.ShowFRoundUI...........")
    ArenaHistory_Nothing:setText(MultiLangTable.noBattleHistoryYet)
    UIMainFrameFRound:setHide(false)
    ShowDefaultFRoundUI()
    GetTeamInfo()
end

function HideFRoundUI()
    UIMainFrameFRound:setHide(true)
end

function ShowDefaultFRoundUI()
    CloseFRoundTargetSlot(1)
    CloseFRoundTargetSlot(2)
    CloseFRoundTargetSlot(3)
    CloseFRoundTargetSlot(4)
    CloseFRoundTargetSlot(5)
    CloseFRoundSelfSlot()

    UIMainFrameFRound_Main_BattleInfo:setHide(true)
    UIMainFrameFRound_Main_SideRankList:setHide(true)
end


function SendGetFRoundRankListRequest()
    printf("WuLinLunJian.SendGetFRoundRankListRequest...")
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getStage2Rank\",[]]", "OnGetFRoundRankListCallback", 0)
end

function OnGetFRoundRankListCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankListCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankListCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        -- [{"rank":[["1900000633",727961,"BigBro",1],["1900000638",571824,"BBBBB",3]]
        RefreshSideRankListAndBattleInfo(tmptable.myTeamId, tmptable.rank.rank)
    elseif ec == 43 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "今天的比武次数已用完！", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ChallengeTicketsRunOutPrompt1"), nil, nil, nil, nil, false)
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

function RefreshSideRankListAndBattleInfo(myTeamID, rankData)
    local myTeamRank = 0
    local rankItemCount = #rankData
    for i = 1, rankItemCount do
        local rankItem = rankData[i]
        if rankItem[1] == myTeamID then
            myTeamRank = i
            break
        end
    end
    printf("ok in RefreshSideRankListAndBattleInfo rankItemCount:%d myTeamRank:%d myPersonalRank:%d", rankItemCount, myTeamRank, tostring(myInfo.rank2))

    UIMainFrameFRound_Main_SideRankList_R1:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R1Name:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R1Score:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R2:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R2Name:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R2Score:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R3:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R3Name:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R3Score:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R4:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R4Name:setHide(true)
    UIMainFrameFRound_Main_SideRankList_R4Score:setHide(true)
    UIMainFrameFRound_Main_SideRankList_RSName:setHide(true)
    UIMainFrameFRound_Main_SideRankList_RSScore:setHide(true)

    if rankItemCount > 0 then
        UIMainFrameFRound_Main_SideRankList_R1:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R1Name:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R1Score:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R1Name:setText(tostring(rankData[1][3]))
        UIMainFrameFRound_Main_SideRankList_R1Score:setText(tostring(rankData[1][2]))
    end
    if rankItemCount > 1 then
        UIMainFrameFRound_Main_SideRankList_R2:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R2Name:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R2Score:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R2Name:setText(tostring(rankData[2][3]))
        UIMainFrameFRound_Main_SideRankList_R2Score:setText(tostring(rankData[2][2]))
    end
    if rankItemCount > 2 then
        UIMainFrameFRound_Main_SideRankList_R3:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R3Name:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R3Score:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R3Name:setText(tostring(rankData[3][3]))
        UIMainFrameFRound_Main_SideRankList_R3Score:setText(tostring(rankData[3][2]))
    end
    if rankItemCount > 3 then
        UIMainFrameFRound_Main_SideRankList_R4:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R4Name:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R4Score:setHide(false)
        UIMainFrameFRound_Main_SideRankList_R4Name:setText(tostring(rankData[4][3]))
        UIMainFrameFRound_Main_SideRankList_R4Score:setText(tostring(rankData[4][2]))
    end

    UIMainFrameFRound_Main_SideRankList:setHide(false)

    local scoreRate = 0
    if rankItemCount > 0 and myTeamRank > 3 then
        UIMainFrameFRound_Main_SideRankList_RSName:setHide(false)
        UIMainFrameFRound_Main_SideRankList_RSScore:setHide(false)
        UIMainFrameFRound_Main_SideRankList_RSName:setText(tostring(rankData[myTeamRank][3]))
        UIMainFrameFRound_Main_SideRankList_RSScore:setText(tostring(rankData[myTeamRank][2]))
    end

    if myInfo.rank2 ~= nil then
        scoreRate = RankToRepuPoint(myInfo.rank2)
        printf("ok in RefreshSideRankListAndBattleInfo rankItemCount:%d myPersonalRank:%d scoreRate:%d", rankItemCount, myInfo.rank2, scoreRate)
        UIMainFrameFRound_Main_BattleInfo_ScoreRate:setText(tostring(scoreRate))
    end
    local countLeft = staticConfig.stage2Count - myInfo.battleCount
    if countLeft < 0 then
        countLeft = 0
    end
    UIMainFrameFRound_Main_BattleInfo_BattleCount:setText(string.format("%d / %d", countLeft, staticConfig.stage2Count))
    UIMainFrameFRound_Main_BattleInfo:setHide(false)
end

function RankToRepuPoint(Rank)
	local ArenaRankRangeStr = DataCenterGetUserArchiveObjectMemberKeys("city_battle_point")
	local ArenaRankRangeTmpTable = json4lua_decode(ArenaRankRangeStr)
	local size = #ArenaRankRangeTmpTable
	local ArenaRankRangeTable = {}
	for i = 1, size do
		ArenaRankRangeTable[i] = tonumber(ArenaRankRangeTmpTable[i])
	end
	table.sort(ArenaRankRangeTable)
	for i = 1, size do
		if Rank <= ArenaRankRangeTable[i] then
			local itemstr = DataCenterGetUserArchiveObjectString("city_battle_point&&" .. tostring(ArenaRankRangeTable[i]))
			local item = json4lua_decode(itemstr)
			return item.point
		end
	end
	return 1
end

function SendGetFRoundTargetsRequest()
    printf("WuLinLunJian.SendGetFRoundTargetsRequest...")
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getFinalBattleRankInfo\",[]]", "OnGetFinalBattleRankInfoCallback", 0)
end

function OnGetFinalBattleRankInfoCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetFinalBattleRankInfoCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetFinalBattleRankInfoCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        fRoundTargets = tmptable.users
        RefreshFRoundTargets()
        SendGetFRoundRankListRequest()
    elseif ec == 43 then
        -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "今天的比武次数已用完！", nil, nil, nil, nil, false)
        ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ChallengeTicketsRunOutPrompt1"), nil, nil, nil, nil, false)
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

function RefreshFRoundTargets()
    ShowWait(DoRealJobSetupFRoundTargets, UIMainFrameFRound_Main)
end


FRoundTargetCount = 5
FRoundTargetRoleViewTable = {}
FRoundTargetDataTable = {}
FRoundSelfRoleView = nil

function DoRealJobSetupFRoundTargets()
    local targetCount = #fRoundTargets
    if targetCount == 0 then
        return
    end

    CreateFRoundTargetViews()
end

function DeleteFRoundTargetRoles()
    if FRoundTargetRoleViewTable ~= nil and FRoundTargetRoleViewTable ~= {} then
        for k, v in pairs(FRoundTargetRoleViewTable) do
            DeleteRoleStandByOnly(FRoundTargetSlots[k].standPoint, v)
        end
    end
    FRoundTargetRoleViewTable = {}

    if FRoundSelfRoleView ~= nil then
        DeleteRoleStandByOnly(FRoundSelfSlot.standPoint, FRoundSelfRoleView)
    end
    FRoundSelfRoleView = nil
end

function CreateFRoundTargetViews()
    -- ComposeTeamsData
    FRoundTargetDataTable = {}
    DeleteFRoundTargetRoles()
    local targetCount = #fRoundTargets
    for i = 1, targetCount do
        local v = fRoundTargets[i]
        -- v:
        -- {
        --     "currLeader": 6084,
        --     "name": "Testgame102",
        --     "rank": 2,
        --     "rank2": "2",
        --     "uid": 1900000634,
        --     "zone": 1
        -- },
        local aTab = {}
        local str = DataCenterGetUserArchiveObjectString("card_base&&" .. v.currLeader .. "&&resID")
        aTab.name = v.name
        aTab.rank = v.rank
        aTab.resID2 = json4lua_decode(str)
        aTab.zone = v.zone
        table.insert(FRoundTargetDataTable, aTab)
    end
    --XCLOG("WuLinLunJian.CreateFRoundTargetViews FRoundTargetDataTable:[" .. json4lua_encode(FRoundTargetDataTable) .. "]")

    local maxTargetIndex = 5
    if targetCount < 6 then
        maxTargetIndex = targetCount - 1
    end
    printf("WuLinLunJian.CreateFRoundTargetViews targetCount:%d, maxTargetIndex:%d FRoundTargetDataTable.Len:%d", targetCount, maxTargetIndex, #FRoundTargetDataTable)
    for i = 1, maxTargetIndex do
        local v = FRoundTargetDataTable[i]
        FRoundTargetRoleViewTable[i] = CreateFRoundTargetsStandRoleView(v.resID2, 0, 0, i)
        OpenFRoundTargetSlot(i, v.name, v.rank)
    end

    local selfData = FRoundTargetDataTable[maxTargetIndex + 1]
    FRoundSelfRoleView = CreateFRoundTargetsStandRoleView(selfData.resID2, 0, 0, 0)
    OpenFRoundSelfSlot(selfData.name, selfData.rank)
end


function CreateFRoundTargetsStandRoleView(resID, bgW, bgH, i, index)
    IsDeleteRoleView = false
    bgW = ArenaRivalPlatformBgDefaultWidth
    bgH = ArenaRivalPlatformBgDefaultHeight
    local RV
    if i > 0 then
        RV = CreateRoleViewStandByOnly(FRoundTargetSlots[i].standPoint, RoleResIDFilter(resID), "sn" .. tostring(i), false)
        --XCLOG("OK I NEED ID [" .. RoleResIDFilter(resID) .. "] OK ID[" .. resID .. "]")
        RoleStandOnXY(RV, 100, 10)
        ShowRoleAction(RV, kActionIDStandBy)
        PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    else
        RV = CreateRoleViewStandByOnly(FRoundSelfSlot.standPoint, RoleResIDFilter(resID), "sn" .. tostring(i), false)
        --XCLOG("OK I NEED ID [" .. RoleResIDFilter(resID) .. "] OK ID[" .. resID .. "]")
        RoleStandOnXY(RV, 100, 10)
        ShowRoleAction(RV, kActionIDStandBy)
        PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    end

    return RV
end


function CloseFRoundTargetSlot(slotId)
    local slot = FRoundTargetSlots[slotId]
    slot.standPoint:setHide(true)
    slot.nameBg:setHide(true)
    slot.nameInfo:setHide(true)
    slot.button:setHide(true)
end

function OpenFRoundTargetSlot(slotId, name, rank)
    local slot = FRoundTargetSlots[slotId]
    slot.standPoint:setHide(false)
    slot.nameBg:setHide(false)
    slot.nameInfo:setHide(false)
    slot.nameInfo:setText(string.format("%d : %s", tostring(rank), name))
    slot.button:setHide(false)
end

function CloseFRoundSelfSlot()
    local slot = FRoundSelfSlot
    slot.standPoint:setHide(true)
    slot.nameBg:setHide(true)
    slot.nameInfo:setHide(true)
end

function OpenFRoundSelfSlot(name, rank)
    local slot = FRoundSelfSlot
    slot.standPoint:setHide(false)
    slot.nameBg:setHide(false)
    slot.nameInfo:setHide(false)
    slot.nameInfo:setText(string.format("%d : %s", tostring(rank), name))
end

function RefreshBattleInfoAndSideRankPanel()
    UIMainFrameFRound_Main_BattleInfo:setHide(false)
    UIMainFrameFRound_Main_SideRankList:setHide(false)
end

function OnPressFRoundRivalBodyButton(btn)
    local rivalIndex = tonumber(btn:getTag())
    local targetCounts = #fRoundTargets - 1
    if rivalIndex < 1 or rivalIndex > targetCounts then
        return
    end
    local targetData = fRoundTargets[rivalIndex]
    SendGetFRoundTargetDetailRequest(targetData.uid, targetData.rank)
end

function SendGetFRoundTargetDetailRequest(uid, rank)
    printf("WuLinLunJian.SendGetFRoundTargetDetailRequest uid:%d rank:%d", uid, rank)
    local requestData = {}
    requestData[1] = "WuLinLunJian.getFinalBattleRankUserDetail"
    requestData[2] = {}
    requestData[2][1] = uid
    requestData[2][2] = rank
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("SendGetFRoundTargetDetailRequest.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetFRoundTargetDetailCallback", 0)
end

function OnGetFRoundTargetDetailCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetFRoundTargetDetailCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetFRoundTargetDetailCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end

        ArenaRivalInfo          = nil
        ArenaRivalInfo          = json4lua_decode(str)
        ArenaRivalInfo.rank     = ArenaRivalInfo.user.rank
        ArenaRivalInfo.uid      = ArenaRivalInfo.user.uid
        ArenaRivalInfo.IsBot    = false

        -- --新加的帮派名和icon
        -- if ArenaRivalInfo.user.user_alliance.allianceId ~= 0 then
        --     ArenaRivalInfo.allianceName = ArenaRivalInfo.user.alliance_name
        --     ArenaRivalInfo.allianceIcon = "png/ui/alliance/allianceIcon/icon_" .. ArenaRivalInfo.user.alliance_icon..".png"
        -- else
        --     ArenaRivalInfo.allianceName = GetMultiLang("ml_FriendListWindow&&NoneAlliance")
        --     ArenaRivalInfo.allianceIcon = ""
        -- end

        if ArenaRivalInfo.flag ~= 0 then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "当前排名发生变化，需要重新刷新排名。", nil, nil, SendGetArenaInfoRequest, nil, false)
            ShowMessage(UIMainFrame_Challenge, "mb", nil, GetMultiLang("ml_Arena&&RankChangedPrompt"), nil, nil, SendGetArenaInfoRequest, nil, false)
            return
        end
        local t = {[1] = ud, [2] = str}
        ShowWait(DoRealJobShowWulinlunjianConfirmUI, UIMainFrame, t)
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

function DoRealJobShowWulinlunjianConfirmUI(t)
    ShowArenaConfirmUI(t[1], t[2], true)
end


function OnPressFRoundHistoryButton()
    ShowArenaHistoryPanel()
end


function OnPressFRoundRankListButton()
    ShowFRoundRankList()
    SendGetFRoundRankListRequestForDedicatedPanel()
end

function OnPressCloseFRoundRankListButton()
    HideFRoundRankList()
end

function HideFRoundRankList()
    UIMainFrameFRound_RankList:setHide(true)
end

function ShowFRoundRankList()
    UIMainFrameFRound_RankList:setHide(false)
end

function SendGetFRoundRankListRequestForDedicatedPanel()
    printf("WuLinLunJian.SendGetFRoundRankListRequestForDedicatedPanel...")
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getStage2Rank\",[]]", "OnGetFRoundRankListRequestCallback", 0)
end

function OnGetFRoundRankListRequestCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankListRequestCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankListRequestCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        RefreshFRoundRankListUI(tmptable.rank.rank)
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

local fRoundRankListItemInfo = {}
function RefreshFRoundRankListUI(rankList)
    -- "rank":[[1900000633,3050,"BigBro",1],[1900000638,3000,"BBBBB",3]]
    UIMainFrameFRound_RankList_RankList:deleteAllSubView()
    local myTeamRank = 0
    local myTeamScore = 0
    local itemCount = #rankList
    fRoundRankListItemInfo = {}
    for i = 1, itemCount do
        local item = rankList[i]
        local teamId = item[1]
        local teamScore = item[2]
        local teamName = item[3]
        local teamIcon = item[4]
        AddOneFRoundRankListItem(i, teamId, teamName, teamScore, teamIcon)
        if myInfo.teamId == teamId then
            myTeamRank = i
            myTeamScore = teamScore
        end
    end
    UIMainFrameFRound_RankList_RankList:setSize(UIMainFrameFRound_RankList_RankList:getWidth(), UIMainFrameFRound_RankList_RankList:getHeight())

    if myTeamRank > 0 then
        UIMainFrameFRound_RankList_YourRank:setText(tostring(myTeamRank))
        UIMainFrameFRound_RankList_YourScore:setText(tostring(myTeamScore))
    else
        UIMainFrameFRound_RankList_YourRank:setText("-")
        UIMainFrameFRound_RankList_YourScore:setText(tostring(myInfo.score1))
    end
end



function AddOneFRoundRankListItem(i, teamId, teamName, teamScore, icon)
    local fontType = "Default-18"
    local fontSize = 18
    local fontColor = "ffffffff"
    local itemWidth = 510
    local itemHeight = 81
    local gapY = 3

    local itemPosX = 0
    local itemPosY = (i - 1) * (itemHeight + gapY)
    local baseview = AddView(UIMainFrameFRound_RankList_RankList, "itembaseview", itemPosX, itemPosY, itemWidth, itemHeight, false, false)

    local itemBgPic = ""
    if i == 1 then
        itemBgPic = "png/ui/windows/Wulinlunjian/FRound/bxh/tag1.png"
    elseif i == 2 then
        itemBgPic = "png/ui/windows/Wulinlunjian/FRound/bxh/tag2.png"
    elseif i == 3 then
        itemBgPic = "png/ui/windows/Wulinlunjian/FRound/bxh/tag3.png"
    else
        itemBgPic = "png/ui/windows/Wulinlunjian/FRound/bxh/tag4.png"
    end

    AddImageView(baseview, "bg", 0, 0, itemWidth, itemHeight, false, false, false, itemBgPic, false)
    AddLabelView(baseview, "RankLabel", 20, 5, 50, 20, AlignCenter, fontType, fontSize, fontColor, false, "Hạng ")
    AddLabelView(baseview, "RankNumber", 72, 5, 100, 20, AlignLeft, fontType, fontSize, fontColor, false, i)

    local iconIndex = icon
    if iconIndex == nil or iconIndex < 1 or iconIndex > 10 then
        iconIndex = 1
    end
    AddImageView(baseview, "teamIcon", 15, 32, 40, 40, false, false, false, teamIconUrl[iconIndex], false)
    AddLabelView(baseview, "teamName", 80, 39, 100, 25, AlignLeft, fontType, fontSize, fontColor, false, teamName)

    AddLabelView(baseview, "ScoreLabel", 312, 39, 100, 25, AlignLeft, fontType, fontSize, fontColor, false, "Điểm:")
    AddLabelView(baseview, "Score", 362, 39, 60, 25, AlignLeft, fontType, fontSize, fontColor, false, teamScore)

    AddImageView(baseview, "eyeIcon", 427, 37, 45, 25, false, false, false, "png/ui/windows/Wulinlunjian/FRound/bxh/eyes.png", false)
    AddButtonView(baseview, tostring(i), 417, 27, 65, 45, "OnPressFRoundRankListItemDetailInfoButton")

    fRoundRankListItemInfo[i] = {}
    fRoundRankListItemInfo[i].teamId = teamId
    fRoundRankListItemInfo[i].btnPos = {}
    fRoundRankListItemInfo[i].btnPos.x = itemPosX + 417
    fRoundRankListItemInfo[i].btnPos.y = itemPosY + 27 + 22.5
end


function OnPressFRoundRankListItemDetailInfoButton(btn)
    local index = tonumber(btn:getTag())
    local teamId = fRoundRankListItemInfo[index].teamId
    printf("ok in Wulinlunjian.OnPressFRoundRankListItemDetailInfoButton teamId:%s", teamId)

    local requestData = {}
    requestData[1] = "WuLinLunJian.getRankTeamInfo"
    requestData[2] = {}
    requestData[2][1] = teamId
    local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("OnPressFRoundRankListItemDetailInfoButton.."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetFRoundRankTeamInfoCallBack", index)
end

function OnGetFRoundRankTeamInfoCallBack(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankTeamInfoCallBack")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetFRoundRankTeamInfoCallBack ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        printf("OK IN WuLinLunJian.OnGetFRoundRankTeamInfoCallBack ... index:%d btnX:%d btnY:%d", ud, fRoundRankListItemInfo[ud].btnPos.x, fRoundRankListItemInfo[ud].btnPos.y)
        ShowFRoundRankListTeamDetailInfo(fRoundRankListItemInfo[ud].btnPos.x, fRoundRankListItemInfo[ud].btnPos.y, tmptable)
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

function OnPressCloseFRoundRankListTeamDetailInfoButton()
    HideFRoundRankListTeamDetailInfo()
end

function HideFRoundRankListTeamDetailInfo()
    UIMainFrameFRoundRankListTeamDetailInfo:setHide(true)
end

function ShowFRoundRankListTeamDetailInfo(infoX, infoY, teamInfo)
    UIMainFrameFRoundRankListTeamDetailInfo:setHide(false)
    if (infoY + 203) > 676 then
        infoY = 676 - 203
    end
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info:setPosition(infoX - 273 - 5, infoY)

    local memberCount = #teamInfo
    printf("OK IN WuLinLunJian.ShowFRoundRankListTeamDetailInfo ... team memberCount:%d", memberCount)

    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N1:setHide(true)
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S1:setHide(true)

    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N2:setHide(true)
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S2:setHide(true)

    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N3:setHide(true)
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S3:setHide(true)

    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N4:setHide(true)
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S4:setHide(true)

    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N5:setHide(true)
    UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S5:setHide(true)

    if memberCount >= 1 then
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N1:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S1:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N1:setText(teamInfo[1].name)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S1:setText(teamInfo[1].score2[1])
    end
    if memberCount >= 2 then
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N2:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S2:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N2:setText(teamInfo[2].name)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S2:setText(teamInfo[2].score2[1])
    end
    if memberCount >= 3 then
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N3:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S3:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N3:setText(teamInfo[3].name)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S3:setText(teamInfo[3].score2[1])
    end
    if memberCount >= 4 then
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N4:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S4:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N4:setText(teamInfo[4].name)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S4:setText(teamInfo[4].score2[1])
    end
    if memberCount >= 5 then
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N5:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S5:setHide(false)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_N5:setText(teamInfo[5].name)
        UIMainFrameFRoundRankListTeamDetailInfo_Inner_Info_S5:setText(teamInfo[5].score2[1])
    end

end


