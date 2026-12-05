#include <QFileInfo>
#include <QUrl>
#include <QDir>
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
    connect(&manager, &LogParserManager::counts,
            this, &LogProcessor::counts);
}

namespace
{
constexpr char CsvHeader[] = "timestamp,level,message\n";
}

ProcessResult LogProcessor::processFile(const QString &rawPath, const QString& format)
{
    if(!database)
    {
        qWarning() << "Database not initialized.";
        emit operationStatus("Database not initialized! ❌");
        return ProcessResult::fail("Database not initialized.");
    }

    const PathCheck chk = checkInputPath(rawPath,format);

    if(!chk.ok())
    {
        qWarning() << "Invalid path!" << chk.error;
        emit operationStatus(chk.error + "❌");
        return ProcessResult::fail(chk.error);
    }

    QFile file(chk.path);

    if(!file.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qWarning() << "Unable to open file: " << chk.path;
        emit operationStatus("Unable to open file! ❌");
        return ProcessResult::fail("Unable to open file!");
    }


    QVector<LogEntry> logs = manager.parse(chk.path,file,format);
    const bool canceled = m_cancel && m_cancel->load();

    if(logs.isEmpty())
        return ProcessResult::fail("Parsing Canceled");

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

    emit operationStatus(canceled
        ? "Parsing canceled, kept " + QString::number(logs.size()) + " entries"
        : "File parsed successfully! ✅");
    return ProcessResult::ok(std::move(logs));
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
    return ProcessResult::ok(std::move(logs));
}


bool LogProcessor::isValidFile(const QString &path)
{
    QFileInfo info(path);
    QString ext = info.suffix().toLower();
    static const QStringList validExts{
        "txt",
        "log",
        "csv",
        "json",
        "xml"
    };

    return validExts.contains(ext);
}

void LogProcessor::setDatabase(Database *db)
{
    if(database != nullptr)
        disconnect(database, nullptr, this, nullptr);
    database = db;
    if(db != nullptr)
        connect(database, &Database::operationStatus,
                this,
                &LogProcessor::operationStatus);
    else
        qWarning() << "Database has nullptr value!\n";
}

OperationResult LogProcessor::exportToCsv(const QVector<LogEntry> &logs, const QString &path)
{
    QString localPath = normalizePath(path);

    if(localPath.isEmpty() || !QFileInfo(localPath).dir().exists())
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
        QString escapeMsg = entry.message;
        escapeMsg.replace('"', "\"\"");
        stream << entry.timestamp.toString(Qt::ISODate) << ","
               << entry.level << ","
               << '"' << escapeMsg << '"' << "\n";
    }

    qDebug() << "CSV absolute path: "
             << QFileInfo(file).absoluteFilePath();
    emit operationStatus("File exported successfully! ✅");
    return OperationResult::ok();
}


ProcessResult LogProcessor::loadLogs()
{
    if(!database)
    {
        emit operationStatus("Database not initialized.");
        return ProcessResult::fail("Database not initialized");
    }

    QVector<LogEntry> logs = database->loadLogs();
    return ProcessResult::ok(std::move(logs));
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

QString LogProcessor::normalizePath(const QString &raw)
{
    QString s = raw.trimmed();

    if(s.size() >= 2 &&
        ((s.startsWith('"') && s.endsWith('"')) ||
         (s.startsWith('\'') && s.endsWith('\''))))
    {
        s = s.mid(1, s.size() - 2).trimmed();
    }

    if(s.isEmpty())
    {
        return {};
    }

    if(s.startsWith("file:", Qt::CaseInsensitive))
        s = QUrl(s).toLocalFile();
    else if(s == "~" || s.startsWith("~/"))
        s = QDir::homePath() + s.mid(1);

    return QFileInfo(QDir::fromNativeSeparators(s)).absoluteFilePath();
}

LogProcessor::PathCheck LogProcessor::checkInputPath(const QString &raw, const QString& format)
{
    const QString p = normalizePath(raw);
    if(p.isEmpty()) return {{}, "Path is empty"};
    const QFileInfo fi(p);
    if(!fi.exists()) return {{}, "File does not exist"};
    if(!fi.isFile()) return {{},"Path is not a file"};
    if(!fi.isReadable()) return {{}, "File is not readable"};
    if(fi.size() == 0) return {{}, "File is empty"};
    if(format != QStringLiteral("AUTO") && !isValidFile(p)) return {{}, "Unsupported file format"};
    return {p, {}};
}


void LogProcessor::setCancelFlag(const std::atomic<bool>* flag)
{
    m_cancel = flag;
    manager.setCancelFlag(flag);
}