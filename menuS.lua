io.stdout:setvbuf('no')


local menu = {}
menu.__index = menu
--
function menu.new()
    local instance  = setmetatable({}, menu)
    instance.selectors = {
       { "play", 400,  400, 3, {1,1,1},   {0,1,0} },
        { "quit",  400, 500, 3 ,{1,1,1},  {0,1,0} }
    }
    instance.selectedIndex = 1
    return instance 
end

function menu.update()

end

function menu:draw()
    local margin = 40
    --local i = 1
    love.graphics.print("welcome",400,100,0 , 3, 3)
    for i, v in ipairs(self.selectors) do
        print("is at")
        --love.graphics.setColor(unpack(self.selectors[i][4]))
        if i == self.selectedIndex then
            love.graphics.setColor(0,1,0)
            --love.graphics.print(i, self.s)
        else
            love.graphics.setColor(1,1,1)
        end
      
        love.graphics.print(i,40,30)
        love.graphics.print(self.selectors[i][1], self.selectors[i][2], self.selectors[i][3],0,self.selectors[i][4])
        --love.graphics.print(self.selectors[2][1], self.selectors[2][2], self.selectors[2][3],0,self.selectors[2][4])
        love.graphics.print(i,50,30)
        
        
        
    end
    love.graphics.print(tostring(self.selectedIndex), 30,30)
    love.graphics.setColor(1,1,1)
end

function menu:keypressed(key)
    if key == "w" then
        self.selectedIndex = self.selectedIndex - 1
        if self.selectedIndex < 1 then
            self.selectedIndex = 1
        end
        
    elseif key == "s" then
        self.selectedIndex = self.selectedIndex + 1
        if self.selectedIndex > 1 then
            self.selectedIndex = 2
        end
    end

    if key == "return" then
        if self.selectors[self.selectedIndex][1] == "play" then
            
        elseif self.selectors[self.selectedIndex][1] == "quit" then
            love.event.quit()
        end
    end
end

return menu