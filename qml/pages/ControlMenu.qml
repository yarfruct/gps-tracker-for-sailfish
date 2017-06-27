import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    border.pixelAligned: parent.width
    width: 80
    height: 180
    color: "transparent"
    radius: 5
    IconButton {
        id: tracksOpenButton
        x: parent.width - 80
        y: 0
        opacity: 0.8
        icon.source:  "file:buttons/tracks_button.png"
        icon.scale: (down) ? 0.14 : 0.15
        onClicked: pageStack.push(Qt.resolvedUrl("RecordedTracksScreen.qml"))
    }
    IconButton {
        id: placesOpenButton
        x: parent.width - 80
        y: parent.height/2 + 10
        opacity: 0.8
        icon.source:  "file:buttons/places_button.png"
        icon.scale: (down) ? 0.14 : 0.15
        onClicked: pageStack.push(Qt.resolvedUrl("PlaceScreen.qml"))
    }
}
