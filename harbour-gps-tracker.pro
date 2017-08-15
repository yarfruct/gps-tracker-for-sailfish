# NOTICE:
#
# Application name defined in TARGET has a corresponding QML filename.
# If name defined in TARGET is changed, the following needs to be done
# to match new name:
#   - corresponding QML filename must be changed
#   - desktop icon filename must be changed
#   - desktop filename must be changed
#   - icon definition filename in desktop file must be changed
#   - translation filenames have to be changed

# The name of your application
TARGET = harbour-gps-tracker

CONFIG += sailfishapp

SOURCES += src/harbour-gps-tracker.cpp \
    GPXlib/GPX.cpp \
    GPXlib/GPXPoint.cpp \
    GPXlib/GPXXMLHandler.cpp \
    GPXlib/GPXWrapper.cpp

OTHER_FILES += qml/harbour-gps-tracker.qml \
    qml/cover/CoverPage.qml \
    rpm/harbour-gps-tracker.changes.in \
    rpm/harbour-gps-tracker.spec \
    rpm/harbour-gps-tracker.yaml \
    translations/*.ts \
    harbour-gps-tracker.desktop

SAILFISHAPP_ICONS = 86x86 108x108 128x128 256x256

# to disable building translations every time, comment out the
# following CONFIG line
CONFIG += sailfishapp_i18n

# German translation is enabled as an example. If you aren't
# planning to localize your app, remember to comment out the
# following TRANSLATIONS line. And also do not forget to
# modify the localized app name in the the .desktop file.
TRANSLATIONS += translations/harbour-gps-tracker-de.ts

DISTFILES += \
    qml/pages/mapMarker.png \
    qml/pages/test.log \
    qml/pages/FirstPage.qml \
    qml/pages/SecondPage.qml \
    GPXlib/libGPX.so \
    GPXlib/libGPX.so.1 \
    GPXlib/libGPX.so.1.0 \
    GPXlib/libGPX.so.1.0.0 \
    qml/pages/MainScreen.qml \
    qml/pages/ImportedTracksScreen.qml \
    qml/pages/RecordedTracksScreen.qml \
    qml/pages/PlaceScreen.qml \
    qml/pages/buttons/additional_marker.png \
    qml/pages/buttons/find_me_button.png \
    qml/pages/buttons/limit_unzoom_button.png \
    qml/pages/buttons/limit_zoom_button.png \
    qml/pages/buttons/main_marker.png \
    qml/pages/buttons/pause_button.png \
    qml/pages/buttons/places_button.png \
    qml/pages/buttons/record_button.png \
    qml/pages/buttons/stop_button.png \
    qml/pages/buttons/tracks_button.png \
    qml/pages/buttons/unzoom_button.png \
    qml/pages/buttons/zoom_button.png \
    qml/pages/ControlRec.qml \
    qml/pages/ControlMap.qml \
    qml/pages/ControlMenu.qml \
    qml/pages/ScaleMap.qml \
    qml/pages/SaveTrackScreen.qml \
    qml/Dao.qml \
    qml/PointListModel.qml \
    qml/model/PointListModel.qml \
    qml/service/Dao.qml \
    qml/model/MapViewModel.qml \
    qml/pages/SavePlace.qml \
    qml/pages/RenamePlace.qml

HEADERS += \
    GPXlib/GPX.h \
    GPXlib/GPX_global.h \
    GPXlib/GPXPoint.h \
    GPXlib/GPXXMLHandler.h \
    GPXlib/GPXWrapper.h

QT += xml

macx|win32: LIBS += -L$$PWD/GPXlib/ -lGPX

INCLUDEPATH += $$PWD/GPXlib
DEPENDPATH += $$PWD/GPXlib
