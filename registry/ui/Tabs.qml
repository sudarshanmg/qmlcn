import QtQuick
import QtQuick.Templates as T

// Tabs {
//     id: tabs
//     TabsTrigger { text: "Account" }
//     TabsTrigger { text: "Password" }
// }
// StackLayout { currentIndex: tabs.currentIndex; ... }
// A row of tabs over a baseline; the current tab is marked with an accent bar.
// Overridable: backgroundColor, lineColor (the baseline), lineWidth.
T.TabBar {
    id: control

    property color backgroundColor: "transparent"
    property color lineColor: Theme.border
    property real  lineWidth: Theme.borderWidth

    implicitWidth: contentWidth + leftPadding + rightPadding
    implicitHeight: contentHeight + topPadding + bottomPadding
    padding: 0
    spacing: 2

    contentItem: ListView {
        model: control.contentModel
        currentIndex: control.currentIndex
        orientation: ListView.Horizontal
        spacing: control.spacing
        interactive: false
        boundsBehavior: Flickable.StopAtBounds
    }

    background: Rectangle {
        color: control.backgroundColor
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: control.lineWidth
            color: control.lineColor
        }
    }
}
