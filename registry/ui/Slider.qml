import QtQuick
import QtQuick.Templates as T

// Slider { from: 0; to: 100; value: 40; onMoved: ... }
T.Slider {
    id: control

    implicitWidth: 200
    implicitHeight: Math.max(Theme.indicatorSize + 4, Theme.minTarget)
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    background: Rectangle {
        x: control.leftPadding
        y: (control.height - height) / 2
        width: control.availableWidth
        height: Math.max(4, Math.round(Theme.indicatorSize * 0.375))
        radius: Theme.radiusFull
        color: Theme.muted

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            radius: parent.radius
            color: Theme.primary
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: (control.height - height) / 2
        width: Theme.indicatorSize; height: Theme.indicatorSize
        radius: Theme.radiusFull
        color: Theme.background
        border.width: 1
        border.color: Theme.primary

        // shadcn's hover ring on the thumb doubles as the focus ring.
        FocusRing {
            shown: control.hovered || control.pressed || control.visualFocus
            controlRadius: parent.radius
        }
    }
}
