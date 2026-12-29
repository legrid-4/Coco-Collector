local Utils = require "system.utils"
local player = {}
player.__index = player 

local perfect_window = 0.15
local parry_window = 0.25
local flash_window = 0.2
local max_health = 100

function player.new(playerX, playerY)
   local instance =  setmetatable({}, player)
    instance.x = playerX
    instance.y = playerY 
    instance.health = max_health
    instance.defence = 0
    instance.speed = 500
    instance.horzVelocity = 0
    instance.gravity = -9.8
    instance.vertVelocity = 100
    instance.acceleration = 0.1
    instance.isParrying = false
    instance.parryWindow = 0
    instance.isOnground = false 
    instance.height = 14
    instance.width = 14
    instance.flashTimer = 0
    instance.damageTaken = false
    instance.parryCooldown = 0
    instance.healed = false
    instance.perfect = false
    instance.perfectParry = false
    instance.perfectWindow = 0
    instance.fastfalling = false
    instance.tokenCount = 0
    instance.afterImages = {}
    instance.imageTimer = 0.02
    instance.shield = 150
    instance.recoverTime = 2
    return instance
end

function player.load()
    
end 

function player:update(dt)
    --afterimages
    for i = #self.afterImages ,1,-1 do
        local img = self.afterImages[i]
        img[3] = img[3] - dt
        if img[3] <= 0 then
            table.remove(self.afterImages, i)
        end
    end

    if self.imageTimer >= 0 then
        self.imageTimer = math.max(0,self.imageTimer - dt)
    end
    -- player controls
    self.defence = 0
    self.horzVelocity = 0
    if love.keyboard.isDown("a") then
        self.horzVelocity = -Utils.lerp(self.horzVelocity, 1000, 15 * dt)
    elseif love.keyboard.isDown("d") then
        self.horzVelocity = Utils.lerp(self.horzVelocity, 1000, 15 * dt)
    elseif love.keyboard.isDown("s") and not self.isOnground then
        self.defence = 10
        self.vertVelocity = Utils.lerp(self.vertVelocity, 1000, 5* dt)
        if self.imageTimer <= 0 then
            table.insert(self.afterImages, {self.x, self.y, 0.3})
            self.imageTimer = 0
        end
    end

   
    --gravity and parry
    self.vertVelocity = self.vertVelocity - self.gravity 
    self.y = self.y + self.vertVelocity * dt
    
    self.x = self.x + self.horzVelocity * dt
    self.x = Utils.clamp(self.x, 0 , 800 - self.width)
    --parry window
    if self.shield <= 0 then
      self.recoverTime = math.max(0,self.recoverTime - dt )
    end
    if self.recoverTime <= 0 then
        self.shield = 150
        self.recoverTime = 2
    end
    if self.parryCooldown >= 0  then
        self.parryCooldown = math.max(0, self.parryCooldown - dt)
    end

    if self.perfectWindow >= 0 then
        self.perfectWindow = math.max(0,self.perfectWindow - dt)
    end
    if self.perfectWindow <= 0 then
            self.perfect = false
        end
    if self.perfectParry then
        self.parryWindow = math.max(0,self.parryWindow - dt)
        if self.parryWindow <= 0 then
            self.perfectParry = false
        end
        
    elseif self.isParrying then 
        self.parryWindow = math.max(0,self.parryWindow - dt)
        if self.parryWindow <= 0 then
            self.isParrying = false
        end
        
    end


    --damage display    
    self.flashTimer = math.max(0,self.flashTimer - dt)
    if self.flashTimer <= 0 then
        if self.damageTaken then
        self.damageTaken = false
        elseif self.healed then
            self.healed = false
        end
    end
end

function player:draw()

     love.graphics.rectangle("fill", self.x , self.y, self.height, self.width)
      love.graphics.circle("fill", 780, 20, 10)
        --parry visual 
     for i,v in ipairs(self.afterImages) do
        love.graphics.setColor(1,1,1,v[3])
        love.graphics.rectangle("fill", v[1], v[2], self.height, self.width)

     end
     if self.perfectParry then
        love.graphics.setColor(1,1,0, Utils.lerp(1,0,  0.2) )
        love.graphics.setLineWidth(10)
        love.graphics.rectangle("line", self.x, self.y, self.height, self.width)
         love.graphics.circle("fill", 780, 20, 10)
    
     elseif self.isParrying then 
        love.graphics.setColor(0,0,1)
        love.graphics.rectangle("fill",self.x, self.y,self.height, self.width )  
        love.graphics.circle("fill", 780, 20, 10)
     elseif self.parryCooldown > 0  then
        love.graphics.setColor(0,0,1, 0.6)
        if self.shield <= 0 then 
            love.graphics.rectangle("fill", self.x, self.y, self.height, self.width)
        end
        love.graphics.circle("fill", 780, 20, 10)
     
     end

     if self.damageTaken then
        love.graphics.setColor(1,0,0)
     elseif self.healed then
        love.graphics.setColor(0,1,0)
     else
        love.graphics.setColor(1,1,1)
     end
    
    love.graphics.print("health: " .. self.health , 10,10, 0 , 3, 3)
    love.graphics.setColor(1,1,1)
end

function player:keypressed(key)
    --jump
    local dt = love.timer.getDelta()
    if key == "w" and self.isOnground then 
        self.vertVelocity = Utils.lerp(self.vertVelocity, -90, 1)
        self.y = self.y + self.vertVelocity
        self.isOnground = false
    end
    --parry
    if key == "l" then
        if  ((self.perfectWindow >= 0 or self.parryCooldown <= 0) and self.perfect) and self.shield >= 0 then
            self.parryWindow = perfect_window
            self.perfectParry = true
            self.parryCooldown = 0.05
        elseif  self.parryCooldown <= 0 and self.shield >= 0 then
            self.parryCooldown = self.parryCooldown + 0.3
            self.parryWindow = parry_window
            self.isParrying = true  
        end
    end
    
end

function player:takeDamage(amount)
    if self.health > 0 then
        self.health = self.health + self.defence - amount
        self.damageTaken = true
        self.flashTimer = flash_window
        self.perfect = false
        self.perfectParry = false
        self.perfectWindow = 0
        self.parryCooldown = self.parryCooldown + 0.3
    end
end

function player:heal(amount)
    if self.health > 0 then
        self.health = self.health + amount
        self.healed = true
        self.flashTimer = flash_window
    end
end

function player:shieldDamge(amount)
    self.shield = self.shield - amount
    
end

return player 

