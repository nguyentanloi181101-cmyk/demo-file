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

local attackMainCDEndTimeStamp = 0

local mainStaticImages = {}
mainStaticImages.mineIcon = {}
mainStaticImages.mineIcon[1] = "png/ui/windows/Fortress/cu_diem/icon/diamond.png"
mainStaticImages.mineIcon[2] = "png/ui/windows/Fortress/cu_diem/icon/gold.png"
mainStaticImages.mineIcon[3] = "png/ui/windows/Fortress/cu_diem/icon/silver.png"
mainStaticImages.mineIcon[4] = "png/ui/windows/Fortress/cu_diem/icon/copper.png"

mainStaticImages.areaBg = {}
mainStaticImages.areaBg[1] = "png/ui/windows/Fortress/backgrounds/thien_ngoai.png"
mainStaticImages.areaBg[2] = "png/ui/windows/Fortress/backgrounds/truong_bach.png"
mainStaticImages.areaBg[3] = "png/ui/windows/Fortress/backgrounds/lam_du.png"
mainStaticImages.areaBg[4] = "png/ui/windows/Fortress/backgrounds/sa_mac.png"
mainStaticImages.areaBg[5] = "png/ui/windows/Fortress/backgrounds/nhan_mon.png"

mainStaticImages.mineral = "png/ui/windows/Fortress/footer_menu/mineral.png"
mainStaticImages.discard = "png/ui/windows/Fortress/info/discard.png"

mainStaticImages.history = {}
mainStaticImages.history.replay = "png/arena/history/backplay.png"
mainStaticImages.history.bg = {}
mainStaticImages.history.bg[0] = "png/arena/history/bg_lose.png"
mainStaticImages.history.bg[1] = "png/arena/history/bg_win.png"
mainStaticImages.history.challenge = {}
mainStaticImages.history.challenge[0] = "png/arena/history/challenge_lose.png"
mainStaticImages.history.challenge[1] = "png/arena/history/challenge_win.png"
mainStaticImages.history.defense = {}
mainStaticImages.history.defense[0] = "png/arena/history/defense_lose.png"
mainStaticImages.history.defense[1] = "png/arena/history/defense_win.png"
mainStaticImages.history.lvBg = "png/arena/history/lv.png"





-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
LeftPartView        = nil
RightPartView       = nil
LeftPartPositionX   = nil
RightPartPositionX  = nil
ActivityID          = nil
ActivityConfigData  = nil
HasRendered         = false
ParticleFXView      = nil
PotViewTable        = {}
DelayId             = nil
HammerCount         = 0
BuyHammerCount      = 0
PlayerCoin          = 0
ChoosePos           = 0
BreakPos            = {}
HasGotData          = false
Mod1                = 0
Mod2                = 0
BuyCount            = 0
GotId               = nil
GotCount            = 0

FONT_TYPE = "Default-22"
FONT_SIZE = 22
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

function mod(a, b)
    return a - (math.floor(a/b)*b)
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local testCount = 0
local testLastRewardTime = 0
local inLoadAdsCDTime = false
local currentZoneId = 0
local forceNoUpdateMainStateOnShow = false

-- *************************************************
-- UI Group General Functions
-- *************************************************
local UpdateTimer = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
    MainWindow:setEnable(true)
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    AnimationOnShow()

    if forceNoUpdateMainStateOnShow == false then
        GetMainState()
    end
    forceNoUpdateMainStateOnShow = false
end

function onHide()
    ClearWindow()
end

function onLoad()    
    thisGroup:addListener("NetWork")    
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    thisGroup:addListenerMsgRange(EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT, EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT)
    GeneralInitialization()
    LoadStaticConfig()
    InitLanguage()
    InitView()
    ImgResourceInit()
    AnimateOnShowInitialization()
    UpdateTimer = RegistTimerEvent(1, UpdateTimerFunction, nil)
    EnableTimer(UpdateTimer)    
    currentZoneId = GetZoneId()
end

local serverTime = 0
function UpdateTimerFunction()
    serverTime = DataCenterGetServerTime()
    RefreshMineListTime()
    RefreshTakenMineListTime()
    RefreshCurrentMineOutputMineralsCount()
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()    
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then
        if is:available() then
            local r = is:readUTF8()
            ActivityID = r
            --XCLOG("ok in msgid == EVENT_SET_PAYACTIVITY_TYPE r:" .. tostring(r))
        end
    elseif msgid == EVENT_GAME_LOG_OUT then
        HasRendered = false
        HasGotData  = false
    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_SEND_HEROID then
        if is:available() then
            local chosenHeroId = is:readUTF8()
            --XCLOG("ok in onEvent .... chosenHeroId:" .. tostring(chosenHeroId))
            FillCurrentSelectedSlot(chosenHeroId)
        end  
    elseif msgid == EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT then
        if is:available() then
            local dataStr = is:readUTF8()
            --XCLOG("ok in onEvent EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT .... dataStr:" .. dataStr)
            local data = json4lua_decode(dataStr)

            -- myInfo
            UpdateMyInfo(data[2])
            -- heroBattleCount
    		UpdateHeroBattleCountInfo(data[1])
            -- update attack CD
            attackMainCDEndTimeStamp = data[3]

            HideBattleAffirmance()
            CheckTeamMemberAvailability()
        end 
    end
end

function ClearWindow()
    -- thisGroup:ReleaseAllDynamicImage()
    cancelViewAnimation(DelayId)    
end

function AnimateOnShowInitialization()
	LeftPartPositionX = LeftPartView:getX()
	RightPartPositionX = RightPartView:getX()
	
	local LeftPositionXOnHide = 0 - sw
	local RightPositionXOnHide = sw
	LeftPartView:setX( LeftPositionXOnHide )
	RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()    
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnShowTweenComplete", 0)
end

function AnimationOnHide()
	LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
	RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnShowTweenComplete()    
end

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end



function OnResetCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then
        BreakPos            = {0,0,0,0,0,0,0,0,0,0,0,0}
        RefreshPotStatus()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnGotoRecharge(self)
    ShowWindowByName("RechargeWindow",true)
end

function OnGoBackButtonPressed(self)
    HideAreas()
    HideRedeemShop()
    HideBattleAffirmance()
    HideBattleHistory()
    HideMyMines()
    AnimationOnHide()
end

function ResumeBackgroundMusicWrapper()
    ResumeBackgroundMusic()
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local staticConfig = nil
local mineralsCount = 0
local mainState = nil
local heroBattleCount = {}
local rewardData = nil
local currentAreaId = 0
local currentAreaMineInfo = nil
local currentSelectedMineData = nil
local currentSelectedMineRivalData = nil

local dailyHeroBattleCountLimit = 0
local dailyHeroBuyBattleCountLimit = 0
local maxTakenMineNum = 0
local dailyHeroBuyBattleCountFactorA = 0
local dailyHeroBuyBattleCountFactorB = 0

function LoadStaticConfig()
    if staticConfig == nil then
        local configJsonString = DataCenterGetUserArchiveObjectString("UserArchive&&mine_battle_config")
        --XCLOG("OK in FortressMain LoadStaticConfig .... str:" .. tostring(configJsonString))
        staticConfig = json4lua_decode(configJsonString)   
        local tmpData = TurnIntoSortedArray(staticConfig.mapConfig)
        staticConfig.mapConfig = tmpData
    end

    -- in globalsetting
    dailyHeroBattleCountLimit = tonumber(GetGlobalSettingsValueByKey("MineBattleDailyHeroBattleCount"))
    dailyHeroBuyBattleCountLimit = tonumber(GetGlobalSettingsValueByKey("MineBattleDailyBuyHeroBattleCount"))
    maxTakenMineNum = 3
    dailyHeroBuyBattleCountFactorA = tonumber(GetGlobalSettingsValueByKey("MineBattleBuyHeroBattleCountPriceMod1"))
    dailyHeroBuyBattleCountFactorB = tonumber(GetGlobalSettingsValueByKey("MineBattleBuyHeroBattleCountPriceMod2"))
end

function TurnIntoSortedArray(obj)
    --XCLOG("ok in TurnIntoSortedArray ... before:" .. tostring(json4lua_encode(obj)))
    local output = {}
    local index = 1
    for k, v in pairs(obj) do
        output[index] = v
        index = index + 1
    end
    table.sort(output, SortItemsByID)
    --XCLOG("ok in TurnIntoSortedArray ... after:" .. tostring(json4lua_encode(output)))
    return output
end

function SortItemsByID(a, b)
    return a.id < b.id
end

local langText = {}

function InitLanguage()
    langText.main = {}
    langText.main.timeLeft = "Còn"
    langText.main.hour = "giờ"
    langText.main.minute = "phút"
    langText.main.second = "giây"
    langText.main.timeBefore = "trước"
    langText.main.vacant = "Chưa chiếm lĩnh"
    langText.main.taken = "Đã chiếm"
    langText.main.resourceOutputSpeed = "Tài nguyên"
    langText.main.resourceOutputCurrent = "Khai thác"
    langText.main.reachDailyHeroBattleCountLimit = "Võ hiệp này đã hết số lượt ra trận mỗi ngày."
    langText.main.reachDailyHeroBattleCountLimit2 = "Có võ hiệp trong đội đã hết số lượt ra trận mỗi ngày."

    -- langText.main.attackCoolingDownInProgress = "Đại hiệp đã từ bỏ mỏ, cần nghỉ ngơi 2 phút để chuẩn bị"
    -- langText.main.attackCoolingDownInProgress = "Cần nghỉ ngơi 1 phút để chuẩn bị"
    langText.main.attackCoolingDownInProgress = "Nghỉ ngơi còn xx giây!"

    langText.main.heroIsGuardingAnotherMine = "Võ hiệp đang chiếm lĩnh mỏ khác."
    langText.main.mineHasBeenTakenByYou = "Không thể tấn công cứ điểm của bản thân."
    langText.main.areYouSureToDiscard = "Hủy chiếm cứ điểm này?"
    langText.main.redeem = "Đổi"
    langText.main.redeemItemCount = "Số lượng"
    langText.main.redeemItemCost = "Tài nguyên"
    langText.main.areYouSureToRedeem = "Xác nhận đổi?"
    langText.main.notEnoughMinerals = "Không đủ tài nguyên."
    langText.main.cannotTakeMoreMines = "Đã chiếm 3 mỏ."
    langText.main.doYouWantToBuyOneMoreBattleTime = "Dùng $$$1 KNB chiến thêm một trận không?"
    langText.main.doYouWantToBuyOneMoreBattleTimeA = "Dùng "
    langText.main.doYouWantToBuyOneMoreBattleTimeB = " KNB chiến thêm một trận không?"
    langText.main.buy = "Mua"
    langText.main.select = "Đổi"
    langText.main.notEnoughCoins = "Không đủ KNB."
    langText.main.noHeroSelected = "Cần chọn ít nhất 1 võ hiệp."
    langText.main.areaUnavailable = "Server $$$1-$$$2 mới được vào."
    langText.main.areaUnavailableA = "Server "
    langText.main.areaUnavailableB = " mới được vào."

    langText.redeemShop = {}
    langText.redeemShop.redeemCount = "Số lượng"
    langText.redeemShop.redeemCost = "Tài nguyên"
    langText.redeemShop.redeemTimesleft = "Còn"
    langText.redeemShop.redeemTimesOut = "Đã hết lượt đổi."
    
    langText.myMines = {}
    langText.myMines.abandon = "Từ bỏ"   

    langText.history = {}
    langText.history.areYouSureToReplay = "Xem lại trận đấu?"

    langText.rules = {}
    langText.rules[1] = "1. Chiếm mỏ thành công sẽ nhận được điểm \"Tài nguyên\", dùng để đổi vật phẩm."
    langText.rules[2] = "2. Người chơi được chiếm tối đa 3 cứ điểm cùng lúc, mỗi cứ điểm có thể khai thác tối đa 8h."
    langText.rules[3] = "3. Cứ điểm có thể bị người chơi khác chiếm đóng, nếu bị chiếm sẽ nhận lại 80% điểm."
    langText.rules[4] = "4. Võ hiệp ra trận tối đa 4 lần (2 lần đầu miễn phí, 2 lần sau mất phí), qua ngày 5h sáng làm mới số lần ra trận."
    langText.rules[5] = "5. Mỗi Kênh gồm các cứ điểm chia thành 4 cấp: Kim cương, vàng, bạc đồng."

end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- G group
-- MainWindow_RightPart_

local IBackground = {}
local VMineView = nil
local SMineList = nil
local LCurrentResource = nil
local LOwnedResource = nil
local GMask = nil
local VBattleAffirmance = nil

local VRulesView = nil
local LRulesTitle = nil
local RRulesText = nil

local VInfoBoard = nil

local VAreaTitle = nil
local LAreaTitleName = nil
local AreaTitlePositionX = 0
local AreaTitlePositionY = 0

local mineItems = {}

local InfoBoardX = 0
local InfoBoardY = 0

function InitView()
    LeftPartView    = MainWindow_LeftPart
    RightPartView   = MainWindow_RightPart       

    IBackground[0] = MainWindow_Bg0
    IBackground[1] = MainWindow_Bg1
    VMineView = MainWindow_RightPart_MineView
    SMineList = MainWindow_RightPart_MineView_List
    LCurrentResource = MainWindow_RightPart_MineView_InfoBoard_CurrentResource
    LOwnedResource = MainWindow_RightPart_MineView_RedeemShop_mineCount
    GMask = MainWindow_RightPart_Mask
    VBattleAffirmance = MainWindow_RightPart_Affirmance
    VInfoBoard = MainWindow_RightPart_MineView_InfoBoard
    InfoBoardX = VInfoBoard:getX()
    InfoBoardY = VInfoBoard:getY()

    VAreaTitle = MainWindow_RightPart_MineView_AreaTitle
    LAreaTitleName = MainWindow_RightPart_MineView_AreaTitle_Name

    VRulesView = MainWindow_RightPart_RulesView
    LRulesTitle = MainWindow_RightPart_RulesView_Title
    RRulesText = MainWindow_RightPart_RulesView_Text

    AreaTitlePositionX = VAreaTitle:getX()
    AreaTitlePositionY = VAreaTitle:getY()
    VAreaTitle:setPosition(AreaTitlePositionX, AreaTitlePositionY - 200)
    LAreaTitleName:setColor(FONT_COLOR_TOOTH_WHITE)

    MainWindow_RightPart_MineView_InfoBoard_Bg:setAlpha(188)

    InitRedeemView()
    InitAreasView()
    InitMyMinesView()
    InitBattleHistoryView()
    InitBattleAffirmanceView()

    InitRulesPanel()
end

function ImgResourceInit()
    local maxI = #(mainStaticImages.mineIcon)
    for i = 1, maxI do
        thisGroup:RetainImage(mainStaticImages.mineIcon[i])
    end
    maxI = #(mainStaticImages.areaBg)
    for i = 1, maxI do
        thisGroup:RetainImage(mainStaticImages.areaBg[i])
    end

    InitRedeemImgResource()
    InitAreasImgResource()
    InitMyMinesImgResource()
    InitBattleHistoryImgResource()
    InitBattleAffirmanceImgResource()
end

function ShowInfoBoard()
    VInfoBoard:setPositionTrans(InfoBoardX, InfoBoardY + 100, InfoBoardX, InfoBoardY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.66, 0.66, "", "", "", 0)
end

function HideInfoBoard()
    VInfoBoard:setPositionTrans(InfoBoardX, InfoBoardY, InfoBoardX, InfoBoardY + 100, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.66, 0.33, "", "", "", 0)
end

function ShowMask()
    GMask:setHide(false)
end

function HideMask()
    GMask:setHide(true)
end

local currentAreaName = ""
function ChangeAreaTitle(name)
    if currentAreaName ~= name then
        currentAreaName = tostring(name)
        if VAreaTitle:getY() == AreaTitlePositionY then
            VAreaTitle:setPositionTrans(AreaTitlePositionX, AreaTitlePositionY, AreaTitlePositionX, AreaTitlePositionY - 200, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.66, 0.66, "", "", "OnAreaTitleSlideOutDone", 0)        
        else
            OnAreaTitleSlideOutDone()
        end            
    end
end

function OnAreaTitleSlideOutDone()
    LAreaTitleName:setText(currentAreaName)
    VAreaTitle:setPositionTrans(AreaTitlePositionX, AreaTitlePositionY - 200, AreaTitlePositionX, AreaTitlePositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.66, 0.66, "", "", "", 0)
end

function GetMainState()
    local requestData = {}
    requestData[1] = "MineBattle.getMyMineInfo"
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("ok in GetMainState .."..tostring(requestDataJsonStr))
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetMainStateCallBack", 1) 
end

function OnGetMainStateCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnGetMainStateCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
        -- {
        --     "currentMap":4,"
        --     heroBattleCount":{"35093":[1,0],"35094":[2,0],"35097":[1,0],"35168":[1,0],"35274":[1,0],"35275":[1,0],"35277":[1,0],"35278":[2,0]},
        --     "myInfo":[],
        --     "rewardData":[]
        -- }
        attackMainCDEndTimeStamp = data.attackEndTime
        currentAreaId = data.currentMap
        UpdateRedeemCount(data.rewardData)
        UpdateMyInfo(data.myInfo)
        UpdateHeroBattleCountInfo(data.heroBattleCount)
        UpdateMineralsCount(data.point)
        RefreshWindow()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshWindow()
    FillAreaItems()
    if currentAreaId == 0 then
        ShowAreas(true)
    else
        GetAreaData(currentAreaId, false)
    end
    FillRedeemItems()
end

function UpdateAreaAndMineData(areaId, mines)    
    currentAreaId = tonumber(areaId)
    currentAreaMineInfo = SortMinesData(mines)    
    FillMineItems()
    TransiteAreaBackground(staticConfig.mapConfig[currentAreaId].bg)
    ChangeAreaTitle(staticConfig.mapConfig[currentAreaId].mapName)
end

local currentAreaBackgroundID = 0
local currentAreaBackgroundPointer = 0
function TransiteAreaBackground(srcId)
    if currentAreaBackgroundID ~= srcId and srcId >= 1 and srcId <= #(mainStaticImages.areaBg) then
        currentAreaBackgroundID = srcId
        if currentAreaBackgroundPointer == 0 then
            IBackground[1]:setImage(mainStaticImages.areaBg[srcId])
            IBackground[1]:setHide(false)
            IBackground[0]:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 2.0, 0.5, "", "", "IBackground0FadeOutDone", 0)
            currentAreaBackgroundPointer = 1
        else
            IBackground[0]:setImage(mainStaticImages.areaBg[srcId])
            IBackground[0]:setAlpha(0)
            IBackground[0]:setHide(false)
            IBackground[0]:setAlphaTrans(0, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 2.0, 0.5, "", "", "IBackground0FadeInDone", 0)
            currentAreaBackgroundPointer = 0
        end
    end
end

function IBackground0FadeOutDone()
    IBackground[0]:setHide(true)
end

function IBackground0FadeInDone()
    IBackground[1]:setHide(true)
end

function SortMinesData(src)
    local diamond = {}
    local diamondIndex = 1
    local silver = {}
    local silverIndex = 1
    local copper = {}
    local copperIndex = 1
    local iron = {}
    local ironIndex = 1

    for k, v in pairs(src) do
        local mineConfig = staticConfig.mineConfig[v.id]
        local mineInfo = staticConfig.levelConfig[tostring(mineConfig.levelId)]
        -- "1":{"id":1,"maxDuration":28800,"outputPoint":10,"type":1},
        --XCLOG("ok in SortMinesData .. mineInfo.type:" .. tostring(mineInfo.type))
        v.mineType = mineInfo.type
        v.maxDuration = mineInfo.maxDuration
        v.endTime = v.startTime + v.maxDuration
        if mineInfo.type == 1 then
            diamond[diamondIndex] = v
            diamondIndex = diamondIndex + 1
        elseif mineInfo.type == 2 then
            silver[silverIndex] = v
            silverIndex = silverIndex + 1
        elseif mineInfo.type == 3 then
            copper[copperIndex] = v
            copperIndex = copperIndex + 1
        elseif mineInfo.type == 4 then
            iron[ironIndex] = v
            ironIndex = ironIndex + 1
        end
    end
    diamond = TurnIntoSortedArray(diamond)
    silver = TurnIntoSortedArray(silver)
    copper = TurnIntoSortedArray(copper)
    iron = TurnIntoSortedArray(iron)
    local output = {}
    local index = 1
    for i, v in ipairs(diamond) do
        output[index] = v
        index = index + 1
    end
    for i, v in ipairs(silver) do
        output[index] = v
        index = index + 1
    end
    for i, v in ipairs(copper) do
        output[index] = v
        index = index + 1
    end
    for i, v in ipairs(iron) do
        output[index] = v
        index = index + 1
    end

    return output
end

function FillMineItems()
    --XCLOG("ok in FillMineItems... ")
    -- 300 x 105
    local itemGapX = 5
    local itemGapY = 20
    local X = {}
    X[0] = 30
    X[1] = X[0] + 300 + itemGapX

    local mineItemsNum = #(mineItems)
    for i = 1, mineItemsNum do
        mineItems[i].bv:setHide(true)
    end

    local itemIndex = 1
    --XCLOG("ok in FillMineItems... currentArea Mine number:" .. tostring(#(currentAreaMineInfo)))
    for i, v in ipairs(currentAreaMineInfo) do
        local vid = tostring(v.id)
        v.timeLabel = nil
        if mineItems[itemIndex] == nil then
            local x = X[(itemIndex - 1) % 2]
            local y = math.floor((itemIndex - 1)/2) * (105 + itemGapY) + 20
            mineItems[itemIndex] = CreateOneMineItem(SMineList, "0", x, y)
        end
        -- --XCLOG("ok in FillMineItems... v.id:" .. vid)
        -- --XCLOG("ok in FillMineItems... v.mineType:" .. v.mineType)
        mineItems[itemIndex].bv:setHide(false)
        mineItems[itemIndex].bg:setImage(mainStaticImages.mineIcon[v.mineType])
        mineItems[itemIndex].btn:setTag(vid)
        if v.ownerId == "0" or v.ownerId == 0 then
            mineItems[itemIndex].name:setHide(true)
            mineItems[itemIndex].info:setHide(true)
            mineItems[itemIndex].vacant:setHide(false)
        else
            mineItems[itemIndex].name:setText(tostring(v.name))
            local timeLeft = v.endTime - serverTime
            if timeLeft < 0 then
                timeLeft = 0
            end
            mineItems[itemIndex].info:setText(langText.main.timeLeft .. " " .. FormatDuration(timeLeft))
            v.timeLabel = mineItems[itemIndex].info
            mineItems[itemIndex].name:setHide(false)
            mineItems[itemIndex].info:setHide(false)
            mineItems[itemIndex].vacant:setHide(true)
        end
        itemIndex = itemIndex + 1
    end

    SMineList:setSize(SMineList:getWidth(), SMineList:getHeight())
    SMineList:scrollToTop()    
end

function CreateOneMineItem(parentView, tag, x, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, x, y, 300, 105, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 300, 105, false, false, false, mainStaticImages.mineIcon[2], false)    
    
    obj.btn = AddButtonView(obj.bv, tag, 35, 20, 200, 60, "OnClickMineButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
    obj.name = AddLabelView(obj.bv, tag, 90, 12, 150, 50, AlignCenter, "Default-18", 18, FONT_COLOR_YELLOW, false, "mineName")
    obj.info = AddLabelView(obj.bv, tag, 90, 43, 150, 50, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, "mineInfo")
    obj.vacant = AddLabelView(obj.bv, tag, 90, 25, 150, 50, AlignCenter, "Default-16", 16, FONT_COLOR_GREEN, false, langText.main.vacant)
    
    obj.name:setTouchEnable(0)
    obj.info:setTouchEnable(0)
    obj.vacant:setTouchEnable(0)
    return obj
end

function OnClickMineButton(btn)
    local mineId = btn:getTag()    
    --XCLOG("ok in OnClickMineButton .." .. tostring(mineId))
    if AlreadyTaken(mineId) == true then
        ShowFloatMessage(langText.main.mineHasBeenTakenByYou, 2.0)
        return
    end
    GetMineData(mineId)
end

function AlreadyTaken(mineId)
    local num = #(mainState)
    for i = 1, num do
        if mainState[i] ~= nil and mainState[i].id ~= nil and mainState[i].id == mineId then
            return true
        end
    end
    return false
end

function GetMineData(mineId)
    local requestData = {}
    requestData[1] = "MineBattle.getMineDetail"
    requestData[2] = {}
    requestData[2][1] = tonumber(mineId)
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("ok in GetMineData .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetMineDataCallBack", 1)    
end

function OnGetMineDataCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnGetMineDataCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)
        currentSelectedMineData = data.mine
        currentSelectedMineRivalData = data.user_card
        UpdateMyInfo(data.myInfo)
        ShowBattleAffirmance()
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshMineListTime()
    if currentAreaMineInfo == nil then
        return
    end

    for i, v in ipairs(currentAreaMineInfo) do
        if v.timeLabel ~= nil then
            local timeLeft = v.endTime - serverTime
            if timeLeft < 0 then
                GetAreaData(currentAreaId, false)
                return
            end            
            v.timeLabel:setText(langText.main.timeLeft .. " " .. FormatDuration(timeLeft))
        end
    end
end

function OnClickRuleButton()
    ShowRules()
end

function OnClickCloseRules()
    HideRules()
end

function ShowRules()
    ShowMask()
    VRulesView:setHide(false)
end

function HideRules()
    HideMask()
    VRulesView:setHide(true)
end

function InitRulesPanel()
    LRulesTitle:setText(GetMultiLang("ml_FactionCopyWindow&&ruleTitle"))
    local txt = ""
    for i, v in ipairs(langText.rules) do
        txt = txt .. v .. "\n\n"
    end
    --XCLOG("ok in InitRulesPanel.. txt:".. tostring(txt))    
    RRulesText:rtClear()
    local rtHeight = RRulesText:getHeight()
    RRulesText:rtAppendText(txt, "Default-24", "24", FONT_COLOR_TOOTH_WHITE)
    RRulesText:setSize(RRulesText:getWidth(), rtHeight)
    RRulesText:rtReline()
end



-- ["MineBattle.getMyMineInfo"],4]
-- {
--     "currentMap":9,
--     "heroBattleCount":{"35093":[2,0],"35094":[2,0],"35097":[2,0],"35098":[1,0],"35101":[2,0],"35102":[2,0],"35105":[1,0],"35106":[1,0],"35109":[1,0],"35154":[2,0],"35155":[2,0],"35156":[2,0],"35157":[1,0],"35158":[2,0],"35160":[2,0],"35164":[1,0],"35166":[1,0],"35168":[2,0],"35272":[2,0],"35274":[1,0],"35275":[2,0],"35277":[2,0],"35278":[2,0],"35292":[1,0]},
--     "myInfo":[],
--     "point":3600,
--     "rewardData":{"1":1}
-- }

-- data:
-- {
--     "myInfo":[],
--     "currentMap":4,
--     "mines":
--     {
--         "140":{"zone":1,"ownerId":0,"id":140,"startTime":0},"134":{"zone":1,"ownerId":0,"id":134,"startTime":0},
--         "125":{"zone":1,"ownerId":0,"id":125,"startTime":0},"132":{"zone":1,"ownerId":0,"id":132,"startTime":0},
--         "127":{"zone":1,"ownerId":0,"id":127,"startTime":0},"131":{"zone":1,"ownerId":0,"id":131,"startTime":0},
--         "129":{"zone":1,"ownerId":0,"id":129,"startTime":0},"139":{"zone":1,"ownerId":0,"id":139,"startTime":0},
--         "135":{"zone":1,"ownerId":0,"id":135,"startTime":0},"136":{"zone":1,"ownerId":0,"id":136,"startTime":0},
--         "133":{"zone":1,"ownerId":0,"id":133,"startTime":0},"137":{"zone":1,"ownerId":0,"id":137,"startTime":0},
--         "130":{"zone":1,"ownerId":0,"id":130,"startTime":0},"126":{"zone":1,"ownerId":0,"id":126,"startTime":0},
--         "138":{"zone":1,"ownerId":0,"id":138,"startTime":0},"128":{"zone":1,"ownerId":0,"id":128,"startTime":0}
--     }
-- }


-- "mine_battle_config":
-- {
--     "activityId":1,"startTime":1577836800,"endTime":1609459200,
--     "levelConfig":
--     {
--         "1":{"id":1,"maxDuration":28800,"outputPoint":10,"type":1},
--         "2":{"id":2,"maxDuration":28800,"outputPoint":5,"type":2},
--         "3":{"id":3,"maxDuration":28800,"outputPoint":3,"type":3},
--         "4":{"id":4,"maxDuration":28800,"outputPoint":1,"type":4}
--     },
--     "mapConfig":
--     {
--         "1":{"id":1,"crossZone":1,"bg":1,"startZone":1,"endZone":100,              "mapName":"XXXXXXXX", "hot":1},
--         "2":{"id":2,"crossZone":1,"bg":1,"startZone":101,"endZone":200},
--         "3":{"id":3,"crossZone":1,"bg":1,"startZone":1,"endZone":200},
--         "4":{"id":4,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "5":{"id":5,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "6":{"id":6,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "7":{"id":7,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "8":{"id":8,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "9":{"id":9,"crossZone":0,"bg":1,"startZone":0,"endZone":0},
--         "10":{"id":10,"crossZone":0,"bg":1,"startZone":0,"endZone":0}
--     },
--     "mineConfig":
--     {
--         "101":{"id":101,"levelId":1,"mapId":1},"102":{"id":102,"levelId":1,"mapId":2},"103":{"id":103,"levelId":1,"mapId":2},
--         "104":{"id":104,"levelId":1,"mapId":3},"105":{"id":105,"levelId":1,"mapId":3},"106":{"id":106,"levelId":1,"mapId":4},
--         "107":{"id":107,"levelId":1,"mapId":4},"108":{"id":108,"levelId":1,"mapId":4},"109":{"id":109,"levelId":2,"mapId":1},
--         "110":{"id":110,"levelId":2,"mapId":2},"111":{"id":111,"levelId":2,"mapId":2},"112":{"id":112,"levelId":2,"mapId":3},
--         "113":{"id":113,"levelId":2,"mapId":3},"114":{"id":114,"levelId":2,"mapId":4},"115":{"id":115,"levelId":2,"mapId":4},
--         "116":{"id":116,"levelId":2,"mapId":4},"117":{"id":117,"levelId":3,"mapId":1},"118":{"id":118,"levelId":3,"mapId":2},
--         "119":{"id":119,"levelId":3,"mapId":2},"120":{"id":120,"levelId":3,"mapId":3},"121":{"id":121,"levelId":3,"mapId":3},
--         "122":{"id":122,"levelId":3,"mapId":4},"123":{"id":123,"levelId":3,"mapId":4},"124":{"id":124,"levelId":3,"mapId":4},
--         "125":{"id":125,"levelId":4,"mapId":1},"126":{"id":126,"levelId":4,"mapId":2},"127":{"id":127,"levelId":4,"mapId":2},
--         "128":{"id":128,"levelId":4,"mapId":3},"129":{"id":129,"levelId":4,"mapId":3},"130":{"id":130,"levelId":4,"mapId":4},
--         "131":{"id":131,"levelId":4,"mapId":4},"132":{"id":132,"levelId":4,"mapId":4},"133":{"id":133,"levelId":4,"mapId":1},
--         "134":{"id":134,"levelId":4,"mapId":2},"135":{"id":135,"levelId":4,"mapId":2},"136":{"id":136,"levelId":4,"mapId":3},
--         "137":{"id":137,"levelId":4,"mapId":3},"138":{"id":138,"levelId":4,"mapId":4},"139":{"id":139,"levelId":4,"mapId":4},
--         "140":{"id":140,"levelId":4,"mapId":4},"141":{"id":141,"levelId":5,"mapId":1},"142":{"id":142,"levelId":5,"mapId":2},
--         "143":{"id":143,"levelId":5,"mapId":2},"144":{"id":144,"levelId":5,"mapId":3},"145":{"id":145,"levelId":5,"mapId":3},
--         "146":{"id":146,"levelId":5,"mapId":4},"147":{"id":147,"levelId":5,"mapId":4},"148":{"id":148,"levelId":5,"mapId":4},
--         "149":{"id":149,"levelId":6,"mapId":1},"150":{"id":150,"levelId":6,"mapId":2},"151":{"id":151,"levelId":6,"mapId":2},
--         "152":{"id":152,"levelId":6,"mapId":3},"153":{"id":153,"levelId":6,"mapId":3},"154":{"id":154,"levelId":6,"mapId":4},
--         "155":{"id":155,"levelId":6,"mapId":4},"156":{"id":156,"levelId":6,"mapId":4},"157":{"id":157,"levelId":7,"mapId":1},
--         "158":{"id":158,"levelId":7,"mapId":2},"159":{"id":159,"levelId":7,"mapId":2},"160":{"id":160,"levelId":7,"mapId":3},
--         "161":{"id":161,"levelId":7,"mapId":3},"162":{"id":162,"levelId":7,"mapId":4},"163":{"id":163,"levelId":7,"mapId":4},
--         "164":{"id":164,"levelId":7,"mapId":4},"165":{"id":165,"levelId":8,"mapId":1},"166":{"id":166,"levelId":8,"mapId":2},
--         "167":{"id":167,"levelId":8,"mapId":2},"168":{"id":168,"levelId":8,"mapId":3},"169":{"id":169,"levelId":8,"mapId":3},
--         "170":{"id":170,"levelId":8,"mapId":4},"171":{"id":171,"levelId":8,"mapId":4},"172":{"id":172,"levelId":8,"mapId":4},
--         "173":{"id":173,"levelId":9,"mapId":1},"174":{"id":174,"levelId":9,"mapId":2},"175":{"id":175,"levelId":9,"mapId":2},
--         "176":{"id":176,"levelId":9,"mapId":3},"177":{"id":177,"levelId":9,"mapId":3},"178":{"id":178,"levelId":9,"mapId":4},
--         "179":{"id":179,"levelId":9,"mapId":4},"180":{"id":180,"levelId":9,"mapId":4},"181":{"id":181,"levelId":10,"mapId":1},
--         "182":{"id":182,"levelId":10,"mapId":2},"183":{"id":183,"levelId":10,"mapId":2},"184":{"id":184,"levelId":10,"mapId":3},
--         "185":{"id":185,"levelId":10,"mapId":3},"186":{"id":186,"levelId":10,"mapId":4},"187":{"id":187,"levelId":10,"mapId":4},
--         "188":{"id":188,"levelId":10,"mapId":4}
--     },
--     "rewardConfig":
--     {
--         "1":{"id":1,"itemId":11,"itemCount":100,"cost":1000,"exchangeCount":10, ... added "doneCount":1 },
--         "2":{"id":2,"itemId":21,"itemCount":100,"cost":2000,"exchangeCount":5}
--     }
-- }
        