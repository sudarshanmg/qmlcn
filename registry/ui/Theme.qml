pragma Singleton
import QtQuick
import "theme.mjs" as ThemeFile

// Design tokens for every qmlcn component. Plain Qt Quick: works in any QML
// app (qml runtime, CMake/qt_add_qml_module, Quickshell, embedded).
//
// Colors come from theme.mjs beside this file and use shadcn's token names,
// so a theme made for shadcn/ui (or imported from a globals.css with
// `qmlcn theme`) works unchanged. Sizes and type are desktop-native: text
// follows the system UI font, and `density` scales every control.
// Edit this file to add tokens of your own. You own it.
QtObject {
    id: root

    // The parsed theme (see theme.mjs). Assign another theme object of the
    // same shape to swap themes at runtime.
    property var source: ThemeFile.theme

    // "dark" or "light". Starts from the theme; set it at runtime to switch.
    property string mode: ThemeFile.theme.mode || "dark"
    readonly property bool dark: mode !== "light"
    function toggleMode() { mode = dark ? "light" : "dark" }

    // compact: dense tools and pro apps
    // default: desktop apps with mouse and keyboard
    // touch:   touchscreens and hardware panels (44px targets)
    property string density: ThemeFile.theme.density || "default"

    // Collapses every duration to 0 for people who want no animation.
    property bool reduceMotion: false

    // Used for any color the theme leaves out (shadcn "neutral").
    readonly property var _fallback: ({
        dark: {
            background: "#0a0a0a", foreground: "#fafafa",
            card: "#171717", cardForeground: "#fafafa",
            popover: "#171717", popoverForeground: "#fafafa",
            primary: "#e5e5e5", primaryForeground: "#171717",
            secondary: "#262626", secondaryForeground: "#fafafa",
            muted: "#262626", mutedForeground: "#a1a1a1",
            accent: "#262626", accentForeground: "#fafafa",
            destructive: "#ff6467", destructiveForeground: "#fafafa",
            border: "#ffffff1a", input: "#ffffff26", ring: "#737373"
        },
        light: {
            background: "#ffffff", foreground: "#0a0a0a",
            card: "#ffffff", cardForeground: "#0a0a0a",
            popover: "#ffffff", popoverForeground: "#0a0a0a",
            primary: "#171717", primaryForeground: "#fafafa",
            secondary: "#f5f5f5", secondaryForeground: "#171717",
            muted: "#f5f5f5", mutedForeground: "#737373",
            accent: "#f5f5f5", accentForeground: "#171717",
            destructive: "#e7000b", destructiveForeground: "#fafafa",
            border: "#e5e5e5", input: "#e5e5e5", ring: "#a1a1a1"
        }
    })

    readonly property var _scheme: Object.assign({}, _fallback[dark ? "dark" : "light"],
                                                  (source[dark ? "dark" : "light"]) || {})

    // Themes write colors the CSS way (#rrggbbaa); QML reads #aarrggbb.
    function _color(key) {
        const v = String(_scheme[key])
        return v.length === 9 && v[0] === "#" ? "#" + v.slice(7) + v.slice(1, 7) : v
    }

    // ── Colors ──────────────────────────────────────────────────
    readonly property color background:            _color("background")
    readonly property color foreground:            _color("foreground")
    readonly property color card:                  _color("card")
    readonly property color cardForeground:        _color("cardForeground")
    readonly property color popover:               _color("popover")
    readonly property color popoverForeground:     _color("popoverForeground")
    readonly property color primary:               _color("primary")
    readonly property color primaryForeground:     _color("primaryForeground")
    readonly property color secondary:             _color("secondary")
    readonly property color secondaryForeground:   _color("secondaryForeground")
    readonly property color muted:                 _color("muted")
    readonly property color mutedForeground:       _color("mutedForeground")
    readonly property color accent:                _color("accent")
    readonly property color accentForeground:      _color("accentForeground")
    readonly property color destructive:           _color("destructive")
    readonly property color destructiveForeground: _color("destructiveForeground")
    readonly property color border:                _color("border")
    readonly property color input:                 _color("input")
    readonly property color ring:                  _color("ring")

    // ── Radius (shadcn: --radius and its sm/md/lg/xl steps) ─────
    readonly property real radius:     source.radius !== undefined ? source.radius : 10
    readonly property real radiusSm:   Math.max(0, radius - 4)
    readonly property real radiusMd:   Math.max(0, radius - 2)
    readonly property real radiusLg:   radius
    readonly property real radiusXl:   radius + 4
    readonly property real radiusFull: 9999

    // ── Density ─────────────────────────────────────────────────
    readonly property var _densities: ({
        compact: { sm: 24, md: 28, lg: 32, row: 24, padX: 8,  indicator: 14, target: 0,  text: 1 },
        default: { sm: 28, md: 32, lg: 36, row: 28, padX: 12, indicator: 16, target: 0,  text: 1 },
        touch:   { sm: 40, md: 44, lg: 52, row: 44, padX: 16, indicator: 22, target: 44, text: 1.15 }
    })
    readonly property var _d: _densities[density] || _densities["default"]

    readonly property int controlHeightSm: _d.sm   // small buttons, chips
    readonly property int controlHeight:   _d.md   // buttons, inputs, selects
    readonly property int controlHeightLg: _d.lg
    readonly property int rowHeight:       _d.row  // menu items, list rows
    readonly property int controlPadding:  _d.padX // horizontal padding inside controls
    readonly property int indicatorSize:   _d.indicator // checkbox box, slider thumb, switch knob scale
    readonly property int minTarget:       _d.target    // smallest hit area (touch only)

    // ── Type ────────────────────────────────────────────────────
    // Sizes follow the system UI font (and so the user's text-size setting);
    // textSm is the body size controls use, the others step around it.
    readonly property font _systemFont: Qt.application.font
    readonly property real _base: (_systemFont.pixelSize > 0 ? _systemFont.pixelSize
                                                             : _systemFont.pointSize * 4 / 3) * _d.text
    readonly property string fontSans: (source.font && source.font.sans) || _systemFont.family
    readonly property string fontMono: (source.font && source.font.mono) || "monospace"
    readonly property int textXs:   Math.round(_base * 0.86)
    readonly property int textSm:   Math.round(_base)
    readonly property int textBase: Math.round(_base * 1.14)
    readonly property int textLg:   Math.round(_base * 1.29)
    readonly property int textXl:   Math.round(_base * 1.43)
    readonly property int text2xl:  Math.round(_base * 1.71)

    // ── Spacing: the Tailwind 4px grid. space(4) == 16 ──────────
    function space(n) { return n * 4 }

    // ── Motion ──────────────────────────────────────────────────
    readonly property int durationFast: reduceMotion ? 0 : 120
    readonly property int duration:     reduceMotion ? 0 : 180
    readonly property int durationSlow: reduceMotion ? 0 : 280

    // ── Helpers ─────────────────────────────────────────────────
    // A token at reduced opacity, like Tailwind's `bg-primary/90`.
    function alpha(c, a) {
        const q = Qt.color(c)
        return Qt.rgba(q.r, q.g, q.b, q.a * a)
    }
}
