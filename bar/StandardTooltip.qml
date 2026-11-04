
import QtQuick
import Quickshell
import ".."

PopupWindow {
    id: root

    required property Item anchorItem
    property string tooltipText: ""
    property bool hovered: false

    property int gap: 8
    property int travel: 8
    property int horizontalPadding: 12
    property int verticalPadding: 7

    readonly property int tooltipWidth:
        Math.ceil(label.implicitWidth + horizontalPadding * 2)

    readonly property int tooltipHeight:
        Math.ceil(label.implicitHeight + verticalPadding * 2)

    implicitWidth: tooltipWidth
    implicitHeight: tooltipHeight

    anchor.item: anchorItem
    anchor.rect.x: Math.round((anchorItem.width - tooltipWidth) / 2)
    anchor.rect.y: anchorItem.height + gap

    color: "transparent"

    visible: hovered || exitAnimation.running

    onHoveredChanged: {
        if (hovered) {
            exitAnimation.stop()
            enterAnimation.restart()
        } else {
            enterAnimation.stop()
            exitAnimation.restart()
        }
    }

    Rectangle {
        id: background

        anchors.fill: parent

        color: Colors.base
        border.color: Colors.pastelBlue
        border.width: 1
        radius: 7

        opacity: 0

        Text {
            id: label

            anchors.centerIn: parent

            text: root.tooltipText
            color: Colors.mint

            font: Typography.standardText
        }
    }

    ParallelAnimation {
        id: enterAnimation

        NumberAnimation {
            target: background
            property: "opacity"
            from: 0
            to: 1
            duration: 180
            easing.type: Easing.OutCubic
        }

        NumberAnimation {
            target: background
            property: "y"
            from: -root.travel
            to: 0
            duration: 180
            easing.type: Easing.OutCubic
        }
    }

    ParallelAnimation {
        id: exitAnimation

        NumberAnimation {
            target: background
            property: "opacity"
            to: 0
            duration: 120
            easing.type: Easing.InCubic
        }

        NumberAnimation {
            target: background
            property: "y"
            to: -root.travel
            duration: 120
            easing.type: Easing.InCubic
        }
    }
}
