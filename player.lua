local player = {}
player.__index = player 

function player.new(playerX, playerY)
   local instance =  setmetatable({}, player)
    instance.playerX = playerX
    instance.playerY = playerY
    instance.health = 100
    instance.speed = 10
    instance.acceleration = 0.1
    instance.isParrying = false
    return instance
end

function player.load()

end 

function player:update(dt)

    if love.keyboard.isDown("a") then
        self.playerX = self.playerX - self.speed
    end

    if love.keyboard.isDown("d") then
        self.playerX = self.playerX + self.speed
    end
    if love.keyboard.isDown("w") then
        self.playerY = self.playerY - self.speed
    end
    if love.keyboard.isDown("s") then
        self.playerY = self.playerY + self.speed
    end
end

function player:draw()
     love.graphics.rectangle("fill", self.playerX , self.playerY, 100, 100 )
end

return player 