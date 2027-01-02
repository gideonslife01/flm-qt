import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.VirtualKeyboard
import "ui" // ✅ 추가된 코드 / Added code

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("ButtonUI(FLM) + Cpp")

    property bool lightMode: Application.styleHints.colorScheme === Qt.Light
    property color reallyDark: "#1f1f1f"
    property color dark: "#262626"
    property color reallyLight: "#e7e7e7"
    property color light: "#e0e0e0"

    // ✅ 메인 화면 UI (InputPanel 밖으로 분리) - 추가된 코드
    // Main screen UI (separated from InputPanel) - Added code
    Rectangle {
        anchors.fill: parent
        //color: "lightgray"
        color: light

        Column {
            // scrollView.availableWidth 수정
            // Modify scrollView.availableWidth
            width: parent.width
            anchors.centerIn: parent
            spacing: 16

            Text {
                width: parent.width
                text: "📋 (QT UI)ButtonUI + Cpp"
                font.pixelSize: 18
                horizontalAlignment: Text.AlignHCenter
            }

            ButtonUI {
                id: btnCpp
                width: 230
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Cpp Button"
                onClicked: {

                    // 버튼을 클릭했을 때 myTextField(txt1)의 text를 변경
                    // Change the text of myTextField(txt1) when the button is clicked
                    txt1.text = "Click:txt1 Message"
                    console.log("QML-Button was clicked, text updated!")

                    // 버튼을 클릭했을 때 myTextField(txt2)의 text를 변경
                    // Change the text of myTextField(txt2) when the button is clicked

                    if (typeof backend !== "undefined" && backend.processAndNotify) {
                        backend.processAndNotify("txt2 Cpp Message");
                    } else {
                        console.log("Warning: backend object or function not found.");
                    }
                }
            }

            TextField {
                id:txt1
                anchors.centerIn: btnCpp.bottom // 버튼 아래에 배치 / Placed below the button
                anchors.horizontalCenter: parent.horizontalCenter // 가운데 정렬 / Center alignment

            }
            TextField {
                id:txt2
                text: backend.message
                anchors.centerIn: txt1.bottom // txt1 텍스트필드 아래에 배치 / Placed below the txt1 text field
                anchors.horizontalCenter: parent.horizontalCenter // 가운데 정렬 / Center alignment

            }
        }
    }

    // ✅ 기존 코드 - 가상 키보드 패널 (최상단 z: 99 유지)
    // Existing code - Virtual keyboard panel (maintained at the very top, z: 99)

    InputPanel {
        id: inputPanel
        z: 99
        y: window.height
        width: window.width
        active: Qt.inputMethod.visible // 입력창 포커스 시에만 활성화 / Activated only when the input field is in focus

        states: State {
            name: "visible"
            when: inputPanel.active
            PropertyChanges {
                target: inputPanel
                y: window.height - inputPanel.height
            }
        }

        transitions: Transition {
            from: ""
            to: "visible"
            reversible: true
            NumberAnimation {
                properties: "y"
                duration: 250
                easing.type: Easing.InOutQuad
            }
        }
    }
}
