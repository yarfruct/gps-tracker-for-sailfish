import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    property real pr: Theme.pixelRatio
    width: 80 * pr
    height: 180 * pr
    color: "transparent"
    radius: 5
    IconButton {
        id: tracksOpenButton
        anchors.right: parent.right
        y: 0
        opacity: 0.8
        icon.source:  "file:buttons/tracks_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: pageStack.push(Qt.resolvedUrl("RecordedTracksScreen.qml"))
    }
    IconButton {
        id: placesOpenButton
        anchors.right: parent.right
        y: parent.height/2 + 10
        opacity: 0.8
        icon.source:  "file:buttons/places_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: pageStack.push(Qt.resolvedUrl("PlaceScreen.qml"))
    }
}
