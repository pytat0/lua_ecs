local position = require "components.position"
local size = require "components.size"
local is_player = require "components.is_player"
local player_controller = require "components.player_controller"
return function()
    return {
        position = position(),
        size = size(),
        is_player = is_player(true),
        player_controller = player_controller(),
    }
end
