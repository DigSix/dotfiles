// ============================================
// MemWidget.qml
// ============================================
import Quickshell.Io
import QtQuick

Item {
    implicitWidth:  label.implicitWidth + 16
    implicitHeight: parent.height

    property string value: "0G"

    Process {
        id: proc
        command: ["bash", "-c",
            "awk '/MemTotal/{t=$2} /MemAvailable/{a=$2} END{printf \"%.1fG\", (t-a)/1024/1024}' /proc/meminfo"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: value = text.trim()
        }
    }

    Timer {
        interval: 5000
        running:  true
        repeat:   true
        onTriggered: proc.running = true
    }

    Text {
        id: label
        anchors.centerIn: parent
        text:             "  " + value
        color:            Colors.blue
        font.family:      "JetBrainsMono Nerd Font"
        font.pixelSize:   14
    }
}
