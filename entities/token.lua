local token = {}
token.__index = token

function token.new(Tx, Ty)
    local instance = setmetatable({}, token)
    instance.x = Tx
    instance.y = Ty
    instance.width = 15
    instance.height = 15
    instance.timer = 0
    return instance
    
end

function token:load()
    
end

function token:update(dt)
    self.timer = self.timer + dt
    self.y = self.y +  math.sin(self.timer) * 0.2

end

function token:draw()
    love.graphics.rectangle("fill",self.x, self.y, self.width, self.height )
end

return token