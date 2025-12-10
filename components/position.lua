local config = require "config"

return function(x, y)
    return {
        x = x or config.width / 2,
        y = y or config.height / 2,
    }
end
