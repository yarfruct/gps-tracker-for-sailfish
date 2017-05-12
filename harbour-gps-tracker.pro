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
    GPXlib/GPXXMLHandler.cpp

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
    GPXlib/libGPX.so

HEADERS += \
    GPXlib/GPX.h \
    GPXlib/GPX_global.h \
    GPXlib/GPXPoint.h \
    GPXlib/GPXXMLHandler.h

win32:CONFIG(release, debug|release): LIBS += -L$$PWD/GPXlib/release/ -lGPX
else:win32:CONFIG(debug, debug|release): LIBS += -L$$PWD/GPXlib/debug/ -lGPX
else:unix: LIBS += -L$$PWD/GPXlib/ -lGPX

INCLUDEPATH += $$PWD/GPXlib
DEPENDPATH += $$PWD/GPXlib

QT += xml
