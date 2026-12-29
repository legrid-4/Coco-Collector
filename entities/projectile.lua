

local Projectile = {}
Projectile.__index = Projectile
local pro_sprite = love.graphics.newImage("sprites/projectile.png")
function Projectile.new(px, py, enemy)
    local instance = setmetatable({}, Projectile)
    instance.x = px
    instance.y = py
    instance.tie = enemy
    instance.speed = 350
    instance.angle = 0
    instance.homing = true
    instance.damage = 25
    instance.show = true
    instance.scale = 0.3
    instance.height = pro_sprite:getHeight() * instance.scale
    instance.width = pro_sprite:getWidth() * instance.scale
    instance.reflected = false
    
    return instance
end

function Projectile:load()

end

function Projectile:update(dt, obj, homing, straight)
    if straight then
        self.y = self.y + self.speed * dt
    elseif not self.reflected and homing then
        self.angle = math.atan2(obj.y - self.y, obj.x - self.x)
        self.x = self.x + math.cos(self.angle) * self.speed * dt 
        self.y = self.y + math.sin(self.angle) * self.speed* dt 
    elseif self.reflected and homing and self.tie == obj  then
        self.angle = math.atan2(obj.y - self.y, obj.x - self.x)
        self.x = self.x + math.cos(self.angle) * self.speed * dt 
        self.y = self.y + math.sin(self.angle) * self.speed * dt
    elseif not homing then
        self.speed = -self.speed
       self.x = self.x + self.speed *dt 
    end

end

function Projectile:draw()
    if not self.reflected then
        love.graphics.draw(pro_sprite, self.x, self.y, math.rad(self.angle), self.scale)
    elseif self.reflected then
        love.graphics.draw(pro_sprite, self.x, self.y, math.rad(self.angle) + math.pi , self.scale)
    end
    
end

function Projectile:offScreen()
    if self.x < 0 or self.x > 800 then
        return true
    elseif self.y > 600 then
        return true
    end
    return false
end

function Projectile:reverse()
     self.speed = -self.speed 
end





return Projectile