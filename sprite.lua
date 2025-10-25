local math_ext = require "math_ext"
local Sprite = {}

function Sprite:rescale()
    local width = love.graphics.getWidth()
    self.size = width / self.size_factor
    self.imageSize = self.image:getWidth()
    self.scale = self.size / self.image:getWidth()
end

function Sprite:render()
    love.graphics.draw(
        self.image,
        self.pos.x,
        self.pos.y,
        self.rotation,
        self.scale,
        self.scale,
        self.imageSize / 2,
        self.imageSize / 2
    )
end

local image_cache = {}

function Sprite:show(imagePath, size)
    imagePath = "assets/" .. imagePath
    if self._imagePath ~= imagePath then
        self._imagePath = imagePath
        self.image = image_cache[imagePath] or love.graphics.newImage(imagePath)
        image_cache[imagePath] = self.image
        self.size_factor = size
        self:rescale()
    end
end

function Sprite:init(imagePath, size)
    local width, height = love.graphics.getDimensions()
    self.pos.x = (width / 2)
    self.pos.y = (height / 2)
    self:show(imagePath, size)
end

local function wrap(val, min, max)
    if val < min then
        return max
    elseif val > max then
        return min
    else
        return val
    end
end

function Sprite:move()
    local rounded_speed = math_ext.round(self.speed, 1)
    local dx = math.sin(self.rotation) * rounded_speed
    local dy = math.cos(self.rotation) * rounded_speed
    self.pos.y = self.pos.y + dy
    self.pos.x = self.pos.x - dx
    if self.wrap then
        local width, height = love.graphics.getDimensions()
        self.pos.x = wrap(self.pos.x, 0, width)
        self.pos.y = wrap(self.pos.y, 0, height)
    end
end

function Sprite.new(imagePath, size)
    local instance = setmetatable(
        {
            image = nil,
            pos = { x = 0, y = 0 },
            rotation = 0,
            speed = 0.0,
            scale = 0,
            size = 0,
            wrap = true
        },
        {
            __index = Sprite
        }
    )
    instance:init(imagePath, size)
    return instance
end

return Sprite
