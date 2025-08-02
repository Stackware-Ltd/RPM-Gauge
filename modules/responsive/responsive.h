#ifndef RESPONSIVE_H
#define RESPONSIVE_H

#include <QDebug>
#include <QObject>

class Responsive : public QObject
{
    Q_OBJECT

public:

    explicit Responsive(int baseWidth, int baseHeight, int targetWidth=0, int targetHeight=0, QObject *parent = nullptr);
    ~Responsive();

    Q_INVOKABLE double width(double rawWidth);
    Q_INVOKABLE double height(double rawHeight);
    Q_INVOKABLE double average(int rawSize);

    Q_INVOKABLE int getScreenWidth();
    Q_INVOKABLE int getScreenHeight();

    Q_INVOKABLE void setDisplayMode(QString mode);
    Q_INVOKABLE QString getDisplayMode();

private:

    int m_baseWidth;
    int m_baseHeight;
    int m_targetWidth;
    int m_targetHeight;
    QString m_displayMode;
};

#endif // RESPONSIVE_H
