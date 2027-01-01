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

    // 이미지 경로 데이터 / Image path data
    property var mySlideData: [
        { src: 'https://picsum.photos/seed/slide1/1200/675', alt: '첫 번째 풍경/First Scene' },
        { src: 'https://picsum.photos/seed/slide2/1200/675', alt: '두 번째 풍경/Second Scene' },
        { src: 'https://picsum.photos/seed/slide3/1200/675', alt: '세 번째 풍경/Third Scene' },
        { src: 'https://picsum.photos/seed/slide4/1200/675', alt: '네 번째 풍경/Fourth Scene' },
        { src: 'https://picsum.photos/seed/slide5/1200/675', alt: '다섯 번째 풍경/Fifth Scene' },
        { src: 'https://picsum.photos/seed/slide6/1200/675', alt: '여섯 번째 풍경/Sixth Scene' }
    ]

    // Container
    Rectangle {
        id: card
        anchors.centerIn: parent
        width: parent.width * 0.8
        height: parent.height * 0.8
        color: "white"
        radius: 20

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30
            spacing: 30 // 요소들 사이의 간격 / Spacing between elements

            Text {
                text: "이미지 슬라이더 / Image Slider"
                font.bold: true
                font.pointSize: 18
                color: "#1f2937"
                Layout.bottomMargin: 10 // 텍스트 아래 여백 / Space below the text
            }

            // 외부 이미지 경로 지정하지 않는 경우 / When no external image path is specified
            // ImageSlider { }

            // 외부 이미지 경로 사용 / Use external image paths
            ImageSlider {
                slideData: mySlideData
                //width: 400
                //height: 300
            }

        }
    }

}
