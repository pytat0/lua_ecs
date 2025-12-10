return function(entity, _dt)
    -- is player with controller
    if entity["position"]
        and entity["is_player"]
        and entity["player_controller"]
    then
        local step = 2
        for direction, xy in pairs {
            ["up"] = { 0, -1 },
            ["down"] = { 0, 1 },
            ["left"] = { -1, 0 },
            ["right"] = { 1, 0 }
        } do
            if entity["player_controller"][direction] then
                entity.position.x = entity.position.x + (xy[1] * step)
                entity.position.y = entity.position.y + (xy[2] * step)
            end
        end
    end
end
