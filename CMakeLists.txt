cmake_minimum_required(VERSION 3.16)

project(RPM-Gauge VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick SerialPort Concurrent)

add_subdirectory(modules/responsive)
add_subdirectory(modules/serial-comm)

qt_add_executable(RPM-Gauge
    main.cpp
)

# Add QML import module paths
set(QML_IMPORT_PATH ${CMAKE_CURRENT_SOURCE_DIR}/assets CACHE STRING "" FORCE)

qt_add_qml_module(RPM-Gauge
    URI RPMGauge
    VERSION 1.0
    QML_FILES
        assets/main.qml
        assets/components/RPMGauge/RPMGauge.qml
    RESOURCES
        assets/fonts/din-condensed-bold.ttf assets/fonts/din-next-lt-alabic-bold.ttf assets/fonts/din-next-lt-alabic-regular.ttf assets/fonts/din-next-lt-pro-bold.otf assets/fonts/din-next-lt-pro-medium.otf assets/fonts/din-next-lt-pro-regular.otf
        assets/images/gauge_background.svg assets/images/gauge_inner_ring.svg assets/images/gauge_needle.svg assets/images/gauge_needle_glow_blue.svg assets/images/gauge_needle_glow_purple.svg assets/images/gauge_needle_glow_red.svg assets/images/gauge_needle_glow_white.svg
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/qmltypes
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(RPM-Gauge PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appRPMGauge
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(RPM-Gauge
    PRIVATE Qt6::Quick
    responsive
    serial-comm
)

include(GNUInstallDirs)
install(TARGETS RPM-Gauge
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
