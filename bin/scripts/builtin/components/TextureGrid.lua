---@class TextureGrid
---@field m_fLeftWidth number
---@field m_fRightWidth number
---@field m_fTopHeight number
---@field m_fBottomHeight number
---@field m_fScale number
local M = { m_fLeftWidth = 0.0, m_fRightWidth = 0.0, m_fTopHeight = 0.0, m_fBottomHeight = 0.0, m_fScale = 1.0 }

---@param entity Entity
---@param header MoxHeader
---@param scale number
---@return TextureGrid
function M.new(entity, header, scale) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return TextureGrid
function M.get(entity) error("undefined") return M end

return M
