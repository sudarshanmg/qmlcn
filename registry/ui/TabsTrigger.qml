import QtQuick
import QtQuick.Templates as T

// One tab of a Tabs bar.
// Overridable: indicatorColor (the bar under the current tab), indicatorHeight,
// foregroundColor, checkedForegroundColor, hoverColor, radius.
T.TabButton {
    id: control

    property color indicatorColor: Theme.foreground
    property real  indicatorHeight: 2
    property color foregroundColor: Theme.mutedForeground
    property color checkedForegroundColor: Theme.foreground
    property color hoverColor: "transparent"
    property real  radius: Theme.radiusSm

    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: Math.max(Theme.controlHeight + 4, implicitContentHeight + topPadding + bottomPadding)
    bottomPadding: 4
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding
    hoverEnabled: true

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Theme.controlWeight
        color: control.checked || control.hovered ? control.checkedForegroundColor : control.foregroundColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Item {
        Rectangle {
            anchors.fill: parent
            anchors.bottomMargin: 4
            anchors.topMargin: 2
            radius: control.radius
            color: control.hovered && !control.checked ? control.hoverColor : "transparent"
            FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
        }
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.leftMargin: 4
            anchors.rightMargin: 4
            height: control.indicatorHeight
            radius: height / 2
            color: control.indicatorColor
            opacity: control.checked ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
        }
    }
}
