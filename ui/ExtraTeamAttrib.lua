-- Need Include CtrlUtilities.lua



_ExtraTeamCheerUpAttrib = {}
_ExtraTeamCheerUpAttrib.AtkPoint 		= 0.0
_ExtraTeamCheerUpAttrib.DefPoint 		= 0.0
_ExtraTeamCheerUpAttrib.HealthPoint 	= 0.0
_ExtraTeamCheerUpAttrib.RecuPoint 		= 0.0



_TmpDBExtraTeamCheerUpAttrib = {}
_TmpDBExtraTeamCheerUpAttrib.AtkPoint 		= 0.0
_TmpDBExtraTeamCheerUpAttrib.DefPoint 		= 0.0
_TmpDBExtraTeamCheerUpAttrib.HealthPoint 	= 0.0
_TmpDBExtraTeamCheerUpAttrib.RecuPoint 		= 0.0



_ExtraTeamCheerUpWeight = {}
_ExtraTeamCheerUpWeight[1] = 0.1
_ExtraTeamCheerUpWeight[2] = 0.2
_ExtraTeamCheerUpWeight[3] = 0.3
_ExtraTeamCheerUpWeight[4] = 0.4
_ExtraTeamCheerUpWeight[5] = 0.5
_ExtraTeamCheerUpWeight[6] = 0.6
_ExtraTeamCheerUpWeight[7] = 0.7
_ExtraTeamCheerUpWeight[8] = 0.8
_ExtraTeamCheerUpWeight[9] = 0.9
_ExtraTeamCheerUpWeight[10] = 1.0

function __ResetExtraTeamCheerUpAttrib()
	_ExtraTeamCheerUpAttrib.AtkPoint 		= 0.0
	_ExtraTeamCheerUpAttrib.DefPoint 		= 0.0
	_ExtraTeamCheerUpAttrib.HealthPoint 	= 0.0
	_ExtraTeamCheerUpAttrib.RecuPoint 		= 0.0
end

function __ResetTmpDBExtraTeamCheerUpAttrib()
	_TmpDBExtraTeamCheerUpAttrib.AtkPoint 		= 0.0
	_TmpDBExtraTeamCheerUpAttrib.DefPoint 		= 0.0
	_TmpDBExtraTeamCheerUpAttrib.HealthPoint 	= 0.0
	_TmpDBExtraTeamCheerUpAttrib.RecuPoint 		= 0.0
end



-- 计算助威队列中的助威加成(结果缓存起来)
function CalculateExtraTeamCheerUpAttrib(PartnerTeam)
	__ResetExtraTeamCheerUpAttrib()
	if LevelLimit(false) == true then
		return
	end
	local currId = 0
	if PartnerTeam == nil then
		currId = GetDataFromDataCenterByKey("UserArchive&&user_formation&&currId")
	end
	if currId ~= nil then
		XCLOG("OK IN ExtraTeamGetCheerUpAttrib ...1 " )
		local currExtraTeam = PartnerTeam
		if currExtraTeam == nil then
			currExtraTeam = GetDataFromDataCenterByKey("UserArchive&&user_formation&&partner&&" .. tostring(currId))
		end
		if currExtraTeam ~= nil then
			XCLOG("OK IN ExtraTeamGetCheerUpAttrib ...2" )
			local cardBaseID 			= 0
			local cardInsID 			= 0
			local cardStarLV 			= 0
			local cardTrainingAttribs 	= nil
			local tmpAtk 				= 0
			local tmpDef				= 0
			local tmpHP					= 0
			local tmpRecu				= 0
			for i = 1, #(currExtraTeam) do
				cardInsID = currExtraTeam[i]
				XCLOG("OK IN ExtraTeamGetCheerUpAttrib ...3 cardInsID:" .. tostring(cardInsID))
				if cardInsID > 0 then
					local cardInsKey 		= "UserArchive&&user_card&&" .. tostring(cardInsID)
					cardBaseID 				= GetDataFromDataCenterByKey(cardInsKey .. "&&cardId")
					cardTrainingAttribs 	= GetDataFromDataCenterByKey(cardInsKey .. "&&extraAttr")
					cardStarLV 				= GetDataFromDataCenterByKey("card_base&&" .. tostring(cardBaseID) .. "&&starLevel")
					XCLOG("OK IN ExtraTeamGetCheerUpAttrib ...4 cardBaseID:" .. tostring(cardBaseID) .. " cardStarLV:" .. tostring(cardStarLV))
					local CurOpenStarLevel
					local CurOpenStarLevelTable = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
               	 	if CurOpenStarLevelTable == nil then
                    	CurOpenStarLevel = 5
                	else
                    	CurOpenStarLevel = CurOpenStarLevelTable.value
                	end
					if cardTrainingAttribs ~= nil and cardStarLV ~= nil and cardStarLV > 0 and cardStarLV <= CurOpenStarLevel then
						tmpAtk 	= cardTrainingAttribs[kConfigAttribTypeCardExtraAtk]
						tmpDef 	= cardTrainingAttribs[kConfigAttribTypeCardExtraDef]
						tmpHP 	= cardTrainingAttribs[kConfigAttribTypeCardExtraHP]
						tmpRecu = cardTrainingAttribs[kConfigAttribTypeCardExtraRecuperate]
						XCLOG("OK IN ExtraTeamGetCheerUpAttrib ...5 tmpAtk:" .. tostring(tmpAtk) .. " tmpDef:" .. tostring(tmpDef) .. " tmpHP:" .. tostring(tmpHP) .. " tmpRecu:" .. tostring(tmpRecu))
						
						if tmpAtk ~= nil then
							_ExtraTeamCheerUpAttrib.AtkPoint 		= _ExtraTeamCheerUpAttrib.AtkPoint    + (tmpAtk  * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpDef ~= nil then
							_ExtraTeamCheerUpAttrib.DefPoint 		= _ExtraTeamCheerUpAttrib.DefPoint    + (tmpDef  * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpHP ~= nil then
							_ExtraTeamCheerUpAttrib.HealthPoint 	= _ExtraTeamCheerUpAttrib.HealthPoint + (tmpHP   * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpRecu ~= nil then
							_ExtraTeamCheerUpAttrib.RecuPoint 		= _ExtraTeamCheerUpAttrib.RecuPoint   + (tmpRecu * _ExtraTeamCheerUpWeight[cardStarLV])
						end
					end
				end
			end
		end
	end
end

-- 取缓存的助威队列中的助威加成计算结果
-- 结果是一个表格 t
-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
function ExtraTeamGetCheerUpAttrib()
	XCLOG("OK IN ExtraTeamGetCheerUpAttrib ... t.AtkPoint:" .. tostring(_ExtraTeamCheerUpAttrib.AtkPoint) .. " t.DefPoint:" .. tostring(_ExtraTeamCheerUpAttrib.AtkPoint) .. "t.HealthPoint:" .. tostring(_ExtraTeamCheerUpAttrib.AtkPoint) .. "t.RecuPoint:" .. tostring(_ExtraTeamCheerUpAttrib.AtkPoint))
	return _ExtraTeamCheerUpAttrib
end


-- 计算好友助威队列中的助威加成(结果缓存起来)
function CalculateExtraTeamCheerUpAttribFromTmpDB()
	__ResetTmpDBExtraTeamCheerUpAttrib()
	if LevelLimit(true) == true then
		return
	end
	local currId = GetDataFromDataCenterFromTmpDataBaseByKey("user_formation&&currId")
	if currId ~= nil then
		local currExtraTeam = GetDataFromDataCenterFromTmpDataBaseByKey("user_formation&&partner&&" .. tostring(currId))
		if currExtraTeam ~= nil then
			local cardBaseID 			= 0
			local cardInsID 			= 0
			local cardStarLV 			= 0
			local cardTrainingAttribs 	= nil
			local tmpAtk 				= 0
			local tmpDef				= 0
			local tmpHP					= 0
			local tmpRecu				= 0
			for i = 1, #(currExtraTeam) do
				cardInsID = currExtraTeam[i]
				if cardInsID > 0 then
					local cardInsKey 		= "user_card&&" .. tostring(cardInsID)
					cardBaseID 				= GetDataFromDataCenterFromTmpDataBaseByKey(cardInsKey .. "&&cardId")
					cardTrainingAttribs 	= GetDataFromDataCenterFromTmpDataBaseByKey(cardInsKey .. "&&extraAttr")
					XCLOG("OK SHOW cardTrainingAttribs" .. json4lua_encode(cardTrainingAttribs))
					cardStarLV 				= GetDataFromDataCenterByKey("card_base&&" .. tostring(cardBaseID) .. "&&starLevel")
					local CurOpenStarLevel
					local CurOpenStarLevelTable = GetDataFromDataCenterByKey("global_setting&&maxCardStarLevelInServer")
               	 	if CurOpenStarLevelTable == nil then
                    	CurOpenStarLevel = 5
                	else
                    	CurOpenStarLevel = CurOpenStarLevelTable.value
                	end

					if cardTrainingAttribs ~= nil and cardStarLV ~= nil and cardStarLV > 0 and cardStarLV <= CurOpenStarLevel then
						tmpAtk 	= cardTrainingAttribs[kConfigAttribTypeCardExtraAtk]
						tmpDef 	= cardTrainingAttribs[kConfigAttribTypeCardExtraDef]
						tmpHP 	= cardTrainingAttribs[kConfigAttribTypeCardExtraHP]
						tmpRecu = cardTrainingAttribs[kConfigAttribTypeCardExtraRecuperate]
						if tmpAtk ~= nil then
							_TmpDBExtraTeamCheerUpAttrib.AtkPoint 		= _TmpDBExtraTeamCheerUpAttrib.AtkPoint    + (tmpAtk  * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpDef ~= nil then
							_TmpDBExtraTeamCheerUpAttrib.DefPoint 		= _TmpDBExtraTeamCheerUpAttrib.DefPoint    + (tmpDef  * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpHP ~= nil then
							_TmpDBExtraTeamCheerUpAttrib.HealthPoint 	= _TmpDBExtraTeamCheerUpAttrib.HealthPoint + (tmpHP   * _ExtraTeamCheerUpWeight[cardStarLV])
						end
						if tmpRecu ~= nil then
							_TmpDBExtraTeamCheerUpAttrib.RecuPoint 		= _TmpDBExtraTeamCheerUpAttrib.RecuPoint   + (tmpRecu * _ExtraTeamCheerUpWeight[cardStarLV])
						end
					end
				end
			end
		end
	end
end

-- 取缓存的好友助威队列中的助威加成计算结果
-- 结果是一个表格 t
-- t.AtkPoint 攻击 t.DefPoint 防御 t.HealthPoint 气血 t.RecuPoint 回复
function ExtraTeamGetCheerUpAttribFromTmpDB()
	XCLOG("OK IN ExtraTeamGetCheerUpAttribFromTmpDB ... t.AtkPoint:" .. tostring(_TmpDBExtraTeamCheerUpAttrib.AtkPoint) .. " t.DefPoint:" .. tostring(_TmpDBExtraTeamCheerUpAttrib.AtkPoint) .. "t.HealthPoint:" .. tostring(_TmpDBExtraTeamCheerUpAttrib.AtkPoint) .. "t.RecuPoint:" .. tostring(_TmpDBExtraTeamCheerUpAttrib.AtkPoint))
	return _TmpDBExtraTeamCheerUpAttrib
end


function LevelLimit(isFriend)
	local playerInfoLevelJson 	= nil
	local PlayerLevel 			= 0
	local limilLevel 			= GetGlobalSettingsValueByKey("ShowPartnerInfoLevel")
	if isFriend == true then
		PlayerLevel 			= GetDataFromDataCenterFromTmpDataBaseByKey("player_info&&level")
	else
		playerInfoLevelJson 	= DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&level")
		if playerInfoLevelJson ~= nil then
	   		PlayerLevel 		= json4lua_decode(playerInfoLevelJson)
	   	end
	end
   	if PlayerLevel >= limilLevel then
   		XCLOG("lalalalaalalal LevelLimit: false")
   		return false
   	else
   		XCLOG("lalalalaalalal LevelLimit: true")
   		return true
   	end
end















