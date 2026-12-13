-- UIGroupTemplate.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1

KONTIME = true   --是否开启时间控制
        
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
SKILL_DESC_FONT_COLOR 		= "FFF7EBD8"
FONT_TYPE 					= "Default-18"
FONT_SIZE 					= 18
Initialized 				= false
ArenaTable 					={}
level  						= nil
CrossServerbeginTime 		= nil

local CARD_TYPE 			= 3
SKY_BUFF_IMAGE_PATH 		= "png/ui/windows/SelectArenaBattleWindow/"
ActivityType  				= "54"
ActivityConfigData 			= {}
SkyBuffData					= {}
SkyBuffBaseData 			= {}
SkyBuffItemTable 			= {}

local channelId = ""
local subChannelID = ""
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
	sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame", true)
	sendEvent(EVENT_HIDE_HEADER, nil, "UIMainFrame")
	UpArenaList()
	if IsCanShowSkyBuffView() == false then
		SkyBuffIconView:setHide(true)
	else
		SkyBuffIconView:setHide(false)
	end
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
    channelId = getChannel()
	if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	GeneralInitialization()
	InitArenaTable()
	ConfigSkyBuffData()
	InitSkyBuffView()
end

-- 活动名称 图片url 开启等级
function InitArenaTable()
	
	local playerLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
	ArenaTable = {}
	
	if CrossServerBattleFunctionEnable() == true then
		RulePanelInfo()
		table.insert(ArenaTable,{"CrossServerPKWindow", "png/ui/windows/SelectArenaBattleWindow/CrossServerPKWindow.png", "crossServerArenaRequiredLevel"})
	end
	
	if RingFunctionEnable() == true then
		table.insert(ArenaTable, {"RingFightingWindow", "png/ui/windows/EliteBattleWindow/activity_chapter_ring.png", "RingTaskRequireLevel"})
	end
	
	table.insert(ArenaTable, {"Arena", "png/ui/windows/SelectArenaBattleWindow/ArenaBattle.png", "requireLevelArena"})
	
	if AllianceCrossServerCastlePKEnable() == true and playerLevel >= GetGlobalSettingsValueByKey("CityBattleRequirShowLevel") then
		table.insert(ArenaTable, {"AllianceCastleWindow", "png/ui/windows/SelectArenaBattleWindow/AllianceCrossServerCastlePKWindow.png", "CityBattleRequirPlayerLevel"})
	end

	if IsOpenJusticeFighting() == true and playerLevel >= GetGlobalSettingsValueByKey("HeroVsMonsterOpenLevel") then  --正派大战邪派
		table.insert(ArenaTable, {"JusticeFight", "png/ui/windows/SelectArenaBattleWindow/JusticeFight.png", "HeroVsMonsterOpenLevel"})
	end

	if IsOpenBanPickPvp() == true and playerLevel >= GetGlobalSettingsValueByKey("banpickShowLevel") then  -- pvp ban pick
		table.insert(ArenaTable, {"BanPickWindow", "png/ui/windows/SelectArenaBattleWindow/BanPickPvp.png", "banpickRequireLevel"})
	end	

	--XCLOG("ChrisRR InitArenaTable data ....  channelId：" .. tostring(channelId))
	if subChannelID == SUBCHANNEL_APP_MKH3 or subChannelID == SUBCHANNEL_ANDROID_MKH3 
	or subChannelID == SUBCHANNEL_APP_MKH1 or subChannelID == SUBCHANNEL_ANDROID_MKH1
	or channelId == CHANNEL_APP_YN3 or channelId == CHANNEL_ANDROID_YN3 or channelId == CHANNEL_GOOGLE_ANDROID_YN3 then
		--XCLOG("ChrisRR InitArenaTable data ....  AAA channelId：" .. tostring(channelId) .. " playerLevel:" .. tostring(playerLevel) .. " MineLevel:" .. tostring(GetGlobalSettingsValueByKey("MineBattleShowLevel")))
		if playerLevel >= GetGlobalSettingsValueByKey("MineBattleShowLevel") then  --据点
			table.insert(ArenaTable, {"Fortress", "png/ui/windows/Fortress/banner.png", "MineBattleUnlockLevel"})
		end
	end

    local currentZoneId = GetZoneId()
    if ShouldEnableWulinlunjian(currentZoneId) == true then -- wulinlunjian
        table.insert(ArenaTable, {"WulinlunjianWindow", "png/ui/windows/Wulinlunjian/banner.png", "WuLinLunJianUnlockLevel"})
    end
end

function GeneralInitialization()
	ArenaList = MainWindow_ArenaList
	SkyBuffIconView 	= MainWindow_SkyBuffIconView
	-- BuffIconTitle 		= MainWindow_SkyBuffIconView_BuffIconTitle
	SkyBuffView 		= MainWindow_SkyBuffView
	SkyBuffBtnView 		= MainWindow_SkyBuffView_SkyBuffBtnView
	SkyBuffBtnOn 		= MainWindow_SkyBuffView_SkyBuffBtnView_SkyBuffBtnOn
	SkyBuffBtnLabel 	= MainWindow_SkyBuffView_SkyBuffBtnView_SkyBuffBtnLabel
	RuleBtnOn 			= MainWindow_SkyBuffView_SkyBuffBtnView_RuleBtnOn
	RuleBtnLabel 		= MainWindow_SkyBuffView_SkyBuffBtnView_RuleBtnLabel
	SkyBuffTitle		= MainWindow_SkyBuffView_SkyBuffTitle
	SkyBuffInfo			= MainWindow_SkyBuffView_SkyBuffInfo
	SkyBuffInfoView		= MainWindow_SkyBuffView_SkyBuffInfoView
	SkyBuffList			= MainWindow_SkyBuffView_SkyBuffInfoView_SkyBuffList
	SkyBuffRuleView		= MainWindow_SkyBuffView_SkyBuffRuleView
	RuleInfo			= MainWindow_SkyBuffView_SkyBuffRuleView_RuleInfo
end

function UpArenaList()
	ArenaList:deleteAllSubView()
	OffsetX = 0
	OffsetY = 0
	GapY = 20
	EliteItemWidth = 577
	EliteItemHeight = 156
	ActivityItemWidth = 585
	ActivityItemHeight = 184
	currItemWidth = EliteItemWidth
	currItemHeight = EliteItemHeight
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	level = json4lua_decode(json)
	for i,v in ipairs(ArenaTable) do
		--XCLOG("ArenaTable data .... " .. json4lua_encode(v))
		AddTaskToList(ArenaList, i, 0, EliteItemHeight * (i-1) + GapY, currItemWidth, currItemHeight, i)
	end
	ArenaList:setSize(ArenaList:getWidth(), ArenaList:getHeight())
end

function OnGoBackButtonPressed()
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end

function AddTaskToList(container, index, offsetX, offsetY, Width, Height, type)
	local baseView = AddView(container, ""..index, offsetX, offsetY, Width, Height, false, false)
	AddImageView(baseView, "BgImage", 0, 0, Width, Height, false, false, false, ArenaTable[index][2])
    local RequireLevel = GetGlobalSettingsValueByKey( ArenaTable[index][3] )
	if level >= RequireLevel then
		AddButtonView(baseView, "button", 0, 0, Width, Height, "ButtonGoArena",  "", 1, fffffff, false):setDefaultClick(false)
	else
		AddLabelView(baseView, "title", 35, 15, 520, 30, AlignRight, "Default-20", 20, ffffffff, false, GetMultiLang2( "ml_GeneralLang&&weekly_activity_open_tip", 1, RequireLevel)):setDefaultClick(false)
		baseView:enableBrightnessDecay(0.4)
	end
end

function ButtonGoArena(self)
	local parent = self:getSuper()
	local index = tonumber(parent:getTag())
	
	if ArenaTable[index][1] == "Arena" then
		sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	elseif ArenaTable[index][1] == "Fortress" then
		sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	elseif ArenaTable[index][1] == "CrossServerPKWindow" then
		if KONTIME == true then
			local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
			local CurrTime = DataCenterGetServerTime()
			local CrossServerbeginTime = GetGlobalSettingsValueByKey("crossServerArenaBattleStartTime")
			
			if weekday == 7 and hour >= CrossServerbeginTime  and CurZoneOpenTime() == true then
			elseif weekday == 1  and CurZoneOpenTime() == true then
			else
				MainWindow_RuleView:setHide(false)
				return
			end
		end
		sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	elseif ArenaTable[index][1] == "AllianceCastleWindow" then
		if AllianceCrossServerCastlePKEnable() == false then
			ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&inactiveState"),1.0)
			return
		end

	elseif ArenaTable[index][1] == "JusticeFight" then
		ShowFloatMessageGroup(GetMultiLang("ml_AllianceCrossServerCastlePKWindow&&comingSoonLabel"), 1.0)
		return

	elseif ArenaTable[index][1] == "BanPickWindow" then
		local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
		level = json4lua_decode(json)
		local requireLevel = GetGlobalSettingsValueByKey( ArenaTable[index][3] )
		if level <  requireLevel then
			ShowFloatMessageGroup(GetMultiLang2("ml_AllianceCrossServerCastlePKWindow&&requireLevel", 1, requireLevel), 1.0)
			return
		end
		--配置是否为空
		local banPickConfig = GetDataFromDataCenterByKey("UserArchive&&ban_pick_config")
		if banPickConfig == nil or banPickConfig.rankRewards == nil then
			ShowFloatMessageGroup(GetMultiLang("ml_BanPickWindow&&matchNotStart"), 1.0)
			return
		end
		--活动时间
		local currTime = DataCenterGetServerTime()
		if currTime < banPickConfig.startTime or currTime > banPickConfig.endTime then
			ShowFloatMessageGroup(GetMultiLang("ml_BanPickWindow&&matchNotStart"), 1.0)
			return
		end
    elseif ArenaTable[index][1] == "WulinlunjianWindow" then
        if IsWulinlunjianSeasonEnabled() == false then
            ShowFloatMessageGroup("Giải đấu chưa mở", 1.0)
            return
        end
        local playerLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
        local unlockLevel = GetGlobalSettingsValueByKey("WuLinLunJianUnlockLevel")
        if playerLevel < unlockLevel then
            ShowFloatMessageGroup(string.format("Cấp %d mở tính năng", unlockLevel), 1.0)
            return
        end
        sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame")
	end
	showWindow(""..ArenaTable[index][1])
end

function showWindow( windowName,showBlackScreen,addToStack )
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnHideRulePanelView()
	MainWindow_RuleView:setHide(true)
end

--规则面板
RuleContentKeys = {}
-- RuleContentKeys[1] = "CrossServerRuleTitle"
RuleContentKeys[1] = "CrossServerRuleInfo1"
RuleContentKeys[2] = "CrossServerRuleInfo2"
RuleContentKeys[3] = "CrossServerRuleInfo3"
RuleContentKeys[4] = "CrossServerRuleInfo4"
RuleContentKeys[5] = "CrossServerRuleInfo5"
RuleContentKeys[6] = "CrossServerRuleInfo6"

RuleContentColors = {}
RuleContentColors[1] = "fff4bf03"
RuleContentColors[2] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[3] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[4] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[5] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[6] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[7] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[8] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[9] = FONT_COLOR_TOOTH_WHITE
function RulePanelInfo()
	local tmpKey = nil
	local tmpColor = nil
	local tmpContent = nil
	local length = #RuleContentKeys
	MainWindow_RuleView_RulePanelView_Title:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerRuleTitle"))
	local RewardsTable = GetDataFromDataCenterByKey("service_match_reward")
	local reward1 = ""
	for k,v in pairs(RewardsTable["1"].rankItem) do
		reward1 = reward1 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward2 = ""	 
	for k,v in pairs(RewardsTable["2"].rankItem) do
		reward2 =reward2 .. "\n\t" ..  GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward3 = ""
	for k,v in pairs(RewardsTable["3"].rankItem) do
		reward3 =reward3 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	
	end
	local reward4 = ""
	
	for k,v in pairs(RewardsTable["4"].rankItem) do
		reward4 =reward4 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward7 = ""
	
	for k,v in pairs(RewardsTable["7"].rankItem) do
		reward7 = reward7 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward11 = ""
	
	for k,v in pairs(RewardsTable["11"].rankItem) do
		reward11 = reward11  .. "\n\t".. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward21 = ""
	
	for k,v in pairs(RewardsTable["21"].rankItem) do
		reward21 =reward21 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	local reward51 = ""
	
	for k,v in pairs(RewardsTable["51"].rankItem) do
		reward51 = reward51 .. "\n\t" .. GetDataFromDataCenterByKey("item_base&&"..v.id.."&&name") .. "*" .. v.value .. "; "
	end
	for i=1, length - 1 do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang("ml_CrossServerPKWindow&&" .. tmpKey)
		MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)
	end
	tmpKey = RuleContentKeys[length]
	tmpColor = RuleContentColors[length]
	tmpContent = GetMultiLang("ml_CrossServerPKWindow&&CrossServerRuleInfo6")
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	--XCLOG(" OK SHOW FOR end ")
	tmpKey = RuleContentKeys[length]
	tmpColor = RuleContentColors[length]
	
	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_1", 1 ,reward1)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_2", 1 ,reward2)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_3", 1,reward3)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_4", 1,reward4)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_5", 1,reward7)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_6", 1,reward11)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_7", 1,reward21)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	tmpContent = GetMultiLang2("ml_CrossServerPKWindow&&CrossServerRuleInfo6_8", 1,reward51)
	MainWindow_RuleView_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)

	MainWindow_RuleView_RulePanelView_SignUp:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerSignUp"))
	MainWindow_RuleView_RulePanelView_IKnow:setText(GetMultiLang("ml_CrossServerPKWindow&&CrossServerIKnow"))
end

--报名
function CrossRegistration()
	if CurZoneOpenTime() == false then
		ShowMessage(MainWindow, "hint", nil,  GetMultiLang("ml_CrossServerPKWindow&&CrossServerThreeWeek"), nil, nil, nil, nil, false)
		return
	end
	local requestData = {}
	requestData[1] = "Battle.crossRegistration"
	local requestDataJsonStr = json4lua_encode(requestData)
    --XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "CrossRegistrationCallBack", 1)
end
function CrossRegistrationCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local str = is:readUTF8()
 	if ec == 0 then
    	--XCLOG("OK SHOW CrossRegistrationCallBack" .. str)
    	local strToTable = json4lua_decode(str)
    	if strToTable.flag == 1 then
    		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleSingInfo"), nil, nil, nil, nil, false)
    	elseif strToTable.flag == 0 then
    		ShowMessage(MainWindow, "hint", nil,  GetMultiLang("ml_CrossServerPKWindow&&CrossServerSignUpRecur"), nil, nil, nil, nil, false)
    	end
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_Arena&&NetworkConnectionErrorPrompt"), nil, nil, nil, nil, false)
    else
        ShowErrorCodeMessage(ec)
    end
end

function CurZoneOpenTime()
	local zoneTimeJson 		= DataCenterGetCustomData("zone_open_time")
    local zoneTime 			= json4lua_decode(zoneTimeJson)
    zoneTime = getCustomizedDayStartTimeStampUTC8(zoneTime)
    local CurrTime = DataCenterGetServerTime()
    local OpenCrossServerTime = GetGlobalSettingsValueByKey("global_setting&&requireCrossServerTime")
	if OpenCrossServerTime <= 0 then
		OpenCrossServerTime = 1814400
	end
    --XCLOG("OK SHOW CURR OPEN TIME  " .. zoneTime .. "  " .. CurrTime)
    local time = OpenCrossServerTime + zoneTime
    local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
    local CurDaytime =  getCustomizedDayStartTimeStampUTC8(CurrTime)
	if 7 - weekday > 0 then
		CurDaytime = CurDaytime + (7 - weekday) * 24 * 3600
	end
	--XCLOG("OK SHOW CurDaytime " .. CurDaytime .. " time " .. time)
    if CurDaytime > time then
    	if weekday == 1 and CurDaytime - time <= 24 * 3600 then
    		return false
    	end
    	return true
    end

    return false
end

--*******************************************
--天象 btn
function OnSkyBuffBtnPressed(btn)
	--XCLOG("OnSkyBuffBtnPressed")
	SkyBuffView:setHide(false)
	OnShowSkyBuffBtnPressed()
end

function ConfigSkyBuffData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    SkyBuffData 		 	= {}
    local activityData 		= {}
    if activityConfigJson ~= nil then
        activityData 		= json4lua_decode(activityConfigJson)
    end
    for i, currentActivity in ipairs(activityData) do
        if currentActivity.type == ActivityType then
            SkyBuffData = currentActivity
            break
        end
    end
    SkyBuffBaseData = GetDataFromDataCenterByKey("arena_tianxiang")
    --XCLOG("ActivityConfigData: "..tostring(json4lua_encode(SkyBuffData)))
end

function IsCanShowSkyBuffView()
	local currentTime = DataCenterGetServerTime()
    if SkyBuffData ~= nil and next(SkyBuffData) ~= nil and currentTime >= tonumber(SkyBuffData.startTime) and currentTime < tonumber(SkyBuffData.endTime) then
    	return true
	else
		return false
	end
end

function OnCloseBtnPressed()
	SkyBuffView:setHide(true)
end

function OnShowSkyBuffBtnPressed()
	SkyBuffBtnOn:setHide(false)
	RuleBtnOn:setHide(true)
	SkyBuffRuleView:setHide(true)
	SkyBuffInfoView:setHide(false)
	SkyBuffTitle:setText(SkyBuffData.title)
end

function OnRuleBtnPressed()
	SkyBuffBtnOn:setHide(true)
	RuleBtnOn:setHide(false)
	SkyBuffInfoView:setHide(true)
	SkyBuffRuleView:setHide(false)
	SkyBuffTitle:setText(GetMultiLang("ml_SelectArenaBattleWindow&&rule"))
end

function InitSkyBuffView()
	if IsCanShowSkyBuffView() == false then
		return
	end
	RuleInfo:rtClear()
	RuleInfo:rtAppendText(GetMultiLang("ml_SelectArenaBattleWindow&&ruleInfo"), "Default-20", 20, FONT_COLOR_WHITE)
	SkyBuffBtnLabel:setText(GetMultiLang("ml_SelectArenaBattleWindow&&skyInfo"))
	RuleBtnLabel:setText(GetMultiLang("ml_SelectArenaBattleWindow&&rule"))
	-- BuffIconTitle:setText(GetMultiLang("ml_SelectArenaBattleWindow&&skyInfo"))
	SkyBuffInfo:rtClear()
	SkyBuffInfo:rtAppendText(SkyBuffData.content, "Default-20", 20, FONT_COLOR_WHITE)
	SkyBuffTitle:setText(SkyBuffData.title)

	local itemWidth   = 465
	local itemHeight  = 55
	local itemOffsetX = 0
	local itemOffsetY = 1
	local itemGapX    = 0
	local itemGapY    = 3	
	for i, v in ipairs(SkyBuffData.rewards) do 
		if SkyBuffItemTable[i] == nil then
			SkyBuffItemTable[i] = CreateSkyBuffItem(i, itemWidth, itemHeight, itemOffsetX, itemOffsetY)
		end
		RefreshSkyBuffItem(i, itemOffsetX, itemOffsetY)
		itemOffsetY = itemOffsetY + itemGapY + itemHeight
	end 
	SkyBuffList:setSize(SkyBuffList:getWidth(), SkyBuffList:getHeight())
end 

function CreateSkyBuffItem(index, itemWidth, itemHeight, offsetX, offsetY)
	local itemContainer = {}
	local itemBaseView  = AddView( SkyBuffList, "itemBaseView", offsetX, offsetY, itemWidth, itemHeight, true, false)
	itemContainer.itemBaseView = itemBaseView
	itemContainer.buffIcon = AddImageView(itemBaseView, "BuffIcon", 5, 5, 45, 45, false, false, false, "") 
	itemContainer.buffInfo = AddRichTextView(itemBaseView, index, 55, 0, 410, 55, false, "Default-20", 20, FONT_COLOR_WHITE, false, "", false)
	return itemContainer
end

function RefreshSkyBuffItem(index, offsetX, offsetY) -- buffData  1:类型, 2:属性类型, 3:buff类型id, 4:buff 增减值
	local itemViewTable = SkyBuffItemTable[index]
	itemViewTable.itemBaseView:setHide(false)
	itemViewTable.itemBaseView:setX(offsetX)
	itemViewTable.itemBaseView:setY(offsetY)
	local buffData = SkyBuffData.rewards[index]
	local icon, buffInfoStr = GetBuffAttribInfo(buffData)
	local iconUrl = SKY_BUFF_IMAGE_PATH..icon
	thisGroup:RetainDynamicImage(iconUrl)
	itemViewTable.buffIcon:setImage(iconUrl)
	itemViewTable.buffInfo:rtClear()
	local buffValue = GetBuffAttribPercentValue(tonumber(buffData[3]), tonumber(buffData[4]))
	if tonumber(buffData[4]) > 0 then
		buffInfoStr = buffInfoStr..GetMultiLang2("ml_SelectArenaBattleWindow&&add", 1, buffValue)
	else
		buffInfoStr = buffInfoStr..GetMultiLang2("ml_SelectArenaBattleWindow&&reduce", 1, buffValue)
	end
	DynamicConfigRichTextColor(itemViewTable.buffInfo, buffInfoStr, "Default-20", 20, FONT_COLOR_WHITE)
end

function GetBuffAttribInfo(buffData)  -- buffData  1:类型, 2:属性类型, 3:buff类型id, 4:buff 增减值
	local buffStr = ""
	local buffBaseInfo = {}
	for k, v in pairs(SkyBuffBaseData) do 
		if tonumber(buffData[1]) == v.type then
			if tonumber(buffData[2]) == v.attrId then
				buffBaseInfo = v
				buffStr = buffBaseInfo.desc..GetMultiLang("ml_SelectArenaBattleWindow&&cardUp")
				break
			elseif tonumber(buffData[1]) == CARD_TYPE then
				buffBaseInfo = v
				local cardName = GetDataFromDataCenterByKey("card_cid_2_id&&"..buffData[2].."&&cardName")
				buffStr = cardName..GetMultiLang("ml_SelectArenaBattleWindow&&up")
				break
			end
		end
	end
	buffStr = buffStr..GetDataFromDataCenterByKey("arena_tianxiang_buff&&"..buffData[3].."&&buffDesc")
	local buffIcon = buffBaseInfo.icon_add
	if tonumber(buffData[4]) < 0 then
		buffIcon = buffBaseInfo.icon_reduce
	end
	return buffIcon, buffStr
end

function GetBuffAttribPercentValue(buffType, value)
    --XCLOG("GetBuffAttribPercentValue type : " .. tostring(buffType).." value is:"..tostring(value))
    if buffType == kBuffEffectTypeCritRate or buffType == kBuffEffectTypeHit or buffType == kBuffEffectTypeMiss or buffType == kBuffEffectTypeAC then
        value = math.abs(GetPreciseDecimal(value/10, 2)).."%"
    elseif buffType == kBuffEffectTypeExtraCriticalDamage or buffType == kBuffEffectTypeDmgReduce then
        value = math.abs(GetPreciseDecimal(value, 2)).."%"
    elseif buffType == kBuffEffectTypeHPPercentage or buffType == kBuffEffectTypeAtkPercentage or buffType == kBuffEffectTypeDefPercentage or buffType == kBuffEffectTypeResPercentage or buffType == kBuffEffectTypeSpeedPercentage or buffType == kBuffEffectTypeRestoreHP then
    	value = math.abs(GetPreciseDecimal(value*100, 2)).."%"
    else
        value = math.abs(GetPreciseDecimal(value, 2))
    end
    return value
end



