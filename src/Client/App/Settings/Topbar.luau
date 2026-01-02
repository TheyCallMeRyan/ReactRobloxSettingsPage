local React = require("@roblox_packages/React")
local e = React.createElement
local useState = React.useState
local useCallback = React.useCallback
local useContext = React.useContext
local ThemesContext = require("../ThemesContext")
local CloseButton = require("./CloseButton")
local TabButton = require("./TabButton")
local Dragger = require("./Dragger")
local useToggleState = require("../Hooks/useToggleState")

export type Props = {
    Draggable: boolean,
    Closeable: boolean,

    Tabs: { [string]: { Icon: string, LayoutOrder: number } },
    CurrentTab: string,

    OnTabClicked: ((tab: string) -> ())?,
    OnDrag: (dragDelta: UDim2) -> (),
}

function Topbar(props: Props)  
    local theme = useContext(ThemesContext.Context)
    local topbarHeight = theme.topbarHeight
    local topbarPadding = theme.topbarPadding
    local topbarMinDraggerWidth = theme.topbarMinDraggerWidth
    local topbarTabPadding = theme.topbarTabPadding

    local dragState = useToggleState(false)

    local Tabs = {}

    for tabName, data in props.Tabs do
        Tabs[tabName] = e(TabButton, {
            Text = tabName,
            Icon = data.Icon,
            IsSelected = tabName == props.CurrentTab,
            Native = {
                LayoutOrder = data.LayoutOrder,
            },
            OnTabClicked = props.OnTabClicked,
        })
    end

    local topbarSize, setTopbarSize = useState(Vector2.new(0, topbarHeight))
    local onSizeChange = useCallback(function(frame: Frame)
        setTopbarSize(frame.AbsoluteSize)
    end)

    return e("Frame", {
        Size = UDim2.new(1, 0, 0, topbarHeight),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = theme.topbarColor,
        BackgroundTransparency = if dragState.on 
            then theme.topbarDragTransparency 
            else theme.topbarTransparency,
        BorderSizePixel = 0,
        [React.Change.AbsoluteSize] = onSizeChange, 
    }, {
        UIListLayout = e("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, topbarPadding),
        }),

        Tabs = e("Frame", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromScale(0, 1),
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0, 0),
            BackgroundTransparency = 1,
            LayoutOrder = 5,
        }, {
            UIFlexItem = e("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.Grow,
            }),

            UISizeConstraint = e("UISizeConstraint", {
                MaxSize = Vector2.new(
                    topbarSize.X 
                    - topbarHeight 
                    - topbarMinDraggerWidth 
                    - topbarPadding * 2, 
                    topbarHeight
                ),
                MinSize = Vector2.new(0, topbarHeight),
            }),

            UIListLayout = e("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalFlex = Enum.UIFlexAlignment.Fill,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, topbarTabPadding),
            }),
        }, Tabs :: any),
        
        Dragger = e(Dragger, {
            OnDragChanged = props.OnDrag,
            DragState = dragState,
            Native = {
                BackgroundColor3 = theme.topbarDraggerColor,
                BackgroundTransparency = if dragState.on 
                    then theme.topbarDraggerDragTransparency 
                    else theme.topbarDraggerTransparency,
                LayoutOrder = 50,
            },
        }, {
            UIFlexItem = e("UIFlexItem", {
                FlexMode = Enum.UIFlexMode.Shrink,
            }),

            UISizeConstraint = e("UISizeConstraint", {
                MinSize = Vector2.new(topbarMinDraggerWidth, topbarHeight),
            }),
        }),

        WindowButtons = props.Closeable and e("Frame", {
            Size = UDim2.fromOffset(topbarHeight, topbarHeight),
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0, 0),
            BackgroundTransparency = 1,
            LayoutOrder = 100,
        }, {
            UISizeConstraint = e("UISizeConstraint", {
                MaxSize = Vector2.new(topbarHeight, topbarHeight),
                MinSize = Vector2.new(topbarHeight, topbarHeight),
            }),

            CloseButton = e(CloseButton),
        }),
    })
end

return Topbar