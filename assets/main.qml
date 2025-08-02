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

    FontLoader { id: din_condensed_bold; source: "qrc:/RPMGauge/assets/fonts/din-condensed-bold.ttf" }
    FontLoader { id: din_next_lt_arabic_bold; source: "qrc:/RPMGauge/assets/fonts/din-next-lt-alabic-bold.ttf" }
    FontLoader { id: din_next_lt_arabic_regular; source: "qrc:/RPMGauge/assets/fonts/din-next-lt-alabic-regular.ttf" }
    FontLoader { id: din_next_lt_pro_bold; source: "qrc:/RPMGauge/assets/fonts/din-next-lt-pro-bold.otf" }
    FontLoader { id: din_next_lt_pro_medium; source: "qrc:/RPMGauge/assets/fonts/din-next-lt-pro-medium.otf" }
    FontLoader { id: din_next_lt_pro_regular; source: "qrc:/RPMGauge/assets/fonts/din-next-lt-pro-regular.otf" }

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
