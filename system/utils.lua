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
    if obj1.x <= obj2.x and obj1.speed < 0 then
        return true
    elseif obj1.x + obj1.width >= obj2.x + obj2.width and obj1.speed > 0 then
        return true
    end
    return false
end

function u.prin(str, y)
    love.graphics.print(str,500,y,0,1,1)
end

function u.lerp(a,b,t)
    return a + (b - a) * t
    
end

function u.clamp(val,min,max)
    return math.max(min, math.min(val, max))
end

function u.scan(obj, table)
    for i = 1,#table do
        if table[i] == obj then
            return true
        end
    end
    return false
    
end
return u