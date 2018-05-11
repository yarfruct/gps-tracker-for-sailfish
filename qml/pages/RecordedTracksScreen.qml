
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
import QtPositioning 5.3
import Qt.labs.folderlistmodel 2.1
import harbour.gps.tracker.GPXWrapper 1.0

Page {
    property var mapline

    id: page
    SilicaListView {
        id: listView
        anchors.fill: parent
        anchors.margins: 10
        model: FolderListModel {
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
                text: qsTr(fileName)
                font.family: "Calibri"
                font.pointSize: 25
            }
            onClicked: {
                console.log(gpx.parseFile(filePath));
                mapline.parent.parent.parent.rec = false;
                mapline.path = getPath();
                pageStack.pop();
            }
            menu: ContextMenu {
                MenuLabel {
                    text: "Track setting"
                }
                MenuItem {
                    text: "Edit track"
                    onClicked: {
                        pageStack.push(Qt.resolvedUrl("SaveTrackScreen.qml"))
                        gpx.renameFile(fileName, 'new' + fileName)
                    }
                }
                MenuItem {
                    text: "Remove track"
                    onClicked: {
                        gpx.removeFile(fileName)
                    }
                }
            }
        }
        VerticalScrollDecorator {
        }
        property variant folderModel
        function updateModel() {
            var folder = ""
            if (folderModel) {
                folder = folderModel.folder
                folderModel.destroy()
            }
            listView.model = modelComponent.createObject(listView, {
                                                             folder: folder
                                                         })
        }
        Component {
            id: modelComponent
            FolderListModel {
            }
        }
        Component.onCompleted: updateModel()
    }

    onStatusChanged: {
        if (status == PageStatus.Active) {
            pageStack.pushAttached(Qt.resolvedUrl("ImportedTracksScreen.qml"))
        }
    }

    function getPath() {
        return gpx.path().map(function(item) {
            return QtPositioning.coordinate(item.latitude, item.longtitude, item.altitude);
        });
    }
}
