import QtQuick

// The keyboard-focus outline: an accent ring with a 1px gap around the
// control. Put it inside a control's background and bind `shown` to
// visualFocus. Width from Theme.focusRingWidth; override ringWidth/ringColor.
Rectangle {
    property bool shown: false
    property real controlRadius: Theme.radiusMd
    property real ringWidth: Theme.focusRingWidth
    property color ringColor: Theme.alpha(Theme.ring, 0.75)

    anchors.fill: parent
    anchors.margins: -(ringWidth + 1)
    radius: controlRadius + ringWidth + 1
    color: "transparent"
    border.width: ringWidth
    border.color: ringColor
    visible: ringWidth > 0
    opacity: shown ? 1 : 0
    Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
}
