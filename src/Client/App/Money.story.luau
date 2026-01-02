local React = require("@roblox_packages/React")
local e = React.createElement
local ReactRoblox = require("@roblox_packages/ReactRoblox")
local Money = require("./Money")


local controls = {

}

local story = {
    react = React,
    reactRoblox = ReactRoblox,
    controls = controls,
    story = function(props)
       return e(Money)
    end
 }
 
 return story