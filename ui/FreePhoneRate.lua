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
FONT_TYPE = "Default-24"
FONT_SIZE = 24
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
-- General Data
-- *************************************************
CurrentSupplementNum                         = nil
CurrentLevelNum                              = nil
ReturnedNum                                  = nil

CompleteMessageButton                        = nil
GotReutrnPhoneExpenseButton                  = nil

AchieveCompleteMessageImage                  = nil
AchieveSupplementPhoneExpenseImage           = nil    




IsCompleteMessage                            = false
IsSupplementFinished                         = false 

activityData                                 = nil
ActivityConfigData                           = nil  


CurrentUserLevel                             = nil

-- *************************************************
-- UI Group General Functions
-- *************************************************

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
   GetCurrentUserLevel()
   GotReturnFeeData()
   --GotCompleteMessagecanTouch()
   --GotFreePohoneFeeCanTouch()

   ConfigActivityData()
   ShowActivityTime()
   HideDock()
   ShowHeader()
end

function onHide()

end

function onLoad()
	GetCurrentUserLevel()
	GeneralInitialization()
	IsCompleteMessageButtonTouched()
	ShowCurrentSupplementCount()
	ShowUserLevelAndReturnPay()
	GotCompleteMessagecanTouch()
    GotFreePohoneFeeCanTouch()
	InitLabelForLang()
end

function HideDock()
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	
end

function ShowHeader()
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
end

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    CompleteMessageButton                        = MainWindow_RightPart_MainShowView_CompleteMessageView_CompleteMessageBtn
	GotReturnPhoneExpenseButton                  = MainWindow_RightPart_MainShowView_ReturnPhoneExpense_gotAwardBtn
	AchieveCompleteMessageImage                  = MainWindow_RightPart_MainShowView_CompleteMessageView_AchieveImage
	AchieveSupplementPhoneExpenseImage           = MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_AchieveImage

    thisGroup:RetainImage("png/ui/generalButtons/green_empty_small_btn.png")
    thisGroup:RetainImage("png/ui/generalButtons/green_empty_small_btn_on.png")
end

function InitLabelForLang()
	MainWindow_RightPart_MainShowView_LabelView_SiChuanPlayerGotYuanBao:setText(GetMultiLang("ml_FreePhoneRate&&SiChuanPlayerGotYuanBao"))
	MainWindow_RightPart_MainShowView_CompleteMessageView_CompleteMsgLab:setText(GetMultiLang("ml_FreePhoneRate&&CompleteMsg"))
	MainWindow_RightPart_MainShowView_CompleteMessageView_BindinPhone:setText(GetMultiLang("ml_FreePhoneRate&&BindinPhone"))
	MainWindow_RightPart_MainShowView_CompleteMessageView_AwardLab:setText(GetMultiLang("ml_FreePhoneRate&&AwardLab"))
	MainWindow_RightPart_MainShowView_CompleteMessageView_btnLab:setText(GetMultiLang("ml_FreePhoneRate&&btnLab"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_SupplementLab:setText(GetMultiLang("ml_FreePhoneRate&&SupplementLab")) 
	MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_ReturnPhoneExpenseLab:setText(GetMultiLang("ml_FreePhoneRate&&ReturnPhoneExpenseLab"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpense_Return5YuanPhoneExpense:setText(GetMultiLang("ml_FreePhoneRate&&Return5YuanPhoneExpense"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpense_DeadLevelLab:setText(GetMultiLang("ml_FreePhoneRate&&DeadLevelLab"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpense_btnGotLab:setText(GetMultiLang("ml_FreePhoneRate&&btnGotLab"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_NoticingLab:setText(GetMultiLang("ml_FreePhoneRate&&NoticingLab"))
	MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_Msglab:setText(GetMultiLang("ml_FreePhoneRate&&Msglab"))
end

function IsCompleteMessageButtonTouched()
	--设置完善信息按钮是否可点击
	local phoneJson = DataCenterGetUserArchiveObjectString( "UserArchive&&return_fee&&phone")
	XCLOG("phoneJson:"..tostring(phoneJson))
	local phoneData = json4lua_decode(phoneJson)
	if tostring(phoneData) == "" then
		SetCompleteMessageButtonEnable()
        AchieveCompleteMessageImage:setHide(true)
        IsCompleteMessage = false
	else
		SetCompleteMessageButtonDisable()
    	AchieveCompleteMessageImage:setHide(false)
    	IsCompleteMessage = true
	end
end


--显示活动时间
function ShowActivityTime()
	XCLOG("ActivityConfigData:"..tostring(json4lua_encode(ActivityConfigData)))
	XCLOG("asdf"..tostring(ActivityConfigData.startTime))
	XCLOG("qwer"..tostring(ActivityConfigData.endTime))
	local starTime = GetTimerString( ActivityConfigData.startTime )
	local endTime = GetTimerString( ActivityConfigData.endTime )

	MainWindow_RightPart_MainShowView_LabelView_DeadLineTime:setText(GetMultiLang2("ml_FreePhoneRate&&DeadLineTime",2,starTime,endTime))
end

--显示当前充值的金额 onload用
function ShowCurrentSupplementCount()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&return_fee&&payNum")
	local supplementNum = 0
	XCLOG("supplementNum:"..tostring(json))
	if json == nil then
		supplementNum = 0
	else
		supplementNum = json4lua_decode( json )
	end
	
	if tonumber(supplementNum) < 100 then
		AchieveSupplementPhoneExpenseImage:setHide(true)
		IsSupplementFinished = false
	else
		AchieveSupplementPhoneExpenseImage:setHide(false)
		IsSupplementFinished = true
	end
	MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_CurrentSuplementLab:setText(GetMultiLang2("ml_FreePhoneRate&&CurrentSuplementLab",1,tostring(supplementNum)))
end

--显示当前的等级和话费 , onload用
function ShowUserLevelAndReturnPay()
	local jsonFee = DataCenterGetUserArchiveObjectString("UserArchive&&return_fee&&fee")
	XCLOG("jsonFee:"..tostring(jsonFee))

	local returnedFee = 0
	local currentFee = nil

	if jsonFee == nil then
		currentFee = {}
	else
		currentFee = json4lua_decode(jsonFee)
	end
	
	for key,value in pairs(currentFee) do
		if value == 1 and key ~= "start" then
			returnedFee = returnedFee + 10
		end
	end
	MainWindow_RightPart_MainShowView_ReturnPhoneExpense_CurrentLevelAndReturnCoinLab:setText(GetMultiLang2("ml_FreePhoneRate&&CurrentLevelAndReturnCoinLab",2,tostring(CurrentUserLevel) ,tostring(returnedFee)))
end

--获取返话费数据
function GotReturnFeeData( )
	local DataTable = {}
	DataTable[1] = "User.getReturnFee"
	local paraTableJsonStr = json4lua_encode( DataTable )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "GotPhoneFeeDataCallBack", 1)
end

function GotPhoneFeeDataCallBack( event , is )
	local ec = is:readInt()
	local ud = is:readInt()
	local str = is:readUTF8()
	XCLOG("返还话费.....："..tostring(str))
	local touchGot = false
	if ec == 0 then
		local strTab = json4lua_decode(str)
		XCLOG("电话号码："..tostring(strTab.return_fee.phone))
		if strTab.return_fee.phone ~= "" then
			SetCompleteMessageButtonDisable()
			touchGot = true
		end

		XCLOG("目前已充值："..tostring(strTab.return_fee.payNum))
		local returnedFee = strTab.return_fee.payNum
		if touchGot then
			if returnedFee >= 100 then
				touchGot = true
			else
				touchGot = false
			end
		end
		MainWindow_RightPart_MainShowView_ReturnPhoneExpenseView_CurrentSuplementLab:setText(GetMultiLang2("ml_FreePhoneRate&&CurrentSuplementLab",1,tostring(returnedFee)))

		local allTab = strTab.return_fee.fee
		local returnFeeCount = 0
		-- for key,value in pairs(allTab) do
		-- 	if key ~= "0" then
		-- 		if value == 1 then
		-- 			returnFeeCount = returnFeeCount + 10
		-- 		end
		-- 	end
		-- end
		for i=15,42,3 do
			local key = "lv"..i
			XCLOG("key"..key)
			if allTab[key] ~= nil and allTab[key] == 1 then
				returnFeeCount = returnFeeCount + 10
			end 
		end

		MainWindow_RightPart_MainShowView_ReturnPhoneExpense_CurrentLevelAndReturnCoinLab:setText(GetMultiLang2("ml_FreePhoneRate&&CurrentLevelAndReturnCoinLab",2,tostring(CurrentUserLevel) ,tostring(returnFeeCount)))
	
		if touchGot then
			SetGotReutrnPhoneExpenseButtonEnable()
		else
			SetGotReutrnPhoneExpenseButtonDisable()
		end
	end
end



--获取 按钮是否可点击
function GotFreePohoneFeeCanTouch()
	if IsCompleteMessage == false then
		SetGotReutrnPhoneExpenseButtonDisable()
		return
	end
	if IsSupplementFinished == false then
		SetGotReutrnPhoneExpenseButtonDisable()
		return
	end
	SetGotReutrnPhoneExpenseButtonEnable()
end

--完善信息按钮是否可点
function GotCompleteMessagecanTouch()
	if IsCompleteMessage == true then
		SetCompleteMessageButtonDisable()
	end
end

--获取活动启止时间戳
function ConfigActivityData()
    local activityConfigJson = DataCenterGetUserArchiveObjectString( "UserArchive&&pay_activity_config")
    ActivityConfigData 		 = {}
    local activityData 		 = {}
    if activityConfigJson ~= nil then
        activityData 		 = json4lua_decode(activityConfigJson)
    end
    for i,currentActivity in ipairs(activityData) do
        if currentActivity.id == ActivityID then
            ActivityConfigData = currentActivity
            XCLOG("ActivityConfigData:"..json4lua_encode(ActivityConfigData))
            break
        end
    end
end

-- *************************************************
-- onEvent Functions
-- *************************************************
function onEvent(msgid, is)
   	if msgid == EVENT_SET_PAYACTIVITY_TYPE then             -- 设置PayActivity活动类型
        if is:available() then
            ActivityID = is:readUTF8()
        end

    elseif msgid == EVENT_COMEPLTE_MESSAGE_SUCCESS then
    	XCLOG("完善信息成功")
    	IsCompleteMessage = true
    end
end



-- *************************************************
-- onButton Functions
-- *************************************************
function onGoBackBtnPress( self )
	ShowWindowByName("HomeWindow",true)
end

--完善信息按钮
function CompleteMessageBtnPress( self )
	if CurrentUserLevel < 15 then
		ShowFloatMessageGroup(GetMultiLang("ml_FreePhoneRate&&YourLeveIIsLow"),1.5)
		return
	end
	ShowWindowByName("CompleteMessageView",false)
end

--获取按钮事件
function gotAwardBtnPress( self )
	local DataTable = {}
	DataTable[1] = "User.returnFee"
	local paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send GotAward : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "GotPhoneFee", 1)
end


-- *************************************************
-- onCallBack Functions
-- *************************************************
--获取返还的话费，回调函数
function GotPhoneFee( event , is )
	local ec = is:readInt()
	local ud = is:readInt()
	local str = is:readUTF8()
	XCLOG("返还话费："..tostring(str))
	if ec == 0 then
		XCLOG("返还所有花费")
		local strTable = json4lua_decode(str)
		local total = strTable.total
		XCLOG("total:"..tostring(total))
		if total == 0 then
			if CurrentUserLevel > 42 then
				ShowFloatMessageGroup(GetMultiLang("ml_FreePhoneRate&&GetAllPhoneFee"),1.5)
				return
			end
			--如果返还的花费为0，说明等级不足
			ShowFloatMessageGroup( GetMultiLang("ml_FreePhoneRate&&LevelNumNotEnough"),1.5)
		else
			ShowFloatMessageGroup( GetMultiLang2("ml_FreePhoneRate&&ReturnPhoneFeeFinish",1,tostring(strTable.total)) ,1.5)
		end
		
	end
	GetCurrentUserLevel()
   	GotReturnFeeData()
end


-- *************************************************
-- onHelp Functions
-- *************************************************

--完善信息按钮可用
function SetCompleteMessageButtonEnable()
	CompleteMessageButton:setTouchEnable(1)
	CompleteMessageButton:setStateImage(0,"png/ui/generalButtons/green_empty_small_btn.png")
	CompleteMessageButton:setStateImage(1,"png/ui/generalButtons/green_empty_small_btn_on.png")
end
--完善信息按钮不可用
function SetCompleteMessageButtonDisable()
	CompleteMessageButton:setTouchEnable(0)
	CompleteMessageButton:setStateImage(0,"png/ui/generalButtons/green_empty_small_btn_on.png")
	CompleteMessageButton:setStateImage(1,"png/ui/generalButtons/green_empty_small_btn_on.png")
end

--获取按钮可用
function SetGotReutrnPhoneExpenseButtonEnable()
	GotReturnPhoneExpenseButton:setTouchEnable(1)
	GotReturnPhoneExpenseButton:setStateImage(0,"png/ui/generalButtons/green_empty_small_btn.png")
	GotReturnPhoneExpenseButton:setStateImage(1,"png/ui/generalButtons/green_empty_small_btn_on.png")
end

--获取按钮不可用
function SetGotReutrnPhoneExpenseButtonDisable()
	GotReturnPhoneExpenseButton:setTouchEnable(0)
	GotReturnPhoneExpenseButton:setStateImage(0,"png/ui/generalButtons/green_empty_small_btn_on.png")
	GotReturnPhoneExpenseButton:setStateImage(1,"png/ui/generalButtons/green_empty_small_btn_on.png")
end


--根据时间戳获得格式化日期
function GetTimerString( timer )
	local year, month, day, hour, min = DataCenterGetBrokenDownCustomizedTime(timer)
	return year.."年"..month.."月"..day.."日"
end

--得到当前人物等级
function GetCurrentUserLevel()
	local jsonlevel = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
	CurrentUserLevel = json4lua_decode( jsonlevel )
end