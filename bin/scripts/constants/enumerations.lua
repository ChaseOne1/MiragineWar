local M = {
    ---@alias Alignment 0|1|2
    Alignment = {
        LEFT   = 0,
        CENTER = 1,
        RIGHT  = 2,
    },

    ---@alias Anchor 
    ---|"AnchorNull"
    ---|"LeftTop"
    ---|"MiddleTop"
    ---|"RightTop"
    ---|"LeftCenter"
    ---|"MiddleCenter"
    ---|"RightCenter"
    ---|"LeftBottom"
    ---|"MiddleBottom"
    ---|"RightBottom"
    Anchor = {
        Null   = "AnchorNull",
        LeftTop      = "LeftTop",
        MiddleTop    = "MiddleTop",
        RightTop     = "RightTop",

        LeftCenter   = "LeftCenter",
        MiddleCenter = "MiddleCenter",
        RightCenter  = "RightCenter",

        LeftBottom   = "LeftBottom",
        MiddleBottom = "MiddleBottom",
        RightBottom  = "RightBottom",
    },

    ---@alias SoldierAnim 1|2|3|4
    SoldierAnim = {
        ANIM_IDLE   = 1,
        ANIM_RUN    = 2,
        ANIM_ATTACK = 3,
        ANIM_DIE    = 4,
        ANIM_NUM    = 4, -- index starts from 1 in lua
    },

    ---@class Color
    Color = {
        BLACK = { r = 0, g = 0, b = 0, a = 255 },
        WHITE = { r = 255, g = 255, b = 255, a = 255 }
    },

    ---@alias ZIndexVal number
    ZIndex = {
        GROUND    = 0,
        SOLDIER   = 512,
        UIELEMENT = 1024,
    },

    NetPriority = {
        IMMEDIATE_PRIORITY   = 0,
        HIGH_PRIORITY        = 1,
        MEDIUM_PRIORITY      = 2,
        LOW_PRIORITY         = 3,
        NUMBER_OF_PRIORITIES = 4,
    },

    NetReliability = {
        UNRELIABLE                        = 0,
        UNRELIABLE_SEQUENCED              = 1,
        RELIABLE                          = 2,
        RELIABLE_ORDERED                  = 3,
        RELIABLE_SEQUENCED                = 4,
        UNRELIABLE_WITH_ACK_RECEIPT       = 5,
        RELIABLE_WITH_ACK_RECEIPT         = 6,
        RELIABLE_ORDERED_WITH_ACK_RECEIPT = 7,
        NUMBER_OF_RELIABILITIES           = 8,
    },

    NetChannel = {
        RPC = 1,
    },

    NetDefaultRpcConfig = function () end,

    ---@alias Camp 1|2
    Camp = {
        RED = 1,
        BLUE = 2,
    }

}

M.NetDefaultRpcConfig = function() return M.NetPriority.HIGH_PRIORITY, M.NetReliability.RELIABLE, M.NetChannel.RPC end

return M
