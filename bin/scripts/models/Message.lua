---@class Message : Entity
---@field layout table
---@field style table
---@field ui UIElement
---@field zindex ZIndex
---@field text Text
---@field alignment Alignment
---@field transform Transform
---@field mox Mox
local Message = {}
Message.__index = Message

local Entity <const> = require("builtin.entity")
local UIElement <const> = require("builtin.components.UIElement")
local ZIndex <const> = require("builtin.components.ZIndex")
local Text <const> = require("builtin.components.Text")
local Resources <const> = require("builtin.resources")
local Texture <const> = require("builtin.components.Texture")
local TextureGrid <const> = require("builtin.components.TextureGrid")
local Transform <const> = require("builtin.components.Transform")
local UIClickable <const> = require("builtin.components.UIClickable")
local UIPointable <const> = require("builtin.components.UIPointable")

function Message.new(text, layout, style)
    local self = setmetatable(Entity.new(), Message)

    local utils <const> = require("utils")
    self.layout = utils.table_clone(layout)
    self.style = utils.table_clone(style)

    self.ui = UIElement.new(self, layout.anchor or require("constants.enumerations").Anchor.Null)

    self.zindex = ZIndex.new(self, layout and layout.zindex or require("constants.enumerations").ZIndex.UIELEMENT)

    local res <const>, idx <const> = require("constants.resources"), require("constants.indices")
    self.text = Text.new(self, text, Resources.font(style.font or res.FONT.SUBTITLE_TTF, idx.TEXT_STYLE), style.font_size)

    if style.color then self.text:SetTextColor(style.color) end
    if style.space_visible then self.text:SetTextWrapWhitespaceVisible(true) end

    local textrw <const>, _ <const> = self.text:GetRenderedTextSize()
    local Alignment <const> = require("constants.enumerations").Alignment
    self.alignment = style.alignment or Alignment.CENTER
    self.text:SetFontWrapAlignment(self.alignment)
    if self.alignment == Alignment.LEFT then self.text.m_Offset.x = textrw / 2.0
    elseif self.alignment == Alignment.RIGHT then self.text.m_Offset.x = textrw / -2.0
    end

    local trans = utils.table_clone(layout.transform)

    if style.box then -- set box here manully
        self.mox = Resources.mox(style.box, idx.TEXT_STYLE)
        self.texture = Texture.new(self, self.mox.m_Texture)
        local config <const> = require("configs.system").Text
        self.texture_grid = TextureGrid.new(self, self.mox.m_Header, config.default_box_scale *
            (style.font_size and style.font_size / config.default_font_size or 1.0))
        local textlw <const>, textlh <const> = self.text:GetLogicalTextSize()
        trans.w = ((self.mox.m_Header.left_width + self.mox.m_Header.right_width) * self.texture_grid.m_fScale + math.max(textlw, (trans.w or 0) * 2)) / 2.0
        trans.h = ((self.mox.m_Header.bottom_height + self.mox.m_Header.top_height) * self.texture_grid.m_fScale + math.max(textlh, (trans.h or 0) * 2)) / 2.0
    end

    self.transform = Transform.new(self, trans)

    return self
end

function Message:set_box(res)
    if res then
        self.mox = Resources.mox(res, require("constants.indices").TEXT_STYLE)
        self.texture = Texture.new(self, self.mox.m_Texture)
        local config <const> = require("configs.system").Text
        self.texture_grid = TextureGrid.new(self, self.mox.m_Header, config.default_box_scale *
            self.text:GetLogicalFontSize() / config.default_font_size)
        local textlw <const>, textlh <const> = self.text:GetLogicalTextSize()
        self.transform.m_HalfSize.x = ((self.mox.m_Header.left_width + self.mox.m_Header.right_width) *
            self.texture_grid.m_fScale + math.max(textlw, (self.layout.transform.w or 0) * 2)) / 2.0
        self.transform.m_HalfSize.y = ((self.mox.m_Header.bottom_height + self.mox.m_Header.top_height) *
            self.texture_grid.m_fScale + math.max(textlh, (self.layout.transform.h or 0) * 2)) / 2.0
    else
        Texture.remove(self)
        TextureGrid.remove(self)
        self.mox, self.texture, self.texture_grid = nil, nil, nil
        self.transform.m_HalfSize.x = 0.0
        self.transform.m_HalfSize.y = 0.0
    end
end

function Message:set_clickable(clickin, clickout, area)
    if not clickin and not clickout then
        UIClickable.remove(self)
        return
    end

    if not area then
        area = {
            x = self.transform.m_Position.x + self.text.m_Offset.x,
            y = self.transform.m_Position.y + self.text.m_Offset.y,
            w = self.transform.m_HalfSize.x,
            h = self.transform.m_HalfSize.y
        }
        if not self.mox then
            area.w, area.h = self.text:GetLogicalTextSize()
        end
    end

    if clickin and clickout then
        self.clickable = UIClickable.new(self, clickin, clickout, area.x, area.y, area.w, area.h)
    elseif clickout then
        self.clickable = UIClickable.new(self, clickout, area.x, area.y, area.w, area.h)
    end
end

function Message:set_pointable(pointin, pointout, area)
    if not pointin and not pointout then
        UIPointable.remove(self)
        return
    end

    if not area then
        area = {
            x = self.transform.m_Position.x + self.text.m_Offset.x,
            y = self.transform.m_Position.y + self.text.m_Offset.y,
            w = self.transform.m_HalfSize.x,
            h = self.transform.m_HalfSize.y
        }
        if not self.mox then area.w, area.h = self.text:GetLogicalTextSize() end
    end
    if pointin and pointout then
        self.pointable = UIPointable.new(self, pointin, pointout, area.x, area.y, area.w, area.h)
    else
        self.pointable = UIPointable.new(self, pointin, area.x, area.y, area.w, area.h)
    end
end

function Message:set_text(text)
    self.text:SetText(text)

    local textrw <const>, _ <const> = self.text:GetRenderedTextSize()
    local Alignment <const> = require("constants.enumerations").Alignment

    if self.alignment == Alignment.LEFT then
        self.text.m_Offset.x = textrw / 2.0
    elseif self.alignment == Alignment.RIGHT then
        self.text.m_Offset.x = textrw / -2.0
    end

    if self.mox then
        local textlw <const>, textlh <const> = self.text:GetLogicalTextSize()
        self.transform.m_HalfSize.x = ((self.mox.m_Header.left_width + self.mox.m_Header.right_width) *
            self.texture_grid.m_fScale + math.max(textlw, (self.layout.transform.w or 0) * 2)) / 2.0
        self.transform.m_HalfSize.y = ((self.mox.m_Header.bottom_height + self.mox.m_Header.top_height) *
            self.texture_grid.m_fScale + math.max(textlh, (self.layout.transform.h or 0) * 2)) / 2.0
    end

    self:set_pointable()
    self:set_clickable()
end

return Message
