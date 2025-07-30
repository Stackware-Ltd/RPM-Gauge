#include "SerialReader.h"
#include <QSerialPortInfo>
#include <QDebug>

SerialReader::SerialReader(QObject *parent) : QObject(parent) {
    foreach (const QSerialPortInfo &info, QSerialPortInfo::availablePorts()) {
        qDebug() << "Port:" << info.portName();
    }

    serial.setPortName("ttyS0");
    serial.setBaudRate(QSerialPort::Baud9600);

    if (serial.open(QIODevice::ReadOnly)) {
        connect(&serial, &QSerialPort::readyRead, this, &SerialReader::readData);
        qDebug() << "Port opened.";
    } else {
        qDebug() << "Failed to open port.";
    }
}

int SerialReader::value() const {
    return latest_value;
}

void SerialReader::readData() {
    QByteArray data = serial.readAll();
    bool ok;
    int newValue = data.trimmed().toInt(&ok);
    if (ok && newValue != latest_value) {
        latest_value = newValue;
        emit valueChanged();
    }
}
