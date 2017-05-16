import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0

Page{
    id:page
    // onCompleted: pageStack.pushAttached(Qt.resolvedUrl("CommunitiesPage.qml"), {"pageStack": pageStack})
    Rectangle{
        SilicaListView {
            id: listView
            model: favoritePoint.retriveAllPoint(function(pointList){ listView.model = pointList.length});
            anchors.fill: parent
            header: PageHeader {
                title: qsTr("Imported tracks: ")
            }
            // TODO: Implement imported tracks managment.
            /*
            delegate: BackgroundItem {
                id: delegate

                Label {
                     id: pointView
                    text: qsTr("Item") + " " + model.index

                    x: Theme.horizontalPageMargin
                    anchors.verticalCenter: parent.verticalCenter
                    color: delegate.highlighted ? Theme.highlightColor : Theme.primaryColor
                }
                function displayPoint(){
                    favoritePoint.retriveAllPoint(function(pointList){
                        var points = "Point";
                        var point = pointList.item(listView.model.index);
                        points = point.name + " " + point.id + ": " + point.latitude + ", " + point.longetude + " \n"
                        pointView.text = points
                    });
                }

            } */


            VerticalScrollDecorator {}
        }
    }

    /* Button {
                text: "Next page"
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: pageStack.pushAttached("TrackPage.qml")
                // pageStack.pushAttached("TrackPage.qml")
            } */
}
