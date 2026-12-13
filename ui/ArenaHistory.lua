-- *************************************************
-- Arena Record Functions
-- *************************************************


ArenaHistoryMainView = nil
ArenaHistoryList = nil
ArenaHistoryMask = nil
ArenaHistoryBlank = nil

ArenaHistoryViewList = nil
ArenaHistoryViewListLen = 0

ArenaHistoryLastHistoryTable = nil

ArenaHistoryUnreadFlag = false

function ArenaHistoryInit()
	ArenaHistoryMainView 	= ArenaHistory
	ArenaHistoryList 		= ArenaHistory_List
	ArenaHistoryMask		= ArenaHistoryMask
	ArenaHistoryBlank 		= ArenaHistory_Nothing
	ArenaHistoryViewList 	= {}
	ArenaHistoryViewListLen = 0
	RetainArenaHistoryStaticResource()
end

function SetupInitHistoryUnreadState()
	--XCLOG("OK IN SetupInitHistoryUnreadState ...")
	local rt = GetDataFromDataCenterByKey("UserArchive&&user_msg")
	ArenaHistoryUnreadFlag = false
	if rt == nil then
		ArenaHistoryUnreadFlag = false
	else	
		local lastMsgIndex = GetDataFromDataCenterByKey("UserArchive&&viewArenaMsgIndex")
		--XCLOG("OK IN SetupInitHistoryUnreadState ..lastMsgIndex :" .. tostring(lastMsgIndex))
		if lastMsgIndex == nil then
			lastMsgIndex = 0
		end
		lastMsgIndex = tonumber(lastMsgIndex)
		--XCLOG("OK IN SetupInitHistoryUnreadState ..lastMsgIndex:" .. lastMsgIndex)
		local cts = DataCenterGetServerTime()
		for k, v in pairs(rt) do
			if (v.type == 2 or v.type == 3) and (cts - v.createTime) < 86400 then
				--XCLOG("OK IN SetupInitHistoryUnreadState ..in loop k:" .. tostring(k))
				if tonumber(k) > lastMsgIndex then
					ArenaHistoryUnreadFlag = true
					break
				end
			end
		end
	end
	if ArenaHistoryUnreadFlag == true then
		--XCLOG("OK IN SetupInitHistoryUnreadState ...a")
		UIMainFrame_Challenge_ArenaHistoryEntry_ArenaHistoryUnread:setHide(false)
	else
		--XCLOG("OK IN SetupInitHistoryUnreadState ...b")
		UIMainFrame_Challenge_ArenaHistoryEntry_ArenaHistoryUnread:setHide(true)
	end
end

function RetainArenaHistoryStaticResource()
	thisGroup:RetainImage("png/arena/history/bg_lose.png")
	thisGroup:RetainImage("png/arena/history/bg_win.png")
	thisGroup:RetainImage("png/arena/history/btn.png")
	thisGroup:RetainImage("png/arena/history/challenge_lose.png")
	thisGroup:RetainImage("png/arena/history/challenge_win.png")
	thisGroup:RetainImage("png/arena/history/defense_lose.png")
	thisGroup:RetainImage("png/arena/history/defense_win.png")
	thisGroup:RetainImage("png/arena/history/up.png")
	thisGroup:RetainImage("png/arena/history/down.png")
	thisGroup:RetainImage("png/arena/history/lv.png")
	thisGroup:RetainImage("png/ui/generalButtons/close_btn.png")
end

function ShowArenaHistoryPanel()
	PrepareArenaHistoryPanel(true)
	ArenaHistoryMask:setHide(false)
	ArenaHistoryMainView:setHide(false)
	ArenaHistoryUnreadFlag = false
	UIMainFrame_Challenge_ArenaHistoryEntry_ArenaHistoryUnread:setHide(true)
end

function HideArenaHistoryPanel()
	ArenaHistoryMask:setHide(true)
	ArenaHistoryMainView:setHide(true)
end

function ShowArenaHistoryEntry()
	UIMainFrame_Challenge_ArenaHistoryEntry:setHide(false)
end

function HideArenaHistoryEntry()
	UIMainFrame_Challenge_ArenaHistoryEntry:setHide(true)
end

function OnPressCloseArenaHistoryPanelBtn(self)
	HideArenaHistoryPanel()
end

function ArenaHistoryCompareGreaterThan(a, b)
	if a.createTime > b.createTime then
		return true
	else
		return false
	end
end

function SerializeSortedHistoryMsgTable(t)
	local s = ""
	if t == nil then
		--XCLOG("OK IN SerializeSortedHistoryMsgTable t == nil ")
		return ""
	end
	for k, v in ipairs(t) do
		--XCLOG("OK IN SerializeSortedHistoryMsgTable ... s:[" .. s .. "]")
		s = s .. "[" .. tostring(v.id) .. tostring(v.type) .. tostring(v.targetUser.uid) .. tostring(v.createTime) .. "]"
	end
	return s
end

function PrepareArenaHistoryPanel(NeedSetupView)
	--XCLOG("OK IN PrepareArenaHistoryPanel ...")

	local t = {}
	local tc = 0
	local rt = GetDataFromDataCenterByKey("UserArchive&&user_msg")
	if rt == nil then
		--XCLOG("OK IN PrepareArenaHistoryPanel ... RETURN 1")
		ArenaHistoryBlank:setHide(false)
		ArenaHistoryList:setHide(true)
		return
	end
	local index = 1
	--XCLOG("OK IN PrepareArenaHistoryPanel MSG:" .. json4lua_encode(rt))
	local MaxMsgID = 0
	local cts = DataCenterGetServerTime()
	local CurMsgID = 0
	for k, v in pairs(rt) do
		if (v.type == 2 or v.type == 3) and (cts - v.createTime) < 86400 and (index <= 20) then
			CurMsgID = tonumber(k)
			if CurMsgID > MaxMsgID then
				MaxMsgID = CurMsgID
			end
			tc = tc + 1
			t[tc] = v
			index = index + 1
		end
	end
	table.sort(t, ArenaHistoryCompareGreaterThan)
	
	if ArenaHistoryUnreadFlag == false and ArenaHistoryLastHistoryTable ~= nil then
		local oldLen = #(ArenaHistoryLastHistoryTable)
		if oldLen ~= tc then
			ArenaHistoryUnreadFlag = true
		else
			local newTableStr = SerializeSortedHistoryMsgTable(t)
			local oldTableStr = SerializeSortedHistoryMsgTable(ArenaHistoryLastHistoryTable)
			if newTableStr ~= oldTableStr then
				ArenaHistoryUnreadFlag = true
			end
		end
		if ArenaHistoryUnreadFlag == true then
			UIMainFrame_Challenge_ArenaHistoryEntry_ArenaHistoryUnread:setHide(false)
		end
	end
	
	if NeedSetupView == false then
		return
	end
	
	ArenaHistoryLastHistoryTable = nil
	ArenaHistoryLastHistoryTable = t
	
	if tc <= 0 then
		--XCLOG("OK IN PrepareArenaHistoryPanel ... RETURN 2 tc:" .. tostring(tc))
		ArenaHistoryBlank:setHide(false)
		ArenaHistoryList:setHide(true)
		return
	end
	ArenaHistoryBlank:setHide(true)
	ArenaHistoryList:setHide(false)


	local lastMsgIndex = GetDataFromDataCenterByKey("UserArchive&&viewArenaMsgIndex")
	--XCLOG("OK IN PrepareArenaHistoryPanel ..lastMsgIndex :" .. tostring(lastMsgIndex))
	if lastMsgIndex == nil then
		lastMsgIndex = 0
	end
	if MaxMsgID ~= lastMsgIndex then
		local requestJsonStr = "[\"Msg.viewArenaMsgs\",[" .. MaxMsgID .. "]]"
		sendBackEndRequest(thisGroup, requestJsonStr, "", 0)
		local writeJson = json4lua_encode(MaxMsgID)
		DataCenterUpdateUserArchiveObject("UserArchive&&viewArenaMsgIndex", writeJson)
	end
	
	--XCLOG("OK IN PrepareArenaHistoryPanel ... TC:" .. tostring(tc) .. " ArenaHistoryViewListLen:" .. tostring(ArenaHistoryViewListLen))
	while (tc - ArenaHistoryViewListLen	> 0) do
		ArenaHistoryAddNewViewListItem()
	end
	
	local vi , ti
	local rivalLevel = "--"
	local rivalName = "--"
	for i = 1, ArenaHistoryViewListLen do
		vi = ArenaHistoryViewList[i]
		if i > tc then
			--XCLOG("OK IN PrepareArenaHistoryPanel ... LOOP A I:" .. i)
			vi.bv:setHide(true)
			vi.bv:setPosition(5000, 0)
		else
			--XCLOG("OK IN PrepareArenaHistoryPanel ... LOOP B I:" .. i)
			ti = t[i]
			vi.bv:setPosition(0, 5 + (85 * (i - 1)))
			if ti.params.isBot == 1 then -- 是机器人
				local botInfo = GetDataFromDataCenterByKey("arena_bot&&" .. tostring(ti.targetUser.uid))
				if botInfo ~= nil then
					rivalLevel 	= botInfo.userLevel

					local channelId = getChannel()
					if IsYNPlatformChannel() then
						rivalName 	= botInfo.name_vn
					elseif channelId == CHANNEL_ANDROID_THAI or channelId == CHANNEL_APP_THAI then
						rivalName 	= botInfo.name_thai
					elseif channelId == CHANNEL_ANDROID_KOREA or channelId == CHANNEL_ANDROID_NSTORE_KOREA or channelId == CHANNEL_ANDROID_GOOGLE_KOREA or channelId == CHANNEL_IOS_KOREA then
  						rivalName 	= botInfo.name_korea
  					elseif channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_WIN_PHONE_8_BRAZIL or channelId == CHANNEL_WIN_PHONE_8_US or channelId == CHANNEL_WIN_PHONE_8_EU or channelId == CHANNEL_WIN_PHONE_8_AU or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_EN_M50  or channelId == CHANNEL_ANDROID_EN_KH   or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS then
  						rivalName 	= botInfo.name_en
					else
						rivalName 	= botInfo.name
					end
					
				end
			elseif ti.targetUser.player_info ~= nil and ti.targetUser.player_info.level ~= nil and ti.targetUser.player_info.customName ~= nil then
				rivalLevel 	= ti.targetUser.player_info.level
				rivalName 	= ti.targetUser.player_info.customName
			end
			SetupViewListItem(i, ti.type, ti.params.isWin, ti.params.oldRank, ti.params.newRank, rivalLevel, rivalName, ti.createTime, ti.params.reportKey)
		end
	end
	ArenaHistoryList:setSize(ArenaHistoryList:getWidth(), ArenaHistoryList:getHeight())
end

function SetArenaHistoryButtonUnreadStatus(IsUnread)
	if IsUnread == true then
	
	else
	
	end
end
        
function SetupViewListItem(idx, type, isWin, oldRank, newRank, rivalLevel, rivalName, timeStamp, reportKey)
	local i = ArenaHistoryViewList[idx]
	if i == nil or i.bv == nil then
		return
	end
	if isWin == true then
		if type == 2 then	-- 别人打我
			i.tv:setImage("png/arena/history/defense_win.png")
			i.bgv:setImage("png/arena/history/bg_win.png")
		else				-- 我打别人
			i.tv:setImage("png/arena/history/challenge_win.png")
			i.bgv:setImage("png/arena/history/bg_win.png")
		end
	else
		if type == 2 then	-- 别人打我
			i.tv:setImage("png/arena/history/defense_lose.png")
			i.bgv:setImage("png/arena/history/bg_lose.png")
		else				-- 我打别人
			i.tv:setImage("png/arena/history/challenge_lose.png")
			i.bgv:setImage("png/arena/history/bg_lose.png")
		end
	end
	
	local deltaRank = oldRank - newRank 
	if deltaRank > 0 then
		i.rv:setImage("png/arena/history/up.png")
		i.rtv:setText(tostring(deltaRank))
		i.rtv:setColor("FFFEFF77")
		i.rv:setHide(false)
		i.rtv:setHide(false)
	elseif deltaRank < 0 then
		i.rv:setImage("png/arena/history/down.png")
		i.rtv:setText(tostring(-deltaRank))
		i.rtv:setColor("FFFEB38C")
		i.rv:setHide(false)
		i.rtv:setHide(false)
	else
		i.rv:setHide(true)
		i.rtv:setHide(true)
	end
	
	i.lvtv:setText(tostring(rivalLevel))
	i.ntv:setText(tostring(rivalName))
	local deltaTime = DataCenterGetServerTime() - timeStamp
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
	i.ttv:setText(tt)
	i.bv:setHide(false)
	--XCLOG("SetupViewListItem reportKey..." .. tostring(reportKey))
	if reportKey ~= nil then		
		i.bat:setTag(reportKey)
		i.bat:setText(type)
	else
		i.bat:setTag(0)
	end
end

function ArenaHistoryAddNewViewListItem()
	local i = {}
	ArenaHistoryViewListLen = ArenaHistoryViewListLen + 1
	local tag = tostring(ArenaHistoryViewListLen)
	i.bv 	= AddView(ArenaHistoryList, tag, 0, 0, 546, 70, false, true)
	i.bgv 	= AddImageView(i.bv, Tag, 0, 0, 546, 70, false, false, false, nil, false)
	i.tv 	= AddImageView(i.bv, Tag, 18, 0, 75, 70, false, false, false, nil, false)
	i.rv 	= AddImageView(i.bv, Tag, 98, 15, 35, 40, false, false, false, nil, false)
	i.rtv 	= AddLabelView(i.bv, Tag, 130, 15, 75, 40, 2, "Default-22", 22, "FFFEFF77", false, "") 
	i.lvbg	= AddImageView(i.bv, Tag, 210, 10, 51, 51, false, false, false, "png/arena/history/lv.png", false)
	i.lvtv 	= AddLabelView(i.bv, Tag, 216, 15, 40, 40, 2, "Default-24", 24, "FFFFFFFF", false, "")
	i.ntv 	= AddLabelView(i.bv, Tag, 267, 15, 150, 40, 0, "Default-22", 22, "FFFFFFFF", false, "")
	i.ttv 	= AddLabelView(i.bv, Tag, 445, 15, 100, 40, 2, "Default-20", 20, "FFBBBBBB", false, "")
	i.bat   = AddButtonView(i.bv, Tag, 390, 12, 51, 51, "OnPlayBackButtonPressed", nil, 0, nil, false, nil, "png/arena/history/backplay.png")
	ArenaHistoryViewList[ArenaHistoryViewListLen] = i
	return ArenaHistoryViewListLen
end

function OnPlayBackButtonPressed(self)
	--XCLOG("ok in OnPlayBackButtonPressed")
	local tag = self:getTag()
	local text = self:getText()
	--XCLOG("ok in OnPlayBackButtonPressed..." .. tag)
	--XCLOG("ok in OnPlayBackButtonPressed...text" .. tostring(text))
	IsBattlePlayBack = true
	if tonumber(text) == 2 then
		--XCLOG("ok in IsDefense = true")
		IsDefense = true
	elseif tonumber(text) == 3 then
		IsDefense = false
	end
	HideArenaHistoryPanel()
	local requestJsonStr = "[\"Battle.getArenaBattleReport\",[" .. "0" .. "," .. "0" .. "," .. "0" .. "," .. "\"".. tag .. "\"" .. "]]"
	sendBackEndRequest(thisGroup, requestJsonStr, "OnStartArenaBattleCallBack", 0)
end





--"user_msg":
--{
--	"1009":
--	{
--		"createTime":1404643598,
--		"id":1009,
--		"params":
--		{
--			"isWin":1,
--			"newRank":2,
--			"oldRank":2
--		},
--		"targetUser":
--		{
--			"player_info":
--			{
--				"arenaCount":1,
--				"currLeader":1060,
--				"customName":"唐瑛",
--				"energy":176,
--				"energyCheckTime":1404643715,
--				"hashKey":"isgl7fv",
--				"heroSoul":17895,
--				"lastLogin":1404643526,
--				"level":70,
--				"title":1,
--				"vipPoint":300000,
--				"xp":121892
--			},
--			"uid":1900000108
--		},
--		"type":2
--	}
--}
--
--	"1011":
--	{
--		"id":1011,
--		"type":3,
--		"params":
--		{
--			"oldRank":2,
--			"newRank":2,
--			"isWin":0 -- 0 输了 1 赢了
--		},
--		"createTime":1404644902,
--		"targetUser":
--		{
--			"uid":1900000108,
--			"player_info":
--			{
--				"level":70,
--				"xp":121892,
--				"energy":176,
--				"energyCheckTime":1404644902,
--				"heroSoul":17895,
--				"title":1,
--				"arenaCount":1,
--				"vipPoint":300000,
--				"currLeader":1060,
--				"customName":"\u5510\u745b",
--				"lastLogin":1404643526,
--				"hashKey":"isgl7fv"
--			}
--		}
--	}
