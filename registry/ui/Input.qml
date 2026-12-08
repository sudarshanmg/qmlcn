import QtQuick
import QtQuick.Templates as T

// Input { placeholderText: "Search apps"; onAccepted: ... }
// Overridable: radius, backgroundColor, borderColor, focusColor,
// borderWidth, plus TextField's own color / placeholderTextColor / font.
T.TextField {
    id: control

    property bool invalid: false
    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.field
    property color borderColor: Theme.input
    property color focusColor: Theme.ring
    property real  borderWidth: Theme.borderWidth

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)
    topPadding: 4
    bottomPadding: 4
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    color: Theme.foreground
    placeholderTextColor: Theme.mutedForeground
    selectionColor: Theme.primary
    selectedTextColor: Theme.primaryForeground
    verticalAlignment: TextInput.AlignVCenter
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    // Templates draw no placeholder of their own.
    Text {
        x: control.leftPadding
        width: control.width - control.leftPadding - control.rightPadding
        height: control.height
        visible: control.text === "" && control.preeditText === ""
        text: control.placeholderText
        font: control.font
        color: control.placeholderTextColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        implicitWidth: 240
        implicitHeight: Theme.controlHeight
        radius: control.radius
        color: control.backgroundColor
        border.width: control.borderWidth
        border.color: control.invalid ? Theme.destructive
                    : control.activeFocus ? control.focusColor
                    : control.hovered ? Qt.tint(control.borderColor, Theme.alpha(Theme.foreground, 0.12)) : control.borderColor
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing {
            shown: control.activeFocus
            controlRadius: parent.radius
            ringColor: Theme.alpha(control.invalid ? Theme.destructive : control.focusColor, 0.3)
        }
    }
}
