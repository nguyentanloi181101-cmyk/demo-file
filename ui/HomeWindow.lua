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

TeamHeaderContainers = {}
TeamHeaderTypeViewContainers = {}
TeamHeaderParticleViews = {}
TeamHeaderImages = {}
TeamHeaderTypeImages = {}
TeamHeaderButtons = {}

CurrentTeamHeros = {}

HasShownNotice = false
IsRefreshed = false
RefreshMail	= false
NeedShowFinger = false
CustomerShowFinger = false
CanNotShowFinger = false
NoNeedContinious = false
IsNeedShowYnInfo = true

-- ************************************************************************************************************************************
-- CODE SEGMENT 

MaxLevelQualityParticleNames = {}
MaxLevelQualityParticleNames[CARD_QUALITY_TYPE_GREEN] = "UI-wood"
MaxLevelQualityParticleNames[CARD_QUALITY_TYPE_BLUE] = "UI-water"
MaxLevelQualityParticleNames[CARD_QUALITY_TYPE_PURPLE] = "UI-drak"
MaxLevelQualityParticleNames[CARD_QUALITY_TYPE_ORANGE] = "UI-fire"
MaxLevelQualityParticleNames[CARD_QUALITY_TYPE_RED] = "UI-fire"

HeroBGInLowDevicePerformance = {}
HeroBGInLowDevicePerformance[CARD_QUALITY_TYPE_GREEN] = "ff2d8010"
HeroBGInLowDevicePerformance[CARD_QUALITY_TYPE_BLUE] = "ff13498d"
HeroBGInLowDevicePerformance[CARD_QUALITY_TYPE_PURPLE] = "ff511e84"
HeroBGInLowDevicePerformance[CARD_QUALITY_TYPE_ORANGE] = FONT_COLOR_ORANGE

ButtomButtonBarImageSrcs = {}
ButtomButtonBarImageSrcs[HOME_BUTTON_CONTINIOUSE_LOGIN_FIRST7] = "png/ui/windows/HomeWindow/button_continiouse_login_first7.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_ACHIEVEMENG] = "png/ui/windows/HomeWindow/button_achievement.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_BAG] = "png/ui/windows/HomeWindow/button_bag.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_MAIL] = "png/ui/windows/HomeWindow/button_mail.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_CONFIG] = "png/ui/windows/HomeWindow/button_config.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_EQUIPMENT] = "png/ui/windows/HomeWindow/button_equipment.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_FRIENDS] = "png/ui/windows/HomeWindow/button_friends.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_JUNIOR_MARKET] = "png/ui/windows/HomeWindow/button_junior_market.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_SWALLOW_HERO] = "png/ui/windows/HomeWindow/button_swall_hero.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_PIECE_SHOP] = "png/ui/windows/HomeWindow/button_piece_shop.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_HERO_BOOK] = "png/ui/windows/HomeWindow/button_hero_book.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_TRUMP] = "png/ui/windows/HomeWindow/button_trump.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_EDIT_TEAM] = "png/ui/windows/HomeWindow/button_edit_team.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_FIVE_ELEMENTS] = "png/ui/windows/HomeWindow/button_five_elements.png"
ButtomButtonBarImageSrcs[HOME_BUTTON_CLEVER_ANIMAL] = "png/ui/windows/HomeWindow/button_lingshou.png"


BottomButtonBarNames = {}
BottomButtonBarNames[1] = HOME_BUTTON_EDIT_TEAM
BottomButtonBarNames[2] = HOME_BUTTON_SWALLOW_HERO  --吞噬
BottomButtonBarNames[3] = HOME_BUTTON_EQUIPMENT
BottomButtonBarNames[4] = HOME_BUTTON_TRUMP
BottomButtonBarNames[5] = HOME_BUTTON_JUNIOR_MARKET
BottomButtonBarNames[6] = HOME_BUTTON_PIECE_SHOP
BottomButtonBarNames[7] = HOME_BUTTON_FIVE_ELEMENTS --五行
BottomButtonBarNames[8] = HOME_BUTTON_CLEVER_ANIMAL --灵兽
BottomButtonBarNames[9] = HOME_BUTTON_BAG
-- BottomButtonBarNames[8] = HOME_BUTTON_MAIL
BottomButtonBarNames[10] = HOME_BUTTON_FRIENDS
BottomButtonBarNames[11] = HOME_BUTTON_HERO_BOOK
BottomButtonBarNames[12] = HOME_BUTTON_CONFIG


MailData   = nil
MailDataTable   = nil
MailIndex = nil
NewMailCount = 0

WeekGuideShown = false
HasShownContiniouseLogin = false
ShouldRefreshButtons = false

LOCAL_EVENT_BOTTOM_BUTTON_PAGE_CHANGED = 1

ButtomButtonBarViews = {}
ButtomButtonBarTipBGImages = {}
ButtomButtonBarTipNumTfs = {}
BottomButtonBarTipContainers = {}
BottomButtonBarTipIds = {}
BottomButtonBarPageIds = {}
ActivityBtnRefreshID = nil
RefreshActivityStatusID = nil
ButtonTipNums = {}					--各个小红点上的数字

AccountActivateRequireLevel    = 0 --账号激活自动弹出等级
IsNeedSendHttpAccountActivate  = true --是否需要自动弹出账号激活面板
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
	RegistRareItemRefreshTimer()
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

    -- Print all skill base stuff
    -- XCLOG("ok in homewindow onShow... BadAss!!!!!")
    -- local skillBaseKeysString = DataCenterGetUserArchiveObjectMemberKeys("skill_base")
    -- skillBaseKeys = json4lua_decode(skillBaseKeysString)
    -- local skillBaseKeysLen = #skillBaseKeys
    -- local skillData = nil
    -- local skillDataJson = ""
    -- for i = 1, skillBaseKeysLen do
    --     skillDataJson = DataCenterGetUserArchiveObjectString("skill_base&&" .. skillBaseKeys[i])
    --     skillData = json4lua_decode(skillDataJson)
    --     XCLOG(tostring(skillData.id) .. "||" .. tostring(skillData.name) .. "||" .. tostring(skillData.desc))
    -- end
    -- XCLOG("ok in homewindow onShow... BadAss!!!!!")

    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
	
	TeamHeaderInitialization()
	DeleteHeaderSubViews()
	UpdateCurrentTeamHerosData()
	UpdateTeamHeader()
    
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Home" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_CHATINGROOM , nil, "UIMainFrame",true)
	
	if ShouldRefreshButtons==true then
		RebuildBottomButtonBar()
		BuildBottomScrollButton()
		ShouldRefreshButtons = false
	else	
		BottomButtonBarPageView:setCurrentPage( BottomButtonBarPageIds[1] )
		CurrentPageIndex =1
		CheckBottomScrollButtonVisible()
	end
	
	PlayBGMusic()
	StartGuideMode()
    StartNewGuideMode()
    StartLevelGuideMode()
	
	TransIds = nil
	TransIds = {}
    ShowSystemNotice()

    ConfigActivityButtons()
    
	if RefreshMail == false then
		RefreshMail = true
		ConfigMailButtonStatus()
	end
    if IsRefreshed == false then
        CheckCompTask()
        GetUCVip()
        IsRefreshed = true
    end
    
    --判断是否应该显示首充按钮
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay")
    if json~=nil then
    	local data = json4lua_decode(json)
	    local coin = tonumber(data.coin)
        local drawed = tonumber(data.drawed)
	    if coin ~= nil and coin > 0 and drawed == 1 then
	    	thisGroup:RetainImage( "png/ui/windows/HomeWindow/button_recharge.png" )
	    	HomeWindow_ChongzhiButton:setClick( "OnChongZhiClick")
	    	HomeWindow_ChongZhiButtomImage:setImage( "png/ui/windows/HomeWindow/button_recharge.png")
	    else
	    	thisGroup:RetainImage( "png/ui/windows/HomeWindow/button_first_pay.png" )
	    	HomeWindow_ChongZhiButtomImage:setImage( "png/ui/windows/HomeWindow/button_first_pay.png")
	    	HomeWindow_ChongzhiButton:setClick( "GoToFirstPayWindow")
	    end
    end

    if GuideStep >= GUIDE_FINAL_STEP then
        local rewardFlag = 0
        local reardFlagJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_preference&&guideReward")
        if reardFlagJson ~= nil then
            rewardFlag = json4lua_decode(reardFlagJson)
        end
        if rewardFlag == 1 then
            local rewardCount = GetGlobalSettingsByKey("guideReward")
            local guideMessage = GetMultiLang2("ml_Guide&&10_Dock_HomeButton", 1, rewardCount)
            ShowMessage(HomeWindow, "", nil, guideMessage, GetMultiLang("ml_Guide&&Guide_over_button"),nil, onSaveWorld, nil,false )
        end

        if IsInNewGuide()==false then
        	if GetIsForAppStoreReview()==false and HasShownNotice == true and GuideStep >= GUIDE_FINAL_STEP and IsInNewGuide()==false and NoNeedContinious == false then
        		local bos = ByteArrayOutputStream()
				bos:writeBool( false )
				local bis = OutputStreamToInputStream( bos )
			    sendEvent( EVENT_SHOW_CONTINIOUSLOGIN_WINDOW, bis ,"MessageLayer" )
			    ShowVipLevelTip()
        	end
        	ShowTwelveYearButton()	--判断并显示越南12岁提示面板
            if IsNeedShowYnInfo == true and IsAutoShowAgeInfo() == true then
                ShowTwelveYearInfo()
                IsNeedShowYnInfo = false
            end
        end
    end
    
	hideAwaitingPrompt()
	ShowFingerOnNewestChapter()		--显示弱引导
    ComputingRedRound()
    
    if IsShowWorldCupActivity() == true and ActivityButtonsRendered == true then
        -- Chris intentionally commented
        GetPayActivityData()
    end
    ShowAccountActivateView()
    ShowMonthCard()  --新月卡功能
end

function ShowAccountActivateView()
    if IsYNPlatformChannel() == false or IsShowAccountActivateFunction() == false then
        return
    end
    local step = GetDataFromDataCenterByKey("UserArchive&&user_preference&&registerUser")
    XCLOG("ShowAccountActivateView homewindow1: "..tostring(step))
    -- XCLOG("ShowAccountActivateView homewindow2: "..tostring(ACCOUNT_ACTIVATE_STEP_THREE))
    if step == ACCOUNT_ACTIVATE_STEP_TWO then
        XCLOG("ShowAccountActivateView homewindow3")
        HomeWindow_AccountActivateRedPoint:setHide(true)
    elseif step == ACCOUNT_ACTIVATE_STEP_THREE then
        XCLOG("ShowAccountActivateView homewindow4")
        HomeWindow_AccountActivateButton:setHide(true)
        HomeWindow_AccountActivateRedPoint:setHide(true)
        return
    end
    -- XCLOG("ShowAccountActivateView homewindow4")
    if IsNeedSendHttpAccountActivate == false then
        return
    end
    
    HomeWindow:setEnable(false)
    local requestData = {}
    requestData[1] = "Activity.getUserInfo"
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "ShowAccountActivateView For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnAccountActivateRequestCallBack", 1)
end

function OnAccountActivateRequestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnAccountActivateRequestCallBack: "..tostring(str))
    if ec == 0 then
        IsNeedSendHttpAccountActivate = false
        if str ~= nil then
            local data = json4lua_decode(str)
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUser", json4lua_encode(data.registerUser))
            DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&registerUserTime", json4lua_encode(data.registerUserTime))
            local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
            local playerLevel = json4lua_decode( json )
            XCLOG("AccountActivateRequireLevel: "..tostring(AccountActivateRequireLevel))
            XCLOG("playerLevel: "..tostring(playerLevel))
            if data.registerUser ~= ACCOUNT_ACTIVATE_STEP_THREE then
                XCLOG("ShowAccountActivateView homewindow00")
                HomeWindow_AccountActivateRedPoint:setHide(false)
                HomeWindow_AccountActivateButton:setHide(false)
                if data.registerUser == ACCOUNT_ACTIVATE_STEP_TWO then
                    HomeWindow_AccountActivateRedPoint:setHide(true)
                end
                if AccountActivateRequireLevel <= playerLevel and IsAutoShowAccountActivateFunction() == true then
                    XCLOG("ShowAccountActivateView homewindow11")
                    
                    local bos = ByteArrayOutputStream()
                    bos:writeUTF8("AccountActivateWindow" )
                    bos:writeBool( true )
                    bos:writeBool( true )
                    local bis = OutputStreamToInputStream( bos )
                    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
                end
            elseif data.registerUser == ACCOUNT_ACTIVATE_STEP_THREE then
                XCLOG("ShowAccountActivateView homewindow3")
                HomeWindow_AccountActivateButton:setHide(true)
                HomeWindow_AccountActivateRedPoint:setHide(true)  
            end
        end
    else
        ShowErrorCodeMessage(ec)
    end
    HomeWindow:setEnable(true)
end

function ShowMonthCard()
    if IsShowNewMonthCard() == true then
        HomeWindow_MonthCardButton:setHide(false)
        --在此判断是否显示小红点
        HomeWindow_MonthCardRedPoint:setHide(true)
        local monthCardData = GetDataFromDataCenterByKey("activity_month_card")
        local monthCardRewardData = GetDataFromDataCenterByKey("UserArchive&&user_activity&&data&&month_card")
        XCLOG("ShowMonthCard monthCardRewardData: "..tostring(json4lua_encode(monthCardRewardData)))
        local currentTime = DataCenterGetServerTime()
        if monthCardRewardData == nil then
            return
        end 
        for k, v in pairs(monthCardData) do 
            local id = tostring(v.id)
            if monthCardRewardData.days[id] == nil or monthCardRewardData.days[id] <= currentTime then --无月卡
                if monthCardRewardData.coin >=  v.pay then
                    HomeWindow_MonthCardRedPoint:setHide(false)
                    return
                end
            else  --有月卡
                if IsGetMonthCardReward(v.id, monthCardRewardData.rewards) == false then  
                    HomeWindow_MonthCardRedPoint:setHide(false)
                    return
                end
            end 
        end
    end
end

function IsGetMonthCardReward(monthCardId, rewards)
    for i, v in ipairs(rewards) do
        if v == monthCardId then
            return true
        end
    end
    return false
end

function OnMonthCardButtonClicked(btn)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("MonthCardWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function GetUCVip()
	IsUCVip = GetDataFromDataCenterByKey("UserArchive&&uc_vip")
    if IsUCVip == nil then
        IsUCVip = 0
    end
end

function GetGlobalSettingsByKey( key )
    local globalSettingJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    local GlobalSetting = json4lua_decode(globalSettingJson)
    return GlobalSetting
end

function onSaveWorld(self)
    local DataTable = {}
    DataTable[1] = "Activity.drawGuideReward"
    paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetGuideRewardCallback", 1)
end

function OnGetGuideRewardCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&guideReward", json4lua_encode(0))
    else
        ShowErrorCodeMessage(ec)
    end
end

function GoToFirstPayWindow()
    ShowWindowByName("FirstPayWindow",true)
end

function ShowSystemNotice()
    if GuideStep >= GUIDE_FINAL_STEP and HasShownNotice == false and IsInNewGuide() == false then
        local noticeInfoJson = DataCenterGetUserArchiveObjectString( "UserArchive&&bulletin")
        if noticeInfoJson ~= nil then
            local noticeData = json4lua_decode(noticeInfoJson)
            if #noticeData <= 0 then
                HasShownNotice = true
                return
            end
            local infoBos = ByteArrayOutputStream()
            infoBos:writeUTF8( noticeInfoJson )
            local infoBis = OutputStreamToInputStream( infoBos )
            sendEvent( EVENT_SYSTEM_NOTICE_INFO, infoBis, "SystemNoticeWindow" )

            local bos = ByteArrayOutputStream()
            bos:writeUTF8( "SystemNoticeWindow" )
            bos:writeBool( false )
            bos:writeBool( true )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
        else
            HasShownNotice = true
        end
    end
end

function PlayBGMusic()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( BGMusicSrcs["MainUIMusic"] )
    bos:writeBool( true )
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_MUSIC, bis, "UIMainFrame" )
end

function onHide()
	XCLOG( "On hide HomeWindow")
	if GuideStep == GUIDE_BATTLE_SECOND or GuideStep == GUIDE_BATTLE_THIRD or GuideStep==GUIDE_FINAL_STEP 
    or NewGuideStep == NEW_GUIDE_ARENA then
        ClearRookieGuideMask()
--        BattleButtonBarPageView:enableFlipPages()
        XCLOG( "BattleButtonBarPageView enabled" )
--        RookieGuideHideFingerTip()
    end
    if NeedShowFinger==true then
    	RookieGuideHideMultiFingerTip(0)
        NeedShowFinger = false
    end
    
    if WeekGuideShown==true then
		RookieGuideHideMultiFingerTip(0)
		WeekGuideShown = false
    end
    
    if CustomerShowFinger == true then
        ClearRookieGuideMask()
        CustomerShowFinger = false
    end
    CanNotShowFinger = false
    StopTimerAndTrans()
    thisGroup:ReleaseAllDynamicImage()
    sendEvent( EVENT_HIDE_CHATINGROOM , nil, "UIMainFrame",true)
    HideTwelveYearButton()
end

function onLoad()
    thisGroup:addListener("NetWork")
    thisGroup:addListener("DataCenter")
	GeneralInitialization()
	InitWindow()
    LoadTaskGroup()
    if DataCenterSaveIsEncryption ~= nil then
        DataCenterSaveIsEncryption(GetDataCenterIsEncryption())
    end
    
--	thisGroup:setHide(false)
    AccountActivateRequireLevel = GetGlobalSettingsValueByKey( "accountActivateRequireLevel" )
    ShowTwelveYearInfo()
end

function LoadTaskGroup()

    local group = UI:FindGroup("TaskWindow")
    if group == nil then
        group = UI:LoadFromXml("ui/TaskWindow.xml")
    end

    local group2 = UI:FindGroup("DailyTaskWindow")
    if group2 == nil then
        group2 = UI:LoadFromXml("ui/DailyTaskWindow.xml")
    end

end


DailyTaskRedPointViewId = nil
IsUCVip = nil
function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()

    DailyTaskMsgView = HomeWindow_DailyTaskMsgView
    DailyTaskRedPointViewId = CreateRedPointView(DailyTaskMsgView)
    DailyTaskMsgView:setTouchEnable(0)

    MailMsgView = HomeWindow_MailMsgView
    MailRedPointViewId = CreateRedPointView(MailMsgView)
    MailMsgView:setTouchEnable(0)
	
--	AchievementTaskMsgView = HomeWindow_AchievementMsgView
--	AchievementTaskMsgCount = HomeWindow_AchievementMsgView_MsgNum
	
	local info = GetDataFromDataCenterByKey( "global_setting&&mysteryShopExistTime" )
	JuniorMarketRefreshGap = info.value

	CurChannel = getConfig("channel")
end

function ShowAchievementButtonTip( num )
	do return end
	if num<=0 then
		AchievementTaskMsgView:setHide( true )
		return
	end
	
	AchievementTaskMsgView:setHide( false )
	AchievementTaskMsgCount:setText( tostring(num) )
	XCLOG("小圆点----5")
end

BATTLE_TYPE_PVP = "PVPBattle"
BATTLE_TYPE_MAIN = "MainBattle"
BATTLE_TYPE_ELITE = "EliteBattle"
BATTLE_TYPE_WEEKLY_ACTIVITY_BATTLE = "WeeklyActivityBattle"
function InitWindow()
    BuildButtons()
    ShouldRefreshButtons = false
    
    --显示充值特效
    HomeWindow_ChongZhiButtonParticleContainer:setHide(false)
	local SubContainer = AddView(HomeWindow_ChongZhiButtonParticleContainer, "view", 0, 0, 93, 95, false, false)
	SubContainer:setRenderScale(1)
	SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
	TmpParticle = SubContainer:addControl( "ParticleView" );
	TmpParticle:setTag("character_bg")
	TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
	TmpParticle:setPosition(46,48)
	TmpParticle:setParticleAciton( "UI-chongzhifx" )
	TmpParticle:setParticleLoop(-1)
	TmpParticle:setHide(false)

    XCLOG("InitWindow GetM50SocialFunction ..... " .. tostring(GetM50SocialFunction()))
    if (GetM50SocialFunction() == true) then
        HomeWindow_M50EventButton:setHide(false)
    else
        HomeWindow_M50EventButton:setHide(true)
    end
end

function BuildButtons()
    BuildBattleButtonBar()
    BuildBottomButtonBar()
    BuildBottomScrollButton()
end

function ClearBattleButtonBar()
	HomeWindow_BattleTypeButtonBar:deleteAllSubView()
end

function BuildBattleButtonBar()
	local offsetX = 50
	local offsetY = 0
	local itemWidth = 157
	local itemHeight = 141
	local gapX = 40
	
	local tmpPageView = AddView( HomeWindow_BattleTypeButtonBar, BATTLE_TYPE_PVP, offsetX, offsetY, itemWidth, itemHeight )
	AddImageView(tmpPageView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HomeWindow/weekly_activity_battle_btn_new.png" )
	WeeklyActivityBattleButton = AddButtonView(tmpPageView, "button", 0, 0, itemWidth, itemHeight, "OnWeeklyActivityBattleButtonPressed", "", 10, ffffffff, false, "", "", "", 0)
	offsetX = offsetX + itemWidth + gapX
	
	tmpPageView = AddView( HomeWindow_BattleTypeButtonBar, BATTLE_TYPE_PVP, offsetX, offsetY, itemWidth, itemHeight )
	AddImageView(tmpPageView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HomeWindow/main_battle_btn_new.png" )
	MainBattleButton = AddButtonView(tmpPageView, "button", 0, 0, itemWidth, itemHeight, "OnMainBattleButtonPressed", "", 10, ffffffff, false, "", "", "", 0)
	offsetX = offsetX + itemWidth + gapX
	
	-- tmpPageView = AddView( HomeWindow_BattleTypeButtonBar, BATTLE_TYPE_PVP, offsetX, offsetY, itemWidth, itemHeight )
	-- AddImageView(tmpPageView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HomeWindow/elite_battle_btn_new.png" )
	-- EliteBattleButton = AddButtonView(tmpPageView, "button", 0, 0, itemWidth, itemHeight, "OnEliteBattleButtonPressed", "", 10, ffffffff, false, "", "", "", 0)
	-- offsetX = offsetX + itemWidth + gapX
	
	tmpPageView = AddView( HomeWindow_BattleTypeButtonBar, BATTLE_TYPE_PVP, offsetX, offsetY, itemWidth, itemHeight )
	AddImageView(tmpPageView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/windows/HomeWindow/pvp_battle_btn_new.png" )
	PVPBattleButton = AddButtonView(tmpPageView, "button", 0, 0, itemWidth, itemHeight, "OnPVPBattleButtonPressed", "", 10, ffffffff, false, "", "", "", 0)
	
end

function BuildBottomButtonBar()
	local pageWidth = HomeWindow_BottomButtonBar_PageViewContainer:getWidth()
	local pageHeight = 98
	local buttonWidth = 93
	local buttonHeight = 95
	local maxCountPerPage = 0
	local gapX = ( pageWidth - buttonWidth * 5 ) / 4
	
	CurrentAvailableButtonNames = {}
	local allBottomButtonLength = #BottomButtonBarNames
	for i=1, allBottomButtonLength do
		if IsButtonAvailable( BottomButtonBarNames[i] ) then
			table.insert( CurrentAvailableButtonNames, BottomButtonBarNames[i] )
		end
	end
	
	--添加PageView
	local availableButtonLength = #CurrentAvailableButtonNames
	local pageNum = math.ceil( availableButtonLength / 5 )
	local tmpPageId = nil
	local tmpPageView = nil
	
	local offsetX = 0
	local offsetY = 0
	local tmpBaseView = nil
	local tmpButtonName = nil
	local tmpButtonView = nil
	
	BottomButtonBarPageView = AddPagesView( HomeWindow_BottomButtonBar_PageViewContainer, "bottomButtonBar", 0, 0, pageWidth, pageHeight, false, false, kPagesViewLayoutFlat)
	BottomButtonBarPageView:setPageFlipEventID( LOCAL_EVENT_BOTTOM_BUTTON_PAGE_CHANGED )
	for pageIndex=1, pageNum do
		tmpPageId = BottomButtonBarPageView:addPage( pageIndex, pageWidth, pageHeight)
		BottomButtonBarPageIds[pageIndex] = tmpPageId
		tmpPageView = BottomButtonBarPageView:getPageView( tmpPageId )
		
		offsetX = 0
		offsetY = 0
		tmpBaseView = nil
		tmpButtonName = nil
		for m=1, 5 do
			tmpButtonName = CurrentAvailableButtonNames[(pageIndex-1)*5+m]
			if tmpButtonName==nil then
				break
			end
			XCLOG( "tmpButtonName : " .. tmpButtonName )
			tmpBaseView = AddView( tmpPageView, tmpButtonName, offsetX, offsetY, buttonWidth, buttonHeight, false, false)
			ButtomButtonBarViews[tmpButtonName] = tmpBaseView
			AddImageView(tmpBaseView , "Background", 0, 0, buttonWidth, buttonHeight, false, false, false, ButtomButtonBarImageSrcs[tmpButtonName] )
			BottomButtonBarTipContainers[tmpButtonName] = AddView( tmpBaseView, "tipContainer", buttonWidth-40, 0, 30, 30, false, false)
--			ButtomButtonBarTipBGImages[tmpButtonName] = AddImageView(tmpBaseView , "tipBacground", buttonWidth-30, 0, 30, 30, true, false, false, "png/ui/icons/topleft_red.png")
--			ButtomButtonBarTipNumTfs[tmpButtonName] = AddLabelView(tmpBaseView, "tipNumTf", buttonWidth-30, 0, 30, 30, AlignCenter, "Default-20", 20, "ffffffff", true, "0")
			tmpButtonView = AddButtonView(tmpBaseView, "button", 0, 0, buttonWidth, buttonHeight, "OnBottomButtonPressed" )
			tmpButtonView:setDefaultClick(false)
			
			offsetX = offsetX + buttonWidth + gapX
			
			if tmpButtonName==HOME_BUTTON_JUNIOR_MARKET then
				AddCountDownTfToButton( HOME_BUTTON_JUNIOR_MARKET,0, -10, ButtomButtonBarViews[HOME_BUTTON_JUNIOR_MARKET]:getWidth(), 20 )
			end
		end
	end
    RefreshRedPoint()
	CurrentPageIndex = 1
end
function  RefreshRedPoint()
    local Count =#CurrentAvailableButtonNames
    local  tmpButtonName = nil
    for i=1,Count do
        tmpButtonName = CurrentAvailableButtonNames[i]
        if tmpButtonName ~= nil then
            ShowButtonTipNum(tmpButtonName, ButtonTipNums[tmpButtonName])
        end
    end
end
function BuildBottomScrollButton()
	ScrollUpButton = HomeWindow_BottomButtonBar_ScrollUpButton
    ScrollDownButton = HomeWindow_BottomButtonBar_ScrollDownButton
    ScrollUpBtnTable = {HomeWindow_BottomButtonBar_ScrollUpButton_UpButton1, HomeWindow_BottomButtonBar_ScrollUpButton_UpButton2, HomeWindow_BottomButtonBar_ScrollUpButton_UpButton3}
    ScrollDownBtnTable = {HomeWindow_BottomButtonBar_ScrollDownButton_DownButton1,HomeWindow_BottomButtonBar_ScrollDownButton_DownButton2,HomeWindow_BottomButtonBar_ScrollDownButton_DownButton3}
    AddButtonView( ScrollUpButton, "scrollUp", 0, 0, 46, 45, "OnBottomPageScrollUpClicked", "", 10, "", false)
    AddButtonView( ScrollDownButton, "scrollDown", 0, 0, 46, 45, "OnBottomPageScrollDownClicked", "", 10, "", false)
    InitBottomScrollButtonTimer()
    CheckBottomScrollButtonVisible()
end

function OnBottomPageScrollUpClicked( self )
	BottomButtonBarPageView:gotoPrevPage()
end

function OnBottomPageScrollDownClicked( self )
	BottomButtonBarPageView:gotoNextPage()
end

--闪动的左右箭头
function InitBottomScrollButtonTimer()
    ButtonTimerFlag = 1
    FriendListTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            ScrollUpBtnTable[i]:setHide(false)
            ScrollDownBtnTable[i]:setHide(false)
        else
            ScrollUpBtnTable[i]:setHide(true)
            ScrollDownBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

function CheckBottomScrollButtonVisible()
	XCLOG( "Enter CheckBottomScrollButtonVisible")
	local pageLength = #BottomButtonBarPageIds
	
	if CurrentPageIndex>1 then
		ScrollUpButton:setHide( false )
	else
		ScrollUpButton:setHide( true )
	end
	
	if CurrentPageIndex<pageLength then
		ScrollDownButton:setHide( false )
	else
		ScrollDownButton:setHide( true )
	end
	CheckScrollDownButtonMsgTip()
end

function CheckScrollDownButtonMsgTip()
	XCLOG( "Enter CheckScrollDownButtonMsgTip")
	--判断第二页是否有显示红点的按钮
	local availableButtonLength = #CurrentAvailableButtonNames
	local tipNum = 0
	local tmpButtonName = nil
	local tmpTf = nil
	for i=(CurrentPageIndex*5+1), availableButtonLength do
		tmpButtonName = CurrentAvailableButtonNames[i]
		-- tmpTf = ButtomButtonBarTipNumTfs[tmpButtonName]
		XCLOG( "tmpButtonName : " .. tmpButtonName)
		if ButtonTipNums[tmpButtonName]~=nil and ButtonTipNums[tmpButtonName]>0 then
			XCLOG( "tipNum : " .. tipNum )
			tipNum = tipNum + ButtonTipNums[tmpButtonName]
		end
	end
	
	if tipNum>0 then
		if ScrollDownButton:isHide()==false then
			HomeWindow_BottomButtonBar_ScrollDownButton_TipIconBg:setHide( false )
		else
			HomeWindow_BottomButtonBar_ScrollDownButton_TipIconBg:setHide( true )
		end
	else
		HomeWindow_BottomButtonBar_ScrollDownButton_TipIconBg:setHide( true )
	end
	XCLOG("小圆点----8")
end

function OnContiniousLogin7ButtonPressed( self )
	if HasShownNotice == true and GuideStep > GUIDE_BATTLE_THIRD and IsInNewGuide()==false then
	    XCLOG( "Send EVENT_SHOW_CONTINIOUSLOGIN_WINDOW")
	    local flagBos = ByteArrayOutputStream()
        flagBos:writeInt( OpenServiceActivity_DailyLoad )
        local flagBis = OutputStreamToInputStream( flagBos )
        sendEvent( EVENT_SET_OPENSERVICE_FLAG, flagBis, "OpenServiceActivitysWindow", true)
        ShowWindowByName("OpenServiceActivitysWindow", true)
		return
	end
end

function OnBottomButtonPressed( self )
	local parent = self:getSuper()
	local buttonName = parent:getTag()
	
	if buttonName==HOME_BUTTON_EDIT_TEAM then
		if GuideStep == GUIDE_EDIT_TEAM then
            sendBuiltInStatEvent(20301)
            sendEvent( EVENT_SHOW_MESSAGE_LAYER, nil ,"MessageLayer",true)  --盖在最上面的遮罩，防止误点
        end
		ShowWindowByName("EditTeamWindow",true)
	elseif buttonName==HOME_BUTTON_SWALLOW_HERO then
        if GuideStep == GUIDE_SWALLOW_CARD then
            sendBuiltInStatEvent(20501)
        end
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "SwallowHeroWindow" )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
		showWindow( "AllHerosWindow")
	elseif buttonName==HOME_BUTTON_EQUIPMENT then
        local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelEquipment");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&equipmentLock", 1, tmpInfo.value), 2 )
            return
        end

        if (LevelGuideData ~= nil and LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == 1) then
        	sendEvent(EVENT_JUMP_TO_EQUIP_MAGIC, nil, "EquipmentWindow", true)
        else
	        sendEvent(EVENT_ADD_EMPTY_EQUIP, nil, "EquipmentWindow", true)
	    end
		showWindow( "EquipmentWindow")
	elseif buttonName==HOME_BUTTON_ACHIEVEMENG then
		showWindow( "TaskWindow")
  --   elseif buttonName==HOME_BUTTON_MAIL then
		-- if NewMailCount > 0 then
	 --        local DataTable = {}
	 --        DataTable[1] = "Mail.viewMailBox"
	 --        DataTable[2] = {MailDataTable[1].id}
	 --        paraTableJsonStr = json4lua_encode( DataTable )
	 --        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnOpenMailCallback", 1)
	 --        ShowButtonTipNum( buttonName, 0 )
	 --    end
	 --    showWindow( "MailBoxWindow")
	elseif buttonName==HOME_BUTTON_BAG then
		showWindow( "BagWindow")
	elseif buttonName==HOME_BUTTON_CONFIG then
        if CustomerShowFinger == true then
            sendEvent(EVENT_SET_CUSTOMSERVICE_GUIDE,nil,"SetupWindow")
        end
		showWindow( "SetupWindow")
	elseif buttonName==HOME_BUTTON_FRIENDS then
		showWindow( "FriendManagerWindow")
	elseif buttonName==HOME_BUTTON_JUNIOR_MARKET then
		showWindow( "JuniorMarketWindow")
	elseif buttonName==HOME_BUTTON_PIECE_SHOP then
		local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_HomeWindow&&piece_shop_lock", 1, tmpInfo.value), 2 )
            return
        end
		showWindow( "PieceShopWindow")
	elseif buttonName==HOME_BUTTON_HERO_BOOK then
		showWindow( "BookWindow")
	elseif buttonName==HOME_BUTTON_TRUMP then
		local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_HomeWindow&&trump_lock", 1, tmpInfo.value), 2 )
            return
        end
		showWindow( "TrumpWindow")
    elseif buttonName==HOME_BUTTON_FIVE_ELEMENTS then
        showWindow("FiveElementWindow")
        --ShowFloatMessage( GetMultiLang( "ml_AllianceLearnSkillWindow&&tag_label_not_open"), 2 )
    elseif buttonName==HOME_BUTTON_CLEVER_ANIMAL then
        local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
        local json = DataCenterGetUserArchiveObjectString( "global_setting&&lingshouRequireLevel");
        local tmpInfo = json4lua_decode( json )
        
        if level < tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_LingShouWindow&&lingshou_lock", 1, tmpInfo.value), 2 )
            return
        end
        showWindow( "CleverAnimalWindow")
	end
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

function ShowButtonTipNum( buttonName, tipNum )
	XCLOG( "buttonName : " .. buttonName )
	if BottomButtonBarTipIds[buttonName]==nil then
		BottomButtonBarTipIds[buttonName] = CreateRedPointView( BottomButtonBarTipContainers[buttonName], tipNum )
	else
		ChangeRedPointNumByViewId( BottomButtonBarTipIds[buttonName], tipNum)   
	end
	ButtonTipNums[buttonName] = tipNum
	XCLOG("小圆点----6")
end

function IsButtonAvailable( buttonName )
	local flag = true
	if buttonName==HOME_BUTTON_CONTINIOUSE_LOGIN_FIRST7 then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&create_days" )
		local daypassed = json4lua_decode( json )
		if daypassed>=7 then
			flag = false
		end
	elseif buttonName==HOME_BUTTON_JUNIOR_MARKET then
		local CurrentTime = DataCenterGetServerTime()
		local json = DataCenterGetUserArchiveObjectString( "global_setting&&mysteryShopExistTime" )
	    local info = json4lua_decode( json )
	    local RefreshGap = info.value
	    LastRefreshTime = 0
	    
	    local jsonStr	= DataCenterGetUserArchiveObjectString("UserArchive&&item_shop&&refreshTime")
	    if jsonStr~=nil then
	    	LastRefreshTime = json4lua_decode( jsonStr )
	    end
	    
		if (CurrentTime-LastRefreshTime)>RefreshGap then
			flag = false
			StoneTimerDisableTimer(JuniorMarketRefreshTimer)
		else
			StoneTimerEnableTimer(JuniorMarketRefreshTimer)
		end
    elseif buttonName==HOME_BUTTON_FIVE_ELEMENTS then
        flag = IsHideFiveElements()
        XCLOG("OK IN IsHideFiveElements() " .. tostring(IsHideFiveElements()) .. "     " .. tostring(GetIsForAppStoreReview()))
        if GetIsForAppStoreReview() == true then
            flag = false 
        end
    elseif buttonName==HOME_BUTTON_CLEVER_ANIMAL then
        flag = IsHideLingShou()
        if flag == true then
            local level = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
            local targetLevel = GetGlobalSettingsValueByKey("global_setting&&lingshouShowLevel")     
            if level<targetLevel then
                flag = false
            end
        end
	end
	return flag
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

ShowFreePhoneLevel = 15
ShowVipLevelFlag = false
function onEvent(msgid, is)
   	if msgid == EVENT_SYSTEM_NOTICE_IS_SHOWN then
   		HasShownNotice = true
	elseif msgid==EVENT_SHOW_CONTINIOUSLOGIN_WINDOW then
		XCLOG( "Send show continiouselogin window before event")
	    if GetIsForAppStoreReview()==false and GuideStep>GUIDE_BATTLE_THIRD and IsInNewGuide()==false then
			XCLOG( "Send show continiouselogin window event")
			local bos = ByteArrayOutputStream()
			bos:writeBool( false )
			local bis = OutputStreamToInputStream( bos )
	    	sendEvent( EVENT_SHOW_CONTINIOUSLOGIN_WINDOW, bis ,"MessageLayer" )
	    end
	elseif msgid == EVENT_ROOKIEGUIDE_CALLBACK then
        RookieGuideEventDealer(is)
    elseif msgid == EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK then
        RookieGuideOnTargetTouched(is)
    elseif msgid == EVENT_GAME_LOG_OUT or msgid == EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE then
    	XCLOG( "Received EVENT_GAME_LOG_OUT or EVENT_DATACENTER_ON_LOAD_PLAYER_INFO_COMPLETE")
    	OnLogOut()
    elseif msgid == EVENT_GUIDE_FINAL_STEP_NOTICE then
    	XCLOG( "Received EVENT_GUIDE_FINAL_STEP_NOTICE")
        -- CustomerServiceGuideMode()
    elseif msgid == EVENT_CAN_NOT_SHOW_FINGER then
        CanNotShowFinger = true
	elseif msgid == EVENT_CONTINIOUSLOGIN_HIDED then
		XCLOG( "Received EVENT_CONTINIOUSLOGIN_HIDED")
		CanNotShowFinger = false
		ShowFingerOnNewestChapter()
		
	elseif msgid == EVENT_SHOW_BUTTON_TIP then
		local buttonName = is:readUTF8()
		local tipNum = is:readInt()
		if buttonName==HOME_BUTTON_ACHIEVEMENG then
			ShowAchievementButtonTip( tipNum )
		else
			ShowButtonTipNum( buttonName, tipNum )
		end
		CheckScrollDownButtonMsgTip()
		
    elseif msgid == EVENT_SHOW_DAILY_TASK_MSG_COUNT then
        local msgCount = is:readInt()
        ShowDailyMsgCount(msgCount)
    elseif msgid == LOCAL_EVENT_BOTTOM_BUTTON_PAGE_CHANGED then
    
    	XCLOG( "LOCAL_EVENT_BOTTOM_BUTTON_PAGE_CHANGED = 1")
		local currentPageId = is:readInt()
    	XCLOG( "CurrentPageId is " .. currentPageId )
    	XCLOG( "PageIds is " .. json4lua_encode( BottomButtonBarPageIds ) )
    	local pageLength = #BottomButtonBarPageIds
		for i=1, pageLength do
			if BottomButtonBarPageIds[i]==currentPageId then
				CurrentPageIndex = i
				break
			end
		end
		CheckBottomScrollButtonVisible()
		RookieGuideHideMultiFingerTip(0)	--隐藏小手
        IntoCustomerGuideMode()
    elseif msgid == EVENT_HIDE_JUNIOR_MARKET_BUTTON then
		RebuildBottomButtonBar()
	elseif msgid == EVENT_SHOW_JUNIOR_MARKET_BUTTON then
		local showFinger = is:readBool()
		RebuildBottomButtonBar()
		if showFinger==true then
			ShowJuniorMarketButtonEffect()
		end
    elseif msgid == EVENT_REFRESH_ACTIVITYBTN_HINT then
        RefreshActivityHint()
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_REFRESH_OPENSERVICE_BTN then
        RefreshActivityButtons()
    elseif msgid == EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS then
        SetOpenServiceRedPointValue(is)
    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_ACHIEVEMENT_MAIL then
    	ConfigMailButtonStatus()
    elseif msgid == EVENT_HIDE_WEAK_GUIDE then
    	XCLOG( "Receive EVENT_HIDE_WEAK_GUIDE" )
    	RookieGuideHideMultiFingerTip(0)
    	-- NeedShowFinger = true
    elseif msgid == EVENT_PLAYER_LEVEL_UP then
    	XCLOG("升级了")
    	local level = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    	XCLOG("level:"..level)
    	if level >= ShowFreePhoneLevel then
    		if FreePhoneRateActive ~= nil then
    			FreePhoneRateActive:setHide(false)
    			FreePhoneRateActive:setX(FreePhoneRatePosX)
				HomeWindow_ActivityButtonView:setSize(FreePhoneRatePosX+110, HomeWindow_ActivityButtonView:getHeight()) 
    		end
    	end

    elseif msgid == EVENT_SHOW_VIP_LEVEL_UP then
    	ShowVipLevelFlag = true
    elseif msgid == EVENT_NO_NEED_CONTINIOUS then
    	NoNeedContinious = true
    elseif msgid == EVENT_ON_ACTIVITY_BUTTON_PRESSED then
    	ShowActivityWindow( is:readUTF8() )
	end 
end

function OnLogOut()
	IsRefreshed = false
	RefreshMail = false
	ActivityButtonsRendered = false
	ShouldRefreshButtons = true
	XCLOG( "DisableTimer JuniorMarketRefreshTimer")
	StoneTimerDisableTimer( JuniorMarketRefreshTimer )
	ButtonTipNums = nil
	ButtonTipNums = {}
	ShowVipLevelFlag = false
	TotalAcitivityHintViewId = nil
	IsUCVip = nil
end

function ShowJuniorMarketButtonEffect()
	NeedShowFinger = true
	local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_JUNIOR_MARKET])
	RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
end

function RebuildBottomButtonBar()
	BottomButtonBarPageView:deleteAllPages()
	BottomButtonBarPageIds = nil
	ButtomButtonBarViews = nil
	ButtomButtonBarTipBGImages = nil
	ButtomButtonBarTipNumTfs = nil
	CountDownLabels = nil
	BottomButtonBarTipContainers = nil
	BottomButtonBarTipIds = nil
	
	BottomButtonBarPageIds = {}
	ButtomButtonBarViews = {}
	ButtomButtonBarTipBGImages = {}
	ButtomButtonBarTipNumTfs = {}
	CountDownLabels = {}
	BottomButtonBarTipContainers = {}
	BottomButtonBarTipIds = {}
	BuildBottomButtonBar()
end

function ShowDailyMsgCount(msgCount)

    XCLOG("ShowDailyMsgCount : " .. msgCount)
    ChangeRedPointNumByViewId(DailyTaskRedPointViewId, msgCount)

end



function OnMainBattleButtonPressed ( self )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
	
	if GuideStep == GUIDE_BATTLE_SECOND then
		sendBuiltInStatEvent( 20401 )
	elseif GuideStep==GUIDE_BATTLE_THIRD then
		sendBuiltInStatEvent( 20601 )
	end
	
	sendBuiltInStatEvent( 50302 )
end

function OnPVPBattleButtonPressed ( self )
--	showWindow( "UserFeedbackWindow")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
	local level = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena");
    local tmpInfo = json4lua_decode( json )
	if level<tmpInfo.value then
		local bos = ByteArrayOutputStream()
		local contentInfo = GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, tmpInfo.value )
	    bos:writeUTF8( contentInfo )
	    bos:writeInt( 2 )
	    local bis = OutputStreamToInputStream( bos )
	    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
	else
		-- local bos = ByteArrayOutputStream()
	 --    bos:writeUTF8( "Arena" )
	 --    bos:writeBool(true)
	 --    bos:writeBool(true)
	 --    local bis = OutputStreamToInputStream( bos )
		-- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")	
		
		showWindow("SelectArenaBattleWindow")
        -- showWindow("Arena")
		sendBuiltInStatEvent( 50301 )
	end
	
    if (NewGuideStep == NEW_GUIDE_ARENA) then
        RequestBackEndToRecordNewGuideStep()
    end
	
end

function OnEliteBattleButtonPressed ( self )
	XCLOG( "Enter OnEliteBattleButtonPressed")
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        local bos = ByteArrayOutputStream()
        local contentInfo = GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value )
        bos:writeUTF8( contentInfo )
        bos:writeInt( 2 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")

    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "EliteBattleWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        
        sendBuiltInStatEvent( 50303 )
    end
    
--[[
    if (NewGuideStep == NEW_GUIDE_SPECIAL_MISSION) then
        RequestBackEndToRecordNewGuideStep()
    end
]]

end

function OnWeeklyActivityBattleButtonPressed( self )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
    local tmpInfo = json4lua_decode( json )
    if level<tmpInfo.value then
        local bos = ByteArrayOutputStream()
        local contentInfo = GetMultiLang2( "ml_HomeWindow&&weeklyActivityLevelLockTip", 1, tmpInfo.value )
        bos:writeUTF8( contentInfo )
        bos:writeInt( 2 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( "WeeklyActivityBattleWindow" )
        bos:writeBool( true )
        bos:writeBool( true )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
        
        sendBuiltInStatEvent( 50304 )
    end
end

function OnRequestUserInfoCallback( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	XCLOG( "Error Code is : " .. errorCode )
end

TeamHeaderInitialized = false
function TeamHeaderInitialization()
	if( TeamHeaderInitialized==true ) then
		return
	end
	TeamHeaderContainers = {}
	TeamHeaderContainers[1] = HomeWindow_OnBattleCharacterBar_Character0
	TeamHeaderContainers[2] = HomeWindow_OnBattleCharacterBar_Character1
	TeamHeaderContainers[3] = HomeWindow_OnBattleCharacterBar_Character2
	TeamHeaderContainers[4] = HomeWindow_OnBattleCharacterBar_Character3
	TeamHeaderContainers[5] = HomeWindow_OnBattleCharacterBar_Character4
	
	TeamHeaderButtonViewContainers = {}
	TeamHeaderButtonViewContainers[1] = HomeWindow_OnBattleCharacterBar_CharacterButton0
	TeamHeaderButtonViewContainers[2] = HomeWindow_OnBattleCharacterBar_CharacterButton1
	TeamHeaderButtonViewContainers[3] = HomeWindow_OnBattleCharacterBar_CharacterButton2
	TeamHeaderButtonViewContainers[4] = HomeWindow_OnBattleCharacterBar_CharacterButton3
	TeamHeaderButtonViewContainers[5] = HomeWindow_OnBattleCharacterBar_CharacterButton4
	
	TeamHeaderInitialized = true
end

function UpdateCurrentTeamHerosData()
    CurrentTeamHeros = nil
	local teamInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation");
	XCLOG ( "TeamInfo Str : " .. teamInfoStr )
	if teamInfoStr==nil or teamInfoStr=="" then
		return
	end
	local teamInfo = json4lua_decode( teamInfoStr );
	local currentTeamHeroIds = teamInfo.data[ teamInfo.currId+1 ];
	
	if currentTeamHeroIds==nil then
		return
	end
	
	CurrentTeamHeros = {};
--	local heroNum = #currentTeamHeroIds;
	local cardInfo = nil
	for i=1,5 do
		if currentTeamHeroIds[i]~=0 then
			CurrentTeamHeros[i] = GetCardInfoById( currentTeamHeroIds[i] )
		end
	end
end

function GetCardInfoById( id )
	local cardInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card&&" .. id);
	local cardInfo = json4lua_decode( cardInfoStr )
	-- XCLOG
	local cardXMLInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardInfo.cardId );
	local cardXMLInfo = json4lua_decode( cardXMLInfoStr );

	local combinedInfo = {};
	combinedInfo.id = id;
	combinedInfo.name = cardXMLInfo.resID;
	combinedInfo.type = CARD_ELEMENT_DICT[cardXMLInfo.elementAttr];
	combinedInfo.maxStarLevel = cardXMLInfo.maxStarLevel
	combinedInfo.talent = cardXMLInfo.talent
	combinedInfo.starLevel = cardXMLInfo.starLevel
	
	local cardPropertyInfoStr = DataCenterGetCardUIAttrib( id );
	if cardPropertyInfoStr~=nil then
		XCLOG( "cardPropertyInfoStr : " .. cardPropertyInfoStr)
		local cardPropertyInfo = json4lua_decode( cardPropertyInfoStr )
		combinedInfo.level = cardPropertyInfo.LEVEL;
	else
		combinedInfo.level = 1
	end
	return combinedInfo
end


TeamHeaderBacgroundImageSrcs = {}
TeamHeaderBacgroundImageSrcs[CARD_QUALITY_TYPE_GREEN] = "png/ui/windows/HomeWindow/character_frame_background_green.png"
TeamHeaderBacgroundImageSrcs[CARD_QUALITY_TYPE_BLUE] = "png/ui/windows/HomeWindow/character_frame_background_blue.png"
TeamHeaderBacgroundImageSrcs[CARD_QUALITY_TYPE_PURPLE] = "png/ui/windows/HomeWindow/character_frame_background_purple.png"
TeamHeaderBacgroundImageSrcs[CARD_QUALITY_TYPE_ORANGE] = "png/ui/windows/HomeWindow/character_frame_background_orange.png"
TeamHeaderBacgroundImageSrcs[CARD_QUALITY_TYPE_RED] = "png/ui/windows/HomeWindow/character_frame_background_red.png"

TeamHeaderMaskImageSrcs = {}
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_GREEN] = "png/ui/windows/HomeWindow/character_frame_mask_green.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_BLUE] = "png/ui/windows/HomeWindow/character_frame_mask_blue.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_PURPLE] = "png/ui/windows/HomeWindow/character_frame_mask_purple.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_PURPLE_KING] = "png/ui/windows/HomeWindow/character_frame_mask_purple_king.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_ORANGE] = "png/ui/windows/HomeWindow/character_frame_mask_orange.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_RED] = "png/ui/windows/HomeWindow/character_frame_mask_red.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_RED_kING] = "png/ui/windows/HomeWindow/character_frame_mask_red_king.png"
TeamHeaderMaskImageSrcs[CARD_QUALITY_TYPE_ORANGE_kING] = "png/ui/windows/HomeWindow/character_frame_mask_orange_king.png"

CharacterStars = {}
CharacterStars[1] = "png/ui/windows/HomeWindow/character_star_1.png"
CharacterStars[2] = "png/ui/windows/HomeWindow/character_star_2.png"
CharacterStars[3] = "png/ui/windows/HomeWindow/character_star_3.png"
CharacterStars[4] = "png/ui/windows/HomeWindow/character_star_4.png"
CharacterStars[5] = "png/ui/windows/HomeWindow/character_star_5.png"
CharacterStars[6] = "png/ui/windows/HomeWindow/character_star_6.png"
CharacterStars[7] = "png/ui/windows/HomeWindow/character_star_7.png"
CharacterStars[8] = "png/ui/windows/HomeWindow/character_star_8.png"
CharacterStars[9] = "png/ui/windows/HomeWindow/character_star_9.png"
CharacterStars[10] = "png/ui/windows/HomeWindow/character_star_10.png"

TeamHeaderBackgroundEmptyUnlocked = "png/ui/windows/HomeWindow/character_frame_unlocked.png"
TeamHeaderBackgroundEmptyLocked = "png/ui/windows/HomeWindow/character_frame_locked.png"
 
function UpdateTeamHeader()
	local backgroundWidth = 130
	local backgroundHeight = 273
	local maskWidth = 122
	local maskHeight = 265
	local headerImageWidth = 118
	local headerImageHeight = 260
	local TmpContainer = nil
	local TmpBase = nil
	local TmpParticle = nil
	local TmpImageView = nil
	local TmpHeroInfo = nil

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
	local playerLevel = json4lua_decode( json )
	local TmpContainer = nil

	local TmpButtonContainer = nil
	ClickAddImageViews = nil
	ClickAddImageViews = {}
	for i=1, 5 do
		TmpContainer = TeamHeaderContainers[i]
		TmpHeroInfo = CurrentTeamHeros[i]
		TmpButtonContainer = TeamHeaderButtonViewContainers[i]
		if TmpHeroInfo~=nil then
			local cardQualityBGUrl, cardQualityFrameUrl, cardQualityType = GetCardFrameByQuality( TmpHeroInfo.talent )
			if lowDevicePerformance()==false then
				AddImageView( TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBacgroundImageSrcs[cardQualityType], true )    
			end
		    local starLevel = TmpHeroInfo.starLevel
			local ImageSrc = "png/role/" .. RoleResIDFilter(TmpHeroInfo.name) .. "/portrait/" .. "4.png"
		    TmpImageView = AddImageView( TmpContainer, "img", (backgroundWidth-headerImageWidth)/2, 5, headerImageWidth,260, false, false, false, ImageSrc, true )
            local curcardQualityType = cardQualityType
            if starLevel > 5 then
                curcardQualityType = curcardQualityType .. "King"
            end
		    AddImageView( TmpContainer, "mask", (backgroundWidth-maskWidth)/2, (backgroundHeight-maskHeight)/2,maskWidth ,maskHeight, false, false, false, TeamHeaderMaskImageSrcs[curcardQualityType], true )
		    AddLabelView( TmpContainer, "level", 0, 245, 45, 20, AlignCenter, "Default-20", 20, ffffffff, false, tostring(TmpHeroInfo.level) )
            if starLevel < 6 then
                AddImageView( TmpContainer, "stars", 46, 240,78 ,28, false, false, false, "png/ui/windows/HomeWindow/character_star_".. starLevel .. ".png", true)
            else
                AddImageView( TmpContainer, "stars", 46, 243,78 ,28, false, false, false, "png/ui/windows/HomeWindow/character_star_".. starLevel .. ".png", true)
            end
		    
			TeamHeaderButtons[i] = AddButtonView( TmpButtonContainer, i, 0, 0, TmpContainer:getWidth(), TmpContainer:getHeight(), "onCharacterClicked", "", 10, nil, false)
		else
			if i==1 or i==2 or i==3 then
                local width = nil
                local height = nil
                if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
                    width = 120
                    height = 120
                else
                    width = 52
                    height = 168
                end
				AddImageView( TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBackgroundEmptyUnlocked, true )
				ClickAddImageViews[i] = AddImageView( TeamHeaderContainers[i], "base", (backgroundWidth-width)/2, (backgroundHeight-height)/2, width,height, false, false, false, "png/ui/windows/HomeWindow/tip_click_to_add.png" )
				AddButtonView( TmpButtonContainer, i, 0, 0, TmpContainer:getWidth(), TmpContainer:getHeight(), "onEmptyCharacterClicked", "", 10, nil, false)
				ClickAddImagePlayShow(nil, nil, i)
			end
			if i==4 then
				json = DataCenterGetUserArchiveObjectString( "global_setting&&battleFormPostion4Level&&value");
				local pos4LockLevel = json4lua_decode( json )
				if playerLevel<pos4LockLevel then
					AddImageView( TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBackgroundEmptyLocked, true )
                    local width = nil
                    local height = nil
                    if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
                        width = 99
                        height = 120
                    else
                        width = 41
                        height = 154
                    end
					AddImageView(TeamHeaderContainers[i], "base", (backgroundWidth-width)/2, (backgroundHeight-height)/2, width, height, false, false, false, "png/ui/windows/HomeWindow/lock_tip_level_2.png")
				else
					AddImageView(TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBackgroundEmptyUnlocked, true)
                    local width = nil
                    local height = nil
                    if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
                        width = 120
                        height = 120
                    else
                        width = 52
                        height = 168
                    end
					ClickAddImageViews[i] = AddImageView( TeamHeaderContainers[i], "base", (backgroundWidth-width)/2, (backgroundHeight-height)/2, width,height, false, false, false, "png/ui/windows/HomeWindow/tip_click_to_add.png")
					AddButtonView( TmpButtonContainer, i, 0, 0, TmpContainer:getWidth(), TmpContainer:getHeight(), "onEmptyCharacterClicked", "", 10, nil, false)
					ClickAddImagePlayShow( nil,nil,i )
				end
			end
			if i==5 then
				json = DataCenterGetUserArchiveObjectString( "global_setting&&battleFormPostion5Level&&value");
				local pos5LockLevel = json4lua_decode( json )
				if playerLevel<pos5LockLevel then
                    local width = nil
                    local height = nil
                    if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
                        width = 99
                        height = 120
                    else
                        width = 45
                        height = 155
                    end
					AddImageView( TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBackgroundEmptyLocked, true )
					AddImageView( TeamHeaderContainers[i], "base", (backgroundWidth-width)/2, (backgroundHeight-height)/2, width,height, false, false, false, "png/ui/windows/HomeWindow/lock_tip_level_14.png" )
				else
                    local width = nil
                    local height = nil
                    if (CurChannel == CHANNEL_IOS_EN_M50) or (CurChannel == CHANNEL_ANDROID_EN_M50) then
                        width = 120
                        height = 120
                    else
                        width = 52
                        height = 168
                    end
					AddImageView( TmpContainer, "background", 0, 0, backgroundWidth,backgroundHeight, false, false, false, TeamHeaderBackgroundEmptyUnlocked, true )
					ClickAddImageViews[i] = AddImageView( TeamHeaderContainers[i], "base", (backgroundWidth-width)/2, (backgroundHeight-height)/2, width,height, false, false, false, "png/ui/windows/HomeWindow/tip_click_to_add.png" )
					AddButtonView( TmpButtonContainer, i, 0, 0, TmpContainer:getWidth(), TmpContainer:getHeight(), "onEmptyCharacterClicked", "", 10, nil, false)
					ClickAddImagePlayShow( nil,nil,i )
				end
			end
		end
	end
end

function DeleteHeaderSubViews()
	local ContainerLength = #TeamHeaderContainers
	for i=1, ContainerLength do
		TeamHeaderContainers[i]:deleteAllSubView()
--		TeamHeaderTypeViewContainers[i]:deleteAllSubView()
		TeamHeaderButtonViewContainers[i]:deleteAllSubView()
	end
end

function SetTeamHeaderItem( HeroIndex )
	local TmpContainer = TeamHeaderContainers[HeroIndex]
	local TmpParticle = TeamHeaderParticleViews[HeroIndex]
	local TmpTypeView = TeamHeaderTypeViews[HeroIndex]
	local TmpHeroInfo = CurrentTeamHeros[HeroIndex]
	
	TmpParticle:setTag("character_bg")
    TmpParticle:setSize(TmpContainer:getWidth(),TmpContainer:getHeight())
    TmpParticle:setPosition(62, 160)
    TmpParticle:setParticleAciton( "UIsx" .. TmpHeroInfo.type )
    TmpParticle:setParticleLoop(-1)
    TmpParticle:setHide(false)
end

function onCharacterClicked( self )
	local ButtonId = self:getTag()
	ButtonId = tonumber( ButtonId )
    XCLOG("ButtonId : " .. tostring(ButtonId))
	if( ButtonId==nil ) then
		ButtonId = 0
	end

	sendEvent( EVENT_SHOW_EQUIP_BTN, nil, "HeroFullInfoWindow", true)
    
    local TmpHeroInfo = CurrentTeamHeros[ButtonId]
    XCLOG("TmpHeroInfo : " .. json4lua_encode(TmpHeroInfo))
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( TmpHeroInfo.id )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow")


    bos = ByteArrayOutputStream()
    bos:writeUTF8( "HeroFullInfoWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

--点击空白且已解锁位置
function onEmptyCharacterClicked( self )
	local TmpHeroInfo = CurrentTeamHeros[ButtonId]
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "EditTeamWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function HideHeaderAndDock( ft, c, ud, fc )
	HideHeader()
	HideDock()
end

function HideHeader( ft, c, ud, fc )
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
end

function HideDock( ft, c, ud, fc )
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
end

function OnDailyTaskClick()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8("DailyTaskWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )

end

function OnAchievementButtonPressed( self )
	showWindow( "TaskWindow")
end


function OnOpenMailCallback(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        DataCenterUpdateUserArchiveObject("UserArchive&&viewMailIndex", json4lua_encode(MailDataTable[1].id))
    end
end

function OnAccountActivateButtonClicked(btn)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("AccountActivateWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnChongZhiClick(self)
    -- openUrl("http://jhqyz.jiahehuyu.com/pay")
    
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

MailTipViewId = nil
function ConfigMailButtonStatus()
    local mailDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_mail")
    if mailDataJson ~= nil then
        MailData = json4lua_decode(mailDataJson)
    end
    MailDataTable = nil 
    MailDataTable = {}
    if MailData ~= nil then
        MailIndex = 0
        local mailIndexJson = DataCenterGetUserArchiveObjectString("UserArchive&&viewMailIndex")
        local mailIndexValue = json4lua_decode(mailIndexJson)
        MailIndex = tonumber(mailIndexValue)
        XCLOG("MailIndex: " .. MailIndex)
        for key in pairs(MailData) do
            if MailData[key] ~= nil then
                    table.insert(MailDataTable,MailData[key])
                end
            end
        table.sort(MailDataTable,SortMailsByID)
        NewMailCount = 0
        for i,currentData in ipairs(MailDataTable) do
            if currentData.id > MailIndex then
                NewMailCount = NewMailCount + 1
            else
                break
            end
        end
        XCLOG("NewMailCount: " .. NewMailCount)
        ChangeRedPointNumByViewId( MailRedPointViewId, NewMailCount )
        
        -- ShowButtonTipNum( HOME_BUTTON_MAIL, NewMailCount )
    end
end

-- 点击信件按钮
function OnMailButtonPressed()
	if NewMailCount > 0 then
		local DataTable = {}
		DataTable[1] = "Mail.viewMailBox"
		DataTable[2] = {MailDataTable[1].id}
		paraTableJsonStr = json4lua_encode( DataTable )
		sendBackEndRequest(thisGroup, paraTableJsonStr, "OnOpenMailCallback", 1)
		ChangeRedPointNumByViewId( MailRedPointViewId, 0 )
        
		-- ShowButtonTipNum( buttonName, 0 )
	end
	showWindow( "MailBoxWindow")
end

function CheckCompTask()

	sendEvent( EVENT_SHOW_ARCHIVEMENT_MSG_COUNT, nil, "TaskWindow")
    sendEvent( EVENT_BACKENDCOMM_GOT_NEW_ACTIVE_POINT, nil, "DailyTaskWindow")
end


function SortMailsByID(a,b)
    return tonumber(a.id) > tonumber(b.id)
end

--"点击上阵" 标识的呼吸效果
ClickAddImageViews = {}
TransIds = {}
function ClickAddImagePlayShow( ft, c, ud )
	if ClickAddImageViews~=nil and ClickAddImageViews[ud]~=nil then
		local transId = ClickAddImageViews[ud]:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.2, 0, "", "", "ClickAddImagePlayHide", ud)
		TransIds[tostring(ud)] = transId
--		XCLOG( "Start Show Image " .. transId )
	end
end

function ClickAddImagePlayHide( ft, c, ud )
	if ClickAddImageViews~=nil and ClickAddImageViews[ud]~=nil then
	    local transId = ClickAddImageViews[ud]:setAlphaTrans(0, 255, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1.2, 0, "", "", "ClickAddImagePlayShow", ud)
	    TransIds[tostring(ud)] = transId
--	    XCLOG( "Start Hide Image " .. transId )
	end
end

--停止面板中的计时器和缓动，这里主要是指药品上“缺”字的闪动
function StopTimerAndTrans()
	for key, value in pairs(TransIds) do
		XCLOG( "Cancel Trans Image " .. value )
		cancelViewAnimation(value)
	end
end
-- *************************************************
-- 向导部分
-- *************************************************

GuideStep = 0
ClientEventData = nil
GuiderProfileImage = "png/role/" .. RoleResIDFilter("xiaolongnv3") .. "/portrait/2.png"
GuideEditEnding = false

function StartGuideMode()
    GetGuideStep()
    if GuideStep >= GUIDE_FINAL_STEP then
        return
    end
    IntoGuideMode()
end

function GetGuideStep()
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = nil
    ClientEventData = {}
    if clientEventJson ~= nil then
    	XCLOG( "client_event is " .. clientEventJson )
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.guide then
        GuideStep = ClientEventData.guide
    else
        ClientEventData.guide = 0
    end
end

function IntoGuideMode()
	XCLOG( "Into GuideMode HomeWindow")
	if GuideStep == GUIDE_EDIT_TEAM then
        PlayVoicePrompt(3,4,HomeWindow) -- 成功召唤新武侠，该学习布阵了
        sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_EDIT_TEAM])
        RookieGuideRegisterGroup("HomeWindow")
        RookieGuideShowMaskMode1(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        RookieGuideTopPanelAppendText(GetMultiLang("ml_Guide&&2_HeroManagerWindow_EditTeamButton"), "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    elseif GuideStep == GUIDE_BATTLE_SECOND or GuideStep==GUIDE_BATTLE_THIRD then
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainBattleButton)
        RookieGuideShowMaskMode4( tx, ty, tw, th,false )
        RookieGuideSetMode4Target( MainBattleButton, false )
--        RookieGuideSetupDescMark( 0,tcx, ty,"请点击","Default-24",24,"ffffffff" )
		RookieGuideShowFingerTip(tcx, ty)
		
		XCLOG( "BattleButtonBarPageView disabled" )
--        BattleButtonBarPageView:disableFlipPages()
    elseif GuideStep == GUIDE_SWALLOW_CARD then
        PlayVoicePrompt(7,7,HomeWindow) -- 我们的武侠可以升级了，进去瞅瞅吧
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_SWALLOW_HERO])
        RookieGuideRegisterGroup("HomeWindow")
        RookieGuideShowMaskMode1(tx, ty, tw, th)
        RookieGuideShowFingerTip(tcx, ty)
        local guideMessage = GetMultiLang("ml_Guide&&3_HeroManagerWindow_SwallowButton")
        RookieGuideTopPanelAppendText(guideMessage, "Default-24", 24, "ffffffff")
        RookieGuideUpLoadTopPanelContent()
    end
end


function IsInNewGuide()
    GetNewGuideStep()

    local tmpFlag = false
    if not((NewGuideStep < NEW_GUIDE_EQUIP or NewGuideStep >= NEW_GUIDE_EQUIP_FINAL)
    and  NewGuideStep ~= NEW_GUIDE_ACTIVITY and NewGuideStep ~= NEW_GUIDE_ARENA
    and  NewGuideStep ~= NEW_GUIDE_SOUL_STONE) then
    
        tmpFlag = true
    end
    
    
    GetLevelGuideData()
    XCLOG("LevelGuideData : " .. tostring(json4lua_encode(LevelGuideData)))
    if (LevelGuideData ~= nil) then

        if not(LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] ~= 1 and LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] ~= 1
        and LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] ~= 1 and LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] ~= 1
        and LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] ~= 1 and LevelGuideData[LEVEL_GUIDE_TYPE_SKILL] ~= 1 
        and LevelGuideData[LEVEL_GUIDE_TYPE_ALLIANCE] ~= 1) then

            tmpFlag = true
        end
    end

    XCLOG("tmpFlag : " .. tostring(tmpFlag))

    return tmpFlag

end



function StartNewGuideMode()
    GetNewGuideStep()

    StartNewGuideEquip()
    StartNewGuideJingDianZhanYi()
    StartNewGuidePVP()

end


function StartNewGuideEquip()

    if NewGuideStep < NEW_GUIDE_EQUIP or NewGuideStep >= NEW_GUIDE_EQUIP_FINAL then
        return
    end
    IntoNewGuideMode()
end

function StartNewGuideJingDianZhanYi()
--[[
    if NewGuideStep ~= NEW_GUIDE_SPECIAL_MISSION then
        return
    end
    IntoNewGuideMode()
]]
end

function StartNewGuidePVP()

    if NewGuideStep ~= NEW_GUIDE_ARENA then
        return
    end
    IntoNewGuideMode()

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

function IntoNewGuideMode()

    if (NewGuideStep < NEW_GUIDE_EQUIP_FINAL) then

        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_EQUIPMENT])
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)

--[[
    elseif (NewGuideStep == NEW_GUIDE_SPECIAL_MISSION) then

--        BattleButtonBarPageView:setCurrentPage( BattleButtonBarPageIds[BATTLE_TYPE_ELITE] )

        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(EliteBattleButton)
        RookieGuideShowMaskMode4( tx, ty, tw, th,false )
        RookieGuideSetMode4Target( EliteBattleButton, false )
        RookieGuideShowFingerTip(tcx, ty)
        
--        BattleButtonBarPageView:disableFlipPages()
        XCLOG( "BattleButtonBarPageView disabled ")
]]

    elseif (NewGuideStep == NEW_GUIDE_ARENA) then
--        BattleButtonBarPageView:setCurrentPage( BattleButtonBarPageIds[BATTLE_TYPE_PVP] )

        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(PVPBattleButton)
        RookieGuideShowMaskMode4( tx, ty, tw, th,false )
        RookieGuideSetMode4Target( PVPBattleButton, false )
        RookieGuideShowFingerTip(tcx, ty)
--        BattleButtonBarPageView:disableFlipPages()
		XCLOG( "BattleButtonBarPageView flip disabled ")
    end
end

    
function RequestBackEndToRecordNewGuideStep()
    if NewGuideStep == NEW_GUIDE_SPECIAL_MISSION or NewGuideStep == NEW_GUIDE_ARENA then
        ClearRookieGuideMask()
        ClientEventData.newGuide = NewGuideStep + 1
        local obj = {}
        obj.newGuide = ClientEventData.newGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, NewGuideStepName[NewGuideStep]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1)
        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end

function ShowFingerOnNewestChapter()
    if CanNotShowFinger == true then
        return
    end
	--获取已经过了多少天
	local dayPassed = GetDayPassed()
	
--	if HasShownNotice==true and WeekGuideShown==false and (DayPassed>7 or ContiniousLoginRewardGot==true) then
	-- if HasShownNotice==true then
	-- 	XCLOG( "HasShownNotice true" )
	-- end

	-- if WeekGuideShown==false then
	-- 	XCLOG( "WeekGuideShown false")
	-- end

	-- XCLOG( "daypassed : " .. tostring(daypassed) )

	-- if ContiniousLoginRewardGot()==true then
	-- 	XCLOG( "ContiniousLoginRewardGot : " .. ContiniousLoginRewardGot() )
	-- end

	if HasShownNotice==true and WeekGuideShown==false and GuideStep>GUIDE_BATTLE_THIRD and IsInNewGuide()==false then
		XCLOG( "Show Finger")
		--没有进行过高级抽卡，引导进行高级抽卡
		local seniorCount = 0
		local json = DataCenterGetUserArchiveObjectString("UserArchive&&card_shop&&sum")
		XCLOG( "card_shop : " .. DataCenterGetUserArchiveObjectString("UserArchive&&card_shop") ) 
		if json~=nil then
			XCLOG( "card_shop sum : "  .. json )
			seniorCount = json4lua_decode( json )
		end
		if seniorCount==0 then
			sendEvent( EVENT_SHOW_DOCK_WEEK_GUIDE_CALLHERO , nil, "Dock" )
			-- local tx, ty, tw, th, tcx, tcy = GetTargetPos()
			-- RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
			WeekGuideShown = true
			return
		end

		--首次紫卡上阵引导
		local status = 0
		json = DataCenterGetCustomData("EditTeamWeakGuideFlag")
		if json~=nil then
			status = json4lua_decode( json )
		end
		if status==1 then
			local tx, ty, tw, th, tcx, tcy = GetTargetPos( ButtomButtonBarViews[HOME_BUTTON_EDIT_TEAM])
			RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
			WeekGuideShown = true
			return
		end

		--已经进行过高级抽卡，引导进行普通关卡战斗
		local levelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local userLevel = json4lua_decode( levelJson )
		if userLevel<WeekGuideMaxLevel and GuideStep>GUIDE_BATTLE_THIRD and IsInNewGuide()==false then
			local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainBattleButton)
			RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
			WeekGuideShown = true
		end		
	end
end

function GetDayPassed()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&create_days" )
	XCLOG( " create_days : " .. json )
	local daypassed = json4lua_decode( json )
	return daypassed
end

function ContiniousLoginRewardGot()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	local newerInfo = json4lua_decode( json )
	local dayPassed = GetDayPassed()
	local rewardGot = false
	if newerInfo[tostring(dayPassed)]==1 then
		rewardGot = true
	end
	return rewardGot
end

LevelGuideData = nil
function GetLevelGuideData()
    LevelGuideData = {}
    local clientEventJson = DataCenterGetUserArchiveObjectString("UserArchive&&client_event")
    ClientEventData = {}
    if clientEventJson ~= nil then
        ClientEventData = json4lua_decode(clientEventJson)
    end
    if ClientEventData and ClientEventData.levelGuide then
        LevelGuideData = ClientEventData.levelGuide
    end
end


function StartLevelGuideMode()
    GetLevelGuideData()
    InLevelGuideMode()
end

function InLevelGuideMode()
    if (LevelGuideData[LEVEL_GUIDE_TYPE_MAGIC] == 1) then
        local bos = ByteArrayOutputStream()
        bos:writeInt( 2 )
        local bis = OutputStreamToInputStream( bos )
        sendEvent(EVENT_SET_EQUIPMENT_WINDOW_TAG, bis, "EquipmentWindow")
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_EQUIPMENT])
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == 1) then
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(WeeklyActivityBattleButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_ACTIVITY_MISSION] == 1) then
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(WeeklyActivityBattleButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_PIECE_SHOP] == 1) then
        local CurrentTime = DataCenterGetServerTime()
        if not((CurrentTime-LastRefreshTime)>JuniorMarketRefreshGap) then
            BottomButtonBarPageView:setCurrentPage( BottomButtonBarPageIds[2] )
        end
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_PIECE_SHOP])
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    elseif (LevelGuideData[LEVEL_GUIDE_TYPE_LUN_JIAN] == 1) then
        RookieGuideRegisterGroup("HomeWindow")
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(WeeklyActivityBattleButton)
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    end
end

-- *************************************************
-- 问题反馈向导
-- *************************************************

function CustomerServiceGuideMode()
    ShowMessage(HomeWindow, "", nil, GetMultiLang("ml_Guide&&customerSercice_guide"),GetMultiLang("ml_Guide&&have_a_look"),GetMultiLang("ml_Guide&&i_see"), onSetCustomerGuideMode, onSetBattleGuideMode )
end

function onSetCustomerGuideMode()
    CustomerShowFinger = true
    BottomButtonBarPageView:gotoNextPage()
end

function onSetBattleGuideMode()
    NeedShowFinger = true
    local tx, ty, tw, th, tcx, tcy = GetTargetPos(MainBattleButton)
    RookieGuideShowMultiFingerTip2Sec(0, tcx, ty)
    XCLOG( "BattleButtonBarPageView disabled" )
end

function IntoCustomerGuideMode()
    if CustomerShowFinger == true then
        RookieGuideHideFingerTip()
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(ButtomButtonBarViews[HOME_BUTTON_CONFIG])
        RookieGuideRegisterGroup("HomeWindow")
        RookieGuideShowMaskMode4(tx, ty, tw, th, false)
        RookieGuideShowFingerTip(tcx, ty)
    end
end


-- *************************************************
-- Timer && 缓动
-- *************************************************

JuniorMarketRefreshTimer = nil				
CurrentEnergy = 0
function RegistRareItemRefreshTimer()
	JuniorMarketRefreshTimer = thisGroup:StoneTimerRegisterCallBack("UpdateItemRefreshStatus", 1, true) 
end 

function UpdateItemRefreshStatus()
	XCLOG( "Enter UpdateItemRefreshStatus")
	local CurrentTime = DataCenterGetServerTime()
	if (CurrentTime-LastRefreshTime)>JuniorMarketRefreshGap then
		local contentInfo = GetMultiLang( "ml_JuniorMarketWindow&&exist_time_end_up") 
		ShowMessage( HomeWindow, "closeTipWindow", nil, contentInfo, "", "", OnCloseTipWindowConfireCallback, "", false)
		XCLOG( "DisableTimer JuniorMarketRefreshTimer")
		StoneTimerDisableTimer(JuniorMarketRefreshTimer)
		CountDownLabels[HOME_BUTTON_JUNIOR_MARKET]:setHide( true )
	else
		CountDownLabels[HOME_BUTTON_JUNIOR_MARKET]:setText( FormatDuration( JuniorMarketRefreshGap-(CurrentTime-LastRefreshTime)) )
	end
end

function OnCloseTipWindowConfireCallback()
	RebuildBottomButtonBar()
end

CountDownLabels = {}
function AddCountDownTfToButton( buttonName,offsetX, offsetY, labelWidth, labelHeight )
	local container = ButtomButtonBarViews[buttonName]
	if container~=nil then
		if CountDownLabels[buttonName]==nil then
			XCLOG( "AddCountDownTfToButton")
			CountDownLabels[buttonName] = AddLabelView( container, buttonName, offsetX, offsetX, labelWidth, labelHeight, AlignCenter, "Default-20", 20, ffffffff, false, "" )
			CountDownLabels[buttonName]:setTouchEnable(0)
		end
	end
end

function OnM50EventButtonClick()
    HomeWindow_M50ActivityButtonView:setHide(false)
end

function OnCloseM50ActivityButtonPressed()
    HomeWindow_M50ActivityButtonView:setHide(true)
end

function OnM50FBEventButtonClick( self )
    local tag = self:getTag()
    if tag == "FBSocialButton" then
        PlatformM50ShowSocial()
    elseif tag == "MainButton" then
        if CurChannel == CHANNEL_IOS_EN_M50 or CurChannel == CHANNEL_IOS_CN_M50 then
            PlatformM50ShowActivity()
        elseif CurChannel == CHANNEL_ANDROID_EN_M50 or CurChannel == CHANNEL_ANDROID_CN_M50 then
            ShowMessage(MainView, "hint", nil, "coming soon!", nil, nil, nil, nil, false) 
        end
    end
    
end

-- *************************************************
-- 活动按钮
-- 2  累计充值
-- 11 累计消费
-- 21 累计登陆
-- 22 兑换物品
-- 23 寻宝
-- 24 召唤送武侠碎片
-- 25 聚灵坛
-- 26 实物兑换
-- 4  一折抽卡优惠
-- 5 每日充值次数
-- 6 全服前n笔充值返利
-- 27 新武侠展示活动
-- 28 砸罐子
-- 29 团购活动
-- 30 珍珑棋局
-- 999 开服活动
-- 32 武侠特卖
-- 9999活动整合按钮
-- 33 十连抽送卡
-- 34 十连抽打折
-- 35 VIP 每周礼包
-- 52 完成活动领大奖
-- *************************************************
ActivityIconImageSrc = {}
ActivityIconImageSrc["1"] = "png/ui/windows/HomeWindow/daily_pay_btn.png"
ActivityIconImageSrc["2"] = "png/ui/windows/HomeWindow/pay_activity_btn.png"
ActivityIconImageSrc["11"] = "png/ui/windows/HomeWindow/cost_activity_btn.png"
ActivityIconImageSrc["21"] = "png/ui/windows/HomeWindow/load_activity_btn.png"
ActivityIconImageSrc["22"] = "png/ui/windows/HomeWindow/exchange_activity_btn.png"
ActivityIconImageSrc["23"] = "png/ui/windows/HomeWindow/luckDarw_activity_btn.png"
ActivityIconImageSrc["25"] = "png/ui/windows/HomeWindow/altar_activity_btn.png"
ActivityIconImageSrc["4"] = "png/ui/windows/HomeWindow/call_activity_btn.png"
ActivityIconImageSrc["5"] = "png/ui/windows/HomeWindow/activity_pay_more.png"
ActivityIconImageSrc["6"] = "png/ui/windows/HomeWindow/activity_pay_early.png"
ActivityIconImageSrc["26"] = "png/ui/windows/HomeWindow/exchange_activity_btn.png"
ActivityIconImageSrc["30"] = "png/ui/windows/HomeWindow/weiChi_activity_btn.png"
ActivityIconImageSrc["999"] = "png/ui/windows/HomeWindow/openService_activity_btn.png"
ActivityIconImageSrc["28"] = "png/ui/windows/HomeWindow/hitPot_activity_btn.png"
ActivityIconImageSrc["51"] = "png/ui/windows/HomeWindow/freePhoneRate.png"
ActivityIconImageSrc["27"] = "png/ui/windows/HomeWindow/activity_hero_btn_frame.png"
ActivityIconImageSrc["32"] = "png/ui/windows/HomeWindow/activity_Hero_buy_frame.png"
ActivityIconImageSrc["7"] = "png/ui/windows/HomeWindow/activity_Continuou_Pay.png"
ActivityIconImageSrc["8"] = "png/ui/windows/HomeWindow/activity_Continuou_Pay.png"
ActivityIconImageSrc["33"] = "png/ui/windows/HomeWindow/activity_Batch_Senior_Call_Send_Card.png"
ActivityIconImageSrc["34"] = "png/ui/windows/HomeWindow/activity_Batch_Senior_Call_Discount.png"
ActivityIconImageSrc["35"] = "png/ui/windows/HomeWindow/activity_Vip_Weekly_Gifts.png"
ActivityIconImageSrc["36"] = "png/ui/windows/HomeWindow/activity_Vip_Weekly_Gifts.png"
ActivityIconImageSrc["52"] = "png/ui/windows/HomeWindow/activity_task_btn.png"
ActivityIconImageSrc["38"] = "png/ui/windows/HomeWindow/activity_duobao.png"  --夺宝先锋
ActivityIconImageSrc["37"] = "png/ui/windows/HomeWindow/activity_fight_end.png"  -- 一战到底
ActivityIconImageSrc["53"] = "png/ui/windows/HomeWindow/gambleIcon.png"  -- 世界杯竞猜
ActivityButtonsRendered = false
ActicityHintTable = {}

FreePhoneRateActive    = nil
FreePhoneRatePosX      = 0

ActivityButtonPosX     = 0
function ConfigActivityButtons()
    if ActivityButtonsRendered == false then
        HomeWindow_ActivityButtonView:deleteAllSubView()
        UCVipRedRoundViewId = nil
        ActicityHintTable           = {}
        local hasActivity           = true
        local severTime             = DataCenterGetServerTime()
        local activityBtnX          = 0
        FreePhoneRatePosX           = 0
        local activityConfigJson    = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")
        XCLOG("activityConfigJson .... 1" .. activityConfigJson)
        local activityConfigData    = {}
        if activityConfigJson ~= nil then
            activityConfigData      = json4lua_decode(activityConfigJson)
        end
         XCLOG("activityConfigJson .... 2" .. json4lua_encode(activityConfigData))
        --12点刷新状态
        cancelViewAnimation(RefreshActivityStatusID)
        local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(severTime)
        local refreshTimeStamp      = currentDayTimeStamp + 24 * 3600
        local delayTime             = refreshTimeStamp - severTime
        if delayTime > 0 then
            RefreshActivityStatusID     = HomeWindow:setDelayEvent(delayTime, "RefreshActivityButtons", 0)
        end

        ConfigOpenServiceData(severTime,activityConfigData)
        local availableActivityData = GetAvailableActivityData( activityConfigData )
        local showGeneralButton = false
        if #AvailableActivityData>1 then
        	XCLOG( "AvailableActivityData Length > 1")
        	buttonImage = "png/ui/windows/HomeWindow/general_activity_icon.png"
            
        	local active = AddButtonView(HomeWindow_ActivityButtonView, tag, activityBtnX, 0, 93, 95, "OnGeneralActivityButtonPressed", "", 10, nil, false, "", buttonImage, buttonImage, 0)
        	showGeneralButton = true
        	
            local SubContainer = AddView(HomeWindow_ActivityButtonView, "view", 0, 0, 93, 95, false, false)
            SubContainer:setRenderScale(1)
            SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
            SubContainer:setTouchEnable(0)
            TmpParticle = SubContainer:addControl( "ParticleView" );
            TmpParticle:setTag("character_bg")
            TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
            TmpParticle:setPosition(46,48)
            TmpParticle:setParticleAciton( "UI-chongzhifx" )
            TmpParticle:setParticleLoop(-1)
            TmpParticle:setHide(false)

        	local hintView = AddView( HomeWindow_ActivityButtonView, "hintView", activityBtnX + 55, 5, 30, 30, false, false )
			hintView:setEnable(false)
			TotalAcitivityHintViewId    = CreateRedPointView(hintView)

			activityBtnX = activityBtnX + 110
			-- local tagObj        = {}
			-- tagObj.type         = "9999"
			-- tagObj.endTime      = currentActivity.endTime
			-- tagObj.hintViewId   = hintViewId
			-- table.insert(ActicityHintTable,tagObj)
        	-- sendEvent( EVENT_SHOW_ACTIVITY_BUTTONS, json4lua_encode(availableActivityData), "MessageLayer" )
        elseif #AvailableActivityData>0 then
        	currentActivity = AvailableActivityData[1]
        	buttonImage = ActivityIconImageSrc[ tostring(currentActivity.type) ]
        	local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
			XCLOG("userLevel:"..userLevel)

            if currentActivity.type == "27" then
                buttonImage = ""
                local activityHeroId = currentActivity.rewards[1].ids[1]
                XCLOG("activityHeroId: " .. activityHeroId)
                local activityHeroResId = GetCardBaseInfoById(activityHeroId,"resID2")                    
                AddImageView( HomeWindow_ActivityButtonView, "bg", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_btn_bg.png")
                AddImageView( HomeWindow_ActivityButtonView, "icon", activityBtnX+17, 10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResId) .. "/portrait/" .. "3.png")
                AddImageView( HomeWindow_ActivityButtonView, "frame", activityBtnX, 0, 93, 95, false, false, false, ActivityIconImageSrc[ tostring(currentActivity.type) ])
            elseif currentActivity.type == "32" then
                buttonImage = ""
                local activityHeroIdz = currentActivity.rewards[1].cardId
                XCLOG("activityHeroId: " .. activityHeroIdz)
                local activityHeroResIdz = GetCardBaseInfoById(activityHeroIdz,"resID2")
                AddImageView( HomeWindow_ActivityButtonView, "bg", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_buy.png")
                AddImageView( HomeWindow_ActivityButtonView, "icon", activityBtnX+17, 10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResIdz) .. "/portrait/" .. "3.png")
                AddImageView( HomeWindow_ActivityButtonView, "frame", activityBtnX, 0, 93, 95, false, false, false, ActivityIconImageSrc[ tostring(currentActivity.type) ])
            end


			local obj = {}
			obj.id      = currentActivity.id
			obj.type    = currentActivity.type
			local tag   = json4lua_encode(obj)
            XCLOG("currentActivity :"..tostring(json4lua_encode(currentActivity)))
            XCLOG("buttonImage .... " .. tostring(buttonImage))
			local active = AddButtonView(HomeWindow_ActivityButtonView, tag, activityBtnX, 0, 93, 95, "onActivityButtonClicked", "", 10, nil, false, "", buttonImage, buttonImage, 0)

            if currentActivity.type == "23" or currentActivity.type == "25" or currentActivity.type == "999" or currentActivity.type == "30" or currentActivity.type == "28" or currentActivity.type == "5" or currentActivity.type == "6" or currentActivity.type == "52" then
				XCLOG("currentActivity.type .... " .. currentActivity.type)
                local hintView = AddView( HomeWindow_ActivityButtonView, "hintView", activityBtnX + 55, 5, 30, 30, false, false )
				hintView:setEnable(false)
				local hintViewId    = CreateRedPointView(hintView)
				local tagObj        = {}
				tagObj.type         = currentActivity.type
				tagObj.endTime      = currentActivity.endTime
				tagObj.hintViewId   = hintViewId
				table.insert(ActicityHintTable,tagObj)
			end
  
			if currentActivity.type == "51" and userLevel < ShowFreePhoneLevel then
				FreePhoneRateActive = active
				FreePhoneRateActive:setHide(true)
			else
				activityBtnX = activityBtnX + 110
				FreePhoneRatePosX = FreePhoneRatePosX + 110
			end
		else
			hasActivity = false
        end

        --添加开服活动按钮
        XCLOG("activityConfigData..."..json4lua_encode(activityConfigData))
        for i,currentActivity in ipairs(activityConfigData) do
			local leftTime = 0
			if currentActivity.type == "999" then
				-- leftTime = 86400
				local activityEndTime = tonumber(currentActivity.endTime) + leftTime
				if severTime < activityEndTime and severTime >= tonumber(currentActivity.startTime) then
		        	buttonImage = ActivityIconImageSrc[ tostring(currentActivity.type) ]
		        	local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
					XCLOG("userLevel:"..userLevel)
					local obj = {}
					obj.id      = currentActivity.id
					obj.type    = currentActivity.type
					local tag   = json4lua_encode(obj)
					local active = AddButtonView(HomeWindow_ActivityButtonView, tag, activityBtnX, 0, 93, 95, "onActivityButtonClicked", "", 10, nil, false, "", buttonImage, buttonImage, 0)
					hasActivity = true
					activityBtnX = activityBtnX + 110
				end
				break
			end
	    end

	    HomeWindow_ActivityButtonView:setSize(activityBtnX, HomeWindow_ActivityButtonView:getHeight())
	    ActivityButtonPosX = activityBtnX
     --    for i,currentActivity in ipairs(activityConfigData) do
     --        local leftTime = 0
     --        if currentActivity.type == "25" then
     --            leftTime = 86400
     --        end
     --        local activityEndTime = tonumber(currentActivity.endTime) + leftTime
     --        if severTime < activityEndTime and severTime >= tonumber(currentActivity.startTime) then
     --            hasActivity = true
     --            local buttonImage = "png/ui/windows/HomeWindow/pay_activity_btn.png"
     --            if currentActivity.type == "2" then
     --                buttonImage = "png/ui/windows/HomeWindow/pay_activity_btn.png"
     --            elseif currentActivity.type == "11" then
     --                buttonImage = "png/ui/windows/HomeWindow/cost_activity_btn.png"
     --            elseif currentActivity.type == "21" then
     --                buttonImage = "png/ui/windows/HomeWindow/load_activity_btn.png"
     --            elseif currentActivity.type == "22" then
     --                buttonImage = "png/ui/windows/HomeWindow/exchange_activity_btn.png"
     --            elseif currentActivity.type == "23" then
     --                buttonImage = "png/ui/windows/HomeWindow/luckDarw_activity_btn.png"
     --            elseif currentActivity.type == "25" then
     --                buttonImage = "png/ui/windows/HomeWindow/altar_activity_btn.png"
     --            elseif currentActivity.type == "4" then
     --                buttonImage = "png/ui/windows/HomeWindow/call_activity_btn.png"
     --            elseif currentActivity.type == "26" then
     --                buttonImage = "png/ui/windows/HomeWindow/exchange_goods_btn.png"
     --            elseif currentActivity.type == "30" then
     --                buttonImage = "png/ui/windows/HomeWindow/weiChi_activity_btn.png"
     --            elseif currentActivity.type == "999" then
     --                buttonImage = "png/ui/windows/HomeWindow/openService_activity_btn.png"
     --            elseif currentActivity.type == "28" then
     --                buttonImage = "png/ui/windows/HomeWindow/hitPot_activity_btn.png"
     --            elseif currentActivity.type == "51" then
     --            	XCLOG("充值送话费")
     --            	buttonImage = "png/ui/windows/HomeWindow/freePhoneRate.png"
     --            elseif currentActivity.type == "27" then
     --                buttonImage = ""
     --                local activityHeroId = currentActivity.rewards[1].ids[1]
     --                XCLOG("activityHeroId: " .. activityHeroId)
     --                local activityHeroResId = GetCardBaseInfoById(activityHeroId,"resID2")
                    
     --                AddImageView( HomeWindow_ActivityButtonView, "bg", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_btn_bg.png")
     --                AddImageView( HomeWindow_ActivityButtonView, "icon", activityBtnX+17, 10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResId) .. "/portrait/" .. "3.png")
     --                AddImageView( HomeWindow_ActivityButtonView, "frame", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_btn_frame.png")

     --            elseif currentActivity.type == "32" then
                	-- buttonImage = ""
                	-- local activityHeroIdz = currentActivity.rewards[1].cardId
                	-- XCLOG("activityHeroId: " .. activityHeroIdz)
                	-- local activityHeroResIdz = GetCardBaseInfoById(activityHeroIdz,"resID2")

     --            	AddImageView( HomeWindow_ActivityButtonView, "bg", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_buy.png")
     --            	AddImageView( HomeWindow_ActivityButtonView, "icon", activityBtnX+17, 10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResIdz) .. "/portrait/" .. "3.png")
     --            	AddImageView( HomeWindow_ActivityButtonView, "frame", activityBtnX, 0, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_Hero_buy_frame.png")
     --            elseif currentActivity.type == "1" then
     --                buttonImage = "png/ui/windows/HomeWindow/daily_pay_btn.png"
     --            end
     --            if currentActivity.type ~= "24" and currentActivity.type ~= "31" and currentActivity.type ~="29" then
					-- local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
					-- XCLOG("userLevel:"..userLevel)
					-- local obj = {}
     --                obj.id      = currentActivity.id
     --                obj.type    = currentActivity.type
     --                local tag   = json4lua_encode(obj)
     --                local active = AddButtonView(HomeWindow_ActivityButtonView, tag, activityBtnX, 0, 93, 95, "onActivityButtonClicked", "", 10, nil, false, "", buttonImage, buttonImage, 0)

     --                if currentActivity.type == "23" or currentActivity.type == "25" or currentActivity.type == "999" or currentActivity.type == "30" or currentActivity.type == "28" then
     --                    local hintView = AddView( HomeWindow_ActivityButtonView, "hintView", activityBtnX + 55, 5, 30, 30, false, false )
     --                    hintView:setEnable(false)
     --                    local hintViewId    = CreateRedPointView(hintView)
     --                    local tagObj        = {}
     --                    tagObj.type         = currentActivity.type
     --                    tagObj.endTime      = currentActivity.endTime
     --                    tagObj.hintViewId   = hintViewId
     --                    table.insert(ActicityHintTable,tagObj)
     --                end

                      
     --            	if currentActivity.type == "51" and userLevel < ShowFreePhoneLevel then
     --            		XCLOG("充值送话费，还没到15级")
     --            		FreePhoneRateActive = active
     --            		FreePhoneRateActive:setHide(true)
					-- 	--FreePhoneRatePosX = FreePhoneRatePosX + 110
					-- 	--HomeWindow_ActivityButtonView:setSize(activityBtnX, HomeWindow_ActivityButtonView:getHeight())
     --            	else
     --            		XCLOG("充值送话费，到15级")
	    --                 activityBtnX = activityBtnX + 110
	    --                 FreePhoneRatePosX = FreePhoneRatePosX + 110
     --                	HomeWindow_ActivityButtonView:setSize(activityBtnX, HomeWindow_ActivityButtonView:getHeight()) 
     --            	end
     --            end
     --        end
     --    end
        RefreshActivityHint()
        if hasActivity then
            HomeWindow_ActivityButtonView:setEnable(true)
        else
            HomeWindow_ActivityButtonView:setEnable(false)
        end
    end
    ActivityButtonsRendered = true

    if GetIsForAppStoreReview()==true then
    	--在Appstore提审时关闭活动按钮 
    	HomeWindow_ActivityButtonView:setHide(true)
    else
    	HomeWindow_ActivityButtonView:setHide(false)
    end

    if UCVipRedRoundViewId == nil then
    	Conifig9YouButton()
	end
end

function GetAvailableActivityData( activityConfigData )
	AvailableActivityData = nil
	AvailableActivityData = {}
	local severTime       = DataCenterGetServerTime()
	local currentActivity = nil
	for i,currentActivity in ipairs(activityConfigData) do
		local leftTime = 0
		if currentActivity.type == "25" then
			leftTime = 86400
		end
        XCLOG("currentActivity.type: "..tostring(currentActivity.type).."  " ..tostring(currentActivity.endTime))
        if currentActivity.type == "53" then
            table.insert( AvailableActivityData, currentActivity )
        else
    		local activityEndTime = tonumber(currentActivity.endTime) + leftTime
    		if severTime < activityEndTime and severTime >= tonumber(currentActivity.startTime) then
    			if currentActivity.type ~= "24" and currentActivity.type ~= "31" and currentActivity.type ~="29" and currentActivity.type ~="999" and currentActivity.type ~= "54" then
    				table.insert( AvailableActivityData, currentActivity )
    			end			
            end
        end
    end

end

function ConfigOpenServiceData(severTime, activityConfigData)
    local zoneTimeJson          = DataCenterGetCustomData("zone_open_time")
    local zoneTime              = json4lua_decode(zoneTimeJson)
    local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(zoneTime)

    local registTime            = GetDataFromDataCenterByKey("UserArchive&&player_info&&createTime")
    XCLOG("创建时间"..registTime)

	local overDailyLoad, dailyLoadEndTime = CheckContinious7Avilable()

	local tab = {}
    local jsonTab               = DataCenterGetCustomData("zone_activityids")
	if jsonTab ~= nil then
		XCLOG("ConfigOpenServiceData jsonTab: " .. jsonTab)
		tab 					= json4lua_decode(jsonTab)
	end

	local maxDuration = 0
	local time = 0
	for i,v in pairs(tab) do
		XCLOG("ConfigOpenServiceData tab: " .. i .. ":" .. v)
		time = 0
		if i == "1" then
			time = dailyLoadEndTime
		else
			if v == "1" then
				time = ActivitysData[tonumber(i)].showDuration + currentDayTimeStamp
			elseif v == "2" then
				time = ActivitysData[tonumber(i)].showDuration + getCustomizedDayStartTimeStampUTC8(registTime)
			end
		end
		

		if maxDuration < time then
			maxDuration = time
		end
	end

    local endTime = maxDuration

    XCLOG("zoneTime: " .. zoneTime)
    XCLOG("currentDayTimeStamp: " .. currentDayTimeStamp)
    XCLOG("dailyLoadEndTime: " .. dailyLoadEndTime)
    XCLOG("endTime: " .. endTime)
    XCLOG("severTime: " .. severTime)
    cancelViewAnimation(ActivityBtnRefreshID)
    if severTime < endTime then
        local obj       = {}
        obj.id          = 999
        obj.type        = "999"
        obj.startTime   = 0
        obj.endTime     = endTime
        table.insert(activityConfigData,obj)
        local delayTime = endTime - severTime
        ActivityBtnRefreshID = HomeWindow:setDelayEvent(delayTime, "RefreshActivityButtons", 0)
    end
end

function RefreshActivityButtons()
    ActivityButtonsRendered = false
    ConfigActivityButtons()
end

--点击通用活动按钮，显示活动按钮面板
function OnGeneralActivityButtonPressed()
	XCLOG( "XCLOG OnGeneralActivityButtonPressed")
	local bos = ByteArrayOutputStream()
    XCLOG("AvailableActivityData ... " .. json4lua_encode(AvailableActivityData))
    bos:writeUTF8( json4lua_encode(AvailableActivityData) )
    XCLOG("AvailableActivityData ... 2")
    local bis = OutputStreamToInputStream( bos )
    XCLOG("AvailableActivityData ... 3")
	sendEvent( EVENT_SHOW_ACTIVITY_BUTTONS, bis, "MessageLayer" )
    XCLOG("AvailableActivityData ... 4")
end

function onActivityButtonClicked(self)
    if GuideStep < GUIDE_FINAL_STEP then
        return
    end

    local tag = self:getTag()
    ShowActivityWindow( tag )
end

function ShowActivityWindow( infoJson )
	local obj = json4lua_decode( infoJson )
	local groupName = ""
	XCLOG( "obj type : " .. obj.type )
    -- XCLOG( "obj type : " .. type(obj.type) )
    if obj.type == "22" then
        groupName = "ExchangeItemsWindow"
    elseif obj.type == "23" then
        groupName = "TreasureHuntWindow"
    elseif obj.type == "25" then
        groupName = "HeroAltarWindow"
        local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
        local CurVipPoint = tonumber(json)
        local VipLevel = DataCenterVipExp2Level(CurVipPoint)
        if VipLevel < 3 then
            ShowMessage(MainView, "hint", nil, GetMultiLang( "ml_HomeWindow&&HeroAltarVipLimit"), nil, nil, OnGotoRecharge, nil ) 
            return
        end
    elseif obj.type == "4" then
        groupName = "DiscountCallingWindow"
    elseif obj.type == "26" then
        groupName = "ExchangeGoodsWindow"
    elseif obj.type == "27" then
        groupName = "ShowActivityHeroWindow"
    elseif obj.type == "1" then
        groupName = "DailyPayActivityWindow"
    elseif obj.type == "28" then
        groupName = "HitPotWindow"
    elseif obj.type == "30" then
        groupName = "WeichiGameWindow"
    elseif obj.type == "999" then
        groupName = "OpenServiceActivitysWindow"
    elseif obj.type == "51" then
    	groupName = "FreePhoneRate"
    elseif obj.type == "32" then
    	groupName = "ShowActivityHeroWindow"
    elseif obj.type == "5" then   --  多充
    	groupName = "PayActivityWindow"
    elseif obj.type == "6" then   --  早冲
    	groupName = "ActivityPayEarly"
    elseif  obj.type == "7" then
        groupName = "ContinuousPayActivityWindow" -- 连续充值
    elseif  obj.type == "8" then
        -- groupName = "NewContinuousPayActivityWindow" -- 连续充值
        groupName = "ActivityRechargeTiers" -- 连续充值
    elseif obj.type == "35" then
        groupName = "VipWeeklyGifts" -- Vip每周礼包
    elseif obj.type == "33" then
        groupName = "BatchSeniorCallSendCard" -- 十连抽送card
    elseif obj.type == "34" then
        groupName = "BatchSeniorCallDiscount" -- 十连抽打折
    elseif obj.type == "52" then
        groupName = "CompleteTaskAwarded"
    elseif obj.type == "38" then   
        groupName = "ActivityDuoBaoWindow"  -- 夺宝先锋
    elseif obj.type == "37" then
        groupName = "ActivityFightEndWindow"  -- 一战到底
    elseif obj.type == "53" then
        groupName = "ActivityGambleWindow"  -- 博彩
        local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
        local openWorldCupLevel = GetGlobalSettingsValueByKey("worldCupRequirLevel")
        if userLevel < openWorldCupLevel then
            ShowMessage(MainView, "hint", nil, GetMultiLang( "ml_ActivityGambleWindow&&levelNotEnough"), nil, nil, nil, nil )
            return
        end
    elseif obj.type == "55" then
        groupName = "ActivityRewardedVideoAds"  -- FB Ads    
    elseif obj.type == "56" then
        groupName = "Activity7days"  -- 7 days
    else
        groupName = "PayActivityWindow"
    end

	local group = UI:FindGroup(groupName)
    if group == nil then
        group = UI:LoadFromXml("ui/" .. groupName .. ".xml")
    end
    local activityId = obj.id
    if activityId == nil then
        activityId = ""
    end
    local idBos = ByteArrayOutputStream()
    idBos:writeUTF8( activityId )
    local idBis = OutputStreamToInputStream( idBos )
    sendEvent( EVENT_SET_PAYACTIVITY_TYPE, idBis, groupName )
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( groupName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end
function RefreshActivityHint()
    local severTime = DataCenterGetServerTime()
    local normalActivityTotalCount = 0
    XCLOG("ActicityHintTable....."..json4lua_encode(ActicityHintTable))
    for i,currentObj in ipairs(ActicityHintTable) do
    	
        local totalFreeCount = 0
        local leftFreeCount = 0
        if currentObj.type == "23" then
            totalFreeCount = GetGlobalSettingsByKey("lotteryFreeCount")
            local HuntCount = 0
            local huntCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&lotteryCount")
            if huntCountJson ~= nil then
                HuntCount = json4lua_decode(huntCountJson)
            end
            leftFreeCount = totalFreeCount - HuntCount
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        elseif currentObj.type == "25" then
            totalFreeCount = GetGlobalSettingsByKey("drawPackActivityDailyFreeCount")
            local altarCount = 0
            local altarCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&drawPackCount")
            if altarCountJson ~= nil then
                altarCount = json4lua_decode(altarCountJson)
            end
            leftFreeCount = totalFreeCount - altarCount
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        elseif currentObj.type == "999" then
            sendEvent(EVENT_REFRESH_OPENSERVICE_ACTIVITY_ACTIONS, nil, "OpenServiceActivitysWindow")
        elseif currentObj.type == "30" then
        	totalFreeCount 			= GetGlobalSettingsValueByKey("addonLotteryFreeCount")
            local altarCount 		= 0
            local altarCountJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&addonLotteryCount")
            if altarCountJson ~= nil then
                altarCount 			= json4lua_decode(altarCountJson)
            end
            leftFreeCount 			= totalFreeCount - altarCount
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        elseif currentObj.type == "28" then
        	local hammerCountJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&hammerCount")
        	if hammerCountJson ~= nil then
        		leftFreeCount		= json4lua_decode(hammerCountJson)
        	end
        	normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
        	if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        end
    end

    GetPayActivityData()
    --RefreshTotalActivityHintView()	--刷新活动整合按钮上的数字
    -- 改变整合活动按钮上的数字（小喇叭）
    -- for i,currentObj in ipairs(ActicityHintTable) do
    -- 	if currentObj.type=="9999" then
    -- 		if normalActivityTotalCount>0 then
		  --   	ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
		  --   else
		  --   	ChangeRedPointNumByViewId(currentObj.hintViewId,0)
		  --   end
		  --   break
    -- 	end
    -- end
end

CallBackData = {}
function GetPayActivityData()
    local DataTable = {}
    DataTable[1] = "User.getPayActivityData"
    local paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG("Json For Send "..paraTableJsonStr)
    sendBackEndRequest(thisGroup, paraTableJsonStr, "OnGetPayActivityData", 1)
end

function OnGetPayActivityData(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    XCLOG("ec.."..ec)
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetPayActivityData dataJson: " .. dataJson)
        CallBackData = json4lua_decode(dataJson)
        RefreshGambleConfigData()
        RefreshTotalActivityHintView()	--刷新活动整合按钮上的数字
    else
        ShowErrorCodeMessage(ec)
    end
end

-- for type="8"
local payKeys = {} 

-- 刷新活动整合按钮上的数字
function RefreshTotalActivityHintView()
	XCLOG( "Enter RefreshTotalActivityHintView")
	local length = #AvailableActivityData
	local severTime = DataCenterGetServerTime()
    local normalActivityTotalCount = 0
    local currentUserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
	for i=1,length do
		currentObj = AvailableActivityData[i]
		XCLOG( " currentObj type : " .. currentObj.type )
		if currentObj.type == "23" then
            totalFreeCount = GetGlobalSettingsByKey("lotteryFreeCount")
            local HuntCount = 0
            local huntCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&lotteryCount")
            if huntCountJson ~= nil then
                HuntCount = json4lua_decode(huntCountJson)
            end
            leftFreeCount = totalFreeCount - HuntCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
               	normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            end
        elseif currentObj.type == "25" then
            totalFreeCount = GetGlobalSettingsByKey("drawPackActivityDailyFreeCount")
            local altarCount = 0
            local altarCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&drawPackCount")
            if altarCountJson ~= nil then
                altarCount = json4lua_decode(altarCountJson)
            end
            leftFreeCount = totalFreeCount - altarCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            end
        elseif currentObj.type == "30" then
        	totalFreeCount 			= GetGlobalSettingsValueByKey("addonLotteryFreeCount")
            local altarCount 		= 0
            local altarCountJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&addonLotteryCount")
            if altarCountJson ~= nil then
                altarCount 			= json4lua_decode(altarCountJson)
            end
            leftFreeCount 			= totalFreeCount - altarCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
            end
        elseif currentObj.type == "28" then
        	local leftFreeCount = 0
        	local hammerCountJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&hammerCount")
        	if hammerCountJson ~= nil then
        		leftFreeCount		= json4lua_decode(hammerCountJson)
        	end
        	XCLOG( "leftFreeCount : " .. leftFreeCount )
        	XCLOG( "endTime : " .. currentObj.endTime)
        	if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
                XCLOG( "normalActivityTotalCount : " .. normalActivityTotalCount )
            end

        elseif currentObj.type == "5" then
        	leftFreeCount = 0
        	local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
        	for k,v in pairs(activityData) do
        		XCLOG("v.type..."..v.type)
        		XCLOG("v.id..."..v.id)
        		if v.type == currentObj.type then
        			XCLOG("CallBackData1...."..json4lua_encode(CallBackData.pay_activity[tostring(v.id)]))
        			local rewardData = CallBackData.pay_activity[tostring(v.id)]
					local sums = {}
    				local rewards = {}
        			if rewardData ~= nil then
						sums = rewardData.sums
						if sums == nil then
							sums = {}
						end
						rewards = rewardData.rewards
        			end
        
        			 
        			local zoneTime = getCustomizedDayStartTimeStampUTC8(DataCenterGetServerTime())
        			XCLOG("zoneTime.."..zoneTime)
        			XCLOG("v.rewards.."..json4lua_encode(v.rewards))
        			XCLOG("sums[zoneTime].."..json4lua_encode(sums[tostring(zoneTime)]) )
        			for rk,rv in pairs(v.rewards) do
        				if sums[tostring(zoneTime)] == nil then
        					sums = {}
        					sums[tostring(zoneTime)] = 0
        				end
        				if sums[tostring(zoneTime)] >= rv.num then
        					leftFreeCount = leftFreeCount + 1
        				end
        			end
        			if rewards ~= nil then
        				if rewards[tostring(zoneTime)] ~= nil then
        					leftFreeCount = leftFreeCount - #rewards[tostring(zoneTime)]
        					if leftFreeCount < 0 then
        						leftFreeCount = 0
        					end 
        				end
        			end
        		end
        	end
        	normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
       	elseif currentObj.type == "6" then
       		leftFreeCount = 0
        	local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
        	for k,v in pairs(activityData) do
		    	if v.type == currentObj.type then
		    		XCLOG("CallBackData2...."..json4lua_encode(CallBackData.pay_activity[tostring(v.id)]))
		    		local rewardData = CallBackData.pay_activity[tostring(v.id)]
		    		if rewardData ~= nil then
			    		if rewardData.rewards == nil then
			    			rewardData.rewards = {}
			    		end
			    		for rk,rv in pairs(rewardData.rewards) do
			    			leftFreeCount = #rv + leftFreeCount
			    		end
			    	end
		    	end
		    end
       		normalActivityTotalCount = normalActivityTotalCount + leftFreeCount
        elseif currentObj.type == "38" then  --夺宝先锋 活动类型 38
            leftFreeCount = 0
            local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
            local data = nil
            local boxData = {}
            local rewardData = nil
            for k,v in pairs(activityData) do
                if v.type == currentObj.type then
                    XCLOG("CallBackData2...."..json4lua_encode(CallBackData.pay_activity[tostring(v.id)]))
                    rewardData = CallBackData.pay_activity[tostring(v.id)] 
                    data = v
                end
            end
            if data ~= nil and data.rewards ~= "" then
                for k, v in ipairs(data.rewards) do
                    if tonumber(v.id) == 9999 then  -- 9999 宝箱数据id
                        table.insert(boxData, v)
                    end
                end
            end
            for i, v in ipairs(boxData) do 
                XCLOG("boxdata count.."..tostring(v.count))
                local isfind = false
                if rewardData ~= nil and rewardData.rewards ~= nil then
                    for key, value in ipairs(rewardData.rewards) do 
                        if v.count == value then
                            isfind = true
                            break
                        end 
                    end 
                    if isfind == false and rewardData.sum ~= nil and rewardData.sum >= v.count then
                        leftFreeCount = leftFreeCount + 1
                    end
                end
            end
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount

        elseif currentObj.type == "37" then  --一战到底 活动类型37
            leftFreeCount = 0
            local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
            local data = nil
            local boxData = {}
            local rewardData = nil
            for k, v in pairs(activityData) do
                if v.type == currentObj.type then
                    XCLOG("CallBackData 37...."..json4lua_encode(CallBackData.pay_activity[tostring(v.id)]))
                    rewardData = CallBackData.pay_activity[tostring(v.id)] 
                    data = v
                end
            end
            XCLOG("CallBackData 37...."..json4lua_encode(data.rewards))
            local freeBuyTimes = 0
            if data ~= nil and data.rewards ~= nil then
                for k, v in ipairs(data.rewards) do
                    if tonumber(v.id) == 9998 then  -- 9998 宝箱数据id
                        table.insert(boxData, v)
                    elseif tonumber(v.id) == 9995 then  -- 9995 活动的限定数据
                        freeBuyTimes = v.freeTimes
                    end
                end
            end
            for i, v in ipairs(boxData) do 
                XCLOG("boxdata count.."..tostring(v.point))
                local isfind = false
                if rewardData ~= nil and rewardData.rewards ~= nil then
                    for key, value in ipairs(rewardData.rewards) do 
                        if v.point == value then
                            isfind = true
                            break
                        end 
                    end 
                    if isfind == false and rewardData.sum ~= nil and rewardData.sum >= v.point then
                        leftFreeCount = leftFreeCount + 1
                    end
                end
            end
            local freeBuyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&drawPackCount")
            if freeBuyTimes > freeBuyCount then
                leftFreeCount = leftFreeCount + freeBuyTimes - freeBuyCount
            end
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount

        elseif currentObj.type == "53" then  --博彩
            leftFreeCount = 0
            local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
            local rewardData = GetDataFromDataCenterByKey("UserArchive&&worldcup_activity")
            if rewardData ~= nil and rewardData ~= "" then
                local configData = nil
                for i, v in ipairs(activityData) do
                    if v.type == "53" then
                        configData = v.list
                    end
                end
                for k, v in pairs(rewardData) do --已投注的比赛
                    if tonumber(v.reward) == 0 then --未领奖
                        for i, value in ipairs(configData) do
                            XCLOG("value.result: "..tostring(json4lua_encode(value.result)))
                            if value.id == v.id and value.result ~= nil and value.result["1"] ~= nil then
                                XCLOG("same")
                                leftFreeCount = leftFreeCount + 1
                            end
                        end
                    end
                end
            end
            normalActivityTotalCount = normalActivityTotalCount + leftFreeCount

        elseif currentObj.type == "55" then  
            local configData = nil
            local serverTime = DataCenterGetServerTime()
            local activityConfigJson = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")                        
            local AllActivityConfigData = json4lua_decode(activityConfigJson)
            for i, currentData in ipairs(AllActivityConfigData) do        
                if currentData.type == "55" then
                    configData = currentData
                    XCLOG("ok in homewindow RefreshTotalActivityHintView type:55 configDataJson:" .. tostring(json4lua_encode(configData)))
                    break
                end
            end

            if currentUserLevel >= configData.rewards[1].OpenLevel then
                local activityID = tonumber(configData.id)
                local maxRewardCount = configData.rewards[1].MaxRewardCount
                local rewardCount = 0
                local lastRewardTime = 0
                local countDownData = nil

                local stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))            
                if stateData ~= nil and stateData ~= "" then 
                    rewardCount = stateData.rewardCount
                    lastRewardTime = stateData.lastRewardTime
                end

                local currentDayStartTimeStamp = getCurrentDayStartTimeStamp()
                XCLOG("homewindow lastRewardTime: "..tostring(lastRewardTime) .. " currentDayStartTimeStamp:" .. tostring(currentDayStartTimeStamp))
                if lastRewardTime < currentDayStartTimeStamp then
                    XCLOG("set rewardCount = 0, keep lastRewardTime unchanged.");
                    rewardCount = 0    
                end

                if countDownData == nil then
                    countDownData = {}
                end
                local timeCDActual = serverTime - lastRewardTime
                for i = 1, maxRewardCount do
                    local timeCDNeeded = configData.rewards[1].RewardCds[i]                    
                    if rewardCount < i then
                        countDownData[i] = math.max(0, (timeCDNeeded - timeCDActual))
                    else
                        countDownData[i] = 0
                    end
                end    
                
                local redPointNumber = 0
                if (rewardCount < maxRewardCount) and (countDownData[rewardCount+1] <= 0) then
                    redPointNumber = 1
                end
                normalActivityTotalCount = normalActivityTotalCount + redPointNumber
            end
        elseif currentObj.type == "8" then  
            local configData = nil
            local serverTime = DataCenterGetServerTime()
            local activityConfigJson = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")            
            local AllActivityConfigData = json4lua_decode(activityConfigJson)
            for i, currentData in ipairs(AllActivityConfigData) do        
                if currentData.type == "8" then
                    configData = currentData
                    break
                end
            end
            local redPointNumber = 0
            local activityID = tonumber(configData.id)
            local rewardConfigData = MarshalType8RewardConfigData(configData.rewards)
            local stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))
            
            for i = 1, 4 do                                        
                local itemNum = #(rewardConfigData[tostring(payKeys[i])])                    
                local tierData = nil
                if stateData ~= nil and stateData["rewards"] ~= nil and stateData["rewards"][tostring(payKeys[i])] ~= nil then
                    tierData = stateData["rewards"][tostring(payKeys[i])]
                end                                           
                for j = 1, itemNum do                                             
                    local currentRewardConfigData = rewardConfigData[tostring(payKeys[i])][j]                                                                                 
                    local d = 0
                    if tierData ~= nil and tierData.day ~= nil then
                        d = tierData.day
                    end   
                    local available = true                 
                    if tierData ~= nil and tierData.rewards ~= nil and ArrayContains(tierData.rewards, j) then
                        available = false
                    end                
                    if j <= d and available == true then
                        redPointNumber = redPointNumber + 1
                    end                                                          
                end                                                                        
            end    
            normalActivityTotalCount = normalActivityTotalCount + redPointNumber

        elseif currentObj.type == "56" then  
            local configData = nil
            local serverTime = DataCenterGetServerTime()
            local activityConfigJson = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")            
            local AllActivityConfigData = json4lua_decode(activityConfigJson)
            for i, currentData in ipairs(AllActivityConfigData) do        
                if currentData.type == "56" then
                    configData = currentData
                    break
                end
            end
            local redPointNumber = 0
            local activityID = tonumber(configData.id)                
            local rewardConfigData, progressConfigData = MarshalType56RewardConfigData(configData.rewards)
            local stateData = GetDataFromDataCenterByKey("UserArchive&&pay_activity&&" .. tostring(activityID))
            
            for day = 1, 7 do                                        
                XCLOG("ok in MessageLayer CheckAvailableReward... day:" .. tostring(day) .. "=====================")                    
                for index, rewardItemConfigData in ipairs(rewardConfigData[day]) do 
                    -- XCLOG("ok in CheckAvailableReward... rewardItemConfigData:" .. json4lua_encode(rewardItemConfigData))        
                    local rewardId = tostring(rewardItemConfigData.id)
                    local conditionId = tostring(rewardItemConfigData.condition)
                    local progressNeeded = rewardItemConfigData.count
                                            
                    if stateData ~= nil
                        and stateData["tasks"] ~= nil 
                        and stateData["tasks"][conditionId] ~= nil 
                        and stateData["tasks"][conditionId][rewardId] ~= nil then
                        local rewardStateData = stateData["tasks"][conditionId][rewardId]
                        if (rewardStateData.progress >= rewardItemConfigData.count) and (rewardStateData.reward == 0) then                
                            redPointNumber = redPointNumber + 1                            
                        end            
                    end        
                end                                        
            end    
            normalActivityTotalCount = normalActivityTotalCount + redPointNumber
        end
	end
	ChangeRedPointNumByViewId( TotalAcitivityHintViewId, normalActivityTotalCount )
end

function ArrayContains(array, value)    
    for i, v in ipairs(array) do
        if v == value then
            return true
        end
    end
    return false
end

function MarshalType56RewardConfigData(before)
    local rewardAfter = {}
    local progressAfter = {}
    local progressAfterIndex = 1
    local dayCursor = 1
    local perDayRewardItemIndices = {}
    for i = 1, 7 do
        perDayRewardItemIndices[i] = 1
        rewardAfter[i] = {}
    end

    for i, currentData in ipairs(before) do
        local rewardId = currentData.id
        if rewardId ~= nil then
            -- reward items
            dayCursor = currentData.day
            -- XCLOG("ok in MarshalRewardConfigData i:" .. i .. " rewardId:" .. tostring(rewardId) .. " dayCursor:" .. tostring(dayCursor))            
            -- XCLOG("ok in MarshalRewardConfigData perDayRewardItemIndices[dayCursor]:" .. tostring(perDayRewardItemIndices[dayCursor]))     
            rewardAfter[dayCursor][perDayRewardItemIndices[dayCursor]] = currentData
            perDayRewardItemIndices[dayCursor] = perDayRewardItemIndices[dayCursor] + 1
        else
            progressAfter[progressAfterIndex] = currentData
            progressAfterIndex = progressAfterIndex + 1
        end        
    end
    
    -- XCLOG("ok in MarshalRewardConfigData rewardAfter : " .. tostring(json4lua_encode(rewardAfter)))
    -- XCLOG("ok in MarshalRewardConfigData progressAfter : " .. tostring(json4lua_encode(progressAfter)))
	return rewardAfter, progressAfter
end

function MarshalType8RewardConfigData(before)
    local after = {}    
    local payKeyIndices = 1
    for i, currentData in ipairs(before) do        
        local pp = tostring(currentData.pay)
        if after[pp] == nil then
            after[pp] = {}
            payKeys[payKeyIndices] = pp
            payKeyIndices = payKeyIndices + 1
        end
        after[pp][tonumber(currentData.day)] = currentData        
    end

    -- for i, pay in ipairs(payKeys) do
    --     XCLOG("OK in ActivityRechargeTiers MarshalRewardConfigData pay:" .. tostring(pay))
    -- end
    XCLOG("ok in MarshalType8RewardConfigData after : " .. tostring(json4lua_encode(after)))
	return after 
end


function SetOpenServiceRedPointValue(is)
    local count = is:readInt()
    if count >= 0 then
        local severTime = DataCenterGetServerTime()
        for i,currentObj in ipairs(ActicityHintTable) do
            if currentObj.type == "999" then
                if severTime < tonumber(currentObj.endTime) then
                    ChangeRedPointNumByViewId(currentObj.hintViewId,count)
                else
                    ChangeRedPointNumByViewId(currentObj.hintViewId,0)
                end
            end
        end
    end
end

function CheckContinious7Avilable()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	XCLOG( "Newer json is " .. json )
	local newerInfo = json4lua_decode( json )

	if newerInfo["7"] ==1 then
		return false, 0
	else
        local endTime               = nil
		local createTimeJson        = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
        local createTime            = json4lua_decode(createTimeJson)
        XCLOG("createTime: " .. createTime)
        local currentDayTimeStamp   = getCustomizedDayStartTimeStampUTC8(createTime)
        local fiveClock             = currentDayTimeStamp + 5 * 3600
        if createTime < fiveClock then
            endTime                 = fiveClock + 6 * 24 * 3600
        else
            endTime                 = fiveClock + 7 * 24 * 3600
        end
        return true, endTime
	end
	
end





--显示新手 vip 1  tip
function ShowVipLevelTip(  )
	XCLOG( "Enter ShowVipLevelTip")
	if (ShowVipLevelFlag == true) then
		ShowVipLevelFlag = false
		ShowVipLevelUp(1)
	end
end



--  ***********************************
--  9游任务
--  ***********************************
UCVIPTAG = 1
UCVipRedRoundViewId = nil
function Conifig9YouButton()
	XCLOG("getChannel:"..CurChannel)
	if (CurChannel == CHANNEL_ANDROID_UC) and (IsShowUCVipTask == true) then
		buttonImage = "png/ui/windows/HomeWindow/UCVipIcon.png"
		local baseView = AddView(HomeWindow_ActivityButtonView , "base", ActivityButtonPosX, 0, 93, 95, true, false)
		AddButtonView(baseView , "tag", 0, 0, 93, 95, "on9YouButtonClicked", "", 10, nil, false, "", buttonImage, buttonImage, 0)
		UCVipRedRoundViewId = CreateRedPointView(baseView , 0 ,50 , 0)
		HomeWindow_ActivityButtonView:setSize(ActivityButtonPosX + 110 , 95)
	end
end		

function on9YouButtonClicked( self )
	if GuideStep < GUIDE_FINAL_STEP then
        return
    end
    local tag = self:getTag()
    ShowWindowByName("UCTaskWindow",true)
end

--计算小红点
function ComputingRedRound()
	UserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    local isGot1 = nil
    local isGot2 = nil
    local isGot3 = nil
    local isGot4 = nil
    local limitLevel1 = 0
    local limitLevel2 = 0
    local limitLevel3 = 0
    local limitLevel4 = 0
    if tonumber(IsUCVip) == UCVIPTAG then
        limitLevel1 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_fristlogin&&condition")
        if limitLevel1 > UserLevel then
            isGot1 = 1
        else
            isGot1 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristlogin")
            if isGot1 == nil then
                isGot1 = 0
            end
        end
        

        limitLevel2 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_dailylogin&&condition")
        if limitLevel2 > UserLevel then
            isGot2 = 1
        else
            isGot2 = GetDataFromDataCenterByKey("UserArchive&&daily_count&&uc_dailylogin")
            if isGot2 == nil then
                isGot2 = 0
            end
        end
        

        
        limitLevel3 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_fristpay&&condition")
        if limitLevel3 > UserLevel then
            isGot3 = 1
        else
            isGot3 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_fristpay")
            if isGot3 == nil then
                isGot3 = 0
            end
            local payNum = tonumber(DataCenterGetUserArchiveObjectString("UserArchive&&user_activity&&data&&firstpay&&coin"))
            XCLOG("payNum..."..payNum)
            if payNum > 0 and isGot3 == 0 then
                isGot3 = 0
            else
            	isGot3 = 1
            end
        end
        

        
        limitLevel4 = GetDataFromDataCenterByKey("activity_uc_vip&&uc_level&&condition")
        if limitLevel4 > UserLevel then
            isGot4 = 1
        else
            isGot4 = GetDataFromDataCenterByKey("UserArchive&&user_preference&&uc_level")
            if isGot4 == nil then
                isGot4 = 0
            end
        end
    else
        ChangeRedPointNumByViewId(UCVipRedRoundViewId, 0)
        return
    end
    local num = 0
    if isGot1 == 0 then
        num = num + 1
    end

    if isGot2 == 0 then
      	num = num + 1
    end

    if isGot3 == 0 then
        num = num + 1
    end

    if isGot4 == 0 then
    	num = num + 1
    end
    XCLOG("num....."..num)
    ChangeRedPointNumByViewId(UCVipRedRoundViewId, num)
end

--检查越南12岁提示按钮是否应该显示
function ShowTwelveYearButton()
	XCLOG( "Enter ShowTwelveYearButton")
	--如果在越南才显示
	if IsYNPlatformChannel() then
		--sendEvent( EVENT_SHOW_TWELVE_TIP_BUTTON, nil, "Header")
        ShowTwelveYearTipButton()
	end
end

function HideTwelveYearButton()
	XCLOG( "Enter HideTwelveYearButton")
	--如果在越南才需要调用隐藏
	if IsYNPlatformChannel() then
		-- sendEvent( EVENT_HIDE_TWELVE_TIP_BUTTON, nil, "Header")
        HideTwelveYearTipButton()
	end
end

function ShowTwelveYearInfo()
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    if IsYNPlatformChannel() and subChannelID ~= CHANNEL_ANDROID_IND_SMLEGEND then
        sendEvent( EVENT_SHOW_TWELVE_TIP_INFO, nil, "Header")
    end 
    OnTwelveYearTipButtonPressed()
end

function RefreshGambleConfigData()
    if IsShowWorldCupActivity() == true and CallBackData.pay_activity_config ~= nil and CallBackData.pay_activity_config ~= "" then
        local configDataJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
        local configData = json4lua_decode(configDataJson)
        local data = {}
        for k, v in pairs(configData) do
            if v.type == "53" then
                data = v.list
                break
            end
        end
        XCLOG("data 00 :"..tostring(json4lua_encode(data)))
        for i, v in ipairs(CallBackData.pay_activity_config[1].list) do 
            for key, value in ipairs(data) do
                if v.id == value.id then
                    XCLOG("same ")
                    data[key] = v
                end
            end
        end
        XCLOG("data 11 :"..tostring(json4lua_encode(data)))
        for k, v in pairs(configData) do
            if v.type == "53" then
                v.list = data
                break
            end
        end
        XCLOG("json4lua_encode(configData) "..tostring(json4lua_encode(configData)))
        DataCenterUpdateUserArchiveObject("UserArchive&&pay_activity_config", json4lua_encode(configData))
        sendEvent( EVENT_GAMBLE_DATA_CHANGE, nil , "ActivityGambleWindow")
    end
end

function ShowTwelveYearTipButton()
    HomeWindow_YNTwelveYearOldTipButton:setHide(false)
    HomeWindow_YNTwelveYearOldImage:setHide(false)
end

function HideTwelveYearTipButton()
	HomeWindow_YNTwelveYearOldTipButton:setHide(true)
    HomeWindow_YNTwelveYearOldImage:setHide(true)
end

function OnTwelveYearTipButtonPressed()
	ShowMessage( HomeWindow, "", nil, GetMultiLang( "ml_GeneralLang&&twelve_year_tip_yn" ), nil,nil, nil, nil,false )
end



