local player = require("player")
local charcter

function love.load()
     charcter = player.new(100,100)
end

function love.update(dt)
    charcter:update(dt)
end

function love.draw()
    
    charcter:draw()
    
end
