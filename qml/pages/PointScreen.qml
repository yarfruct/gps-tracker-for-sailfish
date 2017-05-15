import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0

Page{
    id:page


    SilicaListView {
        id: listView
        model: favoritePoint.retriveAllPoint(function(pointList){ listView.model = pointList.length});
        anchors.fill: parent
        header: PageHeader {
            title: qsTr("Favorite point")
        }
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
            onClicked: console.log("Clicked " + index)
            Component.onCompleted: displayPoint();
        }
        VerticalScrollDecorator {}
    }
}
