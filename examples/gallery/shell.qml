// Every qmlcn component in one window, reading the registry directly.
//   examples/gallery/run.sh
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import "ui"

ShellRoot {
    // The bundled themes, so the picker can swap them live.
    readonly property var themeNames: ["Neutral", "Editorial Mono"]
    FileView {
        id: neutral
        path: Quickshell.shellPath("../../themes/neutral.json")
        blockLoading: true
        onLoaded: Theme.source = JSON.parse(text())
    }
    FileView { id: mono; path: Quickshell.shellPath("../../themes/editorial-mono.json"); blockLoading: true }
    function pickTheme(i) { Theme.source = JSON.parse([neutral, mono][i].text()) }

    FloatingWindow {
        id: win
        implicitWidth: 1040
        implicitHeight: 720
        color: Theme.background
        title: "qmlcn gallery"

        Behavior on color { ColorAnimation { duration: Theme.duration } }

        Flickable {
            anchors.fill: parent
            contentHeight: page.implicitHeight + 64
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: page
                x: 32; y: 32
                width: win.width - 64
                spacing: 24

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12
                    ColumnLayout {
                        spacing: 2
                        Layout.fillWidth: true
                        Label { text: "qmlcn"; size: Theme.text2xl; font.weight: Font.Bold }
                        Label {
                            text: "shadcn-style components for Quickshell. Copy them in, then they're yours."
                            muted: true
                            Layout.fillWidth: true
                        }
                    }
                    Select {
                        model: themeNames
                        onActivated: i => pickTheme(i)
                    }
                    Switch {
                        text: "Dark"
                        checked: Theme.dark
                        onToggled: Theme.mode = checked ? "dark" : "light"
                    }
                }

                GridLayout {
                    Layout.fillWidth: true
                    columns: win.width > 1000 ? 3 : win.width > 620 ? 2 : 1
                    columnSpacing: 16
                    rowSpacing: 16

                    Card {
                        title: "Button"
                        description: "Six variants, four sizes."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Layout.columnSpan: parent.columns > 1 ? 2 : 1
                        Flow {
                            spacing: 8
                            Layout.fillWidth: true
                            Button { text: "Default" }
                            Button { text: "Secondary"; variant: "secondary" }
                            Button { text: "Outline"; variant: "outline" }
                            Button { text: "Ghost"; variant: "ghost" }
                            Button { text: "Destructive"; variant: "destructive" }
                            Button { text: "Link"; variant: "link" }
                        }
                        Flow {
                            spacing: 8
                            Layout.fillWidth: true
                            Button { text: "Small"; size: "sm"; variant: "outline" }
                            Button { text: "Large"; size: "lg"; variant: "outline" }
                            Button { text: "+"; size: "icon"; variant: "secondary" }
                            Button { text: "Disabled"; enabled: false }
                            Button {
                                id: tipButton
                                text: "Hover me"
                                variant: "outline"
                                Tooltip { text: "Tooltips follow the theme too"; visible: tipButton.hovered }
                            }
                        }
                    }

                    Card {
                        title: "Badge"
                        description: "Status at a glance."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Flow {
                            spacing: 6
                            Layout.fillWidth: true
                            Badge { text: "Default" }
                            Badge { text: "Secondary"; variant: "secondary" }
                            Badge { text: "Outline"; variant: "outline" }
                            Badge { text: "Destructive"; variant: "destructive" }
                        }
                    }

                    Card {
                        title: "Wi-Fi"
                        description: "Switches, checkboxes and a separator."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Switch { text: "Wi-Fi"; checked: true }
                        Switch { text: "Bluetooth" }
                        Separator {}
                        Checkbox { text: "Connect automatically"; checked: true }
                        Checkbox { text: "Metered"; tristate: true; checkState: Qt.PartiallyChecked }
                        Checkbox { text: "Hidden network" }
                    }

                    Card {
                        title: "Sound"
                        description: "Slider driving a progress bar."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        RowLayout {
                            Layout.fillWidth: true
                            Label { text: "Volume"; Layout.fillWidth: true }
                            Label { text: Math.round(volume.value) + "%"; muted: true; font.family: Theme.fontMono }
                        }
                        Slider { id: volume; from: 0; to: 100; value: 64; Layout.fillWidth: true }
                        Progress { value: volume.value / 100; Layout.fillWidth: true }
                        Label { text: "Syncing"; muted: true }
                        Progress { indeterminate: true; Layout.fillWidth: true }
                    }

                    Card {
                        title: "Launcher"
                        description: "Input and Select."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Input { placeholderText: "Search apps"; Layout.fillWidth: true }
                        Input { text: "not-an-email"; invalid: true; Layout.fillWidth: true }
                        Select { model: ["Firefox", "Kitty", "Files", "Spotify"]; Layout.fillWidth: true }
                    }

                    Card {
                        title: "Tabs"
                        description: "Tabs drive a StackLayout."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Layout.columnSpan: parent.columns > 2 ? 2 : 1
                        Tabs {
                            id: tabs
                            TabsTrigger { text: "Account" }
                            TabsTrigger { text: "Password" }
                            TabsTrigger { text: "Session" }
                        }
                        StackLayout {
                            currentIndex: tabs.currentIndex
                            Layout.fillWidth: true
                            Layout.preferredHeight: 80
                            Label { text: "Name, avatar and the email notifications go to."; muted: true }
                            Label { text: "Change it here. You'll be logged out of other devices."; muted: true }
                            RowLayout {
                                spacing: 8
                                Label { text: "Signed in since 09:12"; muted: true; Layout.fillWidth: true }
                                Button { text: "Log out"; variant: "destructive"; size: "sm"; onClicked: logout.open() }
                            }
                        }
                    }

                    Card {
                        title: "Toolbar"
                        description: "Toggles, toggle groups and key hints."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Flow {
                            spacing: 12
                            Layout.fillWidth: true
                            ToggleGroup {
                                exclusive: false
                                Toggle { text: "B"; font.bold: true; checked: true }
                                Toggle { text: "I" }
                                Toggle { text: "U" }
                            }
                            ToggleGroup {
                                Toggle { text: "Left"; variant: "outline"; checked: true }
                                Toggle { text: "Center"; variant: "outline" }
                                Toggle { text: "Right"; variant: "outline" }
                            }
                        }
                        RowLayout {
                            spacing: 4
                            Label { text: "Search with"; muted: true }
                            Kbd { text: "Ctrl" }
                            Kbd { text: "K" }
                        }
                    }

                    Card {
                        title: "People"
                        description: "Avatars, with initials until the picture loads."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Row {
                            spacing: 8
                            Avatar { size: 40; source: Quickshell.iconPath("firefox", true); fallback: "FF" }
                            Avatar { size: 40; fallback: "SM" }
                            Avatar { size: 40; fallback: "AK" }
                        }
                    }

                    Card {
                        title: "Menu & popover"
                        description: "Click for a menu, or open a panel."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        Row {
                            spacing: 8
                            Button {
                                text: "Actions"
                                variant: "outline"
                                onClicked: actions.open()
                                Menu {
                                    id: actions
                                    y: parent.height + 4
                                    MenuItem { text: "New tab"; shortcut: "Ctrl+T" }
                                    MenuItem { text: "Copy link"; shortcut: "Ctrl+L" }
                                    MenuItem { text: "Show hidden"; checkable: true; checked: true }
                                    MenuSeparator {}
                                    MenuItem { text: "Close window"; destructive: true }
                                }
                            }
                            Button {
                                text: "Dimensions"
                                variant: "outline"
                                onClicked: dims.open()
                                Popover {
                                    id: dims
                                    ColumnLayout {
                                        spacing: 8
                                        Label { text: "Dimensions"; font.weight: Font.Medium }
                                        Label { text: "Set the size of the layer."; muted: true }
                                        Input { text: "100%"; Layout.preferredWidth: 220 }
                                        Input { text: "25px"; Layout.preferredWidth: 220 }
                                    }
                                }
                            }
                        }
                    }

                    Card {
                        title: "Scroll area"
                        description: "Thin scrollbars that show while you scroll."
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.minimumWidth: 0
                        ScrollArea {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 140
                            Column {
                                spacing: 8
                                Repeater {
                                    model: ["v1.2.0", "v1.1.3", "v1.1.2", "v1.1.1", "v1.1.0", "v1.0.2",
                                            "v1.0.1", "v1.0.0", "v0.9.0", "v0.8.1", "v0.8.0", "v0.7.0"]
                                    Label { required property string modelData; text: modelData; font.family: Theme.fontMono }
                                }
                            }
                        }
                    }
                }
            }
        }

        Dialog {
            id: logout
            title: "Log out?"
            description: "Apps you have open will be closed. Unsaved work is lost."
            actions: [
                Button { text: "Cancel"; variant: "outline"; onClicked: logout.reject() },
                Button { text: "Log out"; variant: "destructive"; onClicked: logout.accept() }
            ]
        }
    }
}
