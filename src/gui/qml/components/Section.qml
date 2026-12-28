import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Label {
    text: "INTERESTING SECTION"
    Layout.alignment: Qt.AlignHCenter | Qt.AlignLeft
    Layout.leftMargin: 15
    Layout.topMargin: 15

    color: Theme.fonts.sectionColor
    font.family: Theme.fonts.section
    font.weight: Font.DemiBold
    font.pixelSize: 13
}