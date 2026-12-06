import QtQuick
import QtQuick.Templates as T

// A button that stays pressed in. Toggle { text: "B"; checked: true }
//   variant: default (flat until hovered) | outline
// Checked, it takes a tint of the accent color.
//   size:    default | sm | lg
// icon.source works as on Button. Overridable: radius, checkedColor,
// hoverColor, foregroundColor, checkedForegroundColor, borderColor, borderWidth.
T.Button {
    id: control

    property string variant: "default"
    property string size: "default"

    property real  radius: Theme.radiusMd
    property color checkedColor: Theme.alpha(Theme.primary, Theme.dark ? 0.3 : 0.16)
    property color hoverColor: Theme.accent
    property color foregroundColor: Theme.foreground
    property color checkedForegroundColor: Theme.dark ? Qt.lighter(Theme.primary, 1.35) : Theme.primary
    property color borderColor: Theme.input
    property real  borderWidth: variant === "outline" ? Theme.borderWidth : 0

    checkable: true
    implicitHeight: size === "sm" ? Theme.controlHeightSm : size === "lg" ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: Math.max(implicitHeight, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: Math.round(Theme.controlPadding * (size === "sm" ? 0.5 : size === "lg" ? 0.85 : 0.67))
    rightPadding: leftPadding
    spacing: 6
    focusPolicy: Qt.StrongFocus
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    font.weight: Theme.fontWeight
    icon.width: Math.round(Theme.textSm * 1.15)
    icon.height: Math.round(Theme.textSm * 1.15)

    readonly property color _ink: checked ? checkedForegroundColor
                                : hovered ? Theme.accentForeground : foregroundColor

    contentItem: Row {
        spacing: control.spacing
        x: (control.availableWidth - implicitWidth) / 2
        Image {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.icon.source.toString() !== ""
            source: control.icon.source
            sourceSize: Qt.size(control.icon.width, control.icon.height)
        }
        Text {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.text !== ""
            text: control.text
            font: control.font
            color: control._ink
            elide: Text.ElideRight
        }
    }

    background: Rectangle {
        radius: control.radius
        color: control.checked ? control.checkedColor
             : control.hovered ? control.hoverColor : "transparent"
        border.width: control.borderWidth
        border.color: control.borderColor
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
