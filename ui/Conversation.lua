-- UIGroupTemplate.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
ConversationWordSpeed = 0.09


-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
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
local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1
local TWEEN_DIR_EASEINOUT	= 2

local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

DEFAULTFONTTYPE24           = "Default-24"
DEFAULTFINTSIZE24           = 24

DEFAULTFONTTYPE30           = "Default-30"
DEFAULTFINTSIZE30           = 30

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

ColorMap = {}
ColorMap["red"] = FONT_COLOR_RED			--红色
ColorMap["yellow"] = FONT_COLOR_YELLOW		--红色
ColorMap["green"] = FONT_COLOR_GREEN		--绿色
ColorMap["orange"] = FONT_COLOR_ORANGE		--橙色
ColorMap["pink"] = FONT_COLOR_PINK			--粉色
ColorMap["purple"] = FONT_COLOR_PURPLE		--紫色
ColorMap["blue"] = FONT_COLOR_BLUE			--蓝色
ColorMap["cyan"] = FONT_COLOR_CYAN			--青色
ColorMap["white"] = FONT_COLOR_WHITE		--白色


CurrentStepId = 0
CallbackEventId = 0
CallerGroupName = ""
CurrentWordBlockIndex = 1

WordAnimationGap = ConversationWordSpeed
WordAnimationComplete = false
HideAfterClickNextButton = false
CanSpeedUp = true

AutoGotoNextEvent = false
Skipped = false

ChannelID = ""

LeftNameOriginalPosX = 0
RightNameOriginalPosX = 0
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
NeedHideTopPartAfterClick = false
LeftPartView  = nil
RightPartView = nil

function HideGroup()
	thisGroup:setHide(true)
end

function onShow()
	--NewTollGetePositionTransAction()
end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	thisGroup:addListener("NetWork")
	GeneralInitialization()
end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    TimerInitialization()
    
    ChannelID = getChannel()
--    ContentTf 				= MainView_BottomPart_Content
    LeftHeaderImageView 	= MainView_TopPart_Portrait_LeftImg
    RightHeaderImageView 	= MainView_TopPart_Portrait_RightImg

    LeftPartView  = MainView2_BottomView_LeftView
	RightPartView = MainView2_BottomView_RightView

	local skipLabelText = GetMultiLang("ml_GeneralLang&&conversation_skip")
	if skipLabelText == nil or skipLabelText == "" then
		skipLabelText = "跳过"
	end
	MainView_Skip:setText(skipLabelText .. ">>")

	LeftNameOriginalPosX = MainView_TopPart_Portrait_LeftName_Img:getX()
	RightNameOriginalPosX = MainView_TopPart_Portrait_RightName_Img:getX()
end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end

FontType = DEFAULTFONTTYPE30
FontSize = DEFAULTFINTSIZE30

function onEvent(msgid, is)
	ToggleButtonClickSound(true)
   	if msgid == EVENT_SHOW_CONVERSATION_WITHID then 
   		FontType = DEFAULTFONTTYPE30
		FontSize = DEFAULTFINTSIZE30                                  
		--开始显示剧情对话
   		XCLOG("OK IN onEvent ID :  EVENT_SHOW_CONVERSATION_WITHID")
   		--带头像的对话
   		XCLOG( "Receive EVENT_SHOW_CONVERSATION_WITHID")
   		Skipped = false
   		MainView_WholeBlackPart:setHide(true)
   		WordAnimationGap = ConversationWordSpeed
   		CurrentStepId		= is:readInt()
   		CallerGroupName 	= is:readUTF8()
   		CallbackEventId 	= is:readInt()
   		NeedHideTopPartAfterClick = is:readBool()
   		AutoGotoNextEvent	= is:readBool()
   		
   		XCLOG( "ColorMap : " .. json4lua_encode( ColorMap ) )
		ContentTf = MainView_BottomPart_Content
		ShowStep()   		
		
		CanSpeedUp = true
   		ShouldClearAfterClickNextButton = true
   		MainView_BottomPart:setHide( false )
   		thisGroup:setHide( false )
   		MainView_GoToNextStepButton:setHide( false )
   		
   	elseif msgid == EVENT_SHOW_CONVERSATION then                                      --显示剧情对话 
   		XCLOG( "ReceiveEvent EVENT_SHOW_CONVERSATION") 
   		FontType = DEFAULTFONTTYPE30
		FontSize = DEFAULTFINTSIZE30  
   		XCLOG("OK IN onEvent ID :  EVENT_SHOW_CONVERSATION")                                  
   		WordAnimationGap = ConversationWordSpeed 
   		MainView_WholeBlackPart:setHide(true)
   		MainView_TopPart:setHide(true)
   		MainView_BottomPart:setHide(false)
   	 	LeftHeaderImageView:setHide(true)
    	RightHeaderImageView:setHide(true)
   		thisGroup:setHide( false )
   		
   	elseif msgid == EVENT_CLEAR_CONVERSATION then										-- 清空人物肖像 和 文字框
   		XCLOG( "ReceiveEvent EVENT_CLEAR_CONVERSATION") 
   		FontType = DEFAULTFONTTYPE30
		FontSize = DEFAULTFINTSIZE30
		CurrentStepId = 0
		CallbackEventId = 0
		CallerGroupName = ""
		CurrentWordBlockIndex = 1
		NeedHideTopPartAfterClick = false
		HideAfterClickNextButton = true
		CanSpeedUp = true
	
		ContentTf:rtClear()
		LeftHeaderImageView:setHide( true )
		RightHeaderImageView:setHide( true )
		MainView_WholeBlackPart:setHide( true )
		MainView_TopPart:setHide(true)
		   		
   	elseif msgid == EVENT_HIDE_CONVERSATION then                                      --隐藏剧情对话
   		XCLOG("OK IN onEvent ID :  EVENT_HIDE_CONVERSATION")
   		XCLOG( "Receive EVENT_HIDE_CONVERSATION")
   		Clear()
   		HideSkipControl()
   		thisGroup:setHide( true )
   		
   	elseif msgid == EVENT_SHOW_CONVERSATION_WITHOUT_HEADER then                       --显示剧情对话，背景全黑，只有文字
   		FontType = DEFAULTFONTTYPE30
		FontSize = DEFAULTFINTSIZE30
   		--不带头像的对话
   		XCLOG( "Receive EVENT_SHOW_CONVERSATION_WITHOUT_HEADER")
   		Skipped = false
   		CurrentStepId = is:readInt()
   		CallerGroupName = is:readUTF8()
   		CallbackEventId = is:readInt()
   		WordAnimationGap = is:readFloat()
   		CanSpeedUp = is:readBool()
   		HideAfterClickNextButton = is:readBool()
   		AutoGotoNextEvent	= is:readBool()
   		XCLOG( "CurrentStepId : " .. CurrentStepId )
   		XCLOG( "CallerGroupName : " .. CallerGroupName )
   		XCLOG( "CallbackEventId : " .. CallbackEventId )
   		
   	
   		XCLOG( "ColorMap : " .. json4lua_encode( ColorMap ) )
   		ContentTf = MainView_WholeBlackPart_Content
   		LeftHeaderImageView:setHide( true )
		RightHeaderImageView:setHide( true )
		MainView_WholeBlackPart:setHide( false )
		thisGroup:setHide( false )
		MainView_GoToNextStepButton:setHide( false )
   		ShowStep()

   	elseif msgid == EVENT_SHOW_TOLLGATE_CONVERSATION then
   		XCLOG( "Receive EVENT_SHOW_TOLLGATE_CONVERSATION")
   		WordAnimationGap = ConversationWordSpeed
   		FontType = DEFAULTFONTTYPE24
		FontSize = DEFAULTFINTSIZE24
   		CurrentStepId		= is:readInt()
   		CallerGroupName 	= is:readUTF8()
   		CallbackEventId 	= is:readInt()
   		NeedHideTopPartAfterClick = is:readBool()
   		AutoGotoNextEvent	= is:readBool()
   		CanSpeedUp          = true
   		ContentTf = MainView2_BottomView_RichTextView_Content

		ShowStep2()
   		ShowTollGateConversation()
   		NewTollGetePositionTransAction()
   		

   	elseif msgid == EVENT_HIDE_TOLLGATE_CONVERSATION then
   		HideTollGateConversation()
   		
   	elseif msgid == EVENT_SHOW_SKIP_STORYLINE_BUTTON_IN_CONVERSATION then
   		ShowSkipControl()
   		
   	elseif msgid == EVENT_HIDE_SKIP_STORYLINE_BUTTON_IN_CONVERSATION then
   		HideSkipControl()
   	
   	elseif msgid == EVENT_GAME_LOG_OUT then
		Clear()
   		HideSkipControl()
   		thisGroup:setHide( true )
   		
    end
end

--显示下一步的预处理；判断剧情是否已经结束
function ShowNextStep()
--	WordAnimationGap = ConversationWordSpeed
--	WordBlockShownCache = nil
--	WordBlockShownCache = {}
--	local json = DataCenterGetUserArchiveObjectString( "sub_conversation&&" .. CurrentStepId .. "&&nextStepId")
--	if json~=nil then
--		CurrentStepId = json4lua_decode( json )
--		if CurrentStepId~=-1 then
--			XCLOG( "NextStep id is " .. CurrentStepId )
--			ShowStep( CurrentStepId )
--		else
--			sendEvent( CallbackEventId, nil , CallerGroupName )
--			thisGroup:setHide( true )
--		end
--	else
		--整个剧情对话结束，发事件回去
		if NeedHideTopPartAfterClick == true then
			MainView_TopPart:setHide(true)
		end
		if CallbackEventId ~= 0 then
			local bos = ByteArrayOutputStream()
			bos:writeUTF8(thisGroup:getID())
			local bis = OutputStreamToInputStream(bos)
			sendEvent( CallbackEventId, bis , CallerGroupName )
		end
		if HideAfterClickNextButton==true then
			Clear()
		end
--	end
end



function Clear()
	CurrentStepId = 0
	CallbackEventId = 0
	CallerGroupName = ""
	CurrentWordBlockIndex = 1
	NeedHideTopPartAfterClick = false
	HideAfterClickNextButton = true
	CanSpeedUp = true
	
	ContentTf:rtClear()
	LeftHeaderImageView:setHide( true )
	RightHeaderImageView:setHide( true )
	MainView_WholeBlackPart:setHide( true )
	MainView_GoToNextStepButton:setHide( true )
end

--显示当前步骤
function ShowStep( )
	local json = DataCenterGetUserArchiveObjectString( "sub_conversation&&" .. CurrentStepId )
	XCLOG( "CurrentStep info : " .. json )
	local currInfo = json4lua_decode( json )
	
	CurrentStepContentInfos = nil
	CurrentStepContentInfos = {}
	CurrentWordBlockIndex = 1
	local currStepKeyInfos = currInfo.talkContentArray
	WordBlockLength = #currStepKeyInfos
	local tmpColorName = nil
	for i=1, WordBlockLength do
		CurrentStepContentInfos[i] = {}
		CurrentStepContentInfos[i]["key"] = currStepKeyInfos[i][1]
		tmpColorName = currStepKeyInfos[i][2]
		XCLOG( "tmpColorName : " .. tmpColorName)
		CurrentStepContentInfos[i]["color"] = ColorMap[ tmpColorName ]
		CurrentStepContentInfos[i]["customType"] = currStepKeyInfos[i][3]
	end
	XCLOG( "CurrentStepContentInfos : " .. json4lua_encode( CurrentStepContentInfos ) )
	ContentTf:rtClear()
	if IsYNPlatformChannel() then
		ShowAllWordTogether()
	else
		ShowNextWordBlock()	
	end
	SetHeaderImage( currInfo.talkPortraitImgSrc, currInfo.talkPortraitImgPos, currInfo.talkPortraitImgType )
end


--显示图像
function SetHeaderImage( imageSrc, positionType, imgType )
	XCLOG("OK IN SetHeaderImage imageSrc:" .. imageSrc)
	if positionType == 2 then
		LeftHeaderImageView:setHide(true)
		RightHeaderImageView:setHide(true)
		return
	end
	
    MainView_TopPart:setHide(false)
    local topPartWidth = MainView_TopPart:getWidth()
    local topPartHeight = MainView_TopPart:getHeight()
    local fullSrc = nil
	local offsetX = 0
	local offsetY = 0
	local imageWidth = 0
	local imageHeight = 0
	local NameImgFile   = ""
	local NameImgW		= 0
	local NameImgH		= 0
    if imgType == 1 then
    	imageWidth 		= 297
    	imageHeight 	= 375
    	fullSrc = "png/ui/windows/Conversation/" .. imageSrc
    else
    	--直接获取已有卡牌的半身像
    	fullSrc = "png/role/" .. RoleResIDFilter(imageSrc) .. "/portrait/" .. "1.png"
		local ImageInfoStr = DataCenterGetUserArchiveObjectString( "profile_info&&" .. RoleResIDFilter(imageSrc) );
	    if ImageInfoStr ~= nil then
	    	ImageInfo = json4lua_decode( ImageInfoStr )
	    	imageWidth 		= ImageInfo.width
	    	imageHeight 	= ImageInfo.height
			offsetX 		= ImageInfo.x_offset
			offsetY			= ImageInfo.y_offset
			
			if ImageInfo.charNameFile ~= nil then
				NameImgFile		= "png/ui/roleInfo/" .. tostring(ImageInfo.charNameFile)
				NameImgW		= ImageInfo.charNameWidth
				NameImgH		= ImageInfo.charNameHeight
			end
	    end	    
    end
    thisGroup:RetainDynamicImage(fullSrc)
    thisGroup:RetainDynamicImage(NameImgFile)
	if positionType == 0 then
		LeftHeaderImageView:setHide( false )
		RightHeaderImageView:setHide( true )
		LeftHeaderImageView:setSize( imageWidth, imageHeight )
		LeftHeaderImageView:setPosition((640 - imageWidth) - (offsetX + 120), offsetY)
		LeftHeaderImageView:setImage( fullSrc )
		
		MainView_TopPart_Portrait_RightName_Img:setImage(NameImgFile)
		MainView_TopPart_Portrait_RightName_Img:setSize(NameImgW, NameImgH)
		MainView_TopPart_Portrait_RightName_Img:setX(MainView_TopPart_Portrait_RightName:getWidth() - NameImgW)

		MainView_TopPart_Portrait_LeftName:setHide(true)
		if NameImgFile ~= "" then
			MainView_TopPart_Portrait_RightName:setHide(false)
		else
			MainView_TopPart_Portrait_RightName:setHide(true)
		end
	elseif positionType == 1 then
		RightHeaderImageView:setHide( false )
		LeftHeaderImageView:setHide( true )
		RightHeaderImageView:setSize( imageWidth, imageHeight )
		RightHeaderImageView:setPosition(offsetX + 120, offsetY)
		RightHeaderImageView:setImage( fullSrc )
		
		MainView_TopPart_Portrait_LeftName_Img:setImage(NameImgFile)
		MainView_TopPart_Portrait_LeftName_Img:setSize(NameImgW, NameImgH)
		MainView_TopPart_Portrait_LeftName_Img:setX(0)
		if NameImgFile ~= "" then
			MainView_TopPart_Portrait_LeftName:setHide(false)
		else
			MainView_TopPart_Portrait_LeftName:setHide(true)
		end
		MainView_TopPart_Portrait_RightName:setHide(true)
	end
	
	
end

--提示玩家点击继续
function ShowClickTip()
	XCLOG( "Show Conversation Click Tip")
end

--事件处理：加速、进行下一步
function OnGoToNextStepButtonPressed( self )
	if Skipped == true then
		return
	end
	XCLOG("OK IN OnGoToNextStepButtonPressed ...")
	--动画没显示完，则加速
	if WordAnimationComplete==false then
		XCLOG( "Speed up conversation")
		if CanSpeedUp==true then
			WordAnimationGap = 0
			WordAnimationComplete = true
		end
	else
		--动画显示完后跳转到下一个Step
		XCLOG( "On Show Next Step Pressed")
		WordAnimationComplete = false
		ShowNextStep()
	end
	
end

-- *************************************************
-- 文字显示处理
-- *************************************************

--一次性把所有文字显示出来
function ShowAllWordTogether()
	XCLOG( "Enter ShowAllWordTogether")
	ContentTf:rtClear()
	local currWordBlockStr = ""
	for i=1,WordBlockLength do
		local currWordBlockStr = GetMultiLang( "ml_Conversation&&" .. CurrentStepContentInfos[i]["key"] )
		ContentTf:rtAppendText( " "..currWordBlockStr , FontType, FontSize , CurrentStepContentInfos[i]["color"] )
	end

	--当前step所有文字显示完，提示玩家点击屏幕
	WordAnimationComplete = true
	if AutoGotoNextEvent == true then
		OnGoToNextStepButtonPressed()
	end
	ShowClickTip()
end

CurrentWordStr = nil
CurrentWordStrHashKey = 0
CurrentWordShowIndex = 1
CurrentWordShowMaxIndex = 0
WordBlockShownCache = {}
function ShowNextWordBlock()
	CurrentWordShowIndex = 1
	XCLOG( "CurrentWordKey : " .. CurrentStepContentInfos[CurrentWordBlockIndex]["key"])
	if CurrentStepContentInfos[CurrentWordBlockIndex]["customType"]==nil then
		CurrentWordStr = GetMultiLang( "ml_Conversation&&" .. CurrentStepContentInfos[CurrentWordBlockIndex]["key"] )
		CurrentWordStrHashKey = SBMInsertNewString(CurrentWordStr)
		CurrentWordShowMaxIndex = SBMGetStringCellLength(CurrentWordStrHashKey)
	else
		if CurrentStepContentInfos[CurrentWordBlockIndex]["customType"]=="userName" then
			local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&customName")
			local userName = json4lua_decode( json )
			if userName==nil or userName=="" then
				userName = "少侠"
			end
			CurrentWordStr = GetMultiLang2( "ml_Conversation&&" .. CurrentStepContentInfos[CurrentWordBlockIndex]["key"], 1, userName )		
			CurrentWordStrHashKey = SBMInsertNewString(CurrentWordStr)
			CurrentWordShowMaxIndex = SBMGetStringCellLength(CurrentWordStrHashKey)
		end
	end
	
	XCLOG( "CurrentWordStr : " .. CurrentWordStr )
	WordBlockShownCache[CurrentWordBlockIndex] ={}
	WordBlockShownCache[CurrentWordBlockIndex]["words"] = ""
	WordBlockShownCache[CurrentWordBlockIndex]["color"] = CurrentStepContentInfos[CurrentWordBlockIndex]["color"]

	if ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
		AppendSingleNSMChar()
	else
		AppendSingleChar()
	end
end

function AppendSingleNSMChar()
	XCLOG( "ok in AppendSingleNSMChar ... CurrentWordShowIndex before append : " .. CurrentWordShowIndex )
	local hashKey = SBMNewCellString(CurrentWordStrHashKey, 0, CurrentWordShowIndex)
	
	if CurrentWordShowIndex > CurrentWordShowMaxIndex then
		--当前区块的文字已经显示完
		CurrentWordBlockIndex = CurrentWordBlockIndex + 1
		if CurrentWordBlockIndex <= WordBlockLength then
			--显示下一个文字区块
			MainView:setDelayEvent( WordAnimationGap, "ShowNextWordBlock", 0 )
		else
			--当前step所有文字显示完，提示玩家点击屏幕
			WordAnimationComplete = true
			if AutoGotoNextEvent == true then
				OnGoToNextStepButtonPressed()
			end
			ShowClickTip()
		end
		return
	end

	ContentTf:rtClear()
	ContentTf:rtAppendNSMText(hashKey, FontType, FontSize , "ffffffff")
	-- for i=1, CurrentWordBlockIndex do
	-- 	ContentTf:rtAppendText( WordBlockShownCache[i]["words"] , FontType, FontSize , WordBlockShownCache[i]["color"] )
	-- end
	CurrentWordShowIndex = CurrentWordShowIndex + 1
	MainView:setDelayEvent( WordAnimationGap, "AppendSingleNSMChar", 0 )
end

function AppendSingleChar()
	XCLOG( "CurrentWordShowIndex before append : " .. CurrentWordShowIndex )
	local currChar = subString( CurrentWordStr, CurrentWordShowIndex-1, CurrentWordShowIndex )
	XCLOG( "Current Char : " .. currChar )
	if currChar=="" then
		--当前区块的文字已经显示完
		CurrentWordBlockIndex = CurrentWordBlockIndex + 1
		if CurrentWordBlockIndex<=WordBlockLength then
			--显示下一个文字区块
			MainView:setDelayEvent( WordAnimationGap, "ShowNextWordBlock", 0 )
		else
			--当前step所有文字显示完，提示玩家点击屏幕
			WordAnimationComplete = true
			if AutoGotoNextEvent == true then
				OnGoToNextStepButtonPressed()
			end
			ShowClickTip()
		end
		return
	end
	XCLOG("ok in AppendSingleChar .. before append Str:" .. WordBlockShownCache[CurrentWordBlockIndex]["words"])
	WordBlockShownCache[CurrentWordBlockIndex]["words"] = WordBlockShownCache[CurrentWordBlockIndex]["words"] .. currChar
	XCLOG("ok in AppendSingleChar .. currStr:" .. WordBlockShownCache[CurrentWordBlockIndex]["words"])
	ContentTf:rtClear()
	for i=1, CurrentWordBlockIndex do
		ContentTf:rtAppendText( WordBlockShownCache[i]["words"] , FontType, FontSize , WordBlockShownCache[i]["color"] )
	end
	CurrentWordShowIndex = CurrentWordShowIndex + 1
--	XCLOG( "CurrentWordShowIndex after append : " .. CurrentWordShowIndex )
	MainView:setDelayEvent( WordAnimationGap, "AppendSingleChar", 0 )
end

-- *************************************************
-- 只有文字没有头像的显示处理
-- *************************************************



function OnPressSkipStoryLine(self)
	XCLOG("OK IN OnPressSkipStoryLine .. ")
	if CallerGroupName == "" then
		XCLOG("OK IN OnPressSkipStoryLine .. early returned.")
		return
	end
	-- sendBuiltInStatEvent(60000) -- 60000为新手剧情跳过的统计事件ID
	SendGuideStepEvent()		--统计每一步跳过的次数
	SendGuideStepEvent()			--每一步向导跳过的次数
	Skipped = true
	sendEvent(EVENT_STORY_MANAGER_SKIP, nil, CallerGroupName, true)
	local bos = ByteArrayOutputStream()
	bos:writeUTF8(thisGroup:getID())
	local bis = OutputStreamToInputStream(bos)
	if CallbackEventId ~= 0 then
		sendEvent(CallbackEventId, bis, CallerGroupName)
	end
end

GuideEventTable = {}
GuideEventTable["10018"] = 782	--老夫重见天日，必要铲除东方老贼，夺回日月神教，以消老夫心头之恨；东方老贼给我滚出来！
GuideEventTable["10019"] = 783	--呵呵。。。
GuideEventTable["10020"] = 784	--我看你们是不见棺材不掉泪
GuideEventTable["10021"] = 785	--，吸心大法。。。
GuideEventTable["10029"] = 786	--哈哈哈哈，我已练就宝典神功，你这是自寻死路！看我葵花无影针！
GuideEventTable["10032"] = 787	--爹。。。。。。。东方老贼我跟你拼了!
GuideEventTable["10035"] = 788	--敢伤我盈盈， 看招！ 独孤九剑！
GuideEventTable["10037"] = 789	--【主角名称】，我已决定退出江湖，东方虽败，但魔教还在，江湖上还有很多事情等着你去行侠仗义。我会让我的师妹xxx跟随你。愿你早日成为一代大侠！
GuideEventTable["10038"] = 790	--少侠，我是令狐师妹，今后我会伴你闯荡江湖
--统计向导剧情每一步跳过的次数
function SendGuideStepEvent()
	if GuideEventTable[tostring(conversationId)]~=nil then
		XCLOG( "send conversationId : " .. conversationId )
		sendBuiltInStatEvent( GuideEventTable[tostring(conversationId)] )
	end
end

function ShowSkipControl()
	MainView_SkipStoryLine:setHide(false)
    MainView_Skip:setHide(false)
end

function HideSkipControl()
	MainView_SkipStoryLine:setHide(true)
    MainView_Skip:setHide(true)
end


GuideEventTable = {}
GuideEventTable["10018"] = 783	--老夫重见天日，必要铲除东方老贼，夺回日月神教，以消老夫心头之恨；东方老贼给我滚出来！
GuideEventTable["10019"] = 785	--呵呵。。。
GuideEventTable["10020"] = 787	--我看你们是不见棺材不掉泪
GuideEventTable["10021"] = 789	--，吸心大法。。。
GuideEventTable["10029"] = 791	--哈哈哈哈，我已练就宝典神功，你这是自寻死路！看我葵花无影针！
GuideEventTable["10032"] = 793	--爹。。。。。。。东方老贼我跟你拼了!
GuideEventTable["10035"] = 795	--敢伤我盈盈， 看招！ 独孤九剑！
GuideEventTable["10037"] = 797	--【主角名称】，我已决定退出江湖，东方虽败，但魔教还在，江湖上还有很多事情等着你去行侠仗义。我会让我的师妹xxx跟随你。愿你早日成为一代大侠！
GuideEventTable["10038"] = 799	--少侠，我是令狐师妹，今后我会伴你闯荡江湖
--统计向导剧情每一步跳过的次数
function SendGuideStepEvent()
	if GuideEventTable[tostring(CurrentStepId)]~=nil then
		XCLOG( "send conversationId skip: " .. CurrentStepId )
		sendBuiltInStatEvent( GuideEventTable[tostring(CurrentStepId)] )
	end
end




-- ********************************************************************************
-- ********************************************************************************
-- ********************************************************************************
-- ********************************************************************************
--显示新关卡对话剧情
function ShowTollGateConversation()
	MainView:setHide(true)
	MainView2:setHide(false)
end

--隐藏新关卡对话剧情
function HideTollGateConversation()
	MainView:setHide(false)
	MainView2:setHide(true)
	LeftPartView:setHide(true)
end

--缓动动画
function NewTollGetePositionTransAction()
	RightPartViewPositionTrans()
end
function LeftpartViewPositionTrans()
	local fx = LeftPartView:getX()
	local fy = LeftPartView:getY()
	
	LeftPartView:setY(fy + LeftPartView:getHeight())
	LeftPartView:setHide(false)
	LeftPartView:setPositionTrans(fx,fy+LeftPartView:getHeight(),fx,fy,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "OnLeftPartViewAnimitionComplete", 0.5)
end
function OnLeftPartViewAnimitionComplete()
	if IsYNPlatformChannel() then
		ShowAllWordTogether()
	else
		ShowNextWordBlock()
	end

	
end
function RightPartViewPositionTrans()
	local fx = RightPartView:getX()
	local fy = RightPartView:getY()
	RightPartView:setX(fx + RightPartView:getWidth())
    RightPartView:setPositionTrans(fx+RightPartView:getWidth(),fy,fx,fy,TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_SEPERATE_PART_DURATION, HIDE_BLACK_SCREEN_DELAY, "", "", "LeftpartViewPositionTrans", 0.5)
end

function ShowStep2()
	local json = DataCenterGetUserArchiveObjectString( "sub_conversation&&" .. CurrentStepId )
	XCLOG( "CurrentStep info : " .. json )
	local currInfo = json4lua_decode( json )
	
	CurrentStepContentInfos = nil
	CurrentStepContentInfos = {}
	CurrentWordBlockIndex = 1
	local currStepKeyInfos = currInfo.talkContentArray
	WordBlockLength = #currStepKeyInfos
	local tmpColorName = nil
	for i=1, WordBlockLength do
		CurrentStepContentInfos[i] = {}
		CurrentStepContentInfos[i]["key"] = currStepKeyInfos[i][1]
		tmpColorName = currStepKeyInfos[i][2]
		XCLOG( "tmpColorName : " .. tmpColorName)
		CurrentStepContentInfos[i]["color"] = ColorMap[ tmpColorName ]
		CurrentStepContentInfos[i]["customType"] = currStepKeyInfos[i][3]
	end
	XCLOG( "CurrentStepContentInfos : " .. json4lua_encode( CurrentStepContentInfos ) )
	ContentTf:rtClear()
	--ShowNextWordBlock()
	XCLOG( "ok in ShowStep2 CurrentStepContentInfos : " .. tostring(currInfo.talkPortraitImgSrc) )
	local imgSrc = Split(currInfo.talkPortraitImgSrc, "|")
	SetHeaderImage2( imgSrc[1])
	SetHeaderName( imgSrc[2] )

end

function SetHeaderImage2( imageSrc )
	XCLOG("OK IN SetHeaderImage2 imageSrc:" .. imageSrc)
	if imageSrc == nil then
		return
	end

	local fullSrc = nil
	--imageSrc = "ouyangfeng5"
    fullSrc = "png/role/" .. RoleResIDFilter(imageSrc) .. "/portrait/" .. "1.png"
	thisGroup:RetainDynamicImage(fullSrc)
	MainView2_BottomView_RightView_Portrait:setImage(fullSrc)
	HeaderImageViewSetting( imageSrc , scale )
    

    
end

function HeaderImageViewSetting( imageSrc )
	local profileJson = DataCenterGetUserArchiveObjectString("profile_info&&" .. RoleResIDFilter(imageSrc) )
	if profileJson == nil then
		return
	end
	local profileData = json4lua_decode(profileJson)
	XCLOG("图片信息："..json4lua_encode(profileData))

	local sizeX = profileData.width
	local sizeY = profileData.height
	local offsetX = profileData.x_offset
	local offsetY = profileData.y_offset
	MainView2_BottomView_RightView:setSize(640,620)
	MainView2_BottomView_RightView:setRenderScaleAnchor(ANCHOR_CENTER)
	MainView2_BottomView_RightView:setRenderScale(0.6)

	MainView2_BottomView_RightView:setX(156)
	MainView2_BottomView_RightView:setY(384)

	MainView2_BottomView_RightView_Portrait:setSize(sizeX,sizeY)
	MainView2_BottomView_RightView_Portrait:setX(offsetX)
	MainView2_BottomView_RightView_Portrait:setY(offsetY)
end

function SetHeaderName( cardid )
	if cardid == nil then
		return
	end
	local ImageInfoStr = DataCenterGetUserArchiveObjectString( "card_base&&" .. cardid .. "&&name")
	local ImageInfo = nil
	local name = nil

	if ImageInfoStr ~= nil then
	    name = json4lua_decode( ImageInfoStr )
	end
	local nameStr = name..":"
	MainView2_BottomView_LeftView_Name:setText(nameStr)
end


function Split(szFullString, szSeparator)  
	local nFindStartIndex = 1  
	local nSplitIndex = 1  
	local nSplitArray = {}  
	while true do  
   		local nFindLastIndex = string.find(szFullString, szSeparator, nFindStartIndex)  
   		if not nFindLastIndex then  
    		nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, string.len(szFullString))  
    		break  
   		end  
   		nSplitArray[nSplitIndex] = string.sub(szFullString, nFindStartIndex, nFindLastIndex - 1)  
   		nFindStartIndex = nFindLastIndex + string.len(szSeparator)  
   		nSplitIndex = nSplitIndex + 1  
	end  
	return nSplitArray  
end  

function OnGoToNextStepButton2Pressed( self )
	XCLOG("xxxxxxxxxxxxxxxxxxxxxxxxx OK IN OnGoToNextStepButtonPressed ...")
	--动画没显示完，则加速
	if WordAnimationComplete==false then
		XCLOG( "Speed up conversation")
		if CanSpeedUp==true then
			WordAnimationGap = 0
			WordAnimationComplete = true
		end
	else
		--动画显示完后跳转到下一个Step
		XCLOG( "On Show Next Step Pressed")
		WordAnimationComplete = false
		ShowNextStep2()
	end
end


function ShowNextStep2()
	--整个剧情对话结束，发事件回去
	
	if CallbackEventId ~= 0 then
		XCLOG("发事件回去")
		local bos = ByteArrayOutputStream()
		bos:writeUTF8(thisGroup:getID())
		local bis = OutputStreamToInputStream(bos)
		XCLOG("名字:"..CallerGroupName)
		XCLOG("事件Id:"..CallbackEventId)
		sendEvent( CallbackEventId, bis , CallerGroupName )
	end
end







