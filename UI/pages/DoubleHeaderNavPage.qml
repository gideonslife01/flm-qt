import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../ui/navigation"

Item {
    id: root

    signal backRequested()

    // 우측하단에 배치 / Placed in the bottom right corner
    // Button {
    //     z: 2
    //     anchors.right: parent.right
    //     anchors.bottom: parent.bottom
    //     anchors.margins: 16
    //     text: "뒤로/Back"
    //     onClicked: root.backRequested()
    // }

    //  좌측 상단에 배치(메뉴와 겹침) / Placed in the top-left corner (overlapping with the menu)
    // Button {
    //     z: 1
    //     anchors.left: parent.left
    //     anchors.top: parent.top
    //     anchors.margins: 16
    //     text: "뒤로/Back"
    //     onClicked: root.backRequested()
    // }

    // 라우트(path)에 맞춰 StackView 페이지를 교체하는 함수
    // A function that swaps StackView pages based on the route (path)
    function navigateTo(route) {
        switch (route) {
            case "notice":
                innerStack.replace(innerNoticePage)
                break
            case "lang":
                innerStack.replace(innerLanguagePage)
                break
            case "login":
                innerStack.replace(innerLoginPage)
                break
            case "game":
                innerStack.replace(innerGamePage)
                break
            case "music":
                innerStack.replace(innerMusicPage)
                break
            case "profile":
                innerStack.replace(innerProfilePage)
                break
            case "help":
                innerStack.replace(innerHelpPage)
                break
            default:
                innerStack.replace(innerHomePage)
                break
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Button {
            Layout.alignment: Qt.AlignLeft // 좌측 정렬 / Left-aligned
            Layout.margins: 12             // 버튼 주변 여백 / Margin around the button
            text: "뒤로/Back"
            onClicked: root.backRequested()
        }

        // 더블헤더 네비게이션 메뉴 / Doubleheader Navigation Menu
        DoubleHeaderNav {
            id: header

            // 모바일 드롭다운 메뉴가 아래 StackView를 덮을 수 있도록 설정
            // Configure the mobile drop-down menu so that it can overlay the StackView below
            z: 1
            Layout.fillWidth: true
            Layout.preferredHeight: implicitHeight // 104px 고정 / Fixed at 104px

            // 메뉴 클릭으로 currentRoute가 바뀔 때마다 자동 호출
            // property string currentRoute 를 정의하면 onCurrentRouteChanged 핸들러가 자동 생성됨

            // Automatically called whenever currentRoute changes due to a menu click
            // Defining the property string currentRoute automatically generates an onCurrentRouteChanged handler.

            // 다른 블럭에서도 사용하려면 시그널 사용해야함.
            // You must use signals if you want to use this in other blocks as well.

            onCurrentRouteChanged: {
                // 시그널이 없어도 currentRoute는 속성블럭 안이라서 작동함.
                // Even without a signal, `currentRoute` works because it is inside a property block.

                // root.navigateTo(currentRoute)

                // 시그널 정보를 받는 경우
                // When receiving signal information
                root.navigateTo(header.currentRoute)
            }
        }

        // 스택뷰로 페이지 전환 영역
        // Page transition area using a stack view
        Item {

            // anchors.fill: parent 대신 아래 두 속성을 사용해야 헤더 아래 영역만 차지합니다.
            // Instead of `anchors.fill: parent`, you should use the two properties below so that it only occupies the area beneath the header.
            Layout.fillWidth: true
            Layout.fillHeight: true

            StackView {
                id: innerStack
                anchors.fill: parent
                initialItem: innerGamePage
            }
        }
    }

    // --- 내부 컨텐츠들 (내부 StackView에서만 이동) / Internal content (navigation limited to the internal StackView) --- //

    // - Top link pages - //
    Component {
        id: innerNoticePage
        Item {
            Text {
                text: "Notice Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerLanguagePage
        Item {
            Text {
                text: "Language Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerLoginPage
        Item {
            Text {
                text: "Login Page"
                anchors.centerIn: parent
            }
        }
    }


    // - Main Page - //
    Component {
        id: innerHomePage
        Item {
            // StackView의 initialItem은 자동으로 StackView 크기에 맞춰지므로 anchors.fill 생략 가능
            // Since the initialItem of a StackView automatically adjusts to the StackView's size, 'anchors.fill' can be omitted.
            Text {
                text: "Default Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerGamePage
        Item {
            Text {
                text: "Game Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerMusicPage
        Item {
            Text {
                text: "Music Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerProfilePage
        Item {
            Text {
                text: "Prifile Page"
                anchors.centerIn: parent
            }
        }
    }

    Component {
        id: innerHelpPage
        Item {
            Text {
                text: "Help Page"
                anchors.centerIn: parent
            }
        }
    }

}
