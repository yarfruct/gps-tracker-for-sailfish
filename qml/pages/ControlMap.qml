import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    border.pixelAligned: parent.width
    width: 80
    height: 260
    color: "transparent"
    radius: 5
    IconButton {
        id:butZoom
        x: 0
        y: 0
        opacity: 0.8
        enabled: ((map.zoomLevel < 18) ? true : false)
        icon.source:  "file:buttons/zoom_button.png"
        icon.scale: (down) ? 0.14 : 0.15
        onClicked: {
            map.zoomLevel +=1
        }
    }
    IconButton {
        id:butUnzoom
        x: 0
        y: parent.height/3 + 5
        opacity: 0.8
        enabled: ((map.zoomLevel > 3) ? true : false)
        icon.source:  "file:buttons/unzoom_button.png"
        icon.scale: (down) ? 0.14 : 0.15
        onClicked: {
            map.zoomLevel -= 1
        }
    }
    IconButton {
        id: myPosition
        x: 0
        y: 2*parent.height/3 + 5
        opacity: 1
        enabled: ((map.zoomLevel > 2) ? true : false)
        icon.source:  "file:buttons/find_me_button.png"
        icon.scale: (down) ? 0.12 : 0.13
        onClicked: {
            map.center = positionSource.position.coordinate
        }
    }
}
