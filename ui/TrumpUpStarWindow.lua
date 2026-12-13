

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

-- currentSelectedTrumpArchiveId = 0
currentSelectedTrumpArchiveData = nil
-- archiveData:{"xp":278775,"starLevel":0,"pos":0,"level":20,"chanceAddon":250,"id":2128,"itemId":8300,"ownerId":0}

PlayerInfoData = {}

UpStarConfig = {}
Equipment2PieceConfig = {}
userItemData = {}
userEquip2Data = {}
userEquip2PieceData = {}

lockMaterial = true
materialIsEnough = 0
coinIsEnough = false
esseIsEnough = false
yuanbaoIsEnough = false


starImageUrls = {}
starImageUrls[1] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[2] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[3] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[4] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"
starImageUrls[5] = "png/ui/windows/TrumpUpStarWindow/star_blue.png"

starImageUrls[6] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[7] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[8] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[9] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"
starImageUrls[10] = "png/ui/windows/TrumpUpStarWindow/star_purple.png"

starImageUrls[11] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[12] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[13] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[14] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"
starImageUrls[15] = "png/ui/windows/TrumpUpStarWindow/star_orange.png"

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
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
    
    local bos = ByteArrayOutputStream()
    bos:writeInt( BGTypeMain )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")

    RefreshGlobalData()
    currentSelectedTrumpArchiveData = nil
    BGImg:setHide(true)
    BGBlurredImg:setHide(false)
    UpStarView:setHide(true)
    ListView:setHide(false)
    ShowAvailableItems()

    AnimateOnShowInitialization()
    AnimationOnShow()

    -- Addeffect(MainWindow_EffectView, "baowushengxing", 0, "addHeroEffect", "XXXXX", nil, 318, 408, 1)
    -- MainWindow_EffectView:setHide(false)
end

-- function XXXXX()
--     MainWindow_EffectView:setHide(true)
--     MainWindow:setEnable(true)
-- end

function onHide()
    OpenSpecialWindow = nil
    TargetHeroId = nil
    HoleIndex = nil
    TrumpId = nil
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
end

ItemIcons = {}
ItemNumbers = {}

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    TimerInitialization()
    
    thisGroup:RetainImage(starImageUrls[1])
    thisGroup:RetainImage(starImageUrls[6])
    thisGroup:RetainImage(starImageUrls[11])

    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_EQUIP2, EVENT_BACKENDCOMM_GOT_NEW_EQUIP2)
    thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_ON_LOSE_BATTLE, EVENT_UP_FIGHT_ON_LOSE_BATTLE)
    thisGroup:addListenerMsgRange(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME)
    thisGroup:addListenerMsgRange(EVENT_SEND_EQUIP2_ID, EVENT_SEND_EQUIP2_ID)
    
    
    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    ListView = MainWindow_RightPart_ListView

    BGImg = MainWindow_Bg
    BGBlurredImg = MainWindow_BgBlurred
    UpStarView = MainWindow_RightPart_UpStarView

    ItemIcons[1] = MainWindow_RightPart_UpStarView_ItemTop_Icon
    ItemNumbers[1] = MainWindow_RightPart_UpStarView_ItemTopNumber
    ItemIcons[2] = MainWindow_RightPart_UpStarView_ItemLeft_Icon
    ItemNumbers[2] = MainWindow_RightPart_UpStarView_ItemLeftNumber
    ItemIcons[3] = MainWindow_RightPart_UpStarView_ItemRight_Icon
    ItemNumbers[3] = MainWindow_RightPart_UpStarView_ItemRightNumber

    ItemEquip2Icon = MainWindow_RightPart_UpStarView_ItemEquip2_Icon

    PossibilityValue = MainWindow_RightPart_UpStarView_PossibilityView_PossibilityValue
    PossibilityAddNextValue = MainWindow_RightPart_UpStarView_Possibility2Value
    PossibilityValue:setColor(FONT_COLOR_GREEN)
    PossibilityAddNextValue:setColor(FONT_COLOR_GREEN)

    CoinAmount = MainWindow_RightPart_UpStarView_CoinAmount
    EsseAmount = MainWindow_RightPart_UpStarView_EsseAmount

    LevelLimitBefore = MainWindow_RightPart_UpStarView_LevelView_Before
    LevelLimitAfter = MainWindow_RightPart_UpStarView_LevelView_After

    LockTip = MainWindow_RightPart_UpStarView_LockView_CheckTip
    LockCost = MainWindow_RightPart_UpStarView_LockView_YuanbaoAmount
    LockInfo = MainWindow_RightPart_UpStarView_LockView_Info

    MainWindow_RightPart_UpStarView_PossibilityView_PossibilityTitle:setText("Tỉ lệ : ")
    MainWindow_RightPart_UpStarView_Possibility2Title:setText("Thất bại tăng : ")
    MainWindow_RightPart_EmptyInfo:setText("Không có bảo vật tăng sao")

    LockInfo:setColor(FONT_COLOR_YELLOW)
    LockInfo:setText("Khóa - (thất bại không mất nguyên liệu)")

    InitRuleView()
    InitGlobalData()
    -- InitXmlAllText()
    -- TitleRichText:rtClear()
    -- TitleRichText:rtAppendText(GetMultiLang("ml_TrumpWindow&&trumpTitleInfo"), "Default-24", 24, "FFFFFFFF")
    -- Equipment2BagMaxCount = GetGlobalSettingsValueByKey("equipment2BagMaxCount")
end

function InitXmlAllText(  )
    MainWindow_RightPart_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_TrumpWindow&&noneTrumpTip"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_TrumpWindow&&trump"))
    MainWindow_LeftPart_PieceButtonLabel:setText(GetMultiLang("ml_TrumpWindow&&trumpPiece"))
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


LoseBattleWindowName = nil
OpenSpecialWindow = nil
function onEvent(msgid, is)
    if msgid == EVENT_SEND_HEROID then
        TargetHeroId = is:readUTF8()
        TargetContainerIndex = is:readInt()

    elseif msgid == EVENT_BACKENDCOMM_GOT_NEW_EQUIP2 then

        -- XCLOG(" in EVENT_BACKENDCOMM_GOT_NEW_EQUIP2 ")
        -- local len = is:readInt()
        -- local archiveId = nil
        -- for i=1, len do
        --     archiveId = is:readUTF8()
        --     table.insert(NewEquip2Data, archiveId)
        -- end

        -- CheckNeedShowTip()

    elseif (msgid == EVENT_UP_FIGHT_ON_LOSE_BATTLE) then
        -- local tmpType = is:readInt()
        -- LoseBattleWindowName = is:readUTF8()
        -- CheckUpFightOnAddEquip2()

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        -- OpenSpecialWindow = is:readUTF8()

    elseif msgid == EVENT_SEND_EQUIP2_ID then
        -- TrumpId = is:readUTF8()
        -- TrumpHeroId = is:readUTF8()
        -- SetHeroInfo(TrumpHeroId)
    end
end


NewEquip2Data = {}
function CheckNeedShowTip()

    local len = #NewEquip2Data
    XCLOG("len : " .. tostring(len))
    if (len >= 1) then

        NewEquip2Data = nil
        NewEquip2Data = {}

        ShowImproveFightView(IMPROVE_FIGHT_TIP_ADD_TRUMP)
    end
end


function AnimateOnShowInitialization()
    if (LeftPartPositionX == nil) then
        LeftPartPositionX = LeftPartView:getX()
        RightPartPositionX = RightPartView:getX()
    end


    local LeftPositionXOnHide = 0 - sw
    local RightPositionXOnHide = sw
    LeftPartView:setX( LeftPositionXOnHide )
    RightPartView:setX( RightPositionXOnHide )
end

function AnimationOnShow()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), LeftPartPositionX, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "", 0.5)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), RightPartPositionX, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "AnimationOnShowEnd", 0.5)
end

function AnimationOnShowEnd()
    sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
end

function AnimationOnHide()
    LeftPartView:setPositionTrans(LeftPartView:getX(), LeftPartView:getY(), -sw, LeftPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "", 0)
    RightPartView:setPositionTrans(RightPartView:getX(), RightPartView:getY(), sw, RightPartView:getY(), TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, 0, "", "", "OnHideTweenComplete", 0)
end

function OnHideTweenComplete( ft, c, ud )
    if (OpenSpecialWindow ~= nil) then

        local bos = ByteArrayOutputStream()
        bos:writeUTF8( OpenSpecialWindow )
        bos:writeBool(true)
        bos:writeBool(true)
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame")
        
        thisGroup:setHide(true)
    else
        sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
    end
end


function InitRuleView()
    local str1 = GetMultiLang("ml_TrumpUpStarWindow&&UpStarRule")

    local textHeight = 260

    local parentView = MainWindow_RuleView

    AddLabelView(parentView, "des", 0, textHeight, 640, 36, AlignCenter, "Default-30", 30, "FFFFFFFF", false, "")

    textHeight = textHeight + 50

    local tmpRt1 = AddRichTextView( parentView, "des", 120, textHeight , 400, 0, true,"Default-22", 22, "ffffffff", false, str1 )
    tmpRt1:rtClear()
    local tmpH = tmpRt1:rtAppendText(str1, "Default-22", 22, "ffffffff")
    tmpRt1:setSize(400, tmpH)
    textHeight = textHeight + tmpH + 20
end

function OnRuleButtonPressed()
    MainWindow_RuleView:setHide(false)
end

function OnRuleCloseBtnPressed( self )
    MainWindow_RuleView:setHide(true)
end

--返回
function OnGoBackButtonPressed()
    WantOpenWindowName = "FriendManagerWindow"
    AnimationOnHide()
end

-- *************************************************
-- onEvent Functions
-- *************************************************

function InitGlobalData()    
    Equipment2PieceConfig = GetDataCenterInfoTool("equipment2_piece")
end

function RefreshGlobalData()    
    local userItemDataJsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    -- XCLOG("sb xxx :" .. userItemDataJsonStr)
    if (userItemDataJsonStr ~= nil) then
        userItemData = json4lua_decode( userItemDataJsonStr )
    end
    if (userItemData == nil) then
        userItemData = {}
    end

    local userEquip2DataJsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
    if (userEquip2DataJsonStr ~= nil) then
        userEquip2Data = json4lua_decode( userEquip2DataJsonStr )
    end
    if (userEquip2Data == nil) then
        userEquip2Data = {}
    end

    local userGemData = {}
    local userGemDataJsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem")
    if (userGemDataJsonStr ~= nil) then
        userGemData = json4lua_decode( userGemDataJsonStr )
    end
    if (userGemData == nil) then
        userGemData = {}
    end

    userEquip2PieceData = {}
    local tempBaseItem = nil
    for key, value in pairs(userGemData) do
        local itemBaseJsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. value.itemId)
        tempBaseItem = json4lua_decode( itemBaseJsonStr )
        XCLOG("InitGemData userGemData value json : " .. json4lua_encode(value))
        XCLOG("InitGemData tempBaseItem json : " .. json4lua_encode(tempBaseItem))
        if (tempBaseItem.type == kItemTypeEquip2Piece) then
            userEquip2PieceData[tostring(value.itemId)] = {["archiveId"] = key, ["itemBaseData"] = tempBaseItem, ["archiveData"] = value}                
        end
    end

    PlayerInfoData = GetDataFromDataCenterByKey("UserArchive&&player_info")
end

-- Copied from TrumpUpgradeWindow 

--初始化数据



Equipment2ArchiveData = nil
--初始化宝物数据
function InitEquipment2Data()

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
    XCLOG("ok in TrumpUpStarWindow... InitEquipment2Data:" .. json)
    if (json ~= nil) then
        Equipment2ArchiveData = json4lua_decode(json)
    end
    if (Equipment2ArchiveData == nil) then
        Equipment2ArchiveData = {}
    end

end

--添加数据到list
function AddItemToList()
    local listBgWidth = 91
    local listBgHeight = 91
    local gapX = 20
    local gapY = 10

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 54
    local itemOffsetY  = 0
    local xNum = 5

    ListView:deleteAllSubView()

    ItemUIViews = nil
    ItemUIViews = {}

    local arr = ChangeArrData(Equipment2ArchiveData)

    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        --AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight)
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 54
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    ListView:setSize(ListView:getWidth(), ListView:getHeight())

    MainWindow_RightPart_EmptyInfo:setHide((#arr > 0))
end


ItemUIViews = {}
--添加一条数据到list
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data)

    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17


    local baseview = AddView( ListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )

    local tempItemBaseData = nil
    local bgUrl = ""
    if (data ~= nil) then
        tempItemBaseData = GetDataCenterInfoTool("item_base", data.itemId)
        bgUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
    else
        bgUrl = "png/ui/windows/EquipmentWindow/soul_container.png"
    end

    local bg = AddImageView(baseview, "bg", 0, 0,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)

    if (key == nil) then
        return
    end


    local viewId, pointView = CreateRedPointView(baseview, 0, listBgWidth-40, 0)

    ItemUIViews[tostring(key)] = {}
    ItemUIViews[tostring(key)].pointView = pointView
    ItemUIViews[tostring(key)].viewId = viewId
    pointView:setHide(true)

    local nameLabel = nil
    if IsYNPlatformChannel() == false then
        nameLabel = AddLabelView(baseview, "nameLabel", 0, 70, 91, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false, tempItemBaseData.name)
    end

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnItemClicked", "", 24, "ffffffff", false, "", nil, nil, 0)
    btn:setDefaultClick(false)

end

--转成数组格式
function ChangeArrData(data)
    local arr = {}
    local index = 1
    local itemBaseData = nil
    local starLv = 0
    if (data ~= nil) then
        for key, value in pairs(data) do
            starLv = value.starLevel
            if starLv == nil then
                starLv = 0
            end
            local currentLvLimit = 20 + starLv * 2
            
            itemBaseData = GetDataCenterInfoTool("item_base", value.itemId)
            --XCLOG("ok in TrumpUPSTAR ChangeArrData key: " .. tostring(key) .. " value.level:" .. tostring(value.level) .. " value.starLevel:" .. tostring(value.starLevel))
            if (value.ownerId == 0 and itemBaseData.color == 4 and value.level == currentLvLimit and starLv < 15) then -- 0星是20级为满级，满级才能升星, 当前最大星级是15s
                arr[index] = value
                arr[index].archiveId = key

                index = index + 1
            end

        end

        table.sort(arr, SortEquipFunc)
    end
    return arr
end


function SortEquipFunc(a, b)
    if (a.ownerId ~= b.ownerId) then

        return a.ownerId > b.ownerId
    end

    return a.itemId < b.itemId
end


function ShowAvailableItems()
    InitEquipment2Data()
    AddItemToList()
end


function OnItemClicked(self)
    local key = tostring(self:getTag()) -- index = tonumber(btn:getT)
    SetupUpStarUI(key)    
end

starImgViews = {}
function SetupUpStarUI(itemArchiveId)
    -- currentSelectedTrumpArchiveId = itemArchiveId
    BGImg:setHide(false)
    BGBlurredImg:setHide(true)
    UpStarView:setHide(false)
    ListView:setHide(true)

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_equipment2", itemArchiveId)
    if archiveData.starLevel == nil then
        archiveData.starLevel = 0
    end
    if archiveData.chanceAddon == nil then
        archiveData.chanceAddon = 0
    end

    currentSelectedTrumpArchiveData = archiveData
    XCLOG("ok in SetupUpStarUI... archiveData:" .. tostring(json4lua_encode(archiveData)))
    local itemBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local bgUrl = ITEM_TYPE_TO_RES_PATH[itemBaseData.type] .. itemBaseData.icon
    XCLOG("ok in SetupUpStarUI... bgUrl:" .. tostring(bgUrl))
    thisGroup:RetainImage(bgUrl)
    ItemEquip2Icon:setImage(bgUrl)
    
    for k, v in pairs(starImgViews) do
        MainWindow_RightPart_UpStarView_ItemEquip2:deleteSubView(v:getTag())
    end
    starImgViews = {}
    local starLv = archiveData.starLevel
    if (starLv == nil) then
        starLv = 0
    end
    if (starLv > 0) then
        local yStep = 1
        local imgSize = 12
        for i = 0, 4 do
            local imgIndex = starLv - i
            if (imgIndex > 0) then
                starImgViews[tostring(i)] = AddImageView(MainWindow_RightPart_UpStarView_ItemEquip2, "starImg" .. tostring(i), 66 - imgSize - 2, yStep + imgSize * i, imgSize, imgSize, false, false, false, starImageUrls[imgIndex], true)
            end
        end
    end

    local currentStarLv = archiveData.starLevel
    local nextStarLv = currentStarLv + 1
    UpStarConfigCurrent = GetDataCenterInfoTool("equipment2_star", currentStarLv)
    UpStarConfig = GetDataCenterInfoTool("equipment2_star", nextStarLv)

    -- Setup Material Slots
    local materialItemBaseData = nil
    local materialIndex = 1
    materialIsEnough = 0
    for key, value in pairs(UpStarConfig.materials) do
        XCLOG("ok in SetupUpStarUI...loop materialIndex:" .. tostring(materialIndex))
        XCLOG("ok in SetupUpStarUI...loop key:" .. tostring(key))
        local keyNumber = tonumber(key)
        local requiredCount = value.value
        -- XCLOG("ok in SetupUpStarUI... value.value:" .. tostring(value.value))
        -- XCLOG("ok in SetupUpStarUI... archiveData:" .. tostring(json4lua_encode(archiveData)))
        local ownedCount = 0
        if keyNumber < 0 then -- piece
            local pieceId = FindPieceIdByTrumpId(archiveData.itemId)
            XCLOG(" pieceId : " .. tostring(pieceId))

            if userEquip2PieceData[tostring(pieceId)] == nil then
                local pieceItemBaseData = GetDataCenterInfoTool("item_base", pieceId)
                local bgUrl = ITEM_TYPE_TO_RES_PATH[pieceItemBaseData.type] .. pieceItemBaseData.icon
                thisGroup:RetainImage(bgUrl)
                ItemIcons[materialIndex]:setImage(bgUrl)            
                ownedCount = 0
            else
                local pieceItemBaseData = userEquip2PieceData[tostring(pieceId)].itemBaseData
                local bgUrl = ITEM_TYPE_TO_RES_PATH[pieceItemBaseData.type] .. pieceItemBaseData.icon
                thisGroup:RetainImage(bgUrl)
                ItemIcons[materialIndex]:setImage(bgUrl)
                ownedCount = userEquip2PieceData[pieceId].archiveData.count
            end
            -- XCLOG("ok in SetupUpStarUI... 1ownedCount:" .. tostring(ownedCount))
        else -- item
            materialItemBaseData = GetDataCenterInfoTool("item_base", key)
            local bgUrl = ITEM_TYPE_TO_RES_PATH[materialItemBaseData.type] .. materialItemBaseData.icon
            thisGroup:RetainImage(bgUrl)
            ItemIcons[materialIndex]:setImage(bgUrl)            
            ownedCount = FindItemCountByItemId(key)
            -- XCLOG("ok in SetupUpStarUI... 2ownedCount:" .. tostring(ownedCount))
        end

        ItemNumbers[materialIndex]:setText(tostring(ownedCount) .. "/" .. tostring(requiredCount))
        if ownedCount >= requiredCount then
            ItemNumbers[materialIndex]:setColor(FONT_COLOR_WHITE)
            materialIsEnough = materialIsEnough + 1
        else
            ItemNumbers[materialIndex]:setColor(FONT_COLOR_RED)
        end
        materialIndex = materialIndex + 1
    end
    
    coinIsEnough = PlayerInfoData.silver >= UpStarConfig.silver
    esseIsEnough = PlayerInfoData.equip2Point >= UpStarConfig.point
    yuanbaoIsEnough = PlayerInfoData.coin >= UpStarConfig.lockPrice

    -- Setup Others
    PossibilityValue:setText(tostring(math.floor((UpStarConfig.chance + archiveData.chanceAddon) / 10)) .. "%")
    PossibilityAddNextValue:setText(tostring(math.floor(UpStarConfig.chanceAddon / 10)) .. "%")
    CoinAmount:setText(tostring(UpStarConfig.silver))
    EsseAmount:setText(tostring(UpStarConfig.point))
    local currentLvLimit = 20
    if (UpStarConfigCurrent ~= nil) then
        currentLvLimit = UpStarConfigCurrent.maxLevel
    end
    LevelLimitBefore:setText("Cấp tối đa : " .. tostring(currentLvLimit))
    LevelLimitAfter:setText("Cấp tối đa : " .. tostring(UpStarConfig.maxLevel))
    LockCost:setText(tostring(UpStarConfig.lockPrice))
end

function FindItemCountByItemId(keyId)
    local countSum = 0
    keyId = tonumber(keyId)
    for key, value in pairs(userItemData) do
        if (value.itemId == keyId) then
            countSum = countSum + value.count
        end
    end
    return countSum
end

function FindPieceIdByTrumpId(trumpId)    
    for key, value in pairs(Equipment2PieceConfig) do
        if (value.equipment2Id == trumpId) then
            return key
        end
    end
end

function OnLockButtonPressed()
    lockMaterial = (not lockMaterial)
    LockTip:setHide(not lockMaterial)
end

function OnUpStarButtonPressed(mineId)
    if materialIsEnough < 3 then
        -- ShowFloatMessage(GetMultiLang("ml_GeneralLang&&get_reward_scuess"),1)
        -- ShowFloatMessage("材料不足", 1)
        ShowFloatMessage(GetMultiLang("ml_TrumpUpStarWindow&&MaterialNotEnough"), 1)
        return
    end
    if not coinIsEnough then
        -- ShowFloatMessage("银币不足", 1)
        ShowFloatMessage(GetMultiLang("ml_AllianceTipWindow&&silverNotEnough"), 1)
        return
    end
    if not esseIsEnough then
        -- ShowFloatMessage("精华不足", 1)
        ShowFloatMessage(GetMultiLang("ml_TrumpUpStarWindow&&EsseNotEnough"), 1)
        return
    end
    if (lockMaterial == true) and (yuanbaoIsEnough == false) then
        -- ShowFloatMessage("元宝不足", 1)
        ShowFloatMessage(GetMultiLang("ml_BattleMainFrame&&NotEnoughGoldPrompt"), 1)  
        return
    end
    if (currentSelectedTrumpArchiveData.level < (20 + currentSelectedTrumpArchiveData.starLevel * 2)) then
        -- ShowFloatMessage("等级不足", 1)
        ShowFloatMessage(GetMultiLang("ml_EquipmentWindow&&needLevelNotEnough"), 1) 
        return
    end

    local requestData = {}
	requestData[1] = "Item.upgradeEquipment2"
	requestData[2] = {}
	requestData[2][1] = currentSelectedTrumpArchiveData.id
    if lockMaterial then
        requestData[2][2] = 1
    else
        requestData[2][2] = 0
    end
	local requestDataJsonStr = json4lua_encode( requestData )
	XCLOG("ok in OnUpStarButtonPressed .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnUpStarCallBack", 1)
end

UpStarSucceed = false
function OnUpStarCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        XCLOG("OK in OnUpStarCallBack data:" .. tostring(dataJson))
        XCLOG("OK in OnUpStarCallBack currentSelectedTrumpArchiveData:" .. tostring(json4lua_encode(currentSelectedTrumpArchiveData)))
        local data = DataCenterJsonDecode(dataJson)
        -- data:{"equip2":{"chanceAddon":250,"id":2128,"itemId":8300,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775}}
        
        if (currentSelectedTrumpArchiveData.chanceAddon == nil) then
            currentSelectedTrumpArchiveData.chanceAddon = 0
        end

        if (currentSelectedTrumpArchiveData.starLevel == nil) then
            currentSelectedTrumpArchiveData.starLevel = 0
        end

        if (data.equip2.starLevel == nil) then
            data.equip2.starLevel = 0
        end

        if (data.equip2.starLevel > currentSelectedTrumpArchiveData.starLevel) then
            UpStarSucceed = true
            currentSelectedTrumpArchiveData.randomAttr = data.equip2.randomAttr
            currentSelectedTrumpArchiveData.starLevel = data.equip2.starLevel
            currentSelectedTrumpArchiveData.xp = data.equip2.xp
            currentSelectedTrumpArchiveData.chanceAddon = data.equip2.chanceAddon
            DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. tostring(currentSelectedTrumpArchiveData.id), json4lua_encode(currentSelectedTrumpArchiveData))
               
            Addeffect(MainWindow_EffectView, "baowuchongsheng", 0, "addHeroEffect", "OnUpStarSuccessEffectPlayEnd", nil, 318, 408, 1)
            MainWindow_EffectView:setHide(false)            
        else
            UpStarSucceed = false
            -- ShowFloatMessage("升星失败！", 1)
            currentSelectedTrumpArchiveData.chanceAddon = data.equip2.chanceAddon
            DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. tostring(currentSelectedTrumpArchiveData.id), json4lua_encode(currentSelectedTrumpArchiveData))
            ShowFloatMessage(GetMultiLang("ml_TrumpUpStarWindow&&UpFailed"), 1)
            RefreshGlobalData()
            SetupUpStarUI(currentSelectedTrumpArchiveData.id)
            MainWindow:setEnable(true)
        end
    else
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
end

function OnUpStarSuccessEffectPlayEnd()
    XCLOG("ok in OnUpStarSuccessEffectPlayEnd... ")
    -- ShowFloatMessage("升星成功！", 1)
    ShowFloatMessage(GetMultiLang("ml_TrumpUpStarWindow&&UpSucceed"), 1)
    if (currentSelectedTrumpArchiveData.starLevel >= 15) then
        OnGoBackButtonPressed()
    else
        RefreshGlobalData()
        SetupUpStarUI(currentSelectedTrumpArchiveData.id)
    end
    MainWindow_EffectView:setHide(true)
    MainWindow:setEnable(true)
end



function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    SubContainer = AddView(TmpContainer, tag, -320, -480, 640, 960, true, false)

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    else
        SubContainer:setRenderScale(1.2)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(320 + offX, 480 + offY)
    else
        TmpParticle:setPosition(320, 480)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end

-- "2127":
-- {
--     "chanceAddon":0,"id":2127,"itemId":8299,"level":20,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775
-- },
-- "2128":
-- {
--     "chanceAddon":0,"id":2128,"itemId":8300,"level":20,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775
-- },
--     "2129":{"chanceAddon":0,"id":2129,"itemId":8301,"level":20,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775},"2130":{"chanceAddon":0,"id":2130,"itemId":8302,"level":20,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775},"2131":{"chanceAddon":0,"id":2131,"itemId":8303,"level":20,"ownerId":0,"pos":0,"randomAttr":null,"starLevel":0,"xp":278775},"2132"