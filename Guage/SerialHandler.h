#ifndef SERIALHANDLER_H
#define SERIALHANDLER_H

#include <QObject>
#include <QSerialPort>
#include <QDebug>

class SerialHandler : public QObject {
    Q_OBJECT
public:
    explicit SerialHandler(QObject *parent = nullptr) {

        // serialRecv.setPortName("/dev/ttyUSB1");
        // serialRecv.setBaudRate(QSerialPort::Baud9600);
        // serialRecv.setBaudRate(QSerialPort::Baud9600);
        // serialRecv.setDataBits(QSerialPort::Data8);
        // serialRecv.setParity(QSerialPort::NoParity);
        // serialRecv.setStopBits(QSerialPort::OneStop);
        // serialRecv.setFlowControl(QSerialPort::NoFlowControl);

        serialSend.setPortName("/dev/ttyUSB0");
        serialSend.setBaudRate(QSerialPort::Baud9600);
        serialSend.setDataBits(QSerialPort::Data8);
        serialSend.setParity(QSerialPort::NoParity);
        serialSend.setStopBits(QSerialPort::OneStop);
        serialSend.setFlowControl(QSerialPort::NoFlowControl);

        if (serialSend.open(QIODevice::WriteOnly)) {
            qDebug() << "Send port opened successfully.";
        } else {
            qDebug() << "Failed to open send port.";
        }

        // if (serialRecv.open(QIODevice::ReadOnly)) {
        //     qDebug() << "Serial port opened.";

        //     connect(&serialRecv, &QSerialPort::readyRead, this, [this]() {
        //         qDebug() << "Recevied Something!";
        //         QByteArray data = serialRecv.readAll();

        //         for (char byte : data) {
        //             if (byte == '\n') {
        //                 QString line = QString::fromUtf8(partialLine).trimmed();
        //                 if (!line.isEmpty()) {
        //                     qDebug() << "ESP32 says:" << line;
        //                 }
        //                 partialLine.clear();
        //             } else {
        //                 partialLine.append(byte);
        //             }
        //         }
        //     });
        // } else {
        //     qDebug() << "Failed to open serial port.";
        // }
    }

    Q_INVOKABLE void sendData(const QString &data) {
        QByteArray byteArrayData = data.toUtf8();
        serialSend.write(byteArrayData);
        serialSend.flush();
        qDebug() << "Sent to ESP32:" << data;
    }

private:
    QSerialPort serialSend;
    // QSerialPort serialRecv;
    QByteArray partialLine;
};

#endif
