import QtQuick
import QtQuick.Templates as T

// Button { text: "Save"; variant: "primary"; onClicked: ... }
//   variant: default     raised push button (the everyday one)
//            primary     raised, in the accent color: the default action
//            destructive raised, red: delete, discard
//            secondary   soft fill, no border
//            outline     border only
//            ghost       flat until hovered: toolbars, icon buttons
//            link        text that underlines on hover
//   size:    default | sm | lg | icon
// With an icon: icon.source: "file.svg" (or put an icon-font glyph in text).
// Overridable: radius, backgroundColor, foregroundColor, hoverColor,
// borderColor, borderWidth, raised (gradient face, from Theme.bevel).
T.Button {
    id: control

    property string variant: "default"
    property string size: "default"

    property real  radius: Theme.radiusMd
    property color backgroundColor: ({
        default:     Theme.secondary,
        primary:     Theme.primary,
        destructive: Theme.destructive,
        secondary:   Theme.muted,
        outline:     "transparent",
        ghost:       "transparent",
        link:        "transparent"
    })[variant] ?? Theme.secondary
    property color foregroundColor: ({
        default:     Theme.secondaryForeground,
        primary:     Theme.primaryForeground,
        destructive: Theme.destructiveForeground,
        secondary:   Theme.foreground,
        outline:     Theme.foreground,
        ghost:       Theme.foreground,
        link:        Theme.primary
    })[variant] ?? Theme.secondaryForeground
    readonly property bool _flat: variant === "outline" || variant === "ghost" || variant === "link"
    readonly property bool _solid: variant === "primary" || variant === "destructive"
    property bool  raised: variant === "default" || _solid
    // Flat buttons pick up `accent` on hover; filled ones lighten (dark) or darken (light).
    property color hoverColor: _flat ? Theme.accent : _shade(backgroundColor, 0.06)
    property color borderColor: _solid ? Theme.alpha("#000000", 0.2) : Theme.input
    property real  borderWidth: variant === "default" || variant === "outline" || _solid ? Theme.borderWidth : 0

    function _shade(c, k) { return Qt.tint(c, Theme.dark || _solid ? Qt.rgba(1, 1, 1, k) : Qt.rgba(0, 0, 0, k)) }

    implicitHeight: size === "sm" ? Theme.controlHeightSm : size === "lg" ? Theme.controlHeightLg : Theme.controlHeight
    implicitWidth: size === "icon" ? implicitHeight
        : Math.max(implicitHeight, implicitContentWidth + leftPadding + rightPadding)
    leftPadding: size === "icon" ? 0 : size === "sm" ? Theme.controlPadding
               : size === "lg" ? Theme.controlPadding + 8 : Theme.controlPadding + 2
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

    readonly property color _ink: _flat && variant !== "link" && hovered ? Theme.accentForeground : foregroundColor
    readonly property color _fill: variant === "link" ? "transparent"
                                 : down ? (_flat ? _shade(Theme.accent, 0.06) : Qt.tint(backgroundColor, Qt.rgba(0, 0, 0, 0.12)))
                                 : hovered ? hoverColor : backgroundColor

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
        border.width: control.borderWidth
        border.color: control.borderColor
        // A raised face is lit from above; pressed, it goes flat.
        gradient: Gradient {
            GradientStop { position: 0; color: control.raised && !control.down ? Theme.faceTop(control._fill) : control._fill }
            GradientStop { position: 1; color: control.raised && !control.down ? Theme.faceBottom(control._fill) : control._fill }
        }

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
