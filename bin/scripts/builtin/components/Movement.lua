---@class Movement
---@field m_Velocity Vec2
---@field m_Acceleration Vec2
local M = {}

---@param entity Entity
---@param velocity? table
---@param acceleration? table
---@return Movement
function M.new(entity, velocity, acceleration) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Movement
function M.get(entity) error("undefined") return M end

return M
