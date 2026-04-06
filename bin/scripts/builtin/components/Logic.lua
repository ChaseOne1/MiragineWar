---@class Logic
local M = {}

---@param entity Entity
---@param tick_fn function
---@return Logic
function M.new(entity, tick_fn) error("undefined") return M end

---@param entity Entity
---@param enter_fn function
---@param tick_fn function
---@param exit_fn function
---@return Logic
function M.new(entity, enter_fn, tick_fn, exit_fn) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Logic
function M.get(entity) error("undefined") return M end

return M
