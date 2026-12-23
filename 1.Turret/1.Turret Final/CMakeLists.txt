cmake_minimum_required(VERSION 3.16)

project(DemeshBasic VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Quick3D)
qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appDemeshBasic
    src/main.cpp
)

qt_add_qml_module(appDemeshBasic
    URI DemeshBasic
    QML_FILES
        qml/Main.qml
        qml/OriginGizmo.qml
        qml/MainControl.qml
        qml/Buttonsc.qml
        qml/SentryCircle.qml
        qml/TurretConfig.qml
        qml/CircularDiagram.qml
        qml/LinearDiagram.qml
        qml/Turret3D.qml
        qml/TurretModel.qml

    SOURCES
        src/apptheme.cpp
        src/apptheme.h
    RESOURCES
        #images
        design/eqlGRID.png
        design/GraphicsData.png
        #images svg
        design/logoBattery.svg
        design/logoPosition.svg
        design/logoSteam.svg
        design/logoWifi.svg
        #fonts
        design/IBM_Plex_Mono/IBMPlexMono-Light.ttf
        design/IBM_Plex_Mono/IBMPlexMono-Bold.ttf
        design/IBM_Plex_Sans/static/IBMPlexSans-ExtraLight.ttf
        #3D stuff
        qml/meshes/base_01___Default_0_mesh.mesh
        qml/shaders/gizmaterial.frag
        qml/shaders/gizmaterial2.frag
        qml/shaders/gizmaterial2.vert
        qml/shaders/effect.frag
        #videos gifs
        design/recording1.gif
        design/recording2.gif
    RESOURCE_PREFIX "/"
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appDemeshBasic PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appDemeshBasic
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appDemeshBasic
    PRIVATE Qt6::Quick Qt6::Quick3D
)

install(TARGETS appDemeshBasic
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
