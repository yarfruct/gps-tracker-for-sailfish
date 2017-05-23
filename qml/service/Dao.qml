import QtQuick 2.0
import QtQuick.LocalStorage 2.0

Item {
    property var database
    Component.onCompleted:{
        database = LocalStorage.openDatabaseSync("Point", 1.0)
        database.transaction(function(tx) {
            tx.executeSql('CREATE TABLE IF NOT EXISTS Point(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, latitude DOUBLE, longetude DOUBLE)');
            var result = tx.executeSql("SELECT COUNT(*) as count FROM Point").rows.item(0).count;
                        if (result === 0) {
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['Yaroslavl',  57.622354, 39.887212]);
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['London',  51.507510, -0.100897]);
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['Paris',  48.854623, 2.353926]);
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['New York',  40.713035, -73.935687]);
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['Oslo',  59.912481, 10.761937]);
                            tx.executeSql('INSERT INTO Point VALUES(?, ?, ?)', ['Amsterdam',  52.365024, 4.892241]);
                        }
        });
    }
    function retriveAllPoint(callback){
        database.readTransaction(function(tx){
            var result = tx.executeSql("SELECT * FROM Point");
            callback(result.rows);
        });
    }
}
