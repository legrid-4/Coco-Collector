local Player = require("entities.player")
local Utils = require("system.utils")
local platfrms = require("entities.platform")
local menu = require("system.menuS")
local Boss = require("entities.boss")
local Bstage = {}
Bstage.__index = Bstage

function Bstage.new()
    local instance = setmetatable({}, Bstage)
    instance.player1 = nil
    instance.projectiles = {}
    instance.enemies = {}
    instance.platforms = {}
    instance.status = "play"
    instance.startTimer = 3
    instance.startDelay = 0
    instance.boss = nil
    instance.bossSpawned = false
    return instance
end

function Bstage:load()
   

     self.player1 = Player.new(300,100)
     self.boss = Boss.new()
     table.insert(self.platforms, platfrms.new(0,500, 800, 30)) --ground
     table.insert(self.platforms, platfrms.new(100,400,75, 14)) -- top 2
     table.insert(self.platforms, platfrms.new(550, 400, 75, 14))
end

function Bstage:update(dt)
    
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
        for j = #self.projectiles, 1,-1 do 
            local pro = self.projectiles[j]
            if Utils.collisionCheck(pro,plat) then
                table.remove(self.projectiles, j)
            end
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
        if not pro.reflected  then
            if self.boss.spam then
            pro:update(dt, self.player1, true, false)
            elseif self.boss.hell then
                pro:update(dt, self.player1, false, true)
            end
           
        else
         
                
            if pro.reflected then
                pro:update(dt,self.boss, true, false)
                
            end
            if Utils.collisionCheck(self.boss, pro) and pro.reflected then
                pro.show = false
                self.boss:takeDamage(pro.damage)
                table.remove(self.projectiles, i)
            end
        
                
            
        end

        

        if self.player1.isParrying then
            if  Utils.collisionCheck(parryBox, pro) and not pro.reflected then
                pro.reflected = true
                self.player1.perfect = true
                self.player1.perfectWindow = 0.3
                self.player1:shieldDamge(0)
            end
        elseif self.player1.perfectParry then
            if  Utils.collisionCheck(parryBox, pro) and not pro.reflected then
                pro.reflected = true
                self.player1.perfectWindow = self.player1.perfectWindow + 0.3
                self.player1:shieldDamge(40)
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

        if self.boss ~= nil then
        self.boss:update(dt, self.projectiles)
        end
        if self.boss.health == 0  then
            self.boss = nil
            self.status = "win"
        end
    
    
end

function Bstage:draw()
    self.player1:draw()
    if self.boss ~= nil then
        self.boss:draw()
    end
    for i,pro in ipairs(self.projectiles) do
        if pro.show then
            pro:draw()
        end
         
    end
   

    
        
    

    
    for i,plat in ipairs(self.platforms) do
        plat:draw()
        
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

function Bstage:keypressed(key)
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

function Bstage:restart()
    self.player1.x = 300
    self.player1.y = 300
    self.player1.health = 100
    self.player1.parryCooldown = 0
    self.player1.recoverTime = 0
    self.player1.shield = 100
    self.projectiles = {}
    self.boss = nil
    self.boss = Boss.new()
end


return Bstage