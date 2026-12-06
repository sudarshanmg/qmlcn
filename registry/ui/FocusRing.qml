import QtQuick

// The keyboard-focus halo shadcn draws with `ring-[3px] ring-ring/50`.
// Put it inside a control's background and bind `shown` to visualFocus.
Rectangle {
    property bool shown: false
    property real controlRadius: Theme.radiusMd

    anchors.fill: parent
    anchors.margins: -3
    radius: controlRadius + 3
    color: "transparent"
    border.width: 3
    border.color: Theme.alpha(Theme.ring, 0.5)
    opacity: shown ? 1 : 0
    Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
}
