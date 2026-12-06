import QtQuick
import QtQuick.Templates as T

// Inside the control it describes:
//   Button { id: b; text: "Save"; Tooltip { text: "Ctrl+S"; visible: b.hovered } }
T.ToolTip {
    id: control

    x: parent ? (parent.width - implicitWidth) / 2 : 0
    y: -implicitHeight - 6
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    delay: 400
    margins: 6
    leftPadding: 10
    rightPadding: 10
    topPadding: 6
    bottomPadding: 6
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutsideParent | T.Popup.CloseOnReleaseOutsideParent

    contentItem: Text {
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textXs
        color: Theme.primaryForeground
        wrapMode: Text.WordWrap
    }

    background: Rectangle {
        radius: Theme.radiusMd
        color: Theme.primary
    }

    enter: Transition { NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.durationFast } }
    exit:  Transition { NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast } }
}
