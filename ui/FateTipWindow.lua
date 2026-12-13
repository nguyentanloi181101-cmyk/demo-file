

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

end

function onHide()
    StoneTimerDisableTimer(ActionMainTimer)
end

function onLoad()
	GeneralInitialization()

end


function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()

    FateTipView = MainWindow_FateTipView
    FateTipListView = MainWindow_FateTipView_FateTipSmallView_ListView


    TimerInitialization()

end


function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_SHOW_FATE_TIP then
        XCLOG(" onEvent  EVENT_SHOW_FATE_TIP")
        ShowFateTip(is)
    end
end


HeroXMLInfo = nil
function ShowFateTip( is )
    thisGroup:setHide(false)
    FateTipView:setHide(false)

    local id = is:readUTF8()
    HeroXMLInfo = GetDataCenterInfoTool("card_base", id)

    FateTipListView:deleteAllSubView()
    FateTipListView:setHide(false)

    local offY = 30

    XCLOG("HeroXMLInfo.cid : " .. tostring(HeroXMLInfo.cid))
    local relationshipIndex = GetDataCenterInfoTool("card_relationship_index", HeroXMLInfo.cid .. "&&indexID")
    XCLOG("relationshipIndex : " .. tostring(json4lua_encode(relationshipIndex)))
    if (relationshipIndex ~= nil) then
        local len = #relationshipIndex
        local relationshipData = nil
        for i=1, len do
            relationshipData = GetDataCenterInfoTool("card_relationship", relationshipIndex[i])

            if (relationshipData ~= nil) then
                offY = AddOneHeroRelationship(relationshipData, offY)

                offY = offY + 10
            end
        end
    end


    local specialEquip = GetDataCenterInfoTool("card_base", HeroXMLInfo.id .. "&&specialEquip")
    local len = #specialEquip
    local heroTrump = nil

    for i=1, len do
        XCLOG("specialEquip : " .. json4lua_encode(specialEquip[i]))
        heroTrump = specialEquip[i]
        if (heroTrump[1] ~= 0) then

            offY = AddOneHeroTrumpInfo(heroTrump, offY)

            offY = offY + 10
        end
    end


    offY = offY + 10

    FateTipListView:setSize(FateTipListView:getWidth(), FateTipListView:getHeight())

end

function AddOneHeroRelationship(relationshipData, offY)

    local fontColor = FONT_COLOR_WHITE
    local relationshipStr = GetHeroRelationshipStr(relationshipData)
    AddLabelView( FateTipListView, "wayLabel", 17, offY, 60, 20, AlignLeft,"Default-22", 22, fontColor, false, CombinationStrByBracket( relationshipData.teamName ) )

    offY = offY + 25

    local tmpRt = AddRichTextView( FateTipListView, "des", 28, offY-2, 440, 0, true,"Default-20", 20, fontColor, false, relationshipStr)
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( relationshipStr, "Default-20", 20, fontColor)
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    return offY + textHeight

end


function AddOneHeroTrumpInfo(heroTrump, offY)

    local fontColor = FONT_COLOR_WHITE
    local equip2Name = GetDataCenterInfoTool("item_base", heroTrump[1] .. "&&name")
    local attribInfo = GetAttribAllInfo(heroTrump[2], heroTrump[3])
    local trumpStr = GetMultiLang("ml_EndBattleWindow&&equipOpen") .. equip2Name .. ", " .. attribInfo


    -- local equip2Name = GetDataCenterInfoTool("item_base", heroTrump[1] .. "&&name")

    AddLabelView( FateTipListView, "wayLabel", 17, offY, 60, 20, AlignLeft,"Default-22", 22, fontColor, false, CombinationStrByBracket( equip2Name ) )

    offY = offY + 25

    local tmpRt = AddRichTextView( FateTipListView, "des", 28, offY-2, 440, 0, true,"Default-20", 20, fontColor, false, trumpStr)
    tmpRt:rtClear()
    local textHeight = tmpRt:rtAppendText( trumpStr, "Default-20", 20, fontColor)
    tmpRt:setSize(tmpRt:getWidth(), textHeight)

    return offY + textHeight

end

function GetHeroRelationshipStr(data)

    local relationshipStr = GetMultiLang("ml_FateTipWindow&&and")
    local cids = data.co_cid
    local len = #cids
    local tmpStr = nil



    for i=1, len do

        tmpStr = GetDataCenterInfoTool("card_cid_2_id", cids[i] .. "&&cardName")
        if (tmpStr ~= nil) then
            relationshipStr = relationshipStr .. tmpStr

            if (i ~= len) then
                relationshipStr = relationshipStr .. "、"
            end
        end


    end

    relationshipStr = relationshipStr .. GetMultiLang("ml_FateTipWindow&&battleToghter")

    local effectAttr = data.effectAttr
    len = #effectAttr
    for i=1, len do

        relationshipStr = relationshipStr .. GetAttribAllInfo(effectAttr[i][1], effectAttr[i][2])
        if (i ~= len) then
            relationshipStr = relationshipStr .. ", "
        end
    end



    return relationshipStr

end



function FateTipCloseClick(  )
    thisGroup:setHide(true)
    FateTipView:setHide(true)
end


-- *************************************************
-- onEvent Functions
-- *************************************************

































