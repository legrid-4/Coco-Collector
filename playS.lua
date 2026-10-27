local player = require("player")


local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)
    instance.player = nil
    return instance
end

function play:load()
     self.player = player.new(100,100)
end
function play:update(dt)
    self.player:update(dt)
end

function play:draw()
    self.player:draw()
end

return play