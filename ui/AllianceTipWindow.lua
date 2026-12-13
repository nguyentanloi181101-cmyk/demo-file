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



-- ************************************************************************************************************************************
-- CODE SEGMENT 

RewardsListView           = nil
ListVGap                  = 20
RewardsTable              = nil
CallBackGroup             = nil
CallBackEvent             = nil
TitleDes                  = nil

MaxHeight                 = 500

FONT_TYPE = "Default-20"
FONT_SIZE = 20
CustomRewardFlag = false

LastShowView = nil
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

end

function onHide()
    
end

function onLoad()
	GeneralInitialization()

end



function ClearWindow()
    CallBackGroup = nil
    RewardsListView:deleteAllSubView()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()


    ChangeNameBgView = MainWindow_ChangeNameBgView
    ChangeNameEditor = MainWindow_ChangeNameBgView_ChangeNameSmallView_ChangeNameEditor

    DissolveAllianceBgView = MainWindow_DissolveAllianceBgView
    DissolveAllianceEditor = MainWindow_DissolveAllianceBgView_DissolveAllianceSmallView_VerifyEditor

    MainWindow_DissolveAllianceBgView_DissolveAllianceSmallView_btnLabel:setEnable(false)
    MainWindow_ChangeNameBgView_ChangeNameSmallView_btnLabel:setEnable(false)

    thisGroup:addListener("NetWork")
    thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
    thisGroup:addListenerMsgRange(EVENT_SHOW_ADD_CONTRIB_VIEW, EVENT_SHOW_ADD_CONTRIB_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_ADD_ENERGY_VIEW, EVENT_SHOW_ADD_ENERGY_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_CHANGE_GANG_NAME_VIEW, EVENT_SHOW_CHANGE_GANG_NAME_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_CHANGE_GANG_ICON_VIEW, EVENT_SHOW_CHANGE_GANG_ICON_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW, EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_MEMBER_DETAIL_INFO_VIEW, EVENT_SHOW_MEMBER_DETAIL_INFO_VIEW)
    thisGroup:addListenerMsgRange(EVENT_SHOW_CHECK_DISSOLVE_ALLIANCE, EVENT_SHOW_CHECK_DISSOLVE_ALLIANCE)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)


      
    --初始化xml中的文字    
    InitXmlText()
    TimerInitialization()
    InitMemberBtnsTable()
end

--初始化xml中的文字
function InitXmlText(  )
    MainWindow_ChangeNameBgView_ChangeNameSmallView_CostLabel:setText(GetMultiLang("ml_AllianceTipWindow&&needCost") .. " :        x 1")
    MainWindow_ChangeNameBgView_ChangeNameSmallView_btnLabel:setText(GetMultiLang("ml_AllianceTipWindow&&changeName"))
    MainWindow_DissolveAllianceBgView_DissolveAllianceSmallView_VerifyLabel:setText(GetMultiLang("ml_AllianceTipWindow&&checkDisbandTip"))
    MainWindow_DissolveAllianceBgView_DissolveAllianceSmallView_btnLabel:setText(GetMultiLang("ml_AllianceHallWindow&&disband"))
end

--初始化帮派成员详情中应该显示的按钮列表
function InitMemberBtnsTable()
    if CanShowOfflinePVPButton()==true then

        MemberBtnsInBangzhu[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInBangzhu[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsInBangzhu[3] = MEMBER_BTN_TYPE_PROMOTION
        MemberBtnsInBangzhu[4] = MEMBER_BTN_TYPE_DEMOTION
        MemberBtnsInBangzhu[5] = MEMBER_BTN_TYPE_PRIVATE_CHAT
        MemberBtnsInBangzhu[6] = MEMBER_BTN_TYPE_OFFLINE_PVP
        MemberBtnsInBangzhu[7] = MEMBER_BTN_TYPE_CHUAN_WEI

        MemberBtnsIFuBangzhu[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsIFuBangzhu[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsIFuBangzhu[3] = MEMBER_BTN_TYPE_PROMOTION
        MemberBtnsIFuBangzhu[4] = MEMBER_BTN_TYPE_DEMOTION
        MemberBtnsIFuBangzhu[5] = MEMBER_BTN_TYPE_PRIVATE_CHAT
        MemberBtnsIFuBangzhu[6] = MEMBER_BTN_TYPE_OFFLINE_PVP

        MemberBtnsInZhangLao[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInZhangLao[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsInZhangLao[3] = MEMBER_BTN_TYPE_PRIVATE_CHAT
        MemberBtnsInZhangLao[4] = MEMBER_BTN_TYPE_OFFLINE_PVP

        MemberBtnsInBangzhong[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInBangzhong[2] = MEMBER_BTN_TYPE_PRIVATE_CHAT
        MemberBtnsInBangzhong[3] = MEMBER_BTN_TYPE_OFFLINE_PVP

    else
        MemberBtnsInBangzhu[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInBangzhu[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsInBangzhu[3] = MEMBER_BTN_TYPE_PROMOTION
        MemberBtnsInBangzhu[4] = MEMBER_BTN_TYPE_DEMOTION
        MemberBtnsInBangzhu[5] = MEMBER_BTN_TYPE_PRIVATE_CHAT
        MemberBtnsInBangzhu[6] = MEMBER_BTN_TYPE_CHUAN_WEI

        MemberBtnsIFuBangzhu[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsIFuBangzhu[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsIFuBangzhu[3] = MEMBER_BTN_TYPE_PROMOTION
        MemberBtnsIFuBangzhu[4] = MEMBER_BTN_TYPE_DEMOTION
        MemberBtnsIFuBangzhu[5] = MEMBER_BTN_TYPE_PRIVATE_CHAT

        MemberBtnsInZhangLao[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInZhangLao[2] = MEMBER_BTN_TYPE_KICK_OUT
        MemberBtnsInZhangLao[3] = MEMBER_BTN_TYPE_PRIVATE_CHAT

        MemberBtnsInBangzhong[1] = MEMBER_BTN_TYPE_ADD_FRIEND
        MemberBtnsInBangzhong[2] = MEMBER_BTN_TYPE_PRIVATE_CHAT
    end
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


ContribBgView = nil
ContribSmallView = nil
ContribCloseBtn = nil
CurContribLabel = nil
DonateTimesLabel1 = nil
DonateTimesLabel2 = nil
DonateTimesLabel3 = nil
DonateBtnView1 = nil
DonateBtnView2 = nil
DonateBtnView3 = nil
DonateAmountLabel1 = nil
DonateAmountLabel2 = nil
DonateAmountLabel3 = nil
--显示捐献面板
function ShowAddContirbView(  )
    
    thisGroup:setHide(false)

    local width = 560
    local height = 413

    local tmpUserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
    local allianceDonate = GetDataCenterInfoTool("alliance_donate")

    local donateTimes1 = allianceDonate["1"].countCap - tmpUserAlliance.donate1Count
    local donateTimes2 = allianceDonate["2"].countCap - tmpUserAlliance.donate2Count
    local donateTimes3 = allianceDonate["3"].countCap - tmpUserAlliance.donate3Count


    if ContribBgView == nil then

        ContribBgView = AddView(MainWindow, "ContribBgView", 0, 0, 640, 960, false, false)
        AddImageView(ContribBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        ContribSmallView = AddView(ContribBgView, "ContribSmallView", 0, 0, width, height, false, false)
        AddImageView(ContribSmallView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/AllianceHallWindow/add_contrib_bg.png")
        AddImageView(ContribSmallView, "Icon1", 70, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/contrib_icon.png")
        AddImageView(ContribSmallView, "Icon2", 250, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/contrib_icon.png")
        AddImageView(ContribSmallView, "Icon3", 430, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/contrib_icon.png")
        AddLabelView(ContribSmallView, "ContribName1", 80, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&smallAddContrib"))
        AddLabelView(ContribSmallView, "ContribName2", 260, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&middleAddContrib"))
        AddLabelView(ContribSmallView, "ContribName3", 440, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&bigAddContrib"))

        DonateTimesLabel1 = AddLabelView(ContribSmallView, "ContribTimes1", 80, 65, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes1 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))
        DonateTimesLabel2 = AddLabelView(ContribSmallView, "ContribTimes2", 260, 65, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes2 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))
        DonateTimesLabel3 = AddLabelView(ContribSmallView, "ContribTimes3", 440, 65, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes3 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))

        AddLabelView(ContribSmallView, "AddContribTitle1", 80, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang2("ml_AllianceShopWindow&&GetContribution", 1, allianceDonate["1"].xp))
        AddLabelView(ContribSmallView, "AddContribTitle2", 260, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang2("ml_AllianceShopWindow&&GetContribution", 1, allianceDonate["2"].xp))
        AddLabelView(ContribSmallView, "AddContribTitle3", 440, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang2("ml_AllianceShopWindow&&GetContribution", 1, allianceDonate["3"].xp))

        AddImageView(ContribSmallView, "RedTipBg", 376, 280, 173, 40, false, false, false, "png/ui/windows/AllianceHallWindow/red_tip_bg.png")
        AddImageView(ContribSmallView, "RedTip", 419, 287, 87, 25, false, false, false, "png/ui/windows/AllianceHallWindow/word_reward.png")

        DonateBtnView1 = AddView(ContribSmallView, "ContribBgView", 33, 335, 136, 47, false, false)
        DonateBtnView2 = AddView(ContribSmallView, "ContribBgView", 213, 335, 136, 47, false, false)
        DonateBtnView3 = AddView(ContribSmallView, "ContribBgView", 393, 335, 136, 47, false, false)


        AddButtonView( DonateBtnView1, "1", 0, 0, 136, 47, "AddContribBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)
        AddButtonView( DonateBtnView2, "2", 0, 0, 136, 47, "AddContribBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)
        AddButtonView( DonateBtnView3, "3", 0, 0, 136, 47, "AddContribBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)

        local url1 = GetItemImageByID(allianceDonate["1"].costType)
        local url2 = GetItemImageByID(allianceDonate["2"].costType)
        local url3 = GetItemImageByID(allianceDonate["3"].costType)

        AddImageView(DonateBtnView1, "btnIcon1", 12, 2, 40, 40, false, false, false, url1)
        AddImageView(DonateBtnView2, "btnIcon2", 12, 2, 40, 40, false, false, false, url2)
        AddImageView(DonateBtnView3, "btnIcon3", 12, 2, 40, 40, false, false, false, url3)

        DonateAmountLabel1 = AddLabelView(DonateBtnView1, "btnValue1", 37, 0, 100, 47, AlignCenter, "Default-20", 20, "ffffffff", false, allianceDonate["1"].amount)
        DonateAmountLabel2 = AddLabelView(DonateBtnView2, "btnValue2", 37, 0, 100, 47, AlignCenter, "Default-20", 20, "ffffffff", false, allianceDonate["2"].amount)
        DonateAmountLabel3 = AddLabelView(DonateBtnView3, "btnValue3", 37, 0, 100, 47, AlignCenter, "Default-20", 20, "ffffffff", false, allianceDonate["3"].amount)
        DonateAmountLabel1:setEnable(false)
        DonateAmountLabel2:setEnable(false)
        DonateAmountLabel3:setEnable(false)

        CurContribLabel = AddLabelView(ContribSmallView, "CurContribTitle", 180, 15, 41, 30, AlignLeft, "Default-22", 22, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2("ml_AllianceShopWindow&&contribution_title",2,tmpUserAlliance.currPoint,tmpUserAlliance.totalPoint)) 
        --CurContribLabel = AddLabelView(ContribSmallView, "CurContribLabel", 290, 15, 41, 30, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, tmpUserAlliance.currPoint .. "/" .. tmpUserAlliance.totalPoint)
        AddImageView(ContribSmallView, "TitleIcon", 147, 12, 30, 35, false, false, false, "png/ui/windows/AllianceHallWindow/contrib_icon.png") 

        ContribCloseBtn = AddButtonView( ContribBgView, "btn", 540, 240,  90, 90, "ContribTipCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else


        DonateTimesLabel1:setText(GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes1 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))
        DonateTimesLabel2:setText(GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes2 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))
        DonateTimesLabel3:setText(GetMultiLang("ml_AllianceTipWindow&&todaySurplus") .. " " .. donateTimes3 .. " " .. GetMultiLang("ml_AllianceTipWindow&&times"))

        CurContribLabel:setText(GetMultiLang2("ml_AllianceShopWindow&&contribution_title",2,tmpUserAlliance.currPoint,tmpUserAlliance.totalPoint))

        ContribBgView:setHide(false)

    end

    LastShowView = ContribBgView


    if (donateTimes1 <= 0) then
        DonateBtnView1:setEnable(false)
        DonateBtnView1:enableBrightnessDecay(0.4)
        DonateAmountLabel1:setColor("FF999999")
    else
        DonateBtnView1:setEnable(true)
        DonateBtnView1:enableBrightnessDecay(1)
        DonateAmountLabel1:setColor("FFFFFFFF")
    end    
    if (donateTimes2 <= 0) then
        DonateBtnView2:setEnable(false)
        DonateBtnView2:enableBrightnessDecay(0.4)
        DonateAmountLabel2:setColor("FF999999")
    else
        DonateBtnView2:setEnable(true)
        DonateBtnView2:enableBrightnessDecay(1)
        DonateAmountLabel2:setColor("FFFFFFFF")
    end    
    if (donateTimes3 <= 0) then
        DonateBtnView3:setEnable(false)
        DonateBtnView3:enableBrightnessDecay(0.4)
        DonateAmountLabel3:setColor("FF999999")
    else
        DonateBtnView3:setEnable(true)
        DonateBtnView3:enableBrightnessDecay(1)
        DonateAmountLabel3:setColor("FFFFFFFF")
    end




    local tipPosX = MainWindow:getWidth()/2 - ContribSmallView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - ContribSmallView:getHeight()/2

    ContribSmallView:setPosition(tipPosX, tipPosY)

end

CurDonateId = nil
DonateButton = nil
--点击捐献按钮
function AddContribBtnClick( btn )

    CurDonateId = btn:getTag()

    

    local curAllianceDonate = GetDataCenterInfoTool("alliance_donate", CurDonateId)
    local costValue = curAllianceDonate.amount
    XCLOG("AddContribBtnClick   curAllianceDonate.costType : " .. tostring(curAllianceDonate.costType))
    if (curAllianceDonate.costType == 1) then

        local silver = GetDataCenterInfoTool("UserArchive&&player_info", "silver")
        if (silver < costValue) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&silverNotEnough"), nil, nil, nil, nil, false)
            return
        end

    elseif (curAllianceDonate.costType == 11) then
        local soul = GetDataCenterInfoTool("UserArchive&&player_info", "soul")
        if (soul < costValue) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&foodNotEnough"), nil, nil, nil, nil, false)
            return
        end

    elseif (curAllianceDonate.costType == 21) then

        local coin = GetDataCenterInfoTool("UserArchive&&player_info", "coin")
        if (coin < costValue) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, ToRechargeWindowOnAddContrib, nil)
            return
        end

    end
    DonateButton = btn
    --DonateButton:setHide(true)
    DonateButton:setTouchEnable(0)

    local DataTable = {}
    DataTable[1] = "Alliance.donateResource"
    DataTable[2] = {CurDonateId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddContribBtnClickEnd", 1, true)

end


--捐献回调
function AddContribBtnClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddContribBtnClickEnd  str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        local xp = nil
        if (tmpTable ~= nil) then
            xp = tmpTable.xp
        end
        if (xp == nil) then
            xp = 0
        end

        local rewardsStr = ""
        if (tmpTable ~= nil and tmpTable.rewards) then
            rewardsStr = GetDonateRewardsStr(tmpTable.rewards)
        end


        local tmpUserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
        local allianceDonateKey = "donate" .. CurDonateId .. "Count"
        tmpUserAlliance[allianceDonateKey] = tmpUserAlliance[allianceDonateKey] + 1

        tmpUserAlliance.totalPoint = tmpUserAlliance.totalPoint + xp
        tmpUserAlliance.currPoint = tmpUserAlliance.currPoint + xp

        DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(tmpUserAlliance))

        local json = DataCenterGetCustomData("alliance_detail_data")
        local tmpAllianceDetailData = json4lua_decode(json)

        if (tmpAllianceDetailData ~= nil) then
            tmpAllianceDetailData.xp = tmpAllianceDetailData.xp + xp
            DataCenterSetCustomData("alliance_detail_data", json4lua_encode(tmpAllianceDetailData))
            DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", json4lua_encode(tmpAllianceDetailData))
        end

        ShowAddContirbView()

        ShowFloatMessage(GetMultiLang("ml_AllianceTipWindow&&curContrib") .. " x" .. xp .. rewardsStr, 1)
        sendEvent(EVENT_REFRESH_DONATE_DATA, nil, "AllianceHallWindow", true)
        sendEvent(EVENT_REFRESH_DONATE_DATA, nil, "AllianceShopWindow", true)
        sendEvent(EVENT_REFRESH_DONATE_DATA, nil, "AllianceLearnSkillWindow", true)

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)
        
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
    if DonateButton ~= nil then
        --DonateButton:setHide(false)
        DonateButton:setTouchEnable(1)
    end
end

--获取捐献奖励
function GetDonateRewardsStr( data )
    local str = ""
    local itemName = ""
    for key, value in pairs(data) do
        itemName = GetDataCenterInfoTool("item_base", key .. "&&name")
        str = str .. ", " .. itemName .. " x" .. value
    end

    return str
end

--显示充值面板
function ToRechargeWindowOnAddContrib(  )
    ShowWindowByName("RechargeWindow")
    ContribTipCloseClick()
end


function ContribTipCloseClick(  )
    if (ContribBgView ~= nil) then
        ContribBgView:setHide(true)
    end

    thisGroup:setHide(true)
end


EnergyBgView = nil
EnergySmallView = nil
EnergyCloseBtn = nil
EnergyBtnView1 = nil
EnergyBtnView2 = nil
EnergyBtnView3 = nil
EnergyCostLabel1 = nil
EnergyCostLabel2 = nil
EnergyCostLabel3 = nil
BuyEnergyLabel = nil
--显示强身界面
function ShowAddEnergyView(  )
    
    thisGroup:setHide(false)

    -- local tmpUserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")

    local allianceEnergy = GetDataCenterInfoTool("alliance_energy")

    local energy1 = allianceEnergy["1"].energy
    local energy2 = allianceEnergy["2"].energy
    local energy3 = allianceEnergy["3"].energy

    local costContrib1 = allianceEnergy["1"].point
    local costContrib2 = allianceEnergy["2"].point
    local costContrib3 = allianceEnergy["3"].point

    local costStr1 = allianceEnergy["1"].coin
    local costStr2 = allianceEnergy["2"].coin
    local costStr3 = allianceEnergy["3"].coin

    local costLabeX1 = 37
    local costLabeX2 = 37
    local costLabeX3 = 37
    if (costStr1 == 0) then
        costStr1 = GetMultiLang("ml_AllianceTipWindow&&free")
        costLabeX1 = 0
    end
    if (costStr2 == 0) then
        costStr2 = GetMultiLang("ml_AllianceTipWindow&&free")
        costLabeX2 = 0
    end
    if (costStr3 == 0) then
        costStr3 = GetMultiLang("ml_AllianceTipWindow&&free")
        costLabeX3 = 0
    end

    local buyEnergyCount = GetDataCenterInfoTool("UserArchive&&user_alliance", "buyEnergyCount")
    local canBuyTimes = 1 - buyEnergyCount

    local width = 560
    local height = 413

    if EnergyBgView == nil then

        EnergyBgView = AddView(MainWindow, "EnergyBgView", 0, 0, 640, 960, false, false)
        AddImageView(EnergyBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        EnergySmallView = AddView(EnergyBgView, "EnergySmallView", 0, 0, width, height, false, false)
        AddImageView(EnergySmallView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/AllianceHallWindow/add_contrib_bg.png")
        AddImageView(EnergySmallView, "Icon1", 70, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/energy_icon.png")
        AddImageView(EnergySmallView, "Icon2", 250, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/energy_icon.png")
        AddImageView(EnergySmallView, "Icon3", 430, 118, 61, 71, false, false, false, "png/ui/windows/AllianceHallWindow/energy_icon.png")
        AddLabelView(EnergySmallView, "EnergyName1", 80, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&addContribTag1"))
        AddLabelView(EnergySmallView, "EnergyName2", 260, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&addContribTag2"))
        AddLabelView(EnergySmallView, "EnergyName3", 440, 195, 41, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&addContribTag3"))

        AddLabelView(EnergySmallView, "AddEnergyTitle1", 80, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&getEnergy") .. " " .. energy1)
        AddLabelView(EnergySmallView, "AddEnergyTitle2", 260, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&getEnergy") .. " " .. energy2)
        AddLabelView(EnergySmallView, "AddEnergyTitle3", 440, 245, 41, 30, AlignCenter, "", 22, "FF000000", false, GetMultiLang("ml_AllianceTipWindow&&getEnergy") .. " " .. energy3)

        AddImageView(EnergySmallView, "RedTipBg1", 16, 280, 173, 40, false, false, false, "png/ui/windows/AllianceHallWindow/red_tip_bg.png")
        AddImageView(EnergySmallView, "RedTipBg2", 196, 280, 173, 40, false, false, false, "png/ui/windows/AllianceHallWindow/red_tip_bg.png")
        AddImageView(EnergySmallView, "RedTipBg3", 376, 280, 173, 40, false, false, false, "png/ui/windows/AllianceHallWindow/red_tip_bg.png")
        AddLabelView(EnergySmallView, "RedTip1", 80, 285, 41, 30, AlignCenter, "", 22, "ffffffff", false, GetMultiLang("ml_AllianceTipWindow&&costContrib") .. " " .. costContrib1)
        AddLabelView(EnergySmallView, "RedTip2", 260, 285, 41, 30, AlignCenter, "", 22, "ffffffff", false, GetMultiLang("ml_AllianceTipWindow&&costContrib") .. " " .. costContrib2)
        AddLabelView(EnergySmallView, "RedTip3", 440, 285, 41, 30, AlignCenter, "", 22, "ffffffff", false, GetMultiLang("ml_AllianceTipWindow&&costContrib") .. "    " .. costContrib3)

        EnergyBtnView1 = AddView(EnergySmallView, "ContribBgView", 33, 335, 136, 47, false, false)
        EnergyBtnView2 = AddView(EnergySmallView, "ContribBgView", 213, 335, 136, 47, false, false)
        EnergyBtnView3 = AddView(EnergySmallView, "ContribBgView", 393, 335, 136, 47, false, false)

        AddButtonView( EnergyBtnView1, "1", 0, 0, 136, 47, "AddEnergyBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)
        AddButtonView( EnergyBtnView2, "2", 0, 0, 136, 47, "AddEnergyBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)
        AddButtonView( EnergyBtnView3, "3", 0, 0, 136, 47, "AddEnergyBtnClick", "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_small_btn.png", "png/ui/generalButtons/gang_small_btn_on.png", 0)


        AddImageView(EnergyBtnView2, "btnIcon2", 17, 1, 40, 40, false, false, false, "png/item/resource/Yuan_bao_01.png")
        AddImageView(EnergyBtnView3, "btnIcon3", 17, 1, 40, 40, false, false, false, "png/item/resource/Yuan_bao_01.png")


        EnergyCostLabel1 = AddLabelView(EnergyBtnView1, "btnValue1", costLabeX1, 0, 136, 47, AlignCenter, "Default-20", 20, "ffffffff", false, costStr1)
        EnergyCostLabel2 = AddLabelView(EnergyBtnView2, "btnValue2", costLabeX2, 0, 100, 47, AlignCenter, "Default-20", 20, "ffffffff", false, costStr2)
        EnergyCostLabel3 = AddLabelView(EnergyBtnView3, "btnValue3", costLabeX3, 0, 100, 47, AlignCenter, "Default-20", 20, "ffffffff", false, costStr3)
        EnergyCostLabel1:setEnable(false)
        EnergyCostLabel2:setEnable(false)
        EnergyCostLabel3:setEnable(false)

        BuyEnergyLabel = AddLabelView(EnergySmallView, "AddEnergyTitle", 0, 15, width, 30, AlignCenter, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang2("ml_AllianceTipWindow&&canAddEnergyTimes2",1,canBuyTimes))
        --AddLabelView(EnergySmallView, "AddEnergyValue", 48, 13, width, 30, AlignCenter, "Default-30", 30, FONT_COLOR_WHITE, false, canBuyTimes)

        EnergyCloseBtn = AddButtonView( EnergyBgView, "btn", 540, 240,  90, 90, "EnergyTipCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        BuyEnergyLabel:setText(GetMultiLang2("ml_AllianceTipWindow&&canAddEnergyTimes2",1,canBuyTimes))
        EnergyBgView:setHide(false)

    end

    LastShowView = EnergyBgView

    if (canBuyTimes <= 0) then
        
        EnergyBtnView1:setEnable(false)
        EnergyBtnView1:enableBrightnessDecay(0.4)
        EnergyCostLabel1:setColor("FF999999")
        EnergyBtnView2:setEnable(false)
        EnergyBtnView2:enableBrightnessDecay(0.4)
        EnergyCostLabel2:setColor("FF999999")
        EnergyBtnView3:setEnable(false)
        EnergyBtnView3:enableBrightnessDecay(0.4)
        EnergyCostLabel3:setColor("FF999999")

    else
        EnergyBtnView1:setEnable(true)
        EnergyBtnView1:enableBrightnessDecay(1)
        EnergyCostLabel1:setColor("FFFFFFFF")
        EnergyBtnView2:setEnable(true)
        EnergyBtnView2:enableBrightnessDecay(1)
        EnergyCostLabel2:setColor("FFFFFFFF")
        EnergyBtnView3:setEnable(true)
        EnergyBtnView3:enableBrightnessDecay(1)
        EnergyCostLabel3:setColor("FFFFFFFF")
    end


    local tipPosX = MainWindow:getWidth()/2 - EnergySmallView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - EnergySmallView:getHeight()/2

    EnergySmallView:setPosition(tipPosX, tipPosY)

end

CurEnergyId = nil
--点击强身按钮
function AddEnergyBtnClick( btn )
    CurEnergyId = btn:getTag()

    local curAllianceEnergy = GetDataCenterInfoTool("alliance_energy", CurEnergyId)
    local costPoint = curAllianceEnergy.point
    local costCoin = curAllianceEnergy.coin

    local coin = GetDataCenterInfoTool("UserArchive&&player_info", "coin")
    if (coin < costCoin) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_RechargeWindow&&moneyNotEnough"), GetMultiLang("ml_RechargeWindow&&recharge"), nil, ToRechargeWindowOnAddEnergy, nil)
        return
    end

    local currPoint = GetDataCenterInfoTool("UserArchive&&user_alliance", "currPoint")
    if (currPoint < costPoint) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&contribNotEnough"), nil, nil, nil, nil, false)
        return
    end

    local maxEnergy = GetDataCenterInfoTool("global_setting&&maxEnergyNum", "value")
    XCLOG("maxEnergy : " .. tostring(json4lua_encode(maxEnergy)))
    local playerEnergy = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy"))
    if (playerEnergy >= maxEnergy) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&energyMaxTip"), nil, nil, nil, nil, false)
        return
    end



    local DataTable = {}
    DataTable[1] = "Alliance.buyEnergy"
    DataTable[2] = {CurEnergyId}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddEnergyBtnClickEnd", 1, true)
end

--点击强身 回调
function AddEnergyBtnClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddEnergyBtnClickEnd  str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        local currPoint = nil
        if (tmpTable ~= nil) then
            currPoint = tmpTable.currPoint
        end
        if (currPoint == nil) then
            currPoint = 0
        end

        local curAllianceEnergy = GetDataCenterInfoTool("alliance_energy", CurEnergyId)

        local tmpUserAlliance = GetDataCenterInfoTool("UserArchive&&user_alliance")
        tmpUserAlliance["buyEnergyCount"] = tmpUserAlliance["buyEnergyCount"] + 1

        tmpUserAlliance.currPoint = currPoint

        DataCenterUpdateUserArchiveObject("UserArchive&&user_alliance", json4lua_encode(tmpUserAlliance))


        ShowAddEnergyView()

        ShowFloatMessage(GetMultiLang("ml_AllianceTipWindow&&getEnergy") .. " " .. curAllianceEnergy.energy, 1)

        sendEvent(EVENT_ALLIANCE_BUY_ENERGY, nil, "AllianceHallWindow", true)

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)
        
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end

--显示充值面板
function ToRechargeWindowOnAddEnergy(  )
    ShowWindowByName("RechargeWindow")
    EnergyTipCloseClick()
end

--关闭强身面板
function EnergyTipCloseClick(  )
    if (EnergyBgView ~= nil) then
        EnergyBgView:setHide(true)
    end

    thisGroup:setHide(true)
end



ChangeNameBgView = nil
ChangeNameSmallView = nil
ChangeNameCloseBtn = nil
--显示修改帮派名称界面
function ShowChangeGangNameView(  )
    
    thisGroup:setHide(false)
    ChangeNameEditor:editorClear()


    ChangeNameBgView:setHide(false)

    LastShowView = ChangeNameBgView


end

--关闭修改名称界面
function ChangeNameCloseClick(  )
    if (ChangeNameBgView ~= nil) then
        ChangeNameBgView:setHide(true)
    end

    thisGroup:setHide(true)
end



ChangeIconBgView = nil
ChangeIconSmallView = nil
ChangeIconListView = nil
ChangeIconCloseBtn = nil
SendChangeIconWindow = nil
--显示修改帮派图标界面
function ShowChangeGangIconView( is )
    
    SendChangeIconWindow = is:readUTF8()

    thisGroup:setHide(false)

    local width = 559
    local height = 353

    if ChangeIconBgView == nil then

        ChangeIconBgView = AddView(MainWindow, "ChangeIconBgView", 0, 0, 640, 960, false, false)
        AddImageView(ChangeIconBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        ChangeIconSmallView = AddView(ChangeIconBgView, "ChangeIconSmallView", 0, 0, width, height, false, false)
        AddImageView(ChangeIconSmallView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/AllianceHallWindow/tip_middle_bg.png")

        -- ChangeIconListView = AddView(ChangeIconSmallView, "ChangeIconListView", 10, 70, width-20, height-60, false, false)

        ChangeIconListView = ChangeIconSmallView:addControl("scrollview")
        ChangeIconListView:setTag("ChangeIconListView")
        ChangeIconListView:setSize(width-20, height-80)
        ChangeIconListView:setPosition(10, 70)
        ChangeIconListView:scrollToTop()

        AddAllianceIcons()

        ChangeIconCloseBtn = AddButtonView( ChangeIconBgView, "btn", 535, 175,  90, 90, "ChangeIconCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        ChangeIconBgView:setHide(false)

    end

    LastShowView = ChangeIconBgView


    local tipPosX = MainWindow:getWidth()/2 - ChangeIconSmallView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - ChangeIconSmallView:getHeight()/2 

    ChangeIconSmallView:setPosition(tipPosX, tipPosY - 100)

end

--添加所有帮派图标
function AddAllianceIcons(  )
    AddIconToList()
end

--添加所有帮派图标 到 list
function AddIconToList(data)

    XCLOG("in AddIconToList")

    local listBgWidth = 82
    local listBgHeight = 82
    local gapX = 15
    local gapY = 40

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 32
    local itemOffsetY  = 0
    local xNum = 5

    ChangeIconListView:deleteAllSubView()

    local arr = {} --ChangeArrData(data)
    local len = 10 --#arr

    local j = 1

    for k=1, len do

        AddOneIconToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, nil)
        -- AddOneGangListItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 32
            listRowY = listRowY + listBgHeight + gapY

            j = 1
        end

    end

    ChangeIconListView:setSize(ChangeIconListView:getWidth(), ChangeIconListView:getHeight())

end


--添加一个帮派图标
function AddOneIconToList( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    XCLOG("in AddOneIconToList")
    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17


    local baseview = AddView( ChangeIconListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    local bgUrl = "png/ui/windows/AllianceHallWindow/gang_icon_bg.png"
    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)
    
    local iconUrl = GetAllianceIconByKey(key)
    AddImageView(baseview, key, 6, 7,  72,  72, false, false, false, iconUrl, true)


    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnChangeAllianceIconClick", fontType24, 24, "ffffffff", false)
    btn:setDefaultClick(false)



end


--点击帮派图标
function OnChangeAllianceIconClick( btn )

    local tag = btn:getTag()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(tag) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_CHANGE_ALLIANCE_ICON, bis, SendChangeIconWindow, true)

    ChangeIconCloseClick()
end



--关闭修改帮派图标界面
function ChangeIconCloseClick(  )
    if (ChangeIconBgView ~= nil) then
        ChangeIconBgView:setHide(true)
    end

    thisGroup:setHide(true)
end










ChangeConditionBgView = nil
ChangeConditionSmallView = nil
ChangeCondtionCloseBtn = nil
ChangeConditionListView = nil
SendChangeConditionWindow = nil
--显示修改入帮条件界面
function ShowChangeGangConditionView( is )
    
    SendChangeConditionWindow = is:readUTF8()

    thisGroup:setHide(false)

    local width = 559
    local height = 553

    if ChangeConditionBgView == nil then

        ChangeConditionBgView = AddView(MainWindow, "ChangeConditionBgView", 0, 0, 640, 960, false, false)
        AddImageView(ChangeConditionBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        ChangeConditionSmallView = AddView(ChangeConditionBgView, "ChangeConditionSmallView", 0, 0, width, height, false, false)
        AddImageView(ChangeConditionSmallView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/AllianceHallWindow/tip_big_bg.png")

        ChangeConditionListView = ChangeConditionSmallView:addControl("scrollview")
        ChangeConditionListView:setTag("ChangeConditionListView")
        ChangeConditionListView:setSize(width-20, height-85)
        ChangeConditionListView:setPosition(10, 70)
        ChangeConditionListView:scrollToTop()
        AddAllianceConditions()
        
        ChangeCondtionCloseBtn = AddButtonView( ChangeConditionBgView, "btn", 535, 175,  90, 90, "ChangeConditionCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        ChangeConditionBgView:setHide(false)

    end

    LastShowView = ChangeConditionBgView


    local tipPosX = MainWindow:getWidth()/2 - ChangeConditionSmallView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - ChangeConditionSmallView:getHeight()/2 

    ChangeConditionSmallView:setPosition(tipPosX, tipPosY)

end

--添加入帮条件
function AddAllianceConditions(  )
    local conditionData = GetDataCenterInfoTool("alliance_join_condition")
    AddConditionToList(conditionData)
end


--添加入帮条件 到 list
function AddConditionToList(data)

    XCLOG("in AddConditionToList")

    local listBgWidth = 367
    local listBgHeight = 58
    local gapX = 15
    local gapY = 10

    local listRowY = 5
    local index = 0
    local itemOffsetX  = 92
    local itemOffsetY  = 0
    local xNum = 1

    ChangeConditionListView:deleteAllSubView()

    local arr = ChangeDataToArrById(data)
    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do

        -- AddOneConditionToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil)
        AddOneConditionToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].id, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 92
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    ChangeConditionListView:setSize(ChangeConditionListView:getWidth(), ChangeConditionListView:getHeight())

end

--转换成数组格式 并排序
function ChangeDataToArrById( data )

    local arr = {}
    local index = 1
    for key, value in pairs(data) do

        arr[index] = value
        index = index + 1
    end

    table.sort(arr, SortFuncById)
    return arr
end

--排序
function SortFuncById(a, b)

    return tonumber(a.id) < tonumber(b.id)
end




--添加一个入帮条件
function AddOneConditionToList( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    XCLOG("in AddOneConditionToList")

    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17


    local baseview = AddView( ChangeConditionListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnConditionItemClik", fontType24, 24, "ffffffff", false, nil, 
        "png/ui/generalButtons/gang_long_btn.png", "png/ui/generalButtons/gang_long_btn_on.png", 0)
    btn:setDefaultClick(false)


    local btnLabel = nil
    if (data.conditionType == CONDITION_TYPE_LEVEL) then
        btnLabel = AddLabelView(baseview, "nameLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang2("ml_AllianceTipWindow&&xuyaoji",1,data.conditionValue))
    elseif (data.conditionType == CONDITION_TYPE_VIP) then
        btnLabel = AddLabelView(baseview, "nameLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&need") .. " VIP" .. data.conditionValue)
    elseif (data.conditionType == CONDITION_TYPE_NONE) then
        btnLabel = AddLabelView(baseview, "nameLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&canApply"))
    elseif (data.conditionType == CONDITION_TYPE_LOCKED) then
        btnLabel = AddLabelView(baseview, "nameLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, fontType24, 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceTipWindow&&canNotApply"))
    end

    btnLabel:setEnable(false)


    if (key == nil) then
        return
    end

end

--点击一个入帮条件
function OnConditionItemClik( btn )
    local tag = btn:getTag()

    XCLOG("tag  : ___  " .. tostring(tag))
    XCLOG("SendChangeConditionWindow  : ___  " .. tostring(SendChangeConditionWindow))

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tostring(tag) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent(EVENT_CHANGE_ALLIANCE_CONDITION, bis, SendChangeConditionWindow, true)

    ChangeConditionCloseClick()
end


--关闭入帮条件界面
function ChangeConditionCloseClick(  )
    if (ChangeConditionBgView ~= nil) then
        ChangeConditionBgView:setHide(true)
    end

    thisGroup:setHide(true)
end




MemberDetailBgView = nil
MemberDetailSmallView = nil
MemberDetailCloseBtn = nil
MemberHersView = nil
MemberBtnsView = nil
MemberFightNum = nil
MemberLevelLabel = nil
MemberNameLabel = nil
MemberVipLabel = nil
MemberPointLabel = nil
MemberPostLabel = nil
MemberLastLoginLabel = nil
CurMemberDetailData = nil
--显示帮派成员详情界面
function ShowMemberDetailInfoView( is )

    local dataStr = is:readUTF8()
    XCLOG("dataStr : " .. tostring(dataStr))
    local userAlliance = nil
    if (dataStr ~= nil) then
        userAlliance = json4lua_decode(dataStr)
    end


    local playerInfo = GetDataFromDataCenterFromTmpDataBaseByKey("player_info")

    if (playerInfo == nil or userAlliance == nil) then
        XCLOG("ShowMemberDetailInfoView  data nil ! ")
        return
    end

    CurMemberDetailData = userAlliance

    thisGroup:setHide(false)

    local width = 559
    local height = 603

    if MemberDetailBgView == nil then

        MemberDetailBgView = AddView(MainWindow, "MemberDetailBgView", 0, 0, 640, 960, false, false)
        AddImageView(MemberDetailBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        MemberDetailSmallView = AddView(MemberDetailBgView, "MemberDetailSmallView", 0, 50, width, height, false, false)
        AddImageView(MemberDetailSmallView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/AllianceHallWindow/tip_big_bg.png")


        --成员个人信息 start
        AddImageView(MemberDetailSmallView, "levelBg", 23, 25, 42, 43, false, false, false, "png/ui/windows/AllianceHallWindow/member_level_bg.png", true)
        MemberLevelLabel = AddLabelView(MemberDetailSmallView, "gangLevel", 23, 25, 42, 43, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, playerInfo.level)

        local vipPoint = userAlliance.vipPoint
        if (vipPoint == nil) then
            vipPoint = 0
        end
        local currVIPLevel = DataCenterVipExp2Level(vipPoint)
        MemberVipLabel = AddLabelView(MemberDetailSmallView, "gangName1", 70, 25, 100, 48, AlignLeft, "Default-24", 24, FONT_COLOR_YELLOW, false, "VIP " .. tostring(currVIPLevel))
        MemberNameLabel = AddLabelView(MemberDetailSmallView, "gangName2", 150, 25, 100, 48, AlignLeft, "Default-24", 24, FONT_COLOR_WHITE, false, playerInfo.customName)

        AddLabelView(MemberDetailSmallView, "Num1", 70, 73, 100, 30, AlignLeft, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&contrib") .. " :")
        -- MemberPointLabel = AddLabelView(MemberDetailSmallView, "Num2", 129, 73, 100, 30, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, userAlliance.currPoint .. "/" .. userAlliance.totalPoint)
        MemberPointLabel = AddLabelView(MemberDetailSmallView, "Num2", 129, 73, 100, 30, AlignLeft, "Default-20", 20, FONT_COLOR_WHITE, false, userAlliance.totalPoint)

        MemberPostLabel = AddLabelView(MemberDetailSmallView, "post", 453, 25, 40, 48, AlignRight, "Default-24", 24, FONT_COLOR_TOOTH_WHITE, false, GetAlliancePostStr(userAlliance.myPost))

        local curServerTime = DataCenterGetServerTime()
        local lastLoginStr = getLastLoginStr( roundNumber(curServerTime - userAlliance.lastLogin) )
        MemberLastLoginLabel = AddLabelView(MemberDetailSmallView, "post", 453, 73, 40, 30, AlignRight, "Default-20", 20, FONT_COLOR_TOOTH_WHITE, false, GetMultiLang("ml_AllianceHallWindow&&lastLogin") .. ": " .. lastLoginStr)

        AddImageView(MemberDetailSmallView, "line1", 7, 115, 545, 5, false, false, false, "png/ui/windows/AllianceHallWindow/tip_line.png")

        AddImageView(MemberDetailSmallView, "fightBg", 112, 132, 309, 45, false, false, false, "png/ui/windows/AllianceHallWindow/member_fight_bg.png")

        MemberFightNum = AddView(MemberDetailSmallView, "MemberFightNum", 240, 132, 309, 45, false, false)
        --local fightNum = GetTmpTeamFightingNum()
        local fightNum = playerInfo.battlePoint
        if fightNum == nil or fightNum == 0 then
            fightNum = GetTmpTeamFightingNum()
        end
        UpdateTmpTeamFightNum(fightNum)
        --成员个人信息 end

        MemberHersView = AddView(MemberDetailSmallView, "MemberHersView", 3, 187, width, 120, false, false)

        AddMemberHeros()

        AddImageView(MemberDetailSmallView, "line2", 7, 315, 545, 5, false, false, false, "png/ui/windows/AllianceHallWindow/tip_line.png")

        MemberBtnsView = AddView(MemberDetailSmallView, "MemberBtnsView", 3, 340, width, 270, false, false)
        AddMemberBtnsByType(userAlliance)
        
        MemberDetailCloseBtn = AddButtonView( MemberDetailBgView, "btn", 535, 175,  90, 50, "MemberDetailCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        MemberLevelLabel:setText(playerInfo.level)
        MemberNameLabel:setText(playerInfo.customName)
        MemberPointLabel:setText(userAlliance.currPoint .. "/" .. userAlliance.totalPoint)
        MemberPostLabel:setText(GetAlliancePostStr(userAlliance.myPost))

        local vipPoint = userAlliance.vipPoint
        if (vipPoint == nil) then
            vipPoint = 0
        end
        local currVIPLevel = DataCenterVipExp2Level(vipPoint)
        MemberVipLabel:setText("VIP " .. tostring(currVIPLevel))

        local curServerTime = DataCenterGetServerTime()
        local lastLoginStr = getLastLoginStr( roundNumber(curServerTime - userAlliance.lastLogin) )
        MemberLastLoginLabel:setText(lastLoginStr)

        --local fightNum = GetTmpTeamFightingNum()
        local fightNum = playerInfo.battlePoint
        if fightNum == nil or fightNum == 0 then
            fightNum = GetTmpTeamFightingNum()
        end
        UpdateTmpTeamFightNum(fightNum)

        AddMemberHeros()
        AddMemberBtnsByType(userAlliance)

        MemberDetailBgView:setHide(false)

    end

    LastShowView = MemberDetailBgView

    local tipPosX = MainWindow:getWidth()/2 - MemberDetailSmallView:getWidth()/2
    local tipPosY = MainWindow:getHeight()/2 - MemberDetailSmallView:getHeight()/2 

    MemberDetailSmallView:setPosition(tipPosX, tipPosY)

end


SECOND_2_HOUR_NUM = 3600
SECOND_2_DAY_NUM = 86400
--获取最后登录时间
function getLastLoginStr(disTime)
    XCLOG("disTime : " .. tostring(disTime))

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

--获取该成员队伍战斗力
function GetTmpTeamFightingNum()
    local fightingNum = 0
    local teamInfo = json4lua_decode( DataCenterGetObjectStringFromTmpDataBase( "user_formation") );
    XCLOG( "CurrentTeamString is : " .. DataCenterGetObjectStringFromTmpDataBase( "user_formation") )
    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    local len=0
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                json = DataCenterGetBattleAttribFromTmpDataBase( tmpHeroId )
                tmpAttrInfo = json4lua_decode( json )
                fightingNum = fightingNum + tmpAttrInfo.BATTLE_RATING
                len = len + 1
            end
        end
    end
    XCLOG( "Current Team FightingNum is" .. fightingNum)



    local CurBattlePoint = fightingNum


    local extraFightingNum = GetExtraTeamCheerUpAttribFromTmpDB(len)

    InitFriendAllianceSkillData()
    local extraFightingNum2 = GetExtraFriendAllianceFightingNum()
    local showBattlePointNum = roundNumber(CurBattlePoint + extraFightingNum + extraFightingNum2)

    fightingNum = showBattlePointNum
    
    return int(fightingNum) 
end


--部分战斗力 计算公式
function GetExtraTeamCheerUpAttribFromTmpDB( teamMemberCount )
    -- DataCenterSetupTmpDataBase(json4lua_encode(DetailInfoData))    
    CalculateExtraTeamCheerUpAttribFromTmpDB()

    local t = ExtraTeamGetCheerUpAttribFromTmpDB()
    XCLOG( "GetExtraTeamCheerUpAttribFromTmpDB json : " .. json4lua_encode(t) )

    local extraFightingNum = ( t.HealthPoint*0.2 + t.AtkPoint*1 + t.DefPoint*1 + t.RecuPoint*0.2 ) * teamMemberCount

    return extraFightingNum

end



FightingNumImageFileNames = {}
FightingNumImageFileNames[0] = "png/ui/numbers/fightingNum/0.png"
FightingNumImageFileNames[1] = "png/ui/numbers/fightingNum/1.png"
FightingNumImageFileNames[2] = "png/ui/numbers/fightingNum/2.png"
FightingNumImageFileNames[3] = "png/ui/numbers/fightingNum/3.png"
FightingNumImageFileNames[4] = "png/ui/numbers/fightingNum/4.png"
FightingNumImageFileNames[5] = "png/ui/numbers/fightingNum/5.png"
FightingNumImageFileNames[6] = "png/ui/numbers/fightingNum/6.png"
FightingNumImageFileNames[7] = "png/ui/numbers/fightingNum/7.png"
FightingNumImageFileNames[8] = "png/ui/numbers/fightingNum/8.png"
FightingNumImageFileNames[9] = "png/ui/numbers/fightingNum/9.png"
--更新该成员队伍战斗力数据
function UpdateTmpTeamFightNum(fightNum)
    local num = fightNum

    MemberFightNum:deleteAllSubView()

    local NumImageWidth = 31
    local NumImageHeight = 40
    local NumGap = -14
    local NumLength = string.len(num)

    local tempNumStr
    local tempNumInt
    local tempNumImg
    local curNumW = 14

    for i=1, NumLength, 1 do

        tempNumStr = string.sub(num,i,i)
        tempNumInt = tonumber(tempNumStr)
        AddImageView(MemberFightNum, i, curNumW + NumGap, 0, NumImageWidth, NumImageHeight, false, false, false, FightingNumImageFileNames[tempNumInt])
        curNumW = (i * NumImageWidth) + (i - 1) * NumGap
    end

end


--添加该成员队伍中的武侠
function AddMemberHeros( )

    local teamInfo = json4lua_decode( DataCenterGetObjectStringFromTmpDataBase( "user_formation") )

    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    local cardId = nil
    local arr = {}
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                json = DataCenterGetObjectStringFromTmpDataBase( "user_card&&" .. tmpHeroId .. "&&cardId")
                cardId = json4lua_decode( json )
                table.insert(arr, cardId)
            end
        end
    end
    AddMemberHeroToList(arr)
end


--添加该成员队伍中的武侠
function AddMemberHeroToList(data)

    XCLOG("in AddMemberHeroToList")

    local listBgWidth = 105
    local listBgHeight = 105
    local gapX = 2
    local gapY = 5
    local listRowY = 0
    local index = 0
    local itemOffsetX  = 10
    local itemOffsetY  = 0
    local xNum = 5
    MemberHersView:deleteAllSubView()
    local arr = data--ChangeDataToArrById(data)
    local len = #arr
    local i = 1
    local j = 1

    --神兽信息
    local petData = json4lua_decode(DataCenterGetObjectStringFromTmpDataBase( "user_card&&111&&cardId"))
    if petData ~= nil then
        listBgWidth = 86
        listBgHeight = 86
        xNum = 6
    end

    for k=1, 5 do
        if (arr[k] == nil) then
            AddOneMemberHeroToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil)
        else
            AddOneMemberHeroToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, arr[k])
        end
        itemOffsetX = itemOffsetX + listBgWidth + gapX
        j = j + 1
        if (j > xNum) then
            itemOffsetX = 10
            listRowY = listRowY + listBgHeight + gapY
            j = 1
            i = i + 1
        end
    end

    if petData ~= nil then
        AddOneMemberHeroToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, k, petData)
    end


    MemberHersView:setSize(MemberHersView:getWidth(), MemberHersView:getHeight())

end



--添加该成员队伍中的 一个武侠
function AddOneMemberHeroToList( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, cardId)

    XCLOG("in AddOneMemberHeroToList")
    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17

    local baseview = AddView( MemberHersView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )

    if (cardId == nil) then
        AddImageView(baseview, "frame", 0, 0, listBgWidth, listBgHeight, false, false, false, "png/ui/frames/hero_frame_empty.png", true)
        return
    end

    XCLOG("cardId : " .. tostring(json4lua_encode(cardId)))

    local data = GetDataCenterInfoTool("card_base", cardId)

    local HeroItemWidth = listBgWidth
    local HeroItemHeight = listBgHeight

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]


    local qualityType = ""
    local maxStarLevel = data.maxStarLevel
    if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
        qualityType = "green"
    elseif maxStarLevel == 4 then
        qualityType = "blue"
    elseif maxStarLevel == 5 then
        qualityType = "purple"
    end

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, listBgWidth, listBgHeight, false, false, false, heroBgUrl, true)
    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        if data.resID == "9999" then
            local petSkin= GetDataFromDataCenterFromTmpDataBaseByKey("user_card&&".."111".."&&data&&skinId")
            local resID = GetDataFromDataCenterByKey("pet_skin&&"..petSkin.."&&resID2")
            ImageUrl = "png/role/" .. RoleResIDFilter(resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        else
            ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        end
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl, true)
    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)

    local herobottomview = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)

    local posX = 0
    local posY = 0
    local starUrl = ""
    local starView = nil
    local starCount = data.starLevel
    starCount = starCount 
    maxStarLevel = maxStarLevel 
    if starCount < 6 then
        if maxStarLevel > 5  then
            maxStarLevel = 5
        end
        for i=1, maxStarLevel do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
            else
                starUrl = "png/ui/icons/big_star_off.png"
            end
            AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            posX = posX + 16
        end
    else
        starCount = starCount - 5 
        for i=1,5 do
            if i <= starCount then
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, -4, 22, 22, false, false, false, starUrl, true)
            else
                starUrl = "png/ui/icons/small_star_1.png"
                AddImageView( herobottomview, i, posX, 0, 18, 18, false, false, false, starUrl, true)
            end
            posX = posX + 16
        end
    end
    if data.starLevel > 5 then
        posX = 16 * 5
    end
    
    herobottomview:setSize(posX,19)
    herobottomview:setX( (HeroItemWidth - posX)/2 )

end


MEMBER_BTN_TYPE_ADD_FRIEND      = 1
MEMBER_BTN_TYPE_SHIELD_SPEAK    = 2
MEMBER_BTN_TYPE_PROMOTION       = 3
MEMBER_BTN_TYPE_DEMOTION        = 4
MEMBER_BTN_TYPE_CHUAN_WEI       = 5
MEMBER_BTN_TYPE_IMPEACH         = 6
MEMBER_BTN_TYPE_KICK_OUT        = 7
MEMBER_BTN_TYPE_OFFLINE_PVP     = 8
MEMBER_BTN_TYPE_PRIVATE_CHAT    = 9

MemberBtnsInBangzhu = {}            --帮助的按钮列表
MemberBtnsIFuBangzhu = {}           --副帮主的按钮列表
MemberBtnsInZhangLao = {}           --长老的按钮列表
MemberBtnsInBangzhong = {}          --普通帮众的按钮列表

AlliancePostMaxNumData = {}
AlliancePostMaxNumData["1"] = 1 
AlliancePostMaxNumData["2"] = 2 
AlliancePostMaxNumData["3"] = 4 

--通过职位 添加按钮  
function AddMemberBtnsByType( data )
    XCLOG("data....."..json4lua_encode(data))
    local msg = json4lua_encode(data)
    local myPost = GetDataCenterInfoTool("UserArchive&&user_alliance", "myPost")
    local uid = data.uid
    local post = data.myPost

    local json = DataCenterGetCustomData("user_num_uid")
    local curUid = json4lua_decode(json)

    XCLOG("curUid : " .. tostring(curUid))
    XCLOG("uid : " .. tostring(uid))

    local data = {}
    if (curUid == tonumber(uid)) then
        data = {}
        msg = nil
    elseif myPost == 1 then
        data = MemberBtnsInBangzhu
    elseif myPost == 2 then
        data = MemberBtnsIFuBangzhu
    elseif myPost == 3 then
        data = MemberBtnsInZhangLao
    else
        data = MemberBtnsInBangzhong
    end
    local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
    XCLOG("ProxyjsonStr .. "..tostring(ProxyjsonStr) )
    local Proxy = 0
    if ProxyjsonStr ~= nil and  GetAllianceProxyBangzhuChannels() == true then
        Proxy = json4lua_decode(ProxyjsonStr)
        if tonumber(Proxy) ~= 0 and tonumber(Proxy) == tonumber(uid) then
            MemberPostLabel:setText(GetMultiLang("ml_AllianceHallWindow&&ProxyGangMaster"))
        end
        if tonumber(Proxy) ~= 0 and tonumber(Proxy) == tonumber(curUid) and tonumber(curUid) ~= tonumber(uid) then
            XCLOG("OK SHOW ProxyProxyProxyProxyProxy " .. Proxy .. "  " .. curUid .. "  " ..uid )
            data = MemberBtnsInBangzhu
        end
        if tonumber(Proxy) ~= 0 and tonumber(Proxy) == tonumber(curUid) then
            myPost = 1
        elseif tonumber(Proxy) ~= 0 and tonumber(Proxy) == tonumber(uid) then
            post = 1
        end
    end
    if (myPost >= post) and (curUid ~= tonumber(uid)) then
        data = MemberBtnsInBangzhong
    end
    XCLOG("myPostmyPostmyPostmyPost" .. myPost .. "  " .. post)
    AddMemberBtnToList(data , msg)
end

--添加按钮  根据职位
function AddMemberBtnToList(data , msg)

    XCLOG("in AddMemberBtnToList")

    local listBgWidth = 186
    local listBgHeight = 57
    local gapX = 50
    local gapY = 10

    local listRowY = 0
    local index = 0
    local itemOffsetX  = 70
    local itemOffsetY  = 0
    local xNum = 2

    MemberBtnsView:deleteAllSubView()

    local arr = data
    local len = #arr

    local i = 1
    local j = 1

    for k=1, len do

        -- AddOneMemberBtnToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, nil, nil)
        AddOneMemberBtnToList(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 70
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end
    end
    -- AddPrivateChatBtn( listRowY, itemOffsetX, listBgWidth, listBgHeight, msg )
    MemberBtnsView:setSize(MemberBtnsView:getWidth(), MemberBtnsView:getHeight())
end


--添加成员详情中的一个按钮
function AddOneMemberBtnToList( listRowY, itemOffsetX, listBgWidth, listBgHeight, btnType)

    XCLOG("in AddOneMemberBtnToList")
    --  local AlignCenter = 2
    local fontType20 = "Default-20"
    local fontType22 = "Default-22"
    local fontType24 = "Default-24"
    local fontSize20 = 20

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17

    local baseview = AddView( MemberBtnsView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )

    local clickFunc = ""
    local btnText = ""
    if (btnType == MEMBER_BTN_TYPE_CHUAN_WEI) then
        if (CurMemberDetailData.myPost ~= 2) then
            baseview:setHide(true)
            return
        else
            local json = DataCenterGetCustomData("user_num_uid")
            local curUid = json4lua_decode(json)
            local ProxyjsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&proxyId")
            local Proxy = 0
            if ProxyjsonStr ~= nil and  GetAllianceProxyBangzhuChannels() == true then
                Proxy = json4lua_decode(ProxyjsonStr)
                if tonumber(Proxy) == tonumber(curUid) then
                    baseview:setHide(true)
                    return
                end
            end
        end

        clickFunc = "OnChuanWeiClick"
        btnText = GetMultiLang("ml_AllianceTipWindow&&passBossPost")
        AddButtonView( baseview, "btn1", 0, 0, listBgWidth, listBgHeight, clickFunc, "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_yellow_middle_btn.png", "png/ui/generalButtons/gang_yellow_middle_btn_on.png", 0)

    elseif (btnType == MEMBER_BTN_TYPE_IMPEACH) then
        clickFunc = "OnImpeachClick"
        btnText = GetMultiLang("ml_AllianceTipWindow&&impeach")
        AddButtonView( baseview, "btn1", 0, 0, listBgWidth, listBgHeight, clickFunc, "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_red_middle_btn.png", "png/ui/generalButtons/gang_red_middle_btn_on.png", 0)

    else
        if (btnType == MEMBER_BTN_TYPE_ADD_FRIEND) then
            clickFunc = "OnAddFriendClick"
            btnText = GetMultiLang("ml_AllianceTipWindow&&addFriend")

        elseif (btnType == MEMBER_BTN_TYPE_SHIELD_SPEAK) then
            clickFunc = "OnShieldSpeakClick"
            btnText = GetMultiLang("ml_AllianceTipWindow&&shielSpeak")

        elseif (btnType == MEMBER_BTN_TYPE_PROMOTION) then
            clickFunc = "OnPromotionClick"
            btnText = GetMultiLang("ml_AllianceTipWindow&&promotionPost")

        elseif (btnType == MEMBER_BTN_TYPE_DEMOTION) then
            clickFunc = "OnDemotionClick"
            btnText = GetMultiLang("ml_AllianceTipWindow&&demotionPost")

        elseif (btnType == MEMBER_BTN_TYPE_KICK_OUT) then
            clickFunc = "OnKickOutClick"
            btnText = GetMultiLang("ml_AllianceTipWindow&&kickOut")
        elseif (btnType == MEMBER_BTN_TYPE_PRIVATE_CHAT) then
            clickFunc = "OnPrivateMessageButtonPressed"
            btnText = GetMultiLang("ml_ChatingRoomWindow&&chatingInprivate")
        elseif (btnType== MEMBER_BTN_TYPE_OFFLINE_PVP ) then
            clickFunc = "OnOfflinePVPClick"
            btnText = GetMultiLang("ml_GeneralLang&&offline_pvp_battle")
        else 
            return
        end

        AddButtonView( baseview, "btn1", 0, 0, listBgWidth, listBgHeight, clickFunc, "", 24, "ffffffff", false, nil, "png/ui/generalButtons/gang_middle_btn.png", "png/ui/generalButtons/gang_middle_btn_on.png", 0)
    end

    local btnLabel = AddLabelView(baseview, "btnLabel", 0, 0, listBgWidth, listBgHeight, AlignCenter, "Default-24", 24, FONT_COLOR_WHITE, false, btnText)
    btnLabel:setEnable(false)

end

TargetPost = nil
--点击 提升职位
function OnPromotionClick( btn )
    if (CurMemberDetailData.myPost == 2) then
        ShowFloatMessage( GetMultiLang("ml_AllianceTipWindow&&maxPostTip"), 1 )
        return
    end

    TargetPost = GetTargetPost(CurMemberDetailData.myPost, -1)
    XCLOG("TargetPost : " .. tostring(TargetPost))

    local fullFlag = CheckTargetPostFull(TargetPost)
    if (fullFlag == true) then
        ShowFloatMessage( GetMultiLang("ml_AllianceTipWindow&&targetPostMax"), 1 )
        return
    end

    local DataTable = {}
    DataTable[1] = "Alliance.setPost"
    DataTable[2] = {CurMemberDetailData.uid, TargetPost}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnPromotionClickEnd", 1)

end

--点击提升职位按钮  回调
function OnPromotionClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnPromotionClickEnd  str : " .. str )

    if (ec == 0) then

        local bos = ByteArrayOutputStream()
        bos:writeInt( CurMemberDetailData.uid )
        bos:writeInt( TargetPost )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_CHANGE_MEMBER_POST, bis, "AllianceHallWindow", true)

        local members = GetDataCenterInfoTool("UserArchive&&alliance_info&&members")
        local len = #members
        for i=1, len do 
            if (members[i].uid == CurMemberDetailData.uid) then
                XCLOG(" members[i].uid == CurMemberDetailData.uid ")
                members[i].myPost = TargetPost
                break
            end
        end

        DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info&&members", tostring(json4lua_encode(members)))


        MemberDetailCloseClick()

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
        -- ShowErrorCodeMessage(ec)
    end

end


--点击降职按钮
function OnDemotionClick( btn )

    TargetPost = GetTargetPost(CurMemberDetailData.myPost, 1)
    if (TargetPost == -1) then
        ShowFloatMessage( GetMultiLang("ml_AllianceTipWindow&&minPostTip"), 1 )
        return
    end
    XCLOG("TargetPost : " .. tostring(TargetPost))

    local fullFlag = CheckTargetPostFull(TargetPost)
    if (fullFlag == true) then
        ShowFloatMessage( GetMultiLang("ml_AllianceTipWindow&&targetPostMax"), 1 )
        return
    end

    local DataTable = {}
    DataTable[1] = "Alliance.setPost"
    DataTable[2] = {CurMemberDetailData.uid, TargetPost}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnDemotionClickEnd", 1)

end


--点击降职按钮 回调
function OnDemotionClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnDemotionClickEnd  str : " .. str )

    if (ec == 0) then

        local bos = ByteArrayOutputStream()
        bos:writeInt( CurMemberDetailData.uid )
        bos:writeInt( TargetPost )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_CHANGE_MEMBER_POST, bis, "AllianceHallWindow", true)

        local members = GetDataCenterInfoTool("UserArchive&&alliance_info&&members")
        local len = #members
        for i=1, len do 
            if (members[i].uid == CurMemberDetailData.uid) then
                XCLOG(" members[i].uid == CurMemberDetailData.uid ")
                members[i].myPost = TargetPost
                break
            end
        end

        DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info&&members", tostring(json4lua_encode(members)))

        MemberDetailCloseClick()

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end

end


--检测目标职位 是否已满员
function CheckTargetPostFull( targetPost )

    XCLOG("CheckTargetPostFull  targetPost : " .. tostring(targetPost))

    targetPost = tonumber(targetPost)

    local membersData = GetDataCenterInfoTool("UserArchive&&alliance_info&&members")
    if (membersData == nil) then
        return false
    end

    XCLOG("CheckTargetPostFull  membersData : " .. tostring(json4lua_encode(membersData)))

    local count = 0
    local len = #membersData
    for i=1, len do 
        XCLOG("i : " .. tostring(i))
        XCLOG("membersData[i].myPost  : " .. tostring(membersData[i].myPost))
        if (membersData[i].myPost == targetPost) then
            XCLOG("membersData[i].myPost == targetPost")
            count = count + 1
            if (AlliancePostMaxNumData[tostring(targetPost)] ~= nil and count >= AlliancePostMaxNumData[tostring(targetPost)]) then
                return true
            end
        end
    end

    return false
end


--获取目标职位
-- num: -1表示前一个职位  1表示下一个职位
function GetTargetPost( post, num )
    local allPostData = GetDataCenterInfoTool("alliance_post") 
    local arr = ChangeDataToArrById(allPostData)

    XCLOG("GetTargetPost   arr : " .. tostring(json4lua_encode(arr)))
    XCLOG("post : " .. tostring(post))
    XCLOG("num : " .. tostring(num))

    local len = #arr
    for i=1, len do 
        if (arr[i].id == post) then
            XCLOG("GetTargetPost   arr[i] " .. tostring(json4lua_encode(arr[i])))
            if (arr[i+num] ~= nil) then
                return arr[i+num].id
            end
            break
        end
    end

    return -1
end

--排序
function SortFuncOnPost( a, b )
    return tonumber(a) < tonumber(b)
end


--点击添加好友按钮
function OnAddFriendClick(  )
    local DataTable = {}
    DataTable[1] = "Msg.sendFriendMsg"
    DataTable[2] = {CurMemberDetailData.uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnAddFriendClickEnd", 1, true)
end

--点击添加好友按钮回调
function OnAddFriendClickEnd(msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnAddFriendClickEnd  str : " .. str )

    if (ec == 0) then

        local message = nil
        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            message = GetMultiLang("ml_FriendListWindow&&targetFriendMax")
        elseif (tmpTable.flag == 2) then
            message = GetMultiLang("ml_FriendListWindow&&yourFriendMax")
        elseif (tmpTable.flag == 3) then
            message = GetMultiLang("ml_FriendListWindow&&hasFriend")
        else
            message = GetMultiLang("ml_FriendListWindow&&applySuccess")
        end
        ShowMessage(MainWindow, "tip", nil, message, nil, nil, nil, nil, false)

    else
        ShowErrorCodeMessage(ec)
    end
end


--点击传位按钮
function OnChuanWeiClick(  )
    local DataTable = {}
    DataTable[1] = "Alliance.abdicate"
    DataTable[2] = {CurMemberDetailData.uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnChuanWeiClickEnd", 1, true)
end

--点击传位按钮 回调
function OnChuanWeiClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnChuanWeiClickEnd  str : " .. str )

    if (ec == 0) then

        local bos = ByteArrayOutputStream()
        bos:writeInt( CurMemberDetailData.uid )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_CHUAN_WEI_BANG_ZHU, bis, "AllianceHallWindow", true)

        MemberDetailCloseClick()

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end

--点击踢出按钮
function OnKickOutClick(  )
    if IsCanExitAllianceInCityBattle() == false then
        ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&notLeaveAllianceInCityBattle"), 2)
        return
    end
    local DataTable = {}
    DataTable[1] = "Alliance.kickoutMember"
    DataTable[2] = {CurMemberDetailData.uid}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnKickOutClickEnd", 1, true)
end


--点击踢出按钮 回调
function OnKickOutClickEnd( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "OnKickOutClickEnd  str : " .. str )

    if (ec == 0) then

        local bos = ByteArrayOutputStream()
        bos:writeInt( CurMemberDetailData.uid )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_ALLIANCE_KICK_OUT, bis, "AllianceHallWindow", true)

        MemberDetailCloseClick()

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end


--关闭成员列表界面
function MemberDetailCloseClick(  )
    if (MemberDetailBgView ~= nil) then
        MemberDetailBgView:setHide(true)
    end

    thisGroup:setHide(true)
end

--点击切磋按钮
function OnOfflinePVPClick()
    if CurMemberDetailData~=nil and CurMemberDetailData.uid~=nil then
        local bos = ByteArrayOutputStream()
        XCLOG( "CurMemberDetailData.uid : " .. tostring(CurMemberDetailData.uid) ) 
        bos:writeUTF8( tostring(CurMemberDetailData.uid) )
        local bis = OutputStreamToInputStream( bos )

        sendEvent( EVENT_SHOW_OFFLINE_PVP_CONFIRM_WINDOW, bis, "MessageLayer" )
        thisGroup:setHide(true)
    end
end

--点击修改帮派名称按钮
function ChangeGangNameBtnClick(  )
    CurTargetName = ChangeNameEditor:getText()

    --不能含有特殊字符
    local a, num = string.gsub(CurTargetName, "[%_%!%`%'%\"%:%/%^%\\%&%%%$%#%@%(%)%-%+*]", ".")
    if (a == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num == nil) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    elseif (num > 0) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegalCharacter"), nil, nil, nil, nil, false)
        return
    end

    --首字符末字符不能是空格
    local firstChar = string.sub(CurTargetName,1,1)
    local endChar = string.sub(CurTargetName,-1,-1)
    XCLOG( "firstChar : " .. tostring(firstChar ) )
    XCLOG( "endChar : " .. tostring(endChar ) )
    if firstChar==" " or endChar==" " then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&illegal_first_or_end_char"), nil, nil, nil, nil, false)
        return
    end


    local nameNum = utfstrlen(CurTargetName)
    if (nameNum <= 1 or nameNum > 8) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2( "ml_CreateNameWindow&&lenLimite", 2, 2, 8), nil, nil, nil, nil, false)
        return
    end

    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&alliance_info&&name")
    local customName = json4lua_decode(jsonStr)


    if (customName == CurTargetName) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_CreateNameWindow&&theSameName"), nil, nil, nil, nil, false)
        return
    end

    if (GetBagArchiveId(5005) == nil) then

        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&itemNotEnough"), nil, nil, nil, nil, false)
        -- ShowMessage(MainWindow, "tip", nil, "改名令牌不足，是否去商店购买？", "去商店", nil, GotoShop, nil)
        return
    end


    local DataTable = {}
    DataTable[1] = "Alliance.changeName"
    DataTable[2] = {CurTargetName}
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "ChangeGangNameBtnClickEnd", 1, true)

end


--点击修改帮派名称按钮  回调
function ChangeGangNameBtnClickEnd( msg, is )
     local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "ChangeGangNameBtnClickEnd  str : " .. str )

    if (ec == 0) then

        local tmpTable = json4lua_decode(str)
        if (tmpTable.flag == 1) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&hasName"), nil, nil, nil, nil, false)
            return
        elseif (tmpTable.flag == 2) then
            ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&itemNotEnough"), nil, nil, nil, nil, false)
            return
        end
       
        local json = DataCenterGetCustomData("alliance_detail_data")
        local tmpAllianceDetailData = json4lua_decode(json)

        if (tmpAllianceDetailData ~= nil) then
            tmpAllianceDetailData.name = CurTargetName
            DataCenterSetCustomData("alliance_detail_data", json4lua_encode(tmpAllianceDetailData))
            DataCenterUpdateUserArchiveObject("UserArchive&&alliance_info", json4lua_encode(tmpAllianceDetailData))
        end

        ShowFloatMessage(GetMultiLang("ml_AllianceHallWindow&&changeSuccess"), 1)
        sendEvent(EVENT_CHANGE_ALLIANCE_NAME, nil, "AllianceHallWindow", true)
        ChangeNameCloseClick()

        sendEvent(EVENT_REFRESH_HEADER_ALLIANCE, nil, "Header",true)

    elseif (ec == 102) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&noAlliance"), nil, nil, RefreshHasLeaveAlliance, nil, false)

    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceHallWindow&&dataChanged"), nil, nil, DataErrorNeedRefresh, nil, false)
    end
end



DissolveAllianceBgView = nil
DissolveAllianceSmallView = nil
DissolveAllianceColseBtn = nil
--显示 解散帮派 二级确认面板
function CheckDissolveAlliance(  )

    thisGroup:setHide(false)

    local width = 464
    local height = 298

    DissolveAllianceEditor:editorClear()
    DissolveAllianceBgView:setHide(false)
    LastShowView = DissolveAllianceBgView

end

--关闭 解散帮派 二级确认面板
function DissolveAllianceCloseClick(  )
    if (DissolveAllianceBgView ~= nil) then
        DissolveAllianceBgView:setHide(true)
    end

    thisGroup:setHide(true)
end
--私聊
function OnPrivateMessageButtonPressed( self )
    XCLOG("OnPrivateMessageButtonPressed( self ) "..json4lua_encode(CurMemberDetailData))
    -- local data = FriendsData[CurSelectKey]
    -- XCLOG("PrivateMessage.."..tostring(json4lua_encode(data)))
    -- if data ~= nil and data.uid ~= nil then
        local messageData = {}
        messageData.uid = CurMemberDetailData.uid
        messageData.name = CurMemberDetailData.name
        XCLOG("messageData.."..json4lua_encode(messageData))
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( json4lua_encode(messageData) )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_PRIVATE_MESSAGE_FRIEND_ENEMY_INFO, bis, "ChatingRoomWindow")
        thisGroup:setHide(true)
    -- end
end

--点击解散按钮
function DissolveAllianceBtnClick(  )
    local targetText = DissolveAllianceEditor:getText()
    if (targetText ~= GetMultiLang("ml_AllianceTipWindow&&disbandAlliance")) then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&verifyFail"), nil, nil, nil, nil, false)
        DissolveAllianceCloseClick()
        return
    end

    sendEvent(EVENT_SHOW_DISSOLVE_ALLIANCE, nil, "AllianceHallWindow", true)
    DissolveAllianceCloseClick()
end


--检测背包中是否含有指定物品（帮派改名道具）
function GetBagArchiveId(keyId)

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local userItem = nil
    if (json == nil) then
        userItem = {}
    else
        userItem = json4lua_decode(json)
        for key, value in pairs(userItem) do
            if (value.itemId == keyId) then
                return key
            end
        end
    end

    return nil
end


--数据发生变化  关闭显示面板  退到FairyLand
function RefreshHasLeaveAlliance(  )
    sendEvent(EVENT_LEAVE_ALLIANCE, nil, "FairyLand", true)
    ShowWindowByName("FairyLand")

    HideShowView()
end

--数据发生变化  关闭显示面板  退到FairyLand
function DataErrorNeedRefresh(  )
    sendEvent(EVENT_GAME_LOG_OUT, nil, "FairyLand", true)
    ShowWindowByName("FairyLand")

    HideShowView()
end



--关闭当前显示的面板
function HideShowView(  )
    if (LastShowView ~= nil) then
        LastShowView:setHide(true)
    end

    thisGroup:setHide(true)
end


-- *************************************************
-- onEvent Functions
-- *************************************************

function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then
        HideShowView()
   	elseif msgid == EVENT_SHOW_ADD_CONTRIB_VIEW then
        XCLOG("in EVENT_SHOW_ADD_CONTRIB_VIEW")
        --显示捐献帮贡窗口
        ShowAddContirbView()
    elseif msgid == EVENT_SHOW_ADD_ENERGY_VIEW then
        XCLOG("in EVENT_SHOW_ADD_ENERGY_VIEW")
        --显示强身窗口
        ShowAddEnergyView()
    elseif msgid == EVENT_SHOW_CHANGE_GANG_NAME_VIEW then
        XCLOG("in EVENT_SHOW_CHANGE_GANG_NAME_VIEW")
        --显示修改帮名窗口
        ShowChangeGangNameView()
    elseif msgid == EVENT_SHOW_CHANGE_GANG_ICON_VIEW then
        XCLOG("in EVENT_SHOW_CHANGE_GANG_ICON_VIEW")
        --显示修改帮派图标窗口
        ShowChangeGangIconView(is)
    elseif msgid == EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW then
        XCLOG("in EVENT_SHOW_CHANGE_GANG_CONDITION_VIEW")
        --显示修改帮派条件窗口
        ShowChangeGangConditionView(is)
    elseif msgid == EVENT_SHOW_MEMBER_DETAIL_INFO_VIEW then
        XCLOG("in EVENT_SHOW_MEMBER_DETAIL_INFO_VIEW")
        --显示帮派成员详情窗口
        ShowMemberDetailInfoView(is)
    elseif msgid == EVENT_SHOW_CHECK_DISSOLVE_ALLIANCE then
        XCLOG("in EVENT_SHOW_CHECK_DISSOLVE_ALLIANCE")
        --显示解散帮派二级确认面板
        CheckDissolveAlliance()

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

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






























