
/*
Copyright 2017 Alexey Kallistov, Stepan Morozov, Gleb Vtorov,
Konstantin Samorodov, Andrey Vasilyev, Sergey Averkiev, Nikita Medvedev

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice,
this list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
this list of conditions and the following disclaimer in the documentation
and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its contributors
may be used to endorse or promote products derived from this software without
specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF
THE POSSIBILITY OF SUCH DAMAGE.
*/
import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0
import QtPositioning 5.3
import QtLocation 5.0
import "../service"
import "../model"

Page {
    id: page

    SilicaListView {
        id: listView
        model: PointListModel {
            id: pointListModel
        }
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
        delegate: ListItem {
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
                        page.view()
                    }
                }

                Button {
                    id: removeView
                    color: "green"
                    width: parent.parent.width * 0.2
                    text: 'on'
                    visible: isView
                    opacity: 0.8
                    onClicked: {
                        removeView.visible = false
                        addViev.visible = true
                        dao.updateView(id, false)
                        page.view()
                    }
                }
            }

            Text {
                id: pointViewName
                elide: Text.ElideRight
                anchors.left: parent.left
                anchors.right: rowButton.left
                font.pixelSize: 40
                text: name
                x: Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                color: delegate.highlighted ? Theme.highlightColor : Theme.primaryColor
            }
            Text {
                id: pointViewCoordinate
                elide: Text.ElideRight
                font.pixelSize: 25
                anchors.top: pointViewName.bottom
                anchors.left: parent.left
                anchors.right: rowButton.left
                text: latitude + ', ' + longitude
                x: Theme.horizontalPageMargin
                color: delegate.highlighted ? Theme.highlightColor : Theme.primaryColor
            }

            menu: ContextMenu {
                MenuLabel {
                    text: "Place setting"
                }
                MenuItem {
                    id: rename
                    text: "Rename place"
                    onClicked: {
                        var dialog = pageStack.push(Qt.resolvedUrl(
                                                        "RenamePlace.qml"), {
                                                        id: id
                                                    })
                        dialog.accepted.connect(function () {
                            displayPoint()
                        })
                    }
                }
                MenuItem {
                    id: remove
                    text: "Remove place"
                    onClicked: {
                        dao.removePoint(id)
                        listView.model.remove(model.index)
                        page.view()
                    }
                }
            }
            onClicked: {
                page.activated(latitude, longitude)
                pageStack.navigateBack()
            }
        }
        VerticalScrollDecorator {
        }
    }
    signal activated(double latitude, double longitude)
    signal view()
    function displayPoint() {
        listView.model.clear()
        dao.retriveAllPoint(function (points) {
            for (var i = 0; i < points.length; i++) {
                var point = points.item(i)
                listView.model.addPoint(point.id, point.name, point.latitude,
                                        point.longitude, point.isView)
                if (points.length === 0) {
                    ifNoPoint.text = qsTr("You don't have any point")
                }
            }
        })
    }
    Component.onCompleted:{
        displayPoint()
    }
}
