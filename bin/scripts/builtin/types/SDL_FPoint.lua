---@class SDL_FPoint
---@field x number
---@field y number
local M = { x = 0.0, y = 0.0 }

---@param x number
---@param y number
---@return SDL_FPoint
function M.new(x, y) error("undefined") return M end

return M
