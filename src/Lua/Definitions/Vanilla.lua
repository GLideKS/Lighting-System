-- Vanilla Objects (SRB2)
-- For the sake of performance, Coronas are defined per object

------------Collectibles

LightObjects[MT_RING] = {
    color = SKINCOLOR_YELLOW,
    alpha = FU*3/4,
    scale = FU/4,
    zoffset = -5,
    hide_on_lite = true,
    nothink = true
}

LightObjects[MT_FLINGRING] = {
    color = LightObjects[MT_RING].color,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    hide_on_lite = LightObjects[MT_RING].hide_on_lite,
    nothink = false
}

LightObjects[MT_BLUETEAMRING] = {
    color = SKINCOLOR_BLUE,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    hide_on_lite = LightObjects[MT_RING].hide_on_lite,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_REDTEAMRING] = {
    color = SKINCOLOR_RED,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    hide_on_lite = LightObjects[MT_RING].hide_on_lite,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_COIN] = { -- Mario
    color = SKINCOLOR_YELLOW,
    alpha = FU * 3 / 9,
    scale = FU * 3 / 8,
    stayondeath = true,
    centered_offset = true,
    zoffset = 5,
    hide_on_lite = true,
    nothink = true
}

LightObjects[MT_FLINGCOIN] = {
    color = LightObjects[MT_COIN].color,
    alpha = LightObjects[MT_COIN].alpha,
    scale = LightObjects[MT_COIN].scale,
    centered_offset = LightObjects[MT_COIN].centered_offset,
    zoffset = LightObjects[MT_COIN].zoffset,
    hide_on_lite = LightObjects[MT_COIN].hide_on_lite,
}

LightObjects[MT_TOKEN] = {
    color = SKINCOLOR_SILVER,
    scale = FU/2,
    alpha = FU/3*2,
    floorlight = true,
    stayondeath = true,
    zoffset = -5,
    nothink = true
}

local emmy = { --Emeralds
    scale = FU/2,
    alpha = FU-(FU/3/2),
    floorlight = true,
    zoffset = -10,
    nothink = true
}

LightObjects[MT_EMERALD1] = {
    color = SKINCOLOR_GREEN,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD2] = {
    color = SKINCOLOR_PURPLE,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD3] = {
    color = SKINCOLOR_BLUE,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD4] = {
    color = SKINCOLOR_BLUEBELL,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD5] = {
    color = SKINCOLOR_ORANGE,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD6] = {
    color = SKINCOLOR_SALMON,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERALD7] = {
    color = SKINCOLOR_SILVER,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_EMERHUNT] = {
    color = SKINCOLOR_GREEN,
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset,
    nothink = emmy.nothink
}

LightObjects[MT_GOTEMERALD] = { -- Got emerald, on a special stage
    scale = emmy.scale,
    alpha = emmy.alpha,
    floorlight = emmy.floorlight,
    zoffset = emmy.zoffset + 4,
    states = {
        -- Doesn't seem to be used in the source code but just in case
        [S_CEMG1] = {color = LightObjects[MT_EMERALD1].color},
        [S_CEMG2] = {color = LightObjects[MT_EMERALD2].color},
        [S_CEMG3] = {color = LightObjects[MT_EMERALD3].color},
        [S_CEMG4] = {color = LightObjects[MT_EMERALD4].color},
        [S_CEMG5] = {color = LightObjects[MT_EMERALD5].color},
        [S_CEMG6] = {color = LightObjects[MT_EMERALD6].color},
        [S_CEMG7] = {color = LightObjects[MT_EMERALD7].color},

        -- Orbiting Chaos Emeralds
        [S_ORBITEM1] = {color = LightObjects[MT_EMERALD1].color},
        [S_ORBITEM2] = {color = LightObjects[MT_EMERALD2].color},
        [S_ORBITEM3] = {color = LightObjects[MT_EMERALD3].color},
        [S_ORBITEM4] = {color = LightObjects[MT_EMERALD4].color},
        [S_ORBITEM5] = {color = LightObjects[MT_EMERALD5].color},
        [S_ORBITEM6] = {color = LightObjects[MT_EMERALD6].color},
        [S_ORBITEM7] = {color = LightObjects[MT_EMERALD7].color},
        [S_ORBITEM8] = {color = SKINCOLOR_GOLDENROD}, -- 8th chaos emerald? probably the hidden special stage.

        -- Orbiting Ideyas
        [S_ORBIDYA1] = {color = SKINCOLOR_RED},
        [S_ORBIDYA2] = true,
        [S_ORBIDYA3] = {color = SKINCOLOR_GREEN},
        [S_ORBIDYA4] = {color = SKINCOLOR_YELLOW},
        [S_ORBIDYA5] = {color = SKINCOLOR_BLUE},
    }
}

LightObjects[MT_FIREFLOWER] = {
    scale = FU/2,
    alpha = FU/2,
    zoffset = -13,
    floorlight = true
}

------------Enemies

LightObjects[MT_GOLDBUZZ] = {
    color = SKINCOLOR_YELLOW,
    alpha = FU/3,
    states = {
        [S_BUZZFLY2] = true,
        [S_BUZZLOOK2] = true,
        [S_RBUZZFLY2] = true,
        [S_RBUZZLOOK2] = true
    },
    zoffset = -15,
    photosensitive = true
}
LightObjects[MT_REDBUZZ] = LightObjects[MT_GOLDBUZZ]

LightObjects[MT_CRAWLACOMMANDER] = {
    color = SKINCOLOR_RED,
    alpha = FU*2/3,
    scale = FU*2/3,
    states = {
        [S_CCOMMAND1] = true,
        [S_CCOMMAND2] = {alpha = FU/2},
        [S_CCOMMAND3] = {color = SKINCOLOR_YELLOW},
        [S_CCOMMAND4] = {color = SKINCOLOR_YELLOW, alpha = FU/2}
    },
    zoffset = -10,
    photosensitive = true
}

------------Interactive objects

LightObjects[MT_STARPOST] = {
    color = SKINCOLOR_SILVER,
    scale = FU,
    alpha = FU/3*2,
    states = {
        [S_STARPOST_FLASH] = true
    },
    zoffset = -30,
    floorlight = true
}

------------Effects

LightObjects[MT_SUPERSPARK] = {
    color = SKINCOLOR_SILVER,
    scale = FU/2,
    alpha = FU/2,
    stayondeath = true,
    floorlight = true,
    zoffset = 15
}

LightObjects[MT_SPARK] = {
    color = SKINCOLOR_YELLOW,
    scale = FU/4,
    alpha = FU/2,
    stayondeath = true,
    zoffset = -15,
    fullbright = true,
    photosensitive = true
}

LightObjects[MT_IVSP] = {
    color = SKINCOLOR_BLUEBELL,
    scale = FU/3,
    alpha = FU/2,
    stayondeath = false,
    zoffset = -35
}

LightObjects[MT_JETFUME1] = {
    color = "lightsys_jetfume",
    scale = FU/2,
    alpha = FU/3*2,
    stayondeath = false,
}

LightObjects[MT_METALJETFUME] = {
    scale = LightObjects[MT_JETFUME1].scale,
    stayondeath = LightObjects[MT_JETFUME1].stayondeath,
    floorlight = true,
    states = {[S_JETFUME1] = true, [S_JETFUMEFLASH] = {color = SKINCOLOR_YELLOW}},
    postthinkmove = true
}

LightObjects[MT_PROJECTORLIGHT] = {
    color = SKINCOLOR_GREEN,
    nothink = true
}

LightObjects[MT_EGGROBO1JET] = {
    color = SKINCOLOR_ORANGE,
    scale = FU/2,
    alpha = FU/2,
    zoffset = -10,
    stayondeath = false,
}

LightObjects[MT_MSSHIELD_FRONT] = {
    color = SKINCOLOR_PURPLE,
    scale = FU*6/5,
    alpha = FU/2,
    zoffset = -20,
    floorlight = true
}

LightObjects[MT_BOSSEXPLODE] = {
    color = SKINCOLOR_ORANGE,
    scale = FU/3,
    alpha = FU/3*2,
    stayondeath = true
}

LightObjects[MT_SONIC3KBOSSEXPLODE] = {
    color = LightObjects[MT_BOSSEXPLODE].color,
    scale = LightObjects[MT_BOSSEXPLODE].scale,
    alpha = LightObjects[MT_BOSSEXPLODE].alpha,
    stayondeath = LightObjects[MT_BOSSEXPLODE].stayondeath
}

------------Scenery

LightObjects[MT_CANDLE] = {
    color = SKINCOLOR_ORANGE,
    scale = FU,
    states = {
        [S_CANDLE] = {sprite = SPR_CNDL}
    },
    alpha = FU/3,
    zoffset = -10,
    floorlight = true,
    hide_on_lite = false,
    nothink = true
}

LightObjects[MT_CANDLEPRICKET] = {
    color = LightObjects[MT_CANDLE].color,
    scale = LightObjects[MT_CANDLE].scale,
    alpha = LightObjects[MT_CANDLE].alpha,
    zoffset = LightObjects[MT_CANDLE].zoffset,
    floorlight = LightObjects[MT_CANDLE].floorlight,
    hide_on_lite = LightObjects[MT_CANDLE].hide_on_lite,
    nothink = LightObjects[MT_CANDLE].nothink
}

LightObjects[MT_FIRETORCH] = {
    color = LightObjects[MT_CANDLE].color,
    scale = LightObjects[MT_CANDLE].scale,
    alpha = LightObjects[MT_CANDLE].alpha,
    zoffset = -20,
    floorlight = LightObjects[MT_CANDLE].floorlight,
    hide_on_lite = LightObjects[MT_CANDLE].hide_on_lite,
    nothink = true
}

LightObjects[MT_DBALL] = {
    color = SKINCOLOR_SILVER,
    zoffset = -40,
    alpha = FU/2,
    nothink = true
}

LightObjects[MT_LAMPPOST1] = {
    color = SKINCOLOR_YELLOW,
    zoffset = -20,
    alpha = FU/2,
    floorlight = true,
    nothink = true
}

LightObjects[MT_LAMPPOST2] = {
    color = LightObjects[MT_LAMPPOST1].color,
    zoffset = LightObjects[MT_LAMPPOST1].zoffset,
    alpha = LightObjects[MT_LAMPPOST1].alpha,
    floorlight = LightObjects[MT_LAMPPOST1].floorlight,
    nothink =  LightObjects[MT_LAMPPOST1].nothink
}

------------Projectiles

LightObjects[MT_TURRETLASER] = {
    color = SKINCOLOR_RED,
    scale = FU/5,
    alpha = FU/2,
    zoffset = -20,
    stayondeath = true
}

LightObjects[MT_FIREBALL] = {
    color = SKINCOLOR_ORANGE,
    alpha = FU/2,
    stayondeath = true,
    floorlight = true
}

LightObjects[MT_ENERGYBALL] = {
    color = SKINCOLOR_SKY,
    scale = FU*2,
    alpha = FU*5/6,
    states = {
        [S_ENERGYBALL1] = true
    },
    zoffset = -53,
    stayondeath = true,
    floorlight = true,
    photosensitive = true
}

LightObjects[MT_CACOFIRE] = {
    color = SKINCOLOR_BLUE,
    scale = FU/3,
    zoffset = -13
}

LightObjects[MT_CYBRAKDEMON_MISSILE] = {
    color = SKINCOLOR_FLAME,
    scale = FU,
    alpha = FU/2,
    zoffset = -10,
    states = {
        [S_CYBRAKDEMONMISSILE_EXPLODE1] = true,
        [S_CYBRAKDEMONMISSILE_EXPLODE2] = true,
        [S_CYBRAKDEMONMISSILE_EXPLODE3] = true
    },
    floorlight = true
}

------------Weapons

LightObjects[MT_EXPLOSIONRING] = {
    color = SKINCOLOR_SILVER,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_AUTOMATICRING] = {
    color = SKINCOLOR_EMERALD,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_BOUNCERING] = {
    color = SKINCOLOR_ORANGE,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_RAILRING] = {
    color = SKINCOLOR_BLUEBELL,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_INFINITYRING] = {
    color = SKINCOLOR_CHERRY,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_GRENADERING] = {
    color = SKINCOLOR_GREEN,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset-4,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_SCATTERRING] = {
    color = SKINCOLOR_GALAXY,
    scale = LightObjects[MT_RING].scale,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = LightObjects[MT_RING].stayondeath,
    nothink = LightObjects[MT_RING].nothink
}

LightObjects[MT_LHRT] = {
    color = "lightsys_amyheart",
    alpha = FU/2,
    scale = FU/3,
    zoffset = -10,
}

------------Thrown weapons

LightObjects[MT_REDRING] = {
    scale = FU/6,
    zoffset = LightObjects[MT_RING].zoffset,
    stayondeath = false,
    photosensitive = true
}

LightObjects[MT_THROWNEXPLOSION] = {
    color = SKINCOLOR_SILVER,
    scale = LightObjects[MT_REDRING].scale,
    zoffset = LightObjects[MT_REDRING].zoffset,
    photosensitive = LightObjects[MT_REDRING].photosensitive
}

LightObjects[MT_THROWNAUTOMATIC] = {
    color = LightObjects[MT_AUTOMATICRING].color,
    scale = LightObjects[MT_REDRING].scale,
    zoffset = LightObjects[MT_REDRING].zoffset,
    photosensitive = LightObjects[MT_REDRING].photosensitive
}

LightObjects[MT_THROWNBOUNCE] = {
    color = SKINCOLOR_ORANGE,
    scale = LightObjects[MT_REDRING].scale,
    zoffset = LightObjects[MT_REDRING].zoffset,
    photosensitive = LightObjects[MT_REDRING].photosensitive
}

LightObjects[MT_THROWNINFINITY] = {
    color = LightObjects[MT_INFINITYRING].color,
    scale = LightObjects[MT_REDRING].scale,
    zoffset = LightObjects[MT_REDRING].zoffset,
    photosensitive = LightObjects[MT_REDRING].photosensitive
}

LightObjects[MT_THROWNSCATTER] = {
    color = LightObjects[MT_SCATTERRING].color,
    scale = LightObjects[MT_REDRING].scale,
    zoffset = LightObjects[MT_REDRING].zoffset,
    photosensitive = LightObjects[MT_REDRING].photosensitive
}

------------Hazards

LightObjects[MT_PUMA] = {
    color = SKINCOLOR_FLAME,
    alpha = FU/3,
    zoffset = -15
}

LightObjects[MT_SMALLFIREBAR] = {
    color = SKINCOLOR_FLAME,
    scale = FU,
    alpha = FU/2,
    zoffset = -15,
    floorlight = true,
    nothink = true
}

LightObjects[MT_BIGFIREBAR] = {
    color = SKINCOLOR_FLAME,
    scale = FU*2,
    alpha = FU/2,
    zoffset = -40,
    floorlight = true,
    nothink = true
}

LightObjects[MT_FLAMEJETFLAME] = {
    color = SKINCOLOR_FLAME,
    scale = FU/2,
    alpha = FU/2,
    zoffset = 15,
    hide_on_lite = true
}

LightObjects[MT_FLAMEJETFLAMEB] = {
    color = SKINCOLOR_FLAME,
    scale = FU,
    alpha = FU/3,
    zoffset = 5,
    hide_on_lite = true
}

LightObjects[MT_GREENFLAME] = {
    color = SKINCOLOR_EMERALD,
    scale = FU,
    alpha = FU/2,
    zoffset = -15,
    floorlight = true,
    nothink = true
}

LightObjects[MT_CYBRAKDEMON_ELECTRIC_BARRIER] = {
    color = SKINCOLOR_AQUAMARINE,
    scale = FU,
    alpha = FU/3,
    zoffset = -25,
    floorlight = true
}

local proxtnt = {color = SKINCOLOR_YELLOW, zoffset = -20, alpha = FU / 3}
local barrel_explode = {
    scale = FU * 2,
    states = {
        -- Proximity TNT
        [S_PROXIMITY_TNT_TRIGGER1] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER3] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER5] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER7] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER9] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER11] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER13] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER15] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER17] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER19] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER21] = proxtnt,
        [S_PROXIMITY_TNT_TRIGGER23] = proxtnt,

        -- Fang Bomb Explosion
        [S_FBOMB_EXPL2] = true,
        [S_FBOMB_EXPL3] = {color = SKINCOLOR_YELLOW},
        [S_FBOMB_EXPL4] = {color = SKINCOLOR_SALMON, alpha = FU / 3, scale = FU * 3},
        [S_FBOMB_EXPL5] = {color = SKINCOLOR_RED, alpha = FU / 4},

        -- Explosion
        [S_TNTBARREL_EXPL3] = true,
        [S_TNTBARREL_EXPL4] = {color = SKINCOLOR_YELLOW},
        [S_TNTBARREL_EXPL5] = {color = SKINCOLOR_SALMON, alpha = FU / 3, scale = FU * 3},
        [S_TNTBARREL_EXPL6] = {color = SKINCOLOR_RED, alpha = FU / 4},
    },
    stayondeath = true
}

LightObjects[MT_TNTBARREL] = barrel_explode
LightObjects[MT_PROXIMITYTNT] = barrel_explode
LightObjects[MT_FBOMB] = barrel_explode

LightObjects[MT_SHOCKWAVE] = {
    color = SKINCOLOR_SKY,
    alpha = FU/3,
    scale = FU * 4 / 5,
    zoffset = 15,
    floorlight = true
}

------------Enemies

LightObjects[MT_PYREFLY] = {
    color = SKINCOLOR_FLAME,
    states = {
        [S_PYREFLY_BURN] = true
    },
    alpha = FU/2,
}

LightObjects[MT_CACOLANTERN] = {
    color = SKINCOLOR_BLUE,
    states = {
        [S_CACO_PREPARE2] = {alpha = FU/3},
        [S_CACO_PREPARE3] = {alpha = FU/3},
        [S_CACO_SHOOT1] = true,
        [S_CACO_SHOOT2] = true
    },
    alpha = FU/3*2
}

LightObjects[MT_SPINBOBERT_FIRE1] = {
    color = SKINCOLOR_COBALT,
    scale = FU/3,
    alpha = FU,
    zoffset = -10
}

LightObjects[MT_SPINBOBERT_FIRE2] = {
    color = LightObjects[MT_SPINBOBERT_FIRE1].color,
    scale = LightObjects[MT_SPINBOBERT_FIRE1].scale,
    alpha = LightObjects[MT_SPINBOBERT_FIRE1].alpha,
    zoffset = LightObjects[MT_SPINBOBERT_FIRE1].zoffset
}

------------Gold boxes
local goldbox = {
    alpha = FU/3,
    states = {
        [S_PITY_GOLDBOX] = true,
        [S_ATTRACT_GOLDBOX] = true,
        [S_FORCE_GOLDBOX] = true,
        [S_ARMAGEDDON_GOLDBOX] = true,
        [S_WHIRLWIND_GOLDBOX] = true,
        [S_ELEMENTAL_GOLDBOX] = true,
        [S_SNEAKERS_GOLDBOX] = true,
        [S_INVULN_GOLDBOX] = true,
        [S_EGGMAN_GOLDBOX] = true,
        [S_GRAVITY_GOLDBOX] = true,
        [S_FLAMEAURA_GOLDBOX] = true,
        [S_BUBBLEWRAP_GOLDBOX] = true,
        [S_THUNDERCOIN_GOLDBOX] = true,
        [S_GOLDBOX_FLICKER] = true
    },
    zoffset = -20,
    stayondeath = true,
    floorlight = true
}

LightObjects[MT_PITY_GOLDBOX] = goldbox
LightObjects[MT_ATTRACT_GOLDBOX] = goldbox
LightObjects[MT_FORCE_GOLDBOX] = goldbox
LightObjects[MT_ARMAGEDDON_GOLDBOX] = goldbox
LightObjects[MT_WHIRLWIND_GOLDBOX] = goldbox
LightObjects[MT_ELEMENTAL_GOLDBOX] = goldbox
LightObjects[MT_SNEAKERS_GOLDBOX] = goldbox
LightObjects[MT_INVULN_GOLDBOX] = goldbox
LightObjects[MT_EGGMAN_GOLDBOX] = goldbox
LightObjects[MT_GRAVITY_GOLDBOX] = goldbox
LightObjects[MT_FLAMEAURA_GOLDBOX] = goldbox
LightObjects[MT_BUBBLEWRAP_GOLDBOX] = goldbox
LightObjects[MT_THUNDERCOIN_GOLDBOX] = goldbox