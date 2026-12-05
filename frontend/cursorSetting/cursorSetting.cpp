#include "cursorSetting.h"
#include <QPixmap>
#include <QGuiApplication>
#include <QDebug>
#include <QSize>
#include <QSvgRenderer>


CursorSetting::CursorSetting(QObject *parent)
    : QObject(parent)
{
    m_defaultCursor = loadSvgCursor(
        ":/qt/qml/AsyncLogFlow/resources/cursors/PixelCursorBase.svg",
        QSize(24, 24)
        );

   m_hoverCursor = loadSvgCursor(
        ":/qt/qml/AsyncLogFlow/resources/cursors/PixelCursorHover.svg",
        QSize(24, 24)
        );
}


QCursor CursorSetting::loadSvgCursor(const QString &path, const QSize &size)
{
    QSvgRenderer renderer(path);

    QPixmap pixmap(size);
    pixmap.fill(Qt::transparent);

    QPainter painter(&pixmap);
    renderer.render(&painter);

    return QCursor(pixmap, 0, 0);
}


void CursorSetting::applyBaseCursor(QQuickItem* rootItem)
{
    if(!rootItem)
        return;
    rootItem->setCursor(m_defaultCursor);
}


void CursorSetting::applyHoverCursor(QQuickItem* item)
{
    if(!item)
        return;
    item->setCursor(m_hoverCursor);
}