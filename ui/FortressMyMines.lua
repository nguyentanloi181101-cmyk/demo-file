-- ************************************************************************************************************************************
-- Fortress My Mines
-- ************************************************************************************************************************************







-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- MainWindow_RightPart_

local VMyMines = nil
local SMyMinesList = nil
local LMyMinesTitleText = nil
local LMyMinesTitleText1 = nil

local takenMineItems = {}

function InitMyMinesView()
    VMyMines = MainWindow_RightPart_MyMines
    SMyMinesList = MainWindow_RightPart_MyMines_List
    LMyMinesTitleText = MainWindow_RightPart_MineView_Title_InfoText
    LMyMinesTitleText1 = MainWindow_RightPart_MineView_Title_InfoText1

    LMyMinesTitleText:setText(langText.main.taken .. " :    /3")
    LMyMinesTitleText1:setText("0")
end

function InitMyMinesImgResource()
    thisGroup:RetainImage(mainStaticImages.discard)
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------


function OnClickMyMines()
    ShowMyMines()
end

function OnClickCloseMyMines()
    HideMyMines()
end

function ShowMyMines()
    VMyMines:setHide(false)
    ShowMask()
end

function HideMyMines()
    VMyMines:setHide(true)
    HideMask()
end

function UpdateMineralsCount(count)
    --XCLOG("OK in  UpdateMineralsCount .. count:" .. tostring(count))
    AnimateOwnedMineralsResource(mineralsCount, count)
    mineralsCount = count
end

function AnimateOwnedMineralsResource(currentValue, targetValue)
    if currentValue == targetValue then
        return
    end
    MainWindow:setValueTrans(currentValue, targetValue, TWEEN_TYPE_SINE, TWEEN_DIR_EASEOUT, 1.0, 0, "", "OnAnimatingOwnedMineralsResource", "", 0)    
end
function OnAnimatingOwnedMineralsResource(ft, c, ud)
    LOwnedResource:setText(tostring(math.floor(c)))
end

function UpdateMyInfo(dataSrc)
    mainState = dataSrc
    UpdateMyMinesAndResource()
end

function UpdateHeroBattleCountInfo(dataSrc)
    heroBattleCount = dataSrc
end

function UpdateRewardData(dataSrc)
    rewardData = dataSrc
end

function UpdateMyMinesAndResource()
    --XCLOG("ok in UpdateMyMinesAndResource... ")
    -- 460 x 111
    local itemGapY = 10

    local takenMineItemsNum = #(takenMineItems)
    for i = 1, takenMineItemsNum do
        takenMineItems[i].bv:setHide(true)
    end
    
    local currentRate = 0
    local num = #(mainState)
    local itemIndex = 1
    for i = 1, num do
        local vid = mainState[i].id
        local mineConfig = staticConfig.mineConfig[vid]
        local levelConfig = staticConfig.levelConfig[tostring(mineConfig.levelId)]
        currentRate = currentRate + levelConfig.outputPoint

        if takenMineItems[itemIndex] == nil then
            local y = (itemIndex - 1) * (111 + itemGapY)
            takenMineItems[itemIndex] = CreateOneTakenMineItem(SMyMinesList, "0", y)
        end
        takenMineItems[itemIndex].bv:setHide(false)
        takenMineItems[itemIndex].bg:setImage(mainStaticImages.mineIcon[levelConfig.type])
        takenMineItems[itemIndex].btn:setTag(vid)
      
        takenMineItems[itemIndex].startTime = mainState[i].startTime
        takenMineItems[itemIndex].endTime = mainState[i].startTime + levelConfig.maxDuration
        takenMineItems[itemIndex].outputPointPerSecond = levelConfig.outputPoint

        local currentPoint = math.floor((serverTime - mainState[i].startTime) * levelConfig.outputPoint)
        takenMineItems[itemIndex].mineralCount:setText(tostring(currentPoint))

        local timeLeft = takenMineItems[itemIndex].endTime - serverTime
        if timeLeft < 0 then
            timeLeft = 0
        end
        takenMineItems[itemIndex].time:setText(langText.main.timeLeft .. " " .. FormatDuration(timeLeft))            
        takenMineItems[itemIndex].area:setText(staticConfig.mapConfig[staticConfig.mineConfig[vid].mapId].mapName)

        itemIndex = itemIndex + 1
    end
    SMyMinesList:setSize(SMyMinesList:getWidth(), SMyMinesList:getHeight())
    SMyMinesList:scrollToTop()    

    LCurrentResource:setText(tostring(math.floor(currentRate * 3600)) .. " /" .. langText.main.hour)
    LMyMinesTitleText1:setText(tostring(num))
end

function CreateOneTakenMineItem(parentView, tag, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, 20, y, 460, 111, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 334, 111, false, false, false, mainStaticImages.mineIcon[2], false)   
    
    obj.mineral = AddImageView(obj.bv, tag, 150, 25, 30, 30, false, false, false, mainStaticImages.mineral, false)
    obj.mineralCount = AddLabelView(obj.bv, tag, 185, 20, 150, 40, AlignLeft, "Default-16", 16, FONT_COLOR_WHITE, false, "10000")
    obj.time = AddLabelView(obj.bv, tag, 110, 50, 150, 50, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, "00:00:00")
    obj.area = AddLabelView(obj.bv, tag, 20, 85, 100, 30, AlignCenter, "Default-18", 18, FONT_COLOR_YELLOW, false, "area")
    obj.btn = AddButtonView(obj.bv, tag, 335, 26, 125, 58, "OnClickDiscardButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", mainStaticImages.discard, mainStaticImages.discard, 1)

    return obj
end

function OnClickDiscardButton(btn)
    local mineId = btn:getTag()    
    --XCLOG("ok in OnClickDiscardButton .." .. tostring(mineId))
    ShowMessage(MainWindow, "", mineId, langText.main.areYouSureToDiscard, nil, nil, OnDiscardOkClicked, OnDiscardCancelClicked, true)
end

function OnDiscardOkClicked(mineId)
    local requestData = {}
	requestData[1] = "MineBattle.giveUpMine"
	requestData[2] = {}
	requestData[2][1] = mineId
	local requestDataJsonStr = json4lua_encode( requestData )
	--XCLOG("ok in OnDiscardOkClickedFunction .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnClickDiscardCallBack", 1)
end

function OnDiscardCancelClicked()
end

function OnClickDiscardCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnClickDiscardCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
        attackMainCDEndTimeStamp = data.attackEndTime
        if attackMainCDEndTimeStamp == nil then
            attackMainCDEndTimeStamp = 0
        end
        UpdateMyInfo(data.myInfo)
        GetAreaData(currentAreaId, false)
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end

function RefreshTakenMineListTime()
    for i, v in ipairs(takenMineItems) do
        if v ~= nil and v.bv:isHide() == false then
            local currentPoint = math.floor((serverTime - v.startTime) * v.outputPointPerSecond)
            -- local v.mineralCount:setText(tostring(currentPoint))
            AnimateCurrentMineralsOutput(currentPoint - v.outputPointPerSecond, currentPoint, i)
            local timeLeft = v.endTime - serverTime
            if timeLeft < 0 then
                GetAreaData(currentAreaId, false)
                return
            end
            v.time:setText(langText.main.timeLeft .. " " .. FormatDuration(timeLeft))         
        end
    end
end

function AnimateCurrentMineralsOutput(currentValue, targetValue, index)
    if currentValue == targetValue then
        return
    end
    MainWindow:setValueTrans(currentValue, targetValue, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 0.33, 0, "", "OnAnimatingCurrentMineralsOutput", "", index)    
end
function OnAnimatingCurrentMineralsOutput(ft, c, ud)
    takenMineItems[ud].mineralCount:setText(tostring(math.floor(c)))
end


-- local mineResourceItemID = 102
-- local mineResourceDBID = "0"
-- function GetMineResourceDBIDInUserItem()
--     local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item")
--     local userItem = json4lua_decode(jsonStr)
--     for k, v in pairs(userItem) do
--         if v.itemId == mineResourceItemID then
--             mineResourceDBID = tostring(v.id)
--             return
--         end
--     end
--     mineResourceDBID = "0"
-- end

-- function GetCurrentOwnedMinerals()
--     --XCLOG("ok in GetCurrentOwnedMinerals...")
--     local count = 0
--     if mineResourceDBID == "0" then
--         --XCLOG("ok in GetCurrentOwnedMinerals...mineResourceDBID == 0 go GetMineResourceDBIDInUserItem ..")
--         GetMineResourceDBIDInUserItem()
--     end
--     if mineResourceDBID ~= "0" then        
--         local mineItemStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_item&&" .. (mineResourceDBID))
--         local mineItem = json4lua_decode(mineItemStr)
--         --XCLOG("ok in GetCurrentOwnedMinerals...got mineResourceDBID ... mineItemStr:" .. tostring(mineItemStr))
--         count = mineItem.count
--     end
--     --XCLOG("ok in GetCurrentOwnedMinerals...count:" .. tostring(count))
--     return count
-- end