// ============================================
// WindowTitleWidget.qml — active window title
// ============================================
import Quickshell.Hyprland
import QtQuick

Text {
    text:             Hyprland.focusedClient?.title ?? ""
    color:            Colors.fgDim
    font.family:      "JetBrainsMono Nerd Font"
    font.pixelSize:   11
    elide:            Text.ElideRight
    maximumLineCount: 1
}
