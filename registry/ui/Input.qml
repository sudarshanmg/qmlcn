import QtQuick
import QtQuick.Templates as T

// Input { placeholderText: "Search apps"; onAccepted: ... }
T.TextField {
    id: control

    property bool invalid: false

    implicitWidth: 240
    implicitHeight: Theme.controlHeight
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

    // Templates draw no placeholder of their own.
    Text {
        x: control.leftPadding
        width: control.availableWidth
        height: control.height
        visible: control.text === "" && control.preeditText === ""
        text: control.placeholderText
        font: control.font
        color: control.placeholderTextColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: Theme.dark ? Theme.alpha(Theme.input, 0.3) : "transparent"
        border.width: 1
        border.color: control.invalid ? Theme.destructive
                    : control.activeFocus ? Theme.ring : Theme.input
        Behavior on border.color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.activeFocus; controlRadius: parent.radius }
    }
}
