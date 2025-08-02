#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <responsive.h>
#include <serialcomm.h>
#include <QDir>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    // Parse command line
    QCommandLineParser parser;
    parser.setApplicationDescription("RPM Monitor");
    parser.addHelpOption();

    QCommandLineOption portOption(QStringList() << "p" << "port",
                                  "Serial port device (e.g., ttyUSB0, ttyAMA0). Default is ttyS0).",
                                  "port", "ttyS0");
    parser.addOption(portOption);
    parser.process(app);

    QString portName = parser.value(portOption);
    qDebug() << "Using serial port ==>" << portName;

    // Initialize backend modules
    Responsive *m_resp = new Responsive(720, 720, 720, 720, &app);
    engine.rootContext()->setContextProperty("resp", m_resp);

    SerialComm *m_serialComm = new SerialComm(portName);
    engine.rootContext()->setContextProperty("serial", m_serialComm);

    engine.addImportPath("qrc:/assets");
    engine.addImportPath("qrc:/RPMGauge/assets");

    const QUrl url(QStringLiteral("qrc:/RPMGauge/assets/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);

    engine.load(url);

    return app.exec();
}
