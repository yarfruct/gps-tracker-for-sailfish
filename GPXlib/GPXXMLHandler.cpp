// Copyright (C) 2013 raptorswing.

#include "GPXXMLHandler.h"

#include <QDateTime>

GPXXMLHandler::GPXXMLHandler() :
    currentPoint(0) {
}

GPXXMLHandler::~GPXXMLHandler() {
}

// virtual from QXmlDefaultHandler
bool GPXXMLHandler::startElement(const QString&,
                                 const QString&,
                                 const QString& qName,
                                 const QXmlAttributes& atts) {
    if (qName == "trkpt" && isValidPoint()) {
        if (currentPoint != 0) {
            errorMessage = "Mismatched element open/close tags "
                                 "- there is already an open tag";
            return false;
        }
        currentPoint = new GPXPoint();
        processAttributes(atts);
    }
    lastQName.push(qName);
    return true;
}

// virtual from QXmlDefaultHandler
bool GPXXMLHandler::endElement(const QString&, const QString&, const QString& qName) {
    if (lastQName.isEmpty() || lastQName.pop() != qName) {
        errorMessage = "Mismatched element open and close tags";
        return false;
    }
    if (qName == "trkpt") {
        if (currentPoint == 0) {
            errorMessage = "Mismatched element open/close tags - there is no open tag";
            return false;
        }
        points.append(*currentPoint);
        delete currentPoint;
        currentPoint = 0;
    }
    return true;
}

// virtual from QXmlDefaultHandler
bool GPXXMLHandler::characters(const QString& ch) {
    if (!lastQName.isEmpty() && currentPoint != 0) {
        QString trimmedString = ch.trimmed();
        if (lastQName.top() == "ele" && !trimmedString.isEmpty()) {
            bool ok;
            currentPoint->height = trimmedString.toDouble(&ok);
            if (!ok) errorMessage =  "Failed to parse " + trimmedString + " as double";
            return ok;
        } else if (lastQName.top() == "time" && !trimmedString.isEmpty()) {
            currentPoint->time = QDateTime::fromString(trimmedString, Qt::ISODate);
            if (!currentPoint->time.isValid()) errorMessage = "Time is invalid";
            return currentPoint->time.isValid();
        }
    }
    return true;
}

// pure-virtul from QXmlContentHandler
QString GPXXMLHandler::errorString() const {
    return errorMessage;
}

QList<GPXPoint> GPXXMLHandler::getPoints() {
    return points;
}

// private
void GPXXMLHandler::processAttributes(const QXmlAttributes& atts) {
    for (int i = 0; i < atts.count(); i++) {
        QString qName = atts.qName(i);
        if (qName.toLower() == "lat" || qName.toLower() == "lon") {
            bool check = true;
            double coord = atts.value(i).toDouble(&check);
            if (!check) {
                errorMessage = "Failed to parse:" + atts.value(i) + " as a double";
                return;
            }
            if (qName.toLower() == "lat")
                currentPoint->latitude = coord;
            else if (qName.toLower() == "lon")
                currentPoint->longitude = coord;
        }
    }
}

bool GPXXMLHandler::isValidPoint() {
    int stackSize = lastQName.size();
    return stackSize > 2 && lastQName.at(stackSize - 1) == "trkseg"
            && lastQName.at(stackSize - 2) == "trk";
}
