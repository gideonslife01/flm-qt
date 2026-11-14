import QtQuick

Item {
    id: root
    width: 200
    height: open ? (44 + 8 + options.length * 44) : 44
    z: open ? 100 : 1

    // 외부(Main.qml)에서 주입받을 속성 (기본값 빈 배열)
    // Property to be injected from the outside (Main.qml) (default value: empty array)
    property var options: []
    property string placeholder: "선택하세요/Select Item"
    property bool open: false
    property int currentIndex: 0

    // 외부에서 현재 선택된 객체에 쉽게 접근할 수 있도록 읽기 전용 속성 제공
    // Provide a read-only property to allow easy external access to the currently selected object
    readonly property var selectedOption: (options.length > 0 && currentIndex >= 0 && currentIndex < options.length)
                                          ? options[currentIndex]
                                          : null

    signal selected(var option)

    // 1. 상단 선택 버튼 / Top selection button
    Rectangle {
        id: triggerButton
        width: root.width
        height: 44
        color: triggerArea.containsMouse ? "#f3f4f6" : "#f9fafb"
        border.color: "#e5e7eb"
        border.width: 1
        radius: 12

        // 왼쪽 메뉴 텍스트 / Left menu text
        Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 16

            // 데이터가 있으면 선택된 라벨을, 없으면 placeholder 표시
            // Display the selected label if data exists; otherwise, show a placeholder
            text: root.selectedOption ? root.selectedOption.label : root.placeholder
            font.pixelSize: 14
            color: root.selectedOption ? "#111827" : "#9ca3af"
        }
        // 오른쪽 화살표 / Right arrow
        Text {
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            anchors.rightMargin: 16
            text: "▼"
            font.pixelSize: 10
            color: "#4b5563"
            rotation: root.open ? 180 : 0

            Behavior on rotation {
                NumberAnimation { duration: 150 }
            }
        }

        MouseArea {
            id: triggerArea
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                if (root.options.length > 0) {
                    root.open = !root.open
                }
            }
        }
    }

    // 2. 드롭다운 옵션 목록
    // List of dropdown options
    Rectangle {
        id: menuBox
        visible: root.open
        width: root.width
        height: root.options.length * 44
        anchors.top: triggerButton.bottom
        anchors.topMargin: 8
        color: "#ffffff"
        border.color: "#e5e7eb"
        border.width: 1
        radius: 12
        clip: true

        Column {
            anchors.fill: parent

            // Rectangle안에 데이터와 클릭영역 포함해서 반복 출력
            // Repeatedly render the data and the clickable area within the rectangle
            Repeater {
                model: root.options.length

                Rectangle {
                    width: menuBox.width
                    height: 44
                    color: itemArea.containsMouse ? "#f3f4f6" : "transparent"

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 16
                        text: root.options[index].label
                        font.pixelSize: 14
                        font.bold: index === root.currentIndex
                        color: "#111827"
                    }

                    MouseArea {
                        id: itemArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        // 메뉴 항목을 클릭할 때 / When clicking a menu item
                        onClicked: {
                            root.currentIndex = index
                            root.open = false
                            root.selected(root.options[index])
                        }
                    }
                }
            }
        }
    }
}
