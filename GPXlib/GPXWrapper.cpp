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

void GPXWrapper::appendPoint(double lat, double lon, double height) {
    GPXPoint* point = new GPXPoint();
    point->longitude = lon;
    point->latitude = lat;
    point->height = height;
    gpxObject->appendPoint(*point);
    emit gpxObjectChanged();
}

void GPXWrapper::toFile(const QString filename) {
    QFile datafile(filename);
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
