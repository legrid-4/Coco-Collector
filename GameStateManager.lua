-- this does stuff for states
-- i hope it works
local gsm = {}
gsm.__index = gsm

function gsm.new()
    local instance = setmetatable({}, gsm)
    instance.currentState = nil

    return instance
end

function gsm:changeState(newState)
    self.currentState = newState
end

function gsm:update()
    if self.currentState ~= nil then
        self.currentState:update()
    end
end 

function gsm:draw()
    if self.currentState ~= nil then 
        self.currentState:draw()
    end
end

function gsm:keypressed(key)
    if self.currentState ~= nil then
        self.currentState:keypressed()
    end
end

return gsm