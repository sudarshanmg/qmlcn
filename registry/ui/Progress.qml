import QtQuick
import QtQuick.Templates as T

// Progress { value: 0.6 }   (from 0 to 1 by default; `indeterminate` for busy)
T.ProgressBar {
    id: control

    implicitWidth: 200
    implicitHeight: 8

    background: Rectangle {
        radius: Theme.radiusFull
        color: Theme.alpha(Theme.primary, 0.2)
    }

    contentItem: Item {
        clip: true
        Rectangle {
            id: bar
            height: parent.height
            radius: Theme.radiusFull
            color: Theme.primary
            width: control.indeterminate ? parent.width * 0.35 : control.visualPosition * parent.width
            Behavior on width { enabled: !control.indeterminate; NumberAnimation { duration: Theme.duration } }

            NumberAnimation on x {
                running: control.indeterminate && control.visible && !Theme.reduceMotion
                loops: Animation.Infinite
                from: -bar.width; to: control.width
                duration: 1200
                easing.type: Easing.InOutQuad
            }
        }
    }
}
