import QtQuick
import QtQuick.Controls
import QtQuick.Layouts // for ColumnLayout
import "../ui"

Item {
    id: root

    signal backRequested()

    Button {
        z: 1
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.margins: 16
        text: "뒤로/Back"
        onClicked: root.backRequested()
    }

    // Container
    Rectangle {
        id: card
        anchors.centerIn: parent
        width: parent.width * 0.8
        height: parent.height * 0.8
        color: "white"
        radius: 20

        // Column 대신 ColumnLayout을 사용
        // Use ColumnLayout instead of Column
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30
            spacing: 30 // 요소들 사이의 간격 / Spacing between elements

            Text {
                text: "라디오 버튼 / Radio Button"
                font.bold: true
                font.pointSize: 18
                color: "#1f2937"
                Layout.bottomMargin: 10 // 텍스트 아래 여백 / Space below the text
            }

            Radio {
                lang: "kor"

                // 만약 높이가 부족하다면 Layout.fillWidth: true 등을 사용할 수 있음.
                // If the height is insufficient, you can use properties such as Layout.fillWidth: true.
                Layout.fillWidth: true
            }

            Radio {
                lang: "eng"
                Layout.fillWidth: true
            }
        }
    }
}
