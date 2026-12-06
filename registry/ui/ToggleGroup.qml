import QtQuick
import QtQuick.Templates as T

// A row of Toggles. Exclusive (one at a time, like alignment) by default;
// set exclusive: false for independent ones (like bold / italic).
//   ToggleGroup {
//       Toggle { text: "Left"; checked: true }
//       Toggle { text: "Center" }
//       Toggle { text: "Right" }
//   }
Row {
    id: group

    property bool exclusive: true
    readonly property alias checkedButton: buttons.checkedButton

    spacing: 4

    T.ButtonGroup {
        id: buttons
        exclusive: group.exclusive
        buttons: group.children
    }
}
