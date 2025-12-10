for direction, xy in pairs {
    ["up"] = { 0, -1 },
    ["down"] = { 0, 1 },
    ["left"] = { -1, 0 },
    ["right"] = { 1, 0 }
} do
    print(direction, xy[1], xy[2])
end
