local platform = {}
platform.__index = platform
function platform.new(px, py, w,h)
    local instance = setmetatable({}, platform)
    instance.x = px
    instance.y = py
    instance.height = h
    instance.width = w
    return instance
end

function platform:load()
end

function platform:update()
    
end

function platform:draw()
    love.graphics.rectangle("fill", self.x, self.y, self.width, self.height)
end

return platform