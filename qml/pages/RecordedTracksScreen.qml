import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1
import harbour.gps.tracker.GPXWrapper 1.0

Page{
    id:page
        SilicaListView {
            id: listView
            anchors.fill: parent
            anchors.margins: 10
            model:  FolderListModel
            {
                id: folderModel
                folder: "file:///home/nemo/Tracks/RecordedTracks"
                showDirs: true
                sortField: "Time"
                showFiles: true
                nameFilters: ["*.gpx"]
            }
            header: PageHeader {
                title: qsTr("Recorded tracks: ")
            }
            function updateModel() {
                    var folder = "file:///home/nemo/Tracks/RecordedTracks"
                    if (folderModel) {
                        folder = folderModel.folder
                        folderModel.destroy()
                    }
                    folderModel = modelComponent.createObject(listView, {"folder": folder})
            }
            delegate: ListItem {
                id: fileDelegate
                Text {
                    id: fN
                    color: "#3ceaf9"
                    text: qsTr(fileName);
                    font.family: "Calibri"
                    font.pointSize: 25
                 }
                onClicked: {
                    console.log(fileName + " selected" )
                }
                menu: ContextMenu{
                    MenuLabel{
                        text: "Track setting"
                    }
                    MenuItem{
                        text: "Rename track"
                        onClicked: {
                            gpx.renameFile(fileName,'new'+fileName);
                            console.log("rename"+fileName)
                        }
                    }
                    MenuItem{
                        text: "Remove track"
                        onClicked: {
                            gpx.removeFile(fileName);
                            console.log("remove"+fileName)
                        }
                    }

                }
                Component {
                    id: modelComponent
                    FolderListModel {}
                }
            }
            VerticalScrollDecorator {}

            Component.onCompleted: updateModel()
        }
    onStatusChanged: {
        if (status == PageStatus.Active) {
            pageStack.pushAttached(Qt.resolvedUrl("ImportedTracksScreen.qml"));
        }
    }
}
