---@class Soldier : Entity
---@field asf AnimSeqFramesComp
---@field zindex ZIndex
---@field texture Texture
---@field transform Transform
---@field tag SoldierTag
---@field sync Synchronize
---@field movement Movement
local Soldier = {}
Soldier.__index = Soldier

local Entity <const> = require("builtin.entity")
local ZIndex <const> = require("builtin.components.ZIndex")
local Resources <const> = require("builtin.resources")
local Texture <const> = require("builtin.components.Texture")
local Transform <const> = require("builtin.components.Transform")
local PreRender <const> = require("builtin.components.PreRender")
local ScriptLib <const> = require("builtin.script_lib")
local Movement <const> = require("builtin.components.Movement")
local SoldierTag <const> = require("builtin.components.SoldierTag")
local Synchronize <const> = require("builtin.components.Synchronize")
local enumerations <const> = require("constants.enumerations")
local AnimSeqFrames <const> = require("builtin.components.AnimSeqFrames")

---@param resc string
---@param transform table
---@param remote_id? integer
---@param mirrored_or_camp boolean|Camp
---@param zindex? ZIndexVal
---@return Entity|Soldier
function Soldier.new(resc, transform, remote_id, mirrored_or_camp, zindex)
    local self = setmetatable(Entity.new(), Soldier)

    local asf <const> = AnimSeqFrames.new(self, Resources.asf(resc, require("constants.indices").SOLDIERS))

    local config <const> = require("configs.system").Soldier
    ZIndex.new(self, zindex or require("constants.enumerations").ZIndex.SOLDIER + transform.y
        / require("constants.gameconst").World.region.w * config.zprecision)

    local anim <const> = require("constants.enumerations").SoldierAnim.ANIM_IDLE
    local srcFRect = asf.m_Asf:GetAnimSrcRect(anim - 1, 0)
    if mirrored_or_camp == true or mirrored_or_camp == enumerations.Camp.RED then srcFRect.w = -srcFRect.w end
    local texture <const> = Texture.new(self, asf.m_Asf.m_Frames, srcFRect)

    local ratio <const> = config.size_ratio
    self.transform = Transform.new(self, transform.x, transform.y,
        transform.w or asf.m_Asf.m_Info[anim].width * ratio / 2.0,
        transform.h or asf.m_Asf.m_Info[anim].height * ratio / 2.0)

    -- asf component must be existed
    self.prerender = PreRender.new(self, ScriptLib.generate_anim_callback(texture, anim, asf))

    SoldierTag.new(self)

    if remote_id then Synchronize.new(self, remote_id) end

    Movement.new(self)

    return self
end

---@param animation SoldierAnim
function Soldier:act(animation)
    local asf <const> = AnimSeqFrames.get(self)
    local srcFRect = asf.m_Asf:GetAnimSrcRect(animation - 1, 0)
    local texture <const> = Texture.get(self)
    if texture.m_SrcFRect.w < 0 then srcFRect.w = -srcFRect.w end
    texture.m_SrcFRect = srcFRect -- this function expects raw index

    local ratio <const> = require("configs.system").Soldier.size_ratio
    self.transform = Transform.new(self, self.transform.m_Position.x, self.transform.m_Position.y,
        asf.m_Asf.m_Info[animation].width * ratio / 2.0,
        asf.m_Asf.m_Info[animation].height * ratio / 2.0)

    self.prerender = PreRender.new(self, ScriptLib.generate_anim_callback(texture, animation, asf))
end

---@param velocity? Vec2
---@param accleration? Vec2
function Soldier:run(velocity, accleration)
    self:act(require("constants.enumerations").SoldierAnim.ANIM_RUN)
    if velocity or accleration then
        Movement.new(self, velocity or { x = 0.0, y = 0.0 }, accleration or { x = 0.0, y = 0.0 })
    end
end

function Soldier:stop()
    self:act(require("constants.enumerations").SoldierAnim.ANIM_IDLE)
    Movement.remove(self)
end

return Soldier
