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

Initialized = false

CurChannel = ""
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
    if (ThisGroupCanHideFlag == false) then
        return
    end
	thisGroup:setHide(true)
end

function onShow()
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	ChangeUIMainViewBG( BGTypePVPFairyland )
	if Initialized==false then
		UpdateAllianceName()
		UpdateAllianceContributionView()
		UpdateAllianceLevel()
		InitData()
		InitView()
		Initialized = true
	end
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
	thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
	thisGroup:addListenerMsgRange( EVENT_REFRESH_DONATE_DATA, EVENT_REFRESH_DONATE_DATA )
	thisGroup:addListenerMsgRange( EVENT_ALLIANCE_LEVEL_UP, EVENT_ALLIANCE_LEVEL_UP )
	thisGroup:addListenerMsgRange(EVENT_CHANGE_ALLIANCE, EVENT_CHANGE_ALLIANCE )
	
	thisGroup:setHide( true )
end


function GeneralInitialization()
	CurChannel = getConfig("channel")
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    AllianceNameTf = MainWindow_TitleView_AllianceNameTf
    AllianceLevelTf = MainWindow_TitleView_LevelTf
    AllianceContriTf = MainWindow_RightPart_ContributionView_DetailTf
    AllianceSkillNameTf = MainWindow_RightPart_DescriptionView_SkillNameTf
    AllianceSkillDescTf = MainWindow_RightPart_DescriptionView_SkillDescription
    AllianceSkillLevelInfoTf = MainWindow_RightPart_DescriptionView_SkillLevelInfo
    AllianceContriCostTf = MainWindow_RightPart_CostView_ContributionCostTf
    AllianceLiangshiCostTf = MainWindow_RightPart_CostView_LiangshiCostTf
    LearnSkillButtonContainer = MainWindow_RightPart_LearnSkillButtonContainer
    SkillListContainer = MainWindow_RightPart_SkillItemContainer

    TagLabelSkill = MainWindow_RightPart_TagContainer_TagSkill_TagLabel
    TagLabelOther = MainWindow_RightPart_TagContainer_TagOther_TagLabel

    MainWindow_RightPart_LearnSkillButtonContainer_LearnSkillButtonTf:setText( GetMultiLang("ml_AllianceLearnSkillWindow&&button_learn") )
    MainWindow_RightPart_CostView_CostTitle:setText(GetMultiLang("ml_AllianceTipWindow&&needCost"))

    TimerInitialization()
    InitTagButtonLabel()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
   	if msgid == EVENT_GAME_LOG_OUT then
   		Initialized = false
   	elseif msgid == EVENT_REFRESH_DONATE_DATA then
   		--帮贡变化时，刷新当前拥有的帮贡
   		XCLOG( "AllianceLearnSkillWindow receive Event EVENT_REFRESH_DONATE_DATA")
   		UpdateAllianceContributionView()
   	elseif msgid == EVENT_ALLIANCE_LEVEL_UP then
   		--帮派等级变化时，刷新技能等级上限
   		XCLOG( "AllianceLearnSkillWindow receive Event EVENT_ALLIANCE_LEVEL_UP")
   		UpdateAllianceLevel()
   		UpdateSkillMaxLevel()
   		UpdateAllSkillItemView()
   	elseif msgid == EVENT_CHANGE_ALLIANCE then
   		Initialized = false
   	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end

function InitData()
	InitSkillItemsData()
end

function InitView()
	InitSkillItemListView()
	--初始状态下选中第一个
	if CurrentSelectedItemIndex==nil then
		CurrentSelectedItemIndex = 1
		SkillItemMaskImageViews[CurrentSelectedItemIndex]:setHide( false )
		UpdateSkillDescription( CurrentSelectedItemIndex )
		UpdateSkillLevelInfo( CurrentSelectedItemIndex )
		UpdateUpgradeCost( CurrentSelectedItemIndex )
		UpdateLearnSkillButtonStatus()
	end
end

-- *************************************************
--  创建、刷新数据：帮贡、item数据
-- *************************************************

SkillInfos = nil
SkillInfoIndexTable = nil
AllianceLevel = 0
SkillMaxLevel = 0
--初始化技能item列表的XML数据，进行排序
function InitSkillItemsData()
	XCLOG( "Enter InitSkillItemsData")
	--创建Skill的静态数据
	SkillInfos = nil 
	SkillInfos = {}
	SkillInfoIndexTable = nil
	SkillInfoIndexTable = {}
	UpdateAllianceLevel()
	UpdateSkillMaxLevel()
	local json = DataCenterGetUserArchiveObjectString( "alliance_skill" )
	XCLOG( "alliance_skill : " .. json )
	local info = json4lua_decode( json )
	for key, value in pairs(info) do
		table.insert( SkillInfos, value )
	end
	--对技能数据进行排序
	local sortFunc = function( a, b ) return a.id<b.id end
	table.sort( SkillInfos, sortFunc )

	--更新item的动态数据
	local length = #SkillInfos
	local tmpJson = nil
	local tmpSkillId = nil
	for i=1, length do
		tmpSkillId = SkillInfos[i].id
		SkillInfoIndexTable[ tmpSkillId ] = i 			--建立skill索引列表
		UpdateSingleSkillItemData( tmpSkillId )
	end
end

--更新item的动态数据
function UpdateSingleSkillItemData( skillId )
	XCLOG( "Enter UpdateSingleSkillItemData")
	-- local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&skills" .. tmpSkillId )
	local skillIndex = SkillInfoIndexTable[skillId]
	SkillInfos[skillIndex].level = GetSkillLevel( skillId )
	SkillInfos[skillIndex].contriCost = GetSkillUpgradeCostContri( skillId )
	SkillInfos[skillIndex].liangshiCost = GetSkillUpgradeCostLiangshi( skillId )
end

-- *************************************************
--  控制帮派名、帮贡、学习按钮的显示
-- *************************************************

--刷新帮派名称
function UpdateAllianceName()
	XCLOG( "Enter UpdateAllianceName")
	AllianceNameTf:setText( GetAllianceName() )
end

--刷新拥有的帮贡数值显示
function UpdateAllianceContributionView()
	XCLOG( "Enter UpdateAllianceContributionView")
	AllianceContriTf:setText( GetMultiLang2("ml_AllianceShopWindow&&contribution_title", 2, GetCurrContriPoint(), GetTotalContriPoint() ) )
	-- AllianceContriTf:setText( "当前帮贡：" .. GetCurrContriPoint() .. " / " .. GetTotalContriPoint() )
end

--刷新按钮状态
function UpdateLearnSkillButtonStatus()
	XCLOG( "Enter UpdateLearnSkillButtonStatus")
	local skillInfo = SkillInfos[CurrentSelectedItemIndex]
	if AllianceLevel<skillInfo.requireLevel then
		--技能没解锁
		LearnSkillButtonContainer:enableBrightnessDecay(0.4)
		LearnSkillButtonContainer:setTouchEnable(0)
	else
		LearnSkillButtonContainer:enableBrightnessDecay(1)
		LearnSkillButtonContainer:setTouchEnable(1)
	end
end

-- *************************************************
--  创建、刷新技能item，描述
-- *************************************************
CurrentSelectedItemIndex = nil
SkillItemBaskViews = nil
SkillItemMaskImageViews = nil
SkillItemCurrLevelTfViews = nil
SkillItemMaxLevelTfViews = nil
SkillUnLockLevelRichTextViews = nil
--初始化技能列表
function InitSkillItemListView()
	XCLOG( "Enter InitSkillItemListView")
	SkillListContainer:deleteAllSubView()

	SkillItemBaskViews = nil
	SkillItemBaskViews = {}

	SkillItemMaskImageViews = nil
	SkillItemMaskImageViews = {}

	SkillItemCurrLevelTfViews = nil
	SkillItemCurrLevelTfViews = {}

	SkillItemMaxLevelTfViews = nil
	SkillItemMaxLevelTfViews = {}

	SkillItemMaskImageViews = nil
	SkillItemMaskImageViews = {}

	SkillUnLockLevelRichTextViews = nil
	SkillUnLockLevelRichTextViews = {}

	local countPerRow = 5

	local startOffsetX = 0
	local currOffsetX = startOffsetX
	local currOffsetY = 0
	local itemWidth = 88
	local itemHeight = 112
	local gapX = 17
	local gapY = 12

	-- local length = #SkillInfos
	local length = 10
	local rowCount = math.floor( length/countPerRow )
	local i = 1
	for m=1, rowCount do
		for n=1,countPerRow do
			AddSkillItemToList( i, currOffsetX, currOffsetY, itemWidth, itemHeight )
			currOffsetX = currOffsetX + itemWidth + gapX
			i = i + 1
		end
		currOffsetX = startOffsetX
		currOffsetY = currOffsetY + itemHeight + gapY
	end
end

--添加单个技能item
function AddSkillItemToList( index, offsetX, offsetY, itemWidth, itemHeight )
	XCLOG( "Enter AddSkillItemToList")
	local backgroundImageWidth = 82
	local backgroundImageHeight = 82
	local maskImageWidth = 88
	local maskImageHeight = 91
	local itemImageWidth = 72
	local itemImageHeight = 72
	local skillInfo = SkillInfos[index]

	if skillInfo==nil then
		--为空白位置添加空白图标
		local baseView = AddView( SkillListContainer, tostring(index), offsetX, offsetY, itemWidth, itemHeight, false, false )
		local backgroundImageView = AddImageView( baseView, "background", (itemWidth-backgroundImageWidth)/2, (itemWidth-backgroundImageWidth)/2, 
											backgroundImageWidth, backgroundImageHeight, false, false, false, "png/ui/windows/AllianceHallWindow/gang_icon_bg.png")
		local itemImageEmptyView = AddImageView( baseView, "itemImage", (itemWidth-itemImageWidth)/2, (itemWidth-itemImageWidth)/2, 
											itemImageWidth, itemImageHeight, false, false, false,  "png/ui/windows/AllianceLearnSkillWindow/skill_empty_background.png" )
		return
	end
	local currLevelTfColor = FONT_COLOR_BROWN

	local baseView 		= AddView( SkillListContainer, tostring(index), offsetX, offsetY, itemWidth, itemHeight, false, false )
	local BGImageView 	= AddImageView( baseView, "background", (itemWidth-backgroundImageWidth)/2, (itemWidth-backgroundImageWidth)/2, 
											backgroundImageWidth, backgroundImageHeight, false, false, false, "png/ui/windows/AllianceHallWindow/gang_icon_bg.png")
	local itemImage 	= AddImageView( baseView, "itemImage", (itemWidth-itemImageWidth)/2, (itemWidth-itemImageWidth)/2, 
											itemImageWidth, itemImageHeight, false, false, false,  ITEM_TYPE_TO_RES_PATH[kItemTypeAllianceSkill] .. skillInfo.icon )
	local maskImageView = AddImageView( baseView, "mask", (itemWidth-maskImageWidth)/2, 0, 
											maskImageWidth, maskImageHeight, true, false, false, "png/ui/windows/AllianceLearnSkillWindow/skill_item_mask.png" )
	local unlockRichText = nil
	if IsYNPlatformChannel() then
		unlockRichText = AddRichTextView( baseView, "unlockRichText" , (itemWidth-55)/2, 10, 55, itemHeight-40, true, "Default-18", 18, 
												FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2( "ml_AllianceLearnSkillWindow&&skill_unlock_level",1, skillInfo.requireLevel) )
	else
		unlockRichText = AddRichTextView( baseView, "unlockRichText" , (itemWidth-60)/2, 10, 65, itemHeight-40, true, "Default-24", 24, 
												FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2( "ml_AllianceLearnSkillWindow&&skill_unlock_level",1, skillInfo.requireLevel) )	
	end
	
	local currLevelTf 	= AddLabelView(baseView, "currLevel", 0, itemHeight-25+5, itemWidth/2-5, 25, AlignRight, "Default_22", 22, currLevelTfColor, false, skillInfo.level )
	local divedeTf 		= AddLabelView(baseView, "devideTf", itemWidth/2-5, itemHeight-25+5, 10, 25, AlignCenter, "Default_22", 22, FONT_COLOR_BROWN, false, "/" )
	local maxLevelTf 	= AddLabelView(baseView, "maxLevel", itemWidth/2+5, itemHeight-25+5, itemWidth/2-5, 25, AlignLeft, "Default_22", 22, FONT_COLOR_BROWN, false, math.min(SkillMaxLevel,skillInfo.levelCap) )
	AddButtonView( baseView, "button", 0, 0, itemWidth, itemHeight, "OnItemSelectedButtonPressed", "", 10, ffffffff, false)
	
	if skillInfo.level>math.min(SkillMaxLevel,skillInfo.levelCap) then
		currLevelTf:setColor( FONT_COLOR_RED )
	end
	
	SkillItemBaskViews[index] 				= baseView
	SkillItemCurrLevelTfViews[index] 		= currLevelTf
	SkillItemMaxLevelTfViews[index] 		= maxLevelTf
	SkillItemMaskImageViews[index] 			= maskImageView
	SkillUnLockLevelRichTextViews[index] 	= unlockRichText

	if AllianceLevel>=skillInfo.requireLevel then
		unlockRichText:setHide(true)
	else
		baseView:enableBrightnessDecay(0.4)
	end
end

--刷新单个技能显示
function UpdateSingleSkillItemView( index )
	local skillInfo = SkillInfos[index]
	local currSkillMaxLevel = math.min( SkillMaxLevel,skillInfo.levelCap )

	--刷新技能是否可用
	if AllianceLevel>=skillInfo.requireLevel then
		SkillUnLockLevelRichTextViews[index]:setHide( true )
		SkillItemBaskViews[index]:enableBrightnessDecay(1)
	else
		SkillUnLockLevelRichTextViews[index]:setHide( false )
		SkillItemBaskViews[index]:enableBrightnessDecay(0.4)
	end

	--刷新技能等级
	SkillItemCurrLevelTfViews[index]:setText( skillInfo.level )
	if skillInfo.level<=currSkillMaxLevel then
		SkillItemCurrLevelTfViews[index]:setColor( FONT_COLOR_BROWN )
	else
		SkillItemCurrLevelTfViews[index]:setColor( FONT_COLOR_RED )
	end

	--刷新技能等级上限
	SkillItemMaxLevelTfViews[index]:setText( tostring(currSkillMaxLevel) )
end

--刷新技能描述：标题、内容、等级
function UpdateSkillDescription( index )
	XCLOG( "Enter UpdateSkillDescription")
	local skillInfo = SkillInfos[index]
	AllianceSkillNameTf:setText( skillInfo.name )

	AllianceSkillDescTf:rtClear()
	AllianceSkillDescTf:rtAppendText( GetMultiLang( "ml_AllianceLearnSkillWindow&&" .. skillInfo.description ), "Default_20", 20, SKILL_DESC_FONT_COLOR )
end

--刷新技能描述的等级部分
function UpdateSkillLevelInfo( index )
	XCLOG( "Enter UpdateSkillLevelInfo")
	local skillInfo = SkillInfos[index]
	if skillInfo.level>0 then
		XCLOG( "skillType : " .. skillInfo.skillType)
		XCLOG( "skillValueAdd : " .. skillInfo.skillValueAdd )
		local skillEffectDesc = GetAttribAllInfo( skillInfo.skillType, skillInfo.level*skillInfo.skillValueAdd )
		XCLOG( "skillEffectDesc : " .. skillEffectDesc )
		AllianceSkillLevelInfoTf:rtClear()
		AllianceSkillLevelInfoTf:rtAppendText( GetMultiLang2( "ml_AllianceLearnSkillWindow&&skill_level_info",2, tostring(skillInfo.level), skillEffectDesc), "Default_20", 20, SKILL_DESC_FONT_COLOR)--第二个参数应该是效果
		AllianceSkillLevelInfoTf:setHide(false)
	else
		AllianceSkillLevelInfoTf:setHide(true)
	end
	
end

--刷新升级/学习技能所需花费
function UpdateUpgradeCost( index )
	XCLOG( "Enter UpdateUpgradeCost")
	local skillInfo = SkillInfos[index]
	AllianceContriCostTf:setText( skillInfo.contriCost )
	AllianceLiangshiCostTf:setText( skillInfo.liangshiCost )
end

--刷新列表中所有显示，一般是在帮派等级变化时调用
function UpdateAllSkillItemView()
	if SkillInfos==nil then
		return
	end
	XCLOG( "UpdateAllSkillItemView : ")
	local length = #SkillInfos
	for  i=1,length do
		UpdateSingleSkillItemView(i)
	end
end
-- *************************************************
--  item点击事件处理
-- *************************************************

function OnItemSelectedButtonPressed( self )
	XCLOG( "Enter OnItemSelectedButtonPressed")
	XCLOG( "CurrentSelectedItemIndex : " .. CurrentSelectedItemIndex )
	SkillItemMaskImageViews[CurrentSelectedItemIndex]:setHide( true )

	local parent = self:getSuper()
	CurrentSelectedItemIndex = tonumber( parent:getTag() )
	XCLOG( "CurrentSelectedItemIndex AFTER : " .. CurrentSelectedItemIndex )

	SkillItemMaskImageViews[CurrentSelectedItemIndex]:setHide( false )
	UpdateSkillDescription( CurrentSelectedItemIndex )
	UpdateSkillLevelInfo( CurrentSelectedItemIndex )
	UpdateUpgradeCost( CurrentSelectedItemIndex )
	UpdateLearnSkillButtonStatus()
end

-- *************************************************
--  点击学习的处理方法
-- *************************************************

function OnLearnSkillButtonPressed( self )
	XCLOG( "Enter OnLearnSkillButtonPressed")
	local skillInfo = SkillInfos[CurrentSelectedItemIndex]
	XCLOG( "skillLevel : " .. skillInfo.level )
	XCLOG( "SkillMaxLevel : " .. SkillMaxLevel )
	if skillInfo.level>=skillInfo.levelCap then
		ShowFloatMessage( GetMultiLang("ml_AllianceLearnSkillWindow&&reach_skill_max_level"), 1 )
		return
	elseif skillInfo.level>=SkillMaxLevel then
		--判断帮派等级是否足够
		ShowFloatMessage( GetMultiLang("ml_AllianceLearnSkillWindow&&alliance_not_enough_to_upgrade_skill"), 1 )
		return
	elseif skillInfo.contriCost>GetCurrContriPoint() then
		--判断帮贡是否足够
		ShowMessage( MainWindow, "contri_not_enough", nil, GetMultiLang("ml_AllianceLearnSkillWindow&&contri_not_enough_to_upgrade_skill"), 
							nil, nil, OnContriNotEnoughCallback, nil, true )
		return
	elseif skillInfo.liangshiCost>GetPlayerLiangshi() then
		--判断粮食是否足够
		ShowMessage( MainWindow, "contri_not_enough", nil, GetMultiLang("ml_AllianceLearnSkillWindow&&liangshi_not_enough_to_upgrade_skill"), 
							nil, nil, OnLiangshiNotEnoughCallback, nil, true )
		return
	end

	RequestLearnSkill()
end

--帮贡不够的处理方法
function OnContriNotEnoughCallback( ... )
	XCLOG( "Enter OnContriNotEnoughCallback")
	sendEvent(EVENT_SHOW_ADD_CONTRIB_VIEW, nil, "AllianceTipWindow", true)
	-- showWindow( "" )
end

--粮食不够的处理方法
function OnLiangshiNotEnoughCallback( ... )
	XCLOG( "Enter OnLiangshiNotEnoughCallback")
	local bos = ByteArrayOutputStream()
    bos:writeInt( 6 )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)

    ChangeUIMainViewBG( BGTypeMain )
end

function RequestLearnSkill()
	XCLOG( "Enter RequestLearnSkill")
	XCLOG( "SkillInfos : " .. json4lua_encode(SkillInfos))
	local skillInfo = SkillInfos[CurrentSelectedItemIndex]
	local DataTable = {}
	DataTable[1] = "Alliance.learnSkill"
	DataTable[2] = {skillInfo.id,(skillInfo.level+1)}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestLearnSkillComplete", 1)
end

function OnRequestLearnSkillComplete( event, is )
	XCLOG( "Enter OnRequestLearnSkillComplete")
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	XCLOG( "OnRequestCompleteRewardComplete dataStr : " .. dataStr )
	
	if errorCode~=0 then
		if errorCode==102 then
			--不在帮派中
			ShowMessage( MainWindow, "kicked_out_tip", nil, GetMultiLang("ml_AllianceLearnSkillWindow&&kicked_out_tip"),"", "", OnKickedOutTipCloseCallback, nil, false )
		else
			ShowErrorCodeMessage( errorCode )
		end
		return
	end
	local skillInfo = SkillInfos[CurrentSelectedItemIndex]
	XCLOG( "key : " ..  "UserArchive&&user_alliance&&skills&&" .. skillInfo.id )
	XCLOG( "value : " .. json4lua_encode ( (skillInfo.level+1) ) )

	--设置新的数据：新的帮贡
	local newContriPoint = GetCurrContriPoint() - skillInfo.contriCost
	DataCenterUpdateUserArchiveObject( "UserArchive&&user_alliance&&currPoint", json4lua_encode( newContriPoint ))
	--设置新的数据：新的技能等级
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&skills")
	local allSkillInfo = {}
	if json~=nil then
		allSkillInfo = json4lua_decode( json )
	end
	allSkillInfo[ tostring(skillInfo.id) ] = skillInfo.level + 1
	DataCenterUpdateUserArchiveObject( "UserArchive&&user_alliance&&skills", json4lua_encode ( allSkillInfo ) )

	--刷新显示
	UpdateSingleSkillItemData( SkillInfos[CurrentSelectedItemIndex].id )
	UpdateSingleSkillItemView( CurrentSelectedItemIndex )
	UpdateSkillDescription( CurrentSelectedItemIndex )
	UpdateUpgradeCost( CurrentSelectedItemIndex )
	UpdateAllianceContributionView()
	UpdateSkillLevelInfo( CurrentSelectedItemIndex )

	--提示学习成功
	ShowFloatMessage( GetMultiLang("ml_AllianceLearnSkillWindow&&learn_success_tip") , 1 )

	--刷新战斗值
	sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )

	--通知商店帮贡变化
	sendEvent( EVENT_REFRESH_DONATE_DATA, nil, "AllianceShopWindow" )
end

function OnKickedOutTipCloseCallback()
	sendEvent( EVENT_LEAVE_ALLIANCE, nil, "FairyLand" )
	sendEvent( EVENT_CLEAR_WINDOW_STACK, nil, "UIMainView" )
	showWindow( "FairyLand", false, false )
end
-- *************************************************
--  标签页的点击处理
-- *************************************************

TAG_SKILL = "TagSkill"
TAG_OTHER = "TagOther"

--初始化标签页上的文字
function InitTagButtonLabel( ... )
	TagLabelSkill:setText( GetMultiLang("ml_AllianceLearnSkillWindow&&tag_label_skill"))
	TagLabelOther:setText( GetMultiLang("ml_AllianceLearnSkillWindow&&tag_label_not_open"))
end
--标签页点击事件
function OnTagSelectedButtonPressed( self )
	XCLOG( "Enter OnTagPressed")
	local parent = self:getSuper()
	local tagName = parent:getTag()
	if tagName==TAG_OTHER then
		ShowFloatMessage( GetMultiLang("ml_HeroManagerWindow&&willOpen"), 1 )
	end
end

--todo 改变标签页的选中状态
function UpdateTagSelectedStatus( tagName, setToSelected )
	XCLOG( "Enter UpdateTagSelectedStatus")
end
-- *************************************************
--  工具型方法
-- *************************************************
function showWindow( windowName , showBlackScreen )
	XCLOG( "Enter showWindow")
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--获取帮派名称
function GetAllianceName()
	XCLOG( "Enter GetAllianceName")
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info&&name" )
	local name = "帮派名称"
	if json~=nil then
		name = json4lua_decode( json )
	end
	return name
end

--刷新帮派等级
function UpdateAllianceLevel()
	XCLOG( "Enter UpdateAllianceLevel")
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info&&xp" )
	-- XCLOG( "alliance_info : " .. DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info" ) )
	local xp  = 0
	if json~=nil then
		XCLOG( "alliance_info xp : " .. json )
		xp = json4lua_decode( json )
	end

	AllianceLevel = GetAllianceLevelCapacityByXp( xp )
	AllianceLevelTf:setText( tostring(AllianceLevel) )
end

--刷新技能最大等级
function UpdateSkillMaxLevel()
	XCLOG( "Enter UpdateSkillMaxLevel")
	local mod1 = GetGlobalSettingsValueByKey( "allianceSkillLevelMod1")
	local mod2 = GetGlobalSettingsValueByKey( "allianceSkillLevelMod2")
	XCLOG( "allianceSkillLevelMod1 : " .. mod1 )
	XCLOG( "allianceSkillLevelMod2 : " .. mod2)
	SkillMaxLevel = AllianceLevel * mod1 + mod2
end

--获取当前剩余帮贡
function GetCurrContriPoint( ... )
	XCLOG( "Enter GetCurrContriPoint")
	local  currPoint = 0
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&currPoint")
	if json~=nil then
		currPoint = json4lua_decode( json )
	end
	return currPoint
end

--获取总帮贡
function GetTotalContriPoint( ... )
	XCLOG( "Enter GetTotalContriPoint")
	local  totalPoint = 0
	local  json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&totalPoint")
	if json~=nil then
		totalPoint = json4lua_decode( json )
	end
	return totalPoint
end

--获取技能等级信息
function GetSkillLevel( skillId )
	XCLOG( "Enter GetSkillLevel")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&skills&&" .. skillId )
	local level = 0
	if json~=nil then
		level = json4lua_decode( json )
	end
	XCLOG( "skill : " .. skillId .. " level : " .. level )
	return level
end

--获取技能升级所需帮贡
function GetSkillUpgradeCostContri( skillId )
	XCLOG( "Enter GetSkillUpgradeCostContri")
	local skillIndex = SkillInfoIndexTable[ skillId ]
	local skillLevel = SkillInfos[skillIndex].level
	if skillLevel==nil then
		skillLevel = GetSkillLevel( skillId )
	end

	--计算学习/升级下一等级所需帮贡
	local mod1 = GetGlobalSettingsValueByKey( "allianceSkillPointMod1" )
	local mod2 = GetGlobalSettingsValueByKey( "allianceSkillPointMod2" )
	local contriCostMod = 1
	local json = DataCenterGetUserArchiveObjectString( "alliance_skill&&" .. skillId .. "&&pointMod")
	if json~=nil then
		contriCostMod = json4lua_decode( json )
	end

	local contriCost = ( (skillLevel+1) * mod1 + mod2 ) * contriCostMod

	return contriCost
end

--获取技能升级所需粮食
function GetSkillUpgradeCostLiangshi( skillId )
	XCLOG( "Enter GetSkillUpgradeCostLiangshi")
	local skillIndex = SkillInfoIndexTable[ skillId ]
	local skillLevel = SkillInfos[skillIndex].level
	if skillLevel==nil then
		skillLevel = GetSkillLevel( skillId )
	end

	--计算学习/升级下一等级所需粮食
	local mod1 = GetGlobalSettingsValueByKey( "allianceSkillSoulMod1" )
	local mod2 = GetGlobalSettingsValueByKey( "allianceSkillSoulMod2" )
	local liangshiCostMod = 1
	local json = DataCenterGetUserArchiveObjectString( "alliance_skill&&" .. skillId .. "&&soulMod")
	if json~=nil then
		liangshiCostMod = json4lua_decode( json )
	end

	local liangshiCost = ( (skillLevel+1) * mod1 + mod2 ) * liangshiCostMod
	
	return liangshiCost
end

function GetPlayerLiangshi()
	XCLOG( "Enter GetPlayerLiangshi")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&soul" )
	local liangshi = 0
	if json~=nil then
		liangshi = json4lua_decode( json )
	end
	return liangshi
end

function ChangeUIMainViewBG( type )
	local bos = ByteArrayOutputStream()
    bos:writeInt( type )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end
-- *************************************************
-- 其他点击事件处理
-- *************************************************

--返回上一个面板
function OnGoBackButtonPressed( self )
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end
































