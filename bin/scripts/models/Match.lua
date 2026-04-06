---@class Player
---@field name string
---@field camp Camp
---@field coin integer
---@field income integer
---@field population integer

---@class Match
---@field myself Player
---@field opponent Player
local Match = {}
Match.__index = Match

local gameconst <const> = require("constants.gameconst")
local Camp <const> = require("constants.enumerations").Camp

---@param my_name string
---@param opponent_name string
---@param my_camp? Camp
---@param opponent_camp? Camp
---@return Match
function Match.new(my_name, opponent_name, my_camp, opponent_camp)
    local self = setmetatable({}, Match)

    if my_camp then
        opponent_camp = my_camp == Camp.BLUE and Camp.RED or Camp.BLUE
    elseif opponent_camp then
        my_camp = opponent_camp == Camp.BLUE and Camp.RED or Camp.BLUE
    else
        error("my_camp and opponent_camp cannot both be nil")
    end

    self.myself = {
        name = my_name,
        camp = my_camp,
        coin = gameconst.Match.coin_init,
        income = gameconst.Match.income_init,
        population = gameconst.Match.population_init
    }

    self.opponent = {
        name = opponent_name,
        camp = opponent_camp,
        coin = gameconst.Match.coin_init,
        income = gameconst.Match.income_init,
        population = gameconst.Match.population_init
    }

    return self
end

return Match
