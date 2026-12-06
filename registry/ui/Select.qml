import QtQuick
import QtQuick.Templates as T

// Select { model: ["Light", "Dark", "System"]; onActivated: i => ... }
// With objects, set textRole (and valueRole) as with any ComboBox.
// Looks like a push button with an up/down chevron; the open list highlights
// in the accent color and marks the current item on the left.
// Overridable: radius, backgroundColor, foregroundColor, borderColor,
// borderWidth, popupColor, highlightColor, highlightedTextColor, shadow.
T.ComboBox {
    id: control

    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.secondary
    property color foregroundColor: Theme.foreground
    property color borderColor: Theme.input
    property real  borderWidth: Theme.borderWidth
    property color popupColor: Theme.surface(Theme.popover)
    property color highlightColor: Theme.primary
    property color highlightedTextColor: Theme.primaryForeground
    property bool  shadow: Theme.shadowEnabled

    implicitWidth: 180
    implicitHeight: Theme.controlHeight
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding + 18
    font.family: Theme.fontSans
    font.pixelSize: Theme.textSm
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    contentItem: Text {
        text: control.displayText
        font: control.font
        color: control.foregroundColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    // Up/down chevrons, the desktop sign for "pick one of a list".
    indicator: Column {
        x: control.width - width - Theme.controlPadding + 2
        y: (control.height - height) / 2
        spacing: -Math.round(Theme.textXs * 0.45)
        Repeater {
            model: ["⌃", "⌄"]
            Text {
                required property string modelData
                text: modelData
                font.pixelSize: Theme.textXs
                color: Theme.mutedForeground
                height: Math.round(Theme.textXs * 0.9)
            }
        }
    }

    readonly property color _fill: control.down || control.popup.visible
                                   ? Qt.tint(backgroundColor, Qt.rgba(0, 0, 0, 0.1))
                                   : control.hovered ? Qt.tint(backgroundColor, Theme.dark ? Qt.rgba(1, 1, 1, 0.06) : Qt.rgba(0, 0, 0, 0.03))
                                   : backgroundColor

    background: Rectangle {
        radius: control.radius
        border.width: control.borderWidth
        border.color: control.borderColor
        gradient: Gradient {
            GradientStop { position: 0; color: Theme.faceTop(control._fill) }
            GradientStop { position: 1; color: Theme.faceBottom(control._fill) }
        }

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    delegate: T.ItemDelegate {
        id: item
        required property var model
        required property int index

        width: ListView.view.width
        implicitHeight: Theme.rowHeight
        leftPadding: 24
        rightPadding: 8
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

        Text {
            x: 7
            anchors.verticalCenter: parent.verticalCenter
            visible: control.currentIndex === item.index
            text: "✓"
            font.pixelSize: Theme.textSm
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
