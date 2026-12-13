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
WindowMode              = nil

STARSTYLE               = 0
LEVELSTYLE              = 1
TYPESTYLE               = 2
XINFASTYLE              = 3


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
local heroArray                     = {}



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
LingShouScoreView = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

	
	CreateLingShouList()

end

function onHide()
   
end

function onLoad()
	InitLingShou()
	InitializationXMLText()
    thisGroup:addListener("NetWork")
end

function InitializationXMLText( ... )
	MainWindow_TopRightPanel_PieceButton:setText(GetMultiLang("ml_LingShouWindow&&lingShouPiece"))
	MainWindow_TopRightPanel2_PieceButton:setText(GetMultiLang("ml_LingShouWindow&&lingshou"))
	MainWindow_TopLeftPanel_Title1:setText(GetMultiLang("ml_LingShouWindow&&lingShouSelect"))
	MainWindow_TopLeftPanel_Title2:setText(GetMultiLang("ml_LingShouWindow&&lingShouPieceSelect"))
end

--灵兽
function InitLingShou()
	LingShouScoreView = MainWindow_TopRightPanel_AnimalList
	LingShouPieceButton = MainWindow_TopRightPanel_PieceButton
end

LingShouTable = {}
LINE_COUNT  = 5
CurAddedLingShouTable = {}
function InitLingShouData()
	LingShouTable = {}
	local lingShouTable = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
	XCLOG("lingShouTable:"..json4lua_encode(lingShouTable))
	if lingShouTable == nil then
		lingShouTable = {}
	end

	local isAddToList = true
	for k,v in pairs(lingShouTable) do
		isAddToList = true
		--没有佩戴过
		if v.ownerId ~= 0 then
			isAddToList = false
		end

		local price = GetDataFromDataCenterByKey("item_lingshou&&"..v.itemId.."&&changePointNum")
		XCLOG("price:"..tostring(price))
		if (price == nil) or (tonumber(price) <= 0) then
			isAddToList = false
		end

		--已经在炼化表里
		XCLOG("CurAddedLingShouTable.."..json4lua_encode(CurAddedLingShouTable))
		for addIndex,equip2Tab in pairs(CurAddedLingShouTable) do
			if v.id == equip2Tab.dbId then
				isAddToList = false
			end
		end

		if v.xp > 0 then
			isAddToList = false
		end

		--添加到表
		if isAddToList == true then
			table.insert(LingShouTable,v)
		end
	end
	XCLOG("LingShouTable...:"..json4lua_encode(LingShouTable))

	if #LingShouTable == 0  then
		MainWindow_NoRefiningView:setHide(false)
	else
		MainWindow_NoRefiningView:setHide(true)
	end
end

function InitLingShouData2()
	LingShouTable = {}
	local lingShouTable = GetDataFromDataCenterByKey("UserArchive&&user_lingshou")
	XCLOG("lingShouTable:"..json4lua_encode(lingShouTable))
	if lingShouTable == nil then
		lingShouTable = {}
	end

	local isAddToList = true
	for k,v in pairs(lingShouTable) do
		isAddToList = true
		--没有佩戴过
		if v.ownerId ~= 0 then
			isAddToList = false
		end

		local price = GetDataFromDataCenterByKey("item_lingshou&&"..v.itemId.."&&changePointNum")
		XCLOG("price:"..tostring(price))
		if (price == nil) or (tonumber(price) <= 0) then
			isAddToList = false
		end

		if v.xp == 0 then
			isAddToList = false
		end

		--添加到表
		if isAddToList == true then
			table.insert(LingShouTable,v)
		end
	end
	XCLOG("LingShouTable...:"..json4lua_encode(LingShouTable))

	if #LingShouTable == 0  then
		MainWindow_NoRefiningView:setHide(false)
	else
		MainWindow_NoRefiningView:setHide(true)
	end
end

function CreateLingShouList()
	LingShouScoreView:deleteAllSubView()
	local posX = 40
	local posY = 0
	local index = 1
	for k,v in pairs(LingShouTable) do
		if index > LINE_COUNT then
			posX = 40
			posY = posY + 115
			index = 1
		end

		CreateOneLingShouCell(posX,posY,v.id,v.itemId)
		posX = posX + 115
		index = index + 1
	end
	LingShouScoreView:setSize(LingShouScoreView:getWidth(),LingShouScoreView:getHeight())
end

function CreateOneLingShouCell(posX,posY,dbId,itemId)
	local baseView =  AddView(LingShouScoreView, "baseView", posX, posY, 103, 103, true, false)
	local src = GetItemImageByID( itemId )
	XCLOG("src:"..src)
	AddImageView( baseView, "img", 0, 0, 103, 103, false, false, false, src, false)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	if (IsYNPlatformChannel() == true) then
		AddRichTextView( baseView, "name",  10, 70, 83, 50, true,"Default-20", 20, "ffffffff", false, name )
	else
		AddLabelView( baseView, "name", 0, 90, 103, 22, AlignCenter, "Default-20", 20,"ffffffff", false, name)
	end
		
	local btn = AddButtonView( baseView, dbId, 0, 0, 103, 103, "OnAddLingShou" , "", 10, "", false, "", "", "", 0)
    btn:setDefaultClick(false)
end

function OnAddLingShou( self )
	XCLOG("selfTag:"..self:getTag())
	local dbId = self:getTag()

	local bos = ByteArrayOutputStream()
	bos:writeInt( tonumber(CurrentType) )
    bos:writeInt( tonumber(dbId) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_LINGSHOU_DBID, bis, "PieceShopWindow")

    ShowWindowByName("PieceShopWindow")
end

function OnCheckEquip2Pieces()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurAddedEquip2Table) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_ANIMAL_PIECE_WINDOW, bis, "PieceWindow")
	ShowWindowByName("PieceWindow")
end

TYPE_REFINE     = 1 --炼化
TYPE_RENASCENE  = 2 --重生
CurrentType = 0
-- *************************************************
-- onEvent Functions
-- *************************************************
function onEvent(msgid, is)
    if msgid == EVENT_SEND_CUSTOM_REWARDS_LIST then
    	local ShowType = is:readInt()
    	CurrentType = ShowType
    	if ShowType == TYPE_REFINE then
    		local str = is:readUTF8()
    		XCLOG("str.."..str)
    		CurAddedLingShouTable = json4lua_decode(str)
    		InitLingShouData()
    		MainWindow_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_LingShouWindow&&nothingToRefining2"))
    		LingShouPieceButton:setHide(false)
    	elseif ShowType == TYPE_RENASCENE then
    		InitLingShouData2()
    		MainWindow_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_LingShouWindow&&noneResetHero"))
    		LingShouPieceButton:setHide(true)
    	end
    	
    end
end

function OnGoBackButtonPressed( self )
	ShowWindowByName("PieceShopWindow")
end






















