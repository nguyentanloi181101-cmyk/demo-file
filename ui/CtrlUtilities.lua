-- CtrlUtilities.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************

-- 全局开关

EnableVocalPrompt 		= true				-- 语音提示开关
  
IsShowUCVipTask         = false              -- 是否显示Android 9游渠道的会员礼包功能

HidePrivateMessageBtn   = false              -- 隐藏好友、敌人详情面板的私聊按钮（true:隐藏，false:显示）

--敏感词过滤开启
SensitiveWorldsOpenChannels = {}


--名将楼首胜功能开放平台列表 
FirstWinOpenChannels        = {}
FirstWinOpenChannels[ CHANNEL_APP_STORE ]            = true        
FirstWinOpenChannels[ CHANNEL_WIN_PHONE_8 ]          = true
FirstWinOpenChannels[ CHANNEL_IOS_91 ]            = true
FirstWinOpenChannels[ CHANNEL_IOS_TB ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_PP ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_HM ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_KY ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_IT ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_XY ]               = true
FirstWinOpenChannels[ CHANNEL_IOS_I4 ]               = true
FirstWinOpenChannels[ CHANNEL_ANDROID_360 ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_DK ]           = true
FirstWinOpenChannels[ CHANNEL_ANYSDK ]               = true
FirstWinOpenChannels[ CHANNEL_ANDROID_WYX ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_WYX2 ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_BAIDU ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_PPS ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_49YOU ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_YOUKU ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_UMIPAY ]       = true
FirstWinOpenChannels[ CHANNEL_ANDROID_SNAIL ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_TENCENT ]      = true
FirstWinOpenChannels[ CHANNEL_ANDROID_SINA ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_UC ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_XMW ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_SOUGOU ]       = true
FirstWinOpenChannels[ CHANNEL_ANDROID_JODO ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_YL ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_TENCENT2 ]     = true
FirstWinOpenChannels[ CHANNEL_ANDROID_TENCENT3 ]     = true
FirstWinOpenChannels[ CHANNEL_ANDROID_TUI ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_91 ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_MI ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_OPPO ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_DANGLE ]       = true
FirstWinOpenChannels[ CHANNEL_ANDROID_HUAWEI ]       = true
FirstWinOpenChannels[ CHANNEL_ANDROID_ANZHI ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_JINLI ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_4399 ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_MZW ]          = true
FirstWinOpenChannels[ CHANNEL_ANDROID_VIVO ]         = true
FirstWinOpenChannels[ CHANNEL_ANDROID_PIPAW ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_MEIZU ]        = true
FirstWinOpenChannels[ CHANNEL_ANDROID_COOLPAD ]      = true
FirstWinOpenChannels[ CHANNEL_ANDROID_LENOVO ]       = true                 
FirstWinOpenChannels[ CHANNEL_IOS_ENUS ]             = true
FirstWinOpenChannels[ CHANNEL_ANDROID_ENUS ]         = true                 
FirstWinOpenChannels[ CHANNEL_IOS_JHHY ]             = true 
FirstWinOpenChannels[ CHANNEL_IOS_JHHY2 ]            = true
FirstWinOpenChannels[ CHANNEL_IOS_JHHY3 ]            = true 
FirstWinOpenChannels[ CHANNEL_IOS_JHHY4 ]            = true 
FirstWinOpenChannels[ CHANNEL_IOS_JHHY5 ]            = true
FirstWinOpenChannels[ CHANNEL_IOS_JHHY6 ]            = true
FirstWinOpenChannels[ CHANNEL_IOS_JHHY7 ]            = true
FirstWinOpenChannels[ CHANNEL_IOS_JHHY8 ]            = true  
FirstWinOpenChannels[ CHANNEL_ANDROID_TENCENTY ]     = true 
FirstWinOpenChannels[ CHANNEL_ANDROID_U9 ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_SF ]           = true
FirstWinOpenChannels[ CHANNEL_ANDROID_SF2 ]          = true
FirstWinOpenChannels[ CHANNEL_WIN_PHONE_8_SF ]       = true


FirstWinOpenChannels[CHANNEL_ANDROID_TWLZ] = true
FirstWinOpenChannels[CHANNEL_APP_TW] = true
FirstWinOpenChannels[CHANNEL_ANDROID_TW] = true
FirstWinOpenChannels[CHANNEL_ANDROID_58PAY] = true
FirstWinOpenChannels[CHANNEL_ANDROID_JODO_TW] = true
FirstWinOpenChannels[CHANNEL_ANDROID_IPART_TW] = true

FirstWinOpenChannels[CHANNEL_APP_SGMY] = true
FirstWinOpenChannels[CHANNEL_ANDROID_SGMY] = true

FirstWinOpenChannels[CHANNEL_IOS_ENUS] = true
FirstWinOpenChannels[CHANNEL_ANDROID_ENUS] = true
FirstWinOpenChannels[CHANNEL_ANDROID_USA] = true
FirstWinOpenChannels[CHANNEL_APPSTORE_EN] = true    
FirstWinOpenChannels[CHANNEL_ANDROID_EN_KH] = true    

--韩国的渠道
FirstWinOpenChannels[CHANNEL_IOS_KOREA] =  true
FirstWinOpenChannels[CHANNEL_ANDROID_KOREA] =  true
FirstWinOpenChannels[CHANNEL_ANDROID_NSTORE_KOREA] =  true
FirstWinOpenChannels[CHANNEL_ANDROID_GOOGLE_KOREA] =  true
--开启跨服的渠道
CrossServerEnableChannels ={}
CrossServerEnableChannels[CHANNEL_APP_STORE] 			= true
CrossServerEnableChannels[CHANNEL_ANDROID_SGMY] 		= true
CrossServerEnableChannels[CHANNEL_APP_SGMY] 			= true
CrossServerEnableChannels[CHANNEL_APP_TW] 				= true
CrossServerEnableChannels[CHANNEL_ANDROID_TW] 			= true
CrossServerEnableChannels[CHANNEL_ANDROID_58PAY] 		= true
CrossServerEnableChannels[CHANNEL_ANDROID_TWLZ] 		= true
CrossServerEnableChannels[CHANNEL_ANDROID_JODO_TW] 		= true
CrossServerEnableChannels[CHANNEL_ANDROID_IPART_TW] 	= true
CrossServerEnableChannels[CHANNEL_APP_THAI] 			= true
CrossServerEnableChannels[CHANNEL_ANDROID_THAI] 		= true
CrossServerEnableChannels[CHANNEL_APP_YN] 				= true
CrossServerEnableChannels[CHANNEL_ANDROID_YN] 			= true
CrossServerEnableChannels[CHANNEL_APP_YN2]              = true
CrossServerEnableChannels[CHANNEL_ANDROID_YN2]          = true
CrossServerEnableChannels[CHANNEL_WIN_PHONE_8_YN] 		= true
-- CrossServerEnableChannels[CHANNEL_IOS_CN_DTJH] 		    = true
--国内渠道start
CrossServerEnableChannels[ CHANNEL_APP_STORE ]            = true        
-- CrossServerEnableChannels[ CHANNEL_WIN_PHONE_8 ]          = true
CrossServerEnableChannels[ CHANNEL_IOS_91 ]            = true
CrossServerEnableChannels[ CHANNEL_IOS_TB ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_PP ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_HM ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_KY ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_IT ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_XY ]               = true
CrossServerEnableChannels[ CHANNEL_IOS_I4 ]               = true
CrossServerEnableChannels[ CHANNEL_ANDROID_360 ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_DK ]           = true
CrossServerEnableChannels[ CHANNEL_ANYSDK ]               = true
CrossServerEnableChannels[ CHANNEL_ANDROID_WYX ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_WYX2 ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_BAIDU ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_PPS ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_49YOU ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_YOUKU ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_UMIPAY ]       = true
CrossServerEnableChannels[ CHANNEL_ANDROID_SNAIL ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_TENCENT ]      = true
CrossServerEnableChannels[ CHANNEL_ANDROID_SINA ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_UC ]           = true
CrossServerEnableChannels[ CHANNEL_ANDROID_XMW ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_SOUGOU ]       = true
CrossServerEnableChannels[ CHANNEL_ANDROID_JODO ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_YL ]           = true
CrossServerEnableChannels[ CHANNEL_ANDROID_TENCENT2 ]     = true
CrossServerEnableChannels[ CHANNEL_ANDROID_TUI ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_91 ]           = true
CrossServerEnableChannels[ CHANNEL_ANDROID_MI ]           = true
CrossServerEnableChannels[ CHANNEL_ANDROID_OPPO ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_DANGLE ]       = true
CrossServerEnableChannels[ CHANNEL_ANDROID_HUAWEI ]       = true
CrossServerEnableChannels[ CHANNEL_ANDROID_ANZHI ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_JINLI ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_4399 ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_MZW ]          = true
CrossServerEnableChannels[ CHANNEL_ANDROID_VIVO ]         = true
CrossServerEnableChannels[ CHANNEL_ANDROID_PIPAW ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_MEIZU ]        = true
CrossServerEnableChannels[ CHANNEL_ANDROID_COOLPAD ]      = true
CrossServerEnableChannels[ CHANNEL_ANDROID_LENOVO ]       = true
CrossServerEnableChannels[CHANNEL_ANDROID_TENCENT3]       = true
CrossServerEnableChannels[CHANNEL_ANDROID_TENCENTY]       = true
CrossServerEnableChannels[CHANNEL_ANDROID_U9]             = true
--国内渠道end        
CrossServerEnableChannels[ CHANNEL_WIN_PHONE_8_TW ]       = true
--韩国的渠道
CrossServerEnableChannels[CHANNEL_IOS_KOREA] =  true
CrossServerEnableChannels[CHANNEL_ANDROID_KOREA] =  true
CrossServerEnableChannels[CHANNEL_ANDROID_NSTORE_KOREA] =  true
CrossServerEnableChannels[CHANNEL_ANDROID_GOOGLE_KOREA] =  true

CrossServerEnableChannels[CHANNEL_ANDROID_WEIXIN]         = true
CrossServerEnableChannels[CHANNEL_IOS_WEIXIN]             = true
CrossServerEnableChannels[CHANNEL_ANDROID_USA]            = true
CrossServerEnableChannels[CHANNEL_APPSTORE_EN]            = true
CrossServerEnableChannels[CHANNEL_ANDROID_EN_KH]          = true
CrossServerEnableChannels[CHANNEL_ANDROID_SF]             = true
CrossServerEnableChannels[CHANNEL_ANDROID_SF2]            = true
CrossServerEnableChannels[CHANNEL_WIN_PHONE_8_SF]         = true

--所有国内平台列表
ChinaPlatformTable = {}								
ChinaPlatformTable[ CHANNEL_APP_STORE ]         = 1
ChinaPlatformTable[ CHANNEL_WIN_PHONE_8 ]    	= 1
ChinaPlatformTable[ CHANNEL_IOS_91 ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_TB ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_PP ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_HM ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_KY ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_IT ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_XY ]            = 1
ChinaPlatformTable[ CHANNEL_IOS_I4 ]            = 1
ChinaPlatformTable[ CHANNEL_ANDROID_360 ]       = 1
ChinaPlatformTable[ CHANNEL_ANDROID_DK ]        = 1
ChinaPlatformTable[ CHANNEL_ANYSDK ]            = 1
ChinaPlatformTable[ CHANNEL_ANDROID_WYX ]       = 1
ChinaPlatformTable[ CHANNEL_ANDROID_WYX2 ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_BAIDU ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_PPS ]       = 1
ChinaPlatformTable[ CHANNEL_ANDROID_49YOU ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_YOUKU ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_UMIPAY ]    = 1
ChinaPlatformTable[ CHANNEL_ANDROID_SNAIL ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_TENCENT ]   = 1
ChinaPlatformTable[ CHANNEL_ANDROID_SINA ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_UC ]        = 1
ChinaPlatformTable[ CHANNEL_ANDROID_XMW ]       = 1
ChinaPlatformTable[ CHANNEL_ANDROID_SOUGOU ]    = 1
ChinaPlatformTable[ CHANNEL_ANDROID_JODO ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_YL ]        = 1
ChinaPlatformTable[ CHANNEL_ANDROID_TENCENT2 ]  = 1
ChinaPlatformTable[ CHANNEL_ANDROID_TUI ]  = 1
ChinaPlatformTable[ CHANNEL_ANDROID_91 ]       	= 1
ChinaPlatformTable[ CHANNEL_ANDROID_MI ]       	= 1
ChinaPlatformTable[ CHANNEL_ANDROID_OPPO ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_DANGLE ]    = 1
ChinaPlatformTable[ CHANNEL_ANDROID_HUAWEI ]    = 1
ChinaPlatformTable[ CHANNEL_ANDROID_ANZHI ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_JINLI ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_4399 ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_MZW ]       = 1
ChinaPlatformTable[ CHANNEL_ANDROID_VIVO ]      = 1
ChinaPlatformTable[ CHANNEL_ANDROID_PIPAW ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_MEIZU ]     = 1
ChinaPlatformTable[ CHANNEL_ANDROID_COOLPAD ]   = 1
ChinaPlatformTable[ CHANNEL_ANDROID_LENOVO ]    = 1


--佳和平台列表
JHHYPlatformTable = {}
JHHYPlatformTable[ CHANNEL_IOS_JHHY ]          = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY2 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY3 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY4 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY5 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY6 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY7 ]         = 1
JHHYPlatformTable[ CHANNEL_IOS_JHHY8 ]         = 1

--新私服平台列表
SFPlatformTable = {}
SFPlatformTable[CHANNEL_ANDROID_SF_RD]          = 1
SFPlatformTable[CHANNEL_ANDROID_SF_37]          = 1
SFPlatformTable[CHANNEL_ANDROID_SF_LC]          = 1
SFPlatformTable[CHANNEL_ANDROID_SF_185]         = 1
SFPlatformTable[CHANNEL_ANDROID_SF_SW]          = 1
SFPlatformTable[CHANNEL_ANDROID_SF_456]         = 1
SFPlatformTable[CHANNEL_ANDROID_SF_LHH]         = 1
SFPlatformTable[CHANNEL_IOS_SF_185]             = 1
SFPlatformTable[CHANNEL_ANDROID_SF_DM]          = 1
SFPlatformTable[CHANNEL_ANDROID_SF_16WIFI]      = 1
SFPlatformTable[CHANNEL_WIN_PHONE_8_SF_MZZB]    = 1
SFPlatformTable[CHANNEL_ANDROID_PYW]            = 1
SFPlatformTable[CHANNEL_ANDROID_FEE_ZHU]		= 1

-- 越南平台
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

YNMVHPlatformChannels = {}
YNMVHPlatformChannels[CHANNEL_APP_YN3]             = 1
YNMVHPlatformChannels[CHANNEL_GOOGLE_ANDROID_YN3]  = 1
-- ************************************************************
-- 隐藏卡牌右侧描述诗句的渠道
-- ************************************************************
HideCardDesChannels = {}
-- HideCardDesChannels[ CHANNEL_IOS_KOREA ] 			= true
-- HideCardDesChannels[ CHANNEL_ANDROID_KOREA ] 		= true
-- HideCardDesChannels[ CHANNEL_ANDROID_NSTORE_KOREA ] = true
-- HideCardDesChannels[ CHANNEL_ANDROID_GOOGLE_KOREA ] = true
-- HideCardDesChannels[ CHANNEL_ANDROID_USA ]   		= true
-- HideCardDesChannels[ CHANNEL_APPSTORE_EN ]		 	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_EN_KH ]        = true
-- HideCardDesChannels[ CHANNEL_APP_STORE ]         	= true
-- HideCardDesChannels[ CHANNEL_WIN_PHONE_8 ]    		= true
-- HideCardDesChannels[ CHANNEL_IOS_91 ]               = true
-- HideCardDesChannels[ CHANNEL_IOS_TB ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_PP ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_HM ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_KY ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_IT ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_XY ]            	= true
-- HideCardDesChannels[ CHANNEL_IOS_I4 ]            	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_360 ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_DK ]        	= true
-- HideCardDesChannels[ CHANNEL_ANYSDK ]            	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_WYX ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_WYX2 ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_BAIDU ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_PPS ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_49YOU ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_YOUKU ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_UMIPAY ]    	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_SNAIL ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_TENCENT ]   	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_SINA ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_UC ]        	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_XMW ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_SOUGOU ]    	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_JODO ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_YL ]        	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_TENCENT2 ]  	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_TENCENT3 ]     = true
-- HideCardDesChannels[ CHANNEL_ANDROID_TENCENTY ]     = true
-- HideCardDesChannels[ CHANNEL_ANDROID_U9 ]           = true
-- HideCardDesChannels[ CHANNEL_ANDROID_TUI ]  		= true
-- HideCardDesChannels[ CHANNEL_ANDROID_91 ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_MI ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_OPPO ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_DANGLE ]    	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_HUAWEI ]    	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_ANZHI ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_JINLI ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_4399 ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_MZW ]       	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_VIVO ]      	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_PIPAW ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_MEIZU ]     	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_COOLPAD ]   	= true
-- HideCardDesChannels[ CHANNEL_ANDROID_LENOVO ]    	= true
-- HideCardDesChannels[ CHANNEL_IOS_ENUS ]             = true
-- HideCardDesChannels[ CHANNEL_ANDROID_ENUS ]         = true
-- HideCardDesChannels[ CHANNEL_IOS_IDN ]              = true
-- HideCardDesChannels[ CHANNEL_ANDROID_IDN ]          = true
-- HideCardDesChannels[ CHANNEL_WIN_PHONE_8_BRAZIL ]   = true
-- HideCardDesChannels[ CHANNEL_WIN_PHONE_8_EU ]       = true
-- HideCardDesChannels[ CHANNEL_WIN_PHONE_8_US ]       = true
-- HideCardDesChannels[ CHANNEL_WIN_PHONE_8_AU ]       = true
-- HideCardDesChannels[CHANNEL_ANDROID_WEIXIN]         = true
-- HideCardDesChannels[CHANNEL_IOS_WEIXIN]             = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY2]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY3]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY4]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY5]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY6]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY7]               = true
-- HideCardDesChannels[CHANNEL_IOS_JHHY8]               = true
--出手按战力排出手顺序
AOASlotByBattlePointChannels = {}
AOASlotByBattlePointChannels[CHANNEL_APP_THAI] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_THAI] = true

AOASlotByBattlePointChannels[CHANNEL_ANDROID_TWLZ] = true
AOASlotByBattlePointChannels[CHANNEL_APP_TW] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_TW] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_58PAY] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_JODO_TW] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_IPART_TW] = true

AOASlotByBattlePointChannels[CHANNEL_APP_SGMY] = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_SGMY] = true

AOASlotByBattlePointChannels[CHANNEL_ANDROID_WEIXIN] = true
AOASlotByBattlePointChannels[CHANNEL_IOS_WEIXIN] = true

AOASlotByBattlePointChannels[CHANNEL_ANDROID_USA]            = true
AOASlotByBattlePointChannels[CHANNEL_APPSTORE_EN]            = true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_EN_KH]          = true

AOASlotByBattlePointChannels[CHANNEL_IOS_KOREA] =  true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_KOREA] =  true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_NSTORE_KOREA] =  true
AOASlotByBattlePointChannels[CHANNEL_ANDROID_GOOGLE_KOREA] =  true
--帮派战反作弊，开启平台
AllianceBattleAntiCheatChannels = {}
AllianceBattleAntiCheatChannels[CHANNEL_APP_YN] = true
AllianceBattleAntiCheatChannels[CHANNEL_ANDROID_YN] = true
AllianceBattleAntiCheatChannels[CHANNEL_APP_YN2] = true
AllianceBattleAntiCheatChannels[CHANNEL_ANDROID_YN2] = true
AllianceBattleAntiCheatChannels[CHANNEL_WIN_PHONE_8_YN] = true
--代理帮主
AllianceProxyBangzhuChannels={}
AllianceProxyBangzhuChannels[ CHANNEL_APP_STORE ]         = true
AllianceProxyBangzhuChannels[ CHANNEL_WIN_PHONE_8 ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_91 ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_TB ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_PP ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_HM ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_KY ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_IT ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_XY ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_I4 ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_360 ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_DK ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANYSDK ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_WYX ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_WYX2 ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_BAIDU ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_PPS ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_49YOU ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_YOUKU ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_UMIPAY ]    = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_SNAIL ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_TENCENT ]   = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_SINA ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_UC ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_XMW ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_SOUGOU ]    = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_JODO ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_YL ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_TENCENT2 ]  = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_TENCENT3 ]  = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_TUI ]  = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_91 ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_MI ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_OPPO ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_DANGLE ]    = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_HUAWEI ]    = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_ANZHI ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_JINLI ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_4399 ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_MZW ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_VIVO ]      = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_PIPAW ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_MEIZU ]     = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_COOLPAD ]   = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_LENOVO ]    = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_SF ]        = true
AllianceProxyBangzhuChannels[ CHANNEL_ANDROID_SF2 ]       = true
AllianceProxyBangzhuChannels[ CHANNEL_WIN_PHONE_8_SF ]    = true


AllianceProxyBangzhuChannels[CHANNEL_ANDROID_TWLZ] = true
AllianceProxyBangzhuChannels[CHANNEL_APP_TW] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_TW] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_58PAY] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_JODO_TW] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_IPART_TW] = true

AllianceProxyBangzhuChannels[CHANNEL_APP_THAI] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_THAI] = true

AllianceProxyBangzhuChannels[CHANNEL_APP_SGMY] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_SGMY] = true

AllianceProxyBangzhuChannels[CHANNEL_ANDROID_USA] = true
AllianceProxyBangzhuChannels[CHANNEL_APPSTORE_EN] = true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_EN_KH] = true
--韩国
AllianceProxyBangzhuChannels[CHANNEL_IOS_KOREA] =  true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_KOREA] =  true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_NSTORE_KOREA] =  true
AllianceProxyBangzhuChannels[CHANNEL_ANDROID_GOOGLE_KOREA] =  true

AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY ]             = true 
AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY2 ]            = true
AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY3 ]            = true 
AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY4 ]            = true 
AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY5 ]            = false
AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY6 ]            = true
-- AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY7 ]            = false
-- AllianceProxyBangzhuChannels[ CHANNEL_IOS_JHHY8 ]            = false 


NoticeSystemTimeShowChannels = {}
NoticeSystemTimeShowChannels[CHANNEL_WIN_PHONE_8_BRAZIL] = true
NoticeSystemTimeShowChannels[CHANNEL_WIN_PHONE_8_EU] = true
NoticeSystemTimeShowChannels[CHANNEL_WIN_PHONE_8_US] = true
NoticeSystemTimeShowChannels[CHANNEL_WIN_PHONE_8_AU] = true

HuaShanLunJianDataByServerChannels = {}
HuaShanLunJianDataByServerChannels[CHANNEL_APP_SGMY] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_SGMY] = true

HuaShanLunJianDataByServerChannels[CHANNEL_APP_TW] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_TW] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_58PAY] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_TWLZ] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_JODO_TW] = true

HuaShanLunJianDataByServerChannels[CHANNEL_APP_THAI] = true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_THAI] = true

HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_WEIXIN] = true
HuaShanLunJianDataByServerChannels[CHANNEL_IOS_WEIXIN] = true

HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_USA] = true
HuaShanLunJianDataByServerChannels[CHANNEL_APPSTORE_EN] = true    
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_EN_KH] = true

HuaShanLunJianDataByServerChannels[CHANNEL_IOS_KOREA] =  true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_KOREA] =  true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_NSTORE_KOREA] =  true
HuaShanLunJianDataByServerChannels[CHANNEL_ANDROID_GOOGLE_KOREA] =  true


kPagesViewLayoutFlat = 0
kPagesViewLayoutLoop = 1

MessageGroup = nil
MessageParrentView = nil
MessageWindowTag = nil
MessageClickTarget = nil
MessageCallBack = nil
MessageCancleCallBackFun = nil
MessageButtonWidth = 151
MessageButtonHeight = 72
MessageButtonGap = 20
MultiMessageParams = nil
MessageBigButtonWidth = 191

SCROLLING_TIP_SYSTEM = 1
SCROLLING_TIP_FUNCTION = 2
SCROLLING_TIP_WINDOW = 3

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

local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2 
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

local AlignLeft = 0
local AlignRight = 1
local AlignCenter = 2

ZipPackExtName  = "jpg"

function AddPagesView(ParentView, Tag, X, Y, W, H, NeedClip, IsHide, Layout)
	if ParentView == nil then
		--XCLOG("OK IN AddPagesView .. ParentView == nil")
		return nil
	end
	local Tag1 = "pageview"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("PagesView")
	view:setTag(Tag1)
	view:setPosition(X, Y)
	view:setSize(W, H)
	view:setNeedClip(NeedClip)
	view:setHide(IsHide)
	view:setPagesLayout(Layout)
	return view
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

function AddImageView(ParentView, Tag, X, Y, W, H, IsHide, IsFlipH, IsFlipV, ImageSrc, IsDynamic)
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
		if IsDynamic == true then
			thisGroup:RetainDynamicImage(ImageSrc)
			view:setDynamicImage(ImageSrc)
		else
        	thisGroup:RetainImage(ImageSrc)
        	view:setImage(ImageSrc)
        end
	end
	view:setImageFlipH(IsFlipH)
	view:setImageFlipV(IsFlipV)
	view:setNeedClip(false)   
	return view
end
 
function AddGroupView(ParentView, Tag, X, Y, W, H, FillColor, LineColor, RoundRect, NeedClip, IsHide)
	if ParentView == nil then
		--XCLOG("OK IN AddGroupView .. ParentView == nil")
		return nil
	end
	local Tag1 = "group"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("Group")
	view:setTag(Tag1)
	view:setPosition(X, Y)
	view:setSize(W, H)
	view:setFillColor(FillColor)
	view:setLineColor(LineColor)
	view:setRoundRect(RoundRect)
	view:setNeedClip(NeedClip)
	view:setHide(IsHide)
	return view
end

function AddLabelView(ParentView, Tag, X, Y, W, H, Align, FontType, FontSize, FontColor, IsHide, Text)
    -- Align : 0 left 1 right 2 center
	if ParentView == nil then
		--XCLOG("OK IN AddLabelView .. ParentView == nil")
		return nil
	end
	local Tag1 = "label"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("label")
	view:setTag(Tag1)
	view:setSize(W, H)
	view:setPosition(X, Y)
	view:setAlign(Align)
	view:setFont(FontType, FontSize)
    if Text == nil then
        Text = ""
    end
	view:setText(Text)
	if FontColor ~= nil then
		view:setColor(FontColor)
	end
	view:setHide(IsHide)
	return view
end

function AddButtonView(ParentView, Tag, X, Y, W, H, ClickFunction, FontType, FontSize, FontColor, IsHide, Text, ImgSrc0, ImgSrc1, ClickModel, IsDynamic)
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
		if IsDynamic == true then
			thisGroup:RetainDynamicImage(ImgSrc0)
		else
        	thisGroup:RetainImage(ImgSrc0)
        end
		view:setStateImage(0, ImgSrc0)
	end
	if ImgSrc1 ~= nil and ImgSrc1 ~= "" then
		if IsDynamic == true then
			thisGroup:RetainDynamicImage(ImgSrc1)
		else
        	thisGroup:RetainImage(ImgSrc1)
        end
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

function AddSoulEffectView(ParentView, Tag, X, Y, W, H, AtomImg, IsHide)
	if ParentView == nil then
		--XCLOG("OK IN AddSoulEffectView .. ParentView == nil")
		return nil
	end
	local Tag1 = "souleffect"
	if Tag ~= nil then
		Tag1 = Tag
	end
	local view = ParentView:addControl("SoulEffect")
	view:setTag(Tag1)
	view:setSize(W, H)
	view:setPosition(X, Y)
	view:setSoulAtomImg(AtomImg)
	view:setHide(IsHide)
	return view
end

function AddItemViewToBaseView(baseView, offX, offY, width, height, count, itemId)
	local iconURL = GetItemImageByID(itemId)
	local AddItemView = {}
	local itemView 	= AddView( baseView, "item"..itemId, offX, offY,width, height, false, false)
	AddItemView.baseview = itemView
	AddItemView.bg 		= AddImageView(itemView, "Bg", 0, 0, width, height, false, false, false, "png/ui/frames/item_bg.png",true)
	AddItemView.item 	= AddImageView(itemView, "item", 6, 6, width-12, height-12, false, false, false, iconURL,true)
	
	local countText = ""
	if count ~= nil then
		countText = "x"..count
	end
	AddItemView.count = AddLabelView(itemView, "count", 6, height - 25, width - 12 , 18, AlignRight,"Default-18", 18, FONT_COLOR_WHITE, false, countText)
	return AddItemView
end

function UpdateItemView(viewTable, count, itemId)
	local iconURL = GetItemImageByID(itemId)
	thisGroup:RetainDynamicImage(iconURL)
	viewTable.item:setImage(iconURL)
	local countText = ""
	if count ~= nil then
		countText = "x"..count
	end
	viewTable.count:setText(count)
end

function GetHaveItemCount(itemId,userItem)
	local haveCount = 0
	local ItemType = GetItemBaseInfoById(itemId,"type")
	if ItemType == kItemTypeResource then
		if tonumber(itemId) == 1 then
			haveCount = GetDataCenterInfoTool("UserArchive&&player_info&&silver")
		elseif tonumber(itemId) == 11 then
			haveCount = GetDataCenterInfoTool("UserArchive&&player_info&&soul")
		end
	elseif ItemType == kItemTypeGem or ItemType == kItemTypeCardPiece or ItemType == kItemTypeEquip2Piece or ItemType == kItemTypeBox or ItemType == kItemTypeKey then
		haveCount = GetDataCenterInfoTool("UserArchive&&user_gem&&"..itemId.."&&count")
	elseif ItemType == kItemTypeEquip then
		
	else
		if userItem == nil then
			userItem = GetDataCenterInfoTool("UserArchive&&user_item")
		end
        if userItem == nil then
            userItem = {}
        end
		for k,v in pairs(userItem) do
			if v.itemId == tonumber(itemId) then
				haveCount = haveCount + v.count
			end
		end
	end
	if haveCount == nil then
		haveCount = 0
	end
	--XCLOG("OK SHOW GetHaveItemCount " .. type(haveCount))
	return haveCount
end


MessageUIBaseView 			= nil
MessageUIWindowView 		= nil
MessageUIFrameTopView 		= nil
MessageUIFrameCenterView 	= nil
MessageUIFrameBottomView 	= nil
MessageUIInfoView 			= nil
MessageUIOkBtnView 			= nil
MessageUICancelBtnView 		= nil
MessageGroupID              = nil

-- params是 OkClickedFunction 回调函数的参数，当前约定不可为点击对象本身self
-- @OkClickedFunction 类型为function，点击确定时的回调函数
function ShowMessage(parrentView, Tag, params, contentInfo, okBtnLabel, cancleBtnLabel, OkClickedFunction, CancleClickedFunction, needCancleBtn, title)
    local currentGroupID 	= thisGroup:getID()
    MessageClickTarget 		= params
    MessageCallBack 		= OkClickedFunction
    MessageCancleCallBackFun = CancleClickedFunction
    if okBtnLabel == nil or okBtnLabel == "" then
        okBtnLabel 			= GetMultiLang( "ml_GeneralLang&&ok")
    end
    if cancleBtnLabel == nil or cancleBtnLabel == "" then
        cancleBtnLabel 		= GetMultiLang( "ml_GeneralLang&&cancle")
    end
    if needCancleBtn ~= false then
        needCancleBtn 		= true
    end
    if title == nil or title == "" then
    	title 				= GetMultiLang( "ml_GeneralLang&&message_title")
    end
    local bos 				= ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeUTF8(currentGroupID)
    bos:writeUTF8( okBtnLabel )
    bos:writeUTF8( cancleBtnLabel )
    bos:writeBool( needCancleBtn )
    bos:writeUTF8( title )
    local bis 				= OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_MESSAGE_INFO, bis, "ShowMessageWindow",true)
end

function OnOkClicked( self )
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    sendEvent( EVENT_MESSAGE_OK_CALLBACK, nil, MessageGroupID )

    thisGroup:setHide(true)
end

function MessageOKCallBack()
    if MessageCallBack ~= nil then
        MessageCallBack(MessageClickTarget)
    end
end

function OnCancelClicked( self )
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    sendEvent( EVENT_MESSAGE_CANCEL_CALLBACK, nil, MessageGroupID )
    thisGroup:setHide(true)
end

function MessageCancelCallBack()
    if MessageCancleCallBackFun ~= nil then
        MessageCancleCallBackFun(MessageClickTarget)
    end
end

--buttonCount 按钮数量
--paramsTable 按钮对应的 文本和回调函数 的数组 格式如下
--params[1] = {}
--params[1].label = ""
--params[1].func = xxxxx(回调函数)
--titleObg.url= ""
--titleObg.w= 0
--titleObg.h= 0
function ShowMultiChooseMessage(parrentView, contentInfo, buttonCount, paramsTable, titleObj, needCancleBtn, cancelFunc)
    --XCLOG("in ShowMultiChooseMessage")
    --XCLOG("****--2--")
    sendEvent( EVENT_DISABLE_DOCK, nil, "Dock" )
    
    MultiMessageParams = {}
    MessageParrentView = parrentView
    MultiMessageParams = paramsTable
    local baseView = AddView( parrentView, "multiMessage", 0, 0, 640, 960, false, false )

    local windowView = AddView( baseView, "window", 0, 0, 640, 300, false, false )
    windowView:setPosition(0, (960 - 300)/2)
    
    local frameTop = AddImageView( windowView, "farmeTop", 0, 0, 640, 29, false, false, false, "png/ui/generalBackground/message_frame_top.png")
    local frameCenter = AddImageView( windowView, "farmeTopCenter", 0, 28, 640, 249, false, false, false, "png/ui/generalBackground/message_frame_center.png")
    local frameBottom = AddImageView( windowView, "farmeTopBottom", 0, 270, 640, 22, false, false, false, "png/ui/generalBackground/message_frame_bottom.png")
    
    local info = AddRichTextView( windowView, "info", 20, 50, 600, 100, true,"Default-24", 24, "ffffffff", false, contentInfo )



    local btnOffsetX = (640 - (MessageButtonWidth*buttonCount + MessageButtonGap*(buttonCount - 1))) / 2
    local bigBtnFlag = false

    local btnW = MessageBigButtonWidth
    if (contentInfo == nil or contentInfo == "") then
        bigBtnFlag = true

        if (MultiMessageParams[1].btnW ~= nil) then
            btnW = MultiMessageParams[1].btnW
        end
        btnOffsetX = (640 - (btnW*buttonCount + MessageButtonGap*(buttonCount - 1))) / 2
    end


    local index = 1
    for i=1, buttonCount do

        if (bigBtnFlag) then
            if (MultiMessageParams[i].btnUrl ~= nil) then
                --XCLOG("in ShowMultiChooseMessage  1")
                --XCLOG("MultiMessageParams[i] : " .. tostring(json4lua_encode(MultiMessageParams[i])))
                AddButtonView( windowView, i, btnOffsetX, 95, MultiMessageParams[i].btnW, MultiMessageParams[i].btnH, "onMultiButtonClicked", "Default-30", 30, "ffffffff", false, "", MultiMessageParams[i].btnUrl .. ".png")
            else
                --XCLOG("in ShowMultiChooseMessage  2")
                AddButtonView( windowView, i, btnOffsetX, 156, 191, 35, "onMultiButtonClicked", "Default-30", 30, "ffffffff", false, MultiMessageParams[i].label, "png/ui/generalButtons/window_common_btn.png", "png/ui/generalButtons/window_common_btn_on.png")
            end

            btnOffsetX = btnOffsetX + btnW + MessageButtonGap

        else
            --XCLOG("in ShowMultiChooseMessage  3")
            AddButtonView( windowView, i, btnOffsetX, 180, 151, 72, "onMultiButtonClicked", "Default-30", 30, "ffffffff", false, MultiMessageParams[i].label, "png/ui/generalButtons/ok_btn.png", "png/ui/generalButtons/ok_btn_on.png")
            btnOffsetX = btnOffsetX + MessageButtonWidth + MessageButtonGap
        end
        index = i
    end
    index = index + 1

    --XCLOG("in ShowMultiChooseMessage  4")
    if (titleObj ~= nil) then
        AddImageView( windowView, "title", (640-titleObj.w)/2, (29-titleObj.h)/2, titleObj.w, titleObj.h, false, false, false, titleObj.url)
    end

    --XCLOG("in ShowMultiChooseMessage  5")
	if needCancleBtn == true then
		local CancleButton = AddButtonView( windowView, index, 570, 20, 53, 53, "onMultiButtonClicked", "Default-30", 30, "ffffffff", false, cancleLabel, "png/ui/generalButtons/close_btn.png", "png/ui/generalButtons/close_btn_on.png")
		if (cancelFunc ~= nil) then
			MultiMessageParams[index] = {["func"]=cancelFunc}
		end
	end
    --XCLOG("in ShowMultiChooseMessage  6")
end

function onMultiButtonClicked( self )
    sendEvent( EVENT_ENABLE_DOCK, nil, "Dock" )
    
    local tag = tonumber(self:getTag())
    if MultiMessageParams ~= nil and MultiMessageParams[tag] ~= nil then
        MessageCallBack = MultiMessageParams[tag].func
        if MessageCallBack ~= nil then
            MessageCallBack()
        end
    end
    MessageParrentView:deleteSubView("multiMessage")
    MultiMessageParams = nil
end

--contentInfo	显示内容，String类型
--duration		浮动文字的持续时间，Number类型
function ShowFloatMessage( contentInfo, duration )
	if duration==nil then
		duration = 1
	end
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeInt( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE, bis, "MessageLayer",true)
end

--contentInfo	显示内容，String类型
--duration		浮动文字的持续时间，Number类型
function ShowFloatMessageGroup( contentInfo, duration )
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( contentInfo )
    bos:writeDouble( duration )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_FLOAT_MESSAGE_SINGLE, bis, "FloatMessage",true)
end

function HideFloatMessageGroup()
    sendEvent( EVENT_HIDE_FLOAT_MESSAGE_SINGLE, bis, "FloatMessage",true)
end

function roundNumber( value )
    local floorValue = math.floor(value)
    local decimalValue = value - floorValue
    if decimalValue >= 0.5 then
        return math.ceil(value)
    else
        return floorValue
    end
end

--格式化时间
DutarionDayMode = {86400,3600,60,1}
DutarionMultipliers = {3600,60,1}
function FormatDuration( time )
    local singleTime = nil
    local singleTimeText = nil
    local timeText = ""
    local cot = nil
    for i=1,3 do
        singleTime = math.floor(time / DutarionMultipliers[i])
        if singleTime > 0 or i>2 or cot then
            singleTimeText = tostring(singleTime)
            while string.len(singleTimeText) < 2 do
                singleTimeText = "0" .. singleTimeText
            end
            timeText = timeText .. singleTimeText
            if i < 3 then
                timeText = timeText  .. ":"
            end
            time = time - (singleTime * DutarionMultipliers[i])
            cot = true
        end
    end
    if string.sub(timeText,1,1) == "0" then
        return string.sub(timeText,2)
    end
    return timeText
end

function FormatStandardDuration( time )
    local singleTime        = nil
    local singleTimeText    = nil
    local timeText          = ""
    local cot               = nil
    local timeUnit          = ""
    for i=1,4 do
        singleTime = math.floor(time / DutarionDayMode[i])
        if singleTime > 0 or i>3 or cot then
            singleTimeText = tostring(singleTime)
            while string.len(singleTimeText) < 2 do
                singleTimeText = "0" .. singleTimeText
            end
            timeText = timeText .. singleTimeText
            if i == 1 then
                timeUnit = GetMultiLang("ml_GeneralLang&&day_unit")
            elseif i == 2 then
                timeUnit = GetMultiLang("ml_GeneralLang&&hour_unit")
            elseif i == 3 then
                timeUnit = GetMultiLang("ml_GeneralLang&&min_unit")
            elseif i == 4 then
                timeUnit = GetMultiLang("ml_GeneralLang&&sec_unit")
            end
            timeText = timeText  .. timeUnit
            time = time - (singleTime * DutarionDayMode[i])
            cot = true
        end
    end
    if string.sub(timeText,1,1) == "0" then
        return string.sub(timeText,2)
    end
    return timeText
end

function ShowScrollingTip(tipInfo,type,posType)
    -- posType为1时表示在 DOCK上方，为2时在DOCK下方
    if posType ~= 2 then
        posType = 1
    end

    path = "ui/ScrollingTipLabel.xml"
    local window=UI:FindGroup("ScrollingTipLabel")
    if window==nil then
        window=UI:LoadFromXml(path)	
    end

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( tipInfo )
    bos:writeUTF8( type )
    bos:writeUTF8( posType )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SCROLLING_TIP, bis, "ScrollingTipLabel")
end

function HideScrollingTip()
    local bos = ByteArrayOutputStream()
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_HIDE_SCROLLING_TIP, bis, "ScrollingTipLabel")
end


function UpdateTask(taskCheckType)
    --XCLOG("taskCheckType  : " .. taskCheckType)

    local bos = ByteArrayOutputStream()
    bos:writeInt(taskCheckType)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_UPDATE_TASK, bis, "TaskWindow")

end



-- *************************************************
-- Rookie Guide Functions  新手引导
-- *************************************************
RookieGuideMode1Target					= nil
RookieGuideMode1NeedAutoClear			= true
RookieGuideMode1NeedDisableTouch		= true
RookieGuideMode4Target					= nil
RookieGuideMode4NeedAutoClear			= true
RookieGuideMode4NeedDisableTouch		= true
RookieGuideMask2ClickCallBack 			= nil
RookieGuideMask3ClickCallBack			= nil
RookieGuideGroupName 					= "RookieGuideMask"
RookieGuideTopPanelContentTable 		= {}
RookieGuideTopPanelContentTableSize 	= 0

kRookieGuideTopPortraitGuide 			= 0
kRookieGuideTopPortraitDevil 			= 1
kRookieGuideTopPortraitGuoxiang 		= 2
kRookieGuideTopPortraitXiaobao 			= 3
kRookieGuideTopPortraitYuanchengzhi 	= 4

-- 第一步 必做
function RookieGuideEventDealer(is) --  在group的onEvent函数的事件处理分支中加上该函数，监听的事件为 EVENT_ROOKIEGUIDE_CALLBACK
	if is:available() then
		local id = is:readInt()
		if id == 1000 then
			if RookieGuideMask2ClickCallBack ~= nil then
				RookieGuideMask2ClickCallBack()
			end
			if RookieGuideMask3ClickCallBack ~= nil then
				RookieGuideMask3ClickCallBack()
			end
		end
	end
end

-- 第二步 必做
function RookieGuideOnTargetTouched(is) --  在group的onEvent函数的事件处理分支中加上该函数，监听的事件为 EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK
	--XCLOG("OK IN RookieGuideOnTargetTouched...")
	if is:available() then
		--XCLOG("OK IN RookieGuideOnTargetTouched...1")
		local ud = is:readUTF8()
		if ud == "1" then
			--XCLOG("OK IN RookieGuideOnTargetTouched... UD:1")
			if RookieGuideMode1Target ~= nil then
				--XCLOG("OK IN RookieGuideOnTargetTouched... UD:1   1")
				RookieGuideMode1Target:delViewTouchEvent()
				if RookieGuideMode1NeedAutoClear == true then
					--XCLOG("OK IN RookieGuideOnTargetTouched... UD:1   2")
					ClearRookieGuideMask()
				end
				if RookieGuideMode1NeedDisableTouch == true then
					RookieGuideSetMode3CallBack(nil)
					RookieGuideShowMaskMode3(false)
				end
			end
		elseif ud == "4" then
			--XCLOG("OK IN RookieGuideOnTargetTouched... UD:4")
			if RookieGuideMode4Target ~= nil then
				--XCLOG("OK IN RookieGuideOnTargetTouched... UD:4   1")
				RookieGuideMode4Target:delViewTouchEvent()
				if RookieGuideMode4NeedAutoClear == true then
					--XCLOG("OK IN RookieGuideOnTargetTouched... UD:4   2")
					ClearRookieGuideMask()
				end
				if RookieGuideMode4NeedDisableTouch == true then
					RookieGuideSetMode3CallBack(nil)
					RookieGuideShowMaskMode3(false)
				end
			end
		end
	end
end


function RookieGuideRegisterGroup(GroupName)							-- 先调用该函数把本group的name传过去 以便其发事件回调
	local bos = ByteArrayOutputStream()
	bos:writeUTF8(GroupName)
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SETUP_GROUP, bin, RookieGuideGroupName, true)
end
	
	
-- 模式1  孔洞 + 有色掩膜

function RookieGuideSetMode1Target(target, needDisableTouch, needClearMaskAfterTouch)    -- 设置模式1下孔洞中的控件
	RookieGuideMode1Target = target
	RookieGuideMode1Target:setViewTouchEvent(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, "1")
	if needDisableTouch == nil then
		RookieGuideMode1NeedDisableTouch = true
	else
		RookieGuideMode1NeedDisableTouch = needDisableTouch
	end
	if needClearMaskAfterTouch == nil then
		RookieGuideMode1NeedAutoClear = true
	else
		RookieGuideMode1NeedAutoClear = needClearMaskAfterTouch
	end
end

function RookieGuideShowMaskMode1(x, y, w, h, showTopPanel)							-- 显示带有孔洞的模式
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	bos:writeInt(w)
	bos:writeInt(h)
	if showTopPanel == nil then
		bos:writeBool(true)
	else
		bos:writeBool(showTopPanel)
	end
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MASK4, bin, RookieGuideGroupName, true)
end

-- 模式2  无孔洞 + 有色掩膜
function RookieGuideSetMode2CallBack(func)								-- 设置模式2下的点击回调函数
	RookieGuideMask2ClickCallBack = func
end

function RookieGuideShowMaskMode2(showTopPanel)										-- 显示没有孔洞的模式 点击屏幕任意处出发回调 回调函数使用 RookieGuideSetMode2CallBack 来设置
	local bos = ByteArrayOutputStream()
	if showTopPanel == nil then
		bos:writeBool(true)
	else
		bos:writeBool(showTopPanel)
	end
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MASK2, bin, RookieGuideGroupName, true)
end

-- 模式3  无孔洞 + 透明掩膜

function RookieGuideSetMode3CallBack(func)								-- 设置模式3下的点击回调函数
	RookieGuideMask3ClickCallBack = func
end

function RookieGuideShowMaskMode3(showTopPanel)										-- 显示没有孔洞的模式 点击屏幕任意处出发回调 回调函数使用 RookieGuideSetMode3CallBack 来设置
	local bos = ByteArrayOutputStream()
	if showTopPanel == nil then
		bos:writeBool(true)
	else
		bos:writeBool(showTopPanel)
	end
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MASK3, bin, RookieGuideGroupName, true)
end


-- 模式4  孔洞 + 透明掩膜

function RookieGuideSetMode4Target(target, needDisableTouch, needClearMaskAfterTouch)    -- 设置模式4下孔洞中的控件
	--XCLOG("OK IN RookieGuideSetMode4Target ... tag:" .. target:getTag()) 
	RookieGuideMode4Target = target
	RookieGuideMode4Target:setViewTouchEvent(EVENT_ROOKIEGUIDE_TARGET_TOUCH_CALLBACK, "4")
	if needDisableTouch == nil then
		RookieGuideMode4NeedDisableTouch = true
	else
		RookieGuideMode4NeedDisableTouch = needDisableTouch
	end
	if needClearMaskAfterTouch == nil then
		RookieGuideMode4NeedAutoClear = true
	else
		RookieGuideMode4NeedAutoClear = needClearMaskAfterTouch
	end
end

function RookieGuideShowMaskMode4(x, y, w, h, showTopPanel)							-- 显示带有孔洞的模式
	--XCLOG("OK IN RookieGuideShowMaskMode4 ...") 
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	bos:writeInt(w)
	bos:writeInt(h)
	if showTopPanel == nil then
		bos:writeBool(true)
	else
		bos:writeBool(showTopPanel)
	end
	local bin = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MASK4, bin, RookieGuideGroupName, true)
end

function RookieGuideTopPanelAppendText(text, fontType, fontSize, Color)								-- 新手引导顶部对话框： 追加文本
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize] = {}
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].Type 		= 0
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].Text 		= text
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].FontType 	= fontType
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].FontSize 	= fontSize
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].FontColor 	= Color
	RookieGuideTopPanelContentTableSize = RookieGuideTopPanelContentTableSize + 1
end

function RookieGuideTopPanelAppendImg(imgFile, Width, Height)										-- 新手引导顶部对话框： 追加图片
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize] = {}
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].Type 		= 1
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].ImgFile 	= imgFile
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].ImgWidth 	= Width
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize].ImgHeight 	= Height
	RookieGuideTopPanelContentTableSize = RookieGuideTopPanelContentTableSize + 1
end

function RookieGuideUpLoadTopPanelContent()															-- 新手引导顶部对话框：真正显示之前提交的内容
	local bos = ByteArrayOutputStream()
    bos:writeInt(RookieGuideTopPanelContentTableSize)
	for i = 0, RookieGuideTopPanelContentTableSize - 1 do
		local blockType = RookieGuideTopPanelContentTable[i].Type
		 bos:writeByte(blockType)
		if blockType == 0 then
			bos:writeUTF8(RookieGuideTopPanelContentTable[i].Text)
			bos:writeUTF8(RookieGuideTopPanelContentTable[i].FontType)
			bos:writeByte(RookieGuideTopPanelContentTable[i].FontSize)
			bos:writeUTF8(RookieGuideTopPanelContentTable[i].FontColor)
		else
			bos:writeUTF8(RookieGuideTopPanelContentTable[i].ImgFile)
			bos:writeInt(RookieGuideTopPanelContentTable[i].ImgWidth)
			bos:writeInt(RookieGuideTopPanelContentTable[i].ImgHeight)
		end
	end
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SET_TOP_DESC, bis, "RookieGuideMask", true)
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize] = nil
	RookieGuideTopPanelContentTable[RookieGuideTopPanelContentTableSize] = {}
	RookieGuideTopPanelContentTableSize = 0
end

function RookieGuideSetupDescMark(Index, MarkPointX, MarkPointY, Text, TextFontType, TextFontSize, TextFontColor, UpsideDown) -- 新手引导，设置并显示小的带箭头的提升标语, Index：0 - 4， 最多同屏使用5个提升标语 
																												--  最后一个参数可不选 选中的话是显示向上的箭头（同屏幕只可有一个）
	TextFontType = "Default-24"
	TextFontSize = 24
	local bos = ByteArrayOutputStream()
	local needUpsideDown = UpsideDown
	if needUpsideDown == nil then
		needUpsideDown = false
	end
	bos:writeByte(Index)
	bos:writeInt(MarkPointX)
	bos:writeInt(MarkPointY)
	bos:writeUTF8(Text)
	bos:writeUTF8(TextFontType)
	bos:writeByte(TextFontSize)
	bos:writeUTF8(TextFontColor)
	bos:writeBool(needUpsideDown)

	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SET_DESC, bis, "RookieGuideMask", true)
end

function RookieGuideHideDescMark(Index)									-- -- 新手引导，隐藏小的带箭头的提升标语, Index：0 - 4
	local bos = ByteArrayOutputStream()
	bos:writeByte(Index)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_DEL_DESC, bis, "RookieGuideMask", true)
end

function ClearRookieGuideMask() 
	--XCLOG("OK IN ClearRookieGuideMask ...") 
	RookieGuideMask2ClickCallBack 			= nil
	RookieGuideMask3ClickCallBack			= nil                                       -- --隐藏当前向导遮罩
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_ALL, nil, "RookieGuideMask", true)
end

function RookieGuideSetupTopPortrait(imgKey)	-- 设置顶部头像 需要给出头像的枚举值 在前面有定义
    --XCLOG("ok in RookieGuideSetupTopPortrait .. imgKey:" .. tostring(imgKey))
	local bos = ByteArrayOutputStream()
	bos:writeByte(imgKey)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SET_TOP_PORTRAIT, bis, "RookieGuideMask", true)
end

function RookieGuideShowFingerTip(x, y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_FINGERTIP, bis, "RookieGuideMask", true)
end

function RookieGuideHideFingerTip()
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_FINGERTIP, nil, "RookieGuideMask", true)
end


function RookieGuideShowBurstAttackTip(x, y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP, bis, "RookieGuideMask", true)
end

function RookieGuideHideBurstAttackTip()
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP, nil, "RookieGuideMask", true)
end

function RookieGuideShowBurstAttackTipSolo(x, y)	-- 没有遮罩 单独出现必杀提示
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO, bis, "RookieGuideMask", true)
end

function RookieGuideHideBurstAttackTipSolo()
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_BURSTATTACK_TIP_SOLO, nil, "RookieGuideMask", true)
end

function RookieGuideShowFingerTipSolo(x, y)	-- 没有遮罩 单独出现手型提示
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_FINGERTIP_SOLO, bis, "RookieGuideMask", true)
end

function RookieGuideHideFingerTipSolo()
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_FINGERTIP_SOLO, nil, "RookieGuideMask", true)
end

function RookieGuideShowMultiFingerTip(Index, X, Y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(Index)
	bos:writeInt(X)
	bos:writeInt(Y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP, bis, "RookieGuideMask", true)
end

function RookieGuideHideMultiFingerTip(Index)
	local bos = ByteArrayOutputStream()
	bos:writeInt(Index)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_HIDE_MULTI_FINGERTIP, bis, "RookieGuideMask", true)
end

function RookieGuideShowMultiFingerTip2Sec(Index, X, Y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(Index)
	bos:writeInt(X)
	bos:writeInt(Y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_MULTI_FINGERTIP_2_SECOND, bis, "RookieGuideMask", true)
end

function RookieGuideShowBurstAttackTipSolo2Sec(x, y)
	local bos = ByteArrayOutputStream()
	bos:writeInt(x)
	bos:writeInt(y)
	local bis = OutputStreamToInputStream(bos)
	sendEvent(EVENT_ROOKIEGUIDE_SHOW_BURSTATTACK_TIP_SOLO_2_SECOND, bis, "RookieGuideMask", true)
end



function GetTargetPos(target)
    local x = target:getXFromPhoneScreen()
    local y = target:getYFromPhoneScreen()
    local w = target:getWidth()
    local h = target:getHeight()
    return x, y, w, h, (x + w/2), (y + h/2)
end

function ShowErrorCodeMessage( errorCode )
    local bos = ByteArrayOutputStream()
	bos:writeInt(errorCode)
	local bis = OutputStreamToInputStream(bos)
    sendEvent( EVENT_SHOW_REQUEST_TIME_OUT_WINDOW, bis ,"MessageLayer" )
end


--物品tip显示
TipView   = nil
TipIcon   = nil
TipTitle  = nil
TipDes    = nil
TipBg     = nil
PTipIcon  = nil
PTipTitle = nil
PTipDes   = nil
CarePieceTipView = nil
--parrentView,约定为当前group的MainWindow
--targetView,点击的button对象
--iconURL，item资源地址
--width，默认宽度为280

--宝物tip显示
Equipment2TipView   = nil
Equipment2Bg        = nil
Equipment2Icon      = nil
Equipment2Title     = nil
Equipment2Attribute = nil
Equipment2Friend    = nil


function ShowToolTip( parrentView, targetView, iconURL, name, des, width, xOffset, yOffset , itemId )
    if itemId == nil then
        --XCLOG("itemId is nil")
        return
    end
    --判断是否是宝物
    local isEquipment2 = false
    if itemId ~= nil then
        local itemType = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&type")
        if itemType ~= nil and itemType == kItemTypeEquip2 then
            isEquipment2 = true
        end
    end
    local textHeight = 0
    if width == nil then
        width = 280
    end
    if xOffset == nil then
        xOffset = 0
    end
    if yOffset == nil then
        yOffset = 0
    end
    if isEquipment2 == false then
        --不是宝物
        local isCarePiece = GetDataFromDataCenterByKey("item_base&&"..itemId.."&&type")
        local heChengPieceCount = 0
        if (isCarePiece ~= nil) and (isCarePiece == kItemTypeCardPiece) then
            heChengPieceCount = GetDataFromDataCenterByKey("card_piece&&"..itemId.."&&requireNum")
        end
        if (isCarePiece ~= nil) and (isCarePiece == kItemTypeCardPiece) and (heChengPieceCount == 10) then
            --武侠碎片
            local strTab = GetCardPieceInfo( itemId )
            labWidth = width + 60
            if CarePieceTipView == nil then
                CarePieceTipView = AddView(parrentView, "tipView", 0, 0, labWidth, 0, false, false)
                
                TipViewBg = AddImageView(CarePieceTipView, "bg", 0, 0, labWidth, 0, false, false, false, "png/ui/generalBackground/tip_bg_center.png")
                TipViewBgTop = AddImageView(CarePieceTipView, "bgTop", 0, 0, labWidth, 13, false, false, false, "png/ui/generalBackground/tip_bg_top.png")
                TipViewBgBottom = AddImageView(CarePieceTipView, "bgBottom", 0, 0, labWidth, 10, false, false, false, "png/ui/generalBackground/tip_bg_bottom.png")
                
                AddImageView(CarePieceTipView, "rewardBg", 20, 10, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
                PTipIcon = AddImageView(CarePieceTipView, "bg", 24, 14, 57, 57, false, false, false, iconURL)
                PTipTitle = AddLabelView( CarePieceTipView, "name", 95, 35, 100, 20, AlignLeft,"Default-20", 20, "ffffffff", false, name )
                PTipDes = AddRichTextView( CarePieceTipView, "des", 20, 83, labWidth - 40, 0, true,"Default-20", 20, "ffffffff", false, des )
                PTipDes:rtClear()

                PTipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
                local cardId = GetDataFromDataCenterByKey("card_piece&&"..itemId.."&&cardId")
                local talent = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&talent")
                local color = "ffffffff"
                if talent > 14 then
                    color = FONT_COLOR_ORANGE
                elseif talent > 12 then
                    color = FONT_COLOR_PURPLE
                elseif talent > 10 then
                    color = FONT_COLOR_BLUE
                else
                    color = FONT_COLOR_GREEN
                end

                PTipDes:rtAppendText( strTab.info, "Default-20", 20, color )
                PTipDes:rtAppendText( strTab.skillInfo, "Default-20", 20, FONT_COLOR_CYAN )
                textHeight4 = PTipDes:rtAppendText( strTab.cardPow, "Default-20", 20, "ffffffff" )
                PTipDes:setSize(PTipDes:getWidth(), textHeight4)
            else
                CarePieceTipView:setHide(false)
                thisGroup:RetainImage(iconURL)
                PTipIcon:setImage(iconURL)
                PTipTitle:setText(name)
                PTipDes:rtClear()
                PTipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )

                local cardId = GetDataFromDataCenterByKey("card_piece&&"..itemId.."&&cardId")
                local talent = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&talent")
                local color = "ffffffff"
                if talent > 14 then
                    color = FONT_COLOR_ORANGE
                elseif talent > 12 then
                    color = FONT_COLOR_PURPLE
                elseif talent > 10 then
                    color = FONT_COLOR_BLUE
                else
                    color = FONT_COLOR_GREEN
                end
                PTipDes:rtAppendText( strTab.info, "Default-20", 20, color )
                PTipDes:rtAppendText( strTab.skillInfo, "Default-20", 20, FONT_COLOR_CYAN )
                textHeight4 = PTipDes:rtAppendText( strTab.cardPow, "Default-20", 20, "ffffffff")
                PTipDes:setSize(PTipDes:getWidth(), textHeight4)
            end
            --XCLOG("textHeight4.."..textHeight4)
            PTipDes:rtSetCenter(true)
            CarePieceTipView:setSize(labWidth, textHeight4 + 100)
            TipViewBg:setSize(labWidth,textHeight4 + 100)
            TipViewBgBottom:setY(textHeight4 + 100)
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(targetView)
            local tipx, tipy, tipw, tiph, tipcx, tipcy = GetTargetPos(parrentView)
            local tipPosX = tx + (tw - CarePieceTipView:getWidth())/2 - tipx
            if tipPosX <= 0 then
                tipPosX = 10
            elseif tipPosX + CarePieceTipView:getWidth() >= tipw then
                tipPosX = tipw - CarePieceTipView:getWidth() - 5
            end
            local tipPosY = ty - CarePieceTipView:getHeight() - tipy + yOffset
            --XCLOG("tipPosY....."..tipPosY)
            if tipPosY < -75 then
                tipPosY = ty - tipy + yOffset + targetView:getHeight()
                CarePieceTipView:setPosition(tipPosX + xOffset, tipPosY)
            else
                CarePieceTipView:setPosition(tipPosX + xOffset, tipPosY)
            end
            
            targetView:setEndTouchScript("HideToolTip")
        else
            --不是武侠碎片
            if TipView == nil then
                TipView = AddView(parrentView, "tipView", 0, 0, width, 0, false, false)
                TipBg = AddImageView(TipView, "bg", 0, 0, width, 0, false, false, false, "png/ui/generalBackground/tip_bg.png")
                AddImageView(TipView, "rewardBg", 20, 10, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
                TipIcon = AddImageView(TipView, "bg", 24, 14, 57, 57, false, false, false, iconURL)
                TipTitle = AddLabelView( TipView, "name", 95, 35, 100, 20, AlignLeft,"Default-20", 20, "ffffffff", false, name )
                TipDes = AddRichTextView( TipView, "des", 20, 83, width - 40, 0, true,"Default-20", 20, "ffffffff", false, des )
                TipDes:rtClear()
                textHeight = TipDes:rtAppendText( des, "Default-20", 20, "ffffffff" )
                TipDes:setSize(TipDes:getWidth(), textHeight)
            else
                TipView:setHide(false)
                thisGroup:RetainImage(iconURL)
                TipIcon:setImage(iconURL)
                TipTitle:setText(name)
                TipDes:setText(des)
                TipDes:rtClear()
                textHeight = TipDes:rtAppendText(des , "Default-20", 20, "ffffffff" )
                TipDes:setSize(TipDes:getWidth(), textHeight)
            end
            TipDes:rtSetCenter(true)
            TipView:setSize(width, textHeight + 100)
            TipBg:setSize(width, textHeight + 100)
            local tx, ty, tw, th, tcx, tcy = GetTargetPos(targetView)
            local tipx, tipy, tipw, tiph, tipcx, tipcy = GetTargetPos(parrentView)
            local tipPosX = tx + (tw - TipView:getWidth())/2 - tipx
            if tipPosX <= 0 then
                tipPosX = 10
            elseif tipPosX + TipView:getWidth() >= tipw then
                tipPosX = tipw - TipView:getWidth() - 5
            end
            TipView:setPosition(tipPosX + xOffset, ty - TipView:getHeight() - 15 - tipy + yOffset)
            targetView:setEndTouchScript("HideToolTip")
        end
    else
        --是宝物
        --XCLOG("宝物")
        width = 250
        local channelId = getChannel()
        --local channelId = CHANNEL_APP_YN

        local equipment2DataTable = GetDataCenterInfoTool("item_equipment2", itemId .. "&&baseEffectID")
        local equipment2FriendTable = GetDataCenterInfoTool("item_equipment2", itemId .. "&&specialCID")
        if Equipment2TipView == nil then
            Equipment2TipView = AddView(parrentView, "tipView", 0, 0, width, 0, false, false)
            Equipment2Bg = AddImageView(Equipment2TipView, "bg", 0, 0, width, 0, false, false, false, "png/ui/generalBackground/tip_bg_center.png")
            Equipment2BgTop = AddImageView(Equipment2TipView, "bgTop", 0, 0, width, 13, false, false, false, "png/ui/generalBackground/tip_bg_top.png")
            Equipment2BgBottom = AddImageView(Equipment2TipView, "bgBottom", 0, 0, width, 10, false, false, false, "png/ui/generalBackground/tip_bg_bottom.png")
            AddImageView(Equipment2TipView, "rewardBg", 10, 15, 65, 65, false, false, false, "png/ui/windows/MessageLayer/reward_item_background.png")
            Equipment2Icon = AddImageView(Equipment2TipView, "bg", 14, 19, 57, 57, false, false, false, iconURL)

            if IsYNPlatformChannel() then
                Equipment2Title = AddRichTextView(Equipment2TipView, "name", 5, 60, 83, 30, true, "Default-18" , 18, "ffffffff", false, name)
            else
                Equipment2Title = AddLabelView(Equipment2TipView, "name", 19, 80, 57, 18, AlignCenter,"Default-18", 18, "ffffffff", false, name)
            end
            
            Equipment2Attribute = AddView(Equipment2TipView, "labelView", 80, 5, width, 0, false, false)
            AddImageView(Equipment2TipView, "bg", 0, 100, width, 35, false, false, false, "png/ui/windows/TrumpWindow/yellow_line.png")
            AddLabelView( Equipment2TipView, "mm", 0, 100, width, 35, AlignCenter,"Default-18", 18, "ffffffff", false, GetMultiLang("ml_MessageLayer2&&equip2Fate") )
            Equipment2Friend = AddView(Equipment2TipView, "friendView", 0, 140, width, 0, false, false)
        else
            Equipment2TipView:setHide(false)
            thisGroup:RetainImage(iconURL)
            Equipment2Icon:setImage(iconURL)
            if IsYNPlatformChannel() then
                Equipment2Title:rtClear()
                Equipment2Title:rtAppendText(name, "Default-18", 18, "ffffffff", "")
            else
                Equipment2Title:setText(name) 
            end
            
            Equipment2Attribute:deleteAllSubView()
            Equipment2Friend:deleteAllSubView()
        end
        --添加宝物属性
        local len = 3
        local gapY = 20
        local equipLv = 0
        Equip2ItemAttribLabels = {}
        AddLabelView( Equipment2Attribute, "Lv", 10, 10, 91, 22, AlignLeft,"Default-18", 18, "ffffffff", false, "Lv 0" )
        for i=1, len do
            Equip2ItemAttribLabels[i] = AddLabelView(Equipment2Attribute, "effectLabel", 10, gapY*i + 10 , 91, 22, AlignLeft, "Default-18", 18, FONT_COLOR_WHITE, false, "")
            if (equipment2DataTable[i] ~= nil) then
                tmpValue = equipment2DataTable[i][2] + equipment2DataTable[i][3] * equipLv
                Equip2ItemAttribLabels[i]:setText(GetAttribAllInfo(equipment2DataTable[i][1], tmpValue))
            end
        end
        --添加宝物配缘
       local len = #equipment2FriendTable
       local index = 1
       local posX = 12
       local posY = 0
       textHeight = 110
       for i=1,len do
            if index > 3 then
                index = 1
                posX = 12
                if IsYNPlatformChannel() then
                    posY = posY + 130
                    textHeight = textHeight + 135
                else
                    posY = posY + 100
                    textHeight = textHeight + 105
                end
                
            end
            local cardId = GetDataCenterInfoTool("card_cid_2_id", equipment2FriendTable[i] .. "&&cardId")[1]
            local data = GetDataCenterInfoTool("card_base", cardId)

            local baseview = AddView( Equipment2Friend, i, posX, posY, 72, textHeight, false, false )
            local heroBgUrl, heroFrameUrl = GetCardFrameByQuality(data.talent)
            local herobg = AddImageView(baseview, "bg", 3, 2, 64, 64, false, false, false, heroBgUrl, true)
            local ImageUrl = ""
            if (data.resID ~= nil and data.resID ~= "") then
                ImageUrl = "png/role/" .. RoleResIDFilter(data.resID) .. "/portrait/" .. tostring( kPortraitTypeItemGrid ) ..".png"   -- 2.png  3.png 4.png
                local heroicon = AddImageView(baseview, "icon", 4, 4, 60, 60, false, false, false, ImageUrl, true)
            end
            local heroframe = AddImageView(baseview, "frame", 0, 0, 69, 69, false, false, false, heroFrameUrl, true)

            local heroName = GetDataCenterInfoTool("card_base", cardId .. "&&name")

            if channelId == CHANNEL_APP_YN or channelId == CHANNEL_ANDROID_YN or channelId == CHANNEL_APP_YN2 or channelId == CHANNEL_ANDROID_YN2 or channelId == CHANNEL_WIN_PHONE_8_YN or channelId == CHANNEL_WIN_PHONE_8_YN2 then
                AddRichTextView( baseview, "special", -5, 57, 83, 60, true, "Default-18" , 18, "ffffffff", false, heroName )
            else
                AddLabelView(baseview, "special", 0, 72 , 72, 22, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, heroName)
            end
            

            local specialEquip = GetDataCenterInfoTool("card_base", cardId .. "&&specialEquip")
            --XCLOG(">>> specialEquip " .. tostring(specialEquip))
            local info = ""
            local len2 = #specialEquip
            for j=1, len2 do
                if (specialEquip[j][1] == itemId) then
                    info = GetAttribAllInfo(specialEquip[j][2], specialEquip[j][3])
                    break
                end
            end
            --AddLabelView(baseview, "special", 0, 70 , 72, 22, AlignCenter, "Default-18", 18, FONT_COLOR_WHITE, false, info)
            posX = posX + 76
            index = index + 1
       end


        --位置设置
        Equipment2Bg:setSize(width, textHeight + 145)
        Equipment2TipView:setSize(width, textHeight + 145)
        --Equipment2BgTop:setY((textHeight + 145)/2)
        Equipment2BgBottom:setY(textHeight + 145)
        local tx, ty, tw, th, tcx, tcy = GetTargetPos(targetView)
        local tipx, tipy, tipw, tiph, tipcx, tipcy = GetTargetPos(parrentView)
        local tipPosX = tx + (tw - Equipment2TipView:getWidth())/2 - tipx
        if tipPosX <= 0 then
            tipPosX = 10
        elseif tipPosX + Equipment2TipView:getWidth() >= tipw then
            tipPosX = tipw - Equipment2TipView:getWidth() - 5
        end

        local screenY = targetView:getYFromPhoneScreen()
        --XCLOG("纵坐标位置："..screenY )
        if screenY < textHeight + 390 then
            screenY = ty - tipy + 80
        else
            screenY = ty - Equipment2TipView:getHeight() - 5 - tipy
        end

        Equipment2TipView:setPosition(tipPosX + xOffset, screenY)
        targetView:setEndTouchScript("HideToolTip")
    end
    
end

HeroTypeText = {}

SkillQuality = {}
SkillQuality[1] = "A"
SkillQuality[2] = "B"
SkillQuality[3] = "C"
SkillQuality[4] = "D"
SkillQuality[5] = "S"
SkillQuality[6] = "S+"
SkillQuality[7] = "S++"
function GetCardPieceInfo( itemId )

    --"必杀型"
    HeroTypeText[1] = GetMultiLang("ml_HeroFullInfoWindow&&type_title_hp")
    --"肉盾型"
    HeroTypeText[2] = GetMultiLang("ml_HeroFullInfoWindow&&type_title_attack")
    --"伤害型"
    HeroTypeText[3] = GetMultiLang("ml_HeroFullInfoWindow&&type_title_defense")
    --"BUFF型"
    HeroTypeText[4] = GetMultiLang("ml_HeroFullInfoWindow&&type_title_recovery")
    --"治疗型"
    HeroTypeText[5] = GetMultiLang("ml_HeroFullInfoWindow&&type_title_speed")


    local cardId = GetDataFromDataCenterByKey("card_piece&&"..itemId.."&&cardId")
    local name = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&name")
    local talent = GetMultiLang("ml_HeroBookDetailInfoWindow&&zizhi")..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&talent")
    local HeroType = HeroTypeText[GetDataFromDataCenterByKey("card_base&&"..cardId.."&&HeroType")]

    local skillId = GetDataFromDataCenterByKey("card_base&&"..cardId.."&&bigSkillId")
    --XCLOG("skillId.."..skillId)
    local bigSkill = nil
    if skillId ~= 0 then
        bigSkill = GetDataFromDataCenterByKey("skill_base&&"..skillId.."&&name").."("..SkillQuality[GetDataFromDataCenterByKey("skill_base&&"..skillId.."&&skill_quality")] ..")".."："..GetDataFromDataCenterByKey("skill_base&&"..skillId.."&&desc")
    else
        bigSkill = GetMultiLang("ml_HeroBookDetailInfoWindow&&wibisha")
    end
    
    local hp = GetMultiLang("ml_SoulStoneCreateWindow&&hp").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&hp").."   "..GetMultiLang("ml_HeroFullInfoWindow&&growth").."  "..GetPreciseDecimal(GetDataFromDataCenterByKey("card_base&&"..cardId.."&&hpGrow"))
    local defense = GetMultiLang("ml_HeroFullInfoWindow&&defense").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&defense").."  "..GetMultiLang("ml_HeroFullInfoWindow&&growth").."  "..GetPreciseDecimal(GetDataFromDataCenterByKey("card_base&&"..cardId.."&&defenseGrow"))
    local attack = GetMultiLang("ml_HeroFullInfoWindow&&attack").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&attack").."  "..GetMultiLang("ml_HeroFullInfoWindow&&growth").."  "..GetPreciseDecimal(GetDataFromDataCenterByKey("card_base&&"..cardId.."&&attackGrow"))
    local resume = GetMultiLang("ml_HeroFullInfoWindow&&recovery").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&resume").."  "..GetMultiLang("ml_HeroFullInfoWindow&&growth").."  "..GetPreciseDecimal(GetDataFromDataCenterByKey("card_base&&"..cardId.."&&resumeGrow"))
    local speed = GetMultiLang("ml_HeroFullInfoWindow&&speed").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&speed")
    local InitHatred = GetMultiLang("ml_HeroFullInfoWindow&&hatred").."  "..GetDataFromDataCenterByKey("card_base&&"..cardId.."&&InitHatred")

    local aStringTab = {}
    aStringTab.info = "\n\n"..name.."  "..talent.."  "..HeroType
    aStringTab.skillInfo = "\n\n"..bigSkill
    aStringTab.cardPow = "\n\n"..hp.. "   "..speed.."\n"..attack.."   "..InitHatred.."\n"..defense.."\n"..resume
    return aStringTab
end

function HideToolTip()
    if TipView ~= nil then
        TipView:setHide(true)
    end
    if Equipment2TipView ~= nil then
        Equipment2TipView:setHide(true)
    end
    if CarePieceTipView ~= nil then
        CarePieceTipView:setHide(true)
    end
end

--tip显示
TipView   = nil
TipIcon   = nil
TipTitle  = nil
TipDes    = nil
TipBg     = nil
--parrentView,约定为当前group的MainWindow
--targetView,点击的button对象
--iconURL，item资源地址
--width，默认宽度为280
function ShowToolTipCenter(iconURL, name, des, itemBaseId, windowName, width)

    --XCLOG(" ShowToolTipCenter ")
    --XCLOG(" iconURL " .. tostring(iconURL))
    --XCLOG(" name " .. tostring(name))
    --XCLOG(" des " .. tostring(des))
    --XCLOG(" itemBaseId " .. tostring(itemBaseId))
    --XCLOG(" windowName " .. tostring(windowName))
    --XCLOG(" width " .. tostring(width))

    local data = {}
    data.iconURL = iconURL
    data.name = name
    data.des = des
    data.width = width
    data.itemBaseId = itemBaseId
    data.windowName = windowName

    local dataStr = json4lua_encode(data)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( dataStr )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_JUMP_TIP, bis, "MessageLayer")
end

--  显示自选礼包
function ShowItemBoxChooseView(itemBaseId)
	--XCLOG(" ShowItemBoxChooseView ")
    --XCLOG(" itemBaseId " .. tostring(itemBaseId))
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( itemBaseId )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SELECT_BOX_LAYER, bis, "MessageLayer")
end

--显示神兽被动技能Tips
PetSkillTips  = nil
PetSkillName  = nil
PetSkillDesc  = nil
PetHeadIcon   = nil
PetHeadFrame  = nil
PetSkillColor = nil

SkillTipMidBg = nil
SkillTipBottomBg = nil

SKILL_TIP_WIDTH = 256
SKILL_TIP_HEIGHT = 139
function ShowPetSkillTips( parentView , targetView , name , color , fontColor , headIcon , headFrame , desc )
    --XCLOG("Show Skill Tips")
    local superX = parentView:getXFromPhoneScreen()
    local superY = parentView:getYFromPhoneScreen()

    local tagX = targetView:getXFromPhoneScreen()
    local tagY = targetView:getYFromPhoneScreen()


    local posx = tagX - superY
    if posx <= 0 then
        posx = 0
    end
    if posx >= 640 then
        posx = 640
    end
    local posy = tagY - superY
    --XCLOG("posx.."..posx)
    --XCLOG("posy.."..posy)

    if PetSkillTips == nil then
        
        PetSkillTips = AddView(parentView , "baseView" , 320 , 480 , SKILL_TIP_WIDTH , SKILL_TIP_HEIGHT , true , false)
        AddImageView(PetSkillTips, "bg_top" , 0, 0, SKILL_TIP_WIDTH, 13, false, false, false, "png/ui/generalBackground/tip_bg_top.png")
        SkillTipMidBg = AddImageView(PetSkillTips, "bg_top" , 0, 13, SKILL_TIP_WIDTH, 116, false, false, false, "png/ui/generalBackground/tip_bg_center.png")
        SkillTipBottomBg = AddImageView(PetSkillTips, "bg_top" , 0, 128, SKILL_TIP_WIDTH, 10, false, false, false, "png/ui/generalBackground/tip_bg_bottom.png")
        PetHeadIcon = AddImageView(PetSkillTips, "bg_top" , 26, 20, 72, 72, false, false, false, headIcon)
        PetHeadFrame = AddImageView(PetSkillTips, "bg_top" , 20, 14, 85, 85, false, false, false, headFrame)
        PetSkillName = AddLabelView( PetSkillTips, "name", 140, 20, 57, 18, AlignCenter,"Default-20", 20, fontColor , false, name )
        PetSkillColor = AddLabelView( PetSkillTips, "color", 140, 55, 57, 18, AlignCenter,"Default-20", 20, "ffffffff" , false, GetMultiLang("ml_MythicalAnimalsWindow&&colorIs")..color )

        PetSkillDesc = AddRichTextView( PetSkillTips, "info", 15, 105, 220, 0, true,"Default-24", 24, "ffffffff", false, "" )
        PetSkillDesc:rtClear()
        local rtHeight = PetSkillDesc:rtAppendText(desc,"Default-20",20,"ffffffff")
        PetSkillDesc:setSize(PetSkillDesc:getWidth(),rtHeight)
        PetSkillTips:setSize(SKILL_TIP_WIDTH, rtHeight + 125)
        SkillTipMidBg:setSize(SKILL_TIP_WIDTH,rtHeight + 99)
        SkillTipBottomBg:setY(rtHeight + 110)
        if posx <= 10 then
            posx = 10
        end
        if posx >= 320 then
            posx = 320
        end
        PetSkillTips:setPosition( posx , posy - PetSkillTips:getHeight())
    else
        PetSkillTips:setHide(false)
        PetHeadIcon:setImage(headIcon)
        PetHeadFrame:setImage(headFrame)
        PetSkillName:setText(name)
        PetSkillColor:setText(GetMultiLang("ml_MythicalAnimalsWindow&&colorIs")..color)
        PetSkillName:setColor(fontColor)
        PetSkillDesc:rtClear()
        local rtHeight = PetSkillDesc:rtAppendText(desc,"Default-20",20,"ffffffff")
        PetSkillDesc:setSize(PetSkillDesc:getWidth(),rtHeight)
        PetSkillTips:setSize(SKILL_TIP_WIDTH, rtHeight + 125)
        SkillTipMidBg:setSize(SKILL_TIP_WIDTH,rtHeight + 99)
        SkillTipBottomBg:setY(rtHeight + 110)
        if posx <= 10 then
            posx = 10
        end
        if posx >= 320 then
            posx = 320
        end
        PetSkillTips:setPosition( posx , posy - PetSkillTips:getHeight())
    end
    targetView:setEndTouchScript("HidePetSkillTips")
end

function HidePetSkillTips()
    if PetSkillTips ~= nil then
        --XCLOG("Hide Skill Tips")
        PetSkillTips:setHide(true)
    end 
end


--  给定一个View  在其底部生成星星的子View 配合下面的RearrangeStarIndicator使用
function AddStarIndicator(bv, s, m, w, h, ox) -- bv: 父View, s,m范围:1-5  s 当前星级, m 最大星级, w,h 父View的宽高  ox:横向偏移调整(默认填0即可)		返回的表下标从1开始, 是m个星星的子View
	local sx
	if m < 6 then
		sx = int((w - m * 18) / 2) + ox
	else
		sx = int((w - 5 * 18) / 2) + ox
	end
	local y = h - 17
	local t = {}
	if s < 6 then
		if m > 5 then
			m = 5
		end
		for i = 1, 5 do
			if i <= m then
				if i <= s then
					t[i] = AddImageView(bv, "s", sx, y, 18, 18, false, false, false, "png/ui/icons/small_star_1.png")
				else
					t[i] = AddImageView(bv, "s", sx+1, y+1, 16, 16, false, false, false, "png/ui/icons/big_star_off.png")
				end
			else
				t[i] = nil
			end
			sx = sx + 18
		end
	else
		s = s -5
		for i=1,5 do
			if i <=s then
				t[i] = AddImageView(bv, "s", sx, y - 4, 22, 22, false, false, false, "png/ui/icons/small_star_1.png")
			else
				t[i] = AddImageView(bv, "s", sx, y, 18, 18, false, false, false, "png/ui/icons/small_star_1.png")
			end
			sx = sx + 18
		end
	end
	return t
end

function RearrangeStarIndicator(t, s, m, w, h, ox)  -- 用来重新排列已经生成好的星星Views    t: AddStarIndicator函数返回的表, s,m范围:1-5  s 当前星级, m 最大星级, w,h 父View的宽高 ox:横向偏移调整(默认填0即可)
	local sx
	if m < 6 then
		sx = int((w - m * 18) / 2) + ox
	else
		sx = int((w - 5 * 18) / 2) + ox
	end
	local y = h - 17
	for i = 1, 5 do
		if t[i] ~= nil then
			t[i]:setHide(true)
		end
	end
	if s <6 then
		if m > 5 then
			m = 5
		end
		for i = 1, m do
			if t[i] ~= nil then
				if i <= s then
					t[i]:setSize(18, 18)
					t[i]:setImage("png/ui/icons/small_star_1.png")
					t[i]:setX(sx)
					t[i]:setY(y)
				else
					t[i]:setSize(16, 16)
					t[i]:setImage("png/ui/icons/big_star_off.png")
					t[i]:setX(sx+1)
					t[i]:setY(y+1)
				end 
				t[i]:setHide(false)
			end
			sx = sx + 18
		end
	else
		s = s - 5
		for i=1,5 do
			if t[i] ~= nil then
				if i <= s then
					t[i]:setSize(22, 22)
					t[i]:setImage("png/ui/icons/small_star_1.png")
					t[i]:setX(sx)
					t[i]:setY(y - 4)
				else
					t[i]:setSize(18, 18)
					t[i]:setImage("png/ui/icons/small_star_1.png")
					t[i]:setX(sx)
					t[i]:setY(y)
				end
				t[i]:setHide(false)
			end
			sx = sx + 18
		end
	end
	
end

-- 用于优化加载中显示提示信息的代码重构  帮助器函数
__DoRealJobFunctionAfterShowWait 	= nil
__DoRealJobFunctionParaList			= nil
function ShowWait(DoRealJobFunction, UIView, Para, Msg)
	__DoRealJobFunctionAfterShowWait 	= DoRealJobFunction
	__DoRealJobFunctionParaList			= nil
	if Para ~= nil then
		__DoRealJobFunctionParaList	= {}
		for i, v in ipairs(Para) do
		   __DoRealJobFunctionParaList[i] = v
		end
    end
	showAwaitingPrompt(Msg)
	UIView:setDelayEvent(0.1, "__DoRealJobAfterShowWait__", 0)
end

function __DoRealJobAfterShowWait__()
	__DoRealJobFunctionAfterShowWait(__DoRealJobFunctionParaList)
	hideAwaitingPrompt()	
end

-- 用于简化从DATACENTER中获取数据
function GetDataFromDataCenterByKey(key)
    -- --XCLOG("key:"..key)
	local s = DataCenterGetUserArchiveObjectString(key)
    -- --XCLOG("s:"..tostring(s))
	if s == "" or s == nil or s == "null" or s=="\n" then
		return nil
	else
		local t = json4lua_decode(s)
		return t
	end
end

-- 用于简化从DATACENTER的TMPDB中获取数据 key的开始处不需要加“TmpDB&&”
function GetDataFromDataCenterFromTmpDataBaseByKey(key)
	local s = DataCenterGetObjectStringFromTmpDataBase(key)
	if s == "" or s == nil or s == "null" or s == "\n" then
		return nil
	else
		local t = json4lua_decode(s)
		return t
	end
end


--通过卡片经验算出卡片等级，临时方法，用于解决引擎中的bug
function DataCenterGetCardUIAttribNew( id )
	local cardPropertyInfoStr = DataCenterGetCardUIAttrib( id );
	local cardPropertyInfo = nil
	if cardPropertyInfoStr~=nil then
		--XCLOG( "cardPropertyInfoStr : " .. cardPropertyInfoStr)
		cardPropertyInfo = json4lua_decode( cardPropertyInfoStr )
--		cardInfo.HEALTH_POINT = roundNumber(cardPropertyInfo.HEALTH_POINT);
--		cardInfo.ATK_POINT = roundNumber(cardPropertyInfo.ATK_POINT);
--		cardInfo.DEF_POINT = roundNumber(cardPropertyInfo.DEF_POINT);
--		cardInfo.RECU_POINT = roundNumber(cardPropertyInfo.RECU_POINT);
--		cardInfo.SPEED = roundNumber(cardPropertyInfo.SPEED);
--		cardInfo.CRITICAL_RATE = cardPropertyInfo.CRITICAL_RATE;
--		cardInfo.CRITICAL_DMG_ADD = cardPropertyInfo.CRITICAL_DMG_ADD;
--		cardInfo.BATTLE_RATING = cardPropertyInfo.BATTLE_RATING;
--		cardInfo.LEVEL = cardPropertyInfo.LEVEL;
	end
	
	if cardPropertyInfo.LEVEL<=0 then
		local currCardLevel = 1
		local json = DataCenterGetUserArchiveObjectString( "card_level");
		local userLevelInfo = json4lua_decode( json )
		
		local cardInfoStr = DataCenterGetUserArchiveObjectString( "UserArchive&&user_card&&" .. id);
	    --XCLOG("GetHeroInfoById: " .. id)
		local cardInfo = json4lua_decode( cardInfoStr );
		
		json = DataCenterGetUserArchiveObjectString( "global_setting&&maxUserLevel&&value");
		local maxUserLevel = json4lua_decode( json )
		local maxCardLevel = maxUserLevel * 2
		local tmpUserLevelInfo = nil
		for i=1, maxCardLevel do
			tmpUserLevelInfo = userLevelInfo[ tostring(i) ]
			if cardInfo.xp>=tmpUserLevelInfo.xp then
				currCardLevel = i
			else
				break
			end
		end
		cardPropertyInfo.LEVEL = currCardLevel
	end
	
	local json = json4lua_encode( cardPropertyInfo )
	return json
end


-- 基础百分比
kConfigAttribTypeBaseHealthPercentage               = 16      	-- 基础气血百分比
kConfigAttribTypeBaseAtkPercentage                  = 17		-- 基础攻击百分比
kConfigAttribTypeBaseDefPercentage                  = 18		-- 基础防御百分比
kConfigAttribTypeBaseRecuperatePercentage           = 19		-- 基础回复百分比
kConfigAttribTypeBaseSpeedPercentage                = 20		-- 基础速度百分比

-- 卡牌额外值
kConfigAttribTypeCardExtraHP                        = 1		-- 卡牌额外气血值
kConfigAttribTypeCardExtraAtk                       = 2		-- 卡牌额外攻击值
kConfigAttribTypeCardExtraDef                       = 3		-- 卡牌额外防御值
kConfigAttribTypeCardExtraRecuperate                = 4		-- 卡牌额外回复值
kConfigAttribTypeCardExtraSpeed                     = 6		-- 卡牌额外速度值

kConfigAttribTypeCardExtraCriticalRate              = 7		-- 卡牌额外暴击率
kConfigAttribTypeCardExtraCriticalDmg               = 8		-- 卡牌额外暴击伤害加成

-- 整体百分比加成
kConfigAttribTypeHealthPercentageAddition           = 9         -- 整体气血百分比加成
kConfigAttribTypeAtkPercentageAddition              = 10		-- 整体攻击百分比加成
kConfigAttribTypeDefPercentageAddition              = 11		-- 整体防御百分比加成
kConfigAttribTypeRecuperatePercentageAddition       = 12		-- 整体回复百分比加成
kConfigAttribTypeSpeedPercentageAddition            = 13		-- 整体速度百分比加成

kConfigAttribTypeExtraCriticalRate                  = 14		-- 额外暴击率
kConfigAttribTypeExtraCriticalDmg                   = 15		-- 基础暴击伤害加成

kConfigAttribTypeHatred                             = 5			-- 仇恨

kConfigAttribTypeExtraMingZhong						= 21		--额外命中
kConfigAttribTypeExtraShanBi						= 22		--额外闪避
kConfigAttribTypeExtraKangBao						= 23		--额外抗暴
kConfigAttribTypeExtraJueDuiShangHai				= 24		--额外绝对伤害
kConfigAttribTypeExtraShangHaiJianMian				= 25		--额外伤害减免

kConfigAttribTypeExtraShangHaiJueDui                = 26        --卡牌基础攻击转化成绝对伤害的百分比
kConfigAttribTypeExtraShangHaiJiaCheng				= 28		--额外伤害减免



AllAttribType = nil 


AllAttribPercentageType = {}
AllAttribPercentageType[kConfigAttribTypeHealthPercentageAddition] = true
AllAttribPercentageType[kConfigAttribTypeAtkPercentageAddition] = true
AllAttribPercentageType[kConfigAttribTypeDefPercentageAddition] = true
AllAttribPercentageType[kConfigAttribTypeRecuperatePercentageAddition] = true
AllAttribPercentageType[kConfigAttribTypeSpeedPercentageAddition] = true

AllAttribPercentageType[kConfigAttribTypeBaseHealthPercentage] = true
AllAttribPercentageType[kConfigAttribTypeBaseAtkPercentage] = true
AllAttribPercentageType[kConfigAttribTypeBaseDefPercentage] = true
AllAttribPercentageType[kConfigAttribTypeBaseRecuperatePercentage] = true
AllAttribPercentageType[kConfigAttribTypeBaseSpeedPercentage] = true

AllAttribPercentageType[kConfigAttribTypeExtraMingZhong] = true
AllAttribPercentageType[kConfigAttribTypeExtraShanBi] = true
AllAttribPercentageType[kConfigAttribTypeExtraKangBao] = true
AllAttribPercentageType[kConfigAttribTypeExtraShangHaiJianMian] = true
AllAttribPercentageType[kConfigAttribTypeExtraShangHaiJiaCheng] = true

function GetAttribStrByType(AttribType)
    if (AllAttribType == nil) then
        InitAllAttribType()
    end

    return AllAttribType[tonumber(AttribType)],AllAttribPercentageType[tonumber(AttribType)]

end

function InitAllAttribType(  )
    AllAttribType = {}
    AllAttribType[kConfigAttribTypeCardExtraHP]                         = GetMultiLang("ml_SoulStoneCreateWindow&&hp")                --"气血"
    AllAttribType[kConfigAttribTypeCardExtraAtk]                        = GetMultiLang("ml_SoulStoneCreateWindow&&attack")            --"攻击"
    AllAttribType[kConfigAttribTypeCardExtraDef]                        = GetMultiLang("ml_SoulStoneCreateWindow&&defence")           --"防御"
    AllAttribType[kConfigAttribTypeCardExtraRecuperate]                 = GetMultiLang("ml_SoulStoneCreateWindow&&recuperate")        --"回复"
    AllAttribType[kConfigAttribTypeCardExtraSpeed]                      = GetMultiLang("ml_SoulStoneCreateWindow&&speed")             --"速度"

    AllAttribType[kConfigAttribTypeCardExtraCriticalRate]               = GetMultiLang("ml_SoulStoneCreateWindow&&criticalRate")      --"暴率"
    AllAttribType[kConfigAttribTypeCardExtraCriticalDmg]                = GetMultiLang("ml_SoulStoneCreateWindow&&criticalDmg")       --"暴伤"

    AllAttribType[kConfigAttribTypeHealthPercentageAddition]            = GetMultiLang("ml_SoulStoneCreateWindow&&hp")                --"气血"
    AllAttribType[kConfigAttribTypeAtkPercentageAddition]               = GetMultiLang("ml_SoulStoneCreateWindow&&attack")            --"攻击"
    AllAttribType[kConfigAttribTypeDefPercentageAddition]               = GetMultiLang("ml_SoulStoneCreateWindow&&defence")           --"防御"
    AllAttribType[kConfigAttribTypeRecuperatePercentageAddition]        = GetMultiLang("ml_SoulStoneCreateWindow&&recuperate")        --"回复"
    AllAttribType[kConfigAttribTypeSpeedPercentageAddition]             = GetMultiLang("ml_SoulStoneCreateWindow&&speed")             --"速度"

    AllAttribType[kConfigAttribTypeExtraCriticalRate]                   = GetMultiLang("ml_SoulStoneCreateWindow&&criticalRate")      --"暴率"
    AllAttribType[kConfigAttribTypeExtraCriticalDmg]                    = GetMultiLang("ml_SoulStoneCreateWindow&&criticalDmg")       --"暴伤"

    AllAttribType[kConfigAttribTypeBaseHealthPercentage]                = GetMultiLang("ml_SoulStoneCreateWindow&&hp")                --"气血"
    AllAttribType[kConfigAttribTypeBaseAtkPercentage]                   = GetMultiLang("ml_SoulStoneCreateWindow&&attack")            --"攻击"
    AllAttribType[kConfigAttribTypeBaseDefPercentage]                   = GetMultiLang("ml_SoulStoneCreateWindow&&defence")           --"防御"
    AllAttribType[kConfigAttribTypeBaseRecuperatePercentage]            = GetMultiLang("ml_SoulStoneCreateWindow&&recuperate")        --"回复"
    AllAttribType[kConfigAttribTypeBaseSpeedPercentage]                 = GetMultiLang("ml_SoulStoneCreateWindow&&speed")             --"速度"

    AllAttribType[kConfigAttribTypeHatred]                              = GetMultiLang("ml_SoulStoneCreateWindow&&hatred")            --"仇恨"

    AllAttribType[kConfigAttribTypeExtraMingZhong]                      = GetMultiLang("ml_SoulStoneCreateWindow&&hit")               --"命中"
    AllAttribType[kConfigAttribTypeExtraShanBi]                         = GetMultiLang("ml_SoulStoneCreateWindow&&sideStep")          --"闪避"
    AllAttribType[kConfigAttribTypeExtraKangBao]                        = GetMultiLang("ml_SoulStoneCreateWindow&&againstCritical")   --"抗暴"
    AllAttribType[kConfigAttribTypeExtraJueDuiShangHai]                 = GetMultiLang("ml_SoulStoneCreateWindow&&absoluteDmg")       --"绝对伤害"
    AllAttribType[kConfigAttribTypeExtraShangHaiJianMian]               = GetMultiLang("ml_SoulStoneCreateWindow&&dmgReduce")         --"伤害减免"
    AllAttribType[kConfigAttribTypeExtraShangHaiJueDui]                 = GetMultiLang("ml_SoulStoneCreateWindow&&absoluteDmg")         --"绝对伤害"
    AllAttribType[kConfigAttribTypeExtraShangHaiJiaCheng]				= GetMultiLang("ml_SoulStoneCreateWindow&&dmgAdd")         --"伤害减免"
end

function GetInfoType(type)
    --XCLOG("GetInfoType : " .. tostring( type ))
    return GetAttribStrByType(type)

end



function GetAttribAllInfo(type, value)

    --XCLOG("  in GetAttribAllInfo ")
    --XCLOG("type : " .. tostring(type))
    --XCLOG("value : " .. tostring(value))

    local tempText = nil
    local percentageFlag = false
    local typeStr = nil

    typeStr, percentageFlag = GetInfoType(type)
    --XCLOG("typeStr : " .. tostring(typeStr))
    --XCLOG("percentageFlag : " .. tostring(percentageFlag))

    value = GetAttribPercentValue(type, value)
    tempText = typeStr .. " +" .. value

    return tempText
end

function GetAttribAllInfoWithoutType(type, value)

    --XCLOG("  in GetAttribAllInfo ")
    --XCLOG("type : " .. tostring(type))
    --XCLOG("value : " .. tostring(value))

    local tempText = nil
    local percentageFlag = false
    local typeStr = nil

    typeStr, percentageFlag = GetInfoType(type)
    --XCLOG("typeStr : " .. tostring(typeStr))
    --XCLOG("percentageFlag : " .. tostring(percentageFlag))

    value = GetAttribPercentValue(type, value)
    tempText = "+" .. value

    return tempText
end

function GetAttribPercentValue(type, value)

    --XCLOG(" in GetAttribPercentValue ")
    --XCLOG("type : " .. tostring(type))
    --XCLOG("value : " .. tostring(value))
    local percentageFlag = AllAttribPercentageType[tonumber(type)]

    if (type == kConfigAttribTypeCardExtraCriticalRate or type == kConfigAttribTypeExtraCriticalRate
	or type == kConfigAttribTypeExtraMingZhong or type == kConfigAttribTypeExtraShanBi
	or type == kConfigAttribTypeExtraKangBao) or type == kConfigAttribTypeExtraShangHaiJueDui then
    
        value = GetPreciseDecimal(value/10,2)  .. "%"

    elseif (type == kConfigAttribTypeCardExtraCriticalDmg or type == kConfigAttribTypeExtraCriticalDmg 
    or type == kConfigAttribTypeExtraShangHaiJianMian) or (type == kConfigAttribTypeExtraShangHaiJiaCheng) then
        value = GetPreciseDecimal(value,2) .. "%"

    elseif (percentageFlag == true) then
        value = GetPreciseDecimal(value*100,2)  .. "%"

    end

    return GetPreciseDecimal(value,2)

end

function ShowSmallBagView(data)

    --XCLOG("in  ShowSmallBag")
    local dataStr = json4lua_encode(data)
    --XCLOG("dataStr : " .. dataStr)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( dataStr )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_SMALL_BAG_VIEW, bis, "MessageLayer")

end



QUALITY_COLORS = {}
QUALITY_COLORS[1] = FONT_COLOR_GREEN
QUALITY_COLORS[2] = FONT_COLOR_BLUE
QUALITY_COLORS[3] = FONT_COLOR_PURPLE
QUALITY_COLORS[4] = FONT_COLOR_ORANGE
QUALITY_COLORS[5] = FONT_COLOR_RED
--根据品质 获取字体颜色
function GetFontColorByQuality(quality)
    --XCLOG(" in GetFontColorByQuality ")
    if (tonumber(quality) == nil or QUALITY_COLORS[tonumber(quality)] == nil) then
        return FONT_COLOR_WHITE
    else
        return QUALITY_COLORS[tonumber(quality)]
    end
end


--根据灵符属性 获得装备名
--返回 新装备名，字体颜色（如果有附灵的话）
function GetSoulEquipName(equipName, soulId, equipKey)
    --XCLOG(" in GetSoulEquipName  equipName:[" .. tostring(equipName) .. "] soulid:[" .. tostring(soulId) .. "] equipKey:[" .. tostring(equipKey) .. "]")

    --XCLOG("soulId : " .. tostring(soulId))
    --XCLOG("equipName : " .. tostring(equipName))

    local magicName = nil

    if (soulId ~= nil) then
        local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. soulId .. "&&magicName")
        --XCLOG(" in GetSoulEquipName  .. json1:" .. tostring(json))
        if (json == nil) then
            return equipName
        end
        magicName = json4lua_decode( json )

    elseif (equipKey ~= nil) then
        local json = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment&&" .. equipKey .. "&&magic")
        if (json == nil) then
            return equipName
        end

        soulId = json4lua_decode(json)

        local json = DataCenterGetUserArchiveObjectString("item_magic&&" .. soulId .. "&&magicName")
        if (json == nil) then
            return equipName
        end
        magicName = json4lua_decode( json )

    else
        return equipName
    end



    json = DataCenterGetUserArchiveObjectString("item_base&&" .. soulId .. "&&color")
    local quality = json4lua_decode( json )

    local nameStr = nil
    local channelID = getChannel()
    --channelID = CHANNEL_ANDROID_YN
    if IsYNPlatformChannel() then
        nameStr = equipName
    else
        nameStr = CombinationStrByBracket( magicName ) .. equipName
    end
    local color = GetFontColorByQuality(quality)

    return nameStr,color

end


function GetDataCenterInfoTool(str1, str2)
    if (str1 == nil) then
        return nil
    end

    local json = nil
    if (str2 == nil) then
        json = DataCenterGetUserArchiveObjectString(str1)
    else
        json = DataCenterGetUserArchiveObjectString(str1 .. "&&" .. str2)
    end
    if (json ~= nil and json ~= "\n" and json ~= "null") then
        return json4lua_decode(json)
    end

    return nil
end

--获取武侠新属性
function GetCardUINewAttrib( heroID, newData)
    local cardNewAttrib = nil
    local HeroDataInfo = nil

    local currentHeroJson = DataCenterGetUserArchiveObjectString("UserArchive&&user_card&&" .. heroID)
    local newHeroJson = json4lua_encode(newData)
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. heroID, newHeroJson)

    local heroDataInfoJson = DataCenterGetCardUIAttrib(heroID)
    if heroDataInfoJson ~= nil then
        HeroDataInfo = json4lua_decode(heroDataInfoJson)
    end
    DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. heroID, currentHeroJson)
    return HeroDataInfo
end

--获取物品图片
function GetItemImageByID( baseID )
    --XCLOG("OK SHOW GetItemImageByID " .. baseID)
    local type = GetItemBaseInfoById(baseID,"type")
    local icon = GetItemBaseInfoById(baseID,"icon")
    
    local iconURL = ITEM_TYPE_TO_RES_PATH[type] .. icon
    return iconURL
end

--获取物品配置信息，property是要读取的具体信息，不传的话就是获取整个配置信息
function GetItemBaseInfoById( id, property )
    local str = ""
    local itemBaseData = {}
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local itemBaseJson = DataCenterGetUserArchiveObjectString("item_base&&" .. id .. str)
    if itemBaseJson ~= nil then
        itemBaseData = json4lua_decode(itemBaseJson)
    end
    return itemBaseData
end

--获取武侠配置信息
function GetCardBaseInfoById( id, property )
    local str = ""
    local cardBaseData = {}
    if id == nil then
        return cardBaseData
    end
    if property ~= nil and property ~= "" then
        str = "&&" .. property
    end
    local cardBaseJson = DataCenterGetUserArchiveObjectString("card_base&&" .. id .. str)
    if cardBaseJson ~= nil then
        cardBaseData = json4lua_decode(cardBaseJson)
    end
    return cardBaseData
end

--获取GlobalSettings对应属性值
function GetGlobalSettingsValueByKey( key )
    local value = 0
    local valueJson = DataCenterGetUserArchiveObjectString("global_setting&&" .. key .. "&&value")
    if valueJson ~= nil then
        value = json4lua_decode(valueJson)
    end
    return value
end


--获取宝物等级  通过经验
LevelData = nil
function GetEquipment2Level(xp, quality, starLv)
    if (xp == nil or xp == 0) then
        return 0
    end

    if (LevelData == nil) then
        LevelData = GetDataCenterInfoTool("equipment2_level")
    end

    --XCLOG("LevelData : " .. tostring(json4lua_encode(LevelData)))
    --XCLOG("quality : " .. tostring(quality))

    local targetLevel = 0
    local loopFlag = true

    -- for Equipment2 UpStar
    local maxLevel = 20
    if (starLv ~= nil) then
        maxLevel = maxLevel + starLv * 2
    end

    while (loopFlag) do

        targetLevel = targetLevel + 1

        -- for Equipment2 UpStar Level Limit
        if (targetLevel > maxLevel or LevelData[tostring(targetLevel)] == nil) then
            return (targetLevel-1)
        end

        if (xp < LevelData[tostring(targetLevel)]["xp" .. quality]) then
            --XCLOG("targetLevel : " .. tostring(targetLevel))
            return (targetLevel-1)
        end

    end

end

--获取灵兽等级  通过经验
CleverAnimalLevelData = nil
function GetCleverAnimalLevel(xp, quality)
    if (xp == nil or xp == 0) then
        return 0
    end

    if (CleverAnimalLevelData == nil) then

        CleverAnimalLevelData = GetDataCenterInfoTool("lingshou_level")
    end

    --XCLOG("CleverAnimalLevelData : " .. tostring(json4lua_encode(CleverAnimalLevelData)))
    --XCLOG("quality : " .. tostring(quality))

    local targetLevel = 0
    local loopFlag = true

    while (loopFlag) do

        targetLevel = targetLevel + 1

        if (CleverAnimalLevelData[tostring(targetLevel)] == nil) then
            return (targetLevel-1)
        end
        
        if (xp < CleverAnimalLevelData[tostring(targetLevel)]["xp" .. quality]) then
            --XCLOG("targetLevel : " .. tostring(targetLevel))
            return (targetLevel-1)
        end
    end
end

--根据group的id弹出面板
function ShowWindowByName(windowName,addToStack)
    if CurrentWindow ~= nil then
        local currWindowName = CurrentWindow:getID()
        if currWindowName == windowName then
            return
        end
    end
	if addToStack==nil then
		addToStack = true
	end
    local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( true )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end


function ShowEquip2Tip(key)

    --XCLOG( "CtrlUtilities  ShowEquip2Tip   key : " .. tostring(key) )

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID, bis, "MessageLayer", true)
end

function ShowEquip2TipWithRandomAttr(key)

    --XCLOG( "CtrlUtilities  ShowEquip2TipWithRandomAttr   key : " .. tostring(key) )

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_EQUIP2_ID_RANDOM_ATTR, bis, "MessageLayer", true)
end



function ShowCleverAnimalTip(key)

    --XCLOG( "CtrlUtilities  ShowEquip2Tip   key : " .. tostring(key) )

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( key )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SEND_CLEVER_ANIMAL_ID, bis, "MessageLayer", true)

end

function GetEquipPartName(type)

    if (type == 1) then
        return GetMultiLang("ml_EquipmentWindow&&equipPost1")
    elseif (type == 2) then
        return GetMultiLang("ml_EquipmentWindow&&equipPost2")
    elseif (type == 3) then
        return GetMultiLang("ml_EquipmentWindow&&equipPost3")
    elseif (type == 4) then
        return GetMultiLang("ml_EquipmentWindow&&equipPost4")
    else
        return GetMultiLang("ml_EquipmentWindow&&equipPost5")
    end

end


-- 确定元素神坛的当天元素属性
function GetCurrentDayBattleElementByServerTime()
	local s = GetDataFromDataCenterByKey("UserArchive&&openzone_days")
	if s == nil then
		return 1
	end
	return int((s - 1) % 5) + 1
	
--  local s1 = DataCenterGetServerTime() - 18000
--	local d1 = int(s1 / 86400)
--	
--	local s2 = DataCenterGetCustomData("zone_open_time") - 18000
--	local d2 = int(s2 / 86400)
--	
--	local d  = (d1 - d2)
--	return int(d % 5) + 1
end


-- 语音提示
VocalTable = {}
VocalTable[1] = {}  -- 新手剧情到新手战斗前
VocalTable[2] = {}  -- 新手初次战斗
VocalTable[3] = {}	-- 初次战斗后
VocalTable[4] = {}	-- 第二场战斗 (带小龙女)
VocalTable[5] = {}  -- 第二场战斗后
VocalTable[6] = {}  -- 第三场战斗后
VocalTable[7] = {}  -- 其他

VocalTable[1][1] 		= "1.mp3" --少侠我是小师妹，今后我会带你闯荡江湖哦
VocalTable[1][2] 		= "2.mp3" --选择一个武侠踏上征程吧
VocalTable[1][3] 		= "3.mp3" --引导开始-好胆识，做训练
VocalTable[1][4] 		= "4.mp3" --完后成获得元宝
VocalTable[1][5] 		= "5.mp3" --取名字

VocalTable[2][1] 		= "6.mp3" --练手小罗罗
VocalTable[2][2] 		= "7.mp3" --点击控制人物战斗
VocalTable[2][3] 		= "8.mp3" --锁定目标再来一次攻击
VocalTable[2][4] 		= "9.mp3" --目标已锁定，点击操作框战斗吧
VocalTable[2][5] 		= "10.mp3" --被攻击了，给他点颜色看看
VocalTable[2][6] 		= "11.mp3" --头目出现，少侠当心
VocalTable[2][7] 		= "12.mp3" --攻击敌人可以获得能量
VocalTable[2][8] 		= "13.mp3" --必杀技的能量收集满了，按照提示向上滑动

VocalTable[3][1] 		= "14.mp3" --江湖险恶，点击抽将
VocalTable[3][2] 		= "15.mp3" --召唤强力武侠帮你参展，这里云集了很多盖世枭雄
VocalTable[3][3] 		= "16.mp3" --少侠手气不错哦
VocalTable[3][4] 		= "17.mp3" --成功召唤新武侠，该学习布阵了
VocalTable[3][5] 		= "18.mp3" --点击编辑队伍，可以将新武侠布置上阵参与战斗
VocalTable[3][6] 		= "19.mp3" --点击队伍空位，选择新的武侠上阵
VocalTable[3][7] 		= "20.mp3" --这里选择要上阵的武侠，选中他哦
VocalTable[3][8] 		= "21.mp3" --少侠果然一点就通，点击返回保存队伍阵型吧
VocalTable[3][9] 		= "22.mp3" --少侠队伍实力变强了，快去战斗消灭敌人吧

VocalTable[4][1] 		= "23.mp3" --每次攻击还能掉落银币和粮食，攻击越多掉落越多，尽情战斗吧

VocalTable[5][1] 		= "24.mp3" --点击首页，前往征战江湖哦

VocalTable[6][1] 		= "25.mp3" --恭喜萌主升级了，再接再厉哦
VocalTable[6][2] 		= "26.mp3" --萌主，武侠升星进阶才是王道哦
VocalTable[6][3] 		= "27.mp3" --选择想要升星的武侠
VocalTable[6][4] 		= "28.mp3" --酷比了，材料齐全，开始升星吧
VocalTable[6][5] 		= "29.mp3" --升星成功，武侠属性大幅度提升
VocalTable[6][6] 		= "30.mp3" --训练完成，少侠果然天资聪慧，现在江湖告急，少侠该快去拯救苍生吧

VocalTable[7][1] 		= "31.mp3" --请选择一名好友助阵
VocalTable[7][2] 		= "32.mp3" --选择进入新副本
VocalTable[7][3] 		= "33.mp3" --准备就绪开始战斗
VocalTable[7][4] 		= "34.mp3" --高级吞噬可以获得双倍升级经验
VocalTable[7][5] 		= "35.mp3" --绿色武侠战斗力很弱可以当做升级经验哦
VocalTable[7][6] 		= "36.mp3" --太棒了，一回合之敌，三星满分通关
VocalTable[7][7] 		= "37.mp3" --我们的武侠可以升级了，进去瞅瞅吧
VocalTable[7][8] 		= "38.mp3" --现在队伍又变强了，快起教训敌人吧
VocalTable[7][9] 		= "39.mp3" --选择想要升级的武侠
VocalTable[7][10] 		= "40.mp3" --oyeah酷比了，武侠升级成功
VocalTable[7][11] 		= "41.mp3" --恭喜萌主升级了，再接再厉哦


__CurrentVoicePromptID = 0
function PlayVoicePrompt(Class, Index, View, Delay)
    if EnableVocalPrompt ~= true then
        return
    end
    local ps = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    if ps ~= nil then
        local pi = json4lua_decode(ps)
        if pi ~= nil and pi.level ~= nil and pi.level >= 3 then
            return
        end
    end
    if IsPlatFormAndroid() == true then
        StopAllMediaSoundEffect()
    else
        StopAllSoundEffect()
    end
    if VocalTable[Class] == nil then
        return
    end
    if VocalTable[Class][Index] == nil then
        return
    end
    if IsPlatFormAndroid() == true then
        __CurrentVoicePromptID = LoadMediaSoundEffect("audio/Vocal/" .. tostring(Class) .. "/" .. VocalTable[Class][Index])
        PlayMediaSoundEffect(__CurrentVoicePromptID, false)
    else
        __CurrentVoicePromptID = LoadSoundEffect("audio/Vocal/" .. tostring(Class) .. "/" .. VocalTable[Class][Index])
        PlaySoundEffect(__CurrentVoicePromptID, false)
    end
end

function StopCurrentVoicePrompt()
    if __CurrentVoicePromptID ~= 0 then
        if IsPlatFormAndroid() == true then
            StopMediaSoundEffect(__CurrentVoicePromptID)
        else
            StopSoundEffect(__CurrentVoicePromptID)
        end
    end
end

function GetPlayerUID()
    local uid 		= 0
    local uidJson 	= DataCenterGetCustomData("user_num_uid")
    if uidJson ~= nil then
        uid 		= json4lua_decode(uidJson)
    end
    return tonumber(uid)
end

function GetZoneId()
	local zoneId     = 1
	local zoneIdJson = DataCenterGetCustomData("zone_cur_id")
	if zoneIdJson ~= nil then
        zoneId 		 = json4lua_decode(zoneIdJson)
    end
    return tonumber(zoneId)
end

function GetCardFrameByQuality( value )
    local qualityType       = ""
    local bgUrl             = ""
    local frameUrl          = ""

    if value <= 10 then
        qualityType = CARD_QUALITY_TYPE_GREEN
    elseif value < 13 then
        qualityType = CARD_QUALITY_TYPE_BLUE
    elseif value < 15 then
        qualityType = CARD_QUALITY_TYPE_PURPLE
    elseif value < 16 then
        qualityType = CARD_QUALITY_TYPE_ORANGE
    else
        qualityType = CARD_QUALITY_TYPE_RED
    end
    bgUrl       = "png/ui/frames/" .. qualityType .. "_bg.png"
    frameUrl    = "png/ui/frames/" .. qualityType .. "_frame.png"

    return bgUrl, frameUrl , qualityType
end

function GetCardColorByTalent( talent )
	local value 	= 1
	if talent == nil then
		talent 		= 0
	end
	if talent <= 10 then
        value 		= 1
    elseif talent < 13 then
        value 		= 2
    elseif talent < 15 then
        value 		= 3
    elseif talent < 16 then
        value       = 4
    else
        value 		= 5
    end
    --XCLOG("品质："..value)
    return QUALITY_COLORS[value]
end

function ShowVipLevelUp(lv)

    local bos = ByteArrayOutputStream()
    bos:writeInt( lv )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_VIP_LEVEL_UP, bis, "ShowVipTipWindow",true)

end

function ShowImproveFightView(type, data, loseFlag)

    if (data == nil) then
        data = {}
    end
    if (loseFlag == nil) then
        loseFlag = false
    end

    data.improveFightType = type

    --XCLOG("ShowImproveFightView  ")
    --XCLOG("type :   " .. tostring(type))

    local dataStr = tostring(json4lua_encode(data))
    --XCLOG("dataStr :   " .. dataStr)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8( dataStr )
    bos:writeBool(loseFlag)
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOW_IMPROVE_FIGHT_VIEW, bis, "MessageLayer",true)

end


--暂时隐藏ImproveFightView
function HideImproveFightTip()
    local bos = ByteArrayOutputStream()
    bos:writeBool( false )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_IMPROVE_FIGHT_VIEW_CAN_SHOW, bis, "MessageLayer")

end

--显示  暂时隐藏的ImproveFightView
function ShowImproveFightTip()
    local bos = ByteArrayOutputStream()
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_IMPROVE_FIGHT_VIEW_CAN_SHOW, bis, "MessageLayer")

end



function GetEquipmentSellPrice(archiveId, itemBaseId)
    --XCLOG(" in GetEquipmentSellPrice")
    local equipLevel = nil
    local itemId = nil
    if (itemBaseId ~= nil) then
        itemId = itemBaseId
    else
        equipLevel = GetDataCenterInfoTool("UserArchive&&user_equipment", archiveId .. "&&level")
        itemId = GetDataCenterInfoTool("UserArchive&&user_equipment", archiveId .. "&&itemId")
    end

    local sellPrice = GetDataCenterInfoTool("item_base", itemId .. "&&sellPrice")
    local silver = 0
    if (equipLevel ~= nil and equipLevel > 0) then

        --XCLOG("equipLevel : " .. tostring(equipLevel))
        local strengthSellMod = GetDataCenterInfoTool("global_setting&&strengthSellMod&&value")

        for i=1, equipLevel do

            silver = silver + GetDataCenterInfoTool("equipment_level", i .. "&&silver")
        end
        --XCLOG("silver :::: " .. tostring(silver))


        local effectType = GetDataCenterInfoTool("item_equipment", itemId .. "&&effectType")
        local json = DataCenterGetUserArchiveObjectString("global_setting&&strengthTypeMod" .. effectType)

        local globalSettingData = json4lua_decode( json )
        local value1 = globalSettingData.value
        --XCLOG("value1 :::: " .. tostring(value1))

        silver = math.floor(silver * strengthSellMod * value1)
    end

    --XCLOG("silver : " .. tostring(silver))
    --XCLOG("sellPrice : " .. tostring(sellPrice))
    return (sellPrice + silver)

end

-- *************************************************
-- RichText文本颜色可动态配置, "|"用来分割需要配置颜色的文本，"[十六进制]"用来设置文本颜色
-- richText为富文本控件，textInfo内容，font字体，size大小，defaultColor默认颜色,setCenter是否居中，linkCallBackFunc链接的回调函数
-- *************************************************

function DynamicConfigRichTextColor(richText, textInfo, font, size, defaultColor, setCenter, linkCallBackFunc)
    local textInfoTable      = {}
    local richTextTable      = {}
    local textHeight         = {}
    local currentObj     	 = {}
    local pos 				 = nil
    local attrInfo 			 = nil
    local attrTable 		 = nil
    local link 				 = ""
    if richText == nil then
        return
    end
    richText:rtClear()
    if textInfo ~= nil then
        textInfoTable        = lua_string_split(textInfo, "|")
    end
    for i, currentInfo in ipairs(textInfoTable) do
    	link 				 = ""
    	currentObj     	 	 = {}
        pos           		 = string.find(currentInfo, "]")
        if (not pos) then
            currentObj.color = defaultColor
            currentObj.text  = currentInfo
        else
        	attrInfo     	 = string.sub(currentInfo, 2, pos - 1)
        	attrTable		 = lua_string_split(attrInfo, ",")
        	if attrTable[1] ~= nil then
            	currentObj.color = attrTable[1]
            else
            	currentObj.color = defaultColor
            end

            if attrTable[2] ~= nil then
            	link  		 = linkCallBackFunc
            end

            currentObj.text  = string.sub(currentInfo, pos + 1, #currentInfo)
         
        end
        textHeight           = richText:rtAppendText( currentObj.text, font, size, currentObj.color, link )
    end
    if setCenter == nil then
    	setCenter = true
    end
    richText:rtSetCenter(setCenter)
    return textHeight
end



AllRedPointViews = {}
RedPointNumImgInitFlag = false

--生成带数字红点的view
--parentView 父view
--num 初始化圆点上显示的数字 默认0
--offX, offY  view偏移量 默认0
--返回 viewId 与 红点view
function CreateRedPointView(parentView, num, offX, offY)

    local bgImgW = 40
    local bgImgH = 32

    local numImgW = 13
    local numImgH = 16

    if (offX == nil) then
        offX = 0
    end
    if (offY == nil) then
        offY = 0
    end
    if (num == nil) then
        num = 0
    end

    local pointView = AddView( parentView, "redPointView", offX, offY, bgImgW, bgImgH, false, false )
    local bgImg = AddImageView( pointView, "bg", 0, 0, 40, 32, false, false, false, "png/ui/icons/red_point_big.png")

    local leftNumImg = AddImageView( pointView, "leftNumImg", 0, 5, numImgW, numImgH, false, false, false, "png/ui/numbers/normal/0.png")
    local rightNumImg = AddImageView( pointView, "rightNumImg", numImgW, 5, numImgW, numImgH, false, false, false, "png/ui/numbers/normal/0.png")

    local pointViewData = {}
    pointViewData.view = pointView
    pointViewData.leftNumImg = leftNumImg
    pointViewData.rightNumImg = rightNumImg

    pointView:setTouchEnable(0)

    table.insert(AllRedPointViews, pointViewData)

    local viewId = #AllRedPointViews
    ChangeRedPointNumByViewId(viewId, num)


    if (RedPointNumImgInitFlag ~= true) then
        RedPointNumImgInitFlag = true
        for i=1, 9 do
            thisGroup:RetainImage("png/ui/numbers/normal/" .. i .. ".png")
        end
        thisGroup:RetainImage("png/ui/icons/num_n.png")

    end

    return viewId, pointView
end


function ChangeRedPointNumByViewId(viewId, num)

    if (viewId == nil) then
        return
    end
    if (num == nil) then
        num = 0
    end
    num = math.floor(num)

    local pointViewData = AllRedPointViews[tonumber(viewId)]
    if (pointViewData == nil) then
        --XCLOG("ChangeRedPointNumByViewId   viewId is not exist")
        return
    end


    local numStr = tostring(num)
    local pointView = pointViewData.view
    local leftNumImg = pointViewData.leftNumImg
    local rightNumImg = pointViewData.rightNumImg

    if (num <= 0) then
        pointView:setHide(true)
        return

    elseif (num < 10) then
        leftNumImg:setHide(false)
        rightNumImg:setHide(true)

        leftNumImg:setImage("png/ui/numbers/normal/" .. numStr .. ".png")
        leftNumImg:setX(14)

    elseif (num < 100) then
        leftNumImg:setHide(false)
        rightNumImg:setHide(false)

        local leftNumStr = string.sub(numStr, 1, 1)
        leftNumImg:setImage("png/ui/numbers/normal/" .. leftNumStr .. ".png")
        leftNumImg:setX(8)

        local rightNumStr = string.sub(numStr, 2, 2)
        rightNumImg:setImage("png/ui/numbers/normal/" .. rightNumStr .. ".png")
        rightNumImg:setX(20)

    else
        leftNumImg:setHide(false)
        rightNumImg:setHide(true)
        leftNumImg:setImage("png/ui/icons/num_n.png")
        leftNumImg:setX(14)

    end

    pointView:setHide(false)

end

--倒计时转换 长度为两位的 x天y小时 或者x小时y分钟
function GetSurplusTimeStr(SurplusTime)
    if SurplusTime > 86400 then
        local d = math.floor(SurplusTime/86400)
        local h = math.floor(SurplusTime%86400/3600)
        return GetMultiLang2("ml_OpenServiceActivitysWindow&&EndTime1",2,d,h)
    else
        local h = math.floor(SurplusTime/3600)
        local m = math.floor(SurplusTime%3600/60)
        if m < 10 then
            m = "0"..m
        end
        return GetMultiLang2("ml_OpenServiceActivitysWindow&&EndTime2",2,h,m)
    end
end
--写入本地磁盘
--type数据分类，key数据标示(会默认加上BRAVE_BATTLE .. uid .. zoneId,  无需再传), value数据
DISK_DATA_GAME_KEY		= "BRAVE_BATTLE"
function WriteDataToDisk( type, key, value )
	local fis 			= FileInputStream("../Documents/SaveData")
	local savaData  	= {}
	local savaDataJson  = {}
    if fis:available() ~= 0 then
    	savaDataJson 	= fis:readUTF8()
    	--XCLOG("WriteDataToDisk savaDataJson: " .. savaDataJson)
    	if savaDataJson ~= nil then
    		savaData 	= json4lua_decode(savaDataJson)
    	end
        if getPlatformToStr() == "Windows Phone 8" then
            fis:delete()
        end
    end
    if savaData[type] == nil then
    	savaData[type]  = {}
    end
    local DATA_KEY		= DiskDataKey(key)
    savaData[type][DATA_KEY] = value

    local systemFile	= FileOutputStream("../Documents/SaveData")
    systemFile:writeUTF8(json4lua_encode(savaData))
    --XCLOG("WriteDataToDisk savaDataJson new: " .. json4lua_encode(savaData))
    systemFile:outputstreamFlush()
    if getPlatformToStr() == "Windows Phone 8" then
        systemFile:delete()
    end
end

--读取磁盘数据
function ReadDataFromDisk(type, key)
    local channelID     = getConfig("channel")
	local fis 			= FileInputStream("../Documents/SaveData")
	local savaData  	= {}
	local savaDataJson  = {}
    if fis:available() ~= 0 then
    	savaDataJson 	= fis:readUTF8()
    	-- --XCLOG("ReadDataFromDisk savaDataJson: " .. savaDataJson)
    	if savaDataJson ~= nil then
    		savaData 	= json4lua_decode(savaDataJson)
    	end
        if getPlatformToStr() == "Windows Phone 8" then
            fis:delete()
        end
    end
    if key == nil or key == "" then
    	if savaData[type] ~= nil then
    		return savaData[type]
    	end
    	return {}
    end
    local DATA_KEY		= DiskDataKey(key)
    if savaData[type] == nil then
    	return nil
    elseif savaData[type][DATA_KEY] == nil then
    	return nil
    end
    return savaData[type][DATA_KEY]
end

function DiskDataKey( key )
	local userId 		= GetPlayerUID()
    local zoneId		= GetZoneId()
    local DATA_KEY		= DISK_DATA_GAME_KEY .. "_" .. userId .. "_" .. zoneId .. "_" .. key
    return DATA_KEY
end


--通过帮派经验 获取帮派等级和最大成员数
function GetAllianceLevelCapacityByXp( curXp )

    local xp = tonumber(curXp)

    local tmpData = nil
    local level = 0
    local capacity = 0
    local index = 1

    tmpData = GetDataCenterInfoTool("alliance_level", index)

    while (tmpData ~= nil) do
  
        --XCLOG("tmpData : " .. tostring(json4lua_encode(tmpData)))
        --XCLOG("xp : " .. tostring(xp))

        if (xp < tmpData.xp) then
            break
        else
            level = tmpData.level
            capacity = tmpData.memberNum
        end

        index = index + 1
        tmpData = GetDataCenterInfoTool("alliance_level", index)
    end

    return  level, capacity
end

--帮派图标
function GetAllianceIconByKey( iconKey )
	local iconUrl = "png/ui/alliance/allianceIcon/icon_" .. iconKey .. ".png"
	return iconUrl
end

--帮派条件
function GetAllianceCondition(id)

    local conditionData = GetDataCenterInfoTool("alliance_join_condition", id)
    local conditionType = conditionData.conditionType
    local conditionValue = conditionData.conditionValue

    local labelText = ""
        --XCLOG("GetAllianceCondition 1 ")
    if (conditionType == CONDITION_TYPE_LEVEL) then
        --XCLOG("GetAllianceCondition 2 ")
        labelText = GetMultiLang2("ml_AllianceCreateWindow&&needLevel", 1, conditionValue)
    elseif (conditionType == CONDITION_TYPE_VIP) then
        --XCLOG("GetAllianceCondition 3 ")
        labelText = GetMultiLang("ml_AllianceCreateWindow&&needVip") .. conditionValue
    elseif (conditionType == CONDITION_TYPE_NONE) then
        --XCLOG("GetAllianceCondition 4 ")
        labelText = GetMultiLang("ml_AllianceCreateWindow&&allHeroCanJoin")
    elseif (conditionType == CONDITION_TYPE_LOCKED) then
        --XCLOG("GetAllianceCondition 5 ")
        labelText = GetMultiLang("ml_AllianceCreateWindow&&allHeroCanNotJoin")
    end
    --XCLOG("GetAllianceCondition 6 ")

    return labelText
end

--帮派职位
function GetAlliancePostStr( post )
	local name = GetDataCenterInfoTool("alliance_post", post .. "&&name")
	return name
end

--数字转换为图片显示
function ChangeNumberToImage( container, value )
	local len 			= 0
	local url 			= ""
	local numWidth 		= 31
	local numHeight 	= 40
	local posX 			= 0
	local gap 			= 20
	container:deleteAllSubView()
	if value == nil then
		value 			= 0
	end
	value 				= math.floor(value)
	len 				= string.len(tostring(value))
	for i=1, len do
		local currValue = string.sub(tostring(value), i, i)
		url 			= "png/ui/numbers/fightingNum/" .. currValue .. ".png"
		local numImg 	= AddImageView( container, currValue, posX, 0, numWidth, numHeight, false, false, false, url)
		posX 			= posX + gap
	end
	container:setSize(posX - gap, numHeight)
end


-- 添加一个特效view
-- effectBaseView 父view
-- effectName 特效名称
-- tag 标签
-- loop 播放次数  默认重复播放
-- callBack 播放结束时 执行回调函数 默认空
-- saveFlag 是否保存父view 默认清空view
-- offX x偏移量 默认0
-- offy y偏移量 默认0
-- scaleNum 缩放 默认1
function AddEffectView(effectBaseView, effectName, tag, loop, callBack, saveFlag, offX, offY, scaleNum)
    if (saveFlag ~= true) then
        effectBaseView:deleteAllSubView()
    end

    local effectView = AddView(effectBaseView, tag, -320, -480, 640, 960, true, false)

    if (scaleNum == nil) then
        scaleNum = 1
    end
    effectView:setRenderScale(scaleNum)
    effectView:setRenderScaleAnchor(ANCHOR_CENTER)
    local tmpParticle = effectView:addControl( "ParticleView" );
    tmpParticle:setTag("ParticleView" .. tag)
    tmpParticle:setSize(effectView:getWidth(),effectView:getHeight())
    if (offX == nil) then
        offX = 0
    end
    if (offY == nil) then
        offY = 0
    end
    tmpParticle:setPosition(320 + offX, 480 + offY)
    tmpParticle:setParticleAciton( effectName )
    if (loop == nil) then
        loop = -1
    end
    tmpParticle:setParticleLoop(loop)
    tmpParticle:setHide(false)

    if (callBack ~= nil) then
        tmpParticle:setParticleCallbackWithUserData(callBack, 0)
    end

    return effectView, tmpParticle
end

function SubmitGameRoleInfo(type)
    --XCLOG("ok in SubmitGameRoleInfo ... " .. tostring(type))
    local ChannelID = getConfig("channel")
    local subChannelID = ""
    if subChannelID ~= nil then
        subChannelID = GetSubChannelID()
    end
    if ChannelID == CHANNEL_ANDROID_IPART_TW or ChannelID == CHANNEL_ANDROID_JODO_TW or IsInChinaJHHYPlatForm() or 
    	ChannelID == CHANNEL_ANDROID_SF_DM or ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_M50 or 
    	ChannelID == CHANNEL_ANDROID_CN_M50 or ChannelID == CHANNEL_IOS_CN_M50 or ChannelID == CHANNEL_IOS_MYANMAR or 
        ChannelID == CHANNEL_ANDROID_MYANMAR or ChannelID == CHANNEL_ANDROID_CN_JHDLD or ChannelID == CHANNEL_APPSTORE_CN_JHDLD or ChannelID == CHANNEL_ANDROID_CN_JHQYZ 
        or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ or ChannelID == CHANNEL_ANDROID_CN_JHQYZ_XQ or ChannelID == CHANNEL_APPSTORE_CN_JHRWX or ChannelID == CHANNEL_APPSTORE_CN_WLQXZ 
        or ChannelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF1 or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF2 or ChannelID == CHANNEL_APPSTORE_CN_MR1 
        or ChannelID == CHANNEL_APPSTORE_CN_MR2 or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF15 or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF16 or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF20 
        or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ_HF21 or ChannelID == CHANNEL_ANDROID_CN_BTJHQYZ or ChannelID == CHANNEL_APPSTORE_CN_BTJHQYZ or ChannelID == CHANNEL_ANDROID_CN_QINIANBT 
        or ChannelID == CHANNEL_APPSTORE_CN_QINIANBT 
        or subChannelID == CHANNEL_ANDROID_TW_JWDZS then
        local nameJson           = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&customName")
        local userName = nil
        if nameJson ~= nil then
        	userName           = json4lua_decode(nameJson)
        end
        if userName ~= "" and userName ~= nil then
            local levelJson      = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
            local userLevel      = tostring( json4lua_decode(levelJson) )
            local roleId         = tostring( GetPlayerUID() )
            local zoneId         = tostring( GetZoneId() )
            local zoneName       = ""
            local zoneNameJson   = DataCenterGetCustomData("zone_name")
            if zoneNameJson ~= nil then
                zoneName         = json4lua_decode(zoneNameJson)
            end
            local json = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&vipPoint")
            local vipPoint = json4lua_decode( json )
            local vipLevel = tostring(DataCenterVipExp2Level(vipPoint))
            local allianceName  = ""
            local allianceJson = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info" )
            if allianceJson==nil or allianceJson=="" then
                allianceName = tostring(0)
            else
                local allianceInfo = json4lua_decode( allianceJson )
                allianceName = allianceInfo.name
            end
            local coinjson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
            local coin = json4lua_decode( coinjson )
            local battlePointjson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&battlePoint")
            local battlePoint = json4lua_decode( battlePointjson )
            if type == nil then
                type = 0
            end
            --XCLOG("anysdk test SubmitGameRoleInfo type " .. type)
            if ChannelID == CHANNEL_IOS_EN_M50 or ChannelID == CHANNEL_ANDROID_EN_M50 or ChannelID == CHANNEL_IOS_CN_M50 or ChannelID == CHANNEL_ANDROID_CN_M50 then
            	if type == 3 then
            		RecordGameRoleInfo(roleId, userName, userLevel, zoneId, zoneName, type, vipLevel, allianceName,vipPoint,coin,battlePoint)
            	elseif type == 2 then
            		if PlatformM50UserLevelUp ~= nil then
            			PlatformM50UserLevelUp(userLevel, roleId, zoneId)
            		end
            	end
            elseif ChannelID == CHANNEL_ANDROID_CN_JHDLD or ChannelID == CHANNEL_APPSTORE_CN_JHDLD then
            	--type 0 充值 1 获取分区 2 升级  3 进入游戏 4 vip 变化  5 退出游戏 6 创建角色
            	--XCLOG("ChannelID == CHANNEL_ANDROID_CN_JHDLD :"..tostring(type))
            	local roleCTime = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&createTime")) 
				local roleLevelUpTime = math.modf(DataCenterGetServerTime()) 
            	RecordGameRoleInfo(roleId, userName, userLevel, zoneId, zoneName, type, vipLevel, allianceName, coin, roleCTime, roleLevelUpTime)
            elseif ChannelID == CHANNEL_ANDROID_CN_JHQYZ or ChannelID == CHANNEL_APPSTORE_CN_JHQYZ or ChannelID == CHANNEL_APPSTORE_CN_JHRWX or ChannelID == CHANNEL_APPSTORE_CN_WLQXZ 
            or ChannelID == CHANNEL_APPSTORE_CN_SFRZ_WLQZ or ChannelID == CHANNEL_ANDROID_CN_BTJHQYZ or ChannelID == CHANNEL_APPSTORE_CN_BTJHQYZ 
            or ChannelID == CHANNEL_ANDROID_CN_QINIANBT or ChannelID == CHANNEL_APPSTORE_CN_QINIANBT then
            	local roleCTime = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&createTime")) 
            	RecordGameRoleInfo(roleId, userName, userLevel, zoneId, zoneName, type, vipLevel, allianceName, coin, roleCTime, battlePoint)
  			elseif ChannelID == CHANNEL_ANDROID_CN_JHQYZ_XQ then
  				RecordGameRoleInfo(roleId, userName, userLevel, zoneId, zoneName, type)
            else
            	RecordGameRoleInfo(roleId, userName, userLevel, zoneId, zoneName, type, vipLevel, allianceName, vipPoint, coin, battlePoint)  
            end 
        end
    end  
end

function ChannelSYMLevelStatistics(statisticsType)
	local uid = tostring( GetPlayerUID() )
	local roleName = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&customName"))
	local roleLevel = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&level")) 
	local zoneId = tostring( GetZoneId() )
	local zoneName = ""
	local zoneNameJson   = DataCenterGetCustomData("zone_name")
    if zoneNameJson ~= nil then
        zoneName         = json4lua_decode(zoneNameJson)
    end

	local balance = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&coin")) 
	local vip = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&vipPoint"))
	local partyName  = ""
    local allianceJson = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info" )
    if allianceJson==nil or allianceJson=="" then
        partyName = "无帮派"
    else
        local allianceInfo = json4lua_decode(allianceJson)
        partyName = allianceInfo.name
    end
	local roleCTime = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&createTime")) 
	local roleLevelMTime = math.modf(DataCenterGetServerTime()) 
	PlatformSYMLevelUp(uid, roleName, roleLevel, zoneId, zoneName, balance, vip, partyName, roleCTime, roleLevelMTime, statisticsType)
end

function ChannelRDLevelStatistics(statisticsType)
	local uid = tostring( GetPlayerUID() )
	local roleName = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&customName"))
	local roleLevel = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&level")) 
	local zoneId = tostring( GetZoneId() )
	local zoneName = ""
	local zoneNameJson   = DataCenterGetCustomData("zone_name")
    if zoneNameJson ~= nil then
        zoneName         = json4lua_decode(zoneNameJson)
    end

	local balance = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&coin")) 
	local vip = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&vipPoint"))
	local partyName  = ""
    local allianceJson = DataCenterGetUserArchiveObjectString( "UserArchive&&alliance_info" )
    if allianceJson==nil or allianceJson=="" then
        partyName = "无帮派"
    else
        local allianceInfo = json4lua_decode(allianceJson)
        partyName = allianceInfo.name
    end
	local roleCTime = tostring(GetDataCenterInfoTool("UserArchive&&player_info&&createTime")) 
	local roleLevelMTime = math.modf(DataCenterGetServerTime())
	if PlatformRDRecordGameRoleInfo ~= nil then
		PlatformRDRecordGameRoleInfo(uid, roleName, roleLevel, zoneId, zoneName, balance, vip, partyName, roleCTime, roleLevelMTime, statisticsType)
	end
	if PlatformRDLevelUp ~= nil then
		PlatformRDLevelUp(uid, roleName, roleLevel, zoneId, zoneName, balance, vip, partyName, roleCTime, roleLevelMTime, statisticsType)
	end

end

-- 新浪创建角色统计
function SubmitSinaCreateRoleAnalytic( )
    -- SinaCreateRoleAnalytic()
end


--通过阵上位置获取武侠id
function SelfTeamPositionToHeroID( teamPosition )
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]
    return curTeam[tonumber(teamPosition)]
end

--通过武侠id获取阵上位置  不在阵上返回0
function SelfHeroIDToTeamPosition( heroID )
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    local curTeam = userFormation.data[userFormation.currId+1]
    local len = #curTeam
    for i=1, len do
        if (curTeam[i] == tonumber(heroID)) then
            return i
        end
    end

    return 0
end

--刷新所有英雄装备数据 存入DataCenter
function RefreshAllHeroEquipData(  )
	--XCLOG("OK IN RefreshAllHeroEquipData ")
    --所有英雄装备设置为空
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local cardAllKey = json4lua_decode(jsonStr)
    local len = #cardAllKey
    for i=1, len do
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. cardAllKey[i] .. "&&equipment", "[]")
    end

    --获得阵上装备
    local equipJsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment")

    if (equipJsonStr == nil) then
        return
    end
    local equipAllKey = json4lua_decode(equipJsonStr)
    local teamEquipsTab = {}
    local teamPosition = nil
    local len = #equipAllKey
    for i=1, len do
        teamPosition = GetDataCenterInfoTool("UserArchive&&user_equipment&&" .. equipAllKey[i], "ownerId")
        if (teamPosition ~= nil and teamPosition ~= 0) then

            if (teamEquipsTab[tostring(teamPosition)] == nil) then
                teamEquipsTab[tostring(teamPosition)] = {}
            end

            table.insert(teamEquipsTab[tostring(teamPosition)], tonumber(equipAllKey[i]))
        end
    end

    --XCLOG("teamEquipsTab :  ___ " .. tostring(json4lua_encode(teamEquipsTab)))

    --给阵上英雄穿装备
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    --XCLOG("OK SHOW userFormation @@$$%%" .. json4lua_encode(userFormation))
    local curTeam = userFormation.data[userFormation.currId+1]
    local len = #curTeam
    for i=1, len do
        if (teamEquipsTab[tostring(i)] ~= nil) then

            if (curTeam[i] ~= 0) then

                local tmpTargetCard = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i])
                tmpTargetCard.equipment = teamEquipsTab[tostring(i)]

                local equipJsonStr = json4lua_encode(teamEquipsTab[tostring(i)])
                DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. curTeam[i], json4lua_encode(tmpTargetCard))
            else

                --此位置已无武侠 放入背包
                local tmpEquip = teamEquipsTab[tostring(i)]
                len2 = #tmpEquip
                for j=1, len2 do
                    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment&&" .. tmpEquip[j] .. "&&ownerId", 0)
                end
            end
        end
    end
end



--刷新所有英雄宝物数据 存入DataCenter
function RefreshAllHeroTrumpData(  )

    --XCLOG("RefreshAllHeroTrumpData ___ 1  ")
    --所有英雄宝物设置为空
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local cardAllKey = json4lua_decode(jsonStr)
    local len = #cardAllKey
    for i=1, len do
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. cardAllKey[i] .. "&&equipment2", "[]")
    end

    --XCLOG("RefreshAllHeroTrumpData ___ 2  ")

    --获得阵上宝物
    local equip2JsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_equipment2")
    --XCLOG("RefreshAllHeroTrumpData ___ 3   equip2JsonStr:  " .. tostring(equip2JsonStr))
    if (equip2JsonStr == nil) then
        return
    end

    local equip2AllKey = json4lua_decode(equip2JsonStr)
    local teamEquip2Tab = {}
    local teamPosition = nil
    local pos = nil --穿戴位置
    local len = #equip2AllKey
    for i=1, len do
        teamPosition = GetDataCenterInfoTool("UserArchive&&user_equipment2&&" .. equip2AllKey[i], "ownerId")
        pos = GetDataCenterInfoTool("UserArchive&&user_equipment2&&" .. equip2AllKey[i], "pos")

        local tmpStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_equipment2&&" .. equip2AllKey[i])
        --XCLOG("宝物数据: " .. tostring(tmpStr))

        if (teamPosition ~= nil and teamPosition ~= 0) then
            if (teamEquip2Tab[tostring(teamPosition)] == nil) then
                teamEquip2Tab[tostring(teamPosition)] = {}
            end
            teamEquip2Tab[tostring(teamPosition)][tostring(pos)] = tonumber(equip2AllKey[i])
        end
    end

    --XCLOG("teamEquip2Tab : _____ " .. tostring(json4lua_encode(teamEquip2Tab)))

    --给阵上英雄穿宝物
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    --XCLOG("OK SHOW userFormation @@$$%%" .. json4lua_encode(userFormation))
    local curTeam = userFormation.data[userFormation.currId+1]
    local len = #curTeam
    for i=1, len do
        if (teamEquip2Tab[tostring(i)] ~= nil) then

            if (curTeam[i] ~= 0) then
                --生成user_card中的宝物数据格式
                local equipment2ID = nil
                local tmpTable = teamEquip2Tab[tostring(i)]
                local equipment2Table = {}
                local hole = GetHeroMaxTrumpHole(curTeam[i])
                for j=1, 3 do

                    equipment2ID = 0

                    if (j > hole) then
                        -- 放入背包中
                        if (tmpTable[tostring(j)] ~= nil) then
                            local tmpTrump = GetDataCenterInfoTool("UserArchive&&user_equipment2", tmpTable[tostring(j)])
                            tmpTrump.pos = 0
                            tmpTrump.ownerId = 0
                            local trumpStr = json4lua_encode(tmpTrump)
                            --XCLOG("背包  trumpStr : _____ " .. tostring(trumpStr))
                            DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. tmpTable[tostring(j)], trumpStr)
                        end
                    else

                        --穿到武侠身上
                        if (tmpTable[tostring(j)] ~= nil) then
                            local tmpTrump = GetDataCenterInfoTool("UserArchive&&user_equipment2", tmpTable[tostring(j)])
                            local trumpStr = json4lua_encode(tmpTrump)
                            --XCLOG("穿戴  trumpStr : _____ " .. tostring(trumpStr))
                            equipment2ID = tmpTable[tostring(j)]
                        end
                
                    end

                    table.insert(equipment2Table, equipment2ID)
                end

                local tmpTargetCard = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i])
                tmpTargetCard.equipment2 = equipment2Table

                local equip2JsonStr = json4lua_encode(equipment2Table)
                --XCLOG("equip2JsonStr : _____ " .. tostring(equip2JsonStr))
                DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. curTeam[i], json4lua_encode(tmpTargetCard))

            else

                 --此位置已无武侠 放入背包
                local tmpTable = teamEquip2Tab[tostring(i)]
                for tmpKey, value in pairs(tmpTable) do

                    --XCLOG(" tmpKey ::: __ " .. tostring(tmpKey))
                    --XCLOG(" tmpValue : __ " .. tostring(value))
                    DataCenterUpdateUserArchiveObject("UserArchive&&user_equipment2&&" .. value .. "&&ownerId", 0)
                end
     
            end
        end
    end

end

--刷新所有英雄灵兽数据 存入DataCenter
function RefreshAllHeroAnimalData()

    --XCLOG("RefreshAllHeroAnimalData ___ 1  ")
    --所有英雄宝物设置为空
    local jsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_card")
    local cardAllKey = json4lua_decode(jsonStr)
    local len = #cardAllKey
    for i=1, len do
        DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. cardAllKey[i] .. "&&lingshou", "[]")
    end

    --XCLOG("RefreshAllHeroAnimalData ___ 2  ")

    --获得阵上灵兽
    local animalJsonStr = DataCenterGetUserArchiveObjectMemberKeys("UserArchive&&user_lingshou")
    --XCLOG("RefreshAllHeroAnimalData ___ 3   animalJsonStr:  " .. tostring(animalJsonStr))
    if (animalJsonStr == nil) then
        return
    end

    local animalAllKey = json4lua_decode(animalJsonStr)
    local teamAnimalTab = {}
    local teamPosition = nil
    local len = #animalAllKey
    for i=1, len do
        teamPosition = GetDataCenterInfoTool("UserArchive&&user_lingshou&&" .. animalAllKey[i], "ownerId")

        local tmpStr = DataCenterGetUserArchiveObjectString("UserArchive&&user_lingshou&&" .. animalAllKey[i])
        --XCLOG("灵兽数据: " .. tostring(tmpStr))

        if (teamPosition ~= nil and teamPosition ~= 0) then
            if (teamAnimalTab[tostring(teamPosition)] == nil) then
                teamAnimalTab[tostring(teamPosition)] = 0
            end
            teamAnimalTab[tostring(teamPosition)] = tonumber(animalAllKey[i])
        end
    end

    --XCLOG("teamAnimalTab : _____ " .. tostring(json4lua_encode(teamAnimalTab)))

    --给阵上英雄穿灵兽
    local userFormation = GetDataCenterInfoTool("UserArchive&&user_formation")
    --XCLOG("OK SHOW userFormation @@$$%%" .. json4lua_encode(userFormation))
    local curTeam = userFormation.data[userFormation.currId+1]
    local len = #curTeam
    for i=1, len do
        if (teamAnimalTab[tostring(i)] ~= nil) then

            if (curTeam[i] ~= 0) then
                --生成user_card中的灵兽数据格式
                local animalID = teamAnimalTab[tostring(i)]
                local animalTable = {}
                --穿到武侠身上
                if (animalID ~= nil) then                   
                    table.insert(animalTable, animalID)                                    
                end
                local tmpTargetCard = GetDataCenterInfoTool("UserArchive&&user_card", curTeam[i])
                tmpTargetCard.lingshou = animalTable  
                --XCLOG("animalID : _____ " .. tostring(animalID))
                DataCenterUpdateUserArchiveObject("UserArchive&&user_card&&" .. curTeam[i], json4lua_encode(tmpTargetCard))

            else
                --此位置已无武侠 放入背包
                local animalID = teamAnimalTab[tostring(i)]
                DataCenterUpdateUserArchiveObject("UserArchive&&user_lingshou&&" .. animalID .. "&&ownerId", 0)
           end
        end
    end

end

--获得武侠最大宝物孔数（最多可带宝物数）
function GetHeroMaxTrumpHole( heroId )
    local cardId = GetDataCenterInfoTool("UserArchive&&user_card&&" .. heroId, "cardId")
    local starLevel = GetDataCenterInfoTool("card_base&&" .. cardId, "starLevel")

    local hole = starLevel
    if hole == nil then
        return 1
    end
    if (hole > 3) then
        hole = 3
    end

    return hole
end

-- 255以内的十进制转2位16进制字符串   255 -> FF
local DecToHexMap = {[0] = "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F"}
function DecToHexStr(s)
	return DecToHexMap[int(s / 16)] .. DecToHexMap[s % 16]
end

--战斗加速 后台开关
function GetBattleSpeedUpLevel()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&BattleSpeedUpLevel")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        return tonumber(switchlData.value) 
    end
    return 0
end

--灵兽功能 后台开关
function IsHideLingShou()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&LingShou")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--五行功能 后台开关
function IsHideFiveElements()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&FiveElements")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--根据渠道来判断是否隐藏帮派礼包功能（新马以后的隐藏帮派礼包功能）
function IsHideAllianceGift()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AllianceGit")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--切磋
function CanShowOfflinePVPButton()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&OfflinePVP")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--礼品码
-- function IsGiftCodeFunctionHide()
--     local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&GiftCodeHide")
--     if DataJson ~= nil then
--         local switchlData = json4lua_decode(DataJson)
--         if tonumber(switchlData.value) == 1 then
--             return true
--         end
--     end
--     return false
-- end

--根据渠道来判断是否有首胜奖励
function CanShowFirstWinRewards()
    -- local channelId = getChannel()
    -- --XCLOG("channelId...." .. channelId)
    -- if FirstWinOpenChannels[channelId] ~= nil and FirstWinOpenChannels[channelId] == true then
    --     return true
    -- end
    -- return false
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&FirstWin")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end


function IsShowFunctionThrowFlowerAndEgg()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&ThrowFlowerAndEgg")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--越南渠道将中文字符【】替换成英文字符[]
function CombinationStrByBracket( str )
    local channelId = getChannel()
    if IsYNPlatformChannel() then
        return "["..str.."]"
    else
        return "【"..str.."】"
    end 
end

--区分擂台功能是否启用
function RingFunctionEnable()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&RingFunction")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--区分跨服帮派战功能是否启用
function AllianceCrossServerCastlePKEnable()
    local dataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AllianceCrossServerCastlePK")
    if dataJson ~= nil then
        local switchlData = json4lua_decode(dataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--武侠觉醒功能
function CardAwakeEnable()
    local dataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&HeroAwaken")
    if dataJson ~= nil then
        local switchlData = json4lua_decode(dataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--区分帮派战功能是否启用
function AllianceBattleFunctionEnable()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AllianceBattle")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--AppStor审核
function GetIsForAppStoreReview()
    -- do return IsForAppStoreReview end
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&IsForAppStoreReview")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--区分跨服是否开启
function CrossServerBattleFunctionEnable()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&CrossServerPk")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--区分Google广告的测试模式是否开启
function GoogleAdsTestModeEnabled()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&GoogleAdsTestMode")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--区分武侠派遣是否开启
function HeroSendFunctionEnable()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&HeroSend")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

function GetUserFightingNum()
    local battlePoint = GetDataFromDataCenterByKey("UserArchive&&player_info&&battlePoint")
    --XCLOG( "GetUserFightingNum fighting num : " .. battlePoint )
    if battlePoint == nil then
        battlePoint = 0
    end
    return battlePoint
end

function GetM50SocialFunction()
    local socialFlagJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&ChannelM50SocialFunctionOpen")
    --XCLOG("GetM50SocialFunction socialFlagJson ..... " .. tostring(socialFlagJson))
    --XCLOG("GetM50SocialFunction getPlatform ..... " .. tostring(getPlatform()))
    if socialFlagJson ~= nil then
        local socialFlagData = json4lua_decode(socialFlagJson)
        if (tonumber(socialFlagData.value) == 1) then
            return true
        end
    end
    return false
end

function GiftCodeFunctionEnable()
    local giftCodeEnableJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&giftCodeFunctionEnable")
    --XCLOG("GiftCodeFunctionEnable giftCodeEnableJson ..... " .. tostring(giftCodeEnableJson))
    --XCLOG("GiftCodeFunctionEnable getPlatform ..... " .. tostring(getPlatform()))
    if giftCodeEnableJson ~= nil then
        local giftCodeEnable = json4lua_decode(giftCodeEnableJson)
        if ((tonumber(giftCodeEnable.value) == 1) and (getPlatform() ~= 4)) then
            return true
        end
    end
    return false
end

function BattleExitEnable()
    local json = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&BattleExitEnable")
    if json ~= nil then
        local data = json4lua_decode(json)
        if tonumber(data.value) == 1 then
            return true
        end
    end
    return false
end

--是否展示神兽新增十个被动技能
function IsShowPetPassiveSkillAddedPosition()
	local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&PetPassiveSkillAddPosition")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end 

--判断是否是国内平台
function IsInChinaPlatForm()
    --XCLOG( "Enter IsInChinaPlatForm " )
    local channelId = getChannel()
    
    if ChinaPlatformTable[channelId]==1 then
        --XCLOG( "Is In China ")
    end
    return ( ChinaPlatformTable[channelId]==1 )
end

--判断是否是佳和平台
function IsInChinaJHHYPlatForm()
    --XCLOG( "Enter IsInChinaPlatForm " )
    local channelId = getChannel()
    ----XCLOG( "Is In jhhy "  .. tostring(JHHYPlatformTable[channelId]))
    return ( JHHYPlatformTable[channelId]==1 )
end

--判断是否是新私服平台
function IsInSFPlatform()
    --XCLOG("ok in IsInSFPlatform")
    local channelId = getChannel()
    if SFPlatformTable[channelId] == 1 then
        --XCLOG("is in sf")
    end
    return (SFPlatformTable[channelId] == 1)
end

--判断是否是国内ios平台
function IsDTJHPlatformChannel()
	local channelId = getChannel()
	if channelId == CHANNEL_IOS_CN_DTJH then 
		return true
	end 
	return false
end 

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
    --XCLOG("ok in IsYN3PlatformChannel   channelId:" .. tostring(channelId))
    --XCLOG("ok in IsYN3PlatformChannel   YN3PlatformChannels[channelId]:" .. tostring(YN3PlatformChannels[channelId]))
    return (YN3PlatformChannels[channelId] == 1)
end

function IsYNMKHPlatformChannel()
    local channelId = getChannel()
    --XCLOG("ok in IsYNMKHPlatformChannel   channelId:" .. tostring(channelId))
    --XCLOG("ok in IsYNMKHPlatformChannel   YNMKHPlatformChannels[channelId]:" .. tostring(YNMKHPlatformChannels[channelId]))
    return (YNMKHPlatformChannels[channelId] == 1)
end

function IsYNMVHPlatformChannel()
 	local channelId = getChannel()
    return (YNMVHPlatformChannels[channelId] == 1)
end

function IsYNMKH4Platform()
    local subChannelID = GetSubChannelID()
   return (subChannelID == SUBCHANNEL_APP_MKH4) or (subChannelID == SUBCHANNEL_ANDROID_MKH4) 
end

function IsYNMKH4ENPlatform()
    local subChannelID = GetSubChannelID()
   return (subChannelID == SUBCHANNEL_APP_MKH4EN) or (subChannelID == SUBCHANNEL_ANDROID_MKH4EN) 
end

function IsYNPlatformChannel()
    --XCLOG("ok in IsYNPlatformChannel   IsYN1PlatformChannel:" .. tostring(IsYN1PlatformChannel()))
    --XCLOG("ok in IsYNPlatformChannel   IsYN2PlatformChannel:" .. tostring(IsYN2PlatformChannel()))
    --XCLOG("ok in IsYNPlatformChannel   IsYN3PlatformChannel:" .. tostring(IsYN3PlatformChannel()))
    return (IsYN1PlatformChannel() or IsYN2PlatformChannel() or IsYN3PlatformChannel())
end

--判断是否是缅甸平台
function IsMMPlatformChannel()
	local channelId = getChannel()
	if channelId == CHANNEL_IOS_MYANMAR or channelId == CHANNEL_ANDROID_MYANMAR then
		return true
	end
	return false
end

--判断是否隐藏卡牌描述诗句
function IsHideCardDesc()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&HideCardDes")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--区分比武战力高先出手功能
function GetAOASlotByBattlePoint()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AOASlotByBattlePoint")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--区分帮派战反作弊是否开始
function GetAllianceBattleAntiCheatChannels()
    local channelID = getChannel()
    if AllianceBattleAntiCheatChannels[channelID] ~= nil and AllianceBattleAntiCheatChannels[channelID] == true then
        return true
    end
    return false
end

--区分是否开启代理帮主
function GetAllianceProxyBangzhuChannels()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AllianceProxyBangzhu")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--区分是否开华山论剑的数据从后台读取
function GetHuaShanLunJianDataByServerChannels()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&HuaShanLunJianDataByServer")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end
--宝石开关 注：此处写反 true 关 false 开
function GetGemChannels()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&Gem")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 0 then
            return true
        end
    end
    return false
end

function GetDataCenterIsEncryption()
    local DataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&DataCenterEncryption")
    if DataJson ~= nil then
        local switchlData = json4lua_decode(DataJson)
        if tonumber(switchlData.value) == 1 then
            return true
        end
    end
    return false
end

--神兽，帮派副本
function IsHidePetFunction()
    local AllianceAnimalJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AllianceAnimal")
    if AllianceAnimalJson ~= nil then
        local AllianceAnimal = json4lua_decode(AllianceAnimalJson)
        if tonumber(AllianceAnimal.value) == 1 then
            return false
        end
    end
    return true
end

--是否展示账号激活功能
function IsShowAccountActivateFunction()
	local registerUserJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&activityRegisterUser")
	if registerUserJson ~= nil then
		local registerUser = json4lua_decode(registerUserJson)
        if tonumber(registerUser.value) == 1 then
            return true
        end
    end
    return false
end

--是否自动弹出账号激活功能
function IsAutoShowAccountActivateFunction()
	local autoShowRegisterUserJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AutoShowRegisterUser")
	if autoShowRegisterUserJson ~= nil then
		local registerUser = json4lua_decode(autoShowRegisterUserJson)
        if tonumber(registerUser.value) == 1 then
            return true
        end
    end
    return false
end

--是否开启大武侠内功功能
function IsOpenPracticeInternalFunction()
	local practiceInternalJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&PracticeInternal")
	if practiceInternalJson ~= nil then
		local practiceInternal = json4lua_decode(practiceInternalJson)
        if tonumber(practiceInternal.value) == 1 then
            return true
        end
    end
    return false
end

--是否开启正派大战邪派
function IsOpenJusticeFighting()
	local justiceFightJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&JusticeFinghting")
	if justiceFightJson ~= nil then
		local justiceFight = json4lua_decode(justiceFightJson)
        if tonumber(justiceFight.value) == 1 then
            return true
        end
    end
    return false
end

--是否开启BanPick在线战斗
function IsOpenBanPickPvp()
	local banPickPvpJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&BanPickPVP")
	if banPickPvpJson ~= nil then
		local banPickPvp = json4lua_decode(banPickPvpJson)
        if tonumber(banPickPvp.value) == 1 then
            return true
        end
    end
    return false
end

--是否在武林论剑配置的分区范围内
function ShouldEnableWulinlunjian(userZone)
    local configJson = DataCenterGetUserArchiveObjectString("UserArchive&&wulin_lunjian_config")
    if configJson ~= nil then
    local config = json4lua_decode(configJson)
        if config.startZone <= userZone and userZone <= config.endZone then
            return true
        end
    end
    return false
end

--武林论剑在线战斗赛事是否开启
function IsWulinlunjianSeasonEnabled()
    local eRoundBattleCount = 0
    local fRoundBattleCount = 0
    local configJson = DataCenterGetUserArchiveObjectString("UserArchive&&wulin_lunjian_config")
    if configJson ~= nil then
        local config = json4lua_decode(configJson)
        eRoundBattleCount = config.stage1Count
        fRoundBattleCount = config.stage2Count
    end
    return (eRoundBattleCount > 0 and fRoundBattleCount > 0)
end

--新月卡功能
function IsShowNewMonthCard()
	local monthCardJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&ShowNewMonthCard")
	if monthCardJson ~= nil then
		local monthCard = json4lua_decode(monthCardJson)
        if tonumber(monthCard.value) == 1 then
            return true
        end
    end
    return false
end

--世界杯活动开关
function IsShowWorldCupActivity()
	local worldCupActivityJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&worldCupActivity")
	if worldCupActivityJson ~= nil then
		local worldCupActivity = json4lua_decode(worldCupActivityJson)
        if tonumber(worldCupActivity.value) == 1 then
            return true
        end
    end
    return false
end

--mkh 自动显示年龄限制提示
function IsAutoShowAgeInfo()
	local ageInfoJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&IsAutoShowAgeInfo")
	if ageInfoJson ~= nil then
		local ageInfo = json4lua_decode(ageInfoJson)
        if tonumber(ageInfo.value) == 1 then
            return true
        end
    end
    return false
end

--是否使用苹果支付 不打开审核开关
function IsOpenAppstorePay()
	local openAppstoreJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&IsOpenAppstorePay")
	if openAppstoreJson ~= nil then
		local openAppstore = json4lua_decode(openAppstoreJson)
        if tonumber(openAppstore.value) == 1 then
            return true
        end
    end
    return false
end

--初始化成就数据
function SetupUserLevleAchieve(LevelAchieve, PowerAchieve, Leaderboards)
    --XCLOG("sdasdfasdfasdgfsaertasdgfasdga")
    local userjson = DataCenterGetUserArchiveObjectString("user_achievements")
    if userjson ~= nil then
        local userString = json4lua_decode( userjson )
        for k,v in pairs(userString) do
            userjson = DataCenterGetUserArchiveObjectString("user_achievements&&" .. k)
            --XCLOG("dddddddd..." .. userjson)
            local userStr = json4lua_decode(userjson)
            if userStr.achieveType == 1 then
                LevelAchieve[tonumber(userStr.achieveLevel)] = {}
                LevelAchieve[tonumber(userStr.achieveLevel)].value     = userStr.achieveValue
                LevelAchieve[tonumber(userStr.achieveLevel)].id = userStr.achieveId
            elseif userString.achieveType == 3 then
                PowerAchieve[tonumber(userStr.achieveLevel)] = {}
                PowerAchieve[tonumber(userStr.achieveLevel)].value = userStr.achieveValue
                PowerAchieve[tonumber(userStr.achieveLevel)].id = userStr.achieveId
            elseif userString.achieveType == 4 then
                Leaderboards[tonumber(userStr.achieveLevel)] = {}
                Leaderboards[tonumber(userStr.achieveLevel)].id = userStr.achieveId
            end
        end       
    end
end

function SetupUserChapterAchieve(ChapterAchieve)
    local userjson = DataCenterGetUserArchiveObjectString("user_achievements")
    if userjson ~= nil then
        local userString = json4lua_decode( userjson )
        for k,v in pairs(userString) do
            userjson = DataCenterGetUserArchiveObjectString("user_achievements&&" .. k)
            --XCLOG("dddddddd..." .. userjson)
            local userStr = json4lua_decode(userjson)
            if userStr.achieveType == 2 then
                ChapterAchieve[tonumber(userStr.achieveLevel)] = {}
                ChapterAchieve[tonumber(userStr.achieveLevel)].value = userStr.achieveValue
                ChapterAchieve[tonumber(userStr.achieveLevel)].id = userStr.achieveId
            end
        end
    end
end

function GetPreciseDecimal(nNum, n)
    if type(nNum) ~= "number" then
        return nNum;
    end
    n = n or 0;
    nNum = math.floor((nNum * math.pow(10, n + 1) + 5) / 10) /  math.pow(10, n)
    return nNum;
end

function ReachTargetUserLevel(LevelAchieve,Leaderboards)
    --XCLOG("ok in ReachTargetUserLevel")
    local UserLevel = GetDataFromDataCenterByKey("UserArchive&&player_info&&level") 
    if UserLevel == nil then
        UserLevel = 0
    end
    --XCLOG("ok in ReachTargetUserLevel:" .. UserLevel)
    if Leaderboards[1] ~= nil then
        UpdateLeaderboards(UserLevel,Leaderboards[1].id)
    end
    local number = #LevelAchieve
    local index = number
    for i=1,number do
        local value = LevelAchieve[index].value
        if tonumber(UserLevel) >= tonumber(value) then
            --XCLOG("LevelAchieve[i].id" .. LevelAchieve[index].id)
            ReachNewTargetAchievements(LevelAchieve[index].id)
            return
        end
        index = number - i
    end
end


function ReachTargetUserPower(PowerAchieve,Leaderboards)
    --XCLOG("ok in ReachTargetUserPower")
    local battlePoint = GetDataFromDataCenterByKey("UserArchive&&player_info&&battlePoint")
    if battlePoint == nil then
        battlePoint = 0
    end
    --XCLOG("ok in ReachTargetUserPower:" .. battlePoint)
    if Leaderboards[2] ~= nil then
        UpdateLeaderboards(UserLevel,Leaderboards[2].id)
    end
    local number = #PowerAchieve
    local index = number
    for i=1,number do
        local value = PowerAchieve[index].value
        if tonumber(battlePoint) >= tonumber(value) then
            --XCLOG("PowerAchieve[i].id" .. PowerAchieve[index].id)
            ReachNewTargetAchievements(PowerAchieve[index].id)
            return
        end
        index = number - i
    end
end

function ReachTargetUserChapter(ChapterAchieve, Number)
    --XCLOG("ok in ReachTargetUserChapter")
    local newNumber = tonumber(Number)
    local chapterNumber = newNumber - 1
    if chapterNumber == nil then
        chapterNumber = 0
    end
    --XCLOG("ok in ReachTargetUserChapter:" .. chapterNumber)
    local number = #ChapterAchieve
    local index = number
    for i=1,number do
        local value = ChapterAchieve[index].value
        --XCLOG("value..value.." .. value)
        if tonumber(chapterNumber) >= tonumber(value) then
            --XCLOG("ChapterAchieve[i].id" .. ChapterAchieve[index].id)
            ReachNewTargetAchievements(ChapterAchieve[index].id)
            return
        end
        index = number - i
    end
end
-- ************************************************************************************************************************************
--              分包控制 专用代码段   - Begin
-- ************************************************************************************************************************************


kResourceAddonTypeRole              = 1
kResourceAddonTypeChapter           = 2
kResourceAddonTypeUI                = 3
kResourceAddonTypeRoleFailed        = 101       -- 下载人物资源包校验失败
kResourceAddonTypeChapterFailed     = 102       -- 下载章节包校验失败
kResourceAddonTypeUIFailed          = 103       -- 下载UI包校验失败

-- ****************************      ！！！！！  Private 私有API 不允许直接调用   ！！！！！   公有开放部分见下文   **************************************

____ResAddonRequestKey = {}
____ResAddonRequestKey[kResourceAddonTypeRole] = "roleAddon"
____ResAddonRequestKey[kResourceAddonTypeChapter] = "chapterAddon"
____ResAddonRequestKey[kResourceAddonTypeUI] = "UIAddon"

____RoleAddonUrl = nil
____ChapterAddonUrl = nil
____UIAddonUrl = nil

____SetupUserAddonPreferenceCallBackFunc = nil

-- 分包模式时，资源id替换
RoleResIDFilterExcludeList = {}
RoleResIDFilterExcludeList["xinrenwoxing5"] = true
RoleResIDFilterExcludeList["dongfangbubai5"] = true
RoleResIDFilterExcludeList["linghuchong5"] = true
RoleResIDFilterExcludeList["renyingying5"] = true
RoleResIDFilterExcludeList["guojing5"] = true
RoleResIDFilterExcludeList["yangguo5"] = true
RoleResIDFilterExcludeList["xiaolongnv5"] = true
RoleResIDFilterExcludeList["qingyifuwang5"] = true
RoleResIDFilterExcludeList["miaorenfeng5"] = true
RoleResIDFilterExcludeList["liangyeye"] = true
RoleResIDFilterExcludeList["qiannainai"] = true
RoleResIDFilterExcludeList["xiaoqilinyi"] = true
RoleResIDFilterExcludeList["xiaoqiliner"] = true
RoleResIDFilterExcludeList["xiaoqilinsan"] = true
RoleResIDFilterExcludeList["xiaoqilinsi"] = true
RoleResIDFilterExcludeList["xiaoqilinwu"] = true

RoleResIDFilterTable={}

function AddErtraRoleResIDFilter()
    local channelId = getChannel()
    if IsYN2PlatformChannel() then
        RoleResIDFilterExcludeList["hongbangzhu5"] = true
        RoleResIDFilterExcludeList["ouyangfeng5"] = true
        RoleResIDFilterExcludeList["huangrong5"] = true
    elseif IsYN3PlatformChannel() then
		RoleResIDFilterExcludeList = {}
		RoleResIDFilterExcludeList["wangchaomahan5"] = true
		RoleResIDFilterExcludeList["zhanglongzhaohu5"] = true
		RoleResIDFilterExcludeList["baozheng4"] = true
		RoleResIDFilterExcludeList["yuebuqun5"] = true
		RoleResIDFilterExcludeList["fengzushi5"] = true
		RoleResIDFilterExcludeList["dugujianshen5"] = true
		RoleResIDFilterExcludeList["hongjitong5"] = true
		RoleResIDFilterExcludeList["zhanzhao5"] = true
		RoleResIDFilterExcludeList["liangyeye"] = true
		RoleResIDFilterExcludeList["qiannainai"] = true
		RoleResIDFilterExcludeList["xiaoqilinyi"] = true
		RoleResIDFilterExcludeList["xiaoqiliner"] = true
		RoleResIDFilterExcludeList["xiaoqilinsan"] = true
		RoleResIDFilterExcludeList["xiaoqilinsi"] = true
		RoleResIDFilterExcludeList["xiaoqilinwu"] = true
	elseif IsYNMKHPlatformChannel() then
		RoleResIDFilterExcludeList = {}
		RoleResIDFilterExcludeList["wangchaomahan5"] = true
		RoleResIDFilterExcludeList["zhanglongzhaohu5"] = true
		RoleResIDFilterExcludeList["baozheng4"] = true
		RoleResIDFilterExcludeList["yuebuqun5"] = true
		RoleResIDFilterExcludeList["fengzushi5"] = true
		RoleResIDFilterExcludeList["dugujianshen5"] = true
		RoleResIDFilterExcludeList["hongjitong5"] = true
		RoleResIDFilterExcludeList["zhanzhao5"] = true
		RoleResIDFilterExcludeList["liangyeye"] = true
		RoleResIDFilterExcludeList["qiannainai"] = true
		RoleResIDFilterExcludeList["xiaoqilinyi"] = true
		RoleResIDFilterExcludeList["xiaoqiliner"] = true
		RoleResIDFilterExcludeList["xiaoqilinsan"] = true
		RoleResIDFilterExcludeList["xiaoqilinsi"] = true
		RoleResIDFilterExcludeList["xiaoqilinwu"] = true
		RoleResIDFilterExcludeList["huawuque5"] = true
		RoleResIDFilterExcludeList["xiaoyuer5"] = true
		RoleResIDFilterExcludeList["linghuchong4"] = true
		RoleResIDFilterExcludeList["fudongtianwan5"] = true
		RoleResIDFilterExcludeList["fengzushi5"] = true
		RoleResIDFilterExcludeList["luolongjun5"] = true
		RoleResIDFilterExcludeList["yuji5"] = true
    end
end

-- 查询是否启用了分包模式
function __IsAssetsCompactModeEnabled()
    local switchlDataJson = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AssetsCompactMode")    
    --XCLOG("__IsAssetsCompactModeEnabled AssetsCompactMode  ..... " .. tostring(switchlDataJson))

    if GetSubChannelID ~= nil and  GetSubChannelID() == "appstoremkh3" then
        local switchlDataJson_iOS = DataCenterGetUserArchiveObjectString("UserArchive&&switchl_config&&AssetsCompactMode_iOS")
        if switchlDataJson_iOS ~= nil then
            switchlDataJson = switchlDataJson_iOS
        end
        --XCLOG("__IsAssetsCompactModeEnabled Overrided by AssetsCompactMode_iOS  ..... " .. tostring(switchlDataJson))
    end

    if switchlDataJson ~= nil then
        local switchlData = json4lua_decode(switchlDataJson)
        if switchlData.value == "1" then
            return true
        else
            return false
        end
    end
    return true
end

-- Role     [ ["http://xxxxxxxx/RoleAddon_1.2.0_1000.zip", "RoleAddon_1.2.0_1000"], ["http://xxxxxxxx/RoleAddon_1.2.1_1000.zip", "RoleAddon_1.2.1_1000"], ["http://xxxxxxxx/RoleAddon_1.2.2_1000.zip", "RoleAddon_1.2.2_1000"] ]
-- Chapter  [ ["http://xxxxxxxx/ChapterAddon_1.2.0_1000.zip", "ChapterAddon_1.2.0_1000"], ["http://xxxxxxxx/ChapterAddon_1.2.1_1000.zip", "ChapterAddon_1.2.1_1000"], ["http://xxxxxxxx/ChapterAddon_1.2.2_1000.zip", "ChapterAddon_1.2.2_1000"] ]
-- UI       [ ["http://xxxxxxxx/UIAddon_1.2.0_1000.zip", "UIAddon_1.2.0_1000"], ["http://xxxxxxxx/UIAddon_1.2.1_1000.zip", "UIAddon_1.2.1_1000"], ["http://xxxxxxxx/UIAddon_1.2.2_1000.zip", "UIAddon_1.2.2_1000"] ]
function __GetResourceAddonUrl(type)
    --XCLOG("OK IN __GetResourceAddonUrl type:" .. type)
    if type == kResourceAddonTypeRole then
        ____RoleAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    elseif type == kResourceAddonTypeChapter then
        ____ChapterAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    elseif type == kResourceAddonTypeUI then
        ____UIAddonUrl = json4lua_decode(DataCenterGetResAddonUrl(type))

    end
end

function __SetupUserAddonPreferenceCallBackFuncAgent(event, is)
    --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent..")
    local ec, ud, str
    if is:available() then
        ec = is:readInt()
        ud = is:readInt()
        str = is:readUTF8()
        --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent ... UD:" .. ud .. " STR:" .. str .. " ec:" .. ec)
    end
    
    if (ec == 0) then
        --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent")
        local t = json4lua_decode(str)
        if t ~= nil then
            if t.roleAddon ~= nil then
                --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent roleAddon:" .. json4lua_encode(t.roleAddon))
                DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&roleAddon", json4lua_encode(t.roleAddon))
            end
            if t.chapterAddon ~= nil then
                --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent chapterAddon:" .. json4lua_encode(t.chapterAddon))
                DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&chapterAddon", json4lua_encode(t.chapterAddon))
            end
            if t.UIAddon ~= nil then
                --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent UIAddon:" .. json4lua_encode(t.UIAddon))
                DataCenterUpdateUserArchiveObject("UserArchive&&user_preference&&UIAddon", json4lua_encode(t.UIAddon))
            end
            if ____SetupUserAddonPreferenceCallBackFunc ~= nil then
                ____SetupUserAddonPreferenceCallBackFunc(true)
            end
        else
            --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent false 1")
            if ____SetupUserAddonPreferenceCallBackFunc ~= nil then
                ____SetupUserAddonPreferenceCallBackFunc(false)
            end
        end
    else
        --XCLOG("OK IN __SetupUserAddonPreferenceCallBackFuncAgent false 2")
        if ____SetupUserAddonPreferenceCallBackFunc ~= nil then
            ____SetupUserAddonPreferenceCallBackFunc(false)
        end
    end
end

-- 分包模式下 把高星级资源id转化为低星级的资源id
function RoleResIDFilter(o)
    AddErtraRoleResIDFilter()
    --XCLOG("RoleResIDFilter ---- 1"..tostring(o).."]")
    if __IsAssetsCompactModeEnabled() == false then
        --XCLOG("RoleResIDFilter ---- 111")
        return o
    else
    	--XCLOG("RoleResIDFilter ---- 112")
        if RoleResIDFilterExcludeList[o] == true then
            --XCLOG("RoleResIDFilter ---- 113")
            return o
        else
            if DataCenterGetResAddonDownloadState(kResourceAddonTypeRole) == true then
            	--XCLOG("RoleResIDFilter ---- 5")
                return o
            else
                local to = string.sub(o, 1, -2)
                --XCLOG("RoleResIDFilter ---- 11111 [" .. tostring(to) .. "]")
                local oo = to .. "1"
                if GetDataFromDataCenterByKey("role_res_table&&" .. oo) ~= nil then
                    --XCLOG("RoleResIDFilter ---- 222 " .. oo)
                    return oo
                end
                oo = to .. "2"
                if GetDataFromDataCenterByKey("role_res_table&&" .. oo) ~= nil then
                    --XCLOG("RoleResIDFilter ---- 333 " .. oo)
                    return oo
                end
                oo = to .. "3"
                if GetDataFromDataCenterByKey("role_res_table&&" .. oo) ~= nil then
                    --XCLOG("RoleResIDFilter ---- 444 " .. oo)
                    return oo
                end
            end
        end
    end
    --XCLOG("RoleResIDFilter ---- end")
    return ""
end

-- AddonType:kResourceAddonTypeRole/kResourceAddonTypeChapter/kResourceAddonTypeUI
function __GetResourceAddonDownloadedFlagFromDataCenter(AddonType)
    return DataCenterGetResAddonDownloadState(AddonType)
end


-- *****************************************************************************************************************
-- *****************************************************************************************************************
-- *****************************************************************************************************************
-- *****************************************************************************************************************
-- *********************************************** Public  分包开放API **********************************************
-- *****************************************************************************************************************
-- *****************************************************************************************************************
-- *****************************************************************************************************************
-- *****************************************************************************************************************

-- 检查是否已经下载过资源包
-- ResType: kResourceAddonTypeRole/kResourceAddonTypeChapter/kResourceAddonTypeUI
function StartResourceAddonCheck(ResType)
    --XCLOG("ok in StartResourceAddonCheck .. ResType:" .. ResType)
    if __IsAssetsCompactModeEnabled() == false then
        --XCLOG("ok in StartResourceAddonCheck .. __IsAssetsCompactModeEnabled == false")
        return true
    else
        local r = __GetResourceAddonDownloadedFlagFromDataCenter(ResType)
        --XCLOG("ok in StartResourceAddonCheck .. __IsAssetsCompactModeEnabled == true  r:" .. (r and "true" or "false"))
        return r
    end
end

-- 检查此帐号是否已经进行过下载操作（后台记录）
-- ResType: kResourceAddonTypeRole/kResourceAddonTypeChapter/kResourceAddonTypeUI
function CheckResourceAddonJobState(ResType)
    --XCLOG("ok in CheckResourceAddonJobState .. ResType:" .. ResType)
    local k = ____ResAddonRequestKey[ResType]
    if k == nil then
        --XCLOG("ok in CheckResourceAddonJobState .. k = nil")
        return true
    end
    local r = GetDataFromDataCenterByKey("UserArchive&&user_preference&&" .. k)
    --XCLOG("ok in CheckResourceAddonJobState .. r = " .. tostring(r))
    if r == 1 then
        return true
    else
        return false
    end
end

-- 告知后台要进行某类下载操作
-- ResType: kResourceAddonTypeRole/kResourceAddonTypeChapter/kResourceAddonTypeUI
-- CallBackFunc ProtoType: function CallBackFunctionName(boolflag) boolflag == true 表示接口返回成功，false表示发送失败
function SetupUserAddonPreference(ResType, CallBackFunc)
    --XCLOG("ok in SetupUserAddonPreference .. ResType = " .. ResType)
    if CallBackFunc == nil then
        --XCLOG("ok in SetupUserAddonPreference .. CallBackFunc = nil")
        return
    end
    ____SetupUserAddonPreferenceCallBackFunc = CallBackFunc
    local k = ____ResAddonRequestKey[ResType]
    --XCLOG("ok in SetupUserAddonPreference .. k = " .. k)
    if k == nil then
        return
    end
    local rs = ""
    if ResType == kResourceAddonTypeRole then
        rs = "[\"User.setAddonFlag\",[[\"roleAddon\", \"chapterAddon\", \"UIAddon\"]]]"
    else
        rs = "[\"User.setAddonFlag\",[[" .. "\"" .. k  .. "\"" .. "]]]"
    end
    sendBackEndRequest(thisGroup, rs, "__SetupUserAddonPreferenceCallBackFuncAgent", 0, true, false)
end

-- 进行资源包的下载
-- RoleSW, ChapterSW, UISW: true/false
-- function DownloadResourceAddon(RoleSW, ChapterSW, UISW) 
--     --XCLOG("ok in DownloadResourceAddon .. RoleSW = " .. (RoleSW and "true" or "false") .. " ChapterSW:" .. (ChapterSW and "true" or "false") .. " UISW" .. (UISW and "true" or "false"))
--     local roleJobNum = 0
--     local chapterJobNum = 0
--     local uiJobNum = 0
--     local urljson = DataCenterGetResAddonUrl(0)
--     if urljson == nil or urljson == "" then
--         return
--     end
--     local url = json4lua_decode(urljson)
--     if url == nil then
--         return
--     end
--     -- --XCLOG("ok in DownloadResourceAddon .. url = "  .. url)
--     if RoleSW == true then
--         __GetResourceAddonUrl(kResourceAddonTypeRole)
--         roleJobNum = #(____RoleAddonUrl)
--     end
--     if ChapterSW == true then
--         __GetResourceAddonUrl(kResourceAddonTypeChapter)
--         chapterJobNum = #(____ChapterAddonUrl)
--     end
--     if UISW == true then
--         __GetResourceAddonUrl(kResourceAddonTypeUI)
--         uiJobNum = #(____UIAddonUrl)
--     end
--     local totalJobNum   = 0
--     local actualRoleJobNum    = 0
--     local actualChapterJobNum = 0
--     local actualUIJobNum      = 0
--     --XCLOG("ok in DownloadResourceAddon .. roleJobNum = "  .. roleJobNum .. " chapterJobNum:" .. chapterJobNum .. " uiJobNum:" .. uiJobNum)

--     local bos = ByteArrayOutputStream()
--     bos:writeUTF8(thisGroup:getID())
--     local JobCounter = 1
--     local Jobs = {}
--     local Flags = {}
--     for i = 1, roleJobNum do
--         if ____RoleAddonUrl[i] ~= nil and ____RoleAddonUrl[i][1] ~= nil and ____RoleAddonUrl[i][2] ~= nil then
--             if fileIsExistInDocumentsPath("data/" .. tostring(____RoleAddonUrl[i][2])) == false then
--                 --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____RoleAddonUrl[i][1]) 
--                 Jobs[JobCounter] = url .. ____RoleAddonUrl[i][1]
--                 Flags[JobCounter] = ____RoleAddonUrl[i][2]
--                 JobCounter = JobCounter + 1
--                 totalJobNum = totalJobNum + 1
--                 actualRoleJobNum = actualRoleJobNum + 1
--             end
--         end
--     end
--     for i = 1, chapterJobNum do
--         if ____ChapterAddonUrl[i] ~= nil and ____ChapterAddonUrl[i][1] ~= nil and ____ChapterAddonUrl[i][2] ~= nil then
--             if fileIsExistInDocumentsPath("data/" .. tostring(____ChapterAddonUrl[i][2])) == false then 
--                 --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____ChapterAddonUrl[i][1]) 
--                 Jobs[JobCounter] = url .. ____ChapterAddonUrl[i][1]
--                 Flags[JobCounter] = ____ChapterAddonUrl[i][2]
--                 JobCounter = JobCounter + 1
--                 totalJobNum = totalJobNum + 1
--                 actualChapterJobNum = actualChapterJobNum + 1
--             end
--         end
--     end
--     for i = 1, uiJobNum do
--         if ____UIAddonUrl[i] ~= nil and ____UIAddonUrl[i][1] ~= nil and ____UIAddonUrl[i][2] ~= nil then
--             if fileIsExistInDocumentsPath("data/" .. tostring(____UIAddonUrl[i][2])) == false then 
--                 --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____UIAddonUrl[i][1]) 
--                 Jobs[JobCounter] = url .. ____UIAddonUrl[i][1]
--                 Flags[JobCounter] = ____UIAddonUrl[i][2]
--                 JobCounter = JobCounter + 1
--                 totalJobNum = totalJobNum + 1
--                 actualUIJobNum = actualUIJobNum + 1
--             end
--         end
--     end


--     --XCLOG("ok in DownloadResourceAddon .. DataCenterGetResUpdateTableString:" .. DataCenterGetResUpdateTableString()) 
--     local ResUpdateTable = json4lua_decode(DataCenterGetResUpdateTableString())
--     if ResUpdateTable ~= nil then
--         local ResUpdateURL = ResUpdateTable[1]
--         local ResUpdateItemTable = ResUpdateTable[2]
--         if ResUpdateURL ~= nil and ResUpdateURL ~= "" and ResUpdateItemTable ~= nil then
--             local ChannelID = getChannel()
--             local ResUpdateItemTableLen = #(ResUpdateItemTable)
--             local UpdateItem = nil
--             local UpdateItemFlag = 0
--             for i = 1, ResUpdateItemTableLen do
--                 UpdateItem = ResUpdateItemTable[i]
--                 if UpdateItem ~= nil and UpdateItem[1] ~= nil and UpdateItem[2] ~= nil and UpdateItem[3] ~= nil then
--                     UpdateItemFlag = 0
--                     if RoleSW == true and actualRoleJobNum > 0 and UpdateItem[3][1] == 1 then
--                         UpdateItemFlag = UpdateItemFlag + 1
--                     end
--                     if ChapterSW == true and actualChapterJobNum > 0 and UpdateItem[3][2] == 1 then
--                         UpdateItemFlag = UpdateItemFlag + 1
--                     end
--                     if UISW == true and actualUIJobNum > 0 and UpdateItem[3][3] == 1 then
--                         UpdateItemFlag = UpdateItemFlag + 1
--                     end
--                     if UpdateItemFlag > 0 then
--                         local iurl = ResUpdateURL .. "/common/patch_" .. tostring(UpdateItem[1]) .. "." .. ZipPackExtName
--                         --XCLOG("ok in DownloadResourceAddon .. Additional job download:" .. iurl)
--                         Jobs[JobCounter] = iurl
--                         Flags[JobCounter] = ""
--                         JobCounter = JobCounter + 1
--                         totalJobNum = totalJobNum + 1
--                     end
--                 end
--             end
--         end
--     end

--     bos:writeInt(totalJobNum)
--     for i = 1, JobCounter - 1 do
--         bos:writeUTF8(Jobs[i])
--         bos:writeUTF8(Flags[i])
--         bos:writeInt(1)
--     end
--     local bis = OutputStreamToInputStream(bos)
--     sendEvent(EVENT_RESOURCE_DOWNLOAD_START, bis, "ResourceDownload")
-- end

function DownloadResourceAddon(RoleSW, ChapterSW, UISW) 
    --XCLOG("ok in DownloadResourceAddon .. RoleSW = " .. (RoleSW and "true" or "false") .. " ChapterSW:" .. (ChapterSW and "true" or "false") .. " UISW" .. (UISW and "true" or "false"))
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
    -- --XCLOG("ok in DownloadResourceAddon .. url = "  .. url)
    if RoleSW == true then
        __GetResourceAddonUrl(kResourceAddonTypeRole)
        roleJobNum = #(____RoleAddonUrl)
    end
    if ChapterSW == true then
        __GetResourceAddonUrl(kResourceAddonTypeChapter)
        chapterJobNum = #(____ChapterAddonUrl)
    end
    if UISW == true then
        __GetResourceAddonUrl(kResourceAddonTypeUI)
        uiJobNum = #(____UIAddonUrl)
    end
    local totalJobNum   = 0
    local actualRoleJobNum    = 0
    local actualChapterJobNum = 0
    local actualUIJobNum      = 0
    --XCLOG("ok in DownloadResourceAddon .. roleJobNum = "  .. roleJobNum .. " chapterJobNum:" .. chapterJobNum .. " uiJobNum:" .. uiJobNum)

    local bos = ByteArrayOutputStream()
    bos:writeUTF8(thisGroup:getID())
    local JobCounter = 1
    local Jobs = {}
    local Flags = {}
    for i = 1, roleJobNum do
        if ____RoleAddonUrl[i] ~= nil and ____RoleAddonUrl[i][1] ~= nil and ____RoleAddonUrl[i][2] ~= nil then
            local need_to_download = true
            if ____RoleAddonUrl[i][4] ~= nil and ____RoleAddonUrl[i][4] ~= 1 then
                need_to_download = false
            end
            if need_to_download == true then
                if fileIsExistInDocumentsPath("data/" .. tostring(____RoleAddonUrl[i][2])) == false then
                    --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____RoleAddonUrl[i][1]) 
                    Jobs[JobCounter] = url .. ____RoleAddonUrl[i][1]
                    Flags[JobCounter] = ____RoleAddonUrl[i][2]
                    JobCounter = JobCounter + 1
                    totalJobNum = totalJobNum + 1
                    actualRoleJobNum = actualRoleJobNum + 1
                end
            else
                deleteFileFromDownloadDir(pathToFileName(____RoleAddonUrl[i][1]))
            end
        end
    end
    for i = 1, chapterJobNum do
        if ____ChapterAddonUrl[i] ~= nil and ____ChapterAddonUrl[i][1] ~= nil and ____ChapterAddonUrl[i][2] ~= nil then
            local need_to_download = true
            if ____ChapterAddonUrl[i][4] ~= nil and ____ChapterAddonUrl[i][4] ~= 1 then
                need_to_download = false
            end
            if need_to_download == true then
                if fileIsExistInDocumentsPath("data/" .. tostring(____ChapterAddonUrl[i][2])) == false then 
                    --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____ChapterAddonUrl[i][1]) 
                    Jobs[JobCounter] = url .. ____ChapterAddonUrl[i][1]
                    Flags[JobCounter] = ____ChapterAddonUrl[i][2]
                    JobCounter = JobCounter + 1
                    totalJobNum = totalJobNum + 1
                    actualChapterJobNum = actualChapterJobNum + 1
                end
            else
                deleteFileFromDownloadDir(pathToFileName(____ChapterAddonUrl[i][1]))
            end   
        end
    end
    for i = 1, uiJobNum do
        if ____UIAddonUrl[i] ~= nil and ____UIAddonUrl[i][1] ~= nil and ____UIAddonUrl[i][2] ~= nil then
            local need_to_download = true
            if ____UIAddonUrl[i][4] ~= nil and ____UIAddonUrl[i][4] ~= 1 then
                need_to_download = false
            end
            if need_to_download == true then
                if fileIsExistInDocumentsPath("data/" .. tostring(____UIAddonUrl[i][2])) == false then 
                    --XCLOG("ok in DownloadResourceAddon .. download:" .. url .. ____UIAddonUrl[i][1]) 
                    Jobs[JobCounter] = url .. ____UIAddonUrl[i][1]
                    Flags[JobCounter] = ____UIAddonUrl[i][2]
                    JobCounter = JobCounter + 1
                    totalJobNum = totalJobNum + 1
                    actualUIJobNum = actualUIJobNum + 1
                end
            else
                deleteFileFromDownloadDir(pathToFileName(____UIAddonUrl[i][1]))
            end   
        end
    end


    --XCLOG("ok in DownloadResourceAddon .. DataCenterGetResUpdateTableString:" .. DataCenterGetResUpdateTableString()) 
    local ResUpdateTable = json4lua_decode(DataCenterGetResUpdateTableString())
    if ResUpdateTable ~= nil then
        local ResUpdateURL = ResUpdateTable[1]
        local ResUpdateItemTable = ResUpdateTable[2]
        if ResUpdateURL ~= nil and ResUpdateURL ~= "" and ResUpdateItemTable ~= nil then
            local ChannelID = getChannel()
            local ResUpdateItemTableLen = #(ResUpdateItemTable)
            local UpdateItem = nil
            local UpdateItemFlag = 0
            local ClientBuiltInResourceVersion = tonumber(DataCenterGetClientResourceVersion())
            for i = 1, ResUpdateItemTableLen do
                UpdateItem = ResUpdateItemTable[i]
                if UpdateItem ~= nil and UpdateItem[1] ~= nil and UpdateItem[2] ~= nil and UpdateItem[3] ~= nil then
                    UpdateItemFlag = 0
                    if RoleSW == true and actualRoleJobNum > 0 and UpdateItem[3][1] == 1 then
                        UpdateItemFlag = UpdateItemFlag + 1
                    end
                    if ChapterSW == true and actualChapterJobNum > 0 and UpdateItem[3][2] == 1 then
                        UpdateItemFlag = UpdateItemFlag + 1
                    end
                    if UISW == true and actualUIJobNum > 0 and UpdateItem[3][3] == 1 then
                        UpdateItemFlag = UpdateItemFlag + 1
                    end
                    if UpdateItemFlag > 0 and tonumber(UpdateItem[1]) > ClientBuiltInResourceVersion then
                        local iurl = ResUpdateURL .. "/common/patch_" .. tostring(UpdateItem[1]) .. "." .. ZipPackExtName
                        --XCLOG("ok in DownloadResourceAddon .. Additional job download:" .. iurl)
                        Jobs[JobCounter] = iurl
                        Flags[JobCounter] = ""
                        JobCounter = JobCounter + 1
                        totalJobNum = totalJobNum + 1
                    end
                end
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
    sendEvent(EVENT_RESOURCE_DOWNLOAD_START, bis, "ResourceDownload")
end
-- 改变资源包的下载状态
-- AddonType:kResourceAddonTypeRole/kResourceAddonTypeChapter/kResourceAddonTypeUI
function CheckResourceAddonFlagFromStorage(AddonType)
    --XCLOG("ok in CheckResourceAddonFlagFromStorage .. AddonType:" .. AddonType) 
    local flagNum = 0
    local AddonUrl = nil
    if AddonType == kResourceAddonTypeRole then
        __GetResourceAddonUrl(kResourceAddonTypeRole)
        AddonUrl = ____RoleAddonUrl
        flagNum = #(AddonUrl)
    elseif AddonType == kResourceAddonTypeChapter then
        __GetResourceAddonUrl(kResourceAddonTypeChapter)
        AddonUrl = ____ChapterAddonUrl
        flagNum = #(AddonUrl)
    elseif AddonType == kResourceAddonTypeUI then
        __GetResourceAddonUrl(kResourceAddonTypeUI)
        AddonUrl = ____UIAddonUrl
        flagNum = #(AddonUrl)
    else
        --XCLOG("ok in CheckResourceAddonFlagFromStorage .. return") 
        return true
    end
    --XCLOG("ok in CheckResourceAddonFlagFromStorage .. flagNum:" .. flagNum) 
    for i = 1, flagNum do
        local CompatibleFlag = true
        if AddonUrl[i][4] ~= nil and AddonUrl[i][4] ~= 1 then
            CompatibleFlag = false
        end
        if AddonUrl[i] ~= nil and AddonUrl[i][2] ~= nil and CompatibleFlag == true then
            if fileIsExistInDocumentsPath("data/" .. tostring(AddonUrl[i][2])) == false then
                --XCLOG("ok in CheckResourceAddonFlagFromStorage .. flagfile:" .. AddonUrl[i][2] .. " not found!!! Check Failed.")
                DataCenterSetResAddonDownloadState(AddonType, false)
                return false
            end
            --XCLOG("ok in CheckResourceAddonFlagFromStorage .. flagfile:" .. AddonUrl[i][2] .. " found")
        end
    end
    DataCenterSetResAddonDownloadState(AddonType, true)
    return true
end



-- ************************************************************************************************************************************
--              分包控制 专用代码段   - End
-- ************************************************************************************************************************************


SensitiveWorlds = {}
function SetSensitiveWorlds()
    local channelID = getChannel()
    for k,v in ipairs(SensitiveWorldsOpenChannels) do
        if v == channelID then
            SensitiveWorlds = GetDataFromDataCenterByKey("shield_world&&1&&data")
            return
        end
    end
    SensitiveWorlds = {}
    return
end
function SensitiveWordExchange(str)
    --XCLOG("SensitiveWordExchange 1.... " .. tostring(str))
    if str == nil then
        str = ""
    end
    if SensitiveWorlds == {} or SensitiveWorlds == nil then
        return str
    end
    for k,v in pairs(SensitiveWorlds) do
        --XCLOG("SensitiveWordExchange 2.... " .. v)
        local low_str = string.lower( str )
        local low_v = string.lower( v )
        local begin, endPos = string.find(low_str, low_v)
        --XCLOG("SensitiveWordExchange 3.... " .. tostring(begin))
        if begin ~= nil and endPos ~= nil and endPos > begin then
            str = string.gsub(str,string.sub(str,begin,endPos),"***")
            --XCLOG("SensitiveWordExchange 4.... " .. str)
        end
    end
    return str
end


-- ************************************************************************************************************************************
--              比较配置和ear_table技能的爆点个数
-- ************************************************************************************************************************************
function CompareBattleWeight()
    local table1 = {}
    local table2 = {}
    local t = {}
    local cardBaseJson  = DataCenterGetUserArchiveObjectString("card_base")
    local cardBaseData  = json4lua_decode(cardBaseJson)
    local attack        = nil
    local burAttack     = nil
    local skillId       = nil
    local bigSkillId    = nil
    local skillWeight   = nil
    local burskillWeight = nil
    local event1        = nil
    local event2        = nil
    local len1          = 0
    local len2          = 0
    local count1        = 0
    local count2        = 0
    for k,v in pairs(cardBaseData) do
        attack          = GetDataFromDataCenterByKey("ear_table&&" .. v.aetId .. "&&attack")
        burAttack       = GetDataFromDataCenterByKey("ear_table&&" .. v.aetId .. "&&burstattack")
        if attack  ~= nil then
            event1          = attack.Event           
            count1          = EarBattleWeight(event1)            
            skillId         = v.skillId            
            skillWeight     = GetDataFromDataCenterByKey("skill_base&&" .. skillId .. "&&batterWeight") 
            if skillWeight ~= nil then           
                len1 = #skillWeight           
                if count1 ~= len1 and count1 > 0 then
                    t = {}
                    t.skillId  = skillId
                    t.name     = v.aetId
                    t.skillWeight  = len1
                    t.earCount     =  count1
                    table.insert(table1, t)
                end
            end            
        end
        if burAttack ~= nil then
            event2          = burAttack.Event
            count2          = EarBattleWeight(event2)
            bigSkillId      = v.bigSkillId
            burskillWeight  = GetDataFromDataCenterByKey("skill_base&&" .. bigSkillId .. "&&batterWeight")
            if burskillWeight ~= nil then
                len2 = #burskillWeight
                if count2 ~= len2 and count2 > 0 then
                    t = {}
                    t.skillId  = bigSkillId
                    t.name     = v.aetId
                    t.skillWeight  = len2
                    t.earCount     =  count2
                    table.insert(table2, t)
                end
            end
        end
    end
    for i=1, #table1 do
        --XCLOG("attack....：" .. " name: " .. table1[i].name .. " skillId: " .. table1[i].skillId .. " weight:" .. table1[i].skillWeight .. " earCount:" .. table1[i].earCount)
    end
    for i=1, #table2 do
        --XCLOG("burstattack......" .. " name: " .. table2[i].name .. " skillId: " .. table2[i].skillId .. " weight:" .. table2[i].skillWeight .. " earCount:" .. table2[i].earCount)
    end
end

function EarBattleWeight(data)
    local len = #data
    local aet = nil
    local count = 0
    for i=1, len do
        aet = data[i]
        local kvs = Split(aet,";")
        local kvCount = #kvs
        for i = 1, kvCount do
            if kvs[i] ~= "" then
                kv = Split(kvs[i], ":")
                local EventIDStr    = kv[1]
                if EventIDStr ~= nil then
                    local EventID   = tonumber(EventIDStr)
                    if EventID == 1 then
                        count = count + 1
                    end
                end
            end
        end
    end
    return count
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


local verticalScrollViewIndicatorImage = {}
verticalScrollViewIndicatorImage.up = {}
verticalScrollViewIndicatorImage.up[1] = "png/ui/generalButtons/scroll_up_arrow_1.png"
verticalScrollViewIndicatorImage.up[2] = "png/ui/generalButtons/scroll_up_arrow_2.png"
verticalScrollViewIndicatorImage.up[3] = "png/ui/generalButtons/scroll_up_arrow_3.png"
verticalScrollViewIndicatorImage.down = {}
verticalScrollViewIndicatorImage.down[1] = "png/ui/generalButtons/scroll_down_arrow_1.png"
verticalScrollViewIndicatorImage.down[2] = "png/ui/generalButtons/scroll_down_arrow_2.png"
verticalScrollViewIndicatorImage.down[3] = "png/ui/generalButtons/scroll_down_arrow_3.png"


function VerticalScrollViewIndicator_CreateUP(parentView, tag, x, y, w, h)
    local obj = {}
    obj.c = 1
    obj.bv = AddView(parentView, tag, x, y, w, h, false, false)
    obj.iv = {}
    for i = 1, 3 do
        thisGroup:RetainImage(verticalScrollViewIndicatorImage.up[i])
        obj.iv[i] = AddImageView(obj.bv, tostring(i), 0, 0, w, h, true, false, false, verticalScrollViewIndicatorImage.up[i], true)
    end
    obj.iv[1]:setHide(false)
    return obj
end

function VerticalScrollViewIndicator_CreateDOWN(parentView, tag, x, y, w, h)
    local obj = {}
    obj.c = 1
    obj.bv = AddView(parentView, tag, x, y, w, h, false, false)
    obj.iv = {}
    for i = 1, 3 do
        thisGroup:RetainImage(verticalScrollViewIndicatorImage.down[i])
        obj.iv[i] = AddImageView(obj.bv, tostring(i), 0, 0, w, h, true, false, false, verticalScrollViewIndicatorImage.down[i], true)
    end
    obj.iv[1]:setHide(false)
    return obj
end

function VerticalScrollViewIndicator_ToggleNextFrame(obj)
    obj.iv[obj.c]:setHide(true)
    obj.c = obj.c + 1
    if obj.c > 3 then
        obj.c = 1
    end
    obj.iv[obj.c]:setHide(false)
end

function VerticalScrollViewIndicator_FadeIn(indicatorView)
    local currentAlpha = indicatorView:getAlpha();
    if currentAlpha < 255 then
        indicatorView:setAlphaTrans(currentAlpha, 255, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.3, 0.0, "", "", "", 0)
    end
end

function VerticalScrollViewIndicator_FadeOut(indicatorView)
    local currentAlpha = indicatorView:getAlpha();
    if currentAlpha > 0 then
        indicatorView:setAlphaTrans(indicatorView:getAlpha(), 0, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEIN, 0.3, 0.0, "", "", "", 0)
    end
end

-- 内功 HeroPracticeInternalWindow.lua
local heroPracticeInternalBadgeImages = {}
heroPracticeInternalBadgeImages[1] = "png/ui/windows/HeroPracticeInternalWindow/lv_Chushi.png"
heroPracticeInternalBadgeImages[2] = "png/ui/windows/HeroPracticeInternalWindow/lv_Qicai.png"
heroPracticeInternalBadgeImages[3] = "png/ui/windows/HeroPracticeInternalWindow/lv_Jingshi.png"
heroPracticeInternalBadgeImages[4] = "png/ui/windows/HeroPracticeInternalWindow/lv_Rusheng.png"
heroPracticeInternalBadgeImages[5] = "png/ui/windows/HeroPracticeInternalWindow/lv_Zunshi.png"

function SetHeroPracticeInternalBadgeImages(badgeImgView, kungFuAwake)
    if badgeImgView == nil then
        return
    end
    if kungFuAwake == nil then
        return
    end
    if kungFuAwake < 1 or kungFuAwake > 5 then
        return
    end
    local s = heroPracticeInternalBadgeImages[kungFuAwake]
    thisGroup:RetainImage(s)
    badgeImgView:setImage(s)
    badgeImgView:setHide(false)
end

function CreateHeroPracticeInternalBadgeImages(baseview, tag, x, y, w, h)
    if baseview == nil then
        return
    end
    local badgeImgView = AddImageView(baseview, tag, x, y, w, h, true, false, false, "", false)
    badgeImgView:setHide(true)
    return badgeImgView
end


function printf(fmt, ...)
    local callStack = debug.traceback()
    --XCLOG(string.format(fmt, ...) .. '\n' .. callStack)
end

function printcf(condition, fmt, ...)
    if condition then
        local callStack = debug.traceback()
        print(string.format(fmt, ...) .. '\n' .. callStack)
    end
end











