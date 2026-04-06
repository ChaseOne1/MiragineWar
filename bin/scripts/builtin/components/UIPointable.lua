---@class UIPointable
---@field m_Area table
local M = {}

---@param entity Entity
---@param on_point_in function
---@param cx number
---@param cy number
---@param hw number
---@param hh number
---@return UIPointable
function M.new(entity, on_point_in, cx, cy, hw, hh) error("undefined") return M end

---@param entity Entity
---@param on_point_in function
---@param on_point_out function
---@param cx number
---@param cy number
---@param hw number
---@param hh number
---@return UIPointable
function M.new(entity, on_point_in, on_point_out, cx, cy, hw, hh) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return UIPointable
function M.get(entity) error("undefined") return M end

return M
