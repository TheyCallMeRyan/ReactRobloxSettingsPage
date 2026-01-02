local React = require("@roblox_packages/React")
local e = React.createElement
local useContext = React.useContext
local ThemesContext = require("../ThemesContext")

export type Props = {
    children: { [string]: React.ReactNode }?,
    OnResize: (dragDelta: UDim2) -> (),
}

local Directions = {
    TopLeft = Vector2.new(-1, -1),
    TopRight = Vector2.new(1, -1),
    BottomLeft = Vector2.new(-1, 1),
    BottomRight = Vector2.new(1, 1),
    Top = Vector2.new(0, -1),
    Bottom = Vector2.new(0, 1),
    Left = Vector2.new(-1, 0),
    Right = Vector2.new(1, 0),
} :: { [string]: Vector2 }

local Sizes = {
    TopLeft = UDim2.new(0, 1, 0, 1),
    TopRight = UDim2.new(0, 1, 0, 1),
    BottomLeft = UDim2.new(0, 1, 0, 1),
    BottomRight = UDim2.new(0, 1, 0, 1),
    Top = UDim2.new(1, -2, 0, 1),
    Bottom = UDim2.new(1, -2, 0, 1),
    Left = UDim2.new(0, 1, 1, -2),
    Right = UDim2.new(0, 1, 1, -2),
} :: { [string]: UDim2 }

local Positions = {
    TopLeft = UDim2.new(0, 0, 0, 0),
    TopRight = UDim2.new(1, -1, 0, 0),
    BottomLeft = UDim2.new(0, 0, 1, -1),
    BottomRight = UDim2.new(1, -1, 1, -1),
    Top = UDim2.new(0, 1, 0, 0),
    Bottom = UDim2.new(0, 1, 1, -1),
    Left = UDim2.new(0, 0, 0, 1),
    Right = UDim2.new(1, -1, 0, 1),
} :: { [string]: UDim2 }

function Border(props: Props)
    local theme = useContext(ThemesContext.Context)
    local borderSize = theme.borderSize
    
    local BorderSides: { [string]: React.ReactNode } = {}
    for direction, vector in Directions do
        local BaseSize = Sizes[direction]
        local Size = UDim2.new(
            BaseSize.X.Scale,
            BaseSize.X.Offset * borderSize,
            BaseSize.Y.Scale,
            BaseSize.Y.Offset * borderSize
        )
        local BasePosition = Positions[direction]
        local Position = UDim2.new(
            BasePosition.X.Scale,
            BasePosition.X.Offset * borderSize,
            BasePosition.Y.Scale,
            BasePosition.Y.Offset * borderSize
        )

        BorderSides[direction] = e("TextButton", {
            Size = Size, 
            Position = Position,
            AnchorPoint = Vector2.new(0, 0),
            BackgroundColor3 = theme.borderColor,
            BackgroundTransparency = theme.borderTransparency,
            BorderSizePixel = 0,
            Text = "",
        })
    end

    return e("Frame", {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 1,
        BorderColor3 = Color3.fromRGB(255, 255, 255),
    }, BorderSides, {
        Interior = e("Frame", {
            Size = UDim2.new(1, -2 * borderSize, 1, -2 * borderSize),
            Position = UDim2.fromOffset(borderSize, borderSize),
            AnchorPoint = Vector2.new(0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        }, props.children),
    })
end 


return Border