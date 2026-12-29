import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../"

Button {
    property string labelText: "I'm a button, man!"
    property real border: 1.5
    id: button
    width: 65
    height: 30

    background: Rectangle {
        radius: 8
        anchors.fill: parent

        color: button.pressed
               ? Theme.colorPalette.button.pressed
               : button.hovered
                 ? Theme.colorPalette.button.hover
                 : Theme.colorPalette.button.normal

        border.width: button.border
        border.color: Theme.colorPalette.button.border
    }

    Text {
        text: labelText
        color: Theme.colorPalette.text
        anchors.centerIn: parent
        font.pixelSize: 15
        font.family: Theme.fonts.main
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }
}
