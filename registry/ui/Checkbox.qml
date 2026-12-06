import QtQuick
import QtQuick.Shapes
import QtQuick.Templates as T

// Checkbox { text: "Show seconds"; checked: true }
T.CheckBox {
    id: control

    implicitWidth: implicitIndicatorWidth + (text ? spacing + implicitContentWidth : 0)
    implicitHeight: Math.max(implicitIndicatorHeight, implicitContentHeight, Theme.minTarget)
    spacing: 8
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: Theme.indicatorSize
        implicitHeight: Theme.indicatorSize
        x: control.leftPadding
        y: (control.height - height) / 2
        radius: Math.round(Theme.indicatorSize / 4)
        readonly property bool marked: control.checkState !== Qt.Unchecked
        color: marked ? Theme.primary
             : Theme.dark ? Theme.alpha(Theme.input, 0.3) : "transparent"
        border.width: marked ? 0 : 1
        border.color: Theme.input
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        Shape {
            // The tick is drawn on a 16px grid and scaled to the box.
            width: 16; height: 16
            scale: parent.width / 16
            transformOrigin: Item.TopLeft
            visible: parent.marked
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                strokeColor: Theme.primaryForeground
                strokeWidth: 1.75
                fillColor: "transparent"
                capStyle: ShapePath.RoundCap
                joinStyle: ShapePath.RoundJoin
                // A dash for partially checked, a tick otherwise.
                startX: 4
                startY: control.checkState === Qt.PartiallyChecked ? 8 : 8.5
                PathLine { x: control.checkState === Qt.PartiallyChecked ? 12 : 6.8
                           y: control.checkState === Qt.PartiallyChecked ? 8 : 11.2 }
                PathLine { x: 12
                           y: control.checkState === Qt.PartiallyChecked ? 8 : 5 }
            }
        }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Font.Medium
        color: Theme.foreground
        verticalAlignment: Text.AlignVCenter
    }
}
