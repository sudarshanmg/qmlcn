import QtQuick
import QtQuick.Templates as T

// Floating panel under the item it lives in. Call open() / close().
//   Button {
//       text: "Settings"; onClicked: pop.open()
//       Popover { id: pop; ColumnLayout { Label { text: "Anything goes here" } } }
//   }
// For more than one child, wrap them in a layout as above.
// Overridable: radius, backgroundColor, borderColor, borderWidth, shadow.
T.Popup {
    id: control

    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.surface(Theme.popover)
    property color borderColor: Theme.border
    property real  borderWidth: Theme.borderWidth
    property bool  shadow: Theme.shadowEnabled

    y: parent ? parent.height + 4 : 0
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    padding: 16
    margins: 8
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent

    background: Rectangle {
        radius: control.radius
        color: control.backgroundColor
        border.width: control.borderWidth
        border.color: control.borderColor
        layer.enabled: control.shadow && GraphicsInfo.api !== GraphicsInfo.Software
        layer.effect: Elevation {}
    }

    enter: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast }
            NumberAnimation { property: "scale"; from: 0.95; to: 1; duration: Theme.durationFast; easing.type: Theme.easing }
        }
    }
    exit: Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
}
