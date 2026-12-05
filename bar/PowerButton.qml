
import QtQuick
import Quickshell
import Quickshell.Io
import ".."

Item {
    id: root

    implicitWidth: 32
    implicitHeight: 40

    Process {
        id: wlogoutProcess

        command: [
            Quickshell.env("HOME") + "/.config/wlogout/toggle.sh"
        ]
    }

    Text {
        id: powerIcon
        anchors.centerIn: parent

        text: "⏻"
        color: Colors.mint

        font: Typography.icons

        Behavior on color {
            ColorAnimation {
                duration: 150
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        hoverEnabled: true

        onEntered: powerIcon.color = Colors.lavender
        onExited: powerIcon.color = Colors.mint

        onClicked: {
            wlogoutProcess.running = true
        }
    }
}
