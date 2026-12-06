import QtQuick
import QtQuick.Templates as T

// One tab of a Tabs bar.
// Overridable: radius, checkedColor, foregroundColor, checkedForegroundColor.
T.TabButton {
    id: control

    property real  radius: Theme.radiusMd
    property color checkedColor: Theme.dark ? Theme.alpha(Theme.input, 0.3) : Theme.background
    property color foregroundColor: Theme.mutedForeground
    property color checkedForegroundColor: Theme.foreground

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: Theme.controlHeight - 6
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding
    hoverEnabled: true

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Theme.fontWeight
        color: control.checked || control.hovered ? control.checkedForegroundColor : control.foregroundColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        radius: control.radius
        color: control.checked ? control.checkedColor : "transparent"
        border.width: control.checked && Theme.dark ? Theme.borderWidth : 0
        border.color: Theme.input
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
