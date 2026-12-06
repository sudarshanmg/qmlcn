import QtQuick
import QtQuick.Templates as T

// Progress { value: 0.6 }   (from 0 to 1 by default; `indeterminate` for busy)
// Overridable: trackColor, fillColor, radius; set implicitHeight for thickness.
T.ProgressBar {
    id: control

    property color trackColor: Theme.alpha(Theme.primary, 0.2)
    property color fillColor: Theme.primary
    property real  radius: Theme.radiusFull

    implicitWidth: 200
    implicitHeight: 8

    background: Rectangle {
        radius: Math.min(control.radius, height / 2)
        color: control.trackColor
    }

    contentItem: Item {
        clip: true
        Rectangle {
            id: bar
            height: parent.height
            radius: Math.min(control.radius, height / 2)
            color: control.fillColor
            width: control.indeterminate ? parent.width * 0.35 : control.visualPosition * parent.width
            Behavior on width { enabled: !control.indeterminate; NumberAnimation { duration: Theme.duration; easing.type: Theme.easing } }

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
