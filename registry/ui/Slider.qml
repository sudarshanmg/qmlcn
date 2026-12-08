import QtQuick
import QtQuick.Templates as T

// Slider { from: 0; to: 100; value: 40; onMoved: ... }
// A thin track filled in the accent color, and a white round knob.
// Overridable: trackColor, fillColor, handleColor, handleBorderColor,
// trackHeight, handleSize, handleRadius.
T.Slider {
    id: control

    property color trackColor: Theme.track
    property color fillColor: Theme.primary
    property color handleColor: "#ffffff"
    property color handleBorderColor: Theme.alpha("#000000", 0.12)
    property real  trackHeight: Math.max(4, Math.round(Theme.indicatorSize * 0.25))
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

    // Shadow under the knob.
    Rectangle {
        x: control.handle.x
        y: control.handle.y + 1
        width: control.handle.width; height: control.handle.height
        radius: Math.min(control.handleRadius, control.handleSize / 2)
        color: Theme.alpha("#000000", Theme.dark ? 0.35 : 0.12)
        z: -0.5
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: (control.height - height) / 2
        width: control.handleSize; height: control.handleSize
        radius: Math.min(control.handleRadius, width / 2)
        color: control.pressed ? Qt.tint(control.handleColor, Qt.rgba(0, 0, 0, 0.08)) : control.handleColor
        border.width: Theme.borderWidth
        border.color: control.handleBorderColor

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
