local player = {}
player.__index = player 

function player.new(playerX, playerY)
   local instance =  setmetatable({}, player)
    instance.playerX = playerX
    instance.playerY = playerY
    instance.health = 100
    instance.speed = 600
    instance.gravity = -9.8
    instance.vertVelocity = 100
    instance.acceleration = 0.1
    instance.isParrying = false
    instance.parryWindow = 0
    instance.isOnground = false 
    return instance
end

function player.load()

end 

function player:update(dt)
    --player controls
    if love.keyboard.isDown("a") then
        self.playerX = self.playerX - (self.speed * dt)
    end

    if love.keyboard.isDown("d") then
        self.playerX = self.playerX + (self.speed * dt)
    end
    --gravity and parry
    self.vertVelocity = self.vertVelocity - self.gravity 
    self.playerY = self.playerY + self.vertVelocity * dt
    self.parryWindow = self.parryWindow - dt
    --parry window
    if self.parryWindow <= 0 then
        self.isParrying = false
    
    end
end

function player:draw()

     love.graphics.rectangle("fill", self.playerX , self.playerY, 100, 100 )
        --parry visual 
     if self.isParrying then 
        love.graphics.setColor(0,0,1)
        love.graphics.rectangle("fill",self.playerX, self.playerY, 100, 100)   
     end
     love.graphics.setColor(1,1,1)
     --heath display
     love.graphics.print("health: " .. self.health , 10,10, 0 , 3, 3)
     love.graphics.setColor(1,1,1)
end

function player:keypressed(key)
    --jump
    if key == "w" and self.isOnground then 
        self.vertVelocity = -100   
        self.playerY = self.playerY + self.vertVelocity 
        self.isOnground = false
    end
    --parry
    if key == "l" then
        self.parryWindow = 0.2
        self.isParrying = true

    end
end

return player 