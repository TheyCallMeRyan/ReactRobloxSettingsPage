local React = require("@roblox_packages/React")
local e = React.createElement
local useContext = React.useContext
local useState = React.useState
local useCallback = React.useCallback
local useRef = React.useRef
local ThemesContext = require("../ThemesContext")
local Topbar = require("./Topbar")
local Border = require("./Border")

export type Props = {
    Draggable: boolean,
    Resizable: boolean,
    Closeable: boolean,

    Tabs: { [string]: { Icon: string, LayoutOrder: number } },
    InitialTab: string,
    PageLookup: { [string]: React.React_Component<any, any> },
}

function TabbedWindow(props: Props)
    local theme = useContext(ThemesContext.Context)

    local windowFrameRef = useRef(nil :: Frame?)
    local size, setSize = useState(UDim2.fromScale(0.5, 0.5))
    local position, setPosition = useState(UDim2.fromScale(0.5, 0.5))
    local currentTab, setCurrentTab = useState(props.InitialTab)

    local convertToScale = useCallback(function(offset: UDim2)
        local current = windowFrameRef.current
        if not current then
            warn("Window frame not found")
            return UDim2.fromScale(0, 0) 
        end

        local absoluteWindowSize = current.AbsoluteSize
        return UDim2.fromScale(
            offset.X.Offset / absoluteWindowSize.X, 
            offset.Y.Offset / absoluteWindowSize.Y
        )
    end, { windowFrameRef })

    local onDrag = useCallback(function(dragDelta: UDim2)
        setPosition(position + convertToScale(dragDelta))
    end, { convertToScale :: any, position })

    local onResize = useCallback(function(dragDelta: UDim2)
        setSize(size + convertToScale(dragDelta))
    end, { convertToScale :: any, size })

    local onTabClicked = useCallback(function(tab: string)
        setCurrentTab(tab)
    end)

    -- This frame is exclusively used to get the bounds of the window
    return e("Frame", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundTransparency = 1,
        ref = windowFrameRef,
    }, {
        -- Actual Window Frame
        WindowFrame = e("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = size,
            Position = position,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
        }, {
            Border = e(Border, {
                Resizeable = props.Resizable,
                OnResize = onResize,
            }, {
                Topbar = e(Topbar, {
                    Draggable = props.Draggable,
                    Closeable = props.Closeable,
            
                    Tabs = props.Tabs,
                    CurrentTab = currentTab,
                    OnTabClicked = onTabClicked,
                    OnDrag = onDrag,
                }),
        
                Container = e("Frame", {
                    Size = UDim2.new(1, 0, 1, -theme.topbarHeight),
                    Position = UDim2.fromOffset(0, theme.topbarHeight),
                    AnchorPoint = Vector2.new(0, 0),
                    BackgroundColor3 = theme.windowBackgroundColor,
                    BackgroundTransparency = theme.windowBackgroundTransparency,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                }, {
                    Page = e(props.PageLookup[currentTab]),
                }),
            })
        })
    })
end

return TabbedWindow