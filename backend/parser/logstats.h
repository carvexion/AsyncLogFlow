#pragma once
#include <QVector>
#include <QString>
#include "parser/logentry.h"

struct LogStats
{
    int total = 0;
    int info = 0;
    int warnings = 0;
    int errors = 0;
};

inline LogStats countLevels(const QVector<LogEntry> &logs)
{
    LogStats s;
    s.total = logs.size();

    for(const LogEntry &e : logs)
    {
        const QString lvl = e.level.trimmed().toUpper();
        if(lvl == "INFO")
            ++s.info;
        else if(lvl == "WARN" || lvl == "WARNING")
            ++s.warnings;
        else if(lvl == "ERROR" || lvl == "FATAL")
            ++s.errors;
    }
    return s;
}
