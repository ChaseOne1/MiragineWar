---@class PreRender
local M = {}

---@param entity Entity
---@param callback function
---@return PreRender
function M.new(entity, callback) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return PreRender
function M.get(entity) error("undefined") return M end

return M
