import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    property real pr: Theme.pixelRatio
    width: 80 * pr
    height: 260 * pr
    color: "transparent"
    radius: 5
    IconButton {
        id:butZoom
        anchors.right: parent.right
        y: 0
        opacity: 0.8
        enabled: ((map.zoomLevel < 18) ? true : false)
        icon.source:  "file:buttons/zoom_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: {
            map.zoomLevel +=1
        }
    }
    IconButton {
        id:butUnzoom
        anchors.right: parent.right
        y: parent.height/3 + 5
        opacity: 0.8
        enabled: ((map.zoomLevel > 3) ? true : false)
        icon.source:  "file:buttons/unzoom_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: {
            map.zoomLevel -= 1
        }
    }
    IconButton {
        id: myPosition
        anchors.right: parent.right
        y: 2*parent.height/3 + 5
        opacity: 1
        enabled: ((map.zoomLevel > 2) ? true : false)
        icon.source:  "file:buttons/find_me_button.png"
        icon.scale: (down) ? 0.12 * pr : 0.13 * pr
        onClicked: {
            map.center = positionSource.position.coordinate
        }
    }
}
