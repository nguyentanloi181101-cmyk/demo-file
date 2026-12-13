-- ActionEditor.lua

InputFileFieldSplitter = '\n'

RoleActionInputFile = "../Documents/RoleAction.dat"
SoundInputFile		= "../Documents/Sound.dat"
ParticleFXInputFile	= "../Documents/ParticleFX.dat"
BufInputFile		= "../Documents/Buf.dat"
AdditionalStatusInputFile = "../Documents/AdditionalStatus.dat"

DynamicDataTableSaveFile2 = ""

SoundInputFileForGame = "data/Sound.dat"
ParticleFXInputFileForGame = "data/ParticleFX.dat"

DynamicDataTableSaveFile = "data/EAR.dat"







CurrentSelectedRoleName = ""
CurrentSelectedActionName = ""

kActionEventSingleDamage 		= 1
kActionEventTotalDamage 		= 2
kActionEventPlayParticleFX		= 3
kActionEventPlaySound			= 4
kActionEventBodyShake			= 5

kActionEventSingleBuf			= 6
kActionEventTotalBuf			= 7
kActionEventPlayParticleFX2 	= 8
kActionEventAdditionalStatus 	= 9

EventColorTable = {}
EventColorTable[kActionEventSingleDamage] 		= "ffff0000"
EventColorTable[kActionEventTotalDamage] 		= "ff00fdff"
EventColorTable[kActionEventPlayParticleFX] 	= "ffffff00"
EventColorTable[kActionEventPlaySound] 			= "ff00ff00"
EventColorTable[kActionEventBodyShake] 			= "ffff7f00"

EventColorTable[kActionEventSingleBuf]			= "ff6600ff"
EventColorTable[kActionEventTotalBuf]			= "ff1864ff"
EventColorTable[kActionEventPlayParticleFX2]	= "ffff2883"
EventColorTable[kActionEventAdditionalStatus]	= "ff77e110"




DecTimingButton = {}
IncTimingButton	= {}
SelectValueButton = {}
SelectValueButtonBg = {}
AddEventButton	= {}
DelEventButton 	= {}

ValueSliderButton = {}

EventListContainer = {}
EventList	= {}

EventListFgTable = {}

ResourceSelectButton = {}

EventMeterTimeLine = {}

CurrentSelectedEventObjIndex = {}
CurrentSelectedEventObjIndex[kActionEventSingleDamage] = -1
CurrentSelectedEventObjIndex[kActionEventTotalDamage] = -1
CurrentSelectedEventObjIndex[kActionEventPlayParticleFX] = -1
CurrentSelectedEventObjIndex[kActionEventPlaySound] = -1
CurrentSelectedEventObjIndex[kActionEventBodyShake] = -1

CurrentSelectedEventObjIndex[kActionEventSingleBuf] = -1
CurrentSelectedEventObjIndex[kActionEventTotalBuf] = -1
CurrentSelectedEventObjIndex[kActionEventPlayParticleFX2] = -1
CurrentSelectedEventObjIndex[kActionEventAdditionalStatus] = -1


RoleActionSelectPanel = nil
RoleActionList	= nil
RoleActionListNum = 0
RoleActionListY = 0

SoundSelectPanel		= nil
SoundList	= nil
SoundListNum = 0
SoundListY = 0


OurParticleFXSelectPanel	= nil
OurParticleFXList = nil
OurParticleFXListNum = 0
OurParticleFXListY = 0

OurSingleParticleFXSelectPanel	= nil
OurSingleParticleFXList = nil
OurSingleParticleFXListNum = 0
OurSingleParticleFXListY = 0

ParticleFXSelectPanel	= nil
ParticleFXList = nil
ParticleFXListNum = 0
ParticleFXListY = 0

SingleParticleFXSelectPanel	= nil
SingleParticleFXList = nil
SingleParticleFXListNum = 0
SingleParticleFXListY = 0

RoleActionEventTableNum = 0
--RoleActionEventTable = {}

RoleActionEventSoundTableNum = 0
RoleActionEventSoundTable = {}
SoundEffectIDTable = {}

RoleActionEventParticleFXTableNum = 0
RoleActionEventParticleFXTable = {}

DryFramePreviewBox = nil

ActionMovingSpeedValueButtonBg = nil
ActionMovingSpeedValueButton = nil 
ActionMovingSpeedValueSliderButton = nil




DynamicDataTableEventListPosX = {}
DynamicDataTableEventListPosX[kActionEventSingleDamage] 		= 3
DynamicDataTableEventListPosX[kActionEventTotalDamage] 			= 3
DynamicDataTableEventListPosX[kActionEventPlayParticleFX] 		= 3
DynamicDataTableEventListPosX[kActionEventPlaySound] 			= 3
DynamicDataTableEventListPosX[kActionEventBodyShake] 			= 3

DynamicDataTableEventListPosX[kActionEventSingleBuf] 			= 3
DynamicDataTableEventListPosX[kActionEventTotalBuf] 			= 3
DynamicDataTableEventListPosX[kActionEventPlayParticleFX2] 			= 3
DynamicDataTableEventListPosX[kActionEventAdditionalStatus] 			= 3

OnPressEventObjectFunction = {}
OnPressEventObjectFunction[kActionEventSingleDamage] 		= "OnPressSingleDamageEventObj"
OnPressEventObjectFunction[kActionEventTotalDamage] 		= "OnPressTotalDamageEventObj"
OnPressEventObjectFunction[kActionEventPlayParticleFX] 		= "OnPressPlayParticleFXEventObj"
OnPressEventObjectFunction[kActionEventPlaySound] 			= "OnPressPlaySoundEventObj"
OnPressEventObjectFunction[kActionEventBodyShake] 			= "OnPressBodyShakeEventObj"

OnPressEventObjectFunction[kActionEventSingleBuf] 			= "OnPressSingleBufEventObj"
OnPressEventObjectFunction[kActionEventTotalBuf] 			= "OnPressTotalBufEventObj"
OnPressEventObjectFunction[kActionEventPlayParticleFX2]		= "OnPressPlayParticleFX2EventObj"
OnPressEventObjectFunction[kActionEventAdditionalStatus]	= "OnPressAdditionalStatusEventObj"




DynamicDataTable = {}



CurrentRoleActionMaxFrames = 1000

UIEventTable = {}
MaxUIEventNum = 60


MeterTotalLength 				= 600
CurrentRoleActionsMaxFrames 	= 0
TimeLineStep					= 0


DryFrameIndicatorTableNum 				= 0
CurrentSelectedDryFrameIndicatorIndex 	= 0
OnSlideKeyFrameSliderOldValue			= 0
DryFrameIndicatorTable 					= {}
KeyFramePreviewImgView					= nil
DryFrameIndicatorImgSrcTable			= {}


function GenerateTotalRealEventTable()
	local maxI = TmpDataTableForSavingNum - 1
	for i = 0, maxI do
		local RoleName = TmpDataTableForSaving[i].RoleName
		local maxJ =  TmpDataTableForSaving[i].ActionNum - 1
		for j = 0, maxJ do
			local ActionName = TmpDataTableForSaving[i].ActionName[j]
			GenerateRealEventTable(RoleName, ActionName)
		end
	end
end

function LoadDataFromInputFileForGame()    
	fis=MCFileInputStream(SoundInputFileForGame)
    if fis:available() ~= 0 then
        local context=fis:readASCII()
        local kvs = Split(context, InputFileFieldSplitter)
        local kvCount = #kvs
        for i = 1, kvCount-1 do
        	XCLOG( "XXXXXXXXXLoadDataFromInputFileForGame  load sound:" .. kvs[i] )
        	SoundEffectIDTable[kvs[i]] = LoadSoundEffect("audio/SoundEffect/" .. kvs[i] .. ".mp3")
        	RoleActionEventSoundTable[RoleActionEventSoundTableNum] = kvs[i]
			RoleActionEventSoundTableNum = RoleActionEventSoundTableNum + 1
        end
    end
    
   	fis=MCFileInputStream(ParticleFXInputFileForGame)
	if fis:available() ~= 0 then
		local context=fis:readASCII()
		local kvs = Split(context, InputFileFieldSplitter)
		local kvCount = #kvs
		for i = 1, kvCount do
			XCLOG( "YYYYYYYYYLoadDataFromInputFileForGame load particle event:" .. kvs[i] )
			RoleActionEventParticleFXTable[RoleActionEventParticleFXTableNum] = kvs[i]
			RoleActionEventParticleFXTableNum = RoleActionEventParticleFXTableNum + 1
		end
	end
end


function AEMainInitialization()
	KeyFramePreviewImgView = KeyFramePreviewer_Img

	EventMeterTimeLine[kActionEventSingleDamage] 	= EditorFrame_EventMeter_Content_1
	EventMeterTimeLine[kActionEventTotalDamage] 	= EditorFrame_EventMeter_Content_2
	EventMeterTimeLine[kActionEventPlayParticleFX] 	= EditorFrame_EventMeter_Content_3
	EventMeterTimeLine[kActionEventPlaySound] 		= EditorFrame_EventMeter_Content_4
	EventMeterTimeLine[kActionEventBodyShake] 		= EditorFrame_EventMeter_Content_5
	
	EventMeterTimeLine[kActionEventSingleBuf] 		= EditorFrame_EventMeter_Content_6
	EventMeterTimeLine[kActionEventTotalBuf] 		= EditorFrame_EventMeter_Content_7
	EventMeterTimeLine[kActionEventPlayParticleFX2] 		= EditorFrame_EventMeter_Content_8
	EventMeterTimeLine[kActionEventAdditionalStatus] 		= EditorFrame_EventMeter_Content_9
	
	
	

	ActionMovingSpeedValueButton 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control100_value
	ActionMovingSpeedValueSliderButton 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control100_ValueSlider
	ActionMovingSpeedValueButtonBg		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control100_valueBg
	
	DryFramePreviewBox		= EditorFrame_KeyFrameBox

	RoleActionSelectPanel 	= RASP
	RoleActionList			= RASP_List
	
	SoundSelectPanel		= SSP
	SoundList				= SSP_List
	
	OurParticleFXSelectPanel	= OurPFXSP
	OurParticleFXList = OurPFXSP_List
	OurParticleFXListNum = 0
	OurParticleFXListY = 0

	OurSingleParticleFXSelectPanel	= OurSinglePFXSP
	OurSingleParticleFXList = OurSinglePFXSP_List
	OurSingleParticleFXListNum = 0
	OurSingleParticleFXListY = 0
	
	ParticleFXSelectPanel	= PFXSP
	ParticleFXList 			= PFXSP_List
	ParticleFXListNum = 0
	ParticleFXListY = 0
	
	SingleParticleFXSelectPanel	= SinglePFXSP
	SingleParticleFXList = SinglePFXSP_List
	SingleParticleFXListNum = 0
	SingleParticleFXListY = 0

	DecTimingButton[kActionEventSingleDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_left
	SelectValueButtonBg[kActionEventSingleDamage] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_valueBg
	SelectValueButton[kActionEventSingleDamage] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_value
	IncTimingButton[kActionEventSingleDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_right
	AddEventButton[kActionEventSingleDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_add
	DelEventButton[kActionEventSingleDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_del
	ResourceSelectButton[kActionEventSingleDamage] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_res
	ValueSliderButton[kActionEventSingleDamage]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_ValueSlider
	EventListFgTable[kActionEventSingleDamage]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_EventListFg
	
	
	DecTimingButton[kActionEventTotalDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_left
	SelectValueButtonBg[kActionEventTotalDamage] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_valueBg
	SelectValueButton[kActionEventTotalDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_value
	IncTimingButton[kActionEventTotalDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_right
	AddEventButton[kActionEventTotalDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_add
	DelEventButton[kActionEventTotalDamage] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_del
	ResourceSelectButton[kActionEventTotalDamage] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_res
	ValueSliderButton[kActionEventTotalDamage]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_ValueSlider
	EventListFgTable[kActionEventTotalDamage]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_EventListFg

	
	DecTimingButton[kActionEventPlayParticleFX]			= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_left
	SelectValueButtonBg[kActionEventPlayParticleFX]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_valueBg
	SelectValueButton[kActionEventPlayParticleFX]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_value
	IncTimingButton[kActionEventPlayParticleFX] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_right
	AddEventButton[kActionEventPlayParticleFX] 			= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_add
	DelEventButton[kActionEventPlayParticleFX] 			= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_del
	ResourceSelectButton[kActionEventPlayParticleFX] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_res
	ValueSliderButton[kActionEventPlayParticleFX]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_ValueSlider
	EventListFgTable[kActionEventPlayParticleFX]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_EventListFg

	
	DecTimingButton[kActionEventPlaySound]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_left
	SelectValueButtonBg[kActionEventPlaySound] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_valueBg
	SelectValueButton[kActionEventPlaySound]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_value
	IncTimingButton[kActionEventPlaySound] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_right
	AddEventButton[kActionEventPlaySound] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_add
	DelEventButton[kActionEventPlaySound] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_del
	ResourceSelectButton[kActionEventPlaySound]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_res
	ValueSliderButton[kActionEventPlaySound]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_ValueSlider
	EventListFgTable[kActionEventPlaySound]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_EventListFg

	
	DecTimingButton[kActionEventBodyShake]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_left
	SelectValueButtonBg[kActionEventBodyShake] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_valueBg
	SelectValueButton[kActionEventBodyShake]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_value
	IncTimingButton[kActionEventBodyShake] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_right
	AddEventButton[kActionEventBodyShake] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_add
	DelEventButton[kActionEventBodyShake] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_del
	ResourceSelectButton[kActionEventBodyShake]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_res
	ValueSliderButton[kActionEventBodyShake]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_ValueSlider
	EventListFgTable[kActionEventBodyShake]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_EventListFg
	
	
	DecTimingButton[kActionEventSingleBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_left
	SelectValueButtonBg[kActionEventSingleBuf] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_valueBg
	SelectValueButton[kActionEventSingleBuf]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_value
	IncTimingButton[kActionEventSingleBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_right
	AddEventButton[kActionEventSingleBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_add
	DelEventButton[kActionEventSingleBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_del
	ResourceSelectButton[kActionEventSingleBuf]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_res
	ValueSliderButton[kActionEventSingleBuf]	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_ValueSlider
	EventListFgTable[kActionEventSingleBuf]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_EventListFg
	
	DecTimingButton[kActionEventTotalBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_left
	SelectValueButtonBg[kActionEventTotalBuf] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_valueBg
	SelectValueButton[kActionEventTotalBuf]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_value
	IncTimingButton[kActionEventTotalBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_right
	AddEventButton[kActionEventTotalBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_add
	DelEventButton[kActionEventTotalBuf] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_del
	ResourceSelectButton[kActionEventTotalBuf] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_res
	ValueSliderButton[kActionEventTotalBuf]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_ValueSlider
	EventListFgTable[kActionEventTotalBuf]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_EventListFg
	
	DecTimingButton[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_left
	SelectValueButtonBg[kActionEventPlayParticleFX2] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_valueBg
	SelectValueButton[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_value
	IncTimingButton[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_right
	AddEventButton[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_add
	DelEventButton[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_del
	ResourceSelectButton[kActionEventPlayParticleFX2] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_res
	ValueSliderButton[kActionEventPlayParticleFX2]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_ValueSlider
	EventListFgTable[kActionEventPlayParticleFX2]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_EventListFg
	
	DecTimingButton[kActionEventAdditionalStatus] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_left
	SelectValueButtonBg[kActionEventAdditionalStatus] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_valueBg
	SelectValueButton[kActionEventAdditionalStatus]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_value
	IncTimingButton[kActionEventAdditionalStatus] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_right
	AddEventButton[kActionEventAdditionalStatus] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_add
	DelEventButton[kActionEventAdditionalStatus] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_del
	ResourceSelectButton[kActionEventAdditionalStatus] 	= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_res
	ValueSliderButton[kActionEventAdditionalStatus]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_ValueSlider
	EventListFgTable[kActionEventAdditionalStatus]		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_EventListFg
	
	
	EventListContainer[kActionEventSingleDamage]			= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control1_EventList
	EventListContainer[kActionEventTotalDamage]				= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control2_EventList
	EventListContainer[kActionEventPlayParticleFX]			= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control3_EventList
	EventListContainer[kActionEventPlaySound] 				= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control4_EventList
	EventListContainer[kActionEventBodyShake] 				= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control5_EventList
	
	EventListContainer[kActionEventSingleBuf] 				= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control6_EventList
	EventListContainer[kActionEventTotalBuf] 				= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control7_EventList
	EventListContainer[kActionEventPlayParticleFX2] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control8_EventList
	EventListContainer[kActionEventAdditionalStatus] 		= EditorFrame_EditorControlPanelFrame_EditorControlPanel_Control9_EventList
	
	AddUIEventSlot()
end

function UpdateSpeedValue(Value)
	local ValueText = tostring(Value)
	ActionMovingSpeedValueButton:setText(ValueText)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data["speed"] = ValueText
	SetupDryFramePreView(CurrentSelectedRoleName, CurrentSelectedActionName)
end

function OnSlideSpeedValueSlider(button, value)
	local tmpValue 	= tonumber(ActionMovingSpeedValueButton:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue - value * 0.01
	if tmpValue2 < 0 then
		tmpValue2 = 0
	end
	UpdateSpeedValue(tmpValue2)
end

function OnPressSpeedDecreaseBtn(self)
	local tmpValue = tonumber(ActionMovingSpeedValueButton:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue - 0.04
	if tmpValue2 < 0 then
		tmpValue2 = 0
	end
	UpdateSpeedValue(tmpValue2)
end

function OnPressSpeedIncreaseBtn(self)
	local tmpValue = tonumber(ActionMovingSpeedValueButton:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue + 0.04
	UpdateSpeedValue(tmpValue2)
end

function UpdateEventAttribValue(EventID, Value)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local ValueText = tostring(Value)
	SelectValueButton[EventID]:setText(ValueText)
	local EventIndex = CurrentSelectedEventObjIndex[EventID]
	if EventIndex >= 0 and EventIndex < MaxUIEventNum then
		local DynamicEventTableSlot = DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[EventID].EventTable[EventIndex]
		DynamicEventTableSlot.FrameIndex = ValueText
		UIEventTable[EventID].Table[EventIndex].Frame:setText(ValueText)
		SetEventTimeLineSliderPos(EventID, EventIndex, Value)
	end
end

function OnSlideValueSlider(button, value)
	local EventID 	= ValueSliderObjToEventID(button)
	local tmpValue 	= tonumber(SelectValueButton[EventID]:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue - value
	if tmpValue2 < 0 then
		tmpValue2 = 0
	end
	if tmpValue2 > CurrentRoleActionMaxFrames then
		tmpValue2 = CurrentRoleActionMaxFrames
	end
	UpdateEventAttribValue(EventID, tmpValue2)
end

function OnPressFrameTimingFineAdjustDecreaseBtn(self)
	local EventID = DecreaseButtonObjToEventID(self)
	local tmpValue = tonumber(SelectValueButton[EventID]:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue - 1
	if tmpValue2 < 0 then
		tmpValue2 = 0
	end
	UpdateEventAttribValue(EventID, tmpValue2)
end

function OnPressFrameTimingFineAdjustIncreaseBtn(self)
	local EventID = IncreaseButtonObjToEventID(self)
	local tmpValue = tonumber(SelectValueButton[EventID]:getText())
	if tmpValue == nil then
		return
	end
	local tmpValue2 = tmpValue + 1
	if tmpValue2 > CurrentRoleActionMaxFrames then
		tmpValue2 = CurrentRoleActionMaxFrames
	end
	UpdateEventAttribValue(EventID, tmpValue2)
end

function OnPressFrameTimeingSelectBtn(button)
	local EventID = SelectValueButtonObjToEventID(button)
	if ValueSliderButton[EventID]:isHide() == true then
		ValueSliderButton[EventID]:setHide(false)
		SelectValueButtonBg[EventID]:setHide(false)
		EventListFgTable[EventID]:setHide(false)
	else
		ValueSliderButton[EventID]:setHide(true)
		SelectValueButtonBg[EventID]:setHide(true)
		EventListFgTable[EventID]:setHide(true)
	end
end

function OnPressSpeedSelectBtn(button)
	if ActionMovingSpeedValueSliderButton:isHide() == true then
		ActionMovingSpeedValueSliderButton:setHide(false)
		ActionMovingSpeedValueButtonBg:setHide(false)
	else
		ActionMovingSpeedValueSliderButton:setHide(true)
		ActionMovingSpeedValueButtonBg:setHide(true)
	end
end
        
function DecreaseButtonObjToEventID(button)
	for i = 1, 9 do
		if DecTimingButton[i] == button then
			return i
		end
	end
	XCLOG("OK IN DecreaseButtonObjToEventID NOT FOUND")
	return -1
end

function IncreaseButtonObjToEventID(button)
	for i = 1, 9 do
		if IncTimingButton[i] == button then
			return i
		end
	end
	XCLOG("OK IN IncreaseButtonObjToEventID NOT FOUND")
	return -1
end

function ValueSliderObjToEventID(button)
	for i = 1, 9 do
		if ValueSliderButton[i] == button then
			return i
		end
	end
	XCLOG("OK IN ValueSliderObjToEventID NOT FOUND")
	return -1
end

function SelectValueButtonObjToEventID(button)
	for i = 1, 9 do
		if SelectValueButton[i] == button then
			return i
		end
	end
	XCLOG("OK IN SelectValueButtonObjToEventID NOT FOUND")
	return -1
end


function AddEventButtonObjToEventID(button)
	for i = 1, 9 do
		if AddEventButton[i] == button then
			return i
		end
	end
	return -1
end

function DelEventButtonObjToEventID(button)
	for i = 1, 9 do
		if DelEventButton[i] == button then
			return i
		end
	end
	return -1
end




function Split(str, split_char)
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


function LoadDataFromInputFile()
	InitActionEventTable()

	--XCLOG("OK IN LoadDataFromInputFile")
	local fis=MCFileInputStream(RoleActionInputFile)
    if fis:available() ~= 0 then
        local context=fis:readASCII()
        --XCLOG("OK GOT FILE TEXT:" .. context)
        local kvs = Split(context, InputFileFieldSplitter)
        local kvCount = #kvs
        for i = 1, kvCount do
			AddRoleActionSelectionItem(kvs[i])
        end
    end
    
	fis=MCFileInputStream(SoundInputFile)
    if fis:available() ~= 0 then
        local context=fis:readASCII()
        --XCLOG("OK GOT FILE TEXT:" .. context)
        local kvs = Split(context, InputFileFieldSplitter)
        local kvCount = #kvs
        for i = 1, kvCount do
        	AddSoundSelectionItem(kvs[i])
        end
    end
    
    fis=MCFileInputStream(ParticleFXInputFile)
    if fis:available() ~= 0 then
        local context=fis:readASCII()
        --XCLOG("OK GOT FILE TEXT:" .. context)
        local kvs = Split(context, InputFileFieldSplitter)
        local kvCount = #kvs
        for i = 1, kvCount do
        	AddParticleFXSelectionItem(kvs[i])
        end
    end
    
	RoleActionListNum 	= 0
	SoundListNum 		= 0
	ParticleFXListNum 	= 0
	
	RoleActionListY 	= 0
	SoundListY 			= 0
	ParticleFXListY 	= 0
end

function AddRoleActionSelectionItem(RoleActionName)
	XCLOG("OK AddRoleActionSelectionItem... RoleActionName:" .. RoleActionName)
	AddButtonView(RoleActionList, tostring(RoleActionListNum), 0, RoleActionListY, 600, 80, "OnPressSelectRoleAction", "AttrName-Bold", 30, "FFFFFFFF", false, RoleActionName, nil, nil)
	RoleActionListY = RoleActionListY + 80 + 10
	RoleActionListNum = RoleActionListNum + 1
	RoleActionList:setSize(RoleActionList:getWidth(), RoleActionList:getHeight())
end

function OnPressSelectRoleAction(self)
	HideRoleActionSelectPanel()
	local text = self:getText()
	local kv = Split(text,":")
	if kv[1] ~= nil and kv[2] ~= nil then
		RoleActionTitle:setText(text)
		CurrentSelectedRoleName 	= kv[1]
		CurrentSelectedActionName 	= kv[2]
		LoadOurTeamRoleInfo(CurrentSelectedRoleName, CurrentSelectedActionName)
		
		SetupDynamicDataTableForRoleAction(CurrentSelectedRoleName, CurrentSelectedActionName)
	end
end

SoundEffectIDTable = {}

function AddSoundSelectionItem(SoundID)
	XCLOG("OK AddRoleActionSelectionItem... SoundID:" .. SoundID)
	AddButtonView(SoundList, tostring(SoundListNum), 0, SoundListY, 600, 80, "OnPressSelectSound", "AttrName-Bold", 30, "FFFFFFFF", false, tostring(SoundListNum) .. ":" .. SoundID, nil, nil)
	SoundListY = SoundListY + 80 + 10
	SoundListNum = SoundListNum + 1
	SoundList:setSize(SoundList:getWidth(), SoundList:getHeight())
	SoundEffectIDTable[SoundID] = LoadSoundEffect("audio/SoundEffect/" .. SoundID .. ".mp3")
	RoleActionEventSoundTable[RoleActionEventSoundTableNum] = SoundID
	RoleActionEventSoundTableNum = RoleActionEventSoundTableNum + 1
end

function OnPressSelectSound(self)
	HideSoundSelectPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventPlaySound]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSelectSound fuck index .." .. index)
		return
	end
	local text = self:getText()
	local kv = Split(text,":")
	if kv[1] ~= nil and kv[2] ~= nil then
		UIEventTable[kActionEventPlaySound].Table[index].Res:setText(text)
		DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventPlaySound].EventTable[index].Res = text
		PlaySoundEffect(SoundEffectIDTable[kv[2]], false)
	end
end

function AddParticleFXSelectionItem(ParticleFXID)
	XCLOG("OK AddRoleActionSelectionItem... ParticleFXID:" .. ParticleFXID)
	AddButtonView(ParticleFXList, tostring(ParticleFXListNum), 0, ParticleFXListY, 600, 80, "OnPressSelectParticleFX", "AttrName-Bold", 30, "FFFFFFFF", false, tostring(ParticleFXListNum) .. ":" .. ParticleFXID, nil, nil)
	AddButtonView(SingleParticleFXList, tostring(SingleParticleFXListNum), 0, SingleParticleFXListY, 600, 80, "OnPressSelectSingleParticleFX", "AttrName-Bold", 30, "FFFFFFFF", false, tostring(SingleParticleFXListNum) .. ":" .. ParticleFXID, nil, nil)
	
	
	AddButtonView(OurParticleFXList, tostring(OurParticleFXListNum), 0, OurParticleFXListY, 600, 80, "OnPressSelectOurParticleFX", "AttrName-Bold", 30, "FFFFFFFF", false, tostring(OurParticleFXListNum) .. ":" .. ParticleFXID, nil, nil)
	AddButtonView(OurSingleParticleFXList, tostring(OurSingleParticleFXListNum), 0, OurSingleParticleFXListY, 600, 80, "OnPressSelectOurSingleParticleFX", "AttrName-Bold", 30, "FFFFFFFF", false, tostring(OurSingleParticleFXListNum) .. ":" .. ParticleFXID, nil, nil)
	
	
	SingleParticleFXListY = SingleParticleFXListY + 80 + 10
	SingleParticleFXListNum = SingleParticleFXListNum + 1
	SingleParticleFXList:setSize(SingleParticleFXList:getWidth(), SingleParticleFXList:getHeight())
	
	ParticleFXListY = ParticleFXListY + 80 + 10
	ParticleFXListNum = ParticleFXListNum + 1
	ParticleFXList:setSize(ParticleFXList:getWidth(), ParticleFXList:getHeight())
	
	OurSingleParticleFXListY = OurSingleParticleFXListY + 80 + 10
	OurSingleParticleFXListNum = OurSingleParticleFXListNum + 1
	OurSingleParticleFXList:setSize(OurSingleParticleFXList:getWidth(), OurSingleParticleFXList:getHeight())
	
	OurParticleFXListY = OurParticleFXListY + 80 + 10
	OurParticleFXListNum = OurParticleFXListNum + 1
	OurParticleFXList:setSize(OurParticleFXList:getWidth(), OurParticleFXList:getHeight())
	
	
	RoleActionEventParticleFXTable[RoleActionEventParticleFXTableNum] = ParticleFXID
	RoleActionEventParticleFXTableNum = RoleActionEventParticleFXTableNum + 1
end

function OnPressSelectParticleFX(self)
	HideParticleFXSelectPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventPlayParticleFX]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSelectSound fuck index .." .. index)
		return
	end
	local text = self:getText()
	local kv = Split(text,":")
	if kv[1] ~= nil and kv[2] ~= nil then
		UIEventTable[kActionEventPlayParticleFX].Table[index].Res:setText(text)
		DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventPlayParticleFX].EventTable[index].Res = text
	end
end

function OnPressSelectOurParticleFX(self)
	HideOurParticleFXSelectPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventPlayParticleFX2]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSelectSound fuck index .." .. index)
		return
	end
	local text = self:getText()
	local kv = Split(text,":")
	if kv[1] ~= nil and kv[2] ~= nil then
		UIEventTable[kActionEventPlayParticleFX2].Table[index].Res:setText(text)
		DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventPlayParticleFX2].EventTable[index].Res = text
	end
end

function ShowSinglePFXSP()
	SinglePFXSP:setHide(false)
end

function HideSinglePFXSP()
	SinglePFXSP:setHide(true)
end

function ShowOurSinglePFXSP()
	OurSinglePFXSP:setHide(false)
end

function HideOurSinglePFXSP()
	OurSinglePFXSP:setHide(true)
end

function OnPressSelectOurSingleParticleFX(self)
	HideOurSinglePFXSP()
	local index = CurrentSelectedEventObjIndex[kActionEventTotalBuf]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSelectOurSingleParticleFX fuck index .." .. index)
		return
	end
	local text = self:getText()
	
	local oldText = DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalBuf].EventTable[index].Res
	local st = Split(oldText, ",")
	if st[1] ~= nil and st[2] ~= nil then 
		text = st[1] .. "," .. text
	else
		text = -1 .. "," .. text
	end
	UIEventTable[kActionEventTotalBuf].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalBuf].EventTable[index].Res = text
end

function OnPressSelectSingleParticleFX(self)
	HideSinglePFXSP()
	local index = CurrentSelectedEventObjIndex[kActionEventTotalDamage]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSelectSound fuck index .." .. index)
		return
	end
	local text = self:getText()
	
	local oldText = DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalDamage].EventTable[index].Res
	local st = Split(oldText, ",")
	if st[1] ~= nil and st[2] ~= nil then 
		text = st[1] .. "," .. text
	else
		text = -1 .. "," .. text
	end
	UIEventTable[kActionEventTotalDamage].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalDamage].EventTable[index].Res = text
end

function OnPressSingleDamagePositionBtn(self)
	HideSingleDamagePositionPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventSingleDamage]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSingleDamagePositionBtn fuck index .." .. index)
		return
	end
	local text = self:getTag()
	UIEventTable[kActionEventSingleDamage].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventSingleDamage].EventTable[index].Res = text	
end

function OnPressOurSingleParticleFXPositionBtn(self)
	HideOurSingleParticleFXPositionPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventTotalBuf]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressOurSingleParticleFXPositionBtn fuck index .." .. index)
		return
	end
	local text = self:getTag()
	local oldText = DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalBuf].EventTable[index].Res
	local st = Split(oldText, ",")
	if st[1] ~= nil and st[2] ~= nil then 
		text = text .. "," .. st[2]
	else
		text = text .. "," .. "none"
	end
	UIEventTable[kActionEventTotalBuf].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalBuf].EventTable[index].Res = text	
end


function OnPressSingleParticleFXPositionBtn(self)
	HideSingleParticleFXPositionPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventTotalDamage]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSingleParticleFXPositionBtn fuck index .." .. index)
		return
	end
	local text = self:getTag()
	local oldText = DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalDamage].EventTable[index].Res
	local st = Split(oldText, ",")
	if st[1] ~= nil and st[2] ~= nil then 
		text = text .. "," .. st[2]
	else
		text = text .. "," .. "none"
	end
	UIEventTable[kActionEventTotalDamage].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalDamage].EventTable[index].Res = text	
	UIEventTable[kActionEventTotalDamage].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventTotalDamage].EventTable[index].Res = text	
end


function OnPressSingleBodyShakePositionBtn(self)
	HideSingleBodyShakePositionPanel()
	local index = CurrentSelectedEventObjIndex[kActionEventBodyShake]
	if index < 0 or index >= MaxUIEventNum then
		XCLOG("OK OnPressSingleBodyShakePositionBtn fuck index .." .. index)
		return
	end
	local text = self:getTag()
	XCLOG("OK XXXX TEXT:" .. text)
	UIEventTable[kActionEventBodyShake].Table[index].Res:setText(text)
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[kActionEventBodyShake].EventTable[index].Res = text	
end


function OnPressSelectRoleActionBtn(self)
	ShowRoleActionSelectPanel()
end

function OnPressSelectParticleFXBtn(self)
	ShowParticleFXSelectPanel()
end

function OnPressSelectOurParticleFXBtn(self)
	ShowOurParticleFXSelectPanel()
end

function OnPressSelectSoundBtn(self)
	ShowSoundSelectPanel()
end


function ShowRoleActionSelectPanel()
	RoleActionSelectPanel:setHide(false)
end

function HideRoleActionSelectPanel()
	RoleActionSelectPanel:setHide(true)
end

function ShowSoundSelectPanel()
	SoundSelectPanel:setHide(false)
end

function HideSoundSelectPanel()
	SoundSelectPanel:setHide(true)
end

function ShowOurParticleFXSelectPanel()
	OurParticleFXSelectPanel:setHide(false)
end

function HideOurParticleFXSelectPanel()
	OurParticleFXSelectPanel:setHide(true)
end

function ShowOurSingleParticleFXPositionPanel()
	OurSingleParticleFXPositionPanel:setHide(false)
end

function HideOurSingleParticleFXPositionPanel()
	OurSingleParticleFXPositionPanel:setHide(true)
end

function ShowParticleFXSelectPanel()
	ParticleFXSelectPanel:setHide(false)
end

function HideParticleFXSelectPanel()
	ParticleFXSelectPanel:setHide(true)
end

function ShowSingleDamagePositionPanel()
	SingleDamagePositionPanel:setHide(false)
end

function HideSingleDamagePositionPanel()
	SingleDamagePositionPanel:setHide(true)
end

function ShowSingleParticleFXPositionPanel()
	SingleParticleFXPositionPanel:setHide(false)
end

function HideSingleParticleFXPositionPanel()
	SingleParticleFXPositionPanel:setHide(true)
end

function ShowSingleBodyShakePositionPanel()
	SingleBodyShakePositionPanel:setHide(false)
end

function HideSingleBodyShakePositionPanel()
	SingleBodyShakePositionPanel:setHide(true)
end

    
    


function ActionNameToActionID(ActionName)
	if ActionName == "attack" then
		return kActionIDAttack
	elseif ActionName == "standby" then
		return kActionIDStandBy
	elseif ActionName == "burstattack" then
		return kActionIDAttack
	end
	return kActionIDNone
end

function ActionNameToEventTableActionID(ActionName)
	if ActionName == "attack" then
		return kActionIDAttack
	elseif ActionName == "standby" then
		return kActionIDStandBy
	elseif ActionName == "burstattack" then
		return kActionIDBurstAttack
	end
	return kActionIDNone
end


--kActionEventSingleDamage 	= 1
--kActionEventTotalDamage 	= 2
--kActionEventPlayParticleFX	= 3
--kActionEventPlaySound		= 4
--kActionEventBodyShake		= 5

TmpDataTableForSavingNum = 0
TmpDataTableForSaving = {}




function FindRoleIndexInTmpDataTable(RoleName)
	local maxI = TmpDataTableForSavingNum - 1
	for i = 0, maxI do
		if TmpDataTableForSaving[i] ~= nil and TmpDataTableForSaving[i].RoleName == RoleName then
			return i
		end
	end
	return nil
end

function FindActionIndexInTmpDataTable(RoleIndex, ActionName)
	local maxI = TmpDataTableForSaving[RoleIndex].ActionNum - 1
	local actionNameTable = TmpDataTableForSaving[RoleIndex].ActionName
	for i = 0, maxI do
		if actionNameTable[i] ~= nil and actionNameTable[i] == ActionName then
			return i
		end
	end
	return nil
end		
		
function SetupDynamicDataTableForRoleAction(RoleName, ActionName)
	if DynamicDataTable[RoleName] == nil then
		--XCLOG("OK IN SetupDynamicDataTableForRoleAction AAA")
		DynamicDataTable[RoleName] = {}
		DynamicDataTable[RoleName].Actions = {}
		
		TmpDataTableForSaving[TmpDataTableForSavingNum] = {}
		TmpDataTableForSaving[TmpDataTableForSavingNum].RoleName = RoleName
		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionNum = 0
		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionName = {}
		TmpDataTableForSavingNum = TmpDataTableForSavingNum + 1
	end
	
	if DynamicDataTable[RoleName].Actions[ActionName] == nil then
		--XCLOG("OK IN SetupDynamicDataTableForRoleAction BB")
		DynamicDataTable[RoleName].Actions[ActionName] = {}
		DynamicDataTable[RoleName].Actions[ActionName].Data = {}
		for i = 1, 9 do
			DynamicDataTable[RoleName].Actions[ActionName].Data[i] = {}
			DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable = {}
			for j = 0, MaxUIEventNum - 1 do
				DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j] = {}
				DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j].FrameIndex = ""
				DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j].Res		= ""
			end
		end
		DynamicDataTable[RoleName].Actions[ActionName].Data["speed"] = 0.3
		
		local RoleIndex = FindRoleIndexInTmpDataTable(RoleName)
		if RoleIndex ~= nil then
			TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = {}
			TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = ActionName
			TmpDataTableForSaving[RoleIndex].ActionNum = TmpDataTableForSaving[RoleIndex].ActionNum + 1
		end
	end
	SetupDryFramePreView(RoleName, ActionName)
	LoadDataFromDynamicDataTable()
end



function OnPressSingleDamageEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventSingleDamage
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function OnPressTotalDamageEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventTotalDamage
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end
function OnPressPlayParticleFXEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventPlayParticleFX
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end
function OnPressPlaySoundEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventPlaySound
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end
function OnPressBodyShakeEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventBodyShake
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function OnPressSingleBufEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventSingleBuf
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function OnPressTotalBufEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventTotalBuf
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function OnPressPlayParticleFX2EventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventPlayParticleFX2
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function OnPressAdditionalStatusEventObj(self)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	local EventIndex 	= tonumber(self:getTag())
	if EventIndex == nil then
		return
	end
	local EventID 				= kActionEventAdditionalStatus
	CurrentSelectedEventObjIndex[EventID] = EventIndex
	for i = 0, MaxUIEventNum - 1 do
		if i == EventIndex then
			UIEventTable[EventID].Table[i].Bg:setLineColor("FFFFFFFF")
			UIEventTable[EventID].Table[i].Slider:setFillColor("FFFFFFFF")
		else
			UIEventTable[EventID].Table[i].Bg:setLineColor("FF999999")
			UIEventTable[EventID].Table[i].Slider:setFillColor(EventColorTable[EventID])
		end
	end
end

function LoadDataFromDynamicDataTable()
	XCLOG("OK IN LoadDataFromDynamicDataTable " .. " " .. CurrentSelectedRoleName .. " " .. CurrentSelectedActionName)
	for i = 1, 9 do
		local Table = UIEventTable[i].Table
        XCLOG("OK IN LoadDataFromDynamicDataTable i=" .. i)
        if Table ~= nil then
            for j = 0, MaxUIEventNum - 1 do
                Table[j].Bg:setLineColor("FF999999")
                local tableSlot 	= DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[i].EventTable[j]
                local frameIndex 	= tableSlot.FrameIndex
                local res			= tableSlot.Res
                if frameIndex ~= nil and res ~= nil then
					XCLOG("OK IN LoadDataFromDynamicDataTable i:" .. i .. " j:" .. j .. " frameIndex:" .. frameIndex  .. " res:" .. res)
					Table[j].Frame:setText(frameIndex)
					Table[j].Res:setText(res)
					SetEventTimeLineSliderPos(i, j, frameIndex)
                end
            end
        end
		CurrentSelectedEventObjIndex[i] = -1
	end
	ActionMovingSpeedValueButton:setText(DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data["speed"])
end

function AddUIEventSlot()
	for i = 1, 9 do
		UIEventTable[i] = {}
		UIEventTable[i].Table = {}
		local ListContainer = EventListContainer[i]
		local PosX = 3
		for j = 0, MaxUIEventNum - 1 do
			local Y						= 5
			local W						= 120
			local H						= 70
			local Tag 					= tostring(j)
			local baseview			= AddView(ListContainer, Tag, PosX, Y, W, H, false, false)
			local bgview 			= AddGroupView(baseview, Tag, 0, 0, W, H, "00000000", "FF999999", false, false, false)
			local framelabelview 	= AddLabelView(baseview, Tag, 0, 0,  W, 35, 2, "AttrName-Bold", "20", "FFFFFFFF", false, "")
			local reslabelview 		= AddLabelView(baseview, Tag, 0, 35, W, 35, 2, "AttrName-Bold", "20", "FFFFFFFF", false, "")
			local buttonview		= AddButtonView(baseview, Tag, 0, 0, W, H, OnPressEventObjectFunction[i], nil, nil, nil, false, nil, nil, nil)
			ListContainer:setSize(ListContainer:getWidth(), ListContainer:getHeight())
			
			local slider 			= AddGroupView(EventMeterTimeLine[i], Tag, 0, -5, 1, 12, "FFFFFFFF", "00000000", false, false, false)
			UIEventTable[i].Table[j] 			= {}
			UIEventTable[i].Table[j].Base		= baseview
			UIEventTable[i].Table[j].Bg 		= bgview
			UIEventTable[i].Table[j].Frame		= framelabelview
			UIEventTable[i].Table[j].Res		= reslabelview
			UIEventTable[i].Table[j].Button		= buttonview
			UIEventTable[i].Table[j].Slider		= slider
			PosX = PosX + W + 6
		end
	end
end


function DelActionEvent(EventID, EventIndex)
	if CurrentSelectedRoleName == "" or CurrentSelectedRoleName == nil then
		return
	end
	UIEventTable[EventID].Table[EventIndex].Bg:setLineColor("FF999999")
	UIEventTable[EventID].Table[EventIndex].Frame:setText("")
	UIEventTable[EventID].Table[EventIndex].Res:setText("")
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[EventID].EventTable[EventIndex].FrameIndex 	= ""
	DynamicDataTable[CurrentSelectedRoleName].Actions[CurrentSelectedActionName].Data[EventID].EventTable[EventIndex].Res 			= ""	
	SetEventTimeLineSliderPos(EventID, EventIndex, "0")
	CurrentSelectedEventObjIndex[EventID] = -1
end


function OnPressDelEventButton(self)
	local EventID 	= DelEventButtonObjToEventID(self)
	local index = CurrentSelectedEventObjIndex[EventID]
	if index < 0 then
		return
	end
	DelActionEvent(EventID, index)
end



function SetupDryFramePreView(RoleName, ActionName)
	local ActionID = ActionNameToActionID(ActionName)
	XCLOG("OK IN SetupDryFramePreView  " .. RoleName .." " .. ActionName .. " " .. ActionID)
	DryFramePreviewBox:deleteAllSubView()
	
	local ActionSlot = RoleResourceTable[RoleName].Actions[ActionID]
	local W = ActionSlot.FrameWidth
	local H = ActionSlot.FrameHeight
	local aW = (60 / H) * W
	local aH = 60
	local DryFrameTable 	= ActionSlot.DryFrames
	local DryFrameTableNum 	= ActionSlot.DryFrameNum
	local WetFrameTableNum 	= ActionSlot.WetFrameNum
	local FootPosX			= (ActionSlot.FootPosX / ActionSlot.FrameWidth) * aW
	local attackTime		= tonumber(DynamicDataTable[RoleName].Actions[ActionName].Data["speed"])
	CurrentRoleActionsMaxFrames = attackTime * 30 + WetFrameTableNum
	XCLOG("OK IN SetupDryFramePreView .. CurrentRoleActionsMaxFrames:" .. CurrentRoleActionsMaxFrames)
	local imgview
	local startFrame 						= attackTime * 30
	local WetToDryIndex 					= -1
	DryFrameIndicatorTableNum 				= 0
	CurrentSelectedDryFrameIndicatorIndex 	= 0
	OnSlideKeyFrameSliderOldValue			= -1
	for i = 0, WetFrameTableNum - 1 do
		local tmpIndex = ActionSlot.WetFrames[i]
		if tmpIndex ~= WetToDryIndex then
			local x = (startFrame + i) / CurrentRoleActionsMaxFrames * 600 + 20
			AddImageView(DryFramePreviewBox, tostring(i), x - FootPosX, 0, aW, aH, false, false, false, DryFrameTable[tmpIndex])
			DryFrameIndicatorImgSrcTable[DryFrameIndicatorTableNum] = DryFrameTable[tmpIndex]
			DryFrameIndicatorTable[DryFrameIndicatorTableNum] = AddGroupView(DryFramePreviewBox, tostring(i), x, 60, 1, 100, "88888888", "00000000", false, false, false)
			DryFrameIndicatorTableNum = DryFrameIndicatorTableNum + 1
			WetToDryIndex = tmpIndex
		end
	end
end

function SetEventTimeLineSliderPos(EventID, EventIndex, FrameIndex)
	local index = tonumber(FrameIndex)
	local X 	= 0
	if index == nil or index < 0 then
		X = 0
	else
		X = FrameIndex / CurrentRoleActionsMaxFrames * 600
		if X > 600 then
			X = 600
		end
	end
	local sv = UIEventTable[EventID].Table[EventIndex].Slider
	sv:setPosition(X, sv:getY())
end

function OnPressKeyFrameSlider(self)
	KeyFramePreviewer:setHide(false)
end

function OnPressKeyFramePreviewerClose(self)
	KeyFramePreviewer:setHide(true)
end

function OnSlideKeyFrameSlider(self, value)
	if OnSlideKeyFrameSliderOldValue  == -1 then
		DryFrameIndicatorTable[0]:setFillColor("FFFFFF33")
		DryFrameIndicatorTable[0]:setSize(2, 100)
		OnSlideKeyFrameSliderOldValue = value
		return
	end
	local ActionID 			= ActionNameToActionID(CurrentSelectedActionName)
	local ActionSlot 		= RoleResourceTable[CurrentSelectedRoleName].Actions[ActionID]
	local MaxIndex			= DryFrameIndicatorTableNum - 1
	local DryFrameTable 	= ActionSlot.DryFrames
	local LastSelectedDryFrameIndicatorIndex = CurrentSelectedDryFrameIndicatorIndex
	local CurrentValue = OnSlideKeyFrameSliderOldValue + value
	if OnSlideKeyFrameSliderOldValue < CurrentValue then
		CurrentSelectedDryFrameIndicatorIndex = CurrentSelectedDryFrameIndicatorIndex - 0.3
		if CurrentSelectedDryFrameIndicatorIndex < 0 then
			CurrentSelectedDryFrameIndicatorIndex = 0
		end
--		XCLOG("OK OnSlideKeyFrameSlider .. CurrentSelectedDryFrameIndicatorIndex .. " .. CurrentSelectedDryFrameIndicatorIndex .. " VALUE:" .. value .. " DryFrameIndicatorTableNum:" .. DryFrameIndicatorTableNum)
		KeyFramePreviewImgView:setImage(DryFrameIndicatorImgSrcTable[int(CurrentSelectedDryFrameIndicatorIndex)])
	else
		CurrentSelectedDryFrameIndicatorIndex = CurrentSelectedDryFrameIndicatorIndex + 0.3
		if CurrentSelectedDryFrameIndicatorIndex > MaxIndex then
			CurrentSelectedDryFrameIndicatorIndex = MaxIndex
		end
--		XCLOG("OK OnSlideKeyFrameSlider .. CurrentSelectedDryFrameIndicatorIndex .. " .. CurrentSelectedDryFrameIndicatorIndex .. " VALUE:" .. value .. " DryFrameIndicatorTableNum:" .. DryFrameIndicatorTableNum)
		KeyFramePreviewImgView:setImage(DryFrameIndicatorImgSrcTable[int(CurrentSelectedDryFrameIndicatorIndex)])
	end
	DryFrameIndicatorTable[int(LastSelectedDryFrameIndicatorIndex)]:setFillColor("FF888888")
	DryFrameIndicatorTable[int(LastSelectedDryFrameIndicatorIndex)]:setSize(1, 100)
	DryFrameIndicatorTable[int(CurrentSelectedDryFrameIndicatorIndex)]:setFillColor("FFFFFF33")
	DryFrameIndicatorTable[int(CurrentSelectedDryFrameIndicatorIndex)]:setSize(2, 100)
	OnSlideKeyFrameSliderOldValue = CurrentValue
end

function OnPressSpeedValueConfirm(self)
	SetupDryFramePreView(CurrentSelectedRoleName, CurrentSelectedActionName)
end


function InitActionEventTable()
	for i = 0, RoleResourceTableRoleNameNum - 1 do
		local RoleName = RoleResourceTableRoleNameTable[i]
		RoleActionEventTable[RoleName] = {}
		RoleActionEventTable[RoleName].Actions = {}
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy] = {}
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy].Event = {}
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy].TotalFrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy].ActionSpeed = 0
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy].Sec1FrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDStandBy].Sec2FrameNum = 0
		
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack] = {}
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack].Event = {}
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack].TotalFrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack].ActionSpeed = 0
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack].Sec1FrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDBurstAttack].Sec2FrameNum = 0
		
		RoleActionEventTable[RoleName].Actions[kActionIDAttack] = {}
		RoleActionEventTable[RoleName].Actions[kActionIDAttack].Event = {}
		RoleActionEventTable[RoleName].Actions[kActionIDAttack].TotalFrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDAttack].ActionSpeed = 0
		RoleActionEventTable[RoleName].Actions[kActionIDAttack].Sec1FrameNum = 0
		RoleActionEventTable[RoleName].Actions[kActionIDAttack].Sec2FrameNum = 0
	end
end

function GenerateRealEventTable(RoleName, ActionName)
	if RoleName == "" or ActionName == "" then
		return false
	end
	XCLOG("ok in GenerateRealEventTable : RoleName:" .. RoleName .. " ActionName:" .. ActionName )
	local ActionID = ActionNameToEventTableActionID(ActionName)
	local ActionID2 = ActionNameToActionID(ActionName)
	local MaxFrameIndex = CurrentRoleActionsMaxFrames - 1
	if 	RoleActionEventTable[RoleName] == nil then
		return
	end
--	RoleActionEventTable[RoleName].Actions[ActionID].TotalFrameNum 	= CurrentRoleActionsMaxFrames
	RoleActionEventTable[RoleName].Actions[ActionID].ActionSpeed 	= tonumber(DynamicDataTable[RoleName].Actions[ActionName].Data["speed"])
	RoleActionEventTable[RoleName].Actions[ActionID].Sec1FrameNum 	= int(RoleActionEventTable[RoleName].Actions[ActionID].ActionSpeed * 30)
	RoleActionEventTable[RoleName].Actions[ActionID].Sec2FrameNum 	= RoleResourceTable[RoleName].Actions[ActionID2].WetFrameNum
	RoleActionEventTable[RoleName].Actions[ActionID].TotalFrameNum 	= RoleActionEventTable[RoleName].Actions[ActionID].ActionSpeed * 30 + RoleActionEventTable[RoleName].Actions[ActionID].Sec2FrameNum
	XCLOG("ok in GenerateRealEventTable : RoleActionEventTable[RoleName].Actions[ActionID].ActionSpeed:" .. RoleActionEventTable[RoleName].Actions[ActionID].ActionSpeed )
	XCLOG("ok in GenerateRealEventTable : RoleActionEventTable[RoleName].Actions[ActionID].Sec2FrameNum:" .. RoleActionEventTable[RoleName].Actions[ActionID].Sec2FrameNum )
	XCLOG("ok in GenerateRealEventTable : RoleActionEventTable[RoleName].Actions[ActionID].TotalFrameNum:" .. RoleActionEventTable[RoleName].Actions[ActionID].TotalFrameNum )
	
	for i = 0, MaxFrameIndex do
		RoleActionEventTable[RoleName].Actions[ActionID].Event[i] = nil
	end
	for i = 1, 9 do
		local EventTable = DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable
		for j = 0, MaxUIEventNum - 1 do
			local frameIndex = tonumber(EventTable[j].FrameIndex)
			if frameIndex ~= nil then
				local FrameContent 	= tostring(i)
				local ResContent	= EventTable[j].Res
				if ResContent == "" then
					ResContent = "0"
				else
					local kv = Split(ResContent, ":")
					if kv[1] ~= nil and kv[2] ~= nil then
						if i == kActionEventTotalDamage then
							local kv2 = Split(ResContent, ":")
							if kv2[1] ~= nil then
								ResContent = kv2[1]  -- 2:2|2:B-lhc-1
							end
						else
							ResContent = kv[1]
						end
					else
						ResContent = ResContent
					end
				end
				local EventContent 	= FrameContent .. ":" .. ResContent
				if RoleActionEventTable[RoleName].Actions[ActionID].Event[frameIndex] == nil then
					RoleActionEventTable[RoleName].Actions[ActionID].Event[frameIndex] = EventContent .. ";"
				else
					RoleActionEventTable[RoleName].Actions[ActionID].Event[frameIndex] = RoleActionEventTable[RoleName].Actions[ActionID].Event[frameIndex] .. EventContent .. ";"
				end
			end
		end
	end
	
	for i = 0, MaxFrameIndex do
		local str = RoleActionEventTable[RoleName].Actions[ActionID].Event[i]
		if str == nil then
			--XCLOG("[" .. RoleName .. "][" .. ActionName .. "][" .. i .. "] : " .. "NIL")
		else
			XCLOG("[" .. RoleName .. "][" .. ActionName .. "][" .. i .. "] : " .. str)
		end
	end
	return true
end


function OnPressCloseSelectPanelBtn(self)
	if self == RASP_Close then
		RASP:setHide(true)
	elseif self == SSP_Close then
		SSP:setHide(true)
	elseif self == PFXSP_Close then
		PFXSP:setHide(true)
	elseif self == SinglePFXSP_Close then
		SinglePFXSP:setHide(true)
	elseif self == OurPFXSP_Close then
		OurPFXSP:setHide(true)
	elseif self == OurSinglePFXSP_Close then
		OurSinglePFXSP:setHide(true)
	elseif self == SingleDamagePositionPanel_Close then
		SingleDamagePositionPanel:setHide(true)
	elseif self == SingleParticleFXPositionPanel_Close then
		SingleParticleFXPositionPanel:setHide(true)
	elseif self == OurSingleParticleFXPositionPanel_Close then
		OurSingleParticleFXPositionPanel:setHide(true)
	elseif self == SingleBodyShakePositionPanel_Close then
		SingleBodyShakePositionPanel:setHide(true)
	elseif self == MessageBox_Close then	
		MessageBox:setHide(true)
	end
end

MessageBoxCurrentEvent = -1
MessageBoxEventSaveDynamicDataTable = 0
MessageBoxEventLoadDynamicDataTable = 1

function ShowMessageBox(MessageBoxEventID)
	MessageBoxCurrentEvent = MessageBoxEventID
	MessageBox:setHide(false)
end

function OnPressMessageBoxConfirmBtn(self)
	MessageBox:setHide(true)
	if MessageBoxCurrentEvent == MessageBoxEventSaveDynamicDataTable then
		SaveDynamicDataTableToFile()
	elseif MessageBoxCurrentEvent == MessageBoxEventLoadDynamicDataTable then
		LoadDataToDynamicDataTable()
	end
	MessageBoxCurrentEvent = -1
end

function OnPressMessageBoxCancelBtn(self)
	MessageBox:setHide(true)
	MessageBoxCurrentEvent = -1
end

function OnPressSaveBtn(self)
	ShowMessageBox(MessageBoxEventSaveDynamicDataTable)
end

function OnPressLoadBtn(self)
	
	ShowMessageBox(MessageBoxEventLoadDynamicDataTable)
end


--TmpDataTableForSavingNum = 0
--TmpDataTableForSaving = {}

--DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j] = {}
--DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j].FrameIndex = ""
--DynamicDataTable[RoleName].Actions[ActionName].Data[i].EventTable[j].Res		= ""

	--	TmpDataTableForSaving[TmpDataTableForSavingNum] = {}
--		TmpDataTableForSaving[TmpDataTableForSavingNum].RoleName = RoleName
--		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionNum = 0
--		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionName = {}
--		
--		TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = {}
--		TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = ActionName
--		TmpDataTableForSaving[RoleIndex].ActionNum = TmpDataTableForSaving[RoleIndex].ActionNum + 1



function SaveDynamicDataTableToFile()
	local systemFile=FileOutputStream(DynamicDataTableSaveFile)
	local RoleTotalNumber = TmpDataTableForSavingNum
	
	local maxL = MaxUIEventNum - 1
	local EventFrameIndex = ""
	local EventResourceIndex = ""
	
	systemFile:writeASCII(tostring(RoleTotalNumber) .. "@")		--  write role number
	local maxI = TmpDataTableForSavingNum - 1
	for i = 0, maxI do
		local RoleName = TmpDataTableForSaving[i].RoleName
		local ActionNum = TmpDataTableForSaving[i].ActionNum
		systemFile:writeASCII(RoleName .. ":" .. tostring(ActionNum) .. "!")
		
		local maxJ = ActionNum - 1
		for j = 0, maxJ do
			local ActionName = TmpDataTableForSaving[i].ActionName[j]
			systemFile:writeASCII(ActionName .. "&")
			systemFile:writeASCII(tostring(DynamicDataTable[RoleName].Actions[ActionName].Data["speed"]) .. "&")			
			for k = 1, 9 do		-- 9 Events
				for l = 0, maxL do
					EventFrameIndex 	= DynamicDataTable[RoleName].Actions[ActionName].Data[k].EventTable[l].FrameIndex
					EventResourceIndex	= DynamicDataTable[RoleName].Actions[ActionName].Data[k].EventTable[l].Res
					if EventFrameIndex == "" then
						systemFile:writeASCII("NULL" .. "=" .. "NULL" .. "#")
					else
						systemFile:writeASCII(EventFrameIndex .. "=" .. EventResourceIndex .. "#")
					end
				end
				systemFile:writeASCII("&")
			end
			systemFile:writeASCII("!")
		end
		systemFile:writeASCII("@")
	end
	
	systemFile:outputstreamFlush()
end

--		TmpDataTableForSaving[TmpDataTableForSavingNum] = {}
--		TmpDataTableForSaving[TmpDataTableForSavingNum].RoleName = RoleName
--		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionNum = 0
--		TmpDataTableForSaving[TmpDataTableForSavingNum].ActionName = {}
--		TmpDataTableForSavingNum = TmpDataTableForSavingNum + 1
--		
--		
--		local RoleIndex = FindRoleIndexInTmpDataTable(RoleName)
--		if RoleIndex ~= nil then
--			TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = {}
--			TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = ActionName
--			TmpDataTableForSaving[RoleIndex].ActionNum = TmpDataTableForSaving[RoleIndex].ActionNum + 1
--		end


function LoadDataToDynamicDataTable()
	XCLOG("OK IN LoadDataToDynamicDataTable 1")
	local fis = MCFileInputStream(DynamicDataTableSaveFile)
	if fis:available() == 0 then
		fis = MCFileInputStream(DynamicDataTableSaveFile2)
        if fis:available() == 0 then
            return
        end
	end	
	TmpDataTableForSaving = nil
	TmpDataTableForSaving = {}
	TmpDataTableForSavingNum = 0
	local fileContent = fis:readASCII()
	local RoleTable = Split(fileContent, "@")
    --XCLOG("OK IN LoadDataToDynamicDataTable 2")
	if RoleTable[1] ~= nil then
		local RoleNum = tonumber(RoleTable[1])
		if RoleNum ~= nil then
			for i = 2, RoleNum + 1 do
                --XCLOG("OK IN LoadDataToDynamicDataTable 3")
				local RoleDataTable 	= Split(RoleTable[i], "!")
                --XCLOG("OK IN LoadDataToDynamicDataTable 4")
				local SummaryTable 		= Split(RoleDataTable[1], ":")
				local RoleName			= SummaryTable[1]
				local ActionNum			= tonumber(SummaryTable[2])
				if DynamicDataTable[RoleName] == nil then
					DynamicDataTable[RoleName] = {}
					DynamicDataTable[RoleName].Actions = {}
				end
				TmpDataTableForSaving[TmpDataTableForSavingNum] 			= {}
				TmpDataTableForSaving[TmpDataTableForSavingNum].RoleName 	= RoleName
				TmpDataTableForSaving[TmpDataTableForSavingNum].ActionNum 	= 0
				TmpDataTableForSaving[TmpDataTableForSavingNum].ActionName 	= {}
				TmpDataTableForSavingNum = TmpDataTableForSavingNum + 1
				for j = 2, 	ActionNum + 1 do
					--XCLOG("OK IN LoadDataToDynamicDataTable 5 j:" .. j)
					local ActionDataTable 	= Split(RoleDataTable[j], "&")
					local ActionName		= ActionDataTable[1]
					local Speed				= ActionDataTable[2]
					if DynamicDataTable[RoleName].Actions[ActionName] == nil then
						DynamicDataTable[RoleName].Actions[ActionName] = {}
						DynamicDataTable[RoleName].Actions[ActionName].Data = {}
					end
					local RoleIndex = FindRoleIndexInTmpDataTable(RoleName)
					if RoleIndex ~= nil then
						TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = {}
						TmpDataTableForSaving[RoleIndex].ActionName[TmpDataTableForSaving[RoleIndex].ActionNum] = ActionName
						TmpDataTableForSaving[RoleIndex].ActionNum = TmpDataTableForSaving[RoleIndex].ActionNum + 1
					end
					DynamicDataTable[RoleName].Actions[ActionName].Data["speed"] = Speed
					for k = 3, 11 do
                        --XCLOG("OK IN LoadDataToDynamicDataTable 6 k:" .. k)
                        if ActionDataTable[k] == nil then
                            ActionDataTable[k] = ""
                        end
                        local EventTable = Split(ActionDataTable[k], "#")
                        local EventID = k - 2
                        if DynamicDataTable[RoleName].Actions[ActionName].Data[EventID] == nil then
                            DynamicDataTable[RoleName].Actions[ActionName].Data[EventID] = {}
                            DynamicDataTable[RoleName].Actions[ActionName].Data[EventID].EventTable = {}
                        end

                        for l = 1, MaxUIEventNum do
                            if EventTable[l] == nil then
                                EventTable[l] = "NULL=NULL"
                            end
                            --XCLOG("OK IN LoadDataToDynamicDataTable 7 l:" .. l .. " eventstr:" .. EventTable[l])
                            local Event = Split(EventTable[l], "=")
                            local EventFrameIndex = Event[1]
                            local EventResourceIndex = Event[2]
                            local EventIndex = l - 1
                            if DynamicDataTable[RoleName].Actions[ActionName].Data[EventID].EventTable[EventIndex] == nil then
                                DynamicDataTable[RoleName].Actions[ActionName].Data[EventID].EventTable[EventIndex] = {}
                            end
                            if EventFrameIndex == "NULL" then
                            	--XCLOG("OK IN pussy RoleName:" .. RoleName .. " ActionName:" .. ActionName)
                                EventFrameIndex = ""
                            end
                            if EventResourceIndex == "NULL" then
                            	--XCLOG("OK IN pussy RoleName:" .. RoleName .. " ActionName:" .. ActionName)
                                EventResourceIndex = ""
                            end
                            DynamicDataTable[RoleName].Actions[ActionName].Data[EventID].EventTable[EventIndex].FrameIndex	= EventFrameIndex
                            DynamicDataTable[RoleName].Actions[ActionName].Data[EventID].EventTable[EventIndex].Res			= EventResourceIndex
                        end
					end
					
				end			
			
			end
		end
	end
	if CurrentSelectedRoleName ~= "" and CurrentSelectedActionName ~= "" then
		SetupDynamicDataTableForRoleAction(CurrentSelectedRoleName, CurrentSelectedActionName)
	end
end

function OnSlideEditorControlPanelSlider(button, value)
	local Y1 = EditorFrame_EditorControlPanelFrame_EditorControlPanel:getY()
	local Y2 = EditorFrame_EventMeter_Content:getY()
	
	Y1 = Y1 - value * 0.7
	Y2 = Y2 - value * 0.2
	
	if Y1 > 0 then
		Y1 = 0
	end
	if Y1 < -350 then
		Y1 = -350
	end
	if Y2 > 0 then
		Y2 = 0
	end
	if Y2 < -100 then
		Y2 = -100
	end
	
	EditorFrame_EditorControlPanelFrame_EditorControlPanel:setY(Y1)
	EditorFrame_EventMeter_Content:setY(Y2)
end




