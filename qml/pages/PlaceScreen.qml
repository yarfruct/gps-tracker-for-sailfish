import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0
import QtPositioning 5.3
import QtLocation 5.0
import "../service"
import "../model"

Page{
    id: page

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

            Row {
                id: rowButton
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                Button {
                    id: addViev
                    color: "red"
                    width: parent.parent.width * 0.2
                    text: 'off'
                    visible: !isView
                    opacity: 0.8
                    onClicked: {
                        addViev.visible = false
                        removeView.visible = true
                        dao.updateView(id, true)
                    }
                }

                Button {
                    id:removeView
                    color: "green"
                    width: parent.parent.width * 0.2
                    text: 'on'
                    visible: isView
                    opacity: 0.8
                    onClicked: {
                        removeView.visible = false
                        addViev.visible = true
                        dao.updateView(id, false)
                    }
                }
            }

            Label {
                id: pointView
                anchors.left: parent.left
                anchors.right: rowButton.left
                text: name + ': ' + latitude + ', ' + longetude
                x: Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                color: delegate.highlighted ? Theme.highlightColor : Theme.primaryColor
            }
            onClicked:{

                pageStack.navigateBack();
               // mainScreen.panMap(id)
                /*pageStack.pop(Qt.resolvedUrl("MainScreen.qml"),
                                                       {place: QtPositioning.coordinate(latitude, longetude)});*/
            }
        }
        VerticalScrollDecorator {}
    }

    function displayPoint(){
        listView.model.clear();
        dao.retriveAllPoint(function(points){
            for (var i = 0; i < points.length; i++) {
                var point = points.item(i)
                listView.model.addPoint(point.id, point.name, point.latitude, point.longetude, point.isView)
                if(points.length === 0) {
                    ifNoPoint.text = qsTr("You don't have any point");
                }
            }
        });
    }
    Component.onCompleted: displayPoint()
}
