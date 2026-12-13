EndSeasonTeamSlots = nil

EndSeasonRankList = {}
ChampionTeam = {}
EndSeasonMyTeamId = 0

function InitEndSeasonUI()
    EndSeasonTeamSlots = {}
    EndSeasonTeamSlots[1] = {}
    EndSeasonTeamSlots[2] = {}
    EndSeasonTeamSlots[3] = {}
    EndSeasonTeamSlots[4] = {}
    EndSeasonTeamSlots[5] = {}

    EndSeasonTeamSlots[1].standPoint    = UIMainFrameEndSeason_Main_Team_m1_StandPoint
    EndSeasonTeamSlots[1].nameBg        = UIMainFrameEndSeason_Main_Team_m1_NameBg
    EndSeasonTeamSlots[1].nameInfo      = UIMainFrameEndSeason_Main_Team_m1_NameInfo
    EndSeasonTeamSlots[1].empty         = UIMainFrameEndSeason_Main_Team_m1_Empty
    EndSeasonTeamSlots[1].lock          = UIMainFrameEndSeason_Main_Team_m1_Lock

    EndSeasonTeamSlots[2].standPoint    = UIMainFrameEndSeason_Main_Team_m2_StandPoint
    EndSeasonTeamSlots[2].nameBg        = UIMainFrameEndSeason_Main_Team_m2_NameBg
    EndSeasonTeamSlots[2].nameInfo      = UIMainFrameEndSeason_Main_Team_m2_NameInfo
    EndSeasonTeamSlots[2].empty         = UIMainFrameEndSeason_Main_Team_m2_Empty
    EndSeasonTeamSlots[2].lock          = UIMainFrameEndSeason_Main_Team_m2_Lock

    EndSeasonTeamSlots[3].standPoint    = UIMainFrameEndSeason_Main_Team_m3_StandPoint
    EndSeasonTeamSlots[3].nameBg        = UIMainFrameEndSeason_Main_Team_m3_NameBg
    EndSeasonTeamSlots[3].nameInfo      = UIMainFrameEndSeason_Main_Team_m3_NameInfo
    EndSeasonTeamSlots[3].empty         = UIMainFrameEndSeason_Main_Team_m3_Empty
    EndSeasonTeamSlots[3].lock          = UIMainFrameEndSeason_Main_Team_m3_Lock

    EndSeasonTeamSlots[4].standPoint    = UIMainFrameEndSeason_Main_Team_m4_StandPoint
    EndSeasonTeamSlots[4].nameBg        = UIMainFrameEndSeason_Main_Team_m4_NameBg
    EndSeasonTeamSlots[4].nameInfo      = UIMainFrameEndSeason_Main_Team_m4_NameInfo
    EndSeasonTeamSlots[4].empty         = UIMainFrameEndSeason_Main_Team_m4_Empty
    EndSeasonTeamSlots[4].lock          = UIMainFrameEndSeason_Main_Team_m4_Lock

    EndSeasonTeamSlots[5].standPoint    = UIMainFrameEndSeason_Main_Team_m5_StandPoint
    EndSeasonTeamSlots[5].nameBg        = UIMainFrameEndSeason_Main_Team_m5_NameBg
    EndSeasonTeamSlots[5].nameInfo      = UIMainFrameEndSeason_Main_Team_m5_NameInfo
    EndSeasonTeamSlots[5].empty         = UIMainFrameEndSeason_Main_Team_m5_Empty
    EndSeasonTeamSlots[5].lock          = UIMainFrameEndSeason_Main_Team_m5_Lock
end

function ShowEndSeasonUI(NeedRefresh)
    --XCLOG("Wulinlunjian.ShowEndSeasonUI...........")
    UIMainFrameEndSeason:setHide(false)

    ShowDefaultEndSeasonUI()
    SendGetEndSeasonRankListRequest()
end

function HideEndSeasonUI()
    UIMainFrameEndSeason:setHide(true)
end

function ShowDefaultEndSeasonUI()
    for i = 1, 5 do
        CloseTeamSlot(i)
    end
end


function SendGetEndSeasonRankListRequest()
    printf("WuLinLunJian.SendGetEndSeasonRankListRequest...")
    sendBackEndRequest(thisGroup, "[\"WuLinLunJian.getStage2Rank\",[]]", "OnGetEndSeasonRankListCallback", 0)
end

function OnGetEndSeasonRankListCallback(event, is)
    --XCLOG("OK IN WuLinLunJian.OnGetEndSeasonRankListCallback")
    local ec, ud
    local str = "null"
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN WuLinLunJian.OnGetEndSeasonRankListCallback ... UD:" .. ud .. " STR:" .. str)
    end
    if (ec == 0) then
        local tmptable = json4lua_decode(str)
        if tmptable == nil then
            -- ShowMessage(UIMainFrame_Challenge, "mb", nil, "接受数据错误，请检查网络连接后重试。", nil, nil, nil, nil, false)
            ShowMessage(UIMainFrameBeginSeason_Main, "mb", nil, GetMultiLang("ml_Arena&&ServerDataErrorPrompt"), nil, nil, nil, nil, false)
            return
        end
        -- [{"rank":[["1900000633",727961,"BigBro",1, 6080],["1900000638",571824,"BBBBB",3, 3480]]
        EndSeasonRankList = tmptable.rank.rank
        ChampionTeam = tmptable.rank.winTeam
        EndSeasonMyTeamId = tmptable.myTeamId
        RefreshEndSeasonUI()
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

function CloseTeamSlot(slotId)
    EndSeasonTeamSlots[slotId].standPoint:setHide(true)
    EndSeasonTeamSlots[slotId].nameBg:setHide(true)
    EndSeasonTeamSlots[slotId].nameInfo:setHide(true)
    EndSeasonTeamSlots[slotId].empty:setHide(false)
    EndSeasonTeamSlots[slotId].lock:setHide(false)
end

function OpenTeamSlot(slotId, teamName)
    EndSeasonTeamSlots[slotId].standPoint:setHide(false)
    EndSeasonTeamSlots[slotId].nameBg:setHide(false)
    EndSeasonTeamSlots[slotId].nameInfo:setHide(false)
    EndSeasonTeamSlots[slotId].nameInfo:setText(teamName)
    EndSeasonTeamSlots[slotId].empty:setHide(true)
    EndSeasonTeamSlots[slotId].lock:setHide(true)
end

function RefreshEndSeasonUI()
    ShowWait(DoRealJobSetupEndSeasonRankList, UIMainFrameEndSeason_Main)
end

EndSeasonRoleStageCount = 5
EndSeasonRoleViewTable = {}
EndSeasonTeamsDataTable = {}

function DoRealJobSetupEndSeasonRankList()
    CreateEndSeasonTeamRankView()

    local myTeamRank = 0
    local rankListLength = #EndSeasonRankList
    for i = 1, rankListLength do
        local teamId = EndSeasonRankList[i][1]
        if EndSeasonMyTeamId == teamId then
            myTeamRank = i
        end
    end
    if myTeamRank > 0 then
        UIMainFrameEndSeason_Main_FinalInfo_Text:setText(string.format("%s%d", MultiLangTable.finalRankInfo, myTeamRank))
    else
        UIMainFrameEndSeason_Main_FinalInfo_Text:setText(MultiLangTable.finalRankInfoNoRank)
    end
end

function CreateEndSeasonTeamRankView()
    -- ComposeTeamsData
    EndSeasonTeamsDataTable = {}
    DeleteEndSeasonTeamMemberRoles()

    local teamMemberCount = #ChampionTeam
    local maxI = math.min(teamMemberCount, 5)
    for i = 1, maxI do
        local v = ChampionTeam[i]
        local aTab = {}
        local str = DataCenterGetUserArchiveObjectString("card_base&&" .. v.currLeader .. "&&resID")
        aTab.resID2 = json4lua_decode(str)
        aTab.name = string.format("%s", tostring(v.name))
        table.insert(EndSeasonTeamsDataTable, aTab)
    end
    --XCLOG("WuLinLunJian.CreateEndSeasonTeamRankView EndSeasonTeamsDataTable:[" .. json4lua_encode(EndSeasonTeamsDataTable) .. "]")

    for k, v in pairs(EndSeasonTeamsDataTable) do
        --XCLOG(k)
        --XCLOG("V:" .. json4lua_encode(v))
        bgW = 0
        bgH = 0

        EndSeasonRoleViewTable[k] = CreateEndSeasonStandRoleView(v.resID2, bgW, bgH, k)
        OpenTeamSlot(k, v.name)
    end
end

function CreateEndSeasonStandRoleView(resID, bgW, bgH, i, index)
    IsDeleteRoleView = false
    bgW = ArenaRivalPlatformBgDefaultWidth
    bgH = ArenaRivalPlatformBgDefaultHeight

    local RV = CreateRoleViewStandByOnly(EndSeasonTeamSlots[i].standPoint, RoleResIDFilter(resID), "sn" .. tostring(i), false)
    --XCLOG("OK I NEED ID [" .. RoleResIDFilter(resID) .. "] OK ID[" .. resID .. "]")
    -- RoleStandOnXY(RV, ArenaChallengerPosition[i].x, ArenaChallengerPosition[i].y - bgH + ArenaRoleExcuePositionDefaultY - 7)
    RoleStandOnXY(RV, 100, 10)
    ShowRoleAction(RV, kActionIDStandBy)
    PlayRoleAction(RV, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)

    return RV
end

function DeleteEndSeasonTeamMemberRoles()
    if EndSeasonRoleViewTable ~= nil and EndSeasonRoleViewTable ~= {} then
        for k, v in pairs(EndSeasonRoleViewTable) do
            DeleteRoleStandByOnly(EndSeasonTeamSlots[k].standPoint, v)
        end
    end
    EndSeasonRoleViewTable = {}
end
