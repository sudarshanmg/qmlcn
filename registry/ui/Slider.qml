import QtQuick
import QtQuick.Templates as T

// Slider { from: 0; to: 100; value: 40; onMoved: ... }
// Overridable: trackColor, fillColor, handleColor, handleBorderColor,
// trackHeight, handleSize, handleRadius.
T.Slider {
    id: control

    property color trackColor: Theme.muted
    property color fillColor: Theme.primary
    property color handleColor: Theme.background
    property color handleBorderColor: Theme.primary
    property real  trackHeight: Math.max(4, Math.round(Theme.indicatorSize * 0.375))
    property real  handleSize: Theme.indicatorSize
    property real  handleRadius: Theme.radiusFull

    implicitWidth: 200
    implicitHeight: Math.max(handleSize + 4, Theme.minTarget)
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    background: Rectangle {
        x: control.leftPadding
        y: (control.height - height) / 2
        width: control.availableWidth
        height: control.trackHeight
        radius: Math.min(height / 2, Theme.radiusFull)
        color: control.trackColor

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            radius: parent.radius
            color: control.fillColor
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: (control.height - height) / 2
        width: control.handleSize; height: control.handleSize
        radius: Math.min(control.handleRadius, width / 2)
        color: control.handleColor
        border.width: Theme.borderWidth
        border.color: control.handleBorderColor

        // shadcn's hover ring on the thumb doubles as the focus ring.
        FocusRing {
            shown: control.hovered || control.pressed || control.visualFocus
            controlRadius: parent.radius
        }
    }
}
