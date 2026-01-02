local ReactCharm = require("@roblox_packages/ReactCharm")
local React = require("@roblox_packages/React")
local HUD = require(script.HUD)
local e = React.createElement



function App(props: { store: any })
    return e("Folder", {

    }, {
        HUD = e(HUD),
    })
end

return App
