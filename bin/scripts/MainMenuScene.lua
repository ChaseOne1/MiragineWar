local UISprite <const>     = require("models.UISprite")
local Message <const>      = require("models.Message")
local Soldier <const>      = require("models.Soldier")
local system <const>       = require("configs.system").MainMenuScene
local language <const>     = require("configs.language_chs")
local gameconst <const>    = require("constants.gameconst")
local Sprite <const>       = require("models.Sprite")
local enumerations <const> = require("constants.enumerations")
local Resources <const>    = require("builtin.resources")
local Timer <const>        = require("builtin.timer")
local Time <const>         = require("builtin.time")
local Logic <const>        = require("builtin.components.Logic")
local resources <const>    = require("constants.resources")
local indices <const>      = require("constants.indices")
local layouts <const>      = require("layouts.MainMenuScene")
local matchmaking <const>  = require("protocols.MatchmakingService")
local Match <const>        = require("models.Match")
local Transform <const>    = require("builtin.components.Transform")

local M = {}

function M.init()
    MainMenuScene = {
        ---@type UISprite
        title = nil,
        ---@type Message
        watermark = nil,
        ---@type Message
        loading = nil,
        grounds = {},
        soldiers = {},
        buttons = {},
        ---@type string
        player_name = string.format("Player@%d", Time.game_start_time_sec())
    }

    M.draw_ground()
    M.draw_ui()
    M.spawn_soldiers()
end

function M.draw_ground()
    local ground_size <const> = { w = system.ground_size.hw * 2, h = system.ground_size.hh * 2 }
    for i = 0, gameconst.World.region.w, ground_size.w do
        table.insert(MainMenuScene.grounds,
            Sprite.new(Resources.texture(resources.GROUND_PNG, indices.ENV),
                { x = i, y = gameconst.World.region.h / 2.0, w = system.ground_size.hw, h = system.ground_size.hh },
                enumerations.ZIndex.GROUND)
        )
    end
end

---@param match Match
local function ChangeScene(match)
    MainMenuScene.loading:destroy()
    MainMenuScene.loading = nil

    require("BattlefieldScene").init(match)

    return false
end

local function MatchmakingRsp(opponent_name, opponent_camp)
    print("[RPC][R] MatchmakingRsp |", opponent_name, opponent_camp)

    matchmaking.client.MatchmakingRsp = nil

    MainMenuScene.title:destroy()
    MainMenuScene.title = nil

    for _, button in pairs(MainMenuScene.buttons) do
        button:destroy()
    end
    MainMenuScene.buttons = {}

    for _, soldier in pairs(MainMenuScene.soldiers) do
        soldier:destroy()
    end
    MainMenuScene.soldiers = {}

    local text = string.format("%s%s", language.matchmaking_prefix, opponent_name)
    MainMenuScene.loading = Message.new(text, layouts.loading.layout, layouts.loading.style)

    Timer.add_timer(2000, function()
        ChangeScene(Match.new(MainMenuScene.player_name, opponent_name, nil, opponent_camp))
        return false
    end, false)
end

function M.draw_ui()
    MainMenuScene.title = UISprite.new(Resources.texture(resources.TITLE_PNG, indices.MISC), layouts.title)

    MainMenuScene.watermark = Message.new("Build: 20260105\nAuthor: ChaseOne1", layouts.watermark.layout, layouts.watermark.style)

    -- start game button
    MainMenuScene.buttons.start = Message.new(language.start_game, layouts.start.layout, layouts.start.style)
    MainMenuScene.buttons.start:set_pointable(
        function() MainMenuScene.buttons.start:set_box(resources.MSGBOX.BUTTON_POINTED_MOX) end,
        function() MainMenuScene.buttons.start:set_box(resources.MSGBOX.BUTTON_MOX) end
    )
    MainMenuScene.buttons.start:set_clickable(
        function() MainMenuScene.buttons.start:set_box(resources.MSGBOX.BUTTON_POINTED_CLICKED_MOX) end,
        function()
            MainMenuScene.buttons.start:set_box(resources.MSGBOX.BUTTON_POINTED_MOX)
            matchmaking.server.MatchmakingReq(MainMenuScene.player_name)
            matchmaking.client.MatchmakingRsp = MatchmakingRsp
            end
    )

    -- exit game button
    MainMenuScene.buttons.exit = Message.new(language.exit_game, layouts.exit.layout, layouts.exit.style)
    MainMenuScene.buttons.exit:set_pointable(
        function() MainMenuScene.buttons.exit:set_box(resources.MSGBOX.BUTTON_POINTED_MOX) end,
        function() MainMenuScene.buttons.exit:set_box(resources.MSGBOX.BUTTON_MOX) end
    )
    MainMenuScene.buttons.exit:set_clickable(
        function() MainMenuScene.buttons.exit:set_box(resources.MSGBOX.BUTTON_POINTED_CLICKED_MOX) end,
        function() MainMenuScene.buttons.exit:set_box(resources.MSGBOX.BUTTON_POINTED_MOX) end
    )
end

function M.spawn_soldiers()
    local from_x <const>, from_y <const> = system.soldiers_from_cx, system.soldiers_from_cy
    local distance_x <const>, distance_y <const> = from_x.max - from_x.min, from_y.max - from_y.min
    local center <const> = require("constants.gameconst").World.anchor.center
    for i = 0, system.soldiers_num - 1, 1 do
        local mirrored <const> = i >= system.soldiers_num / 2
        local soldier = Soldier.new(
            gameconst.soldier_list[i % #gameconst.soldier_list + 1],
            {
                x = center.x + (mirrored and -1 or 1) * (from_x.min + distance_x * math.random()),
                y = from_y.min + distance_y * math.random()
            },
            nil,
            mirrored
        )
        soldier:run({ x = system.soldiers_speed * (mirrored and 1 or -1), y = 0.0 })
        local dest <const> = system.soldiers_from_cx.min + system.soldiers_float_dest_length * math.random()
        Logic.new(soldier, function()
            local transform = Transform.get(soldier)
            if (mirrored and transform.m_Position.x >= center.x - dest)
              or (not mirrored and transform.m_Position.x <= center.x + dest) then
              soldier:stop()
              Timer.add_timer(0, function() Logic.remove(soldier) return false
              end, false)
            end
        end)
        table.insert(MainMenuScene.soldiers, soldier)
    end
end

return M
