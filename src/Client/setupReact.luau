local Players = game:GetService("Players")

local React = require("@roblox_packages/React")
local e = React.createElement
local ReactRoblox = require("@roblox_packages/ReactRoblox")
local App = require("@Client/App")


local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui


local root = ReactRoblox.createRoot(Instance.new("Folder"))
root:render(ReactRoblox.createPortal(e(App, {}), PlayerGui))

return nil