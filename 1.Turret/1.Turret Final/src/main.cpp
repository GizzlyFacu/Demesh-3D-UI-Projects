#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "src/apptheme.h"
int main(int argc, char *argv[])
{

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    AppTheme appTheme;
    qmlRegisterSingletonInstance<AppTheme>("com.demesh.themes", 1, 0, "Theme", &appTheme);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("DemeshBasic", "Main");

    return QCoreApplication::exec();
}
