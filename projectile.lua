
local Projectile = {}
Projectile.__index = Projectile

function Projectile.new(px, py)
    local instance = setmetatable({}, Projectile)
    instance.px = px
    instance.py = py
    instance.speed = 10
    instance.damage = 10
    instance.show = true
    return instance
end

function Projectile:load()
    
end

function Projectile:update(dt)
    self.px = self.px + self.speed
end
function Projectile:draw()
    love.graphics.polygon("fill", self.px, self.py, self.px, self.py + 50, self.px + 50, self.py + 25)
end

return Projectile