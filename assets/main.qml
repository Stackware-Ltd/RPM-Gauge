import QtQuick
import RPMGauge 1.0

Window {
    id: rootWindow
    width: resp.getScreenWidth()
    height: resp.getScreenHeight()
    visible: true
    visibility: Window.FullScreen
    title: qsTr("RPM Gauge")
    color: "#000000"

    FontLoader { id: barlow_regular; source: "qrc:/RPMGauge/assets/fonts/barlow/Barlow-Regular.ttf" }
    FontLoader { id: barlow_bold; source: "qrc:/RPMGauge/assets/fonts/barlow/Barlow-Bold.ttf" }
    FontLoader { id: barlow_condensed_bold; source: "qrc:/RPMGauge/assets/fonts/barlow-condensed/BarlowCondensed-Bold.ttf" }

    RPMGauge {
        id: rpmGauge
        size: resp.average(rootWindow.height)
        enableAnimation: false
        units: "RPM"
        minRPM: 0
        maxRPM: 11000

        anchors.centerIn: parent
    }
}
