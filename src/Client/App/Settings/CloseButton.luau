local React = require("@roblox_packages/React")
local e = React.createElement
local Sift = require("@roblox_packages/Sift")
local merge = Sift.Dictionary.merge
local useContext = React.useContext
local ThemesContext = require("../ThemesContext")
local Hooks = require("../Hooks")
local useToggleState = Hooks.useToggleState

export type Props = {
    OnClick: (() -> ())?,
    Native: { [string]: any }?,
}

function CloseButton(props: Props)
    local theme = useContext(ThemesContext.Context)
    local closeButtonHovered = useToggleState(false)

    return e("TextButton", merge({
        Size = UDim2.new(0, 100, 1, 0),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = theme.closeButtonColor,
        BackgroundTransparency = if closeButtonHovered.on 
            then theme.closeButtonHoverTransparency
            else theme.closeButtonTransparency,
        BorderSizePixel = 0,
        Text = "",
        [React.Event.Activated] = props.OnClick,
        [React.Event.MouseEnter] = closeButtonHovered.enable,
        [React.Event.MouseLeave] = closeButtonHovered.disable,
    }, props.Native), {
        UIAspectRatio = e("UIAspectRatioConstraint", {
            AspectRatio = 1,
        }),

        Text = e("TextLabel", {
            Text = "X",
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            -- TextSize = 16,
            TextScaled = true,
            LayoutOrder = 10,
            Font = Enum.Font.GothamBold,
        }),
    })
end

return CloseButton

