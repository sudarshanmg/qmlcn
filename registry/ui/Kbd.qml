import QtQuick

// A key, as in a shortcut hint.
//   Row { spacing: 4; Kbd { text: "Ctrl" } Kbd { text: "K" } }
// Drawn as a keycap: a face with a heavier bottom edge.
// color, radius and border.* override directly; foregroundColor sets the text.
Rectangle {
    id: kbd

    property string text: ""
    property color foregroundColor: Theme.mutedForeground

    implicitWidth: Math.max(implicitHeight, label.implicitWidth + 8)
    implicitHeight: Math.round(Theme.textXs * 1.7)
    radius: Theme.radiusSm
    Accessible.role: Accessible.StaticText
    Accessible.name: text
    color: Theme.secondary
    border.width: Theme.borderWidth
    border.color: Theme.input

    // The keycap's lower lip.
    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: kbd.border.width
        height: 1
        radius: kbd.radius
        color: Theme.input
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: kbd.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        font.weight: Theme.fontWeight
        color: kbd.foregroundColor
    }
}
