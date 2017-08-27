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
                        text: "Edit track"
                        onClicked: {
                            pageStack.push(Qt.resolvedUrl("SaveTrackScreen.qml"))
                            gpx.renameFile(fileName,'new'+fileName);

                            console.log("rename"+fileName)
                            console.log(gpx.size() + 'from edit')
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
            }
            VerticalScrollDecorator {}
            property variant folderModel
                        function updateModel() {
                            var folder = ""
                            if (folderModel) {
                                console.log(folderModel);
                                folder = folderModel.folder
                                folderModel.destroy()
                                console.log(folderModel);
                            }
                            console.log('was here')
                            console.log(folderModel)
                            //folderModel = modelComponent.createObject(listView, {"folder": folder})
                            listView.model = modelComponent.createObject(listView, {"folder": folder})
                        }
                        Component {
                            id: modelComponent
                            FolderListModel {}
                        }
                        Component.onCompleted: updateModel();

        }
    onStatusChanged: {
        if (status == PageStatus.Active) {
            pageStack.pushAttached(Qt.resolvedUrl("ImportedTracksScreen.qml"));
        }
    }
}
