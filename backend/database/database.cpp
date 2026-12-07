#include "database/database.h"
#include <QSqlQuery>
#include <QDebug>
#include <QSqlError>
#include <QUuid>
#include <QStandardPaths>
#include <QDir>
#include <QVector>

Database::Database(bool testMode, QObject *parent)

    : QObject(parent)
{
    connectionName = testMode ? QUuid::createUuid().toString() : "main_connection";
    if(testMode)
        databaseName = ":memory:";
    else
    {
        const QString dir = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
        QDir().mkpath(dir);
        databaseName = dir + "/async_logs.db";
    }
    initDb();
}


void Database::ensureSourceColumn()
{
    QSqlQuery query(database);
    if(!query.exec("PRAGMA table_info(AsyncDb)"))
    {
        qWarning() << "PRAGMA table_info failed: " << query.lastError().text();
        return;
    }

    bool hasSource = false;
    while(query.next())
    {
        if(query.value(1).toString() == QStringLiteral("source"))
        {
            hasSource = true;
            break;
        }
    }

    if(!hasSource)
    {
        QSqlQuery query(database);
        if(!query.exec("ALTER TABLE AsyncDb ADD COLUMN source TEXT NOT NULL DEFAULT ''"))
        {
            qWarning() << "Failed to add source column: " << query.lastError().text();
        }
    }
}

void Database::createTable()
{
    QSqlQuery query(database);
    if(!query.exec(
            "CREATE TABLE IF NOT EXISTS AsyncDb ("
            "id INTEGER PRIMARY KEY AUTOINCREMENT, "
            "timestamp TEXT NOT NULL, "
            "source TEXT NOT NULL, "
            "level TEXT NOT NULL, "
            "message TEXT NOT NULL,"
            "UNIQUE(timestamp, level, message)"
            ")"
            )
        )
    {
        qWarning() << "Failed to create database table! " << query.lastError().text();
        return;
    }
    qDebug() << "Table created successfully!";
}

void Database::createIndexes()
{
    QSqlQuery query(database);

    if(!query.exec(
            "CREATE INDEX IF NOT EXISTS idx_timestamp "
            "ON AsyncDb(timestamp) "
            ))
    {
        qWarning() << query.lastError().text();
    }

    if(!query.exec(
            "CREATE INDEX IF NOT EXISTS idx_level "
            "ON AsyncDb(level) "
            ))
    {
        qWarning() << query.lastError().text();
    }

    if(!query.exec(
            "CREATE INDEX IF NOT EXISTS idx_message "
            "ON AsyncDb(message) "
            ))
    {
        qWarning() << query.lastError().text();
    }
}

void Database::initDb()
{
    qDebug() << database.databaseName();

    if(!openDatabase()) return;

    createTable();
    ensureSourceColumn();
    createIndexes();
}

bool Database::openDatabase()
{

    database = QSqlDatabase::addDatabase("QSQLITE", connectionName);

    database.setDatabaseName(databaseName);

    if(!database.open())
    {
        qWarning() << "Failed to open database: " << database.lastError().text();

        return false;
    }

    qDebug() << "Database open successfully!";

    return true;
}

Database::~Database()
{
    QString name = connectionName;

    if(database.isOpen()) database.close();

    database = QSqlDatabase();

    QSqlDatabase::removeDatabase(name);
}

bool Database::saveLog(const LogEntry &entry)
{
    QSqlQuery query(database);
    if(!query.prepare(
            "INSERT OR IGNORE INTO AsyncDb "
            "(timestamp, source, level, message) "
            "VALUES(:timestamp, :source, :level, :message)"
            ))
    {
        qWarning() << "Log add error: " << query.lastError().text();
        return false;
    }

    query.bindValue(":timestamp", entry.timestamp.toString(Qt::ISODate));
    query.bindValue(":source", entry.source);
    query.bindValue(":level", entry.level);
    query.bindValue(":message", entry.message);

    if(!query.exec())
    {
        qWarning() << "Error operation not completed: " << query.lastError().text();
        return false;
    }
    return true;
}


QVector<LogEntry> Database::loadLogs()
{
    QVector<LogEntry> results;
    QSqlQuery query(database);

    query.prepare(
        "SELECT timestamp, source, level, message "
        "FROM AsyncDb "
        "ORDER BY id DESC"
        );

    if(!query.exec())
    {
        qWarning() << "Load error:" << query.lastError().text();
        return results;
    }

    while(query.next())
        results.append(readEntry(query));

    if(results.isEmpty())
    {
        qWarning() << "No logs found in database! ";
        emit operationStatus("No logs available.");
    }

    qDebug() << "Loaded logs: " << results.size();
    return results;
}

QVector<LogEntry> Database::searchLogsByLevel(const QString &level)
{
    QSqlQuery query(database);
    QVector<LogEntry> results;

    query.prepare(
        "SELECT timestamp, source, level, message "
        "FROM AsyncDb "
        "WHERE level = :level "
        "ORDER BY timestamp DESC"
        );

    query.bindValue(":level", level);

    if(!query.exec())
    {
        qWarning() << "Failed to load logs by level: " << query.lastError().text();
        return results;
    }

    while(query.next())
    {
        results.append(readEntry(query));
    }

    qDebug() << "Loaded logs by level: " << level << results.size();
    return results;
}

QVector<LogEntry> Database::searchLogsByText(const QString &text)
{
    QSqlQuery query(database);
    QVector<LogEntry> results;

    query.prepare(
        "SELECT timestamp, source, level, message "
        "FROM AsyncDb "
        "WHERE message LIKE :message "
        "ORDER BY timestamp DESC"
        );

    query.bindValue(":message", "%" + text + "%");

    if(!query.exec())
    {
        qWarning() << "Failed to load logs by text: " << query.lastError().text();
        return results;
    }

    while(query.next())
    {
        results.append(readEntry(query));
    }

    qDebug() << "Loaded logs by text: " << text << results.size();
    return results;
}

QVector<LogEntry> Database::loadLogsPage(int limit, int offset)
{
    QSqlQuery query(database);
    QVector<LogEntry> results;

    if(limit <= 0 || offset < 0)
    {
        qWarning() << "Invalid pagination parameters!";
        emit operationStatus("Invalid page size or offset value!");
        return results;
    }

    query.prepare(
        "SELECT timestamp, source, level, message "
        "FROM AsyncDb "
        "ORDER BY id DESC "
        "LIMIT ? "
        "OFFSET ?"
        );

    query.bindValue(0, limit);
    query.bindValue(1, offset);

    if(!query.exec())
    {
        qWarning() << "Load logs by page: " << query.lastError().text();
        return results;
    }

    while(query.next())
        results.append(readEntry(query));

    qDebug() << "Load logs by page: "
             << "Limit: " << limit
             << "Offset: " << offset
             << "Size: " << results.size();

    if(results.isEmpty())
    {
        qWarning() << "Load logs by page returned 0 logs!";
        emit operationStatus("No logs found for this page.");
        return results;
    }
    return results;
}

bool Database::saveLogsBatch(const QVector<LogEntry> &logs)
{
    if(logs.isEmpty()) return true;

    if(!database.transaction())
    {
        qWarning() << "Transaction start failed";
        return false;
    }

    QSqlQuery query(database);

    if(!query.prepare(
            "INSERT OR IGNORE INTO AsyncDb (timestamp, source, level, message) "
            "VALUES (?, ?, ?, ?)"
            ))
    {
        qWarning() << "Prepare failed: " << query.lastError().text();
        database.rollback();
        return false;
    }

    int actuallyInserted = 0;

    for(const LogEntry &entry : logs)
    {
        const QString ts = entry.timestamp.isValid()
        ? entry.timestamp.toString(Qt::ISODate)
        : QDateTime::currentDateTimeUtc().toString(Qt::ISODate);
        query.bindValue(0, ts);
        query.bindValue(1, entry.source);
        query.bindValue(2, entry.level);
        query.bindValue(3, entry.message);

        if(!query.exec())
        {
            qWarning() << "Insert failed: " << query.lastError().text();
            database.rollback();
            return false;
        }

        if(query.numRowsAffected() > 0)
            actuallyInserted++;
    }

    if(!database.commit())
    {
        qWarning() << "Commit failed: " << database.lastError().text();
        return false;
    }

    qDebug() << "Batch saved logs: attempted =" << logs.size()
             <<" actually inserted =" << actuallyInserted;
    return true;
}

QVector<LogEntry> Database::loadLogsByDateRange(const QDateTime &from, const QDateTime &to)
{
    QSqlQuery query(database);
    QVector<LogEntry> results;

    if(from > to)
    {
        qWarning() << "From date must be less than to date!";
        emit operationStatus("Invalid date range.");
        return results;
    }

    query.prepare(
        "SELECT timestamp, source, level, message "
        "FROM AsyncDb "
        "WHERE timestamp BETWEEN :from AND :to "
        "ORDER BY timestamp DESC"
        );

    query.bindValue(":from", from.toString(Qt::ISODate));
    query.bindValue(":to", to.toString(Qt::ISODate));

    if(!query.exec())
    {
        qWarning() << "Load logs by date range failed: " << query.lastError().text();
        return results;
    }

    while(query.next())
        results.append(readEntry(query));

    qDebug() << "Load logs from: "
             << from.toString(Qt::ISODate)
             << "to: "
             <<  to.toString(Qt::ISODate)
             << "Count: "
             << results.size();

    return results;
}

bool Database::clearDatabase()
{
    if(!database.isOpen())
    {
        emit operationStatus("Database connection is unavailable.");
        return false;
    }

    QSqlQuery query(database);

    if(!query.exec("DELETE FROM AsyncDb"))
    {
        qWarning() << "Error cant clear all logs on database!";
        qWarning() << "SQL Error:" << query.lastError().text();
        qWarning() << "Executed query: " << query.lastQuery();
        return false;
    }

    emit operationStatus("Database cleared successfully! ✅");
    return true;
}

int Database::totalLogsCount()
{
    QSqlQuery query(database);

    if(!query.exec("SELECT COUNT(*) FROM AsyncDb"))
    {
        qWarning() << "Can't count logs! ";
        qWarning() << query.lastError().text();
        return 0;
    }

    if(query.next())
    {
        int total = query.value(0).toInt();
        qDebug() << "Db Total logs: " << total;
        return total;
    }
    return 0;
}

LogEntry Database::readEntry(QSqlQuery &query)
{
    LogEntry entry;
    entry.timestamp = QDateTime::fromString(query.value(0).toString(), Qt::ISODate);
    entry.source = query.value(1).toString();
    entry.level = query.value(2).toString();
    entry.message = query.value(3).toString();
    return entry;
}