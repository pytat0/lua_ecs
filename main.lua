love = require "love"
local config = require "config"
-- entities
local player = require "entities.player"
-- systems
local draw = require "systems.draw"
local move = require "systems.move"
local player_input = require "systems.player_input"

function love.load()
    love.window.setMode(config.width, config.height)
    -- entities
    Player = player()
    Entities = { Player }
    -- systems
    Systems = { player_input, move }
end

function love.update(dt)
    for _, system in ipairs(Systems) do
        for _, entity in ipairs(Entities) do
            system(entity, dt)
        end
    end
end

function love.draw()
    for _, entity in ipairs(Entities) do
        draw(entity)
    end
end
