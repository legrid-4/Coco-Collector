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
    instance.platforms = {}
    instance.waveNum = 1
    instance.waveDelay = 3
    instance.waveTimer = 0
    return instance
end

function play:load()
     self.player1 = Player.new(300,100)
     table.insert(self.platforms, platfrms.new(0,400, 800, 35))
     table.insert(self.platforms, platfrms.new(100,250,75, 18))
     table.insert(self.platforms, platfrms.new(550, 250, 75, 18))
     table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
     table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 3))
end

function play:update(dt)
    self.player1:update(dt)
    if #self.enemies == 0 then
        self.waveTimer = self.waveTimer + dt
        if self.waveTimer >= self.waveDelay then
            self:spawnWave()
        end
    end

    for i = #self.platforms, 1, -1 do 
        local plat = self.platforms[i]
        local overX = math.min(self.player1.x + self.player1.width - plat.x, plat.x + plat.width - self.player1.x)
        local overY = math.min(self.player1.y + self.player1.height - plat.y, plat.y + plat.height - plat.y)

        if Utils.collisionCheck(self.player1, plat) then
            if overX < overY then
                if self.player1.x + self.player1.width/2  < plat.x + plat.width/2  then
                    self.player1.x = plat.x - self.player1.width
                elseif self.player1.x + self.player1.width/2 > plat.x + plat.width/2  then
                    self.player1.x = plat.x + plat.width 
                end
                self.player1.horzVelocity = 0
            end
        end



        if Utils.collisionCheck(self.player1, plat) then
            if self.player1.vertVelocity > 0 then
            self.player1.y = plat.y - self.player1.height
                self.player1.isOnground = true
            self.player1.vertVelocity = 0
            elseif self.player1.vertVelocity < 0 then
                self.player1.y = plat.y + plat.height
            end
        end

    end

    for i = #self.projectiles, 1, -1  do
        local pro = self.projectiles[i]
        if not pro.reflected then
        pro:update(dt, self.player1, true)
        end
        if  Utils.collisionCheck(self.player1, pro) then
            if not pro.reflected then
                if self.player1.isParrying then
                    pro.reflected = true
                else
                    pro.show = false
                    self.player1:takeDamage(pro.damage)
                    table.remove(self.projectiles,i)
                end
            end
        end
         if #self.enemies == 0 and pro.reflected then
                pro:update(dt, nil, false)
            end
        for j = #self.enemies , 1, -1 do
            local en = self.enemies[j]
            if pro.reflected then
                pro:update(dt,en, true)
            end
            if Utils.collisionCheck(en, pro) and pro.reflected then
                pro.show = false
                en:takeDamage(pro.damage)
        
                table.remove(self.projectiles, i)
            end
        
           
        end
       
        if pro:offScreen() then
            table.remove(self.projectiles, i)
        end
    end

    for i = #self.enemies, 1,-1 do
        local en = self.enemies[i]
        en:update(dt, self.projectiles)
         if en.health == 0 then
                en.dead = true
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
           Utils.prin(tostring(self.enemies[i].dead))
    end

    for i,plat in ipairs(self.platforms) do
        plat:draw()
        
    end
end

function play:keypressed(key)
    self.player1:keypressed(key)
    if key == "r" then
        self:restart()
    end
end

function play:restart()
    self.player1.x = 300
    self.player1.y = 300
    
end

function play:spawnWave()
    self.waveNum = self.waveNum + 1
    if #self.enemies == 0 then
        if self.waveNum == 2 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[3].x, 350, 2))
        elseif self.waveNum == 3 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[3].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[1].x, 200, 2))
        elseif self.waveNum == 4 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[3].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[1].x, 200, 2))
            table.insert(self.enemies, Enemy.new(500 , 200, 2))
        end 
    end
    self.waveTimer = 0
end

return play