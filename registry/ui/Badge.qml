import QtQuick

// Badge { text: "New"; variant: "secondary" }
//   variant: default | secondary | outline | destructive
Rectangle {
    id: badge

    property string text: ""
    property string variant: "default"

    implicitWidth: label.implicitWidth + 16
    implicitHeight: label.implicitHeight + 4
    radius: Theme.radiusMd
    Accessible.role: Accessible.StaticText
    Accessible.name: text
    color: variant === "secondary" ? Theme.secondary
         : variant === "destructive" ? Theme.destructive
         : variant === "outline" ? "transparent" : Theme.primary
    border.width: variant === "outline" ? 1 : 0
    border.color: Theme.border

    Text {
        id: label
        anchors.centerIn: parent
        text: badge.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        font.weight: Font.Medium
        color: badge.variant === "secondary" ? Theme.secondaryForeground
             : badge.variant === "destructive" ? Theme.destructiveForeground
             : badge.variant === "outline" ? Theme.foreground : Theme.primaryForeground
    }
}
