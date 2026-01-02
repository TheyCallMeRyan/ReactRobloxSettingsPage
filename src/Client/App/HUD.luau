local React = require("@roblox_packages/React")
local Money = require("./Money")
local e = React.createElement

function HUD()
    return e("ScreenGui", {
        
    }, {
        Money = e(Money),
    })
end

return HUD
