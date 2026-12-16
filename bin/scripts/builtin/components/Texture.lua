---@class Texture
---@field m_SrcFRect SDL_FRect|nil
---@field m_pTexture any|nil
local M = {}

---@param entity Entity
---@param texture userdata
---@return Texture
function M.new(entity, texture) error("undefined") return M end

---@param entity Entity
---@param texture userdata
---@param src_rect SDL_FRect
---@return Texture
function M.new(entity, texture, src_rect) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Texture
function M.get(entity) error("undefined") return M end

return M
