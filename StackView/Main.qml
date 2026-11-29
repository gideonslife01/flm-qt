import QtQuick
import QtQuick.Controls

ApplicationWindow {
    width: 800
    height: 600
    visible: true
    title: "QML StackView 화면 전환 예제 / Screen Transition Example"

    // 라우터 컴포넌트 / Route Component
    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: "HomePage.qml" // index page
    }
}
