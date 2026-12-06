import QtQuick

// Badge { text: "New"; variant: "secondary" }
//   variant: default (accent) | secondary | outline | destructive
// Soft: a tint of the color with the color itself as text.
// It's a Rectangle, so color, radius and border.* override directly;
// foregroundColor sets the text.
Rectangle {
    id: badge

    property string text: ""
    property string variant: "default"
    property color foregroundColor: variant === "secondary" || variant === "outline" ? Theme.foreground
                                  : Theme.dark ? Qt.lighter(_hue, 1.3) : _hue
    readonly property color _hue: variant === "destructive" ? Theme.destructive : Theme.primary

    implicitWidth: Math.max(implicitHeight, label.implicitWidth + 14)
    implicitHeight: label.implicitHeight + 4
    radius: height / 2
    Accessible.role: Accessible.StaticText
    Accessible.name: text
    color: variant === "secondary" ? Theme.alpha(Theme.foreground, 0.08)
         : variant === "outline" ? "transparent" : Theme.tint(_hue)
    border.width: variant === "outline" ? Theme.borderWidth : 0
    border.color: Theme.input

    Text {
        id: label
        anchors.centerIn: parent
        text: badge.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        font.weight: Theme.controlWeight
        color: badge.foregroundColor
    }
}
