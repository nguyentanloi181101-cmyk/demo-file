-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON     = 0
kOFF    = 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP            = 0
local ANCHOR_BOTTOM         = 1 
local ANCHOR_LEFT           = 2 
local ANCHOR_RIGHT          = 3
local ANCHOR_CENTER         = 4 
local ANCHOR_TOPLEFT        = 5
local ANCHOR_TOPRIGHT       = 6
local ANCHOR_BOTTOMLEFT     = 7 
local ANCHOR_BOTTOMRIGHT    = 8

local TWEEN_DIR_EASEIN      = 0
local TWEEN_DIR_EASEOUT     = 1
local TWEEN_DIR_EASEINOUT   = 2

local TWEEN_TYPE_LINEAR     = 0
local TWEEN_TYPE_QUAD       = 1
local TWEEN_TYPE_CUBIC      = 2
local TWEEN_TYPE_QUART      = 3
local TWEEN_TYPE_QUINT      = 4
local TWEEN_TYPE_SINE       = 5
local TWEEN_TYPE_EXPO       = 6
local TWEEN_TYPE_CIRC       = 7
local TWEEN_TYPE_ELASTIC    = 8
local TWEEN_TYPE_BACK       = 9
local TWEEN_TYPE_BOUNCE     = 10

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1


-- ************************************************************************************************************************************
-- CODE SEGMENT 
local RED_TYPE              = 5
local ORANGE_TYPE           = 4
local PURE_TYPE             = 3
local BLUE_TYPE             = 2
local GREEN_TYPE            = 1

IsNeedPlaySkillEffect       = true
IsNeedHint                  = true
IsBuyMultiSkill             = true
IsNeedRefreshView           = true

CurrentSkillId              = nil
SelectedSkillPos              = 1
PetDBID                     = nil
ItemSelectView              = nil
SkillsData                  = {}
SkillListTable              = {}
RewardsSkillData            = {}
SkillItemWidth              = 90
SkillItemHeight             = 90
SkillDefaultOffsetX         = 17
SkillDefaultOffsetY         = 25
SkillIconPath               = "png/item/petSkill/"
CallPetPassiveSkillFXCD     = 0.2

BuySkillMultiCost           = nil
RefreshSkillFreeTimes       = nil
BuySkillOnceCost            = nil
BuySkillMaxNum              = nil
RuleSkillColor              = nil
BuyHighSkillColor           = nil

SkillFrame                  = {}
SkillFrame[1]               = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
SkillFrame[2]               = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
SkillFrame[3]               = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
SkillFrame[4]               = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
SkillFrame[5]               = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
SkillFrame[6]               = "png/ui/windows/AllianceFactoryCopy/frame_silver.png"
SkillFrame[7]               = "png/ui/windows/AllianceFactoryCopy/frame_golden.png"

SkillBg                     = {}
SkillBg[1]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png"
SkillBg[2]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png"
SkillBg[3]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png"
SkillBg[4]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png"
SkillBg[5]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png"
SkillBg[6]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_silver_bg.png"
SkillBg[7]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_golden_bg.png"

SkillNameColor              = {}
SkillNameColor[1]           = FONT_COLOR_GREEN
SkillNameColor[2]           = FONT_COLOR_BLUE
SkillNameColor[3]           = FONT_COLOR_PURPLE
SkillNameColor[4]           = FONT_COLOR_ORANGE
SkillNameColor[5]           = FONT_COLOR_RED
SkillNameColor[6]           = FONT_COLOR_SILVER
SkillNameColor[7]           = FONT_COLOR_GOLDEN

-- ************************************************************************************************************************************

-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum                      = 0
local TimerInterval                 = {}
local TimeStamp                     = {}
local TimerFunction                 = {}
local TimerState                    = {}
local TimerUserData                 = {}

function TimerInitialization()
    TimerNum = 0
end

function RegistTimerEvent(Interval, EventFunction, UserData)
    TimerInterval[TimerNum]     = Interval
    TimerFunction[TimerNum]     = EventFunction
    TimeStamp[TimerNum]         = 0
    TimerState[TimerNum]        = kOFF
    TimerUserData[TimerNum]     = UserData
    local oldTimerNum           = TimerNum
    TimerNum                    = TimerNum + 1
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
        TimerState[timer]   = kOFF
        TimeStamp[timer]        = 0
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

function onShow()      --******
    sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
    sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)    
    if IsNeedPlaySkillEffect == false and IsNeedRefreshView == false then
        SelectedSkillPos = 1
        SetSkillSelectedEffect()
        SetSelectedSkillView()
    else
        XCLOG("onShow..onShow")
        SetSkillList()
        GetPassiveSkillData()
        ShowCurrentPassiveSkillView()   
        RefreshView()
    end 
end

function onHide()
    thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
    GeneralInitialization()
    InitXmlMultiLang()
    GetStaticData()
    InitRewardSkillsList()
    InitSkillSelectedEffectView()
end

function onEvent(msgid, is)
    if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_PASSIVE_SKILL_BUY_MULTI then
        XCLOG("RECIVE EVENT_PASSIVE_SKILL_BUY_MULTI")
        PetDBID = is:readUTF8()
        IsNeedPlaySkillEffect = is:readBool()
        IsBuyMultiSkill = is:readBool()
    end
end

function GeneralInitialization()
    PassiveSkillView = MainView_PassiveSkillAwardView_PassiveSkillView   
    PassiveSkillListView = MainView_PassiveSkillAwardView_PassiveSkillList

    TitleLabelCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_TitleLabelCurrent
    PassiveSkillBgCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_PassiveSkillBgCurrent
    SkillIconCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_SkillIconCurrent
    SkillNameCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_SkillNameCurrent
    SkillInfoCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_SkillInfoCurrent
    ParticalCurrent = MainView_PassiveSkillAwardView_PassiveSkillView_ParticalCurrent

    LearnTitleLabel = MainView_PassiveSkillAwardView_PassiveSkillView_LearnTitleLabel
    LearnPassiveSkillBg = MainView_PassiveSkillAwardView_PassiveSkillView_LearnPassiveSkillBg
    LearnSkillIcon = MainView_PassiveSkillAwardView_PassiveSkillView_LearnSkillIcon
    LearnSkillName = MainView_PassiveSkillAwardView_PassiveSkillView_LearnSkillName
    LearnSkillInfo = MainView_PassiveSkillAwardView_PassiveSkillView_LearnSkillInfo
    LearnPartical = MainView_PassiveSkillAwardView_PassiveSkillView_LearnPartical

    BackButton = MainView_PassiveSkillAwardView_BackButton
    LearnPassiveSkillButton = MainView_PassiveSkillAwardView_LearnPassviewSkillButton
    BuyOnceButton = MainView_PassiveSkillAwardView_BuyOnceButton
    BuyMultiButton = MainView_PassiveSkillAwardView_BuyMultiButton

    LearnSkillLabel = MainView_PassiveSkillAwardView_LearnPassviewSkillLabel
    BuyOnceYuanBaoIcon = MainView_PassiveSkillAwardView_BuyOnceYuanBaoIcon
    BuyOnceYuanBaoLabel = MainView_PassiveSkillAwardView_BuyOnceYuanBaoLabel
    BuyMultiYuanBaoLabel = MainView_PassiveSkillAwardView_BuyMultiYuanBaoLabel
    BuyOnceButtonLabel = MainView_PassiveSkillAwardView_BuyOnceButtonLabel
    BuyMultiButtonLabel = MainView_PassiveSkillAwardView_BuyMultiButtonLabel
    RichTipLabel = MainView_PassiveSkillAwardView_RichTipLabel

    BarginBg = MainView_PassiveSkillAwardView_BarginBg
    BarginLabel = MainView_PassiveSkillAwardView_BarginLabel

    --Messageview
    ShowHighColorMessageView = MainView_ShowMessageView
    MessageTipLabel = MainView_ShowMessageView_MessageTipLabel
    MessageInfo = MainView_ShowMessageView_MessageInfo
    CheckBox = MainView_ShowMessageView_CheckBox
    HintLabel = MainView_ShowMessageView_HintLabel
    OkLabel = MainView_ShowMessageView_OkLabel
    CancleLabel = MainView_ShowMessageView_CancleLabel

    ShowHighColorMessageView:setHide(true)

    thisGroup:addListener("NetWork")
    thisGroup:addListener("DataCenter")
    thisGroup:addListenerMsgRange(EVENT_PASSIVE_SKILL_BUY_MULTI, EVENT_PASSIVE_SKILL_BUY_MULTI) 
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK, EVENT_MESSAGE_OK_CALLBACK)
    thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK, EVENT_MESSAGE_CANCEL_CALLBACK)
   
end

function InitXmlMultiLang()
    MainView_PassiveSkillAwardView_PassiveSkillView_TitleLabelCurrent:setText(GetMultiLang("ml_MythicalAnimalsWindow&&currentSkill"))
    MainView_PassiveSkillAwardView_PassiveSkillView_LearnTitleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&selectSkill"))
    MainView_PassiveSkillAwardView_LearnPassviewSkillLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&studyConfirm"))
    MainView_PassiveSkillAwardView_BuyOnceButtonLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resetOnceSkill"))
    MainView_PassiveSkillAwardView_BuyMultiButtonLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&againBuyMultiSkill"))
    MainView_ShowMessageView_OkLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&enterInfo"))
    MainView_ShowMessageView_CancleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&cancle"))
    MainView_ShowMessageView_MessageTipLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&messageHint"))
    XCLOG("HintLabel HintLabel.."..GetMultiLang("ml_MythicalAnimalsWindow&&messageNotHint"))
    MainView_ShowMessageView_HintLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&messageNotHint"))
    MainView_PassiveSkillAwardView_BarginLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bargainInfo"))
    MainView_PassiveSkillAwardView_BuyMultiYuanBaoLabel:setText(GetGlobalSettingsValueByKey( "PassiveSkillLearnMultiNeedCoin" ))
    DynamicConfigRichTextColor(MainView_ShowMessageView_MessageInfo, GetMultiLang("ml_MythicalAnimalsWindow&&messageInfo"), "Default-24", 24, "FFFFFFFF", false, nil)
    DynamicConfigRichTextColor(RichTipLabel, GetMultiLang("ml_MythicalAnimalsWindow&&highSkillHint"), "Default-20", 20, "FFFFFFFF", false, nil) 
end

--技能列表
function InitRewardSkillsList()
    SkillListTable = {}    
    local skillItemGapX      = 16
    local skillItemGapY      = 45
    local skillItemOffsetX   = 17
    local skillItemOffsetY   = 25
    local index              = 1
    local skillItemColNum    = 5
    for i=1, BuySkillMaxNum do
        SkillListTable[i] = CreateSkillItem( i, skillItemOffsetX, skillItemOffsetY )
        if index%skillItemColNum == 0 then
            index = 1
            skillItemOffsetX = 17
            skillItemOffsetY = skillItemOffsetY + SkillItemHeight + skillItemGapY
        else
            index = index + 1
            skillItemOffsetX = skillItemOffsetX + SkillItemWidth + skillItemGapX
        end     
    end
    PassiveSkillListView:setSize(PassiveSkillListView:getWidth(), PassiveSkillListView:getHeight())
    XCLOG("InitRewardSkillsList count .... "..tostring(#SkillListTable))
end

--item 信息
function CreateSkillItem( index, itemOffsetX, itemOffsetY ) --******
    local itemContiner = {}
    local baseView = AddView(PassiveSkillListView, "baseView", itemOffsetX, itemOffsetY, 90, 90, true, true)
    itemContiner.baseView = baseView
    itemContiner.iconImage= AddImageView(baseView, "icon", 6, 6, 80, 80, false, false, false, "")    
    itemContiner.frameImage = AddImageView(baseView, "frame", 0, 0, 90, 90, false, false, false, "")
    itemContiner.nameLabel = AddLabelView(baseView, "name", 0, 95, 90, 20, AlignCenter, "Default-18", 18, "ffffffff", false, "")
    local fxBaseView, fxView = AddEffectView(baseView, "", "fx"..index, 1, nil, true, 65, 65, 0.7)
    itemContiner.fx = fxView
    itemContiner.skillBtnView = AddButtonView(baseView, index, 0, 0, 90, 90, "OnSkillItemClicked", "Default-18", 18, "ffffffff", false, "", "", "", 1)
    itemContiner.skillBtnView:setDefaultClick(false)
    return itemContiner
end 

function SetSkillList()
    if IsNeedPlaySkillEffect == true then
        for i, v in ipairs(SkillListTable) do
            v.baseView:setHide(true)  
        end
    -- else
    --     if IsBuyMultiSkill == true then
    --         for i, v in ipairs(SkillListTable) do
    --             v.baseView:setHide(false)  
    --         end
    --     else
    --         for i, v in ipairs(SkillListTable) do
    --             if i == 1 then
    --                 v.baseView:setHide(false)
    --             else
    --                 v.baseView:setHide(true)  
    --             end
    --         end
    --     end
    end
end

--刷新技能列表
function RefreshSkillList()  --******
    XCLOG("RewardsSkillData"..tostring(#RewardsSkillData))
    for i, currentData in ipairs(RewardsSkillData) do 
        if i == 1 then 
            if IsNeedPlaySkillEffect == true and IsBuyMultiSkill == false then 
                SkillListTable[i].baseView:setX( PassiveSkillListView:getWidth()/2 - SkillItemWidth/2 )
                SkillListTable[i].baseView:setY( PassiveSkillListView:getHeight()/2 - SkillItemHeight/2 )  
            else
                SkillListTable[i].baseView:setX( SkillDefaultOffsetX )
                SkillListTable[i].baseView:setY( SkillDefaultOffsetY )                           
            end
        end
        RefreshSKillItem( SkillListTable[i], currentData )
    end   
end 

function RefreshSKillItem( continer, skillData )  --******
    XCLOG("RewardsSkillData skillData ..... "..tostring(json4lua_encode(skillData)))
    local skillIcon = SkillIconPath..skillData.icon
    local color = tonumber(skillData.color)
    local srcFrame = SkillFrame[color] 
    thisGroup:RetainDynamicImage( skillIcon )
    thisGroup:RetainImage( srcFrame )
    continer.iconImage:setImage( skillIcon )   
    continer.frameImage:setImage( srcFrame )
    continer.nameLabel:setText( skillData.name )
    continer.baseView:setHide( IsNeedPlaySkillEffect )
end 

--选中的效果
function InitSkillSelectedEffectView()
    ItemSelectView = AddView( PassiveSkillListView, "ItemSelectView",  0,  0,  90,  90, false, false )
    AddEffectView(ItemSelectView, "SS-xunhuankuang-1", "clickMark", -1, nil, nil, 73, 70, 0.6)
end

--设置选中框动画的位置 默认第一个
function SetSkillSelectedEffect()
    ItemSelectView:setX( SkillListTable[SelectedSkillPos].baseView:getX() )
    ItemSelectView:setY( SkillListTable[SelectedSkillPos].baseView:getY() )    
end

--点击item 
function OnSkillItemClicked( btn )
    XCLOG("OnSkillItemClicked")
    local index = 1
    if btn ~= nil then 
        index = tonumber(btn:getTag())
    end 
    SelectedSkillPos = index
    XCLOG("SelectedSkillPos.."..tostring(SelectedSkillPos))
    SetSkillSelectedEffect()
    SetSelectedSkillView()
end

--展示十连效果  --******
function PlayPetPassiveSkillEffect( count )
    for i=1, count do
        MainView:setDelayEvent( CallPetPassiveSkillFXCD*(i-1), "PlayOncePassiveSkillEffect", i)
    end
    MainView:setDelayEvent( CallPetPassiveSkillFXCD*count, "PlayPetPassiveSkillEffectEnd", 1)
end

function PlayOncePassiveSkillEffect(ft, c, ud)
    XCLOG("PlayOncePassiveSkillEffect ft .... " .. ft)
    XCLOG("PlayOncePassiveSkillEffect c .... " .. c)
    XCLOG("PlayOncePassiveSkillEffect ud .... " .. ud)      
    local currentView = SkillListTable[ud].baseView
    local shilianView = SkillListTable[ud].fx
    currentView:setValueTrans(2, 1, TWEEN_TYPE_QUINT, TWEEN_DIR_EASEOUT, 0.15, 0, "", "ChangeRenderTrans", "", ud)
    currentView:setHide( false )
    shilianView:setParticleAciton("UI-shilian")
    shilianView:setParticleLoop(1)
end

function PlayPetPassiveSkillEffectEnd() 
    SetMainViewEnable( true )
    --飘字
    if IsNeedPlaySkillEffect == true and IsBuyMultiSkill == true then
        if #RewardsSkillData < BuySkillMaxNum then 
            local contentInfo = GetMultiLang2("ml_MythicalAnimalsWindow&&autoStop",1,tostring(#RewardsSkillData))
            ShowFloatMessage( contentInfo, 3 )
        end 
    end
end 

--十连回调
function ChangeRenderTrans(ft, c, ud)
    XCLOG("1 ft..c..ud.."..tostring(ud))
    SkillListTable[ud].baseView:setRenderScale(c)
end

--刷新
function RefreshView()
    IsNeedRefreshView = false
    RefreshSkillList()
    SetSkillSelectedEffect()        
    SetSelectedSkillView() 
    if IsNeedPlaySkillEffect == true then
        PlayPetPassiveSkillEffect( #RewardsSkillData )  
    end                  
end

--当前技能信息
function ShowCurrentPassiveSkillView()
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    XCLOG("免费次数1.."..dailyCount)
    if dailyCount == nil then
        dailyCount = 0
    end
    XCLOG("免费次数2.."..dailyCount)
    if dailyCount >= RefreshSkillFreeTimes then
        BuyOnceYuanBaoLabel:setText(BuySkillOnceCost)
    else
        BuyOnceYuanBaoLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&free"))
    end

    local skillData = GetSkillDetailDataById( CurrentSkillId )
    local color = tonumber(skillData.color)
    local skillBg = SkillBg[color]
    local fontColor = SkillNameColor[color]
    local skillIcon = SkillIconPath..skillData.icon
    thisGroup:RetainImage( skillBg )    
    thisGroup:RetainDynamicImage( skillIcon )
    SkillNameCurrent:setColor( fontColor )
    SkillNameCurrent:setText( skillData.name )
    PassiveSkillBgCurrent:setImage( skillBg )
    SkillIconCurrent:setImage( skillIcon )
    SkillInfoCurrent:rtClear()
    SkillInfoCurrent:rtAppendText(skillData.desc, "Default-20", 20, "ffffffff")
end 

--设置选择的技能信息
function SetSelectedSkillView()
    XCLOG("SelectedSkillPos...."..SelectedSkillPos)
    local skillData = RewardsSkillData[SelectedSkillPos]
    XCLOG("SelectedSkillPos...."..tostring(json4lua_encode(skillData)))
    local color = tonumber(skillData.color)
    local skillBg = SkillBg[color]
    local fontColor = SkillNameColor[color]    
    thisGroup:RetainImage( skillBg )
    local skillIcon = SkillIconPath..skillData.icon
    thisGroup:RetainDynamicImage( skillIcon )
    LearnSkillName:setColor( fontColor )
    LearnSkillName:setText( skillData.name )
    LearnPassiveSkillBg:setImage( skillBg )
    LearnSkillIcon:setImage( skillIcon )
    LearnSkillInfo:rtClear()
    LearnSkillInfo:rtAppendText(skillData.desc, "Default-20", 20, "ffffffff")
end 

function OnBuyOnceButtonClick( self )
    IsNeedPlaySkillEffect = true
    IsBuyMultiSkill = false
    SetMainViewEnable( false )
    if IsNeedHint == true then 
        if IsHaveHighValueSkill() == true then 
            ShowHighColorMessageView:setHide(false)
            SetMainViewEnable( true )
            return
        end 
    end
    OnBuyOnceRequest()
end 

--Alliance.newRefreshPetPassiveSkill接口参数含义：requestData[2] = {0,0,0,SelectPos}  参数1:是否选择十连 参数2:是否使用元宝  参数3：是否自动停止(十连抽到高品质技能自动停止) 参数4:学习技能的位置
function OnBuyOnceRequest()
    local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
    if dailyCount == nil then
        dailyCount = 0
    end
    XCLOG("http")
    if dailyCount < RefreshSkillFreeTimes then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {0, 0, 0, SkillsData.learnPos}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
    else
        local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
        if userCoin >= BuySkillOnceCost then
            local requestData = {}
            requestData[1] = "Alliance.newRefreshPetPassiveSkill"
            requestData[2] = {0, 1, 0, SkillsData.learnPos}
            local requestDataJsonStr = json4lua_encode( requestData )
            XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
            sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
        else
            SetMainViewEnable( true )
            ShowMessage(MainView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OpenRechargeWindow, nil )
        end 
    end
end 

function OnBuyMultiButtonClick( self )
    IsNeedPlaySkillEffect = true
    IsBuyMultiSkill = true
    SetMainViewEnable( false )
    if IsNeedHint then 
        if IsHaveHighValueSkill() == true then 
            ShowHighColorMessageView:setHide(false)
            SetMainViewEnable( true )
            return
        end 
    end
    OnBuyMultiRequest()
end 

function OnBuyMultiRequest()   
    local userCoin = GetDataFromDataCenterByKey("UserArchive&&player_info&&coin")
    if userCoin >= BuySkillMultiCost then
        local requestData = {}
        requestData[1] = "Alliance.newRefreshPetPassiveSkill"
        requestData[2] = {1, 1, 1, SkillsData.learnPos}
        local requestDataJsonStr = json4lua_encode( requestData )
        XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
        sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetPassiveSkillCallBack", 1)
    else
        SetMainViewEnable( true )
        ShowMessage(MainView, "hint", nil, GetMultiLang("ml_ChatingRoomWindow&&CoinNotEnough"), nil, nil, OpenRechargeWindow, nil )
    end
end

function OpenRechargeWindow( self )
    IsNeedPlaySkillEffect = false 
    ShowWindowByName("RechargeWindow", true)
end

function OnGetPassiveSkillCallBack( event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("str..."..str)
    if ec == 0 then
        --更新免费次数
        if IsBuyMultiSkill == false then 
            local dailyCount = GetDataFromDataCenterByKey("UserArchive&&daily_count&&refreshPetSkillCount")
            if dailyCount == nil then
                dailyCount = 0
            end

            if dailyCount < RefreshSkillFreeTimes then
                DataCenterUpdateUserArchiveObject("UserArchive&&daily_count&&refreshPetSkillCount",json4lua_encode(dailyCount+1))
                if dailyCount+1 == RefreshSkillFreeTimes then
                    BuyOnceYuanBaoLabel:setText( BuySkillOnceCost )
                end 
            end             
        end 
        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))       
        SetSkillsHide()
        GetPassiveSkillData()
        --刷新界面
        RefreshView()
    else
        SetMainViewEnable( true )
        ShowErrorCodeMessage(ec)
    end   
end  

--隐藏当前展示的技能列表
function SetSkillsHide()
    XCLOG("隐藏的技能数量.."..tostring(#RewardsSkillData))
    for i, currentView in ipairs(RewardsSkillData) do
        SkillListTable[i].baseView:setHide(true)
    end
end

--学习按钮
function OnLearnPassviewSkillButtonPressed( self )
    SetMainViewEnable( false )
    if IsCurrentColorAboveRuleColor() == true then 
        XCLOG( "hintLearn hintLearn" )
        ShowMessage(MainView, "hintLearn", nil, GetMultiLang("ml_MythicalAnimalsWindow&&highSkillAndChange"), nil, nil, OnLearnPassiveSkillRequest, nil )
        SetMainViewEnable( true )
        return
    end     
    OnLearnPassiveSkillRequest()    
end

function OnLearnPassiveSkillRequest()
    local requestData = {}
    requestData[1] = "Alliance.newLearnPetPassiveSkill"
    requestData[2] = {SkillsData.learnPos, RewardsSkillData[SelectedSkillPos].id}
    local requestDataJsonStr = json4lua_encode( requestData )
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnLearnPassiveSkillCallBack", 1)
end 

function OnLearnPassiveSkillCallBack( event, is )    
    local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    XCLOG("OnLearnPassiveSkillCallBack..."..str)
    if ec == 0 then
        --更新petSkill
        local passiveSkill = json4lua_decode(str)
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills",json4lua_encode(passiveSkill.passiveSkills))
        --刷新战斗值
        sendEvent( EVENT_UPDATE_FIGHTINGNUM, nil, "Header" )
        --播放动画，刷新页面显示
        AddEffectView(ParticalCurrent, "SS-shuaxinjineng-1", "effectTag", 1, nil, nil, 50, 50, 0.85)
        AddEffectView(LearnPartical, "SS-shuaxinjineng-1", "effectTag1", 1, "OnBackButtonPressed", nil, 50, 50, 0.85)
    else        
        ShowErrorCodeMessage( ec )
        SetMainViewEnable( true )
    end
end 

function SetMainViewEnable( isEnable )
    MainView:setEnable( isEnable )
end 

--购买的技能是否有高品质技能 用于重置判断
function IsHaveHighValueSkill()
    for i, currentSkillData in ipairs(RewardsSkillData) do 
        if currentSkillData.color >= BuyHighSkillColor then 
            return true
        end 
    end  
    return false
end

--学习技能时判断当前的技能品质是否高于紫色
function IsCurrentColorAboveRuleColor()
    local currentData = GetSkillDetailDataById( CurrentSkillId )
    if currentData.color >= RuleSkillColor then 
        return true
    else
        return false
    end    
end 

--获得一个技能的详细信息
function GetSkillDetailDataById( skillId )
    XCLOG("skillId.."..skillId)
    return GetDataFromDataCenterByKey("skill_pet_passive&&"..tostring(skillId))
end 

function GetPassiveSkillData()
    SkillsData = {}
    RewardsSkillData = {}
    SkillsData = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID.."&&data&&passiveSkills")
    for i, currentId in ipairs(SkillsData.newLearnSkill) do 
        local skillInfo = GetSkillDetailDataById( currentId )
        table.insert( RewardsSkillData, skillInfo )
    end 
    SelectedSkillPos = 1
    CurrentSkillId = SkillsData[tostring("skill"..SkillsData.learnPos)]
    XCLOG("skillsData.."..tostring(json4lua_encode(SkillsData)))
    XCLOG(" CurrentSkillId.."..CurrentSkillId)
    XCLOG(" SelectedSkillPos.."..SelectedSkillPos)
end

--静态数据
function GetStaticData()
    BuySkillMultiCost      = GetGlobalSettingsValueByKey( "PassiveSkillLearnMultiNeedCoin" )
    RefreshSkillFreeTimes  = GetGlobalSettingsValueByKey( "refreshPetSkillFreeCount" )
    BuySkillOnceCost       = GetGlobalSettingsValueByKey( "refreshPetSkillCost" )
    BuySkillMaxNum         = GetGlobalSettingsValueByKey( "CallMultiSkillNum" )
    RuleSkillColor         = GetGlobalSettingsValueByKey( "RuleSkillColor" )
    BuyHighSkillColor      = GetGlobalSettingsValueByKey( "HighSkillColor" )
end 

--MessageView
function onCheckedHintPressed( self )
    IsNeedHint = not self:getChecked()
end 

function OnOkButtonPressed( self )
    ShowHighColorMessageView:setHide(true)
    if IsBuyMultiSkill == true then 
        OnBuyMultiRequest()
    else
        OnBuyOnceRequest()
    end 
end 

function OnCancelButtonPressed( self )
    ShowHighColorMessageView:setHide(true)
end

function OnBackButtonPressed()
    local bos       = ByteArrayOutputStream()
    bos:writeInt( 4 )    --- MythicalAnimalsWindow 中可查看类型
    local bis       = OutputStreamToInputStream( bos )
    sendEvent( EVENT_PASSIVESKILL_BACK, bis, "MythicalAnimalsWindow", true)
    sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end

















