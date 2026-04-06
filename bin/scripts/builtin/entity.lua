---@class Entity
---@field id integer
local M = {}

---@return Entity
function M.new() error("undefined") return M end

---@return boolean
function M:valid() error("undefined") return false end

function M:destroy() error("undefined") end

return M
