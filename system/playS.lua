local Player = require("entities.player")
local Utils = require("system.utils")
local Enemy = require("entities.enemy")
local platfrms = require("entities.platform")
local Token = require("entities.token")
local menu = require("system.menuS")
local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)
    instance.player1 = nil
    instance.projectiles = {}
    instance.enemies = {}
    instance.platforms = {}
    instance.tokens = {}
    instance.waveNum = 1
    instance.waveDelay = 3
    instance.waveTimer = 0
    instance.waveEnd = 4
    instance.status = "play"
    instance.startTimer = 3
    instance.startDelay = 0
    instance.spawnLimit = 10
    instance.spawnTimer = 10
    return instance
end

function play:load()
   --[[ local bgm = love.audio.newSource("", "stream")
    bgm:setLooping(true)
    bgm:play()]]

     self.player1 = Player.new(300,100)
     table.insert(self.platforms, platfrms.new(0,500, 800, 30)) --ground
     table.insert(self.platforms, platfrms.new(100,150,75, 14)) -- top 2
     table.insert(self.platforms, platfrms.new(550, 150, 75, 14))
     table.insert(self.platforms,platfrms.new(550, 450, 75, 14) ) --bottom 2
     table.insert(self.platforms,platfrms.new(350, 375, 75, 14) )
     table.insert(self.platforms,platfrms.new(200, 300, 75, 14) ) -- middle 2
     table.insert(self.platforms,platfrms.new(375, 225, 75, 14) )
     table.insert(self.platforms,platfrms.new(0, 350, 35, 14) ) --side 2
     table.insert(self.platforms,platfrms.new(765, 350, 35, 14) )
     table.insert(self.platforms,platfrms.new(600, 350, 75, 14) ) -- right platform
     table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
     table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 3))
     table.insert(self.tokens, Token.new(400,190))
end

function play:update(dt)
    
    if self.status == "pause" or self.status == "win" then
        return
    elseif self.status == "gameover" then
        self.startTimer = math.max(0, self.startTimer - dt)
        if self.startTimer <= self.startDelay then
            self:restart()
            self.startTimer = 3
            self.status = "play"
        else
            return
        end
    end

    self.player1:update(dt)

    if self.player1.health <= 0 then
        self.status = "gameover"
    end
    if #self.enemies == 0 and #self.tokens == 0 then
        self.waveTimer = self.waveTimer + dt
        if self.waveTimer >= self.waveDelay then
            self:spawnWave()
        end
    elseif self.spawnTimer <= 0 and #self.tokens ~= 0 then
        local platNum1 = math.random(2,10)
        
        table.insert(self.enemies, Enemy.new(self.platforms[platNum1].x + 30 , self.platforms[platNum1].y - 14, 2))
        self.spawnTimer = 10
    end

    self.spawnTimer = math.max(0,self.spawnTimer - dt)

    for i = #self.platforms, 1, -1 do 
        local plat = self.platforms[i]
        local overX = math.min(self.player1.x + self.player1.width - plat.x, plat.x + plat.width - self.player1.x)
        local overY = math.min(self.player1.y + self.player1.height - plat.y, plat.y + plat.height - self.player1.y)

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

    for i = #self.tokens, 1, -1 do
        local tok = self.tokens[i]
        tok:update(dt)
        if  Utils.collisionCheck(self.player1, tok) then
            table.remove(self.tokens, i)
            self.player1.tokenCount = self.player1.tokenCount + 1
        end
    end

    local parryBox = {
        x = self.player1.x,
        y = self.player1.y,
        width = self.player1.width + 10,
        height = self.player1.height + 10
    }

    for i = #self.projectiles, 1, -1  do
        local pro = self.projectiles[i]
        if not pro.reflected then
        pro:update(dt, self.player1, true, false)
           
        else
            if Utils.scan(pro.tie, self.enemies) and pro.reflected then
                for j = #self.enemies , 1, -1 do
                    local en = self.enemies[j]
                    if pro.reflected then
                        pro:update(dt,en, true, false)
                    end
                    if Utils.collisionCheck(en, pro) and pro.reflected then
                        pro.show = false
                        en:takeDamage(pro.damage)
                        table.remove(self.projectiles, i)
                    end
               
                end
            elseif pro.reflected and not Utils.scan(pro.tie, self.enemies) then
                pro:update(dt, nil, false, false)
            end
        end

        

        if self.player1.isParrying then
            if  Utils.collisionCheck(parryBox, pro) and not pro.reflected then
                pro.reflected = true
                self.player1.perfect = true
                self.player1.perfectWindow = 0.3
            end
        elseif self.player1.perfectParry then
            if  Utils.collisionCheck(parryBox, pro) and not pro.reflected then
                pro.reflected = true
                self.player1.perfectWindow = self.player1.perfectWindow + 0.3
            end
        
        else
            if Utils.collisionCheck(self.player1, pro) then
                if not pro.reflected then
                    pro.show = false
                    self.player1:takeDamage(pro.damage)
                    table.remove(self.projectiles, i)
                end
            end
        end

       
       
       

        if pro:offScreen() then
            table.remove(self.projectiles, i)
        end
    end

    for i = #self.enemies, 1,-1 do
        local en = self.enemies[i]
        en:update(dt, self.projectiles)
        if en.health == 0 and self.bossSpawned then
            table.remove(self.enemies, i)
            
        elseif en.health == 0 then
                
                self.player1:heal(25)
                table.remove(self.enemies, i)
        
        end
    end
    if self.player1.health >= 250 and self.waveNum > self.waveEnd then
        gamestate:changeState(BossStage.new())
    end
    if self.waveNum > self.waveEnd then
        self.status = "win"
    end
end

function play:draw()
    self.player1:draw()

    if #self.enemies == 0 and #self.tokens == 0 and self.waveNum ~= 5 then
        love.graphics.print("Start in: " .. self.waveTimer, 300, 100,0, 2, 2)
    end

    for i,pro in ipairs(self.projectiles) do
        if pro.show then
            pro:draw()
        end
         
    end
   
    for i, ene in ipairs(self.enemies) do
        ene:draw()
        
    end

    love.graphics.print("wave: " .. self.waveNum )
    for i,plat in ipairs(self.platforms) do
        plat:draw()
        
    end

    for i,tok in ipairs(self.tokens) do
        tok:draw()
    end

    if self.status == "gameover" then
        love.graphics.print("GAME OVER", 300,100, 0, 2, 2)
        love.graphics.print("Restart in: " .. self.startTimer, 300,150)
    elseif self.status == "win" then
        love.graphics.print("YOU WIN!", 300, 100, 0, 3, 3)
        love.graphics.print("you get a coco and a cookie!", 300,200)
        love.graphics.print("restart? [Y]/[N] ", 300, 300)
    end
    if self.status == "pause" then
        
        love.graphics.setColor(0,0,0,0.8)
        love.graphics.rectangle("fill",0,0, 800, 600)
        love.graphics.setColor(1,1,1,1)
        love.graphics.rectangle("line", 50, 50, 700, 500)
         love.graphics.print("TIP: pressing [s] begins fastfall, giving +10 defence ", 100, 500,0, 2)
        love.graphics.print("press space to continue", 100, 200,0,3,3)
        love.graphics.print("press r to restart", 100, 300,0,3,3)
        love.graphics.print("press q to return to main menu", 100,400,0, 3, 3)
    end
end

function play:keypressed(key)
    self.player1:keypressed(key)
    
    if key == "p" then
        self.status = "pause"
    end

    if self.status == "pause" then
        if key == "space" then
            self.status = "play"
        elseif key == "r" then
            self.status = "play"
            self:restart()
        elseif key == "q" then
            gamestate:changeState(menu.new())
        end
    end
    if self.status == "win" then
        if key == "y" then
            self:restart()
            self.status = "play"
        elseif key == "n" then
            gamestate:changeState(menu.new())
        end
    end
end

function play:restart()
    self.player1.x = 300
    self.player1.y = 300
    self.player1.health = 100
    self.player1.parryCooldown = 0
    self.waveNum = 1
    self.spawnTimer = 10
    self.enemies = {}
    self.projectiles = {}
    self.tokens = {}
    table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
    table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
    table.insert(self.tokens, Token.new(400,190))
end

function play:spawnWave()
    self.waveNum = self.waveNum + 1
    if #self.enemies == 0 then
        if self.waveNum == 2 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[3].x, 350, 2))
            for i = 0, 2 do
                local platNum2 = math.random(2,10)
                table.insert(self.tokens, Token.new(self.platforms[platNum2].x + 7, self.platforms[platNum2].y - 32))
            end
        elseif self.waveNum == 3 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[8].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[9].x, 200, 2))
            for i = 0, 3 do
                local platNum2 = math.random(2,10)
                table.insert(self.tokens, Token.new(self.platforms[platNum2].x + 7, self.platforms[platNum2].y - 32))
            end
        elseif self.waveNum == 4 then
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 200, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[2].x, 350, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[8].x, self.platforms[8].y - 15, 2))
            table.insert(self.enemies, Enemy.new(self.platforms[9].x, 200, 2))
            table.insert(self.enemies, Enemy.new(500 , 200, 2))
            for i = 0, 4 do
                local platNum2 = math.random(2,10)
                table.insert(self.tokens, Token.new(self.platforms[platNum2].x + 7, self.platforms[platNum2].y - 32))
            end
        end 
    end
    self.waveTimer = 0
end

return play