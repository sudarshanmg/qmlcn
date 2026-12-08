import QtQuick

// Badge { text: "New"; variant: Badge.Secondary }
//   variant: Badge.Default (accent) | Badge.Secondary | Badge.Outline | Badge.Destructive
// Soft: a tint of the color with the color itself as text.
// It's a Rectangle, so color, radius and border.* override directly;
// foregroundColor sets the text.
Rectangle {
    id: badge

    enum Variant { Default, Secondary, Outline, Destructive }

    property string text: ""
    property int variant: Badge.Default
    property color foregroundColor: variant === Badge.Secondary || variant === Badge.Outline ? Theme.foreground
                                  : Theme.dark ? Qt.lighter(_hue, 1.3) : _hue
    readonly property color _hue: variant === Badge.Destructive ? Theme.destructive : Theme.primary

    implicitWidth: Math.max(implicitHeight, label.implicitWidth + 14)
    implicitHeight: label.implicitHeight + 4
    radius: height / 2
    Accessible.role: Accessible.StaticText
    Accessible.name: text
    color: variant === Badge.Secondary ? Theme.alpha(Theme.foreground, 0.08)
         : variant === Badge.Outline ? "transparent" : Theme.tint(_hue)
    border.width: variant === Badge.Outline ? Theme.borderWidth : 0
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
