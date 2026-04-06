---@class UISoldier : Entity
---@field ui UIElement
---@field zindex ZIndex
---@field asf AnimSeqFrames
---@field texture Texture
---@field transform Transform
local UISoldier = {}
UISoldier.__index = UISoldier

local Entity <const> = require("builtin.entity")
local UIElement <const> = require("builtin.components.UIElement")
local ZIndex <const> = require("builtin.components.ZIndex")
local Resources <const> = require("builtin.resources")
local Texture <const> = require("builtin.components.Texture")
local Transform <const> = require("builtin.components.Transform")

---@param resc string
---@param layout table
---@param mirrored boolean
---@param zindex ZIndexVal
---@return Entity|UISoldier
function UISoldier.new(resc, layout, mirrored, zindex)
    local self = setmetatable(Entity.new(), UISoldier)

    self.ui = UIElement.new(self, layout.anchor)

    self.zindex = ZIndex.new(self, zindex or require("constants.enumerations").ZIndex.UIELEMENT)

    self.asf = Resources.asf(resc, require("constants.indices").SOLDIERS)

    local anim <const> = require("constants.enumerations").SoldierAnim.ANIM_IDLE
    local srcFRect = self.asf:GetAnimSrcRect(anim - 1, 0)
    if mirrored then srcFRect.w = -srcFRect.w end
    self.texture = Texture.new(self, self.asf.m_Frames, srcFRect)


    if layout.size_ratio then
        self.transform = Transform.new(self, layout.transform.x, layout.transform.y,
            self.asf.m_Info[anim].width * layout.size_ratio/ 2.0,
            self.asf.m_Info[anim].height * layout.size_ratio / 2.0)
    else
        self.transform = Transform.new(self, layout.transform)
    end

    return self
end

---@param animation SoldierAnim
function UISoldier:act(animation)
    local srcFRect = self.asf:GetAnimSrcRect(animation - 1, 0)
    if self.texture.m_SrcFRect.w < 0 then srcFRect.w = -srcFRect.w end
    self.texture.m_SrcFRect = srcFRect -- this function expects raw index
end

return UISoldier
