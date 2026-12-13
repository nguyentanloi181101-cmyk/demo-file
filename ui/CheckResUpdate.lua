-- CheckResUpdate


-----------------------------------------------------------------------------------------------------------------
-- Predefines & Switches
ZipPackExtName		= "jpg"			--更新包的后缀名

EnableDownload0DayPackage = false -- 是否开启 0day 更新机制，适用所有平台
FlagFileNameFor0DayPackage = "/png/0DayIsReady"

-----------------------------------------------------------------------------------------------------------------
local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1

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

kResourceAddonTypeRole      = 1
kResourceAddonTypeChapter   = 2
kResourceAddonTypeUI        = 3

kBackEndCommEventHttpOpened 		= 0
kBackEndCommEventHttpReceived		= 1
kBackEndCommEventHttpError			= 2
kBackEndCommEventHttpTimeOut		= 3

EVENT_UPDATE_SEND_HEAD     = 10001;-- //发送更新头信息
EVENT_UPDATE_SEND_POST     = 10002;-- //发送POST请求 头
EVENT_UPDATE_RECV_HEAD     = 10003;-- //接收到头信息
EVENT_UPDATE_RECV_DATA     = 10004;-- //开始接受到数据信息
EVENT_UPDATE_COMPLETE      = 10005;-- //接收完成
EVENT_UPDATE_UNZIP_START   = 10006;-- //开始解压
EVENT_UPDATE_UNZIP_PROCESS = 10012;-- //解压过程中
EVENT_UPDATE_UNZIP_END     = 10007;-- //完成解压
EVENT_UPDATE_ERROR         = 10008;-- //资源更新出错
EVENT_UNZIP_ERROR          = 10009;-- //资源更新出错
EVENT_UPDATE_GETBIND_INFO  = 10010;-- //获取绑定信息
EVENT_UPDATE_VERSION_INFO  = 10011;-- //获取 当前版本信息
EVENT_MESSAGE_OK_CALLBACK           = 1124  -- showMessage的ok回调
EVENT_MESSAGE_CANCEL_CALLBACK       = 1125  -- showMessage的cancel回调

EVENT_RESOURCE_DOWNLOAD_START_					= 9010
EVENT_RESOURCE_DOWNLOAD_FINISHED_				= 9011

EVENT_ON_ANDROID_OBB_MAIN_FILE_UNZIPPING = 210


EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST			= 9001

kUpdateBehaviorForceNoUpdate 	= "0"		-- 0: 强制不更新
kUpdateBehaviorNormalUpdate 	= "1"		-- 1: 当资源版本低时就更新

local ServerList 				= nil
local fakeQuickLoginFlag 		= 0
local SkipZoneNum     			= 0
local IsForAppStoreReviewLogin  = "0"
local ForceNoUpdate				= ""		
local NewResourceVersion		= ""
local CurrentResourceVersion 	= ""
local ValidClientVersion		= ""
local CurrentClientVersion		= ""
local ResourceUpdateURL			= ""
local ChannelID 				= ""
local AppStoreURL				= ""
local DownloadZipPackageUrl		= ""
local PatchSize					= 0
local Download0DayPackageUrl	= ""

local NeedShowUpdatePrompt 		= true

local SendCheckUpdateRequestLock = false

FirstDescView			= nil
UpdateBreathWordView 	= nil
ProgressBarBg 			= nil
ProgressBar				= nil
UpdateDescView 			= nil
DownloadPercentView 	= nil
DownloadSpeedView 		= nil

ProgressBarFullWidth	= 0
ProgressBarFullHeight	= 0

UpdateBreathWordViewAnimationID = 0


CanResponsetoUpdateEvent = false

ResourceUpdateTable = nil

TotalDownloadSize = 0
TotalDownloadItemNum = 0
TotalDownloadUrlTable = {}

-- 分包相关

kResourceAddonTypeRole              = 1
kResourceAddonTypeChapter           = 2
kResourceAddonTypeUI                = 3

____ResAddonRequestKey = {}
____ResAddonRequestKey[kResourceAddonTypeRole] = "roleAddon"
____ResAddonRequestKey[kResourceAddonTypeChapter] = "chapterAddon"
____ResAddonRequestKey[kResourceAddonTypeUI] = "UIAddon"

____RoleAddonUrl = nil
____ChapterAddonUrl = nil
____UIAddonUrl = nil
____SetupUserAddonPreferenceCallBackFunc = nil
IsUnzippingOBBMainFile = false

-- message box data
MessageGroup = nil
MessageParrentView = nil
MessageWindowTag = nil
MessageClickTarget = nil
MessageCallBack = nil
MessageCancleCallBack = nil
Error_Type = ""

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

--判断是否是越南平台
YN1PlatformChannels = {}
YN1PlatformChannels[CHANNEL_APP_YN]					= 1
YN1PlatformChannels[CHANNEL_ANDROID_YN]          	= 1
YN1PlatformChannels[CHANNEL_WIN_PHONE_8_YN]			= 1

YN2PlatformChannels = {}
YN2PlatformChannels[CHANNEL_APP_YN2]				= 1
YN2PlatformChannels[CHANNEL_ANDROID_YN2]			= 1
YN2PlatformChannels[CHANNEL_WIN_PHONE_8_YN2]		= 1

YN3PlatformChannels = {}
YN3PlatformChannels[CHANNEL_APP_YN3]				= 1
YN3PlatformChannels[CHANNEL_ANDROID_YN3]			= 1
YN3PlatformChannels[CHANNEL_WIN_PHONE_8_YN3]		= 1
YN3PlatformChannels[CHANNEL_GOOGLE_ANDROID_YN3]		= 1
YN3PlatformChannels[CHANNEL_APP_MKH]                = 1
YN3PlatformChannels[CHANNEL_ANDROID_MKH]            = 1

function IsYN1PlatformChannel()
	local channelId = getChannel()
    return (YN1PlatformChannels[channelId] == 1)
end

function IsYN2PlatformChannel()
	local channelId = getChannel()
    return (YN2PlatformChannels[channelId] == 1)
end

function IsYN3PlatformChannel()
	local channelId = getChannel()
    return (YN3PlatformChannels[channelId] == 1)
end

function IsYNPlatformChannel()
    return (IsYN1PlatformChannel() or IsYN2PlatformChannel() or IsYN3PlatformChannel())
end

local subChannelID = ""
local AndroidPackageName = ""
function onLoad()
	--XCLOG("ok in onLoad()")

	AndroidPackageName 		= getAndroidPackageName()
	--XCLOG("AndroidPackageName:[" .. tostring(AndroidPackageName) .. "]")

	FirstDescView 			= MainFrame_FirstDesc
	UpdateBreathWordView 	= MainFrame_word
	ProgressBarBg 			= MainFrame_ProgressBg
	ProgressBar				= MainFrame_progress
	UpdateDescView 			= MainFrame_UpdateDesc
	DownloadPercentView 	= MainFrame_DownloadPercent
	DownloadSpeedView 		= MainFrame_DownloadSpeed

	ProgressBarFullWidth	= MainFrame_progress:getWidth()
	ProgressBarFullHeight	= MainFrame_progress:getHeight()

	VersionLabel            = MainFrame_Version
	BuildLabel              = MainFrame_Build
	HealthMessage1 			= MainFrame_HealthMessage1
	HealthMessage2			= MainFrame_HealthMessage2
	thisGroup:addListener("UpdateManager")   	 
   	thisGroup:addListener("NetWork")
   	--XCLOG("ok in onLoad() 1")
    CancelVideoBtn:setHide(true)
	ChannelID = getConfig("channel")
	if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end

	--XCLOG("ok in onLoad() 1	subChannelID:" .. tostring(subChannelID))
	--XCLOG("ok in onLoad() 1	ShouldDownload0Day[subChannelID]:" .. tostring(ShouldDownload0Day[subChannelID]))
	if subChannelID ~= nil then
		EnableDownload0DayPackage = ShouldDownload0Day[subChannelID]
	end

    SplashScreenInit()
    SetupBackgroundImage(ChannelID)
    --XCLOG("ok in onLoad() 2")
    --当前版本号
    local curResVer = DataCenterGetResourceVersion()
    local currBuild = GetAppBuildNumber() 

    VersionLabel:setText("Ver "..getAppVersion() .. "." .. curResVer)
    BuildLabel:setText("Build "..currBuild)
    --XCLOG("ok in onLoad() 3")
    MainFrame_MainBg2:setHide(false)

    --ShowMessage(MainFrame, "nc", nil, "网络链接失败", nil, nil, SendCheckUpdateRequest, nil, false)
	LoadParticlesFXData()
	-- AddBgEffect()

	if (subChannelID == "mkh2mmc") or (subChannelID == "mkh2apple") or (subChannelID == "mkh2android") then
		thisGroup:RetainImage( "png/ui/background/loadingbg_MMC.png")
    	MainFrame_MainBg2:setImage("png/ui/background/loadingbg_MMC.png")
	end

	thisGroup:setHide(false)
end

function onShow()
	CurrentClientVersion	= getAppVersion()
    ClientUpdateURL		 	= nil
    UpdateBreathWordView:setHide(true)
    UpdateDescView:setHide(true)
    ProgressBarBg:setHide(true)
    ProgressBar:setHide(true)
    DownloadPercentView:setHide(true)
    DownloadSpeedView:setHide(true)

    ToggleBreathWordOff()
	if (SplashScreensChannel[ChannelID] == nil) or (SplashScreensChannel[ChannelID] == {}) then
		if (SplashScreensChannel[subChannelID] ~= nil) then
			ShowAddionalSplashScreen()
		else
			DoUpdateJob()		
		end
    else
		ShowAddionalSplashScreen()
    end
    ShowHealthMessage()
end

function DoUpdateJob()
	if IsOBBExternalAssetsModeEnabled() == true then
    	StartUnzipOBBMainFile()
    else
		SendCheckUpdateRequest()
	end

	ConfigMultiText()
	----XCLOG("OK IN CHECK RESOURCE UPDATE  onShow() CurrentResourceVersion : " .. CurrentResourceVersion)

	if ChannelID == CHANNEL_ANDROID_58PAY then
		thisGroup:RetainImage( "png/ui/windows/LoginWindow/enter_game_bg_58play.png")
    	MainFrame_MainBg2:setImage("png/ui/windows/LoginWindow/enter_game_bg_58play.png")
    	HidePiFeng()
    end
end

function ConfigMultiText()	
	local messageInfo = ""
	if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
		messageInfo = "Downloading game data..."
	elseif IsYNPlatformChannel() then
  		messageInfo = "Đang kiểm tra, vui lòng chờ..."
  	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  		messageInfo = "กำลังตรวจสอบไฟล์เกม กรุณารอสักครู่ …"
	  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
	  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or
  		ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  		messageInfo = "Downloading game data..."
	  elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
	  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW 
	  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  		messageInfo = "正在檢查遊戲資源更新，請稍候..."
  	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
  		messageInfo = "업데이트 확인 중,잠시 기다려 주세요."
  	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
  		messageInfo = "Cek update data game, harap tunggu..."
  	else
  		messageInfo = "正在检查游戏资源更新，请稍后..."
  	end
  	FirstDescView:setText(messageInfo)
end

function EnterLoginWindow()
	NeedShowUpdatePrompt = true
	showAwaitingPrompt("Loading...")
	MainFrame:setDelayEvent(0, "DoEnterLoginWindowDelayedJob", 0)
end

function DoEnterLoginWindowDelayedJob()
	local SFWindow = UI:LoadFromXml("ui/ScreenFrame.xml")
	if SFWindow ~= nil then
		SFWindow:setHide(false)
	end
	DataCenterLoadStaticConfig()
	local serverListString = json4lua_encode(ServerList)
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(serverListString)
	bos:writeUTF8(SkipZoneNum)
	-- ChrisHoo 20200909
	bos:writeInt(fakeQuickLoginFlag)
    local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST, bis, "LoginWindow", true)
	
	--XCLOG("DoEnterLoginWindowDelayedJob .... " .. tostring(serverListString))
	--XCLOG("DoEnterLoginWindowDelayedJob .... " .. tostring(SkipZoneNum))

	thisGroup:removeListener("UpdateManager")
	thisGroup:removeListener("NetWork")
	thisGroup:setHide(true)
	hideAwaitingPrompt()
end

function UpdateUnzipStateInfo(is)
	local total  	= is:readInt()
   	local current	= is:readInt()
   	local percent 	= is:readInt()
	local percent = current / total
	--XCLOG("OK IN UpdateUnzipStateInfo   current:" .. current .. " total:" .. total .. " percent:" .. percent)
	if percent > 1.0 then
		percent = 1.0
	end
	ProgressBar:setSize(percent * ProgressBarFullWidth, ProgressBarFullHeight)
end

function UpdateDownloadStateInfo(is)
   	local speed = is:readInt()
   	local len 	= is:readInt()
   	local total = is:readInt()
-- 	--XCLOG("OK IN UpdateDownloadStateInfo speed:" .. speed .. " len:" .. len .. " total:" .. total)
	local percent = len / total
	if percent > 1.0 then
		percent = 1.0
	end
--	DownloadPercentView:setText(tostring(int(percent * 100)) .. "%")
	DownloadSpeedView:setText(tostring(speed) .. "KB/s")
	ProgressBar:setSize(percent * ProgressBarFullWidth, ProgressBarFullHeight)
end

function gotoUpdateClient(self)
    if clientUpdateurl ~= "" then
        openUrl(clientUpdateurl)
    end
end

function SendCheckUpdateRequest()
	if SendCheckUpdateRequestLock == true then
		return
	end
	SendCheckUpdateRequestLock = true

	--XCLOG("OK IN SendCheckUpdateRequest   检测资源更新中")
	FirstDescView:setHide(false)
    UpdateDescView:setHide(true)
    DownloadPercentView:setHide(true)
    DownloadSpeedView:setHide(true)
	local currentResVer = DataCenterGetResourceVersion()
    sendBackEndLoginRequest(thisGroup, "get_zones2.php", "\"packageName\":\"" .. AndroidPackageName .. "\"," .. "\"currentResVer\":" .. currentResVer .. "," .. "\"clientVersion\":\"" .. CurrentClientVersion .. "\"", "OnSendCheckUpdateRequestCallBack", 1)
end

--{url} + {pf} + patch_{client_version}.zip
--{"cdn":"http://10.1.1.6/cdn/brave","client_version":"1.0.0","force_flag":"1","game_version":"1000","zones":{"1":{"name":"一鼓作气","openTime":1385870400,"zoneId":1},"2":{"name":"蒸蒸日上","openTime":1386043200,"zoneId":2},"3":{"name":"飞黄腾达","openTime":1386302400,"zoneId":3},"4":{"name":"四脚朝天","openTime":1386561600,"zoneId":4}}}
function OnSendCheckUpdateRequestCallBack(msgid, is)
	local ec = is:readInt()
    local ud = is:readInt()
    local str = is:readUTF8()
    --XCLOG( "str : " .. tostring(str) )
    --XCLOG( "OnSendCheckUpdateRequestCallBack ec : " .. ec)
    SendCheckUpdateRequestLock = false
    if (ec == 0) then
    	SendCheckUpdateRequestLock = false
		--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  str : " .. str)
	    local dataTable 			= json4lua_decode(str)
	    if dataTable.IsForAppStoreReview == 0 then
        	VersionLabel:setHide(false)
        	BuildLabel:setHide(false)
	    else
			VersionLabel:setHide(true)
        	BuildLabel:setHide(true)
		end
		--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  111")
	    if DataCenterSetTimeZone ~= nil then
	    	DataCenterSetTimeZone(dataTable.timezone.zoneNum, dataTable.timezone.zoneStringIOS, dataTable.timezone.zoneStringAndroid)
		end
		--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  112")
	    if dataTable.st ~= nil and dataTable.st == 3 then
	    	--XCLOG("OK IN OnSendCheckUpdateRequestCallBack   开服通告")
        	ShowMessage(MainFrame, "nc", nil, tostring(dataTable.msg), nil, nil, SendCheckUpdateRequest, nil, false )
		else	
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  113")
	    	if dataTable.game_version == nil then
				--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  操蛋 没有这个字段")				
				local messageInfo = ""
				if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
					messageInfo = "Sorry, data error, please try later. "
	    		elseif IsYNPlatformChannel() then
	    			messageInfo = "Có lỗi phát sinh, hãy thử lại sau."
	    		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
	    			messageInfo = "ขออภัย，ข้อมูลพื้นฐานผิดพลาด，ลองใหม่ในภายหลัง"
				elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
					or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
					or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH
                    or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
	    			messageInfo = "Sorry, data error, please try later. "
				elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
					or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW 
					or ChannelID == CHANNEL_ANDROID_COOINS_TW then
	    			messageInfo = "對不起，後臺返回資料錯誤，請稍後再試。"
	    		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
	    			messageInfo = "죄송합니다,배경설치 중 오류,잠시 후 다시 시도해 주세요."
	    		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	    			messageInfo = "Cek data error, silahkan coba lagi."
	    		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
	    			messageInfo = "ဂိမ္းအရင္းအျမစ္ update ကို စစ္ေဆးေနပါတယ္. ေခတၱေစာင့္ဆိုင္းေပးပါ"
	    		else
	    			messageInfo = "对不起，后台返回资料错误，请稍后再试。"
	    		end
        		ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateRequest, nil, false )
        	end
        	--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  114")
        	if dataTable.day0_url ~= nil and dataTable.day0_url ~= "" then
        		Download0DayPackageUrl = dataTable.ResAddonUrl .. dataTable.day0_url
			end
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  115")
			if dataTable.cdn ~= nil then
				ResourceUpdateURL	= dataTable.cdn
			end
        	if dataTable.IsForAppStoreReview == nil or dataTable.IsForAppStoreReview == 0 then
        		ResourceUpdateTable = dataTable.game_version
			else
				ResourceUpdateTable = {}
			end
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  116")
		    local UpdateTableString = "[\"" .. ResourceUpdateURL .. "\"," .. json4lua_encode(ResourceUpdateTable) .. "]"
		    DataCenterSetResUpdateTableString(UpdateTableString)
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  117")
			local TestBackendURL		= dataTable.redirect_url
			if TestBackendURL ~= nil and TestBackendURL ~= "" then
				--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  TestBackendURL : " .. TestBackendURL)
				setBackEndUrlDomainName(TestBackendURL)
				SendCheckUpdateRequest()
				return
			end
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  118")	
			AppStoreURL					= dataTable.app_url
			if AppStoreURL == nil then
				AppStoreURL = ""
			end
            --XCLOG("OK IN OnSendCheckUpdateRequestCallBack  AppStoreURL : " .. tostring(AppStoreURL))
			ForceNoUpdate				= dataTable.force_flag
			ServerList 					= dataTable.zones
			SkipZoneNum					= dataTable.skipZoneNum			
			if SkipZoneNum == nil then
				SkipZoneNum = 0
			end
			--XCLOG("ok in OnSendCheckUpdateRequestCallBack....." .. tostring(SkipZoneNum))
			IsForAppStoreReviewLogin    = dataTable.IsForAppStoreReview
			-- Chrishoo
			fakeQuickLoginFlag = IsForAppStoreReviewLogin
			
			local ResSrcFlag = tostring(getConfig("ResCDNSource"))
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  ResSrcFlag : " .. tostring(ResSrcFlag))
			if ResSrcFlag == "testcdn" then
				ResourceUpdateURL = dataTable.test_cdn
				if ResourceUpdateURL == nil then
					ResourceUpdateURL = ""
				end
				--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  ResourceUpdateURL was changed to : " .. tostring(ResourceUpdateURL))
			end

			DataCenterUpdateResourceVersion()
			CurrentResourceVersion 		= DataCenterGetResourceVersion()
			ValidClientVersion  		= dataTable.client_version
			
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  ForceNoUpdate : " .. ForceNoUpdate)
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  ResourceUpdateURL : " .. ResourceUpdateURL)
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  NewResourceVersion : " .. NewResourceVersion)
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  CurrentResourceVersion : " .. CurrentResourceVersion)
			--XCLOG("OK IN OnSendCheckUpdateRequestCallBack  ValidClientVersion : " .. ValidClientVersion)

			if getPlatformToStr() == "Windows Phone 8" and IsRunningOnLowMemoryDevice() == true then
				if dataTable.RoleAddon_LD ~= nil and dataTable.ChapterAddon_LD ~= nil and dataTable.UIAddon_LD ~= nil and dataTable.ResAddonUrl ~= nil then
					PushResAddonUrlToDataCenterSL(json4lua_encode(dataTable.ResAddonUrl), json4lua_encode(dataTable.RoleAddon_LD), json4lua_encode(dataTable.ChapterAddon_LD), json4lua_encode(dataTable.UIAddon_LD))
				end
			else
				if dataTable.RoleAddon ~= nil and dataTable.ChapterAddon ~= nil and dataTable.UIAddon ~= nil and dataTable.ResAddonUrl ~= nil then
					PushResAddonUrlToDataCenterSL(json4lua_encode(dataTable.ResAddonUrl), json4lua_encode(dataTable.RoleAddon), json4lua_encode(dataTable.ChapterAddon), json4lua_encode(dataTable.UIAddon))
				end
			end
			DealWithUpdate()
	    end
	elseif (ec == 1010) then
		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "New server is coming soon, so stay tuned."
		elseif IsYNPlatformChannel() then
	   		messageInfo = "Sắp có server mới, hãy đợi nhé!"
	   	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
	   		messageInfo = "พื้นที่ใหม่จะเปิดเร็วๆนี้ โปรดติดตาม！"
		   elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US 
		   or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 
		   or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
	   		messageInfo = "New server is coming soon, so stay tuned."
		   elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
		   or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW 
		   or ChannelID == CHANNEL_ANDROID_COOINS_TW then
	   		messageInfo = "新區即將開放，敬請期待！"
	   	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
	    	messageInfo = "서버 준비중,기대해 주세요!"
	   	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   		messageInfo = "Server baru segera hadir, jadi bersiaplah."
	   	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
	   		messageInfo = "ဆာဗာအသစ္ကို မၾကာခင္ဖြင့္ေတာ့မွာပါ. နားစြင့္ထားၾကပါဦး!"
	   	else
	   		messageInfo = "新区即将开放，敬请期待！"
	   	end
		ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateRequest, nil, false)

	else
        --XCLOG("OK IN SendCheckUpdateRequest   网络链接失败,请检查网络链接")
		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Failed to connect to the network, please check Internet connections and retry."
		elseif IsYNPlatformChannel() then
	   		messageInfo = "Lỗi mạng, hãy thử lại!"
	   	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
	   		messageInfo = "การเชื่อมต่อล้มเหลว,ตรวจสอบระบบและลองใหม่ภายหลัง"
		   elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		   or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
		   or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
	   		messageInfo = "Failed to connect to the network, please check Internet connections and retry."
	   	elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or   ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
	   		messageInfo = "網路連結失敗,請檢查網路連結後重試。"
	   	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
	    	messageInfo = "연결실패, 인터넷 확인 후 다시 시도해 주세요."
	    elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   		messageInfo = "Gagal terhubung ke jaringan, silahkan cek koneksi internet lalu coba lagi."
	   	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
	   		messageInfo = "ကြန္နရွင္လုိင္း မေကာင္းပါ. ကြန္နရွင္ကို ျပန္လည္စစ္ေဆးပါ."
	   	else
	   		messageInfo = "网络连接失败，请检查网络连接后重试。"
	   	end
        ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateRequest, nil, false )
    end

    -- ****************
    -- 资源加载出错，问题集中化处理：出错后点击确定发送出错信息到后台，包括uid、设备号、使用网络等信息
    -- ****************
    if Error_Type ~= "" then
    	--渠道号，客户端版本号,资源版本号（当前），资源版本号（即将下载），出错的URL，build号、设备号
    	local channelId = ChannelID
    	local clientId = CurrentClientVersion
    	local currentResId = CurrentResourceVersion
    	local downloadResId = NewResourceVersion
    	local errorUrl = DownloadZipPackageUrl
    	local buildId = GetAppBuildNumber()
    	local deviceId = getDeviceID()

		local dataStr = "crash_log|"..Error_Type..","..channelId..","..clientId..","..currentResId..","..downloadResId..","..errorUrl..","..buildId..","..deviceId
    	--XCLOG("错误日志："..dataStr)
    	sendBuiltInStatEvent(dataStr)
    end
    Error_Type = ""
end



function ValidateClientVersion()
	local CurrentClientVersionNum1 = 1
	local CurrentClientVersionNum2 = 0
	local CurrentClientVersionNum3 = 0
	local ValidClientVersionNum1 = 1
	local ValidClientVersionNum2 = 0
	local ValidClientVersionNum3 = 0
	--XCLOG("OK IN ValidateClientVersion .. CurrentClientVersion:" .. CurrentClientVersion .. " ValidClientVersion:" .. ValidClientVersion)
	local ct = Split(CurrentClientVersion, "%.")
	if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) then
		CurrentClientVersionNum1 = tonumber(ct[1])
		if CurrentClientVersionNum1 == nil then
			CurrentClientVersionNum1 = 1
		end
	end
	if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) and (ct[2] ~= nil and tonumber(ct[2]) ~= nil) then
		CurrentClientVersionNum2 = tonumber(ct[2])
		if CurrentClientVersionNum2 == nil then
			CurrentClientVersionNum2 = 0
		end
	end
	if (ct[1] ~= nil and tonumber(ct[1]) ~= nil) and (ct[2] ~= nil and tonumber(ct[2]) ~= nil) and (ct[3] ~= nil and tonumber(ct[3]) ~= nil) then
		CurrentClientVersionNum3 = tonumber(ct[3])
		if CurrentClientVersionNum3 == nil then
			CurrentClientVersionNum3 = 0
		end
	end
	local vt = Split(ValidClientVersion, "%.")
	if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) then
		ValidClientVersionNum1 = tonumber(vt[1])
		if ValidClientVersionNum1 == nil then
			ValidClientVersionNum1 = 1
		end
	end
	if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) and (vt[2] ~= nil and tonumber(vt[2]) ~= nil) then
		ValidClientVersionNum2 = tonumber(vt[2])
		if ValidClientVersionNum2 == nil then
			ValidClientVersionNum2 = 0
		end
	end
	if (vt[1] ~= nil and tonumber(vt[1]) ~= nil) and (vt[2] ~= nil and tonumber(vt[2]) ~= nil) and (vt[3] ~= nil and tonumber(vt[3]) ~= nil) then
		ValidClientVersionNum3 = tonumber(vt[3])
		if ValidClientVersionNum3 == nil then
			ValidClientVersionNum3 = 0
		end
	end
	--XCLOG("OK IN ValidateClientVersion .. CurrentClientVersion:" .. CurrentClientVersionNum1 .. " " .. CurrentClientVersionNum2 .. " " .. CurrentClientVersionNum3)
	--XCLOG("OK IN ValidateClientVersion .. ValidClientVersion:" .. ValidClientVersionNum1 .. " " .. ValidClientVersionNum2 .. " " .. ValidClientVersionNum3)
	if CurrentClientVersionNum1 > ValidClientVersionNum1 then
		--XCLOG("OK IN ValidateClientVersion First Valid Successful!  PASS VALIDATION.")
		return true
	elseif CurrentClientVersionNum1 == ValidClientVersionNum1 then
		--XCLOG("OK IN ValidateClientVersion First Same Version Check Second ...")
		if CurrentClientVersionNum2 > ValidClientVersionNum2 then
			--XCLOG("OK IN ValidateClientVersion Second Valid Successful!  PASS VALIDATION.")
			return true
		elseif CurrentClientVersionNum2 == ValidClientVersionNum2 then
			--XCLOG("OK IN ValidateClientVersion Second Same Version Check Third ...")
			if CurrentClientVersionNum3 > ValidClientVersionNum3 then
				--XCLOG("OK IN ValidateClientVersion Third Valid Successful!  PASS VALIDATION.")
				return true
			elseif CurrentClientVersionNum3 == ValidClientVersionNum3 then
				--XCLOG("OK IN ValidateClientVersion Third Same Version.  PASS VALIDATION.")
				return true
			else
				--XCLOG("OK IN ValidateClientVersion Third Valid Failed! VALIDATION Failed.")
				return false
			end
		else
			--XCLOG("OK IN ValidateClientVersion Second Valid Failed! VALIDATION Failed.")
			return false
		end
	else
		--XCLOG("OK IN ValidateClientVersion First Valid Failed! VALIDATION Failed.")
		return false
	end
end

function DealWithUpdate()	
	--XCLOG("OK IN DealWithUpdate .. ValidClientVersion:" .. ValidClientVersion .. " CurrentClientVersion:" .. CurrentClientVersion)
	if ValidateClientVersion() == false then  -- 需要强制更新客户端
		local messageInfo = ""
		local btnTxt = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "The current client version is too low, please get the latest version in the platform."
		    btnTxt 		= "Update now"
		elseif IsYNPlatformChannel() then
			messageInfo = "Phiên bản hiện tại quá cũ, hãy tải phiên bản mới."
			btnTxt 		= "Cập nhật"
		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
		    messageInfo = "ตัวเกมเป็นเวอร์ชั่นเก่า กรุณาอัพเดทเป็นเวอร์ชั่นล่าสุด"
		    btnTxt 		= "กำลังอัพเดท"
		elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
		or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH
            or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
		    messageInfo = "The current client version is too low, please get the latest version in the platform."
		    btnTxt 		= "Update now"
		elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
			messageInfo = "當前客戶端版本過低，請前往平臺獲取最新版本。"
		    btnTxt 		= "現在更新"
		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
	    	messageInfo = "버전이 맞지 않습니다.최신버전을 이용해 주세요."
	    	btnTxt 		= "업데이트 중"
	    elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   		messageInfo = "Versi client game tidak sesuai, silahkan update versi client yang terbaru."
	   		btnTxt 		= "Update"
	   	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
	   		messageInfo = "လက္ရွိဗားရွင္းေဟာင္းေနပါတယ္. ပလက္ေဖာင္းဆီ သြားေရာက္ပါ"
	   		btnTxt 		= "Update"
		else
		    messageInfo = "当前客户端版本过低，请前往平台获取最新版本。"
		    btnTxt 		= "現在更新"
		end
		ShowMessage(MainFrame, "nc", nil, messageInfo, btnTxt, nil, GotoAppStoreForUpdate, nil, false)
	else
		--XCLOG("DealWithUpdate ForceNoUpdate .... " .. tostring(ForceNoUpdate) .. "kUpdateBehaviorForceNoUpdate:" .. kUpdateBehaviorForceNoUpdate)
		if ForceNoUpdate == kUpdateBehaviorForceNoUpdate then	-- 强制不更新
			EnterLoginWindow()
		else
			DealWithUpdateTable()
		end
	end
end

function NeedToDownload0DayPackage()
	--XCLOG("NeedToDownload0DayPackage Download0DayPackageUrl .... " .. tostring(Download0DayPackageUrl))
	--XCLOG("NeedToDownload0DayPackage EnableDownload0DayPackage .... " .. tostring(EnableDownload0DayPackage))
	if (EnableDownload0DayPackage == true and fileIsExist(GetDocumentsDir() .. FlagFileNameFor0DayPackage) == false and Download0DayPackageUrl ~= "") then
		return true
	else
		return false
	end
end

function DealWithUpdateTable()
	--XCLOG("ok in DealWithUpdateTable ... ")
	local UpdateItemNum = #(ResourceUpdateTable)
	local UpdateItem = nil
	local NewResVer = 0
	local CurrrentResVer = tonumber(CurrentResourceVersion)

	if NeedToDownload0DayPackage() == true then
		NeedShowUpdatePrompt = false
		TotalDownloadItemNum = TotalDownloadItemNum + 1
		if getChannel() == "winphone8" and IsRunningOnLowMemoryDevice() == true then
			TotalDownloadUrlTable[TotalDownloadItemNum] = Download0DayPackageUrl .. "_LD." .. ZipPackExtName
		else
			TotalDownloadUrlTable[TotalDownloadItemNum] = Download0DayPackageUrl .. "." .. ZipPackExtName
		end
	end
	--XCLOG("ok in DealWithUpdateTable ... UpdateItemNum:" .. tostring(UpdateItemNum))
	
	for i = 1, UpdateItemNum do
		UpdateItem = ResourceUpdateTable[i]
		if UpdateItem ~= nil and UpdateItem[1] ~= nil and UpdateItem[2] ~= nil and UpdateItem[3] ~= nil then
			NewResVer = tonumber(UpdateItem[1])
			--XCLOG("ok in DealWithUpdateTable ...   CurrrentResVer[" .. tostring(CurrrentResVer) .. "] NewResVer[" .. tostring(NewResVer) .. "]")
			if CurrrentResVer == nil or NewResVer == nil or (CurrrentResVer < NewResVer) then
				local isize = tonumber(UpdateItem[2])
				if isize == nil then
					isize = 0
				end
				TotalDownloadSize = TotalDownloadSize + isize
				TotalDownloadItemNum = TotalDownloadItemNum + 1

				local iurl = ""
				local ResSrcFlag = tostring(getConfig("ResCDNSource"))
				if ResSrcFlag == "testcdn" then
					iurl		= ResourceUpdateURL .. "/test/appstore/" .. tostring(NewResVer) .. "/patch_" .. tostring(NewResVer) .. ".zip"
				else
					iurl		= ResourceUpdateURL .. "/common/patch_" .. tostring(NewResVer) .. "." .. ZipPackExtName
				end
				TotalDownloadUrlTable[TotalDownloadItemNum] = iurl
				-- --XCLOG("ok in DealWithUpdateTable ...   TotalDownloadUrlTable[" .. tostring(TotalDownloadItemNum) .. "]:" .. iurl)
			end
		end
	end

	
	if TotalDownloadItemNum <= 0 then
		EnterLoginWindow()
		return
	end

	if (PlatformM50DownloadBegin ~= nil) then
    	PlatformM50DownloadBegin()
    end
    if (PlatformMyanmarDownloadBegin ~= nil) then
    	PlatformMyanmarDownloadBegin()
    end
    if (PlatformMKHTrackingUpdateStart ~= nil) then
    	PlatformMKHTrackingUpdateStart()
    end
	if NeedShowUpdatePrompt == true then
		local cancleBtntxt = ""
		local okBtnTxt = ""
		local UpdatePromptMessage = ""

		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			cancleBtntxt 	= "Update later"
		    okBtnTxt 		= "Update now"
		    UpdatePromptMessage = "Hero, the update size is " .. FormatPatchSize(TotalDownloadSize) .. "MB， sure to update now?"
		elseif IsYNPlatformChannel() then
			cancleBtntxt 	= "Để sau"
			okBtnTxt 		= "Cập nhật"
			UpdatePromptMessage = "Gói dữ liệu" .. FormatPatchSize(TotalDownloadSize) .. "MB, cập nhật không?"
		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
		    cancleBtntxt 	= "อัพเดทภายหลัง"
		    okBtnTxt 		= "กำลังอัพเดท"
		    UpdatePromptMessage = "ไฟล์อัพเดทมีขนาด" .. FormatPatchSize(TotalDownloadSize) .. "MB，ต้องการอัพเดท？"
		elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN 
		or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU 
		or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH
            or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
		    cancleBtntxt 	= "Update later"
		    okBtnTxt 		= "Update now"
		    UpdatePromptMessage = "Hero, the update size is " .. FormatPatchSize(TotalDownloadSize) .. "MB， sure to update now?"
		elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
			cancleBtntxt 	= "稍後更新"
		    okBtnTxt 		= "現在更新"
		    UpdatePromptMessage = "少俠，本次更新大小為" .. FormatPatchSize(TotalDownloadSize) .. "MB，現在更新嗎？"
		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			cancleBtntxt 	= "취소"
		    okBtnTxt 		= "업데이트"
		    UpdatePromptMessage = "소협님, 업데이트 용량 " .. FormatPatchSize(TotalDownloadSize) .. "MB가 필요합니다,지금 하시겠습니까?"
		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   		cancleBtntxt 	= "Skip"
		    okBtnTxt 		= "Update"
		    UpdatePromptMessage = "Update data sebesar" .. FormatPatchSize(TotalDownloadSize) .. "MB, ingin lanjut?"
		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
			cancleBtntxt 	= "ပယ္ဖ်က္မယ္"
		    okBtnTxt 		= "အတည္ျပဳ"
		    UpdatePromptMessage = "ဟီးရိုး ဒီ update အရြယ္အစား" .. FormatPatchSize(TotalDownloadSize) .. "MB. update လုပ္မလား?"
		else
		    cancleBtntxt 	= "稍后更新"
		    okBtnTxt 		= "现在更新"
		    UpdatePromptMessage = "少侠，本次更新大小为" .. FormatPatchSize(TotalDownloadSize) .. "MB，现在更新吗？"
		end

		ShowMessage(MainFrame, "nc", nil, UpdatePromptMessage, okBtnTxt, cancleBtntxt, StartTheResUpdateJob, QuitGame, true)
	else
		if (PlatformM50LoginFirst ~= nil) then
			PlatformM50LoginFirst()
		end
		if (PlatformMyanmarLoginFirst ~= nil) then
			PlatformMyanmarLoginFirst()
		end
		
		StartTheResUpdateJob()
	end
end

function StartTheResUpdateJob()
	--XCLOG("ok in StartTheResUpdateJob .. ")
	local bos = ByteArrayOutputStream()
    bos:writeUTF8(thisGroup:getID())
    bos:writeInt(TotalDownloadItemNum)
    for i = 1, TotalDownloadItemNum do
        bos:writeUTF8(TotalDownloadUrlTable[i])
        bos:writeUTF8("")
        bos:writeInt(0)
    end
    local bis = OutputStreamToInputStream(bos)
    --XCLOG("ok in StartTheResUpdateJob .. TotalDownloadItemNum:" .. tostring(TotalDownloadItemNum))
    sendEvent(EVENT_RESOURCE_DOWNLOAD_START_, bis, "ResourceDownload")
end


function FormatPatchSize(v)
	return string.format("%0.1f", (v / 1000))
end

function BeginResourceUpdate()
	FirstDescView:setHide(true)
	ToggleBreathWordOff()
	ToggleBreathWordOn()	
	UpdateDescView:setHide(false)

	local messageInfo = ""
	if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
		messageInfo = "Downloading game resources..."
	elseif IsYNPlatformChannel() then
  		messageInfo = "Đang tải dữ liệu, vui lòng chờ..."
  	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  		messageInfo = "กำลังดาวโหลดแต่ติดตั้งตัวอัพเดท รอสักครู่..."
	  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
	  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
	  or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  		messageInfo = "Downloading game resources..."
  	elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  		messageInfo = "正在下載遊戲資源更新，請稍候..."
  	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
		messageInfo = "리소스 업데이트 중,잠시 기다려 주세요..."
	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   	messageInfo = "Download update data, harap tunggu..."
	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
		messageInfo = "ဂိမ္းအရင္းအျမစ္ update ကို ေဒါင္းလုဒ္ဆြဲေနပါတယ္. ေစာင့္ဆိုင္းေပးပါ"
  	else
 		messageInfo = "正在下载游戏资源更新，请稍后..."
  	end
	UpdateDescView:setText(messageInfo)

	ProgressBarBg:setHide(false)
	ProgressBar:setHide(false)
	ProgressBar:setSize(0, ProgressBarFullHeight)
	
	DownloadPercentView:setHide(true)
	DownloadPercentView:setText("0%")
	DownloadSpeedView:setHide(false)
	DownloadSpeedView:setText("---KB/s")
	CanResponsetoUpdateEvent = true
	startUpdateResource(DownloadZipPackageUrl)
	getResourceUpdateInfo()
end

function QuitGame()
	playVideo()
end

function GotoAppStoreForUpdate()
	local messageInfo = ""
	local btnTxt = ""
	if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
		messageInfo = "The current client version is too low, please get the latest version in the platform."
	    btnTxt 		= "Update now"
	elseif IsYNPlatformChannel() then
		messageInfo = "Phiên bản hiện tại quá cũ, hãy tải phiên bản mới."
		btnTxt 		= "Cập nhật"
	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
	    messageInfo = "ตัวเกมเป็นเวอร์ชั่นเก่า กรุณาอัพเดทเป็นเวอร์ชั่นล่าสุด"
	    btnTxt 		= "กำลังอัพเดท"
	elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
	or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
	or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
	    messageInfo = "The current client version is too low, please get the latest version in the platform."
	    btnTxt 		= "Update now"
	elseif ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY 
	or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
		messageInfo = "當前客戶端版本過低，請前往平臺獲取最新版本。"
	    btnTxt 		= "現在更新"
	 elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
		messageInfo = "버전이 맞지 않습니다.최신버전을 이용해 주세요."
	    btnTxt 		= "업데이트 중"
	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   	messageInfo = "Versi client game tidak sesuai, silahkan update versi client yang terbaru."
	    btnTxt 		= "Update"
	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
		messageInfo = "လက္ရွိဗားရွင္းေဟာင္းေနပါတယ္. ပလက္ေဖာင္းဆီ သြားေရာက္ပါ"
	    btnTxt 		= "Update"
	else
	    messageInfo = "当前客户端版本过低，请前往平台获取最新版本。"
	    btnTxt 		= "現在更新"
	end
	ShowMessage(MainFrame, "nc", nil, messageInfo, btnTxt, nil, GotoAppStoreForUpdate, nil, false)
	if getPlatformToStr() == "Windows Phone 8" then
		showWindowsPhoneStoreAppDetail(AppStoreURL)
	else 
		if AppStoreURL ~= nil and AppStoreURL ~= "" then
			--XCLOG("OK IN GotoAppStoreForUpdate ... URL:" .. AppStoreURL)
			openUrl(AppStoreURL)
		end
	end
end

function onEvent(msgid, is)
	if msgid == EVENT_ON_ANDROID_OBB_MAIN_FILE_UNZIPPING then
		if IsUnzippingOBBMainFile == true then
			UpdateOBBMainFileProgress(is)
		end

    elseif msgid == EVENT_UPDATE_SEND_HEAD then
--        --XCLOG("ok in checkupdate onEvent   发送下载请求!")
        if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_SEND_POST then
--        --XCLOG("ok in checkupdate onEvent   发送下载请求!")
        if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_RECV_HEAD then
--        --XCLOG("ok in checkupdate onEvent   准备下载!")
    	if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_RECV_DATA then
--    	--XCLOG("ok in checkupdate onEvent   数据已经接收!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_COMPLETE then
--    	--XCLOG("ok in checkupdate onEvent   下载完成!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_UNZIP_START then
    	--XCLOG("ok in checkupdate onEvent   资源更新开始!")
    	if CanResponsetoUpdateEvent == false then
			return
		end

		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Unzipping game resources, please wait..."
		elseif IsYNPlatformChannel() then
  			messageInfo = "Đang giải nén, vui lòng chờ..."
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "กำลังแตกไฟล์เกม รอสักครู่…"
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
		  or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			messageInfo = "Unzipping game resources, please wait..."
		  elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
		  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW 
		  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  			messageInfo = "正在解壓縮遊戲資源，請稍後…"
  		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			messageInfo = "압축해제중, 잠시 기다려 주세요..."
		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
	   		messageInfo = "Ekstrak game data, harap tunggu..."
	   	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
	   		messageInfo = "ဂိမ္းအရင္းအျမစ္ေတြကို ထုတ္ႏုတ္ေနပါတယ္. ေစာင့္ဆိုင္းေပးပါ ..."
  		else
  			messageInfo = "正在解压缩游戏资源，请稍后…"
  		end
        UpdateDescView:setText(messageInfo)
    elseif msgid == EVENT_UPDATE_UNZIP_PROCESS then
        --XCLOG("ok in checkupdate onEvent   解压缩中")
        if CanResponsetoUpdateEvent == false then
			return
		end
        UpdateUnzipStateInfo(is)
        
    elseif msgid == EVENT_UPDATE_UNZIP_END then
		--XCLOG("ok in checkupdate onEvent   解压缩完毕!")
		if CanResponsetoUpdateEvent == false then
			return
		end
		CanResponsetoUpdateEvent = false
		Error_Type = ""
		ProgressBar:setSize(ProgressBarFullWidth, ProgressBarFullHeight)
		SendCheckUpdateRequestLock = false
		DataCenterUpdateResourceVersion()
		SendCheckUpdateRequest()
		
    elseif msgid == EVENT_UPDATE_ERROR then
        --XCLOG("ok in checkupdate onEvent   资源更新出错,请重试!")
        if CanResponsetoUpdateEvent == false then
			return
		end
		CanResponsetoUpdateEvent = false
        SendCheckUpdateRequestLock = false
        Error_Type = "UPDATE_ERROR"

		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
		elseif IsYNPlatformChannel() then
  			messageInfo = "Hiện mạng không ổn định, hãy thử lại"
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "ดาวโหลดล้มเหลว กด OK เพื่อลองใหม่อีกครั้ง "
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
		  or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
		  elseif ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW 
		  or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  			messageInfo = "當前網絡不佳, 按確定重試。"
  		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			messageInfo = "리소스 업데이트 오류, 확인 후 다시 시도해 주세요."
		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
			messageInfo = "Update error, silahkan tekan Yes untuk mengulang."
		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
			messageInfo = "အရင္းအျမစ္ update ခ်ိဳ႕ယြင္းခ်က္. ျပန္လည္ႀကိဳးစားဖို႔ အတည္ျပဳကို ႏွိပ္ပါ."
  		else
  			messageInfo = "当前网络不佳，按确定重试。"
  		end
        ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateRequest, nil, false)
        
	elseif msgid == EVENT_UNZIP_ERROR then
        --XCLOG("ok in checkupdate onEvent   资源解压出错,空间不足,请清理空间后重试!")
        if CanResponsetoUpdateEvent == false then
			return
		end
		CanResponsetoUpdateEvent = false
        SendCheckUpdateRequestLock = false
        Error_Type = "UNZIP_ERROR"

		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Resources unzipped error, please press ".."Yes".." to try again."
		elseif IsYNPlatformChannel() then
  			messageInfo = "Giải nén thất bại, hãy thử lại."
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "การติดตั้งล้มเหลว กด OK เพื่อลองใหม่อีกครั้ง"
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN 
		  or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU 
		  or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			messageInfo = "Resources unzipped error, please press ".."Yes".." to try again."
		  elseif ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW 
		  or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  			messageInfo = "資源解壓出錯, 按確定重試。"
  		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
			messageInfo = "압축해제 오류, 확인 후 다시 시도해 주세요."
		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
			messageInfo = "Ekstrak data error, silahkan tekan Yes untuk mengulang."
		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
			messageInfo = "အရင္းအျမစ္ထုတ္ႏုတ္မႈ ခ်ိဳ႕ယြင္းခ်က္. ျပန္လည္ႀကိဳးစားဖို႔ အတည္ျပဳကို ႏွိပ္ပါ."
  		else
  			messageInfo = "资源解压出错，按确定重试。"
  		end
        ShowMessage(MainFrame, "nc", nil, messageInfo, nil, nil, SendCheckUpdateRequest, nil, false)
        
	elseif msgid == EVENT_UPDATE_GETBIND_INFO then
		if CanResponsetoUpdateEvent == false then
			return
		end
        UpdateDownloadStateInfo(is)
        
    elseif msgid == 201 then -- 201 播放视频结束
    	--XCLOG("OK IN onEvent ... msgid == 201")
    	if thisGroup:isHide() == false then
        	OnPressCancelVideoBtn()
        end
        
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
        
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()

    elseif msgid == EVENT_RESOURCE_DOWNLOAD_FINISHED_ then
        EnterLoginWindow()
    end
end
    

function ToggleBreathWordOn()
	UpdateBreathWordView:setHide(false)
	UpdateBreathWordViewAlphaTrans1()
end

function ToggleBreathWordOff()
	cancelViewAnimation(UpdateBreathWordViewAnimationID)
	UpdateBreathWordView:setHide(true)
end

function UpdateBreathWordViewAlphaTrans1()
	UpdateBreathWordViewAnimationID = UpdateBreathWordView:setAlphaTrans(255, 0, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEIN, 1.2, 0, "", "", "UpdateBreathWordViewAlphaTrans2", 0)
end

function UpdateBreathWordViewAlphaTrans2()
	UpdateBreathWordViewAnimationID = UpdateBreathWordView:setAlphaTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, 1.2, 0, "", "", "UpdateBreathWordViewAlphaTrans1", 0)
end

function OnPressCancelVideoBtn(self)
	--XCLOG("OK IN OnPressCancelVideoBtn ... ")
	stopVideo()
	CancelVideoBtn:setHide(true)
	SendCheckUpdateRequest()
end


function ShowMessage(parrentView, Tag, params, contentInfo, okBtnLabel, cancleBtnLabel, OkClickedFunction, CancleClickedFunction, needCancleBtn)
    MessageParrentView = parrentView
    MessageWindowTag = Tag
    MessageClickTarget = params
    MessageCallBack = OkClickedFunction
    MessageCancleCallBack = CancleClickedFunction
    local windowHieght = 300

    local baseView = AddView( parrentView, Tag, 0, 0, 640, 960, false, false )

    local windowView = AddView( baseView, "window", 0, 0, 640, windowHieght, false, false )
    windowView:setPosition(0, (960 - windowHieght)/2)
    
    local frameTop = AddImageView( windowView, "farmeTop", 0, 0, 640, 29, false, false, false, "png/ui/generalBackground/message_frame_top.png")
    local frameCenter = AddImageView( windowView, "farmeTopCenter", 0, 28, 640, 249, false, false, false, "png/ui/generalBackground/message_frame_center.png")
    local frameBottom = AddImageView( windowView, "farmeTopBottom", 0, 270, 640, 22, false, false, false, "png/ui/generalBackground/message_frame_bottom.png")
    
    local info = AddRichTextView( windowView, "info", 20, 50, 600, 100, true,"Default-24", 24, "ffffffff", false, contentInfo )
    
    local okLabel = "确定"
	local cancleLabel = "取消"
	if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
		okLabel = "confirm"
		cancleLabel = "cancel"
    elseif IsYNPlatformChannel() then
		okLabel = "Dùng"
		cancleLabel = "Hủy"
	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
		okLabel = "ยืนยัน"
		cancleLabel = "ยกเลิก"
	elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN 
	or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU 
	or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
		okLabel = "confirm"
		cancleLabel = "cancel"
	elseif ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
		okLabel = "確定"
		cancleLabel = "取消"
	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
		okLabel = "확인"
		cancleLabel = "취소"
	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
		okLabel = "confirm"
		cancleLabel = "cancel"
	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
		okLabel = "အတည္ျပဳ"
		cancleLabel = "ပယ္ဖ်က္မယ္"
	end
    if okBtnLabel ~= nil and okBtnLabel ~= "" then
        okLabel = okBtnLabel
    end
    local OkButton = AddButtonView( windowView, "okBtn", 149, 180, 151, 72, "OnOkClicked", "Default-30", 30, "ffffffff", false, okLabel, "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png")
    
    if cancleBtnLabel ~= nil and cancleBtnLabel ~= "" then
        cancleLabel = cancleBtnLabel
    end
    local CancleButton = AddButtonView( windowView, "cancleBtn", 340, 180, 151, 72, "OnCancleClicked", "Default-30", 30, "ffffffff", false, cancleLabel, "png/ui/generalButtons/cancle_btn.png", "png/ui/generalButtons/cancle_btn_on.png")
    if needCancleBtn == false then
        CancleButton:setHide(true)
        OkButton:setX(245)
    end
end

function OnOkClicked( self )
    if MessageCallBack ~= nil then
        MessageCallBack(MessageClickTarget)
    end
    MessageParrentView:deleteSubView(MessageWindowTag)
end

function OnCancleClicked( self )
    if MessageCancleCallBack ~= nil then
        MessageCancleCallBack(MessageClickTarget)
    end
    MessageParrentView:deleteSubView(MessageWindowTag)
end


function AddView(ParentView, Tag, X, Y, W, H, NeedClip, IsHide)
	if ParentView == nil then
		--XCLOG("OK IN AddView .. ParentView == nil")
		return nil
	end
	local Tag1 = "view"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("View")
	view:setTag(Tag1)
	view:setPosition(X, Y)
	view:setSize(W, H)
	view:setNeedClip(NeedClip)
	view:setHide(IsHide)
	return view
end

function AddImageView(ParentView, Tag, X, Y, W, H, IsHide, IsFlipH, IsFlipV, ImageSrc)
	if ParentView == nil then
		--XCLOG("OK IN AddImageView .. ParentView == nil")
		return nil
	end
	local Tag1 = "image"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("image")
	view:setTag(Tag1)
	view:setPosition(X, Y)
	view:setSize(W, H)
	view:setHide(IsHide)
	view:setImageMode("1")
	if ImageSrc ~= nil then
        thisGroup:RetainImage(ImageSrc)
		view:setImage(ImageSrc)
	end
	view:setImageFlipH(IsFlipH)
	view:setImageFlipV(IsFlipV)
	view:setNeedClip(false)   
	return view
end

function AddButtonView(ParentView, Tag, X, Y, W, H, ClickFunction, FontType, FontSize, FontColor, IsHide, Text, ImgSrc0, ImgSrc1, ClickModel)
    -- ClickModel 参数是控制按钮的点击模型的， 0： 按下抬起后触发， 1：按下就触发
	if ParentView == nil then
		--XCLOG("OK IN AddButtonView .. ParentView == nil")
		return nil
	end
	local Tag1 = "button"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("button")
	view:setTag(Tag1)
	view:setPosition(X, Y)
	view:setSize(W, H)
	view:setClick(ClickFunction)
    if ClickModel ~= nil then
        view:setTouchModel(ClickModel)
    end

	if ImgSrc0 ~= nil and ImgSrc0 ~= "" then
        thisGroup:RetainImage(ImgSrc0)
		view:setStateImage(0, ImgSrc0)
	end
	if ImgSrc1 ~= nil and ImgSrc1 ~= "" then
		thisGroup:RetainImage(ImgSrc1)
		view:setStateImage(1, ImgSrc1)
	end
	if Text ~= nil and Text ~= "" then
		view:setText(Text)
	end
	if FontType ~= nil and FontSize ~= nil then
		view:setFont(FontType, FontSize)
	end
	view:setNeedClip(false)
	if FontColor ~= nil then
		view:setColor(FontColor)
	end
	view:setHide(IsHide)
	return view
end

function AddRichTextView(ParentView, Tag, X, Y, W, H, Center, FontType, FontSize, FontColor, IsHide, Text, Link)
	if ParentView == nil then
		--XCLOG("OK IN AddRichTextView .. ParentView == nil")
		return nil
	end
	local Tag1 = "richtext"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("richtext")
	view:setTag("chris")
	view:setSize(W, H)
	view:setPosition(X, Y)

    view:rtClear()
	view:rtAppendText( Text, FontType, FontSize, FontColor, Link )
	view:setHide(IsHide)
    if Center == true then
        view:rtSetCenter(true)
    end
	return view
end


function int(x)
	return x >= 0 and math.floor(x) or math.ceil(x)
end

function getIntPart(x)
	if x == 0 then
		return math.ceil(x);
	end
	
	if math.ceil(x) == x then
		x = math.ceil(x);
	else
		x = math.ceil(x) - 1;
	end
	return x;
end


--判断字符串长度
function StringLen(str)
    if str ~= nil and #str > 0 then
        return string.len(str)
    else
        return 0
    end
end


EFFECT_DA_YAN = "SY-dayan"
EFFECT_PI_FENG = "SY-pifeng"
EFFECT_SHU_YE = "SY-shuye"
--添加背景特效
function AddBgEffect(  )

    Addeffect(MainFrame_EnterGameEffectView, EFFECT_DA_YAN, -1, "effect1", "", true, 160, 150, 1.8)
    Addeffect(MainFrame_EnterGamePIFENGEffectView, EFFECT_PI_FENG, -1, "effect2", "", true, 495, -595, nil, 0.32, 0.16)
    Addeffect(MainFrame_EnterGameEffectView, EFFECT_SHU_YE, -1, "effect3", "", true, 200, 220, 1.7)

    MainFrame:setDelayEvent(0.55, "HidePiFeng", 0)

end

function HidePiFeng(  )
	MainFrame_PiFeng:setHide(true)
end

function Addeffect(TmpContainer, effectType, loop, tag, callBack, saveFlag, offX, offY, TmpScale, TmpScaleX, TmpScaleY)
    if (saveFlag ~= true) then
        TmpContainer:deleteAllSubView()
    end

    if (TmpScale ~= nil) then
        SubContainer = AddView(TmpContainer, tag, -420*TmpScale, -320*TmpScale, 840, 960, true, false)
    else
        SubContainer = AddView(TmpContainer, tag, -420, -320, 840, 960, true, false)
    end

    if (TmpScale ~= nil) then
        SubContainer:setRenderScale(TmpScale)
    elseif (TmpScaleX ~= nil) then
        SubContainer:setRenderScaleX(TmpScaleX)
        SubContainer:setRenderScaleY(TmpScaleY)
    else
        SubContainer:setRenderScale(1)
    end

    SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
    TmpParticle = SubContainer:addControl( "ParticleView" );
    TmpParticle:setTag("ParticleView" .. tag)
    TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
    if (offX ~= nil) then
        TmpParticle:setPosition(420 + offX, 320 + offY)
    else
        TmpParticle:setPosition(420, 320)
    end
    TmpParticle:setParticleAciton( effectType )
    TmpParticle:setParticleLoop(loop)
    TmpParticle:setHide(false)

    if (callBack ~= nil) then
        TmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end
end


function IsAddonNeedToBeDownloaded()
	if CheckResourceAddonFlagFromStorageSL(kResourceAddonTypeChapter) == false or CheckResourceAddonFlagFromStorageSL(kResourceAddonTypeUI) == false then
		return true
	else
		return false
	end
end

function PushResAddonUrlToDataCenterSL(url, role, chapter, ui)
	--XCLOG("ok in PushResAddonUrlToDataCenterSL ... url:" .. url)
	--XCLOG("ok in PushResAddonUrlToDataCenterSL ... role:" .. role)
	--XCLOG("ok in PushResAddonUrlToDataCenterSL ... chapter:" .. chapter)
	--XCLOG("ok in PushResAddonUrlToDataCenterSL ... ui:" .. ui)
	DataCenterPushResAddonUrl(0, url)
	DataCenterPushResAddonUrl(1, role)
	DataCenterPushResAddonUrl(2, chapter)
	DataCenterPushResAddonUrl(3, ui)

	CheckResourceAddonFlagFromStorageSL(kResourceAddonTypeRole)
	CheckResourceAddonFlagFromStorageSL(kResourceAddonTypeChapter)
	CheckResourceAddonFlagFromStorageSL(kResourceAddonTypeUI)
end

function CheckResourceAddonFlagFromStorageSL(AddonType)
	--XCLOG("ok in CheckResourceAddonFlagFromStorageSL ... AddonType:" .. AddonType)
    local flagNum = 0
    local AddonUrl = nil
    if AddonType == kResourceAddonTypeRole then
        AddonUrl = json4lua_decode(DataCenterGetResAddonUrl(AddonType))
        flagNum = #(AddonUrl)
    elseif AddonType == kResourceAddonTypeChapter then
        AddonUrl = json4lua_decode(DataCenterGetResAddonUrl(AddonType))
        flagNum = #(AddonUrl)
    elseif AddonType == kResourceAddonTypeUI then
        AddonUrl = json4lua_decode(DataCenterGetResAddonUrl(AddonType))
        flagNum = #(AddonUrl)
    else
    	--XCLOG("ok in CheckResourceAddonFlagFromStorageSL ... return 1")
        return true
    end
    local needToCheck = true
    for i = 1, flagNum do
        needToCheck = true
        if AddonUrl[i][4] ~= nil and AddonUrl[i][4] ~= 1 then
            needToCheck = false
        end
        if AddonUrl[i] ~= nil and AddonUrl[i][2] ~= nil and needToCheck == true then
            if fileIsExistInDocumentsPath("data/" .. tostring(AddonUrl[i][2])) == false then
                DataCenterSetResAddonDownloadState(AddonType, false)
                --XCLOG("ok in CheckResourceAddonFlagFromStorageSL ... return false")
                return false
            end
        end
    end
    DataCenterSetResAddonDownloadState(AddonType, true)
    --XCLOG("ok in CheckResourceAddonFlagFromStorageSL ... return true")
    return true
end



function __GetResourceAddonUrlSL(type)
    --XCLOG("OK IN __GetResourceAddonUrlSL type:" .. type)
    if type == kResourceAddonTypeRole then
        ____RoleAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    elseif type == kResourceAddonTypeChapter then
        ____ChapterAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    elseif type == kResourceAddonTypeUI then
        ____UIAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    end
end



-- 进行资源包的下载
-- RoleSW, ChapterSW, UISW: true/false
function DownloadResourceAddonSL(RoleSW, ChapterSW, UISW, AdditionalJobArray) 
    --XCLOG("ok in DownloadResourceAddonSL .. RoleSW = " .. (RoleSW and "true" or "false") .. " ChapterSW:" .. (ChapterSW and "true" or "false") .. " UISW" .. (UISW and "true" or "false"))
    local roleJobNum = 0
    local chapterJobNum = 0
    local uiJobNum = 0
    local urljson = DataCenterGetResAddonUrl(0)
    if urljson == nil or urljson == "" then
        return
    end
    local url = json4lua_decode(urljson)
    if url == nil then
        return
    end

    --XCLOG("ok in DownloadResourceAddonSL .. url = "  .. url)
    if RoleSW == true then
        __GetResourceAddonUrlSL(kResourceAddonTypeRole)
        roleJobNum = #(____RoleAddonUrl)
    end
    if ChapterSW == true then
        __GetResourceAddonUrlSL(kResourceAddonTypeChapter)
        chapterJobNum = #(____ChapterAddonUrl)
    end
    if UISW == true then
        __GetResourceAddonUrlSL(kResourceAddonTypeUI)
        uiJobNum = #(____UIAddonUrl)
    end
    local totalJobNum = 0
    --XCLOG("ok in DownloadResourceAddonSL .. roleJobNum = "  .. roleJobNum .. " chapterJobNum:" .. chapterJobNum .. " uiJobNum:" .. uiJobNum)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(thisGroup:getID())
    local JobCounter = 1
    local Jobs = {}
    local Flags = {}
    for i = 1, roleJobNum do
        if ____RoleAddonUrl[i] ~= nil and ____RoleAddonUrl[i][1] ~= nil and ____RoleAddonUrl[i][2] ~= nil then
            if fileIsExistInDocumentsPath("data/" .. tostring(____RoleAddonUrl[i][2])) == false then
                --XCLOG("ok in DownloadResourceAddonSL .. download:" .. url .. ____RoleAddonUrl[i][1]) 
                Jobs[JobCounter] = url .. ____RoleAddonUrl[i][1]
                Flags[JobCounter] = ____RoleAddonUrl[i][2]
                JobCounter = JobCounter + 1
                totalJobNum = totalJobNum + 1
            end
        end
    end
    for i = 1, chapterJobNum do
        if ____ChapterAddonUrl[i] ~= nil and ____ChapterAddonUrl[i][1] ~= nil and ____ChapterAddonUrl[i][2] ~= nil then
            if fileIsExistInDocumentsPath("data/" .. tostring(____ChapterAddonUrl[i][2])) == false then 
                --XCLOG("ok in DownloadResourceAddonSL .. download:" .. url .. ____ChapterAddonUrl[i][1]) 
                Jobs[JobCounter] = url .. ____ChapterAddonUrl[i][1]
                Flags[JobCounter] = ____ChapterAddonUrl[i][2]
                JobCounter = JobCounter + 1
                totalJobNum = totalJobNum + 1
            end
        end
    end
    for i = 1, uiJobNum do
        if ____UIAddonUrl[i] ~= nil and ____UIAddonUrl[i][1] ~= nil and ____UIAddonUrl[i][2] ~= nil then
            if fileIsExistInDocumentsPath("data/" .. tostring(____UIAddonUrl[i][2])) == false then 
                --XCLOG("ok in DownloadResourceAddonSL .. download:" .. url .. ____UIAddonUrl[i][1]) 
                Jobs[JobCounter] = url .. ____UIAddonUrl[i][1]
                Flags[JobCounter] = ____UIAddonUrl[i][2]
                JobCounter = JobCounter + 1
                totalJobNum = totalJobNum + 1
            end
        end
    end

    if AdditionalJobArray ~= nil then
    	local AdditionalJobNum = #(AdditionalJobArray)
    	totalJobNum = totalJobNum + #(AdditionalJobArray)
    	for i = 1, AdditionalJobNum do
        if AdditionalJobArray[i] ~= nil then
                --XCLOG("ok in DownloadResourceAddonSL .. Additional job download:" .. AdditionalJobArray[i]) 
                Jobs[JobCounter] = AdditionalJobArray[i]
                Flags[JobCounter] = ""
                JobCounter = JobCounter + 1
                totalJobNum = totalJobNum + 1
            end
        end
    end

    bos:writeInt(totalJobNum)

    for i = 1, JobCounter - 1 do
        bos:writeUTF8(Jobs[i])
        bos:writeUTF8(Flags[i])
        bos:writeInt(1)
    end
    local bis = OutputStreamToInputStream(bos)
    sendEvent(EVENT_RESOURCE_DOWNLOAD_START_, bis, "ResourceDownload")
end



-----------------------------------------------------------------------------------------------------------------
-- OBB File Processor 
-----------------------------------------------------------------------------------------------------------------
function IsOBBExternalAssetsModeEnabled()
	if getPlatformToStr() == "Android" and DataCenterGetOBBExternalAssetsMode() == true then
		return true
	else
		return false
	end
end



function StartUnzipOBBMainFile()
	--XCLOG("ok in StartUnzipOBBMainFile ...")
	local pkgName = getAndroidPackageName()
	local pkgVersionCode = getAndroidPackageVersionCode()
	local OBBMainFileName = "main." .. tostring(pkgVersionCode) .. "." .. pkgName .. ".obb"
	--XCLOG("ok in StartUnzipOBBMainFile ... pkgVersionCode: " .. "[" .. tostring(pkgVersionCode) .. "]")
	--XCLOG("ok in StartUnzipOBBMainFile ... pkgName:" .. pkgName .. " obbMainFileName:" .. OBBMainFileName)
	if (fileIsExist(GetDocumentsDir() .. "/png/LoadingIndicator.etc") == false and fileIsExist(GetDocumentsDir() .. "/png/LoadingIndicator.png") == false) then
		if CheckOBBMainFile(OBBMainFileName) == true then
			IsUnzippingOBBMainFile = true
			InitAndShowOBBUnzippingProgressBar()
			UnzipOBBMainFile(OBBMainFileName)
		end
	else
		SendCheckUpdateRequest()
	end
end

function CheckOBBMainFile(filename)
	--XCLOG("ok in StartUnzipOBBMainFile ... filename:" .. filename)
	if (fileIsExist(GetOBBFileHomeDir() .. filename) == true) then
		--XCLOG("ok in CheckOBBMainFile ... ok")
		return true
	else
		--XCLOG("ok in CheckOBBMainFile ... not ok, no OBB file Found.")
		return false
	end
end

function InitAndShowOBBUnzippingProgressBar()
	--XCLOG("ok in InitAndShowOBBUnzippingProgressBar ..." )
	ProgressBarBg:setHide(false)
	ProgressBar:setHide(false)
	UpdateDescView:setHide(false)
	DownloadPercentView:setHide(false)
	DownloadSpeedView:setHide(true)
	FirstDescView:setHide(true)
	ProgressBar:setSize(0, ProgressBarFullHeight)

	local messageInfo = ""
	if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
		messageInfo = "Decompressing game data..."
	elseif IsYNPlatformChannel() then
		messageInfo = "Đang giải nén, vui lòng chờ..."
	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
		messageInfo = "กำลังแตกไฟล์เกม รอสักครู่…"
	elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN 
	or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU 
	or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
		messageInfo = "Decompressing game data..."
	elseif ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  or ChannelID == CHANNEL_WIN_PHONE_8_TW 
	or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_COOINS_TW then
		messageInfo = "正在解壓縮遊戲資源，請稍後…"
	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
		messageInfo = "압축해제중, 잠시 기다려 주세요..."
	elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
  		messageInfo = "Ekstrak game data, harap tunggu..."
  	elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
  		messageInfo = "ဂိမ္းအရင္းအျမစ္ေတြကို ထုတ္ႏုတ္ေနပါတယ္. ေစာင့္ဆိုင္းေပးပါ ..."
	else
		messageInfo = "正在解压缩游戏资源，请稍后…"
	end
	UpdateDescView:setText(messageInfo)
	DownloadPercentView:setText("0 %")
end

function HideOBBUnzippingProgressBar()
	--XCLOG("ok in HideOBBUnzippingProgressBar ..." )
	ProgressBarBg:setHide(true)
	ProgressBar:setHide(true)
	UpdateDescView:setHide(true)
	DownloadPercentView:setHide(true)
	FirstDescView:setHide(false)
end

function UpdateOBBMainFileProgress(is)
	--XCLOG("ok in UpdateOBBMainFileProgress ..." )
	local c = is:readInt()
	local t = is:readInt()
	--XCLOG("ok in UpdateOBBMainFileProgress ... c:" .. tostring(c) .. " t:" .. tostring(t))
	local percent = c / t
	local r = int(percent * 100)
	if r > 100 then
		r = 100
	end
	DownloadPercentView:setText(tostring(r) .. " %")
	ProgressBar:setSize(percent * ProgressBarFullWidth, ProgressBarFullHeight)
	if r == 100 then
		IsUnzippingOBBMainFile = false
		if (PlatformM50LoginFirst ~= nil) then
			PlatformM50LoginFirst()
		end
		if (PlatformMyanmarLoginFirst ~= nil) then
			PlatformMyanmarLoginFirst()
		end
		HideOBBUnzippingProgressBar()
		SendCheckUpdateRequest()
	end
end


-----------------------------------------------------------------------------------------------------------------
-- Additional SplashScreen
-----------------------------------------------------------------------------------------------------------------

-- Addional SplashScreen
SplashScreenView 	= nil
SplashScreenImg 	= nil
FaderView			= nil
SplashScreens = {}

CurrentSplashScreenImgFileIndex = 0

function SplashScreenInit()
	SplashScreenView = SplashScreen
	SplashScreenImg = SplashScreen_Img
	FaderView = Fader

	if SplashScreensChannel[ChannelID] ~= nil then
		--XCLOG("hh..s.." .. ChannelID)
		SplashScreens = SplashScreensChannel[ChannelID]

	elseif SplashScreensChannel[subChannelID] ~= nil then
		--XCLOG("hh..s.." .. subChannelID)
		SplashScreens = SplashScreensChannel[subChannelID]
	else
		--XCLOG("hh..s.." .. ChannelID)
		SplashScreens = {}
	end
end

function ShowAddionalSplashScreen()
	CurrentSplashScreenImgFileIndex = CurrentSplashScreenImgFileIndex + 1
	if CurrentSplashScreenImgFileIndex <= #SplashScreens then
		SplashScreenView:setHide(false)
		thisGroup:RetainImage(SplashScreens[CurrentSplashScreenImgFileIndex].img)
		SplashScreenImg:setImage(SplashScreens[CurrentSplashScreenImgFileIndex].img)
		FaderView:setHide(false)
		FaderView:setFillColorA(255)
		ShowAddionalSplashScreenFade1()
	else
		OnShowAddionalSplashScreenEnd()
	end
end

function ShowAddionalSplashScreenFade1()
	FaderView:setValueTrans(255, 0, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.5, 0.0, "", "ShowAddionalSplashScreenFade2", "ShowAddionalSplashScreenFade3", 0, kBattleMainIUGroupID)
end

function ShowAddionalSplashScreenFade2(ft, c, ud)
	FaderView:setFillColorA(c)
end

function ShowAddionalSplashScreenFade3()
	FaderView:setValueTrans(0, 255, TWEEN_TYPE_QUART, TWEEN_DIR_EASEIN, 0.5, SplashScreens[CurrentSplashScreenImgFileIndex].duration, "", "ShowAddionalSplashScreenFade2", "ShowAddionalSplashScreen", 0, kBattleMainIUGroupID)
end

function OnShowAddionalSplashScreenEnd()
	SplashScreenView:setHide(true)
	FaderView:setHide(true)
	for i = 1, #(SplashScreens) do
		if SplashScreens[i] ~= nil then
			thisGroup:ReleaseImage(SplashScreens[i].img)
		end
	end
	if (SplashScreensEndToDo[ChannelID] ~= nil) then
		SplashScreensEndToDo[ChannelID]()
	end
	DoUpdateJob()
end


--****************************************
-- Login Window Background Image Config
--****************************************
function SetupBackgroundImage(curChannel)
    if LoginWindowBackgroundImageIsCustomized[curChannel] == true then
        local fn = "png/ui/windows/LoginWindow/" .. LoginWindowBackgroundImageMainName .. "_" .. tostring(curChannel) .. ".png"
        thisGroup:RetainImage(fn)
        MainFrame_MainBg2:setImage(fn)
    end
end


--****************************************
-- Login show health message
--****************************************

function ShowHealthMessage()
	--XCLOG("ShowHealthMessage")
    if ChannelID == CHANNEL_IOS_JHHY or ChannelID == CHANNEL_IOS_JHHY2 or ChannelID == CHANNEL_IOS_JHHY3 or ChannelID == CHANNEL_IOS_JHHY4 or ChannelID == CHANNEL_IOS_JHHY5 or ChannelID == CHANNEL_IOS_JHHY6 or ChannelID == CHANNEL_IOS_JHHY7 or ChannelID == CHANNEL_IOS_JHHY8 then 
        HealthMessage1:setHide(false)
        HealthMessage2:setHide(false)
        HealthMessage1:setText("抵制不良游戏，拒绝盗版游戏。注意自我保护，谨防受骗上当。")
        HealthMessage2:setText("适度游戏益脑，沉迷游戏伤身。合理安排时间，享受健康生活。")
    else
        VersionLabel:setX(VersionLabel:getX() + 300)
        VersionLabel:setY(VersionLabel:getY() + 10)
        BuildLabel:setX(BuildLabel:getX() + 100)
        BuildLabel:setY(BuildLabel:getY() + 40)
    end
end

















