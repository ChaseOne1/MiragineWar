local Anchor <const> = require("constants.enumerations").Anchor
local rescs <const> = require("constants.resources")
local Alignment <const> = require("constants.enumerations").Alignment
local Color <const> = require("constants.enumerations").Color

return {
    selector = {
        base = {
            anchor = Anchor.MiddleBottom,
            transform = { x = 0.0, y = -100.0, w = 0.0, h = 0.0 }
        },
        box = {
            anchor = Anchor.MiddleBottom,
            transform = { x = 0.0, y = -40.0, w = 30.0, h = 30.0 }
        },
        soldier = {
            size_ratio = 0.8
        }
    },

    timer = {
        ---@type Layout
        layout = {
            anchor = Anchor.MiddleTop,
            transform = { x = 0.0, y = 45.0, w = 15.0, h = 0.0 },
        },

        ---@type MessageStyle
        style = {
            font = rescs.FONT.SUBTITLE_TTF,
            color = Color.BLACK,
            alignment = Alignment.CENTER,
            box = rescs.MSGBOX.BUBBLE_MOX,
        }
    }
}
