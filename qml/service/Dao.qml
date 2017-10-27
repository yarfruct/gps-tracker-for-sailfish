import QtQuick 2.0
import QtQuick.LocalStorage 2.0

Item {
    property var database
    Component.onCompleted:{
        database = LocalStorage.openDatabaseSync("sPlace", 1.0)
        database.transaction(function(tx) {
            tx.executeSql('CREATE TABLE IF NOT EXISTS sPlace(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, latitude DOUBLE, longitude DOUBLE, isView BOOLEAN)');
            var result = tx.executeSql("SELECT COUNT(*) as count FROM sPlace").rows.item(0).count;
                        if (result === 0) {
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [0, 'Yaroslavl',  57.622354, 39.887212, false]);
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [1, 'London',  51.507510, -0.100897, false]);
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [2, 'Paris',  48.854623, 2.353926, false]);
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [3, 'New York',  40.713035, -73.935687, false]);
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [4, 'Oslo',  59.912481, 10.761937, false]);
                            tx.executeSql('INSERT INTO sPlace VALUES(?, ?, ?, ?, ?)', [5, 'Amsterdam',  52.365024, 4.892241, false]);
                        }
        });
    }
    function retriveAllPoint(callback){
        database = LocalStorage.openDatabaseSync("sPlace", 1.0)
        database.readTransaction(function(tx){
            var result = tx.executeSql("SELECT * FROM sPlace");
            callback(result.rows);
        });
    }

    function updateView(id, isView) {
        database.transaction(function(tx) {
            tx.executeSql("UPDATE sPlace SET isView = ? WHERE id = ?", [isView, id]);
        });
     }

    function retrievePointById(id, callback) {
        database.readTransaction(function(tx) {
            var result = tx.executeSql("SELECT * FROM sPlace WHERE id = ?", [id]);
            callback(result.rows.item(0));
        });
    }
    function createPoint(name, latitude, longitude) {
           database.transaction(function(tx) {
               var result = tx.executeSql("SELECT COUNT(*) as count FROM sPlace").rows.item(0).count;
               tx.executeSql("INSERT INTO sPlace(id, name, latitude, longitude, isView)
                                   VALUES(?, ?, ?, ?, ?)", [(result + 1), name, latitude, longitude, false]);
           });
    }
    function removePoint(id) {
           database.transaction(function(tx) {
               tx.executeSql("DELETE FROM sPlace WHERE id = ?", [id]);
           });
       }
    function renamePoint(id, name) {
            database.transaction(function(tx) {
                tx.executeSql("UPDATE sPlace SET name = ?
                                     WHERE id = ?", [name, id]);
            });
        }
}
