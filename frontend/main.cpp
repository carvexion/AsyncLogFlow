#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "backend/controller/controller.h"
#include <QSettings>
#include <QQmlContext>
#include <QQuickStyle>

int main(int argc, char *argv[])
{
    QCoreApplication::setOrganizationName("AsyncLogFlow");
    QCoreApplication::setApplicationName("AsyncLogFlow");
    QGuiApplication app(argc, argv);
    QQuickStyle::setStyle("Fusion");
    QQmlApplicationEngine engine;
    AppController controller;

    engine.rootContext()->setContextProperty("appController", &controller);
    engine.loadFromModule("AsyncLogFlow", "Main");

    if(engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
