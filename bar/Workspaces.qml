
import QtQuick
import Quickshell.Hyprland

Item {
    id: root

    property int spacing: 6

    implicitWidth: workspaceRow.implicitWidth
    implicitHeight: workspaceRow.implicitHeight

    Row {
        id: workspaceRow
        anchors.centerIn: parent
        spacing: root.spacing

        Repeater {
            model: Hyprland.workspaces

            delegate: WorkspaceHexagon {
                required property var modelData

                workspaceId: modelData.id
                selected: modelData.focused
                urgent: modelData.urgent

                onActivated: modelData.activate()
            }
        }
    }
}
