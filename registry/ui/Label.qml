import QtQuick

// Text in the theme's face. `muted` for secondary copy, `size` in px.
Text {
    property bool muted: false
    property int size: Theme.textSm

    font.family: Theme.fontSans
    font.pixelSize: size
    font.weight: muted ? Font.Normal : Font.Medium
    color: muted ? Theme.mutedForeground : Theme.foreground
    wrapMode: Text.WordWrap
}
