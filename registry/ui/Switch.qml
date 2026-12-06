import QtQuick
import QtQuick.Templates as T

// Switch { text: "Wi-Fi"; checked: true; onToggled: ... }
// An accent track when on, and a white knob either way.
// Overridable: checkedColor, trackColor, knobColor, checkedKnobColor,
// trackWidth, trackHeight, foregroundColor (label).
T.Switch {
    id: control

    property color checkedColor: Theme.primary
    property color trackColor: Theme.track
    property color knobColor: "#ffffff"
    property color checkedKnobColor: "#ffffff"
    property real  trackWidth: Math.round(Theme.indicatorSize * 2)
    property real  trackHeight: Theme.indicatorSize + 2
    property color foregroundColor: Theme.foreground

    implicitWidth: implicitIndicatorWidth + (text ? spacing + implicitContentWidth : 0)
    implicitHeight: Math.max(implicitIndicatorHeight, implicitContentHeight, Theme.minTarget)
    spacing: 8
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: control.trackWidth
        implicitHeight: control.trackHeight
        x: control.leftPadding
        y: (control.height - height) / 2
        radius: Theme.radiusFull
        color: control.checked ? control.checkedColor : control.trackColor
        Behavior on color { ColorAnimation { duration: Theme.duration } }

        // Shadow under the knob.
        Rectangle {
            width: parent.height - 4; height: width
            radius: Theme.radiusFull
            y: 3
            x: control.checked ? parent.width - width - 2 : 2
            color: Theme.alpha("#000000", Theme.dark ? 0.35 : 0.15)
            Behavior on x { NumberAnimation { duration: Theme.duration; easing.type: Theme.easing } }
        }

        Rectangle {
            width: parent.height - 4; height: width
            radius: Theme.radiusFull
            y: 2
            x: control.checked ? parent.width - width - 2 : 2
            color: control.checked ? control.checkedKnobColor : control.knobColor
            border.width: 0
            Behavior on x { NumberAnimation { duration: Theme.duration; easing.type: Theme.easing } }
        }

        FocusRing { shown: control.visualFocus; controlRadius: parent.height / 2 }
    }

    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Theme.fontWeight
        color: control.foregroundColor
        verticalAlignment: Text.AlignVCenter
    }
}
