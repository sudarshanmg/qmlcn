import QtQuick
import QtQuick.Effects

// A round picture, with initials until it loads (or if it can't).
//   Avatar { source: "file:///home/me/.face"; fallback: "SM"; size: 40 }
// On Qt's software renderer (no shaders) the picture is shown square.
Item {
    id: avatar

    // A real url property (not an alias) so a relative path resolves
    // against the file that sets it.
    property url source
    property string fallback: ""
    property real size: 32
    readonly property bool loaded: image.status === Image.Ready
    readonly property bool _shaders: GraphicsInfo.api !== GraphicsInfo.Software

    implicitWidth: size
    implicitHeight: size
    Accessible.role: Accessible.Graphic
    Accessible.name: fallback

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
        source: avatar.source
        sourceSize: Qt.size(avatar.size * 2, avatar.size * 2)
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        // Drawn directly only without shaders; otherwise the mask below draws it.
        visible: avatar.loaded && !avatar._shaders
    }

    Loader {
        anchors.fill: parent
        active: avatar._shaders && avatar.loaded
        sourceComponent: Item {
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
                maskEnabled: true
                maskSource: mask
                maskThresholdMin: 0.5
                maskSpreadAtMin: 1
            }
        }
    }
}
