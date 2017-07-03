import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    property real pr: Theme.pixelRatio
    width: 260 * pr
    height: 120 * pr
    color: "transparent"
    radius: 5
    IconButton {
        id:record
        visible: true
        opacity: 0.8
        icon.source:  "file:buttons/record_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        anchors.right: parent.right
        anchors.rightMargin: 20
        y: 20
        onClicked: {
            mapline.visible = true
            record.visible = false
            stop.visible = true
            pause.visible = true
            rec = true
        }
    }
    IconButton {
        id:stop
        visible: false
        anchors.left: parent.left
        anchors.leftMargin: 20
        y: 20
        opacity: 0.8
        icon.source:  "file:buttons/stop_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        onClicked: {
            rec = false
            pause.visible = false
            record.visible = true
            stop.visible = false
            mapline.visible = false
            pageStack.push(Qt.resolvedUrl("SaveTrackScreen.qml"))
            mapline.path = []
        }
    }
    IconButton {
        id:pause
        visible: false
        anchors.right: parent.right
        anchors.rightMargin: 20
        y: 20
        opacity: 0.8
        icon.source:  "file:buttons/pause_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        onClicked: {
            mapline.visible = true
            pause.visible = false
            record.visible = true
            rec = false
        }
    }
}


