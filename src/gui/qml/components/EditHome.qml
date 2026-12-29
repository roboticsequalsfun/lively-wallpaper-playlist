import QtQuick

Item {
    width: 160
    height: 90

    Rectangle {
        id: button
        anchors.centerIn: parent
        width: 120
        height: 50

        radius: 25
        color: "#94A3B8"
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }

    scale: hover.hovered ? 1.1 : 1.0
    Behavior on scale {
        NumberAnimation { duration: 200; easing.type: Easing.InOutQuad }
    }

    opacity: hover.hovered ? 1.0 : 0.25
    Behavior on opacity {
        NumberAnimation { duration: 300 }
    }
}
