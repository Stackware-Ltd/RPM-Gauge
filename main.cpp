#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <responsive.h>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    Responsive *m_resp = new Responsive(720, 720, 720, 720, &app);
    engine.rootContext()->setContextProperty("resp", m_resp);

    engine.addImportPath("qrc:/assets");

    const QUrl url(QStringLiteral("qrc:/assets/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
        &app, [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);

    engine.load(url);

    return app.exec();
}
