import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// Radio.qml
Column {
    id: root
    property string lang: "kor" // Default value: 'kor'
    property string selected: ""

    // Data definitions (Equivalent to optionskor, optionseng)
    readonly property var optionskor: [
        { value: "development", label: "개발" },
        { value: "game", label: "게임" },
        { value: "music", label: "음악" }
    ]
    readonly property var optionseng: [
        { value: "development", label: "Development" },
        { value: "game", label: "Game" },
        { value: "music", label: "Music" }
    ]

    // Logic to select list based on lang
    readonly property var options: root.lang === "eng" ? optionseng : optionskor

    spacing: 12
    width: parent.width

    // Legend (Title)
    Text {
        text: root.lang === "eng" ? "Interests" : "관심 분야"
        font.bold: true
        color: "#4b5563" // Tailwind gray-700
        font.pointSize: 12
        anchors.bottomMargin: -10
    }

    // List of Radio Buttons (Equivalent to options.map)
    Repeater {
        model: root.options
        delegate: Row {
            spacing: 12

            RadioButton {
                checked: root.selected === modelData.value
                onClicked: root.selected = modelData.value
                // Styling the radio button accent (optional)
                // To match "accent-blue-600", you might need a custom background
            }

            Text {
                text: modelData.label
                color: "#374151"
                font.pointSize: 12
            }
        }
    }

    // Footer Information
    Text {
        text: {
            let label = "";
            for (var i = 0; i < root.options.length; i++) {
                if (root.options[i].value === root.selected) {
                    label = root.options[i].label;
                }
            }
            let prefix = root.lang === "eng" ? "Selected item" : "선택 항목";
            let fallback = root.lang === "eng" ? "None" : "없음";
            return prefix + ": " + (label !== "" ? label : fallback);
        }
        color: "#9ca3af" // Tailwind gray-400
        font.pointSize: 10
    }
}
