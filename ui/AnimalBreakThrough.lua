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
LimetLevel = 0
NextLimitLevel = 0
BreakLevel = 0
FailCount = 0
CleverAnimalLevel = 0

MaterialKey = {}
MaterialKey[1] = "materials1"
MaterialKey[2] = "materials2"
MaterialKey[3] = "materials3"
MaterialKey[4] = "materials4"
MaterialKey[5] = "materials5"

FONT_TYPE                   = "Default-20"
FONT_SIZE                   = 20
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

	InitCleverAnimalData()
    InitTopAnimalView()
    RefreshAnimalAttrib()
    InitBreakNeedMaterial()
end

function onHide()

end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitXmlAllText()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    TopScrollUpBtnTable    = {}
    TopScrollUpBtnTable[1] = MainWindow_TopAnimalPanel_UpButton1
    TopScrollUpBtnTable[2] = MainWindow_TopAnimalPanel_UpButton2
    TopScrollUpBtnTable[3] = MainWindow_TopAnimalPanel_UpButton3

    CenterScrollUpBtnTable    = {}
    CenterScrollUpBtnTable[1] = MainWindow_CenterAnimalPanel_UpButton1
    CenterScrollUpBtnTable[2] = MainWindow_CenterAnimalPanel_UpButton2
    CenterScrollUpBtnTable[3] = MainWindow_CenterAnimalPanel_UpButton3
    
    LeftAnimalImg       = MainWindow_TopAnimalPanel_Animal1
    LeftAnimalName 		= MainWindow_TopAnimalPanel_label1
    RightAnimalImg      = MainWindow_TopAnimalPanel_Animal2
    RightAnimalName     = MainWindow_TopAnimalPanel_label2

    CenterPositionImage = {}
    CenterPositionImage[1] = MainWindow_CenterAnimalPanel_Position1
    CenterPositionImage[2] = MainWindow_CenterAnimalPanel_Position2
    CenterPositionImage[3] = MainWindow_CenterAnimalPanel_Position3
    CenterPositionImage[4] = MainWindow_CenterAnimalPanel_Position4
    CenterPositionImage[5] = MainWindow_CenterAnimalPanel_Position5

    LeftAttribLabel = {}
    LeftAttribLabel[1] = MainWindow_CenterAnimalPanel_LeftAttrib_label1
    LeftAttribLabel[2] = MainWindow_CenterAnimalPanel_LeftAttrib_label2
    LeftAttribLabel[3] = MainWindow_CenterAnimalPanel_LeftAttrib_label3
    LeftAttribLabel[4] = MainWindow_CenterAnimalPanel_LeftAttrib_label4
    LeftAttribLabel[5] = MainWindow_CenterAnimalPanel_LeftAttrib_label5

    RightAttribLabel = {}
    RightAttribLabel[1] = MainWindow_CenterAnimalPanel_RightAttrib_label1
    RightAttribLabel[2] = MainWindow_CenterAnimalPanel_RightAttrib_label2
    RightAttribLabel[3] = MainWindow_CenterAnimalPanel_RightAttrib_label3
    RightAttribLabel[4] = MainWindow_CenterAnimalPanel_RightAttrib_label4
    RightAttribLabel[5] = MainWindow_CenterAnimalPanel_RightAttrib_label5

    LeftLimitLevel = MainWindow_CenterAnimalPanel_LeftAttrib_limitLevel
    RightLimitLevel = MainWindow_CenterAnimalPanel_RightAttrib_limitLevel

    MaterialImg1 	= MainWindow_BottomAnimalPanel_Item1
    HasMaterialCount1 	= MainWindow_BottomAnimalPanel_Hascount1
    NeedMaterialCount1 	= MainWindow_BottomAnimalPanel_Needcount1

    MaterialImg2 	= MainWindow_BottomAnimalPanel_Item2
    HasMaterialCount2 	= MainWindow_BottomAnimalPanel_Hascount2
    NeedMaterialCount2 	= MainWindow_BottomAnimalPanel_Needcount2

    NeedAnimalLevel = MainWindow_BottomAnimalPanel_NeedLevelCount
    BreakProbability = MainWindow_BottomAnimalPanel_ProbabilityCount

    BreakThroughView = MainWindow_BottomAnimalPanel_BreakThroughView
    BreakThroughLabel = MainWindow_BottomAnimalPanel_BreakThroughView_BreakThroughLabel
    BreakThroughBtn   = MainWindow_BottomAnimalPanel_BreakThroughView_BreakThroughButton

    SilverCount = MainWindow_BottomAnimalPanel_SilverCount
    thisGroup:RetainImage("png/ui/icons/zhihui.png")
    InitBottomScrollButtonTimer()
end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function InitXmlAllText()
    BreakThroughLabel:setText(GetMultiLang("ml_HeroBreakthroughWindow&&advance_button"))
    MainWindow_BottomAnimalPanel_label:setText(GetMultiLang("ml_LingShouWindow&&upLevelMaterial"))
    MainWindow_BottomAnimalPanel_NeedLevel:setText(GetMultiLang("ml_LingShouWindow&&needLevel"))
    MainWindow_BottomAnimalPanel_Probability:setText(GetMultiLang("ml_LingShouWindow&&probability"))
end

function onEvent(msgid, is)
    if msgid == EVENT_SEND_CLEVER_ANIMAL_ID then
        TargetId = is:readUTF8()
        XCLOG("TargetId..." .. TargetId)
    end
end

function InitBottomScrollButtonTimer()
    ButtonTimerFlag = 1
    onButtonTimerCallBack()
    if ButtonTimer == nil then
        ButtonTimer = thisGroup:StoneTimerRegisterCallBack("onButtonTimerCallBack", 0.5, true)
        StoneTimerEnableTimer(ButtonTimer)
    end
end

function onButtonTimerCallBack(ft)
    for i=1, 3 do
        if i == ButtonTimerFlag then
            TopScrollUpBtnTable[i]:setHide(false)
            CenterScrollUpBtnTable[i]:setHide(false)
        else
            TopScrollUpBtnTable[i]:setHide(true)
            CenterScrollUpBtnTable[i]:setHide(true)
        end
    end
    if ButtonTimerFlag >= 3 then
        ButtonTimerFlag = 0
    end
    ButtonTimerFlag = ButtonTimerFlag + 1
end

--初始化灵兽数据
function InitCleverAnimalData()

    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou&&" .. TargetId)
    if (json ~= nil) then
        AnimalArchiveData = json4lua_decode(json)
    end
    if (AnimalArchiveData == nil) then
        AnimalArchiveData = {}
    end
    TargetBaseData 	= GetDataCenterInfoTool("item_base", AnimalArchiveData.itemId)
    FailCount 	= AnimalArchiveData.data.failCount
    if FailCount == nil then
    	FailCount = 0
    end

    CleverAnimalLevel = GetCleverAnimalLevel(AnimalArchiveData.xp, TargetBaseData.color)
    BreakLevel 	= AnimalArchiveData.upgrade
    LimetLevel 	= GetDataCenterInfoTool("lingshou_upgrade", BreakLevel .. "&&requireLevel")
	NextLimitLevel = GetDataCenterInfoTool("lingshou_upgrade", (BreakLevel+1) .. "&&requireLevel")
end

function InitTopAnimalView()
    --local targetBaseData 	= GetDataCenterInfoTool("item_base", AnimalArchiveData.itemId)
    local ImageSrc = ITEM_TYPE_TO_RES_PATH[TargetBaseData.type] .. TargetBaseData.icon
    local animalEffectData = GetDataCenterInfoTool("item_lingshou", AnimalArchiveData.itemId .. "&&formationEffect")
	local len = #animalEffectData
	for i=1, #CenterPositionImage do
		CenterPositionImage[i]:setImage("png/ui/icons/zhihui.png")
	end
	for i=1, len do
		if (animalEffectData[i] ~= nil) then
			CenterPositionImage[animalEffectData[i][1]]:setImage("png/ui/icons/liangqi.png")
		end
	end

    thisGroup:RetainDynamicImage(ImageSrc)
    LeftAnimalImg:setImage(ImageSrc)
    RightAnimalImg:setImage(ImageSrc)
    if BreakLevel == 0 then
        LeftAnimalName:setText(TargetBaseData.name)
    else
        LeftAnimalName:setText(TargetBaseData.name .. "+" .. BreakLevel)
    end
	RightAnimalName:setText(TargetBaseData.name .. "+" .. BreakLevel+1)
end

function RefreshAnimalAttrib()
	XCLOG("RefreshAnimalAttrib : " .. tostring(AnimalArchiveData.itemId))
	ResetAttribLabel()
	local animalEffectData = GetDataCenterInfoTool("item_lingshou", AnimalArchiveData.itemId .. "&&formationEffect")
	local len = #animalEffectData
	local tmpValue = nil
    local tmpAddValue = nil
    local tmpText 	= ""
    local position = 0
    local num = 0
	for i=1, len do
		XCLOG("animalEffectData[i]........" .. i)
		if (animalEffectData[i] ~= nil) then
			XCLOG("animalEffectData[i] ~= nil")
			position = animalEffectData[i][1]
            tmpValue = animalEffectData[i][3] + animalEffectData[i][4] * BreakLevel
            tmpText = GetAttribAllInfo(animalEffectData[i][2], tmpValue)
            tmpText = position .. " " .. tmpText
            LeftAttribLabel[i]:setText(tmpText)

            tmpValue = animalEffectData[i][3] + animalEffectData[i][4] * (BreakLevel+1)
            tmpText = GetAttribAllInfo(animalEffectData[i][2], tmpValue)
            tmpText = position .. " " .. tmpText
            RightAttribLabel[i]:setText(tmpText)
        end
	end

	if LimetLevel ~= nil then
		LeftLimitLevel:setText(GetMultiLang("ml_LingShouWindow&&levelLimit") .. LimetLevel)
	end	
	RightLimitLevel:setText(GetMultiLang("ml_LingShouWindow&&levelLimit") .. NextLimitLevel)

end

function ResetAttribLabel()
	for i=1, #LeftAttribLabel do
		LeftAttribLabel[i]:setText("")
	end

	for i=1, #RightAttribLabel do
		RightAttribLabel[i]:setText("")
	end
end

BreakThroughSilver = 0
function InitBreakNeedMaterial()
	--local targetBaseData 	= GetDataCenterInfoTool("item_base", AnimalArchiveData.itemId)
	local color 			= TargetBaseData.color
	local materialData 		= GetDataCenterInfoTool("lingshou_upgrade", (BreakLevel+1) .. "&&" .. MaterialKey[color])
	local Probability 		= GetDataCenterInfoTool("lingshou_upgrade", (BreakLevel+1) .. "&&baseChance&&" .. color .. "&&value")
	local failAddProbability = GetDataCenterInfoTool("lingshou_upgrade", (BreakLevel+1) .. "&&addChance&&" .. color .. "&&value")
    local lingShouPieceId = GetDataCenterInfoTool("item_lingshou", AnimalArchiveData.itemId .. "&&pieceId")
    BreakThroughSilver = GetDataCenterInfoTool("lingshou_upgrade", (BreakLevel + 1) .. "&&silver&&" .. (color-1).."&&1")
    XCLOG("OK SHOW InitBreakNeedMaterial() " .. json4lua_encode(BreakThroughSilver))

    local playerSilver = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
	local itemIcon1 = GetItemImageByID( materialData[1][1] )
	local itemIcon2 = GetItemImageByID( lingShouPieceId )
	thisGroup:RetainDynamicImage(itemIcon1)
	thisGroup:RetainDynamicImage(itemIcon2)

	local itemCount1 = GetItemCountById(materialData[1][1])
	local itemNeedCount1 = materialData[1][2]
	MaterialImg1:setImage(itemIcon1)
	HasMaterialCount1:setText(itemCount1)
	NeedMaterialCount1:setText("/" .. itemNeedCount1)
    if itemCount1 < itemNeedCount1 then
        HasMaterialCount1:setColor(FONT_COLOR_RED)
    else
        HasMaterialCount1:setColor(FONT_COLOR_WHITE)
    end


    SilverCount:setText(BreakThroughSilver)
    if playerSilver >= BreakThroughSilver then
        SilverCount:setColor(FONT_COLOR_WHITE)
    else
        SilverCount:setColor(FONT_COLOR_RED)
    end

	local itemCount2 = GetLingShouPieceCountById(lingShouPieceId)
	local itemNeedCount2 = materialData[2][2]
	MaterialImg2:setImage(itemIcon2)
	HasMaterialCount2:setText(itemCount2)
	NeedMaterialCount2:setText("/" .. itemNeedCount2)
    if itemCount2 < itemNeedCount2 then
        HasMaterialCount2:setColor(FONT_COLOR_RED)
    else
        HasMaterialCount2:setColor(FONT_COLOR_WHITE)
    end

    XCLOG("FailCount....." .. FailCount .. "..failAddProbability.." .. failAddProbability)
	local totleProbability = (Probability+failAddProbability*FailCount)
	if totleProbability > 1 then
		totleProbability = 1
	end
	NeedAnimalLevel:setText(NextLimitLevel)
	BreakProbability:setText((totleProbability * 100) .. "%")

    XCLOG("CleverAnimalLevel...." .. CleverAnimalLevel .. "..NextLimitLevel.." .. NextLimitLevel)
    if CleverAnimalLevel < NextLimitLevel or itemCount1 < itemNeedCount1 or itemCount2 < itemNeedCount2 then
        BreakThroughView:enableBrightnessDecay(0.4)
        BreakThroughLabel:setAlpha(100)
        BreakThroughBtn:setEnable(false)
    else
        BreakThroughView:enableBrightnessDecay(1)
        BreakThroughLabel:setAlpha(255)
        BreakThroughBtn:setEnable(true)
    end
end

function GetItemCountById(ItemId)
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
    local item = nil
    if (json ~= nil) then
        item = json4lua_decode( json )
        XCLOG("GetItemCountById  json : " .. json)
    end
    local count = 0
    if (item ~= nil) then
        for key, value in pairs(item) do
            if (value.itemId == ItemId) then
                count = count + value.count
            end
        end
    end
    XCLOG("count....." .. count)
    return count
end

function GetLingShouPieceCountById(ItemId )
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_gem&&"..ItemId)
    local item = nil
    if (json ~= nil) then
        item = json4lua_decode( json )
        
    end
    local count = 0
    if (item ~= nil) then
        count = item.count
    end
    XCLOG("count....." .. count)
    return count
end

function GetCleverAnimalCountById(ItemId)
	local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou")
    local item = nil
    if (json ~= nil) then
        item = json4lua_decode( json )
        XCLOG("GetItemCountById  json : " .. json)
    end
    local count = 0
    local baseData = nil
    local animalLevel = 0
    if (item ~= nil) then
        for key, value in pairs(item) do
            if (value.itemId == ItemId) then
                baseData = GetDataCenterInfoTool("item_base", value.itemId)
                animalLevel = GetCleverAnimalLevel(value.xp, baseData.color)
                if animalLevel <= 0 then
                    count = count + 1
                end
            end
        end
    end
    XCLOG("lingshou count....." .. count)
    return count
end

function OnBreakThroughPressed()
    local playerSilver = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
    if BreakThroughSilver > playerSilver then
        ShowMessage(MainWindow, "tip", nil, GetMultiLang("ml_AllianceTipWindow&&silverNotEnough"), nil, nil, nil, nil, false)
    else
        MainWindow:setEnable(false)
        local DataTable = {}
        DataTable[1] = "Item.upgradeLingshou"
        DataTable[2] = {TargetId}
        paraTableJsonStr = json4lua_encode( DataTable )
        XCLOG( "Json For Send : " .. paraTableJsonStr )
        sendBackEndRequest(thisGroup, paraTableJsonStr, "OnBreakThroughEnd", 1)
    end
	
end

function OnBreakThroughEnd(msgid, is)
	XCLOG(" OnBreakThroughEnd ")

    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "str : " .. str )

    if (ec == 0) then
        local tmpTable = json4lua_decode(str)
        local item = tmpTable.item
        local successed = tmpTable.successed
        local archiveData = GetDataCenterInfoTool("UserArchive&&user_lingshou", TargetId)
        if successed == true then        	
			archiveData.upgrade = archiveData.upgrade + 1 	
            ShowFloatMessage(GetMultiLang("ml_LingShouWindow&&breakSuccess"), 1 )		
        else
            ShowFloatMessage(GetMultiLang("ml_LingShouWindow&&breakFaile"), 1 )
        	local data = archiveData.data
        	if archiveData.data.failcount == nil then
        		archiveData.data.failcount = 0
        	end
        	archiveData.data.failcount = archiveData.data.failcount + 1
        end

        local writeJson = json4lua_encode( archiveData )
        DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou&&" .. TargetId, writeJson)

        InitCleverAnimalData()
        RefreshAnimalAttrib()
        InitBreakNeedMaterial()
        RightAnimalName:setText(TargetBaseData.name .. "+" .. BreakLevel)
    else
        ShowErrorCodeMessage(ec)
    end

    MainWindow:setEnable(true)
end

function OnGoBackButtonPressed()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end



