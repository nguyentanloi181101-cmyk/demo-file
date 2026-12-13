-- ************************************************************************************************************************************
-- FB Ads Service Multiple Version
-- ************************************************************************************************************************************

-- ------------------------------------------------------------------------------------------------------------------------
-- ------------------------------------------------- Data Structures      -------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------
local AdsProviderID_FacebookAudienceNetwork = 1
local AdsProviderID_GoogleAdMob = 2
local AdsProviderID_Max = 2

local FBAdsServiceEnabled = {}
local FBAdsServiceIDArray = {}
local FBAdsInLoadAdsCDTime = false
-- local FBAdsIsPlaying = false

local AdsProviderAvailable = {}
local CurrentInProgressAdsProviderID = 0

local FBAdsCountDownDigitsImageControls = {}
local FBAdsButtonControl = {}
local FBAdsCountDownTimer = nil
local FBAdsServiceCallingFunction = {}
local FBAdsAnimatingDriverControl = nil

local FBAdsStaticConfigData = {}
local FBAdsStateData = {}

local FBAdsImages = {}
FBAdsImages.whiteNumbers = {}
FBAdsImages.whiteNumbers[0] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/0.png"
FBAdsImages.whiteNumbers[1] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/1.png"
FBAdsImages.whiteNumbers[2] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/2.png"
FBAdsImages.whiteNumbers[3] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/3.png"
FBAdsImages.whiteNumbers[4] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/4.png"
FBAdsImages.whiteNumbers[5] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/5.png"
FBAdsImages.whiteNumbers[6] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/6.png"
FBAdsImages.whiteNumbers[7] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/7.png"
FBAdsImages.whiteNumbers[8] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/8.png"
FBAdsImages.whiteNumbers[9] = "png/ui/windows/ActivityRewardedVideoAds/whiteNumbers/9.png"

FBAdsImages.serviceButton = {}



-- ------------------------------------------------------------------------------------------------------------------------
-- ------------------------------------------------- Native Functions Wrappers    -----------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function SelectAdsServiceAndShowAd(serviceID)
    CheckAdsServiceAvailability()
    if IsGoogleAdMobAdLoaded() == true then
        ShowGoogleAdMob(serviceID)
    else
        ShowFacebookAN(serviceID)
    end
end

function ShowFacebookAN(serviceID)
    CurrentInProgressAdsProviderID = AdsProviderID_FacebookAudienceNetwork
    FBAudienceNetworkShowAd(serviceID)
end

function ShowGoogleAdMob(serviceID)
    CurrentInProgressAdsProviderID = AdsProviderID_GoogleAdMob
    GoogleAdMobShowAd(serviceID)
end
    
function CheckAdsServiceAvailability()    
    local AdsProviderAvailableIndex = 0
    AdsProviderAvailable = {}

    -- if IsFBAudienceNetworkAdLoaded() == true then 
    --     XCLOG("ok in CheckAdsServiceAvailability .. FBAudienceNetworkAdLoaded")
    --     AdsProviderAvailableIndex = AdsProviderAvailableIndex + 1
    --     AdsProviderAvailable[AdsProviderAvailableIndex] = AdsProviderID_FacebookAudienceNetwork
    -- end

    if IsGoogleAdMobAdLoaded() == true then 
        XCLOG("ok in CheckAdsServiceAvailability .. GoogleAdMobAdLoaded")
        AdsProviderAvailableIndex = AdsProviderAvailableIndex + 1
        AdsProviderAvailable[AdsProviderAvailableIndex] = AdsProviderID_GoogleAdMob
    end
    XCLOG("ok in CheckAdsServiceAvailability .. AdsProviderAvailableIndex:" .. tostring(AdsProviderAvailableIndex))
    return AdsProviderAvailableIndex
end

function LoadAdsServices()
    if IsFBAudienceNetworkAdLoaded() == false then
        FBAudienceNetworkLoadAd()
    end
    

    GoogleAdMobToggleTestAd(GoogleAdsTestModeEnabled())
    if IsGoogleAdMobAdLoaded() == false then
        GoogleAdMobLoadAd()
    end
end

--  -----------------------------------  Public API  -----------------------------------------------------------
function FBAdsShouldEnableInCurrentSubChannel()
    local subChannelID = ""
    if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    return (subChannelID == SUBCHANNEL_APP_MKH3) or (subChannelID == SUBCHANNEL_ANDROID_MKH3)
    --return false;
end

function FBAdsIsEnabled(serviceID)
    return (FBAdsServiceEnabled[serviceID] == true)
end

function FBAdsSetServiceEnable(serviceID, sw)
    FBAdsServiceEnabled[serviceID] = sw
end

function FBAdsSetFBAdsServiceID(serviceID)
    XCLOG( "ok in FBAdsSetFBAdsServiceID  serviceID:" .. tostring(serviceID) .. " #(FBAdsServiceIDArray):" .. tostring(#(FBAdsServiceIDArray)))
    local index = #(FBAdsServiceIDArray) + 1
    FBAdsServiceIDArray[index] = serviceID
    XCLOG( "ok in FBAdsSetFBAdsServiceID  After insert #(FBAdsServiceIDArray):" .. tostring(#(FBAdsServiceIDArray)))
end

function FBAdsSetServiceButtonImages(serviceID, a, ua)
    FBAdsImages.serviceButton[serviceID] = {}
    FBAdsImages.serviceButton[serviceID].Available = a
    FBAdsImages.serviceButton[serviceID].Unavailable = ua
end


function FBAdsSetAnimatingDriverControl(ctrl)
    FBAdsAnimatingDriverControl = ctrl
end

function FBAdsSetServiceControlHide(serviceID, sw)
    if FBAdsButtonControl[serviceID] ~= nil then
        FBAdsButtonControl[serviceID]:setHide(sw)
    end
    if FBAdsCountDownDigitsImageControls[serviceID] ~= nil then
        FBAdsCountDownDigitsImageControls[serviceID].base:setHide(sw) 
    end
end

function FBAdsSetServiceCallingFunction(serviceID, f)
    FBAdsServiceCallingFunction[serviceID] = f
end

function FBAdsSetCountDownDigitsImageControls(serviceID, bv, h0, h1, m0, m1, s0, s1)
    FBAdsCountDownDigitsImageControls[serviceID] = {}
    FBAdsCountDownDigitsImageControls[serviceID].base = bv
    FBAdsCountDownDigitsImageControls[serviceID].h0 = h0
    FBAdsCountDownDigitsImageControls[serviceID].h1 = h1
    FBAdsCountDownDigitsImageControls[serviceID].m0 = m0
    FBAdsCountDownDigitsImageControls[serviceID].m1 = m1
    FBAdsCountDownDigitsImageControls[serviceID].s0 = s0
    FBAdsCountDownDigitsImageControls[serviceID].s1 = s1
end

function FBAdsSetButtonControl(serviceID, b)
    FBAdsButtonControl[serviceID] = b
end

--  ----------------------------------------------------------------------------------------------------------------
function FBAdsOnLoad()
    FBAdsCustomInit()
    FBAdsCountDownTimer = RegistTimerEvent(1, FBAdsCountDownTimerFunction, nil)
    FBAdsEnableTimer()
    GoogleAdMobToggleTestAd(GoogleAdsTestModeEnabled())

    for i = 0, 9 do
        thisGroup:RetainImage(FBAdsImages.whiteNumbers[i])
    end

    for i, v in ipairs(FBAdsServiceIDArray) do
        FBAdsGetStaticConfigData(v)
        FBAdsStateData[v] = {}
        if FBAdsIsEnabled(v) then        
            thisGroup:RetainImage(FBAdsImages.serviceButton[v].Available)
            thisGroup:RetainImage(FBAdsImages.serviceButton[v].Unavailable)
        end
    end
end

function FBAdsOnShow()
    -- Implementation here
    for i, v in ipairs(FBAdsServiceIDArray) do
        FBAdsRefreshStateData(v)
        FBAdsCountDownOnce(v)
    end
end
--  --------------------------------------------------------------------------------------------------------------

function FBAdsEnableTimer()
    -- Implementation here
    EnableTimer(FBAdsCountDownTimer)
end

function FBAdsDisableTimer()
    -- Implementation here
    DisableTimer(FBAdsCountDownTimer)
end

function FBAdsCountDownTimerFunction()
    -- XCLOG("ok in FBAdsCountDownTimerFunction...")    
    for i, v in ipairs(FBAdsServiceIDArray) do
        FBAdsCountDownOnce(v)
    end
end

function FBAdsCountDownOnce(serviceID)
    -- Implementation here
    local lastIndex = #(FBAdsStateData[serviceID])
    -- XCLOG("ok in FBAdsCountDownOnce...lastIndex:" .. tostring(lastIndex) .. " dailyCount:" .. tostring(FBAdsStaticConfigData[serviceID].dailyCount))

    local lastTime = FBAdsStateData[serviceID][lastIndex]
    if lastTime == nil then
        lastTime = 0
    end
    local nextIndex = lastIndex + 1
    local CDTime = FBAdsStaticConfigData[serviceID].viewInterval[nextIndex]
    if CDTime == nil then
        CDTime = 0
    end
    local serverTime = DataCenterGetServerTime()
    local timeLeft = (lastTime + CDTime) - serverTime
    if timeLeft < 0 then
        timeLeft = 0
    end
    -- XCLOG("ok in FBAdsCountDownOnce...CDTime:" .. tostring(CDTime) .. " lastTime:" .. tostring(lastTime) .. " timeLeft:" .. tostring(timeLeft))
    RefreshCountDown(serviceID, timeLeft)
end

function RefreshCountDown(serviceID, timeLeft)
    XCLOG("ok in RefreshCountDown serviceID:" .. tostring(serviceID) .. " timeLeft:" .. tostring(timeLeft))
    FBAdsSetCountDownDigits(serviceID, timeLeft)
    local doneTime = #(FBAdsStateData[serviceID])

    local adsServiceAvailability = CheckAdsServiceAvailability()
    XCLOG("ok in RefreshCountDown doneTime:" .. tostring(doneTime) .. " FBAdsStaticConfigData[serviceID].dailyCount:" .. tostring(FBAdsStaticConfigData[serviceID].dailyCount) .. " adsServiceAvailability:" .. tostring(adsServiceAvailability))
    if timeLeft <= 0 and doneTime < FBAdsStaticConfigData[serviceID].dailyCount and adsServiceAvailability > 0 then
        FBAdsSetAvailable(serviceID)
    else
        FBAdsSetUnavailable(serviceID)
    end

    if CheckAdsServiceAvailability() < AdsProviderID_Max then
        FBAdsDelayedLoadAd()
    end
end

function OnClickFBAdsServiceButton(btn)
    local serviceID = tonumber(btn:getTag())
    FBAdsPlayingServiceID = serviceID
    -- FBAdsIsPlaying = true
    PauseBackgroundMusic()
    SelectAdsServiceAndShowAd(serviceID)
    FBAdsDisableTimer()
end

function FBAdsOnRewardedVideoCompletedWrapper(is)
    if is:available() then
        local adID = is:readInt()
        XCLOG("ok in FBAdsOnRewardedVideoCompletedWrapper... adID : " .. tostring(adID))
        FBAdsAnimatingDriverControl:setDelayEvent(0.1, "FBAdsOnRewardedVideoCompleted", adID, 0)
    end
end

function FBAdsOnRewardedVideoCompleted(ft, c, ud)
    XCLOG("ok in FBAdsOnRewardedVideoCompleted... ud : " .. tostring(ud))
    local serviceID = ud
    FBAdsPlayingServiceID = 0
    -- FBAdsIsPlaying = false 
    CurrentInProgressAdsProviderID = 0
    FBAdsAnimatingDriverControl:setDelayEvent(1, "FBAdsResumeBackgroundMusicWrapper", 0, 0)
    FBAdsDelayedLoadAd()
    if FBAdsServiceCallingFunction[serviceID] ~= nil then
        XCLOG("ok in FBAdsOnRewardedVideoCompleted... call")
        FBAdsServiceCallingFunction[serviceID]()
    end        
end

function FBAdsSetUnavailable(serviceID)
    FBAdsButtonControl[serviceID]:setTextStateImage(0, FBAdsImages.serviceButton[serviceID].Unavailable)
    FBAdsButtonControl[serviceID]:setTextStateImage(1, FBAdsImages.serviceButton[serviceID].Unavailable)
    FBAdsButtonControl[serviceID]:setEnable(false)
end

function FBAdsSetAvailable(serviceID)    
    FBAdsButtonControl[serviceID]:setTextStateImage(0, FBAdsImages.serviceButton[serviceID].Available)
    FBAdsButtonControl[serviceID]:setTextStateImage(1, FBAdsImages.serviceButton[serviceID].Available)
    FBAdsButtonControl[serviceID]:setEnable(true)
end

function FBAdsSetCountDownDigits(serviceID, inputSec)
    -- XCLOG("ok in FBAdsSetCountDownDigits .. inputSec:" .. tostring(inputSec))
    local hours = math.floor(inputSec / 3600)
    local minutes = math.floor((inputSec % 3600) / 60)
    local seconds = math.floor(inputSec  % 60)
    -- XCLOG("ok in FBAdsSetCountDownDigits ..hours:" .. tostring(hours))
    -- XCLOG("ok in FBAdsSetCountDownDigits ..minutes:" .. tostring(minutes))
    -- XCLOG("ok in FBAdsSetCountDownDigits ..seconds:" .. tostring(seconds))

    local hour0 = FBAdsImages.whiteNumbers[math.floor(hours / 10)]    
    local hour1 = FBAdsImages.whiteNumbers[math.floor(hours % 10)]    
    local min0 = FBAdsImages.whiteNumbers[math.floor(minutes / 10)]    
    local min1 = FBAdsImages.whiteNumbers[math.floor(minutes % 10)]    
    local sec0 = FBAdsImages.whiteNumbers[math.floor(seconds / 10)]        
    local sec1 = FBAdsImages.whiteNumbers[math.floor(seconds % 10)]
    
    FBAdsCountDownDigitsImageControls[serviceID].h0:setImage(hour0)
    FBAdsCountDownDigitsImageControls[serviceID].h1:setImage(hour1)
    FBAdsCountDownDigitsImageControls[serviceID].m0:setImage(min0)
    FBAdsCountDownDigitsImageControls[serviceID].m1:setImage(min1)
    FBAdsCountDownDigitsImageControls[serviceID].s0:setImage(sec0)
    FBAdsCountDownDigitsImageControls[serviceID].s1:setImage(sec1)    
end

function FBAdsResumeBackgroundMusicWrapper()
    ResumeBackgroundMusic()
end

function FBAdsDelayedLoadAd()    
    if FBAdsInLoadAdsCDTime == true then
        XCLOG("ok in FBAdsDelayedLoadAd ... early return")
        return
    end
    FBAdsInLoadAdsCDTime = true;
    XCLOG("ok in FBAdsDelayedLoadAd ... call FBAdsLoadAdWrapper in 15 sec.")
    FBAdsAnimatingDriverControl:setDelayEvent(15, "FBAdsLoadAdWrapper", 0, 0)
end

function FBAdsLoadAdWrapper()
    FBAdsInLoadAdsCDTime = false;
    LoadAdsServices()
end

-- ------------------------------------------------------------------------------------------------------------------------
-- ------------------------------------------------- Config && State      -------------------------------------------------
-- ------------------------------------------------------------------------------------------------------------------------

function FBAdsGetStaticConfigData(serviceID)
    FBAdsStaticConfigData[serviceID] = GetDataFromDataCenterByKey("activity_ad&&" .. tostring(serviceID))
    XCLOG("FBAdsGetStaticConfigData .... FBAdsStaticConfigData[" .. tostring(serviceID) .. "]:" .. tostring(json4lua_encode(FBAdsStaticConfigData[serviceID])))
end

function FBAdsRefreshStateData(serviceID)
    XCLOG("FBAdsRefreshStateData Before.... FBAdsStateData[" .. tostring(serviceID) .. "]:" .. tostring(json4lua_encode(FBAdsStateData[serviceID])))     
    FBAdsStateData[serviceID] = GetDataFromDataCenterByKey("UserArchive&&fb_advertise_data&&" .. tostring(serviceID))
    if FBAdsStateData[serviceID] == nil then
        FBAdsStateData[serviceID] = {}
    end
    XCLOG("FBAdsRefreshStateData After .... FBAdsStateData[" .. tostring(serviceID) .. "]:" .. tostring(json4lua_encode(FBAdsStateData[serviceID])))   
end

function FBAdsModifyStateData(serviceID)
    -- Implementation here
    XCLOG("FBAdsModifyStateData Before.... FBAdsStateData[" .. tostring(serviceID) .. "]:" .. tostring(json4lua_encode(FBAdsStateData[serviceID]))) 
    local serverTime = DataCenterGetServerTime()
    local i = #(FBAdsStateData[serviceID]) + 1
    FBAdsStateData[serviceID][i] = serverTime
    if GetDataFromDataCenterByKey("UserArchive&&fb_advertise_data&&" .. tostring(serviceID)) == nil then
        local allData = GetDataFromDataCenterByKey("UserArchive&&fb_advertise_data")        
        allData[tostring(serviceID)] = FBAdsStateData[serviceID]       
        DataCenterUpdateUserArchiveObject("UserArchive&&fb_advertise_data",json4lua_encode(allData))            
    else
        DataCenterUpdateUserArchiveObject("UserArchive&&fb_advertise_data&&" .. tostring(serviceID), json4lua_encode(FBAdsStateData[serviceID]))
    end
    XCLOG("FBAdsModifyStateData After .... FBAdsStateData[" .. tostring(serviceID) .. "]:" .. tostring(json4lua_encode(FBAdsStateData[serviceID])))
end




