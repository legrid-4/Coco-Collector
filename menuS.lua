local menu = {}
menu.__index = menu

function menu.new()
    local instance  = setmetatable({}, menu)
    instance.selectors = {"play","quit"}
    instance.selectIndex = 1
    return instance 
end

function menu.update()

end

function menu:draw()
    
    for i,v in ipairs(self.selectors) do
        love.graphics.print("welcome",400,100)
        love.graphics.print("play?", 400, 400)
        love.graphics.print("quit", 400, 500)
        if i == self.selctedIndex then
            love.graphics.setColor(1,1,0)
        end
        if i == self.selectedIndex then 
            love.graphics.setColor(1,1,0)
        end
    end
end

function menu:keypressed(key)
    if key == "w" then
        self.selectedIndex = self.selectedIndex + 1
        if self.selectedIndex > 2 then
            self.selectedIndex = 2
        end
    elseif key == "d" then
        self.selectedIndex = self.selectedIndex - 1
        if self.selectedIndex < 1 then
            self.selectedIndex = 1
        end
    end

    if key == "enter" then
        if self.selectors[self.selectedIndex] == "play" then

        elseif self.selectors[self.selectedIndex] == "quit" then
            love.event.quit()
        end
    end
end

return menu