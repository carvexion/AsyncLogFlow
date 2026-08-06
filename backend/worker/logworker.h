#pragma once

#include <QObject>
#include <QVector>

class LogProcessor;

class Database;

class LogEntry;


class LogWorker : public QObject
{
    Q_OBJECT

    Q_DISABLE_COPY(LogWorker)

public:
    explicit LogWorker(QObject *parent = nullptr);

public slots:
    void init();

    void processFile(const QString &path);

    void exportCsv(const QVector<LogEntry> &logs, const QString &path);

    void loadLogsByPage(int limit, int offset);

    void loadLogs();

    void clearDatabase();

signals:
    void finished(bool success);

    void progress(int value);

    void logsCount(int total);

    void operationStatus(const QString &text);

    void loadReady(QVector<LogEntry> logs);

private:
    LogProcessor *processor = nullptr;

    Database *database = nullptr;
};
