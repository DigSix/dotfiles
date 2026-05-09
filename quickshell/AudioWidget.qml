// ============================================
// AudioWidget.qml — volume via wpctl
// ============================================
import Quickshell.Io
import QtQuick

Item {
    implicitWidth:  label.implicitWidth + 16
    implicitHeight: parent.height

    property string value: "0%"
    property bool   muted: false

    Process {
        id: proc
        command: ["bash", "-c", "wpctl get-volume @DEFAULT_AUDIO_SINK@"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                var line = text.trim()
                muted = line.includes("MUTED")
                var match = line.match(/[\d.]+/)
                if (match) value = Math.round(parseFloat(match[0]) * 100) + "%"
            }
        }
    }

    Process {
        id: muteProc
        command: ["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle"]
    }

    Process {
        id: pavuProc
        command: ["pavucontrol"]
    }

    Timer {
        interval: 100
        running:  true
        repeat:   true
        onTriggered: proc.running = true
    }

    Text {
        id: label
        anchors.centerIn: parent
        text:             muted ? "󰝟" : ("󰕾 " + value)
        color:            muted ? Colors.fgDim : Colors.purple
        font.family:      "JetBrainsMono Nerd Font"
        font.pixelSize:   14
    }

    MouseArea {
        anchors.fill:    parent
        cursorShape:     Qt.PointingHandCursor
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: (mouse) => {
            if (mouse.button === Qt.RightButton) {
                muteProc.running = true
            } else {
                pavuProc.running = true
            }
        }
    }
}
