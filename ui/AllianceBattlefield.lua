-- UIGroupTemplate.lua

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
 
SKILL_DESC_FONT_COLOR = "FFF7EBD8"

FONT_TYPE = "Default-18"
FONT_SIZE = 18

Initialized = false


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
	sendEvent(EVENT_HIDE_HEADER, nil, "UIMainFrame")
	sendEvent(EVENT_HIDE_DOCK, nil, "UIMainFrame")
	CloudsBeginMoving()
	UpOneDenfendInfo()
	RegisTimer()
	thisGroup:RetainDynamicImage("png/ui/icons/small_star_1.png")
	thisGroup:RetainDynamicImage("png/ui/icons/small_star_1.png")
end 

function onHide()
	ReleaseImage()
	CloudStopMoving()
	MainWindow_DefenderPanelView:setHide(true)
	DisaTimer()
end

function onLoad()
	GeneralInitialization()
	InitPosTable()
	InitBattlefield()
	OnGetAlliBattle()
	CloudViewInitialition()
	RegisTimer()
end

function UpOneDenfendInfo()
	XCLOG("OK IN UpOneDenfendInfo ..")
	local json = DataCenterGetCustomData("alliance_battle_DenfendInfo")
	if json ~=nil then
		XCLOG("OK IN UpOneDenfendInfo .. json No is nil"..json)
		local DenfendInfo = json4lua_decode(json)
		DefendDataTable.detail[""..DenfendInfo.id].defenders[DenfendInfo.place + 1].hp = DenfendInfo.HP
        UpdataDattleField(DefendDataTable.detail)
	end
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info = json4lua_decode(my_info)
	XCLOG("OK IN  OnRevival "..json4lua_encode(my_info))
	local mod1 = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveCoinMod1")
	local mod2 = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveCoinMod2")
	local revivalExpense = mod1.value * (my_info.reviveCount +1) + mod2.value
	local RevivalMaxExpense = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveMaxCoin")
	if revivalExpense > RevivalMaxExpense.value then
		revivalExpense = RevivalMaxExpense.value	
	end
	MainWindow_RevivalCoin:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleRevivalCoin", 1, revivalExpense))
	local encourageCount = my_info.encourageCount
   	MainWindow_SupportLabel2:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleSupportAdd", 1, encourageCount*5))
    local supportMax = GetDataFromDataCenterByKey("global_setting&&alliBattleEncourageMaxCount")
    MainWindow_SupportLabelNumber:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleSupportNumber", 1, supportMax.value - encourageCount))
	
end
DefendTable = nil
DefendTable = {}
DefendTableInfo = nil
DefendTableInfo = {}
PosTable = nil
PosTable = {}
PosInfoTable = {}
PosInfoTable["feiyunchedian1"]={-50, 220}
PosInfoTable["chijingzhinu1"]={190, 50}
PosInfoTable["lvyexianzong1"]={70, 62}
PosInfoTable["tunafengyun1"]={0, 210}
PosInfoTable["xuebao1"]={-80, 210}
--            x     y     守卫神兽  是否死亡     怪物id ，关卡id  
PosTable[1] ={54  , 593}
PosTable[2] ={179 , 408}
PosTable[3] ={306 , 644}
PosTable[4] ={553 , 613}
PosTable[5] ={789 , 544}

PosTable[6] ={1054 , 500}
PosTable[7] ={1312 , 593}
PosTable[8] ={1579, 653}
PosTable[9] ={1796, 471}
PosTable[10]={2037, 533}

PosTable[11]={2251, 500}
PosTable[12]={2420, 605}
PosTable[13]={2390, 337}

PosTable[14]={39, 120}
PosTable[15]={291, 301}

PosTable[16]={495, 160}
PosTable[17]={803, 258}
PosTable[18]={1019, 158}
-- 初始化Bos坐标
function InitPosTable()
	for i=1,18 do
		local guaiwu_ID = 50100+i
		local guaiwu = GetDataFromDataCenterByKey("map_guaiwu&&"..guaiwu_ID)
		XCLOG("OK IN  InitPosTable"..json4lua_encode(guaiwu))
		PosTable[i][3] = guaiwu.resID
		PosTable[i][4] = 0
		PosTable[i][5] = guaiwu.id
		PosTable[i][6] = 20000+i
	end
end

Enlarge = 0.18
EnlargeCenter = 0.14 
-- 前13个显示的比后5个大，缩放比比例不一样
function InitBattlefield()
	for k,v in pairs(PosTable) do
		if k <= 13 then
			AddDefend(Battlefield, "1", v[1], v[2], 200, 200, k, v[3], Defend, Enlarge)
		else 
			AddDefend(MainWindow_Battlefield_Defend, "1", v[1], v[2], 200, 200, k, v[3], Defend, EnlargeCenter)
		end
	end
end
--添加一个守卫
--缩放比例
function AddDefend(AddtoView, id, x, y, w, h, index, hero, defend ,Enlarge)
	XCLOG("OK SHOW " .. tostring(hero))
	local ProfileInfoStr = DataCenterGetUserArchiveObjectString("profile_info&&" .. hero)
	XCLOG("profile_info String is : " .. index)
	XCLOG("profile_info String is : " .. ProfileInfoStr)
	local Profile = json4lua_decode(ProfileInfoStr)
	if index <=13 then
		thisGroup:RetainDynamicImage("png/ui/windows/AllianceBattle/Lotus.png")
		AddImageView(AddtoView, "Lotus", x-25, y+105, 174, 109, false, false, false, "png/ui/windows/AllianceBattle/Lotus.png")
	else
		thisGroup:RetainDynamicImage("png/ui/windows/AllianceBattle/Lotus.png")
		AddImageView(AddtoView, "Lotus", x-25, y+105*0.75, 140, 87, false, false, false, "png/ui/windows/AllianceBattle/Centerlotus.png")
	end
	
	local Defend1  = AddView(AddtoView, id, x, y, w, h, false, false)
	
	local DefendHero = AddImageView(Defend1, "DefendHero", PosInfoTable[hero][1]*Enlarge , PosInfoTable[hero][2]*Enlarge, Profile.width*Enlarge, Profile.height*Enlarge, false, false, false, "png/role/"..hero.."/portrait/1.png")
	AddImageView(Defend1, "BloodBg", -4, 0, 139, 26, false, false, false, "png/ui/windows/AllianceBattle/BloodBg.png")
	local Bloodle = AddImageView(Defend1, "BloodLeft", -1, 3, 10, 20, false, false, false, "png/ui/windows/AllianceBattle/BloodLeft.png")
	local Bloodce = AddImageView(Defend1, "BloodCenter", 9, 3, 115, 20, false, false, false, "png/ui/windows/AllianceBattle/BloodCenter.png")
	local Bloodri = AddImageView(Defend1, "BloodRight", 124, 3, 8, 20, false, false, false, "png/ui/windows/AllianceBattle/BloodRight.png")
	local BloodLabel = AddLabelView(Defend1, "BloodLabel", 9, 2, 120, 25, AlignCenter, "Default-16", 16, ffffffff, false, "100％")
	local Place = AddLabelView(Defend1, "place", 9, 2, 120, 25, AlignCenter, "Default-16", 16, ffffffff, true, "0")
	local SurplusPeople = AddLabelView(Defend1, "SurplusPeople", 6, 26, 120, 25, AlignCenter, "Default-18", 18, ffffffff, false, GetMultiLang2("ml_AllianceBattle&&AllianceBattleSurplusPeople", 1, 3))
	local isbattle = AddView(Defend1, "Isbattle", 0, -36, 120, 100, false, false)
	local AttackHreo = AddImageView(isbattle, "AttackBg", 0, 0, 36, 36, false, false, false, "png/role/dongfangbubai3/portrait/3.png")
	local AttackBg = AddImageView(isbattle, "AttackHreo", 0, 0, 36, 36, false, false, false, "png/ui/frames/purple_frame.png")
	local AttackName = AddLabelView(isbattle, "AttackName", 10, -30, 120, 36, AlignCenter, "Default-18", 18, ffffffff, false, "玩家名字几个字")
	AddLabelView(isbattle, "IsBattle", 36, 2, 120, 36, AlignCenter, "Default-18", 18, ffffffff, false, GetMultiLang("ml_AllianceBattle&&AllianceBattleDenfendIsChallenge"))

	DefendTable[index]= Defend1
	DefendTableInfo[index] = {}
	DefendTableInfo[index].DefendHero = DefendHero
	DefendTableInfo[index].AttackName = AttackName
	DefendTableInfo[index].Bloodle = Bloodle
	DefendTableInfo[index].Bloodce = Bloodce
	DefendTableInfo[index].Bloodri = Bloodri
	DefendTableInfo[index].BloodLabel = BloodLabel
	DefendTableInfo[index].Place = Place
	DefendTableInfo[index].SurplusPeople = SurplusPeople
	DefendTableInfo[index].isbattle = isbattle
	DefendTableInfo[index].AttackBg = AttackBg
	DefendTableInfo[index].AttackHreo = AttackHreo
end
function GeneralInitialization()
	--别名
	Battlefield = MainWindow_Battlefield

	GuardTeamContainer = MainWindow_DefenderPanelView_GuardTeamContainer
	--帮派的信息
	SelfAllianceName = MainWindow_BattlefieldTitleInfo_Allianceleft
	SelfAllianceIcon = MainWindow_BattlefieldTitleInfo_AllianceleftIcon
	SelfBloodleft = MainWindow_BattlefieldTitleInfo_AllianceBloodLeft
	SelfBloodRight = MainWindow_BattlefieldTitleInfo_AllianceBloodRight
	SelfBloodCenter = MainWindow_BattlefieldTitleInfo_AllianceBloodCenter
	SelfBloodLabel = MainWindow_BattlefieldTitleInfo_AllianceBloodLeftLabel
	DefendBuff=MainWindow_DefenderPanelView_DefendBuff
	
	--敌方帮派
	EnemyAllianceName = MainWindow_BattlefieldTitleInfo_Allianceright
	EnemyAllianceIcon = MainWindow_BattlefieldTitleInfo_AlliancerightIcon
	EnemyBloodleft = MainWindow_BattlefieldTitleInfo_AllianceBloodLeftEnemy
	EnemyBloodRight = MainWindow_BattlefieldTitleInfo_AllianceBloodRightEnemy
	EnemyBloodCenter = MainWindow_BattlefieldTitleInfo_AllianceBloodCenterEnemy
	EnemyBloodLabel = MainWindow_BattlefieldTitleInfo_AllianceBloodRightLabel

	BattleIntroduce = MainWindow_BattlefieldTitleInfo_BattleIntroduce
	BattleInfoView = MainWindow_BattlefieldTitleInfo_BattleInfoView
	PeopleNumber = MainWindow_BattlefieldTitleInfo_BattleInfoView_PeopleNumber
	DefendNumber = MainWindow_BattlefieldTitleInfo_BattleInfoView_DefendNumber
	TimeNumber = MainWindow_BattlefieldTitleInfo_BattleInfoView_TimeNumber
	--滑动效果
	FarBg = MainWindow_Battlefield_FarBg
	CenterBg = MainWindow_Battlefield_CenterBg
	CenterBgLight = MainWindow_Battlefield_CenterBgLight
	CenterBgLight:setAlpha(114)
	FrontBg = MainWindow_Battlefield_FrontBg


	ChallengeName = MainWindow_DefenderPanelView_PlayName
	ChallengeLevel = MainWindow_DefenderPanelView_PlayLevel
	ChallengeBlood = MainWindow_DefenderPanelView_PeopleBlood
	ChallengeNumber = MainWindow_DefenderPanelView_PeopleNumber

	MainWindow_Battlefield_FXVIEW:setRenderScaleY(1.5)

	MainWindow_SupportLabel1:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleSupport"))
	MainWindow_RevivalLable:setText(GetMultiLang("ml_AllianceBattle&&AllianceRevival"))
	MainWindow_Rule:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleRule"))
	MainWindow_RulePanelView_Title:setText(GetMultiLang("ml_AllianceBattle&&AllianceName"))
	MainWindow_RulePanelView_Title:setColor(FONT_COLOR_RED)
	-- MainWindow_RefreshLabel:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleRefresh"))
	MainWindow_BattlefieldTitleInfo_BattleIntroduce_BattleInfoLabel:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleBattleInfo"))
	MainWindow_BattlefieldTitleInfo_BattleInfoView_NumberPeople:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleJoinNumber"))
	MainWindow_BattlefieldTitleInfo_BattleInfoView_Defend:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleDefendNumber"))
	MainWindow_BattlefieldTitleInfo_BattleInfoView_Time:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleTime"))
	MainWindow_DefenderPanelView_State:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleState"))
	MainWindow_RevivalCoin:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleRevivalCoin", 1,10))
	RevivalTime=MainWindow_RevivalTime
	RevivalTime:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleTime").."1:30")
	MainWindow_DefenderPanelView_StartBattleBtnContent:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleBattle"))
	RulePanelInfo()

	local x =  MainWindow_DefenderPanelView_State:getX()
	local width = MainWindow_DefenderPanelView_State:checkLabelStrWidth(MainWindow_DefenderPanelView_State:getText())
	DefendBuff:setX(x + width + 5)
	
end
function onEvent(msgid, is)
	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end
--***********************************************
--显示对手
--***********************************************
function ShowDefenderPanel()
	GuardTeamContainer:deleteAllSubView()
	DefendBuff:deleteAllSubView()
	local itemWidth = 105
	local itemHeight = 105
	local rewardGapX = 1
	local currOffsetY= 0
	local currOffsetX = 0
	for i=1,5 do
		if DefenderShowTable.cardId[i] ~= 0  then
			XCLOG("OK SHOW ITEM ID" .. DefenderShowTable.cardId[i])
			json = DataCenterGetUserArchiveObjectString("card_base&&" .. DefenderShowTable.cardId[i])
			XCLOG("ShowDefenderPanel data ..."..json)
			tmpCardXMLInfo = json4lua_decode(json)
			local BaseView = AddView(GuardTeamContainer, "rewardIconBg",  currOffsetX, currOffsetY, itemWidth, itemHeight, false, false)
			local HeroImageSrc = "png/role/" .. tmpCardXMLInfo.resID .. "/portrait/" .. "3.png"
			local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality(tmpCardXMLInfo.talent)
			AddImageView(BaseView, "bg", 3, 3, 100, 100, false, false, false, qualityTypeBGUrl)
			AddImageView(BaseView, "headerImage", 4, 4, 97, 97, false, false, false,HeroImageSrc)
			AddImageView(BaseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl)
			AddImageView(BaseView, "elementType", 4, 4, 17, 17, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[tonumber( tmpCardXMLInfo.elementAttr )] .. ".png")
			local bottomView = AddView(BaseView, "bottomView", 0, 88, 105, 18, true, false)
			currStarX = 10
			local CurrStarLevel = tmpCardXMLInfo.starLevel
			local CurrMaxStarLevel = tmpCardXMLInfo.maxStarLevel
			if CurrStarLevel < 6 then
				if CurrMaxStarLevel > 5 then
					CurrMaxStarLevel  = 5
				end
				for i=1,CurrMaxStarLevel do
					if i <= tmpCardXMLInfo.starLevel then
						AddImageView(BaseView, "herostar", currStarX, 80, 18, 18, false, false, false,"png/ui/icons/small_star_1.png")
					else
						AddImageView(BaseView, "herostar", currStarX, 80, 18, 18, false, false, false,"png/ui/icons/big_star_off.png")
					end
					currStarX = currStarX + 18
				end
			else
				CurrStarLevel = CurrStarLevel - 5
				for i=1,5 do
					if i <= CurrStarLevel then
						AddImageView(BaseView, "herostar", currStarX, 74, 22, 22, false, false, false,"png/ui/icons/small_star_1.png")
					else
						AddImageView(BaseView, "herostar", currStarX, 80, 18, 18, false, false, false,"png/ui/icons/small_star_1.png")
					end
					currStarX = currStarX + 18
				end
			end
		
			currOffsetX = currOffsetX + itemWidth + rewardGapX
			ChallengeName:setText(DefenderShowTable.Name)
			ChallengeLevel:setText(DefenderShowTable.Level)
			ChallengeBlood:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleChallengeBlood", 1, DefendTableInfo[ClickIndex].BloodLabel:getText()))
			ChallengeNumber:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleChallengeNumber", 1, DefendTableInfo[ClickIndex].SurplusPeople:getText()))
		else
			local BaseView = AddView(GuardTeamContainer, "rewardIconBg",  currOffsetX, currOffsetY, itemWidth, itemHeight, false, false)
			AddImageView(BaseView, "bg", 3, 3, itemWidth, itemHeight, false, false, false, "png/ui/frames/hero_frame_empty.png")
			currOffsetX = currOffsetX + itemWidth + rewardGapX
		end
		--现实挑战面板
		MainWindow_DefenderPanelView:setHide(false)
	end
	-- 计算已经复活添加的buff
	local bufftable = GetDataFromDataCenterByKey("alliance_battle_buff_table&&"..ClickIndex)
	XCLOG("OK IN ShowDefenderPanel Buff Table"..json4lua_encode(bufftable))
	local i = 0
	for k,v in pairs(bufftable.buffID) do
		buffImage = GetDataFromDataCenterByKey("buff_base&&" .. v.value)
		XCLOG("OK IN ShowDefenderPanel Buff "..json4lua_encode(buffImage))
		local str = "png/item/buff/"..buffImage.icon
		XCLOG("OK IN ShowDefenderPanel ..image is "..str)
		thisGroup:RetainDynamicImage(str)
		AddImageView(DefendBuff, "buff", 48*i, 0, 42, 39, false, false, false, str)
		i=i+1
	end
end
--**************************************************
--调用接口获取信息
--**************************************************
--守卫数据表
DefendDataTable=nil
DefendDataTable={}
function OnGetAlliBattle(self)
    local requestData = {}
    requestData[1] = "AlliBattle.getBattleDetail"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAlliBattleCallBack", 1)
end
function OnGetAlliBattleCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local dataJson
    if ec == 0 then
    	ReleaseImage()
       	dataJson = is:readUTF8()
        XCLOG("OnGetAlliBattleCallBack dataJson Battle: " .. dataJson)
        DefendDataTable=json4lua_decode(dataJson)
        
        UpdataAllianceInfo(DefendDataTable)
        UpdataDattleField(DefendDataTable.detail)
    elseif ec == 43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleEnd"), nil, nil, nil, nil, false)
    	OnGoBackButton()
    else
        ShowErrorCodeMessage(ec)
    end
end

--获取对手详细信息
DefendJson=nil
DefenderShowTable=nil
DefenderShowTable={}
AttackDefenderTable=nil
AttackDefenderTable={}
function OnGetTargetDetail()
	XCLOG("this is place... " .. ClickIndex) 
	XCLOG("this is place... " .. DefendTableInfo[ClickIndex].Place:getText()) 
	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText()) 
	local requestData = {}
    requestData[1] = "AlliBattle.getTargetDetail"
    requestData[2] = {ClickIndex, place}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("getTargetDetail For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetTargetDetailCallBack", 1)
end

function OnGetTargetDetailCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local dataJson 
    if ec == 0 then
        dataJson = is:readUTF8()
        DefendJson = dataJson
        local info = json4lua_decode(dataJson)
        XCLOG("OnGetTargetDetailCallBack dataJson Battle: " .. json4lua_encode(info))
        local info=json4lua_decode(dataJson)
        if info.flag~=0 then
        	--提示错误
        end
        DefenderShowTable.Place = {index, 0}
        DefenderShowTable.Name = info.user.player_info.customName
        DefenderShowTable.Level = info.user.player_info.level
        DefenderShowTable.cardId = {}
        for i=1,5 do
        	local card = info.user.user_formation.data[info.user.user_formation.currId + 1][i]
        	if card == 0 then
        		table.insert(DefenderShowTable.cardId, 0)
        	else
        		table.insert(DefenderShowTable.cardId, info.user.user_card[""..card].cardId)
        	end
        	
        end
       	ShowDefenderPanel()
    else
        ShowErrorCodeMessage(ec)
    end
end
-- 刷新攻打帮派守卫状态
function OnRefreshAlliBattle(self)	
    local requestData = {}
    requestData[1] = "AlliBattle.getMyBattle"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnRefreshAlliBattleCallBack", 1)
end

function OnRefreshAlliBattleCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetAlliBattleCallBack dataJson: " .. dataJson)
        local info=json4lua_decode(dataJson)
       	DataCenterSetCustomData("alliance_battle_my_info", json4lua_encode(info.my_info))
       	UpOneDenfendInfo()
    else
        ShowErrorCodeMessage(ec)
    end
end
--********************************************************
--更新方法
--********************************************************
--更新战场中的信息
function UpdataDattleField(datail)
	for i=1,18 do
		local currEnlarge = 1
		if i <= 13 then
			currEnlarge = Enlarge
		else
			currEnlarge = EnlargeCenter
		end
		local defendNumber = 0
		XCLOG("更新守卫是否有人在打"..datail[""..i].battleTime.." "..DataCenterGetServerTime())
		local battleMaxTime = 60 * 5
		if datail[""..i].attacker ~= 0 and DataCenterGetServerTime() < datail[""..i].battleTime+battleMaxTime then
			local LeaderInfo = GetDataCenterInfoTool("card_base&&"..datail[""..i].attackerLeader)
        	XCLOG("LeaderInfo...."..json4lua_encode(LeaderInfo))
        	local str = "png/role/"..LeaderInfo.resID2.."/portrait/3.png"
			thisGroup:RetainDynamicImage(str)
        	DefendTableInfo[i].AttackHreo:setImage(str)
        	if datail[""..i].attackerCustomName ~= nil then
				DefendTableInfo[i].AttackName:setText(datail[""..i].attackerCustomName)
			else
				DefendTableInfo[i].AttackName:setText("")
			end
			DefendTableInfo[i].isbattle:setHide(false)
		else
			DefendTableInfo[i].isbattle:setHide(true)
		end
		--更新守卫血量,守卫的照片

		for j=1,#datail[""..i].defenders do
			local CurrBlood = 0
			XCLOG("OK SHOW defenders "..json4lua_encode(datail[""..i].defenders))
			for k=1,#datail[""..i].defenders[j].hp do
				CurrBlood=datail[""..i].defenders[j].hp[k]+CurrBlood
			end
			XCLOG("OK CURRBLOOD END")
			if CurrBlood>0 then
				if datail[""..i].defenders[j].uid ==0 then
					local ProfileInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&"..PosTable[i][3])
					XCLOG("profile_info String is : " .. ProfileInfoStr )
					local Profile = json4lua_decode( ProfileInfoStr )
					local str = "png/role/"..PosTable[i][3].."/portrait/1.png"
					thisGroup:RetainDynamicImage(str)
        			DefendTableInfo[i].DefendHero:setImage(str)
					DefendTableInfo[i].DefendHero:setSize( Profile.width*currEnlarge , Profile.height*currEnlarge )
					DefendTableInfo[i].DefendHero:setPosition( PosInfoTable[PosTable[i][3]][1]*currEnlarge , PosInfoTable[PosTable[i][3]][2]*currEnlarge )
				else
					local LeaderInfo = GetDataCenterInfoTool("card_base&&"..datail[""..i].defenders[j].currLeader)
        			XCLOG("LeaderInfo...."..json4lua_encode(LeaderInfo))
        			local str = "png/role/"..LeaderInfo.resID2.."/portrait/1.png"
					thisGroup:RetainDynamicImage(str)
        			DefendTableInfo[i].DefendHero:setImage(str)
        			local ProfileInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&"..LeaderInfo.resID2)
					XCLOG("profile_info String is : " .. ProfileInfoStr )
					local Profile = json4lua_decode( ProfileInfoStr ) 
					DefendTableInfo[i].DefendHero:setSize( Profile.width*currEnlarge , Profile.height*currEnlarge )
					DefendTableInfo[i].DefendHero:setPosition( Profile.x_offset*Enlarge , Profile.y_offset*currEnlarge )
				end
				XCLOG("SHOW HPMAX" .. CurrBlood .."  cirr" .. datail[""..i].defenders[j].hpMax)
				local blood = (CurrBlood/datail[""..i].defenders[j].hpMax)*100
				UpdateBlood(i,math.ceil(blood))
				DefendTableInfo[i].Place:setText(""..j-1)
				break
			end
			if j == #datail[""..i].defenders then
				PosTable[i][4]=1
				DefendTable[i]:setHide( true )
			end	
		end
		for j=1,#datail[""..i].defenders do
			local CurrBlood = 0
			for k=1,#datail[""..i].defenders[j].hp do
				CurrBlood=CurrBlood + datail[""..i].defenders[j].hp[k]
				XCLOG(" OK SHOW blood" .. datail[""..i].defenders[j].hp[k])
			end
			if CurrBlood>0 then
				defendNumber=defendNumber+1
			end
		end
		DefendTableInfo[i].SurplusPeople:setText(GetMultiLang2("ml_AllianceBattle&&AllianceBattleSurplusPeople", 1, defendNumber-1))
	end
end
--更新帮派的战斗信息
function UpdataAllianceInfo( data )
	--更新名字 icon 血量
	local AllianceData = json4lua_decode(DataCenterGetCustomData("alliance_battle_data")) 
	SelfAllianceName:setText(AllianceData.MineAllianceName)
	thisGroup:RetainDynamicImage("png/ui/alliance/allianceIcon/icon_" .. AllianceData.MineAllianceIcon..".png")
	SelfAllianceIcon:setImage("png/ui/alliance/allianceIcon/icon_" .. AllianceData.MineAllianceIcon ..".png")
	EnemyAllianceName:setText(AllianceData.TargetAllianceName)
	MainWindow_DefenderPanelView_AllianceName:setText(AllianceData.TargetAllianceName)
	thisGroup:RetainDynamicImage("png/ui/alliance/allianceIcon/icon_" .. AllianceData.TargetAllianceIcon..".png")
	EnemyAllianceIcon:setImage("png/ui/alliance/allianceIcon/icon_" .. AllianceData.TargetAllianceIcon..".png")
	PeopleNumber:setText(data.mine.attackerNum.." : "..data.target.attackerNum)
	DefendNumber:setText(data.mine.currDefenderNum.."/"..data.mine.defenderNum.." : "..data.target.currDefenderNum.."/"..data.target.defenderNum)
	local SelfBlood = data.mine.hp/data.mine.hpMax*100
	local EnemyBlood = data.target.hp/data.target.hpMax*100
	UpdataAllianceBlood(math.ceil(SelfBlood),math.ceil(EnemyBlood))
end
--更新帮白整体血量
AllianceBloodCenter = 180
AllianceBloodLeft = 16
AllianceBloodRight = 16
AllianceBloodToWudth=212
SlantX=0
function UpdataAllianceBlood( SelfBlood,EnemyBlood)
	if SelfBlood>100 or SelfBlood<0 then
		return
	end
	if EnemyBlood>100 or EnemyBlood<0 then
		return
	end
	SelfBloodLabel:setText( SelfBlood.."%" )
	EnemyBloodLabel:setText( EnemyBlood.."%" )
	local Bloodwidth = SelfBlood/100*AllianceBloodToWudth
	SlantX=AllianceBloodToWudth-Bloodwidth
	--初始化坐标
	SelfBloodleft:setX(5.5)
	SelfBloodCenter:setX(21.5)
	EnemyBloodleft:setX(219.5)
	EnemyBloodCenter:setX(235.5)
	EnemyBloodRight:setX(415.5)
	if Bloodwidth > (AllianceBloodLeft+AllianceBloodRight) then
		Bloodwidth = Bloodwidth - AllianceBloodLeft - AllianceBloodRight
		SelfBloodleft:setSize(16,23)
		SelfBloodleft:setX(SelfBloodleft:getX()+SlantX)
		SelfBloodCenter:setSize(Bloodwidth,23)
		SelfBloodCenter:setX(SelfBloodCenter:getX()+SlantX)
		SelfBloodRight:setSize(16,23)
	elseif Bloodwidth > AllianceBloodRight then
		Bloodwidth = Bloodwidth -  AllianceBloodRight
		SelfBloodleft:setSize(Bloodwidth,23)
		SelfBloodleft:setX(SelfBloodleft:getX()+SlantX)
		SelfBloodCenter:setSize(0,23)
		SelfBloodCenter:setX(SelfBloodCenter:getX()+SlantX)
		SelfBloodRight:setSize(16,23)
	else
		SelfBloodleft:setSize(0,23)
		SelfBloodCenter:setSize(0,23)
		SelfBloodRight:setSize(Bloodwidth,23)
	end
	Bloodwidth = EnemyBlood/100*AllianceBloodToWudth
	SlantX=AllianceBloodToWudth-Bloodwidth
	if Bloodwidth > (AllianceBloodLeft+AllianceBloodRight) then
		Bloodwidth = Bloodwidth - AllianceBloodLeft - AllianceBloodRight
		EnemyBloodleft:setSize(16,23)
		EnemyBloodCenter:setSize(Bloodwidth,23)
		EnemyBloodRight:setSize(16,23)
		EnemyBloodRight:setX(EnemyBloodRight:getX()-SlantX)
	elseif Bloodwidth>AllianceBloodLeft then
		Bloodwidth = Bloodwidth -  AllianceBloodLeft
		EnemyBloodleft:setSize(16,23)
		EnemyBloodCenter:setSize(0,23)
		EnemyBloodRight:setSize(Bloodwidth,23)
		EnemyBloodRight:setX(EnemyBloodRight:getX()-SlantX)
	else
		EnemyBloodleft:setSize(Bloodwidth,23)
		EnemyBloodCenter:setSize(0,23)
		EnemyBloodRight:setSize(0,23)
	end
end

BloodCenter = 115
BloodLeft = 10
BloodRight = 8
BloodToWudth=133
--更新首位血量
function UpdateBlood( index,blood )
	if blood > 100 or blood < 0 then
		return
	end
	DefendTableInfo[index].Bloodri:setX(124)
	DefendTableInfo[index].Bloodce:setX(9)
	DefendTableInfo[index].BloodLabel:setText( blood.."%" )
	local Bloodwidth = blood/100*BloodToWudth
	SlantX=BloodToWudth-Bloodwidth
	if Bloodwidth > ( BloodLeft+BloodRight ) then
		Bloodwidth = Bloodwidth - BloodRight - BloodLeft
		DefendTableInfo[index].Bloodle:setSize( BloodLeft,20 )
		DefendTableInfo[index].Bloodce:setSize( Bloodwidth,20 )
		DefendTableInfo[index].Bloodri:setSize( BloodRight,20 )
		DefendTableInfo[index].Bloodri:setX(DefendTableInfo[index].Bloodri:getX()-SlantX)
	elseif Bloodwidth > BloodLeft then
		Bloodwidth = Bloodwidth - BloodRight
		DefendTableInfo[index].Bloodle:setSize( BloodLeft,20 )
		DefendTableInfo[index].Bloodce:setSize( 0,20 )
		DefendTableInfo[index].Bloodri:setSize( Bloodwidth,20 )
		DefendTableInfo[index].Bloodri:setX(DefendTableInfo[index].Bloodri:getX()-SlantX)
	else	
		DefendTableInfo[index].Bloodle:setSize(Bloodwidth,20)
		DefendTableInfo[index].Bloodce:setSize(0,20)
		DefendTableInfo[index].Bloodri:setSize(0,20)
	end
end
--***********************************************
--按钮的点击事件
--***********************************************
function OnButtonEndClick(self , x , y )
	XCLOG(" OnButtonEndClick(self , x , y )" .. tostring(x) .. "  " ..y  )
end
--滑动
IsMove=false 				--是否是滑动事件
function OnButtonClick( self , x , y  )
	XCLOG("OK SHOW OnButtonClick( self , x , y  ) " .. x .. "   " ..y )
	if IsMove==true then
		IsMove=false 
		return
	end
	x=x+(Battlefield:getX()*-1)
    local click = ISClickDefend(x,y)
	if click and IsMove==false then
	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText()) 
	local uid =  DefendDataTable.detail[""..ClickIndex].defenders[place+1].uid
		if uid==0 then
			ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleDefend"), nil, nil, OnStartBattleButtonPressed)
		else
			OnGetTargetDetail()
		end
	end
end

FrontBgSlantX=nil
SlideSpeed = 1.4
function OnSlideSpeedValueSlider( button, value, startX )
	XCLOG("~~~~~~OnButtonClick....滑动按钮的滑动时间")
	local FrontBgSlantWidth = -1920
	local CenterBgLightX = 175
	
	IsMove = true
	XCLOG("value ... " .. value )
    XCLOG("startX ... " .. startX )
    if value>640 or value<-640 then
    	return
    end
    FrontBgSlantX=Battlefield:getX()-(value*SlideSpeed)
   	XCLOG("FrontBgSlantX ... " .. FrontBgSlantX )
    if FrontBgSlantX < FrontBgSlantWidth then
    	FrontBgSlantX = FrontBgSlantWidth
    elseif FrontBgSlantX>0 then
    	FrontBgSlantX=0
    end
    --前中后的滑动比例是15:3:1
    Battlefield:setX(FrontBgSlantX)
    CenterBg:setX((FrontBgSlantX*-1)+FrontBgSlantX/3)
    CenterBgLight:setX((FrontBgSlantX*-1)+FrontBgSlantX/3+CenterBgLightX)
    MainWindow_Battlefield_FXVIEW:setX((FrontBgSlantX*-1)+FrontBgSlantX/3)
    MainWindow_Battlefield_Cloud:setX((FrontBgSlantX*-1)+FrontBgSlantX/3)
    MainWindow_Battlefield_Defend:setX((FrontBgSlantX*-1)+FrontBgSlantX/3)
    FarBg:setX((FrontBgSlantX*-1)+FrontBgSlantX/15)
end
ClickIndex=nil
function ISClickDefend(x, y)
	local RetrieveX = x
	local RetrieveY = y
	for k,v in pairs(PosTable) do
		if k > 13  then
			x=RetrieveX+(MainWindow_Battlefield_Defend:getX()*-1)
			y=RetrieveY-54
		end
		XCLOG("ISClickDefend .."..k..":"..v[1].."  "..v[2].."坐标  "..x.."  "..y)
		if x>v[1] and x<v[1]+150 and y>v[2] and y<v[2]+150 then
			
			if v[4]==1 then
				return false
			else
				ClickIndex=k
				return true
			end	
		end
	end
	return false
end

function OnGoBackButton( )
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
end
-- 帮派鼓舞 添加buff
function OnSupport()
	XCLOG("鼓舞")
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	XCLOG("000"..json4lua_encode(my_info))
	local supportMax = GetDataFromDataCenterByKey("global_setting&&alliBattleEncourageMaxCount")
	if my_info.encourageCount >= supportMax.value then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleMaxSupport"), nil, nil, nil, nil, false)
	else
		local mod1 = GetDataFromDataCenterByKey("global_setting&&alliBattleEncourageCoinMod1")
		local mod2 = GetDataFromDataCenterByKey("global_setting&&alliBattleEncourageCoinMod2")
		local supportMaxExpense = GetDataFromDataCenterByKey("global_setting&&alliBattleEncourageCoinMod2")
		local supportExpense = mod1.value * (my_info.encourageCount +1 ) + mod2.value
		ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_AllianceBattle&&AllianceBattleSupportInfo", 1 , supportExpense), nil, nil, OnSupportBtnClicked)
	end
end
	
function OnSupportBtnClicked()
	local requestData = {}
    requestData[1] = "AlliBattle.encourage"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("OnSupportBtnClicked For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSupportBtnClickedCallBack", 1)
end

function OnSupportBtnClickedCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
		XCLOG("000"..json4lua_encode(my_info))
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleSupportEnd"), nil, nil, nil, nil, false)
    	OnRefreshAlliBattle()
    elseif ec==43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), nil, nil, nil, nil, false)
	else
        ShowErrorCodeMessage(ec)
        return
    end
end
-- 战死复活
function OnRevival()
	XCLOG("复活")
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	XCLOG("OK IN  OnRevival "..json4lua_encode(my_info))
	if DataCenterGetServerTime() > my_info.deadCd then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleNoRevial"), nil, nil, nil, nil, false)
	else
		local mod1 = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveCoinMod1")
		local mod2 = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveCoinMod2")
		local revivalExpense = mod1.value * (my_info.reviveCount + 1) + mod2.value
		local RevivalMaxExpense = GetDataFromDataCenterByKey("global_setting&&alliBattleReviveMaxCoin")
		if revivalExpense > RevivalMaxExpense.value then
			revivalExpense = RevivalMaxExpense.value
		end
		ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_AllianceBattle&&AllianceRevivalInfo", 1, revivalExpense), nil, nil, onRevivalBtnClicked)
	end
end

function onRevivalBtnClicked()
	local requestData = {}
    requestData[1] = "AlliBattle.clearDeadCd"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "onRevivalBtnClickedCallBack", 1)
end

function onRevivalBtnClickedCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	ShowMessage(MainWindow, "hint", nil,GetMultiLang("ml_AllianceBattle&&AllianceBattleRevivalEnd"), nil, nil, nil, nil, false)
    	OnRefreshAlliBattle()
    	UpOneDenfendInfo()
    elseif ec==43 then
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), nil, nil, nil, nil, false)
	else
        ShowErrorCodeMessage(ec)
        return
    end
    
end
-- 点击规则按钮
function OnRule()
	XCLOG("规则")
	MainWindow_RulePanelView:setHide(false)
end
--开始战斗，结束战斗
function OnStartBattleButtonPressed()
	XCLOG( "开始战斗")
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	XCLOG("复活时间，与现存时间对比"..my_info.deadCd.."  "..DataCenterGetServerTime().."   ".. json4lua_encode(my_info) )
	if DataCenterGetServerTime() < my_info.deadCd then
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleRevivalViewInfo"), nil, nil, nil, nil, false)
		return
	end
	XCLOG("this is place... "..ClickIndex)
	XCLOG("this is place... "..DefendTableInfo[ClickIndex].Place:getText())
	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText()) 
	local requestData = {}
    requestData[1] = "AlliBattle.startBattle"
    requestData[2] = {ClickIndex,place}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG(" getTargetDetail For Send : " .. requestDataJsonStr)
    if DefendDataTable.detail[""..ClickIndex].defenders[place+1].uid==0 then
    	sendBackEndRequest(thisGroup, requestDataJsonStr, "GoBattleDefendAnimal", 1)
    else
    	sendBackEndRequest(thisGroup, requestDataJsonStr, "GoBattleView", 1)
    end
end

function GoBattleView(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
 	local info
 	local dataJson
    if ec == 0 then
        dataJson = is:readUTF8()
        XCLOG("this is GoBattleView"..dataJson)
        info=json4lua_decode(dataJson)
        if info.flag == 1 then
        	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText())
        	ShowMessage(MainWindow, "hint", nil,  GetMultiLang("ml_AllianceBattle&&AllianceBattlePromptReviva"), nil, nil, nil, nil, false)
        	DefendDataTable.detail[""..ClickIndex].defenders[place + 1].hp = info.defenders[1].hp
        	UpdataDattleField(DefendDataTable.detail)
        	return
        elseif info.flag ==2 then
        	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleDefendNoBattle"), nil, nil,  OnStartBattleButtonPressed)
        	return
       	elseif info.flag == 3 then
       		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleEnd"), nil, nil, nil, nil, false)
       		return
       	elseif info.flag == 4 then
       		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&IntoTimeNoSatisfy"), nil, nil, nil, nil, false)
       		return
        end
    else
        ShowErrorCodeMessage(ec)
        return
    end

    local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)
	-- my_info.currHp[2] = 0
    DataCenterSetCustomData("alliance_battle_my_info", json4lua_encode(my_info))

	json = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation&&currId")
	local currTeamId = json4lua_decode(json)
	--打开战斗界面
	local defendtable_attack = json4lua_decode(DefendJson)
	defendtable_attack.user.isBot = 0
	local defenderJson = json4lua_encode(defendtable_attack.user)
	XCLOG("this is defendtable_attack.user" .. defenderJson)
	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText()) 
	local PlaceTable={}
	PlaceTable={ClickIndex,place}
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8(tostring(1))
    bos2:writeUTF8( 0 )
	bos2:writeUTF8(defenderJson)
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )
	bos2:writeBool( false )
	bos2:writeUTF8( json4lua_encode( DefendDataTable.detail[""..ClickIndex].defenders[place+1].hp ) )
	bos2:writeUTF8( json4lua_encode( PlaceTable ))
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_ALLIANCE_BATTLEFIELD_INFO, bis2, "BattleMainFrame")
	
	--隐藏UIMainView上的当前面板
	sendEvent(EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView")
end

--隐藏挑战面板
function OnCloseButtonClick( self , x , y )
	XCLOG("~~~~~~OnCloseButtonClick....1")
	MainWindow_DefenderPanelView:setHide(true)
end
--隐藏规则面板
function OnClostRulePanelButtonPressed()
	MainWindow_RulePanelView:setHide(true)
end


--显示和隐藏详情面板
function ShowBattleInfoView()
	BattleInfoView:setHide(false)
	BattleIntroduce:setHide(true)
end

function HideBattleInfoView()
	BattleInfoView:setHide(true)
	BattleIntroduce:setHide(false)
end

function GoBattleDefendAnimal(event, is)
	XCLOG("攻击守卫兽")
	local ec = is:readInt()
 	local ud = is:readInt()
 	local info
 	local dataJson
    if ec == 0 then
    	dataJson = is:readUTF8()
    	XCLOG("this is GoBattleView"..dataJson)
    	info=json4lua_decode(dataJson)
        if info.flag == 1 then
        	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText())
        	ShowMessage(MainWindow, "hint", nil,  GetMultiLang("ml_AllianceBattle&&AllianceBattlePromptReviva"), nil, nil, nil, nil, false)
        	DefendDataTable.detail[""..ClickIndex].defenders[place + 1].hp = info.defenders[1].hp
        	UpdataDattleField(DefendDataTable.detail)
        	return
        elseif info.flag == 2 then
        	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleDefendNoBattle"), nil, nil,  OnStartBattleButtonPressed)
        	return
       	elseif info.flag == 3 then
       		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleEnd"), nil, nil, nil, nil, false)
       		return
       	elseif info.flag == 4 then
       		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&IntoTimeNoSatisfy"), nil, nil, nil, nil, false)
       		return
        end
    else
        ShowErrorCodeMessage(ec)
        return
    end
    
    local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info=json4lua_decode(my_info)

    DataCenterSetCustomData("alliance_battle_my_info", json4lua_encode(my_info))

	--打开战斗界面
	local place = tonumber(DefendTableInfo[ClickIndex].Place:getText()) 
	local PlaceTable={}
	PlaceTable={ClickIndex, place}
	local monstersTable={}
	local monsters = {}
	monsters[1]={}
	monsters[1].id="".. PosTable[ClickIndex][5]
	monsters[1].card={}
	monsters[1].item={}
	monstersTable[1]={}
	monstersTable[1].monsters = monsters
	monstersTable[1].id=PosTable[ClickIndex][6]
	XCLOG("OK SHOW ININININI " .. json4lua_encode(monstersTable))
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8(""..PosTable[ClickIndex][6])
    bos2:writeUTF8("0")
	bos2:writeUTF8(json4lua_encode(monstersTable))
	bos2:writeBool(false)
	bos2:writeInt(0)
	bos2:writeBool(false)
	bos2:writeUTF8("0")
	bos2:writeUTF8(json4lua_encode( info.defender_hp))
	bos2:writeUTF8( json4lua_encode(PlaceTable))
    local bis2 = OutputStreamToInputStream(bos2)
	sendEvent(EVENT_SETUP_ALLIANCE_DEFENDANIMAL_INFO, bis2, "BattleMainFrame")
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
end
--刷新
function Refresh()
 	OnRefreshAlliBattle()
 	OnGetAlliBattle()
end

--***********************************************
--特效
--***********************************************
CloudView = {}
MoveTable = {}
function CloudViewInitialition()
	CloudView[1] = MainWindow_Battlefield_Cloud_Yum1
	CloudView[2] = MainWindow_Battlefield_Cloud_Yum2
	CloudView[3] = MainWindow_Battlefield_Cloud_Yum3
	MoveTable[1]={267,2,6,1,6}
	MoveTable[2]={812,13,640,9,4}
	MoveTable[3]={1258,166,992,162,7}
end
MovingCloudTable = {}
AlphaCloudTable = {}
function CloudsBeginMoving()	
	CloudView[1]:setDelayEvent(1, "CloudBeginMoving", 1)
	CloudView[2]:setDelayEvent(1, "CloudBeginMoving", 2)
	CloudView[3]:setDelayEvent(1, "CloudBeginMoving", 3)
	CenterBgLightAnimation1()
end
function CenterBgLightAnimation1(  )
	CenterBgLight:setAlphaTrans(89, 165, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 1, 0.0, "", "", "CenterBgLightAnimation2", 0)
end
function CenterBgLightAnimation2(  )
	CenterBgLight:setAlphaTrans(165, 89, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 1, 0.0, "", "", "CenterBgLightAnimation1", 0)
end
function CloudBeginMoving(ft, c, ud)
	XCLOG("MovingCloudTable---"..ud)
	math.randomseed(os.time())
	local x = math.random(0,200)
	local y = math.random(0,100)
	XCLOG("MovingCloudTable---"..x..","..y)
	-- local t = (1 - CloudView[k]:getX()/640) * 30    --云从左至右是30秒
	MovingCloudTable[ud] = CloudView[ud]:setPositionTrans(MoveTable[ud][1]+x, MoveTable[ud][2]+y, MoveTable[ud][3]+x, MoveTable[ud][4]+y , 
			TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,  MoveTable[ud][5], 0.5, "", "", "CloudMovingBack", ud)
	AlphaCloudTable[ud]=CloudView[ud]:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, MoveTable[ud][5]/2, 0.5, "", "", "ShowAlphaFlashAnimation1", ud)
end
function CloudMovingBack(ft, c, ud, fc)
	CloudView[ud]:setX(MoveTable[ud][1])
	CloudBeginMoving(0,0,ud)
end

function CloudStopMoving()
	for k,v in pairs(MovingCloudTable) do
		cancelViewAnimation(v)
	end
	for k,v in pairs(AlphaCloudTable) do
		cancelViewAnimation(v)
	end
	MovingCloudTable = {}
	AlphaCloudTable  = {}
end
function ShowAlphaFlashAnimation1(ft, c, ud)
	XCLOG("ShowAlphaFlashAnimation2---"..ud)
	AlphaCloudTable[ud]=CloudView[ud]:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, MoveTable[ud][5]/2, 0.0, "", "", "", 0)
end
function ReleaseImage()
	thisGroup:ReleaseAllDynamicImage()
end
--更新时间
function RegisTimer()
	XCLOG("OK in RegisTimer")
	if EnergyDataTimer == nil then
		EnergyDataTimer = RegistTimerEvent(1, UpDataTime, nil)
		EnableTimer(EnergyDataTimer)
	end
end
function DisaTimer()
	DisableTimer(EnergyDataTimer)
	EnergyDataTimer = nil
end
function UpDataTime()
	--更新玩家复活时间
	local my_info = DataCenterGetCustomData("alliance_battle_my_info")
	my_info = json4lua_decode(my_info)
	XCLOG("OK in UpDataTime"..my_info.deadCd.."  "..DataCenterGetServerTime().."   ".. json4lua_encode(my_info))
	local CurrTime = DataCenterGetServerTime()
	if CurrTime < my_info.deadCd then
		local time = my_info.deadCd-CurrTime
		RevivalTime:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleTime")..":"..int(time / 60)..":"..int(time % 60))
	else
		RevivalTime:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleTime")..":0")
	end
	local time0 =  getCustomizedDayStartTimeStampUTC8(CurrTime)
	local endTime = 20.5 * 60 * 60
	local endTimeJson = DataCenterGetUserArchiveObjectString("global_setting&&alliBattleEndTime&&value")
	if endTimeJson ~= nil then
		endTime = json4lua_decode(endTimeJson) * 60
	end

	time0 = time0 + endTime
	local surplusTime = FormatDuration( time0 - CurrTime )

	XCLOG("sdhkjsa" .. time0 .."   " ..CurrTime)
	--更新剩余时间
	-- local year, mon, day, hour, min, sec = DataCenterGetBrokenDownServerTime()
	-- min = 29 - min
	-- sec = 59 - sec
	if time0 - CurrTime < 0  then
		TimeNumber:setText("00:00")
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_AllianceBattle&&AllianceBattleTimeEnd"), nil, nil, OnGoBackButton, nil, false)
	else
		TimeNumber:setText(surplusTime)
	end

end

--规则面板
RuleContentKeys = {}
RuleContentKeys[1] = "rule_1"
RuleContentKeys[2] = "rule_2"
RuleContentKeys[3] = "rule_3"
RuleContentKeys[4] = "rule_4"
RuleContentKeys[5] = "rule_5"
RuleContentKeys[6] = "rule_6"
RuleContentKeys[7] = "rule_7"
RuleContentKeys[8] = "rule_8"
RuleContentKeys[9] = "rule_9"

RuleContentColors = {}
RuleContentColors[1] = "fff4bf03"
RuleContentColors[2] = "fff4bf03"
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
	for i=1, length do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang( "ml_AllianceBattle&&" .. tmpKey )
		MainWindow_RulePanelView_RuleRichText:rtAppendText(tmpContent, "Default-24", 24, tmpColor)
	end
end
