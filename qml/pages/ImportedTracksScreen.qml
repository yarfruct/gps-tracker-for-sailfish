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
              folder: "file:///home/nemo/Tracks/ImportedTracks"
              showDirs: true
              sortField: "Time"
              showFiles: true
              nameFilters: ["*.gpx"]
             }
            header: PageHeader {
                title: qsTr("Imported tracks:")
                anchors.left: parent.left
            }
            delegate:ListItem {
                  id: fileDelegate
                  Text {
                      id: fN
                      color: "#3ceaf9"
                      text: qsTr(fileName)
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
                          id: rename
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
}
