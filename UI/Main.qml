import QtQuick
import "ui"

Window {
    width: 640
    height: 480
    visible: true
    color: "#ffffff"

    // 배경 클릭 시 열려 있는 모든 드롭다운 닫기
    // Close all open dropdowns when the background is clicked
    MouseArea {
        anchors.fill: parent
        onClicked: {
            characters.open = false
            weapons.open = false
        }
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        y: 100
        spacing: 20

        // 첫 번째 드롭다운: 캐릭터 선택
        // First dropdown: Character selection
        DropdownMenu {
            id:characters
            width: 200
            options: [
                { value: "9s", label: "9S" },
                { value: "2b", label: "2B" },
                { value: "4b", label: "4B" }
            ]
            onSelected: (option) => {
                console.log("캐릭터 선택/select character:", option.value, option.label)
            }
        }

        // 두 번째 드롭다운: 무기 선택 (초기 선택값 1번 인덱스로 지정)
        DropdownMenu {
            id: weapons
            width: 200
            currentIndex: 1
            options: [
                { value: "sword", label: "Sword" },
                { value: "lance", label: "Lance" },
                { value: "bracer", label: "Bracer" }
            ]
            onSelected: (option) => {
                console.log("무기 선택/select weapon:", option.value, option.label)
            }
        }
    }
}


