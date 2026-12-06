import QtQuick
import QtQuick.Templates as T

// Button { text: "Save"; variant: "outline"; size: "sm"; onClicked: ... }
//   variant: default | secondary | outline | ghost | destructive | link
//   size:    default | sm | lg | icon
// With an icon: icon.source: "file.svg" (or put an icon-font glyph in text).
// Every look is overridable per button; defaults follow the theme:
//   radius, backgroundColor, foregroundColor, hoverColor, borderColor, borderWidth
T.Button {
    id: control

    property string variant: "default"
    property string size: "default"

    property real  radius: Theme.radiusMd
    property color backgroundColor: ({
        default:     Theme.primary,
        secondary:   Theme.secondary,
        outline:     Theme.dark ? Theme.alpha(Theme.input, 0.3) : Theme.background,
        ghost:       "transparent",
        destructive: Theme.destructive,
        link:        "transparent"
    })[variant]
    property color foregroundColor: ({
        default:     Theme.primaryForeground,
        secondary:   Theme.secondaryForeground,
        outline:     Theme.foreground,
        ghost:       Theme.foreground,
        destructive: Theme.destructiveForeground,
        link:        Theme.primary
    })[variant]
    // Solid variants fade a little on hover; quiet ones pick up `accent`.
    readonly property bool _quiet: variant === "outline" || variant === "ghost"
    readonly property bool _solid: !_quiet && variant !== "link"
    property color hoverColor: _quiet ? Theme.accent : Theme.alpha(backgroundColor, 0.9)
    property color borderColor: Theme.input
    property real  borderWidth: variant === "outline" ? Theme.borderWidth : 0

    implicitHeight: size === "sm" ? Theme.controlHeightSm : size === "lg" ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: size === "icon" ? implicitHeight
        : Math.max(implicitHeight, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: size === "icon" ? 0 : size === "sm" ? Theme.controlPadding
               : size === "lg" ? Theme.controlPadding + 12 : Theme.controlPadding + 4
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

    readonly property color _ink: _quiet && hovered ? Theme.accentForeground : foregroundColor

    contentItem: Row {
        spacing: control.spacing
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
        // Centre the row in the button.
        x: (control.availableWidth - implicitWidth) / 2
    }

    background: Rectangle {
        radius: control.radius
        color: control.variant === "link" ? "transparent"
             : control.down && control._solid ? Theme.alpha(control.backgroundColor, 0.8)
             : control.hovered ? control.hoverColor
             : control.backgroundColor
        border.width: control.borderWidth
        border.color: control.borderColor
        Behavior on color { ColorAnimation { duration: Theme.durationFast } }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    // Links underline on hover instead of filling.
    Rectangle {
        visible: control.variant === "link" && control.hovered && control.text !== ""
        anchors.horizontalCenter: parent.horizontalCenter
        y: control.height / 2 + control.font.pixelSize * 0.6
        width: control.contentItem.implicitWidth
        height: 1
        color: control._ink
    }
}
