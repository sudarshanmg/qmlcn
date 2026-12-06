import QtQuick

// Badge { text: "New"; variant: "secondary" }
//   variant: default | secondary | outline | destructive
// It's a Rectangle, so color, radius and border.* override directly;
// foregroundColor sets the text.
Rectangle {
    id: badge

    property string text: ""
    property string variant: "default"
    property color foregroundColor: variant === "secondary" ? Theme.secondaryForeground
                                  : variant === "destructive" ? Theme.destructiveForeground
                                  : variant === "outline" ? Theme.foreground : Theme.primaryForeground

    implicitWidth: label.implicitWidth + 16
    implicitHeight: label.implicitHeight + 4
    radius: Theme.radiusMd
    Accessible.role: Accessible.StaticText
    Accessible.name: text
    color: variant === "secondary" ? Theme.secondary
         : variant === "destructive" ? Theme.destructive
         : variant === "outline" ? "transparent" : Theme.primary
    border.width: variant === "outline" ? Theme.borderWidth : 0
    border.color: Theme.border

    Text {
        id: label
        anchors.centerIn: parent
        text: badge.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        font.weight: Theme.fontWeight
        color: badge.foregroundColor
    }
}
