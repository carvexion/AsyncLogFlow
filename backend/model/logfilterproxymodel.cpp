#include "logfilterproxymodel.h"
#include <model/listModel.h>
#include <QSettings>

LogFilterProxyModel::LogFilterProxyModel(QObject *parent)
    :  QSortFilterProxyModel(parent)
{
    m_levelFilter = QSettings().value(QStringLiteral("levelFilter"), QStringLiteral("ALL")).toString();
}


QString LogFilterProxyModel::levelFilter() const
{
    return m_levelFilter;
}


void LogFilterProxyModel::setLevelFilter(const QString& filter)
{
    if(m_levelFilter == filter)
        return;
    m_levelFilter = filter;
    invalidateFilter();
    QSettings().setValue("levelFilter", filter);
    emit levelFilterChanged();
}


bool LogFilterProxyModel::filterAcceptsRow(int sourceRow, const QModelIndex& sourceParent) const
{
    if(!sourceModel()) return false;
    const QModelIndex index = sourceModel()->index(sourceRow, 0, sourceParent);
    if(!index.isValid()) return false;
    if(m_levelFilter != QLatin1StringView("ALL"))
    {
        const QString rowLevel = index.data(LogModel::LevelRole).toString();
        if(m_levelFilter.compare(QLatin1StringView("WARNING"), Qt::CaseInsensitive) == 0)
        {
            if(!rowLevel.startsWith(QLatin1StringView("WARN"), Qt::CaseInsensitive)) return false;
        }
        else
        {
            if(rowLevel.compare(m_levelFilter, Qt::CaseInsensitive) != 0) return false;
        }
    }
    const QRegularExpression regex = filterRegularExpression();
    if(!regex.pattern().isEmpty())
    {
        const QString message = index.data(LogModel::MessageRole).toString();
        return regex.match(message).hasMatch();
    }
    return true;
}