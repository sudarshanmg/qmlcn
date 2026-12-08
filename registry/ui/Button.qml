import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

// Button { text: "Save"; variant: Button.Primary; onClicked: ... }
//   variant: Button.Default     neutral face, hairline border (the everyday one)
//            Button.Primary     the accent color: the default action
//            Button.Destructive red: delete, discard
//            Button.Secondary   soft fill, no border
//            Button.Outline     border only
//            Button.Ghost       flat until hovered: toolbars, icon buttons
//            Button.Link        text that underlines on hover
//   size:    Button.Regular | Button.Small | Button.Large | Button.Icon (square)
// The standard Button properties work too: icon.source / icon.name /
// icon.color, display (IconOnly, TextUnderIcon…), flat (= ghost),
// highlighted (= primary), checkable/checked, insets and paddings.
// Enums, so qmllint and the engine catch a misspelled Button.Primray.
// Overridable: radius, backgroundColor, foregroundColor, hoverColor,
// borderColor, borderWidth, raised (top highlight and shadow, from Theme.bevel).
T.Button {
    id: control

    // Value names are unique across both enums: QML looks them up as Button.X.
    enum Variant { Default, Primary, Destructive, Secondary, Outline, Ghost, Link }
    enum Size { Regular, Small, Large, Icon }

    property int variant: Button.Default
    property int size: Button.Regular

    // The variant actually drawn: flat and highlighted stand in for Ghost and
    // Primary when no variant is set.
    readonly property int _variant: variant !== Button.Default ? variant
                                  : highlighted ? Button.Primary : flat ? Button.Ghost : variant

    property real  radius: Theme.radiusMd
    // Indexed by Variant, in declaration order.
    property color backgroundColor: [Theme.secondary, Theme.primary, Theme.destructive, Theme.muted,
                                     "transparent", "transparent", "transparent"][_variant]
    property color foregroundColor: [Theme.secondaryForeground, Theme.primaryForeground,
                                     Theme.destructiveForeground, Theme.foreground, Theme.foreground,
                                     Theme.foreground, Theme.primary][_variant]
    readonly property bool _link: _variant === Button.Link
    readonly property bool _flat: _variant === Button.Outline || _variant === Button.Ghost || _link
    readonly property bool _solid: _variant === Button.Primary || _variant === Button.Destructive
    property bool  raised: _variant === Button.Default || _solid
    // Flat buttons pick up `accent` on hover; filled ones lighten (dark) or darken (light).
    property color hoverColor: _flat ? Theme.accent : _shade(backgroundColor, _solid ? 0.08 : 0.04)
    property color borderColor: _solid ? Qt.darker(backgroundColor, Theme.dark ? 1.25 : 1.12) : Theme.input
    property real  borderWidth: _variant === Button.Default || _variant === Button.Outline || _solid ? Theme.borderWidth : 0

    function _shade(c, k) { return Qt.tint(c, Theme.dark || _solid ? Qt.rgba(1, 1, 1, k) : Qt.rgba(0, 0, 0, k * 0.6)) }

    readonly property int _height: size === Button.Small ? Theme.controlHeightSm
                                 : size === Button.Large ? Theme.controlHeightLg : Theme.controlHeight

    // The background sets the minimum (the density's control height); larger
    // text or icons grow the button instead of overflowing it.
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    horizontalPadding: size === Button.Icon ? 4 : size === Button.Small ? Theme.controlPadding
                     : size === Button.Large ? Theme.controlPadding + 8 : Theme.controlPadding + 2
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

    readonly property color _ink: _flat && !_link && hovered ? Theme.accentForeground : foregroundColor
    readonly property color _fill: _link ? "transparent"
                                 : down || checked ? (_flat ? _shade(Theme.accent, 0.04) : Qt.tint(backgroundColor, Qt.rgba(0, 0, 0, 0.08)))
                                 : hovered ? hoverColor : backgroundColor

    // Control lays this out inside the paddings; it elides when squeezed.
    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        icon: control.icon
        text: control.text
        font: control.font
        color: control._ink
    }

    // Pressed or checked, the face goes flat.
    background: Face {
        implicitWidth: control._height
        implicitHeight: control._height
        color: control._fill
        radius: control.radius
        borderColor: control.borderColor
        borderWidth: control.borderWidth
        raised: control.raised
        pressed: control.down || control.checked
        sheen: control._solid ? 0.12 : 0

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    // Links underline on hover instead of filling.
    Rectangle {
        visible: control._link && control.hovered && control.text !== ""
        x: control.contentItem.x
        y: control.contentItem.y + control.contentItem.height / 2 + control.font.pixelSize * 0.6
        width: control.contentItem.width
        height: 1
        color: control._ink
    }
}
