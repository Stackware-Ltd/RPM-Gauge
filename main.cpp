#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QSerialPort>
#include <QSerialPortInfo>
#include <QTextStream>
#include <QObject>
#include <QDebug>
#include <QQmlContext>
#include "SerialReceiver.h"

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));
    QGuiApplication app(argc, argv);


    SerialReceiver serialReceiver;


    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("serialBridge", &serialReceiver);

    QSerialPort *serial = new QSerialPort;


    serial->setPortName("/dev/ttyUSB1");
    serial->setBaudRate(QSerialPort::Baud9600);
    serial->setDataBits(QSerialPort::Data8);
    serial->setParity(QSerialPort::NoParity);
    serial->setStopBits(QSerialPort::OneStop);
    serial->setFlowControl(QSerialPort::NoFlowControl);

    if (!serial->open(QIODevice::ReadOnly)) {
        qWarning() << "❌ Failed to open serial port:" << serial->errorString();
    } else {
        qDebug() << "✅ Serial port opened successfully.";
    }



    QObject::connect(serial, &QSerialPort::readyRead, [serial, &serialReceiver]() {
        static QByteArray buffer;

        buffer.append(serial->readAll());

        while (buffer.contains('\n')) {
            int newlineIndex = buffer.indexOf('\n');
            QByteArray line = buffer.left(newlineIndex).trimmed();
            buffer.remove(0, newlineIndex + 1);

            QString message = QString::fromUtf8(line);
            qDebug() << "📩 Received:" << message;

            // Extract the number from "ACK:384"
            QStringList parts = message.split(":");
            if (parts.size() == 2 && parts[0] == "ACK") {
                bool ok = false;
                int value = parts[1].toInt(&ok);
                if (ok) {
                    serialReceiver.setCurrentValue(value);
                } else {
                    qWarning() << "❌ Invalid number format after ACK:" << parts[1];
                }
            } else {
                qWarning() << "❌ Unexpected message format:" << message;
            }
        }
    });

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("gauge", "Main");

    return app.exec();
}
