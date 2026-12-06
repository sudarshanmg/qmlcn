import QtQuick
import QtQuick.Shapes

// A tick mark sized to the text, for menus and selects.
//   Check { color: Theme.foreground }
Item {
    id: check
    property color color: Theme.foreground
    property real  size: Math.round(Theme.textSm * 0.95)

    width: size
    height: size

    // Drawn on a 16px grid and scaled.
    Shape {
        width: 16; height: 16
        scale: check.size / 16
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeColor: check.color
            strokeWidth: 1.8
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            startX: 3.5; startY: 8.5
            PathLine { x: 6.5; y: 11.5 }
            PathLine { x: 12.5; y: 4.5 }
        }
    }
}
