local player = require("player")
local menu = require("menuS")
local gsm = require("GameStateManager")
local play = require("playS")
-- should i have written comments?
local charcter
local gMenu 
local gamestate
local playing

function love.load()
    will = love.graphics.newImage("sprites/noname.png")
    
     charcter = player.new(100,100)
     gamestate = gsm.new()
     gamestate:changeState(menu.new())
end

function love.update(dt)
        --charcter:update(dt)
        gamestate:update(dt)
end

function love.draw()
    --charcter:draw()
    gamestate:draw()
    love.graphics.draw(will,400,250 ,nil,0.1)
end

function love.keypressed()
    gamestate:keypressed(l)
end

