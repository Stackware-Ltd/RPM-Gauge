#include "serialcomm.h"

SerialComm::SerialComm(QString portName, QObject *parent)
    : QObject(parent)
{
    m_portName = portName;
    m_portCheckerTimer = new QTimer();
    m_portCheckerTimer->setInterval(1000);

    connect(m_portCheckerTimer, &QTimer::timeout, this, &SerialComm::checkSerialPortConnected);

    m_serialPort = new QSerialPort(m_portName);
    m_serialPort->setBaudRate(QSerialPort::Baud9600);
    m_serialPort->setDataBits(QSerialPort::Data8);
    m_serialPort->setParity(QSerialPort::NoParity);
    m_serialPort->setStopBits(QSerialPort::OneStop);
    m_serialPort->setFlowControl(QSerialPort::NoFlowControl);

    connect(m_serialPort, &QSerialPort::readyRead, this, &SerialComm::receiveData);

    m_portCheckerTimer->start();
}

SerialComm::~SerialComm()
{
    m_serialPort->close();
    delete m_serialPort;
}

int SerialComm::getRpm()
{
return m_rpm;
}

void SerialComm::checkSerialPortConnected()
{
    if(!m_serialPort->isOpen()) {
        if (m_serialPort->open(QIODevice::ReadWrite)) {
            qDebug() << "✅ Serial Port opened successfully";
            m_portCheckerTimer->stop();
        }
    }
}

void SerialComm::receiveData()
{
    static QByteArray buffer;

    buffer.append(m_serialPort->readAll());

    while (buffer.contains('\n')) {
        int newlineIndex = buffer.indexOf('\n');
        QByteArray line = buffer.left(newlineIndex).trimmed();
        buffer.remove(0, newlineIndex + 1);

        QString message = QString::fromUtf8(line);
        qDebug() << "📩 Received RPM:" << message;

        bool ok = false;
        int value = message.toInt(&ok);
        if (ok) {
            setRpm(value);
        } else {
            qWarning() << "❌ Invalid RPM format:" << message;
        }
    }
}

void SerialComm::setRpm(int rpm)
{
    m_rpm = rpm;
    emit rpmChanged();
}
