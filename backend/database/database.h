#pragma once

#include <QObject>
#include <QSqlDatabase>
#include "parser/logentry.h"

class Database : public QObject
{
    Q_OBJECT

    Q_DISABLE_COPY(Database)

public:
    explicit Database(bool testMode = false, QObject *parent = nullptr);
    bool saveLog(const LogEntry &entry);
    QVector<LogEntry> loadLogs();
    QVector<LogEntry> searchLogsByLevel(const QString &level);
    QVector<LogEntry> searchLogsByText(const QString &text);
    QVector<LogEntry> loadLogsPage(int limit, int offset);
    QVector<LogEntry> loadLogsByDateRange(const QDateTime &from, const QDateTime &to);
    bool saveLogsBatch(const QVector<LogEntry> &logs);
    int totalLogsCount();
    ~Database();

private:
    QSqlDatabase database;
    QString databaseName;
    QString connectionName;
    void initDb();
    void createTable();
    void createIndexes();
    bool openDatabase();
    void ensureSourceColumn();
    LogEntry readEntry(QSqlQuery &query);

signals:
    void operationStatus(const QString &text);

public slots:
    bool clearDatabase();
};
