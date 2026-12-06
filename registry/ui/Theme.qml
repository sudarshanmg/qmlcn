pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

// Design tokens for every qmlcn component.
//
// The values come from theme.json beside this file, using shadcn's token
// names, so a theme made for shadcn/ui (or imported from a globals.css with
// `qmlcn theme`) works unchanged. Edit theme.json and every component updates
// live; edit this file to add tokens of your own. You own it.
Singleton {
    id: root

    // "dark" or "light". Starts from theme.json; set it at runtime to switch.
    property string mode: "dark"
    readonly property bool dark: mode !== "light"
    function toggleMode() { mode = dark ? "light" : "dark" }

    // Collapses every duration to 0 for people who want no animation.
    property bool reduceMotion: false

    // The parsed theme. Loaded from theme.json; assign another theme object
    // (same shape) to swap themes at runtime.
    property var source: ({})

    FileView {
        path: Qt.resolvedUrl("theme.json").toString()
        blockLoading: true
        watchChanges: true
        onFileChanged: reload()
        onLoaded: {
            try {
                root.source = JSON.parse(text())
                if (root.source.mode) root.mode = root.source.mode
            } catch (e) {
                console.warn("qmlcn: theme.json is not valid JSON: " + e)
            }
        }
    }

    // Used for any token theme.json leaves out (shadcn "neutral").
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

    // theme.json writes colors the CSS way (#rrggbbaa); QML reads #aarrggbb.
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

    // ── Type ────────────────────────────────────────────────────
    readonly property string fontSans: (source.font && source.font.sans) || "Inter"
    readonly property string fontMono: (source.font && source.font.mono) || "JetBrains Mono"
    readonly property int textXs:   12
    readonly property int textSm:   14
    readonly property int textBase: 16
    readonly property int textLg:   18
    readonly property int textXl:   20
    readonly property int text2xl:  24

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
