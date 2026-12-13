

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

BTN_TYPE_COPY = "copy"
BTN_TYPE_LINK = "link"

LastWindowName            = nil


TopBtnOnImgs = {}
GangHallAllViews = {}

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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)

    -- 初始化 UserAlliance
    InitData()
    -- 初始化 帮派主页view
    InitView()
    -- 初始化 背景
    InitBg()

    AnimateOnShowInitialization()
    AnimationOnShow()

    InitProxyInfo()
end

function InitProxyInfo()
    local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    XCLOG("OK SHOW ProxyjsonStr "..DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info"))
    
    local uidJson = DataCenterGetCustomData("user_num_uid")
    local userUid = json4lua_decode(uidJson)
    if ProxyjsonStr == nil or GetAllianceProxyBangzhuChannels() == false then
        return
    end
    local ProxyId = json4lua_decode(ProxyjsonStr)
    XCLOG("in InitProxyInfo" ..ProxyId .. "   " .. userUid)
    if ProxyId == 0 then
        return
    elseif tonumber(ProxyId) == tonumber(userUid)  then
        
        EditorBtn:setHide(false)
        EditorBtnLabel:setHide(false)

        ApplicationBtn:setHide(false)
        ApplicationBtnLabel:setHide(false)
        ApplicationOnBtn:setHide(false)

        ApplicationCleanBtn:setHide(false)
        ApplicationCleanBtnLabel:setHide(false)
        MainViewGangPostLabel:setText(GetMultiLang("ml_AllianceHallWindow&&ProxyGangMaster"))
        XCLOG("OK IS Proxy  in InitProxyInfo")
    end

    if PostLabels[tostring(ProxyId)] ~= nil  then
        PostLabels[tostring(ProxyId)]:setText(GetMultiLang("ml_AllianceHallWindow&&ProxyGangMaster"))
    end
    for k,v in pairs(PostLabels) do
        XCLOG("OK SHOW KEY " .. k )
    end
    XCLOG("OK SHOW KEY " .. json4lua_encode(PostLabels))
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
    sendEvent( EVENT_SHOW_CHATINGROOM , nil, "UIMainFrame",true)
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    sendEvent( EVENT_HIDE_CHATINGROOM , nil, "UIMainFrame",true)
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end


-- 退出动画播完  退出该面板
function OnHideTweenComplete( ft, c, ud )
	if WaitingToGoBack == true then
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
		WaitingToGoBack = false
	else
		local bos = ByteArrayOutputStream()
	    bos:writeUTF8( WantOpenWindowName )
	    bos:writeBool( false )
	    bos:writeBool( true )
	    local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	    WantOpenWindowName = nil
	end
end



function onHide()

    AllianceMsgData = nil
    ApplyData = nil
    AllianceMembersData = nil

end

function onLoad()
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    RightPartView = MainWindow_RightPart
    LeftPartView = MainWindow_LeftPart

    TitleLabel = MainWindow_TitleLabel
    TitleLevelLabel = MainWindow_LevelLabel

    GangMainView = MainWindow_RightPart_GangMainView
    GangMainSubView = MainWindow_RightPart_GangMainView_GangMainSubView
    GangMainEditorView = MainWindow_RightPart_GangMainView_GangMainEditorView
    AllianceRankView = MainWindow_RightPart_GangMainView_AllianceRankView
    RankListView = MainWindow_RightPart_GangMainView_AllianceRankView_ListView
    GangNoticeInfo = MainWindow_RightPart_GangMainView_GangMainSubView_GangNoticeInfo
    GangSkillView = MainWindow_RightPart_GangMainView_GangMainSubView_GangSkillView
    MainViewAllianceIcon = MainWindow_RightPart_GangMainView_GangMainSubView_AllianceIcon
    MainViewLevelLabel = MainWindow_RightPart_GangMainView_GangMainSubView_LevelLabel
    MainViewNameLabel = MainWindow_RightPart_GangMainView_GangMainSubView_GangNameLabel
    MainViewMemberLabel = MainWindow_RightPart_GangMainView_GangMainSubView_MemberLabel
    MainViewGangExpLabel = MainWindow_RightPart_GangMainView_GangMainSubView_GangExpLabel
    MainViewGangPostLabel = MainWindow_RightPart_GangMainView_GangMainSubView_GangPostLabel
    MainViewGangContribLabel = MainWindow_RightPart_GangMainView_GangMainSubView_GangContribLabel
    EditorViewAllianceIcon = MainWindow_RightPart_GangMainView_GangMainEditorView_AllianceIcon
    EditorViewJoinConditionLabel = MainWindow_RightPart_GangMainView_GangMainEditorView_JoinConditionLabel
    EditorViewGangNameLabel = MainWindow_RightPart_GangMainView_GangMainEditorView_GangNameLabel
    GangNoticeEditor = MainWindow_RightPart_GangMainView_GangMainEditorView_GangNoticeEditor


    MembersView = MainWindow_RightPart_MembersView
    MembersSubView = MainWindow_RightPart_MembersView_MembersSubView
    MembersListView = MainWindow_RightPart_MembersView_MembersSubView_ListView
    MembersLabel = MainWindow_RightPart_MembersView_MembersLabel

    ApplicationView = MainWindow_RightPart_AllianceMsgView_ApplicationView
    ApplicationListView = MainWindow_RightPart_AllianceMsgView_ApplicationView_ListView
    AllianceMsgList = MainWindow_RightPart_AllianceMsgView_ListView

    TopBtnOnImgs = {}
    TopBtnOnImgs[1] = MainWindow_RightPart_TopBtnOnImg1 
    TopBtnOnImgs[2] = MainWindow_RightPart_TopBtnOnImg2
    TopBtnOnImgs[3] = MainWindow_RightPart_TopBtnOnImg3 

    GangHallAllViews = {}
    GangHallAllViews[1] = MainWindow_RightPart_GangMainView
    GangHallAllViews[2] = MainWindow_RightPart_MembersView
    GangHallAllViews[3] = MainWindow_RightPart_AllianceMsgView


    MainWindow_RightPart_GangMainView_GangMainSubView_LeaveBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_DisbandBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_EditorBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_ShopBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_ConstructionBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_SkillBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_RankBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_AddContribBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainSubView_AddEnergeBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeNameBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeIconBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeConditionBtnLabel:setEnable(false)
    MainWindow_RightPart_GangMainView_GangMainEditorView_SaveGangInfoBtnLabel:setEnable(false)
    MainWindow_RightPart_AllianceMsgView_ApplicationBtnLabel:setEnable(false)
    MainWindow_RightPart_AllianceMsgView_ContribMsgBtnLabel:setEnable(false)
    MainWindow_RightPart_AllianceMsgView_BattleMsgBtnLabel:setEnable(false)
    MainWindow_RightPart_AllianceMsgView_InternalMsgBtnLabel:setEnable(false)

 
    ContribMsgBtn = MainWindow_RightPart_AllianceMsgView_ContribMsgBtn
    BattleMsgBtn = MainWindow_RightPart_AllianceMsgView_BattleMsgBtn
    InternalMsgBtn = MainWindow_RightPart_AllianceMsgView_InternalMsgBtn
    DisbandBtn = MainWindow_RightPart_GangMainView_GangMainSubView_DisbandBtn
    DisbandBtnLabel = MainWindow_RightPart_GangMainView_GangMainSubView_DisbandBtnLabel
    LeaveBtn = MainWindow_RightPart_GangMainView_GangMainSubView_LeaveBtn
    LeaveBtnLabel = MainWindow_RightPart_GangMainView_GangMainSubView_LeaveBtnLabel

    EditorBtn = MainWindow_RightPart_GangMainView_GangMainSubView_EditorBtn
    EditorBtnLabel = MainWindow_RightPart_GangMainView_GangMainSubView_EditorBtnLabel

    ApplicationOnBtn = MainWindow_RightPart_AllianceMsgView_ApplicationOnBtn
    ApplicationBtn = MainWindow_RightPart_AllianceMsgView_ApplicationBtn
    ApplicationBtnLabel = MainWindow_RightPart_AllianceMsgView_ApplicationBtnLabel

    ApplicationCleanBtn = MainWindow_RightPart_AllianceMsgView_JoinCleanBtn
    ApplicationCleanBtnLabel = MainWindow_RightPart_AllianceMsgView_JoinCleanBtnLabel

    BattleMsgOnBtn = MainWindow_RightPart_AllianceMsgView_BattleMsgOnBtn
    BattleMsgBtn = MainWindow_RightPart_AllianceMsgView_BattleMsgBtn
    BattleMsgBtnLabel = MainWindow_RightPart_AllianceMsgView_BattleMsgBtnLabel


    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_RECORD_LAST_WINDOW, EVENT_RECORD_LAST_WINDOW)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_ALLIANCE_ICON, EVENT_CHANGE_ALLIANCE_ICON)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_ALLIANCE_CONDITION, EVENT_CHANGE_ALLIANCE_CONDITION)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_MEMBER_POST, EVENT_CHANGE_MEMBER_POST)
    thisGroup:addListenerMsgRange(EVENT_CHUAN_WEI_BANG_ZHU, EVENT_CHUAN_WEI_BANG_ZHU)
    thisGroup:addListenerMsgRange(EVENT_ALLIANCE_KICK_OUT, EVENT_ALLIANCE_KICK_OUT)
    thisGroup:addListenerMsgRange(EVENT_REFRESH_DONATE_DATA, EVENT_REFRESH_DONATE_DATA)
    thisGroup:addListenerMsgRange(EVENT_ALLIANCE_BUY_ENERGY, EVENT_ALLIANCE_BUY_ENERGY)
    thisGroup:addListenerMsgRange(EVENT_CHANGE_ALLIANCE_NAME, EVENT_CHANGE_ALLIANCE_NAME)
    thisGroup:addListenerMsgRange(EVENT_SHOW_DISSOLVE_ALLIANCE, EVENT_SHOW_DISSOLVE_ALLIANCE)
    thisGroup:addListenerMsgRange(EVENT_LEAVE_ALLIANCE, EVENT_LEAVE_ALLIANCE)


    BattleMsgOnBtn:setHide(true)
    BattleMsgBtn:setHide(true)
    BattleMsgBtnLabel:setHide(true)

    RightPartOldX = RightPartView:getX()
    RightPartOldY = RightPartView:getY()

    InitXmlAllText()
    TimerInitialization()
end

--初始化 xml中的语言
function InitXmlAllText(  )
    MainWindow_RightPart_TopBtnLabel1:setText(GetMultiLang("ml_AllianceHallWindow&&mainTag"))
    MainWindow_RightPart_TopBtnLabel2:setText(GetMultiLang("ml_AllianceHallWindow&&memberTag"))
    MainWindow_RightPart_TopBtnLabel3:setText(GetMultiLang("ml_AllianceHallWindow&&msgTag"))
    MainWindow_RightPart_GangMainView_GangMainSubView_MemberTitle:setText(GetMultiLang("ml_AllianceHallWindow&&memberNum") .. " :")
    MainWindow_RightPart_GangMainView_GangMainSubView_DisbandBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&disband"))
    MainWindow_RightPart_GangMainView_GangMainSubView_LeaveBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&leaveAlliance"))
    MainWindow_RightPart_GangMainView_GangMainSubView_GangNoticeTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceNotice") .. " :")
    MainWindow_RightPart_GangMainView_GangMainSubView_GangExpTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceExp") .. " :")
    MainWindow_RightPart_GangMainView_GangMainSubView_GangPostTitle:setText(GetMultiLang("ml_AllianceHallWindow&&alliancePost") .. " :")
    MainWindow_RightPart_GangMainView_GangMainSubView_GangContribTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceContrib") .. " :")
    MainWindow_RightPart_GangMainView_GangMainSubView_EditorBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceEditor"))
    MainWindow_RightPart_GangMainView_GangMainSubView_ShopBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceShop"))
    MainWindow_RightPart_GangMainView_GangMainSubView_SkillBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&skillInfo"))
    MainWindow_RightPart_GangMainView_GangMainSubView_ConstructionBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceBuild"))
    MainWindow_RightPart_GangMainView_GangMainSubView_RankBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceRank"))
    MainWindow_RightPart_GangMainView_GangMainSubView_AddContribBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&addContrib"))
    MainWindow_RightPart_GangMainView_GangMainSubView_AddEnergeBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&upEnergy"))
    MainWindow_RightPart_GangMainView_GangMainSubView_GangSkillTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceSkill") .. " :")

    MainWindow_RightPart_GangMainView_GangMainEditorView_GangNameTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceName") .. " :")
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeNameBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&change"))
    MainWindow_RightPart_GangMainView_GangMainEditorView_GangIconLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceIcon") .. " :")
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeIconBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&change"))
    MainWindow_RightPart_GangMainView_GangMainEditorView_JoinConditionTitle:setText(GetMultiLang("ml_AllianceHallWindow&&applyCondition") .. " :")
    MainWindow_RightPart_GangMainView_GangMainEditorView_ChangeConditionBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&change"))
    MainWindow_RightPart_GangMainView_GangMainEditorView_NoticeTitle:setText(GetMultiLang("ml_AllianceHallWindow&&allianceNotice") .. " :")
    MainWindow_RightPart_GangMainView_GangMainEditorView_SaveGangInfoBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&save"))

    MainWindow_RightPart_AllianceMsgView_ApplicationBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceApply"))
    MainWindow_RightPart_AllianceMsgView_ContribMsgBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&contribInfo"))
    MainWindow_RightPart_AllianceMsgView_JoinCleanBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceClean"))
    MainWindow_RightPart_AllianceMsgView_InternalMsgBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceInternal"))
    MainWindow_RightPart_AllianceMsgView_BattleMsgBtnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&allianceInfo"))
    MainWindow_RightPart_AllianceMsgView_ApplicationView_NoOneApplicationLabel:setText(GetMultiLang("ml_AllianceHallWindow&&noOneApplication"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


--初始化背景
function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypePVPFairyland )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

end


AllianceDetailData = nil
UserAlliance = nil
-- 初始化 UserAlliance
function InitData(  )
    local json = DataCenterGetCustomData("alliance_detail_data")
    if (json ~= nil) then
        AllianceDetailData = json4lua_decode(json) 
    end
    if (AllianceDetailData == nil) then
        AllianceDetailData = {}
    end

    UserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
    if (UserAlliance == nil) then
        UserAlliance = {}
    end
end


--初始化帮派主页
function InitView()

    InitGangMainView()
    InitopBtn()
end



--点击上方按钮
function OnTopBtnClick( btn )
    local tag = btn:getTag()
    local index = tonumber(tag)

    local len = #TopBtnOnImgs
    for i=1, len do 
        if (i == index) then
            HideSubViewByIndex(i, false)
        else
            HideSubViewByIndex(i, true)
        end
    end
end

-- 初始化 上方按钮 同时确定显示哪个view (帮派主页 成员列表 帮派消息)
function InitopBtn( index )
    if (index == nil) then
        index = 1
    end

    local len = #TopBtnOnImgs
    for i=1, len do 
        if (i == index) then
            HideSubViewByIndex(i, false)
        else
            HideSubViewByIndex(i, true)
        end
    end
end

-- 隐藏 某个view (帮派主页 成员列表 帮派消息)
function HideSubViewByIndex( index, flag )

    if (index == 1) then
        HideGangMainView(flag)
    elseif (index == 2) then
        HideMembersView(flag)
    elseif (index == 3) then
        HideAllianceMsgView(flag)
    end
end

--是否隐藏 帮派主页view
function HideGangMainView( flag )
    TopBtnOnImgs[1]:setHide(flag)
    GangHallAllViews[1]:setHide(flag)

    if (flag == false) then
       ShowGangMainView()
   end
end

--是否隐藏 成员列表view
function HideMembersView( flag )
    TopBtnOnImgs[2]:setHide(flag)
    GangHallAllViews[2]:setHide(flag)

    if (flag == false) then
        ShowMembersView()
    end
end

--是否隐藏 帮派消息view
function HideAllianceMsgView( flag )
    TopBtnOnImgs[3]:setHide(flag)
    GangHallAllViews[3]:setHide(flag)

    if (flag == false) then
        ShowAllianceMsgView()
    end
end



--初始化 帮派主页
function InitGangMainView(  )

    --帮派图标
    SetMainViewAllianceIcon()

    --帮派名称
    SetAllianceName()

    --帮派公告
    SetMainViewNotice()

    --帮派经验
    SetMainViewAllianceXp()

    --帮派职位
    SetMainViewPost()

    --帮派贡献
    SetMainViewDonate()
end

--帮派名称
function SetAllianceName(  )
    MainViewNameLabel:setText(AllianceDetailData.name)
    TitleLabel:setText(AllianceDetailData.name)
end

--帮派职位
function SetMainViewPost(  )
    MainViewGangPostLabel:setText(GetAlliancePostStr(UserAlliance.myPost))

    if (UserAlliance.myPost == 1) then
        -- 隐藏 退帮按钮  显示解散按钮（是帮主）
        DisbandBtn:setHide(false)
        DisbandBtnLabel:setHide(false)

        LeaveBtn:setHide(true)
        LeaveBtnLabel:setHide(true)
    else
        --隐藏解散按钮 显示退帮按钮（不是帮主）
        DisbandBtn:setHide(true)
        DisbandBtnLabel:setHide(true)

        LeaveBtn:setHide(false)
        LeaveBtnLabel:setHide(false)
    end

    if (UserAlliance.myPost == 1 or UserAlliance.myPost == 2) then
        --显示编辑帮派按钮 如果是帮主 或 副帮主
        EditorBtn:setHide(false)
        EditorBtnLabel:setHide(false)

        ApplicationBtn:setHide(false)
        ApplicationBtnLabel:setHide(false)
        ApplicationOnBtn:setHide(false)

        ApplicationCleanBtn:setHide(false)
        ApplicationCleanBtnLabel:setHide(false)
    else
        --隐藏编辑帮派按钮
        EditorBtn:setHide(true)
        EditorBtnLabel:setHide(true)

        ApplicationBtn:setHide(true)
        ApplicationBtnLabel:setHide(true)
        ApplicationOnBtn:setHide(true)

        ApplicationCleanBtn:setHide(true)
        ApplicationCleanBtnLabel:setHide(true)
    end
end

--帮派经验
function SetMainViewAllianceXp(  )
    local level, capacityp = GetAllianceLevelCapacityByXp(tonumber(AllianceDetailData.xp))
    local nextXp = GetDataCenterInfoTool("alliance_level", (level+1) .. "&&xp" )
    if (nextXp == nil) then
        nextXp = GetDataCenterInfoTool("alliance_level", level .. "&&xp" )
    end
    MainViewGangExpLabel:setText(AllianceDetailData.xp .. "/" .. nextXp)


    --帮派等级
    SetAllianceLevel(level)

    --帮派成员  条件
    SetMainViewMemberAndCondition(capacityp)

    --帮派技能
    SetMainViewSkill(level)
end

--帮派等级
OldAllianceLevel = nil
function SetAllianceLevel( level )
    -- local level, capacityp = GetAllianceLevelCapacityByXp(tonumber(AllianceDetailData.xp))
    
    XCLOG("OldAllianceLevel : " .. tostring(OldAllianceLevel))
    if (OldAllianceLevel == nil) then
        OldAllianceLevel = level
        XCLOG("SEND EVENT_CHANGE_ALLIANCE 111111 ")
        sendEvent(EVENT_CHANGE_ALLIANCE, nil, "AllianceLearnSkillWindow", true)
        sendEvent(EVENT_CHANGE_ALLIANCE, nil, "AllianceShopWindow", true)
    end

    --帮派解散或退帮时  会设置为－1
    if (OldAllianceLevel == -1) then

        XCLOG("SEND EVENT_CHANGE_ALLIANCE 111111 ")
        sendEvent(EVENT_CHANGE_ALLIANCE, nil, "AllianceLearnSkillWindow", true)
        sendEvent(EVENT_CHANGE_ALLIANCE, nil, "AllianceShopWindow", true)

    --发送帮派升级通知
    elseif (OldAllianceLevel ~= level) then
        XCLOG("sendEvent  EVENT_ALLIANCE_LEVEL_UP")
        sendEvent(EVENT_ALLIANCE_LEVEL_UP, nil, "AllianceLearnSkillWindow", true)
        sendEvent(EVENT_ALLIANCE_LEVEL_UP, nil, "AllianceShopWindow", true)
    end

    MainViewLevelLabel:setText(level)
    TitleLevelLabel:setText(level)

    OldAllianceLevel = level
end

--帮派贡献
function SetMainViewDonate(  )
    MainViewGangContribLabel:setText(UserAlliance.currPoint .. "/" .. UserAlliance.totalPoint)
end

--帮派图标
function SetMainViewAllianceIcon(  )
    local iconUrl = GetAllianceIconByKey(AllianceDetailData.icon)
    thisGroup:RetainImage(iconUrl)
    MainViewAllianceIcon:setImage(iconUrl)
end


MaxMemberNum = ni
--帮派成员  条件
function SetMainViewMemberAndCondition( curCapacity )
    local memberNum = #AllianceDetailData.members
    local tmplevel = nil
    local capacity = nil
    if (curCapacity ~= nil) then
        capacity = curCapacity
    else
        tmplevel, capacity = GetAllianceLevelCapacityByXp(tonumber(AllianceDetailData.xp))
    end

    MaxMemberNum = capacity

    XCLOG("GetAllianceCondition 1 : " .. tostring(AllianceDetailData.joinCondition))
    local btnText = GetAllianceCondition(AllianceDetailData.joinCondition)
    MainViewMemberLabel:setText(memberNum .. "/" .. capacity .. " （" .. btnText .. "）")

end

--设置帮派公告
function SetMainViewNotice()
    GangNoticeInfo:rtClear()
    local text = AllianceDetailData.bulletin
    XCLOG( "SetMainViewNotice  text : " .. tostring(text) )
    if (text==nil or text == "") then
        text = GetMultiLang("ml_AllianceHallWindow&&noMsgTip")
    end
    GangNoticeInfo:rtAppendText(text, "", 22, FONT_COLOR_DARK_RED)
end


CurSkillLevel = nil
CurSkillArr = {}
--设置帮派技能
function SetMainViewSkill( level )

    if (CurSkillLevel == level) then
        return
    end

    XCLOG("in SetMainViewSkill")
    local data = GetCurAllianceSkills(level)
    CurSkillArr = data
    XCLOG("data : " .. tostring(json4lua_encode(data)))

    local tmpW = 80
    local tmpH = 80
    local tmpX = 0
    local tmpY = 0
    local gapX = 5
    local gapY = 5

    GangSkillView:deleteAllSubView()

    local dataLen = #data 

    for i=0, 5 do
        tmpX = (i % 3) * 91
        if (i == 3) then
            tmpY = 85
        end

        AddOneGangSkill(tmpX+gapX, tmpY+gapY, tmpW, tmpH, data[dataLen], level, dataLen)

        dataLen = dataLen - 1
    end

    GangSkillView:setSize(GangSkillView:getWidth(), GangSkillView:getHeight())
end

--添加单个技能图标
function AddOneGangSkill( itemX, itemY, itemW, itemH, data, curLevel, index )
    local baseview = AddView( GangSkillView, "itembaseview",  itemX,  itemY,  itemW,  itemH, false, false )
    AddImageView(baseview, "icon", 0, 0, itemW, itemH, false, false, false, "png/ui/frames/item_bg.png", true)

    if (data == nil) then
        return
    end

    XCLOG("AddOneGangSkill  data : " .. tostring(json4lua_encode(data)))
    XCLOG("curLevel : " .. curLevel)

    AddImageView(baseview, "icon", 4, 4, 72, 72, false, false, false, "png/item/allianceSkill/" .. data.icon, true)
    if (data.requireLevel > curLevel) then
        baseview:enableBrightnessDecay(0.4)

        AddLabelView(baseview, "lockLevel1", 0, 5, itemW, itemH/2, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, data.requireLevel .. GetMultiLang("ml_AllianceHallWindow&&level"))
        AddLabelView(baseview, "lockLevel2", 0, itemH/2 - 5, itemW, itemH/2, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&unLock"))

    else
        XCLOG("itemW : " .. tostring(itemW))
        XCLOG("itemH : " .. tostring(itemH))
        local btn = AddButtonView( baseview, index, 0, 0, itemW, itemH, "OnSkillItemClick", fontType24, 24, "ffffffff", false, nil, nil, nil, 1)
    end

end

--技能图标点击事件  显示tip
function OnSkillItemClick( btn )
    local key = tostring( btn:getTag() )
    XCLOG("OnSkillItemClick  key : " .. tostring(key))

    local data = CurSkillArr[tonumber(key)]
    local dsec = GetMultiLang( "ml_AllianceLearnSkillWindow&&" .. data.description )
    ShowToolTip(MainWindow, btn,  "png/item/allianceSkill/" .. data.icon, data.name, dsec)

end


--点击 帮派编辑
function OnEditorBtnClick( btn )
    ShowGangEditorView()
end

--显示帮派编辑view
function ShowGangEditorView(  )
    GangMainSubView:setHide(true)
    GangMainEditorView:setHide(false)  
    AllianceRankView:setHide(true)

    SetAllianceIcon(AllianceDetailData.icon)
    SetAllianceCondition(AllianceDetailData.joinCondition)
    EditorViewGangNameLabel:setText(AllianceDetailData.name)
    InitNoticeEditor()
end

--设置默认公告
function InitNoticeEditor(  )
    local text = AllianceDetailData.bulletin
    if (text == "") then
        text = GetMultiLang("ml_AllianceHallWindow&&noMsgTip")
    end
    GangNoticeEditor:setText(text)
end

--显示帮派主页
function ShowGangMainView(  )
    GangMainSubView:setHide(false)
    GangMainEditorView:setHide(true)  
    AllianceRankView:setHide(true) 
end



CurServerTime = 0
AllianceMembersData = nil

--显示成员列表
function ShowMembersView(  )
    MembersView:setHide(false)
    local level, capacity = GetAllianceLevelCapacityByXp(AllianceDetailData.xp)
    local memberNum = #AllianceDetailData.members
    MembersLabel:setText(GetMultiLang("ml_AllianceHallWindow&&memberNum") .. " : " .. memberNum .. "/" .. capacity)

    if (AllianceMembersData == nil) then
        ShowMembersList()
    else

    end

end


--显示帮派成员
function ShowMembersList(  )
    AllianceMembersData = AllianceDetailData.members
    AddMemberToList(AllianceMembersData)
end


PostLabels = {} 
--添加帮派成员列表
function AddMemberToList(data)

    local listBgWidth = 592
    local listBgHeight = 98
    local gapX = 0
    local gapY = 5

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1

    PostLabels = {}
    CurServerTime = DataCenterGetServerTime()
    MembersListView:deleteAllSubView()

    local arr = data --ChangeArrData(data)
    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do

        -- AddOneGangListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil, tag)
        AddOneMemberItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end
    local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    if GetAllianceProxyBangzhuChannels() == false then
        ProxyjsonStr = nil
    end
    if ProxyjsonStr ~= nil then
        local Proxy = json4lua_decode(ProxyjsonStr)
        if PostLabels[tostring(Proxy)] ~= nil then
            PostLabels[tostring(Proxy)]:setText(GetMultiLang("ml_AllianceHallWindow&&ProxyGangMaster"))
        end
    end 

    MembersListView:setSize(MembersListView:getWidth(), MembersListView:getHeight())

end


--添加一个帮派成员
function AddOneMemberItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17

    local listView = MembersListView


    local baseview = AddView( listView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgUrl = ""
    if (data.myPost == 1) then
        bgUrl = "png/ui/windows/AllianceHallWindow/members_bg1.png"
    elseif (data.myPost == 2) then
        bgUrl = "png/ui/windows/AllianceHallWindow/members_bg2.png"
    else
        bgUrl = "png/ui/windows/AllianceHallWindow/gang_list_bg.png"
    end

    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)
    XCLOG("AddOneMemberItem !!! data ：  " .. tostring(json4lua_encode(data)))

    AddImageView(baseview, "levelBg", 90, 10, 42, 43, false, false, false, "png/ui/windows/AllianceHallWindow/member_level_bg.png", true)
    XCLOG("data.level  : " .. tostring(data.level))
    AddLabelView(baseview, "gangLevel", 90, 10, 42, 43, AlignCenter, "Default-20", fontSize20, FONT_COLOR_WHITE, false, data.level)
    XCLOG("data.name  : " .. tostring(data.name))

    local vipPoint = data.vipPoint
    if (vipPoint == nil) then
        vipPoint = 0
    end
    local currVIPLevel = DataCenterVipExp2Level(vipPoint)
    AddLabelView(baseview, "Name1", 137, 10, 100, 48, AlignLeft, fontType24, 24, FONT_COLOR_YELLOW, false, "VIP " .. tostring(currVIPLevel))
    AddLabelView(baseview, "Name2", 217, 10, 100, 48, AlignLeft, fontType24, 24, FONT_COLOR_WHITE, false, data.name)


    local cardData = GetDataCenterInfoTool("card_base", data.currLeader)
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(cardData.talent)
    AddImageView(baseview, "levelBg1", 10, 14, 72, 72, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    if (cardData.resID ~= nil and cardData.resID ~= "") then
        ImageUrl = "png/role/" .. RoleResIDFilter(cardData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
        local heroicon = AddImageView(baseview, "icon", 10, 14, 72, 72, false, false, false, ImageUrl, true)
    end

    AddImageView(baseview, "levelBg2", 6, 10, 80, 80, false, false, false, heroFrameUrl, true)
    local dataType = CARD_ELEMENT_DICT[cardData.elementAttr]
    local elementIcon = AddImageView(baseview, "icon",10, 14,  16, 16, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)

    AddLabelView(baseview, "Num1", 137, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&contrib") .. " :" .. data.totalPoint)
    XCLOG("data.currPoint  : " .. tostring(data.currPoint))
    XCLOG("data.totalPoint  : " .. tostring(data.totalPoint))
    -- AddLabelView(baseview, "Num2", 196, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_WHITE, false, data.currPoint .. "/" .. data.totalPoint)
    -- AddLabelView(baseview, "Num2", 196, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_WHITE, false, )

    local lastLoginStr = getLastLoginStr( roundNumber(CurServerTime - data.lastLogin) )

    XCLOG("data.myPost  : " .. tostring(data.myPost))
    local postLabel = AddLabelView(baseview, "post", 520, 10, 40, 48, AlignRight, fontType24, 24, FONT_COLOR_TOOTH_WHITE, false, GetAlliancePostStr(data.myPost))
    XCLOG("lastLoginStr  : " .. tostring(lastLoginStr))
    AddLabelView(baseview, "post", 520, 58, 40, 30, AlignRight, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&lastLogin") .. ": " .. lastLoginStr)

    PostLabels[tostring(data.uid)] = postLabel

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnMemberItemClick", fontType24, 24, "ffffffff", false)
    btn:setDefaultClick(false)

    XCLOG("AddOneMemberItem  end ..  key : " .. tostring(key))

end

SECOND_2_HOUR_NUM = 3600
SECOND_2_DAY_NUM = 86400
--获取最后一次登录时间
function getLastLoginStr(disTime)

    local lastLoginStr = ""
    if (disTime / SECOND_2_DAY_NUM) > 1 then

        local day = math.floor(disTime / SECOND_2_DAY_NUM)

        if (day >= 7) then
            lastLoginStr = GetMultiLang("ml_AllianceHallWindow&&lastLoginMax")
        else
            lastLoginStr = day .. GetMultiLang("ml_AllianceHallWindow&&lastLoginDay")
        end

    elseif (disTime / SECOND_2_HOUR_NUM) > 1 then

        local hour = math.floor(disTime / SECOND_2_HOUR_NUM)
        lastLoginStr = hour .. GetMultiLang("ml_AllianceHallWindow&&lastLoginHour")

    else

        lastLoginStr = GetMultiLang("ml_AllianceHallWindow&&lastLoginMin")

    end

    return lastLoginStr

end


AllianceMsgData = nil
AllianceContribMsgData = nil
AllianceInternalMsgData = nil
--显示帮派消息view
function ShowAllianceMsgView(  )
    if (AllianceMsgData == nil) then

        GetAllianceAllMsg()
        CleanBtnHide()
        ApplicationView:setHide(true)
    else

    end

end

--获取帮派消息数据
function GetAllianceAllMsg(  )
    local DataTable = {}
    DataTable[1] = "Alliance.getMessages"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceAllMsgEnd", 1)
end

--获取帮派消息 回调
function GetAllianceAllMsgEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetAllianceAllMsgEnd  str : " .. str )

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        AllianceMsgData = tmpTable.msgs
        AllianceContribMsgData = {}
        AllianceInternalMsgData = {}
        for key, value in pairs(AllianceMsgData) do
            if (value.type == 1) then
                table.insert(AllianceContribMsgData, value)
            else
                table.insert(AllianceInternalMsgData, value)
            end
        end

        AddAllianceMsgList(AllianceMsgData)

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)
        
    else
        ShowErrorCodeMessage(ec)
    end
end


--添加玩家申请列表
function AddApplicationListView()
    local listBgWidth = 436
    local listBgHeight = 98
    local gapX = 0
    local gapY = 5

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1

    ApplicationListView:deleteAllSubView()

    local arr = ApplyData --ChangeArrData(data)
    local len = #arr


    local j = 1

    for k=1, len do

        -- AddOneApplicationListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil, tag)
        AddOneApplicationListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY

            j = 1

        end

    end

    ApplicationListView:setSize(ApplicationListView:getWidth(), ApplicationListView:getHeight())    
end



--添加一个玩家申请 到list
function AddOneApplicationListItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, tag)

    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17

    local listView = ApplicationListView


    local baseview = AddView(listView, "itembaseview", itemOffsetX, listRowY, listBgWidth, listBgHeight, false, false)
    local bgUrl = "png/ui/windows/AllianceHallWindow/members_bg3.png"
    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)
    XCLOG("AddOneApplicationListItem !!!  ")


    AddImageView(baseview, "levelBg", 90, 10, 42, 43, false, false, false, "png/ui/windows/AllianceHallWindow/member_level_bg.png", true)
    AddLabelView(baseview, "gangLevel", 90, 10, 42, 43, AlignCenter, "Default-20", fontSize20, FONT_COLOR_WHITE, false, data.level)
    AddLabelView(baseview, "gangName", 137, 10, 100, 48, AlignLeft, fontType24, 24, FONT_COLOR_WHITE, false, data.name)


    local cardData = GetDataCenterInfoTool("card_base", data.currLeader)
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(cardData.talent)
    AddImageView(baseview, "levelBg1", 10, 14, 72, 72, false, false, false, heroBgUrl, true)

    local ImageUrl = ""
    if (cardData.resID ~= nil and cardData.resID ~= "") then
        ImageUrl = "png/role/" .. RoleResIDFilter(cardData.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
        local heroicon = AddImageView(baseview, "icon", 10, 14, 72, 72, false, false, false, ImageUrl, true)
    end

    AddImageView(baseview, "levelBg2", 6, 10, 80, 80, false, false, false, heroFrameUrl, true)
    local dataType = CARD_ELEMENT_DICT[cardData.elementAttr]
    local elementIcon = AddImageView(baseview, "icon",10, 14,  16, 16, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)


    AddLabelView(baseview, "Num1", 90, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&totalFight") .. " :")
    AddLabelView(baseview, "Num2", 170, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_WHITE, false, data.battlePoint)

    AddButtonView( baseview, key, 290, 35, 54, 47, "OnAllowBtnClick", "", 24, "ffffffff", false, nil, "png/ui/windows/AllianceHallWindow/allow_icon.png", nil, 0)
    AddButtonView( baseview, key, 358, 35, 50, 50, "OnDeclineBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalBackground/decline_icon.png", nil, 0)

end


MsgMonth = 0
MsgDay = 0
--添加帮派内政消息
function AddAllianceMsgList( data )

    MsgMonth = 0
    MsgDay = 0
    AllianceMsgList:deleteAllSubView()

    local arr = data
    local posY = 0
    local len = #arr
    for i=1, len do
        posY = AddOneAllianceMsg(posY, arr[i])
    end

    AllianceMsgList:setSize(AllianceMsgList:getWidth(), AllianceMsgList:getHeight())



    -- local listBgWidth = 436
    -- local listBgHeight = 98
    -- local gapX = 0
    -- local gapY = 5

    -- local listRowY = 5
    -- local index = 0
    -- local itemOffsetX  = 0
    -- local itemOffsetY  = 0
    -- local xNum = 1

    -- ApplicationListView:deleteAllSubView()

    -- local arr = ApplyData --ChangeArrData(data)
    -- local len = #arr


    -- local j = 1

    -- for k=1, len do

    --     -- AddOneApplicationListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil, tag)
    --     AddOneApplicationListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
    --     itemOffsetX = itemOffsetX + listBgWidth + gapX

    --     j = j + 1

    --     if (j > xNum) then
    --         itemOffsetX = 0
    --         listRowY = listRowY + listBgHeight + gapY

    --         j = 1

    --     end

    -- end

end


--添加一个帮派内政消息
function AddOneAllianceMsg( posY, data )
    
    local year, month, day, hour, min = DataCenterGetBrokenDownCustomizedTime(data.ts)
    XCLOG("year : " .. tostring(year))
    XCLOG("month : " .. tostring(month))
    XCLOG("day : " .. tostring(day))
    XCLOG("hour : " .. tostring(hour))
    XCLOG("min : " .. tostring(min))

    local fontColorTime = "FF260000"
    local fontColorBlue = "FF074070"
    local fontColorRed = "FF872919"

    local listW = 422
    local rtW = 330
    local fontColor = ""
    XCLOG("data **********"..json4lua_encode(data))
    if (data.type == 1) then
        fontColor = fontColorBlue
    else
        fontColor = fontColorRed
    end

    local baseview = AddView(AllianceMsgList, "itembaseview", 0, posY, listW, 10, false, false)

    local tmpH2 = 0
    if (MsgMonth ~= month or MsgDay ~= day) then
         AddLabelView(baseview, "Num2", 7, 0, 100, 25, AlignLeft, "", 22, fontColorTime, false, GetMultiLang2("ml_OpenServiceActivitysWindow&&time2",2,month,day).. "------------------------------------------" )
         tmpH2 = 30
         MsgMonth = month
         MsgDay = day
    end

    AddLabelView(baseview, "Num2", 7, tmpH2, 100, 25, AlignLeft, "", 22, fontColorTime, false, hour .. ":" .. min)

    local str = ""
    if (data.type == 1) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgAddContrib")
    elseif (data.type == 2) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgPostChange")
    elseif (data.type == 3) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgAddAlliance")
    elseif (data.type == 4) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgLeaveAlliance")
    elseif (data.type == 5) then
        str =  tostring(data.content.target) .. GetMultiLang("ml_AllianceHallWindow&&msgKickOut")
    elseif (data.type == 6) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgNewBoss")
    elseif (data.type == 7) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&msgCreateAlliance")
    elseif (data.type == 8) then
        if data.content.count == nil then
            data.content.count = 0
        end
        str = data.name .. GetMultiLang2("ml_AllianceHallWindow&&allianceGift",2,data.content.coin,data.content.count)
    elseif (data.type == 9) then
        str = data.name .. GetMultiLang("ml_AllianceHallWindow&&openZhiZun")
    elseif (data.type == 10) then
        local name = GetDataFromDataCenterByKey("item_base&&"..data.content.itemId.."&&name")
        str = GetMultiLang2("ml_AllianceHallWindow&&jingpai",4,data.name,data.content.petPoint,name,data.content.count)
    elseif (data.type == 11) then
        str = GetMultiLang2("ml_AllianceHallWindow&&TreasureBowlMessage",2,data.name,data.content.silver)
    elseif (data.type == 12 and GetAllianceProxyBangzhuChannels() == true) then
        if data.content.type == 1 then
            str = GetMultiLang2("ml_AllianceHallWindow&&ProxyGangMasterRetiring",1,tostring(data.content.name))
        elseif data.content.type == 2 then
            str = GetMultiLang2("ml_AllianceHallWindow&&ProxyGangMasterTakeoffice",1,tostring(data.content.name))
        end
    end



    local tmpRt = AddRichTextView( baseview, "des", 80, tmpH2, rtW, 0, true,"", 22, fontColor, false, "" )
    tmpRt:rtClear()
    local tmpH = tmpRt:rtAppendText(str, "", 22, fontColor)
    tmpRt:setSize(rtW, tmpH)
    baseview:setSize(listW, tmpH+tmpH2)
    local curY = posY + tmpH + tmpH2 + 10

    return curY

end



--点击捐献帮贡按钮
function OnAddContribBtnClick(  )
    XCLOG(" in OnAddContribBtnClick")
    sendEvent(EVENT_SHOW_ADD_CONTRIB_VIEW, nil, "AllianceTipWindow", true)
end

--点击强身按钮
function OnAddEnergeBtnClick(  )
    XCLOG(" in OnAddEnergeBtnClick")
    sendEvent(EVENT_SHOW_ADD_ENERGY_VIEW, nil, "AllianceTipWindow", true)
end

--点击修改帮名按钮
function OnChangeNameBtnClick(  )
    XCLOG(" in OnChangeNameBtnClick ")
    sendEvent(EVENT_SHOW_CHANGE_GANG_NAME_VIEW, nil, "AllianceTipWindow", true)
end

--点击修改帮派图标按钮
function OnChangeIconBtnClick(  )
    XCLOG(" in OnChangeIconBtnClick ")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllianceHallWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_CHANGE_GANG_ICON_VIEW, bis, "AllianceTipWindow", true)
end


--点击入帮条件按钮
function OnChangeConditionClick(  )
    XCLOG(" in OnChangeConditionClick")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllianceHallWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW, bis, "AllianceTipWindow", true)
end


CurClickMemberIndex = nil
--点击帮派成员按钮
function OnMemberItemClick( btn )
    XCLOG(" in OnMemberItemClick")

    local index = tonumber(btn:getTag())
    CurClickMemberIndex = index
    GetMemberDetailData(index)
end

--获取帮派成员详情
function GetMemberDetailData( index )

    MainWindow:setEnable(false)

    local data = AllianceDetailData.members[index]

    local DataTable = {}
    DataTable[1] = "User.viewUserDetail"
    DataTable[2] = {data.uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetMemberDetailDataEnd", 1)
end


--获取帮派成员详情  回调
function GetMemberDetailDataEnd( msg, is )
    
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetMemberDetailDataEnd  str : " .. str )

    if (ec == 0) then

        DataCenterSetupTmpDataBase(str)

        ShowMemberDetailInfo()
    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end


--显示帮派成员详情
function ShowMemberDetailInfo(  )

    local data = AllianceDetailData.members[CurClickMemberIndex]

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(data) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_MEMBER_DETAIL_INFO_VIEW, bis, "AllianceTipWindow", true)
end



--点击 入帮申请 按钮
function OnApplicationBtnClick(  )
    local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    local ProxyId
    if ProxyjsonStr == nil or GetAllianceProxyBangzhuChannels() == false then
        ProxyId = 0
    else
        ProxyId = json4lua_decode(ProxyjsonStr)
    end

    local uidJson = DataCenterGetCustomData("user_num_uid")
    local userUid = json4lua_decode(uidJson)
    XCLOG("OK SHOW proxyId and uid " .. ProxyId  .. "  " ..userUid )

    if (UserAlliance.myPost ~= 1 and UserAlliance.myPost ~= 2) and tonumber(ProxyId) ~= tonumber(userUid) then
        XCLOG("OK SHOW OnApplicationOnBtnClick return")
        return
    end
    
    ApplicationBtn:setHide(true)
    ApplicationView:setHide(false)
    ShowApplicationView()

    InternalMsgBtn:setHide(false)
    ContribMsgBtn:setHide(false)

    AddAllianceMsgList(AllianceMsgData)
end


--点击 按下状态的 入帮申请按钮
function OnApplicationOnBtnClick(  )
    local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    local ProxyId
    if ProxyjsonStr == nil or GetAllianceProxyBangzhuChannels() == false then
        ProxyId = 0
    else
        ProxyId = json4lua_decode(ProxyjsonStr)
    end

    local uidJson = DataCenterGetCustomData("user_num_uid")
    local userUid = json4lua_decode(uidJson)
    XCLOG("OK SHOW proxyId and uid " .. ProxyId  .. "  " ..userUid )
    if (UserAlliance.myPost ~= 1 and UserAlliance.myPost ~= 2) and tonumber(ProxyId) ~= tonumber(userUid)  then
        XCLOG("OK SHOW OnApplicationOnBtnClick return")
        return
    end
    CleanBtnHide()
    ApplicationBtn:setHide(false)
    ApplicationView:setHide(true)
end


--点击 捐献详情按钮
function OnContribMsgBtnClick(  )
    ContribMsgBtn:setHide(true)

    InternalMsgBtn:setHide(false)
    OnApplicationOnBtnClick()

    AddAllianceMsgList(AllianceContribMsgData)
end

--点击 按下状态的 捐献详情按钮
function OnContribMsgOnBtnClick(  )
    ContribMsgBtn:setHide(false)

    AddAllianceMsgList(AllianceMsgData)
end


--点击 帮战信息按钮
function OnBattleMsgBtnClick(  )
    BattleMsgBtn:setHide(true)
end

--点击 按下状态的 帮战信息按钮
function OnBattleMsgOnBtnClick(  )
    BattleMsgBtn:setHide(false)
end


--点击 帮派内政 按钮
function OnInternalMsgBtnClick(  )
    InternalMsgBtn:setHide(true)

    ContribMsgBtn:setHide(false)
    OnApplicationOnBtnClick()

    AddAllianceMsgList(AllianceInternalMsgData)
end

--点击 按下状态的 帮派内政按钮
function OnInternalMsgOnBtnClick(  )
    InternalMsgBtn:setHide(false)

    AddAllianceMsgList(AllianceMsgData)
end


-- 通过事件回调参数  设置帮派图标
function ChangeAllianceIcon( is )
    local iconKey = is:readUTF8()
    SetAllianceIcon(iconKey)
end

CurSelectIconId = nil
--设置帮派图标
function SetAllianceIcon( iconKey )
    local iconUrl = GetAllianceIconByKey(iconKey)
    thisGroup:RetainImage(iconUrl)
    EditorViewAllianceIcon:setImage(iconUrl)
    CurSelectIconId = iconKey
end


-- 通过事件回调参数  改变入帮条件
function ChangeAllianceCondition( is )
    local key = is:readUTF8()
    XCLOG("ChangeAllianceCondition ___ key : " .. tostring(key))
    SetAllianceCondition(key)
end

CurSelectConditionId = nil
--设置入帮条件
function SetAllianceCondition( id )
    XCLOG("CurSelectConditionId  id : " .. tostring(id))
    local labelText = GetAllianceCondition(id)

    XCLOG("labelText  :  " .. tostring(labelText))

    EditorViewJoinConditionLabel:setText(labelText)
    CurSelectConditionId = id
end


ApplyData = nil
--显示入帮申请列表
function ShowApplicationView(  )

    if (ApplyData == nil) then
        GetApplyData()
    else

    end
end

--获得入帮申请 数据
function GetApplyData(  )
    local DataTable = {}
    DataTable[1] = "Alliance.getApplys"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetApplyDataEnd", 1)
end

--获得 入帮申请 数据   回调
function GetApplyDataEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetApplyDataEnd  str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        ApplyData = tmpTable.msgs
        if (ApplyData == nil) then
            ApplyData = {}
        end
        if #ApplyData == 0 then 
            MainWindow_RightPart_AllianceMsgView_ApplicationView_NoOneApplicationLabel:setHide(false)
            CleanBtnHide()
        else
            MainWindow_RightPart_AllianceMsgView_ApplicationView_NoOneApplicationLabel:setHide(true)
            CleanBtnshow() 
        end

        --添加到入帮申请列表
        AddApplicationListView()

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end

function CleanBtnHide()
    ApplicationCleanBtn:setHide(true)
    ApplicationCleanBtnLabel:setHide(true)
end
function CleanBtnshow()
    ApplicationCleanBtn:setHide(false)
    ApplicationCleanBtnLabel:setHide(false)
end
--点击退出帮会
function OnLeaveBtnClick(  )

    if UserAlliance.myPost == 1 then
        --解散..
        DisbandAlliance()
    else
        LeaveAlliance()
    end
end


--点击解散帮派 按钮
function DisbandAlliance(  )
    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&checkDisband"), GetMultiLang("ml_AllianceHallWindow&&disband"), nil, DisbandAllianceStart1, nil)
end

--解散帮派 显示二级确认面板
function DisbandAllianceStart1() 
    sendEvent(EVENT_SHOW_CHECK_DISSOLVE_ALLIANCE, nil, "AllianceTipWindow", true)
end


--调用 解散帮派接口
function DisbandAllianceStart2(  )
    local DataTable = {}
    DataTable[1] = "Alliance.dissolveAlliance"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "DisbandAllianceEnd", 1)
end

--解散帮派接口 回调
function DisbandAllianceEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "DisbandAllianceEnd  str : " .. str )

    if (ec == 0) then

        OldAllianceLevel = -1
        --重新设置user_alliance
        SetUserAlliance()
        --通知 FairyLand 下次进入 需要刷新数据
        sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&allianceNotExist"), nil, nil, nil, nil, false)
        --退出该面板
        OnGoBackButtonPressed()

        --更新解散帮派时间
        local currentTime = DataCenterGetServerTime()
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&quit_alliance_time", json4lua_encode(currentTime))
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end

--退出帮派
function LeaveAlliance(  )
    if IsCanExitAllianceInCityBattle() == false then
        ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&notLeaveAllianceInCityBattle"), 2)
        return
    end
    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&checkLeaveAlliance"), GetMultiLang("ml_AllianceHallWindow&&leave"), nil, LeaveAllianceStart, nil)
end

--调用 退出帮派 接口
function LeaveAllianceStart(  )
    local DataTable = {}
    DataTable[1] = "Alliance.quitAlliance"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "LeaveAllianceEnd", 1)
end

-- 退出帮派接口 回调
function LeaveAllianceEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "LeaveAllianceEnd  str : " .. str )
    XCLOG( "ec  : " .. ec )

    if (ec == 0) then
        local BackData
        if str ~= nil then
            BackData = json4lua_decode(str)
        else
            BackData = {}
        end
        if BackData.flag ~= nil and tonumber(BackData.flag) == 0  then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&signUpAlliBattleDropOut"), nil, nil, nil, nil, false)
            return
        end
        OldAllianceLevel = -1
        --重新设置user_alliance
        SetUserAlliance()
        --通知 FairyLand 下次进入 需要刷新数据
        sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&hasLeaveMsg"), nil, nil, nil, nil, false)
        --退出该面板
        OnGoBackButtonPressed()
        AllianceRankData = nil

        --更新退帮时间
        local currentTime = DataCenterGetServerTime()
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&quit_alliance_time", json4lua_encode(currentTime))

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end

--设置user_alliance
function SetUserAlliance()
    local userAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
    userAlliance.allianceId = 0
    userAlliance.myPost = 0
    userAlliance.joinTime = 0

    DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(userAlliance))
end

--编辑公告 弹出键盘时
function OnNoticeKeyboardShow()
    XCLOG("ok in OnNoticeKeyboardShow " .. GangNoticeEditor:getText())
    RightPartView:setPositionTrans(RightPartOldX, RightPartOldY, RightPartOldX, RightPartOldY-180, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
end

--编辑公告结束 键盘消失时
function OnNoticeKeyboardHide()
    RightPartView:setPositionTrans(RightPartOldX, RightPartOldY-180, RightPartOldX, RightPartOldY, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CIRC, TWEEN_DIR_EASEOUT, 0.3, 0, "", "", "", 0)
end

--调用修改帮派信息按钮
function OnChangeAllianceInfoClick(  )
    local DataTable = {}
    DataTable[1] = "Alliance.updateAlliance"
    DataTable[2] = {CurSelectIconId, CurSelectConditionId, GangNoticeEditor:getText()}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnChangeAllianceInfoClickEnd", 1)    
end

--调用修改帮派信息的回调
function OnChangeAllianceInfoClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnChangeAllianceInfoClickEnd  str : " .. str )

    if (ec == 0) then
        local strTab = json4lua_decode(str)
        if strTab.flag == 0 then
            --本地写入最新帮派编辑后的信息
            AllianceDetailData.icon = CurSelectIconId
            AllianceDetailData.joinCondition = CurSelectConditionId
            AllianceDetailData.bulletin = GangNoticeEditor:getText()

            DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", json4lua_encode(AllianceDetailData))

            -- 刷新帮派图标
            SetMainViewAllianceIcon()
            -- 刷新帮派成员
            SetMainViewMemberAndCondition()
            -- 刷新帮派公告
            SetMainViewNotice()
            ShowFloatMessage( GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), 1 )
            -- 返回帮派主页
            OnGoBackButtonPressed()

            sendEvent(EVENT_REFRESH_HEADER_ALLIANCE, nil, "Header",true)
        elseif strTab.flag == 2 then
            ShowFloatMessage( "帮派信息中含有非法字符。", 1 )
        else
            ShowFloatMessage("帮派信息修改不成功。" , 1 )
        end
        

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end


CurClickApplyDataIntex = nil
--点击 允许加入该帮派
function OnAllowBtnClick( btn )

    local curMemberNum = #AllianceDetailData.members
    if (curMemberNum >= MaxMemberNum) then
        --帮派已满员
        ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&memberMax"), 1)
        return
    end

    local index = tonumber(btn:getTag())
    local uid = ApplyData[index].uid
    CurClickApplyDataIntex = index

    local DataTable = {}
    DataTable[1] = "Alliance.acceptApply"
    DataTable[2] = {uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnAllowBtnClickEnd", 1)
end


--通过入帮申请  的回调
function OnAllowBtnClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnAllowBtnClickEnd  str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)

        if (tmpTable.flag == 3) then
            --满员
            ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&memberMax"), 1)
        else

            if (tmpTable.flag == 0) then
                --已经通过了
                ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&applyThrough"), 1)
            elseif (tmpTable.flag == 1) then
                --不存在的请求
                ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&applyNotExist"), 1)
            elseif (tmpTable.flag == 2) then
                --该玩家已有帮派
                ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&applyerHasAlliance"), 1)
            end
            table.remove(ApplyData, CurClickApplyDataIntex)
            AddApplicationListView()

            sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)

        end

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end


--拒绝入帮申请
function OnDeclineBtnClick( btn )

    local index = tonumber(btn:getTag())
    local uid = ApplyData[index].uid
    CurClickApplyDataIntex = index

    local DataTable = {}
    DataTable[1] = "Alliance.denyApply"
    DataTable[2] = {uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnDeclineBtnClickEnd", 1)

end

--调用 拒绝入帮申请 的回调
function OnDeclineBtnClickEnd(  msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnDeclineBtnClickEnd  str : " .. str )

    if (ec == 0) then

        table.remove(ApplyData, CurClickApplyDataIntex)
        AddApplicationListView()

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end


--设置指定成员 帮派职位
function SetMemberNewPost( is )
    local uid = is:readInt()
    local post = is:readInt()

    local postStr = GetAlliancePostStr(post)
    PostLabels[tostring(uid)]:setText(postStr) 

    local members = AllianceDetailData.members
    local len = #members
    for i=1, len do
        if (members[i].uid == tostring(uid)) then
            members[i].myPost = post
            break
        end
    end

    ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&hasChangeTo") .. " " .. postStr, 1)
end


--传位
function PassToWang( is )
    local uid = is:readInt()

    local json = DataCenterGetCustomData("user_num_uid")
    local myUid = json4lua_decode(json)

    local members = AllianceDetailData.members
    local len = #members
    for i=1, len do
        if (members[i].uid == tostring(uid)) then
            members[i].myPost = 1

        elseif (members[i].uid == tostring(myUid)) then
            members[i].myPost = 10

        end
    end

    AddMemberToList(AllianceMembersData)

    UserAlliance.myPost = 10
    AllianceDetailData.myPost = 10
    DataCenterSetCustomData("alliance_detail_data", json4lua_encode(AllianceDetailData))

    DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance&&myPost", 10)
    

    ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&passSuccess"), 1)
end

--踢出成员
function KickOutMembers( is )
    local uid = is:readInt()
    local members = AllianceDetailData.members
    local len = #members 

    for i=1, len do
        if (members[i].uid == tostring(uid)) then
            table.remove(members, i)
            break
        end
    end

    AddMemberToList(AllianceMembersData)
    DataCenterSetCustomData("alliance_detail_data", json4lua_encode(AllianceDetailData))

    ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&hasKickOut"), 1)
end

--捐献了 需刷新数据 
function RefreshDonateData(  )
    InitData()
    -- 帮派经验
    SetMainViewAllianceXp()
    -- 帮派贡献
    SetMainViewDonate()

    AllianceRankData = nil
end

--强身
function AllianceBuyEnergy(  )
    InitData()
    SetMainViewDonate()
end

--获取当前帮派技能
function GetCurAllianceSkills( level )
    local skillData = GetDataCenterInfoTool("alliance_skill")
    local arr = ChangeArrOnSkill(skillData)

    local skillArr = {}
    local len = #arr
    for i=1, len do
        if (arr[i].requireLevel > level) then
            table.insert(skillArr, arr[i])
            break
        else
            table.insert(skillArr, arr[i])
        end
    end

    return skillArr
end


--改变技能数据 到 arr
function ChangeArrOnSkill(data)

    local arr = {}
    local index = 1
    for key, value in pairs(data) do

        arr[index] = value
        index = index + 1
    end

    table.sort(arr, SortDataByRequireLevel)
    return arr
end

--排序
function SortDataByRequireLevel(a, b)

    return a.requireLevel < b.requireLevel
end


--改变帮派名称
function ChangeAllianceName(  )
    InitData()
    SetAllianceName()
    OnGoBackButtonPressed()
end


AllianceRankData = nil
--点击 帮派风云榜
function OnRankBtnClick(  )
    GangMainEditorView:setHide(true)
    GangMainSubView:setHide(true)
    AllianceRankView:setHide(false)

    if (AllianceRankData == nil) then
        GetAllianceRankData()
    else

    end
end

--获取风云榜数据
function GetAllianceRankData(  )
    local DataTable = {}
    DataTable[1] = "Alliance.getAllianceRank"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllianceRankDataEnd", 1)
end

--获取风云榜数据  回调
function GetAllianceRankDataEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetAllianceRankDataEnd str : " .. str )

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        AllianceRankData = GetRandDataByXp(tmpTable)

        ShowRankListView(AllianceRankData)

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)
    else

        ShowErrorCodeMessage(ec)
    end
end


function GetRandDataByXp( data )
    table.sort(data, SortByXp)
    return data
end

--根据经验排序
function SortByXp( a, b )
    return tonumber( a.xp ) > tonumber( b.xp )
end


--显示风云榜
function ShowRankListView(data)
    local listBgWidth = 592
    local listBgHeight = 98
    local gapX = 0
    local gapY = 5

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1


    RankListView:deleteAllSubView()

    local arr = data 
    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do


        AddOneRankListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    RankListView:setSize(RankListView:getWidth(), RankListView:getHeight())

end


--添加风云榜中的一条帮派信息
function AddOneRankListItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17


    local baseview = AddView( RankListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgUrl = "png/ui/windows/AllianceHallWindow/gang_list_bg.png"
    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)
    XCLOG("AddOneRankListItem !!!  data :   " .. tostring(json4lua_encode(data)) )

    local level, capacity = GetAllianceLevelCapacityByXp(data.xp)

    local allianceIconUrl = GetAllianceIconByKey(data.icon)
    AddImageView(baseview, "icon", 13, 14, 72, 72, false, false, false, allianceIconUrl)

    AddImageView(baseview, "icon", 90, 7, 41, 48, false, false, false, "png/ui/windows/AllianceHallWindow/gang_level_icon.png")
    AddLabelView(baseview, "gangLevel", 90, 13, 41, 30, AlignCenter, "", fontSize20, FONT_COLOR_WHITE, false, level)
    AddLabelView(baseview, "gangName", 137, 10, 100, 48, AlignLeft, fontType24, 24, FONT_COLOR_TOOTH_WHITE, false, data.name)
    AddLabelView(baseview, "roleNum", 93, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&allianceExp") .. " : " .. data.xp)


    AddLabelView(baseview, "roleNum2", 460, 58, 100, 30, AlignRight, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&memberNum") .. " : " .. data.memberNum .."/" .. capacity)

    --AddLabelView(baseview, "roleNum3", 460, 15, 100, 30, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2("ml_AllianceHallWindow&&rankPost",1,key))
    AddLabelView(baseview, "roleNum3", 460, 15, 100, 30, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2("ml_AllianceHallWindow&&rank",1,key))
    --AddLabelView(baseview, "roleNum3", 460, 10, 100, 30, AlignCenter, "Default-30", 30, FONT_COLOR_TOOTH, false, key)
    -- local rtText = AddRichTextView(baseview, "ranking", 470, 10, 100, 30, AlignCenter, fontType20, 20, FONT_COLOR_TOOTH_WHITE, false, "")
    -- rtText:rtClear()
    -- rtText:rtAppendText("第 ",fontType20,20,"ffffffff")
    -- rtText:rtAppendText(tostring(key),"Default-30",30,"ffffffff")
    -- rtText:rtAppendText(" 名",fontType20,20,"ffffffff")

end


--点击 帮派商店
function OnShopBtnClick(  )
    ShowWindowByName("AllianceShopWindow")
end

--点击 帮派技能
function OnSkillBtnClick(  )
    ShowWindowByName("AllianceLearnSkillWindow")
end


--刷新  已经不在帮派
function RefreshHasLeaveAlliance(  )
    sendEvent(EVENT_LEAVE_ALLIANCE, nil, "FairyLand", true)

    WantOpenWindowName = "FairyLand"
    WaitingToGoBack = false
    AnimationOnHide()
end

-- 刷新 数据有变化 或已经不在帮派
function DataErrorNeedRefresh(  )
    sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)

    WantOpenWindowName = "FairyLand"
    WaitingToGoBack = false
    AnimationOnHide()
end

--设置离帮状态
function SetLeaveAllianceInfo(  )
    OldAllianceLevel = -1
end



-- 点击返回
function OnGoBackButtonPressed()

    if (GangMainEditorView:isHide() == false) then
        GangMainEditorView:setHide(true)
        GangMainSubView:setHide(false)
        AllianceRankView:setHide(true)
        return
    end

    if (AllianceRankView:isHide() == false) then
        GangMainEditorView:setHide(true)
        GangMainSubView:setHide(false)
        AllianceRankView:setHide(true)
        return
    end

	WaitingToGoBack = true
    AnimationOnHide()
end

function OnAllianceJoinClean( self )
    XCLOG("一键清理")
    ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&okToCleanApplication"), nil, nil, OkToCleanApplication, nil, true)
    --刷新帮派申请信息
    
end

function OkToCleanApplication()
    --调用一键清理的接口
    local DataTable = {}
    DataTable[1] = "Alliance.denyAllApply"
    local paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CleanApplicationCallBack", 1)
end

function CleanApplicationCallBack( msg , is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("ec:"..ec)
    if (ec == 0) then
        GetApplyData()
        AllianceMsgList:deleteAllSubView()
    end
end

function OnConstructionBtnClick( self )
    XCLOG("AllianceShopWindow......z")
    sendEvent( EVENT_OPEN_ALLIANCE_SHOP_TREASURE_BOWL, nil, "AllianceShopWindow")
    ShowWindowByName( "AllianceShopWindow" , true )
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then
        OldAllianceLevel = nil

   	elseif msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()

    elseif msgid == EVENT_CHANGE_ALLIANCE_ICON then
        --修改帮派图标
        ChangeAllianceIcon(is)

    elseif msgid == EVENT_CHANGE_ALLIANCE_CONDITION then
        --修改入帮条件
        ChangeAllianceCondition(is)

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_CHANGE_MEMBER_POST then
        --修改帮派职位
        SetMemberNewPost(is)    

    elseif msgid == EVENT_CHUAN_WEI_BANG_ZHU then
        --传位帮主
        PassToWang(is)

    elseif msgid == EVENT_ALLIANCE_KICK_OUT then
        --踢出帮派
        KickOutMembers(is)

    elseif msgid == EVENT_REFRESH_DONATE_DATA then
        --捐献帮贡
        RefreshDonateData()

    elseif msgid == EVENT_ALLIANCE_BUY_ENERGY then
        --强身
        AllianceBuyEnergy()   

    elseif msgid == EVENT_CHANGE_ALLIANCE_NAME then
        --修改帮派名称
        ChangeAllianceName() 

    elseif msgid == EVENT_SHOW_DISSOLVE_ALLIANCE then
        --解散帮派
        DisbandAllianceStart2()

    elseif msgid == EVENT_LEAVE_ALLIANCE then
        --离开帮派
        SetLeaveAllianceInfo()

    end
end

--攻城战期间不可退出帮派 解决攻城战期间不能pk退出帮派的玩家的问题
function IsCanExitAllianceInCityBattle()
    if AllianceCrossServerCastlePKEnable() == true and IsSundayTime() == true then
        return false
    end
    return true
end

-- 判断是否是周日
function IsSundayTime() 
    local year, mon, day, hour, min, sec, weekday = DataCenterGetBrokenDownServerTime()
    if weekday == 1 then
        return true
    end
    return false
end






























