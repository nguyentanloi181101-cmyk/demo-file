-- *************************************************
-- 开服活动显示配置 -- 594000
-- type 1表示相对开服时间 2表示相对注册游戏时间
-- *************************************************
ActivitysData = {}
ActivitysData[1] = {}
ActivitysData[1].id = 1
ActivitysData[1].name = "七天登陆"
ActivitysData[1].type = 2
ActivitysData[1].duration = 604800
ActivitysData[1].showDuration = 604800
ActivitysData[1].select = "png/ui/windows/OpenServiceActivitysWindow/dailyLoad_btn_on.png"
ActivitysData[1].unSelect = "png/ui/windows/OpenServiceActivitysWindow/dailyLoad_btn.png"

ActivitysData[2] = {}
ActivitysData[2].id = 2
ActivitysData[2].name = "首充"
ActivitysData[2].type = 2
ActivitysData[2].duration = 604800
ActivitysData[2].showDuration = 604800
ActivitysData[2].select = "png/ui/windows/OpenServiceActivitysWindow/firstPay_btn_on.png"
ActivitysData[2].unSelect = "png/ui/windows/OpenServiceActivitysWindow/firstPay_btn.png"

ActivitysData[3] = {}
ActivitysData[3].id = 3
ActivitysData[3].name = "大老板投资"
ActivitysData[3].type = 2
ActivitysData[3].duration = 604800
ActivitysData[3].showDuration = 604800
ActivitysData[3].select = "png/ui/windows/OpenServiceActivitysWindow/invest_btn_on.png"
ActivitysData[3].unSelect = "png/ui/windows/OpenServiceActivitysWindow/invest_btn.png"

ActivitysData[4] = {}
ActivitysData[4].id = 4
ActivitysData[4].name = "累计充值"
ActivitysData[4].type = 1
ActivitysData[4].duration = 432000
ActivitysData[4].showDuration = 432000
ActivitysData[4].select = "png/ui/windows/OpenServiceActivitysWindow/pay_btn_on.png"
ActivitysData[4].unSelect = "png/ui/windows/OpenServiceActivitysWindow/pay_btn.png"

ActivitysData[5] = {}
ActivitysData[5].id = 5
ActivitysData[5].name = "等级奖励"
ActivitysData[5].type = 2
ActivitysData[5].duration = 431999
ActivitysData[5].showDuration = 432000
ActivitysData[5].select = "png/ui/windows/OpenServiceActivitysWindow/LevelAwardBtm_on.png"
ActivitysData[5].unSelect = "png/ui/windows/OpenServiceActivitysWindow/LevelAwardBtm.png"

ActivitysData[6] = {}
ActivitysData[6].id = 6
ActivitysData[6].name = "召唤送好礼"
ActivitysData[6].type = 2
ActivitysData[6].duration = 259200
ActivitysData[6].showDuration = 259200
ActivitysData[6].select = "png/ui/windows/OpenServiceActivitysWindow/call_btn_on.png"
ActivitysData[6].unSelect = "png/ui/windows/OpenServiceActivitysWindow/call_btn.png"

ActivitysData[7] = {}
ActivitysData[7].id = 7
ActivitysData[7].name = "神灵附体"
ActivitysData[7].type = 2
ActivitysData[7].duration = 432000
ActivitysData[7].showDuration = 432000
ActivitysData[7].select = "png/ui/windows/OpenServiceActivitysWindow/soul_btn_on.png"
ActivitysData[7].unSelect = "png/ui/windows/OpenServiceActivitysWindow/soul_btn.png"

ActivitysData[8] = {}
ActivitysData[8].id = 8
ActivitysData[8].name = "等级排名"
ActivitysData[8].type = 1
ActivitysData[8].duration = 421200
ActivitysData[8].showDuration = 518400
ActivitysData[8].select = "png/ui/windows/OpenServiceActivitysWindow/lv_ranking_on.png"
ActivitysData[8].unSelect = "png/ui/windows/OpenServiceActivitysWindow/lv_ranking.png"

ActivitysData[9] = {}
ActivitysData[9].id = 9
ActivitysData[9].name = "比武排名"
ActivitysData[9].type = 1
ActivitysData[9].duration = 421200
ActivitysData[9].showDuration = 421200
ActivitysData[9].select = "png/ui/windows/OpenServiceActivitysWindow/pk_ranking_btn_on.png"
ActivitysData[9].unSelect = "png/ui/windows/OpenServiceActivitysWindow/pk_ranking_btn.png"

CurChannel = getConfig("channel")
if IsYNPlatformChannel() then
	ActivitysData[8].duration = 1285200
	ActivitysData[8].showDuration = 1296000
end

if IsMMPlatformChannel() then
	for i, v in ipairs(ActivitysData) do
		if i ~= 1 and i~= 3 and i ~= 5 then 
			v.duration = 1296000
			v.showDuration = 1296000
		end
	end
	ActivitysData[8].duration = 1285200
end


function GetActivityStartTimeById( id )
	local timeStap  			= 0
	local jsonTab               = DataCenterGetCustomData("zone_activityids")
	XCLOG("*******jsonTab*******"..jsonTab) 
	local table = {}
	if jsonTab ~= nil then
		table = json4lua_decode(jsonTab)
	end
	local type = 1
	if table[tostring(id)] ~= nil then
		type = tonumber(table[tostring(id)])
	end
	XCLOG("活动的Type："..type)
	
	if type == 1 then
		local zoneTimeJson 		= DataCenterGetCustomData("zone_open_time")
    	local zoneTime 			= json4lua_decode(zoneTimeJson)
    	timeStap 				= getCustomizedDayStartTimeStampUTC8(zoneTime)
	elseif type == 2 then
		local createTimeJson 	= DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&createTime" )
        local createTime        = json4lua_decode(createTimeJson)
        timeStap   				= getCustomizedDayStartTimeStampUTC8(createTime)
	end
	return timeStap
end




