// ============================================
// Colors.qml — Min Dark + Gruvbox palette
// Import anywhere with: Colors.bg, Colors.red, etc.
// ============================================
pragma Singleton
import QtQuick

QtObject {
    // Backgrounds
    readonly property color bg:       "#1d1d20"
    readonly property color bgSide:   "#161618"
    readonly property color bgFloat:  "#2a2a2a"
    readonly property color bgSel:    "#3c3836"
    readonly property color bgHover:  "#504945"
    readonly property color border:   "#3c3836"

    // Foreground
    readonly property color fg:       "#ebdbb2"
    readonly property color fgDim:    "#928374"
    readonly property color fgDark:   "#504945"

    // Gruvbox syntax colors
    readonly property color red:      "#fb4934"
    readonly property color green:    "#b8bb26"
    readonly property color yellow:   "#fabd2f"
    readonly property color blue:     "#83a598"
    readonly property color purple:   "#d3869b"
    readonly property color aqua:     "#8ec07c"
    readonly property color orange:   "#fe8019"

    // Semantic
    readonly property color accent:   blue
    readonly property color error:    red
    readonly property color warn:     yellow
    readonly property color info:     aqua
}
