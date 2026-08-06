#include "worker/logworker.h"
#include "parser/processResult.h"
#include "processor/logprocessor.h"
#include "database/database.h"

LogWorker::LogWorker(QObject *parent)
    : QObject(parent)
{
}

void LogWorker::init()
{
    database = new Database(false, this);

    processor = new LogProcessor(this);

    processor->setDatabase(database);

    connect(processor, &LogProcessor::operationStatus,
            this,
            &LogWorker::operationStatus);

    connect(processor, &LogProcessor::progress,
            this,
            &LogWorker::progress);

    connect(processor, &LogProcessor::logsCount,
            this,
            &LogWorker::logsCount);
}

void LogWorker::processFile(const QString &path)
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");

        emit finished(false);

        return;
    }

    auto result = processor->processFile(path);

    emit finished(result.success);

    if(!result.success)
        return;

    emit loadReady(result.logs);
}

void LogWorker::exportCsv(const QVector<LogEntry> &logs, const QString &path)
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");

        emit finished(false);

        return;
    }

    auto result = processor->exportToCsv(logs, path);

    emit finished(result.success);
}

void LogWorker::loadLogsByPage(int limit, int offset)
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");

        return;
    }

    auto result = processor->loadLogsPage(limit, offset);

    if(!result.success)
    {
        emit operationStatus(result.error);

        return;
    }

    emit loadReady(result.logs);
}

void LogWorker::loadLogs()
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");

        return;
    }

    auto result = processor->loadLogs();

    if(!result.success)
    {
        emit operationStatus(result.error);

        return;
    }

    emit loadReady(result.logs);
}

void LogWorker::clearDatabase()
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized");

        return;
    }

    processor->clearDatabase();
}