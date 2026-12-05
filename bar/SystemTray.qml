import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray as Tray
import ".."

RowLayout {
    id: root

    spacing: 8
    visible: trayRepeater.count > 0

    Repeater {
        id: trayRepeater
        model: Tray.SystemTray.items

        delegate: Item {
            id: trayItem

            required property var modelData

            implicitWidth: 24
            implicitHeight: 40

            Rectangle {
                anchors.centerIn: parent
                width: 28
                height: 28
                radius: 5

                color: mouseArea.containsMouse
                    ? Colors.surface1
                    : "transparent"
            }

            Image {
                anchors.centerIn: parent

                width: 18
                height: 18

                source: trayItem.modelData.icon
                sourceSize.width: width
                sourceSize.height: height

                fillMode: Image.PreserveAspectFit
            }

            QsMenuAnchor {
                id: menuAnchor

                menu: trayItem.modelData.menu

                anchor.item: trayItem
                anchor.rect.y: trayItem.height + 8
            }

            MouseArea {
                id: mouseArea

                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor

                acceptedButtons:
                    Qt.LeftButton |
                    Qt.RightButton |
                    Qt.MiddleButton

                onClicked: function(mouse) {
                    const item = trayItem.modelData

                    if (mouse.button === Qt.RightButton) {
                        if (item.hasMenu)
                            menuAnchor.open()
                    } else if (mouse.button === Qt.MiddleButton) {
                        item.secondaryActivate()
                    } else {
                        if (item.onlyMenu) {
                            if (item.hasMenu)
                                menuAnchor.open()
                        } else {
                            item.activate()
                        }
                    }
                }
            }

            StandardTooltip {
                anchorItem: trayItem

                hovered: mouseArea.containsMouse
                    && !menuAnchor.visible

                tooltipText: trayItem.modelData.tooltipTitle
                    || trayItem.modelData.title
                    || trayItem.modelData.id
            }
        }
    }
}
