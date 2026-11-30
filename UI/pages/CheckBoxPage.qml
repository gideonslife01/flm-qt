import QtQuick
import QtQuick.Controls
import "../ui"

Item {
    id: root

    signal backRequested()

    Rectangle {
        anchors.fill: parent
        color: "#f9fafb"
    }

    Button {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: 16
        text: "뒤로/Back"
        onClicked: root.backRequested()
    }

    Rectangle {
        anchors.centerIn: parent
        width: Math.min(parent.width - 32, 384)
        height: content.implicitHeight + 48
        radius: 16
        color: "white"

        Column {
            id: content
            anchors.centerIn: parent
            width: parent.width - 48
            spacing: 24

            Text {
                width: parent.width
                text: "체크 박스 / Check Box"
                font.pixelSize: 20
                font.bold: true
                color: "#111827"
            }

            CheckBoxUI {
                lang: "kor"
            }

            CheckBoxUI {
                lang: "eng"
            }
        }
    }
}