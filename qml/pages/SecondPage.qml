import QtQuick 2.0
import Sailfish.Silica 1.0
import QtQuick.LocalStorage 2.0

Page{
    id:page
    Item {
       id: favoritePoint
        property var database
        Component.onCompleted:{
            database = LocalStorage.openDatabaseSync("Point", 1.0)
            database.transaction(function(tx) {
                tx.executeSql('CREATE TABLE IF NOT EXISTS Point(id INTEGER PRIMARY KEY, name TEXT, latitude DOUBLE, longetude DOUBLE)');
            });
        }
        function retriveAllPoint(callback){
            database.readTransaction(function(tx){
                var result = tx.executeSql("SELECT * FROM Point");
                callback(result.rows);
            });
        }
    }
}
