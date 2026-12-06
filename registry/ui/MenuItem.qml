import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T

// One row of a Menu.
//   MenuItem { text: "Copy"; shortcut: "Ctrl+C"; onTriggered: ... }
//   MenuItem { text: "Show hidden"; checkable: true }   // gets a check mark
//   MenuItem { text: "Delete"; destructive: true }
// The row under the pointer or keyboard highlights in the accent color, as
// desktop menus do. Overridable: radius, highlightColor,
// highlightedTextColor, foregroundColor.
T.MenuItem {
    id: control

    property bool destructive: false
    // Shown on the right as a hint; it doesn't bind a key.
    property string shortcut: ""

    property real  radius: Theme.radiusSm
    property color highlightColor: destructive ? Theme.destructive : Theme.primary
    property color highlightedTextColor: destructive ? Theme.destructiveForeground : Theme.primaryForeground
    property color foregroundColor: destructive ? Theme.destructive : Theme.popoverForeground

    readonly property color _ink: highlighted ? highlightedTextColor : foregroundColor

    implicitWidth: Math.max(implicitBackgroundWidth, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Theme.rowHeight
    leftPadding: checkable ? 28 : 8
    rightPadding: subMenu ? 24 : 8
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
            color: control.highlighted ? Theme.alpha(control.highlightedTextColor, 0.8) : Theme.mutedForeground
        }
    }

    indicator: Text {
        x: 10
        anchors.verticalCenter: parent.verticalCenter
        visible: control.checked
        text: "✓"
        font.pixelSize: Theme.textSm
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
