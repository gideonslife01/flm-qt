import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    // 1. 데이터 정의 / Data Definition
    property var slideData: [
        { src: 'https://picsum.photos/seed/slide1/1200/675', alt: '첫 번째 풍경/First Scene' },
        // { src: 'https://picsum.photos/seed/slide2/1200/675', alt: '두 번째 풍경/Second Scene' },
        // { src: 'https://picsum.photos/seed/slide3/1200/675', alt: '세 번째 풍경/Third Scene' },
        // { src: 'https://picsum.photos/seed/slide4/1200/675', alt: '네 번째 풍경/Fourth Scene' },
        // { src: 'https://picsum.photos/seed/slide5/1200/675', alt: '다섯 번째 풍경/Fifth Scene' },
        // { src: 'https://picsum.photos/seed/slide6/1200/675', alt: '여섯 번째 풍경/Sixth Scene' },
    ]

    // 현재 인덱스 상태 / Current index status
    property int current: 0

    // 전환 로직 / Conversion logic
    function goTo(index) {
        let total = slideData.length;
        root.current = (index + total) % total;
    }

    // 전체 컨테이너 크기 (부모가 없을 경우를 대비해 기본값 지정)
    // Total container size (default value provided in case there is no parent)
    width: parent ? parent.width : 800
    height: parent ? parent.height : 500

    Column {
        id: mainColumn
        anchors.fill: parent
        spacing: 12

        // --- 이미지 뷰 영역 ---
        // --- Image View Area ---
        Rectangle {
            id: imageContainer
            width: parent.width

            // 전체 높이에서 인디케이터 높이(20)와 간격(12)을 뺀 나머지 공간 차지
            // Occupies the remaining space after subtracting the indicator height (20) and the spacing (12) from the total height
            height: parent.height - indicatorRow.height - mainColumn.spacing
            color: "#f3f4f6"
            radius: 16
            clip: true

            Image {
                id: mainImage
                anchors.fill: parent
                source: slideData[root.current].src
                fillMode: Image.PreserveAspectCrop
            }

            // 왼쪽 화살표 버튼 / Left arrow button
            Rectangle {
                //x: 16
                anchors.left: parent.left
                anchors.leftMargin: 16
                anchors.verticalCenter: parent.verticalCenter
                width: 40
                height: 40
                radius: 20
                color: "#80000000" // 50% 투명도 검은색 (ARGB 형식)

                Text {
                    text: "<"
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.goTo(root.current - 1)
                }
            }

            // 오른쪽 화살표 버튼 / Right arrow button
            Rectangle {
                anchors.right: parent.right
                anchors.rightMargin: 16
                anchors.verticalCenter: parent.verticalCenter
                width: 40
                height: 40
                radius: 20
                color: "#80000000"

                Text {
                    text: ">"
                    color: "white"
                    font.pixelSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.goTo(root.current + 1)
                }
            }
        }

        // --- 인디케이터 (하단 점들) ---
        // --- Indicators (dots at the bottom) ---
        Row {
            id: indicatorRow
            spacing: 8
            anchors.horizontalCenter: parent.horizontalCenter
            height: 20

            Repeater {
                model: root.slideData
                delegate: Rectangle {
                    width: 8
                    height: 8
                    radius: 4
                    anchors.verticalCenter: parent.verticalCenter
                    color: index === root.current ? "#111827" : "#d1d5db"

                    MouseArea {
                        anchors.fill: parent

                        // 클릭하기 쉽도록 터치 영역을 조금 넓게 잡음
                        // Make the touch area slightly wider to make it easier to click
                        anchors.margins: -4
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.goTo(index)
                    }
                }
            }
        }
    }
}
