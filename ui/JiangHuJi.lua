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
local gameBuildTemporalIdentifier = 0

local mainStaticImages = {}
mainStaticImages.novelItemBg = "png/ui/windows/JiangHuJi/board.png"
mainStaticImages.checkTip = "png/ui/windows/JiangHuJi/stick_btn.png"
mainStaticImages.redDot = "png/ui/windows/JiangHuJi/reddot.png"
mainStaticImages.greenDot = "png/ui/windows/JiangHuJi/greendot.png"
mainStaticImages.arrowBtn = "png/ui/windows/JiangHuJi/arrow_btn.png"
mainStaticImages.bottomBar = "png/ui/windows/JiangHuJi/bottomBar.png"
mainStaticImages.upgradeBtnON = "png/ui/windows/JiangHuJi/upgrade_btn_on.png"
mainStaticImages.upgradeBtnOFF = "png/ui/windows/JiangHuJi/upgrade_btn_off.png"
mainStaticImages.itemSlotDock = "png/ui/windows/JiangHuJi/item_slot.png"
mainStaticImages.upArrow = "png/ui/windows/JiangHuJi/up_value_arrow.png"

mainStaticImages.silver = "png/item/resource/Yin_bi_01_small.png"
mainStaticImages.heroSoul = "png/item/resource/Wu_hun_01.png"
mainStaticImages.lingshouPoint = "png/item/resource/Ling_shou_jing_hua_01.png"
mainStaticImages.equip2Point = "png/item/resource/Bao_wu_jing_hua_01.png"
mainStaticImages.soul = "png/item/resource/Liang_shi_01_small.png"

mainStaticImages.whiteNumbers = {}
mainStaticImages.whiteNumbers[0] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/0.png"
mainStaticImages.whiteNumbers[1] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/1.png"
mainStaticImages.whiteNumbers[2] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/2.png"
mainStaticImages.whiteNumbers[3] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/3.png"
mainStaticImages.whiteNumbers[4] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/4.png"
mainStaticImages.whiteNumbers[5] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/5.png"
mainStaticImages.whiteNumbers[6] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/6.png"
mainStaticImages.whiteNumbers[7] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/7.png"
mainStaticImages.whiteNumbers[8] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/8.png"
mainStaticImages.whiteNumbers[9] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/9.png"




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
local currentZoneId = 0
local forceNoUpdateMainStateOnShow = false

-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- G group
-- S scroll

-- MainWindow_RightPart_

local mainState = nil
local currentOperatingNovelId = 0
local currentSelectedNovelId = 0
local currentSelectedAttrBaseOrAdvance = 0

local currentSelectedCurrentBaseLevelInfo = nil
local currentSelectedNextBaseLevelInfo = nil
local currentSelectedNextLevelUpdateAvailable = false

local currentSelectedCurrentAdvanceLevelInfo = nil
local currentSelectedNextAdvanceLevelInfo = nil

local UserItem = nil
local UserGem = nil


local novelListItems = {}
local materialListItems = {}
local materialList2Items = {}
local baseAttrListItems = {}
local advanceAttrListItems = {}


local VNovelView = nil
local VUpgradeView = nil
local VUpBaseView = nil
local VUpAdvanceView = nil

local IBackground = {}
local GMask = nil
local SNovelList = nil
local LBottomSlotCount = nil
local IBottomSlotBtnImg = nil
local BBottomSlotBtn = nil

local IBBLeftIndicator = nil
local IBBRightIndicator = nil

local SMaterialList = nil
local SMaterialList2 = nil

local SBaseAttrList = nil
local SAdvanceAttrList = nil

local IUpgradeButtonImg = nil
local BUpgradeButton = nil


local VBaseAttrLevelView = nil
local VAdvanceAttrLevelView = nil
local VBaseAttrLevelViewDigits = nil
local VAdvanceAttrLevelViewDigits = nil


local materialListMinimumOffsetX = 0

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
    if GetGameBuildTemporalIdentifier ~= nil then
        gameBuildTemporalIdentifier = GetGameBuildTemporalIdentifier()
    end

    thisGroup:addListener("NetWork")    
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    
    GeneralInitialization()
    LoadStaticConfig()
    InitLanguage()
    InitView()
    ImgResourceInit()
    AnimateOnShowInitialization()

    UpdateTimer = RegistTimerEvent(0, UpdateTimerFunction, "FT")
    EnableTimer(UpdateTimer)    
    currentZoneId = GetZoneId()
end

local serverTime = 0
function UpdateTimerFunction(ft)
    serverTime = DataCenterGetServerTime()
    RefreshAttrBillBoard(ft)
    RefreshMaterialListIndicators(ft)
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
            XCLOG("ok in msgid == EVENT_SET_PAYACTIVITY_TYPE r:" .. tostring(r))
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
            XCLOG("ok in onEvent .... chosenHeroId:" .. tostring(chosenHeroId))
            FillCurrentSelectedSlot(chosenHeroId)
        end  
    elseif msgid == EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT then
        if is:available() then
            local dataStr = is:readUTF8()
            XCLOG("ok in onEvent EVENT_FORTRESS_UPDATE_DAILY_HERO_BATTLE_COUNT .... dataStr:" .. dataStr)
            local data = json4lua_decode(dataStr)
            -- myInfo
            UpdateMyInfo(data[2])
            -- heroBattleCount
    		UpdateHeroBattleCountInfo(data[1])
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
    -- HideAreas()
    -- HideRedeemShop()
    -- HideBattleAffirmance()
    -- HideBattleHistory()
    -- HideMyMines()
    if VUpgradeView:isHide() then
        AnimationOnHide()
    else        
        HideUpgradeView()
    end
end

function ResumeBackgroundMusicWrapper()
    ResumeBackgroundMusic()
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local staticConfigCardNovel = nil
local staticConfigCardNovelLevel = nil
local staticConfigNovelMaxExtendLevel = 0
local staticConfigNovelExtendCost = 0

function LoadStaticConfig()
    if staticConfigCardNovel == nil then
        local configJsonString = DataCenterGetUserArchiveObjectString("card_novel")
        XCLOG("OK in JiangHuJi LoadStaticConfig .... card_novel str:" .. tostring(configJsonString))
        staticConfigCardNovel = TurnIntoSortedArray(json4lua_decode(configJsonString))

        configJsonString = DataCenterGetUserArchiveObjectString("card_novel_level")
        XCLOG("OK in JiangHuJi LoadStaticConfig .... card_novel_level str:" .. tostring(configJsonString))
        staticConfigCardNovelLevel = json4lua_decode(configJsonString)
    end
    -- in globalsetting
    staticConfigNovelMaxExtendLevel = tonumber(GetGlobalSettingsValueByKey("UserNovelMaxExtendLevel"))
    staticConfigNovelExtendCost = tonumber(GetGlobalSettingsValueByKey("UserNovelExtendCost"))
end

function TurnIntoSortedArray(obj)
    XCLOG("ok in TurnIntoSortedArray ... before:" .. tostring(json4lua_encode(obj)))
    local output = {}
    local index = 1
    for k, v in pairs(obj) do
        output[index] = v
        index = index + 1
    end
    table.sort(output, SortItemsByID)
    XCLOG("ok in TurnIntoSortedArray ... after:" .. tostring(json4lua_encode(output)))
    return output
end

function SortItemsByID(a, b)
    return a.id < b.id
end

local langText = {}

function InitLanguage()
    langText.main = {}
    langText.main.notEnoughSlots = "Không đủ giới hạn để kích hoạt."
    langText.main.alreadyReachMaxSlotsLimit = "Đã đạt giới hạn tối đa."
    langText.main.notEnoughCoin = "Không đủ KNB."
    langText.main.notEnoughMaterials = "Nguyên liệu thăng cấp không đủ."
    langText.main.consumeYuanBaoPrompt1 = "Tiêu "
    langText.main.consumeYuanBaoPrompt2 = " KNB mở khóa thêm "
    langText.main.consumeYuanBaoPrompt3 = " ô Giang Hồ Ký?"
    langText.main.OK = "OK"
    langText.main.Notyet = "Hủy"
    langText.main.lv = "Cấp"
    langText.main.upgradeSuccess = "Tăng Cấp Thành Công!"
    langText.main.upgradeFailed = "Tăng Cấp Thất Bại!"
    langText.main.upgradeBase = "Tăng Cấp Mặc Định"
    langText.main.upgradeAdvance = "Tăng Cấp Nâng Cao"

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

function InitView()
    LeftPartView    = MainWindow_LeftPart
    RightPartView   = MainWindow_RightPart

    VNovelView = MainWindow_RightPart_NovelView
    VUpgradeView = MainWindow_RightPart_UpgradeView
    VUpBaseView = MainWindow_RightPart_UpgradeView_Base
    VUpAdvanceView = MainWindow_RightPart_UpgradeView_Advance

    GMask = MainWindow_RightPart_Mask
    SNovelList = MainWindow_RightPart_NovelView_List
    LBottomSlotCount = MainWindow_RightPart_NovelView_BottomBar_Count    
    IBottomSlotBtnImg = MainWindow_RightPart_NovelView_BottomBar_AddImg
    BBottomSlotBtn = MainWindow_RightPart_NovelView_BottomBar_AddBtn

    IBBLeftIndicator = MainWindow_RightPart_UpgradeView_BottomBar_LeftIndicator
    IBBRightIndicator = MainWindow_RightPart_UpgradeView_BottomBar_RightIndicator

    SMaterialList =  MainWindow_RightPart_UpgradeView_BottomBar_List
    SMaterialList2 = MainWindow_RightPart_UpgradeView_BottomBar_List2
    IUpgradeButtonImg = MainWindow_RightPart_UpgradeView_BottomBar_UpgradeImg
    BUpgradeButton = MainWindow_RightPart_UpgradeView_BottomBar_UpgradeBtn
    
    VBaseAttrLevelView = MainWindow_RightPart_UpgradeView_Base_AttrView_Lv
    VAdvanceAttrLevelView = MainWindow_RightPart_UpgradeView_Advance_AttrView_Lv

    SBaseAttrList = MainWindow_RightPart_UpgradeView_Base_AttrView_Attr_List
    SAdvanceAttrList = MainWindow_RightPart_UpgradeView_Advance_AttrView_Attr_List
    -- MainWindow_RightPart_

    MainWindow_RightPart_UpgradeView_Title_Word:setColor(FONT_COLOR_YELLOW)    
    MainWindow_RightPart_UpgradeView_BottomBar_TitleWord:setColor(FONT_COLOR_YELLOW)

    -- SMaterialList:setRenderScale(0.5)
    VBaseAttrLevelViewDigits = Create2Digits(VBaseAttrLevelView, 100, -1, 29, 35, -5)
    VAdvanceAttrLevelViewDigits = Create2Digits(VAdvanceAttrLevelView, 100, -1, 29, 35, -5)
    
    VUpgradeView:setX(700)

    InitRulesPanel()
end

function ImgResourceInit()
    InitAllAttribType()
    for i = 0, 9 do
        thisGroup:RetainImage(mainStaticImages.whiteNumbers[i])
    end
    thisGroup:RetainImage(mainStaticImages.novelItemBg)
    thisGroup:RetainImage(mainStaticImages.checkTip)
    thisGroup:RetainImage(mainStaticImages.redDot)
    thisGroup:RetainImage(mainStaticImages.greenDot)
    thisGroup:RetainImage(mainStaticImages.arrowBtn)
    thisGroup:RetainImage(mainStaticImages.bottomBar)
    thisGroup:RetainImage(mainStaticImages.upgradeBtnON)
    thisGroup:RetainImage(mainStaticImages.upgradeBtnOFF)
    thisGroup:RetainImage(mainStaticImages.itemSlotDock)
    
    thisGroup:RetainImage(mainStaticImages.silver)
    thisGroup:RetainImage(mainStaticImages.heroSoul)
    thisGroup:RetainImage(mainStaticImages.lingshouPoint)
    thisGroup:RetainImage(mainStaticImages.equip2Point)
    thisGroup:RetainImage(mainStaticImages.soul)
end


function ShowMask()
    GMask:setHide(false)
end

function HideMask()
    GMask:setHide(true)
end


function GetMainState()
    -- "user_novel":
    -- {
        --     "1005":{"id":1005,"baseLevel":0,"advLevel":0,"isActived":1}
        -- }    
        -- if mainState == nil then
    mainState = GetDataFromDataCenterByKey("UserArchive&&user_novel")
    XCLOG("OK in JiangHuJi GetMainState start marshalling .... mainState:" .. tostring(json4lua_encode(mainState)))
    -- end
    if mainState == nil then
        mainState = {}
    end
    MarshalMainStateData()
    DataCenterUpdateUserArchiveObject("UserArchive&&user_novel", json4lua_encode(mainState));

    mainState.boughtNovelSlotNum = GetDataFromDataCenterByKey("UserArchive&&user_preference&&buyNovelSlot")    
    XCLOG("OK in JiangHuJi GetMainState end marshalling .... mainState:" .. tostring(json4lua_encode(mainState)))
    RefreshWindow()
end

function MarshalMainStateData()
    XCLOG("ok in MarshalMainStateData Before... mainState:" .. tostring(json4lua_encode(mainState)))
    for k, v in ipairs(staticConfigCardNovel) do
        local vid = tostring(v.id)
        XCLOG("ok in MarshalMainStateData id : " .. vid)
        if mainState[vid] == nil then
            local tmpValue = {}
            tmpValue["id"] = v.id
            tmpValue["baseLevel"] = 0
            tmpValue["advLevel"] = 0
            tmpValue["isActived"] = 0
            mainState[vid] = tmpValue
            XCLOG("ok in MarshalMainStateData Marshalling " .. vid .. " ... tmpValue is " .. tostring(json4lua_encode(tmpValue)))
        end
    end
    XCLOG("ok in MarshalMainStateData After... mainState:" .. tostring(json4lua_encode(mainState)))
end

function RefreshWindow()
    FillNovelItems()
end

function RefreshAttrBillBoard(ft)
    -- XCLOG("ok in RefreshAttrBillBoard...")
    local maxI = #novelListItems
    for i = 1, maxI do
        -- XCLOG("ok in RefreshAttrBillBoard...i:" .. tostring(i) .. " CD1:" .. tostring(novelListItems[i].attrBillboardCD1) )
        if novelListItems[i].attrLength > 430 then
            if novelListItems[i].attrBillboardCD1 > 0  then
                novelListItems[i].attrBillboardCD1 = novelListItems[i].attrBillboardCD1 - ft
            else
                local x = novelListItems[i].attrSlidingView:getX()
                if x < -(novelListItems[i].attrLength - 430) then
                    -- x = 0
                    if novelListItems[i].attrBillboardCD2 > 0 then
                        x = x + 2
                        novelListItems[i].attrBillboardCD2 = novelListItems[i].attrBillboardCD2 - ft
                    else
                        x = 2
                        novelListItems[i].attrBillboardCD1 = 3
                        novelListItems[i].attrBillboardCD2 = 3
                    end
                end
                x = x - 2
                novelListItems[i].attrSlidingView:setX(x)
            end
        end            
    end
end

function RefreshMaterialListIndicators()
    if SMaterialList:isHide() then
        return
    end
    if IBBLeftIndicator ~= nil and IBBRightIndicator ~= nil and gameBuildTemporalIdentifier >= 20210301 then
        if SMaterialList:scrollViewGetOffsetX() >= 0 then
            -- VerticalScrollViewIndicator_FadeOut(verticalScrollViewIndicatorUP.bv)
            IBBLeftIndicator:setHide(true)
        else
            IBBLeftIndicator:setHide(false)
            -- VerticalScrollViewIndicator_FadeIn(verticalScrollViewIndicatorUP.bv)
        end

        if SMaterialList:scrollViewGetOffsetX() <= materialListMinimumOffsetX then
            IBBRightIndicator:setHide(true)
            -- VerticalScrollViewIndicator_FadeOut(verticalScrollViewIndicatorDOWN.bv)
        else
            IBBRightIndicator:setHide(false)
            -- VerticalScrollViewIndicator_FadeIn(verticalScrollViewIndicatorDOWN.bv)
        end
    end
end

function FillNovelItems()
    XCLOG("ok in FillNovelItems... ")
    local itemGap = 3
    for i, v in ipairs(novelListItems) do
        v.bv:setHide(true)
    end

    local itemIndex = 1
    local activeCount = 0
    local oy = 0
    local delay = 0
    local YShift = 1000
    for i, v in ipairs(staticConfigCardNovel) do
        if v.isEnable == 1 then
            oy = (itemIndex - 1)*(99 + itemGap)
            if novelListItems[itemIndex] == nil then
                novelListItems[itemIndex] = CreateOneNovelItem(SNovelList, "0", oy)
                novelListItems[itemIndex].bv:setPositionTrans(0, oy + YShift, 0, oy, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.35, delay, "", "", "", 0)
                delay = delay + 0.1
            end
            local vid = tostring(v.id)
            local itemState = mainState[vid]
            activeCount = activeCount + itemState.isActived
            novelListItems[itemIndex].isActived = (itemState.isActived == 1)        
            novelListItems[itemIndex].novelId = v.id
            novelListItems[itemIndex].novelName = v.name
            novelListItems[itemIndex].nm:setText(v.name)
            novelListItems[itemIndex].chkImg:setHide(novelListItems[itemIndex].isActived == false)
            novelListItems[itemIndex].chkBtn:setTag(tostring(itemIndex))
            novelListItems[itemIndex].upgradeBtn:setTag(tostring(itemIndex))        
            novelListItems[itemIndex].bv:setHide(false)
            Set2Digits(novelListItems[itemIndex].lv, itemState.baseLevel, true)


            local baseLevelInfo = GetLevelInfo(vid, 0, itemState.baseLevel)
            for i = 1, 7 do
                novelListItems[itemIndex].attrItems[i].bv:setHide(true)
            end
            local actualLength = 0
            if baseLevelInfo ~= nil then                
                for i, v in ipairs(baseLevelInfo.baseAttrs) do            
                    local attrType = v[1]
                    if AllAttribType[attrType] == nil then
                        attrType = kBuffEffectTypeHP
                    end
                    local vString = GetAttribAllInfoWithoutType(attrType, v[2])
                    novelListItems[itemIndex].attrItems[i].bv:setHide(false)
                    novelListItems[itemIndex].attrItems[i].nm:setText(AllAttribType[attrType])
                    local nmWidth = getStringWidth("Default-16", 16, AllAttribType[attrType])
                    novelListItems[itemIndex].attrItems[i].val:setX(60 + nmWidth - 60 + 3)
                    if baseLevelInfo == nil then
                        novelListItems[itemIndex].attrItems[i].val:setText("+ 0, ")
                    else
                        novelListItems[itemIndex].attrItems[i].val:setText(vString .. ",")
                    end
                    actualLength = actualLength + 140
                end
            end
            -- for i = 1, 7 do            
            --     novelListItems[itemIndex].attrItems[i].bv:setHide(false)
            --     novelListItems[itemIndex].attrItems[i].nm:setText(tostring(i))
            --     novelListItems[itemIndex].attrItems[i].val:setText("+ 0")
            --     actualLength = actualLength + 110
            -- end
            novelListItems[itemIndex].attrLength = actualLength
            novelListItems[itemIndex].attrBillboardCD1 = 3
            novelListItems[itemIndex].attrBillboardCD2 = 3
            XCLOG("ok in FillNovelItems After... novelListItems[itemIndex].attrLength:" .. tostring(novelListItems[itemIndex].attrLength))
            itemIndex = itemIndex + 1
        end
    end
    mainState.activeCount = activeCount

    SNovelList:setSize(SNovelList:getWidth(), SNovelList:getHeight())
    -- SNovelList:scrollToTop()

    LBottomSlotCount:setText("Tối Đa " .. tostring(activeCount) .. "/" .. tostring(mainState.boughtNovelSlotNum + 1))
    local reachedMaxSlots = mainState.boughtNovelSlotNum > staticConfigNovelMaxExtendLevel
    IBottomSlotBtnImg:setHide(reachedMaxSlots)
    BBottomSlotBtn:setHide(reachedMaxSlots)
end

function CreateOneNovelItem(parentView, tag, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 640, 100, false, false)
    obj.bg = AddImageView(obj.bv, tag, 12, 1, 564, 99, false, false, false, mainStaticImages.novelItemBg, false)    

    obj.chkImg = AddImageView(obj.bv, tag, 32, 36, 35, 35, false, false, false, mainStaticImages.checkTip, false)    
    obj.chkBtn = AddButtonView(obj.bv, btnTag, 28, 20, 65, 65, "OnClickNovelCheckButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)

    obj.dot = AddImageView(obj.bv, tag, 5, 5,  29, 31, false, false, false, mainStaticImages.redDot)
    obj.dot:setHide(true)
    obj.nm = AddLabelView(obj.bv, tag, 225, 10, 200, 50, AlignCenter, "Default-24", 24, FONT_COLOR_YELLOW, false, "Name Here")
    -- attr
    obj.attrView = AddView(obj.bv, tag, 110, 65, 430, 20, true, false)
    obj.attrSlidingView = AddView(obj.attrView, tag, 0, 0, 430, 20, false, false)
    obj.attrItems = {}
    local xx = 0
    for i = 1, 7 do
        xx = (i - 1)*(140 + 10)
        obj.attrItems[i] = CreateOneAttrItem(obj.attrSlidingView, tostring(i), xx)
    end

    -- level
    obj.lv = Create2Digits(obj.bv, 503, 25, 20, 24, -5)

    -- upgrade
    obj.upgradeImg = AddImageView(obj.bv, tag, 580, 20,  51,  73, false, false, false, mainStaticImages.arrowBtn)    
    obj.upgradeBtnFXContainer = AddView(obj.bv, tag, 580, 20, 51, 73, false, false)
    obj.upgradeBtnFXContainer:setRenderScale(0.8)
    local tmpParticle = obj.upgradeBtnFXContainer:addControl( "ParticleView" );
    tmpParticle:setTag("ParticleView" .. tag)
    tmpParticle:setSize(51, 73)
    tmpParticle:setPosition(25, 32)    
    tmpParticle:setParticleAciton("UI_jiantou")
    tmpParticle:setParticleLoop(-1)
    tmpParticle:setHide(false)
    obj.upgradeBtnFX = tmpParticle
    obj.upgradeBtn = AddButtonView(obj.bv, tag, 580, 20, 51, 73, "OnClickNovelUpgradeButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
    return obj
end

function OnClickNovelCheckButton(btn)
    local novelItemIndex = tonumber(btn:getTag())
    if novelListItems[novelItemIndex].isActived == false then
        if mainState.activeCount >= (mainState.boughtNovelSlotNum + 1) then
            ShowFloatMessage(langText.main.notEnoughSlots, 2.0)
            return
        end
        local novelId = novelListItems[novelItemIndex].novelId
        XCLOG("ok in OnClickNovelCheckButton ..SendActiveNovelRequest...")
        SendActiveNovelRequest(novelId)
    else
        local novelId = novelListItems[novelItemIndex].novelId
        XCLOG("ok in OnClickNovelCheckButton ..SendDeactiveNovelRequest...")
        SendDeactiveNovelRequest(novelId)
    end
end

-- ["Card.activeNovel",[1005]],5]]
-- {"isActived":1}
function SendActiveNovelRequest(novelId)
    local requestData = {}
    requestData[1] = "Card.activeNovel"
    requestData[2] = {}
    requestData[2][1] = novelId
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("ok in SendActiveNovelRequest .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    currentOperatingNovelId = novelId
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendActiveNovelRequestCallBack", 1)    
end

function OnSendActiveNovelRequestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendActiveNovelRequestCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)

        local allUserNovelState = GetDataFromDataCenterByKey("UserArchive&&user_novel")
        if allUserNovelState == nil then
            allUserNovelState = {}
        end
        if allUserNovelState[tostring(currentOperatingNovelId)] == nil then
            local tmpValue = {}
            tmpValue["id"] = currentOperatingNovelId
            tmpValue["baseLevel"] = 0
            tmpValue["advLevel"] = 0
            tmpValue["isActived"] = data.isActived
            allUserNovelState[tostring(currentOperatingNovelId)]  = tmpValue
        else
            allUserNovelState[tostring(currentOperatingNovelId)].isActived = data.isActived
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_novel", json4lua_encode(allUserNovelState));
        GetMainState()
    else
        ShowErrorCodeMessage(ec)
    end
    currentOperatingNovelId = 0
    MainWindow:setEnable(true)
end

function SendDeactiveNovelRequest(novelId)
    local requestData = {}
    requestData[1] = "Card.disactiveNovel"
    requestData[2] = {}
    requestData[2][1] = novelId
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("ok in SendDeactiveNovelRequest .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    currentOperatingNovelId = novelId
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendDeactiveNovelRequestCallBack", 1)    
end

function OnSendDeactiveNovelRequestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendDeactiveNovelRequestCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)
        local allUserNovelState = GetDataFromDataCenterByKey("UserArchive&&user_novel")
        if allUserNovelState == nil then
            allUserNovelState = {}
        end
        if allUserNovelState[tostring(currentOperatingNovelId)] == nil then
            local tmpValue = {}
            tmpValue["id"] = currentOperatingNovelId
            tmpValue["baseLevel"] = 0
            tmpValue["advLevel"] = 0
            tmpValue["isActived"] = data.isActived
            allUserNovelState[tostring(currentOperatingNovelId)]  = tmpValue
        else
            allUserNovelState[tostring(currentOperatingNovelId)].isActived = data.isActived
        end
        DataCenterUpdateUserArchiveObject("UserArchive&&user_novel", json4lua_encode(allUserNovelState));
        GetMainState()
    else
        ShowErrorCodeMessage(ec)
    end
    currentOperatingNovelId = 0
    MainWindow:setEnable(true)
end

function OnClickNovelUpgradeButton(btn)
    local novelItemIndex = tonumber(btn:getTag())
    local novelId = novelListItems[novelItemIndex].novelId
    local novelName = novelListItems[novelItemIndex].novelName
    ShowUpgradeView(novelId, novelName)
end

function ShowUpgradeView(novelId, novelName)
    currentSelectedNovelId = novelId
    RefreshUpgradeLevelInfo(currentSelectedNovelId)
    RefreshUpgradeView(novelName)
    OnClickUpgradeSelectButton(MainWindow_RightPart_UpgradeView_Base_AttrView_BaseBtn)

    local OX = VNovelView:getX()
    local OY = VNovelView:getY()
    VUpgradeView:setHide(false)
    VNovelView:setPositionTrans(OX, OY, OX - 700, OY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.4, 0, "", "", "OnVNovelViewOutOfScreen", 0)
    VUpgradeView:setPositionTrans(OX + 700, OY, OX, OY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.4, 0, "", "", "", 0)
end

function RefreshUpgradeLevelInfo(novelId)    
    local novelIdString = tostring(novelId)
    currentSelectedCurrentBaseLevelInfo = GetLevelInfo(novelId, 0, mainState[novelIdString].baseLevel)
    currentSelectedNextBaseLevelInfo = GetLevelInfo(novelId, 0, mainState[novelIdString].baseLevel + 1)
    currentSelectedCurrentAdvanceLevelInfo = GetLevelInfo(novelId, 1, mainState[novelIdString].advLevel)
    currentSelectedNextAdvanceLevelInfo = GetLevelInfo(novelId, 1, mainState[novelIdString].advLevel + 1)
end

function HideUpgradeView()
    currentSelectedNovelId = 0
    currentSelectedCurrentBaseLevelInfo = nil
    currentSelectedNextBaseLevelInfo = nil
    currentSelectedCurrentAdvanceLevelInfo = nil
    currentSelectedNextAdvanceLevelInfo = nil
    currentSelectedAttrBaseOrAdvance = 0
    
    local OX = VUpgradeView:getX()
    local OY = VUpgradeView:getY()
    VNovelView:setHide(false)
    VNovelView:setPositionTrans(OX - 700, OY, OX, OY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.4, 0, "", "", "", 0)
    VUpgradeView:setPositionTrans(OX, OY, OX + 700, OY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.4, 0, "", "", "OnVUpgradeViewOutOfScreen", 0)
end

function OnVNovelViewOutOfScreen()
    VNovelView:setHide(true)
end

function OnVUpgradeViewOutOfScreen()
    VUpgradeView:setHide(true)
end

function RefreshUpgradeView(novelName)
    RefreshOwnedItemsInformation()    
    Set2Digits(VBaseAttrLevelViewDigits, mainState[tostring(currentSelectedNovelId)].baseLevel, true)
    Set2Digits(VAdvanceAttrLevelViewDigits, mainState[tostring(currentSelectedNovelId)].advLevel, true)
    if novelName ~= nil then
        MainWindow_RightPart_UpgradeView_Title_Word:setText(novelName)
    end

    if currentSelectedNextBaseLevelInfo == nil then
        FillAttrItemsMaxLevel(SBaseAttrList, baseAttrListItems, currentSelectedCurrentBaseLevelInfo.baseAttrs)
    else
        FillAttrItemsNotMaxLevel(SBaseAttrList, baseAttrListItems, currentSelectedNextBaseLevelInfo.baseAttrs)
    end

    if currentSelectedNextAdvanceLevelInfo == nil then
        FillAttrItemsMaxLevel(SAdvanceAttrList, advanceAttrListItems, currentSelectedCurrentAdvanceLevelInfo.baseAttrs, true)
    else
        FillAttrItemsNotMaxLevel(SAdvanceAttrList, advanceAttrListItems, currentSelectedNextAdvanceLevelInfo.baseAttrs, true)    
    end
end

function OnClickUpgradeSelectButton(btn)
    local tag = btn:getTag()
    if tag == "BaseBtn" then
        currentSelectedAttrBaseOrAdvance = 0
        MainWindow_RightPart_UpgradeView_BottomBar_TitleWord:setText(langText.main.upgradeBase)
        SetBaseUpgradeActive(true)
        SetAdvanceUpgradeActive(false)
        RefreshUpgradeMaterialView(currentSelectedNextBaseLevelInfo)        
    else
        currentSelectedAttrBaseOrAdvance = 1
        MainWindow_RightPart_UpgradeView_BottomBar_TitleWord:setText(langText.main.upgradeAdvance)
        SetBaseUpgradeActive(false)
        SetAdvanceUpgradeActive(true)
        RefreshUpgradeMaterialView(currentSelectedNextAdvanceLevelInfo)
    end    
end

function SetBaseUpgradeActive(sw)
    MainWindow_RightPart_UpgradeView_Base_TitleBg:setGrey(not sw)
    MainWindow_RightPart_UpgradeView_Base_TitleWord:setGrey(not sw)
    MainWindow_RightPart_UpgradeView_Base_AttrView_Bg:setGrey(not sw)
    local color = FONT_COLOR_TOOTH_WHITE     
    if sw == true then
        color = FONT_COLOR_YELLOW
    end
    MainWindow_RightPart_UpgradeView_Base_TitleWord:setColor(color)
end

function SetAdvanceUpgradeActive(sw)
    MainWindow_RightPart_UpgradeView_Advance_TitleBg:setGrey(not sw)
    MainWindow_RightPart_UpgradeView_Advance_TitleWord:setGrey(not sw)
    MainWindow_RightPart_UpgradeView_Advance_AttrView_Bg:setGrey(not sw)
    local color = FONT_COLOR_TOOTH_WHITE     
    if sw == true then
        color = FONT_COLOR_YELLOW
    end
    MainWindow_RightPart_UpgradeView_Advance_TitleWord:setColor(color)
end

function GetLevelInfo(novelId, baseOrAdvance, level)
    if level > 99 then
        level = 99
    end
    if level < 1 then
        return nil
    end
    -- p0 is sth like 1001000
    local p0 = novelId * 1000
    XCLOG("ok in GetLevelInfo .. p0 : " .. tostring(p0))
    -- p1 is sth like 11xx or 10xx
    local p1 = 1000 + (baseOrAdvance * 100) + level
    XCLOG("ok in GetLevelInfo .. p1 : " .. tostring(p1))
    -- nextLevelId is 1001000 + 11xx - 1000 = 10021xx - 1000 = 10011xx, or 1001000 + 10xx - 1000 = 10020xx - 1000 = 10010xx
    local nextLevelId = tostring(p0 + p1 - 1000)
    XCLOG("ok in GetLevelInfo .. nextLevelId : " .. tostring(nextLevelId))
    local nextLevelInfo = staticConfigCardNovelLevel[nextLevelId]
    XCLOG("ok in GetLevelInfo .. nextLevelInfo : " .. tostring(json4lua_encode(nextLevelInfo)))
    return nextLevelInfo
end

function RefreshUpgradeMaterialView(nextLevelInfo)
    local resourceNeeded = 999999999
    if nextLevelInfo ~= nil then
        resourceNeeded = nextLevelInfo.soul
        currentSelectedNextLevelUpdateAvailable = FillMaterialItems(nextLevelInfo)        
        if currentSelectedNextLevelUpdateAvailable == true then
            IUpgradeButtonImg:setImage(mainStaticImages.upgradeBtnON)
        else
            IUpgradeButtonImg:setImage(mainStaticImages.upgradeBtnOFF)
        end
        XCLOG("ok in RefreshUpgradeMaterialView ... res in player_info:" .. tostring(playerRes) .. " needs:" .. tostring(resourceNeeded))
        SMaterialList:setHide(false)
        SMaterialList2:setHide(false)
        IUpgradeButtonImg:setHide(false)
        BUpgradeButton:setHide(false)
        MainWindow_RightPart_UpgradeView_BottomBar_Chance:setHide(false)
        MainWindow_RightPart_UpgradeView_BottomBar_Chance:setText(tostring(nextLevelInfo.chance) .. "%")
        MainWindow_RightPart_UpgradeView_BottomBar_MaxLevel:setHide(true)
        IBBLeftIndicator:setHide(false)
        IBBRightIndicator:setHide(false)
    else
        SMaterialList:setHide(true)
        SMaterialList2:setHide(true)
        IUpgradeButtonImg:setHide(true)
        BUpgradeButton:setHide(true)
        MainWindow_RightPart_UpgradeView_BottomBar_Chance:setHide(true)
        MainWindow_RightPart_UpgradeView_BottomBar_MaxLevel:setHide(false)
        IBBLeftIndicator:setHide(true)
        IBBRightIndicator:setHide(true)
    end    
end

function RefreshOwnedItemsInformation()    
    local UserItemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    if UserItemJson ~= nil then
        UserItem = json4lua_decode(UserItemJson)
    end
    if UserItem == nil then
        UserItem = {}
    end
    
    local UserGemJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if UserGemJson ~= nil then
        UserGem = json4lua_decode(UserGemJson)
    end
    if UserGem == nil then
        UserGem = {}
    end
end

function GetItemCountByBaseID(baseId)
    local count = 0
    for key in pairs(UserItem) do
        -- XCLOG("key: " .. key)
        -- XCLOG("baseId: " .. baseId)
        if tonumber(UserItem[key].itemId) == tonumber(baseId) then
            count = count + UserItem[key].count
        end
    end
    return count
end

function GetPieceCountByBaseID(baseId)
    local count = 0
    for key in pairs(UserGem) do
        -- XCLOG("key: " .. key)
        -- XCLOG("baseId: " .. baseId)
        if tonumber(key) == tonumber(baseId) then
            count = count + UserGem[key].count
        end
    end
    return count
end

function FillMaterialItems(levelInfo)
    local materials = levelInfo.materials
    XCLOG("ok in FillMaterialItems... materials:" .. tostring(json4lua_encode(materials)))
    local itemGap = 20
    for i, v in ipairs(materialListItems) do
        v.bv:setHide(true)
    end

    local delay = 0.15
    local XShift = 640
    local itemIndex = 1
    local ox = 0
    local allMaterialsEnough = true
    for k, v in pairs(materials) do
        ox = (itemIndex - 1)*(120 + itemGap)
        if materialListItems[itemIndex] == nil then
            materialListItems[itemIndex] = CreateOneMaterialItem(SMaterialList, tostring(itemIndex), ox)
        end
        local itemId = v.id
        local itemNumNeeded = v.value
        local itemName = GetItemBaseInfoById(itemId, "name")
        local itemUrl = GetItemImageByID(itemId)
        local itemType = GetItemBaseInfoById(itemId, "type")
        local ownCount = GetPieceCountByBaseID(itemId)

        thisGroup:RetainImage(itemUrl)
        materialListItems[itemIndex].ox = ox
        materialListItems[itemIndex].item:setImage(itemUrl)
        materialListItems[itemIndex].nm:setText(itemName)
        materialListItems[itemIndex].num:setText(tostring(ownCount) .. "/" .. tostring(itemNumNeeded))
        materialListItems[itemIndex].bv:setHide(false)
        XCLOG("ok in FillMaterialItems... itemIndex:" .. tostring(itemIndex) .. " ownCount:" .. tostring(ownCount) .. " itemNumNeeded:" .. tostring(itemNumNeeded))
        XCLOG("ok in FillMaterialItems... allMaterialsEnough before:" .. tostring(allMaterialsEnough))
        local currentConditionSatisfied = (ownCount >= itemNumNeeded)
        if currentConditionSatisfied == true then
            materialListItems[itemIndex].num:setColor(FONT_COLOR_WHITE)
        else
            materialListItems[itemIndex].num:setColor(FONT_COLOR_RED)
        end
        allMaterialsEnough = allMaterialsEnough and currentConditionSatisfied
        XCLOG("ok in FillMaterialItems... allMaterialsEnough after:" .. tostring(allMaterialsEnough))

        materialListItems[itemIndex].bv:setPositionTrans(ox + XShift, 0, ox, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.3, delay, "", "", "", 0)
		delay = delay + 0.06

        itemIndex = itemIndex + 1
    end
    SMaterialList:setSize(SMaterialList:getWidth(), SMaterialList:getHeight())
    if gameBuildTemporalIdentifier >= 20210301 then
        materialListMinimumOffsetX = SMaterialList:getWidth() - SMaterialList:scrollViewGetBottomX()
    end
    local mat2 = {}    
    mat2[1] = {}
    mat2[1].type = "silver"
    mat2[1].value = levelInfo.silver
    mat2[2] = {}
    mat2[2].type = "heroSoul"
    mat2[2].value = levelInfo.heroSoul
    mat2[3] = {}
    mat2[3].type = "lingshouPoint"
    mat2[3].value = levelInfo.lingshouPoint
    mat2[4] = {}
    mat2[4].type = "equip2Point"
    mat2[4].value = levelInfo.equip2Point
    mat2[5] = {}
    mat2[5].type = "soul"
    mat2[5].value = levelInfo.soul

    for i, v in ipairs(materialList2Items) do
        v.bv:setHide(true)
    end
    itemGap = 5
    delay = 0.15
    XShift = 640
    itemIndex = 1
    ox = 0
    local playerInfo = GetDataFromDataCenterByKey("UserArchive&&player_info")
    for k, v in ipairs(mat2) do
        local itemNumNeeded = v.value
        if itemNumNeeded > 0 then
            ox = (itemIndex - 1)*(150 + itemGap)
            if materialList2Items[itemIndex] == nil then
                materialList2Items[itemIndex] = CreateOneMaterial2Item(SMaterialList2, tostring(itemIndex), ox)
            end
            local itemUrl = ""
            local ownCount = 0
            if v.type == "silver" then
                itemUrl = mainStaticImages.silver
                ownCount = playerInfo.silver
            else
                if v.type == "heroSoul" then
                    itemUrl = mainStaticImages.heroSoul
                    ownCount = playerInfo.heroSoul
                else 
                    if v.type == "lingshouPoint" then
                        itemUrl = mainStaticImages.lingshouPoint
                        ownCount = playerInfo.lingshouPoint
                    else 
                        if v.type == "equip2Point" then
                            itemUrl = mainStaticImages.equip2Point
                            ownCount = playerInfo.equip2Point
                        else 
                            if v.type == "soul" then
                                itemUrl = mainStaticImages.soul
                                ownCount = playerInfo.soul
                            end
                        end
                    end
                end
            end            
            
            local currentConditionSatisfied = (ownCount >= itemNumNeeded)
            allMaterialsEnough = allMaterialsEnough and currentConditionSatisfied
            thisGroup:RetainImage(itemUrl)
            materialList2Items[itemIndex].ox = ox
            materialList2Items[itemIndex].item:setImage(itemUrl)
            materialList2Items[itemIndex].num:setText(tostring(itemNumNeeded))
            if currentConditionSatisfied == true then
                materialList2Items[itemIndex].num:setColor(FONT_COLOR_WHITE)
            else
                materialList2Items[itemIndex].num:setColor(FONT_COLOR_RED)
            end
            materialList2Items[itemIndex].bv:setHide(false)
            materialList2Items[itemIndex].bv:setPositionTrans(ox + XShift, 0, ox, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, 0.3, delay, "", "", "", 0)
            delay = delay + 0.06

            itemIndex = itemIndex + 1
        end
    end
    SMaterialList2:setSize(SMaterialList2:getWidth(), SMaterialList2:getHeight())

    return allMaterialsEnough
end

function CreateOneMaterial2Item(parentView, tag, x)
    local obj = {}
    obj.bv = AddView(parentView, tag, x, 0, 150, 36, false, false)
    obj.item = AddImageView(obj.bv, "item", 0, 0,  36,  36, false, false, false, "", true)
    obj.num = AddLabelView(obj.bv, tag, 36, 0, 114, 36, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "Name Here")
    return obj
end

function CreateOneMaterialItem(parentView, tag, x)
    local obj = {}
    obj.bv = AddView(parentView, tag, x, 0, 98, 90, false, false)
    obj.dock = AddImageView(obj.bv, "item", 15, 58,  91,  36, false, false, false, mainStaticImages.itemSlotDock, true)
    obj.item = AddImageView(obj.bv, "item", 23, 0,  74,  74, false, false, false, "", true)
    obj.num = AddLabelView(obj.bv, tag, 85, 45, 30, 20, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    obj.nm = AddLabelView(obj.bv, tag, 0, 68, 120, 20, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    return obj
end

function OnClickUpgradeButton(btn)
    if currentSelectedNextLevelUpdateAvailable == true then
        SendNovelLevelUpRequest()
    else
        ShowFloatMessage(langText.main.notEnoughMaterials, 1.5)
    end
end

-- - 升级： Card.novelLevelUp  参数1:id， 参数2: 是否高级属性 1 -是， 0 - 否
function SendNovelLevelUpRequest()
    local requestData = {}
    requestData[1] = "Card.novelLevelUp"
    requestData[2] = {}
    requestData[2][1] = currentSelectedNovelId
    requestData[2][2] = currentSelectedAttrBaseOrAdvance
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("ok in SendNovelLevelUpRequest .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendNovelLevelUpRequestCallBack", 1)    
end

function OnSendNovelLevelUpRequestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendNovelLevelUpRequestCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)

        if data.levelUp > 0 then            
            local updateKey = "UserArchive&&user_novel&&" .. tostring(currentSelectedNovelId)
            if currentSelectedAttrBaseOrAdvance == 0 then
                updateKey = updateKey .. "&&baseLevel"
            else
                updateKey = updateKey .. "&&advLevel"
            end        

            local levelBefore = GetDataFromDataCenterByKey(updateKey)
            if levelBefore == nil then
                levelBefore = 0
            end
            local level = levelBefore + 1
            XCLOG("ok in OnSendNovelLevelUpRequestCallBack ..updateKey"..tostring(updateKey))
            XCLOG("ok in OnSendNovelLevelUpRequestCallBack ..level:"..tostring(json4lua_encode(level)))

            ShowFloatMessage(langText.main.upgradeSuccess, 3)
            DataCenterUpdateUserArchiveObject(updateKey, json4lua_encode(level))
            GetMainState()
            RefreshUpgradeLevelInfo(currentSelectedNovelId)
            RefreshUpgradeView()
            if currentSelectedAttrBaseOrAdvance == 0 then
                OnClickUpgradeSelectButton(MainWindow_RightPart_UpgradeView_Base_AttrView_BaseBtn)
            else
                OnClickUpgradeSelectButton(MainWindow_RightPart_UpgradeView_Advance_AttrView_AdvanceBtn)
            end
        else
            ShowFloatMessage(langText.main.upgradeFailed, 3)
            GetMainState()
            RefreshUpgradeLevelInfo(currentSelectedNovelId)
            RefreshUpgradeView()
            if currentSelectedAttrBaseOrAdvance == 0 then
                OnClickUpgradeSelectButton(MainWindow_RightPart_UpgradeView_Base_AttrView_BaseBtn)
            else
                OnClickUpgradeSelectButton(MainWindow_RightPart_UpgradeView_Advance_AttrView_AdvanceBtn)
            end
        end
    else
        ShowErrorCodeMessage(ec)
    end
    currentOperatingNovelId = 0
    MainWindow:setEnable(true)
end

function Create2Digits(parentView, x, y, w, h, gap)
    local digitsView = {}
    digitsView.dW = w
    digitsView.dH = h
    digitsView.dG = gap
    digitsView.bv = AddView(parentView, "", x, y, w + w + gap, h, false, false)
    digitsView.d1 = AddImageView(digitsView.bv, "", 0, 0,  w,  h, false, false, false, mainStaticImages.whiteNumbers[9])
    digitsView.d0 = AddImageView(digitsView.bv, "", w + gap, 0,  w,  h, false, false, false, mainStaticImages.whiteNumbers[9])
    return digitsView
end

function Set2Digits(digitsView, number, autoHideD1)
    if number > 99 then
        number = 99
    end
    if number < 0 then
        number = 0
    end
    local d1 = math.floor(number / 10)
    local d0 = number % 10
    digitsView.d1:setImage(mainStaticImages.whiteNumbers[d1])
    digitsView.d0:setImage(mainStaticImages.whiteNumbers[d0])
    if autoHideD1 == true and d1 == 0 then
        digitsView.d1:setHide(true)
        digitsView.d0:setX(((digitsView.dW + digitsView.dW + digitsView.dG) - digitsView.dW)/2)
    else
        digitsView.d1:setHide(false)
        digitsView.d0:setX(digitsView.dW + digitsView.dG)
    end
end

function OnClickAddSlotButton(btn)
    if (mainState.boughtNovelSlotNum + 1) > staticConfigNovelMaxExtendLevel then
        ShowFloatMessage(langText.main.alreadyReachMaxSlotsLimit, 2.0)
        return
    end

    local yuanBaoNeeded = (mainState.boughtNovelSlotNum + 1) * staticConfigNovelExtendCost
    ShowMessage(MainWindow, "", nil, langText.main.consumeYuanBaoPrompt1 .. tostring(yuanBaoNeeded) .. langText.main.consumeYuanBaoPrompt2 .. "1" .. langText.main.consumeYuanBaoPrompt3, langText.main.OK, langText.main.Notyet, OnClickOKWhenAddingSlot, nil, true, "")
end

function OnClickOKWhenAddingSlot()
    local yuanBaoNeeded = (mainState.boughtNovelSlotNum + 1) * staticConfigNovelExtendCost
    local playerCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    if yuanBaoNeeded > playerCoin then
        ShowFloatMessage(langText.main.notEnoughCoin, 2.0)
        return
    end
    SendBuyNovelSlotRequest()
end

function SendBuyNovelSlotRequest()
    local requestData = {}
    requestData[1] = "Card.buyNovelSlot"
    -- requestData[2] = {}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG("ok in SendBuyNovelSlotRequest .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnSendBuyNovelSlotRequestCallBack", 1)    
end

function OnSendBuyNovelSlotRequestCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnSendBuyNovelSlotRequestCallBack dataJson:" .. tostring(dataJson))     
        -- {"buyNovelSlot":1}
        local data = json4lua_decode(dataJson)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&buyNovelSlot", json4lua_encode(data.buyNovelSlot))
        mainState.boughtNovelSlotNum = data.buyNovelSlot

        -- LBottomSlotCount:setScaleTrans(1.0, 1.5, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0.0, "", "", "OnSlotCountScaleDone", 0)
    	-- baseview:setPositionTrans(sx, sy, X - 60 * es, Y - 30 * es, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEOUT, 0.3, 0.0, "", "", "OnHPShowShakeDone", index, kBattleMainIUGroupID)	

        RefreshWindow()
    else
        ShowErrorCodeMessage(ec)
    end
    currentOperatingNovelId = 0
    MainWindow:setEnable(true)
end

function OnSlotCountScaleDone(ft, count, ud)
    LBottomSlotCount:setScaleTrans(1.5, 1.0, ANCHOR_CENTER, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.2, 0.0, "", "", "", 0)
end

function FillAttrItemsNotMaxLevel(parentScrollView, attrItemList, attrArray, isAdvAttr)
    XCLOG("ok in FillAttrItemsNotMaxLevel... attrArray:" .. tostring(json4lua_encode(attrArray)) .. " isAdvAttr:" .. tostring(isAdvAttr))

    local itemWidth = 230
    local itemHeight = 20
    local parentScrollViewMaxHeight = 240
    local itemGap = 12
    local YShift = 300
    for i, v in ipairs(attrItemList) do
        v.bv:setHide(true)
        v.bv:setY(YShift)
    end

    local attrNum = #attrArray
    -- level in the first row
    attrNum = attrNum + 1 
    local heightNeeded = attrNum * itemHeight + ((attrNum - 1) * itemGap)
    if heightNeeded < parentScrollViewMaxHeight then
        local newY = (parentScrollViewMaxHeight - heightNeeded) / 2
        parentScrollView:setY(newY)
        parentScrollView:setSize(parentScrollView:getWidth(), heightNeeded)
    else
        parentScrollView:setY(0)
        parentScrollView:setSize(parentScrollView:getWidth(), parentScrollViewMaxHeight)
    end

    local novelState = mainState[tostring(currentSelectedNovelId)]
    local baseLevel = novelState.baseLevel
    local advLevel = novelState.advLevel
    local itemIndex = 1
    local oy = 0
    if attrItemList[itemIndex] == nil then
        oy = 0
        attrItemList[itemIndex] = CreateOneLevelUpAttrItem(parentScrollView, tostring(itemIndex), oy)
    end
    attrItemList[itemIndex].oy = oy
    attrItemList[itemIndex].bv:setHide(false)
    attrItemList[itemIndex].bv:setY(0)
    attrItemList[itemIndex].nm:setText(langText.main.lv)
    if isAdvAttr == true then
        attrItemList[itemIndex].before:setText(tostring(advLevel))
        attrItemList[itemIndex].after:setText(tostring(advLevel + 1))
    else
        attrItemList[itemIndex].before:setText(tostring(baseLevel))
        attrItemList[itemIndex].after:setText(tostring(baseLevel + 1))
    end
    -- attrItemList[itemIndex].before:setHide(true)
    -- attrItemList[itemIndex].arrow:setHide(true)
    itemIndex = itemIndex + 1

    
    local delay = 0.2
    if isAdvAttr == true then
        delay = 0.3
    end
    for i, v in ipairs(attrArray) do
        oy = (itemIndex - 1)*(itemHeight + itemGap)
        if attrItemList[itemIndex] == nil then
            attrItemList[itemIndex] = CreateOneLevelUpAttrItem(parentScrollView, tostring(itemIndex), oy)
        end
        attrItemList[itemIndex].oy = oy
        attrItemList[itemIndex].bv:setHide(false)
        attrItemList[itemIndex].bv:setPositionTrans(0, oy + YShift, 0, oy, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, delay, "", "", "", 0)
		delay = delay + 0.1
        
        local attrType = v[1]
        if AllAttribType[attrType] == nil then
            attrType = kBuffEffectTypeHP
        end
        local vString = GetAttribAllInfoWithoutType(attrType, v[2])
        XCLOG("ok in FillAttrItemsNotMaxLevel i:".. tostring(i) .. " currentSelectedCurrentBaseLevelInfo:" .. tostring(json4lua_encode(currentSelectedCurrentBaseLevelInfo)))
        attrItemList[itemIndex].nm:setText(AllAttribType[attrType])
        if isAdvAttr == true then
            if currentSelectedCurrentAdvanceLevelInfo == nil or currentSelectedCurrentAdvanceLevelInfo.baseAttrs[i] == nil then
                attrItemList[itemIndex].before:setText("-")
            else
                local vStringBefore = GetAttribAllInfoWithoutType(attrType, currentSelectedCurrentAdvanceLevelInfo.baseAttrs[i][2])
                attrItemList[itemIndex].before:setText(vStringBefore)
            end
            -- attrItemList[itemIndex].after:setText("+ " .. tostring(v[2]))
            attrItemList[itemIndex].after:setText(vString)
        else
            if currentSelectedCurrentBaseLevelInfo == nil or currentSelectedCurrentBaseLevelInfo.baseAttrs[i] == nil then
                attrItemList[itemIndex].before:setText("-")
            else
                local vStringBefore = GetAttribAllInfoWithoutType(attrType, currentSelectedCurrentBaseLevelInfo.baseAttrs[i][2])
                attrItemList[itemIndex].before:setText(vStringBefore)
            end
            -- 
            attrItemList[itemIndex].after:setText(vString)
        end
        attrItemList[itemIndex].before:setHide(false)
        attrItemList[itemIndex].arrow:setHide(false)

        itemIndex = itemIndex + 1
    end
    parentScrollView:setSize(parentScrollView:getWidth(), parentScrollView:getHeight())
end

function FillAttrItemsMaxLevel(parentScrollView, attrItemList, attrArray, isAdvAttr)
    XCLOG("ok in FillAttrItemsMaxLevel... attrArray:" .. tostring(json4lua_encode(attrArray)))

    local itemWidth = 230
    local itemHeight = 20
    local parentScrollViewMaxHeight = 240
    local itemGap = 12
    local YShift = 300
    for i, v in ipairs(attrItemList) do
        v.bv:setHide(true)
        v.bv:setY(YShift)
    end


    local attrNum = #attrArray

    local heightNeeded = attrNum * itemHeight + ((attrNum - 1) * itemGap)
    if heightNeeded < parentScrollViewMaxHeight then
        local newY = (parentScrollViewMaxHeight - heightNeeded) / 2
        parentScrollView:setY(newY)
        parentScrollView:setSize(parentScrollView:getWidth(), heightNeeded)
    else
        parentScrollView:setY(0)
        parentScrollView:setSize(parentScrollView:getWidth(), parentScrollViewMaxHeight)
    end

    local novelState = mainState[tostring(currentSelectedNovelId)]
    local baseLevel = novelState.baseLevel
    local advLevel = novelState.advLevel
    local itemIndex = 1
    local oy = 0
    
    local delay = 0.2
    if isAdvAttr == true then
        delay = 0.3
    end
    for i, v in ipairs(attrArray) do
        oy = (itemIndex - 1)*(itemHeight + itemGap)
        if attrItemList[itemIndex] == nil then
            attrItemList[itemIndex] = CreateOneLevelUpAttrItem(parentScrollView, tostring(itemIndex), oy)
        end
        attrItemList[itemIndex].oy = oy
        attrItemList[itemIndex].bv:setHide(false)
        attrItemList[itemIndex].bv:setPositionTrans(0, oy + YShift, 0, oy, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEIN, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.3, delay, "", "", "", 0)
		delay = delay + 0.1
        
        local attrType = v[1]
        if AllAttribType[attrType] == nil then
            attrType = kBuffEffectTypeHP
        end
        local vString = GetAttribAllInfoWithoutType(attrType, v[2])

        attrItemList[itemIndex].nm:setText(AllAttribType[attrType])
        -- attrItemList[itemIndex].after:setText("+ " .. tostring(v[2]))
        attrItemList[itemIndex].after:setText(vString)
        attrItemList[itemIndex].arrow:setHide(true)
        attrItemList[itemIndex].before:setHide(true)
        itemIndex = itemIndex + 1
    end
    parentScrollView:setSize(parentScrollView:getWidth(), parentScrollView:getHeight())
end

function CreateOneLevelUpAttrItem(parentView, tag, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 230, 20, false, false)
    obj.nm = AddLabelView(obj.bv, tag, 0, 0, 40, 20, AlignLeft, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    obj.before = AddLabelView(obj.bv, tag, 40+4, 0, 70, 20, AlignRight, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    obj.arrow = AddImageView(obj.bv, "item", 40+4+70+4, 0,  38,  20, false, false, false, mainStaticImages.upArrow, true)
    obj.after = AddLabelView(obj.bv, tag, 40+4+70+4+38+4, 0, 70, 20, AlignLeft, "Default-16", 16, FONT_COLOR_YELLOW, false, "Name Here")
    return obj
end

function CreateOneAttrItem(parentView, tag, x)
    local obj = {}
    obj.bv = AddView(parentView, tag, x, 0, 140, 20, false, false)
    obj.nm = AddLabelView(obj.bv, tag, 0, 0, 60, 20, AlignLeft, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    obj.val = AddLabelView(obj.bv, tag, 60, 0, 80, 20, AlignLeft, "Default-16", 16, FONT_COLOR_WHITE, false, "Name Here")
    return obj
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
    -- LRulesTitle:setText(GetMultiLang("ml_FactionCopyWindow&&ruleTitle"))
    -- local txt = ""
    -- for i, v in ipairs(langText.rules) do
    --     txt = txt .. v .. "\n\n"
    -- end
    -- XCLOG("ok in InitRulesPanel.. txt:".. tostring(txt))    
    -- RRulesText:rtClear()
    -- local rtHeight = RRulesText:getHeight()
    -- RRulesText:rtAppendText(txt, "Default-24", "24", FONT_COLOR_TOOTH_WHITE)
    -- RRulesText:setSize(RRulesText:getWidth(), rtHeight)
    -- RRulesText:rtReline()
end     


-- 升级： Card.novelLevelUp  参数1:id， 参数2: 是否高级属性 1 -是， 0 - 否

-- 装备江湖记  Card.activeNovel  参数1: id

-- 卸载江湖记  Card.disactiveNovel  参数1: id

-- 解锁卡槽  Card.buyNovelSlot

-- loadUser 返回 user_novel 字段 江湖记状态

-- user_preference.buyNovelSlot 已解锁的槽位， 不包含免费
    -- "user_preference":{"buyNovelSlot":0}

-- "player_info":
-- {
--     "level":70,"xp":1201230,"energy":200,"energyCheckTime":1614218842,
--     "silver":39422278,"coin":407187,"soul":28684002,
--     "heroSoul":53011,"equip2Point":13000,"lingshouPoint":0,"title":1,
--     "arenaCount":0,"vipPoint":325240,"battlePoint":50736,"maxBattlePoint":364468,
--     "bagLevel":7,"cardBoxLevel":18,"currLeader":111,"monthCardTime":0,
--     "customName":"C\u00e1m Heo","createTime":1570245358,"lastLogin":1613717249,
--     "hashKey":"goil7fv"
-- }