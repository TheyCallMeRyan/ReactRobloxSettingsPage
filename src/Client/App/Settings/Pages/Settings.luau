local React = require("@roblox_packages/React")
local e = React.createElement

function Settings(props)
    return e("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        Text = "Settings",
        TextSize = 24,
    })
end

return Settings