
local Projectile = {}
Projectile.__index = Projectile

function Projectile.new(px, py)
    local instance = setmetatable({}, Projectile)
    instance.x = px
    instance.y = py
    instance.speed = 400
    instance.damage = 10
    instance.show = true
    instance.height = 25
    instance.width = 25
    instance.reflected = false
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
    else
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



return Projectile