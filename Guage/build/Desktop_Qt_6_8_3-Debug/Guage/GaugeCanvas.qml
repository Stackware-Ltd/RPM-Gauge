import QtQuick
import QtQuick.Window

Window {
    width: 400
    height: 400
    visible: true
    color: "black"
    title: "Simple Gauge"

    property int value: 50

    Canvas {
        id: gauge
        anchors.centerIn: parent
        width: 300
        height: 300

        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)

            var cx = width / 2
            var cy = height / 2
            var r = 120

            ctx.strokeStyle = "white"
            ctx.lineWidth = 5
            ctx.beginPath()
            ctx.arc(cx, cy, r, 0, 2 * Math.PI)
            ctx.stroke()

            var angle = (value / 100) * 2 * Math.PI - Math.PI / 2
            var x = cx + Math.cos(angle) * r
            var y = cy + Math.sin(angle) * r
            ctx.strokeStyle = "red"
            ctx.lineWidth = 4
            ctx.beginPath()
            ctx.moveTo(cx, cy)
            ctx.lineTo(x, y)
            ctx.stroke()

            ctx.fillStyle = "white"
            ctx.font = "20px sans-serif"
            ctx.textAlign = "center"
            ctx.fillText(value + "%", cx, cy + 40)
        }
    }

    Keys.onLeftPressed:  { value = Math.max(0, value - 10); gauge.requestPaint() }
    Keys.onRightPressed: { value = Math.min(100, value + 10); gauge.requestPaint() }
}
