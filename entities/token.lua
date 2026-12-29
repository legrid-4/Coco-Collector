local token = {}
token.__index = token
local coco = love.graphics.newImage("sprites/coco_token.png")
function token.new(Tx, Ty)
    local instance = setmetatable({}, token)
    instance.x = Tx
    instance.y = Ty
    instance.width = coco:getWidth()
    instance.height = coco:getHeight()
    instance.timer = 0
    return instance
    
end

function token:load()

end

function token:update(dt)
    self.timer = self.timer + dt
    self.y = self.y +  math.sin(self.timer) * 0.1

end

function token:draw()
    love.graphics.draw(coco, self.x, self.y, nil,0.7)
end

return token