#include "proxyModel/proxyModel.h"
#include "model/listModel.h"

ProxyModel::ProxyModel(QObject *parent)
    : QSortFilterProxyModel(parent)
{
}

bool ProxyModel::filterAcceptsRow(int row, const QModelIndex &parent) const
{
    if(!sourceModel())
        return false;

    QModelIndex index =
        sourceModel()->index(row, 0, parent);

    QString timestamp =
        sourceModel()->data(index, LogModel::TimestampRole).toString();

    QString level =
        sourceModel()->data(index, LogModel::LevelRole).toString();

    QString message =
        sourceModel()->data(index, LogModel::MessageRole).toString();

    const auto reg = filterRegularExpression();

    return sourceModel()->data(index, LogModel::TimestampRole).toString().contains(reg)
        || sourceModel()->data(index, LogModel::LevelRole).toString().contains(reg)
        || sourceModel()->data(index, LogModel::MessageRole).toString().contains(reg);
}