// ============================================
// AppLauncher.qml — App launcher
// Toggle with Super+R via hyprland bind:
// bind = $sp, R, exec, qs ipc call launcher toggle
// ============================================
import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Window

Window {
    id: launcher
    title: "AppLauncher"

    flags: Qt.FramelessWindowHint | Qt.Dialog
    
    visible: false
    width:   420
    height:  270
    color:   "transparent"

    property int activeIndex: 0

    function updateSelection() {
        for (let i = 0; i < appsRepeater.count; i++) {
            let item = appsRepeater.itemAt(i);
            if (item && item.matches) {
                activeIndex = i;
                ensureVisible(item);
                return;
            }
        }
        activeIndex = -1;
    }

    function moveSelection(step) {
        let i = activeIndex + step;
        while (i >= 0 && i < appsRepeater.count) {
            let item = appsRepeater.itemAt(i);
            if (item && item.matches) {
                activeIndex = i;
                ensureVisible(item);
                return;
            }
            i += step;
        }
    }

    function ensureVisible(item) {
        if (!item) return;
        if (item.y < flickable.contentY) {
            flickable.contentY = item.y;
        } else if (item.y + item.height > flickable.contentY + flickable.height) {
            flickable.contentY = item.y + item.height - flickable.height;
        }
    }

    IpcHandler {
        target: "launcher"
        function toggle() {
            launcher.visible = !launcher.visible
            if (launcher.visible) {
                launcher.requestActivate()
                searchField.text = ""
                launcher.updateSelection()
                searchField.forceActiveFocus()
            }
        }
    }

    // Fundo
    Rectangle {
        anchors.fill: parent
        color:        Qt.rgba(29/255, 29/255, 32/255, 0.95)
        border.color: Qt.rgba(1, 1, 1, 0.06)
        border.width: 1
        radius:       6
    }

    ColumnLayout {
        anchors.fill:    parent
        anchors.margins: 10
        spacing:         6

        TextField {
            id: searchField
            Layout.fillWidth: true
            placeholderText:  " Search apps..."
            color:            Colors.fg
            font.family:      "JetBrainsMono Nerd Font"
            font.pixelSize:   14
            
            background: Rectangle {
                color:        Colors.bgFloat
                border.color: Colors.blue
                border.width: 1
                radius:       4
            }

            onTextChanged: launcher.updateSelection()

            Keys.onEscapePressed: launcher.visible = false
            Keys.onDownPressed:   launcher.moveSelection(1)
            Keys.onUpPressed:     launcher.moveSelection(-1)
            
            Keys.onReturnPressed: {
                if (launcher.activeIndex !== -1) {
                    let item = appsRepeater.itemAt(launcher.activeIndex);
                    if (item && item.matches) {
                        item.modelData.execute();
                        launcher.visible = false;
                    }
                }
            }
        }

        Flickable {
            id: flickable
            Layout.fillWidth:  true
            Layout.fillHeight: true
            contentHeight:     column.implicitHeight
            clip:              true
            
            boundsBehavior: Flickable.StopAtBounds

            Column {
                id: column
                width: parent.width
                spacing: 2

                Repeater {
                    id: appsRepeater
                    
                    model: DesktopEntries.applications

                    delegate: Rectangle {
                        id: delegateItem
                        required property var modelData
                        required property int index

                        readonly property bool matches: searchField.text === "" || modelData.name.toLowerCase().includes(searchField.text.toLowerCase())

                        width:  column.width
                        height: matches ? 36 : 0
                        visible: matches

                        color:  index === launcher.activeIndex ? Colors.bgSel : "transparent"
                        radius: 4

                        RowLayout {
                            anchors.fill:        parent
                            anchors.leftMargin:  10
                            anchors.rightMargin: 10

                            Text {
                                text:             modelData.name
                                color:            index === launcher.activeIndex ? Colors.fg : Colors.fgDim
                                font.family:      "JetBrainsMono Nerd Font"
                                font.pixelSize:   13
                                elide:            Text.ElideRight
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignVCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape:  Qt.PointingHandCursor
                            onClicked: {
                                modelData.execute();
                                launcher.visible = false;
                            }
                            onEntered: launcher.activeIndex = delegateItem.index
                        }
                    }
                }
            }
        }
    }
}
