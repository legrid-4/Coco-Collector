local play = {}
play.__index = play

function play.new()
    local instance = setmetatable({}, play)

    return instance
end

function play:update()

end

function play:draw()

end

return play