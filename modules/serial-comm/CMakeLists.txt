qt_add_library(serial-comm STATIC
    serialcomm.h
    serialcomm.cpp
)
target_link_libraries(serial-comm PUBLIC Qt6::Core Qt6::Gui Qt6::SerialPort Qt6::Concurrent)
target_include_directories(serial-comm INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})
