import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

Item {
    // Legend: 0 = Small (1 X 1), 1 = Pill (1 X 2), 2 = Tower (2 X 1), 3 = Large Square (2 X 2), 4 = Hero (3 X 2)
    property int size: 0
    property var units: defineSize()

    function defineSize() {
        switch (size) {
            case 0:
                return [1, 1]
            case 1:
                return [1, 2]
            case 2:
                return [2, 1]
            case 3:
                return [2, 2]
            case 4:
                return [3, 2]
            default:
                return [1, 1]
        }
    }

    height: (129*units[0] + 12*(units[0] - 1))
    width: (167*units[1] + 12*(units[1] - 1))
    Layout.rowSpan: units[0]
    Layout.columnSpan: units[1]

    RectangularShadow {
        anchors.fill: card
        offset.x: 5
        offset.y: 6
        radius: card.radius
        spread: 0
        blur: 10
        color: "#40000000"
    }

    Rectangle {
        id: card
        anchors.fill: parent
        radius: 10
        color: "#FFFFFF"
        border.width: 1
        border.color: "#E2E8F0"
    }
}
