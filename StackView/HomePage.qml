import QtQuick
import QtQuick.Controls

Page {

    // 상단 헤더 (선택 사항) / Top Header (Optional)
    header: ToolBar {
        Label {
            text: "홈 화면 / Home Screen"
            anchors.centerIn: parent
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "Main Page(HomePage.qml)"
            font.pixelSize: 20
        }

        Button {
            text: "상세 페이지로 이동 / Go to the details page(Push)"
            onClicked: {

                // Next.js의 router.push()와 동일 + 데이터(props) 전달 가능
                // Equivalent to Next.js's router.push() + allows passing data (props)

                stackView.push("DetailPage.qml", {
                    "userName": "9S",
                    "itemId": 9
                })
            }
        }

        Button {
            text: "서브 페이지로 이동 / Go to server page(Push)"
            onClicked: {

                // Next.js의 router.push()와 동일 + 데이터(props) 전달 가능
                // Equivalent to Next.js's router.push() + allows passing data (props)

                stackView.push("SubPage.qml", {
                    "userName": "2B",
                    "itemId": 2
                })
            }
        }
    }
}
