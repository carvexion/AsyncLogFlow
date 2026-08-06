#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "controller/controller.h"
#include <QQmlContext>
#include <QQuickStyle>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQuickStyle::setStyle("Fusion");

    QQmlApplicationEngine engine;

    AppController controller;

    engine.rootContext()->setContextProperty("appController", &controller);

    engine.loadFromModule("AsyncLogAnalyzer", "Main");

    if(engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
