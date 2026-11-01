local u = {}

function u.collisionCheck(obj1, obj2)
    if obj1.x < obj2.x + obj2.width and obj2.x < obj1.x + obj1.width then
        if obj1.y < obj2.y + obj2.height and obj2.y < obj1.y + obj1.height then
            return true
        end
    end
    return false
end

return u