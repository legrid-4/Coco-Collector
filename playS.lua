local Player = require("player")


local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)
    instance.player1 = nil
    return instance
end

function play:load()
     self.player1 = Player.new(100,100)
end
function play:update(dt)
    self.player1:update(dt)
end

function play:draw()
    self.player1:draw()
end

return play