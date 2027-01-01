import QtQuick
import QtQuick.Controls
import "ui"
import "ui/navigation"
import "pages"

Window {
    width: 800
    height: 600
    visible: true

    StackView {
        id: stack
        anchors.fill: parent
        initialItem: homePage
    }

    // UI Library text + Button
    Component {
        id: homePage

        Item {
            ScrollView {
                id: scrollView
                anchors.fill: parent // stackview
                anchors.centerIn: parent
                topPadding: 24  // 위쪽 여백 / Top margin
                clip: true

                Column {
                    width: scrollView.availableWidth
                    spacing: 16

                    Text {
                        width: parent.width
                        text: "📋 QT UI Libaray"
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignHCenter
                    }

                    // -- UI --

                    Text {
                        width: parent.width
                        text: "Common UI Components"
                        font.pixelSize: 12
                        horizontalAlignment: Text.AlignHCenter
                    }
                    // Dropdown Menu
                    ButtonUI {
                        id:btnDropDown
                        width: 230
                        x: (parent.width - width) / 2
                        text: "Dropdown menu"
                        onClicked: stack.push(dropdownPage)
                    }

                    // CheckBox
                    ButtonUI {
                        id:btnCheckbox
                        width:230
                        x: (parent.width - width) / 2
                        text: "Checkbox"
                        onClicked: stack.push(checkboxPage)

                    }

                    // Radio Button
                    ButtonUI {
                        id:btnRadio
                        width:230
                        x: (parent.width - width) / 2
                        text: "Radio Button"
                        onClicked: stack.push(radioPage)

                    }

                    // Dialog Button
                    ButtonUI {
                        id:btnDialog
                        width:230
                        x: (parent.width - width) / 2
                        text: "Dialog Button"
                        onClicked: stack.push(dialogPage)

                    }

                    // Progressbar Button
                    ButtonUI {
                        id:btnProgressbar
                        width:230
                        x: (parent.width - width) / 2
                        text: "Progressbar Button"
                        onClicked: stack.push(progressbarPage)

                    }

                    // Progressbar Button
                    ButtonUI {
                        id:btnImageSlider
                        width:230
                        x: (parent.width - width) / 2
                        text: "Image Slider Button"
                        onClicked: stack.push(imagesliderPage)

                    }

                    Text {
                        width: parent.width
                        text: "-- Navigation --"
                        font.pixelSize: 12
                        horizontalAlignment: Text.AlignHCenter
                    }

                    // DoubleHeaderNav Menu Button
                    ButtonUI {
                        id:btnDoutbleHeaderNavMenu
                        width:230
                        x: (parent.width - width) / 2
                        text: "DoubleHeaderNav Menu"
                        onClicked: stack.push(doubleheadernavPage)

                    }

                    // 텍스트와 onCliick이벤트가 지정되지 않은 경우 설정된 기본 값 적용
                    // Apply default values ​​if text and onClick event are not specified
                    ButtonUI {
                        id:btnEmpty
                        width: 230
                        x: (parent.width - width) / 2
                    }
                }
            }

        }
    }

    // DropdownPage.qml - Pages
    Component {
        id: dropdownPage

        DropdownPage {
            onBackRequested: stack.pop()
        }
    }

    // CheckBoxPage.qml - Pages
    Component {
        id: checkboxPage

        CheckBoxPage {
            onBackRequested: stack.pop()
        }
    }

    // RadioPage.qml - Pages
    Component {
        id: radioPage

        RadioPage {
            onBackRequested: stack.pop()
        }
    }

    // DialogPage.qml - Pages
    Component {
        id: dialogPage

        DialogPage {
            onBackRequested: stack.pop()
        }
    }

    // ProgressbarPage.qml - Pages
    Component {
        id: progressbarPage

        ProgressbarPage {
            onBackRequested: stack.pop()
        }
    }

    // ImageSliderPage.qml - Pages
    Component {
        id: imagesliderPage

        ImageSliderPage {
            onBackRequested: stack.pop()
        }
    }

    // DoubleHeaderNavPage.qml - Pages
    Component {
        id: doubleheadernavPage

        DoubleHeaderNavPage {
            onBackRequested: stack.pop()
        }
    }

}


// 기존 코드
// import QtQuick
// import "ui"

// Window {
//     width: 640
//     height: 480
//     visible: true
//     color: "#ffffff"

//     // 배경 클릭 시 열려 있는 모든 드롭다운 닫기
//     // Close all open dropdowns when the background is clicked
//     MouseArea {
//         anchors.fill: parent
//         onClicked: {
//             characters.open = false
//             weapons.open = false
//         }
//     }

//     Row {
//         anchors.horizontalCenter: parent.horizontalCenter
//         y: 100
//         spacing: 20

//         // 첫 번째 드롭다운: 캐릭터 선택
//         // First dropdown: Character selection
//         DropdownMenu {
//             id:characters
//             width: 200
//             options: [
//                 { value: "9s", label: "9S" },
//                 { value: "2b", label: "2B" },
//                 { value: "4b", label: "4B" }
//             ]
//             onSelected: (option) => {
//                 console.log("캐릭터 선택/select character:", option.value, option.label)
//             }
//         }

//         // 두 번째 드롭다운: 무기 선택 (초기 선택값 1번 인덱스로 지정)
//         DropdownMenu {
//             id: weapons
//             width: 200
//             currentIndex: 1
//             options: [
//                 { value: "sword", label: "Sword" },
//                 { value: "lance", label: "Lance" },
//                 { value: "bracer", label: "Bracer" }
//             ]
//             onSelected: (option) => {
//                 console.log("무기 선택/select weapon:", option.value, option.label)
//             }
//         }
//         ButtonUI {
//             width: 230
//             height: 52
//         }

//     }

// }
