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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

FONT_TYPE = "Default-18"
FONT_SIZE = 18

subChannelID = ""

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
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	local allianceId = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&allianceId")
	GetAllianceDetailData( allianceId )
	MainView_SelectRewardView_CloseButton1:setHide(true)
	MainView_SelectRewardView_CloseButton2:setHide(true)
	FlushAlliancePercent()
	TimeRun()
	CreateAllianceGit(ObjectToArray(GetGitData()))
end

function GetAllianceDetailData( allianceId )
    local DataTable = {}
    DataTable[1] = "Alliance.getAllianceInfo"
    DataTable[2] = {allianceId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceDetailDataEnd", 1)
end

--获取帮派信息详细数据  回调
function GetAllianceDetailDataEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG( "GetAllianceDetailDataEnd  str : " .. str )
    if (ec == 0) then
        --帮派信息详细数据 写入DataCenter
        AllianceDetailData = json4lua_decode(str)   
        DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", str)
        DataCenterSetCustomData("alliance_detail_data", str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(AllianceDetailData.myInfo))

        InitializationOnshow()
		SetFactoryAttackcount()
	    GetGuanQiaData()
	    CreateGuanQiaListView()
	    CreateTimerToOpenAttack()
    else
        ShowErrorCodeMessage(ec)
    end
end


function onHide()
	StoneTimerDisableTimer(TimeMainTimer)
end

local CurrentChannelID = ""

function onLoad()
	CurrentChannelID = getChannel()

	XCLOG("OK IN onLoad() 1")
	InitializationXML()
	XCLOG("OK IN onLoad() 2")
	InitMultiLang()
	XCLOG("OK IN onLoad() 3")
	InitializationRuleText()
	XCLOG("OK IN onLoad() 4")
	ActionParserInitialization(true)
	XCLOG("OK IN onLoad() 5")
	InitUsingData( )
	XCLOG("OK IN onLoad() 6")
	GetSelectBosspoint()
	XCLOG("OK IN onLoad() 7")
	SliderDataInit()
	XCLOG("OK IN onLoad() 8")
	SetAllianceGitInfo()
	XCLOG("OK IN onLoad() 9")
	
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
	end
end

AttackTime = 0
function InitUsingData( )
	AttackTime = GetDataFromDataCenterByKey("global_setting&&petMissionTimeLimit&&value")
end

function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()

    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end

function InitMultiLang()
	MainView_PagingView_PagingNormalView_NormalTitleView_NormalInfo:setText(GetMultiLang("ml_FactionCopyWindow&&reset_copy"))
	MainView_PagingView_PagingHardView_HardTitleView_NormalInfo:setText(GetMultiLang("ml_FactionCopyWindow&&reset_copy"))
	MainView_PagingTitleView_Normal_NormalButtonTf:setText(GetMultiLang("ml_FactionCopyWindow&&normal"))
	MainView_PagingTitleView_Hard_HardButtonTf:setText(GetMultiLang("ml_FactionCopyWindow&&hard"))
	MainView_RuleView_RuleTitleTf:setText(GetMultiLang("ml_FactionCopyWindow&&ruleTitle"))
	MainView_BossInfoView_BossInfoChildView_AttackTypeLabel:setText(GetMultiLang("ml_FactionCopyWindow&&attackTypeLabel"))
	MainView_HurtRankingView_HurtListView_Label1:setText(GetMultiLang("ml_FactionCopyWindow&&hurt_ranking"))
	MainView_HurtRankingView_HurtListView_Label2:setText(GetMultiLang("ml_FactionCopyWindow&&ranking"))
	MainView_HurtRankingView_HurtListView_Label3:setText(GetMultiLang("ml_FactionCopyWindow&&name"))
	MainView_HurtRankingView_HurtListView_Label4:setText(GetMultiLang("ml_FactionCopyWindow&&hurt"))
	MainView_BossInfoView_BossInfoChildView_PlaceLabel:setText(GetMultiLang("ml_FactionCopyWindow&&dropPutGit"))
	MainView_BossInfoView_BossInfoChildView_DropLabel:setText(GetMultiLang("ml_FactionCopyWindow&&showDrop"))
	MainView_PagingTitleView_AllianceGit_RewardButtonTf:setText(GetMultiLang("ml_Arena&&Rewards"))

	MainView_CheckAuctionNumView_Info1:setText(GetMultiLang("ml_AllianceShopWindow&&inputBossPercent"))
	MainView_CheckAuctionNumView_OkLabel:setText(GetMultiLang("ml_BagWindow&&Ok"))
	MainView_CheckAuctionNumView_CancleLabel:setText(GetMultiLang("ml_BagWindow&&cancle"))
end

TimeMainTimer = nil
function CreateTimerToOpenAttack()
	TimeMainTimer = thisGroup:StoneTimerRegisterCallBack("RunTimeData",1.0,true)
    StoneTimerEnableTimer(TimeMainTimer)
end

function InitializationXML( ... )
	thisGroup:addListener("NetWork")
	RuleText = MainView_RuleView_DetailPromot
	NormalListView = MainView_PagingView_PagingNormalView_NormalListView_NormalList
	HardListView = MainView_PagingView_PagingHardView_HardListView_HardList

	BossMessageNameLabel = MainView_BossInfoView_BossInfoChildView_NameLabel
	--BossMessageBloodLabel = MainView_BossInfoView_BossInfoChildView_BloodCountLabel
	BossMessageAttackType = MainView_BossInfoView_BossInfoChildView_AttackType
	BossMessageAttackSpecial = MainView_BossInfoView_BossInfoChildView_AttackSpecial
	BossMessageSkill1 = MainView_BossInfoView_BossInfoChildView_SkillList_skill1
	BossMessageSkill2 = MainView_BossInfoView_BossInfoChildView_SkillList_skill2
	BossMessageSkill3 = MainView_BossInfoView_BossInfoChildView_SkillList_skill3
	BossMessageSkill4 = MainView_BossInfoView_BossInfoChildView_SkillList_skill4
	BossMessageSkill5 = MainView_BossInfoView_BossInfoChildView_SkillList_skill5
	BossMessageRewardsList = MainView_BossInfoView_BossInfoChildView_BossRewardsList
	BossMessageParticalView = MainView_BossInfoView_BossInfoChildView_BossRoleView_ParticalView
	BossMessageRoleStandView = MainView_BossInfoView_BossInfoChildView_BossRoleView_RoleStandView
end

function LoadImage()
	thisGroup:RetainImage("png/ui/windows/AllianceFactoryCopy/title_bg.png")
	thisGroup:RetainImage("png/ui/windows/AllianceFactoryCopy/fire_bg.png")
	thisGroup:RetainImage("png/ui/windows/AllianceFactoryCopy/water_bg.png")
	thisGroup:RetainImage("png/ui/windows/AllianceFactoryCopy/light_bg.png")
end

AllianceLevel = 0
function InitializationOnshow()
    MainView_BackButton:setTouchEnable(1)

    --Alliance Title Name
    local allianceName = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&name")
    local allianceXp = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&xp")
    local allianceLevel = 1
    if allianceName == nil then
        allianceName = GetMultiLang("ml_FactionCopyWindow&&noAlliance")
        allianceLevel = 1
        AllianceLevel = 1
    else
        allianceLevel = GetAllianceLevelCapacityByXp( allianceXp )
        AllianceLevel = allianceLevel
    end
    MainView_TitleView_LevelTf:setText(allianceLevel)
    MainView_TitleView_AllianceNameTf:setText(allianceName)
end

function SetFactoryAttackcount()
	AllAttackCount = GetDataFromDataCenterByKey("global_setting&&dailyAlliMissionCount&&value")
	AllAdvAttackCount = GetDataFromDataCenterByKey("global_setting&&dailyAdvAlliMissionCount&&value")
	local dailyCount1 = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliMissionCount")
	if dailyCount1 == nil then
		dailyCount1 = 0
	end
	local dailyCount2 = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliAdvMissionCount")
	if dailyCount2 == nil then
		dailyCount2 = 0
	end

	MainView_PagingView_PagingNormalView_NormalTitleView_NormalChallengeTime:setText(GetMultiLang("ml_FactionCopyWindow&&leaveNormalTimes")..(AllAttackCount-dailyCount1))
	MainView_PagingView_PagingHardView_HardTitleView_HardChallengeTime:setText(GetMultiLang("ml_FactionCopyWindow&&leaveHardTimes")..(AllAdvAttackCount-dailyCount2))
end
-- *************************************************
-- button touch
-- *************************************************
function OnBackButtonPressed( self )
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

function OnRuleButtonPressed( self )
	MainView_RuleView:setHide(false)
end

function OnCloseRuleButtonPressed( self )
	--self:getSuper():setHide(true)
	MainView_RuleView:setHide(true)
end

function OnHideBossInfoViewButtonPressed( self )
	MainView_BossInfoView:setHide(true)
end

function OnHideHurtRankingButtonPressed( self )
	MainView_HurtRankingView:setHide(true)

	
end

HurtRankingSelectMission = ""
function OnShowHurtRankingListPressed( self )
	XCLOG("ok in OnShowHurtRankingListPressed ...")
	MainView_HurtRankingView:setHide(false)

	local requestData = {}
    requestData[1] = "Alliance.getPetMissionRank"
    requestData[2] = {self:getTag()}
    HurtRankingSelectMission = self:getTag()
    
    --CurrentSelectskinId = tonumber(self:getTag())
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnHurtRankingCallBack", 1)

    local bossName = GetDataFromDataCenterByKey("map_guanqia&&"..HurtRankingSelectMission.."&&name")
	--local name = GetDataFromDataCenterByKey("map_guaiwu&&"..bossId.."&&image")
	MainView_HurtRankingView_HurtListView_BossNameLabel:setText(bossName)
end

function OnHurtRankingCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    MainView_HurtRankingView_HurtListView_HurtListCellView:deleteAllSubView()
    if ec == 0 then
    	local hurtTable = json4lua_decode(str)
    	table.sort( hurtTable, SortByHurt )
    	local posY = 185
    	for k,v in pairs(hurtTable) do
    		AddLabelView(MainView_HurtRankingView_HurtListView_HurtListCellView, "Name", 183, posY, 125, 40, AlignCenter, "Default-24", 24, "ffffffff", false, v.name)
    		AddLabelView(MainView_HurtRankingView_HurtListView_HurtListCellView, "Hurt", 370, posY, 125, 40, AlignCenter, "Default-24", 24, "ffffffff", false, v.hurtHp)
    		posY = posY + 43
    	end
 	else
        ShowErrorCodeMessage(ec)
    end
end

function SortByHurt(a , b)
	return a.hurtHp > b.hurtHp
end
-- *************************************************
-- turn
-- *************************************************
function OnNormalButtonPressed( self )
	SelectNormal()
	UnSelectHard()
	UnSelectReward()
end

function OnHardButtonPressed( self )
	UnSelectNormal()
	UnSelectReward()
	SelectHard()
end

function OnRewardButtonPressed( self )
	UnSelectNormal()
	UnSelectHard()
	SelectReward()
end

function SelectNormal( ... )
	MainView_PagingTitleView_Normal_selected:setHide(false)
	MainView_PagingTitleView_Normal_unSelected:setHide(true)
	MainView_PagingTitleView_Normal_NormalButton:setTouchEnable(0)
	MainView_PagingView_PagingNormalView:setHide(false)
end

function UnSelectNormal( ... )
	MainView_PagingTitleView_Normal_selected:setHide(true)
	MainView_PagingTitleView_Normal_unSelected:setHide(false)
	MainView_PagingTitleView_Normal_NormalButton:setTouchEnable(1)
	MainView_PagingView_PagingNormalView:setHide(true)
end

function SelectHard( ... )
	MainView_PagingTitleView_Hard_selected:setHide(false)
	MainView_PagingTitleView_Hard_unSelected:setHide(true)
	MainView_PagingTitleView_Hard_HardButton:setTouchEnable(0)
	MainView_PagingView_PagingHardView:setHide(false)
end

function UnSelectHard( ... )
	MainView_PagingTitleView_Hard_selected:setHide(true)
	MainView_PagingTitleView_Hard_unSelected:setHide(false)
	MainView_PagingTitleView_Hard_HardButton:setTouchEnable(1)
	MainView_PagingView_PagingHardView:setHide(true)
end

function SelectReward( ... )
	MainView_PagingTitleView_AllianceGit_selected:setHide(false)
	MainView_PagingTitleView_AllianceGit_unSelected:setHide(true)
	MainView_PagingTitleView_AllianceGit_RewardButton:setTouchEnable(0)
	MainView_PagingView_PagingRewardView:setHide(false)
end

function UnSelectReward( ... )
	MainView_PagingTitleView_AllianceGit_selected:setHide(true)
	MainView_PagingTitleView_AllianceGit_unSelected:setHide(false)
	MainView_PagingTitleView_AllianceGit_RewardButton:setTouchEnable(1)
	MainView_PagingView_PagingRewardView:setHide(true)
end


-- *************************************************
-- Init RuleText
-- *************************************************
function InitializationRuleText()
	RuleText:rtClear()
	local str1 = GetMultiLang("ml_FactionCopyWindow&&rule_1")

	XCLOG("str1.."..str1)

    RuleText:rtAppendText(str1, "Default-24", "24", "FFFC5F40")
    local str2 = "\n\n"..GetMultiLang("ml_FactionCopyWindow&&rule_2").."\n\n"..GetMultiLang("ml_FactionCopyWindow&&rule_3").."\n\n"..GetMultiLang("ml_FactionCopyWindow&&rule_4").."\n\n"
    	..GetMultiLang("ml_FactionCopyWindow&&rule_5").."\n\n"..GetMultiLang("ml_FactionCopyWindow&&rule_6")
    local textHeight = RuleText:rtAppendText(str2, "Default-24", "24", "ffffffff")

    XCLOG("str2.."..str2)

    RuleText:setSize(RuleText:getWidth(),textHeight)
end


-- *************************************************
-- Create guanqia
-- *************************************************
NormalGuanQiaTable = {}
HardGuanQiaTable   = {}

function GetGuanQiaData()
	local normalHuiMuId = 7001
	local normalMission = GetDataFromDataCenterByKey("map_huimu&&"..normalHuiMuId.."&&missions")
	if normalMission == nil then
		normalMission = {}
	end
	local missionsTable = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&petMission")
	if missionsTable == nil then
		missionsTable = {}
	end
	XCLOG("GetGuanQiaData: "..tostring(json4lua_encode(missionsTable)))
	XCLOG("normalMission.."..json4lua_encode(normalMission))
	NormalGuanQiaTable = {}
	for k,v in pairs(normalMission) do
		local missionData = GetDataFromDataCenterByKey("map_guanqia&&"..v)
		local bossIds = GetDataFromDataCenterByKey("map_ziguanqia&&"..missionData.subMissions[1].."&&monsters")
		local aTab = {}
		aTab.id = missionData.id                            --关卡id
		aTab.name = missionData.name                        --关卡名字
		aTab.levelLimit = missionData.requireLevel          --关卡开启帮派限制等级
		aTab.attackLimit = missionData.attackLimit          --关卡攻击次数限制
		aTab.preMission  = missionData.preMission           --关卡前置关卡
		aTab.headId   = missionData.bossId                  --关卡Boss头像id
		aTab.bossId   = bossIds[1] 							--关卡BossId
		aTab.headerMaskType = missionData.headerMaskType    --关卡Boss头像圆圈
		aTab.monsterAttrs = missionData.monsterAttrs[1]     --关卡背景

		if missionsTable[tostring(v)] == nil then

			missionsTable[tostring(v)] = {}
			missionsTable[tostring(v)].count = 0
			missionsTable[tostring(v)].hurtHp = 0
			missionsTable[tostring(v)].status = 0
			missionsTable[tostring(v)].attackTs = 0
			missionsTable[tostring(v)].attacker = 0
		end
		aTab.missionData = missionsTable[tostring(v)]

		table.insert(NormalGuanQiaTable , aTab)

	end
	XCLOG("NormalGuanQiaTable:"..tostring(json4lua_encode(NormalGuanQiaTable)))

	local hardHuiMuId = 7002
	local hardMission = GetDataFromDataCenterByKey("map_huimu&&"..hardHuiMuId.."&&missions")
	if hardMission == nil then
		hardMission = {}
	end
	XCLOG("hardMission.."..tostring(json4lua_encode(hardMission)))
	HardGuanQiaTable = {}
	for k,v in pairs(hardMission) do
		local missionData = GetDataFromDataCenterByKey("map_guanqia&&"..v)
		local bossIds = GetDataFromDataCenterByKey("map_ziguanqia&&"..missionData.subMissions[1].."&&monsters")
		local aTab = {}
		aTab.id = missionData.id                            --关卡id
		aTab.name = missionData.name                        --关卡名字
		aTab.levelLimit = missionData.requireLevel          --关卡开启帮派限制等级
		aTab.attackLimit = missionData.attackLimit          --关卡攻击次数限制
		aTab.preMission  = missionData.preMission           --关卡前置关卡
		aTab.headId   = missionData.bossId                  --关卡Boss头像id
		aTab.bossId   = bossIds[1] 							-- 关卡BossId
		aTab.headerMaskType = missionData.headerMaskType    --关卡Boss头像圆圈
		aTab.monsterAttrs = missionData.monsterAttrs[1]     --关卡背景
		if v == 10022 then
			XCLOG("missionsTable[tostring(v)]:"..tostring(json4lua_encode(missionsTable[tostring(v)])))
		end
		if missionsTable[tostring(v)] == nil then
			missionsTable[tostring(v)] = {}
			missionsTable[tostring(v)].count = 0
			missionsTable[tostring(v)].hurtHp = 0
			missionsTable[tostring(v)].status = 0
			missionsTable[tostring(v)].attackTs = 0
			missionsTable[tostring(v)].attacker = 0
		end
		aTab.missionData = missionsTable[tostring(v)]
		table.insert(HardGuanQiaTable , aTab)
	end
	XCLOG("HardGuanQiaTable:"..json4lua_encode(HardGuanQiaTable))
end

AllianceFactoryCellTable = {}
function CreateGuanQiaListView()
	local posX = 0
	local posY_normal = 0
	local posY_hard = 0
	local curNormalCount = 0
	NormalListView:deleteAllSubView()

	local missionsTable = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&petMission")
	if missionsTable == nil then
		missionsTable = {}
	end

	for k,v in pairs(NormalGuanQiaTable) do
		if missionsTable[tostring(v.preMission)] == nil then
			curNormalCount = 0
		else
			if missionsTable[tostring(v.preMission)].count ~= nil then
				curNormalCount = missionsTable[tostring(v.preMission)].count
			else
				curNormalCount = 0
			end
		end

		if v.preMission == -1 then
			curNormalCount = 1
		end

		local aCell = CreateGuanQiaCell(NormalListView,posX,posY_normal,v , curNormalCount , false)
		AllianceFactoryCellTable[tostring(v.id)] = aCell
		curNormalCount = v.missionData.count
		posY_normal = posY_normal + 320
	end
	NormalListView:setSize(NormalListView:getWidth(),NormalListView:getHeight())

	local curHardCount = 0
	HardListView:deleteAllSubView()
	for k,v in pairs(HardGuanQiaTable) do
		if missionsTable[tostring(v.preMission)] == nil then
			curHardCount = 0
		else
			if missionsTable[tostring(v.preMission)].count ~= nil then
				curHardCount = missionsTable[tostring(v.preMission)].count
			else
				curHardCount = 0
			end
		end

		if v.preMission == -1 then
			curHardCount = 1
		end

		local aCell = CreateGuanQiaCell(HardListView,posX,posY_hard,v , curHardCount , true)
		AllianceFactoryCellTable[tostring(v.id)] = aCell
		curHardCount = v.missionData.count
		posY_hard = posY_hard + 320
	end
	HardListView:setSize(HardListView:getWidth(),HardListView:getHeight())
end

function CreateGuanQiaCell( parentView , posX , posY , data , preMissionPassCount , isHard)
	XCLOG("dataMission..."..json4lua_encode(data))
	XCLOG("monsterAttrs.."..json4lua_encode(data.monsterAttrs))

	local aCellTable = {}
	local baseView = AddView(parentView, "parent", posX , posY , 584, 300, false, false)
	local titleView = AddView(baseView, "title", 0 , 0 , 583, 94, false, false)
	local guanqiaView = AddView(baseView, "guanqia", 0 , 94 , 584, 206, false, false)

	--判断是否解锁
	local isLock = false
	if AllianceLevel >= data.levelLimit then
		--帮派等级足够
		if data.preMission == -1 then
			--无前置关卡
			isLock = false
		else
			--前置关卡
			local preMis = data.preMission
			XCLOG("preMis..."..preMis)
			if preMissionPassCount > 0 then
				isLock = false
			else
				isLock = true
			end
		end
	else
		--帮派等级不足
		isLock = true
	end

	--标题
	AddImageView(titleView, "titleBg", 0, 0, 583, 94, false, false, false, "png/ui/windows/AllianceFactoryCopy/title_bg.png")
	AddLabelView(titleView, "titleName", 15, 25, 125, 42, AlignCenter, "Default-24", 24, "ffffffff", false, data.name)
	local attackRule = AddRichTextView(titleView, "info", 160, 20, 265, 0, true, "Default-20", 20, "ffffffff", false, "" )
	attackRule:rtClear()
	local str = ""
	local guanqiaName = GetDataFromDataCenterByKey("map_guanqia&&"..data.preMission.."&&name")
	if guanqiaName == nil then
		str = GetMultiLang2("ml_FactionCopyWindow&&title_rule_1",1,data.levelLimit)
	else
		str = GetMultiLang2("ml_FactionCopyWindow&&title_rule_2",2,data.levelLimit,guanqiaName)
	end
	local fontColor = "ffffffff"
	if isLock == true then
		fontColor = "FFFC5F40"
	else
		fontColor = "FF58f37c"
	end
	local textHeight = attackRule:rtAppendText(str,"Default-22", 22, fontColor)
	attackRule:setSize(attackRule:getWidth(),textHeight)
	aCellTable.attackRule = attackRule

	AddButtonView( titleView, data.id, 445, 15, 127, 69, "OnShowHurtRankingListPressed", "", 10, nil, false, "", "png/ui/generalButtons/blue_normal_btn.png", "png/ui/generalButtons/blue_normal_btn_on.png" )
	local rankingBtnText = AddLabelView(titleView, "titleName", 445, 15, 127, 69, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_FactionCopyWindow&&hurtRank"))
	rankingBtnText:setTouchEnable(0)
	

	--关卡主干
	local src = ""
	if data.monsterAttrs == 1 then
		src = "png/ui/windows/AllianceFactoryCopy/ma.png"
	elseif data.monsterAttrs == 2 then
		src = "png/ui/windows/AllianceFactoryCopy/he.png"
	elseif data.monsterAttrs == 3 then
		src = "png/ui/windows/AllianceFactoryCopy/lu.png"
	elseif data.monsterAttrs == 4 then
		src = "png/ui/windows/AllianceFactoryCopy/gui.png"
	elseif data.monsterAttrs == 5 then
		src = "png/ui/windows/AllianceFactoryCopy/xuebao.png"
	elseif data.monsterAttrs == 6 then
		src = "png/ui/windows/AllianceFactoryCopy/heiniao.png"
	elseif data.monsterAttrs == 7 then
		src = "png/ui/windows/AllianceFactoryCopy/manniu.png"
	end
	thisGroup:RetainImage(src)
	AddImageView(guanqiaView, "bgImage", 0 , 0 , 584, 206, false, false, false, src, true)

	local attackBtn = AddButtonView(guanqiaView, data.id, 0, 0, 583, 206, "OnAttackButtonPressed", "", 10, nil, false, "", "", "" )
	attackBtn:setDefaultClick(false)
	aCellTable.attackBtn = attackBtn

	local openFactoryGold = GetDataFromDataCenterByKey("global_setting&&openAlliMissionCoin&&value")
	aCellTable.openCostLabel = AddLabelView(guanqiaView, "bossStatus", 200, 85, 50, 37, AlignLeft, "Default-30", 30, "FFFFF43C", false,  GetMultiLang2("ml_FactionCopyWindow&&open_cost",1,openFactoryGold))
	aCellTable.removeLockLabel = AddLabelView(guanqiaView, "bossStatus", 250, 125, 50, 37, AlignLeft, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_FactionCopyWindow&&touchUnLock"))
	aCellTable.removeLockButton = AddButtonView(guanqiaView, data.id, 0, 0, 583, 206, "OnBuyButtonPressed", "", 10, nil, false, "", "", "" )
	aCellTable.removeLockButton:setDefaultClick(false)
			
	

	local bossData = GetDataFromDataCenterByKey("map_guaiwu&&"..data.bossId)
	local bossName = bossData.image
	local bossHeadImg = "png/role/"..bossData.resID.."/portrait/5.png"
	local rollImage = ""
	if data.headerMaskType == 3 then
		rollImage = "png/ui/windows/AllianceFactoryCopy/roll1.png"
	else
		rollImage = "png/ui/windows/AllianceFactoryCopy/roll2.png"
	end

	AddImageView(guanqiaView, "headBg", -10, 33, 153, 153, false, false, false, "png/ui/windows/AllianceFactoryCopy/rollBg.png")
	AddImageView(guanqiaView, "headIcon", -8, 38, 140, 140, false, false, false, bossHeadImg)
	AddImageView(guanqiaView, "headRoll", -20, 10, 171, 189, false, false, false, rollImage)

	aCellTable.cover = AddGroupView(guanqiaView, "cover", -20, 0, 640, 206, "AA000000", "00000000", false, false, false)

	aCellTable.lockImage = AddImageView(guanqiaView, "lock", -2, 50, 130, 127, false, false, false, "png/ui/windows/AllianceFactoryCopy/lock.png")
	aCellTable.lockLabel = AddLabelView(guanqiaView, "weikaiqi", 450, 145, 50, 37, AlignLeft, "Default-30", 30, "ffffffff", false, GetMultiLang("ml_FactionCopyWindow&&notOpen"))

	--AddImageView(guanqiaView, "moji", 10, 145, 135, 37, false, false, false, "png/ui/windows/AllianceFactoryCopy/boss_name_moji.png")
	--AddLabelView(guanqiaView, "bossName", 25, 145, 135, 37, AlignLeft, "Default-24", 24, "ffffffff", false, bossName)
	AddButtonView(guanqiaView, data.bossId, -10, 33, 153, 153, "OnBossInfoButtonPressed", "", 10, nil, false, "", "", "" )

	local bloodAllNum = bossData.hp
	local bloodPercent = 100
	XCLOG("data.missionData.hurtHp:"..tostring(data.missionData.hurtHp).." bloodAllNum:"..tostring(bloodAllNum))
	if data.missionData.hurtHp >= bloodAllNum then
		XCLOG("bloodAllNum 00000")
		bloodPercent = 0
	else
		XCLOG("bloodAllNum 11111")
		bloodPercent = math.floor((bloodAllNum - data.missionData.hurtHp)/bloodAllNum * 100) 
	end
	XCLOG("bloodAllNum bloodPercent:"..tostring(bloodPercent))
	aCellTable.leaveBloodLabel = AddLabelView(guanqiaView, "leaveBlood", 330, 165, 100, 27, AlignLeft, "Default-22", 22, "ffffffff", false,  GetMultiLang2("ml_FactionCopyWindow&&boss_blood",1,bloodPercent))
	aCellTable.passImage = AddImageView(guanqiaView, "pass", 410, 30, 144, 116, false, false, false, "png/ui/windows/AllianceFactoryCopy/pass.png")

	--玩家正在攻击
	aCellTable.attackView = AddView(guanqiaView, "attackUser", 182 , 33 , 330, 120, false, false)
	aCellTable.attackerIcon = AddImageView(aCellTable.attackView , "headRoll", 5, 5, 92, 92, false, false, false, "")
	AddImageView(aCellTable.attackView , "headRoll", 0, 0, 102, 102, false, false, false, "png/ui/windows/AllianceFactoryCopy/frame_orange.png")
	aCellTable.attackerName = AddLabelView(aCellTable.attackView , "bossStatus", 0, 100, 102, 30, AlignCenter, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_FactionCopyWindow&&touchUnLock"))
	AddImageView(aCellTable.attackView , "headRoll", 72, 50, 249, 31, false, false, false, "png/ui/windows/AllianceFactoryCopy/boss_fight_tip.png")
	AddLabelView(aCellTable.attackView , "bossStatus", 102, 50, 249, 31, AlignLeft, "Default-22", 22, "ffffffff", false, GetMultiLang("ml_FactionCopyWindow&&fightingBoss"))
	


	--至尊副本
	if isHard == false then
		aCellTable.openCostLabel:setHide(true)
		aCellTable.removeLockLabel:setHide(true)
		aCellTable.removeLockButton:setHide(true)
	else
		if (data.missionData.status == 1) or (data.missionData.status == 2) then
			aCellTable.openCostLabel:setHide(true)
			aCellTable.removeLockLabel:setHide(true)
			aCellTable.removeLockButton:setHide(true)
		elseif data.missionData.status == 0 then
			aCellTable.openCostLabel:setHide(false)
			aCellTable.removeLockLabel:setHide(false)
			aCellTable.removeLockButton:setHide(false)
		end
	end

	--是否锁住
	if isLock == true then
		aCellTable.cover:setHide(false)             
		aCellTable.lockImage:setHide(false)
		aCellTable.lockLabel:setHide(false)
		aCellTable.leaveBloodLabel:setHide(true)
		aCellTable.attackBtn:setHide(true)
		aCellTable.removeLockLabel:setHide(true)
		aCellTable.removeLockButton:setHide(true)
		aCellTable.attackView:setHide(true)
	else
		aCellTable.cover:setHide(true)
		aCellTable.lockImage:setHide(true)
		aCellTable.lockLabel:setHide(true)
		aCellTable.leaveBloodLabel:setHide(false)
		aCellTable.attackBtn:setHide(false)
	end

	--是否已死亡
	if data.missionData.status == 2 then
		aCellTable.passImage:setHide(false)
		aCellTable.attackBtn:setHide(true)
		aCellTable.attackView:setHide(true)
	else
		aCellTable.passImage:setHide(true)
		--是否有人在战斗
		local currentTime = DataCenterGetServerTime()
		local deltaTime = GetDataFromDataCenterByKey("global_setting&&petMissionTimeLimit&&value")
		local attackBeginTime = data.missionData.attackTs
		if data.missionData.attacker > 0 and (currentTime - attackBeginTime) < deltaTime then
			aCellTable.attackView:setHide(false)
			local heroName = GetDataFromDataCenterByKey("card_base&&"..data.missionData.currLeader.."&&resID2")
			local ImageSrc = "png/role/" .. RoleResIDFilter(heroName) .. "/portrait/" .. "3.png"
			thisGroup:RetainImage(ImageSrc)
			aCellTable.attackerIcon:setImage(ImageSrc)
			aCellTable.attackerName:setText(data.missionData.attackerName)
			aCellTable.attackBtn:setHide(true)

			local aTab = {}
			aTab.attackView = aCellTable.attackView
			aTab.attackBtn = aCellTable.attackBtn
			aTab.deltaTime = currentTime - attackBeginTime
			table.insert(AttackForLeaveTimeTable,aTab)

		else
			aCellTable.attackView:setHide(true)
			aCellTable.attackBtn:setHide(false)
		end
	end

	
	return aCellTable
end

--剩余时间
AttackForLeaveTimeTable = {}
function RunTimeData()
	for k,v in pairs(AttackForLeaveTimeTable) do
		if v.deltaTime < AttackTime then
			v.deltaTime = v.deltaTime + 1
		else
			table.remove(AttackForLeaveTimeTable,k)
		end
	end

	XCLOG("RunTimeData  BeginTime:" .. tostring(BeginTime) .. " CurrentTime:" .. tostring(CurrentTime) .. " EndTime:" .. tostring(EndTime))
	local time = 0
	if (CurrentTime > BeginTime) and (CurrentTime < EndTime) then
		for k,v in pairs(AllianceGitTable) do
			v.yikoujiaButton:setHide(true)
			v.jingpaiButton:setHide(true)
			v.timeLabel:setHide(GetMultiLang("ml_AllianceShopWindow&&jiesuanzhong"))
			time = 0
		end
	else
		if CurrentTime < BeginTime then
			time = BeginTime - CurrentTime
		end
		if CurrentTime > EndTime then
			time = 24 * 3600 - (CurrentTime - BeginTime)
		end
		
		for k,v in pairs(AllianceGitTable) do
			v.yikoujiaButton:setHide(false)
			v.jingpaiButton:setHide(false)
			v.timeLabel:setText(GetMultiLang("ml_AllianceShopWindow&&leaveTime")..FormatDuration(math.floor(time)))
		end		
	end
	CurrentTime = CurrentTime + 1
end


function OnBossInfoButtonPressed( self )
	local tag = self:getTag()
	MainView_BossInfoView:setHide(false)
	XCLOG("ok in OnBossInfoButtonPressed .. tag:" .. tostring(tag))
	
	local bossData = GetDataFromDataCenterByKey("map_guaiwu&&"..tag)
	
	BossMessageNameLabel:setText(GetMultiLang("ml_FactionCopyWindow&&bossName"))
	local bossAiData = GetDataFromDataCenterByKey("bossAI&&"..tag)
	
	local attackType = bossAiData.attackmethods
	BossMessageAttackType:setText(attackType)
	BossMessageAttackSpecial:rtClear()

	local attackSpecial =GetMultiLang("ml_FactionCopyWindow&&special")..bossAiData.characteristic
	XCLOG("attackSpecial..."..attackSpecial)
	BossMessageAttackSpecial:rtAppendText(attackSpecial,"Default-22",22,"ffffffff")
	BossMessageAttackSpecial:setHide(false)

	local skillTable = GetDataFromDataCenterByKey("bossAI&&"..bossData.id.."&&petSkillTable")

	local str1 = skillTable[1]
	if str1 ~= nil then
		str1 = GetMultiLang("ml_GeneralLang&&"..str1)
	else
		str1 = ""
	end
	BossMessageSkill1:setText(GetMultiLang("ml_FactionCopyWindow&&skill1")..str1)

	local str2 = skillTable[2]
	if str2 == nil then
		str2 = ""
	else
		str2 = GetMultiLang("ml_GeneralLang&&"..str2)
	end
	BossMessageSkill2:setText(GetMultiLang("ml_FactionCopyWindow&&skill2")..str2)

	local str3 = skillTable[3]
	if str3 == nil then
		str3 = ""
	else
		str3 = GetMultiLang("ml_GeneralLang&&"..str3)
	end
	BossMessageSkill3:setText(GetMultiLang("ml_FactionCopyWindow&&skill3")..str3)

	local str4 = skillTable[4]
	
	if str4 ~= nil then
		str4 = GetMultiLang("ml_GeneralLang&&"..str4)
	else
		str4 = ""
	end
	BossMessageSkill4:setText(GetMultiLang("ml_FactionCopyWindow&&skill4")..str4)

	local str5 = skillTable[5]
	if str5 == nil then
		str5 = ""
	else
		str5 = GetMultiLang("ml_GeneralLang&&"..str5)
	end
	BossMessageSkill5:setText(GetMultiLang("ml_FactionCopyWindow&&skill5")..str5)
	
	local dropTable = GetDataFromDataCenterByKey("map_guaiwu&&"..tag.."&&rareDropItem")
	local posx = 14
	local posy = 10
	local index = 1
	for i=1,12 do
		if index > 6 then
			posy = posy + 85
			posx = 14
			index = 1
		end
		AddImageView(BossMessageRewardsList, "icon", posx, posy, 72, 72, false, false, false, "png/ui/windows/MythicalAnimalsWindow/add_frame.png")
		if dropTable[i] ~= nil then
			local img = GetItemImageByID(dropTable[i])
			AddImageView(BossMessageRewardsList, "icon", posx+1, posy+1, 70, 70, false, false, false, img)
			local btn = AddButtonView(BossMessageRewardsList, dropTable[i], posx, posy, 72, 72, "OnItemTipsShow", "", 10, nil, false, "", "", "" ,1)
		end

		posx = posx + 85
		index = index + 1
	end

	-- BossMessageRewardsList
	BossMessageParticalView:deleteAllSubView()
	local bgPartical = BossMessageParticalView:addControl("ParticleView")
    bgPartical:setTag("pv")
    bgPartical:setPosition(105, 202)
    bgPartical:setParticleAciton("SS-daijibeijing-1")
    bgPartical:setParticleLoop(-1)

    if PetInfoRole ~= nil then
    	DeleteRole(BossMessageRoleStandView, PetInfoRole)
    	PetInfoRole = nil
    end

	BossMessageRoleStandView:deleteAllSubView()
	local resId = GetDataFromDataCenterByKey("map_guaiwu&&"..tag.."&&resID")
	PetInfoRole = CreateRoleView(BossMessageRoleStandView , RoleResIDFilter(resId) ,"roleStand2" , false)
    PetInfoRole.MainView:setHide(false)
    RoleStandOnXY(PetInfoRole, 105, 180)
    ShowRoleAction(PetInfoRole, kActionIDStandBy)
    PlayRoleAction(PetInfoRole, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end
PetInfoRole = nil


function OnItemTipsShow( self )
	local itemId = self:getTag()
	local iconURL = GetItemImageByID(itemId)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	ShowToolTip( MainView, self, iconURL, name, des, nil, nil, nil , itemId )
end

function RoleStandOnXY(RoleInstance, X, Y)
    local standY = Y - RoleInstance.FootPosY
    RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end

SelectOpenMapId = nil
function OnBuyButtonPressed( self )
	local tag = self:getTag()
	SelectOpenMapId = tag
	XCLOG("ok in OnBuyButtonPressed SelectOpenMapId...."..SelectOpenMapId)
	local huiMu = GetDataFromDataCenterByKey("map_guanqia&&"..tag.."&&HuiMuID")
	--判断至尊副本
	if tostring(huiMu) == "7002" then
		local vipLevel = DataCenterVipExp2Level( GetDataFromDataCenterByKey("UserArchive&&player_info&&vipPoint") )
    	local limitVipLevel = GetGlobalSettingsValueByKey("openAlliMissionVip")
    	if vipLevel < limitVipLevel then
    		ShowMessage(MainView, "hint", nil, GetMultiLang2("ml_FactionCopyWindow&&vipToUnchain",1,limitVipLevel),nil,nil, nil,nil,false )
    		return
    	end
	end 
	local cost = GetDataFromDataCenterByKey("global_setting&&openAlliMissionCoin&&value")
	local name = GetDataFromDataCenterByKey("map_guanqia&&"..tag.."&&name")
	--local str = "确定开启关卡"..name.."，将花费"..cost.."元宝。".."并且从BOSS掉落中随机抽取一样东西作为奖励。"
	local str = GetMultiLang2("ml_FactionCopyWindow&&openToReward",2,name,cost)
	ShowMessage(MainView, "hint", nil, str,nil,nil, GoToSelectItemView,nil,true )
end

function GoToSelectItemView()
	local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
	local cost = GetDataFromDataCenterByKey("global_setting&&openAlliMissionCoin&&value")
	if userCoin >= cost then
		local requestData = {}
	    requestData[1] = "Alliance.openAdvPetMission"
	    requestData[2] = {SelectOpenMapId}
	    local requestDataJsonStr = json4lua_encode( requestData )
	    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
	    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnopenAdvPetMissionCallBack", 1)
 	else
        ShowMessage(ChatingView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, onGoToSupplement, nil )
        return
    end 
end

function onGoToSupplement( self )
    ShowWindowByName("RechargeWindow", true)
end

RewardData = {}
function OnopenAdvPetMissionCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str...."..str)
    if ec == 0 then
    	RewardData = json4lua_decode(str)
    	AllianceFactoryCellTable[SelectOpenMapId].openCostLabel:setHide(true)
    	AllianceFactoryCellTable[SelectOpenMapId].removeLockLabel:setHide(true)
		AllianceFactoryCellTable[SelectOpenMapId].removeLockButton:setHide(true)
    	MainView_SelectRewardView:setHide(false)

    	MainView_SelectRewardView_SelectItemView_buttonBg1:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label1:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg2:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label2:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg3:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label3:setHide(true)
		MainView_SelectRewardView_CloseButton2:setHide(true)
	else
        ShowErrorCodeMessage(ec)
    end
end

function OnHideSelectItemView( self )
	MainView_SelectRewardView:setHide(true)
end


-- **********
--   战斗
-- **********
CurrentTaskId = ""
function OnAttackButtonPressed( self )
	local tag = self:getTag()
	CurrentTaskId = tag
	XCLOG("Tag..."..tag)

	local huiMu = GetDataFromDataCenterByKey("map_guanqia&&"..tag.."&&HuiMuID")
	--判断至尊副本
	if tostring(huiMu) == "7002" then
    	local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliAdvMissionCount")
    	if dailyCount == nil then
    		dailyCount = 0
    	end
		if dailyCount >= AllAdvAttackCount then
			ShowMessage(MainView, "hint", nil, GetMultiLang("ml_FactionCopyWindow&&hardTimeOver"),nil,nil, nil,nil,false )
			return
		end
	elseif tostring(huiMu) == "7001" then
		local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliMissionCount")
		if dailyCount == nil then
			dailyCount = 0
		end

		if dailyCount >= AllAttackCount then
			ShowMessage(MainView, "hint", nil,  GetMultiLang("ml_FactionCopyWindow&&normalTimeOver"),nil,nil, nil,nil,false )
			return
		end
	end 
	
	

	local itemData = GetDataFromDataCenterByKey("UserArchive&&user_item")
	--判断背包
	local itemCount = 0
	for k,v in pairs(itemData) do
		itemCount = itemCount + 1
	end

	if itemCount >= GetCardCapacity() then
		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_FactionCopyWindow&&bagLittle"),nil,nil, GoToBagWindow,nil,false )
	else
		sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)	--盖在最上面的遮罩，防止误点
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( thisGroup:getID() )
	    bos:writeInt(EVENT_SHOW_BLACK_SCREEN_COMPLETE)
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SHOW_BLACK_SCREEN, bis ,"BlackScreen", true)

		local requestData = {}
	    requestData[1] = "Alliance.startPetMission"
	    requestData[2] = {self:getTag()}
	    CurrentSelectskinId = tonumber(self:getTag())
	    local requestDataJsonStr = json4lua_encode( requestData )
	    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
	    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnstartPetMissionCallBack", 1)
	end
end

function OnstartPetMissionCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
    	local callBackData = json4lua_decode(str)
    	if callBackData.flag == 1 then
    		local heroName = GetDataFromDataCenterByKey("card_base&&"..callBackData.currLeader.."&&resID2")
			local ImageSrc = "png/role/" .. RoleResIDFilter(heroName) .. "/portrait/" .. "3.png"
    		AllianceFactoryCellTable[CurrentTaskId].attackView:setHide(false)
    		local returnTable = json4lua_decode(str)
    		AllianceFactoryCellTable[CurrentTaskId].attackerIcon:setImage(ImageSrc)
    		AllianceFactoryCellTable[CurrentTaskId].attackerName:setText(callBackData.attackerName)
    		AllianceFactoryCellTable[CurrentTaskId].attackBtn:setHide(true)

    		local currentTime = DataCenterGetServerTime()
    		local aTab = {}
			aTab.attackView = AllianceFactoryCellTable[CurrentTaskId].attackView
			aTab.attackBtn = AllianceFactoryCellTable[CurrentTaskId].attackBtn
			aTab.deltaTime = currentTime - callBackData.attackTs
			table.insert(AttackForLeaveTimeTable,aTab)

    		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_FactionCopyWindow&&waitToFightingBoss"),nil,nil, nil,nil,false )
    		return
    	end

    	if callBackData.flag == 2 then
    		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_FactionCopyWindow&&bossIsDead"),nil,nil, nil,nil,false )
    		return
    	end

        --将数据传给战斗模块
        local data = json4lua_decode(str)
		local bos2 = ByteArrayOutputStream()
		bos2:writeUTF8( CurrentTaskId )     
		bos2:writeUTF8( "0" )               --选中好友id ，帮派战无好友
		bos2:writeUTF8( json4lua_encode(data.monsters) )               --怪物及掉落数据
		bos2:writeBool( false )           
		bos2:writeInt( 0 )                  --当前队伍Id
		bos2:writeBool( false )
		bos2:writeUTF8( "0" )
		bos2:writeInt( json4lua_encode(data.hurtHp) )

		local bis2 = OutputStreamToInputStream( bos2 )
		sendEvent( EVENT_SETUP_ALLIANCE_BATTLE_INFO, bis2, "BattleMainFrame")

		--隐藏UIMainView上的当前面板
		sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
		--更新次数
		local huiMuId = GetDataFromDataCenterByKey("map_guanqia&&"..CurrentTaskId.."&&HuiMuID")
		if tostring(huiMuId) == "7001" then
			local count = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliMissionCount")
			if count == nil then
				count = 0
			end
			DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&alliMissionCount", json4lua_encode(1 + count))
		elseif tostring(huiMuId) == "7002" then
			local count = GetDataFromDataCenterByKey("UserArchive&&daily_count&&alliAdvMissionCount")
			if count == nil then
				count = 0
			end
			DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&alliAdvMissionCount", json4lua_encode(1 + count))
		end
		
		
    else
        ShowErrorCodeMessage(ec)
    end
end

--计算背包格子数量
function GetCardCapacity()
	local json = DataCenterGetUserArchiveObjectString("global_setting&&bagCapacity")
	XCLOG( "cardBoxCapacity is " .. json )
	local capacityCount = 0
	if json~=nil then
		local cardBoxCapacity = json4lua_decode( json )
		json = DataCenterGetUserArchiveObjectString("global_setting&&bagAddNumPreLevel")
		XCLOG( "cardBoxAddNumPreLevel is " .. json )
		if json~=nil then
			local cardBoxAddNumPreLevel = json4lua_decode( json )
			local cardBoxLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&bagLevel")
		    capacityCount = cardBoxCapacity.value + cardBoxLevel * cardBoxAddNumPreLevel.value
		end
	end
	XCLOG( "cardBoxCapacity is " .. capacityCount )
	return capacityCount
end


function GoToBagWindow()
	OpenWindow( "BagWindow", false )
end

function OnSelectItemButtonPressed( self )
	local tag = self:getTag()
	XCLOG("tag..."..tag)
	if RewardData == nil or RewardData == {} then
		return
	end
	local img = GetItemImageByID(RewardData.itemId)
	thisGroup:RetainImage(img)
	if tag == "1" then
		MainView_SelectRewardView_SelectItemView_buttonBg1:setImage(img)
		MainView_SelectRewardView_SelectItemView_Label1:setHide(false)
		MainView_SelectRewardView_SelectItemView_Label1:setText(RewardData.count)
		MainView_SelectRewardView_SelectItemView_buttonBg2:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label2:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg3:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label3:setHide(true)
	elseif tag == "2" then
		MainView_SelectRewardView_SelectItemView_buttonBg1:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label1:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg2:setImage(img)
		MainView_SelectRewardView_SelectItemView_Label2:setHide(false)
		MainView_SelectRewardView_SelectItemView_Label2:setText(RewardData.count)
		MainView_SelectRewardView_SelectItemView_buttonBg3:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label3:setHide(true)
	elseif tag == "3" then
		MainView_SelectRewardView_SelectItemView_buttonBg1:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label1:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg2:setImage("png/ui/windows/AllianceFactoryCopy/ZhiZun_bg.png")
		MainView_SelectRewardView_SelectItemView_Label2:setHide(true)
		MainView_SelectRewardView_SelectItemView_buttonBg3:setImage(img)
		MainView_SelectRewardView_SelectItemView_Label3:setHide(false)
		MainView_SelectRewardView_SelectItemView_Label3:setText(RewardData.count)
	end
	MainView_SelectRewardView_CloseButton2:setHide(false)
end


-- *************************************************
-- 帮派帮库
-- *************************************************
function FlushAlliancePercent()
	local petPoint = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&petPoint")
	if petPoint == nil then
		petPoint = 0
	end
	MainView_PagingView_PagingRewardView_RewardTitleView_DetailBossCoin:setText(GetMultiLang("ml_AllianceShopWindow&&currentPetPoint")..petPoint)
end

function SetAllianceGitInfo()
	
	MainView_PagingView_PagingRewardView_RewardTitleView_AllianceGitInfo:rtClear()
	local str = GetMultiLang("ml_AllianceShopWindow&&small_tip").."\n"..GetMultiLang("ml_AllianceShopWindow&&alliance_git_info")
	XCLOG("str....."..str)
	local rtHeight = MainView_PagingView_PagingRewardView_RewardTitleView_AllianceGitInfo:rtAppendText(str,FONT_TYPE,FONT_SIZE,"ff18dbd7")
	MainView_PagingView_PagingRewardView_RewardTitleView_AllianceGitInfo:setSize(MainView_PagingView_PagingRewardView_RewardTitleView_AllianceGitInfo:getWidth(),rtHeight)
end

function GetGitData()
	local aTable = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&inventory")
	
	table.sort(ObjectToArray(aTable) , SortFunByAmount) 
	return aTable
end

AllianceGitTable = {}
function CreateAllianceGit(gitData)
	local shopGit = MainView_PagingView_PagingRewardView_RewardListView_RewardList
	
	local count = 1
	local posy = 0
	if gitData == nil  then
		gitData = {}
	end
	shopGit:deleteAllSubView()
	AllianceGitTable = {}
	for k,v in pairs(gitData) do
		local aTab = {}
		--XCLOG("gitData..."..json4lua_encode(gitData))
		XCLOG("gitData..."..#gitData)
		XCLOG("item data ..." .. tostring(json4lua_encode(v)))
		local baseView = AddView(shopGit, "parentView", 0, posy, 592, 156, false, false)
		aTab.bv = baseView
		AddImageView(baseView, "bgImage", 0, 0, 592, 156, false, false, false, "png/ui/windows/AllianceShopWindow/sell_cell_bg.png")
		AddImageView(baseView, "textImage", 240, 15, 300, 73, false, false, false, "png/ui/windows/AllianceShopWindow/sell_bottom_bg.png")

		AddImageView(baseView, "textImage", 265, 98, 118, 48, false, false, false, "png/ui/generalButtons/button_gray.png")
		aTab.yikoujiaButton = AddButtonView(baseView, v.id, 265, 98, 118, 48, "OnYiKouJiaButtonPressed", nil, nil, nil, false, "","png/ui/generalButtons/button_green.png", "png/ui/generalButtons/button_gray.png")
		local onePrize = AddLabelView(baseView, "count", 265, 98, 118, 48, AlignCenter, "Default-24", 24, "ffffffff", false,GetMultiLang("ml_AllianceShopWindow&&yikoujia"))
		aTab.yikoujiaButton:setDefaultClick(false)
		onePrize:setTouchEnable(0)
		
		AddImageView(baseView, "textImage", 415, 98, 118, 48, false, false, false, "png/ui/generalButtons/button_gray.png")
		aTab.jingpaiButton = AddButtonView(baseView, v.id, 415, 98, 118, 48, "OnJingPaiButtonPressed", nil, nil, nil, false, "","png/ui/generalButtons/button_blue.png", "png/ui/generalButtons/button_gray.png")
		aTab.jingpaiButton:setDefaultClick(false)
		local prize = AddLabelView(baseView, "count", 415, 98, 118, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&jingpai"))
		prize:setTouchEnable(0)

		AddImageView(baseView, "mojiBg", 100, 35, 158, 35, false, false, false, "png/ui/windows/AllianceShopWindow/name_moji.png")

		local itemName = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&name")
		local color = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&color")
		local fontColor = "ffffffff"
		if color == 1 then
			fontColor = "FF58f37c"
		elseif color == 2 then
			fontColor = "FF3C78FF"
		elseif color == 3 then
			fontColor = "FFCD58F9"
		elseif color == 4 then
			fontColor = "FFDE6B26"
		end

		AddLabelView(baseView, "itemName", 100, 35, 158, 35, AlignLeft, "Default-20", 20, fontColor, false, itemName)

		AddImageView(baseView, "iconBg", 20, 25, 72, 72, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
		local iconSrc = GetItemImageByID(v.itemId)
		AddImageView(baseView, "icon", 20, 25, 72, 72, false, false, false, iconSrc)
		AddLabelView(baseView, "itemName", 20, 75, 72, 20, AlignRight, "Default-20", 20, "ffffffff", false, v.count)
		local tipButton = AddButtonView(baseView, v.itemId, 20, 25, 72, 72, "OnSellItemTipButtonPress", nil, nil, nil, false, "","", "",1)
		tipButton:setDefaultClick(false)

		-- local text = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&desc1")
		-- AddRichTextView(baseView, "itemInfo", 100, 50, 138, 50, true, "Default-20", 20, "ffffffff", false, text)

	    aTab.timeLabel = AddLabelView(baseView, "timeLabel", 15, 120, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, "")

		local bidderName = ""
		if v.bidderName ~= nil then
			bidderName = v.bidderName
		else
			bidderName = GetMultiLang("ml_AllianceShopWindow&&none")
		end
		local yiKouJia = GetDataFromDataCenterByKey("alliance_shopah&&"..v.itemId.."&&price")
		local diJia = 0
		XCLOG("ok in CreateAllianceGitCreateAllianceGitCreateAllianceGit v.itemId:"..tostring(v.itemId))
		if v.amount == 0 then
			diJia = GetDataFromDataCenterByKey("alliance_shopah&&"..v.itemId.."&&basePrice") * v.count
		else
			diJia = v.amount
		end
		AddLabelView(baseView, "maxPrizePlayer", 258, 25, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&currentMaxPrice")..bidderName)
		AddLabelView(baseView, "yiKouJiaLabel", 258, 55, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&yikoujia")..(yiKouJia*v.count))
		AddLabelView(baseView, "jingPaiJiaLabel", 408, 55, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&jingpaijia")..diJia)

		posy = posy + 156
		count = count + 1
		table.insert(AllianceGitTable,aTab)
	end

	if count < 5 then
		for i=count,5 do
			local baseView = AddView(shopGit, "parentView", 0, posy, 592, 156, false, false)
			AddImageView(baseView, "bgImage", 0, 0, 592, 156, false, false, false, "png/ui/windows/AllianceShopWindow/sell_cell_bg.png")
			AddImageView(baseView, "textImage",240, 15, 300, 73, false, false, false, "png/ui/windows/AllianceShopWindow/sell_bottom_bg.png")
			AddImageView(baseView, "textImage", 250, 98, 118, 48, false, false, false, "png/ui/generalButtons/button_gray.png")
			local onePrize = AddLabelView(baseView, "count", 250, 98, 118, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&yikoujia"))
			onePrize:setTouchEnable(0)
			AddImageView(baseView, "textImage", 400, 98, 118, 48, false, false, false, "png/ui/generalButtons/button_gray.png")
			local prize = AddLabelView(baseView, "count", 400, 98, 118, 48, AlignCenter, "Default-24", 24, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&jingpai"))
			prize:setTouchEnable(0)

			AddImageView(baseView, "mojiBg", 100, 20, 158, 35, false, false, false, "png/ui/windows/AllianceShopWindow/name_moji.png")
			AddImageView(baseView, "iconBg", 20, 25, 72, 72, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
			AddLabelView(baseView, "timeLabel", 15, 120, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&jingjiaLeaveTime"))

			AddLabelView(baseView, "maxPrizePlayer", 258, 25, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false,GetMultiLang("ml_AllianceShopWindow&&noneMaxPrice"))
			AddLabelView(baseView, "yiKouJiaLabel", 258, 55, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&yikoujia"))
			AddLabelView(baseView, "jingPaiJiaLabel", 408, 55, 100, 20, AlignLeft, "Default-20", 20, "ffffffff", false, GetMultiLang("ml_AllianceShopWindow&&jingpaijia"))
			posy = posy + 156	
		end
	end
	shopGit:setSize(shopGit:getWidth(),shopGit:getHeight())
end

function OnSellItemTipButtonPress( self )
	local tag = self:getTag()
	XCLOG("ok in OnSellItemTipButtonPress tag....."..tag)
	local iconURL = GetItemImageByID(tag)
	local name = GetDataFromDataCenterByKey("item_base&&"..tag.."&&name")
	local des = GetDataFromDataCenterByKey("item_base&&"..tag.."&&desc1")
	ShowToolTip( MainView, self, iconURL, name, des, nil, nil, nil , tag )
end

ChangPetPoint = 0
function OnYiKouJiaButtonPressed( self )
	self:setTouchEnable(0)
	local tag = self:getTag()
	XCLOG("ok in OnYiKouJiaButtonPressed tag..."..tag)
	GetDataFromDataCenterByKey("UserArchive&&alliance_info&&inventory")

	local yikoujiaData = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&inventory&&"..tag)

	local yikoujia = yikoujiaData.count * GetDataFromDataCenterByKey("alliance_shopah&&"..yikoujiaData.itemId.."&&price")
	local userPoint = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&petPoint")
	if userPoint == nil then
		userPoint = 0
	end
	
	if yikoujia > userPoint then
		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&petPointLittle"), nil, nil, nil, nil )
		return
	end
	
	ChangPetPoint = yikoujia
	local requestData = {}
    requestData[1] = "Alliance.buyInventoryItem"
    requestData[2] ={tag , yikoujia}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnYiKouJiaButtonCallBack", 1)
end

function OnYiKouJiaButtonCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    local buyData = json4lua_decode(str)
    if ec == 0 then
    	if buyData.flag == 0 then
    		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&jingpaiSuccess"), nil, nil, onGoToFlushAllianceData, nil,false )
    		local petPoint = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&petPoint")
    		DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance&&petPoint",json4lua_encode(petPoint - ChangPetPoint))
    		ChangPetPoint = 0
    		MainView_CheckAuctionNumView:setHide(true)
    	elseif buyData.flag == 1 then 
    		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&itemBuy"), nil, nil, onGoToFlushAllianceData, nil )
    		MainView_CheckAuctionNumView:setHide(true)
    	elseif buyData.flag == 2 then
    		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&morePetPoint"), nil, nil, onGoToFlushAllianceData, nil )
    	end
	else
        ShowErrorCodeMessage(ec)
    end
end

CurrentSelectItem = nil
function OnJingPaiButtonPressed( self )
	local tag = self:getTag()
	XCLOG("ok in OnJingPaiButtonPressed tag..."..tag)
	CurrentSelectItem = tag
	SetSelectBossPoint(tag)
end

function SetSelectBossPoint( point )
	
	local data = GetDataFromDataCenterByKey("UserArchive&&alliance_info&&inventory&&"..point)
	local allPoint = GetDataFromDataCenterByKey("alliance_shopah&&"..data.itemId.."&&price") * data.count
	if data.amount >= allPoint then
		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&jingpaiMax"), nil, nil, nil, nil )
	else
		MainView_CheckAuctionNumView:setHide(false)
		BossCurItemMaxNum = allPoint
		BossCurItemMinNum = 0
		BossCurItemCurrentNum = allPoint
		BossMaxPoint:setText(GetMultiLang("ml_AllianceShopWindow&&max")..BossCurItemMaxNum)
		if data.amount == 0 then
			BossCurItemMinNum = GetDataFromDataCenterByKey("alliance_shopah&&"..data.itemId.."&&basePrice") * data.count
		else
			BossCurItemMinNum = data.amount + 1
		end
		BossMinPoint:setText(GetMultiLang("ml_AllianceShopWindow&&min")..BossCurItemMinNum)
		BossCurrentPoint:setText(GetMultiLang("ml_AllianceShopWindow&&chujia")..BossCurItemCurrentNum)
		UpdateBossPointValue(BossSlideStripMaxX)
	end
end

function GetSelectBosspoint()
	BossSlideStripL = MainView_CheckAuctionNumView_SlideStripL
	BossSlideBgR = MainView_CheckAuctionNumView_SlideBgR
	BossSlideItem = MainView_CheckAuctionNumView_SlideItem
	BossSlideStripC = MainView_CheckAuctionNumView_SlideStripC
	BossMinPoint = MainView_CheckAuctionNumView_MinCostNum
	BossMaxPoint = MainView_CheckAuctionNumView_MaxCostNum
	BossCurrentPoint = MainView_CheckAuctionNumView_CostNum
end

function SliderDataInit()
    BossSlideStripMinX = BossSlideStripL:getX() + BossSlideStripL:getWidth()
    BossSlideStripMaxX = BossSlideBgR:getX() + BossSlideBgR:getWidth() - BossSlideItem:getWidth()
    BossSlideStripTotalLen = BossSlideStripMaxX - BossSlideStripMinX

    BossSlideStripCX = BossSlideStripC:getX()
    BossSlideStripCW = BossSlideStripC:getWidth()
    BossSlideStripCH = BossSlideStripC:getHeight()
    BossSlideItemW = BossSlideItem:getWidth()
    BossSlideItemX = BossSlideItem:getX()
end

function OnBossPointValueSlider( button, value, startX )
	XCLOG("startX.."..startX)
	startX = startX

    if (startX <= BossSlideItemX-640 or startX >= (BossSlideItemX + BossSlideItemW) + 640) then
        return
    end

    local tmpValue = BossSlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end


    if tmpValue2 < BossSlideStripMinX + 45 then
        tmpValue2 = BossSlideStripMinX + 45

    elseif tmpValue2 > BossSlideStripMaxX + 45 then
        tmpValue2 = BossSlideStripMaxX + 45
    end

    UpdateBossPointValue(tmpValue2 - 45)
end

function UpdateBossPointValue( value )
	XCLOG("value....."..tostring(value))
	BossSlideItem:setX(value)
    BossSlideStripC:setSize(value - BossSlideStripCX, BossSlideStripCH)

    local curW = value - BossSlideStripCX
    BossCurItemCurrentNum = math.floor(curW / BossSlideStripTotalLen * (BossCurItemMaxNum - BossCurItemMinNum))+BossCurItemMinNum
    BossCurrentPoint:setText(GetMultiLang("ml_AllianceShopWindow&&chujia")..BossCurItemCurrentNum)
    BossSlideItemX = value
end

function OnAddButtonPress( self )
	if BossCurItemCurrentNum >= BossCurItemMaxNum then
		ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&maxed"),1.5)
		return
	end

	BossCurItemCurrentNum = BossCurItemCurrentNum + 1
	
	UpdateBossPointCount(BossCurItemCurrentNum)
end

function OnJianButtonPress( self )
	if BossCurItemCurrentNum <= BossCurItemMinNum then
		ShowFloatMessage(GetMultiLang("ml_AllianceShopWindow&&mined"),1.5)
		return
	end
	BossCurItemCurrentNum = BossCurItemCurrentNum - 1
	UpdateBossPointCount(BossCurItemCurrentNum)
end

function UpdateBossPointCount( value )
	BossSlideItem:setX(BossSlideStripTotalLen/(BossCurItemMaxNum - BossCurItemMinNum) * value + BossSlideStripCX - 37) 
	BossSlideStripC:setSize(BossSlideStripTotalLen/(BossCurItemMaxNum - BossCurItemMinNum) * value,BossSlideStripCH)
	BossCurrentPoint:setText(GetMultiLang("ml_AllianceShopWindow&&chujia")..value)
	BossSlideItemX = BossSlideStripTotalLen/(BossCurItemMaxNum - BossCurItemMinNum ) * value + BossSlideStripCX
end

function SelectCountOk( self )
	local userPoint = GetDataFromDataCenterByKey("UserArchive&&user_alliance&&petPoint")
	if userPoint <= BossCurItemCurrentNum then
		ShowMessage(MainView, "hint", nil, GetMultiLang("ml_AllianceShopWindow&&petPointLittle"), nil, nil, nil, nil )
		return
	end
	local requestData = {}
    requestData[1] = "Alliance.biddingInventoryItem"
    requestData[2] = { CurrentSelectItem , BossCurItemCurrentNum}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    ChangPetPoint = BossCurItemCurrentNum
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnYiKouJiaButtonCallBack", 1)
end



function SelectCountCancel( self )
	MainView_CheckAuctionNumView:setHide(true)
end



--刷新
function onGoToFlushAllianceData()
	local requestData = {}
    requestData[1] = "Alliance.getInventoryItem"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OngetInventoryItemCallBack", 1)
end

function OngetInventoryItemCallBack( event , is )
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
    	local inventoryItem = json4lua_decode(str)
    	XCLOG("inventoryItem......."..#inventoryItem)
    	FlushAlliancePercent()
    	local aTable = inventoryItem.inventory

    	CreateAllianceGit(ObjectToArray(aTable))
	else
        ShowErrorCodeMessage(ec)
    end
end

function ObjectToArray( aObject )
	local array = {}
	for k,v in pairs(aObject)do
		table.insert(array,v)
	end
	table.sort(array , SortFunByAmount )
	return array
end

function SortFunByAmount( a , b )
	return a.amount > b.amount
end

function TimeRun()
	-- body
	CurrentTime = DataCenterGetServerTime()
	ZoneTime = getCustomizedDayStartTimeStampUTC8(DataCenterGetServerTime())

	-- 临时解决方案，mkh3 缺乏subchannelID，只能使用clientID来标识了
	if (GetMKHClientID ~= nil and  GetMKHClientID() == "83327799100840") 
		or CurrentChannelID == CHANNEL_APP_YN3 or CurrentChannelID == CHANNEL_ANDROID_YN3 
		or CurrentChannelID == CHANNEL_APP_MKH or CurrentChannelID == CHANNEL_ANDROID_MKH then 
		--中午12点
		BeginTime = ZoneTime + 12 * 60 * 60
	else
		--晚上8点
		BeginTime = ZoneTime + 20 * 60 * 60
	end

	--晚上9点
	EndTime = BeginTime + 3600
end






















