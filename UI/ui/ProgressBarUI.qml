import QtQuick

Item {
    id: root

    // 프로퍼티 정의 ('height' 대신 'barHeight' 사용)
    // Property definition (using 'barHeight' instead of 'height')
    property real progress: 0              // 0 ~ 100
    property real barHeight: 16            // Tailwind h-4 와 동일함 / Equivalent to Tailwind's h-4
    property color trackColor: "#f3f4f6"   // gray-100
    property color fillColor: "#2563eb"    // blue-600
    property bool showPercentage: true     // 데이터 진행률 텍스트 표시 여부 / Whether to display data progress text
    property bool isLoading: true          // 로딩중인지... / is it loading...

    // 최소값은 0,최대값은 100으로 설정 / Set the minimum value to 0 and the maximum value to 100.
    readonly property real clampedProgress: Math.min(Math.max(progress, 0), 100)

    // ColumnLayout 등 레이아웃 안에서 크기를 자동 인식하도록 implicit 크기 지정
    // Specify implicit sizes so that components can be automatically sized within layouts like ColumnLayout
    implicitWidth: 300
    implicitHeight: showPercentage ? (barHeight + 24) : barHeight


    // --- 1. 전체 트랙 컨테이너 / Overall track container --- //
    Rectangle {
        id: track
        width: parent.width
        height: root.barHeight
        radius: root.barHeight / 2
        color: root.trackColor
        border.color: "#e5e7eb"
        border.width: 1

        // 내부 fill 바가 둥근 모서리 밖으로 삐져나오지 않게 자름
        // Trim so that the inner fill bar does not extend beyond the rounded corners
        clip: true

        // 내부 채우기 영역 / Internal fill area
        Rectangle {
            id: fill

            // anchors.fill 대신 왼쪽/위/아래만 고정해야 width가 정상 작동함
            // Instead of using anchors.fill, you must anchor only the left, top, and bottom sides for the width to function correctly.
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom

            width: (root.clampedProgress / 100) * parent.width
            radius: parent.radius
            color: root.fillColor
            visible: root.clampedProgress > 0

            Behavior on width {
                NumberAnimation {
                    duration: 500
                    easing.type: Easing.OutQuint
                }
            }
        }
    }

    // --- 2. 수치 표시 (옵션) / Numerical display (optional) --- //
    Row {
        anchors.top: track.bottom
        anchors.topMargin: 6
        anchors.left: parent.left
        spacing: 8
        visible: root.showPercentage

        Text {
            text: "Progress"
            color: "#6b7280"
            font.pointSize: 9
            font.weight: Font.Medium
        }
        Text {
            text: Math.round(root.clampedProgress) + "%"
            color: "#374151"
            font.pointSize: 9
            font.weight: Font.Bold
        }
    }
}
