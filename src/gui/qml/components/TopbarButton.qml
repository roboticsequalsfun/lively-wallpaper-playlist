pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../"

Button {
    id: button
    default property alias contentData: container.data
    property bool close: false
    Layout.preferredWidth: 36
    Layout.preferredHeight: 36
    Layout.maximumWidth: 36
    Layout.maximumHeight: 36
    Layout.alignment: Qt.AlignVCenter

    background: Rectangle {
        radius: 0
        anchors.fill: parent

        color: {
            if (!close) {
                if (button.pressed) {
                    Theme.colorPalette.button.pressed
                } else if (button.hovered) {
                    Theme.colorPalette.button.hover
                } else {
                    Theme.colorPalette.button.normal
                }
            } else {
                if (button.pressed) {
                    Theme.colorPalette.closeButton.pressed
                } else if (button.hovered) {
                    Theme.colorPalette.closeButton.hover
                } else {
                    Theme.colorPalette.closeButton.normal
                }
            }
        }
    }

    Item {
        id: container
        anchors.centerIn: parent
        height: 25
        width: 25
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }
}
