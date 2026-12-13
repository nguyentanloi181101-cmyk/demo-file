-- CtrlUtilities.lua

-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************

TypeLevel = "level"
TypeAttack = "attack"
TypeBlood = "hp"
TypeSpeed = "speed"
TypeDefence = "defense"
TypeRecover = "resume"
TypeCritProb = "critRate"
TypeCritDamage = "critDamage"





function GetHerosTd()

    local HeroData = {}
    HeroData[1] = {}
    HeroData[1]["id"] = 1
    HeroData[1]["level"] = 78
    HeroData[1]["star"] = 5
    HeroData[1]["name"] = "dongfangbubai5"
    HeroData[1]["type"] = "fire"
    HeroData[1][TypeAttack] = 1542
    HeroData[1][TypeBlood] = 1685
    HeroData[1][TypeSpeed] = 188
    HeroData[1][TypeDefence] = 864
    HeroData[1][TypeRecover] = 142
    HeroData[1][TypeCritProb] = 0.24
    HeroData[1][TypeCritDamage] = 160
    HeroData[1]["soulStones"] = {}
    HeroData[1]["soulStones"][1] = {["stoneL"] = {["color"]="p", ["type"]=TypeAttack, ["value"]=350}, ["stoneR"] = {["color"]="y", ["type"]=TypeBlood, ["value"]=1015}}
    HeroData[1]["soulStones"][2] = {["stoneL"] = {["color"]="y", ["type"]=TypeCritDamage, ["value"]=50}, ["stoneR"] = {["color"]="y", ["type"]=TypeBlood, ["value"]=989}}
    HeroData[1]["equip"] = {[EQUIP_BTN_TYPE_HAT] = {["url"]="png/Item/jiejianfang.png", ["quality"]="b", ["strengthenLevel"] = math.random(6)-1,["gems"]= getGem("b"), ["type"]=TypeCritDamage, ["typeValue"] = 50},
    [EQUIP_BTN_TYPE_WEAPEN] = {["url"]="png/Item/jiejianfang.png", ["quality"]="b", ["strengthenLevel"] = math.random(6)-1,["gems"]= getGem("b"), ["type"]=TypeCritDamage, ["typeValue"] = 50}}

    HeroData[2] = {}
    HeroData[2]["id"] = 2
    HeroData[2]["level"] = 45
    HeroData[2]["star"] = 4
    HeroData[2]["name"] = "linghuchong4"
    HeroData[2]["type"] = "water"
    HeroData[2][TypeAttack] = 1342
    HeroData[2][TypeBlood] = 2985
    HeroData[2][TypeSpeed] = 168
    HeroData[2][TypeDefence] = 764
    HeroData[2][TypeRecover] = 192
    HeroData[2][TypeCritProb] = 0.34
    HeroData[2][TypeCritDamage] = 411
    HeroData[2]["soulStones"] = {}
    HeroData[2]["soulStones"][1] = {["stoneL"] = {["color"]="b", ["type"]=TypeCritProb, ["value"]=0.12}, ["stoneR"] = {["color"]="y", ["type"]=TypeBlood, ["value"]=459}}
    HeroData[2]["equip"] = {}

    HeroData[3] = {}
    HeroData[3]["id"] = 3
    HeroData[3]["level"] = 24
    HeroData[3]["star"] = 3
    HeroData[3]["name"] = "xiaolongnv3"
    HeroData[3]["type"] = "light"
    HeroData[3][TypeAttack] = 1142
    HeroData[3][TypeBlood] = 1235
    HeroData[3][TypeSpeed] = 118
    HeroData[3][TypeDefence] = 464
    HeroData[3][TypeRecover] = 142
    HeroData[3][TypeCritProb] = 0.14
    HeroData[3][TypeCritDamage] = 111
    HeroData[3]["soulStones"] = {}
    HeroData[3]["soulStones"][1] = {["stoneL"] = {["color"]="p", ["type"]=TypeAttack, ["value"]=323}, ["stoneR"] = {["color"]="p", ["type"]=TypeDefence, ["value"]=229}}
    HeroData[3]["equip"] = {}

    HeroData[4] = {}
    HeroData[4]["id"] = 4
    HeroData[4]["level"] = 37
    HeroData[4]["star"] = 3
    HeroData[4]["name"] = "huangrong3"
    HeroData[4]["type"] = "thunder"
    HeroData[4][TypeAttack] = 1251
    HeroData[4][TypeBlood] = 1835
    HeroData[4][TypeSpeed] = 128
    HeroData[4][TypeDefence] = 417
    HeroData[4][TypeRecover] = 133
    HeroData[4][TypeCritProb] = 0.27
    HeroData[4][TypeCritDamage] = 182
    HeroData[4]["soulStones"] = {}
--    HeroData[4]["soulStones"][1] = {["stoneL"] = {["color"]="b", ["type"]=TypeCritProb, ["value"]=0.14}, ["stoneR"] = {["color"]="p", ["type"]=TypeDefence, ["value"]=295}}
    HeroData[4]["equip"] = {[EQUIP_BTN_TYPE_HAT] = {["url"]="png/Item/jiejianfang.png", ["quality"]="b", ["strengthenLevel"] = math.random(6)-1,["gems"]= getGem("b"), ["type"]=TypeCritDamage, ["typeValue"] = 50}}

    HeroData[5] = {}
    HeroData[5]["id"] = 5
    HeroData[5]["level"] = 67
    HeroData[5]["star"] = 4
    HeroData[5]["name"] = "yangguo4"
    HeroData[5]["type"] = "dark"
    HeroData[5][TypeAttack] = 2342
    HeroData[5][TypeBlood] = 2911
    HeroData[5][TypeSpeed] = 668
    HeroData[5][TypeDefence] = 864
    HeroData[5][TypeRecover] = 223
    HeroData[5][TypeCritProb] = 0.23
    HeroData[5][TypeCritDamage] = 223
    HeroData[5]["soulStones"] = {}
    HeroData[5]["soulStones"][1] = {["stoneL"] = {["color"]="y", ["type"]=TypeDefence, ["value"]=751}, ["stoneR"] = {["color"]="p", ["type"]=TypeBlood, ["value"]=351}}
    HeroData[5]["soulStones"][2] = {["stoneL"] = {["color"]="b", ["type"]=TypeAttack, ["value"]=269}, ["stoneR"] = {["color"]="p", ["type"]=TypeAttack, ["value"]=515}}
    HeroData[5]["soulStones"][3] = {["stoneL"] = {["color"]="b", ["type"]=TypeSpeed, ["value"]=112}, ["stoneR"] = {["color"]="b", ["type"]=TypeDefence, ["value"]=125}}
    HeroData[5]["equip"] = {}


    return HeroData
end


function GetEquip(equipType)
    local equipData = {}
    equipData[EQUIP_BTN_TYPE_HAT] = {}

    equipData[EQUIP_BTN_TYPE_WEAPEN] = {
        [1] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50),
            ["gems"]= getGem("g")},
        [2] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [3] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [4] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [5] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [6] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [7] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [8] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [9] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [10] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 100 + math.random(50)},
        [11] = {["url"]="png/Item/jiejianfang.png", ["quality"]="b", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeAttack, ["typeValue"] = 300 + math.random(50),
            ["gems"]= getGem("b")}}

    equipData[EQUIP_BTN_TYPE_ARMOR] = {
        [1] = {["url"]="png/Item/jiagongdan.png", ["quality"]="b", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeBlood, ["typeValue"] = 1000 + math.random(10)*10,
            ["gems"]= getGem("b")},
        [2] = {["url"]="png/Item/jiafangdan.png", ["quality"]="p", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeBlood, ["typeValue"] = 1200 + math.random(20)*10,
            ["gems"]= getGem("p")},
        [3] = {["url"]="png/Item/jiabaodan.png", ["quality"]="y", ["strengthenLevel"] = math.random(6)-1, ["type"]=TypeBlood, ["typeValue"] = 1400 + math.random(30)*10,
            ["gems"]= getGem("y")}}

    equipData[EQUIP_BTN_TYPE_BELT] = {}

    equipData[EQUIP_BTN_TYPE_MAGIC_WEAPEN] = {}

    return equipData[equipType]
end


function getMaterialData(equipData)

    local materialData = {}
    materialData[1] = {["url"]="png/Item/jiaxuexiao.png", ["count"] = 45}
    materialData[2] = {["url"]="png/Item/jiechusuoyou.png", ["count"] = 63}
    return materialData
end


function GetGemData()
    local gemData = {}
    gemData[1] = {["url"]="png/Item/jiaxuequn.png", ["type"] = TypeAttack, ["value"] = 1900, ["count"]=1, ["id"]=1}
    gemData[2] = {["url"]="png/Item/jiechusuoyou.png", ["type"] = TypeRecover, ["value"] = 1100, ["count"]=2, ["id"]=2}
    gemData[3] = {["url"]="png/Item/jiaxueda.png", ["type"] = TypeAttack, ["value"] = 1400, ["count"]=3, ["id"]=3}
    gemData[4] = {["url"]="png/Item/jiaxuexiao.png", ["type"] = TypeAttack, ["value"] = 2300, ["count"]=4, ["id"]=4}
-- return {}
    return gemData
end

function getGem(q)
    local gem = {}
    local gemNum = nil
    if (q == "g") then
        return nil
    elseif (q == "b") then
        gemNum = math.random(2) - 1
    elseif (q == "p") then
        gemNum = math.random(3) - 1
    elseif (q == "y") then
        gemNum = math.random(4) - 1
    end


    for i=1, gemNum do
        gem[i] = {["url"]="png/Item/jiaxuexiao.png", ["type"]=TypeAttack, ["value"]= 1000 + math.random(1000), ["id"]=4}
    end

    return gem
end

function GetQuickEquip(type)
    local quickEquip = {}
    quickEquip[EQUIP_BTN_TYPE_HAT] = {["url"]="png/Item/jiexuanyun.png", ["quality"]="g", ["strengthenLevel"] = 0, ["type"]=TypeCritDamage, ["typeValue"] = 10 + math.random(3)*10}
    quickEquip[EQUIP_BTN_TYPE_WEAPEN] = {["url"]="png/Item/jiejiangong.png", ["quality"]="g", ["strengthenLevel"] = 0, ["type"]=TypeAttack, ["typeValue"] = 300 + math.random(10)*10}
    quickEquip[EQUIP_BTN_TYPE_ARMOR] = {["url"]="png/Item/jiejianfang.png", ["quality"]="g", ["strengthenLevel"] = 0, ["type"]=TypeDefence, ["typeValue"] = 100 + math.random(5)*10}
    quickEquip[EQUIP_BTN_TYPE_BELT] = {["url"]="png/Item/jiaxueda.png", ["quality"]="g", ["strengthenLevel"] = 0, ["type"]=TypeBlood, ["typeValue"] = 1200 + math.random(3)*100}
    quickEquip[EQUIP_BTN_TYPE_MAGIC_WEAPEN] = {["url"]="png/Item/jiaxuexiao.png", ["quality"]="g", ["strengthenLevel"] = 0, ["type"]=TypeRecover, ["typeValue"] = 400 + math.random(3)*10}
    return quickEquip[type]
end

function GetQuickGem()
    return {["url"]="png/Item/jiaxueda.png", ["type"]=TypeAttack, ["value"]= 1200 + math.random(1000), ["id"]=3}
end




