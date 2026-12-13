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
-- ************************************************************************************************************************************

LoseBattleFlag	= false 

CurChannel		= "" 
ImproveHeroId   = nil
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
    XCLOG("ok in MessageLayer ... OnShow...")
end

function onHide()
    XCLOG("ok in MessageLayer ... OnHide...")
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
	thisGroup:setHide(true)
    thisGroup:addListener("NetWork")
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    InitActivityButtonView()
    CurChannel = getConfig("channel")
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function onEvent(msgid, is)
    thisGroup:setTouchEnable(true)
	
   	if msgid == EVENT_SHOW_FLOAT_MESSAGE then
        thisGroup:setHide(false)
   		local contentInfo = is:readUTF8()
   		local duration = is:readInt()
   		ShowFloatMessageWindow( contentInfo, duration )
   	elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG( "MessageLayer logout" )
        ImproveFightClose()
   		HideGroup()
   		
    elseif msgid == EVENT_SHOW_FLOAT_MESSAGE_COMPLETE then
        HideGroup()
    
    elseif msgid == EVENT_BUY_ENERGY then
    	if IsYNPlatformChannel() then
    		-- 越南不允许购买体力
    		return
    	end

    	
    	thisGroup:setHide(false)
    	local contentInfo = is:readUTF8()
    	ShowBuyEnergyWindow( contentInfo )
    
	elseif msgid == EVENT_SHOW_MESSAGE_LAYER then
		XCLOG( "Show Message Layer")
	
		thisGroup:setHide( false )
	
	elseif msgid == EVENT_HIDE_MESSAGE_LAYER then
		XCLOG( "Hide Message Layer")
		thisGroup:setHide( true )		
	
	elseif msgid == EVENT_SHOW_REQUEST_TIME_OUT_WINDOW then
        if is:available() then
            local errorCode = is:readInt()
    		thisGroup:setHide( false )
            ShowRequestTimeOutWindow(errorCode)
    	end

    elseif msgid == EVENT_SHOW_COLOR_FLOAT_MESSAGE then
        XCLOG(" in EVENT_SHOW_COLOR_FLOAT_MESSAGE ")
        thisGroup:setTouchEnable(false)
        thisGroup:setHide(false)
        local contentInfo = is:readUTF8()
        local duration = is:readInt()
        ShowColorFloatMessage( contentInfo, duration )

    elseif msgid == EVENT_SHOW_CONTINIOUSLOGIN_WINDOW then
    	XCLOG( "Receive Event to show continiouseLoginWindow" )
    	ForceToShowContiniouseLoginWindow = is:readBool()
    	ShowContiniousLoginWindow()

    elseif msgid == EVENT_SHOW_JUMP_TIP then
        if is:available() then
            local dataStr = is:readUTF8()
            ShowToolTipCenter(json4lua_decode(dataStr))
        end

    elseif msgid == EVENT_SHOW_SMALL_BAG_VIEW then
        if is:available() then
            local dataStr = is:readUTF8()
            ShowSmallBagView(json4lua_decode(dataStr))
        end

    elseif msgid == EVENT_SEND_EQUIP2_ID then
        XCLOG("EVENT_SEND_EQUIP2_ID")
        if is:available() then
            local equip2Key = is:readUTF8()
            ShowEquip2Tip(equip2Key)
        end
    elseif msgid == EVENT_SEND_EQUIP2_ID_RANDOM_ATTR then
        XCLOG("EVENT_SEND_EQUIP2_ID_RANDOM_ATTR")
        if is:available() then
            local equip2Key = is:readUTF8()
            ShowEquip2TipWithRandomAttr(equip2Key)
        end
    elseif msgid == EVENT_SEND_CLEVER_ANIMAL_ID then
        XCLOG("EVENT_SEND_CLEVER_ANIMAL_ID")
        if is:available() then
            local cleverAnimalKey = is:readUTF8()
            ShowCleverAnimalTip(cleverAnimalKey)
        end
    elseif msgid == EVENT_SHOW_VIP_LEVEL_UP then
        XCLOG("in EVENT_SHOW_VIP_TIP")
        if is:available() then
            local vipLevel = is:readInt()
            ShowVipLevelUp(vipLevel)
        end

    elseif msgid == EVENT_SHOW_IMPROVE_FIGHT_VIEW then
        XCLOG("EVENT_SHOW_IMPROVE_FIGHT_VIEW ")

        local dataStr = is:readUTF8()
        LoseBattleFlag = is:readBool()
        XCLOG("dataStr : " .. tostring(dataStr))
        local data = json4lua_decode(dataStr)
        XCLOG("dataStr  1 ")
        XCLOG("LoseBattleFlag : " .. tostring(LoseBattleFlag))

        ShowImproveFightView(data.improveFightType, data)

    elseif msgid == EVENT_IMPROVE_FIGHT_VIEW_CAN_SHOW then
        ImproveFightGroupCanShowFlag = is:readBool()
        CheckImproveFightGroupCanShow()

    elseif msgid == EVENT_CLOSE_IMPROVE_FIGHT_VIEW then
        ImproveFightGroupCanShowFlag = true
        ImproveFightClose()

    elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
    elseif msgid == EVENT_SHOW_IMPROVE_PANEL then
        ImproveHeroId = is:readUTF8()
    	thisGroup:setHide( false )
    	ShowImproveHeroPanel()
    elseif msgid == EVENT_SHOW_RESOURCE_DOWN_LOAD_TIP then
    	CurrentResourceDownloadTipCaller = is:readUTF8()
    	CurrentResrouceDownLoadTipType = is:readInt()
    	ShowResourceDownLoadTip()
    elseif msgid == EVENT_SHOW_ACTIVITY_BUTTONS then
        XCLOG("EVENT_SHOW_ACTIVITY_BUTTONS ... 1ß")
    	local json = is:readUTF8()
        XCLOG("EVENT_SHOW_ACTIVITY_BUTTONS ... " .. json)
    	AvailableActivityData = json4lua_decode( json )
    	ShowActivityButtonPanel()

    elseif msgid == EVENT_SHOW_OFFLINE_PVP_CONFIRM_WINDOW then
    	local opponentUid = is:readUTF8()
    	ShowOfflinePVPWindow( opponentUid )
        thisGroup:setHide(false)
    elseif msgid == EVENT_SHOW_FORTRESS_PVP_CONFIRM_WINDOW then
        local info = is:readUTF8()
    	ShowFortressPVPWindow(info)
        thisGroup:setHide(false)
    elseif msgid == EVENT_SHOW_FORTRESS_PVP_HISTORY_WINDOW then
        local info = is:readUTF8()
    	ShowFortressPVPHistoryWindow(info)
        -- thisGroup:setHide(false)    
    elseif msgid == EVENT_SHOW_SELECT_BOX_LAYER then
        if is:available() then
            local boxId = is:readUTF8()
            ShowSelectBoxTipCenter(boxId)
        end
	end
end

--点击下载的统计
UI_RESOURCE_DOWNLOAD_CHOISE_EVENT = "ui_resource_download_choise_event"
CHAPTER_RESOURCE_DOWNLOAD_CHOISE_EVENT = "chapter_resource_download_choise_event"
ResourceDownloadEventTable = {}
ResourceDownloadEventTable["ui_resource_download_choise_event_ok"]       = 70002
ResourceDownloadEventTable["ui_resource_download_choise_event_cancel"]   = 70003
ResourceDownloadEventTable["chapter_resource_download_choise_event_ok"]       = 70004
ResourceDownloadEventTable["chapter_resource_download_choise_event_cancel"]   = 70005

--显示资源包下载提示框(UI、章节地图)
function ShowResourceDownLoadTip()
	local contentKey = "resource_download_tip_ui"
	if CurrentResrouceDownLoadTipType==kResourceAddonTypeChapter then
		contentKey = "resource_download_tip_chapter"
	elseif CurrentResrouceDownLoadTipType==kResourceAddonTypeChapterFailed then
		contentKey = "resource_download_tip_chapter_failed"
	elseif CurrentResrouceDownLoadTipType==kResourceAddonTypeUIFailed then
		contentKey = "resource_download_tip_ui_failed"
	elseif CurrentResrouceDownLoadTipType==kResourceAddonTypeRoleFailed then
		contentKey = "resource_download_tip_role_failed"
	end

	local contentInfo = GetMultiLang( "ml_GeneralLang&&" .. contentKey )

	ShowMessage( MainView, "resource_download_tip", nil, contentInfo, nil, nil , OnConfirmResourceDownloadTipPressed,OnCancelResourceDownloadTipPressed,true )
end

function OnConfirmResourceDownloadTipPressed()
	sendEvent( EVENT_RESOURCE_DOWN_LOAD_TIP_CONFIRM, nil , CurrentResourceDownloadTipCaller )
	thisGroup:setHide(true)


	local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
	local key = ""
	if CurrentResrouceDownLoadTipType==kResourceAddonTypeUI then
		key = UI_RESOURCE_DOWNLOAD_CHOISE_EVENT
	elseif CurrentResrouceDownLoadTipType==kResourceAddonTypeChapter then
		key = CHAPTER_RESOURCE_DOWNLOAD_CHOISE_EVENT
	end
    if key~="" then
    	if ReadDataFromDisk( dataType, key )~="1" then
        	--统计下载资源面吧的点击选择，每个帐号仅统计一次
	        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_ok" ) ] )
	        WriteDataToDisk( dataType, key, "1" )
	    end
    end

end

function OnCancelResourceDownloadTipPressed()
	sendEvent( EVENT_RESOURCE_DOWN_LOAD_TIP_CANCEL, nil , CurrentResourceDownloadTipCaller )
	thisGroup:setHide(true)

	local dataType = DISK_DATA_TYPE_RESOURCE_DOWNLOAD
	local key = ""
	if CurrentResrouceDownLoadTipType==kResourceAddonTypeUI then
		key = UI_RESOURCE_DOWNLOAD_CHOISE_EVENT
	elseif CurrentResrouceDownLoadTipType==kResourceAddonTypeChapter then
		key = CHAPTER_RESOURCE_DOWNLOAD_CHOISE_EVENT
	end
    if key~="" then
    	if ReadDataFromDisk( dataType, key )~="1" then
        	--统计下载资源面吧的点击选择，每个帐号仅统计一次
	        sendBuiltInStatEvent( ResourceDownloadEventTable[ (key .. "_cancel" ) ] )
	        WriteDataToDisk( dataType, key, "1" )
	    end
    end
    
end

function ShowFloatMessageWindow( contentInfo, duration )
	XCLOG( "OnshowFloatMessageWindow")
    MainView_FloatWindow_Content:rtClear()
	MainView_FloatWindow_Content:rtAppendText( contentInfo, "Default-24", 24, "ffffffff" )
	
	MainView_FloatWindow:setHide(false)
    
    MainView_FloatWindow:setAlphaTrans(255, 0, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEIN, duration, 0, "", "", "FloatMessageTransComplete", 0)
end


function FloatMessageTransComplete()
    MainView_FloatWindow:setHide(true)
    HideGroup()
end



FloatMoveLen = 80
FloatLabelArr= {}
function ShowColorFloatMessage( contentInfo, duration )
	XCLOG( "in  ShowColorFloatMessage")
    local labelW = 640
    local labelH = 40

MainView_FloatMsgView:setHide(false)
    local maxIndex = #FloatLabelArr
    local floatLabel = AddLabelView(MainView_FloatMsgView, tostring(maxIndex) , 0, FloatMoveLen/2, labelW, labelH, AlignCenter,"Default-30", 30, FONT_COLOR_GREEN, false, contentInfo)

    table.insert(FloatLabelArr, floatLabel)
    FloatMove(0, FloatMoveLen/2, 0, - FloatMoveLen/2, duration, floatLabel)
end

function FloatMove(oldX, oldY, targetX, targetY, duration, label)
    label:setPositionTrans(oldX, oldY, targetX, targetY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, duration, 0, "", "", "ColorFloatMessageTransComp")
    label:setAlphaTrans(100, 255, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT,duration/3*2, 0, "", "", "", 0)
end


function ColorFloatMessageTransComp()
    if (FloatLabelArr[1] ~= nil) then
        local label = FloatLabelArr[1]
        label:setHide(true)

        table.remove(FloatLabelArr, 1)
    end

    if (#FloatLabelArr == 0) then
        MainView_FloatMsgView:deleteAllSubView()
        MainView_FloatMsgView:setHide(true)
        HideGroup()
    end
end



function ShowRequestTimeOutWindow( errorCode )
	XCLOG( "Enter ShowRequestTimeOutWindow")
	local contentInfo = ""
    if errorCode == -2 then
        contentInfo = GetMultiLang( "ml_GeneralLang&&request_time_out_attention" )
    elseif errorCode == -3 then
        contentInfo = GetMultiLang( "ml_GeneralLang&&data_refreshing" )
    else
        contentInfo = GetMultiLang( "ml_GeneralLang&&request_error" )
    end
	ShowMessage( MainView, "requestTimeOutWindow", nil, contentInfo, nil, nil , OnCancelButtonPressed,OnCancelButtonPressed,false )
end

-- *************************************************
--  购买体力
-- *************************************************
function ShowBuyEnergyWindow( contentInfo )
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
	local vipPoint = json4lua_decode( json )
	local currVIPLevel = DataCenterVipExp2Level(vipPoint) 
	json = DataCenterGetUserArchiveObjectString( "user_vip&&" .. currVIPLevel .. "&&buyEnergyCount" )
	local buyTimesMax = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&buyEnergy" )
	local buyedTimes = json4lua_decode( json )
	XCLOG( "Current VIP Level " .. currVIPLevel )
	XCLOG( "buyTimesMax " .. buyTimesMax )
	XCLOG( "buyedTimes " .. buyedTimes )
	
--	ShowMessage( MainView, "buyEnergyWindow", nil, "体力不足，无法开战", nil, nil , OnCancelButtonPressed, OnCancelButtonPressed, true)
--	do return end
	
	if buyedTimes<buyTimesMax then
		ShowMessage( MainView, "buyEnergyWindow", nil, contentInfo, nil, nil , OnBuyEnergyConfirmButtonPressed, OnCancelButtonPressed, true)
	else
		contentInfo = GetMultiLang2( "ml_Header&&buyEnergyOutOfTimes", 2, currVIPLevel, buyTimesMax )
		ShowMessage( MainView, "buyEnergy", nil, contentInfo, nil, nil , OnBuyEnergyOutOfTimesConfirmPressed, OnCancelButtonPressed, true)
	end
end

function OnBuyEnergyConfirmButtonPressed()
	XCLOG( "Enter OnBuyEnergyConfirmButtonPressed")
	local coinCost = GetEnergyCost()
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&coin")
	local playerCoin = json4lua_decode( json )
	
	if coinCost<=playerCoin then
		local DataTable = {}
		DataTable[1] = "User.buyEnergy"
		DataTable[2] = {coinCost}
		paraTableJsonStr = json4lua_encode( DataTable )
		XCLOG( "Json For Send : " .. paraTableJsonStr )
		sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestBuyEnergyComplete", 1)
	else
		local contentInfo = GetMultiLang( "ml_GeneralLang&&coins_not_enough_go_to_recharge" )
		ShowMessage( MainView, "coinNotEnough", nil, contentInfo, nil, nil , OnBuyEnergyOutOfTimesConfirmPressed, OnCancelButtonPressed, true)
	end
	
end

--购买体力所需元宝
function GetEnergyCost()
	XCLOG( "Enter GetEnergyCost")
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyMod1" )
	local info = json4lua_decode( json )
	local buyEnergyMod1 = info.value
	
	json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyMod2" )
	info = json4lua_decode( json )
	local buyEnergyMod2 = info.value
	
	local buyedTimes = 0
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&buyEnergy" )
	if json~=nil then
		buyedTimes = json4lua_decode( json )
	end
	
	return ( buyedTimes*buyEnergyMod1 + buyEnergyMod2 )
end

function OnBuyEnergyOutOfTimesConfirmPressed()
	showWindow("RechargeWindow",true)
	HideGroup()
end

function OnRequestBuyEnergyComplete( event, is )
	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	if errorCode~=0 then
		HideGroup()
		ShowErrorCodeMessage( errorCode )
		return
	end
	--更新体力购买次数的数值
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&buyEnergy" )
	local buyedTimes = json4lua_decode( json )
	buyedTimes = buyedTimes + 1
	json = json4lua_encode( buyedTimes )
	DataCenterUpdateUserArchiveObject( "UserArchive&&daily_count&&buyEnergy", json )
	
	HideGroup()
end

function OnCancelButtonPressed()
	HideGroup()
end

-- *************************************************
--  跳转tip
-- *************************************************

--tip显示
TipView2            = nil
TipSubView          = nil
TipIcon2            = nil
TipTitle2           = nil
TipDes2             = nil
TipBg2              = nil
TipBgBottom2        = nil
TipItemGetWayData   = nil
TipWindowName       = nil

--iconURL，item资源地址
--width，默认宽度为280
function ShowToolTipCenter(data)

    local parrentView = MainView
    local iconURL = data.iconURL
    local name = data.name
    local des = data.des
    local width = data.width
    local itemBaseId = data.itemBaseId

    TipWindowName = data.windowName


    thisGroup:setHide(false)


    local textHeight = 0
    if width == nil then
        width = 499
    end
    if TipBaseView2 == nil then
        XCLOG("1>>>>>>>>>")
        TipBaseView2 = AddView(parrentView, "tipView2", 0, 0, 640, 960, false, false)
        XCLOG("2>>>>>>>>>")

        AddImageView(TipBaseView2, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")
        AddButtonView(TipBaseView2, "Btn", 0, 0, 640, 960, "HideToolTipCenter", nil, nil, nil, nil, nil, nil, nil, 1)



        XCLOG("3>>>>>>>>>")
        TipView2 = AddView(TipBaseView2, "tipView2", 0, 0, width, 0, false, false)
        XCLOG("4>>>>>>>>>")

        AddImageView(TipView2, "bg1", 0, 0, width, 57, false, false, false, "png/ui/generalBackground/reward_message_top.png")
        TipBg2 = AddImageView(TipView2, "bg2", 0, 57, width, 0, false, false, false, "png/ui/generalBackground/reward_message_center.png")
        TipBgBottom2 = AddImageView(TipView2, "bg3", 0, 0, width, 18, false, false, false, "png/ui/generalBackground/reward_message_bottom.png")

        AddImageView(TipView2, "rewardBg", 20, 45, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")

        AddImageView(TipView2, "title", 118, -46, 262, 92, false, false, false, "png/ui/windows/EquipmentWindow/get_way_tip_title.png")

        TipIcon2 = AddImageView(TipView2, "bg", 24, 49, 57, 57, false, false, false, iconURL)
        XCLOG("name >> " .. tostring(name))
        TipTitle2 = AddLabelView( TipView2, "name", 95, 70, 100, 20, AlignLeft,"Default-20", 20, "ffffffff", false, name )
        TipDes2 = AddRichTextView( TipView2, "des", 20, 118, width - 40, 0, true,"Default-20", 20, "ffffffff", false, des )
        TipDes2:rtClear()
        textHeight = TipDes2:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes2:setSize(TipDes2:getWidth(), textHeight)
    else
        TipBaseView2:setHide(false)
        thisGroup:RetainImage(iconURL)
        TipIcon2:setImage(iconURL)
        TipTitle2:setText(name)
        TipDes2:setText(des)
        TipDes2:rtClear()
        textHeight = TipDes2:rtAppendText( des, "Default-20", 20, "ffffffff" )
        TipDes2:setSize(TipDes2:getWidth(), textHeight)
    end

    if (TipSubView == nil) then
        XCLOG("5>>>>>>>>>")
        TipSubView = AddView(TipView2, "tipView2", 0, 0, width, 0, false, false)
        XCLOG("6>>>>>>>>>")
    else
        TipSubView:deleteAllSubView()
    end


    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemBaseId .. "&&itemGetWay")
    XCLOG("json  >>> : " .. json)
    TipItemGetWayData = json4lua_decode(json)
    XCLOG("json  >>> end: " .. json)

    local len = #TipItemGetWayData
    if (len > 0) then

        -- AddLabelView( TipSubView, "wayLabel", 20, textHeight+120, width-40, 20, AlignLeft,"Default-20", 20, FONT_COLOR_GREEN, false, "获取途径(可点击)：")
        textHeight = textHeight + 30


        for i=1, len do
        	textHeight = textHeight + 90
            AddOneMaterialGetWay(width, textHeight, i)
            
        end

    end

        XCLOG("7>>>>>>>>>")

    textHeight = textHeight - 20


    TipDes2:rtSetCenter(true)
    TipView2:setSize(width, textHeight + 100 + 57)
    TipBg2:setSize(width, textHeight + 100)
    TipBgBottom2:setY(textHeight + 100 + 56)
    TipSubView:setSize(width, textHeight + 100)


        XCLOG("8>>>>>>>>>")
    local tipPosX = parrentView:getWidth()/2 - TipView2:getWidth()/2
    local tipPosY = parrentView:getHeight()/2 - TipView2:getHeight()/2

    TipView2:setPosition(tipPosX, tipPosY)
    
        XCLOG("9>>>>>>>>>")
end

ForceToShowContiniouseLoginWindow = false
function ShowContiniousLoginWindow()
	XCLOG( "Enter ShowContiniousLoginWindow ")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_activity&&data&&newer" )
	XCLOG( "Newer json is " .. json )
	local newerInfo = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
	local createTs = json4lua_decode( json )
--	local createDate = TrimTimeStamp( createTs )
	XCLOG( "CreateTs is " .. createTs )
	
	local currTs = DataCenterGetServerTime()
--	local currDate = TrimTimeStamp( currTs )
	XCLOG( "CurrTs is " .. currTs )
	
	--判断是否今天已领取，如果已领取，不再弹出面板
--	DayPassed = currDate - createDate + 1
	DayPassed = GetDayPassed( createTs, currTs)
	XCLOG( "DayPassed is " .. DayPassed)
	if DayPassed>7 then
--		sendEvent( EVENT_CONTINIOUSLOGIN_HIDED, nil , "HomeWindow")
		return
	end
	if ForceToShowContiniouseLoginWindow==false and newerInfo[tostring(DayPassed)]==1  then
		return
    else
        local flagBos = ByteArrayOutputStream()
        flagBos:writeInt( OpenServiceActivity_DailyLoad )
        local flagBis = OutputStreamToInputStream( flagBos )
        sendEvent( EVENT_SET_OPENSERVICE_FLAG, flagBis, "OpenServiceActivitysWindow", true)
        ShowWindowByName("OpenServiceActivitysWindow", true)
        return
	end
end

function GetDayPassed( createTs, currTs )
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&create_days" )
	XCLOG( " create_days : " .. json )
	local daypassed = json4lua_decode( json )
	return daypassed
end


function AddOneMaterialGetWay(width, height, index)
    local id = TipItemGetWayData[index][1]

    local json = DataCenterGetUserArchiveObjectString("item_get_way&&" .. id)
    local itemGetWayData = json4lua_decode(json)

    local descStr = GetTipConditionDesc(TipItemGetWayData[index][2], itemGetWayData.desc, itemGetWayData.changeValueType)


    AddImageView(TipSubView, "bg", 7, height + 22, 484, 83, false, false, false, "png/ui/windows/EquipmentWindow/get_way_list_bg.png")
    
    if (tonumber(itemGetWayData.changeValueType) == CHANGE_VALUE_TO_BATTLE_NAME) then
    	AddImageView(TipSubView, "bg2", 20, height + 28, 78, 70, false, false, false, JUMP_ITEM_ICON[tonumber(itemGetWayData.type)])
		local richText = AddRichTextView( TipSubView, "wayLabel", 95 , height + 22, width-100, 83, true,"Default-24", 24, "ffffffff", false, "" )
		DynamicConfigRichTextColor(richText, descStr, "Default-24", 24, "ffffffff")
    else
    	AddImageView(TipSubView, "bg2", 20, height + 28, 78, 70, false, false, false, JUMP_ITEM_ICON[tonumber(itemGetWayData.type)])
    	AddLabelView( TipSubView, "wayLabel", 95, height + 22, width-170, 83, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, descStr )
    end

    AddButtonView(TipSubView, index, 7, height + 22, 484, 83, "JumpMaterialGetWay", nil, nil, nil, nil, nil, nil, nil, 1)

    XCLOG("itemGetWayData.changeValueType : " .. tostring(itemGetWayData.type))

end


GET_WAY_JUMP_TYPE_BATTLE_MAIN = 1
GET_WAY_JUMP_TYPE_JING_DIAN_ZHAN_YI = 2
GET_WAY_JUMP_TYPE_HUO_DONG_GUA_QIA = 3
GET_WAY_JUMP_TYPE_MEI_ZHOU_HUO_DONG = 4
GET_WAY_JUMP_TYPE_PIECE_SHOP = 5
GET_WAY_JUMP_TYPE_SHOP = 6
GET_WAY_JUMP_TYPE_SHEN_MI_SHANG_DIAN = 7
GET_WAY_JUMP_TYPE_PVP = 8
GET_WAY_JUMP_TYPE_OPEN_BOX = 9
GET_WAY_JUMP_TYPE_CALL_HERO = 10
GET_WAY_JUMP_TYPE_DAILY_TASK = 11
GET_WAY_JUMP_TYPE_HUA_SHAN = 12

JUMP_ITEM_ICON = {}
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_BATTLE_MAIN] = "png/ui/windows/HomeWindow/main_battle_btn_new.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_JING_DIAN_ZHAN_YI] = "png/ui/windows/HomeWindow/main_battle_btn_new.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_HUO_DONG_GUA_QIA] = "png/ui/windows/HomeWindow/weekly_activity_battle_btn_new.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_MEI_ZHOU_HUO_DONG] = "png/ui/windows/HomeWindow/weekly_activity_battle_btn_new.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_PIECE_SHOP] = "png/ui/windows/HomeWindow/button_piece_shop.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_SHOP] = "png/ui/windows/HomeWindow/shop_icon.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_SHEN_MI_SHANG_DIAN] = "png/ui/windows/HomeWindow/button_junior_market.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_PVP] = "png/ui/windows/HomeWindow/pvp_battle_btn_new.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_OPEN_BOX] = "png/ui/windows/HomeWindow/activity_icon.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_CALL_HERO] = "png/ui/windows/HomeWindow/call_hero_icon.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_DAILY_TASK] = "png/ui/windows/HomeWindow/button_activeness.png"
JUMP_ITEM_ICON[GET_WAY_JUMP_TYPE_HUA_SHAN] = "png/ui/windows/HomeWindow/weekly_activity_battle_btn_new.png"
function JumpMaterialGetWay(btn)

    local index = tonumber( btn:getTag() )
    local id = TipItemGetWayData[index][1]
    local value = TipItemGetWayData[index][2]

    local json = DataCenterGetUserArchiveObjectString("item_get_way&&" .. id)
    local itemGetWayData = json4lua_decode(json)


    json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level");
    local level = json4lua_decode( json )

    HideToolTipCenter()

    local openWindowName = ""
    local guanqiaFlag = false

    --征战江湖
    if (itemGetWayData.type == GET_WAY_JUMP_TYPE_BATTLE_MAIN) then
        guanqiaFlag = true
        openWindowName = "BattleMainWindow"


    --经典战役
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_JING_DIAN_ZHAN_YI) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end

        guanqiaFlag = true
        openWindowName = "EliteBattleWindow"


    --活动关卡
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_HUO_DONG_GUA_QIA) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelSpecialMission");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&eliteLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end

        guanqiaFlag = true
        openWindowName = "EliteBattleWindow"


    --每周活动关卡
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_MEI_ZHOU_HUO_DONG) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelWeeklyActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&weeklyActivityLevelLockTip", 1, tmpInfo.value ), 1)
            return
        end

        guanqiaFlag = true
        openWindowName = "WeeklyActivityBattleWindow"


    --炼化神殿
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_PIECE_SHOP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelPieceShop");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then
            ShowFloatMessage( GetMultiLang2( "ml_HeroManagerWindow&&pieceShopLock", 1, tmpInfo.value), 2 )
            return
        end

        openWindowName = "PieceShopWindow"


    --商店
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_SHOP) then
        openWindowName = "ShopWindow"


    --神秘商店
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_SHEN_MI_SHANG_DIAN) then
        openWindowName = "JuniorMarketWindow"


    --竞技场
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_PVP) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelArena");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&arenaLevelLockTip", 1, tmpInfo.value ), 2)
            return
        end

        openWindowName = "Arena"

        -- local bos = ByteArrayOutputStream()
        -- bos:writeUTF8( openWindowName )
        -- bos:writeBool( true )
        -- bos:writeBool( true )
        -- local bis = OutputStreamToInputStream( bos )
        -- sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")

        -- if (TipWindowName ~= nil) then
        --     local bos = ByteArrayOutputStream()
        --     bos:writeUTF8( TipWindowName )
        --     local bis = OutputStreamToInputStream( bos )
        --     sendEvent( EVENT_RECORD_LAST_WINDOW, bis, "Arena")
        -- end

        -- return


    --奇遇
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_OPEN_BOX) then
        json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelActivity");
        local tmpInfo = json4lua_decode( json )
        if level<tmpInfo.value then

            ShowFloatMessage(GetMultiLang2( "ml_Dock&&activitysLevelLock", 1, tmpInfo.value ), 2)
            return
        end

        local bos = ByteArrayOutputStream()
        bos:writeInt( ACTIVITYS_TREASURE_BOX )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")

        openWindowName = "ActivitysWindow"

    --召唤武侠
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_CALL_HERO) then
        openWindowName = "CallHeroWindow"

    --活跃度
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_DAILY_TASK) then
        openWindowName = "DailyTaskWindow"

    --论剑
    elseif (itemGetWayData.type == GET_WAY_JUMP_TYPE_HUA_SHAN) then
        local huaShanLevel = GetGlobalSettingsValueByKey("requireLevelHuashan")
        if level < huaShanLevel then
        	ShowFloatMessage(GetMultiLang2( "ml_HomeWindow&&lun_jian_open", 1, huaShanLevel ), 2)
        	return
        end
    	openWindowName = "HuaShanLunJianBattleWindow"
    end

    if (guanqiaFlag == true) then
        XCLOG(" guanqiaFlag == true ")
        local missionId = value

        XCLOG(" missionId : " .. missionId)

        local canBattle = false
        local preMissionJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&preMission");
        if preMissionJson~=nil then
            XCLOG(" preMissionJson~=nil ")
            preMissionId = json4lua_decode( preMissionJson )
            if preMissionId>0 then
                XCLOG(" preMissionId>0 ")
                --有前置任务
                preMissionStarLvJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. preMissionId .. "&&starLv" );
                if preMissionStarLvJson~=nil and preMissionStarLvJson~="" then
                    XCLOG("preMissionStarLvJson~=nil and preMissionStarLvJson~=‘’ ")
                    preMissionStarLv = json4lua_decode( preMissionStarLvJson )
                    if preMissionStarLv>0 then
                        XCLOG("preMissionStarLv>0 ")
                        canBattle = true
                    end
                end
            else
                XCLOG("没有前置任务 ")
                --没有前置任务
                canBattle = true
            end

        else
            XCLOG(" preMissionJson == nil ")
            canBattle = true
        end

        if (canBattle ~= true) then
            contentInfo =  GetMultiLang("ml_MessageLayer2&&unlock")
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( contentInfo )
            bos:writeInt( 1 )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
            return
        end


        --判断等级是否足够
        XCLOG("1》》》》")
        local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&requireLevel" )
        XCLOG("2》》》》")
        if json~=nil then
            local requireLevel = json4lua_decode( json )
            local currPlayerLevelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
            local currPlayerLevel = json4lua_decode( currPlayerLevelJson )
            if currPlayerLevel<requireLevel then
                contentInfo =  GetMultiLang( "ml_SelectBattleWindow&&level_is_not_high_enough")
                local bos = ByteArrayOutputStream()
                bos:writeUTF8( contentInfo )
                bos:writeInt( 1 )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
                return
            end
        end


        XCLOG("3》》》》 missionId : " .. tostring(missionId))
        json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&type" )
        XCLOG("4》》》》" .. tostring(json))

        local missionType = nil
        if (json ~= nil) then
            missionType = json4lua_decode( json )
        end
        if missionType ~= nil and missionType==3 or missionType==4 or missionType==5 then
            --对于活动任务，是否超出活动时间
            if ( missionType==4 and IsInActivityTime( missionId )==false ) or (missionType==5 and IsInWeeklyActivityTime( missionId )==false) then
                contentInfo =  GetMultiLang( "ml_SelectBattleWindow&&out_of_activity_time")
                local bos = ByteArrayOutputStream()
                bos:writeUTF8( contentInfo )
                bos:writeInt( 1 )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer")
                return
            end
        end

        json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&HuiMuID" )
        local HuiMuID = nil
        if (json ~= nil) then
            HuiMuID = json4lua_decode( json )
        end

        if (HuiMuID ~= nil) then

            local selectedChapterId = HuiMuID
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( selectedChapterId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SHOW_SET_CHAPTER_ID, bis, "SelectBattleWindow", true)


            local bos = ByteArrayOutputStream()
            bos:writeUTF8( missionId )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_JUMP_TO_SELECTED_TASK, bis, "SelectBattleWindow", true)


            local bos = ByteArrayOutputStream()
            bos:writeUTF8( "SelectBattleWindow" )
            bos:writeBool( true )
            bos:writeBool( true )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")


            local imgSrc = ""
            if (itemGetWayData.type == GET_WAY_JUMP_TYPE_BATTLE_MAIN) then
                imgSrc = "png/ui/background/" .. GetNormalMissionImgSrc(HuiMuID)
            else
                imgSrc = "png/ui/background/elite_battle_background.png"
            end

            --更改战斗背景图片

            XCLOG( "CurrentBackground src is " .. imgSrc)
            local bos2 = ByteArrayOutputStream()
            bos2:writeUTF8( imgSrc )
            local bis2 = OutputStreamToInputStream( bos2 )
            sendEvent( EVENT_CHANGE_BATTLE_BG, bis2, "UIMainView",true)

            ChangeBackgroundType( BGTypePVEBattle )

            return

        end

    end


    local bos = ByteArrayOutputStream()
    bos:writeUTF8( openWindowName )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end

function CheckGuanQiaIsLock( missionId )

    XCLOG("in CheckGuanQiaIsLock  missionId : " .. missionId)

    local canBattle = false
    local preMissionJson = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&preMission");
    if preMissionJson~=nil then
        XCLOG(" preMissionJson~=nil ")
        preMissionId = json4lua_decode( preMissionJson )
        if preMissionId>0 then
            XCLOG(" preMissionId>0 ")
            --有前置任务
            preMissionStarLvJson = DataCenterGetUserArchiveObjectString( "UserArchive&&user_mission&&data&&" .. preMissionId .. "&&starLv" );
            if preMissionStarLvJson~=nil and preMissionStarLvJson~="" then
                XCLOG("preMissionStarLvJson~=nil and preMissionStarLvJson~=‘’ ")
                preMissionStarLv = json4lua_decode( preMissionStarLvJson )
                if preMissionStarLv>0 then
                    XCLOG("preMissionStarLv>0 ")
                    canBattle = true
                end
            end
        else
            XCLOG("没有前置任务 ")
            --没有前置任务
            canBattle = true
        end

    else
        XCLOG(" preMissionJson == nil ")
        canBattle = true
    end

    if (canBattle ~= true) then
    	return "(未解锁)"
    end


    --判断等级是否足够
    XCLOG("1》》》》")
    local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&requireLevel" )
    XCLOG("2》》》》")
    if json~=nil then
        local requireLevel = json4lua_decode( json )
        local currPlayerLevelJson = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
        local currPlayerLevel = json4lua_decode( currPlayerLevelJson )
        if currPlayerLevel<requireLevel then

            return "(未解锁)"
        end
    end


    XCLOG("3》》》》 missionId : " .. tostring(missionId))
    json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&type" )
    XCLOG("4》》》》" .. tostring(json))

    local missionType = nil
    if (json ~= nil) then
        missionType = json4lua_decode( json )
    end
    if missionType ~= nil and missionType==3 or missionType==4 or missionType==5 then
        --对于活动任务，是否超出活动时间
        if ( missionType==4 and IsInActivityTime( missionId )==false ) or (missionType==5 and IsInWeeklyActivityTime( missionId )==false) then

            return "(未开启)"
        end
    end

    return ""
end


function ChangeBackgroundType( bgType )
    local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function GetNormalMissionImgSrc(HuiMuID)
    local targetPart = tonumber(HuiMuID)

    local json = DataCenterGetUserArchiveObjectMemberKeys("map_zhangjie")
    local allMemberKeys = json4lua_decode(json)
    local zhangjieData = nil
    local zhangjiePart = nil
    local zhangjiePartLen = 0
    XCLOG("targetPart : " .. targetPart)
    local len = #allMemberKeys
    for i=1, len do

        json = DataCenterGetUserArchiveObjectString("map_zhangjie&&" .. allMemberKeys[i])
        zhangjieData = json4lua_decode(json)
        zhangjiePart = zhangjieData.part
        zhangjiePartLen = #zhangjiePart
        for j=1, zhangjiePartLen do
            XCLOG("zhangjiePart[j] : " .. zhangjiePart[j])
            if (zhangjiePart[j] == targetPart) then
                return zhangjieData.bgUrl
            end
        end

    end

end



--是否在活动时间内（每周固定时间的活动）
function IsInWeeklyActivityTime( missionId )
    XCLOG( "Weekly Activity missionId is " .. missionId )
    local  year,mon,day,hour,min,sec, weekday = DataCenterGetBrokenDownServerTime()
    XCLOG( "CurrentWeekDay is " .. weekday )
    XCLOG( "Current TimeStamp is " .. DataCenterGetServerTime() )
    local currWeekDay = weekday - 1

    if currWeekDay==0 then
        --返回的时间是每周的第几天，从周日算起，即周日时返回值是1，因此当减后的值是0的时候，把当前天数置为7
        currWeekDay = 7
    end

    --判断是否过了5点，如果没过则算作是前一天
    local currDayStartTs = getCurrentDayStartTimeStamp()
    local currTs = DataCenterGetServerTime()
    if currTs < (currDayStartTs+GAME_DATA_REFRESH_TIME*3600) then
        currWeekDay = currWeekDay - 1
        if currWeekDay==0 then
            currWeekDay = 7
        end
    end


    local json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId .. "&&weekDays" )
    local availibleWeekDays = json4lua_decode( json )
    local length = #availibleWeekDays
    for i=1, length do
        if currWeekDay == availibleWeekDays[i] then
            return true
        end
    end
    return false
end


--是否在活动时间内
function IsInActivityTime( missionId )
    XCLOG( "Activity missionId is " .. missionId )
    local json = DataCenterGetCustomData("zone_open_time")
    local zoneOpenTs = json4lua_decode( json )
    json = DataCenterGetUserArchiveObjectString( "map_guanqia&&" .. missionId )
    local missionInfo = json4lua_decode( json )
    local startDay = missionInfo.startTime
    local endDay = missionInfo.endTime
    if startDay<0 or endDay<0 then
        return
    end

    local currTs = DataCenterGetServerTime()
    local zoneStartDate = getCustomizedDayStartTimeStampUTC8( zoneOpenTs )
    local startTs = zoneStartDate + 86400 * ( startDay-1 )
    local endTs = zoneStartDate + 86400 * endDay
    XCLOG( "Current Ts is " .. currTs )
    XCLOG( "startTs Ts is " .. startTs )
    XCLOG( "endTs Ts is " .. endTs )
    if currTs>=startTs and currTs<=endTs then
        return true
    else
        return false
    end
end


function HideToolTipCenter()
    if TipBaseView2 ~= nil then
        TipBaseView2:setHide(true)
    end
    thisGroup:setHide(true)
end

function GetTipConditionDesc(value, desc, changeValueType)

    XCLOG("value : " .. value)
    XCLOG("desc : " .. desc)

    if (changeValueType ~= "0") then
        value = GetNewValueByType(value, tonumber(changeValueType))
    end


    local desc2 = string.gsub(desc, "%$%$%$", value)

    if (tonumber(changeValueType) == CHANGE_VALUE_TO_BATTLE_NAME) then
	   	local lastDesc = CheckGuanQiaIsLock(value)
	   	desc2 = desc2 .. lastDesc
    end

    XCLOG("--- desc : " .. desc2)
    return desc2

end


CHANGE_VALUE_TO_BATTLE_NAME = 1
CHANGE_VALUE_TO_HERO_NAME = 2
CHANGE_VALUE_TO_ITEM_NAME = 3
CHANGE_VALUE_TO_SKILL_LEVEL = 4
CHANGE_VALUE_TO_EQUIP_COLOR = 5
CHANGE_VALUE_TO_PVP_RANK = 6
CHANGE_VALUE_TO_CALL_HERO_LEVEL = 7

function GetNewValueByType(value, type)
    XCLOG(" in  GetNewValueByType")

    if (type == CHANGE_VALUE_TO_BATTLE_NAME) then
        return ChangeToBattleName(value)

    elseif (type == CHANGE_VALUE_TO_HERO_NAME) then
        return ChangeToHeroName(value)

    elseif (type == CHANGE_VALUE_TO_ITEM_NAME) then
        return ChangeToItemName(value)

    elseif (type == CHANGE_VALUE_TO_SKILL_LEVEL) then
        return ChangeToSkillLevel(value)

    elseif (type == CHANGE_VALUE_TO_EQUIP_COLOR) then
        return ChangeToEquipColor(value)

    elseif (type == CHANGE_VALUE_TO_PVP_RANK) then
        return ChangeToPvpRank(value)

    elseif (type == CHANGE_VALUE_TO_CALL_HERO_LEVEL) then
        return ChangeToCallHeroLevel(value)

    end

    return ""

end

--转换成关卡名称
function ChangeToBattleName(battleId)

    XCLOG(" in  ChangeToBattleName")
    XCLOG( " battleId : " .. battleId)
    local jsonStr = DataCenterGetUserArchiveObjectString("map_guanqia&&" .. battleId)
    local guanqiaData = json4lua_decode(jsonStr)
    local targetHuiMuId = guanqiaData.HuiMuID

    XCLOG("targetHuiMuId : " .. tostring(targetHuiMuId))
    jsonStr = DataCenterGetUserArchiveObjectString("map_zhangjie")
    local mapZhangjie = json4lua_decode(jsonStr)

    local firstPartDesc = ""
    local zhangjiePart = nil
    local index = 1
    while (mapZhangjie[tostring(index)]) do

    	zhangjiePart = mapZhangjie[tostring(index)].part
    	local len = #zhangjiePart
    	for i=1, len do

    		if (zhangjiePart[i] == targetHuiMuId) then
    			firstPartDesc = GetMultiLang2("ml_MessageLayer&&zhangjie",2,index,i)
    			index = -99
    			break
    		end
    	end

		index = index + 1
   	end

   	local desc = firstPartDesc .. "|[0x4cf650]" .. guanqiaData.name .. "|"
   	XCLOG("desc  : " .. tostring(desc))

    return desc

end

--转换成武侠名称
function ChangeToHeroName(cardId)

    XCLOG(" in  ChangeToHeroName")
    XCLOG(" cardId : " .. cardId)

    local json = DataCenterGetUserArchiveObjectString("card_base&&" .. cardId)
    local cardBase = nil
    if (json ~= nil) then
        cardBase = json4lua_decode( json )
    end
    if (cardBase == nil) then
        return cardId
    end

    return cardBase.name

end

--转换成物品名称
function ChangeToItemName(itemId)

    XCLOG(" in  ChangeToItemName")

    local json = DataCenterGetUserArchiveObjectString("item_base&&" .. itemId)
    local itemBase = nil
    if (json ~= nil) then
    itemBase = json4lua_decode( json )
    end

    return itemBase.name

end




--tip显示
TipBagBgView                = nil
TipSmallBagView             = nil
TipBagBg                    = nil
TipBagTitle                 = nil
TipBagList                  = nil
TipBagListData              = nil
TipBagWindowName            = nil
TipBagType                  = nil
TipBagGetWay                = nil
TipBottomInfo               = nil


--iconURL，item资源地址
--width，默认宽度为280
--灵符窗口
function ShowSmallBagView(data, width)

    local parrentView = MainView
    TipBagType = data.name
    TipBagListData = data.listData
    TipBagWindowName = data.windowName
    TipBagGetWay = data.getWay
    local bottomInfo = data.bottomInfo



    thisGroup:setHide(false)


    local textHeight = 0

    local width = 409
    local height = 482
    if TipBagBgView == nil then
        XCLOG("1>>>>>>>>>")
        TipBagBgView = AddView(parrentView, "TipBagBgView", 0, 0, 640, 960, false, false)
        XCLOG("2>>>>>>>>>")

        AddImageView(TipBagBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")
        AddButtonView(TipBagBgView, "Btn", 0, 0, 640, 960, "HideSmallBagView", nil, nil, nil, nil, nil, nil, nil, 1)

        XCLOG("3>>>>>>>>>")
        TipSmallBagView = AddView(TipBagBgView, "TipSmallBagView", 0, 0, width, height, false, false)
        XCLOG("4>>>>>>>>>")

        TipBagBg = AddImageView(TipSmallBagView, "TipBagBg", 0, 0, width, height, false, false, false, "png/ui/generalBackground/small_bag_bg.png")

        TipBagTitle = AddLabelView( TipSmallBagView, "name", 0, 30, width, 20, AlignCenter,"Default-20", 20, "ffffffff", false, GetMultiLang2( "ml_MessageLayer&&small_bag_tip",1, TipBagType) )


        TipBagList = TipSmallBagView:addControl("scrollview")
        TipBagList:setTag("TipBagList")
        TipBagList:setSize(width-20, height - 115)
        TipBagList:setPosition(10, 70)
        TipBagList:scrollToTop()



        AddButtonView( TipSmallBagView, "CloseBtn", width-40, -17,  58, 54, "HideSmallBagView", "", 10, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

        TipBottomInfo = AddLabelView( TipSmallBagView, "TipBottomInfo", 0, height - 35, width, 20, AlignCenter, "Default-18", 18, "ffffffff", false, bottomInfo)
    else
        TipBagBgView:setHide(false)


        TipBagTitle:setText( GetMultiLang2( "ml_MessageLayer&&small_bag_tip",1, TipBagType) )
        TipBottomInfo:setText(bottomInfo)

    end

    AddItemsToSmallBagList()


    local tipPosX = parrentView:getWidth()/2 - TipSmallBagView:getWidth()/2
    local tipPosY = parrentView:getHeight()/2 - TipSmallBagView:getHeight()/2

    TipSmallBagView:setPosition(tipPosX, tipPosY)

end


--添加物品到 list
function AddItemsToSmallBagList()
    ItemWidth    = 85
    ItemHeight   = 85
    GapX         = 10
    GapY         = 25

    NextItemX    = 0
    ListRowY     = 0
    Index        = 0
    ItemOffsetX  = 3
    ItemOffsetY  = 0

    TipBagList:deleteAllSubView()


    local arr = TipBagListData
    XCLOG("TipBagListData : " .. json4lua_encode(TipBagListData))

    local count = 0
    local i = 1
    local j = 1
    local len = #arr

    if (len == 0) then
        local w = TipBagList:getWidth()

        AddLabelView( TipBagList, "info1", 0, 90, w, 20, AlignCenter,"Default-30", 30, "ffffffff", false, GetMultiLang2( "ml_MessageLayer&&no_item_in_bag", 1, TipBagType ) )
        AddLabelView( TipBagList, "info2", 0, 140, w, 20, AlignCenter,"Default-30", 30, "ffffffff", false, GetMultiLang2( "ml_MessageLayer&&go_to_get_item", 1, TipBagGetWay ) )
        AddButtonView( TipSmallBagView, "CloseBtn", (w-151)/2, 270, 151, 72, "GoActivityWindow", "Default-30", 30, "ffffffff", false, GetMultiLang("ml_ActivitysWindow&&activity_open_box"), "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png", 0)
        return
    end

    for k=1, len do

        AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, arr[k])
        --AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 4) then
            ItemOffsetX = 3
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end

        count = count + 1
    end

    TipBagList:setSize(TipBagList:getWidth(), TipBagList:getHeight())

end

function GoActivityWindow()
    HideSmallBagView()

    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_TREASURE_BOX )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "ActivitysWindow" )
    bos:writeBool( false )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")

end


--添加一个物品
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, data)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"



    local baseview = AddView( TipBagList, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    --	local selectedbg = AddImageView(baseview, "selectedbg", -3, -2,  92,  92, false, false, false, "png/ui/frames/bag_item_selected.png")
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)

    if (key == nil) then
        return
    end

    XCLOG("data :  " .. json4lua_encode(data))

    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. data.itemId)
    tempItemBaseData = json4lua_decode( jsonStr )

    local itemName = tempItemBaseData.name
    local itemCount = data.count

    local itemUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
    XCLOG("tempItemBaseData.type : " .. tostring(tempItemBaseData.type))
    XCLOG("tempItemBaseData.icon : " .. tostring(tempItemBaseData.icon))
    XCLOG("itemurl : " .. tostring(itemUrl))

    local itemImg = AddImageView(baseview, "item", 6, 7,  74,  74, false, false, false, itemUrl, true)

    local number = AddLabelView( baseview, "numberLabel", 40, 5, 40, 22, AlignRight, LevelFontType, LevelCostFontSize, LevelFontColor, false, "x"..itemCount)
    local nameLabel = AddLabelView( baseview, "nameLabel", 0, 70, ItemWidth, 22, AlignCenter, LevelFontType, LevelCostFontSize, LevelFontColor, false, itemName)

    AddButtonView(baseview, key, 0, 0, ItemWidth, ItemHeight, "OnSmallBagSelectItemClicked", nil, nil, nil, nil, nil, nil, nil, 1)
end

function OnSmallBagSelectItemClicked(self)

    local key = self:getTag()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_SMALL_BAG_SELECT_ID, bis, TipBagWindowName)

    HideSmallBagView()

end



function HideSmallBagView()

    if (TipBagBgView ~= nil) then
        TipBagBgView:setHide(true)
    end
    thisGroup:setHide(true)
end



Equip2BgView = nil
Equip2SmallBgView = nil
Equip2ItemImg = nil
Equip2ItemNameLabel = nil
Equip2ItemLvLabel = nil
Equip2ItemAttribLabels = {}
Equip2ItemSpecialHeroLabels = {}
Equip2HeroList = nil
Equip2HeroListWithRandomAttr = nil
Equip2RandomAttrList = nil
function ShowEquip2Tip(key)

    XCLOG(" in ShowEquip2Tip key : " .. tostring(key))

    thisGroup:setHide(false)

    local fontType24 = "Default-24"
    local fontSize24 = 24
    local fontType20 = "Default-20"
    local fontSize20 = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"


    local width = 409
    local height = 450

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment2", key)
    local baseItem = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local equip2EffectData = GetDataCenterInfoTool("item_equipment2", archiveData.itemId .. "&&baseEffectID")


    local equipLv = GetEquipment2Level(archiveData.xp, baseItem.color, archiveData.starLevel)
    local itemUrl = ITEM_TYPE_TO_RES_PATH[baseItem.type] .. baseItem.icon

    if Equip2BgView == nil then
        Equip2BgView = AddView(MainView, "TipBagBgView", 0, 0, 640, 960, false, false)

        AddImageView(Equip2BgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        AddButtonView(Equip2BgView, "Btn", 0, 0, 640, 960, "HideEquip2TipView", nil, nil, nil, nil, nil, nil, nil, 1)

        Equip2SmallBgView = AddView(Equip2BgView, "smallBagView", 0, 0, width, height, false, false)

        AddImageView(Equip2SmallBgView, "TipBagBg", 0, 0, width, height, false, false, false, "png/ui/generalBackground/small_bag_bg.png")
        AddImageView(Equip2SmallBgView, "TipBagBgLine", 7, 150, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png")
        AddLabelView(Equip2SmallBgView, "titleLabel", 7, 155, 394, 22, AlignCenter, fontType24, fontSize24, FONT_COLOR_WHITE, false, GetMultiLang("ml_MessageLayer&&treasure_special"))

        AddButtonView( Equip2SmallBgView, "CloseBtn", width-40, -17,  58, 54, "HideEquip2TipView", "", 10, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)


        Equip2ItemImg = AddImageView( Equip2SmallBgView, "item1", 37, 31, 91, 91, false, false, false, itemUrl, true)

        Equip2ItemNameLabel = AddLabelView(Equip2SmallBgView, "nameLabel", 37, 110, 91, 22, AlignCenter, fontType20, fontSize20, FONT_COLOR_WHITE, false, baseItem.name)


        Equip2ItemLvLabel = AddLabelView(Equip2SmallBgView, "nameLabel", 163, 30, 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "Lv." .. equipLv)


        local len = 3

        local tmpValue = nil
        local gapY = 26
        for i=1, len do

            Equip2ItemAttribLabels[i] = AddLabelView(Equip2SmallBgView, "effectLabel" .. i, 163, 30 + gapY*i , 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")

            if (equip2EffectData[i] ~= nil) then

                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                Equip2ItemAttribLabels[i]:setText(GetAttribAllInfo(equip2EffectData[i][1], tmpValue))
            end
        end

        Equip2HeroList = Equip2SmallBgView:addControl("scrollview")
        Equip2HeroList:setTag("Equip2HeroList")
        Equip2HeroList:setSize(404, 240)
        Equip2HeroList:setPosition(0, 202)

    else
        Equip2BgView:setHide(false)

        thisGroup:RetainDynamicImage(itemUrl)
        Equip2ItemImg:setDynamicImage(itemUrl)
        Equip2ItemNameLabel:setText(baseItem.name)

        Equip2ItemLvLabel:setText("Lv." .. equipLv)

        local len = 3

        local tmpValue = nil
        local gapY = 25
        for i=1, len do

            if (equip2EffectData[i] ~= nil) then

                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                Equip2ItemAttribLabels[i]:setText(GetAttribAllInfo(equip2EffectData[i][1], tmpValue))

            else
                Equip2ItemAttribLabels[i]:setText("")
            end
        end


        Equip2HeroList:deleteAllSubView()
        Equip2HeroList:scrollToTop()

    end


    local allSpecialId = {}
    local specialCID = GetDataCenterInfoTool("item_equipment2", archiveData.itemId .. "&&specialCID")
    local len = #specialCID
    gapY = 35
    for i=1, len do

        Equip2ItemSpecialHeroLabels[i] = AddLabelView(Equip2SmallBgView, "special" .. i, 42, 190 + gapY*i , 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")
        if (specialCID[i] ~= nil) then

            local specialId = GetDataCenterInfoTool("card_cid_2_id", specialCID[i] .. "&&cardId")[1]
            table.insert(allSpecialId, specialId)
        end
    end

    AddEquip2Heros(Equip2HeroList, allSpecialId, archiveData.itemId)

    local tipPosX = MainView:getWidth()/2 - Equip2SmallBgView:getWidth()/2
    local tipPosY = MainView:getHeight()/2 - Equip2SmallBgView:getHeight()/2
    Equip2SmallBgView:setPosition(tipPosX, tipPosY)

    if Equip2HeroListWithRandomAttr ~= nil then
        Equip2HeroListWithRandomAttr:setHide(true)
    end
    Equip2HeroList:setHide(false)
end

function ShowEquip2TipWithRandomAttr(key)

    XCLOG(" in ShowEquip2TipWithRandomAttr key : " .. tostring(key))
    
    thisGroup:setHide(false)

    local fontType24 = "Default-24"
    local fontSize24 = 24
    local fontType20 = "Default-20"
    local fontSize20 = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"


    local width = 409
    local height = 450

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment2", key)
    XCLOG(" in ShowEquip2TipWithRandomAttr key : " .. tostring(key) .. " archiveData:" .. tostring(json4lua_encode(archiveData)))
    local baseItem = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local equip2EffectData = GetDataCenterInfoTool("item_equipment2", archiveData.itemId .. "&&baseEffectID")


    local equipLv = GetEquipment2Level(archiveData.xp, baseItem.color, archiveData.starLevel)
    local itemUrl = ITEM_TYPE_TO_RES_PATH[baseItem.type] .. baseItem.icon

    if Equip2BgView == nil then
        Equip2BgView = AddView(MainView, "TipBagBgView", 0, 0, 640, 960, false, false)

        AddImageView(Equip2BgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        AddButtonView(Equip2BgView, "Btn", 0, 0, 640, 960, "HideEquip2TipView", nil, nil, nil, nil, nil, nil, nil, 1)

        Equip2SmallBgView = AddView(Equip2BgView, "smallBagView", 0, 0, width, height, false, false)

        AddImageView(Equip2SmallBgView, "TipBagBg", 0, 0, width, height, false, false, false, "png/ui/generalBackground/small_bag_bg.png")
        AddImageView(Equip2SmallBgView, "TipBagBgLine", 7, 255, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png") 
        AddLabelView(Equip2SmallBgView, "titleLabel", 7, 260, 394, 22, AlignCenter, fontType24, fontSize24, FONT_COLOR_WHITE, false, GetMultiLang("ml_MessageLayer&&treasure_special"))

        AddButtonView( Equip2SmallBgView, "CloseBtn", width-40, -17,  58, 54, "HideEquip2TipView", "", 10, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)


        Equip2ItemImg = AddImageView( Equip2SmallBgView, "item1", 37, 31, 91, 91, false, false, false, itemUrl, true)

        Equip2ItemNameLabel = AddLabelView(Equip2SmallBgView, "nameLabel", 37, 110, 91, 22, AlignCenter, fontType20, fontSize20, FONT_COLOR_WHITE, false, baseItem.name)


        Equip2ItemLvLabel = AddLabelView(Equip2SmallBgView, "nameLabel", 163, 30, 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "Lv." .. equipLv)


        local len = 3

        local tmpValue = nil
        local gapY = 26
        for i=1, len do

            Equip2ItemAttribLabels[i] = AddLabelView(Equip2SmallBgView, "effectLabel" .. i, 163, 30 + gapY*i , 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")

            if (equip2EffectData[i] ~= nil) then
                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                Equip2ItemAttribLabels[i]:setText(GetAttribAllInfo(equip2EffectData[i][1], tmpValue))
            end
        end

        Equip2HeroListWithRandomAttr = Equip2SmallBgView:addControl("scrollview")
        Equip2HeroListWithRandomAttr:setTag("Equip2HeroListWithRandomAttr")
        Equip2HeroListWithRandomAttr:setSize(404, 240 - 95)
        Equip2HeroListWithRandomAttr:setPosition(0, 202 + 95)

        -- 
        Equip2RandomAttrList = Equip2SmallBgView:addControl("scrollview")
        Equip2RandomAttrList:setTag("Equip2RandomAttrList")
        --240 - 95 - 30 - 10
        Equip2RandomAttrList:setSize(404, 240 - 135) 
        --202 - 35 - 25
        Equip2RandomAttrList:setPosition(0, 202 - 60)
        Equip2RandomAttrList:setHorizontal()

    else
        Equip2BgView:setHide(false)

        thisGroup:RetainDynamicImage(itemUrl)
        Equip2ItemImg:setDynamicImage(itemUrl)
        Equip2ItemNameLabel:setText(baseItem.name)

        Equip2ItemLvLabel:setText("Lv." .. equipLv)

        local len = 3

        local tmpValue = nil
        local gapY = 25
        for i=1, len do

            if (equip2EffectData[i] ~= nil) then

                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                Equip2ItemAttribLabels[i]:setText(GetAttribAllInfo(equip2EffectData[i][1], tmpValue))

            else
                Equip2ItemAttribLabels[i]:setText("")
            end
        end


        Equip2HeroListWithRandomAttr:deleteAllSubView()
        Equip2HeroListWithRandomAttr:scrollToTop()

        Equip2RandomAttrList:deleteAllSubView()
        Equip2RandomAttrList:scrollToTop()
    end


    local allSpecialId = {}
    local specialCID = GetDataCenterInfoTool("item_equipment2", archiveData.itemId .. "&&specialCID")
    local len = #specialCID
    gapY = 35
    for i=1, len do

        Equip2ItemSpecialHeroLabels[i] = AddLabelView(Equip2SmallBgView, "special" .. i, 42, 190 + gapY*i , 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")
        if (specialCID[i] ~= nil) then

            local specialId = GetDataCenterInfoTool("card_cid_2_id", specialCID[i] .. "&&cardId")[1]
            table.insert(allSpecialId, specialId)
        end
    end
    -- table.insert(allSpecialId, 256)
    -- table.insert(allSpecialId, 296)
    -- table.insert(allSpecialId, 151)
    -- table.insert(allSpecialId, 286)
    AddEquip2Heros(Equip2HeroListWithRandomAttr, allSpecialId, archiveData.itemId)

    local tipPosX = MainView:getWidth()/2 - Equip2SmallBgView:getWidth()/2
    local tipPosY = MainView:getHeight()/2 - Equip2SmallBgView:getHeight()/2

    Equip2SmallBgView:setPosition(tipPosX, tipPosY)

    if Equip2HeroList ~= nil then
        Equip2HeroList:setHide(true)
    end
    Equip2HeroListWithRandomAttr:setHide(false)

    -- fill the Ramdom Attr
    if archiveData.randomAttr ~= nil then
        local gX = 40
        local gY = 5
        -- local attr = json4lua_decode("[[23,368],[8,34],[23,368],[8,34],[23,368],[8,34],[23,368],[8,34],[23,368],[8,34],[23,368],[8,34]]")
        local attr = archiveData.randomAttr
        local randomAttrLen = #attr     
        XCLOG(" in ShowEquip2TipWithRandomAttr archiveData.randomAttr!!! randomAttrLen:" .. tostring(randomAttrLen))
        for i = 1, randomAttrLen do
            -- local tv = GetAttribAllInfo(attr[i][1], attr[i][2])
            local tv = GetAttribAllInfo(archiveData.randomAttr[i][1], archiveData.randomAttr[i][2])
            local xx = gX + (gX + 140) * (math.floor((i - 1) / 3))
            local yy = gY + (gY + 28) * (math.floor((i - 1) % 3))
            XCLOG("in ShowEquip2TipWithRandomAttr archiveData.randomAttr!!! i:" .. tostring(i) .. " tv:[" .. tostring(tv) .. "] xx:" .. xx .. " yy:" .. yy)
            AddLabelView(Equip2RandomAttrList, "titleLabel", xx, yy, 140, 28, AlignLeft, fontType20, fontSize20, FONT_COLOR_GREEN, false, tv)
        end
    end
    Equip2RandomAttrList:setSize(Equip2RandomAttrList:getWidth(), Equip2RandomAttrList:getHeight())
end

function AddEquip2Heros(pv, allSpecialId, trumpId)

    local HeroItemWidth    = 105
    local HeroItemHeight   = 105
    local GapX             = 10
    local GapY             = 50
    local RowHeight        = 105
    local RowWidth         = 565

    local NextItemX        = 0
    local HeroListRowY     = 0
    local HeroIndex        = 0
    local HeroItemOffsetX  = 0
    local HeroItemOffsetY  = 0

    local i = 1
    local j = 1

    HeroItemOffsetX = 37.5
    local len = #allSpecialId

    local k = 0
    for index=1, len do

        k = index

        AddOneEquip2Hero(pv, HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight+43, allSpecialId[k], k, allSpecialId[k], trumpId)

        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX

        j = j + 1

        if (j > 3) then
            HeroItemOffsetX = 37.5
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY

            j = 1
            i = i + 1
        end

    end

	pv:setSize(pv:getWidth(), pv:getHeight())

end

function AddOneEquip2Hero(pv, HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight2,key,ButtonID, cardId, trumpId)

    local HeroItemHeight = HeroItemHeight2 - 43

    local data = GetDataCenterInfoTool("card_base", cardId)

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]
--    local baseview = AddView( Equip2HeroList, key, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight2, false, false )
    local baseview = AddView( pv, key, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight2, false, false )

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

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)
    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then


        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl, true)
    end



    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    if (data.teamId == 1) then
        local SelectPartyIcon = AddImageView(baseview, "partyIcon",58, 0,  46, 46, false, false, false, "png/ui/icons/select_party.png", true)
    elseif (data.teamId == 2) then
        local NoneSelectPartyIcon = AddImageView(baseview, "partyIcon2",58, 0,  46, 46, false, false, false, "png/ui/icons/leader_brand_small.png", true)
    end



    local heroName = GetDataCenterInfoTool("card_base", key .. "&&name")
    --AddLabelView(baseview, "special" .. key, 0, HeroItemHeight , HeroItemWidth, 22, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, heroName)
    local rtText = AddRichTextView( baseview, "special"..key, 0, HeroItemHeight, HeroItemWidth, 22, false,"Default-20", 20, FONT_COLOR_WHITE, false, "")
    rtText:rtClear()
    local rtHeight = rtText:rtAppendText(heroName, "Default-20", 20 , "ffffffff", "")
    rtText:setSize(rtText:getWidth(),rtHeight)
    
    local specialEquip = GetDataCenterInfoTool("card_base", key .. "&&specialEquip")
    XCLOG(">>> specialEquip " .. tostring(specialEquip))

    local info = ""
    local len2 = #specialEquip
    for j=1, len2 do

        if (specialEquip[j][1] == trumpId) then
            info = GetAttribAllInfo(specialEquip[j][2], specialEquip[j][3])
            break
        end
    end
    AddLabelView(baseview, "special" .. key, 0, HeroItemHeight + rtHeight , HeroItemWidth, 22, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, info)

end



function HideEquip2TipView()

    if (Equip2BgView ~= nil) then
        Equip2BgView:setHide(true)
    end

    thisGroup:setHide(true)
end

-------------------------------------------
CleverAnimalBgView = nil
CleverAnimalSmallBgView = nil
CleverAnimalItemImg = nil
CleverAnimalItemNameLabel = nil
CleverAnimalItemLvLabel = nil
CleverAnimalItemAttribLabels = {}
CleverAnimalItemSpecialHeroLabels = {}
CleverAnimalHeroList = nil
SpecialHeroOffsetY = 0
function ShowCleverAnimalTip(key)
    XCLOG(" in ShowCleverAnimalTip key : " .. tostring(key))

    thisGroup:setHide(false)

    local fontType24 = "Default-24"
    local fontSize24 = 24
    local fontType20 = "Default-20"
    local fontSize20 = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"


    local width = 470
    local height = 700

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", key)
    local baseItem = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local equip2EffectData = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&baseEffect")
    local tmpValue = nil
    local tmpAddValue = nil
    local tmpText = ""

    local equipLv = GetCleverAnimalLevel(archiveData.xp, baseItem.color)
    local itemUrl = ITEM_TYPE_TO_RES_PATH[baseItem.type] .. baseItem.icon

    if CleverAnimalBgView == nil then
        CleverAnimalBgView = AddView(MainView, "TipBagBgView", 0, 0, 640, 960, false, false)

        AddImageView(CleverAnimalBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")
        AddButtonView(CleverAnimalBgView, "Btn", 0, 0, 640, 960, "HideCleverAnimalTipView", nil, nil, nil, nil, nil, nil, nil, 1)

        CleverAnimalSmallBgView = AddView(CleverAnimalBgView, "smallBagView", 0, 0, width, height, false, false)
        AddImageView(CleverAnimalSmallBgView, "TipBagBg", 0, 0, width, height, false, false, false, "png/ui/generalBackground/small_bag_bg.png")
        CleverAnimalItemImg = AddImageView( CleverAnimalSmallBgView, "item1", 37, 31, 91, 91, false, false, false, itemUrl, true)
        CleverAnimalItemNameLabel = AddLabelView(CleverAnimalSmallBgView, "nameLabel", 37, 115, 91, 22, AlignCenter, fontType20, fontSize20, FONT_COLOR_WHITE, false, baseItem.name)
        CleverAnimalItemLvLabel = AddLabelView(CleverAnimalSmallBgView, "nameLabel", 163, 30, 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "Lv." .. equipLv)
        AddButtonView( CleverAnimalSmallBgView, "CloseBtn", width-40, -17,  58, 54, "HideCleverAnimalTipView", "", 10, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)
        
        local offX = 163
        local offY = 60
        for i=1,3 do
            CleverAnimalItemAttribLabels[i] = AddLabelView(CleverAnimalSmallBgView, "nameLabel", offX, offY, 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")
            -- offX = offX + 150
            -- if i == 2 then
            --     offX = 163
            offY = offY + 30
            --end
        end
        for i=1,3 do
            if (equip2EffectData[i] ~= nil) then
                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                tmpText = GetAttribAllInfo(equip2EffectData[i][1], tmpValue)
                
                CleverAnimalItemAttribLabels[i]:setHide(false)
                CleverAnimalItemAttribLabels[i]:setText(tmpText)
            else
                CleverAnimalItemAttribLabels[i]:setHide(true)
                CleverAnimalItemAttribLabels[i]:setText("")
            end
        end
        
        CleverAnimalHeroList = CleverAnimalSmallBgView:addControl("scrollview")
        CleverAnimalHeroList:setTag("CleverAnimalList")
        CleverAnimalHeroList:setSize(width, 535)
        CleverAnimalHeroList:setPosition(0, 150)
    else
        CleverAnimalBgView:setHide(false)
         
        thisGroup:RetainDynamicImage(itemUrl)
        CleverAnimalItemImg:setDynamicImage(itemUrl)
        CleverAnimalItemNameLabel:setText(baseItem.name)

        CleverAnimalItemLvLabel:setText("Lv." .. equipLv)
        for i=1,3 do
            if (equip2EffectData[i] ~= nil) then
                tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv
                tmpText = GetAttribAllInfo(equip2EffectData[i][1], tmpValue)
                CleverAnimalItemAttribLabels[i]:setHide(false)
                CleverAnimalItemAttribLabels[i]:setText(tmpText)
            else
                CleverAnimalItemAttribLabels[i]:setHide(true)
                CleverAnimalItemAttribLabels[i]:setText("")
            end
        end

        CleverAnimalHeroList:deleteAllSubView()
        CleverAnimalHeroList:scrollToTop()

    end

    AddArrayPositionView(key)

    local allSpecialId = {}
    local specialCID = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&specialCID")
    local len = #specialCID
    gapY = 35
    for i=1, len do

        CleverAnimalItemSpecialHeroLabels[i] = AddLabelView(CleverAnimalSmallBgView, "special" .. i, 42, 190 + gapY*i , 91, 22, AlignLeft, fontType20, fontSize20, FONT_COLOR_WHITE, false, "")
        if (specialCID[i] ~= nil) then

            local specialId = GetDataCenterInfoTool("card_cid_2_id", specialCID[i] .. "&&cardId")[1]
            table.insert(allSpecialId, specialId)
        end
    end

    AddCleverAnimalHeros(allSpecialId, archiveData.itemId)


    local tipPosX = MainView:getWidth()/2 - CleverAnimalSmallBgView:getWidth()/2
    local tipPosY = MainView:getHeight()/2 - CleverAnimalSmallBgView:getHeight()/2

    CleverAnimalSmallBgView:setPosition(tipPosX, tipPosY)
end

function AddArrayPositionView(archiveId)
    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", archiveId)
    local itemId = archiveData.itemId
    AddImageView(CleverAnimalHeroList, "TipBagBgLine", 30, 10, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png")
    AddLabelView(CleverAnimalHeroList, "titleLabel", 30, 12, 394, 22, AlignCenter, "Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_LingShouWindow&&positionAdd"))
    local animalEffectData = GetDataCenterInfoTool("item_lingshou", itemId .. "&&formationEffect")
    local offX = 70
    local gapX = 10
    local len = #animalEffectData
    local positionImg = {}

    for i=1, 5 do
        positionImg[i] = AddImageView(CleverAnimalHeroList, "position", offX, 55, 54, 54, false, false, false, "png/ui/icons/zhihui.png")
        AddLabelView(CleverAnimalHeroList, "titleLabel", offX+16, 69, 20, 22, AlignCenter, "Default-24", 24, FONT_COLOR_RED, false, i)        
        offX = offX + 54 + gapX
    end
    thisGroup:RetainImage("png/ui/icons/liangqi.png")
    for i=1, len do
        if (animalEffectData[i] ~= nil) then
            positionImg[animalEffectData[i][1]]:setImage("png/ui/icons/liangqi.png")
        end
    end
    local offY = 120
    local gapY = 15
    local tmpValue = nil
    local tmpAddValue = nil
    local tmpText   = ""
    local position = 0
    for i=1, len do
        XCLOG("animalEffectData[i]........" .. i)
        if (animalEffectData[i] ~= nil) then
            XCLOG("animalEffectData[i] ~= nil")
            position = animalEffectData[i][1]
            tmpValue = animalEffectData[i][3] + animalEffectData[i][4] * archiveData.upgrade
            tmpText = GetAttribAllInfo(animalEffectData[i][2], tmpValue)
            tmpText = position .. " " .. tmpText
            AddLabelView(CleverAnimalHeroList, "titleLabel", 90, offY, 300, 22, AlignCenter, "Default-24", 24, FONT_COLOR_WHITE, false, tmpText)        
            offY = offY + 22 + gapY
        end
    end
  
    AddImageView(CleverAnimalHeroList, "TipBagBgLine2", 30, offY+10, 394, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png")
    AddLabelView(CleverAnimalHeroList, "titleLabel2", 30, offY+12, 394, 22, AlignCenter, "Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_LingShouWindow&&effectAdd"))
    SpecialHeroOffsetY =  offY+50
end

function AddCleverAnimalHeros(allSpecialId, trumpId)

    local HeroItemWidth    = 105
    local HeroItemHeight   = 105
    local GapX             = 30
    local GapY             = 75
    local RowHeight        = 105
    local RowWidth         = 565

    local NextItemX        = 0
    local HeroListRowY     = 0
    local HeroIndex        = 0
    local HeroItemOffsetX  = 0
    local HeroItemOffsetY  = 0


    local i = 1
    local j = 1

    HeroItemOffsetX = 37.5
    local len = #allSpecialId

    local k = 0
    for index=1, len do

        k = index

        AddOneCleverAnimalHero(SpecialHeroOffsetY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight+70, allSpecialId[k], k, allSpecialId[k], trumpId)
       
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX

         j = j + 1

        if (j > 3) then
            HeroItemOffsetX = 37.5
            SpecialHeroOffsetY = SpecialHeroOffsetY + HeroItemHeight + GapY

             j = 1
             i = i + 1
         end

    end

    CleverAnimalHeroList:setSize(CleverAnimalHeroList:getWidth(), CleverAnimalHeroList:getHeight())


end

function AddOneCleverAnimalHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight2,key,ButtonID, cardId, trumpId)

    local HeroItemHeight = HeroItemHeight2 - 70

    local data = GetDataCenterInfoTool("card_base", cardId)

    local dataType = CARD_ELEMENT_DICT[data.elementAttr]
    local baseview = AddView( CleverAnimalHeroList, key, HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight2, false, false )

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

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl, true)
    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl, true)
    end



    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl, true)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
    if (data.teamId == 1) then
        local SelectPartyIcon = AddImageView(baseview, "partyIcon",58, 0,  46, 46, false, false, false, "png/ui/icons/select_party.png", true)
    elseif (data.teamId == 2) then
        local NoneSelectPartyIcon = AddImageView(baseview, "partyIcon2",58, 0,  46, 46, false, false, false, "png/ui/icons/leader_brand_small.png", true)
    end



    local heroName = GetDataCenterInfoTool("card_base", key .. "&&name")
    --AddLabelView(baseview, "special" .. key, 0, HeroItemHeight , HeroItemWidth, 22, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, heroName)
    local rtText = AddRichTextView( baseview, "special"..key, 0, HeroItemWidth, HeroItemWidth, 22, false,"Default-20", 20, FONT_COLOR_WHITE, false, "")
    rtText:rtClear()
    local rtHeight = rtText:rtAppendText(heroName, "Default-20", 20 , "ffffffff", "")
    rtText:setSize(rtText:getWidth(),rtHeight)
    
    local cardCid = data.cid
    local specialAnimal = GetDataCenterInfoTool("card_cid_2_id", cardCid .. "&&specialLingshou")
    -- local specialEquip = GetDataCenterInfoTool("card_base", key .. "&&specialEquip")
     XCLOG(">>> specialEquip " .. tostring(specialAnimal))

    local info = ""
    local len2 = #specialAnimal
    for j=1, len2 do

        if (tonumber(specialAnimal[j][1]) == tonumber(trumpId)) then
            info = GetAttribAllInfo(specialAnimal[j][2], specialAnimal[j][3])
            break
        end
    end
    AddLabelView(baseview, "special" .. key, 0, HeroItemWidth+rtHeight , HeroItemWidth, 22, AlignCenter, "Default-20", 20, FONT_COLOR_WHITE, false, info)


end

function HideCleverAnimalTipView()

    if (CleverAnimalBgView ~= nil) then
        CleverAnimalBgView:setHide(true)
    end

    thisGroup:setHide(true)
end

-------------------------------------------
VipBgView = nil
VipSmallBgView = nil
VipTipCloseBtn = nil
function ShowVipLevelUp(vipLevel)

    thisGroup:setHide(false)

    local width = 485
    local height = 273

    if VipBgView == nil then

        VipBgView = AddView(MainView, "VipBgView", 0, 0, 640, 960, false, false)
        AddImageView(VipBgView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        VipSmallBgView = AddView(VipBgView, "VipSmallBgView", 0, 0, width, height, false, false)
        AddImageView(VipSmallBgView, "TipBgImg", 0, 0, width, height, false, false, false, "png/ui/windows/VipWindow/vip_tip_bg.png")
        AddImageView(VipSmallBgView, "TipTitleImg", -22, -60, 530, 144, false, false, false, "png/ui/windows/VipWindow/vip_tip_title.png")
        AddImageView(VipSmallBgView, "TipInfoImg", 66, 113, 353, 35, false, false, false, "png/ui/windows/VipWindow/vip_tip_info.png")

        VipLevelImg = AddImageView(VipSmallBgView, "VipLevelImg", 315, -1, 221, 101, false, false, false, "png/ui/windows/VipWindow/vip_tip_level_" .. vipLevel .. ".png")

        AddButtonView( VipSmallBgView, "btn", 94, 185,  297, 72, "GoVipWindow", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MessageLayer&&go_to_check"), "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png", 0)

        VipTipCloseBtn = AddButtonView( VipBgView, "btn", 500, 270,  90, 90, "VipTipCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else

        VipBgView:setHide(false)

        local vipLevelUrl = "png/ui/windows/VipWindow/vip_tip_level_" .. vipLevel .. ".png"
        thisGroup:RetainImage(vipLevelUrl)
        VipLevelImg:setImage(vipLevelUrl)
    end

    if (vipLevel > 1) then
        VipTipCloseBtn:setHide(false)
    else
        VipTipCloseBtn:setHide(true)
    end


    local tipPosX = MainView:getWidth()/2 - VipSmallBgView:getWidth()/2
    local tipPosY = MainView:getHeight()/2 - VipSmallBgView:getHeight()/2

    VipSmallBgView:setPosition(tipPosX, tipPosY)

end

function GoVipWindow()

    if (VipBgView ~= nil) then
        VipBgView:setHide(true)
    end

    thisGroup:setHide(true)

    showWindow("VipWindow", true)

end


function VipTipCloseClick()

    if (VipBgView ~= nil) then
        VipBgView:setHide(true)
    end

    thisGroup:setHide(true)

end


ImproveFightView = nil
ImproveFightSmallView = nil
ImproveFightBtnView = nil
ImproveFightCloseBtn = nil
ImproveFightLabel = nil
ImproveFightViewShowFlag = false
ImproveFightGroupCanShowFlag = true
ThisGroupCanHideFlag = true
--战力提升 浮动窗口
function ShowImproveFightView(ImproveFightType, ImproveFightData)


    if (ImproveFightType ~= nil) then
        --判断是否可显示
        local tmpFlag = CheckImproveFightViewShow(ImproveFightType, ImproveFightData, LoseBattleFlag)
        if (tmpFlag == false) then
            return
        end

        ImproveFightViewShowFlag = tmpFlag
    end

    XCLOG(" >>>>>>> 1  ")



    local dealySeconds = 0.5
    if (LoseBattleFlag == true) then
        dealySeconds = 0.1
    end
    MainView:setDelayEvent(dealySeconds, "ShowImproveFightView2", 0)
end

function ShowImproveFightView2(ImproveFightType, ImproveFightData)

    XCLOG("ImproveFightNeedShoWBtn000 : " .. tostring(json4lua_encode(ImproveFightNeedShoWBtn)))
    --此group不可显示tip
    if (ImproveFightGroupCanShowFlag == false) then
        return
    end

    XCLOG("ImproveFightNeedShoWBtn111 : " .. tostring(json4lua_encode(ImproveFightNeedShoWBtn)))

    ThisGroupCanHideFlag = false

    thisGroup:setHide(false)
    if (ImproveFightBtnData == nil) then
        InitImproveFightBtnData()
    end
    local arr = ChangeArrDataOnImproveFight(ImproveFightNeedShoWBtn)
    local width = 610
    local height = 228
    if #arr > 2 then
        height = 357
    end

    if ImproveFightView == nil then

        ImproveFightView = AddView(MainView, "ImproveFightView", 0, 0, 640, 960, false, false)
        AddImageView(ImproveFightView, "blackBg", 0, -5, 640, 970, false, false, false, "png/ui/windows/EquipmentWindow/black_bg.png")

        ImproveFightSmallView = AddView(ImproveFightView, "ImproveFightSmallView", 0, 0, width, height, false, false)
        ImproveFightTopBg = AddImageView(ImproveFightSmallView, "SmallBgTop", -16, 0, width+16, 98, false, false, false, "png/ui/generalBackground/improve_fight_bg_t.png")
        ImproveFightCenterBg = AddImageView(ImproveFightSmallView, "SmallBgCenter", 0, 98, width, height-98-41, false, false, false, "png/ui/generalBackground/improve_fight_bg_c.png")
        ImproveFightBottomBg = AddImageView(ImproveFightSmallView, "SmallBgBottom", 0, height-44, width, 44, false, false, false, "png/ui/generalBackground/improve_fight_bg_b.png")

        ImproveFightLabel = AddLabelView(ImproveFightSmallView, "ImproveFightLabel" , 140, 64, width, 25, AlignLeft,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_MessageLayer&&improve_fight_label"))

        ImproveFightBtnView = AddView(ImproveFightSmallView, "ImproveFightBtnView", 0, 0, width, height, false, false)

        AddButtonView( VipSmallBgView, "btn", 94, 185,  297, 72, "GoVipWindow", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_MessageLayer&&go_to_check"), "png/ui/windows/ActivitysWindow/Exchange/exchangeBg.png", "png/ui/windows/ActivitysWindow/Exchange/exchangeBg_on.png", 0)

        ImproveFightCloseBtn = AddButtonView( ImproveFightSmallView, "btn", 537, 29,  90, 90, "ImproveFightCloseClick", "", 24, "ffffffff", false, "", "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png", 0)

    else
        ImproveFightView:setHide(false)
        ImproveFightSmallView:setSize(width, height)
        ImproveFightCenterBg:setSize(width, height-98-41)
        ImproveFightBottomBg:setY(height-44)
    end

    if (ImproveFightViewMoveFlag ~= true) then
        ImproveFightSmallView:setY(970)
    end

    

    AddImporveFightBtns(arr)

    local tipPosX = MainView:getWidth()/2 - ImproveFightSmallView:getWidth()/2
    local tipPosY = MainView:getHeight() - ImproveFightSmallView:getHeight() - 5

    --ImproveFightSmallView:setPosition(tipPosX, tipPosY)
    ImproveFightViewMoveShow(tipPosX, tipPosY)
end


ImproveFightBtnData = nil
function InitImproveFightBtnData(  )
	ImproveFightBtnData = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT].btnUrl1 = "png/ui/windows/HeroManagerWindow/equipButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT].btnUrl2 = "png/ui/windows/HeroManagerWindow/equipButton_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip2")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT].openWindow = "EquipmentWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT].sortId = 1

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP].btnUrl1 = "png/ui/windows/HeroManagerWindow/trumpButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP].btnUrl2 = "png/ui/windows/HeroManagerWindow/trumpButton_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip3")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP].openWindow = "TrumpWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_TRUMP].sortId = 2

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE].btnUrl1 = "png/ui/windows/HeroManagerWindow/upgradeSkillButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE].btnUrl2 = "png/ui/windows/HeroManagerWindow/upgradeSkillButton_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip4")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE].openWindow = "SkillUpgradeWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SKILL_UPGRADE].sortId = 3

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT].btnUrl1 = "png/ui/windows/HeroManagerWindow/equipUpgradeButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT].btnUrl2 = "png/ui/windows/HeroManagerWindow/equipUpgradeButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip5")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT].openWindow = "EquipmentWindowUpgrade"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT].sortId = 7

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC].btnUrl1 = "png/ui/windows/HeroManagerWindow/addMagicButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC].btnUrl2 = "png/ui/windows/HeroManagerWindow/addMagicButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip6")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC].openWindow = "EquipmentWindowMagic"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_MAGIC].sortId = 8

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM].btnUrl1 = "png/ui/windows/HeroManagerWindow/equipButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM].btnUrl2 = "png/ui/windows/HeroManagerWindow/equipButton_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip7")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM].openWindow = "EquipmentWindowGem"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_ADD_GEM].sortId = 1

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO].btnUrl1 = "png/ui/windows/HeroManagerWindow/upgradeHeroButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO].btnUrl2 = "png/ui/windows/HeroManagerWindow/upgradeHeroButton_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip8")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO].openWindow = "UpgradeHeroWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_UPGRADE_HERO].sortId = 4

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO].btnUrl1 = "png/ui/windows/HeroFullInfoWindow/upgrade_hero_button.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO].btnUrl2 = "png/ui/windows/HeroFullInfoWindow/upgrade_hero_button_on.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip9")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO].openWindow = "SwallowHeroWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_SWALLOW_HERO].sortId = 6

	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO] = {}
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO].btnUrl1 = "png/ui/windows/HeroManagerWindow/callHeroButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO].btnUrl2 = "png/ui/windows/HeroManagerWindow/callHeroButton.png"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip10")
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO].openWindow = "CallHeroWindow"
	ImproveFightBtnData[IMPROVE_FIGHT_TIP_CALL_HERO].sortId = 5

    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE] = {}
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE].btnUrl1 = "png/ui/windows/HeroManagerWindow/upgradeHeroButton.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE].btnUrl2 = "png/ui/windows/HeroManagerWindow/upgradeHeroButton_on.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip8")
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE].openWindow = "UpgradeHeroWindow1"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE].sortId = 1

    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING] = {}
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING].btnUrl1 = "png/ui/windows/HeroManagerWindow/heroTrainingButton.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING].btnUrl2 = "png/ui/windows/HeroManagerWindow/heroTrainingButton_on.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip8")
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING].openWindow = "HeroTrainingWindow"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING].sortId = 2

    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH] = {}
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH].btnUrl1 = "png/ui/windows/HeroManagerWindow/heroBreakThroughButton.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH].btnUrl2 = "png/ui/windows/HeroManagerWindow/heroBreakThroughButton_on.png"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH].titleText = GetMultiLang("ml_MessageLayer2&&upFightTip8")
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH].openWindow = "HeroBreakthroughWindow"
    ImproveFightBtnData[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH].sortId = 3

end


function ImproveFightCloseClick()
    if (LoseBattleFlag == true) then
        local bos = ByteArrayOutputStream()
        bos:writeInt(0)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_UP_FIGHT_CALLBACK, bis, LoseBattleCallbackWindow, true)
    end
    ImproveFightClose()
end


ImproveFightViewMoveFlag = false
function ImproveFightViewMoveShow(targetX, targetY)

    if (ImproveFightViewMoveFlag == true) then
        return
    end

    ImproveFightViewMoveFlag = true
    ImproveFightSmallView:setPositionTrans(targetX, targetY+240, targetX, targetY, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "ImproveFightViewMoveEnd", 0)

end

function ImproveFightViewMoveEnd()
    ImproveFightViewMoveFlag = false
end


--添加提升战力按钮
function AddImporveFightBtns(arr)

    local width = 610
    local height = 228

    local btnW = 245
    local btnH = 119
    local tmpGapX = 20
    local tmpGapY = 10

    ImproveFightBtnView:deleteAllSubView()

    XCLOG("ImproveFightNeedShoWBtn : " .. tostring(json4lua_encode(ImproveFightNeedShoWBtn)))
    
    local len = #arr
    local OffX = 40
    local OffY = 99
    if len == 1 then
        local data = ImproveFightBtnData[arr[1].key]
        AddButtonView( ImproveFightBtnView, data.openWindow, (width-btnW)/2, height-btnH-tmpGapY, btnW, btnH, "ImproveFightPressed", "", 10, ffffffff, false, "", data.btnUrl1, data.btnUrl2, 0)
        ImproveFightLabel:setText(data.titleText)
    else
        -- ImproveFightLabel:setText(arr[1].titleText)
        for i,v in ipairs(arr) do
            local data = ImproveFightBtnData[arr[i].key]
            AddButtonView( ImproveFightBtnView, data.openWindow, OffX, OffY, btnW, btnH, "ImproveFightPressed", "", 10, ffffffff, false, "", data.btnUrl1, data.btnUrl2, 0)
            OffX = OffX + 285
            if i %2 == 0 then
                OffX = 40
                OffY = OffY + btnH + tmpGapY
            end
        end
        -- local data = ImproveFightBtnData[arr[1].key]
        -- AddButtonView( ImproveFightBtnView, data.openWindow, width/2 - btnW - tmpGapX, height-btnH-tmpGapY, btnW, btnH, "ImproveFightPressed", "", 10, ffffffff, false, "", data.btnUrl1, data.btnUrl2, 0)
        -- ImproveFightLabel:setText(data.titleText)

        -- data = ImproveFightBtnData[arr[2].key]
        -- AddButtonView( ImproveFightBtnView, data.openWindow, width/2 + tmpGapX, height-btnH-tmpGapY, btnW, btnH, "ImproveFightPressed", "", 10, ffffffff, false, "", data.btnUrl1, data.btnUrl2, 0)
    end


end

--点击提升战力按钮
function ImproveFightPressed(btn)

    local openWindowName = tostring(btn:getTag())
    local addToStack = true
    local data = nil

    if (openWindowName == "EquipmentWindowGem") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_GEM]
        sendEvent( EVENT_JUMP_TO_EQUIP_GEM, nil, "EquipmentWindow", true)
        openWindowName = "EquipmentWindow"

    elseif (openWindowName == "EquipmentWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT]
        sendEvent( EVENT_ADD_EMPTY_EQUIP, nil, "EquipmentWindow", true)
        openWindowName = "EquipmentWindow"

    elseif (openWindowName == "EquipmentWindowMagic") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_MAGIC]
        sendEvent( EVENT_JUMP_TO_EQUIP_MAGIC, nil, "EquipmentWindow", true)
        openWindowName = "EquipmentWindow"

    elseif (openWindowName == "EquipmentWindowUpgrade") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT]
        sendEvent( EVENT_SHOW_UPGRADE_EQUIP, nil, "EquipmentWindow", true)
        openWindowName = "EquipmentWindow"

    elseif (openWindowName == "UpgradeHeroWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_UPGRADE_HERO]
        SendUpgradeHeroId()
        openWindowName = "UpgradeHeroWindow"
        addToStack = false
    elseif (openWindowName == "UpgradeHeroWindow1") then
        SetAllHeroWindoMode("UpgradeHeroWindow")
        openWindowName = "AllHerosWindow"
        addToStack = false
    elseif openWindowName == "HeroTrainingWindow" then
        SetAllHeroWindoMode("HeroTrainingWindow")
        openWindowName = "AllHerosWindow"
        addToStack = false
    elseif openWindowName == "HeroTrainingWindow" then
        SetAllHeroWindoMode("HeroTrainingWindow")
        openWindowName = "AllHerosWindow"
        addToStack = false
    elseif (openWindowName == "SwallowHeroWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SWALLOW_HERO]
        SetAllHeroWindoMode("SwallowHeroWindow")
        openWindowName = "AllHerosWindow"

    elseif (openWindowName == "TrumpWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_TRUMP]

    elseif (openWindowName == "SkillUpgradeWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SKILL_UPGRADE]

    elseif (openWindowName == "CallHeroWindow") then
        data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_CALL_HERO]

    end

    XCLOG("openWindowName ::::  " .. tostring(openWindowName))
    XCLOG("LoseBattleFlag : " .. tostring(LoseBattleFlag))
    -- HideArenaView()
    if (LoseBattleFlag == true) then
        SendEventToOpenWindow(openWindowName)
    else
        ShowWindowByName(openWindowName, addToStack)
    end

    ImproveFightClose()
end
function HideArenaView( )
	XCLOG("HideArenaView")
	local window = UI:FindGroup("Arena")
	if window:isHide() == false then
		local bos = ByteArrayOutputStream()
        bos:writeUTF8( "UIMainFrame" )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
		sendEvent(EVENT_OPEN_VIEW,bis,"UIMainView")
		sendEvent(EVENT_HIDE_ARENA_VIEW,nil,"Arena",true)
	end
end

function SendEventToOpenWindow(openWindowName)
    local bos = ByteArrayOutputStream()
    bos:writeInt(1)
    bos:writeUTF8( openWindowName )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_UP_FIGHT_CALLBACK, bis, LoseBattleCallbackWindow, true)
end

function SendUpgradeHeroId()

    local data = ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_UPGRADE_HERO]
    local starlevel = DataCenterGetUserArchiveObjectString("card_base&&"..data.heroId.."&&starLevel")
    starlevel = tonumber(starlevel)
    local heroId = data.heroId
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&maxCardStarLevelInServer")
    local CurOpenStarLevel
    if json == nil then
        CurOpenStarLevel = 5
    else
        local tmpInfo = json4lua_decode(json)
        CurOpenStarLevel = tmpInfo.value
    end
    XCLOG("OK SHOW STAR LEVEL " ..data.starLevel .. "   " .. CurOpenStarLevel )
    if starlevel >= CurOpenStarLevel then
        ShowFloatMessage(GetMultiLang("ml_AllHerosWindow&&card_can_not_upgrade"),1)
        return
    end
   
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( heroId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "UpgradeHeroWindow" )
end

function SetAllHeroWindoMode(windowMode)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowMode )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")
end

ImproveFightNeedShoWBtn = {}
--战力提升  等级限制
function CheckImproveFightViewShow(ImproveFightType, ImproveFightData, canShowFlag)

    local playerLevel = GetDataCenterInfoTool("UserArchive&&player_info", "level")
    XCLOG("ImproveFightType : " .. tostring(ImproveFightType))

    if (LoseBattleFlag == true) then
        SetLoseBattleCallbackWindow(ImproveFightData)
    end

    --穿装备
    if (ImproveFightType == IMPROVE_FIGHT_TIP_ADD_EQUIPMENT) then
        if (canShowFlag == true or (playerLevel >= 3 and playerLevel <= 5)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_EQUIPMENT] = ImproveFightData
            return true
        end

	--穿宝物
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_ADD_TRUMP) then
        if (canShowFlag == true or (playerLevel >= 15 and playerLevel <= 30)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_TRUMP] = ImproveFightData
            return true
        end

    --升级技能
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_SKILL_UPGRADE) then
        if (canShowFlag == true or (playerLevel >= 21 and playerLevel <= 25)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SKILL_UPGRADE] = ImproveFightData
            return true
        end

	--升级装备
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT) then
        if (canShowFlag == true or (playerLevel >= 6 and playerLevel <= 9)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_UPGRADE_EQUIPMENT] = ImproveFightData
            return true
        end

    --附灵
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_ADD_MAGIC) then
        if (canShowFlag == true or (playerLevel >= 30 and playerLevel <= 40)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_MAGIC] = ImproveFightData
            return true
        end

	--镶嵌宝石
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_ADD_GEM) then
        if (canShowFlag == true or (playerLevel >= 9 and playerLevel <= 40)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_ADD_GEM] = ImproveFightData
            return true
        end

    --升星
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_UPGRADE_HERO) then
        if (canShowFlag == true or (playerLevel >= 2 and playerLevel <= 100)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_UPGRADE_HERO] = ImproveFightData
            return true
        end
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE) then
        if (canShowFlag == true or (playerLevel >= 2 )) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SELECT_HERO_UPGRADE] = ImproveFightData
            return true
        end
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING) then
        if (canShowFlag == true or (playerLevel >= 22 )) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SELECT_HERO_TRAINING] = ImproveFightData
            return true
        end
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH) then
        if (canShowFlag == true or (playerLevel >= 23 )) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SELECT_HERO_BRAKTHROUGH] = ImproveFightData
            return true
        end
        

    --吞噬
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_SWALLOW_HERO) then
        if (canShowFlag == true or (playerLevel >= 2 and playerLevel <= 20)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_SWALLOW_HERO] = ImproveFightData
            return true
        end

    --武侠召唤
    elseif (ImproveFightType == IMPROVE_FIGHT_TIP_CALL_HERO) then
        if (canShowFlag == true or (playerLevel >= 2 and playerLevel <= 70)) then
            ImproveFightNeedShoWBtn[IMPROVE_FIGHT_TIP_CALL_HERO] = ImproveFightData
            return true
        end

    end


    return false

end

LoseBattleCallbackWindow = nil
function SetLoseBattleCallbackWindow(data)

    if (data.openWindow ~= nil) then
        LoseBattleCallbackWindow = data.openWindow
    end

end


function CheckImproveFightGroupCanShow()

    XCLOG(" in CheckImproveFightGroupCanShow")
    XCLOG(" ImproveFightGroupCanShowFlag : " .. tostring(ImproveFightGroupCanShowFlag))
    XCLOG(" ImproveFightViewShowFlag : " .. tostring(ImproveFightViewShowFlag))
    if (ImproveFightGroupCanShowFlag == true) then
        if (ImproveFightViewShowFlag == true) then
            ShowImproveFightView()
        end

    else
        if (ImproveFightView ~= nil) then
            ImproveFightView:setHide(true)
        end

        ThisGroupCanHideFlag = true
        HideGroup()

    end

end


function ChangeArrDataOnImproveFight(data)
    local tmpTable = {}

    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            if (tmpTable[tostring(ImproveFightBtnData[key].sortId)] == nil) then
                tmpTable[tostring(ImproveFightBtnData[key].sortId)] = 1
                arr[index] = {}
                arr[index].key = key
                arr[index].value = value
                arr[index].sortId = ImproveFightBtnData[key].sortId
                index = index + 1
            end
        end

        table.sort(arr, SortItemFunc)
    end

    return arr

end


function SortItemFunc(a, b)
    XCLOG("|||| a : " .. tostring(json4lua_encode(a)))
    XCLOG("|||| b : " .. tostring(json4lua_encode(b)))

    return a.sortId < b.sortId
end


function ImproveFightClose()

    if (ImproveFightView ~= nil) then
        ImproveFightView:setHide(true)
    end

    ImproveFightViewShowFlag = false
    ThisGroupCanHideFlag = true

    HideGroup()

    ImproveFightNeedShoWBtn = nil
    ImproveFightNeedShoWBtn = {}

    LoseBattleFlag = false
    LoseBattleCallbackWindow = nil

end

-- *************************************************
--  显示英雄详细信息界面的  跳转各个功能 面板
-- *************************************************

function ShowImproveHeroPanel( )
	MainView_CloseImproveButtonViewButton:setHide(false)
	MainView_ImproveButtonView:setHide(false)
	MainView_ImproveHeroButton:setHide(false)
	MainView_BGMask:setHide(false)
	
	ShowLevelLockInfo()
end

--为按钮上添加解锁等级
function ShowLevelLockInfo()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	local userLevel = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelUpgradeStar&&value")
	local requiredLevelUpgrade = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelTraining&&value")
	local requiredLevelTraining = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelBreakthrough&&value")
	local requiredLevelBreak = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelBuySprit&&value")
	local requiredLevelBuySprit = json4lua_decode( json )
	
	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelResetProfession&&value")
	local requiredLevelChangeType = json4lua_decode( json )

	json = DataCenterGetUserArchiveObjectString("global_setting&&requireLevelUpgradeSkill&&value")
	local requiredLevelUpSkill = json4lua_decode(json)
	
    local practiceInternalOpenLevel = GetGlobalSettingsValueByKey("cardKungfuRequireLevel")
    local practiceInternalShowLevel = GetGlobalSettingsValueByKey("cardKungfuRequireShowLevel")
	--升星进阶
	if userLevel<requiredLevelUpgrade then
		MainView_ImproveButtonView_UpgradeHeroButtonContainer_UpgradeHeroButton:setTouchEnable(0)
		MainView_ImproveButtonView_UpgradeHeroButtonLockTf:setHide(false)
		MainView_ImproveButtonView_UpgradeHeroButtonLockTf:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelUpgrade) ))
		MainView_ImproveButtonView_UpgradeHeroButtonContainer:enableBrightnessDecay( 0.4 )
	else
		MainView_ImproveButtonView_UpgradeHeroButtonContainer_UpgradeHeroButton:setTouchEnable(1)
		MainView_ImproveButtonView_UpgradeHeroButtonLockTf:setHide(true)
		MainView_ImproveButtonView_UpgradeHeroButtonContainer:enableBrightnessDecay( 1 )
	end
	
	--武侠培养
	if userLevel<requiredLevelTraining then
		MainView_ImproveButtonView_HeroTrainingButtonContainer_HeroTrainingButton:setTouchEnable(0)
		MainView_ImproveButtonView_HeroTrainingButtonLockTf:setHide(false)
		MainView_ImproveButtonView_HeroTrainingButtonLockTf:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelTraining) ))
		MainView_ImproveButtonView_HeroTrainingButtonContainer:enableBrightnessDecay( 0.4 )
	else
		MainView_ImproveButtonView_HeroTrainingButtonContainer_HeroTrainingButton:setTouchEnable(1)
		MainView_ImproveButtonView_HeroTrainingButtonLockTf:setHide(true)
		MainView_ImproveButtonView_HeroTrainingButtonContainer:enableBrightnessDecay( 1 )
	end
	
	--武侠突破
	if userLevel<requiredLevelBreak then
		MainView_ImproveButtonView_HeroBreakThroughButtonContainer_HeroBreakThroughButton:setTouchEnable(0)
		MainView_ImproveButtonView_HeroBreakThroughButtonLockTf:setHide(false)
		MainView_ImproveButtonView_HeroBreakThroughButtonLockTf:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelBreak) ))
		MainView_ImproveButtonView_HeroBreakThroughButtonContainer:enableBrightnessDecay( 0.4 )
	else
		MainView_ImproveButtonView_HeroBreakThroughButtonContainer_HeroBreakThroughButton:setTouchEnable(1)
		MainView_ImproveButtonView_HeroBreakThroughButtonLockTf:setHide(true)
		MainView_ImproveButtonView_HeroBreakThroughButtonContainer:enableBrightnessDecay( 1 )
	end 
	
	if userLevel < requiredLevelUpSkill then
		MainView_ImproveButtonView_UpgradeSkillButtonView_UpgradeSkillButton:setTouchEnable(0)
		MainView_ImproveButtonView_UpgradeSkillButtonLockTf:setHide(false)
		MainView_ImproveButtonView_UpgradeSkillButtonLockTf:setText(GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelUpSkill) ))
		MainView_ImproveButtonView_UpgradeSkillButtonView:enableBrightnessDecay( 0.4 )
	else
		MainView_ImproveButtonView_UpgradeSkillButtonView_UpgradeSkillButton:setTouchEnable(1)
		MainView_ImproveButtonView_UpgradeSkillButtonLockTf:setHide(true)
		MainView_ImproveButtonView_UpgradeSkillButtonView:enableBrightnessDecay( 1 )
	end

    --内功功能
    if IsOpenPracticeInternalFunction() == false or userLevel < practiceInternalShowLevel then
        MainView_ImproveButtonView_PracticeInternalButtonView:setHide(true)
        MainView_ImproveButtonView_PracticeInternalButtonLockTf:setHide(true)
    else
        --判断武将星级
        local cardId = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..ImproveHeroId.."&&cardId")
        local practiceInternalStarLevel = GetGlobalSettingsValueByKey("cardKungfuRequireStarLevel")
        if GetCardBaseInfoById( cardId , "starLevel") < practiceInternalStarLevel then
            MainView_ImproveButtonView_PracticeInternalButtonView:setHide(true)
            MainView_ImproveButtonView_PracticeInternalButtonLockTf:setHide(true)
            return
        end
        MainView_ImproveButtonView_PracticeInternalButtonView:setHide(false)
        if userLevel < practiceInternalOpenLevel then
            MainView_ImproveButtonView_PracticeInternalButtonLockTf:setHide(false)
            MainView_ImproveButtonView_PracticeInternalButtonLockTf:setText(GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(practiceInternalOpenLevel) ))
            MainView_ImproveButtonView_PracticeInternalButtonView_PracticeInternalButton:setTouchEnable(0)
            MainView_ImproveButtonView_PracticeInternalButtonView:enableBrightnessDecay( 0.4 )
        else
            MainView_ImproveButtonView_PracticeInternalButtonLockTf:setHide(true)
            MainView_ImproveButtonView_PracticeInternalButtonView_PracticeInternalButton:setTouchEnable(1)
            MainView_ImproveButtonView_PracticeInternalButtonView:enableBrightnessDecay( 1 )
        end
    end
	--魂石修炼
	-- if userLevel<requiredLevelBuySprit then
	-- 	MainView_ImproveButtonView_TrainXinfaButtonContainer_TrainXinfaButton:setTouchEnable(0)
	-- 	MainView_ImproveButtonView_TrainXinfaButtonLockTf:setHide(false)
	-- 	MainView_ImproveButtonView_TrainXinfaButtonLockTf:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelBuySprit) ))
	-- 	MainView_ImproveButtonView_TrainXinfaButtonContainer:enableBrightnessDecay( 0.4 )
	-- else
	-- 	MainView_ImproveButtonView_TrainXinfaButtonContainer_TrainXinfaButton:setTouchEnable(1)
	-- 	MainView_ImproveButtonView_TrainXinfaButtonLockTf:setHide(true)
	-- 	MainView_ImproveButtonView_TrainXinfaButtonContainer:enableBrightnessDecay( 1 )
	-- end 
	
	-- --类型重置
	-- if userLevel<requiredLevelChangeType then
	-- 	MainView_ImproveButtonView_ChangeTypeButtonContainer_ChangeTypeButton:setTouchEnable(0)
	-- 	MainView_ImproveButtonView_ChangeTypeButtonLockTf:setHide(false)
	-- 	MainView_ImproveButtonView_ChangeTypeButtonLockTf:setText( GetMultiLang2("ml_GeneralLang&&level_lock_text_elite_huimu", 1, tostring(requiredLevelChangeType) ))
	-- 	MainView_ImproveButtonView_ChangeTypeButtonContainer:enableBrightnessDecay( 0.4 )
	-- else
	-- 	MainView_ImproveButtonView_ChangeTypeButtonContainer_ChangeTypeButton:setTouchEnable(1)
	-- 	MainView_ImproveButtonView_ChangeTypeButtonLockTf:setHide(true)
	-- 	MainView_ImproveButtonView_ChangeTypeButtonContainer:enableBrightnessDecay( 1 )
	-- end 
end

--function SetButtonToLockStatus( buttonName )
--	LockImprovteButtonImageViews
--	UnlockImprovteButtonImageViews
--	ImprovteButtonLockTfs
--end
--
--function SetButtonToUnlockStatus( buttonName )
--	
--end

function OnUpgradeClicked( self )
	MainView_CloseImproveButtonViewButton:setHide(true)
	MainView_ImproveButtonView:setHide(true)
	MainView_ImproveHeroButton:setHide(true)
	MainView_BGMask:setHide(true)
	thisGroup:setHide(true)
end

function OnGoToImproveButtonPressed( self )
	
	local buttonName = self:getTag()
	
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( buttonName )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_GO_TO_IMPROVE_HERO, bis , "HeroFullInfoWindow" )
	
	MainView_CloseImproveButtonViewButton:setHide(true)
	MainView_ImproveButtonView:setHide(true)
	MainView_ImproveHeroButton:setHide(true)
	MainView_BGMask:setHide(true)
	thisGroup:setHide(true)
end

-- *************************************************
--  首页活动按钮面板
-- *************************************************
ActivityIconImageSrc = {}
ActivityIconImageSrc["1"] = "png/ui/windows/HomeWindow/daily_pay_btn.png"
ActivityIconImageSrc["2"] = "png/ui/windows/HomeWindow/pay_activity_btn.png"
ActivityIconImageSrc["5"] = "png/ui/windows/HomeWindow/activity_pay_more.png"
ActivityIconImageSrc["6"] = "png/ui/windows/HomeWindow/activity_pay_early.png"
ActivityIconImageSrc["11"] = "png/ui/windows/HomeWindow/cost_activity_btn.png"
ActivityIconImageSrc["21"] = "png/ui/windows/HomeWindow/load_activity_btn.png"
ActivityIconImageSrc["22"] = "png/ui/windows/HomeWindow/exchange_activity_btn.png"
ActivityIconImageSrc["23"] = "png/ui/windows/HomeWindow/luckDarw_activity_btn.png"
ActivityIconImageSrc["25"] = "png/ui/windows/HomeWindow/altar_activity_btn.png"
ActivityIconImageSrc["4"] = "png/ui/windows/HomeWindow/call_activity_btn.png"
ActivityIconImageSrc["26"] = "png/ui/windows/HomeWindow/exchange_activity_btn.png"
ActivityIconImageSrc["30"] = "png/ui/windows/HomeWindow/weiChi_activity_btn.png"
ActivityIconImageSrc["999"] = "png/ui/windows/HomeWindow/openService_activity_btn.png"
ActivityIconImageSrc["28"] = "png/ui/windows/HomeWindow/hitPot_activity_btn.png"
ActivityIconImageSrc["51"] = "png/ui/windows/HomeWindow/freePhoneRate.png"
ActivityIconImageSrc["27"] = "png/ui/windows/HomeWindow/activity_hero_btn_frame.png"
ActivityIconImageSrc["32"] = "png/ui/windows/HomeWindow/activity_Hero_buy_frame.png"
ActivityIconImageSrc["7"] = "png/ui/windows/HomeWindow/activity_Continuou_Pay.png"
-- ActivityIconImageSrc["8"] = "png/ui/windows/ActivityRechargeTiers/icon.png"
ActivityIconImageSrc["33"] = "png/ui/windows/HomeWindow/activity_Batch_Senior_Call_Send_Card.png"
ActivityIconImageSrc["34"] = "png/ui/windows/HomeWindow/activity_Batch_Senior_Call_Discount.png"
ActivityIconImageSrc["35"] = "png/ui/windows/HomeWindow/activity_Vip_Weekly_Gifts.png"
ActivityIconImageSrc["36"] = "png/ui/windows/HomeWindow/activity_Vip_Weekly_Gifts.png"
ActivityIconImageSrc["52"] = "png/ui/windows/HomeWindow/activity_task_btn.png"
ActivityIconImageSrc["38"] = "png/ui/windows/HomeWindow/activity_duobao.png"  --夺宝先锋
ActivityIconImageSrc["37"] = "png/ui/windows/HomeWindow/activity_fight_end.png"  -- 血战到底
ActivityIconImageSrc["53"] = "png/ui/windows/HomeWindow/gambleIcon.png"  -- 世界杯
ActivityIconImageSrc["55"] = "png/ui/windows/ActivityRewardedVideoAds/icon-event.png" -- facebook rewarded video ads
ActivityIconImageSrc["56"] = "png/ui/windows/Activity7days/icon.png" -- facebook rewarded video ads
ActivityIconImageSrc["8"] = "png/ui/windows/ActivityRechargeTiers/icon.png"
ActivityButtonsRendered = false
function InitActivityButtonView()
	XCLOG("Enter InitActivityButtonView")
	ActivityButtonView 				= MainView_ActivityButtonView
	ActivityButtonBG 				= MainView_ActivityButtonView_BGImage
	ActivityTitleImage				= MainView_ActivityButtonView_TitleImage
	ActivityButtonContainer 		= MainView_ActivityButtonView_ButtonContainer
	CloseActivityButtonViewButton 	= MainView_ActivityButtonView_CloseActivityButtonViewButton
end

function ClearActivityButtonPanel()
	ActivityButtonContainer:deleteAllSubView()
	ActicityHintTable = nil
	ActicityHintTable = {}
end
-- for type="8"
local payKeys = {} 
function ShowActivityButtonPanel()
    XCLOG( "ShowActivityButtonPanel  1" )
	ClearActivityButtonPanel()
    XCLOG( "ShowActivityButtonPanel  2" )
	ActivityButtonView:setHide(false)
    XCLOG( "ShowActivityButtonPanel  3" )
	CloseActivityButtonViewButton:setHide(false)
	MainView_BGMask:setHide(false)
	thisGroup:setHide(false)
	XCLOG( "ShowActivityButtonPanel  4" )
	local buttonImage 		= ""
    XCLOG( "ShowActivityButtonPanel  5" )
	local length 			= #AvailableActivityData
    XCLOG( "ShowActivityButtonPanel  6" )
	local numPerRow 		= math.min(length,5)
    XCLOG( "ShowActivityButtonPanel  7" )
	XCLOG( "AvailableActivityData length : " .. tostring(length) )
	XCLOG( "numPerRow : " .. numPerRow )
	local avtivityBtnGapX 	= 30
	local activityBtnGapY	= 10
	local buttonWidth 		= 93
	local buttonHeight 		= 95
	local activityBtnX 		= (640 - (buttonWidth*numPerRow + avtivityBtnGapX*( numPerRow-1 ) ) ) / 2
	local activityBtnY 		= 80
	

	local currButtonX		= activityBtnX
	local currButtonY		= activityBtnY
	local indexInRow		= 1

	--设置背景的高度
	local totalLineCount	= math.ceil(length/numPerRow)
	XCLOG( "totalLineCount : " .. totalLineCount )
	local containerHeight	= activityBtnY + buttonHeight*totalLineCount + 40
	local containerOffsetY 	= (960-containerHeight)/2
	ActivityButtonContainer:setSize( 640, containerHeight )
	ActivityButtonContainer:setY( containerOffsetY )
	ActivityButtonBG:setSize( 640, containerHeight )
	ActivityButtonBG:setY( containerOffsetY )
	ActivityTitleImage:setY( containerOffsetY+20 )
    GetPayActivityData()
    
    local userLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    XCLOG("userLevel:"..userLevel)
	--添加按钮
	for i=1, length do
		XCLOG( "currButtonX : " .. currButtonX)
        currentActivity = AvailableActivityData[i]                
        local skipCurrentButton = false
		if tostring(currentActivity.type)=="27" then
			XCLOG( "currentActivity  : " .. json4lua_encode(currentActivity) )
			local activityHeroId = currentActivity.rewards[1].ids[1]
			XCLOG("activityHeroId: " .. activityHeroId)
			local activityHeroResId = GetCardBaseInfoById(activityHeroId,"resID2")
			                    
			AddImageView( ActivityButtonContainer, "bg", currButtonX, currButtonY, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_btn_bg.png")
			AddImageView( ActivityButtonContainer, "icon", currButtonX+17, currButtonY+10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResId) .. "/portrait/" .. "3.png")
			AddImageView( ActivityButtonContainer, "frame", currButtonX, currButtonY, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_btn_frame.png")
		elseif tostring(currentActivity.type)=="32" then
			-- XCLOG( "currentActivity  : " .. json4lua_encode(currentActivity) )
			-- local activityHeroId = currentActivity.rewards[1].ids[1]
			-- XCLOG("activityHeroId: " .. activityHeroId)
			-- local activityHeroResId = GetCardBaseInfoById(activityHeroId,"resID2")

			buttonImage = ""
            local activityHeroIdz = currentActivity.rewards[1].cardId
			XCLOG("activityHeroId: " .. activityHeroIdz)
			local activityHeroResIdz = GetCardBaseInfoById(activityHeroIdz,"resID2")

			AddImageView( ActivityButtonContainer, "bg", currButtonX, currButtonY, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_hero_buy.png")
			AddImageView( ActivityButtonContainer, "icon", currButtonX+17, currButtonY+10, 60, 60, false, false, false, "png/role/" .. RoleResIDFilter(activityHeroResIdz) .. "/portrait/" .. "3.png")
			AddImageView( ActivityButtonContainer, "frame", currButtonX, currButtonY, 93, 95, false, false, false, "png/ui/windows/HomeWindow/activity_Hero_buy_frame.png")
		end

		buttonImage = ActivityIconImageSrc[ tostring(currentActivity.type) ]
		XCLOG( "currentActivity type : " .. currentActivity.type )
		XCLOG( "buttonImage : " .. tostring(buttonImage) )		
		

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
        if currentActivity.type == "55" then
            obj.opened  = (userLevel >= currentActivity.rewards[1].OpenLevel)
            obj.openedLevel = currentActivity.rewards[1].OpenLevel
        end

		local tag   = json4lua_encode(obj)
        local active = AddButtonView( ActivityButtonContainer, tag, currButtonX, currButtonY, buttonWidth, buttonHeight, "onActivityButtonClicked", "", 10, nil, false, "", buttonImage, buttonImage, 1)
        if currentActivity.type == "55" then    
            local showLevel = currentActivity.rewards[1].ShowLevel
            if userLevel < showLevel then
                active:setHide(true)
                skipCurrentButton = true;
            end
        end
        
		if currentActivity.type == "23" or currentActivity.type == "25" or currentActivity.type == "999" or currentActivity.type == "30" or currentActivity.type == "28" or currentActivity.type == "5" or currentActivity.type == "6" or currentActivity.type == "37" or currentActivity.type == "38" then
			local hintView = AddView( ActivityButtonContainer, "hintView", currButtonX + 55, currButtonY+5, 30, 30, false, false )
			hintView:setEnable(false)
			local hintViewId    = CreateRedPointView(hintView)
			local tagObj        = {}
			tagObj.type         = currentActivity.type
			tagObj.endTime      = currentActivity.endTime
			tagObj.hintViewId   = hintViewId
			table.insert(ActicityHintTable,tagObj)
		end

        --世界杯竞猜
        if currentActivity.type == "53" then
            local showWorldCupLevel = GetGlobalSettingsValueByKey("worldCupShowLevel")
            if IsShowWorldCupActivity() == true and userLevel >= showWorldCupLevel then
                local hintView = AddView( ActivityButtonContainer, "hintView", currButtonX + 55, currButtonY+5, 30, 30, false, false )
                hintView:setEnable(false)
                local hintViewId    = CreateRedPointView(hintView)
                local tagObj        = {}
                tagObj.type         = currentActivity.type
                tagObj.endTime      = currentActivity.endTime
                tagObj.hintViewId   = hintViewId
                table.insert(ActicityHintTable,tagObj)
            end
        end

        if currentActivity.type == "55" then            
            local openLevel = currentActivity.rewards[1].OpenLevel
            if userLevel >= openLevel then
                local hintView = AddView( ActivityButtonContainer, "hintView", currButtonX + 55, currButtonY+5, 30, 30, false, false )
                hintView:setEnable(false)
                local hintViewId    = CreateRedPointView(hintView, 1)
                local tagObj        = {}
                tagObj.type         = currentActivity.type
                tagObj.endTime      = currentActivity.endTime
                tagObj.hintViewId   = hintViewId
                table.insert(ActicityHintTable,tagObj)
            end
        end

        if currentActivity.type == "8" then            
            -- local openLevel = currentActivity.rewards[1].OpenLevel
            -- if userLevel >= openLevel then
                local hintView = AddView( ActivityButtonContainer, "hintView", currButtonX + 55, currButtonY+5, 30, 30, false, false )
                hintView:setEnable(false)
                local hintViewId    = CreateRedPointView(hintView, 1)
                local tagObj        = {}
                tagObj.type         = currentActivity.type
                tagObj.endTime      = currentActivity.endTime
                tagObj.hintViewId   = hintViewId
                table.insert(ActicityHintTable,tagObj)
            -- end
        end

        if currentActivity.type == "56" then            
            -- local openLevel = currentActivity.rewards[1].OpenLevel
            -- if userLevel >= openLevel then
                local hintView = AddView( ActivityButtonContainer, "hintView", currButtonX + 55, currButtonY+5, 30, 30, false, false )
                hintView:setEnable(false)
                local hintViewId    = CreateRedPointView(hintView, 1)
                local tagObj        = {}
                tagObj.type         = currentActivity.type
                tagObj.endTime      = currentActivity.endTime
                tagObj.hintViewId   = hintViewId
                table.insert(ActicityHintTable,tagObj)
            -- end
        end
  
		if currentActivity.type == "51" and userLevel < ShowFreePhoneLevel then
			XCLOG("充值送话费，还没到15级")
			FreePhoneRateActive = active
			FreePhoneRateActive:setHide(true)
		end
		
        --RefreshActivityHint()
        if skipCurrentButton == false then
            currButtonX = currButtonX + buttonWidth + avtivityBtnGapX
        end
		

		XCLOG( "indexInRow : " .. indexInRow )
		XCLOG( "index : " .. i )
		if indexInRow>=numPerRow then
			--换行
			indexInRow = 1
			currButtonX = activityBtnX
			currButtonY = currButtonY + buttonHeight + activityBtnGapY
			XCLOG( "currButtonY : " .. currButtonY )
		else
			indexInRow = indexInRow + 1
		end
	end
end

-- 刷新活动按钮小圆点
function RefreshActivityHint()
	XCLOG( "Enter RefreshActivityHint")
	local severTime = DataCenterGetServerTime()
    XCLOG("ActicityHintTable..."..json4lua_encode(ActicityHintTable))
    local currentUserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    for i,currentObj in ipairs(ActicityHintTable) do
        local totalFreeCount = 0
        local leftFreeCount = 0
        if currentObj.type == "23" then
            totalFreeCount = GetGlobalSettingsValueByKey("lotteryFreeCount")
            local HuntCount = 0
            local huntCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&lotteryCount")
            if huntCountJson ~= nil then
                HuntCount = json4lua_decode(huntCountJson)
            end
            leftFreeCount = totalFreeCount - HuntCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        elseif currentObj.type == "25" then
            totalFreeCount = GetGlobalSettingsValueByKey("drawPackActivityDailyFreeCount")
            local altarCount = 0
            local altarCountJson = DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&drawPackCount")
            if altarCountJson ~= nil then
                altarCount = json4lua_decode(altarCountJson)
            end
            leftFreeCount = totalFreeCount - altarCount
            if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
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
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
            end
        elseif currentObj.type == "28" then
        	local hammerCountJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&daily_count&&hammerCount")
        	if hammerCountJson ~= nil then
        		leftFreeCount		= json4lua_decode(hammerCountJson)
        	end
        	if leftFreeCount > 0 and severTime < tonumber(currentObj.endTime) then
                ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)
            else
                ChangeRedPointNumByViewId(currentObj.hintViewId,0)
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
        	sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT,nil,"HomeWindow",true)
        	ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)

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
		    sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT,nil,"HomeWindow",true)
        	ChangeRedPointNumByViewId(currentObj.hintViewId,leftFreeCount)

        elseif currentObj.type == "38" then  --夺宝先锋
            leftFreeCount = 0
            local activityData = GetDataFromDataCenterByKey("UserArchive&&pay_activity_config")
            local data = nil
            local boxData = {}
            local rewardData = nil
            for k,v in pairs(activityData) do
                if v.type == currentObj.type then
                    XCLOG("CallBackData38...."..json4lua_encode(CallBackData.pay_activity[tostring(v.id)]))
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
            sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            ChangeRedPointNumByViewId(currentObj.hintViewId, leftFreeCount)

        elseif currentObj.type == "37" then  --血战到底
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
            sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            ChangeRedPointNumByViewId(currentObj.hintViewId, leftFreeCount)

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
                            if value.id == v.id and value.result ~= nil and value.result ~= "" then
                                leftFreeCount = leftFreeCount + 1
                            end
                        end
                    end
                end
            end
            sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            ChangeRedPointNumByViewId(currentObj.hintViewId, leftFreeCount)

        elseif currentObj.type == "55" then  
            local configData = nil
            local serverTime = DataCenterGetServerTime()
            local activityConfigJson = DataCenterGetUserArchiveObjectString("UserArchive&&pay_activity_config")            
            local AllActivityConfigData = json4lua_decode(activityConfigJson)
            for i, currentData in ipairs(AllActivityConfigData) do        
                if currentData.type == "55" then
                    configData = currentData
                    break
                end
            end
            local redPointNumber = 0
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
                XCLOG("messagelayer lastRewardTime: "..tostring(lastRewardTime) .. " currentDayStartTimeStamp:" .. tostring(currentDayStartTimeStamp))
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
                
                
                if (rewardCount < maxRewardCount) and (countDownData[rewardCount+1] <= 0) then
                    redPointNumber = 1
                end

                sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            end
            ChangeRedPointNumByViewId(currentObj.hintViewId, redPointNumber)
            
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
            -- if currentUserLevel >= configData.rewards[1].OpenLevel then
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
                sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            -- end
            ChangeRedPointNumByViewId(currentObj.hintViewId, redPointNumber)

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
            -- if currentUserLevel >= configData.rewards[1].OpenLevel then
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
                sendEvent(EVENT_REFRESH_ACTIVITYBTN_HINT, nil, "HomeWindow", true)
            -- end
            ChangeRedPointNumByViewId(currentObj.hintViewId, redPointNumber)        
        end

    end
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
        XCLOG("dataJson: " .. dataJson)
        CallBackData = json4lua_decode(dataJson)
        RefreshActivityHint()
    else
        ShowErrorCodeMessage(ec)
    end
end

--点击活动按钮
function onActivityButtonClicked( self )
    XCLOG( "Enter onActivityButtonClicked")
    local t = self:getTag()
    local obj = json4lua_decode(t)		
    if obj.type == "55" and obj.opened == false then        
        ShowMessage(MainWindow, "tip", nil, GetMultiLang2("ml_FacebookRewardedAdsWindow&&NotEnoughLevelTip", 1, tostring(obj.openedLevel)), nil, nil, nil, nil, false)        
        return
    end


	CloseActivityButtonView()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(t)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ON_ACTIVITY_BUTTON_PRESSED, bis, "HomeWindow" ) 
end

--点击关闭活动面板按钮
function OnCloseActivityButtonViewButtonPressed( self )
	XCLOG( "Enter OnCloseActivityButtonViewButtonPressed")
	CloseActivityButtonView()
end

--关闭活动面板
function CloseActivityButtonView()
	XCLOG( "Enter CloseActivityButtonView")
	ActivityButtonView:setHide(true)
	CloseActivityButtonViewButton:setHide(true)
	MainView_BGMask:setHide(true)
	thisGroup:setHide(true)
end

-- *************************************************
--  切磋相关逻辑
-- *************************************************

function ShowOfflinePVPWindow( opponentUid )
	ShowGreyBackground()

	local content = GetMultiLang( "ml_Arena&&offline_pvp_window_content" )
	XCLOG( "ShowOfflinePVPWindow content : " .. tostring(content) )
	ShowMessage( MainView, "offline_pvp_window", opponentUid, content, nil, nil, OnConfirmOfflinePVPWindow, OnCancelOfflinePVPWindow, true )
end

function OnConfirmOfflinePVPWindow( opponentUid )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( opponentUid )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_ARENA_START_DIRECT_PVP, bis, "Arena", true )

	ShowWindowByName( "Arena" )

	HideGreyBackground()
	thisGroup:setHide(true)
end

function OnCancelOfflinePVPWindow()
	HideGreyBackground()
	thisGroup:setHide(true)
end

-- *************************************************
--  矿山据点相关逻辑
-- *************************************************

function ShowFortressPVPWindow(info)
	ShowGreyBackground()
	local content = GetMultiLang( "ml_Arena&&offline_pvp_window_content" )
	ShowMessage( MainView, "offline_pvp_window", info, content, nil, nil, OnConfirmFortressPVPWindow, OnCancelFortressPVPWindow, true )
end

function OnConfirmFortressPVPWindow(info)
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(info)
    XCLOG("ok in OnConfirmFortressPVPWindow .. info:" .. tostring(info))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ARENA_START_FORTRESS_PVP, bis, "Arena", true)
	ShowWindowByName( "Arena" )
	HideGreyBackground()
	thisGroup:setHide(true)
end

function OnCancelFortressPVPWindow()
	HideGreyBackground()
	thisGroup:setHide(true)
end

function ShowFortressPVPHistoryWindow(info)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8(info)
    XCLOG("ok in ShowFortressPVPHistoryWindow .. info:" .. tostring(info))
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ARENA_START_FORTRESS_PVP_HISTORY, bis, "Arena", true)
	ShowWindowByName( "Arena" )
	HideGreyBackground()
	thisGroup:setHide(true)
end

-- *************************************************
-- 自选礼包
-- *************************************************
-- 自选礼包
function GetItemCountByID( itemDBID )
    return GetDataFromDataCenterByKey("UserArchive&&user_item&&"..itemDBID.."&&count")
end

function ShowSelectBoxTipCenter(boxDbId)
    SelectCount = 1
    ItemAllCount = GetItemCountByID( boxDbId )
    XCLOG("ShowSelectBoxTipCenter boxDbId .... " .. boxDbId)
    XCLOG("ShowSelectBoxTipCenter ItemAllCount .... " .. ItemAllCount)
    MainView_ItemBoxChooseView:setHide(false)
    MainView_FloatWindow:setHide(true)
    thisGroup:setHide(false)
    MainView_ItemBoxChooseView_ChooseView_RewardView_ExchangeBtn:setTag(boxDbId)
    MainView_ItemBoxChooseView_ChooseView_RewardView_ExchangeBtnLab:setText(GetMultiLang("ml_MessageLayer&&getReward"))
    MainView_ItemBoxChooseView_ChooseView_RewardView_ChooseCountView_ChooseCount:setText( SelectCount )
    local boxId = GetDataFromDataCenterByKey("UserArchive&&user_item&&"..boxDbId.."&&itemId")
    CreateSelectBoxRewardList(MainView_ItemBoxChooseView_ChooseView_RewardView_RewardList, boxId)
end

CurSendBoxBaseId = nil
function CreateSelectBoxRewardList( parrentView, boxItemId)
    CurSendBoxBaseId = boxItemId
    local listView = MainView_ItemBoxChooseView_ChooseView_RewardView_RewardList
    local rewardList = GetDataFromDataCenterByKey("item_box&&"..boxItemId.."&&items")
    if rewardList == nil then
        return
    end
    local rewards = {}
    for k,v in pairs(rewardList) do
        table.insert(rewards, v)
    end
    table.sort( rewards, sortBySortId )

    local posx = 32
    local posy = 10
    local index = 1
    parrentView:deleteAllSubView()
    CurrentSelectRewardIndex = nil
    SelectRewardTarget = nil
    RewardSelectTab = {}
    for k,v in pairs(rewards) do
        CreateSelectBoxCell(parrentView, posx, posy, k, v)
        posy = posy + 125
    end
    listView:setSize(listView:getWidth(), listView:getHeight())
    SelectOneReward()
end

function sortBySortId( a, b )
    local sortA = GetDataFromDataCenterByKey("item_base&&"..a.id.."&&sortId")
    local sortB = GetDataFromDataCenterByKey("item_base&&"..b.id.."&&sortId")
    return sortA > sortB
end

function CreateSelectBoxCell( parrentView, posx, posy, index, data )
    XCLOG("ItemGiftShowList index ..... " .. index)
    local baseView = AddView(parrentView, "base", posx, posy, 495, 120, true, false)
    AddImageView(baseView, "Tag2", 0, 0, 490, 118, false, false, false, "png/ui/windows/MessageLayer/ItemGiftCellBg.png", true)
    local iconURL = GetItemImageByID( data.id )
    AddImageView(baseView, "Tag2", 15, 8, 105, 105, false, false, false, "png/ui/frames/item_bg.png", true)
    AddImageView(baseView, "Tag2", 20, 13, 95, 95, false, false, false, iconURL, true)
    AddButtonView(baseView, data.id, 15, 8, 105, 105, "OnGiftRewardClick", nil, nil, nil, false, "", "", "", 1)
    AddLabelView(baseView, "title", 130, 8, 50, 30, AlignLeft, "Default-24", 24, FONT_COLOR_COMMON_TITLE, false, GetDataFromDataCenterByKey("item_base&&"..data.id.."&&name"))
    local rtText = AddRichTextView(baseView, "desc", 130, 38, 280, 50, false,"Default-30", 30, "ffffffff", false, "" )
    rtText:rtClear()
    infoStr = GetDataFromDataCenterByKey("item_base&&"..data.id.."&&desc1")
    local textHeight = rtText:rtAppendText(infoStr, "Default-20", 20, "ffffffff")
    rtText:setSize(rtText:getWidth(), textHeight)
    AddImageView(baseView, "select_bg", 412, 33, 56, 56, false, false, false, "png/ui/windows/MessageLayer/smallSelect.png")
    AddLabelView(baseView, "Tag", 15, 85, 95, 20, AlignRight, "Default-24", 24, FONT_COLOR_WHITE, false, data.value)
    AddButtonView( baseView, index, 412, 33, 56, 56, "SelectOneReward", "", 10, nil, false,nil,nil,nil,1)
    local pos = {}
    pos.x = posx + 412
    pos.y = posy + 33
    pos.itemId = data.id
    table.insert(RewardSelectTab, pos)
end

function SelectOneReward( self )
    local index = nil
    if self == nil then
        index = 1
    else
        index = tonumber(self:getTag()) 
    end
    if index == CurrentSelectRewardIndex then
        return
    end
    XCLOG("SelectOneReward index ..... " .. index)
    XCLOG("SelectOneReward RewardSelectTab ..... " .. json4lua_encode(RewardSelectTab[index]))
    if SelectRewardTarget == nil then
        SelectRewardTarget = AddImageView(MainView_ItemBoxChooseView_ChooseView_RewardView_RewardList, "select", RewardSelectTab[index].x, RewardSelectTab[index].y, 54, 53, false, false, false, "png/ui/windows/MessageLayer/checkIn.png")
    else
        SelectRewardTarget:setPosition(RewardSelectTab[index].x, RewardSelectTab[index].y)
    end
    CurrentSelectRewardIndex = index
    CurrentSelectRewardItemId = RewardSelectTab[index].itemId
end

function OnReduTenButtonClick()
    SelectCount = SelectCount - 10 
    if SelectCount <= 1 then
        SelectCount = 1
    end
    MainView_ItemBoxChooseView_ChooseView_RewardView_ChooseCountView_ChooseCount:setText( SelectCount )
end

function OnReduOneButtonClick()
    SelectCount = SelectCount - 1 
    if SelectCount <= 1 then
        SelectCount = 1
    end
    MainView_ItemBoxChooseView_ChooseView_RewardView_ChooseCountView_ChooseCount:setText( SelectCount )
end

function OnGiftRewardClick( self )

    local itemId = self:getTag()
    XCLOG("itemId.."..itemId)
    local iconURL = GetItemImageByID(itemId)
    XCLOG("iconURL.."..iconURL)
    local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
    XCLOG("name.."..name)
    local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
    XCLOG("des.."..des)
    ShowToolTip( MainView, self, iconURL, name, des,nil,nil,nil,itemId)
end

function OnAddOneButtonClick()
    SelectCount = SelectCount + 1 
    if SelectCount >= ItemAllCount then
        SelectCount = ItemAllCount
    end
    MainView_ItemBoxChooseView_ChooseView_RewardView_ChooseCountView_ChooseCount:setText( SelectCount )
end

function OnAddTenButtonClick()
    SelectCount = SelectCount + 10
    if SelectCount >= ItemAllCount then
        SelectCount = ItemAllCount
    end
    MainView_ItemBoxChooseView_ChooseView_RewardView_ChooseCountView_ChooseCount:setText( SelectCount )
end

function OnExchangeBtnClicked( btn )
    OnCloseItemBoxChooseView()
    local dbid = btn:getTag()
    local DataTable = {}
    DataTable[1] = "Item.openBox"
    DataTable[2] = {dbid,SelectCount,CurrentSelectRewardItemId}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "onUseExchangeBtnEnd", 1)
end

function onUseExchangeBtnEnd( event, is )
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "onUseItemClickEnd str : " .. str )
    if (ec == 0) then
        local json = DataCenterGetUserArchiveObjectString("item_box&&" .. CurSendBoxBaseId)
        local data = DataCenterJsonDecode(json)
        if (data.popupFlag == 1) then
            local rewardsStr = GetRewardsString(str)
            local bos = ByteArrayOutputStream()
            bos:writeUTF8( rewardsStr )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        else
            ShowColorFloatMsg( GetMultiLang("ml_GeneralLang&&get_reward_scuess"), 1)
        end
    else
        ShowErrorCodeMessage(ec)
    end
end

function OnCloseItemBoxChooseView( btn )
    MainView_ItemBoxChooseView:setHide(true)
    thisGroup:setHide(true)
end

--颜色飘字 
function ShowColorFloatMsg(contentInfo , duration)
    XCLOG(" in  ShowColorFloatMsg")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_COLOR_FLOAT_MESSAGE, bis, "MessageLayer")
end

--转化奖励数据格式
function GetRewardsString(str)
    local tmpTable = DataCenterJsonDecode(str).items
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end
-- *************************************************
--  工具型方法
-- *************************************************

--显示灰色半透明背景
function ShowGreyBackground()
	MainView_BGMask:setHide(false)
end

--隐藏灰色半透明背景
function HideGreyBackground()
	MainView_BGMask:setHide(true)
end

function showWindow( windowName , showBlackScreen )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end
-- *************************************************
-- onEvent Functions
-- *************************************************

































