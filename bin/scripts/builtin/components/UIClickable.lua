---@class UIClickable
---@field m_Area table
local M = {}

---@param entity Entity
---@param on_click_out function
---@param cx number
---@param cy number
---@param hw number
---@param hh number
---@return UIClickable
function M.new(entity, on_click_out, cx, cy, hw, hh) error("undefined") return M end

---@param entity Entity
---@param on_click_in function
---@param on_click_out function
---@param cx number
---@param cy number
---@param hw number
---@param hh number
---@return UIClickable
function M.new(entity, on_click_in, on_click_out, cx, cy, hw, hh) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return UIClickable
function M.get(entity) error("undefined") return M end

return M
