local React = require("@roblox_packages/React")
local e = React.createElement
local ReactRoblox = require("@roblox_packages/ReactRoblox")
local TabbedWindow = require("./TabbedWindow")
local ThemesContext = require("../ThemesContext")
local ContextStack = require("../ContextStack")

local controls = {
   Draggable = true,
   Resizable = true,
   Closeable = true,

   InitialTab = "Home",
}

local Tabs = {
   Home = { Icon = "rbxassetid://13488593972", LayoutOrder = 10 },
   Settings = { Icon = "rbxassetid://13488593972", LayoutOrder = 20 },
   Help = { Icon = "rbxassetid://13488593972", LayoutOrder = 30 },
   Credits = { Icon = "rbxassetid://13488593972", LayoutOrder = 40 },
}

local PageLookup: {[string]: React.React_Component<any, any>} = {
   Home = require("./Pages/Home") :: React.React_Component<any, any>,
   Settings = require("./Pages/Settings") :: React.React_Component<any, any>,
   Help = require("./Pages/Help") :: React.React_Component<any, any>,
   Credits = require("./Pages/Credits") :: React.React_Component<any, any>,
}

local story = {
   react = React,
   reactRoblox = ReactRoblox,
   controls = controls,
   story = function(props)
      local InitialTab = props.controls.InitialTab

      return e("Frame", {
         Size = UDim2.fromScale(1, 1),
         Position = UDim2.fromScale(0.5, 0.5),
         AnchorPoint = Vector2.new(0.5, 0.5),
         BackgroundTransparency = 0.5,
         BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      }, {
         Core = e(ContextStack, {   
            providers = {
               ThemesContext.Provider,
            },
            children = e(TabbedWindow, {
               Draggable = props.controls.Draggable,
               Resizable = props.controls.Resizable,
               Closeable = props.controls.Closeable,
               
               Tabs = Tabs,
               InitialTab = InitialTab,
               PageLookup = PageLookup,
            }) :: any
         }) :: any,
      })
   end
 }
 
 return story