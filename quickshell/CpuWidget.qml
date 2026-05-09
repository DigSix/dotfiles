// ============================================
// CpuWidget.qml
// ============================================
import Quickshell.Io
import QtQuick

Item {
    implicitWidth:  label.implicitWidth + 16
    implicitHeight: parent.height

    property string value: "0%"

    Process {
        id: proc
        // Read CPU usage via /proc/stat delta
        command: ["bash", "-c",
            "awk '/^cpu /{u=$2+$4; t=$2+$3+$4+$5; print int(u*100/t)}' /proc/stat"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: value = text.trim() + "%"
        }
    }

    Timer {
        interval: 3000
        running:  true
        repeat:   true
        onTriggered: proc.running = true
    }

    Text {
        id: label
        anchors.centerIn: parent
        text:             "󰍛 " + value
        color:            Colors.aqua
        font.family:      "JetBrainsMono Nerd Font"
        font.pixelSize:   14
    }
}
