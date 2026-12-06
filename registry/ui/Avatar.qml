import QtQuick
import QtQuick.Effects

// A round picture, with initials until it loads (or if it can't).
//   Avatar { source: "file:///home/me/.face"; fallback: "SM"; size: 40 }
Item {
    id: avatar

    property alias source: image.source
    property string fallback: ""
    property real size: 32
    readonly property bool loaded: image.status === Image.Ready

    implicitWidth: size
    implicitHeight: size

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Theme.muted
        visible: !avatar.loaded

        Text {
            anchors.centerIn: parent
            text: avatar.fallback
            font.family: Theme.fontSans
            font.pixelSize: Math.round(avatar.size * 0.4)
            font.weight: Font.Medium
            color: Theme.mutedForeground
        }
    }

    Image {
        id: image
        anchors.fill: parent
        sourceSize: Qt.size(avatar.size * 2, avatar.size * 2)
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: false
    }

    Rectangle {
        id: mask
        anchors.fill: parent
        radius: width / 2
        layer.enabled: true
        visible: false
    }

    MultiEffect {
        anchors.fill: parent
        source: image
        visible: avatar.loaded
        maskEnabled: true
        maskSource: mask
        maskThresholdMin: 0.5
        maskSpreadAtMin: 1
    }
}
