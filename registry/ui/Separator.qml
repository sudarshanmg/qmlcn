import QtQuick
import QtQuick.Layouts

// A 1px rule. Fills the width of a ColumnLayout, or the height of a RowLayout
// with `vertical: true`. color overrides directly; thickness sets the weight.
Rectangle {
    property bool vertical: false
    property real thickness: Theme.borderWidth

    implicitWidth: vertical ? thickness : 0
    implicitHeight: vertical ? 0 : thickness
    Layout.fillWidth: !vertical
    Layout.fillHeight: vertical
    color: Theme.border
    Accessible.role: Accessible.Separator
}
