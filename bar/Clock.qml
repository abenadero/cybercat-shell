import QtQuick
import QtQuick.Layouts
import Quickshell
import ".."

Item {
    id: root

    property bool calendarOpen: false

    implicitWidth: content.implicitWidth
    implicitHeight: 40

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    RowLayout {
        id: content
        anchors.centerIn: parent
        spacing: 10

        Text {
            text: Qt.formatDateTime(clock.date, "HH:mm")
            color: Colors.mint
            font: Typography.standardText
        }

        Text {
            text: ""
            color: Colors.mint
            font: Typography.icons
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.calendarOpen = !root.calendarOpen
    }

    CalendarPopup {
        id: calendarPopup
        anchorItem: root
        opened: root.calendarOpen
    }
}
