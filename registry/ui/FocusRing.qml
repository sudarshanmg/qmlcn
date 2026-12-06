import QtQuick

// The keyboard-focus halo shadcn draws with `ring-[3px] ring-ring/50`.
// Put it inside a control's background and bind `shown` to visualFocus.
// Width comes from Theme.focusRingWidth; set `color` to override.
Rectangle {
    property bool shown: false
    property real controlRadius: Theme.radiusMd
    property real ringWidth: Theme.focusRingWidth
    property color ringColor: Theme.alpha(Theme.ring, 0.5)

    anchors.fill: parent
    anchors.margins: -ringWidth
    radius: controlRadius + ringWidth
    color: "transparent"
    border.width: ringWidth
    border.color: ringColor
    visible: ringWidth > 0
    opacity: shown ? 1 : 0
    Behavior on opacity { NumberAnimation { duration: Theme.durationFast } }
}
