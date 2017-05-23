import QtQuick 2.0

ListModel {

    function addPoint(id, name, latitude, longetude) {
        append({
                   id: id,
                   name: name,
                   latitude: latitude,
                   longetude: longetude
               });
    }

    function updatePoint(id, name, latitude, longetude) {
        set(index, {name: name, latitude: latitude, longetude: longetude})
    }
}
