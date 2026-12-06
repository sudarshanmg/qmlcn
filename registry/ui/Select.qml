import QtQuick
import QtQuick.Templates as T

// Select { model: ["Light", "Dark", "System"]; onActivated: i => ... }
// With objects, set textRole (and valueRole) as with any ComboBox.
T.ComboBox {
    id: control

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
        color: Theme.foreground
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
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: Theme.dark ? (control.hovered ? Theme.alpha(Theme.input, 0.5) : Theme.alpha(Theme.input, 0.3))
                          : "transparent"
        border.width: 1
        border.color: control.visualFocus ? Theme.ring : Theme.input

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
            radius: Theme.radiusSm
            color: item.highlighted ? Theme.accent : "transparent"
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
            radius: Theme.radiusMd
            color: Theme.popover
            border.width: 1
            border.color: Theme.border
        }

        enter: Transition { NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast } }
        exit:  Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
    }
}
