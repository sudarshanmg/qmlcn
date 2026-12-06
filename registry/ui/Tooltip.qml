import QtQuick
import QtQuick.Templates as T

// Inside the control it describes:
//   Button { id: b; text: "Save"; Tooltip { text: "Ctrl+S"; visible: b.hovered } }
// A small popover-colored label with a border, like the system's.
// Overridable: radius, backgroundColor, foregroundColor, borderColor, shadow.
T.ToolTip {
    id: control

    property real  radius: Theme.radiusSm
    property color backgroundColor: Theme.surface(Theme.popover)
    property color foregroundColor: Theme.popoverForeground
    property color borderColor: Theme.border
    property bool  shadow: Theme.shadowEnabled

    x: parent ? (parent.width - implicitWidth) / 2 : 0
    y: -implicitHeight - 6
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    delay: 400
    margins: 6
    leftPadding: 8
    rightPadding: 8
    topPadding: 4
    bottomPadding: 4
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent | T.Popup.CloseOnReleaseOutsideParent

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        color: control.foregroundColor
        wrapMode: Text.WordWrap
    }

    background: Rectangle {
        radius: control.radius
        color: control.backgroundColor
        border.width: Theme.borderWidth
        border.color: control.borderColor
        layer.enabled: control.shadow && GraphicsInfo.api !== GraphicsInfo.Software
        layer.effect: Elevation {}
    }

    enter: Transition { NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast } }
    exit:  Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
}
