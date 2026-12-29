import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../"

Button {
    id: button
    property string labelText: "I'm a button, capisce?"
    property real buttonRadius: 8
    default property alias contentData: container.data
    Layout.fillWidth: true
    Layout.preferredHeight: 35
    Layout.alignment: Qt.AlignVCenter
    Layout.leftMargin: 10
    Layout.rightMargin: 10

    background: Rectangle {
        radius: button.buttonRadius
        anchors.fill: parent

        color: button.pressed
               ? Theme.colorPalette.dashboardButton.pressed
               : button.hovered
                 ? Theme.colorPalette.dashboardButton.hover
                 : Theme.colorPalette.dashboardButton.normal
    }

    Row {
        anchors.centerIn: parent
        anchors.fill: parent
        leftPadding: 10
        spacing: 10

        Item {
            id: container
            height: 20
            width: 20

            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: button.labelText
            color: Theme.colorPalette.text

            anchors.verticalCenter: parent.verticalCenter

            font.pixelSize: 15
            font.weight: Font.Bold
            font.family: Theme.fonts.main
        }
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }
}
