import QtQuick 2.0
import Sailfish.Silica 1.0

Rectangle {
    width: 100
    height: 40
    x: 25
    y: parent.height - 50
    color: "blue"
    radius: 5
    Label {
        font.pixelSize: 20
        x: 20
        color: "black"
        text: "test"
    }
}
