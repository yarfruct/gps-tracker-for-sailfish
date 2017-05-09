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
    Label {
        id: pointView
        x:100
        y:100
        text: qsTr("Point")
    }
    function displayPoint(){
        favoritePoint.retriveAllPoint(function(pointList){
            var points = "Point";
            for(var i = 0; i < pointList.length; i++){
                var point = pointList.item(i);
                points += ' ' + point.id + ": " + point.name + "\n" + point.latitude + "\n" + point.longetude + " \n"
            }
            pointView.text = points
        });
    }
    Component.onCompleted: displayPoint();
}
