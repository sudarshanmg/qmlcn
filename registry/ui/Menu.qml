import QtQuick
import QtQuick.Templates as T

// A dropdown or context menu. open() shows it where you put it (x, y);
// popup() shows it at the pointer, for right-click menus.
//   Menu {
//       id: menu
//       MenuItem { text: "Copy"; shortcut: "Ctrl+C"; onTriggered: ... }
//       MenuSeparator {}
//       MenuItem { text: "Delete"; destructive: true }
//   }
// Overridable: radius, backgroundColor, borderColor, borderWidth, shadow.
T.Menu {
    id: control

    property real  radius: Theme.radiusMd
    property color backgroundColor: Theme.surface(Theme.popover)
    property color borderColor: Theme.border
    property real  borderWidth: Theme.borderWidth
    property bool  shadow: Theme.shadowEnabled

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    padding: 4
    margins: 8
    overlap: 4

    delegate: MenuItem {}

    contentItem: ListView {
        implicitHeight: contentHeight
        model: control.contentModel
        interactive: Window.window ? contentHeight + control.topPadding + control.bottomPadding > Window.window.height : false
        clip: true
        currentIndex: control.currentIndex
        boundsBehavior: Flickable.StopAtBounds
    }

    background: Rectangle {
        implicitWidth: 192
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
