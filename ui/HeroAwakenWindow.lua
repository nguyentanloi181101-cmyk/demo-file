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
LeftPartView = nil
RightPartView = nil
LeftPartPositionX = nil
RightPartPositionX = nil

FONT_TYPE = "Default-20"
FONT_SIZE = 20

StarImageSize = {{60, 55}, {60, 55}, {60, 55}, {75, 84}, {75, 84}, {75, 84}, {82, 87}, {82, 87}, {82, 87}, {82, 87}}
BigStarImageSize = {255, 255}

Starview = {{}, {}, {}, {}, {}, {}, {}, {}, {}}

CurrentAwakeHeroId = nil
CurrentHeroAwakeData = {}
CurrentSelectStarIndex = 0
CurrentSelectStarIndexString = nil
-- 当前显示觉醒详情界面
AwakeInfoViewIsHide = true

AwakeMaxLevel = 0
MaterialItemWidth = 85
MaterialItemHight = 85
MaterialItemOffX  = 10
MaterialItemOffY  = 0

AllAwakeMaterialView = {}
CurrentHeroAwakeLevel = 1
-- 一条属性在数组中占有的长度
OneAttributesArrayCount = 3

-- 当前觉醒类型
CurrentAwakeTypeLevelUp = 1
CurrentAwakeTypeUpgrade = 2
CurrentAwakeType        = 0

MaskImageSrcTable = {}
MaskImageSrcTable[1] = "png/ui/windows/HeroAwakenWindow/mask1.png"
MaskImageSrcTable[2] = "png/ui/windows/HeroAwakenWindow/mask1.png"
MaskImageSrcTable[3] = "png/ui/windows/HeroAwakenWindow/mask1.png"
MaskImageSrcTable[4] = "png/ui/windows/HeroAwakenWindow/mask2.png"
MaskImageSrcTable[5] = "png/ui/windows/HeroAwakenWindow/mask2.png"
MaskImageSrcTable[6] = "png/ui/windows/HeroAwakenWindow/mask2.png"
MaskImageSrcTable[7] = "png/ui/windows/HeroAwakenWindow/mask3.png"
MaskImageSrcTable[8] = "png/ui/windows/HeroAwakenWindow/mask3.png"
MaskImageSrcTable[9] = "png/ui/windows/HeroAwakenWindow/mask3.png"

FxNameTypeLevelUp = "UI-shengjichenggong"
FxNameTypeUpgrade = "UI_tupochengong"
FxNameTypeMiss	  = "UI-tuposhibai"
-- 120
SmallAttributePosition = 	{{0, 580}, {31 ,420}, {120 ,304}, {268 ,380}, {102 ,480}, 
							{212 ,570}, {400 ,478}, {440 ,335}, {290 ,237}}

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
	sendEvent(EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent(EVENT_SHOW_HEADER, nil, "UIMainFrame",true)
	GetHeroAwakeData()
	UpdateAwakeSatrView()
	MainWindow:setEnable(true)
end


function onHide()
	thisGroup:ReleaseAllDynamicImage()
	HideAwakeStarClick()
	HideToolTip()
end

function onLoad()
	GeneralInitialization()
	InitXmlMultiLang()
	RulePanelInfo()
end

function GeneralInitialization()
	Starview[1].baseView 	= MainWindow_RightPart_StarView1
	Starview[1].starMast 	= MainWindow_RightPart_StarView1_StarMask
	Starview[1].mask 		= MainWindow_RightPart_StarView1_StarMask_Mask
	Starview[1].FxView 		= MainWindow_RightPart_StarView1_FXView

	Starview[2].baseView 	= MainWindow_RightPart_StarView2
	Starview[2].starMast 	= MainWindow_RightPart_StarView2_StarMask
	Starview[2].mask 		= MainWindow_RightPart_StarView2_StarMask_Mask
	Starview[2].FxView 		= MainWindow_RightPart_StarView2_FXView

	Starview[3].baseView 	= MainWindow_RightPart_StarView3
	Starview[3].starMast 	= MainWindow_RightPart_StarView3_StarMask
	Starview[3].mask 		= MainWindow_RightPart_StarView3_StarMask_Mask
	Starview[3].FxView 		= MainWindow_RightPart_StarView3_FXView

	Starview[4].baseView 	= MainWindow_RightPart_StarView4
	Starview[4].starMast 	= MainWindow_RightPart_StarView4_StarMask
	Starview[4].mask 		= MainWindow_RightPart_StarView4_StarMask_Mask
	Starview[4].FxView 		= MainWindow_RightPart_StarView4_FXView

	Starview[5].baseView 	= MainWindow_RightPart_StarView5
	Starview[5].starMast 	= MainWindow_RightPart_StarView5_StarMask
	Starview[5].mask 		= MainWindow_RightPart_StarView5_StarMask_Mask
	Starview[5].FxView 		= MainWindow_RightPart_StarView5_FXView

	Starview[6].baseView 	= MainWindow_RightPart_StarView6
	Starview[6].starMast 	= MainWindow_RightPart_StarView6_StarMask
	Starview[6].mask 		= MainWindow_RightPart_StarView6_StarMask_Mask
	Starview[6].FxView 		= MainWindow_RightPart_StarView6_FXView

	Starview[7].baseView 	= MainWindow_RightPart_StarView7
	Starview[7].starMast 	= MainWindow_RightPart_StarView7_StarMask
	Starview[7].mask 		= MainWindow_RightPart_StarView7_StarMask_Mask
	Starview[7].FxView 		= MainWindow_RightPart_StarView7_FXView

	Starview[8].baseView 	= MainWindow_RightPart_StarView8
	Starview[8].starMast 	= MainWindow_RightPart_StarView8_StarMask
	Starview[8].mask 		= MainWindow_RightPart_StarView8_StarMask_Mask
	Starview[8].FxView 		= MainWindow_RightPart_StarView8_FXView

	Starview[9].baseView 	= MainWindow_RightPart_StarView9
	Starview[9].starMast 	= MainWindow_RightPart_StarView9_StarMask
	Starview[9].mask 		= MainWindow_RightPart_StarView9_StarMask_Mask
	Starview[9].FxView 		= MainWindow_RightPart_StarView9_FXView

	AwakeInfoView 		= MainWindow_AwakeInfoView
	MaterialView 		= MainWindow_AwakeInfoView_LevelUpMaterial_MaterialView
	AwakeCurrencyCount	= MainWindow_AwakeInfoView_LevelUpMaterial_CurrencyCount
	AwakeCurrencyIcon 	= MainWindow_AwakeInfoView_LevelUpMaterial_CurrencyIcon
	AwakeTag 			= MainWindow_AwakeInfoView_LevelUpMaterial_Tag
	AwakeLevelUpBtn 	= MainWindow_AwakeInfoView_LevelUpMaterial_LevelUpBtnView_LevelUpBtn
	AwakeLevelUpBtnView = MainWindow_AwakeInfoView_LevelUpMaterial_LevelUpBtnView

	Attributes 			= {}
	Attributes[1] 		= MainWindow_AwakeInfoView_AwakeStar_AttributesView_Attributes1
	Attributes[2] 		= MainWindow_AwakeInfoView_AwakeStar_AttributesView_Attributes2

	BigStarMask 		= MainWindow_AwakeInfoView_AwakeStar_StarMask
	AwakeCount 			= MainWindow_AwakeInfoView_AwakeStar_AwakeCount
	AwakeStarName   	= MainWindow_AwakeInfoView_AwakeStar_Name
	BigStarImage    	= MainWindow_AwakeInfoView_AwakeStar_Star
	BigStarMaskImage	= MainWindow_AwakeInfoView_AwakeStar_StarMask_Mask
	LevelUpProbability 	= MainWindow_AwakeInfoView_LevelUpMaterial_LevelUpProbability
	AwakeStarFXView     = MainWindow_AwakeInfoView_AwakeStar_FXView

	FXView 	= MainWindow_FXView
	FX 		= MainWindow_FXView_FX

	AttributesTips 		= MainWindow_AttributesTipsView
	TipsAttributes 		= {}
	TipsAttributes[1] 	= MainWindow_AttributesTipsView_Attributes1
	TipsAttributes[2] 	= MainWindow_AttributesTipsView_Attributes2

	CardAwakenStar 	= GetDataCenterInfoTool("card_awaken_star")
	
	for k,v in pairs(CardAwakenStar) do
		AwakeMaxLevel = AwakeMaxLevel + 1
	end
end

function onEvent(msgid, is)
	if msgid == EVENT_SEND_CARDID then
		CurrentAwakeHeroId = is:readUTF8()
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
	end
end

function InitXmlMultiLang()
	MainWindow_LeftPart_DescriptionPart_DescriptionInfo:setText(GetMultiLang("ml_HeroAwakeWindow&&HeroAwake"))
	MainWindow_LeftPart_Rule:setText(GetMultiLang("ml_AllianceBattle&&AllianceBattleRule"))
	MainWindow_RulePanelView_Title:setText(GetMultiLang("ml_HeroAwakeWindow&&HeroAwake"))
end
-- 获取武侠觉醒的数据
function GetHeroAwakeData()
	CurrentHeroAwakeData = GetDataCenterInfoTool("UserArchive&&user_card&&"..CurrentAwakeHeroId.."&&awake")
	XCLOG("OK SHOW GetHeroAwakeData() " .. json4lua_encode(CurrentHeroAwakeData))
	-- 兼容数据为空
	if CurrentHeroAwakeData == nil or CurrentHeroAwakeData.awake == nil or (CurrentHeroAwakeData.awake ~= nil and next(CurrentHeroAwakeData.awake) == nil)  then
		CurrentHeroAwakeData = {}
		CurrentHeroAwakeData.awake = {["1"]=0}
	end
end
-- 更新觉醒星星的显示
function UpdateAwakeSatrView()
	XCLOG("OK IN CurrentHeroAwakeData " .. json4lua_encode(CurrentHeroAwakeData))
	CurrentHeroAwakeLevel = 1
	for k,v in pairs(CurrentHeroAwakeData.awake) do
		CurrentHeroAwakeLevel = tonumber(k)
	end

	for i,v in ipairs(Starview) do
		if i < CurrentHeroAwakeLevel then
			UpdateOneStarStatus(i,0)
		elseif i > CurrentHeroAwakeLevel then
			UpdateOneStarStatus(i,1)
		else
			local needExp = CardAwakenStar[""..i].xpMax
			UpdateOneStarStatus(i, (1 - CurrentHeroAwakeData.awake[""..i]/needExp))
		end
	end
end

function UpdateOneStarStatus(index, value)
	if value > 1 then
		value = 1
	elseif value < 0 then
		value = 0
	end

	if value == 0 then
		Starview[index].FxView:setHide(false)
	else
		Starview[index].FxView:setHide(true)
	end
	if index == CurrentHeroAwakeLevel then
		value = 0
	end
	Starview[index].starMast:setSize(StarImageSize[index][1], StarImageSize[index][2]*value)
end

function OnGoBackButtonPressed()
	if AwakeInfoViewIsHide == true then
		sendEvent(EVENT_SHOW_LAST_WINDOW, nil , "UIMainView")
	else
		HideAwakeStarClick()
	end
end
-- 点击某一个星星，已经觉醒的和正在觉醒的现实详情，否则显示tips
function OnSelectAwakeStarClick(self)
	XCLOG("OK SHOW OnSelectAwakeStarClick ")
	CurrentSelectStarIndexString = self:getTag()
	CurrentSelectStarIndex = tonumber(CurrentSelectStarIndexString)
	if CurrentSelectStarIndex > CurrentHeroAwakeLevel then
		ShowOnClickTips()
		return
	else
		UpdateAwakeMaterialData()
		AwakeInfoView:setHide(false)
		AwakeInfoViewIsHide = false
	end
end

function HideAwakeStarClick()
	AwakeInfoViewIsHide = true
	AwakeInfoView:setHide(true)
	BigStarMask:setSize(BigStarImageSize[1], BigStarImageSize[2])
end
-- 显示觉醒材料
OldAwakeContAmount = 0
OldMaxAwakeContAmount = 0
LackItemId = 0
function UpdateAwakeMaterialData(NeedRefAwakeCount)
	local currentStarData 	= CardAwakenStar[CurrentSelectStarIndexString]
	local materialData 		= {}
	local heroAwakeCount 	= CurrentHeroAwakeData.awake[CurrentSelectStarIndexString]
	local pieceCount 		= currentStarData.singlePiece
	local cardId 			= GetDataCenterInfoTool("UserArchive&&user_card&&"..CurrentAwakeHeroId.."&&cardId")
	local cid 				= GetDataCenterInfoTool("card_base&&"..cardId.."&&cid")
	local pieceId 			= GetDataCenterInfoTool("card_base&&"..cardId.."&&breakPieceId")
	local levelUpProbability= ""
	local currencyCount		= 0
	local currencyImage     = ""
	local currencyTextColor = FONT_COLOR_TOOTH_WHITE
	local awakeTag 			= ""
	local awakeBtnText 		= ""
	LackItemId 				= 0

	if heroAwakeCount == nil then
		heroAwakeCount = 0
	end
	OldAwakeContAmount = heroAwakeCount
	OldMaxAwakeContAmount = currentStarData.xpMax
	ShowAwakeLevelUpBtn()

	if  heroAwakeCount < currentStarData.xpMax then
		if CurrentSelectStarIndex < CurrentHeroAwakeLevel then
			heroAwakeCount = currentStarData.xpMax
			levelUpProbability = GetMultiLang2("ml_GeneralLang&&Probability", 1, 100)
			HideAwakeLevelUpBtn()
			LackItemId = 999
			AwakeStarFXView:setHide(false)

			for i,v in ipairs(Attributes) do
				v:setColor(FONT_COLOR_WHITE)
			end
		else
			for i,v in ipairs(Attributes) do
				v:setColor(BUTTONHIDECOLOR)
			end
			AwakeStarFXView:setHide(true)
			levelUpProbability = GetMultiLang2("ml_GeneralLang&&Probability", 1, (currentStarData.basicProbability + (heroAwakeCount / currentStarData.singleXP) * currentStarData.advanceProbability) * 100 )
		end

		materialData[""..pieceId] 	= pieceCount
		currencyCount 				= currentStarData.silver
		currencyImage				= "png/item/resource/Yin_bi_01_small.png"
		awakeTag 					= GetMultiLang("ml_SkillUpgradeWindow&&upMaterial")
		awakeBtnText				= GetMultiLang("ml_LingShouWindow&&shengji")
		thisGroup:RetainDynamicImage(currencyImage)

		local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
		if playerSoul <  currencyCount then
			currencyTextColor = FONT_COLOR_RED
			HideAwakeLevelUpBtn()
			LackItemId = 1
		end

		CurrentAwakeType = CurrentAwakeTypeLevelUp
		
		
	elseif CurrentSelectStarIndex == AwakeMaxLevel then
		materialData = {}
		HideAwakeLevelUpBtn()
		LackItemId = 999
		AwakeStarFXView:setHide(false)
		for i,v in ipairs(Attributes) do
			v:setColor(FONT_COLOR_WHITE)
		end
	else
		upgradeMaterials = currentStarData.upgradeMaterials
		if upgradeMaterials == nil then
			materialData = {}
		else
			for i,v in ipairs(upgradeMaterials) do
				materialData[tostring(v[1])] = v[2]
			end
		end
		
		if CurrentHeroAwakeData.fail == nil or CurrentHeroAwakeData.fail[CurrentSelectStarIndexString] == nil then
			CurrentHeroAwakeData.fail = {}
			CurrentHeroAwakeData.fail[CurrentSelectStarIndexString] = 0
		end

		materialData[tostring(pieceId)] = currentStarData.upgradePieces
		currencyCount 		= currentStarData.upgradeSoul
		currencyImage		= "png/item/resource/Liang_shi_01_small.png"
		awakeTag 			= GetMultiLang("ml_LingShouWindow&&upLevelMaterial")
		levelUpProbability 	= GetMultiLang2("ml_GeneralLang&&Probability", 1, (currentStarData.upgradeSuccess + CurrentHeroAwakeData.fail[CurrentSelectStarIndexString] * currentStarData.upgradeFailAdd) * 100 )
		awakeBtnText		= GetMultiLang("ml_HeroBreakthroughWindow&&advance_button")
		thisGroup:RetainDynamicImage(currencyImage)

		local playerSoul = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
		if playerSoul <  currencyCount then
			currencyTextColor = FONT_COLOR_RED
			HideAwakeLevelUpBtn()
			LackItemId = 11
		end

		CurrentAwakeType = CurrentAwakeTypeUpgrade
		AwakeStarFXView:setHide(false)
		if CurrentSelectStarIndex < CurrentHeroAwakeLevel or heroAwakeCount >= currentStarData.xpMax then
			for i,v in ipairs(Attributes) do
				v:setColor(FONT_COLOR_WHITE)
			end
		else
			for i,v in ipairs(Attributes) do
				v:setColor(BUTTONHIDECOLOR)
			end
		end
	end

	if NeedRefAwakeCount ~= false then
		AwakeCount:setText(heroAwakeCount .. "/" .. currentStarData.xpMax)
	end
	
	local CurrentHeight = BigStarMask:getHeight()
	MainWindow:setValueTrans(CurrentHeight, BigStarImageSize[2]*(1 -(heroAwakeCount/currentStarData.xpMax)), TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1, 0, "", "UpdateBigStarMaskHeight", "", 0)
	AwakeCurrencyCount:setText(currencyCount)
	AwakeCurrencyCount:setColor(currencyTextColor)
	AwakeCurrencyIcon:setImage(currencyImage)
	LevelUpProbability:setText(levelUpProbability)
	AwakeTag:setText(awakeTag)
	AwakeLevelUpBtn:setText(awakeBtnText)
	BigStarImage:setImage("png/ui/windows/HeroAwakenWindow/"..CurrentSelectStarIndexString..".png")
	BigStarMaskImage:setImage(MaskImageSrcTable[CurrentSelectStarIndex])
	AwakeStarName:setText(currentStarData.stars)
	
	local attributes = GetDataCenterInfoTool("card_awaken&&"..cid.."&&star")
	local attribute = {}
	for i, v in ipairs(attributes) do
		if v[1] == CurrentSelectStarIndex then
			for index, at in ipairs(v) do
				table.insert( attribute, at )
			end
		end
	end
	XCLOG("OK SHOW CurrentSelectStarIndex " .. CurrentSelectStarIndex .. json4lua_encode(attributes))
	local attributesType = 1
	local attributesValue = 1
	for i,v in ipairs(Attributes) do
		attributesType = (i - 1) * OneAttributesArrayCount + 2
		attributesValue = (i - 1) * OneAttributesArrayCount + 3
		if attribute[attributesType] ~= nil and attribute[attributesValue] ~= nil then
			v:setText(GetAttribAllInfo(attribute[attributesType], attribute[attributesValue]))
		else
			v:setText("")
		end
	end
	UpdateMaterialView(materialData)
end
-- 显示详情星星显示
function UpdateBigStarMaskHeight(t, num, ud)
    BigStarMask:setSize(BigStarImageSize[1], num)
end

function HideAwakeLevelUpBtn()
	AwakeLevelUpBtnView:enableBrightnessDecay(0.4)
	AwakeLevelUpBtn:setTextColor("ff545454")
	
end

function ShowAwakeLevelUpBtn()
	AwakeLevelUpBtnView:enableBrightnessDecay(1)
	AwakeLevelUpBtn:setTextColor(FONT_COLOR_TOOTH_WHITE)
	
end
-- 更新材料View
function UpdateMaterialView(materialData)
	local index = 1
	local baseView 	= nil
	local bg 		= nil
	local item 		= nil
	local count 	= nil
	local btn 		= nil
	local haveCount = nil
	local contColor = nil

	local currentX = 0
	local currentY = 0

	for k,v in pairs(materialData) do
		if AllAwakeMaterialView[index] == nil then
			local haveItemCount = 0
			baseView 	= AddView( MaterialView, "item", currentX, currentY, MaterialItemWidth, MaterialItemHight, false, false )
			bg 			= AddImageView( baseView, "bg", 0, 0, MaterialItemWidth, MaterialItemHight, false, false, false, "png/ui/frames/item_bg.png", false)
			item 		= AddImageView( baseView, "item", 6, 6, MaterialItemWidth-12, MaterialItemHight-12, false, false, false, GetItemImageByID(k), true)
			btn 		= AddButtonView( baseView, k, 0, 0, MaterialItemWidth, MaterialItemHight, "TipsBtnClick", "Default-30", 30, "ffffffff", false, "", "", "")
			haveCount 	= GetHaveItemCount(k) --owned
			if haveCount >= v then
				contColor = FONT_COLOR_WHITE
			else
				contColor = FONT_COLOR_RED
				HideAwakeLevelUpBtn()
				LackItemId = tonumber(k)
			end
			count		= AddLabelView(baseView, "count", 6, MaterialItemHight, MaterialItemWidth - 12 , 26, AlignCenter,"Default-24", 24, contColor, false, haveCount .. "/" .. v)

			AllAwakeMaterialView[index] 			= {}
			AllAwakeMaterialView[index].baseView 	= baseView
			AllAwakeMaterialView[index].bg 			= bg
			AllAwakeMaterialView[index].item 		= item
			AllAwakeMaterialView[index].count 		= count
			AllAwakeMaterialView[index].btn 		= btn
		else
			AllAwakeMaterialView[index].baseView:setHide(false)
			local iconSrc = GetItemImageByID(k)
			thisGroup:RetainDynamicImage(iconSrc)
			AllAwakeMaterialView[index].item:setImage(iconSrc)
			AllAwakeMaterialView[index].btn:setTag(k)
			haveCount 	= GetHaveItemCount(k)
			if haveCount >= v then
				contColor = FONT_COLOR_WHITE
			else
				contColor = FONT_COLOR_RED
				LackItemId = tonumber(k)
				HideAwakeLevelUpBtn()
			end
			AllAwakeMaterialView[index].count:setText(haveCount .. "/" .. v)
			AllAwakeMaterialView[index].count:setColor(contColor)
		end
		currentX = currentX + MaterialItemWidth + MaterialItemOffX
		index = index + 1
	end

	for i=index,#AllAwakeMaterialView do
		AllAwakeMaterialView[i].baseView:setHide(true)
	end
end

function UpBtnClick()
	if CurrentSelectStarIndex < CurrentHeroAwakeLevel then
		return
	end
	if LackItemId == 0 then
		if CurrentAwakeType == CurrentAwakeTypeLevelUp then
			SendRequestAwakeLevelUp()
		elseif CurrentAwakeType == CurrentAwakeTypeUpgrade then
			SendRequestUpgradeAwake()
		end
	elseif LackItemId == 1 then -- 银币
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_EquipmentWindow&&silverNotEnoughTip") ,nil,nil,OnGotoExchange,nil )
        return
    elseif  LackItemId == 11 then -- 元宝
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_SoulStoneCreateWindow&&foodNotEnough") ,nil,nil,OnGotoExchange,nil )
        return
	elseif LackItemId == 5003 then -- 觉醒丹
		ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HeroTrainingWindow&&material_not_enough") ,nil,nil,OnBuyMaterialPressed,nil )
        return
    elseif LackItemId == 5004 then -- 突破丹
        ShowMessage(MainWindow, "hint", nil, GetMultiLang("ml_HeroTrainingWindow&&material_not_enough") ,nil,nil,OnBuyMaterialPressed2,nil )
        return
    else
    	ShowMessage(MainWindow, "hint", nil, GetMultiLang2("ml_UpgradeHeroWindow&&material_not_enough_1", 1, GetMultiLang("ml_GeneralLang&&material")) ,nil, nil, nil,nil,false)
        return
	end
end
-- 觉醒
function SendRequestAwakeLevelUp()
	MainWindow:setEnable(false)
	local DataTable = {}
    DataTable[1] = "Card.cardAwakenUp"
    DataTable[2] = {CurrentAwakeHeroId}
    paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendRequestAwakeLevelUpCallBack", 1)
end
NewAwakeCount = 0
function SendRequestAwakeLevelUpCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	local str = is:readUTF8()
    	XCLOG("OK SHOW SendRequestAwakeCallBack" .. tostring(str))
    	local callBackData = json4lua_decode(str)
    	local userCard = GetDataCenterInfoTool("UserArchive&&user_card&&" .. CurrentAwakeHeroId)
    	userCard.awake = callBackData.card.awake
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. CurrentAwakeHeroId, json4lua_encode(userCard))
    	NewAwakeCount = 0
    	CurrentHeroAwakeData = userCard.awake
    	for k,v in pairs(userCard.awake.awake) do
    		CurrentHeroAwakeLevel = tonumber(k)
    		NewAwakeCount = v
    	end

    	if CurrentHeroAwakeLevel ~= CurrentSelectStarIndex then
    		ShowFXView(FxNameTypeLevelUp)
    		ShowNextStar()
			sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    	else
    		local amountGap = NewAwakeCount - OldAwakeContAmount
    		XCLOG("amountGap  " .. amountGap .. "   " .. NewAwakeCount .. "   " .. OldAwakeContAmount)
    		AwakeCount:setValueTrans( 0, amountGap, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 2, 0, "", "OnAwakeCountText", "OnAwakeCountTextComplete",0 )
    		UpdateAwakeMaterialData(false)
    	end
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function OnAwakeCountText( ft, c, ud )
	XCLOG("OK SHOW in OnAwakeCountText" .. tostring(c))
	AwakeCount:setText( ((OldAwakeContAmount) + int(c) ).. "/" .. OldMaxAwakeContAmount )
end

function OnAwakeCountTextComplete( ft, c, ud )
	AwakeCount:setText( NewAwakeCount .. "/" .. OldMaxAwakeContAmount )
end
-- 突破
function SendRequestUpgradeAwake()
	MainWindow:setEnable(false)
	local DataTable = {}
    DataTable[1] = "Card.cardAwakenUpgrade"
    DataTable[2] = {CurrentAwakeHeroId}
    paraTableJsonStr = json4lua_encode( DataTable )
    sendBackEndRequest(thisGroup, paraTableJsonStr, "SendRequestUpgradeAwakeCallBack", 1)
end

function SendRequestUpgradeAwakeCallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
    	local str = is:readUTF8()
    	XCLOG("OK SHOW SendRequestAwakeCallBack" .. tostring(str))
    	local callBackData = json4lua_decode(str)
    	local userCard = GetDataCenterInfoTool("UserArchive&&user_card&&" .. CurrentAwakeHeroId)
    	userCard.awake = callBackData.card.awake
    	DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. CurrentAwakeHeroId, json4lua_encode(userCard))
    	for k,v in pairs(userCard.awake.awake) do
    		CurrentHeroAwakeLevel = tonumber(k)
    	end
    	CurrentHeroAwakeData = userCard.awake

    	if CurrentHeroAwakeLevel ~= CurrentSelectStarIndex then
    		ShowFXView(FxNameTypeUpgrade)
    		ShowNextStar()
			sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header")
    	else
    		ShowFXView(FxNameTypeMiss)
    		UpdateAwakeMaterialData()
    	end
    else
    	ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function TipsBtnClick( self )
	local itemId = self:getTag()
   	local iconURL = GetItemImageByID(itemId)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	ShowToolTip(MainWindow, self, iconURL, name, des, nil, nil, nil, itemId)
end

function ShowFXView(FXName)
	FXView:setHide(false)
	FX:setParticleAciton(FXName)
	FX:setParticleLoop(1)
	FX:setParticleCallbackWithUserData("HideFXView", 0)
end

function HideFXView()
	FXView:setHide(true)
end
-- 显示星星tips
function ShowOnClickTips()
	local index_str = tostring(CurrentHeroAwakeLevel)
	local currentStarData 	= CardAwakenStar[index_str]
	local heroAwakeCount 	= CurrentHeroAwakeData.awake[index_str]
	if heroAwakeCount == nil then
		heroAwakeCount = 0
	end
	
	local cardId 			= GetDataCenterInfoTool("UserArchive&&user_card&&" .. CurrentAwakeHeroId .. "&&cardId")
	local cid 				= GetDataCenterInfoTool("card_base&&" .. cardId .. "&&cid")
	local attributes 		= GetDataCenterInfoTool("card_awaken&&" .. cid .. "&&star")
	local attribute = {}
	for i, v in ipairs(attributes) do
		if v[1] == CurrentSelectStarIndex then
			for index, at in ipairs(v) do
				table.insert( attribute, at )
			end
		end
	end

	local attributesType = 1
	local attributesValue = 1
	for i,v in ipairs(TipsAttributes) do
		attributesType = (i - 1) * OneAttributesArrayCount + 2
		attributesValue = (i - 1) * OneAttributesArrayCount + 3
		if attribute[attributesType] ~= nil and attribute[attributesValue] ~= nil then
			v:setText(GetAttribAllInfo(attribute[attributesType], attribute[attributesValue]))
		else
			v:setText("")
		end
	end
	
	local position = SmallAttributePosition[CurrentSelectStarIndex]
	AttributesTips:setPosition(position[1], position[2]-50)
	AttributesTips:setHide(false)
end

function OnHideTips()
	XCLOG("OK SHOW OnHideTips() ")
	AttributesTips:setHide(true)
end
-- 显示下一星级
function ShowNextStar()
	CurrentSelectStarIndex = CurrentSelectStarIndex + 1
	if CurrentSelectStarIndex > AwakeMaxLevel then
		CurrentSelectStarIndex = AwakeMaxLevel
	end
	CurrentSelectStarIndexString = tostring(CurrentSelectStarIndex)
	UpdateAwakeSatrView()
	UpdateAwakeMaterialData()
end

function OnBuyMaterialPressed( self )
    sendEvent( EVENT_ARENA_JUMP_INTO_EXCHANGE, nil, "Arena",true)
    showWindow( "Arena", true , true )
end

function OnBuyMaterialPressed2( self )
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_TREASURE_BOX )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    showWindow("ActivitysWindow",false,true)
end

function OnGotoExchange(self)
    local bos = ByteArrayOutputStream()
    bos:writeInt( ACTIVITYS_EXCHANGE )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SET_ACTIVITY_PAGE_ID, bis, "ActivitysWindow")
    ShowWindowByName("ActivitysWindow",true)
end

function showWindow(windowName,showBlack,addToStack)
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end

function OnRule()
	MainWindow_RulePanelView:setHide(false)
end

function OnClostRulePanelButtonPressed()
	MainWindow_RulePanelView:setHide(true)
end

--规则面板
RuleContentKeys = {}
RuleContentKeys[1] = "rule_1"
RuleContentKeys[2] = "rule_2"
RuleContentKeys[3] = "rule_3"
RuleContentKeys[4] = "rule_4"
RuleContentKeys[5] = "rule_5"
RuleContentKeys[6] = "rule_6"
RuleContentKeys[7] = "rule_7"

RuleContentColors = {}
RuleContentColors[1] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[2] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[3] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[4] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[5] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[6] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[7] = FONT_COLOR_TOOTH_WHITE

function RulePanelInfo()
	local tmpKey = nil
	local tmpColor = nil
	local tmpContent = nil
	local length = #RuleContentKeys
	for i=1, length do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang("ml_HeroAwakeWindow&&" .. tmpKey)
		MainWindow_RulePanelView_RuleRichText:rtAppendText(tmpContent.."\n", "Default-24", 24, tmpColor)
	end
end



