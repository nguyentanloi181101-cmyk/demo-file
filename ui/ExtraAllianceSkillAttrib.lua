-- ExtraAllianceSkillAttrib.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************


-- cardInfo.hp = roundNumber(cardPropertyInfo.HEALTH_POINT);
    --     cardInfo.attack = roundNumber(cardPropertyInfo.ATK_POINT);
    --     cardInfo.defense = roundNumber(cardPropertyInfo.DEF_POINT);
    --     cardInfo.recovery = roundNumber(cardPropertyInfo.RECU_POINT);
    --     cardInfo.speed = roundNumber(cardPropertyInfo.SPEED);
    --     cardInfo.criticalRate = cardPropertyInfo.CRITICAL_RATE;
    --     cardInfo.criticalDamage = cardPropertyInfo.CRITICAL_DMG_ADD;
    --     cardInfo.fightingNum = cardPropertyInfo.BATTLE_RATING;
    --     cardInfo.level = cardPropertyInfo.LEVEL;
    --     cardInfo.advLevel = cardPropertyInfo.ADV_LV
    --     cardInfo.hitPoint = cardPropertyInfo.HIT_POINT
    --     cardInfo.sideStep = cardPropertyInfo.SIDESTEP
    --     cardInfo.agCritical = cardPropertyInfo.AG_CRITICAL
    --     cardInfo.absDMG = cardPropertyInfo.ABS_DMG
    --     cardInfo.dmgReduce = cardPropertyInfo.DMG_REDUCE

    -- cardInfo.hatred = cardPropertyInfo.HATRED_POINT-10000

AllAttrKeys = {}                    --所有属性的键值
AllAttrKeys[1] = "HEALTH_POINT"
AllAttrKeys[2] = "ATK_POINT"
AllAttrKeys[3] = "DEF_POINT"
AllAttrKeys[4] = "RECU_POINT"
AllAttrKeys[5] = "SPEED"
AllAttrKeys[6] = "CRITICAL_RATE"
AllAttrKeys[7] = "CRITICAL_DMG_ADD"
AllAttrKeys[8] = "HIT_POINT"
AllAttrKeys[9] = "SIDESTEP"
AllAttrKeys[10] = "AG_CRITICAL"
AllAttrKeys[11] = "ABS_DMG"
AllAttrKeys[12] = "DMG_REDUCE"


-- 基础百分比
-- kConfigAttribTypeBaseHealthPercentage               = 16        -- 基础气血百分比
-- kConfigAttribTypeBaseAtkPercentage                  = 17        -- 基础攻击百分比
-- kConfigAttribTypeBaseDefPercentage                  = 18        -- 基础防御百分比
-- kConfigAttribTypeBaseRecuperatePercentage           = 19        -- 基础回复百分比
-- kConfigAttribTypeBaseSpeedPercentage                = 20        -- 基础速度百分比

-- -- 卡牌额外值
-- kConfigAttribTypeCardExtraHP                        = 1     -- 卡牌额外气血值
-- kConfigAttribTypeCardExtraAtk                       = 2     -- 卡牌额外攻击值
-- kConfigAttribTypeCardExtraDef                       = 3     -- 卡牌额外防御值
-- kConfigAttribTypeCardExtraRecuperate                = 4     -- 卡牌额外回复值
-- kConfigAttribTypeCardExtraSpeed                     = 6     -- 卡牌额外速度值

-- kConfigAttribTypeCardExtraCriticalRate              = 7     -- 卡牌额外暴击率
-- kConfigAttribTypeCardExtraCriticalDmg               = 8     -- 卡牌额外暴击伤害加成

-- -- 整体百分比加成
-- kConfigAttribTypeHealthPercentageAddition           = 9         -- 整体气血百分比加成
-- kConfigAttribTypeAtkPercentageAddition              = 10        -- 整体攻击百分比加成
-- kConfigAttribTypeDefPercentageAddition              = 11        -- 整体防御百分比加成
-- kConfigAttribTypeRecuperatePercentageAddition       = 12        -- 整体回复百分比加成
-- kConfigAttribTypeSpeedPercentageAddition            = 13        -- 整体速度百分比加成

-- kConfigAttribTypeExtraCriticalRate                  = 14        -- 额外暴击率
-- kConfigAttribTypeExtraCriticalDmg                   = 15        -- 基础暴击伤害加成

-- kConfigAttribTypeHatred                             = 5         -- 仇恨

-- kConfigAttribTypeExtraMingZhong                     = 21        --额外命中
-- kConfigAttribTypeExtraShanBi                        = 22        --额外闪避
-- kConfigAttribTypeExtraKangBao                       = 23        --额外抗暴
-- kConfigAttribTypeExtraJueDuiShangHai                = 24        --额外绝对伤害
-- kConfigAttribTypeExtraShangHaiJianMian              = 25        --额外伤害减免

AttriTypeReflectionTable = {}       --属性类型对应的属性键值
AttriTypeReflectionTable[kConfigAttribTypeCardExtraHP] = "HEALTH_POINT"                 --气血
AttriTypeReflectionTable[kConfigAttribTypeCardExtraAtk] = "ATK_POINT"                   --攻击
AttriTypeReflectionTable[kConfigAttribTypeCardExtraDef] = "DEF_POINT"                   --防御
AttriTypeReflectionTable[kConfigAttribTypeCardExtraRecuperate] = "RECU_POINT"
AttriTypeReflectionTable[kConfigAttribTypeCardExtraSpeed] = "SPEED"
AttriTypeReflectionTable[kConfigAttribTypeCardExtraCriticalRate] = "CRITICAL_RATE"
AttriTypeReflectionTable[kConfigAttribTypeCardExtraCriticalDmg] = "CRITICAL_DMG_ADD"
AttriTypeReflectionTable[kConfigAttribTypeExtraCriticalRate] = "CRITICAL_RATE"
AttriTypeReflectionTable[kConfigAttribTypeExtraCriticalDmg] = "CRITICAL_DMG_ADD"
AttriTypeReflectionTable[kConfigAttribTypeHatred] = "HATRED_POINT"
AttriTypeReflectionTable[kConfigAttribTypeExtraMingZhong] = "HIT_POINT"
AttriTypeReflectionTable[kConfigAttribTypeExtraShanBi] = "SIDESTEP"
AttriTypeReflectionTable[kConfigAttribTypeExtraKangBao] = "AG_CRITICAL"
AttriTypeReflectionTable[kConfigAttribTypeExtraJueDuiShangHai] = "ABS_DMG"
AttriTypeReflectionTable[kConfigAttribTypeExtraShangHaiJianMian] = "DMG_REDUCE"


AttriTypeReflectionTable[kConfigAttribTypeBaseHealthPercentage] = "HEALTH_POINT"
AttriTypeReflectionTable[kConfigAttribTypeBaseAtkPercentage] = "ATK_POINT"
AttriTypeReflectionTable[kConfigAttribTypeBaseDefPercentage] = "DEF_POINT"
AttriTypeReflectionTable[kConfigAttribTypeBaseRecuperatePercentage] = "RECU_POINT"
AttriTypeReflectionTable[kConfigAttribTypeBaseSpeedPercentage] = "SPEED"
AttriTypeReflectionTable[kConfigAttribTypeExtraShangHaiJueDui] = "ABS_DMG"


AllianceSkillXMLInfo = nil

AvailableAllianceSkillInfos = {}

function __InitAllianceSkillXMLInfo()
    local json = DataCenterGetUserArchiveObjectString( "alliance_skill" )
    AllianceSkillXMLInfo = json4lua_decode( json )
end

--获取卡牌的各项基础属性
function __GetCardBaseInfo( cardId )
    local cardPropertyInfo = nil
    local cardPropertyInfoStr = DataCenterGetBattleAttribFromTmpDataBase( cardId );
    
    if cardPropertyInfoStr~=nil then
        XCLOG( "cardPropertyInfoStr : " .. cardPropertyInfoStr)
        cardPropertyInfo = json4lua_decode( cardPropertyInfoStr )
    end

    return cardPropertyInfo
end

function __GetFriendCardBaseInfo( cardId )
    local cardPropertyInfo = nil
    local cardPropertyInfoStr = DataCenterGetBattleAttribFromTmpDataBase( cardId );
    
    if cardPropertyInfoStr~=nil then
        XCLOG( "cardPropertyInfoStr : " .. cardPropertyInfoStr)
        cardPropertyInfo = json4lua_decode( cardPropertyInfoStr )
    end

    return cardPropertyInfo
end


AllFriendAvailableSkillInfos = nil
function InitFriendAllianceSkillData( friendId )
    AllFriendAvailableSkillInfos[friendId] = nil
    AllFriendAvailableSkillInfos[friendId] = {}

    if AllianceSkillXMLInfo==nil then
        __InitAllianceSkillXMLInfo()
    end
end

--获取技能等级信息
function __GetSkillLevel( skillId )
    XCLOG( "Enter GetSkillLevel")
    local json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_alliance&&skills&&" .. skillId )
    local level = 0
    if json~=nil then
        level = json4lua_decode( json )
        XCLOG( "skill : " .. skillId .. " level : " .. level )
    end
    
    return level
end

function __GetFriendSkillLevel( skillId )
    local level = 0
    local levelInfo = GetDataFromDataCenterFromTmpDataBaseByKey( "user_alliance&&skills&&" .. skillId);
    if levelInfo~=nil then
        level = levelInfo    
    end
    XCLOG( "skill : " .. skillId .. " level : " .. level )

    return level
end

--获取skillInfo技能对当前卡牌的加成，并添加到
function __GetExtraAttriInfo( skillInfo, cardInfo )
    local HPPercentage = kConfigAttribTypeBaseHealthPercentage
    local AtkPercentage  = kConfigAttribTypeBaseAtkPercentage
    local DefPercentage  = kConfigAttribTypeBaseDefPercentage
    local RecuperatePercentage = kConfigAttribTypeBaseRecuperatePercentage
    local SpeedPercentage = kConfigAttribTypeBaseSpeedPercentage

    local skillType = skillInfo.type
    XCLOG("__GetExtraAttriInfo...." .. tostring(skillType))
    local effectType = AttriTypeReflectionTable[skillType]
    XCLOG("__GetExtraAttriInfo...effectType." .. tostring(effectType))
    local extraValue = nil

    if skillType==kConfigAttribTypeExtraMingZhong or skillType==kConfigAttribTypeExtraCriticalDmg or skillType==kConfigAttribTypeExtraShanBi or skillType==kConfigAttribTypeExtraKangBao then
        extraValue = skillInfo.value / 1000
    elseif skillType==kConfigAttribTypeExtraShangHaiJianMian then
        extraValue = skillInfo.value / 100
    else
        extraValue = skillInfo.value
    end

    return effectType, extraValue
end

ExtraAttriInfos = nil

--初始化帮派技能数据
function InitAllianceSkillData()
    XCLOG( "Enter InitAllianceSkillData")
    --创建Skill的静态数据
    AvailableAllianceSkillInfos = nil 
    AvailableAllianceSkillInfos = {}
    
    if AllianceSkillXMLInfo==nil then
        __InitAllianceSkillXMLInfo()
    end

    --根据等级计算帮派加成
    local tmpLevel = 0
    local tmpInfo = nil
    for key, value in pairs(AllianceSkillXMLInfo) do
        tmpInfo = nil
        tmpInfo = {}
        tmpLevel = __GetSkillLevel( value.id )
        if tmpLevel>0 then
            tmpInfo.type = value.skillType
            tmpInfo.value = tmpLevel * value.skillValueAdd
            XCLOG( "skill type : " .. tmpInfo.type )
            XCLOG( "skill value : " .. tmpInfo.value )
            table.insert( AvailableAllianceSkillInfos, tmpInfo )
        end
    end

    --按照帮派额外属性的类型初始化帮派加成数据
    ExtraAttriInfos = {}
    local allAttrKeyLength = #AllAttrKeys
    for i=1,allAttrKeyLength do
        ExtraAttriInfos[ AllAttrKeys[i] ] = 0
    end

    --计算获得的额外属性
    local availableSkillLength = #AvailableAllianceSkillInfos
    local tmpSkillInfo = nil
    local tmpEffectType = nil
    local tmpEffectValue = nil
    for i=1,availableSkillLength do
        tmpSkillInfo = AvailableAllianceSkillInfos[i]

        tmpEffectType, tmpEffectValue = __GetExtraAttriInfo( tmpSkillInfo, cardInfo )
        ExtraAttriInfos[tmpEffectType] = ExtraAttriInfos[tmpEffectType] + tmpEffectValue
    end
end

FriendExtraAttriInfos = nil
--初始化好友的帮派技能数据
function InitFriendAllianceSkillData()
    XCLOG( "Enter InitAllianceSkillData")
    --创建Skill的静态数据
    FriendAvailableAllianceSkillInfos = nil 
    FriendAvailableAllianceSkillInfos = {}
    
    if AllianceSkillXMLInfo==nil then
        __InitAllianceSkillXMLInfo()
    end

    local tmpLevel = 0
    local tmpInfo = nil
    for key, value in pairs(AllianceSkillXMLInfo) do
        tmpInfo = nil
        tmpInfo = {}
        tmpLevel = __GetFriendSkillLevel( value.id )
        if tmpLevel>0 then
            tmpInfo.type = value.skillType
            tmpInfo.value = tmpLevel * value.skillValueAdd
            XCLOG( "skill type : " .. tmpInfo.type )
            XCLOG( "skill value : " .. tmpInfo.value )
            table.insert( FriendAvailableAllianceSkillInfos, tmpInfo )
        end
    end

    --初始化额外属性列表
    FriendExtraAttriInfos = {}
    local allAttrKeyLength = #AllAttrKeys
    for i=1,allAttrKeyLength do
        FriendExtraAttriInfos[ AllAttrKeys[i] ] = 0
    end

    --计算获得的额外属性
    local availableFriendSkillLength = #FriendAvailableAllianceSkillInfos
    local tmpSkillInfo = nil
    local tmpEffectType = nil
    local tmpEffectValue = nil
    for i=1,availableFriendSkillLength do
        tmpSkillInfo = FriendAvailableAllianceSkillInfos[i]

        tmpEffectType, tmpEffectValue = __GetExtraAttriInfo( tmpSkillInfo, cardInfo )
        FriendExtraAttriInfos[tmpEffectType] = FriendExtraAttriInfos[tmpEffectType] + tmpEffectValue
    end
end

--获取额外的属性值
function GetExtraAllianceSkillAttrib( cardId, cardInfo )
    -- if cardInfo==nil then
    --     cardInfo = __GetCardBaseInfo(cardId)
    -- end
    return ExtraAttriInfos
    --初始化额外属性列表
    -- local extraAttriInfos = {}
    -- local allAttrKeyLength = #AllAttrKeys
    -- for i=1,allAttrKeyLength do
    --     extraAttriInfos[ AllAttrKeys[i] ] = 0
    -- end

    -- --计算获得的额外属性
    -- local availableSkillLength = #AvailableAllianceSkillInfos
    -- local tmpSkillInfo = nil
    -- local tmpEffectType = nil
    -- local tmpEffectValue = nil
    -- for i=1,availableSkillLength do
    --     tmpSkillInfo = AvailableAllianceSkillInfos[i]

    --     tmpEffectType, tmpEffectValue = __GetExtraAttriInfo( tmpSkillInfo, cardInfo )
    --     extraAttriInfos[tmpEffectType] = extraAttriInfos[tmpEffectType] + tmpEffectValue
    -- end

    -- return extraAttriInfos
end

--获取好友卡片的额外属性值
function GetFriendExtraAllianceSkillAttrib( cardId, cardInfo )
    if cardInfo==nil then
        cardInfo = __GetFriendCardBaseInfo(cardId)
    end

    --初始化额外属性列表
    local extraAttriInfos = {}
    local allAttrKeyLength = #AllAttrKeys
    for i=1,allAttrKeyLength do
        extraAttriInfos[ AllAttrKeys[i] ] = 0
    end

    --计算获得的额外属性
    local availableFriendSkillLength = #FriendAvailableAllianceSkillInfos
    local tmpSkillInfo = nil
    local tmpEffectType = nil
    local tmpEffectValue = nil
    for i=1,availableFriendSkillLength do
        tmpSkillInfo = FriendAvailableAllianceSkillInfos[i]

        tmpEffectType, tmpEffectValue = __GetExtraAttriInfo( tmpSkillInfo, cardInfo )
        extraAttriInfos[tmpEffectType] = extraAttriInfos[tmpEffectType] + tmpEffectValue
    end

    return extraAttriInfos
end

--获得单个英雄的战斗力增加值
function GetExtraSkillAttribFightingNum( t )
    XCLOG( "GetExtraSkillAttribFightingNum json : " .. json4lua_encode(t) )

    local extraFightingNum = t.HEALTH_POINT*0.2 + t.ATK_POINT*1 + t.DEF_POINT*1 + t.RECU_POINT*0.2 + t.CRITICAL_RATE*1000 + 
                    t.CRITICAL_DMG_ADD*600 + t.HIT_POINT*2000 + t.SIDESTEP*2000 + t.AG_CRITICAL*1000 + t.ABS_DMG*1 + t.DMG_REDUCE*2000

    return roundNumber(extraFightingNum)
end

--获取自己队伍额外的战斗力
function GetExtraAllianceFightingNum()
    local fightingNum = 0
    local teamInfo = json4lua_decode( DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") );
    XCLOG( "CurrentTeamString is : " .. DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation") )
    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                tmpAttrInfo = GetExtraAllianceSkillAttrib( tmpHeroId )
                fightingNum = fightingNum + GetExtraSkillAttribFightingNum(tmpAttrInfo)
            end
        end
    end
    XCLOG( "Extra Alliance Fighting Num : " .. fightingNum)
    return roundNumber(fightingNum)
end

--获取好友队伍额外的战斗力
function GetExtraFriendAllianceFightingNum()
    XCLOG( "Enter GetExtraFriendAllianceFightingNum" )
    local fightingNum = 0
    local teamInfo = GetDataFromDataCenterFromTmpDataBaseByKey( "user_formation")
    if teamInfo==nil then
        return fightingNum
    end
    -- XCLOG( "CurrentTeamString is : " .. GetDataFromDataCenterFromTmpDataBaseByKey( "UserArchive&&user_formation") )
    local currTeamId = teamInfo.currId
    local currTeamInfo = teamInfo.data[currTeamId+1]
    local tmpHeroId = nil
    local tmpAttrInfo = nil
    local json = nil
    if currTeamInfo~=nil then
        for i=1,5 do
            tmpHeroId = currTeamInfo[i]
            if tmpHeroId~=0 then
                XCLOG( "Current Team Hero Id is " .. tmpHeroId )
                tmpAttrInfo = GetFriendExtraAllianceSkillAttrib( tmpHeroId )
                fightingNum = fightingNum + GetExtraSkillAttribFightingNum(tmpAttrInfo)
            end
        end
    end
    XCLOG( "Extra Friend Alliance Fighting Num : " .. fightingNum)
    return roundNumber(fightingNum)
end
