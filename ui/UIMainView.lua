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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1




-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
CurrentWindow = nil
WindowWaitingForShow = nil
CurrentBgImageSrc = nil

CurrBattleBgImageSrc = nil

--需要关闭面板之前调用接口时，把当前groupId保存起来
WaitingBackendGroupID = nil

AllWindows = {}
AllWindows[1] = "HomeWindow"
AllWindows[2] = "SelectBattleWindow"
AllWindows[3] = "BattleMainWindow"
AllWindows[4] = "HeroFullInfoWindow"
AllWindows[5] = "HeroManagerWindow"
AllWindows[6] = "EditTeamWindow"
AllWindows[7] = "AllHerosWindow"
AllWindows[8] = "BagWindow"
AllWindows[9] = "CallHeroWindow"
AllWindows[10] = "UpgradeHeroWindow"
AllWindows[11] = "SwallowHeroWindow"
AllWindows[12] = "EndBattleWindow"
AllWindows[13] = "SkillUpgradeWindow"
AllWindows[14] = "SoulStoneHeroWindow"
AllWindows[15] = "SoulStoneCreateWindow"
AllWindows[16] = "SelectPartnerWindow"
AllWindows[17] = "SoulStoneChangeWindow"
AllWindows[18] = "EquipmentWindow"
AllWindows[19] = "JuniorMarketWindow"
AllWindows[20] = "HeroCallingWindow"
AllWindows[21] = "ShopWindow"
AllWindows[22] = "ActivitysWindow"
AllWindows[23] = "FriendManagerWindow"
AllWindows[24] = "FriendListWindow"
AllWindows[25] = "FriendSearchWindow"
AllWindows[26] = "FriendMessageWindow"
AllWindows[27] = "MailBoxWindow"
AllWindows[28] = "NewHeroIntroWindow"
AllWindows[29] = "RookieGuideMask"
AllWindows[30] = "VipWindow"
AllWindows[31] = "RechargeWindow"
AllWindows[32] = "HeroBookWindow"
AllWindows[33] = "HeroBookDetailInfoWindow"
AllWindows[34] = "SetupWindow"
AllWindows[35] = "OfficialWindow"
AllWindows[36] = "InviteWindow"
AllWindows[37] = "ChangeNameWindow"
AllWindows[38] = "ShowRewardsWindow"
AllWindows[39] = "EliteBattleWindow"

DefaultBackgroungds = {}
DefaultBackgroungds[BGTypeMain] 				= "png/ui/background/main_base.png"
DefaultBackgroungds[BGTypePVEBattle] 			= "png/ui/background/chapter1.png"
DefaultBackgroungds[BGTypePVPFairyland] 		= "png/ui/background/gang_bg.png"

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
	if CurrentWindow~=nil and CurrentWindow:isHide()==true and WindowWaitingForShow==nil then
		XCLOG( "ShowCurrentWindow")
		CurrentWindow:setHide(false)
	end
end

function onHide()
	if CurrentWindow~=nil then
		CurrentWindow:setHide(true)
	end
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
    
    XCLOG("***********************MainViewLoaded")
--	thisGroup:setHide(false)
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
	LoadAllWindows()
--    LoadWindowByName( "HomeWindow" )
--	LoadWindowByName( "SelectBattleWindow" )
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


WindowLoaded = {}
function onEvent(msgid, is)
	XCLOG("onEvent__+_+_+ : " .. tostring(msgid))
   	if msgid == EVENT_OPEN_WINDOW then
        HideScrollingTip()
        local windowName = is:readUTF8()
        XCLOG( "CurrentWindow is " .. windowName)
        local needBlackScreen = is:readBool()
        local needToAddToStack = is:readBool()
        if WindowLoaded[windowName]==true or windowName=="HomeWindow" then
            needBlackScreen = false
        else
            needBlackScreen = true
        end
		
		--如果需要入栈，则在打开新面板前将当前面板入栈
		if needToAddToStack==true then
			if CurrentWindow~=nil then
				local currWindowName = CurrentWindow:getID()
	        	if currWindowName~=nil then
					AddWindowToStack( currWindowName )        	
	        	end
			end
        end
        CheckRemoveStack( windowName )	--检查是否应该把将要打开的面板移出堆栈
        --打开面板
        if needBlackScreen==true then
        	WindowWaitingForShow = windowName
        	ShowBlacksScreen()
        else
        	LoadWindowByName ( windowName )
        end
        
    elseif msgid == EVENT_SHOW_BLACK_SCREEN_COMPLETE then
    	XCLOG( "Enter EVENT_SHOW_BLACK_SCREEN_COMPLETE")
    	--local callbackEvent = is:readUTF8()
    	--if CallbackName=="ShowBlackScreenCallback" then
    		ShowBlackScreenCallback()
    	--end
    --更改背景图
    elseif msgid == EVENT_CHANGE_VIEW_BACKGROUND_TYPE then
    	local bgType = is:readInt()
		local imgSrc = nil
		if bgType==BGTypePVEBattle then
    		if CurrBattleBgImageSrc==nil then
    			CurrBattleBgImageSrc = DefaultBackgroungds[bgType]
    		end
    		imgSrc = CurrBattleBgImageSrc
    	else
    		imgSrc = DefaultBackgroungds[bgType]
    	end
    	XCLOG( "CurrentBgType to show is " .. bgType )
    	XCLOG( "CurrentBgSrc to show is " .. imgSrc )
--    	local ImageSrc = is:readUTF8()
--    	XCLOG( "EVENT_CHANGE_VIEW_BACKGROUND ImageSrc : " .. ImageSrc)
    	if CurrentBgImageSrc~=imgSrc then
    		thisGroup:RetainImage(imgSrc)
    		MainView_Bg:setImage(imgSrc)
    		CurrentBgImageSrc = imgSrc
    	end
    
    elseif msgid == EVENT_CHANGE_BATTLE_BG then
    	CurrBattleBgImageSrc = is:readUTF8()
    	
    elseif msgid == EVENT_HIDE_CURRENT_WINDOW then
    	if CurrentWindow~=nil then
    		CurrentWindow:setHide( true )
--    		CurrentWindow = nil
    		XCLOG( "Hide CurrentWindow")
    	end
    
    elseif msgid == EVENT_SHOW_CURRENT_WINDOW then
    	if CurrentWindow~=nil then
    		CurrentWindow:setHide( false )
--    		CurrentWindow = nil
    	end
    
    elseif msgid == EVENT_CLICK_DOCK_TO_CHANGE_WINDOW then
        WaitingBackendGroupID = is:readUTF8()
        
    elseif msgid == EVENT_XML_LOADING_TASK_COMPLETE then
--    	LoadWindowByName( "HomeWindow" )
    	sendEvent( EVENT_ALL_WINDOWS_LOADED, bis, "UIMainFrame", true )
    	
	elseif msgid == EVENT_SHOW_LAST_WINDOW then
		OpenLastWindow()
		
	elseif msgid == EVENT_CLEAR_WINDOW_STACK then
		--清空之前打开的窗口名称栈
		ClearWindowStack()
		
	elseif msgid == EVENT_ADD_WINDOW_TO_STACK then
		local windowName = is:readUTF8()
		AddWindowToStack( windowName )
	
	end
end

function ShowBlacksScreen()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( thisGroup:getID() )
    bos:writeInt( EVENT_SHOW_BLACK_SCREEN_COMPLETE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_BLACK_SCREEN, bis, "BlackScreen" )
end

function ShowBlackScreenCallback()
	XCLOG( "Enter ShowBlackScreenCallback " )
	if WindowWaitingForShow~=nil then
		XCLOG( "WindowWaitingForShow is " .. WindowWaitingForShow )
		LoadWindowByName ( WindowWaitingForShow )
		WindowWaitingForShow = nil
	end
end

function LoadWindowByName( name )
    path = "ui/" .. name .. ".xml"
    local LastWindowName = nil
    local window=UI:FindGroup(name)
    if window==nil then
        window=UI:LoadFromXml(path)
    end
    if window~=nil then
        WindowLoaded[name]=true
        if CurrentWindow~=nil and CurrentWindow:isHide()==false then
        	LastWindowName = CurrentWindow:getID()
            --记录下上一层窗口，便于返回
            if( LastWindowName~=nil ) then
                local bos = ByteArrayOutputStream()
                bos:writeUTF8( LastWindowName )
                local bis = OutputStreamToInputStream( bos )
                sendEvent( EVENT_RECORD_LAST_WINDOW, bis, window:getID(), true )
            end
            CurrentWindow:setHide(true) 
        end

        if WaitingBackendGroupID ~= LastWindowName or CurrentWindow == nil then
            WaitingBackendGroupID = nil
            window:setHide(false)
        end
        window:setHide(false)
        CurrentWindow = window
        XCLOG( "Load Window By Name Complete")
        thisGroup:setHide( false )

	    sendEvent( EVENT_HIDE_BLACK_SCREEN, nil, "BlackScreen" )	--隐藏幕布
    end
end

WindowNameStack = {}
function AddWindowToStack( windowName )
	XCLOG( "Window to add stack is " .. windowName )
	table.insert( WindowNameStack, windowName )
	local json = json4lua_encode( WindowNameStack )
	XCLOG( "Window Stack Info After add is " .. json )
end

function CheckRemoveStack( windowName )
	--即将要打开的面板中如果已经在堆栈中，则删除 此面板及其后面的所有面板 ，防止多次点击
	local stackLength = #WindowNameStack
	local tmpTable = {}
	XCLOG( "Stack Length is " .. stackLength )
	for i=1, stackLength do
		if windowName==WindowNameStack[i] then
			break
		end
		table.insert( tmpTable, WindowNameStack[i] )
	end
	
	WindowNameStack = tmpTable
--	for i = stackLength, 1 ,-1 do
--		if windowName==WindowNameStack[i] then
--			XCLOG( "Item Count to remove is  " .. (stackLength-i+1) )
--			table.remove( WindowNameStack,  stackLength-i+1)
--			break
--		end
--	end
	XCLOG("Window Stack Info check remove is " .. json4lua_encode(WindowNameStack  ))
end

function OpenLastWindow()
	local windowName = nil
	if WindowNameStack~=nil then
		windowName = table.remove( WindowNameStack )
		local json = json4lua_encode( WindowNameStack )
		XCLOG( "Window Stack Info After remove is " .. json )
		if windowName~=nil then
			XCLOG( "back to window is " .. windowName )		
		end
	end
	
	if windowName==nil then
		XCLOG( "WindowNameStack is empty ")
		windowName = "HomeWindow"
	end
	LoadWindowByName( windowName )
end

function ClearWindowStack()
	XCLOG( "Windowname Stack Cleared")
	WindowNameStack = nil 
	WindowNameStack = {}
end


function LoadAllWindows()
	--local bos = ByteArrayOutputStream()
--    local AllWindowlength = #AllWindows
--	bos:writeInt(AllWindowlength)
--	for i = 1, AllWindowlength
--	do
--		path = "ui/" .. AllWindows[i] .. ".xml"
--		bos:writeUTF8(path)
--	end
--	local bis = OutputStreamToInputStream( bos )
--	StartLoadXMLTask(thisGroup, EVENT_XML_LOADING_TASK_COMPLETE, bis)
	
	sendEvent( EVENT_ALL_WINDOWS_LOADED, nil, "UIMainFrame" )
end

function SetBackgroundToGray()
	
end

function SetBackgroundToLight()

end


--function LoadAllWindows()
--	local AllWindowlength = #AllWindows
--	for i=0, AllWindowlength do
--		path = "ui/" .. AllWindows[i] .. ".xml"
--    	local window=UI:FindGroup(AllWindows[i])
--    	if window==nil then
--        	window=UI:LoadFromXml(path)	
--    	end
--    
--    	if window~=nil then
--        	window:setHide(true)
--    	end
--	end
--end

-- *************************************************
-- onEvent Functions
-- *************************************************


































