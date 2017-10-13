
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
import QtLocation 5.0
import harbour.gps.tracker.GPXWrapper 1.0
import "../service"
import "../model"

Page {
    property var flag
    property alias place: map.center
    property bool rec: false
    id: page
    allowedOrientations: Orientation.All
    Plugin {
        id: osmPlugin
        allowExperimental: true
        preferred: ["osm"]
        required.mapping: Plugin.AnyMappingFeatures
        required.geocoding: Plugin.AnyGeocodingFeatures
    }
    PositionSource {
        id: positionSource
        active: true
        nmeaSource: "test.log"
        onPositionChanged: {
            if (rec == true) {
                mapline.addCoordinate(position.coordinate)
                gpx.appendPoint(position.coordinate.latitude,
                                position.coordinate.longitude)
            }
        }
    }
    Rectangle {
        id: rectangleMap
        width: parent.width
        height: parent.height
        Map {
            id: map
            anchors.fill: rectangleMap
            plugin: osmPlugin
            gesture.enabled: true
            zoomLevel: 5
            minimumZoomLevel: 3
            center: QtPositioning.coordinate(55.67, 37.56)
            MapPolyline {
                id: mapline
                line.width: 3
                line.color: 'blue'
            }
            MapQuickItem {
                id: mapQuickItem
                coordinate: positionSource.position.coordinate
                sourceItem: Image {
                    id: image
                    width: 35
                    height: 50
                    source: "file:buttons/main_marker.png"
                }
                anchorPoint.x: image.width / 2
                anchorPoint.y: image.height
            }
            MapItemView {
                id: mapView
                model: MapViewModel {
                    id: mapViewModel
                }
                delegate: mapPlace
            }
            Component {
                id: mapPlace
                MapQuickItem {
                    coordinate: QtPositioning.coordinate(latitude, longitude)
                    sourceItem: Image {
                        id: imagePlace
                        width: 35
                        height: 50
                        source: "file:buttons/additional_marker.png"
                    }
                    anchorPoint.x: imagePlace.width / 2
                    anchorPoint.y: imagePlace.height
                }
            }
            onZoomLevelChanged: page.scale()
            MouseArea {
                width: rectangleMap.width
                height: rectangleMap.height
                onPressAndHold: {
                    pageStack.push(Qt.resolvedUrl("SavePlace.qml"), {
                                       latitude: ((map.toCoordinate(
                                                       Qt.point(
                                                           mouse.x,
                                                           mouse.y))).latitude),
                                       longitude: ((map.toCoordinate(
                                                        Qt.point(
                                                            mouse.x,
                                                            mouse.y))).longitude)
                                   })
                }
            }
        }
    }

    /*PlaceScreen{
                onActivated: center = QtPositioning.coordinate(latitude, longitude)
                                }*/
    ControlMenu {
        anchors.right: parent.right
        anchors.rightMargin: 5
        y: parent.height * 0.1
    }
    ControlMap {
        anchors.right: parent.right
        anchors.rightMargin: 5
        y: parent.height * 0.45
    }
    ControlRec {
        anchors.right: parent.right
        anchors.rightMargin: 5
        y: parent.height * 0.8
    }
    /*ScaleMap{
                anchors.left: parent.left
                                    anchors.bottom: parent.bottom
                                                            }*/
    Label {
        id: scaleLabel
        font.pixelSize: 16
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: imageScale.horizontalCenter
        color: "black"
        text: 'x'
    }
    Image {
        id: imageScale
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        opacity: 0.6
        width: 294 / 2.54
        height: parent.parent.height * 0.05
        source: "file:images/scale.png"
    }
    function scale() {
        var s
        s = 4007570 * (Math.abs(Math.cos(map.center.latitude))) / Math.pow(
                    2, (map.zoomLevel + 8))
        s = (s * 294) / 2.54
        s = s.toFixed(2)
        scaleLabel.text = s + 'm в 1cm'
    }
    function pointView() {
        mapView.model.clear()
        dao.retriveAllPoint(function (points) {
            for (var i = 0; i < points.length; i++) {
                var point = points.item(i)
                if (point.isView === 1) {
                    mapView.model.addView(point.id, point.latitude,
                                          point.longitude)
                }
            }
        })
    }
    onStatusChanged: {
        pointView()
    }
}
