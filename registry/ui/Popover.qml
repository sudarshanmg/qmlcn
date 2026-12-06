import QtQuick
import QtQuick.Templates as T

// Floating panel under the item it lives in. Call open() / close().
//   Button {
//       text: "Settings"; onClicked: pop.open()
//       Popover { id: pop; ColumnLayout { Label { text: "Anything goes here" } } }
//   }
// For more than one child, wrap them in a layout as above.
T.Popup {
    id: control

    y: parent ? parent.height + 4 : 0
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    padding: 16
    margins: 8
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent

    background: Rectangle {
        radius: Theme.radiusMd
        color: Theme.popover
        border.width: 1
        border.color: Theme.border
    }

    enter: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast }
            NumberAnimation { property: "scale"; from: 0.95; to: 1; duration: Theme.durationFast; easing.type: Easing.OutCubic }
        }
    }
    exit: Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
}
