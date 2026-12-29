local Enemy = require("entities.enemy")
local Pro = require("entities.projectile")
local boss = {}
boss.__index = boss
setmetatable(boss, {__index = Enemy})

function boss.new()
    local instance = Enemy.new(350,100, 0.1)
    setmetatable(instance, boss)
    instance.health = 1000
    instance.height = 50
    instance.width = 50
    instance.phaseTimer = 3
    instance.spam = true
    instance.hell = false
    instance.Delay = 0
    return instance
    
end

function boss:load()
    Enemy.load(self)
end

function boss:update(dt, projectileList)
    self.phaseTimer = self.phaseTimer - dt
    
   
    if self.phaseTimer <= 0 then
        
        if self.hell  then
            self.phaseTimer = 5
            self.hell, self.spam = self.spam, self.hell
            self.coolDown = 0.1
        
            
        elseif self.spam   then
            self.phaseTimer = 10
            self.spam, self.hell = self.hell, self.spam -- swap phase
            self.coolDown = 1
        end
    end
    
    self.timer = self.timer - dt
    
    if self.timer <= 0 and self.spam then
        local projectile = Pro.new(self.x, self.y  + self.height/ 2 - 15,self)
        table.insert(projectileList, projectile)
        table.insert(projectileList, Pro.new(self.x - 20, self.y + self.height/2 - 15, self))
        table.insert(projectileList, Pro.new(self.x + 20, self.y + self.height/2 - 15, self))
        self.timer = self.timer + self.coolDown
    elseif self.timer <= 0 and self.hell then
        for i = 1, 40 do
            local randX = math.random(20,780)
            table.insert(projectileList, Pro.new(randX, self.y - 100, self))

        end
        for i = 1, 40 do
            local randX = math.random(20,780)
            table.insert(projectileList, Pro.new(randX, self.y + 100, self))

        end
        self.timer = self.timer + self.coolDown

    end
    self.flashTimer = self.flashTimer - dt
    if self.flashTimer <= 0 then
        self.damageTaken = false
    end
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
    love.graphics.print(tostring(self.spam))
        love.graphics.print(tostring(self.hell), 30)
end

function boss:takeDamage(amount)
    Enemy.takeDamage(self,amount)
end

return boss