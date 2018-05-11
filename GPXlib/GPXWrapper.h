// Copyright (C) 2017 konstantin.samorodov.
#ifndef GPXWRAPPER_H
#define GPXWRAPPER_H

#include <QObject>
#include <GPX.h>
#include <GPXXMLHandler.h>


class GPXWrapper : public QObject {
    Q_OBJECT
    Q_PROPERTY(GPX* gpxObject READ getGpxObject WRITE setGpxObject NOTIFY gpxObjectChanged)
public:
    explicit GPXWrapper(QObject* parent = 0);

    GPX* getGpxObject();

    void setGpxObject(GPX*);
private:
    GPX* gpxObject;

signals:
    void gpxObjectChanged();

public slots:
    /**
    * @brief Sets the points that comprise a GPX log
    *
    * @param QList<GPXPoint>
    */
    void setPoints(QList<GPXPoint>);

    /**
    * @brief points returns the list of points within this GPX object.
    * @return
    */
    const QList<GPXPoint>& points() const;

    /**
    * @brief return size.
    * @return
    */
    int size();

    /**
    * @brief clean object.
    * @return
    */
    void clean();

    /**
    * @brief Append a single point to the GPX track
    *
    * @param lat
    * @param lon
    * @param double
    */
    void appendPoint(double lon, double lat, double height = 0);

    /**
    * @brief Serializes the GPX object to XML.
    *
    * @param filename
    */
    void toFile(const QString filename);

    /**
    * @brief Given a filename/path, parses a .gpx file from the filesystem.
    * Returns true on success, false on failure. The parsed GPX object will be
    * assigned to the pointer of current GPX object.
    *
    * @param filePath path to the the .gpx file you want parsed
    */
    bool parseFile(QString filePath);

    void renameFile(const QString filename, const QString new_filename);

    void removeFile(const QString filename);

    QVariantList path();
};

#endif // GPXWRAPPER_H
