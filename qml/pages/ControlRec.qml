import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    border.pixelAligned: parent.width
    width: 260
    height: 120
    color: "transparent"
    radius: 5
    IconButton {
        id:record
        visible: true
        opacity: 0.8
        icon.source:  "file:buttons/record_button.png"
        icon.scale: (down) ? 0.22 : 0.23
        x: parent.width - 110
        y: 20
        onClicked: {
            record.visible = false
            stop.visible = true
            pause.visible = true
            //mapline.path = []
            rec = true
        }
    }
    IconButton {
        id:stop
        visible: false
        x: parent.width - 240
        y: 20
        opacity: 0.8
        icon.source:  "file:buttons/stop_button.png"
        icon.scale: (down) ? 0.22 : 0.23
        onClicked: {
            rec = false
            pause.visible = false
            record.visible = true
            stop.visible = false
            pageStack.push(Qt.resolvedUrl("SaveTrackScreen.qml"))
        }
    }
    IconButton {
        id:pause
        visible: false
        x: parent.width - 110
        y: 20
        opacity: 0.8
        icon.source:  "file:buttons/pause_button.png"
        icon.scale: (down) ? 0.22 : 0.23
        onClicked: {
            pause.visible = false
            record.visible = true
            rec = false
        }
    }
}


