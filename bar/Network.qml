
import QtQuick
import Quickshell.Io
import ".."

Item {
    id: root

    implicitWidth: 32
    implicitHeight: 40

    property string connectionType: "disconnected"
    property string interfaceName: ""
    property string ssid: ""
    property int signalStrength: 0
    property string ipAddress: ""

    readonly property string networkIcon:
        connectionType === "wifi" ? "󰖩" :
        connectionType === "ethernet" ? "󰈀" :
        "󰖪"

    readonly property string tooltipText: {
        if (connectionType === "wifi") {
            return ssid + " - " + signalStrength + "%\n"
                + ipAddress
        }

        if (connectionType === "ethernet") {
            return "Ethernet\n" + ipAddress
        }

        return "Disconnected"
    }

    readonly property color networkColor:
        connectionType === "disconnected"
            ? Colors.neonRed
            : Colors.mint

    Process {
        id: networkProcess

        command: [
            "sh", "-c",
            "export LC_ALL=C; " +
            "dev=$(nmcli -t -f DEVICE,TYPE,STATE device status | " +
            "awk -F: '$3 == \"connected\" && " +
            "($2 == \"wifi\" || $2 == \"ethernet\") " +
            "{print $1; exit}'); " +
            "if [ -z \"$dev\" ]; then " +
            "printf 'disconnected\\n\\n\\n0\\n\\n'; exit; fi; " +
            "type=$(nmcli -g GENERAL.TYPE device show \"$dev\"); " +
            "ip=$(nmcli -g IP4.ADDRESS device show \"$dev\" | " +
            "head -n1 | cut -d/ -f1); " +
            "ssid=''; signal=0; " +
            "if [ \"$type\" = 'wifi' ]; then " +
            "wifi=$(nmcli -t -f IN-USE,SSID,SIGNAL " +
            "device wifi list ifname \"$dev\" | " +
            "grep '^\\*:' | head -n1); " +
            "wifi=${wifi#*:}; " +
            "signal=${wifi##*:}; " +
            "ssid=${wifi%:*}; " +
            "ssid=$(printf '%s' \"$ssid\" | sed 's/\\\\:/:/g'); " +
            "fi; " +
            "printf '%s\\n%s\\n%s\\n%s\\n%s\\n' " +
            "\"$type\" \"$dev\" \"$ssid\" \"$signal\" \"$ip\""
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n")

                root.connectionType = lines[0] || "disconnected"
                root.interfaceName = lines[1] || ""
                root.ssid = lines[2] || ""
                root.signalStrength = parseInt(lines[3]) || 0
                root.ipAddress = lines[4] || ""
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        triggeredOnStart: true

        onTriggered: {
            if (!networkProcess.running)
                networkProcess.running = true
        }
    }

    Process {
        id: networkMenu

        command: ["networkmanager_dmenu"]
    }

    Text {
        anchors.centerIn: parent

        text: root.networkIcon

        color: mouseArea.containsMouse
            ? Colors.neonMint
            : root.networkColor

        font: Typography.icons

        Behavior on color {
            ColorAnimation {
                duration: 150
            }
        }
    }

    MouseArea {
        id: mouseArea

        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            if (!networkMenu.running)
                networkMenu.running = true
        }
    }

    StandardTooltip {
        anchorItem: root
        hovered: mouseArea.containsMouse
        tooltipText: root.tooltipText
    }
}
