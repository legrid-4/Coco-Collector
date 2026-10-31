local enemy = {}
enemy.__index = enemy

function enemy.new(ex, ey)
    local instance = setmetatable({}, enemy)
end