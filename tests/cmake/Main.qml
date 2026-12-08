import QtQuick
import App.Ui

// Loads a few components through the App.Ui module and quits; a failed
// import or a missing type makes the app exit non-zero.
Window {
    width: 320; height: 120; visible: true
    color: Theme.background
    Row {
        x: 12; y: 12; spacing: 8
        Button { text: "Save"; variant: Button.Primary }
        Select { model: ["One", "Two"]; width: 120 }
        Switch { checked: true }
    }
    Timer { interval: 300; running: true; onTriggered: Qt.quit() }
}
