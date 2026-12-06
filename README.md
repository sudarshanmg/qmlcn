# qmlcn

shadcn/ui-style components for [Quickshell](https://quickshell.org) and QML.

Not a library you depend on. `qmlcn add button` copies `Button.qml` into your
config, and from then on it's your code: change the padding, add a variant,
delete what you don't use. Every component reads its colors, radius and fonts
from one `Theme` singleton that uses shadcn's token names, so **any shadcn
theme works**, including ones exported from theme generators as `globals.css`.

## Use

```sh
git clone <this repo> ~/src/qmlcn
cd ~/.config/quickshell
~/src/qmlcn/bin/qmlcn init                      # ui/Theme.qml, ui/theme.json, ui/qmldir
~/src/qmlcn/bin/qmlcn add button card switch    # dependencies come along
```

```qml
import "ui"

Card {
    title: "Wi-Fi"
    description: "Connect to a network."
    Switch { text: "Enabled"; checked: true }
    footer: [ Button { text: "Settings"; variant: "outline" } ]
}
```

See every component running: `examples/gallery/run.sh`.

## Components

| Name | |
|---|---|
| `badge` | default, secondary, outline, destructive |
| `button` | default, secondary, outline, ghost, destructive, link; sizes sm, default, lg, icon |
| `card` | title, description, content, footer |
| `checkbox` | checked, unchecked, partial |
| `dialog` | modal with title, description and action buttons |
| `input` | text field with placeholder and `invalid` state |
| `label` | themed text, normal or `muted` |
| `progress` | determinate or `indeterminate` |
| `select` | dropdown (a ComboBox, so `model`, `textRole`, `currentIndex` work as usual) |
| `separator` | horizontal or vertical rule |
| `slider` | |
| `switch` | |
| `tabs` | `Tabs` + `TabsTrigger`; pair with a `StackLayout` |
| `tooltip` | |

`qmlcn list` prints the same, with dependencies. Behavior (keyboard, focus,
accessibility, popups) comes from Qt Quick Templates, the way shadcn builds on
Radix; qmlcn only supplies the look.

## Themes

`ui/theme.json` holds both schemes plus radius and fonts. Edit it and the UI
updates live.

```sh
qmlcn theme editorial-mono        # a bundled theme (see themes/)
qmlcn theme ./globals.css         # import a shadcn theme: oklch, hsl, hex all work
```

Switch at runtime with `Theme.mode = "light"` or `Theme.toggleMode()`, or
assign a whole theme object to `Theme.source`. Tokens: `Theme.background`,
`foreground`, `card`, `popover`, `primary`, `secondary`, `muted`, `accent`,
`destructive` (each with a `…Foreground`), `border`, `input`, `ring`;
`radiusSm/Md/Lg/Xl`; `fontSans`, `fontMono`; `textXs`…`text2xl`;
`space(n)` (4px grid); `duration*`, and `reduceMotion` to turn animation off.

## Adding a component

Put the file in `registry/ui/` and an entry in `registry/registry.json`
(`files`, `dependencies`, `description`), then add it to the gallery.
