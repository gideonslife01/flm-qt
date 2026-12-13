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


    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20 // 요소들 사이의 간격 / Spacing between elements


        ButtonUI {
            id:btnDelete
            width: 230
            x: (parent.width - width) / 2
            text: "삭제버튼테스트 / Delete Button Test"
            onClicked: console.log("상위에서 버튼을 눌렀을 때 / When a button is pressed at a higher level")
        }

        Dialog {
            id: myDialog
            anchors.centerIn: parent
            onConfirmed: {
                console.log("삭제 로직 실행 / Execute deletion logic!")
                // 여기에 실제 데이터 처리 로직 실행
                // Execute the actual data processing logic here
            }
        }
    }
}
