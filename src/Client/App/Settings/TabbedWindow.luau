local React = require("@roblox_packages/React")
local e = React.createElement
local useContext = React.useContext
local ThemesContext = require("../ThemesContext")
local Topbar = require("./Topbar")
local Border = require("./Border")

export type Props = {
    Draggable: boolean,
    Resizable: boolean,
    Closeable: boolean,

    Tabs: { [string]: { Icon: string, LayoutOrder: number } },
    CurrentTab: string,
    Contents: { [string]: React.ReactNode },
}

function TabbedWindow(props: Props)
    local theme = useContext(ThemesContext.Context)

    return e("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(400, 200),
        Position = UDim2.fromScale(0.5, 0.5),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }, {
        Border = e(Border, {
            Resizeable = props.Resizable,
         }, {
            Topbar = e(Topbar, {
                Draggable = props.Draggable,
                Closeable = props.Closeable,
        
                Tabs = props.Tabs,
                CurrentTab = props.CurrentTab,
            }),
    
            Container = e("Frame", {
                Size = UDim2.new(1, 0, 1, -theme.topbarHeight),
                Position = UDim2.fromOffset(0, theme.topbarHeight),
                AnchorPoint = Vector2.new(0, 0),
                BackgroundColor3 = theme.windowBackgroundColor,
                BackgroundTransparency = theme.windowBackgroundTransparency,
                BorderSizePixel = 0,
                ClipsDescendants = true,
            }, props.Contents),
        })
    })
end

return TabbedWindow