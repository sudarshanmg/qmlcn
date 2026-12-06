import QtQuick
import QtQuick.Layouts

// A 1px rule. Fills the width of a ColumnLayout, or the height of a RowLayout
// with `vertical: true`.
Rectangle {
    property bool vertical: false

    implicitWidth: vertical ? 1 : 0
    implicitHeight: vertical ? 0 : 1
    Layout.fillWidth: !vertical
    Layout.fillHeight: vertical
    color: Theme.border
    Accessible.role: Accessible.Separator
}
