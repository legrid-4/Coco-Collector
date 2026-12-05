
local Projectile = {}
Projectile.__index = Projectile

function Projectile.new(px, py, enemy)
    local instance = setmetatable({}, Projectile)
    instance.x = px
    instance.y = py
    instance.tie = enemy
    instance.speed = 350
    instance.angle = 0
    instance.turnSpeed = 0
    instance.homing = true
    instance.damage = 25
    instance.show = true
    instance.height = 8
    instance.width = 8
    instance.reflected = false

    return instance
end

function Projectile:load()

end

function Projectile:update(dt, obj, homing)
    if not self.reflected and homing then
        self.angle = math.atan2(obj.y - self.y, obj.x - self.x)
        self.x = self.x + math.cos(self.angle) * self.speed * dt
        self.y = self.y + math.sin(self.angle) * self.speed* dt
    elseif self.reflected and self.tie == obj and homing  then
        self.angle = math.atan2(obj.y - self.y, obj.x - self.x)
        self.x = self.x + math.cos(self.angle) * self.speed * dt
        self.y = self.y + math.sin(self.angle) * self.speed * dt
    
    elseif not homing or self.tie.dead then
        self.speed = -self.speed
       self.x = self.x + self.speed *dt
    end
end

function Projectile:draw()
    if not self.reflected then
        love.graphics.polygon("fill", 
        self.x, self.y, 
        self.x, self.y + self.height, 
        self.x + self.width , self.y + self.height/2
        )
    elseif self.reflected or self.flip then
        love.graphics.polygon("fill",
        self.x, self.y,
        self.x, self.y + self.height,
        self.x - self.width, self.y + self.height/2
        )
    end
    --love.graphics.rotate(self.angle)
end

function Projectile:offScreen()
    if self.x < 0 or self.x > 800 then
        return true
    end
    return false
end

function Projectile:reverse()
     self.speed = -self.speed
end

function Projectile:DeadOwnwer()
    self.dead = true
end



return Projectile