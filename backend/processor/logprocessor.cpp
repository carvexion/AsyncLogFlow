#include <QFileInfo>
#include <QUrl>

#include "processor/logprocessor.h"
#include "database/database.h"

LogProcessor::LogProcessor(QObject *parent)
    : QObject(parent)
{
    connect(&manager, &LogParserManager::operationStatus,
            this,
            &LogProcessor::operationStatus);

    connect(&manager, &LogParserManager::progress,
            this,
            &LogProcessor::progress);
}

namespace
{
    constexpr char CsvHeader[] = "timestamp,level,message\n";
}

ProcessResult LogProcessor::processFile(const QString &path)
{
    qDebug() << "Original path: " << path;

    QString localPath = validPath(path);

    if(!database)
    {
        qWarning() << "Database not initialized.";

        emit operationStatus("Database not initialized! ❌");

        return ProcessResult::fail("Database not initialized.");
    }

    if(!isValidFile(localPath))
    {
        qWarning() << "Unsupported file format or invalid path!";

        emit operationStatus("Unsupported file format or invalid path! ❌");

        return ProcessResult::fail("Unsupported file format or invalid path!");
    }

    qDebug() << "Local path: " << localPath;

    QFile file(localPath);

    if(!file.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Unable ot open file: " << path;

        emit operationStatus("Unable ot open file! ❌");

        return ProcessResult::fail("Unable to open file!");
    }

    QByteArray data = file.readAll();

    QVector<LogEntry> logs = manager.parse(localPath, data);

    if(logs.isEmpty())
    {
        qWarning() << "Parser failed or returned empty logs!";

        emit operationStatus("Failed to parse log file! ❌");

        return ProcessResult::fail("Failed to parse log file!");
    }

    qDebug() << "Parsed logs: " << logs.size();

    if(!database->saveLogsBatch(logs))
    {
        qWarning() << "Logs is not saved!";

        emit operationStatus("Error failed to save logs to database! ❌");

        return ProcessResult::fail("Error failed to save logs to database!");
    }

    emit operationStatus("File parsed successfully! ✅");

    return ProcessResult::ok(logs);
}

ProcessResult LogProcessor::loadLogsPage(int limit, int offset)
{
    if(!database)
    {
        qWarning() << "Database not initialized.";

        return ProcessResult::fail("Database not initialized.");
    }

    QVector<LogEntry> logs = database->loadLogsPage(limit, offset);

    if(logs.isEmpty())
    {
        return ProcessResult::ok(logs);
    }

    int total = database->totalLogsCount();

    qDebug() << "Processor total: " << total;

    emit logsCount(total);

    return ProcessResult::ok(logs);
}


bool LogProcessor::isValidFile(const QString &path)
{
    QFileInfo info(path);

    QString ext = info.suffix().toLower();

    return QStringList{
        "txt",
        "log",
        "csv",
        "json",
        "xml"
    }.contains(ext);
}

void LogProcessor::setDatabase(Database *db)
{
    database = db;

    connect(database, &Database::operationStatus,
            this,
            &LogProcessor::operationStatus);
}

OperationResult LogProcessor::exportToCsv(const QVector<LogEntry> &logs, const QString &path)
{
    QString localPath = validPath(path);

    if(localPath.isEmpty())
    {
        emit operationStatus("Invalid export path");

        return OperationResult::fail("Invalid export path");
    }

    if(logs.isEmpty())
    {
        qWarning() << "No logs to export!";

        emit operationStatus("No logs to export! ❌");

        return OperationResult::fail("No logs to export");
    }


    QFile file(localPath);

    if(!file.open(QIODevice::WriteOnly | QIODevice::Text))
    {
        qWarning() << "Error file open: " << file.errorString();

        emit operationStatus("Error file open! ❌");

        return OperationResult::fail("Error file open!");
    }

    QTextStream stream(&file);

    stream << CsvHeader;

    for(const LogEntry &entry : logs)
    {
        stream << entry.timestamp.toString(Qt::ISODate)
        << ","
        << entry.level
        << ","
        << entry.message
        << "\n";
    }

    qDebug() << "CSV absolute path: "
             << QFileInfo(file).absoluteFilePath();

    emit operationStatus("File exported successfully! ✅");

    return OperationResult::ok();
}

QString LogProcessor::validPath(const QString &path)
{
    if(path.isEmpty())
    {
        qWarning() << "Path is empty.";

        return {};
    }

    if(path.startsWith("file:"))
    {
        return QUrl(path).toLocalFile();
    }

    return path;
}

ProcessResult LogProcessor::loadLogs()
{
    if(!database)
    {
        emit operationStatus("Database not initialized.");

        return ProcessResult::fail("Database not initialized");
    }

    QVector<LogEntry> logs = database->loadLogs();

    return ProcessResult::ok(logs);
}

void LogProcessor::clearDatabase()
{
    if(database)
    {
        database->clearDatabase();
    }
    else
        emit operationStatus("Database not initialized.");
}