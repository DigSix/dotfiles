// ============================================
// PowerWidget.qml
// ============================================
import Quickshell.Io
import QtQuick

Item {
    id: root
    implicitWidth:  layout.width + 16
    implicitHeight: parent.height

    property bool isHovered: bgArea.containsMouse || powerArea.containsMouse || rebootArea.containsMouse || lockArea.containsMouse
    property bool showMenu:  false

    onIsHoveredChanged: {
        if (isHovered) {
            closeTimer.stop()
            showMenu = true
        } else {
            closeTimer.restart()
        }
    }

    Timer {
        id: closeTimer
        interval: 300
        onTriggered: showMenu = false
    }

    Process { id: lockProc;   command: ["hyprlock"] }
    Process { id: powerProc;  command: ["systemctl", "poweroff"] }
    Process { id: rebootProc; command: ["systemctl", "reboot"] }

    MouseArea {
        id: bgArea
        anchors.fill: parent
        hoverEnabled: true
    }

    Row {
        id: layout
        anchors.centerIn: parent
        spacing: showMenu ? 14 : 0

        Behavior on spacing { NumberAnimation { duration: 250; easing.type: Easing.OutQuart } }

        Row {
            id: submenu
            spacing: 14
            anchors.verticalCenter: parent.verticalCenter
            clip: true 
            
            width:   showMenu ? implicitWidth : 0
            opacity: showMenu ? 1 : 0

            Behavior on width   { NumberAnimation { duration: 500; easing.type: Easing.OutQuart } }
            Behavior on opacity { NumberAnimation { duration: 750 } }

            Text {
                text:           "󰌾"
                color:          Colors.yellow
                font.family:    "JetBrainsMono Nerd Font"
								font.pixelSize: 15
								anchors.verticalCenter: parent.verticalCenter

                MouseArea {
                    id: lockArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape:  Qt.PointingHandCursor
                    onClicked:    lockProc.running = true
                }
            }

            Text {
                text:           "󰑐"
                color:          Colors.orange
                font.family:    "JetBrainsMono Nerd Font"
                font.pixelSize: 18

                MouseArea {
                    id: rebootArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape:  Qt.PointingHandCursor
                    onClicked:    rebootProc.running = true
                }
            }
        }

        Text {
            text:           "󰐥"
            color:          Colors.red
            font.family:    "JetBrainsMono Nerd Font"
            font.pixelSize: 18
            anchors.verticalCenter: parent.verticalCenter

            MouseArea {
                id: powerArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape:  Qt.PointingHandCursor
                onClicked:    powerProc.running = true
            }
        }
    }
}
