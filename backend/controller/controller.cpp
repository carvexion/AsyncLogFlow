#include "controller.h"
#include "worker/logworker.h"
#include <QTimer>
#include <QUrl>
#include <QSettings>

AppController::AppController(QObject *parent)
    : QObject(parent)
{
    m_currentFormat = QSettings().value("currentFormat", "AUTO DETECT").toString();
    m_defaultLogPath = QSettings().value("defaultLogPath").toString();
    m_useNotification = QSettings().value("useNotification", true).toBool();
    m_usePagination = QSettings().value("usePagination", false).toBool();
    m_useElementsSound = QSettings().value("useElementsSound", false).toBool();
    m_limitValue = QSettings().value("limitValue", 80).toInt();
    m_offsetValue = QSettings().value("offsetValue", 0).toInt();
    m_useNotificationSounds = QSettings().value("useNotificationSound", true).toBool();
    m_elementsVolume = QSettings().value("elementsVolume", 0.4).toDouble();
    m_notificationVolume = QSettings().value("notificationVolume", 0.4).toDouble();
    m_showSplashOnce = QSettings().value("showSplashOnce", true).toBool();

    m_tick.setInterval(250);
    worker = new LogWorker();
    worker->moveToThread(&thread);
    connect(&thread, &QThread::finished,
            worker,
            &QObject::deleteLater);

    connect(&m_tick, &QTimer::timeout,
            this, [this]()
    {
        m_elapsedMs = m_elapsed.elapsed();
        emit elapsedChanged();
    });

    connect(worker, &LogWorker::finished,
            this,
            [this](bool success)
            {
                setProcessing(false);
                updateFiltersFromLogs(m_model.logs());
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
                if(!m_processing)
                    updateFiltersFromLogs(m_model.logs());
                m_model.setLogs(logs);
            });

    connect(worker, &LogWorker::exportFinished,
            this,
            &AppController::exportFinished);

    connect(worker, &LogWorker::logsCount,
            this, [this](int total)
            {

                if(m_usePagination && total > 0 && m_offsetValue >= total)
                {
                    const int badOffset = m_offsetValue;
                    m_offsetValue = 0;
                    QSettings().setValue("offsetValue", 0);
                    emit paginationSettingsChanged();
                    emit operationStatus(
                    QString("Skip value %1 is more than logs (2%). Offset reset to 0.")
                        .arg(badOffset).arg(total));
                    loadLogsByPage();
                return;
                }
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

    connect(worker, &LogWorker::counts,
            this, [this](qint64 parsed, qint64 total)
    {
        m_parsedCount = parsed;
        m_totalCount = total;
        emit countsChanged();
    });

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
    m_parsedCount = 0;
    m_totalCount = 0;
    emit countsChanged();
    if(path.isEmpty())
    {
        emit operationStatus("Can't parse an empty path!");
        return;
    }
    if(m_processing)
        return;

    updateProgress(0);
    setProcessing(true);
    emit startWork(path, m_currentFormat);
}


void AppController::clearModel()
{
    if(m_processing) return;
    updateFiltersFromLogs({});
    emit clearLogs();
}


void AppController::resetProgress()
{
    QTimer::singleShot(1000, this, [this]()
    {
        if(m_processing)
            return;

        updateProgress(0);
    });
}


void AppController::exportCsv(const QString &path)
{
    if(m_processing) return;
    emit exportCsvSignal(m_model.logs(), path);
}


void AppController::clearDatabase()
{
    if(m_processing) return;
    emit clearDb();
}


void AppController::loadLogsByPage()
{
    m_pageSize = m_limitValue;
    m_currentPage = 1;
    emit loadPageRequest(m_pageSize, m_offsetValue);
    emit currentPageChanged();
}


void AppController::loadLogs()
{
    if(m_processing) return;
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
    if(m_processing) return;
    const QString escaped = QRegularExpression::escape(text);
    m_proxyModel.setFilterRegularExpression(QRegularExpression(escaped, QRegularExpression::CaseInsensitiveOption));
}


LogFilterProxyModel *AppController::proxyModel()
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
    }
    else
    {
        const int remainingLogs = qMax(0, totalLogs - m_offsetValue);
        m_totalPages = (remainingLogs + limit - 1) / limit;
        if(m_totalPages == 0) m_currentPage = 1;
        else if(m_currentPage > m_totalPages) m_currentPage = m_totalPages;
    }
    emit totalPagesChanged();
    emit currentPageChanged();
}


void AppController::loadPage(int page)
{
    if(page < 1) return;
    if(page > m_totalPages) return;
    if(m_pageSize <= 0) return;
    m_currentPage = page;
    int offset = m_offsetValue + (page - 1) * m_pageSize;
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


void AppController::setProcessing(bool value)
{
    if(m_processing == value) return;
    m_processing = value;

    if(value)
    {
        m_elapsed.start();
        m_elapsedMs = 0;
        m_tick.start();
    }
    else
    {
        m_tick.stop();
        m_elapsedMs = m_elapsed.elapsed();
    }
    emit elapsedChanged();
    emit processingChanged(m_processing);
}


void AppController::saveDefaultLogPath(const QString &path)
{
    const QString trimmed = path.trimmed();
    if(trimmed == m_defaultLogPath) return;
    m_defaultLogPath = trimmed;
    QSettings().setValue("defaultLogPath", trimmed);
    emit defaultLogPathChanged();
}


QString AppController::defaultLogPath() const
{
    return m_defaultLogPath;
}


bool AppController::useNotification() const
{
    return m_useNotification;
}


void AppController::setNotificationStatus(bool status)
{
    if(status == m_useNotification) return;
    m_useNotification = status;
    QSettings().setValue("useNotification", status);
    emit useNotificationChanged();
}


bool AppController::usePagination() const
{
    return m_usePagination;
}


void AppController::setPaginationStatus(bool status)
{
    if(m_usePagination == status) return;
    m_usePagination = status;
    QSettings().setValue("usePagination", status);
    emit usePaginationChanged();
}


bool AppController::useElementsSound() const
{
    return m_useElementsSound;
}


void AppController::setElementsSoundStatus(bool status)
{
    if(status == m_useElementsSound) return;
    m_useElementsSound = status;
    QSettings().setValue("useElementsSound", status);
    emit useElementsSoundChanged();
}


QString AppController::correctPath(const QUrl& path)
{
    return path.isLocalFile() ? path.toLocalFile() : path.toString();
}


QString AppController::currentFormat() const
{
    return m_currentFormat;
}


void AppController::setCurrentFormat(const QString& format)
{
    if(m_processing) return;
    if(m_currentFormat == format)
        return;
    m_currentFormat = format;
    QSettings().setValue("currentFormat", format);
    emit currentFormatChanged();
}


void AppController::setLevelFilter(const QString& level)
{
    m_proxyModel.setLevelFilter(level);
}


QStringList AppController::availableLevels() const
{
    return m_availableLevels;
}



QStringList AppController::availableSources() const
{
    return m_availableSources;
}


void AppController::updateFiltersFromLogs(const QVector<LogEntry>& logs)
{
    if(m_processing) return;
    QSet<QString> levelsSet;
    QSet<QString> sourcesSet;

    for(const LogEntry& entry : logs)
    {
        if(!entry.level.isEmpty())
            levelsSet.insert(entry.level);
        if(!entry.source.isEmpty())
            sourcesSet.insert(entry.source);
    }

    QStringList newLevels = levelsSet.values();
    newLevels.sort();
    newLevels.prepend(QStringLiteral("ALL"));

    QStringList newSources = sourcesSet.values();
    newSources.sort();
    newSources.prepend(QStringLiteral("ALL"));

    if(m_availableLevels != newLevels || m_availableSources != newSources)
    {
        m_availableLevels = newLevels;
        m_availableSources = newSources;
        emit filterChanged();
    }
}


int AppController::limitValue() const
{
    return m_limitValue;
}


int AppController::offsetValue() const
{
    return m_offsetValue;
}


void AppController::savePaginationSettings(int limit, int offset)
{
    if(limit <= 0) limit = 80;
    if(offset < 0) offset = 0;
    if(m_limitValue != limit || m_offsetValue != offset)
    {
        m_limitValue = limit;
        m_offsetValue = offset;
        QSettings().setValue("limitValue", m_limitValue);
        QSettings().setValue("offsetValue", m_offsetValue);
        emit paginationSettingsChanged();
        if(m_usePagination) loadLogsByPage();
    }
}


bool AppController::useNotificationSounds() const
{
    return m_useNotificationSounds;
}


void AppController::setUseNotificationStatus(bool status)
{
    if(m_useNotificationSounds == status) return;
    m_useNotificationSounds = status;
    QSettings().setValue("useNotificationSound", m_useNotificationSounds);
    emit useNotificationStatusChanged();
}


void AppController::cancelParsing()
{
    if(!m_processing) return;
    worker->requestCancel();
}


qint64 AppController::elapsedMs() const
{
    return m_elapsedMs;
}


qint64 AppController::parsedCount() const
{
    return m_parsedCount;
}


qint64 AppController::totalCount() const
{
    return m_totalCount;
}


double AppController::elementsVolume() const
{
    return m_elementsVolume;
}


double AppController::notificationVolume() const
{
    return m_notificationVolume;
}


void AppController::setElementsVolume(double volume)
{
    if(qFuzzyCompare(m_elementsVolume, volume)) return;
    volume = qBound(0.0, volume, 1.0);
    m_elementsVolume = volume;
    QSettings().setValue("elementsVolume", m_elementsVolume);
    emit elementsVolumeChanged();
}


void AppController::setNotificationVolume(double volume)
{
    if(qFuzzyCompare(m_notificationVolume, volume)) return;
    volume = qBound(0.0, volume, 1.0);
    m_notificationVolume = volume;
    QSettings().setValue("notificationVolume", m_notificationVolume);
    emit notificationVolumeChanged();
}


void AppController::resetDefaultPath()
{
    m_defaultLogPath = "";
    emit defaultLogPathChanged();
}


bool AppController::showSplashOnce() const
{
    return m_showSplashOnce;
}


void AppController::setShowSplashOnce()
{
    if(!m_showSplashOnce) return;
    m_showSplashOnce = !m_showSplashOnce;
    QSettings().setValue("showSplashOnce", m_showSplashOnce);
    emit showSplashOnceChanged();
}