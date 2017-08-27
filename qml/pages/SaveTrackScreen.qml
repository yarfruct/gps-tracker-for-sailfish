import QtQuick 2.0
import Sailfish.Silica 1.0
import harbour.gps.tracker.GPXWrapper 1.0

Dialog {
    Column {
        width: parent.width
        DialogHeader {
            id: savedialog
            acceptText: qsTr("Save")
            cancelText: qsTr("Cancel")
        }
        Label {
            id: saveNameLabel
            text: qsTr("Track: ")
            x: Theme.horizontalPageMargin
            color: Theme.highlightColor
        }
        TextField {
            id: nameTextField
            width: parent.width
            focus: true
            placeholderText: qsTr("Track-01.05.2017.12:30")
            label:qsTr("Track-01.05.2017.12:30")
        }
        Label {
            id: saveAboutLabel
            text: qsTr("About track: ")
            x: Theme.horizontalPageMargin
            color: Theme.highlightColor
        }
        TextArea {
            id: aboutTextArea
            width: parent.width
            height: 240
            color: "white"
            placeholderText: qsTr("Something about the track")
            label:qsTr("Something about the track")
        }
    }
    onAccepted: {
        gpx.toFile(nameTextField.text)
        console.log('from save' + gpx.size())
        gpx.clean()
        console.log(previousPage(Page))
        console.log("save")

    }

    onRejected: {
        gpx.clean()
        console.log("delete")
    }

    onDone: {
        console.log(gpx.size())
    }
}
