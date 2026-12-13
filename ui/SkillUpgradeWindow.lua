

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



-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************

--技能升级成功概率加成开启标志
--如果为true开启升级失败加成，否则开启Vip加成
SKILL_UPGRADE_BY_FAILED_OR_VIP    = true


EFFECT_TYPE_SUCCESS = "UI-shengjichenggong"
EFFECT_TYPE_FAIL = "UI-shengjishibai"

CurTeam = nil
TargetHeroId = nil
ScrollPosition = nil

LoseBattleWindowName = nil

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
    --XCLOG("on show >> ")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitView()
    AnimateOnShowInitialization()
    AnimationOnShow()
    InitBg()
end

function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

end

function onHide()
    LastHero = nil
    FirstHeroKey = nil
    OpenSpecialWindow = nil

    if (CleanGuide) then
        ClearRookieGuideMask()
        CleanGuide = false
    end

    LastCount = 0
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()

    SkillInfoView   = MainWindow_SkillInfoView
    HeroContainer   = MainWindow_HeroContainer

    UpgradeBtn = MainWindow_SkillInfoView_UpgradeBtn
    MaxLevelTip = MainWindow_SkillInfoView_MaxLevelTip

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_HeroContainer
    BackButton = MainWindow_LeftPart_BackButton
    LevelUpEffectView = MainWindow_LevelUpEffectView
    NeedNum = MainWindow_SkillInfoView_NeedItemView_NeedNum
    CurNum = MainWindow_SkillInfoView_NeedItemView_CurNum
    RedCurNum = MainWindow_SkillInfoView_NeedItemView_RedCurNum

    RedCurNum:setHide(true)
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    IconContainer = MainWindow_SkillInfoView_NeedItemView_IconContainer


    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_SEND_SKILL_ITEM, EVENT_SEND_SKILL_ITEM)
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_ON_LOSE_BATTLE, EVENT_UP_FIGHT_ON_LOSE_BATTLE)
    thisGroup:addListenerMsgRange(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME)
    thisGroup:addListenerMsgRange(EVENT_TRANS_DBID,EVENT_TRANS_DBID)



    InitBuff()
    InitXmlAllText()
    InitLuckAddInfo()
    TimerInitialization()

end

LuckOneTimesAddNum = 0
--初试话 LuckOneTimesAddNum
function InitLuckAddInfo(  )
    if (SKILL_UPGRADE_BY_FAILED_OR_VIP == true) then
        MainWindow_SkillInfoView_VipAddedIcon:setSize(75, 21)
        MainWindow_SkillInfoView_VipAddedIcon:setImage("png/ui/windows/SkillUpgradeWindow/luck_add.png")
        MainWindow_SkillInfoView_VipAddedNum:setX( MainWindow_SkillInfoView_VipAddedNum:getX() + 5)
        
        json = DataCenterGetUserArchiveObjectString("global_setting&&upgradeSkillFailAddChance")
        local luckValueData = json4lua_decode(json)
        LuckOneTimesAddNum = luckValueData.value
    end
end

function InitXmlAllText(  )
    MainWindow_SkillInfoView_NeedTitle:setText(GetMultiLang("ml_SkillUpgradeWindow&&upMaterial"))
    MainWindow_SkillInfoView_MaxLevelTip:setText(GetMultiLang("ml_SkillUpgradeWindow&&maxLevel"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_SkillUpgradeWindow&&skillUpgrade"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


LastCount = 0
OpenSpecialWindow = nil
function onEvent(msgid, is)

    --XCLOG("in  onEvent<><><><><><><><> msgid : " .. tostring(msgid))

   	if msgid == EVENT_SEND_HEROID then
        TargetHeroId = is:readUTF8()

    elseif msgid == EVENT_SEND_SKILL_ITEM then
        --技能残页有数量彼变化
        --XCLOG("thisGroup:isHide() : " .. tostring(thisGroup:isHide()))

        if (thisGroup:isHide() == false) then
            return
        end
        --XCLOG("ok in  EVENT_SEND_SKILL_ITEM")
        local len = is:readInt()
        local itemId = nil
        local archiveId = nil
        local archiveData = nil
        local needMinNum = nil
        local count = 0
        for i=1, len do
            archiveId = is:readUTF8()
            archiveData = GetDataCenterInfoTool("UserArchive&&user_item", archiveId)
            if (archiveData ~= nil) then
                itemId = archiveData.itemId
                if (itemId == 3101) then
                    if (needMinNum == nil) then
                        needMinNum = GetItemNeedMaxNum() --GetItemNeedMinNum()
                    end
                    --XCLOG("count   : " .. tostring(count))
                    count = count + GetDataCenterInfoTool("UserArchive&&user_item", archiveId .. "&&count")
                end
            end

        end

        local tmpCount = count - LastCount
        --XCLOG("tmpCount : " .. tostring(tmpCount))
        --XCLOG("count : " .. tostring(count))
        --XCLOG("LastCount : " .. tostring(LastCount))
        --XCLOG("needMinNum : " .. tostring(needMinNum))
        if (needMinNum ~= -1 and (tmpCount >= needMinNum)) then
            --XCLOG(" ShowImproveFightView(IMPROVE_FIGHT_TIP_SKILL_UPGRADE,1 ) ")
            ShowImproveFightView(IMPROVE_FIGHT_TIP_SKILL_UPGRADE)
            LastCount = count
        end

        if (tmpCount < 0) then
            LastCount = count
        end


    elseif msgid == EVENT_GAME_LOG_OUT then
        --XCLOG("<><>EVENT_GAME_LOG_OUT<><> ")
        LastCount = 0

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_UP_FIGHT_ON_LOSE_BATTLE then
        local tmpType = is:readInt()
        LoseBattleWindowName = is:readUTF8()
        CheckCanUpgradeSkillOnLoseBattle()

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        OpenSpecialWindow = is:readUTF8()

    elseif msgid == EVENT_TRANS_DBID then
        FirstHeroKey = is:readUTF8()
        --XCLOG("FirstHeroKey:"..FirstHeroKey)
    end
end


--升级最少需求量
function GetItemNeedMinNum()
    --XCLOG("ok in GetItemNeedMinNum")
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]

    local cardId = nil
    local bigSkillId = nil
    local skillMinLevel = nil
    local skillLevel = nil
    local len = #curTeam
    for i=1, len do

        if (curTeam[i] ~= 0) then
            cardId = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&cardId")

            bigSkillId = GetDataCenterInfoTool("card_base", cardId .. "&&bigSkillId")
            --XCLOG("ok in GetItemNeedMinNum...bigSkillId.." .. tostring(bigSkillId))
            if (bigSkillId ~= nil and bigSkillId ~= 0) then
                skillLevel = GetDataCenterInfoTool("skill_base", bigSkillId .. "&&level")
                --XCLOG("ok in GetItemNeedMinNum...skillLevel.." .. tostring(skillLevel))
                if (skillLevel ~= nil and (skillMinLevel == nil or skillMinLevel > skillLevel)) then
                    skillMinLevel = skillLevel
                end
            end

        end
    end

    if (skillMinLevel == nil) then
        return -1
    end
    --XCLOG("ok in GetItemNeedMinNum...skillMinLevel.." .. tostring(skillMinLevel))
    local materialData = GetDataCenterInfoTool("skill_upgrade", skillMinLevel .. "&&material")
    local needNum = 0
    for key, value in pairs(materialData) do

        needNum = value.value
    end

    --XCLOG("GetItemNeedMinNum   needNum :  " .. tostring(needNum))

    return needNum
end


--升级最大需求量
function GetItemNeedMaxNum()

    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]

    local cardId = nil
    local bigSkillId = nil
    local skillMaxLevel = nil
    local skillLevel = nil
    local len = #curTeam
    for i=1, len do

        if (curTeam[i] ~= 0) then
            cardId = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i] .. "&&cardId")

            bigSkillId = GetDataCenterInfoTool("card_base", cardId .. "&&bigSkillId")
            if (bigSkillId ~= nil and bigSkillId ~= 0) then
                skillLevel = GetDataCenterInfoTool("skill_base", bigSkillId .. "&&level")
                if (skillLevel ~= nil and (skillMaxLevel == nil or (skillMaxLevel < skillLevel and skillLevel < 10))) then
                    skillMaxLevel = skillLevel
                end
            end

        end
    end

    if (skillMaxLevel == nil) then
        return -1
    end

    local materialData = GetDataCenterInfoTool("skill_upgrade", skillMaxLevel .. "&&material")
    local needNum = 0
    for key, value in pairs(materialData) do

        needNum = value.value
    end

    --XCLOG("GetItemNeedMaxNum   needNum :  " .. tostring(needNum))

    return needNum
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0- sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    if (OpenSpecialWindow ~= nil) then

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( OpenSpecialWindow )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

        thisGroup:setHide(true)
    else
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
end



function InitView()

    InitData()
    InitContainer()
    InitInfoView()

    AddHeroToList()
    ShowSkillInfo()
    OnHeroItemClicked()
end


--初始化各数据
function InitData()

    Heros = {}

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_formation")
    local userFormation = nil
    if (jsonStr ~= nil) then
        userFormation = json4lua_decode( jsonStr )
    end
    if (userFormation == nil) then
        userFormation = {}
    end


    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode( jsonStr )

    jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_card")
    if (jsonStr ~= nil) then
        ArchiveHeroData = json4lua_decode( jsonStr )
    end
    if (ArchiveHeroData == nil) then
        ArchiveHeroData = {}
    end

    SetTeamId(userFormation)

    local heroJson = nil
    local heroData = nil
    local value = nil
    HeroArr = {}
    local index = 1

    for key in pairs(ArchiveHeroData) do
        if key ~= "111" then
            value = ArchiveHeroData[key]
            --XCLOG(" one ArchiveHeroData : " .. tostring(json4lua_encode(value)))

            heroJson = DataCenterGetUserArchiveObjectString("card_base&&" .. value.cardId)
            heroData = json4lua_decode( heroJson )

            Heros[key] = heroData

            heroData.archiveId = key
            if (value.teamId == nil) then
                value.teamId = 3
            end

            json = DataCenterGetUserArchiveObjectString("skill_base&&" .. value.bigSkillId)
            if (json ~= nil) then
                -- value.teamId = 4

                HeroArr[index] = heroData
                HeroArr[index].teamId = value.teamId
                HeroArr[index].xp = value.xp
                HeroArr[index].bigSkillId = value.bigSkillId

                index = index + 1
            end
        end

    end

    table.sort(HeroArr, SortHeroFunc)
end


--设置teamid 显示在前面
function SetTeamId(userFormation)


    local curTeamId = userFormation.currId + 1
    local curTeam = userFormation.data[curTeamId]
    local len = #curTeam
    for i=1, len do
        heroData = ArchiveHeroData[tostring(curTeam[i])]
        if (heroData ~= nil and heroData.teamId ~= 1) then

            heroData.teamId = 1
        end
    end

    local curTeam2 = userFormation.partner[curTeamId]
    local len2 = #curTeam2
    for i=1, len2 do
        heroData = ArchiveHeroData[tostring(curTeam2[i])]
        if (heroData ~= nil and heroData.teamId ~= 2) then

            heroData.teamId = 2
        end
    end


end

--排序
function SortHeroFunc(a, b)

    if a.teamId ~= b.teamId then
        return a.teamId < b.teamId
    elseif a.sortId ~= b.sortId then
        return a.sortId < b.sortId
    else
        return a.xp > b.xp
    end

end

--清空list
function InitContainer()
    HeroContainer:deleteAllSubView()
end

--初始化下发技能信息view位置
function InitInfoView()
    if (OldInfoY == nil) then
        OldInfoY = SkillInfoView:getY()
    end

    SkillInfoView:setY(OldInfoY + SkillInfoView:getHeight())
end


HeroLevelLabel = nil
--添加数据到list
function AddHeroToList()
    HeroItemWidth    = 105
    HeroItemHeight   = 105
    GapX             = 10
    GapY             = 10
    RowHeight        = 105
    RowWidth         = 565

    NextItemX        = 0
    HeroListRowY     = 0
    HeroIndex        = 0
    HeroItemOffsetX  = 0
    HeroItemOffsetY  = 0

    HeroData = {}
    HeroLevelLabel = {}

    local i = 1
    local j = 1

    HeroItemOffsetX = 37.5
    local len = #HeroArr

    for k=1, len do

        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, HeroArr[k].archiveId, i .. j, HeroArr[k])

        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX

        j = j + 1

        if (j > 5) then
            HeroItemOffsetX = 37.5
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY

            j = 1
            i = i + 1
        end

    end

    HeroContainer:setSize(HeroContainer:getWidth(), HeroContainer:getHeight())


    if (ScrollPosition ~= nil) then
        --XCLOG("scrollToPosition __ " .. ScrollPosition)
        HeroContainer:setSize(HeroContainer:getWidth(), HeroContainer:getHeight())
        HeroContainer:scrollToPosition(ScrollPosition)
        ScrollPosition = nil

        if (TargetHeroId ~= nil) then
            FirstHeroKey = TargetHeroId
        end
    end

end


--添加一个hero
function AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight,key,ButtonID, data)

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]
    local baseview = AddView( HeroContainer, key, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight, false, false )

    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end

    --XCLOG("AddOneHero  data : " .. tostring(json4lua_encode(data)))

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)
    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then


        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl, true)
    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    if (data.teamId == 1) then
        local SelectPartyIcon = AddImageView(baseview, "partyIcon",58, 0,  41, 43, false, false, false, "png/ui/icons/team_flag.png", true)
    elseif (data.teamId == 2) then
        local NoneSelectPartyIcon = AddImageView(baseview, "partyIcon2",58, 0,  41, 43, false, false, false, "png/ui/icons/partner_flag.png", true)
    end


    local json = DataCenterGetUserArchiveObjectString("skill_base&&" .. data.bigSkillId)

    if (json == nil) then
        baseview:enableBrightnessDecay(0.4)
        return
    end

    local skillData = json4lua_decode( json )
    local levelLabel = AddLabelView( baseview, "levelDes", 0, 87, HeroItemWidth, 20, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, GetMultiLang("ml_SkillUpgradeWindow&&skillLevel") .. skillData.level )
    HeroLevelLabel[tostring(data.archiveId)] = levelLabel


    local ClickButton = AddButtonView( baseview, key, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    ClickButton:setDefaultClick(false)
    HeroData[key] = {}
    HeroData[key].btn = ClickButton

    ClickButton:setOnHoldScript("OnHeroItemHold")
    ClickButton:setButtonOnHoldTime(BUTTON_HOLD_DURATION)



    if FirstHeroKey == nil then
        FirstHeroKey = key
    end

    if (TargetHeroId ~= nil and TargetHeroId == key) then
        ScrollPosition = HeroListRowY - 10
        --XCLOG("ScrollPosition __ " .. ScrollPosition)
    end

end


--点击武侠
function OnHeroItemClicked(btn)
    if (FirstHeroKey ~= nil) then
        btn = HeroData[FirstHeroKey].btn
        FirstHeroKey = nil
    end

    local parentView = btn:getSuper()

    AddImageView(parentView, "clickMark", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, "png/ui/frames/selected_frame.png", true)


    if (LastHero ~= nil) then
        LastHero:deleteSubView("clickMark")
    end

    LastHero = btn:getSuper()

    SetSkillInfo(btn:getTag())
end


--按住武侠
function OnHeroItemHold(btn)
    --XCLOG("ok in OnHeroItemHold")

    local tag = btn:getTag()

    CurHoldHeroId = tag
    ShowHeroDetailInfo()

end


--上移技能信息
function ShowSkillInfo()
    if (SkillInfoView:getY() ~= OldInfoY) then
        SkillInfoView:setPositionTrans(0, OldInfoY + SkillInfoView:getHeight(), 0, OldInfoY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.4, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
    end
end

--下移技能信息
function HideSkillInfo()

    if (SkillInfoView:getY() == OldInfoY) then
        SkillInfoView:setPositionTrans(0, OldInfoY, 0, OldInfoY + SkillInfoView:getHeight(), TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    end
end


--设置技能信息
CUrrentSkillLevel    = 1
function SetSkillInfo(key)

    local data = ArchiveHeroData[key]
    --XCLOG("SetSkillInfo  cur data : " .. tostring(json4lua_encode(data)))

    -- 等级
    local json = DataCenterGetUserArchiveObjectString("skill_base&&" .. data.bigSkillId)

    local skillData = json4lua_decode( json )
    MainWindow_SkillInfoView_CurLevel:setText(GetMultiLang("ml_SkillUpgradeWindow&&curLevel") .. " " .. skillData.level)
    HeroLevelLabel[tostring(data.id)]:setText(GetMultiLang("ml_SkillUpgradeWindow&&skillLevel") .. skillData.level)
    CUrrentSkillLevel = skillData.level

    -- 当前等级介绍
    local desc = GetSkillDescByData(skillData)

    MainWindow_SkillInfoView_CurSkillInfo:setText(desc)
    --MainWindow_SkillInfoView_CurSkillInfo:setPositionTrans(MainWindow_SkillInfoView_CurSkillInfo:getX(), MainWindow_SkillInfoView_CurSkillInfo:getY(), LabelViewPositionX, MainWindow_SkillInfoView_CurSkillInfo:getY(), 
        --TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "onShowComplete", 5)

    -- 技能名称
    MainWindow_SkillInfoView_SkillName:setText(skillData.name)

    if skillData.skill_quality>0 then
        thisGroup:RetainDynamicImage(Skill_Quality_Icon_Srcs[skillData.skill_quality])
        MainWindow_SkillInfoView_SkillQualityIcon:setHide( false )
        MainWindow_SkillInfoView_SkillQualityIcon:setDynamicImage( Skill_Quality_Icon_Srcs[skillData.skill_quality] )
    else
        MainWindow_SkillInfoView_SkillQualityIcon:setHide( true )
    end


    -- 下一等级
    if (skillData.nextLevelId ~= -1) then
        json = DataCenterGetUserArchiveObjectString("skill_base&&" .. skillData.nextLevelId)

        local nextSkillData = json4lua_decode( json )
        MainWindow_SkillInfoView_NextLevel:setText(GetMultiLang("ml_SkillUpgradeWindow&&nextLevel") .. " " .. nextSkillData.level)

        --下一等介绍

        local desc = GetSkillDescByData(nextSkillData)
        MainWindow_SkillInfoView_NextSkillInfo:setText(desc)

        MainWindow_SkillInfoView_NeedItemView:setHide(false)
        UpgradeBtn:setEnable(true)
        UpgradeBtn:enableBrightnessDecay(1)

        MaxLevelTip:setHide(true)
    else

        MainWindow_SkillInfoView_NextLevel:setText("")
        MainWindow_SkillInfoView_NextSkillInfo:setText("")


        MainWindow_SkillInfoView_SuccessRateNum:setText("0%")
        MainWindow_SkillInfoView_VipAddedNum:setText("+0%")
        MainWindow_SkillInfoView_NeedItemView:setHide(true)
        UpgradeBtn:setEnable(false)
        UpgradeBtn:enableBrightnessDecay(0.4)

        MaxLevelTip:setHide(false)
        return
    end


    json = DataCenterGetUserArchiveObjectString("skill_upgrade&&" .. skillData.level)
    local skillUpgradeData = json4lua_decode( json )

    local materialData = nil
    for key, value in pairs(skillUpgradeData.material) do
        materialData = value
    end

    local skillNeedItemId = materialData.id
    local skillNeedItemValue = materialData.value

    --成功率
    MainWindow_SkillInfoView_SuccessRateNum:setText(skillUpgradeData.chance .. "%")


    if (SKILL_UPGRADE_BY_FAILED_OR_VIP == true) then

        -- 额外加成
        local failTimes = 0
        if (data.data ~= nil and data.data.skillFailCount ~= nil) then
            failTimes = data.data.skillFailCount
        end
        --XCLOG("failTimes ..."..failTimes)
        --XCLOG("LuckOneTimesAddNum ..."..LuckOneTimesAddNum)
        MainWindow_SkillInfoView_VipAddedNum:setText(GetMultiLang2("ml_SkillUpgradeWindow&&skillsuccessadd",1,failTimes * LuckOneTimesAddNum * 100 .. "%") )
    else
        --VIP 加成
        local vipLv = DataCenterVipExp2Level(PlayerInfoData.vipPoint)
        json = DataCenterGetUserArchiveObjectString("user_vip&&" .. vipLv)
        local vipData = json4lua_decode(json)
        MainWindow_SkillInfoView_VipAddedNum:setText("+" .. vipData.skillUpgradeRate*100 .. "%")
    end


    local bagItems = nil
    local curNum = nil

    json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if (json == nil) then
        bagItems = {}
    else
        bagItems = json4lua_decode( json )
        if (bagItems ~= nil ) then
            curNum = GetItemCount(bagItems, skillNeedItemId)
        else
            curNum = 0
        end
    end


    if (curNum < skillNeedItemValue) then
        materialNotEnough = true
        RedCurNum:setHide(false)
        CurNum:setHide(true)
    else
        materialNotEnough = false
        RedCurNum:setHide(true)
        CurNum:setHide(false)
    end


    --材料数
    
    NeedNum:setText("/" .. skillNeedItemValue)

    local labelX = NeedNum:getX()
    local TextW = NeedNum:checkLabelStrWidth("/" .. skillNeedItemValue)


    CurNum:setX(labelX - TextW)
    CurNum:setText(tostring(curNum))

    RedCurNum:setX(labelX - TextW)
    RedCurNum:setText(tostring(curNum))

    --材料名称

    json = DataCenterGetUserArchiveObjectString("item_base&&" .. skillNeedItemId)
    local skillNeedItem = json4lua_decode( json )
    MainWindow_SkillInfoView_NeedItemView_NeedName:setText(skillNeedItem.name)

    AddItemIcon(skillNeedItem)

    CurBtnTag = key
    
end



-- BuffType = {}
-- BuffType["5"] = {[1]="增加仇恨", [2]="减少仇恨", [3]=0.01}  --0.01为特殊处理
-- BuffType["7"] = {[1]="增加暴击", [2]="减少暴击", [3]=0.001}
-- BuffType["8"] = {[1]="增加暴击伤害", [2]="减少暴击伤害", [3]=0.01}
-- BuffType["9"] = {[1]="增加气血上限", [2]="减少气血上限", [3]=1}
-- BuffType["10"] = {[1]="增加攻击", [2]="减少攻击", [3]=1}
-- BuffType["11"] = {[1]="增加防御", [2]="减少防御", [3]=1}
-- BuffType["12"] = {[1]="增加回复", [2]="减少回复", [3]=1}
-- BuffType["13"] = {[1]="增加速度", [2]="减少速度", [3]=1}
-- BuffType["14"] = {[1]="持续回血", [2]="持续掉血", [3]=1}
-- BuffType["15"] = {[1]="增加命中", [2]="减少命中", [3]=0.001}
-- BuffType["16"] = {[1]="增加闪避", [2]="减少闪避", [3]=0.001}
-- BuffType["17"] = {[1]="增加抗暴", [2]="减少抗暴", [3]=0.001}
-- BuffType["18"] = {[1]="增加绝对伤害", [2]="减少绝对伤害", [3]=0.01}  --0.01为特殊处理
-- BuffType["19"] = {[1]="增加伤害减免", [2]="减少伤害减免", [3]=0.01}

-- BuffTarget = {}
-- BuffTarget[1] = "自身"
-- BuffTarget[2] = "己方全体"
-- BuffTarget[3] = "敌方"
-- BuffTarget[4] = "敌方全体"

BUFF_TYPE_CHOU_HEN = "5"
BUFF_TYPE_JUE_DUI_SHANG_HAI = "18"
BUFF_TYPE_NU_QI = "20"


--buff文字
function InitBuff(  )
    GetMultiLang("ml_SkillUpgradeWindow&&nextLevel")

    AddText = GetMultiLang("ml_SkillUpgradeWindow&&add")
    DecreaseText = GetMultiLang("ml_SkillUpgradeWindow&&decrease")
    ContinueText = GetMultiLang("ml_SkillUpgradeWindow&&continue")
    
    BuffType = {}
    BuffType["5"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&hatred"), [3]=0.01}
    BuffType["7"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&criticalRate"), [3]=0.001}
    BuffType["8"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&criticalDmg"), [3]=0.001}
    BuffType["9"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&hp"), [3]=1}
    BuffType["10"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&attack"), [3]=1}
    BuffType["11"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&defence"), [3]=1}
    BuffType["13"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&speed"), [3]=1}
    BuffType["12"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&recuperate"), [3]=1}
    BuffType["14"] = {[1]=GetMultiLang("ml_SkillUpgradeWindow&&addHp"), [3]=1}
    BuffType["15"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&hit"), [3]=0.001}
    BuffType["16"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&sideStep"), [3]=0.001}
    BuffType["17"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&againstCritical"), [3]=0.001}
    BuffType["18"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&absoluteDmg"), [3]=0.01}  --0.01为特殊处理
    BuffType["19"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&dmgReduce"), [3]=0.01}
    BuffType["21"] = {[1]=GetMultiLang("ml_SkillUpgradeWindow&&mianYiZhuangTai"), [3]=0.01}
    BuffType["20"] = {[1]=GetMultiLang("ml_SkillUpgradeWindow&&NuQi"), [3]=0.01}
    BuffType["21"] = {[1]="", [3]=0.1}
    BuffType["22"] = {[1]=GetMultiLang("ml_SoulStoneCreateWindow&&dmgAdd"), [3]=0.01}
    BuffType["23"] = {[1]=GetMultiLang("ml_SkillUpgradeWindow&&addHp"), [3]=1}
    BuffType["24"] = {[1]=GetMultiLang("ml_SkillUpgradeWindow&&dmgBack"), [3]=0.01}
    
    BuffTarget = {}
    BuffTarget[1] = GetMultiLang("ml_SkillUpgradeWindow&&self")
    BuffTarget[2] = GetMultiLang("ml_SkillUpgradeWindow&&selfAll")
    BuffTarget[3] = GetMultiLang("ml_SkillUpgradeWindow&&enemy")
    BuffTarget[4] = GetMultiLang("ml_SkillUpgradeWindow&&enemyAll")
    BuffTarget[41] = GetMultiLang("ml_SkillUpgradeWindow&&enemyRandomOne")
    BuffTarget[42] = GetMultiLang("ml_SkillUpgradeWindow&&enemyRandomTwo")
    BuffTarget[43] = GetMultiLang("ml_SkillUpgradeWindow&&enemyRandomThree")
    BuffTarget[44] = GetMultiLang("ml_SkillUpgradeWindow&&enemyRandomFour")
    BuffTarget[45] = GetMultiLang("ml_SkillUpgradeWindow&&enemyRandomFive")

    NewBuffType = {}
    NewBuffType["1"] = GetMultiLang("ml_SkillUpgradeWindow&&chenMo")
    NewBuffType["3"] = GetMultiLang("ml_SkillUpgradeWindow&&chenMo")
    NewBuffType["4"] = GetMultiLang("ml_SkillUpgradeWindow&&xuanYun")
    NewBuffType["5"] = GetMultiLang("ml_SkillUpgradeWindow&&sleep")
    NewBuffType["7"] = GetMultiLang("ml_SkillUpgradeWindow&&seduce")
    NewBuffType["8"] = GetMultiLang("ml_SkillUpgradeWindow&&confuse")
end


--获取技能描述
function GetSkillDescByData(skillData)
    --XCLOG("GetSkillDescByData "..json4lua_encode(skillData))
    local channelId = getChannel()
    local desc1 = ""
    if (skillData.effectValue ~= 0) then
        local str1 = ""
        local str2 = ""
        local str3 = ""
        if (skillData.effectType == 1) then
            str2 = GetMultiLang("ml_SkillUpgradeWindow&&damage")
        elseif (skillData.effectType == 2) then
            str2 = GetMultiLang("ml_SoulStoneCreateWindow&&recuperate")
        end
        str3 = skillData.effectValue*100 .. "%"
        if IsYNPlatformChannel() then
            desc1 = str2.."  "..str3
        else
            desc1 = str2..str3
        end
    end

    local desc2 = ""
    if (skillData.buffId ~= 0) then
        local str1 = ""
        local str2 = ""
        local str3 = ""
        local str4 = ""
        --XCLOG("skillData.buffId: " .. tostring(skillData.buffId))
        local buffData = GetDataCenterInfoTool("buff_base", skillData.buffId)
        local key = tostring(buffData.effectType)
        --XCLOG("buffData: "..tostring(json4lua_encode(buffData)))
        --XCLOG("buffData.effectType " .. key)
        if (buffData.buffType == 3) then
            str1 = NewBuffType[key]
            str2 = buffData.rounds
            str3 = GetMultiLang("ml_SkillUpgradeWindow&&huihe")
            str4 = BuffTarget[3]
            if IsYNPlatformChannel() then
                desc2 = str1.."  "..str4.."  "..str2.."  "..str3
            else
                desc2 = str1..str4..str2..str3
            end
            --XCLOG("OK SHOW desc2  AA str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
        else
            -- {"effectType":6,"buffType":1,"effectValue":0.05,"rounds":2,"icon":"Sudujia_01.png","id":5698}
            --XCLOG("ok in chrisdebug buffData.effectValue:" .. tostring(buffData.effectValue))
            if (buffData.effectValue >= 0) then
                str2 = BuffType[key][1]
                str3 = AddText
                str4 = math.abs(buffData.effectValue) * BuffType[key][3] *100
            else
                str2 = BuffType[key][1]
                str3 = DecreaseText
                str4 = math.abs(buffData.effectValue) * BuffType[key][3] *100
            end
            --XCLOG("OK SHOW desc2  BB str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            if (key ~= BUFF_TYPE_CHOU_HEN and key ~= BUFF_TYPE_JUE_DUI_SHANG_HAI and key ~= BUFF_TYPE_NU_QI) then
                str4 = str4 .. "%"
            end
            --XCLOG("OK SHOW desc2  CC str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            if IsYNPlatformChannel() then
                --XCLOG("desc2    AA::"..desc2)
                desc2 = str3.."  "..str4.."  "..str2
            else
                --XCLOG("desc2    BB::"..desc2)
                desc2 = str2..str3..str4
            end
            --XCLOG("OK SHOW desc2  DD str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            
            --XCLOG("key::"..key)
            --XCLOG("buffData: "..tostring(json4lua_encode(buffData)))
            --XCLOG(" BuffType[key][3]: "..tostring(BuffType[key][3]))
            if key == "14" or key == "23" then
                if (buffData.effectValue >= 0) then
                    --desc2 = "持续回血："..(math.abs(buffData.effectValue) * BuffType[key][3] *100).."%"
                    desc2 = GetMultiLang2("ml_SkillUpgradeWindow&&addHpContinue",1,(math.abs(buffData.effectValue) * BuffType[key][3] *100)) 
                else
                    --desc2 = "持续掉血："..(math.abs(buffData.effectValue) * BuffType[key][3] *100).."%"
                    desc2 = GetMultiLang2("ml_SkillUpgradeWindow&&decreaseHpContinue",1,(math.abs(buffData.effectValue) * BuffType[key][3] *100))
                end
            elseif key == "21" then
                desc2 = BuffType[key][1] .. buffData.rounds .. GetMultiLang("ml_SkillUpgradeWindow&&huihe")
            end
        end
    end

    local desc3 = ""
    if (skillData.buff2Id ~= 0) and (skillData.buff2Id ~= nil) then
        local str1 = ""
        local str2 = ""
        local str3 = ""
        local str4 = ""
        --XCLOG("desc3 buffId2..."..skillData.buff2Id)
        local buffData = GetDataCenterInfoTool("buff_base", skillData.buff2Id)
        --XCLOG("desc3 buffData..."..json4lua_encode(buffData))
        local key = tostring(buffData.effectType)
        if (buffData.buffType == 3) then
            str2 = buffData.rounds
            str3 = GetMultiLang("ml_SkillUpgradeWindow&&huihe")
            str4 = BuffTarget[3]
            if IsYNPlatformChannel() then
                desc3 = str1.."  "..str4.."  "..str2.."  "..str3
            else
                desc3 = str1..str4..str2..str3
            end
        else
            if (buffData.effectValue >= 0) then
                --XCLOG("OK SHOW str2str2 11 " .. "   " .. tostring(key) .."   " .. tostring(AddText) .. "   " .. tostring(buffData.effectValue))
                str2 = BuffType[key][1]
                str3 = AddText

                str4 = math.abs(buffData.effectValue) * BuffType[key][3] *100
                --XCLOG("OK SHOW AA str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            else
                str2 = BuffType[key][1]
                str3 = DecreaseText
                
                str4 = math.abs(buffData.effectValue) * BuffType[key][3] *100
                --XCLOG("OK SHOW BB str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            end
            if IsYN3PlatformChannel() and buffData.effectType == 20 then  -- 20 buff类型为加减怒气
                str4 = math.abs(buffData.effectValue)
            end
            --XCLOG("OK SHOW CC str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            if (key ~= BUFF_TYPE_CHOU_HEN and key ~= BUFF_TYPE_JUE_DUI_SHANG_HAI) then
                if IsYN3PlatformChannel() == false or buffData.effectType ~= 20 then
                    str4 = str4 .. "%"
                end
            end
            --XCLOG("OK SHOW DD str1 : " .. "   " .. tostring(str1) .."   str2:" .. tostring(str2) .. "   str3:" .. tostring(str3) .. " str4:" .. tostring(str4))
            if IsYNPlatformChannel() then
                --XCLOG("OK SHOW DD ..AA ")
                desc3 = str3.."  "..str4.."  "..str2
            else
                --XCLOG("OK SHOW DD ..BB ")
                desc3 = str2..str3..str4
            end

            if key == "14" or key == "23" then
                if (buffData.effectValue >= 0) then
                    --desc2 = "持续回血："..(math.abs(buffData.effectValue) * BuffType[key][3] *100)
                    --XCLOG("OK SHOW EE ..AA BuffType[key][3]:" .. tostring(BuffType[key][3]))
                    desc3 = GetMultiLang2("ml_SkillUpgradeWindow&&addHpContinue",1,(math.abs(buffData.effectValue) * BuffType[key][3] *100)) 
                else
                    --desc2 = "持续掉血："..(math.abs(buffData.effectValue) * BuffType[key][3] *100)
                    --XCLOG("OK SHOW EE ..BB BuffType[key][3]:" .. tostring(BuffType[key][3]))
                    desc3 = GetMultiLang2("ml_SkillUpgradeWindow&&decreaseHpContinue",1,(math.abs(buffData.effectValue) * BuffType[key][3] *100))
                end
            elseif key == "21" then
                --XCLOG("OK SHOW EE ..CC BuffType[key][1]:" .. tostring(BuffType[key][1]))
                desc3 = BuffType[key][1] .. buffData.rounds .. GetMultiLang("ml_SkillUpgradeWindow&&huihe")
            end
        end

    end
    --XCLOG("desc1 ... " .. desc1)
    --XCLOG("desc2 ... " .. desc2)
    --XCLOG("desc2 ... " .. desc3)
    return desc1 .. "  " .. desc2 .. "  " .. desc3
end

--点击升级技能
function OnUpgradeClick()
    local data = Heros[CurBtnTag]
    local json = DataCenterGetUserArchiveObjectString("skill_base&&" .. data.bigSkillId)
    local skillData = json4lua_decode( json )

    if (skillData.level >= 10) then
        return
    end

    if (materialNotEnough == true) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_SkillUpgradeWindow&&materialNotEnough"), nil, nil, nil, nil, false)
        return
    end

    local DataTable = {}
    DataTable[1] = "Card.upgradeSkill"
    DataTable[2] = {ArchiveHeroData[CurBtnTag].id}
    --RequestBackEndToRecordNewGuideStep(DataTable)
    paraTableJsonStr = json4lua_encode( DataTable )
    --XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "UpgradeEnd", 1)

end


--技能升级 技能回调
function UpgradeEnd(msgid, is)


    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    --XCLOG("UpgradeEnd  str : " .. str)

    if (ec == 0) then

        local table = json4lua_decode(str)

        local data = ArchiveHeroData[tostring(CurBtnTag)]


        --失败次数 存入datacenter
        if (data.data == nil) then
            data.data = {}
        end
        data.data.skillFailCount = table.skillFailCount
        --XCLOG("data : " .. tostring(json4lua_encode(data)))

        local writeJson = json4lua_encode( data )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. data.id, writeJson)


        if (table.bigSkillId == data.bigSkillId) then
            --XCLOG("Cur bigSkillId  : " .. data.bigSkillId)
            --XCLOG("New bigSkillId  : " .. table.bigSkillId)
            --ShowFloatMessageOnHomeWindow("升级失败", 1)
             Addeffect(LevelUpEffectView, EFFECT_TYPE_FAIL, 1, "effect", "EffectEnd", false, 0, -50, 1)

            SetSkillInfo(CurBtnTag)
            return
        else
            --ShowFloatMessageOnHomeWindow("升级成功", 1)

             Addeffect(LevelUpEffectView, EFFECT_TYPE_SUCCESS, 1, "effect", "EffectEnd", false, 0, -50, 1)
             -- data.bigSkillId = table.bigSkillId
        end

        local json = DataCenterGetUserArchiveObjectString("skill_base&&" .. data.bigSkillId)
        local skillData = json4lua_decode( json )


        local archiveData = ArchiveHeroData[CurBtnTag]
        archiveData.bigSkillId = skillData.nextLevelId
        local writeJson = json4lua_encode( archiveData.bigSkillId )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. archiveData.id .. "&&bigSkillId", writeJson)

        data.bigSkillId = skillData.nextLevelId
        SetSkillInfo(CurBtnTag)

        local data = ArchiveHeroData[CurBtnTag]
        if (data.teamId == 1) then
            sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
        end


    else

        ShowErrorCodeMessage(ec)

    end
end

--特效播完
function EffectEnd()
    LevelUpEffectView:deleteAllSubView()
end


--添加技能升级需求物品
function AddItemIcon(item)
    IconContainer:deleteAllSubView()
    AddImageView(IconContainer, "icon", 0, 0, 72, 72, false, false, false, "png/item/material/" .. item.icon, true)

end

--获取物品数量
function GetItemCount(bagItems, targetId)
    local count = 0
    if (bagItems ~= nil) then
        for key, value in pairs(bagItems) do

            if (value.itemId == targetId) then

                count = count + value.count
            end
        end
    end

    return count
end

--展示武侠
function ShowHeroDetailInfo()

    --XCLOG(" ok in ShowHeroDetailInfo")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( CurHoldHeroId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )

    local bos3 = ByteArrayOutputStream()
    bos3:writeUTF8( "HeroFullInfoWindow" )
    bos3:writeBool( true )
    bos3:writeBool( true )
    local bis3 = OutputStreamToInputStream( bos3 )
    sendEvent( EVENT_OPEN_WINDOW, bis3, "UIMainView")
end

function ShowFloatMessageOnHomeWindow( contentInfo , duration )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
end


--添加特效
function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -320, 640, 640, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1.2)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 320 + offY)
    else
        TmpParticle:setPosition(320, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

--显示tip
function OnTipShow(btn)
    --XCLOG("CUrrentSkillLevel:"..CUrrentSkillLevel)
    local itemTab = GetDataFromDataCenterByKey("skill_upgrade&&"..CUrrentSkillLevel.."&&material")
    --XCLOG("itemTab:"..tostring(json4lua_encode(itemTab)))
    local itemId = nil
    for k,v in pairs(itemTab) do
        itemId = k
    end

    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local data = json4lua_decode( json )

    ShowToolTipCenter(ITEM_TYPE_TO_RES_PATH[data.type] .. data.icon, data.name, data.desc1, data.id, "SkillUpgradeWindow")
end

--检测当前是否有可以升级技能的武侠
function CheckCanUpgradeSkillOnLoseBattle()

    local sendFlag = false

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelUpgradeSkill")
    local tmpInfo = json4lua_decode( json )

    if level >= tmpInfo.value then

        local needMinNum = GetItemNeedMinNum()
        if (needMinNum ~= -1) then

            --XCLOG("CheckCanUpgradeSkillOnLoseBattle")
            local json = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_item")
            --XCLOG("1")
            local userItem = nil
            if (json ~= nil) then
                userItem = json4lua_decode(json)
            end
            if (userItem == nil) then
                userItem = {}
            end
            --XCLOG("2")

            --XCLOG("needMinNum  : " .. tostring(needMinNum))
            --XCLOG("userItem  : " .. tostring(json4lua_encode(userItem)))

            local len = #userItem
            local tmpData = nil
            for i=1, len do

                tmpData = GetDataCenterInfoTool("UserArchive&&user_item", userItem[i])

                if (tmpData ~= nil and tmpData.itemId == 3101) then
                    if (tmpData.count > needMinNum) then
                        sendFlag = true
                    end
                    break
                end
            end

        end

    
    end


    local bos = ByteArrayOutputStream()
    bos:writeBool( sendFlag )
    bos:writeInt(UP_FIGHT_UPGRADE_SKILL)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)

end



--返回
function OnGoBackButtonPressed()
    AnimationOnHide()
    HideSkillInfo()
end

-- *************************************************
-- onEvent Functions
-- *************************************************











-- *************************************************
-- 新手向导
-- *************************************************
function AnimationOnShowEnd()
    StartNewGuideUpSkill()
end


function StartNewGuideUpSkill()

--[[
    GetNewGuideStep()
    if NewGuideStep ~= NEW_GUIDE_UP_SKILL then
        return
    end
    IntoNewGuideMode()
]]

end



NewGuideStep = nil
function GetNewGuideStep()

    NewGuideStep = 0
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.newGuide then
        NewGuideStep = ClientEventData.newGuide
    else
        ClientEventData.newGuide = 0
    end

end

CleanGuide = false

function IntoNewGuideMode()
    local guideMessage = nil

    if (NewGuideStep == NEW_GUIDE_UP_SKILL) then

        local tx, ty, tw, th, tcx, tcy = GetTargetPos(UpgradeBtn)
        RookieGuideRegisterGroup("SkillUpgradeWindow")
        RookieGuideShowMaskMode4(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty-35)
        guideMessage = GetMultiLang("ml_SkillUpgradeWindow&&guideTip")

        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()

        CleanGuide = true
    end
end



function RequestBackEndToRecordNewGuideStep(dataTable)
    if NewGuideStep == NEW_GUIDE_UP_SKILL then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        dataTable[3] = {obj, NewGuideStepName[NewGuideStep]}
        --local guideData = {}
        --guideData[1] = "User.recordClientEvent"
        --guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        --guideDataJsonStr = json4lua_encode( guideData )
        ----XCLOG( "guideData For Send : " .. guideDataJsonStr )
        --sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end

















