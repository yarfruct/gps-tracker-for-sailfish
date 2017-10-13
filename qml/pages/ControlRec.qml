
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

Rectangle {
    property real pr: Theme.pixelRatio
    width: 260 * pr
    height: 120 * pr
    color: "transparent"
    radius: 5
    IconButton {
        id: record
        visible: true
        opacity: 0.8
        icon.source: "file:buttons/record_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        anchors.right: parent.right
        anchors.rightMargin: 20
        y: 20
        onClicked: {
            mapline.visible = true
            record.visible = false
            stop.visible = true
            pause.visible = true
            rec = true
        }
    }
    IconButton {
        id: stop
        visible: false
        anchors.left: parent.left
        anchors.leftMargin: 20
        y: 20
        opacity: 0.8
        icon.source: "file:buttons/stop_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        onClicked: {
            rec = false
            pause.visible = false
            record.visible = true
            stop.visible = false
            mapline.visible = false
            pageStack.push(Qt.resolvedUrl("SaveTrackScreen.qml"))
            mapline.path = []
        }
    }
    IconButton {
        id: pause
        visible: false
        anchors.right: parent.right
        anchors.rightMargin: 20
        y: 20
        opacity: 0.8
        icon.source: "file:buttons/pause_button.png"
        icon.scale: (down) ? 0.22 * pr : 0.23 * pr
        onClicked: {
            mapline.visible = true
            pause.visible = false
            record.visible = true
            rec = false
        }
    }
}
