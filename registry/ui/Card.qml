import QtQuick
import QtQuick.Layouts

// Card {
//     title: "Notifications"; description: "Choose what reaches you."
//     Switch { text: "Do not disturb" }          // content
//     footer: [ Button { text: "Save" } ]        // optional, right-aligned
// }
// A panel on the window background, like a group box.
// color, radius and border.* override directly. Also: titleColor,
// descriptionColor, padding, spacing, shadow (off by default; the theme's
// shadow when on).
Rectangle {
    id: card

    property string title: ""
    property string description: ""
    property int padding: 16
    property int spacing: 16
    property color titleColor: Theme.cardForeground
    property color descriptionColor: Theme.mutedForeground
    property bool shadow: false
    default property alias content: body.data
    property alias footer: footerRow.data

    implicitWidth: Math.max(column.implicitWidth, footerRow.implicitWidth) + padding * 2
    implicitHeight: column.implicitHeight + padding * 2
                    + (footerRow.visible ? footerRow.implicitHeight + column.spacing : 0)
    radius: Theme.radiusLg
    color: Theme.surface(Theme.card)
    Accessible.role: Accessible.Grouping
    Accessible.name: title
    border.width: Theme.borderWidth
    border.color: Theme.border
    layer.enabled: shadow && Theme.shadowEnabled && GraphicsInfo.api !== GraphicsInfo.Software
    layer.effect: Elevation {}

    // Light catching the top edge, in dark mode.
    Rectangle {
        x: card.radius
        y: card.border.width
        width: card.width - card.radius * 2
        height: 1
        visible: Theme.dark && Theme.bevel > 0
        color: Theme.alpha("#ffffff", 0.04 * Theme.bevel)
    }

    // Header and content keep their natural height at the top; when the card
    // is stretched (e.g. to match a taller neighbour) the footer stays on the
    // bottom edge and the extra space sits between them.
    ColumnLayout {
        id: column
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: card.padding
        spacing: card.spacing

        ColumnLayout {
            visible: card.title !== "" || card.description !== ""
            spacing: 4
            Layout.fillWidth: true
            Text {
                visible: card.title !== ""
                text: card.title
                font.family: Theme.fontSans
                font.pixelSize: Theme.textSm
                font.weight: Font.DemiBold
                font.letterSpacing: -0.1
                color: card.titleColor
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
            Text {
                visible: card.description !== ""
                text: card.description
                font.family: Theme.fontSans
                font.pixelSize: Theme.textSm
                color: card.descriptionColor
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
        }

        ColumnLayout {
            id: body
            spacing: 12
            Layout.fillWidth: true
        }
    }

    RowLayout {
        id: footerRow
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: card.padding
        visible: children.length > 0
        spacing: 8
    }
}
