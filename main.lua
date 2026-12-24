local menu = require("system.menuS")
GSM = require("system.GameStateManager")
Playing = require("system.playS")
Controls = require("system.controls")
-- should i have written comments?

local gMenu 


--[[ add sfx, bug fixes, music, sprites, better pause,
projectile crashing and more waves, better physics too.
            ]]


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

