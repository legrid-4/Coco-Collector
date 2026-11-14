local prjctile = require("entities.projectile")

local enemy = {}
enemy.__index = enemy
local shoot_time = 1

function enemy.new(ex, ey, cl)
    local instance = setmetatable({}, enemy)
    instance.health = 100
    instance.x = ex
    instance.y = ey
    instance.width = 25
    instance.height = 25
    instance.speed = 100
    instance.timer = shoot_time
    instance.coolDown = cl
    instance.damageTaken = false
    instance.flashTimer = 0
    instance.gravity = -9.8
    instance.vertVelocity = 100
    return instance
end

function enemy:load()

end

function enemy:update(dt, projectileList)
    self.vertVelocity = self.vertVelocity - self.gravity
    self.y = self.y + self.vertVelocity *dt
    self.timer = self.timer - dt
    --self.x = self.x + self.speed * dt
    
    if self.timer <= 0 then
        local projectile = prjctile.new(self.x, self.y  + self.height/ 2 - 15)
        table.insert(projectileList, projectile)
        self.timer = self.timer + self.coolDown
    end
    self.flashTimer = self.flashTimer - dt
    if self.flashTimer <= 0 then
        self.damageTaken = false
    end

end

function enemy:draw()

    if self.damageTaken then
        love.graphics.setColor(1,0,0)
    else
        love.graphics.setColor(1,1,1)
    end
        love.graphics.rectangle("fill", self.x, self.y, self.height, self.width)
    love.graphics.setColor(1,1,1)
end


function enemy:takeDamage(amount)
    if self.health > 0 then
    self.health = self.health - amount
    self.flashTimer = 0.2
    self.damageTaken = true
    end
end

return enemy