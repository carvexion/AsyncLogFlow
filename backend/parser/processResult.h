#pragma once

#include <QVector>
#include "logentry.h"

struct ProcessResult
{
    bool success = false;

    QString error;

    QVector<LogEntry> logs;

    static ProcessResult fail(QString message)
    {
        ProcessResult result;

        result.error = message;

        return result;
    }

    static ProcessResult ok(QVector<LogEntry> logs = {})
    {
        ProcessResult result;

        result.success = true;

        result.logs = logs;

        return result;
    }
};

struct OperationResult
{
    bool success = false;

    QString error;

    static OperationResult fail(QString message)
    {
        OperationResult result;

        result.success = false;

        result.error = message;

        return result;
    }

    static OperationResult ok()
    {
        OperationResult result;

        result.success = true;

        return result;
    }
};
