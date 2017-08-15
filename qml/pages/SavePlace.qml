import QtQuick 2.0
import Sailfish.Silica 1.0
import "../service"

Dialog {
    property var latitude
    property var longitude
    Column {
        width: parent.width
        DialogHeader {
            id: dialog
            acceptText: qsTr("Save")
            cancelText: qsTr("Cancel")
        }
        Label {
            id: saveNameLabel
            text: qsTr("Name place: ")
            x: Theme.horizontalPageMargin
            color: Theme.highlightColor
        }
        TextField {
            id: nameTextField
            width: parent.width
            focus: true
            placeholderText: qsTr("Place")
            label:qsTr("Place")
        }
    }
    onAccepted: {
        dao.createPoint(nameTextField.text, latitude, longitude)
    }

    onRejected: {
    }
}
