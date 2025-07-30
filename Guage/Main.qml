import QtQuick
import QtQuick.Controls

Window {
    width: 640
    height: 640
    color: "black"
    visible: true
    title: qsTr("Gauge")
    Rectangle {
        id: outerCircle
        width: gauge.width + 50
        height: gauge.height + 50
        radius: width / 2
        color: "#222222"
        border.color: "#444"
        border.width: 6
        anchors.centerIn: parent
        z: -1
    Dial {
        id: gauge
        from: 0
        to: 3500
        value: 0
        startAngle: -120
        endAngle: 120
        enabled: false
        stepSize: 1
        anchors.centerIn: parent
        width: 400
        height: 400
        background: Rectangle {
            id: meter
            width: 400
            height: 400
            radius: width / 2
            color: "black"
            border.color: "cyan"
            border.width: 6
            anchors.centerIn: parent

                        Repeater {
                            model: 11
                            Rectangle {
                                width: 3
                                height: 20
                                color: "cyan"

                                x: meter.width / 2 - 1
                                y: 15

                                transform: Rotation {
                                    origin.x: 1
                                    origin.y: meter.height / 2 - 15
                                    angle: -120 + (index * 24)
                                }
                            }
                        }

                        Repeater {
                            model: 11
                            Text {
                                text: Math.round(index * (gauge.to / 10))
                                font.pixelSize: 14
                                color: "white"
                                font.bold: true

                                property real angle: -120 + (index * 24)
                                property real distance: 140

                                x: 200 + distance * Math.sin(angle * 3.14159 / 180) - width / 2
                                y: 200 - distance * Math.cos(angle * 3.14159 / 180) - height / 2
                            }
                        }

        }
        handle: Rectangle {
            width: 4
            height: 130
            color: "red"

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -60
            transformOrigin: Item.Bottom
            rotation: gauge.angle
        }
        Rectangle {
            width: 45
            height: 45
            radius: width / 2
            color: "#D3D3D3"
            anchors.centerIn: parent
            z: 2
        }
        Text {
            id: name
            text: gauge.value + " %"
            font.pixelSize: 24
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 55
            color: "white"
        }
    }
    }
    Slider {
        id: slider
        from: 0
        to: 3500
        value: 0
        anchors.top: outerCircle.bottom
        anchors.topMargin: 40
        anchors.horizontalCenter: parent.horizontalCenter
        width: 300
        height: 40
        background: Rectangle {
            anchors.fill: parent
            anchors.margins: 15
            radius: 2
            color: "grey"
        }
        handle: Rectangle {
            width: 20
            height: 20
            radius: 10
            color: "white"
            anchors.verticalCenter: parent.verticalCenter
            x: slider.visualPosition * (slider.width - width)
        }
        onValueChanged: {
            gauge.value = Math.round(slider.value)
            console.log("Trying to send:", gauge.value)
            serialHandler.sendData(String(gauge.value) + "\n")
        }

    }
}

