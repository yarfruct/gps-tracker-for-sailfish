import QtQuick 2.0

ListModel {

    function addView(id, latitude, longetude) {
        append({
                   id: id,
                   latitude: latitude,
                   longetude: longetude
               });
    }

    function updateView (id, latitude, longetude) {
        set(index, {latitude: latitude, longetude: longetude})
    }
}
