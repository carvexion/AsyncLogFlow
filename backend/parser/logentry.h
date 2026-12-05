#pragma once

#include <QString>
#include <QDateTime>

struct LogEntry
{
    QString level;
    QString message;
    QString source;
    QDateTime timestamp;

    bool isValid = false;
};
