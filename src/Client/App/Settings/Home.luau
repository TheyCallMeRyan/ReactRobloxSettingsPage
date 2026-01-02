local React = require("@roblox_packages/React")
local e = React.createElement

function Home(props)
    return e("TextLabel", {
        Text = "Home",
        TextSize = 24,
    })
end

return Home