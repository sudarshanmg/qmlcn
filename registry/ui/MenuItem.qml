import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T

// One row of a Menu.
//   MenuItem { text: "Copy"; shortcut: "Ctrl+C"; onTriggered: ... }
//   MenuItem { text: "Show hidden"; checkable: true }   // ticked on the right
//   MenuItem { text: "Delete"; destructive: true }
// The row under the pointer or keyboard gets a soft highlight; destructive
// rows tint red. Overridable: radius, highlightColor,
// highlightedTextColor, foregroundColor.
T.MenuItem {
    id: control

    property bool destructive: false
    // Shown on the right as a hint; it doesn't bind a key.
    property string shortcut: ""

    property real  radius: Theme.radiusSm
    property color highlightColor: destructive ? Theme.tint(Theme.destructive) : Theme.accent
    property color highlightedTextColor: destructive ? Theme.destructive : Theme.accentForeground
    property color foregroundColor: destructive ? Theme.destructive : Theme.popoverForeground

    readonly property color _ink: highlighted ? highlightedTextColor : foregroundColor

    implicitWidth: Math.max(implicitBackgroundWidth, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(Theme.rowHeight, implicitContentHeight + topPadding + bottomPadding)
    verticalPadding: 4
    leftPadding: 8
    rightPadding: subMenu || checkable ? 28 : 8
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    contentItem: RowLayout {
        spacing: 24
        Text {
            text: control.text
            font.family: Theme.fontSans
            font.pixelSize: Theme.textSm
            color: control._ink
            elide: Text.ElideRight
            Layout.fillWidth: true
        }
        Text {
            visible: control.shortcut !== ""
            text: control.shortcut
            font.family: Theme.fontSans
            font.pixelSize: Theme.textXs
            color: Theme.mutedForeground
        }
    }

    indicator: Check {
        x: control.width - width - 10
        anchors.verticalCenter: parent.verticalCenter
        visible: control.checked
        color: control._ink
    }

    arrow: Text {
        x: control.width - width - 10
        anchors.verticalCenter: parent.verticalCenter
        visible: control.subMenu
        text: "›"
        font.pixelSize: Theme.textBase
        color: control._ink
    }

    background: Rectangle {
        implicitWidth: 160
        radius: control.radius
        color: control.highlighted ? control.highlightColor : "transparent"
    }
}
