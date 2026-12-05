import QtQuick
import Quickshell.Io
import ".."

Item {
    id: root

    implicitWidth: 24
    implicitHeight: 40

    Text {
        anchors.centerIn: parent

        text: "󰣇"
        font: Typography.icons

        color: mouseArea.containsMouse
            ? Colors.neonMint
            : Colors.mint
    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: launcher.running = true
    }

    Process {
        id: launcher

        command: ["wofi", "--show", "drun"]
    }

    StandardTooltip {
        anchorItem: root
        hovered: mouseArea.containsMouse
        tooltipText: "Applications"
    }
}
