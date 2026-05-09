// ============================================
// Bar.qml — Top bar, 80% width, Min Dark + Gruvbox
// ============================================
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            property var modelData
            screen: modelData

            // Dock to top, 80% width centered
            anchors.top:  true
            margins.top:  8
            implicitHeight: 36
            implicitWidth:  screen.width * 0.80

            // Center horizontally via left margin
            margins.left: screen.width * 0.10

            color: "transparent"

            // Bar background
            Rectangle {
                anchors.fill: parent
                color:        Qt.rgba(29/255, 29/255, 32/255, 0.90)
                border.color: Qt.rgba(1, 1, 1, 0.06)
                border.width: 1
                radius:       6
            }

            // Layout — left / center / right
            RowLayout {
                anchors.fill:         parent
                anchors.leftMargin:   12
                anchors.rightMargin:  12
                spacing: 0

                // LEFT
                RowLayout {
                    spacing: 4
                    ClockWidget {}
                    WorkspacesWidget {}
                }

                // CENTER
                Item { Layout.fillWidth: true }
                WindowTitleWidget {}
                Item { Layout.fillWidth: true }

                // RIGHT
                RowLayout {
                    spacing: 4
                    CpuWidget {}
                    MemWidget {}
                    TempWidget {}
                    AudioWidget {}
                    PowerWidget {}
                }
            }
        }
    }
}
