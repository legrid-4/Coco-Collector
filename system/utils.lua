local u = {}

function u.collisionCheck(obj1, obj2)
    if obj1.x < obj2.x + obj2.width and obj2.x < obj1.x + obj1.width then
        if obj1.y < obj2.y + obj2.height and obj2.y < obj1.y + obj1.height then
            return true
        end
    end
    return false
end

function u.showPoint(obj)
    love.graphics.rectangle("fill", obj.x, obj.y, 1, 300)
end

function u.detectLedge(obj1,obj2)
    
end
return u