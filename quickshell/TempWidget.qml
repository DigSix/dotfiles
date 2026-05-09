// ============================================
// TempWidget.qml — AMD CPU temp (k10temp)
// ============================================
import Quickshell.Io
import QtQuick

Item {
    implicitWidth:  label.implicitWidth + 16
    implicitHeight: parent.height

    property string value: "0°C"
    property bool   hot:   false

    Process {
        id: proc
        command: ["bash", "-c",
            "awk '{printf \"%d°C\", $1/1000}' /sys/class/hwmon/hwmon4/temp1_input"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                value = text.trim()
                hot   = parseInt(value) >= 80
            }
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
        text:             " " + value
        color:            hot ? Colors.red : Colors.yellow   // red if critical, yellow otherwise
        font.family:      "JetBrainsMono Nerd Font"
        font.pixelSize:   14
    }
}
