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

ORANGE_TYPE   = 4
PURE_TYPE     = 3
BLUE_TYPE     = 2
GREEN_TYPE    = 1


-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
FONT_TYPE = "Default-24"
FONT_SIZE = 24

PasssiveSkillMask               = nil --被动技能列表遮罩 用于低品质神兽
PetPassiveSkillMaxNum           = 10   --被动技能最大格子数
CurrentPassiveSkillGridNum      = 0   -- 当前被动技能开启的数量
PetPassiveSkillLowTalentGridNum = 5  -- 神兽低资质的格子数量
PasssiveSkillMask               = nil
PetIncreasedPassiveSkillTable   = {}
IsShowIncreasedPassiveSkill     = true
CurrentPetSkinMaxGridNum        = 0   --当前神兽皮肤的最大格子数
PetPassiveSkillGridStarLevel    = 10
PetSkinsData                    = {}

SkillFrame                  = {}
SkillFrame[1]               = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
SkillFrame[2]               = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
SkillFrame[3]               = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
SkillFrame[4]               = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
SkillFrame[5]               = "png/ui/windows/AllianceFactoryCopy/frame_red.png"

SkillBg                     = {}
SkillBg[1]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_green_bg.png"
SkillBg[2]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_blue_bg.png"
SkillBg[3]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_pure_bg.png"
SkillBg[4]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_orange_bg.png"
SkillBg[5]                  = "png/ui/windows/MythicalAnimalsWindow/passiveSkills_red_bg.png"

SkillNameColor              = {}
SkillNameColor[1]           = FONT_COLOR_GREEN
SkillNameColor[2]           = FONT_COLOR_BLUE
SkillNameColor[3]           = FONT_COLOR_PURPLE
SkillNameColor[4]           = FONT_COLOR_ORANGE
SkillNameColor[5]           = FONT_COLOR_RED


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
	ShowPetName()
	ShowPetMessage()
	ShowPetSkill()
    if IsShowIncreasedPassiveSkill then
        GetPetPassiveSkillData()
        ShowIncreasedPetPassiveSkillView()
    else
        ShowPetPassiveSkill()
    end 
	CreatePetRoleStand()
end

function onHide()
	IsInArena = false
	DeleteRoles()
end

function onLoad()
	GetXMLView()
	ActionParserInitialization(true)
	CreateParticle()
    InitViewLang()
    if IsShowPetPassiveSkillAddedPosition() == true then
        IsShowIncreasedPassiveSkill = true
        local passiveSkillNum = GetGlobalSettingsValueByKey( "PetPassiveSkillMaxNum" )
        if passiveSkillNum ~= nil and passiveSkillNum ~= 0 then
            PetPassiveSkillMaxNum = passiveSkillNum
        end
        PassiveSkillView:setHide(true)
        NewPassiveSkillView:setHide(false)
    else
        IsShowIncreasedPassiveSkill = false
        PassiveSkillView:setHide(false)
        NewPassiveSkillView:setHide(true)
    end 
end

function InitViewLang()
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_FightNumTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&force"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevelTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&starLevel"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_BloodNumTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&bloodCount"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hurtAbs"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_LevelNameTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&level"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_ResuemTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&resuem"))
    MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsFreeTf:setText(GetMultiLang("ml_MythicalAnimalsWindow&&hureResume"))

    MainView_ShenShouView_ShenShouSkillView_ArrowBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skill"))
    MainView_ShenShouView_ShenShouSkillView_LineBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&unUsedInPKForSkill"))
    MainView_PetInfoLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&petDetailMessage"))
    MainView_SkillTipView_SkillTipView_TitleLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&skillEffective"))

    MainView_ShenShouView_ShenShouPassiveSkillView_ArrowBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&passiveSkill"))
    MainView_ShenShouView_ShenShouPassiveSkillView_LineBgLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&learnToGetPassiveskill"))
end

function CreateParticle()
    --神兽头像背景
    ParticleSmoke3      = MainView_ShenShouView_ShenShouMessageView_ShenShouHeadView_ParticalBgView:addControl("ParticleView")
    ParticleSmoke3:setSize(250,280)
    ParticleSmoke3:setTag("apv3")
    ParticleSmoke3:setPosition(125, 280)
    ParticleSmoke3:setParticleAciton("SS-daijibeijing-1")
    ParticleSmoke3:setParticleLoop(-1)
end

PetRole = nil
function CreatePetRoleStand()
    --神兽动画
    local resId = GetDataFromDataCenterByKey("pet_skin&&"..PetData.data.skinId.."&&resID2")
    XCLOG("resId.."..resId)

    if PetRole == nil then
        PetRole = CreateRoleView(PetView , RoleResIDFilter(resId) ,"roleStand2" , false)
        PetRole.MainView:setHide(false)
        RoleStandOnXY(PetRole, 130, 210)
    end
    ShowRoleAction(PetRole, kActionIDStandBy)
    PlayRoleAction(PetRole, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
end

function DeleteRoles( )
    if PetRole ~= nil then
        DeleteRole(PetView, PetRole)
        PetRole = nil
    end
end

function RoleStandOnXY(RoleInstance, X, Y)
    local standY = Y - RoleInstance.FootPosY
    RoleInstance.MainView:setPosition(X - RoleInstance.FootPosX, standY)
end
-- *************************************************
-- onEvent Functions
-- *************************************************
PetData = nil
PetFightNum = 0
IsInArena = false
function onEvent(msgid, is)
   	if msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    elseif msgid == EVENT_GAME_LOG_OUT then

    elseif msgid == EVENT_COME_FROM_SPECIAL_UI_GROUP_NAME then
    	ComeFromSpecialUIGroupName = is:readUTF8()
    	ComeFromSpecialUIGroupCallBackEvent = is:readInt()
    	IsInArena = true
    elseif msgid == EVENT_SEND_PET_DATA_TO_PETINFOVIEW then
    	local petDataStr = is:readUTF8()
        local petFightStr = is:readInt()
    	PetData = json4lua_decode(petDataStr)
        PetFightNum = json4lua_decode(petFightStr)
        XCLOG("pet_data..."..petDataStr)
        XCLOG("PetFightNum..."..PetFightNum)
    end
end

function GetXMLView()
	ShenShouNameTf = MainView_ShenShouView_ShenShouMessageView_ShenShouNameView_ShenShouNameTf
    PetSkillBaseView = MainView_ShenShouView_ShenShouSkillView_SkillView

	PetSkillTable = {}
    PetSkillTable["1"] = {}
    PetSkillTable["1"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillLock
    PetSkillTable["1"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillIcon
    PetSkillTable["1"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillFrame
    PetSkillTable["1"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_SkillName
    PetSkillTable["1"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_UsingLabel
    PetSkillTable["1"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_tip
    PetSkillTable["1"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill1_Partical
    PetSkillTable["2"] = {}
    PetSkillTable["2"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillLock
    PetSkillTable["2"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillIcon
    PetSkillTable["2"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillFrame
    PetSkillTable["2"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_SkillName
    PetSkillTable["2"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_UsingLabel
    PetSkillTable["2"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_tip
    PetSkillTable["2"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill2_Partical
    PetSkillTable["3"] = {}
    PetSkillTable["3"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillLock
    PetSkillTable["3"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillIcon
    PetSkillTable["3"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillFrame
    PetSkillTable["3"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_SkillName
    PetSkillTable["3"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_UsingLabel
    PetSkillTable["3"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_tip
    PetSkillTable["3"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill3_Partical
    PetSkillTable["4"] = {}
    PetSkillTable["4"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillLock
    PetSkillTable["4"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillIcon
    PetSkillTable["4"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillFrame
    PetSkillTable["4"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_SkillName
    PetSkillTable["4"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_UsingLabel
    PetSkillTable["4"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_tip
    PetSkillTable["4"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill4_Partical
    PetSkillTable["5"] = {}
    PetSkillTable["5"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillLock
    PetSkillTable["5"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillIcon
    PetSkillTable["5"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillFrame
    PetSkillTable["5"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_SkillName
    PetSkillTable["5"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_UsingLabel
    PetSkillTable["5"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_tip
    PetSkillTable["5"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill5_Partical
    PetSkillTable["6"] = {}
    PetSkillTable["6"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillLock
    PetSkillTable["6"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillIcon
    PetSkillTable["6"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillFrame
    PetSkillTable["6"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_SkillName
    PetSkillTable["6"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_UsingLabel
    PetSkillTable["6"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_tip
    PetSkillTable["6"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill6_Partical
    PetSkillTable["7"] = {}
    PetSkillTable["7"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillLock
    PetSkillTable["7"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillIcon
    PetSkillTable["7"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillFrame
    PetSkillTable["7"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_SkillName
    PetSkillTable["7"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_UsingLabel
    PetSkillTable["7"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_tip
    PetSkillTable["7"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill7_Partical
    PetSkillTable["8"] = {}
    PetSkillTable["8"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillLock
    PetSkillTable["8"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillIcon
    PetSkillTable["8"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillFrame
    PetSkillTable["8"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_SkillName
    PetSkillTable["8"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_UsingLabel
    PetSkillTable["8"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_tip
    PetSkillTable["8"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill8_Partical
    PetSkillTable["9"] = {}
    PetSkillTable["9"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillLock
    PetSkillTable["9"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillIcon
    PetSkillTable["9"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillFrame
    PetSkillTable["9"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_SkillName
    PetSkillTable["9"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_UsingLabel
    PetSkillTable["9"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_tip
    PetSkillTable["9"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill9_Partical
    PetSkillTable["10"] = {}
    PetSkillTable["10"].SkillLock = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillLock
    PetSkillTable["10"].SkillIcon = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillIcon
    PetSkillTable["10"].SkillFrame = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillFrame
    PetSkillTable["10"].SkillName = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_SkillName
    PetSkillTable["10"].UsingLabel = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_UsingLabel
    PetSkillTable["10"].TipButton = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_tip
    PetSkillTable["10"].Partical = MainView_ShenShouView_ShenShouSkillView_SkillView_Skill10_Partical

    PetSkillBaseView:setSize(PetSkillBaseView:getWidth(), PetSkillBaseView:getHeight())

    PassiveSkillView        = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView
    NewPassiveSkillView     = MainView_ShenShouView_ShenShouPassiveSkillView_NewPassiveSkillView
    PassiveSkillList        = MainView_ShenShouView_ShenShouPassiveSkillView_NewPassiveSkillView_PassiveSkillList

    PetPassiveSkillTable = {}
    PetPassiveSkillTable["1"] = {}
    PetPassiveSkillTable["1"].SkillIcon = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillIcon
    PetPassiveSkillTable["1"].SkillFrame = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillFrame
    PetPassiveSkillTable["1"].SkillLock = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillLock
    PetPassiveSkillTable["1"].SkillName = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_SkillName
    PetPassiveSkillTable["1"].Partical = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_Partical
    PetPassiveSkillTable["1"].TipButton = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill1_tip
    PetPassiveSkillTable["2"] = {}
    PetPassiveSkillTable["2"].SkillIcon = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillIcon
    PetPassiveSkillTable["2"].SkillFrame = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillFrame
    PetPassiveSkillTable["2"].SkillLock = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillLock
    PetPassiveSkillTable["2"].SkillName = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_SkillName
    PetPassiveSkillTable["2"].Partical = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_Partical
    PetPassiveSkillTable["2"].TipButton = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill2_tip
    PetPassiveSkillTable["3"] = {}
    PetPassiveSkillTable["3"].SkillIcon = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillIcon
    PetPassiveSkillTable["3"].SkillFrame = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillFrame
    PetPassiveSkillTable["3"].SkillLock = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillLock
    PetPassiveSkillTable["3"].SkillName = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_SkillName
    PetPassiveSkillTable["3"].Partical = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_Partical
    PetPassiveSkillTable["3"].TipButton = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill3_tip
    PetPassiveSkillTable["4"] = {}
    PetPassiveSkillTable["4"].SkillIcon = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillIcon
    PetPassiveSkillTable["4"].SkillFrame = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillFrame
    PetPassiveSkillTable["4"].SkillLock = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillLock
    PetPassiveSkillTable["4"].SkillName = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_SkillName
    PetPassiveSkillTable["4"].Partical = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_Partical
    PetPassiveSkillTable["4"].TipButton = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill4_tip
    PetPassiveSkillTable["5"] = {}
    PetPassiveSkillTable["5"].SkillIcon = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillIcon
    PetPassiveSkillTable["5"].SkillFrame = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillFrame
    PetPassiveSkillTable["5"].SkillLock = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillLock
    PetPassiveSkillTable["5"].SkillName = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_SkillName
    PetPassiveSkillTable["5"].Partical = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_Partical
    PetPassiveSkillTable["5"].TipButton = MainView_ShenShouView_ShenShouPassiveSkillView_PassiveSkillView_PassiveSkill5_tip

    SkillName = MainView_SkillTipView_SkillTipView_SkillName
    BGIcon = MainView_SkillTipView_SkillTipView_BGIcon
    SkillDetail = MainView_SkillTipView_SkillTipView_SkillDetail
    BGFrame = MainView_SkillTipView_SkillTipView_BGFrame
    ColorName = MainView_SkillTipView_SkillTipView_ColorName
    PetView = MainView_ShenShouView_ShenShouMessageView_ShenShouHeadView_PetView

    PetStarLabel   = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevel1
    PetStarImage   = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_StarLevel2
    PetBloodNum    = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_BloodNum
    PetHurtAbs     = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbs
    PetLevel       = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_LevelName
    PetResume      = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_Resuem
    PetHurtAbsFree = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_HurtAbsFree
    FightNumTf     = MainView_ShenShouView_ShenShouMessageView_ShenShouAttributeView_FightNum
end

function ShowPetName()
	XCLOG("pet_name"..PetData.data.customName)
	ShenShouNameTf:setText(PetData.data.customName)
end

PetDBID = "111"
function ShowPetMessage()
	local starLevel = GetDataFromDataCenterByKey("card_base&&"..PetData.cardId.."&&starLevel")
    local petTab = GetDataFromDataCenterByKey("UserArchive&&user_card&&"..PetDBID)
    local petLevel = DataCenterCardExp2Level(PetData.xp ,starLevel )
    XCLOG("petLevel.."..petLevel)

    --星级
    -- if starLevel == 1 then
    --     thisGroup:RetainImage("png/battle/UI/1star.png")
    --     PetStarImage:setImage("png/battle/UI/1star.png")
    -- elseif starLevel == 2 then
    --     thisGroup:RetainImage("png/battle/UI/2star.png")
    --     PetStarImage:setImage("png/battle/UI/2star.png")
    -- elseif starLevel == 3 then
    --     thisGroup:RetainImage("png/battle/UI/3star.png")
    --     PetStarImage:setImage("png/battle/UI/3star.png")
    -- elseif starLevel == 4 then
    --     thisGroup:RetainImage("png/battle/UI/4star.png")
    --     PetStarImage:setImage("png/battle/UI/4star.png")
    -- elseif starLevel == 5 then
    --     thisGroup:RetainImage("png/battle/UI/5star.png")
    --     PetStarImage:setImage("png/battle/UI/5star.png")
    -- end
    thisGroup:RetainImage("png/battle/UI/"..starLevel.."star.png")
    PetStarImage:setImage("png/battle/UI/"..starLevel.."star.png")

    local attributeJson = DataCenterGetBattleAttribFromTmpDataBase(PetDBID)
    local attributeTable = json4lua_decode(attributeJson)

    PetBloodNum:setText(math.floor(attributeTable.HEALTH_POINT))
    PetHurtAbs:setText(attributeTable.ABS_DMG)
    PetLevel:setText(petLevel)
    PetResume:setText(math.floor(attributeTable.RECU_POINT))
    PetHurtAbsFree:setText(tostring(attributeTable.DMG_REDUCE*100).."%")

    FightNumTf:setText(PetFightNum)
end

--获取被动技能开启的格子数量
function GetPetPassiveSkillData()
    CurrentPassiveSkillGridNum = 0
    CurrentPetSkinMaxGridNum  = 0
    XCLOG("GetPetPassiveSkillData "..tostring(json4lua_encode(PetData)))
    if PetData ~= nil then
        PetSkinsData = GetDataFromDataCenterByKey("pet_skin&&"..PetData.data.skinId)
        XCLOG("GetPetPassiveSkillData :"..tostring(json4lua_encode(PetSkinsData)))
        local starLevel    = GetDataFromDataCenterByKey("card_base&&"..PetData.cardId.."&&starLevel")
        -- if starLevel > PetPassiveSkillGridStarLevel then
        --     starLevel = PetPassiveSkillGridStarLevel
        -- end
        local positionData = PetSkinsData.position[tostring(starLevel)]
        CurrentPetSkinMaxGridNum = PetSkinsData.position[tostring(PetPassiveSkillGridStarLevel)].value
        XCLOG("CurrentPetSkinMaxGridNum :"..tostring(CurrentPetSkinMaxGridNum))
        CurrentPassiveSkillGridNum = positionData.value
    end
end

function ShowPetSkill()
	local starTable = GetDataFromDataCenterByKey("card_pet_star_level")
    XCLOG("starTable.."..json4lua_encode(starTable))

    for k,v in pairs(starTable) do
        local src = "png/item/petSkill/"..GetDataFromDataCenterByKey("skill_pet_skill&&".. v.petBigSkill .."&&icon")
        thisGroup:RetainImage(src)
        XCLOG("src..."..src)
        XCLOG("ShowPetSkill() "..k)
        PetSkillTable[k].SkillLock:setHide(false)
        XCLOG("ShowPetSkill() 2 "..k)
        PetSkillTable[k].SkillIcon:setImage(src)
        PetSkillTable[k].TipButton:setTag(v.petBigSkill)
        PetSkillTable[k].UsingLabel:setText("")    
        PetSkillTable[k].UsingLabel:setHide(false)
        PetSkillTable[k].SkillName:setText(k..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        PetSkillTable[k].Partical:deleteAllSubView()
        local particleView = PetSkillTable[k].Partical:addControl("ParticleView")
        particleView:setSize(85,85)
        PetSkillTable[k].Partical:setRenderScale(0.5)
        particleView:setTag("cpv"..k)
        particleView:setPosition(40, 40)

        particleView:setParticleAciton("UI-fulingzi")     --SS-xunhuankuang-1
        particleView:setParticleLoop(-1)

        PetSkillTable[k].Partical:setHide(true)
    end
    if PetData ~= nil then
        XCLOG("")
        --可以解锁的技能
        local cardId = PetData.cardId
        local starLevel = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&starLevel")
        for i=1,starLevel do
            PetSkillTable[tostring(i)].SkillLock:setHide(true)
            PetSkillTable[tostring(i)].UsingLabel:setHide(false)
            local skillId = starTable[tostring(i)].petBigSkill
            local name = GetDataFromDataCenterByKey("skill_base&&"..skillId.."&&name")
            PetSkillTable[tostring(i)].SkillName:setText(name)
        end
        --装备的技能
        local bigSkill = PetData.bigSkillId
        if bigSkill == 1 then
            return
        else
            for key,value in pairs(starTable) do
                if value.petBigSkill == bigSkill then
                   PetSkillTable[tostring(key)].UsingLabel:setText(GetMultiLang("ml_MythicalAnimalsWindow&&using"))
                   PetSkillTable[tostring(key)].UsingLabel:setHide(false)
                   PetSkillTable[tostring(key)].Partical:setHide(false)
                end
            end
        end
    end
end

function ShowPetPassiveSkill()
	--所有被动技能槽
    for k,v in pairs(PetPassiveSkillTable) do
        v.SkillIcon:setHide(true)
        v.SkillFrame:setHide(true)
        v.SkillLock:setHide(false)
        v.SkillName:setText(k..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        v.SkillName:setHide(false)
        v.Partical:setHide(true)
        v.TipButton:setHide(true)
    end
    --可用的技能槽
    if PetData ~= nil then
       local starLevel = GetDataFromDataCenterByKey("card_base&&"..PetData.cardId.."&&starLevel") 
        for i=1,starLevel do
            if PetPassiveSkillTable[tostring(i)] ~= nil then 
                PetPassiveSkillTable[tostring(i)].SkillName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&deblocked"))
                PetPassiveSkillTable[tostring(i)].SkillName:setHide(false)
                PetPassiveSkillTable[tostring(i)].SkillLock:setHide(true)
            end
        end
    end
    --装备的被动技能
    if PetData == nil then
        return
    end
    if PetData.data.passiveSkills == nil then
        return
    end

    local passiveSkills = PetData.data.passiveSkills
    if passiveSkills.skill1 ~= nil and passiveSkills.skill1 ~= 0 then
        XCLOG("passiveSkills.skill1.."..passiveSkills.skill1)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill1)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["1"].SkillName:setText(name)
        PetPassiveSkillTable["1"].SkillIcon:setHide(false)
        PetPassiveSkillTable["1"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = ""
        if color == RED_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        elseif color == ORANGE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        elseif color == PURE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        elseif color == BLUE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        elseif color == GREEN_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        end
        XCLOG("srcFrame..."..srcFrame)
        PetPassiveSkillTable["1"].SkillFrame:setHide(false)
        PetPassiveSkillTable["1"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["1"].TipButton:setHide(false)
        PetPassiveSkillTable["1"].TipButton:setTag(passiveSkills.skill1)
    end

    if passiveSkills.skill2 ~= nil and passiveSkills.skill2 ~= 0 then
        XCLOG("passiveSkills.skill2.."..passiveSkills.skill2)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill2)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["2"].SkillName:setText(name)
        PetPassiveSkillTable["2"].SkillIcon:setHide(false)
        PetPassiveSkillTable["2"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = ""
        if color == RED_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        elseif color == ORANGE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        elseif color == PURE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        elseif color == BLUE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        elseif color == GREEN_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        end
        PetPassiveSkillTable["2"].SkillFrame:setHide(false)
        PetPassiveSkillTable["2"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["2"].TipButton:setHide(false)
        PetPassiveSkillTable["2"].TipButton:setTag(passiveSkills.skill2)
    end

    if passiveSkills.skill3 ~= nil and passiveSkills.skill3 ~= 0 then
        XCLOG("passiveSkills.skill3.."..passiveSkills.skill3)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill3)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["3"].SkillName:setText(name)
        PetPassiveSkillTable["3"].SkillIcon:setHide(false)
        PetPassiveSkillTable["3"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = ""
        if color == RED_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        elseif color == ORANGE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        elseif color == PURE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        elseif color == BLUE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        elseif color == GREEN_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        end
        PetPassiveSkillTable["3"].SkillFrame:setHide(false)
        PetPassiveSkillTable["3"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["3"].TipButton:setHide(false)
        PetPassiveSkillTable["3"].TipButton:setTag(passiveSkills.skill3)
    end

    if passiveSkills.skill4 ~= nil and passiveSkills.skill4 ~= 0 then
        XCLOG("passiveSkills.skill4.."..passiveSkills.skill4)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill4)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["4"].SkillName:setText(name)
        PetPassiveSkillTable["4"].SkillIcon:setHide(false)
        PetPassiveSkillTable["4"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = ""
        if color == RED_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        elseif color == ORANGE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        elseif color == PURE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        elseif color == BLUE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        elseif color == GREEN_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        end
        PetPassiveSkillTable["4"].SkillFrame:setHide(false)
        PetPassiveSkillTable["4"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["4"].TipButton:setHide(false)
        PetPassiveSkillTable["4"].TipButton:setTag(passiveSkills.skill4)
    end

    if passiveSkills.skill5 ~= nil and passiveSkills.skill5 ~= 0 then
        XCLOG("passiveSkills.skill5.."..passiveSkills.skill5)
        local passiveTab = GetDataFromDataCenterByKey("skill_pet_passive&&"..passiveSkills.skill5)
        local imgSrc = "png/item/petSkill/"..passiveTab.icon
        XCLOG("imgSrc.."..imgSrc)
        thisGroup:RetainImage(imgSrc)
        local name = passiveTab.name

        PetPassiveSkillTable["5"].SkillName:setText(name)
        PetPassiveSkillTable["5"].SkillIcon:setHide(false)
        PetPassiveSkillTable["5"].SkillIcon:setImage(imgSrc)

        local color = passiveTab.color
        local srcFrame = ""
        if color == RED_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        elseif color == ORANGE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        elseif color == PURE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        elseif color == BLUE_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        elseif color == GREEN_TYPE then
            srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        end
        PetPassiveSkillTable["5"].SkillFrame:setHide(false)
        PetPassiveSkillTable["5"].SkillFrame:setImage(srcFrame)
        PetPassiveSkillTable["5"].TipButton:setHide(false)
        PetPassiveSkillTable["5"].TipButton:setTag(passiveSkills.skill5)
    end
end

----------------------------------------------------------
--新增被动技能十个格
function ShowIncreasedPetPassiveSkillView()
    local itemPosX   = 10
    local itemPosY   = 20
    local itemWidth  = 85
    local itemHeight = 125
    local itemGapX   = 20
    for i=1, PetPassiveSkillMaxNum do 
        if PetIncreasedPassiveSkillTable[i] == nil then
            PetIncreasedPassiveSkillTable[i] = CreatePetPassiveSkillItem(PassiveSkillList, i, itemPosX, itemPosY, itemWidth, itemHeight, true)
        end 
        RefreshPetPassiveSkillItem(i, PetIncreasedPassiveSkillTable[i], itemPosX, itemPosY, itemWidth, itemHeight)
        itemPosX = itemPosX + itemWidth + itemGapX
    end 
    --低品质皮肤要显示遮罩
    -- if CurrentPetSkinMaxGridNum < PetPassiveSkillMaxNum then
    --     ShowPassiveSkillMask()
    -- else
    --     HidePassiveSkillMask()
    -- end 
    local petTalent = GetDataFromDataCenterByKey("pet_skin&&"..PetTable.data.skinId.."&&talent")
    if petTalent == 1 then  -- 1低资质神兽
        ShowPassiveSkillMask()
    else
        HidePassiveSkillMask()
    end
    PassiveSkillList:setSize(PassiveSkillList:getWidth(), PassiveSkillList:getHeight())
end

function ShowPassiveSkillMask()
    if PasssiveSkillMask == nil then
        PasssiveSkillMask = AddGroupView(PassiveSkillList, "MultiPasssiveSkillMask", PassiveSkillList:getWidth()-18, 25, PassiveSkillList:getWidth()-65, 70, "99000000", "00000000", true, false, false)
        AddLabelView(PasssiveSkillMask, "maskInfo", 0, 22, PassiveSkillList:getWidth()-65, 22, AlignCenter, FONT_DEFAULT_22, 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_MythicalAnimalsWindow&&highPetSkinInfo"))
    else
        PasssiveSkillMask:setHide(false)
    end 
end 

function HidePassiveSkillMask()
    if PasssiveSkillMask ~= nil then
        PasssiveSkillMask:setHide(true)
    end
end

function RefreshPetPassiveSkillItem(index, container, posx, posy, width, height)    
    --技能槽未开启
    if index > CurrentPassiveSkillGridNum then
        container.skillIcon:setHide(true)
        container.skillFrame:setHide(true)
        container.skillLock:setHide(false)
        local positionData = PetSkinsData.position[tostring(index)]
        if CurrentPetSkinMaxGridNum == PetPassiveSkillMaxNum then
            container.skillName:setText(positionData.value..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
        else
            if PetPassiveSkillLowTalentGridNum < index then
                container.skillName:setText("")
            else
                container.skillName:setText(index..GetMultiLang("ml_MythicalAnimalsWindow&&deblocking"))
            end 
        end 
        container.skillName:setHide(false)
        container.particle:setHide(true)
        container.skillButton:setHide(true)
    else
        local skillStr = "skill"..index
        local skillId  =  PetData.data.passiveSkills[skillStr]
        container.particle:setHide(true)
        if skillId ~= nil and skillId ~= 0 then
            --有技能槽有技能 
            local passiveData = GetDataFromDataCenterByKey("skill_pet_passive&&"..skillId)
            local imgSrc = "png/item/petSkill/"..passiveData.icon
            thisGroup:RetainImage(imgSrc)
            container.skillName:setText(passiveData.name)
            container.skillIcon:setHide(false)
            container.skillIcon:setImage(imgSrc)
            container.skillFrame:setHide(false)
            container.skillFrame:setImage(SkillFrame[passiveData.color])
            container.skillButton:setHide(false)
            container.skillButton:setTag(skillId)
        else
            --有技能槽无技能
            container.skillName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&deblocked"))
            container.skillName:setHide(false)
            container.skillButton:setHide(true)
        end  
        container.skillLock:setHide(true)
    end  
end

function CreatePetPassiveSkillItem(parentView, index, posx, posy, width, height)
    local itemContainer = {}
    local baseView = AddView(parentView, index, posx, posy, width, height, false, false)
    itemContainer.skillBg       = AddImageView(baseView, "skillBg"..index, (width-72)/2, 4, 72, 72, false, false, false, "png/ui/windows/MythicalAnimalsWindow/skill_frame.png")
    itemContainer.skillIcon     = AddImageView(baseView, "skillIcon"..index, (width-70)/2, 5, 70, 70, false, false, false, "")
    itemContainer.skillFrame    = AddImageView(baseView, "skillFrame"..index, (width-74)/2, 3, 74, 74, false, false, false, "")
    itemContainer.skillLock     = AddImageView(baseView, "skillLock"..index, (width-72)/2, 4, 72, 72, false, false, false, "png/ui/windows/MythicalAnimalsWindow/skill_lock.png")
    itemContainer.particle      = AddEffectView(baseView, "SS-xunhuankuang-1", "particle"..index, -1, nil, true, 81, 77, 0.5)
    itemContainer.particle:setHide(false)
    itemContainer.skillButton   = AddButtonView(baseView, index, (width-72)/2, 4, 72, 72, "OnPassiveSkillButtonPressed", nil, nil, nil, false, "", "", "", 1)
    itemContainer.skillButton:setDefaultClick(false)
    itemContainer.skillName     = AddLabelView(baseView, "skillName"..index, 0, 85, 85, 20, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "")
    return itemContainer
end
--------------------------------

function OnSkillTipButtonPressed( self )
	local tag = tostring(self:getTag())
    XCLOG("tag..:"..tostring(self:getTag()))

    local skillTable = GetDataFromDataCenterByKey("skill_base&&"..tag)
    MainView_SkillTipView:setHide(false)
    SkillName:setText(skillTable.name)
    SkillName:setColor("FFDE6B26")
    local str = "png/item/petSkill/"..GetDataFromDataCenterByKey("skill_pet_skill&&".. tag .."&&icon")
    BGFrame:setImage("png/ui/windows/AllianceFactoryCopy/frame_orange.png")
    ColorName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&colorFour"))
    BGIcon:setImage(str)
    SkillDetail:rtClear()
    SkillDetail:rtAppendText(skillTable.desc,"Default-20",20,"ffffffff")
end

function OnPassiveSkillButtonPressed( self )
    local tag = tostring(self:getTag())
    MainView_SkillTipView:setHide(false)

    local skillTable = GetDataFromDataCenterByKey("skill_pet_passive&&"..tag)
    MainView_SkillTipView:setHide(false)
    SkillName:setText(skillTable.name)
    local str = "png/item/petSkill/"..skillTable.icon
    BGIcon:setImage(str)
    SkillDetail:rtClear()
    SkillDetail:rtAppendText(skillTable.desc,"Default-20",20,"ffffffff")

    local color = skillTable.color
    local fontColor = "ffffffff"
    local srcFrame = ""
    if color == RED_TYPE then
        srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_red.png"
        fontColor = "FFFC5F40"
    elseif color == ORANGE_TYPE then
        srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_orange.png"
        fontColor = "FFDE6B26"
    elseif color == PURE_TYPE then
        srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_pure.png"
        fontColor = "FFCD58F9"
    elseif color == BLUE_TYPE then
        srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_blue.png"
        fontColor = "FF3C78FF"
    elseif color == GREEN_TYPE then
        srcFrame = "png/ui/windows/AllianceFactoryCopy/frame_green.png"
        fontColor = "FF58f37c"
    end
    BGFrame:setImage(srcFrame)
    SkillName:setColor(fontColor)
    ColorName:setText(GetMultiLang("ml_MythicalAnimalsWindow&&colorIs")..color)
end

function OnHideSkillTipButtonPressed( self )
	MainView_SkillTipView:setHide(true)
end


function OnBackButtonPressed( self )
	if IsInArena == true then
		local g = UI:FindGroup(ComeFromSpecialUIGroupName)
		if g ~= nil then
			g:setHide(false)
		end
		sendEvent( ComeFromSpecialUIGroupCallBackEvent, nil, ComeFromSpecialUIGroupName, true)
		g = UI:FindGroup("UIMainView")
		if g ~= nil then
			g:setHide(true)
		end
		thisGroup:setHide(true)
		ComeFromSpecialUIGroupName = ""
	else
		sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
	end
end
















