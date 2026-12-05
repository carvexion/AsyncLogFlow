#pragma once
#include <QObject>
#include <QSortFilterProxyModel>

class LogFilterProxyModel : public QSortFilterProxyModel
{
    Q_OBJECT
    Q_DISABLE_COPY(LogFilterProxyModel)
    Q_PROPERTY(QString levelFilter READ levelFilter WRITE setLevelFilter  NOTIFY levelFilterChanged)

public:
    explicit LogFilterProxyModel(QObject *parent = nullptr);
    QString levelFilter() const;
    void setLevelFilter(const QString& filter);
signals:
    void levelFilterChanged();
private:
    QString m_levelFilter;
protected:
    bool filterAcceptsRow(int sourceRow, const QModelIndex& sourceParent) const override;
};
