import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic

Button {
    id: control

    property bool wasClicked: false

    text: wasClicked ? "클릭됨/Clicked 🎉" : "QT 시작하기/Start"
    hoverEnabled: true

    onClicked: {
        wasClicked = true
        resetTimer.restart()
    }

    contentItem: Text {
        text: control.text
        color: "white"
        font.pixelSize: 16
        font.bold: true
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        radius: 12
        color: control.hovered ? "#2563eb" : "#3b82f6"
    }

    scale: down ? 0.95 : 1.0

    Timer {
        id: resetTimer
        interval: 1500
        onTriggered: control.wasClicked = false
    }
}
