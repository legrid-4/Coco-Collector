local menu = require("system.menuS")
GSM = require("system.GameStateManager")
Playing = require("system.playS")
-- should i have written comments?

local gMenu 


function love.load()
    
     
     gamestate = GSM.new()
     gamestate:changeState(menu.new())
    print("son")
end

function love.update(dt)
        --
        gamestate:update(dt)
        
end

function love.draw()
    --
    gamestate:draw()
    
end

function love.keypressed(key)
    gamestate:keypressed(key)
end

