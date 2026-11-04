import QtQuick
import QtQuick.Layouts
import Quickshell
import ".."

PopupWindow {
    id: root

    required property Item anchorItem
    property bool opened: false
    property date displayedDate: new Date()

    visible: opened
    implicitWidth: 290
    implicitHeight: 300

    anchor.item: anchorItem
    anchor.rect.x: (anchorItem.width - implicitWidth) / 2
    anchor.rect.y: anchorItem.height + 8

    color: "transparent"

    function changeMonth(offset) {
        const date = new Date(displayedDate)
        date.setDate(1)
        date.setMonth(date.getMonth() + offset)
        displayedDate = date
    }

    function dayAt(index) {
        const year = displayedDate.getFullYear()
        const month = displayedDate.getMonth()

        const firstDay = new Date(year, month, 1)
        const offset = (firstDay.getDay() + 6) % 7

        return new Date(year, month, index - offset + 1)
    }

    Rectangle {
        anchors.fill: parent
        color: Colors.base
        border.color: Colors.pastelBlue
        border.width: 1
        radius: 8

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            // Cabecera: navegación y mes actual
            RowLayout {
                Layout.fillWidth: true

                Text {
                    text: "󰁍"
                    font: Typography.icons
                    color: Colors.mint

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.changeMonth(-1)
                    }
                }

                Item {
                    Layout.fillWidth: true

                    Text {
                        anchors.centerIn: parent
                        text: Qt.formatDate(root.displayedDate, "MMMM yyyy")
                        font: Typography.standardText
                        color: Colors.mint
                    }
                }

                Text {
                    text: "󰁔"
                    font: Typography.icons
                    color: Colors.mint

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.changeMonth(1)
                    }
                }
            }

            // Días de la semana
            GridLayout {
                columns: 7
                columnSpacing: 8
                rowSpacing: 8
                Layout.fillWidth: true

                Repeater {
                    model: ["L", "M", "X", "J", "V", "S", "D"]

                    Text {
                        required property string modelData

                        text: modelData
                        color: Colors.pastelBlue
                        font: Typography.standardText
                        horizontalAlignment: Text.AlignHCenter
                        Layout.preferredWidth: 28
                    }
                }
            }

            // Cuadrícula del mes
            GridLayout {
                columns: 7
                columnSpacing: 8
                rowSpacing: 8
                Layout.fillWidth: true

                Repeater {
                    model: 42

                    Rectangle {
                        required property int index

                        property date cellDate: root.dayAt(index)
                        property bool currentMonth:
                            cellDate.getMonth() === root.displayedDate.getMonth()
                        property bool today:
                            cellDate.toDateString() === new Date().toDateString()

                        Layout.preferredWidth: 28
                        Layout.preferredHeight: 28

                        radius: 6
                        color: today ? Colors.pastelBlue : "transparent"

                        Text {
                            anchors.centerIn: parent
                            text: parent.cellDate.getDate()
                            font: Typography.standardText

                            color: parent.today
                                ? Colors.base
                                : parent.currentMonth
                                    ? Colors.mint
                                    : Colors.surface1
                        }
                    }
                }
            }

            Item {
                Layout.fillHeight: true
            }
        }
    }
}
