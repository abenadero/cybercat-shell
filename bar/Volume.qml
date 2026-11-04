
import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire
import ".."

Item {
    id: root

    implicitWidth: 32
    implicitHeight: 40

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var audio: sink?.audio ?? null

    readonly property int volume:
        audio ? Math.round(audio.volume * 100) : 0

    readonly property bool muted:
        audio?.muted ?? false

    readonly property bool headphones:
        sink !== null &&
        /headphone|headset/i.test(
            (sink.description ?? "") + " " + (sink.name ?? "")
        )

    readonly property string volumeIcon: {
        if (!audio || muted)
            return "󰝟"

        if (headphones)
            return ""

        if (volume < 33)
            return ""

        if (volume < 66)
            return ""

        return ""
    }

    PwObjectTracker {
        objects: [root.sink]
    }

    Process {
        id: pavucontrolProcess
        command: ["pavucontrol"]
    }

    Text {
        id: volumeIconText

        anchors.centerIn: parent

        text: root.volumeIcon

        color: mouseArea.containsMouse
            ? Colors.neonMint
            : Colors.mint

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
            pavucontrolProcess.running = true
        }

        onWheel: wheel => {
            if (!root.audio)
                return

            const steps = Math.trunc(wheel.angleDelta.y / 120)

            if (steps === 0)
                return

            const current = root.audio.volume
            const next = Math.round(
                (current + steps * 0.05) * 100
            ) / 100

            root.audio.volume = Math.max(0, Math.min(1, next))
        }
    }

    StandardTooltip {
        anchorItem: root
        hovered: mouseArea.containsMouse

        tooltipText: root.audio
            ? "' " + root.volume + "%"
            : "Audio unavailable"
    }
}
