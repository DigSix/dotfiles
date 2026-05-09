// ============================================
// WorkspacesWidget.qml — Hyprland workspaces
// ============================================
import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RowLayout {
    spacing: 2

    Repeater {
        model: Hyprland.workspaces

        delegate: Item {
            required property var modelData

            implicitWidth:  24
            implicitHeight: parent.height

            Rectangle {
                anchors.centerIn: parent
                width:  16
                height: 3
                radius: 2
                color:  modelData.id === Hyprland.focusedWorkspace?.id
                        ? Colors.blue
                        : Colors.bgSel

                Behavior on color {
                    ColorAnimation { duration: 150 }
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape:  Qt.PointingHandCursor
                onClicked:    Hyprland.dispatch("workspace " + modelData.id)
            }
        }
    }
}
