import QtQuick
import QtQuick.Templates as T

// Tabs {
//     id: tabs
//     TabsTrigger { text: "Account" }
//     TabsTrigger { text: "Password" }
// }
// StackLayout { currentIndex: tabs.currentIndex; ... }
T.TabBar {
    id: control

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
        radius: Theme.radiusLg
        color: Theme.muted
    }
}
