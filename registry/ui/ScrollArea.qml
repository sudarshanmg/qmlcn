import QtQuick
import QtQuick.Templates as T

// Scrolls whatever it holds, with thin scrollbars that show while in use.
// Give it a size; it is as big as its content otherwise.
// Overridable: barColor, barWidth.
//   ScrollArea {
//       height: 200
//       Column { Repeater { model: 50; Label { text: "Row " + index } } }
//   }
T.ScrollView {
    id: control

    property color barColor: Theme.mutedForeground
    property real  barWidth: 6

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding)

    T.ScrollBar.vertical: Bar {
        parent: control
        x: control.mirrored ? 0 : control.width - width
        y: control.topPadding
        height: control.availableHeight
        active: control.T.ScrollBar.horizontal.active
        thickness: control.barWidth
        tint: control.barColor
    }

    T.ScrollBar.horizontal: Bar {
        parent: control
        x: control.leftPadding
        y: control.height - height
        width: control.availableWidth
        active: control.T.ScrollBar.vertical.active
        thickness: control.barWidth
        tint: control.barColor
    }

    component Bar: T.ScrollBar {
        id: bar

        // Inline components can't see the outer ids, so the look comes in here.
        property real thickness: 6
        property color tint: Theme.mutedForeground

        implicitWidth: thickness + 4
        implicitHeight: thickness + 4
        padding: 2
        hoverEnabled: true
        minimumSize: orientation === Qt.Horizontal ? height / width : width / height
        visible: policy !== T.ScrollBar.AlwaysOff && size < 1

        contentItem: Rectangle {
            implicitWidth: bar.thickness
            implicitHeight: bar.thickness
            radius: Theme.radiusFull
            color: Theme.alpha(bar.tint, bar.pressed ? 0.7 : 0.4)
            opacity: bar.policy === T.ScrollBar.AlwaysOn || bar.active ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Theme.duration } }
        }
    }
}
