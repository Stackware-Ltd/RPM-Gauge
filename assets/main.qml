import QtQuick
import components 1.0

Window {
    width: 720
    height: 720
    visible: true
    title: qsTr("RPM Gauge")

    property int baseAssetWidth: 720
    property int baseAssetHeight: 720
    property real respWidthFactor: width / baseAssetWidth
    property real respHeightFactor: height / baseAssetHeight
    property real respAvgFactor: Math.sqrt(Math.pow(respWidthFactor, 2) + Math.pow(respHeightFactor, 2))

    RPMGauge {
        id: rpmGauge
        width: 751 * respWidthFactor * 0.4
        height: 751 * respHeightFactor * 0.4
        value: outputcontroller.rpm2
        anchors {
            top: parent.top
            left: parent.left
            topMargin: 212 * respHeightFactor * 0.30
            leftMargin: 1018 * respWidthFactor * 0.535
        }
    }
}
