pragma Singleton
import QtQuick
import "theme.mjs" as ThemeFile

// Design tokens for every qmlcn component. Plain Qt Quick: works in any QML
// app (qml runtime, CMake/qt_add_qml_module, Quickshell, embedded).
//
// Colors come from theme.mjs beside this file. The token names (background,
// primary, mutedForeground, ring…) are the ones CSS design tokens commonly
// use, so `qmlcn theme globals.css` can import a web palette. The look is
// desktop-native: `primary` is the accent (default actions, selection,
// checked controls, focus), push buttons are raised, popups cast shadows,
// text follows the system UI font, and `density` scales every control.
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

    // Used for any color the theme leaves out (the bundled "neutral").
    //   background: window      card: panels      popover: menus, popups
    //   primary: the accent     secondary: push-button face
    //   muted: quiet fills      accent: hover fill on flat controls
    //   input: control borders  ring: focus
    readonly property var _fallback: ({
        dark: {
            background: "#1f2023", foreground: "#ececee",
            card: "#26272b", cardForeground: "#ececee",
            popover: "#2b2c31", popoverForeground: "#ececee",
            primary: "#3b82f6", primaryForeground: "#ffffff",
            secondary: "#36373c", secondaryForeground: "#ececee",
            muted: "#2e2f34", mutedForeground: "#9d9fa6",
            accent: "#393a40", accentForeground: "#ffffff",
            destructive: "#ef4444", destructiveForeground: "#ffffff",
            border: "#ffffff17", input: "#ffffff24", ring: "#3b82f6"
        },
        light: {
            background: "#f4f4f5", foreground: "#1c1c1f",
            card: "#ffffff", cardForeground: "#1c1c1f",
            popover: "#ffffff", popoverForeground: "#1c1c1f",
            primary: "#2563eb", primaryForeground: "#ffffff",
            secondary: "#ffffff", secondaryForeground: "#1c1c1f",
            muted: "#e8e8eb", mutedForeground: "#6b6b73",
            accent: "#e4e4e8", accentForeground: "#1c1c1f",
            destructive: "#dc2626", destructiveForeground: "#ffffff",
            border: "#00000014", input: "#00000026", ring: "#2563eb"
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
    readonly property real radius:     source.radius !== undefined ? source.radius : 8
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
    readonly property real focusRingWidth: _num(source.focusRingWidth, 2)
    // How raised push buttons look: 0 is flat, 1 the default light-from-above
    // gradient, 2 a stronger one.
    readonly property real bevel:          _num(source.bevel, 1)
    // Below 1, cards, popovers, menus and dialogs turn translucent (pair it
    // with compositor blur for glass).
    readonly property real surfaceOpacity: _num(source.surfaceOpacity, 1)
    // Menus, popovers, dialogs and tooltips cast it; cards only when asked.
    readonly property var  _shadow: Object.assign({ enabled: true, blur: 0.6, offsetY: 6,
                                                    opacity: 0.3, color: "#000000" },
                                                  source.shadow || {})
    readonly property bool  shadowEnabled: _shadow.enabled === true
    readonly property real  shadowBlur:    _shadow.blur
    readonly property real  shadowOffsetY: _shadow.offsetY
    readonly property real  shadowOpacity: _shadow.opacity
    readonly property color shadowColor:   _css(_shadow.color)

    // A surface color at the theme's surfaceOpacity.
    function surface(c) { return alpha(c, surfaceOpacity) }

    // Text fields, checkboxes and other places you type or tick: a shade
    // darker than the window in dark mode, white in light mode.
    readonly property color field: dark ? Qt.tint(background, Qt.rgba(0, 0, 0, 0.22)) : "#ffffff"
    // The track of switches, sliders and progress bars.
    readonly property color track: alpha(foreground, dark ? 0.16 : 0.13)

    // The two ends of a raised face's gradient (see `bevel`).
    function faceTop(c)    { return Qt.tint(c, Qt.rgba(1, 1, 1, 0.07 * bevel)) }
    function faceBottom(c) { return Qt.tint(c, Qt.rgba(0, 0, 0, 0.05 * bevel)) }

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
    // Weight of control labels: theme key "fontWeight": normal | medium | semibold | bold.
    // Desktop toolkits label controls in the regular weight.
    readonly property int fontWeight: ({ normal: Font.Normal, medium: Font.Medium,
                                         semibold: Font.DemiBold, bold: Font.Bold })[source.fontWeight]
                                      || Font.Normal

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
    // A token at reduced opacity.
    function alpha(c, a) {
        const q = Qt.color(c)
        return Qt.rgba(q.r, q.g, q.b, q.a * a)
    }
}
