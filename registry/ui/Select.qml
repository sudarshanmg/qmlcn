pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import QtQuick.Templates as T

// Select { model: ["Light", "Dark", "System"]; onActivated: i => ... }
// With objects, set textRole (and valueRole) as with any ComboBox.
// Looks like a button with an up/down chevron; the open list highlights the
// row under the pointer and ticks the current one on the right.
// Overridable: radius, backgroundColor, foregroundColor, borderColor,
// borderWidth, popupColor, highlightColor, highlightedTextColor, shadow.
T.ComboBox {
    id: control

    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.secondary
    property color foregroundColor: Theme.foreground
    property color borderColor: Theme.input
    property real  borderWidth: Theme.borderWidth
    property color popupColor: Theme.popover
    property color highlightColor: Theme.accent
    property color highlightedTextColor: Theme.accentForeground
    property bool  shadow: Theme.shadowEnabled

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    topPadding: 4
    bottomPadding: 4
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding + 18
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    font.weight: Theme.controlWeight
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    contentItem: Text {
        text: control.displayText
        font: control.font
        color: control.foregroundColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    // Up/down chevrons, the desktop sign for "pick one of a list". Drawn on
    // a 10x14 grid (not font glyphs, whose two halves never match) and scaled.
    indicator: Item {
        readonly property real k: Theme.textSm / 16
        width: 10 * k
        height: 14 * k
        x: control.width - width - Theme.controlPadding + 2
        y: (control.height - height) / 2
        Shape {
        width: 10; height: 14
        scale: parent.k
        transformOrigin: Item.TopLeft
        preferredRendererType: Shape.CurveRenderer
        ShapePath {
            strokeColor: Theme.mutedForeground
            strokeWidth: 1.6
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            startX: 2; startY: 5
            PathLine { x: 5; y: 2.2 }
            PathLine { x: 8; y: 5 }
            PathMove { x: 2; y: 9 }
            PathLine { x: 5; y: 11.8 }
            PathLine { x: 8; y: 9 }
        }
        }
    }

    readonly property bool _pressed: control.down || control.popup.visible
    readonly property color _fill: _pressed
                                   ? Qt.tint(backgroundColor, Qt.rgba(0, 0, 0, 0.06))
                                   : control.hovered ? Qt.tint(backgroundColor, Theme.dark ? Qt.rgba(1, 1, 1, 0.04) : Qt.rgba(0, 0, 0, 0.025))
                                   : backgroundColor

    background: Face {
        implicitWidth: 180
        implicitHeight: Theme.controlHeight
        color: control._fill
        radius: control.radius
        borderColor: control.borderColor
        borderWidth: control.borderWidth
        pressed: control._pressed

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    delegate: T.ItemDelegate {
        id: item
        required property var model
        required property int index

        width: ListView.view.width
        implicitHeight: Math.max(Theme.rowHeight, implicitContentHeight + topPadding + bottomPadding)
        verticalPadding: 4
        leftPadding: 8
        rightPadding: 28
        hoverEnabled: true
        highlighted: control.highlightedIndex === index

        contentItem: Text {
            text: item.model[control.textRole] !== undefined ? item.model[control.textRole] : item.model.modelData
            font: control.font
            color: item.highlighted ? control.highlightedTextColor : Theme.popoverForeground
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
        background: Rectangle {
            radius: Math.max(0, control.radius - 2)
            color: item.highlighted ? control.highlightColor : "transparent"
        }

        Check {
            x: item.width - width - 10
            anchors.verticalCenter: parent.verticalCenter
            visible: control.currentIndex === item.index
            color: item.highlighted ? control.highlightedTextColor : Theme.popoverForeground
        }
    }

    popup: T.Popup {
        y: control.height + 4
        width: control.width
        implicitHeight: Math.min(contentItem.implicitHeight + padding * 2, 300)
        padding: 4

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.popup.visible ? control.delegateModel : null
            currentIndex: control.highlightedIndex
            boundsBehavior: Flickable.StopAtBounds
        }

        background: Rectangle {
            radius: control.radius
            color: control.popupColor
            border.width: Theme.borderWidth
            border.color: Theme.border
            layer.enabled: control.shadow && GraphicsInfo.api !== GraphicsInfo.Software
            layer.effect: Elevation {}
        }

        enter: Transition { NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast } }
        exit:  Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
    }
}
