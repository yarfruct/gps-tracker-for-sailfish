import QtQuick 2.0

ListModel {

    function addPoint(id, name, latitude, longetude, isView) {
        append({
                   id: id,
                   name: name,
                   latitude: latitude,
                   longetude: longetude,
                   isView: isView
               });
    }

    function updatePoint(id, name, latitude, longetude, isView) {
        set(index, {name: name, latitude: latitude, longetude: longetude, isView: isView})
    }
}
