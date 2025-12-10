return function(entity)
    if entity["position"] and entity["size"] then
        love.graphics.setColor(0.3, 0.4, 0.5)
        love.graphics.circle("fill", entity["position"].x, entity["position"].y, entity["size"].value)
    end
end
