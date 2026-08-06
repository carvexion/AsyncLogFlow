#pragma once

#include <QVector>
#include <QString>
#include <QObject>
#include "logentry.h"

class ILogParser : public QObject
{
    Q_OBJECT

public:
    explicit ILogParser(QObject *parent = nullptr)
        : QObject(parent)
    {
    }

    virtual ~ILogParser() = default;

    virtual QVector<LogEntry> parse(const QByteArray &data) = 0;

    virtual QString name() const = 0;

    virtual QString extension() const = 0;

signals:
    void progress(int value);
};