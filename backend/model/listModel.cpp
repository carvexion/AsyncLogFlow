#include "model/listModel.h"

LogModel::LogModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int LogModel::rowCount(const QModelIndex &parent) const
{
    if(parent.isValid())
        return 0;

    return m_logs.size();
}

QHash<int, QByteArray> LogModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles.reserve(3);

    roles[TimestampRole] = "timestamp";
    roles[LevelRole] = "level";
    roles[MessageRole] = "message";

    return roles;
}

QVariant LogModel::data(const QModelIndex &index, int role) const
{
    if(!index.isValid() ||
        index.row() < 0 ||
        index.row() >= m_logs.size())
    {
        return {};
    }

    const LogEntry &entry = m_logs[index.row()];

    if(role < TimestampRole || role > MessageRole)
        return {};

    switch(role)
    {
    case TimestampRole:
        return entry.timestamp.toString(Qt::ISODate);

    case LevelRole:
        return entry.level;

    case MessageRole:
        return entry.message;

    default:
        return {};
    }
}

void LogModel::setLogs(QVector<LogEntry> logs)
{
    beginResetModel();

    m_logs = std::move(logs);

    endResetModel();
}


void LogModel::clearLogs()
{
    beginResetModel();

    m_logs.clear();

    endResetModel();

    emit operationStatus("All logs cleared! ✅");
}

const QVector<LogEntry> &LogModel::logs() const
{
    return m_logs;
}