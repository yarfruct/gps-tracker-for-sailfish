import QtQuick 2.0
import QtQuick.LocalStorage 2.0

Item {
    property var database
    Component.onCompleted:{
        database = LocalStorage.openDatabaseSync("SelectedPoint", 1.0)
        database.transaction(function(tx) {
            tx.executeSql('CREATE TABLE IF NOT EXISTS SelectedPoint(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, latitude DOUBLE, longetude DOUBLE)');
            var result = tx.executeSql("SELECT COUNT(*) as count FROM SelectedPoint").rows.item(0).count;
                        if (result === 0) {
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [0, 'Yaroslavl',  57.622354, 39.887212]);
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [1, 'London',  51.507510, -0.100897]);
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [2, 'Paris',  48.854623, 2.353926]);
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [3, 'New York',  40.713035, -73.935687]);
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [4, 'Oslo',  59.912481, 10.761937]);
                            tx.executeSql('INSERT INTO SelectedPoint VALUES(?, ?, ?, ?)', [5, 'Amsterdam',  52.365024, 4.892241]);
                        }
        });
    }
    function retriveAllPoint(callback){
        database.readTransaction(function(tx){
            var result = tx.executeSql("SELECT * FROM SelectedPoint");
            callback(result.rows);
        });
    }
}
