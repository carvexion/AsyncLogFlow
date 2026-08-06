#pragma once

#include <QObject>
#include <QThread>
#include "model/listModel.h"
#include "proxyModel/proxyModel.h"

class LogWorker;

class AppController : public QObject
{
    Q_OBJECT

    Q_PROPERTY(LogModel *model READ model NOTIFY modelChanged)

    Q_PROPERTY(int progress READ progress NOTIFY progressChanged)

    Q_PROPERTY(bool processing READ processing NOTIFY processingChanged)

    Q_PROPERTY(QSortFilterProxyModel *proxyModel READ proxyModel CONSTANT)

    Q_PROPERTY(int currentPage READ currentPage NOTIFY currentPageChanged)

    Q_PROPERTY(int totalPage READ totalPage NOTIFY totalPagesChanged)

public:
    explicit AppController(QObject *parent = nullptr);

    LogModel *model();

    int progress() const;

    bool processing() const;

    Q_INVOKABLE void searchLogs(const QString &text);

    QSortFilterProxyModel *proxyModel();

    void updateTotalPages(int totalLogs, int limit);

    Q_INVOKABLE void previousPage();

    Q_INVOKABLE void nextPage();

    Q_INVOKABLE void loadPage(int page);

    ~AppController();

public slots:
    Q_INVOKABLE void startProcessing(const QString &path);

    void updateProgress(int value);

    void clearModel();

    void clearDatabase();

    void resetProgress();

    void exportCsv(const QString &path);

    void loadLogsByPage(int limit, int offset);

    void loadLogs();

    int currentPage() const;

    int totalPage() const;

    void resetPagination();

signals:
    void processingFinished(bool success);

    void startWork(const QString &path);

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

private:
    QThread thread;

    LogWorker *worker = nullptr;

    LogModel m_model;

    ProxyModel m_proxyModel;

    int m_progress = 0;

    bool m_processing = false;

    int m_currentPage = 1;

    int m_pageSize = 0;

    int m_totalPages = 0;
};
