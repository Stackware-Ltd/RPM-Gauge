#include "responsive.h"

#include <QScreen>
#include <QGuiApplication>

/**
 * @brief Constructor for the Responsive class which is used for QML Component sizing.
 *        Calculates dimensions for a component mapped from a base resolution to a target resolution.
 *
 * @param baseWidth : The base width of the UI mockup (used to derive base width of assets).
 * @param baseHeight : The base height of the UI mockup (used to derive base height of assets).
 * @param targetWidth : The width of the target display to which the UI mockup is to be mapped.
 * @param targetHeight : The height of the target display  to which the UI mockup is to be mapped.
 * @param parent : Reference to parent object.
 */
Responsive::Responsive(int baseWidth, int baseHeight, int targetWidth, int targetHeight, QObject *parent)
    : QObject(parent)
{

    // Set base width and height
    m_baseWidth = baseWidth == 0 ? 1920 : baseWidth;
    m_baseHeight = baseHeight == 0 ? 1080 : baseHeight;

    // Auto detect target screen width and height
    int detectedTargetWidth = QGuiApplication::primaryScreen()->size().width();
    int detectedTargetHeight = QGuiApplication::primaryScreen()->size().height();

    // Set new width and high
    m_targetWidth = targetWidth == 0 ? detectedTargetWidth : targetWidth;
    m_targetHeight = targetHeight == 0 ? detectedTargetHeight : targetHeight;
    m_displayMode = (targetWidth == 0 && targetHeight == 0) ? "EmbeddedMode" : "NativeMode";

    // Print sizes to debug
    qInfo() << "Base width: " << m_baseWidth;
    qInfo() << "Base height: " << m_baseHeight;
    qInfo() << "Target width: " << m_targetWidth;
    qInfo() << "Target height: " << m_targetHeight;
    qInfo() << "Display Mode: " << m_displayMode;
}

/**
 * @brief Destructor for the Responsive class.
 */
Responsive::~Responsive()
{
}

/**
 * @brief Maps the provided width relative to the target width.
 *        The provided width itself is relative to the base width.
 *
 * @param rawWidth : The component/asset width which is to be mapped.
 * @return the mapped width.
 */
double Responsive::width(double rawWidth)
{
    double factor = rawWidth / m_baseWidth;
    double mappedWidth = factor * m_targetWidth;
    return mappedWidth;
}

/**
 * @brief Maps the provided height relative to the target height.
 *        The provided height itself is relative to the base height.
 *
 * @param rawHeight : The component/asset height which is to be mapped.
 * @return the mapped height.
 */
double Responsive::height(double rawHeight)
{
    double factor = rawHeight / m_baseHeight;
    double mappedHeight = factor * m_targetHeight;
    return mappedHeight;
}

/**
 * @brief Maps the provided size relative to both the target height and width.
 *        The provided height itself is relative to the base height.
 *
 * @param rawSize : The font/pixel size which is to be mapped.
 * @return the mapped size.
 */
double Responsive::average(int rawSize)
{
    double calc = (width(rawSize) + height(rawSize)) / 2;
    return calc;
}

/**
 * @brief Gets the currently defined target screen width.
 * @return
 */
int Responsive::getScreenWidth()
{
    return m_targetWidth;
}

/**
 * @brief Gets the currently defined target screen height
 * @return
 */
int Responsive::getScreenHeight()
{
    return m_targetHeight;
}

/**
 * @brief Sets a display mode for the application (NativeMode or EmbeddedMode)
 * @param mode
 */
void Responsive::setDisplayMode(QString mode)
{
    m_displayMode = mode;
}

/**
 * @brief Gets the active display mode
 * @return
 */
QString Responsive::getDisplayMode()
{
    return m_displayMode;
}
