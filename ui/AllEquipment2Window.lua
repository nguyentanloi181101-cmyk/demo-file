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


customFilter_UPSTAR = false
customFilter_NOTUPSTAR = false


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
Equip2ScoreView = nil
Equip2PieceScoreView = nil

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

	InitEquipment2Data()
	CreateEquip2List()

	-- InitEquipment2PieceTable()
	-- CreateEquip2PieceList()
end

function onHide()
   
end

function onLoad()
	InitEquipment2()
	InitializationXMLText()
    thisGroup:addListener("NetWork")
end

function InitializationXMLText( ... )
	MainWindow_TopRightPanel_PieceButton:setText(GetMultiLang("ml_AllEquipment2Window&&equip2Piece"))
	MainWindow_TopRightPanel2_PieceButton:setText(GetMultiLang("ml_AllEquipment2Window&&equip2"))
	MainWindow_TopLeftPanel_Title1:setText(GetMultiLang("ml_AllEquipment2Window&&equip2Select"))
	MainWindow_TopLeftPanel_Title2:setText(GetMultiLang("ml_AllEquipment2Window&&equip2PieceSelect"))
	MainWindow_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_AllEquipment2Window&&noneEquip2"))
end

--宝物
function InitEquipment2()
	Equip2ScoreView = MainWindow_TopRightPanel_Equip2List
	Equip2PieceScoreView = MainWindow_TopRightPanel2_Equip2PieceList
end

Equip2Table = {}
LINE_COUNT  = 5
CurAddedEquip2Table = {}
function InitEquipment2Data()
	Equip2Table = {}
	local equip2Table = GetDataFromDataCenterByKey("UserArchive&&user_equipment2")
	XCLOG("equip2Table:"..json4lua_encode(equip2Table))
	if equip2Table == nil then
		equip2Table = {}
	end

	local isAddToList = true
	for k,v in pairs(equip2Table) do
		isAddToList = true
		--没有佩戴过
		if v.ownerId ~= 0 then
			isAddToList = false
		end

		--没有宝物精华的宝物不能炼化
		--local price = GetDataFromDataCenterByKey("equipment2_shop")
		--local price = DataCenterGetCustomData("item&&"..v.itemId.."&&sellPrice")
		local price = GetDataFromDataCenterByKey("item_equipment2&&"..v.itemId.."&&changePointNum")
		XCLOG("price:"..tostring(price))
		if (price == nil) or (tonumber(price) <= 0) then
			isAddToList = false
		end

		--已经在炼化表里
		XCLOG("CurAddedEquip2Table.."..json4lua_encode(CurAddedEquip2Table))
		for addIndex,equip2Tab in pairs(CurAddedEquip2Table) do
			if v.id == equip2Tab.dbId then
				isAddToList = false
			end
		end

		if (customFilter_UPSTAR == true) then
			local starLv = v.starLevel
			if (starLv == nil) then
				starLv = 0
			end
			isAddToList = (starLv > 0)
		end

		if (customFilter_NOTUPSTAR == true) then
			local starLv = v.starLevel
			if (starLv == nil) then
				starLv = 0
			end
			isAddToList = (starLv <= 0)
		end

		if (customFilter_NOTUPSTAR == true or customFilter_UPSTAR == true) then
			if (v.itemId == 9004) then -- 宝物重生 和 分解 的时候 不希望看到经验盒
				isAddToList = false
			end
		end

		--添加到表
		if isAddToList == true then
			table.insert(Equip2Table,v)
		end
	end
	XCLOG("Equip2Table...:"..json4lua_encode(Equip2Table))

	if #Equip2Table == 0  then
		MainWindow_NoRefiningView:setHide(false)
	else
		MainWindow_NoRefiningView:setHide(true)
	end
end

function CreateEquip2List()
	Equip2ScoreView:deleteAllSubView()
	local posX = 40
	local posY = 0
	local index = 1
	for k,v in pairs(Equip2Table) do
		if index > LINE_COUNT then
			posX = 40
			posY = posY + 115
			index = 1
		end

		CreateOneEquip2Cell(posX,posY,v.id,v.itemId)
		posX = posX + 115
		index = index + 1
	end
	Equip2ScoreView:setSize(Equip2ScoreView:getWidth(),Equip2ScoreView:getHeight())
end

function CreateOneEquip2Cell(posX,posY,dbId,itemId)
	local baseView =  AddView(Equip2ScoreView, "baseView", posX, posY, 103, 103, true, false)
	local src = GetItemImageByID( itemId )
	XCLOG("src:"..src)
	AddImageView( baseView, "img", 0, 0, 103, 103, false, false, false, src, false)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	if IsYNPlatformChannel() == true then
		AddRichTextView( baseView, "name",  10, 70, 83, 50, true,"Default-20", 20, "ffffffff", false, name )
	else
		AddLabelView( baseView, "name", 0, 90, 103, 22, AlignCenter, "Default-20", 20,"ffffffff", false, name)
	end
		
	local btn = AddButtonView( baseView, dbId, 0, 0, 103, 103, "OnAddEquip2" , "", 10, "", false, "", "", "", 0)
    btn:setDefaultClick(false)
end

function OnAddEquip2( self )
	XCLOG("selfTag:"..self:getTag())
	local dbId = self:getTag()

	if (customFilter_UPSTAR == true or customFilter_NOTUPSTAR == true) then
		local bos = ByteArrayOutputStream()
		bos:writeInt( tonumber(dbId) )
		local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_EQUIP2_DBID_IS_COMING, bis, "PieceShopWindow")
	else
		local bos = ByteArrayOutputStream()
		bos:writeInt( tonumber(dbId) )
		local bis = OutputStreamToInputStream( bos )
		sendEvent( EVENT_SEND_EQUIP2_DBID, bis, "PieceShopWindow")
	end

	customFilter_UPSTAR = false
	customFilter_NOTUPSTAR = false

    ShowWindowByName("PieceShopWindow")
end

-- --碎片
-- Equipment2Piecetable = {}
-- function InitEquipment2PieceTable()
-- 	local gemData = GetDataFromDataCenterByKey("UserArchive&&user_gem")
-- 	if gemData == nil then
-- 		gemData = {}
-- 	end
-- 	XCLOG("gemData:"..json4lua_encode(gemData))
-- 	local isAddEquip2Piece = true
-- 	for k,v in pairs(gemData) do
-- 		isAddEquip2Piece = true
-- 		--宝物碎片
-- 		local itemType = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&type")
-- 		if itemType ~= 13 then
-- 			isAddEquip2Piece = false
-- 		end
-- 		--绿色和橙色
-- 		local color = GetDataFromDataCenterByKey("item_base&&"..v.itemId.."&&color")
-- 		if (color == 1) or (color == 4) then
-- 			isAddEquip2Piece = false
-- 		end
-- 		--已添加的碎片
-- 		if false then 
-- 			isAddEquip2Piece = false
-- 		end

-- 		if isAddEquip2Piece == true then
-- 			table.insert(Equipment2Piecetable , v)
-- 		end
-- 		XCLOG("Equipment2Piecetable:"..json4lua_encode(Equipment2Piecetable))
-- 	end
-- end

-- function CreateEquip2PieceList()
-- 	local posX = 40
-- 	local posY = 0
-- 	local index = 1
-- 	for k,v in pairs(Equipment2Piecetable) do
-- 		if index > LINE_COUNT then
-- 			posX = 40
-- 			posY = posY + 115
-- 			index = 1
-- 		end

-- 		CreateOneEquip2PieceCell(posX,posY,v.itemId , v.count)
-- 		posX = posX + 115
-- 		index = index + 1
-- 	end
-- 	Equip2PieceScoreView:setSize(Equip2PieceScoreView:getWidth(),Equip2PieceScoreView:getHeight())
-- end

-- function CreateOneEquip2PieceCell( posX  , posY , itemId , count)
-- 	local baseView =  AddView(Equip2PieceScoreView, "baseView", posX, posY, 103, 103, true, false)
-- 	local src = GetItemImageByID( itemId )
-- 	XCLOG("src:"..src)
-- 	AddImageView( baseView, "img", 0, 0, 103, 103, false, false, false, src, false)
-- 	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
-- 	AddLabelView( baseView, "name", 0, 90, 103, 22, AlignCenter, "Default-20", 20,"ffffffff", false, name)
-- 	AddLabelView( baseView, "count", 30, 10, 103, 22, AlignCenter, "Default-22", 22,"ffffffff", false, "X"..count)
-- 	local btn = AddButtonView( baseView, itemId, 0, 0, 103, 103, "OnAddEquip2Piece" , "", 10, "ffffffff", false, "", "", "", 1)
--     btn:setDefaultClick(false)
-- end

-- function OnAddEquip2Piece( self )
-- 	XCLOG("selfTag:"..self:getTag())
-- 	local itemId = self:getTag()
-- 	local bos = ByteArrayOutputStream()
--     bos:writeInt( tonumber(itemId) )
--     local bis = OutputStreamToInputStream( bos )
--     sendEvent( EVENT_SEND_EQUIP2_PIECE_ID, bis, "PieceShopWindow")
--     ShowWindowByName("PieceShopWindow")
-- end


--宝物与宝物碎片切换

function OnCheckEquip2Pieces()
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(CurAddedEquip2Table) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_EQUIP2PIECE_FROM_EQUIP2, bis, "PieceWindow")
	ShowWindowByName("PieceWindow")
end

-- function OnCheckEquip2()
-- 	MainWindow_TopRightPanel:setHide(false)
-- 	MainWindow_TopRightPanel2:setHide(true)
-- 	MainWindow_TopLeftPanel_Title1:setHide(false)
-- 	MainWindow_TopLeftPanel_Title2:setHide(true)
-- end

-- *************************************************
-- onEvent Functions
-- *************************************************
function onEvent(msgid, is)
    if msgid == EVENT_SEND_CUSTOM_REWARDS_LIST then
    	local str = is:readUTF8()
    	XCLOG("str.."..str)
    	CurAddedEquip2Table = json4lua_decode(str)
	elseif msgid == EVENT_ALLEQUIP2WINDOW_LIST_FILTER_UPSTAR then
		customFilter_UPSTAR = true
		customFilter_NOTUPSTAR = false
	elseif msgid == EVENT_ALLEQUIP2WINDOW_LIST_FILTER_NOTUPSTAR then
		customFilter_UPSTAR = false
		customFilter_NOTUPSTAR = true
    end
end

function OnGoBackButtonPressed( self )
	ShowWindowByName("PieceShopWindow")
end






















