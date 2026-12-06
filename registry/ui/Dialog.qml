import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T

// A modal over the window it lives in. Call open() / close().
//   Dialog {
//       id: confirm
//       title: "Log out?"; description: "Unsaved work in open apps is lost."
//       actions: [
//           Button { text: "Cancel"; variant: "outline"; onClicked: confirm.reject() },
//           Button { text: "Log out"; variant: "destructive"; onClicked: confirm.accept() }
//       ]
//   }
T.Dialog {
    id: control

    property string description: ""
    property alias actions: actionRow.data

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
            color: Theme.foreground
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }
        Text {
            visible: control.description !== ""
            text: control.description
            font.family: Theme.fontSans
            font.pixelSize: Theme.textSm
            color: Theme.mutedForeground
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
        radius: Theme.radiusLg
        color: Theme.background
        border.width: 1
        border.color: Theme.border
    }

    T.Overlay.modal: Rectangle {
        color: Theme.alpha("black", 0.5)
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
