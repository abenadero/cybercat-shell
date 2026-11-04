
import QtQuick
import Quickshell.Services.UPower
import ".."

Item {
    id: root

    readonly property var battery: UPower.displayDevice

    readonly property bool present:
        battery !== null && battery.isPresent

    readonly property int percentage:
        present ? Math.round(battery.percentage * 100) : 0

    readonly property bool charging:
        present && battery.state === UPowerDeviceState.Charging

    readonly property bool fullyCharged:
        present && battery.state === UPowerDeviceState.FullyCharged

    // Ocultar el componente si no hay batería.
    visible: present

    implicitWidth: present ? 32 : 0
    implicitHeight: 40

    readonly property color batteryColor:
        percentage < 10 ? Colors.red :
        percentage < 40 ? Colors.peach :
        Colors.mint

    readonly property string batteryIcon: {
        if (charging) {
            if (percentage >= 90) return "󰂅"
            if (percentage >= 80) return "󰂋"
            if (percentage >= 70) return "󰂊"
            if (percentage >= 60) return "󰢞"
            if (percentage >= 50) return "󰂉"
            if (percentage >= 40) return "󰢝"
            if (percentage >= 30) return "󰂈"
            if (percentage >= 20) return "󰂇"
            if (percentage >= 10) return "󰂆"
            return "󰢜"
        }

        if (percentage >= 100) return "󰁹"
        if (percentage >= 90) return "󰂂"
        if (percentage >= 80) return "󰂁"
        if (percentage >= 70) return "󰂀"
        if (percentage >= 60) return "󰁿"
        if (percentage >= 50) return "󰁾"
        if (percentage >= 40) return "󰁽"
        if (percentage >= 30) return "󰁼"
        if (percentage >= 20) return "󰁻"
        if (percentage >= 10) return "󰁺"
        return "󰂎"
    }

    readonly property string batteryStatus:
        charging ? "Charging" :
        fullyCharged ? "Fully charged" :
        battery && battery.state === UPowerDeviceState.Discharging
            ? "Discharging" :
        "Not charging"

    Text {
        anchors.centerIn: parent

        text: root.batteryIcon
        color: root.batteryColor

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
        cursorShape: Qt.ArrowCursor
    }

    StandardTooltip {
        anchorItem: root
        hovered: root.present && mouseArea.containsMouse

        tooltipText:
            + root.percentage
            + "% "
            + "("
            + root.batteryStatus
            + ") "

    }
}
