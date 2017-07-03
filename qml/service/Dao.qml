import QtQuick 2.0
import QtQuick.LocalStorage 2.0

Item {
    property var database
    Component.onCompleted:{
        database = LocalStorage.openDatabaseSync("FavoritPlace", 1.0)
        database.transaction(function(tx) {
            tx.executeSql('CREATE TABLE IF NOT EXISTS FavoritPlace(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, latitude DOUBLE, longetude DOUBLE, isView BOOLEAN)');
            var result = tx.executeSql("SELECT COUNT(*) as count FROM FavoritPlace").rows.item(0).count;
                        if (result === 0) {
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [0, 'Yaroslavl',  57.622354, 39.887212, false]);
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [1, 'London',  51.507510, -0.100897, false]);
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [2, 'Paris',  48.854623, 2.353926, false]);
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [3, 'New York',  40.713035, -73.935687, false]);
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [4, 'Oslo',  59.912481, 10.761937, false]);
                            tx.executeSql('INSERT INTO FavoritPlace VALUES(?, ?, ?, ?, ?)', [5, 'Amsterdam',  52.365024, 4.892241, false]);
                        }
        });
    }
    function retriveAllPoint(callback){
        database.readTransaction(function(tx){
            var result = tx.executeSql("SELECT * FROM FavoritPlace");
            callback(result.rows);
        });
    }

    function updateView(id, isView) {
        database.transaction(function(tx) {
            tx.executeSql("UPDATE FavoritPlace SET isView = ? WHERE id = ?", [isView, id]);
        });
     }

    function retrievePointById(id, callback) {
        database.readTransaction(function(tx) {
            var result = tx.executeSql("SELECT * FROM FavoritPlace WHERE id = ?", [id]);
            callback(result.rows.item(0));
        });
    }
}
