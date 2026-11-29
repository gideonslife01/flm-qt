import QtQuick
import QtQuick.Controls

Page {

    // 이전 페이지에서 넘겨받을 속성(Props) 정의
    // Define the properties (props) to be passed from the previous page

    property string userName: "Guest"
    property int itemId: 0

    header: ToolBar {
        Row {
            anchors.verticalCenter: parent.verticalCenter
            ToolButton {
                text: "← 뒤로/Back"
                onClicked: stackView.pop() // 이전 화면으로 복귀 / Back to the previous screen
            }
            Label {
                text: "상세 화면/Detail Screeen(page)"
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 15

        Text {
            text: "DetailPage.qml"
            font.pixelSize: 18
        }

        Text {
            text: "사용자 이름 / User name: " + userName
            font.pixelSize: 18
        }

        Text {
            text: "아이템 번호 / Item number: " + itemId
            font.pixelSize: 18
        }

        Button {
            text: "홈으로 돌아가기 / Back to the home(Pop)"
            onClicked: stackView.pop()
        }
    }
}
