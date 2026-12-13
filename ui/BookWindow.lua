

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


BarTotalLen = 0
BarHeight = 0

ShowMagicFlag = false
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

onShowFlag = false
function onShow()
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "Heros" )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_CHANGE_DOCK_SELECTED_BUTTON, bis, "Dock" )

    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
    sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

    onShowFlag = true

    ShowStart()
end

function ShowStart()
    XCLOG("LoadFlag : " .. tostring(LoadFlag))
    XCLOG("onShowFlag : " .. tostring(onShowFlag))
    if (LoadFlag == false or onShowFlag == false) then
        return
    end


    InitData()
    initView()

    AnimateOnShowInitialization()
    AnimationOnShow()

end



function onHide()
    WantOpenWindowName = nil
    ShowMagicFlag = false
end

function onLoad()
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    channelId = getChannel()

    LeftPartView = MainWindow_LeftPart
    RightPartView = MainWindow_RightPart

    HeroListView = MainWindow_RightPart_HeroView_ListView
    EquipListView = MainWindow_RightPart_EquipView_ListView
    Equip2ListView = MainWindow_RightPart_Equip2View_ListView

    ProgressLabel = MainWindow_RightPart_ProgressLabel
    ProgressBar = MainWindow_RightPart_Bar

    TitleImgs = {}
    TitleImgs[1] = MainWindow_RightPart_TitleImg1
    TitleImgs[2] = MainWindow_RightPart_TitleImg2
    TitleImgs[3] = MainWindow_RightPart_TitleImg3

    TagViews = {}
    TagViews[1] = MainWindow_RightPart_HeroView
    TagViews[2] = MainWindow_RightPart_EquipView
    TagViews[3] = MainWindow_RightPart_Equip2View


    local len = #TitleImgs
    for i=1, len do
        TitleImgs[i]:setTouchEnable(1)
    end

    BarTotalLen = ProgressBar:getWidth()
    BarHeight = ProgressBar:getHeight()


    InitXmlAllText()
    InitSkillQualityName()
    InitHeroTypeText()
    StartLoadAllData()



    TimerInitialization()

end

function InitXmlAllText(  )
    MainWindow_RightPart_ProgressLabel:setText(GetMultiLang("ml_BookWindow&&completion"))
end


--初始化试图 显示‘请稍后’
function StartLoadAllData()
    ShowWait(DoLoadAllDataRealJob, MainWindow)
end

LoadFlag = false
function DoLoadAllDataRealJob()


    InitAllData()
    InitAllView()
    LoadFlag = true
    ShowStart()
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


    elseif msgid == EVENT_SHOW_MAGIC_TIP then
        ShowMagicFlag = true
        --跳转灵符窗口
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



ViewCurProgress = {}
ViewTotalPrpgress = {}
--初始化数据
function InitData()
    
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data&&card")
    XCLOG("jsonStr : " .. jsonStr)
    local cardList = json4lua_decode( jsonStr )
    if (cardList == nil) then
        cardList = {}
    end

    local cardData = cardList
    if (cardData == nil) then
        cardData = {}
    end

    


    --设置武侠图鉴部分

    XCLOG("AllCardPUI : " .. json4lua_encode(AllCardPUI))
    XCLOG("cardData : " .. json4lua_encode(cardData))
    local cardYNum = 0
    local cardPNum = 0
    local cardBNum = 0
    local cardGNum = 0
    local cardRNum = 0

    local baseview = nil
    for key, value in pairs(cardData) do
        if (value == 1) then

            XCLOG("cardData  key : " .. key)

            if (AllCardYUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllCardYUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                AllCardYUI[tostring(key)].lightBtn:setEnable(true)
                AllCardYUI[tostring(key)].darkBtn:setEnable(false)
                cardYNum = cardYNum + 1

            elseif (AllCardPUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllCardPUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                AllCardPUI[tostring(key)].lightBtn:setEnable(true)
                AllCardPUI[tostring(key)].darkBtn:setEnable(false)
                cardPNum = cardPNum + 1

            elseif (AllCardBUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllCardBUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                AllCardBUI[tostring(key)].lightBtn:setEnable(true)
                AllCardBUI[tostring(key)].darkBtn:setEnable(false)
                cardBNum = cardBNum + 1

            elseif (AllCardGUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllCardGUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                AllCardGUI[tostring(key)].lightBtn:setEnable(true)
                AllCardGUI[tostring(key)].darkBtn:setEnable(false)
                cardGNum = cardGNum + 1

            elseif (AllCardRUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllCardRUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                AllCardRUI[tostring(key)].lightBtn:setEnable(true)
                AllCardRUI[tostring(key)].darkBtn:setEnable(false)
                cardRNum = cardRNum + 1
            end
        end

    end

    --各个品质  数量进度
    HeroProgressLabelY:setText(cardYNum .. "/" .. #AllCardY)
    HeroProgressLabelP:setText(cardPNum .. "/" .. #AllCardP)
    HeroProgressLabelB:setText(cardBNum .. "/" .. #AllCardB)
    HeroProgressLabelG:setText(cardGNum .. "/" .. #AllCardG)
    local len = #AllCardR
    if len > 0 and HeroProgressLabelR ~= nil then
        HeroProgressLabelR:setText(cardRNum .. "/" .. len)
    end
    ViewCurProgress[1] = cardYNum + cardPNum + cardBNum + cardGNum + cardRNum
    ViewTotalPrpgress[1] = #AllCardY + #AllCardP + #AllCardB + #AllCardG + #AllCardR
    
end

function InitEquipmentData()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data&&item")
    local equipmentList = json4lua_decode(jsonStr)
    local itemData = equipmentList
    if (itemData == nil) then
        itemData = {}
    end
    --装备图鉴部分
    local equipNum = 0
    local magicNum = 0
    for key, value in pairs(itemData) do
        if (value == 1) then
            if (AllEquipUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllEquipUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                equipNum = equipNum + 1
            elseif (AllMagicUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllMagicUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                magicNum = magicNum + 1
            end
        end
    end


    EquipProgressLabel:setText(equipNum .. "/" .. #AllEquip)
    MagicProgressLabel:setText(magicNum .. "/" .. #AllMagic)

    ViewCurProgress[2] = equipNum + magicNum
    ViewTotalPrpgress[2] = #AllEquip + #AllMagic
end

function InitEquipment2Data()
    local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&card_list&&data&&item")
    local equipmentList = json4lua_decode(jsonStr)
    local itemData = equipmentList
    if (itemData == nil) then
        itemData = {}
    end
    local equip2YNum = 0
    local equip2PNum = 0
    local equip2BNum = 0
    local equip2GNum = 0
    for key, value in pairs(itemData) do
        if (value == 1) then

            if (AllEquip2YUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllEquip2YUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                equip2YNum = equip2YNum + 1

            elseif (AllEquip2PUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllEquip2PUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                equip2PNum = equip2PNum + 1

            elseif (AllEquip2BUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllEquip2BUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                equip2BNum = equip2BNum + 1

            elseif (AllEquip2GUI[tostring(key)] ~= nil) then
                --点亮
                baseview = AllEquip2GUI[tostring(key)].baseview
                baseview:enableBrightnessDecay(1)
                baseview:setEnable(true)
                equip2GNum = equip2GNum + 1

            end
        end
    end
    --各个品质  数量进度
    Equip2ProgressLabelY:setText(equip2YNum .. "/" .. #AllEquip2Y)
    Equip2ProgressLabelP:setText(equip2PNum .. "/" .. #AllEquip2P)
    Equip2ProgressLabelB:setText(equip2BNum .. "/" .. #AllEquip2B)
    Equip2ProgressLabelG:setText(equip2GNum .. "/" .. #AllEquip2G)

    ViewCurProgress[3] = equip2YNum + equip2PNum + equip2BNum + equip2GNum
    ViewTotalPrpgress[3] = #AllEquip2Y + #AllEquip2P + #AllEquip2B + #AllEquip2G
end


-- 武侠 排序  
function SortKeyFunc(a, b)
    local jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. a .. "&&cardNum")
    local aCardNum = json4lua_decode(jsonStr)

    jsonStr = DataCenterGetUserArchiveObjectString("card_base&&" .. b .. "&&cardNum")
    local bCardNum = json4lua_decode(jsonStr)

    return aCardNum < bCardNum
end


-- 显示view
function initView()

    -- 灵符展示
    if (ShowMagicFlag == true) then
        ShowMagicStart()
    else
        ShowTitleImg(1)
    end
end


--点击点亮的武侠 展示图鉴 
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


Skill_Quality_Name = {}
--初始化技能级别
function InitSkillQualityName(  )
    Skill_Quality_Name[1] = "D"
    Skill_Quality_Name[2] = "C"
    Skill_Quality_Name[3] = "B"
    Skill_Quality_Name[4] = "A"
    Skill_Quality_Name[5] = "S"
    Skill_Quality_Name[6] = "S+"
    Skill_Quality_Name[7] = "S++"
 end

Hero_Type_Text = {}
--初始化武侠类型
function InitHeroTypeText( )
    Hero_Type_Text[1] = GetMultiLang("ml_BookWindow&&hero_type_1")
    Hero_Type_Text[2] = GetMultiLang("ml_BookWindow&&hero_type_2")
    Hero_Type_Text[3] = GetMultiLang("ml_BookWindow&&hero_type_3")
    Hero_Type_Text[4] = GetMultiLang("ml_BookWindow&&hero_type_4")
    Hero_Type_Text[5] = GetMultiLang("ml_BookWindow&&hero_type_5")
end

--点击为点亮武侠时 调用   显示tip
function OnDarkHeroItemClicked(btn)
    local key = tostring( btn:getTag() )
    XCLOG("OnDarkHeroItemClicked  key ___ " .. key)
    local data = GetDataCenterInfoTool("card_base", key)
    XCLOG("OnDarkHeroItemClicked data .... " .. data.talent)
    XCLOG("OnDarkHeroItemClicked data .... " .. Hero_Type_Text[data.HeroType])
    local heroInfo1 = GetMultiLang2("ml_BookWindow&&heroInfo1", 2, data.talent, Hero_Type_Text[data.HeroType])
    XCLOG("OnDarkHeroItemClicked  bigSkillId ___ " .. data.bigSkillId)
    local skillBase = GetDataCenterInfoTool("skill_base", data.bigSkillId)
    XCLOG("OnDarkHeroItemClicked  bigSkillId data ___ " .. json4lua_encode(skillBase))
    local desc = GetDataCenterInfoTool("card_cid_2_id", data.cid .. "&&getWay")

    
    XCLOG("OnDarkHeroItemClicked  skillbase quality ___ " .. tostring(skillBase.skill_quality))
    XCLOG("OnDarkHeroItemClicked  skillbase quality name ___ " .. tostring(Skill_Quality_Name[skillBase.skill_quality]))
    XCLOG("OnDarkHeroItemClicked  desc ___ " .. tostring(desc))
    local heroInfo2 = GetMultiLang2("ml_BookWindow&&heroInfo2", 2, Skill_Quality_Name[skillBase.skill_quality], desc)

    local heroInfo = heroInfo1.."\n"..heroInfo2

    local heroShowType = data.HeroShowType
    --XCLOG("heroShowType..."..heroShowType)
    local icon = ""
    if heroShowType == 1 or heroShowType == nil then
        icon = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"
    elseif heroShowType == 2 then
        icon = "png/item/hero_silhouette/" .. data.cid  .. ".png"
    else 
        icon = "png/item/hero_silhouette/normalHeroSilhouette.png"
    end
     
    ShowToolTip(MainWindow, btn, icon, data.name, heroInfo ,nil,nil,nil,key)
end


RandomMagicArr = {}
function InitAllData()

    AllEquip = {}
    AllMagic = {}
    AllEquip2Y = {}
    AllEquip2P = {}
    AllEquip2B = {}
    AllEquip2G = {}

    AllCardY = {}
    AllCardP = {}
    AllCardB = {}
    AllCardG = {}
    AllCardR = {}


    AllEquipUI = {}
    AllMagicUI = {}
    AllEquip2YUI = {}
    AllEquip2PUI = {}
    AllEquip2BUI = {}
    AllEquip2GUI = {}

    AllCardYUI = {}
    AllCardPUI = {}
    AllCardBUI = {}
    AllCardGUI = {}
    AllCardRUI = {}

    AllSilhouetteY = {}
    AllSilhouetteP = {}
    AllSilhouetteB = {}
    AllSilhouetteG = {}
    AllSilhouetteR = {}

    --装备和宝物页 基础数据
    -- local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("item_base")
    -- local itemAllKey = json4lua_decode(jsonStr)

    -- local baseData = nil
    -- local len = #itemAllKey
    -- for i=1, len do
    --     -- baseData = GetDataCenterInfoTool("item_base", itemAllKey[i])
    --     baseData = {}
    --     baseData.id = itemAllKey[i]
    --     baseData.type = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&type")
    --     baseData.color = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&color")
    --     baseData.name = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&name")
    --     baseData.sortId = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&sortId")
    --     --装备
    --     if (baseData.type == kItemTypeEquip) then
    --         table.insert(AllEquip, baseData)
    --     --灵符
    --     elseif (baseData.type == kItemTypeMagic) then
    --         table.insert(AllMagic, baseData)

    --         if (baseData.color >= 3) then
    --             table.insert(RandomMagicArr, baseData)
    --         end

    --     --宝物
    --     elseif (baseData.type == kItemTypeEquip2) then

    --         --绿色宝物
    --         if (baseData.color == 1) and itemAllKey[i] ~= "9001" and itemAllKey[i] ~= "9004" then
    --             table.insert(AllEquip2G, baseData)

    --         --蓝色宝物
    --         elseif (baseData.color == 2) and itemAllKey[i] ~= "9002" and itemAllKey[i] ~= "9004" then
    --             table.insert(AllEquip2B, baseData)

    --         --紫色宝物
    --         elseif (baseData.color == 3) and itemAllKey[i] ~= "9003" and itemAllKey[i] ~= "9004" then
    --             table.insert(AllEquip2P, baseData)

    --         --橙色宝物
    --         elseif (baseData.color == 4) then
    --             table.insert(AllEquip2Y, baseData)

    --         end
    --     end
    -- end

    local baseData = nil
    --武侠页 基础数据
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("card_cid_2_id")
    local cardAllKey = json4lua_decode(jsonStr)
    len = #cardAllKey
    local CurHeroStarLevelJson = DataCenterGetUserArchiveObjectString( "global_setting&&maxCardStarLevelInServer")
    local CurHeroStarLevel
    if CurHeroStarLevelJson == nil then
        CurHeroStarLevel = 5
    else
        CurHeroStarLevel = json4lua_decode(CurHeroStarLevelJson)
        CurHeroStarLevel = CurHeroStarLevel.value
    end
    
    local HaveCardAddOn = false
    AddErtraRoleResIDFilter()
    if __IsAssetsCompactModeEnabled() == false or RoleResIDFilterExcludeList[o] == true or DataCenterGetResAddonDownloadState(kResourceAddonTypeRole) == true then
        HaveCardAddOn = true
    end
    
    for i=1, len do
        local bookShowFlag = GetDataCenterInfoTool("card_cid_2_id", cardAllKey[i] .. "&&bookShow")
        if (bookShowFlag == 1) then
            local cardId
            if HaveCardAddOn == false then
                cardId = GetDataCenterInfoTool("card_cid_2_id", cardAllKey[i] .. "&&cardId&&0")
                XCLOG("cardsId : AAA")
            else
                XCLOG("cardsId : BBB")
                local cards = GetDataCenterInfoTool("card_cid_2_id", cardAllKey[i] .. "&&cardId")
                cardId = cards[#cards]
                if #cards > CurHeroStarLevel then
                    XCLOG("cardsId : CCC")
                    cardId = cards[CurHeroStarLevel]
                end
            end
            
            XCLOG("cardsId : " .. tostring(cardId))
            XCLOG("cards : " .. json4lua_encode(cards))
            -- baseData = GetDataCenterInfoTool("card_base", cardId)
            baseData = {}
            baseData.elementAttr = GetDataCenterInfoTool("card_base", cardId.."&&elementAttr")
            baseData.maxStarLevel = GetDataCenterInfoTool("card_base", cardId.."&&maxStarLevel")
            baseData.talent = GetDataCenterInfoTool("card_base", cardId.."&&talent")
            baseData.resID = GetDataCenterInfoTool("card_base", cardId.."&&resID")
            baseData.HeroShowType = GetDataCenterInfoTool("card_base", cardId.."&&HeroShowType")
            baseData.name = GetDataCenterInfoTool("card_base", cardId.."&&name")
            baseData.cid = GetDataCenterInfoTool("card_base", cardId.."&&cid")
            baseData.sortId = GetDataCenterInfoTool("card_base", cardId.."&&sortId")
            baseData.id = tonumber(cardId)

            --绿色武侠
            if (baseData.talent <= 10) then
                table.insert(AllCardG, baseData)

            --蓝色武侠
            elseif (baseData.talent < 13) then
                table.insert(AllCardB, baseData)

            --紫色武侠
            elseif (baseData.talent < 15) then
                table.insert(AllCardP, baseData)

            --橙色武侠
            elseif (baseData.talent < 16) then
                table.insert(AllCardY, baseData)

            --红色武侠
            else
                XCLOG("insert Red card ... baseData:" .. json4lua_encode(baseData))
                table.insert(AllCardR, baseData)
            end
        end
    end

    -- --添加剪影
    -- XCLOG("--添加剪影--1")
    -- --local jsonStr2 = DataCenterGetUserArchiveObjectString("card_silhouette")
    -- local jsonStr2 = DataCenterGetUserArchiveObjectMemberKeys("card_silhouette")
    -- XCLOG("jsonStr2:"..jsonStr2)
    -- XCLOG("--添加剪影--2")
    -- local cardAllKey2 = json4lua_decode(jsonStr2)
    -- XCLOG("--添加剪影--3")
    -- len = #cardAllKey2
    -- XCLOG("--添加剪影--4")
    -- for i=1,len do
    --     local bookShowFlag = GetDataCenterInfoTool("card_silhouette",cardAllKey2[i] .. "&&bookShow")
    --     if (bookShowFlag == 1) then
    --         baseData = GetDataCenterInfoTool("card_silhouette",cardAllKey2[i])
    --         --绿色武侠
    --         if (baseData.talent <= 10) then
    --             table.insert(AllSilhouetteG , baseData)

    --         --蓝色武侠
    --         elseif (baseData.talent < 13) then
    --             table.insert(AllSilhouetteB , baseData)

    --         --紫色武侠
    --         elseif (baseData.talent < 15) then
    --             table.insert(AllSilhouetteP , baseData)
                
    --         --橙色武侠
    --         elseif (baseData.talent < 16) then
    --             table.insert(AllSilhouetteY, baseData)

    --         --红色武侠
    --         else
    --             table.insert(AllSilhouette, baseData)
    --         end
    --     end
    -- end
    -- XCLOG("--添加剪影--5") 
end

function InitEquipmentView()
    --装备和宝物页 基础数据
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("item_equipment")
    local itemAllKey = json4lua_decode(jsonStr)

    local baseData = nil
    local len = #itemAllKey
    for i=1, len do
        -- baseData = GetDataCenterInfoTool("item_base", itemAllKey[i])
        baseData = {}
        baseData.id = itemAllKey[i]
        baseData.type = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&type")
        baseData.color = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&color")
        baseData.name = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&name")
        baseData.sortId = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&sortId")
        --装备

        table.insert(AllEquip, baseData)

    end
    jsonStr = DataCenterGetUserArchiveObjectMemberKeys("item_magic")
    itemAllKey = json4lua_decode(jsonStr)
    baseData = nil
    local len = #itemAllKey
    for i=1, len do
        baseData = {}
        baseData.id = itemAllKey[i]
        baseData.type = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&type")
        baseData.color = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&color")
        baseData.name = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&name")
        baseData.sortId = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&sortId")

        table.insert(AllMagic, baseData)
        if (baseData.color >= 3) then
            table.insert(RandomMagicArr, baseData)
        end        
    end


    
end

function InitEquipment2View()
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("item_equipment2")
    local itemAllKey = json4lua_decode(jsonStr)
    local baseData = nil
    local len = #itemAllKey
    for i=1, len do
        baseData = {}
        baseData.id = itemAllKey[i]
        baseData.type = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&type")
        baseData.color = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&color")
        baseData.name = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&name")
        baseData.sortId = GetDataCenterInfoTool("item_base", itemAllKey[i].."&&sortId")

        --绿色宝物
        if (baseData.color == 1) and itemAllKey[i] ~= "9001" and itemAllKey[i] ~= "9004" then
            table.insert(AllEquip2G, baseData)

        --蓝色宝物
        elseif (baseData.color == 2) and itemAllKey[i] ~= "9002" and itemAllKey[i] ~= "9004" then
            table.insert(AllEquip2B, baseData)

        --紫色宝物
        elseif (baseData.color == 3) and itemAllKey[i] ~= "9003" and itemAllKey[i] ~= "9004" then
            table.insert(AllEquip2P, baseData)

        --橙色宝物
        elseif (baseData.color == 4) then
            table.insert(AllEquip2Y, baseData)
        end
    end
end


--onload时调用  初始化window
function InitAllView()
    initHeroView()
end


--初始化武侠view
function initHeroView()
    local HeroItemWidth    = 105
    local HeroItemHeight   = 105
    local GapX             = 5
    local GapY             = 15

    local HeroListRowY     = 0
    local HeroIndex        = 0
    local HeroItemOffsetX  = 0
    local HeroItemOffsetY  = 60

    if #AllCardR > 0 or #AllSilhouetteR > 0 then
        --红色武侠
        AddImageView(HeroListView, "icon1", 0, 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_r.png")
        AddLabelView( HeroListView, "icon1Label", 0, 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false,  GetMultiLang("ml_BookWindow&&redCard") )
        HeroProgressLabelR = AddLabelView( HeroListView, "HeroProgressLabelY", 375, 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )
    end

    table.sort(AllCardR, SortArrBySortId)
    local arr = AllCardR --ChangeArrData(data)
    local len = #arr
    local i = 1
    local j = 1
    if len > 0 then
        HeroListRowY = HeroListRowY + HeroItemOffsetY
        for i=1, len do
            AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, arr[i].id, arr[i], AllCardRUI)
            HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
            j = j + 1
            if (j > 5) then
                HeroItemOffsetX = 0
                HeroListRowY = HeroListRowY + HeroItemHeight + GapY
                j = 1
                -- i = i + 1
            end
        end
    end
    table.sort(AllSilhouetteR , SortArrById)
    -- arr = AllSilhouetteR
    -- len = #arr
    -- if #AllCardR > 0 then
    --     if len == 0 and j ~= 1 then
    --         HeroItemOffsetX = 0
    --         HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --         j = 1
    --     end
    --     for i=1,len do
    --         AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , arr[i])
    --         HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
    --         j = j + 1
    --         if (j > 5 or i == len) then
    --             HeroItemOffsetX = 0
    --             HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --             j = 1
    --             i = i + 1
    --         end
    --     end
    -- end
    if j ~= 1 then
        HeroItemOffsetX = 0
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        j = 1
    end
    --橙色武侠
    AddImageView(HeroListView, "icon1", 0, HeroListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_y.png")
    AddLabelView( HeroListView, "icon1Label", 0, HeroListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false,  GetMultiLang("ml_BookWindow&&orangeCard") )
    HeroProgressLabelY = AddLabelView( HeroListView, "HeroProgressLabelY", 375, HeroListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )

    HeroListRowY = HeroListRowY + HeroItemOffsetY
    table.sort(AllCardY, SortArrBySortId)
    arr = AllCardY --ChangeArrData(data)
    i = 1
    j = 1
    local len = #arr
    for i=1, len do
        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, arr[i].id, arr[i], AllCardYUI)
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        j = j + 1
        if (j > 5) then
            HeroItemOffsetX = 0
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY
            j = 1
            i = i + 1
        end
    end

    -- XCLOG("--橙色剪影")
    -- --橙色剪影
    -- table.sort(AllSilhouetteY , SortArrById)
    -- arr = AllSilhouetteY
    -- len = #arr
    -- if len == 0 and j ~= 1 then
    --     HeroItemOffsetX = 0
    --     HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --     j = 1
    -- end
    -- for i=1,len do
    --     AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , arr[i])
    --     HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
    --     j = j + 1
    --     if (j > 5 or i == len) then
    --         HeroItemOffsetX = 0
    --         HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --         j = 1
    --         i = i + 1
    --     end
    -- end
    if j ~= 1 then
        HeroItemOffsetX = 0
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        j = 1
    end

    --紫色武侠
    AddImageView(HeroListView, "icon1", 0, HeroListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_p.png")
    AddLabelView( HeroListView, "icon1Label", 0, HeroListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&purpleCard") )
    HeroProgressLabelP = AddLabelView( HeroListView, "HeroProgressLabelP", 375, HeroListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )
    -- HeroListRowY = HeroListRowY + 60
    HeroListRowY = HeroListRowY + HeroItemOffsetY
    table.sort(AllCardP, SortArrBySortId)
    arr = AllCardP --ChangeArrData(data)
    i = 1
    j = 1
    local len = #arr
    for i=1, len do
        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, arr[i].id, arr[i], AllCardPUI)
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        j = j + 1
        if (j > 5) then
            HeroItemOffsetX = 0
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY
            j = 1
            i = i + 1
        end
    end
    if j ~= 1 then
        HeroItemOffsetX = 0
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        j = 1
    end
    -- --紫色剪影
    -- table.sort(AllSilhouetteP , SortArrById)
    -- arr = AllSilhouetteP
    -- len = #arr
    -- if len == 0 and j ~= 1 then
    --     HeroItemOffsetX = 0
    --     HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --     j = 1
    -- end
    -- for i=1,len do
    --     AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , arr[i])
    --     HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
    --     j = j + 1
    --     if (j > 5 or i == len) then
    --         HeroItemOffsetX = 0
    --         HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --         j = 1
    --         i = i + 1
    --     end
    -- end

    --蓝色武侠
    AddImageView(HeroListView, "icon1", 0, HeroListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_b.png")
    AddLabelView( HeroListView, "icon1Label", 0, HeroListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&blueCard") )
    HeroProgressLabelB = AddLabelView( HeroListView, "HeroProgressLabelB", 375, HeroListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )
    HeroListRowY = HeroListRowY + 60
    table.sort(AllCardB, SortArrBySortId)
    arr = AllCardB --ChangeArrData(data)
    i = 1
    j = 1
    local len = #arr
    for i=1, len do
        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, arr[i].id, arr[i], AllCardBUI)
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
        j = j + 1
        if (j > 5) then
            HeroItemOffsetX = 0
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY
            j = 1
            i = i + 1
        end
    end
    if j ~= 1 then
        HeroItemOffsetX = 0
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        j = 1
    end

    -- --蓝色剪影
    -- table.sort(AllSilhouetteB , SortArrById)
    -- arr = AllSilhouetteB
    -- len = #arr
    -- if len == 0 and j ~= 1 then
    --     HeroItemOffsetX = 0
    --     HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --     j = 1
    -- end
    -- for i=1,len do
    --     AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , arr[i])
    --     HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
    --     j = j + 1
    --     if (j > 5 or i == len) then
    --         HeroItemOffsetX = 0
    --         HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --         j = 1
    --         i = i + 1
    --     end
    -- end


    --绿色武侠页
    AddImageView(HeroListView, "icon1", 0, HeroListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_g.png")
    AddLabelView( HeroListView, "icon1Label", 0, HeroListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&greenCard") )
    HeroProgressLabelG = AddLabelView( HeroListView, "HeroProgressLabelG", 375, HeroListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )
    HeroListRowY = HeroListRowY + 60
    table.sort(AllCardG, SortArrBySortId)
    local arr = AllCardG --ChangeArrData(data)
    local i = 1
    local j = 1
    local len = #arr
    for i=1, len do
        AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, arr[i].id, arr[i], AllCardGUI)
        HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX

        j = j + 1

        if (j > 5) then
            HeroItemOffsetX = 0
            HeroListRowY = HeroListRowY + HeroItemHeight + GapY

            j = 1
            i = i + 1
        end
    end
    if j ~= 1 then
        HeroItemOffsetX = 0
        HeroListRowY = HeroListRowY + HeroItemHeight + GapY
        j = 1
    end

    --绿色剪影
    -- table.sort(AllSilhouetteG , SortArrById)
    -- arr = AllSilhouetteG
    -- len = #arr
    -- for i=1,len do
    --     AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , arr[i])
    --     j = j + 1
    --     HeroItemOffsetX = HeroItemOffsetX + HeroItemWidth + GapX
    --     if (j > 5 or i == len) then
    --         HeroItemOffsetX = 0
    --         HeroListRowY = HeroListRowY + HeroItemHeight + GapY
    --         j = 1
    --         i = i + 1
    --     end
    -- end
    HeroListView:setSize(HeroListView:getWidth(), HeroListView:getHeight())
end

--剪影
function AddSilhouette( HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight , data)
    local baseview = AddView( HeroListView, "itembaseview", HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight + 15, false, false )
    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)
    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl)
    local ImageUrl = "png/ui/silhouette/"..data.resourceId..".png"
    local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl)
    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl)

    if (IsYNPlatformChannel() == false) then
        local nameStr = "???"
        if data.name ~= "" and data.name ~= nil then
            nameStr = data.name
        end
        AddLabelView( baseview, "name", 0, HeroItemHeight-29, HeroItemWidth, 52, AlignCenter,"Default-20", 20, FONT_COLOR_WHITE, false, nameStr)
    end
    
end

--添加一个武侠
function AddOneHero(HeroListRowY,HeroItemOffsetX,HeroItemWidth,HeroItemHeight, key, data, UIData)

    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"
    local levelInfo = nil

    local baseview = AddView( HeroListView, "itembaseview", HeroItemOffsetX, HeroListRowY, HeroItemWidth, HeroItemHeight + 15, false, false )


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

    local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)

    local herobg = AddImageView(baseview, "bg", 1, 2, 100, 100, false, false, false, heroBgUrl)

    local ImageUrl = ""
    if (data.resID ~= nil and data.resID ~= "") then
        local heroShowType = data.HeroShowType
        --XCLOG("heroShowType..."..heroShowType)
        if heroShowType == 1 or heroShowType == nil then
            ImageUrl = "png/role/" .. (data.resID) .. "/portrait/" .. "3.png"
        elseif heroShowType == 2 then
            ImageUrl = "png/item/hero_silhouette/" .. data.cid  .. ".png"
        else 
            ImageUrl = "png/item/hero_silhouette/normalHeroSilhouette.png"
        end
        XCLOG("ok in AddOneHero ... ImageUrl:" .. tostring(ImageUrl))
        local heroicon = AddImageView(baseview, "icon", 4, 4, HeroItemWidth - 9, HeroItemHeight -9, false, false, false, ImageUrl)
    end

    local heroframe = AddImageView(baseview, "frame", 0, 0, HeroItemWidth, HeroItemHeight, false, false, false, heroFrameUrl)
    local elementIcon = AddImageView(baseview, "icon",3, 3,  19, 19, false, false, false, "png/ui/icons/element_" .. dataType .. ".png")

    --根据渠道判断是否显示武侠名字，已解决名字覆盖问题
    if IsYNPlatformChannel() == false then
        AddLabelView( baseview, "name", 0, HeroItemHeight-29, HeroItemWidth, 52, AlignCenter,"Default-20", 20, FONT_COLOR_WHITE, false, data.name)
    end

    local lightBtn = AddButtonView( baseview, key, 0, 0, HeroItemWidth, HeroItemHeight, "OnHeroItemClicked", "", 10, ffffff, false)
    lightBtn:setDefaultClick(false)
    lightBtn:setEnable(false)

    local darkBtn = AddButtonView( baseview, key, 0, 0, HeroItemWidth, HeroItemHeight, "OnDarkHeroItemClicked",nil ,nil, nil, nil, nil, nil, nil, 1)
    darkBtn:setDefaultClick(false)

    baseview:enableBrightnessDecay(0.4)

    UIData[tostring(data.cid)] = {}
    UIData[tostring(data.cid)].baseview = baseview
    UIData[tostring(data.cid)].lightBtn = lightBtn
    UIData[tostring(data.cid)].darkBtn = darkBtn

end





--初始化 装备view
function InitEquipView()

    AddImageView(EquipListView, "icon1", 0, 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_p.png")
    AddLabelView( EquipListView, "icon1Label", 0, 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&equip") )
    EquipProgressLabel = AddLabelView( EquipListView, "EquipProgressLabel", 375, 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )


    local ItemWidth     = 85
    local ItemHeight    = 85
    local GapX          = 20
    local GapY          = 20


    local ListRowY      = 10
    local Index         = 0
    local ItemOffsetX   = 20
    local ItemOffsetY   = 60



    ListRowY = ListRowY + ItemOffsetY

    table.sort(AllEquip, SortArrBySortId)
    local arr = AllEquip --ChangeArrData(data)


    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneEquip(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllEquipUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end



    -- 附灵
    if (j ~= 1) then
        ItemOffsetX = 20
        ListRowY = ListRowY + ItemHeight + GapY

        j = 1
        i = i + 1
    end



    AddImageView(EquipListView, "icon1", 0, ListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_p.png")
    AddLabelView( EquipListView, "icon1Label", 0, ListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&magicSuit") )
    MagicProgressLabel = AddLabelView( EquipListView, "MagicProgressLabel", 375, ListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )


    ListRowY = ListRowY + 60


    table.sort(AllMagic, SortArrBySortId)
    local arr = AllMagic --ChangeArrData(data)


    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneMagic(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllMagicUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end

    EquipListView:setSize(EquipListView:getWidth(), EquipListView:getHeight())

end

--添加一个装备
function AddOneEquip( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, UIData)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"

    if data == nil then
        return
    end


    local baseview = AddView( EquipListView, "itembaseview"..key,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    local itemImg = AddImageView(baseview, "item", 7, 7,  72,  72, false, false, false, GetItemImageByID(data.id))
    if IsYNPlatformChannel() == false then
        local nameLable = AddLabelView(baseview, "equipName", 0, ItemHeight-15, ItemWidth, 22, AlignCenter, "Default-18", 18, LevelFontColor, false, data.name)
    end

    UIData[tostring(data.id)] = {}
    UIData[tostring(data.id)].baseview = baseview

    baseview:enableBrightnessDecay(0.4)
    -- baseview:setEnable(false)

    local btn = AddButtonView( baseview, data.id, 0, 0, ItemWidth, ItemHeight, "OnItemTipShow",nil ,nil, nil, nil, nil, nil, nil, 1)
    btn:setDefaultClick(false)
end


--点击装备 显示tip
function OnItemTipShow(btn)

    local key = tostring( btn:getTag() )
    local data = GetDataCenterInfoTool("item_base", key)

    ShowToolTip(MainWindow, btn, GetItemImageByID(data.id), data.name, data.desc1 ,nil,nil,nil, key)

end


--添加一个灵符
function AddOneMagic( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, UIData)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"

    if data == nil then
        return
    end


    local baseview = AddView( EquipListView, "itembaseview"..key,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight+10, false, false )
    local bg = AddImageView(baseview, "bg", 1, 2,  ItemWidth,  ItemHeight, false, false, false, "png/ui/generalBackground/equip_item_bg.png")
    local itemImg = AddImageView(baseview, "item", 7, 7,  72,  72, false, false, false, GetItemImageByID(data.id))

    if IsYNPlatformChannel() == false then
        local nameLable = AddLabelView(baseview, "equipName", 0, ItemHeight-15, ItemWidth, 22, AlignCenter, "Default-18", 18, LevelFontColor, false, data.name)
    end

    baseview:enableBrightnessDecay(0.4)
    -- baseview:setEnable(false)

    local btn = AddButtonView( baseview, data.id, 0, 0, ItemWidth, ItemHeight, "OnMagicItemClick",nil ,nil, nil, nil, nil, nil, nil, 1)
    -- local btn = AddButtonView( baseview, data.id, 0, 0, ItemWidth, ItemHeight, "OnItemTipShow",nil ,nil, nil, nil, nil, nil, nil, 1)
    btn:setDefaultClick(false)

    UIData[tostring(data.id)] = {}
    UIData[tostring(data.id)].baseview = baseview
end

--排序
function SortArrBySortId(a, b)
    return a.sortId < b.sortId
end

--排序
function SortArrById( a , b )
    return a.id < b.id
end


--点击灵符时 显示灵符展示界面
function OnMagicItemClick( btn )
    local key = nil
    if (btn ~= nil) then
        key = tostring( btn:getTag() )
     else
        key = tostring( CurShowMagicId )
    end

    XCLOG("OnMagicItemClick key : " .. tostring(key))

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_MAGIC_TIP, bis, "MagicTipWindow", true)

end



--初始化宝物view
function InitEquip2View()


    -- 橙色宝物
    AddImageView(Equip2ListView, "icon1", 0, 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_y.png")
    AddLabelView( Equip2ListView, "icon1Label", 0, 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&yellowEquip2") )
    Equip2ProgressLabelY = AddLabelView( Equip2ListView, "Equip2ProgressLabelY", 375, 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )


    local ItemWidth     = 85
    local ItemHeight    = 85
    local GapX          = 20
    local GapY          = 20


    local ListRowY      = 10
    local Index         = 0
    local ItemOffsetX   = 20
    local ItemOffsetY   = 60



    ListRowY = ListRowY + ItemOffsetY

    table.sort(AllEquip2Y, SortArrBySortId)
    local arr = AllEquip2Y --ChangeArrData(data)


    local i = 1
    local j = 1
    local len = #arr

    for k=1, len do

        AddOneEquip2(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllEquip2YUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end



    -- 紫色宝物
    if (j ~= 1) then
        ItemOffsetX = 20
        ListRowY = ListRowY + ItemHeight + GapY

        j = 1
        i = i + 1
    end



    AddImageView(Equip2ListView, "icon1", 0, ListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_p.png")
    AddLabelView( Equip2ListView, "icon1Label", 0, ListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&purpleEquip2") )
    Equip2ProgressLabelP = AddLabelView( Equip2ListView, "Equip2ProgressLabelP", 375, ListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )


    ListRowY = ListRowY + 60


    table.sort(AllEquip2P, SortArrBySortId)
    local arr = AllEquip2P --ChangeArrData(data)
    len = #arr

    for k=1, len do

        AddOneEquip2(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllEquip2PUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end



    -- 蓝色宝物
    if (j ~= 1) then
        ItemOffsetX = 20
        ListRowY = ListRowY + ItemHeight + GapY

        j = 1
        i = i + 1
    end



    AddImageView(Equip2ListView, "icon1", 0, ListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_b.png")
    AddLabelView( Equip2ListView, "icon1Label", 0, ListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&blueEquip2") )
    Equip2ProgressLabelB = AddLabelView( Equip2ListView, "Equip2ProgressLabelB", 375, ListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )


    ListRowY = ListRowY + 60


    table.sort(AllEquip2B, SortArrBySortId)
    local arr = AllEquip2B --ChangeArrData(data)


    local len = #arr

    for k=1, len do

        AddOneEquip2(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllEquip2BUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

            if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end


    -- 绿色宝物
    if (j ~= 1) then
        ItemOffsetX = 20
        ListRowY = ListRowY + ItemHeight + GapY

        j = 1
        i = i + 1
    end



    AddImageView(Equip2ListView, "icon1", 0, ListRowY + 5, 165, 52, false, false, false, "png/ui/windows/BookWindow/arrow_g.png")
    AddLabelView( Equip2ListView, "icon1Label", 0, ListRowY + 5, 145, 52, AlignCenter,"Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_BookWindow&&greenEquip2") )
    Equip2ProgressLabelG = AddLabelView( Equip2ListView, "Equip2ProgressLabelG", 375, ListRowY + 5, 145, 52, AlignRight,"Default-22", 22, FONT_COLOR_WHITE, false, "0/0" )

    ListRowY = ListRowY + 60


    table.sort(AllEquip2G, SortArrBySortId)
    local arr = AllEquip2G --ChangeArrData(data)


    local len = #arr

    for k=1, len do

        AddOneEquip2(ListRowY,ItemOffsetX,ItemWidth,ItemHeight, arr[k].id, i..j, arr[k], AllEquip2GUI)
        ItemOffsetX = ItemOffsetX + ItemWidth + GapX

        j = j + 1

        if (j > 5) then
            ItemOffsetX = 20
            ListRowY = ListRowY + ItemHeight + GapY

            j = 1
            i = i + 1
        end


    end

    Equip2ListView:setSize(Equip2ListView:getWidth(), Equip2ListView:getHeight())


end


--添加一个宝物
function AddOneEquip2( ListRowY, ItemOffsetX, ItemWidth, ItemHeight, key, tag, data, UIData)

    local AlignCenter = 2
    local LevelFontType = "Default-20"
    local LevelCostFontSize = 20
    local LevelFontColor = "ffffffff"

    if data == nil then
        return
    end


    local baseview = AddView( Equip2ListView, "itembaseview"..key,  ItemOffsetX,  ListRowY,  ItemWidth,  ItemHeight, false, false )

    local itemImg = AddImageView(baseview, "item", 0, 0,  77,  77, false, false, false, GetItemImageByID(data.id))
    if IsYNPlatformChannel() == false then
        local nameLable = AddLabelView(baseview, "equipName", 0, ItemHeight-20, ItemWidth, 22, AlignCenter, "Default-18", 18, LevelFontColor, false, data.name)
    end

    UIData[tostring(data.id)] = {}
    UIData[tostring(data.id)].baseview = baseview

    baseview:enableBrightnessDecay(0.4)
    -- baseview:setEnable(false)

    local btn = AddButtonView( baseview, data.id, 0, 0, ItemWidth, ItemHeight, "OnItemTipShow",nil ,nil, nil, nil, nil, nil, nil, 1)
    btn:setDefaultClick(false)
end




--点击上方武侠按钮
function ShowHeroView()
    ShowTitleImg(1)
end
LoadItemData = false
LoadItemData2 = false
LoadEquipView = false
--点击上方装备按钮
function ShowEquipView()
    if LoadEquipView == false then
        LoadEquipView = true
        ShowWait(LoadALLequipView, MainWindow)
    else
        InitEquipmentData()
        RefreshTopProgressView(ViewCurProgress[2], ViewTotalPrpgress[2])
    end
    ShowTitleImg(2)
end
function LoadALLequipView()
    InitEquipmentView()
    InitEquipView()
    InitEquipmentData()
    RefreshTopProgressView(ViewCurProgress[2], ViewTotalPrpgress[2])
end

LoadEquip2View = false
--点击上方宝物按钮
function ShowEquip2View()
    if LoadEquip2View == false then
        LoadEquip2View = true
        ShowWait(LoadALlEquip2View, MainWindow)
    else
        InitEquipment2Data()
        RefreshTopProgressView(ViewCurProgress[3], ViewTotalPrpgress[3])
    end
    ShowTitleImg(3)
end

function LoadALlEquip2View()
    InitEquipment2View()
    InitEquip2View()
    InitEquipment2Data()
    RefreshTopProgressView(ViewCurProgress[3], ViewTotalPrpgress[3])
end

--显示上方选中状态
function ShowTitleImg(index)

    local len = #TitleImgs
    for i=1, len do
        if (i == index) then
            TitleImgs[i]:setHide(false)
            TagViews[i]:setHide(false)

            
        else
            TitleImgs[i]:setHide(true)
            TagViews[i]:setHide(true)
        end

    end
    

end


--刷新上方总进度
function RefreshTopProgressView(curNum, totalNum)

    local w = curNum / totalNum * BarTotalLen
    ProgressBar:setSize(w, BarHeight)
    ProgressLabel:setText(GetMultiLang("ml_BookWindow&&completion") .. curNum .. "/" .. totalNum)
end

CurShowMagicId = nil
--跳转灵符展示
function ShowMagicStart(  )
    ShowTitleImg(2)
    EquipListView:scrollToBottom()

    local len = #RandomMagicArr
    local randomIndex = math.random(1, len)
    local data = RandomMagicArr[randomIndex]

    CurShowMagicId = data.id
    OnMagicItemClick()
end


--返回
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

































