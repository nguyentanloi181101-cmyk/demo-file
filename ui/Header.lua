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

UserLevelTf = nil
UserNameTf = nil
ArenaTitleTf = nil				--竞技场称谓
SilverAmountTf = nil
SoulAmountTf = nil
YuanBaoAmountTf = nil
EnergyRestoreStatusTf = nil		--体力恢复状态
CurrentEnergyTf = nil			--当前体力值
EnergyMask = nil
PKEnergyFilters = {}
PKEnergyFilter1 = nil
PKEnergyFilter2 = nil
PKEnergyFilter3 = nil
ExpFilterLeft = nil
ExpFilterCenter = nil
ExpFilterRight = nil

FightingNumContainer = nil
FightingNumAddEffectContainer = nil
FightingNumAddEffectOriginalY = 0
FightingNumAddEffectAnimationOffsetY = -60
FightingNumSubEffectContainer = nil
FightingNumSubEffectOriginalY = 0
FightingNumSubEffectAnimationOffsetY = 60
FightingNumEffectDuration = 1.6

FIGHTING_NUM_EFFECT_ADD = "add"
FIGHTING_NUM_EFFECT_SUB = "sub"

CurChannel = ""
LevelAchieve = {}
PowerAchieve = {}
Leaderboards = {}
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
	RegistEnergyStatusTimer()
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
	RefreshLevelRechargeInMGH3()
end

function onHide()
	HidePKTitleToolTip()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
--	thisGroup:setHide(false)
	thisGroup:addListener("NetWork")
	thisGroup:addListener("DataCenter")
	thisGroup:addListenerMsgRange(EVENT_REFRESH_WINDOW, EVENT_REFRESH_WINDOW)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP, EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP)
	
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN, EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_CUSTOMNAME, EVENT_DATACENTER_PLAYER_INFO_CHANGE_CUSTOMNAME)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY, EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_SILVER, EVENT_DATACENTER_PLAYER_INFO_CHANGE_SILVER)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_SOUL, EVENT_DATACENTER_PLAYER_INFO_CHANGE_SOUL)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT, EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP, EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP)
	thisGroup:addListenerMsgRange(EVENT_UPDATE_FIGHTINGNUM, EVENT_UPDATE_FIGHTINGNUM)
	thisGroup:addListenerMsgRange(EVENT_DATACENTER_PLAYER_INFO_CHANGE_ARENACOUNT, EVENT_DATACENTER_PLAYER_INFO_CHANGE_ARENACOUNT)
	thisGroup:addListenerMsgRange(EVENT_REFRESH_HEADER_ALLIANCE, EVENT_REFRESH_HEADER_ALLIANCE)
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_SHOW_TWELVE_TIP_BUTTON, EVENT_SHOW_TWELVE_TIP_BUTTON)
	thisGroup:addListenerMsgRange(EVENT_HIDE_TWELVE_TIP_BUTTON, EVENT_HIDE_TWELVE_TIP_BUTTON)
	thisGroup:addListenerMsgRange(EVENT_SHOW_TWELVE_TIP_INFO, EVENT_SHOW_TWELVE_TIP_INFO)
	thisGroup:addListenerMsgRange(EVENT_ENABLE_BLACK_HEADER, EVENT_ENABLE_BLACK_HEADER)
	thisGroup:addListenerMsgRange(EVENT_DISABLE_BLACK_HEADER, EVENT_DISABLE_BLACK_HEADER)
	
	
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    GameInitialization()
    UpdatePlayerInfo()
    SetupUserLevleAchieve(LevelAchieve, PowerAchieve, Leaderboards)
end


--给xml中的元件取别名
function GameInitialization()
	CurChannel = getConfig("channel")


	UserLevelTf = Header_UserLevel
	UserNameTf = Header_UserName
	AraneLevelIcon = Header_PKTitleIcon
	ArenaTitleTf = Header_ArenaTitle
	SilverAmountTf = Header_SilverAmountTxt
	SoulAmountTf = Header_SoulAmountTxt
	YuanBaoAmountTf = Header_YuanBaoAmountTxt
	EnergyRestoreStatusTf = Header_EnergyRestoreStatus
	CurrentEnergyTf = Header_EnergyStatus_CurrentEnergyTxt
	EnergyMask = Header_EnergyStatus_FilterView_Mask

	Header_PKTitleToolitp_TitleTf:setText( GetMultiLang("ml_Header&&pk_attrib_add_on_title") )
	
	PKEnergyFilter1 = Header_PKEnergy_filter1
	PKEnergyFilter2 = Header_PKEnergy_filter2
	PKEnergyFilter3 = Header_PKEnergy_filter3
	PKEnergyFilters[1] = PKEnergyFilter1
	PKEnergyFilters[2] = PKEnergyFilter2
	PKEnergyFilters[3] = PKEnergyFilter3
	
	ExpFilterLeft = Header_ExpProgressBar_LeftPart
	ExpFilterCenter = Header_ExpProgressBar_CenterPart
	ExpFilterRight = Header_ExpProgressBar_RightPart
	
	FightingNum1 = Header_FightingNum_num1
	FightingNum2 = Header_FightingNum_num2
	FightingNum3 = Header_FightingNum_num3
	FightingNum4 = Header_FightingNum_num4
	FightingNum5 = Header_FightingNum_num5
	FightingNum6 = Header_FightingNum_num6
	FightingNumContainer = Header_FightingNum
	FightingNumAddEffectContainer = Header_FightingNumAddEffect
	FightingNumAddEffectOriginalY = FightingNumAddEffectContainer:getY()
	FightingNumSubEffectContainer = Header_FightingNumSubEffect
	FightingNumSubEffectOriginalY = FightingNumSubEffectContainer:getY()

	TwelveYearTipButton = Header_YNTwelveYearOldTipButton
	TwelveYearOldImage = Header_YNTwelveYearOldImage
	
	local tmpInfo = json4lua_decode( DataCenterGetUserArchiveObjectString( "global_setting&&energyMax") )
	XCLOG("OK SHOW global_setting&&energyMax " .. DataCenterGetUserArchiveObjectString( "global_setting&&energyMax"))
	EnergyMax = tonumber( tmpInfo.value )
	XCLOG("OK SHOW global_setting&&energyMax " .. json4lua_encode(tmpInfo))
	tmpInfo = json4lua_decode( DataCenterGetUserArchiveObjectString( "global_setting&&energyRegenerationRate") )
	RestoreGap = tonumber( tmpInfo.value )
	
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&maxUserLevel")
	tmpInfo = json4lua_decode( json )
	XCLOG("maxUserLevel tmpInfo : "..tostring(json4lua_encode(tmpInfo)))
	LevelMax = tonumber( tmpInfo.value )

	if IsYNPlatformChannel() or CurChannel == CHANNEL_IOS_MYANMAR or CurChannel == CHANNEL_ANDROID_MYANMAR  then
		-- 越南不允许购买体力
		Header_EnergyStatus_BuyEnergyButton:setHide(true)
	end
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_REFRESH_WINDOW then
   		XCLOG( "EVENT_REFRESH_WINDOW ")
   		UpdatePlayerInfo()
   		
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP then
    	--升级
    	UpdateUserLevel()
    	UpdateXP()
    	SubmitGameRoleInfo(2)
    	XCLOG("EVENT_DATACENTER_PLAYER_INFO_LEVEL_UP")
    	ReachTargetUserLevel(LevelAchieve,Leaderboards)
    	RefreshLevelRechargeInMGH3()
    	SendPlatformStatistics()
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN then
    	--元宝变化
    	XCLOG( "Enter EVENT_DATACENTER_PLAYER_INFO_CHANGE_COIN")
		UpdateYuanbaoAmount()
    
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY then
    	--体力变化
    	XCLOG( "Enter EVENT_DATACENTER_PLAYER_INFO_CHANGE_ENERGY")
		UpdateEnergyRestoreStatus()
    
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_SILVER then
    	--银币变化
		UpdateSilverAmount()
		
    
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_SOUL then
    	--粮食变化
		UpdateSoulAmount()
    
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_VIPPOINT then
    	--VIP值变化
    	UpdateVIPLevel()
    	local curType = 4
    	SubmitGameRoleInfo(curType)
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_XP then
    	--经验变化
    	UpdateXP()
    
    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_CUSTOMNAME then
    	--昵称变化
		UpdateUserName()

    elseif msgid == EVENT_UPDATE_FIGHTINGNUM then
    	--战斗力变化
    	UpdateFightingNum()
    	XCLOG("EVENT_UPDATE_FIGHTINGNUM")
    	ReachTargetUserPower(PowerAchieve,Leaderboards)
    elseif msgid == EVENT_DISABLE_HEADER then
    	--禁用Header的点击事件
		Header_Mask:setHide(false)
    
    elseif msgid == EVENT_ENABLE_HEADER then
    	--开启Header的点击事件
    	Header_Mask:setHide(true)

    elseif msgid == EVENT_DATACENTER_PLAYER_INFO_CHANGE_ARENACOUNT then
    	--竞技场剩余次数变化
    	UpdatePKEnergy( )
    elseif msgid == EVENT_REFRESH_HEADER_ALLIANCE then
    	XCLOG( "Receive EVENT_REFRESH_HEADER_ALLIANCE")
    	--刷新帮派信息
    	UpdateAllianceInfo()

    elseif msgid == EVENT_GAME_LOG_OUT then
    	--登出游戏
    	CurrentTeamFightingNum = 0
        OldVipLevel = nil
    	XCLOG( "Enter EVENT_GAME_LOG_OUT")
    elseif msgid == EVENT_SHOW_TWELVE_TIP_BUTTON then
    	XCLOG( "Receive EVENT_SHOW_TWELVE_TIP_BUTTON")
    	--ShowTwelveYearTipButton()
    elseif msgid == EVENT_HIDE_TWELVE_TIP_BUTTON then
    	XCLOG( "Receive EVENT_HIDE_TWELVE_TIP_BUTTON")
    	--HideTwelveYearTipButton()
    elseif msgid == EVENT_SHOW_TWELVE_TIP_INFO then
    	XCLOG(" Receive EVENT_SHOW_TWELVE_TIP_INFO" )
    	--OnTwelveYearTipButtonPressed()
    elseif msgid == EVENT_ENABLE_BLACK_HEADER then
    	XCLOG( "Receive EVENT_ENABLE_BLACK_HEADER")
    	Header_MaskBlack:setHide(false)
    elseif msgid == EVENT_DISABLE_BLACK_HEADER then
    	XCLOG( "Receive EVENT_DISABLE_BLACK_HEADER")
    	Header_MaskBlack:setHide(true)
    end
    --todo更新PVP剩余次数
end  

function UpdatePlayerInfo()
	local playerInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info")
	XCLOG("PlayerInfo String is : " .. playerInfoStr )
	local PlayerInfo = json4lua_decode( playerInfoStr )
	local SilverAmount = PlayerInfo.silver
	local SoulAmount = PlayerInfo.soul
	local YuanbaoAmount = PlayerInfo.coin
	local UserName = PlayerInfo.customName
	local UserLevel = PlayerInfo.level
	local CurrentEnergy = PlayerInfo.energy
	local arenaLevel = PlayerInfo.title
	local TodayPKTimes = PlayerInfo.arenaCount
	CurrentTeamFightingNum = GetUserFightingNum()
	local currXP = PlayerInfo.xp
	EnergyLastUpdateTime = PlayerInfo.energyCheckTime
	
	UpdateUserName( UserName )
	UpdateSilverAmount( SilverAmount )
	UpdateSoulAmount( SoulAmount )
	UpdateUserLevel( UserLevel )
	UpdateEnergyRestoreStatus()
	EnableTimer( EnergyStatusTimer )
	UpdateCurrentEnergy( CurrentEnergy )
	UpdatePKEnergy( TodayPKTimes )
	UpdateYuanbaoAmount( YuanbaoAmount )
	UpdateFightingNumView( CurrentTeamFightingNum )
	UpdateVIPLevel()
	UpdateXP( currXP , UserLevel )
	UpdateAllianceInfo()
	
	XCLOG( "UpdatePlayerInfo Complete")
end

function UpdateSilverAmount( NewSilverAmount )
	if NewSilverAmount==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&silver")
		local tmpString = json4lua_decode( json )
		NewSilverAmount = tonumber( tmpString )
	end
	if NewSilverAmount>=0 then
		SilverAmountTf:setText( tostring(NewSilverAmount) )
	end
end

function UpdateSoulAmount( NewSoulAmount )
	if NewSoulAmount==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&soul")
		local tmpString = json4lua_decode( json )
		NewSoulAmount = tonumber( tmpString )
	end
	if NewSoulAmount>=0 then
		SoulAmountTf:setText( NewSoulAmount )
	end
end

CurrentYuanbaoAmount = 0
OldYuanbaoAmount = 0
function UpdateYuanbaoAmount( NewYuanbaoAmount )
	if NewYuanbaoAmount==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&coin")
		local tmpString = json4lua_decode( json )
		NewYuanbaoAmount = tonumber( tmpString )
	end
	if NewYuanbaoAmount>=0 then
		local currYuanbaoCount = tonumber( YuanBaoAmountTf:getText() )
		XCLOG( "currYuanbaoCount is " .. currYuanbaoCount )
		XCLOG( "NewYuanbaoAmount is " .. NewYuanbaoAmount )
		CurrentYuanbaoAmount = NewYuanbaoAmount
		OldYuanbaoAmount = currYuanbaoCount
		local amountGap = NewYuanbaoAmount - currYuanbaoCount
		YuanBaoAmountTf:setValueTrans( 0, amountGap, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 2, 0, "", "OnTransCoinText", "OnTransCoinTextComplete",0 )
	end
end

function OnTransCoinText( ft, c, ud )
--	XCLOG( "Cuurent value is " .. c)
	YuanBaoAmountTf:setText( OldYuanbaoAmount + int(c) )
end

function OnTransCoinTextComplete( ft, c, ud )
	XCLOG( "CurrentYuanbaoAmount is " .. CurrentYuanbaoAmount)
	YuanBaoAmountTf:setText( CurrentYuanbaoAmount )
end

function UpdateUserName( NewUserName )
	if NewUserName==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&customName")
		if json~=nil then
			NewUserName = json4lua_decode( json )
		else
			NewUserName = ""
		end
	end
	UserNameTf:setText( NewUserName )
end

function UpdateUserLevel( NewLevel )
	if NewLevel==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		local tmpString = json4lua_decode( json )
		NewLevel = tonumber( tmpString )
	end
	XCLOG( "NewLevel : " .. NewLevel )
	if NewLevel>0 then
		UserLevelTf:setText( GetMultiLang( "ml_Header&&level") .. NewLevel )
		if PlatformMKHTrackingLevelUp ~= nil then
    		PlatformMKHTrackingLevelUp(NewLevel)
    	end
	end
end

--更新帮派名称
function UpdateAllianceInfo()
	XCLOG( "Enter UpdateAllianceInfo")
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info" )
	if json==nil or json=="" then
		return
	end
	XCLOG( "UpdateAllianceInfo alliance_info : " .. json )
	local allianceInfo = json4lua_decode( json )

	if allianceInfo.name~=nil then
		ArenaTitleTf:setText( allianceInfo.name )
	else
		ArenaTitleTf:setText( GetMultiLang("ml_Header&&none_alliance") )
	end
	
	if allianceInfo.icon~=nil then
		local iconSrc = "png/ui/alliance/allianceIcon/icon_" .. allianceInfo.icon .. ".png"
		XCLOG( "UpdateAllianceInfo iconSrc : " .. iconSrc )
		thisGroup:RetainImage( iconSrc )
		AraneLevelIcon:setImage( iconSrc )
		AraneLevelIcon:setHide( false )
	else
		AraneLevelIcon:setHide(true)
	end
end

--更新体力值状态/倒计时--
EnergyLastUpdateTime = 0			--上一次能量恢复的时间
CurrentTime = 0						--当前时间
EnergyStatusTimer = nil				
CurrentEnergy = 0
EnergyMaskFullWidth = 158
EnergyMaskFullHeight = 21                 
function RegistEnergyStatusTimer()
	EnergyStatusTimer = RegistTimerEvent( 1, UpdateEnergyRestoreStatus, nil )
end
function UpdateEnergyRestoreStatus()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energyCheckTime")
	EnergyLastUpdateTime = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy")
	-- XCLOG("OK SHOW DataCenterGetUserArchiveObjectString " .. json .. "   " .. tostring(EnergyMax))
	CurrentEnergy = json4lua_decode( json )

	if CurrentEnergy>=EnergyMax then
		EnergyRestoreStatusTf:setText( GetMultiLang( "ml_Header&&energyFull") )
		UpdateCurrentEnergy( CurrentEnergy )
	else
		local CurrentTime = DataCenterGetServerTime()
		-- XCLOG( "～～～～～～～～～～～～～～～～～～～CurrentTime is " .. CurrentTime )
--		XCLOG( "LastCheckTime is " .. EnergyLastUpdateTime)
		local timePassed = int(CurrentTime-EnergyLastUpdateTime)
		-- XCLOG( "～～～～～～～～～～～～～～～～～～～EnergyLastUpdateTime Old is " .. EnergyLastUpdateTime )
--		XCLOG( "CurrentTime is Old " .. CurrentTime )
		-- XCLOG( "Time Passed is " .. timePassed)
		-- XCLOG( "CheckEnergy Old is " .. CurrentEnergy )
		if timePassed>=RestoreGap then
--			XCLOG( "CheckEnergy Old is " .. CurrentEnergy )
			local energyAdd = int ( ( CurrentTime-EnergyLastUpdateTime ) / RestoreGap )
			XCLOG( "Energy Add is " .. energyAdd )
			CurrentEnergy = CurrentEnergy + energyAdd
			if CurrentEnergy>EnergyMax then
				CurrentEnergy = EnergyMax
			end
--			XCLOG( "CheckEnergy New is " .. CurrentEnergy )
			EnergyLastUpdateTime = CurrentTime
			
			WriteDataToDataCenter( "player_info", "energyCheckTime", EnergyLastUpdateTime )
			WriteDataToDataCenter( "player_info", "energy", CurrentEnergy )
		end
		UpdateCurrentEnergy( CurrentEnergy )
		local timeLeft = RestoreGap - timePassed
		if timeLeft<0 then
			timeLeft = 0
		end
--		XCLOG( "TimeLeft To New Energy is " .. timeLeft )
--		XCLOG( "EnergyLastUpdateTime is " .. EnergyLastUpdateTime )
--		XCLOG( "CurrentTime is " .. CurrentTime )
		EnergyRestoreStatusTf:setText( GetMultiLang( "ml_Header&&energyRecoverTime") .. FormatDuration(timeLeft) )
	end
end

--更新体力值--
function UpdateCurrentEnergy( NewEnergy )
	if NewEnergy>=0 then
		CurrentEnergyTf:setText( NewEnergy .. "/" .. EnergyMax )
		local NewEnergyMaskX = EnergyMaskFullWidth * ( NewEnergy/EnergyMax )
		EnergyMask:setPosition(NewEnergyMaskX,0)
		CurrentEnergy = NewEnergy
	end
end

XPBarTotalWidth = 596
XPBarLeftWidth = 7
XPBarRightWidth = 5
XPBarMiddleWidth = 584
XPBarHeight = 11

function UpdateXP( currXP, currLevel )
	XCLOG( "Enter UpdateXP")
	--todo
	local json = nil
	if currXP==nil then
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&xp")
		XCLOG( "xp json : " .. json )
		currXP = json4lua_decode( json )
	end
	XCLOG( "currXP : " .. currXP )
	
	if currLevel==nil then
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level")
		XCLOG( "level json : " .. json)
		currLevel = json4lua_decode( json )
        if (currLevel == 0) then
            currLevel = 1
        end
	end
	XCLOG( "currLevel : " .. currLevel )

	local json = DataCenterGetUserArchiveObjectString( "user_level&&" .. currLevel .. "&&xp" );
	local currLevelXPNeed = json4lua_decode( json )
	XCLOG("currLevelXPNeed~~~~"..currLevelXPNeed)
	XCLOG("currLevelXPNeed~~~~"..LevelMax)
--	local nextLevelXPNeed = currLevelXPNeed
	if currLevel<LevelMax then
		json = DataCenterGetUserArchiveObjectString( "user_level&&" .. (currLevel+1) .. "&&xp" );
		local nextLevelXPNeed = json4lua_decode( json )
		XCLOG("nextLevelXPNeed~~~~"..nextLevelXPNeed)
		local allXPNeedToNextLevel = nextLevelXPNeed - currLevelXPNeed
		local xpAmountOverCurrLevel = currXP - currLevelXPNeed
		if xpAmountOverCurrLevel<0 then
			xpAmountOverCurrLevel = 0
		end
		
		ExpFilterLeft = Header_ExpProgressBar_LeftPart
		ExpFilterCenter = Header_ExpProgressBar_CenterPart
		ExpFilterRight = Header_ExpProgressBar_RightPart
		
		local barLength = int( xpAmountOverCurrLevel/allXPNeedToNextLevel*XPBarTotalWidth )
		if barLength>XPBarTotalWidth then
			barLength = XPBarTotalWidth
		end
		XCLOG( "XP Bar Length is " .. barLength )
		if xpAmountOverCurrLevel==0 then
			XCLOG( "Hide all exp bar")
			ExpFilterLeft:setHide( true )
			ExpFilterCenter:setHide( true )
			ExpFilterRight:setHide( true )
		elseif barLength<(XPBarLeftWidth+XPBarRightWidth) then
			ExpFilterLeft:setHide( false )
			ExpFilterCenter:setHide( true )
			ExpFilterRight:setHide( true )
			
			ExpFilterLeft:setX( 0 )
			ExpFilterLeft:setSize( barLength,XPBarHeight )
		else
			ExpFilterLeft:setHide( false )
			ExpFilterLeft:setX( 0 )
			ExpFilterLeft:setSize( XPBarLeftWidth,XPBarHeight)
			
			
			ExpFilterCenter:setHide( false )
			ExpFilterCenter:setX( XPBarLeftWidth )
			ExpFilterCenter:setSize( barLength-XPBarLeftWidth-XPBarRightWidth, XPBarHeight)
			XCLOG( "CenterPart Length is " .. barLength-XPBarLeftWidth-XPBarRightWidth)
			
			ExpFilterRight:setHide( false )
			ExpFilterRight:setX( barLength-XPBarRightWidth )
			ExpFilterRight:setSize( XPBarRightWidth , XPBarHeight)
		end
	else
		ExpFilterLeft:setHide( false )
		ExpFilterLeft:setX( 0 )
		ExpFilterLeft:setSize( XPBarLeftWidth,XPBarHeight)
			
			
		ExpFilterCenter:setHide( false )
		ExpFilterCenter:setX( XPBarLeftWidth )
		ExpFilterCenter:setSize( XPBarTotalWidth-XPBarLeftWidth-XPBarRightWidth, XPBarHeight)
		XCLOG( "CenterPart Length is " .. XPBarTotalWidth-XPBarLeftWidth-XPBarRightWidth)
			
		ExpFilterRight:setHide( false )
		ExpFilterRight:setX( XPBarTotalWidth-XPBarRightWidth )
		ExpFilterRight:setSize( XPBarRightWidth , XPBarHeight)
	end
	
	
end

--更新竞技场能量--
function UpdatePKEnergy( todayPKTimes )
	if todayPKTimes==nil then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&arenaCount")
		todayPKTimes = json4lua_decode( json )
	end
	local currVIPLevel = GetVipLevel ()
	local maxPKTimes = DataCenterGetUserArchiveObjectString( "user_vip&&" .. currVIPLevel .. "&&arenaCount" )
	XCLOG( GetMultiLang( "ml_Header&&arena_times_left") )
	Header_PKEnergyAmountTxt:setText( GetMultiLang2( "ml_Header&&arena_times_left", 1, tostring(maxPKTimes-todayPKTimes) ) )
end



function GetVipLevel ()
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
	local vipPoint = json4lua_decode( json )
	local currVIPLevel = DataCenterVipExp2Level(vipPoint)
	return currVIPLevel
end

--刷新战斗力
function UpdateFightingNum ( ... )
	local oldFightingNum = CurrentTeamFightingNum
    XCLOG( "oldFightingNum : " .. tostring(oldFightingNum))
	local fightingNum = GetUserFightingNum()
	CurrentTeamFightingNum = fightingNum
    local fightingNumChanged = fightingNum - oldFightingNum
    local fightingNumEffectType = nil
    if fightingNumChanged>0 then
    	fightingNumEffectType = FIGHTING_NUM_EFFECT_ADD
        UpdateTask(TASK_CHECK_TYPE_FIGHT_POINT_UP)
    else
    	fightingNumEffectType = FIGHTING_NUM_EFFECT_SUB
    	fightingNumChanged = 0 - fightingNumChanged
    end
    if fightingNumChanged~=0 then
    	ShowFightingNumEffect( fightingNumEffectType, fightingNumChanged )
    end

  --   if fightingNumChanged >= 1000 then
  --   	local DataTable = {}
		-- DataTable[1] = "User.setBattlePoint"
		-- DataTable[2] = {fightingNum}
		-- local paraTableJsonStr = json4lua_encode( DataTable )
		-- XCLOG( "Json For Send : " .. paraTableJsonStr )
		-- sendBackEndRequest(thisGroup, paraTableJsonStr, "OnUpdateFightNum", 1)
  --   end
    
    UpdateFightingNumView( fightingNum )
end

function OnUpdateFightNum( msg, is )
    local ec = is:readInt()
    local ud = is:readInt()
    if (ec ~= 0) then
    	XCLOG("更新战力失败")
    end 
end

--更新战斗力数值--
function UpdateFightingNumView( Value )
	BuildFightingNum( FightingNumContainer, Value, 9999999, FightingNumImageFileNames, 31, 40, -14, true )
end

function BuildFightingNum( container, value, maxValue, resourceArray, numImageWidth, numImageHeight, numGap, center )
	if value>maxValue then
		value = maxValue
	end
	XCLOG( "fightingNum Value : " .. value)
	container:deleteAllSubView()
	
	local Nums = {}
	local powValue = 0
	--创建有效数字数组--
	while value>0 do
		powValue = value % 10
		value = int(value / 10)
		table.insert( Nums,powValue )
	end
	--为数字赋值--
	local numLength = #Nums
	local currNum = nil
	local numTotalWidth = numLength * numImageWidth + numGap * ( numLength-1 )
	local baseView = AddView( container, "base", 0, 0, numTotalWidth, numImageHeight, false, false )
	for i=1,numLength do
		currNum = table.remove( Nums )
		XCLOG( "curr fighting num : " .. currNum)
		XCLOG( "img offsetX : " ..(numImageWidth+numGap)*(i-1) )
		AddImageView(baseView, tostring(currNum) , (numImageWidth+numGap)*(i-1), 0, numImageWidth, numImageHeight, false, false, false, resourceArray[currNum])
	end
	
	--居中显示--
	if center==true then
		local containerWidth = container:getWidth()
		local containerHeight = container:getHeight()
		XCLOG( "containerWidth : " .. containerWidth )
		XCLOG( "containerHeight : " .. containerHeight )
		XCLOG( "numTotalWidth : " .. numTotalWidth )
		baseView:setPosition( (containerWidth-numTotalWidth)/2, (containerHeight-numImageHeight)/2 )	
	end
	local baseViewX = baseView:getX()
	local baseViewY = baseView:getY()
	local baseViewWidth = baseView:getWidth()
	local baseViewHeight = baseView:getHeight()
	return baseViewX , baseViewY, baseViewWidth, baseViewHeight, baseView
end

function ShowFightingNumEffect( type, value )
	if type==FIGHTING_NUM_EFFECT_ADD then
		local resourceArray = {}
		resourceArray[0] = "png/ui/numbers/fightingNum/0_green.png"
		resourceArray[1] = "png/ui/numbers/fightingNum/1_green.png"
		resourceArray[2] = "png/ui/numbers/fightingNum/2_green.png"
		resourceArray[3] = "png/ui/numbers/fightingNum/3_green.png"
		resourceArray[4] = "png/ui/numbers/fightingNum/4_green.png"
		resourceArray[5] = "png/ui/numbers/fightingNum/5_green.png"
		resourceArray[6] = "png/ui/numbers/fightingNum/6_green.png"
		resourceArray[7] = "png/ui/numbers/fightingNum/7_green.png"
		resourceArray[8] = "png/ui/numbers/fightingNum/8_green.png"
		resourceArray[9] = "png/ui/numbers/fightingNum/9_green.png"
		local numStartX, numStartY, numTotalWidth, numTotalHeight,baseView = BuildFightingNum( FightingNumAddEffectContainer, value, 999999, resourceArray, 31, 40, -14, true )
		AddImageView( FightingNumAddEffectContainer, "add", numStartX-10, 3, 28, 33, false, false, false, "png/ui/icons/icon_add_green.png")
		baseView:setX( baseView:getX()+14 )
		local posX = FightingNumAddEffectContainer:getX()
		XCLOG( "OldX : " .. posX )
		XCLOG( "OldY : " .. FightingNumAddEffectOriginalY )
		XCLOG( "NewY : " .. FightingNumAddEffectOriginalY+FightingNumAddEffectAnimationOffsetY )
		FightingNumAddEffectContainer:setHide( false )
		FightingNumAddEffectContainer:setPositionTrans( posX, FightingNumAddEffectOriginalY, posX, (FightingNumAddEffectOriginalY+FightingNumAddEffectAnimationOffsetY), 
							TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, FightingNumEffectDuration, 0, "", "", "OnFightingNumEffectComplete", 1)
		FightingNumAddEffectContainer:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, FightingNumEffectDuration, 0, "", "", "OnFightingNumEffectComplete", 1)
	elseif type==FIGHTING_NUM_EFFECT_SUB then
		local resourceArray = {}
		resourceArray[0] = "png/ui/numbers/fightingNum/0_red.png"
		resourceArray[1] = "png/ui/numbers/fightingNum/1_red.png"
		resourceArray[2] = "png/ui/numbers/fightingNum/2_red.png"
		resourceArray[3] = "png/ui/numbers/fightingNum/3_red.png"
		resourceArray[4] = "png/ui/numbers/fightingNum/4_red.png"
		resourceArray[5] = "png/ui/numbers/fightingNum/5_red.png"
		resourceArray[6] = "png/ui/numbers/fightingNum/6_red.png"
		resourceArray[7] = "png/ui/numbers/fightingNum/7_red.png"
		resourceArray[8] = "png/ui/numbers/fightingNum/8_red.png"
		resourceArray[9] = "png/ui/numbers/fightingNum/9_red.png"
		local numStartX, numStartY, numTotalWidth, numTotalHeight, baseView = BuildFightingNum( FightingNumSubEffectContainer, value, 999999, resourceArray, 31, 40, -14, true )
		AddImageView( FightingNumSubEffectContainer, "sub", numStartX-10, 13, 28, 13, false, false, false, "png/ui/icons/icon_sub_red.png")
		baseView:setX( baseView:getX()+14 )
		local posX = FightingNumSubEffectContainer:getX()
		XCLOG( "OldX : " .. posX )
		XCLOG( "OldY : " .. FightingNumSubEffectOriginalY )
		XCLOG( "NewY : " .. FightingNumSubEffectOriginalY+FightingNumSubEffectAnimationOffsetY)
		FightingNumSubEffectContainer:setHide( false )
		FightingNumSubEffectContainer:setPositionTrans( posX,FightingNumSubEffectOriginalY,posX, (FightingNumSubEffectOriginalY+FightingNumSubEffectAnimationOffsetY), 
						TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT,TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, FightingNumEffectDuration, 0, "", "", "OnFightingNumEffectComplete", 1)
		FightingNumSubEffectContainer:setAlphaTrans(255, 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, FightingNumEffectDuration, 0, "", "", "OnFightingNumEffectComplete", 1)
	end
end

function OnFightingNumEffectComplete()
	FightingNumAddEffectContainer:setHide(true)
	FightingNumSubEffectContainer:setHide(true)
end

function WriteDataToDataCenter( type, subType, value )
	DataCenterUpdateUserArchiveObject( "UserArchive&&" .. type .. "&&" .. subType, value )
end

function UpdateVIPLevel()
	XCLOG( "Enter UpdateVIPLevel")
	local currVIPLevel = GetVipLevel()
	local vipIconSrc = "png/arena/v" .. currVIPLevel .. ".png"
	thisGroup:RetainImage( vipIconSrc )
	Header_VIPLevelIcon:setImage( vipIconSrc )

end

-- *************************************************
-- 按钮点击处理
-- *************************************************
function OnBuyEnergyButtonPressed( self )
	XCLOG( "OnBuyEnergyButtonPressed 1")
	local json = DataCenterGetUserArchiveObjectString( "global_setting&&maxEnergyNum" )
	local info = json4lua_decode( json )
	local maxEnergyNum = info.value
	XCLOG( "maxEnergyNum : " .. maxEnergyNum )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&energy" )
	local currEnergy = json4lua_decode( json )
	XCLOG( "currEnergy : " .. currEnergy )
	if currEnergy>=maxEnergyNum then
		ShowFloatMessage( GetMultiLang( "ml_GeneralLang&&enengy_reach_max" ), 1 )
		return
	end
	
	XCLOG( "OnBuyEnergyButtonPressed 2")
	json = DataCenterGetUserArchiveObjectString( "global_setting&&buyEnergyNum" )
	local energyCount = json4lua_decode( json )
	
	local coinCost = GetEnergyCost()	
	XCLOG( "OnBuyEnergyButtonPressed 3")
	local bos = ByteArrayOutputStream()
	local contentInfo =GetMultiLang2( "ml_Header&&buyEnergyConfirm", 2, tostring(coinCost), tostring(energyCount.value) ) 
	bos:writeUTF8( contentInfo )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_BUY_ENERGY, bis , "MessageLayer" )
end

function GetEnergyCost()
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
		buyedTimes = buyedTimes + 1
	end
	
	return ( buyedTimes*buyEnergyMod1 + buyEnergyMod2 )
end

--处理竞技场官衔的属性加成
function OnPKTitleButtonPressed( self )
	ShowPKTitleToolTip()
end

function OnPKTitleButtonReleased( sef )
	HidePKTitleToolTip()
end

function ShowPKTitleToolTip()
	local AddOnTfViews = {}
	AddOnTfViews[1] = Header_PKTitleToolitp_HPAddOnTf
	AddOnTfViews[2] = Header_PKTitleToolitp_AttackAddOnTf
	AddOnTfViews[3] = Header_PKTitleToolitp_DefenseAddOnTf
	AddOnTfViews[4] = Header_PKTitleToolitp_RecoveryAddOnTf
	
	local AddOnLangKeys = {}
	AddOnLangKeys[1] = "hp"
	AddOnLangKeys[2] = "attack"
	AddOnLangKeys[3] = "defense"
	AddOnLangKeys[4] = "recovery"
	
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&title")
	arenaLevel = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "arena_title&&" .. arenaLevel .. "&&attrs")
	XCLOG("OK IN ShowPKTitleToolTip   arenaLevel:" .. tostring(arenaLevel) .. " json:" .. tostring(json))
	local addOnInfo = json4lua_decode( json )
	local length = #addOnInfo
	for i=1	, length do
		if addOnInfo[i]~=nil and addOnInfo[i][2]~=nil then
			AddOnTfViews[i]:setText( GetMultiLang("ml_HeroFullInfoWindow&&" .. AddOnLangKeys[i]) .. " +" .. addOnInfo[i][2] )
			if addOnInfo[i][2]==0 then
				AddOnTfViews[i]:setColor( FONT_COLOR_WHITE )
			else
				AddOnTfViews[i]:setColor( FONT_COLOR_GREEN )			
			end
		end
	end
	
	Header_PKTitleToolitp:setHide( false )
end

function HidePKTitleToolTip()
	local AddOnLangKeys = {}
	AddOnLangKeys[1] = "hp"
	AddOnLangKeys[2] = "attack"
	AddOnLangKeys[3] = "defense"
	AddOnLangKeys[4] = "recovery"
	
	local AddOnTfViews = {}
	AddOnTfViews[1] = Header_PKTitleToolitp_HPAddOnTf
	AddOnTfViews[2] = Header_PKTitleToolitp_AttackAddOnTf
	AddOnTfViews[3] = Header_PKTitleToolitp_DefenseAddOnTf
	AddOnTfViews[4] = Header_PKTitleToolitp_RecoveryAddOnTf
	
	for i=1, 4 do
		AddOnTfViews[i]:setText( GetMultiLang("ml_HeroFullInfoWindow&&" .. AddOnLangKeys[i]) .. " +0" )
		AddOnTfViews[i]:setColor( FONT_COLOR_WHITE )
	end
	
	Header_PKTitleToolitp:setHide( true )
end


function RefreshLevelRechargeInMGH3()
	local targetLevel = tonumber(GetDataFromDataCenterByKey("UserArchive&&switchl_config&&MGH3LevelRecharge&&value"))
    if targetLevel == nil then
        targetLevel = 99999
    end
    local level = GetDataFromDataCenterByKey("UserArchive&&player_info&&level")
    if targetLevel > level then
    	Header_YuanBaoView_FX:setHide(true)
		Header_YuanBaoView_LevelRechargeButton:setHide(true)
    else
		Header_YuanBaoView_FX:setHide(false)
		Header_YuanBaoView_LevelRechargeButton:setHide(false)
    end
end

function OnLevelRechargeButtonButtonPressed( self )
	if PlatformAPPYNLevelRecharge ~= nil then
        -- PlatformAPPYNLevelRecharge()
    end
end

-- *************************************************
-- 越南12岁提示按钮相关逻辑
-- *************************************************


function ShowTwelveYearTipButton()
	TwelveYearTipButton:setHide(false)
	TwelveYearOldImage:setHide(false)
end

function HideTwelveYearTipButton()
	TwelveYearTipButton:setHide(true)
	TwelveYearOldImage:setHide(true)
end

function OnTwelveYearTipButtonPressed()
	ShowMessage( Header, "", nil, GetMultiLang( "ml_GeneralLang&&twelve_year_tip_yn" ), nil,nil, nil, nil,false )
	-- ShowFloatMessage( GetMultiLang( "ml_GeneralLang&&twelve_year_tip_yn" ), 1 )
end


-- *************************************************
-- onEvent Functions
-- *************************************************

function SendPlatformStatistics()
	local channelID = getConfig("channel")
	if channelID == CHANNEL_ANDROID_SYM or channelID == CHANNEL_ANDROID_SYM2 then
        ChannelSYMLevelStatistics("levelup")
    elseif channelID == CHANNEL_ANDROID_CN_RD_2 or channelID == CHANNEL_IOS_CN_RD_2 or channelID == CHANNEL_IOS_CN_RD_3 or channelID == CHANNEL_ANDROID_CN_JIANWAN or channelID == CHANNEL_IOS_CN_JIANWAN then
    	ChannelRDLevelStatistics("levelup")
    end
end























