---@class SDL_FRect
---@field x number
---@field y number
---@field w number
---@field h number
local M = { x = 0.0, y = 0.0, w = 0.0, h = 0.0 }

---@param x number
---@param y number
---@param w number
---@param h number
---@return SDL_FRect
function M.new(x, y, w, h) error("undefined") return M end

return M
