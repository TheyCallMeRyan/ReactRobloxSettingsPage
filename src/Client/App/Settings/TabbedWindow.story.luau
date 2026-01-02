local React = require("@roblox_packages/React")
local e = React.createElement
local ReactRoblox = require("@roblox_packages/ReactRoblox")
local TabbedWindow = require("./TabbedWindow")
local Home = require("./Home")
local ThemesContext = require("../ThemesContext")
local ContextStack = require("../ContextStack")

local controls = {
   Draggable = true,
   Resizable = true,
   Closeable = true,

   CurrentTab = "Home",
}

local Tabs = {
   Home = { Icon = "rbxassetid://13488593972", LayoutOrder = 10 },
   Settings = { Icon = "rbxassetid://13488593972", LayoutOrder = 20 },
   Help = { Icon = "rbxassetid://13488593972", LayoutOrder = 30 },
   Credits = { Icon = "rbxassetid://13488593972", LayoutOrder = 40 },
}

local PageLookup = {
   Home = Home,
}

local story = {
   react = React,
   reactRoblox = ReactRoblox,
   controls = controls,
   story = function(props)
      local CurrentTab = props.controls.CurrentTab
      local Page = PageLookup[CurrentTab]
      local Contents = { 
         Contents = e(Page) :: React.ReactNode 
      }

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
               CurrentTab = CurrentTab,
               Contents = Contents,
            }) :: any
         }) :: any,
      })
   end
 }
 
 return story