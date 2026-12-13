-- UIGroupTemplate.lua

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
 
SKILL_DESC_FONT_COLOR = "FFF7EBD8"

FONT_TYPE = "Default-18"
FONT_SIZE = 18

Initialized = false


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
    if (ThisGroupCanHideFlag == false) then
        return
    end
	thisGroup:setHide(true)
end

function onShow()
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame" )

end

function onHide()
	thisGroup:ReleaseAllDynamicImage()
end

function onLoad()
	GeneralInitialization()
	-- ShowPreciousItemContainer()
	OnGetAlliBattle()
	XCLOG("OK ON LOAD AGAINSTLIST")
end
--模拟返回的数据
dataTable={}

AllianceNameTable={}

function GeneralInitialization()
	PreciousItemContainer=MainWindow_PreciousItemContainer
	thisGroup:RetainImage("png/ui/windows/AllianceBattle/OneDayLine.png")
	thisGroup:RetainImage("png/ui/windows/AllianceBattle/TwoDayLine.png")
	thisGroup:RetainImage("png/ui/windows/AllianceBattle/ThreeDayLine.png")
	thisGroup:RetainImage("png/ui/windows/AllianceBattle/FourDayLine.png")
end
function ShowPreciousItemContainer(dataTable)
	local backgroundImageSrc = "png/ui/windows/AllianceBattle/Alliance_Battle_Condition.png"
	local baseView = AddView( PreciousItemContainer, "1", 0, 0, 1280, 960, false, false )
	local BGImageView = AddImageView( baseView, "background", 0, 0, 1280, 960, false, false, false, backgroundImageSrc )
	local lableView = AddView( baseView, "1", 95, 115, 1095, 795, false, false )
	AddLabelView(baseView, "title", 400, 65, 450, 50, AlignCenter, "Default-30", 30, FONT_COLOR_YELLOW, false, GetMultiLang("ml_AllianceBattle&&AgainstListTitle"))
  	local LastBattleA = AddLabelView( lableView, "title", 305, 382, 178, 25, AlignCenter, "Default-22", 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceBattle&&AllianceBattleSecond"))
	local LastBattleB = AddLabelView( lableView, "title", 603, 382, 178, 25, AlignCenter, "Default-22", 22, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceBattle&&AllianceBattleSecond"))
	local WinLable= AddLabelView( baseView, "title", 537, 280, 200, 30, AlignCenter, "Default-24", 24, FONT_COLOR_WHITE, false, GetMultiLang("ml_AllianceBattle&&AllianceBattleChampion"))
	AddLabelView(baseView, "Reward", 537, 350, 200, 30, AlignCenter, "Default-30", 30, FONT_COLOR_GREEN, false, GetMultiLang("ml_AllianceBattle&&AllianceBattleReward"))
	local RewardView = AddView(baseView, "RewardView", 604, 390, 250, 77, false, false)
	--第一名的奖励
	local rewa = GetDataFromDataCenterByKey("alliance_battle_reward")
	rewa=rewa["1"].rewards
	XCLOG("rewa is "..json4lua_encode(rewa))
	local ItemTable ={}
	for k,v in pairs(rewa) do
		local json = DataCenterGetUserArchiveObjectString( "item_base&&" .. v.id)
		local info = json4lua_decode(json)
		if info == nil then
			XCLOG("info is nil" )
		end
		info.count = v.value
		table.insert(ItemTable, info)
	end
	local sortFunc = function(a, b) return a.sortId < b.sortId end
	table.sort(ItemTable, sortFunc)
	local  k =0
	for i,v in pairs(ItemTable) do
		local x = 72
		if k~=0 then
			RewardView:setX(RewardView:getX()-x/2)
		end

		AddImageView(RewardView, "itembg", x*k, 0, 72, 72, false, false, false,"png/ui/windows/EquipmentWindow/soul_container.png") 
		AddImageView(RewardView, "item", x*k, 0, 72, 72, false, false, false,ITEM_TYPE_TO_RES_PATH[v.type] .. v.icon)
		AddLabelView(RewardView, "number", 72*k, 0, 72, 22, AlignRight, "Default-22", 22, FONT_COLOR_WHITE, false, ""..v.count)
		AddButtonView(RewardView, ""..v.id, x*k, 0, 72, 72, "ShowShopInfo",  nil, nil, nil, false, "", "", "",1)
		k=k+1
	end
	for i=1,2 do
		for j=1,16 do
			local alliance_name = nil
			if dataTable[""..(i-1)*16+j].allianceId=="0" then
				alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..(i-1)*16+j)
				XCLOG(json4lua_encode(alliance_name))
			else
				alliance_name=dataTable[""..(i-1)*16+j].alliance_name
			end
		    AllianceNameTable[#AllianceNameTable+1] = AddLabelView( lableView, tostring((i-1)*16+j), (i-1)*910, (j-1)*51, 178, 25, AlignCenter, "Default-22", 22, FONT_COLOR_WHITE, false, alliance_name )
		end
	end
	for j = 1,5 do
		for i = 1,32 do
			if j == 1 then
				if dataTable[""..i]["day"..j] == "1" then
					--第一天的比武
					if i < 17 then
						if i%2==1 then
							AddImageView( lableView, ""..i..j , 176, (i-1)*51+12, 52, 30, false, false, false, "png/ui/windows/AllianceBattle/OneDayLine.png" )
						else
							AddImageView( lableView, ""..i..j , 176, (i-1)*51+12-26, 52, 30, false, false, false, "png/ui/windows/AllianceBattle/OneDayLine.png" ):setImageFlipV(true)
						end
					else
						if i % 2 == 1 then
							AddImageView( lableView, ""..i..j , 854, (i-16-1)*51+12, 52, 30, false, false, false, "png/ui/windows/AllianceBattle/OneDayLine.png" ):setImageFlipH(true)
						else
							local imageview = AddImageView( lableView, ""..i..j , 854, (i-16-1)*51+11-25, 52, 30, false, false, false, "png/ui/windows/AllianceBattle/OneDayLine.png" )
							imageview:setImageFlipH(true)
							imageview:setImageFlipV(true)
						end
					end
				end
			elseif j==2 then
				if dataTable[""..i]["day"..j] == "1" then
					--第二天的比武
					if i<17 then
						if math.modf((i + 1) / 2) % 2 == 1 then
							if i < 9 then
								AddImageView(lableView, ""..i..j , 223, (math.modf((i-1)/2))*102+38, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png")
							else
								AddImageView(lableView, ""..i..j , 223, (math.modf((i-1)/2))*102+38, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png")
							end
							
						else
							if i < 9 then
								AddImageView(lableView, ""..i..j , 223, (math.modf((i-1)/2))*102-14, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png"):setImageFlipV(true)
							else
								AddImageView(lableView, ""..i..j , 223, (math.modf((i-1)/2))*102-14, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png"):setImageFlipV(true)
							end
						end
					else
						if math.modf((i + 1) / 2) % 2 == 1 then
							if i < 25 then
								AddImageView(lableView, ""..i..j , 828, (math.modf((i-16-1)/2))*102+38, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png" ):setImageFlipH(true)
							else
								AddImageView(lableView, ""..i..j , 828, (math.modf((i-16-1)/2))*102+38, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png" ):setImageFlipH(true)
								
							end
						else
							if i < 25 then
								local imageview = AddImageView(lableView, ""..i..j , 828, (math.modf((i-16-1)/2))*102-14, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png")
								imageview:setImageFlipH(true)
								imageview:setImageFlipV(true)
							else
								local imageview = AddImageView(lableView, ""..i..j , 828, (math.modf((i-16-1)/2))*102-15, 31, 55, false, false, false, "png/ui/windows/AllianceBattle/TwoDayLine.png")
								imageview:setImageFlipH(true)
								imageview:setImageFlipV(true)
							end
						end
					end
				end
			elseif j == 3 then
				if dataTable[""..i]["day"..j] == "1" then
					if i <= 4 then
						AddImageView( lableView, ""..i..j , 249, 88, 31, 107, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" )
					elseif i <= 8 then
						AddImageView( lableView, ""..i..j , 249, 190, 31, 106, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" ):setImageFlipV(true)
					elseif i <= 12 then
						AddImageView( lableView, ""..i..j , 249, 496, 31, 106, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" )
					elseif i <= 16 then
						AddImageView( lableView, ""..i..j , 249, 597, 31, 108, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" ):setImageFlipV(true)
					elseif i <= 20 then
						AddImageView( lableView, ""..i..j , 802, 88, 31, 107, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" ):setImageFlipH(true)
					elseif i <= 24 then
						local imageview = AddImageView( lableView, ""..i..j , 802, 190, 31, 106, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" )
						imageview:setImageFlipH(true)
						imageview:setImageFlipV(true)
					elseif i <= 28 then
						AddImageView( lableView, ""..i..j , 802, 497, 31, 106, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" ):setImageFlipH(true)
					else
						local imageview = AddImageView( lableView, ""..i..j , 802, 598, 31, 106, false, false, false, "png/ui/windows/AllianceBattle/ThreeDayLine.png" )
						imageview:setImageFlipH(true)
						imageview:setImageFlipV(true)
					end
				end
			elseif j == 4 then
				if dataTable[""..i]["day"..j] == "1" then
					if i<=8 then
						AddImageView( lableView, ""..i..j , 275, 190, 31, 208, false, false, false, "png/ui/windows/AllianceBattle/FourDayLine.png" )
						if dataTable[""..i].allianceId=="0" then
							alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..i)
							XCLOG(json4lua_encode(alliance_name))
						else
							alliance_name=dataTable[""..i].alliance_name
						end
						LastBattleA:setText(alliance_name)
					elseif i<=16 then
						AddImageView( lableView, ""..i..j , 275, 394, 31, 204, false, false, false, "png/ui/windows/AllianceBattle/FourDayLine.png" ):setImageFlipV(true)
						if dataTable[""..i].allianceId=="0" then
							alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..i)
							XCLOG(json4lua_encode(alliance_name))
						else
							alliance_name=dataTable[""..i].alliance_name
						end
						LastBattleA:setText(alliance_name)
					elseif i<=24 then
						AddImageView( lableView, ""..i..j , 776, 190, 31, 208, false, false, false, "png/ui/windows/AllianceBattle/FourDayLine.png" ):setImageFlipH(true)
						if dataTable[""..i].allianceId=="0" then
							alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..i)
							XCLOG(json4lua_encode(alliance_name))
						else
							alliance_name=dataTable[""..i].alliance_name
						end
						LastBattleB:setText(alliance_name)
					else
						local imageview = AddImageView( lableView, ""..i..j , 776, 395, 31, 204, false, false, false, "png/ui/windows/AllianceBattle/FourDayLine.png" )
						imageview:setImageFlipH(true)
						imageview:setImageFlipV(true)
						if dataTable[""..i].allianceId=="0" then
							alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..i)
							XCLOG(json4lua_encode(alliance_name))
						else
							alliance_name=dataTable[""..i].alliance_name
						end
						LastBattleB:setText(alliance_name)
					end
				end
			else
				if dataTable[""..i]["day"..j] == "1" then
					if dataTable[""..i].allianceId=="0" then
						alliance_name=GetMultiLang("ml_AllianceBattle&&WulinMenPai"..i)
						XCLOG(json4lua_encode(alliance_name))
					else
						alliance_name=dataTable[""..i].alliance_name
					end
					WinLable:setText(alliance_name)
					break
				end
			end
		end
	end
	PreciousItemContainer:setSize(PreciousItemContainer:getWidth(), PreciousItemContainer:getHeight())
	PreciousItemContainer:scrollToPosition(317)
end
--**************************************
--获取信息
--**************************************
function OnGetAlliBattle(self)
	
    local requestData = {}
    requestData[1] = "AlliBattle.getAgainstTable"
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr)
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAlliBattleCallBack", 1)
end
function OnGetAlliBattleCallBack(event, is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetAlliBattleCallBack dataJson: " .. dataJson)
        local info=json4lua_decode(dataJson)
        ShowPreciousItemContainer(info.table)
    else
        ShowErrorCodeMessage(ec)
    end
end
--**************************************
--按钮的点击状态
--**************************************
--返回上一个
function OnGoBackButton(self)
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent(EVENT_SHOW_LAST_WINDOW, nil, "UIMainView")
end
function ShowShopInfo( self )
	local itemId = self:getTag()
	XCLOG("itemId.."..itemId)
   	local iconURL = GetItemImageByID(itemId)
	XCLOG("iconURL.."..iconURL)
	local name = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&name")
	XCLOG("name.."..name)
	local des = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&desc1")
	XCLOG("des.."..des)
	ShowToolTip( MainWindow, self, iconURL, name, des,nil,nil,nil,itemId)
end



