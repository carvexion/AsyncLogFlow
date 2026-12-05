#pragma once
#include <QString>
#include <QObject>
#include "parser/logparsermanager.h"
#include "parser/processResult.h"

class Database;

class LogProcessor : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY(LogProcessor)

public:
    struct PathCheck
    {
        QString path;
        QString error;
        bool ok() const { return error.isEmpty(); }
    };

    static PathCheck checkInputPath(const QString &raw, const QString& format);
    static QString normalizePath(const QString &raw);
    static bool isValidFile(const QString &path);

    explicit LogProcessor(QObject *parent = nullptr);
    ProcessResult processFile(const QString &rawPath, const QString& format);
    OperationResult exportToCsv(const QVector<LogEntry> &logs, const QString &path);
    ProcessResult loadLogs();
    ProcessResult loadLogsPage(int limit, int offset);
    void clearDatabase();
    void setDatabase(Database *db);
    void setCancelFlag(const std::atomic<bool>* flag);

private:
    LogParserManager manager;
    Database *database = nullptr;
    const std::atomic<bool>* m_cancel;

signals:
    void operationStatus(const QString &text);
    void progress(int value);
    void logsCount(int total);
    void counts(qint64 parsed, qint64 total);
};