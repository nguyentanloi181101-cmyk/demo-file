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


SELECTFORITEM_1     = 1
SELECTFORITEM_2     = 2
SELECTFORITEM_3     = 3
SELECTFORITEM_4     = 4
SELECTFORITEM_5     = 5

CurHeroId           = nil  
CurType             = nil

TYPE_FIRE           = 1
TYPE_WATER          = 2
TYPE_THUNDER        = 3
TYPE_LIGHT          = 4
TYPE_DARK           = 5

RewardData          = {}

RewardType = {}
RewardType[TYPE_FIRE]       = "getItem1"
RewardType[TYPE_WATER]      = "getItem2"
RewardType[TYPE_THUNDER]    = "getItem3"
RewardType[TYPE_LIGHT]      = "getItem4"
RewardType[TYPE_DARK]       = "getItem5"
-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************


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
    sendEvent( EVENT_SHOW_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_SHOW_HEADER, nil, "UIMainFrame",true)

end

function onHide()
   RuleInfoView:setHide(true)
   thisGroup:ReleaseAllDynamicImage()
   ClearSelectHero()
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
    InitXmlAllText()
    SelectItemForTouch( 1 )
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    HeroView        = MainWindow_CenterPart_SelectHero
    RewardView      = MainWindow_CenterPart_RewardView
    ExchangeBtn     = MainWindow_CenterPart_PracticeBtn
    RuleInfoView    = MainWindow_RuleInfoView
    RuleInfo        = MainWindow_RuleInfoView_RuleInfo
    EffectView      = MainWindow_EffectView
    ExchangeBtn:setEnable(false)
    EffectView:setHide(true)
    thisGroup:RetainImage("png/ui/generalButtons/ok_btn.png")
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

function InitXmlAllText()
    MainWindow_TabBattonPart_item1_label:setText(GetMultiLang("ml_FiveElementWindow&&fire"))
    MainWindow_TabBattonPart_item2_label:setText(GetMultiLang("ml_FiveElementWindow&&warter"))    
    MainWindow_TabBattonPart_item3_label:setText(GetMultiLang("ml_FiveElementWindow&&thunder"))
    MainWindow_TabBattonPart_item4_label:setText(GetMultiLang("ml_FiveElementWindow&&light"))
    MainWindow_TabBattonPart_item5_label:setText(GetMultiLang("ml_FiveElementWindow&&dark"))   
    MainWindow_CenterPart_PracticeLabel:setText(GetMultiLang("ml_FiveElementWindow&&practice"))
end

function onEvent(msgid, is)
	if msgid == EVENT_SEND_FIVE_ELEMENT_HERO_ID then
        CurHeroId = is:readUTF8()
        XCLOG("CurHeroId...." .. tostring(CurHeroId))
        InitSelectHeroView(CurHeroId)
    end
end

function InitSelectHeroView(CurHeroId)
    XCLOG("OK IN InitSelectHeroView")
    local tmpArchiveData = GetDataFromDataCenterByKey("UserArchive&&user_card&&" .. CurHeroId)
    local cardId = tmpArchiveData.cardId
    XCLOG("OK IN InitSelectHeroView...cardId.." .. tostring(cardId))
    local currentCardBase = GetDataFromDataCenterByKey("card_base&&" .. cardId)
    local trainExchange = 0
    local breakThroughNum = 0
    local trainNum = 0
    RewardData = {}

    if currentCardBase ~= nil and currentCardBase.resID~="" then
        local elementType         = CARD_ELEMENT_DICT[currentCardBase.elementAttr]
        local heroImageUrl        = "png/role/" .. RoleResIDFilter(currentCardBase.resID) .. "/portrait/" .. "3.png"
    
        local elementIconUrl          = "png/ui/icons/element_" .. elementType .. ".png"
        local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(currentCardBase.talent)
        XCLOG("AddOneHero HeroBgUrl ..... " .. heroBgUrl)
        XCLOG("AddOneHero HeroFrameUrl ..... " .. heroFrameUrl)
        local heroBg            = AddImageView(HeroView, "bg", 22, 22, 100, 100, false, false, false, heroBgUrl,true)
        if heroImageUrl ~= nil then
            local heroImage     = AddImageView(HeroView, "image", 24, 24, 105 - 8, 105 -8, false, false, false, heroImageUrl,true)
        end
        local heroFrame         = AddImageView(HeroView, "frame", 20, 20, 105, 105, false, false, false, heroFrameUrl,true)
        local heroElementIcon   = AddImageView(HeroView, "icon",22, 22,  22, 22, false, false, false, elementIconUrl,true)
        local closeImg          = AddImageView(HeroView, "icon",115, 10,  30, 30, false, false, false, "png/ui/generalButtons/close_btn.png",false)
        local closeBtn          = AddButtonView( HeroView, "close", 115, 10, 30, 30, "ClearSelectHero", "", 10, ffffff, false, nil, "")
        
        local fiveElementData  = GetDataFromDataCenterByKey("card_five_element&&" .. cardId)

        local trainItem1BreakRate = fiveElementData.getMaterial1
        local trainItem2BreakRate = fiveElementData.getMaterial2

        local reward = {}
        --碎片奖励数量
        local key = RewardType[CurType]
        local pieceReward = fiveElementData[key]
        for i=1, #pieceReward do
            reward = {}
            local baseItemData = GetItemBaseDataByKey(pieceReward[i][1])
            reward.icon = GetItemImageByID(pieceReward[i][1])
            reward.name = baseItemData.name
            reward.count = pieceReward[i][2]
            reward.desc = baseItemData.desc1
            table.insert(RewardData, reward)
        end

        --培养丹数量
        if (tmpArchiveData.extraAttr ~= nil) then
            local extraAttr = tmpArchiveData.extraAttr
            if (extraAttr[1] ~= 0 or extraAttr[2] ~= 0 or extraAttr[3] ~= 0 or extraAttr[4] ~= 0) then
                local totalPoint = 0
                for i=1, 4 do
                    trainExchange = GetDataCenterInfoTool("global_setting&&trainExchange" .. i, "value")
                    totalPoint = totalPoint + extraAttr[i]/trainExchange
                end
                tmpTrainNum = math.floor(totalPoint * trainItem1BreakRate)
                trainNum = trainNum + tmpTrainNum
                --table.insert(rewardData,trainNum)
                XCLOG("trainNum...." .. trainNum)

                reward = {}
                local baseItemData = GetItemBaseDataByKey(5003)
                reward.icon = GetItemImageByID(5003)
                reward.name = baseItemData.name
                reward.count = trainNum
                reward.desc = baseItemData.desc1
                table.insert(RewardData, reward)
            end
        end
        
        --突破丹数量
        if (tmpArchiveData.advLevel ~= nil and tmpArchiveData.advLevel > 0) then
            local advLevel = tmpArchiveData.advLevel
            tmpBreakThroughNum = GetDataCenterInfoTool("card_advance_level", tostring(advLevel) .. "&&returnNum")
            breakThroughNum     = breakThroughNum + tmpBreakThroughNum
            breakThroughNum     = math.floor(breakThroughNum * trainItem2BreakRate)
            --table.insert(rewardData,breakThroughNum)
            XCLOG("breakThroughNum...." .. breakThroughNum)

            reward = {}
            local baseItemData = GetItemBaseDataByKey(5004)
            reward.icon = GetItemImageByID(5004)
            reward.name = baseItemData.name
            reward.count = breakThroughNum
            reward.desc = baseItemData.desc1
            table.insert(RewardData, reward)
        end
        ExchangeBtn:setStateImage( 0,"png/ui/generalButtons/ok_btn.png" )
        ExchangeBtn:setEnable(true)
        XCLOG("RewardData....." .. json4lua_encode(RewardData))
        ShowRewardView(RewardData)
    end 
end

function ShowRewardView(rewardData)
    local offX = 170
    local offY = 0
    local gapY = 10
    local x = 0
    for i=1, #rewardData do
        AddImageView(RewardView, "icon", offX, offY, 50, 50, false, false, false, rewardData[i].icon, true)
        local nameLabel = AddLabelView(RewardView, "name", offX+65, offY, 150, 50, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, rewardData[i].name)
        x = nameLabel:checkLabelStrWidth(rewardData[i].name)
        AddLabelView(RewardView, "count", offX+70+x , offY, 100, 50, AlignLeft, "Default-22", 22, FONT_COLOR_WHITE, false, "x" .. rewardData[i].count)
        offY = offY + 50
    end
end

function ClearSelectHero()
    CurHeroId = nil
    ExchangeBtn:setStateImage( 0,"png/ui/generalButtons/ok_btn_on.png" )
    ExchangeBtn:setEnable(false)
    HeroView:deleteAllSubView()
    RewardView:deleteAllSubView()
end

function GetItemBaseDataByKey(key)
    XCLOG("key ~~~~ " .. key)
    local jsonStr = DataCenterGetUserArchiveObjectString("item_base&&" .. key)
    return json4lua_decode( jsonStr )
end

function OnAddCardBtnClick()
    showWindow("FiveElementHeroWindow")
end

function OnExchangeBtnClick()
    XCLOG("OK IN OnOKBtnClick")
    MainWindow:setEnable(false)
    local DataTable = {}
    DataTable[1] = "Card.cardFiveElement"
    DataTable[2] = {CurHeroId, CurType}
    TableJsonStr = json4lua_encode( DataTable )
    XCLOG( "Json For Send : " .. TableJsonStr )
    sendBackEndRequest(thisGroup, TableJsonStr, "ExchangeEnd", 1)

end

function ExchangeEnd(msgid, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()

    XCLOG( "ExchangeEnd str : " .. str )
    if (ec == 0) then
        local user_card = GetDataCenterInfoTool("UserArchive&&user_card")
        user_card[tostring(CurHeroId)] = nil
        XCLOG("user_card : " .. json4lua_encode(user_card))
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card", json4lua_encode(user_card))

        Addeffect(EffectView, "UI-lianhualu", 1, "addHeroEffect", "RefiningEffectPlayEnd2", nil, 318, 482, 1)
        EffectView:setHide(false)
    else
        XCLOG("失败")
        ShowErrorCodeMessage(ec)
        MainWindow:setEnable(true)
    end
    
end

function RefiningEffectPlayEnd2( )
    XCLOG(" in RefiningEffectPlayEnd2 ")
    EffectView:setHide(true)
    
    XCLOG(" CurCustomRewards : " .. tostring(json4lua_encode(RewardData)))
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( json4lua_encode(RewardData) )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CUSTOM_REWARDS_LIST, bis, "ShowRewardsWindow")
    ClearSelectHero()
    MainWindow:setEnable(true)
end

function OnRuleBtnClick()
    RuleInfo:rtClear()
    RuleInfo:rtAppendText(GetMultiLang("ml_FiveElementWindow&&rule"), "EZBM-24", 25, FONT_COLOR_WHITE, "" )
    RuleInfo:rtSetCenter(true)
    RuleInfoView:setHide(false)
end

function OnHideRuleInfo()
    RuleInfoView:setHide(true)
end

function showWindow( windowName,showBlackScreen,addToStack )
    if addToStack==nil then
        addToStack = true
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( windowName )
    bos:writeBool( showBlackScreen )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end

function OnGoBackButtonPressed()
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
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
-- ************************************************************ 
-- 顶部标签 Touch Event
-- ************************************************************
CurrentSelectedItem = 0

function OnItemButtonPress( self )
    XCLOG("ok in OnItemButtonPress")
    local index = tonumber(self:getTag())
    XCLOG("ok in OnItemButtonPress...index.." .. index)
    SelectItemForTouch( index )
end

function SelectItemForTouch( index )
    if index == SELECTFORITEM_1 and index ~= CurrentSelectedItem then
        SelectItem_1()
        UnSelectItem_2()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        ClearSelectHero()
        CurType = TYPE_FIRE
    elseif index == SELECTFORITEM_2 and index ~= CurrentSelectedItem then
        SelectItem_2()
        UnSelectItem_1()
        UnSelectItem_3()
        UnSelectItem_4()
        UnSelectItem_5()
        ClearSelectHero()
        CurType = TYPE_WATER        
    elseif index == SELECTFORITEM_3 and index ~= CurrentSelectedItem then
        SelectItem_3()
        UnSelectItem_2()
        UnSelectItem_1()
        UnSelectItem_4()
        UnSelectItem_5()
        ClearSelectHero()
        CurType = TYPE_THUNDER
    elseif index == SELECTFORITEM_4 and index ~= CurrentSelectedItem then
        SelectItem_4()
        UnSelectItem_2()
        UnSelectItem_1()
        UnSelectItem_3()
        UnSelectItem_5()
        ClearSelectHero()
        CurType = TYPE_LIGHT
    elseif index == SELECTFORITEM_5 and index ~= CurrentSelectedItem then
        SelectItem_5()
        UnSelectItem_2()
        UnSelectItem_1()
        UnSelectItem_3()
        UnSelectItem_4()
        ClearSelectHero()
        CurType = TYPE_DARK
    end
end

function SelectItem_1()
    MainWindow_TabBattonPart_item1_downBg:setHide(false)
    MainWindow_TabBattonPart_item1_upBg:setHide(true)
    MainWindow_TabBattonPart_item1_1:setTouchEnable(0)
end
function UnSelectItem_1()
    MainWindow_TabBattonPart_item1_downBg:setHide(true)
    MainWindow_TabBattonPart_item1_upBg:setHide(false)
    MainWindow_TabBattonPart_item1_1:setTouchEnable(1)
end

function SelectItem_2()
    MainWindow_TabBattonPart_item2_downBg:setHide(false)
    MainWindow_TabBattonPart_item2_upBg:setHide(true)
    MainWindow_TabBattonPart_item2_2:setTouchEnable(0)
end
function UnSelectItem_2()
    MainWindow_TabBattonPart_item2_downBg:setHide(true)
    MainWindow_TabBattonPart_item2_upBg:setHide(false)
    MainWindow_TabBattonPart_item2_2:setTouchEnable(1)
end

function SelectItem_3()
    MainWindow_TabBattonPart_item3_downBg:setHide(false)
    MainWindow_TabBattonPart_item3_upBg:setHide(true)
    MainWindow_TabBattonPart_item3_3:setTouchEnable(0)
end
function UnSelectItem_3()
    MainWindow_TabBattonPart_item3_downBg:setHide(true)
    MainWindow_TabBattonPart_item3_upBg:setHide(false)
    MainWindow_TabBattonPart_item3_3:setTouchEnable(1)
end

function SelectItem_4()
    MainWindow_TabBattonPart_item4_downBg:setHide(false)
    MainWindow_TabBattonPart_item4_upBg:setHide(true)
    MainWindow_TabBattonPart_item4_4:setTouchEnable(0)
end
function UnSelectItem_4()
    MainWindow_TabBattonPart_item4_downBg:setHide(true)
    MainWindow_TabBattonPart_item4_upBg:setHide(false)
    MainWindow_TabBattonPart_item4_4:setTouchEnable(1)
end

function SelectItem_5()
    MainWindow_TabBattonPart_item5_downBg:setHide(false)
    MainWindow_TabBattonPart_item5_upBg:setHide(true)
    MainWindow_TabBattonPart_item5_5:setTouchEnable(0)
end
function UnSelectItem_5()
    MainWindow_TabBattonPart_item5_downBg:setHide(true)
    MainWindow_TabBattonPart_item5_upBg:setHide(false)
    MainWindow_TabBattonPart_item5_5:setTouchEnable(1)
end






