local Enemy = require("entities.enemy")

local boss = {}
boss.__index = boss
setmetatable(boss, {__index = Enemy})

function boss.new()
    local instance = Enemy.new(350,100, 0.2)
    setmetatable(instance, boss)
    instance.health = 1000
    instance.height = 50
    instance.width = 50
    return instance
    
end

function boss:load()
    Enemy.load(self)
end

function boss:update(dt, projectileList)
    Enemy.update(self,dt, projectileList )
end

function boss:draw()
    Enemy.draw(self)
    if self.damageTaken then
        love.graphics.setColor(1,0,0)
    else
        love.graphics.setColor(1,1,1)
    end
    love.graphics.rectangle("fill", self.x, self.y,self.height, self.width)
    love.graphics.setColor(1,1,1)
end

function boss:takeDamage(amount)
    Enemy.takeDamage(self,amount)
end

return boss