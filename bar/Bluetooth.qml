import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Bluetooth as BT
import ".."

Item {
    id: root

    readonly property var adapter: BT.Bluetooth.defaultAdapter
    readonly property bool available: adapter != null
    readonly property bool enabled: available && adapter.enabled

    readonly property var connectedDevices: available
        ? adapter.devices.values.filter(device => device.connected)
        : []

    readonly property bool connected: connectedDevices.length > 0

    visible: available
    implicitWidth: available ? 32 : 0
    implicitHeight: 40

    Text {
        anchors.centerIn: parent

        text: !root.enabled
            ? "󰂲"
            : root.connected
                ? "󰂱"
                : "󰂯"

        color: mouseArea.containsMouse
            ? Colors.neonMint
            : !root.enabled
                ? Colors.surface1
                : root.connected
                    ? Colors.neonMint
                    : Colors.mint

        font: Typography.icons
    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: function(mouse) {
            if (mouse.button === Qt.RightButton) {
                if (root.available)
                    root.adapter.enabled = !root.enabled
            } else {
                bluetoothManager.running = true
            }
        }
    }

    Process {
        id: bluetoothManager
        command: ["blueman-manager"]
    }

    StandardTooltip {
        anchorItem: root
        hovered: mouseArea.containsMouse

        tooltipText: {
            if (!root.available)
                return "Bluetooth unavailable"

            if (!root.enabled)
                return "Bluetooth disabled"

            if (!root.connected)
                return "Bluetooth enabled\nNo devices connected"

            return "Bluetooth connected\n"
                + root.connectedDevices.map(device => {
                    let name = device.name

                    if (device.batteryAvailable)
                        name += " - "
                            + Math.round(device.battery * 100)
                            + "%"

                    return name
                }).join("\n")
        }
    }
}
