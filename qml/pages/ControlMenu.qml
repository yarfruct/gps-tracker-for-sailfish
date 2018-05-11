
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

Rectangle {
    property real pr: Theme.pixelRatio
    property var placeScreen: null
    width: 80 * pr
    height: 180 * pr
    color: "transparent"
    radius: 5
    IconButton {
        id: tracksOpenButton
        anchors.right: parent.right
        y: 0
        opacity: 0.8
        icon.source: "file:buttons/tracks_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: pageStack.push(Qt.resolvedUrl("RecordedTracksScreen.qml"), {mapline: mapline})
    }

    IconButton {
        id: placesOpenButton
        anchors.right: parent.right
        y: parent.height / 2 + 10
        opacity: 0.8
        icon.source: "file:buttons/places_button.png"
        icon.scale: (down) ? 0.14 * pr : 0.15 * pr
        onClicked: placeScreen = pageStack.push(Qt.resolvedUrl("PlaceScreen.qml"))
    }
    Connections{
        ignoreUnknownSignals: true
        target: placeScreen
        onActivated: map.center = QtPositioning.coordinate(latitude, longitude)
        onView: pointView();
    }
}
