local ModDownloader = require("scripts/libs/mod_downloader")

local package_ids = {
  -- chips
  "BattleNetwork6.Class01.Standard.164", -- panel grab
  "BattleNetwork5.Class01.Standard.037", -- crakbom
  "BattleNetwork6.Class01.Standard.074", -- longblde
  "BattleNetwork6.Class01.Standard.177", -- buster up

  -- encounters
  "dev.konstinople.encounter.Tennis",
  "dev.konstinople.encounter.final_destination_multiman",
  "BattleNetwork3.Virus.Boomer",
  "BattleNetwork4.Gaia",
  "BattleNetwork5.Powie",
  "BattleNetwork4.Bass",
  "BattleNetwork4.FireMan",
  "BattleNetwork5.BlizzardMan",
  "BattleNetwork4.GutsMan",
  "dev.konstinople.encounters.NormalNPC",

  -- tile states
  "BattleNetwork5.TileStates.Sea",
  "BattleNetwork6.TileStates.Ice",
  "BattleNetwork6.TileStates.Poison",
  "BattleNetwork6.TileStates.Volcano",
  "BattleNetwork6.TileStates.Holy",
  "BattleNetwork6.TileStates.Grass",

  -- libraries
  "BattleNetwork6.Libraries.HitDamageJudge",
  "dev.konstinople.library.timers",
  "BattleNetwork.Assets",
  "BattleNetwork.FallingRock",
  "BattleNetwork4.TournamentIntro",
  "BattleNetwork6.Libraries.PanelGrab",
  "BattleNetwork6.Libraries.CubesAndBoulders",
  "dev.konstinople.library.sliding_obstacle",
  "dev.konstinople.library.sword",
  "dev.konstinople.library.bomb",
  "dev.konstinople.library.iterator",
  "dev.konstinople.library.ai",
  "dev.konstinople.library.turn_based",
  "dev.konstinople.library.field_math",
  "dev.konstinople.library.spectator_fun",
  "dev.konstinople.library.ssb",
  "BattleNetwork6.Statuses.EnemyAlert",

  -- bot libs
  "dev.konstinople.library.chip_jump",
  "BattleNetwork6.Libraries.Buster",
  "BattleNetwork.Emotions",

  -- bot chips
  "BattleNetwork6.Class01.Standard.026", -- BubbleStar1
  "BattleNetwork6.Class01.Standard.027", -- BubbleStar2
  "BattleNetwork6.Class01.Standard.028", -- BubbleStar3
  "BattleNetwork6.Class01.Standard.033", -- ElecPulse1
  "BattleNetwork6.Class01.Standard.034", -- ElecPulse2
  "BattleNetwork6.Class01.Standard.035", -- ElecPulse3
  "BattleNetwork6.Class01.Standard.041", -- RiskyHoney3
  "BattleNetwork6.Class01.Standard.055", -- MachGun1
  "BattleNetwork6.Class01.Standard.056", -- MachGun2
  "BattleNetwork6.Class01.Standard.057", -- MachGun3
  "BattleNetwork6.Class01.Standard.121.MegaBoomerang",
  "BattleNetwork6.Class01.Standard.122.Lance",
  "BattleNetwork6.Class01.Standard.130", -- JusticeOne
  "BattleNetwork6.Class01.Standard.134.Wind",
  "BattleNetwork6.Class01.Standard.124", -- ElecDragon
  "BattleNetwork6.Class01.Standard.125", -- AquaDragon
  "BattleNetwork6.Class01.Standard.126", -- WoodDragon
  "BattleNetwork3.Class01.Standard.160", -- Geddon2
  "BattleNetwork6.Class01.Standard.165", -- AreaGrab
  "BattleNetwork6.Class01.Standard.171", -- Sanctuary
  "BattleNetwork6.Class01.Standard.179", -- Invis
  "BattleNetwork6.Class01.Standard.180.Barrier",
  "BattleNetwork6.Class01.Standard.181.Barrier100",
  "BattleNetwork6.Class01.Standard.182.Barrier200",
  "BattleNetwork6.Class01.Standard.184.LifeAura",
  "BattleNetwork6.Class01.Standard.187", -- ElemTrap
  "BattleNetwork6.Class01.Standard.189", -- AntiDamage
  "BattleNetwork6.Class04.Secret.001",   -- GunDelEX
  "BattleNetwork6.Class02.Mega.003.Roll3",
  "BattleNetwork6.Class02.Mega.006.ProtoSP",
  "BattleNetwork6.Class02.Mega.024.BlastManSP",
  "BattleNetwork6.Class02.Mega.F09.AquaManSP",
  "BattleNetwork6.Class03.Giga.002.Falzar", -- MeteorKnuckle
  "BattleNetwork6.Class03.Giga.004.Gregar", -- ColForce

  -- bot sub dependencies
  "dev.GladeWoodsgrove.library.BarriersAndAuras",
  "BattleNetwork6.Class02.Mega.022.BlastMan",
  "BattleNetwork6.Libraries.ChipNavi",
  "BattleNetwork6.Statuses.BattleHPBug",
  "BattleNetwork6.Class01.Standard.015",
  "BattleNetwork6.Statuses.Bubble",
  "BattleNetwork6.Bugs.CustomHPBug",
  "BattleNetwork6.Class01.Standard.071",
  "BattleNetwork.Evil",
  "BattleNetwork.WindGust",
  "Battle.Helpers",
  "BattleNetwork6.Class02.Mega.001.Roll",
  "BattleNetwork6.Bugs.DamageHPBug",

  -- statuses
  "BattleNetwork6.Statuses.Uninstall",

  -- bugs
  "BattleNetwork.Bugs.EmotionFlicker",
  "BattleNetwork4.Bugs.ForwardMovement",
  "BattleNetwork4.Bugs.BackwardMovement",
  "BattleNetwork6.Bugs.BattleHPBug",
  "BattleNetwork6.Bugs.BusterBug",
  "BattleNetwork6.Bugs.BusterJam",
  "BattleNetwork6.Bugs.EmotionBug",
  "BattleNetwork6.Bugs.PanelBug",
  "BattleNetwork6.Bugs.WarpStep",

  -- test
  "dev.konstinople.encounter.rogue",

  "BattleNetwork3.Class01.Standard.55.ZapRing1",
  "BattleNetwork6.Class01.Standard.021",
  "BattleNetwork6.Class01.Standard.002",
  "BattleNetwork6.Class01.Standard.008",
  "BattleNetwork6.Class01.Standard.020",
  "BattleNetwork6.Class01.Standard.073",
  "BattleNetwork3.Class01.Standard.141.Prism",
  "BattleNetwork2.Class01.Standard.019.HiBomb",
  "BattleNetwork6.Class01.Standard.118.Sensor3",
  "BattleNetwork4.Class01.Standard.063",
  "BattleNetwork5.Class01.Standard.074.AqWhirl1",
  "BattleNetwork6.Class01.Standard.091",
  "BattleNetwork6.Class01.Standard.092",
  "BattleNetwork6.Class01.Standard.052.DrillArm",
  "BattleNetwork2.Class01.Standard.066.Satelit1",
  "BattleNetwork4.Class01.Standard.036.ElemIce",
  "BattleNetwork6.Class01.Standard.007",
  "BattleNetwork5.Virus.BigBrute",
  "BattleNetwork6.Class01.Standard.064.FlashBomb3",
  "BattleNetwork5.Handi",
  "BattleNetwork2.Class01.Standard.030",
  "BattleNetwork6.CircusMan",
  "BattleNetwork6.Class01.Standard.040",
  "BattleNetwork6.Class01.Standard.003",
  "BattleNetwork6.Class01.Standard.107.FireHit3",
  "BattleNetwork6.Class01.Standard.127",
  "BattleNetwork3.Class01.Standard.012.V-Gun",
  "BattleNetwork2.Class01.Standard.031",
  "BattleNetwork5.Class04.Dark.010.Lance",
  "BattleNetwork4.Class01.Standard.029",
  "BattleNetwork2.Class01.Standard.018.CrossBomb",
  "BattleNetwork4.Class01.Standard.035.ElemFlar",
  "BattleNetwork6.Class01.Standard.072",
  "BattleNetwork5.TinHawk",
  "BattleNetwork6.Gunner",
  "BattleNetwork4.Class01.Standard.028",
  "BattleNetwork4.Class01.Standard.038.ElemSand",
  "BattleNetwork6.Class01.Standard.019",
  "BattleNetwork6.Class01.Standard.116.Sensor1",
  "BattleNetwork6.Class01.Standard.005",
  "BattleNetwork5.Bladia",
  "BattleNetwork5.Class01.Standard.009.MarkCannon1",
  "BattleNetwork5.Whirly",
  "BattleNetwork6.Class01.Standard.105.FireHit1",
  "BattleNetwork6.Class01.Standard.088",
  "BattleNetwork6.DarkMech",
  "BattleNetwork6.Class01.Standard.022.WideShot",
  "BattleNetwork4.Class01.Standard.021.FlmLine1",
  "BattleNetwork6.Mettaur",
  "BattleNetwork4.Class01.Standard.036.ElemLeaf",
  "BattleNetwork5.Bugtank",
  "BattleNetwork6.Class01.Standard.148.Mine",
  "BattleNetwork6.Class01.Standard.011",
  "BattleNetwork4.Class01.Standard.027",
  "BattleNetwork5.Dominerd",
  "BattleNetwork5.Cactikil",
  "BattleNetwork6.Class01.Standard.004",
  "BattleNetwork6.Class01.Standard.043.RollingLog2",
  "BattleNetwork4.Class01.Standard.030",
  "BattleNetwork6.Class01.Standard.170",
  "BattleNetwork6.Class01.Standard.093",
  "BattleNetwork4.5.RealOperation.Class01.Standard.076.WhiteWeb1",
  "BattleNetwork6.Class01.Standard.039",
  "BattleNetwork6.Class01.Standard.149",
  "BattleNetwork6.Class01.Standard.037.CornShot2",
  "BattleNetwork5.ShadeMan",
  "BattleNetwork3.Class01.Standard.011.Shotgun",
  "BattleNetwork5.Class01.Standard.063.Katana1",
  "BattleNetwork3.Canodumb",
  "BattleNetwork5.CosmoMan",
  "BattleNetwork5.Class04.Dark.011.DarkDrill",
  "BattleNetwork6.Class01.Standard.006",
  "BattleNetwork6.Class01.Standard.080",
  "BattleNetwork6.Class01.Standard.038.CornShot3",
  "BattleNetwork6.Class01.Standard.117.Sensor2",
  "BattleNetwork3.Metrid",
  "BattleNetwork5.CloudMan",
  "BattleNetwork3.Ratty",
  "BattleNetwork6.Class01.Standard.001",
  "BattleNetwork6.Cragger",
  "BattleNetwork6.Class01.Standard.044.RollingLog3",
  "BattleNetwork3.Virus.KillerEye",
  "Tim.ProtoMan",
  "BattleNetwork6.Class01.Standard.012",
  "BattleNetwork5.CanGuard",
  "BattleNetwork6.Class01.Standard.111.Meteors",
  "BattleNetwork5.Class04.Dark.004.DarkMeteors",
  "BattleNetwork2.Class01.Standard.017.LittleBomb",
  "BattleNetwork6.Encounter.FighterPlane",
  "BattleNetwork6.Class01.Standard.036.CornShot1",
  "BattleNetwork5.Draggin",
  "BattleNetwork.Encounters.Catack",
  "BattleNetwork2.Class01.Standard.029",
  "BattleNetwork6.Class01.Standard.106.FireHit2",
  "BattleNetwork3.Class01.Standard.084.NOBeam1",
  "BattleNetwork5.Class04.Dark.007.DarkSonic",
  "BattleNetwork5.Class04.Dark.012.DarkWideShot",
  "BattleNetwork5.Batty",
  "BattleNetwork6.Piranha",
  "BattleNetwork5.Class04.Dark.005.DarkThunder",
  "BattleNetwork6.Class01.Standard.042.RollingLog1",
  "BattleNetwork5.Colonel",
  "BattleNetwork6.Swordy",
  "BattleNetwork5.Drixol",

  "BattleNetwork6.Statuses.Invincible",
  "BattleNetwork6.CannonBase",
  "BattleNetwork3.TileStates.Sand",
  "BattleNetwork.FireHitBase",
  "BattleNetwork4.Bugs.PanelBug",
  "dev.konstinople.library.panel_step",
  "BattleNetwork6.Class01.Standard.009",
  "BattleNetwork6.Class01.Standard.029.Thunder",
  "dev.GladeWoodsgrove.Bugs.PowerJam",
  "BattleNetwork4.AirHockeyBase",
  "BattleNetwork6.Statuses.Cage",
  "BattleNetwork5.TileStates.Lava",
  "dev.konstinople.library.shield",
  "BattleNetwork4.TileStates.Dark",

  "BattleNetwork3.Enemy.Spikey",
}

ModDownloader.maintain(package_ids)

-- preload
local preload_ids = {
  "BattleNetwork.Assets",
  "dev.konstinople.library.ssb",
  "dev.konstinople.library.spectator_fun",
  "dev.konstinople.encounter.rogue"
}

Net:on("player_connect", function(event)
  for _, package_id in ipairs(preload_ids) do
    Net.provide_package_for_player(event.player_id, ModDownloader.resolve_asset_path(package_id))
  end
end)
