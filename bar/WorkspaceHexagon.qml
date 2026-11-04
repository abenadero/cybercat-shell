
import QtQuick
import ".."

Item {
    id: root

    required property int workspaceId
    property bool selected: false
    property bool urgent: false
    property bool hovered: false

    signal activated()

    readonly property color fillColor:
        hovered ? Colors.lavender :
        urgent ? Colors.neonRed :
        selected ? Colors.pastelBlue :
        Colors.base

    readonly property color borderColor:
        hovered ? Colors.mint :
        urgent ? Colors.red :
        selected ? Colors.mint :
        Colors.pastelBlue

    readonly property color textColor:
        hovered ? Colors.base :
        selected && !urgent ? Colors.base :
        Colors.mint

    implicitWidth: 32
    implicitHeight: 20

    Canvas {
        id: hexagon
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()

            const w = width
            const h = height
            const margin = 1.5

            ctx.beginPath()
            ctx.moveTo(w * 0.25, margin)
            ctx.lineTo(w * 0.75, margin)
            ctx.lineTo(w - margin, h * 0.5)
            ctx.lineTo(w * 0.75, h - margin)
            ctx.lineTo(w * 0.25, h - margin)
            ctx.lineTo(margin, h * 0.5)
            ctx.closePath()

            ctx.fillStyle = root.fillColor.toString()
            ctx.strokeStyle = root.borderColor.toString()
            ctx.lineWidth = 1.5

            ctx.fill()
            ctx.stroke()
        }
    }

    Connections {
        target: root

        function onFillColorChanged() {
            hexagon.requestPaint()
        }

        function onBorderColorChanged() {
            hexagon.requestPaint()
        }
    }

    Text {
        id: workspaceNumber
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 1

        text: root.workspaceId
        color: root.textColor

        font: Typography.numericText
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor

        hoverEnabled: true

        onEntered: root.hovered = true
        onExited: root.hovered = false

        onClicked: root.activated()
    }
}
