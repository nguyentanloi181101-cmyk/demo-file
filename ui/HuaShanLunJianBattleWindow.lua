-- ************************************************************************************************************************************
-- DATA SEGMENT 
-- ************************************************************************************************************************************
-- General
kON		= 0
kOFF	= 1
        
local sw = 0
local sh = 0
 
local ANCHOR_TOP          	= 0
local ANCHOR_BOTTOM			= 1 
local ANCHOR_LEFT			= 2
local ANCHOR_RIGHT			= 3
local ANCHOR_CENTER			= 4 
local ANCHOR_TOPLEFT		= 5
local ANCHOR_TOPRIGHT		= 6
local ANCHOR_BOTTOMLEFT		= 7 
local ANCHOR_BOTTOMRIGHT	= 8

local TWEEN_DIR_EASEIN 		= 0
local TWEEN_DIR_EASEOUT		= 1

local TWEEN_DIR_EASEINOUT	= 2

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

-- MESSAGE BOX EVENT CONSTANT DEFINE SEGMENT
MessageboxEvent             = -1

-- ************************************************************************************************************************************
-- CODE SEGMENT 
-- ************************************************************************************************************************************
MaxFloorCount = 15

FloorPositionInfos = {}
FloorPositionInfos[1] = {}
FloorPositionInfos[2] = {}
FloorPositionInfos[3] = {}
FloorPositionInfos[4] = {}
FloorPositionInfos[5] = {}
FloorPositionInfos[6] = {}
FloorPositionInfos[7] = {}
FloorPositionInfos[8] = {}
FloorPositionInfos[9] = {}
FloorPositionInfos[10] = {}
FloorPositionInfos[11] = {}
FloorPositionInfos[12] = {}
FloorPositionInfos[13] = {}
FloorPositionInfos[14] = {}
FloorPositionInfos[15] = {}

FloorPositionInfos[1]["Width"] 				= 491
FloorPositionInfos[1]["Height"] 			= 788
FloorPositionInfos[1]["HeroOffsetX"] 		= 133
FloorPositionInfos[1]["HeroOffsetY"] 		= 606
FloorPositionInfos[1]["BoxOffsetX"] 		= 129
FloorPositionInfos[1]["BoxOffsetY"] 		= 277
FloorPositionInfos[1]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_3_close.png"
FloorPositionInfos[1]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_3_open.png"
FloorPositionInfos[1]["RewardBoxImageWidth1"] = 136
FloorPositionInfos[1]["RewardBoxImageHeight1"] = 122
FloorPositionInfos[1]["RewardBoxImageWidth2"] = 167
FloorPositionInfos[1]["RewardBoxImageHeight2"] = 155
FloorPositionInfos[1]["LeftCloudFlipX"] 	= false
FloorPositionInfos[1]["RightCloudFlipX"] 	= false
FloorPositionInfos[1]["LeftCloudFlipY"] 	= false
FloorPositionInfos[1]["RightCloudFlipY"] 	= false
FloorPositionInfos[1]["CloudScale"]			= 2

FloorPositionInfos[2]["Width"] 				= 576
FloorPositionInfos[2]["Height"] 			= 242
FloorPositionInfos[2]["HeroOffsetX"] 		= 382
FloorPositionInfos[2]["HeroOffsetY"] 		= 60
FloorPositionInfos[2]["BoxOffsetX"] 		= 104
FloorPositionInfos[2]["BoxOffsetY"] 		= -50
FloorPositionInfos[2]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_1_close.png"
FloorPositionInfos[2]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_1_open.png"
FloorPositionInfos[2]["RewardBoxImageWidth1"] = 118
FloorPositionInfos[2]["RewardBoxImageHeight1"] = 102
FloorPositionInfos[2]["RewardBoxImageWidth2"] = 146
FloorPositionInfos[2]["RewardBoxImageHeight2"] = 129
FloorPositionInfos[2]["LeftCloudFlipX"] 	= true
FloorPositionInfos[2]["RightCloudFlipX"] 	= false
FloorPositionInfos[2]["LeftCloudFlipY"] 	= true
FloorPositionInfos[2]["RightCloudFlipY"] 	= false
FloorPositionInfos[2]["LeftCloudOffsetX"] 	= -344
FloorPositionInfos[2]["LeftCloudOffsetY"] 	= -102
FloorPositionInfos[2]["RightCloudOffsetX"] 	= 170
FloorPositionInfos[2]["RightCloudOffsetY"] 	= -155
FloorPositionInfos[2]["CloudScale"]			= 1

FloorPositionInfos[3]["Width"] 				= 528
FloorPositionInfos[3]["Height"] 			= 263
FloorPositionInfos[3]["HeroOffsetX"] 		= 101
FloorPositionInfos[3]["HeroOffsetY"] 		= 128
FloorPositionInfos[3]["BoxOffsetX"] 		= 381
FloorPositionInfos[3]["BoxOffsetY"] 		= -16
FloorPositionInfos[3]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_1_close.png"
FloorPositionInfos[3]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_1_open.png"
FloorPositionInfos[3]["RewardBoxImageWidth1"] = 118
FloorPositionInfos[3]["RewardBoxImageHeight1"] = 102
FloorPositionInfos[3]["RewardBoxImageWidth2"] = 146
FloorPositionInfos[3]["RewardBoxImageHeight2"] = 129
FloorPositionInfos[3]["LeftCloudFlipX"] 	= false
FloorPositionInfos[3]["RightCloudFlipX"] 	= true
FloorPositionInfos[3]["LeftCloudFlipY"] 	= true
FloorPositionInfos[3]["RightCloudFlipY"] 	= false
FloorPositionInfos[3]["LeftCloudOffsetX"] 	= -277
FloorPositionInfos[3]["LeftCloudOffsetY"] 	= -53
FloorPositionInfos[3]["RightCloudOffsetX"] 	= 264
FloorPositionInfos[3]["RightCloudOffsetY"] 	= -96
FloorPositionInfos[3]["CloudScale"]			= 1

FloorPositionInfos[4]["Width"] 				= 543
FloorPositionInfos[4]["Height"] 			= 200
FloorPositionInfos[4]["HeroOffsetX"] 		= 386
FloorPositionInfos[4]["HeroOffsetY"] 		= 87
FloorPositionInfos[4]["BoxOffsetX"] 		= 145
FloorPositionInfos[4]["BoxOffsetY"] 		= -32
FloorPositionInfos[4]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_2_close.png"
FloorPositionInfos[4]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_snow_level_2_open.png"
FloorPositionInfos[4]["RewardBoxImageWidth1"] = 126
FloorPositionInfos[4]["RewardBoxImageHeight1"] = 109
FloorPositionInfos[4]["RewardBoxImageWidth2"] = 157
FloorPositionInfos[4]["RewardBoxImageHeight2"] = 142
FloorPositionInfos[4]["LeftCloudFlipX"] 		= false
FloorPositionInfos[4]["RightCloudFlipX"] 	= true
FloorPositionInfos[4]["LeftCloudFlipY"] 	= true
FloorPositionInfos[4]["RightCloudFlipY"] 	= true
FloorPositionInfos[4]["LeftCloudOffsetX"] 	= -170
FloorPositionInfos[4]["LeftCloudOffsetY"] 	= -77
FloorPositionInfos[4]["RightCloudOffsetX"] 	= 271
FloorPositionInfos[4]["RightCloudOffsetY"] 	= -120
FloorPositionInfos[4]["CloudScale"]			= 1

FloorPositionInfos[5]["Width"] 				= 456
FloorPositionInfos[5]["Height"] 			= 227
FloorPositionInfos[5]["HeroOffsetX"] 		= 102
FloorPositionInfos[5]["HeroOffsetY"] 		= 53
FloorPositionInfos[5]["BoxOffsetX"] 		= 346
FloorPositionInfos[5]["BoxOffsetY"] 		= 15
FloorPositionInfos[5]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[5]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[5]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[5]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[5]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[5]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[5]["LeftCloudFlipX"] 		= false
FloorPositionInfos[5]["RightCloudFlipX"] 	= true
FloorPositionInfos[5]["LeftCloudFlipY"] 	= true
FloorPositionInfos[5]["RightCloudFlipY"] 	= false
FloorPositionInfos[5]["LeftCloudOffsetX"] 	= -302
FloorPositionInfos[5]["LeftCloudOffsetY"] 	= -88
FloorPositionInfos[5]["RightCloudOffsetX"] 	= 113
FloorPositionInfos[5]["RightCloudOffsetY"] 	= -113
FloorPositionInfos[5]["CloudScale"]			= 1

FloorPositionInfos[6]["Width"] 				= 534
FloorPositionInfos[6]["Height"] 			= 170
FloorPositionInfos[6]["HeroOffsetX"] 		= 268
FloorPositionInfos[6]["HeroOffsetY"] 		= 39
FloorPositionInfos[6]["BoxOffsetX"] 		= 61
FloorPositionInfos[6]["BoxOffsetY"] 		= -45
FloorPositionInfos[6]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[6]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[6]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[6]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[6]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[6]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[6]["LeftCloudFlipX"] 		= true
FloorPositionInfos[6]["RightCloudFlipX"] 	= false
FloorPositionInfos[6]["LeftCloudFlipY"] 	= true
FloorPositionInfos[6]["RightCloudFlipY"] 	= true
FloorPositionInfos[6]["LeftCloudOffsetX"] 	= -244
FloorPositionInfos[6]["LeftCloudOffsetY"] 	= -106
FloorPositionInfos[6]["RightCloudOffsetX"] 	= 171
FloorPositionInfos[6]["RightCloudOffsetY"] 	= -149
FloorPositionInfos[6]["CloudScale"]			= 1

FloorPositionInfos[7]["Width"] 				= 503
FloorPositionInfos[7]["Height"] 			= 215
FloorPositionInfos[7]["HeroOffsetX"] 		= 175
FloorPositionInfos[7]["HeroOffsetY"] 		= 109
FloorPositionInfos[7]["BoxOffsetX"] 		= 371
FloorPositionInfos[7]["BoxOffsetY"] 		= -11
FloorPositionInfos[7]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[7]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[7]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[7]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[7]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[7]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[7]["LeftCloudFlipY"] 		= false
FloorPositionInfos[7]["RightCloudFlipX"] 	= false
FloorPositionInfos[7]["LeftCloudFlipX"] 	= true
FloorPositionInfos[7]["RightCloudFlipY"] 	= false
FloorPositionInfos[7]["LeftCloudOffsetX"] 	= -324
FloorPositionInfos[7]["LeftCloudOffsetY"] 	= -70
FloorPositionInfos[7]["RightCloudOffsetX"] 	= -113
FloorPositionInfos[7]["RightCloudOffsetY"] 	= -91
FloorPositionInfos[7]["CloudScale"]			= 1

FloorPositionInfos[8]["Width"] 				= 466
FloorPositionInfos[8]["Height"] 			= 257
FloorPositionInfos[8]["HeroOffsetX"] 		= 365
FloorPositionInfos[8]["HeroOffsetY"] 		= 157
FloorPositionInfos[8]["BoxOffsetX"] 		= 102
FloorPositionInfos[8]["BoxOffsetY"] 		= 4
FloorPositionInfos[8]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_2_close.png"
FloorPositionInfos[8]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_2_open.png"
FloorPositionInfos[8]["RewardBoxImageWidth1"] = 126
FloorPositionInfos[8]["RewardBoxImageHeight1"] = 107
FloorPositionInfos[8]["RewardBoxImageWidth2"] = 150
FloorPositionInfos[8]["RewardBoxImageHeight2"] = 140
FloorPositionInfos[8]["LeftCloudFlipY"] 		= true
FloorPositionInfos[8]["RightCloudFlipX"] 	= false
FloorPositionInfos[8]["LeftCloudFlipX"] 	= true
FloorPositionInfos[8]["RightCloudFlipY"] 	= false
FloorPositionInfos[8]["LeftCloudOffsetX"] 	= 347
FloorPositionInfos[8]["LeftCloudOffsetY"] 	= -93
FloorPositionInfos[8]["RightCloudOffsetX"] 	= 233
FloorPositionInfos[8]["RightCloudOffsetY"] 	= -144
FloorPositionInfos[8]["CloudScale"]			= 1

FloorPositionInfos[9]["Width"] 				= 576
FloorPositionInfos[9]["Height"] 			= 246
FloorPositionInfos[9]["HeroOffsetX"] 		= 140
FloorPositionInfos[9]["HeroOffsetY"] 		= 52
FloorPositionInfos[9]["BoxOffsetX"] 		= 177
FloorPositionInfos[9]["BoxOffsetY"] 		= 29
FloorPositionInfos[9]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[9]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[9]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[9]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[9]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[9]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[9]["LeftCloudFlipY"] 		= false
FloorPositionInfos[9]["RightCloudFlipX"] 	= false
FloorPositionInfos[9]["LeftCloudFlipX"] 	= true
FloorPositionInfos[9]["RightCloudFlipY"] 	= true
FloorPositionInfos[9]["LeftCloudOffsetX"] 	= -244
FloorPositionInfos[9]["LeftCloudOffsetY"] 	= -66
FloorPositionInfos[9]["RightCloudOffsetX"] 	= 171
FloorPositionInfos[9]["RightCloudOffsetY"] 	= -109
FloorPositionInfos[9]["CloudScale"]			= 1

FloorPositionInfos[10]["Width"] 			= 544
FloorPositionInfos[10]["Height"] 			= 182
FloorPositionInfos[10]["HeroOffsetX"] 		= 378
FloorPositionInfos[10]["HeroOffsetY"] 		= 160
FloorPositionInfos[10]["BoxOffsetX"] 		= 139
FloorPositionInfos[10]["BoxOffsetY"] 		= 59
FloorPositionInfos[10]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[10]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[10]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[10]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[10]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[10]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[10]["LeftCloudFlipY"] 		= true
FloorPositionInfos[10]["RightCloudFlipX"] 	= true
FloorPositionInfos[10]["LeftCloudFlipX"] 	= true
FloorPositionInfos[10]["RightCloudFlipY"] 	= false
FloorPositionInfos[10]["LeftCloudOffsetX"] 	= -247
FloorPositionInfos[10]["LeftCloudOffsetY"] 	= -95
FloorPositionInfos[10]["RightCloudOffsetX"] 	= 168
FloorPositionInfos[10]["RightCloudOffsetY"] 	= -138
FloorPositionInfos[10]["CloudScale"]			= 1

FloorPositionInfos[11]["Width"] 			= 568
FloorPositionInfos[11]["Height"] 			= 200
FloorPositionInfos[11]["HeroOffsetX"] 		= 257
FloorPositionInfos[11]["HeroOffsetY"] 		= 174
FloorPositionInfos[11]["BoxOffsetX"] 		= 402
FloorPositionInfos[11]["BoxOffsetY"] 		= 47
FloorPositionInfos[11]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[11]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[11]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[11]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[11]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[11]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[11]["LeftCloudFlipY"] 		= false
FloorPositionInfos[11]["RightCloudFlipX"] 	= false
FloorPositionInfos[11]["LeftCloudFlipX"] 	= true
FloorPositionInfos[11]["RightCloudFlipY"] 	= true
FloorPositionInfos[11]["LeftCloudOffsetX"] 	= -250
FloorPositionInfos[11]["LeftCloudOffsetY"] 	= -93
FloorPositionInfos[11]["RightCloudOffsetX"] 	= 165
FloorPositionInfos[11]["RightCloudOffsetY"] 	= -126
FloorPositionInfos[11]["CloudScale"]			= 1

FloorPositionInfos[12]["Width"] 			= 614
FloorPositionInfos[12]["Height"] 			= 193
FloorPositionInfos[12]["HeroOffsetX"] 		= 459
FloorPositionInfos[12]["HeroOffsetY"] 		= 175
FloorPositionInfos[12]["BoxOffsetX"] 		= 226
FloorPositionInfos[12]["BoxOffsetY"] 		= 57
FloorPositionInfos[12]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_2_close.png"
FloorPositionInfos[12]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_2_open.png"
FloorPositionInfos[12]["RewardBoxImageWidth1"] = 126
FloorPositionInfos[12]["RewardBoxImageHeight1"] = 107
FloorPositionInfos[12]["RewardBoxImageWidth2"] = 150
FloorPositionInfos[12]["RewardBoxImageHeight2"] = 140
FloorPositionInfos[12]["LeftCloudFlipY"] 		= false
FloorPositionInfos[12]["RightCloudFlipX"] 	= true
FloorPositionInfos[12]["LeftCloudFlipX"] 	= true
FloorPositionInfos[12]["RightCloudFlipY"] 	= false
FloorPositionInfos[12]["LeftCloudOffsetX"] 	= -103
FloorPositionInfos[12]["LeftCloudOffsetY"] 	= -107
FloorPositionInfos[12]["RightCloudOffsetX"] 	= 222
FloorPositionInfos[12]["RightCloudOffsetY"] 	= -150
FloorPositionInfos[12]["CloudScale"]			= 1

FloorPositionInfos[13]["Width"] 			= 640
FloorPositionInfos[13]["Height"] 			= 188
FloorPositionInfos[13]["HeroOffsetX"] 		= 237
FloorPositionInfos[13]["HeroOffsetY"] 		= 173
FloorPositionInfos[13]["BoxOffsetX"] 		= 402
FloorPositionInfos[13]["BoxOffsetY"] 		= 57
FloorPositionInfos[13]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[13]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[13]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[13]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[13]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[13]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[13]["LeftCloudFlipY"] 		= true
FloorPositionInfos[13]["RightCloudFlipX"] 	= false
FloorPositionInfos[13]["LeftCloudFlipX"] 	= true
FloorPositionInfos[13]["RightCloudFlipY"] 	= false
FloorPositionInfos[13]["LeftCloudOffsetX"] 	= -228
FloorPositionInfos[13]["LeftCloudOffsetY"] 	= -108
FloorPositionInfos[13]["RightCloudOffsetX"] 	= 187
FloorPositionInfos[13]["RightCloudOffsetY"] 	= -151
FloorPositionInfos[13]["CloudScale"]			= 1

FloorPositionInfos[14]["Width"] 			= 640
FloorPositionInfos[14]["Height"] 			= 176
FloorPositionInfos[14]["HeroOffsetX"] 		= 518
FloorPositionInfos[14]["HeroOffsetY"] 		= 160
FloorPositionInfos[14]["BoxOffsetX"] 		= 234
FloorPositionInfos[14]["BoxOffsetY"] 		= 50
FloorPositionInfos[14]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[14]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[14]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[14]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[14]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[14]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[14]["LeftCloudFlipY"] 		= false
FloorPositionInfos[14]["RightCloudFlipX"] 	= true
FloorPositionInfos[14]["LeftCloudFlipX"] 	= true
FloorPositionInfos[14]["RightCloudFlipY"] 	= false
FloorPositionInfos[14]["LeftCloudOffsetX"] 	= -191
FloorPositionInfos[14]["LeftCloudOffsetY"] 	= -111
FloorPositionInfos[14]["RightCloudOffsetX"] 	= 224
FloorPositionInfos[14]["RightCloudOffsetY"] 	= -154
FloorPositionInfos[14]["CloudScale"]			= 1

FloorPositionInfos[15]["Width"] 			= 640
FloorPositionInfos[15]["Height"] 			= 303
FloorPositionInfos[15]["HeroOffsetX"] 		= 248
FloorPositionInfos[15]["HeroOffsetY"] 		= 257
FloorPositionInfos[15]["BoxOffsetX"] 		= 375
FloorPositionInfos[15]["BoxOffsetY"] 		= 151
FloorPositionInfos[15]["RewardBoxImageSrc1"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_close.png"
FloorPositionInfos[15]["RewardBoxImageSrc2"] = "png/ui/windows/HuaShanLunJianBattleWindow/treasure_box_level_1_open.png"
FloorPositionInfos[15]["RewardBoxImageWidth1"] = 120
FloorPositionInfos[15]["RewardBoxImageHeight1"] = 101
FloorPositionInfos[15]["RewardBoxImageWidth2"] = 145
FloorPositionInfos[15]["RewardBoxImageHeight2"] = 127
FloorPositionInfos[15]["LeftCloudFlipY"] 	= false
FloorPositionInfos[15]["RightCloudFlipX"] 	= false
FloorPositionInfos[15]["LeftCloudFlipX"] 	= true
FloorPositionInfos[15]["RightCloudFlipY"] 	= true
FloorPositionInfos[15]["LeftCloudOffsetX"] 	= -344
FloorPositionInfos[15]["LeftCloudOffsetY"] 	= -102
FloorPositionInfos[15]["RightCloudOffsetX"] 	= 170
FloorPositionInfos[15]["RightCloudOffsetY"] 	= -155
FloorPositionInfos[15]["CloudScale"]			= 1

FirstFloorCloudInfos = {}
FirstFloorCloudInfos[1] = {}
FirstFloorCloudInfos[1]["left"] = {}
FirstFloorCloudInfos[1]["left"]["offsetX"] = -448
FirstFloorCloudInfos[1]["left"]["offsetY"] = -507
FirstFloorCloudInfos[1]["right"] = {}
FirstFloorCloudInfos[1]["right"]["offsetX"]  = 245
FirstFloorCloudInfos[1]["right"]["offsetY"]  = -570

FirstFloorCloudInfos[2] = {}
FirstFloorCloudInfos[2]["left"] = {}
FirstFloorCloudInfos[2]["left"]["offsetX"] = -457
FirstFloorCloudInfos[2]["left"]["offsetY"] = -212
FirstFloorCloudInfos[2]["right"] = {}
FirstFloorCloudInfos[2]["right"]["offsetX"]  = 131
FirstFloorCloudInfos[2]["right"]["offsetY"]  = -280

FirstFloorCloudInfos[3] = {}
FirstFloorCloudInfos[3]["left"] = {}
FirstFloorCloudInfos[3]["left"]["offsetX"] = -444
FirstFloorCloudInfos[3]["left"]["offsetY"] = 60
FirstFloorCloudInfos[3]["right"] = {}
FirstFloorCloudInfos[3]["right"]["offsetX"]  = -38
FirstFloorCloudInfos[3]["right"]["offsetY"]  = -7

--start初始化时创建的，Logout时不需要重置
LeftCloudWidth = 688
LeftCloudHeight = 396
RightCloudWidth = 625
RightCloudHeight = 440
FirstFloorLeftCloudImages = {}
FirstFloorRightCloudImages = {}
HeroButtonViews = {}
RewardBoxButtonViews = {}
CloudLeftImagePosition = {}
CloudRightImagePosition = {}
RewardBoxParticleContainers = {}
FloorBackgrounds = {}
--end

--start需要在logout时重置
HeroDynamicImages = {}
HeroAnimationRoleViews = {}

CurrentNewestFloorIndex = 16
LastRefreshDayFromCreate = 0

--end需要在logout时重置

-- *************************************************
-- Timer Functions
-- *************************************************
-- Timer Data
local TimerNum						= 0
local TimerInterval					= {}
local TimeStamp						= {}
local TimerFunction					= {}
local TimerState					= {}
local TimerUserData					= {}

function TimerInitialization()
	TimerNum = 0
	RegistCoolingDownTimer()
end

function RegistTimerEvent(Interval, EventFunction, UserData)
	TimerInterval[TimerNum] 	= Interval
	TimerFunction[TimerNum]		= EventFunction
	TimeStamp[TimerNum]			= 0
	TimerState[TimerNum]		= kOFF
	TimerUserData[TimerNum]		= UserData
	local oldTimerNum			= TimerNum
	TimerNum 					= TimerNum + 1
	return oldTimerNum
end

function EnableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] = kON
	end
end

function SetTimerInterval(timer, newinterval)
    if timer >= 0 and timer < TimerNum then
		TimerInterval[timer] = newinterval
	end
end

function DisableTimer(timer)
	if timer == nil then
		return
	end
	if timer >= 0 and timer < TimerNum then
		TimerState[timer] 	= kOFF
		TimeStamp[timer]		= 0
	end
end

function TimerUpdate(self, ft)
	for i = 0, TimerNum - 1 do
		if TimerState[i] == kON then
			TimeStamp[i] = TimeStamp[i] + ft
			if TimeStamp[i] >= TimerInterval[i] then
				TimeStamp[i] = 0
				if TimerUserData[i] == nil then
					TimerFunction[i]()
				elseif TimerUserData[i] == "FT" then
					TimerFunction[i](ft)
				else
					TimerFunction[i](TimerUserData[i])
				end
			end	
		end
	end
end


-- *************************************************
-- General Utilities Functions
-- *************************************************

function RectIncludePoint(rectX, rectY, rectW, rectH, pX, pY)
	return (pX >= rectX) and (pX <= rectX + rectW) and (pY >= rectY) and (pY <= rectY + rectH)
end

function RectIntersect(rectAx, rectAy, rectAw, rectAh, rectBx, rectBy, rectBw, rectBh)
    local minx = math.max(rectAx, rectBx)
	local miny = math.max(rectAy, rectBy)
	local maxx = math.min(rectAx+rectAw, rectBx+rectBw)
	local maxy = math.min(rectAy+rectAh, rectBy+rectBh)
	
	if (minx > maxx) or (miny > maxy) then
		return false
	else
		return true
	end
end

function RoundBack(CurrentValue, Increament, MinValue, MaxValue)
	local tmpValue = CurrentValue + Increament
	if tmpValue > MaxValue then
		tmpValue = MinValue
	end
	return tmpValue
end

function lua_string_split(str, split_char)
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

function int(x)
	return x>=0 and math.floor(x) or math.ceil(x)
end

function Normalize2Digit(source)
	if source > 99 or source < 0 then
		return 00
	else
		if source < 10 then
			return "0"..source
		else
			return source
		end
	end
end


-- *************************************************
-- UI Group General Functions
-- *************************************************


function HideGroup()
	thisGroup:setHide(true)
end
function onShow()
	-- if StartResourceAddonCheck(kResourceAddonTypeUI)==false then
	-- 	OnGoBackButtonPressed()
	-- 	return
	-- end
	sendEvent( EVENT_HIDE_DOCK, nil, "UIMainFrame",true)
	sendEvent( EVENT_HIDE_HEADER, nil, "UIMainFrame",true)
	StoneTimerEnableTimer(ActionMainTimer)
	ShowWait( DoRealJobShowFloors, MainWindow)
	
end
function InitsaodangView()
	local lunJianSaodangCountTable = GetDataFromDataCenterByKey("global_setting&&lunJianSaodangRequiredLevel")
	local lunJianSaodangCount
	if lunJianSaodangCountTable == nil then
		lunJianSaodangCountTable = {}
		lunJianSaodangCountTable.value = 999
	end
	lunJianSaodangCount = lunJianSaodangCountTable.value
	if lunJianSaodangCountTable.value == 999 then
		MainWindow_lunjiansaodangview:setHide(true)
	end
end

function DoRealJobShowFloors()
	if ShouldRefreshAllTheWindow() then
		RefreshAllFloor()
		local realOffsetY = MountainCurrOffsetY - MountainMinOffsetY
		BackgroundImageView:setY( BackgourndMinOffsetY )
    	MountainViewContainer:setY( MountainMinOffsetY )
    	MountainCurrOffsetY = MountainMinOffsetY
		BackgourndCurrOffsetY = BackgourndMinOffsetY
		
		--移动对应按钮的位置
		local length = #HeroButtonViews
		local tmpCurrY = 0
		for i=1, length do
			tmpCurrY = HeroButtonViews[i]:getY()
			HeroButtonViews[i]:setY( tmpCurrY-realOffsetY )
			tmpCurrY = RewardBoxButtonViews[i]:getY()
			RewardBoxButtonViews[i]:setY( tmpCurrY-realOffsetY )
		end
	else
		CheckNewFloor()	
	end
	
	CheckRewardBoxStatus()
	RetainImagesNeed()
	
	local currLevel = GetCurrLevel()
	if currLevel==1 then
		ShowFingerGuide( MaxFloorCount )
	end
end

function CheckRewardBoxStatus()
	XCLOG( "Enter CheckRewardBoxStatus")
	local setToOpenStatus = false
	local dataIndex = 0
	for i=1, MaxFloorCount do
		dataIndex = GetDataIndex( i )
		setToOpenStatus = IsRewardGot( dataIndex )
		
		if setToOpenStatus==true then
			XCLOG( "setToOpenStatus : " .. i .. "is true" )
		end
		UpdateRewardBoxStatus( i, setToOpenStatus )
	end
	
end

--把上次释放的
function RetainImagesNeed()
	if HeroDynamicImages~=nil then
		XCLOG( "HeroDynamicImages : " .. json4lua_encode(HeroDynamicImages) )
		local length = #HeroDynamicImages
		local tmpImages = nil
		local imageLength = nil
		for i=1, length do
			tmpImages = HeroDynamicImages[i]
			imageLength = #tmpImages
			for n=1, imageLength do
				thisGroup:RetainDynamicImage( tmpImages[n] )
			end
		end
	end
end

function onHide()
    StopTimerAndTrans()
    OnTrans = false
    thisGroup:ReleaseAllDynamicImage()
    StoneTimerDisableTimer(ActionMainTimer)
    OnClosePanelButtonPressed()
    OnClostRulePanelButtonPressed()
    HideFingerGuide()
end

function onLoad()
	TimerInitialization()
	GeneralInitialization()
    ActionParserInitialization()
    InitsaodangView()
end

HeroAnimationContainers = {}
HeroAnimationDynamicImageViews = {}
CloudLeftImageViews = {}
CloudRightImageViews = {}
RewardBoxImageViews = {}

function GeneralInitialization()
    sw = UI:ScreenWidth()
    sh = UI:ScreenHeight()
    
    --初始化背景高度、位置、最小坐标
    BackgroundImageView = MainWindow_Background
    BackgrondHeight = BackgroundImageView:getHeight()
    BackgourndMinOffsetY = 960 - BackgrondHeight
    BackgourndCurrOffsetY = BackgourndMinOffsetY
    BackgroundImageView:setY( BackgourndMinOffsetY )
    
    --初始化前景（实际显示）的高度、位置、最小坐标
    MountainViewContainer = MainWindow_MountainViewContainer
    MountainViewHeight = MountainViewContainer:getHeight()
    MountainMinOffsetY = 960 - MountainViewHeight
    MountainCurrOffsetY = MountainMinOffsetY
    MountainViewContainer:setY( MountainMinOffsetY )

    BackgroundHeightScale = BackgrondHeight/MountainViewHeight
    
    
    TotalHeight = 0
    local floorLength = #FloorPositionInfos
    for i=1, floorLength do
    	TotalHeight = TotalHeight + FloorPositionInfos[i]["Height"]
    end
    
    SlideViewButton = MainWindow_MountainViewContainer_SlideViewButton
    
    CreateMountainView()
    
    --初始化防守信息面板
    DefenderInfoPanel = MainWindow_DefenderPanelView
    FloorTf = MainWindow_DefenderPanelView_FloorTf
    DefenderNameTf = MainWindow_DefenderPanelView_GuardName
    DefenderLevelTf = MainWindow_DefenderPanelView_GuardLevel
    IconSuccess = MainWindow_DefenderPanelView_IconSuccess
    GuardTeamContainer = MainWindow_DefenderPanelView_GuardTeamContainer
    RewardContainer = MainWindow_DefenderPanelView_RewardContainer
    GetRewardButton = MainWindow_DefenderPanelView_GetRewardButton
    GetRewardButtonLabel = MainWindow_DefenderPanelView_GetRewardButtonContent
    StartBattleButtonContaienr = MainWindow_DefenderPanelView_StartBattleButtonContaienr
    StartBattleButtonLabel = MainWindow_DefenderPanelView_StartBattleBtnContent
	GetRewardButtonLabel:setText( GetMultiLang("ml_GeneralLang&&get_reward") )

    
    --初始化规则面板
    RulePanelView = MainWindow_RulePanelView
    MainWindow_RulePanelView_Title:setText( GetMultiLang("ml_HuaShanLunJianBattleWindow&&rule_title") )
    
    --初始化规则面板
    RulePanelInitialization()

    --初始化连续失败次数
    MaxFailCount = GetGlobalSettingsValueByKey( "huashanMaxFailCount" )
    
    --监听事件
    thisGroup:addListener("NetWork")
	thisGroup:addListenerMsgRange(EVENT_GAME_LOG_OUT, EVENT_GAME_LOG_OUT)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_OK_CALLBACK,EVENT_MESSAGE_OK_CALLBACK)
	thisGroup:addListenerMsgRange(EVENT_MESSAGE_CANCEL_CALLBACK,EVENT_MESSAGE_CANCEL_CALLBACK)
end

function CreateMountainView()
	local currFloorX = 0
	local currFloorY = MountainViewHeight - TotalHeight
	local floorLength = #FloorPositionInfos
	XCLOG( "floorLength : " .. floorLength)
    for i=1, floorLength do
    	currFloorX = 640 - FloorPositionInfos[i]["Width"]
    	AddOneFloorToMountain( i,currFloorX, currFloorY )
    	currFloorY = currFloorY + FloorPositionInfos[i]["Height"]
    end
    
    CloudsInitialization( )
end

function CloudsInitialization( )
	local currFloorX = 0
	local currFloorY = MountainViewHeight - TotalHeight
	local floorLength = #FloorPositionInfos
	XCLOG( "floorLength : " .. floorLength)
    for i=1, floorLength do
    	currFloorX = 640 - FloorPositionInfos[i]["Width"]
    	AddCloudToFloor(MountainViewContainer, i,currFloorX, currFloorY )
    	currFloorY = currFloorY + FloorPositionInfos[i]["Height"]
    end
end

function AddOneFloorToMountain( index,offsetX, offsetY )
	XCLOG( "AddOneFloorToMountain offsetX : " .. offsetX)
	XCLOG( "AddOneFloorToMountain offsetY : " .. offsetY)
	XCLOG( "FloorPositionInfos Width : " .. FloorPositionInfos[index]["Width"])
	XCLOG( "FloorPositionInfos Height : " .. FloorPositionInfos[index]["Height"])
	local rewardBoxImageSrc = FloorPositionInfos[index]["RewardBoxImageSrc1"]
	local rewardBoxWidth = 145
	local rewardBoxHeight = 127
	local backgroundImageSrc = "png/ui/windows/HuaShanLunJianBattleWindow/floor_" .. index .. ".png"
	
	local background = AddImageView(MountainViewContainer, "background", offsetX, offsetY, FloorPositionInfos[index]["Width"], FloorPositionInfos[index]["Height"], false, false, false,backgroundImageSrc , false )
	local heroBaseView = AddView( MountainViewContainer, "heroContainer" , offsetX+FloorPositionInfos[index]["HeroOffsetX"], offsetY+FloorPositionInfos[index]["HeroOffsetY"], 10, 10, false, false )
	local heroButtonView = AddButtonView(MainWindow, tostring(index), offsetX+FloorPositionInfos[index]["HeroOffsetX"]-50, offsetY+FloorPositionInfos[index]["HeroOffsetY"]-100+MountainMinOffsetY, 100, 100, "OnHeroButtonPressed", "", 20, ffffffff, false)
	
	--添加宝箱
	local boxScale = 0.7
	local rewardBoxImageView = AddImageView(MountainViewContainer, "rewardBox", offsetX+FloorPositionInfos[index]["BoxOffsetX"], offsetY+FloorPositionInfos[index]["BoxOffsetY"], rewardBoxWidth, rewardBoxHeight, false, false, false,rewardBoxImageSrc , false )
	--添加宝箱特效
	local particleContainerWidth = rewardBoxWidth
	local particleContainerHeight = rewardBoxHeight
	local rewardBoxParticleContainer = AddView( MountainViewContainer, "boxParticalContainer" , offsetX+FloorPositionInfos[index]["BoxOffsetX"] + (1-boxScale)/2*rewardBoxWidth-25, offsetY+FloorPositionInfos[index]["BoxOffsetY"]+(1-boxScale)/2*rewardBoxHeight+15, 10, 10, false, false )
	local SubContainer = AddView(rewardBoxParticleContainer, "view", 0, 0, rewardBoxWidth, rewardBoxHeight, false, false)
	SubContainer:setRenderScale(2)
	SubContainer:setRenderScaleAnchor(ANCHOR_CENTER)
	local TmpParticle = SubContainer:addControl( "ParticleView" );
	TmpParticle:setTag("boxParticle")
	TmpParticle:setSize(SubContainer:getWidth(),SubContainer:getHeight())
	TmpParticle:setPosition( rewardBoxWidth/2-20, rewardBoxHeight/2-20 )
	TmpParticle:setParticleAciton( "UI-baoxiang01" )
	TmpParticle:setParticleLoop(-1)

	--添加宝箱点击事件
	local rewardBoxButtonView = AddButtonView(MainWindow, tostring(index), offsetX+FloorPositionInfos[index]["BoxOffsetX"], offsetY+FloorPositionInfos[index]["BoxOffsetY"]+MountainMinOffsetY, rewardBoxWidth*boxScale, rewardBoxHeight*boxScale, "OnRewardBoxButtonPressed", "", 20, ffffffff, false)
	
	heroBaseView:setHide(true)
	heroButtonView:setHide(true)
	rewardBoxButtonView:setHide(true)
	rewardBoxParticleContainer:setHide(true)
	heroButtonView:setDefaultClick(false)
	rewardBoxButtonView:setDefaultClick(false)
	
	FloorBackgrounds[index] = background
	HeroAnimationContainers[index] = heroBaseView
	RewardBoxImageViews[index] = rewardBoxImageView
	HeroButtonViews[index] = heroButtonView
	RewardBoxButtonViews[index] = rewardBoxButtonView
	RewardBoxParticleContainers[index] = rewardBoxParticleContainer
end

function UpdateHeroView( index, heroInfo )
--	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&currUser" )
--	XCLOG( "UpdateHeroView CurrUserJson : " .. json )
	
	local currDefenderInfo = PanelHistoryInfos[index]	
	if currDefenderInfo==nil then
		currDefenderInfo = BuildCurrDefenderInfo( index )
		PanelHistoryInfos[index] = currDefenderInfo
	end
	if currDefenderInfo==nil then
		return
	end
	
	--清除原有的英雄信息
	DeleteHeroRoleViewByIndex( index )
	XCLOG( "currDefenderInfo : " .. json4lua_encode(currDefenderInfo) )
	local leaderInfo = currDefenderInfo.user_card[1]
	local heroResID = leaderInfo.heroName
	local scale = 1.3
	local RoleView, actionImgs = CreateRoleViewStandByOnly(HeroAnimationContainers[index], RoleResIDFilter(heroResID), heroResID .. "tag" .. index, false)
	
	RoleView.MainView:setRenderScale( scale )
    RoleView.MainView:setPosition(0-RoleView.FootPosX+10, 0-RoleView.FootPosY-20)
    RoleView.MainView:setEnable(false)
    ShowRoleAction(RoleView, kActionIDStandBy)
    PlayRoleAction(RoleView, kActionIDStandBy, kActionPlayModeRepeat, -1, -1, nil, nil, nil)
    
    HeroAnimationRoleViews[index] = RoleView
    table.insert( HeroDynamicImages, actionImgs )
end

--清除掉单个站立的英雄
function DeleteHeroRoleViewByIndex( index )
	if HeroAnimationRoleViews[index]~=nil then
		DeleteRoleStandByOnly( HeroAnimationContainers[index], HeroAnimationRoleViews[index] )
	end
end

--清除掉所有站立的英雄
function DeleteAllHeroRoleViews()
--	for i=1, MaxFloorCount do
--		DeleteHeroRoleViewByIndex( i )
--	end
	HeroDynamicImages = nil
    HeroDynamicImages = {}
end

function UpdateRewardBoxStatus( index, setToOpen )
	local imageSrc = nil
	local imageWidth = 130
	local imageHeight = 130
	if setToOpen==true then
		imageSrc = FloorPositionInfos[index]["RewardBoxImageSrc2"]
		imageWidth = FloorPositionInfos[index]["RewardBoxImageWidth2"]
		imageHeight = FloorPositionInfos[index]["RewardBoxImageHeight2"]
		RewardBoxImageViews[index]:setPosition( FloorBackgrounds[index]:getX() + FloorPositionInfos[index]["BoxOffsetX"]-20, FloorBackgrounds[index]:getY() + FloorPositionInfos[index]["BoxOffsetY"]-27 )
	else
		imageSrc = FloorPositionInfos[index]["RewardBoxImageSrc1"]
		imageWidth = FloorPositionInfos[index]["RewardBoxImageWidth1"]
		imageHeight = FloorPositionInfos[index]["RewardBoxImageHeight1"]
		RewardBoxImageViews[index]:setPosition( FloorBackgrounds[index]:getX() + FloorPositionInfos[index]["BoxOffsetX"], FloorBackgrounds[index]:getY() + FloorPositionInfos[index]["BoxOffsetY"] )
	end
	thisGroup:RetainImage(imageSrc)
	RewardBoxImageViews[index]:setImage( imageSrc)
	RewardBoxImageViews[index]:setSize( imageWidth, imageHeight )

	local dataIndex = GetDataIndex( index )
	XCLOG( "UpdateRewardBoxStatus currLevel : "  .. GetCurrLevel() )
	XCLOG( "UpdateRewardBoxStatus index : " .. dataIndex )
	if GetCurrLevel()>dataIndex and IsRewardGot(dataIndex)==false then
		--已经打完，未领取
		RewardBoxParticleContainers[index]:setHide(false)
	else
		RewardBoxParticleContainers[index]:setHide(true)
	end
end

function AddCloudToFloor( container, index,offsetX, offsetY )
--	CloudLeftImageViews = {}
--	CloudRightImageViews = {}
	if index>14 then
		return
	end
	local cloudLeftImageSrc = "png/ui/windows/HuaShanLunJianBattleWindow/cloud_1.png"
	local cloudRightImageSrc = "png/ui/windows/HuaShanLunJianBattleWindow/cloud_2.png"
	if index==1 then

		local cloudScale = FloorPositionInfos[index]["CloudScale"]
		local cloudLeftWidth = cloudScale * LeftCloudWidth
		local cloudLeftHeight = cloudScale * LeftCloudHeight
		local cloudRightWidth = cloudScale * RightCloudWidth 
		local cloudRightHeight = cloudScale * RightCloudHeight
		local cloudLeftOffsetX = 0
		local cloudLeftOffsetY = 0
		local cloudRightOffsetX = 0
		local cloudRightOffsetY = 0
		local cloudLength = #FirstFloorCloudInfos
		for i=1 , cloudLength do
			cloudLeftOffsetX = offsetX + FirstFloorCloudInfos[i]["left"]["offsetX"]
			cloudLeftOffsetY = offsetY + FirstFloorCloudInfos[i]["left"]["offsetY"]
			cloudRightOffsetX = offsetX + FirstFloorCloudInfos[i]["right"]["offsetX"]
			cloudRightOffsetY = offsetY + FirstFloorCloudInfos[i]["right"]["offsetY"]
			
			FirstFloorLeftCloudImages[i] = AddImageView(MountainViewContainer, "cloudLeft", cloudLeftOffsetX, cloudLeftOffsetY, cloudLeftWidth, cloudLeftHeight, false, false, false,cloudLeftImageSrc , false )
			FirstFloorRightCloudImages[i] = AddImageView(MountainViewContainer, "cloudRight", cloudRightOffsetX, cloudRightOffsetY, cloudRightWidth, cloudRightHeight, false, false, false,cloudRightImageSrc , false )
		end
		return
	end
	
	local floorWidth = FloorPositionInfos[index]["Width"]
	local floorHeight = FloorPositionInfos[index]["Height"]
	local cloudScale = FloorPositionInfos[index]["CloudScale"]
	local cloudLeftWidth = cloudScale * LeftCloudWidth
	local cloudLeftHeight = cloudScale * LeftCloudHeight
	local cloudRightWidth = cloudScale * RightCloudWidth 
	local cloudRightHeight = cloudScale * RightCloudHeight
	local cloudLeftOffsetX = offsetX + FloorPositionInfos[2]["LeftCloudOffsetX"]
	local cloudLeftOffsetY = offsetY + FloorPositionInfos[2]["LeftCloudOffsetY"]
	local cloudRightOffsetX = offsetX + FloorPositionInfos[2]["RightCloudOffsetX"]
	local cloudRightOffsetY = offsetY + FloorPositionInfos[2]["RightCloudOffsetY"]
	
	
	CloudLeftImageViews[index] = AddImageView(MountainViewContainer, "cloudLeft", cloudLeftOffsetX, cloudLeftOffsetY, cloudLeftWidth, cloudLeftHeight, false, false, false,cloudLeftImageSrc , false )
	CloudRightImageViews[index] = AddImageView(MountainViewContainer, "cloudRight", cloudRightOffsetX, cloudRightOffsetY, cloudRightWidth, cloudRightHeight, false, false, false,cloudRightImageSrc , false )
	CloudLeftImagePosition[index] = {}
	CloudLeftImagePosition[index]["offsetX"] = CloudLeftImageViews[index]:getX()
	CloudLeftImagePosition[index]["offsetY"] = CloudLeftImageViews[index]:getY()
	
	CloudRightImagePosition[index] = {}
	CloudRightImagePosition[index]["offsetX"] = CloudRightImageViews[index]:getX()
	CloudRightImagePosition[index]["offsetY"] = CloudRightImageViews[index]:getY()
end


function CreateFrogs()

end

function onMessageBox(buttonID)
    if MessageboxEvent == 0000 then
        MessageboxEvent = -1
        if buttonID == 1 then
        end
    end
end


function onEvent(msgid, is)
    if msgid == EVENT_GAME_LOG_OUT then
    	LoggedOut = true
    	DeleteAllHeroRoleViews()
		
		CurrentNewestFloorIndex = 16
		LastRefreshDayFromCreate = 0
		
		thisGroup:ReleaseAllDynamicImage()
	    StoneTimerDisableTimer(ActionMainTimer)
	    OnClosePanelButtonPressed()
	    OnClostRulePanelButtonPressed()
	elseif msgid == EVENT_MESSAGE_OK_CALLBACK then
        MessageOKCallBack()
    elseif msgid == EVENT_MESSAGE_CANCEL_CALLBACK then
        MessageCancelCallBack()
    end
end


NewChapterIconViews = {}
--"点击上阵" 标识的呼吸效果
TransIds = {}
function ClickAddImagePlayShow( ft, c, ud )
--	XCLOG( "Enter ClickAddImagePlayShow")
	if NewChapterIconViews~=nil and NewChapterIconViews[ud]~=nil and OnTrans==true then
		local transId = NewChapterIconViews[ud]:setAlphaTrans(255, 0, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", "ClickAddImagePlayHide", ud)
		TransIds[tostring(ud)] = transId
--		XCLOG( "Start Show Image " .. transId )
	end
end

function ClickAddImagePlayHide( ft, c, ud )
	if NewChapterIconViews~=nil and NewChapterIconViews[ud]~=nil and OnTrans==true then
	    local transId = NewChapterIconViews[ud]:setAlphaTrans(0, 255, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", "ClickAddImagePlayShow", ud)
	    TransIds[tostring(ud)] = transId
--	    XCLOG( "Start Hide Image " .. transId )
	end
end

--停止面板中的计时器和缓动，这里主要是指药品上“缺”字的闪动
OnTrans = false
function StopTimerAndTrans()
	for key, value in pairs(TransIds) do
		XCLOG( "Cancel Trans Image " .. value )
		cancelViewAnimation(value)
	end
end


function OpenWindow( windowName,showBlack, addToStack  )
	if addToStack==nil then
		addToStack = true
	end
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( windowName )
	bos:writeBool( showBlack )
    bos:writeBool( addToStack )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView")
end


function OnGoBackButtonPressed( self )
	XCLOG( "Enter OnGoBackButtonPressed")
	sendEvent( EVENT_SHOW_LAST_WINDOW, nil , "UIMainView" )
end


function ChangeBackgroundType( bgType )
	local bos = ByteArrayOutputStream()
    bos:writeInt( bgType )
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_CHANGE_VIEW_BACKGROUND_TYPE, bis, "UIMainView")
end

function OnStartBattleButtonPressed( self )
	if IsInCoolingStatus()==true then
		ShowFloatMessage( GetMultiLang2("ml_HuaShanLunJianBattleWindow&&cooling_down_tip", 1, tostring(MaxFailCount) ), 1 )
		return
	end

	local currLevel = GetCurrLevel()
	local defenderJson = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&currUser" )
--	local defenderInfo = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "UserArchive&&user_formation&&currId");
	local currTeamId = json4lua_decode( json )
	
	--打开战斗界面
	local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BattleMainFrame" )
    bos:writeBool(false)
    bos:writeBool(false)
    local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_OPEN_VIEW, bis, "UIMainFrame",true)
	
--	local bos = ByteArrayOutputStream()
--	bos:writeUTF8( thisGroup:getID() )
--	bos:writeInt(EVENT_SHOW_BLACK_SCREEN_COMPLETE)
--	local bis = OutputStreamToInputStream( bos )
--	sendEvent( EVENT_SHOW_BLACK_SCREEN, bis ,"BlackScreen", true)
	--将数据传给战斗模块
	local bos2 = ByteArrayOutputStream()
    bos2:writeUTF8( tostring(currLevel) )
    bos2:writeUTF8( 0 )
	bos2:writeUTF8( defenderJson )
	bos2:writeBool( false )
	bos2:writeInt( currTeamId )
	bos2:writeBool( false )
    local bis2 = OutputStreamToInputStream( bos2 )
	sendEvent( EVENT_SETUP_HUASHANLUNJIAN_BATTLE_INFO, bis2, "BattleMainFrame")
	
	--隐藏UIMainView上的当前面板
	sendEvent( EVENT_HIDE_CURRENT_WINDOW, nil , "UIMainView" )
end

function OnHeroButtonPressed( self )
	local defenderJson = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission" )
	XCLOG( "defenderJson : " .. defenderJson)
	XCLOG( "OnHeroButtonPressed  button : " .. self:getTag() )
	local buttonTag = self:getTag()
	ShowDefenderPanel( tonumber(buttonTag) )
end

function OnRewardBoxButtonPressed( self )
	XCLOG( "OnRewardBoxButtonPressed  button : " .. self:getTag() )
	local buttonTag = self:getTag()
	ShowDefenderPanel( tonumber(buttonTag) )
end
-- *************************************************
-- 对手信息相关逻辑
-- *************************************************
PanelHistoryInfos = {}		--因为数据里只保存了当前攻击对象的详细信息，所以之前的信息要保存下来
CurrentSelectedFloorIndex = 15
function ShowDefenderPanel( index )
	XCLOG( "ShowDefenderPanel indexm : " ..  index )
	local currLevel = GetCurrLevel()
	XCLOG( "ShowDefenderPanel currLevel : " .. currLevel)
	GuardTeamContainer:deleteAllSubView()
	local dataIndex = GetDataIndex( index )
	CurrentSelectedFloorIndex = index
	local currDefenderInfo = PanelHistoryInfos[index]	
	if currDefenderInfo==nil and dataIndex==currLevel then
		currDefenderInfo = BuildCurrDefenderInfo( index )
		PanelHistoryInfos[index] = currDefenderInfo
	end
	
	XCLOG( "currDefenderInfo : " .. json4lua_encode(currDefenderInfo) )
	if currDefenderInfo==nil then
		ShowFloatMessage( GetMultiLang("ml_HuaShanLunJianBattleWindow&&no_opponent_tip"), 1 )
		return
	end
	
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&player_info&&customName")
	local myName = json4lua_decode( json )	
	FloorTf:setText( tostring(MaxFloorCount-index+1) )
	local channelId = getChannel()
	--channelId = CHANNEL_ANDROID_USA         --测试
	if channelId == CHANNEL_ANDROID_USA or channelId == CHANNEL_APPSTORE_EN or channelId == CHANNEL_ANDROID_EN_M50 or channelId == CHANNEL_IOS_EN_M50 or channelId == CHANNEL_ANDROID_EN_KH or channelId == CHANNEL_IOS_ENUS or channelId == CHANNEL_ANDROID_ENUS then
		FloorTf:setX(450)
	end

	if myName==currDefenderInfo.customName then
		DefenderNameTf:setText( GetMultiLang("ml_HuaShanLunJianBattleWindow&&shadow") )
	else
		if currDefenderInfo.zone~=nil then
			DefenderNameTf:setText( GetMultiLang2("ml_HuaShanLunJianBattleWindow&&zone",2,currDefenderInfo.zone,currDefenderInfo.customName ) )
		else
			DefenderNameTf:setText( currDefenderInfo.customName )
		end
	end
	
	DefenderLevelTf:setText( tostring(currDefenderInfo.level) )

	BuildeDefenderTeamView( index )
	BuildRewardView( index )
	
	UpdateStartBattleButtonStatus()
	
	MainWindow_BGMask:setHide(false)
	DefenderInfoPanel:setHide(false)
	
	DisableHeroAndBoxButtons()
	HideFingerGuide()
end

--刷新“我要挑战”按钮的状态
function UpdateStartBattleButtonStatus( dataIndex, currLevel )
	--判断是否已经通过此关
	if currLevel==nil then
		currLevel = GetCurrLevel()
	end
	
	if dataIndex==nil then
		dataIndex = GetDataIndex( CurrentSelectedFloorIndex )
	end
	
	if currLevel==dataIndex then
		--未通关
		GetRewardButton:setHide( true )
		GetRewardButtonLabel:setHide( true )
		StartBattleButtonContaienr:setHide( false )
		StartBattleButtonLabel:setHide(  false  )
		if IsInCoolingStatus()==true then
			StartBattleButtonContaienr:enableBrightnessDecay(0.4)
			StartCoolingCountDown()
			OnCoolingCountDownAnimation()
		else
			StartBattleButtonContaienr:enableBrightnessDecay(1)
			StopCoolingCountDown()
			StartBattleButtonLabel:setText( GetMultiLang("ml_HuaShanLunJianBattleWindow&&challenge"))
		end
		MainWindow_DefenderPanelView_GuardTeamContainer:enableBrightnessDecay(1)
		IconSuccess:setHide( true )
	elseif IsRewardGot(dataIndex)==false then
		--已通关未领奖励
		GetRewardButton:setHide( false )
		GetRewardButtonLabel:setHide( false )
		StartBattleButtonContaienr:setHide( true )
		StartBattleButtonLabel:setHide(  true  )
		MainWindow_DefenderPanelView_GuardTeamContainer:enableBrightnessDecay(0.4)
		IconSuccess:setHide( false )
	else
		--已通关已领奖励
		GetRewardButton:setHide( true )
		GetRewardButtonLabel:setHide( true )
		StartBattleButtonContaienr:setHide( true )
		StartBattleButtonLabel:setHide( true )
		MainWindow_DefenderPanelView_GuardTeamContainer:enableBrightnessDecay(0.4)
		IconSuccess:setHide( false )
	end
end

function OnClosePanelButtonPressed( self )
	--关掉面板时，要开启所有英雄和宝箱的点击事件
	EnableHeroAndBoxButtons()
	StopCoolingCountDown()
	MainWindow_BGMask:setHide(true)
	DefenderInfoPanel:setHide(true)
end

function BuildCurrDefenderInfo( index )
	local dataIndex = GetDataIndex( index )
	if dataIndex<1 then
		dataIndex = 1
	end
	
	local defenderInfo = nil
	
	local currLevel = GetCurrLevel()
	
	XCLOG( "dataIndex : " .. dataIndex )
	XCLOG( "currLevel : " ..  currLevel )
	if dataIndex==currLevel then
		defenderInfo = {}
		json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&currUser" )
		XCLOG( "currUser : " .. json )
		local info = json4lua_decode( json )
		defenderInfo.level = info.player_info.level
		defenderInfo.customName = info.player_info.customName
		defenderInfo.zone = info.zone
		
		--按照对手当前队伍信息决定显示顺序
		if info.user_formation~=nil and info.user_formation.data~=nil then
			local currTeamIds = info.user_formation.data[1]
			if info.user_card~=nil then
				local tmpCardId = nil
				local tmpCardInfo = nil
				local tmpCardXMLInfo = nil
				defenderInfo.user_card = {}
				XCLOG( "user_card_info : " .. json4lua_encode( info.user_card ))
				for i=1,5 do
					tmpCardId = tostring( currTeamIds[i] )
					XCLOG( "tmpCardId : " .. tmpCardId)
					tmpCardInfo = info.user_card[tmpCardId]
					if tmpCardInfo~=nil and tmpCardInfo.cardId~=nil then
						XCLOG( "tmpCardInfo : " .. json4lua_encode( tmpCardInfo) )
						json = DataCenterGetUserArchiveObjectString( "card_base&&" .. tmpCardInfo.cardId )
						tmpCardXMLInfo = json4lua_decode( json )
						
						tmpCardInfo.heroName = tmpCardXMLInfo.resID;
						tmpCardInfo.elementAttr = tmpCardXMLInfo.elementAttr
						tmpCardInfo.starLevel = tmpCardXMLInfo.starLevel
						tmpCardInfo.maxStarLevel = tmpCardXMLInfo.maxStarLevel
						tmpCardInfo.talent = tmpCardXMLInfo.talent
						
						table.insert( defenderInfo.user_card, tmpCardInfo )
					end
				end
			end
		end
	else
		if dataIndex<currLevel then
			json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&defenders" )
			XCLOG( "defenderInfos : " .. json)
			local defenderInfos = json4lua_decode( json )
			local tmpDefenderInfo = defenderInfos[tostring(dataIndex)]
			XCLOG( "defenderInfo : " .. json4lua_encode(tmpDefenderInfo) )
			defenderInfo= {}
			defenderInfo.level = tmpDefenderInfo.level
			defenderInfo.customName = tmpDefenderInfo.customName
			defenderInfo.zone = tmpDefenderInfo.zone
			defenderInfo.user_card = {}
			
			local defenderCards = tmpDefenderInfo.cards
			local tmpCardId = nil
			local tmpCardXMLInfo = nil
			local tmpCardInfo = nil
			for i=1, 5 do
				tmpCardId = defenderCards[i]
				if tmpCardId~=nil then
					XCLOG( "tmpCardId : " .. tmpCardId )
					json = DataCenterGetUserArchiveObjectString( "card_base&&" .. tmpCardId )
					tmpCardXMLInfo = json4lua_decode( json )
					tmpCardInfo = {}
					tmpCardInfo.heroName = tmpCardXMLInfo.resID;
					tmpCardInfo.elementAttr = tmpCardXMLInfo.elementAttr
					tmpCardInfo.starLevel = tmpCardXMLInfo.starLevel
					tmpCardInfo.maxStarLevel = tmpCardXMLInfo.maxStarLevel
					tmpCardInfo.talent = tmpCardXMLInfo.talent
					
					table.insert( defenderInfo.user_card, tmpCardInfo )
				end
				
			end
		end
	end
	return defenderInfo
end

function BuildeDefenderTeamView( index )
	GuardTeamContainer:deleteAllSubView()
	local TeamListOffsetX = 0
	local TeamListOffsetY = 0
	local TeamListGapX = 1
	local TeamListGapY = 0
	local TeamItemWidth = 105
	local TeamItemHeight = 105
	local currDefenderTeamInfo = PanelHistoryInfos[index].user_card
	local currTeamLength = #currDefenderTeamInfo
	XCLOG( "currDefenderTeamInfo : " .. json4lua_encode( currDefenderTeamInfo ))
	for i=1,currTeamLength do
		AddItemToTeamList( GuardTeamContainer, currDefenderTeamInfo[i], i, TeamListOffsetX, TeamListOffsetY, TeamItemWidth, TeamItemHeight )
		TeamListOffsetX = TeamListOffsetX + TeamItemWidth + TeamListGapX
	end
end

function AddItemToTeamList( container, itemInfo,itemIndex,listOffsetX, listOffsetY, itemWidth, itemHeight )
	local BaseView = AddView( container, itemIndex, listOffsetX, listOffsetY, itemWidth, itemHeight, true, false )
	local BgImageUrlStartPart = "png/ui/frames/"
	local BgImageUrlEndPart = "_bg.png"
	local MaskImageUrlStartPart = "png/ui/frames/"
	local MaskImageUrlEndPart = "_frame.png"
	local ButtonView = nil
	if itemInfo~=nil then
		XCLOG("ok in sssyyy AddItemToTeamList itemInfo:" .. tostring(json4lua_encode(itemInfo)))
		local HeroImageSrc = "png/role/" .. RoleResIDFilter(itemInfo.heroName) .. "/portrait/" .. "3.png"
		local qualityTypeBGUrl, qualityTypeFrameUrl = GetCardFrameByQuality( itemInfo.talent )
		AddImageView(BaseView, "bg", 3, 3, 100, 100, false, false, false, qualityTypeBGUrl )
		AddImageView(BaseView, "headerImage", 4, 4, 97, 97, false, false, false,HeroImageSrc  )
		AddImageView(BaseView, "mask", 0, 0, itemWidth, itemHeight, false, false, false, qualityTypeFrameUrl )
		AddImageView(BaseView, "elementType", 4, 4, 17, 17, false, false, false, "png/ui/icons/element_" .. CARD_ELEMENT_DICT[itemInfo.elementAttr] .. ".png")

		local HeroKungfuInteralIcon = CreateHeroPracticeInternalBadgeImages(BaseView, "kungfu", 22, 3, 19, 19)

		local kungfuAwake = 1
		if itemInfo.kungfu ~= nil then
			kungfuAwake = itemInfo.kungfu.awake
		end
	    SetHeroPracticeInternalBadgeImages(HeroKungfuInteralIcon, kungfuAwake)

		local bottomView = AddView( BaseView, "bottomView", 0, 88, 105, 19, true, false )
		AddHeroStarsToContainer( bottomView, itemInfo  )
--	else
--		AddImageView(BaseView, "bg", 0, 0, itemWidth, itemHeight, false, false, false, "png/ui/frames/hero_frame_empty.png")
--		local tmpButtonView = AddButtonView(BaseView, "button", 0, 0, itemWidth, itemHeight, "OnTeamCellPressed", "", 0, 0, false, "", "", "")
--		tmpButtonView:setDefaultClick(false)
	end
end

function AddHeroStarsToContainer( containerView, itemInfo )
	XCLOG( "Enter AddHeroStarsToContainer")
	containerView:deleteAllSubView()
	local containerWidth = containerView:getWidth()
	local containerHeight = containerView:getHeight()
	
	local currStarLevel = itemInfo.starLevel 
	local maxStarLevel = itemInfo.maxStarLevel 
	local starImagesWidth
	local startImageWidth = 18
	if maxStarLevel > 5 then
		starImagesWidth = 5 * startImageWidth
	else
		starImagesWidth = maxStarLevel * startImageWidth
	end
	
	local currStarX =  int( ( containerWidth - starImagesWidth ) / 2 )
	
	if currStarLevel < 6 then
		if maxStarLevel > 5 then
			maxStarLevel = 5
		end
		for i=1, currStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
			currStarX = currStarX + 18
		end
	
		for i=currStarLevel+1, maxStarLevel do
			AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/big_star_off.png" )
			currStarX = currStarX + 18
		end
	else
		currStarLevel = currStarLevel - 5 
		for i=1,5 do
			if i <= currStarLevel then
				AddImageView(containerView, "herostar", currStarX, -7, 25, 26, false, false, false,"png/ui/icons/big_star_on.png" )
				currStarX = currStarX + 18
			else
				AddImageView(containerView, "herostar", currStarX, 0, 18, 19, false, false, false,"png/ui/icons/small_star_1.png" )
				currStarX = currStarX + 18
			end
		end
	end

	
	
	
end


function BuildRewardView( index )
	RewardContainer:deleteAllSubView()
	local dataIndex = GetDataIndex( index )
	local json = DataCenterGetUserArchiveObjectString( "map_lunjian&&" .. dataIndex .. "&&rewards")
	local info = json4lua_decode( json )
	local rewardInfos = {}
	for key, value in pairs(info) do
		table.insert( rewardInfos, value )
	end
	XCLOG( "rewardInfos : " .. json4lua_encode(rewardInfos) )
	local sortFunc = function(a,b) return a.id<b.id end 
	table.sort( rewardInfos, sortFunc )
	local length = #rewardInfos
	
	local itemWidth = 91
	local itemHeight = 91
	local rewardGapX = 5
	local currOffsetX = 0
	local tmpItemInfo = nil
	local tmpItemType = nil
	local tmpItemIcon = nil
	local tmpRewardInfo = nil
	local tmpRewardId = nil
	local currOffsetY = 0
	
	local rewardIsGot = IsRewardGot( dataIndex )
	
	--显示普通奖励
	for i=1, length do
		tmpRewardInfo = rewardInfos[i]
		tmpRewardId = tmpRewardInfo.id
		json = DataCenterGetUserArchiveObjectString( "item_base&&" .. tmpRewardId .. "&&type" );
		tmpItemType = json4lua_decode( json )
		json = DataCenterGetUserArchiveObjectString( "item_base&&" .. tmpRewardId .. "&&icon" );
		tmpItemIcon = json4lua_decode( json )
		AddImageView( RewardContainer, "rewardIconBg" .. i , currOffsetX, currOffsetY, itemWidth, itemHeight, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png" )
		AddImageView( RewardContainer, "rewardItemImage" .. i , currOffsetX+10, currOffsetY+10, 72, 72, false, false, false, ITEM_TYPE_TO_RES_PATH[tmpItemType] .. tmpItemIcon )
		AddLabelView( RewardContainer, "rewardCount" .. i  , currOffsetX-27, currOffsetY, 110, 25, AlignRight, "Default-20", 20, ffffffff, false, "x" .. tmpRewardInfo.value )
		AddButtonView( RewardContainer,tmpRewardId , currOffsetX, currOffsetY, itemWidth, itemHeight, "OnRewardItemPressed" , "", 10, ffffffff, false, "", "", "", 1)
		currOffsetX = currOffsetX + itemWidth + rewardGapX
	end
	
	
	--如果已经领过奖励，显示奖励，如果没有则显示问号
	if rewardIsGot==true then
		local json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&rewards&&" .. dataIndex )
		local rewardInfo = json4lua_decode( json )
		local tmpRewardId = rewardInfo.id
		
		json = DataCenterGetUserArchiveObjectString( "item_base&&" .. tmpRewardId .. "&&type" );
		tmpItemType = json4lua_decode( json )
		json = DataCenterGetUserArchiveObjectString( "item_base&&" .. tmpRewardId .. "&&icon" );
		tmpItemIcon = json4lua_decode( json )
		AddImageView( RewardContainer, "rewardIconBg"  , currOffsetX, currOffsetY, itemWidth, itemHeight, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png" )
		AddImageView( RewardContainer, "rewardItemImage" , currOffsetX+10, currOffsetY+10, 72, 72, false, false, false, ITEM_TYPE_TO_RES_PATH[tmpItemType] .. tmpItemIcon )
		AddLabelView( RewardContainer, "rewardCount"   , currOffsetX-27, currOffsetY, 110, 25, AlignRight, "Default-20", 20, ffffffff, false, "x" .. rewardInfo.value )
		AddButtonView( RewardContainer,tmpRewardId , currOffsetX, currOffsetY, itemWidth, itemHeight, "OnRewardItemPressed" , "", 10, ffffffff, false, "", "", "", 1)
	else
		AddImageView( RewardContainer, "rewardIconBg"  , currOffsetX, currOffsetY, itemWidth, itemHeight, false, false, false, "png/ui/windows/EquipmentWindow/soul_container.png" )
		AddImageView( RewardContainer, "iconQuestionMark"  , currOffsetX+26, currOffsetY+23, 38, 55, false, false, false, "png/ui/icons/icon_question_mark.png" )
		AddLabelView( RewardContainer, "rewardDes"   , currOffsetX, currOffsetY+itemHeight+5, itemWidth, 25, AlignCenter, "Default-20", 20, ffffffff, false, GetMultiLang("ml_HuaShanLunJianBattleWindow&&mistery") )	
	end
end

function OnGetRewardButtonPressed( self )
	RequestGetReward( CurrentSelectedFloorIndex )
end

function RequestGetReward( index )
	local dataIndex = GetDataIndex( CurrentSelectedFloorIndex )
	local DataTable = {}
	DataTable[1] = "Battle.drawLunjianReward"
	DataTable[2] = {dataIndex}
	paraTableJsonStr = json4lua_encode( DataTable )
	XCLOG( "Json For Send : " .. paraTableJsonStr )
	sendBackEndRequest(thisGroup, paraTableJsonStr, "OnRequestGetRewardComplete", 1)
end

function OnRequestGetRewardComplete( event, is )

	local errorCode = is:readInt()
	local ud = is:readInt()
	local dataStr = is:readUTF8()
	
	if errorCode~=0 then
		ShowErrorCodeMessage( errorCode )
		return
	end
	
	local info = json4lua_decode( dataStr )
	local lunjianJson = json4lua_encode( info.lunjian )
	local rewardsJson = json4lua_encode( info.rewards )
	
	--改变论剑数据
	DataCenterUpdateUserArchiveObject( "UserArchive&&lunjian_mission",lunjianJson )
	
	--显示奖励
	local rewardsInfo = json4lua_decode( rewardsJson )
	local rewardsInfoRebuilt = {}
	local tmpReward = nil
	for key,value in pairs( rewardsInfo ) do
		tmpReward = {}
		tmpReward["id"] = key
		tmpReward["value"] = tonumber(value)
		rewardsInfoRebuilt[key] = tmpReward
	end
	local bos = ByteArrayOutputStream()
	bos:writeUTF8( json4lua_encode(rewardsInfoRebuilt) )
	local bis = OutputStreamToInputStream( bos )
	sendEvent( EVENT_SEND_REWARDS_LIST, bis ,"ShowRewardsWindow" )
	
	--隐藏领奖按钮
	GetRewardButton:setHide( true )
	GetRewardButtonLabel:setHide( true )
	--把对应的箱子变空
	UpdateRewardBoxStatus( CurrentSelectedFloorIndex, true )
	BuildRewardView( CurrentSelectedFloorIndex )
end

-- *************************************************
-- 规则面板相关逻辑
-- *************************************************
RuleContentKeys = {}
RuleContentKeys[1] = "rule_1"
RuleContentKeys[2] = "rule_2"
RuleContentKeys[3] = "rule_3"
RuleContentKeys[4] = "rule_4"
RuleContentKeys[5] = "rule_5"
RuleContentKeys[6] = "rule_6"

RuleContentColors = {}
RuleContentColors[1] = "ffe1ae17"
RuleContentColors[2] = "ffe1ae17"
RuleContentColors[3] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[4] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[5] = FONT_COLOR_TOOTH_WHITE
RuleContentColors[6] = FONT_COLOR_TOOTH_WHITE

function RulePanelInitialization()
	local tmpKey = nil
	local tmpColor = nil
	local tmpContent = nil
	local length = #RuleContentKeys
	for i=1, length do
		tmpKey = RuleContentKeys[i]
		tmpColor = RuleContentColors[i]
		tmpContent = GetMultiLang( "ml_HuaShanLunJianBattleWindow&&" .. tmpKey )
		MainWindow_RulePanelView_RuleRichText:rtAppendText( tmpContent, "Default-24", 24, tmpColor  )
	end
end

function OnRuleButtonPressed( self )
	MainWindow_BGMask:setHide(false)
	RulePanelView:setHide( false )
	DisableHeroAndBoxButtons()
	HideFingerGuide()
end

function OnClostRulePanelButtonPressed( self )
	MainWindow_BGMask:setHide(true)
	RulePanelView:setHide( true )
	EnableHeroAndBoxButtons()
end
-- *************************************************
-- 滑动相关逻辑
-- *************************************************
function OnSlideScreen( button, value, currY )
	XCLOG( "value : " .. value)
	XCLOG( "currY : " .. currY)
	
	--设置前景的新位置
	local newOffsetY = MountainCurrOffsetY-value
	if newOffsetY<=MountainMinOffsetY then
		newOffsetY = MountainMinOffsetY
	end
	if newOffsetY>0 then
		newOffsetY = 0
	end
	XCLOG( "PreBG newOffsetY : " .. newOffsetY)
	local realOffsetY = MountainCurrOffsetY - newOffsetY
	MountainViewContainer:setY( newOffsetY )
	MountainCurrOffsetY = newOffsetY
	
	--设置背景的新位置
	local newOffsetY = BackgourndCurrOffsetY - value*BackgroundHeightScale
	if newOffsetY<=BackgourndMinOffsetY then
		newOffsetY = BackgourndMinOffsetY
	end
	if newOffsetY>0 then
		newOffsetY = 0
	end
	XCLOG( "BG newOffsetY : " .. newOffsetY)
	
	BackgroundImageView:setY( newOffsetY )
	BackgourndCurrOffsetY = newOffsetY
	
	--移动对应按钮的位置
	local length = #HeroButtonViews
	local tmpCurrY = 0
	for i=1, length do
		tmpCurrY = HeroButtonViews[i]:getY()
		HeroButtonViews[i]:setY( tmpCurrY-realOffsetY )
		tmpCurrY = RewardBoxButtonViews[i]:getY()
		RewardBoxButtonViews[i]:setY( tmpCurrY-realOffsetY )
	end
	
	--滑动时隐藏掉小手
	if value~=0 then
		HideFingerGuide()	
	end
end

-- *************************************************
-- 控制显示新的一层
-- *************************************************

function ShouldRefreshAllTheWindow()
	local flag = false
	--是否过了一天
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&create_days" )
	XCLOG( " create_days : " .. json )
	local daypassed = json4lua_decode( json )
	if daypassed>LastRefreshDayFromCreate then
		flag = true
		LastRefreshDayFromCreate = daypassed
	end
	--是否曾经Logout过
	if LoggedOut==true then
		flag = true
		LoggedOut = false
	end
	
	return flag
end

function RefreshAllFloor()
	--判断是否有新层可以显示
	local currLevel = GetCurrLevel()
	
	PanelHistoryInfos = nil
	PanelHistoryInfos = {}
	
	--显示当前等级之下的英雄
	if currLevel>MaxFloorCount then
		currLevel = MaxFloorCount
	end
	XCLOG( "RefreshAllFloor currLevel : " .. currLevel )
	for i=1, currLevel do
		XCLOG( "RefreshAllFloor : " .. i )
		PanelHistoryInfos[i] = BuildCurrDefenderInfo( i )
		ShowFloor( MaxFloorCount-i+1 )
	end
	
	for i=currLevel+1, MaxFloorCount do
		XCLOG( "RefreshAllFloor Hide : " .. i )
		HideFloor( MaxFloorCount-i+1 )
	end
end

function CheckNewFloor()
	--判断是否有新层可以显示
	local currLevel = GetCurrLevel()
	XCLOG( "CheckNewFloor currLevel: " .. currLevel )
	XCLOG( "CheckNewFloor CurrentNewestFloorIndex : " .. CurrentNewestFloorIndex )
	if currLevel>MaxFloorCount then
		currLevel = MaxFloorCount
	end
	
	local dataFloorIndex = MaxFloorCount-currLevel+1
	
	if dataFloorIndex<CurrentNewestFloorIndex then
		--需要显示新的Floor
		XCLOG( "dataFloorIndex : " .. dataFloorIndex)
		ShowFloor( dataFloorIndex,true )
		CurrentNewestFloorIndex = dataFloorIndex
	end
end

function ShowFloor( index,useTrans )
	XCLOG( "ShowFloor index : " .. index )
	HeroAnimationContainers[index]:setHide(false)
	HeroButtonViews[index]:setHide(false)
	RewardBoxButtonViews[index]:setHide(false)
	UpdateHeroView(index)
	if index~=1 then
		HideCloud( index, useTrans )
	else
		HideFirstFloorCloud( useTrans )
	end
end

function HideFloor( index )
	HeroAnimationContainers[index]:setHide(true)
	HeroButtonViews[index]:setHide(true)
	RewardBoxButtonViews[index]:setHide(true)
	if index~=1 then
		ShowCloud( index )
	else
		ShowFirstFloorCloud()
	end
end

function HideCloud( index , useTrans )
	XCLOG( "Hide Cloude : " .. index )
	if CloudLeftImageViews[index]==nil then
		return
	end
	if useTrans==true then
		local transDuration = 2
		local transDelay = 0
		CurrentHideCloudIndex = index
		CloudLeftImageViews[index]:setValueTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "OnHideLeftCloudAnimation", "OnHideCloudAnimationComplete", 0)
		CloudRightImageViews[index]:setValueTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "OnHideRightCloudAnimation", "OnHideCloudAnimationComplete", 0)
		
		local leftCloudWidth = CloudLeftImageViews[index]:getWidth()
		local leftCloudOffsetY = CloudLeftImageViews[index]:getY()
		local rightCloudWidth = CloudRightImageViews[index]:getWidth()
		local rightCloudOffsetY = CloudRightImageViews[index]:getY()
		CloudLeftImageViews[index]:setPositionTrans( CloudLeftImageViews[index]:getX(), leftCloudOffsetY, -640, leftCloudOffsetY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "", "", 0)
		CloudRightImageViews[index]:setPositionTrans( CloudRightImageViews[index]:getX(), rightCloudOffsetY, 640, rightCloudOffsetY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "", "", 0)
	else
		if CloudLeftImageViews[index]~=nil then
			CloudLeftImageViews[index]:setHide(true)
			CloudRightImageViews[index]:setHide(true)		
		end
	end
	
end

function OnHideLeftCloudAnimation( ft, alpha )
	XCLOG( " OnHideLeftCloudAnimation alpha : " ..  alpha )
	CloudLeftImageViews[CurrentHideCloudIndex]:setFillColorA( alpha )
end

function OnHideRightCloudAnimation( ft, alpha )
	XCLOG( " OnHideRightCloudAnimation alpha : " ..  alpha )
	CloudRightImageViews[CurrentHideCloudIndex]:setFillColorA( alpha )
end

function OnHideCloudAnimationComplete()
	CloudLeftImageViews[CurrentHideCloudIndex]:setHide(true)
	CloudRightImageViews[CurrentHideCloudIndex]:setHide(true)
end

function ShowCloud( index )
	if CloudLeftImageViews[index]~=nil then
		CloudLeftImageViews[index]:setPosition( CloudLeftImagePosition[index]["offsetX"], CloudLeftImagePosition[index]["offsetY"] )
		CloudRightImageViews[index]:setPosition( CloudRightImagePosition[index]["offsetX"], CloudRightImagePosition[index]["offsetY"] )
		
		CloudLeftImageViews[index]:setHide(false)
		CloudRightImageViews[index]:setHide(false)	
	end
end

function HideFirstFloorCloud( useTrans )
	if useTrans==true then
		local transDuration = 2
		local transDelay = 0
		FirstFloorLeftCloudImages[1]:setValueTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "OnHideFirstFloorCloudAnimation", "OnHideFirstFloorCloudComplete", 0)
--		FirstFloorRightCloudImages[1]:setValueTrans(0, 255, TWEEN_TYPE_QUAD, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "OnHideFirstFloorCloudAnimation", "OnHideCloudAnimationComplete", 0)
		local transDuration = 2
		local transDelay = 0
		local leftCloudWidth = nil
		local leftCloudOffsetY = nil
		local rightCloudWidth = nil
		local rightCloudOffsetY = nil
		local length = #FirstFloorRightCloudImages
		for i=1, length do
			local leftCloudOffsetX = FirstFloorLeftCloudImages[i]:getX()
			local leftCloudOffsetY = FirstFloorLeftCloudImages[i]:getY()
			local rightCloudOffsetX = FirstFloorRightCloudImages[i]:getX()
			local rightCloudOffsetY = FirstFloorRightCloudImages[i]:getY()
			FirstFloorLeftCloudImages[i]:setPositionTrans( leftCloudOffsetX, leftCloudOffsetY, leftCloudOffsetX-1200, leftCloudOffsetY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "", "", 0)
			FirstFloorRightCloudImages[i]:setPositionTrans( rightCloudOffsetX, rightCloudOffsetY, 640, rightCloudOffsetY, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, transDuration, transDelay, "", "", "", 0)
		end
	else
		local length = #FirstFloorRightCloudImages
		for i=1, length do
			FirstFloorLeftCloudImages[i]:setHide(true)
			FirstFloorRightCloudImages[i]:setHide(true)
		end
	end
	
end

function OnHideFirstFloorCloudAnimation( ft, alpha )
	local length = #FirstFloorLeftCloudImages
	for i=1, length do
		FirstFloorLeftCloudImages[i]:setFillColorA( alpha )
		FirstFloorRightCloudImages[i]:setFillColorA( alpha )
	end
end

function OnHideFirstFloorCloudComplete( ft, alpha )
	local length = #FirstFloorLeftCloudImages
	for i=1, length do
		FirstFloorLeftCloudImages[i]:setHide( true )
		FirstFloorRightCloudImages[i]:setHide( true )
	end
end

function ShowFirstFloorCloud()
	local length = #FirstFloorLeftCloudImages
	for i=1 ,length do
		FirstFloorLeftCloudImages[i]:setHide( false )
		FirstFloorRightCloudImages[i]:setHide( false )
	end
end
-- *************************************************
-- 其他点击事件处理
-- *************************************************
function OnEditTeamButtonPressed(self)
	OpenWindow( "EditTeamWindow",false )
end
-- *************************************************
-- 扫荡
-- *************************************************
function HuaShanSaoDang()
	local CurLevel = GetCurrLevel()
	XCLOG("OK SHUO CURRLEVEL " .. CurLevel)
	local lunJianSaodangRequiredCoinTable = GetDataFromDataCenterByKey("global_setting&&lunJianSaodangRequiredCoin")
	local lunJianSaodangRequiredCoin = lunJianSaodangRequiredCoinTable.value
	
	local lunJianSaodangCountTable = GetDataFromDataCenterByKey("global_setting&&lunJianSaodangCount")
	local lunJianSaodangCount = lunJianSaodangCountTable.value
	
	if CurLevel < lunJianSaodangCount then
		-- local RequiredCoin = (lunJianSaodangCount - CurLevel + 1 ) * (lunJianSaodangRequiredCoin / lunJianSaodangCount)
		ShowMessage(MainWindow, "tip", nil,  GetMultiLang2("ml_HuaShanLunJianBattleWindow&&saodang_tip",2,lunJianSaodangRequiredCoin, lunJianSaodangCount), nil, nil, OnGetlunjianReward8, nil, true)
	end
end
-- *************************************************
-- 工具方法
-- *************************************************
function IsRewardGot( dataIndex )
	local rewardGot = false
	XCLOG("OK SHOW IsRewardGot " .. DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&rewards"))
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&rewards&&" .. dataIndex )
--	XCLOG( " IsRewardGot : " .. json )
	local rewardInfo = nil
	if json~=nil then
		rewardGot = true
	end
	
	return rewardGot
end

function GetDataIndex( index )
	return ( MaxFloorCount-index+1 )
end

function DisableHeroAndBoxButtons()
	--显示面板时，要去掉所有英雄和宝箱的点击事件
	local heroButtonLength = #HeroButtonViews
	for i=1, heroButtonLength do
		HeroButtonViews[i]:setTouchEnable(0)
		RewardBoxButtonViews[i]:setTouchEnable(0)
	end
end

function EnableHeroAndBoxButtons()
	local heroButtonLength = #HeroButtonViews
	for i=1, heroButtonLength do
		HeroButtonViews[i]:setTouchEnable(1)
		RewardBoxButtonViews[i]:setTouchEnable(1)
	end
end

FloorOffsetYInfos = {}
function GetFloorContainerMaxOffsetY()
	local currLevel = GetCurrLevel()
	
	local floorIndex = MaxFloorCount - currLevel + 1
	local currCanshowIndex = floorIndex - 1
	if currCanshowIndex<1 then
		currCanshowIndex = 1
	else
		
	end
	
	local offsetY = FloorOffsetYInfos[currCanshowIndex]
	
	return ( MountainMinOffsetY+offsetY )
end

function GetCurrLevel()
	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&currLevel" )
	local currLevel = json4lua_decode( json )
	return currLevel
end

function OnRewardItemPressed( self )
	local itemId = self:getTag()
	
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&type" )
	local type = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&icon" )
	local itemIconSrc = ITEM_TYPE_TO_RES_PATH[type] .. json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&name" )
	local itemName = json4lua_decode( json )
	json = DataCenterGetUserArchiveObjectString( "item_base&&" .. itemId .. "&&desc1" )
	local desc = json4lua_decode( json )
	XCLOG( "desc is " .. desc)
	
--	MainView_ContiniouseLoginView_Detail_ItemImage:setImage( itemIconSrc )
--	MainView_ContiniouseLoginView_Detail_ItemInfoTitle:setText( itemName )
--	MainView_ContiniouseLoginView_Detail_ItemInfoDes:rtClear()
--    MainView_ContiniouseLoginView_Detail_ItemInfoDes:rtAppendText(desc, "Default-20", 20, "FFFFFFFF")
--	XCLOG( "Click " .. parentView:getTag())
	
	ShowToolTip(MainWindow, self, itemIconSrc, itemName, desc,nil,nil,nil,itemId)
end

function ShowFingerGuide( index )
	if HeroButtonViews[index ]~=nil then
		local tx, ty, tw, th, tcx, tcy = GetTargetPos( HeroButtonViews[index ] )
		RookieGuideShowMultiFingerTip2Sec(0, tcx, ty-25)
	end
end

function HideFingerGuide()
	RookieGuideHideMultiFingerTip(0)
end

function ShowBoxParticle( index )
	
end

function HideBoxParticle( index )

end

-- *************************************************
-- 冷却倒计时相关逻辑
-- *************************************************
CoolingDownTimer = nil
function RegistCoolingDownTimer()
	CoolingDownTimer = RegistTimerEvent( 1, OnCoolingCountDownAnimation, nil )
end
--判断是否处于失败冷却中
function IsInCoolingStatus()
	XCLOG( "Enter IsInCoolingStatus")
	local inCooling = false

	local json = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission&&freezeTime")
	FreezeTime = 0
	if json~=nil then
		XCLOG( "freezeTime : " .. json )
		FreezeTime = json4lua_decode( json )
	end

	local currTs = DataCenterGetServerTime()
	XCLOG( "currTs : " .. currTs )
	if FreezeTime>currTs then
		inCooling = true
	end
	XCLOG( "inCooling : " .. tostring(inCooling))
	return inCooling
end

FreezeTime = 0
--开始冷却时间倒计时
function StartCoolingCountDown()
	XCLOG( "Enter StartCoolingCountDown")
	EnableTimer( CoolingDownTimer )
end

--冷却倒计时动画
function OnCoolingCountDownAnimation()
	XCLOG( "Enter OnCoolingCountDownAnimation")
	
	local currTs = math.floor( DataCenterGetServerTime() )
	local duration = FreezeTime - currTs

	if duration<=0 then
		OnCoolingDownComplete()
		return
	end
	XCLOG( "currTs : " .. DataCenterGetServerTime() )
	XCLOG( "FreezeTime : " .. FreezeTime )
	XCLOG( "duration ts : " .. duration )
	local durationStr = FormatDuration( duration )
	
	StartBattleButtonLabel:setText( durationStr )
end

--结束冷却倒计时
function StopCoolingCountDown()
	XCLOG( "Enter StopCoolingCountDown")
	DisableTimer( CoolingDownTimer )
end

--倒计时结束
function OnCoolingDownComplete()
	StopCoolingCountDown()
	UpdateStartBattleButtonStatus()
end

-- *************************************************
-- 清理类方法
-- *************************************************
function ClearHeroView()
	
end

function OnGetlunjianReward8()
	local coinJson = DataCenterGetUserArchiveObjectString("UserArchive&&player_info&&coin")
	XCLOG("OK SHOW player_info" .. coinJson)
	coin = json4lua_decode(coinJson)

	local lunJianSaodangRequiredCoinTable = GetDataFromDataCenterByKey("global_setting&&lunJianSaodangRequiredCoin")
	local lunJianSaodangRequiredCoin = lunJianSaodangRequiredCoinTable.value

	local lunJianSaodangCountTable = GetDataFromDataCenterByKey("global_setting&&lunJianSaodangCount")
	local lunJianSaodangCount = lunJianSaodangCountTable.value
	local CurLevel = GetCurrLevel()
	-- local RequiredCoin = (lunJianSaodangCount - CurLevel + 1 ) * (lunJianSaodangRequiredCoin / lunJianSaodangCount)
	if lunJianSaodangRequiredCoin > coin then
		ShowMessage(MainWindow, "tip", nil,  GetMultiLang("ml_GeneralLang&&coins_not_enough_go_to_recharge"), nil, nil, OnGotoRecharge, nil, true)
		return
	end
	
	XCLOG("OK SHUO CURRLEVEL " .. CurLevel)

    local requestData = {}
    requestData[1] = "Battle.lunjianRaidsReward"
    requestData[2] = {CurLevel}
    local requestDataJsonStr = json4lua_encode(requestData)
    XCLOG( "requestDataJsonStr For Send : " .. requestDataJsonStr )
    sendBackEndRequest(thisGroup, requestDataJsonStr, "OnGetlunjianReward_8CallBack", 1)
end

function OnGetlunjianReward_8CallBack(event,is)
	local ec = is:readInt()
 	local ud = is:readInt()
    if ec == 0 then
        local dataJson = is:readUTF8()
        XCLOG("OnGetlunjianReward_8CallBack dataJson: " .. dataJson)
        local info=json4lua_decode(dataJson)
        local rewardsStr = GetRewardsString(json4lua_encode(info.rewards))
        local LunjianData = DataCenterGetUserArchiveObjectString( "UserArchive&&lunjian_mission")
        XCLOG("OK SHOW DATACENTER " ..LunjianData)
        LunjianData = json4lua_decode(LunjianData)
        LunjianData.currLevel = info.lunjian.currLevel
        LunjianData.defenders = info.lunjian.defenders
        LunjianData.rewards = info.lunjian.rewards
       
        DataCenterUpdateUserArchiveObject("UserArchive&&lunjian_mission", json4lua_encode(LunjianData))
        
        ViewPlayShow()
        
        dataIndex = 9
        CheckShowTrumpTip(rewardsStr)
        local bos = ByteArrayOutputStream()
        bos:writeUTF8(rewardsStr)
        local bis = OutputStreamToInputStream(bos)
        sendEvent(EVENT_SEND_REWARDS_LIST, bis, "ShowRewardsWindow")

        StoneTimerEnableTimer(ActionMainTimer)
		ShowWait(DoRealJobShowFloors, MainWindow)
		RefreshAllFloor()
		HideFingerGuide()
		MainWindow_lunjiansaodangview:enableBrightnessDecay(0.4)

    else
        ShowErrorCodeMessage(ec)
    end
end
--********************************
--获得物品显示
--********************************
--转化奖励数据格式
function GetRewardsString(str)
	XCLOG("OK SHOW STR STR ID " .. str)
    local tmpTable = json4lua_decode(str)
    local tmpData = {}
    for key, value in pairs(tmpTable) do
        tmpData[key] = {["id"]=key, ["value"]=value}
    end
    return json4lua_encode(tmpData)
end
--显示宝物tip
function CheckShowTrumpTip(rewardsStr)
	local jsonStr = DataCenterGetUserArchiveObjectString("UserArchive&&player_info")
    PlayerInfoData = json4lua_decode(jsonStr)
    local level = PlayerInfoData.level
    local json = DataCenterGetUserArchiveObjectString( "global_setting&&requireLevelTrump");
    local tmpInfo = json4lua_decode( json )
    if level >= tmpInfo.value then
        return
    end
    local tmpFlag = false
    local tmpType = nil
    local rewardsData = json4lua_decode(rewardsStr)
    for key, value in pairs(rewardsData) do
        tmpType = GetDataCenterInfoTool("item_base", key .. "&&type")
        if (tmpType == kItemTypeEquip2) then
            tmpFlag = true
            break
        end
    end
    if (tmpFlag == false) then
        return
    end
    local bos = ByteArrayOutputStream()
    bos:writeUTF8( "BagWindow" )
    bos:writeInt( EVENT_SHOW_USE_TRUMP_TIP )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_SHOWREWARDS_CALLBACK_GROUP, bis, "ShowRewardsWindow" , true)

end
--view划动
function ViewPlayShow()
	local value = -1440
	--设置前景的新位置
	local newOffsetY = value
	if newOffsetY<=MountainMinOffsetY then
		newOffsetY = MountainMinOffsetY
	end
	if newOffsetY>0 then
		newOffsetY = 0
	end
	XCLOG( "PreBG newOffsetY : " .. newOffsetY)
	local realOffsetY = MountainCurrOffsetY - newOffsetY
	local curY = MountainViewContainer:getY()
	ViewPlayShowY(MountainViewContainer, curY, newOffsetY, "")
	-- MountainViewContainer:setY( newOffsetY )
	MountainCurrOffsetY = newOffsetY
	
	--设置背景的新位置
	local newOffsetY = BackgourndCurrOffsetY - value*BackgroundHeightScale
	if newOffsetY<=BackgourndMinOffsetY then
		newOffsetY = BackgourndMinOffsetY
	end
	if newOffsetY>0 then
		newOffsetY = 0
	end
	XCLOG( "BG newOffsetY : " .. newOffsetY)
	local curY = BackgroundImageView:getY()
	ViewPlayShowY(BackgroundImageView, curY, newOffsetY, "")
	-- BackgroundImageView:setY(newOffsetY)
	BackgourndCurrOffsetY = newOffsetY
	
	--移动对应按钮的位置
	local length = #HeroButtonViews
	local tmpCurrY = 0
	for i=1, length do
		tmpCurrY = HeroButtonViews[i]:getY()
		HeroButtonViews[i]:setY( tmpCurrY-realOffsetY )
		tmpCurrY = RewardBoxButtonViews[i]:getY()
		RewardBoxButtonViews[i]:setY( tmpCurrY-realOffsetY )
	end
    -- OnSlideScreen(nil, -640 , 0)
end
--viewY滑动
function ViewPlayShowY(view, curY, targetY, compFunc)
    local curX = view:getX()
    view:setPositionTrans(curX, curY, curX, targetY, TWEEN_TYPE_CUBIC, TWEEN_DIR_EASEOUT, TWEEN_TYPE_LINEAR, TWEEN_DIR_EASEOUT, 1, 0, "", "", compFunc, 1)
    view:setHide(false)
end
function OnGotoRecharge(self)
    local bos = ByteArrayOutputStream()
    bos:writeUTF8("RechargeWindow" )
    bos:writeBool( true )
    bos:writeBool( true )
    local bis = OutputStreamToInputStream( bos )
    sendEvent( EVENT_OPEN_WINDOW, bis, "UIMainView" )
end
