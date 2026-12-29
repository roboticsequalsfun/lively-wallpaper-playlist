import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../components"
Item {
    anchors.fill: parent

    GridLayout {
        id: grid
        columns: 4
        rows: 4

        anchors.fill: parent

        anchors.margins: 12
        rowSpacing: 12
        columnSpacing: 12

        Widget {
            size: 0
            Layout.row: 1
            Layout.column: 3
        }

        Widget {
            size: 4
            Layout.row: 0
            Layout.column: 0
        }

        Widget {
            size: 1
            Layout.row: 3
            Layout.column: 1
        }

        Widget {
            size: 0
            Layout.row: 3
            Layout.column: 0
        }

        Widget {
            size: 2
            Layout.row: 2
            Layout.column: 3
        }

        Widget {
            size: 2
            Layout.row: 1
            Layout.column: 2
        }

        Widget {
            size: 1
            Layout.row: 0
            Layout.column: 2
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
                    radius: 10
                    color: "blue"
                }
            }
        }

        function isCellOccupied(r, c) {
            for (var i = 0; i < children.length; ++i) {
                var child = children[i]

                if (!child.visible || child === cellRepeater || (child.width <= 0 && child.height <= 0))
                    continue

                var startRow = child.Layout.row
                var startCol = child.Layout.column
                var rowSpan = child.Layout.rowSpan || 1
                var colSpan = child.Layout.columnSpan || 1

                if (r >= startRow && r < startRow + rowSpan &&
                    c >= startCol && c < startCol + colSpan) {

                    return true
                }
            }
            return false
        }
    }

    EditHome {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
    }
}