import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0
import QtPositioning 5.3
import QtLocation 5.0
import "../service"
import "../model"

Page{
    id:page

    SilicaListView {
        id: listView
        model: PointListModel {id: pointListModel}
        anchors.fill: parent
        header: PageHeader {
            title: qsTr("Favourite places:")
        }
        Label {
            id: ifNoPoint
            color: Theme.secondaryHighlightColor
            y: page.height / 2
            anchors.horizontalCenter: parent.horizontalCenter
        }
        delegate: BackgroundItem {
            id: delegate

            Label {
                id: pointView
                text: name + ': ' + latitude + ', ' + longetude
                x: Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                color: delegate.highlighted ? Theme.highlightColor : Theme.primaryColor
            }
            onClicked:{
                pageStack.push(Qt.resolvedUrl("MainScreen.qml"),
                               {latitude: latitude, longetude: longetude});
            }
        }
        VerticalScrollDecorator {}
    }

    function displayPoint(){
        listView.model.clear();
        dao.retriveAllPoint(function(points){
            for (var i = 0; i < points.length; i++) {
                var point = points.item(i)
                listView.model.addPoint(point.id, point.name, point.latitude, point.longetude)
                if(points.length == 0) {
                    ifNoPoint.text = qsTr("You don't have any point");
                }
            }
        });
    }
    Component.onCompleted: displayPoint()
}
