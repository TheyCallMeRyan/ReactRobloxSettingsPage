local React = require("@roblox_packages/React")
local e = React.createElement

function Money()
    return e("TextLabel", {
        AutomaticSize = Enum.AutomaticSize.XY,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Text = "Money: 0",
        TextSize = 36,
    })
end

return Money
