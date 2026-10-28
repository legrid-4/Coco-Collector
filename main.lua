
local menu = require("menuS")
GSM = require("GameStateManager")
playing = require("playS")
-- should i have written comments?

local gMenu 


function love.load()
    will = love.graphics.newImage("sprites/noname.png")
     
     gamestate = GSM.new()
     gamestate:changeState(menu.new())

end

function love.update(dt)
        --
        gamestate:update(dt)
        
end

function love.draw()
    --
    gamestate:draw()
    love.graphics.draw(will,400,250 ,nil,0.1)
end

function love.keypressed(key)
    gamestate:keypressed(key)
end

