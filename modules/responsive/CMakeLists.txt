qt_add_library(responsive STATIC
    responsive.h
    responsive.cpp
)
target_link_libraries(responsive PUBLIC Qt6::Core Qt6::Gui)
target_include_directories(responsive INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})
