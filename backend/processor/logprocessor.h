#pragma once

#include <QString>
#include <QObject>
#include <QPointer>

#include "parser/logparsermanager.h"
#include "parser/processResult.h"

class Database;

class LogProcessor : public QObject
{
    Q_OBJECT

    Q_DISABLE_COPY(LogProcessor)

public:
    explicit LogProcessor(QObject *parent = nullptr);

    ProcessResult processFile(const QString &path);

    OperationResult exportToCsv(const QVector<LogEntry> &logs, const QString &path);

    ProcessResult loadLogs();

    ProcessResult loadLogsPage(int limit, int offset);

    void clearDatabase();

    void setDatabase(Database *db);

    bool isValidFile(const QString &path);

    QString validPath(const QString &path);

private:
    LogParserManager manager;

    Database *database = nullptr;

signals:
    void operationStatus(const QString &text);

    void progress(int value);

    void logsCount(int total);
};