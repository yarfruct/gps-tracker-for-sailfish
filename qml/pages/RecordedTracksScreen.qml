import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1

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
            delegate:ListItem {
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
                              console.log("rename"+fileName)
                          }
                      }
                      MenuItem{
                          text: "Remove track"
                          onClicked: {
                              console.log("remove"+fileName)
                          }
                      }
                  }
           }
            VerticalScrollDecorator {}
        }
    onStatusChanged: {
        if (status == PageStatus.Active) {
            pageStack.pushAttached(Qt.resolvedUrl("ImportedTracksScreen.qml"));
        }
    }
}
