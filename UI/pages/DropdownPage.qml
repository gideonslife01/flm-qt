import QtQuick
import QtQuick.Controls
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

    MouseArea {
        z: 0
        anchors.fill: parent
        onClicked: {
            characters.open = false
            weapons.open = false
        }
    }

    Row {
        z: 1
        anchors.horizontalCenter: parent.horizontalCenter
        y: 100
        spacing: 20

        DropdownMenu {
            id: characters
            width: 200
            options: [
                { value: "9s", label: "9S" },
                { value: "2b", label: "2B" },
                { value: "4b", label: "4B" }
            ]
            onSelected: (option) =>
                console.log("캐릭터 선택/select character:", option.value, option.label)
        }

        DropdownMenu {
            id: weapons
            width: 200
            currentIndex: 1
            options: [
                { value: "sword", label: "Sword" },
                { value: "lance", label: "Lance" },
                { value: "bracer", label: "Bracer" }
            ]
            onSelected: (option) =>
                console.log("무기 선택/select weapon:", option.value, option.label)
        }
    }
}