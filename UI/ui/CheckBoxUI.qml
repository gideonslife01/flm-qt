import QtQuick
import QtQuick.Controls

Item {
    id: root

    property string lang: "kor"
    property var selectedValues: []

    readonly property var options: lang === "eng"
        ? [
            { value: "development", label: "Development" },
            { value: "game", label: "Game" },
            { value: "music", label: "Music" }
        ]
        : [
            { value: "development", label: "개발" },
            { value: "game", label: "게임" },
            { value: "music", label: "음악" }
        ]

    implicitWidth: content.implicitWidth
    implicitHeight: content.implicitHeight

    signal selectionChanged(var values)

    function toggleOption(value) {
        var next = selectedValues.slice()
        var index = next.indexOf(value)

        if (index >= 0)
            next.splice(index, 1)
        else
            next.push(value)

        selectedValues = next
        selectionChanged(next)
    }

    function selectedLabels() {
        var labels = []

        for (var i = 0; i < selectedValues.length; i++) {
            for (var j = 0; j < options.length; j++) {
                if (options[j].value === selectedValues[i]) {
                    labels.push(options[j].label)
                    break
                }
            }
        }

        return labels.join(", ")
    }

    Column {
        id: content
        spacing: 12

        Text {
            text: root.lang === "eng" ? "Interests" : "관심 분야"
            font.pixelSize: 14
            font.bold: true
            color: "#374151"
        }

        Repeater {
            model: root.options

            delegate: CheckBox {
                id: control
                required property var modelData

                // checkbox 우측 배치 코드 / Code for positioning a checkbox on the right
                // LayoutMirroring.enabled: true

                text: modelData.label
                checked: root.selectedValues.indexOf(modelData.value) >= 0
                spacing: 12

                onToggled: root.toggleOption(modelData.value)


                indicator: Rectangle {
                    implicitWidth: 16
                    implicitHeight: 16

                    x: control.mirrored ? control.width - width : 0
                    y: control.height / 2 - height / 2
                    radius: 3
                    color: control.checked ? "#2563eb" : "white"
                    border.color: control.checked ? "#2563eb" : "#9ca3af"

                    Text {
                        anchors.centerIn: parent
                        text: "✓"
                        color: "white"
                        font.pixelSize: 12
                        font.bold: true
                        visible: control.checked
                    }
                }

                contentItem: Text {
                    text: control.text
                    leftPadding: control.indicator.width + control.spacing
                    font.pixelSize: 14
                    color: "#374151"
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }

        Text {
            text: (root.lang === "eng" ? "Selected items: " : "선택 항목: ")
                  + (root.selectedValues.length
                     ? root.selectedLabels()
                     : (root.lang === "eng" ? "None" : "없음"))
            font.pixelSize: 12
            color: "#9ca3af"
            wrapMode: Text.Wrap
        }
    }
}
