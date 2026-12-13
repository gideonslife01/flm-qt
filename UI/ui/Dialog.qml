import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root
    // 트리거 버튼 크기에 맞게 root 크기 설정
    // Set the root size to match the trigger button size
    implicitWidth: deleteButton.implicitWidth
    implicitHeight: deleteButton.implicitHeight

    signal confirmed()

    // --- Trigger Button ---
    Button {
        id: deleteButton
        text: "삭제하기 / Delete"

        // 다이얼로그 창 오픈 / Open dialog window
        onClicked: dialogPopup.open()

        contentItem: Text {
            text: deleteButton.text
            color: "white"
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle {
            implicitWidth: 140
            implicitHeight: 40
            color: deleteButton.down ? "#991b1b" : "#dc2626"
            radius: 8
        }
    }

    // --- Dialog Component ---
    Popup {
        id: dialogPopup
        // 화면(Overlay) 정중앙에 배치 및 고정 크기 지정
        // Positioned at the exact center of the overlay, with a fixed size specified
        parent: Overlay.overlay
        anchors.centerIn: parent
        width: 420
        padding: 30

        modal: true
        focus: true

        // 배경 클릭 및 ESC 키로 닫기 허용
        // Allow closing by clicking the background or pressing the ESC key
        closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

        background: Rectangle {
            color: "white"
            radius: 20
        }

        contentItem: ColumnLayout {
            spacing: 20

            Text {
                text: "삭제 확인 / Delete Confirmation"
                font.bold: true
                font.pointSize: 16
                color: "#111827"
                Layout.fillWidth: true
            }

            Text {
                text: "정말 삭제할까요? 삭제한 항목은 복구할 수 없습니다.\nAre you sure you want to delete this? Deleted items cannot be recovered."
                color: "#4b5563"
                font.pointSize: 11
                Layout.fillWidth: true
                wrapMode: Text.WordWrap // 자동 줄바꿈 추가 / Add automatic line breaks
            }

            RowLayout {
                spacing: 12
                Layout.fillWidth: true
                Layout.topMargin: 10

                Item { Layout.fillWidth: true } // 우측 정렬용 여백 / Margin for right alignment

                // Cancel Button
                Button {
                    id: cancelBtn
                    text: "취소 / Cancel"
                    onClicked: dialogPopup.close()
                    contentItem: Text {
                        text: cancelBtn.text
                        color: "#111827"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        implicitWidth: 100
                        implicitHeight: 40
                        color: cancelBtn.down ? "#f3f4f6" : "transparent"
                        border.color: "#d1d5db"
                        radius: 8
                    }
                }

                // Confirm Button
                Button {
                    id: confirmBtn
                    text: "삭제 / Delete"
                    onClicked: {
                        root.confirmed()
                        dialogPopup.close()
                    }
                    contentItem: Text {
                        text: confirmBtn.text
                        color: "white"
                        font.bold: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        implicitWidth: 100
                        implicitHeight: 40
                        color: confirmBtn.down ? "#1d4ed8" : "#2563eb"
                        radius: 8
                    }
                }
            }
        }
    }
}
