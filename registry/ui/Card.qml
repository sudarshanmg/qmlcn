import QtQuick
import QtQuick.Layouts

// Card {
//     title: "Notifications"; description: "Choose what reaches you."
//     Switch { text: "Do not disturb" }          // content
//     footer: [ Button { text: "Save" } ]        // optional, right-aligned
// }
Rectangle {
    id: card

    property string title: ""
    property string description: ""
    property int padding: 20
    default property alias content: body.data
    property alias footer: footerRow.data

    implicitWidth: column.implicitWidth + padding * 2
    implicitHeight: column.implicitHeight + padding * 2
    radius: Theme.radiusXl
    color: Theme.card
    border.width: 1
    border.color: Theme.border

    ColumnLayout {
        id: column
        anchors.fill: parent
        anchors.margins: card.padding
        spacing: 16

        ColumnLayout {
            visible: card.title !== "" || card.description !== ""
            spacing: 4
            Layout.fillWidth: true
            Text {
                visible: card.title !== ""
                text: card.title
                font.family: Theme.fontSans
                font.pixelSize: Theme.textBase
                font.weight: Font.DemiBold
                color: Theme.cardForeground
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
            Text {
                visible: card.description !== ""
                text: card.description
                font.family: Theme.fontSans
                font.pixelSize: Theme.textSm
                color: Theme.mutedForeground
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
        }

        ColumnLayout {
            id: body
            spacing: 12
            Layout.fillWidth: true
        }

        // Packs header and content to the top when the card is stretched,
        // and keeps the footer on the bottom edge.
        Item { Layout.fillHeight: true; Layout.topMargin: -column.spacing }

        RowLayout {
            id: footerRow
            visible: children.length > 0
            spacing: 8
            Layout.alignment: Qt.AlignRight
        }
    }
}
