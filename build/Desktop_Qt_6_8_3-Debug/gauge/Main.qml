import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Shapes 1.15

ApplicationWindow {
    visible: true
    width: 400
    height: 400
    title: "Gauge using Dial"
    color: "#1B2F3D"

    // Bind currentValue directly to value from C++
    property int minValue: 0
    property int maxValue: 3500
    property int currentValue: serialBridge.currentValue   // ✅ C++ value

    Rectangle {
        id: gaugeContainer
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 20
        width: 300
        height: 300
        radius: width / 2
        color: "#0D1B2A"
        border.color: "#888"
        border.width: 10
        focus: true

        // Dial is now read-only (no user control)
        Dial {
            id: dial
            anchors.centerIn: parent
            from: minValue
            to: maxValue
            stepSize: 10
            value: currentValue            // ✅ auto-update
            snapMode: Dial.SnapAlways
            live: true
            enabled: false             // ✅ disables user changes
            background: Rectangle { color: "transparent" }
        }

        // Tick marks
        Repeater {
            id: tickRepeater
            model: 71
            Rectangle {
                property int tickValue: index * 50
                width: 2
                height: {
                    if (tickValue % 500 === 0) return 15;
                    else if (tickValue % 250 === 0) return 12;
                    else return 8;
                }
                color: {
                    if (tickValue % 500 === 0) return "#FF5733";
                    else if (tickValue % 250 === 0) return "#33FF57";
                    else return "#3388FF";
                }

                x: gaugeContainer.width / 2 - width / 2
                y: 10

                transform: Rotation {
                    origin.x: width / 2
                    origin.y: gaugeContainer.height / 2 - 10
                    angle: (tickValue - minValue) / (maxValue - minValue) * 270 - 135
                }

                Text {
                    visible: tickValue % 500 === 0
                    text: tickValue
                    color: "#FFFFFF"
                    font.pixelSize: 12
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.top
                    anchors.bottomMargin: 5
                }
            }
        }

        // Needle rotates automatically based on currentValue
        Rectangle {
            id: needle
            width: 4
            height: gaugeContainer.height / 2
            radius: 2
            anchors.horizontalCenter: parent.horizontalCenter

            gradient: Gradient {
                GradientStop { position: 0.0; color: "#FF0000" }
                GradientStop { position: 0.5; color: "#FFFF00" }
                GradientStop { position: 1.0; color: "#00FF00" }
            }

            transform: Rotation {
                origin.x: needle.width / 2
                origin.y: needle.height
                angle: (currentValue - minValue) / (maxValue - minValue) * 270 - 135
            }
        }

        // Center pin
        Rectangle {
            width: 20
            height: 20
            radius: 10
            anchors.centerIn: parent
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#AAAAAA" }
                GradientStop { position: 0.5; color: "#FFFFFF" }
                GradientStop { position: 1.0; color: "#AAAAAA" }
            }
            border.color: "#333333"
            border.width: 2
        }

        // Display numeric value
        Rectangle {
            width: 100
            height: 30
            color: "#0D1B2A"
            radius: 5
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 19

            Text {
                text: Math.round(currentValue) + ""   // ✅ updates automatically
                color: "#FFFFFF"
                font.pixelSize: 18
                font.bold: true
                anchors.centerIn: parent
            }
        }
    }

    // (Optional) Console log when value changes in QML
    Connections {
        target: serialBridge
        function onCurrentValueChanged() {
            console.log("📩 QML received:", currentValue)
        }
    }
}
