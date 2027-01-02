#include "cpp/backend.h"
#include <QDebug>


backend::backend(QObject *parent) : QObject(parent), m_message("Initial State")
{
}

QString backend::message() const {
    return m_message;
}

void backend::processAndNotify(const QString &input) {

    // -- 여기에 실제 C++ 로직을 넣습니다.-- //
    // -- Insert the actual C++ logic here. -- //

    // 터미널에 메세지 출력 / Output a message to the terminal
    qDebug() << "C++ Logic Executed!";

    // 버튼 클릭되면 값이 바뀜 / The value changes when the button is clicked.
    if (!input.isEmpty()) {

        m_message = "Click: " + input;
    } else {
        m_message = "No input received";
    }
    // m_message = "cpp message";

    // QML에 값이 바뀌었다고 알림 / Notifying QML that a value has changed
    emit messageChanged();
}

// 지금은 사용안함 processAndNotify와 동일한 기능
// No longer in use; functionally identical to processAndNotify
void backend::updateMessage(const QString &input) {
    m_message = input;
    emit messageChanged();
}