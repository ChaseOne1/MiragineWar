local M = {}

local Resources <const> = require("builtin.resources")
local Timer <const>     = require("builtin.timer")
local Time <const>      = require("builtin.time")
local Soldier <const>   = require("models.Soldier")
local gameconst <const> = require("constants.gameconst")
local combat            = require("protocols.CombatService")
local Message <const>   = require("models.Message")
local UISprite <const> = require("models.UISprite")
local UISoldier <const> = require("models.UISoldier")
    local utils <const> = require("utils")

---@param match Match
function M.init(match)
    BattlefieldScene = {
        match = match,
        cells = {},
        formation_list = {},
        timer = {
            sid = 0,
            time = 0,
            msg = nil,
            first_round_time_sec = 5,
            round_time_sec = 30
        },
    }

    M.setup_soldier_selector()
    M.setup_formation_rpc()
    M.setup_timer()
end

function M.destroy()
    Timer.del_timer(BattlefieldScene.timer.sid)
end

function M.setup_soldier_selector()
    local layouts <const> = require("layouts.BattlefieldScene").selector
    local soldier_rescs <const> = require("constants.resources").SOLDIER_MENU
    local gameui_idx <const> = require("constants.indices").INGAMEUI
    local zindex <const> = require("constants.enumerations").ZIndex.UIELEMENT
    local soldiers <const> = require("constants.gameconst").soldier_list
    local layout = utils.table_clone(layouts.box)
    layout.size_ratio = layouts.soldier.size_ratio
    layout.transform.x = layouts.base.transform.x - (#soldiers / 2 - 0.5) * layouts.box.transform.w * 2

    -- TODO: right click clear formation
    for i = 1, #soldiers, 1 do
        local cell = {
            layout = utils.table_clone(layout),
            background = nil, soldier = nil,
            mask = nil, outline = nil, clickable = nil
        }
        table.insert(BattlefieldScene.cells, cell)

        cell.background = UISprite.new(
            Resources.texture(soldier_rescs.SOLDIER_ICON_BG_IMG, gameui_idx),
            cell.layout, zindex
        )
        cell.background:set_clickable(nil, function()
            if cell.mask then
                cell.mask:destroy() cell.mask = nil
                cell.outline:destroy() cell.outline = nil
                for index, value in ipairs(BattlefieldScene.formation_list) do
                    if value == i then table.remove(BattlefieldScene.formation_list, index) break end
                end
            else
                cell.mask = UISprite.new(
                    Resources.texture(soldier_rescs.SOLDIER_ICON_HIGHLIGHT_MASK_IMG, gameui_idx),
                    cell.layout, zindex + 3)
                cell.outline = UISprite.new(
                    Resources.texture(soldier_rescs.SOLDIER_ICON_HIGHLIGHT_OUTLINE_IMG, gameui_idx),
                    cell.layout, zindex + 2)
                table.insert(BattlefieldScene.formation_list, i)
            end
        end)

        cell.soldier = UISoldier.new(soldiers[i], cell.layout, false, zindex + 1)
        layout.transform.x = layout.transform.x + layouts.box.transform.w * 2
    end
end

local function GetRoundCountdown(start_time)
    return start_time - (Time.now_sec() - BattlefieldScene.timer.time)
end

local function InquireFormationReq()
    Timer.del_timer(BattlefieldScene.timer.sid)
    BattlefieldScene.timer.time = Time.now_sec()
    BattlefieldScene.timer.sid = Timer.add_timer(500, function()
        local countdown <const> = GetRoundCountdown(BattlefieldScene.timer.round_time_sec)
        BattlefieldScene.timer.msg:set_text(string.format("%d", countdown))
        if countdown == 0 then return false end
        return true
    end, true)

    local service <const> = require("protocols.CombatService")
    service.server.InquireFormationRsp(BattlefieldScene.formation_list)
end

local function MyFormationSpawnNotify(formation_list)
    local myself <const> = BattlefieldScene.match.myself
    for remote_id, soldier_idx in pairs(formation_list) do
        print("my:", remote_id, soldier_idx)
        Soldier.new(gameconst.soldier_list[soldier_idx],
            gameconst.World.anchor.get_camp_home(myself.camp) or gameconst.World.anchor.center,
            remote_id, myself.camp
        ):run()
    end
end

local function MyResourcesStatusNotify(resources_map)
    local myself = BattlefieldScene.match.myself
    myself.coin = resources_map.coin
    myself.income = resources_map.income
    myself.population = resources_map.population
end

local function OpponentFormationSpawnNotify(formation_list)
    local opponent <const> = BattlefieldScene.match.opponent
    for remote_id, soldier_idx in pairs(formation_list) do
        print("opponent:", remote_id, soldier_idx)
        Soldier.new(gameconst.soldier_list[soldier_idx],
            gameconst.World.anchor.get_camp_home(opponent.camp) or gameconst.World.anchor.center,
            remote_id, opponent.camp
        ):run()
    end
end

local function OpponentResourcesStatusNotify(resources_map)
    local opponent = BattlefieldScene.match.myself
    opponent.coin = resources_map.coin
    opponent.income = resources_map.income
    opponent.population = resources_map.population
end


function M.setup_formation_rpc()
    combat.client.InquireFormationReq = InquireFormationReq
    combat.client.MyFormationSpawnNotify = MyFormationSpawnNotify
    combat.client.MyResourcesStatusNotify= MyResourcesStatusNotify
    combat.client.OpponentFormationSpawnNotify = OpponentFormationSpawnNotify
    combat.client.OpponentResourcesStatusNotify= OpponentResourcesStatusNotify
end

function M.setup_timer()
    local layout <const> = require("layouts.BattlefieldScene").timer
    local config <const> = require("configs.system").BattlefieldScene
    BattlefieldScene.timer.msg = Message.new("--", layout.layout, layout.style)
    BattlefieldScene.timer.time = Time.now_sec()
    BattlefieldScene.timer.sid = Timer.add_timer(config.timer_refresh_interval_ms, function()
        local countdown <const> = GetRoundCountdown(BattlefieldScene.timer.first_round_time_sec)
        BattlefieldScene.timer.msg:set_text(string.format("%d", countdown))
        if countdown == 0 then return false end
        return true
    end, true)
end

return M
