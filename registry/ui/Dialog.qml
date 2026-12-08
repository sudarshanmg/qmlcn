pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T

// A modal over the window it lives in. Call open() / close().
//   Dialog {
//       id: confirm
//       title: "Log out?"; description: "Unsaved work in open apps is lost."
//       actions: [
//           Button { text: "Cancel"; onClicked: confirm.reject() },
//           Button { text: "Log out"; variant: Button.Destructive; onClicked: confirm.accept() }
//       ]
//   }
// Overridable: radius, backgroundColor, borderColor, borderWidth,
// titleColor, descriptionColor, overlayColor, shadow.
T.Dialog {
    id: control

    property string description: ""
    property alias actions: actionRow.data
    property real  radius: Theme.radiusLg
    property color backgroundColor: Theme.background
    property color borderColor: Theme.border
    property real  borderWidth: Theme.borderWidth
    property color titleColor: Theme.foreground
    property color descriptionColor: Theme.mutedForeground
    property color overlayColor: Theme.alpha("black", 0.5)
    property bool  shadow: Theme.shadowEnabled

    parent: T.Overlay.overlay
    anchors.centerIn: parent
    width: Math.min(420, parent ? parent.width - 32 : 420)
    // Templates leave sizing to the style; this is ours.
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    modal: true
    focus: true
    padding: 24
    topPadding: 24
    closePolicy: T.Popup.CloseOnEscape | T.Popup.CloseOnPressOutside

    header: null
    contentItem: ColumnLayout {
        spacing: 8
        Text {
            visible: control.title !== ""
            text: control.title
            font.family: Theme.fontSans
            font.pixelSize: Theme.textLg
            font.weight: Font.DemiBold
            color: control.titleColor
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }
        Text {
            visible: control.description !== ""
            text: control.description
            font.family: Theme.fontSans
            font.pixelSize: Theme.textSm
            color: control.descriptionColor
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }
        RowLayout {
            id: actionRow
            visible: children.length > 0
            spacing: 8
            Layout.topMargin: 16
            Layout.alignment: Qt.AlignRight
        }
    }

    background: Rectangle {
        radius: control.radius
        color: control.backgroundColor
        border.width: control.borderWidth
        border.color: control.borderColor
        layer.enabled: control.shadow && GraphicsInfo.api !== GraphicsInfo.Software
        layer.effect: Elevation {}
    }

    T.Overlay.modal: Rectangle {
        color: control.overlayColor
        Behavior on opacity { NumberAnimation { duration: Theme.duration } }
    }

    enter: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 0; to: 1; duration: Theme.duration }
            NumberAnimation { property: "scale"; from: 0.95; to: 1; duration: Theme.duration; easing.type: Easing.OutCubic }
        }
    }
    exit: Transition {
        ParallelAnimation {
            NumberAnimation { property: "opacity"; from: 1; to: 0; duration: Theme.durationFast }
            NumberAnimation { property: "scale"; from: 1; to: 0.95; duration: Theme.durationFast }
        }
    }
}
