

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

UserAlliance = nil
CreateAllianceCost = 0
ApplyAllisData = nil
ApplyAllisDataLen = 0
SearchedAllianceData = nil
ApplicationUiData1 = {}
ApplicationUiData2 = {}
ListUiData1 = {}
ListUiData2 = {}
CurApplyKey1 = nil
CurApplyKey2 = nil
CurApplyId = nil
CurApplyData = nil
CurCancelKey1 = nil
CurCancelKey2 = nil
CurCancelId = nil
CurSelectIconId = nil
CurSelectConditionId = nil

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



--- 获取utf8编码字符串正确长度的方法
-- @param str
-- @return number
function utfstrlen(str)
    local len = #str;
    local left = len;
    local cnt = 0;
    local arr={0,0xc0,0xe0,0xf0,0xf8,0xfc};
    while left ~= 0 do
        local tmp=string.byte(str,-left);
        local i=#arr;
        while arr[i] do
            if tmp>=arr[i] then left=left-i;break;end
            i=i-1;
        end
        cnt=cnt+1;
    end
    return cnt;
end



-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    --显示DOCK
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    --隐藏HIDER
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)

    -- 初始化 UserAlliance 数据
    InitData()
    --初始化显示的view（加入帮派view）
    InitView()
    --初始化背景图
    InitBg()

    --面板进入
    AnimateOnShowInitialization()
    AnimationOnShow()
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
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end


--移出动画结束  退出此window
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
    AllAllianceData = nil
end

function onLoad()
	GeneralInitialization()
end


function ClearWindow()
    NoticeListView:deleteAllSubView()
end




function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    RightPartView = MainWindow_RightPart
    LeftPartView = MainWindow_LeftPart

    JoinGangSubView = MainWindow_RightPart_JoinGangView_JoinGangSubView
    JoinGangSubView2 = MainWindow_RightPart_JoinGangView_JoinGangSubView2
    JoinGangListView = MainWindow_RightPart_JoinGangView_JoinGangSubView_ListView

    SearchGangSuccessView = MainWindow_RightPart_SearchGangView_SearchGangSuccessView
    SearchGangFailedView = MainWindow_RightPart_SearchGangView_SearchGangFailedView
    SearchGangListView = MainWindow_RightPart_SearchGangView_SearchGangSuccessView_ListView

    CreateNameEditor = MainWindow_RightPart_CreateGangView_CreateNameEditor
    SearchGangEditor = MainWindow_RightPart_SearchGangView_SearchGangEditor
    AllianceIcon = MainWindow_RightPart_CreateGangView_AllianceIcon
    JoinConditionLabel = MainWindow_RightPart_CreateGangView_JoinConditionLabel
    EditorDefaultLabel = MainWindow_RightPart_CreateGangView_EditorDefaultLabel
    SearchDefaultLabel = MainWindow_RightPart_SearchGangView_EditorDefaultLabel

    TopBtnOnImgs = {}
    TopBtnOnImgs[1] = MainWindow_RightPart_TopBtnOnImg1 
    TopBtnOnImgs[2] = MainWindow_RightPart_TopBtnOnImg2
    TopBtnOnImgs[3] = MainWindow_RightPart_TopBtnOnImg3 

    GangHallAllViews = {}
    GangHallAllViews[1] = MainWindow_RightPart_JoinGangView
    GangHallAllViews[2] = MainWindow_RightPart_SearchGangView
    GangHallAllViews[3] = MainWindow_RightPart_CreateGangView

    JoinAllianceTimeCD = GetGlobalSettingsValueByKey("rejoinAllianceCD") 

    MainWindow_RightPart_SearchGangView_SearchGangLabel:setEnable(false)
    MainWindow_RightPart_CreateGangView_ChangeIconBtnLabel:setEnable(false)
    MainWindow_RightPart_CreateGangView_ChangeConditionBtnLabel:setEnable(false)
    MainWindow_RightPart_CreateGangView_CreateGangLabel:setEnable(false)
    MainWindow_RightPart_JoinGangView_JoinGangSubView2_CreateGangLabel:setEnable(false)

    EditorDefaultLabel:setEnable(false)
    SearchDefaultLabel:setEnable(false)

    --初始化创建帮派的费用
    SetCreateAllianceCost()

    TimerInitialization()
    InitXmlAllText()
end

function InitXmlAllText(  )
    MainWindow_TitleLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&noAlliance"))
    MainWindow_RightPart_TopBtnLabel1:setText(GetMultiLang( "ml_AllianceCreateWindow&&addAlliance"))
    MainWindow_RightPart_TopBtnLabel2:setText(GetMultiLang( "ml_AllianceCreateWindow&&searchAlliance"))
    MainWindow_RightPart_TopBtnLabel3:setText(GetMultiLang( "ml_AllianceCreateWindow&&createAlliance"))
    MainWindow_RightPart_JoinGangView_JoinGangSubView2_NoticeLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&noAllianceNow"))
    MainWindow_RightPart_JoinGangView_JoinGangSubView2_NoticeLabel2:setText(GetMultiLang( "ml_AllianceCreateWindow&&toCreateAlliance"))
    MainWindow_RightPart_JoinGangView_JoinGangSubView2_CreateGangLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&createAlliance"))
    MainWindow_RightPart_SearchGangView_EditorDefaultLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&pleaseInputKeyword"))
    MainWindow_RightPart_SearchGangView_SearchGangLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&search"))
    MainWindow_RightPart_SearchGangView_SearchGangFailedView_NoticeLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&noSearchResult"))
    MainWindow_RightPart_CreateGangView_EditorDefaultLabel:setText(GetMultiLang2( "ml_AllianceCreateWindow&&wordLimiteMax", 1,8))
    MainWindow_RightPart_CreateGangView_GangNameLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&allianceNameTitle") .. " :")
    MainWindow_RightPart_CreateGangView_GangIconLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&allianceIconTitle") .. " :")
    MainWindow_RightPart_CreateGangView_ChangeIconBtnLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&change"))
    MainWindow_RightPart_CreateGangView_JoinConditionTitle:setText(GetMultiLang( "ml_AllianceCreateWindow&&applyCondition") .. " :")
    MainWindow_RightPart_CreateGangView_ChangeConditionBtnLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&change"))
    MainWindow_RightPart_CreateGangView_CreateCostTitle:setText(GetMultiLang( "ml_AllianceCreateWindow&&createCost") .. " :")
    MainWindow_RightPart_CreateGangView_CreateGangLabel:setText(GetMultiLang( "ml_AllianceCreateWindow&&createAlliance"))

end



--初始化创建帮派的费用
function SetCreateAllianceCost(  )
    CreateAllianceCost = GetDataCenterInfoTool("global_setting", "createAllianceCost&&value")
    MainWindow_RightPart_CreateGangView_CreateCostLabel:setText(CreateAllianceCost)
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


--初始化帮派背景
function InitBg()

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypePVPFairyland )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end


-- 初始化 UserAlliance 数据
function InitData(  )
    UserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
    XCLOG("InitData  UserAlliance :  " .. tostring(json4lua_encode(UserAlliance)))
    if (UserAlliance == nil) then
        UserAlliance = {}
    end
end

-- 初始化显示的view
function InitView()
    --初始化上方三个按钮  默认选中第一个按钮
    initTopBtn()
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


--初始化上方三个按钮  默认选中第一个按钮
function initTopBtn( index )
    if (index == nil) then
        index = 1
    end

    -- 显示index的view 隐藏其他两个view
    local len = #TopBtnOnImgs
    for i=1, len do 
        if (i == index) then
            HideSubViewByIndex(i, false)
        else
            HideSubViewByIndex(i, true)
        end
    end

end

--根据index 判断隐藏或显示哪个view
function HideSubViewByIndex( index, hideFlag )
    if (index == 1) then
        HideJoinGangView(hideFlag)
    elseif (index == 2) then
        HideSearchGangView(hideFlag)
    elseif (index == 3) then
        HideCreateGangView(hideFlag)
    end
end

--是否隐藏 加入帮派view
function HideJoinGangView( hideFlag )
    TopBtnOnImgs[1]:setHide(hideFlag)
    GangHallAllViews[1]:setHide(hideFlag)

    if (hideFlag == false) then
        if (AllAllianceData == nil) then
            --获得 AllAllianceData 数据
            GetAllAllianceData()
        end
    end
end

--是否隐藏 搜索帮派view
function HideSearchGangView( hideFlag )
    TopBtnOnImgs[2]:setHide(hideFlag)
    GangHallAllViews[2]:setHide(hideFlag)

    if (hideFlag == false) then
        ShowAllianceSearchView()
    end
end

--是否隐藏 创建帮派view
function HideCreateGangView( hideFlag )
    TopBtnOnImgs[3]:setHide(hideFlag)
    GangHallAllViews[3]:setHide(hideFlag)

    if (hideFlag == false) then
        ShowAllianceCreateView()
    end
end


--获得 AllAllianceData 数据
function GetAllAllianceData(  )

    local DataTable = {}
    DataTable[1] = "Alliance.getAllAlliance"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetAllAllianceDataEnd", 1)
end

--接口 Alliance.getAllAlliance 回调
function GetAllAllianceDataEnd( msg, is )

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetAllAllianceDataEnd str : " .. str )

    if (ec == 0) then


        AllAllianceData = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", str)
        -- 申请过的数据 设置ApplyAllisData数据
        SetApplyAllisData()
        --显示加入帮派列表
        ShowJoinGangListView()
    else

        ShowErrorCodeMessage(ec)
    end
    
end


--显示加入帮派列表
function ShowJoinGangListView(  )

    JoinGangSubView:setHide(false)
    JoinGangSubView2:setHide(true)

    AddItemToGangList(AllAllianceData, 1)
end


-- 申请过的数据 设置ApplyAllisData数据
function SetApplyAllisData( targetData )
    if (targetData ~= nil) then
        ApplyAllisData = targetData
    else
        ApplyAllisData = GetDataCenterInfoTool("UserArchive&&user_alliance", "applyAllis")
    end

    if (ApplyAllisData == nil) then
        ApplyAllisData = {}
    end
    ApplyAllisDataLen = #ApplyAllisData
end


--显示搜索帮派view
function ShowAllianceSearchView(  )
    SearchGangEditor:editorClear()
    SearchGangSuccessView:setHide(true)
    SearchGangFailedView:setHide(true)
    SearchDefaultLabel:setHide(false)
end


--显示创建帮派view
function ShowAllianceCreateView(  )
    CreateNameEditor:editorClear() 
    SetAllianceIcon(1)
    SetAllianceCondition(7)
    EditorDefaultLabel:setHide(false)
end


--点击搜索按钮
function OnSearchGangBtnClick( btn )

    local key = SearchGangEditor:getText()
    if (string.len(key) == 0) then
        --没有输入关键字
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&pleaseInputKeyword"), nil, nil, nil, nil, false)
        return
    end

    if (string.len(key) == 1) then
        --关键字不能小于1
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2( "ml_AllianceCreateWindow&&wordLimiteMin", 1,2), nil, nil, nil, nil, false)
        return
    end

    --获取搜索帮派结果
    GetSearchAllianceData(key)
end

--获取搜索帮派结果
function GetSearchAllianceData( key )
    -- local key = SearchGangEditor:getText()

    local DataTable = {}
    DataTable[1] = "Alliance.searchAllisByName"
    DataTable[2] = {key}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "GetSearchAllianceDataEnd", 1)
end


--搜索帮派  接口回调
function GetSearchAllianceDataEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "GetSearchAllianceDataEnd str : " .. str )

    if (ec == 0) then

        --显示搜索帮派结果
        ShowSearchGangListView(json4lua_decode(str))
    else

        ShowErrorCodeMessage(ec)
    end
end



--显示搜索帮派结果
function ShowSearchGangListView( data )

    SearchedAllianceData = data 
    SearchGangSuccessView:setHide(false)
    SearchGangFailedView:setHide(true)
    -- 显示搜索帮派结果列表 
    AddItemToGangList(SearchedAllianceData, 2)
end


--显示帮派列表 tag=1:可加入帮派列表， tag=2:搜索帮派结果列表 
function AddItemToGangList(data, tag)
    local listBgWidth = 592
    local listBgHeight = 98
    local gapX = 0
    local gapY = 5

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 0
    local itemOffsetY  = 0
    local xNum = 1

    local arr = {}
    local listView = nil
    if (tag == 1) then
        arr = data
        JoinGangListView:deleteAllSubView()
        listView = JoinGangListView
        ApplicationUiData1 = {}
    elseif (tag == 2) then
        arr = data
        SearchGangListView:deleteAllSubView()
        listView = SearchGangListView
        ApplicationUiData2 = {}
    end


    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do

        -- AddOneGangListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil, tag)
        AddOneGangListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k], tag)
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 0
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    listView:setSize(listView:getWidth(), listView:getHeight())

    --列表中无数据 显示列表为空 时的提示
    if (len <= 0) then

        if (tag == 1) then
            JoinGangSubView:setHide(true)
            JoinGangSubView2:setHide(false)
        elseif (tag == 2) then
            SearchGangSuccessView:setHide(true)
            SearchGangFailedView:setHide(false)
        end


    end

end


--添加一条帮派view到列表中
function AddOneGangListItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, tag)

    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17

    local listView = nil
    local applicationFunc = ""
    local applicationOnFunc = ""
    local applicationUiData = nil
    local targetListData = nil
    if (tag == 1) then
        listView = JoinGangListView
        applicationFunc = "OnApplicationClick1"
        applicationOnFunc = "OnApplicationOnClick1"
        applicationUiData = ApplicationUiData1
        targetListData = ListUiData1
    elseif (tag == 2) then
        listView = SearchGangListView
        applicationFunc = "OnApplicationClick2"
        applicationOnFunc = "OnApplicationOnClick2"
        applicationUiData = ApplicationUiData2
        targetListData = ListUiData2
    end


    targetListData[key] = {}

    local baseview = AddView( listView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgUrl = "png/ui/windows/AllianceHallWindow/gang_list_bg.png"
    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)
    XCLOG("AddOneGangListItem !!!  data :   " .. tostring(json4lua_encode(data)) )

    --获取帮派等级 和 人数上限
    local level, capacity = GetAllianceLevelCapacityByXp(data.xp)

    --获取帮派图标 url
    local allianceIconUrl = GetAllianceIconByKey(data.icon)
    AddImageView(baseview, "icon", 13, 14, 72, 72, false, false, false, allianceIconUrl)

    AddImageView(baseview, "icon", 90, 7, 41, 48, false, false, false, "png/ui/windows/AllianceHallWindow/gang_level_icon.png")
    AddLabelView(baseview, "gangLevel", 90, 13, 41, 30, AlignCenter, "", fontSize20, FONT_COLOR_WHITE, false, level)
    AddLabelView(baseview, "gangName", 137, 10, 100, 48, AlignLeft, fontType24, 24, FONT_COLOR_WHITE, false, data.name)
    AddLabelView(baseview, "roleNum", 93, 58, 100, 30, AlignLeft, fontType20, 20, FONT_COLOR_WHITE, false, GetMultiLang( "ml_AllianceCreateWindow&&memberNum").." : " .. data.memberNum .."/" .. capacity)

    if (tonumber(data.memberNum) == tonumber(capacity)) then
        data.full = true
    end

    --加入按钮  灰色(已申请)
    local btn2 = AddButtonView( baseview, key, 440, 25, 136, 49, applicationOnFunc, fontType24, 24, "ffffffff", false, nil, "png/ui/windows/AllianceHallWindow/gang_gray_btn.png", nil, 1)
    btn2:setDefaultClick(false)
    local btnLabel2 = AddLabelView(baseview, "nameLabel2", 440, 25, 136, 49, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang( "ml_AllianceCreateWindow&&hasApply"))
    btnLabel2:setEnable(false)

    --加入按钮
    local btn = AddButtonView( baseview, key, 440, 25, 136, 49, applicationFunc, fontType24, 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", nil, 1)
    btn:setDefaultClick(false)

    local labelText = ""
    local conditionData = GetDataCenterInfoTool("alliance_join_condition", data.joinCondition)
    local conditionType = tonumber(conditionData.conditionType)
    local conditionValue = conditionData.conditionValue
    XCLOG("conditionType : " .. tostring(conditionType))
    XCLOG("conditionValue : " .. tostring(conditionValue))
    --帮派加入条件
    if (conditionValue ~= nil) then
        if (conditionType == CONDITION_TYPE_LEVEL) then
            labelText =  GetMultiLang2( "ml_AllianceCreateWindow&&needLevel", 1, conditionValue)
        elseif (conditionType == CONDITION_TYPE_VIP) then
            labelText = GetMultiLang( "ml_AllianceCreateWindow&&needVip") .. conditionValue
        elseif (conditionType == CONDITION_TYPE_NONE) then
            labelText = GetMultiLang( "ml_AllianceCreateWindow&&allHeroCanJoin")
        elseif (conditionType == CONDITION_TYPE_LOCKED) then
            labelText = GetMultiLang( "ml_AllianceCreateWindow&&allHeroCanNotJoin")
        end
    end

    AddLabelView(baseview, "nameLabel", 330, 25, 100, 49, AlignRight, "", 22, "FF000000", false, labelText)
    local btnLabel = AddLabelView(baseview, "nameLabel", 440, 25, 136, 49, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang( "ml_AllianceCreateWindow&&applyJoin"))
    btnLabel:setEnable(false)

    applicationUiData[tostring(key)] = {}
    applicationUiData[tostring(key)].btn = btn
    applicationUiData[tostring(key)].btnLabel = btnLabel


    XCLOG("ApplyAllisData ::::::: " .. tostring(json4lua_encode(ApplyAllisData)))
    XCLOG("ApplyAllisDataLen ::::::: " .. tostring(ApplyAllisDataLen))
    XCLOG("data.id : " .. tostring(data.id))
    --判断此帮派是否是已申请的帮派
    for i=1, ApplyAllisDataLen do
        if ApplyAllisData[i] == tonumber(data.id) then
            XCLOG("ApplyAllisData[i] == tonumber(data.id)  !!!")
            btn:setHide(true)
            btnLabel:setHide(true)
        end
    end


end



--点击 创建帮派按钮
function OnCreateGangBtnClick()
    local exitAllianceTimeLast = GetDataFromDataCenterByKey("UserArchive&&user_preference&&quit_alliance_time")
    local currentTime = DataCenterGetServerTime()
    if (currentTime - exitAllianceTimeLast) < JoinAllianceTimeCD then
        ShowMessage(MainWindow,"tip" , nil, GetMultiLang2("ml_AllianceHallWindow&&CreateAllianceLeaveTime",1,FormatStandardDuration(JoinAllianceTimeCD - currentTime + exitAllianceTimeLast )), nil, nil, nil, nil, false)
        return
    end 

    local allianceName = CreateNameEditor:getText()

    --不能含有特殊字符
    local a, num = string.gsub(allianceName, "[%_%!%`%'%\"%:%/%^%\\%&%%%$%#%@%(%)%-%+*]", ".")
    if (a == nil) then
        --含有非法字符
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num == nil) then
        --含有非法字符
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num > 0) then
        --含有非法字符
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    end

    --首字符末字符不能是空格
    local firstChar = string.sub(allianceName,1,1)
    local endChar = string.sub(allianceName,-1,-1)
    XCLOG( "firstChar : " .. tostring(firstChar ) )
    XCLOG( "endChar : " .. tostring(endChar ) )
    if firstChar==" " or endChar==" " then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegal_first_or_end_char"), nil, nil, nil, nil, false)
        return
    end


    local nameNum = utfstrlen(allianceName)
    if (nameNum < 2 or nameNum > 15) then
        --字数不得大于2 小于8
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2( "ml_CreateNameWindow&&lenLimite", 2, 2, 15), nil, nil, nil, nil, false)
        return
    end

    local coin = GetDataCenterInfoTool("UserArchive&&player_info", "coin")
    if (coin < CreateAllianceCost) then
        --元宝不足
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_RechargeWindow&&moneyNotEnough"), GetMultiLang( "ml_RechargeWindow&&recharge"), nil, GoRechargeWindow, nil, false)
        return
    end
    --开始创建帮派
    CreateAllianceStart(allianceName)
end

-- 去充值面板
function GoRechargeWindow(  )
    ShowWindowByName("RechargeWindow")
end

--开始创建帮派
function CreateAllianceStart( allianceName )
    XCLOG(" in CreateAllianceStart ")

    local DataTable = {}
    DataTable[1] = "Alliance.createAlliance"
    DataTable[2] = {allianceName, CurSelectIconId, CurSelectConditionId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CreateAllianceEnd", 1)
end


--创建帮派 回调
function CreateAllianceEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "CreateAllianceEnd str : " .. str )

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            --帮派名 重复
            ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&repetitionName"), nil, nil, nil, nil, false)
            return
        elseif (tmpTable.flag == 2) then
            --帮派含有非法字符 或 屏蔽字
            ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
            return
        end


        --设置 user_alliance 数据
        SetUserAlliance(tmpTable)
        --其意义并非登出 而是通知FairyLand下次进入时 要重新获取帮派数据
        sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)

        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&createSuccess"), nil, nil, nil, nil, false)
        --获取帮派信息详细数据
        GetAllianceDetailData(tmpTable.id)

    elseif (ec == 101) then
        --已加入帮派 无法创建帮派
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&addedAlliance"), nil, nil, RefreshHasJoinAlliance, nil, false)

    else

        ShowErrorCodeMessage(ec)
    end

    sendEvent(EVENT_REFRESH_HEADER_ALLIANCE, nil, "Header",true)
end


--设置user_alliance数据 
function SetUserAlliance( data )

    UserAlliance.allianceId = data.id
    UserAlliance.myPost = 1
    UserAlliance.joinTime = DataCenterGetServerTime()
    UserAlliance.totalPoint = 0
    UserAlliance.currPoint = 0

    DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(UserAlliance))
end


--点击申请加入按钮 (加入帮派界面)
function OnApplicationClick1( btn )
    local exitAllianceTimeLast = GetDataFromDataCenterByKey("UserArchive&&user_preference&&quit_alliance_time")
    local currentTime = DataCenterGetServerTime()
    if (currentTime - exitAllianceTimeLast) > JoinAllianceTimeCD then
        local key = tostring(btn:getTag())
        CurApplyKey1 = key
        CurApplyKey2 = nil

        CurApplyId = AllAllianceData[tonumber(key)].id
        CurApplyData = AllAllianceData[tonumber(key)]
        --申请加入帮派
        SendApplyData()
    else
        ShowMessage(MainWindow,"tip" , nil, GetMultiLang2("ml_AllianceHallWindow&&JoinAllianceLeaveTime",1,FormatStandardDuration(JoinAllianceTimeCD - currentTime + exitAllianceTimeLast )), nil, nil, nil, nil, false)
    end 
end


--点击取消申请加入 (加入帮派界面)
function OnApplicationOnClick1( btn )
    local exitAllianceTimeLast = GetDataFromDataCenterByKey("UserArchive&&user_preference&&quit_alliance_time")
    local currentTime = DataCenterGetServerTime()
    if (currentTime - exitAllianceTimeLast) > JoinAllianceTimeCD then
        local key = tostring(btn:getTag())
        CurCancelKey1 = key
        CurCancelKey2 = nil

        CurCancelId = AllAllianceData[tonumber(key)].id
        --取消加入帮派
        CancelApplyData()
    else
        ShowMessage(MainWindow,"tip" , nil, GetMultiLang2("ml_AllianceHallWindow&&JoinAllianceLeaveTime",1,FormatStandardDuration(JoinAllianceTimeCD - currentTime + exitAllianceTimeLast )), nil, nil, nil, nil, false)
    end
end


--点击申请加入按钮 (搜索帮派界面)
function OnApplicationClick2( btn )
    local key = tostring(btn:getTag())
    CurApplyKey1 = nil
    CurApplyKey2 = key
    CurApplyId = SearchedAllianceData[tonumber(key)].id
    CurApplyData = SearchedAllianceData[tonumber(key)]
    --申请加入帮派
    SendApplyData()
end


--点击取消申请加入 (搜索帮派界面)
function OnApplicationOnClick2( btn )
    local key = tostring(btn:getTag())
    CurCancelKey1 = nil
    CurCancelKey2 = key

    CurCancelId = SearchedAllianceData[tonumber(key)].id
    --取消加入帮派
    CancelApplyData()
end


--创建帮派view  点击修改帮派图标 按钮
function OnChangeIconBtnClick(  )
    XCLOG(" in OnChangeIconBtnClick ")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllianceCreateWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_CHANGE_GANG_ICON_VIEW, bis, "AllianceTipWindow", true)
end

--创建帮派view  点击修改帮派加入条件 按钮
function OnChangeConditionClick(  )
    XCLOG(" in OnChangeConditionClick")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "AllianceCreateWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW, bis, "AllianceTipWindow", true)
end


--通过接受的数据 修改帮派图标
function ChangeAllianceIcon( is )
    local iconKey = is:readUTF8()
    --修改帮派图标
    SetAllianceIcon(iconKey)
end


--修改帮派图标
function SetAllianceIcon( iconKey )
    local iconUrl = GetAllianceIconByKey(iconKey)
    thisGroup:RetainImage(iconUrl)
    AllianceIcon:setImage(iconUrl)
    CurSelectIconId = iconKey
end


--通过接受的数据 修改帮派条件
function ChangeAllianceCondition( is )
    local key = is:readUTF8()
    XCLOG("ChangeAllianceCondition  key : ___ " .. tostring(key))
    SetAllianceCondition(key)
end


--设置帮派加入条件
function SetAllianceCondition( id )
    XCLOG("SetAllianceCondition  id : " .. tostring(id))
    local labelText = GetAllianceCondition(id)
    XCLOG("labelText : ___ " .. tostring(labelText))

    JoinConditionLabel:setText(labelText)
    CurSelectConditionId = id
end


--申请加入帮派
function SendApplyData(  )

    local applyTimes = GetApplyTimes()
    XCLOG("SendApplyData applyTimes : " .. tostring(applyTimes))
    if (applyTimes >= 3) then
        --最多允许同时申请3个
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&applyLimite"), nil, nil, nil, nil, false)
        return
    end

    local throughFlag = ConditionThrough()
    if (throughFlag ~= true) then
        --帮派条件不符合
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&conditionFail"), nil, nil, nil, nil, false)
        return
    end

    if (CurApplyData.full == true) then
        --该帮派已经满员了
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&memberFull"), nil, nil, nil, nil, false)
        return
    end
    local exitAllianceTimeLast = GetDataFromDataCenterByKey("UserArchive&&user_preference&&quit_alliance_time")
    local currentTime = DataCenterGetServerTime()
    if (currentTime - exitAllianceTimeLast) > JoinAllianceTimeCD then
    else
        ShowMessage(MainWindow,"tip" , nil, GetMultiLang2("ml_AllianceHallWindow&&JoinAllianceLeaveTime",1,FormatStandardDuration(JoinAllianceTimeCD - currentTime + exitAllianceTimeLast )), nil, nil, nil, nil, false)
    end
    local fightNum = GetCurrentTeamFightingNum()

    local DataTable = {}
    DataTable[1] = "Alliance.applyJoin"
    DataTable[2] = {CurApplyId, fightNum}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendApplyDataEnd", 1)    
end


--申请帮派 回调
function SendApplyDataEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "SendApplyDataEnd str : " .. str )

    if (ec == 0) then

        if (CurApplyKey1 ~= nil) then
            --申请加入按钮  设置为按下状态（加入帮派界面）
            ApplicationUiData1[CurApplyKey1].btn:setHide(true)
            ApplicationUiData1[CurApplyKey1].btnLabel:setHide(true)

        else
            --申请加入按钮  设置为按下状态（搜索帮派界面）
            ApplicationUiData2[CurApplyKey2].btn:setHide(true)
            ApplicationUiData2[CurApplyKey2].btnLabel:setHide(true)
            --申请加入按钮  设置为按下状态（加入帮派界面）
            SetAllAllianceApplyBtn(CurApplyId, true)
        end


        --申请的数据写入dataCenter
        local applyAllis = UserAlliance.applyAllis
        XCLOG("applyAllis : " .. tostring(json4lua_encode(applyAllis)))
        if (applyAllis == nil) then
            applyAllis = {}
        end
        table.insert(applyAllis, tonumber(CurApplyId))

        SetApplyAllisData(applyAllis)
        UserAlliance.applyAllis = applyAllis
        DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(UserAlliance))

        ShowFloatMessage( GetMultiLang( "ml_AllianceCreateWindow&&applySuccess"), 1 )

    elseif (ec == 101) then
        --已经加入帮派了
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&addedAlliance"), nil, nil, RefreshHasJoinAlliance, nil, false)

    else

        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end

end


--获取当前已申请帮派的个数
function GetApplyTimes(  )
    if (UserAlliance.applyAllis == nil) then 
        UserAlliance.applyAllis = {}
    end

    XCLOG("UserAlliance : " .. tostring(json4lua_encode(UserAlliance)))

    return #UserAlliance.applyAllis
end


--判断是否符合加入帮派条件
function ConditionThrough(  )
    local joinCondition = CurApplyData.joinCondition
    local conditionData = GetDataCenterInfoTool("alliance_join_condition", joinCondition)
    local conditionType = conditionData.conditionType
    if (conditionType == 1) then
        local level = GetDataCenterInfoTool("UserArchive&&player_info", "level")
        if (level >= conditionData.conditionValue) then
            return true
        end

    elseif conditionType == 2 then
        local vipLevel = GetVipLevel()
        if (vipLevel >= conditionData.conditionValue) then
            return true
        end

    elseif conditionType == 3 then
        return true
    elseif conditionType == 4 then
        return false
    end

end

--获取当前vip等级
function GetVipLevel()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
    local vipPoint = 0
    if (json ~= nil) then
        vipPoint = json4lua_decode( json )
    end
    if (vipPoint == nil) then
        vipPoint = 0
    end
    XCLOG("GetVipLevel  json : " .. tostring(json))
    local currVIPLevel = DataCenterVipExp2Level(vipPoint)
    return currVIPLevel
end


--取消加入帮派
function CancelApplyData(  )

    local DataTable = {}
    DataTable[1] = "Alliance.cancelApply"
    DataTable[2] = {CurCancelId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "CancelApplyDataEnd", 1)   
end


--取消加入帮派 回调
function CancelApplyDataEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "CancelApplyDataEnd str : " .. str )

    if (ec == 0) then

        if (CurCancelKey1 ~= nil) then
            --申请加入按钮  设置为按下状态（加入帮派界面）
            ApplicationUiData1[CurCancelKey1].btn:setHide(false)
            ApplicationUiData1[CurCancelKey1].btnLabel:setHide(false)

        else
            --申请加入按钮  设置为按下状态（搜索帮派界面）
            ApplicationUiData2[CurCancelKey2].btn:setHide(false)
            ApplicationUiData2[CurCancelKey2].btnLabel:setHide(false)
            --申请加入按钮  设置为按下状态（加入帮派界面）
            SetAllAllianceApplyBtn(CurCancelId, false)
        end

        --取消申请的数据写入dataCenter
        local applyAllis = UserAlliance.applyAllis
        XCLOG("applyAllis : " .. tostring(json4lua_encode(applyAllis)))
        if (applyAllis == nil) then
            applyAllis = {}
        end

        local len = #applyAllis
        for i=1, len do
            if (applyAllis[i] == tonumber(CurCancelId)) then
                XCLOG("table.remove(applyAllis, i)   i : " .. i)
                table.remove(applyAllis, i)
                break
            end
        end

        SetApplyAllisData(applyAllis)
        UserAlliance.applyAllis = applyAllis
        DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(UserAlliance))

        ShowFloatMessage( GetMultiLang( "ml_AllianceCreateWindow&&cancleApply"), 1 )

    elseif (ec == 101) then
        --已加入帮派了
        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&addedAlliance"), nil, nil, RefreshHasJoinAlliance, nil, false)

    else

        ShowMessage(MainWindow, "tip", nil, GetMultiLang( "ml_AllianceCreateWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end

end



--申请加入按钮  设置为按下状态（加入帮派界面）
function SetAllAllianceApplyBtn( id, flag )
    local len = #AllAllianceData
    XCLOG("SetAllAllianceApplyBtn   AllAllianceData : " .. tostring(json4lua_encode(AllAllianceData)))
    XCLOG("id : " .. tostring(id))
    for i=1, len do
        if (AllAllianceData[i].id == tostring(id)) then
            XCLOG(" i : " .. i)
            ApplicationUiData1[tostring(i)].btn:setHide(flag)
            ApplicationUiData1[tostring(i)].btnLabel:setHide(flag)
            break
        end
    end
end



--获取当前战力
function GetCurrentTeamFightingNum()
    local fightingNum = 0
    local teamInfo = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") );
    XCLOG( "CurrentTeamString is : " .. DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") )
    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                json = DataCenterGetCardUIAttrib( tmpHeroId )
                tmpAttrInfo = json4lua_decode( json )
                fightingNum = fightingNum + tmpAttrInfo.BATTLE_RATING
            end
        end
    end
    XCLOG( "Current Team FightingNum is" .. fightingNum)
    return int(fightingNum) 
end


--点击创建帮派框
function OnCreateNameEditor1Show(  )
    XCLOG("in OnCreateNameEditor1Show ")
    EditorDefaultLabel:setHide(true)
end


--点击搜索帮派框
function OnSearchGangEditor1Show(  )
    XCLOG(" in OnSearchGangEditor1Show")
    SearchDefaultLabel:setHide(true)
end



--获取帮派信息详细数据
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

        --打开帮派大厅界面
        ShowWindowByName("AllianceHallWindow", false)

    else

        ShowErrorCodeMessage(ec)
    end

end


--已加入帮派 退出帮派创建界面
function RefreshHasJoinAlliance(  )
    sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)

    WantOpenWindowName = "FairyLand"
    WaitingToGoBack = false
    AnimationOnHide()
end

--显示创建帮派view 
function QuickLinkCreateAlliance(  )
    initTopBtn(3)
end

--数据已发生变化  也许已有帮派  退出创建界面
function DataErrorNeedRefresh(  )
    sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)

    WantOpenWindowName = "FairyLand"
    WaitingToGoBack = false
    AnimationOnHide()
end



--点击返回按钮
function OnGoBackButtonPressed()
	WaitingToGoBack = true
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
   	if msgid == EVENT_RECORD_LAST_WINDOW then
   		LastWindowName = is:readUTF8()

    elseif msgid == EVENT_CHANGE_ALLIANCE_ICON then
        --修改帮派标志事件
        ChangeAllianceIcon(is)

    elseif msgid == EVENT_CHANGE_ALLIANCE_CONDITION then
        XCLOG(" EVENT_CHANGE_ALLIANCE_CONDITION ___ ")
        --修改帮派加入条件事件
        ChangeAllianceCondition(is)

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    end
end
































