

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

WantOpenWindowName = nil
LastWindowName = nil


AllShowKey = {}		-- 存储所哟已显示的cardKey
AllShowView = {}	-- 存储所有list中的view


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
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    InitData()
    initView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()
    WantOpenWindowName = nil
end

function onLoad()
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    HeroContainer = MainWindow_RightPart_HeroContainer

    thisGroup:addListener("NetWork")

    InitXmlAllData()
    TimerInitialization()

end

function InitXmlAllData(  )
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_HeroBookDetailInfoWindow&&heroBookTitle"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_RECORD_LAST_WINDOW_2 then
        LastWindowName = is:readUTF8()
   
    elseif msgid == EVENT_GAME_LOG_OUT then
        XCLOG("ok in EVENT_GAME_LOG_OUT")
        AllShowKey = nil
        AllShowKey = {}
        AllShowView = nil
        AllShowView = {}
        HeroContainer:deleteAllSubView()
    end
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

function OnHideTweenComplete( ft, c, ud )
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end


function InitData()
    Heros = {}
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data")
    ArchiveHeroData = json4lua_decode( jsonStr )

    XCLOG("ArchiveHeroData jsonStr __ " .. jsonStr)


    jsonStr = DataCenterGetUserArchiveObjectMemberKeys("card_base")
    AllCardBaseKeys = json4lua_decode(jsonStr)

    table.sort(AllCardBaseKeys, SortKeyFunc)

end

function SortKeyFunc(a, b)
    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. a .. "&&cardNum")
    local aCardNum = json4lua_decode(jsonStr)

    jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. b .. "&&cardNum")
    local bCardNum = json4lua_decode(jsonStr)

    return aCardNum < bCardNum
end


function initView()

    AddHeroToList()
end



function AddHeroToList()
    HeroItemWidth    = 105
    HeroItemHeight   = 105
    GapX             = 10
    GapY             = 10
    RowHeight        = 105
    RowWidth         = 565

    NextItemX        = 0
    HeroListRowY     = 0
    HeroIndex        = 0
    HeroItemOffsetX  = 0
    HeroItemOffsetY  = 0
    
--    HeroContainer:deleteAllSubView()
    HeroContainer:scrollToTop()

  --  HeroData = {}

  --  local tempData = Heros -- GetHerosTd()
  --  local heroNum = #tempData
    local i = 1
    local j = 1

    local len1 = #AllCardBaseKeys

    local targetKey = GetTargetKey(len1)


    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. targetKey .. "&&cardNum")
    XCLOG("jsonStr __ " .. jsonStr)
    local len2 = tonumber( jsonStr )

	XCLOG("ArchiveHeroData json : " .. json4lua_encode(ArchiveHeroData))

    HeroItemOffsetX = 37.5
    XCLOG("len2 __ " .. len2)

    for k=1, len2 do
        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, k, AllCardBaseKeys[1])
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        j = j + 1
        if (j > 5) then
            HeroItemOffsetX = 37.5
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY

            j = 1
            i = i + 1
        end
    end
end

function GetTargetKey()
    local len = #AllCardBaseKeys
    local loopFlag = true
    local tmpCount = 0

    local jsonStr = nil
    local len2 = 0

    while loopFlag do

        jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. AllCardBaseKeys[len-tmpCount] .. "&&cardNum")
        len2 = tonumber( jsonStr )

        if ( len2 < 1000 ) then
            loopFlag = false
            return AllCardBaseKeys[len-tmpCount]
        end
        tmpCount = tmpCount + 1
    end

end


function AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, index, cardKey)

    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"
    local levelInfo = nil

    local baseview = nil
	if AllShowView[index] == nil then
		baseview = AddView( HeroContainer, "itembaseview", HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight, false, false )
	else
		baseview = AllShowView[index]
	end

    local showHeroFlag = false

    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. cardKey .. "&&cardNum")
    local cardNum = tonumber(jsonStr)

    local changeDarkFlag = false

    XCLOG(" cardKey :  " .. cardKey)

    if (index == cardNum) then

		
        table.remove(AllCardBaseKeys, 1)

		if (AllShowKey[tostring(cardKey)] == nil) then
		
			if (ArchiveHeroData[tostring(cardKey)] ~= nil) then
				showHeroFlag = true
				baseview:deleteAllSubView()
				
				local value = ArchiveHeroData[tostring(cardKey)]
				if (value == 1) then
					changeDarkFlag = true
				end

				AllShowKey[tostring(cardKey)] = value
			
			else
			
				if (AllShowView[index] ~= nil) then
					return
				end
			end
		
		else

			if (ArchiveHeroData[tostring(cardKey)] ~= AllShowKey[tostring(cardKey)]) then
				baseview:enableBrightnessDecay(1)
			end
			
			return
		end
		
	else
		if (AllShowView[index] ~= nil) then
			return
		end

	end

	AllShowView[index] = baseview

    if (string.len(index) == 1) then
        index = "00" .. index
    elseif (string.len(index) == 2) then
        index = "0" .. index
    end

	XCLOG("ADD  VIEW !!! showHeroFlag >>> " .. tostring(showHeroFlag))

    if (showHeroFlag ~= true) then
        AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, "png/ui/frames/hero_lock_frame.png")
        local herobottomview = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)
        AddLabelView( herobottomview, "herolevel", 0, 0, 84, 21, AlignCenter,LevelFontType, LevelCostFontSize, LevelFontColor, false, index )
        return
    end

    jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. cardKey)
    XCLOG("jsonStr ____  " .. jsonStr)
    local data = json4lua_decode( jsonStr )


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
    local heroBgUrl = "png/ui/frames/" .. qualityType .. "_bg.png"
    local heroFrameUrl = "png/ui/frames/" .. qualityType .. "_frame.png"

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl)

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        local heroShowType = data.HeroShowType
        XCLOG("heroShowType..."..heroShowType)
        if heroShowType == 1 then
            ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. "3.png"
        elseif heroShowType == 2 then
            ImageUrl = "png/item/hero_silhouette/" .. data.cid  .. ".png"
        else 
            ImageUrl = "png/item/hero_silhouette/normalHeroSilhouette.png"
        end

        --ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl)
    end


    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png")
    local herobottomview = AddView(baseview, "bottomview", 10, HeroItemHeight-15, 84, 19, false, false)

    AddLabelView( herobottomview, "herolevel", 0, 0, 84, 21, AlignCenter,LevelFontType, LevelCostFontSize, LevelFontColor, false, index )

    local btn = AddButtonView( baseview, cardKey, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    btn:setDefaultClick(false)

    if (changeDarkFlag) then
        baseview:enableBrightnessDecay(0.4)
    end
   

end

function OnHeroItemClicked(btn)
    local tag = btn:getTag()
    XCLOG("tag ___ " .. tag)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tag )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HEROID, bis, "HeroBookDetailInfoWindow" )

    local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( "HeroBookDetailInfoWindow" )
    bos2:writeBool( true )
    bos2:writeBool( true )
    local bis2 = OutputStreamToInputStream( bos2 )
    sendEvent( EVENT_OPEN_WINDOW, bis2, "UIMainView" )

end




function OnGoBackButtonPressed()
    if (LastWindowName ~= nil) then
        WantOpenWindowName = LastWindowName
        LastWindowName = nil
    else
        WantOpenWindowName = "AllHerosWindow"
    end
    AnimationOnHide()

end

-- *************************************************
-- onEvent Functions
-- *************************************************

































