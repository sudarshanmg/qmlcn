import QtQuick
import QtQuick.Templates as T

// Tabs {
//     id: tabs
//     TabsTrigger { text: "Account" }
//     TabsTrigger { text: "Password" }
// }
// StackLayout { currentIndex: tabs.currentIndex; ... }
// Overridable: radius, backgroundColor (the track).
T.TabBar {
    id: control

    property real  radius: Theme.radiusLg
    property color backgroundColor: Theme.muted

    implicitWidth: contentWidth + leftPadding + rightPadding
    implicitHeight: Theme.controlHeight
    padding: 3
    spacing: 0

    contentItem: ListView {
        model: control.contentModel
        currentIndex: control.currentIndex
        orientation: ListView.Horizontal
        spacing: control.spacing
        interactive: false
        boundsBehavior: Flickable.StopAtBounds
    }

    background: Rectangle {
        radius: control.radius
        color: control.backgroundColor
    }
}
