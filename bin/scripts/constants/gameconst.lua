local soldiers_rescs <const>  = require("constants.resources").SOLDIERS
local soldier_ids <const>  = require("protocols.soldiers")
local enumerations <const>  = require("constants.enumerations")

local gameconst = {
    World = {
        region = { x = 0.0, y = 0.0, w = 1024.0, h = 256.0 },
        anchor = {
            center = { x = 0.0, y = 0.0 },
            red_home = { x = 0.0, y = 128.0 },
            blue_home = { x = 1024.0, y = 128.0 },
        },
    },

    Match = {
        coin_init = 100,
        income_init = 0,
        income_max = 8000,
        population_init = 60,
        population_max = 60,
    },

    soldier_list = {
        [soldier_ids.RECRUIT]    = soldiers_rescs.RECRUIT_ASF,
        [soldier_ids.VETERAN]    = soldiers_rescs.VETERAN_ASF,
        [soldier_ids.ZOMBIE]     = soldiers_rescs.ZOMBIE_ASF,
        [soldier_ids.SAMURAI]    = soldiers_rescs.SAMURAI_ASF,
        [soldier_ids.SWORDSMAN]  = soldiers_rescs.SWORDSMAN_ASF,
        [soldier_ids.NINJA]      = soldiers_rescs.NINJA_ASF,
        [soldier_ids.SISTER]     = soldiers_rescs.SISTER_ASF,
        [soldier_ids.ARMOREDMAN] = soldiers_rescs.ARMOREDMAN_ASF,
        [soldier_ids.MONK]       = soldiers_rescs.MONK_ASF,
        [soldier_ids.VAMPIRE]    = soldiers_rescs.VAMPIRE_ASF,
        [soldier_ids.KNIGHT]     = soldiers_rescs.KNIGHT_ASF,
        [soldier_ids.IMMORTAL]   = soldiers_rescs.IMMORTAL_ASF,
        [soldier_ids.ARCANIST]   = soldiers_rescs.ARCANIST_ASF,
        [soldier_ids.GENERAL]    = soldiers_rescs.GENERAL_ASF,
        [soldier_ids.DREADLORD]  = soldiers_rescs.DREADLORD_ASF,
        [soldier_ids.HIGHLORD]   = soldiers_rescs.HIGHLORD_ASF,
    }
}

gameconst.World.anchor.center = {
    x = (gameconst.World.region.w - gameconst.World.region.x) / 2.0,
    y = (gameconst.World.region.h - gameconst.World.region.y) / 2.0
}

---@param camp Camp
---@return {x: number, y: number}?
function gameconst.World.anchor.get_camp_home(camp)
    if camp == enumerations.Camp.RED then
        return gameconst.World.anchor.red_home
    elseif camp == enumerations.Camp.BLUE then
        return gameconst.World.anchor.blue_home
    else
        return nil
    end
end

return gameconst
