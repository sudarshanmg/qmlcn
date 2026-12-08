pragma Singleton
import QtQuick
import "theme.mjs" as ThemeFile

// Design tokens for every qmlcn component. Plain Qt Quick: works in any QML
// app (qml runtime, CMake/qt_add_qml_module, Quickshell, embedded).
//
// Colors come from theme.mjs beside this file. The token names (background,
// primary, mutedForeground, ring…) are the ones CSS design tokens commonly
// use, so `qmlcn theme globals.css` can import a web palette. The look is
// quiet: neutral surfaces with hairline borders, and `primary` (the accent)
// kept for what matters: default actions, checked controls, focus. Popups
// cast soft shadows, and `density` scales every control.
// Edit this file to add tokens of your own. You own it.
QtObject {
    id: root

    // The parsed theme (see theme.mjs). Assign another theme object of the
    // same shape to swap themes at runtime.
    property var source: ThemeFile.theme

    // "dark" or "light". Starts from the theme; set it at runtime to switch.
    property string mode: ThemeFile.theme.mode || "dark"
    readonly property bool dark: option("Theme", "mode", mode, ["dark", "light"]) !== "light"
    function toggleMode() { mode = dark ? "light" : "dark" }

    // compact: dense tools and pro apps
    // default: desktop apps with mouse and keyboard
    // touch:   touchscreens and hardware panels (44px targets)
    property string density: ThemeFile.theme.density || "default"

    // Collapses every duration to 0 for people who want no animation.
    property bool reduceMotion: false

    // Used for any color the theme leaves out (the bundled "neutral").
    //   background: window      card: panels      popover: menus, popups
    //   primary: the accent     secondary: button face
    //   muted: quiet fills      accent: hover fill on flat controls
    //   input: control borders  ring: focus
    readonly property var _fallback: ({
        dark: {
            background: "#0e0e10", foreground: "#ededef",
            card: "#151517", cardForeground: "#ededef",
            popover: "#1a1a1d", popoverForeground: "#ededef",
            primary: "#6366f1", primaryForeground: "#ffffff",
            secondary: "#1f1f23", secondaryForeground: "#ededef",
            muted: "#1b1b1f", mutedForeground: "#8b8b94",
            accent: "#26262b", accentForeground: "#ededef",
            destructive: "#e5484d", destructiveForeground: "#ffffff",
            border: "#ffffff10", input: "#ffffff17", ring: "#6366f1"
        },
        light: {
            background: "#fafafb", foreground: "#18181b",
            card: "#ffffff", cardForeground: "#18181b",
            popover: "#ffffff", popoverForeground: "#18181b",
            primary: "#5558e6", primaryForeground: "#ffffff",
            secondary: "#ffffff", secondaryForeground: "#18181b",
            muted: "#f2f2f4", mutedForeground: "#6f6f78",
            accent: "#f0f0f2", accentForeground: "#18181b",
            destructive: "#dc3e42", destructiveForeground: "#ffffff",
            border: "#00000012", input: "#0000001c", ring: "#5558e6"
        }
    })

    readonly property var _scheme: Object.assign({}, _fallback[dark ? "dark" : "light"],
                                                  (source[dark ? "dark" : "light"]) || {})

    // Themes write colors the CSS way (#rrggbbaa); QML reads #aarrggbb.
    function _css(v) {
        v = String(v)
        return v.length === 9 && v[0] === "#" ? "#" + v.slice(7) + v.slice(1, 7) : v
    }
    function _color(key) { return _css(_scheme[key]) }
    function _num(v, fallback) { return typeof v === "number" ? v : fallback }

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

    // ── Radius: one base value and steps around it ──────────────
    readonly property real radius:     source.radius !== undefined ? source.radius : 10
    readonly property real radiusSm:   Math.max(0, radius - 4)
    readonly property real radiusMd:   Math.max(0, radius - 2)
    readonly property real radiusLg:   radius
    readonly property real radiusXl:   radius + 4
    readonly property real radiusFull: 9999

    // ── Shape, surface and depth ────────────────────────────────
    // Optional theme keys, for rices that want a different feel without
    // touching components: "borderWidth", "focusRingWidth", "surfaceOpacity",
    // "bevel", "shadow": { enabled, blur, offsetY, opacity, color }.
    readonly property real borderWidth:    _num(source.borderWidth, 1)
    readonly property real focusRingWidth: _num(source.focusRingWidth, 3)
    // Depth of buttons and selects: the top-edge highlight, the sheen on
    // accent buttons and the hairline shadow under them. 0 is flat, 1 the
    // default, 2 stronger.
    readonly property real bevel:          _num(source.bevel, 1)
    // Below 1, cards turn translucent (pair it with compositor blur behind a
    // shell panel for glass). Popups, menus and dialogs stay opaque: nothing
    // blurs what is under them inside a window, so they would be unreadable.
    readonly property real surfaceOpacity: _num(source.surfaceOpacity, 1)
    // Menus, popovers, dialogs and tooltips cast it; cards only when asked.
    readonly property var  _shadow: Object.assign({ enabled: true, blur: 0.8, offsetY: 8,
                                                    opacity: 0.35, color: "#000000" },
                                                  source.shadow || {})
    readonly property bool  shadowEnabled: _shadow.enabled === true
    readonly property real  shadowBlur:    _shadow.blur
    readonly property real  shadowOffsetY: _shadow.offsetY
    readonly property real  shadowOpacity: _shadow.opacity
    readonly property color shadowColor:   _css(_shadow.color)

    // A surface color at the theme's surfaceOpacity.
    function surface(c) { return alpha(c, surfaceOpacity) }

    // Text fields, checkboxes and other places you type or tick: sunk a
    // shade below the window in dark mode, white in light mode.
    readonly property color field: dark ? Qt.tint(background, Qt.rgba(0, 0, 0, 0.3)) : "#ffffff"
    // The track of switches, sliders and progress bars.
    readonly property color track: alpha(foreground, dark ? 0.12 : 0.1)
    // A soft tint of a color, for selected rows, toggles and badges.
    function tint(c, k) { return alpha(c, (k === undefined ? 0.16 : k) * (dark ? 1.25 : 1)) }

    // ── Density ─────────────────────────────────────────────────
    readonly property var _densities: ({
        compact: { sm: 24, md: 28, lg: 32, row: 24, padX: 8,  indicator: 14, target: 0,  text: 1 },
        default: { sm: 28, md: 32, lg: 36, row: 28, padX: 12, indicator: 16, target: 0,  text: 1 },
        touch:   { sm: 40, md: 44, lg: 52, row: 44, padX: 16, indicator: 22, target: 44, text: 1.15 }
    })
    readonly property var _d: _densities[option("Theme", "density", density, ["default", "compact", "touch"])]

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
    // Qt.application is the QtQuick application object at runtime, which has
    // `font`; qmllint only knows the QtQml base type, hence the suppression.
    readonly property font _systemFont: Qt.application.font // qmllint disable missing-property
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
    // Weight of control labels: theme key "fontWeight": normal | medium | semibold | bold.
    // Desktop toolkits label controls in the regular weight.
    readonly property int fontWeight: ({ normal: Font.Normal, medium: Font.Medium,
                                         semibold: Font.DemiBold, bold: Font.Bold })[source.fontWeight]
                                      || Font.Normal
    // Buttons, toggles, selects and tabs read a touch heavier than body
    // text, unless the theme sets fontWeight.
    readonly property int controlWeight: source.fontWeight ? fontWeight : Font.Medium

    // ── Spacing: the Tailwind 4px grid. space(4) == 16 ──────────
    function space(n) { return n * 4 }

    // ── Motion ──────────────────────────────────────────────────
    // Theme key "motion": { scale: 1, easing: "outCubic" }. scale stretches
    // every duration (0.5 = snappier, 2 = lazier); easing is one of linear,
    // outQuad, outCubic, outQuint, outBack, inOutQuad, inOutCubic.
    readonly property var  _motion: Object.assign({ scale: 1, easing: "outCubic" }, source.motion || {})
    readonly property int  durationFast: reduceMotion ? 0 : Math.round(120 * _motion.scale)
    readonly property int  duration:     reduceMotion ? 0 : Math.round(180 * _motion.scale)
    readonly property int  durationSlow: reduceMotion ? 0 : Math.round(280 * _motion.scale)
    readonly property int  easing: ({ linear: Easing.Linear, outQuad: Easing.OutQuad,
                                      outCubic: Easing.OutCubic, outQuint: Easing.OutQuint,
                                      outBack: Easing.OutBack, inOutQuad: Easing.InOutQuad,
                                      inOutCubic: Easing.InOutCubic })[_motion.easing]
                                   ?? Easing.OutCubic

    // ── Helpers ─────────────────────────────────────────────────
    // `mode` and `density` are strings (they come from theme files), which
    // QML can't type-check. option() returns `value` when it is one of
    // `allowed`, and otherwise warns and returns the first allowed value.
    function option(owner, name, value, allowed) {
        if (allowed.indexOf(value) >= 0) return value
        console.warn(`qmlcn ${owner}: unknown ${name} "${value}"; use one of: ${allowed.join(", ")}`)
        return allowed[0]
    }

    // A token at reduced opacity.
    function alpha(c, a) {
        const q = Qt.color(c)
        return Qt.rgba(q.r, q.g, q.b, q.a * a)
    }
}
