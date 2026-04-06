local Alignment = require("constants.enumerations").Alignment
local Anchor = require("constants.enumerations").Anchor
local config = require("configs.system")
local rescs = require("constants.resources")
local Color = require("constants.enumerations").Color

return {
    ---@type Layout
    title = {
        anchor = Anchor.MiddleTop,
        transform = { x = 0.0, y = 100.0, w = 250.0, h = 79.0 }
    },

    watermark = {
        ---@type Layout
        layout = {
            anchor = Anchor.RightBottom,
            transform = { x = 0.0, y = -config.Text.default_font_size },
        },

        ---@type MessageStyle
        style = {
            font = rescs.FONT.SUBTITLE_TTF,
            alignment = Alignment.RIGHT,
        }
    },

    start = {
        ---@type Layout
        layout = {
            anchor = Anchor.MiddleCenter,
            transform = { x = 0.0, y = -55.0 }
        },

        ---@type MessageStyle
        style = {
            font = rescs.FONT.SUBTITLE_TTF,
            alignment = Alignment.CENTER,
            color = Color.BLACK,
            box = rescs.MSGBOX.BUTTON_MOX,
            space_visible = true,
        }
    },

    exit = {
        ---@type Layout
        layout = {
            anchor = Anchor.MiddleCenter,
            transform = { x = 0.0, y = 55.0 }
        },

        ---@type MessageStyle
        style = {
            font = rescs.FONT.SUBTITLE_TTF,
            alignment = Alignment.CENTER,
            color = Color.BLACK,
            box = rescs.MSGBOX.BUTTON_MOX,
            space_visible = true,
        }
    },

    loading = {
        ---@type Layout
        layout = {
            anchor = Anchor.MiddleCenter,
            transform = { x = 0.0, y = 0.0 }
        },

        ---@type MessageStyle
        style = {
            font = rescs.FONT.SUBTITLE_TTF,
            alignment = Alignment.CENTER,
            color = Color.BLACK,
            box = rescs.MSGBOX.ANNOUNCEMENT_MOX
        }
    }
}
