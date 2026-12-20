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

    // ----

    property int progress: 0
    property bool isLoading: true

    // 로직 (React의 useEffect + setInterval)
    // Logic (React's useEffect + setInterval)
    Timer {
        id: progressTimer
        interval: 100
        running: true
        repeat: true
        onTriggered: {
            if (root.progress < 100) {
                root.progress += 1;
                console.log(root.progress);

                if (root.progress >= 100) {
                    root.progress = 100;
                    root.isLoading = false;
                    // 완료 후 타이머 정지 / Stop timer upon completion
                    progressTimer.stop();
                }
            }
        }
    }

    // Reset Timer
    function resetTimer(){
        root.progress = 0;
        root.isLoading = true;
        progressTimer.start();
        console.log("progressTimer Reset");
    }

    // Container
    Rectangle {
        id: card
        anchors.centerIn: parent
        width: parent.width * 0.8
        height: parent.height * 0.8
        color: "white"
        radius: 20

        // Column 대신 ColumnLayout을 사용
        // Use ColumnLayout instead of Column
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30
            spacing: 30 // 요소들 사이의 간격 / Spacing between elements


            // 로딩 여부에 따라 텍스트 변경 / Change text based on loading status
            Text {
                text: root.isLoading ? "로딩 중/Loading(Progress Bar)..." : "데이터 로드 완료!/Data loading complete!"
                font.bold: true
                font.pointSize: 18
                color: "#1f2937"
                Layout.bottomMargin: 10
            }

            Text {
                text: "프로그래스바 / Progress Bar"
                font.bold: true
                font.pointSize: 18
                color: "#1f2937"
                Layout.bottomMargin: 10 // 텍스트 아래 여백 / Space below the text
            }

            // 기본값 사용 / Use default values
            ProgressBarUI {
                width: 300
                progress: root.progress
            }

            // 커스텀 스타일 적용 / Apply custom styles
            ProgressBarUI {
                width: 300
                progress: root.progress
                fillColor: "#10b981" // 초록색으로 변경 / Change to green
                showPercentage: true
            }

            // 데이터 리셋 / Data Reset
            ButtonUI {
                id:btnReseet
                width: 230
                x: (parent.width - width) / 2
                text: "리셋버튼 / Reset Button"
                onClicked: resetTimer()
            }
        }
    }
}