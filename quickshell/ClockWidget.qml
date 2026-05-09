// ============================================
// ClockWidget.qml
// ============================================
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Item { 
    implicitWidth:  clockText.implicitWidth + 16
    implicitHeight: parent.height

    property string time: ""

    // Update every second via date command
    Process {
        id: dateProc
        command: ["date", "+%H:%M"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: time = text.trim()
        }
    }

    Timer {
        interval: 1000
        running:  true
        repeat:   true
        onTriggered: dateProc.running = true
    }

    Text {
        id: clockText
        anchors.centerIn: parent
        text:             " " + time
        color:            Colors.fg
        font.family:      "JetBrainsMono Nerd Font"
        font.pixelSize:   14
        font.bold:        true
    }
}
