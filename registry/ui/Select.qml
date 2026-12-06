import QtQuick
import QtQuick.Templates as T

// Select { model: ["Light", "Dark", "System"]; onActivated: i => ... }
// With objects, set textRole (and valueRole) as with any ComboBox.
// Overridable: radius, backgroundColor, foregroundColor, borderColor,
// borderWidth, popupColor, highlightColor, shadow.
T.ComboBox {
    id: control

    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.dark ? Theme.alpha(Theme.input, 0.3) : "transparent"
    property color foregroundColor: Theme.foreground
    property color borderColor: Theme.input
    property real  borderWidth: Theme.borderWidth
    property color popupColor: Theme.surface(Theme.popover)
    property color highlightColor: Theme.accent
    property bool  shadow: Theme.shadowEnabled

    implicitWidth: 180
    implicitHeight: Theme.controlHeight
    leftPadding: Theme.controlPadding
    rightPadding: Theme.controlPadding + 20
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

    indicator: Text {
        x: control.width - width - Theme.controlPadding
        y: (control.height - height) / 2
        text: "⌄"
        font.pixelSize: Theme.textSm
        color: Theme.mutedForeground
        rotation: control.popup.visible ? 180 : 0
        Behavior on rotation { NumberAnimation { duration: Theme.durationFast; easing.type: Theme.easing } }
    }

    background: Rectangle {
        radius: control.radius
        color: control.hovered && Theme.dark ? Theme.alpha(Theme.input, 0.5) : control.backgroundColor
        border.width: control.borderWidth
        border.color: control.visualFocus ? Theme.ring : control.borderColor

        FocusRing { shown: control.visualFocus; controlRadius: parent.radius }
    }

    delegate: T.ItemDelegate {
        id: item
        required property var model
        required property int index

        width: ListView.view.width
        implicitHeight: Theme.rowHeight
        leftPadding: 8
        rightPadding: 8
        hoverEnabled: true
        highlighted: control.highlightedIndex === index

        contentItem: Text {
            text: item.model[control.textRole] !== undefined ? item.model[control.textRole] : item.model.modelData
            font: control.font
            color: item.highlighted ? Theme.accentForeground : Theme.popoverForeground
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
        background: Rectangle {
            radius: Math.max(0, control.radius - 2)
            color: item.highlighted ? control.highlightColor : "transparent"
        }

        Text {
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            visible: control.currentIndex === item.index
            text: "✓"
            font.pixelSize: Theme.textSm
            color: Theme.popoverForeground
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
