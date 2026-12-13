-- ************************************************************************************************************************************
-- Fortress Areas
-- ************************************************************************************************************************************



local areaStaticImages = {}
areaStaticImages.areaButtonColor = "png/ui/windows/Fortress/change_area/cross_rank_tab_color.png"
areaStaticImages.areaButtonGray = "png/ui/windows/Fortress/change_area/cross_rank_tab_gray.png"
areaStaticImages.areaBackgrounds = {}
areaStaticImages.areaBackgrounds[1] = "png/ui/windows/Fortress/backgrounds/1.png"
-- areaStaticImages.areaBackgrounds[1] = "png/ui/windows/Fortress/backgrounds/1.png"
areaStaticImages.hot = "png/ui/windows/Fortress/change_area/hot.png"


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

local VAreas = nil
local SAreasList = nil
local areaItems = {}

local ICloseAreaButtonImage = nil
local BCloseAreaButton = nil

function InitAreasView()
    VAreas = MainWindow_RightPart_Areas
    SAreasList = MainWindow_RightPart_Areas_List

    ICloseAreaButtonImage = MainWindow_RightPart_Areas_X
    BCloseAreaButton = MainWindow_RightPart_Areas_XButton
end

function InitAreasImgResource()
    thisGroup:RetainImage(areaStaticImages.areaButtonColor)
    thisGroup:RetainImage(areaStaticImages.areaButtonGray)

    local maxI = #(areaStaticImages.areaBackgrounds)
    for i = 1, maxI do
        thisGroup:RetainImage(areaStaticImages.areaBackgrounds[i])
    end
    thisGroup:RetainImage(areaStaticImages.hot)
end


-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
function OnClickChangeArea()
    ShowAreas()    
end

function OnClickCloseAreas()
    HideAreas()
end

function ShowAreas(hideCloseButton)
    if hideCloseButton == true then
        ICloseAreaButtonImage:setHide(true)
        BCloseAreaButton:setHide(true)
    else
        ICloseAreaButtonImage:setHide(false)
        BCloseAreaButton:setHide(false)
    end
    VAreas:setHide(false)
    ShowMask()
end

function HideAreas()
    VAreas:setHide(true)
    HideMask()
end



function FillAreaItems()
    --XCLOG("ok in FillAreaItems... ")
    local itemGapX = 4
    local itemGapY = 1
    local X = {}
    X[0] = 0
    X[1] = 253 + itemGapX

    local itemIndex = 1
    for i, v in ipairs(staticConfig.mapConfig) do    
        if areaItems[itemIndex] == nil then
            local x = X[(itemIndex - 1) % 2]
            local y = math.floor((itemIndex - 1)/2) * (69 + itemGapY)
            areaItems[itemIndex] = CreateOneAreaItem(SAreasList, "0", x, y)
        end
        areaItems[itemIndex].btn:setTag(tostring(itemIndex))
        if v.crossZone == 1 and (currentZoneId < v.startZone or v.endZone < currentZoneId) then
            areaItems[itemIndex].btn:setStateImage(0, areaStaticImages.areaButtonGray)
            areaItems[itemIndex].btn:setStateImage(1, areaStaticImages.areaButtonGray)
        else                            
            areaItems[itemIndex].btn:setStateImage(0, areaStaticImages.areaButtonColor)
            areaItems[itemIndex].btn:setStateImage(1, areaStaticImages.areaButtonColor)
        end

        areaItems[itemIndex].text:setText(tostring(v.mapName))
        areaItems[itemIndex].hot:setHide(tonumber(v.hot) ~= 1)

        itemIndex = itemIndex + 1
    end

    SAreasList:setSize(SAreasList:getWidth(), SAreasList:getHeight())
    SAreasList:scrollToTop()    
end

function CreateOneAreaItem(parentView, tag, x, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, x, y, 253, 69, false, false)
    obj.btn = AddButtonView(obj.bv, tag, 0, 0, 253, 69, "OnClickAreaButton", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
    obj.text = AddLabelView(obj.bv, tag, 0, 0, 253, 69, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, "areaName")
    obj.hot = AddImageView(obj.bv, tag, 10, 0,  42,  51, false, false, false, areaStaticImages.hot)

    obj.text:setTouchEnable(0)
    obj.btn:setStateImage(0, areaStaticImages.areaButtonColor)
    obj.btn:setStateImage(1, areaStaticImages.areaButtonColor) 
    return obj
end

function OnClickAreaButton(btn)
    local areaIndex = tonumber(btn:getTag())
    --XCLOG("ok in OnClickAreaButton ..areaIndex:" .. tostring(areaIndex))
    local areaInfo = staticConfig.mapConfig[areaIndex]
    if areaInfo.crossZone == 1 and (currentZoneId < areaInfo.startZone or areaInfo.endZone < currentZoneId) then
        local promptText = langText.main.areaUnavailableA .. tostring(areaInfo.startZone) .. "-" .. tostring(areaInfo.endZone) .. langText.main.areaUnavailableB
        ShowFloatMessage(promptText, 2.0)
    else
        GetAreaData(areaInfo.id)        
    end
end

local hideAreaPanelWhenGetAreaDataCallBack = true
function GetAreaData(areaId, hideAreaPanel)
    local requestData = {}
    requestData[1] = "MineBattle.getMapMineInfo"
    requestData[2] = {}
    requestData[2][1] = areaId
    local requestDataJsonStr = json4lua_encode( requestData )
    --XCLOG("ok in GetAreaData .."..tostring(requestDataJsonStr))
    MainWindow:setEnable(false)
    if hideAreaPanel == nil or hideAreaPanel == true then
        hideAreaPanelWhenGetAreaDataCallBack = true
    else
        hideAreaPanelWhenGetAreaDataCallBack = false
    end
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetAreaDataCallBack", 1)    
end

function OnGetAreaDataCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnGetAreaDataCallBack dataJson:" .. tostring(dataJson))     
        local data = json4lua_decode(dataJson)
        --XCLOG("ok in OnGetAreaDataCallBack ...data:" .. json4lua_encode(data))
        UpdateMyInfo(data.myInfo)
        UpdateAreaAndMineData(data.currentMap, data.mines)
        if hideAreaPanelWhenGetAreaDataCallBack == true then
            HideAreas()
        end
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
