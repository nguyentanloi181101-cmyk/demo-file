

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


local channelId = ""
local subChannelID = ""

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

    InitData()
    InitView()

    AnimateOnShowInitialization()
    AnimationOnShow()
end

function onHide()

    OpenSpecialWindow = nil
    TargetHeroId = nil
    HoleIndex = nil
    TrumpId = nil
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
    channelId = getChannel()
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	GeneralInitialization()
end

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

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    thisGroup:RetainImage(starImageUrls[1])
    thisGroup:RetainImage(starImageUrls[6])
    thisGroup:RetainImage(starImageUrls[11])

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart
    ListView = MainWindow_RightPart_ListView
    TitleRichText = MainWindow_RightPart_TitleRichText

    DescriptionInfo = MainWindow_LeftPart_DescriptionPart_DescriptionInfo

    MainWindow_LeftPart_PieceButtonLabel:setEnable(false)

    RightPartViewOldX = RightPartView:getX()


    thisGroup:addListener("BackEndComm")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_SEND_HEROID, EVENT_SEND_HEROID)
    thisGroup:addListenerMsgRange(EVENT_BACKENDCOMM_GOT_NEW_EQUIP2, EVENT_BACKENDCOMM_GOT_NEW_EQUIP2)
    thisGroup:addListenerMsgRange(EVENT_UP_FIGHT_ON_LOSE_BATTLE, EVENT_UP_FIGHT_ON_LOSE_BATTLE)
    thisGroup:addListenerMsgRange(EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME, EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME)
    thisGroup:addListenerMsgRange(EVENT_SEND_EQUIP2_ID, EVENT_SEND_EQUIP2_ID)


    InitXmlAllText()

    TitleRichText:rtClear()
    TitleRichText:rtAppendText(GetMultiLang("ml_TrumpWindow&&trumpTitleInfo"), "Default-24", 24, "FFFFFFFF")

    -- if subChannelID == SUBCHANNEL_APP_MKH1 or subChannelID == SUBCHANNEL_ANDROID_MKH1
	-- if channelId == CHANNEL_APP_YN3 or channelId == CHANNEL_ANDROID_YN3 or channelId == CHANNEL_GOOGLE_ANDROID_YN3 then
    --     MainWindow_LeftPart_UpStarButton:setHide(true)
    -- else
        MainWindow_LeftPart_UpStarButton:setHide(false)
	-- end

    TimerInitialization()

    Equipment2BagMaxCount = GetGlobalSettingsValueByKey("equipment2BagMaxCount")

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

        XCLOG(" in EVENT_BACKENDCOMM_GOT_NEW_EQUIP2 ")
        local len = is:readInt()
        local archiveId = nil
        for i=1, len do
            archiveId = is:readUTF8()
            table.insert(NewEquip2Data, archiveId)
        end

        CheckNeedShowTip()

    elseif (msgid == EVENT_UP_FIGHT_ON_LOSE_BATTLE) then
        local tmpType = is:readInt()
        LoseBattleWindowName = is:readUTF8()
        CheckUpFightOnAddEquip2()

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
        OpenSpecialWindow = is:readUTF8()

    elseif msgid == EVENT_SEND_EQUIP2_ID then
        TrumpId = is:readUTF8()
        TrumpHeroId = is:readUTF8()
        SetHeroInfo(TrumpHeroId)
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
    sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    StartLevelGuideMode()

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


function InitData()
    if (TrumpId == nil) then
        InitEquipment2Data()
    end
end


Equipment2ArchiveData = nil
--初试话宝物数据
function InitEquipment2Data()

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2")
    XCLOG("ok in InitEquipment2Data..." .. json)
    if (json ~= nil) then
        Equipment2ArchiveData = json4lua_decode(json)
    end
    if (Equipment2ArchiveData == nil) then
        Equipment2ArchiveData = {}
    end



end




TrumpId = nil

function InitView()

    MainWindow_RightPart_NoRefiningView:setHide(true)

    if (TrumpId ~= nil) then
        StartChangeEquip2()
    else
        AddItemToList()
    end
end



--添加数据到list
function AddItemToList()
    local listBgWidth = 571
    local listBgHeight = 134
    local gapX = 20
    local gapY = 10

    local listRowY = 10
    local index = 0
    local itemOffsetX  = 33
    local itemOffsetY  = 0
    local xNum = 1

    ListView:deleteAllSubView()



    local arr = ChangeArrData(Equipment2ArchiveData)


    local i = 1
    local j = 1

    for k=1, #arr do

        AddOneItem(listRowY, itemOffsetX, listBgWidth, listBgHeight, arr[k].archiveId, arr[k])
        itemOffsetX = itemOffsetX + listBgWidth + gapX

        j = j + 1

        if (j > xNum) then
            itemOffsetX = 33
            listRowY = listRowY + listBgHeight + gapY

            j = 1
            i = i + 1
        end

    end

    ListView:setSize(ListView:getWidth(), ListView:getHeight())
    ListView:scrollToTop()

    if (#arr == 0) then

        MainWindow_RightPart_NoRefiningView:setHide(false)

    end

    MainWindow_RightPart_CountView_HaveCount:setText(#arr.."/"..Equipment2BagMaxCount)


end


--添加一条数据到list
function AddOneItem( listRowY, itemOffsetX, listBgWidth, listBgHeight, key, data, targetView)

    --  local AlignCenter = 2
    local fontType = "Default-20"
    local levelFontSize = 20
    local levelFontColor = "ffffffff"

    local iconW = 105
    local iconH = 105

    local heroIconOffX = 146
    local heroIconOffY = 17


    local baseview = AddView( ListView, "itembaseview",  itemOffsetX,  listRowY,  listBgWidth,  listBgHeight, false, false )
    if (targetView ~= nil) then
        baseview = targetView
    end

    local bgUrl = ""
    if (data.ownerId == 0) then
        bgUrl = "png/ui/windows/TrumpWindow/dark_bg.png"
    else
        bgUrl = "png/ui/windows/TrumpWindow/green_bg.png"
    end

    local bg = AddImageView(baseview, "bg", 1, 2,  listBgWidth,  listBgHeight, false, false, false, bgUrl, true)

    if (key == nil) then
        return
    end

    --local container1 = AddImageView( baseview, "container1", 27, 20, 91, 91, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png")
    local tempItemBaseData = GetDataCenterInfoTool("item_base", data.itemId)
    local itemUrl = ITEM_TYPE_TO_RES_PATH[tempItemBaseData.type] .. tempItemBaseData.icon
    XCLOG("tempItemBaseData.type : " .. tostring(tempItemBaseData.type))
    XCLOG("tempItemBaseData.icon : " .. tostring(tempItemBaseData.icon))

    AddImageView( baseview, "item1", 27, 20, 91, 91, false, false, false, itemUrl)

    local name = GetDataCenterInfoTool("item_base", tostring(data.itemId) .. "&&name")
    XCLOG("name  _____ : " .. tostring(name))
    local nameLabel = AddLabelView(baseview, "nameLabel", 27, 99, 91, 22, AlignCenter, fontType, levelFontSize, levelFontColor, false, name)


    local heroframe = nil

    if (data.ownerId == 0) then
        heroframe = AddImageView(baseview, "frame", heroIconOffX, heroIconOffY, iconW, iconH, false, false, false, "png/ui/windows/TrumpWindow/empty_container.png", true)
        local darkChain = AddImageView(baseview, "frame", heroIconOffX - 22, heroIconOffY+28, 16, 50, false, false, false, "png/ui/windows/TrumpWindow/dark_chain.png", true)


        local containerClickButton = AddButtonView( baseview, key, heroIconOffX, heroIconOffY, iconW, iconH, "OnContainerClick", "", 24, "ffffffff", false, "", nil, nil, 0)
        containerClickButton:setDefaultClick(false)
    else
        --  **************************************************************************************************************
         local tmpHeroId = SelfTeamPositionToHeroID(data.ownerId)
         local heroData = GetDataCenterInfoTool("UserArchive&&user_card", tmpHeroId)
        --  **************************************************************************************************************

        --local heroData = GetDataCenterInfoTool("UserArchive&&user_card", data.ownerId)
        local heroBaseData = GetDataCenterInfoTool("card_base", heroData.cardId)

        local dataType = CARD_ELEMENT_DICT[heroBaseData.elementAttr]

        local qualityType = ""
        local maxStarLevel = heroBaseData.maxStarLevel
        if maxStarLevel == 1 or maxStarLevel == 2 or maxStarLevel == 3 then
            qualityType = "green"
        elseif maxStarLevel == 4 then
            qualityType = "blue"
        elseif maxStarLevel == 5 then
            qualityType = "purple"
        end

        XCLOG("heroBaseData ______ : " .. tostring(json4lua_encode(heroBaseData)))

        local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(heroBaseData.talent)

        local herobg = AddImageView(baseview, "bg", heroIconOffX + 1, heroIconOffY + 2, 100, 100, false, false, false, heroBgUrl, true)

        local ImageUrl = ""
        if (heroBaseData.resID ~= nil and heroBaseData.resID ~= "") then

            ImageUrl = "png/role/" .. RoleResIDFilter(heroBaseData.resID) .. "/portrait/" .. "3.png"   -- 2.png  3.png 4.png
            local heroicon = AddImageView(baseview, "icon", heroIconOffX + 4, heroIconOffY + 4, iconW - 9, iconH -9, false, false, false, ImageUrl, true)
        end


        heroframe = AddImageView(baseview, "frame", heroIconOffX, heroIconOffY, iconW, iconH, false, false, false, heroFrameUrl, true)
        local elementIcon = AddImageView(baseview, "icon",heroIconOffX + 3, heroIconOffY + 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png", true)
        local herobottomview = AddView(baseview, "bottomview", heroIconOffX + 10, heroIconOffY + iconH-15, 84, 19, false, false)


        local posX = 0
        local starUrl = ""
        local starView = nil
        local starCount = heroBaseData.starLevel
        if starCount < 6 then
            if maxStarLevel > 5 then
                maxStarLevel = 5
            end
            for i=1, maxStarLevel do
                if i <= starCount then
                    starUrl         = "png/ui/icons/small_star_1.png"
                else
                    starUrl         = "png/ui/icons/big_star_off.png"
                end
                AddImageView( herobottomview, i, heroIconOffX + posX, 0, 18, 18, false, false, false, starUrl,true)
                posX                = posX + 18
            end
        else
            starCount = starCount - 5 
            for i=1,5 do
                if i <= starCount then
                    AddImageView(herobottomview, "herostar",heroIconOffX+ posX, -4, 22, 22, false, false, false,"png/ui/icons/big_star_on.png" )
                    posX = posX + 18
                else
                    AddImageView(herobottomview, "herostar",heroIconOffX + posX, 0, 18, 18, false, false, false,"png/ui/icons/small_star_1.png" )
                    posX = posX + 18
                end
            end
        end

        if heroBaseData.starLevel > 5 then
            posX = 5 * 18
        end

        -- for i=1, maxStarLevel do
        --     if i <= starCount then
        --         starUrl = "png/ui/icons/small_star_1.png"
        --     else
        --         starUrl = "png/ui/icons/big_star_off.png"
        --     end
        --     AddImageView( herobottomview, i, heroIconOffX + posX, 0, 18, 19, false, false, false, starUrl, true)
        --     posX = posX + 18
        -- end
        herobottomview:setSize(posX,19)
        herobottomview:setX( (iconW - posX)/2 )


         XCLOG("specialCID  data.itemId : " .. tostring(data.itemId))
        local specialCID = GetDataCenterInfoTool("item_equipment2", data.itemId .. "&&specialCID")
        local specialAttribFlag = false
        local len = #specialCID
        XCLOG("specialCID  len : " .. tostring(len))
        XCLOG("specialCID : " .. tostring(json4lua_encode(specialCID)))
        for i=1, len do

            if (specialCID[i] ~= nil) then


                local cardIds = GetDataCenterInfoTool("card_cid_2_id", specialCID[i] .. "&&cardId")
                local len2 = #cardIds
                for j=1, len2 do
                    if (cardIds[j] == heroBaseData.id) then
                        specialAttribFlag = true
                        break
                    end

                end
            end

        end

        if (specialAttribFlag) then
            local darkChain = AddImageView(baseview, "frame", heroIconOffX-40, heroIconOffY+42, 50, 19, false, false, false, "png/ui/windows/TrumpWindow/green_chain.png", true)
        else
            local darkChain = AddImageView(baseview, "frame", heroIconOffX - 22, heroIconOffY+28, 16, 50, false, false, false, "png/ui/windows/TrumpWindow/dark_chain.png", true)
        end


        local containerClickButton = AddButtonView( baseview, key, heroIconOffX, heroIconOffY, iconW, iconH, "OnHeroContainerClick", "", 24, "ffffffff", false, "", nil, nil, 0)
        containerClickButton:setDefaultClick(false)

    end

    local equipLv = GetEquipment2Level(data.xp, tempItemBaseData.color, data.starLevel)
    local levelLabel = AddLabelView(baseview, "nameLabel", 263, 20, 91, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, "Lv." .. equipLv)

    local equip2EffectData = GetDataCenterInfoTool("item_equipment2", data.itemId .. "&&baseEffectID")
    local len = #equip2EffectData
    if (len > 3) then
        len = 3
    end


    local tmpValue = nil
    local gapY = 25
    for i=1, len do

        tmpValue = equip2EffectData[i][2] + equip2EffectData[i][3] * equipLv

        AddLabelView(baseview, "effectLabel" .. i, 263, 20 + gapY*i , 91, 22, AlignLeft, fontType, levelFontSize, levelFontColor, false, GetAttribAllInfo(equip2EffectData[i][1], tmpValue))
    end

    -- UpStar By Chris
    local starLv = data.starLevel
    if (starLv == nil) then
        starLv = 0
    end
    if (starLv > 0) then
        local yStep = 1
        local imgSize = 17
        local imgView = nil
        for i = 0, 4 do
            local imgIndex = starLv - i
            if (imgIndex > 0) then
                imgView = AddImageView(baseview, "starImg", 27 + 90 - imgSize - 5, 20 + yStep + imgSize * i, imgSize, imgSize, false, false, false, starImageUrls[imgIndex], true)
            end
        end
    end

    AddButtonView(baseview, key, 440, 37,  93, 69, "OnUpgradeBtnClick", "Default-24", 24, "ffffffff", false, GetMultiLang("ml_TrumpWindow&&shengji"), "png/ui/generalButtons/green_small_btn.png", "png/ui/generalButtons/green_small_btn_on.png", 0)
    if (data.ownerId ~= 0) then
        AddImageView(baseview, "CloseImg", heroIconOffX+iconW-22, heroIconOffY, 22, 22, false, false, false, "png/ui/generalButtons/close_btn.png", true)
    end


    local itemClickButton = AddButtonView( baseview, key, 27, 20, 91, 91, "OnItemHold", "", 24, "ffffffff", false, "", nil, nil, 0)

    itemClickButton:setDefaultClick(false)


end


--转成数组格式
function ChangeArrData(data)
    local arr = {}
    local index = 1
    if (data ~= nil) then
        for key, value in pairs(data) do

            arr[index] = value
            arr[index].archiveId = key

            index = index + 1
        end

        table.sort(arr, SortEquipFunc)
    end

    return arr
end


--排序
function SortEquipFunc(a, b)
    if (a.ownerId == 0 and b.ownerId == 0 or (a.ownerId ~= 0 and b.ownerId ~= 0)) then

        local aSortId = GetDataCenterInfoTool("item_base", a.itemId .. "&&sortId")
        local bSortId = GetDataCenterInfoTool("item_base", b.itemId .. "&&sortId")
        return aSortId < bSortId
    end

    return a.ownerId > b.ownerId
end


--点击升级按钮
function OnUpgradeBtnClick(btn)
    local key = btn:getTag()
    local itemId = GetDataCenterInfoTool("UserArchive&&user_equipment2&&"..key.."&&itemId")
    local flag = false
    local equipment2 = GetDataFromDataCenterByKey("item_equipment2&&"..itemId.."&&baseEffectID")
    XCLOG("equipment2:"..json4lua_encode(equipment2))
    if  equipment2 == nil or next(equipment2) == nil then
        flag = false
    else
        flag = true
    end
    XCLOG("_________  OnContainerClick -----------2"..tostring(json4lua_encode(itemId)))
    if flag == false then
        ShowFloatMessage(GetMultiLang("ml_TrumpWindow&&NoUpLevel"),1)
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID, bis, "TrumpUpgradeWindow", true)

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "TrumpUpgradeWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end

--点击宝物
function OnItemHold(btn)
    XCLOG(" OnItemHold ")

    local key = btn:getTag()

    -- ShowEquip2Tip(key)
    ShowEquip2TipWithRandomAttr(key)
end

--点击武侠头像
function OnHeroContainerClick( btn )

    XCLOG("_________  OnHeroContainerClick ")

    TargetItemId = btn:getTag()

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "TrumpWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( TargetItemId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID, bis, "AllHerosWindow")

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "AllHerosWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")
end


--点击佩戴按钮
function OnContainerClick(btn)

    XCLOG("_________  OnContainerClick -----------1")
    
    TargetItemId = btn:getTag()
    local itemId = GetDataCenterInfoTool("UserArchive&&user_equipment2&&"..TargetItemId.."&&itemId")
    local flag = false
    local equipment2 = GetDataFromDataCenterByKey("item_equipment2&&"..itemId.."&&baseEffectID")
    XCLOG("equipment2:"..json4lua_encode(equipment2))
    if #equipment2 == 0 or equipment2 == nil then
        flag = false
    else
        flag = true
    end
    XCLOG("_________  OnContainerClick -----------2"..tostring(json4lua_encode(itemId) ))
    if flag == false then
        ShowFloatMessage(GetMultiLang("ml_TrumpWindow&&bukepeidai"),1)
        return
    end
    XCLOG("_________  OnContainerClick -----------3")
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "TrumpWindow" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_WINDOW_MODE, bis, "AllHerosWindow")

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( TargetItemId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID, bis, "AllHerosWindow")

    sendEvent( EVENT_NO_NEED_UNLOAD, nil, "AllHerosWindow", true)

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "AllHerosWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")
end


RemoveEquip2HeroId = nil

--点击碎片
function OnPieceButtonPieces()

    sendEvent( EVENT_OPEN_TRUMP_PIECE_WINDOW, nil, "BagWindow", true)

    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "BagWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end

function OnUpStarButtonPressed()

    -- sendEvent( EVENT_OPEN_TRUMP_WINDOW, nil, "BagWindow", true)

    -- local bos1 = ByteArrayOutputStream()
    -- bos1:writeUTF8( "BagWindow" )
    -- bos1:writeBool(true)
    -- bos1:writeBool(true)
    -- local bis1 = OutputStreamToInputStream( bos1 )
    -- sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")


    local bos1 = ByteArrayOutputStream()
    bos1:writeUTF8( "TrumpUpStarWindow" )
    bos1:writeBool(true)
    bos1:writeBool(true)
    local bis1 = OutputStreamToInputStream( bos1 )
    sendEvent( EVENT_OPEN_WINDOW, bis1, "UIMainView")

end


--检测是否有可穿宝物
function CheckUpFightOnAddEquip2()

    local sendFlag = false

    local level = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&level") )
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump")
    local tmpInfo = json4lua_decode( json )

    if level >= tmpInfo.value then

        local json =  DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment2")
        local equip2 = nil
        if (json ~= nil) then
            equip2 = json4lua_decode(json)
        end
        if (equip2 == nil) then
            equip2 = {}
        end


        local ownerId = nil
        for key, value in pairs(equip2) do
            ownerId = GetDataCenterInfoTool("UserArchive&&user_equipment2", value .. "&&ownerId")
            if (ownerId == nil or ownerId == 0) then
                sendFlag = true
                break
            end
        end
    end

    local bos = ByteArrayOutputStream()
    bos:writeBool( sendFlag )
    bos:writeInt(UP_FIGHT_ADD_EQUIP2)
    bos:writeUTF8("{}")
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_HELP_MSG, bis, LoseBattleWindowName, true)

end

--设置选中武侠数据
function SetHeroInfo( heroId )
    HeroInfo = GetDataCenterInfoTool("UserArchive&&user_card", heroId)
    HeroXMLInfo = GetDataCenterInfoTool("card_base", HeroInfo.cardId)
end


--更换宝物
function StartChangeEquip2(  )
    XCLOG(" in StartChangeEquip2 ")
    local ownerId = GetDataCenterInfoTool("UserArchive&&user_equipment2", TrumpId .. "&&ownerId")
    XCLOG("ownerId : __ " .. tostring(ownerId))
    if (ownerId ~= nil and ownerId ~= 0) then

        RemoveEquip2HeroId = tostring( SelfTeamPositionToHeroID(ownerId) )
        RemoveEquip2EndSuccess2(RemoveEquip2HeroId)
    else
        AddEquip2()
    end
end


--卸下宝物
function RemoveEquip2EndSuccess2(curOwnerId)


    local equipment2 = GetDataCenterInfoTool("UserArchive&&user_card", curOwnerId .. "&&equipment2")
    local len = #equipment2
    for i=1, len do

        if (equipment2[i] == tonumber(TrumpId)) then
            equipment2[i] = 0
            break
        end

    end

    local equipment2Str = json4lua_encode(equipment2)
    XCLOG("equipment2Str : " .. tostring(equipment2Str))

    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. curOwnerId .. "&&equipment2", equipment2Str)

    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", 0)

    local heroInfo = GetDataCenterInfoTool("UserArchive&&user_card", RemoveEquip2HeroId)
    local cardEquipment2 = heroInfo.equipment2

    for i=1, 3 do
        if (cardEquipment2[i] == tonumber(TargetItemId)) then
            cardEquipment2[i] = 0
            break
        end
    end


    XCLOG("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. RemoveEquip2HeroId .. "&&equipment2", json4lua_encode(cardEquipment2))

    AddEquip2()

end




HoleIndex = nil
--穿戴宝物
function AddEquip2()


    MainWindow:setEnable(false)

    if (HoleIndex == nil or HoleIndex == -1) then
        HoleIndex = GetCanAddEquip2Hole()
    end

    local DataTable = {}
    DataTable[1] = "Item.wearEquipment2"
    DataTable[2] = {SelfHeroIDToTeamPosition(HeroInfo.id), TrumpId, HoleIndex}
    paraTableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. paraTableJsonStr )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "AddEquip2End", 1)

end

-- 获取宝物插槽
function GetCanAddEquip2Hole()

    local cardEquipment2 = HeroInfo.equipment2

    local len = HeroXMLInfo.starLevel
    if (len > 3) then
        len = 3
    end

    for i=1, len do
        if(cardEquipment2[i] == nil or cardEquipment2[i] == 0) then
            return i
        end
    end

    XCLOG(" 没有可用的宝物槽 ")

end

--调用穿戴宝物 接口回调
function AddEquip2End(msgid, is)

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "AddEquip2End str : " .. str )


    MainWindow:setEnable(true)

    if (ec == 0) then


        XCLOG("1 >>>>>AddEquip2End ")

        local teamPosition = SelfHeroIDToTeamPosition(HeroInfo.id)
        XCLOG("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId   : " .. teamPosition)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&ownerId", teamPosition)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. TrumpId .. "&&pos", HoleIndex)


        XCLOG("2 >>>>>AddEquip2End ")
        local cardEquipment2 = HeroInfo.equipment2
        cardEquipment2[HoleIndex] = tonumber(TrumpId)
        XCLOG("3 >>>>>AddEquip2End ")

        XCLOG("UserArchive&&user_card&&" .. HeroInfo.id .. "&&equipment2 :   " .. json4lua_encode(cardEquipment2))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. HeroInfo.id .. "&&equipment2", json4lua_encode(cardEquipment2))
        XCLOG("4 >>>>>AddEquip2End ")

        ShowFloatMessage(GetMultiLang("ml_TrumpWindow&&addSuccess"), 1)

        --sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")

        InitEquipment2Data()
        AddItemToList()

    else
        ShowErrorCodeMessage(ec)
    end

end




--返回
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




























