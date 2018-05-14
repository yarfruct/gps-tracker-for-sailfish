// Copyright (C) 2017 konstantin.samorodov.
#include "GPXWrapper.h"

GPXWrapper::GPXWrapper(QObject* parent) : QObject(parent) {
    gpxObject = new GPX();
}

GPX* GPXWrapper::getGpxObject() {
    return gpxObject;
}

void GPXWrapper::setGpxObject(GPX* s) {
    gpxObject = s;
}

void GPXWrapper::setPoints(QList<GPXPoint> List) {
    gpxObject->setPoints(List);
}

const QList<GPXPoint>& GPXWrapper::points() const {
    return gpxObject->points();
}

int GPXWrapper::size() {
    QList<GPXPoint> list = gpxObject->points();
    int size = list.count();
    return size;
}

void GPXWrapper::clean() {
    gpxObject = new GPX();
}

void GPXWrapper::appendPoint(double lat, double lon, double height) {
    GPXPoint* point = new GPXPoint();
    point->longitude = lon;
    point->latitude = lat;
    point->height = height;
    gpxObject->appendPoint(*point);
    emit gpxObjectChanged();
}

void GPXWrapper::toFile(const QString filename) {
    QFile datafile("Tracks/RecordedTracks/" + filename + ".gpx");
    datafile.open(QIODevice::WriteOnly);
    QByteArray* s = new QByteArray();
    gpxObject->toXML(s);
    datafile.write(*s);
    datafile.close();
}

bool GPXWrapper::parseFile(QString filePath) {
    bool tmp = GPX::parseGPXFile(filePath, gpxObject);
    emit gpxObjectChanged();
    return tmp;
}

void GPXWrapper::renameFile(const QString filename, const QString new_filename) {
    QFile datafile("Tracks/RecordedTracks/" + filename);
    datafile.rename(new_filename);
}

void GPXWrapper::removeFile(const QString filename) {
    QFile datafile("Tracks/RecordedTracks/" + filename);
    datafile.remove();
}

QVariantList GPXWrapper::path() {
    QVariantList path;
    for (GPXPoint point : points()) {
        path.append(QVariantMap({{"longtitude", point.longitude},
            {"latitude", point.latitude}, {"altitude", point.height}
        }));
    }
    return path;
}
