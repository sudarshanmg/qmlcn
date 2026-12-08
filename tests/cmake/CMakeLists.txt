# A minimal app that uses the components as a CMake QML module, the way
# `qmlcn init --cmake` sets them up. tests/cmake.sh builds and lints it.
cmake_minimum_required(VERSION 3.21)
project(qmlcn_cmake_test LANGUAGES CXX)
find_package(Qt6 6.6 REQUIRED COMPONENTS Quick QuickControls2)
qt_standard_project_setup(REQUIRES 6.6)

add_subdirectory(ui)

qt_add_executable(app main.cpp)
qt_add_qml_module(app URI Demo VERSION 1.0 QML_FILES Main.qml)
target_link_libraries(app PRIVATE Qt6::Quick qmlcn_uiplugin)
