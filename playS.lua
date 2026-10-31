local Player = require("player")
local prjctile = require("projectile")

local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)
    instance.player1 = nil
    instance.groundY = 400
    instance.projectile = nil
    return instance
end

function play:load()
     self.player1 = Player.new(300,100)
     self.projectile = prjctile.new(0,200)
end

function play:update(dt)
    
    if self.player1.playerY >= self.groundY - 100 then
        self.player1.playerY = self.groundY - 100
        self.player1.vertVelocity = 0
        self.player1.isOnground = true
    end

    if self.projectile ~= nil and self.projectile.px + 50 >= self.player1.playerX then
        self.projectile.show = false
        self.player1.health = self.player1.health - self.projectile.damage
        self.projectile = nil
    end

    self.player1:update(dt)
    if self.projectile ~= nil then
        self.projectile:update(dt)
    end
end

function play:draw()
    self.player1:draw()
    if self.projectile ~= nil and  self.projectile.show then
        self.projectile:draw()
    end
    love.graphics.rectangle("fill", 0, self.groundY,800, 100)
end

function play:keypressed(key)
    self.player1:keypressed(key)
    if key == "b" then
        self.projectile = prjctile.new(0, 200)
    end
end

return play