#pragma once

#include <QString>
#include <QDateTime>

struct LogEntry
{
    QString level;
    QString message;
    QDateTime timestamp;

    bool isValid = false;
};
