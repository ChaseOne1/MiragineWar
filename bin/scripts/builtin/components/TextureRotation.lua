---@class TextureRotation
---@field m_fAngle number
---@field m_RotationPivot SDL_FPoint|nil
local M = { m_fAngle = 0.0 }

---@param entity Entity
---@return TextureRotation
function M.new(entity) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return TextureRotation
function M.get(entity) error("undefined") return M end

return M
