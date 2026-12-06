import QtQuick
import QtQuick.Templates as T

// Switch { text: "Wi-Fi"; checked: true; onToggled: ... }
T.Switch {
    id: control

    implicitWidth: implicitIndicatorWidth + (text ? spacing + implicitContentWidth : 0)
    implicitHeight: Math.max(implicitIndicatorHeight, implicitContentHeight, Theme.minTarget)
    spacing: 8
    opacity: enabled ? 1 : 0.5
    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: Theme.indicatorSize * 2
        implicitHeight: Theme.indicatorSize + 2
        x: control.leftPadding
        y: (control.height - height) / 2
        radius: Theme.radiusFull
        color: control.checked ? Theme.primary
             : Theme.dark ? Theme.alpha(Theme.input, 0.8) : Theme.input
        Behavior on color { ColorAnimation { duration: Theme.duration } }

        Rectangle {
            width: parent.height - 4; height: width
            radius: Theme.radiusFull
            y: 2
            x: control.checked ? parent.width - width - 2 : 2
            color: Theme.dark ? (control.checked ? Theme.primaryForeground : Theme.foreground)
                              : Theme.background
            Behavior on x { NumberAnimation { duration: Theme.duration; easing.type: Easing.OutCubic } }
        }

        FocusRing { shown: control.visualFocus; controlRadius: parent.height / 2 }
    }

    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        font.family: Theme.fontSans
        font.pixelSize: Theme.textSm
        font.weight: Font.Medium
        color: Theme.foreground
        verticalAlignment: Text.AlignVCenter
    }
}
