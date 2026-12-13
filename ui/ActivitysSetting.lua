-- *************************************************
-- 奇遇面板显示配置
-- *************************************************

ActivitysData = {}
ActivitysData[1] 			= {}
ActivitysData[1].id 		= 1
ActivitysData[1].name 		= GetMultiLang("ml_ActivitysWindow&&activity_con_sign")
ActivitysData[1].width 		= 132
ActivitysData[1].height 	= 137
ActivitysData[1].url 		= "png/ui/windows/ActivitysWindow/activity_1.png"
ActivitysData[1].bgWidth 	= 624
ActivitysData[1].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_1.png"

ActivitysData[2] 			= {}
ActivitysData[2].id 		= 2
ActivitysData[2].name 		= GetMultiLang("ml_ActivitysWindow&&activity_level_reward")
ActivitysData[2].width 		= 135
ActivitysData[2].height 	= 137
ActivitysData[2].url 		= "png/ui/windows/ActivitysWindow/activity_2.png"
ActivitysData[2].bgWidth 	= 624
ActivitysData[2].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_2.png"

ActivitysData[3] 			= {}
ActivitysData[3].id 		= 3
ActivitysData[3].name 		= GetMultiLang("ml_ActivitysWindow&&activity_guess")
ActivitysData[3].width 		= 135
ActivitysData[3].height 	= 137
ActivitysData[3].url 		= "png/ui/windows/ActivitysWindow/activity_3.png"
ActivitysData[3].bgWidth 	= 624
ActivitysData[3].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_3.png"

ActivitysData[4] 			= {}
ActivitysData[4].id 		= 4
ActivitysData[4].name 		= GetMultiLang("ml_ActivitysWindow&&activity_drink")
ActivitysData[4].width 		= 100
ActivitysData[4].height 	= 137
ActivitysData[4].url 		= "png/ui/windows/ActivitysWindow/activity_4.png"
ActivitysData[4].bgWidth 	= 546
ActivitysData[4].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_4.png"

ActivitysData[5] 			= {}
ActivitysData[5].id 		= 5
ActivitysData[5].name 		= GetMultiLang("ml_ActivitysWindow&&HeroSend")
ActivitysData[5].width 		= 139
ActivitysData[5].height 	= 137
ActivitysData[5].url 		= "png/ui/windows/ActivitysWindow/activity_5.png"
ActivitysData[5].bgWidth 	= 679
ActivitysData[5].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_10.png"

ActivitysData[6] 			= {}
ActivitysData[6].id 		= 6
ActivitysData[6].name 		= GetMultiLang("ml_ActivitysWindow&&activity_open_box")
ActivitysData[6].width 		= 113
ActivitysData[6].height 	= 137
ActivitysData[6].url 		= "png/ui/windows/ActivitysWindow/activity_6.png"
ActivitysData[6].bgWidth 	= 701
ActivitysData[6].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_5.png"

ActivitysData[7] 			= {}
ActivitysData[7].id 		= 7
ActivitysData[7].name 		= GetMultiLang("ml_ActivitysWindow&&activity_exchange")
ActivitysData[7].width 		= 170
ActivitysData[7].height 	= 137
ActivitysData[7].url 		= "png/ui/windows/ActivitysWindow/activity_7.png"
ActivitysData[7].bgWidth 	= 624
ActivitysData[7].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_6.png"

ActivitysData[8] 			= {}
ActivitysData[8].id 		= 8
ActivitysData[8].name 		= GetMultiLang("ml_ActivitysWindow&&activity_order_dishes")
ActivitysData[8].width 		= 108
ActivitysData[8].height 	= 137
ActivitysData[8].url 		= "png/ui/windows/ActivitysWindow/activity_8.png"
ActivitysData[8].bgWidth 	= 1013
ActivitysData[8].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_7.png"

ActivitysData[9] 			= {}
ActivitysData[9].id 		= 9
ActivitysData[9].name 		= GetMultiLang("ml_ActivitysWindow&&activity_rob_magic")
ActivitysData[9].width 		= 106
ActivitysData[9].height 	= 137
ActivitysData[9].url 		= "png/ui/windows/ActivitysWindow/activity_9.png"
ActivitysData[9].bgWidth 	= 1013
ActivitysData[9].bgUrl 		= "png/ui/windows/ActivitysWindow/activity_bg_8.png"



ActivitysData[10] 			= {}
ActivitysData[10].id 		= 10
ActivitysData[10].name 		= GetMultiLang("ml_ActivitysWindow&&activity_growup")
ActivitysData[10].width 	= 139
ActivitysData[10].height 	= 137
ActivitysData[10].url 		= "png/ui/windows/ActivitysWindow/activity_10.png"
ActivitysData[10].bgWidth 	= 679
ActivitysData[10].bgUrl 	= "png/ui/windows/ActivitysWindow/activity_bg_9.png"



-- ActivitysData[10] = {}
-- ActivitysData[10].id = 10
-- ActivitysData[10].name = "呼朋唤友"
-- ActivitysData[10].width = 140
-- ActivitysData[10].height = 137
-- ActivitysData[10].url = "png/ui/windows/ActivitysWindow/activity_10.png"
-- ActivitysData[10].bgWidth = 605
-- ActivitysData[10].bgUrl = "png/ui/windows/ActivitysWindow/activity_bg_10.png"

ActivitysLockLevel							= {}
ActivitysLockLevel[ACTIVITYS_FLOWERS]		= 1
ActivitysLockLevel[ACTIVITYS_LEVEL_REWARDS]	= 1
ActivitysLockLevel[ACTIVITYS_GUESS]			= 1
ActivitysLockLevel[ACTIVITYS_DRINK_WINE]	= 1
ActivitysLockLevel[ACTIVITYS_WORKINGSHOP]	= 1
ActivitysLockLevel[ACTIVITYS_EXCHANGE]		= 1
ActivitysLockLevel[ACTIVITYS_TREASURE_BOX]	= 5
ActivitysLockLevel[ACTIVITYS_ORDER_DISHES]	= 11
ActivitysLockLevel[ACTIVITYS_ROB_MAGIC]		= 30
ActivitysLockLevel[ACTIVITYS_SEMDHERO] 		= 15
