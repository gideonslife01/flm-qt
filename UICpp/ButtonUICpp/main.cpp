#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>      // add
#include "cpp/backend.h"     // add

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    // -- QML에 객체등록 / Registering objects in QML -- //
    // backend 인스턴스 생성 / create a backend instance
    static backend backendManager;


    // QML 전역 컨텍스트에 등록 / Registering in the QML global context
    // Register in the QML global context
    engine.rootContext()->setContextProperty("backend", &backendManager);

    // 이렇게 사용해도 됩니다. / You can use it this way.
    //backend* backendManager = new backend();
    //engine.rootContext()->setContextProperty("backend", backendManager);

    engine.loadFromModule("ButtonUICpp", "Main");

    return QGuiApplication::exec();
}
