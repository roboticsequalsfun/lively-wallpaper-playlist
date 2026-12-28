import QtQuick
import QtQuick.Layouts

Item {
    // Legend: s = small square, p = pill, t = tower, l = large square
    property string size: "s"

    width:
        switch (size) {
        case "s":
            return 167
        case "p":
            return 346
        case "t":
            return 167
        case "l":
            return 346
        }

    height:
        if (size === "s" || size === "p") {
            return 129
        }
        else {
            return 270
        }

    Rectangle {
        anchors.fill: parent
        radius: 8
        color: "orange"
    }
}
