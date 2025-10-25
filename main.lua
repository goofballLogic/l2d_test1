local Sprite = require "sprite"
local math_ext = require "math_ext"
local inspect = require "inspect"

local rocket = Sprite.new("rocket.png", 30)
local enemy = Sprite.new("enemy.png", 20)

local stars = {}
local star_positions = {}

local current_point_scale

local function recalc_star_positions ()
    local width, height = love.graphics.getDimensions()
    current_point_scale = width / 10000
    for i, a in ipairs(stars) do
        star_positions[i] = {
            x = a.x * width / 10000,
            y = a.y * height / 10000,
            size = a.size * current_point_scale
        }
    end
end

function love.load()
    enemy.pos.x = 100
    for i=0,200 do
        table.insert(stars,{
            x = love.math.random(10000),
            y = love.math.random(10000),
            size = love.math.random(10)
        })
    end
    recalc_star_positions()
end

local rocket_commands = {
    ["left"] = { "rotation", -2 },
    ["right"] = { "rotation", 2 },
    ["up"] = { "speed", -20 },
    ["down"] = { "speed", 20 }
}

function love.update(dt)

    for key, action in pairs(rocket_commands) do
        if love.keyboard.isDown(key) then
            local prop = action[1]
            local mdt = action[2]
            rocket[prop] = rocket[prop] + mdt * dt
        end
    end
    if rocket.speed ~= 0 then
        rocket.speed = math_ext.round(rocket.speed * 0.99, 2)
        if not(love.keyboard.isDown("up") or love.keyboard.isDown("down")) then
            rocket:show("rocket_0.png", 30)
        else
            rocket:show("rocket.png", 30)
        end
    else
        rocket:show("rocket_stop.png", 30)
    end
    rocket:move()

end

function love.resize(width)

    local gw, gh = love.graphics.getDimensions()
  local ww, wh, flags = love.window.getMode()
  print(("resize: win=%dx%d  gfx=%dx%d  highdpi=%s")
    :format(ww,wh, gw,gh, tostring(flags.highdpi)))
    recalc_star_positions()
    rocket:rescale()
    enemy:rescale()

end

function love.draw()

    love.graphics.origin()
    for _, star in ipairs(star_positions) do
        love.graphics.circle("fill", star.x, star.y, star.size)
    end
    rocket:render()
    enemy:render()

end
