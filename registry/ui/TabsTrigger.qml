import QtQuick
import QtQuick.Templates as T

// One tab of a Tabs bar.
T.TabButton {
    id: control

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: 30
    leftPadding: 12
    rightPadding: 12
    hoverEnabled: true

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Font.Medium
        color: control.checked || control.hovered ? Theme.foreground : Theme.mutedForeground
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: !control.checked ? "transparent"
             : Theme.dark ? Theme.alpha(Theme.input, 0.3) : Theme.background
        border.width: control.checked && Theme.dark ? 1 : 0
        border.color: Theme.input
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
