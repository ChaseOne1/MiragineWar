---@class Synchronize
---@field m_RemoteID integer
local M = {}

---@param entity Entity
---@param remote_id integer
---@return Synchronize
function M.new(entity, remote_id) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Synchronize
function M.get(entity) error("undefined") return M end

return M
