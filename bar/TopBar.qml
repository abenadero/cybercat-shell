
import Quickshell
import QtQuick
import QtQuick.Layouts
import ".."

Scope {
    id: barrasup

    PanelWindow {
        id: bar

        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 40
        color: Colors.base

        Item {
            anchors.fill: parent

            RowLayout {
                anchors {
                    left: parent.left
                    leftMargin: 16
                    verticalCenter: parent.verticalCenter
                }
                spacing: 12

                AppLauncher {}
                HostIdentity {}
                Workspaces {}
            }

            // Zona central
            Clock {

                anchors.centerIn: parent
            }

            // Zona derecha
            RowLayout {
                anchors {
                    right: parent.right
                    rightMargin: 6
                    verticalCenter: parent.verticalCenter
                }
                spacing: 1

                SystemTray {}
                Bluetooth {}
                Network {}
                Battery {}
                Volume {}
                PowerButton {}
            }

            // Línea inferior
            Rectangle {
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    right: parent.right
                }

                height: 2
                color: Colors.pastelBlue
            }
        }
    }
}
