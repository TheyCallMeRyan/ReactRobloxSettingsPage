local React = require("@roblox_packages/React")
local e = React.createElement
local Sift = require("@roblox_packages/Sift")
local merge = Sift.Dictionary.merge
local useContext = React.useContext
local useCallback = React.useCallback
local ThemesContext = require("../ThemesContext")
local useToggleState = require("../Hooks/useToggleState")

export type Props = {
    Text: string,
    Icon: string,
    IsSelected: boolean,
    OnTabClicked: ((tab: string) -> ())?,
    Native: { [string]: any }?,
}

function TabButton(props: Props)
    local theme = useContext(ThemesContext.Context)
    local tabHovered = useToggleState(false)

    local onTabClick = useCallback(function()
        print("TabButton: onTabClick", props.Text)
        if props.OnTabClicked then
            print("TabButton: onTabClick", props.Text)
            props.OnTabClicked(props.Text)
        end
    end)

    return e("TextButton", merge({
        Text = "",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromScale(0, 1),
        BorderMode = Enum.BorderMode.Inset,
        BackgroundColor3 = theme.tabColor,
        BackgroundTransparency = if props.IsSelected or tabHovered.on 
            then theme.tabHoverTransparency 
            else theme.tabTransparency,
        ClipsDescendants = true,
        [React.Event.Activated] = onTabClick,
        [React.Event.MouseEnter] = tabHovered.enable,
        [React.Event.MouseLeave] = tabHovered.disable,
    }, props.Native), {
        Selected = props.IsSelected and e("Frame", {
            Size = UDim2.new(1, 0, .1, 0),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = theme.tabSelectedColor,
            BackgroundTransparency = 0,
        }),
        
        Container = e("Frame", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = if props.IsSelected 
                then UDim2.fromScale(0, 0.8)
                else UDim2.fromScale(0, 0.8), --1
            Position = UDim2.fromScale(0, 0.1),
            AnchorPoint = Vector2.new(0, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
        }, {
            UIListLayout = e("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 3),
            }),

            Icon = e("ImageLabel", {
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0),
                BackgroundTransparency = 1,
                Image = props.Icon,
                LayoutOrder = 10,
            }, {
                UIAspectRatio = e("UIAspectRatioConstraint", {
                    AspectRatio = 1,
                }),
            }),

            Text = e("TextLabel", { 
                Text = props.Text,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromScale(0, 1),
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0),
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = theme.tabTextSize,
                LayoutOrder = 20,
            }),
        })
    })
end

return TabButton

