
local Projectile = {}
Projectile.__index = Projectile

function Projectile.new(px, py)
    local instance = setmetatable({}, Projectile)
    instance.x = px
    instance.y = py
    instance.speed = 400
    instance.damage = 10
    instance.show = true
    instance.height = 12.5
    instance.width = 12.5
    instance.reflected = false
    instance.flip = false
    return instance
end

function Projectile:load()
    
end

function Projectile:update(dt)
    self.x = self.x + self.speed *dt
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

function Projectile:flipDirection()
    self.flip = true
end



return Projectile