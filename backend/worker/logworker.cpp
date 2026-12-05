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
    processor->setCancelFlag(&m_cancel);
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

    connect(processor, &LogProcessor::counts,
            this, &LogWorker::counts);
}

void LogWorker::processFile(const QString &path, const QString& format)
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");
        emit finished(false);
        return;
    }

    auto result = processor->processFile(path, format);

    if(result.success)
        emit loadReady(result.logs);

    m_cancel.store(false);
    emit finished(result.success);
}

void LogWorker::exportCsv(const QVector<LogEntry> &logs, const QString &path)
{
    if(!processor)
    {
        emit operationStatus("Processor not initialized!");
        emit exportFinished(false);
        return;
    }
    auto result = processor->exportToCsv(logs, path);
    emit exportFinished(result.success);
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


void LogWorker::requestCancel()
{
    m_cancel.store(true);
}