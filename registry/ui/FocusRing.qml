import QtQuick

// The keyboard-focus halo: a soft accent glow hugging the control. Put it
// inside a control's background and bind `shown` to visualFocus. Width from
// Theme.focusRingWidth; override ringWidth/ringColor.
Rectangle {
    property bool shown: false
    property real controlRadius: Theme.radiusMd
    property real ringWidth: Theme.focusRingWidth
    property color ringColor: Theme.alpha(Theme.ring, 0.4)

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
