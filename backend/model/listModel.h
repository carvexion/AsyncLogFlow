#pragma once

#include <QAbstractListModel>
#include "parser/logentry.h"

class LogModel : public QAbstractListModel
{
    Q_OBJECT

    Q_DISABLE_COPY(LogModel)

public:
    explicit LogModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;

    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;

    QHash<int, QByteArray> roleNames() const override;

    void setLogs(QVector<LogEntry> logs);

    const QVector<LogEntry> &logs() const;

    enum Roles
    {
        TimestampRole = Qt::UserRole + 1,
        LevelRole,
        MessageRole
    };

private:
    QVector<LogEntry> m_logs;

public slots:
    void clearLogs();

signals:
    void operationStatus(const QString &text);
};
