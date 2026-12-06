import QtQuick

// The face of buttons and selects: a fill with a hairline border, a 1px
// highlight along the top edge, and a hairline shadow underneath. `sheen`
// adds a light-from-above gradient (accent buttons use it). Theme.bevel
// scales all of it; 0 is flat.
//   background: Face { color: ...; radius: ...; pressed: control.down }
Item {
    id: face

    property color color: Theme.secondary
    property real  radius: Theme.radiusMd
    property color borderColor: Theme.input
    property real  borderWidth: Theme.borderWidth
    property bool  raised: true
    property bool  pressed: false
    property real  sheen: 0

    readonly property real _depth: raised && !pressed ? Theme.bevel : 0

    // Hairline shadow under the bottom edge.
    Rectangle {
        anchors.fill: parent
        anchors.topMargin: 1
        anchors.bottomMargin: -1
        radius: face.radius
        visible: face._depth > 0
        color: Theme.alpha("#000000", (Theme.dark ? 0.4 : 0.07) * face._depth)
    }

    Rectangle {
        anchors.fill: parent
        radius: face.radius
        border.width: face.borderWidth
        border.color: face.borderColor
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.tint(face.color, Qt.rgba(1, 1, 1, face.sheen * face._depth)) }
            GradientStop { position: 1; color: face.color }
        }
    }

    // Light catching the top edge.
    Rectangle {
        x: face.radius
        y: face.borderWidth
        width: parent.width - face.radius * 2
        height: 1
        visible: face._depth > 0
        color: Theme.alpha("#ffffff", Math.min(1, (face.sheen * 1.6 + (Theme.dark ? 0.05 : 0)) * face._depth))
    }
}
