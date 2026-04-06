---@class Sprite : Entity
---@field zindex ZIndex
---@field texture Texture
---@field transform Transform
local Sprite = {}
Sprite.__index = Sprite

local Entity <const> = require("builtin.entity")
local ZIndex <const> = require("builtin.components.ZIndex")
local Texture <const> = require("builtin.components.Texture")
local Transform <const> = require("builtin.components.Transform")

---@param texture userdata
---@param transform table
---@param zindex ZIndexVal
---@return nil
function Sprite.new(texture, transform, zindex)
    local self = setmetatable(Entity.new(), Sprite)

    if not zindex then error("zindex not specified") return nil end
    self.zindex = ZIndex.new(self, zindex)

    self.texture = Texture.new(self, texture)

    self.transform = Transform.new(self, transform)

    return self
end

return Sprite
