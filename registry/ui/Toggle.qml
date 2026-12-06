import QtQuick
import QtQuick.Templates as T

// A button that stays pressed. Toggle { text: "B"; checked: true }
//   variant: default | outline
//   size:    default | sm | lg
T.Button {
    id: control

    property string variant: "default"
    property string size: "default"

    checkable: true
    implicitHeight: size === "sm" ? Theme.controlHeightSm : size === "lg" ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: Math.max(implicitHeight, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: Math.round(Theme.controlPadding * (size === "sm" ? 0.5 : size === "lg" ? 0.85 : 0.67))
    rightPadding: leftPadding
    focusPolicy: Qt.StrongFocus
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    font.weight: Font.Medium

    contentItem: Text {
        text: control.text
        font: control.font
        color: control.checked ? Theme.accentForeground
             : control.hovered ? Theme.mutedForeground : Theme.foreground
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: control.checked ? Theme.accent
             : control.hovered ? Theme.muted : "transparent"
        border.width: control.variant === "outline" ? 1 : 0
        border.color: Theme.input
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
