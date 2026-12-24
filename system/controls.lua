local menu = require("system.menuS")

local control = {} 
control.__index = control

function control.new()
local instance = setmetatable({}, control)


return instance
end

function control:load()

end

function control:update()
if love.keyboard.isDown("e") then
    gamestate:changeState(menu.new())
end
end

function control:draw()
    love.graphics.print("Controls", 100, 50, 0,3,3)
    love.graphics.print("[l] to parry",100 ,100, 0, 2, 2)
    love.graphics.print(" WASD to move (S does not do anything)",100 ,200, 0, 2, 2)
    love.graphics.print("[p] to pause",100 ,300, 0, 2, 2)
    love.graphics.print("[l] to parry",100 ,400, 0, 2, 2)
    love.graphics.print("TIP: defeating an enemy restores health",100 ,475, 0, 2, 2)
    love.graphics.print("e to exit", 300, 550, 0, 3 , 3)
end

return control