import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    property string labelText : "Panel. A panel. That's what I am."
    Layout.preferredHeight: 80
    Layout.fillWidth: true
    Layout.margins: 10

    default property alias contentData: panel.data

    Rectangle {
        anchors.centerIn: parent
        anchors.fill: parent
        color: Theme.colorPalette.background
    }

    Item {
        id: panel
        height: 65
        anchors.fill: parent

        Rectangle {
            anchors.centerIn: parent
            anchors.fill: parent
            width: parent.width - 10
            color: Theme.colorPalette.panel
            radius: 8
        }

        Label {
            id: label
            text: labelText
            color: Theme.colorPalette.text
            font.pixelSize: 20
            font.family: Theme.fonts.roboto

            anchors {
                left: parent.left
                verticalCenter: parent.verticalCenter
                leftMargin: 10
            }
        }
    }
}