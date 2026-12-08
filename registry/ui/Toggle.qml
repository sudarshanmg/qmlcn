import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

// A button that stays pressed in. Toggle { text: "B"; checked: true }
//   variant: Toggle.Default (flat until hovered) | Toggle.Outline
// Checked, it takes a soft neutral fill.
//   size:    Toggle.Regular | Toggle.Small | Toggle.Large
// icon.*, display and the paddings work as on Button. Overridable: radius, checkedColor,
// hoverColor, foregroundColor, checkedForegroundColor, borderColor, borderWidth.
T.Button {
    id: control

    enum Variant { Default, Outline }
    enum Size { Regular, Small, Large }

    property int variant: Toggle.Default
    property int size: Toggle.Regular

    property real  radius: Theme.radiusMd
    property color checkedColor: Theme.alpha(Theme.foreground, Theme.dark ? 0.1 : 0.07)
    property color hoverColor: Theme.accent
    property color foregroundColor: Theme.mutedForeground
    property color checkedForegroundColor: Theme.foreground
    property color borderColor: Theme.input
    property real  borderWidth: variant === Toggle.Outline ? Theme.borderWidth : 0

    checkable: true
    readonly property int _height: size === Toggle.Small ? Theme.controlHeightSm
                                 : size === Toggle.Large ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    horizontalPadding: Math.round(Theme.controlPadding * (size === Toggle.Small ? 0.5 : size === Toggle.Large ? 0.85 : 0.67))
    verticalPadding: 4
    spacing: 6
    focusPolicy: Qt.StrongFocus
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    font.weight: Theme.controlWeight
    icon.width: Math.round(Theme.textSm * 1.15)
    icon.height: Math.round(Theme.textSm * 1.15)
    icon.color: _ink

    readonly property color _ink: checked ? checkedForegroundColor
                                : hovered ? Theme.accentForeground : foregroundColor

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        icon: control.icon
        text: control.text
        font: control.font
        color: control._ink
    }

    background: Rectangle {
        implicitWidth: control._height
        implicitHeight: control._height
        radius: control.radius
        color: control.checked ? control.checkedColor
             : control.hovered ? control.hoverColor : "transparent"
        border.width: control.borderWidth
        border.color: control.borderColor
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
