import QtQuick
import QtQuick.Layouts
import "../"

Rectangle {
    id: topBar
    Layout.fillWidth: true
    Layout.minimumHeight: 36
    Layout.maximumHeight: 36
    Layout.alignment: Qt.AlignTop
    color: Theme.colorPalette.dashboard.background

    property alias minButton: minButton
    property alias closeButton: closeButton

    RowLayout {
        id: buttons
        anchors.fill: parent
        spacing: 0

        Text {
            text: window.title
            color: Theme.colorPalette.text

            Layout.leftMargin: 26.5
            Layout.rightMargin: 26.5
            font.family: Theme.fonts.roboto
            font.pixelSize: 15
            font.bold: true
        }

        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: 2

            color: Theme.colorPalette.dashboard.divider
        }

        Item {
            Layout.fillWidth: true
        }

        TopbarButton {
            id: minButton

            Image {
                source: Theme.images.minus
                width: 14; height: 14
                anchors.centerIn: parent
            }

            onClicked: window.showMinimized()
        }

        TopbarButton {
            id: closeButton
            close: true

            Image {
                source: Theme.images.close
                width: 14; height: 14
                anchors.centerIn: parent
            }

            onClicked: window.close()
        }
    }
}