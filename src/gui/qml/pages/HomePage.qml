import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../components"

GridLayout {
    id: grid
    anchors.fill: parent
    columns: 4
    rows: 4

    anchors.margins: 12
    columnSpacing: 12
    rowSpacing: 12

    Widget {
        size: "s"
        Layout.row: 0
        Layout.column: 3
        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
    }

    Widget {
        size: "s"
        Layout.row: 3
        Layout.column: 0
        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
    }

    Widget {
        size: "t"
        Layout.row: 1
        Layout.column: 0
        Layout.rowSpan: 2
        Layout.alignment: Qt.AlignTop | Qt.AlignLeft
    }

    Repeater {
        id: cellRepeater
        model: 16

        Item {
            property int r: Math.floor(index / 4)
            property int c: index % 4
            property bool taken: false
            Layout.preferredHeight: 0
            Layout.preferredWidth: 0

            Component.onCompleted: {
                taken = grid.isCellOccupied(r, c)
                visible = !taken
                Layout.row = taken ? -1 : r
                Layout.column = taken ? -1 : c
                Layout.preferredWidth = taken ? 0 : 167
                Layout.preferredHeight = taken ? 0 : 129
            }


            Rectangle {
                anchors.fill: parent
                radius: 8
                color: "blue"
            }
        }
    }

    function isCellOccupied(r, c) {
        for (var i = 0; i < children.length; ++i) {
            var child = children[i]

            if (!child.visible || child === cellRepeater || child.isFillerCell || (child.width <= 0 && child.height <= 0))
                continue

            var startRow = child.Layout.row
            var startCol = child.Layout.column
            var rowSpan = child.Layout.rowSpan || 1
            var colSpan = child.Layout.columnSpand || 1

            if (r >= startRow && r < startRow + rowSpan &&
                c >= startCol && c < startCol + colSpan) {

                if (r === 0 && c === 0) {
                    console.log("Top-left (0,0) claimed by:", child, "visible:", child.visible, "w/h:", child.width, child.height)
                }
                return true
            }
        }
        return false
    }
}