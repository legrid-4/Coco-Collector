local enemy = {}
enemy.__index = enemy

function enemy.new(ex, ey)
    local instance = setmetatable({}, enemy)
    instance.health = 100
    instance.x = ex
    instance.y = ey
end