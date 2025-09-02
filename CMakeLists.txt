cmake_minimum_required(VERSION 3.16)

project(Workshop VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_resources(APP_RESOURCES resources.qrc)

qt_add_executable(appWorkshop
    main.cpp
    ${APP_RESOURCES}
)

qt_add_qml_module(appWorkshop
    URI Workshop
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES Trapshape.qml
        QML_FILES TrapezoidBox.qml
        QML_FILES PressureBox.qml
        QML_FILES Bpm.qml
        QML_FILES Diascan.qml
        QML_FILES Qb.qml
        QML_FILES LeftIcons.qml
        RESOURCES
        RESOURCES resources.qrc
        QML_FILES Sanitize.qml
        QML_FILES Footer.qml
)



# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appWorkshop PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appWorkshop
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appWorkshop
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appWorkshop
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
