-- ************************************************************************************************************************************
-- Redeem Shop
-- ************************************************************************************************************************************




local redeemItemBgFile = "png/ui/windows/Fortress/reward/itembg.png"
local redeemItemNameBgFile = "png/ui/windows/Fortress/reward/bg0.png"

local redeemButtonColorFile = "png/ui/windows/Fortress/reward/buttoncolor.png"
local redeemButtonGrayFile = "png/ui/windows/Fortress/reward/buttongray.png"

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         Model       --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function UpdateRedeemCount(data)
    --XCLOG("ok in UpdateRedeemCount... data:" .. tostring(json4lua_encode(data)))
    --XCLOG("ok in UpdateRedeemCount... Before staticConfig.rewardConfig:" .. tostring(json4lua_encode(staticConfig.rewardConfig)))
    for k, v in pairs(data) do
        staticConfig.rewardConfig[k].doneCount = v
    end
    --XCLOG("ok in UpdateRedeemCount... After staticConfig.rewardConfig:" .. tostring(json4lua_encode(staticConfig.rewardConfig)))
end

function UpdateOneItemRedeemCount(itemId, count)
    --XCLOG("ok in UpdateOneItemRedeemCount... itemId:" .. tostring(itemId) .. " count:" .. tostring(count))
    --XCLOG("ok in UpdateOneItemRedeemCount... Before staticConfig.rewardConfig:" .. tostring(json4lua_encode(staticConfig.rewardConfig)))
    staticConfig.rewardConfig[itemId].doneCount = count
    --XCLOG("ok in UpdateOneItemRedeemCount... After staticConfig.rewardConfig:" .. tostring(json4lua_encode(staticConfig.rewardConfig)))
end

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------         View        --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
-- V view
-- I image
-- B button
-- L label
-- R richtext
-- P particlefx
-- S scroll

-- MainWindow_RightPart_

local VRedeemShop = nil
local SRedeemShopList = nil
local redeemShopItems = {}
local itemGap = 1


local inPositionY = 0
local outPositionY = 0


function InitRedeemView()
    VRedeemShop = MainWindow_RightPart_MineView_RedeemShop
    SRedeemShopList = MainWindow_RightPart_MineView_RedeemShop_List
    inPositionY = VRedeemShop:getY()
    outPositionY = inPositionY + 900
    VRedeemShop:setY(outPositionY)
end

function InitRedeemImgResource()
    thisGroup:RetainImage(redeemItemBgFile)
    thisGroup:RetainImage(redeemItemNameBgFile)
    thisGroup:RetainImage(redeemButtonColorFile)
    thisGroup:RetainImage(redeemButtonGrayFile)
   
end


function FillRedeemItems()
    --XCLOG("ok in FillRedeemItems... ")
    for i, v in ipairs(redeemShopItems) do
        v.bv:setHide(true)
    end

    local itemIndex = 1
    for k, v in pairs(staticConfig.rewardConfig) do
        if redeemShopItems[itemIndex] == nil then
            redeemShopItems[itemIndex] = CreateOneRedeemItem(SRedeemShopList, "0", (itemIndex - 1)*(126 + itemGap))
        end
        redeemShopItems[itemIndex].btn:setTag(tostring(v.id))
        redeemShopItems[itemIndex].bv:setHide(false)

        local itemUrl = GetItemImageByID(v.itemId)    
        --XCLOG("ok in Fortress FillRedeemItems... k:" .. tostring(k) .. " itemUrl:" .. tostring(itemUrl))
        thisGroup:RetainImage(itemUrl)
        redeemShopItems[itemIndex].item.img:setImage(itemUrl)
        redeemShopItems[itemIndex].nm:setText(tostring(GetItemBaseInfoById(v.itemId, "name")))
        redeemShopItems[itemIndex].p1:setText(langText.main.redeemItemCount .. " : " .. tostring(v.itemCount))
        redeemShopItems[itemIndex].p2:setText(tostring(langText.main.redeemItemCost .. " : " .. v.cost))
        local exchangeTimesLeft = v.exchangeCount
        if v.doneCount ~= nil then
            exchangeTimesLeft = exchangeTimesLeft - v.doneCount
            if exchangeTimesLeft < 0 then
                exchangeTimesLeft = 0
            end
        end
        if exchangeTimesLeft == 0 then
            redeemShopItems[itemIndex].btn:setStateImage(0, redeemButtonGrayFile)
            redeemShopItems[itemIndex].btn:setStateImage(1, redeemButtonGrayFile) 
        else
            redeemShopItems[itemIndex].btn:setStateImage(0, redeemButtonColorFile)
            redeemShopItems[itemIndex].btn:setStateImage(1, redeemButtonColorFile) 
        end
        redeemShopItems[itemIndex].p3:setText(langText.main.timeLeft .. " : " .. tostring(exchangeTimesLeft))

        itemIndex = itemIndex + 1
    end

    SRedeemShopList:setSize(SRedeemShopList:getWidth(), SRedeemShopList:getHeight())
    SRedeemShopList:scrollToTop()    
end

function CreateOneRedeemItem(parentView, tag, y)
    local obj = {}
    obj.bv = AddView(parentView, tag, 0, y, 572, 126, false, false)
    obj.bg = AddImageView(obj.bv, tag, 0, 0, 572, 126, false, false, false, redeemItemBgFile, false)    
    obj.item = {}
    obj.item.bv = AddView(obj.bv, tag,  25,  13,  85,  85, false, false)
    obj.item.bg = AddImageView(obj.item.bv, tag, 1, 2,  85,  85, false, false, false, "png/ui/frames/item_bg.png")
    obj.item.img = AddImageView(obj.item.bv, tag, 6, 7,  74,  74, false, false, false, "", true)    

    obj.nmbg = AddImageView(obj.bv, tag, 120, 2,  176,  51, false, false, false, redeemItemNameBgFile)
    obj.nm = AddLabelView(obj.bv, tag, 100, 2, 176, 51, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, "Name Here")
    -- count
    obj.p1 = AddLabelView(obj.bv, tag, 140, 50, 176, 30, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "P1 Desc")
    -- cost
    obj.p2 = AddLabelView(obj.bv, tag, 140, 80, 176, 30, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "P2 Desc")
    -- time
    obj.p3 = AddLabelView(obj.bv, tag, 440, 15, 100, 30, AlignRight, "Default-18", 18, FONT_COLOR_WHITE, false, "P3 Desc")
    obj.btn = AddButtonView(obj.bv, btnTag, 460, 55, 91, 42, "OnGetRewardBtnClicked", "Default-16", 16, FONT_COLOR_WHITE, false, "", "", "", 1)
    obj.btnText = AddLabelView(obj.bv, btnTag, 460, 55, 91, 42, AlignCenter, "Default-16", 16, FONT_COLOR_WHITE, false, langText.main.redeem)
    
    obj.btnText:setTouchEnable(0)
    obj.btn:setStateImage(0, redeemButtonColorFile)
    obj.btn:setStateImage(1, redeemButtonColorFile) 
    return obj
end

function OnGetRewardBtnClicked(btn)
    local itemId = btn:getTag()    
    --XCLOG("ok in OnGetRewardBtnClicked .." .. tostring(itemId))    
    if mineralsCount < staticConfig.rewardConfig[itemId].cost then
        ShowFloatMessage(langText.main.notEnoughMinerals, 2.0)
        return
    end

    if staticConfig.rewardConfig[itemId].doneCount ~= nil then
        local exchangeTimesLeft = staticConfig.rewardConfig[itemId].exchangeCount - staticConfig.rewardConfig[itemId].doneCount
        if exchangeTimesLeft <= 0 then
            ShowFloatMessage(langText.redeemShop.redeemTimesOut, 2.0)
            return
        end
    end
    ShowMessage(MainWindow, "", itemId, langText.main.areYouSureToRedeem, nil, nil, OnRedeemOkClicked, OnRedeemCancelClicked, true)
end

local currentBeingRedeemedItemId = "0"
function OnRedeemOkClicked(itemId)
    currentBeingRedeemedItemId = itemId
    local requestData = {}
	requestData[1] = "MineBattle.exchangeReward"
	requestData[2] = {}
	requestData[2][1] = itemId
	local requestDataJsonStr = json4lua_encode( requestData )
	--XCLOG("ok in OnRedeemOkClicked .."..tostring(requestDataJsonStr))
	MainWindow:setEnable(false)
	sendBackEndRequest(thisGroup, requestDataJsonStr, "OnRedeemOkClickedCallBack", 1)
end

function OnRedeemCancelClicked()
end

function OnRedeemOkClickedCallBack(event, is)
    local ec = is:readInt()
    local ud = is:readInt()
    if ec == 0 then              
        local dataJson = is:readUTF8()
        --XCLOG("OK in OnRedeemOkClickedCallBack data:" .. tostring(dataJson))
        local data = DataCenterJsonDecode(dataJson)
        UpdateMineralsCount(data.point)
        UpdateMyInfo(data.myInfo)
        UpdateOneItemRedeemCount(currentBeingRedeemedItemId, data.rewardCount)
        FillRedeemItems()

        local rewardItemID = staticConfig.rewardConfig[currentBeingRedeemedItemId].itemId
        local rewardItemCount = staticConfig.rewardConfig[currentBeingRedeemedItemId].itemCount
        local rewardsData = {}
        rewardsData[1] = {}
        rewardsData[1].id = rewardItemID
        rewardsData[1].value = rewardItemCount  		
    	local bos = ByteArrayOutputStream()
    	bos:writeUTF8( json4lua_encode(rewardsData) )
        local bis = OutputStreamToInputStream( bos )
        sendEvent( EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")
        
        currentBeingRedeemedItemId = "0"	
    else
        ShowErrorCodeMessage(ec)
    end
    MainWindow:setEnable(true)
end
    

-- ------------------------------------------------------------------------------------------------------------------------
-- -------------------------------------------------      Controller     --------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------


function SlideInRedeemShop()
    local currentX = VRedeemShop:getX()
    VRedeemShop:setPositionTrans(currentX, VRedeemShop:getY(), currentX, inPositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_ELASTIC, TWEEN_DIR_EASEINOUT, 1.2, 0, "", "", "", 0)
    HideInfoBoard()
end

function SlideOutRedeemShop()
    local currentX = VRedeemShop:getX()
    VRedeemShop:setPositionTrans(currentX, VRedeemShop:getY(), currentX, outPositionY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, 0.5, 0, "", "", "", 0)
    ShowInfoBoard()
end

function OnClickRedeemShop(btn)
    ShowRedeemShop()
end

function OnClickCloseRedeemShop(btn)
    HideRedeemShop()
end

function ShowRedeemShop()
    SlideInRedeemShop()
end

function HideRedeemShop()
    SlideOutRedeemShop()
end



