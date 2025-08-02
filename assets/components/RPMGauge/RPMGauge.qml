import QtQuick 2.15
import QtQuick.Controls 2.15
import RPMGauge 1.0

Item {
    id: root
    implicitWidth: root.size
    implicitHeight: root.size

    property real size: 331
    property real rpm: serial.rpm
    property int minRPM: 0
    property int maxRPM: 50
    property string units: "RPM"
    property bool enableAnimation: true

    function mapRpmToRotation(x) {
        if(x >= root.maxRPM) {
            return 150
        }
        else if(x <= root.minRPM) {
            return -150
        }
        else {
            return -150 + (300/root.maxRPM) * x;
        }
    }

    Image {
        id: gaugeBackground
        anchors.fill: parent
        source: "qrc:/RPMGauge/assets/images/gauge_background.svg"
        fillMode: Image.PreserveAspectFit
        sourceSize: Qt.size(gaugeBackground.width, gaugeBackground.height)

        anchors.centerIn: parent

        Image {
            id: gaugeInnerRing
            height: root.size * 0.09
            width: root.size * 0.09
            source: "qrc:/RPMGauge/assets/images/gauge_inner_ring.svg"
            fillMode: Image.PreserveAspectFit
            sourceSize: Qt.size(bottomGlow.width, bottomGlow.height)

            anchors.centerIn: parent
        }

        Rectangle {
            id: gaugeNeedle
            height: root.size * 0.3
            width: root.size * 0.009
            color: "#F91C4E"
            radius: width/2
            z: -1

            transformOrigin: Item.Bottom
            rotation: root.mapRpmToRotation(root.rpm)

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.verticalCenter

            Image {
                id: bottomGlow
                height: root.size * 0.543
                width: root.size * 0.006
                source: "qrc:/RPMGauge/assets/images/gauge_needle_glow_red.svg"
                fillMode: Image.PreserveAspectFit
                sourceSize: Qt.size(bottomGlow.width, bottomGlow.height)

                anchors.centerIn: parent
            }

            Behavior on rotation {
                NumberAnimation { duration: 500 }
            }
        }

        Repeater {
            id:gaugeFlareBlueRepeater
            model: ListModel {
                ListElement {rotation: -30}
                ListElement {rotation: 40}
                ListElement {rotation: 100}
                ListElement {rotation: 190}
            }

            delegate: Item {
                id: blueflareExtension
                width: root.size * 0.407
                opacity: 0.9
                visible: enableAnimation

                transformOrigin: Item.Right
                rotation: model.rotation

                RotationAnimation {
                    target: blueflareExtension
                    duration: 60000
                    from: model.rotation
                    to: model.rotation + 360
                    running: root.enableAnimation
                    loops: Animation.Infinite
                }

                SequentialAnimation {
                    loops: Animation.Infinite
                    running: root.enableAnimation

                    NumberAnimation {
                        target: blueflareExtension
                        property: "opacity"
                        duration: 2000
                        from: 1
                        to: 0.5
                    }
                    NumberAnimation {
                        target: blueflareExtension
                        property: "opacity"
                        duration: 2000
                        from: 0.5
                        to: 1
                    }
                    NumberAnimation {
                        target: blueflareExtension
                        property: "opacity"
                        duration: 3000
                        from: 1
                        to: 1
                    }
                }

                anchors.right: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                Image {
                    id: gaugeFlareBlue
                    height: root.size * 0.35
                    width: root.size * 0.135
                    source: "qrc:/RPMGauge/assets/images/gauge_needle_glow_blue.svg"
                    fillMode: Image.PreserveAspectFit
                    sourceSize: Qt.size(gaugeFlareBlue.width, gaugeFlareBlue.height)

                    anchors.horizontalCenter: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        Repeater {
            id:gaugeFlarePurpleRepeater
            model: ListModel {
                ListElement {rotation: 30}
                ListElement {rotation: 90}
                ListElement {rotation: 150}
            }

            delegate: Item {
                id: purpleflareExtension
                width: root.size * 0.347
                opacity: 0.7

                transformOrigin: Item.Right
                rotation: model.rotation

                SequentialAnimation {
                    loops: Animation.Infinite
                    running: root.enableAnimation

                    NumberAnimation {
                        target: purpleflareExtension
                        property: "opacity"
                        duration: 2000
                        from: 0.7
                        to: 0.3
                    }
                    NumberAnimation {
                        target: purpleflareExtension
                        property: "opacity"
                        duration: 2000
                        from: 0.3
                        to: 0.7
                    }
                    NumberAnimation {
                        target: purpleflareExtension
                        property: "opacity"
                        duration: 3000
                        from: 0.7
                        to: 0.7
                    }
                }

                anchors.right: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                Image {
                    id: gaugeFlarePurple
                    height: root.size * 0.468
                    width: root.size * 0.117
                    source: "qrc:/RPMGauge/assets/images/gauge_needle_glow_purple.svg"
                    fillMode: Image.PreserveAspectFit
                    sourceSize: Qt.size(gaugeFlarePurple.width, gaugeFlarePurple.height)

                    anchors.horizontalCenter: parent.left
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        Label {
            id: rpmLabel
            text: Math.floor(root.rpm)
            color: "#FFFFFF"
            font.family: din_condensed_bold.font.family
            font.pixelSize: root.size * 0.08
            font.weight: Font.Bold
            font.italic: true
            horizontalAlignment: Text.AlignHCenter

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: root.size * 0.196

            Label {
                id: units
                text: root.units
                color: "#FFFFFF"
                font.family: din_condensed_bold.font.family
                font.pixelSize: root.size * 0.040
                font.weight: Font.Normal
                font.italic: true
                horizontalAlignment: Text.AlignHCenter
                z: -1

                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.bottom
                anchors.topMargin: -root.size * 0.006
            }
        }
    }

    Item {
        id: rpmTicks
        // visible: false
        anchors.fill: parent
        z: -2

        Repeater {
            id: tickRepeater
            model: ListModel {
                id: tickModel
                ListElement { value: "0"; xPos: 0.3598; yPos: 0.7273 }
                ListElement { value: "5"; xPos: 0.2541; yPos: 0.6216 }
                ListElement { value: "10"; xPos: 0.2118; yPos: 0.4796 }
                ListElement { value: "15"; xPos: 0.2511; yPos: 0.3316 }
                ListElement { value: "20"; xPos: 0.3447; yPos: 0.2349 }
                ListElement { value: "25"; xPos: 0.4837; yPos: 0.1956 }
                ListElement { value: "30"; xPos: 0.6287; yPos: 0.2349 }
                ListElement { value: "35"; xPos: 0.7073; yPos: 0.3346 }
                ListElement { value: "40"; xPos: 0.7526; yPos: 0.4796 }
                ListElement { value: "45"; xPos: 0.7103; yPos: 0.6216 }
                ListElement { value: "50"; xPos: 0.6317; yPos: 0.7183 }
            }

            delegate: Label {
                text: model.value
                color: "#FFFFFF"
                font.family: din_condensed_bold.font.family
                font.pixelSize: root.size * 0.05
                font.weight: Font.Normal
                horizontalAlignment: Text.AlignHCenter
                transformOrigin: Item.Center

                anchors.top: parent.top
                anchors.left: parent.left
                anchors.topMargin: root.size * model.yPos - (height/4.5)
                anchors.leftMargin: root.size * model.xPos - (width/3.5)
            }
        }
    }

    Component.onCompleted: {
        var tickRange = maxRPM - minRPM
        var tickOffset = tickRange / 10

        for(let i = 0; i < 11; i++) {
            tickModel.setProperty(i, "value", (minRPM + (i * tickOffset)).toString())
        }
    }
}
