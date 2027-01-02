#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QString>

// QML과 통신하려면 반드시 QObject를 상속받아야 합니다.
// To communicate with QML, you must inherit from QObject.
class backend :  public QObject
{
    Q_OBJECT

    // 이 부분이 반드시 있어야 QML에서 backend.message를 인식하고 변화를 감지합니다.
    // This part is essential for QML to recognize 'backend.message' and detect any changes to it.
    Q_PROPERTY(QString message READ message NOTIFY messageChanged)

public:
    explicit backend(QObject *parent = nullptr);
    QString message() const;

    // Q_INVOKABLE을 붙이면 QML에서 버튼 클릭 시 이 함수를 직접 호출할 수 있습니다.
    // Adding Q_INVOKABLE allows this function to be called directly from QML when a button is clicked.
    Q_INVOKABLE void processAndNotify(const QString &input);

// 지금은 사용안함 / // No longer in use
public slots:
    // 만약 Q_INVOKABLE 대신 Slot을 써도 QML에서 호출 가능합니다.
    // You can also use Slots instead of Q_INVOKABLE to make them callable from QML.
    void updateMessage(const QString &input);

signals:
    // 값이 변했을 때 QML에 알림을 보내는 신호입니다.
    // This is a signal that notifies QML when the value has changed.
    void messageChanged();

private:
    QString m_message;
};

#endif // BACKEND_H
