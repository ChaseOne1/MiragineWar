---@class UISprite : Entity
---@field ui UIElement
---@field zindex ZIndex
---@field texture Texture
---@field transform Transform
local UISprite = {}
UISprite.__index = UISprite

local Entity <const> = require("builtin.entity")
local UIElement <const> = require("builtin.components.UIElement")
local ZIndex <const> = require("builtin.components.ZIndex")
local Texture <const> = require("builtin.components.Texture")
local Transform <const> = require("builtin.components.Transform")
local UIClickable <const> = require("builtin.components.UIClickable")

---@param texture userdata
---@param layout table
---@param zindex? ZIndexVal
---@return Entity|UISprite
function UISprite.new(texture, layout, zindex)
    local self = setmetatable(Entity.new(), UISprite)

    self.ui = UIElement.new(self, layout.anchor)

    self.zindex = ZIndex.new(self, zindex or require("constants.enumerations").ZIndex.UIELEMENT)

    self.texture = Texture.new(self, texture)

    self.transform = Transform.new(self, layout.transform)

    return self
end

---@param clickin? fun()
---@param clickout? fun()
---@param area? table<number, number, number, number>
function UISprite:set_clickable(clickin, clickout, area)
    if not clickin and not clickout then
        UIClickable.remove(self)
        return
    end

    if not area then
        area = {
            x = self.transform.m_Position.x,
            y = self.transform.m_Position.y,
            w = self.transform.m_HalfSize.x,
            h = self.transform.m_HalfSize.y
        }
    end

    if clickin and clickout then
        self.clickable = UIClickable.new(self, clickin, clickout, area.x, area.y, area.w, area.h)
    elseif clickout then
        self.clickable = UIClickable.new(self, clickout, area.x, area.y, area.w, area.h)
    end
end

return UISprite
