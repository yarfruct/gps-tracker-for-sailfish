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
    if (qName.toLower() == "trkpt") {
        if (this->currentPoint != 0) {
            this->errorMessage = "Mismatched element open/close tags "
                                 "- there is already an open tag";
            return false;
        }
        this->currentPoint = new GPXPoint();
        this->processAttributes(atts);
    }
    this->lastQName.push(qName);
    return true;
}

// virtual from QXmlDefaultHandler
bool GPXXMLHandler::endElement(const QString&,
                               const QString&,
                               const QString& qName) {
    if (qName == "trkpt") {
        if (this->currentPoint == 0) {
            this->errorMessage = "Mismatched element open/close tags - there is no open tag";
            return false;
        }
        this->points.append(*this->currentPoint);
        delete this->currentPoint;
        this->currentPoint = 0;
    }
    this->lastQName.pop();
    return true;
}

// virtual from QXmlDefaultHandler
bool GPXXMLHandler::characters(const QString& ch) {
    if (!lastQName.isEmpty() && this->currentPoint != 0) {
        QString trimmedString = ch.trimmed();
        if (lastQName.top() == "ele") {
            bool ok;
            currentPoint->height = trimmedString.toDouble(&ok);
            if (!ok) errorMessage =  "Failed to parse " + trimmedString + " as double";
            return ok;
        } else if (lastQName.top() == "time") {
            currentPoint->time = QDateTime::fromString(trimmedString, Qt::ISODate);
            if (!currentPoint->time.isValid()) errorMessage = "Time is invalid";
            return currentPoint->time.isValid();
        }
    }
    return true;
}

// pure-virtul from QXmlContentHandler
QString GPXXMLHandler::errorString() const {
    return this->errorMessage;
}

QList<GPXPoint> GPXXMLHandler::getPoints() {
    return this->points;
}

// private
void GPXXMLHandler::processAttributes(const QXmlAttributes& atts) {
    for (int i = 0; i < atts.count(); i++) {
        QString qName = atts.qName(i);
        if (qName.toLower() == "lat" || qName.toLower() == "lon") {
            bool check = true;
            double coord = atts.value(i).toDouble(&check);
            if (!check) {
                this->errorMessage = "Failed to parse:" + atts.value(i) + " as a double";
                return;
            }
            if (qName.toLower() == "lat")
                this->currentPoint->latitude = coord;
            else if (qName.toLower() == "lon")
                this->currentPoint->longitude = coord;
        }
    }
}
