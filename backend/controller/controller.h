#pragma once
#include <QObject>
#include <QThread>
#include <QElapsedTimer>
#include <QTimer>
#include "model/listModel.h"
#include <model/logfilterproxymodel.h>
class LogWorker;

class AppController : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY(AppController)

    Q_PROPERTY(LogModel *model READ model NOTIFY modelChanged)
    Q_PROPERTY(int progress READ progress NOTIFY progressChanged)
    Q_PROPERTY(bool processing READ processing NOTIFY processingChanged)
    Q_PROPERTY(LogFilterProxyModel *proxyModel READ proxyModel CONSTANT)
    Q_PROPERTY(int currentPage READ currentPage NOTIFY currentPageChanged)
    Q_PROPERTY(int totalPage READ totalPage NOTIFY totalPagesChanged)
    Q_PROPERTY(bool useElementsSound READ useElementsSound NOTIFY useElementsSoundChanged)
    Q_PROPERTY(QString defaultLogPath READ defaultLogPath NOTIFY defaultLogPathChanged)
    Q_PROPERTY(bool useNotification READ useNotification NOTIFY useNotificationChanged)
    Q_PROPERTY(bool usePagination READ usePagination NOTIFY usePaginationChanged)
    Q_PROPERTY(QString currentFormat READ currentFormat WRITE setCurrentFormat NOTIFY currentFormatChanged)
    Q_PROPERTY(QStringList availableLevels READ availableLevels NOTIFY filterChanged)
    Q_PROPERTY(QStringList availableSources READ availableSources NOTIFY filterChanged)
    Q_PROPERTY(int limitValue READ limitValue NOTIFY paginationSettingsChanged)
    Q_PROPERTY(int offsetValue READ offsetValue NOTIFY paginationSettingsChanged)
    Q_PROPERTY(bool useNotificationSounds READ useNotificationSounds NOTIFY useNotificationStatusChanged)
    Q_PROPERTY(qint64 elapsedMs READ elapsedMs NOTIFY elapsedChanged)
    Q_PROPERTY(qint64 parsedCount READ parsedCount NOTIFY countsChanged)
    Q_PROPERTY(qint64 totalCount READ totalCount NOTIFY countsChanged)
    Q_PROPERTY(double elementsVolume READ elementsVolume WRITE setElementsVolume NOTIFY elementsVolumeChanged)
    Q_PROPERTY(double notificationVolume READ notificationVolume WRITE setNotificationVolume NOTIFY notificationVolumeChanged)
    Q_PROPERTY(bool showSplashOnce READ showSplashOnce NOTIFY showSplashOnceChanged)

public:
    explicit AppController(QObject *parent = nullptr);
    LogModel *model();
    LogFilterProxyModel *proxyModel();

    int progress() const;
    bool processing() const;
    void updateTotalPages(int totalLogs, int limit);
    qint64 elapsedMs() const;

    Q_INVOKABLE void searchLogs(const QString &text);
    Q_INVOKABLE void previousPage();
    Q_INVOKABLE void nextPage();
    Q_INVOKABLE void loadPage(int page);
    Q_INVOKABLE void startProcessing(const QString &path);
    Q_INVOKABLE void saveDefaultLogPath(const QString &path);
    Q_INVOKABLE void setNotificationStatus(bool status);
    Q_INVOKABLE void setPaginationStatus(bool status);
    Q_INVOKABLE void setElementsSoundStatus(bool status);
    Q_INVOKABLE QString correctPath(const QUrl& path);
    Q_INVOKABLE void setLevelFilter(const QString& level);
    Q_INVOKABLE void savePaginationSettings(int limit, int offset);
    Q_INVOKABLE void setUseNotificationStatus(bool status);
    Q_INVOKABLE void cancelParsing();
    Q_INVOKABLE void setElementsVolume(double volume);
    Q_INVOKABLE void setNotificationVolume(double volume);
    Q_INVOKABLE void setShowSplashOnce();
    void setCurrentFormat(const QString& format);
    qint64 parsedCount() const;
    qint64 totalCount() const;
    double elementsVolume() const;
    double notificationVolume() const;

    QString defaultLogPath() const;
    bool useElementsSound() const;
    bool useNotification() const;
    bool usePagination() const;
    bool showSplashOnce() const;
    int currentPage() const;
    int totalPage() const;
    int limitValue() const;
    int offsetValue() const;
    QString currentFormat() const;
    QStringList availableLevels() const;
    QStringList availableSources() const;
    bool useNotificationSounds() const;
    void setCancelFlag(const std::atomic<bool>* flag);

    ~AppController();

public slots:
    void updateProgress(int value);
    void clearModel();
    void clearDatabase();
    void resetProgress();
    void exportCsv(const QString &path);
    void loadLogsByPage();
    void loadLogs();
    void resetPagination();
    Q_INVOKABLE void resetDefaultPath();

signals:
    void processingFinished(bool success);
    void exportFinished(bool success);
    void startWork(const QString &path, const QString& format);
    void progressChanged(int value);
    void operationStatus(const QString &path);
    void modelChanged();
    void clearLogs();
    void clearDb();
    void exportCsvSignal(const QVector<LogEntry> &logs, const QString &path);
    void processingChanged(bool processing);
    void currentPageChanged();
    void totalPagesChanged();
    void loadLogsRequest();
    void loadPageRequest(int limit, int offset);
    void defaultLogPathChanged();
    void useNotificationChanged();
    void usePaginationChanged();
    void useElementsSoundChanged();
    void currentFormatChanged();
    void filterChanged();
    void paginationSettingsChanged();
    void useNotificationStatusChanged();
    void elapsedChanged();
    void countsChanged();
    void elementsVolumeChanged();
    void notificationVolumeChanged();
    void showSplashOnceChanged();

private:
    QThread thread;
    LogWorker *worker = nullptr;
    LogModel m_model;
    LogFilterProxyModel m_proxyModel;

    QElapsedTimer m_elapsed;
    QTimer m_tick;
    qint64 m_elapsedMs = 0;

    bool m_processing = false;
    int m_progress = 0;
    int m_currentPage = 1;
    int m_pageSize = 0;
    int m_totalPages = 0;
    int m_limitValue = 80;
    int m_offsetValue = 0;
    qint64 m_parsedCount = 0;
    qint64 m_totalCount = 0;
    bool m_useElementsSound = false;
    bool m_useNotification = true;
    bool m_usePagination = false;
    bool m_useNotificationSounds = true;
    bool m_isParsing = false;
    bool m_showSplashOnce = true;
    QString m_defaultLogPath;
    QString m_currentFormat = QStringLiteral("AUTO");
    QStringList m_availableLevels = {QStringLiteral("ALL")};
    QStringList m_availableSources = {QStringLiteral("ALL")};

    double m_notificationVolume = 0.4;
    double m_elementsVolume = 0.4;

    void setProcessing(bool value);
    void updateFiltersFromLogs(const QVector<LogEntry>& logs);
};
