local player = {}
player.__index = player 


local parry_window = 0.2
local flash_window = 0.2
local max_health = 10000

function player.new(playerX, playerY)
   local instance =  setmetatable({}, player)
    instance.x = playerX
    instance.y = playerY 
    instance.health = max_health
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
    return instance
end

function player.load()

end 

function player:update(dt)
    --player controls
    self.horzVelocity = 0
    if love.keyboard.isDown("a") then
        self.horzVelocity = -self.speed
    elseif love.keyboard.isDown("d") then
        self.horzVelocity = self.speed
    end
    --gravity and parry
    self.vertVelocity = self.vertVelocity - self.gravity 
    self.y = self.y + self.vertVelocity * dt
    
    self.x = self.x + self.horzVelocity * dt
    
    --parry window
    if self.parryCooldown >= 0  then
        self.parryCooldown = self.parryCooldown - dt
    end
    if self.isParrying then 
        self.parryWindow = self.parryWindow - dt
        if self.parryWindow <= 0 then
            self.isParrying = false
            
        end
    end
   
    --damage display    
    self.flashTimer = self.flashTimer - dt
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
        --parry visual 
     if self.isParrying then 
        love.graphics.setColor(0,0,1)
        love.graphics.rectangle("fill",self.x, self.y, self.height, self.width)   
        --love.graphics.print(self.parryWindow, 10, 100, 0,1,1)
     end

     if self.damageTaken then
        love.graphics.setColor(1,0,0)
        --love.graphics.print(self.flashTimer , 10, 50,0, 1,1)
        --love.graphics.print(tostring(self.damageTaken), 10, 100, 0, 1, 1)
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
    if key == "w" and self.isOnground then 
        self.vertVelocity = -90
        self.y = self.y + self.vertVelocity 
        self.isOnground = false
    end
    --parry
    if  key == "l" and self.parryCooldown <= 0 then
        self.parryCooldown = self.parryCooldown + 0.3
        self.parryWindow = parry_window
        self.isParrying = true
       
    end
end

function player:takeDamage(amount)
    if self.health > 0 then
    self.health = self.health - amount
    self.damageTaken = true
    self.flashTimer = flash_window
    end
end

function player:heal(amount)
    if self.health > 0 then
    self.health = self.health + amount
    self.healed = true
    self.flashTimer = flash_window
    end
end

return player 