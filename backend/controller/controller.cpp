#include "controller.h"
#include "worker/logworker.h"
#include <QTimer>
#include <QFileDialog>

AppController::AppController(QObject *parent)
    : QObject(parent)
{
    worker = new LogWorker();

    worker->moveToThread(&thread);

    connect(&thread, &QThread::finished,
            worker,
            &QObject::deleteLater);

    connect(worker, &LogWorker::finished,
            this,
            [this](bool success)
            {
                m_processing = false;

                emit processingChanged(m_processing);

                emit processingFinished(success);

                resetProgress();
    });

    connect(worker, &LogWorker::progress,
            this,
            &AppController::updateProgress);

    connect(this, &AppController::startWork,
            worker,
            &LogWorker::processFile);

    connect(worker, &LogWorker::operationStatus,
            this,
            &AppController::operationStatus);

    connect(this, &AppController::clearLogs,
            &m_model,
            &LogModel::clearLogs);

    connect(this, &AppController::exportCsvSignal,
            worker,
            &LogWorker::exportCsv);

    connect(worker, &LogWorker::loadReady,
            this,[this](QVector<LogEntry> logs)
            {
                m_model.setLogs(logs);
            });

    connect(worker, &LogWorker::logsCount,
            this, [this](int total)
            {
                updateTotalPages(total, m_pageSize);
            });

    connect(&m_model, &LogModel::operationStatus,
            this,
            &AppController::operationStatus);

    connect(this, &AppController::loadPageRequest,
            worker,
            &LogWorker::loadLogsByPage);

    connect(this, &AppController::loadLogsRequest,
            worker,
            &LogWorker::loadLogs);

    connect(this, &AppController::clearDb,
            worker,
            &LogWorker::clearDatabase);

    connect(this, &AppController::clearLogs,
            this,
            &AppController::resetPagination);

    m_proxyModel.setSourceModel(&m_model);

    thread.start();

    QMetaObject::invokeMethod(
        worker,
        "init",
        Qt::QueuedConnection);
}

AppController::~AppController()
{
    thread.quit();
    thread.wait();
}

LogModel *AppController::model()
{
    return &m_model;
}

int AppController::progress() const
{
    return m_progress;
}

void AppController::updateProgress(int value)
{
    if(m_progress == value)
    {
        return;
    }

    m_progress = value;

    emit progressChanged(value);
}

void AppController::startProcessing(const QString &path)
{
    if(!m_processing)
    {
        m_processing = true;

        emit processingChanged(m_processing);
    }
    emit startWork(path);
}

void AppController::clearModel()
{
    emit clearLogs();
}

void AppController::resetProgress()
{
    QTimer::singleShot(500, this, [this]()
    {
        m_progress = 0;

        emit progressChanged(m_progress);
    });
}

void AppController::exportCsv(const QString &path)
{
    emit exportCsvSignal(m_model.logs(), path);
}

void AppController::clearDatabase()
{
    emit clearDb();
}

void AppController::loadLogsByPage(int limit, int offset)
{
    if(limit <= 0)
        return;

    m_pageSize = limit;

    m_currentPage = offset / m_pageSize + 1;

    emit loadPageRequest(m_pageSize, offset);

    emit currentPageChanged();
}

void AppController::loadLogs()
{
    m_pageSize = 0;

    resetPagination();

    emit loadLogsRequest();
}

bool AppController::processing() const
{
    return m_processing;
}

void AppController::searchLogs(const QString &text)
{
    m_proxyModel.setFilterRegularExpression(
        QRegularExpression(text, QRegularExpression::CaseInsensitiveOption));
}

QSortFilterProxyModel *AppController::proxyModel()
{
    return &m_proxyModel;
}

int AppController::currentPage() const
{
    return m_currentPage;
}

void AppController::previousPage()
{
    loadPage(m_currentPage - 1);
}

void AppController::nextPage()
{
    loadPage(m_currentPage + 1);
}

void AppController::updateTotalPages(int totalLogs, int limit)
{
    if(limit <= 0)
    {

        m_totalPages = 1;
        m_currentPage = 1;

        emit totalPagesChanged();
        emit currentPageChanged();

        return;
    }

    m_totalPages = (totalLogs + limit - 1) / limit;

    if(m_totalPages == 0)
    {
        m_currentPage = 1;
    }

    else if(m_currentPage > m_totalPages)
    {
        m_currentPage = m_totalPages;
    }

    emit totalPagesChanged();

    emit currentPageChanged();
}

void AppController::loadPage(int page)
{
    if(page < 1)
        return;

    if(m_totalPages == 0)
        return;

    if(page > m_totalPages)
        return;

    if(m_pageSize <= 0)
        return;

    m_currentPage = page;

    int offset = (m_currentPage - 1) * m_pageSize;

    emit loadPageRequest(m_pageSize, offset);

    emit currentPageChanged();
}

int AppController::totalPage() const
{
    return m_totalPages;
}

void AppController::resetPagination()
{
    m_currentPage = 1;

    m_totalPages = 0;

    emit currentPageChanged();

    emit totalPagesChanged();
}