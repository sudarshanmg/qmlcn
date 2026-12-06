# qmlcn

**shadcn/ui for Qt Quick.** Themeable QML components for desktop apps on
Linux, Windows and macOS, touch panels, and [Quickshell](https://quickshell.org)
shells. You copy them into your project and own them.

![The qmlcn gallery](docs/gallery.png)

qmlcn is not a library you depend on. `qmlcn add button` copies `Button.qml`
into your project, and from then on it's your code: change the padding, add a
variant, delete what you don't use. There's nothing to update and no upstream
to fight.

- **Any shadcn theme works.** Components use shadcn's token names
  (`background`, `primary`, `mutedForeground`, `ring`, `radius`…), so you can
  paste a `globals.css` from any shadcn theme generator and get the same look.
- **Real behavior, not just looks.** Keyboard, focus, popups and accessibility
  come from Qt Quick Templates, the way shadcn builds on Radix. qmlcn only
  supplies the styling.
- **Built for desktop, not the web.** Text follows the system UI font and the
  user's text-size setting. A `density` setting (compact, default, touch)
  resizes every control, from dense pro tools to 44px touch targets on
  hardware panels.
- **Runs anywhere Qt Quick does.** Plain Qt Quick with no extra modules:
  the `qml` runtime, your own Qt app, Quickshell, and Qt's software renderer
  for machines without a GPU.
- **Light and dark at runtime.** Switch modes, densities or whole themes
  while the app runs.
- **No dependencies.** The CLI is a single Python script that uses only the
  standard library.

## Quick start

You need Qt 6.6 or newer and Python 3. The CLI is one file. On its own it
fetches components from this repo, so there's nothing to clone:

```sh
curl -fsSL https://raw.githubusercontent.com/sudarshanmg/qmlcn/main/bin/qmlcn \
  -o ~/.local/bin/qmlcn && chmod +x ~/.local/bin/qmlcn

cd my-app                      # or ~/.config/quickshell
qmlcn init                     # ui/Theme.qml, ui/theme.mjs, ui/qmldir
qmlcn add button card switch   # dependencies come along
```

Then use the components in your QML:

```qml
import "ui"

Card {
    title: "Wi-Fi"
    description: "Connect to a network."
    Switch { text: "Enabled"; checked: true }
    footer: [ Button { text: "Settings"; variant: "outline" } ]
}
```

To see every component running at once, clone the repo and run the gallery:

```sh
git clone https://github.com/sudarshanmg/qmlcn
qmlcn/examples/gallery/run.sh         # as a plain Qt Quick app
qmlcn/examples/gallery/run.sh shell   # in Quickshell
```

The `ui/` folder is a normal QML directory import, so it works with the `qml`
runtime, `QQmlApplicationEngine` loading from disk, and Quickshell. Wiring it
into a CMake `qt_add_qml_module` build isn't documented yet.

## CLI

```text
qmlcn init [--dir ui] [--theme neutral]   set up Theme.qml, theme.mjs and qmldir
qmlcn add button card ...  | --all        copy components and what they need
qmlcn list                                show the components
qmlcn theme <name | file.json | globals.css>
                                          switch theme, or import a shadcn one
```

`add` never replaces a file you already have unless you pass `--overwrite`,
so your edits are safe. The `qmldir` file is only ever added to: your own
entries are kept.

Run from a clone, the CLI uses that clone's files instead of GitHub. To use a
fork or a local folder, set `QMLCN_REGISTRY` to a URL or path.

## Components

| Name | What you get |
|---|---|
| `avatar` | round picture with an initials `fallback` until it loads |
| `badge` | default, secondary, outline, destructive |
| `button` | default, secondary, outline, ghost, destructive, link; sizes sm, default, lg, icon |
| `card` | title, description, content, footer |
| `checkbox` | checked, unchecked, partial |
| `dialog` | modal with title, description and action buttons |
| `input` | text field with placeholder and an `invalid` state |
| `kbd` | a keyboard key, for shortcut hints |
| `label` | themed text, normal or `muted` |
| `menu` | `Menu`, `MenuItem` (shortcut hint, checkable, destructive, submenus), `MenuSeparator`; `open()` or `popup()` at the pointer |
| `popover` | floating panel under its parent |
| `progress` | determinate or `indeterminate` |
| `scroll-area` | scroll view with thin scrollbars that show while in use |
| `select` | dropdown (a ComboBox, so `model`, `textRole` and `currentIndex` work as usual) |
| `separator` | horizontal or vertical rule |
| `slider` | range slider |
| `switch` | on/off toggle |
| `tabs` | `Tabs` + `TabsTrigger`; pair with a `StackLayout` |
| `toggle` | two-state button, default or outline |
| `toggle-group` | row of toggles, `exclusive` or independent |
| `tooltip` | hover hint |

`qmlcn list` prints the same list, with dependencies.

## Theming

Your theme lives in `ui/theme.mjs`: both color schemes, plus radius, fonts,
`mode` and `density`. It's a JSON object in a JavaScript module, so any Qt
Quick app can import it. Leave `font` out to use the system UI font.

```sh
qmlcn theme editorial-mono   # a bundled theme (neutral, editorial-mono)
qmlcn theme ./globals.css    # import a shadcn theme: oklch, hsl and hex all work
```

From QML:

```qml
Theme.mode = "light"          // or "dark"
Theme.toggleMode()
Theme.density = "touch"       // "compact", "default" or "touch"
Theme.source = myThemeObject  // swap the whole theme at runtime
Theme.reduceMotion = true     // turn animation off
```

Every component reads these tokens from the `Theme` singleton, and so can your
own QML:

- **Colors:** `background`, `foreground`, `card`, `popover`, `primary`,
  `secondary`, `muted`, `accent`, `destructive` (each with a matching
  `…Foreground`), `border`, `input`, `ring`
- **Radius:** `radiusSm`, `radiusMd`, `radiusLg`, `radiusXl`
- **Type:** `fontSans`, `fontMono`, `textXs` … `text2xl` (scaled from the
  system UI font; `textSm` is the body size)
- **Density:** `controlHeight` (`Sm`, `Lg`), `rowHeight`, `controlPadding`,
  `indicatorSize`, `minTarget` (smallest hit area; 44 on touch)
- **Spacing and motion:** `space(n)` (a 4px grid), `duration*`

Tokens missing from a theme fall back to shadcn's neutral values.

## Contributing a component

1. Add the file to `registry/ui/`. Base it on a `QtQuick.Templates` control and
   read every color and size from `Theme`, including the density tokens, so it
   works compact, default and touch. Don't make anything depend on hover, and
   give non-control items an `Accessible.role`.
2. Add an entry to `registry/registry.json` with its `files`, `dependencies`
   and `description`.
3. Show it in `examples/gallery/Gallery.qml`. Then run `examples/gallery/run.sh`,
   `run.sh shell` and `QT_QUICK_BACKEND=software run.sh`, and check that each
   starts with no warnings.

Templates give controls no size of their own, so every component must set
`implicitWidth` and `implicitHeight`.

## License

[MIT](LICENSE)
