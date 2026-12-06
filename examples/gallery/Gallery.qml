// Every qmlcn component on one page. Plain Qt Quick, so it runs anywhere:
//   ./run.sh          in the qml runtime (any Qt 6 app looks like this)
//   ./run.sh shell    in Quickshell
import QtQuick
import QtQuick.Layouts
import "ui"
import "themes.mjs" as Themes

Item {
    id: gallery

    implicitWidth: 1040
    implicitHeight: 720

    Rectangle {
        anchors.fill: parent
        color: Theme.background
        Behavior on color { ColorAnimation { duration: Theme.duration } }
    }

    Flickable {
        anchors.fill: parent
        contentHeight: page.implicitHeight + 64
        boundsBehavior: Flickable.StopAtBounds

        ColumnLayout {
            id: page
            x: 32; y: 32
            width: gallery.width - 64
            spacing: 24

            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                ColumnLayout {
                    spacing: 2
                    Layout.fillWidth: true
                    Label { text: "qmlcn"; size: Theme.text2xl; font.weight: Font.Bold }
                    Label {
                        text: "shadcn-style components for Qt Quick desktop apps. Copy them in, then they're yours."
                        muted: true
                        Layout.fillWidth: true
                    }
                }
                Select {
                    model: ["Neutral", "Editorial Mono", "Glass"]
                    implicitWidth: 160
                    onActivated: i => Theme.source = [Themes.neutral, Themes.editorialMono, Themes.glass][i]
                }
                Select {
                    model: ["compact", "default", "touch"]
                    currentIndex: model.indexOf(Theme.density)
                    implicitWidth: 140
                    onActivated: i => Theme.density = model[i]
                }
                Switch {
                    text: "Dark"
                    checked: Theme.dark
                    onToggled: Theme.mode = checked ? "dark" : "light"
                }
            }

            GridLayout {
                Layout.fillWidth: true
                columns: gallery.width > 1000 ? 3 : gallery.width > 620 ? 2 : 1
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
                    title: "Scroll area"
                    description: "Thin scrollbars that show while you scroll."
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    ScrollArea {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 80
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

                Card {
                    title: "Your own look"
                    description: "Every component takes per-instance overrides."
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    Layout.columnSpan: parent.columns > 2 ? 3 : parent.columns
                    Flow {
                        spacing: 10
                        Layout.fillWidth: true
                        Button { text: "Pill"; radius: height / 2 }
                        Button { text: "Sharp"; variant: "outline"; radius: 0; borderWidth: 2 }
                        Button { text: "Catppuccin"; backgroundColor: "#cba6f7"; foregroundColor: "#1e1e2e"; hoverColor: "#b4befe" }
                        Button { text: "Gruvbox"; backgroundColor: "#fe8019"; foregroundColor: "#282828"; radius: 2 }
                        Switch { text: "Nord"; checked: true; checkedColor: "#88c0d0"; checkedKnobColor: "#2e3440" }
                        Checkbox { text: "Rosé"; checked: true; checkedColor: "#eb6f92"; radius: 9 }
                        Badge { text: "Tokyo"; color: "#7aa2f7"; foregroundColor: "#1a1b26"; radius: 99 }
                        Avatar { size: 36; radius: 10; fallback: "SQ"; borderWidth: 2; borderColor: "#a6e3a1" }
                    }
                    Slider { from: 0; to: 100; value: 40; Layout.fillWidth: true
                             fillColor: "#f9e2af"; trackHeight: 10; handleSize: 22; handleRadius: 6; handleBorderColor: "#f9e2af" }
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
                    title: "People"
                    description: "Initials until the picture loads."
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    Row {
                        spacing: 8
                        Avatar { size: 40; source: Qt.resolvedUrl("avatar.png"); fallback: "QC" }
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
