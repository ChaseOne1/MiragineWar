---@class ZIndex
---@field m_Index number
local M = { m_Index = 0.0 }

---@param entity Entity
---@param index number
---@return ZIndex
function M.new(entity, index) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return ZIndex
function M.get(entity) error("undefined") return M end

return M
