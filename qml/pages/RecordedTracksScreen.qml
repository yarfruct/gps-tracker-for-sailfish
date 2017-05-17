import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0

Page{
    id:page
    Rectangle{
        SilicaListView {
            id: listView
            model: favoritePoint.retriveAllPoint(function(pointList){ listView.model = pointList.length});
            anchors.fill: parent
            header: PageHeader {
                title: qsTr("Recorded tracks: ")
            }
            // TODO: Implement recorded tracks managment.           
            VerticalScrollDecorator {}
        }
    }
    onStatusChanged: {
        if (status == PageStatus.Active) {
            pageStack.pushAttached(Qt.resolvedUrl("ImportedTracksScreen.qml"));
        }
    }
}
