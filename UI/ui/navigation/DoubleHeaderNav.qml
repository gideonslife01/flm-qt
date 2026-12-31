import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    // 헤더 컴포넌트이므로 기본 높이를 지정해 주는 것이 안전합니다.
    // Since this is a header component, it is safer to specify a default height.
    implicitHeight: 104 // Top(40) + Main(64)

    // 라우트,모바일 오픈 속성 기본값 설정
    // Set default values ​​for route and mobile-open properties
    property string currentRoute: "game"
    property bool mobileOpen: false

    // 시그널 / Signal
    signal routeChanged(string newRoute)

    // 메뉴 데이터 정의 / Menu Data Definition
    readonly property var topLinks: [
        { label: "Notice", path: "notice" },
        { label: "Language", path: "lang" },
        { label: "Login", path: "login" }
    ]

    readonly property var mainLinks: [
        { label: "Game", path: "game" },
        { label: "Music", path: "music" },
        { label: "Profile", path: "profile" },
        { label: "Help", path: "help" }
    ]

    // --- 전체 헤더 컨테이너 / Entire header container --- //
    Column {
        anchors.fill: parent
        spacing: 0

        // -- Top Menu -- //
        Rectangle {
            width: parent.width
            height: 40
            color: "#f9fafb"

            // 하단 테두리 (border-b) / Bottom border (border-b)
            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width
                height: 1
                color: "#f3f4f6" // 색을 교채 하면 잘 보임 / It’s easier to see if you change the color.
            }

            Row {
                anchors.right: parent.right
                anchors.rightMargin: 24
                anchors.verticalCenter: parent.verticalCenter
                spacing: 16

                Repeater {
                    model: root.topLinks
                    delegate: Button {
                        flat: true
                        padding: 0
                        background: null // 버튼 기본 배경 완전 제거 / Completely remove the default button background

                        contentItem: Text {
                            text: modelData.label
                            color: "#6b7280"
                            font.pixelSize: 11 // pointSize 대신 pixelSize / pixelSize instead of pointSize
                        }
                        onClicked: {
                            console.log(modelData.path)
                            root.currentRoute = modelData.path

                        }
                    }
                }
            }
        }

        // -- Main Menu -- //
        Rectangle {
            width: parent.width
            height: 64
            color: "white"

            // 하단 테두리 / Bottom border
            Rectangle {
                anchors.bottom: parent.bottom
                width: parent.width
                height: 1
                color: "#f3f4f6"
            }

            // Layout.fillWidth를 사용하기 위해 Row 대신 RowLayout 사용
            // Use RowLayout instead of Row to utilize Layout.fillWidth
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 24
                anchors.rightMargin: 24
                spacing: 24

                // 로고 / Logo
                Text {
                    text: "freelifemakers"
                    font.bold: true
                    font.pixelSize: 20
                    color: "#111827"
                }

                // PC Navigation (화면이 넓을 때만 표시하려면 visible: root.width >= 768 추가 할 것)
                Row {
                    spacing: 24
                    Repeater {
                        model: root.mainLinks
                        delegate: Button {
                            flat: true
                            padding: 0
                            background: null

                            contentItem: Text {
                                text: modelData.label
                                color: (root.currentRoute === modelData.path) ? "#000000" : "#4b5565"
                                font.bold: (root.currentRoute === modelData.path)
                                font.underline: (root.currentRoute === modelData.path)
                                font.pixelSize: 14
                            }
                            onClicked: root.currentRoute = modelData.path
                        }
                    }
                }

                // Spacer (남은 공간 모두 차지)
                // Spacer (occupies all remaining space)
                Item { Layout.fillWidth: true }

                // Mobile Toggle
                Button {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    flat: true
                    background: null
                    onClicked: root.mobileOpen = !root.mobileOpen
                    contentItem: Text {
                        text: root.mobileOpen ? "✕" : "☰"
                        font.pixelSize: 20
                        color: "#000000"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }

    //  --- Dropdown Overlay --- //

    // Column 밖으로 분리해야 anchors가 정상 작동합니다.
    // Anchors will only function correctly if separated from the Column.
    Rectangle {
        id: mobileOverlay

        // 헤더 바로 아래에 펼쳐지도록 설정 (전체 화면 덮으려면 parent.top)
        // Set to expand directly below the header (use parent.top to cover the entire screen)
        anchors.top: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right

        // 오버레이 높이 지정 (또는 parent.height 지정)
        // Specify the overlay height (or specify parent.height)
        height: 200

        opacity: root.mobileOpen ? 1.0 : 0.0
        visible: opacity > 0
        color: "white"

        // 상단 테두리 / Top border
        Rectangle {
            anchors.top: parent.top
            width: parent.width
            height: 1
            color: "#f3f4f6"
        }

        // 부드러운 페이드 효과 / Smooth fade effect
        Behavior on opacity {
            NumberAnimation { duration: 200 }
        }

        Column {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 12

            Rectangle {
                width: parent.width
                height: 30
                color: "#ecfdf5"
                radius: 4
                Text {
                    text: "Menu"
                    anchors.centerIn: parent
                    color: "#059669"
                    font.pixelSize: 12
                }
            }


            Column {
                width: parent.width
                spacing: 8
                Repeater {
                    model: root.mainLinks
                    delegate: Button {
                        flat: true
                        padding: 4
                        background: null
                        contentItem: Text {
                            text: modelData.label
                            font.pixelSize: 15
                            color: "#111827"
                        }
                        onClicked: {
                            root.currentRoute = modelData.path
                            root.mobileOpen = false
                        }
                    }
                }
            }
        }
    }
}
