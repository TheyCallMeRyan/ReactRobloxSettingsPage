local React = require("@roblox_packages/React")
local e = React.createElement

-- By specifying ContextType like this, we guarantee that we will always fit
local Themes = {
    Dark = {
        windowBackgroundColor = Color3.fromRGB(0, 0, 0),
        windowBackgroundTransparency = 0.7,

        topbarHeight = 24,
        topbarPadding = 0,
        topbarTabPadding = 3,
        topbarMinDraggerWidth = 20,
        topbarColor = Color3.fromRGB(0, 0, 0),
        topbarTransparency = 0.6,
        topbarDragTransparency = 0.6,

        topbarDraggerColor = Color3.fromRGB(255, 255, 255),
        topbarDraggerTransparency = 1,
        topbarDraggerDragTransparency = 1,

        tabSelectedColor = Color3.fromRGB(84, 84, 255),
        tabColor = Color3.fromRGB(255, 255, 255),
        tabTransparency = 1,
        tabHoverTransparency = 0.75,
        tabTextSize = 14,
        
        closeButtonColor = Color3.fromRGB(255, 100, 100),
        closeButtonTransparency = 1,
        closeButtonHoverTransparency = 0,

        borderColor = Color3.fromRGB(0, 0, 0),
        borderTransparency = 0.8,
        borderSize = 5,
    },
}

local default: Theme = Themes.Dark
export type Theme = typeof(default)

local Context = React.createContext(default)

local function Provider(props: {
	children: React.ReactNode,
})
	local theme, _setTheme = React.useState(default)

	return e(Context.Provider, {
		value = theme,
	}, props.children)
end

return {
    Themes = Themes,
	Context = Context,
	Provider = Provider,
}