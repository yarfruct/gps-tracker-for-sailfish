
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
import QtQuick.LocalStorage 2.0

Item {
    property var database
    Component.onCompleted: {
        database = LocalStorage.openDatabaseSync("sPlace", 1.0)
        database.transaction(function (tx) {
            tx.executeSql(
                        'CREATE TABLE IF NOT EXISTS sPlace(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, latitude DOUBLE, longitude DOUBLE, isView BOOLEAN)')
            var result = tx.executeSql(
                        "SELECT COUNT(*) as count FROM sPlace").rows.item(
                        0).count
            if (result === 0) {
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [0, 'Yaroslavl', 57.622354, 39.887212, false])
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [1, 'London', 51.507510, -0.100897, false])
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [2, 'Paris', 48.854623, 2.353926, false])
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [3, 'New York', 40.713035, -73.935687, false])
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [4, 'Oslo', 59.912481, 10.761937, false])
                tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)',
                              [5, 'Amsterdam', 52.365024, 4.892241, false])
            }
        })
    }
    function retriveAllPoint(callback) {
        database.readTransaction(function (tx) {
            var result = tx.executeSql("SELECT * FROM sPlace")
            callback(result.rows)
        })
    }

    function updateView(id, isView) {
        database.transaction(function (tx) {
            tx.executeSql("UPDATE sPlace SET isView = ? WHERE id = ?",
                          [isView, id])
        })
    }

    function retrievePointById(id, callback) {
        database.readTransaction(function (tx) {
            var result = tx.executeSql("SELECT * FROM sPlace WHERE id = ?",
                                       [id])
            callback(result.rows.item(0))
        })
    }
    function createPoint(name, latitude, longitude) {
        database.transaction(function (tx) {
            var result = tx.executeSql(
                        "SELECT COUNT(*) as count FROM sPlace").rows.item(
                        0).count
            tx.executeSql(
                        "INSERT INTO sPlace(id, name, latitude, longitude, isView)
VALUES(?, ?, ?, ?, ?)", [(result + 1), name, latitude, longitude, false])
        })
    }
    function removePoint(id) {
        database.transaction(function (tx) {
            tx.executeSql("DELETE FROM sPlace WHERE id = ?", [id])
        })
    }
    function renamePoint(id, name) {
        database.transaction(function (tx) {
            tx.executeSql("UPDATE sPlace SET name = ?
WHERE id = ?", [name, id])
        })
    }
}
