return function(entity, _dt)
    if entity["player_controller"] then
        for _, key in pairs { "up", "down", "left", "right" } do
            if love.keyboard.isDown(key) then
                entity["player_controller"][key] = true
            else
                entity["player_controller"][key] = false
            end
        end
    end
end
