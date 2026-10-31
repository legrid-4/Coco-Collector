
local menu = require("menuS")
GSM = require("GameStateManager")
playing = require("playS")
-- should i have written comments?

local gMenu 


function love.load()
    
     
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
    
end

function love.keypressed(key)
    gamestate:keypressed(key)
end

