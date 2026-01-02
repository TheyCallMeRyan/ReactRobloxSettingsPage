local React = require("@roblox_packages/React")
local e = React.createElement
local useRef = React.useRef
local useCallback = React.useCallback
local useState = React.useState
local Sift = require("@roblox_packages/Sift")
local merge = Sift.Dictionary.merge
local useToggleState = require("../Hooks/useToggleState")

export type Props = {
    OnDragChanged: (dragDelta: UDim2) -> (),
    DragState: useToggleState.ToggleState?,
    Native: { [string]: any }?,
}

function Dragger(props: Props)
    local frameRef = useRef(nil :: Frame?)

    local dragUDim2, setDragUDim2 = useState(UDim2.fromScale(0, 0))
    local dragStart = useCallback(function(drag: UIDragDetector)
        if props.DragState then
            props.DragState.enable()
        end

        setDragUDim2(UDim2.fromScale(0, 0))
    end)

    local dragStop = useCallback(function()
        if props.DragState then
            props.DragState.disable()
        end

        setDragUDim2(UDim2.fromScale(0, 0))
    end)

    local dragChanged = useCallback(function(drag: UIDragDetector)
        props.OnDragChanged(drag.DragUDim2 - dragUDim2)
        setDragUDim2(drag.DragUDim2)
    end, { dragUDim2 })

    return e("Frame", merge({
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundTransparency = 1,
        ref = frameRef,
    }, props.Native), {
        UIDragDetector = e("UIDragDetector", {
            DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
            ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
            DragSpace = Enum.UIDragDetectorDragSpace.LayerCollector,
            [React.Change.DragUDim2] = dragChanged,
            [React.Event.DragStart] = dragStart,
            [React.Event.DragEnd] = dragStop,
        }),
    })
end

return Dragger

