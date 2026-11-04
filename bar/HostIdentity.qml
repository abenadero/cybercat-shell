
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import ".."

Item {
    id: root

    property string hostname: "UNKNOWN"

    implicitWidth: content.implicitWidth
    implicitHeight: 40

    Process {
        id: hostnameProcess
        command: ["hostname"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                const value = text.trim()
                if (value.length > 0)
                    root.hostname = value.toUpperCase()
            }
        }
    }

    RowLayout {
        id: content
        anchors.fill: parent
        spacing: 10

        Text {
            text: '󰣇'
            color: Colors.mint
            font: Typography.icons
        }

        Text {
            text: root.hostname
            color: Colors.mint
            font: Typography.terminalText
        }

        Rectangle {
            Layout.preferredWidth: 5
            Layout.preferredHeight: 5

            radius: width / 2
            color: Colors.mint
        }

        Text {
            text: ''
            color: Colors.mint
            font: Typography.standardText
        }
    }
}
