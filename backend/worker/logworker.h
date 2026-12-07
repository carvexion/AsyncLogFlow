#pragma once
#include <QObject>
#include <QVector>
#include <atomic>
#include <parser/logentry.h>

class LogProcessor;
class Database;

class LogWorker : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY(LogWorker)

public:
    explicit LogWorker(QObject *parent = nullptr);

public slots:
    void init();
    void processFile(const QString &path, const QString& format);
    void exportCsv(const QVector<LogEntry> &logs, const QString &path);
    void loadLogsByPage(int limit, int offset);
    void loadLogs();
    void clearDatabase();
    void requestCancel();

signals:
    void finished(bool success);
    void exportFinished(bool success);
    void progress(int value);
    void logsCount(int total);
    void operationStatus(const QString &text);
    void loadReady(QVector<LogEntry> logs);
    void counts(qint64 parsed, qint64 total);

private:
    LogProcessor *processor = nullptr;
    Database *database = nullptr;
    std::atomic<bool> m_cancel{false};
};
