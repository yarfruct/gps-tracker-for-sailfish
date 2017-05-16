/*
  Copyright (C) 2013 Jolla Ltd.
  Contact: Thomas Perl <thomas.perl@jollamobile.com>
  All rights reserved.

  You may use this file under the terms of BSD license as follows:

  Redistribution and use in source and binary forms, with or without
  modification, are permitted provided that the following conditions are met:
    * Redistributions of source code must retain the above copyright
      notice, this list of conditions and the following disclaimer.
    * Redistributions in binary form must reproduce the above copyright
      notice, this list of conditions and the following disclaimer in the
      documentation and/or other materials provided with the distribution.
    * Neither the name of the Jolla Ltd nor the
      names of its contributors may be used to endorse or promote products
      derived from this software without specific prior written permission.

  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
  ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
  WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
  DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDERS OR CONTRIBUTORS BE LIABLE FOR
  ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
  (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
  LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
  ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
  (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
  SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*/

import QtQuick 2.0
import Sailfish.Silica 1.0
import QtPositioning 5.3
import QtLocation 5.0

Page {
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
            if (rec == true)
                mapline.addCoordinate(position.coordinate)
        }
    }
    Rectangle {
        id:rectangleMap
        width:parent.width
        height: parent.height
        Map {
            id: map
            anchors.fill: rectangleMap
            plugin: osmPlugin
            gesture.enabled: true
            zoomLevel: 5
            center: QtPositioning.coordinate(55.67, 37.56)
            MapPolyline {
                id: mapline
                line.width: 3
                line.color: 'green'
            }
            MapQuickItem{
                id: mapQuickItem
                coordinate: positionSource.position.coordinate
                sourceItem: Image{
                    id: image
                    width: 35
                    height: 50
                    source: "file:mapMarker.png"
                }
                anchorPoint.x: image.width/2
                anchorPoint.y: image.height
            }
        }
    }
    Rectangle {
        id: controlRec
        width: 205
        height: 70
        x: parent.width-205
        y: parent.height * 0.8
        color: "transparent"
        radius: 5
        Button {
            id:record
            width: 100
            visible: true
            color: "red"
            x: parent.width-100
            y: 0
            text: qsTr("Rec")
            onClicked: {
                record.visible = false
                stop.visible = true
                pause.visible = true
                //mapline.path = []
                rec = true
            }
        }
        Button {
            id:stop
            width: 100
            color: "black"
            visible: false
            x: parent.width-205
            y: 0
            text: qsTr("Stop")
            onClicked: {
                rec = false
                pause.visible = false
                record.visible = true
                stop.visible = false
                pageStack.push(Qt.resolvedUrl("SaveTrack.qml"))
            }
        }
        Button {
            id:pause
            width: 100
            color: "gray"
            visible: false
            x: parent.width-100
            y: 0
            text: qsTr("Pause")
            onClicked: {
                pause.visible = false
                record.visible = true
                rec = false
            }
        }
    }
    Rectangle {
        id: controlMap
        width: 50
        height: 215
        x: parent.width-50
        y: parent.height * 0.5
        color: "transparent"
        radius: 5
        Button {
            id:butZoom
            width: 50
            x: 0
            y: 0
            color: "blue"
            opacity: 1
            text: qsTr("+")
            onClicked: {
                map.zoomLevel +=1
            }
        }
        Button {
            id:butUnzoom
            width: 50
            x: 0
            y: parent.height/3
            color: "blue"
            opacity: 1
            text: qsTr("-")
            onClicked: {
                map.zoomLevel -= 1
            }
        }
        Button {
            id: myPosition
            width: 50
            x: 0
            y: 2*parent.height/3
            color: "green"
            opacity: 1
            text: qsTr("Me")
            onClicked: {
                map.center = positionSource.position.coordinate
            }
        }
    }
    Rectangle {
        id: scaleView
        width: 100
        height: 40
        x: 25
        y: parent.height - 50
        color: "blue"
        radius: 5
        Label {
            font.pixelSize: 20
            x: 20
            color: "black"
            text: "test"
        }


    }
    Button {
        id: tracksOpenButton
        //anchors.fill: rectangleButton
        color: "blue"
        width: 100
        x: parent.width-100
        y: 50
        text: qsTr("Tracks")
        onClicked: pageStack.push(Qt.resolvedUrl("RecordedTracksScreen.qml"))
    }
    Button {
        id: placesOpenButton
        //anchors.fill: rectangleButton
        color: "blue"
        width: 100
        x: parent.width-100
        y: 150
        text: qsTr("Places")
        onClicked: pageStack.push(Qt.resolvedUrl("PlaceScreen.qml"))
    }
}

