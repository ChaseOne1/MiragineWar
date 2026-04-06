---@class Transform
---@field m_Position Vec2
---@field m_HalfSize Vec2
local M = {}

---@param entity Entity
---@param transform_or_cx table|number
---@param cy? number
---@param hw? number
---@param hh? number
function M.new(entity, transform_or_cx, cy, hw, hh) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Transform
function M.get(entity) error("undefined") return M end

return M
