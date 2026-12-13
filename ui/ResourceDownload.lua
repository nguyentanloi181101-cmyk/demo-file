-- ResourceDownload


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


EVENT_RESOURCE_UPDATE_SEND_SERVER_LIST			= 9001

local DownloadZipPackageUrl		= {}
local DownloadZipPackageUrlFlagFileName = {}
local DownloadZipPackageDeleteFlag = {}
local DownloadZipPackageUrlIndex = 0
local ZipPackageSize			= 0

local CallBackGroupName = ""

local DownloadingOrUnzipping = "Downloading"
local TotalDownloadTaskNum = 0

UpdateBreathWordView 	= nil
ProgressBarBg 			= nil
ProgressBar				= nil
UpdateDescView 			= nil
DownloadPercentView 	= nil
DownloadSpeedView 		= nil

ProgressBarFullWidth	= 0
ProgressBarFullHeight	= 0

UpdateBreathWordViewAnimationID = 0

-- message box data
MessageGroup = nil
MessageParrentView = nil
MessageWindowTag = nil
MessageClickTarget = nil
MessageCallBack = nil
MessageCancleCallBack = nil

CanResponsetoUpdateEvent = false
ChannelID = ""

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


YNMKHPlatformChannels = {}
YNMKHPlatformChannels[CHANNEL_APP_MKH]                = 1
YNMKHPlatformChannels[CHANNEL_ANDROID_MKH]            = 1

--判断是否是越南平台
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

function IsYNMKHPlatformChannel()
	local channelId = getChannel()
    return (YNMKHPlatformChannels[channelId] == 1)
end

local subChannelID = ""
function onLoad()
    XCLOG("resource download onLoad 1")
	ChannelID 				= getConfig("channel")
	if GetSubChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
	UpdateBreathWordView 	= MainFrame_word
	ProgressBarBg 			= MainFrame_ProgressBg
	ProgressBar				= MainFrame_progress
	UpdateDescView 			= MainFrame_UpdateDesc
	DownloadPercentView 	= MainFrame_DownloadPercent
	DownloadSpeedView 		= MainFrame_DownloadSpeed

	ProgressBarFullWidth	= MainFrame_progress:getWidth()
	ProgressBarFullHeight	= MainFrame_progress:getHeight()
	
	thisGroup:addListener("UpdateManager")   	 
   	thisGroup:addListener("NetWork")
    SetupBackgroundImage(ChannelID)

	if IsYNMKHPlatformChannel() or ChannelID == "appstoreyn3new" or ChannelID == "androidgoogleyn3new" then
		local fn = "png/ui/background/loadingbg.png"
		thisGroup:RetainImage(fn)
		MainFrame_MainBg:setImage(fn)	
	end

	AddBgEffect()
    XCLOG("resource download onLoad 2")
end

function onShow()
end



function UpdateUnzipStateInfo(is)
	if DownloadingOrUnzipping == "Downloading" then
		return
	end
	local total  	= is:readInt()
   	local current	= is:readInt()
   	local percent 	= is:readInt()
	local percent = current / total
	XCLOG("OK IN UpdateUnzipStateInfo   current:" .. current .. " total:" .. total .. " percent:" .. percent)
	if percent > 1.0 then
		percent = 1.0
	end
	ProgressBar:setSize(percent * ProgressBarFullWidth, ProgressBarFullHeight)
end

function UpdateDownloadStateInfo(is)
	if DownloadingOrUnzipping == "Unzipping" then
		return
	end
   	local speed = is:readInt()
   	local len 	= is:readInt()
   	local total = is:readInt()
-- 	XCLOG("OK IN UpdateDownloadStateInfo speed:" .. speed .. " len:" .. len .. " total:" .. total)
	local percent = len / total
	if percent > 1.0 then
		percent = 1.0
	end
--	DownloadPercentView:setText(tostring(int(percent * 100)) .. "%")
	DownloadSpeedView:setText(tostring(speed) .. "KB/s")
	ProgressBar:setSize(percent * ProgressBarFullWidth, ProgressBarFullHeight)
end




function BeginResourceUpdate(is)
	XCLOG("ok in resource download BeginResourceUpdate ...")
	thisGroup:setHide(false)	

	ToggleBreathWordOff()
	ToggleBreathWordOn()	
	UpdateDescView:setHide(false)
	ProgressBarBg:setHide(false)
	ProgressBar:setHide(false)
	ProgressBar:setSize(0, ProgressBarFullHeight)
	
	DownloadPercentView:setHide(false)
	DownloadPercentView:setText("1 / 5")
	DownloadSpeedView:setHide(false)
	DownloadSpeedView:setText("---KB/s")
	
	ClearDownloadInfo()

	CallBackGroupName = is:readUTF8()
	XCLOG("ok in resource download BeginResourceUpdate ...CallBackGroupName:" .. CallBackGroupName)
	TotalDownloadTaskNum = is:readInt()

	XCLOG("ok in resource download BeginResourceUpdate ...TotalDownloadTaskNum:" .. tostring(TotalDownloadTaskNum))
	for i = 1, TotalDownloadTaskNum do
		DownloadZipPackageUrl[i] = is:readUTF8()
		DownloadZipPackageUrlFlagFileName[i] = is:readUTF8()
        DownloadZipPackageDeleteFlag[i] = is:readInt()
		XCLOG("ok in resource download BeginResourceUpdate ...i:" .. tostring(DownloadZipPackageUrl[i]) .. " flag:" .. tostring(DownloadZipPackageUrlFlagFileName[i]))
	end
	CanResponsetoUpdateEvent = true
	ProcessDownloadTask()
end


function ProcessDownloadTask()
	local u = DownloadZipPackageUrl[DownloadZipPackageUrlIndex]
	XCLOG("ok in resource download ProcessDownloadTask ...u:" .. tostring(u))
	if u ~= nil then
		StartDownloadJob()
	else
		XCLOG("ok in resource download ProcessDownloadTask ... did finished CallBackGroupName:" .. tostring(CallBackGroupName))
		if CallBackGroupName ~= "" and CallBackGroupName ~= nil then
			sendEvent(EVENT_RESOURCE_DOWNLOAD_FINISHED, nil, CallBackGroupName)
		end
		onDownloadDidFinished()
	end
end

function StartDownloadJob()
	local u = DownloadZipPackageUrl[DownloadZipPackageUrlIndex]
	if u ~= nil and u ~= "" then
		XCLOG("ok in resource download StartDownloadJob ...u:" .. tostring(u))

		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Downloading game data..."
		elseif IsYNPlatformChannel() then
	  		messageInfo = "Đang tải dữ liệu, vui lòng chờ..."
	  	elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
	  		messageInfo = "กำลังดาวโหลดแต่ติดตั้งตัวอัพเดท รอสักครู่..."
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US 
		  or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 
		  or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
	  		messageInfo = "Downloading game data..."
		  elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
		  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW 
		  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
	  		messageInfo = "正在下載遊戲資源更新，請稍候..."
	  	elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
  			messageInfo = "리소스 업데이트 중,잠시 기다려 주세요..."
  		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
  			messageInfo = "Download game data, harap tunggu..."
  		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
  			messageInfo = "ဂိမ္းအရင္းအျမစ္ update ကို စစ္ေဆးေနပါတယ္. ေခတၱေစာင့္ဆိုင္းေပးပါ"
	  	else
	 		messageInfo = "正在下载游戏资源更新，请稍后..."
	  	end
		UpdateDescView:setText(messageInfo)

		ProgressBar:setSize(0, ProgressBarFullHeight)
		DownloadingOrUnzipping = "Downloading"
		DownloadPercentView:setText(tostring(DownloadZipPackageUrlIndex) .. " / " .. TotalDownloadTaskNum)
        if DownloadZipPackageDeleteFlag[DownloadZipPackageUrlIndex] == 0 then
    		startUpdateResource(u, true)
        else
            startUpdateResource(u, false)
        end
	else
		DownloadZipPackageUrlIndex = DownloadZipPackageUrlIndex + 1
		ProcessDownloadTask()
	end
end

function onDownloadDidFinished()
	CanResponsetoUpdateEvent = false
	thisGroup:setHide(true)
	if PlatformM50DownloadEnd ~= nil then 
		PlatformM50DownloadEnd()
	end
	if PlatformMyanmarDownloadEnd ~= nil then 
		PlatformMyanmarDownloadEnd()
	end
end

function ClearDownloadInfo()
	DownloadZipPackageUrl = nil
	DownloadZipPackageUrl = {}
	DownloadZipPackageUrlFlagFileName = nil
	DownloadZipPackageUrlFlagFileName = {}
	DownloadZipPackageUrlIndex = 1
	CallBackGroupName = ""
end

function onEvent(msgid, is)
     -- XCLOG("ok in resourcedownload onEvent   msgid:" .. tostring(msgid))
    if msgid == EVENT_UPDATE_SEND_HEAD then
--        XCLOG("ok in checkupdate onEvent   发送下载请求!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_SEND_POST then
--        XCLOG("ok in checkupdate onEvent   发送下载请求!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_RECV_HEAD then
--        XCLOG("ok in checkupdate onEvent   准备下载!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_RECV_DATA then
--    	XCLOG("ok in checkupdate onEvent   数据已经接收!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_COMPLETE then
--    	XCLOG("ok in checkupdate onEvent   下载完成!")
		if CanResponsetoUpdateEvent == false then
			return
		end
    elseif msgid == EVENT_UPDATE_UNZIP_START then
    	XCLOG("ok in resource download onEvent   资源更新开始!")
    	if CanResponsetoUpdateEvent == false then
			return
		end
    	DownloadingOrUnzipping = "Unzipping"
    	DownloadSpeedView:setText("---KB/s")

		local messageInfo = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Unzipping game resources, please wait..."
		elseif IsYNPlatformChannel() then
  			messageInfo = "Đang giải nén, vui lòng chờ..."
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "กำลังแตกไฟล์เกม รอสักครู่…"
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_IOS_EN_M50 
		  or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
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

        ProgressBar:setSize(0, ProgressBarFullHeight)

    elseif msgid == EVENT_UPDATE_UNZIP_PROCESS then
        XCLOG("ok in resource download onEvent   解压缩中")
        if CanResponsetoUpdateEvent == false then
			return
		end
        UpdateUnzipStateInfo(is)
        
    elseif msgid == EVENT_UPDATE_UNZIP_END then
		XCLOG("ok in resource download onEvent   解压缩完毕!")
		if CanResponsetoUpdateEvent == false then
			return
		end
		ProgressBar:setSize(ProgressBarFullWidth, ProgressBarFullHeight)
		local flagFileName = tostring(DownloadZipPackageUrlFlagFileName[DownloadZipPackageUrlIndex])
		if flagFileName ~= nil and flagFileName ~= "" then
			local flagFile = FileOutputStream("../Documents/data/" .. flagFileName)
    		flagFile:writeUTF8(flagFileName)
    		flagFile:outputstreamFlush()
		    if getPlatformToStr() == "Windows Phone 8" then
		        flagFile:delete()
		    end
    	end
		DownloadZipPackageUrlIndex = DownloadZipPackageUrlIndex + 1
		ProcessDownloadTask()
		
    elseif msgid == EVENT_UPDATE_ERROR then
        XCLOG("ok in resource download onEvent   资源更新出错,请重试!")
        if CanResponsetoUpdateEvent == false then
			return
		end

		local messageInfo = ""
		local okBtnTxt = ""
		local cancleBtnTxt = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
  			okBtnTxt = "confirm"
  			cancleBtnTxt = "cancel"
		elseif IsYNPlatformChannel() then
  			messageInfo = "Hiện mạng không ổn định, hãy thử lại"
  			okBtnTxt = "Đồng Ý"
  			cancleBtnTxt = "Hủy"
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "ดาวโหลดล้มเหลว กด OK เพื่อลองใหม่อีกครั้ง "
  			okBtnTxt = "ยืนยัน"
  			cancleBtnTxt = "ยกเลิก"
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL or ChannelID == CHANNEL_WIN_PHONE_8_US 
		  or ChannelID == CHANNEL_WIN_PHONE_8_EU 
		  or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_EN_M50 
		  or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
  			okBtnTxt = "confirm"
  			cancleBtnTxt = "cancel"
		  elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
		  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW  
		  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  			messageInfo = "當前網絡不佳,按確定重試。"
  			okBtnTxt = "确定"
  			cancleBtnTxt = "取消"
  		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
  			messageInfo = "리소스 업데이트 오류, 확인 후 다시 시도해 주세요."
  			okBtnTxt = "확인"
  			cancleBtnTxt = "취소"
  		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
  			messageInfo = "Update error, silahkan tekan Yes untuk mengulang."
  			okBtnTxt = "Yes"
  			cancleBtnTxt = "Cancel"
  		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
  			messageInfo = "အရင္းအျမစ္ထုတ္ႏုတ္မႈ ခ်ိဳ႕ယြင္းခ်က္. ျပန္လည္ႀကိဳးစားဖို႔ အတည္ျပဳကို ႏွိပ္ပါ."
  			okBtnTxt = "အတည္ျပဳ"
  			cancleBtnTxt = "ပယ္ဖ်က္မယ္"
  		else
  			messageInfo = "当前网络不佳，按确定重试。"
  			okBtnTxt = "确定"
  			cancleBtnTxt = "取消"
  		end
        ShowMessage(MainFrame, "nc", nil, messageInfo, okBtnTxt, cancleBtnTxt, StartDownloadJob, nil, false, " ")
        
	elseif msgid == EVENT_UNZIP_ERROR then
        XCLOG("ok in resource download onEvent   资源解压出错,空间不足,请清理空间后重试!")
        if CanResponsetoUpdateEvent == false then
			return
		end
		local messageInfo = ""
		local okBtnTxt = ""
		local cancleBtnTxt = ""
		if subChannelID == CHANNEL_ANDROID_IND_SMLEGEND then
			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
  			okBtnTxt = "confirm"
  			cancleBtnTxt = "cancel"
		elseif IsYNPlatformChannel() then
  			messageInfo = "Giải nén thất bại, hãy thử lại."
  			okBtnTxt = "Đồng Ý"
  			cancleBtnTxt = "Hủy"
  		elseif ChannelID == CHANNEL_APP_THAI or ChannelID == CHANNEL_ANDROID_THAI then
  			messageInfo = "เกิดข้อผิดพลาดในการบีบอัด กด OK เพื่อลองอีกครั้ง （ซ้ำ）"
  			okBtnTxt = "ยืนยัน"
  			cancleBtnTxt = "ยกเลิก"
		  elseif ChannelID == CHANNEL_ANDROID_USA or ChannelID == CHANNEL_APPSTORE_EN or ChannelID == CHANNEL_WIN_PHONE_8_BRAZIL 
		  or ChannelID == CHANNEL_WIN_PHONE_8_US or ChannelID == CHANNEL_WIN_PHONE_8_EU or ChannelID == CHANNEL_WIN_PHONE_8_AU or ChannelID == CHANNEL_ANDROID_EN_M50 
		  or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_KH or ChannelID == CHANNEL_IOS_ENUS or ChannelID == CHANNEL_ANDROID_ENUS then
  			messageInfo = "Resource updated error, please press ".."Yes".." to try again."
  			okBtnTxt = "confirm"
  			cancleBtnTxt = "cancel"
		  elseif ChannelID == CHANNEL_ANDROID_TW_JWDZS or ChannelID == CHANNEL_APP_TW or ChannelID == CHANNEL_ANDROID_TW  or ChannelID == CHANNEL_ANDROID_JODO_TW  
		  or ChannelID == CHANNEL_WIN_PHONE_8_TW or ChannelID == CHANNEL_ANDROID_58PAY or ChannelID == CHANNEL_ANDROID_TWLZ or ChannelID == CHANNEL_ANDROID_IPART_TW  
		  or ChannelID == CHANNEL_ANDROID_COOINS_TW then
  			messageInfo = "資源更新出錯, 按確定重試。"
  			okBtnTxt = "確定"
  			cancleBtnTxt = "取消"
  		elseif ChannelID == CHANNEL_ANDROID_KOREA or ChannelID == CHANNEL_ANDROID_NSTORE_KOREA or ChannelID == CHANNEL_ANDROID_GOOGLE_KOREA or ChannelID == CHANNEL_IOS_KOREA then
  			messageInfo = "리소스 업데이트 오류, 확인 후 다시 시도해 주세요."
  			okBtnTxt = "확인"
  			cancleBtnTxt = "취소"
  		elseif ChannelID == CHANNEL_IOS_IDN or ChannelID == CHANNEL_ANDROID_IDN then
  			messageInfo = "Update error, silahkan tekan Yes untuk mengulang"
  			okBtnTxt = "Yes"
  			cancleBtnTxt = "Cancel"
  		elseif ChannelID == CHANNEL_IOS_MYANMAR or ChannelID == CHANNEL_ANDROID_MYANMAR then
  			messageInfo = "အရင္းအျမစ္ထုတ္ႏုတ္မႈ ခ်ိဳ႕ယြင္းခ်က္. ျပန္လည္ႀကိဳးစားဖို႔ အတည္ျပဳကို ႏွိပ္ပါ."
  			okBtnTxt = "အတည္ျပဳ"
  			cancleBtnTxt = "ပယ္ဖ်က္မယ္"
  		else
  			messageInfo = "资源更新出错，按确定重试。"
  			okBtnTxt = "确定"
  			cancleBtnTxt = "取消"
  		end
        ShowMessage(MainFrame, "nc", nil, messageInfo, okBtnTxt, cancleBtnTxt, StartDownloadJob, nil, false, " ")
        
	elseif msgid == EVENT_UPDATE_GETBIND_INFO then
        UpdateDownloadStateInfo(is)
        
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
        
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
        
	elseif msgid == EVENT_RESOURCE_DOWNLOAD_START then
		XCLOG("ok in resource download onEvent   EVENT_RESOURCE_DOWNLOAD_START")
		BeginResourceUpdate(is)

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
function AddBgEffect()

    -- Addeffect(MainFrame_EnterGameEffectView, EFFECT_DA_YAN, -1, "effect1", "", true, 160, 150, 1.8)
    -- Addeffect(MainFrame_EnterGamePIFENGEffectView, EFFECT_PI_FENG, -1, "effect2", "", true, 495, -595, nil, 0.32, 0.16)
    -- Addeffect(MainFrame_EnterGameEffectView, EFFECT_SHU_YE, -1, "effect3", "", true, 200, 220, 1.7)

    MainFrame:setDelayEvent(0.55, "HidePiFeng", 0)

end

function HidePiFeng()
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
    if okBtnLabel ~= nil and okBtnLabel ~= "" then
        okLabel = okBtnLabel
    end
    local OkButton = AddButtonView( windowView, "okBtn", 149, 180, 151, 72, "OnOkClicked", "Default-30", 30, "ffffffff", false, okLabel, "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png")
    
    local cancleLabel = "取消"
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
		XCLOG("OK IN AddView .. ParentView == nil")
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
		XCLOG("OK IN AddImageView .. ParentView == nil")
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
		XCLOG("OK IN AddButtonView .. ParentView == nil")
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
		XCLOG("OK IN AddRichTextView .. ParentView == nil")
		return nil
	end
	local Tag1 = "richtext"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("richtext")
	view:setTag(Tag1)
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



--****************************************
-- Login Window Background Image Config
--****************************************
function SetupBackgroundImage(curChannel)
    if LoginWindowBackgroundImageIsCustomized[curChannel] == true then
        local fn = "png/ui/windows/LoginWindow/" .. LoginWindowBackgroundImageMainName .. "_" .. tostring(curChannel) .. ".png"
        thisGroup:RetainImage(fn)
        MainFrame_MainBg:setImage(fn)
    end
end







