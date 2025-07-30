#ifndef SERIALRECEIVER_H
#define SERIALRECEIVER_H

#include <QObject>

class SerialReceiver : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int currentValue READ currentValue WRITE setCurrentValue NOTIFY currentValueChanged)

public:
    explicit SerialReceiver(QObject *parent = nullptr) : QObject(parent), m_currentValue(0) {}

    int currentValue() const { return m_currentValue; }

public slots:
    void setCurrentValue(int value) {
        if (m_currentValue != value) {
            m_currentValue = value;
            emit currentValueChanged();
        }
    }

signals:
    void currentValueChanged();

private:
    int m_currentValue;
};

#endif // SERIALRECEIVER_H
