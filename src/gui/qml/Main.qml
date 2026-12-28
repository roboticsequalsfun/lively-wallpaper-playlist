import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QWindowKit
import "components"
import "pages"

ApplicationWindow {
    id: window
    width: 890
    height: 615
    minimumHeight: 615
    maximumHeight: 615
    minimumWidth: 890
    maximumWidth: 890
    visible: false
    title: qsTr("Lively Playlist")

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        TopBar {
            id: topBar

            Layout.fillWidth: true
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 2

            color: Theme.colorPalette.dashboard.divider
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            Dashboard {
                id: dashboard
                loader: pages

                Layout.fillHeight: true
            }

            Rectangle {
                Layout.fillHeight: true
                Layout.preferredWidth: 2

                color: Theme.colorPalette.dashboard.divider
            }

            Item {
                Layout.fillHeight: true
                Layout.fillWidth: true

                Component.onCompleted: {
                    console.log("Width:", width, "Height:", height)
                }

                Rectangle {
                    anchors.fill: parent
                    color: Theme.colorPalette.background
                }

                Loader {
                    id: pages
                    anchors.fill: parent
                    source: "pages/HomePage.qml"
                }
            }
        }
    }

    WindowAgent {
        id: windowAgent
    }

    Component.onCompleted: {
        windowAgent.setup(window)
        windowAgent.setTitleBar(topBar)

        // Ensure interactive items inside the title bar can still receive clicks
        windowAgent.setHitTestVisible(topBar.minButton, true)
        windowAgent.setHitTestVisible(topBar.closeButton, true)

        window.visible = true
    }
}
