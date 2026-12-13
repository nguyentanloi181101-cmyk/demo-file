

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

TargetId = nil
BarTotalLen = 0
BarBaseX = 0
BarHeight = 0

ColorArrowUrl = {}
ColorArrowUrl[1] = "png/ui/frames/green_arrow.png"
ColorArrowUrl[2] = "png/ui/frames/blue_arrow.png"
ColorArrowUrl[3] = "png/ui/frames/purple_arrow.png"
ColorArrowUrl[4] = "png/ui/frames/orange_arrow.png"
ColorArrowUrl[5] = "png/ui/frames/yellow_arrow.png"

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


    InitData()
    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end

function onHide()

    if (LastWindowName == "HeroFullInfoWindow" and UpgradeFlag == true) then

        local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
        if (archiveData.ownerId ~= 0) then

            local bos = ByteArrayOutputStream()

            --  **************************************************************************************************************
             local heroId = SelfTeamPositionToHeroID(archiveData.ownerId)
             bos:writeUTF8( tostring(heroId) )
            --  **************************************************************************************************************

            --bos:writeUTF8( tostring(archiveData.ownerId) )
            local bis = OutputStreamToInputStream( bos )
            sendEvent( EVENT_SEND_HEROID, bis, "HeroFullInfoWindow" )

        end

    end

    UpgradeFlag = false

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

    DescriptionInfo = MainWindow_LeftPart_DescriptionPart_DescriptionInfo

    RightPartViewOldX = RightPartView:getX()

    TopItemBg = MainWindow_RightPart_ItemBg
    TopItemName = MainWindow_RightPart_ItemName
    TopItemLevel = MainWindow_RightPart_ItemLevel
    TopNextLevel = MainWindow_RightPart_NextLevel
    ExpAddBar = MainWindow_RightPart_ExpAddBar
    ExpBar = MainWindow_RightPart_ExpBar

    ItemImage = MainWindow_BottomItemPanel_ItemImage
    ItemName = MainWindow_BottomItemPanel_ItemName
    BottomItemInfo = MainWindow_BottomItemPanel_ItemInfo

    ColorArrow = MainWindow_BottomItemPanel_ColorArrow
    StrengthenIconInfo = MainWindow_BottomItemPanel_StrengthenIconInfo
    ItemUsage = MainWindow_BottomItemPanel_ItemUsage




    BarBaseX = ExpBar:getX()
    BarTotalLen = ExpBar:getWidth()
    BarHeight = ExpBar:getHeight()

    TopItemEffectLable = {}
    TopItemEffectLable[1] = MainWindow_RightPart_ItemEffect1
    TopItemEffectLable[2] = MainWindow_RightPart_ItemEffect2
    TopItemEffectLable[3] = MainWindow_RightPart_ItemEffect3
    TopItemEffectLable[4] = MainWindow_RightPart_ItemEffect4

    -- TopNewEffect = {}
    -- TopNewEffect[1]= MainWindow_RightPart_NewEffect1
    -- TopNewEffect[2]= MainWindow_RightPart_NewEffect2
    -- TopNewEffect[3]= MainWindow_RightPart_NewEffect3

    SoulCount = MainWindow_soulCount

    thisGroup:RetainImage(ColorArrowUrl[1])
    thisGroup:RetainImage(ColorArrowUrl[2])
    thisGroup:RetainImage(ColorArrowUrl[3])
    thisGroup:RetainImage(ColorArrowUrl[4])

    LinghsouXPSwallowSoulMod = GetGlobalSettingsValueByKey("linghsouXPSwallowSoulMod")

    InitXmlAllText()
    TimerInitialization()

    ChannelID = getChannel()
    
    --ChannelID = CHANNEL_WIN_PHONE_8_YN
end

function InitXmlAllText(  )
    MainWindow_RightPart_NoRefiningView_NoMailHint:setText(GetMultiLang("ml_LingShouWindow&&noneLingShouToEat"))
    MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_LingShouWindow&&lingShouUpgrade"))
    
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
   	if msgid == EVENT_SEND_CLEVER_ANIMAL_ID then
        TargetId = is:readUTF8()
        XCLOG("TargetId....." .. TargetId)
    elseif msgid == EVENT_RECORD_LAST_WINDOW then
        LastWindowName = is:readUTF8()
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

--初始化数据
function InitData()

    SwallowArr = nil
    SwallowArr = {}

    InitCleverAnimalData()
end


AnimalArchiveData = nil
--初始化灵兽数据
function InitCleverAnimalData()

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
    if (json ~= nil) then
        AnimalArchiveData = json4lua_decode(json)
    end
    if (AnimalArchiveData == nil) then
        AnimalArchiveData = {}
    end

end



--初始化view
function InitView()

    MainWindow_RightPart_NoRefiningView:setHide(true)
    RefreshTopView()
    AddItemToList()
end



CurLastXp = 0
CurNextXp = 0
CurTotalXp = 0
--更新顶部view
function RefreshTopView()


    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
    local targetBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local animalEffectData = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&baseEffect")

    local ImageSrc = ITEM_TYPE_TO_RES_PATH[targetBaseData.type] .. targetBaseData.icon

    thisGroup:RetainDynamicImage(ImageSrc)
    TopItemBg:setDynamicImage(ImageSrc)

    TopItemName:setText(targetBaseData.name)
    XCLOG("RefreshTopView archiveData: "..tostring(json4lua_encode(archiveData)))
    local equipLv = GetCleverAnimalLevel(archiveData.xp, targetBaseData.color)
    TopItemLevel:setText("Lv." .. equipLv)


    local newXp = GetSwallowTotalXp()
    local newLevel = GetCleverAnimalLevel(archiveData.xp + newXp, targetBaseData.color)
    XCLOG("RefreshTopView newLevel: "..tostring(newLevel))

    local levelData = GetDataCenterInfoTool("lingshou_level", newLevel+1)
    if (levelData == nil) then
        TopNextLevel:setText("Lv." .. newLevel)
    else
        --TopNextLevel:setText("Lv." .. newLevel+1)
        TopNextLevel:setText("Lv." .. newLevel)
    end

    local needSoul = newXp*LinghsouXPSwallowSoulMod
    SoulCount:setText(needSoul)
    local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
    if playerSoul >= needSoul then
        SoulCount:setColor(FONT_COLOR_WHITE)
    else
        SoulCount:setColor(FONT_COLOR_RED)
    end
    
    local curBarWidth = BarTotalLen
    CurNextXp = GetDataCenterInfoTool("lingshou_level", equipLv+1 .. "&&xp" .. targetBaseData.color)

    XCLOG("CurNextXp : " .. tostring(CurNextXp))
    if (CurNextXp ~= nil) then
        CurLastXp = GetDataCenterInfoTool("lingshou_level", equipLv .. "&&xp" .. targetBaseData.color)
        if (CurLastXp == nil) then
            CurLastXp = 0
        end

        XCLOG("CurLastXp : " .. tostring(CurLastXp))
        CurTotalXp = CurNextXp - CurLastXp
        XCLOG("CurTotalXp : " .. tostring(CurTotalXp))
        curBarWidth = math.floor( (archiveData.xp - CurLastXp)/CurTotalXp * BarTotalLen )
        XCLOG("curBarWidth : " .. tostring(curBarWidth))
    end

    
    ExpBar:setSize(curBarWidth, BarHeight)

    ExpAddBar:setHide(true)


    local tmpValue = nil
    local tmpAddValue = nil
    local tmpText = ""
    XCLOG("animalEffectData1: "..tostring(json4lua_encode(animalEffectData)))
    XCLOG("equipLv1: "..tostring(equipLv))
    for i=1,4 do

        if (animalEffectData[i] ~= nil) then

            tmpValue = animalEffectData[i][2] + animalEffectData[i][3] * equipLv
            tmpText = GetAttribAllInfo(animalEffectData[i][1], tmpValue)
            XCLOG("iiiiiiiii...." .. i)
            XCLOG("tmpValue...tmpValue: " .. tostring(tmpValue))
            XCLOG("animalEffectData...1." .. tostring(animalEffectData[i][1]))
            XCLOG("animalEffectData...3." .. tostring(animalEffectData[i][3]))
            --tmpAddValue = GetAttribPercentValue(animalEffectData[i][1], animalEffectData[i][3])
            --XCLOG("tmpAddValue....")
            --XCLOG("tmpAddValue....111...." .. tostring(tmpAddValue))
            --tmpText = GetMultiLang2("ml_TrumpUpgradeWindow&&levelAddAttrib", 2, tmpText, tmpAddValue)
            --tmpText = tmpText .. "(+" .. animalEffectData[i][3] * newLevel .. ")")

            TopItemEffectLable[i]:setText(tmpText)

            --local newAttrib = GetAttribPercentValue(animalEffectData[i][1], animalEffectData[i][2] + animalEffectData[i][3] * newLevel)

            --TopNewEffect[i]:setText(newAttrib)

            TopItemEffectLable[i]:setHide(false)
            --TopNewEffect[i]:setHide(false)
        else
            TopItemEffectLable[i]:setHide(true)
            --TopNewEffect[i]:setHide(true)
        end

    end

    ChangeBottomView(TargetId)

end


--刷新新属性预览
function RefreshItemNewAttrib()
    XCLOG("OK IN RefreshItemNewAttrib")

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
    local targetBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local animalEffectData = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&baseEffect")
    XCLOG("RefreshItemNewAttrib archiveData: "..tostring(json4lua_encode(archiveData)))

    local equipLv = GetCleverAnimalLevel(archiveData.xp, targetBaseData.color)

    local newXp = GetSwallowTotalXp()
    local newLevel = GetCleverAnimalLevel(archiveData.xp + newXp, targetBaseData.color)
    local needSoul = newXp*LinghsouXPSwallowSoulMod
    SoulCount:setText(needSoul)
    local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
    if playerSoul >= needSoul then
        SoulCount:setColor(FONT_COLOR_WHITE)
    else
        SoulCount:setColor(FONT_COLOR_RED)
    end
    XCLOG("RefreshItemNewAttrib newXp: "..tostring(newXp).." equipLv "..tostring(equipLv))
    local levelData = GetDataCenterInfoTool("lingshou_level", newLevel+1)
    if (levelData == nil) then
        TopNextLevel:setText("Lv." .. newLevel)

        ExpAddBar:setHide(false)
        ExpAddBar:setSize(BarTotalLen, BarHeight)

    elseif (newXp > 0) then
        TopNextLevel:setText("Lv." .. newLevel)
        ExpAddBar:setHide(false)
        local curBarWidth = math.floor( (archiveData.xp + newXp - CurLastXp)/CurTotalXp * BarTotalLen )
        if (curBarWidth > BarTotalLen) then
            curBarWidth = BarTotalLen
        end
        ExpAddBar:setSize(curBarWidth, BarHeight)
    else
        TopNextLevel:setText("Lv." .. newLevel)
        ExpAddBar:setHide(true)
    end

    local tmpValue = nil
    local tmpAddValue = nil
    local tmpText = ""
    XCLOG("animalEffectData2: "..tostring(json4lua_encode(animalEffectData)))
    XCLOG("equipLv2: "..tostring(equipLv))
    for i=1, 4 do
        if (animalEffectData[i] ~= nil) then
            tmpValue = animalEffectData[i][2] + animalEffectData[i][3] * equipLv
            tmpText = GetAttribAllInfo(animalEffectData[i][1], tmpValue)
            tmpAddValue = GetAttribPercentValue(animalEffectData[i][1], animalEffectData[i][3])
            tmpAddValue2 = GetAttribPercentValue(animalEffectData[i][1], animalEffectData[i][3] * newLevel)
            tmpText = tmpText .. "(+" .. tmpAddValue2  .. ")"
            TopItemEffectLable[i]:setText(tmpText)
        end
    end


end

--获取选中灵兽的宝物  总经验
function GetSwallowTotalXp()

    local itemId = nil
    local itemXp = 0
    local swallowExp = 0
    local totalExp = 0
    local len = #SwallowArr
    for i=1, len do

        local data = GetDataCenterInfoTool("UserArchive&&user_lingshou", SwallowArr[i])
        XCLOG("data : " .. tostring(json4lua_encode(data)))

        itemId = GetDataCenterInfoTool("UserArchive&&user_lingshou", SwallowArr[i] .. "&&itemId")
        itemXp = GetDataCenterInfoTool("UserArchive&&user_lingshou", SwallowArr[i] .. "&&xp")
        if (itemXp == nil) then
            itemXp = 0
        end
        
        swallowExp = GetDataCenterInfoTool("item_lingshou", tostring(itemId) .. "&&swallowExp") + itemXp
        totalExp = totalExp + swallowExp

    end

    return totalExp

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

    local arr = ChangeArrData(AnimalArchiveData)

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

    if (#arr == 0) then

        MainWindow_RightPart_NoRefiningView:setHide(false)

    end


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

    local btn = AddButtonView( baseview, key, 0, 0, listBgWidth, listBgHeight, "OnSwallowClick", "", 24, "ffffffff", false, "", nil, nil, 0)
    btn:setDefaultClick(false)

end

--转成数组格式
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            if (value.ownerId == 0 and key ~= TargetId) then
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



SwallowArr = {}
--点击待吞噬的宝物
function OnSwallowClick(self)

    local key = tostring(self:getTag())

    local len = #SwallowArr
    local index = GetSwallowIndexByKey(key)

    if (index == -1) then

        local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
        local targetBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
        local equip2EffectData = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&baseEffect")

        local equipLv = GetCleverAnimalLevel(archiveData.xp, targetBaseData.color)

        local newXp = GetSwallowTotalXp()
        local newLevel = GetCleverAnimalLevel(archiveData.xp + newXp, targetBaseData.color)
        local needSoul = newXp*LinghsouXPSwallowSoulMod
        SoulCount:setText(needSoul)
        local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
        if playerSoul >= needSoul then
            SoulCount:setColor(FONT_COLOR_WHITE)
        else
            SoulCount:setColor(FONT_COLOR_RED)
        end
        local breakLevel = archiveData.upgrade
        local limetLevel  = GetDataCenterInfoTool("lingshou_upgrade", (breakLevel+1) .. "&&requireLevel")
        if newLevel >= limetLevel then
            ShowMessage(MainWindow, "tag", nil, GetMultiLang("ml_LingShouWindow&&hasMaxLevel"), nil, nil, nil, nil, false)
            return
        end

        local levelData = GetDataCenterInfoTool("lingshou_level", newLevel+1)

        if (levelData == nil) then
            ShowMessage(MainWindow, "tag", nil, GetMultiLang("ml_LingShouWindow&&hasMaxLevel"), nil, nil, nil, nil, false)
            return
        end


        ItemUIViews[key].pointView:setHide(false)
        ChangeRedPointNumByViewId(ItemUIViews[key].viewId, len+1)
        --ItemUIViews[key].indexLabel:setText(len+1)
        table.insert(SwallowArr, key)
        ChangeBottomView(key)
    else

        ItemUIViews[key].pointView:setHide(true)
        table.remove(SwallowArr, index)
        RefreshSwallowItems(index)
        ChangeBottomView(TargetId)
    end

    RefreshItemNewAttrib()
end


--判断选中的宝物 是否在吞噬列表中
function GetSwallowIndexByKey(key)

    local len = #SwallowArr
    for i=1, len do

        if (SwallowArr[i] == key) then
            return i
        end
    end

    return -1

end


--刷新吞噬的宝物编号
function RefreshSwallowItems(index)

    local len = #SwallowArr
    for i=index, len do

        ChangeRedPointNumByViewId(ItemUIViews[SwallowArr[i]].viewId, i)
        --ItemUIViews[SwallowArr[i]].indexLabel:setText(i)
    end

end


--刷新底部面板
function ChangeBottomView(archiveId)

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", archiveId)
    local targetBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
    local animalEffectData = GetDataCenterInfoTool("item_lingshou", archiveData.itemId .. "&&baseEffect")


    local ImageSrc = ITEM_TYPE_TO_RES_PATH[targetBaseData.type] .. targetBaseData.icon
    ItemImage:setImage(ImageSrc)
    ItemName:setText(targetBaseData.name)

    BottomItemInfo:rtClear()
    BottomItemInfo:rtAppendText(targetBaseData.desc1, "Default-20", 20, "FFFFFFFF")

    local equipLv = archiveData.level
    if (equipLv == nil) then
        equipLv = 0
    end

    ColorArrow:setImage(ColorArrowUrl[targetBaseData.color])
    StrengthenIconInfo:setText("Lv." .. equipLv)

    local attribStr = ""

    for i=1, 4 do

        if (animalEffectData[i] ~= nil) then

            tmpValue = animalEffectData[i][2] + animalEffectData[i][3] * equipLv
            tmpText = GetAttribAllInfo(animalEffectData[i][1], tmpValue)
            attribStr = attribStr .. tmpText .. " "
        end

    end

    ItemUsage:setText(attribStr)

end

--点击升级按钮
function OnUpgradeClick()

    if (#SwallowArr == 0) then
        return
    end
    local newXp = GetSwallowTotalXp()
    local needSoul = newXp*LinghsouXPSwallowSoulMod
    SoulCount:setText(needSoul)
    local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
    if playerSoul >= needSoul then
        
        MainWindow:setEnable(false)
        local DataTable = {}
        DataTable[1] = "Item.swallowLingshou"
        DataTable[2] = {TargetId, SwallowArr}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnUpgradeClickEnd", 1)
    else
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&foodNotEnough"), nil, nil, nil, nil, false)
    end
end

UpgradeFlag = false
--升级按钮 回调
function OnUpgradeClickEnd(msgid, is)

    XCLOG(" OnUpgradeClick ")

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
        local targetBaseData = GetDataCenterInfoTool("item_base", archiveData.itemId)
        archiveData.xp = archiveData.xp +tmpTable.xp
        archiveData.level = GetCleverAnimalLevel(archiveData.xp, targetBaseData.color)
        XCLOG("OnUpgradeClickEnd: "..tostring(TargetId).." archiveData "..tostring(json4lua_encode(archiveData)))
        local writeJson = json4lua_encode( archiveData )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou&&" .. TargetId, writeJson)

        CheckNeedUpdateFightNum()

        InitData()
        InitView()

        ShowFloatMessage(GetMultiLang("ml_LingShouWindow&&upSuccess"), 1 )

        UpgradeFlag = true
    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end

--检测是否需要更新战力
function CheckNeedUpdateFightNum()

    local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
    if (archiveData.ownerId ~= 0) then

        local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
        local userTeam = userFormation.data[userFormation.currId+1]
        XCLOG("userTeam : " .. tostring(json4lua_encode(userTeam)))
        for i=1, 5 do

            --  **************************************************************************************************************
             if (userTeam[i] ~= 0 and (i == archiveData.ownerId)) then
            --  **************************************************************************************************************

            -- if (userTeam[i] ~= 0 and (userTeam[i] == archiveData.ownerId)) then
                sendEvent(EVENT_UPDATE_FIGHTINGNUM, nil, "Header", true)
                return
            end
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

































