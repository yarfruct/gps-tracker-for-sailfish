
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
import harbour.gps.tracker.GPXWrapper 1.0

Dialog {
    Column {
        width: parent.width
        DialogHeader {
            id: savedialog
            acceptText: qsTr("Save")
            cancelText: qsTr("Cancel")
        }
        Label {
            id: saveNameLabel
            text: qsTr("Track: ")
            x: Theme.horizontalPageMargin
            color: Theme.highlightColor
        }
        TextField {
            id: nameTextField
            width: parent.width
            focus: true
            placeholderText: qsTr("Track-01.05.2017.12:30")
            label: qsTr("Track-01.05.2017.12:30")
        }
        Label {
            id: saveAboutLabel
            text: qsTr("About track: ")
            x: Theme.horizontalPageMargin
            color: Theme.highlightColor
        }
        TextArea {
            id: aboutTextArea
            width: parent.width
            height: 240
            color: "white"
            placeholderText: qsTr("Something about the track")
            label: qsTr("Something about the track")
        }
    }
    onAccepted: {
        gpx.toFile(nameTextField.text)
        gpx.clean()
    }

    onRejected: {
        gpx.clean()
    }

    onDone: {

    }
}
