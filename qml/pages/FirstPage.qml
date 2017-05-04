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
import QtPositioning 5.0
import QtLocation 5.0


Page {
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
    }

    Rectangle {
        id:rectangleMap
        width:parent.width
        height: parent.height * 0.9
        Map {
            id: map
            anchors.fill: rectangleMap
            plugin: osmPlugin
            gesture.enabled: true
            zoomLevel: 15
            center: positionSource.position.coordinate
            MapQuickItem{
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
    MouseArea {
        anchors.fill: rectangleMap
        onPressAndHold: {
            console.log('latitude = '+ (map.toCoordinate(Qt.point(mouse.x,mouse.y))).latitude);
            console.log('longitude = '+ (map.toCoordinate(Qt.point(mouse.x,mouse.y))).longitude);
        }
    }
    Button {
        id:but
        width: 150
        x: parent.width/2 - width/2
        y: parent.height * 0.9 + 10
        text: qsTr("Me")
        onClicked: {
            map.center = positionSource.position.coordinate
        }
    }
    Button {
        id:butUnzoom
        width: 100
        x: parent.width/2 - width - 100
        y: parent.height * 0.9 + 10
        text: qsTr("-")
        onClicked: {
            map.zoomLevel -= 1
        }
    }
    Button {
        id:butZoom
        width: 100
        x: parent.width/2 + 100
        y: parent.height * 0.9 + 10
        text: qsTr("+")
        onClicked: {
            map.zoomLevel +=1
        }
    }
}
