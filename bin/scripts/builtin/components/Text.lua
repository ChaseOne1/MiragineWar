---@class Text
---@field m_Offset SDL_FPoint
local M = {}

---@param entity Entity
---@param text string
---@param font userdata
---@param font_size number|nil
---@return Text
function M.new(entity, text, font, font_size) error("undefined") return M end

---@param entity Entity
function M.remove(entity) error("undefined") end

---@param entity Entity
---@return boolean
function M.has(entity) error("undefined") return false end

---@param entity Entity
---@return Text
function M.get(entity) error("undefined") return M end

function M:SetFontWrapAlignment(alignment) error("undefined") end
function M:GetLogicalFontSize() error("undefined") return 0 end
function M:GetRenderedFontSize() error("undefined") return 0 end
function M:GetLogicalTextSize() error("undefined") return 0, 0 end
function M:GetRenderedTextSize() error("undefined") return 0, 0 end
function M:SetTextColor(color) error("undefined") end
function M:SetText(text) error("undefined") end
function M:SetTextWrapWhitespaceVisible(visible) error("undefined") end

return M
