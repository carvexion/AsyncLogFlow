#pragma once

#include <QObject>
#include <QCursor>
#include <QtQml/qqmlregistration.h>
#include <QQuickItem>
#include <QPainter>

class CursorSetting : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

public:
    explicit CursorSetting(QObject *parent = nullptr);

    Q_INVOKABLE void applyBaseCursor(QQuickItem* rootItem);
    Q_INVOKABLE void applyHoverCursor(QQuickItem* item);

    QCursor loadSvgCursor(const QString &path, const QSize &size);

private:
    QCursor m_defaultCursor;
    QCursor m_hoverCursor;
    bool m_cursorActive = false;
};

