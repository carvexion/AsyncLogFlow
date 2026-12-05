#pragma once

#include <QAbstractListModel>
#include <parser/logstats.h>
#include "parser/logentry.h"

class LogModel : public QAbstractListModel
{
    Q_OBJECT
    Q_DISABLE_COPY(LogModel)
    Q_PROPERTY(int totalCount READ totalCount NOTIFY statsChanged)
    Q_PROPERTY(int infoCount READ infoCount NOTIFY statsChanged)
    Q_PROPERTY(int warningCount READ warningCount NOTIFY statsChanged)
    Q_PROPERTY(int errorCount READ errorCount NOTIFY statsChanged)

public:
    explicit LogModel(QObject *parent = nullptr);
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;
    void setLogs(QVector<LogEntry> logs);
    const QVector<LogEntry> &logs() const;

    int totalCount() const {return m_stats.total;}
    int infoCount() const {return m_stats.info;}
    int warningCount() const {return m_stats.warnings;}
    int errorCount() const {return m_stats.errors;}

    enum Roles
    {
        TimestampRole = Qt::UserRole + 1,
        LevelRole,
        MessageSource,
        MessageRole
    };

private:
    QVector<LogEntry> m_logs;
    LogStats m_stats;
    void updateStats();

public slots:
    void clearLogs();

signals:
    void operationStatus(const QString &text);
    void statsChanged();
};
