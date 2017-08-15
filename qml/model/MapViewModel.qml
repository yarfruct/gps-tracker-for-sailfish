import QtQuick 2.0

ListModel {

    function addView(id, latitude, longitude) {
        append({
                   id: id,
                   latitude: latitude,
                   longitude: longitude
               });
    }

    function updateView (id, latitude, longitude) {
        set(index, {latitude: latitude, longitude: longitude})
    }
}
