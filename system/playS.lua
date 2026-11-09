local Player = require("entities.player")
local prjctile = require("entities.projectile")
local Utils = require("system.utils")
local Enemy = require("entities.enemy")
local platfrms = require("entities.platform")

local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)
    instance.player1 = nil
    instance.ground = nil
    instance.projectiles = {}
    instance.enemies = {}
    instance.enemy1 = nil
    instance.platform1 = nil
    instance.platform2 = nil
    return instance
end

function play:load()
     self.player1 = Player.new(300,100)
     --self.enemy1 = Enemy.new(50,350)
     self.ground = platfrms.new(0,400, 800, 100)
     self.platform1 = platfrms.new(100,300,200, 50)
     self.platform2 = platfrms.new(550, 250, 200, 50 )
     table.insert(self.enemies, Enemy.new(self.platform1.x, 250, 2))
     table.insert(self.enemies, Enemy.new(self.ground.x, 350, 3))
end

function play:update(dt)
    self.player1:update(dt)
    

    if self.player1.y >= self.ground.y - 50 then
        self.player1.y = self.ground.y - 50
        self.player1.vertVelocity = 0
        self.player1.isOnground = true
    end


    local overX = math.min(self.player1.x + self.player1.width - self.platform1.x, self.platform1.x + self.platform1.width - self.player1.x)
    local overY = math.min(self.player1.y + self.player1.height - self.platform1.y, self.platform1.y + self.platform1.height - self.platform1.y)

    if Utils.collisionCheck(self.player1, self.platform1) then
        if overX < overY then
            if self.player1.x + self.player1.width/2  < self.platform1.x + self.platform1.width/2  then
                self.player1.x = self.platform1.x - self.player1.width
            elseif self.player1.x + self.player1.width/2 > self.platform1.x + self.platform1.width/2  then
                self.player1.x = self.platform1.x + self.platform1.width 
            end
            self.player1.horzVelocity = 0
        end
    end
    local over1X = math.min(self.player1.x + self.player1.width - self.platform2.x, self.platform2.x + self.platform2.width - self.player1.x)
    local over2Y = math.min(self.player1.y + self.player1.height - self.platform2.y, self.platform2.y + self.platform2.height - self.platform2.y)
    if Utils.collisionCheck(self.player1, self.platform2) then
        if over1X < over2Y then
            if self.player1.horzVelocity > 0 then
                self.player1.x = self.platform2.x - self.player1.width
            elseif self.player1.horzVelocity< 0 then
                self.player1.x = self.platform2.x + self.platform2.width 
            end
            self.player1.horzVelocity = 0
        end
    end


    if Utils.collisionCheck(self.player1, self.platform1) then
        if self.player1.vertVelocity > 0 then
           self.player1.y = self.platform1.y - self.player1.height
            self.player1.isOnground = true
           self.player1.vertVelocity = 0
        elseif self.player1.vertVelocity < 0 then
            self.player1.y = self.platform1.y + self.platform1.height
        end
    end

    
    if Utils.collisionCheck(self.player1, self.platform2) then
        if self.player1.vertVelocity > 0 then
           self.player1.y = self.platform2.y - self.player1.height
            self.player1.isOnground = true
           self.player1.vertVelocity = 0
        elseif self.player1.vertVelocity < 0 then
            self.player1.y = self.platform2.y + self.platform2.height
        end
    end



    for i = #self.projectiles, 1, -1  do 
        local pro = self.projectiles[i]
        pro:update(dt)
        if  Utils.collisionCheck(self.player1, pro) then
            if not pro.reflected then
                if self.player1.isParrying then
                    pro:reverse()
                    pro.reflected = true
                else
                    pro.show = false
                    self.player1:takeDamage(pro.damage)
                    table.remove(self.projectiles,i)
                end
            end
        end

        if pro:offScreen() then
            table.remove(self.projectiles, i)
        end
    end

    for i = #self.enemies, 1,-1 do
    self.enemies[i]:update(dt, self.projectiles)
        for j = #self.projectiles, 1, -1 do
            if Utils.collisionCheck(self.enemies[i], self.projectiles[j]) and self.projectiles[j].reflected then
                self.projectiles[j].show = false
                self.enemies[i]:takeDamage(self.projectiles[j].damage)
                table.remove(self.projectiles, j)
            end
        end
        if self.enemies[i].health == 0 then
            table.remove(self.enemies, i)
        end
    end
end

function play:draw()
    self.player1:draw()
    for i,pro in ipairs(self.projectiles) do
        if pro.show then
            pro:draw()
        end
    end

    for i, ene in ipairs(self.enemies) do
        ene:draw()

    end
    self.ground:draw()
    self.platform1:draw()
    self.platform2:draw()
  
    Utils.showPoint(self.platform1)
end

function play:keypressed(key)
    self.player1:keypressed(key)
end


return play