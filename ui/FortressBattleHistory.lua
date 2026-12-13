-- ************************************************************************************************************************************
-- Battle History
-- ************************************************************************************************************************************







-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local oldBattleHistoryTable = nil

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- MainWindow_RightPart_

local VBattleHistory = nil
local SBattleHistoryList = nil

local battleHistoryItems = {}


function InitBattleHistoryView()
    VBattleHistory = MainWindow_RightPart_BattleHistory
    SBattleHistoryList = MainWindow_RightPart_BattleHistory_List
end

function InitBattleHistoryImgResource()
    thisGroup:RetainImage(mainStaticImages.history.replay)
    thisGroup:RetainImage(mainStaticImages.history.bg[0])
    thisGroup:RetainImage(mainStaticImages.history.bg[1])
    thisGroup:RetainImage(mainStaticImages.history.challenge[0])
    thisGroup:RetainImage(mainStaticImages.history.challenge[1])
    thisGroup:RetainImage(mainStaticImages.history.defense[0])
    thisGroup:RetainImage(mainStaticImages.history.defense[1])
    thisGroup:RetainImage(mainStaticImages.history.lvBg)    
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function OnClickBattleHistory()
    ShowBattleHistory()
end

function OnClickCloseBattleHistory()
    HideBattleHistory()
end

function ShowBattleHistory()
    PrepareBattleHistoryPanel()
    VBattleHistory:setHide(false)
    ShowMask()
end

function HideBattleHistory()
    VBattleHistory:setHide(true)
    HideMask()
end

function PrepareBattleHistoryPanel()
    --XCLOG("OK IN PrepareFortressBattleHistoryPanel ...")
	local rawTable = GetDataFromDataCenterByKey("UserArchive&&user_msg")
	if rawTable == nil then
		--XCLOG("OK IN PrepareFortressBattleHistoryPanel ... RETURN 1")
		-- ArenaHistoryBlank:setHide(false)
		-- ArenaHistoryList:setHide(true)
		return
    end
	--XCLOG("OK IN PrepareFortressBattleHistoryPanel MSG:" .. json4lua_encode(rawTable))
    
    local dataTable = {}
	local dataTableCount = 0
	local count = 1
	local MaxMsgID = 0
	local CurMsgID = 0
	for k, v in pairs(rawTable) do
		if (v.type == 11 or v.type == 12) and (serverTime - v.createTime) < 86400 and (count <= 20) then
			CurMsgID = tonumber(k)
			if CurMsgID > MaxMsgID then
				MaxMsgID = CurMsgID
			end
			dataTableCount = dataTableCount + 1
			dataTable[dataTableCount] = v
			count = count + 1
		end
	end
	table.sort(dataTable, FortressBattleHistoryCompareGreaterThan)
	
	-- if ArenaHistoryUnreadFlag == false and oldBattleHistoryTable ~= nil then
	-- 	local oldLen = #(oldBattleHistoryTable)
	-- 	if oldLen ~= tc then
	-- 		ArenaHistoryUnreadFlag = true
	-- 	else
	-- 		local newTableStr = SerializeSortedHistoryMsgTable(dataTable)
	-- 		local oldTableStr = SerializeSortedHistoryMsgTable(oldBattleHistoryTable)
	-- 		if newTableStr ~= oldTableStr then
	-- 			ArenaHistoryUnreadFlag = true
	-- 		end
	-- 	end
	-- 	if ArenaHistoryUnreadFlag == true then
	-- 		UIMainFrame_Challenge_ArenaHistoryEntry_ArenaHistoryUnread:setHide(false)
	-- 	end
    -- end

    oldBattleHistoryTable = dataTable

    if dataTableCount <= 0 then
		--XCLOG("OK IN PrepareFortressBattleHistoryPanel ... RETURN 2 dataTableCount:" .. tostring(dataTableCount))
		-- ArenaHistoryBlank:setHide(false)
		-- ArenaHistoryList:setHide(true)
		return
    end

    -- 546 x 70
    local itemGapY = 5

    local battleHistoryItemsNum = #(battleHistoryItems)
    for i = 1, battleHistoryItemsNum do
        battleHistoryItems[i].bv:setHide(true)
    end
    
    local num = #(dataTable)
    local itemIndex = 1
    for i = 1, num do
        if battleHistoryItems[itemIndex] == nil then
            local y = (itemIndex - 1) * (70 + itemGapY)
            battleHistoryItems[itemIndex] = CreateOneBattleHistoryItem(SBattleHistoryList, "0", y)
        end

        local win = dataTable[i].params.isWin
        battleHistoryItems[itemIndex].bv:setHide(false)
        battleHistoryItems[itemIndex].btn:setTag(dataTable[i].params.reportKey)
        battleHistoryItems[itemIndex].bg:setImage(mainStaticImages.history.bg[win])
        if dataTable[i].type == 11 then 
            -- challenger
            battleHistoryItems[itemIndex].icon:setImage(mainStaticImages.history.challenge[win])
        else
            -- defender
            battleHistoryItems[itemIndex].icon:setImage(mainStaticImages.history.defense[win])
        end
        local rivalLevel = dataTable[i].targetUser.player_info.level
        battleHistoryItems[itemIndex].lv:setText(tostring(rivalLevel))    
        battleHistoryItems[itemIndex].name:setText(dataTable[i].targetUser.player_info.customName)

        local deltaTime = serverTime - dataTable[i].createTime
        local tt = ""
        if deltaTime < 3600 then
            -- tt = tostring(int(deltaTime / 60)) .. "分钟前"
            tt = GetMultiLang2("ml_Arena&&MinutesBefore", 1, tostring(int(deltaTime / 60)))
        elseif deltaTime < 86400 then
            -- tt = tostring(int(deltaTime / 3600)) .. "小时前"
            tt = GetMultiLang2("ml_Arena&&HoursBefore", 1, tostring(int(deltaTime / 3600)))
        else
            -- tt = tostring(int(deltaTime / 86400)) .. "天前"
            tt = GetMultiLang2("ml_Arena&&DaysBefore", 1, tostring(int(deltaTime / 86400)))
        end
        battleHistoryItems[itemIndex].time:setText(tt)

        itemIndex = itemIndex + 1
    end
    SBattleHistoryList:setSize(SBattleHistoryList:getWidth(), SBattleHistoryList:getHeight())
    SBattleHistoryList:scrollToTop()      
end

function CreateOneBattleHistoryItem(parentView, tag, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 546, 70, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 546, 70, false, false, false, mainStaticImages.history.bg[1], false)   
    obj.icon = AddImageView(obj.bv, tag, 15, 0, 70, 70, false, false, false, mainStaticImages.history.challenge[1], false)

    obj.lvBg = AddImageView(obj.bv, tag, 105, 9, 51, 51, false, false, false, mainStaticImages.history.lvBg, false)
    obj.lv = AddLabelView(obj.bv, tag, 106, 9, 51, 51, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, "1")

    obj.name = AddLabelView(obj.bv, tag, 160, 0, 200, 70, AlignLeft, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, "Name Here")

    obj.btn = AddButtonView(obj.bv, tag, 320, 5, 57, 61, "OnClickReplayButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", mainStaticImages.history.replay, mainStaticImages.history.replay, 1)
    obj.time = AddLabelView(obj.bv, tag, 380, 0, 200, 70, AlignLeft, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, "1 Hour ago")
    return obj
end

function FortressBattleHistoryCompareGreaterThan(a, b)
	if a.createTime > b.createTime then
		return true
	else
		return false
	end
end

function OnClickReplayButton(btn)
    local reportKey = btn:getTag()    
    --XCLOG("ok in OnClickReplayButton ..reportKey:" .. tostring(reportKey))        
    ShowMessage(MainWindow, "", reportKey, langText.history.areYouSureToReplay, nil, nil, OnReplayOkClicked, OnReplayCancelClicked, true)
end

function OnReplayOkClicked(reportKey)	
	--XCLOG("ok in OnReplayOkClicked...reportKey:" .. tostring(reportKey))
	-- local requestJsonStr = "[\"Battle.getArenaBattleReport\",[" .. "0" .. "," .. "0" .. "," .. "0" .. "," .. "\"".. reportKey .. "\"" .. "]]"
    -- sendBackEndRequest(thisGroup, requestJsonStr, "OnGetArenaBattleReportCallBack", 0)
    local bos = ByteArrayOutputStream()
	bos:writeUTF8(reportKey)
	local bis = OutputStreamToInputStream( bos )
	sendEvent(EVENT_SHOW_FORTRESS_PVP_HISTORY_WINDOW, bis, "MessageLayer")
end

function OnReplayCancelClicked()
end



    -- "2081":
    -- {
    --     "targetUser":
    --     {
    --         "player_info":{"heroSoul":0,"lastLogin":1606286499,"energy":1613,"arenaCount":0,"currLeader":111,"heroPoints":[0,11992,0,0,0,36213],"customName":"Test1001","equip2Point":0,"level":70,"xp":1088338,"energyCheckTime":1606411121,"battlePoint":48205,"lingshouPoint":0,"vipPoint":170205000,"hashKey":"dxgl7fv","monthCardTime":0,"title":1,"maxBattlePoint":956533},
    --         "uid":1900000113,
    --         "alliance_info":
    --         {
    --             "alliance_name":"test01","alliance_icon":"3","alliance_id":4
    --         }
    --     },
    --     "createTime":1606276938,"id":2081,"type":12, 被别人打
    --     "params":
    --     {
    --         "reportKey":"brave_mkh3test2battle_report_mkh3test2_1900000113_9","isWin":0,"level":70,"zone":"1","customName":"Test1001"
    --     }
    -- },
    -- "2094":
    -- {
    --     "targetUser":
    --     {
    --         "player_info":{"heroSoul":0,"lastLogin":1606286499,"energy":1613,"arenaCount":0,"currLeader":111,"heroPoints":[0,11992,0,0,0,36213],"customName":"Test1001","equip2Point":0,"level":70,"xp":1088338,"energyCheckTime":1606411121,"battlePoint":48205,"lingshouPoint":0,"vipPoint":170205000,"hashKey":"dxgl7fv","monthCardTime":0,"title":1,"maxBattlePoint":956533},
    --         "uid":1900000113,
    --         "alliance_info":{"alliance_name":"test01","alliance_icon":"3","alliance_id":4}
    --     },
    --     "createTime":1606287049,"id":2094,"type":11, 打别人
    --     "params":
    --     {
    --         "reportKey":"brave_mkh3test2battle_report_mkh3test2_1900000114_44","isWin":0,"level":70,"zone":"1","customName":"Test1001"
    --     }
    -- },

    -- arena
    -- {
    --     "errorCode":0,
    --     "data":
    --     {
    --         "flag":0,
    --         "challenger":{"uid":1900000114,"name":"Test1002","vipPoint":170205000,"battlePoint":599464},
    --         "challenged":{"uid":1900000122,"name":"Test1010","vipPoint":170205000,"battlePoint":297775},
    --         "actors":
    --         {
    --             "0":{"ID":6032,"dbID":35093,"HP":108477,"MP":10,"S":431.4,"HATRED":100,"MAGIC":7012,"team":1,"aura":{},"damage":83803},
    --             "1":{"ID":6037,"dbID":35094,"HP":99804,"MP":10,"S":683.4,"HATRED":200,"MAGIC":7012,"team":1,"aura":{},"damage":91601},
    --             "2":{"ID":1161,"dbID":35272,"HP":70686,"MP":10,"S":690,"HATRED":200,"MAGIC":7016,"team":1,"aura":{},"damage":0},
    --             "3":{"ID":1882,"dbID":35102,"HP":59536,"MP":10,"S":581,"HATRED":100,"MAGIC":7012,"team":1,"aura":{},"damage":4187},
    --             "4":{"ID":1917,"dbID":35097,"HP":91501,"MP":10,"S":435,"HATRED":100,"MAGIC":7012,"team":1,"aura":{},"damage":0},
    --             "10":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":1,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1014,"skill2":1111,"skill3":1087,"skill4":1112,"skill5":1081}},
    --             "5":{"ID":1891,"dbID":35198,"HP":11263,"MP":5,"S":88.55,"HATRED":100,"MAGIC":"","team":2,"aura":{},"damage":0},
    --             "6":{"ID":6036,"dbID":35092,"HP":61468,"MP":10,"S":611.265,"HATRED":200,"MAGIC":7015,"team":2,"aura":{},"damage":0},
    --             "7":{"ID":1756,"dbID":35409,"HP":11794,"MP":10,"S":72,"HATRED":100,"MAGIC":"","team":2,"aura":{},"damage":0},
    --             "8":{"ID":1916,"dbID":35196,"HP":83803,"MP":10,"S":608.95,"HATRED":100,"MAGIC":7016,"team":2,"aura":{},"damage":0},
    --             "9":{"ID":1921,"dbID":35193,"HP":11263,"MP":10,"S":72,"HATRED":100,"MAGIC":"","team":2,"aura":{},"damage":0},
    --             "11":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":2,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1112,"skill2":1015,"skill3":1033,"skill4":1098,"skill5":1111}}
    --         },
    --         "actions":
    --         {
    --             "-2":
    --             [
    --                 {"A":"6","atr":10,"am":0,"val":{"id":50014,"MHP":108477,"HP":108477.4,"S":500.424,"hatred":100}},
    --                 {"A":"6","atr":10,"am":3,"val":{"id":50014,"MHP":59536,"HP":59536.3,"S":673.96,"hatred":100}},
    --                 {"A":"6","atr":10,"am":1,"val":{"id":50111,"MHP":99804,"HP":99804.4,"S":854.25,"hatred":200}},
    --                 {"A":"6","atr":10,"am":2,"val":{"id":50111,"MHP":70686,"HP":70686.5,"S":862.5,"hatred":200}},
    --                 {"A":"6","atr":10,"am":0,"val":{"id":50087,"MHP":108477,"HP":108477.4,"S":500.424,"hatred":100}},
    --                 {"A":"6","atr":10,"am":1,"val":{"id":50087,"MHP":99804,"HP":99804.4,"S":854.25,"hatred":200}},
    --                 {"A":"6","atr":10,"am":2,"val":{"id":50087,"MHP":70686,"HP":70686.5,"S":862.5,"hatred":200}},
    --                 {"A":"6","atr":10,"am":3,"val":{"id":50087,"MHP":59536,"HP":59536.3,"S":673.96,"hatred":100}},
    --                 {"A":"6","atr":10,"am":4,"val":{"id":50087,"MHP":91501,"HP":91501.9,"S":435,"hatred":100}},
    --                 {"A":"6","atr":10,"am":1,"val":{"id":50112,"MHP":99804,"HP":99804.4,"S":984.096,"hatred":200}},
    --                 {"A":"6","atr":10,"am":2,"val":{"id":50112,"MHP":70686,"HP":70686.5,"S":993.6,"hatred":200}},
    --                 {"A":"6","atr":10,"am":0,"val":{"id":50081,"MHP":108477,"HP":108477.4,"S":586.704,"hatred":100}},
    --                 {"A":"6","atr":10,"am":3,"val":{"id":50081,"MHP":59536,"HP":59536.3,"S":790.16,"hatred":100}}
    --             ],
    --         },
    --         "win":1,"arenaPoint":null,"rank":8,"arenaCount":1,"extra_point":0,"highestArenaRank":null,"isbot":null,
    --         "k/ey":"brave_mkh3test2battle_report_mkh3test2_1900000114_45"
    --     }
    --     "playerinfo":{"level":70,"xp":

-- {
--     "errorCode":0,
--     "data":
--     {
--         "challenger":{"uid":1900000114,"name":"Test1002","battlePoint":null},
--         "challenged":{"uid":"1900000113","name":"Test1001","battlePoint":null},
--         "actors":
--         {
--             "0":{"ID":751,"dbID":35106,"HP":1235,"MP":5,"S":77.05,"HATRED":100,"MAGIC":"","team":1,"aura":{},"damage":0},
--             "1":{"ID":866,"dbID":35110,"HP":1131,"MP":10,"S":69.3,"HATRED":100,"MAGIC":"","team":1,"aura":{},"damage":0},
--             "2":{"ID":131,"dbID":35274,"HP":4622,"MP":10,"S":65,"HATRED":100,"MAGIC":"","team":1,"aura":{},"damage":0},
--             "10":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":1,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1014,"skill2":1111,"skill3":1087,"skill4":1112,"skill5":1081}},
--             "11":{"ID":4007,"dbID":111,"HP":96570,"MP":0,"S":1,"HATRED":50,"MAGIC":null,"team":2,"aura":null,"damage":0,"skinId":1,"passiveSkill":{"skill1":1070,"skill2":1032,"skill3":1008,"skill4":1118}}
--         },
--         "actions":
--         {
--             "-2":[{"A":"6","atr":10,"am":0,"val":{"id":50014,"MHP":1235,"HP":1235,"S":89.378,"hatred":100}},{"A":"6","atr":10,"am":0,"val":{"id":50087,"MHP":1235,"HP":1235,"S":89.378,"hatred":100}},{"A":"6","atr":10,"am":1,"val":{"id":50087,"MHP":1131,"HP":1131,"S":69.3,"hatred":100}},{"A":"6","atr":10,"am":2,"val":{"id":50087,"MHP":4622,"HP":4622,"S":65,"hatred":100}},{"A":"6","atr":10,"am":0,"val":{"id":50081,"MHP":1235,"HP":1235,"S":104.788,"hatred":100}}],"0":[{"A":"100","atr":""}]
--         },
--         "win":1,
--         "key":"brave_mkh3test2battle_report_mkh3test2_1900000114_46"
--     },"playerinfo":{"level":70,"xp":1118338,"energy":619,"energyCheckTime":1606485666,"silver":941724375,"coin":3484759,"soul":782265911,"heroSoul":3000,"equip2Point":0,"lingshouPoint":425000,"title":1,"arenaCount":0,"vipPoint":170205000,"battlePoint":599464,"maxBattlePoint":956533,"bagLevel":16,"cardBoxLevel":15,"currLeader":1161,"monthCardTime":0,"customName":"Test1002","createTime":1586660671,"lastLogin":1606485600,"hashKey":"eygl7fv","heroPoints":[135528,131410,85253,89366,115694,42213]},"items":[],"equipments":[],"equipments2":[],"gems":[],"cardlist":{"card":[],"item":[]},"achievement_task":[],"daily_task":[],"active_point":0,"msgs":[],"mails":[],"lingshous":[],"notices":[],"ts":1606485666,"transId":8,"gameVersion":1}