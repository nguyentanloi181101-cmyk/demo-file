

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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    InitData()
    InitView()
    AnimateOnShowInitialization()
    AnimationOnShow()
end

function onHide()
    TargetHeroId = nil
    CurRefiningData = {}
    CurRefiningPiece = {}
    HeroPieceFlag = false
    LingShouPieceFlag = false
    thisGroup:ReleaseAllDynamicImage()

end

function onLoad()
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    ListView = MainWindow_RightPart_ListView
    CheckUseNumView = MainWindow_CheckUseNumView
    NoRefiningView = MainWindow_RightPart_NoRefiningView

    DescriptionInfo = MainWindow_LeftPart_DescriptionPart_DescriptionInfo

    UseNum = MainWindow_CheckUseNumView_UseNum
    CheckUseNumView = MainWindow_CheckUseNumView
    SlideItem = MainWindow_CheckUseNumView_SlideItem
    SlideStripC = MainWindow_CheckUseNumView_SlideStripC
    SlideStripL = MainWindow_CheckUseNumView_SlideStripL
    SlideBgR = MainWindow_CheckUseNumView_SlideBgR

    SlideStripMinX = SlideStripL:getX() + SlideStripL:getWidth()
    SlideStripMaxX = SlideBgR:getX() + SlideBgR:getWidth() - SlideItem:getWidth()
    SlideStripTotalLen = SlideStripMaxX - SlideStripMinX

    SlideStripCX = SlideStripC:getX()
    SlideStripCW = SlideStripC:getWidth()
    SlideStripCH = SlideStripC:getHeight()
    SlideItemW = SlideItem:getWidth()
    SlideItemX = SlideItem:getX()

    OkLabel = MainWindow_CheckUseNumView_OkLabel
    CancleLabel = MainWindow_CheckUseNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckUseNumView_MaxButtonLabel

    OkLabel:setEnable(false)
    CancleLabel:setEnable(false)
    MaxButtonLabel:setEnable(false)


    OkLabel = MainWindow_CheckUseNumView_OkLabel
    CancleLabel = MainWindow_CheckUseNumView_CancleLabel
    MaxButtonLabel = MainWindow_CheckUseNumView_MaxButtonLabel

    InitXmlAllText()
    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_RightPart_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_PieceWindow&&noneThisTypePiece"))
    MainWindow_CheckUseNumView_Info1:setText(GetMultiLang("ml_PieceWindow&&checkUseNumTip"))
    MainWindow_CheckUseNumView_UseNumTitle:setText(GetMultiLang("ml_PieceWindow&&useNum"))
    MainWindow_CheckUseNumView_OkLabel:setText(GetMultiLang("ml_GeneralLang&&ok"))
    MainWindow_CheckUseNumView_CancleLabel:setText(GetMultiLang("ml_GeneralLang&&cancle"))
    MainWindow_CheckUseNumView_MaxButtonLabel:setText(GetMultiLang("ml_ShopWindow&&max"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
            
        end
    end
end


HeroPieceFlag = false
LingShouPieceFlag = false
Equip2PieceTable = {}
LingShouPieceTable = {}
function onEvent(msgid, is)
    if msgid == EVENT_SEND_HEROID then
        HeroPieceFlag = true
        TargetHeroId = is:readUTF8()
        TargetContainerIndex = is:readInt()
    elseif msgid == EVENT_SEND_REFINING_DATA then
        --当前炼化的武侠
        HeroPieceFlag = true
        local str = is:readUTF8()
        CurRefiningData = json4lua_decode(str)
        SetCurRefiningPiece()
    elseif msgid == EVENT_OPEN_EQUIP2PIECE_FROM_EQUIP2 then
    elseif msgid == EVENT_OPEN_ANIMAL_PIECE_WINDOW then
        XCLOG("EVENT_OPEN_ANIMAL_PIECE_WINDOW.....")
        LingShouPieceFlag = true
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
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnShowEnd()

    StartLevelGuideMode()

end


function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )

    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )

end



function InitData()

    InitUserGemData()

end


UserGemData = nil
HeroPieceData = nil
Equip2PieceData = nil
--初始化 数据
function InitUserGemData()

    UserGemData = nil
    HeroPieceData = {}
    Equip2PieceData = {}
    Equip2PieceDatas = {}
    LingShouPieceData = {}
    LingShouPieceDatas = {}
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")               --玩家碎片数据
    XCLOG("json.."..tostring(json))
    if (json ~= nil) then
        UserGemData = json4lua_decode(json)
    end
    if (UserGemData == nil) then
        UserGemData = {}
    end

    local tempBaseItem = nil
    local tempCount = 0
    local changeSoulNum = 0
    for key, value in pairs(UserGemData) do
        --筛选出碎片中的武侠碎片
        tempBaseItem = GetDataCenterInfoTool("item_base", tostring(value.itemId))
        XCLOG("InitGemData   tempBaseItem  json : " .. json4lua_encode(tempBaseItem))

        if (tempBaseItem.type == kItemTypeCardPiece) then
            --根据武侠碎片取到他的可以兑换的武魂
            changeSoulNum = GetDataCenterInfoTool("card_piece", tempBaseItem.id .. "&&changeSoulNum")

            if (changeSoulNum ~= nil and changeSoulNum ~= 0) then
                tempCount = CurRefiningPiece[tostring(key)]

                --炼化列表中的无此类碎片
                if (tempCount == nil) then
                    HeroPieceData[key] = value

                --炼化列表中的数量 小于 包中数量 还可加入这种碎片
                elseif (tempCount < value.count) then
                    value.count = value.count - tempCount
                    HeroPieceData[key] = value
                end
            end
        elseif (tempBaseItem.type == kItemTypeEquip2Piece) then
            XCLOG("Equip2PieceTable.."..json4lua_encode(Equip2PieceTable))
            XCLOG("value.id.."..value.itemId)
            local itemId = tostring(value.itemId)

            local pieceToJinghuaCount = GetDataFromDataCenterByKey("equipment2_piece&&"..itemId.."&&changePointNum")
            if pieceToJinghuaCount ~= 0 then
                local count = 0
                for k,v in pairs(Equip2PieceTable) do
                    count = count + 1
                end
                if count == 0 then
                    XCLOG("空")
                    Equip2PieceDatas[key] = value
                else
                    for k,v in pairs(Equip2PieceTable) do
                        XCLOG("value......."..json4lua_encode(value))
                        XCLOG("V......."..json4lua_encode(v))
                        if tonumber(v.itemId) == value.itemId then
                            value.count = value.count - v.count
                            XCLOG("含有此种碎片"..value.count)
                            if value.count > 0 then
                                XCLOG("碎片有剩余")
                                Equip2PieceDatas[key] = value
                            end
                        else
                            XCLOG("还未添加此碎片")
                            Equip2PieceDatas[key] = value
                        end
                    end
                end
            end
        elseif  (tempBaseItem.type == kItemTypeLingshouPiece) then
            XCLOG("LingShouPieceTable.."..json4lua_encode(LingShouPieceTable))
            XCLOG("value.id.."..value.itemId)
            local itemId = tostring(value.itemId)

            local pieceToJinghuaCount = GetDataFromDataCenterByKey("lingshou_piece&&"..itemId.."&&changePointNum")
            if pieceToJinghuaCount ~= 0 then
                local count = 0
                for k,v in pairs(LingShouPieceTable) do
                    count = count + 1
                end
                if count == 0 then
                    XCLOG("空")
                    LingShouPieceDatas[key] = value
                else
                    for k,v in pairs(LingShouPieceTable) do
                        XCLOG("value......."..json4lua_encode(value))
                        XCLOG("V......."..json4lua_encode(v))
                        if tonumber(v.itemId) == value.itemId then
                            value.count = value.count - v.count
                            XCLOG("含有此种碎片"..value.count)
                            if value.count > 0 then
                                XCLOG("碎片有剩余")
                                LingShouPieceDatas[key] = value
                            end
                        else
                            XCLOG("还未添加此碎片")
                            LingShouPieceDatas[key] = value
                        end
                    end
                end
            end
        end
    end
    for k,v in pairs(Equip2PieceDatas) do
        XCLOG("V......."..json4lua_encode(v))
        if v.count > 0 then
            table.insert(Equip2PieceData,v)
        end
    end
    for k,v in pairs(LingShouPieceDatas) do
        XCLOG("V......."..json4lua_encode(v))
        if v.count > 0 then
            table.insert(LingShouPieceData,v)
        end
    end
    
    XCLOG("Equip2PieceData:"..json4lua_encode(Equip2PieceData).."////"..#Equip2PieceData)
    XCLOG("LingShouPieceData:"..json4lua_encode(LingShouPieceData).."////"..#LingShouPieceData)
end







function InitView()
    NoRefiningView:setHide(true)
    CheckUseNumView:setHide(true)
    AddTitle()
    AddItemsToList()
    ListView:scrollToTop()

end

function AddTitle()
    if (HeroPieceFlag == true) then
        --武侠碎片
        DescriptionInfo:setText(GetMultiLang("ml_PieceWindow&&cardPiece"))
    elseif (LingShouPieceFlag == true) then
        --灵兽碎片
        DescriptionInfo:setText(GetMultiLang("ml_LingShouWindow&&lingShouPiece"))
    else
        --宝物碎片
        DescriptionInfo:setText(GetMultiLang("ml_PieceWindow&&equip2Piece"))
    end

end


--添加数据到list
function AddItemsToList()
    ItemWidth    = 85
    ItemHeight   = 85
    GapX         = 20
    GapY         = 20

    NextItemX    = 0
    ListRowY     = 10
    Index        = 0
    ItemOffsetX  = 68
    ItemOffsetY  = 0

    ListView:deleteAllSubView()

    local data = nil
    if (HeroPieceFlag == true) then
        --武侠碎片模式
        data = HeroPieceData
    elseif (LingShouPieceFlag == true) then
        --灵兽碎片模式
        data = LingShouPieceData
    else
        --宝物碎片模式
        data = Equip2PieceData
    end

    local arr = ChangeArrData(data)
    XCLOG("AddItemsToList   arr : " .. tostring(json4lua_encode(arr)))



    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneItem(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].archiveId, i..j, arr[k], k)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 68
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end

    end

    ListView:setSize(ListView:getWidth(), ListView:getHeight())

    if (len < 1) then
        NoRefiningView:setHide(false)
    end

end


--添加一条数据到list
function AddOneItem( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, index)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local fontType18 = "Default-18"
    local fontSize18 = 18
    local LevelFontColor = "ffffffff"



    local baseview = AddView( ListView, "itembaseview",  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    --local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/frames/item_bg.png", true)

    if (key == nil) then
        return
    end



    local itemCount = data.count
    local tempItemBaseData = GetDataCenterInfoTool("item_base", data.itemId)
    local itemType = tempItemBaseData.type
    local itemUrl = GetItemImageByID(tempItemBaseData.id)

    XCLOG("data : " .. tostring(json4lua_encode(data)))
    XCLOG("key : " .. key)
    XCLOG("itemType : " .. tostring(itemType))
    local itemName = tempItemBaseData.name

    local item = AddImageView(baseview, "item", 0, 0,  ItemWidth, ItemHeight, false, false, false, itemUrl, true)

    local itemPieceBaseData = nil
    if (itemType == kItemTypeCardPiece) then
        itemPieceBaseData = GetDataCenterInfoTool("card_piece", tempItemBaseData.id)
    elseif (itemType == kItemTypeLingshouPiece) then
        itemPieceBaseData = GetDataCenterInfoTool("lingshou_piece", tempItemBaseData.id)
    else
        itemPieceBaseData = GetDataCenterInfoTool("equipment2_piece", tempItemBaseData.id)
        XCLOG("equipment2_piece   itemPieceBaseData:  " .. tostring(json4lua_encode(itemPieceBaseData)))
    end

    if (itemCount < tonumber(itemPieceBaseData.requireNum)) then
        local needNumLabel = AddLabelView( baseview, "needNumLabel", 45, 0, 40, 22, AlignRight, fontType18, fontSize18, LevelFontColor, false, "/"..itemPieceBaseData.requireNum)
        local curNumLabel = AddLabelView( baseview, "curNumLabel", 45, 0, 40, 22, AlignRight, fontType18, fontSize18, FONT_COLOR_RED, false, itemCount)


        local labelX = needNumLabel:getX()
        local labelW = needNumLabel:getWidth()
        local TextW = needNumLabel:checkLabelStrWidth("/"..itemPieceBaseData.requireNum)

        local targetX = labelX - TextW - 2
        curNumLabel:setX(targetX)

    else
        AddLabelView( baseview, "numberLabel", 45, 0, 40, 22, AlignRight, fontType18, fontSize18, LevelFontColor, false, itemCount.."/"..itemPieceBaseData.requireNum)
    end


    if (FirstBagKey == nil) then
        FirstBagKey = key
    end


    local ClickButton = AddButtonView( baseview, data.itemId, 0, 0,  ItemWidth,  ItemHeight, "OnItemClicked", "", 10, ffffff, false)
    ClickButton:setDefaultClick(false)
end


CurPieceKey = nil
--点击碎片
function OnItemClicked(btn)

    CurPieceKey = tostring(btn:getTag())

    XCLOG("CurPieceKey:"..CurPieceKey)

    CheckUseNumView:setHide(false)

    XCLOG("UserGemData.."..json4lua_encode(UserGemData))

    local count = UserGemData[CurPieceKey].count

    XCLOG("count:"..count)

    CurItemMaxNum = count


    if (CurItemMaxNum > 99) then
        CurItemMaxNum = 99
    end
    CheckUseNumView:setHide(false)
    UpdateSpeedValue(SlideStripMaxX)


    --SendPieceId(key, 1)

end

--发送碎片id
function SendPieceId(count)
    if HeroPieceFlag == true then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( CurPieceKey )
        bos:writeInt(count)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_CARD_PIECE_ID, bis, "PieceShopWindow")
    elseif LingShouPieceFlag == true then
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( CurPieceKey )
        bos:writeInt(count)
        XCLOG("CurPieceKey"..CurPieceKey)
        XCLOG("count"..count)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_LINGSHOU_PIECE_DBID, bis, "PieceShopWindow")
    else
        local bos = ByteArrayOutputStream()
        bos:writeUTF8( CurPieceKey )
        bos:writeInt(count)
        XCLOG("CurPieceKey"..CurPieceKey)
        XCLOG("count"..count)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_EQUIP2_PIECE_ID, bis, "PieceShopWindow")
    end

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "PieceShopWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end


--转换成数组格式
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key

            index = index + 1
        end

        table.sort(arr, SortPieceFunc)
    end

    return arr
end


function SortPieceFunc(a, b)

    local aSortId = GetDataCenterInfoTool("item_base", a.itemId .. "&&sortId")
    local bSortId = GetDataCenterInfoTool("item_base", b.itemId .. "&&sortId")
    return aSortId < bSortId

end


--移动划块
function OnSlideSpeedValueSlider(button, value, startX)
    XCLOG("value ... " .. value)
    XCLOG("startX ... " .. startX)
    startX = startX - 22

    if (startX <= SlideItemX-640 or startX >= (SlideItemX + SlideItemW) + 640) then
        return
    end

    local tmpValue = SlideItemX -- tonumber(SlideItem:getX())
    local tmpValue2 = nil
    if (startX ~= nil) then
        tmpValue2 = startX
    else
        tmpValue2 = tmpValue - value
    end


    if tmpValue2 < SlideStripMinX + 45 then
        tmpValue2 = SlideStripMinX + 45

    elseif tmpValue2 > SlideStripMaxX + 45 then
        tmpValue2 = SlideStripMaxX + 45
    end


    UpdateSpeedValue(tmpValue2 - 45)
end

--刷新划块对应数据
function UpdateSpeedValue(value)

    SlideItem:setX(value)
    SlideStripC:setSize(value - SlideStripCX, SlideStripCH)

    local curW = value - SlideStripCX
    CurUseNum = math.floor(curW / SlideStripTotalLen * (CurItemMaxNum-1))+1
    UseNum:setText(CurUseNum)


    SlideItemX = value
end

--点击使用
function UseStart()
    MainWindow:setEnable(true)
    SendPieceId(CurUseNum)
end

--点击取消
function UseCancel()
    CheckUseNumView:setHide(true)
end


--到最大
function GoToMaxNum()
    UpdateSpeedValue(SlideStripMaxX)
end


CurRefiningPiece = {}
--设置 CurRefiningPiece
function SetCurRefiningPiece()

    CurRefiningPiece = {}
    for key, value in pairs(CurRefiningData) do
        if (value.type == "cardPiece") then
            if (CurRefiningPiece[tostring(value.id)] == nil) then
                CurRefiningPiece[tostring(value.id)] = 0
            end
            CurRefiningPiece[tostring(value.id)] = CurRefiningPiece[tostring(value.id)] + value.count
        end
    end

end



function OnGoBackButtonPressed()


    WantOpenWindowName = "FriendManagerWindow"
    AnimationOnHide()

end

-- *************************************************
-- onEvent Functions
-- *************************************************



-- *************************************************
-- 向导
-- *************************************************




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

    if (LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] == 1) then

        LevelGuideData[LEVEL_GUIDE_TYPE_TRUMP] = 2
        RequestBackEndToRecordLevelGuide(LEVEL_GUIDE_TYPE_TRUMP)

    end

end


function RequestBackEndToRecordLevelGuide(LevelGuideType)
    if LevelGuideData[LevelGuideType] == 2 then
        ClearRookieGuideMask()
        ClientEventData.levelGuide = LevelGuideData
        local obj = {}
        obj.levelGuide = ClientEventData.levelGuide
        local guideData = {}
        guideData[1] = "User.recordClientEvent"
        guideData[2] = {obj, LevelGuideType .. LevelGuideData[LevelGuideType]}
        guideDataJsonStr = json4lua_encode( guideData )
        XCLOG( "guideData For Send : " .. guideDataJsonStr )
        sendBackEndRequest(thisGroup, guideDataJsonStr, "", 1, true, false)

        UpdateDateCenterForClientEvent()
    end
end

function UpdateDateCenterForClientEvent()
    local str = json4lua_encode(ClientEventData)
    DataCenterUpdateUserArchiveObject("UserArchive&&client_event", str)
end




























