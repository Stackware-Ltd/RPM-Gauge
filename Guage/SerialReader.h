#ifndef SERIALREADER_H
#define SERIALREADER_H

#include <QObject>
#include <QSerialPort>

class SerialReader : public QObject {
    Q_OBJECT
    Q_PROPERTY(int value READ value NOTIFY valueChanged)

public:
    SerialReader(QObject *parent = nullptr);
    int value() const;

signals:
    void valueChanged();

private slots:
    void readData();

private:
    QSerialPort serial;
    int latest_value = 0;
};

#endif
