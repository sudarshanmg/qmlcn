import QtQuick
import QtQuick.Templates as T

// Button { text: "Save"; variant: "outline"; size: "sm"; onClicked: ... }
//   variant: default | secondary | outline | ghost | destructive | link
//   size:    default | sm | lg | icon
T.Button {
    id: control

    property string variant: "default"
    property string size: "default"

    readonly property var _fill: ({
        default:     Theme.primary,
        secondary:   Theme.secondary,
        outline:     Theme.dark ? Theme.alpha(Theme.input, 0.3) : Theme.background,
        ghost:       "transparent",
        destructive: Theme.destructive,
        link:        "transparent"
    })
    readonly property var _ink: ({
        default:     Theme.primaryForeground,
        secondary:   Theme.secondaryForeground,
        outline:     Theme.foreground,
        ghost:       Theme.foreground,
        destructive: Theme.destructiveForeground,
        link:        Theme.primary
    })
    // Solid variants fade a little on hover; quiet ones pick up `accent`.
    readonly property bool _solid: ["default", "secondary", "destructive"].indexOf(variant) >= 0
    readonly property bool _quiet: variant === "outline" || variant === "ghost"

    implicitHeight: size === "sm" ? Theme.controlHeightSm : size === "lg" ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: size === "icon" ? implicitHeight
        : Math.max(implicitHeight, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: size === "icon" ? 0 : size === "sm" ? Theme.controlPadding
               : size === "lg" ? Theme.controlPadding + 12 : Theme.controlPadding + 4
    rightPadding: leftPadding
    focusPolicy: Qt.StrongFocus
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Font.Medium
        font.underline: control.variant === "link" && control.hovered
        color: control._quiet && control.hovered ? Theme.accentForeground
                                                  : control._ink[control.variant]
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: control._quiet && control.hovered ? Theme.accent
             : control._solid && control.down ? Theme.alpha(control._fill[control.variant], 0.8)
             : control._solid && control.hovered ? Theme.alpha(control._fill[control.variant], 0.9)
             : control._fill[control.variant]
        border.width: control.variant === "outline" ? 1 : 0
        border.color: Theme.input
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }
}
