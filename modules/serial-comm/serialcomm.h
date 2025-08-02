#ifndef SERIAL_COMM_H
#define SERIAL_COMM_H

#include <QDebug>
#include <QObject>
#include <QtSerialPort/QSerialPort>
#include <QtSerialPort/QSerialPortInfo>
#include <QTimer>
#include <QtConcurrent>

class SerialComm : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int rpm READ getRpm WRITE setRpm NOTIFY rpmChanged)

public:
    explicit SerialComm(QString portname, QObject *parent = nullptr);
    ~SerialComm();

    Q_INVOKABLE int getRpm();

signals:
    void rpmChanged();

public slots:
    void checkSerialPortConnected();
    void receiveData();

private:
    void setRpm(int rpm);

    QString m_portName = "";
    QSerialPort * m_serialPort;
    QTimer * m_portCheckerTimer;

    int m_rpm = 0;
};

#endif // SERIAL_COMM_H
