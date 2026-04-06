---@class UIElement
local M = {}

---@param entity Entity
---@param anchor string
---@return UIElement
function M.new(entity, anchor) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return UIElement
function M.get(entity) error("undefined") return M end

return M
