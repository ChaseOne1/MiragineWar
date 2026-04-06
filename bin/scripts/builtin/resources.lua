---@class Resources
return {
    ---@param res string
    ---@param idx string
    ---@return userdata
    texture = function (res, idx) error("undefined") end,

    ---@param res string
    ---@param idx string
    ---@return userdata
    font = function (res, idx) error("undefined") end,

    ---@param res string
    ---@param idx string
    ---@return AnimSeqFrames
    asf = function (res, idx) error("undefined") end,

    ---@param res string
    ---@param idx string
    ---@return Mox
    mox = function (res, idx) error("undefined") end,
}
