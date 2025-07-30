#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QSerialPort>
#include <QDebug>
#include <QQmlContext>
#include "SerialHandler.h"


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    SerialHandler serialHandler;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("serialHandler", &serialHandler);
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Guage", "Main");

    return app.exec();
}



