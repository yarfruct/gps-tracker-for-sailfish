import QtQuick 2.0

ListModel {

    function addPoint(id, name, latitude, longitude, isView) {
        append({
                   id: id,
                   name: name,
                   latitude: latitude,
                   longitude: longitude,
                   isView: isView
               });
    }

    function updatePoint(id, name, latitude, longitude, isView) {
        set(index, {name: name, latitude: latitude, longitude: longitude, isView: isView})
    }
}
